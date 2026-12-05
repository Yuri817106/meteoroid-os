1. Laptop System without Nvidia
- installed:
  ```
  bootc switch ghcr.io/yuri817106/encore:latest
  ```
- Reboot to complete the rebase:
  ```
  systemctl reboot
  ```
- Then rebase to the signed image, like so:
  ```
  bootc switch --enforce-container-sigpolicy ghcr.io/yuri817106/encore:latest
  ```
- Reboot again to complete the installation
  ```
  systemctl reboot
  ```

---
2. Gaming System for AMD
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
3. Gaming System for Nvidia (Not Complete)
- installed:
  ```
  bootc switch ghcr.io/yuri817106/denia:latest
  ```
- Reboot to complete the rebase:
  ```
  systemctl reboot
  ```
- Then rebase to the signed image, like so:
  ```
  bootc switch --enforce-container-sigpolicy ghcr.io/yuri817106/denia:latest
  ```
- Reboot again to complete the installation
  ```
  systemctl reboot
  ```

---
4. Workstation System for AMD (Not Complete)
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
5. Workstation System for Nvidia (Not Complete)
- installed:
  ```
  bootc switch ghcr.io/yuri817106/tethys:latest
  ```
- Reboot to complete the rebase:
  ```
  systemctl reboot
  ```
- Then rebase to the signed image, like so:
  ```
  bootc switch --enforce-container-sigpolicy ghcr.io/yuri817106/tethys:latest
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
