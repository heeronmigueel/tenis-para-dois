#region MOvimento

	image_angle+= velocidade
	
	x += moviX * velocidade
	y += moviY * velocidade
	velocidade += 0.01
#endregion

#region Colisão
	//Colisão da tela
	if y <= 0 or y >= room_height{
		moviY *= -1
	}
	//Colisão com player
	ColisaoVerticalCima =	 place_meeting(x, y -10 , objPlayer1) or place_meeting(x, y -10 , objPlayer2)
	ColisaoVerticalBaixo = place_meeting(x, y +10 , objPlayer1) or place_meeting(x, y + 10 , objPlayer2)
	ColisaoHorizontalP1 = place_meeting(x -10, y, objPlayer1)
	ColisaoHorizontalP2 = place_meeting(x +10, y, objPlayer2)
	
	
	if ColisaoHorizontalP1{
		moviX = 1
	}
	if ColisaoHorizontalP2{
		moviX = -1
	}
	 if ColisaoVerticalCima{
		moviY = 1
	}
	if ColisaoVerticalBaixo{
		moviY = -1
	}
	
	
#endregion

#region pontos
	if x <= 0{
		global.pontosP2++
		instance_destroy()
	}
	
	if x >= room_width{
		global.pontosP1++
		instance_destroy()
	}
#endregion