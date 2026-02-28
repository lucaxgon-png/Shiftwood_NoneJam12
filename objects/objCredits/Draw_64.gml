//configs
draw_set_halign(fa_center);

var _x = display_get_gui_width() * 0.5;
var _y = display_get_gui_height() * 0.5;

draw_set_alpha(1);
draw_set_color(c_white);

draw_set_font(fontControlMenu);

//draw text
//draw text
var _texto = ""
	
	if (global.idioma == "pt")
	{
		_texto =  "CRÉDITOS\n\n" +
		"Desenvolvido por\n" +
		"Lucas Gonçalves\n\n" +
		"Programação, Game Design e Pixel Art\n" +
		"Lucas Gonçalves\n\n" +
		"Efeitos Sonoros\n" +
		"Chequered Ink\n" +
		"Recursos disponibilizados via itch.io\n\n" +
		"Músicas\n" +
		"Doug T\n" +
		"Recursos disponibilizados via itch.io";
	} else if (global.idioma == "en")
	{
		_texto ="CREDITS\n\n" +
		"Developed by\n" +
		"Lucas Gonçalves\n\n" +
		"Programming, Game Design & Pixel Art\n" +
		"Lucas Gonçalves\n\n" +
		"Sound Effects\n" +
		"Chequered Ink\n" +
		"Assets sourced from itch.io\n\n" +
		"Music\n" +
		"Doug T\n" +
		"Assets sourced from itch.io";
	}

draw_text(_x, _y - 250 ,_texto);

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