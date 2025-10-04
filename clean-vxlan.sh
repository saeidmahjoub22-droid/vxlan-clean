#!/bin/bash

# مرحله ۱: توقف و غیرفعال کردن سرویس‌ها و timer ها
echo "توقف و غیرفعال کردن سرویس‌ها و timer ها..."
systemctl stop vxlan-health-smart.service 2>/dev/null
systemctl disable vxlan-health-smart.service 2>/dev/null
rm -f /etc/systemd/system/vxlan-health-smart.service
rm -f /etc/systemd/system/vxlan-health-smart.timer
systemctl daemon-reload
systemctl reset-failed

# مرحله ۲: حذف اینترفیس‌های VXLAN
echo "حذف اینترفیس‌های VXLAN..."
for iface in $(ip -d link show type vxlan | awk '{print $2}' | tr -d ':'); do
    echo "حذف اینترفیس: $iface"
    ip link delete "$iface" 2>/dev/null
done

# مرحله ۳: بررسی وضعیت
echo "بررسی وضعیت..."
ip -d link show type vxlan
ip route | grep 192.168
