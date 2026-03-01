if (oNaveFase.inv_temp > 0 or cura_delay > 0)//Resetando a contagem
{
	mortes = 0;
	cura_delay--;
};
if (cura_delay <= 0)//Se não estiver carregando, eu conto
{
	if (mortes >= mortes_max) 
	{
		global.nave_vida = clamp( global.nave_vida + 1, 0, global.nave_vida_max);
		cura_delay = cura_delay_max;
	};
};