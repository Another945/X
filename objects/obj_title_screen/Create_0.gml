/// @description Title Screen

menu[0] = "NEW GAME";
menu[1] = "CONTINUE";
menu[2] = "OPTION";
menu[3] = "EXIT";
optionMax = array_length_1d(menu)-1;
option = 0;

instance_create(x, y, obj_fade_in); //Create fade in

