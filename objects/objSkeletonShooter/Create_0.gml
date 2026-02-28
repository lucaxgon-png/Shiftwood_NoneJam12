image_alpha = 0

#region following player

estado = 0;
desvio_timer = 0;

tiro_timer = 0;
dist_tiro = 120; // distância para começar a atirar

vel = 1 + global.velEnemysPlus;

follow = function()
{
    if (!instance_exists(objPlayer)) exit; //roda apenas se o player existir

    var _dirPlayer = point_direction(x, y, objPlayer.x, objPlayer.y);
    var _dist = point_distance(x, y, objPlayer.x, objPlayer.y);

    switch (estado)
    {
        case 0: // follow player
		
			//sprite
			image_speed = 1;
			
            direction = _dirPlayer;
            
            var _nextX = x + lengthdir_x(vel, direction);
            var _nextY = y + lengthdir_y(vel, direction);
            
            if (place_meeting(_nextX, _nextY, objTree))
            {
                estado = 1;
                desvio_timer = 15;
                direction += 90;
            }
            
            // distância para carregar o tiro
            if (_dist < dist_tiro)
            {
                estado = 2;
                tiro_timer = 30; // tempo carregando
                speed = 0;
            }
            
        break;
        
        
        case 1: // colissão árvores
		
			//sprite
			image_speed = 1;
           
            desvio_timer--;
            
            if (desvio_timer <= 0)
            {
                estado = 0;
            }
            
        break;
        
        
        case 2: // carregando o tiro
		
			//sprite
			image_index = 0;
			image_speed = 0;
			
            direction = _dirPlayer; // continua olhando pro player
            
            tiro_timer--;
            
            if (tiro_timer <= 0)
            {
                estado = 3;
            }
            
        break;
        
        
        case 3: // atirando
			
			//sprite
			image_index = 0;
			image_speed = 0;
			
            // cria o tiro
            var _b = instance_create_layer(x, y, "Enemys", objTiroEnemy);
            _b.direction = _dirPlayer;
            _b.speed = 2;
			_b.image_angle = _dirPlayer;
            
            estado = 0; // volta a perseguir
            
        break;
    }

    if (estado == 0 || estado == 1)
    {
        speed = vel;
    }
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