if(!audio_is_playing(sd_rule))
{
    audio_play_sound(sd_rule, 1, true);
}

audio_stop_sound(sd_bg);