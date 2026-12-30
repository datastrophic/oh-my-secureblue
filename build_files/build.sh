#!/usr/bin/env bash
set -euo pipefail

# --- pinned third-party tool: autotiling (GPL-3.0, fetched unmodified) -------
AUTOTILING_VERSION="v1.9.4"
AUTOTILING_SHA256="d30b0724730e1c9e8c1654558d7257b7d57893dba17c9244200e8445f083862f"

# --- packages ------------------------------------------------------------------
mapfile -t pkgs < <(grep -Ev '^\s*(#|$)' /ctx/packages.txt)
if command -v dnf5 >/dev/null 2>&1; then
  dnf5 install -y --setopt=install_weak_deps=False "${pkgs[@]}"
elif command -v rpm-ostree >/dev/null 2>&1; then
  rpm-ostree install --idempotent "${pkgs[@]}"
else
  echo "build.sh: no supported package manager found (dnf5 / rpm-ostree)" >&2
  exit 1
fi

# --- autotiling ----------------------------------------------------------------
curl -fsSL \
  "https://raw.githubusercontent.com/nwg-piotr/autotiling/${AUTOTILING_VERSION}/autotiling/main.py" \
  -o /usr/bin/autotiling
echo "${AUTOTILING_SHA256}  /usr/bin/autotiling" | sha256sum -c -
chmod 0755 /usr/bin/autotiling

# --- first-login defaults for NEW users (existing users: run `omsb-theme init`) -
chmod 0755 /usr/bin/omsb-theme /usr/bin/omsb-menu /usr/bin/omsb-nmtui
cat > /etc/skel/.zshrc <<'EOF'
# Loads the oh-my-secureblue defaults. Add your own settings BELOW this line.
[[ -r /usr/share/oh-my-secureblue/zsh/zshrc ]] && source /usr/share/oh-my-secureblue/zsh/zshrc
EOF
HOME=/etc/skel XDG_CONFIG_HOME=/etc/skel/.config omsb-theme --no-reload set catppuccin-mocha

# --- dark mode for desktop apps (our gschema override) ---------------------------
glib-compile-schemas /usr/share/glib-2.0/schemas

# --- trust our own signing key (secureblue rejects unknown images) ---------------
policy=/usr/share/containers/policy.json
jq '.transports.docker["ghcr.io/datastrophic/oh-my-secureblue"] = [{
      "type": "sigstoreSigned",
      "keyPath": "/usr/share/pki/containers/oh-my-secureblue.pub",
      "signedIdentity": {"type": "matchRepository"}
    }]' "$policy" > "$policy.new"
mv "$policy.new" "$policy"

# --- let secureblue's updaters accept this image, if it was installed as signed ---
vp=/usr/libexec/secureblue/verify-provenance
sed -i '/^case "${image_ref}" in$/a\
ghcr.io/datastrophic/oh-my-secureblue:latest)\
    [[ $(rpm-ostree status --booted --json) == *ostree-image-signed:docker://ghcr.io/datastrophic/oh-my-secureblue:latest* ]]\
    exit\
    ;;' "$vp"
grep -q oh-my-secureblue "$vp"   # fail the build if secureblue changes the script

# --- tidy -----------------------------------------------------------------------
if command -v dnf5 >/dev/null 2>&1; then dnf5 clean all || true; fi
rm -rf /var/cache/* /var/log/dnf* /tmp/* 2>/dev/null || true
if command -v ostree >/dev/null 2>&1; then ostree container commit || true; fi
