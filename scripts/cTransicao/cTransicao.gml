//Criando a transição de fases (O ideal é a sequence possuir o dobro do tamanho da view)
function transicao_de_fase_cria( _saida, _entrada, _destino, _alvo)
{
	var _x = 0,
		_y = 0;
	if (instance_exists( _alvo))
	{
		_x = _alvo.x;
		_y = _alvo.y;
	};
	if (instance_number( oTransicao) > 0) exit;
	var _trans = instance_create_depth( 0, 0, 0, oTransicao);
	_trans.saida = _saida;
	_trans.entrada = _entrada;
	_trans.destino = _destino;
};
global.escurece_tela = false;//Escurece a tela durante a transição
//Escurece a tela (Isso fica a frente de tudo na gui)
function desenha_escurecer_GUI()
{
	if (global.escurece_tela)
	{
	    var _larg = view_get_wport(0);
	    var _alt  = view_get_hport(0);
	    draw_set_color(c_black);
	    draw_rectangle(0, 0, _larg, _alt, false);
	    draw_set_color(-1);
	};
};