//enum = set of constants

enum STATES
{
    DEAL,
    COMPUTER_CHOOSE,
    CHOOSE,
	COMPUTER_ROLL,
	COMPUTER_REVEAL,
	PLAYER_ROLL,
    COMPARE,
    RESOLVE,
    RESHUFFLE,
    COMPUTER_PLACE,
    READY
}


//this is how we'll manage our game states
global.state = STATES.DEAL;

//space between cards in the hand
hand_x_offset = 85;

//position setup
hand__offset = 100;
hand_x_start = (room_width - 5 * hand_x_offset) / 2;


//card setup vars
num_cards = 24;

//prep for state machine + temp vars
dealing = true;
initial_placement = true;

//these lists will hold our cards at each possible state
deck = ds_list_create();
player_hand = ds_list_create();
computer_hand = ds_list_create();
discard = ds_list_create();

//these arrays will hold the cards in each player's six shooter
player_board = array_create(6, noone);
computer_board = array_create(6, noone);

//position setup for the boards
board_x_offset = sprite_get_width(spr_card) + 10;
board_y_offset = sprite_get_height(spr_card) + 10;

board_x_start = room_width / 2 - board_x_offset;

computer_board_y_start = room_height * 0.25;
player_board_y_start = room_height * 0.58;

//position setup for the hearts
heart_x_offset = sprite_get_width(spr_heart) + 20;

heart_x_start = 30;

computer_heart_y_start = 330;
player_heart_y_start = room_height - 390;

//position setup for the hands
hand_y_player = room_height * 0.85;
hand_y_computer = room_height * 0.08;

//distance required to place a card in a slot
slot_snap_distance = 65;

//player and computer lives
player_lives = 3;
computer_lives = 3;

selected_card = noone;
computer_selected_card = noone;
dragging_card = noone;

state_timer = 0;

audio_sound_gain(sd_card, 1.5, 0);


//dice setup
computer_dice_x = room_width - 80;
computer_dice_y = room_height * 0.08;
player_dice_x = 80;
player_dice_y = room_height * 0.85;

computer_dice_frame = 0;
computer_dice_rolled = false;
player_dice_frame = 0;
player_dice_rolled = false;

bullet_particle = part_bullet;
smoke_particle = part_smoke;
blood_particle = part_blood;

global.player_won = false;

draw_set_font(fnt_1);  
audio_stop_sound(sd_rule);

if(!audio_is_playing(sd_bg))
{
    audio_play_sound(sd_bg, 1, true);
}


//create initial deck, looping for however many cards we can in our deck
for (var _i = 0; _i < num_cards; _i++)
{
    //make a new card
    var _new_card = instance_create_layer(x, y, "Instances", obj_card);

    //all of these variables are declared here in the manager
    //BUT! they are instance variables of whatever card we just made

    //give the card a face color
    //% gives us the remainder of the two values
    //as we loop, we'll get 0, 1, and 2
    _new_card.face_index = _i % 6;

    //declare the var face_up and let the card know that it's not face up
    _new_card.face_up = false;

    //declare the var in_player_hand and let the card know that it's not in the player's hand
    _new_card.in_player_hand = false;

    //declare the var in_computer_hand and let the card know that it's not in the computer's hand
    _new_card.in_computer_hand = false;

    //declare the var target_depth and set it to 0
    _new_card.target_depth = 0;

    //add the new card to the deck
    ds_list_add(deck, _new_card);
}


function Reshuffle()
{
    //shuffle our deck
    randomize();
    ds_list_shuffle(deck);

    for(var _i = 0; _i < ds_list_size(deck); _i++)
    {
        var _card = ds_list_find_value(deck, _i);

        _card.target_y = y - (2 * _i);
        _card.target_depth = num_cards - _i;
    }
}


Reshuffle();