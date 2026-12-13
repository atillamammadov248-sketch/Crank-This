function update_audio_volume()
{
	audio_set_master_gain(0,		       global.master_volume);
	
	audio_group_set_gain(audiogroup_music, global.music_volume);
	
	audio_group_set_gain(audiogroup_sfx,   global.sfx_volume);
}