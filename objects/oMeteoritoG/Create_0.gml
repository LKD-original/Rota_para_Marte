event_inherited();
estado = "parado";
vel = 5;

maquina_de_estados = function()
{
	switch( estado)
	{
		case "parado": velv = vel; break;
		case "morte":
			image_alpha -= .1;
			if (image_alpha <= .1) instance_destroy();
		break;
	}
};