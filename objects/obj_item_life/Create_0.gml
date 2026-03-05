/// @description Life
event_inherited();

animationSpeed = 1/6;

switch global.character {
    case(char_x): sprite_index = spr_life_x; break;
    case(char_zero): sprite_index = spr_life_zero; break;
}

