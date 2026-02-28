//spawn
	//tempo entre waves
	timerSpawn = 0;
	pauseSpawn = game_get_speed(gamespeed_fps) * 1.2; 

	//spawn
	state = "spawn";

	//boss
	boss = false;
	
	//alarme
		spawnTimer = 2;
		alarm[0] = game_get_speed(gamespeed_fps) * spawnTimer;
				
	spawn = function ()
	{
		switch ( state )
		{
			//estando de spawn
			case "spawn":
		
				if ( global.enemysSpawn >= global.enemysWave ) //pausa o spawn
				{
					state = "pause";
				} break;
			
			//timer pause
			case "pause":
				
				if ( global.wavesKill >= global.enemysWave ) //espera matar todos pra rodar o timer p/ wave
				{
					timerSpawn++;
				
					if ( timerSpawn >= pauseSpawn )
					{
						//controlador da wave
						timerSpawn = 0;
						global.enemysSpawn = 0;
						global.wavesKill = 0;
						global.wave++;
						global.enemysWave = global.enemysWave + 3;
					
						//diminui tempo de spawn entre inimigos
						spawnTimer = max(0.8, spawnTimer - 0.1);
					
						//aumenta a vel dos inimigos
						global.velEnemysPlus = min(0.6, global.velEnemysPlus + 0.05);
					
						state = "spawn";
					
						//reativa alarme/spawn
						alarm[0] = game_get_speed(gamespeed_fps) * spawnTimer;
					
					} 
				}break;
			
			}
					
		}
	
	

