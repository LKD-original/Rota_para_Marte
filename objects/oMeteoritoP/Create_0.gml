event_inherited();
estado = "parado";
vel_map = 3;//Velocidade natural do mapa
vel = 2;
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
	velh = lengthdir_x( vel, dir);
	velv = lengthdir_y( vel, dir) + vel_map;
};