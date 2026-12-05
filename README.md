Not Gaming
- installed:
  ```
  bootc switch ghcr.io/yuri817106/shorekeeper:latest
  ```
- Reboot to complete the rebase:
  ```
  systemctl reboot
  ```
- Then rebase to the signed image, like so:
  ```
  bootc switch --enforce-container-sigpolicy ghcr.io/yuri817106/shorekeeper:latest
  ```
- Reboot again to complete the installation
  ```
  systemctl reboot
  ```

---
AMD Gaming
- installed:
  ```
  bootc switch ghcr.io/yuri817106/aemeath:latest
  ```
- Reboot to complete the rebase:
  ```
  systemctl reboot
  ```
- Then rebase to the signed image, like so:
  ```
  bootc switch --enforce-container-sigpolicy ghcr.io/yuri817106/aemeath:latest
  ```
- Reboot again to complete the installation
  ```
  systemctl reboot
  ```

---
## Verification

These images are signed with [Sigstore](https://www.sigstore.dev/)'s [cosign](https://github.com/sigstore/cosign). You can verify the signature by downloading the `cosign.pub` file from this repo and running the following command:

```bash
cosign verify --key cosign.pub ghcr.io/yuri817106/meteoroid-os
```
