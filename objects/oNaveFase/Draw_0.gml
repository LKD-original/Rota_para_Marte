//draw_set_colour( c_black);
//for (var _i = 0; _i < room_width div grid; _i++)
//{
//	for (var _j = 0; _j < room_height div grid; _j++)
//	{
//		if (x_grid == grid * _i) draw_set_colour(c_lime);
//		draw_rectangle( grid * _i, grid * _j,  grid * (_i + 1), grid * (_j + 1), true)
//		draw_set_colour( c_black)
//	};
//};
//draw_set_colour( -1);
draw_self();
if (inv_temp > 0) draw_text( x, y, "invencivel");
//draw_set_alpha( .5);
////X
//var _dir = (c_direita - c_esquerda),
//	_vel = _dir > 0 ?  ceil(x / grid) : floor(x / grid);
//draw_sprite( sprite_index, 0, ( _vel * grid) + ( _dir * grid) ,y);
//var _x = ( _vel * grid) + ( _dir * grid);
////Y
//_dir = (c_baixo - c_cima);
//_vel = _dir > 0 ?  ceil(y / grid) : floor(y / grid);
//draw_sprite( sprite_index, 0, x ,( _vel * grid) + ( _dir * grid));
//var _y = ( _vel * grid) + ( _dir * grid);
////Diagonal
//draw_sprite( sprite_index, 0, _x, _y);
////X
//	_vel = h_grid > 0 ?  ceil(x / grid) : floor(x / grid);
//draw_line( x, y, ( _vel * grid), y);
////Y
//	_vel = v_grid > 0 ?  ceil(y / grid) : floor(y / grid);
//draw_line( x, y, x, ( _vel * grid));
////var _x = (round(x / grid) * grid) + ((c_direita - c_esquerda) * grid);
////draw_line( _x , y, _x + grid, y);
//draw_set_alpha(1);