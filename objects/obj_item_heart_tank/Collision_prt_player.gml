/// @description Raise the player's maximum health

global.heartTanks[global.character] += 1;
global.heartTank_collected[global.character,ID] = true;

play_sound(sfx_menu_select_2,0.7,false);

instance_destroy();

