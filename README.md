
<img width="1700" height="460" alt="github-header-banner(1)" src="https://github.com/user-attachments/assets/2c5fc956-4fbb-43e9-8f88-e9548f12679d" />

---
# 🕵️‍♂️ GhaziRecon

## 📘 Overview

**GhaziRecon** automates a complete **web reconnaissance pipeline** — from port discovery to endpoint extraction and vulnerability scanning — using industry-standard CLI tools inside a reproducible Docker or local environment.

You can run it in **three ways**:

1. Inside a Docker container 🐳
2. Directly on your system using the `install-recon-requirements.sh` script ⚙️ (Dabian based OS)

---

## ⚙️ Features

* Full automation via a single Bash script
* Organized output by tool (ports, subdomains, URLs, vulnerabilities)
* Final unified report
* Works identically across Linux, macOS, and Windows (via Docker or Nix)
* Customizable for individual recon workflows

---

## 🧩 Prerequisites

* [Docker](https://docs.docker.com/get-docker/) **or** Bash on Linux (with sudo privileges)
* Optional: `git` (to clone the repository)

---

## 🐳 Installation (via Docker)

### 1️⃣ Clone the Repository

```bash
git clone https://github.com/GhaziRoot/GhaziRecon.git
cd GhaziRecon
```

### 2️⃣ Build the Docker Image

```bash
docker build -t ghazirecon:latest .
```

This command reads the **Dockerfile** and installs all required recon tools:
`nmap`, `amass`, `assetfinder`, `subfinder`, `httprobe`, `waybackurls`, `gau`, `gospider`, `nuclei`, `katana`, and more.

---

## ⚙️ Installation (via install-recon-requirements.sh)

If you want to run GhaziRecon directly on your system without Docker or Nix:

### 1️⃣ Clone the Repository

```bash
git clone https://github.com/GhaziRoot/GhaziRecon.git
cd GhaziRecon
```

### 2️⃣ Run the Installer

```bash
chmod +x install-recon-requirements.sh
sudo ./install-recon-requirements.sh
```

This script installs all required tools locally on **Debian/Ubuntu-based systems**.
After installation, simply run:

```bash
bash GhaziRecon.sh -d example.com
```

---

## 🚀 Usage

You can start a full recon with **one line**:

### Docker

```bash
docker run --rm -it \
  -v $(pwd)/output:/recon/output \
  ghazirecon:latest \
  bash /opt/recon/GhaziRecon.sh -d example.com
```

### Local (after install-recon-requirements.sh)

```bash
bash GhaziRecon.sh -d example.com
```

### Parameters

| Flag | Description                                          |
| ---- | ---------------------------------------------------- |
| `-d` | Target domain (required)                             |
| `-o` | Output directory (default: `/recon/output`)          |
| `-m` | Mode: `fast`, `full`, or `deep` scan (default: full) |
| `-i` | IP scanning only mode (optional)                     |

---

## 📂 Output Structure

```
output/
├── ports.txt
├── subdomains.txt
├── live.txt
├── urls.txt
├── parameters.txt
├── screenshots/
├── nuclei-results.json
└── final-report.txt
```

Each stage writes its results separately, and the final report aggregates all findings.

---

## 🧠 Example: Full Workflow

```bash
# Fast scan (subdomains + ports)
docker run --rm -v $(pwd)/output:/recon/output ghazirecon bash -c \
  "/opt/recon/GhaziRecon.sh -d example.com -m fast"

# Local system after installation
bash GhaziRecon.sh -d example.com -m deep
```

---

## 🧱 Project Structure

```
.
├── Dockerfile
├── install-recon-requirements.sh
├── GhaziRecon.sh
└── README.md
```

---

## 🔒 Notes

* Run scans responsibly. Only target systems you have explicit permission to test.
* The image runs as a **non-root user** inside Docker for safety.
* The local installer (`install-recon-requirements.sh`) currently supports **Debian/Ubuntu** systems only.

---

## 🤝 Contributing

Pull requests and suggestions are welcome. You can:

1. Add new recon tools
2. Improve automation logic
3. Enhance the report generator

---

## 📜 License

This project is released under the MIT License — free for personal and commercial use.

