if (instance_exists( oNaveIniPerseguidora))
{
	atira(sNaveIniPersArma);
	x = oNaveIniPerseguidora.x;
	y = oNaveIniPerseguidora.bbox_top + sprite_height / 2;
	image_angle = point_direction( x, y, oNaveFase.x, oNaveFase.y);
}
else
{
	instance_destroy();
};