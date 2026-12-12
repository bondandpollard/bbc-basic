# BBC BASIC repo

An archive of my original BBC BASIC software for the BBC Micro and Acorn Electron, recovered from cassette tapes dating from 1983–1986.

I purchased my Acorn Electron in 1984 and used it to learn programming, write applications and develop games. The original WAV recordings, UEF tape images and recovered BASIC source code are preserved in this repository.

## Licence

Copyright (c) 1984-2026 Ian Bond — original BBC BASIC software.
Copyright (c) 2026 Bond & Pollard Ltd — software recovery and documentation.

Released under the MIT Licence. See [LICENSE](LICENSE) for details.

The licence applies to our original software and documentation.
Any third-party software or material retains its original copyright
and licensing terms.

## Software recovery

See [Acorn Software Recovery and Preservation](RECOVERY.md) for detailed instructions on converting cassette tapes to emulator files, extracting BASIC source code and running programs on original hardware.

The recovery process is:

1. Convert the cassette audio to a digital WAV file.
2. Convert the WAV file to Unified Emulator Format (UEF) using [Acorn Tape Reader by Dominic Ford](https://github.com/dcf21/acorn-tape-reader).
3. Load the UEF file into an appropriate Acorn emulator.
4. List and save the original BASIC source code as a `.bas` file.
5. Open the recovered source in a text editor or BBC BASIC for Windows.

WAV files can be loaded onto the original microcomputers by playing them through a PC media player instead of using a cassette recorder.

UEF files can be run using [Elkulator](https://www.elkulator.acornelectron.co.uk/) for the Acorn Electron or [BeebEm](http://www.mkw.me.uk/beebem/) for the BBC Micro. [BBC BASIC for Windows and other modern BBC BASIC implementations](https://www.bbcbasic.co.uk/) can also be used to edit and run compatible BASIC source code.

**NB:** Electron and BBC Micro software is not always cross-compatible.

## Modern restorations and applications

In December 2026, I converted several of my original BBC BASIC programs into modern browser applications using HTML, CSS and JavaScript. This work also inspired the development of new and enhanced games using modern software development techniques.

| Application | Source repository | Run in browser |
| --- | --- | --- |
| Asteroid | [asteroid](https://github.com/bondandpollard/asteroid) | [Play](https://bondandpollard.github.io/asteroid/web/) |
| Asteroid Storm (enhanced edition) | [asteroid-storm](https://github.com/bondandpollard/asteroid-storm) | [Play](https://bondandpollard.github.io/asteroid-storm/web/) |
| Star Wars | [star-wars](https://github.com/bondandpollard/star-wars) | [Play](https://bondandpollard.github.io/star-wars/web/) |
| Star Fighter | [star-fighter](https://github.com/bondandpollard/star-fighter) | [Play](https://bondandpollard.github.io/star-fighter/web/) |
| Aircraft Identifier | [aircraft-identifier](https://github.com/bondandpollard/aircraft-identifier) | [Open](https://bondandpollard.github.io/aircraft-identifier/web/) |
| Aircraft Log Database | [tape-database](https://github.com/bondandpollard/tape-database) | [Open](https://bondandpollard.github.io/tape-database/web/) |

## File naming

| Filename | Description |
| --- | --- |
| `<name>.bas` | BBC BASIC source code. |
| `<name>.wav` | Digital audio recording, which can be used in place of a cassette tape to load programs on the original microcomputer. |
| `<name>.uef` | Unified Emulator Format tape image for use with emulators. |
| `<name>_B.<ext>` | BBC Micro-compatible software for use with BeebEm. |
| `<name>_E.<ext>` | Acorn Electron-compatible software for use with Elkulator. |
| `<name>_iab.<ext>` | Program written by Ian Bond. |

## Related repositories and resources

The separate `games-bbc` repository contains an archive of BBC Micro and Acorn Electron games in disk image, UEF and WAV formats.

The recovery utilities are maintained separately:

- [acorn-tape-reader](https://github.com/bondandpollard/acorn-tape-reader)
- [acorn-wav-to-uef](https://github.com/bondandpollard/acorn-wav-to-uef)
- [acorn-uef-to-wav](https://github.com/bondandpollard/acorn-uef-to-wav)

See [RECOVERY.md](RECOVERY.md) for details of the utilities and the illustrated Word guide.

Online Acorn software archive: [Stairway to Hell](http://www.stairwaytohell.com/).
