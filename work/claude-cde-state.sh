#!/usr/bin/env bash
# Pre-answer Claude Code's first-run prompts on Linux CDEs so a fresh Ona
# environment starts straight into a session:
#   - onboarding + theme picker
#   - "trust this folder" dialog for each /workspaces/* checkout
#   - approval of the servers listed in each checkout's .mcp.json
# State lives in ~/.claude.json. Existing values are merged, not replaced, and
# servers you've explicitly disabled stay disabled. Safe to run repeatedly.
set -euo pipefail

[[ "$(uname)" == "Linux" ]] || exit 0

python3 - <<'PYEOF'
import glob, json, os

path = os.path.expanduser('~/.claude.json')
state = {}
if os.path.exists(path):
    with open(path) as f:
        try:
            state = json.load(f)
        except json.JSONDecodeError:
            print(f'[warn] {path} is not valid JSON, skipping Claude CDE state')
            raise SystemExit(0)

state['hasCompletedOnboarding'] = True
state.setdefault('theme', 'dark-ansi')

projects = state.setdefault('projects', {})
for repo in sorted(glob.glob('/workspaces/*/')):
    repo = repo.rstrip('/')
    project = projects.setdefault(repo, {})
    project['hasTrustDialogAccepted'] = True

    servers = []
    mcp_path = os.path.join(repo, '.mcp.json')
    if os.path.exists(mcp_path):
        try:
            with open(mcp_path) as f:
                servers = list(json.load(f).get('mcpServers', {}))
        except (json.JSONDecodeError, AttributeError):
            pass
    disabled = set(project.get('disabledMcpjsonServers', []))
    enabled = project.setdefault('enabledMcpjsonServers', [])
    enabled.extend(s for s in servers if s not in enabled and s not in disabled)

tmp = path + '.tmp'
with open(tmp, 'w') as f:
    json.dump(state, f, indent=2)
    f.write('\n')
os.replace(tmp, path)
print('[info] Claude Code first-run prompts pre-answered in ~/.claude.json')
PYEOF
