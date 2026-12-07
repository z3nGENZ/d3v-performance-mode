# D3V Performance Mode

Root module that pins the phone to full performance: CPU governors to
`performance` with min=max frequency on both clusters, GPU power levels to max.
Thermal protections are deliberately left untouched.

- Root folder: **Magisk v1.1** source (Moto G67 Power, Snapdragon 7s Gen 2)
- `ksu/`: **KernelSU v1.2** variant (sepolicy retargeted to KernelSU domains)
- The `.zip` files are the flashable builds. Revert = disable module + reboot.
