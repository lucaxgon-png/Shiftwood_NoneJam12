//sound
//para outros
audio_stop_all();

//toca
audio_play_sound(sndRuins, 1, 1);

//troca de room
global.destino = RoomMenu;
layer_sequence_create("transicao", 0, 0, toBlack);
