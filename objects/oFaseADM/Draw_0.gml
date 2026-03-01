if (instance_exists( oNaveFase))//Desenhando informações da nave
{
	var _nave_w = sprite_get_width( sNaveFaseInter) + 8,
		_nave_h = sprite_get_height( sNaveFaseInter) + 8,
		_nave_y = room_height / 2 + (_nave_h),
		_marg = 30,
		_nave_x =  global.lados[0] - _marg - _nave_w;
	for (var _i = 0; _i < 4; _i++)
	{
		var _img = 0;
		if (global.nave_vida <= _i) _img = 1
		draw_sprite( sNaveFaseInter, _img, _nave_x, _nave_y - (_nave_h * _i));
	};
	//Desenhando a blindagem
	if (instance_exists( oNaveBlindagem))
	{
		draw_sprite( sNaveBlindInter, 0, _nave_x, _nave_y - (_nave_h * (global.nave_vida - 1)))
	};
	//Desenhando a recarga de pitstop
	var _dividir_espaco = false;
	if (instance_exists( oNavePitstop))
	{
		_dividir_espaco = true;
		var _bar_marg = 8,
			_porcento = oNavePitstop.stop_temp/ oNavePitstop.stop_temp_max * 100,
			_recarga = oNavePitstop.cura_delay/ oNavePitstop.cura_delay_max * 100,
			_mold_h = 32,//Margem vertical do molde
			_x_plus = -16;//Deslocamento horiontal
		draw_healthbar(_nave_x - _bar_marg + _x_plus, _nave_y + _nave_h, _nave_x - _nave_w + _bar_marg + _x_plus, _nave_y - (_nave_h * 3), _porcento, c_black, c_dkgray, c_aqua, 2, true, true);
		draw_healthbar(_nave_x - _bar_marg + _x_plus, _nave_y + _nave_h, _nave_x - _nave_w + _bar_marg + _x_plus, _nave_y - (_nave_h * 3), _recarga, c_black, c_dkgray, c_aqua, 2, false, false);
		draw_sprite_stretched( sNavePitstopInter, 0,  _nave_x - _nave_w - _bar_marg + _x_plus, _nave_y - _mold_h / 2 - (_nave_h * 3), _nave_w + _bar_marg, (_nave_h * 4) + _mold_h)
	};
	//Desenhando a recarga de sucateador
	if (instance_exists( oNaveSucata))
	{
		var _bar_marg = 8,
			_porcento = oNaveSucata.mortes/ oNaveSucata.mortes_max * 100,
			_recarga = oNaveSucata.cura_delay/ oNaveSucata.cura_delay_max * 100,
			_mold_h = 32,//Margem vertical do molde
			_x_plus = _dividir_espaco ? -112 : -16;//Deslocamento horiontal
		draw_healthbar(_nave_x - _bar_marg + _x_plus, _nave_y + _nave_h, _nave_x - _nave_w + _bar_marg + _x_plus, _nave_y - (_nave_h * 3), _porcento, c_black, c_dkgray, c_lime, 2, true, true);
		draw_healthbar(_nave_x - _bar_marg + _x_plus, _nave_y + _nave_h , _nave_x - _nave_w + _bar_marg + _x_plus, _nave_y - (_nave_h * 3), _recarga, c_black, c_dkgray, c_lime, 2, false, false);
		draw_sprite_stretched( sNavePitstopInter, 1,  _nave_x - _nave_w - _bar_marg + _x_plus, _nave_y - _mold_h / 2 - (_nave_h * 3), _nave_w + _bar_marg, (_nave_h * 4) + _mold_h)
	};
};
//Desenhando os objetivos da fase
var _txt = scribble( "Objetivo:");
	_txt.starting_format("fTextoPdr", c_white);
	_txt.align( fa_center, fa_top);
	_txt.draw( global.lados[0] / 2, 20);
if (fase_obj == 0)
{
	var _larg = 80,
		_temp = (fase_tempo_max - fase_tempo) / fase_tempo_max * 100;
	draw_healthbar( global.lados[0] / 2 - _larg, 50, global.lados[0] / 2 + _larg, 70, _temp, c_black, c_green, c_lime, 0, true, false);
	var _txt2 = scribble( "[c_green]Sobreviva");
	_txt2.starting_format("fTextoPdr", c_white);
	_txt2.align( fa_center, fa_top);
	_txt2.draw( global.lados[0] / 2, 70);
};
if (fase_obj == 1)
{
	var _qtd_total = mortos_alvo, 
		_qtd = clamp(qtd_inimigos_mortos, 0, _qtd_total),
		_qtd_cor = _qtd >= _qtd_total ? "[c_lime]" : "[c_yellow]",
		_txt2 = scribble( _qtd_cor + string(_qtd) + "[/]|[c_green]" + string(_qtd_total) + "\n[c_red]Derrote");
	_txt2.starting_format("fTextoPdr", c_white);
	_txt2.align( fa_center, fa_top);
	_txt2.draw( global.lados[0] / 2, 50);
};
if (fase_obj == 2)
{
	//Sobreviva
	var _larg = 80,
		_temp = (fase_tempo_max - fase_tempo) / fase_tempo_max * 100;
	draw_healthbar( global.lados[0] / 2 - _larg, 50, global.lados[0] / 2 + _larg, 70, _temp, c_black, c_green, c_lime, 0, true, false);
	var _txt2 = scribble( "[c_green]Sobreviva");
	_txt2.starting_format("fTextoPdr", c_white);
	_txt2.align( fa_center, fa_top);
	_txt2.draw( global.lados[0] / 2, 70);
	//Derrote
	var _qtd_total = mortos_alvo, 
		_qtd = clamp(qtd_inimigos_mortos, 0, _qtd_total),
		_qtd_cor = _qtd >= _qtd_total ? "[c_lime]" : "[c_yellow]",
		_txt3 = scribble( "OU\n" + _qtd_cor + string(_qtd) + "[/]|[c_green]" + string(_qtd_total) + "\n[c_red]Derrote");
	_txt3.starting_format("fTextoPdr", c_white);
	_txt3.align( fa_center, fa_top);
	_txt3.draw( global.lados[0] / 2, 100);	
};
//Texto de fim de jogo
if (global.nave_vida <= 0)
{
	var _txt_fim = scribble( "Fim de jogo\npressione qualquer tecla");
	_txt_fim.starting_format( "fTextoPdr", c_white);
	_txt_fim.align( fa_center, fa_middle);
	_txt_fim.draw( room_width / 2, room_height / 2);
};