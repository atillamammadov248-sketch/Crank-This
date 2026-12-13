if (!audio_group_is_loaded(audiogroup_music)) { audio_group_load(audiogroup_music); }

songInstance = noone;
songAsset    = noone;
targetSongAsset = noone;
endFadeOutTime  = 0;
startFadeInTime = 0;
fadeInInstVol   = 1;

fadeOutInstances = array_create(0);
fadeOutInstVol   = array_create(0);
fadeOutInstTime  = array_create(0);
