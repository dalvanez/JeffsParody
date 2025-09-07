//Initialize question
global.atrophy+=0.5;
goober_lineup_on_bottom();
switch(question) {
	//Deep Cuts
	case 0:
		reward = 100;
		text = "How did Elouen misspell Dari's name drunkenly that one night?"
		answers = ["Daere","dairie","daerei","dareus"];
		correct = [2];
		color_background = colorset.darken;
		break;
	case 1:
		reward = 200;
		text = "What does Joe want me to make for him as furry art";
		answers = ["Anthro Incineroar Double Fisting Chili Dogs", "Anthro Growlithe Double Fisting Chili Dogs", "His rats gorging themselves on chili dogs", "The Rat Man Throwing Rats At A Bilbically Accurate Angel"];
		correct = [1];
		color_background = colorset.darken;
		break;
	case 2:
		reward = 300;
		text = "What elaborate bit did Dari do around Austin & Kaylas's wedding?";
		answers = ["Destroy the chair","Looking at his watch every few minutes","Feeding the group chat into an AI and sending the response","Putting small amounts of salt into Liam's drinks","Trying to have sex with Elouen & Park & Austin"];
		correct = [2];
		color_background = colorset.darken;
		break;
	case 3:
		reward = 400;
		text = "What bestows the ability to see that which one could consider inappropriate?";
		answers = ["The Lens of Truth","Chat GPT","Dari's Onlyfans","What is this? A magnifying glass for ants?!","The Trash Bag"];
		correct = [4];
		color_background = colorset.darken;
		break;
	case 4:
		reward = 500;
		text = "What is Dari's Full Name?";
		answers = ["Darius Caesar Alvanez","Darius Claudio Alvanez","Darius Israel Alvarez","Darius Cesar Alvanez","Dari :)","Darius Cesar Alvarez"];
		correct = [3];
		color_background = colorset.darken;
		break;
	case 5:	//I MISCOUNTED FUCK
		break;
	//Art & Sentimentals
	case 6:
		reward = 100;
		text = "What is the name of this painting, and who painted it?";
		answers = ["I'm Steve O, and this is my house, and I'm fucking sick of that fan by Steve O", "This Is Not A Pipe by Edouard Manet", "The Treachery of Images by Rene Magritte","A Miscellaneous Still Life by Giorgio de Chirico"];
		correct = [2];
		color_background = colorset.secondary;
		display_sprite = spr_rene;
		sprite_y = 765;
		break;
	case 7:
		reward = 200;
		text = "Which Monster Hunter Game was Dari's first one?";
		answers = ["Monster Hunter Tri","Monster Hunter 3 Ultimate","Monster Hunter 4 Ultimate","Monster Hunter: World","Monster Hunter Dos","Monster Hunter"];
		correct = [0];
		color_background = colorset.secondary;
		break;
	case 8:
		reward = 300;
		text = "What's the meaning of these \"\"lyrics\"\" Dari wrote?\nLittle bird come to me, little bird won't you sing...\nLittle bird don't you see, little bird I can't believe\nEvery song you sing, you stray further from God";
		answers = ["Darius FUCKING HATES BIRDS","Every thing we do is art, and in doing it for others, we lose touch with God","This is the opposite of NIN's 'Closer', \"you bring me closer to god\" and it sounded cool","Every substance we take, or \"songs\" we sing, takes away from us until we are hollow","People who gaslight and manipulate, lose their humanity"];
		correct = [4];
		color_background = colorset.secondary;
		break;
	case 9:
		reward = 400;
		text = "What do angels dream of?";
		answers = ["Gongaga","To protect heaven","Sepiroth","To be human","To defend their honor as a SOLDIER","Eating Dari out"];
		correct = [3];
		color_background = colorset.secondary;
		break;
	case 10:
		reward = 500;
		text = "\"ARE YOU STUPID? THE PAINT IS WHAT'S INSIDE\"\n\nWhere is this from?";
		answers = ["PUSH UR T3MPRR by femtanyl", "nyan (FUCK mix) by pisca", "GIRL HELL 1999 by femtanyl", "spiral2005 by psychoangel", "go fuck urself by pisca"];
		correct = [2];
		color_background = colorset.secondary;
		custom_music = mus_overdose;
		break;
	//Autism.
	case 11:
		reward = 100;
		text = "The son of Gwyn in Dark Souls is...";
		answers = ["Gwynevere","Gwyn II","Gwyndolin","Gwynian","Artorias"];
		correct = [2];
		color_background = colorset.tertiary;
		break;
	case 12:
		reward = 200;
		text = "What's the combo to make a lifepowder in Monster Hunter (old gen)?";
		answers = ["Herb + Blue Mushroom","Lifecrystals + Wyvern Claw","Lifecrystals + Catalyst","Godbug + Blue Mushroom"];
		correct = [1];
		color_background = colorset.tertiary;
		break;
	case 13:
		reward = 300;
		text = "Which is the name of the Baron in Barony?";
		answers = ["Herx","Von Kaiser","The Bloody Baron","Lucidius","The Baron"];
		correct = [0];
		color_background = colorset.tertiary;
		break;
	case 14:
		reward = 400;
		text = "Who is the main antagonist of Immortal Until?";
		answers = ["Fibi the Cat","Kismit the Fox","Kaz the Wolf","Junios The Betrayer"];
		correct = [1];
		color_background = colorset.tertiary;
		break;
	case 15:
		reward = 500;
		text = "What's a name for Dari's furry character";
		answers = ["Fluff the Magic Dragon","Azure","Rav","Dine Saar","Durviin","Kismet","Blue"];
		correct = [2, 4];
		color_background = colorset.tertiary;
		break;
	//THIS IS BULLSHIT
	case 16: //Gartic Phone
		reward = 100;
		activity = true;
		text = "Activity time! You've been looking at this screen too long!\nDari will post a link to Gartic Phone in chat, you can alt-tab to do it.\n\nTrust. :)"
		answers = [];
		time_limit = -1;
		custom_music = snd_silence;
		break;
	case 17:
		reward = 200;
		activity = true;
		text = "Activity time! You've been looking at this screen too long!\nDari will start a game of poker, last man standing wins!\nYou can alt-tab to do it.\n\nTrust. :)"
		answers = [];
		time_limit = -1;
		custom_music = snd_silence;
		break;
	case 18: //Tier List
		reward = 300;
		activity = true;
		text = "Activity time! You've been looking at this screen too long!\nDari will post an interesting link in chat, you can alt-tab to do it.\n\nTrust. :)"
		answers = [];
		time_limit = -1;
		custom_music = snd_silence;
		break;
	case 19: //Pong
		reward = 400;
		activity = true;
		text = "Activity time! You've been looking at this screen too long!\nDari will be holding a talent show. Do team leader, pick your most talented\nand make them do their bestest skill!\nYou can alt-tab to do it.\n\nTrust. :)"
		answers = [];
		time_limit = -1;
		custom_music = snd_silence;
		break;
	case 20:
		reward = 500;
		text = "What was the incident about?";
		global.atrophy+=200;
		answers = ["Zane","Zane","Zane\nZane","Zane\n\n\n   Zane","\n\n				Zane"];
		correct = [-1];
		color_background = c_dkgray;
		custom_music = snd_silence;
		break;
}

draw_set_font(fnt_question);
var _hq = string_height(string(text))+40;

for (var i = 0; i < array_length(answers); i++) {
	
	draw_set_font(fnt_answer);
	var _correct = false;
	var _text = string(i+1)+". "+answers[i];
	var _hpad = string_height(_text)+40;
	
	for (var j = 0; j < array_length(correct); j++) {
		if (i==correct[j]) _correct = true;
	}
	
	with instance_create_layer(20,_hq+(_hpad*(i+1)),"Instances",obj_quiz_answer) {
		question = i;
		correct = _correct;
		button_text = _text;
	}
	if (question==20) with (obj_quiz_answer) locked = true;
}

if audio_exists(custom_music) {
	if audio_is_playing(global.music) audio_stop_sound(global.music);
	global.music = audio_play_sound(custom_music,100,true);
} else audio_music();

alarm[0] = -1;