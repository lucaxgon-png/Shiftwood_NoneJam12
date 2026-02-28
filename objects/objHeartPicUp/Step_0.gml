if (global.pause)exit;

//animação
image_xscale += 0.1
image_yscale = image_xscale

//subindo
hspeed = -1;
vspeed = -2;

//deixando ele transparente
image_alpha = lerp( image_alpha, 0, 0.2 )

if ( image_alpha <= 0.1 ) 
	{
		image_xscale = lerp( image_xscale, 1.5, 0.6);
		image_yscale = lerp( image_yscale, 1.5, 0.6);
		
		instance_destroy();	
	} 