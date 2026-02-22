alvo = noone;//Quem a câmera vai seguir
//Criando variáveis do alvo (recomendável não mexer aqui)
alvo_x = 0;//Deslocamento em relação ao X do alvo
alvo_y = 0;//Deslocamento em relação ao Y do alvo
//Aceleração
pode_acel = false;//Se a câmera tem aceleração e desaceleração
acel = .1;//Aceleração da câmera em porcentagem
//Distância
dist_x = 0;//Distância do mínima até agir
dist_y = 0;//Distância do mínima até agir
x_ant = x;//Para identificar se estou parado
y_ant = y;//Para identificar se estou parado
seguir_x = true;//Se a câmera segue o alvo ou não
seguir_y = true;//Se a câmera segue o alvo ou não
if (instance_exists( alvo))
{
	alvo_x = 0;//Deslocamento em relação ao X do alvo
	alvo_y = 0;//Deslocamento em relação ao Y do alvo
	x = alvo.x + alvo_x;
	y = alvo.y + alvo_y;
};