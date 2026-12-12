if(room == rm_start && position_meeting(mouse_x, mouse_y, obj_button_start) && mouse_check_button_pressed(mb_left))
{
	room_goto(rm_game);
} 

if(room == rm_start && position_meeting(mouse_x, mouse_y, obj_button_rule) && mouse_check_button_pressed(mb_left))
{
	room_goto(rm_rule);
} 

if(room == rm_rule && position_meeting(mouse_x, mouse_y, obj_button_start) && mouse_check_button_pressed(mb_left))
{
	room_goto(rm_game);
} 


if(room == rm_end && position_meeting(mouse_x, mouse_y, obj_button_start) && mouse_check_button_pressed(mb_left))
{
	room_goto(rm_game);
} 