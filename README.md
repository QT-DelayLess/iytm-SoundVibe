<div align="center">

<img src="assets/icon.png" width="96" alt="">

# iytm

### The unofficial YouTube Music app for Windows.<br>5 MB on disk, 50 MB in memory, 100% iyi.

**No Google sign-in, no account. Your likes, playlists and history stay on your PC.**

One exe with no browser inside, written in [iyi](https://iyi.dev), which is also Turkish for *good*.

<a href="https://github.com/sdogruyol/iytm/releases/latest/download/iytm.exe"><img src="assets/get.svg" width="330" alt="Download iytm.exe for Windows"></a>

<sub>For 64-bit Windows 10 and 11. Windows warns you the first time: <a href="#install">what to click</a></sub>

[Install](#install) · [Your data](#no-sign-in-and-your-data-stays-on-your-pc) · [Features](#features) · [Keys](#keys) · [Unofficial](#unofficial)

<img src="docs/shots/dark-home.png" width="900" alt="iytm's Home: songs to hear again, picks from the liked songs, the queue, and the week's listening hour by hour">

</div>

## Install

1. **[Download iytm.exe](https://github.com/sdogruyol/iytm/releases/latest/download/iytm.exe)** and open it. That one file is the whole app.
2. **Windows shows a blue warning?** Click **More info**, then **Run anyway**. It asks only the first time.
3. **That is all.** Type a song, press `Enter` and play it. iytm is in your Start menu from now on.

<img src="docs/shots/run-anyway.svg" width="820" alt="Windows' warning, drawn in two steps: 1, click More info; 2, click the button Run anyway that appears">

Windows shows this for apps it does not know yet: iytm is new, and its exe is not signed. It does not
mean that Windows found something in it. Click through it only for an exe that you got from this page.
On a Turkish Windows the two are **Ek bilgi** and **Yine de çalıştır**.

<details>
<summary><b>The browser holds the file back</b></summary>

`Ctrl` `J` opens the browser's own list of downloads: tell it there to keep the file. In Edge that is
**⋯**, **Keep**, **Show more**, **Keep anyway**.

</details>

<details>
<summary><b>There is no Run anyway</b></summary>

Then Smart App Control is on, a setting of Windows 11 that blocks unsigned apps and makes [no exception
for a single one](https://support.microsoft.com/windows/smart-app-control-faq-285ea03d-fa88-4d56-882e-6698afdb7003).
iytm does not run while it is on.

</details>

<details>
<summary><b>Check the file before you open it</b></summary>

GitHub builds every release from the code on this page, and puts the exe's SHA-256 beside it in
[iytm.exe.sha256](https://github.com/sdogruyol/iytm/releases/latest/download/iytm.exe.sha256). This shows
the one of your file:

```powershell
(Get-FileHash "$HOME\Downloads\iytm.exe").Hash.ToLower()
```

</details>

<details>
<summary><b>Update, move or uninstall</b></summary>

**Update:** close iytm and put the new exe in the old one's place. Your library stays. Windows may ask
once more, as the exe is a new one.

**Move:** put the exe where you like and open it once from there. The Start menu follows.

**Uninstall:** delete the exe, iytm's shortcut in the Start menu, `%APPDATA%\iytm` (your library) and
`%LOCALAPPDATA%\iytm` (covers). Playlists you exported are in `Music\iytm`.

</details>

## No sign-in, and your data stays on your PC

iytm works without knowing who you are. There is no Google login, no account to make, and no server of
its own behind it.

| Who knows | What |
|---|---|
| **Your PC, and nobody else** | Your likes, playlists, history, past searches and settings. They are one file: `%APPDATA%\iytm\library.json` |
| **YouTube** | What any visitor without an account shows it: what you search for, open and play, your IP address, the app's language and the country set in Windows. iytm is a new visitor at every start |
| **Cloudflare or Google** | That you look up the addresses of YouTube's servers |
| **Anyone else** | Nothing. iytm sends no statistics and no crash reports |

While you type in the search box, nothing is sent: it suggests from your own past searches.

Nothing is synced, so take a backup now and then: **Back up…** in Settings writes all of it into
one file.

## Features

### 🎤 Lyrics that sing along

- **They follow the song,** line by line, with the line being sung lit up.
- **Missed something?** Click a line and the song plays from there.
- **Copy them all** with one click.
- **Keep singing in another window:** the line is on the [island](#island) too.

<img src="docs/shots/dark-lyrics.png" width="820" alt="The lyrics of the playing song, with the line being sung in white">

### 📋 Playlists without an account

- **They live on your PC.** Make as many as you like, with songs from anywhere in iytm.
- **Import from YouTube Music or YouTube.** Paste a playlist's link into the search box and press `Enter`.
  All of its songs come in, as long as it is public or unlisted.
- **Export as M3U.** A playlist, or your liked songs, becomes a plain file with the title, the artist and
  the link of every song.
- **Drag and drop.** Songs onto a playlist, songs into order, playlists into order.
- **Keep what you find.** Save the queue as a playlist, or one that turned up in a search.
- **Likes too.** `Ctrl` `L` and the song is in your liked songs, on your PC as well.

<img src="docs/shots/light-playlist.png" width="820" alt="A playlist in the light theme, with the queue beside it">

### 🔎 Something to play, always

- **One search box** for songs, artists, albums and playlists. Results keep coming as you scroll, and past
  searches come up as you type.
- **Everything by an artist:** the popular songs first, then all of them, the albums, the singles and EPs.
- **A Home made from your taste.** What you played last, mixes of your artists, picks from your likes and
  playlists. On the first day it has YouTube Music's own mixes, hits and new releases.
- **A radio from any song.** Start it, and the queue fills with music like it.
- **Autoplay.** When the queue ends, similar songs follow.
- **Right click a song** to play it next, queue it, go to its artist or album, or copy its link.

### 🎧 Music that keeps going

- **It starts fast.** The first sound comes about a second and a half after the click, while the rest of
  the song is still on its way.
- **No silence in between.** Songs follow each other without a gap, or blend over 2 to 12 seconds.
- **No jumps in loudness.** Loud songs are turned down and quiet ones up to the same level.
- **It follows your headphones.** Connect them or take them off, and the song goes on there about a second
  later.
- **It waits out a lost connection,** and goes on from where the song stopped.
- **It picks up where you left off.** Open it next week: the same queue, at the same place in the song.
- **The queue is yours.** Drag it into order, shuffle it, repeat all of it or a single song.

<a id="island"></a>

### 🏝️ An island over your windows

You are in another window, a song comes on, and you want to know what it is. Turn on the island in
Settings and the playing song stays in a small pill at the top of the screen. Point at it and it opens:
the cover, the line being sung, the position, the buttons and the heart. It never takes the focus, and it
is gone while an app fills the screen.

<p align="center">
<img src="docs/shots/island-closed.png" width="300" alt="The island, closed: a pill with the cover and the song's title"><br><br>
<img src="docs/shots/island-open.png" width="420" alt="The island, open: the cover, the song, the line being sung, the position and the buttons">
</p>

### 🪟 At home in Windows

- **Media keys** work while you are in another window.
- **Windows' media card,** in Quick Settings and on the lock screen, has the cover and the buttons, and a
  timeline you can drag where Windows shows one.
- **Light and dark** follow Windows, or stay on the one you pick. The window takes on a tint of the
  cover that is playing.
- **English and Turkish,** switched on the spot.

### 📊 Your listening, on your disk

- **Your last seven days:** how many minutes you listened, and when, hour by hour.
- **The last 200 songs** you played, to go back to or to clear.
- **One backup file** for likes, playlists, history and settings. Restoring it adds what is missing or
  replaces what is there, on this PC or another.
- **It looks after itself.** iytm keeps a copy at every start. Should the library ever be damaged, it goes
  back to that copy and tells you.

### 🪶 5 MB, and no browser in it

- **One exe.** No installer, no Electron, no WebView, nothing to install beside it.
- **30 MB of memory** when it opens, and 47 MB after three hours of music.
- **Under 2% of one core** while it plays. Minimised, it draws nothing at all.
- **100% iyi.** [kilim](https://github.com/Tuntii/kilim) draws the window, and what unpacks and decodes the
  songs is written in [iyi](https://iyi.dev) as well. Over a whole song, its Opus decoder was never off
  libopus by more than 0.0000004.

<sub>The songs, artists and lyrics in the pictures are made up.</sub>

<p align="center"><a href="https://github.com/sdogruyol/iytm/releases/latest/download/iytm.exe"><img src="assets/get.svg" width="330" alt="Download iytm.exe for Windows"></a></p>

## Keys

| Key | |
|---|---|
| `Space` or `Ctrl` `P` | play or pause |
| `Ctrl` `N` / `Ctrl` `B` | next / previous |
| `Ctrl` `↑` / `Ctrl` `↓` | louder / quieter |
| `Ctrl` `M` | mute |
| `Ctrl` `L` | like the playing song |
| `Ctrl` `R` | repeat: off, all, one |
| `Ctrl` `F` | to the search box |
| `Ctrl` `Enter` | play the selected song |

A right click on a song has the rest: play it next, start its radio, go to its artist or album, copy
its link.

## Unofficial

iytm is a personal project, not made or endorsed by YouTube or Google. It gets its songs over
InnerTube, the undocumented API behind YouTube Music's own apps. YouTube can change it at any time, and
songs then do not play until iytm catches up. Calling it may conflict with YouTube's terms of service.

<details>
<summary><b>The fine print</b></summary>

- The sound is YouTube's Opus stream, about 128 kbps, as YouTube Music plays it without Premium.
- Memory is counted as in Task Manager. After almost 14 hours it was 51 MB; going through 240 songs in
  a row took it to 103 MB.
- How soon a song starts depends on your connection.
- Not every song has lyrics. Some have them without times: those are shown whole and do not follow.
- An imported playlist is a copy: later changes to the original do not come in. A private one cannot be
  read without signing in.
- An artist's songs are read up to 500, and the history keeps the last 200 songs played.
- Songs that are music videos have a still of the video for a cover.
- Now and then YouTube gives only the first minute of a song. iytm asks again while that minute plays,
  and when it cannot have the rest, the queue goes on.
- The library is saved when something changes and every five seconds while a song plays. If the file is
  damaged, iytm goes back to the copy it made when it last started, and says so.
- A media key that another app took first stays with that app.

</details>

So far iytm has run on Windows 11. It is meant for Windows 10 too, but has not been tried there: if you
do, please [open an issue](https://github.com/sdogruyol/iytm/issues) and say how it went.

## Development

You need [iyi](https://iyi.dev) 0.22.0 and the Visual C++ build tools.

```powershell
iyi run iytm.iyi
```

[docs/development.md](docs/development.md) has the rest: how iytm works, where things are, and how it is
tested and released.

The window's look is by [Tuntii](https://github.com/Tuntii), who writes kilim.

## License

[Apache 2.0](LICENSE). The exe also holds kilim, a font, tables from libopus and a few maths functions;
their licences are in [THIRD-PARTY.txt](THIRD-PARTY.txt).
