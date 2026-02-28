//configs
draw_set_halign(fa_center);

draw_set_font(fontMenu2);

 var _x = display_get_gui_width() * 0.5;
 var _y = display_get_gui_height() * 0.5;
 
 //altura entre itens
 var _altura = 60;
 
//drawm menu
for (var i = 0; i < array_length(menu); i++)
{
	
	//cor principal
	var _cor = c_white;
	
	//checando se a opção atual está selecionada
	if ( i == atual )
	{	
		_cor = c_red;
	}
	
	draw_set_color( _cor )
	draw_text( _x, _y + _altura * i - 60, menu[i].texto );
	draw_set_color( -1 )
}

//reset
draw_set_font(-1);
