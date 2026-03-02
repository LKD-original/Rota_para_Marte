diagonal = true;
movimento = "livre";//livre;grid;
estado = "animacao";//Determina o estado do objeto
colisores = [oColisaoNave];//Com quem o objeto colide
#region Movimento livre

deslizar = true;//Determina se aplica aceleração e desaceleração
acel_pdr = 1;//Aceleração original
acel = acel_pdr;//Valor em porcentagem
desacel_pdr = .5;//Desaceleração original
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
tiro_spr = 0;//Variável de controle para animação
canhoes_duplos = false;//Determina quando há os canhões do powerup
cadencia_dobrada = false;//Determina se a velocidade de disparo está mais rápida
tiro_y_pos =  sprite_get_bbox_top( sNaveParada);
tiro_adm = function()
{
	os_controles()
	tiro_y_pos =  sprite_get_bbox_top( sNaveParada);
	tiro_cadencia--;
	if (c_confirmar and tiro_cadencia <= 0)
	{
		var _tiro = instance_create_layer( x, y - tiro_y_pos, layer, oDisparo);
		_tiro.direction = 90;
		_tiro.image_angle = 90;
		_tiro.speed = 16;
		#region TIRO EXTRA
		if (canhoes_duplos)
		{
			for (var _j = 0; _j < 2; _j++)
			{
				var _ang = _j ? 15 : -15,
					_tiro_extra = instance_create_layer( x - sign(_ang) * 12, y - tiro_y_pos + 16, "Disparos", oDisparo);
				_tiro_extra.direction = 90 + _ang;
				_tiro_extra.image_angle = 90 + _ang;
				_tiro_extra.speed = 16;
			};
		};
		#endregion
		tiro_cadencia = tiro_cadencia_max;//Resetando o timer
		tiro_spr = y;
	};
};
#endregion
#region Sistema de dano
inv_temp_max = FPS;
inv_temp = 0;
dano = function()//Dando dano na nave
{
	if (estado != "morte")
	{
		if (inv_temp <= 0)
		{
			fx_screenshake( 8);
			if (instance_exists( oNaveBlindagem)) //Sendo protegido pela blindagem
			{
				instance_destroy( oNaveBlindagem);
			}
			else
			{
				global.nave_vida--;
			};
			inv_temp = inv_temp_max;
			if (global.nave_vida <= 0)
			{
				fx_screenshake( 32);
				estado = "morte";
				inv_temp = 0;
			};
		};
	};
};
vida_adm = function()
{
	if (inv_temp > 0) inv_temp--;
};
#endregion
#region Sistema de sprites
enum ID_SPRITE//Facilitar o acesso
{
	nave_para,
	nave_move,
	canhao
};
sprites_totais = [ sNaveParada, sNaveMovendo, sNaveCanhao];//Todos os sprites
sprites_frame = array_create( array_length( sprites_totais), 0);//Frame dos sprites
///@method sprite_anima( sprite para animar[use o ID], o que fazer com o sprite no fim, velocidade da animação);
sprite_anima = function( _sprite, _fim = 0, _vel = sprite_get_speed( sprites_totais[_sprite]) / FPS)//Anima os sprites
{
	sprites_frame[_sprite] += _vel;
	if (sprites_frame[_sprite] >= sprite_get_number( sprites_totais[_sprite])) 
	{
		_fim = clamp( _fim, 0, 1);
		switch( _fim)
		{
			case 0: sprites_frame[_sprite] = 0; break;
			case 1: sprites_frame[_sprite] = sprite_get_number( sprites_totais[_sprite]) - 1; break;
		};
	};
};
sprite_nave = ID_SPRITE.nave_para;//Define o sprite atual da nave
ang_nave = 0;//Efeito de giro da nava
ang_nave_morte = choose( -1, 1) * (random(1) + 2);//Lado que a nave vai girar na morte;
sprite_alpha = 1;//Alfa do sprite
sprite_adm = function()//Método para a criação de sprites independentes
{
	#region Definindo o sprite da nave
	//Animação do sprite
	sprite_nave = ID_SPRITE.nave_para; 
	if ((c_cima or c_baixo or c_esquerda or c_direita) and estado != "morte") sprite_nave = ID_SPRITE.nave_move; 
	sprite_anima( sprite_nave);
	//Ângulo do sprite
	if (estado != "morte")
	{
		var _ang_alvo = (c_esquerda - c_direita) * 10,
			_ang_dif = angle_difference( _ang_alvo, ang_nave);//Menor caminho para o ângulo alvo
			ang_nave += _ang_dif * .25;
			if (abs( ang_nave) < .1) ang_nave = 0;
	}
	else
	{
		ang_nave += ang_nave_morte;
	};
	#endregion
	#region Sprite do canhão
	if (tiro_spr or sprites_frame[ID_SPRITE.canhao] >= 1)
	{
		if (estado == "morte") sprite_anima( ID_SPRITE.canhao , 1);
		else sprite_anima( ID_SPRITE.canhao , 0,  (FPS - tiro_cadencia_max) / FPS);
		if (sprites_frame[ID_SPRITE.canhao] >= 1) tiro_spr = false;
	};
	
	#endregion
	#region Alfa do sprite
		if (estado != "morte") 
		{
			sprite_alpha = 1;
		}
		else 
		{
			sprite_alpha -= .005;//Morrendo
			sprite_alpha = clamp( sprite_alpha, 0, 1);
		};
		if (inv_temp > 0) sprite_alpha = abs(sin(current_time/100)) + .2; //Dano
	#endregion
	if (estado == "morte")//Efeito de queda
	{
		//Simulando uma queda
		image_xscale -= .003;
		image_yscale -= .003;
		image_xscale = clamp( image_xscale, 0, 1);
		image_yscale = clamp( image_yscale, 0, 1);
		depth = layer_get_depth( "Inimigos") + 50;
	};

};
#endregion
#region Chegada
chegada_temp = FPS;
#endregion
maquina_de_estados = function()
{
	switch( estado)
	{
		case "animacao":
			velh = 0;
			velv = lerp( velv, -vel, .1);
			chegada_temp--;
			colisores = [];
			inv_temp = inv_temp_max;
			if (chegada_temp <= 0) 
			{
				colisores = [oColisaoNave];
				estado = "normal";
			};
		break;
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
			velh = lerp( velh, 0, .1);
			//Parando
			velv = lerp(velv, 3, .3);
			//Desativando as colisões
			colisores = [];
		break;
	};
};
//Posicionando o jogador no grid
x = floor(x / grid) * grid;
y = floor(y / grid) * grid;
//Ativando os powerups
for (var _i = 0; _i < 4; _i++)
{
	var _poder = global.tripulacao[_i][TRIP.poder];
	//Armas
	if (_poder == PODERES.atk_rotativo)
	{
		instance_create_layer( x, y, "Powerups", oCanhaoRotativo);
	};
	if (_poder == PODERES.atk_duplo)
	{
		canhoes_duplos = true;
	};
	if (_poder == PODERES.atk_teleguiado)
	{
		instance_create_layer( x, y, "Disparos", oCanhaoTeleguiado);
	};
	//Reparação
	if (_poder == PODERES.rpr_mecanico)
	{
		global.nave_vida += 2;
		instance_create_layer( x, y, "Powerups", oNaveReparo);
	};
	if (_poder == PODERES.rpr_pitstop)
	{
		instance_create_layer( x, y, "Powerups", oNavePitstop);
	};
	if (_poder == PODERES.rpr_drenador)
	{
		instance_create_layer( x, y, "Disparos", oNaveSucata);
	};
	//Defesas
	if (_poder == PODERES.def_extra)
	{
		instance_create_layer( x, y, "Powerups", oNaveBlindagem);
	};
	if (_poder == PODERES.def_espinho)
	{
		instance_create_layer( x, y, "Disparos", oNaveEspinho);
	};
	if (_poder == PODERES.def_rotativo)
	{
		instance_create_layer( x, y, "Disparos", oNaveEscudoRotativo);
	};
	//Engenharia
	if (_poder == PODERES.eng_cadencia)
	{
		cadencia_dobrada = true;
		tiro_cadencia_max = (FPS / 2.5) / ((cadencia_dobrada / 4) + 1);
	};
	if (_poder == PODERES.eng_motor)
	{
		vel *= 1.5;
		chegada_temp /= 1.5;
		instance_create_layer( x, y, "Disparos", oNaveMotor);
	};
	if (_poder == PODERES.eng_eva)
	{
		inv_temp_max *= 3;
	};
};