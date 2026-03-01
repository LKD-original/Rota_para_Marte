global.informacao = [];//É para
global.lados = [];//Os lados da fase, respectivamente esquerda e direita
global.nave_vida_max = 4;
global.nave_vida = global.nave_vida_max;//global.nave_vida_max;
global.fase_tipo = 0;//Determina o tipo de fase
enum FASE 
{
	asteroide,
	asteroide_grande,
	asteroide_misturado,
	frota_inimiga,
	guerra,
	ataque,
	perseguicao,
	boss
};
//Funções de save
global.nivel = 0;//Determina o nivel do jogador no mapa global(Spawna na estação)
global.pos = [ 64, 608]//Últimas posições da nave no mapa mundi
global.pos_respawn = [[ 64, 608]];//Posições para renascer
global.passado = [[],[]];//Últimas fases passadas, ajustada pelo nivel