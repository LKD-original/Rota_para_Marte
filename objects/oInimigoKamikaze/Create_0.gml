event_inherited();
dir = 270;
vel = 4;
vel_map = 2;
vida = 2;
ataquei = false;//Determinando se já ataquei
escudo_alpha = 1;
mover = function()
{
	
	if (y > 0)
	{
		var _dir_diff = angle_difference( point_direction( x, y, oNaveFase.x, oNaveFase.y), dir);
		dir +=  sign(_dir_diff);
		//dir = point_direction( x, y, oNaveFase.x, oNaveFase.y);
		image_angle = dir;
		velh = lengthdir_x( vel, dir);
	};
	if (bbox_left + velh < global.lados[0] or bbox_right + velh > global.lados[1]) velh = 0;
	velv = vel + vel_map;
	if (y - sprite_height > room_height) instance_destroy();
};