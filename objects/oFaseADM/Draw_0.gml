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