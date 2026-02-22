function fx_screenshake( _shake)//Só funciona se houver câmera
{
	var _inst = instance_create_layer( 0, 0, layer, oScreenShake);	
	_inst.shake = _shake;
};