/// @description Logic
event_inherited();

if !global.frozen {
    if homeInit {
        if instance_exists(prt_player) {
            direction = point_direction(x, y, prt_player.x, prt_player.y);
        }
    }
    
    image_speed = 1/3;
    speed = spd;
}
else {
    speed = 0;
}

