var _can_x = x - lengthdir_x( tiro_y_pos * image_xscale, ang_nave - 90),
	_can_y = y - lengthdir_y( tiro_y_pos * image_yscale, ang_nave - 90),
	_can_ang = estado != "morte" ? 0 : ang_nave,
	_ant_ser = ang_nave != 0;
//Ativando antiserrilhamento
gpu_set_tex_filter( _ant_ser);
#region Canhão
draw_sprite_ext( sprites_totais[ID_SPRITE.canhao], sprites_frame[ID_SPRITE.canhao], _can_x, _can_y, image_xscale, image_yscale, _can_ang, c_white, sprite_alpha);
//Desenhando os canhões extras
for (var _i = 0; _i < 4; _i++)
{
	if (global.tripulacao[_i][TRIP.poder] == PODERES.atk_duplo)
	{
		for (var _j = 0; _j < 2; _j++)
		{
			var _ang = _j ? 15 : -15;
			draw_sprite_ext( sprites_totais[ID_SPRITE.canhao], sprites_frame[ID_SPRITE.canhao], _can_x - sign(_ang) * 12, _can_y + 16, image_xscale, image_yscale, _can_ang + _ang, c_white, sprite_alpha);
		};
	};
};
#endregion
draw_sprite_ext( sprites_totais[sprite_nave], sprites_frame[sprite_nave], x, y, image_xscale, image_yscale, ang_nave, c_white, sprite_alpha);//Nave do jogador
//Desativando antiserrilhamento
gpu_set_tex_filter( false);