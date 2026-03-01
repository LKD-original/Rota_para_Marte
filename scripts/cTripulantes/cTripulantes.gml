randomise();
global.tripulacao = [ [0, 0, 0, 0, 0], [0, 0, 0, 0, 0], [0, 0, 0, 0, 0], [0, 0, 0, 0, 0]];//Tripulantes na nave
global.identidade = 0;//Identidade única dos tripulantes
enum TRIP
{
	identidade,
	nome,
	retrato,
	poder,
	humor,
	total
};

enum PODERES
{
	nenhum,
	atk_rotativo,
	atk_duplo,
	atk_teleguiado,
	rpr_mecanico,
	rpr_drenador,
	rpr_pitstop,
	def_extra,
	def_espinho,
	def_rotativo,
	eng_cadencia,
	eng_motor,
	eng_dash
};
global.poder_desc =//Descrição dos poderes
[
	"Selecione um tripulante para ler sua descrição",
	"[c_red]canhão rotativo-[/] este tripulante é um [c_yellow]excelente atirador[/] e irá adicionar um canhão que gira [wave]360 graus [].",
	"[c_red]canhões extras-[/] este tripulante é um [c_yellow]maníaco por armas[/] e irá adicionar [wave]dois canhões[/] extras na nave.",
	"[c_red]míssel teleguiado-[/] este tripulante é um [c_yellow]caçador nato[/], adicionando um míssel [wave]que persegue os inimigos[/] na nave.",
	"[c_lime]mecânica-[/] este tripulante é um [c_yellow] mecânico experiente[/] [c_aqua]reparando[/] a nave [wave]após as batalhas[/].",
	"[c_lime]sucateamento-[/] este tripulante é um habilidoso[c_yellow] reciclador[/], usando as [wave]peças dos inimigos destruídos[/] para [c_aqua]reparar[/] a nave.",
	"[c_lime]pitstop-[/] este tripulante já [c_yellow]trabalhou em equipes de corridas[/] e consegue [c_aqua]reparar[/] rapidamente a nave [wave]durante a batalha[/].",
	"[c_fuchsia]blindagem extra-[/] este tripulante é um [c_yellow]habilidoso metalúrgico[/] e irá [wave]aumentar a vida máxima em 1[/] da nave que se [wave]regenera sozinha[/]",
	"[c_fuchsia]escudo elétrico-[/] este tripulante é um [c_yellow]eletricista inteligente[/] e irá criar um escudo elétrico que [c_red]dá dano[/] a [wave]inimigos que encostarem[/] nele.",
	"[c_fuchsia]escudo rotativo-[/] este tripulante é um [c_yellow]explorador espacial experiente[/] e irá levar consigo um escudo que [wave]gira ao redor da nave,[/] a protegendo.",
	"[c_orange]resfriamento melhorado-[/] este tripulante é um [c_yellow] engenheiro habilidoso[/] e irá fazer as armas da nave [wave]atirarem mais rápido[/].",
	"[c_orange]potência extra-[/] este tripulante é um [c_yellow]louco por velocidade[/] e irá [wave]aumentar a velocidade[/] da nave",
	"[c_orange]teleporte-[/] este tripulante é um[c_yellow] físico renomado[/] e consegue fazer a nave se [wave]teletransportar[/] a curtas distâncias."
];
#region Lista de nomes
//Masculinos
global.lista_nomes_m = ["José", "Ademir", "Adalberto", "Maurício", "Francelino"]
//Femininos
global.lista_nomes_f = ["Maria", "Lúcia", "Florinda", "Anastácia", "Joséfa"];
#endregion
function cria_tripulacao()
{
	var _inf = [],//Informações do tripulante
		_id = ++global.identidade,
		_gen = choose( 0, 1),//0 --- Homem, 1 --- Mulher
		_nome, _ret, 
		_poder = irandom_range( PODERES.atk_rotativo, PODERES.eng_dash);
	//Impedindo ter os mesmos poderes de tripulantes
	for (var _i = 0; _i < 4; _i++)
	{
		while( global.tripulacao[_i][TRIP.poder] == _poder)
		{
			_poder = irandom_range( PODERES.atk_rotativo, PODERES.eng_dash)
		};
	};
	if (_gen)//Mulher
	{
		_nome = global.lista_nomes_f[irandom( array_length( global.lista_nomes_f) - 1)];
		_ret = irandom_range( 13, 24);
	}
	else//Homem
	{
		_nome = global.lista_nomes_m[irandom( array_length( global.lista_nomes_m) - 1)];
		_ret = irandom_range( 1, 12);
	};
	array_push( _inf, _id, _nome, _ret, _poder, 3);
	return _inf;
};
//Debug
global.tripulacao[0] = cria_tripulacao();
global.tripulacao[1] = cria_tripulacao();
global.tripulacao[2] = cria_tripulacao();
global.tripulacao[3] = cria_tripulacao();

global.tripulacao[0][TRIP.humor] = 1;
global.tripulacao[1][TRIP.humor] = 1;
global.tripulacao[2][TRIP.humor] = 1;
global.tripulacao[3][TRIP.humor] = 1;