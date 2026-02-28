event_inherited();
estado_morte = function( _destroco, _qtd, _min)
{
	tem_colisao = false;
	image_alpha -= .1;
	if (image_alpha <= .1) 
	{
		instance_destroy();
		repeat(clamp(irandom(_qtd), _min, _qtd))
		{
			var _inst = instance_create_layer( x, y, layer, _destroco);
			_inst.dir = irandom(359);
		};
	};
};
maquina_de_estados = function()
{
	switch( estado)
	{
		case "parado": estado_parado(); break;
		case "morte": estado_morte( oAsteroideP, 8, 4); break;
	}
};