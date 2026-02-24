int_max = FPS * 5;//Intervalo entre as gerações
int = 0;
enum GERA
{
	nada,
	meteoritos_01,
	tamanho
};
gera_tipo = 0;
obj_gera = [];//Objetos a gerar
adm_de_geracao = function()
{
	//Aleatoriezando a próxima geração
	gera_tipo = irandom_range( 1, GERA.tamanho);
	switch( gera_tipo)
	{
		case GERA.nada:
			obj_gera = [];
		break;
		case GERA.meteoritos_01:
			obj_gera = [ [ oMeteoritoP,416,-96 ],[ oMeteoritoP,608,-288 ],[ oMeteoritoP,512,-448 ],[ oMeteoritoP,640,-544 ],[ oMeteoritoP,864,-480 ],[ oMeteoritoP,768,-736 ],[ oMeteoritoP,480,-800 ] ];
		break;
	};
};
gera_inimigo = function()
{
	for (var _i = 0; _i < array_length(obj_gera); _i++)
	{
		instance_create_layer( obj_gera[_i][1], obj_gera[_i][2], layer, obj_gera[_i][0]);
	};
};
adm_de_geracao();