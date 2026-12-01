# Host SearXNG on your Android device without root or Shizuku.

## Install Termux: https://f-droid.org/packages/com.termux/

Download the scripts `install_dependencies_searxng.sh`, `setup_searxng.sh`, `update_searxng.sh`, `start_searxng.sh`, `stop_searxng.sh` and `uninstall_searxng.sh`.

Open Termux and run `termux-setup-storage` then open your file manager and add all of the scripts into the Termux directory.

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
chmod +x stop_searxng.sh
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
Once you're done, head to http://127.0.0.1:8888
To set it as your default search engine, copy this
```
http://127.0.0.1:8888/search?q=%s
```
### To uninstall the instance, run this command: 
```
chmod +x uninstall_searxng.sh
./uninstall_searxng,sh
```
NOTE: hosting this through a domain does not guarantee it becoming an official SearXNG insance as per their policies.

You can also access it through Tailscale https://f-droid.org/packages/com.tailscale.ipn/
