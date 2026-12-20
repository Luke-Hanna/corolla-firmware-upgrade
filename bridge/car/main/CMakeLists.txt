idf_component_register(
    SRCS "main.c" "audio.c" "avlog.c" "bt.c" "config.c" "console.c" "gps.c" "gpslog.c" "navdata.c" "phone.c"
    REQUIRES common bt nvs_flash esp_driver_i2s esp_driver_uart esp_driver_gpio esp_timer)
