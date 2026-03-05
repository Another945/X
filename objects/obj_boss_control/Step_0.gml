///Logic

var myboss = instance_nearest(x, y, prt_boss);

//Check if the controller is within the borders AND inside the camera's view
if x > obj_camera.camera_setX[0] && x < obj_camera.camera_setX[1]
&& y > obj_camera.camera_setY[0] && y < obj_camera.camera_setY[1]
&& inside_view() {
    if canInit {
        if instance_exists(myboss) {
            if myboss.x > obj_camera.camera_setX[0] && myboss.x < obj_camera.camera_setX[1]
            && myboss.y > obj_camera.camera_setY[0] && myboss.y < obj_camera.camera_setY[1] {
                event_user(2);
                
                instance_create(x, y, obj_warning);
                
                canInit = false;
                funcion = true;
            }
            else {
                event_user(2);
                canInit = false;
                noBoss = true;
            }
        }
        else {
            event_user(2);
            canInit = false;
            noBoss = true;
        }
    }
}

//Teleport the player out if there is no boss.
if noBoss && instance_exists(prt_player) {
    if prt_player.ground {
        with prt_player {
            var i = instance_create(x, y, obj_player_teleport_out);
                i.myroom = rm_save_game;
                i.sprite_index = prt_player.sprite_teleport_out;
                i.image_xscale = image_xscale;
            instance_destroy();
        }
        noBoss = false;
    }
}

