event_inherited();
vel = 3;
vel_map = 0;
tiro_delay = irandom(FPS);//Delay ao entrar na room
tiro_temp_max = FPS * 2;
tiro_temp = 0;
canhao_spr = sIniPatrulhaArma;//Sprite do canhão
tiro_spr = false;//Informando o sprite do canhão quando atirar
tiro_img = 0;//Frame do tiro
estado = "mover";
atira = function( _canhao)
{
	if (y + sprite_height < 0) return;
	if (tiro_temp <= 0 and tiro_delay <= 0)
	{
		instance_create_layer( x, bbox_bottom, "Inimigos", oInimigoDisparo);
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
maquina_de_estados = function()
{
	switch( estado)
	{
		case "mover": mover(); atira( canhao_spr); break;
		case "morte": estado_morte(); break;
	};
	if (global.fase_tipo == FASE.ataque)
	{
		if (y >= -ystart)
		{
			velv = 0;
		};
	};
};
