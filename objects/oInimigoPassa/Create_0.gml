event_inherited();
vel = 2;
vel_map = 4;
estado = "mover";
maquina_de_estados = function()
{
	switch(estado)
	{
		case "mover":
			mover();
		break;
		case "morte":
			morte();
		break;
	};
};
mover = function()
{
	velv = vel + vel_map;
	if (y - sprite_height > room_height) instance_destroy();
};
morte = function()
{
	image_alpha -= .05;
	if (image_alpha <= .1) instance_destroy();
	tem_colisao = false;
};