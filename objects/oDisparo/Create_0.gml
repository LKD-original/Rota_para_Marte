colisores = oInimigoPai;
destruicao = function()//Me destruindo ao colidir com alguém
{
	var _col = instance_place( x, y, colisores)
	if ( _col and _col.estado != "morte")
	{
		_col.dano();
		//Destruindo o objeto
		instance_destroy();
	};
};