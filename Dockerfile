# Native (multi-arch) toolchain for the NabGCC toolkit — runs at full speed on
# both Intel and Apple Silicon.
#
# Bundles:
#   gcc-arm-none-eabi + newlib-nano  -> the ARM7TDMI firmware (task compile)
#   gcc + libc6-dev                  -> the native VM test harness (task vm)
#
# Not covered: the MTL bootloader compiler (mtl/mtl_linux, -m32). It is only
# needed to rebuild the bootloader .bin — the firmware embeds the prebuilt
# bytecode (mtl/mtl_linux/src/simu/dumpbc.c), so the build below needs nothing
# from it. Add a -m32 image only if you ever rebuild the bootloader.
FROM debian:bookworm-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        gcc-arm-none-eabi \
        libnewlib-arm-none-eabi \
        gcc \
        libc6-dev \
        make \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /work

CMD ["make"]
