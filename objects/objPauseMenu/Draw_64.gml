//configs
draw_set_halign(fa_center);

draw_set_font(fontMenu);

 var _x = display_get_gui_width() * 0.5;
 var _y = display_get_gui_height() * 0.5;
 
 //altura entre itens
 var _altura = 40;

//drawm black screen
		draw_set_color(c_black)
		draw_set_alpha(0.8);
		
		draw_rectangle( 0, 0, display_get_gui_width(), display_get_gui_height(), true );
		
		//reset
		draw_set_alpha(1);
		draw_set_color(c_white);

//drawm menu
for (var i = 0; i < array_length(menu); i++)
{
	var _cor = c_white;
	
	//checando se a opção atual está selecionada
	if ( i == atual )
	{	
		_cor = c_red;
	}
	
	draw_set_color( _cor )
	draw_text( _x, _y + _altura * i, menu[i].texto );
	draw_set_color( -1 )
}

//reset
draw_set_font(-1);