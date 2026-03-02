tiro_delay = irandom(FPS);//Delay ao entrar na room
tiro_temp_max = FPS * 2;
tiro_temp = 0;
canhao_spr = sIniPatrulhaArma;//Sprite do canhão
tiro_spr = false;//Informando o sprite do canhão quando atirar
tiro_img = 0;//Frame do tiro
atira = function( _canhao)
{
	if (y + sprite_height > room_height) return;
	if (tiro_temp <= 0 and tiro_delay <= 0)
	{
		var _inst = instance_create_layer( x, y, "Inimigos", oInimigoDisparo);
		_inst.dir = image_angle;
		tiro_spr = true;
		tiro_temp = tiro_temp_max;
	};
	tiro_temp--;
	tiro_delay--;
	if (tiro_spr or tiro_img >= 1)
	{
		tiro_img += sprite_get_speed( _canhao) / FPS;
		tiro_img %= sprite_get_number( _canhao) - 1
		if (tiro_img >= 1) tiro_spr = false;
	};
};