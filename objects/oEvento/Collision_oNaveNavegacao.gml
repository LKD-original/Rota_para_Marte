if (other.velh == 0 and other.velv == 0)
{
	if (atalho)
	{
		instance_destroy();
	}
	else
	{
		if (estacao)
		{
			tem_estacao = true;
		}
		else
		{
			tem_texto = true;
		};
	};
};