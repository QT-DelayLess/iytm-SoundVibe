<img src="assets/icon.png" width="96" alt="">

# iytm

A YouTube Music player for Windows, written in [iyi](https://iyi.dev) with
[kilim](https://github.com/Tuntii/kilim). The exe is the whole app: it has no browser inside and
asks for no account. Liked songs, playlists and history are kept in a file on your computer. The
window is in English or Turkish.

<img src="docs/shots/dark-home.png" width="49%" alt="Home in the dark theme"> <img src="docs/shots/light-playlist.png" width="49%" alt="A playlist in the light theme">
<img src="docs/shots/island-open.png" width="49%" alt="The island, open">

The songs and artists in the pictures are made up (`iytm/shots.iyi`).

iytm is a personal learning project, not made or endorsed by YouTube or Google. It talks to
InnerTube, the API behind YouTube Music's own apps. InnerTube is undocumented and can change without
notice, and calling it may conflict with YouTube's terms of service.

## Using it

### Finding music

- Home is made from your library: the songs played last, a mix of each of the last two artists and
  of a liked song, picks from your liked songs and playlists, and the artists and albums you play
  most. While the library is empty it is the page YouTube Music shows a visitor.
- Search finds songs, artists, albums and playlists. An artist's page has their popular songs, then
  all of them (up to 500), their albums, and their singles and EPs.
- Double-click plays a song. A right click, in any list, has the rest: play it next, add it to the
  queue, start its radio, go to its artist or album, like it, add it to a playlist, copy its link.
- Lyrics follow the song when YouTube Music has timed ones, and a click on a line plays from there.

### Playlists

- **+** in the sidebar makes one. Drag songs onto it, drag them in it to reorder them, and drag the
  playlist itself to move it.
- Paste a YouTube or YouTube Music playlist link into the search box to import all of it. It becomes
  a copy: later changes to the original do not come in. A private playlist cannot be read without
  signing in; an unlisted one can.
- **Export as M3U** writes a playlist's YouTube Music links to `Music\iytm\Playlists`.

### Playing

- Songs follow each other without a gap, or crossfade over 2 to 12 seconds.
- Loud songs are brought down to the same level, as YouTube Music does. Quieter ones are left as
  they are, since raising them could clip.
- With autoplay on, the radio of the queue's last song follows it.
- When headphones connect or go, or you choose another output in Windows, the song goes on there
  about a second later.
- While YouTube does not answer, the queue waits instead of running out, and the song goes on from
  where it was once it does.
- iytm opens with the queue and the place in the song it was closed at.

### In Windows

- Media keys work while another window has the focus. A key another app took first stays with it.
- The media card (Quick Settings, the lock screen) shows the song, its cover and its timeline, and
  controls iytm.
- The island, off unless turned on in Settings, is a pill at the top of the screen that shows the
  playing song while iytm's window is behind others. Pointing at it opens it: cover, the line being
  sung, position and buttons. It takes no focus and goes away for full-screen apps.
- The theme follows Windows' light or dark mode, or stays on the one you pick.

### Keys

| | |
|---|---|
| Space, Ctrl+P | Play or pause |
| Ctrl+N, Ctrl+B | Next, previous |
| Ctrl+↑, Ctrl+↓ | Volume |
| Ctrl+M | Mute |
| Ctrl+R | Repeat: off, all, one |
| Ctrl+L | Like the playing song |
| Ctrl+F | To the search box |
| Ctrl+Enter | Play the selected song |

## The library

`%APPDATA%\iytm\library.json` holds liked songs, playlists, the last 200 songs played, the queue and
the settings.

**Back up…** in Settings writes the library into one file. **Restore…** reads such a file and either
adds what is missing here or replaces likes, playlists, history and settings.

## Known limitations

- YouTube can turn off the way iytm gets its songs at any time. They then do not play until iytm asks
  another way.
- Now and then YouTube gives only the first minute of a song. iytm asks again while that minute
  plays; when it cannot have the rest, the queue goes on.
- Songs that are music videos have a video still for a cover.
- Some lyrics have no times and are shown whole; not every song has any.

## Development

Building needs iyi 0.22.0 and the Visual C++ build tools:

```powershell
iyi run iytm.iyi
```

How iytm works, where things are, and how it is tested and released is in
[docs/development.md](docs/development.md).

## Credits

The window's look is by [Tuntii](https://github.com/Tuntii), who writes kilim. The decoder follows
libopus, and `iytm/opus/celt_tables.iyi` is copied from it.

## License

iytm is under the [Apache License 2.0](LICENSE). The exe also holds kilim, a font, tables from
libopus and a few maths functions, whose licences are in [THIRD-PARTY.txt](THIRD-PARTY.txt).
