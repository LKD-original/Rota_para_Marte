if (tem_texto)
{
	texto_adm();
	tem_texto = false;
};
if (tem_estacao)
{
	estacao_adm();
	show_debug_message( string(est_tripulantes) + " | " + string( global.tripulacao));
};
os_controles();