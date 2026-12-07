///@description Initializes the global match settings presets
/*Each preset is a list of {type, probability} entries. The probabilities in a preset add up to 100.
A "tier" field makes the spawner unlock enemies gradually by wave (*see getMaxTierForWave in oSpawner).
The listed percentages only apply when every tier is unlocked; before that they are relative to the
tiers currently allowed. The order of the presets must match the preset names in the title menu and
the game over screen.
Standard tiers: 1 = skeletons, 2 = fetid zombies, 3 = wraiths, 4 = demons, 5 = elites.*/

global.matchPresets = [
	[//0: Standard
		{type: oSkeleton, probability: 5, tier: 1},
		{type: oPurpleEyedSkeleton, probability: 5, tier: 1},
		{type: oRedEyedSkeleton, probability: 5, tier: 1},
		{type: oBlueEyedSkeleton, probability: 5, tier: 1},
		{type: oHellHoundSkeleton, probability: 5, tier: 1},

		{type: oZombie, probability: 5, tier: 2},
		{type: oPurpleEyedZombie, probability: 5, tier: 2},
		{type: oRedEyedZombie, probability: 5, tier: 2},
		{type: oBlueEyedZombie, probability: 5, tier: 2},
		{type: oHellHoundZombie, probability: 5, tier: 2},

		{type: oWraith, probability: 5, tier: 3},
		{type: oPurpleEyedWraith, probability: 5, tier: 3},
		{type: oRedEyedWraith, probability: 5, tier: 3},
		{type: oBlueEyedWraith, probability: 5, tier: 3},
		{type: oHellHoundWraith, probability: 5, tier: 3},

		{type: oDemon, probability: 3, tier: 4},
		{type: oPurpleEyedDemon, probability: 3, tier: 4},
		{type: oRedEyedDemon, probability: 3, tier: 4},
		{type: oBlueEyedDemon, probability: 3, tier: 4},
		{type: oHellHoundDemon, probability: 3, tier: 4},

		{type: oDarkMinion, probability: 2, tier: 5},
		{type: oHellHoundElite, probability: 2, tier: 5},
		{type: oNightmare, probability: 2, tier: 5},
		{type: oLostSoul, probability: 4, tier: 5}
	],

	[//1: Elite Invasion (*no skeletons or zombies)
		{type: oWraith, probability: 7, tier: 1},
		{type: oPurpleEyedWraith, probability: 7, tier: 1},
		{type: oRedEyedWraith, probability: 7, tier: 1},
		{type: oBlueEyedWraith, probability: 7, tier: 1},
		{type: oHellHoundWraith, probability: 7, tier: 1},

		{type: oDemon, probability: 7, tier: 2},
		{type: oPurpleEyedDemon, probability: 7, tier: 2},
		{type: oRedEyedDemon, probability: 7, tier: 2},
		{type: oBlueEyedDemon, probability: 7, tier: 2},
		{type: oHellHoundDemon, probability: 7, tier: 2},

		{type: oDarkMinion, probability: 7, tier: 3},
		{type: oHellHoundElite, probability: 7, tier: 3},
		{type: oNightmare, probability: 8, tier: 3},
		{type: oLostSoul, probability: 8, tier: 3}
    ],

	[//2: Deadlier Forces (*demons and elites only)
		{type: oDemon, probability: 12, tier: 1},
		{type: oPurpleEyedDemon, probability: 12, tier: 1},
		{type: oRedEyedDemon, probability: 12, tier: 1},
		{type: oBlueEyedDemon, probability: 12, tier: 1},
		{type: oHellHoundDemon, probability: 12, tier: 1},

		{type: oDarkMinion, probability: 10, tier: 2},
		{type: oHellHoundElite, probability: 10, tier: 2},
		{type: oNightmare, probability: 10, tier: 2},
		{type: oLostSoul, probability: 10, tier: 2}
	],

	[//3: Final Hour (*elites only)
		{type: oDarkMinion, probability: 25},
		{type: oHellHoundElite, probability: 25},
		{type: oNightmare, probability: 25},
		{type: oLostSoul, probability: 25}
	],
	
	[//4: Hell Unleashed (*demons only)
		{type: oDemon, probability: 20},
		{type: oPurpleEyedDemon, probability: 20},
		{type: oRedEyedDemon, probability: 20},
		{type: oBlueEyedDemon, probability: 20},
		{type: oHellHoundDemon, probability: 20}
	],
	
	[//5: Wailing Shadows (*wraiths only)
		{type: oWraith, probability: 20},
		{type: oPurpleEyedWraith, probability: 20},
		{type: oRedEyedWraith, probability: 20},
		{type: oBlueEyedWraith, probability: 20},
		{type: oHellHoundWraith, probability: 20}
	],
	
	[//6: Bloodthirst (*red-eyed enemies only, skeleton to demon)
		{type: oRedEyedSkeleton, probability: 25, tier: 1},
		{type: oRedEyedZombie, probability: 25, tier: 2},
		{type: oRedEyedWraith, probability: 25, tier: 3},
		{type: oRedEyedDemon, probability: 25, tier: 4}
	],
	
	[//7: Arcane Onslaught (*purple-eyed enemies only, skeleton to demon)
		{type: oPurpleEyedSkeleton, probability: 25, tier: 1},
		{type: oPurpleEyedZombie, probability: 25, tier: 2},
		{type: oPurpleEyedWraith, probability: 25, tier: 3},
		{type: oPurpleEyedDemon, probability: 25, tier: 4}
	],
	
	[//8: Masters of the Dead (*nightmares only)
		{type: oNightmare, probability: 100}
	],
	
	[//9: Hounds of Horror (*hellhounds only, skeleton to elite)
		{type: oHellHoundSkeleton, probability: 20, tier: 1},
		{type: oHellHoundZombie, probability: 20, tier: 2},
		{type: oHellHoundWraith, probability: 20, tier: 3},
		{type: oHellHoundDemon, probability: 20, tier: 4},
		{type: oHellHoundElite, probability: 20, tier: 5}
	],
	
	[//10: Rapid Terror (*blue-eyed enemies only, skeleton to demon)
		{type: oBlueEyedSkeleton, probability: 25, tier: 1},
		{type: oBlueEyedZombie, probability: 25, tier: 2},
		{type: oBlueEyedWraith, probability: 25, tier: 3},
		{type: oBlueEyedDemon, probability: 25, tier: 4}
	],
	
	[//11: Plague of the Dead (*zombies only)
		{type: oZombie, probability: 20},
		{type: oPurpleEyedZombie, probability: 20},
		{type: oRedEyedZombie, probability: 20},
		{type: oBlueEyedZombie, probability: 20},
		{type: oHellHoundZombie, probability: 20}
	],
	
	[//12: Rattle and Bone (*all skeleton variants only)
		{type: oSkeleton, probability: 20},
		{type: oPurpleEyedSkeleton, probability: 20},
		{type: oRedEyedSkeleton, probability: 20},
		{type: oBlueEyedSkeleton, probability: 20},
		{type: oHellHoundSkeleton, probability: 20}
	],
	
	[//13: Bare Bones (*basic skeletons only)
		{type: oSkeleton, probability: 100}
	],
	
	[//14: Dulled Danger (*no wraiths, demons or elites)
		{type: oSkeleton, probability: 10, tier: 1},
		{type: oPurpleEyedSkeleton, probability: 10, tier: 1},
		{type: oRedEyedSkeleton, probability: 10, tier: 1},
		{type: oBlueEyedSkeleton, probability: 10, tier: 1},
		{type: oHellHoundSkeleton, probability: 10, tier: 1},
		
		{type: oZombie, probability: 10, tier: 2},
		{type: oPurpleEyedZombie, probability: 10, tier: 2},
		{type: oRedEyedZombie, probability: 10, tier: 2},
		{type: oBlueEyedZombie, probability: 10, tier: 2},
		{type: oHellHoundZombie, probability: 10, tier: 2}
	],
	
	[//15: Beginner's Curse (*no demons or elites)
		{type: oSkeleton, probability: 7, tier: 1},
		{type: oPurpleEyedSkeleton, probability: 7, tier: 1},
		{type: oRedEyedSkeleton, probability: 7, tier: 1},
		{type: oBlueEyedSkeleton, probability: 7, tier: 1},
		{type: oHellHoundSkeleton, probability: 7, tier: 1},
		
		{type: oZombie, probability: 7, tier: 2},
		{type: oPurpleEyedZombie, probability: 7, tier: 2},
		{type: oRedEyedZombie, probability: 7, tier: 2},
		{type: oBlueEyedZombie, probability: 7, tier: 2},
		{type: oHellHoundZombie, probability: 7, tier: 2},
		
		{type: oWraith, probability: 6, tier: 3},
		{type: oPurpleEyedWraith, probability: 6, tier: 3},
		{type: oRedEyedWraith, probability: 6, tier: 3},
		{type: oBlueEyedWraith, probability: 6, tier: 3},
		{type: oHellHoundWraith, probability: 6, tier: 3}
	]
];