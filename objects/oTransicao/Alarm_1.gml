/// @description Acabando a sequência
//Pegando a posição da câmera para criar a transição no local correto
var _cam_x = camera_get_view_x(view_camera[0]);
var _cam_y = camera_get_view_y(view_camera[0]);
//Criando a layer
if (!layer_exists("TransicaoDeFase"))
{
	seq_layer = layer_create(-100, "TransicaoDeFase");    
};
//Criando a sequence de saída
entrada = layer_sequence_create( seq_layer, _cam_x, _cam_y, entrada);
global.escurece_tela = false;