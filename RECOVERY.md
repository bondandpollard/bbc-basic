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
- [Software preservation and restoration](#software-preservation-and-restoration)

## Introduction

The BBC Microcomputer, first sold in 1981, was developed by Acorn Computers for the BBC's Computer Literacy Project. The Acorn Electron was introduced in 1983 as a cheaper alternative to the BBC Micro.

I purchased my Acorn Electron in 1984. It was my first computer, and I used it to play games and learn programming. I wrote my own BASIC programs and stored them on audio cassette.

Magnetic tape is fragile and will eventually deteriorate or break. Digitising the original recordings allows the software to be preserved, run on modern PC emulators and, where it was written in BASIC, recovered as editable source code.

Both the BBC Micro and Acorn Electron ran BBC BASIC and 6502 assembly programs, but hardware differences mean that not all software will run on both machines.

The recovery process is:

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

## Software preservation and restoration

The repositories are maintained separately according to their purpose:

| Repository | Purpose |
| --- | --- |
| `bbc-basic` (this repository) | Archive of my original BBC BASIC programs, WAV recordings and UEF tape images |
| `games-bbc` | Separate archive of BBC Micro and Acorn Electron games in disk, UEF and WAV formats |
| `acorn-tape-reader` | Acorn Tape Reader by Dominic Ford |
| `acorn-wav-to-uef` | My working installation of the WAV-to-UEF utility, example files and the illustrated Word guide |
| `acorn-uef-to-wav` | FreeUEF utility for converting UEF images to audio |

The conversion and emulation tools are third-party software. Their original authors' documentation and licence terms should be retained.

### Modern software restorations

In December 2026, I converted several of my original BBC BASIC programs into modern browser applications using HTML, CSS and JavaScript.

| Repository | Purpose |
| --- | --- |
| [bbc-basic](https://github.com/bondandpollard/bbc-basic) | Archive of my original BBC BASIC programs, WAV recordings and UEF tape images |
| `games-bbc` | Separate archive of BBC Micro and Acorn Electron games in disk, UEF and WAV formats |
| [acorn-tape-reader](https://github.com/bondandpollard/acorn-tape-reader) | Acorn Tape Reader by Dominic Ford |
| [acorn-wav-to-uef](https://github.com/bondandpollard/acorn-wav-to-uef) | My working installation of the WAV-to-UEF utility, example files and the illustrated Word guide |
| [acorn-uef-to-wav](https://github.com/bondandpollard/acorn-uef-to-wav) | FreeUEF utility for converting UEF images to audio |

Each application repository retains the original recovered BASIC source alongside the modern implementation, documentation and automated regression tests. The original WAV and UEF files are preserved centrally in this archive rather than duplicated across application repositories.

These programs can now run in a modern web browser without the original hardware or an emulator.

The restoration project preserves the chain of provenance from the original cassette recording, through digitisation and emulation, to recovered source code and a modern implementation.
