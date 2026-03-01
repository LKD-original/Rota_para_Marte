//Verificando se estou na room
if ((x > global.lados[0] and x < global.lados[1]) and
	(y > 0 and y < room_height))
{
	oFaseADM.qtd_inimigos_mortos++;
	if (instance_exists( oNaveSucata)) oNaveSucata.mortes++;
}