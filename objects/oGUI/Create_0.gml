if (instance_number( oGUI) > 1) instance_destroy();//Criando apenas uma GUI
#region Menu principal
//Menu geral
menu_room = [];//Definindo em quais salas o menu deve estar ativo
menu_room_atual = -1;//Define a sala atual (Se não estiver em nenhuma sala, fica negativo
//Menu opções
menu_sel_max = [["Iniciar", "Opções", "Sair"], ["Texto legal", "Voltar"]];//Quais opções têm [sala][opção]
menu_sel_atual = 0;//Qual opção estou escolhendo
menu_sel_acao = function()//O que cada opção faz
{
	os_controles();
	//Clicando e pegando os efeitos de cada opção
	if (c_confirmar_solto and !menu_click)
	{
		menu_click = true;
		switch(menu_room_atual)//Pegando os efeitos personalizados
		{
			case 0://Menu principal
				switch( menu_sel_atual)
				{
					case 0://Iniciar
						menu_delay = 60;
						menu_pisca = true;
						menu_cor_fx = c_yellow;
						fx_screenshake( 15);
					break;
					case 1://Opções
						menu_delay = menu_delay_pdr;
						menu_pisca = false;
						menu_cor_fx = c_green;
					break;
					case 2://Sair
						menu_delay = 20;
						menu_pisca = true;
						menu_cor_fx = -1;
					break;
					default:
						menu_delay = menu_delay_pdr;
						menu_pisca = false;
						menu_cor_fx = -1;
					break;
				};
			break;
			case 1://Configurações
				switch( menu_sel_atual)
				{
					case 0://Texto legal
						menu_delay = 0;
					break
					case 1://Texto legal
						menu_delay = 5;
					break;
					default:
						menu_delay = menu_delay_pdr;
						menu_pisca = false;
						menu_cor_fx = -1;
					break;
				};
			break;
		};
	};
	if (menu_delay < 0)//Agindo
	{
		switch(menu_room_atual)
		{
			case 0://Menu principal
				switch( menu_sel_atual)
				{
					case 0://Iniciar
						room_goto( rSala);
					break;
					case 1://Opções
						room_goto( rOpcoes);
					break;
					case 2://Sair
						game_end();
					break;
				};
			break;
			case 1://Configurações
				switch( menu_sel_atual)
				{
					case 0://Texto legal
						show_message( "Configurações fantásticas para nerds");
					break
					case 1://Texto legal
						room_goto( rMenu);
					break;
				};
			break;
		};
		//Resetando
		menu_click = false;
		menu_delay = menu_delay_pdr;
		menu_pisca = false;
		menu_cor_fx = -1;
	};
	if (menu_click) menu_delay--;//Diminuindo o delay
};
menu_click = false;//Determina se já escolhi uma opção
//Menu visual
menu_y = 20;//Posição y incial das opções
menu_y_dist = 1.5;//Distância entre as opções (multiplicado pelo tamanho da letra)
menu_x = 20;//Posição x incial das opções
menu_x_dist = 0;//Distância entre as opções (multiplicado pelo tamanho da letra)
//Menu personalizáveis
menu_delay_pdr = 10;//Delay padrão
menu_delay = menu_delay_pdr;//Delay para ativar o botão (Personalizável para cada botão)
menu_pisca = false;//Se o botão pisca ao ser selecionado
menu_cor_fx = -1;//Para qual cor o botão muda (-1 desativa)
#endregion
#region Caixa de texto
#region Pegando informações da GUI (SE ALTERAR NA GUI, LEMBRE DE ALTERAR AQUI)
var _w = display_get_gui_width(),//Largura da gui
	_h = display_get_gui_height(),//Altura da guo
	_marg_w = _w / 4,//Margem horizontal da tela
	_marg_h = _h / 14,//Margem vertical da tela
	_marg_b = _h / 3,//Margem vertical do botão
	_x = _marg_w,//Posição x da caixa de texto
	_y = _h / 2,//Posição y da caixa de texto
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
opcao_image = [ 0, 0, 0];//A, B, UNICO
opcao_unica = false;//Define qual o tipo de opção que aparecerá
texto_adm = function()
{
	//Mouse
	var _mouse_x = device_mouse_x_to_gui(0),
		_mouse_y = device_mouse_y_to_gui(0);
		show_debug_message( string(opcao_a[0]) + "|" + string(_mouse_x) + "|" + string( opcao_b[2]));
	if (opcao_unica)
	{
		opcao_image[2] = 0;//Resetando o image
		if ((_mouse_x >= opcao_a[0] and _mouse_x <= opcao_b[2]) and
			(_mouse_y >= opcao_a[1] and _mouse_y <= opcao_b[3]))
		{
			
			opcao_image[2] = 1;//Aplicando o image de decisão
		};
	}
	else
	{
		//Opção A
		opcao_image[0] = 0;//Resetando o image
		if ((_mouse_x >= opcao_a[0] and _mouse_x <= opcao_a[2]) and
			(_mouse_y >= opcao_a[1] and _mouse_y <= opcao_a[3]))
		{
			
			opcao_image[0] = 1;//Aplicando o image de decisão
		};
		//Opção B
		opcao_image[1] = 0;//Resetando o image
		if ((_mouse_x >= opcao_b[0] and _mouse_x <= opcao_b[2]) and
			(_mouse_y >= opcao_b[1] and _mouse_y <= opcao_b[3]))
		{
			
			opcao_image[1] = 1;//Aplicando o image de decisão
		};
		
	};
};
#endregion