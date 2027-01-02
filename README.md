# Brother Crimson

A singing monk you can play. A small synthesiser for Windows, Mac and Linux, written in [Blood](https://github.com/anomalyco/blood).

![Brother Crimson, a monk in a red hood, singing "ah" beside the pad, sliders and piano](screenshot.png)

## Download

Get the file for your system from the [latest release](https://github.com/Hoyle95/brother-crimson/releases/latest).

| System | Needs | File |
|---|---|---|
| Windows | 64-bit Windows 10 or 11, Intel or AMD | `Brother-Crimson-Windows.zip` |
| Windows on ARM | Windows 11 on a Snapdragon or other ARM processor | `Brother-Crimson-Windows-ARM.zip` |
| Mac | Apple silicon, macOS 15 or newer | `Brother-Crimson-Mac.zip` |
| Linux | 64-bit Intel or AMD, a Vulkan graphics driver | `Brother-Crimson-Linux.tar.gz` |

**Windows:** extract the whole folder and open `brother-crimson.exe`. Windows may warn you that it doesn't recognise the app, because it isn't signed. To open it anyway, choose **More info**, then **Run anyway**.

**Mac:** open the zip, then open **Brother Crimson**. macOS will block it, because it isn't signed. To allow it, go to **System Settings**, then **Privacy & Security**, and choose **Open Anyway**.

**Linux:** extract the folder, keep its files together and run `brother-crimson`.

## Play

Drag the pad to make him sing. Left and right change the vowel, up and down change the note.

You can also play the piano on screen, or use your keyboard:

| Keys | What they do |
|---|---|
| The letters on the piano, A to ' | Play notes |
| Z and X, or the Octave buttons | Go down or up an octave |
| Left and right arrows | Slide through the vowels |
| 1 to 5 | Sing ooh, oh, ah, eh or ee |

You can change the vowel while you hold a note. If you drag the pad while holding a key, the pad changes only the vowel and the key keeps its note.

The sliders change the glide between notes, vibrato, echo, temple reverb, head size and volume. A bigger head sounds deeper.

## Build it yourself

You need Blood 0.0.28 and what its [window library](https://github.com/anomalyco/blood/tree/v0.0.28/pkg/ui#readme) needs on your system. On Linux you also need the ALSA development files. The [build file](.github/workflows/build.yml) shows every step for Mac and Linux.

```sh
git clone https://github.com/Hoyle95/brother-crimson
cd brother-crimson
blood build -o brother-crimson
```

On Windows, use `-o brother-crimson.exe`. For Windows on ARM, run `bash tools/windows_arm.sh built` in Git Bash on an Intel or AMD PC. It also needs Visual Studio's ARM64 build tools.

## Licence

[MIT](LICENSE)
