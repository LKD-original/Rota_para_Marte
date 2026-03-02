sim = "não";
texto = "Tela cheia: " + sim;
acao = function()
{
	var _tela = window_get_fullscreen();
	window_set_fullscreen( !_tela);
	sim = !_tela ? "sim" : "não";
	texto = "Tela cheia: " + sim;
};