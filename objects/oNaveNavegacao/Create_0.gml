diagonal = true;
movimento = "grid";//livre;grid;
estado = "normal";//Determina o estado do objeto
colisores = [oColisao];//Com quem o objeto colide
#region Movimento livre

deslizar = false;//Determina se aplica aceleração e desaceleração
acel_pdr = .5;//Aceleração original
acel = acel_pdr;//Valor em porcentagem
desacel_pdr = .5;//Desaceleração original
desacel = desacel_pdr;//Valor em porcentagem

#endregion
#region Movimento por grid
grid = 32;//Tamanho da grid
//Sentido armazenado
h_grid = 0;
v_grid = 0;
//Última posição
x_grid = (x div grid) * grid;
y_grid = (y div grid) * grid;
#endregion
colisao_simples_cria(2);//Criando as variáveis de movimento
os_controles();//Criando os controles
alvo = oEvento;//Quem a nave vai perseguir
nave_ang = 0;//Direção atual da nave
maquina_de_estados = function()
{
	switch( estado)
	{
		case "normal":
			#region Controles
			os_controles();
			//Criando variáveis de controle
			var	_h = 0,
				_v = 0,
				_dir = point_direction( 0, 0, _h, _v);
			//Procurando objeto evento
			if (instance_exists( alvo))
			{
				var _alvo = instance_nearest( x, y, alvo),//Pegando o evento mais próximo
					_dist_x = _alvo.x - x,//Definindo o lado que tenho que ir
					_dist_y = _alvo.y - y;//Definindo o lado que tenho que ir
				//Zerando o lado caso a distância seja menor que um grid
				if (abs(_dist_x) < grid) _dist_x = 0;
				if (abs(_dist_y) < grid) _dist_y = 0;
				_h = sign(_dist_x);
				_v = sign(_dist_y);
				_dir = point_direction( 0, 0, _h, _v);
				//Parando a nave ao colidir com um evento
				if (place_meeting( x, y, alvo)) 
				{
					_h = 0;
					_v = 0;
				};
			};
			#endregion
			switch( movimento)
			{
				case "livre":		
					if (!deslizar)
					{
						velh = lengthdir_x( vel, _dir);
						velv = lengthdir_y( vel, _dir);
						//Controles largados
						if (_h == 0 and _v == 0)
						{
							velh = 0;
							velv = 0;
						};
					}
					else
					{
						//Controles largados
						if (_h == 0 and _v == 0)
						{
							velh = lerp(velh, 0, desacel);
							velv = lerp(velv, 0, desacel);
						}
						else
						{
							velh = lerp(velh, lengthdir_x( vel, _dir), acel);
							velv = lerp(velv, lengthdir_y( vel, _dir), acel);
							//Zerando se a velocidade for muito baixa
							if (abs(velh) < .1) velh = 0;
							if (abs(velv) < .1) velv = 0;
						};
					};
					
					
				break;
				case "grid":
					
					//Determinando a posição X e Y no grid para a colisão
					var _pos_x = _h > 0 ?  ceil(x / grid) : floor(x / grid),
						_pos_y = _v > 0 ?  ceil(y / grid) : floor(y / grid),
					//Olhando para a posição seguinte
						_col_x = (_pos_x * grid) + (_h * grid),
						_col_y = (_pos_y * grid) + (_v * grid);
					//Colisão horizontal
					if (place_meeting( _col_x, y, colisores)) _h = 0;
					//Colisão vertical
					if (place_meeting( x, _col_y, colisores)) _v = 0;
					//Colisão diagonal
					if (diagonal)
					{
						if (place_meeting( _col_x, _col_y, colisores)) 
						{
							
							_h = 0;
							_v = 0;
						};
					};
					//Movimentação
					//X
					if ((x == floor(x / grid) * grid))//No grid
					{
						//Movimentação
						velh = lengthdir_x( vel, _dir);
						//Controles largados
						if (_h == 0)
						{
							velh = 0;
						};
						//Armazenando as últimas ordens
						h_grid = _h;
					}
					else//Fora do grid
					{
						//Controles largados
						if (_h != h_grid)
						{
							var _pos = h_grid > 0 ?  ceil(x / grid) : floor(x / grid),//Posição para parar
								_dist_h = point_distance( x, y, (_pos * grid), y);//Distância até o alvo
							velh = h_grid * clamp( _dist_h, 0, vel);//Aplicando a velocidade
						};
					};
					//Y
					if ((y == floor(y / grid) * grid))//No grid
					{
						//Movimentação
						velv = lengthdir_y( vel, _dir);
						//Controles largados
						if (_v == 0)
						{
							velv = 0;
						};
						//Armazenando as últimas ordens
						v_grid = _v;
					}
					else//Fora do grid
					{
						//Controles largados
						if (_v != v_grid)
						{
							var _pos = v_grid > 0 ?  ceil(y / grid) : floor(y / grid),//Posição para parar
								_dist_v = point_distance( x, y, x, (_pos * grid));//Distância até o alvo
							velv = v_grid * clamp( _dist_v, 0, vel);//Aplicando a velocidade
						};
					};
					
				break;
			};
			if (!diagonal)//Parando o movimento se não houver diagonal
			{
				if (velh != 0 and velv != 0)
				{
					velh = 0;
					velv = 0;
				};
			};
			#region Sprite
			var	_ang_alvo = point_direction( 0, 0, velh, velv),
				_ang_dif = angle_difference( _ang_alvo, nave_ang);
			if (velh == 0 and velv == 0) _ang_dif = 0;
			nave_ang += _ang_dif * .2;
			#endregion
		break;
	};
};
//Posicionando o jogador na última posição
//x = global.pos[0];
//y = global.pos[1];
//Posicionando o jogador no grid
x = floor(x / grid) * grid;
y = floor(y / grid) * grid;