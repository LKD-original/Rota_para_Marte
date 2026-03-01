os_controles()
if (oNaveFase.velh == 0 and oNaveFase.velv == 0 
	and oNaveFase.estado = "normal" and global.nave_vida < global.nave_vida_max
	and !c_confirmar)
{
	if (cura_delay <= 0)
	{
		stop_temp++;
		if (stop_temp >= stop_temp_max) 
		{
			global.nave_vida = clamp( global.nave_vida + 1, 0, global.nave_vida_max);
			stop_temp = 0;
			cura_delay = cura_delay_max;
		};
	};
}
else
{
	stop_temp = 0;
};
if (cura_delay > 0) cura_delay--;
alpha = lerp( alpha, stop_temp/stop_temp_max, .05);