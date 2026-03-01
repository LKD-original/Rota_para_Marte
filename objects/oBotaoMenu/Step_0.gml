//Verificando se o mouse está em cima do botão
mouse = false;
if ( (mouse_x >= bbox_left and mouse_x <= bbox_right)
and (mouse_y >= bbox_top and mouse_y <= bbox_bottom))
{
	mouse = true;
};
//Aplicando os respectivos efeitos
if (mouse)
{
	//Frame do sprite
	image_index = 1;
	//Stretch N' Squash
	if (efeito_sns)
	{
		if (sns_permancer)
		{
			fx_stretch_and_squash( 1.2, .8, .4)
		}
		else
		{
			fx_stretch_and_squash( 1, 1, .2)
			if (!mouse_entrou)
			{
				fx_stretch_and_squash( 2, .2);//Não mexa na quantidade
			};
		};
		//Efeito de clicar
		if (mouse_clicou)
		{
			fx_stretch_and_squash( 1, 1, .4);
			if (!sns_clicar)
			{
				fx_stretch_and_squash( .6, 1.4, 1);
				sns_clicar = true;
			};
		}
	};
	//Variável de controle
	if (!mouse_entrou) mouse_entrou = true;
	//Informando que apertei o botão
	os_controles();
	if (c_confirmar_solto) mouse_clicou = true;
}
else
{
	//Frame do sprite
	image_index = 0;
	//Stretch N' Squash
	if (efeito_sns)
	{
		fx_stretch_and_squash( 1, 1, .4)
	};
	
	//Resetando variáveis de controle
	mouse_entrou = false;

};
//Ativando o botão
if (mouse_clicou)
{
	if (delay <= 0)
	{
		mouse_clicou = false;
		delay = delay_max;
		sns_clicar = false;
		acao();
	};
	image_index = 2;
	delay--;
};