if (delay_inicial > 0)
{
	delay_inicial--;
	exit;
};
if (temp > temp_max) temp = temp_max;//Limitando
temp--;
y -= vel;
if (temp <= 0) instance_destroy();