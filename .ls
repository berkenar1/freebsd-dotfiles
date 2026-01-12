#
#  This file is read when going to multi-user and its contents piped thru
#  ``sysctl'' to adjust kernel values.  ``man 5 sysctl.conf'' for details.
#

# Uncomment this to prevent users from seeing information about processes that
# are being run under another UID.
#security.bsd.see_other_uids=0
vfs.zfs.vdev.min_auto_ashift=12
# KDE set up
net.local.stream.recvspace=65536
net.local.stream.sendspace=65536

kern.init_shutdown_timeout="900"

kern.sched.preempt_thresh=224
# Etkileşimli uygulamaların önceliğini artırır
kern.sched.slice=3

# Chromium/Firefox gibi tarayıcıların donmasını engeller (Shared Memory artırımı)
kern.ipc.shm_allow_removed=1
kern.ipc.shmmax=671088640
kern.ipc.shmall=32768

# Mouse ve Klavye tepkimesini iyileştirir (Event timer)
kern.eventtimer.timer="HPET"

# --- Power Saving ---
# Suspend to RAM when lid closes (S3 state)
hw.acpi.lid_switch_state=S3

# Power down PCI devices that have no driver loaded (e.g. SD card reader if unused)
hw.pci.do_power_nodriver=3

# Audio chip power saving (timeout in seconds)

kern.timecounter.alloweddeviation=0 
hw.usb.uaudio.buffer_ms=2
hw.snd.latency=0

# --- Intel HWP (Hardware P-States) Tuning ---
# 0 (Performance) to 100 (Power Save). 
# 50 is a good "Balanced" setting for laptop use.
# You can set this to 80 or 100 to force cool/quiet running on battery.
dev.hwpstate_intel.0.epp=50
dev.hwpstate_intel.1.epp=50
dev.hwpstate_intel.2.epp=50
dev.hwpstate_intel.3.epp=50
dev.hwpstate_intel.4.epp=50
dev.hwpstate_intel.5.epp=50

# Increase file watchers (essential for KDE, VS Code, IntelliJ)
kern.maxfiles=200000


# # Adjust mbuf cluster settings
kern.ipc.nmbclusters=262144
kern.ipc.nmbjumbop=131072  


#################################
## Network performance tuning
##
## The default values for many of these sysctls are optimized for the latencies
## of a local network. The modifications below should result in better TCP
## performance over connections with a larger RTT (like the internet), but at
## the expense of higher memory utilization.
##
## source: trust me, bro
################################
kern.ipc.maxsockbuf=2097152
kern.ipc.soacceptqueue=1024
kern.ipc.somaxconn=1024
net.inet.tcp.abc_l_var=44
net.inet.tcp.cc.abe=1
net.inet.tcp.cc.algorithm=htcp
net.inet.tcp.cc.htcp.adaptive_backoff=1
net.inet.tcp.cc.htcp.rtt_scaling=1
net.inet.tcp.ecn.enable=1
net.inet.tcp.fast_finwait2_recycle=1
net.inet.tcp.fastopen.server_enable=1
net.inet.tcp.finwait2_timeout=5000
net.inet.tcp.initcwnd_segments=44
net.inet.tcp.keepcnt=2
net.inet.tcp.keepidle=62000
net.inet.tcp.keepinit=5000
net.inet.tcp.minmss=536
net.inet.tcp.msl=2500
net.inet.tcp.mssdflt=1448
net.inet.tcp.nolocaltimewait=1
net.inet.tcp.recvbuf_max=2097152
net.inet.tcp.recvspace=65536
net.inet.tcp.sendbuf_inc=65536
net.inet.tcp.sendbuf_max=2097152
net.inet.tcp.sendspace=65536
net.local.stream.recvspace=65536
net.local.stream.sendspace=65536

#######################
## Desktop optimizations
########################
## Prevent shared memory from being swapped to disk.
kern.ipc.shm_use_phys=1
#
## Increase scheduler preemption threshold for snappier GUI experience.
#
## Allow unprivileged users to mount things.
vfs.usermount=1
#
## Don't switch virtual consoles back and forth on suspend.
## With some graphics cards, switching to a different VT breaks hardware acceleration.
## https://github.com/freebsd/drm-kmod/issues/175
kern.vt.suspendswitch=0
