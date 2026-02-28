//pause
if (global.pause) exit;

//changing the word
	if ( keyboard_check_pressed(ord("E")))
	{
		if ( global.word == "word1" )
			{ 
				global.word = "word2";
			} else 
			{
				global.word = "word1";
			}
	}