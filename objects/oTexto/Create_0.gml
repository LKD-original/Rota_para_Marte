#region Caixa de texto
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
textos = [[ "No painel do radar aparece uma bolinha piscando.\nLogo em seguida, há várias delas!\nQuando você percebe, é tarde demais: Aquilo eram os alieníginas!\nNão tem como vencer!", "Despistar os alieníginas.", "Aceitar o infeliz destino."],
			["Você liga o propulsor no máximo, mas eles parecem ser mais rápidos que você. Nesse ponto, o combate se torna inevitável.", "Atirar nos alieníginas safados."],
			["Sua tripulação tenta impedir a entrada dos monstros aterrorizantes, mas falham. Você, covardemente se esconde e ouve tudo, até um ponto que não faz mais sentido continuar.","Acabar com o sofrimento."]];//[Qual texto][Qual elemento do texto (opção ou texto)]
texto_atual = 0;//Define em qual texto estou
maquina_de_escrever = scribble_typist().in( 1, 2);
#endregion
numa_opcao = 0;//Determina em qual opção está o mouse(0 --- nenhum, 1 --- botão A, 2 --- botão B)
acao_a = function()//O que o botão A ou ÚNICO fazem
{
	if (texto_atual < 1) texto_atual++;
	else instance_destroy();
};
acao_b = function()//O que o botão B faz
{
	texto_atual = 2;
};
texto_adm = function()
{
	//Definindo a quantidade de opções disponíveis
	opcao_unica = false;
	if (array_length(textos[texto_atual]) <= 2)
	{
		opcao_unica = true
	};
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
		//Opção B
		opcao_image[1] = 0;//Resetando o image
		if ((_mouse_x >= opcao_b[0] and _mouse_x <= opcao_b[2]) and
			(_mouse_y >= opcao_b[1] and _mouse_y <= opcao_b[3]))
		{
			
			opcao_image[1] = 1;//Aplicando o image de decisão
			numa_opcao = 2;
		};
		
	};
	if (numa_opcao != 0)//Se estou em algum botão
	{
		if (c_confirmar_solto)
		{
			switch(numa_opcao)//Ação personalizada
		{
			case 1: acao_a() break;
			case 2: acao_b() break;
		};
			//Me destruindo se já passei de todas as opções
			if (array_length( textos) <= texto_atual) instance_destroy();
		};
	};
};
#endregion