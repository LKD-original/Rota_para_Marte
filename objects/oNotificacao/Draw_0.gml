if (delay_inicial > 0) exit;
var _txt = scribble( txt),
	_alpha_alvo = (temp/temp_max) > temp_max/4 ? 1 : (temp/temp_max);
alpha = lerp( alpha, _alpha_alvo, .25);
_txt.starting_format( "fTextoTeste", c_yellow);
_txt.align( fa_center, fa_middle);
_txt.blend( c_yellow, alpha);
_txt.draw( x, y);