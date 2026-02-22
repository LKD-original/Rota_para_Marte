#region Menu
//Definindo a sala
for (var _i = 0; _i < array_length( menu_room); _i++)
{
	if (room == menu_room[_i])
	{
		menu_room_atual = _i;
		break;
	};
	if (_i == array_length( menu_room) - 1)//Não estou em uma sala menu
	{
		menu_room_atual = -1;
	};
};
if (menu_room_atual > -1)
{
	//Definido os controles
	os_controles();
	var _aumenta =  c_cima_press,
		_diminui = c_baixo_press,
	//Mudando a opção selecionada
		_sen = menu_sel_atual + (_diminui - _aumenta);//Sentido que está indo
	if (_sen >= array_length( menu_sel_max[menu_room_atual])) _sen = 0;//Se ficar muito alto
	if (_sen < 0) _sen = array_length( menu_sel_max[menu_room_atual]) - 1;//Se ficar negativo
	menu_sel_atual = _sen;//Aplicando as mudanças
	//Agindo conforme a opção atual
	menu_sel_acao();
};
#endregion
//Criando uma câmera
if (!instance_exists( oCamera))
{
	x = room_width / 2;
	y = room_height / 2;
	var _cam = instance_create_layer( x, y, layer, oCamera);
	_cam.alvo = id;
};
texto_adm();