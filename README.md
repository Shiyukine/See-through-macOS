# See-through on macOS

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