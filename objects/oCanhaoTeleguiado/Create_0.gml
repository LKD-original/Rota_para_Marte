event_inherited();
tiro_cadencia_max = FPS * 1.5;
tiro_cadencia = 0;
if (oNaveFase.cadencia_dobrada) tiro_cadencia_max = (FPS * 1.5) / ((1 / 4) + 1);
detectando = function()
{
	os_controles();
	if (tiro_cadencia <= 0 and c_confirmar)
	{
		var _dist = 25,//Distância até a boca do cano
			_tiro = instance_create_layer( x + lengthdir_x(_dist, image_angle), y + lengthdir_y(_dist, image_angle), "Disparos", oDisparoTele);
			_tiro.direction = image_angle;
			_tiro.image_angle = image_angle;
			tiro_cadencia = tiro_cadencia_max;
			atirou = true;
	};
	tiro_cadencia--;
};