//inputs
 var _baixo = keyboard_check_pressed(vk_down) or keyboard_check_pressed(ord("S"));
 var _cima = keyboard_check_pressed(vk_up) or keyboard_check_pressed(ord("W"));
 
 //mudando de opção
 if ( _baixo ) { atual++; }
 if ( _cima ) { atual--; }
 
 //limitando a váriavel atual
 atual = clamp( atual,0, array_length(menu) - 1);
 
 //executando opções do menu
 if (keyboard_check_pressed(vk_enter))
 {
	 menu[atual].funcao();
 }
 
 //fechando o menu
 if (keyboard_check_pressed(vk_escape)) 
 {
	 global.pause = false;
 }
 
 if (global.pause == false)
		{
			instance_destroy()
		}
 
 //idioma
 if (idiomaAtual != global.idioma)
 {
	idioma();
	idiomaAtual = global.idioma
 }
