if(room == rm_start && position_meeting(mouse_x, mouse_y, obj_button_start) && mouse_check_button_pressed(mb_left))
{
	audio_play_sound(sd_button, 1, false, 3);
	room_goto(rm_game);
} 

if(room == rm_start && position_meeting(mouse_x, mouse_y, obj_button_rule) && mouse_check_button_pressed(mb_left))
{
	audio_play_sound(sd_button, 1, false, 3);
	room_goto(rm_rule1);
} 

if(room == rm_rule1 && position_meeting(mouse_x, mouse_y, obj_button_rule) && mouse_check_button_pressed(mb_left))
{
	audio_play_sound(sd_button, 1, false, 3);
	room_goto(rm_rule2);
} 

if(room == rm_rule2 && position_meeting(mouse_x, mouse_y, obj_button_rule) && mouse_check_button_pressed(mb_left))
{
	audio_play_sound(sd_button, 1, false, 3);
	room_goto(rm_rule3);
} 

if(room == rm_rule3 && position_meeting(mouse_x, mouse_y, obj_button_rule) && mouse_check_button_pressed(mb_left))
{
	audio_play_sound(sd_button, 1, false, 3);
	room_goto(rm_rule4);
} 

if(room == rm_rule4 && position_meeting(mouse_x, mouse_y, obj_button_start) && mouse_check_button_pressed(mb_left))
{
	audio_play_sound(sd_button, 1, false, 3);
	room_goto(rm_game);
} 

if(room == rm_end && position_meeting(mouse_x, mouse_y, obj_button_start) && mouse_check_button_pressed(mb_left))
{
	audio_play_sound(sd_button, 1, false, 3);
	room_goto(rm_game);
} 