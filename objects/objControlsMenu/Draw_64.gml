//configs
draw_set_halign(fa_center);

var _x = display_get_gui_width() * 0.5;
var _y = display_get_gui_height() * 0.5;

draw_set_alpha(1);
draw_set_color(c_white);

draw_set_font(fontControlMenu);

//draw text
var _texto = ""

	if (global.idioma == "pt")
	{
		_texto = "COMO JOGAR\n\n" +
		"Neste jogo, você enfrenta inimigos alternando entre dois mundos.\n\n" +
		"Quando está em um mundo, não consegue ver os inimigos do outro,\n" +
		"mas eles ainda podem te atacar.\n\n" +
		"CONTROLES\n\n" +
		"A / W / S / D  -  Movimentação\n" +
		"E  -  Trocar de mundo\n" +
		"Mouse esquerdo  -  Atirar";
	} else if ( global.idioma == "en")
	{
		_texto = "HOW TO PLAY\n\n" +
		"You must survive by switching between two parallel worlds.\n\n" +
		"When you are in one world, enemies from the other become invisible,\n" +
		"but they can still strike you.\n\n" +
		"CONTROLS\n\n" +
		"A / W / S / D  -  Move\n" +
		"E  -  Switch worlds\n" +
		"Left mouse button  -  Shoot";
	}

draw_text(_x, _y - 200 ,_texto);

//drawm menu
draw_set_font(fontMenu);

for (var i = 0; i < array_length(menu); i++)
{
	var _cor = c_white;
	
	//checando se a opção atual está selecionada
	if ( i == atual )
	{	
		_cor = c_red;
	}
	
	draw_set_color( _cor )
	draw_text( _x, _y + 300, menu[i].texto );
	draw_set_color( -1 )
}

//reset
draw_set_font(-1);