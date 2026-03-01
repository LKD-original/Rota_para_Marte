event_inherited();
vel = 2;
vel_map = 1;
canhao_spr = sIniCacadorArma;
tiro_delay = irandom(FPS/4);
tiro_temp_max = FPS / 2;
delay_pers_max = FPS / 2;//Delay pra perseguir o jogador
delay_pers = delay_pers_max;
pers_x = oNaveFase.x;//Última posição do jogador
atira = function( _canhao)
{
	if (y + sprite_height < 0) return;
	if (tiro_temp <= 0 and tiro_delay <= 0)
	{
		var _tiro_1 = instance_create_layer( x + 10, bbox_bottom, "Inimigos", oInimigoDisparo),
			_tiro_2 = instance_create_layer( x - 10, bbox_bottom, "Inimigos", oInimigoDisparo);
		_tiro_1.sprite_index = sIniCacadorTiro;
		_tiro_2.sprite_index = sIniCacadorTiro;
		_tiro_2.image_yscale = -1;
		tiro_spr = true;
		tiro_temp = tiro_temp_max;
	};
	tiro_temp--;
	tiro_delay--;
	if (tiro_spr or tiro_img >= 1)
	{
		tiro_img += sprite_get_speed( _canhao) / FPS;
		tiro_img %= sprite_get_number( _canhao) - 1;
		if (tiro_img >= 1) tiro_spr = false;
	};
};
mover = function()
{
	if (y > 0)
	{
		if (delay_pers <= 0)
		{
			pers_x = oNaveFase.x;
			//Dando imprecisão
			pers_x += irandom(60) * choose(1, -1)
			delay_pers = delay_pers_max;
		};
		var _dist = point_distance( x, 0, pers_x, 0),
				_dir = point_direction( x, 0, pers_x, 0),
				_velh = _dist <= vel ? _dist : vel;
			if (y > oNaveFase.y) _velh = 0;
		delay_pers--;
		velh = lerp( velh, lengthdir_x( _velh, _dir), .25);
		if (place_meeting( x + velh, y, oInimigoCacador)) velh = -velh;
	};
	velv = vel + vel_map;
	if (global.fase_tipo == FASE.ataque)
	{
		if (y >= -ystart)
		{
			velv = 0;
		};
	};
	if (y - sprite_height > room_height) instance_destroy();
};