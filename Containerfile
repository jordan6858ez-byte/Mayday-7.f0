ARG FEDORA_MAJOR_VERSION=latest
FROM ghcr.io/ublue-os/kinoite-main:${FEDORA_MAJOR_VERSION}

### Copy custom system files (wallpapers, configs, branding) into the image
#COPY system_files/ /

### Run your build script to install packages and apply tweaks
RUN --mount=type=cache,dst=/var/cache \
    --mount=type=cache,dst=/var/log \
    --mount=type=tmpfs,dst=/tmp \
    --mount=type=bind,source=build_files,target=/ctx \
    bash /ctx/build.sh

### Clean up temporary files and verify the container
RUN ostree container commit
