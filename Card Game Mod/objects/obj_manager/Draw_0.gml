draw_set_font(fnt_1);  

//draw the computer's six shooter
draw_set_color(c_white);
draw_set_alpha(1);

draw_text(board_x_start - 30, computer_board_y_start + 280, "COMPUTER SIX-SHOOTER");
draw_text(board_x_start + 200, computer_board_y_start - 30 , "D1");
draw_text(board_x_start + 100, computer_board_y_start - 30 , "D2-3");
draw_text(board_x_start + 10, computer_board_y_start - 30 , "D4-6");

for(var _i = 0; _i < 6; _i++)
{
    var _slot_x = board_x_start + (_i mod 3) * board_x_offset + 40;
    var _slot_y = computer_board_y_start + floor(_i / 3) * board_y_offset + 60;

    draw_rectangle(
        _slot_x - sprite_get_width(spr_card) / 2,
        _slot_y - sprite_get_height(spr_card) / 2,
        _slot_x + sprite_get_width(spr_card) / 2,
        _slot_y + sprite_get_height(spr_card) / 2,
        false
    );
}


//draw the player's six shooter
draw_text(board_x_start - 5, player_board_y_start - 60 , "YOUR SIX-SHOOTER");
draw_text(board_x_start + 25, player_board_y_start + 250 , "D1");
draw_text(board_x_start + 100, player_board_y_start + 250 , "D2-3");
draw_text(board_x_start + 190, player_board_y_start + 250 , "D4-6");

for(var _i = 0; _i < 6; _i++)
{
    var _slot_x = board_x_start + (_i mod 3) * board_x_offset + 40;
    var _slot_y = player_board_y_start + floor(_i / 3) * board_y_offset + 60;

    draw_rectangle(
        _slot_x - sprite_get_width(spr_card) / 2,
        _slot_y - sprite_get_height(spr_card) / 2,
        _slot_x + sprite_get_width(spr_card) / 2,
        _slot_y + sprite_get_height(spr_card) / 2,
        false
    );
}




//draw the lives
//draw_text(30, room_height - 80, string(player_lives));
//draw_text(30, 30, string(computer_lives));

//draw computer lives
for(var _i = 0; _i < computer_lives; _i++)
{
    var _slot_x = heart_x_start + _i * heart_x_offset;
    draw_sprite(spr_heart, 0, _slot_x, computer_heart_y_start);
}


//draw player lives
for(var _i = 0; _i < player_lives; _i++)
{
    var _slot_x = heart_x_start + _i * heart_x_offset;
    draw_sprite(spr_heart, 0, _slot_x, player_heart_y_start);
}


//draw computer dice
if(computer_dice_rolled)
{
    draw_sprite(spr_roll, computer_dice_frame, computer_dice_x, computer_dice_y);
}
else
{
    draw_sprite(spr_dice, 0, computer_dice_x, computer_dice_y);
}

//draw player dice
//draw player dice
if(player_dice_rolled)
{
    draw_sprite(spr_roll, player_dice_frame, player_dice_x, player_dice_y);
}
else
{
    draw_sprite(spr_dice, 0, player_dice_x, player_dice_y);
}




//if(layer_get_visible("Shake_Effect"))
//{
//	layer_background_blend(layer_get_id("Background"),c_red);
//	draw_set_colour(c_white);
//}

//else
//{
//	layer_background_blend(layer_get_id("Background"),c_black);
//	draw_set_colour(c_blue);
//}