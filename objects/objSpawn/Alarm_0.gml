
//spawn enemy
	//quantidade de inimigos
	var _quantidade = 1;
	
	if (global.wave >= 14) { _quantidade = choose(1,2)}; //mais inimigos juntos

//spawn
	if ( state == "spawn")
	{	
		repeat(_quantidade)
		{
			//randomiza o inimigo
					//randomiza o mundo
					var _mundo = choose( "word1", "word2")
	
					//randomiza inimigo
					if (_mundo == "word1" )
					{
						_enemy = objFIreHead;
					} else 
					{
						_enemy = choose(objSkeletonBase, objSkeletonShooter);
					}
	
			//randomiza o local de spawn
			var _side = irandom(3);
			var _margin = 32;
		
			var _spwanX;
			var _spwanY;
		
			switch(_side) 
			{
			 case 0: //cima
				_spwanX = random(room_width);
				_spwanY = - _margin;
				break;
			
			case 1: //baixo
				_spwanX = random(room_width);
				_spwanY = room_height + _margin;
				break;
			
			case 2: //direita
				_spwanX = room_width + _margin;
				_spwanY = irandom(room_height);
				break;
			
			case 3: //esquerda
			_spwanX = - _margin;
			_spwanY = irandom(room_height);
			break;

			}
		
			//cria o inimigo
			instance_create_layer( _spwanX, _spwanY, "enemys", _enemy );
			global.enemysSpawn++;
			
		}
	
	//boss wave 10
	/*if ( global.wave == 10 && boss == false)
		{
			instance_create_layer(250, -40, "Enemys", objFIreHeadBoss);
			boss = true;
			global.enemysSpawn++;
		}*/
	
	//resetando o alarme
	alarm[0] = game_get_speed(gamespeed_fps) * spawnTimer
}
