ARG FEDORA_MAJOR_VERSION="44"
ARG BASE_IMAGE="ghcr.io/ublue-os/base-main"
ARG COMMON_IMAGE="ghcr.io/projectbluefin/common:latest"
ARG BREW_IMAGE="ghcr.io/ublue-os/brew:latest"

FROM ${COMMON_IMAGE} AS common
FROM ${BREW_IMAGE} AS brew
FROM ${BASE_IMAGE}:${FEDORA_MAJOR_VERSION} AS base

ARG FEDORA_MAJOR_VERSION="44"

COPY --from=common /system_files/shared /
COPY --from=brew /system_files /

RUN dnf5 -y install \
        @cosmic-desktop-environment \
        cutecosmic-qt6 \
        ptyxis \
        distrobox \
        fastfetch \
        btop && \
    dnf5 clean all

RUN systemctl enable cosmic-greeter.service
RUN rm -rf /opt && ln -s /var/opt /opt

CMD ["/sbin/init"]
RUN bootc container lint
