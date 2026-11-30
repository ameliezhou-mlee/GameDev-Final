//set the depth to the target_depth
depth = target_depth;

if(face_index == 0) sprite_index = spr_1;
if(face_index == 1) sprite_index = spr_2;
if(face_index == 2) sprite_index = spr_3;
if(face_index == 3) sprite_index = spr_4;
if(face_index == 4) sprite_index = spr_5;
if(face_index == 5) sprite_index = spr_6;

if(face_up == false) sprite_index = spr_card;

draw_sprite(sprite_index, image_index, x, y);