function atrophy_struct() constructor{
	ax = 0;		//x pos
	ay = 0;		//y
	axs = 1;	//xscale
	ays = 1;	//yscale
	as = 1;		//speed
};

function atrophy_random_text() {
	var _rand = irandom_range(0,15);
	if (global.atrophy > atrophy_threshold*2.25) {	//Game MGamame AGAme GAme Game agame game game gaem
		switch(_rand) {
			case 0:
				return "Jeff's Parody would have not been possible without the support of the games Fortnite, Destiny 2, The Game, Dark Souls 3: Game of the Year Edition, Monster Hunter: World, Baldur's Gate II: Definitive Edition, Game of Thrones: Dragon Dating Sim, Antechamber, Minecraft: The Movie: The Game";
			case 1:
				return "Stop playing the GAME";
			case 2:
				return "How could you forget Zane";
			case 3:
				return "sorry about the fucking incident";
			case 4:
				return "Don't show memes to the driver, retard";
			case 5:
				return "Car crash";
			case 6:
				return "He can't drive, don't distract him with GAMES";
			case 7:
				return "I forgive you";
			case 8:
			case 9:
				return "hey buddy, sorry about the fucking incident. hope that's not why u haven't been replying or whatever. but year if ur still not into talking that's chill ig\nhave fun celebrating your special day with ur family";
			case 10:
				return "If it mattered to them they wouldn't have made an excuse";
			case 11:
				return "Here we are GAMING it up again GAMER style playing this GAME together";
			case 12:
				return "This isn't some GAME, ok? Can't you see?";
			case 13:
				return "You can't wake up if you don't fall asleep";
			case 14:
				return "When did you forget?";
			default:
				return "Game Game Game";
		};
	} else {									//This will make sense!
		switch(_rand) {
			case 0:
				return "You lost the game";
			case 1:
				return "I DID ANAL WITH DARI?";
			case 2:
				return "Sorry about the FUCKING INCIDENT";
			case 3:
				return "Why are we fighting over all the apples?";
			case 4:
				return "I got quickscoped by my fucking pastor";
			case 5:
				return "If it mattered to them, they wouldn't have made an excuse";
			case 6:
				return "OOF I sat on my keys";
			case 7:
				return "I don't blame you";
			case 8:
				return "Heart and soul is bought and sold, as good as gold in the business of emotion";
			case 9:
				return "Those memes shown in the car were pretty funny";
			case 10:
				return "Oh and my love\nDid I mistake you for a sign from God?\nOr are you really here to cast me off?\nOr maybe just to turn me on";
			case 11:
				return "The trash bag allows you to see some VERY inappropriate things, Ivan";
			case 12:
				return "Honestly I'd ask the same thing to you.\nI mean, I never really thought much about\n\nhow\nor\n\nwhat\nI think about you, but when I think about it now\nyou're a great guy\nthat I see as a bit of a role model.";
			case 13:
				return "It's nothing to sneeze at.";
			case 14:
				return "So yeah, you're gay.";
			default:
				return "On bacon ☻";
		}
	}
};