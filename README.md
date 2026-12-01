# Host SearXNG on your Android device without root or Shizuku needed.

## Install Termux: https://f-droid.org/packages/com.termux/

Download the scripts `install_dependencies_searxng.sh`, `setup_searxng.sh`, `update_searxng.sh` and `start_searxng.sh`

Run the following in this specific order:

### Update Termux packages
```
pkg update && pkg update
```
### Allow executing the scripts
```
chmod +x install_dependencies_searxng.sh
chmod +x setup_searxng.sh
chmod +x update_searxng.sh
chmod +x start_searxng.sh
```
### Now run the scripts in the following order:
```
./install_dependencies_searxng.sh
./setup_searxng.sh
./start_searxng.sh
```
### To update the instance, run this command:
```
./update_searxng.sh
```
