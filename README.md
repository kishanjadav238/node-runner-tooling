# Node Runner Tooling
Systemd template, monitoring script, and logrotate config for running blockchain testnet nodes.

## Files
- `systemd/sample-node.service` – systemd unit you can adapt to any binary.
- `scripts/monitor.sh` – small watchdog; restart service if down.
- `logrotate/mychain` – example log rotation.

## Quickstart
1. Copy and edit the systemd unit:
   ```bash
   sudo cp systemd/sample-node.service /etc/systemd/system/mychain.service
   sudo systemctl daemon-reload
   sudo systemctl enable mychain --now
   ```
2. Run the monitor (optional, via cron):
   ```bash
   sudo ./scripts/monitor.sh mychain.service
   ```
3. Install log rotation:
   ```bash
   sudo cp logrotate/mychain /etc/logrotate.d/
   ```

## Notes
- Replace paths and usernames to match your setup.
- Use firewall and backups; security first.
