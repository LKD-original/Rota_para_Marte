//Funcionalidade
delay = delay_max;
mouse = false;//Se o mouse está em cima ou não
mouse_entrou = false;//Verifica quando o mouse entrou
mouse_clicou = false;//Se o mouse clicou
acao = function()//O que o botão vai fazer
{
	
};
//Efeito Stretch N' Squash
fx_create_stretch_and_squash();
efeito_sns = false;//Determina se haverá o efeito de Stretch and Squash
sns_permancer = false;//Determina se o objeto continua esticado ao ser selecionado (não clicado)
sns_clicar = false;//Variável de controle para o clique
//Texto
cores = [c_black, c_orange];//Seleciona as cores de acordo com o frame do sprite
cor_sel = c_aqua;//Se diferente de noone, quando clicar o texto mudará para essa cor
txt_fx_scale = false;//Se o texto estica com o botão ou não (Só fuciona se houver stretch and squash