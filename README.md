# Brother Crimson

A singing monk you can play. A small synthesiser for Windows, written in [Blood](https://github.com/anomalyco/blood).

![Brother Crimson, a monk in a red hood, singing "ah" beside the pad, sliders and piano](screenshot.png)

## Download

1. Get `Brother-Crimson.zip` from the [latest release](https://github.com/Hoyle95/brother-crimson/releases/latest).
2. Extract the whole folder.
3. Open `brother-crimson.exe`.

It needs 64-bit Windows 10 or 11. Windows may warn you that it doesn't recognise the app, because it isn't signed. To open it anyway, choose **More info**, then **Run anyway**.

## Play

Drag the pad to make him sing. Left and right change the vowel, up and down change the note.

You can also play the piano on screen, or use your keyboard:

| Keys | What they do |
|---|---|
| A to P | Play notes |
| Z and X | Go down or up an octave |
| 1 to 5 | Sing ooh, oh, ah, eh or ee |

The sliders change the glide between notes, vibrato, echo, temple reverb, head size and volume. A bigger head sounds deeper.

## Build it yourself

You need Windows 10 or 11, Blood 0.0.28, Clang 16 or newer, the Microsoft C++ Build Tools and the Windows SDK.

```sh
git clone https://github.com/Hoyle95/brother-crimson
cd brother-crimson
blood build -o brother-crimson.exe
```

Then open `brother-crimson.exe`.

## Licence

[MIT](LICENSE)
