-- $Id$
-----------------------------------------------------------------------
-- Upvalued Lua API.
-----------------------------------------------------------------------
local _G = getfenv(0)
local select = _G.select
local string = _G.string
local format = string.format

-- WoW

-- ----------------------------------------------------------------------------
-- AddOn namespace.
-- ----------------------------------------------------------------------------
local _, private = ...
local AtlasLoot = _G.AtlasLoot
local data = private.data
local AL = AtlasLoot.Locales

local NORMAL_DIFF = data:AddDifficulty(AL["Normal"], "n", {
	Item = {
		item1bonus = "Scaling",
		addDifficultyBonus = true,
	},
}, 1)
local NORMAL_ITTYPE = data:AddItemTableType("Item", "Item")
local ALLIANCE_DIFF = data:AddDifficulty(FACTION_ALLIANCE, "alliance", nil, 1)
local HORDE_DIFF = data:AddDifficulty(FACTION_HORDE, "horde", nil, 1)

local PRICE_EXTRA_ITTYPE = data:AddExtraItemTableType("Price")
local QUEST_EXTRA_ITTYPE = data:AddExtraItemTableType("Quest")

local FACTION_CONTENT = data:AddContentType(AL["Factions"], ATLASLOOT_FACTION_COLOR)

-- /////////////////////////////////
-- Faction
-- /////////////////////////////////
--[[
	-- rep info ("f1435rep3" = Unfriendly rep @ Shado-Pan Assault)
	1. Hated
	2. Hostile
	3. Unfriendly
	4. Neutral
	5. Friendly
	6. Honored
	7. Revered
	8. Exalted
	-- if rep index is in between 11 and 16, means it has friendship reputation
]]
--[[
data["DRAGONFACTIONS"] = {
	name = FACTION ,
	ContentType = FACTION_CONTENT,
	items = { 
		{ -- The Ascended
			FactionID = 2407,
			CoinTexture = "Reputation",
			[NORMAL_DIFF] = {
				{ 1, "f2407rep5" }, -- Friendly
				{ 2, 173051, }, -- Contract: The Ascended
				{ 3, 183098, [PRICE_EXTRA_ITTYPE] = "money:760" }, -- Technique: Codex of the Still Mind
				
				{ 5, "f2407rep6" }, -- Honored
				{ 6, 184756, [PRICE_EXTRA_ITTYPE] = "money:1816968" }, -- Smoothed Loop of Contemplation
				{ 7, 183094, [PRICE_EXTRA_ITTYPE] = "money:199500" }, -- Plans: Shadowsteel Helm
				
				{ 9, "f2407rep7" }, -- Revered
				{ 10, 183103, [PRICE_EXTRA_ITTYPE] = "money:17650000" }, -- Technique: Contract: The Ascended
				{ 11, 184732, [PRICE_EXTRA_ITTYPE] = "money:1556738" }, -- Manacles of Burden
				{ 12, 184734, [PRICE_EXTRA_ITTYPE] = "money:1567831" }, -- Bracers of Regret
				{ 13, 184735, [PRICE_EXTRA_ITTYPE] = "money:1573227" }, -- Wristclasps of Shame
				{ 14, 184733, [PRICE_EXTRA_ITTYPE] = "money:1562284" }, -- Wristclamps of Remorse
				
				{ 16, "f2407rep8" }, -- Exalted
				{ 17, 184351, [PRICE_EXTRA_ITTYPE] = "money:12500000" }, -- Illusion: Devoted Spirit
				{ 18, 183097, [PRICE_EXTRA_ITTYPE] = "money:38" }, -- Schematic: PHA7-YNX
				{ 19, 184729, [PRICE_EXTRA_ITTYPE] = "money:3091417" }, -- Masque of the Path
				{ 20, 184728, [PRICE_EXTRA_ITTYPE] = "money:3080285" }, -- Casque of the Path
				{ 21, 184730, [PRICE_EXTRA_ITTYPE] = "money:3102549" }, -- Cowl of the Path
				{ 22, 184731, [PRICE_EXTRA_ITTYPE] = "money:3113380" }, -- Gorget of the Path
				{ 23, 178991, [PRICE_EXTRA_ITTYPE] = "money:95000" }, -- Tabard of the Ascended
			},
		},
	}
}
]]
data["FACTIONS"] = {
	name = FACTION ,
	ContentType = FACTION_CONTENT,
	items = { 
--@do-not-package@

		{ -- Maruuk Centaur
			FactionID = 2503,
			CoinTexture = "Reputation",
			[NORMAL_DIFF] = {
				{  1, "f2503rep5" }, -- Friendly
				{  2, 191547, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:400" }, -- Recipe: Alacritous Alchemist Stone
				{  3, 191588, [PRICE_EXTRA_ITTYPE] = "money:1600000" }, -- Recipe: Exultant Incense
				{  4, 193618, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:150:ResilientLeatherr:20:IridescentPlume:5" }, -- Hoofhelper
				{  5, 193870, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:400" }, -- Pattern: Allied Legguards of Sansok Khan
				{  6, 193878, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:400" }, -- Pattern: Ancestor's Dew Drippers
				{  7, 194099, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:30" }, -- Shikaar Hunting Horn
				{  8, 194477, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:400" }, -- Plans: Obsidian Seared Runeaxe
				{  9, 194478, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:400" }, -- Plans: Obsidian Seared Facesmasher
				{ 10, 194480, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:400" }, -- Plans: Obsidian Seared Halberd
				{ 11, 194497, [PRICE_EXTRA_ITTYPE] = "money:1600000" }, -- Plans: Khaz'gorite Skinning Knife
				{ 12, 194499, [PRICE_EXTRA_ITTYPE] = "money:1600000" }, -- Plans: Khaz'gorite Leatherworker's Knife
				{ 13, 197011, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:400:AwakenedAir:1" }, -- Cliffside Wylderdrake: Green Scales
				{ 14, 197143, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:400:AwakenedAir:1" }, -- Highland Drake: Green Scales
				{ 15, 197596, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:50" }, -- Windborne Velocidrake: Horned Jaw
				{ 16, 197610, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:50" }, -- Windborne Velocidrake: Yellow Horns
				{ 17, 197618, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:100" }, -- Windborne Velocidrake: Long Snout
				{ 18, 197623, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:100" }, -- Windborne Velocidrake: Spiked Tail
				{ 19, 197982, [PRICE_EXTRA_ITTYPE] = "money:1600000" }, -- Pattern: Finished Prototype Explorer's Barding
				{ 20, 198402, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:100:SereviteOre:2" }, -- Maruuk Cooking Pot
				{ 21, 198457, [PRICE_EXTRA_ITTYPE] = "money:1600000" }, -- Pattern: Masterwork Smock
				{ 22, 198462, [PRICE_EXTRA_ITTYPE] = "money:1600000" }, -- Pattern: Flameproof Apron
				{ 23, 198463, [PRICE_EXTRA_ITTYPE] = "money:1600000" }, -- Pattern: Expert Alchemist's Hat
				{ 24, 198464, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:500" }, -- Pattern: Reinforced Pack
				{ 25, 198713, [PRICE_EXTRA_ITTYPE] = "money:1600000" }, -- Plans: Prototype Explorer's Barding Framework
				{ 26, 198902, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:25" }, -- Technique: Windborne Velocidrake: Black Fur
				{ 27, 198937, [PRICE_EXTRA_ITTYPE] = "money:1600000" }, -- Technique: Contract: Maruuk Centaur
				{ 28, 199813, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:50" }, -- Formula: Enchant Chest - Sustained Strength
				{ 29, 199814, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:50" }, -- Formula: Enchant Boots - Plainsrunner's Breeze
				{ 30, 200457, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:150" }, -- Ohn'ahran Plainswalker Boots
				{ 101, 200458, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:150" }, -- Ohn'ahran Plainswalker Greaves
				{ 102, 200459, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:150" }, -- Ohn'ahran Plainswalker Slippers
				{ 103, 200460, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:150" }, -- Ohn'ahran Plainswalker Moccasins
				{ 104, 200464, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:150" }, -- Maruuk Warrior's Chestplate
				{ 105, 200465, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:150" }, -- Maruuk Harrier's Hauberk
				{ 106, 200466, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:150" }, -- Maruuk Scout's Vest
				{ 107, 200467, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:150" }, -- Maruuk Spiritual Vestments
				{ 108, 200481, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:200:IridescentPlume:2:PrimalWool:3" }, -- Ohn'ir Midnight Helm
				{ 109, 200482, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:200:IridescentPlume:2:PrimalWool:3" }, -- Shikaar Harrier's Visor
				{ 110, 200483, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:200:SereviteOre:10:PrimalWool:3" }, -- Nokhud Battle Helm
				{ 111, 200484, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:200:IridescentPlume:2:PrimalWool:3" }, -- Ohn'ir Dawnlight Hat
				{ 112, 200485, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:200:IridescentPlume:2:PrimalWool:3" }, -- Ohn'ir Dusklight Cap
				{ 113, 200486, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:200:IridescentPlume:2:PrimalWool:3" }, -- Ohn'ir Daylight Visor
				{ 114, 200487, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:200:IridescentPlume:2:PrimalWool:3" }, -- Shikaar Hunter's Visor
				{ 115, 200488, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:200:IridescentPlume:2:PrimalWool:3" }, -- Shikaar Huntmaster's Visor
				{ 116, 200489, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:200:IridescentPlume:2:PrimalWool:3" }, -- Shikaar Scout's Visor
				{ 117, 200490, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:200:SereviteOre:10:PrimalWool:3" }, -- Nokhud Reaver's Helm
				{ 118, 200491, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:200:SereviteOre:10:PrimalWool:3" }, -- Nokhud Champion's Helm
				{ 119, 200492, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:200:SereviteOre:10:PrimalWool:3" }, -- Nokhud Warlord's Helm
				{ 120, 200550, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:100:DenseHide193217:2" }, -- Very Comfortable Pelt
				{ 121, 200551, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:100:DenseHide193217:2" }, -- Comfortable Pile of Pelts
				{ 122, 200613, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:50" }, -- Aylaag Windstone Fragment
				{ 123, 201323, [PRICE_EXTRA_ITTYPE] = "dragonSupplies:50:OccasionalSand:1" }, -- Essence of Awakening
				
				{ 201, "f2503rep6" }, -- Honored
				
				{ 301, "f2503rep7" }, -- Revered
				
				{ 401, "f2503rep8" }, -- Exalted
			},
		},
		{ -- Dragonscale Expedition
			FactionID = 2507,
			CoinTexture = "Reputation",
			[NORMAL_DIFF] = {
				{ 1, "f2507rep5" }, -- Friendly
				
				{ 5, "f2507rep6" }, -- Honored
				
				{ 9, "f2507rep7" }, -- Revered
				
				{ 16, "f2507rep8" }, -- Exalted
			},
		},
		{ -- Clan Shikaar
			FactionID = 2509,
			CoinTexture = "Reputation",
			[NORMAL_DIFF] = {
				{ 1, "f2509rep5" }, -- Friendly
				
				{ 5, "f2509rep6" }, -- Honored
				
				{ 9, "f2509rep7" }, -- Revered
				
				{ 16, "f2509rep8" }, -- Exalted
			},
		},
		{ -- Valdrakken Accord
			FactionID = 2510,
			CoinTexture = "Reputation",
			[NORMAL_DIFF] = {
				{ 1, "f2510rep5" }, -- Friendly
				
				{ 5, "f2510rep6" }, -- Honored
				
				{ 9, "f2510rep7" }, -- Revered
				
				{ 16, "f2510rep8" }, -- Exalted
			},
		},
		{ -- Iskaara Tuskarr
			FactionID = 2511,
			CoinTexture = "Reputation",
			[NORMAL_DIFF] = {
				{ 1, "f2511rep5" }, -- Friendly
				
				{ 5, "f2511rep6" }, -- Honored
				
				{ 9, "f2511rep7" }, -- Revered
				
				{ 16, "f2511rep8" }, -- Exalted
			},
		},
		{ -- Clan Aylaag
			FactionID = 2512,
			CoinTexture = "Reputation",
			[NORMAL_DIFF] = {
				{ 1, "f2512rep5" }, -- Friendly
				
				{ 5, "f2512rep6" }, -- Honored
				
				{ 9, "f2512rep7" }, -- Revered
				
				{ 16, "f2512rep8" }, -- Exalted
			},
		},
		{ -- Clan Ohn'ir
			FactionID = 2513,
			CoinTexture = "Reputation",
			[NORMAL_DIFF] = {
				{ 1, "f2513rep5" }, -- Friendly
				
				{ 5, "f2513rep6" }, -- Honored
				
				{ 9, "f2513rep7" }, -- Revered
				
				{ 16, "f2513rep8" }, -- Exalted
			},
		},
		{ -- Clan Nokhud
			FactionID = 2520,
			CoinTexture = "Reputation",
			[NORMAL_DIFF] = {
				{ 1, "f2520rep5" }, -- Friendly
				
				{ 5, "f2520rep6" }, -- Honored
				
				{ 9, "f2520rep7" }, -- Revered
				
				{ 16, "f2520rep8" }, -- Exalted
			},
		},
		{ -- Clan Teerai
			FactionID = 2522,
			CoinTexture = "Reputation",
			[NORMAL_DIFF] = {
				{ 1, "f2522rep5" }, -- Friendly
				
				{ 5, "f2522rep6" }, -- Honored
				
				{ 9, "f2522rep7" }, -- Revered
				
				{ 16, "f2522rep8" }, -- Exalted
			},
		},
--@end-do-not-package@

	}
}
