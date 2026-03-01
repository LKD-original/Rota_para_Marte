//Desenhando o botão
draw_sprite_ext( sprite_index, image_index, x, y, image_xscale * fx_sns_xscale,  image_yscale * fx_sns_yscale, image_angle, image_blend, image_alpha);
//Desenhando o texto
var _texto = scribble(texto),//Criando o texto;
	_cor = cores[clamp(image_index, 0, array_length( cores) - 1)];//Cor do texto
if (cor_sel != noone)//Cor do texto quando clicar
{
	if (mouse_clicou) _cor = cor_sel;
};
_texto.align( fa_center, fa_middle);//Alinhando o texto
_texto.starting_format( "fTextoPdr", _cor);//Definindo cor e fonte
if (txt_fx_scale) _texto.transform( fx_sns_xscale, fx_sns_yscale, 0);//Aplicando efeito de Stretch and Squash
_texto.draw( x, y);//Desenhando