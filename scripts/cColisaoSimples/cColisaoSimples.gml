//Cria as variáveis para a colisão simples
///@function colisao_simples_cria( velocidade de movimento)
function colisao_simples_cria( _vel)
{
	vel = _vel
	velh = 0;
	velv = 0;
};
///@function colisao_simples( com quem irá colidir [pode ser array])
function colisao_simples( _colisores)
{
	//OBS PRECISA DAS VARIÁVEIS VELH E VELV
	//Colisão horizontal
	var _col_h = instance_place( x + velh, y, _colisores);
	if ( _col_h)
	{
		if (velh > 0)//Direita
		{
			x = _col_h.bbox_left - (bbox_right - x);
		}
		else//Esquerda
		{
			x = _col_h.bbox_right - (bbox_left - x);
		};
		velh = 0;
	};
	x += velh;
	//Colisão vertical
	var _col_v = instance_place( x, y + velv, _colisores);
	if ( _col_v)
	{
		if (velv > 0)//Baixo
		{
			y = _col_v.bbox_top - (bbox_bottom - y);
		}
		else//Cima
		{
			y = _col_v.bbox_bottom - (bbox_top - y);
		};
		velv = 0;
	};
	y += velv;
};