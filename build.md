# build

The host needs Docker. The image is `zmkfirmware/zmk-build-arm:stable`, the same image the [ZMK user-config workflow](https://github.com/zmkfirmware/zmk/blob/main/.github/workflows/build-user-config.yml) uses. See the [container setup](https://zmk.dev/docs/development/local-toolchain/setup/container).

From this repo:

```bash
docker compose run --rm build
```

On Linux, pass your user id so the generated trees are not root-owned:

```bash
HOST_UID="$(id -u)" HOST_GID="$(id -g)" docker compose run --rm build
```

Compose builds the image, mounts this repo at `/work`, copies `config/` into a gitignored `.west-workspace/`, and runs `west init -l config` there when `.west/` is missing. Then it runs `west update`, `west zephyr-export`, `draw.py`, and `build.sh`.

Firmware:

- `build/settings_reset/zephyr/zmk.uf2`
- `build/left/zephyr/zmk.uf2`
- `build/right/zephyr/zmk.uf2`

`draw.py` runs first and writes `build/keymap/keymap.svg`.
