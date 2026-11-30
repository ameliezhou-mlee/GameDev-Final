//can we see which card this is?
face_up = false;

//sets the card to one of 3 sprites
face_index = 0;

//is this in the player's hand?
in_player_hand = false;

//is this in the computer's hand?
in_computer_hand = false;

//where in the deck is this card?
target_depth = 0;

//for lerping
target_x = x;
target_y = y;

depth = target_depth;

//for dragging
dragging = false;