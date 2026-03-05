/// @description Get an extra life

if global._lives < 9
    global._lives++;

play_sound(sfx_menu_select_2,0.7,false);

instance_destroy();

