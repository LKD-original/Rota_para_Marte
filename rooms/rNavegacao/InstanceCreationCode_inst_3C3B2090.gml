textos = [["Tem algumas naves inimigas passando pela região. Vamos nos apressar e evitar combate.","Fugir dos inimigos."]];
acao_a = function()
{
	global.fase_tipo = FASE.frota_inimiga;
	transicao_de_fase_cria( gSaida, gEntrada, rNavinha, oCamera);
	oNaveNavegacao.vel = 0;
	instance_destroy();
};