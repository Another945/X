///Draw the boss healthbar

if !funcion || instance_exists(obj_warning)
    exit;
    
if instance_exists(prt_boss) {
    var myboss = instance_nearest(x, y, prt_boss);
    
    //Healthbar
    var X = view_xview[0]+(view_wview[0]-24);
    var Y = view_yview[0]+((view_hview[0]/2)-24);
    
    draw_set_alpha(1);
    draw_set_colour(c_white);
    
    //Main Player Healthbar
    draw_sprite_ext(spr_boss_healthbar,healthIndex,X,Y,1,1,0,c_white,1);
    
    //Player healthbar components
    for(var i = 0; i <= floor(myboss.healthpoints_start/2)-3; i++) {
        draw_sprite(spr_healthbar_components,i==floor(myboss.healthpoints_start/2)-3,X,Y-(2*i));
    }
    
    //Draw health
    redHealth = max(redHealth-0.2, healthDisplay);
    if redHealth > 0 {
        draw_set_colour(c_red);
        draw_rectangle(X-3,Y+4,X+2,(Y+4)-ceil(redHealth-1),false);
    }
    if healthDisplay > 0 {
        draw_set_colour(c_lime);
        draw_rectangle(X-3,Y+4,X+2,(Y+4)-ceil(healthDisplay-1),false);
    }
    
    if healthFunction {
        healthDisplay = min(healthDisplay+1, myboss.healthpoints);
        
        if healthDisplay < myboss.healthpoints-1 {
            if healthDisplay mod 3 == 1
                play_sound(sfx_healthbar_fill,0.7,false);
        }
        else {
            if healthDisplay == myboss.healthpoints-1 { //Stop the sound just before the fill ends.
                audio_stop_sound(sfx_healthbar_fill);
                if !battle {
                    event_user(1); //Start the battle
                }
            }
        }
    }
    
    draw_set_colour(c_white);
}

