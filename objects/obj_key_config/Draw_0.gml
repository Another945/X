/// @description Draw

draw_set_text(global.font[font_mmx4],1,c_white, fa_left, fa_top);

var X = (room_width/2)-128;
var X2 = (room_width/2)+64;
var Y = 32;
for(var i = 0; i <= optionMax; i++) {
    if i == option {
        if !inputAssign
            draw_set_colour(c_white);
        else
            draw_set_colour(c_yellow);
    }
    else
        draw_set_colour(c_gray);
    draw_text(X, Y+(i*12), string_hash_to_newline(string(menu[i])));
    if i <= optionMax-1
        draw_text(X2, Y+(i*12), string_hash_to_newline(key_get_string(key[i])));
}

draw_set_colour(c_white);
draw_text(X-8, room_height-16, string_hash_to_newline("PRESS SPACE TO SET KEY"));

