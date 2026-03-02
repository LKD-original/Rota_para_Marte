textos = [["Nós fomos cercados e estamos sendo atacados!","Lutar com os inimigos."]];
acao_a = function()
{
	global.fase_tipo = FASE.ataque;
	transicao_de_fase_cria( gSaida, gEntrada, rNavinha, oCamera);
	oNaveNavegacao.vel = 0;
	instance_destroy();
};