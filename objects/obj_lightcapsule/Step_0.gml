/// @description Main logic

switch floor(image_index) {
    case(0): image_speed = 1/16; break;
    case(2): image_speed = 1/8; break;
    default: image_speed = 1/12; break;
}

if state == 0 {
    if instance_exists(prt_player) {
        if prt_player.y <= bbox_bottom && prt_player.y >= bbox_top {
            if abs(prt_player.x-x) <= 32 {
                state = 1;
                play_music(bgm_dr_light,0.7,true);
            }
        }
    }
}
//Talk with player
else if state == 1 {
    //Player control
    with prt_player {
        lock_player(true);
        
        if ground
            sprite_index = sprite_idle;
        else
            sprite_index = sprite_jump;
    }
    
    barrierIndex = !barrierIndex; //flicker between 0 and 1.
    
    if timer <= 75 {
        if timer <= 30
            drawLight = false;
        else
            drawLight = true;
    }
    else {
        drawLight2 = true;
        lightIndex += 1/16;
        
        //Create text
        if timer == 100 {
            var myText = instance_create(x, y, obj_dialogue);
            for(var i = 0; i <= (textEnd-textStart); i++) {
                myText.name[i] = dialogue_get_name(dialogue_lightcapsules,textStart+i);
                myText.dialogue[i] = dialogue_get_text(dialogue_lightcapsules,textStart+i);
            }
        }
        
        if timer > 102 && !instance_exists(obj_dialogue) {
            timer = 0;
            state = 2;
        }
    }
    
    timer++;
}
//Light's message has ended
else if state == 2 {
    barrierIndex = !barrierIndex; //flicker between 0 and 1.
    drawLight2 = false;
    if timer <= 60 {
        if timer >= 30
            drawLight = false;
        else
            drawLight = true;
    }
    else {
        //The barrier goes down
        if timer mod 4 == 1 {
            barrierSegments = max(barrierSegments-1,0);
        }
    }
    
    if timer >= 100 {
        timer = 0;
        state = 3;
        
        //Unlock the player
        lock_player(false);
            
        if instance_exists(obj_stage_control) {
            obj_stage_control.alarm[0] = 1; //Play the stage music again.
        }
    }
    
    timer++;
}
//Ready to enter
else if state == 3 {
    var myPlayer = instance_place(x, y, prt_player);
    if myPlayer {
        lock_player(true);
        
        timer = 0;
        state = 4;
    }
}
//Getting the armor
else if state == 4 {
    var myPlayer = instance_place(x, y, prt_player);
    myPlayer.x = (x-4)+45; //Snap the player in the center
    with myPlayer {
        if myPlayer.function_state != 4 {
            if ground
                sprite_index = sprite_idle;
            else
                sprite_index = sprite_jump;
        }
    }
    
    timer++;
    if timer == 96
        drawLightning = true;
        
    if timer >= 96 {
        lightningIndex += 6/10;
        if lightningIndex >= 6 {
            drawLightning = false;
        }
    }
    
    if timer == 100 {
        //Flash
        sprite_index = spr_lightcapsule_shock;
    }
    
    if timer == 108 {
        sprite_index = spr_lightcapsule;
        global.armor[ID] = true; //Unlock the armor here
    }
    
    if timer < 140 {
        image_speed = 1;
    }
    else {
        image_speed = 0;
        image_index = 0;
        if timer == 210 {
            myPlayer.function_state = 4;
        }
        
        if timer >= 270 {
            lock_player(false);
            timer = 0;
            state = 5;
        }
    }
}
//Done
else if state == 5 {
    image_speed = 0;
    image_index = 0;
    
    if !inside_view() {
        if instance_exists(mysolid1)
            with mysolid1 instance_destroy();
        if instance_exists(mysolid2)
            with mysolid2 instance_destroy();
            
        instance_destroy();
    }
}

//Icon animate
if !global.frozen {
    iconIndex = image_index + (ID*4);
}

