//pause
if (global.pause)
{
	speed = 0;
	image_speed = 0;
	exit;
} else image_speed =1;


//changing tha alpha color based in the word
if ( global.word == "word2" )
	{
		image_alpha = 1;
	} else if ( global.word == "word1" )
	{
		image_alpha = 0;
	}


//follow the player
follow()

//damage
damage()

//sprite
var _h = lengthdir_x(speed, direction);

if (_h > 0) {
    image_xscale = 1;   // direita
}
else if (_h < 0) {
    image_xscale = -1;  // esquerda
}