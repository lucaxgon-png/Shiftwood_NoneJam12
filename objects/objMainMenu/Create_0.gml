//estrutura do menu 
	opcao1 =
	{
		texto : "",
	
		funcao : function()
		{	
			global.destino = RoomPartida;
			layer_sequence_create("transicao", 0, 0, toBlack)
		}
	}

	opcao2 =
	{
		texto : "",
	
		funcao : function()
		{
			global.destino = RoomControls;
			layer_sequence_create( "transicao", 0, 0, toBlack );
		}
	}

	opcao3 =
	{
		texto : "",
	
		funcao : function()
		{
			global.destino = RoomCredits;
			layer_sequence_create( "transicao", 0, 0, toBlack );
		}
	}

	opcao4 = 
	{
		texto : "",
	
		funcao : function()
		{
			if (global.idioma == "pt")
			{
				global.idioma = "en"
			} else if ( global.idioma == "en")
			{
				global.idioma = "pt"
			}
		}

	}
	
	opcao5 =
	{
		texto : "",
		
		funcao : function()
		{
			game_end();
		}

	}
	
	
//menu
menu = [opcao1, opcao2, opcao3, opcao4, opcao5];

//váriavel para saber indice
atual = 0;


//function idioma
	function idioma()
	{
		if (global.idioma == "pt")
	{
		menu[0].texto = "Jogar";
		menu[1].texto = "Controles";
		menu[2].texto = "Créditos";
		menu[3].texto = "Idioma: Português";
		menu[4].texto = "Fechar o jogo";
	}
	else if (global.idioma == "en")
	{
		menu[0].texto = "Play";
		menu[1].texto = "Controls";
		menu[2].texto = "Credits";
		menu[3].texto = "Language: English";
		menu[4].texto = "Close game";
	}
	
	}
	
	idioma();
	
	idiomaAtual = global.idioma;
	