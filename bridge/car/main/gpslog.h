// GPS flight recorder: first fix, then one sample a minute (measured message rate,
// satellites, accuracy, position), kept in NVS across power-off. At boot the last
// session that got any sample becomes the "previous" log, like avlog.
#pragma once
void gpslog_boot(void);     // after NVS is up
void gpslog_tick(void);     // from the main loop
void gpslog_print(void);
