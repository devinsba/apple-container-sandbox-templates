# apple-container-sandbox-templates

Prebuilt arm64 images for [apple-container-sandbox](https://github.com/devinsba/apple-container-sandbox). Each template
installs one tool at a pinned version and defines **how to start it** (the image `CMD`). Nothing else: no models, no
providers, no credentials, no user settings. The sandbox config chooses all of that.

| template | tool | start command |
|---|---|---|
| claude | Claude Code | `claude` |
| pi | pi | `pi` |
| omp | oh-my-pi | `omp` |
| paseo | Paseo daemon + opencode | `paseo daemon run` |
| openclaw | OpenClaw | `openclaw chat` |
| hermes | Hermes Agent (Nous Research, PyPI) | `hermes chat` |
| paperclip | Paperclip + opencode | `/start.sh` (onboards on first run, then `paperclipai run`) |

Images: `ghcr.io/devinsba/apple-container-sandbox-templates/<template>:latest` (and `:<git sha>`), linux/arm64 only, built by
`.github/workflows/build.yml` on every push to `main`.

## Contract

- `ENTRYPOINT ["/entrypoint.sh"]` creates `$HOME` (`/home/sandbox`), changes to `$SANDBOX_CWD` (default `/work`) and execs the command.
- `CMD` is the start command; a sandbox config's `command` replaces it.
- The only knob is `PAPERCLIP_ALLOWED_HOSTNAMES` (space separated) for paperclip, so its server accepts the sandbox's DNS name.

## Adding a template

Create `<name>/Dockerfile` (build context is the repo root, so it can `COPY entrypoint.sh`), end it with
`ENTRYPOINT ["/entrypoint.sh"]` and a `CMD`, and add the name to the workflow matrix.

Build locally: `container build -f pi/Dockerfile -t ghcr.io/devinsba/apple-container-sandbox-templates/pi:latest .`
