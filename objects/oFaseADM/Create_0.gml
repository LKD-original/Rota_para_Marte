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
	gera_tipo = 1;//irandom_range( 1, GERA.tamanho);
	switch( gera_tipo)
	{
		case GERA.nada:
			obj_gera = [];
		break;
		case GERA.meteoritos_01:
			obj_gera = [ [ oMeteoritoM,416,-96 ],[ oMeteoritoM,608,-288 ],[ oMeteoritoM,512,-448 ],[ oMeteoritoM,640,-544 ],[ oMeteoritoM,864,-480 ],[ oMeteoritoM,768,-736 ],[ oMeteoritoM,480,-800 ] ];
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