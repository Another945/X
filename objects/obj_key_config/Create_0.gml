/// @description Key Config

menu[0] = "LEFT";
menu[1] = "RIGHT";
menu[2] = "UP";
menu[3] = "DOWN";
menu[4] = "X-BUSTER, Z-SABER";
menu[5] = "JUMP";
menu[6] = "DASH";
menu[7] = "SPECIAL WEAPONS";
menu[8] = "WEAPON SELECT R";
menu[9] = "WEAPON SELECT L";
menu[10] = "GIGA ATTACK";
menu[11] = "BACK";
option_refresh_keys(); //Initiate key variables

optionMax = array_length_1d(menu)-1;
option = 0;

canInput = true;
inputAssign = false;
canAssign = false;

instance_create(x, y, obj_fade_in); //Create fade in

