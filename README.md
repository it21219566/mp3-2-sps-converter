# MP3 to SPS Converter

A simple batch conversion tool for Windows that converts standard `.mp3` audio files into Electronic Arts `.sps` audio assets—commonly used for custom music and soundtrack modding in **Need for Speed: Hot Pursuit Remastered** and other EA games.

---

## What is an `.sps` File?

An **`.sps` (SndPlayer Stream)** file is a proprietary audio container format developed by **Electronic Arts (EA)** for its in-game audio engine.

- Instead of playing standard `.mp3` or `.wav` files directly, games like *Need for Speed: Hot Pursuit Remastered* stream music tracks, menu audio, and pursuit themes from `.sps` files encoded with **EALayer3** compression.
- To replace in-game soundtrack files with your own custom music, standard audio files must first be encoded into this `.sps` format.

---

## What Does This Converter Do?

This tool automates the audio encoding process using EA's **Sound eXchange (`sx.exe`)** utility so you don't have to run complex command-line arguments manually for each song:

- **Batch Conversion**: Automatically detects and converts all `.mp3` files placed inside the `uploads/` folder in a single run.
- **Game-Ready Encoding**: Encodes tracks using SndPlayer Format Version 1 (`-fileformatversion1`), EALayer3 interleaved audio (`-ealayer3_int`), and maximum variable bitrate quality (`-vbr100`).
- **Clean Organization**: Keeps your source `.mp3` files untouched in `uploads/`, automatically cleans up temporary `.sph` header files, and outputs ready-to-use `.sps` files into `converted/`.

---

## Folder Structure

```text
mp3-2-sps-converter/
├── uploads/          # Put your source .mp3 files here before converting
├── converted/        # Converted .sps files are saved here
├── convert.bat       # Batch script to run the converter
├── sx.exe            # EA Sound eXchange audio encoder
├── eaxmaenc.dll      # Supporting audio library
├── libatrac9.dll     # Supporting audio library
└── libmp3lame.dll    # MP3 decoding/encoding library
```

---

## How to Use

### Requirements
- **OS**: Windows (uses `convert.bat` and `sx.exe`)
- Keep `convert.bat`, `sx.exe`, and all `.dll` files together in the same folder.

### Step-by-Step Instructions

1. **Download or Clone the Repository**
   ```bash
   git clone https://github.com/it21219566/mp3-2-sps-converter.git
   ```
   *(Or download and extract the ZIP archive from GitHub.)*

2. **Add Your MP3 Files**
   Copy one or more `.mp3` files that you want to convert into the **`uploads`** folder.

3. **Run the Converter**
   Double-click **`convert.bat`** (or run `.\convert.bat` from Command Prompt / PowerShell).
   The console window will display the progress for each track and show a summary of succeeded and failed conversions when finished.

4. **Collect Your SPS Files**
   Open the **`converted`** folder to find your newly generated `.sps` files (each named after its original `.mp3` file).

5. **Use in Game *(Optional — NFS: Hot Pursuit Remastered)***
   Rename the converted `.sps` file to match the target in-game track ID you wish to replace, and copy it into your game's songs directory (e.g., `Need For Speed Hot Pursuit Remastered\UI\SONGS`) after backing up the original files.
