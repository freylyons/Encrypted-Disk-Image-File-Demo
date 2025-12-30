image_name := "encrypted.img"
device_name := "my_disk"
mountpoint := "./mnt"
sep := "--------------------------------------"

init:
  #!/usr/bin/env bash
  echo "creating image file {{image_name}}"
  truncate -s 20G {{image_name}} &&
  echo "encrypting image file ..."
  cryptsetup luksFormat {{image_name}} &&
  echo "mapping encrypted image to block device {{device_name}}"
  sudo cryptsetup open {{image_name}} {{device_name}} &&
  echo "creating EXT4 filesystem on device"
  sudo mkfs.ext4 /dev/mapper/{{device_name}} &&
  echo "creating mountpoint at {{mountpoint}}" &&
  mkdir -p {{mountpoint}} &&
  echo "performing first time mount" &&
  sudo mount /dev/mapper/{{device_name}} {{mountpoint}} &&
  sudo chown -R 1000:1000 {{mountpoint}} &&
  echo "init complete";
  
mount:
  #!/usr/bin/env bash
  sudo cryptsetup open {{image_name}} {{device_name}} &&
  echo "mapped encrypted image file {{image_name}} to block device {{device_name}}"
  sudo mount /dev/mapper/{{device_name}} {{mountpoint}} &&
  echo "mounted device {{device_name}} on {{mountpoint}}" &&
  echo "hint: type \`ls -l /dev/mapper/\` to verify the encrypted image is available as a device" &&
  echo "hint: type \`tree\` to verify the filesystem is mounted";

unmount:
  #!/usr/bin/env bash
  sudo umount {{mountpoint}} &&
  echo "unmounted {{mountpoint}}" &&
  sudo cryptsetup close {{device_name}} &&
  echo "unmapping {{device_name}} and re-locking encrypted file {{image_name}}" &&
  echo "hint: type \`tree\` to verify the filesystem is no longer mounted" &&
  echo "hint: type \`ls -l /dev/mapper/\` to verify the device is no longer open";

status:
  #!/usr/bin/env bash
  echo "mounts:" &&
  tree &&
  echo "{{sep}}" &&
  echo "devices:" &&
  ls -l /dev/mapper/
  echo "{{sep}}";

  
