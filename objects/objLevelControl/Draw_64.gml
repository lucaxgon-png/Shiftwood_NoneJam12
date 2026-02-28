//wave
	draw_set_font( fontWave);
	draw_set_halign(fa_center);
	
	draw_text( display_get_gui_width()/2, 10, "WAVE " + string(global.wave) );
	
//heart
var _space = 0;

if (instance_exists(objPlayer))
{
	repeat ( objPlayer.hp )
		{
			draw_sprite_ext( sprHeart, 0, 28 + _space, 20, 3, 3, 0, c_white, 1 );
			_space +=40;
		}
}
	

//enemys
	draw_text( 45, y +40, string(global.wavesKill) + "/"+ string(global.enemysWave) );
	
//reset
	draw_set_font(-1);
	
	