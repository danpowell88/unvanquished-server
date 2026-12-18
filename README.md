# unvanquished-server

[Unvanquished](https://unvanquished.net/) dedicated server image, built on GitHub Actions from the
official **0.56.2** release zip (sha512-checked): the `daemonded` server, the NaCl game-logic sandbox and
the release's `pkg/*.dpk` (maps and resources, ~500 MB).

Image: `ghcr.io/danpowell88/unvanquished-server:latest` (rebuilt on push and weekly).

```sh
docker run -d --name unvanquished -p 27960:27960/udp -v /path/to/unv:/data \
  ghcr.io/danpowell88/unvanquished-server:latest
```

Runs as a non-root user and works with `--read-only --tmpfs /tmp:exec --cap-drop=ALL
--security-opt=no-new-privileges` (`/data` writable). `/tmp` must allow exec: the NaCl game-logic loader fails (VM exit code 250) on a `noexec` tmpfs.

| Variable | Default | Meaning |
|---|---|---|
| `PORT` | 27960 | `net_port` (UDP) |
| `CFG` | server.cfg | executed at start, from `/data/config/` |
| `EXTRA_ARGS` | | more `-set` / `+command` arguments (container args are appended too) |

Put settings in `/data/config/server.cfg` (e.g. `set sv_hostname`, `set g_bot_defaultFill 4`,
`set g_initialMapRotation rotation1`, `map plat23`) and a rotation in `/data/config/maprotation.cfg`.
Extra map paks can go in `/data/pkg`.
