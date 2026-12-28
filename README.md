# kunal12krishna/tap

Homebrew tap for [Circularity](https://circularity.pages.dev/), a free, open-source file converter for the Mac. Drag a file, tap Shift, and drop it on a format; the new file lands next to the original. It does pictures, PDFs, Office files, video to MP3 or GIF, and more.

<p align="center"><img src="https://raw.githubusercontent.com/kunal12krishna/Circularity/main/docs/media/three-wheels.png" width="820" alt="The three wheels: Convert, Tools and Actions"></p>

## Install

```bash
brew install --cask kunal12krishna/tap/circularity
```

Needs macOS 13 or later, on Apple silicon or Intel. It installs the disk image from the [latest release](https://github.com/kunal12krishna/Circularity/releases/latest): 5.3 MB to download, 10.1 MB once installed.

Circularity isn't notarised by Apple yet, so macOS asks once:

- **macOS 15 and later:** open it once and click **Done**, then **System Settings → Privacy & Security → Open Anyway**.
- **macOS 13 and 14:** right-click it in Applications and choose **Open**.

## Update and uninstall

```bash
brew upgrade --cask --greedy kunal12krishna/tap/circularity
brew uninstall --cask circularity
```

Circularity can also update itself: **Settings → General → Updates**. Add `--zap` to the uninstall command to remove its settings too.

Problems or ideas: [open an issue](https://github.com/kunal12krishna/Circularity/issues).
