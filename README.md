# upgrade-glab

A simple script to upgrade [glab](https://gitlab.com/gitlab-org/cli) (GitLab CLI) to the latest release on Debian/Ubuntu systems.

Fetches the latest release from the [GitLab API](https://gitlab.com/gitlab-org/cli/-/releases), compares it against the installed version, and installs the `.deb` package if a newer version is available.

## Requirements

- `curl`
- `python3`
- `dpkg` / `sudo` (for installation)

## Installation

```bash
make install
```

This installs `upgrade-glab` to `~/.local/bin/` by default. To install system-wide:

```bash
sudo make install PREFIX=/usr/local
```

## Usage

```bash
upgrade-glab
```

The script will:

1. Check the currently installed `glab` version
2. Fetch the latest release from `gitlab-org/cli`
3. If a newer version exists, download the `.deb` to `~/Downloads/`
4. Install it via `sudo dpkg -i` (temp file is cleaned up after install)

## Supported architectures

- `amd64`
- `arm64`

## License

MIT
