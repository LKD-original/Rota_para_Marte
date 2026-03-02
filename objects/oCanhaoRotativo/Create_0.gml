image_speed = 0;
alcance = room_height;//Alcance do disparo
image_angle = 90;//Fazendo ele olhar para cima
giro_dir = .75 * choose( 1, -1);//Direção que vai girar
tiro_cadencia_max = FPS;
tiro_cadencia = tiro_cadencia_max;
if (oNaveFase.cadencia_dobrada) tiro_cadencia_max = (FPS) / ((1 / 4) + 1);
giro_pausa_max = FPS / 5;//Para de girar após atirar
giro_pausa = 0;
atirou = false;
detectando = function()
{
	var _col = collision_line( x, y, x + lengthdir_x( alcance, image_angle), y + lengthdir_y( alcance, image_angle), oInimigoPai, false, true);
	os_controles();
	if (tiro_cadencia <= 0 and _col and _col.tem_colisao and c_confirmar)
	{
		var _dist = 25,//Distância até a boca do cano
			_tiro = instance_create_layer( x + lengthdir_x(_dist, image_angle), y + lengthdir_y(_dist, image_angle), "Disparos", oDisparo);
		_tiro.direction = image_angle;
		_tiro.image_angle = image_angle;
		_tiro.speed = 16;
		tiro_cadencia = tiro_cadencia_max;
		//Giro
		giro_dir = -giro_dir;
		giro_pausa = giro_pausa_max;
		atirou = true;
	};
	tiro_cadencia--;
	if (giro_pausa <= 0)
	{
		image_angle += giro_dir;
	};
	giro_pausa--;
};
tiro_spr = function()
{
	if (atirou or image_index >= 1)
	{
		image_speed = 1;
		if (image_index >= 1) atirou = false
	}
	else
	{
		image_speed = 0;
	};
};