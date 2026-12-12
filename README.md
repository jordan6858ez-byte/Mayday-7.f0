
Mayday 7.f0

A custom, atomic Fedora-based operating system built using Universal Blue.

Overview

Mayday 7.f0 is a custom Linux distribution designed to provide a reliable, immutable desktop experience powered by Fedora Atomic and cloud-native container technology. System updates are delivered as atomic OCI images, ensuring safe rollbacks and a clean base system.

Features

• Atomic Updates: Built on Fedora Atomic / bootc for reliable, image-based system updates and instant rollbacks.
• Custom Pre-installed Software: Includes curated system packages and utilities configured out of the box.
• Flatpak Ready: Seamless support for containerized desktop applications via Flathub.
• Hardware & Driver Support: Inherits Universal Blue's out-of-the-box codecs, kernel tweaks, and hardware enablement.

Installation


1. Fresh Install (ISO)

Download the latest .iso installer from the Releases page (or build artifacts) and flash it to a USB drive using Rufus or Fedora Media Writer, or boot it directly inside a virtual machine (such as VMware or QEMU/KVM).

2. Rebase from an Existing Fedora Atomic System

If you are already running Fedora Silverblue, Kinoite, or another Universal Blue image, you can switch directly to Mayday 7.f0:
1. First, rebase to the unsigned image to install the signing keys:bash
rpm-ostree rebase ostree-unverified-registry:ghcr.io/<your-github-username>/mayday-7-f0:latest
Use code with caution.
2. Reboot your system:bash
systemctl reboot
Use code with caution.
3. Rebase to the signed image:bash
rpm-ostree rebase ostree-image-signed:docker://ghcr.io/<your-github-username>/mayday-7-f0:latest
Use code with caution.
4. Reboot once more to complete the setup:bash
systemctl reboot
Use code with caution.

Verification

All images are cryptographically signed with Sigstore Cosign. You can verify the container image signature using the cosign.pub key included in this repository:
bash
cosign verify --key cosign.pub ghcr.io/<your-github-username>/mayday-7-f0
Use code with caution.

Acknowledgements

• Built with the Universal Blue Image Template.
• Powered by Fedora Linux.
