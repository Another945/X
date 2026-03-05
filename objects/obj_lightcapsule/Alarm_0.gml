/// @description Check and create collision

//If the player is playing as Zero and the armor is not for him
if (global.character == char_zero && (ID != armor_black || global.armor[ID]))
|| (global.character == char_x && (ID == armor_black || global.armor[ID]))
    instance_destroy();
else {
    mysolid1 = instance_create(x+16, y+12, obj_collision_solid);
        mysolid1.image_xscale = 3;
    
    mysolid2 = instance_create(x+32, y+(93-4), obj_collision_solid);
}

