# Discord on Void Linux (tar.gz install)

Install Discord’s official Linux tarball on Void Linux, then make it available from the command line and your desktop’s application menu.

## Requirements

- A Void Linux system with `xbps-install`
- Either `sudo` or `doas`, configured for your user
- The official Discord Linux `.tar.gz` archive

The commands below use `sudo`. If you use `doas`, replace each `sudo` with `doas`.

## 1. Install runtime dependencies

<details>
<summary>Show runtime dependencies and what they do</summary>

- `alsa-lib` — audio support through ALSA.
- `dbus-glib` — lets applications using GLib communicate with desktop services over D-Bus.
- `gtk+3` — GTK 3 toolkit support for Linux desktop integration and interface components.
- `libnotify` — desktop notification support.
- `nss` — security library support, including TLS and certificate handling.
- `libXtst` — X11 input-testing extension support used by some desktop applications.
- `libcxx` — the LLVM C++ standard library runtime.
- `libatomic` — runtime support for certain atomic operations.
- `xdg-utils` — desktop helpers for opening links and files with your default applications.
- `webrtc-audio-processing` — audio processing used by WebRTC-based applications, such as noise suppression and echo cancellation.
- `libXScrnSaver` — X11 screen-saver extension support, including checking screen-saver state.

</details>

Install the dependencies with:

```sh
sudo xbps-install -S alsa-lib dbus-glib gtk+3 libnotify nss libXtst libcxx libatomic xdg-utils webrtc-audio-processing libXScrnSaver
```

## 2. Download the official archive

Download the Linux **tar.gz** archive from [Discord’s download page](https://discord.com/download?platform=linux) and save it as:

```text
~/Downloads/discord.tar.gz
```

If your browser saved it under a different name, rename it or update the archive path in the commands below.

## 3. Extract Discord

Check that the archive is present and inspect its contents:

```sh
ls -lh ~/Downloads/discord.tar.gz
tar -tzf ~/Downloads/discord.tar.gz | head
```

Extract it under `/opt`:

```sh
sudo mkdir -p /opt
sudo tar -xzf ~/Downloads/discord.tar.gz -C /opt
```

These instructions expect the archive to create `/opt/Discord` and place the executable at `/opt/Discord/discord`. Check that it exists:

```sh
ls -l /opt/Discord/discord
```

## 4. Add a command-line launcher

Create a symlink so Discord can be launched with `discord`:

```sh
sudo ln -sfn /opt/Discord/discord /usr/local/bin/discord
```

Launch it from a terminal with:

```sh
discord
```

## 5. Add a desktop-menu entry

Create a per-user application entry:

```sh
mkdir -p ~/.local/share/applications

cat > ~/.local/share/applications/discord.desktop <<'EOF'
[Desktop Entry]
Name=Discord
Comment=Chat and voice application
Exec=/opt/Discord/discord
Icon=/opt/Discord/discord.png
Terminal=false
Type=Application
Categories=Network;InstantMessaging;
EOF
```

Discord should now appear in your desktop environment’s application menu. You can also start it from a terminal with `discord`.

## Updating

To install a newer release:

1. Quit Discord.
2. Download the new official Linux tar.gz archive and save it as `~/Downloads/discord.tar.gz`.
3. Back up the current installation, then extract the new archive:

   ```sh
   sudo mv /opt/Discord /opt/Discord.backup
   sudo tar -xzf ~/Downloads/discord.tar.gz -C /opt
   ```

4. Confirm the new executable works by launching `discord`.
5. If the update works, remove the backup:

   ```sh
   sudo rm -rf /opt/Discord.backup
   ```

If the update fails, remove the incomplete installation and restore the backup:

```sh
sudo rm -rf /opt/Discord
sudo mv /opt/Discord.backup /opt/Discord
```

## Uninstalling

Remove the launcher, desktop entry, and extracted application:

```sh
sudo rm -f /usr/local/bin/discord
rm -f ~/.local/share/applications/discord.desktop
sudo rm -rf /opt/Discord
```

This does not remove the runtime dependencies, since other applications may use them.

## Troubleshooting

- **The archive path is wrong:** Check the downloaded filename with `ls ~/Downloads/` and adjust the commands accordingly.
- **`/opt/Discord/discord` does not exist:** Inspect the archive with `tar -tzf ~/Downloads/discord.tar.gz | head -30` and check the extracted directory and executable paths.
- **A shared library is missing:** Re-run the dependency installation command, then launch Discord from a terminal to see the error.
- **Discord does not appear in the app menu:** Confirm that `~/.local/share/applications/discord.desktop` exists, then refresh or reopen your desktop environment’s application menu.

**Debugging tip:** When Discord fails to start, run `discord` in a terminal and check the error output; it may identify a missing file or library.
