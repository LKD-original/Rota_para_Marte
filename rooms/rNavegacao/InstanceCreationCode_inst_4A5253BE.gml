textos = [["Há um pequeno [c_orange]grupo de asteroides[/] logo a frente. Mostre suas habilidades [c_lime]esquivando deles.", "Entendido"]];
acao_a = function()
{
	global.fase_tipo = FASE.asteroide;
	transicao_de_fase_cria( gSaida, gEntrada, rNavinha, oCamera);
	oNaveNavegacao.vel = 0;
	instance_destroy();
};