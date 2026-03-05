/// @description Draw Light Capsule

draw_self();

if drawLightning {
    draw_sprite_ext(spr_lightcapsule_lightning,lightningIndex,x,y,1,1,0,c_white,1);
    draw_sprite_ext(spr_lightcapsule_lightning_2,lightningIndex,x+43,y,1,1,0,c_white,1);
    draw_sprite_ext(spr_lightcapsule_lightning,lightningIndex,x+86,y,-1,1,0,c_white,1);
}

if (drawLight || (!drawLight && barrierIndex == 0)) && barrierSegments != 0 {
    var width = sprite_get_width(spr_lightcapsule_flash);
    var height = sprite_get_height(spr_lightcapsule_flash);
    var top;
    if barrierSegments == 3
        top = 0;
    else if barrierSegments == 2
        top = 56;
    else
        top = 80;
    for(var i = 0; i < barrierSegments; i++) {
        draw_sprite_part(spr_lightcapsule_flash,barrierIndex,0,top,width,height-top,x-4,(y+top)-4);
    }
}
    
if barrierIndex == 1 && drawLight2
    draw_sprite(spr_lightcapsule_hologram,lightIndex,x,y);
    
if state < 4
    draw_sprite(spr_lightcapsule_icons,floor(iconIndex),x+37-4,y+25-4);

