idf_component_register(SRCS "main.c"
                       REQUIRES common bt nvs_flash esp_driver_i2s esp_driver_uart esp_timer esp_ringbuf)
