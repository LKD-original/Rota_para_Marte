
var _can_x = x - lengthdir_x( tiro_y_pos * image_xscale, ang_nave - 90),
	_can_y = y - lengthdir_y( tiro_y_pos * image_yscale, ang_nave - 90),
	_can_ang = estado != "morte" ? 0 : ang_nave,
	_ant_ser = ang_nave != 0;
//Ativando antiserrilhamento
gpu_set_tex_filter( _ant_ser);
draw_sprite_ext( sprites_totais[ID_SPRITE.canhao], sprites_frame[ID_SPRITE.canhao], _can_x, _can_y, image_xscale, image_yscale, _can_ang, c_white, sprite_alpha);
draw_sprite_ext( sprites_totais[sprite_nave], sprites_frame[sprite_nave], x, y, image_xscale, image_yscale, ang_nave, c_white, sprite_alpha);//Nave do jogador
//Desativando antiserrilhamento
gpu_set_tex_filter( false);