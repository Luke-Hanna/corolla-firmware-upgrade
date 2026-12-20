#include "config.h"

#include <string.h>

#include "nvs.h"

#define NS "bridge"

static void get_str(nvs_handle_t h, const char *key, char *out, size_t cap, const char *dflt)
{
    size_t n = cap;
    if (nvs_get_str(h, key, out, &n) != ESP_OK || !out[0]) {
        strncpy(out, dflt, cap - 1);
        out[cap - 1] = 0;
    }
}

void config_load(config_t *c)
{
    memset(c, 0, sizeof *c);
    nvs_handle_t h;
    if (nvs_open(NS, NVS_READONLY, &h) != ESP_OK) {
        strcpy(c->pin, DEFAULT_PIN);
        strcpy(c->name, DEFAULT_NAME);
        return;
    }
    size_t n = 6;
    c->have_car = nvs_get_blob(h, "car", c->car, &n) == ESP_OK && n == 6;
    get_str(h, "pin", c->pin, sizeof c->pin, DEFAULT_PIN);
    get_str(h, "name", c->name, sizeof c->name, DEFAULT_NAME);
    // the first firmware sometimes stored a data string ("G:...") as the name
    if (!strncmp(c->name, "G:", 2) || !strncmp(c->name, "R:", 2)) strcpy(c->name, DEFAULT_NAME);
    nvs_close(h);
}

static void with_nvs(void (*fn)(nvs_handle_t, const void *, size_t, const char *), const char *key,
                     const void *val, size_t len)
{
    nvs_handle_t h;
    if (nvs_open(NS, NVS_READWRITE, &h) != ESP_OK) return;
    fn(h, val, len, key);
    nvs_commit(h);
    nvs_close(h);
}

static void put_blob(nvs_handle_t h, const void *v, size_t n, const char *k) { nvs_set_blob(h, k, v, n); }
static void put_str(nvs_handle_t h, const void *v, size_t n, const char *k) { (void)n; nvs_set_str(h, k, v); }
static void erase(nvs_handle_t h, const void *v, size_t n, const char *k) { (void)v; (void)n; nvs_erase_key(h, k); }

void config_set_car(const uint8_t addr[6]) { with_nvs(put_blob, "car", addr, 6); }
void config_forget_car(void) { with_nvs(erase, "car", NULL, 0); }
void config_set_pin(const char *pin) { with_nvs(put_str, "pin", pin, 0); }
void config_set_name(const char *name) { with_nvs(put_str, "name", name, 0); }
uint16_t config_avrcp(void)
{
    uint16_t v;
    return config_get_blob("avrcp", &v, sizeof v) ? v : DEFAULT_AVRCP;
}
uint8_t config_rcwait(void)
{
    uint8_t v;
    return config_get_blob("rcwait", &v, sizeof v) ? v : DEFAULT_RCWAIT;
}
void config_set_rcwait(uint8_t seconds) { with_nvs(put_blob, "rcwait", &seconds, sizeof seconds); }
void config_set_avrcp(uint16_t version) { with_nvs(put_blob, "avrcp", &version, sizeof version); }
void config_set_blob(const char *key, const void *buf, size_t len) { with_nvs(put_blob, key, buf, len); }
void config_erase(const char *key) { with_nvs(erase, key, NULL, 0); }

bool config_get_blob(const char *key, void *buf, size_t len)
{
    nvs_handle_t h;
    if (nvs_open(NS, NVS_READONLY, &h) != ESP_OK) return false;
    size_t n = len;
    bool ok = nvs_get_blob(h, key, buf, &n) == ESP_OK && n == len;
    nvs_close(h);
    return ok;
}
