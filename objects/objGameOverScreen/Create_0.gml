//estrutura do menu
opcao1 =
{
	texto : "",
	
	funcao : function()
	{
		//reset
		global.enemysSpawn = 0;
		global.enemysWave = 10;
		global.totalEnemysKill = 0;
		global.velEnemysPlus = 0;
		global.wave = 1;
		global.wavesKill = 0;
		
		global.pause = false;
		
		room_restart();
	}
}

opcao2 =
{
	texto : "",
	
	funcao : function()
	{
		global.pause = false;
		global.destino = RoomInitializer;
		
		//reset
		global.enemysSpawn = 0;
		global.enemysWave = 10;
		global.totalEnemysKill = 0;
		global.velEnemysPlus = 0;
		global.wave = 1;
		global.wavesKill = 0;
		
		layer_sequence_create( "transicao", 0, 0, toBlack);
		instance_destroy(objPauseMenu);
	}
}
	
opcao3 =
{
	tento: "",
	
	funcao: function()
	{
		game_end();
	}
}

//menu
menu = [opcao1, opcao2, opcao3];

//váriavel para saber indice
atual = 0;

//function idioma
	function idioma()
	{
		if (global.idioma == "pt")
	{
		menu[0].texto = "Reiniar";
		menu[1].texto = "Menu";
		menu[2].texto = "Fechar jogo";
	}
	else if (global.idioma == "en")
	{
		menu[0].texto = "Play again";
		menu[1].texto = "Main menu";
		menu[2].texto = "Close game";
	
	}
	
	}
	
	idioma();
	
	idiomaAtual = global.idioma;