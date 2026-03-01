if (off_temp <= 0 and other.estado != "morte" and !other.tem_colisao) 
{
	other.dano();
	off_temp = off_temp_max;
};