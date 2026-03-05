/// @description Draw

draw_set_text(global.font[font_mmx4],1,c_white, fa_left, fa_top);

//Draw title
draw_sprite_ext(spr_title,0,room_width/2,(room_height/2)-48,1,1,0,c_white,1);

//Draw menu options
for(var i = 0; i <= optionMax; i++) {
    if i == option
        draw_set_colour(c_white);
    else
        draw_set_colour(c_gray);
    draw_text((room_width/2)-80, ((room_height/2)+16)+(i*16), string_hash_to_newline(string(menu[i])));
}

draw_set_colour(c_white);

