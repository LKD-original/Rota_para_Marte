//Saída
if (layer_sequence_exists( seq_layer, saida))
{
	if (layer_sequence_is_finished( saida))
	{
		room_goto( destino);
		global.escurece_tela = true;
	};
};
//Entrada
if (cria_entrada)
{
	if (instance_exists( alvo))
	{
		alarm[1] = 1;
		cria_entrada = false;
	};
};