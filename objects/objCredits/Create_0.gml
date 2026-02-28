//estrutura do menu
opcao1 =
{
	texto : "",
	
	funcao : function()
	{
		global.destino = RoomMenu;
		layer_sequence_create( "transicao", 0, 0, toBlack );
	}
}


//menu
menu = [opcao1];

//váriavel para saber indice
atual = 0;


//function idioma
	function idioma()
	{
		if (global.idioma == "pt")
	{
		menu[0].texto = "Voltar";
	
	}
	else if (global.idioma == "en")
	{
		menu[0].texto = "Back to menu";
	
	}
	
	}
	
	idioma();
	
	idiomaAtual = global.idioma;
	