if (int <= 0)
{
	adm_de_geracao();
	gera_inimigo();
	int = int_max;
	int *= .8;
};
int--;

if (keyboard_check_pressed( vk_enter)) show_error( global.informacao, false);