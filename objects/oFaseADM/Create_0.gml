int_pdr = FPS * 5;//Intervalo padrão entre as gerações
int_max = FPS * 5;//Intervalo entre as gerações
int = int_max / 2;
inst_det = function( _inst) {};//Detalhes específicos de uma função
enum GERA
{
	nada,
	//Asteroide
	asteroide_inicio,//1
	asteroide_01,
	asteroide_02,
	asteroide_03,
	asteroide_04,
	asteroide_05,
	asteroide_06,
	asteroide_07,
	asteroide_08,
	asteroide_09,
	asteroide_fim,//11
	//Asteroide grande
	asteroide_g_inicio,//12
	asteroide_g_01,
	asteroide_g_02,
	asteroide_g_03,
	asteroide_g_04,
	asteroide_g_05,
	asteroide_g_06,
	asteroide_g_07,
	asteroide_g_08,
	asteroide_g_09,
	asteroide_g_fim,//22
	//Frota inimiga
	frota_ini_inicio,//23
	frota_ini_01,
	frota_ini_02,
	frota_ini_03,
	frota_ini_04,
	frota_ini_05,
	frota_ini_06,
	frota_ini_07,
	frota_ini_08,
	frota_ini_09,
	frota_ini_fim,//33
	//Ataque inimigo
	ataque_inicio,//34
	ataque_01,
	ataque_02,
	ataque_03,
	ataque_04,
	ataque_05,
	ataque_06,
	ataque_07,
	ataque_08,
	ataque_09,
	ataque_fim,//45
	tamanho
};
gera_tipo = 0;
obj_gera = [];//Objetos a gerar
ult_gera = [ 0, 0, 0, 0, 0];//Últimos 3 objetos (evita repetição)
fase_lim = [0, 0];//Determina os limites da geração de acordo com o tipo de fase
ja_gerou = false;//Se eu já gerei a fase, não a gero de novo
adm_de_geracao = function()
{
	#region FASE
	if (!ja_gerou)
	{
		
		switch(global.fase_tipo)
		{
			case FASE.asteroide: 
			fase_lim = [GERA.asteroide_inicio, GERA.asteroide_fim]; 
			fase_obj = 0;
			fase_tempo_max = FPS * 30;
			fase_tempo = fase_tempo_max;
			break;
			case FASE.asteroide_grande: 
			fase_lim = [GERA.asteroide_g_inicio, GERA.asteroide_g_fim]; 
			fase_obj = 0;
			fase_tempo_max = FPS * 40;
			fase_tempo = fase_tempo_max
			break;
			case FASE.frota_inimiga: 
			fase_lim = [GERA.frota_ini_inicio, GERA.frota_ini_fim]; 
			fase_obj = 0;
			fase_tempo_max = FPS * 40;
			fase_tempo = fase_tempo_max
			break;
			case FASE.ataque:
			fase_lim = [GERA.ataque_inicio, GERA.ataque_fim];
			fase_obj = 1;
			mortos_alvo = 30;
			break;
		};
		ja_gerou = true;
	};
	//Gerando de acordo com a fase
	gera_tipo = irandom_range( fase_lim[0], fase_lim[1]);
	if (fase_lim[0] != 0 or fase_lim[1] != 0)
	{
		while(array_contains( ult_gera, gera_tipo))//Diminuindo a repetição
		{
			gera_tipo = irandom_range( fase_lim[0], fase_lim[1]);
		};
	};
	array_push( ult_gera, gera_tipo);
	if (array_length( ult_gera) > 5) array_shift( ult_gera)
	#endregion
	#region GERANDO
	inst_det = function( _inst) {};
	switch( gera_tipo)
	{
		case GERA.nada:
			obj_gera = [];
			int_max = int_pdr
		break;
		#region Asteroides
		case GERA.asteroide_inicio:
			obj_gera = [ [ oAsteroideM,448,-32 ] ];
			int_max = FPS * 2;
		break;
		case GERA.asteroide_01:
			obj_gera = [ [ oAsteroideM,448,-32 ],[ oAsteroideM,544,-32 ],[ oAsteroideM,640,-32 ],[ oAsteroideM,832,-224 ],[ oAsteroideM,736,-224 ],[ oAsteroideM,640,-224 ],[ oAsteroideM,448,-480 ],[ oAsteroideM,544,-480 ],[ oAsteroideM,832,-480 ],[ oAsteroideM,736,-480 ],[ oAsteroideM,640,-704 ],[ oAsteroideM,544,-704 ],[ oAsteroideM,736,-704 ],[ oAsteroideM,832,-704 ] ];
			int_max = FPS * 5;
		break;
		case GERA.asteroide_02:
			obj_gera = [ [ oAsteroideM,544,-32 ] ];
			int_max = FPS * 2;
		break;
		case GERA.asteroide_03:
			obj_gera = [ [ oAsteroideM,640,-32 ] ];
			int_max = FPS * 2;
		break;
		case GERA.asteroide_04:
			obj_gera = [ [ oAsteroideM,736,-32 ] ];
			int_max = FPS * 2;
		break;
		case GERA.asteroide_05:
			obj_gera = [ [ oAsteroideM,832,-32 ] ];
			int_max = FPS * 2;
		break
		case GERA.asteroide_06:
			obj_gera = [ [ oAsteroideM,448,-96 ],[ oAsteroideM,544,-96 ],[ oAsteroideM,832,-96 ],[ oAsteroideM,736,-96 ],[ oAsteroideM,640,-352 ] ]
			int_max = FPS * 4;
		break;
		case GERA.asteroide_07:
			obj_gera = [ [ oAsteroideM,448,-352 ],[ oAsteroideM,544,-288 ],[ oAsteroideM,832,-96 ],[ oAsteroideM,736,-160 ],[ oAsteroideM,640,-224 ] ];
			int_max = FPS * 3;
		break;
		case GERA.asteroide_08:
			obj_gera = [ [ oAsteroideM,448,-96 ],[ oAsteroideM,544,-160 ],[ oAsteroideM,832,-352 ],[ oAsteroideM,736,-288 ],[ oAsteroideM,640,-224 ] ]
			int_max = FPS * 3;
		break;
		case GERA.asteroide_09:
			obj_gera = [ [ oAsteroideM,544,-96 ],[ oAsteroideM,544,-192 ],[ oAsteroideM,832,-96 ],[ oAsteroideM,736,-192 ],[ oAsteroideM,736,-96 ],[ oAsteroideM,832,-192 ],[ oAsteroideM,448,-96 ],[ oAsteroideM,448,-192 ],[ oAsteroideM,544,-288 ],[ oAsteroideM,736,-288 ],[ oAsteroideM,736,-384 ],[ oAsteroideM,832,-288 ],[ oAsteroideM,832,-384 ],[ oAsteroideM,544,-384 ],[ oAsteroideM,448,-288 ],[ oAsteroideM,448,-384 ] ]
			int_max = FPS * 4;
		break;
		case GERA.asteroide_fim:
			obj_gera = [ [ oAsteroideM,640,-96 ],[ oAsteroideM,640,-192 ],[ oAsteroideM,640,-288 ],[ oAsteroideM,640,-384 ],[ oAsteroideM,736,-192 ],[ oAsteroideM,544,-192 ],[ oAsteroideM,544,-288 ],[ oAsteroideM,544,-384 ],[ oAsteroideM,736,-288 ],[ oAsteroideM,736,-384 ],[ oAsteroideM,832,-384 ],[ oAsteroideM,448,-384 ] ];
			int_max = FPS * 4.5;
		break;
		#endregion
		#region Asteroide grande
		case GERA.asteroide_g_inicio:
			obj_gera = [ [ oAsteroideG,480,-64 ],[ oAsteroideG,800,-64 ],[ oAsteroideG,576,-288 ],[ oAsteroideG,704,-288 ],[ oAsteroideG,448,-512 ],[ oAsteroideG,640,-512 ],[ oAsteroideG,832,-512 ],[ oAsteroideG,544,-768 ],[ oAsteroideG,640,-768 ],[ oAsteroideG,736,-768 ],[ oAsteroideG,640,-384 ] ]
			int_max = FPS * 4;
		break;
		case GERA.asteroide_g_01:
			obj_gera = [ [ oAsteroideG,640,-128 ],[ oAsteroideG,640,-256 ],[ oAsteroideG,640,-384 ],[ oAsteroideG,640,-512 ],[ oAsteroideG,640,-640 ],[ oAsteroideG,768,-768 ],[ oAsteroideG,448,-640 ],[ oAsteroideG,640,-768 ],[ oAsteroideG,512,-256 ],[ oAsteroideG,832,-416 ],[ oAsteroideG,640,-896 ],[ oAsteroideG,512,-896 ],[ oAsteroideG,768,-896 ] ];
			int_max = FPS * 4;
		break;
		case GERA.asteroide_g_02:
			obj_gera = [ [ oAsteroideG,448,-128 ],[ oAsteroideG,832,-384 ],[ oAsteroideG,448,-608 ],[ oAsteroideG,576,-608 ],[ oAsteroideG,832,-928 ],[ oAsteroideG,704,-928 ],[ oAsteroideG,448,-1344 ],[ oAsteroideG,544,-1344 ],[ oAsteroideG,640,-1344 ],[ oAsteroideG,736,-1344 ],[ oAsteroideG,832,-1344 ],[ oAsteroideG,448,-1664 ],[ oAsteroideG,544,-1664 ],[ oAsteroideG,640,-1664 ],[ oAsteroideG,736,-1664 ],[ oAsteroideG,832,-1664 ] ];
			int_max = FPS * 7;
		break;
		case GERA.asteroide_g_03:
			obj_gera = [ [ oAsteroideG,832,-64 ],[ oAsteroideG,448,-64 ],[ oAsteroideG,448,-320 ],[ oAsteroideG,832,-320 ] ];
			int_max = FPS * 2.5;
			inst_det = function( _inst)
			{
				if (_inst.y >= -64)
				{
					_inst.vel = 4;
					_inst.dir = 180;//Esquerda
					if (_inst.x > room_width / 2)//Direita
					{
						_inst.dir = 0;
					};
				};
			};
		break;
		case GERA.asteroide_g_04:
			obj_gera = [ [ oAsteroideG,832,-64 ],[ oAsteroideG,736,-192 ],[ oAsteroideG,640,-320 ],[ oAsteroideG,544,-448 ],[ oAsteroideG,448,-576 ] ]
			inst_max = FPS * 4;
			inst_det = function(_inst)
			{
				_inst.vel = 4;
				_inst.dir = 0;
			};
		break;
		case GERA.asteroide_g_05:
			obj_gera = [ [ oAsteroideG,448,-64 ],[ oAsteroideG,544,-192 ],[ oAsteroideG,640,-320 ],[ oAsteroideG,736,-448 ],[ oAsteroideG,832,-576 ] ];
			inst_max = FPS * 4;
			inst_det = function(_inst)
			{
				_inst.vel = 4;
				_inst.dir = 180;
			};
		break
		case GERA.asteroide_g_06:
			obj_gera = [ [ oAsteroideG,448,-64 ],[ oAsteroideG,544,-160 ],[ oAsteroideG,640,-288 ],[ oAsteroideG,736,-160 ],[ oAsteroideG,832,-64 ],[ oAsteroideG,736,-384 ],[ oAsteroideG,832,-480 ],[ oAsteroideG,544,-384 ],[ oAsteroideG,448,-480 ] ];
			int_max = FPS * 5;
		break;
		case GERA.asteroide_g_07:
			obj_gera = [ [ oAsteroideG,448,-64 ],[ oAsteroideG,576,-192 ],[ oAsteroideG,576,-576 ],[ oAsteroideG,448,-192 ],[ oAsteroideG,576,-320 ],[ oAsteroideG,448,-320 ],[ oAsteroideG,448,-448 ],[ oAsteroideG,576,-448 ],[ oAsteroideG,448,-576 ],[ oAsteroideG,704,-448 ],[ oAsteroideG,832,-448 ],[ oAsteroideG,704,-320 ],[ oAsteroideG,704,-576 ],[ oAsteroideG,576,-704 ],[ oAsteroideG,448,-704 ],[ oAsteroideG,448,-832 ] ]
			int_max = FPS * 6;
		break;
		case GERA.asteroide_g_08:
			obj_gera = [ [ oAsteroideG,832,-64 ],[ oAsteroideG,704,-192 ],[ oAsteroideG,576,-576 ],[ oAsteroideG,832,-192 ],[ oAsteroideG,576,-320 ],[ oAsteroideG,832,-320 ],[ oAsteroideG,448,-448 ],[ oAsteroideG,576,-448 ],[ oAsteroideG,832,-576 ],[ oAsteroideG,704,-448 ],[ oAsteroideG,832,-448 ],[ oAsteroideG,704,-320 ],[ oAsteroideG,704,-576 ],[ oAsteroideG,704,-704 ],[ oAsteroideG,832,-704 ],[ oAsteroideG,832,-832 ] ];
			int_max = FPS * 6;
		break;
		case GERA.asteroide_g_09:
			obj_gera = [ [ oAsteroideG,448,-64 ],[ oAsteroideG,544,-64 ],[ oAsteroideG,832,-64 ],[ oAsteroideG,736,-64 ] ]
			int_max = FPS * 3;
			inst_det = function( _inst)
			{
				if (_inst.x <= 448)
				{
					_inst.dir = 180;
				}
				else if (_inst.x <= 544)
				{
					_inst.dir = 0;
				}
				else if (_inst.x <= 736)
				{
					_inst.dir = 180;
				}
				else
				{
					_inst.dir = 0;
				};
			};
		break;
		case GERA.asteroide_g_fim:
			obj_gera = [ [ oAsteroideG,832,-64 ],[ oAsteroideG,704,-192 ],[ oAsteroideG,576,-576 ],[ oAsteroideG,832,-192 ],[ oAsteroideG,576,-320 ],[ oAsteroideG,832,-320 ],[ oAsteroideG,448,-448 ],[ oAsteroideG,576,-448 ],[ oAsteroideG,832,-576 ],[ oAsteroideG,704,-448 ],[ oAsteroideG,832,-448 ],[ oAsteroideG,704,-320 ],[ oAsteroideG,704,-576 ],[ oAsteroideG,704,-704 ],[ oAsteroideG,832,-704 ],[ oAsteroideG,832,-832 ] ];
			int_max = FPS * 6;
		break;
		#endregion
		#region Frota inimiga
		case GERA.frota_ini_inicio:
			obj_gera = [ [ oInimigoPassa,416,-64 ],[ oInimigoPassa,864,-64 ],[ oInimigoPassa,480,-256 ],[ oInimigoPassa,800,-256 ],[ oInimigoPassa,608,-384 ],[ oInimigoPassa,672,-384 ],[ oInimigoKamikaze,640,-480 ] ];
			int_max = FPS * 3;
		break;
		case GERA.frota_ini_01:
			obj_gera = [ [ oInimigoPassa,416,-64 ],[ oInimigoPassa,480,-64 ],[ oInimigoPassa,544,-64 ],[ oInimigoPassa,864,-64 ],[ oInimigoPassa,800,-64 ],[ oInimigoPassa,736,-64 ],[ oInimigoPassa,576,-416 ],[ oInimigoPassa,640,-416 ],[ oInimigoPassa,704,-416 ],[ oInimigoPassa,512,-480 ],[ oInimigoPassa,448,-544 ],[ oInimigoPassa,768,-480 ],[ oInimigoPassa,832,-544 ],[ oInimigoCacador,448,-600 ],[ oInimigoCacador,832,-600 ] ]
			int_max = FPS * 6;
		break;
		case GERA.frota_ini_02:
			obj_gera = [ [ oInimigoKamikaze,448,-160 ],[ oInimigoKamikaze,832,-160 ],[ oInimigoPatrulha,608,-96 ],[ oInimigoPatrulha,672,-96 ],[ oInimigoPatrulha,448,-672 ],[ oInimigoPatrulha,512,-736 ],[ oInimigoPatrulha,832,-672 ],[ oInimigoPatrulha,768,-736 ],[ oInimigoKamikaze,640,-672 ] ];
			int_max = FPS * 6;
		break;
		case GERA.frota_ini_03:
			obj_gera = [ [ oInimigoKamikaze,448,-96 ],[ oInimigoKamikaze,832,-320 ],[ oInimigoKamikaze,640,-576 ],[ oInimigoKamikaze,416,-832 ],[ oInimigoKamikaze,832,-832 ],[ oInimigoKamikaze,576,-1152 ],[ oInimigoKamikaze,640,-1152 ] ];
			int_max = FPS * 4;
		break;
		case GERA.frota_ini_04:
			obj_gera = [ [ oInimigoPassa,416,-96 ],[ oInimigoPassa,480,-96 ],[ oInimigoPassa,544,-96 ],[ oInimigoPassa,608,-96 ],[ oInimigoPassa,672,-96 ],[ oInimigoPassa,736,-96 ],[ oInimigoPassa,800,-96 ],[ oInimigoPassa,864,-96 ],[ oInimigoPatrulha,448,-160 ],[ oInimigoPatrulha,832,-160 ] ]
			int_max = FPS * 4;
		break;
		case GERA.frota_ini_05:
			obj_gera = [ [ oInimigoPatrulha,416,-96 ],[ oInimigoPatrulha,480,-192 ],[ oInimigoPatrulha,576,-96 ],[ oInimigoPatrulha,800,-192 ],[ oInimigoPatrulha,640,-192 ],[ oInimigoPatrulha,736,-96 ],[ oInimigoPatrulha,864,-96 ]];
			int_max = FPS * 4;
		break;
		case GERA.frota_ini_06:
			obj_gera = [ [ oInimigoPassa,608,-224 ],[ oInimigoPassa,608,-160 ],[ oInimigoPassa,672,-160 ],[ oInimigoPassa,672,-96 ],[ oInimigoPassa,608,-96 ],[ oInimigoPassa,672,-224 ],[ oInimigoPassa,608,-288 ],[ oInimigoPassa,672,-288 ],[ oInimigoPassa,608,-352 ],[ oInimigoPassa,672,-352 ],[ oInimigoPassa,608,-416 ],[ oInimigoPassa,672,-416 ],[ oInimigoCacador,800,-192 ],[ oInimigoCacador,480,-192 ]];
			int_max = FPS * 7;
		break;
		case GERA.frota_ini_07:
			obj_gera = [ [ oInimigoPassa,832,-96 ],[ oInimigoPassa,832,-160 ],[ oInimigoPassa,832,-224 ],[ oInimigoPassa,832,-288 ],[ oInimigoPassa,832,-352 ],[ oInimigoPassa,832,-416 ],[ oInimigoPassa,448,-416 ],[ oInimigoPassa,448,-352 ],[ oInimigoPassa,448,-288 ],[ oInimigoPassa,448,-224 ],[ oInimigoPassa,448,-160 ],[ oInimigoPassa,448,-96 ],[ oInimigoKamikaze,640,-256 ] ];
			int_max = FPS * 5;
		break;
		case GERA.frota_ini_08:
			obj_gera = [ [ oInimigoCacador,448,-128 ],[ oInimigoCacador,832,-128 ],[ oInimigoCacador,640,-288 ],[ oInimigoCacador,544,-576 ],[ oInimigoCacador,736,-576 ] ];
			int_max = FPS * 7;
		break;
		case GERA.frota_ini_09:
			obj_gera = [ [ oInimigoPassa,640,-96 ],[ oInimigoPatrulha,640,-160 ],[ oInimigoPatrulha,416,-256 ],[ oInimigoPassa,416,-192 ],[ oInimigoPassa,864,-192 ],[ oInimigoPatrulha,864,-256 ],[ oInimigoPassa,704,-352 ],[ oInimigoPassa,768,-352 ],[ oInimigoPatrulha,704,-416 ],[ oInimigoPatrulha,768,-416 ],[ oInimigoPassa,576,-480 ],[ oInimigoPassa,512,-480 ],[ oInimigoPatrulha,576,-544 ],[ oInimigoPatrulha,512,-544 ]];
			int_max = FPS * 6;
		break;
		case GERA.frota_ini_fim:
			obj_gera = [ [ oInimigoPatrulha,416,-96 ],[ oInimigoPatrulha,800,-96 ],[ oInimigoPatrulha,512,-96 ],[ oInimigoPatrulha,704,-96 ],[ oInimigoPatrulha,608,-96 ],[ oInimigoCacador,640,-192 ],[ oInimigoPatrulha,480,-352 ],[ oInimigoPatrulha,576,-352 ],[ oInimigoPatrulha,672,-352 ],[ oInimigoPatrulha,768,-352 ],[ oInimigoPatrulha,864,-352 ],[ oInimigoCacador,672,-448 ] ];
			int_max = FPS * 6;
		break;
		#endregion
		#region Ataque inimigo
		case GERA.ataque_inicio:
			obj_gera = [ [ oInimigoPatrulha,832,-32 ],[ oInimigoPatrulha,448,-32 ],[ oInimigoPatrulha,640,-96 ] ];
			int_max = int_pdr;
		break;
		case GERA.ataque_01:
			obj_gera = [ [ oInimigoCacador,640,-96 ],[ oInimigoKamikaze,480,-96 ],[ oInimigoKamikaze,800,-96 ] ];
			int_max = int_pdr;
		break;
		case GERA.ataque_02:
			obj_gera = [ [ oInimigoPassa,640,-96 ],[ oInimigoPassa,480,-96 ],[ oInimigoPassa,800,-96 ],[ oInimigoCacador,544,-224 ],[ oInimigoCacador,736,-128 ] ];
			int_max = int_pdr;
		break;
		case GERA.ataque_03:
			obj_gera = [ [ oInimigoPatrulha,640,-64 ],[ oInimigoPatrulha,576,-128 ],[ oInimigoPatrulha,704,-128 ],[ oInimigoKamikaze,832,-576 ],[ oInimigoKamikaze,448,-576 ] ];
			int_max = int_pdr
		break;
		case GERA.ataque_04:
			obj_gera = [ [ oInimigoPatrulha,480,-96 ],[ oInimigoPatrulha,800,-96 ],[ oInimigoPassa,416,-224 ],[ oInimigoPassa,544,-224 ],[ oInimigoPassa,640,-224 ],[ oInimigoPassa,736,-224 ],[ oInimigoPassa,864,-224 ] ];
			int_max = int_pdr
		break;
		case GERA.ataque_05:
			obj_gera = [ [ oInimigoCacador,832,-96 ],[ oInimigoCacador,448,-32 ],[ oInimigoCacador,640,-160 ] ];
			int_max = int_pdr;
		break;
		case GERA.ataque_06:
			obj_gera = [ [ oInimigoPatrulha,416,-32 ],[ oInimigoPatrulha,480,-96 ],[ oInimigoPatrulha,544,-160 ],[ oInimigoPatrulha,608,-224 ],[ oInimigoPatrulha,672,-224 ],[ oInimigoPatrulha,736,-160 ],[ oInimigoPatrulha,800,-96 ],[ oInimigoPatrulha,864,-32 ] ];
			int_max = int_pdr;
		break;
		case GERA.ataque_07:
			obj_gera = [ [ oInimigoPatrulha,640,-32 ] ];
			int_max = int_pdr
		break;
		case GERA.ataque_08:
			obj_gera = [ [ oInimigoCacador,640,-128 ],[ oInimigoPatrulha,832,-32 ],[ oInimigoPatrulha,448,-32 ] ];
			int_max = int_pdr
		break;
		case GERA.ataque_09:
			obj_gera = [ [ oInimigoPassa,768,-32 ],[ oInimigoPassa,480,-256 ] ];
			int_max = int_pdr;
		break;
		case GERA.ataque_fim:
			obj_gera = [ [ oInimigoCacador,640,-128 ],[ oInimigoPatrulha,864,-160 ],[ oInimigoPatrulha,416,-160 ],[ oInimigoPatrulha,640,-32 ],[ oInimigoPatrulha,544,-224 ],[ oInimigoPatrulha,768,-224 ] ];
			int_max = int_pdr;
		break;
		#endregion
	};
	#endregion
};
gera_inimigo = function()
{
	for (var _i = 0; _i < array_length(obj_gera); _i++)
	{
		var _inst = instance_create_layer( obj_gera[_i][1], obj_gera[_i][2], "Inimigos", obj_gera[_i][0]);
		inst_det( _inst);
	};
};
//Progressão de fase
fase_obj = 0;//Objetivo da fase (0 --- tempo | 1 --- eliminar inimigos | 2 --- as duas opções)
qtd_inimigos_mortos = 0;//Quantidade de inimigos mortos na sala
mortos_alvo = 0;//Quantidade de inimigos mortos para sair da sala
fase_tempo_max = FPS * 60;//Quanto tempo o jogador precisa sobreviver para passar de sala
fase_tempo = fase_tempo_max;
obj_concluido = false;//Determina se o objetivo foi ou não concuído
//Gerando
adm_de_geracao();
//Resetando o jogo
fim_de_jogo = function()
{
	if (keyboard_check_released(vk_anykey) or mouse_check_button_released(mb_any))
	{
		transicao_de_fase_cria( gSaida, gEntrada, rNavegacao, oCamera);
		//Resetando níveis
		global.passado[global.nivel] = [];
		global.nave_vida = global.nave_vida_max;
		//Resetando tripulantes
		global.tripulacao = [ [0, 0, 0, 0, 0], [0, 0, 0, 0, 0], [0, 0, 0, 0, 0], [0, 0, 0, 0, 0]];//Tripulantes na nave
		global.identidade = 0;//Identidade única dos tripulantes
		//Voltando para o começo se estiver no nivel 1
		global.pos =  global.pos_respawn[global.nivel];
	};
};