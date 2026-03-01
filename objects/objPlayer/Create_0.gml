#region HP
hp = 3;

//tempo sem dano 
invencivel = false;
dano = 0;
danoTimer = 60;

	//hp método
	damage = function()
	{
		//váriavel de dano/ativando dano
		if (invencivel == true )
		{
			dano++;
			
			if (dano >= danoTimer)
			{
				invencivel = false;
				dano = 0;
			}
		
		}
		
		//se poder levar dano
		if ( !invencivel )
		{	
			//dano encostando nos inimigos
			if ( place_meeting( x, y, objFIreHead) ) 
			|| (place_meeting( x, y, objSkeletonBase) )
			|| (place_meeting( x, y, objSkeletonShooter) ) 
			|| (place_meeting( x, y, objFIreHeadBoss) )
			{
				//diminuindo hp
				hp--;
				
				//sound
				audio_play_sound(sndHurt1, 0, false, 1,0);
				
				//screen shake
				screenShake(30);	
				
				//fica invencível
				invencivel = true;
				dano = 0;		
			}
			
			//dano do tiro
			var _tiro = instance_place(x, y, objTiroEnemy);

			if (_tiro != noone)
			{
			    hp--;
    
			    audio_play_sound(sndHurt1, 0, false, 1, 0);
			    screenShake(30);

			    instance_destroy(_tiro); // destrói o tiro
				
				//fica invencível
				invencivel = true;
				dano = 0;
			}
		
			//morrendo		
			if ( hp == 0 )
			{
				//screen shake
				screenShake(50);
				
				//pausa o jogo
				global.pause = true;
				
				//tela de game over
				instance_create_layer(x, y, "controladores", objGameOverScreen);
				
				//destroi
				instance_destroy();
			}

		}
		
	}

#endregion

#region moviment
vel = 1.2

	//metódo de movimentação
	playerControl = function() 
	{
		//inputs
		var _cima, _baixo, _drt, _esq;
		
		_cima = keyboard_check( ord("W"));
		_baixo = keyboard_check( ord("S"));
		_drt = keyboard_check(ord("D"));
		_esq = keyboard_check(ord("A"));
		
		//movimento
			//vertical
			if ( !place_meeting( x, y - vel, objWall ) ) && ( !place_meeting(x, y - vel, objTree)) //colissão
			{
				if ( _cima )
				{
					y = y - vel;
				}
			}
			
			if ( !place_meeting( x, y + vel, objWall ) ) && ( !place_meeting(x, y + vel, objTree)) //colissão
			{
				if ( _baixo )
				{
					y = y + vel;
				}
			}
		
			//horizontal
			if ( !place_meeting( x + vel , y, objWall) ) &&  ( !place_meeting(x + vel , y, objTree)) //colissão
			{
				if ( _drt )
				{
					x = x + vel;
				}
			}
			
			if ( !place_meeting( x - vel, y, objWall ) ) &&  ( !place_meeting(x - vel, y, objTree)) //colissão
			{
				if ( _esq )
				{
					x = x - vel;
				}
			}
	}

#endregion

#region shot
	//timer tiro
	timerTiro = 0;
	esperaTiro = 25;
	
	//metódo de tiro
	tiro = function ()
	{
		//timer
		if ( timerTiro < esperaTiro )
		{
			timerTiro++;
		}
		
		//input
		var _tiroBot;
		
		_tiroBot = mouse_check_button(mb_left);
		
			//tiro
			if ( _tiroBot && timerTiro >= esperaTiro )
			{
				//som
				audio_play_sound(sndShot, 0, 0);
				//direção
				var _dir = point_direction(x, y, mouse_x, mouse_y);
			
				//tiro
				var _tiro = instance_create_layer(x + (8 * image_xscale), y + 4, "tiro", objTiro );
				_tiro.direction = _dir;
				_tiro.speed = 3;
				_tiro.image_angle = _dir;
			
				timerTiro = 0;
			}
	}
	
#endregion

#region sprit control
sprite = function ()
	{
		//inputs
		var _drt = keyboard_check(ord("D"));
		var _esq = keyboard_check(ord("A"));
		var _cima = keyboard_check(ord("W"));
		var _baixo = keyboard_check(ord("S"));
		
		if ( _drt ) image_xscale = 1;
		if ( _esq ) image_xscale = -1;
		
		var _movendo = _drt || _esq || _cima || _baixo
		
		if ( !_movendo ) 
		{
			image_index = 0;
			image_speed = 0;
		} else { image_speed = 1;}
	
	
	}

#endregion