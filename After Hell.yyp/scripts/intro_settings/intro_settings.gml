///intro_settings
/*Settings for the intro (transition) rooms shown before each match. oIntro looks up its entry by the name of
the room it is placed in, so every transition room uses the same oIntro object.
Each entry has:
	target: the room the intro leads to
	text: the level title and description that types out ("\n" starts a new line)
	camX: where the intro camera starts (*it pans to the left from here)
	camY: the intro camera's y position*/

global.introSettings = {
	rm_TM0: {
		target: rm_Tutorial_Level,
		text: "- Tutorial Level -\nLearn the basics of survival and prepare yourself for the horrors ahead.",
		camX: 1664,
		camY: 256
	},
	rm_TM1: {
		target: rm_House_Level,
		text: "- House -\nA lonely house stands against the emerging forces. Hold your ground to survive.",
		camX: 1280,
		camY: 360
	},
	rm_TM2: {
		target: rm_Facility_Level,
		text: "- Facility -\nAn abandoned research site hums with forgotten experiments and restless echoes. Something here still stirs.",
		camX: 1280,
		camY: 600
	},
	rm_TM3: {
		target: rm_Temple_Level,
		text: "- Temple -\nLost ruins whisper of ancient powers best left undisturbed. Something watches from within the shadows.",
		camX: 1280,
		camY: 528
	},
	rm_TM4: {
		target: rm_Overlook_Level,
		text: "- Overlook -\nA snowbound hotel frozen in time. Its halls remember too much, and its silence hides a deeper madness.",
		camX: 1280,
		camY: 752
	},
	rm_TM5: {
		target: rm_Island_Level,
		text: "- Island -\nTrapped on a forsaken island, you must endure the horrors that rise with each passing wave.",
		camX: 3200,
		camY: 620
	},
	rm_TM6: {
		target: rm_Casino_Level,
		text: "- Casino -\nLuck fades fast beneath flickering lights. Every corner hides a losing hand.",
		camX: 1536,
		camY: 848
	},
	rm_TM7: {
		target: rm_Labyrinth_Level,
		text: "- Labyrinth -\nA quiet garden maze, leading only deeper into dread. Every turn brings you closer to the unknown.",
		camX: 1712,
		camY: 928
	},
	rm_TM8: {
		target: rm_Graveyard_Level,
		text: "- Graveyard -\nThe earth groans beneath the weight of the forgotten. The night here never truly ends.",
		camX: 1152,
		camY: 0
	},
	rm_TM9: {
		target: rm_Museum_Level,
		text: "- Museum -\nRelics of the past line the halls, yet something unseen moves among them. History breathes again.",
		camX: 1280,
		camY: 0
	},
	rm_TM10: {
		target: rm_Sewers_Level,
		text: "- Sewers -\nFilthy waters flow through forgotten tunnels. Something has made its home in the depths.",
		camX: 1280,
		camY: 640
	},
	rm_TM11: {
		target: rm_CityBlock_Level,
		text: "- City Block -\nOnce full of life, now eerily still. The streets echo with chaos freshly unleashed.",
		camX: 2240,
		camY: 680
	},
	rm_TM12: {
		target: rm_Yard_Level,
		text: "- The Yard -\nBehind the loading dock doors, a once-quiet refuge becomes a battleground against the advancing evils.",
		camX: 1280,
		camY: 1340
	},
	rm_TM13: {
		target: rm_Supermarket_Level,
		text: "- Supermarket -\nOnce full of busy aisles, now only evil remains. The automatic doors open, but nothing welcomes you.",
		camX: 1664,
		camY: 544
	},
	rm_TM14: {
		target: rm_Subway_Station_Level,
		text: "- Subway Station -\nThe rails have gone silent, but the tunnels still breathe. Something crawls in the dark beneath the city.",
		camX: 2448,
		camY: 608
	},
	rm_TM15: {
		target: rm_Gas_Station_Level,
		text: "- Gas Station -\nThe smell of gasoline mixes with something far more sinister. No place is safe here for any weary travelers.",
		camX: 1280,
		camY: 416
	},
	rm_TM16: {
		target: rm_Cathedral_Level,
		text: "- Cathedral -\nSanctuary has long abandoned these halls. Echoes of old prayers twist into whispers that feed the darkness.",
		camX: 960,
		camY: 592
	},
	rm_TM17: {
		target: rm_Void_Level,
		text: "- Void -\nFloating rock and debris drift in endless space. Unseen horrors drift between the stars.",
		camX: 1440,
		camY: 736
	},
	rm_TM18: {
		target: rm_Cloudwalk_Level,
		text: "- Cloudwalk -\nHigh above the city, fragile clouds form your only footing. Something moves in the mist, weightless and silent.",
		camX: 1344,
		camY: 400
	},
	rm_TM19: {
		target: rm_Inferno_Level,
		text: "- Inferno -\nWelcome to the end. Fire, brimstone, and tortured souls swirl in chaos. Here, everything burns, now and forever.",
		camX: 1792,
		camY: 192
	},
	rm_TM20: {
		target: rm_Arcade_Level,
		text: "- Arcade -\nBright lights and colorful machines mask the horrors within. Here, the game never truly ends.",
		camX: 928,
		camY: 480
	}
	//Add one entry per transition room here (*the key is the transition room's name)
};