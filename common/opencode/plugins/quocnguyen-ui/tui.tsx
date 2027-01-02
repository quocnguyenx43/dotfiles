import { Plugin } from "@opencode/plugin/tui"
import { execFile } from "node:child_process"
import { readFileSync, realpathSync } from "node:fs"
import { basename, dirname, join } from "node:path"

type ModelStat = {
  key: string
  label: string
  input: number
  output: number
  cacheRead: number
  cost: number
}

function fmtNum(n: number): string {
  return Math.round(n).toLocaleString("en-US")
}

function fmtShort(n: number): string {
  if (n >= 1_000_000) return (n / 1_000_000).toFixed(n >= 10_000_000 ? 0 : 1).replace(/\.0$/, "") + "M"
  if (n >= 1_000) return Math.round(n / 1_000) + "K"
  return String(Math.round(n))
}

// The place a skill comes from, read from its path. "~/.agents/skills/<name>" is a link to a
// repository folder, so the link target gives the repository. A third-party skill has the
// repository name in its .skill-origin file (scripts/opencode-skills.sh writes it).
function skillSource(path: string): string {
  if (path.startsWith("skill://")) return "opencode"
  let dir = dirname(path)
  try { dir = realpathSync(dir) } catch {}
  const parent = basename(dirname(dir))
  if (dir.includes("/.local/share/opencode/skills/")) {
    try { return readFileSync(join(dir, ".skill-origin"), "utf8").trim() || "third-party" } catch { return "third-party" }
  }
  if (dir.includes("/.claude/skills/synced/")) return "claude synced"
  if (dir.includes("/.claude/skills/")) return ".claude"
  if (dir.includes("/.config/opencode/skills/")) return ".config/opencode"
  if (parent === "skills") return basename(dirname(dirname(dir)))
  return parent === ".agents" ? ".agents" : basename(dirname(dir))
}

function groupSkills(skills: any[]): Array<{ source: string; items: any[] }> {
  const groups = new Map<string, any[]>()
  for (const sk of skills) {
    const source = skillSource(String(sk.path || ""))
    if (!groups.has(source)) groups.set(source, [])
    groups.get(source)!.push(sk)
  }
  return Array.from(groups, ([source, items]) => ({ source, items }))
}

function asArray(v: any): any[] {
  if (Array.isArray(v)) return v
  if (Array.isArray(v?.data)) return v.data
  return []
}

export default Plugin.define({
  id: "quocnguyen-ui",
  setup(context, options) {
    const userName = (options?.name as string) || "QUOC NGUYEN"
    const t = context.theme
    context.data.location.vcs.sync().catch(() => {})
    context.data.location.mcp.server.sync().catch(() => {})
    try { (context.data.location.skill as any).sync?.() } catch {}

    // Collapse state per section (Solid store via host memory storage).
    const [uiState, setUiState] = context.storage.memory("sidebar-sections", {
      initial: { tokensOpen: true, mcpOpen: true, skillsOpen: false },
    })
    const readState = (ref: any): any => (typeof ref === "function" ? ref() : ref)
    const isOpen = (key: string) => {
      const s = readState(uiState)
      return s?.[key] !== false
    }
    const toggle = (key: string) => {
      ;(setUiState as any)((d: any) => { d[key] = !d[key] })
    }

    // Full-session per-model token stats fetched from API (covers all pages).
    const [statsStore, setStatsStore] = context.storage.memory("model-stats-cache", {
      initial: { sessionID: "", items: [] as ModelStat[] },
    })
    let fetching = false
    const refreshStats = async (sessionID?: string) => {
      if (!sessionID || fetching) return
      fetching = true
      try {
        const client = (context.client as any).message
        let all: any[] = []
        let cursor: string | undefined
        for (let page = 0; page < 25; page++) {
          const res: any = await client.list({ sessionID, limit: 200, order: "asc", ...(cursor ? { cursor } : {}) })
          const payload = res?.data ?? res
          const batch = asArray(payload)
          all = all.concat(batch)
          cursor = payload?.cursor?.next
          if (!cursor || batch.length === 0) break
        }
        const catalog: any[] = context.data.location.model.list() || []
        const map = new Map<string, ModelStat>()
        for (const m of all) {
          if (m?.type !== "assistant" || !m?.tokens) continue
          const model = m.model || {}
          const pid = model.providerID || ""
          const mid = model.id || "unknown"
          const key = `${pid}/${mid}`
          let st = map.get(key)
          if (!st) {
            const entry = catalog.find((x) => x.providerID === pid && x.id === mid)
            st = { key, label: entry?.name || mid, input: 0, output: 0, cacheRead: 0, cost: 0 }
            map.set(key, st)
          }
          st.input += m.tokens.input || 0
          st.output += (m.tokens.output || 0) + (m.tokens.reasoning || 0)
          st.cacheRead += m.tokens.cache?.read || 0
          st.cost += m.cost || 0
        }
        const items = Array.from(map.values()).sort((a, b) => (b.input + b.output) - (a.input + a.output))
        ;(setStatsStore as any)((d: any) => { d.sessionID = sessionID; d.items = items })
      } catch {
        // keep previous cached stats
      } finally {
        fetching = false
      }
    }
    const statsTimer = setInterval(() => {
      const s = readState(statsStore)
      // refresh current active root session
      const list = asArray((context.data.session as any).list?.())
      const active = list.find((x: any) => !x.parentID)
      if (active) refreshStats(active.id)
    }, 6000)
    setTimeout(() => {
      const list = asArray((context.data.session as any).list?.())
      const active = list.find((x: any) => !x.parentID)
      if (active) refreshStats(active.id)
    }, 500)

    const [workTick, setWorkTick] = context.storage.memory("work-elapsed-tick", { initial: { n: 0 } })
    const tickTimer = setInterval(() => {
      ;(setWorkTick as any)((d: any) => { d.n = ((d.n || 0) + 1) % 1000000 })
    }, 1000)

    const runningAgents = (sessionID?: string) => {
      if (!sessionID) return []
      const fam: string[] = context.data.session.family(sessionID) || []
      return fam
        .filter((id) => id !== sessionID && context.data.session.status(id) === "running")
        .map((id) => context.data.session.get(id))
        .filter(Boolean) as any[]
    }

    const spinFrames = ["\u280B", "\u2819", "\u2839", "\u2838", "\u283C", "\u2834", "\u2826", "\u2827", "\u2807", "\u280F"]

    const workInfo = (sessionID?: string) => {
      // Touch tick so elapsed time refreshes every second.
      void readState(workTick)?.n
      const msgs: any[] = (sessionID ? context.data.session.message.list(sessionID) : []) || []
      const assistant = msgs.filter((m) => m?.type === "assistant")
      const last = assistant[assistant.length - 1]
      const now = Date.now()
      let secs = 0
      let tps: number | undefined
      // A completed message is from the previous turn, so its time does not count.
      if (last && !last.time?.completed) {
        const started = last.time?.created || last.time?.started || now
        secs = Math.max(0, Math.round((now - started) / 1000))
        const outTokens = (last.tokens?.output || 0) + (last.tokens?.reasoning || 0)
        if (secs > 0 && outTokens > 0) tps = outTokens / secs
      }
      if (tps === undefined) {
        for (let i = assistant.length - 1; i >= 0; i--) {
          const m = assistant[i]
          const dur = ((m.time?.completed || now) - (m.time?.created || now)) / 1000
          const out = (m.tokens?.output || 0) + (m.tokens?.reasoning || 0)
          if (dur > 0 && out > 0) { tps = out / dur; break }
        }
      }
      const timeText = secs >= 60 ? `${Math.floor(secs / 60)}m ${secs % 60}s` : `${secs}s`
      return { timeText, tps }
    }

    // --- 1. One-line status bar: work status, context % and total spend; tokens live in sidebar ---
    context.ui.slot({
      append: "prompt.footer",
      render: (props: any) => {
        const sessionID = props?.sessionID
        const directory = context.location?.directory || ""
        const dirName = directory.split("/").filter(Boolean).pop() || directory
        const loc = context.data.location.default()

        const branch = () => {
          const vcs: any =
            (context.data.location.vcs as any).info?.(loc) ||
            (context.data.location.vcs as any).info?.() ||
            (context.data.location.vcs as any).list?.(loc)
          return vcs?.branch?.current || ""
        }

        const modelLabel = () => {
          const sel = context.ui.model.current()
          if (!sel) return "no model"
          const models: any[] = context.data.location.model.list() || []
          const found = models.find((m) => m.providerID === sel.providerID && m.id === sel.modelID)
          return found?.name || sel.modelID
        }

        const ctxPercent = () => {
          if (!sessionID) return undefined
          const messages: any[] = context.data.session.message.list(sessionID) || []
          for (let i = messages.length - 1; i >= 0; i--) {
            const m = messages[i]
            const tk = m?.tokens
            if (tk && m?.model) {
              const total =
                (tk.input || 0) + (tk.output || 0) + (tk.reasoning || 0) + (tk.cache?.read || 0) + (tk.cache?.write || 0)
              if (total <= 0) continue
              const models: any[] = context.data.location.model.list(m.location) || []
              const entry = models.find((x) => x.providerID === m.model.providerID && x.id === m.model.id)
              const limit = entry?.limit?.context
              return limit ? Math.round((total / limit) * 100) : undefined
            }
          }
          return undefined
        }

        const cost = () => (sessionID ? context.data.session.cost(sessionID) : 0)
        const status = () => (sessionID ? context.data.session.status(sessionID) : "idle")
        const working = () => status() === "running" || status() === "retry"
        const statusColor = () => (status() === "retry" ? t.text.feedback.warning.base : t.text.feedback.info.base)
        const muted = t.text.muted
        const sep = () => <text fg={muted}> | </text>

        return (
          // OpenCode starts this row 2 columns in, so 2 of the 3 right columns are off screen.
          <box width="100%" flexDirection="row" flexShrink={0} paddingLeft={1} paddingRight={3}>
            {/* A narrow window cuts this part on the right and keeps "esc interrupt" visible. */}
            <box flexGrow={1} flexShrink={1} minWidth={0} overflow="hidden" flexDirection="row">
              <box flexDirection="row" flexShrink={0}>
                {working() ? (
                  <spinner frames={spinFrames} interval={80} color={statusColor()} />
                ) : (
                  <text fg={statusColor()}>✦</text>
                )}
                <text fg={t.text.base}> {userName}</text>
                {sep()}
                <text fg={t.text.base}>{modelLabel()}</text>
                {sep()}
                <text fg={t.text.base}>{dirName}</text>
                <text fg={muted}> : </text>
                <text fg={t.text.feedback.success.base}>{branch() || "-"}</text>
                {sep()}
                {(() => {
                  const pct = ctxPercent()
                  const cells = 10
                  const filledCount = Math.max(0, Math.min(cells, Math.round(((pct ?? 0) / 100) * cells)))
                  const filled = "\u2588".repeat(filledCount)
                  const empty = "\u2591".repeat(cells - filledCount)
                  const barColor = (pct ?? 0) >= 80 ? t.text.feedback.error.base : (pct ?? 0) >= 50 ? t.text.feedback.warning.base : t.text.feedback.success.base
                  return (
                    <text wrapMode="none">
                      <span style={{ fg: barColor }}>{filled}</span>
                      <span style={{ fg: t.text.muted }}>{empty}</span>
                      <span style={{ fg: t.text.base }}>{" "}{(pct === undefined ? "-" : `${pct}%`).padEnd(3)}</span>
                    </text>
                  )
                })()}
                {sep()}
                <text fg={t.text.base}>${cost().toFixed(2)}</text>
                {runningAgents(sessionID).length > 0 ? (
                  <text fg={t.text.feedback.success.base}>
                    {" "}| {runningAgents(sessionID).length} agents
                  </text>
                ) : null}
                {/* Last, so that its changing width never moves the other parts. */}
                {working() ? (() => {
                  const d = workInfo(sessionID)
                  return (
                    <text fg={muted} wrapMode="none">
                      {" "}| {status() === "retry" ? <span style={{ fg: statusColor() }}>Retrying </span> : null}
                      {d.timeText}{d.tps !== undefined ? ` · ${Math.round(d.tps)} tok/s` : ""}
                    </text>
                  )
                })() : null}
              </box>
            </box>
            {working() ? (
              <text fg={muted} wrapMode="none" flexShrink={0}>  esc interrupt</text>
            ) : sessionID ? (
              <text fg={muted} wrapMode="none" flexShrink={0} onMouseDown={() => context.keymap.dispatch("session.sidebar.toggle")}>  ctrl+s sidebar</text>
            ) : null}
          </box>
        )
      },
    })

    // --- Full-screen chat: OpenCode has a fixed margin around the chat and no setting for it.
    // This empty box finds the chat box above it (the child of "session-pane") and removes its margin.
    const removeChatMargin = (node: any) => {
      for (let box = node?.parent; box; box = box.parent) {
        box.paddingLeft = 0
        box.paddingRight = 0
        box.paddingBottom = 0
        if (box.id === "session-pane") return
      }
    }
    context.ui.slot({
      append: "session.composer.top",
      render: () => <box height={0} flexShrink={0} ref={(node: any) => setTimeout(() => removeChatMargin(node), 0)} />,
    })

    // --- 2. Sidebar: collapsible Todos / Tokens / MCP / Skills ---
    context.ui.slot({
      append: "sidebar.content",
      render: (props: any) => {
        try {
          const sessionID = props?.sessionID
          const loc = context.data.location.default()
          const servers = () => asArray((context.data.location.mcp.server.list as any)?.(loc))
          const skills = () => asArray((context.data.location.skill.list as any)?.(loc))
          const stats = () => asArray(readState(statsStore)?.items) as ModelStat[]

          const dotColor = (s: string) => {
            if (s === "connected") return t.text.feedback.success.base
            if (s === "failed") return t.text.feedback.error.base
            return t.text.feedback.warning.base
          }

          const todos = (): Array<{ content: string; status: string }> => {
            if (!sessionID) return []
            const msgs: any[] = context.data.session.message.list(sessionID) || []
            for (let i = msgs.length - 1; i >= 0; i--) {
              const m = msgs[i]
              if (m?.type !== "assistant" || !Array.isArray(m.content)) continue
              for (let j = m.content.length - 1; j >= 0; j--) {
                const part = m.content[j]
                if (part?.type === "tool" && part.name === "todowrite" && part.state?.status === "completed") {
                  const raw = part.state?.input?.todos
                  return Array.isArray(raw) ? raw.filter((x: any) => x?.content) : []
                }
              }
            }
            return []
          }

          const todoIcon = (st: string) =>
            st === "completed" ? "[✓]" : st === "in_progress" ? "[•]" : st === "cancelled" ? "[-]" : "[ ]"
          const todoColor = (st: string) => {
            if (st === "in_progress") return t.text.feedback.warning.base
            if (st === "completed" || st === "cancelled") return t.text.muted
            return t.text.base
          }

          const totalFresh = () => stats().reduce((s, m) => s + m.input + m.output, 0)

          return (
            <box flexDirection="column" gap={1} width="100%">
              {todos().length > 0 ? (
                <box flexDirection="column" gap={0} width="100%">
                  <text><b>Todos</b></text>
                  {todos().map((td) => (
                    <text wrapMode="word">
                      <span style={{ fg: todoColor(td.status) }}>{todoIcon(td.status)}</span>{" "}
                      <span style={{ fg: todoColor(td.status) }}>{td.content}</span>
                    </text>
                  ))}
                </box>
              ) : null}

              {/* Session Tokens (collapsible) */}
              <box flexDirection="column" gap={0} width="100%">
                <text onMouseDown={() => toggle("tokensOpen")} wrapMode="none">
                  <span style={{ fg: t.text.muted }}>{isOpen("tokensOpen") ? "▼ " : "▶ "}</span>
                  <b>Tokens</b>
                  <span style={{ fg: t.text.muted }}> {fmtNum(totalFresh())}</span>
                </text>
                {isOpen("tokensOpen")
                  ? stats().map((m) => (
                      <box flexDirection="column" gap={0} width="100%">
                        <box flexDirection="row" width="100%">
                          <box flexGrow={1} minWidth={0}>
                            <text wrapMode="none"><span style={{ fg: t.text.base }}>{m.label}</span></text>
                          </box>
                          <box flexShrink={0} paddingLeft={1}>
                            <text wrapMode="none"><span style={{ fg: t.text.muted }}>{fmtShort(m.input + m.output)}</span></text>
                          </box>
                        </box>
                        <text wrapMode="none">
                          <span style={{ fg: t.text.muted }}>  in {fmtShort(m.input)} out {fmtShort(m.output)}</span>
                        </text>
                      </box>
                    ))
                  : null}
                {isOpen("tokensOpen") && stats().length > 0 ? (
                  <text wrapMode="none">
                    <span style={{ fg: t.text.muted }}>  cache {fmtShort(stats().reduce((s, m) => s + m.cacheRead, 0))}</span>
                  </text>
                ) : null}
              </box>

              {/* MCP (collapsible) */}
              <box flexDirection="column" gap={0} width="100%">
                <text onMouseDown={() => toggle("mcpOpen")} wrapMode="none">
                  <span style={{ fg: t.text.muted }}>{isOpen("mcpOpen") ? "▼ " : "▶ "}</span>
                  <b>MCP</b>
                </text>
                {isOpen("mcpOpen")
                  ? servers().map((srv: any) => {
                      const st = srv.status?.status || "unknown"
                      const on = st === "connected"
                      return (
                        <box flexDirection="row" width="100%">
                          <box flexGrow={1} minWidth={0}>
                            <text wrapMode="none">
                              <span style={{ fg: dotColor(st) }}>• </span>
                              <span style={{ fg: on ? t.text.base : t.text.muted }}>{srv.name}</span>
                            </text>
                          </box>
                          <box flexShrink={0} paddingLeft={1}>
                            <text wrapMode="none">
                              <span style={{ fg: on ? t.text.feedback.success.base : t.text.muted }}>{on ? "Enabled" : "Disabled"}</span>
                            </text>
                          </box>
                        </box>
                      )
                    })
                  : null}
              </box>

              {/* Skills (collapsible) */}
              <box flexDirection="column" gap={0} width="100%">
                <text onMouseDown={() => toggle("skillsOpen")} wrapMode="none">
                  <span style={{ fg: t.text.muted }}>{isOpen("skillsOpen") ? "▼ " : "▶ "}</span>
                  <b>Skills</b>
                  <span style={{ fg: t.text.muted }}> ({skills().length})</span>
                </text>
                {isOpen("skillsOpen")
                  ? groupSkills(skills()).map((g) => [
                      <text wrapMode="none">
                        <span style={{ fg: t.text.muted }}>  </span>
                        <span style={{ fg: t.text.feedback.info.base }}>{g.source}</span>
                        <span style={{ fg: t.text.muted }}> ({g.items.length})</span>
                      </text>,
                      ...g.items.map((sk: any) => {
                                  const enabled = sk.enabled !== false && sk.disabled !== true
                                  const name = sk.name || sk.id || "skill"
                                  return (
                                    <box flexDirection="row" width="100%">
                                      <box flexGrow={1} minWidth={0}>
                                        <text wrapMode="none">
                                          <span style={{ fg: enabled ? t.text.feedback.success.base : t.text.muted }}>• </span>
                                          <span style={{ fg: enabled ? t.text.base : t.text.muted }}>{name}</span>
                                        </text>
                                      </box>
                                      <box flexShrink={0} paddingLeft={1}>
                                        <text wrapMode="none">
                                          <span style={{ fg: enabled ? t.text.feedback.success.base : t.text.muted }}>{enabled ? "Enabled" : "Disabled"}</span>
                                        </text>
                                      </box>
                                    </box>
                                  )
                      }),
                    ])
                  : null}
              </box>
            </box>
          )
        } catch (e: any) {
          return <text fg={t.text.feedback.error.base}>quocnguyen-ui sidebar error: {String(e?.message || e)}</text>
        }
      },
    })

    // --- 3. Detail dialog: /tokens or Alt+T ---
    const openTokenDetail = async () => {
      const list = asArray((context.data.session as any).list?.())
      const id = list.find((x: any) => !x.parentID)?.id
      await refreshStats(id)
      const stats = asArray(readState(statsStore)?.items) as ModelStat[]
      context.ui.dialog.show(() => (
        <box flexDirection="column" gap={1} padding={1}>
          <text>
            <b>Session tokens by model</b>
            <span style={{ fg: t.text.muted }}>  (total spent ${(id ? context.data.session.cost(id) : 0).toFixed(4)})</span>
          </text>
          {stats.map((m) => (
            <box flexDirection="column" gap={0}>
              <text><b>{m.label}</b><span style={{ fg: t.text.muted }}>  ({m.key})</span></text>
              <text>
                <span style={{ fg: t.text.muted }}>  input: </span><span>{fmtNum(m.input)}</span>
                <span style={{ fg: t.text.muted }}>  output: </span><span>{fmtNum(m.output)}</span>
                <span style={{ fg: t.text.muted }}>  cache read: </span><span>{fmtNum(m.cacheRead)}</span>
              </text>
              <text><span style={{ fg: t.text.muted }}>  cost: ${m.cost.toFixed(4)}</span></text>
            </box>
          ))}
          <text><span style={{ fg: t.text.muted }}>Esc to close</span></text>
        </box>
      ))
      context.ui.dialog.set({ size: "xlarge", centered: true })
    }

    const unregisterKeys = context.keymap.layer(() => ({
      mode: "global",
      commands: [
        {
          id: "quocnguyen-ui.open-subagents",
          title: "Open subagent picker",
          group: "Session",
          bind: "alt+a",
          palette: true,
          run: () => context.keymap.dispatch("session.child.first", "subagents"),
        },
        {
          id: "quocnguyen-ui.token-detail",
          title: "Show token breakdown by model",
          group: "Session",
          bind: "alt+t",
          palette: true,
          slash: { name: "tokens", description: "Show token breakdown by model" },
          run: () => { void openTokenDetail() },
        },
        {
          id: "quocnguyen-ui.toggle-tokens", title: "Toggle Tokens section", group: "Session", bind: "alt+1",
          run: () => toggle("tokensOpen"),
        },
        {
          id: "quocnguyen-ui.toggle-mcp", title: "Toggle MCP section", group: "Session", bind: "alt+2",
          run: () => toggle("mcpOpen"),
        },
        {
          id: "quocnguyen-ui.toggle-skills", title: "Toggle Skills section", group: "Session", bind: "alt+3",
          run: () => toggle("skillsOpen"),
        },
      ],
      bindings: ["quocnguyen-ui.open-subagents", "quocnguyen-ui.token-detail", "quocnguyen-ui.toggle-tokens", "quocnguyen-ui.toggle-mcp", "quocnguyen-ui.toggle-skills"],
    }))

    // Cmd+C copies the mouse selection. OpenCode itself copies only with Ctrl+C and clears the
    // selection on any other key, so this listener must run before its own.
    const keyInput = context.renderer.keyInput
    const copyOnCmdC = (key: any) => {
      if (!key.super || key.name !== "c") return
      const text = context.renderer.getSelection()?.getSelectedText()
      if (!text) return
      key.preventDefault()
      key.stopPropagation()
      // pbcopy reads its input as UTF-8 only when the locale says so.
      const pbcopy = execFile("pbcopy", { env: { ...process.env, LC_ALL: "en_US.UTF-8" } }, (error) => {
        context.ui.toast.show(
          error ? { message: "Copy failed", variant: "error" } : { message: "Copied to clipboard", variant: "info", duration: 2000 },
        )
      })
      pbcopy.stdin?.end(text)
    }
    keyInput.prependListener("keypress", copyOnCmdC)

    return () => {
      keyInput.off("keypress", copyOnCmdC)
      clearInterval(statsTimer)
      clearInterval(tickTimer)
      if (typeof unregisterKeys === "function") unregisterKeys()
    }
  },
})
