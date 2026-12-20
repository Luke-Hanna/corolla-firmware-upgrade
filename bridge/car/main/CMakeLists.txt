idf_component_register(
    SRCS "main.c" "audio.c" "avlog.c" "bt.c" "config.c" "console.c" "gps.c" "gpslog.c" "nav.c" "navdata.c" "phone.c"
         "../../route/route.c" "../../route/guide.c" "../../route/keycode.c"
    INCLUDE_DIRS "." "../../route"
    REQUIRES common bt nvs_flash esp_driver_i2s esp_driver_uart esp_driver_gpio esp_timer esp_partition)
