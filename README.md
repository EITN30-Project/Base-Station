# Step 1
Set up a TUN interface and IP tables for the base station
```bash
chmod +x startup.sh # if needed, make it executable
./startup.sh
```
# Step 2
Set up venv in project directory: `/home/eitn30_base/Base-Station`
```bash
python3 -m venv venv
source venv/bin/activate
pip3 install -r requirements.txt
```
# Step 3
Run tests to check radio connection
```bash
cd nrf/
python3 nrf-test-v2.py
python3 nrf-rxtx-test-v2.py
```
# Step 4
Open up TUN loop in one terminal
```bash
cd tun/
python3 open_tun_loop.py
```

