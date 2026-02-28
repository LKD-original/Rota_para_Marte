event_inherited();
dir = 270;
image_angle = dir;
vel = 10;
tem_colisao = false;
dano = function()
{
	
};
maquina_de_estados = function() 
{
	image_angle = dir;
	velh = lengthdir_x( vel, dir);
	velv = lengthdir_y( vel, dir);
};