event_inherited();
vel = 4;
vida = 5;
dir_h = choose( 1, -1);
dir_temp = irandom( FPS * 2);
mover = function()
{
	//Velocidade horizontal
	if (y > room_height - sprite_height / 4) 
	{
		velv = -vel;
	}
	else
	{
		velv = 0;
		//Velocidade vertical
		dir_temp--;
		if (dir_temp <= 0) 
		{
			dir_h = -dir_h;
			dir_temp = irandom( FPS * 2);
		};
		velh = lerp(velh, vel * dir_h, .2);
		if (bbox_left + velh < global.lados[0] or bbox_right + velh > global.lados[1]) velh = 0;
	};
};
//Criando meu canhão
instance_create_layer( x, bbox_top, layer, oIniPersCanhao);