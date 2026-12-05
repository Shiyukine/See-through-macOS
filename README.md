# See-through on macOS

This project allows you to use [See-through: Single-image Layer Decomposition for Anime Characters](https://github.com/shitagaki-lab/see-through) on macOS.

![Our Representative Image](https://github.com/shitagaki-lab/see-through/raw/fc4440db7c076518e313f378e28b1504e9886a95/common/assets/representative.jpg)

## How to use
1. Clone the repository:
   ```bash
   git clone https://github.com/Shiyukine/See-through-macOS
   cd See-through-macOS
   ```
2. Install dependencies:
   ```bash
   brew install uv
   ```
3. Run the setup script to set up the project:
   ```bash
   chmod +x setup_mac.sh
   bash setup_mac.sh
   ```
4. Run the test script with an image file as an argument:
   ```bash
   chmod +x run_test.sh
   bash run_test.sh [path/to/image.png]
   ```

## Update the project to the latest version:
```bash
chmod +x update.sh
bash update.sh
```

## Source
This project is based on the original [See-through](https://github.com/shitagaki-lab/see-through) repository.