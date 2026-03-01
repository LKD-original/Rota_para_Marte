//Seguindo o jogador
x = oNaveFase.x;
y = oNaveFase.y;
image_xscale = oNaveFase.image_xscale;
image_yscale = oNaveFase.image_yscale;
image_alpha = lerp( image_alpha, 0, .05);
if (image_alpha <= 0)
{
	instance_destroy();
};
depth = oNaveFase.depth - 50;