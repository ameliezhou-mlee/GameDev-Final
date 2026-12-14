if(room == rm_start)
{
	draw_set_font(fnt_2);  

	draw_set_color(c_white);
	draw_set_alpha(1);
	depth = -1000;


	draw_text(200, 325, "Shell Scramble");
	draw_text(315, 565, "START");
	draw_text(315, 695, "RULES");
}


if(room == rm_rule1)
{

	draw_set_font(fnt_2);


	draw_set_color(c_white);
	draw_set_alpha(1);
	depth = -1000;


	draw_text(315, 55, "RULES");
	draw_text(320, 920, "NEXT");

}


if(room == rm_rule2)
{

	draw_set_font(fnt_2);


	draw_set_color(c_white);
	draw_set_alpha(1);
	depth = -1000;


	draw_text(315, 55, "RULES");
	draw_text(320, 985, "NEXT");

}


if(room == rm_rule3)
{

	draw_set_font(fnt_2);


	draw_set_color(c_white);
	draw_set_alpha(1);
	depth = -1000;


	draw_text(315, 55, "RULES");
	draw_text(320, 920, "NEXT");

}


if(room == rm_rule4)
{

	draw_set_font(fnt_2);


	draw_set_color(c_white);
	draw_set_alpha(1);
	depth = -1000;


	draw_text(315, 55, "RULES");
	draw_text(315, 920, "START");

}


if(room == rm_end)
{
	draw_set_font(fnt_2);  

	draw_set_color(c_white);
	draw_set_alpha(1);
	depth = -1000;

	if(global.player_won)
	{
		draw_text(250, 425, "YOU WIN!!!");
	}else
	{
		draw_text(250, 425, "You lose...");
	}
	
	draw_text(275, 565, "RESTART");
}
