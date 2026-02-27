int_pdr = FPS * 5;//Intervalo padrão entre as gerações
int_max = FPS * 5;//Intervalo entre as gerações
int = 0;
inst_det = function( _inst) {};//Detalhes específicos de uma função
enum GERA
{
	nada,
	asteroide_01,
	asteroide_02,
	asteroide_03,
	asteroide_04,
	asteroide_05,
	asteroide_06,
	asteroide_07,
	asteroide_08,
	asteroide_09,
	asteroide_10,
	tamanho
};
gera_tipo = 0;
obj_gera = [];//Objetos a gerar
adm_de_geracao = function()
{
	//Aleatoriezando a próxima geração
	gera_tipo = irandom_range( 1, GERA.tamanho - 1);
	inst_det = function( _inst) {};
	switch( gera_tipo)
	{
		case GERA.nada:
			obj_gera = [];
			int_max = int_pdr
		break;
		#region Asteróides
		case GERA.asteroide_01:
			obj_gera = [ [ oAsteroideM,448,-32 ] ];
			int_max = FPS * 1;
		break;
		case GERA.asteroide_02:
			obj_gera = [ [ oAsteroideM,544,-32 ] ];
			int_max = FPS * 1;
		break;
		case GERA.asteroide_03:
			obj_gera = [ [ oAsteroideM,640,-32 ] ];
			int_max = FPS * 1;
		break;
		case GERA.asteroide_04:
			obj_gera = [ [ oAsteroideM,736,-32 ] ];
			int_max = FPS * 1;
		break;
		case GERA.asteroide_05:
			obj_gera = [ [ oAsteroideM,832,-32 ] ];
			int_max = FPS * 1;
		break
		case GERA.asteroide_06:
			obj_gera = [ [ oAsteroideM,448,-96 ],[ oAsteroideM,544,-96 ],[ oAsteroideM,832,-96 ],[ oAsteroideM,736,-96 ],[ oAsteroideM,640,-352 ] ]
			int_max = FPS * 3;
		break;
		case GERA.asteroide_07:
			obj_gera = [ [ oAsteroideM,448,-352 ],[ oAsteroideM,544,-288 ],[ oAsteroideM,832,-96 ],[ oAsteroideM,736,-160 ],[ oAsteroideM,640,-224 ] ];
			int_max = FPS * 2;
		break;
		case GERA.asteroide_08:
			obj_gera = [ [ oAsteroideM,448,-96 ],[ oAsteroideM,544,-160 ],[ oAsteroideM,832,-352 ],[ oAsteroideM,736,-288 ],[ oAsteroideM,640,-224 ] ]
			int_max = FPS * 2;
		break;
		case GERA.asteroide_09:
			obj_gera = [ [ oAsteroideM,544,-96 ],[ oAsteroideM,544,-192 ],[ oAsteroideM,832,-96 ],[ oAsteroideM,736,-192 ],[ oAsteroideM,736,-96 ],[ oAsteroideM,832,-192 ],[ oAsteroideM,448,-96 ],[ oAsteroideM,448,-192 ],[ oAsteroideM,544,-288 ],[ oAsteroideM,736,-288 ],[ oAsteroideM,736,-384 ],[ oAsteroideM,832,-288 ],[ oAsteroideM,832,-384 ],[ oAsteroideM,544,-384 ],[ oAsteroideM,448,-288 ],[ oAsteroideM,448,-384 ] ]
			int_max = FPS * 3;
		break;
		case GERA.asteroide_10:
			obj_gera = [ [ oAsteroideM,640,-96 ],[ oAsteroideM,640,-192 ],[ oAsteroideM,640,-288 ],[ oAsteroideM,640,-384 ],[ oAsteroideM,736,-192 ],[ oAsteroideM,544,-192 ],[ oAsteroideM,544,-288 ],[ oAsteroideM,544,-384 ],[ oAsteroideM,736,-288 ],[ oAsteroideM,736,-384 ],[ oAsteroideM,832,-384 ],[ oAsteroideM,448,-384 ] ];
			int_max = FPS * 3.5;
		break;
		#endregion
	};
};
gera_inimigo = function()
{
	for (var _i = 0; _i < array_length(obj_gera); _i++)
	{
		instance_create_layer( obj_gera[_i][1], obj_gera[_i][2], "Inimigos", obj_gera[_i][0]);
		inst_det = function( _inst) {};
	};
};
adm_de_geracao();