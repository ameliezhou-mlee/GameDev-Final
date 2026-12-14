//check if the player can choose cards
switch(global.state)
{
    case STATES.CHOOSE:

        //if the card is in the player's hand and is face up
        if(in_player_hand && face_up)
        {
			
			 if(position_meeting(mouse_x, mouse_y, id))
			 {
				
				target_y = obj_manager.hand_y_player - 15;
			 }else
			 {
				target_y = obj_manager.hand_y_player;
			 }
			 
            //if the mouse is over the card and press the left button
            if(position_meeting(mouse_x, mouse_y, id)
            && mouse_check_button_pressed(mb_left)
            && obj_manager.dragging_card == noone)
            {
                dragging = true;

                obj_manager.dragging_card = id;
                obj_manager.selected_card = id;

                audio_play_sound(sd_card, 1, false);

                //move the card to the front
                target_depth = -10000;
            }


            //if players are dragging the card
            if(dragging)
            {
                if(mouse_check_button(mb_left))
                {
                    x = mouse_x - 40;
                    y = mouse_y - 60;

                    target_x = x;
                    target_y = y;
                }


                //if the player releases the card
                if(mouse_check_button_released(mb_left))
                {
                    var _best_slot = -1;
                    var _best_dist = 100000;


                    //check all 6 slots
                    for(var _i = 0; _i < 6; _i++)
                    {
                        //if the slot is empty
                        if(obj_manager.player_board[_i] == noone)
                        {
                            var _slot_x = obj_manager.board_x_start
                                + (_i mod 3) * obj_manager.board_x_offset;

                            var _slot_y = obj_manager.player_board_y_start
                                + floor(_i / 3) * obj_manager.board_y_offset;

                            var _dist = point_distance(x, y, _slot_x, _slot_y);

                            //find the closest slot
                            if(_dist < _best_dist)
                            {
                                _best_dist = _dist;
                                _best_slot = _i;
                            }
                        }
                    }

					
					
                    //if the card is close enough to an empty slot
                    if(_best_slot != -1
                    && _best_dist <= obj_manager.slot_snap_distance)
                    {
                        //add the card to the player's board
                        obj_manager.player_board[_best_slot] = id;

                        //set the card in the board's position
                        target_x = obj_manager.board_x_start
                            + (_best_slot mod 3) * obj_manager.board_x_offset;

                        target_y = obj_manager.player_board_y_start
                            + floor(_best_slot / 3) * obj_manager.board_y_offset;

                        target_depth = -_best_slot;
						
						 //remove the card from the player's hand
                        var _hand_index = ds_list_find_index(obj_manager.player_hand, id);

                        if(_hand_index != -1)
                        {
                            ds_list_delete(obj_manager.player_hand, _hand_index);
                        }

                        //let the card know it's no longer in the player's hand
                        in_player_hand = false;

                        audio_play_sound(sd_card, 1, false);
                    }
                    else
                    {
						//check all 3 bottom row positions
						for(var _i = 0; _i < 3; _i++)
						{
							var _slot_x = obj_manager.board_x_start
								+ _i * obj_manager.board_x_offset;
								
							var _slot_y = obj_manager.player_board_y_start
								+ obj_manager.board_y_offset;
								
							var _dist = point_distance(x, y, _slot_x, _slot_y);
							
							if(_dist < _best_dist)
							{
								_best_dist = _dist;
								_best_slot = _i;
							}
						}
						
						
						//place the card in the selected column
						if(_best_slot != -1 
						&& _best_dist <= obj_manager.slot_snap_distance)
						{
							var _top_card = obj_manager.player_board[_best_slot];
							var _bottom_card = obj_manager.player_board[_best_slot + 3];
							
							if(_top_card != noone && _bottom_card != noone)
							{
								_top_card.target_x = room_width * 0.8;
								_top_card.target_y = room_height * 0.45
									- ds_list_size(obj_manager.discard) * 2;
									
								ds_list_add(obj_manager.discard, _top_card);
								_top_card.target_depth = -ds_list_size(obj_manager.discard);
								
								obj_manager.player_board[_best_slot] = noone;
							}
						
							//move the bottom card to the top if one exists
							if(_bottom_card != noone)
							{
								obj_manager.player_board[_best_slot] = _bottom_card;
								obj_manager.player_board[_best_slot + 3] = noone;
							
								_bottom_card.target_x = obj_manager.board_x_start
									+ _best_slot * obj_manager.board_x_offset;
								
								_bottom_card.target_y = obj_manager.player_board_y_start;
							
								_bottom_card.target_depth = -_best_slot;
							}
							
							//place the new card in the bottom row
							obj_manager.player_board[_best_slot + 3] = id;
						
							target_x = obj_manager.board_x_start
	                            + _best_slot * obj_manager.board_x_offset;

	                        target_y = obj_manager.player_board_y_start
	                            + obj_manager.board_y_offset;

	                        target_depth = -(_best_slot + 3);
						
							 //remove the card from the player's hand
	                        var _hand_index = ds_list_find_index(obj_manager.player_hand, id);

	                        if(_hand_index != -1)
	                        {
	                            ds_list_delete(obj_manager.player_hand, _hand_index);
	                        }

	                        //let the card know it's no longer in the player's hand
	                        in_player_hand = false;

	                        audio_play_sound(sd_card, 1, false);
							
						}
					}
					
					//return the card to the hand if it wasn't placed
					if(_best_slot == -1 || _best_dist > obj_manager.slot_snap_distance)
					{
                        //move the card back to the player's hand
                        var _hand_index = ds_list_find_index(obj_manager.player_hand, id);

                        if(_hand_index != -1)
                        {
                            target_x = obj_manager.hand_x_start
                                + _hand_index * obj_manager.hand_x_offset;

                            target_y = obj_manager.hand_y_player;
                        }

                        target_depth = 0;
                    }

                    //stop dragging the card
                    dragging = false;
                    obj_manager.dragging_card = noone;
                }
            }
		}
    break;
}
	

//move the card toward its target position
if(!dragging)
{
    if(abs(target_x - x) > 1)
    {
        x = lerp(x, target_x, 0.1);
    }
    else
    {
        x = target_x;
    }

    if(abs(target_y - y) > 1)
    {
        y = lerp(y, target_y, 0.1);
    }
    else
    {
        y = target_y;
    }
}