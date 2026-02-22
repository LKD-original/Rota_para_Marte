#region Controle do jogo
//Criando os controles
os_controles();
colisao_simples_cria( 0)//Nesse objeto, o VEL NÃO É UTILIZADO
//Movimento horizontal
max_velh = 6;//Limitando velocidade horizontal
pode_acel = true;//Definindo se haverá aceleração
acel_pdr = .2;//Aceleração original
acel = acel_pdr;//Valor em porcentagem
desacel_pdr = .2;//Desaceleração original
desacel = desacel_pdr;//Valor em porcentagem
h_dir = 1;//Direção horizontal
movimento_h = function()//Aplicando a movimentação
{
	var _vel = (c_direita - c_esquerda) * max_velh;//Definindo a velocidade
	//Aplicando a velocidade dependendo se houver ou não aceleração
	if (pode_acel)
	{
		if (_vel != 0) //Acelerando
		{
			velh = lerp(velh, _vel, acel);
		}
		else //Desacelerando
		{
			velh = lerp(velh, _vel, desacel);
		};
	}
	else
	{
		velh = _vel;
	};
	//Mudando a direção horizontal
	if (velh != 0) h_dir = sign( velh);
};
//Movimento vertical
max_velv = 64;//Limitando a velocidade
gravidade = .7;//Aceleração da queda
pulo_max = -15 ;//Força máxima do pulo
pulo = pulo_max;
pulo_qtd_max = 1;//Quatidade de pulos máximo
pulo_qtd = pulo_qtd_max;
pulei = false;//Evita que o estado de pulo se repita
pouso_dest = [ESTADO.parado, ESTADO.andando, ESTADO.pulando];//Destino após cair no chão
coyote_max = FPS / 8;//Pulo de coyote
coyote_temp = 0;
buff_max = FPS / 8;//Pulo antes de cair
buff_temp = 0;
pulo_adm = function()//Reseta os pulos se tocar no chão
{
	if (place_meeting( x, y + 1, colisores)) pulo_qtd = pulo_qtd_max;
};
//Colisão
colisores = [oColisao];
//Máquina de estados
enum ESTADO
{
	parado,
	andando,
	pulando,
	caindo,
	pousou
};
estado = ESTADO.parado;
maquina_de_estados = function()
{
	os_controles();//Ativando os controles
	pulo_adm();//Resetando os pulos
	switch (estado)
	{
		case ESTADO.parado:
			//Parando horizontalmente
			if (pode_acel)//Se desacelera
			{
				velh = lerp( velh, 0, desacel);
				//Zerando se o valor for muito pequeno
				if (abs(velh) < .1) velh = 0;
			}
			else//Se para na hora
			{
				velh = 0;
			};
			//Mudando de estado
			muda_estados( [ESTADO.andando, ESTADO.caindo, ESTADO.pulando]);
		break;
		case ESTADO.andando:
			//Andando horizontalmente
			movimento_h();
			//Mudando de destado
			muda_estados( [ESTADO.parado, ESTADO.caindo, ESTADO.pulando]);
		break;
		case ESTADO.pulando:
			//Aumentando a aceleração para facilitar a movimentação no ar
			acel = acel_pdr * 2;
			//Movimentação horizontal
			movimento_h();
			//Pulando por apenas 1 frame
			if (!pulei)
			{
				velv = pulo;
				//Diminuido o número de pulos possíveis
				pulo_qtd--;
				//Avisando que já pulei
				pulei = true;
			}
			else//Aplicando gravidade
			{
				velv += gravidade;
			};
			//Impedindo o pulo coyote (por que já pulei)
			coyote_temp = coyote_max;
			//Resetando a força do pulo
			pulo = pulo_max;
			//Mudando de estado
			muda_estados( [ESTADO.caindo]);
			//Batendo a cabeça na parede
			if (place_meeting( x, y - 1, colisores))
			{
				muda_estados( [ESTADO.caindo])
			};
		break;
		case ESTADO.caindo:
			//Aumentando a aceleração para facilitar a movimentação no ar
			acel = acel_pdr * 2;
			//Movimentação horizontal
			movimento_h();
			//Movimentação vertical
			if (c_confirmar_solto)//Pulo controlado
			{
				if (velv < 0) velv /= 2;
			};
			velv += gravidade;//Aplicando a gravidade
			buff_temp--;//Diminuindo o tempo do buff do pulo
			pouso_dest = [ESTADO.parado, ESTADO.andando, ESTADO.pulando];//Destino padrão do estado de pouso
			if (c_confirmar_press)//Aplicando o tempo de buff do pulo
			{
				buff_temp = buff_max;
			};
			if (buff_temp > 0) pouso_dest = [ESTADO.pulando];//Se o buff estiver ativo, o destino é pular
			//Pulo coyote
			coyote_temp++;//Aumentando o tempo
			if (coyote_temp < coyote_max)//Enquanto o tempo for menor que o máximo, eu posso pular
			{
				if (c_confirmar_press) muda_estados( [ESTADO.pulando]);
			}
			else//Posso apenas usar pulos extras (Se não quiser isso, apague a linha de código)
			{
				//Controlando a quantidade do pulo
				if (pulo_qtd >= pulo_qtd_max) pulo_qtd--;
			};
			//Pulo duplo
			pulei = false;
			muda_estados( [ESTADO.pulando])
			//Limitando a velocidade
			velv = clamp(velv, -max_velv, max_velv);
			//Mudando de estado
			muda_estados( [ESTADO.pousou]);
		break;
		case ESTADO.pousou:
			
			//Pulando caso o buff do pulo estiver ativo
			if (buff_temp >= 0) 
			{
				c_confirmar_press = true;
				pulo_qtd = pulo_qtd_max;
			};
			muda_estados( pouso_dest);//Mudando para o estado destino
			pouso_dest = [ESTADO.parado, ESTADO.andando, ESTADO.pulando];//Consertando meu destino
			//Resetando variáveis horizontal
			acel = acel_pdr;
			//Resetando variáveis vertical
			buff_temp = 0;
			coyote_temp = 0;
		break;
	};
};
///@method muda_estados(array dos estados possiveis)
muda_estados = function (_estados)//Responsável por determinar as condições para mudar de estado
{
	//Verificando se a variável é um valor ou uma array
	if (is_array(_estados))
	{
		var	_estado_ativo = -1,
			_estado_meta = -1;
		for (var _i = 0; _i < array_length( _estados); _i++)
		{
			switch(_estados[_i])//Condições para mudar de estado
			{
				case ESTADO.parado:
					if !(c_direita xor c_esquerda) _estado_ativo = ESTADO.parado;
				break;
				case ESTADO.andando:
					if (c_direita xor c_esquerda) _estado_ativo = ESTADO.andando;
				break;
				case ESTADO.pulando:
					if (c_confirmar_press and pulo_qtd > 0) _estado_ativo = ESTADO.pulando;
				break;
				case ESTADO.caindo:
					if (!place_meeting( x, y + 1, colisores))
					{
						_estado_ativo = ESTADO.caindo;
					};
				break;
				case ESTADO.pousou:
					if (place_meeting( x, y + 1, colisores))
					{
						estado = ESTADO.pousou;
					};
				break;
			};
			if (_estado_ativo != -1)//Mudando de estado (priorizando a ordem colocada)
			{
				_estado_meta = _estado_ativo > _estado_meta ? _estado_ativo : _estado_meta;
			};
		};
		
		if (_estado_meta != -1) estado = _estado_meta;
	}
	else
	{
		show_message( "Precisa ser uma array");
		game_end();
	};
};
#endregion