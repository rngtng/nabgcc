# NabGCC

This a port of the Nabaztag's firmware sources for ARM GCC (and OSS tools).

# Improvements

- Cleanup
  - Fixed all types to use fixed size types from stdint.h
  - Removed lot of useless/debug/dead code
- **WPA2 support** (very experimental)

## Howto (Docker)

The toolchain is dockerized — the only host requirements are **Docker**, **git**
and [**Task**](https://taskfile.dev). No ARM toolchain or PHP on the host.

    git clone https://github.com/RedoXyde/nabgcc.git
    cd nabgcc
    task --list            # show all targets

Pipeline:

    task compile           # ARM firmware  → bin/Nab.{elf,hex,bin}
    task vm                # smoke-test the VM harness natively (SECS=10 trace cap)
    task firmware          # sign for web upload → bin/Nab.sim

`task` pulls the submodule and materializes the embedded bytecode
(`obj/dumpbc.c`) automatically. `task clean` removes all build artifacts.

### Flash
#### Using the configuration page (no hardware tools)

`task firmware` produces `bin/Nab.sim`. Put the Nabaztag in config mode
(blue LEDs) and upload that file.

#### Using OpenOCD and GDB

Flashing needs USB access to the device, so it runs on the host (not in Docker —
Docker Desktop/colima on macOS can't pass through USB). Needs
`gdb-multiarch`/`arm-none-eabi-gdb` and `openocd` installed locally; flashes
`bin/Nab.elf` from `task compile`.

    # Shell 1
    cd nabgcc/openocd/
    ./openocd -f ./nabaztagv2.cfg

    # Shell 2
    cd nabgcc/
    make program

### Native build (no Docker)

The original flow still works if you have the toolchain on the host
(`sudo apt install g++ gcc-arm-none-eabi gdb-arm-none-eabi php-cli`):
`make` to build, `cd bin && ../utils/mkfirmware.php` to sign.
