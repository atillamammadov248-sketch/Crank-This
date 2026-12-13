if (!oMousePlayer.dead) { if (global.countdown > 0) { global.countdown--; } }

if (global.countdown <= 0 && !oMousePlayer.dead)
{
    with (oMousePlayer) { oMousePlayer.state = "falling"; }
	
    global.countdown = 10 * room_speed;
    audio_sound_gain(global.music_volume, 1, 0);
}

var currentSecond = ceil(global.countdown / room_speed);

if (currentSecond < lastSecond && currentSecond > 0)
{
    if (currentSecond <= 3) { audio_play_sound(sndImpactBellHeavy001,  1, false); }
    else					{ audio_play_sound(sndImpactGlassHeavy002, 1, false); }
}

var volume = power(global.countdown / (10 * room_speed), 2);
volume	   = clamp(volume, 0, 1);
//audio_sound_gain(global.music, volume, 100);

lastSecond = currentSecond;