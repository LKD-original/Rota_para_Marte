event_inherited();
maquina_de_estados = function()
{
	switch( estado)
	{
		case "parado": estado_parado(); break;
		case "morte": estado_morte( oMeteoritoP, 6, 3); break;
	}
};