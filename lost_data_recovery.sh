#!/bin/bash

echo "Creating virtual disk..."
dd if=/dev/zero of=lostdata.img bs=1M count=200

echo "Formatting as FAT32..."
mkfs.vfat lostdata.img

echo "Creating mount point..."
mkdir -p ~/recovery_mount

echo "Mounting image..."
sudo mount -o loop lostdata.img ~/recovery_mount

echo "Creating files..."
echo "Cybersecurity Lab File 1" > ~/recovery_mount/file1.txt
echo "Important Assignment Data" > ~/recovery_mount/file2.txt
echo "Network Security Notes" > ~/recovery_mount/file3.txt

echo "Files before deletion:"
ls ~/recovery_mount

echo "Deleting files..."
rm ~/recovery_mount/file2.txt
rm ~/recovery_mount/file3.txt

echo "Files after deletion:"
ls ~/recovery_mount

echo "Unmounting image..."
sudo umount ~/recovery_mount

echo "Launching PhotoRec recovery tool..."
sudo photorec lostdata.img
