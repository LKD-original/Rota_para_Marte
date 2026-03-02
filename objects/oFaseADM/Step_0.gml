//if (keyboard_check_pressed( vk_enter)) show_error( global.informacao, false);
//fase_tempo = fase_tempo_max;
//qtd_inimigos_mortos = 0;
if (int <= 0 and !obj_concluido)
{
	adm_de_geracao();
	gera_inimigo();
	int = int_max;
};
int--;
if (global.nave_vida > 0)
{
	switch(fase_obj)
	{
		case 0:
			fase_tempo--;
			if (fase_tempo <= 0) obj_concluido = true;
		break;
		case 1:
			if (qtd_inimigos_mortos >= mortos_alvo)	obj_concluido = true;
			if (instance_number( oInimigoPai) > 10) int = int_max;
		break;
		case 2:
			fase_tempo--;
			if (fase_tempo <= 0 or qtd_inimigos_mortos >= mortos_alvo) obj_concluido = true;
		break
	};
}
else
{
	fim_de_jogo();
};
if (obj_concluido)
{
	if (oNaveFase.estado != "morte")
	{
		oNaveFase.estado = "animacao";
		oNaveFase.chegada_temp = FPS * 2;
	};
	transicao_de_fase_cria( gSaida, gEntrada, rNavegacao, oCamera);
};

