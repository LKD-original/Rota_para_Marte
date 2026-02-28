global.informacao = [];//É para
global.lados = [];//Os lados da fase, respectivamente esquerda e direita
global.fase_tipo = -1;//Determina o tipo de fase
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