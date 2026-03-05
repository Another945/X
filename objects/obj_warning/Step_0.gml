/// @description Animation and placement
if state == 0 {
    image_xscale += 0.05;
    if image_xscale >= 1 {
        image_xscale = 1;
        state = 1;
    }
}
else if state == 1 {
    var spd = 8;
    colour += colDir * spd;
    if colour <= spd
        colDir = 1;
    if colour >= 255-spd
        colDir = -1;
    stateTimer++;
    if stateTimer >= 240 {
        stateTimer = 0;
        state = 2;
    }
}
else {
    image_xscale -= 0.1;
    if image_xscale <= 0 {
        with instance_nearest(x, y, prt_boss) function_state = 0;
        instance_destroy();
    }
}

x = round(__view_get( e__VW.XView, 0 )+(__view_get( e__VW.WView, 0 )/2));
y = round(__view_get( e__VW.YView, 0 )+80);

