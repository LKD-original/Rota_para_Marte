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
	draw_sprite_stretched( sUIDecisao, 0, _caixa_texto_x, _caixa_texto_y, _caixa_texto_w, _caixa_texto_h - _opcao_unica_h);
	//Desenhando os botões de opções
	if (!_opcao_unica_check)
	{
		draw_sprite_stretched( sUIBotao, opcao_image[0],  _opcao_a_x, _opcao_a_y, _opcao_a_w, _opcao_a_h);//Botão A
		draw_sprite_stretched( sUIBotao, opcao_image[1], _opcao_b_x, _opcao_b_y, _opcao_b_w,_opcao_b_h);//Botão B
	}
	else
	{
		draw_sprite_stretched( sUIBotao, opcao_image[0], _opcao_unica_x, _opcao_unica_y,  _opcao_unica_w,  _opcao_unica_h);//Botão único
	};
	#endregion
	#region Desenhando os textos
	var _txt = scribble( textos[texto_atual][0]),
		_txt_margw = sprite_get_width( sUIDecisao) / 4,
		_txt_margh = sprite_get_height( sUIDecisao) / 3;
	_txt.starting_format( "fTextoPdr", c_white);
	_txt.wrap( _caixa_texto_w - _txt_margw * 2);
	_txt.draw( _x + _txt_margw, _y + _txt_margh - 4, maquina_de_escrever);
	//Desenhando 1 ou 2 textos
	if (_opcao_unica_check)
	{
		//Opção única
		var _txt_u = scribble( textos[texto_atual][1]);
		_txt_u.starting_format( "fTextoPdr", c_white);
		_txt_u.align( fa_center, fa_middle);
		_txt_u.wrap( _opcao_a_w * 2 - _txt_margw);
		_txt_u.draw( _opcao_b_x + _txt_margw, _opcao_a_y + _opcao_a_h / 2 + 4);
	}
	else
	{
		//Opção A
		var _txt_a = scribble( textos[texto_atual][1]);
		_txt_a.starting_format( "fTextoPdr", c_white);
		_txt_a.align( fa_center, fa_middle);
		_txt_a.wrap( _opcao_a_w - _txt_margw);
		_txt_a.draw( _opcao_a_x + _opcao_a_w / 2, _opcao_a_y + _opcao_a_h / 2 + 4);
		//Opção B
		var _txt_b = scribble( textos[texto_atual][2]);
		_txt_b.starting_format( "fTextoPdr", c_white);
		_txt_b.align( fa_center, fa_middle);
		_txt_b.wrap( _opcao_b_w - _txt_margw);
		_txt_b.draw( _opcao_b_x + _opcao_b_w / 2, _opcao_b_y + _opcao_b_h / 2 + 4);
	};
	//Desenhando a moral
	var _trip_qtd = 0;
	for (var _i = 0; _i < 4; _i++)
	{
		if (global.tripulacao[_i][TRIP.identidade] != 0)
		{
			var _frase = global.tripulacao[_i][TRIP.nome] + ": " + string(global.tripulacao[_i][TRIP.humor]),
				_txt_trip = scribble( _frase);
				_txt_trip.starting_format( "fTextoPdr", c_white);
				_txt_trip.align( fa_bottom, fa_right);
				_txt_trip.draw( room_width - 40,  room_height - 40 - (30 * _trip_qtd));
				_trip_qtd++;
		};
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
		//Molduras da estação
		_mold_sprite = sUIMoldura,
		_mold_scale = 2,
		_mold_marg_x = sprite_get_width( _mold_sprite) / 2 * _mold_scale,
		_mold_marg_y = sprite_get_height( _mold_sprite) * _mold_scale;
	//Desenhando a caixa de texto
	draw_sprite_stretched( sUIDecisao, 0, _caixa_texto_x, _caixa_texto_y, _caixa_texto_w, _caixa_texto_h);
	//Desenhando os tripulantes da estação
	for (var _i = 0; _i < 4; _i++)
	{
		//Posição das molduras
		var _mold_x = _caixa_texto_x + _mold_marg_x + (_mold_marg_x * 2 * _i),
			_mold_y = _caixa_texto_y + _mold_marg_y * .375,
		//Posição dos retratos
			_ret_x = _mold_x + _mold_marg_x,
			_ret_y = _mold_y + _mold_marg_y / 2;
		draw_sprite_ext( sUIRetratos, est_tripulantes[_i][TRIP.retrato], _ret_x, _ret_y, _mold_scale, _mold_scale, 0, c_white, 1);
		draw_sprite_ext( _mold_sprite, est_botao_estacao[_i], _mold_x, _mold_y, _mold_scale, _mold_scale, 0, c_white, 1);	
	};
	//Desenhando os tripulantes da nave
	for (var _i = 0; _i < 4; _i++)
	{
		//Posição das molduras
		var _mold_x = _caixa_texto_x + _mold_marg_x + (_mold_marg_x * 2 * _i),
			_mold_y = _caixa_texto_y + _mold_marg_y * 2,
		//Posição dos retratos
			_ret_x = _mold_x + _mold_marg_x,
			_ret_y = _mold_y + _mold_marg_y / 2;
		draw_sprite_ext( sUIRetratos, global.tripulacao[_i][TRIP.retrato], _ret_x, _ret_y, _mold_scale, _mold_scale, 0, c_white, 1);
		draw_sprite_ext( _mold_sprite, est_botao_nave[_i], _mold_x, _mold_y, _mold_scale, _mold_scale, 0, c_white, 1);
	};
	//Desenhando o botão principal
	var _bot_cen = _caixa_texto_x + (_caixa_texto_w / 2),//H
		_bot_mid = _caixa_texto_y + (_caixa_texto_h / 2),//V
		_bot_w = sprite_get_width( sUIBotao) * _mold_scale,
		_bot_h = sprite_get_height( sUIBotao) * _mold_scale / 4,
		_bot_x = _bot_cen - _bot_w,
		_bot_y = _bot_mid - _bot_h,
		_bot_x2 = (_bot_cen + _bot_w) - _bot_x,
		_bot_y2 = (_bot_mid + _bot_h) - _bot_y,
		_delay = 100 * est_confirmar_delay/est_confirmar_delay_max,
		//Determina a cor da barra de vida
		_bar_color_max = [ c_gray, c_red, c_lime, c_aqua],
		_bar_color = _bar_color_max[est_botao_acao_mod];//Determina a cor da barra de vida
	draw_healthbar( _bot_x, _bot_y, _bot_x + _bot_x2, _bot_y + _bot_y2, _delay, c_white, _bar_color, _bar_color, 0, false, false);
	draw_sprite_stretched( sUIEstBotao, est_botao_acao, _bot_x, _bot_y, _bot_x2, _bot_y2);
	//Botão de sair
	var _sair_x = _bot_x + _bot_x2,
		_sair_w = _mold_scale,
		_sair_y = _bot_y,
		_sair_h = _mold_scale / 2,
		_sair_x2 = _sair_x + (sprite_get_width( sUIEstBotao)) * _sair_w,
		_sair_y2 = _sair_y + (sprite_get_height( sUIEstBotao)) * _sair_h,
		_sair_temp = est_sair_temp/est_sair_temp_max * 100
	//Barra de carregamento
	draw_healthbar( _sair_x, _sair_y, _sair_x2 , _sair_y2, _sair_temp, c_white, c_red, c_red, 0, 0, 0);
	draw_sprite_ext( sUIEstBotao, est_sair_spr, _sair_x, _sair_y, _sair_w, _sair_h, 0, c_white, 1);
	//Tela de descrição
	var _desc_w = sprite_get_width( sDescricao) * 5,
		_desc_h = sprite_get_height( sDescricao) * 2,
		_desc_x = _caixa_texto_x,
		_desc_y = _caixa_texto_y - _desc_h;
	draw_sprite_ext( sDescricao, 0, _desc_x, _desc_y, 5, 2, 0, c_white, 1);
	#endregion
	#region Desenhando os textos
	//Criando as variáveis
	var _txt_est = scribble( "Estação Espacial"),
		_txt_nav = scribble( "Nave"),
		_txt_marg = sprite_get_width( sUIDecisao) / 8;
	//Informando quem é a estação
	_txt_est.starting_format( "fTextoPdr", c_white);
	_txt_est.align( fa_center, fa_top);
	_txt_est.draw( _w / 2, _y + _txt_marg);
	//Informando quem é a nave
	_txt_nav.starting_format( "fTextoPdr", c_white);
	_txt_nav.align( fa_center, fa_bottom);
	_txt_nav.draw( _w / 2, _h - _marg_h - _txt_marg);
	//Desenhando o botão de ação
	var _modos = ["------", "Expulsar", "Adicionar"],
		_txt_bot = scribble( _modos[est_botao_acao_mod]),
		_y_plus = 5;
	_txt_bot.starting_format( "fTextoPdr", c_white);
	_txt_bot.align( fa_center, fa_middle);
	_txt_bot.draw( _bot_cen, _bot_mid + _y_plus);
	//Botão de sair
	var _txt_sair = scribble( "Sair");
	_txt_sair.starting_format( "fTextoPdr", c_white);
		_txt_sair.align( fa_center, fa_middle);
	_txt_sair.draw( lerp( _sair_x, _sair_x2, .5), lerp( _sair_y, _sair_y2, .5) + _y_plus);
	#endregion
	//Descrição dos personagens
	var _string_desc = est_desc_extra + global.poder_desc[est_desc],
		_txt_desc = scribble( _string_desc),
		_desc_marg = 20;
	_txt_desc.starting_format( "fTextoDesc", c_white);
	_txt_desc.wrap(_desc_w - _desc_marg * 2);
	_txt_desc.draw( _desc_x + _desc_marg * 1.2, _desc_y + _desc_marg);
};
//draw_self();//DEBUG