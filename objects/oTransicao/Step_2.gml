///@description Movendo as sequências
if (layer_sequence_exists( seq_layer, saida))//Posicionando a sequência
{
	var _cam_x = camera_get_view_x(view_camera[0]);
	var _cam_y = camera_get_view_y(view_camera[0]);
	layer_sequence_x( saida, _cam_x);
	layer_sequence_y( saida, _cam_y);
	
};
if (layer_sequence_exists( seq_layer, entrada))
{
	if (layer_sequence_is_finished( entrada))
	{
		layer_destroy( seq_layer);
		instance_destroy();
	};
	//Movendo a câmera
	var _cam_x = camera_get_view_x(view_camera[0]);
	var _cam_y = camera_get_view_y(view_camera[0]);
	layer_sequence_x( entrada, _cam_x);
	layer_sequence_y( entrada, _cam_y);
};