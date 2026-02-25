int_max = FPS * 5.5;//Intervalo entre as gerações
teste = 0;
int = 0;
enum GERA
{
	nada,
	meteoritos_01,
	meteoritos_02,
	meteoritos_03,
	meteoritos_04,
	meteoritos_05,
	tamanho
};
gera_tipo = 0;
obj_gera = [];//Objetos a gerar
adm_de_geracao = function()
{
	//Aleatoriezando a próxima geração
	gera_tipo = 5//irandom_range( 1, GERA.tamanho - 1);
	switch( gera_tipo)
	{
		case GERA.nada:
			obj_gera = [];
		break;
		case GERA.meteoritos_01:
			obj_gera = [ [ oAsteroideM,416,-96 ],[ oAsteroideM,512,-96 ],[ oAsteroideM,608,-96 ],[ oAsteroideM,864,-352 ],[ oAsteroideM,768,-352 ],[ oAsteroideM,672,-352 ],[ oAsteroideM,416,-608 ],[ oAsteroideM,512,-608 ],[ oAsteroideM,608,-608 ],[ oAsteroideM,704,-608 ],[ oAsteroideM,800,-608 ],[ oAsteroideM,864,-864 ],[ oAsteroideM,768,-864 ],[ oAsteroideM,512,-864 ],[ oAsteroideM,416,-864 ],[ oAsteroideM,672,-1120 ],[ oAsteroideM,608,-1120 ] ];
		break;
		case GERA.meteoritos_02:
			obj_gera = [ [ oAsteroideM,416,-96 ],[ oAsteroideM,480,-160 ],[ oAsteroideM,864,-96 ],[ oAsteroideM,800,-160 ],[ oAsteroideM,736,-224 ],[ oAsteroideM,544,-224 ],[ oAsteroideM,544,-320 ],[ oAsteroideM,736,-320 ],[ oAsteroideM,608,-576 ],[ oAsteroideM,672,-576 ],[ oAsteroideM,544,-640 ],[ oAsteroideM,480,-704 ],[ oAsteroideM,736,-640 ],[ oAsteroideM,800,-704 ],[ oAsteroideM,864,-992 ],[ oAsteroideM,768,-992 ],[ oAsteroideM,416,-992 ],[ oAsteroideM,512,-992 ] ];
		break;
		case GERA.meteoritos_03:
			obj_gera = [ [ oAsteroideM,640,-96 ],[ oAsteroideM,736,-320 ],[ oAsteroideM,480,-224 ],[ oAsteroideM,864,-544 ],[ oAsteroideM,576,-640 ],[ oAsteroideM,448,-512 ],[ oAsteroideM,736,-608 ],[ oAsteroideM,448,-960 ],[ oAsteroideM,672,-864 ],[ oAsteroideM,864,-1024 ],[ oAsteroideM,768,-1056 ],[ oAsteroideM,416,-1184 ],[ oAsteroideM,512,-1248 ],[ oAsteroideM,640,-1248 ],[ oAsteroideM,864,-1312 ] ]
		break;
		case GERA.meteoritos_04:
			obj_gera = [ [ oAsteroideM,608,-96 ],[ oAsteroideM,704,-160 ],[ oAsteroideM,800,-224 ],[ oAsteroideM,800,-416 ],[ oAsteroideM,704,-416 ],[ oAsteroideM,608,-416 ],[ oAsteroideM,512,-416 ],[ oAsteroideM,416,-416 ],[ oAsteroideM,864,-800 ],[ oAsteroideM,800,-800 ],[ oAsteroideM,704,-800 ],[ oAsteroideM,576,-800 ],[ oAsteroideM,480,-800 ],[ oAsteroideM,416,-800 ],[ oAsteroideM,640,-800 ],[ oAsteroideM,416,-1056 ],[ oAsteroideM,480,-1120 ],[ oAsteroideM,544,-1184 ],[ oAsteroideM,864,-1056 ],[ oAsteroideM,800,-1120 ],[ oAsteroideM,736,-1184 ] ];
		break;
		case GERA.meteoritos_05:
			obj_gera = [ [ oAsteroideM,608,-96 ],[ oAsteroideM,704,-160 ],[ oAsteroideM,800,-224 ],[ oAsteroideM,800,-416 ],[ oAsteroideM,704,-416 ],[ oAsteroideM,608,-416 ],[ oAsteroideM,512,-416 ],[ oAsteroideM,416,-416 ],[ oAsteroideM,864,-800 ],[ oAsteroideM,800,-800 ],[ oAsteroideM,704,-800 ],[ oAsteroideM,576,-800 ],[ oAsteroideM,480,-800 ],[ oAsteroideM,416,-800 ],[ oAsteroideM,640,-800 ],[ oAsteroideM,416,-1056 ],[ oAsteroideM,480,-1120 ],[ oAsteroideM,544,-1184 ],[ oAsteroideM,864,-1056 ],[ oAsteroideM,800,-1120 ],[ oAsteroideM,736,-1184 ] ];
		break
	};
};
gera_inimigo = function()
{
	for (var _i = 0; _i < array_length(obj_gera); _i++)
	{
		instance_create_layer( obj_gera[_i][1], obj_gera[_i][2], "Inimigos", obj_gera[_i][0]);
	};
};
adm_de_geracao();