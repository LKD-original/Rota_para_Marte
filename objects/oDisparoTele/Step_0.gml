//Verificando se estou na room
if !((x > global.lados[0] and x < global.lados[1]) and
	(y > 0 and y < room_height)) exit;
if (alvo == noone)//Procurando alvo
{
	var _col = collision_circle( x, y, 256, oInimigoPai, false, true);
	if (_col and _col.tem_colisao)
	{
		alvo = _col
	};
}
else//Perseguindo o alvo
{
	if (instance_exists(alvo))
	{
		var _dir = point_direction( x, y, alvo.x, alvo.y),
			_dir_diff = angle_difference( _dir, direction);
		direction += _dir_diff * .05;
		destruicao();
	}
	else
	{
		alvo = noone;
	};
};
//Efeito besta
image_alpha = 1;
if (alvo == noone)
{
	image_alpha = .5 + abs(sin(current_time/100) / 2);
};