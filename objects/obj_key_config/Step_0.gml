/// @description Logic

if instance_exists(obj_fade_in) || instance_exists(obj_fade_out)
    exit;

if !inputAssign {
    if global.keyDownPressed && option != optionMax {
        option++;
        play_sound(sfx_menu_move_2,0.7,false);
    }
    if global.keyUpPressed && option != 0 {
        option--;
        play_sound(sfx_menu_move_2,0.7,false);
    }
}

if keyboard_key == 0
    canInput = true;

if keyboard_check_pressed(vk_space)
&& canInput {
    if option < 11 {
        play_sound(sfx_menu_move_1,0.7,false);
        if !inputAssign {
            inputAssign = true;
            canAssign = false;
        }
    }
}

if global.keyPausePressed || global.keyJumpPressed {
    if option == 11 {
        fade_to_room(rm_option_menu);
        play_sound(sfx_menu_select_2,0.7,false);
    }
}

if inputAssign {
    if !canAssign {
        //Don't assign a key until all keys are released, in order
        //to prevent it immediately being assigned to the pause/jump button.
        if keyboard_key == 0
            canAssign = true;
    }
    else {
        new_key = keyboard_key;
        if new_key != 0 && new_key != vk_space {
            switch option {
                case(0): global.leftKey = new_key; break;
                case(1): global.rightKey = new_key; break;
                case(2): global.upKey = new_key; break;
                case(3): global.downKey = new_key; break;
                case(4): global.shootKey = new_key; break;
                case(5): global.jumpKey = new_key; break;
                case(6): global.dashKey = new_key; break;
                case(7): global.specialKey = new_key; break;
                case(8): global.weaponSwitchRightKey = new_key; break;
                case(9): global.weaponSwitchLeftKey = new_key; break;
                case(10): global.gigaKey = new_key; break;
            }
            option_switch_keys();
            option_refresh_keys();
            inputAssign = false;
            canAssign = false;
            canInput = false;
        }
    }
}

