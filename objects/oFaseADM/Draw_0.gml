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
};