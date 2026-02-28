//pause
if (global.pause) 
{
	speed =0;
	return;
} else speed = 3;

//limite room
if ( x >=  529 or x <= -16)
	{
		instance_destroy();
	}
	
if ( y <= -10 or y >= 301 )
	{
		instance_destroy();
	}
	
//dano
//inimigo 1
var _enemy = instance_place(x, y, objFIreHead);

	if ( _enemy != noone )
	{	
		audio_play_sound(sndHurt2, 0, 0);
		_enemy.hp--;
		instance_destroy();
	}

//inimigo 2
var _enemy2 = instance_place(x, y, objSkeletonBase);

	if ( _enemy2 != noone )
	{
		audio_play_sound(sndHurt2, 0, 0);
		_enemy2.hp--;
		instance_destroy();
	}
	
//inimigo 3
var _enemy3 = instance_place(x, y, objSkeletonShooter);

	if ( _enemy3 != noone )
	{
		audio_play_sound(sndHurt2, 0, 0);
		_enemy3.hp--;
		instance_destroy();
	}

//inimigo 4
var _enemy4 = instance_place(x, y, objFIreHeadBoss);

	if ( _enemy4 != noone )
	{
		audio_play_sound(sndHurt2, 0, 0);
		_enemy4.hp--;
		instance_destroy();
	}
