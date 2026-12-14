if(state_timer > 0)
{
    state_timer--;
    return;
}

if(computer_lives <= 0)
{
	draw_text(room_width/2, room_height/2, "You WIN!!!");
	room_goto(rm_end);
	//room_restart();
}

if(player_lives <= 0)
{
	draw_text(room_width/2, room_height/2, "You lose...");
	room_goto(rm_end);
	//room_restart();
}



//start of the state machine
switch (global.state)
{
    //dealing state
    case STATES.DEAL:

        //find the number of cards currently in the player's hand
        var _player_num = ds_list_size(player_hand);
        var _computer_num = ds_list_size(computer_hand);

        //if the computer has less than 6 cards
        if(_computer_num < 6)
        {
            state_timer = 15;

            //grab the top card of the list
            audio_play_sound(sd_card, 1, false);
            var _dealt_card = ds_list_find_value(deck, ds_list_size(deck)-1);

            //remove it from the deck and add it to the hand
            ds_list_delete(deck, ds_list_size(deck) - 1);
            ds_list_add(computer_hand, _dealt_card);

            //set the card in the hand's position
            _dealt_card.target_x = hand_x_start + _computer_num * hand_x_offset;
            _dealt_card.target_y = hand_y_computer;

            //let the card know it's in the computer's hand
            _dealt_card.in_computer_hand = true;
            _dealt_card.in_player_hand = false;
            _dealt_card.face_up = false;
        }

        //if the player has less than 6 cards
        else if(_player_num < 6)
        {
            state_timer = 15;

            //grab the top card of the list
            audio_play_sound(sd_card, 1, false);
            var _dealt_card = ds_list_find_value(deck, ds_list_size(deck)-1);

            //remove it from the deck and add it to the hand
            ds_list_delete(deck, ds_list_size(deck) - 1);
            ds_list_add(player_hand, _dealt_card);

            //set the card in the hand's position
            _dealt_card.target_x = hand_x_start + _player_num * hand_x_offset;
            _dealt_card.target_y = hand_y_player;

            //let the card know it's in the player's hand
            _dealt_card.in_player_hand = true;
            _dealt_card.in_computer_hand = false;
            _dealt_card.face_up = true;
        }
        else
        {
            //once both players have 6 cards, we're no longer dealing
            state_timer = 30;
            global.state = STATES.COMPUTER_PLACE;
        }

    break;


    //computer places its cards
    case STATES.COMPUTER_PLACE:

        if(ds_list_size(computer_hand) > 0)
        {
            //find the next empty slot
            var _slot = 6 - ds_list_size(computer_hand);

            //grab the first card in the computer's hand
            var _computer_card = ds_list_find_value(computer_hand, 0);

            //remove the card from the computer's hand
            ds_list_delete(computer_hand, 0);

            //add the card to the computer's board
            computer_board[_slot] = _computer_card;

            //set the card in the board's position
            _computer_card.target_x = board_x_start + (_slot mod 3) * board_x_offset;
            _computer_card.target_y = computer_board_y_start + floor(_slot / 3) * board_y_offset;

            //let the card know it's no longer in the computer's hand
            _computer_card.in_computer_hand = false;
            _computer_card.face_up = false;
            _computer_card.target_depth = -_slot;

            audio_play_sound(sd_card, 1, false);

            state_timer = 15;
        }
        else
        {
            //once the computer has placed all 6 cards, let the player choose
            global.state = STATES.CHOOSE;
        }

    break;
	
	    //player chooses where to place cards
    case STATES.CHOOSE:

        //if the player has placed all 6 cards
        if(ds_list_size(player_hand) == 0)
        {
			//_player_card.face_up = false;
			initial_placement = false;
            global.state = STATES.COMPUTER_ROLL;
        }

    break;

	case STATES.COMPUTER_ROLL:

	    //show the rolling dice
	    computer_dice_frame = irandom(5);
	    computer_dice_rolled = true;
		audio_play_sound(sd_dice, 1, false);

	    global.state = STATES.COMPUTER_REVEAL;

	break;


	case STATES.COMPUTER_REVEAL:

	    //find which column the dice selected
	    var _column = 0;

	    if(computer_dice_frame == 0) _column = 2;
	    if(computer_dice_frame == 1) _column = 1;
	    if(computer_dice_frame == 2) _column = 1;
	    if(computer_dice_frame == 3) _column = 0;
	    if(computer_dice_frame == 4) _column = 0;
	    if(computer_dice_frame == 5) _column = 0;

	    //get the top card in the selected column
	    var _card = computer_board[_column + 3];

	    //move the selected card up
	    if(_card != noone)
	    {
			computer_selected_card = _card;
	        _card.target_y += 15;
	    }

	    global.state = STATES.PLAYER_ROLL;

	break;


	case STATES.PLAYER_ROLL:

	    //check if the player clicked the dice
	    var _dice_left = player_dice_x - sprite_get_xoffset(spr_dice);
	    var _dice_top = player_dice_y - sprite_get_yoffset(spr_dice);
	    var _dice_right = _dice_left + sprite_get_width(spr_dice);
	    var _dice_bottom = _dice_top + sprite_get_height(spr_dice);

	    if(mouse_check_button_pressed(mb_left))
	    {
	        if(point_in_rectangle(mouse_x, mouse_y, _dice_left, _dice_top, _dice_right, _dice_bottom))
	        {
	            //roll the dice
	            player_dice_frame = irandom(5);
	            player_dice_rolled = true;
				audio_play_sound(sd_dice, 1, false, 2);

	            //find which column the dice selected
	            var _column = 0;

	            if(player_dice_frame == 0) _column = 0;
	            if(player_dice_frame == 1) _column = 1;
	            if(player_dice_frame == 2) _column = 1;
	            if(player_dice_frame == 3) _column = 2;
	            if(player_dice_frame == 4) _column = 2;
	            if(player_dice_frame == 5) _column = 2;

	            //get the top card in the selected column
	            var _card = player_board[_column];
				selected_card = _card;

	            //move the selected card up
	           var _card = player_board[_column];

				if(_card != noone)
				{
				    selected_card = _card;
				    _card.target_y -= 15;
				    global.state = STATES.COMPARE;
				}
				else
				{
				    show_debug_message("Player rolled an empty column!");
				}
	        }
	    }

	break;


    //computer chooses a card
    case STATES.COMPUTER_CHOOSE:

        var _random_index = irandom(ds_list_size(computer_hand)-1);

        computer_selected_card = ds_list_find_value(computer_hand, _random_index);
        audio_play_sound(sd_card, 1, false);

        //move computer's selected card toward the center
        computer_selected_card.target_x = room_width * 0.46;
        computer_selected_card.target_y = room_height * 0.375;

        state_timer = 60;

        global.state = STATES.CHOOSE;

    break;


	//compare the cards
	case STATES.COMPARE:

		//check if either selected card is missing
	    if(!instance_exists(selected_card))
	    {
	        //computer automatically wins
	        audio_play_sound(sd_lose, 1, false);
	        player_lives -= 1;

	        show_debug_message("Computer wins! Player has no card!");
	    }
	    else if(!instance_exists(computer_selected_card))
	    {
	        //player automatically wins
	        audio_play_sound(sd_win, 1, false);
	        computer_lives -= 1;

	        show_debug_message("Player wins! Computer has no card!");
	    }
		else
		{
		   //turn the computer's selected card face up
		    computer_selected_card.face_up = true;

		    var _player_card = selected_card.face_index;
		    var _computer_card = computer_selected_card.face_index;

		    if(_player_card == _computer_card)
		    {
		        //it's a tie
		        show_debug_message("It's a tie!");
		    }
		    else if(_player_card > _computer_card)
		    {
		        //player wins
		        audio_play_sound(sd_win, 1, false);
		        computer_lives -= 1;
				audio_play_sound(sd_shoot, 1, false);
				
				//particles effect still in progress
				var current_bullet = part_system_create(bullet_particle)
				part_system_depth(current_bullet, -1000);
				part_system_position(current_bullet, room_width/2, room_height);
				
				var current_smoke = part_system_create(smoke_particle)
				part_system_depth(current_smoke, -1000);
				part_system_position(current_smoke, room_width/2, room_height);

				screenshake(5,3,2);
				layer_set_visible("Shake_Effect",1);

		        show_debug_message("Player wins!");
		    }
		    else
		    {
		        //computer wins
		        audio_play_sound(sd_lose, 1, false);
		        player_lives -= 1;
				
				var current_blood = part_system_create(blood_particle)
				part_system_depth(current_blood, -1000);
				part_system_position(current_blood, room_width/2, room_height);

				screenshake(5,3,2);
				layer_set_visible("Shake_Effect",1);

		        show_debug_message("Computer wins!");
		    }
		}

	    state_timer = 120;

	    global.state = STATES.RESOLVE;

	break;


	//resolve the round
	case STATES.RESOLVE:

	    //find the selected columns
	    var _player_column = 0;
	    var _computer_column = 0;

	    if(player_dice_frame == 0) _player_column = 0;
	    if(player_dice_frame == 1 || player_dice_frame == 2) _player_column = 1;
	    if(player_dice_frame >= 3) _player_column = 2;

	    if(computer_dice_frame == 0) _computer_column = 2;
	    if(computer_dice_frame == 1 || computer_dice_frame == 2) _computer_column = 1;
	    if(computer_dice_frame >= 3) _computer_column = 0;


	    //move the selected player card to the discard pile
	    if(selected_card != noone && instance_exists(selected_card))
	    {
	        selected_card.face_up = true;
	        selected_card.target_x = room_width * 0.8;
	        selected_card.target_y = room_height * 0.45 - ds_list_size(discard) * 2;

	        ds_list_add(discard, selected_card);
	        selected_card.target_depth = -ds_list_size(discard);

	        player_board[_player_column] = noone;
	    }


	    //move the selected computer card to the discard pile
	    if(computer_selected_card != noone && instance_exists(computer_selected_card))
	    {
	        computer_selected_card.face_up = true;
	        computer_selected_card.target_x = room_width * 0.8;
	        computer_selected_card.target_y = room_height * 0.45 - ds_list_size(discard) * 2;

	        ds_list_add(discard, computer_selected_card);
	        computer_selected_card.target_depth = -ds_list_size(discard);

	        computer_board[_computer_column + 3] = noone;
	    }


	    //move the other player card into the empty space
	    var _player_other = player_board[_player_column + 3];

	    if(_player_other != noone)
	    {
	        player_board[_player_column] = _player_other;
	        player_board[_player_column + 3] = noone;

	        _player_other.target_x = board_x_start + _player_column * board_x_offset;
	        _player_other.target_y = player_board_y_start;
	        _player_other.target_depth = -_player_column;
	    }


	    //move the other computer card into the empty space
	    var _computer_other = computer_board[_computer_column];

	    if(_computer_other != noone)
	    {
	        computer_board[_computer_column + 3] = _computer_other;
	        computer_board[_computer_column] = noone;

	        _computer_other.target_x = board_x_start + _computer_column * board_x_offset;
	        _computer_other.target_y = computer_board_y_start + board_y_offset;
	        _computer_other.target_depth = -(_computer_column + 3);
	    }


	    //deal a new card to the player
	    if(ds_list_size(deck) > 0)
	    {
	        var _player_new_card = ds_list_find_value(deck, ds_list_size(deck) - 1);

	        ds_list_delete(deck, ds_list_size(deck) - 1);
			ds_list_add(player_hand, _player_new_card);

	        _player_new_card.target_x = hand_x_start + (ds_list_size(player_hand) -1) * hand_x_offset;
	        _player_new_card.target_y = hand_y_player;
			
	        _player_new_card.face_up = true;
	        _player_new_card.in_player_hand = true;
	        _player_new_card.in_computer_hand = false;
	        _player_new_card.target_depth = 0;

	        audio_play_sound(sd_card, 1, false);
	    }


	    //deal a new card to the computer
	    if(ds_list_size(deck) > 0)
	    {
	        var _computer_new_card = ds_list_find_value(deck, ds_list_size(deck) - 1);

	        ds_list_delete(deck, ds_list_size(deck) - 1);

	        computer_board[_computer_column] = _computer_new_card;

	        _computer_new_card.target_x = board_x_start + _computer_column * board_x_offset;
	        _computer_new_card.target_y = computer_board_y_start;
	        _computer_new_card.face_up = false;
	        _computer_new_card.in_player_hand = false;
	        _computer_new_card.in_computer_hand = false;
	        _computer_new_card.target_depth = -_computer_column;

	        audio_play_sound(sd_card, 1, false);
	    }


	    //reset the selected cards and dice
	    selected_card = noone;
	    computer_selected_card = noone;

	    player_dice_rolled = false;
	    computer_dice_rolled = false;

	    //wait for the cards to move before the next turn
	    state_timer = 30;
	    global.state = STATES.CHOOSE;

	break;


    //reshuffle the discard pile
    case STATES.RESHUFFLE:

        if(ds_list_size(discard) > 0)
        {
            if(state_timer <= 0)
            {
                //make a new card
                var _new_card = ds_list_find_value(discard, 0);
                _new_card.target_x = x;
                _new_card.target_y = y - ds_list_size(deck);
                audio_play_sound(sd_card, 1, false);

                //if our card is face up
                _new_card.face_up = false;

                //if our card is in the player's hand
                _new_card.in_player_hand = false;

                //if our card is in the computer's hand
                _new_card.in_computer_hand = false;

                //declare the var target_depth and set it to 0
                _new_card.target_depth = 0;

                //add the new card to the deck
                ds_list_add(deck, _new_card);
                ds_list_delete(discard, 0);

                audio_play_sound(sd_card, 1, false);
                state_timer = 3;
            }
        }
        else
        {
            Reshuffle();

            global.state = STATES.DEAL;
        }

    break;


    //wait until the player is ready
    case STATES.READY:

        //all cards have been placed into both six shooters

    break;
}