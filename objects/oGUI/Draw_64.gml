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

//Caixa de texto
//SE FOR ALTERAR, LEMBRE-SE DAS VARIÁVEIS NO CREATE
var _w = display_get_gui_width(),//Largura da gui
	_h = display_get_gui_height(),//Altura da guo
	_marg_w = _w / 4,//Margem horizontal da tela
	_marg_h = _h / 14,//Margem vertical da tela
	_marg_b = _h / 3,//Margem vertical do botão
	_x = _marg_w,//Posição x da caixa de texto
	_y = _h / 2,//Posição y da caixa de texto
	//Posição da caixa de texto
	_caixa_texto_x = _x,
	_caixa_texto_y = _y,
	_caixa_texto_w = _w - _x - _marg_w,
	_caixa_texto_h = _h - _y - _marg_h,
	//Posição da opção única
	_opcao_unica_x = _x, 
	_opcao_unica_y = _y + _marg_b,
	_opcao_unica_w = _w - _x - _marg_w,
	_opcao_unica_h = _h - _y - _marg_h - _marg_b,
	//Posição da opção A
	_opcao_a_x = _x,
	_opcao_a_y = _y + _marg_b,
	_opcao_a_w = _w - _x - _marg_w * 2,
	_opcao_a_h = _h - _y - _marg_h - _marg_b,
	//Posição da opção B
	_opcao_b_x = _x + _marg_w,
	_opcao_b_y = _y + _marg_b,
	_opcao_b_w = _w - _x - _marg_w * 2,
	_opcao_b_h = _h - _y - _marg_h - _marg_b;
//Desenhando a caixa de texto
draw_sprite_stretched( sTexto, 0, _caixa_texto_x, _caixa_texto_y, _caixa_texto_w, _caixa_texto_h);
//Desenhando os botões de opções
if (!opcao_unica)
{
	draw_sprite_stretched( sTexto, opcao_image[0],  _opcao_a_x, _opcao_a_y, _opcao_a_w, _opcao_a_h);//Botão A
	draw_sprite_stretched( sTexto, opcao_image[1], _opcao_b_x, _opcao_b_y, _opcao_b_w,_opcao_b_h);//Botão B
}
else
{
	draw_sprite_stretched( sTexto, opcao_image[2], _opcao_unica_x, _opcao_unica_y,  _opcao_unica_w,  _opcao_unica_h);//Botão único
};

desenha_escurecer_GUI();//Escurece a tela