//pause
if (global.pause) 
{	
	speed = 0;
	exit;
} else speed = 2;

//limite room
if ( x >=  529 or x <= -16)
	{
		instance_destroy();
	}
	
if ( y <= -10 or y >= 301 )
	{
		instance_destroy();
	}
	
