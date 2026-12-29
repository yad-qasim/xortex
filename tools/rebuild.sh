#!/bin/bash
exec > /home/xorex/rebuild.log 2>&1
set -x
cd /home/xorex
rm -rf fp patch
tar xf fp.tar
echo "--- applying append to squashfs"
mksquashfs /home/xorex/patch /home/xorex/surgery/iso-root/live/filesystem.squashfs -comp gzip
echo APPEND-RC=$?
ls -la /home/xorex/surgery/iso-root/live/filesystem.squashfs
echo "--- rebuilding iso"
cd /home/xorex/surgery/iso-root
rm -f /home/xorex/surgery/xortex-1.3.iso /home/xorex/x13.iso
eval xorriso -as mkisofs -o /home/xorex/surgery/xortex-1.3.iso \
  -V XORTEX -J -R -l \
  -isohybrid-mbr /home/xorex/donor.bin \
  -partition_offset 16 \
  -c boot.catalog -b boot/isolinux/isolinux.bin \
  -no-emul-boot -boot-load-size 4 -boot-info-table \
  -eltorito-alt-boot \
  -e boot/grub/efi.img -no-emul-boot -isohybrid-gpt-basdat \
  .
echo XORRISO-RC=$?
ln -sf /home/xorex/surgery/xortex-1.3.iso /home/xorex/x13.iso
sha256sum /home/xorex/surgery/xortex-1.3.iso > /home/xorex/x13.sha256
chmod 644 /home/xorex/x13.sha256 /home/xorex/surgery/xortex-1.3.iso 2>/dev/null
echo REBUILD-COMPLETE
