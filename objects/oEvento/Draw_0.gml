
if (tem_texto)
{
	var _index = clamp( texto_atual, 0, array_length( textos) - 1),
		_opcao_unica_check = array_length(textos[_index]) <= 2;//Para evitar erros na criação das caixas de texto
	#region Desenhando as caixas
	//SE FOR ALTERAR, LEMBRE-SE DAS VARIÁVEIS NO CREATE
	var _w = room_width,//Largura da gui
		_h = room_height,//Altura da guo
		_marg_w = _w / 4,//Margem horizontal da tela
		_marg_h = _h / 14,//Margem vertical da tela
		_marg_b = _h / 4,//Margem vertical do botão
		_x = _marg_w,//Posição x da caixa de texto
		_y = _h / 2 + _marg_h,//Posição y da caixa de texto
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
	if (!_opcao_unica_check)
	{
		draw_sprite_stretched( sTexto, opcao_image[0],  _opcao_a_x, _opcao_a_y, _opcao_a_w, _opcao_a_h);//Botão A
		draw_sprite_stretched( sTexto, opcao_image[1], _opcao_b_x, _opcao_b_y, _opcao_b_w,_opcao_b_h);//Botão B
	}
	else
	{
		draw_sprite_stretched( sTexto, opcao_image[0], _opcao_unica_x, _opcao_unica_y,  _opcao_unica_w,  _opcao_unica_h);//Botão único
	};
	#endregion
	#region Desenhando os textos
	var _txt = scribble( textos[texto_atual][0]),
		_txt_marg = sprite_get_width( sTexto) / 8;
	_txt.starting_format( "fTextoTeste", c_white);
	_txt.wrap( _caixa_texto_w - _txt_marg);
	_txt.draw( _x + _txt_marg, _y + _txt_marg, maquina_de_escrever);
	//Desenhando 1 ou 2 textos
	if (_opcao_unica_check)
	{
		//Opção única
		var _txt_u = scribble( textos[texto_atual][1]);
		_txt_u.starting_format( "fTextoTeste", c_white);
		_txt_u.align( fa_center, fa_middle);
		_txt_u.wrap( _opcao_a_w * 2 - _txt_marg);
		_txt_u.draw( _opcao_b_x + _txt_marg, _opcao_a_y + _opcao_a_h / 2);
	}
	else
	{
		//Opção A
		var _txt_a = scribble( textos[texto_atual][1]);
		_txt_a.starting_format( "fTextoTeste", c_white);
		_txt_a.align( fa_center, fa_middle);
		_txt_a.wrap( _opcao_a_w - _txt_marg);
		_txt_a.draw( _opcao_a_x + _opcao_a_w / 2, _opcao_a_y + _opcao_a_h / 2);
		//Opção B
		var _txt_b = scribble( textos[texto_atual][2]);
		_txt_b.starting_format( "fTextoTeste", c_white);
		_txt_b.align( fa_center, fa_middle);
		_txt_b.wrap( _opcao_b_w - _txt_marg);
		_txt_b.draw( _opcao_b_x + _opcao_b_w / 2, _opcao_b_y + _opcao_b_h / 2);
	};
	#endregion
}
if (tem_estacao)
{
	#region Desenhando as caixas
	//SE FOR ALTERAR, LEMBRE-SE DAS VARIÁVEIS NO CREATE
	var _w = room_width,//Largura da gui
		_h = room_height,//Altura da guo
		_marg_w = _w / 4,//Margem horizontal da tela
		_marg_h = _h / 14,//Margem vertical da tela
		_marg_b = _h / 4,//Margem vertical do botão
		_x = _marg_w,//Posição x da caixa de texto
		_y = _h / 3,//Posição y da caixa de texto
		//Posição da caixa de texto
		_caixa_texto_x = _x,
		_caixa_texto_y = _y,
		_caixa_texto_w = _w - _x - _marg_w,
		_caixa_texto_h = _h - _y - _marg_h,
		//Retratos da estação
		_ret_sprite = sTexto,
		_ret_scale = 2,
		_ret_marg_x = sprite_get_width( sTexto) / 2 * _ret_scale,
		_ret_marg_y = sprite_get_height( sTexto);
	//Desenhando a caixa de texto
	draw_sprite_stretched( sTexto, 0, _caixa_texto_x, _caixa_texto_y, _caixa_texto_w, _caixa_texto_h);
	//Desenhando os tripulantes da estação
	for (var _i = 0; _i < 4; _i++)
	{
		draw_sprite_ext( sTexto, 0, _caixa_texto_x + _ret_marg_x + (_ret_marg_x * 2 * _i), _caixa_texto_y + _ret_marg_y * .75, _ret_scale, _ret_scale, 0, c_white, 1);
	};
	//Desenhando os tripulantes da nave
	for (var _i = 0; _i < 4; _i++)
	{
		draw_sprite_ext( sTexto, 0, _caixa_texto_x + _ret_marg_x + (_ret_marg_x * 2 * _i), _caixa_texto_y + _ret_marg_y * 4, _ret_scale, _ret_scale, 0, c_white, 1);
	};
	#endregion
	#region Desenhando os textos
	//Informando quem é a estação
	var _txt = scribble( "Estação Espacial"),
		_txt_marg = sprite_get_width( sTexto) / 8;
	_txt.align( fa_center, fa_top);
	_txt.starting_format( "fTextoTeste", c_white);
	_txt.draw( _w / 2, _y + _txt_marg);
	//Informando quem é a nave
	var _txt = scribble( "Nave"),
		_txt_marg = sprite_get_width( sTexto) / 8;
	_txt.align( fa_center, fa_bottom);
	_txt.starting_format( "fTextoTeste", c_white);
	_txt.draw( _w / 2, _h - _marg_h - _txt_marg);
	#endregion
};
draw_self();//DEBUG