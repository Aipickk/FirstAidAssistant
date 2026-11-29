local _, ns = ...

-- Leveling route from 1 to 300, taken from Wowhead's WoW Forever First Aid
-- leveling guide ("Tried & Tested in Forever", updated 3 November 2026).
-- Recipes and materials checked against Wowhead's Forever database on
-- 29 November 2026.
--
-- Every step uses game IDs, never names, so the client shows each recipe
-- and material in the player's own language.
--   min, max   : skill range covered by the step
--   spell      : recipe spell ID (its name comes from the client)
--   product    : item the recipe makes (its icon is shown for the step)
--   crafts     : number of crafts the guide plans for the whole step
--   mats       : { itemID, total quantity for the whole step }
--   source     : "known", "trainer", "vendor" or "doctor"
--   recipeItem : recipe item to buy (see ns.SOURCES)
-- A recipe the character already knows is always shown as known.
ns.STEPS = {
    { min = 1,   max = 40,  spell = 3275,  product = 1251,  crafts = 41, source = "known",
      mats = { { 2589, 41 } } },                                   -- Linen Bandage
    { min = 40,  max = 80,  spell = 3276,  product = 2581,  crafts = 55, source = "trainer",
      mats = { { 2589, 110 } } },                                  -- Heavy Linen Bandage
    { min = 80,  max = 115, spell = 3277,  product = 3530,  crafts = 48, source = "trainer",
      mats = { { 2592, 48 } } },                                   -- Wool Bandage
    { min = 115, max = 150, spell = 3278,  product = 3531,  crafts = 48, source = "trainer",
      mats = { { 2592, 96 } } },                                   -- Heavy Wool Bandage
    { min = 150, max = 180, spell = 7928,  product = 6450,  crafts = 41, source = "trainer",
      mats = { { 4306, 41 } } },                                   -- Silk Bandage
    { min = 180, max = 210, spell = 7929,  product = 6451,  crafts = 41, source = "vendor", recipeItem = 16112,
      mats = { { 4306, 82 } } },                                   -- Heavy Silk Bandage
    { min = 210, max = 240, spell = 10840, product = 8544,  crafts = 41, source = "vendor", recipeItem = 16113,
      mats = { { 4338, 41 } } },                                   -- Mageweave Bandage
    { min = 240, max = 260, spell = 10841, product = 8545,  crafts = 24, source = "doctor",
      mats = { { 4338, 48 } } },                                   -- Heavy Mageweave Bandage
    { min = 260, max = 290, spell = 18629, product = 14529, crafts = 40, source = "doctor",
      mats = { { 14047, 40 } } },                                  -- Runecloth Bandage
    { min = 290, max = 300, spell = 18630, product = 14530, crafts = 11, source = "doctor",
      mats = { { 14047, 22 } } },                                  -- Heavy Runecloth Bandage
}

-- Every First Aid recipe in WoW Forever (Wowhead, 29 November 2026), in
-- skill order. "skill" is the skill needed to learn it (the recipe item's
-- requirement when it is learned from an item).
--   source : "known" (from the start), "trainer", "item" (see ns.SOURCES)
--            or "doctor" (the doctors who give the Artisan quest)
ns.RECIPES = {
    { spell = 1244431, product = 118,    skill = 1,   source = "trainer" },                 -- Minor Healing Potion
    { spell = 3275,    product = 1251,   skill = 1,   source = "known" },                   -- Linen Bandage
    { spell = 1230117, product = 279968, skill = 20,  source = "trainer" },                 -- First Aid Kit
    { spell = 3276,    product = 2581,   skill = 40,  source = "trainer" },                 -- Heavy Linen Bandage
    { spell = 1244432, product = 858,    skill = 55,  source = "trainer" },                 -- Lesser Healing Potion
    { spell = 3277,    product = 3530,   skill = 80,  source = "trainer" },                 -- Wool Bandage
    { spell = 7934,    product = 6452,   skill = 80,  source = "trainer" },                 -- Anti-Venom
    { spell = 1259342, product = 255716, skill = 90,  source = "trainer" },                 -- Simple Poultice
    { spell = 1244433, product = 929,    skill = 110, source = "trainer" },                 -- Healing Potion
    { spell = 3278,    product = 3531,   skill = 115, source = "trainer" },                 -- Heavy Wool Bandage
    { spell = 1259347, product = 255720, skill = 120, source = "trainer" },                 -- Woolen Tourniquet
    { spell = 7935,    product = 6453,   skill = 130, source = "item", item = 6454 },       -- Strong Anti-Venom
    { spell = 1259343, product = 255717, skill = 140, source = "item", item = 255724 },     -- Clever Poultice
    { spell = 1262996, product = 279940, skill = 140, source = "item", item = 273105 },     -- Toxin Study
    { spell = 7928,    product = 6450,   skill = 150, source = "trainer" },                 -- Silk Bandage
    { spell = 1244434, product = 1710,   skill = 155, source = "item", item = 255723 },     -- Greater Healing Potion
    { spell = 7929,    product = 6451,   skill = 180, source = "item", item = 16112 },      -- Heavy Silk Bandage
    { spell = 1259348, product = 255721, skill = 200, source = "item", item = 255726 },     -- Leather Tourniquet
    { spell = 10840,   product = 8544,   skill = 210, source = "item", item = 16113 },      -- Mageweave Bandage
    { spell = 1259344, product = 255718, skill = 210, source = "item", item = 255727 },     -- Superior Poultice
    { spell = 1244435, product = 3928,   skill = 215, source = "item", item = 255725 },     -- Superior Healing Potion
    { spell = 1259341, product = 255715, skill = 215, source = "item", item = 255728 },     -- Potent Anti-Venom
    { spell = 10841,   product = 8545,   skill = 240, source = "doctor" },                  -- Heavy Mageweave Bandage
    { spell = 18629,   product = 14529,  skill = 260, source = "doctor" },                  -- Runecloth Bandage
    { spell = 1259349, product = 255722, skill = 265, source = "item", item = 255730 },     -- Surgical Tourniquet
    { spell = 1244436, product = 13446,  skill = 275, source = "item", item = 255729 },     -- Major Healing Potion
    { spell = 1259345, product = 255719, skill = 280, source = "item", item = 255731 },     -- Powerful Poultice
    { spell = 18630,   product = 14530,  skill = 290, source = "doctor" },                  -- Heavy Runecloth Bandage
    { spell = 23787,   product = 19440,  skill = 300, source = "item", item = 19442 },      -- Powerful Anti-Venom
    { spell = 1263001, product = 279951, skill = 300, source = "item", item = 273118 },     -- Plague Doctor's Laboratory
}

-- Where to get recipe items, the Expert book and the materials, from
-- Wowhead's WoW Forever database (29 November 2026). Zones are area IDs:
-- the client gives their name in the player's language.
-- Sides: "A" Alliance, "H" Horde, "AH" both.
--   vendors : { name, { zones }, side }
--   drops   : { monster, { zones }, "min-max level" }, dropCount = monsters in total
--   world   : dropped by many monsters (the drops are examples)
--   quests  : { name, questID, zone, character level, side 1 Alliance / 2 Horde / 3 both }
--   objects : { container, { zones } }
--   note    : text key for a general hint
ns.SOURCES = {
    -- Expert First Aid - Under Wraps (Expert rank, needs First Aid 125)
    [16084]  = { vendors = { { "Deneb Walker", { 45 }, "A" }, { "Balai Lok'Wein", { 15 }, "H" } } },
    -- Manuals sold by the same vendors
    [16112]  = { spell = 7929, vendors = { { "Deneb Walker", { 45 }, "A" }, { "Balai Lok'Wein", { 15 }, "H" } } },
    [16113]  = { spell = 10840, vendors = { { "Deneb Walker", { 45 }, "A" }, { "Balai Lok'Wein", { 15 }, "H" } } },
    -- Manual: Strong Anti-Venom: rare drop from 290 monsters (two dungeon examples)
    [6454]   = { spell = 7935, world = true, dropCount = 290,
                 drops = { { "Defias Inmate", { 717 }, "24-25" }, { "Fallenroot Shadowstalker", { 719 }, "23-25" } } },
    -- Formula: Powerful Anti-Venom (Argent Dawn, Honored)
    [19442]  = { spell = 23787, note = "ARGENT_HONORED",
                 vendors = { { "Quartermaster Miranda Breechlock", { 139 }, "AH" }, { "Argent Quartermaster Lightspark", { 28 }, "AH" },
                             { "Argent Quartermaster Hasana", { 85 }, "AH" } } },
    -- New WoW Forever manuals and blueprints
    [255723] = { spell = 1244434, drops = { { "Syndicate Mercenary", { 45 }, "31-32" } } },
    [255724] = { spell = 1259343, drops = { { "Defias Enchanter", { 10 }, "26-27" } } },
    [255725] = { spell = 1244435, drops = { { "Gordunni Shaman", { 357 }, "44-45" } } },
    [255726] = { spell = 1259348, drops = { { "Shadowforge Tunneler", { 3 }, "35-36" } } },
    [255727] = { spell = 1259344, drops = { { "Syndicate Sentry", { 36 }, "36-37" } } },
    [255728] = { spell = 1259341, drops = { { "Lost One Muckdweller", { 8 }, "36-37" } } },
    [255729] = { spell = 1244436, vendors = { { "Pexmit", { 616 }, "AH" } },
                 quests = { { "A Rest Without Pain", 96622, 616, 54, 2 } } },
    [255730] = { spell = 1259349, drops = { { "Scarlet Trainee", { 796 }, "30" } } },
    [255731] = { spell = 1259345, quests = { { "Transmuted Tincture", 86812, 16, 47, 3 } } },
    [273105] = { spell = 1262996, drops = { { "Commander Springvale", { 209 }, "24" } } },
    [273118] = { spell = 1263001, drops = { { "Doctor Theolen Krastinov", { 2057 }, "60" } } },
    -- Cloth
    [2589]   = { note = "CLOTH_NOTE" },
    [2592]   = { note = "CLOTH_NOTE" },
    [4306]   = { note = "CLOTH_NOTE" },
    [4338]   = { note = "CLOTH_NOTE" },
    [14047]  = { note = "CLOTH_NOTE" },
}

-- The doctors who give the Artisan quest Triage (character level 35,
-- First Aid 225) and teach the last bandages at 240, 260 and 290.
-- Wowhead's guides say this works as in Classic; it is not yet confirmed
-- on a live realm.
ns.DOCTORS = {
    { "Doctor Gustaf VanHowzen", { 15 }, "A" },
    { "Doctor Gregory Victor", { 45 }, "H" },
}

-- First Aid trainers (Apprentice and Journeyman, up to 150).
ns.TRAINERS = {
    { "Shaina Fuller", 1519, "A" }, { "Nissa Firestone", 1537, "A" }, { "Dannelor", 1657, "A" },
    { "Michelle Belle", 12, "A" }, { "Thamner Pol", 1, "A" }, { "Byancie", 141, "A" },
    { "Fremal Doohickey", 11, "A" },
    { "Arnok", 1637, "H" }, { "Pand Stonebinder", 1638, "H" }, { "Mary Edras", 1497, "H" },
    { "Rawrk", 14, "H" }, { "Nurse Neela", 85, "H" }, { "Vira Younghoof", 215, "H" },
    { "Angelique Butler", 16544, "AH" }, { "Naleeia Tattermend", 16593, "AH" }, { "Melasa Fairmend", 16593, "AH" },
}

-- Profession ranks: highest skill each rank allows, the skill at which the
-- next rank can be learned, the character level it needs, and how it is
-- learned when it is not at the trainer.
ns.RANKS = {
    { key = "RANK_APPRENTICE", max = 75,  learnAt = 1,   level = 1 },
    { key = "RANK_JOURNEYMAN", max = 150, learnAt = 50,  level = 10 },
    { key = "RANK_EXPERT",     max = 225, learnAt = 125, how = "RANK_HOW_EXPERT", book = 16084 },
    { key = "RANK_ARTISAN",    max = 300, learnAt = 225, how = "RANK_HOW_ARTISAN", level = 35 },
}

ns.PARTS = {}
ns.TOOLS = {}
ns.MAX_SKILL = 300
ns.SKILL_LINE = 129
ns.PROFESSION_SPELL = 3273
