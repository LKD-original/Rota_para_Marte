event_inherited();
maquina_de_estados = function()
{
	switch( estado)
	{
		case "parado": estado_parado(); break;
		case "morte": estado_morte( oAsteroideP, 12, 6); break;
	}
};