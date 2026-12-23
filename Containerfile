# oh-my-secureblue: a thin, additive layer on top of a secureblue sway image.
# CI passes BASE_REF pinned by digest (…@sha256:…) so the build is reproducible
# and the published image records exactly which base it was built from.
ARG BASE_REF=ghcr.io/secureblue/sericea-main-hardened:latest
FROM ${BASE_REF}

COPY system_files/ /
COPY licenses/ /usr/share/licenses/oh-my-secureblue/
COPY LICENSE THIRD_PARTY_NOTICES.md /usr/share/licenses/oh-my-secureblue/
COPY cosign.pub /usr/share/pki/containers/oh-my-secureblue.pub

RUN --mount=type=bind,source=build_files,target=/ctx \
    bash /ctx/build.sh

LABEL org.opencontainers.image.title="oh-my-secureblue" \
      org.opencontainers.image.description="Omarchy-style tiling UX on secureblue (sway)"
