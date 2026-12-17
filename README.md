# BBC BASIC archive

An archive of my original BBC BASIC software for the BBC Micro and Acorn Electron, recovered from cassette tapes dating from 1983–1986.

The Acorn Electron was my first computer, and I used it to learn programming, write applications and develop games. The original WAV recordings, UEF tape images and recovered BASIC source code are preserved in this repository.

## Licence

Copyright (c) 1984-2026 Ian Bond — original BBC BASIC software.
Copyright (c) 2026 Bond & Pollard Ltd — software recovery and documentation.

Released under the MIT Licence. See [LICENSE](LICENSE) for details.

The licence applies to our original software and documentation.
Any third-party software or material retains its original copyright
and licensing terms.

## Software recovery

See [Acorn Software Recovery and Preservation](RECOVERY.md) for detailed instructions on converting cassette tapes to emulator files, extracting BASIC source code and running programs on original hardware.

The established WAV–UEF–emulator recovery process is:

1. Convert the cassette audio to a digital WAV file.
2. Convert the WAV file to Unified Emulator Format (UEF) using [Acorn Tape Reader by Dominic Ford](https://github.com/dcf21/acorn-tape-reader).
3. Load the UEF file into an appropriate Acorn emulator.
4. List and save the original BASIC source code as a `.bas` file.
5. Open the recovered source in a text editor or BBC BASIC for Windows.

WAV files can be loaded onto the original microcomputers by playing them through a PC media player instead of using a cassette recorder.

UEF files can be run using [Elkulator](https://www.elkulator.acornelectron.co.uk/) for the Acorn Electron or [BeebEm](http://www.mkw.me.uk/beebem/) for the BBC Micro. [BBC BASIC for Windows and other modern BBC BASIC implementations](https://www.bbcbasic.co.uk/) can also be used to edit and run compatible BASIC source code.

**NB:** Electron and BBC Micro software is not always cross-compatible.

### Direct WAV-to-BASIC conversion

**[From Sound to Software — run Acorn WAV to BASIC online](https://bondandpollard.github.io/acorn-wav-to-basic/web/)**

For supported single-file BBC BASIC recordings, the browser application recovers readable source directly from WAV without Python, an intermediate UEF file or an emulator. Load a local WAV recording, listen to the original cassette audio, watch the actual decoded waveform, bits, bytes and BASIC tokens, and download the recovered listing. The built-in Asteroid example demonstrates the process using my original 1985 recording.

All conversion takes place locally in the browser. A [Python command-line converter](https://github.com/bondandpollard/acorn-wav-to-basic) is also available. See the [direct conversion instructions](RECOVERY.md#direct-wav-to-basic-conversion) for usage and limitations.

## Software archives

| Repository | Purpose |
| --- | --- |
| [bbc-basic](https://github.com/bondandpollard/bbc-basic) | Archive of my recovered BBC BASIC software, original WAV recordings, UEF tape images and recovery documentation. |
| `games-bbc` (local archive) | Original BBC Micro and Acorn Electron games in disk image, UEF and WAV formats, with recovered program binaries, machine code and graphics under `acorn-electron/recovered-from-tape/`. |
| [games-web](https://github.com/bondandpollard/games-web) | Public Retro Arcade collection of browser games, educational programs and creative tools. [Launch Retro Arcade](https://bondandpollard.github.io/games-web/). |

Original recordings and tape images are retained in the appropriate archives rather than duplicated in each modern application repository. Third-party software remains subject to its original copyright and distribution terms.

## Conversion utilities

| Repository | Conversion | Purpose and authorship |
| --- | --- | --- |
| [acorn-tape-reader](https://github.com/bondandpollard/acorn-tape-reader) | WAV → UEF / binary | Dominic Ford's Acorn Tape Reader (GNU GPL v3). [Original project](https://github.com/dcf21/acorn-tape-reader). |
| [acorn-wav-to-uef](https://github.com/bondandpollard/acorn-wav-to-uef) | WAV → UEF | My working installation of Acorn Tape Reader, example files and the illustrated [Word guide](https://github.com/bondandpollard/acorn-wav-to-uef/blob/main/documents/Convert%20tape%20to%20PC%20emulator%20files.docx). The utility retains its original GPL licence. |
| [acorn-uef-to-wav](https://github.com/bondandpollard/acorn-uef-to-wav) | UEF → WAV | FreeUEF v0.9 by Thomas Harte. Original redistribution terms have not been established; no additional licence is granted. |
| [acorn-wav-to-basic](https://github.com/bondandpollard/acorn-wav-to-basic) | WAV → BASIC | Browser converter and interactive visualiser, with an optional Python command-line utility (MIT Licence). [Run online](https://bondandpollard.github.io/acorn-wav-to-basic/web/). |

The existing WAV–UEF–BASIC method remains useful for preserving software as tape images, running it in emulators and recovering programs containing multiple files. The direct WAV-to-BASIC converter complements this method and supports a single, complete, standard 1,200-baud BBC BASIC file per WAV recording.

## Modern restorations and applications

In December 2026, I converted several of my original BBC BASIC programs into modern browser applications using HTML, CSS and JavaScript. This work also inspired the development of new and enhanced games.

| Application | Type | Source repository / directory | Run in browser |
| --- | --- | --- | --- |
| Asteroid | Original restoration | [asteroid](https://github.com/bondandpollard/asteroid) | [Play](https://bondandpollard.github.io/asteroid/web/) |
| Asteroid Storm | Enhanced game | [games-web / asteroid-storm](https://github.com/bondandpollard/games-web/tree/main/games/asteroid-storm) | [Play](https://bondandpollard.github.io/games-web/games/asteroid-storm/) |
| Star Wars | Original restoration | [star-wars](https://github.com/bondandpollard/star-wars) | [Play](https://bondandpollard.github.io/star-wars/web/) |
| Star Fighter | New game | [games-web / star-fighter](https://github.com/bondandpollard/games-web/tree/main/games/star-fighter) | [Play](https://bondandpollard.github.io/games-web/games/star-fighter/) |
| Aircraft Identifier | Original restoration | [aircraft-identifier](https://github.com/bondandpollard/aircraft-identifier) | [Open](https://bondandpollard.github.io/aircraft-identifier/web/) |
| Aircraft Log Database | Original restoration | [tape-database](https://github.com/bondandpollard/tape-database) | [Open](https://bondandpollard.github.io/tape-database/web/) |
| Onion Salon | Browser application | [games-web / onion-salon](https://github.com/bondandpollard/games-web/tree/main/games/onion-salon) | [Open](https://bondandpollard.github.io/games-web/games/onion-salon/) |

The four restoration repositories retain the original recovered BASIC source alongside the modern implementation. Asteroid Storm and Star Fighter are modern games inspired by the original programs and are now maintained within `games-web`, alongside Onion Salon and other applications. The four restoration repositories and `games-web` contain documentation and automated regression tests. These browser applications run without the original hardware or an emulator.

### Retro Arcade

[Retro Arcade](https://bondandpollard.github.io/games-web/) brings together restored and enhanced games, Acorn Electron tributes, educational demonstrations, creative tools and new games, including Onion Salon. The [games-web repository](https://github.com/bondandpollard/games-web) contains the arcade menu and its self-contained browser implementations; separately hosted games are linked rather than duplicated. Retro Arcade is also accessible from the [Bond & Pollard Applications page](https://www.bondpollard.co.uk/applications.php).

## File naming

| Filename | Description |
| --- | --- |
| `<name>.bas` | BBC BASIC source code. |
| `<name>.wav` | Digital audio recording, which can be used in place of a cassette tape to load programs on the original microcomputer. |
| `<name>.uef` | Unified Emulator Format tape image for use with emulators. |
| `<name>_B.<ext>` | BBC Micro-compatible software for use with BeebEm. |
| `<name>_E.<ext>` | Acorn Electron-compatible software for use with Elkulator. |
| `<name>_iab.<ext>` | Program written by Ian Bond. |

## Further resources

- [Acorn Software Recovery and Preservation](RECOVERY.md) — detailed recovery instructions and worked examples.
- [Illustrated Word recovery guide](https://github.com/bondandpollard/acorn-wav-to-uef/blob/main/documents/Convert%20tape%20to%20PC%20emulator%20files.docx) — original cassette-to-emulator method.
- [Stairway to Hell](http://www.stairwaytohell.com/) — online Acorn software archive.
