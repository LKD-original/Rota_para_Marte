global.tripulacao = [ ["Marquinho", 12, 3, 0], ["Marcão", 2, 3, 0], [0, 0, 0, 0], [0, 0, 0, 0]];//Tripulantes na nave
enum TRIP
{
	nome,
	retrato,
	poder,
	humor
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
	array_push( _inf, _nome, _ret, _poder, 3);
	return _inf;
};