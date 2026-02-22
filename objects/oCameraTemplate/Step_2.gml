if (instance_exists( alvo))//Não roda se não houver alvo
{
	#region Movendo
	#region X
	//Determinando o alvo X e Y
	var _x = alvo.x + alvo_x;
	if (!pode_acel)//Se a câmera tem aceleração (Recomendável se o alvo não tiver)
	{
		x = _x;
	}
	else//Se a câmera não tem aceleração
	{
		//Determinando se deve seguir ou não
		if (dist_x <= abs(alvo.x - x))
		{
			seguir_x = true;
		}
		else if (x_ant == x)
		{
			seguir_x = false;
		};
		//Aplicando a mudança de movimento
		if (seguir_x)
		{
			//Atualizando a posição anterior
			x_ant = x;
			x = lerp( x, _x, acel);
			//Indo para  a exata posição se a diferença for mínima
			if (abs( _x - x) < .1) x = _x;
		};
	};
	#endregion
	#region Y
	//Determinando o alvo Y
	var _y = alvo.y + alvo_y;
	if (!pode_acel)//Se a câmera tem aceleração (Recomendável se o alvo não tiver)
	{
		y = _y;
	}
	else//Se a câmera não tem aceleraçã
	{
		//Determinando se deve seguir ou não
		if (dist_y <= abs(alvo.y - y))
		{
			seguir_y = true;
		}
		else if (y_ant == y)
		{
			seguir_y = false;
		};
		//Aplicando a mudança de movimento
		if (seguir_y)
		{
			//Atualizando a posição anterior
			y_ant = y;

				y = lerp( y, _y, acel);
				//Indo para  a exata posição se a diferença for mínima
				if (abs( _y - y) < .1) y = _y;
		};
	};
	#endregion
	#endregion
};
#region Centralizando
//Deixando a câmera centralizada
var _cam = view_camera[0],//Câmera a ser usada
	_w = camera_get_view_width( _cam),//Largura da câmera
	_h = camera_get_view_height( _cam);//Altura da câmera
//Voltando metade da câmera para centralizá-la
camera_set_view_pos( _cam, x - _w / 2, y - _h / 2);
#endregion