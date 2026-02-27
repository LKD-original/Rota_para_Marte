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
	
};
#region Lista de nomes
//Masculinos
global.lista_nomes_m = ["José", "Ademir", "Adalberto", "Maurício", "Francelino"]
//Femininos
global.lista_nomes_f = ["Maria", "Lúcia", "Florinda", "Anastácia", "Joséfa"];
#endregion
function cria_tripulacao()
{
	var _inf = [],//Informações do tripulante
		_id = global.identidade++,
		_gen = choose( 0, 1),//0 --- Homem, 1 --- Mulher
		_nome, _ret, _poder;
	if (_gen)//Mulher
	{
		_nome = global.lista_nomes_f[irandom( array_length( global.lista_nomes_f) - 1)];
		_ret = irandom_range( 13, 24);
		_poder = 0;
	}
	else//Homem
	{
		_nome = global.lista_nomes_m[irandom( array_length( global.lista_nomes_m) - 1)];
		_ret = irandom_range( 1, 12);
		_poder = 0;
	};
	array_push( _inf, _id, _nome, _ret, _poder, 3);
	return _inf;
};
//Debug
global.tripulacao[0] = cria_tripulacao();
global.tripulacao[1] = cria_tripulacao();