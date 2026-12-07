#!/system/bin/sh
# D3V Performance Mode v1.1 - wait for boot, apply, then re-apply to beat vendor resets
LOG=/data/adb/modules/d3v_performance/apply.log

apply_all() {
  for p in /sys/devices/system/cpu/cpufreq/policy*; do
    echo performance > "$p/scaling_governor" 2>>"$LOG"
    cat "$p/scaling_max_freq" > "$p/scaling_min_freq" 2>>"$LOG"
  done
  GPU=/sys/class/kgsl/kgsl-3d0
  echo performance > "$GPU/devfreq/governor" 2>>"$LOG"
  if [ -f "$GPU/devfreq/max_freq" ]; then
    cat "$GPU/devfreq/max_freq" > "$GPU/devfreq/min_freq" 2>>"$LOG"
  fi
  echo 0 > "$GPU/min_pwrlevel" 2>>"$LOG"
  echo 0 > "$GPU/max_pwrlevel" 2>>"$LOG"
  echo "apply: cpu0=$(cat /sys/devices/system/cpu/cpufreq/policy0/scaling_governor 2>/dev/null) cpu4=$(cat /sys/devices/system/cpu/cpufreq/policy4/scaling_governor 2>/dev/null) gpu=$(cat $GPU/devfreq/governor 2>/dev/null) pwr=$(cat $GPU/min_pwrlevel 2>/dev/null)" >> "$LOG"
}

(
  until [ "$(getprop sys.boot_completed)" = "1" ]; do sleep 3; done
  echo "=== boot completed, applying ===" >> "$LOG"
  n=0
  while [ $n -lt 5 ]; do
    apply_all
    n=$((n+1))
    sleep 20
  done
  echo "=== done ===" >> "$LOG"
) &
