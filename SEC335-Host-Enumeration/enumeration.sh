#!/bin/bash
# SEC-335 – one command per line, each to its own file

mkdir -p /tmp/enumeration
chmod 700 /tmp/enumeration
cd /tmp/enumeration

id > 01_id.txt

ps aux > 02_ps_aux.txt

ss -atun > 03_ss_atun.txt

systemctl list-units --type=service --state=running --no-pager > 04_services.txt

cut -d: -f1 /etc/passwd > 05_users.txt

cut -d: -f1 /etc/group > 06_groups.txt

getent group sudo > 07_sudo_group.txt

ip addr > 08_network.txt
ip route >> 08_network.txt
cat /etc/resolv.conf >> 08_network.txt

sudo ufw status verbose > 09_firewall.txt

ip neigh show > 10_arp.txt

dpkg -l samba smbclient samba-common 2>&1 > 11_smb.txt

uname -a > 12_uname.txt

sudo -l > 13_sudo_l.txt

who > 14_sessions.txt
last -n 10 >> 14_sessions.txt

history | wc -l > 15_history.txt
history | awk '{print $2}' >> 15_history.txt

printenv USER HOME SHELL LANG TERM > 16_env.txt
printenv | cut -d= -f1 >> 16_env.txt

stat -c '%a %A %U %G %n' /usr/bin/passwd /usr/bin/chage /usr/bin/su /usr/bin/mount /usr/bin/umount > 17_suid_sgid.txt
find / -perm -4000 -type f 2>/dev/null | head -50 >> 17_suid_sgid.txt
find / -perm -2000 -type f 2>/dev/null | head -30 >> 17_suid_sgid.txt

getcap /usr/bin/ping /usr/bin/traceroute /usr/bin/arping > 18_capabilities.txt

crontab -l > 19_scheduled.txt
systemctl list-timers --all --no-pager >> 19_scheduled.txt
cat /etc/crontab >> 19_scheduled.txt
ls -l /etc/cron.d /etc/cron.hourly /etc/cron.daily /etc/cron.weekly /etc/cron.monthly >> 19_scheduled.txt

dpkg -l apparmor > 20_apparmor.txt
systemctl status apparmor --no-pager >> 20_apparmor.txt

dpkg -l > 21_packages.txt

uname -srv > 22_kernel.txt

df -h > 23_filesystems.txt
lsblk >> 23_filesystems.txt
findmnt >> 23_filesystems.txt

ssh -V > 24_ssh.txt 2>&1
ls -ld ~/.ssh >> 24_ssh.txt 2>&1
ls -l /etc/ssh/sshd_config >> 24_ssh.txt
ssh -G localhost >> 24_ssh.txt 2>&1
sudo sshd -t >> 24_ssh.txt 2>&1
find /home /root -name authorized_keys -ls 2>/dev/null >> 24_ssh.txt

ls -l /etc/shadow > 25_shadow.txt
test -r /etc/shadow >> 25_shadow.txt

ls -l /var/log/auth.log > 26_auth.txt 2>&1
sudo journalctl -u ssh -n 20 --no-pager >> 26_auth.txt 2>&1

lxc --version > 27_containers.txt 2>&1
lxd --version >> 27_containers.txt 2>&1
systemd-detect-virt >> 27_containers.txt
snap list lxd >> 27_containers.txt 2>&1
snap services lxd >> 27_containers.txt 2>&1
ls -l /var/snap/lxd/common/lxd/unix.socket /var/lib/lxd/unix.socket /run/lxd.socket 2>/dev/null >> 27_containers.txt

cat /sys/module/apparmor/parameters/enabled > 28_apparmor_enabled.txt

findmnt -t nfs,nfs4,cifs > 29_shares.txt 2>&1
cat /etc/exports >> 29_shares.txt 2>&1
command -v exportfs >> 29_shares.txt 2>&1

hostname > 30_hostname.txt
hostname -f >> 30_hostname.txt
hostname -d >> 30_hostname.txt
hostnamectl >> 30_hostname.txt
command -v realm >> 30_hostname.txt 2>&1
domainname >> 30_hostname.txt 2>&1

ls -ld /tmp /var/tmp /tmp/enumeration /etc /usr/bin /usr/sbin /var/log /opt > 31_world_writable.txt
find /etc /usr /var /opt /tmp -type d -perm -0002 2>/dev/null | head -40 >> 31_world_writable.txt
find /etc /usr /var /opt -type f -perm -0002 2>/dev/null | head -20 >> 31_world_writable.txt

ls -l /proc/$$/fd > 32_open_files.txt
command -v lsof >> 32_open_files.txt
lsof -p $$ >> 32_open_files.txt 2>&1
lsof +L1 2>/dev/null | head -20 >> 32_open_files.txt
