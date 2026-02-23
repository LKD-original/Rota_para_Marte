if (menu_room_atual != -1)//Desenhando menu
{
	for (var _i = 0; _i < array_length( menu_sel_max[menu_room_atual]); _i++)
	{
		var _txt = scribble( menu_sel_max[menu_room_atual][_i]),
			_larg = _txt.get_width() * menu_x_dist,
			_alt = _txt.get_height() * menu_y_dist,
			_cor = _i == menu_sel_atual ? c_aqua : c_black;
		//Efeitos ao clicar
		if (menu_click and menu_sel_atual == _i)
		{
			if (menu_cor_fx != -1)  _cor = menu_cor_fx;
			if (menu_pisca) _txt.blend( _cor, abs( sin( current_time / 100)));
		};
		_txt.starting_format( "fTexto", _cor);
		_txt.draw( menu_x + (_larg * _i), menu_y  + (_alt * _i));
	};
};

desenha_escurecer_GUI();//Escurece a tela