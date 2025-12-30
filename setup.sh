#!/usr/bin/env bash
# dd if=/dev/zero of=encrypted.img bs=1M count=20480 status=progress
truncate -s 20G encrypted.img
cryptsetup luksFormat encrypted.img
sudo cryptsetup open encrypted.img encrypted_device_image
# ls /dev/mapper
sudo mkfs.ext4 /dev/mapper/encrypted_device_image
mkdir -p $(pwd)/mnt
sudo mount /dev/mapper/encrypted_device_image $(pwd)/mnt
