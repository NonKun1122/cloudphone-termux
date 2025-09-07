#!/data/data/com.termux/files/usr/bin/bash

echo "📲 Cloud Phone Auto Setup for Termux"
echo "-----------------------------------"

# อัปเดต Termux
pkg update -y && pkg upgrade -y
pkg install git curl wget openssh python -y

# ติดตั้ง Oracle CLI (เอาไว้สั่งสร้าง VPS จาก Termux)
pip install oci-cli --break-system-packages

# สร้าง SSH key (เอาไว้ล็อกอินเข้า VPS)
if [ ! -f ~/.ssh/id_rsa.pub ]; then
    echo "🔑 กำลังสร้าง SSH Key..."
    ssh-keygen -t rsa -b 4096 -f ~/.ssh/id_rsa -N ""
fi

echo "✅ SSH Key พร้อมใช้งานแล้ว"
echo "-----------------------------------"

# (ตรงนี้เป็นตัวอย่างคำสั่งสร้าง VPS ของ Oracle Cloud)
# ❗ คุณต้องแก้ค่า --compartment-id และ --image-id ให้ตรงกับของคุณเอง

echo "⚡ กำลังสร้าง VPS บน Oracle Cloud..."
oci compute instance launch \
  --availability-domain "Uocm:AP-BANGKOK-1-AD-1" \
  --compartment-id "ocid1.compartment.oc1..xxxxxxxxxx" \
  --shape "VM.Standard.A1.Flex" \
  --shape-config '{"ocpus":1,"memoryInGBs":4}' \
  --image-id "ocid1.image.oc1.ap-bangkok-1.xxxxxxxx" \
  --ssh-authorized-keys-file ~/.ssh/id_rsa.pub \
  --display-name "CloudPhone"

echo "-----------------------------------"
echo "🎉 เสร็จแล้ว! รอ VPS เปิด จากนั้นใช้ NoMachine เชื่อมต่อได้เลย"
