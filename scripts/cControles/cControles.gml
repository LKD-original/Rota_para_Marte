//Use no create para criar as variáveis e no step para verificar constantemente (adicione ou altere os controles livremente)
function os_controles()
{
	//Cima
	c_cima = keyboard_check( ord("W")) or keyboard_check( vk_up);
	c_cima_press = keyboard_check_pressed( ord("W")) or keyboard_check_pressed( vk_up);
	c_cima_solto = keyboard_check_released( ord("W")) or keyboard_check_released( vk_up);
	//Baixo
	c_baixo = keyboard_check( ord("S")) or keyboard_check( vk_down);
	c_baixo_press = keyboard_check_pressed( ord("S")) or keyboard_check_pressed( vk_down);
	c_baixo_solto = keyboard_check_released( ord("S")) or keyboard_check_released( vk_down);
	//Direita
	c_direita = keyboard_check( ord("D")) or keyboard_check( vk_right);
	c_direita_press = keyboard_check_pressed( ord("D")) or keyboard_check_pressed( vk_right);
	c_direita_solto = keyboard_check_released( ord("D")) or keyboard_check_released( vk_right);
	//Esquerda
	c_esquerda = keyboard_check( ord("A")) or keyboard_check( vk_left);
	c_esquerda_press = keyboard_check_pressed( ord("A")) or keyboard_check_pressed( vk_left);
	c_esquerda_solto = keyboard_check_released( ord("A")) or keyboard_check_released( vk_left);
	//Confirmar
	c_confirmar = keyboard_check( ord("J")) or keyboard_check( ord("Z")) or mouse_check_button( mb_left);
	c_confirmar_press = keyboard_check_pressed( ord("J")) or keyboard_check_pressed( ord("Z")) or mouse_check_button_pressed( mb_left);
	c_confirmar_solto = keyboard_check_released( ord("J")) or keyboard_check_released( ord("Z")) or mouse_check_button_released( mb_left);
	//Recusar
	c_recusar = keyboard_check( ord("K")) or keyboard_check( ord("X")) or mouse_check_button( mb_right);
	c_recusar_press = keyboard_check_pressed( ord("K")) or keyboard_check_pressed( ord("X")) or mouse_check_button_pressed( mb_left);
	c_recusar_solto = keyboard_check_released( ord("K")) or keyboard_check_released( ord("X")) or mouse_check_button_released( mb_left);
}