//pause
if (global.pause)
{ 
	instance_create_layer(x, y, "controladores", objPauseMenu);
	exit;
}

//chama pause
	if (keyboard_check_pressed( vk_escape) )
		{
			global.pause = !global.pause;
		}



//hp
damage();

//movimento
playerControl();

//tiro
tiro();

//sprite
sprite()