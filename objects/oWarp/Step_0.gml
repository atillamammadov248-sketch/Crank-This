if (global.TotalCranks == 11 && did_it == false)// && !instance_exists(oTransition))
{
	room_transition(target_rm, transition_type, 60);
	audio_play_sound(transition, 0, false);
	did_it = true;
}
