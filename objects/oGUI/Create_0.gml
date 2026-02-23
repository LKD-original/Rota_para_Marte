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