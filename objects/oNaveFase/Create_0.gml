diagonal = true;
movimento = "livre";//livre;grid;
estado = "normal";//Determina o estado do objeto
colisores = [oColisaoFase];//Com quem o objeto colide
#region Movimento livre

deslizar = false;//Determina se aplica aceleração e desaceleração
acel_pdr = .5;//Aceleração original
acel = acel_pdr;//Valor em porcentagem
desacel_pdr = .25;//Desaceleração original
desacel = desacel_pdr;//Valor em porcentagem

#endregion
#region Movimento por grid
grid = 64;//Tamanho da grid
//Sentido armazenado
h_grid = 0;
v_grid = 0;
//Última posição
x_grid = (x div grid) * grid;
y_grid = (y div grid) * grid;
#endregion
colisao_simples_cria( 8);//Criando as variáveis de movimento
os_controles();//Criando os controles
#region Sistema de disparo
tiro_cadencia_max = FPS / 2.5;//Quantidade de disparos
tiro_cadencia = 0;
tiro_adm = function()
{
	os_controles()
	if (c_confirmar and tiro_cadencia <= 0)
	{
		var _tiro = instance_create_layer( x, y, layer, oDisparo);
		_tiro.direction = 90;
		_tiro.image_angle = 90;
		_tiro.speed = 16;
		tiro_cadencia = tiro_cadencia_max;//Resetando o timer
	};
	tiro_cadencia--;
};
#endregion
#region Sistema de dano
vida_max = 3;//Máximo de vida
vida = vida_max;
inv_temp_max = FPS;
inv_temp = 0;
dano = function()//Dando dano na nave
{
	if (inv_temp <= 0)
	{
		vida--;
		inv_temp = inv_temp_max;
		if (vida <= 0)
		{
			estado = "morte";
			inv_temp = 0;
		};
	};
};
vida_adm = function()
{
	if (inv_temp > 0) inv_temp--;
};
#endregion
maquina_de_estados = function()
{
	switch( estado)
	{
		case "normal":
			#region Movimento Topdown
				#region Controles
			os_controles();
			var _h = c_direita - c_esquerda,
				_v = c_baixo - c_cima,
				_dir = point_direction( 0, 0, _h, _v);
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
			#endregion
			tiro_adm();
			vida_adm();
		break;
		case "morte":
			//Parando
			velh = 0;
			velv = 0;
		break;
	};
};
//Posicionando o jogador no grid
x = floor(x / grid) * grid;
y = floor(y / grid) * grid;