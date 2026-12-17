# Acorn Software Recovery and Preservation

**Ian Bond — December 2026**

A guide to recovering BBC Micro and Acorn Electron software from cassette tape, converting it into PC emulator files and extracting the original BBC BASIC source code.

This guide is adapted from my illustrated Word document,
[Acorn Tape Converter: Convert BBC Micro tapes to PC Emulator Files](https://github.com/bondandpollard/acorn-wav-to-uef/blob/main/documents/Convert%20tape%20to%20PC%20emulator%20files.docx).

## Contents

- [Introduction](#introduction)
- [Equipment and software](#equipment-and-software)
- [Converting cassette tape to WAV](#converting-cassette-tape-to-wav)
- [Troubleshooting](#troubleshooting)
- [Converting WAV to UEF](#converting-wav-to-uef)
- [Running UEF files in an emulator](#running-uef-files-in-an-emulator)
- [Converting UEF back to WAV](#converting-uef-back-to-wav)
- [Recovering BBC BASIC source code](#recovering-bbc-basic-source-code)
- [Direct WAV-to-BASIC conversion](#direct-wav-to-basic-conversion)
- [Recovering machine code and graphics from UEF](#recovering-machine-code-and-graphics-from-uef)
- [Software archives](#software-archives)
- [Conversion utilities](#conversion-utilities)
- [Modern restorations and applications](#modern-restorations-and-applications)

## Introduction

The BBC Microcomputer, first sold in 1981, was developed by Acorn Computers for the BBC's Computer Literacy Project. The Acorn Electron was introduced in 1983 as a cheaper alternative to the BBC Micro.

The Acorn Electron was my first computer, and I used it to play games and learn programming. I wrote my own BASIC programs and stored them on audio cassette.

Magnetic tape is fragile and will eventually deteriorate or break. Digitising the original recordings allows the software to be preserved, run on modern PC emulators and, where it was written in BASIC, recovered as editable source code.

Both the BBC Micro and Acorn Electron ran BBC BASIC and 6502 assembly programs, but hardware differences mean that not all software will run on both machines.

The established WAV–UEF–emulator recovery process is:

```text
BBC Micro / Acorn Electron
        |
        v
Original audio cassette
        |
        v
WAV audio recording
        |
        v
UEF tape image
        |
        v
BBC Micro / Electron emulator
        |
        v
Recovered BASIC source (.bas)
```

WAV files preserve the audio signal and can also be played into original hardware. UEF (Unified Emulator Format) files represent emulated tape images. The `.bas` files contain the recovered BASIC text suitable for editing and version control.

For supported single-file BASIC recordings, the [direct WAV-to-BASIC converter](#direct-wav-to-basic-conversion) provides a shorter route from WAV audio to editable source without an emulator. Keep the original WAV recording regardless of the conversion route.

## Equipment and software

### Original microcomputer equipment

- BBC Micro or Acorn Electron with power supply and compatible display (TV and UHF lead, or monitor with a suitable RGB/HDMI converter).
- Original program cassettes and cassette player.
- DIN-to-3.5 mm audio lead suitable for the computer's cassette input.

### PC and audio capture

- PC or laptop.
- USB audio capture device.
- Audio recording and editing software. I used [Roxio VHS to DVD](https://www.roxio.com/en/products/easy-vhs-to-dvd/standard/) with its USB audio/video capture device and Sound Editor.
- Twin phono-to-3.5 mm audio lead to connect the cassette player to the capture device.

### Conversion and emulation software

| Software | Purpose |
| --- | --- |
| [Python](https://www.python.org/downloads/) | Runs the WAV-to-UEF utility |
| [Acorn Tape Reader](https://github.com/dcf21/acorn-tape-reader) | Dominic Ford's Python utility for decoding Acorn cassette recordings and generating UEF files (GNU GPL v3) |
| [Elkulator](https://www.elkulator.acornelectron.co.uk/) | Acorn Electron emulator |
| [BeebEm](http://www.mkw.me.uk/beebem/) | BBC Micro emulator and BASIC listing extraction |
| [BBC BASIC for Windows](https://www.bbcbasic.co.uk/bbcsdl/index.html) | Modern BBC BASIC implementation for editing and running BASIC programs |
| [FreeUEF](http://electrem.emuunlim.com/Tools.html) | Converts UEF tape images back to WAV audio |
| [Acorn WAV to BASIC](https://github.com/bondandpollard/acorn-wav-to-basic) | Direct WAV-to-BASIC recovery and interactive visualisation; [run in a browser](https://bondandpollard.github.io/acorn-wav-to-basic/web/) or use the optional Python utility (MIT Licence) |

### Other essentials

Patience, fortitude, considerable IT skills, a mid/late-life-crisis initiated desire to recapture your misspent youth playing computer games, and good luck!

## Converting cassette tape to WAV

### Audio format and tape structure

Use uncompressed PCM WAV audio rather than lossy formats such as MP3. Lossy compression may distort the encoded signal.

I used mono, 8-bit WAV recordings at 44.1 kHz successfully. Acorn Tape Reader also supports stereo recordings and can select the better audio channel. Its author recommends a sample rate of at least 44.1 kHz and stereo recording where available.

A single program may consist of several tape files which must load sequentially. Capture all of these in one WAV file per application. If a cassette contains multiple programs, locate the beginning and end of each complete program before recording it separately.

### Connect the equipment

My method is to record the cassette audio on the PC whilst simultaneously loading the program on the original Electron. This verifies that the signal being captured is readable and helps determine when the recording is complete.

```text
Cassette player (headphone output)
        |
        | 3.5 mm to twin phono lead
        v
USB audio capture device -> PC running Sound Editor
                                 |
                                 | PC headphone output / DIN audio lead
                                 v
                           Acorn Electron
```

1. Connect the USB audio capture device to the PC.
2. Connect the cassette player's headphone output to the capture device.
3. Connect the PC headphone output to the Electron's cassette input.
4. Open Roxio Sound Editor and select **Record Audio**.
5. Select **Line (USB Audio Capture Device)** as the capture source. The tape audio should stream through the PC to the Electron.

### Check that the tape loads

At the Electron prompt, enter:

```basic
*CAT
```

Press PLAY on the cassette player. Check that the files are catalogued without errors. This can also help locate the start of a particular program.

If a `Data?` / `Rewind` error occurs, rewind and retry. Adjust the tape player's volume and tone and, if necessary, the PC recording level to avoid excessive noise or distortion.

### Record the program

1. Stop the cassette and rewind to just before the program begins.
2. Enter the following command on the Electron:

   ```basic
   CHAIN ""
   ```

3. Start recording in Sound Editor, then press PLAY on the cassette player.
4. Monitor the Electron display as the program loads. The hexadecimal block counter indicates loading progress.
5. Wait until all required files have loaded and the program runs.
6. Stop the cassette and stop recording in Sound Editor.
7. If loading errors occurred, adjust the audio settings and repeat the recording.

### Test the recorded clip independently

1. Reset the Electron with Ctrl+Break.
2. Enter `CHAIN ""` again.
3. Play the captured audio clip directly from Sound Editor, rather than from the cassette.
4. Confirm that the program loads and runs correctly.

This second test checks the captured audio independently of the original tape.

### Export the WAV file

1. Select **File > Export Current Clip** in Sound Editor.
2. Select WAV as the output format.
3. Select mono and 8-bit samples if reproducing my original recording settings.
4. Use a sample rate of 44.1 kHz or higher.
5. Choose a meaningful filename and destination and export the file.

Keep an unmodified copy of the original WAV recording.

### Run a program directly from WAV on the original hardware

Connect the PC headphone output to the Electron cassette input, enter `CHAIN ""` and play the WAV file on the PC. For compatible BASIC programs, this replaces the cassette player without requiring an emulator.

## Troubleshooting

- Test whether the original tape loads with the cassette player connected directly to the Electron.
- Listen for dropouts, noise or damaged sections of the recording.
- Adjust the cassette player's volume and tone and the audio capture level.
- Test the equipment using a previously verified WAV recording.
- If WAV decoding fails, try applying a high-pass filter at approximately 100 Hz to a working copy of the recording, as suggested in the Acorn Tape Reader documentation. Keep the original unmodified.
- Some commercial software used non-standard tape formats for copy protection. Its audio can be captured in WAV format, but a decoder designed for the standard Acorn cassette format may not be able to convert it to UEF.

## Converting WAV to UEF

Install Python and download [Acorn Tape Reader by Dominic Ford](https://github.com/dcf21/acorn-tape-reader). Extract the utility into a working directory. I named mine `acorn-wav-to-uef`.

Create `wav` and `uef` subdirectories for the input and output files:

```text
acorn-wav-to-uef/
├── acorn_tape_parse.py
├── constants.py
├── render_acorn_graphics.py
├── uef_file_builder.py
├── wav_file_reader.py
├── wav/
└── uef/
```

**Windows installation note:** In my installation, I needed to create a directory named `\tmp` in the root of the drive before running the converter. Consult the upstream documentation for your version.

### Worked example: Aircraft Identifier (1985)

The original Aircraft Identifier consists of two BASIC files: `AIRCRAFT` (the loader) and `IDENTIFIER` (the main program). Both are contained in the `aircraftid.wav` recording.

Copy the recording to `wav/aircraftid.wav`. Open a shell in the `acorn-wav-to-uef` directory and run:

```bash
python acorn_tape_parse.py --input wav/aircraftid.wav --uef uef/aircraftid.uef
```

Check the conversion output for the recovered files and any decoding errors. The generated tape image should be in `uef/aircraftid.uef`.

In my original conversion, both the `AIRCRAFT` and `IDENTIFIER` files were successfully recovered. The illustrated Word guide contains the original conversion screenshots.

## Running UEF files in an emulator

Use Elkulator for Electron-specific programs and BeebEm for compatible BBC Micro programs. The original Aircraft Identifier was written for the Electron but also runs in BeebEm.

### Aircraft Identifier in BeebEm

1. Start BeebEm and select a compatible BBC machine. The BBC Master 128 may help with memory limitations, but a different machine model does not necessarily solve hardware compatibility issues.
2. Select **File > Load Tape** and open `aircraftid.uef`.
3. Enter the following commands at the BASIC prompt:

   ```basic
   *TAPE
   CHAIN ""
   ```

4. The `AIRCRAFT` loader should appear and automatically chain the main `IDENTIFIER` program.
5. Press Space to continue to the aircraft menu.
6. Enter `12` to display the Douglas DC10 drawing and specification.
7. Press Space or Escape to return to the menu.

Voilà! A program I wrote and saved onto tape in 1985 lives again on a PC emulator.

### Tape commands

| Command | Purpose |
| --- | --- |
| `*TAPE` | Select the cassette filing system |
| `*CAT` | Catalogue files on the tape image |
| `LOAD ""` | Load the next BASIC program |
| `CHAIN ""` | Load and run the next BASIC program |
| `SAVE "filename"` | Save a BASIC program |
| `*RUN` | Load and run a binary program |

If `CHAIN ""` does not load a compatible program, rewind the tape and try `*RUN` for machine-code software.

### Tape position, speed and writing

BeebEm's **Comms > Tape Control** window allows you to select a tape block, rewind the virtual tape and change its play, stop or record state. This is useful if a block is missed during loading. The emulator also provides options for speeding up tape loading and emulation.

BeebEm supports recording to UEF tape images. With an existing UEF loaded, recording appends files to the end of the image. To create a new image, eject the current tape and select **New Tape**. Stop recording after saving. The Word guide notes that BeebEm supports writing UEF rather than CSW tape images.

## Converting UEF back to WAV

[FreeUEF](http://electrem.emuunlim.com/Tools.html) converts emulator tape images back to audio, allowing suitable software to be loaded on a real BBC Micro or Electron. I keep FreeUEF in a separate directory named `acorn-uef-to-wav`.

1. Start FreeUEF.
2. Select a UEF input file, such as `aircraftid.uef`.
3. Check **Output to File** and enter a WAV output filename.
4. Click **Play** to generate the WAV file.

Use a separate output location so that the generated WAV does not replace your original digitised recording.

If **Output to File** is unchecked, FreeUEF plays the audio directly. With the appropriate audio connection, this can be used to load the program on the original microcomputer.

## Recovering BBC BASIC source code

The UEF tape image contains the original tape data. BeebEm can load and list many Electron and BBC Micro BASIC programs even when hardware differences prevent them from running correctly.

### Extract the Aircraft Identifier source files

1. In BeebEm, select **File > Load Tape** and open `aircraftid.uef`.
2. Select the tape filing system and load the first BASIC file:

   ```basic
   *TAPE
   LOAD ""
   ```

3. Enter `LIST` to display the program.
4. Select **Edit > Copy** and allow the listing to finish scrolling into the clipboard.
5. Paste the listing into a text editor.
6. Remove any copied prompt or listing command (for example `L.` at the beginning or `>` at the end). Save the BASIC listing as a `.bas` text file.
7. Load the next program, `IDENTIFIER`, and repeat the procedure to recover its source separately.

BBC BASIC for Windows can open and format BASIC listings, insert spaces after line numbers and renumber programs. Not all original Electron programs will run unchanged in a modern BBC BASIC implementation; use Elkulator or the original hardware where necessary.

For preservation, retain the original recovered listings separately from any reformatted or modified versions. Keep the corresponding WAV recordings and UEF files as evidence of the original software.

## Direct WAV-to-BASIC conversion

In December 2026, we developed [Acorn WAV to BASIC](https://github.com/bondandpollard/acorn-wav-to-basic), a Python utility and browser application that extract readable BBC BASIC source directly from Acorn cassette WAV recordings. They decode standard 1,200-baud audio, validate the cassette block CRC checksums and detokenise the recovered BASIC program. No intermediate UEF file or emulator is required for conversion.

### From Sound to Software — browser converter and visualiser

**[Launch the browser application](https://bondandpollard.github.io/acorn-wav-to-basic/web/)**

No installation, Python runtime or emulator is needed. All decoding takes place locally in the browser; recordings and recovered listings are not uploaded to a server.

1. Open the application and select **Load Asteroid sample** to explore the conversion of my original 1985 Asteroid recording, or select **Load WAV file** to decode your own supported recording.
2. Check the recovered cassette filename, block count and BASIC line count. The application validates the recording before enabling playback of its conversion trace.
3. Use **Play** to animate the conversion from audio waveform to decoded binary bits, bytes, validated cassette blocks and BASIC source. Use Pause, Step, Previous and the speed and stage controls to inspect the data.
4. For a loaded WAV, use the audio player to hear the original cassette sounds. Audio playback is independent of the slowed visual animation.
5. Select **Download recovered BASIC** when the listing is available. Retain the original WAV separately.
6. Load another WAV to replace the previous conversion. **Reset playback** restarts the current visualisation; **Clear recording** removes the current recording and recovered program.

The browser application supports a single complete standard 1,200-baud BBC BASIC file, uncompressed 8-bit or 16-bit PCM WAV, mono or stereo (first channel), sample rates from 22,050 to 192,000 Hz, and recordings within the application's limits of 32 MiB and 16 million sample frames. It rejects invalid or unsupported recordings rather than presenting stale recovered source as a new result. See the [visualiser documentation](https://github.com/bondandpollard/acorn-wav-to-basic/blob/main/VISUALISER.md) for implementation details, controls and test results.

### Optional Python command-line conversion

Install Python 3.10 or later, clone or download the utility and run the following commands from its repository root:

```bash
python -m pip install -r requirements.txt
python wav_to_basic.py asteroid_iab.wav -o asteroid_recovered.bas
```

The example assumes that the WAV file is in the current directory; an explicit path may also be supplied. Obtain the original recording from the [BBC BASIC archive](wav/asteroid_iab.wav). The utility can optionally save the original tokenised BASIC binary using `--binary asteroid_tokenised.bin`, and generate a JSON visualisation trace using `--trace asteroid_trace.json`. It does not overwrite existing output files. Use **Open JSON trace** in the browser application to explore a trace generated by Python.

### Verification and limitations

The original Asteroid recording was recovered successfully and the recovered listing ran in an emulator. A subsequent Python conversion of the original Star Wars recording was also successful. The JavaScript decoder reproduced the Asteroid binary and recovered BASIC listing exactly in automated comparison with the Python reference. The revised browser application was accepted locally by the developer on 13 December 2026 and is published on GitHub Pages. See the [converter README](https://github.com/bondandpollard/acorn-wav-to-basic) for recorded results and current limitations.

Direct conversion is intended for a single complete BASIC file, not arbitrary machine-code recordings, damaged tapes or recordings containing multiple files. For example, the two-file Aircraft Identifier recording should continue to be recovered using the established WAV–UEF–emulator method described above.

Keep the original WAV recordings and any UEF images; direct source recovery is an additional option, not a replacement for tape preservation.

## Recovering machine code and graphics from UEF

Some Acorn programs use a BASIC launcher containing embedded 6502 machine code and load additional binary data from cassette. A detokenised BASIC listing alone is not a complete recovery of such a program.

In December 2026, ISLAND and PLANETS from the original Acorn Electron Introductory Cassette were recovered from a UEF tape image. The recovery recorded 21 named cassette files and verified all 475 cassette data blocks using header and payload CRC-16/XMODEM checks.

The recovery procedure was to:

1. Preserve the source UEF and identify the required cassette files.
2. Validate block checksums and reconstruct each complete file in block order.
3. Retain the complete tokenised BASIC binary, including bytes after the BASIC line stream, and extract a readable listing.
4. Inspect the BASIC loader to identify the embedded machine-code region, its destination address and associated graphics file.
5. Extract the machine-code region and retain the original compressed graphics data. Analyse the decompression and palette-animation routines.
6. Reconstruct MODE 2 screen memory, render a preview and document the file sizes, addresses, integrity checks and limitations. Compare the original behaviour in Elkulator where possible.

| Demonstration | BASIC binary | Embedded region | Original graphics file | Reconstructed screen |
| --- | ---: | ---: | --- | ---: |
| ISLAND (J.C. and T.D.) | 1,792 bytes | 512 bytes | ISLESKR (14,276 bytes) | 20,480 bytes |
| PLANETS (T.D.) | 1,536 bytes | 256 bytes | PLASKR (11,158 bytes) | 20,480 bytes |

ISLAND uses a mixture of run-length encoded and uncompressed screen data; PLANETS uses run-length encoding throughout. Both use vertical-sync events and logical palette changes to create animation without rewriting the bitmap. The extracted machine-code regions also contain tables, variables or residual data, not just executable instructions. Reconstructed PNG previews show individual palette states; static code analysis is not a cycle-accurate emulation.

The original materials and technical recovery notes are retained in the local `games-bbc` repository:

```text
acorn-electron/
└── recovered-from-tape/
    ├── intro-island/
    └── intro-planets/
```

The recovered third-party binaries and graphics are for private preservation and analysis. No redistribution permission is inferred. The public [games-web](https://github.com/bondandpollard/games-web) project uses independently authored browser implementations, such as [Island](https://bondandpollard.github.io/games-web/games/island/), rather than redistributing these original Acorn assets. The PLANETS recovery provides a reference for the [Space Odyssey](https://bondandpollard.github.io/games-web/games/space-odyssey/) demonstration, now available in Retro Arcade.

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

The restoration project preserves the chain of provenance from the original cassette recording, through digitisation and emulation, to recovered source code and a modern implementation.
