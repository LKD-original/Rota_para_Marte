if (instance_exists( oCamera))
{
	var _txt = scribble( txt),
	
	_txt.starting_format( "fTextoTeste", c_yellow);
	_txt.align( fa_center, fa_middle);
	_txt.blend( c_yellow, 1);
	_txt.draw( oCamera.x, oCamera.y);
};