//Me destruindo se o jogador já passou por mim
for (var _i = 0; _i < array_length( global.passado[global.nivel]); _i++)
{
	if (global.passado[global.nivel][_i] == id)
	{
		instance_destroy();
		exit;
	};
};
#region Caixa de texto
tem_texto = false;//Determina se é para ativar ou não o sistema de texto
#region Pegando informações da GUI (SE ALTERAR NA GUI, LEMBRE DE ALTERAR AQUI)
var _w = room_width,//Largura da gui
	_h = room_height,//Altura da guo
	_marg_w = _w / 4,//Margem horizontal da tela
	_marg_h = _h / 14,//Margem vertical da tela
	_marg_b = _h / 4,//Margem vertical do botão
	_x = _marg_w,//Posição x da caixa de texto
	_y = _h / 2 + _marg_h,//Posição y da caixa de texto
	//Posição da opção A
	_a_x = _x,
	_a_y = _y + _marg_b,
	_a_w = _w - _x - _marg_w * 2,
	_a_h = _h - _y - _marg_h - _marg_b,
	//Posição da opção B
	_b_x = _x + _marg_w,
	_b_y = _y + _marg_b,
	_b_w = _w - _x - _marg_w * 2,
	_b_h = _h - _y - _marg_h - _marg_b;
#endregion
//Ordem --> X, Y, W, H
opcao_a = [_a_x, _a_y, _a_x + _a_w, _a_y + _a_h];//Posição do botão
opcao_b = [_b_x, _b_y, _b_x + _b_w, _b_y + _b_h];//Posição do botão
opcao_image = [ 0, 0];//A, B, UNICO
opcao_unica = false;//Define qual o tipo de opção que aparecerá
#region Sistema de diálogo
//0 --- Texto; 1 --- Opção A; 2 --- Opção B
textos = [[0,0]];//[Qual texto][Qual elemento do texto (opção ou texto)]
texto_atual = 0;//Define em qual texto estou
maquina_de_escrever = scribble_typist().in( 1, 2);
#endregion
numa_opcao = 0;//Determina em qual opção está o mouse(0 --- nenhum, 1 --- botão A, 2 --- botão B)
ativacao_max = FPS/8;
ativacao = 0;
ativado = 0;//Determina qual botão foi ativado
tripulacao = [];//Tripulantes afetado com alguma decisão
acao_a = function()//O que o botão A ou ÚNICO fazem
{
};
acao_b = function()//O que o botão B faz
{
};
texto_adm = function()
{
	//Definindo a quantidade de opções disponíveis
	var _index = clamp( texto_atual, 0, array_length( textos) - 1);
	opcao_unica = array_length(textos[_index]) <= 2;
	os_controles();
	//Mouse
	var _mouse_x = mouse_x,
		_mouse_y = mouse_y;
	numa_opcao = false;//Resetando informando que o jogador não está em um botão
	//Checando se o mouse está no botão
	if (opcao_unica)
	{
		opcao_image[0] = 0;//Resetando o image
		if ((_mouse_x >= opcao_a[0] and _mouse_x <= opcao_b[2]) and
			(_mouse_y >= opcao_a[1] and _mouse_y <= opcao_b[3]))
		{
			opcao_image[0] = 1;//Aplicando o image de decisão
			numa_opcao = 1;
		};
		//Mudando o sprite se o botão foi escolhido
		if (ativado) opcao_image[0] = 2;
	}
	else
	{
		//Opção A
		opcao_image[0] = 0;//Resetando o image
		if ((_mouse_x >= opcao_a[0] and _mouse_x <= opcao_a[2]) and
			(_mouse_y >= opcao_a[1] and _mouse_y <= opcao_a[3]))
		{	
			opcao_image[0] = 1;//Aplicando o image de decisão
			numa_opcao = 1;
		};
		//Mudando o sprite se o botão foi escolhido
		if (ativado == 1) opcao_image[0] = 2;
		//Opção B
		opcao_image[1] = 0;//Resetando o image
		if ((_mouse_x >= opcao_b[0] and _mouse_x <= opcao_b[2]) and
			(_mouse_y >= opcao_b[1] and _mouse_y <= opcao_b[3]))
		{
			
			opcao_image[1] = 1;//Aplicando o image de decisão
			numa_opcao = 2;
		};
		//Mudando o sprite se o botão foi escolhido
		if (ativado == 2) opcao_image[1] = 2;
	};
	if (numa_opcao != 0)//Se estou em algum botão
	{
		if (c_confirmar_solto and !ativado)
		{
			ativado = numa_opcao;//Apertei um botão
			ativacao = ativacao_max;
		};
	};
	//Fazendo a ação
	if (ativado)
	{
		if (ativacao <= 0)//Agindo
		{
			switch(numa_opcao)//Ação personalizada
			{
				case 1: acao_a() break;
				case 2: acao_b() break;
			};
			//resetando a ação
			ativado = false;
			ativacao = 0;
			//Me destruindo se já passei de todas as opções
			if (array_length( textos) <= texto_atual) instance_destroy();
		};
		ativacao--;
	};
};
//Cria textos já pronto com o nível de intensidade da briga
trip_qtd = 0;
trip_det = [[],[],[],[]]
conta_tripulante = function()
{
	//Contando os tripulantes
	trip_qtd = 0;
	trip_det = [[], [], [], []];//0 --- Nome; 1 --- Id
	for (var _i = 0; _i < 4; _i++)
	{
		if (global.tripulacao[_i][0] != 0) 
		{
			array_push(trip_det[trip_qtd], global.tripulacao[_i][TRIP.nome], global.tripulacao[_i][TRIP.identidade], global.tripulacao[_i][TRIP.humor]);
			array_shuffle( trip_det);
			trip_qtd++;
		};
	};
	trip_qtd = clamp( trip_qtd, 0, 2);
};
texto_cria_rapido = function()
{
	
	//Definindo os textos
	switch( trip_qtd)
	{
		case 1:
			var _trip_nome = "[c_yellow]" + trip_det[0][0] + "[/]",
				_txt = [ [_trip_nome + " está se setindo só.", "Prosseguir."],
						 ////////////////////////////////////////////////////////////////////
						 [_trip_nome + " sente falta de outras pessoas.", "Prosseguir."],
						 ////////////////////////////////////////////////////////////////////
						 [_trip_nome + " conversa com um brinquedo de astrounauta. " +  _trip_nome + " está se sentindo só.", "Prosseguir"]],
				_txt2 = [_trip_nome + "[c_red] perdeu 1 [/]de moral.", "Ok"],
				_ind = irandom(array_length( _txt) - 1);
		textos = [ _txt[_ind], _txt2];
		tripulacao = _trip_det[0][1]
		acao_a = function()
		{
			//Identificando o tripulante
			if (texto_atual <= 0) 
			{
				for ( var _i = 0; _i < 4; _i++)
				{
					if (global.tripulacao[_i][TRIP.identidade] == tripulacao)
					{
						global.tripulacao[_i][TRIP.humor]--;
						break;
					};
				};
			};
			texto_atual++;
		};
		break;
		case 2:
			var _pers_1 = "[c_yellow]" + _trip_det[0][0] + "[/]",
				_pers_2 = "[c_yellow]" + _trip_det[1][0] + "[/]",
				_briga = "[wave][c_orange]Desentendimento: [/]",
				_txt = [ [ _briga +  _pers_1 + " disse que o correto é biscoito, mas " + _pers_2 + " disse que o certo é bolacha.", "Bolacha!", "Biscoito!"],
						 //////////////////////////////////////////////////////////////////////////////////////
						 [ _briga + _pers_1 + " disse que o lado certo do papel higiénico é para fora, mas " + _pers_2 + " está dizendo que isso o certo é pra dentro.", "Pra dentro!", "Pra fora!"],
						 //////////////////////////////////////////////////////////////////////////////////////
						 [ _briga + _pers_1 + " está reclamando com " + _pers_2 + " por ter colocado o arroz por cima do feijão, dizendo que o certo é o feijão em cima.", "O arroz em cima!", "O feijão em cima!"]],
				_txt2 = [_pers_2 + " [c_aqua]ganhou 1[/] de moral, mas " + _pers_1 + "[c_red] perdeu 1[/] de moral.", "Ok"],
				_txt3 = [_pers_1 + " [c_aqua]ganhou 1[/] de moral, mas " + _pers_2 + "[c_red] perdeu 1[/] de moral.", "Ok"],
				_ind = irandom(2)
				textos = [_txt[irandom(2)], _txt2, _txt3];
				tripulacao = [ _trip_det[0][1],  trip_det[1][1]]
				acao_a = function()
				{
					if  (texto_atual <= 0)
					{
						texto_atual = 2;
						for ( var _i = 0; _i < 4; _i++)
						{
							if (global.tripulacao[_i][TRIP.identidade] == tripulacao[0])
							{
								
								global.tripulacao[_i][TRIP.humor]--;
								global.tripulacao[_i][TRIP.humor] = clamp( global.tripulacao[_i][TRIP.humor] , 0, 5);
							};
							if (global.tripulacao[_i][TRIP.identidade] == tripulacao[1])
							{
								global.tripulacao[_i][TRIP.humor]++;
							};
						};
					};
					else instance_destroy();
				};
				acao_b = function()
				{
					if  (texto_atual <= 0) 
					{
						texto_atual = 1;
						for ( var _i = 0; _i < 4; _i++)
						{
							if (global.tripulacao[_i][TRIP.identidade] == tripulacao[0])
							{
								
								global.tripulacao[_i][TRIP.humor]++;
								global.tripulacao[_i][TRIP.humor] = clamp( global.tripulacao[_i][TRIP.humor] , 0, 5);
							};
							if (global.tripulacao[_i][TRIP.identidade] == tripulacao[1])
							{
								global.tripulacao[_i][TRIP.humor]--;
							};
						};
					};
					else instance_destroy();
				};
		break;
		case 3:
		break;
		case 4:
		break;
	};
};
#endregion
#region Sistema de estação
tem_estacao = false;//Determina quando desenhar a estação
est_botao_estacao = [0, 0, 0, 0];//Botões da estação
est_botao_nave = [0, 0, 0, 0];//Botões da nave
est_botao_acao =  0;//Botão de ação
est_botao_acao_mod = 0;//Modo do botão | 0 --- Inativo | 1 --- Expulsar | 2 --- Adicionar
est_tripulantes = [];//Tripulantes da estação
est_escolhido = [ 0, 0];//Informa se eu escolhi algum botão 0 --- Estação; 1 --- Nave
est_confirmar_delay = 0;
est_confirmar_delay_max = FPS;
est_sair_spr = 1;//Sprite do botão de sair
est_sair_temp_max = FPS;
est_sair_temp = 0;
est_desc = 0;//Descrição de algum tripulante
est_desc_extra = "";//Descrição estra de algum tripulante
for (var _i = 0; _i < 4; _i++)
{
	est_tripulantes[_i] = cria_tripulacao();
	//Impedindo tripulantes repetidos
	for (var _j = _i - 1; _j >= 0; _j--)
	{
		while(est_tripulantes[_j][TRIP.poder] == est_tripulantes[_i][TRIP.poder])
		{
			est_tripulantes[_i] = cria_tripulacao();
		};
	};
};
estacao_adm = function()//USANDO INFORMAÇÕES DA GUI
{
	os_controles();
	#region PEGANDO INFORMAÇÕES DA GUI
	//SE FOR ALTERAR, LEMBRE-SE DAS VARIÁVEIS NO CREATE
	var _est_w = room_width,//Largura da gui
		_est_h = room_height,//Altura da guo
		_est_marg_w = _est_w / 4,//Margem horizontal da tela
		_est_marg_h = _est_h / 14,//Margem vertical da tela
		_est_marg_b = _est_h / 4,//Margem vertical do botão
		_est_x = _est_marg_w,//Posição x da caixa de texto
		_est_y = _est_h / 3,//Posição y da caixa de texto
		//Posição da caixa de texto
		_est_caixa_texto_x = _est_x,
		_est_caixa_texto_y = _est_y,
		_est_caixa_texto_w = _est_w - _est_x - _est_marg_w,
		_est_caixa_texto_h = _est_h - _est_y - _est_marg_h,
		//Molduras da estação
		_est_mold_sprite = sUIMoldura,
		_est_mold_scale = 2,
		_est_mold_marg_x = sprite_get_width( _est_mold_sprite) / 2 * _est_mold_scale,
		_est_mold_marg_y = sprite_get_height( _est_mold_sprite) * _est_mold_scale,
		//Botão principal
		_est_bot_cen = _est_caixa_texto_x + (_est_caixa_texto_w / 2),//H
		_est_bot_mid =_est_caixa_texto_y + (_est_caixa_texto_h / 2),//V
		_est_bot_w = sprite_get_width( sUIBotao) * _est_mold_scale,
		_est_bot_h = sprite_get_height( sUIBotao) * _est_mold_scale / 4,
		_est_bot_x = _est_bot_cen - _est_bot_w,
		_est_bot_y = _est_bot_mid - _est_bot_h,
		_est_bot_x2 = (_est_bot_cen + _est_bot_w) - _est_bot_x,
		_est_bot_y2 = (_est_bot_mid + _est_bot_h) - _est_bot_y,
		//Notificação
		_not_x = 640,
		_not_y = 112;
		#endregion
		//Resetando todos os valores
		for (var _i = 0; _i < 4; _i++)
		{
			//Só volto ao normal se não estiver desativado
			if (est_botao_estacao[_i] != 2 and est_botao_estacao[_i] != 3) est_botao_estacao[_i] = 0;
			if (est_botao_nave[_i] != 2) est_botao_nave[_i] = 0;
		};
		//Região da estação
		for (var _i = 0; _i < 4; _i++)
		{
			//Posição das molduras
			var _est_mold_x = _est_caixa_texto_x + _est_mold_marg_x + (_est_mold_marg_x * 2 * _i),
				_est_mold_y = _est_caixa_texto_y + _est_mold_marg_y * .375;
			if ((mouse_x >= _est_mold_x and mouse_x <= _est_mold_x + _est_mold_marg_x * 2) and	
				(mouse_y >= _est_mold_y and mouse_y <= _est_mold_y + _est_mold_marg_y))
			{
				if (est_botao_estacao[_i] != 3)//Se não está na nave
				{
					if (est_botao_estacao[_i] != 2) 
					{
						est_botao_estacao[_i] = 1;
						if (c_confirmar_solto) 
						{
							if ( est_escolhido[0]) est_botao_estacao = [0, 0, 0, 0];
							est_botao_estacao[_i] = 2;
							est_escolhido[0] = true;
						};
					}
					else
					{
						if (c_confirmar_solto) 
						{
							est_botao_estacao[_i] = 1;
							est_escolhido[0] = false;
						};
					};
				};
			};
		};
		//Região da nave
		for (var _i = 0; _i < 4; _i++)
		{
			//Posição das molduras
			var _est_mold_x = _est_caixa_texto_x + _est_mold_marg_x + (_est_mold_marg_x * 2 * _i),
				_est_mold_y = _est_caixa_texto_y + _est_mold_marg_y * 2;
			if ((mouse_x >= _est_mold_x and mouse_x <= _est_mold_x + _est_mold_marg_x * 2) and	
			(mouse_y >= _est_mold_y and mouse_y <= _est_mold_y + _est_mold_marg_y))
			{
				if (est_botao_nave[_i] != 2) 
				{
					est_botao_nave[_i] = 1;
					if (c_confirmar_solto ) 
					{
						if (est_escolhido[1]) est_botao_nave = [0, 0, 0, 0];
						est_botao_nave[_i] = 2;
						est_escolhido[1] = true;
					};
				}
				else
				{
					if (c_confirmar_solto) 
					{
						est_botao_nave[_i] = 1;
						est_escolhido[1] = false;
					};
				};
			};
		};
		//Região do botão de ação
		est_botao_acao = 0;//Deixando-o inativo
		est_botao_acao_mod = 0;
		for (var _i = 0; _i < 4; _i++)//Determinando quando ativar o botão e o que tem nele
		{
			//Expulsando tripulante
			if (est_botao_nave[_i] == 2 and global.tripulacao[_i][TRIP.nome] != 0)
			{
				est_botao_acao = 4;
				est_botao_acao_mod = 1;
			};
			//Adicionando tripulante
			if (est_botao_estacao[_i] == 2 and est_tripulantes[_i][TRIP.nome] != 0)
			{
				for (var _j = 0; _j < 4; _j++)//Verificando os botões de nave
				{
					if (est_botao_nave[_j] == 2) 
					{
						if (global.tripulacao[_j][TRIP.nome] == 0)//Não tem tripulante
						{
							est_botao_acao = 3;
							est_botao_acao_mod = 2;
						}
						else//tem tripulante
						{
							est_botao_acao = 4;
							est_botao_acao_mod = 1;//Primeiro expulso o indivíduo
						};
					};
				};
			};
		};
		if ((mouse_x >= _est_bot_x and mouse_x <= _est_bot_x + _est_bot_x2) and
			(mouse_y >= _est_bot_y and mouse_y <= _est_bot_y + _est_bot_y2))
		{
			if (est_botao_acao > 0) est_botao_acao = 2;
		};
		if (c_confirmar and est_botao_acao == 2)
		{
			//Delay de ativação
			if (est_confirmar_delay < est_confirmar_delay_max) est_confirmar_delay++;
			//Agindo
			if (est_confirmar_delay >= est_confirmar_delay_max) 
			{
				est_confirmar_delay = 0;
				switch(est_botao_acao_mod)//Agindo conforme os modos
				{
					case 1://Expulsando
						est_escolhido[1] = false;
						for (var _i = 0; _i < 4; _i++)
						{
							if (est_botao_nave[_i] == 2)
							{
								
								for (var _j = 0; _j < 4; _j++)//Verificando se este tripulante não é da nave
								{
									//Se for da estação, ele só volta
									if (est_tripulantes[_j][TRIP.identidade] == global.tripulacao[_i][TRIP.identidade])
									{
										est_botao_estacao[_j] = 0;
									};
								};
								var _not = instance_create_layer( _not_x, _not_y, "Notificacao", oNotificacao);
								_not.txt = "[c_red]" + global.tripulacao[_i][TRIP.nome] + " saiu da nave.";
								//Tirando ele efetivamente da nave
								global.tripulacao[_i] = [0, 0, 0, 0, 0]
							};
						}
						//Zerando o visual dos botões
						est_botao_nave = [ 0, 0, 0, 0];
					break;
					case 2://Adicionando
						est_escolhido[0] = false;
						var _tripulante = [];//Tripulante escolhido
						for (var _i = 0; _i < 4; _i++)//Verificando quem foi escolhido
						{
							if (est_botao_estacao[_i] == 2)
							{
								est_botao_estacao[_i] = 3;
								array_copy( _tripulante, 0, est_tripulantes[_i], 0, TRIP.total)
							};
						};
						est_escolhido[1] = false;
						for (var _i = 0; _i < 4; _i++)
						{
							if (est_botao_nave[_i] == 2)//Botão selecionado
							{
								var _not = instance_create_layer( _not_x, _not_y, "Notificacao", oNotificacao);
								_not.txt = "[c_lime]" + _tripulante[TRIP.nome] + " entrou na nave."
								array_copy( global.tripulacao[_i], 0, _tripulante, 0, TRIP.total);
							};
						}
						//Diminuo a moral de quem já estava na nave
						for (var _i = 0; _i < 4; _i++)
						{
							var _da_estacao = false;//Quem veio da estação
							for (var _j = 0; _j < 4; _j++)//Verificando se não estava na estação
							{
								if (global.tripulacao[_i][TRIP.identidade] == est_tripulantes[_j][TRIP.identidade]) _da_estacao = true;
							};
							if (!_da_estacao) global.tripulacao[_i][TRIP.humor] -= 1;
						};
						//Zerando o visual dos botões
						est_botao_nave = [ 0, 0, 0, 0];
					break;
				};
			};
		}
		else
		{
			//Delay de desativação
			if (est_confirmar_delay > 0) est_confirmar_delay--;
		};
		//Verificando se não há um tripulante com 0 de humor
		var _qtd = 0;//Quantos já foram expulsos
		for (var _i = 0; _i < 4; _i++)
		{
			if (global.tripulacao[_i][TRIP.identidade] != 0 and global.tripulacao[_i][TRIP.humor] <= 0)
			{
				_qtd++;//Aumentando a quantidade de expulsos
				var _not = instance_create_layer( _not_x, _not_y, "Notificacao", oNotificacao);
				_not.txt = "[c_red]" + global.tripulacao[_i][TRIP.nome] + " saiu da nave por mau humor.";
				_not.delay_inicial = FPS * (_qtd);
				//Tirando ele efetivamente da nave
				global.tripulacao[_i] = [0, 0, 0, 0, 0]
			};
		};
		//Botão de sair
		est_sair_spr = 1;
		if ((mouse_x >= _est_bot_x + _est_bot_x2 and mouse_x <= _est_bot_x + _est_bot_x2 + _est_bot_w)
			and (mouse_y >= _est_bot_y and mouse_y <= _est_bot_y + _est_bot_h * 2))
		{
			est_sair_spr = 2;
		};
		//Pressionando
		if (c_confirmar and est_sair_spr == 2)
		{
			if (est_sair_temp < est_sair_temp_max) est_sair_temp++;
			est_sair_spr = 4;
		}
		else
		{
			if (est_sair_temp > 0) est_sair_temp--;
		};
		//Finalmente saindo daqui
		if (est_sair_temp >= est_sair_temp_max) 
		{
			var _tem_tripulante = false;
				for (var _i = 0; _i < 4; _i++)
				{
					if (global.tripulacao[_i][TRIP.identidade] != 0)
					{
						_tem_tripulante = true;
						break
					};
				};
			if (_tem_tripulante)
			{
				instance_destroy();
			}
			else
			{
				var _inst = instance_create_layer( _not_x, _not_y, "Notificacao", oNotificacao);
				_inst.txt = "[c_red]Você deve ao menos ter 1 tripulante!";
				est_sair_temp = 0;
			};
		};
		//Descrição...
		est_desc = 0;//Zerando
		est_desc_extra = "";//Sem texto extra
		if (est_escolhido[0])//Da estação
		{
			for (var _i = 0; _i < 4; _i++)
			{
				if (est_botao_estacao[_i] == 2)
				{
					
					var _desc = est_tripulantes[_i][TRIP.poder];
					est_desc = _desc;
					est_desc_extra = "(Custa 1 de moral) [c_aqua]" + est_tripulantes[_i][TRIP.nome] + ": ";
				};
			};
		};
		if (est_escolhido[1])//Da nave
		{
				for (var _i = 0; _i < 4; _i++)
			{
				if (est_botao_nave[_i] == 2 and global.tripulacao[_i][TRIP.identidade] != 0)
				{
					var _desc = global.tripulacao[_i][TRIP.poder];
					est_desc = _desc;
					est_desc_extra = "(Moral: " + string(global.tripulacao[_i][TRIP.humor]) + ") [c_aqua]" + global.tripulacao[_i][TRIP.nome] + ": ";//Sem texto extra
				};
			};
		}
};
if (estacao) 
{
	var _estou_la = false;
	for (var _i = 0; _i < array_length(global.pos_respawn); _i++)
	{
		if (global.pos_respawn[_i][0] == x and global.pos_respawn[_i][1] == y)
		{
			_estou_la = true;
		};
	};
	if (!_estou_la)	array_push(global.pos_respawn, [x, y])
};
func_est = function()
{
};
#endregion