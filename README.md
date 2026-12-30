# oh-my-secureblue

[![build](https://github.com/datastrophic/oh-my-secureblue/actions/workflows/build.yml/badge.svg)](https://github.com/datastrophic/oh-my-secureblue/actions/workflows/build.yml)

oh-my-secureblue is an Omarchy-inspired sway desktop for [secureblue](https://github.com/secureblue/secureblue), the security-hardened Fedora Atomic. It keeps secureblue's defaults and adds:

- Automatic window tiling
- A consistent theme across the bar, terminal, launcher, notifications, lock screen and GTK apps
- A single menu for network, audio, themes, power and keyboard shortcuts
- A zsh terminal with suggestions as you type and a git-aware prompt

Every update is signed, and your system verifies it before installing.

*This is an early release and is not affiliated with secureblue.*

## Install

**New to secureblue?** Install the Sway ISO from [secureblue.dev/install](https://secureblue.dev/install) and select `wheel` when creating your user.

These steps rebase an existing secureblue system. Your files are preserved, and one command returns you to the previous version.
NVIDIA drivers are not included.

1. Check for an existing policy. If this prints anything other than "No such file", stop: step 2 would overwrite it.

   ```bash
   ls /etc/containers/policy.json
   ```

2. Trust the signing key. Open a root shell with `run0`, then:

   ```bash
   umask 022
   repo=https://raw.githubusercontent.com/datastrophic/oh-my-secureblue/main
   mkdir -p /etc/pki/containers /etc/containers/registries.d
   curl -fsSL $repo/cosign.pub -o /etc/pki/containers/oh-my-secureblue.pub
   curl -fsSL $repo/system_files/usr/share/containers/registries.d/oh-my-secureblue.yaml -o /etc/containers/registries.d/oh-my-secureblue.yaml
   jq '.transports.docker["ghcr.io/datastrophic/oh-my-secureblue"] = [{
     "type": "sigstoreSigned",
     "keyPath": "/etc/pki/containers/oh-my-secureblue.pub",
     "signedIdentity": {"type": "matchRepository"}
   }]' /usr/share/containers/policy.json > /etc/containers/policy.json
   ```

3. Rebase, and reboot if it succeeds:

   ```bash
   rpm-ostree rebase ostree-image-signed:docker://ghcr.io/datastrophic/oh-my-secureblue:latest
   systemctl reboot
   ```

4. After the reboot, remove the temporary trust files. The image ships its own.

   ```bash
   run0 rm /etc/containers/policy.json /etc/containers/registries.d/oh-my-secureblue.yaml /etc/pki/containers/oh-my-secureblue.pub
   ```

5. As your everyday user, without `run0`, set up the desktop. Then log out and back in. Replaced configs are kept as `.bak`.

   ```bash
   omsb-theme init
   ```

**No bar or a blank screen?** Repeat step 5.

## Shortcuts

| Shortcut | Action |
|---|---|
| `Super+Return` | Terminal |
| `Super+B` | Browser |
| `Super+Space` | Apps |
| `Super+W` | Close window |
| `Super+Escape` | Menu: themes, Wi-Fi, all shortcuts |
| `→` in the terminal | Accept the gray suggestion |

## Themes

Catppuccin, Tokyo Night, Nord and Everforest. The login screen is shared by all users and always uses Catppuccin Mocha.

Restart open GTK apps after switching themes. To theme the browser, choose **Use GTK** in its Appearance settings.

**Contribute a theme:** copy [one color file](system_files/usr/share/oh-my-secureblue/themes/nord/colors.conf) to `themes/<name>/colors.conf`, change the colors and open a PR.

## Update and roll back

```bash
rpm-ostree upgrade    # update
rpm-ostree rollback   # return to the previous version
```

Reboot after either command.

## Security

- **Contents:** a few Fedora packages, one checksummed script and configuration files. [Read the build](build_files/build.sh).
- **Signed base:** every build verifies secureblue's signature.
- **Updated:** the build checks for a new secureblue base every day.

Using this image also means trusting this repository, its signing key and GitHub Actions.

To verify the image yourself, run this from a clone of the repository:

```bash
cosign verify --key cosign.pub --new-bundle-format=false ghcr.io/datastrophic/oh-my-secureblue:latest
```

## Repository layout

The repository follows the layout of the Universal Blue [image template](https://github.com/ublue-os/image-template), also used by [Bluefin](https://github.com/ublue-os/bluefin), [Aurora](https://github.com/ublue-os/aurora) and [Bazzite](https://github.com/ublue-os/bazzite):

| Path | Purpose |
|---|---|
| `Containerfile` | Starts from the secureblue image, copies files in and runs the build script |
| `build_files/` | Build script and package list. Mounted during the build only, not shipped |
| `system_files/` | Copied over `/` in the image. `system_files/usr/bin/omsb-theme` becomes `/usr/bin/omsb-theme` |
| `cosign.pub` | Public key for this image's signatures, shipped in the image and used by CI |
| `secureblue.pub` | Pinned copy of secureblue's public key, used to verify the base image |

Defaults live in `/usr/share/oh-my-secureblue/` and are replaced on every update. `/etc/skel` is copied only when a user is created, so its configs include the shared defaults instead of copying them.
