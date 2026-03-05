/// @description Logic

if instance_exists(obj_fade_in) || instance_exists(obj_fade_out)
    exit;

if global.keyDownPressed && option != optionMax {
    option++;
    play_sound(sfx_menu_move_2,0.7,false);
}
if global.keyUpPressed && option != 0 {
    option--;
    play_sound(sfx_menu_move_2,0.7,false);
}

if global.keyPausePressed || global.keyJumpPressed {
    play_sound(sfx_menu_select_2,0.7,false);
    switch option {
        case(0):
            with obj_global init_game(); //Refresh/reset everything
            if global.keyRight
                fade_to_room(rm_debug_menu);
            else
                fade_to_room(rm_character_select);
        break;
        case(1): fade_to_room(rm_data_select); break;
        case(2): fade_to_room(rm_option_menu); break;
        case(3): game_end(); break;
    }
}

