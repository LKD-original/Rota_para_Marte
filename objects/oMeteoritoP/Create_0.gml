event_inherited();
estado = "parado";
vel = 5;
dir = 270;

maquina_de_estados = function()
{
	switch( estado)
	{
		case "parado": 
			velh = lengthdir_x( vel, dir);
			velv = lengthdir_y( vel, dir);
		break;
		case "morte":
			image_alpha -= .1;
			if (image_alpha <= .1) instance_destroy();
		break;
	}
};