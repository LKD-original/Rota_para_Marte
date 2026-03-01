textos = [["Há um pequeno grupo de asteroides logo a frente. Mostre suas habilidades esquivando deles.", "Entendido"]];
acao_a = function()
{
	global.pos[0] = x;
	global.pos[1] = y;
	global.fase_tipo = FASE.asteroide;
	transicao_de_fase_cria( gSaida, gEntrada, rNavinha, oCamera);
	instance_destroy();
};