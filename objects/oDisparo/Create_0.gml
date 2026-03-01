colisores = oInimigoPai;
destruicao = function()//Me destruindo ao colidir com alguém
{
	var _col = instance_place( x, y, colisores)
	if ( _col and _col.tem_colisao)
	{
		_col.dano();
		//Destruindo o objeto
		instance_destroy();
	};
	//Saindo da room
	if (x < global.lados[0] or x > global.lados[1]) instance_destroy();
};