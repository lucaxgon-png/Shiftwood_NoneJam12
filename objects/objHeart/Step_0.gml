//coletado
if (place_meeting(x, y, objPlayer))
{
	objPlayer.hp+=1;
	audio_play_sound(sndPowerUp, 0, 0);
	instance_create_layer( x, y,"PicUps", objHeartPicUp)
	instance_destroy();
}