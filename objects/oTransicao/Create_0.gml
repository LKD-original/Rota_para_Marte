//Espera o alvo existir para agir
alvo = oCameraTemplate;
//Me tornando persistente
persistent = true;
//As sequences de saída e entrada
saida = noone;
entrada = noone;
destino = noone;
//Pegando a duracao
saida_dur = layer_sequence_get_length( saida);
entrada_dur = layer_sequence_get_length( entrada);
//Para definir quando eu devo criar a transicao de entrada
cria_entrada = false;
//Criando a camada de transição se ela não existe
seq_layer = "";
//Criando a layer na tela mais a frente
if (!layer_exists("TransicaoDeFase"))
{
	seq_layer = layer_create( -100, "TransicaoDeFase");
};
//Delay inicial
alarm[0] = 1;