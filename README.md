# 🎥 Pixtract Project

![Python](https://img.shields.io/badge/Python-3.10%2B-blue?logo=python)
![FFmpeg](https://img.shields.io/badge/FFmpeg-Video%20Processing-green?logo=ffmpeg)
![OpenCV](https://img.shields.io/badge/OpenCV-Computer%20Vision-orange?logo=opencv)
![Command-Line](https://img.shields.io/badge/CLI-Tool-lightgrey?logo=terminal)
![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)

---

## 🧠 Overview

**Pixtract** is an intelligent **command-line tool** for extracting **high-quality frames** from videos.
It automates frame extraction, skips **blurry** or **duplicate** frames, and supports **batch video processing**, **image rotation**, and **dry-run simulation** — making it ideal for:

* AI & computer vision dataset creation
* Research and video analysis
* Automated content generation workflows

---

## 🚀 Key Features

✅ Multi-format support – MP4, MOV, AVI, MKV

✅ Blur detection – Automatically filters unclear frames

✅ Duplicate removal – Avoids redundant frames

✅ Batch processing – Run across multiple videos

✅ Frame rotation – 0°, 90°, 180°, or 270°

✅ Dry-run mode – Test extraction without saving

✅ Verbose mode – Detailed logs for debugging

---

## 📂 Project Structure

```
PixtractProject/
├── data/
│   └── sample_video.mp4
├── outputs/             # Extracted image frames
├── env/                 # Virtual environment
├── src/                 # Source code (optional modular folder)
├── run_pixtract.bat     # Windows run script
├── run_pixtract.sh      # Linux/macOS/WSL run script
├── requirements.txt
└── README.md
```

---

## ⚙️ Setup Instructions

### 1️⃣ Create and Activate a Virtual Environment

#### Windows (PowerShell)

```powershell
cd "$HOME\Projects\PixtractProject"
python -m venv env
env\Scripts\activate
```

#### Linux / WSL

```bash
cd ~/Projects/PixtractProject
python3 -m venv env
source env/bin/activate
```

---

### 2️⃣ Install Dependencies

Install all required dependencies locally:

```bash
pip install -r requirements.txt
```

Or install directly from PyPI:

```bash
pip install pixtract
```

Or clone and install from GitHub:

```bash
git clone https://github.com/OumaCavin/pixtract.git
cd pixtract
pip install -e .
```

---

## 🎬 Usage Examples

### 🎞️ Extract Frames from a Single Video

```bash
pixtract "data/video.mp4"
```

### 🗂️ Process All Videos in a Folder

```bash
pixtract "data/" -o "outputs/"
```

### 🌀 Rotate Frames and Enable Verbose Logs

```bash
pixtract "data/video.mp4" -o "outputs/" -r 90 -v
```

### 🧪 Simulate Extraction (Dry Run)

```bash
pixtract "data/video.mp4" --dry-run
```

---

## ⚙️ Command-Line Options

| Option         | Short | Type  | Default          | Description                      |
| -------------- | ----- | ----- | ---------------- | -------------------------------- |
| `--input-path` |       | str   | Current Dir      | Path to video file or directory  |
| `--output`     | `-o`  | str   | Processed_Frames | Output directory for frames      |
| `--sharpness`  | `-s`  | int   | 100              | Blur detection threshold         |
| `--duplicate`  | `-d`  | float | 1.0              | Frame similarity threshold       |
| `--rotate`     | `-r`  | int   | 0                | Rotate frames (0, 90, 180, 270)  |
| `--dry-run`    |       | flag  | False            | Test without saving frames       |
| `--limit`      | `-l`  | int   | None             | Limit number of videos processed |
| `--verbose`    | `-v`  | flag  | False            | Show detailed logs               |

---

## 🧠 Example with All Options

```bash
pixtract data/video.mp4 -s 50 -d 0.98 -r 90 -o outputs/ -v
```

🧩 **Parameter Breakdown:**

* `-s 50` → Lower blur threshold (less strict)
* `-d 0.98` → Remove near-duplicate frames
* `-r 90` → Rotate frames 90°
* `-v` → Verbose mode for detailed logs

---

## 🧰 Developer Setup

If you’d like to contribute or modify the tool locally:

```bash
git clone https://github.com/CavinOuma/pixtract.git
cd pixtract
pip install -e .[dev]
pytest
```

---

## 🧩 8️⃣ Create a Simple Run Script

You can create an easy-to-run script to activate the environment and run Pixtract automatically.

### 🐧 **Linux/macOS/WSL (run_pixtract.sh)**

```bash
#!/bin/bash
source ../env/bin/activate
pixtract "data/video.mp4" -o "output_frames" -s 50 -d 0.98 -v
```

Make it executable:

```bash
chmod +x run_pixtract.sh
```

### 🪟 **Windows (run_pixtract.bat)**

```bat
@echo off
call ..\env\Scripts\activate
pixtract "data\video.mp4" -o "output_frames" -s 50 -d 0.98 -v
```

---

## ▶️ 9️⃣ Run the Tool

### Linux / macOS / WSL:

```bash
./run_pixtract.sh
```

### Windows:

```powershell
./run_pixtract.bat
```

---

## 🧩 Future Enhancements

* [ ] AI-based scene change detection
* [ ] Simple web GUI for non-CLI users
* [ ] Frame timestamp overlay option
* [ ] Cloud storage integration (AWS/GCS)

---

## 📜 License


This project is licensed under the **MIT License** — see the [LICENSE](https://github.com/rahaaatul/Pixtract/blob/main/LICENSE) file for details.

---

## 👤 Author

**Cavin Otieno Ouma**

🎓 MIS Developer | Data Scientist | AI Enthusiast

📧 [cavin.otieno012@gmail.com](mailto:cavin.otieno012@gmail.com)

🌐 [GitHub: CavinOuma](https://github.com/CavinOuma)

