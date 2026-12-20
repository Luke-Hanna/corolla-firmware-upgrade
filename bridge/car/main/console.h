// USB console: ~commands from the PC, status reports to it.
#pragma once
#include <stdbool.h>

void console_start(void);
void console_report(void);
bool console_test_mode(void);
