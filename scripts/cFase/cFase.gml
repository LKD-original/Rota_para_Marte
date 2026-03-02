global.informacao = [];//É para
global.lados = [];//Os lados da fase, respectivamente esquerda e direita
global.nave_vida_max = 4;
global.nave_vida = global.nave_vida_max;//global.nave_vida_max;
global.fase_tipo = 0;//Determina o tipo de fase
enum FASE 
{
	asteroide,
	asteroide_grande,
	frota_inimiga,
	ataque,
	perseguicao
};
//Funções de save
global.nivel = 1;//Determina o nivel do jogador no mapa global(Spawna na estação)
global.pos = [ 96, 608]//Últimas posições da nave no mapa mundi
global.pos_respawn = [[ 96, 608]];//Posições para renascer
global.passado = [[],[]];//Últimas fases passadas, ajustada pelo nivel