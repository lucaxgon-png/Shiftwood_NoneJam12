image_alpha = 0

#region following player

estado = 0;
desvio_timer = 0;

tiro_timer = 0;
dist_tiro = 120; // distância para começar a atirar

vel = 1 + global.velEnemysPlus;

follow = function()
{
    if (!instance_exists(objPlayer)) exit;

    var _dirPlayer = point_direction(x, y, objPlayer.x, objPlayer.y);

    switch (estado)
    {
        case 0: // seguir player
        
            direction = _dirPlayer;
            
            var _nextX = x + lengthdir_x(vel, direction);
            var _nextY = y + lengthdir_y(vel, direction);
            
            if (place_meeting(_nextX, _nextY, objTree))
            {
                estado = 1;
                desvio_timer = 15;
                direction += 90;
            }
            
        break;
        
        
        case 1: // colissão/desviando
        
            desvio_timer--;
            
            if (desvio_timer <= 0)
            {
                estado = 0;
            }
            
        break;
    }

    speed = vel;
}


#endregion


#region hp	

	//dano
	hp = 1;


	 damage = function ()
	 {
	
		//death
		if ( hp <= 0 )
		{
			global.totalEnemysKill++;
			global.wavesKill++;
			
			//vfx
			instance_create_layer(x, y, "enemys", objEnemyBlueBoom );
			
			//hp drop
			if (irandom_range(0, 99) < 03)
			{
			    instance_create_layer(x, y, "PicUps", objHeart);
			}
			
			//destroi
			instance_destroy();
		}
	
	 }
 
#endregion