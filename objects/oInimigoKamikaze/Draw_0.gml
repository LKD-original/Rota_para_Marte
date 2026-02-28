event_inherited();
if (vida <= 1) escudo_alpha = lerp( escudo_alpha, 0, .1);
draw_sprite_ext( sIniKamikazeEscudo, image_index, x, y, 1, 1, dir, c_white, escudo_alpha);