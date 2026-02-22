function fx_create_stretch_and_squash()//Usada para criar as variáveis do efeito
{
	fx_sns_xscale = 1;
	fx_sns_yscale = 1;
};
///@function fx_stretch_and_squash( x_scale [se negativo; será 1], y_scale[se negativo; será 1], [amount], instanc)
function fx_stretch_and_squash( _x = 1, _y = 1, _amount = .1, _inst = self)
{
	if (_x >= 0 and _y >= 0)
	{
		_inst.fx_sns_xscale = lerp( _inst.fx_sns_xscale, _x, _amount);
		_inst.fx_sns_yscale = lerp( _inst.fx_sns_yscale, _y, _amount);
	}
	else
	{
		_inst.fx_sns_xscale = lerp( _inst.fx_sns_xscale, 1, _amount);
		_inst.fx_sns_yscale = lerp( _inst.fx_sns_yscale, 1, _amount);
	};
};