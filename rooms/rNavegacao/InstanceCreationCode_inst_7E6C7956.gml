textos = [["[rainbow]Meus parabens![/] Você realmente conseguiu sobreviver! Agora vamos tentar num nível um pouquinho mais desafiador: \n[c_red][shake]asteroides gigantes!", "Eita nós..."]];
acao_a = function()
{
	global.fase_tipo = FASE.asteroide_grande;
	transicao_de_fase_cria( gSaida, gEntrada, rNavinha, oCamera);
	oNaveNavegacao.vel = 0;
	instance_destroy();
};