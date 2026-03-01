y = lerp( y, ystart + sin( current_time/100) * 8, .2);
image_alpha = lerp(image_alpha, 0, .005);
if (image_alpha <= .1) instance_destroy();