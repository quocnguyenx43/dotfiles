# Browser OAuth login for the Gemini Notebook (NotebookLM) MCP with the notebook scope only.
# Writes an ADC-format authorized_user JSON (client_id, client_secret, refresh_token). Never prints tokens.
from __future__ import annotations

import base64
import hashlib
import http.server
import json
import os
import secrets
import sys
import urllib.parse
import urllib.request
import webbrowser
from pathlib import Path

CONF = Path.home() / ".config" / "gcloud-personal"
CLIENT_FILE = Path(sys.argv[1]) if len(sys.argv) > 1 else CONF / "oauth-client.json"
OUT_FILE = Path(sys.argv[2]) if len(sys.argv) > 2 else CONF / "notebook_adc.json"
SCOPE = "https://www.googleapis.com/auth/notebook"


class _Handler(http.server.BaseHTTPRequestHandler):
    """Capture the OAuth redirect query string."""

    query: dict[str, list[str]] = {}

    def do_GET(self) -> None:
        """Store the redirect query and show a done page."""
        _Handler.query = urllib.parse.parse_qs(urllib.parse.urlparse(self.path).query)
        self.send_response(200)
        self.send_header("Content-Type", "text/plain")
        self.end_headers()
        self.wfile.write(b"Login done. You can close this tab.")

    def log_message(self, *args: object) -> None:
        """Silence request logs."""


def main() -> None:
    """Run the login and write the ADC file."""
    client = json.loads(CLIENT_FILE.read_text())["installed"]
    verifier = secrets.token_urlsafe(64)
    challenge = base64.urlsafe_b64encode(hashlib.sha256(verifier.encode()).digest()).rstrip(b"=").decode()
    state = secrets.token_urlsafe(16)

    server = http.server.HTTPServer(("127.0.0.1", 0), _Handler)
    redirect_uri = f"http://127.0.0.1:{server.server_port}"
    auth_url = client["auth_uri"] + "?" + urllib.parse.urlencode({
        "client_id": client["client_id"],
        "redirect_uri": redirect_uri,
        "response_type": "code",
        "scope": SCOPE,
        "access_type": "offline",
        "prompt": "consent",
        "code_challenge": challenge,
        "code_challenge_method": "S256",
        "state": state,
    })
    print("Opening browser for Google login...")
    webbrowser.open(auth_url)
    server.handle_request()

    query = _Handler.query
    if query.get("state", [""])[0] != state or "code" not in query:
        sys.exit(f"Login failed: {query.get('error', ['no code returned'])[0]}")

    body = urllib.parse.urlencode({
        "code": query["code"][0],
        "client_id": client["client_id"],
        "client_secret": client["client_secret"],
        "redirect_uri": redirect_uri,
        "grant_type": "authorization_code",
        "code_verifier": verifier,
    }).encode()
    with urllib.request.urlopen(client["token_uri"], data=body) as resp:
        token = json.load(resp)
    if "refresh_token" not in token:
        sys.exit("Login failed: no refresh_token in response")

    adc = {
        "type": "authorized_user",
        "client_id": client["client_id"],
        "client_secret": client["client_secret"],
        "refresh_token": token["refresh_token"],
    }
    OUT_FILE.parent.mkdir(parents=True, exist_ok=True)
    fd = os.open(OUT_FILE, os.O_WRONLY | os.O_CREAT | os.O_TRUNC, 0o600)
    with os.fdopen(fd, "w") as f:
        json.dump(adc, f)
    print(f"Saved ADC (scope: {token.get('scope')}) to {OUT_FILE}")


if __name__ == "__main__":
    main()
