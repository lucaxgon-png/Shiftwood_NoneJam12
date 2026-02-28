//screen shake
 function screenShake( _treme = 0 )
 {
	//checando se o objScreenShake existe
	if (instance_exists(objScreenShake))
	{
		//acessando o screen shake
		with(objScreenShake)
		{
			if ( _treme > treme )
			{
				treme = _treme;
			}

		}
	}
 }
 
 
//troca de rooms
function mudaRoom()
{
	room_goto(global.destino);
}

global.destino = RoomPartida;