textos = [["Nós iremos passar por um exército inimigo! É bom todos se prepararem.", "Passar pelo frota."]];
acao_a = function()
{
	global.fase_tipo = FASE.frota_inimiga;
	transicao_de_fase_cria( gSaida, gEntrada, rNavinha, oCamera);
	oNaveNavegacao.vel = 0;
	instance_destroy();
};