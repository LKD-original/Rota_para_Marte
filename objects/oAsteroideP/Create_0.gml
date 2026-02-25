event_inherited();
estado = "parado";
vel_map = 3;//Velocidade natural do mapa
vel = 1;
h_vel = vel;
dir = 270;
maquina_de_estados = function()
{
	switch( estado)
	{
		case "parado": 
			estado_parado();
		break;
		case "morte":
			estado_morte();
		break;
	}
};
estado_parado = function()
{
	if (bbox_left + velh < global.lados[0] or bbox_right + velh > global.lados[1]) h_vel = -h_vel;
	velh = lengthdir_x( h_vel, dir);
	velv = lengthdir_y( vel, dir) + vel_map;
};