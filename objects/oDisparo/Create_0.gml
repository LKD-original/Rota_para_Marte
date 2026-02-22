colisores = oInimigoPai
destruicao = function()//Me destruindo ao colidir com alguém
{
	var _col = instance_place( x, y, colisores)
	if ( _col)
	{
		//Agindo conforme casos específicos
		if (_col.object_index == oInimigoPai) _col.dano();
		//Destruindo o objeto
		instance_destroy();
	};
};