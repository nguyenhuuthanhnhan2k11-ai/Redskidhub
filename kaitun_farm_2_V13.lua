repeat task.wait() until game:IsLoaded()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local lp = Players.LocalPlayer
timeee = os.time()
local W_angle = 30
local lastChange = tick()
local function __BuiltinDefaults()
    return {
    Team = "Pirates",
    General = {
        HopWhenIdle   = true,
        AutoHop       = true,
        AutoHopDelay  = 60 * 60,
        FpsBoost      = false,
        blackscreen   = false,
        LowGraphics   = true,
        Noclip        = true,
        AntiGravity   = true,
        AutoKen       = true,
        BringMobs     = true,
    },
    Farm = {
        QuestFromAnywhere   = true,
        QuestReturnMaxDist  = 600,
        CollectDropsMaxDist = 150,
        TaskLock            = true,
        SpinFarm            = true, -- bay vong quanh quai khi danh
        SpinRadius          = 30,
        SpinHeight          = 20,
        SpinSpeed           = 220, -- do/giay
        TaskMaxMinutes      = 60,
    },
    Sea = {
        AutoSea2 = true,
        AutoSea3 = true,
        StayInSea2UntilHaveDarkFragments = false,
    },
    Melee = {
        AutoFullyMelees      = true,
        AutoBuy              = true,
        BuyWhenEnoughBeli    = true,
        StartAtLevel         = 3000,
        CheckMasteryAfterBuy = true,
        RaidAtV1Mastery      = 500,
        GodhumanAtV2Mastery  = 400,
        ElectroWaitCloudSeconds = 120,
    },
    Mastery = {
        FarmMasteryMelee = false,
        MeleeTarget      = 600,
        FarmMasterySword = false,
        SwordTarget      = 600,
    },
    Weapons = {
        BuyAllSword = true,
        Sword = {
            ["Shark Saw"]        = true,
            ["Wardens Sword"]    = true,
            ["Pole (1st Form)"]  = true,
            ["Gravity Blade"]    = true,
            ["Longsword"]        = true,
            ["Rengoku"]          = true,
            ["Flail"]            = true,
            ["Twin Hooks"]       = true,
        },
        BossWeapons = {
            ["Awakened Ice Admiral"] = true,
            ["Tide Keeper"]          = true,
            ["Deandre"]              = true,
            ["Urban"]                = true,
            ["Diablo"]               = true,
            ["Soul Reaper"]          = true,
            ["Cake Prince"]          = true,
            ["Core"]                 = true,
            ["Darkbeard"]            = true,
            ["Katakuri"]             = true,
            ["Beautiful Pirates"]    = true,
        },
    },
    Items = {
        Saber            = true,
        CursedDualKatana = true,
        SoulGuitar       = true,
        RaceV2           = true,
        AutoRaceV3       = true,
        AutoRandomFruit  = false,
        AutoBuyRandomFruit = true,
        RandomFruitMinBeli = 5000000,
        AutoRedeemExp    = true,
        AutoChristmas    = true,
        ChristmasMinLevel = 0,
        ChristmasGoSanta = true,
        ChristmasClaim   = true,
        ChristmasClaimRadius = 900,
        ChristmasSantaMinute = 58,
        ChristmasCandyBuy = "",
    },
    Raid = {
        AutoRaidIce_TargetFragments = 5000,
    },
    RaceV4 = {
        AutoPullLever            = false,
        OnlyWithRaceV3           = true,
        SearchOnlyBeforeFullMoon = true,
        BoatName                 = "PirateBrigade",
        BoatSpeed                = 250,
        SailHeading              = "Forward",
        ResetDistance            = 9999,
        KitsuneIsland            = "Ignore",
        PrehistoricIsland        = "Ignore",
        VisitSeconds             = 60,
        MirrorFractalHop         = true,
        MoonViaMirror            = true,
        TalkSealedKing           = true,
        AutoTrial = true,
        AutoTrain = true,
        AutoBuyGear = true,
        FragmentFarm = true,
        Role = "auto",
        Main = {},
        Helpers = {},
        TrustFriends = true,
        SharedFile = true,
        ApiUrl = "",
        ApiGroup = "NhomA",
        HopFullMoon = false,
        TrainSpot = "Bone",
        GearByRace = true,
        Gear = "A-B-B",
        DoorDistance = 12,
        SeaBeastHeight = 500,
    },
    HopAPI = {
        Enabled    = true,
        DoughKing  = true,
        Darkbeard  = true,
        FullMoon   = true,
        Mirage     = true,
        RipIndra   = true,
        SoulReaper = true,
        CakePrince = true,
        CakeQueen  = true,
        PirateRaid = true,
        LegendarySword = true,
        Find = "", -- "Full Moon" | "Mirage" | "Cake Prince" | "Dough King" | "Darkbeard" | "Cake Queen" | "rip_indra True Form" | "Pirate Raid" | "Legendary Sword"
        Custom = {mirage = "", cakequeen = "", legendary = ""}, -- URL API của bạn, trả JSON giống quantumonyx
    },
    SecretQuest = {
        Enabled    = true,
        StartLevel = 2800,
        Hop        = false,
    },
    Christmas = {
        Enabled     = true,
        MinLevel    = 0,
        GoSanta     = true,
        Claim       = true,
        ClaimRadius = 900,
        SantaMinute = 58,
        Full = false,           -- false: xong việc thì về farm, tới giờ quay lại
        PresentEnd = 1798606800, -- 30/12/2026 05:00 UTC: sau đó không ghé phút 58 nữa
        StockReserve = 10,      -- Stocking giữ cho Krampus
        RestockCost = 10,       -- Stocking đổi thêm 1 đợt quà
        BreakUnknownBox = false, -- false: chỉ đập hộp chắc chắn của mình
        RoomReset = false,      -- true: kẹt phòng 90s thì reset nhân vật
        Log = true,             -- ghi KaitunXmas_log.txt
        CandyBuy    = "",
        SpamSkill   = true,     -- cầm Melee và spam hết skill khi đánh quái / đập bình / đập hộp
        SkillHover  = 22,       -- độ cao đứng trên quái ngoài nhà khi spam (tắt spam: 46 như cũ)
        SkillHold   = 0.1,      -- giữ phím skill (giây)
    },
    PanicMode = {
        Enabled           = true,
        LowHealthPercent  = 20,
        SafeHealthPercent = 75,
        EscapeHeight      = 2000,
        CheckInterval     = 1,
    },
}
end
local __UserConfig
do
    local okg, genv = pcall(function() return getgenv and getgenv() or nil end)
    local cand = (okg and genv and rawget(genv, "Config")) or rawget(_G, "Config")
    if type(cand) == "table" then __UserConfig = cand end
end
Config = {
    Team = "Pirates",
    General = {
        HopWhenIdle   = true,
        AutoHop       = true,
        AutoHopDelay  = 60 * 60,
        FpsBoost      = false,
        blackscreen   = false,
        LowGraphics   = true,
        Noclip        = true,
        AntiGravity   = true,
        AutoKen       = true,
        BringMobs     = true,
    },
    Farm = {
        QuestFromAnywhere   = true,
        QuestReturnMaxDist  = 600,
        CollectDropsMaxDist = 150,
        TaskLock            = true,
        SpinFarm            = true, -- bay vong quanh quai khi danh
        SpinRadius          = 30,
        SpinHeight          = 20,
        SpinSpeed           = 220, -- do/giay
        TaskMaxMinutes      = 60,
    },
    Sea = {
        AutoSea2 = true,
        AutoSea3 = true,
        StayInSea2UntilHaveDarkFragments = true,
    },
    Melee = {
        AutoFullyMelees      = true,
        AutoBuy              = true,
        BuyWhenEnoughBeli    = true,
        StartAtLevel         = 3000,
        CheckMasteryAfterBuy = true,
        RaidAtV1Mastery      = 500,
        GodhumanAtV2Mastery  = 400,
        ElectroWaitCloudSeconds = 120,
    },
    Mastery = {
        FarmMasteryMelee = false,
        MeleeTarget      = 600,
        FarmMasterySword = false,
        SwordTarget      = 600,
    },
    Weapons = {
        BuyAllSword = true,
        Sword = {
            ["Shark Saw"]        = true,
            ["Wardens Sword"]    = true,
            ["Pole (1st Form)"]  = true,
            ["Gravity Blade"]    = true,
            ["Longsword"]        = true,
            ["Rengoku"]          = true,
            ["Flail"]            = true,
            ["Twin Hooks"]       = true,
        },
        BossWeapons = {
            ["Awakened Ice Admiral"] = true,
            ["Tide Keeper"]          = true,
            ["Deandre"]              = true,
            ["Urban"]                = true,
            ["Diablo"]               = true,
            ["Soul Reaper"]          = true,
            ["Cake Prince"]          = true,
            ["Core"]                 = true,
            ["Darkbeard"]            = true,
            ["Katakuri"]             = true,
            ["Beautiful Pirates"]    = true,
        },
    },
    Items = {
        Saber            = true,
        CursedDualKatana = true,
        SoulGuitar       = true,
        RaceV2           = true,
        AutoRaceV3       = true,
        AutoRandomFruit  = false,
        AutoBuyRandomFruit = true,
        RandomFruitMinBeli = 5000000,
        AutoRedeemExp    = true,
        AutoChristmas    = true,
        ChristmasMinLevel = 0,
        ChristmasGoSanta = true,
        ChristmasClaim   = true,
        ChristmasClaimRadius = 900,
        ChristmasSantaMinute = 58,
        ChristmasCandyBuy = "",
    },
    Raid = {
        AutoRaidIce_TargetFragments = 5000,
    },
    RaceV4 = {
        AutoPullLever            = false,
        OnlyWithRaceV3           = true,
        SearchOnlyBeforeFullMoon = true,
        BoatName                 = "PirateBrigade",
        BoatSpeed                = 250,
        SailHeading              = "Forward",
        ResetDistance            = 9999,
        KitsuneIsland            = "Ignore",
        PrehistoricIsland        = "Ignore",
        VisitSeconds             = 60,
        MirrorFractalHop         = true,
        MoonViaMirror            = true,
        TalkSealedKing           = true,
        AutoTrial = true,
        AutoTrain = true,
        AutoBuyGear = true,
        FragmentFarm = true,
        Role = "auto",
        Main = {},
        Helpers = {},
        TrustFriends = true,
        SharedFile = true,
        ApiUrl = "",
        ApiGroup = "NhomA",
        HopFullMoon = false,
        TrainSpot = "Bone",
        GearByRace = true,
        Gear = "A-B-B",
        DoorDistance = 12,
        SeaBeastHeight = 500,
    },
    HopAPI = {
        Enabled    = true,
        DoughKing  = true,
        Darkbeard  = true,
        FullMoon   = true,
        Mirage     = true,
        RipIndra   = true,
        SoulReaper = true,
        CakePrince = true,
        CakeQueen  = true,
        PirateRaid = true,
        LegendarySword = true,
        Find = "", -- "Full Moon" | "Mirage" | "Cake Prince" | "Dough King" | "Darkbeard" | "Cake Queen" | "rip_indra True Form" | "Pirate Raid" | "Legendary Sword"
        Custom = {mirage = "", cakequeen = "", legendary = ""}, -- URL API của bạn, trả JSON giống quantumonyx
    },
    SecretQuest = {
        Enabled    = true,
        StartLevel = 2800,
        Hop        = false,
    },
    Christmas = {
        Enabled     = true,
        MinLevel    = 0,
        GoSanta     = true,
        Claim       = true,
        ClaimRadius = 900,
        SantaMinute = 58,
        Full = false,           -- false: xong việc thì về farm, tới giờ quay lại
        PresentEnd = 1798606800, -- 30/12/2026 05:00 UTC: sau đó không ghé phút 58 nữa
        StockReserve = 10,      -- Stocking giữ cho Krampus
        RestockCost = 10,       -- Stocking đổi thêm 1 đợt quà
        BreakUnknownBox = false, -- false: chỉ đập hộp chắc chắn của mình
        RoomReset = false,      -- true: kẹt phòng 90s thì reset nhân vật
        Log = true,             -- ghi KaitunXmas_log.txt
        CandyBuy    = "",
        SpamSkill   = true,     -- cầm Melee và spam hết skill khi đánh quái / đập bình / đập hộp
        SkillHover  = 22,       -- độ cao đứng trên quái ngoài nhà khi spam (tắt spam: 46 như cũ)
        SkillHold   = 0.1,      -- giữ phím skill (giây)
    },
    PanicMode = {
        Enabled           = true,
        LowHealthPercent  = 20,
        SafeHealthPercent = 75,
        EscapeHeight      = 2000,
        CheckInterval     = 1,
    },
}
do
    local function merge(dst, src)
        for key, val in pairs(src) do
            if type(val) == "table" and type(dst[key]) == "table" then
                for k2, v2 in pairs(val) do dst[key][k2] = v2 end
            else
                dst[key] = val
            end
        end
    end
    local final = __BuiltinDefaults()
    local inFile = rawget(_G, "Config")
    local okg, genv = pcall(function() return getgenv and getgenv() or nil end)
    if okg and genv then
        local gc = rawget(genv, "Config")
        if type(gc) == "table" then inFile = gc end
    end
    if type(inFile) == "table" then merge(final, inFile) end
    if type(__UserConfig) == "table" and __UserConfig ~= inFile then merge(final, __UserConfig) end
    Config = final
    pcall(function() if getgenv then getgenv().Config = final end end)
    _G.Config = final
    print(__UserConfig and "[Config] Dùng config của người dùng (thiếu mục nào lấy mặc định)" or "[Config] Không có config người dùng -> dùng config mặc định")
    __UserConfig = nil
end
do
    local C = Config
    C.Configuration = {
        HopWhenIdle = C.General.HopWhenIdle, AutoHop = C.General.AutoHop, AutoHopDelay = C.General.AutoHopDelay,
        FpsBoost = C.General.FpsBoost, blackscreen = C.General.blackscreen, LowGraphics = C.General.LowGraphics,
        Noclip = C.General.Noclip, AntiGravity = C.General.AntiGravity,
        QuestReturnMaxDist = C.Farm.QuestReturnMaxDist, QuestFromAnywhere = C.Farm.QuestFromAnywhere,
        CollectDropsMaxDist = C.Farm.CollectDropsMaxDist,
    }
    C.AutoKen = C.General.AutoKen
    C.BringMobs = C.General.BringMobs
    C.AutoSea2 = C.Sea.AutoSea2
    C.AutoSea3 = C.Sea.AutoSea3
    C.Settings = {StayInSea2UntilHaveDarkFragments = C.Sea.StayInSea2UntilHaveDarkFragments}
    C.Sword = C.Weapons.Sword
    C.BossWeapons = C.Weapons.BossWeapons
    C.AutoRaidIce_TargetFragments = C.Raid.AutoRaidIce_TargetFragments
    C.Items.AutoFullyMelees = C.Melee.AutoFullyMelees
    C.Items.BuyAllSword = C.Weapons.BuyAllSword
    C.Items.AutoSecretQuest = C.SecretQuest.Enabled
    C.Items.SecretQuestStartLevel = C.SecretQuest.StartLevel
    C.Items.SecretQuestHop = C.SecretQuest.Hop
    C.Items.AutoChristmas = C.Christmas.Enabled
    C.Items.ChristmasFull = C.Christmas.Full
    C.Items.ChristmasMinLevel = C.Christmas.MinLevel
    C.Items.ChristmasGoSanta = C.Christmas.GoSanta
    C.Items.ChristmasClaim = C.Christmas.Claim
    C.Items.ChristmasClaimRadius = C.Christmas.ClaimRadius
    C.Items.ChristmasSantaMinute = C.Christmas.SantaMinute
    C.Items.ChristmasCandyBuy = C.Christmas.CandyBuy
end
_G.ChooseWP = "Melee"
_G.SelectWeapon = nil
task.spawn(function()
    while task.wait(0.5) do
        pcall(function()
            local bp = LocalPlayer:FindFirstChild("Backpack")
            if not bp then return end
            if _G.ChooseWP == "Melee" then
                for _, v in pairs(bp:GetChildren()) do
                    if v:IsA("Tool") and v.ToolTip == "Melee" then
                        _G.SelectWeapon = v.Name
                        break
                    end
                end
            elseif _G.ChooseWP == "Sword" then
                for _, v in pairs(bp:GetChildren()) do
                    if v:IsA("Tool") and v.ToolTip == "Sword" then
                        _G.SelectWeapon = v.Name
                        break
                    end
                end
            elseif _G.ChooseWP == "Gun" then
                for _, v in pairs(bp:GetChildren()) do
                    if v:IsA("Tool") and v.ToolTip == "Gun" then
                        _G.SelectWeapon = v.Name
                        break
                    end
                end
            elseif _G.ChooseWP == "Blox Fruit" then
                for _, v in pairs(bp:GetChildren()) do
                    if v:IsA("Tool") and v.ToolTip == "Blox Fruit" then
                        _G.SelectWeapon = v.Name
                        break
                    end
                end
            end
        end)
    end
end)
local GameData = {
	QUESTS = {
		Sea_1 = {
			{1, 9, "Team-dependent", "Team-dependent", 1},
			{10, 14, "Monkey", "JungleQuest", 1},
			{15, 29, "Gorilla", "JungleQuest", 2, "The Gorilla King", 20},
			{30, 39, "Pirate", "BuggyQuest1", 1},
			{40, 59, "Brute", "BuggyQuest1", 2, "Chief", 55},
			{60, 74, "Desert Bandit", "DesertQuest", 1},
			{75, 89, "Desert Officer", "DesertQuest", 2},
			{90, 99, "Snow Bandit", "SnowQuest", 1},
			{100, 119, "Snowman", "SnowQuest", 2, "Yeti", 105},
			{120, 149, "Chief Petty Officer", "MarineQuest2", 1, "Vice Admiral", 130},
			{150, 174, "Sky Bandit", "SkyQuest", 1},
			{175, 189, "Dark Master", "SkyQuest", 2},
			{190, 209, "Prisoner", "PrisonerQuest", 1},
			{210, 249, "Dangerous Prisoner", "PrisonerQuest", 2, {"Warden", 220, "ImpelQuest", 1}, {"Chief Warden", 230, "ImpelQuest", 2}, {"Swan", 240, "ImpelQuest", 3}},
			{250, 274, "Toga Warrior", "ColosseumQuest", 1},
			{275, 299, "Gladiator", "ColosseumQuest", 2},
			{300, 324, "Military Soldier", "MagmaQuest", 1},
			{325, 374, "Military Spy", "MagmaQuest", 2, "Magma Admiral", 350},
			{375, 399, "Fishman Warrior", "FishmanQuest", 1},
			{400, 449, "Fishman Commando", "FishmanQuest", 2, "Fishman Lord", 425},
			{450, 474, "God's Guard", "SkyExp1Quest", 1},
			{475, 524, "Shanda", "SkyExp1Quest", 2, "Wysper", 500},
			{525, 549, "Royal Squad", "SkyExp2Quest", 1},
			{550, 624, "Royal Soldier", "SkyExp2Quest", 2, "Thunder God", 575},
			{625, 649, "Galley Pirate", "FountainQuest", 1},
			{650, 9999, "Galley Captain", "FountainQuest", 2, "Cyborg", 675},
		},
		Sea_2 = {
			{700, 724, "Raider", "Area1Quest", 1},
			{725, 774, "Mercenary", "Area1Quest", 2, "Diamond", 750},
			{775, 799, "Swan Pirate", "Area2Quest", 1},
			{800, 874, "Factory Staff", "Area2Quest", 2, "Jeremy", 850},
			{875, 899, "Marine Lieutenant", "MarineQuest3", 1},
			{900, 949, "Marine Captain", "MarineQuest3", 2, "Orbitus", 925},
			{950, 974, "Zombie", "ZombieQuest", 1},
			{975, 999, "Vampire", "ZombieQuest", 2},
			{1000, 1049, "Snow Trooper", "SnowMountainQuest", 1},
			{1050, 1099, "Winter Warrior", "SnowMountainQuest", 2},
			{1100, 1124, "Lab Subordinate", "IceSideQuest", 1},
			{1125, 1174, "Horned Warrior", "IceSideQuest", 2, "Smoke Admiral", 1150},
			{1175, 1199, "Magma Ninja", "FireSideQuest", 1},
			{1200, 1249, "Lava Pirate", "FireSideQuest", 2},
			{1250, 1274, "Ship Deckhand", "ShipQuest1", 1},
			{1275, 1299, "Ship Engineer", "ShipQuest1", 2},
			{1300, 1324, "Ship Steward", "ShipQuest2", 1},
			{1325, 1349, "Ship Officer", "ShipQuest2", 2},
			{1350, 1374, "Arctic Warrior", "FrostQuest", 1},
			{1375, 1424, "Snow Lurker", "FrostQuest", 2, "Awakened Ice Admiral", 1400},
			{1425, 1449, "Sea Soldier", "ForgottenQuest", 1},
			{1450, 9999, "Water Fighter", "ForgottenQuest", 2, "Tide Keeper", 1475},
		},
		Sea_3 = {
			{1500, 1524, "Pirate Millionaire", "PiratePortQuest", 1},
			{1525, 1574, "Pistol Billionaire", "PiratePortQuest", 2},
			{1575, 1599, "Dragon Crew Warrior", "DragonCrewQuest", 1},
			{1600, 1624, "Dragon Crew Archer", "DragonCrewQuest", 2},
			{1625, 1649, "Hydra Enforcer", "VenomCrewQuest", 1},
			{1650, 1699, "Venomous Assailant", "VenomCrewQuest", 2},
			{1700, 1724, "Marine Commodore", "MarineTreeIsland", 1},
			{1725, 1774, "Marine Rear Admiral", "MarineTreeIsland", 2},
			{1775, 1799, "Fishman Raider", "DeepForestIsland3", 1},
			{1800, 1824, "Fishman Captain", "DeepForestIsland3", 2},
			{1825, 1849, "Forest Pirate", "DeepForestIsland", 1},
			{1850, 1899, "Mythological Pirate", "DeepForestIsland", 2},
			{1900, 1924, "Jungle Pirate", "DeepForestIsland2", 1},
			{1925, 1974, "Musketeer Pirate", "DeepForestIsland2", 2},
			{1975, 1999, "Reborn Skeleton", "HauntedQuest1", 1},
			{2000, 2024, "Living Zombie", "HauntedQuest1", 2},
			{2025, 2049, "Demonic Soul", "HauntedQuest2", 1},
			{2050, 2074, "Posessed Mummy", "HauntedQuest2", 2},
			{2075, 2099, "Peanut Scout", "NutsIslandQuest", 1},
			{2100, 2124, "Peanut President", "NutsIslandQuest", 2},
			{2125, 2149, "Ice Cream Chef", "IceCreamIslandQuest", 1},
			{2150, 2199, "Ice Cream Commander", "IceCreamIslandQuest", 2},
			{2200, 2224, "Cookie Crafter", "CakeQuest1", 1},
			{2225, 2249, "Cake Guard", "CakeQuest1", 2},
			{2250, 2274, "Baking Staff", "CakeQuest2", 1},
			{2275, 2299, "Head Baker", "CakeQuest2", 2},
			{2300, 2324, "Cocoa Warrior", "ChocQuest1", 1},
			{2325, 2349, "Chocolate Bar Battler", "ChocQuest1", 2},
			{2350, 2374, "Sweet Thief", "ChocQuest2", 1},
			{2375, 2399, "Candy Rebel", "ChocQuest2", 2},
			{2400, 2424, "Candy Pirate", "CandyQuest1", 1},
			{2425, 2449, "Snow Demon", "CandyQuest1", 2},
			{2450, 2474, "Isle Outlaw", "TikiQuest1", 1},
			{2475, 2499, "Island Boy", "TikiQuest1", 2},
			{2500, 2524, "Sun-kissed Warrior", "TikiQuest2", 1},
			{2525, 2549, "Isle Champion", "TikiQuest2", 2},
			{2550, 2574, "Serpent Hunter", "TikiQuest3", 1},
			{2575, 2599, "Skull Slayer", "TikiQuest3", 2},
			{2600, 2624, "Reef Bandit", "SubmergedQuest1", 1},
			{2625, 2649, "Coral Pirate", "SubmergedQuest1", 2},
			{2650, 2674, "Sea Chanter", "SubmergedQuest2", 1},
			{2675, 2699, "High Disciple", "SubmergedQuest3", 1},
			{2700, 9999, "Grand Devotee", "SubmergedQuest3", 2},
		}
	},
	BossList = {
		Sea_1 = {
			{20, "The Gorilla King", "JungleQuest", 3, CFrame.new(-1602, 37, 153)},
			{55, "Chief", "BuggyQuest1", 2, CFrame.new(-1140, 5, 3827)},
			{105, "Yeti", "SnowQuest", 3, CFrame.new(1387, 87, -1298)},
			{130, "Vice Admiral", "MarineQuest2", 2, CFrame.new(-5036, 29, 4325)},
			{220, "Warden", "ImpelQuest", 1, CFrame.new(5192, 3, 686)},
			{230, "Chief Warden", "ImpelQuest", 2, CFrame.new(5192, 3, 686)},
			{240, "Swan", "ImpelQuest", 3, CFrame.new(5192, 3, 686)},
			{350, "Magma Admiral", "MagmaQuest", 3, CFrame.new(-5315, 12, 8517)},
			{425, "Fishman Lord", "FishmanQuest", 3, CFrame.new(61123, 18, 1569)},
			{500, "Wysper", "SkyExp1Quest", 3, CFrame.new(-7862, 5546, -380)},
			{575, "Thunder God", "SkyExp2Quest", 3, CFrame.new(-7903, 5636, -1411)},
			{675, "Cyborg", "FountainQuest", 3, CFrame.new(5258, 39, 4050)},
		},
		Sea_2 = {
			{750, "Diamond", "Area1Quest", 3, CFrame.new(-428, 73, 1835)},
			{850, "Jeremy", "Area2Quest", 3, CFrame.new(637, 73, 918)},
			{925, "Orbitus", "MarineQuest3", 3, CFrame.new(-2442, 73, -3218)},
			{1150, "Smoke Admiral", "IceSideQuest", 3, CFrame.new(-5429, 16, -5298)},
			{1400, "Awakened Ice Admiral", "FrostQuest", 3, CFrame.new(5669, 29, -6483)},
			{1475, "Tide Keeper", "ForgottenQuest", 3, CFrame.new(-3054, 237, -10145)},
		},
		Sea_3 = {
			{1575, "Stone", "PiratePortQuest", 3, CFrame.new(-290, 44, 5580)},
			{1775, "Kilo Admiral", "MarineTreeIsland", 3, CFrame.new(2179, 29, -6740)},
			{1875, "Captain Elephant", "DeepForestIsland", 3, CFrame.new(-13233, 332, -7626)},
			{1950, "Beautiful Pirate", "DeepForestIsland2", 3, CFrame.new(-12682, 391, -9902)},
			{2175, "Cake Queen", "IceCreamIslandQuest", 3, CFrame.new(-819, 65, -10967)},
		}
	},
	MaterialEnemies = {
		Sea_1 = {
			["Angel Wings"] = { "Shanda", "Royal Squad", "Royal Soldier", "Wysper", "Thunder God" },
			["Leather + Scrap Metal"] = { "Brute", "Pirate" },
			["Magma Ore"] = { "Military Soldier", "Military Spy", "Magma Admiral" },
			["Fish Tail"] = { "Fishman Warrior", "Fishman Commando", "Fishman Lord" },
		},
		Sea_2 = {
			["Leather + Scrap Metal"] = { "Marine Captain" },
			["Magma Ore"] = { "Magma Ninja", "Lava Pirate" },
			["Ectoplasm"] = { "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer" },
			["Mystic Droplet"] = { "Water Fighter" },
			["Radioactive Material"] = { "Factory Staff" },
			["Vampire Fang"] = { "Vampire" },
		},
		Sea_3 = {
			["Leather + Scrap Metal"] = { "Jungle Pirate" },
			["Demonic Wisp"] = { "Demonic Soul" },
			["Fish Tail"] = { "Fishman Raider", "Fishman Captain" },
			["Conjured Cocoa"] = { "Chocolate Bar Battler", "Cocoa Warrior" },
			["Dragon Scale"] = { "Dragon Crew Archer", "Dragon Crew Warrior" },
			["Gunpowder"] = { "Pistol Billionaire" },
			["Mini Tusk"] = { "Mythological Pirate" },
			["Nightmare Catcher"] = { "Reborn Skeleton", "Living Zombie" },
		}
	},
	Materials = {
		Sea_1 = { "Leather + Scrap Metal", "Angel Wings", "Magma Ore", "Fish Tail" },
		Sea_2 = { "Leather + Scrap Metal", "Radioactive Material", "Ectoplasm", "Mystic Droplet", "Magma Ore", "Vampire Fang" },
		Sea_3 = { "Leather + Scrap Metal", "Demonic Wisp", "Conjured Cocoa", "Dragon Scale", "Gunpowder", "Fish Tail", "Mini Tusk", "Nightmare Catcher" }
	},
	BossNames = {
		Sea_1 = { "The Gorilla King", "Chief", "Yeti", "Vice Admiral", "Warden", "Chief Warden", "Swan", "Magma Admiral", "Fishman Lord", "Wysper", "Thunder God", "Cyborg", "Saw" },
		Sea_2 = { "Diamond", "Jeremy", "Orbitus", "Smoke Admiral", "Awakened Ice Admiral", "Tide Keeper", "Don Swan" },
		Sea_3 = { "Stone", "Kilo Admiral", "Captain Elephant", "Beautiful Pirate", "Cake Queen" }
	},
	MeleeNames = {
		Sea_1 = { "Black Leg", "Electro", "Fishman Karate" },
		Sea_2 = { "Death Step", "Dragon Claw", "Sharkman Karate", "Superhuman" },
		Sea_3 = { "Dragon Talon", "Electric Claw", "Godhuman", "Sanguine Art" }
	},
	Melees = {
		["Black Leg"] = {
			Model = "Dark Step Teacher",
			Npc = "Dark Step Teacher",
			npc = "Dark Step Teacher",
			CFrame = CFrame.new(-1147.284, 4.752, 3816.326),
			cframe = CFrame.new(-1147.284, 4.752, 3816.326),
			Remote = { "BuyBlackLeg" },
			remote = { "BuyBlackLeg" },
			Sea = 1
		},
		["Electro"] = {
			Model = "Mad Scientist",
			Npc = "Mad Scientist",
			npc = "Mad Scientist",
			CFrame = CFrame.new(-4842.112, 717.670, -2623.149),
			cframe = CFrame.new(-4842.112, 717.670, -2623.149),
			Remote = { "BuyElectro" },
			remote = { "BuyElectro" },
			Sea = 1
		},
		["Fishman Karate"] = {
			Model = "Water Kung-fu Teacher",
			Npc = "Water Kung-fu Teacher",
			npc = "Water Kung-fu Teacher",
			CFrame = CFrame.new(61122.652, 18.497, 1568.351),
			cframe = CFrame.new(61122.652, 18.497, 1568.351),
			Remote = { "BuyFishmanKarate" },
			remote = { "BuyFishmanKarate" },
			Sea = 1
		},
		["Dragon Claw"] = {
			Model = "Sabi",
			Npc = "Sabi",
			npc = "Sabi",
			CFrame = CFrame.new(699.029, 185.661, 654.895),
			cframe = CFrame.new(699.029, 185.661, 654.895),
			CFrames = {
				Sea_2 = CFrame.new(699.029, 185.661, 654.895),
			},
			cframes = {
				Sea_2 = CFrame.new(699.029, 185.661, 654.895),
			},
			Remote = { { "BlackbeardReward", "DragonClaw", "1" }, { "BlackbeardReward", "DragonClaw", "2" } },
			remote = { { "BlackbeardReward", "DragonClaw", "1" }, { "BlackbeardReward", "DragonClaw", "2" } },
			Sea = 2
		},
		["Superhuman"] = {
			Model = "Martial Arts Master",
			Npc = "Martial Arts Master",
			npc = "Martial Arts Master",
			CFrame = CFrame.new(1377.125, 246.542, -5189.951),
			cframe = CFrame.new(1377.125, 246.542, -5189.951),
			CFrames = {
				Sea_2 = CFrame.new(1377.125, 246.542, -5189.951),
			},
			cframes = {
				Sea_2 = CFrame.new(1377.125, 246.542, -5189.951),
			},
			Remote = { "BuySuperhuman" },
			remote = { "BuySuperhuman" },
			Sea = 2
		},
		["Death Step"] = {
			Model = "Phoeyu, the Reformed",
			Npc = "Phoeyu, the Reformed",
			npc = "Phoeyu, the Reformed",
			CFrame = CFrame.new(6356.472, 296.100, -6762.771),
			cframe = CFrame.new(6356.472, 296.100, -6762.771),
			CFrames = {
				Sea_2 = CFrame.new(6356.472, 296.100, -6762.771),
			},
			cframes = {
				Sea_2 = CFrame.new(6356.472, 296.100, -6762.771),
			},
			Remote = { "BuyDeathStep" },
			remote = { "BuyDeathStep" },
			Sea = 2
		},
		["Sharkman Karate"] = {
			Model = "Sharkman Teacher",
			Npc = "Sharkman Teacher",
			npc = "Sharkman Teacher",
			CFrame = CFrame.new(-2599.622, 238.198, -10315.998),
			cframe = CFrame.new(-2599.622, 238.198, -10315.998),
			CFrames = {
				Sea_2 = CFrame.new(-2599.622, 238.198, -10315.998),
			},
			cframes = {
				Sea_2 = CFrame.new(-2599.622, 238.198, -10315.998),
			},
			Remote = { "BuySharkmanKarate" },
			remote = { "BuySharkmanKarate" },
			Sea = 2
		},
		["Electric Claw"] = {
			Model = "Previous Hero",
			Npc = "Previous Hero",
			npc = "Previous Hero",
			CFrame = CFrame.new(-10368.514, 331.788, -10134.120),
			cframe = CFrame.new(-10368.514, 331.788, -10134.120),
			CFrames = {
				Sea_3 = CFrame.new(-10368.514, 331.788, -10134.120),
			},
			cframes = {
				Sea_3 = CFrame.new(-10368.514, 331.788, -10134.120),
			},
			Remote = { "BuyElectricClaw" },
			remote = { "BuyElectricClaw" },
			Sea = 3
		},
		["Dragon Talon"] = {
			Model = "Uzoth",
			Npc = "Uzoth",
			npc = "Uzoth",
			CFrame = CFrame.new(-9515.372, 142.130, 5535.089),
			cframe = CFrame.new(-9515.372, 142.130, 5535.089),
			CFrames = {
				Sea_3 = CFrame.new(-9515.372, 142.130, 5535.089),
			},
			cframes = {
				Sea_3 = CFrame.new(-9515.372, 142.130, 5535.089),
			},
			Remote = { "BuyDragonTalon" },
			remote = { "BuyDragonTalon" },
			Sea = 3
		},
		["Godhuman"] = {
			Model = "Ancient Monk",
			Npc = "Ancient Monk",
			npc = "Ancient Monk",
			CFrame = CFrame.new(-12463.870, 374.910, -7523.770),
			cframe = CFrame.new(-12463.870, 374.910, -7523.770),
			CFrames = {
				Sea_3 = CFrame.new(-12463.870, 374.910, -7523.770),
			},
			cframes = {
				Sea_3 = CFrame.new(-12463.870, 374.910, -7523.770),
			},
			Remote = { "BuyGodhuman" },
			remote = { "BuyGodhuman" },
			Sea = 3
		},
		["Sanguine Art"] = {
			Model = "Shafi",
			Npc = "Shafi",
			npc = "Shafi",
			CFrame = CFrame.new(-16548.800, 12.000, 412.300),
			cframe = CFrame.new(-16548.800, 12.000, 412.300),
			CFrames = {
				Sea_3 = CFrame.new(-16548.800, 12.000, 412.300),
			},
			cframes = {
				Sea_3 = CFrame.new(-16548.800, 12.000, 412.300),
			},
			Remote = { { "BuySanguineArt", true }, { "BuySanguineArt" } },
			remote = { { "BuySanguineArt", true }, { "BuySanguineArt" } },
			Sea = 3
		},
	},
	ItemsToBuy = {
		["Frags"] = {
			["Race Rerol"] = { "BlackbeardReward", "Reroll", "2" },
			["Reset Stats"] = { "BlackbeardReward", "Refund", "2" }
		},
		["Ability"] = {
			["Geppo"] = { "BuyHaki", "Geppo" },
			["Buso Haki"] = { "BuyHaki", "Buso" },
			["Soru"] = { "BuyHaki", "Soru" },
			["Observation Haki"] = { "KenTalk", "Buy" }
		},
		["Gun"] = {
			["Slingshot"] = { "BuyItem", "Slingshot" },
			["Musket"] = { "BuyItem", "Musket" },
			["Flintlock"] = { "BuyItem", "Flintlock" },
			["Refined Slingshot"] = { "BuyItem", "Refined Flintlock" },
			["Refined Flintlock"] = { "BuyItem", "Refined Flintlock" },
			["Cannon"] = { "BuyItem", "Cannon" },
			["Kabucha"] = { "BlackbeardReward", "Slingshot", "1" },
			["Bizarre Rifle"] = { "Ectoplasm", "Buy", 1 }
		},
		["Accessory"] = {
			["Black Cape"] = { "Black Cape" },
			["Swordsman Hat"] = { "Swordsman Hat" },
			["Tomoe Ring"] = { "Tomoe Ring" }
		},
		["Sword"] = {
			["Cutlass"] = { "Cutlass" },
			["Katana"] = { "Katana" },
			["Iron Mace"] = { "Iron Mace" },
			["Dual Katana"] = { "Duel Katana" },
			["Triple Katana"] = { "Triple Katana" },
			["Pipe"] = { "Pipe" },
			["Dual-Headed Blade"] = { "Dual-Headed Blade" },
			["Bisento"] = { "Bisento" },
			["Soul Cane"] = { "Soul Cane" },
			["Pole v.2"] = { "ThunderGodTalk" }
		}
	},
	Islands = {
		["Sea 1"] = {
			["Pirate Starter"] = CFrame.new(1047, 15, 1506),
			["Marine Starter"] = CFrame.new(-2728, 25, 2056),
			["Middle Town"] = CFrame.new(-688, 15, 1585),
			["Jungle"] = CFrame.new(-1614, 37, 146),
			["Pirate Village"] = CFrame.new(-1173, 45, 3837),
			["Desert"] = CFrame.new(944, 21, 4373),
			["Frozen Village"] = CFrame.new(1298, 87, -1344),
			["Marine Fortress"] = CFrame.new(-4810, 21, 4359),
			["Colosseum"] = CFrame.new(-1535, 7, -3014),
			["Lower Skylands"] = CFrame.new(-4814, 718, -2551),
			["Skylands"] = CFrame.new(-4652, 873, -1754),
			["Upper Skylands"] = CFrame.new(-7895, 5547, -380),
			["Prison"] = CFrame.new(4870, 6, 736),
			["Magma Village"] = CFrame.new(-5290, 9, 8349),
			["Underwater City"] = CFrame.new(61164, 5, 1820),
			["Fountain City"] = CFrame.new(5757, 91, 4017),
			["Jean-Luc Island"] = CFrame.new(-2850, 7, 5355),
		},
		["Sea 2"] = {
			["The Cafe"] = CFrame.new(-382, 73, 290),
			["First Spot"] = CFrame.new(-11, 29, 2771),
			["Dark Arena"] = CFrame.new(3494, 13, -3259),
			["Don Swan Mansion"] = CFrame.new(-317, 331, 597),
			["Don Swan Room"] = CFrame.new(2285, 15, 905),
			["Green Zone"] = CFrame.new(-2258, 73, -2696),
			["Graveyard"] = CFrame.new(-5552, 194, -776),
			["Snow Mountain"] = CFrame.new(752, 408, -5277),
			["Hot and Cold"] = CFrame.new(-6008, 29, -5018),
			["Cursed Ship"] = CFrame.new(919, 125, 32869),
			["Ice Castle"] = CFrame.new(5505, 40, -6178),
			["Forgotten Island"] = CFrame.new(-3050, 240, -10178),
			["Remote Island"] = CFrame.new(4816, 8, 2863),
		},
		["Sea 3"] = {
			["Mansion"] = CFrame.new(-12471, 374, -7551),
			["Port Town"] = CFrame.new(-340, 21, 5524),
			["Great Tree"] = CFrame.new(2205, 22, -6766),
			["Castle On The Sea"] = CFrame.new(-4980, 314, -3018),
			["Hydra Island"] = CFrame.new(5294, 1005, 391),
			["Floating Turtle"] = CFrame.new(-12528, 332, -8658),
			["Haunted Castle"] = CFrame.new(-9517, 142, 5528),
			["Ice Cream Land"] = CFrame.new(-843, 66, -10944),
			["Peanut Land"] = CFrame.new(-2082, 38, -10190),
			["Cake Land"] = CFrame.new(-1897, 14, -11576),
			["Candy Cane Land"] = CFrame.new(-1094, 64, -14519),
			["Chocolate Land"] = CFrame.new(219, 127, -12604),
			["Tiki Outpost"] = CFrame.new(-16224, 9, 439),
		}
	},
	PortalLocations = {
		Sea_1 = {
			Vector3.new(-7894.62, 5545.49, -380.25),
			Vector3.new(-4607.82, 872.54, -1667.56),
			Vector3.new(61163.85, 11.76, 1819.78),
			Vector3.new(3876.28, 35.11, -1939.32)
		},
		Sea_2 = {
			Vector3.new(-288.46, 306.13, 598),
			Vector3.new(2284.91, 15.15, 905.48),
			Vector3.new(923.21, 126.98, 32852.83),
			Vector3.new(-6508.56, 89.03, -132.84)
		},
		Sea_3 = {
			Vector3.new(-5058.77, 314.52, -3155.88),
			Vector3.new(-12463.87, 374.91, -7523.77),
			Vector3.new(28282.57, 14896.85, 105.1),
			Vector3.new(5661.53, 1013.09, -334.96),
			Vector3.new(5319, 23, -93),
			Vector3.new(5651, 1018, -350),
			Vector3.new(28286, 14897, 103)
		}
	},
	SwordData = {
		["Dark Blade"] = { Rarity = "Mythical", Order = 1 },
		["True Triple Katana"] = { Rarity = "Mythical", Order = 1 },
		["Cursed Dual Katana"] = { Rarity = "Mythical", Order = 1 },
		["Hallow Scythe"] = { Rarity = "Mythical", Order = 1 },
		["Triple Dark Blade"] = { Rarity = "Mythical", Order = 1 },
		["Dog Blade"] = { Rarity = "Mythical", Order = 1 },
		["Rengoku"] = { Rarity = "Legendary", Order = 2 },
		["Yama"] = { Rarity = "Legendary", Order = 2 },
		["Tushita"] = { Rarity = "Legendary", Order = 2 },
		["Buddy Sword"] = { Rarity = "Legendary", Order = 2 },
		["Shark Anchor"] = { Rarity = "Legendary", Order = 2 },
		["Fox Lamp"] = { Rarity = "Legendary", Order = 2 },
		["Dragon Trident"] = { Rarity = "Legendary", Order = 2 },
		["Saber"] = { Rarity = "Legendary", Order = 2 },
		["Canvander"] = { Rarity = "Legendary", Order = 2 },
		["Dark Dagger"] = { Rarity = "Legendary", Order = 2 },
		["Dragonheart"] = { Rarity = "Legendary", Order = 2 },
		["Koko"] = { Rarity = "Legendary", Order = 2 },
		["Midnight Blade"] = { Rarity = "Legendary", Order = 2 },
		["Oroshi"] = { Rarity = "Legendary", Order = 2 },
		["Pole (1st Form)"] = { Rarity = "Legendary", Order = 2 },
		["Pole (2nd Form)"] = { Rarity = "Legendary", Order = 2 },
		["Saishi"] = { Rarity = "Legendary", Order = 2 },
		["Shizu"] = { Rarity = "Legendary", Order = 2 },
		["Longsword"] = { Rarity = "Legendary", Order = 2 },
		["Pipe"] = { Rarity = "Legendary", Order = 2 },
		["Soul Cane"] = { Rarity = "Legendary", Order = 2 },
		["Trident"] = { Rarity = "Legendary", Order = 2 },
		["Wardens Sword"] = { Rarity = "Legendary", Order = 2 },
		["Bisento"] = { Rarity = "Legendary", Order = 2 },
		["Triple Katana"] = { Rarity = "Legendary", Order = 2 },
		["Twin Hooks"] = { Rarity = "Legendary", Order = 2 },
		["Dual-Headed Blade"] = { Rarity = "Legendary", Order = 2 },
		["Flail"] = { Rarity = "Legendary", Order = 2 },
		["Gravity Blade"] = { Rarity = "Legendary", Order = 2 },
		["Spikey Trident"] = { Rarity = "Rare", Order = 3 },
		["Fishing Trophy"] = { Rarity = "Rare", Order = 3 },
		["Shark Saw"] = { Rarity = "Rare", Order = 3 },
		["Iron Mace"] = { Rarity = "Uncommon", Order = 4 },
		["Cutlass"] = { Rarity = "Common", Order = 5 },
		["Katana"] = { Rarity = "Common", Order = 5 },
		["Dual Katana"] = { Rarity = "Common", Order = 5 },
	},
	BoatsList = {
		'Dinghy',
		'PirateSloop',
		'PirateBrigade',
		'PirateGrandBrigade',
		'MarineSloop',
		'MarineBrigade',
		'MarineGrandBrigade',
		'Beast Hunter',
		'Lantern',
		'Guardian',
		'Grand Brigade',
		'Sloop',
		'The Sentinel'
	},
	ZoneList = {
		'Level 1',
		'Level 2',
		'Level 3',
		'Level 4',
		'Level 5',
		'Level 6',
		'Infinite'
	},
	SeaEventTargets = {
		"Terror Shark",
		"Sea Beast",
		"Shark",
		"Piranha",
		"Fish Crew Member",
		"Pirate Brigade",
		"Pirate Grand Brigade",
		"Ghost Ship"
	},
	RodsList = {
		"Fishing Rod",
		"Gold Rod",
		"Shark Rod",
		"Shell Rod",
		"Treasure Rod",
		"Shark (Corrupted)",
		"Shell (Celestial)"
	},
	BaitsList = {
		"Basic Bait",
		"Kelp Bait",
		"Good Bait",
		"Abyssal Bait",
		"Frozen Bait",
		"Epic Bait",
		"Carnivore Bait"
	},
	DungeonCards = {
		"Hyper",
		"Overflow",
		"Fortress",
		"Shadow",
		"Sniper",
		"Lifesteal",
		"Unbreakable",
		"Health",
		"Defense",
		"Armor",
		"Melee",
		"Sword",
		"Fruit",
		"Gun"
	},
	TrainMethods = {
		"Bones",
		"Cakes"
	},
	LegendarySwordNames = {
		"Shizu",
		"Oroshi",
		"Saishi"
	},
	BossHopNames = {
		"Greybeard",
		"Darkbeard",
		"Cursed Captain",
		"rip_indra True Form",
		"Soul Reaper",
		"Cake Prince",
		"Dough King",
		"Tyrant of the Skies"
	},
	BossMap = {
		["Greybeard"] = "Greybeard",
		["Darkbeard"] = "Darkbeard",
		["Cursed Captain"] = "CursedCaptain",
		["rip_indra True Form"] = "Ripindra",
		["Soul Reaper"] = "SoulReaper",
		["Cake Prince"] = "CakePrince",
		["Dough King"] = "DoughKing",
		["Tyrant of the Skies"] = "Tyrant"
	},
	ScrollList = {
		"Common Scroll",
		"Rare Scroll",
		"Legendary Scroll",
		"Mythical Scroll"
	},
	ChestTiers = {
		"Diamond",
		"Gold",
		"Silver"
	},
	IgnoreNPC = {
		"Quest",
		"Boat",
		"Home"
	},
	DracoSequence = {
		"Relic1",
		"EndRelic1",
		"Relic2",
		"EndRelic2",
		"Relic3",
		"EndRelic3"
	},
	SwordList = {
		"Shizu",
		"Saishi",
		"Oroshi"
	},
	DealerFruitList = {
		"Rocket-Rocket",
		"Spin-Spin",
		"Blade-Blade",
		"Spring-Spring",
		"Bomb-Bomb",
		"Smoke-Smoke",
		"Spike-Spike",
		"Flame-Flame",
		"Ice-Ice",
		"Sand-Sand",
		"Dark-Dark",
		"Diamond-Diamond",
		"Rubber-Rubber",
		"Eagle-Eagle",
		"Light-Light",
		"Ghost-Ghost",
		"Magma-Magma",
		"Quake-Quake",
		"Love-Love",
		"Spider-Spider",
		"Sound-Sound",
		"Mammoth-Mammoth",
		"Buddha-Buddha",
		"Creation-Creation",
		"Phoenix-Phoenix",
		"Portal-Portal",
		"Lightning-Lightning",
		"Pain-Pain",
		"Blizzard-Blizzard",
		"Gravity-Gravity",
		"T-Rex-T-Rex",
		"Shadow-Shadow",
		"Venom-Venom",
		"Gas-Gas",
		"Spirit-Spirit",
		"Tiger-Tiger",
		"Dough-Dough",
		"Yeti-Yeti",
		"Kitsune-Kitsune",
		"Control-Control",
		"Dragon-Dragon",
		"Leopard-Leopard",
		"Skull-Skull",
		"Paw-Paw",
		"Gravity Beast-Gravity Beast",
		"Barrier-Barrier",
		"Bomb-Bomb",
		"Op Op-Op Op",
	}
}
-- ═════════════ [AXIOM] LONGHIHI HYPERISLAND (ham rieng de khong dung gioi han 200 local) ═════════════
function KaitunHyperIsland()
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")

local LocalPlayer = Players.LocalPlayer

local function getGuiParent()
	local ok, hui = pcall(function()
		return gethui and gethui()
	end)
	if ok and hui then
		return hui
	end
	local coreOk, coreGui = pcall(function()
		return game:GetService("CoreGui")
	end)
	if coreOk and coreGui then
		local testOk = pcall(function()
			local probe = Instance.new("Folder")
			probe.Name = "__LonghihiProbe"
			probe.Parent = coreGui
			probe:Destroy()
		end)
		if testOk then
			return coreGui
		end
	end
	return LocalPlayer:WaitForChild("PlayerGui")
end

local GuiParent = getGuiParent()

local function cleanupExisting(container)
	if not container then
		return
	end
	local existing = container:FindFirstChild("KaitunDynamicIslandUI")
	if existing then
		existing:Destroy()
	end
end

cleanupExisting(GuiParent)
pcall(function()
	cleanupExisting(game:GetService("CoreGui"))
end)
if LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui") then
	cleanupExisting(LocalPlayer.PlayerGui)
end

local oldBlur = Lighting:FindFirstChild("KaitunLoadBlur")
if oldBlur then
	oldBlur:Destroy()
end

local oldAudioFolder = SoundService:FindFirstChild("LonghihiLoadingAudio")
if oldAudioFolder then
	oldAudioFolder:Destroy()
end

pcall(function()
	local cam = workspace.CurrentCamera
	if cam then
		local oldGlassBlur = cam:FindFirstChild("LonghihiLiquidGlassBlur")
		if oldGlassBlur then
			oldGlassBlur:Destroy()
		end
		local oldGlassDof = cam:FindFirstChild("LonghihiLiquidGlassDOF")
		if oldGlassDof then
			oldGlassDof:Destroy()
		end
	end
end)

local AudioFolder = Instance.new("Folder")
AudioFolder.Name = "LonghihiLoadingAudio"
AudioFolder.Parent = SoundService

local function playOneShotSound(assetId, volume, pitch)
	pcall(function()
		if not AudioFolder or not AudioFolder.Parent then
			return
		end
		local snd = Instance.new("Sound")
		snd.SoundId = assetId
		snd.Volume = volume or 0.25
		snd.PlaybackSpeed = pitch or 1
		snd.Looped = false
		snd.Parent = AudioFolder
		snd:Play()
		task.delay(3.2, function()
			if snd and snd.Parent then
				snd:Destroy()
			end
		end)
	end)
end

local function startAmbientLeavesSound()
	local created = nil
	pcall(function()
		if not AudioFolder or not AudioFolder.Parent then
			return
		end
		local snd = Instance.new("Sound")
		snd.Name = "LeavesWindLoop"
		snd.SoundId = "rbxassetid://9116258071"
		snd.Volume = 0
		snd.PlaybackSpeed = 0.94
		snd.Looped = true
		snd.Parent = AudioFolder
		snd:Play()
		created = snd
	end)
	return created
end

local Theme = {
	Void = Color3.fromRGB(9, 7, 8),
	Lacquer = Color3.fromRGB(13, 10, 11),
	Card = Color3.fromRGB(20, 15, 16),
	Hover = Color3.fromRGB(29, 21, 23),
	ChipObtained = Color3.fromRGB(18, 28, 22),
	ChipMissing = Color3.fromRGB(19, 15, 16),
	Bark = Color3.fromRGB(56, 30, 28),
	BarkLight = Color3.fromRGB(78, 44, 40),
	LeafGreen = Color3.fromRGB(98, 178, 112),
	PureWhite = Color3.fromRGB(255, 255, 255),
	Vermilion = Color3.fromRGB(186, 38, 46),
	Crimson = Color3.fromRGB(216, 58, 64),
	Gold = Color3.fromRGB(238, 200, 118),
	PaleGold = Color3.fromRGB(248, 229, 180),
	Blossom = Color3.fromRGB(240, 178, 186),
	DaoLight = Color3.fromRGB(255, 214, 224),
	DaoMid = Color3.fromRGB(252, 182, 198),
	DaoDeep = Color3.fromRGB(242, 138, 162),
	Ivory = Color3.fromRGB(248, 243, 234),
	Muted = Color3.fromRGB(168, 154, 144),
	Dim = Color3.fromRGB(110, 98, 92),
	Black = Color3.fromRGB(0, 0, 0),
	RailBg = Color3.fromRGB(36, 26, 28),
	SwitchOff = Color3.fromRGB(34, 24, 26),
	BeliGreen = Color3.fromRGB(82, 224, 134),
	DynamicDot = Color3.fromRGB(72, 232, 128),
	FragPurple = Color3.fromRGB(186, 132, 255),
	MasteryCyan = Color3.fromRGB(108, 206, 255),
	FruitPink = Color3.fromRGB(242, 136, 194),
	AlertRed = Color3.fromRGB(242, 92, 98),
}

local activeTweens = setmetatable({}, { __mode = "k" })

local function tween(obj, duration, props, style, direction)
	if not obj or not obj.Parent then
		return nil
	end
	if activeTweens[obj] then
		pcall(function()
			activeTweens[obj]:Cancel()
		end)
	end
	local info = TweenInfo.new(
		duration or 0.3,
		style or Enum.EasingStyle.Exponential,
		direction or Enum.EasingDirection.Out
	)
	local t = TweenService:Create(obj, info, props)
	activeTweens[obj] = t
	t:Play()
	return t
end

local function make(className, props, parent)
	local inst = Instance.new(className)
	if props then
		for k, v in pairs(props) do
			inst[k] = v
		end
	end
	if parent then
		inst.Parent = parent
	end
	return inst
end

local function addCorner(parent, radius)
	return make("UICorner", {
		CornerRadius = typeof(radius) == "UDim" and radius or UDim.new(0, radius or 12),
	}, parent)
end

local function addStroke(parent, color, thickness, transparency)
	return make("UIStroke", {
		Color = color or Theme.Gold,
		Thickness = thickness or 1,
		Transparency = transparency ~= nil and transparency or 0.78,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	}, parent)
end

local function addGradient(parent, colors, rotation, transparencySeq)
	local keypoints = {}
	if #colors == 2 then
		keypoints = {
			ColorSequenceKeypoint.new(0, colors[1]),
			ColorSequenceKeypoint.new(1, colors[2]),
		}
	else
		for i, c in ipairs(colors) do
			local alpha = (i - 1) / math.max(1, #colors - 1)
			table.insert(keypoints, ColorSequenceKeypoint.new(alpha, c))
		end
	end
	local props = {
		Color = ColorSequence.new(keypoints),
		Rotation = rotation or 0,
	}
	if transparencySeq then
		props.Transparency = transparencySeq
	end
	return make("UIGradient", props, parent)
end

local function clamp(x, minVal, maxVal)
	if x < minVal then
		return minVal
	elseif x > maxVal then
		return maxVal
	end
	return x
end

local function formatNumber(n)
	local rounded = math.floor(n + 0.5)
	local s = tostring(rounded)
	local formatted = s
	while true do
		local nextStr, count = string.gsub(formatted, "^(-?%d+)(%d%d%d)", "%1,%2")
		formatted = nextStr
		if count == 0 then
			break
		end
	end
	return formatted
end

local function formatShort(n)
	if n >= 1e9 then
		return string.format("%.2fB", n / 1e9)
	elseif n >= 1e6 then
		return string.format("%.1fM", n / 1e6)
	elseif n >= 1e3 then
		return string.format("%.1fK", n / 1e3)
	end
	return tostring(math.floor(n))
end

local function formatSessionDuration(sec)
	local s = math.max(0, math.floor(sec))
	local h = math.floor(s / 3600)
	local m = math.floor((s % 3600) / 60)
	local rem = s % 60
	return string.format("%dh %02dm %02ds", h, m, rem)
end

local ESC = string.char(27)

local function ansiColor(code, text)
	return ESC .. "[" .. tostring(code) .. "m" .. tostring(text) .. ESC .. "[0m"
end

local function ansiBlock(lines)
	return "```ansi\n" .. table.concat(lines, "\n") .. "\n```"
end

local function buildDynamicGreenDot(parent, zIndex)
	local holder = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(14, 14),
		BackgroundTransparency = 1,
		ZIndex = zIndex or 57,
	}, parent)

	local halo = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(13, 13),
		BackgroundColor3 = Theme.BeliGreen,
		BackgroundTransparency = 0.72,
		BorderSizePixel = 0,
		ZIndex = zIndex or 57,
	}, holder)
	addCorner(halo, 99)

	local core = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(7, 7),
		BackgroundColor3 = Theme.DynamicDot,
		BorderSizePixel = 0,
		ZIndex = (zIndex or 57) + 1,
	}, holder)
	addCorner(core, 99)

	return holder, halo
end

local function buildHoaMaiIcon(parent, sizePx, zIndex, petalTransparency)
	local container = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(sizePx, sizePx),
		BackgroundTransparency = 1,
		ZIndex = zIndex or 56,
	}, parent)

	local petals = {}
	local petalW = math.max(3, math.floor(sizePx * 0.34))
	local petalH = math.max(4, math.floor(sizePx * 0.44))
	local radius = sizePx * 0.25

	for i = 1, 5 do
		local angleDeg = (i - 1) * 72 - 90
		local rad = math.rad(angleDeg)
		local px = math.cos(rad) * radius
		local py = math.sin(rad) * radius
		local petal = make("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, px, 0.5, py),
			Size = UDim2.fromOffset(petalW, petalH),
			Rotation = angleDeg + 90,
			BackgroundColor3 = Theme.Gold,
			BackgroundTransparency = petalTransparency or 0,
			BorderSizePixel = 0,
			ZIndex = zIndex or 56,
		}, container)
		addCorner(petal, 99)
		addGradient(petal, { Theme.PaleGold, Theme.Gold }, 90)
		petals[i] = {
			inst = petal,
			targetSize = UDim2.fromOffset(petalW, petalH),
		}
	end

	local stamenSize = math.max(3, math.floor(sizePx * 0.22))
	local stamen = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(stamenSize, stamenSize),
		BackgroundColor3 = Theme.Vermilion,
		BackgroundTransparency = petalTransparency or 0,
		BorderSizePixel = 0,
		ZIndex = (zIndex or 56) + 1,
	}, container)
	addCorner(stamen, 99)

	return container, petals, stamen
end

local function buildHoaDaoBlossom(parent, sizePx, pos, toneIndex, zIndex)
	local container = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = pos,
		Size = UDim2.fromOffset(sizePx, sizePx),
		BackgroundTransparency = 1,
		ZIndex = zIndex or 104,
	}, parent)

	local topTone = toneIndex == 1 and Theme.DaoLight or (toneIndex == 2 and Theme.DaoMid or Theme.Blossom)
	local botTone = toneIndex == 3 and Theme.DaoMid or Theme.DaoDeep

	local petals = {}
	local petalW = math.max(3, math.floor(sizePx * 0.36))
	local petalH = math.max(4, math.floor(sizePx * 0.45))
	local radius = sizePx * 0.26

	for i = 1, 5 do
		local angleDeg = (i - 1) * 72 - 90
		local rad = math.rad(angleDeg)
		local px = math.cos(rad) * radius
		local py = math.sin(rad) * radius
		local petal = make("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, px, 0.5, py),
			Size = UDim2.fromOffset(0, 0),
			Rotation = angleDeg + 90,
			BackgroundColor3 = topTone,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = zIndex or 104,
		}, container)
		addCorner(petal, 99)
		addGradient(petal, { topTone, botTone }, 90)
		petals[i] = {
			inst = petal,
			targetSize = UDim2.fromOffset(petalW, petalH),
		}
	end

	local stSz = math.max(3, math.floor(sizePx * 0.2))
	local stamen = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(0, 0),
		BackgroundColor3 = Theme.PaleGold,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = (zIndex or 104) + 1,
	}, container)
	addCorner(stamen, 99)

	return {
		container = container,
		petals = petals,
		stamen = stamen,
		stamenTarget = UDim2.fromOffset(stSz, stSz),
	}
end

local function buildPeachBranch(parent, isRight, zIndex)
	local w, h = 340, 290
	local restPos = isRight and UDim2.new(1, 14, 1, 14) or UDim2.new(0, -14, 1, 14)
	local offPos = isRight and UDim2.new(1, 360, 1, 110) or UDim2.new(0, -360, 1, 110)

	local holder = make("Frame", {
		AnchorPoint = isRight and Vector2.new(1, 1) or Vector2.new(0, 1),
		Position = offPos,
		Size = UDim2.fromOffset(w, h),
		BackgroundTransparency = 1,
		ZIndex = zIndex or 103,
	}, parent)

	local scaleInst = make("UIScale", {
		Scale = 1,
	}, holder)

	local function mx(x)
		return isRight and (w - x) or x
	end

	local function mrot(r)
		return isRight and -r or r
	end

	local segDefs = {
		{ x = 44, y = 266, bw = 82, bh = 16, rot = -74, col = Theme.Bark },
		{ x = 64, y = 212, bw = 84, bh = 12, rot = -56, col = Theme.Bark },
		{ x = 104, y = 166, bw = 90, bh = 9, rot = -34, col = Theme.Bark },
		{ x = 172, y = 136, bw = 86, bh = 6, rot = -16, col = Theme.BarkLight },
		{ x = 246, y = 122, bw = 74, bh = 4, rot = -6, col = Theme.BarkLight },
		{ x = 88, y = 114, bw = 88, bh = 6, rot = -68, col = Theme.Bark },
		{ x = 114, y = 58, bw = 64, bh = 4, rot = -46, col = Theme.BarkLight },
		{ x = 148, y = 188, bw = 88, bh = 5, rot = -8, col = Theme.BarkLight },
		{ x = 228, y = 186, bw = 72, bh = 3.5, rot = 8, col = Theme.BarkLight },
	}

	local branchSegs = {}
	for _, s in ipairs(segDefs) do
		local seg = make("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset(mx(s.x), s.y),
			Size = UDim2.fromOffset(s.bw, s.bh),
			Rotation = mrot(s.rot),
			BackgroundColor3 = s.col,
			BorderSizePixel = 0,
			ZIndex = zIndex or 103,
		}, holder)
		addCorner(seg, 99)
		table.insert(branchSegs, seg)
	end

	local blossomDefs = {
		{ x = 132, y = 36, sz = 24, tone = 1 },
		{ x = 106, y = 52, sz = 28, tone = 2 },
		{ x = 78, y = 66, sz = 22, tone = 3 },
		{ x = 138, y = 68, sz = 24, tone = 1 },
		{ x = 92, y = 94, sz = 26, tone = 2 },
		{ x = 60, y = 98, sz = 20, tone = 1 },
		{ x = 122, y = 110, sz = 25, tone = 3 },
		{ x = 160, y = 114, sz = 26, tone = 1 },
		{ x = 194, y = 102, sz = 22, tone = 2 },
		{ x = 224, y = 112, sz = 24, tone = 1 },
		{ x = 258, y = 108, sz = 20, tone = 3 },
		{ x = 282, y = 124, sz = 18, tone = 2 },
		{ x = 242, y = 136, sz = 22, tone = 1 },
		{ x = 198, y = 138, sz = 25, tone = 2 },
		{ x = 148, y = 144, sz = 24, tone = 1 },
		{ x = 104, y = 142, sz = 22, tone = 3 },
		{ x = 68, y = 148, sz = 20, tone = 1 },
		{ x = 44, y = 172, sz = 18, tone = 2 },
		{ x = 126, y = 178, sz = 23, tone = 1 },
		{ x = 166, y = 176, sz = 24, tone = 3 },
		{ x = 206, y = 172, sz = 22, tone = 2 },
		{ x = 244, y = 176, sz = 20, tone = 1 },
		{ x = 270, y = 190, sz = 17, tone = 2 },
		{ x = 184, y = 202, sz = 19, tone = 3 },
		{ x = 144, y = 204, sz = 17, tone = 1 },
		{ x = 86, y = 194, sz = 18, tone = 2 },
	}

	local blossoms = {}
	for _, bd in ipairs(blossomDefs) do
		local b = buildHoaDaoBlossom(holder, bd.sz, UDim2.fromOffset(mx(bd.x), bd.y), bd.tone, (zIndex or 103) + 1)
		table.insert(blossoms, b)
	end

	local budDefs = {
		{ x = 148, y = 26, rot = -24 },
		{ x = 296, y = 118, rot = 12 },
		{ x = 284, y = 194, rot = 20 },
		{ x = 56, y = 84, rot = -55 },
		{ x = 182, y = 88, rot = -18 },
		{ x = 110, y = 212, rot = -30 },
	}
	local buds = {}
	for _, budDef in ipairs(budDefs) do
		local bud = make("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset(mx(budDef.x), budDef.y),
			Size = UDim2.fromOffset(6, 9),
			Rotation = mrot(budDef.rot),
			BackgroundColor3 = Theme.DaoDeep,
			BorderSizePixel = 0,
			ZIndex = (zIndex or 103) + 1,
		}, holder)
		addCorner(bud, 99)
		table.insert(buds, bud)
	end

	local leafDefs = {
		{ x = 122, y = 44, rot = 35 },
		{ x = 210, y = 104, rot = -25 },
		{ x = 266, y = 132, rot = 28 },
		{ x = 176, y = 160, rot = -40 },
		{ x = 232, y = 192, rot = 18 },
		{ x = 76, y = 126, rot = -50 },
		{ x = 138, y = 194, rot = 42 },
	}
	for _, lf in ipairs(leafDefs) do
		local leaf = make("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset(mx(lf.x), lf.y),
			Size = UDim2.fromOffset(9, 4),
			Rotation = mrot(lf.rot),
			BackgroundColor3 = Theme.LeafGreen,
			BackgroundTransparency = 0.2,
			BorderSizePixel = 0,
			ZIndex = (zIndex or 103) + 1,
		}, holder)
		addCorner(leaf, 99)
	end

	return {
		holder = holder,
		scale = scaleInst,
		restPos = restPos,
		offPos = offPos,
		segs = branchSegs,
		blossoms = blossoms,
		buds = buds,
		isRight = isRight,
	}
end

local function spawnFireworkBurst(parent, xScale, yScale, isGold, zIndex, withAudio)
	if withAudio ~= false then
		playOneShotSound("rbxassetid://3802269741", 0.2, 1.08 + math.random() * 0.28)
	end

	local burst = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(xScale, yScale),
		Size = UDim2.fromOffset(10, 10),
		BackgroundTransparency = 1,
		ZIndex = zIndex or 102,
	}, parent)

	local primaryColor = isGold and Theme.PaleGold or Theme.DaoMid
	local secondaryColor = isGold and Theme.Gold or Theme.Crimson

	local flash = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(16, 16),
		BackgroundColor3 = Theme.PureWhite,
		BackgroundTransparency = 0.15,
		BorderSizePixel = 0,
		ZIndex = zIndex or 102,
	}, burst)
	addCorner(flash, 99)
	tween(flash, 0.45, { Size = UDim2.fromOffset(56, 56), BackgroundTransparency = 1 }, Enum.EasingStyle.Quad)

	for i = 1, 16 do
		local angleDeg = (i - 1) * 22.5
		local rad = math.rad(angleDeg)
		local dist = (i % 2 == 0) and 86 or 58
		local streak = make("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(i % 2 == 0 and 14 or 9, 2),
			Rotation = angleDeg,
			BackgroundColor3 = i % 2 == 0 and primaryColor or secondaryColor,
			BackgroundTransparency = 0.05,
			BorderSizePixel = 0,
			ZIndex = (zIndex or 102) + 1,
		}, burst)
		addCorner(streak, 99)
		tween(streak, 0.78, {
			Position = UDim2.new(0.5, math.cos(rad) * dist, 0.5, math.sin(rad) * dist),
			Size = UDim2.fromOffset(3, 2),
			BackgroundTransparency = 1,
		}, Enum.EasingStyle.Exponential)
	end

	task.delay(0.84, function()
		if burst and burst.Parent then
			burst:Destroy()
		end
	end)
end

local function launchFireworkRocket(parent, targetX, targetY, isGold, zIndex)
	if not parent or not parent.Parent then
		return
	end
	local rocket = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(targetX, 0.88),
		Size = UDim2.fromOffset(3, 18),
		BackgroundColor3 = Theme.PureWhite,
		BackgroundTransparency = 0.1,
		BorderSizePixel = 0,
		ZIndex = zIndex or 102,
	}, parent)
	addCorner(rocket, 99)
	addGradient(rocket, { Theme.PureWhite, isGold and Theme.Gold or Theme.Crimson }, 90, NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0),
		NumberSequenceKeypoint.new(1, 0.85),
	}))

	tween(rocket, 0.36, { Position = UDim2.fromScale(targetX, targetY), BackgroundTransparency = 0.35 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	task.delay(0.35, function()
		if rocket and rocket.Parent then
			rocket:Destroy()
		end
		if parent and parent.Parent and parent.Visible then
			spawnFireworkBurst(parent, targetX, targetY, isGold, zIndex, true)
		end
	end)
end

local function spawnSkyMeteor(parent, zIndex)
	if not parent or not parent.Parent then
		return
	end
	local startX = 0.25 + math.random() * 0.65
	local startY = 0.08 + math.random() * 0.25
	local meteor = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(startX, startY),
		Size = UDim2.fromOffset(78, 2),
		Rotation = -26,
		BackgroundColor3 = Theme.PureWhite,
		BackgroundTransparency = 0.15,
		BorderSizePixel = 0,
		ZIndex = zIndex or 102,
	}, parent)
	addCorner(meteor, 99)
	addGradient(meteor, { Theme.PureWhite, Theme.PureWhite }, 0, NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0),
		NumberSequenceKeypoint.new(0.35, 0.45),
		NumberSequenceKeypoint.new(1, 1),
	}))

	tween(meteor, 0.62, {
		Position = UDim2.fromScale(startX - 0.24, startY + 0.16),
		BackgroundTransparency = 1,
	}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

	task.delay(0.66, function()
		if meteor and meteor.Parent then
			meteor:Destroy()
		end
	end)
end

local function buildArrowIcon(parent, color, zIndex)
	local holder = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(14, 14),
		BackgroundTransparency = 1,
		ZIndex = zIndex or 58,
	}, parent)

	local stem = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.45, 0, 0.5, 0),
		Size = UDim2.fromOffset(10, 2),
		BackgroundColor3 = color or Theme.Gold,
		BorderSizePixel = 0,
		ZIndex = zIndex or 58,
	}, holder)
	addCorner(stem, 99)

	local topWing = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.64, 0, 0.34, 0),
		Size = UDim2.fromOffset(7, 2),
		Rotation = 45,
		BackgroundColor3 = color or Theme.Gold,
		BorderSizePixel = 0,
		ZIndex = zIndex or 58,
	}, holder)
	addCorner(topWing, 99)

	local botWing = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.64, 0, 0.66, 0),
		Size = UDim2.fromOffset(7, 2),
		Rotation = -45,
		BackgroundColor3 = color or Theme.Gold,
		BorderSizePixel = 0,
		ZIndex = zIndex or 58,
	}, holder)
	addCorner(botWing, 99)

	return holder
end

local function buildCheckIcon(parent, color, zIndex)
	local holder = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(14, 14),
		BackgroundTransparency = 1,
		ZIndex = zIndex or 58,
	}, parent)

	local legLeft = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.32, 0, 0.58, 0),
		Size = UDim2.fromOffset(6, 2),
		Rotation = 45,
		BackgroundColor3 = color or Theme.BeliGreen,
		BorderSizePixel = 0,
		ZIndex = zIndex or 58,
	}, holder)
	addCorner(legLeft, 99)

	local legRight = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.6, 0, 0.46, 0),
		Size = UDim2.fromOffset(10, 2),
		Rotation = -45,
		BackgroundColor3 = color or Theme.BeliGreen,
		BorderSizePixel = 0,
		ZIndex = zIndex or 58,
	}, holder)
	addCorner(legRight, 99)

	return holder
end

local function buildTargetIcon(parent, color, zIndex)
	local holder = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(16, 16),
		BackgroundTransparency = 1,
		ZIndex = zIndex or 58,
	}, parent)

	local outer = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(14, 14),
		BackgroundTransparency = 1,
		ZIndex = zIndex or 58,
	}, holder)
	addCorner(outer, 99)
	addStroke(outer, color or Theme.Gold, 1.4, 0.1)

	local dot = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(4, 4),
		BackgroundColor3 = color or Theme.Gold,
		BorderSizePixel = 0,
		ZIndex = (zIndex or 58) + 1,
	}, holder)
	addCorner(dot, 99)

	return holder, outer
end

local function buildSignalIcon(parent, color, zIndex)
	local holder = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(14, 14),
		BackgroundTransparency = 1,
		ZIndex = zIndex or 58,
	}, parent)

	local core = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(4, 4),
		BackgroundColor3 = color or Theme.Gold,
		BorderSizePixel = 0,
		ZIndex = zIndex or 58,
	}, holder)
	addCorner(core, 99)

	local ring1 = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(10, 10),
		BackgroundTransparency = 1,
		ZIndex = zIndex or 58,
	}, holder)
	addCorner(ring1, 99)
	addStroke(ring1, color or Theme.Gold, 1.1, 0.35)

	local ring2 = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(15, 15),
		BackgroundTransparency = 1,
		ZIndex = zIndex or 58,
	}, holder)
	addCorner(ring2, 99)
	addStroke(ring2, color or Theme.Gold, 1, 0.65)

	return holder
end

local function buildLantern(parent, pos, scaleVal, zIndex)
	local s = scaleVal or 1
	local pivot = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = pos,
		Size = UDim2.fromOffset(math.floor(32 * s), math.floor(92 * s)),
		BackgroundTransparency = 1,
		ZIndex = zIndex or 103,
	}, parent)

	make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.fromScale(0.5, 0),
		Size = UDim2.fromOffset(1, math.floor(26 * s)),
		BackgroundColor3 = Theme.Gold,
		BackgroundTransparency = 0.42,
		BorderSizePixel = 0,
		ZIndex = zIndex or 103,
	}, pivot)

	local capTop = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, math.floor(25 * s)),
		Size = UDim2.fromOffset(math.floor(14 * s), 3),
		BackgroundColor3 = Theme.Gold,
		BackgroundTransparency = 0.1,
		BorderSizePixel = 0,
		ZIndex = (zIndex or 103) + 2,
	}, pivot)
	addCorner(capTop, 2)

	local body = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, math.floor(27 * s)),
		Size = UDim2.fromOffset(math.floor(26 * s), math.floor(32 * s)),
		BackgroundColor3 = Theme.Vermilion,
		BackgroundTransparency = 0.06,
		BorderSizePixel = 0,
		ZIndex = (zIndex or 103) + 1,
	}, pivot)
	addCorner(body, math.floor(13 * s))
	addGradient(body, { Theme.Crimson, Color3.fromRGB(122, 22, 28) }, 90)
	addStroke(body, Theme.Gold, 1, 0.45)

	local rib = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(math.floor(11 * s), math.floor(28 * s)),
		BackgroundTransparency = 1,
		ZIndex = (zIndex or 103) + 2,
	}, body)
	addCorner(rib, 99)
	addStroke(rib, Theme.Gold, 1, 0.72)

	local capBot = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, math.floor(58 * s)),
		Size = UDim2.fromOffset(math.floor(14 * s), 3),
		BackgroundColor3 = Theme.Gold,
		BackgroundTransparency = 0.1,
		BorderSizePixel = 0,
		ZIndex = (zIndex or 103) + 2,
	}, pivot)
	addCorner(capBot, 2)

	local tassel = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, math.floor(61 * s)),
		Size = UDim2.fromOffset(2, math.floor(18 * s)),
		BackgroundColor3 = Theme.Gold,
		BackgroundTransparency = 0.22,
		BorderSizePixel = 0,
		ZIndex = zIndex or 103,
	}, pivot)
	addCorner(tassel, 99)

	return pivot
end

local ScreenGui = make("ScreenGui", {
	Name = "KaitunDynamicIslandUI",
	IgnoreGuiInset = true,
	ResetOnSpawn = false,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	DisplayOrder = 999,
}, GuiParent)

local connections = {}

local function trackConn(conn)
	table.insert(connections, conn)
	return conn
end

local AccountName = LocalPlayer and LocalPlayer.Name or "Guest"
local AccountId = LocalPlayer and LocalPlayer.UserId or 0
local SafeAccountName = string.gsub(AccountName, "[^%w_%-]", "_")

local KaitunData = {
	isRealGame = false,
	account = AccountName,
	level = 0,
	sea = "Sea1",
	seaDisplay = "Sea 1",
	race = "?",
	fruit = "Không có",
	beli = 0,
	fragments = 0,
	mastery = 0,
	currentTask = "Đang khởi động",
	loadout = {},
	collection = {
		{ label = "Cursed Dual Katana", short = "CDK", obtained = false },
		{ label = "Valkyrie Helm", short = "Valkyrie", obtained = false },
		{ label = "Skull Guitar", short = "Skull Guitar", obtained = false },
		{ label = "Mirror Fractal", short = "Fractal", obtained = false },
	},
	progress = {
		{ label = "Godhuman", short = "Godhuman", obtained = false },
		{ label = "Shark Anchor", short = "Shark Anchor", obtained = false },
		{ label = "Saber", short = "Saber", obtained = false },
		{ label = "Pull Lever", short = "Lever", obtained = false },
	},
	ability = {}, accessory = {}, auraSkin = {}, bloxFruit = {}, fightingStyle = {},
	gun = {}, material = {}, raceList = {}, sword = {}, title = {},
}

local State = {
	mode = "IDLE",
	token = 0,
	expanded = false,
	expandedTab = "OVERVIEW",
	lastNonExpandedMode = "IDLE",
	autoLoop = false,
	loadingActive = false,
	loadingSkip = false,
	xpProgress = 0,
	islandName = "Chocolate Land",
	targetMob = "Cocoa Warrior",
	flightStartDist = 650,
	flightDist = 0,
	flightSpeed = 350,
	flightDest = "Chocolate Land",
	combatKills = 0,
	combatMax = 0,
	bossName = "rip_indra True Form",
	bossHp = 0.84,
	bossDist = 840,
	fruitName = "Kitsune Fruit",
	fruitLocation = "Haunted Castle",
	fruitDist = 520,
	fruitStartDist = 520,
	questBeli = 15250,
	questExp = 48500000,
	questFrag = 150,
	webhookTitle = "Report sent",
	webhookTag = "OK",
	sessionStart = os.clock(),
	fps = 60,
	ping = 42,
	graphicsMode = "NORMAL",
	glassBlurEnabled = true,
	showBlossoms = true,
	settingsStatus = "Active: Low (Normal)",
}

local ownedLookup = {}
local lastInvScan = 0
local Isle, showView, switchState, SkinHook

local function detectSea(level)
	local pid = game.PlaceId
	if pid == 2753915549 then
		return "Sea1", "Sea 1"
	elseif pid == 4442272183 then
		return "Sea2", "Sea 2"
	elseif pid == 7449423635 then
		return "Sea3", "Sea 3"
	end
	if level >= 1500 then
		return "Sea3", "Sea 3"
	elseif level >= 700 then
		return "Sea2", "Sea 2"
	end
	return "Sea1", "Sea 1"
end

local function hasOwnedItem(keywords)
	for _, kw in ipairs(keywords) do
		local low = string.lower(kw)
		if ownedLookup[low] then
			return true
		end
		for nameKey, _ in pairs(ownedLookup) do
			if string.find(nameKey, low, 1, true) then
				return true
			end
		end
	end
	return false
end

local function scanCoreStats()
	pcall(function()
		local dataFolder = LocalPlayer and LocalPlayer:FindFirstChild("Data")
		if dataFolder then
			local lvlObj = dataFolder:FindFirstChild("Level")
			local beliObj = dataFolder:FindFirstChild("Beli")
			local fragObj = dataFolder:FindFirstChild("Fragments")
			local raceObj = dataFolder:FindFirstChild("Race")
			local fruitObj = dataFolder:FindFirstChild("DevilFruit")

			if lvlObj and type(lvlObj.Value) == "number" and lvlObj.Value > 0 then
				KaitunData.isRealGame = true
				KaitunData.level = lvlObj.Value
				KaitunData.sea, KaitunData.seaDisplay = detectSea(KaitunData.level)
			end
			if beliObj and type(beliObj.Value) == "number" then
				KaitunData.beli = beliObj.Value
			end
			if fragObj and type(fragObj.Value) == "number" then
				KaitunData.fragments = fragObj.Value
			end
			if raceObj and type(raceObj.Value) == "string" and #raceObj.Value > 0 then
				KaitunData.race = raceObj.Value
				KaitunData.raceList = { raceObj.Value .. " x1" }
			end
			if fruitObj and type(fruitObj.Value) == "string" and #fruitObj.Value > 0 then
				KaitunData.fruit = fruitObj.Value
			elseif KaitunData.isRealGame then
				KaitunData.fruit = "None"
			end
		end
	end)

	pcall(function()
		local items = {}
		local bestMastery = nil
		local equippedMastery = nil

		local function scanTools(container, isChar)
			if not container then
				return
			end
			for _, child in ipairs(container:GetChildren()) do
				if child:IsA("Tool") then
					table.insert(items, child.Name)
					ownedLookup[string.lower(child.Name)] = true
					local lvlVal = child:FindFirstChild("Level")
					if lvlVal and type(lvlVal.Value) == "number" then
						if isChar then
							equippedMastery = lvlVal.Value
						end
						if not bestMastery or lvlVal.Value > bestMastery then
							bestMastery = lvlVal.Value
						end
					end
				end
			end
		end

		scanTools(LocalPlayer and LocalPlayer:FindFirstChild("Backpack"), false)
		scanTools(LocalPlayer and LocalPlayer.Character, true)

		if #items > 0 then
			KaitunData.loadout = items
		end
		if equippedMastery then
			KaitunData.mastery = equippedMastery
		elseif bestMastery then
			KaitunData.mastery = bestMastery
		end
	end)

	pcall(function()
		local pGui = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
		local mainGui = pGui and pGui:FindFirstChild("Main")
		local questGui = mainGui and mainGui:FindFirstChild("Quest")
		if questGui and questGui.Visible then
			local container = questGui:FindFirstChild("Container")
			local qTitle = container and container:FindFirstChild("QuestTitle")
			local titleLbl = qTitle and qTitle:FindFirstChild("Title")
			if titleLbl and type(titleLbl.Text) == "string" and #titleLbl.Text > 0 then
				KaitunData.currentTask = titleLbl.Text
				local cur, tot = string.match(titleLbl.Text, "(%d+)%s*/%s*(%d+)")
				if cur and tot then
					State.combatKills = tonumber(cur) or State.combatKills
					State.combatMax = tonumber(tot) or State.combatMax
				end
			end
		end
	end)
end

local function scanInventoryRemote(force)
	local now = os.clock()
	if not force and (now - lastInvScan) < 30 then
		return
	end
	lastInvScan = now

	pcall(function()
		local remotes = ReplicatedStorage:FindFirstChild("Remotes")
		local commF = remotes and remotes:FindFirstChild("CommF_")
		if commF and commF:IsA("RemoteFunction") then
			local inv = commF:InvokeServer("getInventory")
			if type(inv) == "table" and #inv > 0 then
				local buckets = {
					Sword = {},
					Gun = {},
					Accessory = {},
					Material = {},
					["Blox Fruit"] = {},
				}
				for _, entry in ipairs(inv) do
					if type(entry) == "table" and entry.Name then
						ownedLookup[string.lower(entry.Name)] = true
						local t = entry.Type
						local cnt = entry.Count or 1
						local mst = entry.Mastery
						if t == "Sword" then
							table.insert(buckets.Sword, string.format("%s x%d | Mastery %d", entry.Name, cnt, mst or 1))
						elseif t == "Gun" then
							table.insert(buckets.Gun, string.format("%s x%d | Mastery %d", entry.Name, cnt, mst or 1))
						elseif t == "Wear" then
							table.insert(buckets.Accessory, string.format("%s x%d", entry.Name, cnt))
						elseif t == "Material" then
							table.insert(buckets.Material, string.format("%s x%d", entry.Name, cnt))
						elseif t == "Blox Fruit" then
							table.insert(buckets["Blox Fruit"], string.format("%s x%d | Mastery %d", entry.Name, cnt, mst or 1))
						end
					end
				end
				if #buckets.Sword > 0 then
					KaitunData.sword = buckets.Sword
				end
				if #buckets.Gun > 0 then
					KaitunData.gun = buckets.Gun
				end
				if #buckets.Accessory > 0 then
					KaitunData.accessory = buckets.Accessory
				end
				if #buckets.Material > 0 then
					KaitunData.material = buckets.Material
				end
				if #buckets["Blox Fruit"] > 0 then
					KaitunData.bloxFruit = buckets["Blox Fruit"]
				end
			end
		end
	end)

	local before = {}
	for _, list in ipairs({ KaitunData.collection, KaitunData.progress }) do
		for _, it in ipairs(list) do before[it] = it.obtained end
	end

	if KaitunData.isRealGame then
		KaitunData.collection[1].obtained = hasOwnedItem({ "cursed dual katana" })
		KaitunData.collection[2].obtained = hasOwnedItem({ "valkyrie helm" })
		KaitunData.collection[3].obtained = hasOwnedItem({ "skull guitar", "soul guitar" })
		KaitunData.collection[4].obtained = hasOwnedItem({ "mirror fractal" })
		KaitunData.progress[1].obtained = hasOwnedItem({ "godhuman" })
		KaitunData.progress[2].obtained = hasOwnedItem({ "shark anchor" })
		KaitunData.progress[3].obtained = hasOwnedItem({ "saber" })
	end
	-- bỏ qua lần quét đầu (Isle chưa tạo)
	if Isle then
		for it, had in pairs(before) do
			if it.obtained and not had then
				Isle.api.Success({ Title = "Đã có đồ mới", Content = it.label, Icon = "bag" })
			end
		end
	end
end

scanCoreStats()
scanInventoryRemote(true)

local WebhookConfig = {
	url = "",
	enabled = false,
	intervalMin = 10,
	onLevelUp = true,
	onBoss = true,
	onFruit = true,
}

local function hasFileSystem()
	local ok = pcall(function()
		return type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"
	end)
	return ok
end

local RootFolder = "longhihi_hub"
local WebhookFolder = "longhihi_hub/webhooks"
local AccountWebhookFile = WebhookFolder .. "/" .. tostring(AccountId) .. "_" .. SafeAccountName .. ".json"
local AccountStoreKey = tostring(AccountId) .. "_" .. SafeAccountName

local function ensureWebhookFolders()
	if not hasFileSystem() then
		return false
	end
	pcall(function()
		if type(isfolder) == "function" and type(makefolder) == "function" then
			if not isfolder(RootFolder) then
				makefolder(RootFolder)
			end
			if not isfolder(WebhookFolder) then
				makefolder(WebhookFolder)
			end
		end
	end)
	return true
end

local function loadAccountWebhook()
	if hasFileSystem() then
		ensureWebhookFolders()
		local ok, raw = pcall(function()
			if isfile(AccountWebhookFile) then
				return readfile(AccountWebhookFile)
			end
			return nil
		end)
		if ok and type(raw) == "string" and #raw > 2 then
			local decOk, parsed = pcall(function()
				return HttpService:JSONDecode(raw)
			end)
			if decOk and type(parsed) == "table" then
				WebhookConfig.url = type(parsed.url) == "string" and parsed.url or ""
				WebhookConfig.enabled = parsed.enabled == true
				WebhookConfig.intervalMin = type(parsed.intervalMin) == "number" and parsed.intervalMin or 10
				WebhookConfig.onLevelUp = parsed.onLevelUp ~= false
				WebhookConfig.onBoss = parsed.onBoss ~= false
				WebhookConfig.onFruit = parsed.onFruit ~= false
				return true, "Saved for " .. AccountName
			end
		end
		return false, "Ready for " .. AccountName
	end

	if type(_G.LonghihiWebhookStore) == "table" and type(_G.LonghihiWebhookStore[AccountStoreKey]) == "table" then
		local saved = _G.LonghihiWebhookStore[AccountStoreKey]
		WebhookConfig.url = type(saved.url) == "string" and saved.url or ""
		WebhookConfig.enabled = saved.enabled == true
		WebhookConfig.intervalMin = type(saved.intervalMin) == "number" and saved.intervalMin or 10
		WebhookConfig.onLevelUp = saved.onLevelUp ~= false
		WebhookConfig.onBoss = saved.onBoss ~= false
		WebhookConfig.onFruit = saved.onFruit ~= false
		return true, "Session saved for " .. AccountName
	end
	return false, "Ready for " .. AccountName
end

local function saveAccountWebhook()
	local payload = {
		accountName = AccountName,
		accountId = AccountId,
		url = WebhookConfig.url,
		enabled = WebhookConfig.enabled,
		intervalMin = WebhookConfig.intervalMin,
		onLevelUp = WebhookConfig.onLevelUp,
		onBoss = WebhookConfig.onBoss,
		onFruit = WebhookConfig.onFruit,
	}

	if hasFileSystem() then
		ensureWebhookFolders()
		local ok = pcall(function()
			writefile(AccountWebhookFile, HttpService:JSONEncode(payload))
		end)
		if ok then
			return true, "Saved: " .. AccountWebhookFile
		end
	end

	if type(_G.LonghihiWebhookStore) ~= "table" then
		_G.LonghihiWebhookStore = {}
	end
	_G.LonghihiWebhookStore[AccountStoreKey] = payload
	return true, "Saved for " .. AccountName .. " (session)"
end

local function getHttpRequestFunc()
	local candidates = {}
	pcall(function()
		if syn and type(syn.request) == "function" then
			table.insert(candidates, syn.request)
		end
	end)
	pcall(function()
		if http and type(http.request) == "function" then
			table.insert(candidates, http.request)
		end
	end)
	pcall(function()
		if type(http_request) == "function" then
			table.insert(candidates, http_request)
		end
	end)
	pcall(function()
		if fluxus and type(fluxus.request) == "function" then
			table.insert(candidates, fluxus.request)
		end
	end)
	pcall(function()
		if type(request) == "function" then
			table.insert(candidates, request)
		end
	end)
	return candidates[1]
end

local _, initialWebhookStatus = loadAccountWebhook()
local lastWebhookStatusText = initialWebhookStatus

local function formatCappedList(list, colorCode, maxItems)
	local limit = maxItems or 6
	local lines = {}
	local shown = 0
	for i, item in ipairs(list) do
		if i > limit then
			break
		end
		table.insert(lines, ansiColor(colorCode, item))
		shown += 1
	end
	local extra = #list - shown
	if extra > 0 then
		table.insert(lines, ansiColor(colorCode, string.format("+%d more", extra)))
	end
	if #lines == 0 then
		table.insert(lines, ansiColor(colorCode, "None"))
	end
	return ansiBlock(lines), shown, #list
end

local function formatRedGoldChecklist(items)
	local lines = {}
	for _, entry in ipairs(items) do
		if entry.obtained then
			table.insert(lines, ansiColor("1;33", entry.label .. ": Obtained"))
		else
			table.insert(lines, ansiColor("31", entry.label .. ": Missing"))
		end
	end
	return ansiBlock(lines)
end

local function buildKaitunWebhookEmbed(customTitle)
	scanCoreStats()
	scanInventoryRemote(false)

	local abilText, abS, abT = formatCappedList(KaitunData.ability, "33", 6)
	local accText, acS, acT = formatCappedList(KaitunData.accessory, "31", 6)
	local auraText, auS, auT = formatCappedList(KaitunData.auraSkin, "31", 6)
	local fruitText, frS, frT = formatCappedList(KaitunData.bloxFruit, "31", 6)
	local fsText, fsS, fsT = formatCappedList(KaitunData.fightingStyle, "33", 6)
	local gunText, gnS, gnT = formatCappedList(KaitunData.gun, "31", 6)
	local matText, mtS, mtT = formatCappedList(KaitunData.material, "33", 6)
	local raceText, rcS, rcT = formatCappedList(KaitunData.raceList, "31", 6)
	local swordText, swS, swT = formatCappedList(KaitunData.sword, "33", 6)
	local titleText, tlS, tlT = formatCappedList(KaitunData.title, "33", 6)

	local totalShown = abS + acS + auS + frS + fsS + gnS + mtS + rcS + swS + tlS
	local totalAll = abT + acT + auT + frT + fsT + gnT + mtT + rcT + swT + tlT

	local loadoutJoined = table.concat(KaitunData.loadout, ", ")

	local embed = {
		title = customTitle or "Blox Fruits | Kaitun Status",
		color = 12200494,
		fields = {
			{
				name = "Account",
				value = ansiBlock({ ansiColor("1;33", AccountName) }),
				inline = true,
			},
			{
				name = "Level / Sea",
				value = ansiBlock({ ansiColor("33", string.format("%s / %s", formatNumber(KaitunData.level), KaitunData.sea)) }),
				inline = true,
			},
			{
				name = "Race / Fruit",
				value = ansiBlock({ ansiColor("31", string.format("%s / %s", KaitunData.race, KaitunData.fruit)) }),
				inline = true,
			},
			{
				name = "Beli",
				value = ansiBlock({ ansiColor("1;33", formatNumber(KaitunData.beli)) }),
				inline = true,
			},
			{
				name = "Fragments",
				value = ansiBlock({ ansiColor("1;31", formatNumber(KaitunData.fragments)) }),
				inline = true,
			},
			{
				name = "Session Time",
				value = ansiBlock({ ansiColor("33", formatSessionDuration(os.clock() - State.sessionStart)) }),
				inline = true,
			},
			{
				name = "Current Task",
				value = ansiBlock({ ansiColor("1;33", KaitunData.currentTask) }),
				inline = false,
			},
			{
				name = "Current Loadout",
				value = ansiBlock({ ansiColor("33", loadoutJoined) }),
				inline = true,
			},
			{
				name = "Collection",
				value = formatRedGoldChecklist(KaitunData.collection),
				inline = true,
			},
			{
				name = "Progress",
				value = formatRedGoldChecklist(KaitunData.progress),
				inline = true,
			},
			{
				name = "Ability",
				value = abilText,
				inline = true,
			},
			{
				name = "Accessory",
				value = accText,
				inline = true,
			},
			{
				name = "Aura Skin",
				value = auraText,
				inline = true,
			},
			{
				name = "Blox Fruit",
				value = fruitText,
				inline = true,
			},
			{
				name = "Fighting Style",
				value = fsText,
				inline = true,
			},
			{
				name = "Gun",
				value = gunText,
				inline = true,
			},
			{
				name = "Material",
				value = matText,
				inline = true,
			},
			{
				name = "Race",
				value = raceText,
				inline = true,
			},
			{
				name = "Sword",
				value = swordText,
				inline = true,
			},
			{
				name = "Title",
				value = titleText,
				inline = false,
			},
		},
		footer = {
			text = string.format("longhihi hub | Kaitun | Inventory: %d/%d entries shown", totalShown, totalAll),
		},
	}

	return {
		username = "longhihi hub",
		embeds = { embed },
	}
end

local IslandRoot = make("Frame", {
	Name = "IslandRoot",
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0, 14),
	Size = UDim2.fromOffset(126, 37),
	BackgroundTransparency = 1,
	Visible = false,
	ZIndex = 90, -- trên panel test (70) để panel không nuốt chạm của island
}, ScreenGui)

local IslandScale = make("UIScale", {
	Scale = 1,
}, IslandRoot)

-- [THIẾT BỊ] tự co theo iPhone / iPad / PC / laptop, tính lại khi xoay máy hoặc đổi cỡ cửa sổ
-- k: hệ số cho island + check GUI + pill; pk: hệ số cho panel test
local Device = (function()
	local D = { k = 1, pk = 1, kind = "PC" }
	function D.update()
		local size = ScreenGui.AbsoluteSize
		local w, h = size.X, size.Y
		if w < 100 or h < 100 then return false end -- chưa có kích thước thật
		local short = math.min(w, h)
		local base
		if UserInputService.TouchEnabled and not UserInputService.MouseEnabled then
			if short < 600 then
				D.kind, base = "PHONE", math.clamp(short / 400, 0.8, 1)
			else
				D.kind, base = "TABLET", math.clamp(short / 700, 1.1, 1.3)
			end
		else
			D.kind, base = "PC", math.clamp(h / 800, 1, 1.35)
		end
		-- không bao giờ to hơn màn hình: check GUI 512x274, panel 286x358
		D.k = math.max(0.55, math.min(base, (w - 16) / 512, (h - 30) / 288))
		D.pk = math.max(0.55, math.min(base, (w - 16) / 286, (h - 16) / 358))
		return true
	end
	D.update()
	IslandScale.Scale = D.k
	return D
end)()

local IslandShadow = make("Frame", {
	Name = "IslandShadow",
	Visible = false,
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 2),
	Size = UDim2.new(1, 8, 1, 8),
	BackgroundColor3 = Theme.Black,
	BackgroundTransparency = 0.68,
	BorderSizePixel = 0,
	ZIndex = 48,
}, IslandRoot)
local IslandShadowCorner = addCorner(IslandShadow, 23)

local IslandMain = make("Frame", {
	Name = "IslandMain",
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = Theme.Lacquer,
	BackgroundTransparency = 0.02,
	BorderSizePixel = 0,
	ClipsDescendants = true,
	ZIndex = 50,
}, IslandRoot)
local IslandCorner = addCorner(IslandMain, 19)

local IslandMainGrad = addGradient(IslandMain, {
	Color3.fromRGB(18, 13, 14),
	Color3.fromRGB(11, 8, 9),
}, 90)
IslandMainGrad.Name = "IslandMainGrad"

local GlassFill = make("Frame", {
	Name = "GlassFill",
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = Theme.PureWhite,
	BackgroundTransparency = 0.89,
	BorderSizePixel = 0,
	Visible = false,
	ZIndex = 50,
}, IslandMain)
addCorner(GlassFill, 19)
addGradient(GlassFill, {
	Theme.PureWhite,
	Color3.fromRGB(235, 244, 255),
	Theme.PureWhite,
}, 90, NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0),
	NumberSequenceKeypoint.new(0.45, 0.35),
	NumberSequenceKeypoint.new(1, 0.15),
}))

local GlassPointerGlow = make("Frame", {
	Name = "GlassPointerGlow",
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(170, 170),
	BackgroundColor3 = Theme.PureWhite,
	BackgroundTransparency = 0.94,
	BorderSizePixel = 0,
	Visible = false,
	ZIndex = 51,
}, IslandMain)
addCorner(GlassPointerGlow, 999)
addGradient(GlassPointerGlow, { Theme.PureWhite, Theme.PureWhite, Theme.PureWhite }, 35, NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0.68),
	NumberSequenceKeypoint.new(0.5, 0),
	NumberSequenceKeypoint.new(1, 0.68),
}))

local IslandStroke = addStroke(IslandMain, Theme.Gold, 1, 0.72)
local IslandStrokeGrad = addGradient(IslandStroke, {
	Theme.Dim,
	Theme.Gold,
	Theme.PaleGold,
	Theme.Dim,
}, 0, NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0.78),
	NumberSequenceKeypoint.new(0.4, 0.72),
	NumberSequenceKeypoint.new(0.5, 0.22),
	NumberSequenceKeypoint.new(0.6, 0.72),
	NumberSequenceKeypoint.new(1, 0.78),
}))

local IslandTopHairline = make("Frame", {
	Name = "TopHairline",
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0, 1),
	Size = UDim2.new(0.58, 0, 0, 1),
	BackgroundColor3 = Theme.PaleGold,
	BackgroundTransparency = 0.88,
	BorderSizePixel = 0,
	ZIndex = 53,
}, IslandMain)
addGradient(IslandTopHairline, { Theme.PaleGold, Theme.PaleGold, Theme.PaleGold }, 0, NumberSequence.new({
	NumberSequenceKeypoint.new(0, 1),
	NumberSequenceKeypoint.new(0.5, 0),
	NumberSequenceKeypoint.new(1, 1),
}))

local IslandShimmer = make("Frame", {
	Name = "IslandShimmer",
	Position = UDim2.new(-0.5, 0, 0, 0),
	Size = UDim2.new(0.4, 0, 1, 0),
	BackgroundColor3 = Theme.PaleGold,
	BackgroundTransparency = 0.96,
	BorderSizePixel = 0,
	ZIndex = 51,
}, IslandMain)
addGradient(IslandShimmer, { Theme.Gold, Theme.PaleGold, Theme.Gold }, 20, NumberSequence.new({
	NumberSequenceKeypoint.new(0, 1),
	NumberSequenceKeypoint.new(0.5, 0.6),
	NumberSequenceKeypoint.new(1, 1),
}))

local IslandContent = make("Frame", {
	Name = "IslandContent",
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	ZIndex = 54,
}, IslandMain)

local IslandHitbox = make("TextButton", {
	Name = "IslandHitbox",
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	Text = "",
	AutoButtonColor = false,
	ZIndex = 60,
}, IslandMain)

local function setIslandRimTone(isAlert)
	-- viền kính trắng mờ kiểu ui Siri (mode cao)
	if State.graphicsMode == "HIGH" and not isAlert then
		IslandStroke.Thickness = 1
		IslandStroke.Color = Theme.PureWhite
		IslandStroke.Transparency = 0.86
		IslandStrokeGrad.Color = ColorSequence.new(Theme.PureWhite)
		IslandStrokeGrad.Transparency = NumberSequence.new(0)
		return
	end
	-- [QM-FARM] FX bỏ vòng hào quang | State.ringGlow = true để bật lại | gắn tại: setIslandRimTone
	if not State.ringGlow and not isAlert then
		IslandStroke.Transparency = 1
		return
	end
	IslandStrokeGrad.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.78),
		NumberSequenceKeypoint.new(0.4, 0.72),
		NumberSequenceKeypoint.new(0.5, 0.22),
		NumberSequenceKeypoint.new(0.6, 0.72),
		NumberSequenceKeypoint.new(1, 0.78),
	})
	if State.graphicsMode == "HIGH" then
		IslandStroke.Thickness = 1.2
		if isAlert then
			IslandStroke.Color = Theme.PureWhite
			IslandStroke.Transparency = 0.28
			IslandStrokeGrad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Theme.Crimson),
				ColorSequenceKeypoint.new(0.42, Theme.PureWhite),
				ColorSequenceKeypoint.new(0.5, Theme.PaleGold),
				ColorSequenceKeypoint.new(0.58, Theme.PureWhite),
				ColorSequenceKeypoint.new(1, Theme.Crimson),
			})
		else
			IslandStroke.Color = Theme.PureWhite
			IslandStroke.Transparency = 0.36
			IslandStrokeGrad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(172, 194, 218)),
				ColorSequenceKeypoint.new(0.35, Theme.PureWhite),
				ColorSequenceKeypoint.new(0.5, Theme.PaleGold),
				ColorSequenceKeypoint.new(0.65, Theme.PureWhite),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(172, 194, 218)),
			})
		end
		return
	end
	IslandStroke.Thickness = 1
	IslandStroke.Transparency = 0.72
	if isAlert then
		IslandStroke.Color = Theme.Crimson
		IslandStrokeGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Theme.Dim),
			ColorSequenceKeypoint.new(0.4, Theme.Crimson),
			ColorSequenceKeypoint.new(0.5, Theme.Gold),
			ColorSequenceKeypoint.new(0.6, Theme.Crimson),
			ColorSequenceKeypoint.new(1, Theme.Dim),
		})
	else
		IslandStroke.Color = Theme.Gold
		IslandStrokeGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Theme.Dim),
			ColorSequenceKeypoint.new(0.4, Theme.Gold),
			ColorSequenceKeypoint.new(0.5, Theme.PaleGold),
			ColorSequenceKeypoint.new(0.6, Theme.Gold),
			ColorSequenceKeypoint.new(1, Theme.Dim),
		})
	end
end

local function triggerShimmerSweep()
	IslandShimmer.Position = UDim2.new(-0.5, 0, 0, 0)
	IslandShimmer.BackgroundTransparency = 0.9
	tween(IslandShimmer, 0.78, {
		Position = UDim2.new(1.15, 0, 0, 0),
		BackgroundTransparency = 0.99,
	}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
end

local activeViewTick = nil
local currentViewFrame = nil
local viewConnections = {}
local expandedWhStatusLbl = nil
local LiquidGlassSys

local function clearViewConnections()
	for _, c in ipairs(viewConnections) do
		if typeof(c) == "RBXScriptConnection" then
			c:Disconnect()
		end
	end
	table.clear(viewConnections)
	activeViewTick = nil
	expandedWhStatusLbl = nil
end

local function makeSealBadge(parent, sizePx, bgColor, strokeColor, zIndex)
	local badge = make("Frame", {
		Size = UDim2.fromOffset(sizePx, sizePx),
		BackgroundColor3 = bgColor,
		BackgroundTransparency = 0.08,
		BorderSizePixel = 0,
		ZIndex = zIndex or 56,
	}, parent)
	addCorner(badge, sizePx / 2)
	addStroke(badge, strokeColor or Theme.Gold, 1, 0.52)
	return badge
end

local morphSpring = { y = 14, vy = 0, ty = 14, w = 126, h = 37, r = 19, x = 0, vw = 0, vh = 0, vr = 0, vx = 0, tw = 126, th = 37, tr = 19, tx = 0, resp = 0.36, damp = 0.74, busy = false }
local Motion = {}
do
	local jobs = {}
	-- lò xo từ 0 đến 1, apply(p) tự nội suy
	function Motion.spring(key, resp, damp, apply, delay)
		jobs[key] = { x = 0, v = 0, o = 2 * math.pi / resp, d = damp, apply = apply, wait = delay or 0 }
		pcall(apply, 0)
	end
	trackConn(RunService.RenderStepped:Connect(function(dt)
		dt = math.min(dt, 1 / 20)
		for key, j in pairs(jobs) do
			if j.wait > 0 then
				j.wait -= dt
			else
				j.x, j.v = Motion.step(j.x, j.v, 1, j.o, j.d, dt)
				if math.abs(1 - j.x) < 0.001 and math.abs(j.v) < 0.02 then
					j.x = 1
					jobs[key] = nil
				end
				pcall(j.apply, j.x)
			end
		end
	end))
end

-- [QM-FARM] FX smooth-spring + stack-in | Thanhduy Stage17_38 (PillBloom) | gắn tại: sau khối Motion
Motion.FX = { HeaderDot = false, Veil = true, FixedContent = true, GlassRail = true, Bloom = true, StackIn = true }

-- nghiệm chính xác của lò xo: mượt như nhau ở 30/60/120 FPS
function Motion.step(x, v, goal, omega, damp, dt)
	local d = x - goal
	if damp < 0.999 then
		local wd = omega * math.sqrt(1 - damp * damp)
		local e = math.exp(-damp * omega * dt)
		local c, sn = math.cos(wd * dt), math.sin(wd * dt)
		return goal + e * (d * c + (v + damp * omega * d) / wd * sn),
			e * (v * c - (omega * omega * d + damp * omega * v) / wd * sn)
	end
	local e = math.exp(-omega * dt)
	local k = v + omega * d
	return goal + (d + k * dt) * e, (v - omega * k * dt) * e
end

-- giữ nội dung đúng kích thước đích để layout không tính lại mỗi khung
function Motion.fit(view, w, h)
	if not (Motion.FX.FixedContent and view and view.Parent) then return end
	view.AnchorPoint = Vector2.new(0.5, 0)
	view.Position = UDim2.fromScale(0.5, 0)
	view.Size = UDim2.fromOffset(w, h)
end

-- màn che tan dần, giả hiệu ứng nội dung mờ -> nét trong video
function Motion.veil(parent, radius)
	if not Motion.FX.Veil then return end
	local old = parent:FindFirstChild("SwapVeil")
	if old then old:Destroy() end
	local veil = make("Frame", { Name = "SwapVeil", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(6, 5, 10), BackgroundTransparency = 0.04, BorderSizePixel = 0, ZIndex = 200 }, parent)
	addCorner(veil, radius)
	Motion.spring(veil, 0.52, 1, function(p)
		veil.BackgroundTransparency = math.clamp(0.04 + 0.96 * p, 0, 1)
		if p == 1 then veil:Destroy() end
	end)
end

do
	local function smooth(t)
		t = math.clamp(t, 0, 1)
		return t * t * (3 - 2 * t)
	end
	local function ease(closing, t)
		t = math.clamp(t, 0, 1)
		if closing then
			return smooth(t) - 0.035 * math.sin(math.pi * math.clamp(t / 0.20, 0, 1))
		end
		return 0.65 * (1 - (1 - t) ^ 2.6) + 0.35 * smooth(t) + 0.04 * math.sin(math.pi * math.clamp((t - 0.55) / 0.45, 0, 1))
	end

	-- dropdown bung tròn: hình học lấy từ LiquidMotion.PillBloom.Solve
	function Motion.bloom(menu, c)
		local driver, items, progress
		local function collect()
			items = {}
			for _, o in ipairs(menu:GetDescendants()) do
				if o:IsA("TextLabel") then
					table.insert(items, { o, "TextTransparency", o.TextTransparency })
				elseif o:IsA("UIStroke") then
					table.insert(items, { o, "Transparency", o.Transparency })
				elseif o:IsA("GuiObject") then
					table.insert(items, { o, "BackgroundTransparency", o.BackgroundTransparency })
				end
			end
		end
		local function shape(p)
			if not menu.Parent then return end
			progress = p
			local pc, over = math.clamp(p, 0, 1), math.max(p - 1, 0)
			local bud = c.pillH * 0.9
			local early = smooth(pc / 0.24)
			local wf = 0.30 * early + 0.70 * smooth((pc - 0.10) / 0.90)
			local hf = 0.34 * early + 0.66 * smooth(pc / 0.96)
			local pulse = math.sin(math.pi * math.clamp(pc / 0.5, 0, 1))
			local w = math.max(bud, bud + (c.w - bud) * wf - 3 * pulse + over * c.w * 0.35)
			local h = math.max(bud, bud + (c.h - bud) * hf + 7 * pulse + over * c.h * 0.35)
			local cx = c.ox + (c.x + c.w / 2 - c.ox) * smooth(pc / 0.84)
			local cy = c.oy + (c.y + c.h / 2 - c.oy) * smooth(pc / 0.62)
			local half = math.min(w, h) / 2
			local radius = math.max(5, half + (12 - half) * smooth((pc - 0.35) / 0.65))
			menu.Position = UDim2.fromOffset(cx + w / 2, cy - h / 2) -- AnchorPoint (1, 0)
			menu.Size = UDim2.fromOffset(w, h)
			for _, o in ipairs(menu:GetDescendants()) do
				if o:IsA("UICorner") and (o.Parent == menu or (o.Parent.Parent == menu and o.Parent.Size == UDim2.fromScale(1, 1))) then
					o.CornerRadius = UDim.new(0, radius)
				end
			end
			local shown = smooth((pc - 0.45) / 0.35)
			for _, it in ipairs(items) do
				if it[1].Parent then it[1][it[2]] = 1 - (1 - it[3]) * shown end
			end
		end
		return function(closing)
			if not items then collect() end
			if driver then driver:Destroy() end
			local d = Instance.new("NumberValue")
			driver = d
			local start = progress or 1
			d.Changed:Connect(function(t)
				if closing then
					shape(math.max(0, start * (1 - ease(true, t))))
				else
					shape(ease(false, t))
				end
			end)
			if not closing then shape(0) end
			TweenService:Create(d, TweenInfo.new(closing and 0.44 or 0.66, Enum.EasingStyle.Linear), { Value = 1 }):Play()
		end
	end
end

-- thông báo kiểu iOS mở khoá: thẻ trồi từ đáy, so le, chồng lên nhau
do
	local dock, token = nil, 0
	function Motion.stackIn(cards, high)
		if not Motion.FX.StackIn then return end
		token += 1
		local mine = token
		if dock then dock:Destroy() end
		dock = make("Frame", { Name = "StackInDock", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -28), Size = UDim2.fromOffset(312, #cards * 66), BackgroundTransparency = 1, ZIndex = 150 }, ScreenGui)
		local made = {}
		for i, card in ipairs(cards) do
			local y = (i - 1) * 66
			local g = make("CanvasGroup", { AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, y + 110), Size = UDim2.fromOffset(304, 58), BackgroundColor3 = high and Color3.fromRGB(58, 48, 92) or Color3.fromRGB(34, 16, 24), BackgroundTransparency = high and 0.22 or 0.04, BorderSizePixel = 0, GroupTransparency = 1, ZIndex = 151 }, dock)
			addCorner(g, 18)
			local stroke = addStroke(g, Color3.new(1, 1, 1), 1, high and 0.45 or 0.85)
			if high then
				addGradient(stroke, { Color3.fromRGB(120, 200, 255), Color3.new(1, 1, 1), Color3.fromRGB(255, 140, 210) }, 20)
			end
			local badge = make("Frame", { Position = UDim2.fromOffset(12, 12), Size = UDim2.fromOffset(34, 34), BackgroundColor3 = card.color, BorderSizePixel = 0, ZIndex = 152 }, g)
			addCorner(badge, 10)
			make("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Font = Enum.Font.GothamBlack, Text = card.glyph, TextColor3 = Color3.new(1, 1, 1), TextSize = 16, ZIndex = 153 }, badge)
			make("TextLabel", { Position = UDim2.fromOffset(58, 11), Size = UDim2.new(1, -70, 0, 17), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = card.title, TextColor3 = Color3.new(1, 1, 1), TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 152 }, g)
			make("TextLabel", { Position = UDim2.fromOffset(58, 30), Size = UDim2.new(1, -70, 0, 15), BackgroundTransparency = 1, Font = Enum.Font.Gotham, Text = card.sub, TextColor3 = Color3.fromRGB(198, 194, 214), TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 152 }, g)
			local sc = make("UIScale", { Scale = 0.86 }, g)
			made[i] = { g = g, y = y, sc = sc }
			Motion.spring(g, 0.52, 0.72, function(p)
				g.Position = UDim2.new(0.5, 0, 0, y + 110 * (1 - p))
				g.GroupTransparency = math.clamp(1 - p * 1.4, 0, 1)
				sc.Scale = 0.86 + 0.14 * p
			end, (i - 1) * 0.09)
		end
		task.delay(3.2, function()
			if token ~= mine or not dock then return end
			for i, m in ipairs(made) do
				Motion.spring(m.g, 0.34, 1, function(p)
					m.g.Position = UDim2.new(0.5, 0, 0, m.y + 70 * p)
					m.g.GroupTransparency = math.clamp(p, 0, 1)
					m.sc.Scale = 1 - 0.1 * p
				end, (#made - i) * 0.05)
			end
			task.delay(0.6, function()
				if token == mine and dock then dock:Destroy() dock = nil end
			end)
		end)
	end
end

local function morphIsland(width, height, radius, isAlert)
	setIslandRimTone(isAlert)
	local m = morphSpring
	local grow = width * height > m.w * m.h
	if not m.busy then
		local sz = IslandRoot.Size
		if sz.X.Offset > 0 then m.w, m.h = sz.X.Offset, sz.Y.Offset end
	end
	m.tw, m.th, m.tr = width, height, radius
	m.ty = 14
	m.resp, m.damp = grow and 0.45 or 0.38, grow and 0.76 or 0.9
	m.busy = true
	m.skip = 1 -- bỏ 1 khung dựng UI, tránh nhảy bước
	if SkinHook then SkinHook(width, height) end
end

trackConn(RunService.RenderStepped:Connect(function(dt)
	local m = morphSpring
	if not m.busy then return end
	if m.skip and m.skip > 0 then m.skip -= 1 return end
	dt = math.min(dt, 1 / 30)
	local omega = 2 * math.pi / m.resp
	for _, k in ipairs({ "w", "h", "r", "x", "y" }) do
		local v = "v" .. k
		m[k], m[v] = Motion.step(m[k], m[v], m["t" .. k], omega, m.damp, dt)
	end
	if math.abs(m.tw - m.w) + math.abs(m.th - m.h) + math.abs(m.tx - m.x) + math.abs(m.ty - m.y) < 0.6 and math.abs(m.vy) < 8 and math.abs(m.vw) + math.abs(m.vh) + math.abs(m.vx) < 8 then
		m.w, m.h, m.r, m.x, m.y, m.vw, m.vh, m.vr, m.vx, m.vy, m.busy = m.tw, m.th, m.tr, m.tx, m.ty, 0, 0, 0, 0, 0, false
	end
	IslandRoot.Size = UDim2.fromOffset(math.max(20, math.floor(m.w / 2 + 0.5) * 2), math.max(20, math.floor(m.h + 0.5))) -- rộng chẵn: tâm không rung
	IslandRoot.Position = UDim2.new(0.5, m.x, 0, m.y)
	local r = math.max(0, m.r)
	IslandCorner.CornerRadius = UDim.new(0, r)
	IslandShadowCorner.CornerRadius = UDim.new(0, r + 4)
	local gf = IslandMain:FindFirstChild("GlassFill")
	local gfc = gf and gf:FindFirstChildOfClass("UICorner")
	if gfc then gfc.CornerRadius = UDim.new(0, r) end
end))

-- skin: hiệu năng cao = liquid glass (siri), thấp = gradient đỏ → đen (Thanhduy)
do
	local rim = make("Frame", { Name = "GlassLine", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, -36, 0, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.6, BorderSizePixel = 0, Visible = false, ZIndex = 53 }, IslandMain)
	addGradient(rim, { Color3.new(1, 1, 1), Color3.new(1, 1, 1) }, 0, NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) }))
	local lastH = 38
	local function seq(list)
		local out = {}
		for _, p in ipairs(list) do table.insert(out, NumberSequenceKeypoint.new(p[1], p[2])) end
		return NumberSequence.new(out)
	end
	local function colors(list)
		local out = {}
		for _, p in ipairs(list) do table.insert(out, ColorSequenceKeypoint.new(p[1], p[2])) end
		return ColorSequence.new(out)
	end
	SkinHook = function(_, height)
		lastH = height or lastH
		local high = State.graphicsMode == "HIGH"
		local big = lastH > 200
		local grad = IslandMain:FindFirstChild("IslandMainGrad")
		local fill = IslandMain:FindFirstChild("GlassFill")
		IslandMain.BackgroundColor3 = Color3.new(1, 1, 1)
		IslandMain.BackgroundTransparency = 0
		grad.Enabled = true
		rim.Visible = high and big
		IslandShadow.BackgroundTransparency = high and 0.82 or 0.68
		IslandTopHairline.BackgroundTransparency = high and 0.6 or 0.88
		IslandTopHairline.BackgroundColor3 = high and Color3.new(1, 1, 1) or Theme.PaleGold
		if fill then fill.Visible = high end
		if high then
			grad.Rotation = 90
			local black = Color3.new(0, 0, 0)
			if big then
				-- nửa trên đen đặc, nửa dưới kính
				grad.Color = colors({ { 0, black }, { 0.46, black }, { 0.66, Color3.fromRGB(38, 40, 52) }, { 1, Color3.fromRGB(62, 66, 86) } })
				grad.Transparency = seq({ { 0, 0 }, { 0.44, 0 }, { 0.62, 0.42 }, { 1, 0.52 } })
			else
				grad.Color = colors({ { 0, Color3.fromRGB(38, 40, 52) }, { 1, Color3.fromRGB(8, 8, 12) } })
				grad.Transparency = NumberSequence.new(0.03)
			end
			if fill then
				fill.Position = UDim2.fromScale(0, big and 0.5 or 0)
				fill.Size = UDim2.fromScale(1, big and 0.5 or 1)
				fill.BackgroundTransparency = big and 0.86 or 1
				local g = fill:FindFirstChildOfClass("UIGradient")
				if g then
					g.Transparency = big and seq({ { 0, 1 }, { 0.35, 0.45 }, { 1, 0.1 } }) or seq({ { 0, 0 }, { 0.45, 0.6 }, { 1, 0.35 } })
				end
			end
		else
			grad.Rotation = big and 90 or 0
			grad.Color = colors({ { 0, Color3.fromRGB(96, 26, 44) }, { 0.45, Color3.fromRGB(40, 17, 29) }, { 1, Color3.fromRGB(8, 6, 10) } })
			grad.Transparency = NumberSequence.new(0)
		end
	end
end

local renderState

showView = function(newMode, forceReplay)
	if LiquidGlassSys then
		LiquidGlassSys.closeDropdown()
	end
	if not forceReplay and State.mode == newMode and currentViewFrame then
		return
	end
	local wasExpanded = (State.mode == "EXPANDED")
	State.token += 1
	local myToken = State.token
	if newMode ~= "EXPANDED" and newMode ~= "WEBHOOK" then
		State.lastNonExpandedMode = newMode
	end
	State.expanded = (newMode == "EXPANDED")
	State.mode = newMode
	IslandHitbox.Visible = not State.expanded

	if newMode == "EXPANDED" and not wasExpanded then
		morphIsland(512, 274, 24, false)
	elseif wasExpanded and newMode == "IDLE" then
		morphIsland(126, 37, 19, false)
	end

	local dying = currentViewFrame
	currentViewFrame = nil
	clearViewConnections()
	if dying then
		if dying:IsA("CanvasGroup") then
			tween(dying, 0.12, { GroupTransparency = 1 }, Enum.EasingStyle.Sine)
			task.delay(0.13, function() dying:Destroy() end)
		else
			dying:Destroy()
		end
	end
	renderState(newMode, myToken)
	Motion.fit(currentViewFrame, morphSpring.tw, morphSpring.th)
	if newMode ~= "IDLE" then Motion.veil(IslandMain, morphSpring.tr) end
end

local function setExpandedWebhookStatus(msg)
	lastWebhookStatusText = msg
	if expandedWhStatusLbl and expandedWhStatusLbl.Parent then
		expandedWhStatusLbl.Text = msg
	end
end

local function sendKaitunWebhook(eventKey, reasonTitle, showIslandToast)
	if eventKey ~= "MANUAL" then
		if not WebhookConfig.enabled then
			return false, "Webhook is disabled"
		end
		if eventKey == "LEVEL_UP" and not WebhookConfig.onLevelUp then
			return false, "Level Up notify disabled"
		elseif eventKey == "BOSS" and not WebhookConfig.onBoss then
			return false, "Boss notify disabled"
		elseif eventKey == "FRUIT" and not WebhookConfig.onFruit then
			return false, "Rare Fruit notify disabled"
		end
	end

	local url = string.gsub(WebhookConfig.url or "", "^%s*(.-)%s*$", "%1")
	if not string.match(url, "^https?://") then
		return false, "Enter a valid Discord Webhook URL"
	end

	local embedTitle = reasonTitle or "Blox Fruits | Kaitun Status"
	local payload = buildKaitunWebhookEmbed(embedTitle)
	local jsonBody = HttpService:JSONEncode(payload)
	local reqFunc = getHttpRequestFunc()

	if reqFunc then
		task.spawn(function()
			local ok, res = pcall(function()
				return reqFunc({
					Url = url,
					Method = "POST",
					Headers = {
						["Content-Type"] = "application/json",
					},
					Body = jsonBody,
				})
			end)
			if ok then
				setExpandedWebhookStatus("Report sent for " .. AccountName)
			else
				setExpandedWebhookStatus("HTTP Error: " .. tostring(res))
			end
		end)

		if showIslandToast and not State.loadingActive and State.mode ~= "EXPANDED" then
			State.webhookTitle = embedTitle
			State.webhookTag = "SENT"
			switchState("WEBHOOK", true)
		end
		return true, "Sending report..."
	else
		if showIslandToast and not State.loadingActive and State.mode ~= "EXPANDED" then
			State.webhookTitle = embedTitle
			State.webhookTag = "DEMO"
			switchState("WEBHOOK", true)
		end
		return true, "Prepared 20 Red/Gold ANSI fields (Executor required to POST)"
	end
end

LiquidGlassSys = (function()
	local camera = workspace.CurrentCamera
	local blurFolder = nil
	local dof = nil
	local NEAR_LIMIT = 1.6
	local INTERIOR_DEPTH = 0.6
	local RINGS = {
		{ frac = 0.45, min = 6, max = 16, depth = 0.3 },
		{ frac = 0.2, min = 4.5, max = 7, depth = 0.15 },
	}
	local TILT_X = math.rad(31)
	local TILT_Y = math.rad(40)
	local SPOT_MARGIN = math.rad(24)
	local THIN = 0.001
	local INSET = 0.5
	local GLASS_T = 0.995
	local BLEED_FRAC = 0.014
	local ROT90 = CFrame.Angles(0, math.rad(90), 0)

	local regions = {}
	local tiltX = 0
	local tiltY = 0
	local statsParts = 0
	local unloaded = false
	local bulkParts = {}
	local bulkCFrames = {}

	local SettingsFolder = RootFolder .. "/settings"
	local AccountSettingsFile = SettingsFolder .. "/" .. tostring(AccountId) .. "_" .. SafeAccountName .. ".json"

	local function ensureSettingsFolders()
		if not hasFileSystem() then
			return false
		end
		pcall(function()
			if type(isfolder) == "function" and type(makefolder) == "function" then
				if not isfolder(RootFolder) then
					makefolder(RootFolder)
				end
				if not isfolder(SettingsFolder) then
					makefolder(SettingsFolder)
				end
			end
		end)
		return true
	end

	local function saveAccountSettings()
		local payload = {
			accountName = AccountName,
			accountId = AccountId,
			graphicsMode = State.graphicsMode,
			glassBlurEnabled = State.glassBlurEnabled,
			showBlossoms = State.showBlossoms,
		}
		if type(_G.LonghihiSettingsStore) ~= "table" then
			_G.LonghihiSettingsStore = {}
		end
		_G.LonghihiSettingsStore[AccountStoreKey] = payload
		if hasFileSystem() then
			ensureSettingsFolders()
			local ok = pcall(function()
				writefile(AccountSettingsFile, HttpService:JSONEncode(payload))
			end)
			if ok then
				return true, "Saved"
			end
		end
		return true, "Saved (session)"
	end

	local function loadAccountSettings()
		local parsed = nil
		if hasFileSystem() then
			ensureSettingsFolders()
			local ok, raw = pcall(function()
				if isfile(AccountSettingsFile) then
					return readfile(AccountSettingsFile)
				end
				return nil
			end)
			if ok and type(raw) == "string" and #raw > 2 then
				local decOk, dec = pcall(function()
					return HttpService:JSONDecode(raw)
				end)
				if decOk and type(dec) == "table" then
					parsed = dec
				end
			end
		end
		if not parsed and type(_G.LonghihiSettingsStore) == "table" and type(_G.LonghihiSettingsStore[AccountStoreKey]) == "table" then
			parsed = _G.LonghihiSettingsStore[AccountStoreKey]
		end
		if parsed then
			State.graphicsMode = (parsed.graphicsMode == "HIGH") and "HIGH" or "NORMAL"
			State.glassBlurEnabled = (parsed.glassBlurEnabled ~= false)
			State.showBlossoms = (parsed.showBlossoms ~= false)
			if State.graphicsMode == "HIGH" then
				State.settingsStatus = State.glassBlurEnabled and "Loaded: High (Liquid Glass)" or "Loaded: High (Blur Off)"
			else
				State.settingsStatus = "Loaded: Low (Normal)"
			end
			return true
		end
		return false
	end

	loadAccountSettings()

	local function attachBlur()
		camera = workspace.CurrentCamera
		if not camera then
			return
		end
		if not blurFolder or not blurFolder.Parent then
			blurFolder = make("Folder", { Name = "LonghihiLiquidGlassBlur" })
		end
		blurFolder.Parent = camera
		if not dof or not dof.Parent then
			dof = make("DepthOfFieldEffect", {
				Name = "LonghihiLiquidGlassDOF",
				FarIntensity = 0,
				FocusDistance = 51.6,
				InFocusRadius = 50,
				NearIntensity = 1,
				Enabled = false,
			})
		end
		dof.Parent = camera
	end

	pcall(attachBlur)
	trackConn(workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
		pcall(attachBlur)
	end))

	local function glassPart(shape)
		if not blurFolder then
			attachBlur()
		end
		return make("Part", {
			Name = "Glass",
			Shape = shape,
			Material = Enum.Material.Glass,
			Transparency = 1,
			Color = Theme.PureWhite,
			Anchored = true,
			CanCollide = false,
			CanQuery = false,
			CanTouch = false,
			CastShadow = false,
			Size = Vector3.new(THIN, THIN, THIN),
			Parent = blurFolder,
		})
	end

	local function isGuiShown(obj)
		if not obj or not ScreenGui or not ScreenGui.Enabled then
			return false
		end
		local cur = obj
		while cur and cur ~= ScreenGui do
			if cur:IsA("GuiObject") and not cur.Visible then
				return false
			end
			cur = cur.Parent
		end
		return cur == ScreenGui
	end

	local function cornerInset(py, h, r)
		local dy = 0
		if py < r then
			dy = r - py
		elseif py > h - r then
			dy = py - (h - r)
		end
		if dy <= 0 then
			return 0
		end
		return r - math.sqrt(math.max(r * r - dy * dy, 0))
	end

	local function bleed(depth, maxBleed)
		return maxBleed * clamp((NEAR_LIMIT - depth) / NEAR_LIMIT, 0, 1)
	end

	local function buildPrims(x0, y0, w0, h0, r0, interiorDepth, tilted, maxBleed, amount)
		local prims = {}
		local function rect(ax, ay, bx, by, depth)
			if bx - ax > 0.05 and by - ay > 0.05 then
				table.insert(prims, { "rect", (ax + bx) / 2, (ay + by) / 2, bx - ax, by - ay, 0, depth })
			end
		end
		local function shrink(e)
			e = math.min(e, math.min(w0, h0) / 2 - 1)
			return x0 + e, y0 + e, w0 - 2 * e, h0 - 2 * e, math.max(r0 - e, 0)
		end
		local function depthOf(d)
			return NEAR_LIMIT - (NEAR_LIMIT - d) * amount
		end

		local di = depthOf(interiorDepth)
		local x, y, w, h, r = shrink(bleed(di, maxBleed))
		if not tilted then
			rect(x, y + r, x + w, y + h - r, di)
			rect(x + r, y, x + w - r, y + h, di)
			if r > 0.5 then
				local corners = {
					{ x + r, y + r },
					{ x + w - r, y + r },
					{ x + r, y + h - r },
					{ x + w - r, y + h - r },
				}
				for _, c in ipairs(corners) do
					table.insert(prims, { "cyl", c[1], c[2], 2 * r, 2 * r, 0, di })
				end
			end
		else
			local yy = 0
			while yy < h - 0.01 do
				local step = math.min((yy < r or yy >= h - r) and 3 or 24, h - yy)
				local ins = math.max(cornerInset(yy, h, r), cornerInset(yy + step, h, r))
				rect(x + ins, y + yy - 0.6, x + w - ins, y + yy + step + 0.6, di)
				yy += step
			end
		end

		for _, ring in ipairs(RINGS) do
			local d = depthOf(ring.depth)
			x, y, w, h, r = shrink(bleed(d, maxBleed))
			local t = math.min(clamp(r0 * ring.frac, ring.min, ring.max), math.min(w, h) / 2)
			rect(x + r, y, x + w - r, y + t, d)
			rect(x + r, y + h - t, x + w - r, y + h, d)
			rect(x, y + r, x + t, y + h - r, d)
			rect(x + w - t, y + r, x + w, y + h - r, d)
			if r > 0.5 then
				local ro = r
				local ri = math.max(r - t, 0)
				local n = clamp(math.ceil(r / 6), 3, 7)
				local da = (math.pi / 2) / n
				local hd = da / 2
				local outer = ro * (1 + math.cos(hd)) / 2
				local inner = ri * math.cos(hd)
				local radial = outer - inner
				local tangential = 2 * ro * math.sin(hd) + 0.8
				local mid = (outer + inner) / 2
				local arcCorners = {
					{ x + r, y + r, math.pi },
					{ x + w - r, y + r, math.pi * 1.5 },
					{ x + w - r, y + h - r, 0 },
					{ x + r, y + h - r, math.pi * 0.5 },
				}
				for _, c in ipairs(arcCorners) do
					for j = 0, n - 1 do
						local am = c[3] + da * (j + 0.5)
						table.insert(prims, {
							"rect",
							c[1] + math.cos(am) * mid,
							c[2] + math.sin(am) * mid,
							tangential,
							radial,
							am + math.pi / 2,
							d,
						})
					end
				end
			end
		end
		return prims
	end

	local function primToLocal(p, K, hx, hy)
		local kind, cx, cy, w, h, rot, depth = p[1], p[2], p[3], p[4], p[5], p[6], p[7]
		local P = Vector3.new((cx - hx) * K * depth, (hy - cy) * K * depth, -depth)
		if kind == "cyl" then
			return CFrame.new(P) * ROT90, Vector3.new(THIN, h * K * depth, h * K * depth)
		end
		local axisX = rot ~= 0 or w >= h
		local angle = axisX and tiltX or tiltY
		if angle == 0 then
			return CFrame.new(P) * CFrame.Angles(0, 0, -rot), Vector3.new(w * K * depth, h * K * depth, THIN)
		end
		local n = axisX and Vector3.new(0, -math.sin(angle), math.cos(angle)) or Vector3.new(math.sin(angle), 0, math.cos(angle))
		local nP = n:Dot(P)
		local cs = math.cos(rot)
		local sn = math.sin(rot)
		local function onPlane(u, v)
			local sx = cx + u * w * cs - v * h * sn
			local sy = cy + u * w * sn + v * h * cs
			local dir = Vector3.new((sx - hx) * K, (hy - sy) * K, -1)
			return dir * (nP / n:Dot(dir))
		end
		local l = onPlane(-0.5, 0)
		local rr = onPlane(0.5, 0)
		local t = onPlane(0, -0.5)
		local b = onPlane(0, 0.5)
		local U = rr - l
		local V = b - t
		local X = U.Unit
		local Vp = V - X * V:Dot(X)
		return CFrame.fromMatrix((l + rr + t + b) / 4, X, -Vp.Unit), Vector3.new(U.Magnitude, Vp.Magnitude, THIN)
	end

	local function spotAngle(n, s, tanH, tanV)
		local v = s - n * (2 * s:Dot(n))
		if v.Z > -0.02 then
			return math.pi
		end
		local px = v.X / -v.Z
		local py = v.Y / -v.Z
		local d = Vector3.new(clamp(px, -tanH, tanH), clamp(py, -tanV, tanV), -1).Unit
		return math.acos(clamp(v.Unit:Dot(d), -1, 1))
	end

	local function chooseTilt(current, axisX, maxAngle, lights, tanH, tanV)
		local function worst(a)
			local n = axisX and Vector3.new(0, -math.sin(a), math.cos(a)) or Vector3.new(math.sin(a), 0, math.cos(a))
			local m = math.pi
			for _, s in ipairs(lights) do
				m = math.min(m, spotAngle(n, s, tanH, tanV))
			end
			return m
		end
		if worst(0) > SPOT_MARGIN + (current ~= 0 and math.rad(6) or 0) then
			return 0
		end
		if current ~= 0 and worst(current) > SPOT_MARGIN then
			return current
		end
		return worst(maxAngle) >= worst(-maxAngle) and maxAngle or -maxAngle
	end

	local function setRegionVisible(rg, on)
		if rg.visible == on then
			return
		end
		rg.visible = on
		for _, part in ipairs(rg.used) do
			part.Transparency = on and GLASS_T or 1
		end
	end

	local function rebuildRegion(rg, x, y, w, h, r, K, hx, hy, tilted, maxBleed)
		local prims = buildPrims(x + INSET, y + INSET, w - 2 * INSET, h - 2 * INSET, math.max(r - INSET, 0), rg.depth, tilted, maxBleed, rg.amount)
		local nb = 0
		local nc = 0
		local used = {}
		local locals = {}
		for i, p in ipairs(prims) do
			local part
			if p[1] == "cyl" then
				nc += 1
				part = rg.cyls[nc] or glassPart(Enum.PartType.Cylinder)
				rg.cyls[nc] = part
			else
				nb += 1
				part = rg.blocks[nb] or glassPart(Enum.PartType.Block)
				rg.blocks[nb] = part
			end
			local lcf, size = primToLocal(p, K, hx, hy)
			part.Size = size
			used[i] = part
			locals[i] = lcf
		end
		for j = nb + 1, #rg.blocks do
			rg.blocks[j].Transparency = 1
		end
		for j = nc + 1, #rg.cyls do
			rg.cyls[j].Transparency = 1
		end
		for _, part in ipairs(used) do
			part.Transparency = rg.visible and GLASS_T or 1
		end
		rg.used = used
		rg.locals = locals
	end

	local RegionMT = {}
	RegionMT.__index = RegionMT

	function RegionMT:SetTarget(t, speed)
		self.target = t
		if speed then
			self.speed = speed
		end
	end

	function RegionMT:Remove()
		if self.removed then
			return
		end
		self.removed = true
		local idx = table.find(regions, self)
		if idx then
			table.remove(regions, idx)
		end
		for _, p in ipairs(self.blocks) do
			p:Destroy()
		end
		for _, p in ipairs(self.cyls) do
			p:Destroy()
		end
	end

	local function addBlurRegion(frame, radius, opts)
		opts = opts or {}
		local rg = setmetatable({
			frame = frame,
			radius = radius,
			depth = opts.Depth or INTERIOR_DEPTH,
			amount = opts.Start ~= nil and opts.Start or 0,
			target = opts.Target ~= nil and opts.Target or 0,
			speed = opts.Speed or 12,
			blocks = {},
			cyls = {},
			used = {},
			locals = {},
			visible = false,
			removed = false,
		}, RegionMT)
		table.insert(regions, rg)
		frame.Destroying:Connect(function()
			rg:Remove()
		end)
		return rg
	end

	local function updateBlur(dt)
		if not camera or not camera.Parent then
			attachBlur()
			if not camera then
				return
			end
		end
		local blurActive = State.graphicsMode == "HIGH" and State.glassBlurEnabled and not State.loadingActive and not unloaded
		table.clear(bulkParts)
		table.clear(bulkCFrames)
		if not blurActive then
			for _, rg in ipairs(regions) do
				setRegionVisible(rg, false)
			end
			statsParts = 0
			if dof then
				dof.Enabled = false
			end
			return
		end

		local cf = camera.CFrame
		local vs = camera.ViewportSize
		if vs.Y <= 1 then
			return
		end
		local fov = math.rad(camera.FieldOfView)
		local tanV = math.tan(fov / 2)
		local tanH = tanV * vs.X / vs.Y
		local K = 2 * tanV / vs.Y
		local hx = vs.X / 2
		local hy = vs.Y / 2

		local lights = {}
		for _, dir in ipairs({ Lighting:GetSunDirection(), Lighting:GetMoonDirection() }) do
			if dir.Y > -0.15 then
				table.insert(lights, cf:VectorToObjectSpace(dir))
			end
		end
		tiltX = chooseTilt(tiltX, true, TILT_X, lights, tanH, tanV)
		tiltY = chooseTilt(tiltY, false, TILT_Y, lights, tanH, tanV)
		local tilted = tiltX ~= 0 or tiltY ~= 0
		local maxBleed = vs.Y * BLEED_FRAC
		local origin = ScreenGui.AbsolutePosition or Vector2.zero

		for _, rg in ipairs(regions) do
			if rg.amount ~= rg.target then
				rg.amount += (rg.target - rg.amount) * (1 - math.exp(-dt * rg.speed))
				if math.abs(rg.target - rg.amount) < 0.01 then
					rg.amount = rg.target
				end
			end
			if rg.amount < 0.02 or not isGuiShown(rg.frame) then
				setRegionVisible(rg, false)
			else
				local pos = rg.frame.AbsolutePosition - origin
				local size = rg.frame.AbsoluteSize
				if size.X < 2 or size.Y < 2 then
					setRegionVisible(rg, false)
				else
					local base = rg.frame.Size.Y.Offset
					local scale = base > 0 and size.Y / base or 1
					local rad = type(rg.radius) == "function" and rg.radius() or rg.radius * scale
					local r = math.min(rad, size.X / 2, size.Y / 2)
					local key = string.format("%.2f|%.2f|%.2f|%.2f|%.2f|%.4f|%.4f|%.4f|%d|%d|%.2f", pos.X, pos.Y, size.X, size.Y, r, tiltX, tiltY, fov, vs.X, vs.Y, rg.amount)
					if key ~= rg.key then
						rg.key = key
						rebuildRegion(rg, pos.X, pos.Y, size.X, size.Y, r, K, hx, hy, tilted, maxBleed)
					end
					setRegionVisible(rg, true)
					for i, part in ipairs(rg.used) do
						table.insert(bulkParts, part)
						table.insert(bulkCFrames, cf * rg.locals[i])
					end
				end
			end
		end

		statsParts = #bulkParts
		if dof then
			dof.Enabled = statsParts > 0
		end
		if statsParts > 0 then
			workspace:BulkMoveTo(bulkParts, bulkCFrames, Enum.BulkMoveMode.FireCFrameChanged)
		end
	end

	local bindName = "LonghihiGlassBlur_" .. tostring(math.floor(os.clock() * 1000)) .. "_" .. tostring(math.random(1000, 9999))
	local lastBlurTime = os.clock()
	RunService:BindToRenderStep(bindName, Enum.RenderPriority.Camera.Value + 1, function()
		if unloaded then
			return
		end
		local now = os.clock()
		local dt = math.min(now - lastBlurTime, 0.1)
		lastBlurTime = now
		pcall(updateBlur, dt)
	end)

	local islandBlur = addBlurRegion(IslandMain, function()
		return IslandCorner.CornerRadius.Offset * Device.k
	end, { Depth = 0.6, Start = 0, Target = 0, Speed = 14 })
	local panelBlur = nil

	local function registerPanel()
		if panelBlur then
			return
		end
		local panel = ScreenGui:FindFirstChild("TestPanel")
		if panel then
			panelBlur = addBlurRegion(panel, 16, { Depth = 0.6, Start = 0, Target = 0, Speed = 14 })
		end
	end

	local function cardStyle(kind)
		local high = (State.graphicsMode == "HIGH")
		if high then
			if kind == "card" then
				return { bgColor = Theme.PureWhite, bgTrans = 0.91, strokeColor = Theme.PureWhite, strokeTrans = 0.78 }
			elseif kind == "control" then
				return { bgColor = Theme.PureWhite, bgTrans = 0.87, strokeColor = Theme.PureWhite, strokeTrans = 0.72 }
			elseif kind == "pill_wrap" then
				return { bgColor = Theme.PureWhite, bgTrans = 0.92, strokeColor = Theme.PureWhite, strokeTrans = 0.78 }
			elseif kind == "pill_active" then
				return { bgColor = Theme.PureWhite, bgTrans = 0.76, strokeColor = Theme.PureWhite, strokeTrans = 0.48 }
			elseif kind == "chip_on" then
				return { bgColor = Color3.fromRGB(82, 224, 134), bgTrans = 0.84, strokeColor = Color3.fromRGB(140, 248, 178), strokeTrans = 0.58 }
			elseif kind == "chip_off" then
				return { bgColor = Theme.PureWhite, bgTrans = 0.93, strokeColor = Theme.PureWhite, strokeTrans = 0.82 }
			elseif kind == "rail" then
				return { bgColor = Theme.PureWhite, bgTrans = 0.84, strokeColor = Theme.PureWhite, strokeTrans = 0.8 }
			elseif kind == "switch_off" then
				return { bgColor = Theme.PureWhite, bgTrans = 0.82, strokeColor = Theme.PureWhite, strokeTrans = 0.76 }
			end
			return { bgColor = Theme.PureWhite, bgTrans = 0.9, strokeColor = Theme.PureWhite, strokeTrans = 0.75 }
		else
			if kind == "card" then
				return { bgColor = Theme.Card, bgTrans = 0.08, strokeColor = Theme.Gold, strokeTrans = 0.86 }
			elseif kind == "control" then
				return { bgColor = Theme.Card, bgTrans = 0, strokeColor = Theme.Gold, strokeTrans = 0.8 }
			elseif kind == "pill_wrap" then
				return { bgColor = Theme.Card, bgTrans = 0, strokeColor = Theme.Gold, strokeTrans = 0.86 }
			elseif kind == "pill_active" then
				return { bgColor = Color3.fromRGB(48, 14, 18), bgTrans = 0, strokeColor = Theme.Gold, strokeTrans = 0.72 }
			elseif kind == "chip_on" then
				return { bgColor = Theme.ChipObtained, bgTrans = 0, strokeColor = Theme.BeliGreen, strokeTrans = 0.8 }
			elseif kind == "chip_off" then
				return { bgColor = Theme.ChipMissing, bgTrans = 0, strokeColor = Theme.Gold, strokeTrans = 0.9 }
			elseif kind == "rail" then
				return { bgColor = Theme.RailBg, bgTrans = 0, strokeColor = Theme.Gold, strokeTrans = 0.9 }
			elseif kind == "switch_off" then
				return { bgColor = Theme.SwitchOff, bgTrans = 0, strokeColor = Theme.Gold, strokeTrans = 0.85 }
			end
			return { bgColor = Theme.Card, bgTrans = 0.08, strokeColor = Theme.Gold, strokeTrans = 0.86 }
		end
	end

	local activeDropdown = nil
	local activeConfirm = nil
	local settingsTickFn = nil

	local function fadeSubtree(root, dur)
		for _, d in ipairs(root:GetDescendants()) do
			if d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox") then
				tween(d, dur, { TextTransparency = 1 }, Enum.EasingStyle.Sine)
			elseif d:IsA("Frame") and d.BackgroundTransparency < 1 then
				tween(d, dur, { BackgroundTransparency = 1 }, Enum.EasingStyle.Sine)
			elseif d:IsA("UIStroke") and d.Transparency < 1 then
				tween(d, dur, { Transparency = 1 }, Enum.EasingStyle.Sine)
			end
		end
	end

	local function closeDropdown(instant)
		local dd = activeDropdown
		if not dd then
			return
		end
		activeDropdown = nil
		if dd.arrow and dd.arrow.Parent then
			tween(dd.arrow, 0.2, { Rotation = 0 }, Enum.EasingStyle.Quint)
		end
		if instant then
			if dd.blur then
				dd.blur:Remove()
			end
			if dd.wrap and dd.wrap.Parent then
				dd.wrap:Destroy()
			end
			return
		end
		if dd.blur then
			dd.blur:SetTarget(0, 18)
		end
		if dd.menu and dd.menu.Parent then
			if dd.catcher then dd.catcher.Visible = false end
			dd.bloom(true)
			task.delay(0.28, function()
				if dd.menu and dd.menu.Parent then
					tween(dd.menu, 0.16, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quad)
				end
			end)
		end
		task.delay(0.46, function()
			if dd.blur then
				dd.blur:Remove()
			end
			if dd.wrap and dd.wrap.Parent then
				dd.wrap:Destroy()
			end
		end)
	end

	local function closeConfirm(instant)
		local cf = activeConfirm
		if not cf then
			return
		end
		activeConfirm = nil
		if instant then
			if cf.blur then
				cf.blur:Remove()
			end
			if cf.wrap and cf.wrap.Parent then
				cf.wrap:Destroy()
			end
			return
		end
		if cf.blur then
			cf.blur:SetTarget(0, 18)
		end
		if cf.shade and cf.shade.Parent then
			tween(cf.shade, 0.22, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quad)
		end
		if cf.cardScale and cf.cardScale.Parent then
			local from = cf.cardScale.Scale
			Motion.spring(cf.cardScale, 0.26, 1, function(p)
				cf.cardScale.Scale = from + (0.91 - from) * p
			end)
		end
		if cf.card and cf.card.Parent then
			tween(cf.card, 0.2, {
				Position = UDim2.new(0.5, 0, 0.5, 12),
				BackgroundTransparency = 1,
			}, Enum.EasingStyle.Quint)
			fadeSubtree(cf.card, 0.16)
		end
		task.delay(0.24, function()
			if cf.blur then
				cf.blur:Remove()
			end
			if cf.wrap and cf.wrap.Parent then
				cf.wrap:Destroy()
			end
		end)
	end

	local function setPanelBlurVisible(visible)
		if panelBlur then
			local target = (visible and State.graphicsMode == "HIGH" and State.glassBlurEnabled) and 1 or 0
			panelBlur:SetTarget(target, 16)
		end
	end

	local function applyGraphicsMode(newMode, silent)
		local before = State.graphicsMode
		State.graphicsMode = (newMode == "HIGH") and "HIGH" or "NORMAL"
		local high = (State.graphicsMode == "HIGH")
		if not silent and before ~= State.graphicsMode then
			Motion.stackIn({
				{ glyph = high and "✦" or "⚡", color = high and Color3.fromRGB(96, 132, 255) or Color3.fromRGB(48, 190, 108), title = high and "Hiệu năng cao" or "Hiệu năng thấp", sub = high and "Đã bật Liquid Glass" or "Đã về giao diện tối, nhẹ máy" },
				{ glyph = "◎", color = Color3.fromRGB(196, 64, 120), title = "longhihi hub", sub = "Đã chuyển chế độ hiển thị" },
			}, high)
		end
		local ptrGlow = IslandMain:FindFirstChild("GlassPointerGlow")

		if high then
			if not silent then
				State.settingsStatus = State.glassBlurEnabled and "Saved • High (Liquid Glass)" or "Saved • High (Blur Off)"
			end
		else
			if ptrGlow then
				ptrGlow.Visible = false
			end
			if not silent then
				State.settingsStatus = "Saved • Low (Normal)"
			end
		end
		SkinHook()

		setIslandRimTone(State.mode == "BOSS")

		local panel = ScreenGui:FindFirstChild("TestPanel")
		if panel then
			local pFill = panel:FindFirstChild("PanelGlassFill")
			local pStroke = panel:FindFirstChild("PanelStroke")
			local pHeader = panel:FindFirstChild("PanelHeader")
			if high then
				tween(panel, 0.3, {
					BackgroundColor3 = Theme.Black,
					BackgroundTransparency = 0.52,
				}, Enum.EasingStyle.Quint)
				if pFill then
					pFill.Visible = true
				end
				if pStroke then
					pStroke.Color = Theme.PureWhite
					pStroke.Transparency = 0.48
				end
				if pHeader then
					pHeader.BackgroundColor3 = Theme.PureWhite
					pHeader.BackgroundTransparency = 0.91
				end
			else
				tween(panel, 0.3, {
					BackgroundColor3 = Theme.Lacquer,
					BackgroundTransparency = 0.03,
				}, Enum.EasingStyle.Quint)
				if pFill then
					pFill.Visible = false
				end
				if pStroke then
					pStroke.Color = Theme.Gold
					pStroke.Transparency = 0.74
				end
				if pHeader then
					pHeader.BackgroundColor3 = Theme.Card
					pHeader.BackgroundTransparency = 0.2
				end
			end
		end

		local blurTarget = (high and State.glassBlurEnabled) and 1 or 0
		islandBlur:SetTarget(blurTarget, 14)
		setPanelBlurVisible(panel and panel.Visible)

		if not silent then
			saveAccountSettings()
			triggerShimmerSweep()
			if State.mode == "EXPANDED" then
				switchState("EXPANDED", true)
			end
		end
	end

	local function openHighConfirm(onConfirm, onCancel)
		closeConfirm(true)
		local high = (State.graphicsMode == "HIGH")
		local wrap = make("Frame", {
			Name = "HighModeConfirmOverlay",
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			ZIndex = 148,
		}, ScreenGui)

		local shade = make("TextButton", {
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = Theme.Black,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Text = "",
			AutoButtonColor = false,
			ZIndex = 148,
		}, wrap)
		tween(shade, 0.26, { BackgroundTransparency = 0.52 }, Enum.EasingStyle.Sine)

		local targetBgT = high and 0.34 or 0.03
		local card = make("Frame", {
			Name = "ConfirmCard",
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 16),
			Size = UDim2.fromOffset(368, 212),
			BackgroundColor3 = high and Theme.Black or Theme.Lacquer,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ClipsDescendants = true,
			ZIndex = 150,
		}, wrap)
		addCorner(card, 20)
		local cardStroke = addStroke(card, high and Theme.PureWhite or Color3.fromRGB(255, 178, 56), 1.2, 1)

		local sheen = make("Frame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = Theme.PureWhite,
			BackgroundTransparency = high and 0.88 or 0.95,
			BorderSizePixel = 0,
			ZIndex = 150,
		}, card)
		addCorner(sheen, 20)
		addGradient(sheen, { Theme.PureWhite, Color3.fromRGB(232, 244, 255), Theme.PureWhite }, 90, NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(0.45, 0.38),
			NumberSequenceKeypoint.new(1, 0.16),
		}))

		local cardScale = make("UIScale", { Scale = 1.3 }, card)
		tween(card, 0.32, {
			Position = UDim2.fromScale(0.5, 0.5),
			BackgroundTransparency = targetBgT,
		}, Enum.EasingStyle.Quint)
		tween(cardStroke, 0.28, { Transparency = high and 0.42 or 0.48 }, Enum.EasingStyle.Quint)
		Motion.spring(cardScale, 0.46, 0.7, function(p)
			cardScale.Scale = 1.3 - 0.3 * p
		end)

		local badge = make("Frame", {
			AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.new(0.5, 0, 0, 18),
			Size = UDim2.fromOffset(36, 36),
			BackgroundColor3 = Color3.fromRGB(255, 168, 42),
			BackgroundTransparency = 0.82,
			BorderSizePixel = 0,
			ZIndex = 152,
		}, card)
		addCorner(badge, 12)
		addStroke(badge, Color3.fromRGB(255, 194, 88), 1, 0.38)

		make("TextLabel", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			Text = "!",
			TextColor3 = Color3.fromRGB(255, 206, 102),
			TextSize = 18,
			ZIndex = 153,
		}, badge)

		make("TextLabel", {
			AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.new(0.5, 0, 0, 62),
			Size = UDim2.new(1, -36, 0, 22),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			Text = "Confirm High Performance Mode?",
			TextColor3 = Theme.Ivory,
			TextSize = 15,
			ZIndex = 152,
		}, card)

		make("TextLabel", {
			AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.new(0.5, 0, 0, 88),
			Size = UDim2.new(1, -40, 0, 56),
			BackgroundTransparency = 1,
			Font = Enum.Font.Gotham,
			Text = "Are you sure you want to choose High mode (Liquid Glass)? Real-time 3D frosted blur may reduce FPS, and switching modes can cause brief lag.",
			TextColor3 = Theme.Muted,
			TextSize = 11,
			TextWrapped = true,
			TextYAlignment = Enum.TextYAlignment.Top,
			ZIndex = 152,
		}, card)

		local cancelBtn = make("TextButton", {
			Position = UDim2.fromOffset(20, 158),
			Size = UDim2.new(0.5, -26, 0, 34),
			BackgroundColor3 = high and Theme.PureWhite or Theme.Card,
			BackgroundTransparency = high and 0.86 or 0,
			BorderSizePixel = 0,
			Font = Enum.Font.GothamBold,
			Text = "Cancel",
			TextColor3 = Theme.Ivory,
			TextSize = 12,
			AutoButtonColor = false,
			ZIndex = 154,
		}, card)
		addCorner(cancelBtn, 10)
		addStroke(cancelBtn, high and Theme.PureWhite or Theme.Gold, 1, high and 0.72 or 0.8)

		local confirmBtn = make("TextButton", {
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -20, 0, 158),
			Size = UDim2.new(0.5, -26, 0, 34),
			BackgroundColor3 = Color3.fromRGB(232, 148, 38),
			BackgroundTransparency = 0.08,
			BorderSizePixel = 0,
			Font = Enum.Font.GothamBold,
			Text = "Confirm High Mode",
			TextColor3 = Theme.Void,
			TextSize = 12,
			AutoButtonColor = false,
			ZIndex = 154,
		}, card)
		addCorner(confirmBtn, 10)
		addStroke(confirmBtn, Theme.PaleGold, 1, 0.35)

		-- từng phần tử bay từ ngoài vào rồi "dính" đúng chỗ như lúc mở khoá iOS
		for i, part in ipairs({ badge, cancelBtn, confirmBtn }) do
			local final = part.Position
			local dx, dy = ({ 0, -54, 54 })[i], ({ -60, 58, 58 })[i]
			Motion.spring(part, 0.5, 0.66, function(p)
				part.Position = final + UDim2.fromOffset(dx * (1 - p), dy * (1 - p))
			end, i * 0.035)
		end
		for i, child in ipairs(card:GetChildren()) do
			if child:IsA("TextLabel") then
				local final = child.Position
				Motion.spring(child, 0.5, 0.68, function(p)
					child.Position = final + UDim2.fromOffset(0, (final.Y.Offset - 106) * 0.9 * (1 - p))
				end, i * 0.012)
			end
		end

		local modalBlur = nil
		if high and State.glassBlurEnabled then
			modalBlur = addBlurRegion(card, 20, { Depth = 0.55, Start = 0, Target = 1, Speed = 14 })
		end

		activeConfirm = {
			wrap = wrap,
			blur = modalBlur,
			shade = shade,
			card = card,
			cardScale = cardScale,
		}

		local function handleCancel()
			closeConfirm()
			if onCancel then
				onCancel()
			end
		end

		shade.MouseButton1Click:Connect(handleCancel)
		cancelBtn.MouseButton1Click:Connect(handleCancel)
		confirmBtn.MouseButton1Click:Connect(function()
			closeConfirm()
			State.settingsStatus = "Switching to High (Liquid Glass)..."
			if settingsTickFn then
				settingsTickFn()
			end
			task.delay(0.08, function()
				applyGraphicsMode("HIGH")
				if onConfirm then
					onConfirm()
				end
			end)
		end)
	end

	local function openModeDropdown(anchorBtn, onSelected, arrowLbl)
		if activeDropdown then
			closeDropdown()
			return
		end
		local high = (State.graphicsMode == "HIGH")
		local origin = ScreenGui.AbsolutePosition or Vector2.zero
		local ap = anchorBtn.AbsolutePosition - origin
		local as = anchorBtn.AbsoluteSize
		local width = math.max(as.X, 212)
		local height = 98
		local targetX = ap.X + as.X
		local targetY = ap.Y + as.Y + 6

		if arrowLbl and arrowLbl.Parent then
			tween(arrowLbl, 0.22, { Rotation = 180 }, Enum.EasingStyle.Quint)
		end

		local wrap = make("Frame", {
			Name = "ModeDropdownOverlay",
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			ZIndex = 132,
		}, ScreenGui)

		local catcher = make("TextButton", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			ZIndex = 132,
		}, wrap)

		local targetMenuT = high and 0.24 or 0.02
		local menu = make("Frame", {
			Name = "DropdownMenu",
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.fromOffset(targetX, targetY - 10),
			Size = UDim2.fromOffset(width, height),
			BackgroundColor3 = high and Theme.Black or Theme.Lacquer,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ClipsDescendants = true,
			ZIndex = 135,
		}, wrap)
		addCorner(menu, 12)
		addStroke(menu, high and Theme.PureWhite or Theme.Gold, 1, high and 0.52 or 0.65)

		local menuSheen = make("Frame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = Theme.PureWhite,
			BackgroundTransparency = high and 0.9 or 0.96,
			BorderSizePixel = 0,
			ZIndex = 135,
		}, menu)
		addCorner(menuSheen, 12)
		addGradient(menuSheen, { Theme.PureWhite, Color3.fromRGB(230, 242, 255), Theme.PureWhite }, 90, NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(0.5, 0.4),
			NumberSequenceKeypoint.new(1, 0.2),
		}))

		local bloom = Motion.bloom(menu, { ox = ap.X + as.X / 2, oy = ap.Y + as.Y / 2, pillH = as.Y, x = targetX - width, y = targetY, w = width, h = height })
		tween(menu, 0.18, { BackgroundTransparency = targetMenuT }, Enum.EasingStyle.Sine)

		local items = {
			{ id = "NORMAL", title = "Low (Normal)", sub = "Dark Lacquer • Best FPS", dot = Theme.BeliGreen },
			{ id = "HIGH", title = "High (Liquid Glass)", sub = "Frosted Glass + 3D Blur", dot = Theme.MasteryCyan },
		}

		for idx, item in ipairs(items) do
			local selected = (State.graphicsMode == item.id)
			local row = make("TextButton", {
				Position = UDim2.fromOffset(6, 6 + (idx - 1) * 44),
				Size = UDim2.new(1, -12, 0, 40),
				BackgroundColor3 = selected and (high and Theme.PureWhite or Color3.fromRGB(48, 14, 18)) or Theme.PureWhite,
				BackgroundTransparency = selected and (high and 0.8 or 0.06) or 0.96,
				BorderSizePixel = 0,
				Text = "",
				AutoButtonColor = false,
				ZIndex = 137,
			}, menu)
			addCorner(row, 8)
			if selected then
				addStroke(row, high and Theme.PureWhite or Theme.Gold, 1, high and 0.62 or 0.72)
			end

			local dot = make("Frame", {
				AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.new(0, 10, 0.5, 0),
				Size = UDim2.fromOffset(8, 8),
				BackgroundColor3 = item.dot,
				BackgroundTransparency = selected and 0 or 0.55,
				BorderSizePixel = 0,
				ZIndex = 138,
			}, row)
			addCorner(dot, 99)

			make("TextLabel", {
				Position = UDim2.fromOffset(25, 5),
				Size = UDim2.new(1, -34, 0, 15),
				BackgroundTransparency = 1,
				Font = Enum.Font.GothamBold,
				Text = item.title,
				TextColor3 = selected and (high and Theme.PureWhite or Theme.PaleGold) or Theme.Ivory,
				TextSize = 11,
				TextXAlignment = Enum.TextXAlignment.Left,
				ZIndex = 138,
			}, row)

			make("TextLabel", {
				Position = UDim2.fromOffset(25, 21),
				Size = UDim2.new(1, -34, 0, 13),
				BackgroundTransparency = 1,
				Font = Enum.Font.Gotham,
				Text = item.sub,
				TextColor3 = Theme.Muted,
				TextSize = 9,
				TextXAlignment = Enum.TextXAlignment.Left,
				ZIndex = 138,
			}, row)

			row.MouseEnter:Connect(function()
				if not selected then
					tween(row, 0.14, { BackgroundTransparency = high and 0.88 or 0.9 }, Enum.EasingStyle.Sine)
				end
			end)
			row.MouseLeave:Connect(function()
				if not selected then
					tween(row, 0.14, { BackgroundTransparency = 0.96 }, Enum.EasingStyle.Sine)
				end
			end)
			row.MouseButton1Click:Connect(function()
				closeDropdown()
				if onSelected then
					onSelected(item.id)
				end
			end)
		end

		local ddBlur = nil
		if high and State.glassBlurEnabled then
			ddBlur = addBlurRegion(menu, 12, { Depth = 0.55, Start = 0, Target = 1, Speed = 14 })
		end
		activeDropdown = {
			wrap = wrap,
			blur = ddBlur,
			menu = menu,
			bloom = bloom,
			arrow = arrowLbl,
		}

		catcher.MouseButton1Click:Connect(function()
			closeDropdown()
		end)
		activeDropdown.catcher = catcher
		bloom(false) -- chạy sau khi dựng xong hàng để fade được nội dung
	end

	local function buildSettingsPage(SettingsPage, viewConnections)
		local csCard = cardStyle("card")
		local csCtrl = cardStyle("control")
		local high = (State.graphicsMode == "HIGH")

		local modeCard = make("Frame", {
			Size = UDim2.new(1, 0, 0, 54),
			BackgroundColor3 = csCard.bgColor,
			BackgroundTransparency = csCard.bgTrans,
			BorderSizePixel = 0,
			ZIndex = 56,
		}, SettingsPage)
		addCorner(modeCard, 11)
		addStroke(modeCard, csCard.strokeColor, 1, csCard.strokeTrans)

		make("TextLabel", {
			Position = UDim2.fromOffset(12, 9),
			Size = UDim2.new(0.55, -12, 0, 16),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			Text = "Performance Mode",
			TextColor3 = Theme.Ivory,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 57,
		}, modeCard)

		make("TextLabel", {
			Position = UDim2.fromOffset(12, 28),
			Size = UDim2.new(0.55, -12, 0, 14),
			BackgroundTransparency = 1,
			Font = Enum.Font.Gotham,
			Text = "Choose UI quality (Low or High)",
			TextColor3 = Theme.Muted,
			TextSize = 10,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 57,
		}, modeCard)

		local ddBtn = make("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			Size = UDim2.fromOffset(188, 32),
			BackgroundColor3 = csCtrl.bgColor,
			BackgroundTransparency = csCtrl.bgTrans,
			BorderSizePixel = 0,
			Text = "",
			AutoButtonColor = false,
			ZIndex = 65,
		}, modeCard)
		addCorner(ddBtn, 8)
		addStroke(ddBtn, csCtrl.strokeColor, 1, csCtrl.strokeTrans)

		local ddDot = make("Frame", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 10, 0.5, 0),
			Size = UDim2.fromOffset(7, 7),
			BackgroundColor3 = high and Theme.MasteryCyan or Theme.BeliGreen,
			BorderSizePixel = 0,
			ZIndex = 66,
		}, ddBtn)
		addCorner(ddDot, 99)

		local ddLbl = make("TextLabel", {
			Position = UDim2.fromOffset(24, 0),
			Size = UDim2.new(1, -46, 1, 0),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			Text = high and "High (Liquid Glass)" or "Low (Normal)",
			TextColor3 = high and Theme.PureWhite or Theme.PaleGold,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 66,
		}, ddBtn)

		local ddArrow = make("TextLabel", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			Size = UDim2.fromOffset(14, 18),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			Text = "v",
			TextColor3 = Theme.Muted,
			TextSize = 10,
			ZIndex = 66,
		}, ddBtn)

		local warnBox = make("Frame", {
			Position = UDim2.fromOffset(0, 62),
			Size = UDim2.new(1, 0, 0, 42),
			BackgroundColor3 = high and Color3.fromRGB(255, 168, 42) or Color3.fromRGB(48, 30, 12),
			BackgroundTransparency = high and 0.87 or 0.14,
			BorderSizePixel = 0,
			ZIndex = 56,
		}, SettingsPage)
		addCorner(warnBox, 10)
		addStroke(warnBox, Color3.fromRGB(255, 176, 54), 1, 0.45)

		local warnBadge = make("Frame", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 10, 0.5, 0),
			Size = UDim2.fromOffset(20, 20),
			BackgroundColor3 = Color3.fromRGB(255, 176, 54),
			BackgroundTransparency = 0.12,
			BorderSizePixel = 0,
			ZIndex = 57,
		}, warnBox)
		addCorner(warnBadge, 99)

		make("TextLabel", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			Text = "!",
			TextColor3 = Theme.Void,
			TextSize = 12,
			ZIndex = 58,
		}, warnBadge)

		make("TextLabel", {
			Position = UDim2.fromOffset(38, 4),
			Size = UDim2.new(1, -48, 1, -8),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamMedium,
			Text = "Warning: Changing performance mode may cause brief lag or FPS drop during transition.",
			TextColor3 = Theme.PaleGold,
			TextSize = 10,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 57,
		}, warnBox)

		local toggleRow = make("Frame", {
			Position = UDim2.fromOffset(0, 112),
			Size = UDim2.new(1, 0, 0, 48),
			BackgroundTransparency = 1,
			ZIndex = 56,
		}, SettingsPage)

		local function makeOptSwitch(colIdx, titleText, subText, getVal, onToggle)
			local btn = make("TextButton", {
				Position = UDim2.new(colIdx * 0.5, colIdx == 1 and 4 or 0, 0, 0),
				Size = UDim2.new(0.5, -4, 1, 0),
				BackgroundColor3 = csCard.bgColor,
				BackgroundTransparency = csCard.bgTrans,
				BorderSizePixel = 0,
				Text = "",
				AutoButtonColor = false,
				ZIndex = 65,
			}, toggleRow)
			addCorner(btn, 10)
			addStroke(btn, csCard.strokeColor, 1, csCard.strokeTrans)

			make("TextLabel", {
				Position = UDim2.fromOffset(12, 8),
				Size = UDim2.new(1, -56, 0, 15),
				BackgroundTransparency = 1,
				Font = Enum.Font.GothamBold,
				Text = titleText,
				TextColor3 = Theme.Ivory,
				TextSize = 11,
				TextXAlignment = Enum.TextXAlignment.Left,
				ZIndex = 66,
			}, btn)

			make("TextLabel", {
				Position = UDim2.fromOffset(12, 24),
				Size = UDim2.new(1, -56, 0, 13),
				BackgroundTransparency = 1,
				Font = Enum.Font.Gotham,
				Text = subText,
				TextColor3 = Theme.Muted,
				TextSize = 9,
				TextXAlignment = Enum.TextXAlignment.Left,
				ZIndex = 66,
			}, btn)

			local csSw = cardStyle("switch_off")
			local onNow = getVal()
			local track = make("Frame", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -10, 0.5, 0),
				Size = UDim2.fromOffset(32, 16),
				BackgroundColor3 = onNow and (high and Theme.BeliGreen or Theme.Vermilion) or csSw.bgColor,
				BackgroundTransparency = onNow and 0 or csSw.bgTrans,
				BorderSizePixel = 0,
				ZIndex = 66,
			}, btn)
			addCorner(track, 99)

			local knob = make("Frame", {
				AnchorPoint = Vector2.new(0, 0.5),
				Position = onNow and UDim2.new(0, 18, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
				Size = UDim2.fromOffset(12, 12),
				BackgroundColor3 = onNow and Theme.PureWhite or Theme.Muted,
				BorderSizePixel = 0,
				ZIndex = 67,
			}, track)
			addCorner(knob, 99)

			table.insert(viewConnections, btn.MouseButton1Click:Connect(function()
				local newVal = onToggle()
				local isHighNow = (State.graphicsMode == "HIGH")
				local offStyle = cardStyle("switch_off")
				tween(track, 0.16, {
					BackgroundColor3 = newVal and (isHighNow and Theme.BeliGreen or Theme.Vermilion) or offStyle.bgColor,
					BackgroundTransparency = newVal and 0 or offStyle.bgTrans,
				})
				tween(knob, 0.16, {
					Position = newVal and UDim2.new(0, 18, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
					BackgroundColor3 = newVal and Theme.PureWhite or Theme.Muted,
				})
			end))
		end

		makeOptSwitch(0, "3D Glass Blur", "Backdrop DOF (High mode)", function()
			return State.glassBlurEnabled
		end, function()
			State.glassBlurEnabled = not State.glassBlurEnabled
			saveAccountSettings()
			if State.graphicsMode == "HIGH" then
				local target = State.glassBlurEnabled and 1 or 0
				islandBlur:SetTarget(target, 14)
				local panel = ScreenGui:FindFirstChild("TestPanel")
				setPanelBlurVisible(panel and panel.Visible)
				State.settingsStatus = State.glassBlurEnabled and "Saved • High (Liquid Glass)" or "Saved • 3D Blur Off"
			else
				State.settingsStatus = State.glassBlurEnabled and "Saved • Blur Ready (High)" or "Saved • Blur Disabled"
			end
			return State.glassBlurEnabled
		end)

		local statusBar = make("Frame", {
			Position = UDim2.fromOffset(0, 168),
			Size = UDim2.new(1, 0, 0, 30),
			BackgroundColor3 = csCard.bgColor,
			BackgroundTransparency = csCard.bgTrans,
			BorderSizePixel = 0,
			ZIndex = 56,
		}, SettingsPage)
		addCorner(statusBar, 9)
		addStroke(statusBar, csCard.strokeColor, 1, csCard.strokeTrans)

		local statusLbl = make("TextLabel", {
			Position = UDim2.fromOffset(12, 0),
			Size = UDim2.new(1, -124, 1, 0),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamMedium,
			Text = State.settingsStatus,
			TextColor3 = Theme.Muted,
			TextSize = 10,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 57,
		}, statusBar)

		local modePill = make("TextLabel", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -8, 0.5, 0),
			Size = UDim2.fromOffset(102, 20),
			BackgroundColor3 = high and Theme.PureWhite or Color3.fromRGB(36, 20, 22),
			BackgroundTransparency = high and 0.84 or 0,
			BorderSizePixel = 0,
			Font = Enum.Font.GothamBold,
			Text = high and "LIQUID GLASS" or "NORMAL",
			TextColor3 = high and Theme.MasteryCyan or Theme.Gold,
			TextSize = 9,
			ZIndex = 57,
		}, statusBar)
		addCorner(modePill, 6)

		settingsTickFn = function()
			if not statusLbl or not statusLbl.Parent then
				return
			end
			local isHighNow = (State.graphicsMode == "HIGH")
			ddDot.BackgroundColor3 = isHighNow and Theme.MasteryCyan or Theme.BeliGreen
			ddLbl.Text = isHighNow and "High (Liquid Glass)" or "Low (Normal)"
			ddLbl.TextColor3 = isHighNow and Theme.PureWhite or Theme.PaleGold
			if isHighNow and State.glassBlurEnabled and statsParts > 0 then
				statusLbl.Text = string.format("%s  •  %d glass parts", State.settingsStatus, statsParts)
			else
				statusLbl.Text = State.settingsStatus
			end
			modePill.Text = isHighNow and "LIQUID GLASS" or "NORMAL"
			modePill.TextColor3 = isHighNow and Theme.MasteryCyan or Theme.Gold
		end

		table.insert(viewConnections, ddBtn.MouseButton1Click:Connect(function()
			openModeDropdown(ddBtn, function(picked)
				if picked == "HIGH" then
					openHighConfirm(function()
						if settingsTickFn then
							settingsTickFn()
						end
					end, function()
						State.settingsStatus = State.graphicsMode == "HIGH" and "Cancelled • Kept High" or "Cancelled • Kept Low (Normal)"
						if settingsTickFn then
							settingsTickFn()
						end
					end)
				else
					State.settingsStatus = "Switching to Low (Normal)..."
					if settingsTickFn then
						settingsTickFn()
					end
					task.delay(0.05, function()
						applyGraphicsMode("NORMAL")
					end)
				end
			end, ddArrow)
		end))

		settingsTickFn()
		return settingsTickFn
	end

	local function tickGlass(dt, now)
		local ptrGlow = IslandMain:FindFirstChild("GlassPointerGlow")
		if not ptrGlow then
			return
		end
		if State.graphicsMode == "HIGH" and IslandRoot.Visible and not State.loadingActive then
			local m = UserInputService:GetMouseLocation()
			local ap = IslandMain.AbsolutePosition
			local as = IslandMain.AbsoluteSize
			ap -= ScreenGui.AbsolutePosition
			local rx = m.X - ap.X
			local ry = m.Y - ap.Y
			if rx >= 0 and rx <= as.X and ry >= 0 and ry <= as.Y then
				ptrGlow.Visible = true
				ptrGlow.Position = ptrGlow.Position:Lerp(UDim2.fromOffset(rx / Device.k, ry / Device.k), math.clamp(dt * 12, 0, 1))
				ptrGlow.BackgroundTransparency = 0.94
			else
				ptrGlow.Visible = false
			end
		else
			ptrGlow.Visible = false
		end
	end

	local function cleanupGlass()
		unloaded = true
		pcall(function()
			RunService:UnbindFromRenderStep(bindName)
		end)
		closeDropdown(true)
		closeConfirm(true)
		for _, rg in ipairs(table.clone(regions)) do
			rg:Remove()
		end
		if blurFolder and blurFolder.Parent then
			blurFolder:Destroy()
		end
		if dof and dof.Parent then
			dof:Destroy()
		end
	end

	return {
		registerPanel = registerPanel,
		setPanelBlurVisible = setPanelBlurVisible,
		cardStyle = cardStyle,
		applyMode = applyGraphicsMode,
		applySaved = function()
			applyGraphicsMode(State.graphicsMode, true)
		end,
		saveSettings = saveAccountSettings,
		buildSettingsPage = buildSettingsPage,
		closeDropdown = closeDropdown,
		openHighConfirm = openHighConfirm,
		tick = tickGlass,
		cleanup = cleanupGlass,
	}
end)()

renderState = function(mode, myToken)
	if State.token ~= myToken then
		return
	end

	local isPanel = mode == "EXPANDED"
	local container = make(isPanel and "Frame" or "CanvasGroup", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ZIndex = 55,
	}, IslandContent)
	currentViewFrame = container
	local cScale = make("UIScale", { Scale = 0.82 }, container)
	if not isPanel then
		container.GroupTransparency = 1
	end
	-- nội dung hiện sau khi khung đã mọc một đoạn, không nhảy bụp
	Motion.spring(container, 0.55, 0.86, function(p)
		cScale.Scale = 0.82 + 0.18 * p
		if not isPanel then
			container.GroupTransparency = math.clamp(1 - (p - 0.12) / 0.8, 0, 1)
		end
	end)

	if mode == "IDLE" then
		morphIsland(126, 37, 19, false, Enum.EasingStyle.Quint, 0.36)

	elseif mode == "TRACK" or mode == "QUEST" or mode == "XMAS" then
		Isle.renderCard(mode, container)

	elseif mode == "SUCCESS" then
		Isle.renderSuccess(container)

	elseif mode == "BOSS" then
		Isle.renderCard(mode, container)

	elseif mode == "FRUIT" then
		Isle.renderCard(mode, container)

	elseif mode == "WEBHOOK" then
		morphIsland(300, 48, 24, false, Enum.EasingStyle.Back, 0.38)
		triggerShimmerSweep()

		make("UIPadding", {
			PaddingLeft = UDim.new(0, 12),
			PaddingRight = UDim.new(0, 14),
			PaddingTop = UDim.new(0, 8),
			PaddingBottom = UDim.new(0, 8),
		}, container)

		local badge = makeSealBadge(container, 30, Color3.fromRGB(36, 26, 16), Theme.Gold, 57)
		badge.AnchorPoint = Vector2.new(0, 0.5)
		badge.Position = UDim2.new(0, 1, 0.5, 0)
		buildSignalIcon(badge, Theme.Gold, 58)

		local mid = make("Frame", {
			Position = UDim2.fromOffset(42, 0),
			Size = UDim2.new(1, -96, 1, 0),
			BackgroundTransparency = 1,
			ZIndex = 57,
		}, container)

		make("TextLabel", {
			Position = UDim2.fromOffset(0, 1),
			Size = UDim2.new(1, 0, 0, 12),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamMedium,
			Text = "WEBHOOK",
			TextColor3 = Theme.Gold,
			TextSize = 9,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 58,
		}, mid)

		make("TextLabel", {
			Position = UDim2.fromOffset(0, 14),
			Size = UDim2.new(1, 0, 0, 16),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			Text = State.webhookTitle,
			TextColor3 = Theme.Ivory,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 58,
		}, mid)

		make("TextLabel", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, 0, 0.5, 0),
			Size = UDim2.fromOffset(44, 22),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			Text = State.webhookTag,
			TextColor3 = Theme.BeliGreen,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Right,
			ZIndex = 58,
		}, container)

	elseif mode == "EXPANDED" then
		morphIsland(512, 274, 24, false, Enum.EasingStyle.Quint, 0.38)
		local isHigh = (State.graphicsMode == "HIGH")
		local csCard = LiquidGlassSys.cardStyle("card")
		local csCtrl = LiquidGlassSys.cardStyle("control")
		local csWrap = LiquidGlassSys.cardStyle("pill_wrap")
		local csAct = LiquidGlassSys.cardStyle("pill_active")

		make("UIPadding", {
			PaddingLeft = UDim.new(0, 18),
			PaddingRight = UDim.new(0, 18),
			PaddingTop = UDim.new(0, 14),
			PaddingBottom = UDim.new(0, 14),
		}, container)

		local header = make("Frame", {
			Size = UDim2.new(1, 0, 0, 26),
			BackgroundTransparency = 1,
			ZIndex = 56,
		}, container)

		local dotWrap = make("Frame", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 0, 0.5, 0),
			Size = UDim2.fromOffset(14, 14),
			BackgroundTransparency = 1,
			ZIndex = 57,
		}, header)
		local _, hDotHalo = buildDynamicGreenDot(dotWrap, 58)
		dotWrap.Visible = Motion.FX.HeaderDot

		make("TextLabel", {
			Position = UDim2.fromOffset(Motion.FX.HeaderDot and 20 or 0, 0),
			Size = UDim2.fromOffset(112, 26),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			Text = "longhihi hub",
			TextColor3 = Theme.Ivory,
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 57,
		}, header)

		local segWrap = make("Frame", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -104, 0.5, 0),
			Size = UDim2.fromOffset(204, 24),
			BackgroundColor3 = csWrap.bgColor,
			BackgroundTransparency = csWrap.bgTrans,
			BorderSizePixel = 0,
			ZIndex = 57,
		}, header)
		addCorner(segWrap, 8)
		addStroke(segWrap, csWrap.strokeColor, 1, csWrap.strokeTrans)

		local segSlider = make("Frame", {
			Position = UDim2.fromOffset(2, 2),
			Size = UDim2.new(1 / 3, -3, 1, -4),
			BackgroundColor3 = csAct.bgColor,
			BackgroundTransparency = csAct.bgTrans,
			BorderSizePixel = 0,
			ZIndex = 60,
		}, segWrap)
		addCorner(segSlider, 6)

		local segOvBtn = make("TextButton", {
			Position = UDim2.fromOffset(2, 2),
			Size = UDim2.new(1 / 3, -3, 1, -4),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Font = Enum.Font.GothamBold,
			Text = "Overview",
			TextColor3 = isHigh and Theme.PureWhite or Theme.PaleGold,
			TextSize = 10,
			AutoButtonColor = false,
			ZIndex = 65,
		}, segWrap)
		addCorner(segOvBtn, 6)

		local segWhBtn = make("TextButton", {
			Position = UDim2.new(1 / 3, 1, 0, 2),
			Size = UDim2.new(1 / 3, -3, 1, -4),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Font = Enum.Font.GothamMedium,
			Text = "Webhook",
			TextColor3 = Theme.Muted,
			TextSize = 10,
			AutoButtonColor = false,
			ZIndex = 65,
		}, segWrap)
		addCorner(segWhBtn, 6)

		local segStBtn = make("TextButton", {
			Position = UDim2.new(2 / 3, 0, 0, 2),
			Size = UDim2.new(1 / 3, -2, 1, -4),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Font = Enum.Font.GothamMedium,
			Text = "Settings",
			TextColor3 = Theme.Muted,
			TextSize = 10,
			AutoButtonColor = false,
			ZIndex = 65,
		}, segWrap)
		addCorner(segStBtn, 6)

		local timerLbl = make("TextLabel", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -28, 0.5, 0),
			Size = UDim2.fromOffset(68, 22),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamMedium,
			Text = formatSessionDuration(os.clock() - State.sessionStart),
			TextColor3 = Theme.MasteryCyan,
			TextSize = 10,
			TextXAlignment = Enum.TextXAlignment.Right,
			ZIndex = 57,
		}, header)

		local collapseBtn = make("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, 0, 0.5, 0),
			Size = UDim2.fromOffset(22, 22),
			BackgroundColor3 = csCtrl.bgColor,
			BackgroundTransparency = csCtrl.bgTrans,
			BorderSizePixel = 0,
			Font = Enum.Font.GothamBold,
			Text = "-",
			TextColor3 = isHigh and Theme.PureWhite or Theme.Gold,
			TextSize = 13,
			AutoButtonColor = false,
			ZIndex = 65,
		}, header)
		addCorner(collapseBtn, 7)
		if isHigh then
			addStroke(collapseBtn, csCtrl.strokeColor, 1, csCtrl.strokeTrans)
		end

		table.insert(viewConnections, collapseBtn.MouseButton1Click:Connect(function()
			LiquidGlassSys.closeDropdown()
			Isle.collapse()
		end))

		local OverviewPage = make("Frame", {
			Position = UDim2.fromOffset(0, 38),
			Size = UDim2.new(1, 0, 1, -38),
			BackgroundTransparency = 1,
			Visible = (State.expandedTab == "OVERVIEW"),
			ZIndex = 56,
		}, container)

		local WebhookPage = make("Frame", {
			Position = UDim2.fromOffset(0, 38),
			Size = UDim2.new(1, 0, 1, -38),
			BackgroundTransparency = 1,
			Visible = (State.expandedTab == "WEBHOOK"),
			ZIndex = 56,
		}, container)

		local SettingsPage = make("Frame", {
			Position = UDim2.fromOffset(0, 38),
			Size = UDim2.new(1, 0, 1, -38),
			BackgroundTransparency = 1,
			Visible = (State.expandedTab == "SETTINGS"),
			ZIndex = 56,
		}, container)
		local tickSettings = LiquidGlassSys.buildSettingsPage(SettingsPage, viewConnections)

		local function styleTabBtn(btn, active)
			btn.Font = active and Enum.Font.GothamBold or Enum.Font.GothamMedium
			btn.TextColor3 = active and (isHigh and Theme.PureWhite or Theme.PaleGold) or Theme.Muted
		end

		-- [TRỤC KÉO] port từ LiquidAxis của Thanhduy (Overview / Music / Longxgen), tính theo đơn vị "tab"
		local tabNames = { "OVERVIEW", "WEBHOOK", "SETTINGS" }
		local tabButtons = { segOvBtn, segWhBtn, segStBtn }
		local tabPages = { OverviewPage, WebhookPage, SettingsPage }
		local shownTab = table.find(tabNames, State.expandedTab) or 1
		Isle.tabDrag = false

		local function mkSpring(x0, k, c)
			local o = { x = x0, v = 0, t = x0 }
			function o.step(h)
				local n = math.max(1, math.ceil(h / 0.008))
				local dt = h / n
				for _ = 1, n do
					o.v += (k * (o.t - o.x) - c * o.v) * dt
					o.x += o.v * dt
				end
			end
			return o
		end
		local nav = mkSpring(shownTab - 1, 430, 27) -- mép dẫn
		local trail = mkSpring(shownTab - 1, 170, 21) -- mép đuôi trễ lại => kính kéo giãn
		local warp = mkSpring(0, 520, 20) -- phồng lên khi giữ
		local drag = nil

		local sheen = nil
		if isHigh then
			addStroke(segSlider, Theme.PureWhite, 1, 0.35)
			addGradient(segSlider, { Theme.PureWhite, Color3.fromRGB(150, 190, 255), Color3.fromRGB(255, 170, 225) }, 25)
			-- [QM-FARM] FX thanh trục liquid glass | Thanhduy LiquidGlassNavigationPill | gắn tại: segSlider
			if Motion.FX.GlassRail then
				sheen = make("Frame", { AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 2), Size = UDim2.new(1, -12, 0.36, 0), BackgroundColor3 = Theme.PureWhite, BackgroundTransparency = 0.55, BorderSizePixel = 0, ZIndex = 61 }, segSlider)
				addCorner(sheen, 99)
				addGradient(sheen, { Theme.PureWhite, Theme.PureWhite }, 90, NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) }))
			end
		end

		local function render()
			local lo, hi = math.min(nav.x, trail.x), math.max(nav.x, trail.x)
			local slot = math.max(1, segWrap.AbsoluteSize.X / 3)
			local squash = math.min((hi - lo) * slot * 0.11, 7)
			local lift = (isHigh and Motion.FX.GlassRail) and math.clamp(warp.x, -0.2, 1.4) or 0
			segSlider.Position = UDim2.new(lo / 3, 2 - lo - lift * 3, 0, 2 - lift * 4 + squash / 2)
			segSlider.Size = UDim2.new((hi - lo + 1) / 3, -3 + lift * 6, 1, -4 + lift * 8 - squash)
			if isHigh and Motion.FX.GlassRail then
				segSlider.BackgroundTransparency = csAct.bgTrans + (0.9 - csAct.bgTrans) * math.clamp(lift, 0, 1)
			end
			if sheen then
				sheen.Position = UDim2.new(0.5, math.clamp((trail.x - nav.x) * slot * 0.25, -8, 8), 0, 2)
			end
		end

		local function showTab(i, instant)
			local from = shownTab
			shownTab = i
			State.expandedTab = tabNames[i]
			LiquidGlassSys.closeDropdown()
			for n, page in ipairs(tabPages) do
				page.Visible = (n == i)
				styleTabBtn(tabButtons[n], n == i)
			end
			local page = tabPages[i]
			if instant then
				page.Position = UDim2.fromOffset(0, 38)
			elseif isHigh then
				page.Position = UDim2.fromOffset(i >= from and 26 or -26, 38)
				tween(page, 0.36, { Position = UDim2.fromOffset(0, 38) }, Enum.EasingStyle.Quint)
			else
				page.Position = UDim2.fromOffset(0, 44)
				tween(page, 0.24, { Position = UDim2.fromOffset(0, 38) }, Enum.EasingStyle.Quint)
			end
		end

		local function finishDrag(d)
			if drag ~= d then
				return
			end
			drag = nil
			Isle.tabDrag = false
			for _, c in ipairs(d.conns) do
				c:Disconnect()
			end
			if os.clock() - d.lastT > 0.09 then
				d.vel = 0 -- đứng tay rồi mới thả: không tính quán tính
			end
			local target = d.idx -- chạm: chọn đúng ô vừa bấm
			if d.moved then
				target = math.clamp(math.floor(nav.x + math.clamp(d.vel, -15, 15) * 0.11 + 0.5) + 1, 1, 3)
			end
			nav.v = math.clamp(d.vel, -24, 24)
			nav.t = target - 1
			warp.t = 0
			if target ~= shownTab then
				showTab(target)
			end
		end

		local function beginDrag(idx, input)
			local kind = input.UserInputType
			if drag or (kind ~= Enum.UserInputType.Touch and kind ~= Enum.UserInputType.MouseButton1) then
				return
			end
			local d = { idx = idx, x0 = input.Position.X, from = nav.x, lastX = nav.x, lastT = os.clock(), vel = 0, moved = false, conns = {} }
			drag = d
			Isle.tabDrag = true -- khoá vuốt-lên-đóng-island khi đang kéo trục
			warp.t = 1

			d.conns[1] = UserInputService.InputChanged:Connect(function(i)
				local mouse = kind == Enum.UserInputType.MouseButton1 and i.UserInputType == Enum.UserInputType.MouseMovement
				if drag ~= d or (i ~= input and not mouse) then
					return
				end
				local dx = i.Position.X - d.x0
				if not d.moved and math.abs(dx) < 4 then
					return
				end
				d.moved = true
				local x = d.from + dx / math.max(1, segWrap.AbsoluteSize.X / 3)
				if x < 0 then -- dây thun kiểu iOS ở hai mép
					x *= 0.32
				elseif x > 2 then
					x = 2 + (x - 2) * 0.32
				end
				local now = os.clock()
				d.vel = d.vel * 0.45 + (x - d.lastX) / math.max(now - d.lastT, 0.001) * 0.55
				d.lastX, d.lastT = x, now
				nav.x, nav.v, nav.t = x, 0, x
				local under = math.clamp(math.floor(x + 0.5) + 1, 1, 3)
				if under ~= shownTab then
					showTab(under) -- lướt tới đâu đổi trang tới đó
				end
				render()
			end)
			d.conns[2] = UserInputService.InputEnded:Connect(function(i)
				if i == input or (kind == Enum.UserInputType.MouseButton1 and i.UserInputType == Enum.UserInputType.MouseButton1) then
					finishDrag(d)
				end
			end)
			table.insert(viewConnections, d.conns[1])
			table.insert(viewConnections, d.conns[2])
		end

		-- mỗi tab một vùng chạm riêng, cao hơn nút thật cho dễ bấm
		for i = 1, 3 do
			local hit = make("TextButton", { Name = "TabHit" .. i, Position = UDim2.new((i - 1) / 3, 0, 0, -9), Size = UDim2.new(1 / 3, 0, 1, 18), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Active = true, ZIndex = 70 }, segWrap)
			table.insert(viewConnections, hit.InputBegan:Connect(function(input)
				beginDrag(i, input)
			end))
		end

		table.insert(viewConnections, RunService.RenderStepped:Connect(function(dt)
			local settled = not drag
				and math.abs(nav.x - nav.t) < 0.001 and math.abs(nav.v) < 0.01
				and math.abs(trail.x - nav.x) < 0.001 and math.abs(trail.v) < 0.01
				and math.abs(warp.x - warp.t) < 0.001 and math.abs(warp.v) < 0.01
			if settled then
				return
			end
			dt = math.min(dt, 0.05)
			if not drag then
				nav.step(dt)
			end
			trail.t = nav.x
			trail.step(dt)
			warp.step(dt)
			render()
		end))

		showTab(shownTab, true)
		render()

		-- nút tắt UI (nằm trong khoảng trống giữa tiêu đề và trục)
		local offBtn = make("TextButton", { Name = "UiOffBtn", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 126, 0.5, 0), Size = UDim2.fromOffset(22, 22), BackgroundColor3 = Color3.fromRGB(76, 18, 24), BackgroundTransparency = 0.2, BorderSizePixel = 0, Font = Enum.Font.GothamBold, Text = "X", TextColor3 = Theme.Ivory, TextSize = 11, AutoButtonColor = false, ZIndex = 65 }, header)
		addCorner(offBtn, 7)
		table.insert(viewConnections, offBtn.MouseButton1Click:Connect(function()
			Isle.setUIVisible(false)
		end))

		local statsBar = make("Frame", {
			Size = UDim2.new(1, 0, 0, 54),
			BackgroundColor3 = csCard.bgColor,
			BackgroundTransparency = csCard.bgTrans,
			BorderSizePixel = 0,
			ZIndex = 56,
		}, OverviewPage)
		addCorner(statsBar, 12)
		addStroke(statsBar, csCard.strokeColor, 1, csCard.strokeTrans)

		local function makeStatCol(colIdx, labelStr, valStr, valColor)
			local colFrame = make("Frame", {
				Position = UDim2.fromScale(colIdx * 0.25, 0),
				Size = UDim2.fromScale(0.25, 1),
				BackgroundTransparency = 1,
				ZIndex = 57,
			}, statsBar)

			if colIdx > 0 then
				make("Frame", {
					AnchorPoint = Vector2.new(0, 0.5),
					Position = UDim2.new(0, 0, 0.5, 0),
					Size = UDim2.fromOffset(1, 28),
					BackgroundColor3 = Theme.Gold,
					BackgroundTransparency = 0.86,
					BorderSizePixel = 0,
					ZIndex = 57,
				}, colFrame)
			end

			make("TextLabel", {
				Position = UDim2.fromOffset(12, 9),
				Size = UDim2.new(1, -20, 0, 12),
				BackgroundTransparency = 1,
				Font = Enum.Font.GothamMedium,
				Text = labelStr,
				TextColor3 = Theme.Muted,
				TextSize = 9,
				TextXAlignment = Enum.TextXAlignment.Left,
				ZIndex = 58,
			}, colFrame)

			local val = make("TextLabel", {
				Position = UDim2.fromOffset(12, 23),
				Size = UDim2.new(1, -20, 0, 20),
				BackgroundTransparency = 1,
				Font = Enum.Font.GothamBold,
				Text = valStr,
				TextColor3 = valColor,
				TextSize = 14,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				ZIndex = 58,
			}, colFrame)
			return val
		end

		local MAX_LEVEL = 3000 -- giới hạn level hiện tại của Blox Fruits
		local function makeTick(parent, pos, size, z)
			local badge = make("Frame", { Name = "GreenTick", AnchorPoint = Vector2.new(1, 0), Position = pos, Size = UDim2.fromOffset(size, size), BackgroundColor3 = Theme.BeliGreen, BorderSizePixel = 0, ZIndex = z }, parent)
			addCorner(badge, 99)
			local function stroke(x1, y1, x2, y2)
				local dx, dy = (x2 - x1) * size, (y2 - y1) * size
				local f = make("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale((x1 + x2) / 2, (y1 + y2) / 2), Size = UDim2.fromOffset(math.sqrt(dx * dx + dy * dy) + 1, math.max(1.5, size * 0.14)), Rotation = math.deg(math.atan2(dy, dx)), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = z + 1 }, badge)
				addCorner(f, 99)
			end
			stroke(0.25, 0.53, 0.43, 0.7)
			stroke(0.43, 0.7, 0.76, 0.33)
			return badge
		end

		local ovLvlVal = makeStatCol(0, "LEVEL", formatNumber(KaitunData.level), Theme.Gold)
		local ovBeliVal = makeStatCol(1, "BELI", "$" .. formatShort(KaitunData.beli), Theme.BeliGreen)
		local ovFragVal = makeStatCol(2, "FRAGMENTS", formatNumber(KaitunData.fragments), Theme.FragPurple)
		local ovFruitVal = makeStatCol(3, "FRUIT", KaitunData.fruit, Theme.FruitPink)
		local lvlTick = makeTick(ovLvlVal.Parent, UDim2.new(1, -6, 0, 5), 14, 59)
		lvlTick.Visible = (tonumber(KaitunData.level) or 0) >= MAX_LEVEL

		local mileGrid = make("Frame", {
			Position = UDim2.fromOffset(0, 68),
			Size = UDim2.new(1, 0, 0, 74),
			BackgroundTransparency = 1,
			ZIndex = 56,
		}, OverviewPage)

		local allMilestones = {
			KaitunData.collection[1],
			KaitunData.progress[1],
			KaitunData.collection[3],
			KaitunData.progress[2],
			KaitunData.collection[2],
			KaitunData.collection[4],
			KaitunData.progress[3],
			KaitunData.progress[4],
		}

		local milestoneChips = {}
		local STATIC_ICONS = {
			["Godhuman"] = { "118058864367599", 305, 1 },
			["Cursed Dual Katana"] = { "71600490378919", 153, 305 },
			["Skull Guitar"] = { "115308324665471", 457, 609 },
			["Mirror Fractal"] = { "114364018523801", 305, 305 },
			["Valkyrie Helm"] = { "75835781329866", 305, 1 },
		}
		local function setItemIcon(img, name)
			local st = STATIC_ICONS[name]
			if not st then
				return false
			end
			img.Image = "rbxassetid://" .. st[1]
			img.ImageRectOffset = Vector2.new(st[2], st[3])
			img.ImageRectSize = Vector2.new(150, 150)
			return true
		end

		-- món khác: lấy sprite từ ItemConfig của game, chạy ở thread riêng.
		-- LUÔN trả lại quyền thread (kể cả khi require lỗi) rồi mới đụng vào GUI.
		local function normItem(text)
			return (string.lower((string.gsub(tostring(text or ""), "%s*%[.-%]%s*$", ""))):gsub("[%s_]", ""))
		end
		local function loadGameSprite(img, name, letter)
			local want = normItem(name)
			task.spawn(function()
				local module = ReplicatedStorage:FindFirstChild("ItemConfig")
				if not module then
					return
				end
				local old = getthreadidentity and getthreadidentity()
				local ok, sprite = pcall(function()
					if setthreadidentity and old then
						setthreadidentity(2)
					end
					for _, d in pairs(require(module).dumpItems()) do
						local dp = d.Display
						local label = d.Index and d.Index.DebugLabel
						if dp and dp.Sprite and dp.Sprite.Image and (normItem(dp.Name) == want or (label and normItem(label) == want)) then
							return dp.Sprite
						end
					end
					return nil
				end)
				if setthreadidentity and old then
					pcall(setthreadidentity, old)
				end
				if ok and sprite and img.Parent then
					img.Image = sprite.Image
					img.ImageRectOffset = sprite.RectOffset or sprite.ImageRectOffset or Vector2.zero
					img.ImageRectSize = sprite.RectSize or sprite.ImageRectSize or Vector2.zero
					letter:Destroy()
				end
			end)
		end
		local csChipOn = LiquidGlassSys.cardStyle("chip_on")
		local csChipOff = LiquidGlassSys.cardStyle("chip_off")
		for i, m in ipairs(allMilestones) do
			local col = (i - 1) % 4
			local row = math.floor((i - 1) / 4)
			local chipStyle = m.obtained and csChipOn or csChipOff
			local chip = make("Frame", {
				Position = UDim2.new(col * 0.25, col > 0 and 3 or 0, row * 0.5, row == 1 and 3 or 0),
				Size = UDim2.new(0.25, col == 3 and -3 or -4, 0.5, -3),
				BackgroundColor3 = chipStyle.bgColor,
				BackgroundTransparency = chipStyle.bgTrans,
				BorderSizePixel = 0,
				ZIndex = 56,
			}, mileGrid)
			addCorner(chip, 9)
			if isHigh then
				addStroke(chip, chipStyle.strokeColor, 1, chipStyle.strokeTrans)
			end

			local dot = make("Frame", {
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.new(1, -5, 0, 5),
				Size = UDim2.fromOffset(6, 6),
				BackgroundColor3 = m.obtained and Theme.BeliGreen or Theme.Dim,
				BorderSizePixel = 0,
				ZIndex = 57,
			}, chip)
			addCorner(dot, 99)

			local nameLbl = make("TextLabel", {
				Position = UDim2.fromOffset(34, 0),
				Size = UDim2.new(1, -40, 1, 0),
				BackgroundTransparency = 1,
				Font = Enum.Font.GothamMedium,
				Text = m.short,
				TextColor3 = m.obtained and Theme.Ivory or Theme.Dim,
				TextSize = 11,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				ZIndex = 57,
			}, chip)

			local img = make("ImageLabel", {
				AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.new(0, 5, 0.5, 0),
				Size = UDim2.fromOffset(26, 26),
				BackgroundTransparency = 1,
				ScaleType = Enum.ScaleType.Fit,
				ImageTransparency = m.obtained and 0 or 0.55,
				ZIndex = 57,
			}, chip)
			if m.label == "Shark Anchor" then
				local parts = {}
				local function seg(x1, y1, x2, y2, t, color)
					local dx, dy = x2 - x1, y2 - y1
					local f = make("Frame", {
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.fromOffset((x1 + x2) / 2, (y1 + y2) / 2),
						Size = UDim2.fromOffset(math.sqrt(dx * dx + dy * dy) + t * 0.6, t),
						Rotation = math.deg(math.atan2(dy, dx)),
						BackgroundColor3 = color,
						BackgroundTransparency = img.ImageTransparency,
						BorderSizePixel = 0,
						ZIndex = 58,
					}, img)
					addCorner(f, 99)
					table.insert(parts, f)
				end
				local steel, sea, white = Color3.fromRGB(196, 210, 224), Color3.fromRGB(64, 150, 190), Color3.new(1, 1, 1)
				seg(13, 3, 16, 6, 2, steel) -- vòng móc
				seg(16, 6, 13, 9, 2, steel)
				seg(13, 9, 10, 6, 2, steel)
				seg(10, 6, 13, 3, 2, steel)
				seg(13, 9, 13, 22, 3, steel) -- thân neo
				seg(8, 11, 18, 11, 2, steel)
				seg(3, 15, 6, 20, 3, sea) -- hai càng
				seg(6, 20, 13, 23, 3, sea)
				seg(13, 23, 20, 20, 3, sea)
				seg(20, 20, 23, 15, 3, sea)
				seg(3, 15, 7, 16, 2, white)
				seg(23, 15, 19, 16, 2, white)
				seg(15, 18, 21, 9, 3, sea) -- vây cá mập
				seg(21, 9, 20, 17, 3, sea)
				table.insert(viewConnections, img:GetPropertyChangedSignal("ImageTransparency"):Connect(function()
					for _, f in ipairs(parts) do
						f.BackgroundTransparency = img.ImageTransparency
					end
				end))
			elseif m.label == "Saber" then
				-- [QM-FARM] FX vẽ Saber | dáng Gryphon: lưỡi cong, cán xanh, chắn tay tròn be | gắn tại: milestone Saber
				local parts = {}
				local function seg(x1, y1, x2, y2, t, color, z)
					local dx, dy = x2 - x1, y2 - y1
					local f = make("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset((x1 + x2) / 2, (y1 + y2) / 2), Size = UDim2.fromOffset(math.floor(math.sqrt(dx * dx + dy * dy) + t * 0.7 + 0.5), t), Rotation = math.deg(math.atan2(dy, dx)), BackgroundColor3 = color, BackgroundTransparency = img.ImageTransparency, BorderSizePixel = 0, ZIndex = z or 58 }, img)
					addCorner(f, 99)
					table.insert(parts, f)
				end
				local steel, shine = Color3.fromRGB(184, 198, 214), Color3.fromRGB(250, 252, 255)
				local green, beige, gold = Color3.fromRGB(46, 128, 84), Color3.fromRGB(222, 200, 154), Color3.fromRGB(232, 184, 72)
				seg(10, 16, 15, 12, 4, steel)
				seg(15, 12, 19, 8, 4, steel)
				seg(19, 8, 22, 4, 3, steel)
				seg(22, 4, 23, 2, 2, steel)
				seg(11, 14, 15, 11, 1, shine, 59)
				seg(15, 11, 19, 7, 1, shine, 59)
				seg(7, 19, 3, 23, 4, green)
				seg(5, 15, 11, 21, 3, beige, 60)
				seg(6, 20, 11, 21, 2, beige)
				seg(3, 23, 3, 23, 4, gold, 60)
				loadGameSprite(img, "Saber", { Destroy = function()
					for _, f in ipairs(parts) do
						f:Destroy()
					end
				end })
				table.insert(viewConnections, img:GetPropertyChangedSignal("ImageTransparency"):Connect(function()
					for _, f in ipairs(parts) do
						f.BackgroundTransparency = img.ImageTransparency
					end
				end))
			elseif not setItemIcon(img, m.label) then
				-- không có sprite sẵn: hiện chữ cái đầu, có sprite của game thì thay sau
				local letter = make("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = m.obtained and Theme.Gold or Theme.Dim, Text = string.sub(m.short, 1, 1), ZIndex = 57 }, img)
				loadGameSprite(img, m.label, letter)
			end

			local tickMark = makeTick(chip, UDim2.new(1, -3, 0, 3), 11, 61)
			tickMark.Visible = m.obtained == true
			dot.Visible = not tickMark.Visible
			table.insert(milestoneChips, { data = m, chip = chip, dot = dot, lbl = nameLbl, img = img, tick = tickMark })
		end

		local activityArea = make("Frame", {
			Position = UDim2.fromOffset(0, 158),
			Size = UDim2.new(1, 0, 0, 38),
			BackgroundTransparency = 1,
			ZIndex = 56,
		}, OverviewPage)

		local stripTitle = make("TextLabel", {
			Position = UDim2.fromOffset(0, 2),
			Size = UDim2.new(0.62, 0, 0, 15),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamMedium,
			Text = KaitunData.currentTask,
			TextColor3 = Theme.MasteryCyan,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 57,
		}, activityArea)

		local loadoutMini = make("TextLabel", {
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, 0, 0, 2),
			Size = UDim2.new(0.38, 0, 0, 15),
			BackgroundTransparency = 1,
			Font = Enum.Font.Gotham,
			Text = (KaitunData.loadout[1] or "Chưa có đồ") .. "  •  " .. KaitunData.seaDisplay,
			TextColor3 = Theme.Muted,
			TextSize = 10,
			TextXAlignment = Enum.TextXAlignment.Right,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 57,
		}, activityArea)

		local csRail = LiquidGlassSys.cardStyle("rail")
		local stripBar = make("Frame", {
			Position = UDim2.fromOffset(0, 25),
			Size = UDim2.new(1, 0, 0, 3),
			BackgroundColor3 = csRail.bgColor,
			BackgroundTransparency = csRail.bgTrans,
			BorderSizePixel = 0,
			ZIndex = 57,
		}, activityArea)
		addCorner(stripBar, 99)

		local stripFill = make("Frame", {
			Size = UDim2.fromScale(State.xpProgress, 1),
			BackgroundColor3 = Theme.Ivory,
			BorderSizePixel = 0,
			ZIndex = 58,
		}, stripBar)
		addCorner(stripFill, 99)
		addGradient(stripFill, { Theme.Vermilion, Theme.Gold }, 0)

		local accBar = make("Frame", {
			Size = UDim2.new(1, 0, 0, 30),
			BackgroundColor3 = csCard.bgColor,
			BackgroundTransparency = csCard.bgTrans,
			BorderSizePixel = 0,
			ZIndex = 56,
		}, WebhookPage)
		addCorner(accBar, 9)
		if isHigh then
			addStroke(accBar, csCard.strokeColor, 1, csCard.strokeTrans)
		end

		make("TextLabel", {
			Position = UDim2.fromOffset(10, 0),
			Size = UDim2.new(1, -106, 1, 0),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			Text = AccountName,
			TextColor3 = Theme.Gold,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 57,
		}, accBar)

		make("TextLabel", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			Size = UDim2.fromOffset(88, 20),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamMedium,
			Text = hasFileSystem() and "Per-Acc File" or "Session Save",
			TextColor3 = Theme.BeliGreen,
			TextSize = 10,
			TextXAlignment = Enum.TextXAlignment.Right,
			ZIndex = 57,
		}, accBar)

		local urlWrap = make("Frame", {
			Position = UDim2.fromOffset(0, 36),
			Size = UDim2.new(1, 0, 0, 32),
			BackgroundColor3 = csCard.bgColor,
			BackgroundTransparency = csCard.bgTrans,
			BorderSizePixel = 0,
			ClipsDescendants = true,
			ZIndex = 56,
		}, WebhookPage)
		addCorner(urlWrap, 9)
		local urlStroke = addStroke(urlWrap, csCard.strokeColor, 1, isHigh and csCard.strokeTrans or 0.84)

		local urlBox = make("TextBox", {
			Position = UDim2.fromOffset(10, 0),
			Size = UDim2.new(1, -20, 1, 0),
			BackgroundTransparency = 1,
			ClearTextOnFocus = false,
			Font = Enum.Font.Gotham,
			PlaceholderText = "Discord Webhook URL...",
			PlaceholderColor3 = Theme.Dim,
			Text = WebhookConfig.url,
			TextColor3 = Theme.Ivory,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 65,
		}, urlWrap)

		table.insert(viewConnections, urlBox.Focused:Connect(function()
			tween(urlStroke, 0.16, { Transparency = 0.25 })
		end))
		table.insert(viewConnections, urlBox.FocusLost:Connect(function()
			tween(urlStroke, 0.16, { Transparency = isHigh and csCard.strokeTrans or 0.84 })
			WebhookConfig.url = urlBox.Text or ""
		end))

		local intervalRow = make("Frame", {
			Position = UDim2.fromOffset(0, 74),
			Size = UDim2.new(1, 0, 0, 30),
			BackgroundColor3 = csCard.bgColor,
			BackgroundTransparency = csCard.bgTrans,
			BorderSizePixel = 0,
			ZIndex = 56,
		}, WebhookPage)
		addCorner(intervalRow, 9)
		if isHigh then
			addStroke(intervalRow, csCard.strokeColor, 1, csCard.strokeTrans)
		end

		make("TextLabel", {
			Position = UDim2.fromOffset(10, 0),
			Size = UDim2.fromOffset(120, 30),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamMedium,
			Text = "Auto Interval",
			TextColor3 = Theme.Muted,
			TextSize = 10,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 57,
		}, intervalRow)

		local intervalChoices = {
			{ label = "Off", min = 0 },
			{ label = "5m", min = 5 },
			{ label = "10m", min = 10 },
			{ label = "15m", min = 15 },
			{ label = "30m", min = 30 },
		}
		local intervalBtns = {}

		local function refreshIntervalUI()
			for _, item in ipairs(intervalChoices) do
				local b = intervalBtns[item.min]
				if WebhookConfig.intervalMin == item.min then
					b.btn.BackgroundColor3 = csAct.bgColor
					b.btn.BackgroundTransparency = csAct.bgTrans
					b.btn.TextColor3 = isHigh and Theme.PureWhite or Theme.Gold
				else
					b.btn.BackgroundColor3 = isHigh and Theme.PureWhite or Theme.Lacquer
					b.btn.BackgroundTransparency = isHigh and 0.92 or 0
					b.btn.TextColor3 = Theme.Muted
				end
			end
		end

		for idx, item in ipairs(intervalChoices) do
			local b = make("TextButton", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -8 - (5 - idx) * 44, 0.5, 0),
				Size = UDim2.fromOffset(40, 20),
				BackgroundColor3 = isHigh and Theme.PureWhite or Theme.Lacquer,
				BackgroundTransparency = isHigh and 0.92 or 0,
				BorderSizePixel = 0,
				Font = Enum.Font.GothamMedium,
				Text = item.label,
				TextColor3 = Theme.Muted,
				TextSize = 10,
				AutoButtonColor = false,
				ZIndex = 65,
			}, intervalRow)
			addCorner(b, 6)
			intervalBtns[item.min] = { btn = b }
			table.insert(viewConnections, b.MouseButton1Click:Connect(function()
				WebhookConfig.intervalMin = item.min
				refreshIntervalUI()
			end))
		end
		refreshIntervalUI()

		local whToggleGrid = make("Frame", {
			Position = UDim2.fromOffset(0, 110),
			Size = UDim2.new(1, 0, 0, 54),
			BackgroundTransparency = 1,
			ZIndex = 56,
		}, WebhookPage)

		local csSwOff = LiquidGlassSys.cardStyle("switch_off")
		local function makeIslandSwitch(col, row, label, configKey)
			local btn = make("TextButton", {
				Position = UDim2.new(col * 0.5, col == 1 and 3 or 0, row * 0.5, row == 1 and 2 or 0),
				Size = UDim2.new(0.5, -3, 0.5, -2),
				BackgroundColor3 = csCard.bgColor,
				BackgroundTransparency = csCard.bgTrans,
				BorderSizePixel = 0,
				Text = "",
				AutoButtonColor = false,
				ZIndex = 65,
			}, whToggleGrid)
			addCorner(btn, 7)
			if isHigh then
				addStroke(btn, csCard.strokeColor, 1, csCard.strokeTrans)
			end

			make("TextLabel", {
				Position = UDim2.fromOffset(10, 0),
				Size = UDim2.new(1, -48, 1, 0),
				BackgroundTransparency = 1,
				Font = Enum.Font.GothamMedium,
				Text = label,
				TextColor3 = Theme.Ivory,
				TextSize = 10,
				TextXAlignment = Enum.TextXAlignment.Left,
				ZIndex = 66,
			}, btn)

			local track = make("Frame", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -8, 0.5, 0),
				Size = UDim2.fromOffset(30, 15),
				BackgroundColor3 = WebhookConfig[configKey] and (isHigh and Theme.BeliGreen or Theme.Vermilion) or csSwOff.bgColor,
				BackgroundTransparency = WebhookConfig[configKey] and 0 or csSwOff.bgTrans,
				BorderSizePixel = 0,
				ZIndex = 66,
			}, btn)
			addCorner(track, 99)

			local knob = make("Frame", {
				AnchorPoint = Vector2.new(0, 0.5),
				Position = WebhookConfig[configKey] and UDim2.new(0, 17, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
				Size = UDim2.fromOffset(11, 11),
				BackgroundColor3 = WebhookConfig[configKey] and Theme.PaleGold or Theme.Muted,
				BorderSizePixel = 0,
				ZIndex = 67,
			}, track)
			addCorner(knob, 99)

			table.insert(viewConnections, btn.MouseButton1Click:Connect(function()
				WebhookConfig[configKey] = not WebhookConfig[configKey]
				local on = WebhookConfig[configKey]
				tween(track, 0.16, {
					BackgroundColor3 = on and (isHigh and Theme.BeliGreen or Theme.Vermilion) or csSwOff.bgColor,
					BackgroundTransparency = on and 0 or csSwOff.bgTrans,
				})
				tween(knob, 0.16, {
					Position = on and UDim2.new(0, 17, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
					BackgroundColor3 = on and Theme.PaleGold or Theme.Muted,
				})
			end))
		end

		makeIslandSwitch(0, 0, "Enable", "enabled")
		makeIslandSwitch(1, 0, "Level Up", "onLevelUp")
		makeIslandSwitch(0, 1, "Boss", "onBoss")
		makeIslandSwitch(1, 1, "Rare Fruit", "onFruit")

		local saveBtn = make("TextButton", {
			Position = UDim2.fromOffset(0, 170),
			Size = UDim2.new(0.5, -3, 0, 28),
			BackgroundColor3 = csAct.bgColor,
			BackgroundTransparency = csAct.bgTrans,
			BorderSizePixel = 0,
			Font = Enum.Font.GothamBold,
			Text = "Save",
			TextColor3 = isHigh and Theme.PureWhite or Theme.PaleGold,
			TextSize = 11,
			AutoButtonColor = false,
			ZIndex = 65,
		}, WebhookPage)
		addCorner(saveBtn, 8)
		if isHigh then
			addStroke(saveBtn, csAct.strokeColor, 1, csAct.strokeTrans)
		end

		local sendBtn = make("TextButton", {
			Position = UDim2.new(0.5, 3, 0, 170),
			Size = UDim2.new(0.5, -3, 0, 28),
			BackgroundColor3 = csCtrl.bgColor,
			BackgroundTransparency = csCtrl.bgTrans,
			BorderSizePixel = 0,
			Font = Enum.Font.GothamBold,
			Text = "Send Report",
			TextColor3 = Theme.Ivory,
			TextSize = 11,
			AutoButtonColor = false,
			ZIndex = 65,
		}, WebhookPage)
		addCorner(sendBtn, 8)
		addStroke(sendBtn, csCtrl.strokeColor, 1, csCtrl.strokeTrans)

		expandedWhStatusLbl = make("TextLabel", {
			Position = UDim2.fromOffset(2, 200),
			Size = UDim2.new(1, -4, 0, 12),
			BackgroundTransparency = 1,
			Font = Enum.Font.Gotham,
			Text = lastWebhookStatusText,
			TextColor3 = Theme.Muted,
			TextSize = 9,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 57,
		}, WebhookPage)

		table.insert(viewConnections, saveBtn.MouseButton1Click:Connect(function()
			WebhookConfig.url = urlBox.Text or ""
			local _, msg = saveAccountWebhook()
			setExpandedWebhookStatus(msg)
		end))

		table.insert(viewConnections, sendBtn.MouseButton1Click:Connect(function()
			WebhookConfig.url = urlBox.Text or ""
			saveAccountWebhook()
			local _, msg = sendKaitunWebhook("MANUAL", "Blox Fruits | Kaitun Status", false)
			setExpandedWebhookStatus(msg)
		end))

		activeViewTick = function(dt, now)
			local p = (math.sin(now * 3.2) + 1) * 0.5
			hDotHalo.Size = UDim2.fromOffset(11 + p * 5, 11 + p * 5)
			hDotHalo.BackgroundTransparency = 0.56 + p * 0.34
			timerLbl.Text = formatSessionDuration(os.clock() - State.sessionStart)
			ovLvlVal.Text = formatNumber(KaitunData.level)
			lvlTick.Visible = (tonumber(KaitunData.level) or 0) >= MAX_LEVEL
			ovBeliVal.Text = "$" .. formatShort(KaitunData.beli)
			ovFragVal.Text = formatNumber(KaitunData.fragments)
			ovFruitVal.Text = KaitunData.fruit
			for _, item in ipairs(milestoneChips) do
				local chipStyle = item.data.obtained and csChipOn or csChipOff
				item.chip.BackgroundColor3 = chipStyle.bgColor
				item.chip.BackgroundTransparency = chipStyle.bgTrans
				item.dot.BackgroundColor3 = item.data.obtained and Theme.BeliGreen or Theme.Dim
				item.lbl.TextColor3 = item.data.obtained and Theme.Ivory or Theme.Dim
				item.img.ImageTransparency = item.data.obtained and 0 or 0.55
				item.tick.Visible = item.data.obtained == true
				item.dot.Visible = not item.tick.Visible
			end
			if tickSettings then
				tickSettings()
			end
			if State.flightDist > 0 then
				stripTitle.Text = string.format("%s  •  %dm", State.targetMob, math.floor(State.flightDist))
				stripFill.Size = UDim2.fromScale(clamp(1 - State.flightDist / math.max(1, State.flightStartDist), 0.04, 1), 1)
			else
				stripTitle.Text = State.combatMax > 0 and string.format("%s  •  %d/%d", KaitunData.currentTask, State.combatKills, State.combatMax) or KaitunData.currentTask
				stripFill.Size = UDim2.fromScale(clamp(State.xpProgress, 0.05, 1), 1)
			end
			loadoutMini.Text = (KaitunData.loadout[1] or "Chưa có đồ") .. "  •  " .. KaitunData.seaDisplay
		end
	end
end

-- ═════════════ ISLE: đa nhiệm, toggle pill, success, vuốt lên, API ═════════════
Isle = (function()
	local M = {}
	local live, toasts = {}, {}
	local toast, pinned, cardKind = nil, nil, nil
	local open = false
	local toastTok, cardTok, swipedAt, version = 0, 0, 0, 0
	local ORDER = { "boss", "fruit", "quest", "track", "xmas" }
	-- Christmas luon giu cho pill rieng
	local SIDE = { "xmas", "boss", "fruit", "quest", "track" }
	local ICE = Color3.fromRGB(105, 196, 255)
	local BLUE, GOLD, GREEN, RED = Color3.fromRGB(64, 156, 255), Color3.fromRGB(255, 196, 64), Color3.fromRGB(72, 220, 128), Color3.fromRGB(255, 80, 88)
	local WHITE, SUB = Color3.new(1, 1, 1), Color3.fromRGB(170, 172, 186)

	local function val(v)
		if type(v) == "function" then
			local ok, r = pcall(v)
			return ok and r or nil
		end
		return v
	end

	local function text(parent, props)
		local p = {
			BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = WHITE,
			TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 57,
		}
		for k, v in pairs(props) do p[k] = v end
		return make("TextLabel", p, parent)
	end

	-- icon vẽ bằng frame, không phụ thuộc asset
	local function icon(kind, parent, px, color, z)
		local h = make("Frame", { Name = "Icon", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(px, px), BackgroundTransparency = 1, ZIndex = z or 58 }, parent)
		local function bar(x1, y1, x2, y2, t)
			local dx, dy = (x2 - x1) * px, (y2 - y1) * px
			local f = make("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale((x1 + x2) / 2, (y1 + y2) / 2),
				Size = UDim2.fromOffset(math.sqrt(dx * dx + dy * dy), t), Rotation = math.deg(math.atan2(dy, dx)),
				BackgroundColor3 = color, BorderSizePixel = 0, ZIndex = z or 58,
			}, h)
			addCorner(f, 99)
		end
		local t = math.max(2, math.floor(px * 0.13))
		if kind == "snow" then
			for i = 0, 5 do
				local a = math.rad(i * 60 - 90)
				local cx, cy = math.cos(a), math.sin(a)
				bar(0.5, 0.5, 0.5 + cx * 0.46, 0.5 + cy * 0.46, t)
				local bx, by = 0.5 + cx * 0.26, 0.5 + cy * 0.26
				for _, side in ipairs({ -1, 1 }) do
					local b = a + side * math.rad(45)
					bar(bx, by, bx + math.cos(b) * 0.15, by + math.sin(b) * 0.15, math.max(1, t - 1))
				end
			end
		elseif kind == "check" then
			bar(0.14, 0.52, 0.4, 0.76, t)
			bar(0.4, 0.76, 0.86, 0.26, t)
		elseif kind == "x" then
			bar(0.22, 0.22, 0.78, 0.78, t)
			bar(0.78, 0.22, 0.22, 0.78, t)
		elseif kind == "sword" then
			bar(0.84, 0.14, 0.36, 0.64, t + 1)
			bar(0.24, 0.52, 0.48, 0.78, t)
			bar(0.3, 0.7, 0.14, 0.86, t)
		elseif kind == "bloom" then
			for i = 0, 4 do
				local a = math.rad(i * 72 - 90)
				local petal = make("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5 + math.cos(a) * 0.27, 0.5 + math.sin(a) * 0.27), Size = UDim2.fromOffset(px * 0.42, px * 0.42), BackgroundColor3 = color, BorderSizePixel = 0, ZIndex = z or 58 }, h)
				addCorner(petal, 99)
			end
			local core = make("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(px * 0.26, px * 0.26), BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = (z or 58) + 1 }, h)
			addCorner(core, 99)
		elseif kind == "track" then
			bar(0.2, 0.14, 0.2, 0.8, t)
			bar(0.2, 0.14, 0.82, 0.52, t)
			bar(0.82, 0.52, 0.2, 0.8, t)
			bar(0.46, 0.64, 0.66, 0.92, t)
		elseif kind == "bag" then
			bar(0.2, 0.4, 0.8, 0.4, t)
			bar(0.2, 0.4, 0.28, 0.86, t)
			bar(0.8, 0.4, 0.72, 0.86, t)
			bar(0.28, 0.86, 0.72, 0.86, t)
			bar(0.34, 0.4, 0.42, 0.16, t)
			bar(0.66, 0.4, 0.58, 0.16, t)
			bar(0.42, 0.16, 0.58, 0.16, t)
		else
			bar(0.5, 0.14, 0.5, 0.62, t + 1)
			bar(0.5, 0.82, 0.5, 0.86, t + 1)
		end
		return h
	end

	-- thanh tiến trình sao băng kiểu Maru
	local function comet(parent, pos, size, color)
		local track = make("Frame", { Position = pos, Size = size, BackgroundColor3 = WHITE, BackgroundTransparency = 0.82, BorderSizePixel = 0, ZIndex = 56 }, parent)
		addCorner(track, 99)
		local fill = make("Frame", { Size = UDim2.fromScale(0, 1), BackgroundColor3 = color, BorderSizePixel = 0, ZIndex = 57 }, track)
		addCorner(fill, 99)
		local tail = make("Frame", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.fromOffset(34, size.Y.Offset), BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = 58 }, track)
		addCorner(tail, 99)
		addGradient(tail, { color, color:Lerp(WHITE, 0.78) }, 0, NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.45, 0.5), NumberSequenceKeypoint.new(1, 0) }))
		local bloom = make("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, -3, 0.5, 0), Size = UDim2.fromOffset(12, size.Y.Offset + 9), BackgroundColor3 = color, BackgroundTransparency = 0.6, BorderSizePixel = 0, ZIndex = 57 }, tail)
		addCorner(bloom, 99)
		local shown = 0
		return function(target, dt, now)
			target = clamp(target or 0, 0, 1)
			shown = shown + (target - shown) * math.min(1, dt * 7)
			fill.Size = UDim2.fromScale(shown, 1)
			tail.Position = UDim2.new(shown, 0, 0.5, 0)
			tail.Visible = shown > 0.02
			bloom.BackgroundTransparency = 0.6 + 0.28 * math.abs(math.sin(now * 3.4))
		end
	end

	-- ───── dữ liệu từng hoạt động ─────
	local function primary()
		if pinned and live[pinned] then return pinned end
		pinned = nil
		local picked
		for _, k in ipairs(ORDER) do
			if live[k] then
				-- trái đã nhặt không chiếm chỗ của việc đang làm
				if k == "fruit" and live[k].data.picked and cardKind ~= "fruit" then
					picked = k
				else
					return k
				end
			end
		end
		return picked
	end

	local function info(kind)
		local a = live[kind]
		local d = a and a.data or {}
		if kind == "track" then
			local dist = tonumber(val(d.Distance)) or 0
			a.start = math.max(a.start or 0, dist, 1)
			return {
				color = d.Color or BLUE, icon = "track", title = val(d.Title) or "Đang tìm đường",
				sub = val(d.Content) or "", value = string.format("%dm", math.floor(dist + 0.5)),
				progress = tonumber(val(d.Progress)) or (1 - dist / a.start),
			}
		elseif kind == "quest" then
			local cur, tot = tonumber(val(d.Current)) or 0, tonumber(val(d.Total)) or 0
			return {
				color = d.Color or GOLD, icon = "sword", title = val(d.Title) or "Data Quest",
				sub = val(d.Content) or "", value = tot > 0 and string.format("%d/%d", cur, tot) or tostring(val(d.Value) or ""),
				progress = tonumber(val(d.Progress)) or (tot > 0 and cur / tot or 0),
				note = val(d.Unit) ~= "" and val(d.Unit) or nil,
				left = val(d.Left), right = val(d.Right),
			}
		elseif kind == "xmas" then
			local cur, tot = tonumber(val(d.Current)) or 0, tonumber(val(d.Total)) or 0
			return {
				color = ICE, icon = "snow", title = val(d.Title) or "Sự kiện Christmas",
				sub = val(d.Content) or "", value = tot > 0 and string.format("%d/%d", cur, tot) or tostring(val(d.Value) or ""),
				progress = tot > 0 and cur / tot or 0, note = tot > 0 and "quà đã giao" or "lượt quà",
				left = val(d.Left), right = val(d.Right),
			}
		elseif kind == "boss" then
			-- đang bay tới: hiện mét; tới nơi: hiện % máu. Thanh = máu boss còn lại
			local far = State.bossDist > 0
			local hp = string.format("%d%%", math.ceil(clamp(State.bossHp, 0, 1) * 100))
			return {
				color = RED, icon = "alert", title = State.bossName,
				sub = far and "Đang tới chỗ boss" or "Đang đánh boss",
				value = far and string.format("%dm", math.ceil(State.bossDist)) or hp,
				note = far and "còn lại" or "máu boss",
				progress = State.bossHp,
			}
		end
		local dist = tonumber(val(d.Distance)) or 0
		if a then a.start = math.max(a.start or 0, dist, 1) end
		return {
			color = Theme.FruitPink, icon = "bloom", title = val(d.Name) or State.fruitName,
			sub = d.picked and "Đã nhặt được trái" or "Đang tới chỗ trái",
			value = d.picked and "Đã nhặt" or string.format("%dm", math.floor(dist)),
			progress = d.picked and 1 or (a and 1 - dist / a.start or 0),
		}
	end

	-- ───── hai view mới ─────
	function M.renderCard(mode, container)
		local kind = mode == "TRACK" and "track" or mode == "FRUIT" and "fruit" or mode == "BOSS" and "boss" or mode == "XMAS" and "xmas" or "quest"
		if not live[kind] then return end
		local compact = cardKind ~= kind
		local f = info(kind)
		if compact then
			morphIsland(178, 38, 19, false)
			local ic = make("Frame", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 14, 0.5, 0), Size = UDim2.fromOffset(18, 18), BackgroundTransparency = 1, ZIndex = 57 }, container)
			icon(f.icon, ic, 17, f.color)
			local v = text(container, { Position = UDim2.fromOffset(40, 0), Size = UDim2.new(1, -56, 1, 0), TextXAlignment = Enum.TextXAlignment.Right, TextColor3 = f.color, TextSize = 14, Text = f.value })
			activeViewTick = function()
				if not live[kind] then return end
				v.Text = info(kind).value
			end
			return
		end
		if kind == "fruit" then
			morphIsland(340, 92, 40, false)
			morphSpring.ty = math.floor(22 + 37 * Device.k)
			local tile = make("Frame", { Position = UDim2.fromOffset(20, 20), Size = UDim2.fromOffset(52, 52), BackgroundColor3 = f.color, BackgroundTransparency = 0.84, BorderSizePixel = 0, ZIndex = 56 }, container)
			addCorner(tile, 17)
			local flower = buildHoaDaoBlossom(tile, 44, UDim2.fromScale(0.5, 0.5), 1, 58)
			-- nở hoa: từng cánh bung ra, cả bông xoay nhẹ
			for i, petal in ipairs(flower.petals) do
				local goal = petal.targetSize
				petal.inst.BackgroundTransparency = 0
				Motion.spring(petal.inst, 0.55, 0.55, function(p)
					petal.inst.Size = UDim2.fromOffset(math.max(0, goal.X.Offset * p), math.max(0, goal.Y.Offset * p))
				end, 0.18 + i * 0.07)
			end
			flower.stamen.BackgroundTransparency = 0
			Motion.spring(flower.stamen, 0.5, 0.6, function(p)
				local goal = flower.stamenTarget
				flower.stamen.Size = UDim2.fromOffset(math.max(0, goal.X.Offset * p), math.max(0, goal.Y.Offset * p))
			end, 0.6)
			Motion.spring(flower.container, 1.1, 0.8, function(p)
				flower.container.Rotation = -70 * (1 - p)
			end, 0.18)
			text(container, { Position = UDim2.fromOffset(88, 25), Size = UDim2.fromOffset(160, 20), TextSize = 15, Text = f.title })
			local sub = text(container, { Position = UDim2.fromOffset(88, 49), Size = UDim2.fromOffset(160, 16), Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = SUB, Text = f.sub })
			local value = text(container, { Position = UDim2.fromOffset(244, 34), Size = UDim2.fromOffset(76, 22), TextSize = 14, TextColor3 = f.color, TextXAlignment = Enum.TextXAlignment.Right, Text = f.value })
			activeViewTick = function()
				if not live[kind] then return end
				local n = info(kind)
				sub.Text, value.Text = n.sub, n.value
			end
			return
		end
		local isQ = kind == "quest" or kind == "boss" or kind == "xmas" -- boss dùng đúng khung data quest
		local hasCaps = isQ and (f.left ~= nil or f.right ~= nil)
		local W, H = 371, hasCaps and 140 or isQ and 120 or 108
		morphIsland(W, H, 44, false)
		morphSpring.ty = math.floor(22 + 37 * Device.k)
		local tile = make("Frame", { Position = UDim2.fromOffset(22, 18), Size = UDim2.fromOffset(48, 48), BackgroundColor3 = f.color, BackgroundTransparency = 0.82, BorderSizePixel = 0, ZIndex = 56 }, container)
		addCorner(tile, 15)
		icon(f.icon, tile, 28, f.color)
		local title = text(container, { Position = UDim2.fromOffset(84, 23), Size = UDim2.fromOffset(W - 232, 20), TextSize = 15 })
		local sub = text(container, { Position = UDim2.fromOffset(84, 45), Size = UDim2.fromOffset(W - 232, 16), Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = SUB })
		local value = text(container, { Position = UDim2.fromOffset(W - 142, 23), Size = UDim2.fromOffset(118, 20), TextSize = 17, TextColor3 = f.color, TextXAlignment = Enum.TextXAlignment.Right })
		local note = text(container, { Position = UDim2.fromOffset(W - 142, 45), Size = UDim2.fromOffset(118, 16), Font = Enum.Font.GothamMedium, TextSize = 10, TextColor3 = SUB, TextXAlignment = Enum.TextXAlignment.Right, Text = f.note or (isQ and "tiến độ" or "còn lại") })
		local bar = comet(container, UDim2.fromOffset(24, isQ and 98 or 84), UDim2.fromOffset(W - 48, 5), f.color)
		local capL, capR
		if hasCaps then
			capL = text(container, { Position = UDim2.fromOffset(24, 112), Size = UDim2.fromOffset(155, 16), Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = SUB })
			capR = text(container, { Position = UDim2.fromOffset(W - 179, 112), Size = UDim2.fromOffset(155, 16), Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = SUB, TextXAlignment = Enum.TextXAlignment.Right })
		end
		activeViewTick = function(dt, now)
			if not live[kind] then return end
			local n = info(kind)
			title.Text, sub.Text, value.Text = n.title, n.sub, n.value
			if n.note then note.Text = n.note end
			if capL then capL.Text, capR.Text = n.left or "", n.right or "" end
			bar(n.progress, dt, now)
		end
		activeViewTick(1 / 60, os.clock())
	end

	-- success kiểu Face ID của Maru
	function M.renderSuccess(container)
		local t = toast
		if not t then return end
		local d = t.data
		local ok = d.Success ~= false
		local color = d.Color or (ok and GREEN or RED)
		morphIsland(196, 148, 46, not ok)
		morphSpring.ty = math.floor(22 + 37 * Device.k)
		local ring = make("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 50), Size = UDim2.fromOffset(52, 52), BackgroundTransparency = 1, ZIndex = 57 }, container)
		addCorner(ring, 99)
		addStroke(ring, color, 3, 0)
		local rs = make("UIScale", { Scale = 0.6 }, ring)
		tween(rs, 0.5, { Scale = 1 }, Enum.EasingStyle.Back)
		local holder = make("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 50), Size = UDim2.fromOffset(28, 28), BackgroundTransparency = 1, ZIndex = 58 }, container)
		local gs = make("UIScale", { Scale = 0 }, holder)
		icon(ok and (d.Icon or "check") or "x", holder, 26, color)
		task.delay(0.08, function() tween(gs, 0.5, { Scale = 1 }, Enum.EasingStyle.Back) end)
		text(container, { Position = UDim2.fromOffset(10, 91), Size = UDim2.new(1, -20, 0, 20), TextSize = 13, TextColor3 = color, TextXAlignment = Enum.TextXAlignment.Center, Text = tostring(d.Title or "Thành công") })
		text(container, { Position = UDim2.fromOffset(12, 113), Size = UDim2.new(1, -24, 0, 16), Font = Enum.Font.GothamMedium, TextSize = 10, TextColor3 = SUB, TextXAlignment = Enum.TextXAlignment.Center, Text = tostring(d.Content or "") })
	end

	-- ───── toggle pill cạnh island ─────
	-- nằm dưới island (ZIndex 90) để pill tách ra / chui vào từ phía sau
	local dock = make("Frame", { Name = "IsleDock", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 89 }, ScreenGui)
	local pills = {}
	local born

	-- tối đa 3 việc: island chính + 1 pill + 1 toggle icon
	local PILL_W, DOT_W, GAP = 96, 37, 8
	local function entry(k, form)
		local n = info(k)
		return { key = k, icon = n.icon, color = n.color, label = n.value, form = form }
	end

	local function pillSpec()
		local list = {}
		if open then
			if toast then
				local d = toast.data
				local ok = d.Success ~= false
				local label = toast.notify and tostring(d.Title or "") or (tostring(d.Title or "Đã xong") .. (d.Content and d.Content ~= "" and (" • " .. tostring(d.Content)) or ""))
				table.insert(list, { key = "toast", icon = ok and (d.Icon or "check") or "x", color = d.Color or (ok and GREEN or RED), label = label, form = "wide" })
			end
			for _, k in ipairs(SIDE) do
				if live[k] and #list < 3 then table.insert(list, entry(k, "pill")) end
			end
		elseif not toast then
			-- đang có thẻ success/thông báo thì ẩn hết, hết thẻ mới tách lại
			local main = primary()
			for _, k in ipairs(SIDE) do
				if live[k] and k ~= main and #list < 2 then
					table.insert(list, entry(k, #list == 0 and "pill" or "dot"))
				end
			end
		end
		return list
	end

	local function newPill(spec)
		local b = make("TextButton", { AnchorPoint = Vector2.new(0, 0), Size = UDim2.fromOffset(37, 37), BackgroundColor3 = State.graphicsMode == "HIGH" and Color3.new(1, 1, 1) or Color3.fromRGB(8, 8, 10), Text = "", AutoButtonColor = false, ClipsDescendants = true, ZIndex = 62 }, dock)
		if State.graphicsMode == "HIGH" then
			addGradient(b, { Color3.fromRGB(38, 40, 52), Color3.fromRGB(8, 8, 12) }, 90)
		end
		addCorner(b, 99)
		local st = addStroke(b, spec.color, 1.4, 0.35)
		local ic = make("Frame", { Position = UDim2.fromOffset(9, 9), Size = UDim2.fromOffset(18, 18), BackgroundTransparency = 1, ZIndex = 63 }, b)
		icon(spec.icon, ic, 17, spec.color, 63)
		local lbl = text(b, { Position = UDim2.fromOffset(36, 0), Size = UDim2.new(1, -44, 1, 0), ZIndex = 63, TextColor3 = spec.color })
		local sc = make("UIScale", { Scale = 0.3 }, b)
		tween(sc, 0.42, { Scale = Device.k }, Enum.EasingStyle.Back)
		local neck = make("Frame", { Name = "Neck", BackgroundColor3 = State.graphicsMode == "HIGH" and Color3.fromRGB(22, 23, 32) or Color3.fromRGB(8, 8, 10), BorderSizePixel = 0, Visible = false, ZIndex = 61 }, dock)
		addCorner(neck, 99)
		local p = { neck = neck, btn = b, label = lbl, scale = sc, stroke = st, icon = spec.icon, x = 0, y = 0, w = 37, vx = 0, vy = 0, vw = 0 }
		b.MouseButton1Click:Connect(function()
			if os.clock() - swipedAt < 0.3 or spec.key == "toast" then return end
			M.swap(spec.key)
		end)
		return p
	end

	local function stepDock(dt)
		local shown = IslandRoot.Visible and not State.loadingActive
		dock.Visible = shown
		if not shown then return end
		local origin = ScreenGui.AbsolutePosition
		local pos, size = IslandRoot.AbsolutePosition - origin, IslandRoot.AbsoluteSize
		local screen = ScreenGui.AbsoluteSize
		local list, seen = pillSpec(), {}
		local k = Device.k -- pill giữ cỡ gốc, phóng bằng UIScale; vị trí tính bằng px màn hình
		local pillW, dotW, gapW = PILL_W * k, DOT_W * k, GAP * k

		-- chia chỗ
		local slots = {}
		local dropped = not open and morphSpring.ty > 20 -- thẻ đã thả xuống dưới
		if open then
			local total = 0
			for i, s in ipairs(list) do
				local w = s.form == "wide" and clamp(52 + (utf8.len(s.label) or #s.label) * 7, 120, 320) or 88
				slots[i] = { w = w }
				total += w * k + (i > 1 and gapW or 0)
			end
			local x = screen.X / 2 - total / 2
			local y = math.min(pos.Y + size.Y + gapW, screen.Y - 46 * k)
			for _, slot in ipairs(slots) do
				slot.x, slot.y = x, y
				x += slot.w * k + gapW
			end
		else
			for i, s in ipairs(list) do
				local w = s.form == "pill" and PILL_W or DOT_W
				local x
				if dropped then
					-- chỗ trên đỉnh đang trống: pill nằm giữa, icon bên phải nó
					x = i == 1 and screen.X / 2 - pillW / 2 or screen.X / 2 + pillW / 2 + gapW
				else
					-- pill bên phải island, icon bên trái
					x = i == 1 and pos.X + size.X + gapW or pos.X - gapW - dotW
				end
				slots[i] = { x = clamp(x, 4, screen.X - w * k - 4), y = 14, w = w }
			end
		end

		for i, s in ipairs(list) do
			local slot = slots[i]
			seen[s.key] = true
			local p = pills[s.key]
			if p and p.icon ~= s.icon then
				p.btn:Destroy()
				p.neck:Destroy()
				p = nil
			end
			if not p then
				p = newPill(s)
				local from = born and born.key == s.key and born or nil
				p.x = from and from.x or (pos.X + size.X / 2 - dotW / 2) -- tách ra từ trong island
				p.y = from and from.y or pos.Y
				p.w = from and from.w or DOT_W
				pills[s.key] = p
			end
			local omega = 2 * math.pi / 0.46
			local step = math.min(dt, 1 / 20)
			for key, goal in pairs({ x = slot.x, y = slot.y, w = slot.w }) do
				p[key], p["v" .. key] = Motion.step(p[key], p["v" .. key], goal, omega, 0.76, step)
			end
			p.btn.Position = UDim2.fromOffset(math.floor(p.x + 0.5), math.floor(p.y + 0.5))
			p.btn.Size = UDim2.fromOffset(math.max(DOT_W, p.w), DOT_W)
			p.label.Text = s.label
			p.label.Visible = p.w > 50
			p.label.TextTransparency = 1 - clamp((p.w - 58) / 34, 0, 1)
			-- cổ nối giữa pill và island lúc đang tách/nhập
			local left = p.x + p.w * k / 2 < pos.X + size.X / 2
			local gap = left and pos.X - (p.x + p.w * k) or p.x - (pos.X + size.X)
			local near = 1 - clamp(gap / (26 * k), 0, 1)
			local show = not open and math.abs(p.y - pos.Y) < 12 and gap > -4 and gap < 26 * k and math.abs(p.vx) > 14
			p.neck.Visible = show
			if show then
				local h = math.floor(dotW * 0.72 * near * near)
				local from = left and p.x + p.w * k - 10 or pos.X + size.X - 10
				p.neck.Position = UDim2.fromOffset(math.floor(from), math.floor(p.y + dotW / 2 - h / 2))
				p.neck.Size = UDim2.fromOffset(math.floor(math.max(0, gap) + 20), h)
			end
			p.stroke.Color = s.color
			if p.k ~= k then -- đổi cỡ màn hình
				if p.k then p.scale.Scale = k end
				p.k = k
			end
		end
		born = nil

		-- pill biến mất: chui ngược vào island
		for key, p in pairs(pills) do
			if not seen[key] then
				pills[key] = nil
				p.label.Visible = false
				p.neck:Destroy()
				local goal = UDim2.fromOffset(math.floor(pos.X + size.X / 2 - dotW / 2), math.floor(pos.Y))
				tween(p.btn, 0.34, { Position = goal, Size = UDim2.fromOffset(DOT_W, DOT_W) }, Enum.EasingStyle.Quint)
				tween(p.scale, 0.34, { Scale = 0.55 * k }, Enum.EasingStyle.Quad)
				task.delay(0.35, function() p.btn:Destroy() end)
			end
		end

	end
	trackConn(RunService.RenderStepped:Connect(stepDock))

	-- ───── quyết định island đang hiện gì ─────
	local shownSig
	local function present(force)
		local mode, sig
		if open then
			mode, sig = "EXPANDED", "EXPANDED"
		elseif toast then
			mode = toast.notify and "WEBHOOK" or "SUCCESS"
			sig = mode .. toast.id
			if toast.notify then
				State.webhookTitle = tostring(toast.data.Title or "")
				State.webhookTag = tostring(toast.data.Tag or "OK")
			end
		else
			local k = primary()
			if not k then
				mode, sig = "IDLE", "IDLE"
			else
				mode = k == "track" and "TRACK" or k == "quest" and "QUEST" or string.upper(k)
				sig = mode .. tostring(cardKind == k) .. tostring(k == "fruit" and live[k].data.picked == true)
			end
		end
		if force or sig ~= shownSig then
			shownSig = sig
			showView(mode, true)
		end
	end

	local function openCard(kind, dur)
		cardKind = kind
		cardTok += 1
		local mine = cardTok
		task.delay(dur or 5, function()
			if cardTok == mine then
				cardKind = nil
				present()
			end
		end)
	end

	local function nextToast()
		toast = table.remove(toasts, 1)
		if toast then
			toastTok += 1
			local mine = toastTok
			task.delay(tonumber(toast.data.Duration) or 2.6, function()
				if toastTok == mine then
					nextToast()
					present()
				end
			end)
		end
	end

	local function push(data, notify)
		version += 1
		if #toasts >= 4 then table.remove(toasts, 1) end
		table.insert(toasts, { data = data or {}, notify = notify, id = version })
		if not toast then
			nextToast()
			present()
		end
	end

	local function set(kind, data)
		local fresh = not live[kind]
		live[kind] = { data = data or {} }
		if fresh and (kind == "fruit" or (kind ~= "boss" and primary() == kind)) then openCard(kind) end
		present()
	end

	local function remove(kind)
		live[kind] = nil
		if pinned == kind then pinned = nil end
		present()
	end

	function M.swap(kind)
		if not live[kind] then return end
		local old = primary()
		local pill = pills[kind]
		if not open and old and old ~= kind and pill then
			-- island mới lớn lên từ pill, island cũ thu vào pill
			local origin = ScreenGui.AbsolutePosition
			local pos, size = IslandRoot.AbsolutePosition - origin, IslandRoot.AbsoluteSize
			born = { key = old, x = pos.X, y = pos.Y, w = size.X }
			local m = morphSpring
			m.x = pill.x + pill.w / 2 - (pos.X + size.X / 2 - m.x)
			m.w, m.h, m.r, m.y, m.vx, m.vy, m.vw, m.vh, m.busy = pill.w, 37, 19, pill.y, 0, 0, 0, 0, true
			pill.btn:Destroy()
			pill.neck:Destroy()
			pills[kind] = nil
		end
		pinned = kind
		open = false
		openCard(kind)
		present(true)
		morphSpring.resp, morphSpring.damp = 0.52, 0.76
	end

	function M.expand()
		if State.loadingActive then return end
		open = true
		present()
	end

	function M.collapse()
		open = false
		present()
	end

	function M.toggle()
		if open then M.collapse() else M.expand() end
	end

	function M.tap()
		if State.loadingActive or os.clock() - swipedAt < 0.3 then return end
		if M.swallow then M.swallow = false return end
		local k = primary()
		if not toast and not k then
			M.expand() -- pill nghỉ: nhấn 1 cái là mở
			morphSpring.resp, morphSpring.damp = 0.5, 0.72
		elseif not toast and cardKind ~= k then
			openCard(k)
			present()
		end -- đang có thông báo: chỉ nhấn giữ mới mở GUI
	end

	-- [QM-FARM] FX nhấn giữ mở GUI | M.HOLD giây | gắn tại: IslandHitbox, cap
	do
		M.HOLD = 0.45
		local held
		local function release()
			if held then
				held = nil
				tween(IslandScale, 0.3, { Scale = Device.k }, Enum.EasingStyle.Back)
			end
		end
		function M.bindHold(btn)
			btn.InputBegan:Connect(function(i)
				local t = i.UserInputType
				if t ~= Enum.UserInputType.Touch and t ~= Enum.UserInputType.MouseButton1 then return end
				M.swallow = false
				if open or State.loadingActive or not (toast or primary()) then return end
				local mine = { input = i, x = i.Position.X, y = i.Position.Y }
				held = mine
				tween(IslandScale, M.HOLD, { Scale = 0.94 * Device.k }, Enum.EasingStyle.Sine)
				task.delay(M.HOLD, function()
					if held ~= mine then return end
					release()
					if toast or primary() then
						M.swallow = true
						M.expand()
						morphSpring.resp, morphSpring.damp = 0.5, 0.72
					end
				end)
			end)
		end
		trackConn(UserInputService.InputEnded:Connect(function(i)
			if held and (i == held.input or i.UserInputType == Enum.UserInputType.MouseButton1) then release() end
		end))
		trackConn(UserInputService.InputChanged:Connect(function(i)
			if not held then return end
			local same = i == held.input or i.UserInputType == Enum.UserInputType.MouseMovement
			if same and math.abs(i.Position.X - held.x) + math.abs(i.Position.Y - held.y) > 16 then release() end
		end))
	end

	function M.fruit(name)
		local item = { data = { Name = name, picked = true } }
		live.fruit = item
		pinned = nil
		openCard("fruit", 4)
		present()
		task.delay(20, function()
			if live.fruit == item then
				live.fruit = nil
				if pinned == "fruit" then pinned = nil end
				present()
			end
		end)
	end

	-- vuốt lên: đóng mọi island đang mở rộng và mọi thông báo
	function M.collapseAll()
		open, cardKind, toast = false, nil, nil
		toastTok += 1
		cardTok += 1
		table.clear(toasts)
		present()
	end

	do
		local drag
		local function isPress(i)
			return i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1
		end
		local function hook(o)
			if o:IsA("GuiObject") then
				o.InputBegan:Connect(function(i)
					if isPress(i) and (not drag or drag.input ~= i) then
						drag = { input = i, x = i.Position.X, y = i.Position.Y }
					end
				end)
			end
		end
		for _, root in ipairs({ IslandRoot, dock }) do
			trackConn(root.DescendantAdded:Connect(hook))
			for _, o in ipairs(root:GetDescendants()) do hook(o) end
		end
		local function move(i, ended)
			local d = drag
			if not d then return end
			if M.tabDrag then d.locked = true end
			if d.locked then
				if ended then drag = nil end
				return
			end
			local mouse = d.input.UserInputType == Enum.UserInputType.MouseButton1
			local same = i == d.input or (mouse and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.MouseMovement))
			if not same then return end
			local dx, dy = i.Position.X - d.x, i.Position.Y - d.y
			if not d.done and dy <= -30 and math.abs(dy) > math.abs(dx) * 1.2 then
				d.done = true
				swipedAt = os.clock()
				M.collapseAll()
			end
			if ended then
				if d.done then swipedAt = os.clock() end
				drag = nil
			end
		end
		trackConn(UserInputService.InputChanged:Connect(function(i) move(i, false) end))
		trackConn(UserInputService.InputEnded:Connect(function(i) move(i, true) end))
	end

	-- ───── nối với logic cũ (sim / level up / webhook) ─────
	function M.route(mode, force)
		if mode == "EXPANDED" then
			open = true
			present(force)
		elseif mode == "IDLE" then
			local fruit = live.fruit
			table.clear(live)
			if fruit and fruit.data.picked then live.fruit = fruit end
			pinned, cardKind = nil, nil
			present()
		elseif mode == "FLYING" then
			pinned = "track"
			set("track", {
				Title = function() return State.targetMob end,
				Content = function() return State.flightDest end,
				Distance = function() return State.flightDist end,
				Progress = function() return 1 - State.flightDist / math.max(1, State.flightStartDist) end,
			})
		elseif mode == "COMBAT" then
			live.track = nil -- đã tới nơi
			pinned = "quest"
			set("quest", {
				Title = function() return State.targetMob end,
				Content = function() return State.islandName .. "  •  " .. KaitunData.fruit end,
				Current = function() return State.combatKills end,
				Total = function() return State.combatMax end,
			})
		elseif mode == "BOSS" then
			pinned = "boss"
			set(pinned, {})
		elseif mode == "FRUIT" then
			live.fruit = nil
			pinned = "fruit"
			set("fruit", {
				Name = function() return State.fruitName end,
				Distance = function() return State.fruitDist end,
			})
		elseif mode == "QUEST_DONE" then
			local boss = live.boss ~= nil
			live.quest, live.boss = nil, nil
			push({ Title = boss and "Đã hạ boss" or "Xong nhiệm vụ", Content = State.targetMob })
			present()
		elseif mode == "LEVEL_UP" then
			push({ Title = "Lên level thành công" })
		elseif mode == "WEBHOOK" then
			push({ Title = State.webhookTitle, Tag = State.webhookTag, Duration = 1.8 }, true)
		end
	end

	-- ───── API công khai ─────
	local function handle(kind, data)
		set(kind, data)
		local mine = live[kind]
		local h = {}
		function h:Update(patch)
			if live[kind] ~= mine then return false end
			for k, v in pairs(patch or {}) do mine.data[k] = v end
			return true
		end
		function h:Stop()
			if live[kind] == mine then remove(kind) end
		end
		function h:Done(title, content)
			if live[kind] ~= mine then return end
			push({ Title = title or (kind == "track" and "Đã tới nơi" or "Xong nhiệm vụ"), Content = content or val(mine.data.Content) or val(mine.data.Title) })
			remove(kind)
		end
		return h
	end

	M.api = {
		Track = function(d)
			d = d or {}
			local target = d.Target
			local h
			if typeof(target) == "Vector3" then
				d.Distance = function()
					local c = LocalPlayer and LocalPlayer.Character
					local hrp = c and c:FindFirstChild("HumanoidRootPart")
					return hrp and (hrp.Position - target).Magnitude or 0
				end
			end
			h = handle("track", d)
			if typeof(target) == "Vector3" then
				local mine = live.track
				task.spawn(function()
					while live.track == mine and ScreenGui.Parent do
						local dist = val(d.Distance)
						if dist > 0 and dist <= (d.ArriveAt or 15) then
							h:Done()
							break
						end
						task.wait(0.2)
					end
				end)
			end
			return h
		end,
		DataQuest = function(d) return handle("quest", d or {}) end,
		Success = function(d) push(d) end,
		Fail = function(d)
			d = d or {}
			d.Success = false
			d.Title = d.Title or "Thất bại"
			push(d)
		end,
		Fruit = function(name) M.fruit(tostring(name or "Trái ác quỷ")) end,
		Bought = function(item) push({ Title = "Mua thành công", Content = tostring(item or ""), Icon = "bag" }) end,
		Notify = function(d) push(d, true) end,
		Expand = M.expand,
		Collapse = M.collapse,
		CollapseAll = M.collapseAll,
		Swap = function(kind) M.swap(kind) end,
		Christmas = function(d) return handle("xmas", d or {}) end,
		Boss = function(d)
			local function apply(name, hp, dist)
				State.bossName, State.bossHp = tostring(name), hp
				State.bossDist = dist > 60 and dist or 0
			end
			apply(d.Name, d.Hp, d.Distance)
			local h = handle("boss", {})
			function h:Set(name, hp, dist) apply(name, hp, dist) end
			return h
		end,
		Show = function(kind)
			if live[kind] then
				openCard(kind)
				present()
			end
		end,
		Pin = function(kind)
			if pinned == kind then return end
			pinned = kind
			present()
		end,
	}

	-- quest thật của game -> data quest tự động
	local questHandle, questDone
	function M.syncQuest()
		local ok, title, cur, tot = pcall(function()
			local q = LocalPlayer.PlayerGui.Main.Quest
			if not q.Visible then return nil end
			local t = q.Container.QuestTitle.Title.Text
			local c, m = string.match(t, "(%d+)%s*/%s*(%d+)")
			return t, tonumber(c), tonumber(m)
		end)
		if ok and title and cur and tot then
			if not questHandle or not questHandle:Update({ Content = title, Current = cur, Total = tot }) then
				questDone = false
				questHandle = handle("quest", { Content = title, Current = cur, Total = tot })
			end
			if cur >= tot and not questDone then
				questDone = true
				questHandle:Done("Xong nhiệm vụ", title)
			end
		elseif questHandle then
			questHandle:Stop()
			questHandle = nil
		end
	end

	pcall(function()
		if getgenv then getgenv().LonghihiIsland = M.api end
	end)
	pcall(function()
		_G.LonghihiIsland = M.api
	end)
	return M
end)()
switchState = Isle.route

-- [TẮT/BẬT UI CHECK] chỉ ẩn giao diện, script vẫn chạy
do
	local old = GuiParent:FindFirstChild("LonghihiReopenUI")
	if old then
		old:Destroy()
	end
	local ReopenGui = make("ScreenGui", { Name = "LonghihiReopenUI", IgnoreGuiInset = true, ResetOnSpawn = false, DisplayOrder = 1000, Enabled = false }, GuiParent)
	local ReopenBtn = make("TextButton", { AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 14), Size = UDim2.fromOffset(64, 28), BackgroundColor3 = Theme.Lacquer, BorderSizePixel = 0, Font = Enum.Font.GothamBold, Text = "Mở UI", TextColor3 = Theme.PaleGold, TextSize = 12 }, ReopenGui)
	addCorner(ReopenBtn, 14)
	addStroke(ReopenBtn, Theme.Gold, 1, 0.5)

	function Isle.setUIVisible(show)
		if not show then
			Isle.collapse()
		end
		ScreenGui.Enabled = show
		ReopenGui.Enabled = not show
	end

	trackConn(ReopenBtn.MouseButton1Click:Connect(function()
		Isle.setUIVisible(true)
	end))
	trackConn(UserInputService.InputBegan:Connect(function(input, gp)
		if not gp and input.KeyCode == Enum.KeyCode.RightControl and not State.loadingActive then
			Isle.setUIVisible(not ScreenGui.Enabled)
		end
	end))
	trackConn(ScreenGui.Destroying:Connect(function()
		ReopenGui:Destroy()
	end))
end


trackConn(IslandHitbox.MouseEnter:Connect(function()
	tween(IslandScale, 0.22, { Scale = 1.018 * Device.k }, Enum.EasingStyle.Quad)
end))

trackConn(IslandHitbox.MouseLeave:Connect(function()
	tween(IslandScale, 0.22, { Scale = Device.k }, Enum.EasingStyle.Quad)
end))

trackConn(IslandHitbox.MouseButton1Click:Connect(function()
	Isle.tap()
end))
Isle.bindHold(IslandHitbox)

pcall(function()
	local dataFolder = LocalPlayer and LocalPlayer:FindFirstChild("Data")
	if dataFolder then
		local lvlObj = dataFolder:FindFirstChild("Level")
		local beliObj = dataFolder:FindFirstChild("Beli")
		local fragObj = dataFolder:FindFirstChild("Fragments")
		local raceObj = dataFolder:FindFirstChild("Race")
		local fruitObj = dataFolder:FindFirstChild("DevilFruit")

		if lvlObj then
			trackConn(lvlObj.Changed:Connect(function(newLvl)
				if type(newLvl) == "number" and newLvl > 0 then
					local prev = KaitunData.level
					KaitunData.isRealGame = true
					KaitunData.level = newLvl
					KaitunData.sea, KaitunData.seaDisplay = detectSea(newLvl)
					if newLvl > prev and not State.loadingActive then
						switchState("LEVEL_UP", true)
						sendKaitunWebhook("LEVEL_UP", "Blox Fruits | Kaitun Level Up!", false)
					end
				end
			end))
		end
		if beliObj then
			trackConn(beliObj.Changed:Connect(function(newBeli)
				if type(newBeli) == "number" then
					KaitunData.beli = newBeli
				end
			end))
		end
		if fragObj then
			trackConn(fragObj.Changed:Connect(function(newFrag)
				if type(newFrag) == "number" then
					KaitunData.fragments = newFrag
				end
			end))
		end
		if raceObj then
			trackConn(raceObj.Changed:Connect(function(newRace)
				if type(newRace) == "string" and #newRace > 0 then
					KaitunData.race = newRace
					KaitunData.raceList = { newRace .. " x1" }
				end
			end))
		end
		if fruitObj then
			trackConn(fruitObj.Changed:Connect(function(newFruit)
				if type(newFruit) == "string" and #newFruit > 0 then
					KaitunData.fruit = newFruit
				end
			end))
		end
	end
end)

task.spawn(function()
	while ScreenGui and ScreenGui.Parent do
		task.wait(2)
		if ScreenGui and ScreenGui.Parent and KaitunData.isRealGame then
			scanCoreStats()
			scanInventoryRemote(false)
		end
	end
end)

local simFlightActive = false
local simCombatActive = false
local simBossActive = false
local simFruitActive = false
local simToken = 0

local function stopAllSims()
	simToken += 1
	simFlightActive = false
	simCombatActive = false
	simBossActive = false
	simFruitActive = false
end

local startCombatSimulation

local function startFlightSimulation(distance, mobName, destName, autoCombatAfter)
	stopAllSims()
	local mySim = simToken
	simFlightActive = true
	State.flightStartDist = distance
	State.flightDist = distance
	State.targetMob = mobName or "Cocoa Warrior"
	State.flightDest = destName or "Chocolate Land"
	State.islandName = State.flightDest
	KaitunData.currentTask = "Traveling to " .. State.flightDest
	switchState("FLYING", true)

	task.spawn(function()
		local last = os.clock()
		while simFlightActive and simToken == mySim do
			local now = os.clock()
			local dt = now - last
			last = now
			State.flightDist = math.max(0, State.flightDist - State.flightSpeed * dt)
			if State.flightDist <= 0 then
				simFlightActive = false
				Isle.api.Success({ Title = "Đã tới nơi", Content = State.flightDest })
				if autoCombatAfter then
					task.wait(0.22)
					if simToken == mySim then
						startCombatSimulation()
					end
				else
					task.wait(0.35)
					if simToken == mySim then
						switchState("IDLE", true)
					end
				end
				break
			end
			RunService.Heartbeat:Wait()
		end
	end)
end

startCombatSimulation = function(onFinish)
	stopAllSims()
	local mySim = simToken
	simCombatActive = true
	State.combatKills = 1
	State.combatMax = 8
	KaitunData.currentTask = "Farming / Mastery Farming"
	switchState("COMBAT", true)

	task.spawn(function()
		while simCombatActive and simToken == mySim do
			task.wait(0.55)
			if not simCombatActive or simToken ~= mySim then
				break
			end
			State.combatKills += 1
			KaitunData.mastery += 1
			KaitunData.beli += 1650
			State.xpProgress = (State.xpProgress + 0.08) % 1
			if State.combatKills >= State.combatMax then
				simCombatActive = false
				if onFinish then
					onFinish(mySim)
				else
					State.questBeli = 15250
					State.questExp = 48500000
					State.questFrag = 150
					KaitunData.beli += State.questBeli
					KaitunData.fragments += State.questFrag
					switchState("QUEST_DONE", true)
					task.delay(1.8, function()
						if simToken == mySim and State.mode == "QUEST_DONE" then
							switchState("IDLE", true)
						end
					end)
				end
				break
			end
		end
	end)
end

local function triggerLevelUp(autoIdleAfter)
	stopAllSims()
	local mySim = simToken
	KaitunData.level += 1
	State.xpProgress = 0.08
	switchState("LEVEL_UP", true)
	sendKaitunWebhook("LEVEL_UP", "Blox Fruits | Kaitun Level Up!", false)
	if autoIdleAfter ~= false then
		task.delay(2.5, function()
			if simToken == mySim and State.mode == "LEVEL_UP" then
				switchState("IDLE", true)
			end
		end)
	end
end

local function startBossSimulation()
	stopAllSims()
	local mySim = simToken
	simBossActive = true
	State.bossName = "rip_indra True Form"
	State.bossHp = 0.96
	State.bossDist = 840
	KaitunData.currentTask = "Boss Hunt / " .. State.bossName
	switchState("BOSS", true)

	task.spawn(function()
		local last = os.clock()
		while simBossActive and simToken == mySim do
			local now = os.clock()
			local dt = now - last
			last = now
			if State.bossDist > 0 then
				State.bossDist = math.max(0, State.bossDist - State.flightSpeed * dt)
			else
				State.bossHp = math.max(0, State.bossHp - dt * 0.24)
				if State.bossHp <= 0 then
					simBossActive = false
					KaitunData.beli += 50000
					KaitunData.fragments += 500
					State.questBeli = 50000
					State.questExp = 82000000
					State.questFrag = 500
					switchState("QUEST_DONE", true)
					sendKaitunWebhook("BOSS", "Blox Fruits | Boss Defeated!", false)
					task.delay(2.0, function()
						if simToken == mySim and State.mode == "QUEST_DONE" then
							switchState("IDLE", true)
						end
					end)
					break
				end
			end
			RunService.Heartbeat:Wait()
		end
	end)
end

local function startFruitSimulation()
	stopAllSims()
	local mySim = simToken
	simFruitActive = true
	State.fruitName = "Kitsune Fruit"
	State.fruitLocation = "Haunted Castle"
	State.fruitStartDist = 520
	State.fruitDist = 520
	KaitunData.currentTask = "Fruit Sniper / " .. State.fruitName
	switchState("FRUIT", true)

	task.spawn(function()
		local last = os.clock()
		while simFruitActive and simToken == mySim do
			local now = os.clock()
			local dt = now - last
			last = now
			State.fruitDist = math.max(0, State.fruitDist - (State.flightSpeed * 1.1) * dt)
			if State.fruitDist <= 0 then
				simFruitActive = false
				Isle.api.Fruit(State.fruitName)
				sendKaitunWebhook("FRUIT", "Blox Fruits | Rare Fruit Collected!", false)
				task.wait(1.0)
				if simToken == mySim then
					switchState("IDLE", true)
				end
				break
			end
			RunService.Heartbeat:Wait()
		end
	end)
end

local function triggerQuestComplete()
	stopAllSims()
	local mySim = simToken
	State.questBeli = 15250
	State.questExp = 48500000
	State.questFrag = 150
	KaitunData.beli += State.questBeli
	KaitunData.fragments += State.questFrag
	switchState("QUEST_DONE", true)
	task.delay(2.0, function()
		if simToken == mySim and State.mode == "QUEST_DONE" then
			switchState("IDLE", true)
		end
	end)
end

local autoLoopToken = 0
local setAutoLoopButtonState

local function stopAutoLoop()
	autoLoopToken += 1
	State.autoLoop = false
	if setAutoLoopButtonState then
		setAutoLoopButtonState(false)
	end
end

local function startAutoLoop()
	stopAutoLoop()
	State.autoLoop = true
	if setAutoLoopButtonState then
		setAutoLoopButtonState(true)
	end
	local myLoop = autoLoopToken
	local routes = {
		{ mob = "Cocoa Warrior", dest = "Chocolate Land", dist = 560 },
		{ mob = "Reborn Skeleton", dest = "Haunted Castle", dist = 780 },
		{ mob = "Cake Guard", dest = "Cake Land", dist = 640 },
		{ mob = "Forest Pirate", dest = "Floating Turtle", dist = 920 },
	}
	local idx = 1

	task.spawn(function()
		while State.autoLoop and autoLoopToken == myLoop do
			local route = routes[idx]
			idx = (idx % #routes) + 1

			stopAllSims()
			simFlightActive = true
			State.flightStartDist = route.dist
			State.flightDist = route.dist
			State.targetMob = route.mob
			State.flightDest = route.dest
			State.islandName = route.dest
			KaitunData.currentTask = "Traveling to " .. route.dest
			switchState("FLYING", true)

			local last = os.clock()
			while State.autoLoop and autoLoopToken == myLoop and State.flightDist > 0 do
				local now = os.clock()
				local dt = now - last
				last = now
				State.flightDist = math.max(0, State.flightDist - State.flightSpeed * dt)
				RunService.Heartbeat:Wait()
			end
			if not State.autoLoop or autoLoopToken ~= myLoop then
				break
			end
			simFlightActive = false
			Isle.api.Success({ Title = "Đã tới nơi", Content = State.flightDest, Duration = 1.6 })

			State.combatKills = 1
			State.combatMax = 8
			simCombatActive = true
			KaitunData.currentTask = "Farming / Mastery Farming"
			switchState("COMBAT", true)
			while State.autoLoop and autoLoopToken == myLoop and State.combatKills < State.combatMax do
				task.wait(0.45)
				if not State.autoLoop or autoLoopToken ~= myLoop then
					break
				end
				State.combatKills += 1
				KaitunData.mastery += 1
				KaitunData.beli += 1650
			end
			if not State.autoLoop or autoLoopToken ~= myLoop then
				break
			end
			simCombatActive = false

			State.questBeli = 15250
			State.questExp = 48500000
			State.questFrag = 150
			KaitunData.beli += State.questBeli
			KaitunData.fragments += State.questFrag
			switchState("QUEST_DONE", true)
			task.wait(1.2)
			if not State.autoLoop or autoLoopToken ~= myLoop then
				break
			end

			KaitunData.level += 1
			switchState("LEVEL_UP", true)
			sendKaitunWebhook("LEVEL_UP", "Blox Fruits | Kaitun Level Up!", false)
			task.wait(2.0)
		end
	end)
end

task.spawn(function()
	while ScreenGui and ScreenGui.Parent do
		local waitMin = WebhookConfig.intervalMin or 0
		if WebhookConfig.enabled and waitMin > 0 then
			task.wait(waitMin * 60)
			if ScreenGui and ScreenGui.Parent and WebhookConfig.enabled and (WebhookConfig.intervalMin or 0) > 0 then
				sendKaitunWebhook("AUTO", "Blox Fruits | Kaitun Status", false)
			end
		else
			task.wait(5)
		end
	end
end)

local TestPanelRoot
local LoadingSys = (function()
	local DURATION = 3 -- giây
	local GOLD, PALE, RED, DEEPRED = Color3.fromRGB(255, 201, 74), Color3.fromRGB(255, 236, 170), Color3.fromRGB(214, 34, 44), Color3.fromRGB(140, 14, 28)
	local PINK, PINKD = Color3.fromRGB(255, 190, 205), Color3.fromRGB(240, 92, 130)
	local WHITE = Color3.new(1, 1, 1)
	local FIRE = { GOLD, Color3.fromRGB(255, 80, 72), Color3.fromRGB(255, 130, 200), Color3.fromRGB(110, 240, 170), Color3.fromRGB(110, 200, 255), PALE }
	local scene -- cảnh hiện tại, dựng mới mỗi lần phát, xoá sau khi xong
	local token, sound = 0, nil

	local function rnd(a, b)
		return a + (b - a) * math.random()
	end
	local function smooth(t)
		t = clamp(t, 0, 1)
		return t * t * (3 - 2 * t)
	end
	local function back(t)
		t = clamp(t, 0, 1) - 1
		return 1 + t * t * (2.7 * t + 1.7)
	end
	local function box(parent, w, h, color, z, round, alpha)
		local f = make("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(w, h), BackgroundColor3 = color, BackgroundTransparency = alpha or 0, BorderSizePixel = 0, ZIndex = z }, parent)
		if round then addCorner(f, round) end
		return f
	end
	local function label(parent, props)
		local p = { BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Font = Enum.Font.GothamBlack, TextColor3 = WHITE, TextSize = 14, BorderSizePixel = 0, ZIndex = 30 }
		for k, v in pairs(props) do p[k] = v end
		return make("TextLabel", p, parent)
	end
	local function glow(parent, size, color, z, strength)
		local list = {}
		for i = 3, 1, -1 do
			local g = box(parent, size * (0.4 + i * 0.2), size * (0.4 + i * 0.2), color, z, 999, 1 - (strength or 0.1) * (4 - i) * 0.55)
			table.insert(list, g)
		end
		return list
	end

	-- ── nền trời đêm ──
	local function buildSky(s)
		local layer = s.layer
		local stars = {}
		for i = 1, 70 do
			local size = i % 9 == 0 and 3 or (i % 3 == 0 and 2 or 1)
			local d = box(layer, size, size, i % 7 == 0 and PALE or WHITE, 2, 99, 0.4)
			d.Position = UDim2.fromScale(math.random(), math.random() * 0.72)
			stars[i] = { f = d, ph = rnd(0, 6.28), sp = rnd(1.5, 4.5) }
		end
		s.stars = stars

		local moon = box(layer, 1, 1, PALE, 3, nil, 1)
		moon.Position = UDim2.new(0.8, 0, 0.2, 0)
		glow(moon, 96 * s.k, PALE, 3, 0.09)
		local disc = box(moon, 46 * s.k, 46 * s.k, WHITE, 4, 999)
		disc.Position = UDim2.fromScale(0.5, 0.5)
		addGradient(disc, { Color3.fromRGB(255, 250, 220), Color3.fromRGB(244, 205, 120) }, 60)
		for _, c in ipairs({ { -8, -6, 9 }, { 9, 5, 7 }, { -3, 11, 5 } }) do
			local crater = box(disc, c[3] * s.k, c[3] * s.k, Color3.fromRGB(226, 188, 110), 5, 999, 0.55)
			crater.Position = UDim2.new(0.5, c[1] * s.k, 0.5, c[2] * s.k)
		end

		-- đồi và mái nhà xa
		for i, h in ipairs({ { 0.08, 0.42, 0.10 }, { 0.36, 0.5, 0.13 }, { 0.66, 0.46, 0.09 }, { 0.93, 0.4, 0.12 } }) do
			local hill = box(layer, 0, 0, Color3.fromRGB(34, 8, 26), 4, 999)
			hill.Size = UDim2.new(h[2], 0, 0, s.h * h[3] * 2)
			hill.Position = UDim2.new(h[1], 0, 1, i % 2 * 8)
		end
		for i = 0, 14 do
			local x = i / 14
			local hh = 10 + (i * 37 % 19)
			local wall = box(layer, 26 * s.k, hh * s.k, Color3.fromRGB(20, 5, 18), 5)
			wall.AnchorPoint = Vector2.new(0.5, 1)
			wall.Position = UDim2.new(x, 0, 1, 0)
			local roof = box(layer, 36 * s.k, 4 * s.k, Color3.fromRGB(58, 14, 30), 6, 99)
			roof.Position = UDim2.new(x, 0, 1, -hh * s.k)
			local win = box(layer, 4 * s.k, 5 * s.k, GOLD, 6, 1, 0.15)
			win.Position = UDim2.new(x, (i % 3 - 1) * 6 * s.k, 1, -hh * s.k * 0.5)
		end
	end

	-- ── đèn trời ──
	local function buildLanterns(s)
		local list = {}
		for i = 1, 15 do
			local depth = (i % 3 == 0) and 1 or (i % 3 == 1 and 0.68 or 0.46)
			local h = 34 * s.k * depth
			local root = box(s.layer, 1, 1, WHITE, depth == 1 and 9 or 7, nil, 1)
			glow(root, h * 2.1, Color3.fromRGB(255, 150, 50), 1, 0.08 * depth + 0.03)
			local body = box(root, h * 0.74, h, WHITE, 2, h * 0.28, (1 - depth) * 0.3)
			body.Position = UDim2.fromScale(0.5, 0.5)
			addGradient(body, { Color3.fromRGB(226, 62, 30), Color3.fromRGB(255, 150, 40), Color3.fromRGB(255, 232, 140) }, 90)
			local lip = box(root, h * 0.5, math.max(2, h * 0.1), DEEPRED, 3, 99)
			lip.Position = UDim2.new(0.5, 0, 0.5, h * 0.52)
			local flame = box(root, h * 0.18, h * 0.24, PALE, 4, 99)
			flame.Position = UDim2.new(0.5, 0, 0.5, h * 0.4)
			list[i] = { root = root, body = body, flame = flame, h = h, x = ((i * 0.618) % 1), y = 1.05 - ((i * 0.37) % 1) * 0.95, v = rnd(0.045, 0.075) * depth, ph = rnd(0, 6.28) }
		end
		s.lanterns = list
	end

	-- ── cành đào (trái) và cành mai (phải) ──
	local function buildFlower(parent, size, mai)
		local root = box(parent, size, size, WHITE, 20, nil, 1)
		local scale = make("UIScale", { Scale = 0 }, root)
		for i = 0, 4 do
			local a = math.rad(i * 72 - 90)
			local p = box(root, size * 0.5, size * 0.5, WHITE, 21, 999)
			p.Position = UDim2.fromScale(0.5 + math.cos(a) * 0.27, 0.5 + math.sin(a) * 0.27)
			addGradient(p, mai and { Color3.fromRGB(255, 244, 150), Color3.fromRGB(245, 180, 20) } or { PINK, PINKD }, (i * 72 + 90) % 360)
		end
		local core = box(root, size * 0.3, size * 0.3, mai and Color3.fromRGB(214, 90, 20) or PALE, 22, 999)
		core.Position = UDim2.fromScale(0.5, 0.5)
		for i = 0, 4 do
			local a = math.rad(i * 72 - 54)
			local dot = box(root, math.max(2, size * 0.09), math.max(2, size * 0.09), mai and PALE or Color3.fromRGB(200, 40, 80), 23, 999)
			dot.Position = UDim2.fromScale(0.5 + math.cos(a) * 0.22, 0.5 + math.sin(a) * 0.22)
		end
		return root, scale
	end

	local function buildBranch(s, mai)
		local holder = make("Frame", { AnchorPoint = Vector2.new(mai and 1 or 0, 1), Position = UDim2.new(mai and 1 or 0, 0, 1, 0), Size = UDim2.fromOffset(300, 280), BackgroundTransparency = 1, ZIndex = 12 }, s.layer)
		make("UIScale", { Scale = s.k }, holder)
		local function fx(x)
			return mai and 300 - x or x
		end
		-- { x1, y1, x2, y2, dày, bắt đầu, kết thúc }
		local segs = {
			{ -10, 290, 46, 214, 17, 0, 0.18 }, { 46, 214, 80, 160, 13, 0.14, 0.3 }, { 80, 160, 92, 104, 9, 0.26, 0.44 }, { 92, 104, 118, 62, 6, 0.4, 0.56 },
			{ 46, 214, 120, 190, 8, 0.18, 0.36 }, { 120, 190, 188, 196, 5, 0.34, 0.54 }, { 80, 160, 140, 126, 7, 0.3, 0.48 }, { 140, 126, 206, 130, 4, 0.46, 0.66 },
			{ 92, 104, 52, 68, 5, 0.42, 0.6 }, { 140, 126, 160, 84, 4, 0.5, 0.68 },
		}
		local branch = { segs = {}, flowers = {} }
		for i, g in ipairs(segs) do
			local f = box(holder, 0, g[5], Color3.fromRGB(70, 34, 30), 13, 99)
			addGradient(f, { Color3.fromRGB(150, 90, 70), Color3.fromRGB(70, 34, 30) }, 90)
			branch.segs[i] = { f = f, x1 = fx(g[1]), y1 = g[2], x2 = fx(g[3]), y2 = g[4], w = g[5], a = g[6], b = g[7] }
		end
		local spots = {
			{ 118, 60, 30 }, { 100, 88, 22 }, { 52, 66, 27 }, { 68, 86, 19 }, { 160, 82, 26 }, { 146, 104, 20 }, { 206, 130, 28 }, { 176, 122, 21 },
			{ 140, 122, 25 }, { 112, 142, 22 }, { 188, 196, 29 }, { 154, 186, 22 }, { 122, 192, 26 }, { 90, 196, 18 }, { 92, 114, 24 }, { 74, 150, 20 },
			{ 204, 186, 17 }, { 40, 56, 17 }, { 130, 46, 19 }, { 222, 138, 16 },
		}
		for i, p in ipairs(spots) do
			local root, scale = buildFlower(holder, p[3], mai)
			root.Position = UDim2.fromOffset(fx(p[1]), p[2])
			branch.flowers[i] = { root = root, scale = scale, at = 0.28 + (i % 10) * 0.055 + rnd(0, 0.05), spin = rnd(-70, 70) }
		end
		return branch
	end

	-- ── lì xì và xu vàng ──
	local function buildCoin(parent, size)
		local c = box(parent, size, size, WHITE, 24, 999)
		addGradient(c, { PALE, Color3.fromRGB(214, 140, 24) }, 45)
		addStroke(c, Color3.fromRGB(150, 90, 10), 1, 0.1)
		local hole = box(c, size * 0.32, size * 0.32, Color3.fromRGB(120, 66, 8), 25, 1)
		hole.Position = UDim2.fromScale(0.5, 0.5)
		return c
	end
	local function buildEnvelope(parent, size)
		local e = box(parent, size * 0.72, size, WHITE, 24, 3)
		addGradient(e, { Color3.fromRGB(240, 48, 52), DEEPRED }, 100)
		addStroke(e, GOLD, 1, 0.2)
		local flap = box(e, size * 0.72, size * 0.2, Color3.fromRGB(255, 88, 74), 25, 3)
		flap.AnchorPoint = Vector2.new(0.5, 0)
		flap.Position = UDim2.fromScale(0.5, 0)
		local seal = box(e, size * 0.3, size * 0.3, GOLD, 26, 999)
		seal.Position = UDim2.fromScale(0.5, 0.36)
		label(e, { Position = UDim2.fromScale(0.5, 0.7), Size = UDim2.fromOffset(size * 0.7, size * 0.3), Text = "LỘC", TextSize = math.max(7, size * 0.2), TextColor3 = PALE, ZIndex = 26 })
		return e
	end
	local function buildTreasure(s)
		local list = {}
		for i = 1, 22 do
			local env = i % 3 == 0
			local size = (env and rnd(24, 34) or rnd(13, 21)) * s.k
			local f = (env and buildEnvelope or buildCoin)(s.layer, size)
			list[i] = { f = f, env = env, size = size, x = math.random(), y = rnd(-1.1, -0.05), v = rnd(0.22, 0.42), ph = rnd(0, 6.28), rot = rnd(-70, 70) }
		end
		s.rain = list
	end
	local function burstTreasure(s, x, y)
		for i = 1, 40 do
			local env = i % 4 == 0
			local size = (env and 24 or 15) * s.k
			local f = (env and buildEnvelope or buildCoin)(s.layer, size)
			local a, v = rnd(-math.pi, 0), rnd(160, 520) * s.k
			table.insert(s.burst, { f = f, x = x, y = y, vx = math.cos(a) * v, vy = math.sin(a) * v, rot = rnd(-400, 400), life = 0, size = size, env = env })
		end
	end

	-- ── pháo hoa (hạt dùng lại) ──
	local function particle(s)
		local p = table.remove(s.free)
		if not p then
			if #s.parts >= 420 then return nil end
			local f = box(s.layer, 4, 3, WHITE, 8, 99)
			p = { f = f }
		end
		table.insert(s.parts, p)
		p.f.Visible = true
		return p
	end
	local function spark(s, x, y, vx, vy, life, size, color, drag, grav)
		local p = particle(s)
		if not p then return end
		p.x, p.y, p.vx, p.vy, p.t, p.life, p.size, p.drag, p.grav = x, y, vx, vy, 0, life, size, drag, grav
		p.f.BackgroundColor3 = color
	end
	local function explode(s, x, y, color)
		local second = FIRE[math.random(1, #FIRE)]
		for i = 1, 34 do
			local a = i / 34 * math.pi * 2
			local v = rnd(150, 182) * s.k
			spark(s, x, y, math.cos(a) * v, math.sin(a) * v, rnd(0.9, 1.25), 3 * s.k, color, 1.9, 90)
		end
		for i = 1, 18 do
			local a = i / 18 * math.pi * 2 + 0.17
			local v = rnd(70, 96) * s.k
			spark(s, x, y, math.cos(a) * v, math.sin(a) * v, rnd(0.7, 1), 2.4 * s.k, second, 1.8, 70)
		end
		for _ = 1, 16 do
			local a, v = rnd(0, 6.28), rnd(20, 210) * s.k
			spark(s, x, y, math.cos(a) * v, math.sin(a) * v, rnd(0.5, 1.5), 1.8 * s.k, PALE, 2.2, 120)
		end
		local flash = box(s.layer, 10, 10, color, 7, 999, 0.35)
		flash.Position = UDim2.fromOffset(x, y)
		tween(flash, 0.45, { Size = UDim2.fromOffset(190 * s.k, 190 * s.k), BackgroundTransparency = 1 }, Enum.EasingStyle.Quart)
		task.delay(0.5, function() flash:Destroy() end)
	end
	local function rocket(s, fx, fy)
		table.insert(s.rockets, { x = fx * s.w + rnd(-20, 20), y = s.h, goal = fy * s.h, start = s.h, t = 0, color = FIRE[math.random(1, #FIRE)] })
	end

	-- ── tâm màn hình ──
	local function buildCenter(s)
		local c = box(s.layer, 320, 250, WHITE, 30, nil, 1)
		c.Position = UDim2.fromScale(0.5, 0.45)
		s.centerScale = make("UIScale", { Scale = s.k }, c)
		s.center = c

		local halo = glow(c, 150, GOLD, 30, 0.07)
		for _, g in ipairs(halo) do g.Position = UDim2.new(0.5, 0, 0, 70) end
		s.halo = halo
		local disc = box(c, 108, 108, WHITE, 31, 999)
		disc.Position = UDim2.new(0.5, 0, 0, 70)
		addGradient(disc, { Color3.fromRGB(228, 44, 50), DEEPRED, Color3.fromRGB(88, 8, 22) }, 70)
		local ring = addStroke(disc, WHITE, 3, 0)
		s.ringGrad = addGradient(ring, { GOLD, PALE, Color3.fromRGB(190, 120, 20), PALE, GOLD }, 0)
		s.discScale = make("UIScale", { Scale = 0 }, disc)
		local rays = {}
		for i = 1, 16 do
			local ray = box(c, 3, i % 2 == 0 and 14 or 9, GOLD, 30, 99, 0.25)
			rays[i] = ray
		end
		s.rays = rays
		local flower, fscale = buildFlower(c, 74, true)
		flower.ZIndex = 33
		flower.Position = UDim2.new(0.5, 0, 0, 70)
		s.hero, s.heroScale = flower, fscale

		local letters = {}
		local word = "longhihi hub"
		-- bề rộng từng chữ (GothamBlack 27): "l", "i" và khoảng trắng hẹp hơn chữ tròn
		local advance = { l = 10, i = 10, [" "] = 10 }
		local total = 0
		for i = 1, #word do total += advance[string.sub(word, i, i)] or 18 end
		local x = -total / 2
		for i = 1, #word do
			local ch = string.sub(word, i, i)
			local w = advance[ch] or 18
			local at = x + w / 2
			x += w
			local l = label(c, { Position = UDim2.new(0.5, at, 0, 158), Size = UDim2.fromOffset(20, 34), Text = ch, TextSize = 27, TextColor3 = WHITE, TextTransparency = 1 })
			addGradient(l, { PALE, GOLD }, 90)
			addStroke(l, Color3.fromRGB(90, 10, 20), 1.4, 1)
			letters[i] = { l = l, x = at }
		end
		s.letters = letters
		s.sub = label(c, { Position = UDim2.new(0.5, 0, 0, 188), Size = UDim2.fromOffset(320, 18), Text = "CHÚC MỪNG NĂM MỚI  •  XUÂN ĐINH MÙI 2027", TextSize = 11, Font = Enum.Font.GothamBold, TextColor3 = PALE, TextTransparency = 1 })
		s.sub.TextStrokeColor3, s.sub.TextStrokeTransparency = Color3.fromRGB(50, 4, 16), 1
		s.wish = label(c, { Position = UDim2.new(0.5, 0, 0, 206), Size = UDim2.fromOffset(320, 14), Text = "An Khang  •  Thịnh Vượng  •  Vạn Sự Như Ý", TextSize = 9, Font = Enum.Font.GothamMedium, TextColor3 = PINK, TextTransparency = 1 })

		s.wish.TextStrokeColor3, s.wish.TextStrokeTransparency = Color3.fromRGB(50, 4, 16), 1

		local rail = box(c, 232, 7, Color3.fromRGB(60, 10, 26), 32, 99, 0.2)
		rail.Position = UDim2.new(0.5, 0, 0, 228)
		addStroke(rail, GOLD, 1, 0.55)
		s.fill = make("Frame", { Size = UDim2.fromScale(0, 1), BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = 33 }, rail)
		addCorner(s.fill, 99)
		addGradient(s.fill, { RED, GOLD, PALE }, 0)
		s.knob = buildCoin(rail, 17)
		s.knob.ZIndex = 34
		s.knob.Position = UDim2.fromScale(0, 0.5)
		s.pct = label(c, { Position = UDim2.new(0.5, 0, 0, 244), Size = UDim2.fromOffset(200, 14), Text = "0%", TextSize = 10, Font = Enum.Font.GothamBold, TextColor3 = GOLD })
	end

	local function destroyScene()
		if scene then
			if scene.ghost then scene.ghost:Destroy() end
			scene.layer:Destroy()
			scene = nil
		end
	end

	local function buildScene()
		destroyScene()
		local layer = make("TextButton", { Name = "LoadingLayer", Size = UDim2.fromScale(1, 1), BackgroundColor3 = WHITE, BorderSizePixel = 0, Text = "", AutoButtonColor = false, Active = true, ClipsDescendants = true, ZIndex = 100 }, ScreenGui)
		local bg = addGradient(layer, { Color3.fromRGB(5, 7, 26), Color3.fromRGB(34, 12, 56), Color3.fromRGB(96, 16, 52), Color3.fromRGB(150, 32, 36) }, 90)
		local size = ScreenGui.AbsoluteSize
		local w, h = math.max(320, size.X), math.max(240, size.Y)
		local s = { layer = layer, bg = bg, w = w, h = h, k = clamp(h / 420, 0.62, 1.5), p = 0, t = 0, parts = {}, free = {}, rockets = {}, burst = {}, out = 0, nextRocket = 0.05, shot = 0 }
		scene = s
		-- dựng dần mỗi khung một phần cho đỡ khựng; bị huỷ giữa chừng thì dừng
		for _, step in ipairs({
			buildSky,
			buildLanterns,
			function() s.left = buildBranch(s, false) end,
			function() s.right = buildBranch(s, true) end,
			buildTreasure,
			buildCenter,
		}) do
			step(s)
			RunService.RenderStepped:Wait()
			if scene ~= s then return nil end
		end
		s.ready = true
		s.hint = label(layer, { Position = UDim2.new(0.5, 0, 1, -16), Size = UDim2.fromOffset(240, 14), Text = "Chạm để bỏ qua", TextSize = 10, Font = Enum.Font.GothamMedium, TextColor3 = PALE, TextTransparency = 0.35, ZIndex = 40 })
		layer.MouseButton1Click:Connect(function()
			State.loadingSkip = true
		end)
		return s
	end

	local FIREPLAN = { { 0.2, 0.26 }, { 0.82, 0.34 }, { 0.62, 0.14 }, { 0.36, 0.18 }, { 0.9, 0.18 }, { 0.1, 0.4 }, { 0.7, 0.3 }, { 0.28, 0.32 } }

	local function stepScene(s, dt)
		s.t += dt
		local t, p = s.t, s.p
		for _, st in ipairs(s.stars) do
			st.f.BackgroundTransparency = 0.15 + 0.7 * math.abs(math.sin(t * st.sp + st.ph))
		end
		for _, l in ipairs(s.lanterns) do
			l.y -= l.v * dt
			if l.y < -0.12 then l.y = 1.12 end
			local sway = math.sin(t * 1.3 + l.ph)
			l.root.Position = UDim2.new(l.x, sway * 9 * s.k, l.y, 0)
			l.body.Rotation = sway * 5
			l.flame.Size = UDim2.fromOffset(l.h * 0.18, l.h * (0.22 + 0.08 * math.sin(t * 19 + l.ph)))
		end

		for _, br in ipairs({ s.left, s.right }) do
			for _, g in ipairs(br.segs) do
				local k = smooth((p - g.a) / (g.b - g.a))
				local dx, dy = (g.x2 - g.x1) * k, (g.y2 - g.y1) * k
				g.f.Visible = k > 0.01
				g.f.Position = UDim2.fromOffset(g.x1 + dx / 2, g.y1 + dy / 2)
				g.f.Size = UDim2.fromOffset(math.sqrt(dx * dx + dy * dy) + g.w * 0.7, g.w)
				g.f.Rotation = math.deg(math.atan2(g.y2 - g.y1, g.x2 - g.x1))
			end
			for i, fl in ipairs(br.flowers) do
				local k = clamp((p - fl.at) / 0.2, 0, 1)
				fl.scale.Scale = k > 0 and back(k) or 0
				fl.root.Rotation = fl.spin * (1 - smooth(k)) + math.sin(t * 1.6 + i) * 6
			end
		end

		for _, c in ipairs(s.rain) do
			c.y += c.v * dt
			if c.y > 1.1 then c.y, c.x = -0.1, math.random() end
			c.f.Position = UDim2.new(c.x, math.sin(t * 2 + c.ph) * 12, c.y, 0)
			if c.env then
				c.f.Rotation = c.rot * 0.3 + math.sin(t * 2.4 + c.ph) * 22
			else
				c.f.Size = UDim2.fromOffset(math.max(2, c.size * math.abs(math.cos(t * 4 + c.ph))), c.size) -- xu lật
				c.f.Rotation = c.rot * 0.25
			end
		end

		if s.out == 0 and t >= s.nextRocket then
			s.nextRocket = t + 0.3
			s.shot = s.shot % #FIREPLAN + 1
			rocket(s, FIREPLAN[s.shot][1], FIREPLAN[s.shot][2])
		end
		for i = #s.rockets, 1, -1 do
			local r = s.rockets[i]
			r.t += dt / 0.45
			local k = 1 - (1 - math.min(1, r.t)) ^ 2
			r.y = r.start + (r.goal - r.start) * k
			spark(s, r.x + rnd(-1.5, 1.5), r.y, rnd(-12, 12), rnd(20, 70), 0.3, 2.6 * s.k, PALE, 1, 40)
			if r.t >= 1 then
				table.remove(s.rockets, i)
				explode(s, r.x, r.y, r.color)
			end
		end
		for i = #s.parts, 1, -1 do
			local q = s.parts[i]
			q.t += dt
			if q.t >= q.life then
				q.f.Visible = false
				table.remove(s.parts, i)
				table.insert(s.free, q)
			else
				local d = math.exp(-q.drag * dt)
				q.vx, q.vy = q.vx * d, q.vy * d + q.grav * dt
				q.x, q.y = q.x + q.vx * dt, q.y + q.vy * dt
				local u = q.t / q.life
				local len = math.max(q.size, math.sqrt(q.vx * q.vx + q.vy * q.vy) * 0.055)
				q.f.Position = UDim2.fromOffset(q.x, q.y)
				q.f.Size = UDim2.fromOffset(len, math.max(1, q.size * (1 - u * 0.5)))
				q.f.Rotation = math.deg(math.atan2(q.vy, q.vx))
				local twinkle = u > 0.65 and 0.35 * math.abs(math.sin(q.t * 30 + i)) or 0
				q.f.BackgroundTransparency = clamp(u * u + twinkle, 0, 1)
			end
		end
		for i = #s.burst, 1, -1 do
			local b = s.burst[i]
			b.life += dt
			b.vy += 620 * s.k * dt
			b.x, b.y = b.x + b.vx * dt, b.y + b.vy * dt
			b.f.Position = UDim2.fromOffset(b.x, b.y)
			b.f.Rotation += b.rot * dt
			if b.life > 1.1 then
				b.f:Destroy()
				table.remove(s.burst, i)
			end
		end

		-- huy hiệu, chữ, thanh tải
		s.discScale.Scale = back(t / 0.55)
		s.heroScale.Scale = t > 0.25 and back((t - 0.25) / 0.7) or 0
		s.hero.Rotation = 40 * (1 - smooth((t - 0.25) / 1.2)) + math.sin(t * 1.4) * 5
		s.ringGrad.Rotation = (t * 130) % 360
		for i, ray in ipairs(s.rays) do
			local a = math.rad(i * 22.5 + t * 26)
			local r = 67 * back((t - 0.15 - i * 0.012) / 0.5) + math.sin(t * 5 + i) * 1.5
			ray.Position = UDim2.new(0.5, math.cos(a) * r, 0, 70 + math.sin(a) * r)
			ray.Rotation = math.deg(a) + 90
		end
		for i, item in ipairs(s.letters) do
			local k = clamp((t - 0.35 - i * 0.045) / 0.4, 0, 1)
			local wave = math.sin(t * 4 - i * 0.55) * 1.6 * k
			item.l.Position = UDim2.new(0.5, item.x, 0, 158 + 26 * (1 - back(k)) + wave)
			item.l.TextTransparency = 1 - smooth(k * 1.6)
			local st = item.l:FindFirstChildOfClass("UIStroke")
			if st then st.Transparency = 1 - smooth(k) * 0.7 end
		end
		s.sub.TextTransparency = 1 - smooth((t - 0.95) / 0.45)
		s.sub.TextStrokeTransparency = 1 - smooth((t - 0.95) / 0.45) * 0.75 -- viền tối để đọc được trên đèn trời
		s.wish.TextTransparency = 1 - smooth((t - 1.35) / 0.45)
		s.wish.TextStrokeTransparency = 1 - smooth((t - 1.35) / 0.45) * 0.75 -- viền tối để đọc được trên đèn trời
		s.fill.Size = UDim2.fromScale(p, 1)
		s.knob.Position = UDim2.fromScale(p, 0.5)
		s.knob.Rotation = p * 1080
		s.pct.Text = p >= 1 and "Chúc mừng năm mới!" or string.format("%d%%", math.floor(p * 100))
	end

	-- mờ dần cả cảnh: nhớ độ trong suốt gốc của từng thứ
	local function collectFade(root)
		local list = {}
		local function add(o, prop)
			local base = o[prop] or 0
			if base < 1 then table.insert(list, { o, prop, base }) end
		end
		add(root, "BackgroundTransparency")
		for _, o in ipairs(root:GetDescendants()) do
			if o:IsA("UIStroke") then
				add(o, "Transparency")
			elseif o:IsA("GuiObject") then
				add(o, "BackgroundTransparency")
				if o:IsA("TextLabel") then add(o, "TextTransparency") add(o, "TextStrokeTransparency") end
			end
		end
		return list
	end

	local function stopSound()
		if sound then
			pcall(function()
				sound:Stop()
				sound:Destroy()
			end)
			sound = nil
		end
	end

	local function finish()
		destroyScene()
		stopSound()
		State.loadingActive = false
		IslandRoot.Visible = true
		switchState("IDLE", true)
		LiquidGlassSys.applySaved()
		triggerShimmerSweep()
		if TestPanelRoot then
			local pScale = TestPanelRoot:FindFirstChild("PanelScale")
			if pScale then
				pScale.Scale = 0.92 * Device.pk
				tween(pScale, 0.36, { Scale = Device.pk }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
			end
			TestPanelRoot.Visible = false
			LiquidGlassSys.setPanelBlurVisible(false)
		end
	end

	local function play()
		stopAutoLoop()
		stopAllSims()
		token += 1
		local mine = token
		stopSound()
		State.loadingActive = true
		State.loadingSkip = false
		IslandRoot.Visible = false
		if TestPanelRoot then TestPanelRoot.Visible = false end

		task.spawn(function()
			local ok, err = pcall(function()
				local s = buildScene()
				if not s or token ~= mine then return end
				pcall(function()
					sound = startAmbientLeavesSound()
					if sound then tween(sound, 0.8, { Volume = 0.3 }, Enum.EasingStyle.Quad) end
				end)

				local last = os.clock()
				while s.p < 1 and token == mine do
					RunService.RenderStepped:Wait()
					local now = os.clock()
					local dt = math.min(0.05, now - last)
					last = now
					s.p = math.min(1, s.p + dt / DURATION * (State.loadingSkip and 6 or 1))
				end
				if token ~= mine then return end

				-- giao thừa: 3 quả pháo lớn + mưa lộc
				pcall(playOneShotSound, "rbxassetid://6498203388", 0.34, 1)
				explode(s, s.w * 0.22, s.h * 0.28, GOLD)
				explode(s, s.w * 0.5, s.h * 0.16, FIRE[2])
				explode(s, s.w * 0.78, s.h * 0.28, FIRE[3])
				burstTreasure(s, s.w * 0.5, s.h * 0.45)
				task.wait(State.loadingSkip and 0.15 or 0.55)
				if token ~= mine then return end

				-- logo thu lại thành dynamic island
				s.out = 1
				local fade = collectFade(s.layer)
				local ghost = make("Frame", { Name = "MorphGhost", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.45, -(125 - 70) * s.k - 54 * s.k), Size = UDim2.fromOffset(108 * s.k, 108 * s.k), BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = 120 }, ScreenGui)
				s.ghost = ghost
				local corner = addCorner(ghost, 60)
				local gg = addGradient(ghost, { Color3.fromRGB(228, 44, 50), DEEPRED }, 90)
				local gs = addStroke(ghost, GOLD, 2.5, 0)
				s.discScale.Parent.Visible = false
				s.hero.Visible = false
				for _, ray in ipairs(s.rays) do ray.Visible = false end
				tween(ghost, 0.62, { Position = UDim2.new(0.5, 0, 0, 14), Size = UDim2.fromOffset(126 * Device.k, 37 * Device.k) }, Enum.EasingStyle.Back, Enum.EasingDirection.InOut)
				tween(corner, 0.5, { CornerRadius = UDim.new(0, 19 * Device.k) }, Enum.EasingStyle.Quint)
				tween(gs, 0.6, { Transparency = 0.86, Thickness = 1, Color = WHITE }, Enum.EasingStyle.Quad)

				s.fade = fade
				local a, start = 0, os.clock()
				while a < 1 and token == mine do
					RunService.RenderStepped:Wait()
					a = clamp((os.clock() - start) / 0.66, 0, 1)
					local e = smooth(a)
					s.e = e
					gg.Color = ColorSequence.new(Color3.fromRGB(228, 44, 50):Lerp(Color3.fromRGB(38, 40, 52), e), DEEPRED:Lerp(Color3.fromRGB(8, 8, 12), e))
				end
			end)
			if not ok then warn("[Loader] " .. tostring(err)) end
			if token == mine then finish() end
		end)
	end

	local function tick(dt)
		local s = scene
		if not s or not s.ready then return end
		local ok, err = pcall(stepScene, s, math.min(dt, 1 / 20))
		if not ok and not s.warned then
			s.warned = true
			warn("[Loader] " .. tostring(err))
		end
		-- đang tan cảnh: áp độ mờ sau cùng để không bị ghi đè
		if s.fade then
			local e = s.e or 0
			for _, f in ipairs(s.fade) do
				if f[1].Parent then f[1][f[2]] = f[3] + (1 - f[3]) * e end
			end
		end
	end

	local function cleanup()
		token += 1
		destroyScene()
		stopSound()
	end

	return { play = play, tick = tick, cleanup = cleanup }
end)()
local playLoadingSequence = LoadingSys.play

local PanelDotHalo = (function()
TestPanelRoot = make("Frame", {
	Name = "TestPanel",
	AnchorPoint = Vector2.new(1, 1),
	Position = UDim2.new(1, -20, 1, -20),
	Size = UDim2.fromOffset(286, 358),
	BackgroundColor3 = Theme.Lacquer,
	BackgroundTransparency = 0.03,
	BorderSizePixel = 0,
	ClipsDescendants = true,
	Visible = false,
	ZIndex = 70,
}, ScreenGui)
addCorner(TestPanelRoot, 16)
local PanelScale = make("UIScale", {
	Name = "PanelScale",
	Scale = 1,
}, TestPanelRoot)
local PanelStroke = addStroke(TestPanelRoot, Theme.Gold, 1, 0.74)
PanelStroke.Name = "PanelStroke"

local PanelGlassFill = make("Frame", {
	Name = "PanelGlassFill",
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = Theme.PureWhite,
	BackgroundTransparency = 0.9,
	BorderSizePixel = 0,
	Visible = false,
	ZIndex = 70,
}, TestPanelRoot)
addCorner(PanelGlassFill, 16)
addGradient(PanelGlassFill, {
	Theme.PureWhite,
	Color3.fromRGB(235, 244, 255),
	Theme.PureWhite,
}, 90, NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0),
	NumberSequenceKeypoint.new(0.45, 0.35),
	NumberSequenceKeypoint.new(1, 0.15),
}))

local PanelHeader = make("Frame", {
	Name = "PanelHeader",
	Size = UDim2.new(1, 0, 0, 38),
	BackgroundColor3 = Theme.Card,
	BackgroundTransparency = 0.2,
	BorderSizePixel = 0,
	ZIndex = 71,
}, TestPanelRoot)
addCorner(PanelHeader, 16)

make("Frame", {
	Position = UDim2.new(0, 12, 1, -1),
	Size = UDim2.new(1, -24, 0, 1),
	BackgroundColor3 = Theme.Gold,
	BackgroundTransparency = 0.85,
	BorderSizePixel = 0,
	ZIndex = 72,
}, PanelHeader)

local PanelDotWrap = make("Frame", {
	AnchorPoint = Vector2.new(0, 0.5),
	Position = UDim2.new(0, 12, 0.5, 0),
	Size = UDim2.fromOffset(12, 12),
	BackgroundTransparency = 1,
	ZIndex = 72,
}, PanelHeader)
local _, PanelDotHalo = buildDynamicGreenDot(PanelDotWrap, 73)
PanelDotWrap.Visible = Motion.FX.HeaderDot

make("TextLabel", {
	Position = UDim2.fromOffset(30, 0),
	Size = UDim2.fromOffset(140, 38),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	Text = "longhihi test",
	TextColor3 = Theme.Ivory,
	TextSize = 12,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 72,
}, PanelHeader)

make("TextLabel", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -38, 0.5, 0),
	Size = UDim2.fromOffset(54, 18),
	BackgroundTransparency = 1,
	Font = Enum.Font.Gotham,
	Text = "RShift",
	TextColor3 = Theme.Dim,
	TextSize = 10,
	TextXAlignment = Enum.TextXAlignment.Right,
	ZIndex = 72,
}, PanelHeader)

local CollapsePanelBtn = make("TextButton", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -10, 0.5, 0),
	Size = UDim2.fromOffset(22, 22),
	BackgroundColor3 = Theme.Hover,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBold,
	Text = "-",
	TextColor3 = Theme.Gold,
	TextSize = 12,
	AutoButtonColor = false,
	ZIndex = 73,
}, PanelHeader)
addCorner(CollapsePanelBtn, 7)
addStroke(CollapsePanelBtn, Theme.Gold, 1, 0.78)

local PanelBody = make("Frame", {
	Position = UDim2.fromOffset(0, 40),
	Size = UDim2.new(1, 0, 1, -40),
	BackgroundTransparency = 1,
	ZIndex = 71,
}, TestPanelRoot)
make("UIPadding", {
	PaddingLeft = UDim.new(0, 12),
	PaddingRight = UDim.new(0, 12),
	PaddingTop = UDim.new(0, 10),
	PaddingBottom = UDim.new(0, 12),
}, PanelBody)

local panelCollapsed = false
local collapseTok = 0
trackConn(CollapsePanelBtn.MouseButton1Click:Connect(function()
	panelCollapsed = not panelCollapsed
	collapseTok += 1
	local myCollapseTok = collapseTok
	CollapsePanelBtn.Text = panelCollapsed and "+" or "-"
	if panelCollapsed then
		tween(PanelBody, 0.22, { Position = UDim2.fromOffset(0, 32) }, Enum.EasingStyle.Quint)
		tween(TestPanelRoot, 0.34, { Size = UDim2.fromOffset(286, 38) }, Enum.EasingStyle.Quint)
		task.delay(0.22, function()
			if collapseTok == myCollapseTok then
				PanelBody.Visible = false
			end
		end)
	else
		PanelBody.Position = UDim2.fromOffset(0, 32)
		PanelBody.Visible = true
		tween(PanelBody, 0.32, { Position = UDim2.fromOffset(0, 40) }, Enum.EasingStyle.Quint)
		tween(TestPanelRoot, 0.38, { Size = UDim2.fromOffset(286, 358) }, Enum.EasingStyle.Quint)
	end
end))

do
	local HEADER_H = 38

	-- neo mép trên để thu gọn không làm header bị nhảy, và không để header lọt khỏi màn hình nhỏ
	local screenH = ScreenGui.AbsoluteSize.Y
	TestPanelRoot.AnchorPoint = Vector2.new(1, 0)
	TestPanelRoot.Position = UDim2.new(1, -20, 0, math.max(8, screenH - 358 * Device.pk - 20))
	TestPanelRoot.Active = true

	-- tay cầm vô hình phủ header (nằm dưới nút thu gọn ZIndex 73)
	local DragHandle = make("TextButton", {
		Name = "DragHandle",
		Size = UDim2.new(1, -36, 1, 0),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 72,
	}, PanelHeader)

	local dragInput, dragStart, startPos, startAbs

	trackConn(DragHandle.InputBegan:Connect(function(input)
		if dragInput then
			return
		end
		local t = input.UserInputType
		if t ~= Enum.UserInputType.MouseButton1 and t ~= Enum.UserInputType.Touch then
			return
		end
		dragInput = input
		dragStart = input.Position
		startPos = TestPanelRoot.Position
		startAbs = TestPanelRoot.AbsolutePosition - ScreenGui.AbsolutePosition
	end))

	trackConn(UserInputService.InputChanged:Connect(function(input)
		if not dragInput then
			return
		end
		-- cảm ứng: chỉ nhận đúng ngón đang kéo (không bị joystick giật)
		local isTouch = dragInput.UserInputType == Enum.UserInputType.Touch
		if isTouch then
			if input ~= dragInput then
				return
			end
		elseif input.UserInputType ~= Enum.UserInputType.MouseMovement then
			return
		end

		local delta = input.Position - dragStart
		local screen = ScreenGui.AbsoluteSize
		local minX, minY = -startAbs.X, -startAbs.Y
		local maxX = math.max(minX, screen.X - TestPanelRoot.AbsoluteSize.X - startAbs.X)
		local maxY = math.max(minY, screen.Y - HEADER_H * Device.pk - startAbs.Y)

		TestPanelRoot.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + math.clamp(delta.X, minX, maxX),
			startPos.Y.Scale,
			startPos.Y.Offset + math.clamp(delta.Y, minY, maxY)
		)
	end))

	trackConn(UserInputService.InputEnded:Connect(function(input)
		if not dragInput then
			return
		end
		local mouseUp = dragInput.UserInputType == Enum.UserInputType.MouseButton1
			and input.UserInputType == Enum.UserInputType.MouseButton1
		if input == dragInput or mouseUp then
			dragInput = nil
		end
	end))
end

local panelOpen = false
local panelVisTok = 0
local function setTestPanelVisible(show)
	show = false -- bang demo da tat trong ban kaitun
	panelOpen = show
	panelVisTok += 1
	local myVisTok = panelVisTok
	if show then
		TestPanelRoot.Visible = true
		PanelScale.Scale = 0.9 * Device.pk
		tween(PanelScale, 0.32, { Scale = Device.pk }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
		LiquidGlassSys.setPanelBlurVisible(true)
	else
		LiquidGlassSys.setPanelBlurVisible(false)
		tween(PanelScale, 0.2, { Scale = 0.9 * Device.pk }, Enum.EasingStyle.Quint)
		task.delay(0.2, function()
			if panelVisTok == myVisTok then
				TestPanelRoot.Visible = false
			end
		end)
	end
end

trackConn(UserInputService.InputBegan:Connect(function(input, gp)
	if gp then
		return
	end
	if input.KeyCode == Enum.KeyCode.RightShift then
		if not State.loadingActive then
			if TestPanelRoot.Visible and not panelOpen then
				panelOpen = true
			elseif not TestPanelRoot.Visible and panelOpen then
				panelOpen = false
			end
			setTestPanelVisible(not panelOpen)
		end
	elseif input.KeyCode == Enum.KeyCode.Space and State.loadingActive then
		State.loadingSkip = true
	end
end))

local AutoBtn = make("TextButton", {
	Position = UDim2.fromOffset(0, 0),
	Size = UDim2.new(1, 0, 0, 34),
	BackgroundColor3 = Color3.fromRGB(48, 14, 18),
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBold,
	Text = "Auto Demo Loop",
	TextColor3 = Theme.PaleGold,
	TextSize = 12,
	AutoButtonColor = false,
	ZIndex = 72,
}, PanelBody)
addCorner(AutoBtn, 9)
local AutoBtnStroke = addStroke(AutoBtn, Theme.Gold, 1, 0.55)

setAutoLoopButtonState = function(active)
	if active then
		AutoBtn.Text = "Stop Demo Loop"
		AutoBtn.BackgroundColor3 = Color3.fromRGB(76, 18, 24)
		AutoBtn.TextColor3 = Theme.Ivory
		AutoBtnStroke.Color = Theme.Gold
		AutoBtnStroke.Transparency = 0.25
	else
		AutoBtn.Text = "Auto Demo Loop"
		AutoBtn.BackgroundColor3 = Color3.fromRGB(48, 14, 18)
		AutoBtn.TextColor3 = Theme.PaleGold
		AutoBtnStroke.Color = Theme.Gold
		AutoBtnStroke.Transparency = 0.55
	end
end

trackConn(AutoBtn.MouseButton1Click:Connect(function()
	if State.autoLoop then
		stopAutoLoop()
		stopAllSims()
		switchState("IDLE", true)
	else
		startAutoLoop()
	end
end))

local GridFrame = make("Frame", {
	Position = UDim2.fromOffset(0, 42),
	Size = UDim2.new(1, 0, 0, 206),
	BackgroundTransparency = 1,
	ZIndex = 71,
}, PanelBody)

local function makeTestButton(col, row, label, onClick)
	local btn = make("TextButton", {
		Position = UDim2.new(col * 0.5, col == 1 and 4 or 0, 0, row * 34),
		Size = UDim2.new(0.5, -4, 0, 30),
		BackgroundColor3 = Theme.Card,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamMedium,
		Text = label,
		TextColor3 = Theme.Ivory,
		TextSize = 11,
		AutoButtonColor = false,
		ZIndex = 72,
	}, GridFrame)
	addCorner(btn, 9)
	local st = addStroke(btn, Theme.Gold, 1, 0.84)

	trackConn(btn.MouseEnter:Connect(function()
		tween(btn, 0.16, { BackgroundColor3 = Theme.Hover })
		tween(st, 0.16, { Transparency = 0.42 })
	end))
	trackConn(btn.MouseLeave:Connect(function()
		tween(btn, 0.16, { BackgroundColor3 = Theme.Card })
		tween(st, 0.16, { Transparency = 0.84 })
	end))
	trackConn(btn.MouseButton1Click:Connect(function()
		stopAutoLoop()
		onClick()
	end))
	return btn
end

makeTestButton(0, 0, "Fly Mob (650m)", function()
	startFlightSimulation(650, "Cocoa Warrior", "Chocolate Land", true)
end)

makeTestButton(1, 0, "Long Fly (1450m)", function()
	startFlightSimulation(1450, "Cake Queen", "Sea of Treats", true)
end)

makeTestButton(0, 1, "Kaitun Farm", function()
	State.targetMob = "Reborn Skeleton"
	State.islandName = "Haunted Castle"
	startCombatSimulation()
end)

makeTestButton(1, 1, "Trigger Level Up", function()
	triggerLevelUp(true)
end)

makeTestButton(0, 2, "Boss Hunt", function()
	startBossSimulation()
end)

makeTestButton(1, 2, "Rare Fruit", function()
	startFruitSimulation()
end)

makeTestButton(0, 3, "Quest Done", function()
	triggerQuestComplete()
end)

makeTestButton(0, 5, "Đa nhiệm (API)", function()
	stopAllSims()
	switchState("IDLE", true)
	local quest = Isle.api.DataQuest({ Content = "Cocoa Warrior", Current = 0, Total = 8 })
	local track = Isle.api.Track({ Title = "Cake Queen", Content = "Sea of Treats", Distance = 900 })
	switchState("BOSS", true) -- việc thứ 3
	local mine = simToken
	task.spawn(function()
		for i = 1, 36 do
			task.wait(0.25)
			if simToken ~= mine then return end
			track:Update({ Distance = 900 - i * 25 })
			if i % 4 == 0 then quest:Update({ Current = math.floor(i / 4) }) end
		end
		track:Done()
		task.wait(3.5)
		if simToken ~= mine then return end
		quest:Done()
		task.wait(3.5)
		if simToken ~= mine then return end
		switchState("QUEST_DONE", true)
	end)
end)

makeTestButton(1, 5, "Mua đồ (success)", function()
	Isle.api.Bought("Godhuman")
end)

makeTestButton(1, 3, "Expand Kaitun", function()
	State.expandedTab = "OVERVIEW"
	Isle.toggle()
end)

makeTestButton(0, 4, "Standby Mode", function()
	Isle.collapse()
	stopAllSims()
	switchState("IDLE", true)
end)

makeTestButton(1, 4, "Replay Loading", function()
	playLoadingSequence()
end)

local SpeedWrap = make("Frame", {
	Position = UDim2.fromOffset(0, 254),
	Size = UDim2.new(1, 0, 0, 40),
	BackgroundColor3 = Theme.Card,
	BackgroundTransparency = 0.1,
	BorderSizePixel = 0,
	ZIndex = 71,
}, PanelBody)
addCorner(SpeedWrap, 9)
addStroke(SpeedWrap, Theme.Gold, 1, 0.84)

make("TextLabel", {
	Position = UDim2.fromOffset(10, 0),
	Size = UDim2.fromOffset(92, 40),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamMedium,
	Text = "FLIGHT SPEED",
	TextColor3 = Theme.Muted,
	TextSize = 10,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 72,
}, SpeedWrap)

local speedChoices = {
	{ label = "350", speed = 350 },
	{ label = "600", speed = 600 },
	{ label = "1200", speed = 1200 },
}
local speedBtns = {}

local function refreshSpeedButtons()
	for _, entry in ipairs(speedChoices) do
		local b = speedBtns[entry.speed]
		if State.flightSpeed == entry.speed then
			b.btn.BackgroundColor3 = Color3.fromRGB(48, 14, 18)
			b.btn.TextColor3 = Theme.Gold
			b.stroke.Transparency = 0.35
		else
			b.btn.BackgroundColor3 = Theme.Lacquer
			b.btn.TextColor3 = Theme.Muted
			b.stroke.Transparency = 0.82
		end
	end
end

for i, entry in ipairs(speedChoices) do
	local b = make("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -8 - (3 - i) * 50, 0.5, 0),
		Size = UDim2.fromOffset(44, 24),
		BackgroundColor3 = Theme.Lacquer,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamMedium,
		Text = entry.label,
		TextColor3 = Theme.Muted,
		TextSize = 10,
		AutoButtonColor = false,
		ZIndex = 72,
	}, SpeedWrap)
	addCorner(b, 7)
	local st = addStroke(b, Theme.Gold, 1, 0.82)
	speedBtns[entry.speed] = { btn = b, stroke = st }
	trackConn(b.MouseButton1Click:Connect(function()
		State.flightSpeed = entry.speed
		refreshSpeedButtons()
	end))
end
refreshSpeedButtons()
return PanelDotHalo
end)()

LiquidGlassSys.registerPanel()

local fpsCounter = 0
local fpsTimer = 0

trackConn(RunService.RenderStepped:Connect(function(dt)
	local now = os.clock()
	fpsCounter += 1
	fpsTimer += dt
	if fpsTimer >= 0.4 then
		State.fps = math.clamp(math.floor(fpsCounter / fpsTimer + 0.5), 1, 240)
		fpsCounter = 0
		fpsTimer = 0
	end

	LoadingSys.tick(dt, now)
	LiquidGlassSys.tick(dt, now)

	if TestPanelRoot.Visible then
		local p = (math.sin(now * 3.2) + 1) * 0.5
		PanelDotHalo.Size = UDim2.fromOffset(11 + p * 5, 11 + p * 5)
		PanelDotHalo.BackgroundTransparency = 0.56 + p * 0.34
	end

	if IslandRoot.Visible then
		local siri = State.graphicsMode == "HIGH"
		IslandStrokeGrad.Rotation = (now * (siri and 90 or 24)) % 360
		local halo = siri and IslandRoot:FindFirstChild("IslandHalo")
		if halo then
			halo.BackgroundColor3 = Color3.fromHSV(0.55 + 0.37 * (0.5 + 0.5 * math.sin(now * 1.4)), 0.65, 1)
		end
		if activeViewTick then
			activeViewTick(dt, now)
		end
	end
end))

trackConn(ScreenGui.Destroying:Connect(function()
	stopAutoLoop()
	stopAllSims()
	LoadingSys.cleanup()
	LiquidGlassSys.cleanup()
	if AudioFolder and AudioFolder.Parent then
		AudioFolder:Destroy()
	end
	for _, c in ipairs(connections) do
		if typeof(c) == "RBXScriptConnection" then
			c:Disconnect()
		end
	end
	table.clear(connections)
	clearViewConnections()
	local b = Lighting:FindFirstChild("KaitunLoadBlur")
	if b then
		b:Destroy()
	end
end))

playLoadingSequence()

-- [THIẾT BỊ] áp lại khi xoay máy / đổi cỡ cửa sổ + chuột phải, phím M cho PC
do
	local function applyDevice()
		if not Device.update() then return end
		IslandScale.Scale = Device.k
		local panelScale = TestPanelRoot:FindFirstChild("PanelScale")
		if panelScale then panelScale.Scale = Device.pk end
		-- panel không được lọt ra ngoài màn hình
		local screen = ScreenGui.AbsoluteSize
		local rel = TestPanelRoot.AbsolutePosition - ScreenGui.AbsolutePosition
		local size = TestPanelRoot.AbsoluteSize
		local dx = math.clamp(rel.X, 0, math.max(0, screen.X - size.X)) - rel.X
		local dy = math.clamp(rel.Y, 8, math.max(8, screen.Y - size.Y)) - rel.Y
		if dx ~= 0 or dy ~= 0 then
			local u = TestPanelRoot.Position
			TestPanelRoot.Position = UDim2.new(u.X.Scale, u.X.Offset + dx, u.Y.Scale, u.Y.Offset + dy)
		end
	end
	applyDevice()
	trackConn(ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(applyDevice))

	local function overIsland()
		if not (ScreenGui.Enabled and IslandRoot.Visible) then return false end
		local m = UserInputService:GetMouseLocation()
		local p = IslandRoot.AbsolutePosition - ScreenGui.AbsolutePosition
		local size = IslandRoot.AbsoluteSize
		return m.X >= p.X and m.X <= p.X + size.X and m.Y >= p.Y and m.Y <= p.Y + size.Y
	end

	trackConn(UserInputService.InputBegan:Connect(function(input, gp)
		if State.loadingActive or UserInputService:GetFocusedTextBox() then return end
		if input.UserInputType == Enum.UserInputType.MouseButton2 then
			if overIsland() then Isle.collapseAll() end
		elseif input.KeyCode == Enum.KeyCode.M and not gp and ScreenGui.Enabled then
			Isle.toggle()
		end
	end))
end

	return {
		api = Isle.api,
		gui = ScreenGui,
		setVisible = Isle.setUIVisible,
		setTask = function(text) KaitunData.currentTask = tostring(text) end,
	}
end

function hoangtuveu()
    local W = {Instances = {}}
    repeat task.wait() until game.CoreGui
    -- [AXIOM] UI moi: HyperIsland + cau noi voi kaitun (thay toan bo UI va island cu)
    do
        local ok, isle = pcall(KaitunHyperIsland)
        if not ok then
            warn("[Island] loi nap UI: " .. tostring(isle))
            isle = nil
        end
        local api = isle and isle.api
        local gui = isle and isle.gui
        local status = {task = nil, sub = "", raw = {}}
        local lastToast, seen = 0, {}

        -- toast co gioi han: khong lap trong 20s, cach nhau toi thieu `gap` giay
        local function say(title, tag, gap, key)
            if not api then return end
            local now = os.clock()
            key = key or tostring(title)
            if seen[key] and now - seen[key] < 20 then return end
            if now - lastToast < (gap or 2) then return end
            seen[key], lastToast = now, now
            pcall(api.Notify, {Title = tostring(title), Tag = tag or "KAITUN", Duration = 1.8})
        end

        local function clean(text)
            text = tostring(text or ""):gsub("^%a+Task : ", "")
            return text
        end

        function SetText(key, text)
            status.raw[key] = tostring(text or "")
            if key == "Task2" then
                status.sub = clean(text)
            elseif key == "MainTextLabel" then
                status.boot = tostring(text or "")
            end
        end
        function ToggleUI(v)
            if isle then pcall(isle.setVisible, v ~= false) end
        end
        W.SetText, W.ToggleUI, W.Instances = SetText, ToggleUI, {}
        W.RegisterForBlur = function() end
        W.BlurManager = {SetIntensity = function() end, RegisterUI = function() end}
        W.ToggleInterface = function(v) if gui then gui.Enabled = not v end end
        W.Notify = function(a, h) say(h and (tostring(a) .. ": " .. tostring(h)) or a) end

        local NOISE = {cac = true, ["[ cac ]"] = true, ["tween to"] = true, ["case test"] = true,
            fire = true, ["load 2"] = true, ["wait 1"] = true, attack = true}
        local function kaitunAlert(a, h)
            local title = tostring(a or "")
            if NOISE[title] or tonumber(title) then return end
            if title == "MeyyHub" or title == "[MeyyHub ] " then title = "Kaitun" end
            say(h and (title .. ": " .. tostring(h)) or title, "INFO", 3)
        end
        alert = kaitunAlert
        pcall(function() getgenv().alert = kaitunAlert end)

        if api then
            local lp = game:GetService("Players").LocalPlayer
            local BOSS_TASKS = {BossesTask = true, SpecialBossesTask = true, SwordBossTask = true,
                CakePrinceTask = true, Yama = true, TyrantFarm = true}
            local quest, track, boss, xmas
            local questKey, taskSince, lastSubKind = nil, os.clock(), nil
            local quest_cur, quest_tot, quest_said = 0, 0, false
            local lastQuestData, lastQuestAt, lastQuestTask = nil, 0, nil
            local bossModel, bossName
            local lastCreate, moveTarget, wrapFn, origCreate = 0, nil, nil, nil
            local trackTarget, trackStart, trackArrive = nil, 1, nil
            local xmasSeen = {claimed = 0, broken = 0, chimney = 0, rooms = 0}

            local function clock(sec)
                return string.format("%02d:%02d", math.floor(sec / 60), math.floor(sec % 60))
            end

            local function label(name)
                if not name then return "Đang khởi động" end
                local labels = TaskArbiter and TaskArbiter.Labels
                return (labels and labels[name]) or (name == "ChristmasEvent" and "Sự kiện Christmas") or tostring(name)
            end

            -- doc quest that cua game giong Maru: "Defeat 8 Cocoa Warriors (3/8)"
            local function gameQuest()
                local ok2, text, cur, tot, mob, defeat = pcall(function()
                    local q = lp.PlayerGui.Main.Quest
                    if not q.Visible then return nil end
                    local t = tostring(q.Container.QuestTitle.Title.Text):gsub("<[^>]+>", "")
                    local c, m = string.match(t, "%((%d+)%s*/%s*(%d+)%)")
                    if not c then c, m = string.match(t, "(%d+)%s*/%s*(%d+)") end
                    if not c then return nil end
                    local n, nm = string.match(t, "[Dd]efeat%s+(%d+)%s+([^%(]-)%s*%(")
                    if not n then n, nm = string.match(t, "[Dd]efeat%s+(%d+)%s+(.-)%s*$") end
                    if nm then nm = (string.gsub(nm, "s$", "")) end
                    return t, tonumber(c), tonumber(m), nm, tonumber(n)
                end)
                if ok2 and text and cur and tot and tot > 0 then return text, cur, tot, mob, defeat end
            end

            local function playerLevel()
                local okL, lv = pcall(function() return lp.Data.Level.Value end)
                if okL and tonumber(lv) then return tonumber(lv) end
                okL, lv = pcall(function() return ScriptStorage.PlayerData.Level end)
                return okL and tonumber(lv) or nil
            end

            local function rootPos()
                local c = lp.Character
                local r = c and c:FindFirstChild("HumanoidRootPart")
                return r and r.Position
            end

            -- theo doi dich tween de hien thanh duong di (khong doi cach tween)
            -- kaitun dinh nghia lai Create sau khi UI nap, nen kiem tra moi nhip va boc lai neu bi thay
            local function wrapTween()
                if not (TweenController and TweenController.Create) then return end
                if TweenController.Create == wrapFn then return end
                origCreate = TweenController.Create
                wrapFn = function(target, force)
                    local okp, pos = pcall(function()
                        if typeof(target) == "Vector3" then return target end
                        if typeof(target) == "CFrame" then return target.Position end
                        return nil
                    end)
                    if okp and pos then moveTarget, lastCreate = pos, os.clock() end
                    return origCreate(target, force)
                end
                TweenController.Create = wrapFn
            end

            local TRACK_BEGIN, TRACK_END = 150, 30
            local function stopTrack()
                if track then track:Stop() end
                track, trackTarget, trackArrive = nil, nil, nil
                api.Pin(status.task == "ChristmasEvent" and "xmas" or nil)
            end
            -- tim duong: so met con lai chay theo tung nhip, thanh tien trinh = 1 - con lai / luc xuat phat
            local function updateTrack()
                local pos = rootPos()
                local dist, moving = 0, false
                if pos and moveTarget and os.clock() - lastCreate < 2.5 then
                    local okd, d = pcall(function() return (moveTarget - pos).Magnitude end)
                    if okd and type(d) == "number" then dist, moving = d, true end
                end
                if track then
                    -- doi diem den xa diem cu -> chang moi, tinh lai thanh tu dau
                    local far = false
                    if moving and trackTarget then
                        local okf, g = pcall(function() return (moveTarget - trackTarget).Magnitude end)
                        far = okf and g > 250
                    end
                    if not moving then
                        stopTrack()
                    elseif far then
                        stopTrack()
                        if dist > TRACK_BEGIN then updateTrack() end
                    elseif dist <= TRACK_END then
                        track:Update({Distance = 0, Progress = 1})
                        trackArrive = trackArrive or os.clock()
                        if os.clock() - trackArrive > 0.8 then stopTrack() end
                    else
                        trackArrive = nil
                        trackStart = math.max(trackStart, dist)
                        track:Update({
                            Distance = dist,
                            Progress = math.clamp(1 - dist / trackStart, 0, 1),
                            Content = status.sub ~= "" and status.sub or label(status.task),
                        })
                    end
                elseif moving and dist > TRACK_BEGIN then
                    trackTarget, trackStart, trackArrive = moveTarget, dist, nil
                    track = api.Track({Title = "Đang tìm đường", Content = status.sub ~= "" and status.sub or label(status.task),
                        Distance = dist, Progress = 0})
                    api.Pin("track")
                    api.Show("track")
                end
            end

            local function bossFromText()
                for _, text in ipairs({status.sub, clean(status.raw.Task1)}) do
                    local n = text:match("Boss: (.-) |") or text:match("Special Boss: (.+)$")
                        or text:match("Defeating (.+)$") or text:match("Đánh (.-) lấy")
                        or text:match("Cake Prince") and "Cake Prince"
                    if n and n ~= "" then return n end
                end
            end

            local function updateBoss()
                local name = BOSS_TASKS[status.task] and bossFromText() or nil
                local model = name and workspace:FindFirstChild("Enemies") and workspace.Enemies:FindFirstChild(name) or nil
                local hum = model and model:FindFirstChildOfClass("Humanoid")
                if hum and hum.Health > 0 and hum.MaxHealth > 0 then
                    local root = model:FindFirstChild("HumanoidRootPart")
                    local pos = rootPos()
                    local dist = (root and pos) and (root.Position - pos).Magnitude or 0
                    local hp = hum.Health / hum.MaxHealth
                    if boss and bossName ~= name then boss:Stop() boss = nil end
                    if not boss then
                        boss = api.Boss({Name = name, Hp = hp, Distance = dist})
                        api.Show("boss")
                    else
                        boss:Set(name, hp, dist)
                    end
                    bossName, bossModel = name, model
                elseif boss then
                    local oh = bossModel and bossModel:FindFirstChildOfClass("Humanoid")
                    local dead = oh and oh.Health <= 0
                    boss:Stop()
                    if dead then api.Success({Title = "Đã hạ boss", Content = bossName}) end
                    boss, bossName, bossModel = nil, nil, nil
                end
            end

            local function updateXmas()
                local S = KaitunXmas
                if not S then return end
                local active = status.task == "ChristmasEvent"
                local enabled = not (Config and Config.Items and Config.Items.AutoChristmas == false)
                local show = enabled and (active or S.total > 0 or S.claimed + S.broken + S.chimney > 0)
                if not show then
                    if xmas then xmas:Stop() xmas = nil end
                    return
                end
                local done = math.max(0, S.total - S.left)
                local data = {
                    Title = "Sự kiện Christmas",
                    Content = active and (status.sub:gsub("^Christmas | ", "")) or "Chờ lượt tiếp theo",
                    Current = S.round and done or 0,
                    Total = S.round and S.total or 0,
                    Value = "Chờ Santa",
                    Left = "Hộp đã nhận: " .. (S.claimed + S.broken),
                    Right = "Ống khói: " .. S.chimney,
                }
                if not xmas or not xmas:Update(data) then
                    xmas = api.Christmas(data)
                end
                if showCard == "xmas" then
                    showCard = nil
                    api.Show("xmas")
                end
                if S.claimed + S.broken > xmasSeen.claimed + xmasSeen.broken then
                    api.Success({Title = "Đã nhận hộp quà", Content = "Tổng " .. (S.claimed + S.broken), Icon = "snow"})
                end
                if S.chimney > xmasSeen.chimney then
                    say("Đã vào ống khói lần " .. S.chimney, "XMAS", 1, "chim" .. S.chimney)
                end
                if S.rooms > xmasSeen.rooms then
                    api.Success({Title = "Giao quà xong", Content = "Phòng thứ " .. S.rooms, Icon = "snow"})
                end
                for k in pairs(xmasSeen) do xmasSeen[k] = S[k] end
            end

            local showCard = nil
            local function updateTask()
                local now = CurrentTask
                if now ~= status.task then
                    status.task, taskSince = now, os.clock()
                    lastSubKind = nil
                    quest_cur, quest_tot, quest_said = 0, 0, false
                    api.Pin(track and "track" or (now == "ChristmasEvent" and "xmas" or nil))
                    showCard = now == "ChristmasEvent" and "xmas" or "quest"
                    if now then say("Đang làm: " .. label(now), "TASK", 1, "task:" .. tostring(now) .. math.floor(os.clock() / 8)) end
                end
                if isle.setTask then
                    isle.setTask(status.sub ~= "" and status.sub or label(status.task))
                end
                -- moi loai viec nho mot thong bao (bo so de khong spam theo % mau, met)
                local kind = status.sub:gsub("%d+", "")
                if kind ~= "" and kind ~= lastSubKind then
                    lastSubKind = kind
                    if not kind:find("HP:") then say(status.sub, "KAITUN", 8, "sub:" .. kind) end
                end

                -- the data quest cua viec dang lam
                if status.task == "ChristmasEvent" then
                    if quest then quest:Stop() quest = nil end
                    return
                end
                local qtext, cur, tot, mob, defeat = gameQuest()
                if cur then
                    quest_cur, quest_tot = cur, tot
                    if cur < tot then quest_said = false end
                    if cur >= tot and not quest_said then
                        quest_said = true
                        api.Success({Title = "Xong nhiệm vụ", Content = qtext})
                    end
                elseif quest_tot > 0 then
                    if not quest_said and quest_cur >= quest_tot - 1 then
                        api.Success({Title = "Xong nhiệm vụ", Content = label(status.task)})
                    end
                    quest_cur, quest_tot, quest_said = 0, 0, false
                end
                local lvl = playerLevel()
                local lvText = lvl and ("Lv " .. lvl) or nil
                local data
                if cur and tot and tot > 0 then
                    local pr = math.clamp(cur / tot, 0, 1)
                    data = {
                        Title = "Farming " .. (mob or label(status.task)),
                        Content = (lvText and (lvText .. "  ·  ") or "") .. "Defeat " .. tostring(defeat or tot),
                        Current = cur, Total = tot, Unit = "kills",
                        Left = lvText or label(status.task),
                        Right = math.floor(100 * pr) .. "%",
                        Progress = pr,
                    }
                    lastQuestData, lastQuestAt, lastQuestTask = data, os.clock(), status.task
                elseif lastQuestData and lastQuestTask == status.task and os.clock() - lastQuestAt < 3 then
                    data = lastQuestData -- quest game doi quai trong tich tac, giu so cu
                else
                    data = {
                        Title = label(status.task),
                        Content = status.sub ~= "" and status.sub or (qtext or status.boot or "Đang chuẩn bị"),
                        Current = 0, Total = 0, Unit = "",
                        Value = clock(os.clock() - taskSince),
                        Left = lvText or label(status.task),
                        Right = clock(os.clock() - taskSince),
                        Progress = 0,
                    }
                end
                if not quest or not quest:Update(data) then
                    quest = api.DataQuest(data)
                end
                -- doi viec thi bung the data quest mot lan
                if showCard == "quest" then
                    showCard = nil
                    api.Show("quest")
                end
            end

            local function hookFruit(character)
                local backpack = lp:FindFirstChild("Backpack")
                for _, holder in ipairs({backpack, character}) do
                    if holder and holder.ChildAdded then
                        holder.ChildAdded:Connect(function(tool)
                            pcall(function()
                                if tool:IsA("Tool") and string.find(tool.Name, "Fruit", 1, true) and not seen["fruit:" .. tool.Name] then
                                    seen["fruit:" .. tool.Name] = os.clock()
                                    api.Fruit(tool.Name)
                                end
                            end)
                        end)
                    end
                end
            end
            pcall(hookFruit, lp.Character)
            pcall(function()
                lp.CharacterAdded:Connect(function(character)
                    say("Đã hồi sinh, làm tiếp", "KAITUN", 1, "respawn" .. os.clock())
                    task.delay(2, function() pcall(hookFruit, character) end)
                end)
            end)

            task.spawn(function()
                local lastError = 0
                while task.wait(0.25) do
                    if gui and not gui.Parent then break end
                    for _, step in ipairs({wrapTween, updateTask, updateXmas, updateBoss, updateTrack}) do
                        local okStep, err = pcall(step)
                        if not okStep and os.clock() - lastError > 30 then
                            lastError = os.clock()
                            warn("[Island] " .. tostring(err))
                        end
                    end
                end
            end)
        end
    end
    if false then
        spawn(function()
            pcall(loadstring(game:HttpGet("https://raw.githubusercontent.com/sucvatthieunang/Trackstat/refs/heads/main/cac")))
        end)
    end
    alert("cac", "Endpoint reached")
    OldSessionTime = isfile and readfile and isfile('.tdif-' .. game.Players.LocalPlayer.Name) and tonumber(readfile(".tdif-" .. game.Players.LocalPlayer.Name)) or 0
    repeat
        task.wait()
        game.ReplicatedStorage.Remotes.CommF_:InvokeServer("SetTeam", Config.Team)
    until game.Players.LocalPlayer.Character
    alert("team assembled")
    repeat wait() until game.Players.LocalPlayer.Character
    spawn(function()
        game:GetService("Players").LocalPlayer.PlayerScripts:WaitForChild('NewIslandLOD', 9999):Destroy()
        game:GetService("Players")
        LocalPlayer.PlayerScripts:WaitForChild('IslandLOD', 9999):Destroy()
    end)
    alert('wait 1', 'ok')
    local J = {'RawConstants', "Utilly", "QuestManager", 'SpawnRegionLoader', 'TweenController', "AttackController", 'CombatController', 'FunctionsHandler', "Hooks", "Debug", "Hop", "Storage"}
    StartTick = tick()
    repeat
        task.wait()
    until SetText
    alert('load 2')
    SetText('MainTextLabel', 'Initalizing Script..')
    local J = "Rua_Hub/Blox_Fruit/Assets/"
    ScriptStorage = {IsInitalized = false, PlayerData = {}, Melees = {}, CurrentMeleeData = {}, Enemies = {}, Tools = {}, Backpack = {}, IgnoreStoreFruits = {}, Connections = {LocalPlayer = {}}, Task = {}, Tracebacks = {}, TaskController = {}, TracebackUpdater = {}, Interface = W, NPCs = {}, Map = {}}
    Players = game.Players
    LocalPlayer = Players.LocalPlayer
    Character = Players.LocalPlayer.Character
    Humanoid = Character:WaitForChild('Humanoid')
    HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
    PlayerGui = LocalPlayer:WaitForChild('PlayerGui', 10)
    Lighting = game:GetService('Lighting')
    Services = {}
    setmetatable(Services, {__index = function(_, J) return game:GetService(J) end})
    setmetatable(ScriptStorage.Enemies, {__index = function(_, J) return Services.Workspace.Enemies:FindFirstChild(J) or Services.ReplicatedStorage:FindFirstChild(J) end})
    setmetatable(ScriptStorage.Map, {__index = function(_, J) return Services.Workspace.Map:FindFirstChild(J) or Services.Workspace:FindFirstChild(J) end})
    setmetatable(ScriptStorage.Tools, {__index = function(_, J) return LocalPlayer.Character:FindFirstChild(J) or (LocalPlayer:FindFirstChild('Backpack') and LocalPlayer.Backpack:FindFirstChild(J)) end})
    setmetatable(ScriptStorage.NPCs, {__index = function(_, J) if not J then return end; return workspace.NPCs:FindFirstChild(J) or game.ReplicatedStorage.NPCs:FindFirstChild(J) end})
    _G.PanicModeActive = false
    task.spawn(function()
        local escapeY = nil
        while task.wait(Config.PanicMode.CheckInterval) do
            pcall(function()
                if not Config.PanicMode.Enabled then return end
                local char = LocalPlayer.Character
                local hum  = char and char:FindFirstChildOfClass("Humanoid")
                local hrp  = char and char:FindFirstChild("HumanoidRootPart")
                if not hum or not hrp or hum.Health <= 0 then
                    if _G.PanicModeActive then
                        _G.PanicModeActive = false
                        escapeY = nil
                    end
                    return
                end
                local pct = (hum.Health / hum.MaxHealth) * 100
                if not _G.PanicModeActive and pct < Config.PanicMode.LowHealthPercent then
                    _G.PanicModeActive = true
                    local under = (hrp.Position - Vector3.new(11256, -2138.0, 9888)).Magnitude <= 3500 -- Submerged: đừng phóng lên mặt nước
                    escapeY = hrp.Position.Y + (under and 80 or Config.PanicMode.EscapeHeight)
                    SetTask("MainTask", "⚠️ PANIC MODE | Máu " .. math.floor(pct) .. "% — bay lên trốn")
                    TweenController.Create(CFrame.new(hrp.Position.X, escapeY, hrp.Position.Z), true)
                elseif _G.PanicModeActive then
                    if hrp.Position.Y < (escapeY or 0) - 50 then
                        TweenController.Create(CFrame.new(hrp.Position.X, escapeY, hrp.Position.Z), true)
                    end
                    if pct >= Config.PanicMode.SafeHealthPercent then
                        SetTask("MainTask", "✅ Máu hồi " .. math.floor(pct) .. "% — bay xuống tiếp tục farm")
                        _G.PanicModeActive = false
                        escapeY = nil
                    else
                        SetTask("SubTask", "PANIC MODE | Đang trốn trên cao — máu " .. math.floor(pct) .. "%/" .. Config.PanicMode.SafeHealthPercent .. "%")
                    end
                end
            end)
        end
    end)
    task.spawn(function()
        while task.wait(1) do
            pcall(function()
                if not Config.AutoKen then return end
                if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HasKen") then
                    return
                end
                Services.ReplicatedStorage.Remotes.CommE:FireServer("Ken", true)
            end)
        end
    end)
    function CreateTraceback(J, W) table.insert(ScriptStorage.Tracebacks, (GetCurrentDateTime() .. ' ( ' .. DispTime(os.time() - os.time(), true) .. ' ) after execution | ' .. J .. " | " .. W)) end
    function Report(message)
        pcall(function()
            print("[Kaitun Report]", tostring(message))
            CreateTraceback("Report", tostring(message))
        end)
    end
    function SetTask(J, W)
        if ScriptStorage.Task[J] == W then return end
        local a = {MainTask = "Task1", SubTask = 'Task2'}
        if a[J] then if SetText then SetText(a[J], J .. ' : ' .. W) end end
        ScriptStorage.Task[J] = W
        ScriptStorage.Task[J .. '-d'] = os.time()
    end
    Remotes = {}
    BindedMeleeNPCNames = {BlackLeg = 'Dark Step Teacher', Electro = "Mad Scientist", FishmanKarate = "Water Kung-fu Teacher", DeathStep = "Phoeyu, the Reformed", SharkmanKarate = 'Sharkman Teacher', DragonTalon = "Uzoth", ElectricClaw = 'Previous Hero', Godhuman = "Ancient Monk"}
    local J = {}
    setmetatable(Remotes, {__index = function(_, W)
        if W ~= 'CommF_' then
            print('captured unregistered signal', key)
            return Services.ReplicatedStorage.Remotes[W]
        end
        local W = {InvokeServer = function(a, ...)
            print('remote fired', ...)
            local a, h = ...
            if string.find(a, "Buy") == 1 and not h then
                local h = string.gsub(a, 'Buy', "")
                if BindedMeleeNPCNames then
                    if table.find(J, h) then
                        local a = ScriptStorage.NPCs[BindedMeleeNPCNames[h]]
                        if a then
                            local h = a.WorldPivot
                            if CaculateDistance(h) > 10 then
                                repeat
                                    wait(1)
                                    TweenController.Create(h.Position)
                                until CaculateDistance(h) < 10
                                task.wait(3)
                                Services.ReplicatedStorage.Remotes.CommF_:InvokeServer(...)
                            end
                        end
                    end
                end
            end
            return Services.ReplicatedStorage.Remotes.CommF_:InvokeServer(...)
        end}
        return W
    end})
    Tasks = {}
    function AwaitUntilPlayerLoaded(W, a)
        repeat task.wait() until W.Character and W.Character:FindFirstChild('Humanoid')
        local hum = W.Character.Humanoid
        repeat task.wait() until hum.Health > 0
    end
    function AddPoint()
        local W = {}
        local a
        for _, h in pairs(LocalPlayer.Data.Stats:GetChildren()) do
            if h and h:FindFirstChild('Level') then W[h.Name] = h.Level.Value end
        end
        if W.Defense < MaxLevel and (W.Defense < (ScriptStorage.PlayerData.Level / 80) or MaxLevel - W.Melee < 100) then
            a = 'Defense'
        elseif W.Melee < MaxLevel then
            a = "Melee"
        else
            a = 'Sword'
        end
        Remotes.CommF_:InvokeServer("AddPoint", a, 999)
    end
    local W = {Currencies = {Level = "#00BFFF", Beli = "#00BFFF", Fragments = "#00BFFF"}, Races = {}}
function RefreshPlayerData()
    pcall(function()
        for _, a in pairs(LocalPlayer.Data:GetChildren()) do
            pcall(function() ScriptStorage.PlayerData[a.Name] = a.Value end)
        end
    end)
    local a = ""
    for h, X in pairs(ScriptStorage.PlayerData) do
        local w = W.Currencies[h]
        if w then a = a .. '<font color="' .. w .. '">' .. h .. "</font>: " .. X .. ' ' end
    end
    if ScriptStorage.Interface then SetText('Currencies', a) end
end
    function RefreshRace()
        local W, a = Remotes.CommF_:InvokeServer('Alchemist', "1"), Remotes.CommF_:InvokeServer("Wenlocktoad", "1")
        ScriptStorage.PlayerData.RaceLevel = 1
        if LocalPlayer.Character:FindFirstChild("RaceTransformed") then
            ScriptStorage.PlayerData.RaceLevel = 4
        elseif a == -2.0 then
            ScriptStorage.PlayerData.RaceLevel = 3
        elseif W == -2.0 then
            ScriptStorage.PlayerData.RaceLevel = 2
        end
    end
    function RefreshInventory()
        ScriptStorage.Backpack = {}
        local LP = game.Players.LocalPlayer
        local ok, Items = pcall(function() return require(game.ReplicatedStorage.ItemReplicationService)._UserCache[LP.UserId] end)
        if not ok or not Items then
            for _, W in pairs(Remotes.CommF_:InvokeServer('getInventory')) do ScriptStorage.Backpack[W.Name] = W end
            return
        end
        local Q = Items:GetItems("Quantity")
        local M = Items:GetItems("Mastery")
        local C = require(game.ReplicatedStorage.ItemConfig)
        local W = require(game.ReplicatedStorage.Modules.CombatUtil)
        local mas = {}
        if M then for _, v in pairs(M) do mas[v.ItemId] = v.Value end end
        local function clean(s) return s:gsub(" %[.-%]", "") end
        for _, v in pairs(Q) do
            local id, qt = v.ItemId, v.Value
            local ty, dn = "?", ""
            pcall(function()
                local c = C.match(id):unwrap()
                if c and c.Index then ty = c.Index.IdType; dn = c.Index.DebugLabel end
            end)
            local name = clean(dn)
            if name ~= "" then
                local entry = {Name = name, Count = qt, ItemId = id}
                ScriptStorage.Backpack[name] = entry
                if ty == "Moveset" or ty == "PhysicalMoveset" then
                    local md = mas[id]
                    if md then
                        local wd = W:GetWeaponData(name)
                        if wd then
                            if tostring(wd.WeaponType):find("Sword") then
                                entry.Type = "Sword"
                                entry.Mastery = md
                                entry.MasteryRequirements = {[1] = 350}
                            else
                                local KNOWN_MELEE = {["Combat"] = true, ["Black Leg"] = true, ["Electro"] = true, ["Fishman Karate"] = true, ["Dragon Claw"] = true, ["Superhuman"] = true, ["Death Step"] = true, ["Sharkman Karate"] = true, ["Electric Claw"] = true, ["Dragon Talon"] = true, ["Godhuman"] = true, ["Sanguine Art"] = true}
                                if KNOWN_MELEE[name] or tostring(wd.WeaponType):find("Melee") then
                                    ScriptStorage.Melees[name] = md
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    function ResearchMoves(W)
        if W and tostring(W) == 'V' then
            if ScriptStorage.Connections.BurstCheck then
                ScriptStorage.Connections.BurstCheck:Disconnect()
                task.wait(1)
            end
            print('[ Debug ] Registering burst', W)
            ScriptStorage.Connections.BurstCheck = W.Cooldown:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
                if EnablingBurstDebounce and os.time() - EnablingBurstDebounce < 10 then return end
                local a = W.Cooldown.AbsoluteSize.X
                if a < 3 then
                    EnablingBurstDebounce = os.time()
                    task.wait(5)
                    SendKey('V', 0)
                end
            end)
        end
    end
    function CheckMeleeBurstMove(W)
        if W.Name == "Black Leg" or W.Name == "Death Step" then
            local a = PlayerGui.Main.Skills:WaitForChild(W.Name, 9)
            ResearchMoves(a:WaitForChild("V"))
        end
    end
    function RefreshMelees(W)
        local a = ''
        for h, X in pairs(ScriptStorage.Melees) do a = a .. h .. ": " .. X .. " " end
        a = a == '' and '[0]' or a
        if W then return a end
        if ScriptStorage.Interface then SetText('Melees', a) end
    end
    function MeleeCheck(W)
        print('Melee check', W)
        if W and typeof(W) == "Instance" and W:IsA("Tool") then
            if W.ToolTip == "Melee" then
                if ScriptStorage.Connections.Melees then ScriptStorage.Connections.Melees:Disconnect() end
                ScriptStorage.CurrentMeleeData.Name = W.Name
                pcall(function() ScriptStorage.Connections.Melees:Destroy() end)
                local lv = W:FindFirstChild("Level")
                if lv then
                    ScriptStorage.Connections.Melees = lv.Changed:Connect(function(a)
                        ScriptStorage.Melees[W.Name] = a
                        RefreshMelees()
                    end)
                    ScriptStorage.Melees[W.Name] = lv.Value
                end
                RefreshMelees()
            elseif string.find(tostring(W), "Fruit") then
                task.spawn(function()
                    if table.find(ScriptStorage.IgnoreStoreFruits, W:GetAttribute('OriginalName')) then return end
                    local a = Remotes.CommF_:InvokeServer("StoreFruit", W:GetAttribute("OriginalName"), W)
                end)
            end
        end
    end
    SetText('MainTextLabel', 'Refreshing Player Data')
    MeleeCheck(LocalPlayer.Character:FindFirstChildOfClass('Tool'))
    RefreshPlayerData()
    function RegisterLocalPlayerEventsConnection()
        task.spawn(function()
            task.wait(3)
            if LocalPlayer.Character:FindFirstChild('HasBuso') then return end
            Remotes.CommF_:InvokeServer("Buso")
        end)
        for _, W in pairs(ScriptStorage.Connections.LocalPlayer) do pcall(function() W:Disconnect() end) end
        AwaitUntilPlayerLoaded(LocalPlayer)
        LocalPlayer:SetAttribute("IsAvailable", true)
        ScriptStorage.Connections.LocalPlayer["HealthCheck"] = LocalPlayer.Character:WaitForChild("Humanoid"):GetPropertyChangedSignal("Health"):Connect(function()
            local W = LocalPlayer.Character.Humanoid.Health
            LocalPlayer:SetAttribute("IsAvailable", W > 10)
            ScriptStorage.LocalPlayerHealth = W
        end)
        ScriptStorage.Connections.LocalPlayer['Melee'] = LocalPlayer.Character.ChildAdded:Connect(MeleeCheck)
        local bp = LocalPlayer:WaitForChild("Backpack")
        ScriptStorage.Connections.LocalPlayer['Fruit'] = bp.ChildAdded:Connect(MeleeCheck)
        for _, c in ipairs(bp:GetChildren()) do MeleeCheck(c) end
        LastIdleCheck = os.time()
        local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
        local hrp = char:WaitForChild("HumanoidRootPart")
        ScriptStorage.Connections.LocalPlayer.PositionChecker = hrp:GetPropertyChangedSignal('CFrame'):Connect(function()
            if os.time() == LastIdleCheck then return end
            LastIdleCheck = os.time()
            if oldPos then
                if (hrp.CFrame.p - oldPos).magnitude < 2 then return end
            end
            oldPos = (hrp.CFrame.p)
            LastIdling = os.time()
        end)
        local W = LocalPlayer.Data:WaitForChild('Points')
        ScriptStorage.Connections.LocalPlayer.PointConnection = W:GetPropertyChangedSignal('Value'):Connect(function()
            local W = LocalPlayer.Data:WaitForChild('Points')
            if OldPointValue == W then return end
            OldPointValue = W
            AddPoint()
        end)
    end
    RegisterLocalPlayerEventsConnection(LocalPlayer)
    game.Players.LocalPlayer.CharacterAdded:Connect(function(W)
        print('[ Debug ] re-registering events')
        RegisterLocalPlayerEventsConnection(LocalPlayer)
    end)
    task.spawn(function()
        task.wait(3)
        if LocalPlayer.Character:FindFirstChild("HasBuso") then return end
        Remotes.CommF_:InvokeServer("Buso")
    end)
    print(1)
    MeleesTable = {"Black Leg", 'Electro', "Fishman Karate", "Dragon Claw", "Superhuman", 'Death Step', 'Electric Claw', 'Sharkman Karate', 'Dragon Talon', "Godhuman"}
    MeleesId = {'BlackLeg', "Electro", 'FishmanKarate', "DragonClaw", "Superhuman", 'DeathStep', "ElectricClaw", "SharkmanKarate", 'DragonTalon', 'Godhuman'}
    MeleePrices = {["Black Leg"] = {Price = {Beli = 150000}, Id = "BlackLeg", NextLevelRequirement = 300, position = CFrame.new(), Requirements = function() return true end, Buy = function(W) return BuyMelee("BlackLeg", W, 'Dark Step Teacher') end}, ['Electro'] = {Price = {Beli = 500000}, Id = 'Electro', NextLevelRequirement = 300, Requirements = function() return true end, Buy = function(W) return BuyMelee('Electro', W, "Mad Scientist") end}, ['Fishman Karate'] = {Price = {Beli = 750000}, NextLevelRequirement = 300, Requirements = function() return true end, Buy = function(W) return BuyMelee('FishmanKarate', W, 'Water Kung-fu Teacher') end}, ['Dragon Claw'] = {Price = {Fragments = 1500}, NextLevelRequirement = 300, Requirements = function() return true end, Buy = function(W) return BuyMelee("DragonClaw", W, "Sabi") end}, ["Superhuman"] = {Price = {Beli = 3000000}, NextLevelRequirement = nil, Requirements = function() return true end, Buy = function(W) return BuyMelee("Superhuman", W, "Martial Arts Master") end}, ["Death Step"] = {Price = {Beli = 2500000, Fragments = 5000}, NextLevelRequirement = 400, Requirements = function() return true end, Buy = function(W) return BuyMelee("DeathStep", W, "Phoeyu, the Reformed") end}, ['Sharkman Karate'] = {Price = {Beli = 2500000, Fragments = 5000}, NextLevelRequirement = 400, Requirements = function() return true end, Buy = function(W) return BuyMelee('SharkmanKarate', W, 'Sharkman Teacher') end}, ['Electric Claw'] = {Price = {Beli = 2500000, Fragments = 5000}, NextLevelRequirement = 400, Requirements = function() return true end, Buy = function(W) return BuyMelee("ElectricClaw", W, 'Previous Hero') end}, ['Dragon Talon'] = {Price = {Beli = 2500000, Fragments = 5000}, NextLevelRequirement = 400, Requirements = function() return true end, Buy = function(W) return BuyMelee("DragonTalon", W, 'Uzoth') end}, ["Godhuman"] = {Price = {Beli = 5000000, Fragments = 5000}, NextLevelRequirement = 400, Requirements = function() return true end, Buy = function(W) return BuyMelee("Godhuman", W, 'Ancient Monk') end}}
    DropItemData = {['Buddy Sword'] = {Sea = 3, Level = 1500, Boss = "Cake Queen"}, ['Canvander'] = {Sea = 3, Level = 1500, Boss = "Beautiful Pirate"}, ['Twin Hooks'] = {Sea = 3, Level = 1500, Boss = 'Captain Elephant'}, ["Venom Bow"] = {Sea = 3, Level = 1500, Boss = "Hydra Leader"}}
    GodhumanMaterials = {['Fish Tail'] = {20, 3, {"Fishman Raider", "Fishman Captain"}, {'DeepForestIsland3', 1, 1775, 'Turtle Adventure Quest Giver'}}, ['Dragon Scale'] = {10, 3, {"Dragon Crew Warrior", "Dragon Crew Archer"}, {'DragonCrewQuest', 1, 1575, 'Dragon Crew Quest Giver'}}, ["Magma Ore"] = {20, 2, {'Magma Ninja'}, {"FireSideQuest", 1, 1100, "Fire Quest Giver"}}, ["Mystic Droplet"] = {10, 2, {'Sea Soldier', 'Water Fighter'}, {'ForgottenQuest', 2, 1425, 'Forgotten Quest Giver'}}}
    SeaIndexes = {"Main", "Dressrosa", "Zou"}
    TasksOrder = {
        "HopFind", "ChristmasEvent", "SecretQuest", "RaceV4Lever", "RaceV4Trial",
        "SpecialBossesTask", "SwordBossTask", "BossesTask",
        "RaidController", "AutoRaidIce",
        "CakePrinceTask", "MeleesController",
        "BoneFarm", "TyrantFarm",
        "LevelFarm", "MasteryFarm", "Tushita", 'Yama',
        "Saber", "CursedDualKatana", "SoulGuitar", "EvoRace", "RaceAwakening",
        'Trevor', "UtillyItemsActivitation", 'ColosseumPuzzle', "ThirdSeaPuzzle", "PirateRaid", "SecondSeaPuzzle", "CollectDrops"}
    MaxLevel = 2800
    placeId = game.PlaceId
    if placeId == 85211729168715 or placeId == 2753915549 then
        Sea = 'Main'
        SeaIndex = 1
    elseif placeId == 79091703265657 or placeId == 4442272183 then
        Sea = "Dressrosa"
        SeaIndex = 2
    elseif placeId == 100117331123089 or placeId == 7449423635 then
        Sea = "Zou"
        SeaIndex = 3
    end
    Portals = ({{Vector3.new(-7894.6201171875, 5545.49169921875, -380.246346191406), Vector3.new(-4607.82275390625, 872.5422973632812, -1667.556884765625), Vector3.new(61163.8515625, 11.759522438049316, 1819.7841796875), Vector3.new(3876.280517578125, 35.10614013671875, -1939.3201904296875)}, {Vector3.new(-288.46246337890625, 306.130615234375, 597.9988403320312), Vector3.new(2284.912109375, 15.152046203613281, 905.48291015625), Vector3.new(923.21252441406, 126.9760055542, 32852.83203125), Vector3.new(-6508.5581054688, 89.034996032715, -132.83953857422)}, {}})[SeaIndex]
    BossesOrder = {"Awakened Ice Admiral", "Tide Keeper", 'Deandre', "Urban", "Diablo", 'Soul Reaper'}
    BossesOrderLevel = {['Awakened Ice Admiral'] = 700, ['Tide Keeper'] = 700, ['Deandre'] = 1500, ['Urban'] = 1500, ['Diablo'] = 1500, ['Soul Reaper'] = 1500}
    BossesOrderWL = {["Deandre"] = 1500, ["Urban"] = 1500, ["Diablo"] = 1500, ['Don Swan'] = 1100, ["Awakened Ice Admiral"] = 700, ['Tide Keeper'] = 700}
    SpecialBossesOrder = {["Core"] = 700, ['Darkbeard'] = 700, ["Katakuri"] = 2150, ["Beautiful Pirates"] = 1500}
    HAUNTED_CASTLE_BONES_CF = CFrame.new(-8817.880859375, 191.16761779785, 6298.6557617188)
    BeautifulPiratesCF = CFrame.new(5319, 23, -93)
    BlankTablets = {"Segment6", 'Segment2', 'Segment8', "Segment9", 'Segment5'}
    Trophy = {["Segment1"] = "Trophy1", ["Segment3"] = "Trophy2", ['Segment4'] = "Trophy3", ['Segment7'] = "Trophy4", ["Segment10"] = "Trophy5"}
    Pipes = {['Part1'] = 'Really black', ['Part2'] = 'Really black', ["Part3"] = "Dusty Rose", ['Part4'] = "Storm blue", ['Part5'] = 'Really black', ['Part6'] = "Parsley green", ["Part7"] = 'Really black', ["Part8"] = "Dusty Rose", ["Part9"] = 'Really black', ['Part10'] = 'Storm blue'}
    function GenerateUUID()
        local W = 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'
        return string.gsub("xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx", '[xy]', function(W)
            local W = (Idx == 'x') and math.random(0, 0xf) or math.random(8, 0xb)
            return string.format('%x', W)
        end)
    end
    function CheckIsPlayerAlive(W) W = W or LocalPlayer; return W and W.Character and W.Character.Humanoid and W.Character.HumanoidRootPart and W.Character.Head and W.Character.Humanoid.Health > 0 end
    function ConvertTo(W, a) return W.new(a.X, a.Y, a.Z) end
    function CaculateDistance(W, a)
        if not W then return 0 end
        a = a or game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame
        local h, X = ConvertTo(Vector3, W), ConvertTo(Vector3, a)
        return (h - X).magnitude
    end
    function DispTime(W, a)
        W = tonumber(W)
        if not W then return "[err]" end
        local h = math.floor(W / 86400)
        local X = math.floor(math.fmod(W, 86400) / 3600)
        local w = math.floor(math.fmod(W, 3600) / 60)
        local D = math.floor(math.fmod(W, 60))
        if a then return (h .. "day, " .. X .. "hrs, " .. w .. "min, " .. D .. 'sec.') end
        return (h .. 'day, ' .. X .. "hrs.")
    end
    function GetCurrentDateTime()
        local W = os.date("*t")
        local a = W.hour
        local h = W.min
        local X = W.day
        local w = W.month
        local D = W.year
        local y = W.wday
        local W = string.format('%02d:%02d ', a, h)
        local a = {'Sun', "Mon", 'Tue', "Wed", 'Thu', "Fri", 'Sat'}
        local h = a[y]
        local a = {"Jan", "Feb", "Mar", 'Apr', "May", 'Jun', "Jul", 'Aug', 'Sep', "Oct", 'Nov', "Dec"}
        local y = a[w]
        local a = string.format('%s, %s %d %d', h, y, X, D)
        return W .. a
    end
    function RandomArguments(...) local W = {...}; return W[math.random(0, #W)] end
    function RoundVector3Down(W) return Vector3.new(math.floor(W.X / 10) * 10, math.floor(W.Y / 10) * 10, math.floor(W.Z / 10) * 10) end
    W_angle = W_angle or 0
    lastChange = lastChange or tick()
    CaculateCircreDirection = function(a)
        if W_angle > 50000 then W_angle = 60 end
        W_angle = W_angle + ((tick() - lastChange) > 0.03 and 3 or 0)
        if tick() - lastChange > 0.03 then lastChange = tick() end
        local h = a + Vector3.new(math.cos(math.rad(W_angle)) * 40, 0, math.sin(math.rad(W_angle)) * 40)
        return CFrame.new(RoundVector3Down(h.p))
    end
    function GetMonAsSortedRange()
        local W = {}
        table.foreach(Services.Workspace.Enemies:GetChildren(), function(_, a)
            if a and a:FindFirstChild('Humanoid') and a:FindFirstChild("HumanoidRootPart") and a.Humanoid.Health > 0 then
                table.insert(W, a)
            end
        end)
        table.foreach(game.ReplicatedStorage:GetChildren(), function(_, a)
            if a and a:FindFirstChild('Humanoid') and a:FindFirstChild("HumanoidRootPart") and a.Humanoid.Health > 0 then
                table.insert(W, a)
            end
        end)
        table.sort(W, function(a, h) return CaculateDistance(a.HumanoidRootPart.CFrame) < CaculateDistance(h.HumanoidRootPart.CFrame) end)
        return W
    end
    print(1.5)
    function GetMeleeIdByName(W) for a, h in pairs(MeleesTable) do if h == W then return MeleesId[a] end end end
    function FindMeleeNPC(npcName)
        for _, npc in pairs(workspace.NPCs:GetChildren()) do
            if npc.Name == npcName and npc:FindFirstChild("HumanoidRootPart") then
                return npc.HumanoidRootPart.Position
            end
        end
        return nil
    end
    function getpos(W)
        for _, a in pairs(game:GetService("ReplicatedStorage").NPCs:GetChildren()) do if a.Name == W then return a.HumanoidRootPart.CFrame end end
        for _, a in pairs(workspace.NPCs:GetChildren()) do if a.Name == W then return a.HumanoidRootPart.CFrame end end
    end
    function GetBP(meleeName)
        local bp = LocalPlayer:FindFirstChild("Backpack")
        if bp and bp:FindFirstChild(meleeName) then return bp[meleeName] end
        local char = LocalPlayer.Character
        if char and char:FindFirstChild(meleeName) then return char[meleeName] end
        return nil
    end
    function GetM(matName)
        local bp = LocalPlayer:FindFirstChild("Backpack")
        if not bp then return 0 end
        for _, v in pairs(bp:GetChildren()) do
            if v.Name == matName and v:FindFirstChild("Count") then
                return v.Count.Value
            end
        end
        return 0
    end
    function GetConnectionEnemies(enemyName)
        local nearest, dist = nil, math.huge
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return nil end
        for _, enemy in pairs(workspace.Enemies:GetChildren()) do
            if enemy.Name == enemyName and enemy:FindFirstChild("Humanoid") and enemy.Humanoid.Health > 0 then
                local root = enemy:FindFirstChild("HumanoidRootPart")
                if root then
                    local d = (root.Position - hrp.Position).Magnitude
                    if d < dist then
                        dist = d
                        nearest = enemy
                    end
                end
            end
        end
        return nearest
    end
    function BuyMelee(W, a)
        if W == "DragonClaw" then
            if workspace.NPCs:FindFirstChild('Sabi') then
                if a then
                    if type(Remotes.CommF_:InvokeServer("BlackbeardReward", 'DragonClaw', '1') == 1) == "number" and Remotes.CommF_:InvokeServer('BlackbeardReward', 'DragonClaw', '1') == 1 == 1 and not table.find(J, W) then table.insert(J, W) end
                    return Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "1")
                end
                return Remotes.CommF_:InvokeServer('BlackbeardReward', "DragonClaw", '2')
            end
        end
        if W == "Godhuman" then
            Remotes.CommF_:InvokeServer("BuyGodhuman", true)
            local result = Remotes.CommF_:InvokeServer("BuyGodhuman")
            if not table.find(J, W) then table.insert(J, W) end
            return result
        end
        if a then
            local a = Remotes.CommF_:InvokeServer('Buy' .. W, true)
            print("Response_", a == 1, typeof(a))
            if type(a) == 'number' and not table.find(J, W) then table.insert(J, W) end
            return a == 1
        end
        return Remotes.CommF_:InvokeServer("Buy" .. W)
    end
    function SendKey(J, W)
        (function()
            game:GetService("VirtualInputManager"):SendKeyEvent(true, J, false, game)
            task.wait(W)
            game:GetService('VirtualInputManager'):SendKeyEvent(false, J, false, game)
        end)()
    end
    function FruitIdToName(J)
        local W = string.match(J, "((%u)[^%-]+)$")
        return W .. ' Fruit'
    end
    function Split(J, W)
        if W == nil then W = "%s" end
        local a = {}
        for h in string.gmatch(J, '([^' .. W .. ']+)') do table.insert(a, h) end
        return a
    end
    function FruitNameToId(J)
        local W = Split(J)[1]
        return W .. '-' .. W
    end
    local J = {CurrentLevel = 2, DoubleQuest = true, CurrentQuests = {}, BlacklistedQuestIds = {BartiloQuest = 1, CitizenQuest = 1, Trainees = 1, MarineQuest = 1, ImpelQuest = 1}}
    local W = require(game.ReplicatedStorage.GuideModule).Data.NPCList
    repeat task.wait() until game.Players.LocalPlayer.DataLoaded and ScriptStorage
    J.Quests = require(game.ReplicatedStorage.Quests)
    function J.Set(W, a, h) W[a] = h end
    function J.RefreshQuest(W)
        local timeout = os.time()
        while not ScriptStorage.PlayerData.Level do
            task.wait(1)
            print('[ Debug ] Waiting for LocalPlayer datas.')
            if os.time() - timeout > 30 then
                print('[ Debug ] Timeout waiting for player data, skipping quest refresh')
                return
            end
        end
        local a = 0
        local h
        for X, w in pairs(J.Quests) do
            if not J.BlacklistedQuestIds[X] then
                if (w[1].LevelReq >= a and w[1].LevelReq <= ScriptStorage.PlayerData.Level) then
                    a = w[1].LevelReq
                    h = w
                    W.CurrentQuestId = X
                    if ScriptStorage.PlayerData.Level >= 1500 and SeaIndex == 2 and X == 'ForgottenQuest' then break end
                end
            end
        end
        local a = h[#h]
        for _, X in pairs(a.Task) do if X == 1 then table.remove(h, #h) end end
        for a, X in pairs(require(game.ReplicatedStorage.GuideModule).Data.NPCList) do
            for _, w in pairs(X.Levels) do if w == h[#h].LevelReq then W.CurrentNpc = a.CFrame end end
        end
        W.CurrentQuests = h
    end
    function J.GetCurrentQuest(W)
        local a = W.CurrentQuests[W.CurrentLevel] and W.CurrentQuests[W.CurrentLevel].LevelReq <= ScriptStorage.PlayerData.Level and W.CurrentLevel or 1
        for h in pairs(W.CurrentQuests[a].Task) do return h, W.CurrentNpc, W.CurrentQuestId, a, W.CurrentQuests[a].Name end
    end
    function J.MarkAsCompleted(W) W.CurrentLevel = W.CurrentLevel == 2 and 1 or 2 end
    function J.AbandonQuest()
        print('Abandon Quest')
        Remotes.CommF_:InvokeServer("AbandonQuest")
    end
    function J.GetCurrentClaimQuest(W)
        local W = game.Players.LocalPlayer.PlayerGui.Main.Quest.Visible and game.Players.LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text:gsub("%s*Defeat%s*(%d*)%s*(.-)%s*%b()", '%2')
        return (type(W) == "string" and string.gsub(W, "Military ", "Mil. ") or W), game.Players.LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text
    end
    function J.StartQuest(W, a)
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer('ColorsDealer', "2")
        return Remotes.CommF_:InvokeServer("StartQuest", W, a)
    end
    ScriptStorage.MobRegions = {}
    for _, W in pairs(game:GetService("ReplicatedStorage").FortBuilderReplicatedSpawnPositionsFolder:GetChildren()) do
        ScriptStorage.MobRegions[tostring(W)] = ScriptStorage.MobRegions[tostring(W)] or {}
        table.insert(ScriptStorage.MobRegions[tostring(W)], W.CFrame)
    end
    TweenController = {}
    function GetPortal(a)
        local h, X = 9e9, nil
        for _, w in pairs(Portals) do
            local D = CaculateDistance(w, a)
            if D < (CaculateDistance(a) - 300) and D < h then
                h = D
                X = w
            end
        end
        if X then
            Remotes.CommF_:InvokeServer("requestEntrance", X)
            task.wait()
        end
    end
    function GetEntries(a)
        local h, X = 9e9, nil
        for _, w in pairs(W) do
            local distance = CaculateDistance(w, a)
            if distance < (CaculateDistance(a) - 700) and distance < h then
                h = distance
                X = w
            end
        end
        if X then
            for _ = 1, 10 do task.wait() end
        end
    end
    function OwnsItem(itemName)
        local t = CheckItem(itemName)
        if t then return t end
        local ss = ScriptStorage
        if ss then
            if ss.Melees and ss.Melees[itemName] ~= nil then return true end
            if ss.Backpack and ss.Backpack[itemName] ~= nil then return true end
        end
        return false
    end
    _BoneRolling = false
    function BoneRollStep(itemName, label)
        if OwnsItem(itemName) then _BoneRolling = false return false end
        local bones = Remotes.CommF_:InvokeServer("Bones", "Check")
        bones = tonumber(bones) or 0
        if bones >= 500 then _BoneRolling = true end
        if _BoneRolling and bones < 50 then _BoneRolling = false end
        if not _BoneRolling then return false end
        SetTask('MainTask', label .. ' | Random Bones lấy ' .. itemName .. ' (' .. bones .. ' xương)')
        Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)
        task.wait(1)
        return true
    end
    function CheckItem(itemName)
        local player = Players.LocalPlayer
        local bp = player and player:FindFirstChild("Backpack")
        for _, v in next, bp and bp:GetChildren() or {} do
            if v:IsA("Tool") and (v.Name == itemName or string.find(v.Name, itemName, 1, true)) then
                return v
            end
        end
        local char = player and player.Character
        if char then
            for _, v in next, char:GetChildren() do
                if v:IsA("Tool") and (v.Name == itemName or string.find(v.Name, itemName, 1, true)) then
                    return v
                end
            end
        end
        return false
    end
    local PortalSkip = false
    local PortalFails, PortalBlack = {}, {}
    local function PortalRoutes()
        local V = Vector3.new
        local function part(...)
            local cur = workspace.Map
            for _, n in ipairs({...}) do
                cur = cur and cur:FindFirstChild(n)
            end
            return cur
        end
        if SeaIndex == 1 then
            return {
                {pad = V(-4607.82, 872.54, -1667.56), dest = V(-7894.62, 5545.49, -380.25)},
                {pad = V(-7894.62, 5545.49, -380.25), dest = V(-4607.82, 872.54, -1667.56)},
                {pad = V(4050.31, 5, -1814.12), dest = V(61163.85, 11.75, 1819.78), part = function() return part("TeleportSpawn", "Entrance") end},
                {pad = V(61170.05, 5, 1952.83), dest = V(3864.68, 6.74, -1926.21), part = function() return part("TeleportSpawn", "Exit") end},
            }
        elseif SeaIndex == 2 then
            return {
                {pad = V(-6496.89, 89.03, -116.51), dest = V(923.21, 126.97, 32852.83), part = function() return part("GhostShip", "Teleport") end},
                {pad = V(920.48, 154.9, 32838.96), dest = V(-6508.55, 89.03, -132.84), part = function() return part("GhostShipInterior", "Teleport") end},
                {pad = V(-288.46, 306.13, 597.99), dest = V(2284.91, 15.15, 905.48)},
                {pad = V(2284.91, 15.15, 905.48), dest = V(-288.46, 306.13, 597.99)},
            }
        end
        return {}
    end
    local function TryPortalShortcut(rootPart, targetPos)
        if PortalSkip then return false end
        local P = rootPart.Position
        local direct = (P - targetPos).Magnitude
        if direct < 700 then return false end
        local best, bestCost
        for _, r in ipairs(PortalRoutes()) do
            local cost = (P - r.pad).Magnitude + (r.dest - targetPos).Magnitude
            local key = tostring(r.pad)
            if cost + 400 < direct and (not bestCost or cost < bestCost)
                and not (PortalBlack[key] and os.clock() < PortalBlack[key]) then best, bestCost = r, cost end
        end
        if not best then return false end
        if (P - best.pad).Magnitude > 25 then
            PortalFails[tostring(best.pad)] = 0
            PortalSkip = true
            local okT = pcall(function() TweenController.Create(CFrame.new(best.pad)) end)
            PortalSkip = false
            return true
        end
        local pkey = tostring(best.pad)
        PortalFails[pkey] = (PortalFails[pkey] or 0) + 1
        if PortalFails[pkey] > 3 then
            PortalFails[pkey] = 0
            PortalBlack[pkey] = os.clock() + 180
            Report("Cổng " .. pkey .. " không dịch chuyển được -> bỏ qua 3 phút, bay thẳng")
            return false
        end
        pcall(function()
            local prt = best.part and best.part()
            if prt and firetouchinterest then
                firetouchinterest(rootPart, prt, 0)
                task.wait(0.1)
                firetouchinterest(rootPart, prt, 1)
            end
        end)
        pcall(function() Remotes.CommF_:InvokeServer("requestEntrance", best.dest) end)
        task.wait(1.5)
        return true
    end
    local SubState = {needBoss = false, retryAt = 0, sawBoss = false}
    local SUBMERGED_POS = Vector3.new(11256, -2138.0, 9888)
    local TIKI_MOBS = {"Isle Outlaw", "Island Boy", "Sun-kissed Warrior", "Isle Champion", "Serpent Hunter", "Skull Slayer"}
    local function TikiEyeCount()
        local n = 0
        pcall(function()
            local tiki = workspace.Map:FindFirstChild("TikiOutpost")
            local model = tiki and tiki:FindFirstChild("IslandModel")
            if not model then return end
            for i = 1, 4 do
                local e = model:FindFirstChild("Eye" .. i, true)
                if e and e.Transparency ~= 1 then n = n + 1 end
            end
        end)
        return n
    end
    local function TyrantTree()
        local found
        pcall(function()
            local model = workspace.Map.TikiOutpost.IslandModel
            local arena = model:FindFirstChild("EagleBossArena", true)
            if not arena then return end
            for _, c in ipairs(arena:GetChildren()) do
                if c.Name == "Tree" and not c:GetAttribute("AlreadyDestroyedClient") then
                    found = c.Parent and (c:IsA("BasePart") and c or c:FindFirstChildWhichIsA("BasePart", true))
                    if found then return end
                end
            end
        end)
        return found
    end
    -- [QM-FARM] PHASE7 Farm Tyrant | MARU _TyPots (19843) + TyrantTree sẵn có | bật: Config.Farm.TyrantFarm = true
    local TYRANT_POTS = {
        CFrame.new(-16332.5263671875, 158.07200622558594, 1440.324951171875), CFrame.new(-16288.609375, 158.16700744628906, 1470.3680419921875),
        CFrame.new(-16245.412109375, 158.43699645996094, 1463.365966796875), CFrame.new(-16212.46875, 158.16700744628906, 1466.343994140625),
        CFrame.new(-16211.9462890625, 158.07200622558594, 1322.39794921875), CFrame.new(-16260.921875, 154.92100524902344, 1323.615966796875),
        CFrame.new(-16297.0595703125, 159.322998046875, 1317.2239990234375), CFrame.new(-16335.0966796875, 159.33399963378906, 1324.885986328125),
    }
    TyrantAPI = {mobs = TIKI_MOBS, eyes = TikiEyeCount, pots = TYRANT_POTS}
    function SubmergedAccessStep()
        if CaculateDistance(SUBMERGED_POS) <= 3500 then
            SubState.needBoss = false
            return true
        end
        local boss = workspace.Enemies:FindFirstChild("Tyrant of the Skies")
        if boss and boss:FindFirstChild("Humanoid") and boss.Humanoid.Health > 0 then
            SubState.sawBoss = true
            SetTask('MainTask', 'Sea 3 | Đánh Tyrant of the Skies để mở tàu ngầm')
            pcall(CombatController.Attack, "Tyrant of the Skies")
            return false
        end
        if SubState.sawBoss then
            SubState.sawBoss = false
            SubState.needBoss = false
        end
        if not SubState.needBoss or os.clock() >= SubState.retryAt then
            local gatePos = CFrame.new(-16269.0, 23, 1371)
            if CaculateDistance(gatePos) > 60 then
                SetTask('MainTask', 'Sea 3 | Tới tàu ngầm ở Tiki để xuống đảo dưới biển')
                TweenController.Create(gatePos)
                return false
            end
            SetTask('MainTask', 'Sea 3 | Nói chuyện Submarine Worker -> lặn xuống đảo')
            local net = require(game.ReplicatedStorage.Modules.Net)
            local okR, res = pcall(function()
                return net:RemoteFunction('SubmarineWorkerSpeak'):InvokeServer('TravelToSubmergedIsland')
            end)
            Report("SubmarineWorkerSpeak -> " .. tostring(okR and res or "lỗi"))
            for _ = 1, 20 do
                task.wait(0.25)
                if CaculateDistance(SUBMERGED_POS) <= 3500 then SubState.needBoss = false return true end
            end
            SubState.needBoss = true
            SubState.retryAt = os.clock() + 120
            return false
        end
        local eyes = TikiEyeCount()
        if eyes < 4 then
            SetTask('MainTask', 'Sea 3 | Farm quái Tiki cho đủ mắt triệu hồi Tyrant (' .. eyes .. '/4 mắt)')
            local mob = false
            pcall(function() mob = CombatController.Search(TIKI_MOBS) end)
            if mob then
                pcall(CombatController.Attack, TIKI_MOBS)
            else
                TweenController.Create(CFrame.new(-16224, 9, 439))
                task.wait(0.5)
            end
            return false
        end
        local tree = TyrantTree()
        if tree then
            SetTask('MainTask', 'Sea 3 | Đủ 4 mắt: đập cây ở sân boss để triệu hồi Tyrant')
            local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if hrp and (tree.Position - hrp.Position).Magnitude > 12 then
                TweenController.Create(tree.CFrame * CFrame.new(0, 0, 6))
            else
                pcall(function()
                    if EnsureSQLoaded() then
                        local api = _G.__SQ_API
                        if api and api.EquipHiddenWeapon then api.EquipHiddenWeapon("Melee") end
                        api.HitHiddenPart(tree)
                    end
                end)
            end
            task.wait(0.1)
            return false
        end
        SetTask('MainTask', 'Sea 3 | Chờ Tyrant of the Skies xuất hiện...')
        task.wait(1)
        return false
    end
    -- [QM-FARM] PHASE9 Safe Mode + né | MARU Auto Safe Mode (32665), MobDodge, SeaDodge
    -- bật: Config.Farm.SafeMode / MobDodge / TerrorDodge = true
    SafeGuard = {active = false, moving = false, dodgeUntil = 0, hooked = setmetatable({}, {__mode = "k"}), seen = setmetatable({}, {__mode = "k"})}
    function SafeGuard.Offset()
        if os.clock() >= SafeGuard.dodgeUntil then return 0 end
        return tonumber(Config.Farm and Config.Farm.DodgeHeight) or 80
    end
    function SafeGuard.Watch(mob)
        local F = Config.Farm
        if not F or not mob or not mob.Parent then return end
        if F.TerrorDodge and mob.Name == "Terrorshark" then
            local origin, root = workspace:FindFirstChild("_WorldOrigin"), mob:FindFirstChild("HumanoidRootPart")
            for _, fx in ipairs(origin and root and origin:GetChildren() or {}) do
                if fx:IsA("BasePart") and (fx.Name == "SharkSplash" or fx.Name == "ChargeUp") and not SafeGuard.seen[fx]
                    and (fx.Position - root.Position).Magnitude < 20 then
                    SafeGuard.seen[fx] = true
                    SafeGuard.dodgeUntil = os.clock() + 4.5 + math.random() * 1.5
                end
            end
        end
        if not F.MobDodge or SafeGuard.hooked[mob] then return end
        local hum = mob:FindFirstChildOfClass("Humanoid")
        local animator = hum and hum:FindFirstChildOfClass("Animator")
        if not animator then return end
        SafeGuard.hooked[mob] = animator.AnimationPlayed:Connect(function(track)
            if track.Looped or not Config.Farm.MobDodge then return end
            local length = track.Length
            if length >= (hum.MaxHealth >= 100000 and 0.6 or 0.9) then
                SafeGuard.dodgeUntil = os.clock() + math.min(length * 0.9, 3)
            end
        end)
    end
    task.spawn(function()
        local originY
        while task.wait(1) do
            pcall(function()
                local ch = LocalPlayer.Character
                local hum = ch and ch:FindFirstChildOfClass("Humanoid")
                local root = ch and ch:FindFirstChild("HumanoidRootPart")
                if not (Config.Farm and Config.Farm.SafeMode) or not hum or not root or hum.Health <= 0 or hum.MaxHealth <= 0 then
                    SafeGuard.active = false
                    return
                end
                local hp = hum.Health / hum.MaxHealth
                if not SafeGuard.active and hp < 0.4 then
                    SafeGuard.active, originY = true, root.Position.Y
                    TweenController.Cancel()
                    SetTask("SubTask", "Safe Mode: máu thấp, bay lên")
                elseif SafeGuard.active and hp > 0.65 then
                    SafeGuard.active = false
                    SetTask("SubTask", "Safe Mode: đã hồi máu")
                end
                if SafeGuard.active then
                    SafeGuard.moving = true
                    local under = (root.Position - Vector3.new(11256, -2138.0, 9888)).Magnitude <= 3500
                    TweenController.Create(CFrame.new(root.Position.X, originY + (under and 80 or 2000), root.Position.Z))
                    SafeGuard.moving = false
                end
            end)
            SafeGuard.moving = false
        end
    end)
    -- [MOVE] Di chuyển mới, port từ maru_evolution PHASE183 (FARMX.Fly + block tween dự phòng)
    do
        local RunService = game:GetService("RunService")
        local TweenService = game:GetService("TweenService")
        local CFG = {far = 195, near = 205, nearDist = 10, arrive = 1.5, brake = 15, smooth = 6, maxForce = 50000,
            stallSec = 2.5, stallStuds = 2, stallCooldown = 30, teleportJump = 12}
        local M = {target = nil, hb = nil, lv = nil, vf = nil, att = nil, vel = Vector3.zero, saved = nil,
            best = nil, bestAt = 0, arrived = false, lastPos = nil, fallbackUntil = 0, block = nil, tween = nil, tweenGoal = nil}
        local clipped = {}

        local function parts()
            local ch = Players.LocalPlayer.Character
            local hum = ch and ch:FindFirstChildOfClass("Humanoid")
            local root = ch and ch:FindFirstChild("HumanoidRootPart")
            if not root or not hum or hum.Health <= 0 then return nil end
            return ch, root, hum
        end
        local function unclip()
            for p in pairs(clipped) do
                if p.Parent then p.CanCollide = true end
            end
            table.clear(clipped)
        end
        local function dropTween()
            if M.tween then M.tween:Cancel() end
            M.tween, M.tweenGoal = nil, nil
        end
        local function dropForces()
            for _, k in ipairs({"lv", "vf", "att"}) do
                if M[k] then M[k]:Destroy() M[k] = nil end
            end
        end
        function TweenController.Cancel()
            if M.hb then M.hb:Disconnect() M.hb = nil end
            dropTween()
            dropForces()
            unclip()
            local _, _, hum = parts()
            if hum and M.saved then hum.WalkSpeed, hum.JumpPower = M.saved.ws, M.saved.jp end
            M.saved, M.target, M.lastPos, M.best = nil, nil, nil, nil
            M.arrived, M.vel, M.fallbackUntil = false, Vector3.zero, 0
        end

        local function ensureForces(root, hum)
            if M.lv and M.vf and M.lv.Parent == root and M.vf.Parent == root then return end
            dropForces()
            local att = Instance.new("Attachment")
            att.Name = "QM_MoveAtt"
            att.Parent = root
            local lv = Instance.new("LinearVelocity")
            lv.Name = "QM_LinearVelocity"
            lv.Attachment0 = att
            lv.RelativeTo = Enum.ActuatorRelativeTo.World
            lv.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector
            lv.MaxForce = CFG.maxForce
            lv.VectorVelocity = Vector3.zero
            lv.Parent = root
            local vf = Instance.new("VectorForce")
            vf.Name = "QM_VectorForce"
            vf.Attachment0 = att
            vf.RelativeTo = Enum.ActuatorRelativeTo.World
            vf.ApplyAtCenterOfMass = true
            vf.Force = Vector3.zero
            vf.Parent = root
            M.att, M.lv, M.vf = att, lv, vf
            if not M.saved then
                M.saved = {ws = hum.WalkSpeed > 0 and hum.WalkSpeed or 16, jp = hum.JumpPower > 0 and hum.JumpPower or 50}
            end
        end

        local function step(dt)
            if not M.target then return end
            local _, root, hum = parts()
            if not root or hum.Sit or root.Anchored or (HiddenEvent and HiddenEvent.walking) then
                TweenController.Cancel()
                return
            end
            -- đang đứng giữ vị trí mà bị script khác dịch chuyển tức thời -> nhả, không kéo ngược lại
            if M.arrived and M.lastPos and (root.Position - M.lastPos).Magnitude > CFG.teleportJump then
                TweenController.Cancel()
                return
            end
            M.lastPos = root.Position
            ensureForces(root, hum)
            M.vf.Force = Vector3.new(0, root.AssemblyMass * workspace.Gravity, 0)
            hum.WalkSpeed, hum.JumpPower = 0, 0
            root.AssemblyAngularVelocity = Vector3.zero

            local goal = M.target.Position
            local delta = goal - root.Position
            local d = delta.Magnitude
            local speed = d <= CFG.nearDist and CFG.near or CFG.far
            local now = os.clock()

            if now < M.fallbackUntil then
                -- dự phòng khi bay bị kẹt: TweenService kéo một khối ẩn, nhân vật bám theo khối
                M.lv.VectorVelocity = Vector3.zero
                if not M.block or not M.block.Parent then
                    local b = Instance.new("Part")
                    b.Name, b.Size, b.Anchored, b.Transparency = "QMMoveAnchor", Vector3.new(1, 1, 1), true, 1
                    b.CanCollide, b.CanTouch, b.CanQuery = false, false, false
                    b.Parent = workspace
                    M.block = b
                end
                local playing = M.tween and M.tween.PlaybackState == Enum.PlaybackState.Playing
                if d <= CFG.arrive then
                    dropTween()
                    M.arrived = true
                elseif not playing or (M.tweenGoal - goal).Magnitude > CFG.arrive then
                    dropTween()
                    M.block.CFrame = root.CFrame
                    M.tween = TweenService:Create(M.block, TweenInfo.new(d / speed, Enum.EasingStyle.Linear), {CFrame = CFrame.new(goal) * root.CFrame.Rotation})
                    M.tweenGoal = goal
                    M.tween:Play()
                else
                    root.CFrame = M.block.CFrame
                    root.AssemblyLinearVelocity = Vector3.zero
                end
                return
            end
            dropTween()

            if d <= CFG.arrive then
                M.arrived, M.vel, M.best = true, Vector3.zero, nil
                M.lv.VectorVelocity = Vector3.zero
                if Config.Configuration.AntiGravity == false then TweenController.Cancel() end
                return
            end
            M.arrived = false
            if d <= 25 then M.best = nil end -- [AXIOM] bam muc tieu dang xoay: o gan khong phai la ket
            if d <= 25 then
            elseif not M.best or d <= M.best - CFG.stallStuds then
                M.best, M.bestAt = d, now
            elseif now - M.bestAt >= CFG.stallSec then
                M.fallbackUntil, M.best = now + CFG.stallCooldown, nil
                return
            end
            -- hãm khi gần đích để không vọt qua rồi quay lại (Maru gốc không hãm)
            if d * CFG.brake < speed then
                M.vel = delta.Unit * (d * CFG.brake)
            else
                M.vel = M.vel:Lerp(delta.Unit * speed, math.clamp(dt * CFG.smooth, 0, 1))
            end
            M.lv.VectorVelocity = M.vel
        end

        RunService.Stepped:Connect(function()
            if not M.target or Config.Configuration.Noclip == false then return end
            local ch = Players.LocalPlayer.Character
            if not ch then return end
            for _, v in ipairs(ch:GetChildren()) do
                if v:IsA("BasePart") and v.CanCollide then
                    clipped[v] = true
                    v.CanCollide = false
                end
            end
        end)
        Players.LocalPlayer.CharacterAdded:Connect(function()
            TweenController.Cancel()
        end)

        -- [V7] cho bong hong undernuoc biet mover dang giu hay dang di chuyen doc
        function TweenController.IsHolding()
            if not M.target then return true end
            return M.arrived == true
        end
        function TweenController.Create(target, force)
            if not target then return false end
            if not force and (_G.PanicModeActive or (SafeGuard.active and not SafeGuard.moving)) then return false end
            local ok, converted = pcall(function()
                return typeof(target) == "CFrame" and target or ConvertTo(CFrame, target)
            end)
            if not ok or typeof(converted) ~= "CFrame" then return false end
            local targetCF = CFrame.new(converted.Position)
            local _, root, hum = parts()
            if not root then return false end
            local same = M.target and (M.target.Position - targetCF.Position).Magnitude < 8
            if not same then
                if not force and TryPortalShortcut(root, targetCF.Position) then return true end
                if SeaIndex ~= 3 and CaculateDistance(targetCF) > 500 then
                    pcall(function() GetPortal(targetCF) end)
                end
                local SUBMERGED = Vector3.new(11256, -2138.0, 9888)
                if SeaIndex == 3 and CaculateDistance(SUBMERGED, targetCF) < 3500 and CaculateDistance(SUBMERGED) > 3500 then
                    pcall(SubmergedAccessStep)
                    return false
                end
                -- [V7] dang o duoi dao: khong bay len mat nuoc vi task khac (port Trex)
                if SeaIndex == 3
                    and CaculateDistance(SUBMERGED) <= 3500
                    and CaculateDistance(SUBMERGED, targetCF) > 3500 then
                    local lvS = tonumber(ScriptStorage.PlayerData.Level) or 0
                    if lvS >= 2600 and lvS < MaxLevel and CurrentTask ~= "LevelFarm" and CurrentTask ~= "SecretQuest" and CurrentTask ~= "RaceV4Trial" and CurrentTask ~= "ChristmasEvent" then
                        pcall(SetTask, "SubTask", "Dang farm level duoi dao - khong bay len mat nuoc (" .. tostring(CurrentTask) .. ")")
                        if CurrentTask and TaskBan then
                            TaskBan[CurrentTask] = os.clock() + 300
                            if TaskLock then TaskLock.name = nil end
                        end
                        return false
                    end
                end
                _, root, hum = parts()
                if not root then return false end
                M.best = nil
            end
            if hum.Sit then
                hum.Sit = false
                hum:ChangeState(Enum.HumanoidStateType.Jumping)
            end
            if not M.target or (M.target.Position - targetCF.Position).Magnitude > CFG.arrive then
                M.arrived = false
            end
            M.target = targetCF
            if not M.hb then
                M.hb = RunService.Heartbeat:Connect(function(dt)
                    local fine, err = pcall(step, math.clamp(dt, 0.001, 0.05))
                    if not fine then
                        warn("[Move] " .. tostring(err))
                        TweenController.Cancel()
                    end
                end)
            end
            return true
        end
    end
    -- [V7] Giu tai khoan duoi nuoc o dao Submerged: khong cho nhan vat bay len mat nuoc hay chim xuong (port Trex)
    task.spawn(function()
        local RS = game:GetService("RunService")
        local hold
        local function drop()
            if hold then pcall(function() hold:Destroy() end) hold = nil end
        end
        RS.Heartbeat:Connect(function()
            pcall(function()
                if _G.Stop or SeaIndex ~= 3 then return drop() end
                local char = LocalPlayer.Character
                local root = char and char:FindFirstChild("HumanoidRootPart")
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                if not root or not hum or hum.Health <= 0 or CaculateDistance(SUBMERGED_POS) > 3500 then return drop() end
                -- mover dang di chuyen doc thi khong giu de khong chan tween
                if TweenController.IsHolding and not TweenController.IsHolding() then return drop() end
                if not hold or hold.Parent ~= root then
                    drop()
                    hold = Instance.new("BodyVelocity")
                    hold.Name = "_SubHold"
                    hold.MaxForce = Vector3.new(0, 1e9, 0)
                    hold.Velocity = Vector3.new(0, 0, 0)
                    hold.Parent = root
                end
                local v = root.AssemblyLinearVelocity
                if math.abs(v.Y) > 1 then root.AssemblyLinearVelocity = Vector3.new(v.X, 0, v.Z) end
            end)
        end)
    end)
    local W = {}
    local a = game:GetService('Players')
    local h = game:GetService("RunService")
    local h = game:GetService('ReplicatedStorage')
    local X = game:GetService("Workspace")
    local X = game:GetService("VirtualInputManager")
    local X = a.LocalPlayer
    local X = h:WaitForChild('Modules')
    local w = X:WaitForChild("Net")
    local X = w:WaitForChild("RE/RegisterAttack")
    local X = w:WaitForChild('RE/RegisterHit')
    local X = w:WaitForChild('RE/ShootGunEvent')
    local X = h:WaitForChild("Remotes"):WaitForChild('Validator2')
    local h = game.ReplicatedStorage.Modules
    local X = h.Net
    local _, h = X:WaitForChild("RE/RegisterHit"), X:WaitForChild('RE/RegisterAttack')
    local h = {}
    function GetAllBladeHits()
        bladehits = {}
        for _, X in pairs(workspace.Enemies:GetChildren()) do
            if X:FindFirstChild('Humanoid') and X:FindFirstChild('HumanoidRootPart') and X.Humanoid.Health > 0 and (X.HumanoidRootPart.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 65 then
                table.insert(bladehits, X)
            end
        end
        return bladehits
    end
    function Getplayerhit()
        bladehits = {}
        for _, X in pairs(workspace.Characters:GetChildren()) do
            if X.Name ~= game.Players.LocalPlayer.Name and X:FindFirstChild('Humanoid') and X:FindFirstChild('HumanoidRootPart') and X.Humanoid.Health > 0 and (X.HumanoidRootPart.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 65 then
                table.insert(bladehits, X)
            end
        end
        return bladehits
    end
    local X = (Services.ReplicatedStorage.Modules.Net)
    local w = require(X):RemoteEvent("RegisterAttack", true)
    local D = require(X):RemoteEvent("RegisterHit", true)
    function h:Attack()
        local X = {}
        for _, y in pairs(GetAllBladeHits()) do table.insert(X, y) end
        -- [QM-FARM] PHASE3 attack farm chỉ đánh NPC trong workspace.Enemies
        if #X == 0 then return end
        local y = {[1] = nil, [2] = {}, [4] = "078da5141"}
        for _, L in pairs(X) do
            w:FireServer(0)
            if not y[1] then y[1] = L.Head end
            table.insert(y[2], {[1] = L, [2] = L.HumanoidRootPart})
            table.insert(y[2], L)
        end
        D:FireServer(unpack(y))
    end
    task.spawn(function()
        while task.wait(.06) do if _G.FastAttack == os.time() then pcall(function() h:Attack() end) end end
    end)
function W.Attack(target) pcall(function() _G.FastAttack = os.time() end) end
    task.spawn(function()
        local combo = 0
        while true do
            local F = Config and Config.Farm
            task.wait((F and tonumber(F.FruitFastDelay)) or 0.07)
            if _G.FastAttack == os.time() and not (F and F.FruitFastAttack == false) then
                pcall(function()
                    local lp = game.Players.LocalPlayer
                    local char = lp.Character
                    local root = char and char:FindFirstChild("HumanoidRootPart")
                    if not root then return end
                    local tool
                    for _, t in ipairs(char:GetChildren()) do
                        if t:IsA("Tool") and t.ToolTip == "Blox Fruit" then tool = t break end
                    end
                    local remote = tool and tool:FindFirstChild("LeftClickRemote")
                    if not remote then return end
                    local best, bd
                    for _, e in ipairs(workspace.Enemies:GetChildren()) do
                        local eh, er = e:FindFirstChild("Humanoid"), e:FindFirstChild("HumanoidRootPart")
                        if eh and er and eh.Health > 0 then
                            local d = (er.Position - root.Position).Magnitude
                            if d <= 120 and (not bd or d < bd) then best, bd = er, d end
                        end
                    end
                    if not best then return end
                    combo = combo % 3 + 1
                    local dir = (best.Position - root.Position)
                    if dir.Magnitude < 0.1 then dir = Vector3.new(0, 0, 1) end
                    remote:FireServer(dir.Unit, combo)
                    remote:FireServer(dir.Unit, 1)
                end)
            end
        end
    end)
    CombatController = {GRAB = false, GRAB_DISTANCE = SeaIndex == 1 and 250 or 350, MAX_ATTACK_DURATION = 2, MAX_ATTACK_DURATION_2 = 60, LEVITATE_TIME = 0, CurrentIndex = 1}
    getgenv().BringMonster = getgenv().BringMonster or false
    if Config and Config.BringMobs == nil then Config.BringMobs = true end
    PosMon = PosMon or nil
    Mon = Mon or nil
    -- [QM-FARM] PHASE4 Bring duy nhất | MARU BringEnemy (3550) | gắn tại: BringEnemy
    -- [BRING] port BringEnemy của Maru: gom quái cùng tên về một điểm khoá, giữ cụm khi con mục tiêu chết
    BringState = {pulled = {}, last = 0, name = nil, anchor = nil}
    function ReleaseBring()
        for model, st in pairs(BringState.pulled) do
            pcall(function()
                if st.body then st.body:Destroy() end
                if model.Parent and st.hum.Health > 0 then
                    st.hum.WalkSpeed, st.hum.JumpPower = st.speed, st.jump
                    st.root.CanCollide = st.collide
                end
            end)
            BringState.pulled[model] = nil
        end
        BringState.name, BringState.anchor = nil, nil
    end
    BringEnemy = function(mon)
        if not Config.BringMobs or _G.Stop then return ReleaseBring() end
        mon = mon or MonResult
        local enemies = workspace:FindFirstChild("Enemies")
        local monRoot = mon and mon.Parent == enemies and mon:FindFirstChild("HumanoidRootPart")
        local monHum = monRoot and mon:FindFirstChildOfClass("Humanoid")
        if not monHum or monHum.Health <= 0 then return end
        if os.clock() - BringState.last < 0.1 then return end
        BringState.last = os.clock()
        local raid = TaskArbiter and TaskArbiter.RaidActive
        local radius = tonumber(Config.Farm and Config.Farm[raid and "RaidBringRadius" or "BringRadius"]) or 350
        if BringState.name ~= mon.Name or (monRoot.Position - BringState.anchor).Magnitude > radius then
            ReleaseBring()
            BringState.name, BringState.anchor = mon.Name, monRoot.Position
        end
        pcall(function()
            if sethiddenproperty then sethiddenproperty(LocalPlayer, "SimulationRadius", math.huge) end
        end)
        for _, v in ipairs(enemies:GetChildren()) do
            local root, hum = v:FindFirstChild("HumanoidRootPart"), v:FindFirstChildOfClass("Humanoid")
            if v.Name == BringState.name and root and hum and hum.Health > 0 and not v:GetAttribute("IgnoreGrab") then
                local distance = (root.Position - BringState.anchor).Magnitude
                local own = not root.Anchored
                if isnetworkowner then
                    local ok, res = pcall(isnetworkowner, root)
                    if ok then own = res end
                end
                if distance <= radius and own then
                    if not BringState.pulled[v] then
                        local body = Instance.new("BodyVelocity")
                        body.Name, body.MaxForce, body.Velocity, body.Parent = "QMBring", Vector3.new(1e9, 1e9, 1e9), Vector3.zero, root
                        BringState.pulled[v] = {root = root, hum = hum, body = body, speed = hum.WalkSpeed, jump = hum.JumpPower, collide = root.CanCollide}
                    end
                    if distance > 10 then root.CFrame = CFrame.new(BringState.anchor) end
                    root.CanCollide = false
                    hum.WalkSpeed, hum.JumpPower = 0, 0
                end
            end
        end
    end
    task.spawn(function()
        while task.wait(0.5) do
            if os.clock() - BringState.last > 1.5 then ReleaseBring() end
        end
    end)
    LastFound = os.time()
    function CombatController.Grab(mobName)
        if MonResult and (not mobName or mobName == "" or MonResult.Name == tostring(mobName)) then BringEnemy(MonResult) end
    end
    function Sort1(entity) return entity and entity:FindFirstChild("HumanoidRootPart") and math.floor(CaculateDistance(entity.HumanoidRootPart.CFrame)) end
    function CombatController.Search(names)
        local candidates = {}
        local anyFound = false
        for _, entity in pairs(GetMonAsSortedRange()) do
            if table.find(names, entity.Name) and entity:FindFirstChild("Humanoid") and entity.Humanoid.Health > 0 then
                if (entity:GetAttribute('FailureCount') or 0) < 3 then
                    anyFound = true
                    table.insert(candidates, entity)
                end
            end
        end
        table.sort(candidates, function(entity, other) return Sort1(entity) < Sort1(other) end)
        if anyFound then
            local best = candidates[1]
            return best
        end
        for _, npcName in pairs(names) do
            local npc = game.ReplicatedStorage:FindFirstChild(npcName)
            if npc then return npc end
        end
    end
    -- [AXIOM] spin position (kieu kaitun v11): diem bay tren vong tron quanh quai, theo thoi gian that
    function CombatController.SpinPoint(center)
        local F = Config.Farm or {}
        if F.SpinFarm == false then return center + Vector3.new(0, 12, 0) end
        local radius = math.clamp(tonumber(F.SpinRadius) or 30, 0, 42)
        local height = math.clamp(tonumber(F.SpinHeight) or 20, 5, 38)
        local speed = math.clamp(tonumber(F.SpinSpeed) or 220, 0, 540)
        local a = math.rad((os.clock() * speed) % 360)
        return center + Vector3.new(math.cos(a) * radius, height, math.sin(a) * radius)
    end
    function CombatController.Attack(h, X, w, D)
        if ScriptStorage.Tools["Sweet Chalice"] and getsenv(game.ReplicatedStorage.GuideModule)["_G"]['InCombat'] then
            return
        end
        sethiddenproperty(game.Players.LocalPlayer, 'SimulationRadius', math.huge)
        h = type(h) == "string" and {h} or (h or {})
        local L = h[1] -- tên quái để tìm điểm spawn khi chưa có con nào (trước đây L luôn nil)
        for y, L in pairs((h)) do
            local b = tostring(L)
            if b == 'Deandre' or b == "Urban" or b == "Diablo" and (os.time() - (LastFire12 or 0)) > 180 then
                LastFire12 = os.time()
                local q = QuestReader.Gui()
                if not (q.has and string.find(q.text, b, 1, true)) then -- đang có đúng quest elite thì không xin lại
                    Remotes.CommF_:InvokeServer("EliteHunter")
                end
            end
            if X then
                local b = GetMonAsSortedRange()[1]
                local C = b and b:FindFirstChild('HumanoidRootPart') and b.HumanoidRootPart.Position
                if C and CaculateDistance(C) < w then MonResult = b end
            else
                MonResult = CombatController.Search(h)
            end
            if MonResult then
                LastFound = os.time()
                local h, w = 0, os.time()
                SetTask('SubTask', '⚔️ Attacking ' .. tostring(MonResult.Name))
                local w, b = 0, os.time()
                local raidCheckAt = 0
                while task.wait() do
                    if _G.Stop then return end
                    -- [QM-FARM] PHASE3 thoát khi Raid giành quyền / chết / mục tiêu biến mất
                    local me = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                    if not me or me.Health <= 0 then return end
                    if os.clock() >= raidCheckAt then
                        raidCheckAt = os.clock() + 0.5
                        if TaskArbiter and not TaskArbiter.RaidActive and TaskArbiter:InRaid() then return end
                    end
                    if not MonResult.Parent or not MonResult:FindFirstChild("HumanoidRootPart") then break end
                    if ScriptStorage.Tools["Sweet Chalice"] and getsenv(game.ReplicatedStorage.GuideModule)["_G"]["InCombat"] then
                        return
                    end
                    local C = MonResult:FindFirstChild('Humanoid')
                    local p = MonResult:FindFirstChild('HumanoidRootPart')
                    if not C or C.Health <= 0 then
                        if MonResult.Name == "Don Swan" then Storage:Set("SwanDefeated", true) end
                        break
                    end
                    local AURA_RANGE = 60
                    local inAuraRange = CaculateDistance(p.Position) <= AURA_RANGE
                    if SafeGuard.active then return end
                    SafeGuard.Watch(MonResult)
                    local spin = inAuraRange and not (Config.Farm and Config.Farm.SpinFarm == false)
                    local hoverPos = (spin and CombatController.SpinPoint(p.Position) or p.Position + Vector3.new(0, 12, 0))
                        + Vector3.new(0, SafeGuard.Offset(), 0)
                    if spin or not inAuraRange or CaculateDistance(hoverPos) > 12 then
                        TweenController.Create(hoverPos)
                    end
                    if CaculateDistance(p.Position) <= 350 then CombatController.Grab(MonResult.Name) end
                    if inAuraRange then
                        y = D and D()
                        if MonResult.Name ~= "Core" then
                            if ScriptStorage.PlayerData.Level > 100 and w >= CombatController.MAX_ATTACK_DURATION_2 and C.Health - C.MaxHealth == 0 then
                                SetTask('SubTask', 'Hop Server - Mob Health Unchanged ( ' .. C.Health .. ' / ' .. C.MaxHealth .. ')')
                                alert("stuck", "Mob health unchanged")
                                _G.Stop = true
                                if not AxiomHop() then _G.Stop = false end
                            end
                            if h >= CombatController.MAX_ATTACK_DURATION and C.Health - C.MaxHealth == 0 then
                                h = 0
                                local D = MonResult:GetAttribute('OldPosition')
                                if D then
                                    MonResult:SetPrimaryPartCFrame(CFrame.new(D))
                                    MonResult:SetAttribute('IgnoreGrab', true)
                                    MonResult:SetAttribute('FailureCount', (MonResult:GetAttribute("FailureCount") or 0) + 1)
                                    alert('Failed to attack', "Returning to the old posiiton ( #" .. MonResult:GetAttribute("FailureCount") .. " )")
                                    MonResult.HumanoidRootPart.CFrame = (CFrame.new(D))
                                    task.wait()
                                    return
                                end
                            end
                        end
                        if (FarmFruitMastery or math.huge) - os.time() < 3 and math.floor(MonResult.Humanoid.Health / MonResult.Humanoid.MaxHealth * 100) < 30 and not FunctionsHandler.RaidController.Methods.GetCurrentRaidIsland:Call() then
                            TweenController.Create((p.CFrame) + Vector3.new(0, 25, 0))
                            FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call('Blox Fruit')
                            LockAimPositionTo(MonResult.HumanoidRootPart.CFrame.p)
                            local D = {'Z', 'X', "C", 'V'}
                            local y = D[math.random(1, #D)]
                            SendKey(y, .31)
                        else
                            local masteryWp = MasteryPickWeapon and MasteryPickWeapon()
                            if masteryWp and CheckItem(masteryWp) then
                                FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call(masteryWp)
                            elseif _G.SelectWeapon and CheckItem(_G.SelectWeapon) then
                                FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call(_G.SelectWeapon)
                            else
                                FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call(ScriptStorage.ForceToUseSword and 'Sword' or "Melee")
                            end
                        end
                        W:Attack(MonResult)
                        if os.time() ~= b then
                            b = os.time()
                            h = h + 1
                            w = w + 1
                        end
                        if h > 30 and MonResult.Name ~= "Core" then
                            alert("Take more than 30s to attack, canceling")
                            break
                        end
                    end
                end
            elseif not X then
                if (os.time() - LastFound) > 200 then
                    alert('MeyyHub', 'Error while farming, rejoin')
                    AxiomHop()
                    return
                end
                local h = ScriptStorage.MobRegions[L]
                if not h then
                    local X = Services.Workspace.Enemies:FindFirstChild(L) or game.ReplicatedStorage:FindFirstChild(L)
                    h = X and {X:GetPrimaryPartCFrame().p}
                end
                if not h then
                    Report('[ Game data error ] Mob with name ' .. tostring(L) .. ' have no spawn region datas')
                    return
                end
                local X
                if not h[CombatController.CurrentIndex] then CombatController.CurrentIndex = 1 end
                X = h[CombatController.CurrentIndex]
                local _attackTime = os.time()
                TweenController.Create(X + Vector3.new(0, 35, 35))
                if CaculateDistance(X + Vector3.new(0, 35, 35)) < 15 then
                    CombatController.CurrentIndex = CombatController.CurrentIndex + 1
                    if CombatController.CurrentIndex > #h then CombatController.CurrentIndex = 1 end
                end
            end
        end
    end
    LevelFarmTTL = 0
    LastTravel = os.time()
    FunctionsHandler = {Initalized = false}
    print(3000)
    -- [QM-FARM] P0 FunctionsHandler | mẫu kaitun-3tn-2.lua | gắn tại: metatable FunctionsHandler
    setmetatable(FunctionsHandler, {__index = function(h, X)
        local existing = rawget(h, X)
        if existing then return existing end
        return {
            Initalized = false,
            Register = function(enabled)
                if enabled == false then return end
                if rawget(h, X) then warn("[FH] module dang ky trung: " .. tostring(X)) return end
                local module = {CacheListener = {}, RealCache = {}, Methods = {}, Constants = {}, Events = {}, Initalized = true}
                function module.RegisterMethod(self, name, callback)
                    if self.Methods[name] then warn("[FH] ghi de method " .. tostring(X) .. "." .. tostring(name)) end
                    self.Methods[name] = {Name = name, Callback = callback, Call = function(method, ...) return method.Callback(...) end, Events = {}}
                    return true
                end
                function module.SaveConstant(self, name, value)
                    assert(rawget(self.Constants, name) == nil, "constant name was used before: " .. tostring(name))
                    rawset(self.Constants, name, value)
                    return value
                end
                setmetatable(module.Constants, {__newindex = function() error("cannot change constant value!") end})
                function module.Set(self, name, value)
                    self.RealCache[name] = value
                    local listener = self.Events[name]
                    if listener then
                        local ok, err = pcall(listener, name, value)
                        if not ok then warn("[FH] listener " .. tostring(name) .. ": " .. tostring(err)) end
                    end
                    return value
                end
                function module.Get(self, name)
                    local constant = rawget(self.Constants, name)
                    if constant ~= nil then return constant end
                    return self.RealCache[name]
                end
                function module.AddVariableChangeListener(self, name, listener) self.Events[name] = listener end
                function module.Register() warn("[FH] module dang ky trung: " .. tostring(X)) end
                rawset(h, X, module)
            end,
        }
    end})
    function FunctionsHandler.SynchorizeUntilModuleLoaded(h, X)
        local w = os.time()
        while not h.Initalized do
            task.wait()
            local h = os.time() - w
            assert(not (X and h > X), "timed out")
        end
    end
    -- [QM-FARM] PHASE5 QuestReader | MARU Quest.Gui (Main.Quest -> HUD -> Tracked) | gắn tại: GetCurrentClaimQuest, QuestDone, EliteHunter
    QuestReader = {}
    function QuestReader.Visible(node, stop)
        while node and node ~= stop do
            if node:IsA("GuiObject") and not node.Visible then return false end
            if node:IsA("ScreenGui") and not node.Enabled then return false end
            node = node.Parent
        end
        return true
    end
    function QuestReader.Parse(raw)
        local t = string.gsub(raw, "<[^>]+>", "")
        local out = {has = true, text = t}
        local a, b = string.match(t, "%((%d+)%s*/%s*(%d+)%)")
        if not a then a, b = string.match(t, "^%s*(%d+)%s*/%s*(%d+)%s*$") end
        if a then out.cur, out.need = tonumber(a), tonumber(b) end
        local n, mob = string.match(t, "[Dd]efeat%s+(%d+)%s+([^%(]-)%s*%(")
        if not n then n, mob = string.match(t, "[Dd]efeat%s+(%d+)%s+(.-)%s*$") end
        if n then out.defeat, out.mob = tonumber(n), mob end
        return out
    end
    function QuestReader.Gui()
        local ok, result = pcall(function()
            local pg = LocalPlayer:FindFirstChild("PlayerGui")
            local function path(...)
                local node = pg
                for _, name in ipairs({...}) do node = node and node:FindFirstChild(name) end
                return node
            end
            local title = path("Main", "Quest", "Container", "QuestTitle", "Title")
            if title and title.Text ~= "" and QuestReader.Visible(title, pg) then
                local p = QuestReader.Parse(title.Text)
                p.source = "Main.Quest"
                return p
            end
            for _, src in ipairs({{"HUD", path("HUDRoot", "Root", "HUD", "CoreSafeArea", "QuestWindow")}, {"Tracked", path("TrackedQuestFrame")}}) do
                local window = src[2]
                if window and QuestReader.Visible(window, pg) then
                    local first
                    for _, item in ipairs(window:GetDescendants()) do
                        if (item:IsA("TextLabel") or item:IsA("TextButton")) and item.Text ~= "" and QuestReader.Visible(item, pg) then
                            local p = QuestReader.Parse(item.Text)
                            p.source = src[1]
                            if p.defeat or p.cur then return p end
                            first = first or p
                        end
                    end
                    if first then return first end
                end
            end
        end)
        return (ok and result) or {has = false, text = "", source = ""}
    end
    function GetCurrentClaimQuest()
        local q = QuestReader.Gui()
        if not q.has then return false, "" end
        local name = q.mob or q.text
        return (string.gsub(name, "Military ", "Mil. ")), q.text
    end
    FunctionsHandler.LocalPlayerController.Register()
    FunctionsHandler.ExpRedeem:Register()
    FunctionsHandler.LevelFarm:Register()
    FunctionsHandler.Saber:Register()
    FunctionsHandler.Rengoku:Register()
    FunctionsHandler.Yama:Register()
    FunctionsHandler.Tushita:Register()
    FunctionsHandler.SpikeyTrident:Register()
    FunctionsHandler.SharkAchor:Register()
    FunctionsHandler.Pole:Register()
    FunctionsHandler.FoxLamp:Register()
    FunctionsHandler.DarkDagger:Register()
    FunctionsHandler.Canvander:Register()
    FunctionsHandler.BuddySword:Register()
    FunctionsHandler.HallowScythe:Register()
    FunctionsHandler.CursedDualKatana:Register()
    FunctionsHandler.AcidumRifle:Register()
    FunctionsHandler.Kabucha:Register()
    FunctionsHandler.VenomBow:Register()
    FunctionsHandler.SoulGuitar:Register()
    FunctionsHandler.DragonStorm:Register()
    FunctionsHandler.InsictV2:Register()
    FunctionsHandler.RainbowSaviour:Register()
    FunctionsHandler.DarkBladeV2:Register()
    FunctionsHandler.SecondSeaPuzzle:Register()
    FunctionsHandler.ColosseumPuzzle:Register()
    FunctionsHandler.Trevor:Register()
    FunctionsHandler.EvoRace:Register()
    FunctionsHandler.Wenlocktoad:Register()
    FunctionsHandler.DarkBladeV3:Register()
    FunctionsHandler.ThirdSeaPuzzle:Register()
    FunctionsHandler.DojoQuest:Register()
    FunctionsHandler.RaceAwakening:Register()
    FunctionsHandler.PirateRaid:Register()
    FunctionsHandler.SwordBossTask:Register()
    FunctionsHandler.MasteryFarm:Register()
    FunctionsHandler.CakePrinceTask:Register()
    FunctionsHandler.BoneFarm:Register()
    FunctionsHandler.TyrantFarm:Register()
    FunctionsHandler.RaidController:Register()
    FunctionsHandler.AutoRaidIce:Register()
    FunctionsHandler.MeleesController:Register()
    FunctionsHandler.Superhuman:Register()
    FunctionsHandler.DeathStep:Register()
    FunctionsHandler.SharkmanKarate:Register()
    FunctionsHandler.ElectricClaw:Register()
    FunctionsHandler.DragonTalon:Register()
    FunctionsHandler.Godhuman:Register()
    FunctionsHandler.BossesTask:Register()
    FunctionsHandler.SpecialBossesTask:Register()
    FunctionsHandler.CollectDrops:Register()
    FunctionsHandler.CollectBerries:Register()
    FunctionsHandler.UtillyItemsActivitation:Register()
    local V1ToV2 = {
        ["Black Leg"]      = "Death Step",
        ["Electro"]        = "Electric Claw",
        ["Fishman Karate"] = "Sharkman Karate",
        ["Dragon Claw"]    = "Dragon Talon",
    }
    local MeleesActionable = true
    local MeleesRecheckAt = 0
    local ElectroAccepts, ElectroDelivered, FishmanNeedQuest = 0, false, false
    local FishmanSkipUntil, FishmanArrivedAt, FishmanQuestRan = 0, nil, false
    local ElectroWaitStart, ElectroSampleLogged = nil, false
    local MeleesPauseUntil = 0
    local EARLY_V1 = {
        {n = "Black Leg",      beli = 150000},
        {n = "Electro",        beli = 550000},
        {n = "Fishman Karate", beli = 750000},
        {n = "Dragon Claw",    frag = 1500},
        {n = "Superhuman",     beli = 3000000, needMastery = {"Dragon Claw", 300}},
    }
    local EARLY_V2 = {
        {n = "Death Step",      v1 = "Black Leg",      key = "Library Key"},
        {n = "Sharkman Karate", v1 = "Fishman Karate", key = "Water Key"},
        {n = "Electric Claw",   v1 = "Electro"},
        {n = "Dragon Talon",    v1 = "Dragon Claw",    fire = true},
    }
    local EARLY_V2_BELI, EARLY_V2_FRAG, EARLY_V2_LEVEL = 2500000, 5000, 400
    local function MeleeEarlyMode()
        return Config.Melee.BuyWhenEnoughBeli == true
            and (ScriptStorage.PlayerData.Level or 0) < (Config.Melee.StartAtLevel or 3000)
    end
    local EARLY_TEACH_SEAS = {
        ["Death Step"] = {2, 3}, ["Sharkman Karate"] = {2, 3},
        ["Electric Claw"] = {3}, ["Dragon Talon"] = {3},
    }
    local function EarlyReach(name)
        local t = EARLY_TEACH_SEAS[name]
        if not t then return true end
        for _, sn in ipairs(t) do if sn == SeaIndex then return true end end
        return false
    end
    local function SuperhumanReady()
        if (ScriptStorage.PlayerData.Level or 0) < 700 then return false end
        for _, n in ipairs({"Black Leg", "Electro", "Fishman Karate", "Dragon Claw"}) do
            if not OwnsItem(n) or (ScriptStorage.Melees[n] or 0) < 300 then return false end
        end
        return true
    end
    local function MeleeEarlyActionable()
        local beli = ScriptStorage.PlayerData.Beli or 0
        local frag = ScriptStorage.PlayerData.Fragments or 0
        local lv = ScriptStorage.PlayerData.Level or 0
        for _, m in ipairs(EARLY_V1) do
            if not OwnsItem(m.n) then
                local okMastery = true
                if m.needMastery then
                    okMastery = OwnsItem(m.needMastery[1]) and (ScriptStorage.Melees[m.needMastery[1]] or 0) >= m.needMastery[2]
                end
                if m.n == "Superhuman" and not SuperhumanReady() then okMastery = false end
                if okMastery and beli >= (m.beli or 0) and frag >= (m.frag or 0) then return true end
            end
        end
        if lv >= EARLY_V2_LEVEL then
            for _, m in ipairs(EARLY_V2) do
                if not OwnsItem(m.n) and OwnsItem(m.v1) and EarlyReach(m.n)
                    and (ScriptStorage.Melees[m.v1] or 0) >= (Config.Melee.RaidAtV1Mastery or 500) then
                    if m.key and not OwnsItem(m.key) then
                        if SeaIndex == 2 then return true end
                    elseif m.fire and not OwnsItem("Fire Essence") then
                        return true
                    end
                    if beli >= EARLY_V2_BELI and frag >= EARLY_V2_FRAG then return true end
                end
            end
        end
        return false
    end
    FunctionsHandler.MeleesController:RegisterMethod("Refresh", function()
        if TaskArbiter and TaskArbiter:InRaid() then return nil end -- [QM-FARM] P0 Raid guard
        if not Config.Items.AutoFullyMelees or not Config.Melee.AutoBuy then return nil end
        if os.clock() < MeleesPauseUntil then return nil end
        if (ScriptStorage.PlayerData.Level or 0) < (Config.Melee.StartAtLevel or 3000) then
            if not MeleeEarlyMode() then return nil end
            if not MeleeEarlyActionable() then return nil end
            if not MeleesActionable and os.clock() < MeleesRecheckAt then return nil end
            return true
        end
        local allMelees = {"Black Leg", "Electro", "Fishman Karate", "Dragon Claw", "Superhuman", "Death Step", "Sharkman Karate", "Electric Claw", "Dragon Talon", "Godhuman"}
        local hasAll = true
        for _, name in ipairs(allMelees) do
            if not OwnsItem(name) then
                hasAll = false
                break
            end
        end
        if hasAll then
            SetTask('MainTask', 'Auto Full Melee | ✅ Đã có tất cả!')
            return nil
        end
        if not MeleesActionable and os.clock() < MeleesRecheckAt then return nil end
        return true
    end)
    FunctionsHandler.MeleesController:RegisterMethod("Start", function()
        if TaskArbiter and TaskArbiter:InRaid() then return  end -- [QM-FARM] P0 Raid guard
        if not Config.Items.AutoFullyMelees or not Config.Melee.AutoBuy then return end
        local early = MeleeEarlyMode()
        if (ScriptStorage.PlayerData.Level or 0) < (Config.Melee.StartAtLevel or 3000) and not early then return end
        MeleesActionable = true
        local V2_NAMES = {["Death Step"] = "Black Leg", ["Sharkman Karate"] = "Fishman Karate", ["Electric Claw"] = "Electro", ["Dragon Talon"] = "Dragon Claw"}
        local meleeList = {
            {name = "Black Leg", key = "BlackLeg", price = {Beli = 150000}, levelReq = 300},
            {name = "Electro", key = "Electro", price = {Beli = 550000}, levelReq = 300},
            {name = "Fishman Karate", key = "FishmanKarate", price = {Beli = 750000}, levelReq = 300},
            {name = "Dragon Claw", key = "DragonClaw", price = {Fragments = 1500}, levelReq = 300},
            {name = "Superhuman", key = "Superhuman", price = {Beli = 3000000}, levelReq = nil, needMastery = {item = "Dragon Claw", value = 300}},
            {name = "Death Step", key = "DeathStep", price = {Beli = 2500000, Fragments = 5000}, levelReq = 400, needKey = "Library Key"},
            {name = "Sharkman Karate", key = "SharkmanKarate", price = {Beli = 2500000, Fragments = 5000}, levelReq = 400, needKey = "Water Key"},
            {name = "Electric Claw", key = "ElectricClaw", price = {Beli = 2500000, Fragments = 5000}, levelReq = 400},
            {name = "Dragon Talon", key = "DragonTalon", price = {Beli = 2500000, Fragments = 5000}, levelReq = 400, needFireEssence = true},
            {name = "Godhuman", key = "Godhuman", price = {Beli = 5000000, Fragments = 5000}, levelReq = 400, needMaterials = true},
        }
        local MASTERY_GATE_MELEES = {
            {name = "Black Leg",       target = Config.Melee.RaidAtV1Mastery},
            {name = "Electro",         target = Config.Melee.RaidAtV1Mastery},
            {name = "Fishman Karate",  target = Config.Melee.RaidAtV1Mastery},
            {name = "Dragon Claw",     target = Config.Melee.RaidAtV1Mastery},
            {name = "Superhuman",      target = Config.Melee.RaidAtV1Mastery},
            {name = "Death Step",      target = Config.Melee.GodhumanAtV2Mastery},
            {name = "Sharkman Karate", target = Config.Melee.GodhumanAtV2Mastery},
            {name = "Electric Claw",   target = Config.Melee.GodhumanAtV2Mastery},
            {name = "Dragon Talon",    target = Config.Melee.GodhumanAtV2Mastery},
        }
        local function AllMeleesReady()
            for _, m in ipairs(MASTERY_GATE_MELEES) do
                if not OwnsItem(m.name) then return false, m.name .. " (chưa mua)" end
                local mst = ScriptStorage.Melees[m.name] or 0
                if mst < m.target then return false, m.name .. " (" .. mst .. "/" .. m.target .. ")" end
            end
            return true
        end
        local TeacherLocations = {
            ["Water Kung-fu Teacher"] = {
                [1] = CFrame.new(61586.96, 19.58, 987.59),
                [2] = CFrame.new(-4957.68, 35.94, -4665.6),
                [3] = CFrame.new(-5023.91, 371.02, -3191.46),
            },
            ["Mad Scientist"] = {
                [1] = CFrame.new(-5382.79, 12.55, -2148.82),
                [2] = CFrame.new(-4866.16, 33.92, -4767.11),
                [3] = CFrame.new(-4996.06, 313.21, -3201.83),
            },
            ["Dark Step Teacher"] = {
                [1] = CFrame.new(-983.62, 12.44, 3990.46),
                [2] = CFrame.new(-4752.44, 33.92, -4848.04),
                [3] = CFrame.new(-5045.61, 370.01, -3182.31),
            },
            ["Phoeyu, the Reformed"] = {
                [2] = CFrame.new(6356.47, 296.1, -6762.78),
                [3] = CFrame.new(-4999.24, 314.01, -3221.58),
            },
            ["Sharkman Teacher"] = {
                [2] = CFrame.new(-2599.63, 238.19, -10316),
                [3] = CFrame.new(-4971.21, 313.88, -3223.08),
            },
            ["Previous Hero"] = {
                [3] = CFrame.new(-10371.48, 330.76, -10131.42),
            },
            ["Uzoth"] = {
                [3] = CFrame.new(5661.89, 1210.87, 863.17),
            },
            ["Ancient Monk"] = {
                [3] = CFrame.new(-13774.1, 333.73, -9879.91),
            },
        }
        local MeleeTeacher = {
            ["Fishman Karate"]   = "Water Kung-fu Teacher",
            ["Dragon Claw"]      = "Sabi",
            ["Superhuman"]       = "Martial Arts Master",
            ["Electro"]          = "Mad Scientist",
            ["Black Leg"]        = "Dark Step Teacher",
            ["Death Step"]       = "Phoeyu, the Reformed",
            ["Sharkman Karate"]  = "Sharkman Teacher",
            ["Electric Claw"]    = "Previous Hero",
            ["Dragon Talon"]     = "Uzoth",
            ["Godhuman"]         = "Ancient Monk",
        }
        local NPCManagerMod
        pcall(function() NPCManagerMod = require(game:GetService("ReplicatedStorage"):WaitForChild("NPCManager", 2)) end)
        local function DetectTeacherNpc(npcName)
            local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if not hrp then return nil end
            local best, bestD = nil, math.huge
            for _, folder in ipairs({workspace.NPCs, game:GetService("ReplicatedStorage").NPCs}) do
                for _, npc in ipairs(folder:GetChildren()) do
                    local root = npc:FindFirstChild("HumanoidRootPart")
                    if npc.Name == npcName and root
                        and (npc:GetAttribute("NPCLoaded") ~= false) and (npc:GetAttribute("NPCReady") ~= false) then
                        local d = (hrp.Position - root.Position).Magnitude
                        if d < bestD then best, bestD = npc, d end
                    end
                end
            end
            if not best and NPCManagerMod then
                pcall(function()
                    local r = NPCManagerMod.getNPCsByName(npcName)
                    if r and r[1] and r[1]._modelState then best = r[1]._modelState._instance end
                end)
            end
            return best
        end
        local DialogLogged = {}
        local function DialogClickGui(obj)
            local clicked = false
            if firesignal then
                for _, sig in ipairs({"Activated", "MouseButton1Click", "MouseButton1Down", "MouseButton1Up"}) do
                    pcall(function()
                        if obj[sig] then firesignal(obj[sig]); clicked = true end
                    end)
                end
            end
            if not clicked then
                pcall(function()
                    local vim = game:GetService("VirtualInputManager")
                    local inset = game:GetService("GuiService"):GetGuiInset()
                    local pos = obj.AbsolutePosition + obj.AbsoluteSize / 2 + inset
                    vim:SendMouseButtonEvent(pos.X, pos.Y, 0, true, game, 0)
                    task.wait(0.05)
                    vim:SendMouseButtonEvent(pos.X, pos.Y, 0, false, game, 0)
                end)
            end
        end
        local function DialogVisible(obj)
            local cur = obj
            while cur and cur ~= game do
                if cur:IsA("GuiObject") and not cur.Visible then return false end
                if cur:IsA("ScreenGui") and not cur.Enabled then return false end
                cur = cur.Parent
            end
            return true
        end
        local function DialogClick(patterns)
            local pg = LocalPlayer:FindFirstChild("PlayerGui")
            if not pg then return nil end
            local found = {}
            for _, d in ipairs(pg:GetDescendants()) do
                if (d:IsA("TextButton") or d:IsA("TextLabel")) and d.Text and d.Text ~= "" and DialogVisible(d) then
                    local lower = string.lower(d.Text)
                    if lower ~= "" and #lower < 60 then
                        table.insert(found, {obj = d, text = lower})
                    end
                end
            end
            local names = {}
            for _, f in ipairs(found) do
                if string.find(f.text, "talk") or string.find(f.text, "nevermind") or string.find(f.text, "buy")
                    or string.find(f.text, "learn") or string.find(f.text, "yes") or string.find(f.text, "$", 1, true) then
                    table.insert(names, f.text)
                end
            end
            local key = table.concat(names, "|")
            if key ~= "" and not DialogLogged[key] then
                DialogLogged[key] = true
                Report("Dialog options: " .. key)
            end
            for _, pat in ipairs(patterns) do
                for _, f in ipairs(found) do
                    if string.find(f.text, pat, 1, true)
                        and not string.find(f.text, "nevermind", 1, true) and f.text ~= "no" and f.text ~= "cancel" then
                        local target = f.obj
                        local cur = f.obj
                        while cur and cur ~= pg do
                            if cur:IsA("GuiButton") then target = cur break end
                            cur = cur.Parent
                        end
                        DialogClickGui(target)
                        return f.text
                    end
                end
            end
            return nil
        end
        local function DialogInteract(npcName)
            local npc = DetectTeacherNpc(npcName)
            if not npc then return end
            pcall(function()
                for _, d in ipairs(npc:GetDescendants()) do
                    if d:IsA("ProximityPrompt") then
                        if fireproximityprompt then fireproximityprompt(d) end
                    end
                end
            end)
            pcall(function() SendKey(Enum.KeyCode.E, 0.15) end)
        end
        local function DialogBuyFlow(melee)
            local teacher = MeleeTeacher[melee.name]
            if not teacher then return false end
            DialogInteract(teacher)
            task.wait(0.8)
            local buyPats = {"buy", "learn", "purchase", "confirm", "accept", "yes", "talk"}
            local clicked = {}
            for i = 1, 8 do
                if OwnsItem(melee.name) then return true end
                local c = DialogClick(buyPats)
                if c then table.insert(clicked, c) end
                task.wait(0.6)
            end
            if #clicked > 0 then Report("Dialog clicked: " .. table.concat(clicked, " > ")) end
            return OwnsItem(melee.name)
        end
        local function GoToTeacher(meleeName)
            local teacher = MeleeTeacher[meleeName]
            if not teacher then return true end
            local npc = DetectTeacherNpc(teacher)
            if npc and npc:FindFirstChild("HumanoidRootPart") then
                local root = npc.HumanoidRootPart
                if LocalPlayer:DistanceFromCharacter(root.Position) < 8 then return true end
                TweenController.Create(root.CFrame * CFrame.new(0, 4, 4))
                return LocalPlayer:DistanceFromCharacter(root.Position) < 8
            end
            local locs = TeacherLocations[teacher]
            if not locs then return true end
            local cf = locs[SeaIndex]
            if not cf then
                if SeaIndex ~= 3 and not early then
                    Remotes.CommF_:InvokeServer("TravelZou")
                    return false
                end
                return true
            end
            if CaculateDistance(cf) > 10 then
                TweenController.Create(cf)
                return false
            end
            return true
        end
        local function ElectroQuestStep()
            if ElectroDelivered then return false end
            local okS, state = pcall(function() return Remotes.CommF_:InvokeServer("ElectroQuestState") end)
            if not okS or state == nil then return false end
            if state == 4 then
                SetTask('MainTask', 'Auto Full Melee | Electro: giao Lightning Bolt cho Mad Scientist')
                if not GoToTeacher("Electro") then return true end
                local r = Remotes.CommF_:InvokeServer("DeliverLightningBolt")
                Report("DeliverLightningBolt -> " .. tostring(r))
                if r ~= 1 then pcall(function() Remotes.CommF_:InvokeServer("BuyElectro") end) end
                ElectroDelivered = true
                task.wait(1)
                return true
            end
            if state ~= 1 and state ~= 2 then
                if ElectroAccepts >= 4 then return false end
                SetTask('MainTask', 'Auto Full Melee | Electro: nhận quest Lightning Bolt (state=' .. tostring(state) .. ')')
                if not GoToTeacher("Electro") then return true end
                ElectroAccepts = ElectroAccepts + 1
                local r = Remotes.CommF_:InvokeServer("AcceptElectroQuest")
                Report("AcceptElectroQuest -> " .. tostring(r))
                task.wait(1)
                return true
            end
            if SeaIndex ~= 1 then return "skip" end
            if not EnsureSQLoaded() then return "skip" end
            local api = _G.__SQ_API
            local prevAuto = SQSettings["Auto Secret Quest"]
            SQSettings["Auto Secret Quest"] = true
            local hit = false
            pcall(function()
                local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if not hrp then return end
                local CS = game:GetService("CollectionService")
                local best, bestD
                local sample = {}
                for _, part in ipairs(CS:GetTagged("M1HitRegistry")) do
                    if part:IsA("BasePart") and part:IsDescendantOf(workspace) then
                        local nm = string.lower(part:GetFullName())
                        if #sample < 6 then table.insert(sample, part.Name) end
                        if string.find(nm, "cloud", 1, true) or string.find(nm, "storm", 1, true)
                            or string.find(nm, "thunder", 1, true) or string.find(nm, "lightning", 1, true) then
                            local d = (part.Position - hrp.Position).Magnitude
                            if not bestD or d < bestD then best, bestD = part, d end
                        end
                    end
                end
                if not ElectroSampleLogged then
                    ElectroSampleLogged = true
                    Report("M1HitRegistry parts: " .. table.concat(sample, ", "))
                end
                if best then
                    SetTask('MainTask', 'Auto Full Melee | Electro: đập mây tích điện (' .. math.floor(bestD) .. ' studs)')
                    if bestD > 12 then
                        TweenController.Create(best.CFrame * CFrame.new(0, 0, 6))
                    end
                    if api and api.EquipHiddenWeapon then pcall(api.EquipHiddenWeapon, "Melee") end
                    if (best.Position - hrp.Position).Magnitude <= 14 then
                        pcall(api.HitHiddenPart, best)
                    end
                    hit = true
                end
            end)
            if hit then
                ElectroWaitStart = nil
                task.wait(0.15)
                return true
            end
            pcall(function()
                if api and api.GetChargedClouds then api.GetChargedClouds() end
                local clouds = api and api.GetChargedClouds and api.GetChargedClouds()
                if clouds and next(clouds) ~= nil then
                    SetTask('MainTask', 'Auto Full Melee | Electro: đập mây tích điện ở Skylands')
                    hit = api.HitChargedCloud() and true or false
                end
            end)
            if not hit then
                local maxWait = (Config.Melee and Config.Melee.ElectroWaitCloudSeconds) or 120
                ElectroWaitStart = ElectroWaitStart or tick()
                local left = maxWait - (tick() - ElectroWaitStart)
                if left > 0 then
                    SetTask('MainTask', 'Auto Full Melee | Electro: chờ mây tích điện ở Skylands (' .. math.ceil(left) .. 's)')
                    task.wait(0.5)
                    return true
                end
                ElectroWaitStart = nil
                MeleesPauseUntil = os.clock() + 300
                pcall(function() if api and api.HiddenRelease then api.HiddenRelease() end end)
                SQSettings["Auto Secret Quest"] = false
                return "skip"
            end
            ElectroWaitStart = nil
            task.wait(0.2)
            return true
        end
        local function FishmanQuestStep()
            if FishmanQuestRan then return false end
            if SeaIndex ~= 1 then return "skip" end
            if tick() < FishmanSkipUntil then return "skip" end
            if not EnsureSQLoaded() then return "skip" end
            local api = _G.__SQ_API
            local entry
            for _, q in pairs(api.GetHiddenQuests() or {}) do
                if type(q) == "table" and q.Name == "Fishman Karate" then entry = q break end
            end
            if not entry then return "skip" end
            local prevAuto = SQSettings["Auto Secret Quest"]
            SQSettings["Auto Secret Quest"] = true
            SetTask('MainTask', 'Auto Full Melee | Water Kung Fu: làm quest ở Underwater City')
            local moment = api.GetHiddenMoment("Fishman Karate")
            if not moment then
                local arrived = api.HiddenGoToIsland(entry.Island)
                if arrived then
                    FishmanArrivedAt = FishmanArrivedAt or tick()
                    if tick() - FishmanArrivedAt > 8 then
                        FishmanArrivedAt = nil
                        FishmanSkipUntil = tick() + 300
                        pcall(function() api.HiddenRelease() end)
                        SQSettings["Auto Secret Quest"] = prevAuto
                        return "skip"
                    end
                end
                return true
            end
            FishmanArrivedAt = nil
            local okR, msg = pcall(entry.Run, moment)
            Report("FishmanQuest -> " .. tostring(okR and msg or "lỗi"))
            if okR and type(msg) == "string" and string.find(msg, "Water Kung Fu Teacher", 1, true) then
                FishmanQuestRan = true
                pcall(function() api.HiddenRelease() end)
                SQSettings["Auto Secret Quest"] = prevAuto
                return false
            end
            task.wait(0.3)
            return true
        end
        for _, melee in ipairs(meleeList) do repeat
            if _G.Stop then return end
            local bp = OwnsItem(melee.name)
            if not bp then
                if early and melee.name == "Godhuman" then break end
                if early and not EarlyReach(melee.name) then break end
                if early and V2_NAMES[melee.name] then
                    local v1n = V2_NAMES[melee.name]
                    if (ScriptStorage.PlayerData.Level or 0) < EARLY_V2_LEVEL or not OwnsItem(v1n)
                        or (ScriptStorage.Melees[v1n] or 0) < (Config.Melee.RaidAtV1Mastery or 500) then
                        break
                    end
                end
                if melee.name == "Dragon Claw" and (ScriptStorage.PlayerData.Fragments or 0) < 1500 then
                    if early then break end
                    SetTask('MainTask', 'Auto Full Melee | Dragon Claw cần 1500 Fragments — đang farm Raid (' .. (ScriptStorage.PlayerData.Fragments or 0) .. '/1500)')
                    return
                end
                local canBuy = true
                for currency, amount in pairs(melee.price) do
                    local have = (currency == "Beli" and ScriptStorage.PlayerData.Beli) or
                                 (currency == "Fragments" and ScriptStorage.PlayerData.Fragments) or 0
                    if have < amount then canBuy = false end
                end
                if early and not canBuy and not V2_NAMES[melee.name] then break end
                if melee.needKey and not OwnsItem(melee.needKey) then
                    SetTask('MainTask', 'Auto Full Melee | Lấy ' .. melee.needKey .. ' cho ' .. melee.name)
                    if SeaIndex ~= 2 and early then break end
                    if SeaIndex ~= 2 then
                        SetTask('SubTask', 'Qua Sea 2 để lấy ' .. melee.needKey)
                        pcall(function() Remotes.CommF_:InvokeServer("TravelDressrosa") end)
                        task.wait(8)
                        return
                    end
                    if melee.needKey == "Library Key" then
                        local admiral = GetConnectionEnemies("Awakened Ice Admiral")
                        if admiral then
                            CombatController.Attack("Awakened Ice Admiral")
                        else
                            TweenController.Create(CFrame.new(5668.978, 28.52, -6483.352))
                        end
                    elseif melee.needKey == "Water Key" then
                        local tide = GetConnectionEnemies("Tide Keeper")
                        if tide then
                            CombatController.Attack("Tide Keeper")
                        else
                            TweenController.Create(CFrame.new(-3053.981, 237.19, -10145.039))
                        end
                    end
                    return
                end
                if melee.needMastery then
                    local preMastery = ScriptStorage.Melees[melee.needMastery.item] or 0
                    if not OwnsItem(melee.needMastery.item) or preMastery < melee.needMastery.value then
                        if early then break end
                        SetTask('MainTask', 'Auto Full Melee | Cần ' .. melee.needMastery.item .. ' đạt ' .. melee.needMastery.value .. ' mastery trước (hiện ' .. preMastery .. ') để mua ' .. melee.name)
                        return
                    end
                end
                if melee.name == "Superhuman" and not SuperhumanReady() then
                    if early then break end
                    SetTask('MainTask', 'Auto Full Melee | Superhuman cần lv700 + 300 mastery Black Leg/Electro/Fishman/Dragon Claw')
                    return
                end
                if melee.needFireEssence then
                    local hasFireEssence = OwnsItem("Fire Essence")
                    if hasFireEssence then
                        SetTask('MainTask', 'Auto Full Melee | Dùng Fire Essence mua Dragon Talon')
                        FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Fire Essence")
                        task.wait(0.5)
                        Remotes.CommF_:InvokeServer("BuyDragonTalon", true)
                        Remotes.CommF_:InvokeServer("BuyDragonTalon")
                        return
                    end
                    if not OwnsItem(melee.name) then
                        local bonesCount = Remotes.CommF_:InvokeServer("Bones", "Check")
                        if BoneRollStep("Fire Essence", "Auto Full Melee") then return end
                        if not ScriptStorage.Enemies["Reborn Skeleton"] and not ScriptStorage.Enemies["Living Zombie"]
                            and not ScriptStorage.Enemies["Demonic Soul"] and not ScriptStorage.Enemies["Posessed Mummy"] then
                            SetTask('MainTask', 'Auto Full Melee | Di chuyển tới Haunted Castle farm Bones (' .. (bonesCount or 0) .. '/500)')
                            TweenController.Create(HAUNTED_CASTLE_BONES_CF)
                            return
                        end
                        SetTask('MainTask', 'Auto Full Melee | Farm Bones cho Fire Essence (' .. (bonesCount or 0) .. '/500)')
                        CombatController.Attack({'Reborn Skeleton', 'Living Zombie', 'Demonic Soul', 'Posessed Mummy'})
                        return
                    end
                end
                if melee.needMaterials then
                    local ready, reason = AllMeleesReady()
                    if not ready then
                        SetTask('MainTask', 'Auto Full Melee | Godhuman: chưa đủ điều kiện — ' .. (reason or "?"))
                        return
                    end
                    local materials = {
                        {name = "Dragon Scale", need = 10, sea = 3, mobs = {"Dragon Crew Warrior", "Dragon Crew Archer"}},
                        {name = "Fish Tail", need = 20, sea = 3, mobs = {"Fishman Raider", "Fishman Captain"}},
                        {name = "Mystic Droplet", need = 10, sea = 2, mobs = {"Sea Soldier", "Water Fighter"}},
                        {name = "Magma Ore", need = 20, sea = 2, mobs = {"Magma Ninja"}},
                    }
                    for _, mat in ipairs(materials) do
                        local count = ScriptStorage.Backpack[mat.name] and ScriptStorage.Backpack[mat.name].Count or 0
                        if count < mat.need then
                            if SeaIndex ~= mat.sea then
                                Remotes.CommF_:InvokeServer(mat.sea == 2 and "TravelDressrosa" or "TravelZou")
                                return
                            end
                            SetTask('MainTask', 'Auto Full Melee | Godhuman: farm ' .. mat.name .. ' (' .. count .. '/' .. mat.need .. ')')
                            CombatController.Attack(mat.mobs)
                            return
                        end
                    end
                end
                if canBuy then
                    if melee.name == "Electro" then
                        local eq = ElectroQuestStep()
                        if eq == "skip" then
                            MeleesPauseUntil = math.max(MeleesPauseUntil, os.clock() + 20)
                            break
                        elseif eq then
                            return
                        end
                    end
                    if melee.name == "Fishman Karate" and FishmanNeedQuest then
                        local fq = FishmanQuestStep()
                        if fq == "skip" then
                            MeleesPauseUntil = os.clock() + 30
                            break
                        elseif fq then
                            return
                        end
                    end
                    if not GoToTeacher(melee.name) then
                        SetTask('MainTask', 'Auto Full Melee | Di chuyển tới ' .. (MeleeTeacher[melee.name] or "?") .. ' để mua ' .. melee.name)
                        return
                    end
                    SetTask('MainTask', 'Auto Full Melee | Mua ' .. melee.name)
                    local okBuy, resBuy = pcall(function() return Remotes.CommF_:InvokeServer("Buy" .. melee.key) end)
                    Report("BuyMelee " .. melee.name .. " -> " .. tostring(resBuy))
                    task.wait(0.5)
                    if not OwnsItem(melee.name) then
                        pcall(DialogBuyFlow, melee)
                    end
                    if not OwnsItem(melee.name) then
                        BuyMelee(melee.key, true)
                        task.wait(0.3)
                        BuyMelee(melee.key)
                    end
                    local waitEnd = tick() + 5
                    repeat task.wait(0.3) until OwnsItem(melee.name) or tick() > waitEnd
                    if not OwnsItem(melee.name) and melee.name == "Fishman Karate" then FishmanNeedQuest = true end
                    if OwnsItem(melee.name) then
                        SetTask('MainTask', 'Auto Full Melee | ✅ Mua thành công ' .. melee.name)
                    else
                        SetTask('SubTask', 'Auto Full Melee | Đã gửi lệnh mua ' .. melee.name .. ' — kiểm tra lại vòng sau')
                    end
                    return
                else
                    if early then break end
                    SetTask('MainTask', 'Auto Full Melee | Cần farm tiền cho ' .. melee.name)
                    return
                end
            else
                local mastery = ScriptStorage.Melees[melee.name] or 0
                local v2Name = V1ToV2[melee.name]
                if Config.Melee.CheckMasteryAfterBuy and v2Name and not OwnsItem(v2Name) then
                    if mastery < Config.Melee.RaidAtV1Mastery then
                        SetTask('SubTask', melee.name .. ' đang train mastery (' .. mastery .. '/' .. Config.Melee.RaidAtV1Mastery .. ')')
                    else
                        local v2Data = MeleePrices[v2Name]
                        local needFrags = (v2Data and v2Data.Price and v2Data.Price.Fragments) or 5000
                        local needBeli  = (v2Data and v2Data.Price and v2Data.Price.Beli) or 2500000
                        local haveFrags = ScriptStorage.PlayerData.Fragments or 0
                        local haveBeli  = ScriptStorage.PlayerData.Beli or 0
                        if haveFrags < needFrags or haveBeli < needBeli then
                            SetTask('MainTask', string.format(
                                'Auto Full Melee | %s đạt %d mastery — chờ Raid farm Fragments cho %s (F:%d/%d, Beli:%d/%d)',
                                melee.name, mastery, v2Name, haveFrags, needFrags, haveBeli, needBeli
                            ))
                        end
                    end
                end
                local V2_TO_GODHUMAN = {["Death Step"]=true, ["Sharkman Karate"]=true, ["Electric Claw"]=true, ["Dragon Talon"]=true}
                if Config.Melee.CheckMasteryAfterBuy and V2_TO_GODHUMAN[melee.name] and not OwnsItem("Godhuman") then
                    if mastery < Config.Melee.GodhumanAtV2Mastery then
                        SetTask('SubTask', melee.name .. ' đang train mastery (' .. mastery .. '/' .. Config.Melee.GodhumanAtV2Mastery .. ')')
                    end
                end
                SetTask('SubTask', '✅ ' .. melee.name .. ' đã sẵn sàng')
            end
         until true end
        local trulyDone = true
        for _, nm in ipairs({"Black Leg", "Electro", "Fishman Karate", "Dragon Claw", "Superhuman", "Death Step", "Sharkman Karate", "Electric Claw", "Dragon Talon", "Godhuman"}) do
            if not OwnsItem(nm) then trulyDone = false break end
        end
        if trulyDone then
            SetTask('MainTask', 'Auto Full Melee | 🎉 Hoàn thành tất cả!')
        else
            MeleesActionable = false
            MeleesRecheckAt = os.clock() + 5
        end
    end)
    QuestController = {
        CurrentQuest = "",
        CurrentQuestName = "",
        QuestConnection = nil,
    }
    QuestController.Set = function(self, data)
        self.CurrentQuest = (function()
            for i, _ in next, data.Progress do
                return i
            end
        end)()
        self.CurrentQuestName = data.InternalQuestName
    end
    QuestController.Reset = function(self)
        self.CurrentQuest = ""
        self.CurrentQuestName = ""
    end
    local questConnectOk = pcall(function()
        QuestController.QuestConnection = Services.ReplicatedStorage.Remotes.QuestUpdate.OnClientEvent:Connect(function(a2, a3)
            if a2 and typeof(a2) == "table" then
                QuestController:Set(a2)
                return
            end
            QuestController:Reset()
        end)
    end)
    function HasActiveQuestEvent()
        return questConnectOk and QuestController.QuestConnection ~= nil
    end
    function GetActiveQuestName()
        if not HasActiveQuestEvent() then return nil end
        if QuestController.CurrentQuest == "" then return false end
        return QuestController.CurrentQuestName
    end
    local LevelFarmLockQ, LevelFarmLockAt = nil, 0
    local function ManualLevelLookup()
        local MyLevel = ScriptStorage.PlayerData.Level or 0
        local Mon, Qdata, Qname, NameMon = "", 0, "", ""
        local PosQ, PosM = nil, nil
        if SeaIndex == 1 then
            if MyLevel >= 1 and MyLevel <= 9 then
                Mon = "Bandit"; Qdata = 1; Qname = "BanditQuest1"; NameMon = "Bandit"
                PosQ = CFrame.new(1059.37195, 15.4495068, 1550.4231, 0.939700544, 0, -0.341998369, 0, 1, 0, 0.341998369, 0, 0.939700544)
                PosM = CFrame.new(1045.962646484375, 27.00250816345215, 1560.8203125)
            elseif MyLevel >= 10 and MyLevel <= 14 then
                Mon = "Monkey"; Qdata = 1; Qname = "JungleQuest"; NameMon = "Monkey"
                PosQ = CFrame.new(-1598.08911, 35.5501175, 153.377838, 0, 0, 1, 0, 1, 0, -1, 0, 0)
                PosM = CFrame.new(-1448.51806640625, 67.85301208496094, 11.46579647064209)
            elseif MyLevel >= 15 and MyLevel <= 29 then
                Mon = "Gorilla"; Qdata = 2; Qname = "JungleQuest"; NameMon = "Gorilla"
                PosQ = CFrame.new(-1598.08911, 35.5501175, 153.377838, 0, 0, 1, 0, 1, 0, -1, 0, 0)
                PosM = CFrame.new(-1129.8836669921875, 40.46354675296875, -525.4237060546875)
            elseif MyLevel >= 30 and MyLevel <= 39 then
                Mon = "Pirate"; Qdata = 1; Qname = "BuggyQuest1"; NameMon = "Pirate"
                PosQ = CFrame.new(-1141.07483, 4.10001802, 3831.5498, 0.965929627, 0, -0.258804798, 0, 1, 0, 0.258804798, 0, 0.965929627)
                PosM = CFrame.new(-1103.513427734375, 13.752052307128906, 3896.091064453125)
            elseif MyLevel >= 40 and MyLevel <= 59 then
                Mon = "Brute"; Qdata = 2; Qname = "BuggyQuest1"; NameMon = "Brute"
                PosQ = CFrame.new(-1141.07483, 4.10001802, 3831.5498, 0.965929627, 0, -0.258804798, 0, 1, 0, 0.258804798, 0, 0.965929627)
                PosM = CFrame.new(-1140.083740234375, 14.809885025024414, 4322.92138671875)
            elseif MyLevel >= 60 and MyLevel <= 74 then
                Mon = "Desert Bandit"; Qdata = 1; Qname = "DesertQuest"; NameMon = "Desert Bandit"
                PosQ = CFrame.new(894.488647, 5.14000702, 4392.43359, 0.819155693, 0, -0.573571265, 0, 1, 0, 0.573571265, 0, 0.819155693)
                PosM = CFrame.new(924.7998046875, 6.44867467880249, 4481.5859375)
            elseif MyLevel >= 75 and MyLevel <= 89 then
                Mon = "Desert Officer"; Qdata = 2; Qname = "DesertQuest"; NameMon = "Desert Officer"
                PosQ = CFrame.new(894.488647, 5.14000702, 4392.43359, 0.819155693, 0, -0.573571265, 0, 1, 0, 0.573571265, 0, 0.819155693)
                PosM = CFrame.new(1608.2822265625, 8.614224433898926, 4371.00732421875)
            elseif MyLevel >= 90 and MyLevel <= 99 then
                Mon = "Snow Bandit"; Qdata = 1; Qname = "SnowQuest"; NameMon = "Snow Bandit"
                PosQ = CFrame.new(1389.74451, 88.1519318, -1298.90796, -0.342042685, 0, 0.939684391, 0, 1, 0, -0.939684391, 0, -0.342042685)
                PosM = CFrame.new(1354.347900390625, 87.27277374267578, -1393.946533203125)
            elseif MyLevel >= 100 and MyLevel <= 119 then
                Mon = "Snowman"; Qdata = 2; Qname = "SnowQuest"; NameMon = "Snowman"
                PosQ = CFrame.new(1389.74451, 88.1519318, -1298.90796, -0.342042685, 0, 0.939684391, 0, 1, 0, -0.939684391, 0, -0.342042685)
                PosM = CFrame.new(1201.6412353515625, 144.57958984375, -1550.0670166015625)
            elseif MyLevel >= 120 and MyLevel <= 149 then
                Mon = "Chief Petty Officer"; Qdata = 1; Qname = "MarineQuest2"; NameMon = "Chief Petty Officer"
                PosQ = CFrame.new(-5039.58643, 27.3500385, 4324.68018, 0, 0, -1, 0, 1, 0, 1, 0, 0)
                PosM = CFrame.new(-4881.23095703125, 22.65204429626465, 4273.75244140625)
            elseif MyLevel >= 150 and MyLevel <= 174 then
                Mon = "Sky Bandit"; Qdata = 1; Qname = "SkyQuest"; NameMon = "Sky Bandit"
                PosQ = CFrame.new(-4839.53027, 716.368591, -2619.44165, 0.866007268, 0, 0.500031412, 0, 1, 0, -0.500031412, 0, 0.866007268)
                PosM = CFrame.new(-4953.20703125, 295.74420166015625, -2899.22900390625)
            elseif MyLevel >= 175 and MyLevel <= 189 then
                Mon = "Dark Master"; Qdata = 2; Qname = "SkyQuest"; NameMon = "Dark Master"
                PosQ = CFrame.new(-4839.53027, 716.368591, -2619.44165, 0.866007268, 0, 0.500031412, 0, 1, 0, -0.500031412, 0, 0.866007268)
                PosM = CFrame.new(-5259.8447265625, 391.3976745605469, -2229.035400390625)
            elseif MyLevel >= 190 and MyLevel <= 209 then
                Mon = "Prisoner"; Qdata = 1; Qname = "PrisonerQuest"; NameMon = "Prisoner"
                PosQ = CFrame.new(5308.93115, 1.65517521, 475.120514, -0.0894274712, 0, -0.995993316, 0, 1, 0, 0.995993316, 0, -0.0894274712)
                PosM = CFrame.new(5098.9736328125, -0.3204058110713959, 474.2373352050781)
            elseif MyLevel >= 210 and MyLevel <= 249 then
                Mon = "Dangerous Prisoner"; Qdata = 2; Qname = "PrisonerQuest"; NameMon = "Dangerous Prisoner"
                PosQ = CFrame.new(5308.93115, 1.65517521, 475.120514, -0.0894274712, 0, -0.995993316, 0, 1, 0, 0.995993316, 0, -0.0894274712)
                PosM = CFrame.new(5654.5634765625, 15.633401870727539, 866.2991943359375)
            elseif MyLevel >= 250 and MyLevel <= 274 then
                Mon = "Toga Warrior"; Qdata = 1; Qname = "ColosseumQuest"; NameMon = "Toga Warrior"
                PosQ = CFrame.new(-1580.04663, 6.35000277, -2986.47534, -0.515037298, 0, -0.857167721, 0, 1, 0, 0.857167721, 0, -0.515037298)
                PosM = CFrame.new(-1820.21484375, 51.68385696411133, -2740.6650390625)
            elseif MyLevel >= 275 and MyLevel <= 299 then
                Mon = "Gladiator"; Qdata = 2; Qname = "ColosseumQuest"; NameMon = "Gladiator"
                PosQ = CFrame.new(-1580.04663, 6.35000277, -2986.47534, -0.515037298, 0, -0.857167721, 0, 1, 0, 0.857167721, 0, -0.515037298)
                PosM = CFrame.new(-1292.838134765625, 56.380882263183594, -3339.031494140625)
            elseif MyLevel >= 300 and MyLevel <= 324 then
                Mon = "Military Soldier"; Qdata = 1; Qname = "MagmaQuest"; NameMon = "Military Soldier"
                PosQ = CFrame.new(-5313.37012, 10.9500084, 8515.29395, -0.499959469, 0, 0.866048813, 0, 1, 0, -0.866048813, 0, -0.499959469)
                PosM = CFrame.new(-5411.16455078125, 11.081554412841797, 8454.29296875)
            elseif MyLevel >= 325 and MyLevel <= 374 then
                Mon = "Military Spy"; Qdata = 2; Qname = "MagmaQuest"; NameMon = "Military Spy"
                PosQ = CFrame.new(-5313.37012, 10.9500084, 8515.29395, -0.499959469, 0, 0.866048813, 0, 1, 0, -0.866048813, 0, -0.499959469)
                PosM = CFrame.new(-5802.8681640625, 86.26241302490234, 8828.859375)
            elseif MyLevel >= 375 and MyLevel <= 399 then
                Mon = "Fishman Warrior"; Qdata = 1; Qname = "FishmanQuest"; NameMon = "Fishman Warrior"
                PosQ = CFrame.new(61122.65234375, 18.497442245483, 1569.3997802734)
                PosM = CFrame.new(60878.30078125, 18.482830047607422, 1543.7574462890625)
            elseif MyLevel >= 400 and MyLevel <= 449 then
                Mon = "Fishman Commando"; Qdata = 2; Qname = "FishmanQuest"; NameMon = "Fishman Commando"
                PosQ = CFrame.new(61122.65234375, 18.497442245483, 1569.3997802734)
                PosM = CFrame.new(61922.6328125, 18.482830047607422, 1493.934326171875)
            elseif MyLevel >= 450 and MyLevel <= 474 then
                Mon = "God's Guard"; Qdata = 1; Qname = "SkyExp1Quest"; NameMon = "God's Guard"
                PosQ = CFrame.new(-4721.88867, 843.874695, -1949.96643, 0.996191859, 0, -0.0871884301, 0, 1, 0, 0.0871884301, 0, 0.996191859)
                PosM = CFrame.new(-4710.04296875, 845.2769775390625, -1927.3079833984375)
            elseif MyLevel >= 475 and MyLevel <= 524 then
                Mon = "Shanda"; Qdata = 2; Qname = "SkyExp1Quest"; NameMon = "Shanda"
                PosQ = CFrame.new(-7859.09814, 5544.19043, -381.476196, -0.422592998, 0, 0.906319618, 0, 1, 0, -0.906319618, 0, -0.422592998)
                PosM = CFrame.new(-7678.48974609375, 5566.40380859375, -497.2156066894531)
            elseif MyLevel >= 525 and MyLevel <= 549 then
                Mon = "Royal Squad"; Qdata = 1; Qname = "SkyExp2Quest"; NameMon = "Royal Squad"
                PosQ = CFrame.new(-7906.81592, 5634.6626, -1411.99194, 0, 0, -1, 0, 1, 0, 1, 0, 0)
                PosM = CFrame.new(-7624.25244140625, 5658.13330078125, -1467.354248046875)
            elseif MyLevel >= 550 and MyLevel <= 624 then
                Mon = "Royal Soldier"; Qdata = 2; Qname = "SkyExp2Quest"; NameMon = "Royal Soldier"
                PosQ = CFrame.new(-7906.81592, 5634.6626, -1411.99194, 0, 0, -1, 0, 1, 0, 1, 0, 0)
                PosM = CFrame.new(-7836.75341796875, 5645.6640625, -1790.6236572265625)
            elseif MyLevel >= 625 and MyLevel <= 649 then
                Mon = "Galley Pirate"; Qdata = 1; Qname = "FountainQuest"; NameMon = "Galley Pirate"
                PosQ = CFrame.new(5259.81982, 37.3500175, 4050.0293, 0.087131381, 0, 0.996196866, 0, 1, 0, -0.996196866, 0, 0.087131381)
                PosM = CFrame.new(5551.02197265625, 78.90135192871094, 3930.412841796875)
            elseif MyLevel >= 650 then
                Mon = "Galley Captain"; Qdata = 2; Qname = "FountainQuest"; NameMon = "Galley Captain"
                PosQ = CFrame.new(5259.81982, 37.3500175, 4050.0293, 0.087131381, 0, 0.996196866, 0, 1, 0, -0.996196866, 0, 0.087131381)
                PosM = CFrame.new(5441.95166015625, 42.50205993652344, 4950.09375)
            end
        elseif SeaIndex == 2 then
            if MyLevel >= 700 and MyLevel <= 724 then
                Mon = "Raider"; Qdata = 1; Qname = "Area1Quest"; NameMon = "Raider"
                PosQ = CFrame.new(-429.543518, 71.7699966, 1836.18188, -0.22495985, 0, -0.974368095, 0, 1, 0, 0.974368095, 0, -0.22495985)
                PosM = CFrame.new(-728.3267211914062, 52.779319763183594, 2345.7705078125)
            elseif MyLevel >= 725 and MyLevel <= 774 then
                Mon = "Mercenary"; Qdata = 2; Qname = "Area1Quest"; NameMon = "Mercenary"
                PosQ = CFrame.new(-429.543518, 71.7699966, 1836.18188, -0.22495985, 0, -0.974368095, 0, 1, 0, 0.974368095, 0, -0.22495985)
                PosM = CFrame.new(-1004.3244018554688, 80.15886688232422, 1424.619384765625)
            elseif MyLevel >= 775 and MyLevel <= 799 then
                Mon = "Swan Pirate"; Qdata = 1; Qname = "Area2Quest"; NameMon = "Swan Pirate"
                PosQ = CFrame.new(638.43811, 71.769989, 918.282898, 0.139203906, 0, 0.99026376, 0, 1, 0, -0.99026376, 0, 0.139203906)
                PosM = CFrame.new(1068.664306640625, 137.61428833007812, 1322.1060791015625)
            elseif MyLevel >= 800 and MyLevel <= 874 then
                Mon = "Factory Staff"; Qdata = 2; Qname = "Area2Quest"; NameMon = "Factory Staff"
                PosQ = CFrame.new(632.698608, 73.1055908, 918.666321, -0.0319722369, 0, -0.999488771, 0, 1, 0, 0.999488771, 0, -0.0319722369)
                PosM = CFrame.new(73.07867431640625, 81.86344146728516, -27.470672607421875)
            elseif MyLevel >= 875 and MyLevel <= 899 then
                Mon = "Marine Lieutenant"; Qdata = 1; Qname = "MarineQuest3"; NameMon = "Marine Lieutenant"
                PosQ = CFrame.new(-2440.79639, 71.7140732, -3216.06812, 0.866007268, 0, 0.500031412, 0, 1, 0, -0.500031412, 0, 0.866007268)
                PosM = CFrame.new(-2821.372314453125, 75.89727783203125, -3070.089111328125)
            elseif MyLevel >= 900 and MyLevel <= 949 then
                Mon = "Marine Captain"; Qdata = 2; Qname = "MarineQuest3"; NameMon = "Marine Captain"
                PosQ = CFrame.new(-2440.79639, 71.7140732, -3216.06812, 0.866007268, 0, 0.500031412, 0, 1, 0, -0.500031412, 0, 0.866007268)
                PosM = CFrame.new(-1861.2310791015625, 80.17658233642578, -3254.697509765625)
            elseif MyLevel >= 950 and MyLevel <= 974 then
                Mon = "Zombie"; Qdata = 1; Qname = "ZombieQuest"; NameMon = "Zombie"
                PosQ = CFrame.new(-5497.06152, 47.5923004, -795.237061, -0.29242146, 0, -0.95628953, 0, 1, 0, 0.95628953, 0, -0.29242146)
                PosM = CFrame.new(-5657.77685546875, 78.96973419189453, -928.68701171875)
            elseif MyLevel >= 975 and MyLevel <= 999 then
                Mon = "Vampire"; Qdata = 2; Qname = "ZombieQuest"; NameMon = "Vampire"
                PosQ = CFrame.new(-5497.06152, 47.5923004, -795.237061, -0.29242146, 0, -0.95628953, 0, 1, 0, 0.95628953, 0, -0.29242146)
                PosM = CFrame.new(-6037.66796875, 32.18463897705078, -1340.6597900390625)
            elseif MyLevel >= 1000 and MyLevel <= 1049 then
                Mon = "Snow Trooper"; Qdata = 1; Qname = "SnowMountainQuest"; NameMon = "Snow Trooper"
                PosQ = CFrame.new(609.858826, 400.119904, -5372.25928, -0.374604106, 0, 0.92718488, 0, 1, 0, -0.92718488, 0, -0.374604106)
                PosM = CFrame.new(549.1473388671875, 427.3870544433594, -5563.69873046875)
            elseif MyLevel >= 1050 and MyLevel <= 1099 then
                Mon = "Winter Warrior"; Qdata = 2; Qname = "SnowMountainQuest"; NameMon = "Winter Warrior"
                PosQ = CFrame.new(609.858826, 400.119904, -5372.25928, -0.374604106, 0, 0.92718488, 0, 1, 0, -0.92718488, 0, -0.374604106)
                PosM = CFrame.new(1142.7451171875, 475.6398010253906, -5199.41650390625)
            elseif MyLevel >= 1100 and MyLevel <= 1124 then
                Mon = "Lab Subordinate"; Qdata = 1; Qname = "IceSideQuest"; NameMon = "Lab Subordinate"
                PosQ = CFrame.new(-6064.06885, 15.2422857, -4902.97852, 0.453972578, 0, -0.891015649, 0, 1, 0, 0.891015649, 0, 0.453972578)
                PosM = CFrame.new(-5707.4716796875, 15.951709747314453, -4513.39208984375)
            elseif MyLevel >= 1125 and MyLevel <= 1174 then
                Mon = "Horned Warrior"; Qdata = 2; Qname = "IceSideQuest"; NameMon = "Horned Warrior"
                PosQ = CFrame.new(-6064.06885, 15.2422857, -4902.97852, 0.453972578, 0, -0.891015649, 0, 1, 0, 0.891015649, 0, 0.453972578)
                PosM = CFrame.new(-6341.36669921875, 15.951770782470703, -5723.162109375)
            elseif MyLevel >= 1175 and MyLevel <= 1199 then
                Mon = "Magma Ninja"; Qdata = 1; Qname = "FireSideQuest"; NameMon = "Magma Ninja"
                PosQ = CFrame.new(-5428.03174, 15.0622921, -5299.43457, -0.882952213, 0, 0.469463557, 0, 1, 0, -0.469463557, 0, -0.882952213)
                PosM = CFrame.new(-5449.6728515625, 76.65874481201172, -5808.20068359375)
            elseif MyLevel >= 1200 and MyLevel <= 1249 then
                Mon = "Lava Pirate"; Qdata = 2; Qname = "FireSideQuest"; NameMon = "Lava Pirate"
                PosQ = CFrame.new(-5428.03174, 15.0622921, -5299.43457, -0.882952213, 0, 0.469463557, 0, 1, 0, -0.469463557, 0, -0.882952213)
                PosM = CFrame.new(-5213.33154296875, 49.73788070678711, -4701.451171875)
            elseif MyLevel >= 1250 and MyLevel <= 1274 then
                Mon = "Ship Deckhand"; Qdata = 1; Qname = "ShipQuest1"; NameMon = "Ship Deckhand"
                PosQ = CFrame.new(1037.80127, 125.092171, 32911.6016)
                PosM = CFrame.new(1212.0111083984375, 150.79205322265625, 33059.24609375)
            elseif MyLevel >= 1275 and MyLevel <= 1299 then
                Mon = "Ship Engineer"; Qdata = 2; Qname = "ShipQuest1"; NameMon = "Ship Engineer"
                PosQ = CFrame.new(1037.80127, 125.092171, 32911.6016)
                PosM = CFrame.new(919.4786376953125, 43.54401397705078, 32779.96875)
            elseif MyLevel >= 1300 and MyLevel <= 1324 then
                Mon = "Ship Steward"; Qdata = 1; Qname = "ShipQuest2"; NameMon = "Ship Steward"
                PosQ = CFrame.new(968.80957, 125.092171, 33244.125)
                PosM = CFrame.new(919.4385375976562, 129.55599975585938, 33436.03515625)
            elseif MyLevel >= 1325 and MyLevel <= 1349 then
                Mon = "Ship Officer"; Qdata = 2; Qname = "ShipQuest2"; NameMon = "Ship Officer"
                PosQ = CFrame.new(968.80957, 125.092171, 33244.125)
                PosM = CFrame.new(1036.0179443359375, 181.4390411376953, 33315.7265625)
            elseif MyLevel >= 1350 and MyLevel <= 1374 then
                Mon = "Arctic Warrior"; Qdata = 1; Qname = "FrostQuest"; NameMon = "Arctic Warrior"
                PosQ = CFrame.new(5667.6582, 26.7997818, -6486.08984, -0.933587909, 0, -0.358349502, 0, 1, 0, 0.358349502, 0, -0.933587909)
                PosM = CFrame.new(5966.24609375, 62.97002029418945, -6179.3828125)
            elseif MyLevel >= 1375 and MyLevel <= 1424 then
                Mon = "Snow Lurker"; Qdata = 2; Qname = "FrostQuest"; NameMon = "Snow Lurker"
                PosQ = CFrame.new(5667.6582, 26.7997818, -6486.08984, -0.933587909, 0, -0.358349502, 0, 1, 0, 0.358349502, 0, -0.933587909)
                PosM = CFrame.new(5407.07373046875, 69.19437408447266, -6880.88037109375)
            elseif MyLevel >= 1425 and MyLevel <= 1449 then
                Mon = "Sea Soldier"; Qdata = 1; Qname = "ForgottenQuest"; NameMon = "Sea Soldier"
                PosQ = CFrame.new(-3054.44458, 235.544281, -10142.8193, 0.990270376, 0, -0.13915664, 0, 1, 0, 0.13915664, 0, 0.990270376)
                PosM = CFrame.new(-3028.2236328125, 64.67451477050781, -9775.4267578125)
            elseif MyLevel >= 1450 then
                Mon = "Water Fighter"; Qdata = 2; Qname = "ForgottenQuest"; NameMon = "Water Fighter"
                PosQ = CFrame.new(-3054, 240, -10146)
                PosM = CFrame.new(-3291, 252, -10501)
            end
        elseif SeaIndex == 3 then
            if MyLevel >= 1500 and MyLevel <= 1524 then
                Mon = "Pirate Millionaire"; Qdata = 1; Qname = "PiratePortQuest"; NameMon = "Pirate Millionaire"
                PosQ = CFrame.new(-290.074677, 42.9034653, 5581.58984, 0.965929627, -0, -0.258804798, 0, 1, -0, 0.258804798, 0, 0.965929627)
                PosM = CFrame.new(-245.9963836669922, 47.30615234375, 5584.1005859375)
            elseif MyLevel >= 1525 and MyLevel <= 1574 then
                Mon = "Pistol Billionaire"; Qdata = 2; Qname = "PiratePortQuest"; NameMon = "Pistol Billionaire"
                PosQ = CFrame.new(-290.074677, 42.9034653, 5581.58984, 0.965929627, -0, -0.258804798, 0, 1, -0, 0.258804798, 0, 0.965929627)
                PosM = CFrame.new(-187.3301544189453, 86.23987579345703, 6013.513671875)
            elseif MyLevel >= 1575 and MyLevel <= 1599 then
                Mon = "Dragon Crew Warrior"; Qdata = 1; Qname = "DragonCrewQuest"; NameMon = "Dragon Crew Warrior"
                PosQ = CFrame.new(6738.96142578125, 127.81645965576172, -713.511474609375)
                PosM = CFrame.new(6920.71435546875, 56.15597152709961, -942.5044555664062)
            elseif MyLevel >= 1600 and MyLevel <= 1624 then
                Mon = "Dragon Crew Archer"; Qdata = 2; Qname = "DragonCrewQuest"; NameMon = "Dragon Crew Archer"
                PosQ = CFrame.new(6738.96142578125, 127.81645965576172, -713.511474609375)
                PosM = CFrame.new(6817.91259765625, 484.804443359375, 513.4141235351562)
            elseif MyLevel >= 1625 and MyLevel <= 1649 then
                Mon = "Hydra Enforcer"; Qdata = 1; Qname = "VenomCrewQuest"; NameMon = "Hydra Enforcer"
                PosQ = CFrame.new(5213.8740234375, 1004.5042724609375, 758.6944580078125)
                PosM = CFrame.new(4584.69287109375, 1002.6435546875, 705.7958984375)
            elseif MyLevel >= 1650 and MyLevel <= 1699 then
                Mon = "Venomous Assailant"; Qdata = 2; Qname = "VenomCrewQuest"; NameMon = "Venomous Assailant"
                PosQ = CFrame.new(5213.8740234375, 1004.5042724609375, 758.6944580078125)
                PosM = CFrame.new(4638.78564453125, 1078.94091796875, 881.8002319335938)
            elseif MyLevel >= 1700 and MyLevel <= 1724 then
                Mon = "Marine Commodore"; Qdata = 1; Qname = "MarineTreeIsland"; NameMon = "Marine Commodore"
                PosQ = CFrame.new(2180.54126, 27.8156815, -6741.5498, -0.965929747, 0, 0.258804798, 0, 1, 0, -0.258804798, 0, -0.965929747)
                PosM = CFrame.new(2286.0078125, 73.13391876220703, -7159.80908203125)
            elseif MyLevel >= 1725 and MyLevel <= 1774 then
                Mon = "Marine Rear Admiral"; Qdata = 2; Qname = "MarineTreeIsland"; NameMon = "Marine Rear Admiral"
                PosQ = CFrame.new(2179.98828125, 28.731239318848, -6740.0551757813)
                PosM = CFrame.new(3656.773681640625, 160.52406311035156, -7001.5986328125)
            elseif MyLevel >= 1775 and MyLevel <= 1799 then
                Mon = "Fishman Raider"; Qdata = 2; Qname = "DeepForestIsland3"; NameMon = "Fishman Raider"
                PosQ = CFrame.new(3142.67822, 108.42981, 7482.37988, 0.34205412, 0, 0.939680243, 0, 1, 0, -0.939680243, 0, 0.34205412)
                PosM = CFrame.new(-10407.5263671875, 331.76263427734375, -8368.5166015625)
            elseif MyLevel >= 1800 and MyLevel <= 1824 then
                Mon = "Fishman Captain"; Qdata = 1; Qname = "DeepForestIsland3"; NameMon = "Fishman Captain"
                PosQ = CFrame.new(-10581.6563, 330.872955, -8761.18652, -0.882952213, 0, 0.469463557, 0, 1, 0, -0.469463557, 0, -0.882952213)
                PosM = CFrame.new(-10994.701171875, 352.38140869140625, -9002.1103515625)
            elseif MyLevel >= 1825 and MyLevel <= 1849 then
                Mon = "Forest Pirate"; Qdata = 2; Qname = "DeepForestIsland"; NameMon = "Forest Pirate"
                PosQ = CFrame.new(-13234.04, 331.488495, -7625.40137, 0.707134247, -0, -0.707079291, 0, 1, -0, 0.707079291, 0, 0.707134247)
                PosM = CFrame.new(-13274.478515625, 332.3781433105469, -7769.58056640625)
            elseif MyLevel >= 1850 and MyLevel <= 1899 then
                Mon = "Forest Pirate"; Qdata = 1; Qname = "DeepForestIsland"; NameMon = "Forest Pirate"
                PosQ = CFrame.new(-13234.04, 331.488495, -7625.40137, 0.707134247, -0, -0.707079291, 0, 1, -0, 0.707079291, 0, 0.707134247)
                PosM = CFrame.new(-13680.607421875, 501.08154296875, -6991.189453125)
            elseif MyLevel >= 1900 and MyLevel <= 1924 then
                Mon = "Jungle Pirate"; Qdata = 2; Qname = "DeepForestIsland"; NameMon = "Jungle Pirate"
                PosQ = CFrame.new(-12680.3818, 389.971039, -9902.01953, -0.0871315002, 0, 0.996196866, 0, 1, 0, -0.996196866, 0, -0.0871315002)
                PosM = CFrame.new(-12256.16015625, 331.73828125, -10485.8369140625)
            elseif MyLevel >= 1925 and MyLevel <= 1974 then
                Mon = "Musketeer Pirate"; Qdata = 2; Qname = "DeepForestIsland2"; NameMon = "Musketeer Pirate"
                PosQ = CFrame.new(-12680.3818, 389.971039, -9902.01953, -0.0871315002, 0, 0.996196866, 0, 1, 0, -0.996196866, 0, -0.0871315002)
                PosM = CFrame.new(-13457.904296875, 391.545654296875, -9859.177734375)
            elseif MyLevel >= 1975 and MyLevel <= 1999 then
                Mon = "Reborn Skeleton"; Qdata = 1; Qname = "HauntedQuest1"; NameMon = "Reborn Skeleton"
                PosQ = CFrame.new(-9479.2168, 141.215088, 5566.09277, 0, 0, 1, 0, 1, -0, -1, 0, 0)
                PosM = CFrame.new(-8763.7236328125, 165.72299194335938, 6159.86181640625)
            elseif MyLevel >= 2000 and MyLevel <= 2024 then
                Mon = "Living Zombie"; Qdata = 2; Qname = "HauntedQuest1"; NameMon = "Living Zombie"
                PosQ = CFrame.new(-9479.2168, 141.215088, 5566.09277, 0, 0, 1, 0, 1, -0, -1, 0, 0)
                PosM = CFrame.new(-10144.1318359375, 138.62667846679688, 5838.0888671875)
            elseif MyLevel >= 2025 and MyLevel <= 2049 then
                Mon = "Demonic Soul"; Qdata = 1; Qname = "HauntedQuest2"; NameMon = "Demonic Soul"
                PosQ = CFrame.new(-9516.99316, 172.017181, 6078.46533, 0, 0, -1, 0, 1, 0, 1, 0, 0)
                PosM = CFrame.new(-9505.8720703125, 172.10482788085938, 6158.9931640625)
            elseif MyLevel >= 2050 and MyLevel <= 2074 then
                Mon = "Posessed Mummy"; Qdata = 2; Qname = "HauntedQuest2"; NameMon = "Posessed Mummy"
                PosQ = CFrame.new(-9516.99316, 172.017181, 6078.46533, 0, 0, -1, 0, 1, 0, 1, 0, 0)
                PosM = CFrame.new(-9582.0224609375, 6.251527309417725, 6205.478515625)
            elseif MyLevel >= 2075 and MyLevel <= 2099 then
                Mon = "Peanut Scout"; Qdata = 1; Qname = "NutsIslandQuest"; NameMon = "Peanut Scout"
                PosQ = CFrame.new(-2104.3908691406, 38.104167938232, -10194.21875, 0, 0, -1, 0, 1, 0, 1, 0, 0)
                PosM = CFrame.new(-2143.241943359375, 47.72198486328125, -10029.9951171875)
            elseif MyLevel >= 2100 and MyLevel <= 2124 then
                Mon = "Peanut President"; Qdata = 1; Qname = "NutsIslandQuest"; NameMon = "Peanut President"
                PosQ = CFrame.new(-2104.3908691406, 38.104167938232, -10194.21875, 0, 0, -1, 0, 1, 0, 1, 0, 0)
                PosM = CFrame.new(-1859.35400390625, 38.10316848754883, -10422.4296875)
            elseif MyLevel >= 2125 and MyLevel <= 2149 then
                Mon = "Ice Cream Chef"; Qdata = 1; Qname = "IceCreamIslandQuest"; NameMon = "Ice Cream Chef"
                PosQ = CFrame.new(-820.64825439453, 65.819526672363, -10965.795898438, 0, 0, -1, 0, 1, 0, 1, 0, 0)
                PosM = CFrame.new(-872.24658203125, 65.81957244873047, -10919.95703125)
            elseif MyLevel >= 2150 and MyLevel <= 2199 then
                Mon = "Ice Cream Commander"; Qdata = 2; Qname = "IceCreamIslandQuest"; NameMon = "Ice Cream Commander"
                PosQ = CFrame.new(-820.64825439453, 65.819526672363, -10965.795898438, 0, 0, -1, 0, 1, 0, 1, 0, 0)
                PosM = CFrame.new(-558.06103515625, 112.04895782470703, -11290.7744140625)
            elseif MyLevel >= 2200 and MyLevel <= 2224 then
                Mon = "Cookie Crafter"; Qdata = 1; Qname = "CakeQuest1"; NameMon = "Cookie Crafter"
                PosQ = CFrame.new(-2021.32007, 37.7982254, -12028.7295, 0.957576931, -8.80302053e-08, 0.288177818, 6.9301187e-08, 1, 7.51931211e-08, -0.288177818, -5.2032135e-08, 0.957576931)
                PosM = CFrame.new(-2374.13671875, 37.79826354980469, -12125.30859375)
            elseif MyLevel >= 2225 and MyLevel <= 2249 then
                Mon = "Cake Guard"; Qdata = 2; Qname = "CakeQuest1"; NameMon = "Cake Guard"
                PosQ = CFrame.new(-2021.32007, 37.7982254, -12028.7295, 0.957576931, -8.80302053e-08, 0.288177818, 6.9301187e-08, 1, 7.51931211e-08, -0.288177818, -5.2032135e-08, 0.957576931)
                PosM = CFrame.new(-1598.3070068359375, 43.773197174072266, -12244.5810546875)
            elseif MyLevel >= 2250 and MyLevel <= 2274 then
                Mon = "Baking Staff"; Qdata = 1; Qname = "CakeQuest2"; NameMon = "Baking Staff"
                PosQ = CFrame.new(-1927.91602, 37.7981339, -12842.5391, -0.96804446, 4.22142143e-08, 0.250778586, 4.74911062e-08, 1, 1.49904711e-08, -0.250778586, 2.64211941e-08, -0.96804446)
                PosM = CFrame.new(-1887.8099365234375, 77.6185073852539, -12998.3505859375)
            elseif MyLevel >= 2275 and MyLevel <= 2299 then
                Mon = "Head Baker"; Qdata = 2; Qname = "CakeQuest2"; NameMon = "Head Baker"
                PosQ = CFrame.new(-1927.91602, 37.7981339, -12842.5391, -0.96804446, 4.22142143e-08, 0.250778586, 4.74911062e-08, 1, 1.49904711e-08, -0.250778586, 2.64211941e-08, -0.96804446)
                PosM = CFrame.new(-2216.188232421875, 82.884521484375, -12869.2939453125)
            elseif MyLevel >= 2300 and MyLevel <= 2324 then
                Mon = "Cocoa Warrior"; Qdata = 1; Qname = "ChocQuest1"; NameMon = "Cocoa Warrior"
                PosQ = CFrame.new(233.22836303710938, 29.876001358032227, -12201.2333984375)
                PosM = CFrame.new(-21.55328369140625, 80.57499694824219, -12352.3876953125)
            elseif MyLevel >= 2325 and MyLevel <= 2349 then
                Mon = "Chocolate Bar Battler"; Qdata = 2; Qname = "ChocQuest1"; NameMon = "Chocolate Bar Battler"
                PosQ = CFrame.new(233.22836303710938, 29.876001358032227, -12201.2333984375)
                PosM = CFrame.new(582.590576171875, 77.18809509277344, -12463.162109375)
            elseif MyLevel >= 2350 and MyLevel <= 2374 then
                Mon = "Sweet Thief"; Qdata = 1; Qname = "ChocQuest2"; NameMon = "Sweet Thief"
                PosQ = CFrame.new(150.5066375732422, 30.693693161010742, -12774.5029296875)
                PosM = CFrame.new(165.1884765625, 76.05885314941406, -12600.8369140625)
            elseif MyLevel >= 2375 and MyLevel <= 2399 then
                Mon = "Candy Rebel"; Qdata = 2; Qname = "ChocQuest2"; NameMon = "Candy Rebel"
                PosQ = CFrame.new(150.5066375732422, 30.693693161010742, -12774.5029296875)
                PosM = CFrame.new(134.86563110351562, 77.2476806640625, -12876.5478515625)
            elseif MyLevel >= 2400 and MyLevel <= 2424 then
                Mon = "Candy Pirate"; Qdata = 1; Qname = "CandyQuest1"; NameMon = "Candy Pirate"
                PosQ = CFrame.new(-1150.0400390625, 20.378934860229492, -14446.3349609375)
                PosM = CFrame.new(-1310.5003662109375, 26.016523361206055, -14562.404296875)
            elseif MyLevel >= 2425 and MyLevel <= 2449 then
                Mon = "Snow Demon"; Qdata = 2; Qname = "CandyQuest1"; NameMon = "Snow Demon"
                PosQ = CFrame.new(-1150.0400390625, 20.378934860229492, -14446.3349609375)
                PosM = CFrame.new(-880.2006225585938, 71.24776458740234, -14538.609375)
            elseif MyLevel >= 2450 and MyLevel <= 2474 then
                Mon = "Isle Outlaw"; Qdata = 1; Qname = "TikiQuest1"; NameMon = "Isle Outlaw"
                PosQ = CFrame.new(-16547.748046875, 61.13533401489258, -173.41360473632812)
                PosM = CFrame.new(-16442.814453125, 116.13899993896484, -264.4637756347656)
            elseif MyLevel >= 2475 and MyLevel <= 2499 then
                Mon = "Island Boy"; Qdata = 2; Qname = "TikiQuest1"; NameMon = "Island Boy"
                PosQ = CFrame.new(-16547.748046875, 61.13533401489258, -173.41360473632812)
                PosM = CFrame.new(-16901.26171875, 84.06756591796875, -192.88906860351562)
            elseif MyLevel >= 2500 and MyLevel <= 2524 then
                Mon = "Sun-kissed Warrior"; Qdata = 1; Qname = "TikiQuest2"; NameMon = "Sun-kissed Warrior"
                PosQ = CFrame.new(-16539.078125, 55.68632888793945, 1051.5738525390625)
                local reg = ScriptStorage.MobRegions["Sun-kissed Warrior"]
                PosM = (reg and reg[1]) or CFrame.new(-16641.6796875, 235.7825469970703, 1031.282958984375)
            elseif MyLevel >= 2525 and MyLevel <= 2549 then
                Mon = "Isle Champion"; Qdata = 2; Qname = "TikiQuest2"; NameMon = "Isle Champion"
                PosQ = CFrame.new(-16539.078125, 55.68632888793945, 1051.5738525390625)
                PosM = CFrame.new(-16641.6796875, 235.7825469970703, 1031.282958984375)
            elseif MyLevel >= 2550 and MyLevel <= 2574 then
                Mon = "Serpent Hunter"; Qdata = 1; Qname = "TikiQuest3"; NameMon = "Serpent Hunter"
                PosQ = CFrame.new(-16665.1914, 104.596405, 1579.69434)
                local reg = ScriptStorage.MobRegions["Serpent Hunter"]
                PosM = (reg and reg[1]) or CFrame.new(-16887.7305, 113.074638, 1629.97778)
            elseif MyLevel >= 2575 and MyLevel <= 2599 then
                Mon = "Skull Slayer"; Qdata = 2; Qname = "TikiQuest3"; NameMon = "Skull Slayer"
                PosQ = CFrame.new(-16665.1914, 104.596405, 1579.69434, 0.951068401, -0, -0.308980465, 0, 1, -0, 0.308980465, 0, 0.951068401)
                PosM = CFrame.new(-16887.7305, 113.074638, 1629.97778, -0.559032857, 1.2313353e-08, -0.829145491, 1.05618814e-09, 1, 1.41385428e-08, 0.829145491, 7.02817626e-09, -0.559032857)
            elseif MyLevel >= 2600 and MyLevel <= 2624 then
                Mon = "Reef Bandit"; Qdata = 1; Qname = "SubmergedQuest1"; NameMon = "Reef Bandit"
                PosQ = CFrame.new(10778.875, -2087.72437, 9265.18359, 0.934615612, -9.33109447e-08, -0.355659455, 9.17655143e-08, 1, -2.12154276e-08, 0.355659455, -1.28090019e-08, 0.934615612)
                PosM = CFrame.new(11019.1318, -2146.06812, 9342.3916, -0.719955266, -1.74275385e-08, 0.69402045, 5.76556367e-08, 1, 8.49211546e-08, -0.69402045, 1.01153624e-07, -0.719955266)
            elseif MyLevel >= 2625 and MyLevel <= 2649 then
                Mon = "Coral Pirate"; Qdata = 2; Qname = "SubmergedQuest1"; NameMon = "Coral Pirate"
                PosQ = CFrame.new(10778.875, -2087.72437, 9265.18359, 0.934615612, -9.33109447e-08, -0.355659455, 9.17655143e-08, 1, -2.12154276e-08, 0.355659455, -1.28090019e-08, 0.934615612)
                PosM = CFrame.new(10808.6006, -2030.36145, 9364.2334, -0.775185347, -0.0359364748, 0.6307109, 0.0615428537, 0.989336014, 0.132010356, -0.628728986, 0.141148239, -0.764707148)
            elseif MyLevel >= 2650 and MyLevel <= 2674 then
                Mon = "Sea Chanter"; Qdata = 1; Qname = "SubmergedQuest2"; NameMon = "Sea Chanter"
                PosQ = CFrame.new(10880.6855, -2086.20044, 10032.624, -0.321384728, 9.87648434e-08, -0.946948707, 7.13271007e-08, 1, 8.00902953e-08, 0.946948707, -4.18033075e-08, -0.321384728)
                PosM = CFrame.new(10671.2715, -2057.59155, 10047.2588)
            elseif MyLevel >= 2675 and MyLevel <= 2699 then
                Mon = "Ocean Prophet"; Qdata = 2; Qname = "SubmergedQuest2"; NameMon = "Ocean Prophet"
                PosQ = CFrame.new(10880.6855, -2086.20044, 10032.624, -0.321384728, 9.87648434e-08, -0.946948707, 7.13271007e-08, 1, 8.00902953e-08, 0.946948707, -4.18033075e-08, -0.321384728)
                PosM = CFrame.new(11008.5195, -2007.72839, 10223.0791, -0.688615739, 2.33523378e-09, -0.725126445, 2.99292546e-09, 1, 3.78221315e-10, 0.725126445, -1.90980032e-09, -0.688615739)
            elseif MyLevel >= 2700 and MyLevel <= 2724 then
                Mon = "High Disciple"; Qdata = 1; Qname = "SubmergedQuest3"; NameMon = "High Disciple"
                PosQ = CFrame.new(9640.08789, -1992.44507, 9613.65234, -0.957327187, 4.11991223e-08, 0.289006323, 1.5775445e-08, 1, -9.02985846e-08, -0.289006323, -8.18860855e-08, -0.957327187)
                PosM = CFrame.new(9750.41602, -1966.93884, 9753.36035, -0.749824047, 5.57797613e-08, -0.661637306, 2.03500754e-08, 1, 6.1243199e-08, 0.661637306, 3.24572511e-08, -0.749824047)
            elseif MyLevel >= 2725 then
                Mon = "Grand Devotee"; Qdata = 2; Qname = "SubmergedQuest3"; NameMon = "Grand Devotee"
                PosQ = CFrame.new(9640.08789, -1992.44507, 9613.65234, -0.957327187, 4.11991223e-08, 0.289006323, 1.5775445e-08, 1, -9.02985846e-08, -0.289006323, -8.18860855e-08, -0.957327187)
                PosM = CFrame.new(9611.70508, -1993.47119, 9882.68848, -0.591375351, 4.14332426e-08, -0.806396425, 4.73774868e-08, 1, 1.66361875e-08, 0.806396425, -2.83668058e-08, -0.591375351)
            end
        end
        if Mon == "" or not PosM then return nil end
        return {Mon = Mon, Qdata = Qdata, Qname = Qname, NameMon = NameMon, PosQ = PosQ, PosM = PosM}
    end
    task.spawn(function()
        while true do
            pcall(function()
                local gg = {}
                for _, container in next, {LocalPlayer.Backpack, LocalPlayer.Character} do
                    if container then
                        for _, v in next, container:GetChildren() do
                            if v.Name:find("Fruit") and v:IsA("Tool") then
                                local ori = v:GetAttribute("OriginalName") or v.Name
                                if not table.find(ScriptStorage.IgnoreStoreFruits, v.Name)
                                and not table.find(ScriptStorage.IgnoreStoreFruits, ori) then
                                    table.insert(gg, {tool = v, ori = ori})
                                end
                            end
                        end
                    end
                end
                if #gg > 0 then
                    local sf = {}
                    local ok, inv = pcall(function()
                        return Remotes.CommF_:InvokeServer("getInventoryFruits")
                    end)
                    if ok and type(inv) == "table" then
                        for _, _v in pairs(inv) do
                            if type(_v) == "table" and _v.Name then
                                sf[_v.Name] = true
                            end
                        end
                    end
                    for _, v in pairs(gg) do
                        if not sf[v.ori] then
                            pcall(function()
                                Remotes.CommF_:InvokeServer("StoreFruit", v.ori, v.tool)
                            end)
                            sf[v.ori] = true
                        end
                    end
                end
            end)
            pcall(function()
                Remotes.CommF_:InvokeServer("Cousin", "DLCBoxData")
            end)
            task.wait(1)
        end
    end)
    task.spawn(function()
        while task.wait(30) do
            pcall(function()
                if not Config.Items.AutoRandomFruit then return end
                local ok, inventoryFruits = pcall(function()
                    return Remotes.CommF_:InvokeServer("getInventoryFruits")
                end)
                if not ok or type(inventoryFruits) ~= "table" then return end
                local names = {}
                for _, fruitData in pairs(inventoryFruits) do
                    if fruitData and fruitData.Name then
                        table.insert(names, fruitData.Name)
                    end
                end
                if #names == 0 then return end
                local picked = names[math.random(1, #names)]
                table.insert(ScriptStorage.IgnoreStoreFruits, picked)
                Remotes.CommF_:InvokeServer("LoadFruit", picked)
            end)
        end
    end)
    -- [V7] Auto buy random fruit (port Trex Kaitun): mua trái ngẫu nhiên ở Cousin khi du beli
    task.spawn(function()
        local nextBuy = 0
        while task.wait(15) do
            pcall(function()
                local I = Config.Items
                if not I or I.AutoBuyRandomFruit == false then return end
                if os.clock() < nextBuy then return end
                local beli = tonumber(ScriptStorage.PlayerData.Beli) or 0
                if beli < (tonumber(I.RandomFruitMinBeli) or 5000000) then return end
                local res = Remotes.CommF_:InvokeServer("Cousin", "Buy")
                print("[RandomFruit]", tostring(res))
                local low = string.lower(tostring(res))
                local okBuy = type(res) == "table" or (type(res) == "string" and res ~= "" and not string.find(low, "cooldown", 1, true) and not string.find(low, "not enough", 1, true))
                nextBuy = os.clock() + (okBuy and 8 or 300)
            end)
        end
    end)
    FunctionsHandler.LevelFarm:RegisterMethod("Refresh", function()
        if _G.SeaTransitionActive then return nil end
        local lv = tonumber(ScriptStorage.PlayerData.Level) or 0
        if lv >= MaxLevel then return nil end
        return 4
    end)
    local lastRemoteQuest = 0
    local QuestRestartedAt = 0
    local function TryRemoteQuest(Q)
        local cfg = Config and Config.Configuration
        if cfg and cfg.QuestFromAnywhere == false then return false end
        if CaculateDistance(Q.PosQ) <= 60 then return false end
        if os.clock() - lastRemoteQuest < 6 then return false end
        lastRemoteQuest = os.clock()
        pcall(function() J.StartQuest(Q.Qname, Q.Qdata) end)
        task.wait(0.5)
        local a = GetActiveQuestName()
        if a ~= nil then return a == Q.Qname end
        local c = GetCurrentClaimQuest()
        return c == Q.NameMon or c == (Q.NameMon .. "s")
    end
    -- [QM-FARM] P0 đã bỏ luồng Melee nền 1 s | MeleesController chỉ chạy qua RefreshTasksData
    local function QuestDone()
        local q = QuestReader.Gui()
        return q.has and q.cur ~= nil and q.cur >= q.need
    end
    FunctionsHandler.LevelFarm:RegisterMethod("Start", function(h)
        local currentLevel = ScriptStorage.PlayerData.Level or 0
        if currentLevel >= 700 and SeaIndex == 1 then return end
        if h == 2 then
            if SeaIndex == 1 then
                local loc = LocalPlayer:GetAttribute("CurrentLocation")
                if not loc or (loc ~= "Skylands" and loc ~= "Upper Skylands") then
                    TweenController.Create(CFrame.new(-7894, 5547, -380))
                    task.wait(1)
                    return
                end
            end
            SetTask("MainTask", "Level Farm | Shanda | Upper Skylands")
            local foundMob = false
            for _, folder in ipairs({workspace.Enemies, game.ReplicatedStorage}) do
                for _, v2 in ipairs(folder:GetChildren()) do
                    if v2.Name == "Shanda" and v2:IsA("Model") then
                        local hum = v2:FindFirstChildOfClass("Humanoid")
                        if hum and hum.Health > 0 then
                            foundMob = true
                            SetTask("SubTask", "⚔️ Attacking Shanda")
                            CombatController.Attack("Shanda")
                            break
                        end
                    end
                end
                if foundMob then break end
            end
            if not foundMob then
                local spawnFolder = game.ReplicatedStorage:FindFirstChild("FortBuilderReplicatedSpawnPositionsFolder")
                local n = spawnFolder and spawnFolder:FindFirstChild("Shanda")
                if n then
                    TweenController.Create(n:GetPivot() + Vector3.new(0, 25, 0))
                else
                    TweenController.Create(CFrame.new(-7783, 5576, -519))
                end
            end
        elseif h == 3 then
            if SeaIndex == 1 then
                local loc = LocalPlayer:GetAttribute("CurrentLocation")
                if not loc or (loc ~= "Skylands" and loc ~= "Upper Skylands") then
                    TweenController.Create(CFrame.new(-4650, 872, -1775))
                    task.wait(1.5)
                    return
                end
            end
            SetTask("MainTask", "Level Farm | God's Guard | Skylands")
            local foundMob = false
            for _, folder in ipairs({workspace.Enemies, game.ReplicatedStorage}) do
                for _, v2 in ipairs(folder:GetChildren()) do
                    if v2.Name == "God's Guard" and v2:IsA("Model") then
                        local hum = v2:FindFirstChildOfClass("Humanoid")
                        if hum and hum.Health > 0 then
                            foundMob = true
                            SetTask("SubTask", "⚔️ Attacking God's Guard")
                            CombatController.Attack("God's Guard")
                            break
                        end
                    end
                end
                if foundMob then break end
            end
            if not foundMob then
                local spawnFolder = game.ReplicatedStorage:FindFirstChild("FortBuilderReplicatedSpawnPositionsFolder")
                local n = spawnFolder and spawnFolder:FindFirstChild("God's Guard")
                if n then
                    TweenController.Create(n:GetPivot() + Vector3.new(0, 25, 0))
                end
            end
        else
            local Q = ManualLevelLookup()
            do
                local okLock = false
                if LevelFarmLockQ and os.clock() - LevelFarmLockAt < 180 then
                    local an = GetActiveQuestName()
                    if an and an == LevelFarmLockQ.Qname then okLock = true end
                end
                if okLock then
                    Q = LevelFarmLockQ
                else
                    LevelFarmLockQ = nil
                    local an = GetActiveQuestName()
                    if Q and an and an == Q.Qname then
                        LevelFarmLockQ, LevelFarmLockAt = Q, os.clock()
                    end
                end
            end
            if not Q then
                Report("LevelFarm: ManualLevelLookup không tìm được mốc (lv="
                    .. tostring(currentLevel) .. ", sea=" .. tostring(SeaIndex) .. ")")
                return
            end
            if not string.find(tostring(ScriptStorage.Task.MainTask), "Level Farm | " .. Q.Mon, 1, true) then
                SetTask("MainTask", "Level Farm | " .. Q.Mon)
            end
            SetTask("SubTask", "📋 " .. Q.NameMon .. " | Quest: " .. Q.Mon)
            local activeQuestName = GetActiveQuestName()
            if activeQuestName ~= nil then
                if activeQuestName ~= false then
                    if activeQuestName ~= Q.Qname then return J.AbandonQuest() end
                else
                    if not Q.PosQ then return end
                    if TryRemoteQuest(Q) then return end
                    SetTask("SubTask", "Quest NPC cách " .. math.floor(CaculateDistance(Q.PosQ)) .. " studs")
                    TweenController.Create(Q.PosQ + Vector3.new(0, 5, 3))
                    SetTask("MainTask", "Level Farm | " .. Q.Mon .. " | Nhận Quest")
                    if CaculateDistance(Q.PosQ) > 10 then return end
                    task.wait(0.5)
                    LevelFarmTTL = 0
                    J.StartQuest(Q.Qname, Q.Qdata)
                    task.wait(0.3)
                end
            else
                CurrentClaimQuest1 = GetCurrentClaimQuest()
                if CurrentClaimQuest1 then
                    if CurrentClaimQuest1 ~= Q.NameMon and CurrentClaimQuest1 ~= (Q.NameMon .. "s") then
                        return J.AbandonQuest()
                    end
                else
                    if not Q.PosQ then return end
                    if TryRemoteQuest(Q) then return end
                    SetTask("SubTask", "Quest NPC cách " .. math.floor(CaculateDistance(Q.PosQ)) .. " studs")
                    TweenController.Create(Q.PosQ + Vector3.new(0, 5, 3))
                    SetTask("MainTask", "Level Farm | " .. Q.Mon .. " | Nhận Quest")
                    if CaculateDistance(Q.PosQ) > 10 then return end
                    task.wait(0.5)
                    LevelFarmTTL = 0
                    J.StartQuest(Q.Qname, Q.Qdata)
                    task.wait(0.3)
                end
            end
            local qd = math.huge
            pcall(function()
                local qp = typeof(Q.PosQ) == "CFrame" and Q.PosQ.Position or Q.PosQ
                local mp = typeof(Q.PosM) == "CFrame" and Q.PosM.Position or Q.PosM
                qd = (qp - mp).Magnitude
            end)
            local maxd = (Config and Config.Configuration and Config.Configuration.QuestReturnMaxDist) or 600
            if Q.PosQ and (qd <= maxd or qd == math.huge)
                and os.clock() - QuestRestartedAt > 5
                and QuestDone() then
                SetTask("MainTask", "Level Farm | " .. Q.Mon .. " | Xong quest, quay lại nhận")
                TweenController.Create(Q.PosQ + Vector3.new(0, 5, 3))
                if CaculateDistance(Q.PosQ) > 10 then return end
                task.wait(0.5)
                J.AbandonQuest()
                task.wait(0.3)
                LevelFarmTTL = 0
                J.StartQuest(Q.Qname, Q.Qdata)
                QuestRestartedAt = os.clock()
                LevelFarmLockQ = nil
                task.wait(0.3)
                return
            end
            if Q.PosM then
                PosMon = typeof(Q.PosM) == "CFrame" and Q.PosM.p or Q.PosM
                PosMonTime = os.clock()
            end
            Mon = Q.Mon
            PosMonActive, PosMonTime = true, os.clock()
            pcall(CombatController.Attack, Q.Mon)
            PosMonActive = false
        end
    end)
    FunctionsHandler.LocalPlayerController:RegisterMethod("EquipTool", function(h)
        if not Humanoid then return end
        local bp = LocalPlayer:FindFirstChild("Backpack")
        if not bp then return end
        for _, X in pairs(bp:GetChildren()) do
            if X:IsA('Tool') and X.Name ~= "Tool" and (X.Name == tostring(h) or X.ToolTip == h) then
                LocalPlayer.Character:WaitForChild('Humanoid'):EquipTool(X)
            end
        end
    end)
    FunctionsHandler.LocalPlayerController:RegisterMethod('ToggleAbilities', function(h, X)
        if h == 'Buso' then
            if LocalPlayer:HasTag('Buso') and not X or X then Remotes.CommF_:InvokeServer('Buso') end
        elseif h == "Observation" then
        end
    end)
    FunctionsHandler.LocalPlayerController:RegisterMethod('ConfigurationAbilitiesToggle', function()
        FunctionsHandler.LocalPlayerController.Methods.ToggleAbilities:Call('Buso', SCRIPT_CONFIG.BUSO)
        FunctionsHandler.LocalPlayerController.Methods.ToggleAbilities:Call('Observation', SCRIPT_CONFIG.OBSERVATION)
    end)
    print(3)
    FunctionsHandler.Saber:RegisterMethod('Refresh', function()
        if not Config.Items.Saber then return end
        if ScriptStorage.Backpack.Saber then return end
        if ScriptStorage.PlayerData.Level < 200 then return end
        local X = Remotes.CommF_:InvokeServer('ProQuestProgress')
        local h
        for _, w in pairs(X.Plates) do if w == false then h = 1 end end
        if not h then
            if not X.UsedTorch then h = 2
            elseif not X.UsedCup then h = 3
            elseif not X.TalkedSon then h = 4
            elseif not X.KilledMob then h = 5
            elseif not X.UsedRelic then h = 6
            elseif not X.KilledShanks and ScriptStorage.Enemies["Saber Expert"] then h = 7 end
        end
        FunctionsHandler.Saber:Set("CurrentProgressLevel", h)
        FunctionsHandler.Saber:Set('LastestRefreshSenque', os.time())
        return h
    end)
    FunctionsHandler.Saber:RegisterMethod('GetQuestplates', function()
        local h = FunctionsHandler.Saber:Get("QuestplatesCache")
        if h then return h end
        local h = Services.Workspace.Map.Jungle
        local X = {}
        table.foreach(h.QuestPlates:GetChildren(), function(h, w) h = w:FindFirstChild("Button") and table.insert(X, w) end)
        FunctionsHandler.Saber:Set('QuestplatesCache', X)
        return X
    end)
    FunctionsHandler.Saber:RegisterMethod('Start', function()
        local h, X = FunctionsHandler.Saber:Get("CurrentProgressLevel"), FunctionsHandler.Saber:Get('LastestRefreshSenque')
        if not h then
            FunctionsHandler.Saber.Methods.Refresh:Call()
            return FunctionsHandler.Saber.Methods.Start:Call()
        elseif h == 0 then
        elseif os.time() - X > 60 then
            FunctionsHandler.Saber.Methods.Refresh:Call()
            return FunctionsHandler.Saber.Methods.Start:Call()
        else
            if h == 1 then
                local X = FunctionsHandler.Saber.Methods.GetQuestplates:Call()
                for w, D in pairs(X) do
                    SetTask('MainTask', "Saber Quest | Quest Plates | Touching " .. w .. "/5")
                    while CaculateDistance(D.Button.CFrame) > 20 do
                        task.wait()
                        TweenController.Create(D.Button.CFrame)
                    end
                    task.wait(1)
                end
            elseif h == 2 then
                SetTask('MainTask', 'Saber Quest | Torch Puzzle | Using Torch')
                Remotes.CommF_:InvokeServer("ProQuestProgress", 'GetTorch')
                task.wait(1)
                Remotes.CommF_:InvokeServer('ProQuestProgress', "DestroyTorch")
            elseif h == 3 then
                SetTask('MainTask', "Saber Quest | Sick Man | Helping with Cup")
                Remotes.CommF_:InvokeServer('ProQuestProgress', "GetCup")
                if ScriptStorage.Tools.Cup then
                    FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call('Cup')
                    task.wait(1)
                    Remotes.CommF_:InvokeServer("ProQuestProgress", 'FillCup', LocalPlayer.Character.Cup)
                end
                Remotes.CommF_:InvokeServer("ProQuestProgress", 'SickMan')
            elseif h == 4 then
                SetTask('MainTask', 'Saber Quest | Rich Son | Getting Information')
                Remotes.CommF_:InvokeServer('ProQuestProgress', 'RichSon')
            elseif h == 5 then
                SetTask("MainTask", "Saber Quest | Mob Leader | Defeating Boss")
                CombatController.Attack('Mob Leader')
            elseif h == 6 then
                SetTask("MainTask", 'Saber Quest | Relic | Placing at Location')
                Remotes.CommF_:InvokeServer('ProQuestProgress', 'RichSon')
                Remotes.CommF_:InvokeServer("ProQuestProgress", "PlaceRelic")
            elseif h == 7 then
                SetTask('MainTask', "Saber Quest | Saber Expert | Final Battle")
                CombatController.Attack("Saber Expert")
            end
        end
    end)
    Remotes.RefreshQuestPro.OnClientEvent:Connect(FunctionsHandler.Saber.Methods.Refresh.Callback)
    FunctionsHandler.SecondSeaPuzzle:RegisterMethod('Refresh', function()
        if ScriptStorage.PlayerData.Level < 700 or SeaIndex ~= 1 then return end
        if FunctionsHandler.SecondSeaPuzzle:Get('IsCompleted') then return end
        local k = Remotes.CommF_:InvokeServer('DressrosaQuestProgress')
        local Result -- [QM-FARM] PHASE8 không rò global
        if type(k) ~= "table" then return end
        if not k.TalkedDetective then Result = 1
        elseif not k.KilledIceBoss then Result = 2
        else FunctionsHandler.SecondSeaPuzzle:Set("IsCompleted", true) end
        FunctionsHandler.SecondSeaPuzzle:Set("CurrentProgressLevel", Result)
        FunctionsHandler.SecondSeaPuzzle:Set('LastestRefreshSenque', os.time())
        return Result
    end)
    FunctionsHandler.SecondSeaPuzzle:RegisterMethod("Start", function()
        local k, h = FunctionsHandler.SecondSeaPuzzle:Get('CurrentProgressLevel'), FunctionsHandler.SecondSeaPuzzle:Get('LastestRefreshSenque')
        FunctionsHandler.SecondSeaPuzzle:Set('CurrentProgressLevel', nil)
        if not k then
            FunctionsHandler.SecondSeaPuzzle.Methods.Refresh:Call()
            return FunctionsHandler.SecondSeaPuzzle.Methods.Start:Call()
        elseif k == 1 then
            SetTask('SubTask', '🧩 Sea2: Talk to Detective')
            SetTask('MainTask', "Auto Second Sea - Talk To Detective")
            Remotes.CommF_:InvokeServer('DressrosaQuestProgress', 'Detective')
            Remotes.CommF_:InvokeServer("DressrosaQuestProgress", "Detective")
            task.wait(1)
            Remotes.CommF_:InvokeServer('DressrosaQuestProgress', 'UseKey')
        elseif k == 2 then
            SetTask('SubTask', '🧩 Sea2: Defeat Ice Admiral')
            Remotes.CommF_:InvokeServer("DressrosaQuestProgress", "Detective")
            Remotes.CommF_:InvokeServer('DressrosaQuestProgress', 'Detective')
            task.wait(1)
            Remotes.CommF_:InvokeServer('DressrosaQuestProgress', 'UseKey')
            SetTask("MainTask", "Auto Second Sea - Defeating Ice Admiral")
            CombatController.Attack("Ice Admiral")
            Remotes.CommF_:InvokeServer('TravelDressrosa')
        end
    end)
    FunctionsHandler.ColosseumPuzzle:RegisterMethod("Refresh", function()
        if SeaIndex ~= 2 then return end
        if ScriptStorage.PlayerData.Level < 850 or ScriptStorage.Backpack['Warrior Helmet'] then return end
        local k = Remotes.CommF_:InvokeServer("BartiloQuestProgress")
        if not k.KilledBandits then Result = 1
        elseif not k.KilledSpring then
            if ScriptStorage.Enemies.Jeremy then Result = 2 end
        elseif not k.DidPlates then Result = 3 end
        FunctionsHandler.ColosseumPuzzle:Set("CurrentProgressLevel", Result)
        FunctionsHandler.ColosseumPuzzle:Set("LastestRefreshSenque", os.time())
        return Result
    end)
    FunctionsHandler.ColosseumPuzzle:RegisterMethod('Start', function()
        local k, h = FunctionsHandler.ColosseumPuzzle:Get("CurrentProgressLevel"), FunctionsHandler.ColosseumPuzzle:Get("LastestRefreshSenque")
        FunctionsHandler.ColosseumPuzzle:Set("CurrentProgressLevel", nil)
        if not k then
            FunctionsHandler.ColosseumPuzzle.Methods.Refresh:Call()
            return FunctionsHandler.ColosseumPuzzle.Methods.Start:Call()
        elseif k == 1 then
            SetTask("MainTask", 'Auto Bartilo Quest - Defeating 50x Swan Pirate')
            local h, X = J:GetCurrentClaimQuest()
            if h then
                if not string.find(X, '50') then J.AbandonQuest()
                else CombatController.Attack("Swan Pirate") end
            else
                J.StartQuest('BartiloQuest', 1)
            end
        elseif k == 2 then
            SetTask('MainTask', "Auto Bartilo Quest - Defeating Jeremy")
            CombatController.Attack("Jeremy")
        elseif k == 3 then
            SetTask("MainTask", 'Auto Bartilo Quest - Doing Puzzle')
            if CaculateDistance(CFrame.new(-1837.46155, 44.2921753, 1656.1987, 0.999881566, -1.03885048e-22, -0.0153914848, 1.07805858e-22, 1, 2.53909284e-22, 0.0153914848, -2.55538502e-22, 0.999881566)) > 10 then
                alert("tween to")
                TweenController.Create(CFrame.new(-1837.46155, 44.2921753, 1656.1987, 0.999881566, -1.03885048e-22, -0.0153914848, 1.07805858e-22, 1, 2.53909284e-22, 0.0153914848, -2.55538502e-22, 0.999881566))
            else
                LocalPlayer = game.Players.LocalPlayer
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1836.0, 11, 1714)
                alert("1")
                task.wait(.5)
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1850.49329, 13.1789551, 1750.89685)
                alert('2')
                task.wait(1)
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1858.87305, 19.3777466, 1712.01807)
                alert("3")
                task.wait(1)
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1803.94324, 16.5789185, 1750.89685)
                task.wait(1)
                alert("4")
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1858.55835, 16.8604317, 1724.79541)
                task.wait(1)
                alert('5')
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1869.54224, 15.987854, 1681.00659)
                task.wait(1)
                alert("6")
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1800.0979, 16.4978027, 1684.52368)
                task.wait(1)
                alert("7")
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1819.26343, 14.795166, 1717.90625)
                task.wait(1)
                alert("8")
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1813.51843, 14.8604736, 1724.79541)
            end
        end
    end)
    FunctionsHandler.EvoRace:RegisterMethod("Refresh", function()
        if not Config.Items.RaceV2 then return end
        if SeaIndex ~= 2 then return end
        if getsenv(game.ReplicatedStorage.GuideModule)._G.ServerData.ExpBoost ~= 0 or ScriptStorage.PlayerData.Level < 900 or ScriptStorage.PlayerData.Beli < 1000000 or ScriptStorage.PlayerData.RaceLevel ~= 1 then return end
        return true
    end)
    FunctionsHandler.EvoRace:RegisterMethod('Start', function()
        Remotes.CommF_:InvokeServer('Alchemist', "1")
        Remotes.CommF_:InvokeServer('Alchemist', '2')
        for k = 1, 2, 1 do
            SetTask('SubTask', '🌈 Collecting Flower ' .. k .. ' for Race V2')
            local h = ScriptStorage.Tools["Flower " .. k]
            local X = Services.Workspace:FindFirstChild('Flower' .. k)
            if not h then
                if X and X.Transparency == 0 then
                    SetTask('MainTask', 'Auto Race V2 - Collecting Flower ' .. k)
                    local flowerTimeout = tick()
                    while not ScriptStorage.Tools["Flower " .. k] do
                        task.wait(0.1)
                        TweenController.Create(X.CFrame + Vector3.new(0, 1, 0))
                        pcall(function()
                            local cd = X:FindFirstChildOfClass("ClickDetector")
                                or X:FindFirstChild("ClickDetector", true)
                            if cd then fireclickdetector(cd) end
                        end)
                        pcall(function()
                            local hrp = LocalPlayer.Character
                                and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                            if hrp then firetouchinterest(hrp, X, 0) end
                        end)
                        if tick() - flowerTimeout > 30 then break end
                    end
                end
            end
        end
        if not ScriptStorage.Tools['Flower 3'] then
            SetTask('SubTask', '🌈 Farming Swan Pirate for Flower 3')
            SetTask('MainTask', 'Auto Race V2 - Collecting Flower ' .. 3)
            CombatController.Attack('Swan Pirate')
        else
            SetTask('SubTask', '🌈 Race V2 completed, idling...')
            SetTask("MainTask", 'Auto Race V2 - Idling')
            if LocalPlayer.Character.HumanoidRootPart.CFrame.Y < 50000 then
                TweenController.Create(LocalPlayer.Character.HumanoidRootPart.CFrame + Vector3.new(0, 50, 0))
            end
            Remotes.CommF_:InvokeServer("Alchemist", "3")
            RefreshRace()
        end
    end)
    local _raceAwakenState = {
        humanStage = 0,
        minkChestsDone = 0,
    }
    local HUMAN_V3_WAIT_CF = {
        [0] = CFrame.new(2333.209228515625, 449.2427062988281, 699.5128784179688),
        [1] = CFrame.new(-1713.5589599609375, 198.99554443359375, -104.31584167480469),
        [2] = CFrame.new(-2148.7568359375, 73.27831268310547, -4304.4130859375),
    }
    local HUMAN_V3_BOSS_NAME = {[0] = "Jeremy", [1] = "Diamond", [2] = "Orbitus"}
    local function _fightWorldBossV3(bossName, waitCF)
        local live = ScriptStorage.Enemies[bossName]
        if not live then
            SetTask("SubTask", "Race Awakening | Chờ " .. bossName .. " — di chuyển tới điểm hẹn")
            if waitCF then TweenController.Create(waitCF) end
            return false
        end
        local hum = live:FindFirstChildOfClass("Humanoid")
        local hrp = live:FindFirstChild("HumanoidRootPart")
        if hum and hrp and hum.Health > 0 then
            SetTask("MainTask", "Race Awakening | Fighting " .. bossName)
            TweenController.Create(hrp.CFrame + Vector3.new(0, 30, 0))
            if not LocalPlayer.Character:FindFirstChild("HasBuso") then
                pcall(function() Remotes.CommF_:InvokeServer("Buso") end)
            end
            CombatController.Attack(bossName)
            return false
        end
        return true
    end
    FunctionsHandler.RaceAwakening:RegisterMethod("Refresh", function()
        if not Config.Items.AutoRaceV3 then return nil end
        local data = LocalPlayer:FindFirstChild("Data")
        if not data or not data:FindFirstChild("Race") then return nil end
        if data.Race:FindFirstChild("Evolved") then return nil end
        local raceVal = data.Race.Value
        if raceVal ~= "Human" and raceVal ~= "Fishman" and raceVal ~= "Rabbit" then return nil end
        if (ScriptStorage.PlayerData.Level or 0) < 1400 then return nil end
        if (ScriptStorage.PlayerData.Beli or 0) < 2000000 then return nil end
        local wOk, wResult = pcall(function() return Remotes.CommF_:InvokeServer("Wenlocktoad", "3") end) -- [QM-FARM] PHASE8 trước đây gọi 2 lần
        if not wOk then return nil end
        if wResult == -2 then return nil end
        local tOk, tResult = pcall(function() return Remotes.CommF_:InvokeServer("TalkTrevor", "1") end)
        if not tOk or tResult ~= 0 then return nil end
        return true
    end)
    FunctionsHandler.RaceAwakening:RegisterMethod("Start", function()
        local data = LocalPlayer:FindFirstChild("Data")
        if not data or not data:FindFirstChild("Race") then return end
        local race = data.Race.Value
        local check = Remotes.CommF_:InvokeServer("Wenlocktoad", "1")
        if check == 0 then
            SetTask("MainTask", "Race Awakening | Bắt đầu quest (Wenlocktoad)")
            Remotes.CommF_:InvokeServer("Wenlocktoad", "2")
            return
        elseif check == 2 then
            SetTask("MainTask", "Race Awakening | Đủ điều kiện — claim!")
            Remotes.CommF_:InvokeServer("Wenlocktoad", "3")
            return
        elseif check ~= 1 then
            return
        end
        if race == "Human" then
            local stage = _raceAwakenState.humanStage
            if stage >= 3 then
                SetTask("MainTask", "Race Awakening | Hoàn thành 3 boss — claim!")
                Remotes.CommF_:InvokeServer("Wenlocktoad", "3")
                _raceAwakenState.humanStage = 0
                return
            end
            local bossName = HUMAN_V3_BOSS_NAME[stage]
            SetTask("SubTask", "Race Awakening | " .. (stage + 1) .. "/3 " .. bossName)
            if _fightWorldBossV3(bossName, HUMAN_V3_WAIT_CF[stage]) then
                _raceAwakenState.humanStage = stage + 1
            end
        elseif race == "Rabbit" then
            local chestFolder = workspace:FindFirstChild("ChestModels")
            if not chestFolder then
                SetTask("SubTask", "Race Awakening | Mink: không tìm thấy ChestModels")
                return
            end
            if _raceAwakenState.minkChestsDone >= 30 then
                SetTask("MainTask", "Race Awakening | Mink: đủ 30 rương — claim!")
                Remotes.CommF_:InvokeServer("Wenlocktoad", "3")
                return
            end
            local chests = chestFolder:GetChildren()
            local idx = _raceAwakenState.minkChestsDone + 1
            local chest = chests[idx]
            if chest and chest:FindFirstChild("WorldPivot") then
                SetTask("MainTask", "Race Awakening | Mink: rương " .. idx .. "/30")
                TweenController.Create(chest.WorldPivot.Position)
                if CaculateDistance(chest.WorldPivot.Position) < 10 then
                    _raceAwakenState.minkChestsDone = _raceAwakenState.minkChestsDone + 1
                end
            else
                SetTask("SubTask", "Race Awakening | Mink: hết rương khả dụng (" .. #chests .. " tổng)")
            end
        elseif race == "Fishman" then
            SetTask("MainTask", "Race Awakening | Fishman: farm Sea Beast")
            local seaBeasts = Services.Workspace:FindFirstChild("SeaBeasts")
            if not seaBeasts then
                SetTask("SubTask", "⚠️ Không tìm thấy workspace.SeaBeasts — hop thử")
                Hop()
                return
            end
            pcall(function() Remotes.CommF_:InvokeServer("BuyFishmanKarate") end)
            local target = nil
            for _, beast in pairs(seaBeasts:GetChildren()) do
                local h = beast:FindFirstChild("Health")
                local hrp = beast:FindFirstChild("HumanoidRootPart")
                if h and hrp and h.Value > 0 then target = beast break end
            end
            if not target then
                SetTask("SubTask", "Fishman | Chưa thấy Sea Beast, đợi spawn...")
                task.wait(3)
                return
            end
            TweenController.Create(target.HumanoidRootPart.CFrame * CFrame.new(0, 3, 0))
            if CaculateDistance(target.HumanoidRootPart.CFrame) < 15 then
                pcall(function()
                    FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Fishman Karate")
                end)
                SetTask("SubTask", "Fishman | Đang đánh Sea Beast (skill Z/X/C)")
                pcall(function()
                    Services.VirtualInputManager:SendKeyEvent(true, "Z", false, game)
                    task.wait(0.3)
                    Services.VirtualInputManager:SendKeyEvent(false, "Z", false, game)
                end)
            end
        end
    end)
    local function ConfirmBossDead(bossName)
        for _ = 1, 6 do
            task.wait(0.3)
            local stillThere = ScriptStorage.Enemies[bossName]
            if stillThere and stillThere:FindFirstChild("Humanoid") and stillThere.Humanoid.Health > 0 then
                return false
            end
        end
        return true
    end
    FunctionsHandler.BossesTask:RegisterMethod("Refresh", function()
        local k
        for _, h in pairs(BossesOrder) do
            if Config.BossWeapons[h] ~= false then
                local X = BossesOrderLevel[h]
                if ScriptStorage.PlayerData.Level >= X then
                    local X = ScriptStorage.Enemies[h]
                    if X and X:FindFirstChild("Humanoid") and X.Humanoid.Health > 0 then k = X end
                end
            end
        end
        if k and (CaculateDistance(k.HumanoidRootPart.CFrame) < (SeaIndex == 2 and 3000 or 5000) or BossesOrderWL[tostring(k)] or ScriptStorage.PlayerData.Level == MaxLevel) then
            return k
        end
    end)
    FunctionsHandler.BossesTask:RegisterMethod('Start', function(k)
        if k then
            SetTask("MainTask", "Auto Farm Boss - Defeating " .. k.Name)
            SetTask('SubTask', '👑 Boss: ' .. k.Name .. ' | HP: ' .. math.floor(k.Humanoid.Health / k.Humanoid.MaxHealth * 100) .. '%')
            CombatController.Attack(tostring(k), null, null, function() SpecialItems = nil end)
            SpecialItems = nil
            pcall(function()
                if k.Parent == nil or (k:FindFirstChild("Humanoid") and k.Humanoid.Health <= 0) then
                    if ConfirmBossDead(k.Name) then
                        SetTask('SubTask', '✅ Đã hạ ' .. k.Name .. ' — reset về farm level')
                        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                        if hum then
                            hum.Health = 0
                            LocalPlayer.CharacterAdded:Wait()
                        end
                    else
                        SetTask('SubTask', k.Name .. ' đang chuyển phase — tiếp tục đánh')
                    end
                end
            end)
        end
    end)
    FunctionsHandler.SpecialBossesTask:RegisterMethod('Refresh', function()
        local k
        for h, X in pairs(SpecialBossesOrder) do
            if Config.BossWeapons[h] ~= false and ScriptStorage.PlayerData.Level >= X then
                local X = ScriptStorage.Enemies[h]
                if X and X:FindFirstChild('Humanoid') and X.Humanoid.Health > 0 then k = X end
            end
        end
        return k
    end)
    FunctionsHandler.SpecialBossesTask:RegisterMethod('Start', function(k)
        if FunctionsHandler.RaidController.Methods.GetCurrentRaidIsland:Call() then
            pcall(function() LocalPlayer.Character.Humanoid.Health = 0 end)
        end
        if k then
            SetTask('MainTask', "Auto Farm Boss - Defeating " .. k.Name)
            SetTask('SubTask', '👾 Special Boss: ' .. k.Name)
            CombatController.Attack(tostring(k))
            pcall(function()
                if k.Parent == nil or (k:FindFirstChild("Humanoid") and k.Humanoid.Health <= 0) then
                    if ConfirmBossDead(k.Name) then
                        SetTask('SubTask', '✅ Đã hạ ' .. k.Name .. ' — reset về farm level')
                        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                        if hum then
                            hum.Health = 0
                            LocalPlayer.CharacterAdded:Wait()
                        end
                    else
                        SetTask('SubTask', k.Name .. ' đang chuyển phase — tiếp tục đánh')
                    end
                end
            end)
        end
    end)
    local function getInventoryFruits()
        local fruits = {}
        local inventory = require(ReplicatedStorage.ItemConfig):GetItems(ReplicatedStorage.ItemConfig.KEYS.QUANTITY)
        for _, item in pairs(inventory) do
            if item.Value and item.Value > 0 then
                local _, data = pcall(function()
                    return ReplicatedStorage.FruitInfo.List[item.ItemId]
                end)
                if data then
                    local name = data.Display.Name or item.ItemId
                    local rarity = data.Rarity and data.Rarity.Name or "Unknown"
                    local value = data.Price or 0
                    table.insert(fruits, {Name = name, Rarity = rarity, Value = value})
                end
            end
        end
        return fruits
    end
    local function PickFruitToSpend()
        local ok, fruits = pcall(getInventoryFruits)
        if not ok or not fruits or #fruits == 0 then return nil end
        local pool = {}
        for _, f in ipairs(fruits) do
            if f.Rarity == "Common" or f.Rarity == "Uncommon" or f.Rarity == "Rare" then
                table.insert(pool, f)
            end
        end
        if #pool == 0 then return nil end
        table.sort(pool, function(a, b) return (a.Value or 0) < (b.Value or 0) end)
        return pool[1]
    end
    local SwordBossList = {
        {sword = "Shark Saw",       boss = "The Saw",              sea = 1, level = 100},
        {sword = "Wardens Sword",   boss = "Chief Warden",         sea = 1, level = 100},
        {sword = "Pole (1st Form)", boss = "Thunder God",          sea = 1, level = 100},
        {sword = "Gravity Blade",   boss = "Orbitus",               sea = 2, level = 800},
        {sword = "Longsword",       boss = "Diamond",               sea = 2, level = 800},
        {sword = "Rengoku",         boss = "Awakened Ice Admiral",  sea = 2, level = 800},
        {sword = "Flail",           boss = "Smoke Admiral",         sea = 2, level = 0},
        {sword = "Twin Hooks",      boss = "Captain Elephant",      sea = 3, level = 0},
    }
    local HIDDEN_KEY_CF  = CFrame.new(6572.29248, 295.712677, -6966.09961)
    local LIBRARY_KEY_CF = CFrame.new(6377.12549, 296.634735, -6843.76025)
    local swordSkipUntil = {}
    FunctionsHandler.SwordBossTask:RegisterMethod("Refresh", function()
        local function swordOn(name) return Config.Items.BuyAllSword or Config.Sword[name] end
        for _, sw in ipairs(SwordBossList) do
            if swordOn(sw.sword) and not CheckItem(sw.sword)
                and os.clock() >= (swordSkipUntil[sw.boss] or 0)
                and SeaIndex == sw.sea and (ScriptStorage.PlayerData.Level or 0) >= sw.level then
                local boss = ScriptStorage.Enemies[sw.boss]
                if boss and boss:FindFirstChild("Humanoid") and boss.Humanoid.Health > 0 then
                    return sw
                end
            end
        end
        if swordOn("Rengoku") and not CheckItem("Rengoku") and SeaIndex == 2 then
            if CheckItem("Hidden Key") or CheckItem("Library Key") then
                return {sword = "Rengoku", useKey = true}
            end
        end
        return nil
    end)
    FunctionsHandler.SwordBossTask:RegisterMethod("Start", function(sw)
        if not sw then return end
        if sw.useKey then
            local keyName = CheckItem("Hidden Key") and "Hidden Key" or "Library Key"
            local cf = keyName == "Hidden Key" and HIDDEN_KEY_CF or LIBRARY_KEY_CF
            SetTask("MainTask", "Sword Boss | Dùng " .. keyName .. " mở Rengoku")
            TweenController.Create(cf)
            if CaculateDistance(cf) <= 5 then
                FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call(keyName)
            end
            return
        end
        local boss = ScriptStorage.Enemies[sw.boss]
        if not boss then return end
        SetTask("MainTask", "Sword Boss | Đánh " .. sw.boss .. " lấy " .. sw.sword)
        if boss:FindFirstChild("HumanoidRootPart") then
            TweenController.Create(boss.HumanoidRootPart.CFrame + Vector3.new(0, 30, 0))
        end
        CombatController.Attack(sw.boss)
        if boss.Parent and boss:FindFirstChild("Humanoid") and boss.Humanoid.Health > 0 then
            swordSkipUntil[sw.boss] = os.clock() + 120
            SetTask("SubTask", "Sword Boss | Không đánh được " .. sw.boss .. " — bỏ qua 120s, quay lại farm level")
        end
        pcall(function()
            if boss.Parent == nil or (boss:FindFirstChild("Humanoid") and boss.Humanoid.Health <= 0) then
                if ConfirmBossDead(sw.boss) then
                    SetTask('SubTask', '✅ Đã hạ ' .. sw.boss .. ' — reset về farm level')
                    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                    if hum then
                        hum.Health = 0
                        LocalPlayer.CharacterAdded:Wait()
                    end
                else
                    SetTask('SubTask', sw.boss .. ' đang chuyển phase — tiếp tục đánh')
                end
            end
        end)
    end)
    local CAKE_AREA_CF   = CFrame.new(-2077, 252, -12373)
    local CAKE_BOSS_CF   = CFrame.new(-2151.82, 149.32, -12404.91)
    local CAKE_UNLOCK_MOBS = {"Cookie Crafter", "Cake Guard", "Baking Staff", "Head Baker"}
    local MASTERY_TRAIN_ORDER = {
        {name = "Black Leg",       target = 500, tier = "V1"},
        {name = "Electro",         target = 500, tier = "V1"},
        {name = "Fishman Karate",  target = 500, tier = "V1"},
        {name = "Dragon Claw",     target = 500, tier = "V1"},
        {name = "Superhuman",      target = 500, tier = "V1"},
        {name = "Death Step",      target = 400, tier = "V2"},
        {name = "Sharkman Karate", target = 400, tier = "V2"},
        {name = "Electric Claw",   target = 400, tier = "V2"},
        {name = "Dragon Talon",    target = 400, tier = "V2"},
    }
    function GetCurrentTrainingMelee()
        for _, m in ipairs(MASTERY_TRAIN_ORDER) do
            if CheckItem(m.name) then
                local mastery = ScriptStorage.Melees[m.name] or 0
                if mastery < m.target then
                    return m.name, mastery, m.target
                end
            end
        end
        return nil
    end
    FunctionsHandler.CakePrinceTask:RegisterMethod("Refresh", function()
        if SeaIndex ~= 3 then return nil end
        local lv = ScriptStorage.PlayerData.Level or 0
        if lv < MaxLevel then return nil end
        local trainingName = GetCurrentTrainingMelee()
        if not trainingName then return nil end
        return trainingName
    end)
    FunctionsHandler.CakePrinceTask:RegisterMethod("Start", function(trainingName)
        if not trainingName then return end
        local mastery, target = ScriptStorage.Melees[trainingName] or 0, nil
        for _, m in ipairs(MASTERY_TRAIN_ORDER) do
            if m.name == trainingName then target = m.target break end
        end
        if mastery >= (target or 500) then
            SetTask("SubTask", "✅ " .. trainingName .. " đạt " .. mastery .. " mastery — chuyển melee tiếp theo")
            return
        end
        pcall(function()
            FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call(trainingName)
        end)
        local cakeLoaf  = workspace.Map:FindFirstChild("CakeLoaf")
        local bigMirror = cakeLoaf and cakeLoaf:FindFirstChild("BigMirror")
        local enemies   = workspace.Enemies
        if not cakeLoaf then
            SetTask("MainTask", "Cake Mastery | " .. trainingName .. " (" .. mastery .. "/" .. (target or 500) .. ") — di chuyển tới đảo Cake")
            TweenController.Create(CAKE_AREA_CF)
            return
        end
        local mirrorOpen = bigMirror and bigMirror:FindFirstChild("Other") and bigMirror.Other.Transparency == 0
        local bossUp     = enemies:FindFirstChild("Cake Prince")
        if mirrorOpen or bossUp then
            local boss = enemies:FindFirstChild("Cake Prince")
            if boss and boss:FindFirstChild("Humanoid") and boss.Humanoid.Health > 0 then
                SetTask("MainTask", "Cake Mastery | " .. trainingName .. " (" .. mastery .. "/" .. (target or 500) .. ") | Cake Prince HP " .. math.floor(boss.Humanoid.Health / boss.Humanoid.MaxHealth * 100) .. "%")
                TweenController.Create(boss.HumanoidRootPart.CFrame + Vector3.new(0, 30, 0))
                CombatController.Attack("Cake Prince")
                pcall(function()
                    if boss.Parent == nil or boss.Humanoid.Health <= 0 then
                        if ConfirmBossDead("Cake Prince") then
                            SetTask('SubTask', '✅ Đã hạ Cake Prince — reset về farm level')
                            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                            if hum then
                                hum.Health = 0
                                LocalPlayer.CharacterAdded:Wait()
                            end
                        else
                            SetTask('SubTask', 'Cake Prince đang chuyển phase — tiếp tục đánh')
                        end
                    end
                end)
            else
                TweenController.Create(CAKE_BOSS_CF)
            end
            return
        end
        SetTask("MainTask", "Cake Mastery | " .. trainingName .. " (" .. mastery .. "/" .. (target or 500) .. ") — farm quái thường")
        -- [QM-FARM] PHASE6 Cake | MARU CakePortal: câu "open the portal now", hỏi tối đa 1 lần / 5 s
        if os.clock() - (CakeAskAt or 0) >= 5 then
            CakeAskAt = os.clock()
            CakeReply = tostring(Remotes.CommF_:InvokeServer("CakePrinceSpawner") or "")
        end
        local reply = CakeReply or ""
        local remaining = reply:match("%d+") or "?"
        if reply:find("open the portal now", 1, true) then
            CakeAskAt = 0
            SetTask("MainTask", "Cake Mastery | Đủ điều kiện — đang triệu hồi Cake Prince")
            Remotes.CommF_:InvokeServer("CakePrinceSpawner", true)
            task.wait(1)
            return
        end
        SetTask("MainTask", "Cake Prince | Farm quái mở khoá — còn " .. remaining)
        local mob = nil
        for _, mobName in ipairs(CAKE_UNLOCK_MOBS) do
            local m = enemies:FindFirstChild(mobName)
            if m and m:FindFirstChild("Humanoid") and m.Humanoid.Health > 0 then mob = m break end
        end
        if mob then
            TweenController.Create(mob.HumanoidRootPart.CFrame + Vector3.new(0, 5, 0))
            CombatController.Attack(CAKE_UNLOCK_MOBS)
        else
            TweenController.Create(CAKE_AREA_CF)
        end
    end)
    do
    -- Raid: lay nguyen tu Trex Kaitun
    FunctionsHandler.RaidController:RegisterMethod("RefreshRaidType", function()
        for _, k in pairs(require(game.ReplicatedStorage.Raids).raids) do
            if string.find(ScriptStorage.PlayerData.DevilFruit, k) then
                FunctionsHandler.RaidController:Set('CurrentChip', k)
                return
            end
        end
        FunctionsHandler.RaidController:Set('CurrentChip', 'Flame')
    end)
    FunctionsHandler.RaidController:RegisterMethod('GetRaidableFruit', function()
        local picked = PickFruitToSpend()
        if not picked then return nil end
        for _, k in pairs(ScriptStorage.Backpack) do
            if k.Name == picked.Name then return k end
            local okn, nm = pcall(FruitIdToName, k.Name)
            if okn and nm == picked.Name then return k end
        end
        return {Name = picked.Name, Value = picked.Value}
    end)
    FunctionsHandler.RaidController:RegisterMethod("GetCurrentRaidIsland", function()
        local IslandsList = {{}, {}, {}, {}, {}}
        for _, k in pairs(workspace['_WorldOrigin'].Locations:GetChildren()) do
            if string.find(k.Name, 'Island ') and CaculateDistance(k.Position, Vector3.new(0, 0, 0)) > 7000 then
                local h = string.gsub(k.Name, "Island ", "")
                local X = tonumber(h)
                table.insert(IslandsList[X], k)
            end
        end
        for k = 5, 1, -1 do
            for _, h in pairs(IslandsList[k]) do if CaculateDistance(h.Position) < 2000 then return h end end
        end
        return nil
    end)
    function CheckSpecialMicrochip()
        local bp = LocalPlayer:FindFirstChild("Backpack")
        for _, h in pairs({LocalPlayer.Character:GetChildren(), bp and bp:GetChildren() or {}}) do
            for _, X in pairs(h) do if X.Name == "Special Microchip" then return X end end
        end
        return nil
    end
    FunctionsHandler.RaidController:RegisterMethod("Refresh", function()
        local onRaid = FunctionsHandler.RaidController.Methods.GetCurrentRaidIsland:Call()
        if onRaid then return true end
        if CheckSpecialMicrochip() then return true end
        local lv = ScriptStorage.PlayerData.Level or 0
        if lv < 1300 then return nil end
        local fr = ScriptStorage.PlayerData.Fragments or 0
        if lv < 1500 and fr > 2000 then return nil end
        if lv < MaxLevel and fr > 5000 then return nil end
        if lv >= MaxLevel and fr > 10000 then return nil end
        local fruit = FunctionsHandler.RaidController.Methods.GetRaidableFruit:Call()
        if fruit then FunctionsHandler.RaidController:Set("CurrentProgressLevel", fruit) end
        return fruit or nil
    end)
    FunctionsHandler.RaidController:RegisterMethod("Start", function()
        if not FunctionsHandler.RaidController:Get('CurrentChip') then FunctionsHandler.RaidController.Methods.RefreshRaidType:Call() end
        local k = FunctionsHandler.RaidController.Methods.GetCurrentRaidIsland:Call()
        RefreshInventory()
        FunctionsHandler.RaidController:Set("CurrentProgressLevel", nil)
        if not k then
            SetTask('MainTask', 'Auto Raid - Buying Chip - ' .. (FunctionsHandler.RaidController:Get("CurrentChip") or "?"))
            if not ScriptStorage.Tools['Special Microchip'] then
                local fruitName = FunctionsHandler.AutoRaidIce.Methods.GetCheapestFruit:Call(1000000)
                if not fruitName then
                    SetTask('MainTask', 'Auto Raid - Không có trái Rare↓ để mua chip, thử lại...')
                    task.wait(3)
                    return
                end
                table.insert(ScriptStorage.IgnoreStoreFruits, fruitName)
                alert('Load Fruit', fruitName)
                Remotes.CommF_:InvokeServer('LoadFruit', fruitName)
                Remotes.CommF_:InvokeServer("RaidsNpc", 'Select', FunctionsHandler.RaidController:Get('CurrentChip'))
                task.wait(2)
            end
            local h = ({nil, 'Circle Island', "Boat Castle"})[SeaIndex]
            if not h or not ScriptStorage.Map[h] then
                task.wait(1)
                return
            end
            local mapObj = ScriptStorage.Map[h]
            local summonBtn = mapObj:FindFirstChild('RaidSummon2')
            if not summonBtn then
                SetTask('MainTask', 'Auto Raid - Đi đến cổng raid ' .. h)
                TweenController.Create(mapObj:GetModelCFrame())
                local t0 = tick()
                repeat task.wait(0.3) until mapObj:FindFirstChild('RaidSummon2') or tick()-t0 > 15
                summonBtn = mapObj:FindFirstChild('RaidSummon2')
                if not summonBtn then return end
            end
            FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call('Special Microchip')
            fireclickdetector(summonBtn.Button.Main.ClickDetector)
            local h = os.time()
            SetTask("MainTask", "Auto Raid - Waiting Until Raid Is Started")
            repeat task.wait() until os.time() - (LastRaidAlert2 or 0) < 20 or os.time() - h > 30
            TweenController.Create(LocalPlayer.Character.HumanoidRootPart.CFrame)
            repeat task.wait() until os.time() - (LastRaidAlert or 0) < 20 or os.time() - h > 30
            alert('cac', "Tween Paused")
            task.wait(.5)
            if os.time() - h > 30 then
                SetTask('MainTask', "Auto Raid - Raid Is Not Stared?")
                Report('[ Raid Error ] Time Limit Reached')
            end
            LastRaidAlert = 0
        else
            SetTask('MainTask', "Auto Raid - " .. k.Name .. " /5")
            SetTask('SubTask', 'Raid Island ' .. k.Name .. ' | Clearing wave...')
            local islandNum = tonumber(string.match(k.Name, "(%d+)"))
            if islandNum and islandNum >= 4 then
                TweenController.Create(k.Position + Vector3.new(0, 50, 0))
                task.wait(0.5)
                for _, v in pairs(workspace.Enemies:GetChildren()) do
                    pcall(function()
                        if v:FindFirstChild("Humanoid") then v.Humanoid.Health = 0 end
                        if v:FindFirstChild("HumanoidRootPart") then v.HumanoidRootPart.CanCollide = false end
                        v:BreakJoints()
                    end)
                end
            else
                local h = false
                for _, X in pairs(GetMonAsSortedRange()) do
                    local w = os.time()
                    while X and X:FindFirstChild("HumanoidRootPart") and X.Humanoid.Health > 0 and CaculateDistance(X.HumanoidRootPart.Position) < 1000 and os.time() - w < 60 and task.wait(.05) do
                        h = true
                        if string.find(X.Name, "Master") or true then
                            CombatController.Attack(X.Name)
                        else
                            pcall(sethiddenproperty, LocalPlayer, 'SimulationRadius', math.huge)
                            pcall(function()
                                X.HumanoidRootPart.CanCollide = false
                                X.Humanoid.Health = 0
                                X:BreakJoints()
                            end)
                        end
                    end
                end
                if not h then TweenController.Create(k.Position + Vector3.new(0, 100, 0)) end
            end
        end
    end)
    local RAID_ICE_CHIP_COOLDOWN = 2 * 60 * 60
    local function TriggerInteractive(object)
        if not object then return false end
        local prompt = object:FindFirstChildWhichIsA("ProximityPrompt", true)
        if prompt and typeof(fireproximityprompt) == "function" then
            local ok = pcall(fireproximityprompt, prompt)
            if ok then return true end
        end
        local click = object:FindFirstChildWhichIsA("ClickDetector", true)
        if click and typeof(fireclickdetector) == "function" then
            local ok = pcall(fireclickdetector, click)
            if ok then return true end
        end
        return false
    end
    local function RaidTimerActive()
        local ok, result = pcall(function()
            local gui  = LocalPlayer:FindFirstChild("PlayerGui")
            local main = gui and gui:FindFirstChild("Main")
            local top  = main and main:FindFirstChild("TopHUDList")
            local timer = top and top:FindFirstChild("RaidTimer")
            return timer and timer.Visible or false
        end)
        return ok and result or false
    end
    FunctionsHandler.AutoRaidIce:RegisterMethod("GetCheapestFruit", function(maxPrice)
        local ok, fruits = pcall(getInventoryFruits)
        if not ok or not fruits or #fruits == 0 then return nil end
        local ALLOWED_RARITY = {Common = true, Uncommon = true, Rare = true}
        local pool = {}
        for _, f in ipairs(fruits) do
            if ALLOWED_RARITY[f.Rarity] then
                if not maxPrice or (f.Value or 0) <= maxPrice then
                    table.insert(pool, f)
                end
            end
        end
        if #pool == 0 then return nil end
        table.sort(pool, function(a, b) return (a.Value or 0) < (b.Value or 0) end)
        return pool[1].Name, pool[1].Value
    end)
    FunctionsHandler.AutoRaidIce:RegisterMethod("KillAura", function()
        local currentIsland = FunctionsHandler.RaidController.Methods.GetCurrentRaidIsland:Call()
        pcall(sethiddenproperty, LocalPlayer, 'SimulationRadius', math.huge)
        for _, v in pairs(workspace.Enemies:GetChildren()) do
            pcall(function()
                if currentIsland then
                    local dist = CaculateDistance(v.HumanoidRootPart.Position, currentIsland.Position)
                    if dist > 1500 then return end
                end
                if v:FindFirstChild("Humanoid") then v.Humanoid.Health = 0 end
                if v:FindFirstChild("HumanoidRootPart") then v.HumanoidRootPart.CanCollide = false end
                v:BreakJoints()
            end)
        end
    end)
    FunctionsHandler.AutoRaidIce:RegisterMethod("BuyChip", function()
        local lastBuy = Storage:Get("RaidIceLastChipBuy") or 0
        if os.time() - lastBuy < RAID_ICE_CHIP_COOLDOWN then return false end
        local fruitName = FunctionsHandler.AutoRaidIce.Methods.GetCheapestFruit:Call(1000000)
        if fruitName then
            SetTask('MainTask', 'Auto Raid Ice | Mua chip bang trai ' .. fruitName)
            table.insert(ScriptStorage.IgnoreStoreFruits, fruitName)
            Remotes.CommF_:InvokeServer('LoadFruit', fruitName)
            task.wait(0.5)
            Remotes.CommF_:InvokeServer("RaidsNpc", "Select", "Ice")
            task.wait(1)
            RefreshInventory()
            if CheckSpecialMicrochip() then
                Storage:Set("RaidIceLastChipBuy", os.time())
                Storage:Save()
                return true
            else
                for i = 1, 2 do
                    task.wait(2)
                    Remotes.CommF_:InvokeServer("RaidsNpc", "Select", "Ice")
                    task.wait(1)
                    RefreshInventory()
                    if CheckSpecialMicrochip() then
                        Storage:Set("RaidIceLastChipBuy", os.time())
                        Storage:Save()
                        return true
                    end
                end
                SetTask('MainTask', 'Auto Raid Ice | Mua chip that bai')
                return false
            end
        elseif (ScriptStorage.PlayerData.Beli or 0) >= 100000 then
            SetTask('MainTask', 'Auto Raid Ice | Mua chip bang Beli')
            Remotes.CommF_:InvokeServer("RaidsNpc", "Select", "Ice")
            task.wait(1)
            RefreshInventory()
            if CheckSpecialMicrochip() then
                Storage:Set("RaidIceLastChipBuy", os.time())
                Storage:Save()
                return true
            end
            return false
        end
        SetTask('MainTask', 'Auto Raid Ice | Khong du tai nguyen mua chip')
        return false
    end)
    FunctionsHandler.AutoRaidIce:RegisterMethod("Refresh", function()
        local lv = ScriptStorage.PlayerData.Level or 0
        local fr = ScriptStorage.PlayerData.Fragments or 0
        local target = Config.AutoRaidIce_TargetFragments or 5000
        if lv < 1300 then return nil end
        if fr >= target then
            SetTask('MainTask', 'Raid Ice | Da dat target: ' .. fr .. '/' .. target)
            return nil
        end
        local hasChip = CheckSpecialMicrochip() ~= nil
        local onRaid = FunctionsHandler.RaidController.Methods.GetCurrentRaidIsland:Call()
        if onRaid then return true end
        if hasChip then return true end
        local lastBuy = Storage:Get("RaidIceLastChipBuy") or 0
        if os.time() - lastBuy >= RAID_ICE_CHIP_COOLDOWN then return true end
        return nil
    end)
    FunctionsHandler.AutoRaidIce:RegisterMethod("Start", function()
        local currentIsland = FunctionsHandler.RaidController.Methods.GetCurrentRaidIsland:Call()
        local target = Config.AutoRaidIce_TargetFragments or 5000
        local fr = ScriptStorage.PlayerData.Fragments or 0
        if fr >= target then
            SetTask('MainTask', 'Raid Ice | Da dat target fragments')
            return
        end
        if currentIsland then
            local islandNum = tonumber(string.match(currentIsland.Name, "(%d+)"))
            SetTask('MainTask', 'Raid Ice | Fragments: ' .. fr .. '/' .. target .. ' | Dao ' .. (islandNum or "?") .. '/5')
            SetTask('SubTask', 'Raid Ice | Clearing island ' .. (islandNum or "?"))
            if islandNum and islandNum >= 3 then
                SetTask('MainTask', 'Raid Ice | Dao ' .. islandNum .. ' | Kill Aura')
                FunctionsHandler.AutoRaidIce.Methods.KillAura:Call()
                TweenController.Create(currentIsland.Position + Vector3.new(0, 50, 0))
                task.wait(1)
            else
                local hasEnemy = false
                for _, v in pairs(GetMonAsSortedRange()) do
                    if CaculateDistance(v.HumanoidRootPart.Position) < 1500 then
                        hasEnemy = true
                        CombatController.Attack(v.Name)
                        break
                    end
                end
                if not hasEnemy then
                    TweenController.Create(currentIsland.Position + Vector3.new(0, 100, 0))
                end
            end
            return
        end
        if not CheckSpecialMicrochip() then
            local bought = FunctionsHandler.AutoRaidIce.Methods.BuyChip:Call()
            if not bought then return end
            task.wait(2)
            RefreshInventory()
        end
        if not CheckSpecialMicrochip() then return end
        local mapName = ({nil, 'Circle Island', 'Boat Castle'})[SeaIndex]
        if not mapName then return end
        local mapObj = ScriptStorage.Map[mapName]
        if not mapObj then
            Report('[AutoRaidIce] Khong tim thay Map: ' .. mapName)
            return
        end
        local summonCFrame
        if SeaIndex == 2 then summonCFrame = CFrame.new(-6438.73, 250.64, -4501.50)
        elseif SeaIndex == 3 then summonCFrame = CFrame.new(-5097.93, 316.44, -3142.66) end
        if summonCFrame then
            SetTask('MainTask', 'Raid Ice | Di den summon button')
            TweenController.Create(summonCFrame)
            local t0 = tick()
            repeat task.wait(0.3) until CaculateDistance(summonCFrame) < 25 or tick()-t0 > 20
        end
        if not mapObj:FindFirstChild('RaidSummon2') then
            TweenController.Create(mapObj:GetModelCFrame())
            task.wait(1)
            return
        end
        FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call('Special Microchip')
        local btn = (mapObj or workspace.Map:FindFirstChild(mapName) or workspace:FindFirstChild(mapName))
        local summonObj = btn and btn:FindFirstChild("RaidSummon2")
        local clickSuccess = false
        for retry = 1, 3 do
            if retry > 1 then task.wait(3) end
            pcall(function()
                if summonObj and TriggerInteractive(summonObj) then
                    clickSuccess = true
                    SetTask('MainTask', 'Raid Ice | Da click start (lan ' .. retry .. ')')
                else
                    SetTask('MainTask', 'Raid Ice | Khong tim thay button (lan ' .. retry .. ')')
                end
            end)
            if clickSuccess then break end
        end
        if not clickSuccess then
            SetTask('MainTask', 'Raid Ice | Khong the click start')
            return
        end
        SetTask('MainTask', 'Raid Ice | Cho raid bat dau...')
        local raidStarted = false
        for attempt = 1, 3 do
            if attempt > 1 then
                SetTask('MainTask', 'Raid Ice | Thu lai lan ' .. attempt)
                pcall(function()
                    if summonObj then TriggerInteractive(summonObj) end
                end)
            end
            local h = os.time()
            repeat task.wait(0.5) until
                RaidTimerActive() or
                os.time() - (LastRaidAlert2 or 0) < 20 or
                os.time() - (LastRaidAlert or 0) < 20 or
                os.time() - h > 35
            if os.time() - h <= 35 then
                raidStarted = true
                break
            end
        end
        if raidStarted then
            LastRaidAlert = 0
            SetTask('MainTask', 'Raid Ice | Raid bat dau!')
        else
            Report('[AutoRaidIce] Raid khong bat dau')
            SetTask('MainTask', 'Raid Ice | Raid khong bat dau, thu lai sau...')
        end
    end)
    end
    -- [XMAS] Auto Event Christmas: port từ Trex, di chuyển bằng TweenController, nhặt hộp kiểu NightHub
    FunctionsHandler.ChristmasEvent:Register()
    do
        local XM = {
            LP = game:GetService("Players").LocalPlayer,
            RS = game:GetService("ReplicatedStorage"),
            CS = game:GetService("CollectionService"),
            VIM = game:GetService("VirtualInputManager"),
            SANTA = Vector3.new(-1042, 22, -14511),
            ELF = Vector3.new(-1311, 32, -14694),
            PORTAL = Vector3.new(-1284, 42, -14689),
            SUB = Vector3.new(11427.9, -2152, 9726.2),
            bells = {}, chimCd = {}, boxCd = {}, origins = {}, santa = {},
            statusAt = 0, roomFree = false, finish = nil, globe = nil,
            roomDeadline = tick(), smashCd = 0, tradeCd = 0, sleighCd = 0,
            hooked = false, lines = {}, promptCd = {}, bellCd = {},
        }
        local ok0, rem = pcall(function() return XM.RS.Remotes end)
        XM.remotes = ok0 and rem or nil
        XM.commF = XM.remotes and XM.remotes:FindFirstChild("CommF_")
        XM.net = pcall(function() return XM.RS.Modules.Net end) and XM.RS.Modules.Net or nil

        function XM.cfg() return Config.Christmas or {} end
        -- ghi log vào KaitunXmas_log.txt, không ghi tên người chơi
        function XM.show(v, depth)
            if v == XM.LP or v == XM.LP.UserId or v == XM.LP.Name or v == XM.LP.DisplayName then return "<me>" end
            local players = game:GetService("Players")
            if typeof(v) == "Instance" then
                if v:IsA("Player") then return "<other>" end
                return v.ClassName .. ":" .. v.Name
            end
            if type(v) == "string" and players:FindFirstChild(v) then return "<other>" end
            if type(v) == "number" and players:GetPlayerByUserId(v) then return "<other>" end
            if type(v) == "table" then
                if (depth or 0) >= 2 then return "{..}" end
                local out = {}
                for k, x in pairs(v) do out[#out + 1] = tostring(k) .. "=" .. XM.show(x, (depth or 0) + 1) end
                return "{" .. table.concat(out, ", ") .. "}"
            end
            return tostring(v)
        end
        function XM.log(line)
            if XM.cfg().Log == false or #XM.lines >= 800 then return end
            XM.lines[#XM.lines + 1] = os.date("%H:%M:%S ") .. line
            pcall(function() writefile("KaitunXmas_log.txt", table.concat(XM.lines, "\n")) end)
        end
        function XM.dump(tag)
            pcall(function()
                local _, hrp, h = XM.chr()
                XM.log("DUMP " .. tag .. " sea=" .. tostring(SeaIndex) .. " pos=" .. tostring(hrp and hrp.Position)
                    .. " anchored=" .. tostring(hrp and hrp.Anchored) .. " seat=" .. tostring(h and h.SeatPart))
                local rooms = workspace.Map:FindFirstChild("ChristmasChimneyRooms")
                for _, d in ipairs(rooms and rooms:GetDescendants() or {}) do
                    if d:IsA("ProximityPrompt") then
                        local part = XM.promptPart(d)
                        if part and XM.LP:DistanceFromCharacter(part.Position) < 300 then
                            XM.log("  PROMPT " .. d:GetFullName() .. " action=" .. d.ActionText .. " object=" .. d.ObjectText .. " on=" .. tostring(d.Enabled))
                        end
                    elseif d:IsA("Model") and d:FindFirstChildOfClass("Humanoid") then
                        if XM.LP:DistanceFromCharacter(d:GetPivot().Position) < 300 then
                            XM.log("  NPC " .. d:GetFullName() .. " " .. XM.show(d:GetAttributes()))
                        end
                    end
                end
                for _, m in ipairs(workspace.Enemies:GetChildren()) do
                    local root = m:FindFirstChild("HumanoidRootPart")
                    if root and XM.LP:DistanceFromCharacter(root.Position) < 200 then
                        XM.log("  ENEMY " .. m.Name .. " tags=" .. XM.show(XM.CS:GetTags(m)))
                    end
                end
                local boxes = workspace:FindFirstChild("ChristmasGiftBoxes")
                for i, b in ipairs(boxes and boxes:GetChildren() or {}) do
                    if i > 6 then break end
                    local kids = {}
                    for _, c in ipairs(b:GetChildren()) do kids[#kids + 1] = c.ClassName .. ":" .. c.Name end
                    XM.log("  BOX " .. XM.owner(b) .. " " .. XM.show(b:GetAttributes()) .. " " .. table.concat(kids, ","))
                end
                XM.log("  SANTA " .. XM.show(XM.santa))
            end)
        end
        getgenv().XmasDump = function() XM.dump("manual") end

        function XM.active()
            local x = Config and Config.Items and Config.Items.AutoChristmas
            return x ~= false and not _G.Stop
        end
        function XM.chr()
            local c = XM.LP.Character
            return c, c and c:FindFirstChild("HumanoidRootPart"), c and c:FindFirstChildOfClass("Humanoid")
        end
        function XM.stop() TweenController.Cancel() end
        function XM.tween(cf) TweenController.Create(cf) end
        function XM.wait(pred, timeout)
            local t = tick()
            while true do
                task.wait()
                if pred() or tick() - t > timeout then break end
            end
        end
        function XM.equip(tip)
            local c = XM.LP.Character
            local e = c and c:FindFirstChildOfClass("Tool")
            if e and e.ToolTip == tip then return end
            for _, t in ipairs(XM.LP.Backpack:GetChildren()) do
                if t.ToolTip == tip then c.Humanoid:EquipTool(t) end
            end
        end
        function XM.buso()
            local c = XM.LP.Character
            if c and not c:FindFirstChild("HasBuso") and os.clock() >= (XM.busoAt or 0) then
                XM.busoAt = os.clock() + 1.5
                XM.commF:InvokeServer("Buso")
            end
        end
        function XM.item(name)
            local ok, v = pcall(function()
                local IdMap = require(XM.RS.IdMap)
                local IRS = require(XM.RS.ItemReplicationService)
                for _, map in pairs(IdMap) do
                    local id = rawget(map, name)
                    if id then
                        local items = IRS:GetItems(IRS.KEYS.QUANTITY) or {}
                        for _, e in pairs(items) do
                            if e.ItemId == id then return e.Value end
                        end
                    end
                end
                return 0
            end)
            return ok and v or 0
        end
        -- [QM-FARM] XMAS-SPAM skill Melee | nguồn: Maru MC.ready/press + LHH GetSkill/Cast | gắn tại: XM.hitFoe, XM.smash, XM.breakBox
        XM.SPAM_KEYS = {"Z", "X", "C", "V", "F"}
        XM.keyAt, XM.keyIdx, XM.blind, XM.castOk = {}, 0, 0, 0
        -- "ready" = bấm được; "wait" = đang hồi / khoá / Melee không có nút này; nil = không đọc được khung skill
        function XM.skillState(tool, key)
            local ok, state = pcall(function()
                local gui = XM.LP:FindFirstChild("PlayerGui")
                local main = gui and gui:FindFirstChild("Main")
                if not main then return nil end
                local skills = main:FindFirstChild("Skills")
                local tf = skills and skills:FindFirstChild(tool.Name)
                if tf then
                    local kf = tf:FindFirstChild(key)
                    if not kf then return "wait" end
                    local cd = kf:FindFirstChild("Cooldown")
                    if not cd or not cd:IsA("GuiObject") then return "wait" end
                    if cd.Size.X.Scale > 0.001 or cd.Size.X.Offset > 1 then return "wait" end
                    local lv = kf:FindFirstChild("Level")
                    local need = lv and tonumber(string.match(lv.Text or "", "%d+"))
                    local lvl = tool:FindFirstChild("Level")
                    local have = lvl and tonumber(lvl.Value) or tonumber(tool:GetAttribute("Mastery"))
                    if need and have and have < need then return "wait" end
                    return "ready"
                end
                local layer = main:FindFirstChild("SkillsLayer")
                local list = layer and layer:FindFirstChild("SkillList", true)
                if list then
                    local kf = list:FindFirstChild(key)
                    if not kf then return "wait" end
                    if kf.Title.TextColor3 == Color3.new(1, 1, 1) and kf.Cooldown.Size.X.Scale <= 0 then return "ready" end
                    return "wait"
                end
                return nil
            end)
            if ok then return state end
            return nil
        end
        -- nút kế tiếp bấm được (xoay vòng Z X C V F)
        function XM.skill(keys)
            keys = keys or XM.SPAM_KEYS
            local c = XM.LP.Character
            local tool = c and c:FindFirstChildOfClass("Tool")
            if not tool then return nil end
            local now = os.clock()
            for _ = 1, #keys do
                XM.keyIdx = XM.keyIdx % #keys + 1
                local key = keys[XM.keyIdx]
                if now >= (XM.keyAt[key] or 0) and XM.skillState(tool, key) ~= "wait" then return key end
            end
            -- khung skill báo chưa sẵn sàng suốt 4s (UI đổi): bấm mù Z/X/C
            if now - XM.castOk > 4 then
                XM.blind = XM.blind % 3 + 1
                return ({"Z", "X", "C"})[XM.blind]
            end
            return nil
        end
        function XM.cast(key, part)
            local hold = tonumber(XM.cfg().SkillHold) or 0.1
            local mouse, mt, oi, onew, oh
            pcall(function()
                mouse = require(XM.RS.Mouse)
                local m = getmetatable(mouse)
                if type(m) == "table" then
                    mt, oi, onew, oh = m, m.__index, m.__newindex, rawget(mouse, "Hit")
                end
            end)
            if mt then
                rawset(mouse, "Hit", nil)
                mt.__index = function(s, k)
                    if k == "Hit" then return part.Parent and part.CFrame or oh end
                    if type(oi) == "function" then return oi(s, k) end
                    return oi and oi[k]
                end
                mt.__newindex = function(s, k, v)
                    if k == "Hit" then oh = v return end
                    rawset(s, k, v)
                end
            end
            local ok = pcall(function()
                XM.VIM:SendKeyEvent(true, Enum.KeyCode[key], false, game)
                task.wait(hold)
                XM.VIM:SendKeyEvent(false, Enum.KeyCode[key], false, game)
                XM.wait(function()
                    local busy = XM.LP.Character and XM.LP.Character:FindFirstChild("Busy")
                    return not (busy and busy.Value)
                end, 1.2)
            end)
            if not ok then pcall(function() XM.VIM:SendKeyEvent(false, Enum.KeyCode[key], false, game) end) end
            -- luôn trả Mouse về như cũ, kể cả khi lỗi giữa chừng
            if mt then
                mt.__index, mt.__newindex = oi, onew
                rawset(mouse, "Hit", oh)
            end
            XM.keyAt[key] = os.clock() + 0.6
            XM.castOk = os.clock()
        end
        -- một nhịp đánh: Melee + Buso + M1 + 1 skill
        function XM.spam(part)
            if not part or not part.Parent then return end
            XM.equip("Melee")
            XM.buso()
            XM.hit(part, {})
            if XM.cfg().SpamSkill == false then return end
            local key = XM.skill(XM.SPAM_KEYS)
            if key then XM.cast(key, part) end
        end
        function XM.hit(part, extra)
            XM.net["RE/RegisterAttack"]:FireServer(0)
            local ok, flags = pcall(function() return require(XM.RS.Modules.Flags) end)
            if ok and flags.COMBAT_REMOTE_THREAD then
                getsenv(XM.net)._G.SendHitsToServer(part, extra)
                return
            end
            XM.net["RE/RegisterHit"]:FireServer(part, extra)
        end
        function XM.danger(pos)
            local m = math.huge
            for _, p in ipairs(game:GetService("Players"):GetPlayers()) do
                if p ~= XM.LP and not p:GetAttribute("PvpDisabled") and p.Character then
                    local r = p.Character:FindFirstChild("HumanoidRootPart")
                    if r then m = math.min(m, (r.Position - pos).Magnitude) end
                end
            end
            return m
        end
        function XM.unsafe()
            local c, hrp, h = XM.chr()
            if not h then return false end
            if h.Health < h.MaxHealth * 0.6 and XM.danger(hrp.Position) < 300 then return true end
            return h.Health < h.MaxHealth * 0.35
        end
        function XM.flee()
            SetTask("SubTask", "Christmas | Đang tránh nguy hiểm")
            local _, hrp, h = XM.chr()
            local anchor = hrp.Position
            while XM.active() and CurrentTask == "ChristmasEvent" do
                if h.Health > 0 and h.Health < h.MaxHealth * 0.75 then
                    local t = tick()
                    XM.tween(CFrame.new(anchor.X + math.cos(t) * 320, anchor.Y + 400, anchor.Z + math.sin(t) * 320))
                    task.wait()
                else
                    break
                end
            end
        end
        function XM.pos(v)
            if typeof(v) == "CFrame" then return v.Position end
            return v
        end
        function XM.inHouse()
            local _, hrp = XM.chr()
            return hrp and hrp.Position.Y < -4000
        end
        function XM.arena()
            local a = workspace.Map:FindFirstChild("KrampusArena")
            local center = a and a:GetAttribute("KrampusArenaCenter")
            if center then
                if XM.LP:DistanceFromCharacter(center) < 500 then return center end
                return false
            end
            return center
        end
        -- [AXIOM] so lieu cho Dynamic Island Christmas
        KaitunXmas = {claimed = 0, broken = 0, chimney = 0, rooms = 0, total = 0, left = 0, round = nil}
        function XM.stats(santa)
            local left = tonumber(santa.Left)
            if not santa.Round or not left then
                KaitunXmas.round = nil
                return
            end
            if KaitunXmas.round ~= santa.Round then
                KaitunXmas.round, KaitunXmas.total = santa.Round, 0
            end
            KaitunXmas.left = left
            KaitunXmas.total = math.max(KaitunXmas.total, tonumber(santa.Total) or 0, left)
        end
        function XM.gifts()
            if tick() - XM.statusAt > 20 then
                XM.statusAt = tick()
                local ok, res = pcall(function() return XM.remotes.ChristmasSanta:InvokeServer("Status") end)
                XM.santa = ok and type(res) == "table" and res or {}
                XM.stats(XM.santa)
            end
            if XM.santa.Round and XM.santa.Left then return XM.santa.Left end
            return 0
        end
        function XM.chimney()
            local bd, bm = math.huge, nil
            for _, m in ipairs(XM.CS:GetTagged("ChristmasChimneyMouth")) do
                local d = XM.LP:DistanceFromCharacter(m.Position)
                if m:GetAttribute("Open") and d < bd then
                    local now = workspace:GetServerTimeNow()
                    local r = XM.chimCd[m]
                    local ok = true
                    if r then ok = r < now else ok = now > 0 end
                    if ok then bd, bm = d, m end
                end
            end
            return bm
        end
        function XM.owner(box)
            local uid, nm, dn = XM.LP.UserId, XM.LP.Name, XM.LP.DisplayName
            local mine, foreign = false, false
            local function chk(k, v)
                local kl = tostring(k):lower()
                if kl:find("owner") or kl:find("user") or kl:find("player") or kl:find("plr") or kl:find("target") or kl:find("claim") then
                    if v == uid or v == nm or v == dn or tostring(v) == tostring(uid) then
                        mine = true
                    elseif v ~= nil and v ~= "" and v ~= 0 and v ~= false then
                        foreign = true
                    end
                end
            end
            local function scanInst(i)
                for k, v in pairs(i:GetAttributes()) do chk(k, v) end
                if i:IsA("ObjectValue") then
                    if i.Value == XM.LP then mine = true elseif i.Value then foreign = true end
                elseif i:IsA("IntValue") or i:IsA("NumberValue") or i:IsA("StringValue") then
                    chk(i.Name, i.Value)
                end
            end
            scanInst(box)
            for _, d in ipairs(box:GetDescendants()) do scanInst(d) end
            if box.Name:find(nm, 1, true) or box.Name:find(tostring(uid), 1, true) then mine = true end
            if mine then return "mine" end
            if foreign then return "foreign" end
            return "unknown"
        end
        function XM.isMine(box)
            local o = XM.owner(box)
            return o == "mine" or (o == "unknown" and XM.cfg().BreakUnknownBox == true)
        end
        XM.claimCd = {}
        function XM.promptPart(pr)
            local p = pr.Parent
            if p and p:IsA("BasePart") then return p end
            if p and p:IsA("Attachment") then return p.Parent end
            if p and p:IsA("Model") then return p.PrimaryPart or p:FindFirstChildWhichIsA("BasePart", true) end
            return p and p:FindFirstChildWhichIsA("BasePart", true)
        end
        function XM.listClaims()
            local items = Config.Items or {}
            if items.ChristmasClaim == false then return {} end
            local radius = tonumber(items.ChristmasClaimRadius) or 900
            local out = {}
            for _, pr in ipairs(workspace:GetDescendants()) do
                if pr:IsA("ProximityPrompt") and pr.Enabled then
                    local full = pr:GetFullName()
                    if not full:find("ChristmasGiftBoxes", 1, true) and not full:find("ChristmasChimneyRooms", 1, true) then
                        local txt = (tostring(pr.ActionText) .. " " .. tostring(pr.ObjectText) .. " " .. pr.Parent.Name .. " " .. (pr.Parent.Parent and pr.Parent.Parent.Name or "")):lower()
                        if txt:find("gift") or txt:find("present") or txt:find("claim") or txt:find("box") or txt:find("hourly") then
                            local part = XM.promptPart(pr)
                            if part and (XM.claimCd[pr] or 0) < tick() and (part.Position - XM.SANTA).Magnitude <= radius then
                                local model = pr:FindFirstAncestorOfClass("Model")
                                if not model or XM.owner(model) ~= "foreign" then out[#out + 1] = pr end
                            end
                        end
                    end
                end
            end
            return out
        end
        function XM.findClaim()
            local best, bd = nil, math.huge
            for _, pr in ipairs(XM.listClaims()) do
                local part = XM.promptPart(pr)
                local d = part and XM.LP:DistanceFromCharacter(part.Position) or math.huge
                if d < bd then best, bd = pr, d end
            end
            return best
        end
        function XM.claim(pr)
            local part = XM.promptPart(pr)
            if not part then XM.claimCd[pr] = tick() + 300 return end
            SetTask("SubTask", "Christmas | Nhận hộp quà ở trung tâm đảo")
            XM.tween(CFrame.new(part.Position + Vector3.new(0, 3, 0)))
            if XM.LP:DistanceFromCharacter(part.Position) > 8 then return end
            XM.stop()
            fireproximityprompt(pr)
            task.wait(1.5)
            XM.claimCd[pr] = tick() + ((pr.Parent and pr.Enabled) and 10 or 300)
            XM.statusAt = 0
            XM.store()
            KaitunXmas.claimed = KaitunXmas.claimed + 1
            print("[Christmas] đã nhận hộp quà: " .. pr:GetFullName())
        end
        function XM.myBoxes()
            local out = {}
            local f = workspace:FindFirstChild("ChristmasGiftBoxes")
            for _, b in ipairs(f and f:GetChildren() or {}) do
                if b:FindFirstChild("BoxBody", true) and b:GetAttribute("GiftBoxState") == "Idle"
                    and (XM.boxCd[b] or 0) < tick() and XM.isMine(b) then
                    out[#out + 1] = b
                end
            end
            return out
        end
        function XM.giftBox()
            local best, bd = nil, math.huge
            for _, b in ipairs(XM.myBoxes()) do
                local d = XM.LP:DistanceFromCharacter(b:FindFirstChild("BoxBody", true).Position)
                if d < bd then best, bd = b, d end
            end
            return best
        end
        -- cất hộp quà vào kho
        function XM.store()
            pcall(function() XM.commF:InvokeServer("StoreHolidayGift") end)
        end
        function XM.breakBox(box)
            local body = box:FindFirstChild("BoxBody", true)
            if not body then XM.boxCd[box] = tick() + 120 return end
            SetTask("SubTask", "Christmas | Nhặt hộp quà của mình")
            XM.tween(CFrame.new(body.Position + Vector3.new(0, 8, 0)))
            if XM.LP:DistanceFromCharacter(body.Position) >= 12 then return end
            local t0 = tick()
            repeat
                XM.spam(body)
                task.wait(0.1)
            until not body.Parent or box:GetAttribute("GiftBoxState") ~= "Idle" or tick() - t0 > 8 or not XM.active()
            XM.boxCd[box] = tick() + 120
            XM.store()
            if not body.Parent or box:GetAttribute("GiftBoxState") ~= "Idle" then
                KaitunXmas.broken = KaitunXmas.broken + 1
            end
        end
        function XM.sleigh()
            local ev = XM.remotes.ChristmasSleigh
            local _, hrp, h = XM.chr()
            local state = nil
            local conns = getconnections(ev.OnClientEvent)
            XM.sleighCd = tick() + 60
            XM.stop()
            for _, c in ipairs(conns) do c:Disable() end
            local ec = ev.OnClientEvent:Connect(function(a)
                if a == "Begin" or a == "Arrive" then state = a end
            end)
            local anchored = hrp.Anchored
            local ok, err = pcall(function()
                ev:FireServer("Call")
                XM.wait(function() return state end, 2)
                if state then
                    hrp.Anchored = true
                    task.wait(3.6)
                    ev:FireServer("Depart")
                    XM.wait(function() return state == "Arrive" end, 3)
                end
                ev:FireServer((state == "Arrive" and h.Health > 0) and "Done" or "Cancel")
            end)
            hrp.Anchored = anchored
            ec:Disconnect()
            for _, c in ipairs(conns) do c:Enable() end
            if not ok then XM.log("SLEIGH lỗi " .. tostring(err)) end
        end
        function XM.enterChimney()
            SetTask("SubTask", "Christmas | Giao quà qua ống khói")
            local mouth = XM.chimney()
            if XM.LP:DistanceFromCharacter(XM.SANTA) > 2800 and XM.sleighCd < tick() and getconnections then
                XM.sleigh()
                return
            end
            if mouth then
                if XM.LP:DistanceFromCharacter(mouth.Position) > 7 then
                    XM.tween(CFrame.new(mouth.Position + Vector3.new(0, 3.7, 0)))
                    return
                end
                local c, _, h = XM.chr()
                h:UnequipTools()
                task.wait(1.2)
                XM.stop()
                XM.chimCd[mouth] = workspace:GetServerTimeNow() + 20
                XM.ev:FireServer("ChimneyJump", mouth, workspace:GetServerTimeNow())
                XM.wait(function() return XM.inHouse() end, 6)
                XM.statusAt = 0
                return
            end
            XM.tween(CFrame.new(XM.SANTA + Vector3.new(0, 60, 0)))
        end
        function XM.isFoe(mob)
            if not mob:FindFirstChild("HumanoidRootPart") or not mob:FindFirstChild("Humanoid") or mob.Humanoid.Health <= 0 then return false end
            if not XM.inHouse() and not XM.arena() and not mob:HasTag("ChristmasGiftMob") then return false end
            local range = 200
            if XM.arena() then range = 800 end
            return XM.LP:DistanceFromCharacter(mob.HumanoidRootPart.Position) < range
        end
        function XM.getFoe()
            for _, m in ipairs(workspace.Enemies:GetChildren()) do
                if XM.isFoe(m) then return m end
            end
        end
        function XM.hitFoe(t)
            if not XM.inHouse() then SetTask("SubTask", "Christmas | Đánh " .. tostring(t.Name)) end
            local center = t.HumanoidRootPart.Position
            while XM.active() and CurrentTask == "ChristmasEvent" do
                local _, _, h = XM.chr()
                if not XM.isFoe(t) or not h or h.Health <= 0 then break end
                if not XM.inHouse() and XM.unsafe() then break end
                if (t.HumanoidRootPart.Position - center).Magnitude > 40 then center = t.HumanoidRootPart.Position end
                for _, m in ipairs(workspace.Enemies:GetChildren()) do
                    if XM.isFoe(m) and (not isnetworkowner or isnetworkowner(m.HumanoidRootPart)) then
                        XM.origins[m] = XM.origins[m] or m.HumanoidRootPart.Position
                        if (XM.origins[m] - center).Magnitude < 340 then
                            m.HumanoidRootPart.CFrame = CFrame.new(center)
                            m.HumanoidRootPart.AssemblyLinearVelocity = Vector3.zero
                            m.HumanoidRootPart.CanCollide = false
                            m.Humanoid.WalkSpeed = 0
                            m.Humanoid.JumpPower = 0
                        end
                    end
                end
                XM.equip("Melee")
                XM.buso()
                local hover = 46
                if XM.cfg().SpamSkill ~= false then hover = tonumber(XM.cfg().SkillHover) or 22 end
                if XM.inHouse() then hover = 12 end
                XM.tween(CFrame.new(center + Vector3.new(0, hover, 0)))
                if XM.LP:DistanceFromCharacter(t.HumanoidRootPart.Position) < 60 then
                    XM.spam(t.HumanoidRootPart)
                end
                task.wait(0.05)
            end
        end
        function XM.getCannon(Glass)
            local _, hrp = XM.chr()
            if not getgc or not hrp then return nil, 0 end
            local best, bd, n = nil, 400, 0
            for _, e in ipairs(getgc(true)) do
                if type(e) == "table" and type(rawget(e, "Deck")) == "table" and rawget(e, "Cursor") and not rawget(e, "Left") then
                    local ok, target = pcall(function() return Glass.spot(e.Deck.Glass, (e.Deck.Hits or 0) + 1) end)
                    if ok and typeof(target) == "Vector3" then
                        n = n + 1
                        local d = (target - hrp.Position).Magnitude
                        if d < bd then best, bd = e, d end
                    end
                end
            end
            return best, n
        end
        function XM.shootGlobe()
            local ok, Glass = pcall(function() return require(XM.LP.PlayerScripts.ChristmasLocal.HouseFx.SnowGlobe.Glass) end)
            if not ok or type(Glass) ~= "table" or type(Glass.spot) ~= "function" then
                XM.log("CANNON không đọc được module Glass")
                return
            end
            task.wait(2)
            local t0, checked, cannon, n = tick(), 0, nil, 0
            while XM.active() and CurrentTask == "ChristmasEvent" and XM.inHouse() and tick() - t0 < 60 do
                XM.roomDeadline = tick()
                if not cannon or cannon.Left or tick() - checked >= 2 then
                    checked = tick()
                    if cannon then cannon.Fired = false end
                    cannon, n = XM.getCannon(Glass)
                end
                if not cannon then
                    XM.log("CANNON chưa thấy bộ điều khiển, ứng viên=" .. tostring(n))
                    task.wait(0.5)
                    continue
                end
                local hits = cannon.Deck.Hits or 0
                local okSpot, target = pcall(Glass.spot, cannon.Deck.Glass, hits + 1)
                if not okSpot or not target then break end
                local vp = workspace.CurrentCamera:WorldToViewportPoint(target)
                if vp.Z > 0 then
                    cannon.Cursor = Vector2.new(vp.X, vp.Y)
                    if not cannon.Flying and (cannon.Ready or 0) <= os.clock() and cannon.Aim and cannon.Aim.Sure then
                        cannon.Fired = true
                        XM.wait(function() return cannon.Flying end, 0.6)
                        cannon.Fired = false
                        XM.wait(function() return cannon.Left or (cannon.Deck.Hits or 0) > hits end, 4)
                        XM.log("CANNON bắn: hits " .. tostring(hits) .. " -> " .. tostring(cannon.Deck.Hits))
                    end
                end
                task.wait(0.1)
            end
            if cannon then cannon.Fired = false end
        end
        -- [QM-FARM] XMAS-SPAM đập bình (errand RichMan) | nguồn: LHH Smash + Maru Phá Bình | gắn tại: XM.runHouse
        XM.smashSkip = setmetatable({}, {__mode = "k"})
        function XM.getSmash()
            local rooms = workspace.Map:FindFirstChild("ChristmasChimneyRooms")
            if not rooms then return nil end
            local best, bd = nil, 120
            for _, o in ipairs(XM.CS:GetTagged("M1HitRegistry")) do
                if o:IsDescendantOf(rooms) and (XM.smashSkip[o] or 0) < tick() then
                    local d = XM.LP:DistanceFromCharacter(o.Position)
                    if d < bd then best, bd = o, d end
                end
            end
            return best
        end
        function XM.smash(t)
            XM.tween(CFrame.new(t.Position + Vector3.new(0, 4, 0)))
            if XM.LP:DistanceFromCharacter(t.Position) >= 9 then return end
            local t0, seen = tick(), t.Transparency
            repeat
                XM.spam(t)
                task.wait(0.1)
            until not t.Parent or not t:HasTag("M1HitRegistry") or (seen < 1 and t.Transparency >= 1)
                or tick() - t0 > 6 or not XM.active() or CurrentTask ~= "ChristmasEvent"
            -- chỉ bỏ qua đúng cái này, qua bình kế ngay
            XM.smashSkip[t] = tick() + 15
        end
        function XM.runHouse()
            SetTask("SubTask", "Christmas | Trong nhà giao quà")
            local bellKey, bellPos, bellDist = nil, nil, math.huge
            for k, v in pairs(XM.bells) do
                if v and (XM.bellCd[k] or 0) < tick() then
                    local d = XM.LP:DistanceFromCharacter(v)
                    if d < bellDist then bellKey, bellPos, bellDist = k, v, d end
                end
            end
            local foe = XM.getFoe()
            local _, hrp, h = XM.chr()
            local dupes = workspace:FindFirstChild("ShafiDupes")
            local shafi = dupes and dupes:FindFirstChildWhichIsA("BasePart", true)
            if hrp.Anchored or foe then XM.roomDeadline = tick() end
            if hrp.Anchored then XM.stop() return end
            if tick() - XM.roomDeadline > 90 then
                -- kẹt phòng: ghi log, thử lại từ đầu; chỉ reset nhân vật khi bạn bật RoomReset
                XM.roomDeadline = tick()
                XM.promptCd, XM.bellCd = {}, {}
                XM.dump("timeout")
                if XM.cfg().RoomReset == true then h.Health = 0 return end
            end
            if shafi then XM.tween(CFrame.new(shafi.Position)) return end
            if foe then XM.hitFoe(foe) return end
            if XM.roomFree and XM.finish then XM.tween(CFrame.new(XM.finish + Vector3.new(0, 3, 0))) return end
            if XM.roomFree and XM.globe then
                XM.tween(CFrame.new(XM.globe + Vector3.new(0, 4.5, 0)))
                if (hrp.Position - XM.globe - Vector3.new(0, 4.5, 0)).Magnitude < 2 then
                    XM.stop()
                    task.wait(0.5)
                end
                return
            end
            local smash = XM.roomFree and XM.smashCd < tick() and XM.getSmash()
            if smash then XM.smash(smash) return end
            if XM.roomFree and bellPos then
                XM.tween(CFrame.new(bellPos + Vector3.new(0, 3, 0)))
                if ((hrp.Position - bellPos) * Vector3.new(1, 0, 1)).Magnitude < 4 then
                    XM.stop()
                    XM.bellCd[bellKey] = tick() + 5
                    XM.ev:FireServer("RoomRing", bellKey)
                    task.wait(1)
                end
                return
            end
            -- chỉ bấm 1 nút gần nhất, mỗi nút cách nhau 6 giây
            local pr = XM.roomPrompt()
            if pr then
                local part = XM.promptPart(pr)
                if XM.LP:DistanceFromCharacter(part.Position) > math.max(pr.MaxActivationDistance - 2, 4) then
                    XM.tween(CFrame.new(part.Position + Vector3.new(0, 2, 0)))
                    return
                end
                XM.stop()
                XM.promptCd[pr] = tick() + 6
                XM.log("BẤM " .. pr:GetFullName() .. " action=" .. pr.ActionText)
                fireproximityprompt(pr)
                task.wait(1.5)
                return
            end
            task.wait(0.5)
        end
        function XM.roomPrompt()
            local rooms = workspace.Map:FindFirstChild("ChristmasChimneyRooms")
            local best, bd = nil, 150
            for _, d in ipairs(rooms and rooms:GetDescendants() or {}) do
                if d:IsA("ProximityPrompt") and d.Enabled and (XM.promptCd[d] or 0) < tick() then
                    local part = XM.promptPart(d)
                    local dist = part and XM.LP:DistanceFromCharacter(part.Position) or math.huge
                    if dist < bd then best, bd = d, dist end
                end
            end
            return best
        end
        function XM.trade(pos, remoteName, action)
            if action == "Summon" then SetTask("SubTask", "Christmas | Gọi Krampus") else SetTask("SubTask", "Christmas | Nạp thêm quà") end
            XM.tween(CFrame.new(pos + Vector3.new(0, 5, 0)))
            if XM.LP:DistanceFromCharacter(pos) >= 12 then return end
            XM.stop()
            local ok, res = pcall(function() return XM.remotes[remoteName]:InvokeServer(action) end)
            task.wait(3)
            XM.statusAt, XM.matAt = 0, 0
            local done
            if action == "Restock" then
                done = XM.gifts() > 0
            else
                done = workspace:GetAttribute("ChristmasKrampusFight") ~= nil
            end
            XM.tradeCd = tick() + (done and 60 or 300)
            XM.log("ĐỔI " .. action .. " trả về=" .. XM.show(ok and res) .. " thành công=" .. tostring(done))
        end
        function XM.buyCandy()
            local want = getgenv().CandyBuy or (Config.Items and Config.Items.ChristmasCandyBuy)
            if not want or want == "" then return end
            local candies, catalog = XM.commF:InvokeServer("Candies", "Check")
            if not candies then return end
            for cat, list in pairs(catalog or {}) do
                for id, info in pairs(list) do
                    if info[1] == want and candies >= info[2] and info[1] ~= "Race Reroll" then
                        XM.commF:InvokeServer("Candies", "Buy", cat, id)
                        return
                    end
                end
            end
        end
        function XM.windowKey()
            local items = Config.Items or {}
            if items.ChristmasGoSanta == false then return nil end
            if os.time() >= (tonumber(XM.cfg().PresentEnd) or 1798606800) then return nil end
            local from = tonumber(items.ChristmasSantaMinute) or 58
            local m = os.date("!*t").min
            if not (m >= from or m <= 3) then return nil end
            local hk = math.floor((os.time() + (60 - from) * 60) / 3600)
            if XM.doneKey == hk then return nil end
            return hk, m, from
        end
        function XM.stow()
            local c, _, h = XM.chr()
            if not c or not h then return end
            for _, t in ipairs(c:GetChildren()) do
                if t:IsA("Tool") then
                    local n = t.Name:lower()
                    if n:find("gift") or n:find("present") or n:find("box") then
                        pcall(function() h:UnequipTools() end)
                        return
                    end
                end
            end
        end
        function XM.windowStep()
            local hk, m, from = XM.windowKey()
            if not hk then
                XM.win = nil
                return false
            end
            if XM.arena() then return false end
            if not XM.win or XM.win.hk ~= hk then
                XM.win = {hk = hk, phase = "wait", count = 0, changed = tick(), empty = tick()}
            end
            local w2 = XM.win
            local list = XM.listClaims()
            local total = #list + #XM.myBoxes()
            if w2.phase == "wait" then
                if total ~= w2.count then
                    w2.count = total
                    w2.changed = tick()
                end
                if total > 0 and tick() - w2.changed >= 10 and m <= 3 then
                    w2.phase = "claim"
                    w2.empty = tick()
                elseif m >= 4 and m < from then
                    XM.doneKey = hk
                    return false
                else
                    local pos = XM.SANTA + Vector3.new(0, 60, 0)
                    local d = XM.LP:DistanceFromCharacter(pos)
                    SetTask("MainTask", "Auto Event Christmas")
                    SetTask("SubTask", "Christmas | Phút " .. tostring(m) .. " - chờ quà phát ra (" .. tostring(total) .. " hộp)")
                    XM.tween(CFrame.new(pos))
                    if d <= 15 then task.wait(0.5) end
                    return true
                end
            end
            if w2.phase == "claim" then
                local pr = XM.findClaim()
                if pr then
                    w2.empty = tick()
                    XM.claim(pr)
                    XM.stow()
                    return true
                end
                local box = XM.giftBox()
                if box then
                    w2.empty = tick()
                    XM.breakBox(box)
                    XM.stow()
                    return true
                end
                XM.stow()
                if tick() - w2.empty >= 10 or m >= 6 then
                    XM.store()
                    XM.doneKey = hk
                    XM.win = nil
                    XM.stop()
                    return false
                end
                SetTask("SubTask", "Christmas | Kiểm tra còn hộp quà nào không")
                task.wait(0.5)
                return true
            end
            return false
        end
        function XM.halfHour() return math.floor(os.time() / 1800) end
        function XM.materials()
            if tick() - (XM.matAt or 0) > 15 then
                XM.matAt = tick()
                XM.stock, XM.orn = XM.item("Christmas Stocking"), XM.item("Christmas Ornament")
            end
            return XM.stock or 0, XM.orn or 0
        end
        -- giữ lại phần cho Krampus rồi mới đổi thêm chuyến
        function XM.restockNeed()
            return (tonumber(XM.cfg().StockReserve) or 10) + (tonumber(XM.cfg().RestockCost) or 10)
        end
        function XM.hasWork()
            if XM.inHouse() or XM.windowKey() then return true end
            local fight = workspace:GetAttribute("ChristmasKrampusFight")
            if fight == "Open" or XM.arena() then return true end
            if XM.gifts() > 0 then return true end
            if XM.seenSlot ~= XM.halfHour() then return true end
            if XM.tradeCd < tick() then
                local stock, orn = XM.materials()
                if stock >= 10 and orn >= 30 and not fight then return true end
                if XM.santa.Round and stock >= XM.restockNeed() then return true end
            end
            return false
        end
        function XM.ready()
            if not XM.active() or SeaIndex ~= 3 then return false end
            local lv = tonumber(ScriptStorage.PlayerData.Level) or 0
            if lv < (tonumber(Config.Items and Config.Items.ChristmasMinLevel) or 0) then return false end
            if not XM.eventOn() then return false end
            return Config.Items.ChristmasFull ~= false or XM.hasWork()
        end
        getgenv().XmasPriority = function() return XM.ready() end
        function XM.afterGifts()
            if workspace:GetAttribute("ChristmasKrampusFight") == "Open" then
                SetTask("SubTask", "Christmas | Vào cổng Krampus")
                XM.tween(CFrame.new(XM.PORTAL))
                return
            end
            if XM.tradeCd < tick() and XM.item("Christmas Stocking") >= 10 and XM.item("Christmas Ornament") >= 30 and not workspace:GetAttribute("ChristmasKrampusFight") then
                XM.trade(XM.ELF, "ChristmasTreeElf", "Summon")
                return
            end
            if XM.tradeCd < tick() and XM.gifts() == 0 and XM.santa.Round and XM.item("Christmas Stocking") >= XM.restockNeed() then
                XM.trade(XM.SANTA, "ChristmasSanta", "Restock")
                return
            end
            local box = XM.giftBox()
            if box then XM.breakBox(box) return end
            SetTask("SubTask", "Christmas | Chờ quà")
            XM.tween(CFrame.new(XM.SANTA + Vector3.new(0, 60, 0)))
            if XM.seenSlot ~= XM.halfHour() and XM.LP:DistanceFromCharacter(XM.SANTA) < 120 then
                XM.statusAt = 0
                if XM.gifts() == 0 then XM.seenSlot = XM.halfHour() end
            end
        end
        function XM.step()
            local c, hrp, h = XM.chr()
            if not c or not hrp or not h then task.wait(1) return end
            if h.Health <= 0 then XM.stop() task.wait(1) return end
            if XM.inHouse() then XM.runHouse() return end
            if hrp.Position.Y < -1000 then
                SetTask("SubTask", "Christmas | Rời đảo dưới biển")
                XM.tween(CFrame.new(XM.SUB))
                if XM.LP:DistanceFromCharacter(XM.SUB) < 10 then
                    XM.stop()
                    XM.net["RF/SubmarineTransportation"]:InvokeServer("InitiateTeleport", "Tiki Outpost")
                    task.wait(5)
                end
                return
            end
            if XM.unsafe() then XM.flee() return end
            local foe = XM.getFoe()
            if foe then XM.hitFoe(foe) return end
            if XM.windowStep() then return end
            if XM.arena() then
                SetTask("SubTask", "Christmas | Chờ Krampus")
                XM.tween(CFrame.new(XM.arena() + Vector3.new(0, 60, 0)))
                return
            end
            if XM.gifts() > 0 then
                if not XM.chimney() and XM.LP:DistanceFromCharacter(XM.SANTA) <= 300 then
                    XM.afterGifts()
                    return
                end
                XM.enterChimney()
                return
            end
            XM.afterGifts()
        end
        function XM.hookEvents()
            if XM.hooked or not XM.remotes then return end
            XM.ev = XM.remotes:FindFirstChild("ChristmasEvent")
            if not XM.ev then return end
            XM.hooked = true
            XM.ev.OnClientEvent:Connect(function(t, a2, a3, a4, a5)
                pcall(function()
                    XM.log("EVENT " .. XM.show(t) .. " " .. XM.show(a2) .. " " .. XM.show(a3) .. " " .. XM.show(a4) .. " " .. XM.show(a5))
                    if t == "RoomHouse" then
                        XM.roomDeadline = tick()
                    elseif t == "RoomScene" then
                        XM.roomDeadline = tick()
                    elseif t == "ChimneyArrive" then
                        KaitunXmas.chimney = KaitunXmas.chimney + 1
                        XM.counted = false
                        XM.roomDeadline = tick()
                        XM.bells = {}
                        XM.roomFree, XM.finish, XM.globe = false, nil, nil
                        XM.smashCd = 0
                        XM.promptCd, XM.bellCd = {}, {}
                        task.delay(3, XM.dump, "house")
                        return
                    end
                    if t == "ChimneyRest" then XM.chimCd[a2] = a3 return end
                    if t == "RoomHouse" and (a3 == "Say" or a3 == "Reply") and a4 and XM.active() and CurrentTask == "ChristmasEvent" then
                        XM.ev:FireServer("RoomHouse", a4, true)
                        return
                    end
                    if a2 == "SnowGlobe" and a3 == "Guide" then
                        XM.globe = a5[2]:FindFirstChildWhichIsA("BasePart", true).Position
                    elseif a2 == "SnowGlobe" and a3 == "Cannon" then
                        XM.globe = nil
                        if CurrentTask == "ChristmasEvent" then task.spawn(XM.shootGlobe) end
                    elseif a2 == "Free" or a2 == "Hold" then
                        XM.roomFree = a2 == "Free"
                    elseif a2 == "Finish" then
                        if not XM.counted then
                            XM.counted = true
                            KaitunXmas.rooms = KaitunXmas.rooms + 1
                        end
                        XM.finish = XM.pos(a3)
                    elseif a2 == "Ring" then
                        XM.bells[a3] = a4 and XM.pos(a4.Spot)
                    end
                end)
            end)
        end
        function XM.eventOn()
            if not XM.remotes then return false end
            if not XM.remotes:FindFirstChild("ChristmasEvent") or not XM.remotes:FindFirstChild("ChristmasSanta") then return false end
            if not workspace:FindFirstChild("ChristmasGiftBoxes") then return false end
            return true
        end
        task.spawn(function()
            while not _G.Stop do
                pcall(XM.hookEvents)
                if CurrentTask == "ChristmasEvent" then pcall(XM.buyCandy) end
                task.wait(10)
            end
        end)
        FunctionsHandler.ChristmasEvent:RegisterMethod("Refresh", function() return XM.ready() end)
        FunctionsHandler.ChristmasEvent:RegisterMethod("Start", function()
            XM.hookEvents()
            if not XM.ev then return end
            SetTask("MainTask", "Auto Event Christmas")
            local ok, err = pcall(XM.step)
            if not ok then
                print("[Christmas] lỗi: " .. tostring(err))
                task.wait(1)
            end
        end)
    end
    -- [HOPFIND] Config.HopAPI.Find = tên mục tiêu: hop tới khi server có mục tiêu đó
    do
        local RS = game:GetService("ReplicatedStorage")
        local CASTLE = Vector3.new(-5543.53, 313.80, -2964.26)
        local function want() return Config.HopAPI and Config.HopAPI.Find or "" end
        local function present(name)
            if name == "Full Moon" then return CheckFullMoon() end
            if name == "Mirage" then return workspace.Map:FindFirstChild("MysticIsland") ~= nil end
            if name == "Pirate Raid" then
                for _, m in ipairs(workspace.Enemies:GetChildren()) do
                    local root = m:FindFirstChild("HumanoidRootPart")
                    if root and (root.Position - CASTLE).Magnitude < 700 then return true end
                end
                return false
            end
            if name == "Legendary Sword" then
                -- không kiểm tra được trong game: ở lại 5 phút sau mỗi lần hop
                return os.time() - (Storage:Get("LegendaryHopAt") or 0) < 300
            end
            return (workspace.Enemies:FindFirstChild(name) or RS:FindFirstChild(name)) ~= nil
        end
        FunctionsHandler.HopFind:Register()
        FunctionsHandler.HopFind:RegisterMethod("Refresh", function()
            local name = want()
            if name == "" or SeaIndex == 1 then return nil end
            if name == "Legendary Sword" and (Config.HopAPI.Custom.legendary or "") == "" then return nil end
            if present(name) then return nil end
            return name
        end)
        FunctionsHandler.HopFind:RegisterMethod("Start", function(name)
            SetTask("MainTask", "Hop tìm " .. name)
            if name == "Legendary Sword" then
                Storage:Set("LegendaryHopAt", os.time())
                Storage:Save()
            end
            HopTag(name)
            task.wait(1)
        end)
    end
    FunctionsHandler.CollectDrops:RegisterMethod("Refresh", function()
        local k = {}
        for h in pairs(ScriptStorage.Backpack) do k[FruitIdToName(h)] = h end
        for _, h in pairs(workspace:GetChildren()) do
            if string.find(h.Name, 'Fruit') and not a:FindFirstChild(h.Name) and h:FindFirstChild("Handle") and not k[tostring(h)] and not ScriptStorage.Backpack[FruitNameToId(tostring(h))] then
                local maxDist = (Config and Config.Configuration and Config.Configuration.CollectDropsMaxDist) or 150
                local okDist = true
                pcall(function() okDist = CaculateDistance(h:GetModelCFrame()) <= maxDist end)
                if okDist then
                    FunctionsHandler.CollectDrops:Set('CurrentProgressLevel', h)
                    return h
                end
            end
        end
    end)
    FunctionsHandler.CollectDrops:RegisterMethod('Start', function()
        local k = FunctionsHandler.CollectDrops:Get('CurrentProgressLevel')
        FunctionsHandler.CollectDrops:Set('CurrentProgressLevel', nil)
        if k then
            SetTask('SubTask', '📦 Collecting: ' .. tostring(k))
            SetTask("MainTask", "Auto Collect Drop Items - " .. tostring(k))
            TweenController.Create(k:GetModelCFrame())
        end
    end)
    FunctionsHandler.UtillyItemsActivitation:RegisterMethod('Refresh', function()
        if os.time() - timeee < 20 then return end
        if not SpecialItems then
            SpecialItems = {}
            local k = {}
            IceAdmiralPassed = true
            if not ScriptStorage.Backpack.Rengoku then
                table.insert(SpecialItems, "Hidden Key")
                IceAdmiralPassed = false
            end
            if SeaIndex == 2 and Services.Workspace.Map.IceCastle.Hall.LibraryDoor:FindFirstChild("PhoeyuDoor") then
                table.insert(SpecialItems, 'Library Key')
                IceAdmiralPassed = false
            end
            if IceAdmiralPassed then table.insert(k, 'Awakened Ice Admiral') end
            local h = not ScriptStorage.Melees['Sharkman Karate'] and Remotes.CommF_:InvokeServer("BuySharkmanKarate", true)
            SharkmanPassed = typeof(h) == 'string'
            if typeof(h) == "string" then
                table.insert(SpecialItems, 'Water Key')
            else
                TidePassed = true
                table.insert(k, 'Tide Keeper')
            end
            if ScriptStorage.Backpack.Yama then
                table.insert(k, "Deandre")
                table.insert(k, 'Urban')
                table.insert(k, 'Diablo')
            end
            local function h()
                local X = {}
                for _, w in pairs(BossesOrder) do
                    local D = true
                    for _, y in pairs(k) do if y == w then D = false end end
                    if D then table.insert(X, w) end
                end
                local k = #X
                for w = 1, k - 1 do
                    for D = 1, k - w do
                        local k = key and tostring(X[D][key]):lower() or tostring(X[D]):lower()
                        local w = key and tostring(X[D + 1][key]):lower() or tostring(X[D + 1]):lower()
                        if k > w then X[D], X[D + 1] = X[D + 1], X[D] end
                    end
                end
                return X
            end
            BossesOrder = h()
            for k, h in pairs(DropItemData) do
                if not ScriptStorage.Backpack[k] and SeaIndex == h.Sea then
                    if ScriptStorage.PlayerData.Level >= h.Level then
                        BossesOrderLevel[h.Boss] = h.Level
                        table.insert(BossesOrder, h.Boss)
                    end
                end
            end
            if FunctionsHandler.Trevor:Get("IsCompleted") and not Storage:Get('SwanDefeated') then
                BossesOrderLevel["Don Swan"] = 1100
                table.insert(BossesOrder, 'Don Swan')
                if SeaIndex == 2 and ScriptStorage.PlayerData.Level > 1500 and not ScriptStorage.Enemies['Don Swan'] then
                    alert("Don Swan", 'Hopping for Don Swan')
                    Hop()
                end
            end
        end
        for _, k in pairs(SpecialItems) do
            if ScriptStorage.Tools[k] then
                FunctionsHandler.UtillyItemsActivitation:Set('CurrentProgressLevel', k)
                return k
            end
        end
        if SeaIndex == 3 and (ScriptStorage.Melees["Death Step"] or 0) >= 400 and (ScriptStorage.Melees["Black Leg"] or 0) >= 400 and ScriptStorage.PlayerData.Beli >= 2500000 and ScriptStorage.PlayerData.Fragments >= 5000 and not ScriptStorage.Melees['Electric Claw'] then
            FunctionsHandler.UtillyItemsActivitation:Set('CurrentProgressLevel', "Previous Hero")
            return 'Previous Hero'
        end
        if ScriptStorage.Tools["Red Key"] then
            FunctionsHandler.UtillyItemsActivitation:Set("CurrentProgressLevel", "Red Key")
            return 'Red Key'
        end
        if ScriptStorage.Tools['Hallow Essence'] then
            FunctionsHandler.UtillyItemsActivitation:Set("CurrentProgressLevel", 'Soul Reaper Spawner')
            FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Fire Essence")
            return "Soul Reaper Spawner"
        end
        if ScriptStorage.Tools['Fire Essence'] then
            FunctionsHandler.UtillyItemsActivitation:Set('CurrentProgressLevel', "Uzoth")
            return 'Uzoth'
        end
    end)
    FunctionsHandler.UtillyItemsActivitation:RegisterMethod('Start', function()
        local k = FunctionsHandler.UtillyItemsActivitation:Get("CurrentProgressLevel")
        if k == 'Hidden Key' then
            SetTask('SubTask', '🔑 Using Hidden Key for Rengoku')
            Remotes.CommF_:InvokeServer("OpenRengoku")
        elseif k == 'Water Key' then
            SetTask('SubTask', '🔑 Using Water Key for Sharkman Karate')
            FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Water Key")
            Remotes.CommF_:InvokeServer("BuySharkmanKarate", true)
            Remotes.CommF_:InvokeServer("BuySharkmanKarate")
        elseif k == "Library Key" then
            SetTask('SubTask', '🔑 Using Library Key')
            Remotes.CommF_:InvokeServer("OpenLibrary")
            Services.Workspace.Map.IceCastle.Hall.LibraryDoor:FindFirstChild("PhoeyuDoor"):Destroy()
        elseif k == "Red Key" then
            SetTask('SubTask', '🔑 Submitting Red Key to scientist')
            alert('Red Key', "Submitting red key to the scienctist.")
            Remotes.CommF_:InvokeServer('CakeScientist', "Check")
            ScriptStorage.Tools["Red Key"]:Destroy()
        elseif k == 'Previous Hero' then
            SetTask('SubTask', '⚡ Buying Electric Claw from Previous Hero')
            Remotes.CommF_:InvokeServer('BuyElectricClaw', "Start")
            task.wait(3)
            repeat
                task.wait()
                TweenController.Create(CFrame.new(-12548.0, 332.378 + math.random(-2.0, 2), -7617.0))
            until CaculateDistance(CFrame.new(-12548.0, 332.378, -7617.0)) < 30
            Data = MeleePrices["Electric Claw"]
            Data.Buy(1)
            FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call('Melee')
        elseif k == "Uzoth" then
            SetTask('SubTask', '🔥 Using Fire Essence for Dragon Talon')
            print('Use Fire Essence')
            Remotes.CommF_:InvokeServer("BuyDragonTalon", true)
            Remotes.CommF_:InvokeServer('BuyDragonTalon')
            IsFireEssenceGave = true
            Report("Fire Essence Used")
        elseif k == "Soul Reaper Spawner" then
            SetTask('SubTask', '💀 Using Hallow Essence to spawn Soul Reaper')
            print("Use Hallow Essence")
            if CaculateDistance(workspace.Map["Haunted Castle"].Summoner.Detection.CFrame) < 100 then SpecialItems = nil end
            TweenController.Create(workspace.Map["Haunted Castle"].Summoner.Detection.CFrame)
        end
    end)
    FunctionsHandler.Trevor:RegisterMethod('GetFruit', function()
        for _, k in pairs(ScriptStorage.Backpack) do
            if string.find(FruitIdToName(k.Name), " Fruit") then
                if k.Value and k.Value > 1000000 and k.Value < 2500000 then return k end
            end
        end
    end)
    FunctionsHandler.Trevor:RegisterMethod('Refresh', function()
        if FunctionsHandler.Trevor:Get('IsCompleted') or os.time() - timeee < 1 then return end
        if ScriptStorage.PlayerData.Level < 1100 then return end
        local k = FunctionsHandler.Trevor.Methods.GetFruit:Call()
        if k then FunctionsHandler.Trevor:Set('Fruit', k) end
        TrevorDebounce = os.time()
        if not FunctionsHandler.Trevor:Get('IsCompleted') then
            FunctionsHandler.Trevor:Set('IsCompleted', (Remotes.CommF_:InvokeServer("TalkTrevor", "1") == 0))
        end
        return not FunctionsHandler.Trevor:Get("IsCompleted") and k
    end)
    FunctionsHandler.Trevor:RegisterMethod("Start", function()
        alert('[ cac ]', "Pulling fruit for trevor...")
        local k = FunctionsHandler.Trevor:Get("Fruit")
        FunctionsHandler.Trevor:Set('Fruit', nil)
        table.insert(ScriptStorage.IgnoreStoreFruits, k.Name)
        Remotes.CommF_:InvokeServer('LoadFruit', k.Name)
        task.wait()
        FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call(FruitIdToName(k.Name))
        Remotes.CommF_:InvokeServer('TalkTrevor', '1')
        Remotes.CommF_:InvokeServer('TalkTrevor', "2")
        Remotes.CommF_:InvokeServer("TalkTrevor", "3")
        task.wait(1)
        FunctionsHandler.Trevor:Set('IsCompleted', true)
    end)
    FunctionsHandler.ThirdSeaPuzzle:RegisterMethod("Refresh", function()
        if ScriptStorage.PlayerData.Level < 1500 or SeaIndex ~= 2 then return end
        if nil == FunctionsHandler.ThirdSeaPuzzle:Get('State') then
            ZQuestProgress = Remotes.CommF_:InvokeServer("ZQuestProgress", 'Check')
            print('ZQuestProgress', ZQuestProgress)
            FunctionsHandler.ThirdSeaPuzzle:Set("State", ZQuestProgress == 0)
        end
        return FunctionsHandler.ThirdSeaPuzzle:Get('State')
    end)
    FunctionsHandler.ThirdSeaPuzzle:RegisterMethod('Start', function()
        local k = FunctionsHandler.ThirdSeaPuzzle:Get("State")
        SetTask('SubTask', '🧩 Sea3: Starting ZQuest...')
        alert('1093', "start")
        if k then
            alert('1095', "case test")
            repeat
                task.wait(1)
                alert('1096', 'fire')
                print('StartResponse', Remotes.CommF_:InvokeServer("ZQuestProgress", "Begin"))
                zTries = (zTries or 0) + 1
            until CaculateDistance(Vector3.new(0, 0, 0)) > 20000 or zTries >= 60 or _G.Stop
            zTries = 0
            if CaculateDistance(Vector3.new(0, 0, 0)) <= 20000 then return end
            task.spawn(function()
                alert("1098", "rejoin")
                task.wait(15)
                AxiomHop()
            end)
            alert("attack")
            -- [QM-FARM] PHASE8 vòng cũ không thoát được, chặn Raid/Safe Mode
            while task.wait() and not _G.Stop and not SafeGuard.active and not TaskArbiter:InRaid() do
                CombatController.Attack("rip_indra")
            end
        end
    end)
    FunctionsHandler.Yama:RegisterMethod('Refresh', function()
        if SeaIndex ~= 3 then return end
        if ScriptStorage.Backpack.Yama then return end
        if not FunctionsHandler.Yama:Get("EliteCount") then
            FunctionsHandler.Yama:Set("EliteCount", Remotes.CommF_:InvokeServer("EliteHunter", "Progress"))
        end
        if FunctionsHandler.Yama:Get('EliteCount') >= 30 then return true end
    end)
    FunctionsHandler.Yama:RegisterMethod("Start", function()
        SetTask('SubTask', '🗡️ Getting Yama...')
        repeat
            task.wait()
            TweenController.Create(game:GetService("ReplicatedStorage").FakeIslands.Waterfall:GetModelCFrame())
        until workspace.Map:FindFirstChild("Waterfall") and workspace.Map.Waterfall:FindFirstChild("SealedKatana")
        fireclickdetector(workspace.Map.Waterfall.SealedKatana.Hitbox.ClickDetector)
    end)
    FunctionsHandler.PirateRaid:RegisterMethod("Refresh", function()
        local k = FunctionsHandler.PirateRaid:Get('Senque')
        return k and os.time() - k < 500
    end)
    FunctionsHandler.PirateRaid:RegisterMethod("Start", function()
        local k = GetMonAsSortedRange()
        local h = Vector3.new(-5543.5327148438, 313.80062866211, -2964.2585449219)
        if k[1] then
            local X, w = k[1]:FindFirstChild("Humanoid"), k[1]:FindFirstChild("HumanoidRootPart")
            if w and X and X.Health > 0 and CaculateDistance(w.CFrame, h) < 500 then
                CombatController.Attack(k[1].Name)
                return
            end
        end
        TweenController.Create(h)
    end)
    local _SgSpecialItems = {
        "God's Chalice", "Fist of Darkness", "Sweet Chalice",
        "Hallow Essence", "Mirror Fractal"
    }
    local function _SgHasSpecialItem()
        local bp = LocalPlayer:FindFirstChild("Backpack")
        local char = LocalPlayer.Character
        for _, name in ipairs(_SgSpecialItems) do
            if bp and bp:FindFirstChild(name) then return true, name end
            if char and char:FindFirstChild(name) then return true, name end
        end
        return false, nil
    end
    local function _SgGetChests()
        local chests = {}
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("BasePart") and obj.Parent
               and string.find(string.lower(obj.Name), "chest") then
                table.insert(chests, obj)
            end
        end
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            local pos = hrp.Position
            table.sort(chests, function(a, b)
                if a and b and a.Parent and b.Parent then
                    return (pos - a.Position).Magnitude < (pos - b.Position).Magnitude
                end
                return false
            end)
        end
        return chests
    end
    local function _SgCollectChest(chest)
        pcall(function()
            if not chest or not chest.Parent then return end
            local char = LocalPlayer.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if not hrp then return end
            for _, v in ipairs(char:GetDescendants()) do
                if v:IsA("BasePart") then v.CanCollide = false end
            end
            local targetCF = chest.CFrame + Vector3.new(0, 3, 0)
            TweenController.Create(targetCF)
            task.wait(0.35)
            if firetouchinterest then
                firetouchinterest(hrp, chest, 0)
                task.wait()
                firetouchinterest(hrp, chest, 1)
            end
        end)
    end
    local _SgChestPhaseDone = false
    local function _SgHopServer()
        SetTask("MainTask", "🎸 Soul Guitar | Hop server")
        AxiomHop()
        _SgChestPhaseDone = false
    end
    local function _SgRunChestBatch()
        local hasItem, itemName = _SgHasSpecialItem()
        if hasItem then
            SetTask("MainTask", "🎸 Auto Chest: Found " .. itemName .. " — dừng")
            return false
        end
        if ScriptStorage.Backpack["Skull Guitar"] then
            return false
        end
        local chests = _SgGetChests()
        SetTask("SubTask", "🎸 Auto Chest: " .. #chests .. " rương còn lại")
        if #chests == 0 then
            return false
        end
        for _, chest in ipairs(chests) do
            if _G.Stop then return false end
            local hasMid, nameMid = _SgHasSpecialItem()
            if hasMid then
                SetTask("MainTask", "🎸 Auto Chest: Found " .. nameMid)
                return false
            end
            if chest and chest.Parent then
                SetTask("MainTask", "🎸 Collecting: " .. chest.Name)
                _SgCollectChest(chest)
                task.wait(0.2)
            end
        end
        return #_SgGetChests() > 0
    end
    FunctionsHandler.SoulGuitar:RegisterMethod("Refresh", function()
        if not Config.Items.SoulGuitar then return end
        if ScriptStorage.Backpack['Skull Guitar'] then return end
        if ScriptStorage.PlayerData.Level < 2300 then return end
        local ectoCount = (ScriptStorage.Backpack['Ectoplasm'] or {Count = 0}).Count or 0
        local bonesCount = (ScriptStorage.Backpack['Bones'] or {Count = 0}).Count or 0
        local frags = ScriptStorage.PlayerData.Fragments or 0
        if ectoCount < 250 then
            _SgChestPhaseDone = false
            return 1
        end
        if not ScriptStorage.Backpack['Dark Fragment'] then
            if ScriptStorage.Backpack['Fist of Darkness'] then
                return 10
            end
            local hcfg = Config.HopAPI
            if not (type(hcfg) == "table" and (hcfg.Enabled == false or hcfg.Darkbeard == false)) then
                return 11
            end
            if not _SgChestPhaseDone then
                local chests = _SgGetChests()
                if #chests > 0 then
                    return 9
                else
                    _SgChestPhaseDone = true
                    SetTask("MainTask", "🎸 Soul Guitar | Hết rương, hop server để tìm Fist of Darkness")
                    task.spawn(_SgHopServer)
                    return
                end
            else
                _SgChestPhaseDone = false
                return 9
            end
        end
        if SeaIndex ~= 3 then
            SetTask('MainTask', '🎸 Soul Guitar: Teleport to Sea 3')
            Remotes.CommF_:InvokeServer("TravelZou")
            return
        end
        SoulGuitarProcess = Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", 'Check')
        if not SoulGuitarProcess then
            Remotes.CommF_:InvokeServer("gravestoneEvent", 2)
            if not CheckFullMoon() then
                return 12
            end
            return 7
        end
        if not SoulGuitarProcess.Swamp      then return 2
        elseif not SoulGuitarProcess.Gravestones then return 3
        elseif not SoulGuitarProcess.Ghost  then return 4
        elseif not SoulGuitarProcess.Trophies   then return 5
        elseif not SoulGuitarProcess.Pipes  then return 6
        elseif bonesCount >= 500 and frags >= 5000 and not ScriptStorage.Backpack["Skull Guitar"] then
            return 8
        end
    end)
    FunctionsHandler.SoulGuitar:RegisterMethod('Start', function(k)
        if k == 9 then
            SetTask("MainTask", "🎸 Soul Guitar | Auto Chest: Nhặt rương...")
            local hasMore = _SgRunChestBatch()
            if not hasMore then
                _SgChestPhaseDone = true
            end
        elseif k == 11 then
            if SeaIndex ~= 2 then
                SetTask('MainTask', '🎸 Soul Guitar: Về Sea 2 tìm Darkbeard')
                pcall(function() Remotes.CommF_:InvokeServer("TravelDressrosa") end)
                task.wait(5)
                return
            end
            local boss = workspace.Enemies:FindFirstChild("Darkbeard")
            local bh = boss and boss:FindFirstChild("Humanoid")
            local br = boss and boss:FindFirstChild("HumanoidRootPart")
            if boss and bh and br and bh.Health > 0 then
                SetTask('MainTask', '🎸 Soul Guitar: Đánh Darkbeard lấy Dark Fragment')
                SetTask('SubTask', 'Darkbeard HP ' .. math.floor(bh.Health / math.max(bh.MaxHealth, 1) * 100) .. '%')
                TweenController.Create(br.CFrame + Vector3.new(0, 30, 0))
                CombatController.Attack("Darkbeard")
            else
                SetTask('MainTask', '🎸 Soul Guitar: Hop tìm Darkbeard')
                HopTag("Darkbeard")
            end
        elseif k == 12 then
            SetTask('MainTask', '🎸 Soul Guitar: Hop tìm server Full Moon')
            if Config.HopAPI and (Config.HopAPI.Enabled == false or Config.HopAPI.FullMoon == false) then
                _SgHopServer()
            else
                HopTag("Full Moon")
            end
        elseif k == 10 then
            SetTask('SubTask', '🎸 Soul Guitar: Summon Blackbeard')
            local darkArenaPos = CFrame.new(-1742.0, 241.0, 1290.0)
            TweenController.Create(darkArenaPos)
            task.wait(1)
            pcall(function()
                Remotes.CommF_:InvokeServer("Blackbeard", "Spawn")
            end)
            task.wait(1)
            SetTask('MainTask', '🎸 Soul Guitar: Đánh Blackbeard để lấy Dark Fragment')
            CombatController.Attack("Blackbeard")
        elseif k == 7 then
            SetTask('SubTask', '🎸 Soul Guitar: Full moon gravestone')
            while CaculateDistance(CFrame.new(-8654.0, 140, 6167)) > 5 do
                task.wait()
                TweenController.Create(CFrame.new(-8654.0, 140, 6167))
            end
            SoulGuitarProcess = Remotes.CommF_:InvokeServer("gravestoneEvent", 2, true)
        elseif k == 1 then
            if SeaIndex ~= 2 then
                SetTask("SubTask", '🎸 Soul Guitar: Teleport Sea 2 để farm ectoplasm')
                SetTask("MainTask", 'Teleport to second sea to farm ectoplasm')
                Remotes.CommF_:InvokeServer("TravelDressrosa")
                return
            else
                local ecto = (ScriptStorage.Backpack['Ectoplasm'] or {Count = 0}).Count or 0
                SetTask("SubTask", '🎸 Soul Guitar: Farming Ectoplasm (' .. ecto .. '/250)')
                SetTask("MainTask", "Soul Guitar | Ectoplasm " .. ecto .. "/250")
                CombatController.Attack({"Ship Deckhand", "Ship Engineer", 'Ship Steward', "Ship Officer"})
                return
            end
        elseif k == 2 then
            SetTask('SubTask', '🎸 Soul Guitar: Kill Living Zombies (Swamp)')
            TTL9 = TTL9 or 0
            if os.time() ~= LastestTime1 then
                TTL9 = TTL9 + 1
                LastestTime1 = os.time()
            end
            if TTL9 > 60 then _SgHopServer() return end
            local zombies = {}
            for _, enemy in ipairs(Services.Workspace.Enemies:GetChildren()) do
                if enemy.Name == "Living Zombie" then
                    table.insert(zombies, enemy)
                end
            end
            if #zombies < 6 then
                SetTask('MainTask', 'Soul Guitar: Waiting Living Zombies (' .. #zombies .. '/6)')
                TweenController.Create(ScriptStorage.MobRegions["Living Zombie"][1] + Vector3.new(0, 30, 0))
            else
                local startT = os.time()
                for idx, zombie in ipairs(zombies) do repeat
                    local hum  = zombie:FindFirstChild("Humanoid")
                    local root = zombie:FindFirstChild("HumanoidRootPart")
                    if not hum or not root then break end
                    while task.wait() and hum.Health > 7000 do
                        SetTask('MainTask', 'Soul Guitar: Weakening zombie ' .. idx .. '/' .. #zombies)
                        FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call('Melee')
                        if os.time() - startT > 60 then _SgHopServer() return end
                        TweenController.Create(root.CFrame + Vector3.new(0, 50, 0))
                        pcall(function() _G.FastAttack = os.time() end)
                    end
                 until true end
                SetTask("MainTask", 'Soul Guitar: Finishing all Living Zombies')
                local killT = os.time()
                while workspace.Enemies:FindFirstChild("Living Zombie") and task.wait() do
                    if os.time() - killT > 60 then _SgHopServer() return end
                    CombatController.Attack('Living Zombie')
                end
                TTL9 = 0
            end
        elseif k == 3 then
            SetTask('SubTask', '🎸 Soul Guitar: Placard puzzle')
            local castle = workspace.Map["Haunted Castle"]
            while CaculateDistance(CFrame.new(-8800.0, 178, 6033)) > 10 do
                task.wait()
                SetTask("MainTask", "Soul Guitar: Completing placards...")
                TweenController.Create(CFrame.new(-8800.0, 178, 6033))
            end
            for placadName, dir in pairs({
                Placard1 = "Right", Placard2 = "Right", Placard3 = "Left",
                Placard4 = "Right", Placard5 = "Left", Placard6 = "Left", Placard7 = "Left"
            }) do
                pcall(function() fireclickdetector(castle[placadName][dir].ClickDetector) end)
            end
        elseif k == 4 then
            SetTask('SubTask', '🎸 Soul Guitar: Ghost task')
            Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", "Ghost")
        elseif k == 5 then
            SetTask('SubTask', '🎸 Soul Guitar: Trophy puzzle')
            if CaculateDistance(CFrame.new(-9530.0126953125, 6.104853630065918, 6054.83349609375)) > 30 then
                TweenController.Create(CFrame.new(-9530.0126953125, 6.104853630065918, 6054.83349609375))
            else
                local tablet = workspace.Map['Haunted Castle'].Tablet
                for _, segName in pairs(BlankTablets) do
                    local seg = tablet[segName]
                    if seg and seg.Line.Rotation.Z ~= 0 then
                        repeat task.wait() fireclickdetector(seg.ClickDetector)
                        until seg.Line.Rotation.Z == 0
                    end
                end
                for segName, trophyName in pairs(Trophy) do
                    pcall(function()
                        local handle = workspace.Map["Haunted Castle"].Trophies.Quest[trophyName].Handle
                        local rotPart = tostring(handle.CFrame):split(", ")[4]
                        local targetRot = (rotPart == "1" or rotPart == "-1") and "90" or "180"
                        local seg = tablet[segName]
                        if seg and not string.find(tostring(seg.Line.Rotation.Z), targetRot) then
                            repeat task.wait() fireclickdetector(seg.ClickDetector)
                            until string.find(tostring(seg.Line.Rotation.Z), targetRot)
                        end
                    end)
                end
            end
        elseif k == 6 then
            SetTask('SubTask', '🎸 Soul Guitar: Pipe puzzle')
            for pipeName, colorName in pairs(Pipes) do
                pcall(function()
                    local pipe = workspace.Map['Haunted Castle']['Lab Puzzle'].ColorFloor.Model[pipeName]
                    if pipe and pipe.BrickColor.Name ~= colorName then
                        repeat task.wait() fireclickdetector(pipe.ClickDetector)
                        until pipe.BrickColor.Name == colorName
                    end
                end)
            end
            Remotes.CommF_:InvokeServer('soulGuitarBuy')
        elseif k == 8 then
            SetTask('SubTask', '🎸 Soul Guitar: Buying Skull Guitar')
            Remotes.CommF_:InvokeServer('soulGuitarBuy')
        end
    end)
    FunctionsHandler.Tushita:RegisterMethod("Refresh", function()
        if ScriptStorage.Backpack.Tushita then return end
        if ScriptStorage.PlayerData.Level < 2000 then return end
        if SeaIndex ~= 3 then return end
        TushitaProgress = TushitaProgress or Remotes.CommF_:InvokeServer("TushitaProgress")
        if not TushitaProgress.OpenedDoor then
            if ScriptStorage.Enemies["rip_indra True Form"] then
                TushitaProgress = nil
                return 1
            end
        else
            if ScriptStorage.Enemies['Longma'] then
                TushitaProgress = nil
                return 2
            end
        end
    end)
    FunctionsHandler.Tushita:RegisterMethod('Start', function(k)
        if k == 1 then
            SetTask('SubTask', '🗡️ Tushita: Placing torches (Step 1)')
            alert('Auto Tushita', 'Placing torches...')
            TweenController.Create(CFrame.new(5714, math.random(19, 21), 256))
            if ScriptStorage.Tools["Holy Torch"] then
                for W = 1, 5 do Remotes.CommF_:InvokeServer("TushitaProgress", "Torch", W) end
                return true
            end
        elseif k == 2 then
            SetTask('SubTask', '🗡️ Tushita: Defeating Longma (Step 2)')
            alert("Auto Tushita", "Defeating Longma")
            CombatController.Attack("Longma")
        end
    end)
    FunctionsHandler.CursedDualKatana:RegisterMethod("Refresh", function()
        if not Config.Items.CursedDualKatana then return end
        local k = ScriptStorage.Backpack
        if ScriptStorage.PlayerData.Level < 2200 then return end
        if k["Cursed Dual Katana"] then return end
        if not k.Tushita or (k.Tushita.Mastery or 0) < 350 or not k.Yama or (k.Yama.Mastery or 0) < 350 then
            return {"trainSwords"}
        end
        if SeaIndex ~= 3 then return end
        local k = CdkProgess or Remotes.CommF_:InvokeServer("CDKQuest", 'Progress') or 'uwu'
        if not k or k == 'uwu' then return end
        if workspace.Map.Turtle.Cursed:FindFirstChild("Breakable") then
            alert('Cursed Dual Katana', 'Open Door')
            return {"break"}
        end
        local W = {Good = 'Tushita', Evil = 'Yama'}
        if k.Good == 4 and k.Evil == 4 then
            print("burn 2")
            return {'burn 2'}
        end
        if k.Good == 3 or k.Evil == 3 then
            print('burn 1')
            return {"burn"}
        end
        if k.Opened then
            for h, X in pairs(k) do
                if h ~= 'Opened' and h ~= "Finished" and X < 3 then
                    print(h, X)
                    ScriptStorage.CdkCache = {h, X + 1}
                    if not ScriptStorage.Tools[W[h]] then Remotes.CommF_:InvokeServer('LoadItem', W[h]) end
                    alert("Cursed Dual Katana", "Start " .. tostring(W[h]) .. ' ' .. tostring(h))
                    Remotes.CommF_:InvokeServer('CDKQuest', 'StartTrial', h)
                    SetTask("MainTask", "Cursed Dual Katana - " .. tostring(W[h]) .. ' ' .. tostring(h))
                    return false
                end
            end
        end
        local k = ScriptStorage.CdkCache
        if not k then return end
        local W, h = k[1], k[2]
        if W == "Evil" and h == 3 then
            local HALLOW_SUMMON_CF = CFrame.new(-8932.86, 143.258, 6063.31)
            if ScriptStorage.Enemies['Soul Reaper'] then
                return k
            end
            local hasHallow = ScriptStorage.Backpack["Hallow Essence"]
                or (LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Hallow Essence"))
            if hasHallow then
                SetTask('SubTask', 'CDK Quest / Dùng Hallow Essence triệu hồi Soul Reaper')
                TweenController.Create(HALLOW_SUMMON_CF)
                if CaculateDistance(HALLOW_SUMMON_CF) <= 8 then
                    FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Hallow Essence")
                end
                return
            else
                local bonesCount = Remotes.CommF_:InvokeServer("Bones", "Check")
                SetTask('SubTask', 'CDK Quest / Farm Bones cho Hallow Essence (' .. tostring(bonesCount) .. '/500)')
                if BoneRollStep("Hallow Essence", "CDK Quest") then return end
                if not ScriptStorage.Enemies["Reborn Skeleton"] and not ScriptStorage.Enemies["Living Zombie"]
                    and not ScriptStorage.Enemies["Demonic Soul"] and not ScriptStorage.Enemies["Posessed Mummy"] then
                    SetTask('SubTask', 'CDK Quest / Di chuyển tới Haunted Castle farm Bones')
                    TweenController.Create(HAUNTED_CASTLE_BONES_CF)
                    return
                end
                CombatController.Attack({"Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy"})
                return
            end
        elseif W == 'Good' then
            if h == 2 then
                SetTask("SubTask", 'CDK Quest / Waiting until pirate raid started')
                return
            elseif h == 3 and not ScriptStorage.Enemies["Cake Queen"] then
                HopTag("Cake Queen")
                SetTask('SubTask', "CDK Quest / Waiting until Cake Queen boss spawned")
                return
            end
        end
        return k
    end)
    FunctionsHandler.CursedDualKatana:RegisterMethod("GetHazeMon", function()
        local k = {}
        for _, W in pairs(LocalPlayer.QuestHaze:GetChildren()) do if W.Value > 0 then table.insert(k, W) end end
        table.sort(k, function(W, h) return CaculateDistance(W:GetAttribute('Position')) < CaculateDistance(h:GetAttribute('Position')) end)
        return tostring(k[1])
    end)
    FunctionsHandler.CursedDualKatana:RegisterMethod("DoDimension", function(k)
        local mapName = string.gsub(k, ' ', "")
        local t0 = os.time()
        PortalBrick, ExitDoor = nil, nil
        local VIM = game:GetService("VirtualInputManager")
        local hrp = function() return LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") end
        repeat
            task.wait()
            if os.time() - t0 > 60 then return end
            local r = hrp()
            if r then pcall(TweenController.Create, r.CFrame) end
        until os.time() - TorchEnabledTime < 10 or workspace.Map:FindFirstChild(mapName)
        local loopStart = os.time()
        local exitDoor, brick
        repeat
            task.wait(0.1)
            if os.time() - loopStart > 300 then break end
            local dim = workspace.Map:FindFirstChild(mapName)
            if not dim then
                SetTask('SubTask', 'CDK | Chờ ' .. mapName .. ' load...')
            else
                SetTask('SubTask', 'CDK | ' .. mapName .. ' — đốt torch / diệt quái')
                for _, h in pairs(dim:GetChildren()) do
                    if string.find(h.Name, "Torch") then
                        local prompt = h:FindFirstChild("ProximityPrompt", true)
                        if prompt and prompt.Enabled then
                            local r = hrp()
                            if r then
                                pcall(TweenController.Cancel)
                                local ok, cf = pcall(function() return h:IsA("BasePart") and h.CFrame or h:GetPivot() end)
                                if ok and cf then r.CFrame = cf + Vector3.new(0, 3, 0) end
                                prompt.HoldDuration = 0
                                task.wait(0.5)
                                pcall(function()
                                    VIM:SendKeyEvent(true, "E", 0, game)
                                    VIM:SendKeyEvent(false, "E", 0, game)
                                end)
                                pcall(fireproximityprompt, prompt)
                                task.wait(0.5)
                            end
                        end
                    end
                end
                for _, mob in pairs(workspace.Enemies:GetChildren()) do
                    local mh = mob:FindFirstChild("HumanoidRootPart")
                    local mhum = mob:FindFirstChild("Humanoid")
                    if mh and mhum and mhum.Health > 0 and CaculateDistance(mh.CFrame) < 1000 then
                        pcall(CombatController.Attack, mob.Name)
                        break
                    end
                end
                exitDoor = dim:FindFirstChild("Exit")
                if exitDoor then
                    brick = tostring(exitDoor.BrickColor)
                    ExitDoor, PortalBrick = exitDoor, brick
                end
            end
        until brick == 'Olive' or brick == "Cloudy grey"
        if ExitDoor then
            local tExit = os.time()
            DoneCdkTick = 0
            while os.time() - DoneCdkTick > 15 and os.time() - tExit < 60 do
                task.wait()
                pcall(TweenController.Create, ExitDoor.CFrame + Vector3.new(0, math.random(1, 5), 0))
            end
        end
        Hop()
    end)
    FunctionsHandler.CursedDualKatana:RegisterMethod("Start", function(k)
        local W = workspace.Map.Turtle.Cursed
        if k[1] == "trainSwords" then
            local bp = ScriptStorage.Backpack
            local tushitaMastery = bp.Tushita and bp.Tushita.Mastery or 0
            local yamaMastery    = bp.Yama and bp.Yama.Mastery or 0
            local swordToTrain = nil
            if not bp.Tushita then
                swordToTrain = "buy_tushita"
            elseif tushitaMastery < 350 then
                swordToTrain = "Tushita"
            elseif not bp.Yama then
                swordToTrain = "buy_yama"
            elseif yamaMastery < 350 then
                swordToTrain = "Yama"
            end
            if swordToTrain == "buy_tushita" or swordToTrain == "buy_yama" then
                SetTask('MainTask', 'CDK Prep | Chưa có ' .. (swordToTrain == "buy_tushita" and "Tushita" or "Yama") .. ' — chờ Tushita/Yama handler mua')
                return
            end
            SetTask('MainTask', string.format('CDK Prep | Tushita %d/350, Yama %d/350', tushitaMastery, yamaMastery))
            if swordToTrain then
                pcall(function()
                    FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call(swordToTrain)
                end)
            end
            if not ScriptStorage.Enemies["Reborn Skeleton"] and not ScriptStorage.Enemies["Living Zombie"]
                and not ScriptStorage.Enemies["Demonic Soul"] and not ScriptStorage.Enemies["Posessed Mummy"] then
                SetTask('SubTask', 'CDK Prep | Di chuyển tới Haunted Castle')
                TweenController.Create(HAUNTED_CASTLE_BONES_CF)
                return
            end
            CombatController.Attack({"Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy"})
            return
        end
        if k[1] == 'break' then
            SetTask('SubTask', '⚔️ CDK: Opening door')
            TweenController.Create(workspace.Map.Turtle.Cursed.Breakable.CFrame)
            Remotes.CommF_:InvokeServer('CDKQuest', "OpenDoor")
            Remotes.CommF_:InvokeServer("CDKQuest", "OpenDoor", true)
            workspace.Map.Turtle.Cursed.Breakable:Destroy()
            CdkProgess = nil
            return
        end
        if k[1] == "burn 2" then
            SetTask('SubTask', '⚔️ CDK: Burning pedestals (step 2)')
            if workspace.Map.Turtle.Cursed.Pedestal3.ProximityPrompt.Enabled then
                fireproximityprompt(workspace.Map.Turtle.Cursed.Pedestal3.ProximityPrompt)
                task.wait(1)
                pcall(function() LocalPlayer.Character.Humanoid.Health = 0 end)
                task.wait(5)
            else
                CDKAttempts = (CDKAttempts or 0) + 1
                TweenController.Create(CFrame.new(-12341.66796875, 603.3455810546875, -6550.6064453125))
                task.wait(3)
                pcall(function() LocalPlayer.Character.Humanoid.Health = 0 end)
                task.wait(3)
                if CDKAttempts > 5 then Hop() end
                CdkProgess = nil
            end
        elseif k[1] == "burn" then
            SetTask('SubTask', '⚔️ CDK: Burning pedestals')
            for W = 1, 3, 1 do
                local h = workspace.Map.Turtle.Cursed:FindFirstChild("Pedestal" .. W)
                if workspace.Map.Turtle.Cursed:FindFirstChild('Pedestal' .. W).ProximityPrompt.Enabled then
                    repeat
                        task.wait()
                        TweenController.Create(workspace.Map.Turtle.Cursed:FindFirstChild('Pedestal' .. W).CFrame)
                    until CaculateDistance(workspace.Map.Turtle.Cursed:FindFirstChild("Pedestal" .. W).CFrame) < 5
                    fireproximityprompt(workspace.Map.Turtle.Cursed:FindFirstChild("Pedestal" .. W).ProximityPrompt)
                    task.wait(3)
                    pcall(function() LocalPlayer.Character.Humanoid.Health = 0 end)
                end
                CdkProgess = nil
            end
        elseif k[1] == 'Evil' then
            if k[2] == 1 then
                SetTask('SubTask', '⚔️ CDK: Evil trial - Forest Pirate')
                local W = ScriptStorage.Enemies["Forest Pirate"]
                TweenController.Create((W and W.HumanoidRootPart.CFrame) or ScriptStorage.MobRegions["Forest Pirate"][0])
                CdkProgess = nil
            elseif k[2] == 2 then
                SetTask('SubTask', '⚔️ CDK: Evil trial - Haze monster')
                CombatController.Attack(FunctionsHandler.CursedDualKatana.Methods.GetHazeMon:Call())
                CdkProgess = nil
            elseif k[2] == 3 then
                SetTask('SubTask', '⚔️ CDK: Evil trial - Soul Reaper')
                Report("found cdk yama 3")
                while not (os.time() - TorchEnabledTime < 100 or not ScriptStorage.Enemies["Soul Reaper"]) do
                    print("tweening to soul reaper")
                    task.wait()
                    if FunctionsHandler.RaidController.Methods.GetCurrentRaidIsland:Call() then
                        pcall(function() LocalPlayer.Character.Humanoid.Health = 0 end)
                    end
                    TweenController.Create(ScriptStorage.Enemies["Soul Reaper"]:GetModelCFrame())
                end
                if not ScriptStorage.Enemies["Soul Reaper"] then return end
                FunctionsHandler.CursedDualKatana.Methods.DoDimension.Callback("Hell Dimension")
                CdkProgess = nil
            end
        else
            if k[2] == 1 then
                SetTask('SubTask', '⚔️ CDK: Good trial - Boat Dealer')
                for _, W in pairs(game.ReplicatedStorage.NPCs:GetChildren()) do
                    if W.Name == "Luxury Boat Dealer" then
                        repeat
                            task.wait()
                            if os.time() - DoneCdkTick < 15 then return end
                            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = (W:GetModelCFrame())
                            RealNPC = nil
                            for _, h in pairs(workspace.NPCs:GetChildren()) do
                                if CaculateDistance(h:GetModelCFrame(), W:GetModelCFrame()) < 20 then
                                    RealNPC = h
                                    break
                                end
                            end
                        until CaculateDistance(W:GetModelCFrame()) < 5 and RealNPC
                        Remotes.CommF_:InvokeServer("CDKQuest", "BoatQuest", RealNPC)
                    end
                end
                CdkProgess = nil
            elseif k[2] == 3 then
                SetTask('SubTask', '⚔️ CDK: Good trial - Cake Queen')
                repeat
                    task.wait()
                    print('attacking cage queen')
                    CombatController.Attack("Cake Queen")
                until os.time() - TorchEnabledTime < 10 or not ScriptStorage.Enemies['Cake Queen']
                TweenController.Create(LocalPlayer.Character.HumanoidRootPart.CFrame)
                Report('Cake Queen')
                FunctionsHandler.CursedDualKatana.Methods.DoDimension.Callback("Heavenly Dimension")
                CdkProgess = nil
            end
        end
    end)
    local k = {Listeners = {}}
    TorchEnabledTime = 0
    DoneCdkTick = 0
    getgenv().NotificationCallBack = (function(W)
        for h, X in pairs(k.Listeners) do
            if string.find(string.lower(W), string.lower(h)) then X(W) end
        end
    end)
    function k:RegisterNotifyListener(W, h) k.Listeners[W] = h end
    k:RegisterNotifyListener('go!', function() LastRaidAlert = os.time() end)
    k:RegisterNotifyListener('raid', function() LastRaidAlert2 = os.time() end)
    k:RegisterNotifyListener("been spotted approaching", function() FunctionsHandler.PirateRaid:Set('Senque', os.time()) end)
    k:RegisterNotifyListener('job', function() FunctionsHandler.PirateRaid:Set('Senque', 0) end)
    k:RegisterNotifyListener("level", function() AddPoint() end)
    k:RegisterNotifyListener("torch", function() TorchEnabledTime = os.time() end)
    k:RegisterNotifyListener("scroll reacts", function() DoneCdkTick = os.time() end)
    k:RegisterNotifyListener("elite", function()
        FunctionsHandler.Yama:Set('EliteCount', Remotes.CommF_:InvokeServer("EliteHunter", "Progress"))
        alert("[MeyyHub ] ", "Elite defeated: " .. tostring(FunctionsHandler.Yama:Get("EliteCount") or 'n/a'))
    end)
    k:RegisterNotifyListener('the raid with', function()
        if ScriptStorage.PlayerData.Level < MaxLevel then return end
        Remotes.CommF_:InvokeServer('Awakener', "Awaken")
    end)
    k:RegisterNotifyListener('quest completed', function()
        J:RefreshQuest()
        task.wait()
        if not J:GetCurrentClaimQuest() then J:MarkAsCompleted() end
    end)
    local k
    k = hookfunction(require(game.ReplicatedStorage.Notification).new, function(W, h)
        v21 = tostring(tostring(W or '') .. tostring(h or "")) or ""
        getgenv().NotificationCallBack(v21)
        return k(W, h)
    end)
    if SeaIndex ~= 1 then end
    function IfTableHaveIndex(k) for W in pairs(k) do return true end end
    print(1)
    -- ═════════ [AXIOM] SERVER HOP DUY NHAT (theo file hopv) - moi cho hop deu goi AxiomHop ═════════
    do
        local HttpService = game:GetService("HttpService")
        local ReplicatedStorage = game:GetService("ReplicatedStorage")
        local FILE_NAME = "serverhop_cache.json"
        local visited = {}
        local busy = false

        if isfile and readfile and isfile(FILE_NAME) then
            local ok, data = pcall(function() return HttpService:JSONDecode(readfile(FILE_NAME)) end)
            if ok and type(data) == "table" then visited = data end
        end

        local function saveCache()
            if writefile then
                pcall(function() writefile(FILE_NAME, HttpService:JSONEncode(visited)) end)
            end
        end

        local function getServers(cursor)
            local url = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"
            if cursor then url = url .. "&cursor=" .. cursor end
            local ok, data = pcall(function() return HttpService:JSONDecode(game:HttpGet(url)) end)
            if ok and type(data) == "table" then return data end
        end

        local function run()
            SetTask("MainTask", "Hop server")
            local cursor = nil
            local listed = false
            for _ = 1, 5 do
                local data = getServers(cursor)
                if not data or not data.data then break end
                listed = true
                table.sort(data.data, function(a, b) return (a.playing or 0) < (b.playing or 0) end)
                for _, server in ipairs(data.data) do
                    local slots = (server.maxPlayers or 0) - (server.playing or 0)
                    if slots >= 2 and server.id ~= game.JobId and not visited[server.id] then
                        visited[server.id] = true
                        saveCache()
                        print("[HOP] Teleport ->", server.id)
                        SetTask("SubTask", "Hop -> " .. string.sub(server.id, 1, 8) .. " (" .. (server.playing or 0) .. " nguoi)")
                        local jobBefore = game.JobId
                        local ok, err = pcall(function()
                            ReplicatedStorage.__ServerBrowser:InvokeServer("teleport", server.id)
                        end)
                        if not ok then warn("[HOP] Teleport loi:", err) end
                        task.wait(8)
                        if game.JobId ~= jobBefore then return true end
                        warn("[HOP] Server day hoac loi, thu server khac")
                    end
                end
                cursor = data.nextPageCursor
                if not cursor then break end
            end
            -- da di het server trong danh sach: xoa cache de vong sau con cho hop
            if listed then
                visited = {}
                saveCache()
            end
            SetTask("SubTask", listed and "Hop: het server, lam moi danh sach" or "Hop: chua lay duoc danh sach server")
            task.wait(10)
            return false
        end

        function AxiomHop()
            if busy then
                task.wait(1)
                return false
            end
            busy = true
            local ok, result = pcall(run)
            busy = false
            if not ok then
                warn("[HOP] " .. tostring(result))
                task.wait(10)
                return false
            end
            return result
        end
    end
    function Hop() return AxiomHop() end
    LowHop = function() return AxiomHop() end
    do
        local loadedAt = os.clock()
        function HopTag(tag)
            if os.clock() - loadedAt < 8 then
                SetTask("SubTask", "Vừa vào server - đợi tải map trước khi hop (" .. tostring(tag) .. ")")
                task.wait(1)
                return
            end
            AxiomHop()
        end
    end
    Storage = {WRITE_DELAY = .5, Data = {}}
    Services = {}
    setmetatable(Services, {__index = function(_, k) return game:GetService(k) end})
    LocalPlayer = game.Players.LocalPlayer
    local k = ".storage_u_" .. tostring(LocalPlayer)
    function Decode(W) return Services.HttpService:JSONDecode(W) end
    function Encode(W) return Services.HttpService:JSONEncode(W) end
    print(5)
    function Storage.Set(W, h, X) W.Data[h] = X end
    function Storage.Get(W, h) return W.Data[h] end
    function Storage.Save(W) pcall(function() if writefile then writefile(k, Encode(W.Data)) end end) end
    if isfile and readfile and not isfile(k) then
        pcall(writefile, k, "{}")
        task.wait(1)
    end
    Storage.Data = {}
    if readfile then pcall(function() Storage.Data = Decode(readfile(k) or '{}') end) end
    spawn(function() while task.wait(Storage.WRITE_DELAY) do Storage:Save() end end)
    CreateTraceback('Initalize', "Initalizing script..")
    local k = {}
    SetTask("MainTask", 'Level Farming')
    SetTask("SubTask", "Idle")
    ParsingTimes = 0
    TaskLock = {name = nil, since = 0}
    TaskBan = {} -- global: bộ di chuyển phía trên cũng cần ghi vào
    local TaskWarned = {}
    local function LevelFarmAtBoundary()
        local ok, res = pcall(function()
            local q = GetActiveQuestName()
            if q == nil then return true end
            if q == false then return true end
            return QuestDone()
        end)
        return (not ok) or res == true
    end
    -- [QM-FARM] P0 TaskArbiter Raid preempt | Config.Farm.RaidPreempt=false để tắt | gắn tại: RefreshTasksData
    TaskArbiter = {RaidActive = false, Since = 0, IgnoreUntil = 0, Suspended = nil, Island = nil, MaxRaid = 20 * 60}
    function TaskArbiter:InRaid()
        if Config.Farm and Config.Farm.RaidPreempt == false then return false end
        if os.clock() < self.IgnoreUntil then return false end
        local okI, island = pcall(function() return FunctionsHandler.RaidController.Methods.GetCurrentRaidIsland:Call() end)
        self.Island = okI and island or nil
        local okT, timer = pcall(function()
            return LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
        end)
        return self.Island ~= nil or (okT and timer == true)
    end
    function TaskArbiter:Step()
        local raid = self:InRaid()
        if raid and self.RaidActive and os.clock() - self.Since > self.MaxRaid then
            self.IgnoreUntil = os.clock() + 60 -- phát hiện kẹt: nhả ra, không khoá vĩnh viễn
            raid = false
        end
        if raid then
            if not self.RaidActive then
                self.RaidActive, self.Since = true, os.clock()
                self.Suspended = TaskLock.name and {name = TaskLock.name, since = TaskLock.since} or nil
                TaskLock.name = nil
                pcall(function() TweenController.Cancel() end)
            end
            CurrentTask = "RaidController"
            self:Announce(CurrentTask)
            if self.Island and FunctionsHandler.RaidController.Initalized then
                FunctionsHandler.RaidController.Methods.Start:Call(true)
            else
                SetTask("SubTask", "Raid: chờ đảo, không chạy việc khác")
                task.wait(0.5)
            end
            return true
        end
        if self.RaidActive then
            self.RaidActive = false
            local saved = self.Suspended
            self.Suspended = nil
            if saved then
                TaskLock.name, TaskLock.since = saved.name, saved.since + (os.clock() - self.Since)
            end
        end
        return false
    end
    -- [AXIOM] doi task la doi chu tren Dynamic Island ngay, khong de sot nhan boss cu
    TaskArbiter.Labels = {LevelFarm = "Level Farm", MasteryFarm = "Mastery Farm", BossesTask = "Auto Farm Boss",
        SpecialBossesTask = "Auto Farm Special Boss", SwordBossTask = "Sword Boss", RaidController = "Auto Raid",
        AutoRaidIce = "Auto Raid Ice", CakePrinceTask = "Cake Prince", MeleesController = "Auto Full Melee",
        BoneFarm = "Bone Farm", TyrantFarm = "Tyrant Farm", Yama = "Yama / Elite Hunter", RaceV4Trial = "Trial V4",
        RaceV4Lever = "Race V4 Lever", SecretQuest = "Secret Quest"}
    function TaskArbiter:Announce(name)
        if self.Shown == name then return end
        self.Shown = name
        SetTask("MainTask", self.Labels[name] or tostring(name))
        SetTask("SubTask", "")
    end
    function RefreshTasksData()
        if _G.Stop then return end
        -- [QM-FARM] PHASE10 status: log khi đổi task
        if CurrentTask ~= LoggedTask then
            LoggedTask = CurrentTask
            print("[Task] " .. tostring(CurrentTask))
        end
        if SafeGuard.active then task.wait(0.5) return end
        if TaskArbiter:Step() then return end
        -- tới giờ trial thì cắt TaskLock để không lỡ Full Moon
        local v4 = FunctionsHandler.RaceV4Trial
        if v4.Initalized and v4.Methods.Refresh:Call() == "trial" then
            TaskLock.name, CurrentTask = nil, "RaceV4Trial"
            TaskArbiter:Announce(CurrentTask)
            v4.Methods.Start:Call("trial")
            return
        end
        -- phút 58: buông task đang giữ để đi nhận quà
        if CurrentTask ~= "ChristmasEvent" and getgenv().XmasPriority and getgenv().XmasPriority() then TaskLock.name = nil end
        local lockOn = not Config.Farm or Config.Farm.TaskLock ~= false
        if lockOn and TaskLock.name then
            local cur = TaskLock.name
            local h = FunctionsHandler[cur]
            local maxSec = ((Config.Farm and Config.Farm.TaskMaxMinutes) or 30) * 60
            local expired = cur ~= "SecretQuest" and cur ~= "ChristmasEvent" and os.clock() - TaskLock.since > maxSec
            local r
            if h and h.Initalized and not expired and h.Methods.Refresh then
                r = h.Methods.Refresh:Call(false)
            end
            if expired then
                TaskBan[cur] = os.clock() + 300
                print("[TaskLock] " .. cur .. " giữ lượt quá lâu -> buông, nghỉ 5 phút")
            end
            local mayYield = (cur == "LevelFarm" or cur == "MasteryFarm") and LevelFarmAtBoundary()
            if r and not mayYield then
                CurrentTask = cur
                TaskArbiter:Announce(cur)
                h.Methods.Start:Call(r)
                return
            end
            TaskLock.name = nil
        end
        for _, W in ipairs(TasksOrder) do
            local h = FunctionsHandler[W]
            if not h.Initalized then
                if not TaskWarned[W] then
                    print("[ Debug ] Task", W, "is not registered yet")
                    TaskWarned[W] = true
                end
            elseif not (TaskBan[W] and os.clock() < TaskBan[W]) then
                local refresh = h.Methods.Refresh
                local start = h.Methods.Start
                if refresh then
                    local res = refresh:Call(ParsingTimes < 100)
                    ParsingTimes = ParsingTimes + 1
                    if res and ParsingTimes > 100 then
                        CurrentTask = W
                        if lockOn then TaskLock.name = W TaskLock.since = os.clock() end
                        ScriptStorage.Interface.SetText('DebugLine', W)
                        TaskArbiter:Announce(W)
                        start:Call(res)
                        return
                    end
                end
            end
        end
    end
    SetText('MainTextLabel', "Refreshing Player Items..")
    AddPoint()
    J:RefreshQuest()
    RefreshInventory()
    Remotes.CommE.OnClientEvent:Connect(function(...)
        local J = {...}
        if string.find(J[1], 'Item') then RefreshInventory() end
    end)
    RefreshRace()
    a.LocalPlayer.Idled:Connect(function()
        Services.VirtualUser:CaptureController()
        Services.VirtualUser:ClickButton2(Vector2.new())
    end)
    SetText("MainTextLabel", 'Loaded In ' .. tick() - StartTick .. 'ms!')
    local function GrayAndOptimize(object)
        if object:IsA("BasePart") or object:IsA("MeshPart") or object:IsA("UnionOperation") then
            object.Material = Enum.Material.Plastic
            object.Reflectance = 0
            if not object.Name:find("Handle") and not object.Name:find("Attachment") then
                pcall(function() object.Color = Color3.fromRGB(128, 128, 128) end)
            end
        end
        if object:IsA("Decal") or object:IsA("Texture") then
            object.Transparency = 1
        end
        if object:IsA("ParticleEmitter") or object:IsA("Trail") or object:IsA("Smoke") or object:IsA("Fire") then
            object.Enabled = false
        end
    end
    local function EnableFpsBoost()
        if not (Config.Configuration and Config.Configuration.FpsBoost) then return end
        task.spawn(function()
            pcall(function()
                Services.Lighting.GlobalShadows = false
                Services.Lighting.Brightness = 1
                Services.Lighting.Ambient = Color3.fromRGB(128, 128, 128)
                if settings and settings().Rendering then
                    settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
                end
                for _, descendant in ipairs(workspace:GetDescendants()) do
                    pcall(GrayAndOptimize, descendant)
                end
                local function onCharacterAdded(character)
                    if not character then return end
                    task.wait(0.5)
                    for _, descendant in ipairs(character:GetDescendants()) do
                        pcall(GrayAndOptimize, descendant)
                    end
                end
                if LocalPlayer and LocalPlayer.Character then onCharacterAdded(LocalPlayer.Character) end
                LocalPlayer.CharacterAdded:Connect(onCharacterAdded)
                Services.Players.PlayerAdded:Connect(function(player)
                    player.CharacterAdded:Connect(onCharacterAdded)
                end)
                local GRAYABLE_CLASSES = {
                    BasePart = true, MeshPart = true, UnionOperation = true,
                    Decal = true, Texture = true, ParticleEmitter = true,
                    Trail = true, Smoke = true, Fire = true,
                }
                workspace.DescendantAdded:Connect(function(descendant)
                    if not (Config.Configuration and Config.Configuration.FpsBoost) then return end
                    if not GRAYABLE_CLASSES[descendant.ClassName] then return end
                    pcall(GrayAndOptimize, descendant)
                end)
                print("[✅ FPS Boost] Đã bật gray mode + giảm đồ hoạ (raw9jjs)")
            end)
        end)
    end
    EnableFpsBoost()
    QueueList = {}
    function NearbyHopHandler()
        do return end
        if NearbyHopHandlerDebounce and os.time() - NearbyHopHandlerDebounce < 10 then return end
        NearbyHopHandlerDebounce = os.time()
        for _, J in pairs(a:GetPlayers()) do
            local k = J and J.Character and J.Character:FindFirstChild("HumanoidRootPart") and J.Character.HumanoidRootPart.Position
            if k then
                local W = QueueList[J.Name]
                if not W then
                    QueueList[J.Name] = os.time()
                else
                    if os.time() - W > 30 then
                        if CaculateDistance(k) < 100 then
                            Hop('nearby plr')
                            task.wait(2)
                        else
                            QueueList[J.Name] = nil
                        end
                    end
                end
            end
        end
    end
    task.spawn(function()
        while task.wait() do
            if not _G.Stop then
                NearbyHopHandler()
                if LocalPlayer.Character:FindFirstChild('Humanoid') and LocalPlayer.Character.Humanoid.Sit then
                    LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                end
                pcall(RefreshPlayerData)
                local J = os.time() - timeee
                local r = J + OldSessionTime
                if writefile then pcall(writefile, ".tdif-" .. game.Players.LocalPlayer.Name, tostring(r)) end
                if ScriptStorage.Interface then
                    SetText('LiveTime', "Total Elapsed Time: " .. DispTime(r, true) .. ' Elapsed Time: ' .. DispTime(J, true))
                end
                RefreshDebounce = os.time()
            end
        end
    end)
    AddPoint()
    Remotes.CommF_:InvokeServer("Cousin", 'Buy')
    task.spawn(function()
        task.wait(Config.Configuration.AutoHopDelay)
        if not Config.Configuration.AutoHop and not (V4Trial and V4Trial.state.busy) and CurrentTask ~= "ChristmasEvent" then Hop('Autohop') end
    end)
    function SecretQuestHolds()
        local ok, res = pcall(function()
            if Config.Items.AutoSecretQuest == false then return false end
            if Storage:Get("SecretQuestDone") then return false end
            local lv = ScriptStorage.PlayerData.Level or 0
            return lv >= (Config.Items.SecretQuestStartLevel or 2800) and lv < 3000
        end)
        return ok and res or false
    end
    task.spawn(function()
        while task.wait(0.5) do
            if Config.AutoSea2 and not SecretQuestHolds() then
                pcall(function()
                    if ScriptStorage.PlayerData.Level >= 700 and SeaIndex == 1 then
                        _G.SeaTransitionActive = true
                        local iceDoor = workspace.Map.Ice.Door
                        if iceDoor and iceDoor.CanCollide == true and iceDoor.Transparency == 0 then
                            Remotes.CommF_:InvokeServer("DressrosaQuestProgress", "Detective")
                            FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Key")
                            TweenController.Create(CFrame.new(1347.71, 37.38, -1325.65))
                            repeat task.wait() until not Config.AutoSea2 or (HumanoidRootPart and (HumanoidRootPart.Position - Vector3.new(1347.71, 37.38, -1325.65)).Magnitude < 5)
                        elseif iceDoor and iceDoor.CanCollide == false and iceDoor.Transparency == 1 then
                            if workspace.Enemies:FindFirstChild("Ice Admiral") then
                                CombatController.Attack("Ice Admiral")
                                repeat task.wait() until not Config.AutoSea2 or not workspace.Enemies:FindFirstChild("Ice Admiral") or workspace.Enemies["Ice Admiral"].Humanoid.Health <= 0
                                Remotes.CommF_:InvokeServer("TravelDressrosa")
                            else
                                TweenController.Create(CFrame.new(1347.71, 37.38, -1325.65))
                            end
                        else
                            Remotes.CommF_:InvokeServer("TravelDressrosa")
                        end
                        local waitStart = tick()
                        repeat
                            task.wait(1)
                        until game.PlaceId == 4442272183 or game.PlaceId == 79091703265657
                           or SeaIndex == 2 or (tick() - waitStart) > 60
                        _G.SeaTransitionActive = false
                    end
                end)
            end
        end
    end)
    task.spawn(function()
        while task.wait(0.5) do
            if not Config.AutoSea3 or SecretQuestHolds() then _G.SeaTransitionActive = false end
            if SeaIndex == 3 then _G.RipIndraBegun = false end
            if Config.AutoSea3 and not SecretQuestHolds() then
                pcall(function()
                    if ScriptStorage.PlayerData.Level >= 1500 and SeaIndex ~= 3 then
                        _G.SeaTransitionActive = true
                        local bartiloProgress = Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo")
                        if bartiloProgress == 0 then
                            local questText = game.Players.LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text
                            if string.find(questText, "Swan Pirates") and string.find(questText, "50") and game.Players.LocalPlayer.PlayerGui.Main.Quest.Visible then
                                local swan = workspace.Enemies:FindFirstChild("Swan Pirate")
                                if swan and swan:FindFirstChild("Humanoid") and swan.Humanoid.Health > 0 then
                                    CombatController.Attack("Swan Pirate")
                                else
                                    TweenController.Create(CFrame.new(1057.93, 137.61, 1242.08))
                                end
                            else
                                TweenController.Create(CFrame.new(-456.29, 73.02, 299.90))
                            end
                        elseif bartiloProgress == 1 then
                            local jeremy = workspace.Enemies:FindFirstChild("Jeremy")
                            if jeremy and jeremy:FindFirstChild("Humanoid") and jeremy.Humanoid.Health > 0 then
                                CombatController.Attack("Jeremy")
                            else
                                TweenController.Create(CFrame.new(2099.88, 448.93, 648.00))
                            end
                        elseif bartiloProgress == 2 then
                            TweenController.Create(CFrame.new(-1836, 11, 1714))
                            if CaculateDistance(CFrame.new(-1836, 11, 1714)) < 5 then
                                local positions = {
                                    CFrame.new(-1850.49, 13.18, 1750.90),
                                    CFrame.new(-1858.87, 19.38, 1712.02),
                                    CFrame.new(-1803.94, 16.58, 1750.90),
                                    CFrame.new(-1858.56, 16.86, 1724.80),
                                    CFrame.new(-1869.54, 15.99, 1681.01),
                                    CFrame.new(-1800.10, 16.50, 1684.52),
                                    CFrame.new(-1819.26, 14.80, 1717.91),
                                    CFrame.new(-1813.52, 14.86, 1724.80)
                                }
                                for _, pos in ipairs(positions) do
                                    if not Config.AutoSea3 then break end
                                    HumanoidRootPart.CFrame = pos
                                    task.wait(0.1)
                                end
                            end
                        elseif bartiloProgress == 3 then
                            local unlockables = Remotes.CommF_:InvokeServer("GetUnlockables")
                            if unlockables.FlamingoAccess == nil then
                                local inventoryFruits = Remotes.CommF_:InvokeServer("getInventoryFruits")
                                local fruitStore = {}
                                for _, v in pairs(inventoryFruits) do
                                    for i1, v1 in pairs(v) do
                                        if i1 == "Name" then table.insert(fruitStore, v1) end
                                    end
                                end
                                local fruitPrices = Remotes.CommF_:InvokeServer("GetFruits")
                                local availableFruits = {}
                                for _, v in next, fruitPrices do
                                    if v.Price >= 1000000 then table.insert(availableFruits, v.Name) end
                                end
                                for _, fruitName in pairs(availableFruits) do
                                    for _, storeFruit in pairs(fruitStore) do
                                        if fruitName == storeFruit and unlockables.FlamingoAccess == nil then
                                            if not game.Players.LocalPlayer.Backpack:FindFirstChild(fruitName) then
                                                Remotes.CommF_:InvokeServer("LoadFruit", fruitName)
                                            else
                                                Remotes.CommF_:InvokeServer("TalkTrevor", "1")
                                                Remotes.CommF_:InvokeServer("TalkTrevor", "2")
                                                Remotes.CommF_:InvokeServer("TalkTrevor", "3")
                                            end
                                        end
                                    end
                                end
                                Remotes.CommF_:InvokeServer("TalkTrevor", "1")
                                Remotes.CommF_:InvokeServer("TalkTrevor", "2")
                                Remotes.CommF_:InvokeServer("TalkTrevor", "3")
                            else
                                local zCheck = Remotes.CommF_:InvokeServer("ZQuestProgress", "Check")
                                if zCheck == 0 then
                                    local rip_indra = workspace.Enemies:FindFirstChild("rip_indra")
                                    if rip_indra and rip_indra:FindFirstChild("Humanoid") and rip_indra.Humanoid.Health > 0 then
                                        CombatController.Attack("rip_indra")
                                        repeat
                                            task.wait()
                                            CombatController.Attack("rip_indra")
                                        until not Config.AutoSea3
                                           or not rip_indra.Parent
                                           or rip_indra.Humanoid.Health <= 0
                                        task.wait(1)
                                        local zAfterKill = Remotes.CommF_:InvokeServer("ZQuestProgress", "Check")
                                        if zAfterKill == 1 or zAfterKill == 2 then
                                            Remotes.CommF_:InvokeServer("TravelZou")
                                            local waitStart2 = tick()
                                            repeat
                                                task.wait(1)
                                            until game.PlaceId == 7449423635 or game.PlaceId == 100117331123089
                                               or SeaIndex == 3 or (tick() - waitStart2) > 60
                                        end
                                    elseif not rip_indra then
                                        if not _G.RipIndraBegun then
                                            Remotes.CommF_:InvokeServer("ZQuestProgress", "Begin")
                                            _G.RipIndraBegun = true
                                        end
                                        TweenController.Create(CFrame.new(2288.80, 15.19, 863.03))
                                    else
                                        task.wait(1)
                                    end
                                elseif zCheck == 1 then
                                    Remotes.CommF_:InvokeServer("TravelZou")
                                    local waitStart = tick()
                                    repeat
                                        task.wait(1)
                                    until game.PlaceId == 7449423635 or game.PlaceId == 100117331123089
                                       or SeaIndex == 3 or (tick() - waitStart) > 60
                                else
                                    local donSwan = workspace.Enemies:FindFirstChild("Don Swan")
                                    if donSwan and donSwan:FindFirstChild("Humanoid") and donSwan.Humanoid.Health > 0 then
                                        CombatController.Attack("Don Swan")
                                    else
                                        TweenController.Create(CFrame.new(2288.80, 15.19, 863.03))
                                    end
                                end
                            end
                        end
                    else
                        _G.SeaTransitionActive = false
                    end
                end)
            end
        end
    end)
    if Config.Configuration and Config.Configuration.LowGraphics ~= false then
        task.spawn(function()
            pcall(function()
                local lighting = game:GetService("Lighting")
                lighting.GlobalShadows = false
                lighting.FogEnd = 9e9
                lighting.Brightness = 0
                for _, v in pairs(lighting:GetDescendants()) do
                    if v:IsA("BlurEffect") or v:IsA("SunRaysEffect") or v:IsA("ColorCorrectionEffect") or v:IsA("BloomEffect") or v:IsA("DepthOfFieldEffect") then
                        v.Enabled = false
                    end
                end
                local terrain = workspace.Terrain
                if terrain then
                    terrain.WaterWaveSize = 0
                    terrain.WaterWaveSpeed = 0
                    terrain.WaterReflectance = 0
                    terrain.WaterTransparency = 0
                end
                for _, obj in pairs(workspace:GetDescendants()) do
                    if obj:IsA("ParticleEmitter") or obj:IsA("Trail") then
                        obj.Lifetime = NumberRange.new(0)
                    elseif obj:IsA("Fire") or obj:IsA("SpotLight") or obj:IsA("Smoke") or obj:IsA("Sparkles") then
                        obj.Enabled = false
                    end
                end
                if settings and settings().Rendering then
                    settings().Rendering.QualityLevel = "Level01"
                    settings().Rendering.GraphicsMode = "NoGraphics"
                end
                print("[✅ Anti Lag] Đã áp dụng tối ưu đồ họa!")
            end)
        end)
    end
    local MASTERY_MELEE_ORDER = {"Black Leg", "Electro", "Fishman Karate", "Dragon Claw", "Superhuman",
        "Death Step", "Sharkman Karate", "Electric Claw", "Dragon Talon", "Godhuman"}
    local masteryCache = {at = 0, name = nil, cur = 0, target = 0, kind = nil}
    function MasteryPickWeapon()
        local M = Config.Mastery
        if not M or not (M.FarmMasteryMelee or M.FarmMasterySword) then return nil end
        if os.clock() - masteryCache.at < 2 then return masteryCache.name end
        masteryCache.at = os.clock()
        masteryCache.name, masteryCache.kind = nil, nil
        if M.FarmMasteryMelee then
            local target = M.MeleeTarget or 600
            for _, nm in ipairs(MASTERY_MELEE_ORDER) do
                local mst = ScriptStorage.Melees[nm]
                if mst and mst < target and CheckItem(nm) then
                    masteryCache.name, masteryCache.cur, masteryCache.target, masteryCache.kind = nm, mst, target, "Melee"
                    return nm
                end
            end
        end
        if M.FarmMasterySword then
            local target = M.SwordTarget or 600
            local best
            for nm, e in pairs(ScriptStorage.Backpack) do
                if type(e) == "table" and e.Type == "Sword" and (e.Mastery or 0) < target and CheckItem(nm) then
                    if not best or (e.Mastery or 0) > (best.Mastery or 0) then best = e end
                end
            end
            if best then
                masteryCache.name, masteryCache.cur, masteryCache.target, masteryCache.kind = best.Name, best.Mastery or 0, target, "Sword"
                return best.Name
            end
        end
        return nil
    end
    FunctionsHandler.MasteryFarm:RegisterMethod("Refresh", function()
        if _G.SeaTransitionActive then return nil end
        local M = Config.Mastery
        if not M or not (M.FarmMasteryMelee or M.FarmMasterySword) then return nil end
        if (ScriptStorage.PlayerData.Level or 0) < MaxLevel then return nil end
        return MasteryPickWeapon() and true or nil
    end)
    FunctionsHandler.MasteryFarm:RegisterMethod("Start", function()
        local wp = MasteryPickWeapon()
        if not wp then return end
        local Q = ManualLevelLookup()
        if not Q or not Q.Mon or Q.Mon == "" then
            SetTask('SubTask', 'Mastery Farm | chưa có quái phù hợp ở Sea này')
            task.wait(2)
            return
        end
        SetTask('MainTask', string.format("Mastery Farm | %s %s (%d/%d)", masteryCache.kind or "?", wp, masteryCache.cur or 0, masteryCache.target or 0))
        SetTask('SubTask', "⚔️ " .. tostring(Q.Mon))
        if Q.PosM and CaculateDistance(Q.PosM) > 250 and not ScriptStorage.Enemies[Q.Mon] then
            TweenController.Create(Q.PosM + Vector3.new(0, 25, 0))
            task.wait(0.5)
            return
        end
        pcall(CombatController.Attack, Q.Mon)
    end)
    local V4_CASTLE = Vector3.new(-5502.18, 323.67, -2863.46)
    local V4_TIKI = CFrame.new(-16224, 9, 439)
    local V4_TEMPLE_CLOCK = Vector3.new(28282.57, 14896.85, 105.10)
    local V4 = {cooldownUntil = 0, visited = {}, searchRuns = 0, sealedTalked = false, templeOpened = false}
    local V4_Services = {Lighting = game:GetService("Lighting"), RS = game:GetService("RunService")}
    local function MoonTextureId()
        local ok, v = pcall(function()
            if SeaIndex == 2 then return V4_Services.Lighting.FantasySky.MoonTextureId end
            return V4_Services.Lighting.Sky.MoonTextureId
        end)
        return ok and v or nil
    end
    function CheckMoon()
        local v = MoonTextureId()
        if v == "http://www.roblox.com/asset/?id=9709149431" then return "Full Moon" end
        if v == "http://www.roblox.com/asset/?id=9709149052" then return "Next Night" end
        return "Bad Moon"
    end
    function CheckFullMoon() return CheckMoon() == "Full Moon" end
    local function V4IsNight()
        local t = V4_Services.Lighting.ClockTime
        return t >= 18 or t < 5
    end
    local function V4HasRaceV3()
        local ok, has = pcall(function()
            local d = LocalPlayer:FindFirstChild("Data")
            return d and d:FindFirstChild("Race") and d.Race:FindFirstChild("Evolved") ~= nil
        end)
        return (ok and has) or (ScriptStorage.PlayerData.RaceLevel or 1) >= 3
    end
    local function V4HasMirror()
        local ok, has = pcall(function() return OwnsItem("Mirror Fractal") end)
        return ok and has and true or false
    end
    local function V4MoonViaMirror()
        return Config.RaceV4.MoonViaMirror ~= false and V4HasMirror() and V4HasRaceV3()
    end
    local function V4InSearchWindow()
        if Config.RaceV4.SearchOnlyBeforeFullMoon == false then return true end
        if V4MoonViaMirror() then return true end
        local t, moon = V4_Services.Lighting.ClockTime, CheckMoon()
        if t >= 5 and t < 18 then
            if moon == "Next Night" then return true end
            if moon == "Full Moon" and t >= 12 then return true end
        end
        return false
    end
    local function V4Map(name) return workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild(name) end
    local function V4FindIsland(key)
        local map = workspace:FindFirstChild("Map")
        if not map then return nil end
        local exact = map:FindFirstChild(key .. "Island")
        if exact then return exact end
        for _, c in pairs(map:GetChildren()) do
            if string.find(c.Name, key) then return c end
        end
        return nil
    end
    local function V4Flat(a, b) return Vector3.new(a.X - b.X, 0, a.Z - b.Z).Magnitude end
    local function V4Hum()
        local c = LocalPlayer.Character
        return c and c:FindFirstChildOfClass("Humanoid"), c and c:FindFirstChild("HumanoidRootPart")
    end
    local function V4SpecialIsland()
        local cfg = Config.RaceV4
        local kit, pre = V4FindIsland("Kitsune"), V4Map("PrehistoricIsland")
        if kit and cfg.KitsuneIsland and cfg.KitsuneIsland ~= "Ignore" then return kit, cfg.KitsuneIsland, "Kitsune" end
        if pre and cfg.PrehistoricIsland and cfg.PrehistoricIsland ~= "Ignore" then return pre, cfg.PrehistoricIsland, "Prehistoric" end
        return nil
    end
    FunctionsHandler.RaceV4Lever:Register()
    FunctionsHandler.RaceV4Lever:RegisterMethod("Refresh", function()
        local cfg = Config.RaceV4
        if not cfg or not cfg.AutoPullLever then return nil end
        if _G.SeaTransitionActive then return nil end
        if os.clock() < V4.cooldownUntil then return nil end
        if cfg.OnlyWithRaceV3 ~= false and not V4HasRaceV3() then return nil end
        if os.clock() - (V4.doorAt or -60) >= 30 then -- cần gạt đã kéo thì thôi đi tìm Mirage
            V4.doorAt = os.clock()
            local okDoor, door = pcall(function() return game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CheckTempleDoor") end)
            V4.leverDone = okDoor and door == true
        end
        if V4.leverDone then return nil end
        if cfg.MirrorFractalHop ~= false and not V4HasMirror() then return "mirror" end
        if SeaIndex == 3 then
            if V4Map("MysticIsland") then return "island" end
            local isl, mode = V4SpecialIsland()
            if isl and mode == "Stop" then return nil end
        end
        if V4InSearchWindow() then return "search" end
        return nil
    end)
    local function V4FindMyBoat()
        local boats = workspace:FindFirstChild("Boats")
        if not boats then return nil end
        local _, hrp = V4Hum()
        local best, bestD
        for _, b in pairs(boats:GetChildren()) do
            local owner = b:FindFirstChild("Owner")
            if owner and (owner.Value == LocalPlayer or tostring(owner.Value) == LocalPlayer.Name) then return b end
            if hrp and b:IsA("Model") then
                local d = (b:GetPivot().Position - hrp.Position).Magnitude
                if d < 250 and (not bestD or d < bestD) then best, bestD = b, d end
            end
        end
        return best
    end
    local function V4BuyBoat()
        local cfg = Config.RaceV4
        SetTask('SubTask', 'Race V4 | Về Tiki mua thuyền ' .. tostring(cfg.BoatName))
        local npcCF
        local npcs = workspace:FindFirstChild("NPCs")
        if npcs then
            for _, n in pairs(npcs:GetChildren()) do
                if string.find(n.Name, "Boat Dealer") and CaculateDistance(n:GetPivot()) < 1500 then npcCF = n:GetPivot() break end
            end
        end
        local target = npcCF and (npcCF + Vector3.new(0, 3, 0)) or V4_TIKI
        local t0 = os.time()
        while CaculateDistance(target) > 12 and os.time() - t0 < 40 do
            TweenController.Create(target)
            task.wait(0.2)
        end
        TweenController.Cancel()
        for attempt = 1, 3 do
            pcall(function() Remotes.CommF_:InvokeServer("BuyBoat", cfg.BoatName) end)
            local w0 = os.time()
            repeat task.wait(0.3) until V4FindMyBoat() or os.time() - w0 > 6
            local b = V4FindMyBoat()
            if b then return b end
        end
        return nil
    end
    local function V4Board(boat)
        local hum, hrp = V4Hum()
        if not hum or not hrp then return false end
        local seat = boat:FindFirstChildWhichIsA("VehicleSeat", true) or boat:FindFirstChildWhichIsA("Seat", true)
            or boat:FindFirstChild("FakeVehicleSeat", true)
        if not seat then return false end
        for _ = 1, 10 do
            hrp.CFrame = seat.CFrame + Vector3.new(0, 3, 0)
            pcall(function() seat:Sit(hum) end)
            task.wait(0.3)
            if hum.SeatPart then return true, seat end
        end
        return hum.SeatPart ~= nil, seat
    end
    local function V4Sail(boat, seat)
        local cfg = Config.RaceV4
        local startCF = boat:GetPivot()
        local startPos = startCF.Position
        local heading
        if cfg.SailHeading == "AwayFromCastle" then
            heading = Vector3.new(startPos.X - V4_CASTLE.X, 0, startPos.Z - V4_CASTLE.Z)
        else
            heading = Vector3.new(startCF.LookVector.X, 0, startCF.LookVector.Z)
        end
        if heading.Magnitude < 0.1 then heading = Vector3.new(0, 0, -1) end
        heading = heading.Unit
        local startCastle = V4Flat(startPos, V4_CASTLE)
        local resetDist = cfg.ResetDistance or 9999
        local speed = cfg.BoatSpeed or 250
        local y = startPos.Y
        local pos = startPos
        local lastStatus = 0
        while true do
            local dt = V4_Services.RS.Heartbeat:Wait()
            if _G.Stop or not cfg.AutoPullLever then return "off" end
            local hum = V4Hum()
            if not boat.Parent or not hum or hum.Health <= 0 then return "lost" end
            if V4Map("MysticIsland") then return "found" end
            if not V4InSearchWindow() then return "window" end
            local isl, mode = V4SpecialIsland()
            if isl and mode ~= "Ignore" and not V4.visited[isl.Name] then return "special", isl, mode end
            if not hum.SeatPart then
                local _, hrp = V4Hum()
                if hrp then hrp.CFrame = seat.CFrame + Vector3.new(0, 3, 0) end
                pcall(function() seat:Sit(hum) end)
            end
            pos = pos + heading * (speed * dt)
            local rot = boat:GetPivot().Rotation
            pcall(function()
                boat:PivotTo(CFrame.new(pos.X, y, pos.Z) * rot)
                local pp = boat.PrimaryPart or seat
                if pp then pp.AssemblyLinearVelocity = Vector3.zero end
            end)
            local traveled = V4Flat(pos, startPos)
            local nowCastle = V4Flat(pos, V4_CASTLE)
            if os.clock() - lastStatus > 1 then
                lastStatus = os.clock()
                SetTask('SubTask', string.format("Race V4 | Tìm Mirage | thuyền đi %d/%d | cách Sea Castle %d", traveled, resetDist, nowCastle))
            end
            if traveled >= resetDist or (startCastle < resetDist and nowCastle >= resetDist) then return "reset" end
        end
    end
    local function V4Visit(isl, mode, name)
        V4.visited[isl.Name] = true
        SetTask('MainTask', 'Race V4 | Ghé đảo ' .. name)
        local until_ = os.time() + (Config.RaceV4.VisitSeconds or 60)
        while os.time() < until_ and isl.Parent do
            TweenController.Create(isl:GetPivot() + Vector3.new(0, 150, 0))
            SetTask('SubTask', 'Đang ở đảo ' .. name .. ' (' .. math.max(0, until_ - os.time()) .. 's)')
            task.wait(0.3)
        end
        TweenController.Cancel()
    end
    local function V4Search()
        SetTask('MainTask', 'Race V4 | Tìm Mirage Island (sáng ngày trăng tròn)')
        local boat = V4BuyBoat()
        if not boat then
            SetTask('SubTask', 'Race V4 | Không mua/thấy thuyền — thử lại')
            task.wait(3)
            return
        end
        local ok, seat = V4Board(boat)
        if not ok then
            SetTask('SubTask', 'Race V4 | Không ngồi lên thuyền được — reset')
            local hum = V4Hum() if hum then hum.Health = 0 end
            task.wait(6)
            return
        end
        V4.searchRuns = V4.searchRuns + 1
        local res, isl, mode = V4Sail(boat, seat)
        if res == "special" then
            local hum = V4Hum() if hum then pcall(function() hum.Sit = false end) end
            V4Visit(isl, mode, isl.Name)
            return
        end
        if res == "found" then return end
        SetTask('SubTask', 'Race V4 | Reset về Tiki (lần ' .. V4.searchRuns .. ')')
        local hum = V4Hum()
        if hum then hum.Health = 0 end
        task.wait(7)
    end
    local function V4LookAtMoon(on)
        local cam = workspace.CurrentCamera
        if not cam then return end
        if on then
            local _, hrp = V4Hum()
            local from = hrp and hrp.Position or cam.CFrame.Position
            local dir = V4_Services.Lighting:GetMoonDirection()
            cam.CameraType = Enum.CameraType.Scriptable
            cam.CFrame = CFrame.lookAt(from + Vector3.new(0, 2, 0), from + dir * 1000)
        else
            cam.CameraType = Enum.CameraType.Custom
        end
    end
    local function V4FindGear(island)
        local fallback
        for _, v in pairs(island:GetDescendants()) do
            if v:IsA("BasePart") then
                if v:IsA("MeshPart") and v.Material == Enum.Material.Neon then return v end
                if string.find(string.lower(v.Name), "gear") then fallback = fallback or v end
            end
        end
        return fallback
    end
    local function V4TalkNpc(npcName, maxSecs)
        local function findNpc()
            local best
            for _, d in pairs(workspace:GetDescendants()) do
                if d:IsA("Model") and string.find(string.lower(d.Name), string.lower(npcName), 1, true) then best = d break end
            end
            return best
        end
        SetTask('MainTask', 'Race V4 | Nói chuyện với ' .. npcName)
        local t0 = os.time()
        local clicked = 0
        while os.time() - t0 < (maxSecs or 45) and not _G.Stop do
            local npc = findNpc()
            if not npc then
                SetTask('SubTask', 'Race V4 | Chưa thấy ' .. npcName .. '...')
                task.wait(1)
            else
                local cf = npc:GetPivot()
                if CaculateDistance(cf) > 8 then
                    TweenController.Create(cf + Vector3.new(0, 3, 4))
                    SetTask('SubTask', 'Race V4 | Tới chỗ ' .. npcName)
                    task.wait(0.2)
                else
                    TweenController.Cancel()
                    pcall(function()
                        for _, d in ipairs(npc:GetDescendants()) do
                            if d:IsA("ProximityPrompt") and fireproximityprompt then d.HoldDuration = 0 fireproximityprompt(d) end
                            if d:IsA("ClickDetector") and fireclickdetector then fireclickdetector(d) end
                        end
                    end)
                    pcall(function() SendKey(Enum.KeyCode.E, 0.15) end)
                    task.wait(0.8)
                    local progressed = false
                    pcall(function()
                        local DC = require(game:GetService("ReplicatedStorage"):WaitForChild("DialogueController"))
                        if DC.Active then
                            progressed = true
                            pcall(DC.advance)
                        end
                    end)
                    local pg = LocalPlayer:FindFirstChild("PlayerGui")
                    if pg then
                        local pats = {"talk", "continue", "yes", "accept", "ready", "ok", "next"}
                        local done = false
                        for _, pat in ipairs(pats) do
                            if not done then
                                for _, d in ipairs(pg:GetDescendants()) do
                                    if not done and (d:IsA("TextButton")) and d.Visible and d.Text and string.find(string.lower(d.Text), pat, 1, true)
                                        and not string.find(string.lower(d.Text), "nevermind", 1, true) then
                                        pcall(function()
                                            if firesignal then
                                                firesignal(d.Activated)
                                                firesignal(d.MouseButton1Click)
                                            end
                                        end)
                                        clicked = clicked + 1
                                        progressed = true
                                        done = true
                                    end
                                end
                            end
                        end
                    end
                    SetTask('SubTask', 'Race V4 | Đang nói chuyện ' .. npcName .. ' (' .. clicked .. ' lần bấm)')
                    if progressed then
                        clicked = clicked + 0
                    end
                    if clicked >= 4 then break end
                end
            end
        end
        TweenController.Cancel()
        return clicked > 0
    end
    local function V4Resonate()
        if Config.RaceV4.TalkSealedKing == false or V4.sealedTalked then return end
        SetTask('SubTask', 'Race V4 | Cộng hưởng Mirror Fractal với mặt trăng (Sealed King)')
        pcall(V4TalkNpc, "Sealed King", 40)
        V4.sealedTalked = true
    end
    local function V4OpenTemple()
        if Config.RaceV4.TalkSealedKing == false or V4.templeOpened then return end
        pcall(V4TalkNpc, "Sealed King", 40)
        SetTask('MainTask', 'Race V4 | Lên đỉnh Great Tree gặp Mysterious Force')
        local t0 = os.time()
        local done = false
        while os.time() - t0 < 90 and not done and not _G.Stop do
            local force
            for _, d in pairs(workspace:GetDescendants()) do
                if string.find(string.lower(d.Name), "mysterious force", 1, true) and (d:IsA("Model") or d:IsA("BasePart")) then force = d break end
            end
            if force then
                pcall(V4TalkNpc, "Mysterious Force", 30)
                done = true
            else
                local tree = V4Map("GreatTree") or V4FindIsland("GreatTree") or V4Map("Great Tree")
                if tree then
                    local cf, size = tree:GetBoundingBox()
                    TweenController.Create(CFrame.new(cf.Position.X, cf.Position.Y + size.Y / 2 + 5, cf.Position.Z))
                    SetTask('SubTask', 'Race V4 | Bay lên đỉnh Great Tree')
                else
                    SetTask('SubTask', 'Race V4 | Không thấy Great Tree / Mysterious Force')
                end
                task.wait(0.3)
            end
        end
        TweenController.Cancel()
        pcall(V4TalkNpc, "Sealed King", 40)
        V4.templeOpened = true
    end
    local function V4Island(island)
        local pos = island:GetPivot().Position
        if not (CheckFullMoon() or V4MoonViaMirror()) or not V4IsNight() then
            SetTask('MainTask', 'Race V4 | Đã thấy Mirage — chờ ban đêm / Full Moon')
            SetTask('SubTask', string.format("Moon: %s | ClockTime %.1f", CheckMoon(), V4_Services.Lighting.ClockTime))
            TweenController.Create(CFrame.new(pos + Vector3.new(0, 300, 0)))
            task.wait(1)
            return
        end
        SetTask('MainTask', 'Race V4 | ' .. (CheckFullMoon() and 'Full Moon' or 'Mirror Fractal') .. ' — nhìn trăng + bật Race V3')
        local hum, hrp = V4Hum()
        if not hum or not hrp then task.wait(1) return end
        TweenController.Create(CFrame.new(pos + Vector3.new(0, 300, 0)))
        if CaculateDistance(CFrame.new(pos + Vector3.new(0, 300, 0))) > 15 then task.wait(0.3) return end
        TweenController.Cancel()
        V4LookAtMoon(true)
        pcall(function() Remotes.CommE:FireServer("ActivateAbility") end)
        pcall(function() SendKey("T", 0.2) end)
        for i = 15, 1, -1 do
            SetTask('SubTask', 'Race V4 | Đã bật Race V3 — chờ ' .. i .. 's (camera nhìn trăng)')
            V4LookAtMoon(true)
            task.wait(1)
            if not island.Parent then V4LookAtMoon(false) return end
        end
        V4LookAtMoon(false)
        SetTask('MainTask', 'Race V4 | Tìm bánh răng (Blue Gear)')
        local gear
        local t0 = os.time()
        repeat
            gear = V4FindGear(island)
            if not gear then SetTask('SubTask', 'Race V4 | Chưa thấy bánh răng...') task.wait(1) end
        until gear or os.time() - t0 > 30 or not island.Parent
        if gear then
            local t1 = os.time()
            while CaculateDistance(gear.CFrame) > 6 and os.time() - t1 < 30 and gear.Parent do
                TweenController.Create(gear.CFrame)
                task.wait(0.1)
            end
            TweenController.Cancel()
            pcall(function()
                local p = gear:FindFirstChildWhichIsA("ProximityPrompt", true)
                if p then fireproximityprompt(p) end
                local c = gear:FindFirstChildWhichIsA("ClickDetector", true)
                if c then fireclickdetector(c) end
                if firetouchinterest and hrp then firetouchinterest(hrp, gear, 0) firetouchinterest(hrp, gear, 1) end
            end)
            task.wait(2)
        else
            SetTask('SubTask', 'Race V4 | Không tìm thấy bánh răng — kiểm tra lại')
        end
        pcall(V4OpenTemple)
        SetTask('MainTask', 'Race V4 | Tới Temple of Time')
        local before = 0
        pcall(function() before = Remotes.CommF_:InvokeServer("RaceV4Progress", "Check") or 0 end)
        pcall(function()
            local stash = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")
            local t = stash and stash:FindFirstChild("Temple of Time")
            if t then t:SetAttribute("ClientBorrowed", true) t.Parent = workspace.Map end
        end)
        pcall(function() Remotes.CommF_:InvokeServer("RaceV4Progress", "Teleport") end)
        task.wait(3)
        SetTask('MainTask', 'Race V4 | Kéo cần gạt (Pull Lever)')
        local pulled = false
        local t2 = os.time()
        while not pulled and os.time() - t2 < 60 do
            TweenController.Create(CFrame.new(V4_TEMPLE_CLOCK + Vector3.new(0, 3, 0)))
            local temple = V4Map("Temple of Time")
            local prompt
            if temple then
                for _, d in pairs(temple:GetDescendants()) do
                    if (d:IsA("ProximityPrompt") or d:IsA("ClickDetector"))
                        and string.find(string.lower(d.Parent and d.Parent.Name or ""), "lever") then prompt = d break end
                end
            end
            if not prompt then
                local best, bd
                if temple then
                    for _, d in pairs(temple:GetDescendants()) do
                        if d:IsA("ProximityPrompt") and d.Parent:IsA("BasePart") then
                            local dd = (d.Parent.Position - V4_TEMPLE_CLOCK).Magnitude
                            if dd < 150 and (not bd or dd < bd) then best, bd = d, dd end
                        end
                    end
                end
                prompt = best
            end
            if prompt and prompt.Parent and prompt.Parent:IsA("BasePart")
                and CaculateDistance(prompt.Parent.CFrame) < 12 then
                pcall(function()
                    if prompt:IsA("ProximityPrompt") then prompt.HoldDuration = 0 fireproximityprompt(prompt)
                    else fireclickdetector(prompt) end
                end)
                pulled = true
            elseif prompt and prompt.Parent and prompt.Parent:IsA("BasePart") then
                TweenController.Create(prompt.Parent.CFrame + Vector3.new(0, 3, 0))
            end
            SetTask('SubTask', 'Race V4 | ' .. (prompt and 'tới cần gạt' or 'tìm cần gạt trong Temple...'))
            task.wait(0.3)
        end
        TweenController.Cancel()
        local after = before
        pcall(function() after = Remotes.CommF_:InvokeServer("RaceV4Progress", "Check") or before end)
        SetTask('SubTask', string.format("Race V4 | Xong lượt (kéo=%s, progress %s -> %s)", tostring(pulled), tostring(before), tostring(after)))
        V4.sealedTalked = false
        V4.templeOpened = false
        V4.cooldownUntil = os.clock() + 600
        task.wait(3)
    end
    FunctionsHandler.RaceV4Lever:RegisterMethod("Start", function(mode)
        if SeaIndex ~= 3 then
            SetTask('MainTask', 'Race V4 | Qua Sea 3')
            pcall(function() Remotes.CommF_:InvokeServer("TravelZou") end)
            task.wait(8)
            return
        end
        if mode == "mirror" then
            local boss = workspace.Enemies:FindFirstChild("Dough King")
            local bh = boss and boss:FindFirstChild("Humanoid")
            local br = boss and boss:FindFirstChild("HumanoidRootPart")
            if boss and bh and br and bh.Health > 0 then
                SetTask('MainTask', 'Race V4 | Đánh Dough King lấy Mirror Fractal')
                SetTask('SubTask', 'Dough King HP ' .. math.floor(bh.Health / math.max(bh.MaxHealth, 1) * 100) .. '%')
                TweenController.Create(br.CFrame + Vector3.new(0, 35, 0))
                CombatController.Attack("Dough King")
            else
                SetTask('MainTask', 'Race V4 | Hop tìm Dough King (lấy Mirror Fractal)')
                HopTag("Dough King")
            end
            return
        end
        if Config.RaceV4.TalkSealedKing ~= false and not V4.templeOpened then
            pcall(V4OpenTemple)
            return
        end
        local island = V4Map("MysticIsland")
        if island then
            local ok, err = pcall(V4Island, island)
            if not ok then print("[RaceV4] lỗi:", err) V4LookAtMoon(false) task.wait(2) end
        else
            local ok, err = pcall(V4Search)
            if not ok then print("[RaceV4] lỗi:", err) task.wait(2) end
        end
    end)
    -- [V4] Trial + train + mua gear + ghép acc | port từ kaitun_race_v4.txt và KaitunV4_lua.txt
    do
        local RS = game:GetService("ReplicatedStorage")
        local Http = game:GetService("HttpService")
        local TEMPLE = Vector3.new(28310.0234, 14895.1123, 109.456741)
        local FOLDER = "KaitunV4Link"
        local ABILITY = {Human = "Last Resort", Mink = "Agility", Fishman = "Water Body", Skypiea = "Heavenly Blood", Ghoul = "Heightened Senses", Cyborg = "Energy Core"}
        local TRIAL = {Human = "Trial of Strength", Mink = "Trial of Speed", Fishman = "Trial of Water", Skypiea = "Trial of the King", Ghoul = "Trial of Carnage", Cyborg = "Trial of the Machine"}
        local BEST_GEAR = {Ghoul = "B-B-A", Cyborg = "A-B-B", Mink = "B-B-A", Skypiea = "B-B-A", Human = "B-A-A", Fishman = "B-A-A"}
        local TRAIN = {
            Bone = {cf = CFrame.new(-9504.86, 172.14, 6057.26), mobs = {"Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy"}},
            Cake = {cf = CAKE_AREA_CF, mobs = CAKE_UNLOCK_MOBS},
            Tiki = {cf = CFrame.new(-16759.59, 71.28, 1595.34), mobs = {"Serpent Hunter", "Sun-kissed Warrior", "Skull Slayer", "Isle Champion"}},
        }
        local S = {at = 0, state = nil, busy = false, training = false, friends = {}, didTrial = 0, resetDone = false,
            firedAt = 0, gearAt = 0, cakeAt = 0, followAt = 0, apiJob = nil}
        V4Trial = {state = S}

        local function cfg() return Config.RaceV4 end
        local function invoke(...) return RS.Remotes.CommF_:InvokeServer(...) end
        local function raceName()
            local data = LocalPlayer:FindFirstChild("Data")
            local race = data and data:FindFirstChild("Race")
            return race and race.Value or ""
        end
        local function body(player)
            local ch = player and player.Character
            local root = ch and ch:FindFirstChild("HumanoidRootPart")
            local hum = ch and ch:FindFirstChildOfClass("Humanoid")
            if root and hum and hum.Health > 0 then return root, hum, ch end
        end
        local function has(name)
            local bp, ch = LocalPlayer:FindFirstChild("Backpack"), LocalPlayer.Character
            return (bp and bp:FindFirstChild(name)) or (ch and ch:FindFirstChild(name))
        end

        -- ai là đồng đội
        local function listed(list, name)
            for _, n in ipairs(list or {}) do
                if n == name then return true end
            end
            return false
        end
        local function isFriend(p)
            if S.friends[p.UserId] == nil then
                local ok, res = pcall(function() return LocalPlayer:IsFriendsWith(p.UserId) end)
                if not ok then return false end
                S.friends[p.UserId] = res == true
            end
            return S.friends[p.UserId]
        end
        local function teammates()
            local out = {}
            for _, p in ipairs(game.Players:GetPlayers()) do
                if p ~= LocalPlayer and (listed(cfg().Main, p.Name) or listed(cfg().Helpers, p.Name)
                    or (cfg().TrustFriends ~= false and isFriend(p))) then
                    table.insert(out, p)
                end
            end
            return out
        end
        local function role()
            if cfg().Role ~= "auto" then return cfg().Role end
            local me = LocalPlayer.Name
            if listed(cfg().Helpers, me) then return "helper" end
            if listed(cfg().Main, me) then return "main" end
            local mates = teammates()
            for _, p in ipairs(mates) do
                if listed(cfg().Main, p.Name) and isFriend(p) then return "helper" end
            end
            return #mates > 0 and "main" or "solo"
        end
        local function mainHere()
            for _, p in ipairs(teammates()) do
                if #(cfg().Main or {}) == 0 or listed(cfg().Main, p.Name) then return true end
            end
            return false
        end

        -- trạng thái V4 (mã UpgradeRace / RaceV4Progress theo kaitun_race_v4)
        local function readState()
            local race = raceName()
            local ch = LocalPlayer.Character
            if not TRIAL[race] or not ch then return {kind = "unsupported", race = race} end
            if not ch:FindFirstChild("RaceTransformed") then
                if not has(ABILITY[race]) then return {kind = "no_v3", race = race} end
                local okDoor, door = pcall(invoke, "CheckTempleDoor")
                if okDoor and door == true then return {kind = "ready", race = race} end
                local okP, progress = pcall(invoke, "RaceV4Progress", "Check")
                if okP and (progress == 1 or progress == 3) then return {kind = "quest", race = race, progress = progress} end
                return {kind = "no_lever", race = race}
            end
            local ok, code, progress, cost = pcall(invoke, "UpgradeRace", "Check")
            code, progress, cost = tonumber(code), tonumber(progress) or 0, tonumber(cost) or 0
            if not ok or not code then return {kind = "unknown", race = race} end
            local kind = "unknown"
            if code == 0 then kind = "ready"
            elseif code == 1 or code == 3 then kind = "train"
            elseif code == 6 then kind = (progress - 2 < 3) and "train" or "unknown"
            elseif code == 8 then kind = (progress < 10) and "train" or "done"
            elseif code == 2 or code == 4 or code == 7 then kind = "buy"
            elseif code == 5 then kind = "done" end
            return {kind = kind, race = race, code = code, cost = cost}
        end
        local function state()
            if not S.state or os.clock() - S.at > 2 then
                S.state, S.at = readState(), os.clock()
            end
            return S.state
        end
        local function invalidate() S.state = nil end

        -- Temple, cửa, trial
        local function temple()
            local map = workspace.Map:FindFirstChild("Temple of Time")
            if not map then
                local stash = RS:FindFirstChild("MapStash")
                map = stash and stash:FindFirstChild("Temple of Time")
                if map then map.Parent = workspace.Map end
            end
            return map
        end
        local function doorOf(race)
            local map = temple()
            local corridor = map and map:FindFirstChild(race .. "Corridor")
            local door = corridor and corridor:FindFirstChild("Door")
            return door and door:FindFirstChild("Entrance")
        end
        local function playerAtDoor(p)
            local root = body(p)
            local data = p:FindFirstChild("Data")
            local race = data and data:FindFirstChild("Race")
            if not root or not race then return false end
            local door = doorOf(race.Value)
            return door ~= nil and (door.Position - root.Position).Magnitude <= (cfg().DoorDistance or 12), race.Value, root
        end
        local function trialPlace(race)
            local origin = workspace:FindFirstChild("_WorldOrigin")
            local locations = origin and origin:FindFirstChild("Locations")
            return locations and locations:FindFirstChild(TRIAL[race] or "")
        end
        local function timerVisible()
            local main = LocalPlayer.PlayerGui:FindFirstChild("Main")
            local timer = main and main:FindFirstChild("Timer")
            return timer ~= nil and timer.Visible
        end
        local function arenaOpen()
            local map = workspace.Map:FindFirstChild("Temple of Time")
            local border = map and map:FindFirstChild("FFABorder")
            local field = border and border:FindFirstChild("Forcefield")
            return field ~= nil and field.Transparency == 0
        end
        local function activate()
            S.firedAt = os.clock()
            S.didTrial = os.clock()
            RS.Remotes.CommE:FireServer("ActivateAbility")
        end
        -- Cả nhóm cùng đứng cửa -> bấm V3 ở cùng một mốc giờ server, không cần server ngoài
        local function doorSync()
            if os.clock() - S.firedAt < 30 then return end
            local mine, myRace = playerAtDoor(LocalPlayer)
            if not mine then return end
            local mates = teammates()
            if #mates >= 2 then
                local races, count = {[myRace] = true}, 1
                for _, p in ipairs(mates) do
                    local at, race = playerAtDoor(p)
                    if at and not races[race] then
                        races[race] = true
                        count = count + 1
                    end
                end
                if count < 3 then
                    SetTask("SubTask", "Race V4 | Chờ đồng đội khác tộc đứng cửa (" .. count .. "/3)")
                    return
                end
                local now = workspace:GetServerTimeNow()
                local fireAt = math.ceil((now + 2) / 8) * 8
                SetTask("SubTask", "Race V4 | Đủ 3 người, chờ mốc bấm V3 chung")
                task.wait(fireAt - now)
                if playerAtDoor(LocalPlayer) then activate() end
                return
            end
            -- một mình: bấm ngay khi thấy người ở cửa khác vừa bật V3
            for _, p in ipairs(game.Players:GetPlayers()) do
                if p ~= LocalPlayer then
                    local at, race, root = playerAtDoor(p)
                    if at and race ~= myRace and ABILITY[race] and root:FindFirstChild(ABILITY[race]) then
                        activate()
                        return
                    end
                end
            end
            SetTask("SubTask", "Race V4 | Đứng cửa, chờ người khác tộc bật V3")
        end

        local function hover(cf) TweenController.Create(cf) end
        local function equip(kind) FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call(kind) end
        local function doTrial(race, place)
            local map = workspace.Map
            if race == "Mink" then
                local t = map:FindFirstChild("MinkTrial")
                if t and t:FindFirstChild("Ceiling") then hover(t.Ceiling.CFrame * CFrame.new(0, -20, 0)) end
            elseif race == "Skypiea" then
                local t = map:FindFirstChild("SkyTrial")
                local finish = t and t:FindFirstChild("Model") and t.Model:FindFirstChild("FinishPart")
                if finish then hover(finish.CFrame) end
            elseif race == "Cyborg" then
                local t = map:FindFirstChild("CyborgTrial")
                if t and t:FindFirstChild("Floor") then hover(t.Floor.CFrame * CFrame.new(0, 500, 0)) end
            elseif race == "Human" or race == "Ghoul" then
                for _, mob in ipairs(workspace.Enemies:GetChildren()) do
                    local root, hum = mob:FindFirstChild("HumanoidRootPart"), mob:FindFirstChildOfClass("Humanoid")
                    if root and hum and hum.Health > 0 and (root.Position - place.Position).Magnitude < 1500 then
                        hover(root.CFrame + Vector3.new(0, 30, 0))
                        equip("Melee")
                        _G.FastAttack = os.time()
                        break
                    end
                end
            elseif race == "Fishman" then
                local beasts = workspace:FindFirstChild("SeaBeasts")
                for _, beast in ipairs(beasts and beasts:GetChildren() or {}) do
                    local root, health = beast:FindFirstChild("HumanoidRootPart"), beast:FindFirstChild("Health")
                    if root and health and health.Value > 0 and (root.Position - place.Position).Magnitude < 1500 then
                        hover(root.CFrame * CFrame.new(0, cfg().SeaBeastHeight or 500, 0))
                        equip("Melee")
                        for _, key in ipairs({"Z", "X", "C"}) do SendKey(key, 0.1) end
                        break
                    end
                end
            end
        end

        -- TempleClock: nhận gear sau khi thắng trial, đổi gear khi đã đủ 3
        local function claimGear()
            if not cfg().AutoBuyGear or os.clock() - S.gearAt < 10 then return end
            S.gearAt = os.clock()
            local ok, data = pcall(invoke, "TempleClock", "Check")
            local details = ok and type(data) == "table" and data.RaceDetails
            if type(details) ~= "table" then return end
            local pattern = cfg().GearByRace ~= false and BEST_GEAR[raceName()] or cfg().Gear
            local g1, g2, g3 = string.match(tostring(pattern), "^([AB])%-([AB])%-([AB])$")
            if not g1 then g1, g2, g3 = "B", "B", "A" end
            local word = {A = "Alpha", B = "Omega"}
            local want = {word[g1], word[g2], word[g3]}
            local a, b = tonumber(details.A) or 0, tonumber(details.B) or 0
            local installed = a + b
            if installed >= 3 then
                local gears = type(details.Gears) == "table" and details.Gears or {}
                for i = 1, 3 do
                    if gears[i] and gears[i] ~= "" and gears[i] ~= want[i] then
                        pcall(invoke, "TempleClock", "ChangeGear", "Gear" .. (i + 1), want[i])
                        task.wait(0.5)
                    end
                end
            elseif data.HadPoint == true then
                if (tonumber(data.RaceLevel) or 0) < 2 then
                    pcall(invoke, "TempleClock", "SpendPoint")
                else
                    local choose = want[installed + 1]
                    if a >= 2 then choose = "Omega" elseif b >= 2 then choose = "Alpha" end
                    pcall(invoke, "TempleClock", "SpendPoint", "Gear" .. (installed + 2), choose)
                end
                invalidate()
            end
        end

        -- ghép acc: file chung cùng máy và (tuỳ chọn) server API
        local function moonNow() return CheckFullMoon() and V4IsNight() end
        local function fileWrite()
            if not (cfg().SharedFile and writefile and makefolder and isfolder) then return end
            if not isfolder(FOLDER) then makefolder(FOLDER) end
            writefile(FOLDER .. "/" .. LocalPlayer.Name .. ".json", Http:JSONEncode({
                jobId = game.JobId, placeId = game.PlaceId, t = os.time(), fullMoon = moonNow()}))
        end
        local function fileMainJob()
            if not (cfg().SharedFile and readfile and isfile) then return nil end
            for _, name in ipairs(cfg().Main or {}) do
                local path = FOLDER .. "/" .. name .. ".json"
                if isfile(path) then
                    local ok, d = pcall(function() return Http:JSONDecode(readfile(path)) end)
                    if ok and d.fullMoon and d.placeId == game.PlaceId and os.time() - d.t < 30 then return d.jobId end
                end
            end
        end
        local function apiSync(myRole)
            local url = cfg().ApiUrl
            local req = http_request or request or (syn and syn.request) or (http and http.request)
            if not url or url == "" or not req or myRole == "solo" then return end
            local st, main = state(), (cfg().Main or {})[1]
            local res = req({Url = url .. "/v4info", Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = Http:JSONEncode({
                v = 1, username = LocalPlayer.Name, role = myRole, groupId = cfg().ApiGroup, placeId = tostring(game.PlaceId), jobId = game.JobId,
                fullMoon = moonNow(), nearFM = false, alive = body(LocalPlayer) ~= nil, ready = playerAtDoor(LocalPlayer) == true, race = st.race,
                canTrial = st.kind == "ready", needsTraining = st.kind == "train", needsPurchase = st.kind == "buy", complete = st.kind == "done",
                updatedAt = math.floor(workspace:GetServerTimeNow()), soluonggroup = 1, limitMainUp = 1,
                groups = {{id = cfg().ApiGroup, name = cfg().ApiGroup, helpers = cfg().Helpers or {}}},
            })})
            if not res or res.StatusCode ~= 200 then return end
            local data = Http:JSONDecode(res.Body)
            local info = main and data.accounts and data.accounts[main]
            local fresh = info and workspace:GetServerTimeNow() - (tonumber(info.updatedAt) or 0) < 25
            S.apiJob = (fresh and info.fullMoon) and info.jobId or nil
        end
        local function followJob()
            local job = fileMainJob() or S.apiJob
            if job and job ~= game.JobId then return job end
        end

        -- chọn việc V4 cần làm lúc này; nil = nhường cho task khác
        local function decide()
            local c = cfg()
            if SeaIndex ~= 3 or not (c.AutoTrial or c.AutoTrain or c.AutoBuyGear) then return nil end
            local st = state()
            if st.kind == "unsupported" or st.kind == "no_v3" then return nil end
            claimGear()
            local myRole = role()
            if c.AutoTrial then
                if S.didTrial > 0 and os.clock() - S.didTrial < 420 and (timerVisible() or arenaOpen()) then return "trial" end
                local opened = st.kind ~= "no_lever" and st.kind ~= "quest"
                if moonNow() and opened and ((myRole == "helper" and mainHere()) or (myRole ~= "helper" and st.kind == "ready")) then
                    return "trial"
                end
            end
            if myRole == "helper" and followJob() then return "follow" end
            if st.kind == "ready" then
                if c.HopFullMoon and myRole ~= "helper" and not moonNow() then return "hopfm" end
                return nil
            end
            if st.kind == "quest" then return "quest" end
            if st.kind == "train" and c.AutoTrain then return "train" end
            if st.kind == "buy" and c.AutoBuyGear then
                if (ScriptStorage.PlayerData.Fragments or 0) >= st.cost then return "buy" end
                if c.FragmentFarm then return "frag" end
            end
            return nil
        end

        local function fragmentStep(cost)
            SetTask("MainTask", "Race V4 | Farm Fragment " .. tostring(ScriptStorage.PlayerData.Fragments or 0) .. "/" .. cost)
            local raid = FunctionsHandler.AutoRaidIce
            if raid.Initalized then
                local old = Config.AutoRaidIce_TargetFragments
                Config.AutoRaidIce_TargetFragments = cost
                local ok, raided = pcall(function()
                    if not raid.Methods.Refresh:Call() then return false end
                    if not (FunctionsHandler.RaidController.Methods.GetCurrentRaidIsland:Call() or CheckSpecialMicrochip()
                        or raid.Methods.BuyChip:Call()) then return false end
                    raid.Methods.Start:Call()
                    return true
                end)
                Config.AutoRaidIce_TargetFragments = old
                if ok and raided then return end
            end
            -- không raid được lúc này -> Cake Prince
            local boss = workspace.Enemies:FindFirstChild("Cake Prince")
            if boss then
                CombatController.Attack("Cake Prince")
                return
            end
            if os.clock() - S.cakeAt >= 5 then
                S.cakeAt = os.clock()
                if string.find(tostring(invoke("CakePrinceSpawner")), "open the portal now", 1, true) then
                    invoke("CakePrinceSpawner", true)
                end
            end
            if CombatController.Search(CAKE_UNLOCK_MOBS) then
                CombatController.Attack(CAKE_UNLOCK_MOBS)
            else
                TweenController.Create(CAKE_AREA_CF)
            end
        end

        local function trialStep()
            local race = raceName()
            if arenaOpen() and os.clock() - S.didTrial < 420 then
                local root, hum = body(LocalPlayer)
                if role() == "helper" then
                    if not S.resetDone and root and (root.Position - TEMPLE).Magnitude < 3000 then
                        S.resetDone = true
                        SetTask("MainTask", "Race V4 | Helper reset để main thắng")
                        hum.Health = 0
                    end
                else
                    SetTask("MainTask", "Race V4 | Arena: chờ helper reset (script không đánh người chơi)")
                end
                return
            end
            S.resetDone = false
            local root = body(LocalPlayer)
            if not root then return end
            local place = trialPlace(race)
            if place and (root.Position - place.Position).Magnitude < 1500 then
                SetTask("MainTask", "Race V4 | Đang làm " .. TRIAL[race])
                S.didTrial = os.clock()
                doTrial(race, place)
                return
            end
            if timerVisible() then return end
            local door = doorOf(race)
            if not door or (root.Position - TEMPLE).Magnitude > 3000 then
                SetTask("MainTask", "Race V4 | Vào Temple of Time")
                pcall(invoke, "requestEntrance", TEMPLE)
                task.wait(1.5)
                return
            end
            if (door.Position - root.Position).Magnitude > (cfg().DoorDistance or 12) then
                SetTask("MainTask", "Race V4 | Tới cửa tộc " .. race)
                TweenController.Create(door.CFrame)
                return
            end
            doorSync()
        end

        local function start(mode)
            S.training = mode == "train"
            if mode == "trial" then
                trialStep()
                task.wait(0.1)
            elseif mode == "follow" then
                local job = followJob()
                if job and os.clock() - S.followAt > 30 then
                    S.followAt = os.clock()
                    SetTask("MainTask", "Race V4 | Theo main sang server Full Moon")
                    RS.__ServerBrowser:InvokeServer("teleport", job)
                end
                task.wait(1)
            elseif mode == "hopfm" then
                HopTag("Full Moon")
            elseif mode == "quest" then
                SetTask("MainTask", "Race V4 | Làm bước quest Sealed King")
                pcall(invoke, "RaceV4Progress", state().progress == 1 and "Begin" or "Continue")
                invalidate()
                task.wait(2)
            elseif mode == "buy" then
                SetTask("MainTask", "Race V4 | Trả Ancient One (" .. state().cost .. " Fragment)")
                pcall(invoke, "UpgradeRace", "Buy")
                invalidate()
                task.wait(1)
            elseif mode == "frag" then
                fragmentStep(state().cost)
            elseif mode == "train" then
                local spot = TRAIN[cfg().TrainSpot] or TRAIN.Bone
                SetTask("MainTask", "Race V4 | Train thanh tộc (" .. tostring(cfg().TrainSpot) .. ")")
                if CombatController.Search(spot.mobs) then
                    CombatController.Attack(spot.mobs)
                else
                    TweenController.Create(spot.cf)
                    task.wait(0.5)
                end
            end
        end

        FunctionsHandler.RaceV4Trial:Register()
        FunctionsHandler.RaceV4Trial:RegisterMethod("Refresh", function()
            local ok, mode = pcall(decide)
            if not ok then
                warn("[V4] " .. tostring(mode))
                mode = nil
            end
            S.busy = mode == "trial"
            if mode ~= "train" then S.training = false end
            return mode
        end)
        FunctionsHandler.RaceV4Trial:RegisterMethod("Start", function(mode)
            local ok, err = pcall(start, mode)
            if not ok then
                warn("[V4] " .. tostring(err))
                task.wait(1)
            end
        end)

        -- đầy thanh tộc thì bấm Y để biến hình (đòn đánh chạy trong vòng lặp khác)
        task.spawn(function()
            while task.wait(0.5) do
                if S.training then
                    pcall(function()
                        local ch = LocalPlayer.Character
                        local energy, form = ch:FindFirstChild("RaceEnergy"), ch:FindFirstChild("RaceTransformed")
                        if energy and form and energy.Value >= 1 and not form.Value then SendKey("Y", 0.1) end
                    end)
                end
            end
        end)
        task.spawn(function()
            while task.wait(3) do
                local ok, err = pcall(function()
                    if SeaIndex ~= 3 or not (cfg().SharedFile or cfg().ApiUrl ~= "") then return end
                    local myRole = role()
                    if myRole == "main" then fileWrite() end
                    apiSync(myRole)
                end)
                if not ok then warn("[V4 link] " .. tostring(err)) end
            end
        end)
    end
    function __LoadSecretQuest()
        localPlayer = game.Players.LocalPlayer
        ReplicatedStorage = game:GetService("ReplicatedStorage")
        SQSettings = SQSettings or {}
        SQSettings["Auto Secret Quest"] = false
        SQSettings["Hidden Hop Dead Hour"] = (Config.Items.SecretQuestHop == true)
        SQSettings["Hop Server For Secret Quest"] = (Config.Items.SecretQuestHop == true)
        SQSettings["Select Weapon"] = "Melee"
        SaveSettings = function(k, v) SQSettings[k] = v end
        ToTarget = function(cf)
            if typeof(cf) == "Vector3" then cf = CFrame.new(cf) end
            return TweenController.Create(cf)
        end
        StopTweenNow = function() pcall(TweenController.Cancel) end
        TweenManager = {CancelTweenOnly = StopTweenNow, CancelCurrent = StopTweenNow}
        ReleaseTweenPhysics = function() end
        SizePart = function(mob)
            pcall(function()
                local hrp = mob:FindFirstChild("HumanoidRootPart")
                if hrp then
                    hrp.Size = Vector3.new(50, 50, 50)
                    hrp.Transparency = 0.75
                    hrp.CanCollide = false
                end
            end)
        end
        BringMob = function(mob)
            pcall(function()
                local hrp = mob and mob:FindFirstChild("HumanoidRootPart")
                if not hrp then return end
                for _, v in pairs(workspace.Enemies:GetChildren()) do
                    local vh = v ~= mob and v.Name == mob.Name and v:FindFirstChild("HumanoidRootPart")
                    if vh and v:FindFirstChild("Humanoid") and v.Humanoid.Health > 0
                        and (vh.Position - hrp.Position).Magnitude < 300 then
                        vh.CFrame = hrp.CFrame
                        vh.CanCollide = false
                    end
                end
            end)
        end
        UsedualFlock = function()
            pcall(function() FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Melee") end)
        end
        ClickM1 = function() pcall(function() _G.FastAttack = os.time() end) end
        getgenv().ClickM1 = ClickM1
        FormatMagnetTime = function(s)
            s = math.max(0, math.floor(tonumber(s) or 0))
            return string.format("%d:%02d", math.floor(s / 60), s % 60)
        end
        VxezeLog = function(a, b) print("[SecretQuest]", tostring(a), tostring(b)) end
        VxezeNotify = function(title, desc)
            pcall(SetTask, 'SubTask', "Secret Quest | " .. tostring(title) .. (desc and (": " .. tostring(desc)) or ""))
        end
        Place_Id = {sea1 = function() return SeaIndex == 1 end, sea2 = function() return SeaIndex == 2 end, sea3 = function() return SeaIndex == 3 end}
	if type(GetInventoryItems) ~= "function" then
		GetInventoryItems = function()
			local ok, list = pcall(function()
				local IRS = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemReplicationService"))
				local IC = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemConfig"))
				local out = {}
				local keys = IRS.KEYS
				for _, item in pairs(IRS:GetItems(keys.QUANTITY)) do
					if item.Value and item.Value > 0 then
						local ok2, cfg = pcall(function()
							return IC.match(item.ItemId):unwrap()
						end)
						if ok2 and cfg and cfg.Display then
							local cat = cfg.Display.Category
							local storage = cfg.Index and cfg.Index.StorageKey
							local name = (cat == "Blox Fruit") and (storage or cfg.Display.Name)
								or (cfg.Display.Name or storage or ("ItemId_" .. item.ItemId))
							local mastery = IRS:ReadItem(keys.MASTERY, item.ItemId, item.NetworkedUID) or 0
							table.insert(out, {
								Name = name,
								Type = cat,
								Count = item.Value,
								Mastery = mastery,
								ItemId = item.ItemId,
								UID = item.NetworkedUID,
							})
						end
					end
				end
				return out
			end)
			return ok and list or {}
		end
	end
	HiddenEvent = {
		progress = {},
		checked = 0,
		current = nil,
		step = "Idle",
		handlers = {},
		skipped = {},
		lastNotify = {},
	}
	GetHiddenProgress = function(arg)
		local flag
		if arg then
			flag = arg
		else
			local checked = HiddenEvent.checked
			flag = os.clock() - checked > 15
		end
		if flag then
			HiddenEvent.checked = os.clock()
			local ok, result = pcall(function()
				return ReplicatedStorage.Modules.Net["RF/RequestBonusMomentReplication"]:InvokeServer({ Type = "GetMomentProgress" })
			end)
			if ok and type(result) == "table" and type(result.Data) == "table" then
				ReportHiddenDone(HiddenEvent.progress, result.Data)
				HiddenEvent.progress = result.Data
			end
		end
		return HiddenEvent.progress
	end
	local function isDone(v)
		return v == true or (type(v) == "table" and v.Completed == true)
	end
	ReportHiddenDone = function(arg, arg2)
		local done = 0
		for k, v6 in pairs(arg2) do
			if isDone(v6) then
				done = done + 1
				local old = type(arg) == "table" and arg[k]
				if old ~= nil and old ~= false and not isDone(old) then
					HiddenNotify((tostring(k):match("([^/]+)$") or tostring(k)) .. " completed", "done" .. tostring(k), "reward", { SubContent = done .. "/39 secret quests", Duration = 8 })
				end
			end
		end
		local total = 39
		if type(HiddenQuests) == "table" and #HiddenQuests > 0 then
			total = #HiddenQuests
			local c = 0
			for _, q in ipairs(HiddenQuests) do
				if isDone(arg2["Sea1/" .. tostring(q.Island) .. "/" .. tostring(q.Name)]) then c = c + 1 end
			end
			if c > done then done = c end
		end
		HiddenEvent.total = total
		HiddenEvent.done = math.min(done, total)
		HiddenEvent.doneAt = os.clock()
	end
	HiddenNotify = function(arg, key, arg2, arg3)
		key = key or arg
		if os.clock() - (HiddenEvent.lastNotify[key] or 0) < 20 then
			return
		end
		HiddenEvent.lastNotify[key] = os.clock()
		local tbl9 = arg3 or {}
		tbl9.Key = key
		VxezeNotify("Hidden Event", arg, arg2 or "info", tbl9)
	end
	SetHiddenStep = function(step)
		if step ~= HiddenEvent.step then
			local stepShape = tostring(step):gsub("%d+", "#")
			if stepShape ~= HiddenEvent.stepShape then
				HiddenEvent.stepShape = stepShape
				VxezeLog("Hidden", step)
			end
		end
		HiddenEvent.step = step
	end
	HiddenModules = setmetatable({}, { __index = function(arg, arg2)
		local handlers = {
			Controller = function()
				return require(ReplicatedStorage.Controllers.BonusMomentsController)
			end,
			Guide = function()
				return require(ReplicatedStorage.BonusMomentsGuide)
			end,
			Map = function()
				return require(ReplicatedStorage.Definitions.Map)
			end,
			NpcList = function()
				return require(ReplicatedStorage.NPCManager.NPCList)
			end,
			Dialogues = function()
				return require(ReplicatedStorage.DialoguesList)
			end,
			RegisterAttack = function()
				return ReplicatedStorage.Modules.Net:WaitForChild("RE/RegisterAttack")
			end,
			RegisterHit = function()
				return require(ReplicatedStorage.Modules.Net):RemoteEvent("RegisterHit", true)
			end,
		}
		local v6 = handlers[arg2] and handlers[arg2]()
		rawset(arg, arg2, v6)
		return v6
	end })
	GetHiddenIsland = function(arg)
		HiddenEvent.islands = HiddenEvent.islands or {}
		if HiddenEvent.islands[arg] == nil then
			local v6 = HiddenModules.Map.findCurrentMap()
			local v7 = pairs
			local islands = v6 and v6.Islands or {}
			for _, island in v7(islands) do
				if island.Index.Key == arg then
					HiddenEvent.islands[arg] = island
				end
			end
		end
		return HiddenEvent.islands[arg]
	end
	GetHiddenMoment = function(arg)
		return HiddenModules.Controller:GetLoadedMoments()[arg]
	end
	HiddenRelease = function()
		local anchored = HiddenEvent.anchored
		if anchored and anchored.Parent then
			anchored.Anchored = false
		end
		HiddenEvent.anchored = nil
	end
	HiddenMove = function(arg)
		HiddenRelease()
		if SQSettings["Auto Secret Quest"] then
			ToTarget(arg)
		end
	end
	HiddenGoTo = function(arg, arg2)
		if localPlayer:DistanceFromCharacter(arg) <= (arg2 or 8) then
			return true
		end
		HiddenMove(CFrame.new(arg))
		return false
	end
	HiddenGoToIsland = function(arg)
		local v6 = GetHiddenIsland(arg)
		if not v6 then
			return
		end
		SetHiddenStep("Travel to " .. arg)
		local position = v6.TeleportPoints[1].Position
		local v7 = nil
		for _, child in ipairs(workspace._WorldOrigin.Locations:GetChildren()) do
			if child.Name == v6.Reference.Location then
				local magnitude = (child.Position - v6.World.Position).Magnitude
				if not v7 or magnitude < v7 then
					position = child.Position
					v7 = magnitude
				end
			end
		end
		return HiddenGoTo(position + Vector3.new(0, 30, 0), 150)
	end
	HiddenHold = function(arg)
		local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart then
			return
		end
		if (humanoidRootPart.Position - arg.Position).Magnitude > 3 then
			HiddenMove(arg)
			return
		end
		if HiddenEvent.anchored ~= humanoidRootPart then
			humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
			humanoidRootPart.Anchored = true
			HiddenEvent.anchored = humanoidRootPart
		end
		HiddenEvent.holdTime = tick()
		TweenHoldUntil = tick() + 1
	end
	SweepHiddenTrigger = function(arg, arg2, arg3)
		HiddenRelease()
		local character = localPlayer.Character
		local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
		character = character and character:FindFirstChildOfClass("Humanoid")
		if not humanoidRootPart or not character then
			return
		end
		HiddenEvent.walking = true
		local floatForce = humanoidRootPart:FindFirstChild("FloatForce")
		local maxForce = floatForce and floatForce.MaxForce
		if floatForce then
			floatForce.MaxForce = Vector3.zero
		end
		for k in pairs(NoclipChanged) do
			if k.Parent then
				k.CanCollide = true
			end
		end
		table.clear(NoclipChanged)
		humanoidRootPart.CFrame = CFrame.new(arg2)
		humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
		task.wait(0.4)
		character:MoveTo(arg3)
		local now = tick()
		do local __brk2 = false while true do repeat
			task.wait(0.1)
			tbl3.LastCall = tick()
			TweenHoldUntil = tick() + 1
			if not ((humanoidRootPart.Position - arg3).Magnitude < 6 or tick() - now > 6 or not humanoidRootPart.Parent) then
				break
			end
			__brk2 = true break
		 until true if __brk2 then break end end end
		if floatForce and floatForce.Parent then
			floatForce.MaxForce = maxForce
		end
		HiddenEvent.walking = false
	end
	HiddenDialoguePriority = {
		"not this time",
		"help hasan",
		"return the hat",
		"you're welcome",
		"hand over",
		"claim",
		"reward",
		"i'll get it",
		"accept",
		"let's go",
		"start",
		"yes",
		"sure",
		"okay",
		"go on",
		"continue",
		"so go get it back",
	}
	HiddenDialogueAvoid = {
		"walk away",
		"leave",
		"nevermind",
		"never mind",
		"not now",
		"maybe later",
		"no thanks",
		"no, ",
		"cancel",
		"skip",
		"bye",
		"goodbye",
		"forget it",
		"i'll pass",
		"decline",
		"quit",
		"exit",
		"stop",
	}
	PickHiddenDialogue = function(arg)
		local DialogueController = require(ReplicatedStorage.DialogueController)
		if not DialogueController.Active then
			return false
		end
		local ok, result = pcall(DialogueController.getActiveDialogue)
		ok = ok and result and result._pageStack and result._pageStack[#result._pageStack]
		if not ok then
			return false
		end
		local options2 = ok._options or {}
		if #options2 == 0 then
			pcall(DialogueController.advance)
			return false
		end
		local v6 = ipairs
		arg = arg or {}
		for _, v7 in v6(arg) do
			for _, v8 in ipairs(options2) do
				if string.find(string.lower(type(v8._text) == "table" and table.concat(v8._text, " ") or tostring(v8._text)), string.lower(v7), 1, true) then
					pcall(DialogueController.select, v8)
					return true
				end
			end
		end
		return false
	end
	AutoHiddenDialogue = function()
		if tick() < (HiddenEvent.talking or 0) then
			HiddenEvent.strayDialogue = nil
			return
		end
		if PickHiddenDialogue(HiddenDialoguePriority) then
			HiddenEvent.strayDialogue = nil
			return
		end
		local DialogueController = require(ReplicatedStorage.DialogueController)
		local ok, result = pcall(DialogueController.getActiveDialogue)
		local pageStack = DialogueController.Active and ok and result and result._pageStack and result._pageStack[#result._pageStack]
		if pageStack then
			pageStack = #(pageStack._options or {}) > 0
		end
		if pageStack then
			pageStack = tick() > (HiddenEvent.dialogueBusy or 0)
		end
		if pageStack then
			HiddenEvent.strayDialogue = HiddenEvent.strayDialogue or tick()
			local strayDialogue = HiddenEvent.strayDialogue
			if tick() - strayDialogue > 1.5 then
				HiddenEvent.strayDialogue = nil
				pcall(DialogueController.close)
			end
		else
			HiddenEvent.strayDialogue = nil
		end
	end
	HiddenDialogueLoop = function()
		while SQSettings["Auto Secret Quest"] do
			pcall(AutoHiddenDialogue)
			task.wait(0.4)
		end
	end
	HiddenMaterialMobs = {
		["Yeti Fur"] = { mobs = { "Snow Bandit", "Snowman" }, center = Vector3.new(1350, 60, -1300) },
		Leather = { mobs = { "Brute", "Pirate" }, center = Vector3.new(-1436, 28, 4357) },
		["Scrap Metal"] = { mobs = { "Brute", "Pirate" }, center = Vector3.new(-1436, 28, 4357) },
		["Magma Ore"] = { mobs = { "Military Soldier", "Military Spy" }, center = Vector3.new(-5300, 20, 8500) },
		["Angel Wings"] = { mobs = { "Royal Soldier", "Royal Squad" }, center = Vector3.new(-7030, 5545, 1120) },
		["Fish Tail"] = { mobs = { "Fishman Warrior", "Fishman Commando" }, center = Vector3.new(61000, 23, 1300) },
	}
	CountHiddenMaterial = function(arg)
		local v6, v7, v8 = ipairs(GetInventoryItems() or {})
		local n = 0
		for _, v9 in pairs(v6, v7, v8) do
			if tostring(v9.Name) == arg then
				n = tonumber(v9.Count) or tonumber(v9.Amount) or 1
			end
		end
		return n
	end
	FarmHiddenMaterial = function(arg, arg2)
		local v6 = HiddenMaterialMobs[arg]
		if not v6 then
			return
		end
		arg2 = arg2 or 1
		local now = tick()
		local now2 = tick()
		local str2
		do local __brk3 = false while true do repeat
			local v7 = FindHiddenEnemy(v6.mobs, v6.center, 1500)
			if not v7 then
				HiddenGoTo(v6.center, 120)
				str2 = "Look for " .. v6.mobs[1] .. " to farm " .. arg
				task.wait(0.2)
			else
				str2 = "Farm " .. arg .. " from " .. v7.Name
				HiddenEvent.stallGrace = tick() + 20
				SizePart(v7)
				BringMob(v7)
				UsedualFlock()
				HiddenMove(GetHiddenFarmCFrame(v7))
				getgenv().ClickM1(v7, true)
				task.wait()
			end
			local flag
			if tick() - now2 > 4 then
				local now3 = tick()
				if not (arg2 <= CountHiddenMaterial(arg)) then
					now2 = now3
					flag = tick() - now > 45 or not SQSettings["Auto Secret Quest"]
					if flag then
						__brk3 = true break
					else
						break
					end
				end
			else
				flag = tick() - now > 45 or not SQSettings["Auto Secret Quest"]
				if flag then
					__brk3 = true break
				else
					break
				end
			end
			__brk3 = true break
		 until true if __brk3 then break end end end
		return str2
	end
	FindHiddenWaterSpot = function()
		local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart then
			return
		end
		local GetWaterHeightAtLocation = require(ReplicatedStorage.Util.GetWaterHeightAtLocation)
		local raycastParams = RaycastParams.new()
		raycastParams.FilterType = Enum.RaycastFilterType.Exclude
		raycastParams.FilterDescendantsInstances = { localPlayer.Character, workspace.Characters, workspace.Enemies }
		local function fn(arg)
			local ok, result = pcall(GetWaterHeightAtLocation, arg)
			return ok and tonumber(result)
		end
		local function fn2(arg, arg2)
			local hit = workspace:Raycast(Vector3.new(arg.X, arg2 + 200, arg.Z), Vector3.new(0, -500, 0), raycastParams)
			return hit and hit.Position or nil
		end
		for i_ = 15, 400, 15 do
			for i_2 = 0, 11 do
				local v6 = math.rad(i_2 * 30)
				local sin = math.sin
				local vector = Vector3.new(math.cos(v6), 0, sin(v6))
				local n = humanoidRootPart.Position + vector * i_
				local v7 = fn(n)
				if v7 then
					local v8 = fn2(n, v7)
					if v8 and v8.Y >= v7 - 1 then
						local n3 = n + vector * 14
						local v9 = fn(n3)
						local v10 = v9 and fn2(n3, v9)
						if v9 and (not v10 or v10.Y < v9 - 2) then
							return Vector3.new(v8.X, v8.Y + 3, v8.Z), Vector3.new(n3.X, v9, n3.Z)
						end
					end
				end
			end
		end
	end
	TalkFishermanDialogue = function(arg, arg2, arg3)
		local DialogueController = require(ReplicatedStorage.DialogueController)
		HiddenEvent.dialogueBusy = tick() + (arg3 or 20) + 4
		pcall(DialogueController.close)
		task.wait(0.4)
		local fisherman = HiddenModules.NpcList.List.Fisherman
		if not fisherman then
			return false
		end
		local ok, result = pcall(fisherman.DialogueCallback)
		if not ok or not result then
			return false
		end
		task.spawn(pcall, DialogueController.start, result)
		local now = tick()
		local n = 1
		do local __brk4 = false while true do repeat
			task.wait(0.4)
			local ok2, result2 = pcall(DialogueController.getActiveDialogue)
			local pageStack = ok2 and result2 and result2._pageStack and result2._pageStack[#result2._pageStack]
			if pageStack then
				local options2 = pageStack._options or {}
				if #options2 == 0 then
					pcall(DialogueController.advance)
				else
					local v6 = nil
					for _, v7 in ipairs(options2) do
						local v8 = string.lower(type(v7._text) == "table" and table.concat(v7._text, " ") or tostring(v7._text))
						local v9 = ipairs
						local tbl9 = arg or {}
						for _, v10 in v9(tbl9) do
							if not v6 and string.find(v8, string.lower(v10), 1, true) then
								v6 = v7
							end
						end
					end
					pcall(DialogueController.select, v6 or options2[1])
					n = n + (1)
				end
			end
			local flag = arg2 and arg2() or n > 6
			if not flag then
				flag = tick() - now > (arg3 or 15)
			end
			if not flag then
				break
			end
			__brk4 = true break
		 until true if __brk4 then break end end end
		task.wait(0.5)
		pcall(DialogueController.close)
		return arg2 and arg2() or true
	end
	GoToFisherman = function()
		local fisherman = workspace.NPCs:FindFirstChild("Fisherman")
		fisherman = fisherman and fisherman:GetPivot().Position or Vector3.new(1065, 6, -1083)
		if localPlayer:DistanceFromCharacter(fisherman) <= 12 then
			return true
		end
		if SQSettings["Auto Secret Quest"] then
			return HiddenSettle(fisherman + Vector3.new(0, 1.5, 4), 10)
		end
		ToTarget(CFrame.new(fisherman + Vector3.new(0, 1.5, 4)))
		return false
	end
	CountFishingBait = function(arg)
		local v6 = ipairs
		local tbl9 = GetInventoryItems() or {}
		for _, v7 in v6(tbl9) do
			if tostring(v7.Name) == arg then
				return tonumber(v7.Count) or tonumber(v7.Amount) or 1
			end
		end
		return 0
	end
	BuyHiddenFishingGear = function(arg)
		local selectBait = arg or SQSettings["Select Bait"] or "Basic Bait"
		if DetectRod() and CountFishingBait(selectBait) > 0 then
			return true
		end
		if not GoToFisherman() then
			return false
		end
		if tick() - (HiddenEvent.rodAsked or 0) < 20 then
			return DetectRod() ~= nil
		end
		HiddenEvent.rodAsked = tick()
		if not DetectRod() then
			TalkFishermanDialogue({ "Thanks" }, function()
				return DetectRod() ~= nil
			end, 15)
		end
		if DetectRod() and CountFishingBait(selectBait) <= 0 then
			local v6 = CountFishingBait(selectBait)
			TalkFishermanDialogue({ "Bait", selectBait, "Craft", "Buy", "Confirm", "Yes" }, function()
				return CountFishingBait(selectBait) > v6
			end, 20)
		end
		return DetectRod() ~= nil
	end
	RunHiddenFishing = function()
		if not DetectRod() then
			if not BuyHiddenFishingGear() then
				HiddenNotify("Getting a Fishing Rod from the Fisherman for Chef's Kiss", "chefrod", "start")
				return "Get a Fishing Rod from the Fisherman"
			end
			DetectRod()
		end
		local selectBait = SQSettings["Select Bait"] or "Basic Bait"
		local fishingData = localPlayer.Data:FindFirstChild("FishingData")
		fishingData = fishingData and fishingData:GetAttribute("SelectedBait")
		if not fishingData or fishingData == "None" then
			if CountFishingBait(selectBait) > 0 then
				CommF:InvokeServer("LoadItem", selectBait, { "Usables" })
				task.wait(0.5)
			elseif not BuyHiddenFishingGear(selectBait) then
				return "Buy fishing bait from the Fisherman"
			end
		end
		local fishSpot = HiddenEvent.fishSpot
		if fishSpot then
			fishSpot = tick() - (HiddenEvent.fishSpotAt or 0) > 120
		end
		if fishSpot then
			HiddenEvent.fishSpot = nil
		end
		if not HiddenEvent.fishSpot then
			local v6 = HiddenEvent
			local v7 = HiddenEvent
			local v8, v9 = FindHiddenWaterSpot()
			v6.fishSpot = v8
			v7.fishWater = v9
			HiddenEvent.fishSpotAt = tick()
		end
		local fishSpot2 = HiddenEvent.fishSpot
		if not fishSpot2 then
			return "Looking for a shore to fish from"
		end
		if localPlayer:DistanceFromCharacter(fishSpot2) > 10 then
			HiddenMove(CFrame.new(fishSpot2, HiddenEvent.fishWater or fishSpot2 + Vector3.new(0, 0, 5)))
			return "Go to the shore to fish"
		end
		HiddenHold(CFrame.new(fishSpot2, HiddenEvent.fishWater or fishSpot2 + Vector3.new(0, 0, 5)))
		pcall(RunFishingCycle)
		task.wait(0.4)
		return "Fishing at the shore for Chef's Kiss"
	end
	GetHiddenFishCount = function()
		local tbl9 = {}
		for _, child in ipairs(ReplicatedStorage.FishReplicated.FishData:GetChildren()) do
			tbl9[child.Name] = true
		end
		local v6, v7, v8 = ipairs(GetInventoryItems() or {})
		local n = 0
		for _, v9 in pairs(v6, v7, v8) do
			if tbl9[tostring(v9.Name)] then
				n = n + (tonumber(v9.Count) or 1)
			end
		end
		return n
	end
	PrepareHiddenChef = function(arg)
		if arg["Sea1/Pirate Village/Chef's Kiss"] == true then
			return
		end
		if CountHiddenMaterial("Yeti Fur") < 1 then
			HiddenEvent.current = "Chef's Kiss"
			HiddenEvent.prepUntil = tick() + 60
			SetHiddenStep(FarmHiddenMaterial("Yeti Fur", 1) or "Farm Yeti Fur for Chef's Kiss")
			return true
		end
		if GetHiddenFishCount() < 1 then
			HiddenEvent.current = "Chef's Kiss"
			HiddenEvent.prepUntil = tick() + 60
			SetHiddenStep(RunHiddenFishing() or "Fishing for Chef's Kiss")
			return true
		end
		HiddenEvent.prepUntil = nil
	end
	GatherChefIngredients = function()
		local text = HiddenEvent.chefMissing and HiddenEvent.chefMissing.text or ""
		local v6 = string.lower(text)
		for k in pairs(HiddenMaterialMobs) do
			if string.find(text, k, 1, true) and CountHiddenMaterial(k) < 1 then
				local v7 = FarmHiddenMaterial(k)
				if v7 then
					return v7
				end
			end
		end
		local flag = string.find(v6, "fish", 1, true) ~= nil
		if not flag then
			for _, child in ipairs(ReplicatedStorage.FishReplicated.FishData:GetChildren()) do
				if string.find(text, child.Name, 1, true) then
					flag = true
					break
				end
			end
		end
		if flag then
			local v7 = RunHiddenFishing()
			if v7 then
				return v7
			end
		end
		if string.find(v6, "material", 1, true) or string.find(v6, "ingredient", 1, true) then
			for k in pairs(HiddenMaterialMobs) do
				if CountHiddenMaterial(k) > 0 then
					return
				end
			end
			local v7 = FarmHiddenMaterial("Yeti Fur", 1)
			if v7 then
				return v7
			end
		end
	end
	ResetHiddenMomentFlag = function(arg, arg2, arg3)
		for _, v6 in pairs(getgc()) do
			if type(v6) == "function" and islclosure(v6) and debug.info(v6, "n") == arg2 and string.find(tostring(debug.info(v6, "s")), arg, 1, true) then
				local ok, result = pcall(debug.getupvalues, v6)
				if ok and type(result[arg3]) == "boolean" then
					pcall(debug.setupvalue, v6, arg3, false)
				end
			end
		end
	end
	TalkHiddenQuestNpc = function(arg, arg2)
		pcall(function()
			local v6 = HiddenModules.NpcList.List[arg].DialogueCallback()
			if type(v6) == "table" and type(v6.Get) == "function" then
				v6:Get()
			end
		end)
		task.wait(0.6)
		local v6 = GetHiddenDialogueKey(arg)
		if v6 then
			pcall(HiddenModules.Guide.interactQuestGiver, v6)
		end
		return RunHiddenDialogue(arg2, 10)
	end
	RunHiddenDialogue = function(arg, arg2)
		local DialogueController = require(ReplicatedStorage.DialogueController)
		local now = tick()
		HiddenEvent.dialogueBusy = tick() + (arg2 or 12) + 2
		local flag = false
		do local __brk5 = false while true do repeat
			task.wait(0.3)
			HiddenEvent.stallGrace = tick() + 20
			if PickHiddenDialogue(arg) then
				flag = true
			end
			local flag2 = flag and not DialogueController.Active
			if not flag2 then
				flag2 = tick() - now > (arg2 or 12)
			end
			if not flag2 then
				break
			end
			__brk5 = true break
		 until true if __brk5 then break end end end
		if flag and DialogueController.Active then
			task.wait(1)
			pcall(DialogueController.close)
		end
		return flag
	end
	HiddenSettle = function(arg, arg2)
		if not HiddenGoTo(arg, arg2) then
			HiddenEvent.arrived = nil
			return false
		end
		HiddenHold(CFrame.new(arg))
		HiddenEvent.arrived = HiddenEvent.arrived or tick()
		if not game:GetService("CollectionService"):HasTag(localPlayer, "Teleporting") then
			HiddenEvent.teleportTag = nil
		else
			HiddenEvent.teleportTag = HiddenEvent.teleportTag or tick()
		end
		local arrived = HiddenEvent.arrived
		local flag = tick() - arrived > 1.5
		if flag then
			flag = not HiddenEvent.teleportTag
			if not flag then
				local teleportTag = HiddenEvent.teleportTag
				flag = tick() - teleportTag > 6
			end
		end
		return flag
	end
	ListenHiddenMoment = function(arg, arg2)
		return ReplicatedStorage.Remotes.BonusMomentsRemoteEvent.OnClientEvent:Connect(function(arg3, arg4, ...)
			if arg3 == arg then
				arg2(arg4, ...)
			end
		end)
	end
	HitHiddenPart = function(arg)
		if localPlayer:DistanceFromCharacter(arg.Position) > 12 then
			HiddenMove(arg.CFrame * CFrame.new(0, 0, 6))
			return
		end
		HiddenHold(localPlayer.Character.HumanoidRootPart.CFrame)
		EquipHiddenWeapon("Melee")
		if os.clock() - (HiddenEvent.lastHit or 0) >= 0.4 then
			HiddenEvent.lastHit = os.clock()
			HiddenModules.RegisterAttack:FireServer(0.3)
			HiddenModules.RegisterHit:FireServer(arg)
		end
	end
	IsHiddenEnemyMine = function(arg)
		local attribute = arg:GetAttribute("LocalEnemy")
		if attribute and attribute ~= localPlayer.Name then
			return false
		end
		local num = tonumber(arg:GetAttribute("BossEngagedWith"))
		if num and num ~= localPlayer.UserId and not arg:GetAttribute("BossIndicatorAwakened") then
			return false
		end
		return true
	end
	IsHiddenTarget = function(arg)
		local humanoid = arg and arg.Parent and arg:FindFirstChildWhichIsA("Humanoid")
		return humanoid ~= nil and humanoid.Health > 0 and arg:FindFirstChild("HumanoidRootPart") ~= nil and IsHiddenEnemyMine(arg)
	end
	FindHiddenEnemyNear = function(arg, arg2)
		local huge = math.huge
		local v6 = nil
		for _, child in ipairs(workspace.Enemies:GetChildren()) do
			if IsHiddenTarget(child) and (child:GetPivot().Position - arg).Magnitude <= arg2 then
				local v7 = localPlayer:DistanceFromCharacter(child:GetPivot().Position)
				if v7 < huge then
					huge = v7
					v6 = child
				end
			end
		end
		return v6
	end
	FindHiddenEnemy = function(arg, arg2, arg3)
		local huge = math.huge
		local v6 = nil
		for _, child in ipairs(workspace.Enemies:GetChildren()) do
			if table.find(arg, child.Name) and IsHiddenTarget(child) and (child:GetPivot().Position - arg2).Magnitude <= arg3 then
				local v7 = localPlayer:DistanceFromCharacter(child:GetPivot().Position)
				if v7 < huge then
					huge = v7
					v6 = child
				end
			end
		end
		return v6
	end
	HiddenDodge = { untilTime = 0, target = nil, animations = {}, connection = nil, watching = false }
	IsHiddenDodging = function()return HiddenDodge.target~=nil and tick()<HiddenDodge.untilTime;end
	TriggerHiddenDodge = function(c)if HiddenDodge.target then HiddenDodge.untilTime=math.max(HiddenDodge.untilTime,tick()+math.clamp(c,0.3,8));end;end
	IsHiddenBoss = function(arg)
		if arg:GetAttribute("BossIndicatorAwakened") then
			return true
		end
		local v6 = ipairs
		local tbl9 = HiddenQuests or {}
		for _, v7 in v6(tbl9) do
			if v7.BossNames and table.find(v7.BossNames, arg.Name) then
				return true
			end
		end
		return false
	end
	OnHiddenEnemyAnimation = function(c)if c.Looped then return;end;local n, L=c.Animation and c.Animation.AnimationId or"",tick();local U=HiddenDodge.animations[n];if not U or L-U.since>20 then U={count=0,since=L};HiddenDodge.animations[n]=U;end;U.count=U.count+1;if U.count>4 then return;end;task.wait(0.05);if c.IsPlaying and c.Length>=0.9 then TriggerHiddenDodge(c.Length/math.max(c.Speed,0.1)+0.3);end;end
	OnHiddenEnemySkill = function(n)if not HiddenDodge.target then return;end;if not n:IsA("BodyGyro")and not n:IsA("BodyPosition")and not string.find(n.Name,"KiBlast",1,true)then return;end;local L=n.Parent;while L and L.Parent~=workspace.Enemies do L=L.Parent;end;local U=L and(L:FindFirstChild("HumanoidRootPart"));if not U or L~=HiddenDodge.target and  localPlayer :DistanceFromCharacter(U.Position)>70 then return;end;L=tick();TriggerHiddenDodge(1);while n.Parent and HiddenDodge.target and tick()-L<8 do TriggerHiddenDodge(0.5);task.wait(0.2);end;end
	WatchHiddenEnemy = function(target)
		if HiddenDodge.target == target then
			return
		end
		StopHiddenDodge()
		HiddenDodge.target = target
		local humanoid = target:FindFirstChildOfClass("Humanoid")
		if humanoid then
			humanoid = humanoid:FindFirstChildOfClass("Animator") or humanoid
		end
		if humanoid then
			HiddenDodge.connection = humanoid.AnimationPlayed:Connect(OnHiddenEnemyAnimation)
		end
		if not HiddenDodge.watching then
			HiddenDodge.watching = true
			workspace.Enemies.DescendantAdded:Connect(OnHiddenEnemySkill)
		end
	end
	StopHiddenDodge = function()
		if HiddenDodge.connection then
			HiddenDodge.connection:Disconnect()
			HiddenDodge.connection = nil
		end
		table.clear(HiddenDodge.animations)
		HiddenDodge.target = nil
		HiddenDodge.untilTime = 0
	end
	GetHiddenFarmCFrame = function(c)local n, L=c.HumanoidRootPart,SQSettings["Select Weapon"]=="Blox Fruit";local U=HiddenEvent.farmHeight or L and(getgenv().YPosFruit or 20)or 20;return n.CFrame*CFrame.new(L and-7 or 7,(function() if IsHiddenDodging() then return U+(IsHiddenBoss(c) and 40 or 25) else return U end end)(),0);end
	KillHiddenEnemy = function(fighting)
		local now = tick()
		local v6 = IsHiddenBoss(fighting)
		local n = v6 and 180 or 45
		HiddenEvent.fighting = fighting
		WatchHiddenEnemy(fighting)
		do local __brk6 = false while true do repeat
			task.wait()
			if not fighting:FindFirstChild("HumanoidRootPart") then
				__brk6 = true break
			else
				SizePart(fighting)
				if not v6 then
					BringMob(fighting)
				end
				UsedualFlock()
				local humanoidRootPart = fighting:FindFirstChild("HumanoidRootPart")
				if humanoidRootPart then
					local cFrame = humanoidRootPart.CFrame
					getgenv().AimPos = cFrame
				end
				HiddenMove(GetHiddenFarmCFrame(fighting))
				getgenv().ClickM1(fighting, true)
				if not (not IsHiddenTarget(fighting) or not SQSettings["Auto Secret Quest"] or tick() - now > n) then
					break
				end
				__brk6 = true break
			end
		 until true if __brk6 then break end end end
		HiddenEvent.fighting = nil
		StopHiddenDodge()
	end
	GetHiddenDialogueKey = function(arg)
		local v6 = HiddenModules.NpcList.List[arg]
		local tbl9 = {}
		local fn = nil
		fn = function(arg2, arg3)
			if type(arg2) ~= "function" or tbl9[arg2] or arg3 > 3 then
				return nil
			end
			tbl9[arg2] = true
			local ok, result = pcall(debug.getconstants, arg2)
			local v7 = ipairs
			local tbl10 = ok and result or {}
			for _, v8 in v7(tbl10) do
				if type(v8) == "string" and rawget(HiddenModules.Dialogues, v8) ~= nil then
					return v8
				end
			end
			local ok2, result2 = pcall(debug.getupvalues, arg2)
			local v8 = pairs
			result2 = ok2 and result2 or {}
			for _, v9 in v8(result2) do
				local flag = fn(v9, arg3 + 1) or type(v9) == "table" and fn(rawget(v9, "original"), arg3 + 1)
				if flag then
					return flag
				end
			end
		end
		return fn(v6 and v6.DialogueCallback, 0)
	end
	FindHiddenNpc = function(arg, arg2)
		for _, v6 in ipairs({ workspace.NPCs, ReplicatedStorage.NPCs }) do
			for _, child in ipairs(v6:GetChildren()) do
				if child:IsA("Model") and (child:GetPivot().Position - arg).Magnitude <= arg2 then
					return child
				end
			end
		end
	end
	ClaimHiddenReward = function()
		local v6 = HiddenModules.Guide.getRewardTracker()
		local target = v6 and v6.Options and v6.Options.Target
		HiddenEvent.rewardSeen = HiddenEvent.rewardSeen or {}
		if typeof(target) == "Vector3" then
			HiddenEvent.rewardSeen[tostring(target)] = { position = target, time = tick() }
		end
		local rewardLock = HiddenEvent.rewardLock
		local v7 = rewardLock and HiddenEvent.rewardSeen[tostring(rewardLock)]
		local flag = not v7
		local flag2
		if flag then
			flag2 = flag
		else
			local time_ = v7.time
			flag2 = tick() - time_ > 8
		end
		if not flag2 then
			flag2 = tick() < (HiddenEvent.skipped["Reward:" .. tostring(rewardLock)] or 0)
		end
		if flag2 then
			local v8 = nil
			rewardLock = nil
			for k, v9 in pairs(HiddenEvent.rewardSeen) do
				local v10 = localPlayer:DistanceFromCharacter(v9.position)
				local time_ = v9.time
				local flag3 = tick() - time_ <= 8
				if flag3 then
					flag3 = tick() >= (HiddenEvent.skipped["Reward:" .. k] or 0)
				end
				if flag3 and (not v8 or v10 < v8) then
					rewardLock = v9.position
					v8 = v10
				end
			end
			HiddenEvent.rewardLock = rewardLock
		end
		if typeof(rewardLock) ~= "Vector3" then
			return false
		end
		local reward = tostring(rewardLock)
		local v8 = FindHiddenNpc(rewardLock, 15)
		HiddenEvent.current = "Claim Reward"
		SetHiddenStep("Talk to " .. (v8 and v8.Name or "the quest giver") .. " for reward")
		if not v8 then
			HiddenGoTo(rewardLock + Vector3.new(0, 5, 0), 20)
			return true
		end
		if HiddenSettle(rewardLock + Vector3.new(0, 1.5, 4), 10) then
			HiddenEvent.dialogueBusy = tick() + 12
			pcall(function()
				local v9 = HiddenModules.NpcList.List[v8.Name].DialogueCallback()
				if type(v9) == "table" and type(v9.Get) == "function" then
					v9:Get()
				end
			end)
			task.wait(1)
			local v9 = HiddenModules.Guide.getRewardTracker()
			local v10 = GetHiddenDialogueKey(v8.Name)
			if v10 and v9 and v9.Options and v9.Options.Target == rewardLock then
				HiddenModules.Guide.interactQuestGiver(v10)
			end
			HiddenEvent.checked = 0
			HiddenEvent.rewardSeen[tostring(rewardLock)] = nil
			HiddenEvent.rewardLock = nil
			local flag3 = false
			for i_ = 1, 8 do
				task.wait(0.5)
				local v11 = HiddenModules.Guide.getRewardTracker()
				flag3 = flag3 or v11 and v11.Options and v11.Options.Target == rewardLock
			end
			if flag3 then
				HiddenEvent.skipped["Reward:" .. reward] = tick() + 300
				HiddenNotify("Could not claim the reward from " .. v8.Name .. ", retry later", nil, "warning")
			else
				HiddenNotify("Claimed reward from " .. v8.Name, nil, "reward")
			end
		end
		return true
	end
	EquipHiddenWeapon = function(arg)
		local character = localPlayer.Character
		local v6 = NameWeapon(arg, true)
		local flag = not v6
		if flag then
			flag = os.clock() - (HiddenEvent.loadedWeapon or 0) > 5
		end
		if flag then
			HiddenEvent.loadedWeapon = os.clock()
			for _, v7 in ipairs(GetInventoryItems()) do
				if v7.Type == arg then
					CommF:InvokeServer("LoadItem", v7.Name)
					task.wait(0.5)
					v6 = NameWeapon(arg, true)
					break
				end
			end
		end
		local flag2 = not v6 and arg == "Gun"
		if flag2 then
			flag2 = os.clock() - (HiddenEvent.boughtGun or 0) > 30
		end
		if flag2 then
			HiddenEvent.boughtGun = os.clock()
			VxezeNotify("Hidden Event", "No gun in backpack or inventory, buying a Slingshot for the quest", "info", { Key = "hiddenbuygun" })
			pcall(function()
				CommF:InvokeServer("BuyItem", "Slingshot")
			end)
			task.wait(1)
			for _, v7 in ipairs(GetInventoryItems()) do
				if v7.Type == "Gun" then
					CommF:InvokeServer("LoadItem", v7.Name)
					task.wait(0.5)
					break
				end
			end
			v6 = NameWeapon(arg, true)
		end
		if v6 and v6.Parent ~= character then
			character.Humanoid:EquipTool(v6)
		end
		return v6
	end
	GetHiddenState = function(arg, arg2)
		HiddenEvent.states = HiddenEvent.states or {}
		local tbl9 = HiddenEvent.states[arg]
		if not tbl9 then
			tbl9 = {}
			HiddenEvent.states[arg] = tbl9
			ListenHiddenMoment(arg, function(arg3, ...)
				local v6 = tbl9
				local v7 = table.pack(...)
				local v8 = arg2
				v7.n = 3 + v7.n - 1
				table.move(v7, 1, v7.n, 3, v7)
				v7[1] = v6
				v7[2] = arg3
				v8(table.unpack(v7, 1, v7.n))
			end)
		end
		return tbl9
	end
	FindTaggedPartNear = function(arg, arg2)
		for _, v6 in ipairs(game:GetService("CollectionService"):GetTagged("M1HitRegistry")) do
			if (v6.Position - arg).Magnitude <= arg2 then
				return v6
			end
		end
	end
	GetPrisonLocation = function(arg)
		local bonusMomentLocations = workspace.Map.Prison:FindFirstChild("BonusMoment_Locations", true)
		bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild(arg, true)
		return bonusMomentLocations and bonusMomentLocations:GetPivot().Position
	end
	FindHiddenEnemyMatch = function(arg, arg2, arg3)
		local huge = math.huge
		local v6 = nil
		for _, child in ipairs(workspace.Enemies:GetChildren()) do
			if IsHiddenTarget(child) and (child:GetPivot().Position - arg2).Magnitude <= arg3 then
				for _, v7 in ipairs(arg) do
					if string.find(child.Name, v7, 1, true) then
						local v8 = localPlayer:DistanceFromCharacter(child:GetPivot().Position)
						if v8 < huge then
							huge = v8
							v6 = child
						end
						break
					end
				end
			end
		end
		return v6
	end
	FindHiddenPromptNear = function(arg, arg2, arg3)
		local v6, v7, v8 = ipairs(arg)
		local v9 = nil
		local v10 = nil
		for _, v11 in pairs(v6, v7, v8) do
			for _, descendant in ipairs(v11:GetDescendants()) do
				if descendant:IsA("ProximityPrompt") and descendant.Enabled then
					local parent = descendant.Parent
					local worldPosition = parent:IsA("Attachment") and parent.WorldPosition or parent:IsA("BasePart") and parent.Position or parent:IsA("Model") and parent:GetPivot().Position
					local magnitude = worldPosition and (worldPosition - arg2).Magnitude
					if magnitude and magnitude <= arg3 and (not v9 or magnitude < v9) then
						v9 = magnitude
						v10 = descendant
					end
				end
			end
		end
		return v10
	end
	HoldHiddenPrompt = function(arg)
		if not pcall(function()
			arg:InputHoldBegin()
			task.wait(arg.HoldDuration + 0.35)
			arg:InputHoldEnd()
		end) and fireproximityprompt then
			pcall(fireproximityprompt, arg, arg.HoldDuration + 0.35)
		end
	end
	FindTaggedPartIn = function(arg)
		if not arg then
			return nil
		end
		local v6 = nil
		local v7 = nil
		for _, v8 in ipairs(game:GetService("CollectionService"):GetTagged("M1HitRegistry")) do
			if v8:IsDescendantOf(arg) then
				local v9 = localPlayer:DistanceFromCharacter(v8.Position)
				if not v6 or v9 < v6 then
					v6 = v9
					v7 = v8
				end
			end
		end
		return v7
	end
	GetNpcPosition = function(arg)
		local v6 = workspace.NPCs:FindFirstChild(arg) or ReplicatedStorage.NPCs:FindFirstChild(arg)
		if v6 then
			return v6:GetPivot().Position
		end
		local v7 = require(ReplicatedStorage.NPCManager).getNPCsByName(arg)[1]
		local instance = v7 and v7._modelState and v7._modelState._instance
		return instance and instance:GetPivot().Position
	end
	HoistHiddenFlag = function(arg, arg2)
		local humanoidRootPart = localPlayer.Character.HumanoidRootPart
		local tbl9 = {}
		local flag = false
		local v6 = ListenHiddenMoment("Fortress Flagpole", function(arg3, arg4, arg5, arg6)
			if arg3 == "Shell" and typeof(arg4) == "Vector3" then
				table.insert(tbl9, { position = arg4, time = tick() + (arg5 or 1.4), radius = arg6 or 9 })
			elseif arg3 == "Completed" then
				flag = true
			end
		end)
		arg:FireServer("Hoist")
		local now = tick()
		local v7 = arg2
		while SQSettings["Auto Secret Quest"] and not flag and tick() - now < 100 and humanoidRootPart.Parent do
			task.wait(0.05)
			local flag2 = false
			for _, v8 in ipairs(tbl9) do
				local vector = Vector3.new(v7.X - v8.position.X, 0, v7.Z - v8.position.Z)
				if not flag2 then
					local n = v8.time + 0.5
					flag2 = tick() < n and vector.Magnitude < v8.radius + 4
				end
			end
			if flag2 then
				local v8 = nil
				for i_ = 0, 330, 30 do
					for _, v9 in ipairs({ 2, 7, 12, 15 }) do
						local n = arg2 + Vector3.new(math.cos(math.rad(i_)) * v9, 0, math.sin(math.rad(i_)) * v9)
						local v10, v11, v12 = ipairs(tbl9)
						local huge = math.huge
						for _, v13 in pairs(v10, v11, v12) do
							local n3 = v13.time + 0.5
							if tick() < n3 then
								local radius = v13.radius
								huge = math.min(huge, Vector3.new(n.X - v13.position.X, 0, n.Z - v13.position.Z).Magnitude - radius)
							end
						end
						if not v8 or huge > v8 then
							v8 = huge
							v7 = n
						end
					end
				end
			end
			if (humanoidRootPart.Position - v7).Magnitude > 1.5 then
				humanoidRootPart.CFrame = CFrame.new(v7)
			end
			humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
			for i_ = #tbl9, 1, -1 do
				if tbl9[i_].time + 1.5 < tick() then
					table.remove(tbl9, i_)
				end
			end
		end
		v6:Disconnect()
		HiddenEvent.checked = 0
	end
	TalkHiddenNpc = function(arg, arg2)
		local DialogueController = require(ReplicatedStorage.DialogueController)
		HiddenEvent.talking = tick() + 25
		local function fn()
			local v6 = DialogueController.getActiveDialogue()
			return v6 and v6._pageStack[#v6._pageStack]
		end
		pcall(DialogueController.close)
		task.wait(0.3)
		task.spawn(pcall, DialogueController.start, HiddenModules.NpcList.List[arg].DialogueCallback())
		local now = tick()
		local n = 0
		do local __brk7 = false while true do repeat
			if tick() - now < 20 and n < #arg2 then
				task.wait(0.4)
				local v6 = fn()
				if v6 then
					local options2 = v6._options or {}
					if #options2 == 0 then
						pcall(DialogueController.advance)
						break
					else
						local v7 = nil
						for _, v8 in ipairs(options2) do
							if table.concat(v8._text or {}, " ") == arg2[n + 1] then
								v7 = v8
							end
						end
						if v7 then
							n = n + (1)
							DialogueController.select(v7)
							task.wait(1)
							break
						end
					end
				else
					break
				end
			end
			__brk7 = true break
		 until true if __brk7 then break end end end
		task.wait(1)
		pcall(DialogueController.close)
		return n == #arg2
	end
	RunHiddenTempleIntel = function(arg)
		local v6 = GetHiddenState("Temple Intel", function(arg2, arg3, arg4, arg5)
			if arg3 == "Reveal" then
				arg2.revealed = tick()
				arg2.solved = arg5 == true
			elseif arg3 == "Storm" then
				arg2.storm = arg4 == true
			elseif arg3 == "Clear" or arg3 == "Dropped" then
				arg2.storm = false
				arg2.solved = false
				arg2.carrying = false
			end
		end)
		if not rawget(arg, "HiddenGuard") then
			local fireServer = arg.FireServer
			arg.HiddenGuard = true
			arg.FireServer = function(arg2, arg3, ...)
				if arg3 == "Struck" then
					return
				end
				local v7 = table.pack(...)
				local v8 = fireServer
				v7.n = 3 + v7.n - 1
				table.move(v7, 1, v7.n, 3, v7)
				v7[1] = arg2
				v7[2] = arg3
				return v8(table.unpack(v7, 1, v7.n))
			end
		end
		if v6.carrying or v6.storm then
			local v7 = GetNpcPosition("Sky Quest Giver 2")
			if v7 and HiddenSettle(v7 + Vector3.new(0, 1.5, 4), 10) then
				TalkHiddenNpc("Sky Quest Giver 2", { "The old temple", "Hand over the Intel" })
				HiddenEvent.checked = 0
				v6.carrying = false
			end
			return "Bring the Intel back to Sky Quest Giver 2"
		end
		local flag = not v6.revealed
		if not flag then
			local revealed = v6.revealed
			flag = tick() - revealed > 6
		end
		if flag then
			if HiddenSettle(Vector3.new(-7389.5, 5599, 339) + Vector3.new(0, 6, 0), 10) then
				local arrived = HiddenEvent.arrived
				if tick() - arrived > 9 then
					HiddenEvent.arrived = nil
					local v7 = GetNpcPosition("Sky Quest Giver 2")
					local now = tick()
					while SQSettings["Auto Secret Quest"] and tick() - now < 60 do
						task.wait(0.3)
						if v7 and HiddenSettle(v7 + Vector3.new(0, 1.5, 4), 10) then
							TalkHiddenNpc("Sky Quest Giver 2", { "The old temple", "I'll get it" })
							return "Accept The old temple quest"
						end
					end
					return "Accept The old temple quest"
				end
			end
			return "Enter the old temple"
		end
		if not HiddenSettle(Vector3.new(-7389.5, 5599, 339) + Vector3.new(0, 6, 0), 10) then
			HiddenEvent.stallGrace = tick() + 5
			return "Go back into the old temple"
		end
		if not v6.solved then
			arg:FireServer("Solved")
			task.wait(2)
			return "Turn the coils"
		end
		if arg:InvokeServer("TakeIntel") == true then
			v6.carrying = true
			HiddenNotify("Took the Intel, running back", nil, "found")
		end
		return "Take the Intel"
	end
	RunHiddenLookout = function(arg)
		local response = arg:InvokeServer("StartAttempt")
		if type(response) ~= "table" or type(response.Token) ~= "string" or type(response.Manifest) ~= "table" then
			return "Captain is not ready for lookout duty", true
		end
		local response2
		while SQSettings["Auto Secret Quest"] do repeat
			local str2 = "/4: watching " .. #response.Manifest .. " ships"
			SetHiddenStep("Lookout round " .. tostring(response.Round) .. str2)
			local now = tick()
			do local __brk8 = false while true do repeat
				response2 = arg:InvokeServer("ObservationFinished", response.Token)
				local v6 = nil
				if type(response2) ~= "table" then
					response2 = v6
					__brk8 = true break
				else
					if response2.Ready == false then
						task.wait(math.clamp(tonumber(response2.RetryAfter) or 1, 0.2, 5))
						response2 = nil
						if not (tick() - now > 120) then
							break
						end
					end
					__brk8 = true break
				end
			 until true if __brk8 then break end end end
			if not response2 then
				arg:InvokeServer("AbortAttempt", response.Token)
				return "Lookout observation failed, retrying", true
			end
			local n = 0
			for _, v6 in ipairs(response.Manifest) do
				if v6.Boat == response2.TargetBoat and v6.FlagColor == response2.TargetFlagColor then
					n = n + (1)
				end
			end
			local response3 = arg:InvokeServer("SubmitAnswer", response.Token, n)
			if type(response3) ~= "table" then
				return "Lookout answer was rejected", true
			end
			if response3.Correct ~= true then
				if type(response3.FinaleToken) == "string" then
					arg:InvokeServer("FinishFinale", response3.FinaleToken)
				end
				HiddenNotify("Lookout miscounted (" .. n .. " " .. tostring(response2.TargetFlagColor) .. " " .. tostring(response2.TargetBoat) .. "), retrying", nil, "warning")
				return "Lookout miscount, retrying"
			end
			if type(response3.NextRound) == "table" and type(response3.NextRound.Token) == "string" then
				response = response3.NextRound
				task.wait(1.25)
				break
			end
			if type(response3.FinaleToken) == "string" then
				arg:InvokeServer("FinishFinale", response3.FinaleToken)
			end
			HiddenModules.Guide.interactQuestGiver("TravelDressrosa")
			HiddenEvent.checked = 0
			HiddenNotify("Lookout duty complete", nil, "success")
			return "Lookout duty complete"
		 until true end
		return "Lookout stopped"
	end
	BuildHiddenSnowman = function(arg)
		if not HiddenSettle(Vector3.new(1300, 60, -1450), 40) then
			return "Go to the Frozen Village square"
		end
		local tbl9 = {}
		local flag = false
		local Snowman = ListenHiddenMoment("Snowman", function(arg2, arg3)
			if arg2 == "Setup" and type(arg3) == "table" then
				for k, v6 in pairs(arg3) do
					tbl9[k] = v6
				end
			elseif arg2 == "Alive" then
				flag = true
			end
		end)
		arg:FireServer("Init")
		task.wait(3)
		if not next(tbl9) then
			Snowman:Disconnect()
			return "Waiting for snow piles on Frozen Village", true
		end
		local humanoidRootPart = localPlayer.Character.HumanoidRootPart
		local snowmanBallRemote = ReplicatedStorage.Remotes.SnowmanBallRemote
		local snowmanStackRemote = ReplicatedStorage.Remotes.SnowmanStackRemote
		local tbl10 = {}
		local tbl11 = {}
		HiddenEvent.snowSequence = (HiddenEvent.snowSequence or 0) + 1000
		local function fn()
			local v6 = HiddenEvent
			v6.snowSequence = v6.snowSequence + 1
			local tbl12 = {}
			for _, v7 in ipairs(tbl10) do
				table.insert(tbl12, { i = v7.i, c = v7.c, d = v7.d })
			end
			snowmanBallRemote:FireServer(HiddenEvent.snowSequence, tbl12)
		end
		local function fn2(arg2)
			local now = tick()
			HiddenEvent.arrived = nil
			while SQSettings["Auto Secret Quest"] and tick() - now < 60 do
				task.wait(0.1)
				fn()
				if HiddenSettle(arg2, 8) then
					return true
				end
			end
		end
		local n = 0
		local cframe = nil
		do local __brk9 = false for k, v6 in pairs(tbl9) do repeat
			if not (not SQSettings["Auto Secret Quest"] or not fn2(v6.Position + Vector3.new(0, 3, 0))) then
				SetHiddenStep("Roll snowball " .. n + 1 .. "/3")
				arg:FireServer("GrabSnowball", k)
				n = n + (1)
				local tbl12 = { i = n, c = humanoidRootPart.CFrame, d = 5 }
				table.insert(tbl10, tbl12)
				local n3 = humanoidRootPart.CFrame.LookVector * Vector3.new(1, 0, 1)
				local vector = n3.Magnitude < 0.1 and Vector3.new(0, 0, -1) or n3.Unit
				for i_ = 3.5, 315, 3.5 do
					task.wait(0.066666666666666666)
					tbl12.d = math.clamp(i_ / 300, 0, 1) * 10 + 5
					tbl12.c = CFrame.new(humanoidRootPart.Position + vector * (tbl12.d / 2 + 2.5))
					fn()
				end
				if not cframe then
					cframe = CFrame.new(tbl12.c.Position - Vector3.new(0, tbl12.d / 2, 0))
				else
					SetHiddenStep("Stack snowball " .. n .. "/3")
					fn2(cframe.Position + Vector3.new(0, 3, 12))
					tbl12.c = CFrame.new(cframe.Position + Vector3.new(0, 7.5, 0))
					fn()
					task.wait(0.2)
					table.insert(tbl11, 15)
					if #tbl11 == 1 then
						table.insert(tbl11, 15)
					end
					tbl10 = {}
					fn()
					snowmanStackRemote:FireServer(tbl11, cframe)
				end
				task.wait(1)
				break
			end
			__brk9 = true break
		 until true if __brk9 then break end end end
		local now = tick()
		do local __brk10 = false while true do repeat
			task.wait(0.5)
			if not (flag or tick() - now > 8) then
				break
			end
			__brk10 = true break
		 until true if __brk10 then break end end end
		Snowman:Disconnect()
		if flag then
			task.wait(2)
			arg:FireServer("Finished")
			HiddenEvent.checked = 0
			HiddenNotify("Snowman is alive again", nil, "found")
			return "Snowman built"
		end
		tbl10 = {}
		fn()
		return "Snowman failed, retrying", true
	end
	FaceHiddenTarget = function(arg)
		local humanoidRootPart = localPlayer.Character.HumanoidRootPart
		humanoidRootPart.CFrame = CFrame.lookAt(humanoidRootPart.Position, Vector3.new(arg.X, humanoidRootPart.Position.Y, arg.Z))
		workspace.CurrentCamera.CFrame = CFrame.lookAt(humanoidRootPart.Position + Vector3.new(0, 2, 0), arg)
	end
	GetHiddenFruitM1 = function()
		local v6 = NameWeapon("Blox Fruit")
		local character = localPlayer.Character
		if v6 then
			v6 = character and character:FindFirstChild(v6) or localPlayer.Backpack:FindFirstChild(v6)
		end
		return v6
	end
	NotifyHiddenFruitM1 = function(arg)
		if os.clock() - (HiddenEvent.fruitNotified or -300) < 300 then
			return
		end
		HiddenEvent.fruitNotified = os.clock()
		local value = localPlayer.Data.DevilFruit.Value
		VxezeNotify("Hidden Event", (value == "" and "You have no Blox Fruit" or value .. " has no M1 attack") .. ", please eat a Blox Fruit that has M1 (left click) for " .. arg, "warning", { Duration = 10 })
	end
	FindHiddenFruitTool = function()
		for _, v6 in ipairs({ localPlayer.Backpack, localPlayer.Character }) do
			for _, child in ipairs(v6:GetChildren()) do
				if child:IsA("Tool") and child:FindFirstChild("EatRemote") then
					return child
				end
			end
		end
	end
	EnsureHiddenFruit = function(arg)
		if GetHiddenFruitM1() then
			return true
		end
		if localPlayer.Data.DevilFruit.Value ~= "" then
			return false, "your eaten fruit has no M1 attack"
		end
		local v6 = FindHiddenFruitTool()
		if not v6 then
			local v7 = TakeFruitInventory()
			if not v7 then
				return false, "no Blox Fruit in backpack or inventory, skipping this quest"
			end
			VxezeNotify("Hidden Event", "Loading " .. v7 .. " from inventory to eat for " .. tostring(arg), "info", { Key = "hiddenloadfruit" })
			game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("LoadFruit", v7)
			local now = tick()
			do local __brk11 = false while true do repeat
				task.wait(0.3)
				v6 = FindHiddenFruitTool()
				if not (v6 or tick() - now > 4) then
					break
				end
				__brk11 = true break
			 until true if __brk11 then break end end end
			if not v6 then
				return false, "could not load a Blox Fruit from inventory, skipping this quest"
			end
		end
		pcall(function()
			localPlayer.Character.Humanoid:EquipTool(v6)
		end)
		task.wait(0.4)
		local eatRemote = v6:FindFirstChild("EatRemote")
		if eatRemote then
			pcall(function()
				eatRemote:InvokeServer("Eat")
			end)
		end
		local now = tick()
		do local __brk12 = false while true do repeat
			task.wait(0.3)
			if not (localPlayer.Data.DevilFruit.Value ~= "" or tick() - now > 4) then
				break
			end
			__brk12 = true break
		 until true if __brk12 then break end end end
		if localPlayer.Data.DevilFruit.Value == "" then
			return false, "could not eat the Blox Fruit, skipping this quest"
		end
		VxezeNotify("Hidden Event", "Ate " .. tostring(localPlayer.Data.DevilFruit.Value) .. " for " .. tostring(arg), "success", { Key = "hiddenatefruit" })
		task.wait(1.5)
		if not GetHiddenFruitM1() then
			return false, "the eaten fruit has no M1 attack"
		end
		return true
	end
	UseHiddenSkillAt = function(arg)
		if not EquipHiddenWeapon("Blox Fruit") then
			return false
		end
		local skills = localPlayer.PlayerGui.Main:FindFirstChild("Skills")
		skills = skills and skills:FindFirstChild(localPlayer.Data.DevilFruit.Value)
		local v6 = nil
		for _, v7 in ipairs({ "Z", "X", "C", "V", "F" }) do
			local v8 = skills and skills:FindFirstChild(v7)
			local title = v8 and v8:FindFirstChild("Title")
			local cooldown = v8 and v8:FindFirstChild("Cooldown")
			if v8 and (not title or not title:IsA("TextLabel") or title.TextColor3.R > 0.9) and (not cooldown or cooldown.Size.X.Scale <= 0) then
				v6 = v7
				break
			end
		end
		if not skills then
			HiddenEvent.skillIndex = (HiddenEvent.skillIndex or 0) % 4 + 1
			v6 = ({ "Z", "X", "C", "V" })[HiddenEvent.skillIndex]
		end
		if not v6 then
			task.wait(0.5)
			return true
		end
		FaceHiddenTarget(arg.Position)
		pcall(function()
			VirtualInputManager:SendKeyEvent(true, v6, false, game)
		end)
		task.wait(0.1)
		pcall(function()
			VirtualInputManager:SendKeyEvent(false, v6, false, game)
		end)
		task.wait(1.5)
		return true
	end
	ShootHiddenGunAt = function(arg)
		local Gun = EquipHiddenWeapon("Gun")
		local flag = not Gun
		local flag2
		if flag then
			flag2 = os.clock() - (HiddenEvent.boughtGun or 0) > 30
		else
			flag2 = flag
		end
		if flag2 then
			HiddenEvent.boughtGun = os.clock()
			CommF:InvokeServer("BuyItem", "Slingshot")
			return false
		end
		if flag then
			return false
		end
		FaceHiddenTarget(arg.Position)
		task.wait(0.1)
		local v6 = workspace.CurrentCamera:WorldToViewportPoint(arg.Position)
		local v7 = getupvalues(require(ReplicatedStorage.Controllers.CombatController).Attack)[9]
		if type(v7) == "function" and debug.info(v7, "n") == "shootGun" and Gun.Parent == localPlayer.Character then
			local guiInset = game:GetService("GuiService"):GetGuiInset()
			pcall(v7, Gun, {
				UserInputType = Enum.UserInputType.Touch,
				Position = Vector3.new(v6.X - guiInset.X, v6.Y - guiInset.Y, 0),
			})
		else
			pcall(function()
				VirtualInputManager:SendMouseButtonEvent(v6.X, v6.Y, 0, true, game, 0)
			end)
			task.wait(0.05)
			pcall(function()
				VirtualInputManager:SendMouseButtonEvent(v6.X, v6.Y, 0, false, game, 0)
			end)
		end
		task.wait(1.2)
		return true
	end
	GetHiddenRaidHint = function()
		local flag = not HiddenEvent.hint
		if not flag then
			local time_ = HiddenEvent.hint.time
			flag = tick() - time_ > 20
		end
		if flag then
			local ok, result = pcall(function()
				return ReplicatedStorage.Modules.Net["RF/RequestNextRaidHint"]:InvokeServer()
			end)
			HiddenEvent.hint = { time = tick(), data = ok and type(result) == "table" and result or {} }
			if HiddenEvent.hint.data.Island and tonumber(HiddenEvent.hint.data.Seconds) then
				HiddenEvent.expectedBoss = {
					key = os.date("!%Y%m%d%H", os.time() + tonumber(HiddenEvent.hint.data.Seconds) + 5),
					hint = HiddenEvent.hint.data,
				}
			end
		end
		local expectedBoss = HiddenEvent.expectedBoss
		if not HiddenEvent.hint.data.Island and expectedBoss and expectedBoss.key == os.date("!%Y%m%d%H") and os.date("!*t").min < 8 then
			return { Island = expectedBoss.hint.Island, Boss = expectedBoss.hint.Boss, State = "Triggered", Seconds = 0 }
		end
		return HiddenEvent.hint.data
	end
	FindHiddenBoss = function(arg, arg2)
		for _, child in ipairs(workspace.Enemies:GetChildren()) do
			local position = child:GetPivot().Position
			if IsHiddenTarget(child) and ((position - arg2).Magnitude < 1500 or localPlayer:DistanceFromCharacter(position) < 1500) then
				for _, v6 in ipairs(arg) do
					if string.find(child.Name, v6, 1, true) then
						return child
					end
				end
			end
		end
	end
	GetChargedClouds = function()
		return GetHiddenState("Electric Fighting Teacher", function(arg, arg2, arg3, arg4)
			if arg2 == "Charge" and typeof(arg3) == "Instance" then
				arg[arg3] = arg[arg3] or {}
				if typeof(arg4) == "Instance" and not table.find(arg[arg3], arg4) then
					table.insert(arg[arg3], arg4)
				end
			elseif arg2 == "Split" and typeof(arg3) == "Instance" and type(arg4) == "table" then
				arg[arg3] = arg[arg3] or {}
				for _, v6 in ipairs(arg4) do
					table.insert(arg[arg3], v6)
				end
			elseif arg2 == "Break" and typeof(arg3) == "Instance" then
				arg[arg3] = nil
			end
		end)
	end
	HitChargedCloud = function()
		for k, v6 in pairs(GetChargedClouds()) do
			local M1HitRegistry = nil
			for _, v7 in ipairs(v6) do
				if v7.Parent and v7:HasTag("M1HitRegistry") then
					M1HitRegistry = v7
					break
				else
					M1HitRegistry = nil
				end
			end
			M1HitRegistry = M1HitRegistry or k.Parent and k:HasTag("M1HitRegistry") and k
			if M1HitRegistry then
				HitHiddenPart(M1HitRegistry)
				return true
			end
			GetChargedClouds()[k] = nil
		end
	end
	PlayHiddenBellTune = function(arg, arg2)
		for i_, note in ipairs(arg.notes) do
			local str2 = tostring(note)
			local n = arg.start + (i_ - 1) * arg.beat
			local v6 = workspace
			local n3 = n + arg.good
			if v6:GetServerTimeNow() <= n3 then
				if str2 == "Fruit" and not GetHiddenFruitM1() then
					pcall(EnsureHiddenFruit, "Echoes Through the Clouds")
				end
				local v7 = EquipHiddenWeapon(str2 == "Fruit" and "Blox Fruit" or str2)
				do local __brk13 = false while true do repeat
					task.wait()
					if v7 and v7.Parent ~= localPlayer.Character then
						pcall(localPlayer.Character.Humanoid.EquipTool, localPlayer.Character.Humanoid, v7)
					end
					if not (workspace:GetServerTimeNow() >= n - 0.08 or not SQSettings["Auto Secret Quest"]) then
						break
					end
					__brk13 = true break
				 until true if __brk13 then break end end end
				FaceHiddenTarget(arg2.Position)
				if str2 == "Gun" and v7 then
					local v8 = workspace.CurrentCamera:WorldToViewportPoint(arg2.Position)
					local v9 = getupvalues(require(ReplicatedStorage.Controllers.CombatController).Attack)[9]
					if type(v9) == "function" and v7.Parent == localPlayer.Character then
						local guiInset = game:GetService("GuiService"):GetGuiInset()
						pcall(v9, v7, {
							UserInputType = Enum.UserInputType.Touch,
							Position = Vector3.new(v8.X - guiInset.X, v8.Y - guiInset.Y, 0),
						})
					else
						pcall(function()
							VirtualInputManager:SendMouseButtonEvent(v8.X, v8.Y, 0, true, game, 0)
						end)
						pcall(function()
							VirtualInputManager:SendMouseButtonEvent(v8.X, v8.Y, 0, false, game, 0)
						end)
					end
				elseif str2 == "Fruit" and v7 then
					pcall(function()
						VirtualInputManager:SendKeyEvent(true, "Z", false, game)
					end)
					pcall(function()
						VirtualInputManager:SendKeyEvent(false, "Z", false, game)
					end)
				elseif str2 == "Fruit" then
					NotifyHiddenFruitM1("Echoes Through the Clouds")
				end
				if str2 ~= "Gun" then
					HiddenModules.RegisterAttack:FireServer(0.3)
					HiddenModules.RegisterHit:FireServer(arg2)
				end
			end
		end
		HiddenEvent.bellQuiet = tick() + 6
		task.wait(1)
	end
	FindHiddenRaidShip = function(arg)
		local v6 = nil
		local v7
		local function fn(arg2)
			for _, child in ipairs(arg2:GetChildren()) do
				if child:IsA("Model") and child ~= workspace.Map then
					local v8 = string.lower(child.Name)
					if string.find(v8, "ship", 1, true) or string.find(v8, "brigade", 1, true) or string.find(v8, "galleon", 1, true) or string.find(v8, "boat", 1, true) then
						local ok, result = pcall(function()
							return child:GetPivot().Position
						end)
						if ok then
							local magnitude = (result - arg).Magnitude
							if magnitude < 2500 and (not v7 or magnitude < v7) then
								v6 = child
								v7 = magnitude
							end
						end
					end
				end
			end
		end
		fn(workspace)
		fn(workspace.Map)
		fn(workspace.Enemies)
		return v6
	end
	ListHiddenRaidShips = function(arg)
		local tbl9 = {}
		local function fn(arg2)
			for _, child in ipairs(arg2:GetChildren()) do
				if child:IsA("Model") and child ~= workspace.Map then
					local v6 = string.lower(child.Name)
					if string.find(v6, "brigade", 1, true) or string.find(v6, "ship", 1, true) or string.find(v6, "galleon", 1, true) then
						local ok, result = pcall(function()
							return child:GetPivot().Position
						end)
						if ok and (result - arg).Magnitude < 3000 then
							table.insert(tbl9, { model = child, pos = result, dist = (result - arg).Magnitude })
						end
					end
				end
			end
		end
		fn(workspace.Enemies)
		fn(workspace)
		fn(workspace.Map)
		table.sort(tbl9, function(arg2, arg3)
			return arg2.dist < arg3.dist
		end)
		return tbl9
	end
	ListenHiddenRaidChat = function()
		if HiddenEvent.raidChat then
			return
		end
		local tbl9 = {}
		for _, descendant in ipairs(ReplicatedStorage:GetDescendants()) do
			if (descendant:IsA("RemoteEvent") or descendant:IsA("UnreliableRemoteEvent")) and string.find(descendant.Name, "Chat", 1, true) then
				table.insert(tbl9, descendant)
			end
		end
		if #tbl9 == 0 then
			return
		end
		HiddenEvent.raidChat = true
		local function fn(...)
			local str2 = ""
			local function fn2(arg)
				if type(arg) == "string" then
					str2 = str2 .. (" " .. arg)
				elseif type(arg) == "table" then
					for _, v6 in pairs(arg) do
						if type(v6) == "string" then
							str2 = str2 .. (" " .. v6)
						end
					end
				end
			end
			for _, v6 in ipairs({ ... }) do
				fn2(v6)
			end
			str2 = string.lower(str2)
			if string.find(str2, "pirate sails", 1, true) or string.find(str2, "fleet will be", 1, true) or string.find(str2, "lookouts have spotted", 1, true) then
				HiddenEvent.raidWarn = tick()
				HiddenNotify("Pirate fleet spotted, manning the fortress cannons", "raidwarn" .. math.floor(tick() / 60), "found")
			end
		end
		for _, v6 in ipairs(tbl9) do
			v6.OnClientEvent:Connect(fn)
		end
	end
	GetCannonAimState = function(arg)
		if HiddenEvent.cannonState and HiddenEvent.cannonState.seat == arg then
			return HiddenEvent.cannonState
		end
		if tick() - (HiddenEvent.cannonScanAt or 0) < 3 then
			return nil
		end
		HiddenEvent.cannonScanAt = tick()
		for _, v6 in pairs(getgc(true)) do
			if type(v6) == "table" and rawget(v6, "targetYaw") ~= nil and rawget(v6, "seat") == arg then
				HiddenEvent.cannonState = v6
				return v6
			end
		end
	end
	SetCannonAim = function(arg, arg2)
		local center = arg.center
		local position = arg.seat.Position
		local vector = Vector3.new(arg2.X - center.X, 0, arg2.Z - center.Z)
		if vector.Magnitude < 40 then
			return
		end
		local vector2 = Vector3.new(arg2.X - position.X, 0, arg2.Z - position.Z)
		local restForward = vector2.Magnitude <= 0.01 and arg.restForward or vector2.Unit
		local n = math.clamp(arg2.Y - position.Y, -300, 60)
		local n3 = position + restForward * math.clamp(vector2.Magnitude, 8, 700) + Vector3.new(0, n, 0)
		local restForward2 = arg.restForward
		local targetYaw = (math.atan2(vector.Unit.X, vector.Unit.Z) - math.atan2(restForward2.X, restForward2.Z) + 3.1415926535897931) % 6.2831853071795862 - 3.1415926535897931
		local n4 = math.max(Vector3.new(n3.X - position.X, 0, n3.Z - position.Z).Magnitude, 8) / 180
		local targetPitch = math.clamp(math.atan2((n3.Y - position.Y + 2.25 + 0.5 * workspace.Gravity * n4 * n4) / n4, 180), 0, 1.1344640137963142)
		arg.targetYaw = targetYaw
		arg.targetPitch = targetPitch
		arg.yaw = targetYaw
		arg.pitch = targetPitch
		arg.yawVel = 0
		local model = arg.model
		local parent
		if model then
			parent = model
		else
			parent = arg.seat and arg.seat.Parent
		end
		local remotes = ReplicatedStorage:FindFirstChild("Remotes")
		remotes = remotes and remotes:FindFirstChild("MarineBusterAim")
		local flag = parent and remotes
		if flag then
			flag = tick() - (HiddenEvent.cannonRelay or 0) > 0.05
		end
		if flag then
			HiddenEvent.cannonRelay = tick()
			pcall(function()
				remotes:FireServer(parent, targetYaw, targetPitch)
			end)
		end
	end
	AimHiddenCannon = function(cannonTarget)
		local bonusMomentLocations = workspace.Map.MarineBase:FindFirstChild("BonusMoment_Locations")
		local humanoid = localPlayer.Character:FindFirstChildOfClass("Humanoid")
		local seatPart = humanoid and humanoid.SeatPart
		if not seatPart or seatPart.Parent.Name ~= "MarineBusterCannon" then
			local v6 = ipairs
			bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:GetChildren() or {}
			local v7 = nil
			seatPart = nil
			for _, bonusMomentLocation in v6(bonusMomentLocations) do
				local seat = bonusMomentLocation.Name == "MarineBusterCannon" and bonusMomentLocation:FindFirstChild("Seat")
				local flag
				if seat then
					flag = not seat.Occupant or seat.Occupant.Parent == localPlayer.Character
				else
					flag = seat
				end
				if flag then
					local magnitude = (seat.Position - cannonTarget).Magnitude
					if not v7 or magnitude < v7 then
						v7 = magnitude
						seatPart = seat
					end
				end
			end
			if not seatPart then
				return false
			end
			if localPlayer:DistanceFromCharacter(seatPart.Position) > 10 then
				HiddenMove(seatPart.CFrame * CFrame.new(0, 4, 0))
				return true
			end
			HiddenRelease()
			TweenManager.CancelTweenOnly()
			localPlayer.Character.HumanoidRootPart.CFrame = seatPart.CFrame * CFrame.new(0, 2, 0)
			task.wait(0.2)
			seatPart:Sit(humanoid)
			task.wait(0.6)
			HiddenEvent.cannonState = nil
		end
		local v6 = GetCannonAimState(seatPart)
		if not v6 then
			return false
		end
		HiddenEvent.cannonTarget = cannonTarget
		if not HiddenEvent.cannonLoop then
			HiddenEvent.cannonLoop = game:GetService("RunService").RenderStepped:Connect(function(...) end)
		end
		pcall(SetCannonAim, v6, cannonTarget)
		task.wait(0.2)
		return true
	end
	FireHiddenCannon = function(arg)
		local bonusMomentLocations = workspace.Map.MarineBase:FindFirstChild("BonusMoment_Locations")
		local v6 = ipairs
		bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:GetChildren() or {}
		local v7 = nil
		local v8 = nil
		for _, bonusMomentLocation in v6(bonusMomentLocations) do
			local seat = bonusMomentLocation.Name == "MarineBusterCannon" and bonusMomentLocation:FindFirstChild("Seat")
			if seat and (not seat.Occupant or seat.Occupant.Parent == localPlayer.Character) then
				local magnitude = (seat.Position - arg).Magnitude
				if not v7 or magnitude < v7 then
					v7 = magnitude
					v8 = seat
				end
			end
		end
		if not v8 then
			return false
		end
		local humanoid = localPlayer.Character:FindFirstChildOfClass("Humanoid")
		if humanoid.SeatPart ~= v8 then
			if localPlayer:DistanceFromCharacter(v8.Position) > 8 then
				HiddenMove(v8.CFrame * CFrame.new(0, 3, 0))
				return true
			end
			HiddenRelease()
			TweenManager.CancelTweenOnly()
			localPlayer.Character.HumanoidRootPart.CFrame = v8.CFrame * CFrame.new(0, 2, 0)
			task.wait(0.2)
			v8:Sit(humanoid)
			task.wait(0.5)
		end
		local currentCamera = workspace.CurrentCamera
		currentCamera.CFrame = CFrame.lookAt(v8.Position + Vector3.new(0, 12, 0) + (v8.Position - arg).Unit * 10, arg)
		task.wait(0.1)
		local v9, v10 = currentCamera:WorldToViewportPoint(arg)
		if v10 then
			pcall(function()
				VirtualInputManager:SendMouseButtonEvent(v9.X, v9.Y, 0, true, game, 0)
			end)
			task.wait(0.05)
			pcall(function()
				VirtualInputManager:SendMouseButtonEvent(v9.X, v9.Y, 0, false, game, 0)
			end)
		end
		task.wait(0.6)
		return true
	end
	ShootHiddenCannon = function(arg)
		local humanoid = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
		humanoid = humanoid and humanoid.SeatPart
		if not humanoid or humanoid.Parent.Name ~= "MarineBusterCannon" then
			return false
		end
		if tick() - (HiddenEvent.cannonShot or 0) < 1.2 then
			return true
		end
		local currentCamera = workspace.CurrentCamera
		local v6, v7 = currentCamera:WorldToViewportPoint(arg)
		if not v7 then
			currentCamera.CFrame = CFrame.lookAt(humanoid.Position + Vector3.new(0, 10, 0) + (humanoid.Position - arg).Unit * 8, arg)
			task.wait(0.12)
			v6, v7 = currentCamera:WorldToViewportPoint(arg)
		end
		if not v7 then
			return false
		end
		HiddenEvent.cannonShot = tick()
		pcall(function()
			VirtualInputManager:SendMouseButtonEvent(v6.X, v6.Y, 0, true, game, 0)
		end)
		task.wait(0.06)
		pcall(function()
			VirtualInputManager:SendMouseButtonEvent(v6.X, v6.Y, 0, false, game, 0)
		end)
		return true
	end
	LeaveHiddenCannon = function()
		local humanoid = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
		if humanoid and humanoid.SeatPart and humanoid.SeatPart.Parent.Name == "MarineBusterCannon" then
			humanoid.Sit = false
			humanoid.Jump = true
		end
	end
	AttackHiddenSpot = function(arg)
		if localPlayer:DistanceFromCharacter(arg.Position) > 10 then
			HiddenMove(arg.CFrame * CFrame.new(0, 4, 4))
			return
		end
		HiddenHold(arg.CFrame * CFrame.new(0, 4, 4))
		EquipHiddenWeapon("Melee")
		if os.clock() - (HiddenEvent.lastHit or 0) >= 0.4 then
			HiddenEvent.lastHit = os.clock()
			HiddenModules.RegisterAttack:FireServer(0.3)
			HiddenModules.RegisterHit:FireServer(arg)
		end
	end
	RunMagmaOreCave = function()
		local magmaCave = workspace.Map:FindFirstChild("MagmaCave")
		local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
		if not magmaCave or not humanoidRootPart then
			return
		end
		local bonusMomentLocations = magmaCave:FindFirstChild("BonusMoment_Locations")
		bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChildWhichIsA("BasePart")
		if not bonusMomentLocations or (humanoidRootPart.Position - bonusMomentLocations.Position).Magnitude > 1500 then
			return
		end
		for _, child in ipairs(workspace.Enemies:GetChildren()) do
			if child.Name == "Magma Drill" and IsHiddenTarget(child) then
				KillHiddenEnemy(child)
				HiddenEvent.checked = 0
				return "Destroy the Magma Drill"
			end
		end
	end
	FindAwakenedBoss = function(arg, arg2)
		for _, child in ipairs(workspace.Enemies:GetChildren()) do
			if child:GetAttribute("BossIndicatorAwakened") and IsHiddenTarget(child) then
				local flag = true
				if arg2 then
					flag = false
					for _, v6 in ipairs(arg2) do
						if string.find(child.Name, v6, 1, true) then
							flag = true
						end
					end
				end
				if flag and (not arg or (child:GetPivot().Position - arg).Magnitude < 3000) then
					return child
				end
			end
		end
	end
	HitHiddenTriggers = function(arg, arg2)
		local v6 = nil
		local v7 = nil
		for _, v8 in ipairs(arg) do
			local descendants = v8 and v8:GetDescendants() or {}
			table.insert(descendants, v8)
			for _, descendant in ipairs(descendants) do
				if descendant:IsA("BasePart") and descendant:HasTag("M1HitRegistry") and (arg2 or descendant.Transparency < 1) then
					local v9 = localPlayer:DistanceFromCharacter(descendant.Position)
					if not v6 or v9 < v6 then
						v6 = v9
						v7 = descendant
					end
				end
			end
		end
		if v7 then
			HitHiddenPart(v7)
			return true
		end
	end
	GetHiddenBossHour = function()
		local v6 = os.date("!%Y%m%d%H")
		if not HiddenEvent.bossHour or HiddenEvent.bossHour.key ~= v6 then
			HiddenEvent.bossHour = { key = v6, checked = {}, active = nil }
			local expectedBoss = HiddenEvent.expectedBoss
			if expectedBoss and expectedBoss.key == v6 then
				for _, v7 in ipairs(HiddenQuests) do
					if v7.BossNames and not IsHiddenBossHinted(expectedBoss.hint, v7.HintIsland, v7.BossNames) then
						HiddenEvent.bossHour.checked[v7.Name] = true
					end
				end
			end
		end
		return HiddenEvent.bossHour
	end
	IsHiddenBossHinted = function(arg, arg2, arg3)
		if not arg.Island then
			return false
		end
		if table.find(arg3, arg.Boss) then
			return true
		end
		for _, v6 in ipairs(HiddenQuests) do
			if v6.BossNames and table.find(v6.BossNames, arg.Boss) then
				return false
			end
		end
		return arg.Island == arg2
	end
	IsHiddenHourUseful = function(arg)
		local v6 = GetHiddenRaidHint()
		if not v6 or not v6.Island or not v6.Boss then
			return true
		end
		for _, v7 in ipairs(HiddenQuests) do repeat
			if arg["Sea1/" .. v7.Island .. "/" .. v7.Name] ~= true then
				if v7.BossNames then
					if IsHiddenBossHinted(v6, v7.HintIsland or v7.Island, v7.BossNames) then
						return true
					end
					break
				end
				if v6.Island == (v7.HintIsland or v7.Island) then
					return true
				end
			end
		 until true end
		return false
	end
	HopHiddenServer = function()
		HiddenNotify("Dead boss hour, switching server", "hop", "travel")
		return AxiomHop()
	end
	RunChefsKiss = function(arg)
		local chefMissing = HiddenEvent.chefMissing
		local flag
		if chefMissing then
			local time_ = HiddenEvent.chefMissing.time
			flag = tick() - time_ < 300
		else
			flag = chefMissing
		end
		if flag then
			local v6 = GatherChefIngredients(arg)
			if v6 then
				return v6
			end
			HiddenEvent.chefMissing = nil
			HiddenEvent.cooked = 0
		end
		local cauldronMoment = workspace.Map.Pirate:FindFirstChild("Cauldron_Moment")
		if cauldronMoment then
			cauldronMoment = cauldronMoment:FindFirstChild("Cauldron") or cauldronMoment:FindFirstChildWhichIsA("BasePart", true)
		end
		local flag2 = not cauldronMoment
		if not flag2 then
			flag2 = tick() - (HiddenEvent.cooked or 0) <= 15
		end
		if flag2 then
			return
		end
		if not HiddenSettle(cauldronMoment:GetPivot().Position + Vector3.new(0, 3, 6), 10) then
			return "Go to the tavern cauldron"
		end
		HiddenEvent.cooked = tick()
		local response = arg:InvokeServer("OpenCauldron")
		if type(response) ~= "table" then
			return "Waiting for the cauldron to open"
		end
		local tbl9 = {}
		local v6 = ipairs
		local slots = response.Slots or {}
		for _, slot in v6(slots) do
			if not response.Placed[slot] then
				local v7 = pairs
				local owned = response.Owned and response.Owned[slot] or {}
				local flag3 = nil
				for k, v8 in v7(owned) do
					if not (v8 > 0) then
						flag3 = nil
					else
						local response2 = arg:InvokeServer("Insert", k)
						if type(response2) == "table" then
							flag3 = true
							response = response2
							break
						else
							flag3 = nil
						end
					end
				end
				if not flag3 then
					table.insert(tbl9, tostring(response.Examples and response.Examples[slot] and response.Examples[slot][1] or slot))
				end
			end
		end
		if #tbl9 > 0 then
			arg:FireServer("CloseCauldron")
			HiddenNotify("Chef's Kiss needs: " .. table.concat(tbl9, ", "), "chefmissing", "warning")
			HiddenEvent.chefMissing = { time = tick(), text = "Chef's Kiss needs " .. table.concat(tbl9, ", "), needs = response.Slots }
			return HiddenEvent.chefMissing.text, true
		end
		local response2 = arg:InvokeServer("Cook")
		arg:FireServer("CloseCauldron")
		HiddenEvent.awakened = HiddenEvent.awakened or {}
		if response2 == "Cooked" then
			HiddenEvent.awakened["Chef's Kiss"] = tick()
			HiddenNotify("Chef's Kiss: recipe cooked, the Chef is awakening", "chefcooked", "success")
		end
		return "Cook the Chef's recipe"
	end
	CreateBossQuest = function(arg, active, arg2, arg3, arg4, arg5)
		return {
			Island = arg,
			Name = active,
			HintIsland = arg2,
			BossNames = arg3,
			RetryDelay = 300,
			Precheck = function(arg6)
				local v6 = GetHiddenBossHour()
				local flag = IsHiddenBossHinted(arg6, arg2, arg3) or v6.active == active
				local flag2
				if flag then
					flag2 = flag
				else
					flag2 = tick() - ((HiddenEvent.announced or {})[active] or 0) < 400
				end
				if flag2 then
					return true
				end
				if v6.active then
					return false, "awakened boss is on " .. tostring(v6.active) .. " this hour"
				end
				return false, "waiting for the XX:50 boss hint"
			end,
			Run = function(arg6)
				local v6 = GetHiddenIsland(arg)
				local position = v6 and v6.World.Position or localPlayer.Character:GetPivot().Position
				FindHiddenBoss(arg3, position)
				HiddenEvent.awakened = HiddenEvent.awakened or {}
				local v7 = FindAwakenedBoss(position, arg3)
				if v7 then
					GetHiddenBossHour().active = active
					HiddenEvent.bossFight = { quest = active, time = tick() }
					KillHiddenEnemy(v7)
					HiddenEvent.checked = 0
					return "Defeat the awakened " .. v7.Name
				end
				local v8 = GetHiddenBossHour()
				local v9 = GetHiddenRaidHint()
				local v10 = IsHiddenBossHinted(v9, arg2, arg3)
				if arg6.Active and not v10 and os.date("!*t").min >= 12 then
					v8.checked[active] = true
					v8.active = nil
					return arg3[1] .. " window passed this hour, wait for XX:50 hint", true
				end
				if arg6.Active then
					v8.active = active
					if arg4 then
						local v11, v12 = arg4(arg6)
						if v11 then
							return v11, v12
						end
					end
					return "Waiting for " .. arg3[1] .. " to awaken"
				end
				if v8.active == active then
					v8.active = nil
				end
				if v10 then
					local num = tonumber(v9.Seconds)
					local flag = arg5
					if arg5 then
						flag = v9.State == "Triggered"
						if not flag then
							flag = (num or math.huge) <= 0
						end
					end
					if flag then
						local v11, v12 = arg5(arg6)
						if v11 then
							return v11, v12
						end
					end
					return arg3[1] .. " stirs on " .. arg .. (num and " in ~" .. FormatMagnetTime(num) or " soon"), (num or 0) > 180
				end
				v8.checked[active] = true
				return "No awakened " .. arg3[1] .. " this hour", true
			end,
		}
	end
	do
		local tbl9 = {}
		local Jungle = CreateBossQuest("Jungle", "Banana Tree", "Jungle", { "Gorilla King" }, function()
			local v6 = GetHiddenState("Banana Tree", function(arg, arg2, arg3)
				if arg2 == "Availability" then
					arg.tree = typeof(arg3) == "Instance" and arg3 or nil
				elseif arg2 == "Reset" or arg2 == "Finale" then
					arg.tree = nil
				end
			end)
			if HitHiddenTriggers({ v6.tree and v6.tree.Parent and v6.tree or workspace.Map.Jungle:FindFirstChild("BananaTrees") }) then
				return "Shake the banana tree"
			end
		end)
		local v6 = CreateBossQuest("Frozen Village", "Frozen Defense", "Frozen Village", { "Yeti" }, function()
			local bonusMomentLocations = workspace.Map.Ice:FindFirstChild("BonusMoment_Locations")
			local v6 = ipairs
			local descendants = bonusMomentLocations and bonusMomentLocations:GetDescendants() or {}
			local v7 = nil
			local v8 = nil
			for _, descendant in v6(descendants) do
				local attribute = descendant:GetAttribute("FrozenDefenseRockPresent")
				local isBasePart = descendant:IsA("BasePart") and descendant or descendant:IsA("Model") and (descendant.PrimaryPart or descendant:FindFirstChildWhichIsA("BasePart", true))
				if attribute ~= nil and attribute ~= false and isBasePart then
					local v9 = localPlayer:DistanceFromCharacter(isBasePart.Position)
					if not v7 or v9 < v7 then
						v7 = v9
						v8 = isBasePart
					end
				end
			end
			if v8 then
				AttackHiddenSpot(v8)
				return "Break the cursed ice rocks"
			end
			if HitHiddenTriggers({ bonusMomentLocations }) then
				return "Break the cursed ice rocks"
			end
			local bossFight = HiddenEvent.bossFight
			local flag = bossFight and bossFight.quest == "Frozen Defense"
			if flag then
				local time_ = bossFight.time
				flag = tick() - time_ < 240
			end
			if flag then
				local position = GetHiddenIsland("Frozen Village")
				position = position and position.World.Position
				for _, child in ipairs(workspace.NPCs:GetChildren()) do
					if string.find(string.lower(child.Name), "villager", 1, true) and position and (child:GetPivot().Position - position).Magnitude < 900 then
						if not HiddenSettle(child:GetPivot().Position + Vector3.new(0, 2, 4), 8) then
							return "Go to " .. child.Name
						end
						TalkHiddenQuestNpc(child.Name, { "Yeti", "thank", "reward", "done" })
						HiddenEvent.bossFight = nil
						return "Report the Yeti to " .. child.Name
					end
				end
			end
		end)
		local v7 = CreateBossQuest("Magma Village", "One Last Eruption", "Magma Village", { "Magma Admiral", "Magma General" }, function(arg)
			local v7 = GetHiddenState("One Last Eruption", function(arg2, arg3, spots)
				if arg3 == "Setup" and type(spots) == "table" then
					arg2.spots = spots
					arg2.destroyed = {}
				elseif arg3 == "Destroyed" and arg2.destroyed then
					arg2.destroyed[spots] = true
				end
			end)
			if not v7.spots then
				if tick() - (v7.asked or 0) > 5 then
					v7.asked = tick()
					arg:FireServer("Init")
				end
				return "Waiting for the lava fissures"
			end
			local bonusMomentLocations = workspace.Map.Magma:FindFirstChild("BonusMoment_Locations")
			local v8 = nil
			local v9 = nil
			for k, spot in pairs(v7.spots) do
				if not v7.destroyed[k] then
					local v10 = localPlayer:DistanceFromCharacter(spot.Position)
					if not v8 or v10 < v8 then
						v8 = v10
						v9 = spot
					end
				end
			end
			if not v9 then
				return
			end
			if v8 > 10 then
				HiddenMove(v9 * CFrame.new(0, 4, 3))
				return "Go to the next lava fissure"
			end
			local v10 = ipairs
			bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:GetChildren() or {}
			local v11 = nil
			local v12 = nil
			for _, bonusMomentLocation in v10(bonusMomentLocations) do
				if bonusMomentLocation.Name == "Volcano Fissure" and bonusMomentLocation:IsA("BasePart") then
					local magnitude = (bonusMomentLocation.Position - v9.Position).Magnitude
					if not v11 or magnitude < v11 then
						v11 = magnitude
						v12 = bonusMomentLocation
					end
				end
			end
			HiddenHold(v9 * CFrame.new(0, 4, 3))
			EquipHiddenWeapon("Melee")
			HiddenModules.RegisterAttack:FireServer(0.3)
			local v13 = nil
			local v14 = nil
			for _, child in ipairs(workspace:GetChildren()) do
				if child.Name == "MagmaFissure" and child:IsA("Model") then
					local ok, result = pcall(child.GetPivot, child)
					ok = ok and (result.Position - v9.Position).Magnitude
					if ok and (not v13 or ok < v13) then
						v13 = ok
						v14 = child
					end
				end
			end
			if v14 and v13 < 25 then
				local flag = false
				for _, descendant in ipairs(v14:GetDescendants()) do
					if descendant:IsA("BasePart") then
						HiddenModules.RegisterHit:FireServer(descendant)
						flag = true
					end
				end
				if not flag then
					HiddenModules.RegisterHit:FireServer(v14)
				end
			elseif v12 then
				HiddenModules.RegisterHit:FireServer(v12)
			end
			pcall(getgenv().ClickM1)
			task.wait(0.35)
			return "Break the lava fissures"
		end)
		local Fountain = CreateBossQuest("Fountain", "Fountain Wire Repair", "Fountain City", { "Cyborg" }, function()
			if HitHiddenTriggers({ workspace._WorldOrigin:FindFirstChild("FountainWireNodes") }, true) then
				return "Repair the sparking wires"
			end
		end)
		local v8 = CreateBossQuest("Marine Fortress", "Fortress Under Fire", "Marine Fortress", { "Vice Admiral" }, function()
			local bonusMomentLocations = workspace.Map.MarineBase:FindFirstChild("BonusMoment_Locations")
			bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild("MainBase")
			if not bonusMomentLocations then
				return
			end
			local y = nil
			local v8 = nil
			for _, descendant in ipairs(bonusMomentLocations:GetDescendants()) do
				if descendant:IsA("BasePart") and descendant.Transparency < 1 and (descendant:HasTag("M1HitRegistry") or descendant.Name:find("Target")) then
					if not y or descendant.Position.Y > y then
						y = descendant.Position.Y
						v8 = descendant
					end
				end
			end
			local boundingBox, v9 = bonusMomentLocations:GetBoundingBox()
			if FireHiddenCannon(v8 and v8.Position or boundingBox.Position + Vector3.new(0, v9.Y / 4, 0)) then
				return "Shell the fortress building with the cannon"
			end
		end)
		local SkyArea2 = CreateBossQuest("SkyArea2", "The Tyrant Awakens", "Upper Skylands", { "Wysper", "Sky Warlord", "Tyrant" }, function()
			local skyArea2 = workspace.Map:FindFirstChild("SkyArea2")
			local v9 = HitHiddenTriggers
			local tbl10 = {}
			local tyrantClouds = skyArea2 and skyArea2:FindFirstChild("TyrantClouds")
			skyArea2 = skyArea2 and skyArea2:FindFirstChild("BonusMoment_Locations")
			tbl10[1] = tyrantClouds
			tbl10[2] = skyArea2
			if v9(tbl10) then
				return "Break the dark clouds"
			end
		end)
		local SkyArea22 = CreateBossQuest("SkyArea2", "Echoes Through the Clouds", "Upper Skylands", { "Thunder God", "Lightning God" }, function()
			local v9 = GetHiddenState("Echoes Through the Clouds", function(arg, arg2, arg3, arg4, arg5, arg6, arg7)
				if arg2 == "Listen" and type(arg3) == "table" and type(arg4) == "number" and type(arg5) == "number" then
					arg.round = { notes = arg3, start = arg4, beat = arg5, good = tonumber(arg7) or 0.7 }
					arg.listen = tick()
				elseif arg2 == "Finale" or arg2 == "Witness" or arg2 == "SetActive" then
					arg.round = nil
				end
			end)
			local goldenBell = workspace.Map:FindFirstChild("SkyArea2") and workspace.Map.SkyArea2:FindFirstChild("Golden Bell")
			if goldenBell then
				goldenBell = goldenBell:FindFirstChild("Bell", true) or goldenBell:FindFirstChildWhichIsA("BasePart", true)
			end
			if not goldenBell then
				return
			end
			if not HiddenSettle(goldenBell.Position + Vector3.new(0, 2, 7), 10) then
				return "Go to the Golden Bell"
			end
			local round = v9.round
			local flag
			if round then
				local n = round.start + #round.notes * round.beat
				flag = workspace:GetServerTimeNow() < n
			else
				flag = round
			end
			if flag then
				v9.round = nil
				PlayHiddenBellTune(round, goldenBell)
				return "Play the bell tune (" .. #round.notes .. " notes)"
			end
			local flag2 = tick() < (HiddenEvent.bellQuiet or 0)
			if not flag2 then
				flag2 = tick() - (v9.listen or 0) < 12
			end
			if flag2 then
				return "Listen to the bell"
			end
			EquipHiddenWeapon("Melee")
			HiddenModules.RegisterAttack:FireServer(0.3)
			HiddenModules.RegisterHit:FireServer(goldenBell)
			task.wait(1)
			return "Ring the Golden Bell"
		end)
		local v9 = CreateBossQuest("Underwater City", "Pearl of the Deep", "Underwater City", { "Fishman Lord" }, function(arg)
			if not HiddenEvent.clamListener then
				HiddenEvent.clamListener = ListenHiddenMoment("Pearl of the Deep", function(arg2, arg3)
					if arg2 == "ClamRespawned" and HiddenEvent.openedClams then
						HiddenEvent.openedClams[arg3] = nil
					elseif arg2 == "SetActive" or arg2 == "Loaded" then
						HiddenEvent.openedClams = {}
					end
				end)
			end
			HiddenEvent.openedClams = HiddenEvent.openedClams or {}
			if os.date("!*t").min >= 45 then
				return "Saving the clams for the XX:00 Fishman Lord window", true
			end
			local position = localPlayer.Character:GetPivot().Position
			for _, child in ipairs(workspace.Enemies:GetChildren()) do
				if IsHiddenTarget(child) and string.find(child.Name, "Mimic") and (child:GetPivot().Position - position).Magnitude < 300 then
					KillHiddenEnemy(child)
					return "Defeat the mimic clam"
				end
			end
			local v9 = nil
			local v10 = nil
			for _, v11 in ipairs(game:GetService("CollectionService"):GetTagged("PearlClam")) do
				local isBasePart = v11:IsA("BasePart") and v11 or v11:FindFirstChildWhichIsA("BasePart", true)
				if isBasePart and v11:IsDescendantOf(workspace) and not HiddenEvent.openedClams[v11] then
					local v12 = localPlayer:DistanceFromCharacter(isBasePart.Position)
					if not v9 or v12 < v9 then
						v9 = v12
						v10 = v11
					end
				end
			end
			if not v10 then
				local v11 = FindHiddenBoss({ "Fishman Lord" }, position)
				if v11 then
					KillHiddenEnemy(v11)
					return "Defeat Fishman Lord while the clams refill"
				end
				return "Waiting for the clams to reappear", true
			end
			if HiddenSettle((v10:IsA("BasePart") and v10 or v10:FindFirstChildWhichIsA("BasePart", true)).CFrame * Vector3.new(0, 0, -3.5) + Vector3.new(0, 2, 0), 9) then
				local response = arg:InvokeServer("OpenClam", v10)
				HiddenEvent.openedClams[v10] = tick()
				HiddenEvent.arrived = nil
				if response == "Black" then
					task.wait(1.5)
					for i_ = 1, 5 do
						if arg:InvokeServer("ClaimPearl") == true then
							HiddenEvent.awakened["Pearl of the Deep"] = tick()
							HiddenNotify("Found the black pearl, the Fishman Lord awakens", nil, "found")
							break
						else
							task.wait(1)
						end
					end
				end
			end
			return "Search the clams for the black pearl"
		end)
		local v10 = CreateBossQuest("Pirate Village", "Chef's Kiss", "Pirate Village", { "Chef" }, RunChefsKiss, RunChefsKiss)
		local Prison = CreateBossQuest("Prison", "Lever Jailbreak", "Prison", { "Warden" }, function(arg)
			local bonusMomentLocations = workspace.Map.Prison:FindFirstChild("BonusMoment_Locations", true)
			bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild("Levers")
			if not bonusMomentLocations then
				return
			end
			local tbl10 = {}
			for _, child in ipairs(bonusMomentLocations:GetChildren()) do
				local lever = child:FindFirstChild("Lever")
				if lever then
					table.insert(tbl10, lever)
				end
			end
			table.sort(tbl10, function(arg2, arg3)
				if math.abs(arg2.Position.X - arg3.Position.X) <= 0.001 then
					return arg2.Position.Z < arg3.Position.Z
				end
				return arg2.Position.X < arg3.Position.X
			end)
			local leverPuzzle = HiddenEvent.leverPuzzle or { known = {}, pulled = 0, wrong = {} }
			HiddenEvent.leverPuzzle = leverPuzzle
			local v11
			if leverPuzzle.pulled < #leverPuzzle.known then
				v11 = leverPuzzle.known[leverPuzzle.pulled + 1]
			else
				local tbl11 = { 2, 3, 4, 1 }
				for i_ = 1, #tbl10 do
					if not table.find(tbl11, i_) then
						table.insert(tbl11, i_)
					end
				end
				v11 = tbl11[#leverPuzzle.known + 1]
				local flag = v11 and v11 <= #tbl10 and not table.find(leverPuzzle.known, v11) and not leverPuzzle.wrong[#leverPuzzle.known + 1 .. ":" .. v11]
				local v12 = nil
				if not flag then
					v11 = v12
				end
				do local __brk14 = false for _, v13 in ipairs(tbl11) do repeat
					if not v11 then
						if v13 <= #tbl10 and not table.find(leverPuzzle.known, v13) and not leverPuzzle.wrong[#leverPuzzle.known + 1 .. ":" .. v13] then
							v11 = v13
						end
						break
					end
					__brk14 = true break
				 until true if __brk14 then break end end end
			end
			if not v11 then
				HiddenEvent.leverPuzzle = nil
				return
			end
			local vector = Vector3.zero
			for _, v12 in ipairs(tbl10) do
				vector = vector + (v12.Position / #tbl10)
			end
			HiddenEvent.stallGrace = tick() + 5
			if HiddenSettle(vector + Vector3.new(0, 3, 8), 12) then
				local response = arg:InvokeServer("Pull", v11)
				local result = type(response) == "table" and response.Result or response
				if result == "Accepted" then
					if leverPuzzle.pulled == #leverPuzzle.known then
						table.insert(leverPuzzle.known, v11)
					end
					leverPuzzle.pulled = leverPuzzle.pulled + 1
				elseif result == "Solved" then
					HiddenEvent.leverPuzzle = nil
				elseif result == "Reset" then
					if leverPuzzle.pulled == #leverPuzzle.known then
						leverPuzzle.wrong[#leverPuzzle.known + 1 .. ":" .. v11] = true
					end
					leverPuzzle.pulled = 0
				end
				task.wait(0.4)
			end
			return "Solve the lever puzzle (" .. #leverPuzzle.known .. "/" .. #tbl10 .. ")"
		end)
		tbl9[1] = Jungle
		tbl9[2] = v6
		tbl9[3] = v7
		tbl9[4] = Fountain
		tbl9[5] = v8
		tbl9[6] = SkyArea2
		tbl9[7] = SkyArea22
		tbl9[8] = v9
		tbl9[9] = v10
		tbl9[10] = Prison
		tbl9[11] = {
			Island = "Prison",
			Name = "Escape from Alcatraz",
			Run = function(arg)
				local prisoners = arg.MiscData and arg.MiscData.Prisoners
				prisoners = type(prisoners) == "table" and prisoners or {}
				local prisonerKey = HiddenEvent.prisonerKey
				local v11 = prisonerKey and prisoners[prisonerKey]
				if not v11 or typeof(v11.Model) ~= "Instance" or not v11.Model.Parent then
					local v12 = nil
					prisonerKey = nil
					v11 = nil
					for k, prisoner in pairs(prisoners) do
						local model = prisoner.Model
						if typeof(model) == "Instance" and model.Parent then
							local v13 = localPlayer:DistanceFromCharacter(model:GetPivot().Position)
							if not v12 or v13 < v12 then
								v12 = v13
								prisonerKey = k
								v11 = prisoner
							end
						end
					end
					HiddenEvent.prisonerKey = prisonerKey
				end
				if not v11 then
					return "Waiting for prisoners to escape", true
				end
				local model = v11.Model
				local flag = HiddenEvent.provoked == model
				if flag then
					flag = tick() - (HiddenEvent.provokedAt or 0) > 25
				end
				if flag then
					HiddenEvent.provoked = nil
				end
				if HiddenEvent.provoked ~= model then
					local n = model:GetPivot() * CFrame.new(0, 1.5, 6)
					if localPlayer:DistanceFromCharacter(model:GetPivot().Position) > 12 then
						HiddenMove(n)
					else
						HiddenHold(n)
						HiddenEvent.provokeTry = HiddenEvent.provokeTry or {}
						if tick() - (HiddenEvent.provokeTry[prisonerKey] or 0) > 1.5 then
							HiddenEvent.provokeTry[prisonerKey] = tick()
							arg:InvokeServer("Provoke", prisonerKey)
							local v12 = HiddenEvent
							local v13 = HiddenEvent
							local now = tick()
							v12.provoked = model
							v13.provokedAt = now
						end
					end
					return "Confront the escaping prisoner (" .. tostring(prisonerKey) .. ")"
				end
				HiddenEvent.stallGrace = tick() + 5
				local humanoidRootPart = model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart
				if humanoidRootPart then
					HitHiddenPart(humanoidRootPart)
					if model:FindFirstChildOfClass("Humanoid") then
						SizePart(model)
						pcall(BringMob, model)
						UsedualFlock()
						local cFrame = humanoidRootPart.CFrame
						getgenv().AimPos = cFrame
						HiddenMove(GetHiddenFarmCFrame(model))
						getgenv().ClickM1(model, true)
					end
				end
				return "Catch the prisoner (" .. tostring(prisonerKey) .. ")"
			end,
		}
		tbl9[12] = {
			Island = "Prison",
			Name = "Don Megalo",
			Run = function(arg)
				local v11 = GetHiddenState("Don Megalo", function(arg2, arg3, stage)
					if arg3 == "Stage" then
						arg2.stage = stage
					elseif arg3 == "GateUnlocked" then
						arg2.gateOpen = true
					end
				end)
				if tick() - (v11.initialized or 0) > 30 then
					v11.initialized = tick()
					arg:FireServer("Init")
					task.wait(1)
				end
				local v12 = FindHiddenEnemyMatch({ "Megalo Guard", "Bouncer" }, Vector3.new(5277, 5, 743), 900)
				if v12 then
					KillHiddenEnemy(v12)
					return "Defeat " .. v12.Name
				end
				local SharkCape = GetPrisonLocation("SharkCape")
				if SharkCape and v11.gateOpen then
					if HiddenSettle(SharkCape + Vector3.new(0, 1.5, 3), 8) then
						arg:FireServer("BouncerReady")
						local v13 = FindHiddenPromptNear({ workspace.Map.Prison, workspace._WorldOrigin }, SharkCape, 25)
						if v13 then
							HoldHiddenPrompt(v13)
						end
						if arg:InvokeServer("TakeCape") == true then
							arg:InvokeServer("ClaimCape")
							HiddenEvent.checked = 0
						end
						task.wait(1)
					end
					return "Hold to steal Don Megalo's coat"
				end
				local MegaloGate = GetPrisonLocation("MegaloGate")
				if MegaloGate and not v11.gateOpen then
					local Key = GetPrisonLocation("Key")
					if Key and not v11.hasKey then
						if HiddenSettle(Key + Vector3.new(0, 3, 3), 8) then
							v11.hasKey = arg:InvokeServer("TakeKey") == true
							task.wait(1)
						end
						return "Find the cell key"
					end
					if HiddenSettle(MegaloGate + Vector3.new(0, 3, 4), 8) then
						v11.gateOpen = arg:InvokeServer("Unlock") == true
						task.wait(1)
					end
					return "Unlock the tower gate"
				end
				return "Waiting for Don Megalo's tower", true
			end,
		}
		tbl9[13] = {
			Island = "Magma Village",
			Name = "Magma Ore Extraction",
			RetryDelay = 600,
			NoMoment = function()
				return RunMagmaOreCave()
			end,
			Run = function(arg)
				local v11 = RunMagmaOreCave()
				if v11 then
					return v11
				end
				local magmaOreExtraction = HiddenEvent.announced and HiddenEvent.announced["Magma Ore Extraction"]
				local flag = not arg.Active
				if flag then
					flag = not (magmaOreExtraction and tick() - magmaOreExtraction < 900)
				end
				if flag then
					return "Waiting for the drilling at Magma Village", true
				end
				local backArea = workspace.Map.Magma:FindFirstChild("BackArea")
				backArea = backArea and backArea:FindFirstChild("Elevator")
				backArea = backArea and backArea:FindFirstChild("Part")
				if not backArea then
					return "Waiting for the drilling at Magma Village", true
				end
				local humanoidRootPart = localPlayer.Character.HumanoidRootPart
				if HiddenGoTo(backArea.Position + Vector3.new(0, 4, 0), 6) then
					HiddenHold(CFrame.new(backArea.Position + Vector3.new(0, 4, 0)))
					pcall(firetouchinterest, humanoidRootPart, backArea, 0)
					task.wait(0.2)
					pcall(firetouchinterest, humanoidRootPart, backArea, 1)
					task.wait(3)
				end
				return "Take the mine elevator"
			end,
		}
		tbl9[14] = {
			Island = "Frozen Village",
			Name = "Snowman",
			Run = function(arg)
				return BuildHiddenSnowman(arg)
			end,
		}
		tbl9[15] = {
			Island = "Marine Fortress",
			Name = "Battle Plans",
			RetryDelay = 300,
			Run = function(arg)
				ListenHiddenRaidChat()
				local v11 = GetHiddenState("Battle Plans", function(arg2, arg3)
					if arg3 == "RaidStart" then
						arg2.raid = tick()
						arg2.failed = nil
					elseif arg3 == "Failed" then
						arg2.raid = nil
						arg2.failed = tick()
					end
				end)
				local position = workspace.Map.MarineBase:GetPivot().Position
				local bonusMomentLocations = workspace.Map.MarineBase:FindFirstChild("BonusMoment_Locations")
				bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild("PirateShip_Spawn")
				bonusMomentLocations = bonusMomentLocations and bonusMomentLocations.Position or position
				local v12 = ListHiddenRaidShips(bonusMomentLocations)
				local battlePlans = (HiddenEvent.announced or {})["Battle Plans"]
				local raidWarn = HiddenEvent.raidWarn
				if raidWarn then
					local raidWarn2 = HiddenEvent.raidWarn
					raidWarn = tick() - raidWarn2 < 900
				end
				raidWarn = raidWarn or battlePlans and tick() - battlePlans < 900
				local raid = v11.raid
				if raid then
					local raid2 = v11.raid
					raid = tick() - raid2 < 900
				end
				if not arg.Active and not raid and not raidWarn and #v12 == 0 then
					LeaveHiddenCannon()
					return "Waiting for pirates to raid the Marine Fortress", true
				end
				HiddenEvent.stallGrace = tick() + 60
				local v13 = v12[1]
				if v13 and v13.model.Parent then
					local model = v13.model
					if not AimHiddenCannon(v13.pos) then
						return "Boarding the fortress cannon"
					end
					if ShootHiddenCannon(v13.pos) then
						return "Shelling " .. model.Name .. " (" .. #v12 .. " ships left)"
					end
					return "Aiming the cannon at " .. model.Name
				end
				if AimHiddenCannon(bonusMomentLocations + Vector3.new(0, 20, 0)) then
					return "Manning the cannon, waiting for the pirate fleet"
				end
				return "Go to the fortress cannon"
			end,
		}
		tbl9[16] = {
			Island = "Colosseum",
			Name = "Crowd Favorite",
			RetryDelay = 600,
			Run = function()
				local v11 = GetHiddenState("Crowd Favorite", function(arg, arg2, target, fill)
					if arg2 == "ShowTarget" then
						arg.target = target
					elseif arg2 == "Hit" then
						arg.fill = fill
					elseif arg2 == "SetActive" then
						arg.active = target == true
					end
				end)
				local target = v11.target or workspace:FindFirstChild("Ring")
				local v12 = ipairs
				local descendants = target and target.Parent and target:GetDescendants() or {}
				local v13 = nil
				for _, descendant in v12(descendants) do
					if descendant:IsA("BasePart") and descendant:HasTag("M1HitRegistry") then
						v13 = descendant
						break
					else
						v13 = nil
					end
				end
				if not v13 then
					return "Waiting for a Colosseum target", true
				end
				HitHiddenPart(v13)
				if v11.active then
					return "Crowd show: " .. math.floor((tonumber(v11.fill) or 0) * 100) .. "%"
				end
				return "Hit the ring to start the show"
			end,
		}
		tbl9[17] = {
			Island = "SkyArea2",
			Name = "Temple Intel",
			Run = function(arg)
				return RunHiddenTempleIntel(arg)
			end,
		}
		tbl9[18] = {
			Island = "Pirate Village",
			Name = "Tavern Brawl",
			RetryDelay = 600,
			Run = function(arg)
				local v11 = GetHiddenState("Tavern Brawl", function(arg2, arg3, arg4)
					if arg3 == "SetAvailable" then
						arg2.available = arg4 == true
					elseif arg3 == "BreachStart" then
						arg2.stage = "breach"
					elseif arg3 == "DoorsBurst" then
						arg2.stage = "inside"
					elseif arg3 == "FightStart" then
						arg2.stage = "fight"
					elseif arg3 == "GangUpStart" then
						arg2.stage = "gang"
					elseif arg3 == "BrawlersDefeated" then
						arg2.stage = "defeated"
					elseif arg3 == "ResetProgress" then
						arg2.stage = nil
						arg2.sent = {}
					end
				end)
				local tavernNEW = workspace.Map.Pirate:FindFirstChild("TavernNEW", true)
				tavernNEW = tavernNEW and tavernNEW:FindFirstChild("TavernDoor", true)
				local position = tavernNEW and tavernNEW:GetPivot().Position or Vector3.new(-1121, 14, 4121)
				if v11.stage == "defeated" then
					local tavernOwner = workspace.Terrain:FindFirstChild("Tavern Owner")
					if HiddenSettle(tavernOwner and (tavernOwner:GetPivot() * CFrame.new(0, 0, -4)).Position or position, 6) then
						arg:FireServer("ClaimReward")
						arg:FireServer("ExitTavern")
						HiddenEvent.checked = 0
						task.wait(1.5)
					end
					return "Take the brew from the Bartender"
				end
				v11.sent = v11.sent or {}
				if v11.stage and not v11.sent[v11.stage] then
					v11.sent[v11.stage] = true
					if v11.stage == "gang" then
						arg:FireServer("BeginGangUp")
					elseif v11.stage == "fight" or v11.stage == "inside" then
						arg:FireServer("BeginFight")
					elseif v11.stage == "breach" then
						arg:FireServer("TakeBreachSpot")
						task.wait(0.6)
						arg:FireServer("DoorsKicked")
					end
					task.wait(1)
					return "Start the tavern brawl (" .. v11.stage .. ")"
				end
				for _, child in ipairs(workspace.Enemies:GetChildren()) do
					if IsHiddenTarget(child) and (child:GetPivot().Position - position).Magnitude < 120 and string.find(child.Name, "Tavern") then
						KillHiddenEnemy(child)
						return "Beat up the tavern punks"
					end
				end
				if v11.stage == "gang" or v11.stage == "fight" or v11.stage == "inside" or v11.stage == "breach" then
					if tick() - (v11.resent or 0) > 15 then
						v11.resent = tick()
						v11.sent[v11.stage] = nil
					end
					return "Waiting for the brawlers"
				end
				if not v11.available and not arg.Active then
					return "Waiting for the tavern brawl (strange winds)", true
				end
				if HiddenSettle(position + Vector3.new(0, 3, 6), 10) then
					arg:FireServer("Breach")
					task.wait(2)
				end
				return "Breach the shaking tavern door"
			end,
		}
		tbl9[19] = {
			Island = "Fountain",
			Name = "Sewer Gangs",
			RetryDelay = 600,
			Precheck = function()
				local clockTime = game:GetService("Lighting").ClockTime
				if clockTime >= 18 or clockTime < 6 then
					return true
				end
				return false, "waiting for night time"
			end,
			Run = function(arg)
				local v11 = GetHiddenState("Sewer Gangs", function(arg2, arg3, arg4)
					if arg3 == "TreasureReady" and typeof(arg4) == "CFrame" then
						arg2.chest = arg4.Position
					end
				end)
				if v11.chest then
					if HiddenSettle(v11.chest + Vector3.new(0, 3, 0), 5) then
						if arg:InvokeServer("ClaimTreasure") == true then
							v11.chest = nil
							HiddenEvent.checked = 0
						end
						task.wait(1)
					end
					return "Claim the gang's treasure"
				end
				local sewerSystem = workspace.Map:FindFirstChild("SewerSystem")
				if sewerSystem and (localPlayer:GetAttribute("CurrentLocation") == "Sewers" or localPlayer.Character:GetPivot().Position.Y < -300) then
					local position = localPlayer.Character:GetPivot().Position
					for _, child in ipairs(workspace.Enemies:GetChildren()) do
						if IsHiddenTarget(child) and (child:GetPivot().Position - position).Magnitude < 700 then
							KillHiddenEnemy(child)
							return "Fight Megalo's sewer gang"
						end
					end
					if HitHiddenTriggers({ sewerSystem:FindFirstChild("BreakableWalls", true) }) then
						return "Break through the sewer walls"
					end
					local sewerEnemyRooms = sewerSystem:FindFirstChild("SewerEnemyRooms", true)
					HiddenEvent.sewerRoom = (HiddenEvent.sewerRoom or 0) % math.max(#(sewerEnemyRooms and sewerEnemyRooms:GetChildren() or {}), 1) + 1
					local v12
					if sewerEnemyRooms then
						local sewerRoom = HiddenEvent.sewerRoom
						v12 = sewerEnemyRooms:GetChildren()[sewerRoom]
					else
						v12 = sewerEnemyRooms
					end
					if v12 then
						HiddenGoTo(v12:GetPivot().Position + Vector3.new(0, 5, 0), 20)
						task.wait(2)
					end
					return "Search the sewers"
				end
				local cranes = workspace.Map.Fountain:FindFirstChild("Cranes")
				local sewerEntrancePrompt = cranes and cranes:FindFirstChild("SewerEntrancePrompt", true)
				cranes = cranes and cranes:FindFirstChild("CraneBonus")
				local sewerEntrance = workspace.Map.Fountain:FindFirstChild("SewerEntrance")
				if cranes and sewerEntrance and cranes:GetAttribute("SewerEntranceLifted") then
					HiddenMove(CFrame.new(sewerEntrance.Position + Vector3.new(0, 1, 0)))
					local humanoidRootPart = localPlayer.Character.HumanoidRootPart
					pcall(function()
						firetouchinterest(humanoidRootPart, sewerEntrance, 0)
						firetouchinterest(humanoidRootPart, sewerEntrance, 1)
					end)
					task.wait(8)
					return "Drop into the sewer entrance"
				end
				if sewerEntrancePrompt and sewerEntrancePrompt.Enabled then
					if HiddenSettle(sewerEntrancePrompt.Parent.WorldPosition + Vector3.new(0, 3, 0), 6) then
						HoldHiddenPrompt(sewerEntrancePrompt)
						local now = tick()
						do local __brk15 = false while true do repeat
							task.wait(0.3)
							if not (cranes and cranes:GetAttribute("SewerEntranceLifted") or tick() - now > 5) then
								break
							end
							__brk15 = true break
						 until true if __brk15 then break end end end
						task.wait(2.6)
					end
					return "Lift the crane over the sewer"
				end
				return "The sewers only open at night", true
			end,
		}
		tbl9[20] = {
			Island = "Jungle",
			Name = "The Thieving Monkey",
			RetryDelay = 600,
			Run = function(arg)
				local v11 = GetHiddenState("The Thieving Monkey", function(arg2, arg3, footprints, arg4)
					if arg3 == "Footprints" then
						footprints = type(footprints) == "table" and footprints or nil
						arg2.footprints = footprints
					elseif arg3 == "HatState" then
						arg2.ownsHat = footprints == true
						if arg2.ownsHat then
							arg2.pickup = nil
						end
					elseif arg3 == "HatDropped" then
						local position = typeof(footprints) == "CFrame" and footprints.Position
						local flag
						if position then
							flag = position
						else
							flag = typeof(footprints) == "Vector3" and footprints
						end
						arg2.pickup = flag or typeof(arg4) == "CFrame" and arg4.Position or typeof(arg4) == "Vector3" and arg4 or nil
						arg2.dropped = tick()
					elseif arg3 == "ClearHatPickup" then
						arg2.pickup = nil
					elseif arg3 == "MonkeyFalling" then
						arg2.monkey = typeof(footprints) == "Instance" and footprints or arg2.monkey
						arg2.landed = tick()
					elseif arg3 == "MonkeyLanded" then
						arg2.landed = tick()
					elseif arg3 == "MonkeyRetreat" or arg3 == "MonkeyDefeated" then
						arg2.landed = nil
					end
				end)
				local flag = not v11.landed and not v11.pickup
				if flag then
					flag = tick() - (v11.initialized or 0) > 30
				end
				if flag then
					v11.initialized = tick()
					arg:FireServer("Initialize")
					task.wait(1)
				end
				if v11.ownsHat or localPlayer.Backpack:FindFirstChild("Adventurer's Hat") or localPlayer.Character:FindFirstChild("Adventurer's Hat") then
					v11.pickup = nil
					if HiddenSettle((GetNpcPosition("Adventurer") or Vector3.new(-1680, 48, 175)) + Vector3.new(0, 1.5, 4), 8) then
						arg:FireServer("ReturnHat")
						task.wait(1)
						if not arg.Completed then
							pcall(TalkHiddenNpc, "Adventurer", { "Return the hat", "You're welcome." })
						end
						HiddenEvent.checked = 0
						task.wait(1.5)
					end
					return "Return the hat to the Adventurer"
				end
				local adventurerSHat = workspace._WorldOrigin:FindFirstChild("Adventurer's Hat")
				local handle = adventurerSHat and adventurerSHat:FindFirstChild("Handle")
				if handle then
					v11.pickup = v11.pickup or handle.Position
				end
				if v11.pickup then
					local position = handle and handle.Position or v11.pickup
					if HiddenGoTo(position + Vector3.new(0, 2, 0), 8) then
						HiddenHold(CFrame.new(position + Vector3.new(0, 2, 0)))
						handle = handle and handle:FindFirstChildOfClass("ProximityPrompt")
						if handle and handle.Enabled then
							pcall(fireproximityprompt, handle)
						else
							arg:FireServer("ClaimHat")
						end
						task.wait(1)
					end
					local flag2 = not adventurerSHat
					if flag2 then
						flag2 = tick() - (v11.dropped or 0) > 20
					end
					if flag2 then
						v11.pickup = nil
					end
					return "Pick up the Adventurer's Hat"
				end
				local v12 = nil
				for _, child in ipairs(workspace.Enemies:GetChildren()) do
					local flag2 = child.Name == "Monkey"
					if flag2 then
						local name_ = localPlayer.Name
						flag2 = child:GetAttribute("LocalEnemy") == name_
					end
					if flag2 then
						v12 = child
						break
					else
						v12 = nil
					end
				end
				local humanoidRootPart = v12 and v12:FindFirstChild("HumanoidRootPart")
				if humanoidRootPart and v11.landed then
					HiddenEvent.stallGrace = tick() + 5
					if HiddenGoTo(humanoidRootPart.Position + Vector3.new(0, 2, 4), 12) then
						HiddenHold(humanoidRootPart.CFrame * CFrame.new(0, 2, 4))
						EquipHiddenWeapon("Melee")
						if os.clock() - (HiddenEvent.lastHit or 0) >= 0.4 then
							HiddenEvent.lastHit = os.clock()
							HiddenModules.RegisterAttack:FireServer(0.3)
							HiddenModules.RegisterHit:FireServer(humanoidRootPart, { { v12, humanoidRootPart } })
						end
					end
					return "Catch the thieving monkey"
				end
				if not v11.footprints then
					return "Waiting for the monkey to steal the hat", true
				end
				local vector = Vector3.zero
				local n = 0
				for _, footprint in pairs(v11.footprints) do
					if typeof(footprint) == "CFrame" then
						vector = vector + (footprint.Position)
						n = n + (1)
					end
				end
				local position = n > 0 and vector / n or localPlayer.Character:GetPivot().Position
				local v13 = nil
				local v14 = nil
				for _, v15 in ipairs(game:GetService("CollectionService"):GetTagged("ValidMonkeyTree")) do
					local magnitude = (v15:GetPivot().Position - position).Magnitude
					if not v13 or magnitude < v13 then
						v13 = magnitude
						v14 = v15
					end
				end
				local v15 = ipairs
				local descendants = v14 and v14:GetDescendants() or {}
				local v16 = nil
				for _, descendant in v15(descendants) do
					if descendant.Name == "Leaves" and descendant:IsA("BasePart") and descendant:HasTag("M1HitRegistry") then
						if not v16 or (descendant.Position - position).Magnitude < (v16.Position - position).Magnitude then
							v16 = descendant
						end
					end
				end
				if v16 then
					if HiddenGoTo(v16.Position + Vector3.new(0, 0, 6), 10) then
						HiddenHold(CFrame.new(v16.Position + Vector3.new(0, 0, 6)))
						HitHiddenPart(v16)
					end
					return "Follow the footprints and shake the tree"
				end
				if v14 and HitHiddenTriggers({ v14 }) then
					return "Follow the footprints and shake the tree"
				end
				return "Follow the monkey footprints", true
			end,
		}
		tbl9[21] = {
			Island = "Underwater City",
			Name = "Fishman Karate",
			Run = function(arg)
				if arg:InvokeServer("Initialize") == true then
					arg:InvokeServer("Complete")
					HiddenEvent.checked = 0
					task.wait(2)
					return "Bend the light for the Water Kung Fu Teacher"
				end
				return "Waiting for the sealed door", true
			end,
		}
		tbl9[22] = {
			Island = "Underwater City",
			Name = "Beyond the Bubble",
			Run = function(arg)
				local v11 = FindHiddenEnemy({ "Evil Wraith" }, Vector3.new(61696, 532, -1420), 400)
				if v11 then
					KillHiddenEnemy(v11)
					return "Clear the evil from the cavern"
				end
				local v12 = game:GetService("CollectionService"):GetTagged("CursedChest")[1]
				if v12 then
					local isBasePart = v12:IsA("BasePart") and v12 or v12:FindFirstChildWhichIsA("BasePart", true)
					if isBasePart and HiddenSettle(isBasePart.Position + Vector3.new(0, 3, 0), 9) then
						arg:InvokeServer("OpenChest")
						HiddenEvent.checked = 0
						task.wait(2)
					end
					return "Open the cursed chest"
				end
				HiddenGoTo(Vector3.new(61696, 532, -1420), 30)
				return "Ride the bubble to the cavern", localPlayer:DistanceFromCharacter(Vector3.new(61696, 532, -1420)) < 40
			end,
		}
		tbl9[23] = {
			Island = "Magma Village",
			Name = "Evil Slimes",
			Run = function()
				local bonusMomentLocations = workspace.Map.Magma:FindFirstChild("BonusMoment_Locations")
				bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild("SlimeGeyser")
				if not bonusMomentLocations then
					return "Waiting for the slime geyser", true
				end
				local position = bonusMomentLocations:GetPivot().Position
				local v11 = nil
				for _, child in ipairs(workspace.Enemies:GetChildren()) do
					if string.find(child.Name, "Slime") and IsHiddenTarget(child) and (child:GetPivot().Position - position).Magnitude < 400 then
						v11 = child
						break
					else
						v11 = nil
					end
				end
				if v11 then
					KillHiddenEnemy(v11)
					return "Defeat the Evil Slimes"
				end
				local tbl10 = {}
				for _, descendant in ipairs(bonusMomentLocations:GetDescendants()) do
					if descendant:IsA("BasePart") and descendant:HasTag("M1HitRegistry") then
						table.insert(tbl10, descendant)
					end
				end
				if #tbl10 == 0 then
					return "Waiting for the slime geyser", true
				end
				table.sort(tbl10, function(arg, arg2)
					return localPlayer:DistanceFromCharacter(arg.Position) < localPlayer:DistanceFromCharacter(arg2.Position)
				end)
				HitHiddenPart(tbl10[1])
				return "Smash the strange geyser"
			end,
		}
		tbl9[24] = {
			Island = "Sky",
			Name = "Unexpected Guest",
			RetryDelay = 600,
			Run = function(arg)
				local v11 = GetHiddenState("Unexpected Guest", function(arg2, arg3)
					if arg3 == "Cleared" then
						arg2.cleared = true
					elseif arg3 == "VaultGuards" or arg3 == "ArchOpen" then
						arg2.guards = true
					elseif arg3 == "AmbushCleared" then
						arg2.ambushCleared = true
					elseif arg3 == "VaultOpened" then
						arg2.vaultOpened = true
					elseif arg3 == "DoorSealed" or arg3 == "Occupants" then
						arg2.cleared = nil
						arg2.guards = nil
						arg2.ambushCleared = nil
						arg2.vaultOpened = nil
					end
				end)
				local skyCastle = workspace.Map.Sky:FindFirstChild("SkyCastle")
				if not skyCastle or not arg.Active then
					return "Waiting for strangers at the castle", true
				end
				local skyInterior = skyCastle:FindFirstChild("SkyInterior")
				local vault = skyInterior and skyInterior:FindFirstChild("Vault")
				if v11.vaultOpened then
					local angelicVaultChest = workspace:FindFirstChild("AngelicVaultChest")
					angelicVaultChest = angelicVaultChest and angelicVaultChest:GetPivot().Position or vault and vault:GetPivot().Position
					if angelicVaultChest and HiddenSettle(angelicVaultChest + Vector3.new(0, 3, 5), 10) then
						arg:InvokeServer("TakeChest")
						HiddenEvent.checked = 0
						task.wait(1.5)
					end
					return "Take the vault treasure"
				end
				local position = skyCastle:GetPivot().Position
				for _, child in ipairs(workspace.Enemies:GetChildren()) do
					if IsHiddenTarget(child) and (child:GetPivot().Position - position).Magnitude < 350 then
						KillHiddenEnemy(child)
						return "Clear out the castle intruders"
					end
				end
				if v11.code and v11.ambushCleared and vault then
					if HiddenSettle(vault:GetPivot().Position + Vector3.new(0, 3, 6), 12) then
						arg:InvokeServer("VaultCodes")
						arg:InvokeServer("TryCode", v11.code)
						task.wait(1.5)
					end
					return "Open the Angelic Vault (" .. v11.code .. ")"
				end
				skyInterior = skyInterior and skyInterior:FindFirstChild("Letter")
				if skyInterior and not v11.code then
					if HiddenSettle(skyInterior.Position + Vector3.new(0, 3, 3), 8) then
						local response = arg:InvokeServer("ReadLetter")
						v11.code = type(response) == "string" and response or nil
						task.wait(1)
					end
					return "Read the crumpled letter"
				end
				if v11.code and not v11.guards then
					arg:FireServer("CutsceneDone")
					arg:FireServer("GuardsOut")
					task.wait(2)
					return "Wait for the vault guards"
				end
				local secretDoor = skyCastle:FindFirstChild("SecretDoor")
				if secretDoor and v11.cleared then
					local n = 0
					local v12 = nil
					for _, descendant in ipairs(secretDoor:GetDescendants()) do
						if descendant:IsA("BasePart") and descendant.Size.X * descendant.Size.Y * descendant.Size.Z > n then
							n = descendant.Size.X * descendant.Size.Y * descendant.Size.Z
							v12 = descendant
						end
					end
					if v12 and HiddenSettle(v12.Position + Vector3.new(0, 0, 4), 10) then
						arg:FireServer("BreakDoor")
						task.wait(1.5)
					end
					return "Break the secret door"
				end
				HiddenGoTo(position + Vector3.new(0, 20, 0), 60)
				return "Search the castle", true
			end,
		}
		tbl9[25] = {
			Island = "Sky",
			Name = "The Clown's Jewels",
			RetryDelay = 600,
			Run = function(arg)
				local v11 = GetHiddenState("The Clown's Jewels", function(arg2, arg3, arg4, arg5)
					if arg3 == "CloudStruck" then
						arg2.chest = typeof(arg5) == "CFrame" and arg5.Position or nil
						arg2.provoked = nil
						arg2.ready = nil
					elseif arg3 == "Restore" then
						arg2.chest = typeof(arg4) == "CFrame" and arg4.Position or arg2.chest
					elseif arg3 == "ChestReady" then
						arg2.ready = typeof(arg4) == "CFrame" and arg4.Position or nil
					elseif arg3 == "Reset" or arg3 == "Setup" then
						arg2.chest = nil
						arg2.ready = nil
						arg2.provoked = nil
					end
				end)
				if v11.ready then
					if HiddenGoTo(v11.ready + Vector3.new(0, 3, 0), 4) then
						arg:FireServer("Collect")
						v11.ready = nil
						HiddenEvent.checked = 0
						task.wait(1)
					end
					return "Collect the Skylands treasure"
				end
				for _, v12 in ipairs(game:GetService("CollectionService"):GetTagged("ClownJewelsGuard")) do
					local name_ = localPlayer.Name
					if v12:GetAttribute("LocalEnemy") == name_ and IsHiddenTarget(v12) then
						KillHiddenEnemy(v12)
						return "Defeat the Sky Bandits"
					end
				end
				if v11.chest and localPlayer:DistanceFromCharacter(v11.chest) <= 25 then
					if workspace:FindFirstChild("ClownJewelsLockedChest") or workspace:FindFirstChild("ClownJewelsChest") then
						v11.missing = nil
					else
						v11.missing = v11.missing or tick()
						local missing = v11.missing
						if tick() - missing > 8 then
							v11.chest = nil
							v11.missing = nil
							v11.provoked = nil
						end
					end
				end
				if v11.chest then
					local flag = HiddenSettle(v11.chest + Vector3.new(0, 3, 6), 12)
					if flag then
						flag = tick() - (v11.provoked or 0) > 15
					end
					if flag then
						v11.provoked = tick()
						arg:FireServer("Provoke")
						task.wait(1)
						arg:FireServer("BeginFight")
					end
					return "Claim the chained chest"
				end
				if not arg.Active then
					return "The treasure clouds are quiet", true
				end
				local persistentParts = workspace._WorldOrigin:FindFirstChild("PersistentParts")
				local v12 = FindTaggedPartIn(persistentParts and persistentParts:FindFirstChild("ClownJewelsClouds"))
				if v12 then
					HitHiddenPart(v12)
					return "Break the treasure cloud"
				end
				return "Waiting for the treasure cloud", true
			end,
		}
		tbl9[26] = {
			Island = "Sky",
			Name = "Electric Fighting Teacher",
			Run = function()
				local v11 = GetChargedClouds()
				local electro = HiddenEvent.electro
				local flag = not electro
				local flag2
				if flag then
					flag2 = flag
				else
					local time_ = electro.time
					flag2 = tick() - time_ > 5
				end
				if flag2 then
					electro = { time = tick(), state = CommF:InvokeServer("ElectroQuestState") }
					HiddenEvent.electro = electro
				end
				local vector = GetNpcPosition("Mad Scientist") or Vector3.new(-4628.9, 12, -355.7)
				if electro.state == 4 then
					if HiddenSettle(vector + Vector3.new(0, 1.5, 4), 8) then
						if CommF:InvokeServer("DeliverLightningBolt") ~= 1 then
							CommF:InvokeServer("BuyElectro")
						end
						HiddenEvent.electro = nil
						HiddenEvent.checked = 0
						task.wait(1.5)
					end
					return "Bring the Lightning Bolt to the Mad Scientist"
				end
				if electro.state ~= 1 and electro.state ~= 2 then
					if HiddenSettle(vector + Vector3.new(0, 1.5, 4), 8) then
						CommF:InvokeServer("AcceptElectroQuest")
						HiddenEvent.electro = nil
						task.wait(1)
					end
					return "Ask the Mad Scientist about Electric"
				end
				for k, v12 in pairs(v11) do
					local M1HitRegistry = nil
					for _, v13 in ipairs(v12) do
						if v13.Parent and v13:HasTag("M1HitRegistry") then
							M1HitRegistry = v13
							break
						else
							M1HitRegistry = nil
						end
					end
					M1HitRegistry = M1HitRegistry or k.Parent and k:HasTag("M1HitRegistry") and k
					if M1HitRegistry then
						HitHiddenPart(M1HitRegistry)
						HiddenEvent.electro.time = tick() - 4
						return "Strike the charged storm cloud"
					end
					v11[k] = nil
				end
				HiddenGoTo(Vector3.new(-5025, 820, -640), 200)
				return "Look for a charged storm cloud", true
			end,
		}
		tbl9[27] = {
			Island = "Fountain",
			Name = "Fountain Pipe Repair",
			Run = function(arg)
				local fountainPipeRepairState = arg.MiscData._fountainPipeRepairState
				local fountainPipeNodes = workspace._WorldOrigin:FindFirstChild("FountainPipeNodes")
				if not fountainPipeRepairState or not fountainPipeNodes or not fountainPipeRepairState.pipes then
					return "Waiting for the fountain pipes", true
				end
				if not fountainPipeRepairState.fullyRepaired then
					for _, child in ipairs(fountainPipeNodes:GetChildren()) do
						local attribute = child:GetAttribute("FountainPipeRepairId")
						local v11 = attribute and fountainPipeRepairState.pipes[attribute]
						if v11 and v11.currentSteps ~= 0 then
							HitHiddenPart(child)
							return "Rotate " .. attribute .. " (" .. fountainPipeRepairState.repairedCount .. "/" .. fountainPipeRepairState.totalPipes .. ")"
						end
					end
					return "Waiting for the water to flow", true
				end
				local boat = fountainPipeRepairState.boat
				boat = boat and boat:FindFirstChild("FakeVehicleSeat")
				if boat and HiddenSettle(boat.Position + Vector3.new(0, 3, 0), 5) then
					arg:InvokeServer("TurnIn")
					HiddenEvent.checked = 0
					task.wait(3)
				end
				return "Launch the stuck ship"
			end,
		}
		tbl9[28] = {
			Island = "Colosseum",
			Name = "King's Apprentice",
			Run = function(arg)
				local vector = GetNpcPosition("Colosseum Emperor") or Vector3.new(-1846.5, 90, -3333.6)
				local kingSApprentice = workspace:FindFirstChild("King's Apprentice")
				if arg.Progress == 1 then
					if HiddenSettle(vector + Vector3.new(0, 1.5, 4), 8) then
						arg:FireServer("Report")
						task.wait(1.5)
						HiddenEvent.checked = 0
					end
					return "Report to the Emperor"
				end
				local v11 = kingSApprentice and FindHiddenEnemy({ "Gladiator", "Upgraded Gladiator", "Supreme Gladiator" }, kingSApprentice.StartMatchHitbox.Position, 250)
				if v11 then
					KillHiddenEnemy(v11)
					return "Defeat the gladiator waves"
				end
				if not arg.Active then
					if HiddenSettle(vector + Vector3.new(0, 1.5, 4), 8) then
						arg:FireServer("Interact")
						task.wait(1.5)
					end
					return "Accept the Emperor's challenge"
				end
				if kingSApprentice and HiddenSettle(kingSApprentice.StartMatchHitbox.Position + Vector3.new(0, 3, 0), 6) then
					if tick() - (HiddenEvent.matchStarted or 0) > 20 then
						HiddenEvent.matchStarted = tick()
						arg:FireServer("StartMatch")
					end
				end
				return "Step into the arena"
			end,
		}
		tbl9[29] = {
			Island = "Colosseum",
			Name = "Legendary Creator Statues",
			RetryDelay = 1800,
			Precheck = function()
				if not GetHiddenFruitM1() then
					local v11, v12 = EnsureHiddenFruit("Legendary Creator Statues")
					if not v11 then
						NotifyHiddenFruitM1("Legendary Creator Statues")
						return false, v12 or "needs an eaten Blox Fruit with M1 for the Fruit statue"
					end
				end
				return true
			end,
			Run = function()
				local podiumModels = workspace.Map.Colosseum:FindFirstChild("PodiumModels")
				if not podiumModels then
					return "Waiting for the statues", true
				end
				local v11 = GetHiddenState("Legendary Creator Statues", function(arg, arg2, arg3)
					if typeof(arg3) == "Instance" then
						arg3 = arg3.Name
					end
					if arg2 == "PodiumLit" then
						arg[arg3] = true
					elseif arg2 == "PodiumHit" then
						arg.seen = arg.seen or {}
						arg.seen[arg3] = (arg.seen[arg3] or 0) + 1
					elseif arg2 == "PodiumWrong" or arg2 == "Loaded" or arg2 == "Completed" then
						for _, v11 in ipairs({ "Melee", "Sword", "Fruit", "Gun" }) do
							arg[v11] = nil
						end
						arg.seen = nil
						arg.tries = nil
					end
				end)
				for _, v12 in ipairs({ "Sword", "Fruit", "Melee", "Gun" }) do
					local podiumTouchBox = podiumModels:FindFirstChild(v12)
					podiumTouchBox = podiumTouchBox and podiumTouchBox:FindFirstChild("PodiumTouchBox")
					if podiumTouchBox and not v11[v12] then
						if localPlayer:DistanceFromCharacter(podiumTouchBox.Position) > 12 then
							HiddenMove(podiumTouchBox.CFrame * CFrame.new(0, 3, 9))
						else
							if not HiddenSettle((podiumTouchBox.CFrame * CFrame.new(0, 3, 6)).Position, 10) then
								return "Go to the " .. v12 .. " statue"
							end
							if v12 == "Fruit" then
								if not GetHiddenFruitM1() then
									EnsureHiddenFruit("the Fruit statue")
								end
								if not GetHiddenFruitM1() or not EquipHiddenWeapon("Blox Fruit") then
									NotifyHiddenFruitM1("the Fruit statue")
									HiddenEvent.skipped["Legendary Creator Statues"] = tick() + 1800
									return "Need a Blox Fruit with M1 for the Fruit statue", true
								end
								UseHiddenSkillAt(podiumTouchBox)
							elseif v12 == "Gun" then
								if not ShootHiddenGunAt(podiumTouchBox) then
									return "Getting a gun for the Gun statue"
								end
							else
								if not EquipHiddenWeapon(v12) then
									return "Need a " .. v12 .. " weapon", true
								end
								if os.clock() - (HiddenEvent.lastHit or 0) >= 0.6 then
									HiddenEvent.lastHit = os.clock()
									HiddenModules.RegisterAttack:FireServer(0.3)
									HiddenModules.RegisterHit:FireServer(podiumTouchBox)
									v11.tries = v11.tries or {}
									v11.tries[v12] = (v11.tries[v12] or 0) + 1
									local flag = v11.tries[v12] >= 10
									if flag then
										flag = not (v11.seen and v11.seen[v12])
									end
									if flag then
										v11[v12] = true
									end
								end
							end
						end
						return "Power the " .. v12 .. " statue"
					end
				end
				HiddenEvent.checked = 0
				return "Waiting for the statues to answer", true
			end,
		}
		tbl9[30] = {
			Island = "Marine Fortress",
			Name = "Fortress Flagpole",
			Run = function(arg)
				local v11 = GetHiddenState("Fortress Flagpole", function(arg2, arg3, arg4, arg5, arg6, arg7)
					if arg3 == "Setup" then
						arg2.flag = typeof(arg4) == "CFrame" and arg4.Position or arg2.flag
						arg2.rope = typeof(arg5) == "CFrame" and arg5.Position or arg2.rope
						arg2.hasRope = arg7 == true
						arg2.time = tick()
					elseif arg3 == "Started" then
						arg2.rope = typeof(arg4) == "CFrame" and arg4.Position or arg2.rope
					elseif arg3 == "RopeTaken" then
						arg2.hasRope = true
					end
				end)
				local flag = not v11.time
				if not flag then
					local time_ = v11.time
					flag = tick() - time_ > 20
				end
				if flag then
					v11.time = tick()
					arg:FireServer("Init")
					task.wait(1.5)
					return "Check the flagpole"
				end
				if v11.hasRope and v11.flag then
					if HiddenSettle(v11.flag + Vector3.new(0, 3, 0), 3) then
						SetHiddenStep("Raise the flag and dodge the cannons")
						HoistHiddenFlag(arg, v11.flag + Vector3.new(0, 3, 0))
						v11.time = nil
					end
					return "Raise the flag and dodge the cannons"
				end
				if not arg.Active or not v11.rope then
					local Parlus = GetNpcPosition("Parlus")
					if Parlus and HiddenSettle(Parlus + Vector3.new(0, 1.5, 3), 8) then
						arg:FireServer("Start")
						task.wait(1.5)
					end
					return "Talk to Parlus"
				end
				if HiddenSettle(v11.rope + Vector3.new(0, 3, 0), 6) then
					arg:FireServer("TakeRope")
					task.wait(1.5)
					v11.time = nil
				end
				return "Take the hidden rope"
			end,
		}
		tbl9[31] = {
			Island = "Frozen Village",
			Name = "Breaking the Ice",
			Run = function()
				local iceberg = workspace:FindFirstChild("Iceberg")
				iceberg = iceberg and iceberg:FindFirstChild("IceRock")
				if not iceberg then
					return "Waiting for the frozen teacher", true
				end
				HitHiddenPart(iceberg)
				return "Break the ice around the Ability Teacher"
			end,
		}
		tbl9[32] = {
			Island = "Middle Town",
			Name = "Early Access",
			RetryDelay = 600,
			Run = function(arg)
				local earlyAccess = HiddenEvent.earlyAccess
				local flag = not earlyAccess
				if not flag then
					local time_ = earlyAccess.time
					flag = tick() - time_ > 8
				end
				if flag then
					earlyAccess = {
						time = tick(),
						available = arg:InvokeServer("IsAvailable") == true,
						stage = arg:InvokeServer("GetState"),
					}
					HiddenEvent.earlyAccess = earlyAccess
				end
				local n = tonumber(earlyAccess.stage) or 0
				local function fn(arg2, ...)
					if not HiddenSettle(arg2, 8) then
						return
					end
					for _, v11 in ipairs({ ... }) do
						local response, v12 = arg:InvokeServer(v11)
						if type(v12) == "number" then
							earlyAccess.stage = v12
						end
						task.wait(0.5)
					end
					earlyAccess.time = 0
				end
				local robotmegaSuperfan = workspace.NPCs:FindFirstChild("robotmega superfan")
				robotmegaSuperfan = robotmegaSuperfan and robotmegaSuperfan:GetPivot().Position + Vector3.new(0, 1.5, 3) or Vector3.new(-1044.5, 26, 1683)
				if n == 0 then
					if not earlyAccess.available then
						return "DevBros are not visiting Middle Town now", true
					end
					fn(robotmegaSuperfan, "InteractQuestGiver", "AcceptQuest")
					return "Talk to robotmega superfan"
				end
				if n == 1 then
					local earlyAccessBonusMomentAssets = workspace._WorldOrigin:FindFirstChild("EarlyAccessBonusMomentAssets")
					earlyAccessBonusMomentAssets = earlyAccessBonusMomentAssets and earlyAccessBonusMomentAssets:FindFirstChild("KeySpot")
					fn(earlyAccessBonusMomentAssets and earlyAccessBonusMomentAssets.Position + Vector3.new(0, 3, 0) or Vector3.new(-1052, 13, 1781), "CollectKey")
					return "Find the Rear Door Key"
				end
				if n == 2 then
					fn(Vector3.new(-1091.8, 14, 1806), "InteractMansionDoor")
					return "Open the rear door"
				end
				if n == 3 then
					HiddenEvent.infiltration = HiddenEvent.infiltration or tick()
					local infiltration = HiddenEvent.infiltration
					if tick() - infiltration > 9 then
						HiddenEvent.infiltration = nil
						fn(localPlayer.Character:GetPivot().Position, "FinishInfiltration")
					end
					return "Sneak into the dev room"
				end
				if n == 4 then
					fn(robotmegaSuperfan, "InteractQuestGiver", "ClaimReward")
					return "Report to robotmega superfan"
				end
				return "Waiting for Early Access", true
			end,
		}
		tbl9[33] = {
			Island = "Middle Town",
			Name = "Lookout",
			RetryDelay = 1200,
			Run = function(arg)
				local lookout = HiddenEvent.lookout
				local flag = not lookout
				if not flag then
					local time_ = lookout.time
					flag = tick() - time_ > 10
				end
				if flag then
					local response = arg:InvokeServer("GetProgress")
					lookout = { time = tick(), progress = type(response) == "table" and response or nil }
					HiddenEvent.lookout = lookout
				end
				local progress = lookout.progress
				if not progress then
					return "Waiting for Experienced Captain", true
				end
				if progress.Unlocked then
					local experiencedCaptain = workspace.NPCs:FindFirstChild("Experienced Captain")
					if experiencedCaptain and HiddenSettle(experiencedCaptain:GetPivot().Position + Vector3.new(0, 1.5, 4), 10) then
						HiddenEvent.lookout = nil
						return RunHiddenLookout(arg)
					end
					return "Go to the Experienced Captain for lookout duty"
				end
				if (progress.SecondsRemaining or 0) > 0 then
					local time_ = lookout.time
					local n = progress.SecondsRemaining - tick() - time_
					if n > 300 then
						HiddenEvent.retryOverride = HiddenEvent.retryOverride or {}
						HiddenEvent.retryOverride.Lookout = n - 60
					end
					return "Captain needs time (" .. FormatMagnetTime(math.max(0, n)) .. ")", n > 300
				end
				local experiencedCaptain = workspace.NPCs:FindFirstChild("Experienced Captain")
				if experiencedCaptain and HiddenSettle(experiencedCaptain:GetPivot().Position + Vector3.new(0, 1.5, 4), 10) then
					arg:InvokeServer("AdvanceIntroduction")
					HiddenEvent.lookout = nil
					task.wait(1)
				end
				return "Talk to Experienced Captain (" .. (progress.IntroVisits or 0) .. "/3)"
			end,
		}
		tbl9[34] = {
			Island = "Middle Town",
			Name = "X Marks The Spot",
			Run = function(arg)
				local v11 = GetHiddenState("X Marks The Spot", function(arg2, arg3, stage, arg4, arg5, arg6, arg7)
					if arg3 == "State" then
						arg2.stage = stage
						arg2.target = typeof(arg4) == "CFrame" and arg4.Position or nil
						arg2.piece = typeof(arg7) == "CFrame" and arg7.Position or nil
					elseif arg3 == "Setup" or arg3 == "MapDropped" then
						stage = arg3 == "Setup" and stage or arg4
						arg2.pickup = typeof(stage) == "CFrame" and stage.Position or arg2.pickup
					end
				end)
				local flag = not v11.stage
				if not flag then
					flag = tick() - (v11.initialized or 0) > 60
				end
				if flag then
					v11.initialized = tick()
					arg:FireServer("Initialize")
					task.wait(1.5)
					return "Read treasure map state"
				end
				if v11.stage == "Tree" then
					local v12 = FindTaggedPartIn(workspace.Map:FindFirstChild("Town"))
					if v12 then
						HitHiddenPart(v12)
					end
					return "Shake the tree for the map"
				end
				if v11.stage == "Pickup" and v11.pickup then
					if HiddenSettle(v11.pickup + Vector3.new(0, 2, 0), 6) then
						arg:FireServer("PickupMap")
						task.wait(1.5)
					end
					return "Pick up Treasure Map"
				end
				if v11.stage == "Map" and v11.piece then
					if HiddenSettle(v11.piece + Vector3.new(0, 2, 0), 6) then
						arg:FireServer("CollectCheckpoint")
						task.wait(1.5)
					end
					return "Collect broken map piece"
				end
				if v11.stage == "Dig" and v11.target then
					local v12 = FindTaggedPartNear(v11.target, 4)
					if v12 then
						HitHiddenPart(v12)
					else
						HiddenGoTo(v11.target + Vector3.new(0, 3, 5), 6)
					end
					return "Dig at the X"
				end
				if v11.stage == "Chest" then
					local persistentParts = workspace._WorldOrigin:FindFirstChild("PersistentParts")
					persistentParts = persistentParts and persistentParts:FindFirstChild("Buried Treasure")
					local openPrompt = persistentParts and persistentParts:FindFirstChild("OpenPrompt", true)
					if openPrompt and HiddenSettle(openPrompt.Parent.Position + Vector3.new(0, 2, 3), 6) then
						fireproximityprompt(openPrompt)
						task.wait(1.5)
					end
					return "Open Buried Treasure"
				end
				if v11.stage == "Enemies" then
					local v12 = FindHiddenEnemy({ "Desert Skeleton" }, v11.target or localPlayer.Character:GetPivot().Position, 300)
					if v12 then
						KillHiddenEnemy(v12)
					end
					return "Defeat treasure guards"
				end
				return "Waiting for treasure", true
			end,
		}
		tbl9[35] = {
			Island = "Pirate Village",
			Name = "Windmill Maintenance",
			Run = function()
				local windmillRig = workspace.Map.Pirate:FindFirstChild("WindmillRig")
				windmillRig = windmillRig and windmillRig:FindFirstChild("Windmill_rig")
				if not windmillRig then
					return "Waiting for windmill", true
				end
				if not EquipHiddenWeapon("Sword") then
					return "Need a sword to cut the ropes", true
				end
				if not HiddenEvent.windmill then
					HiddenEvent.windmill = { cut = {} }
					HiddenEvent.windmill.connection = ListenHiddenMoment("Windmill Maintenance", function(arg, arg2)
						if arg == "RopeCut" then
							HiddenEvent.windmill.cut[arg2] = true
						end
					end)
				end
				for i_ = 1, 5 do
					local v11 = windmillRig:FindFirstChild("Rope" .. i_ .. "A")
					if v11 and not HiddenEvent.windmill.cut["Rope" .. i_] and v11.Transparency < 1 then
						if localPlayer:DistanceFromCharacter(v11.Position) > 12 then
							HiddenMove(v11.CFrame * CFrame.new(0, 0, 5))
						elseif os.clock() - (HiddenEvent.lastHit or 0) >= 0.6 then
							HiddenEvent.lastHit = os.clock()
							HiddenModules.RegisterAttack:FireServer(0.3)
							HiddenModules.RegisterHit:FireServer(v11)
						end
						return "Cut windmill rope " .. i_ .. "/5"
					end
				end
				return "Waiting for windmill to spin", true
			end,
		}
		tbl9[36] = {
			Island = "Jungle",
			Name = "Zipline Repair",
			Run = function(arg)
				local zipline = HiddenEvent.zipline
				local flag = not zipline
				if not flag then
					local time_ = zipline.time
					flag = tick() - time_ > 30
				end
				if flag then
					local v11 = nil
					v11 = ListenHiddenMoment("Zipline Repair", function(arg2, arg3, arg4, arg5, arg6, arg7, arg8)
						if arg2 == "Setup" and typeof(arg3) == "CFrame" then
							HiddenEvent.zipline = { time = tick(), pickup = arg3.Position, target = arg7, source = arg8 }
							v11:Disconnect()
						end
					end)
					arg:FireServer("Initialize")
					task.wait(2)
					if v11.Connected then
						v11:Disconnect()
					end
					return "Locate grappling hook"
				end
				local character = localPlayer.Character
				local grapplingHook = character:FindFirstChild("Grappling Hook") or localPlayer.Backpack:FindFirstChild("Grappling Hook")
				if not grapplingHook then
					if HiddenSettle(zipline.pickup + Vector3.new(0, 2, 0), 6) then
						arg:FireServer("PickupTool")
						task.wait(1.5)
					end
					return "Pick up grappling hook"
				end
				if HiddenSettle(zipline.source + Vector3.new(0, 4, 0), 6) then
					if grapplingHook.Parent ~= character then
						character.Humanoid:EquipTool(grapplingHook)
						task.wait(0.5)
					end
					local position = character.HumanoidRootPart.Position
					local target = zipline.target
					local v11 = require(ReplicatedStorage.Util.Trajectory).getArcAim(position, target)
					arg:InvokeServer("Throw", "Grappling Hook", v11)
					HiddenEvent.checked = 0
					task.wait(2)
				end
				return "Throw hook to the zipline"
			end,
		}
		tbl9[37] = {
			Island = "Desert",
			Name = "Archaeologist's Tablet",
			Run = function()
				local archaeologistSTablet = workspace:FindFirstChild("Archaeologist's Tablet")
				if not archaeologistSTablet then
					return "Waiting for tablet", true
				end
				for _, child in ipairs(archaeologistSTablet.Pillars:GetChildren()) do
					local attribute = child:GetAttribute("NumHits") or 0
					if attribute < 3 then
						HitHiddenPart(child:FindFirstChild("SandLayer" .. attribute + 1) or child.SandLayer3)
						return "Clear sand " .. child.Name .. " (" .. attribute .. "/3)"
					end
				end
				return "Waiting for completion", true
			end,
		}
		tbl9[38] = {
			Island = "Desert",
			Name = "Rescue Hasan",
			RetryDelay = 600,
			Run = function(arg)
				local hasan = workspace.NPCs:FindFirstChild("Hasan")
				local position = hasan and hasan:GetPivot().Position or Vector3.new(1308, 23, 4492)
				if (arg.Progress or 0) >= 1 then
					hasan = hasan and HiddenSettle(position + Vector3.new(0, 1.5, 4), 10)
					if hasan then
						arg:FireServer("Interact")
						HiddenEvent.checked = 0
						task.wait(1.5)
					end
					return "Talk to Hasan"
				end
				local v11 = FindHiddenEnemy({ "Desert Skeleton" }, Vector3.new(1300, 15, 4460), 250)
				if v11 then
					HiddenEvent.farmHeight = 25
					KillHiddenEnemy(v11)
					HiddenEvent.farmHeight = nil
					HiddenEvent.hasanTries = 0
					HiddenEvent.waveStarted = tick()
					return "Kill Desert Skeleton"
				end
				local rescueHasan = workspace:FindFirstChild("Rescue Hasan")
				rescueHasan = rescueHasan and rescueHasan:FindFirstChild("CutsceneTrigger")
				if not rescueHasan then
					return "Waiting for the pyramid scene", true
				end
				if tick() - (HiddenEvent.hasanHelped or 0) < 90 then
					HiddenEvent.stallGrace = tick() + 20
					return "Waiting for Hasan's skeletons to come out of the coffins"
				end
				local flag = (HiddenEvent.hasanTries or 0) >= 2
				local flag2
				if flag then
					flag2 = (HiddenEvent.hasanTries or 0) < 4
				else
					flag2 = flag
				end
				if flag2 and hasan then
					if HiddenSettle(position + Vector3.new(0, 1.5, 4), 10) then
						arg:FireServer("Interact")
						HiddenEvent.checked = 0
						HiddenEvent.hasanTries = (HiddenEvent.hasanTries or 0) + 1
						task.wait(1.5)
					end
					return "Talk to Hasan to claim the reward"
				end
				if (HiddenEvent.hasanTries or 0) >= 4 then
					HiddenEvent.hasanTries = 0
					HiddenEvent.skipped["Rescue Hasan"] = tick() + 600
					HiddenEvent.waiting["Rescue Hasan"] = "Hasan's intro did not start"
					HiddenEvent.current = nil
					return "Hasan's intro did not start, trying again later", true
				end
				if not HiddenEvent.hasanEntering then
					if not HiddenSettle(rescueHasan.Position + Vector3.new(0, 5, 38), 8) then
						return "Go to the pyramid entrance"
					end
					HiddenRelease()
					StopTweenNow()
					task.wait(1.5)
					HiddenEvent.hasanEntering = tick()
					localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(rescueHasan.Position + Vector3.new(0, 4, 0))
				end
				HiddenEvent.stallGrace = tick() + 30
				local v12 = RunHiddenDialogue({ "Help Hasan" }, 14)
				HiddenEvent.hasanEntering = nil
				if v12 then
					HiddenEvent.hasanHelped = tick()
					HiddenEvent.hasanTries = 0
					return "Help Hasan"
				end
				HiddenEvent.hasanTries = (HiddenEvent.hasanTries or 0) + 1
				return "Walk into the pyramid again"
			end,
		}
		tbl9[39] = {
			Island = "Desert",
			Name = "Prickly Harvest",
			Requires = "Sea1/Desert/Rescue Hasan",
			RetryDelay = 900,
			Run = function(arg)
				local desertMerchant = workspace.NPCs:FindFirstChild("Desert Merchant")
				local flag = arg:InvokeServer("TurnInReady") == true
				if flag or not HiddenEvent.cactusStarted then
					if desertMerchant and HiddenSettle(desertMerchant:GetPivot().Position + Vector3.new(0, 1.5, 4), 10) then
						local response = arg:InvokeServer("Interact")
						HiddenEvent.cactusStarted = response == "StartQuest" or response == "InProgress"
						if response == "Unavailable" then
							return "Cacti not blooming yet", true
						end
					end
					return flag and "Turn in Cactus Petals" or "Talk to Desert Merchant"
				end
				local huge = math.huge
				local v11 = nil
				for _, child in ipairs(workspace.Map.Desert.Cacti:GetChildren()) do
					local trunk = child:FindFirstChild("Trunk")
					if trunk and trunk:HasTag("M1HitRegistry") then
						local v12 = localPlayer:DistanceFromCharacter(trunk.Position)
						if v12 < huge then
							huge = v12
							v11 = trunk
						end
					end
				end
				if v11 then
					HitHiddenPart(v11)
					return "Harvest cactus"
				end
				return "Waiting for cacti", true
			end,
		}
		HiddenQuests = tbl9
	end
	HiddenAnnouncements = {
		{ "pirate sails", "Battle Plans" },
		{ "drilling", "Magma Ore Extraction" },
		{ "bananas", "Banana Tree" },
		{ "curious smell", "Chef's Kiss" },
		{ "rumbling echoes", "One Last Eruption" },
		{ "dark energy", "Frozen Defense" },
		{ "alarm has sounded", "Fortress Under Fire" },
		{ "bell shimmers", "Echoes Through the Clouds" },
		{ "skyland castle", "Unexpected Guest" },
		{ "sewer", "Sewer Gangs" },
		{ "clouds", "The Clown's Jewels" },
		{ "cell", "Lever Jailbreak" },
		{ "tavern", "Tavern Brawl" },
		{ "snow heavily", "Snowman" },
		{ "stands are filling", "Crowd Favorite" },
		{ "crowd wants a show", "Crowd Favorite" },
		{ "storm brews", "The Tyrant Awakens" },
		{ "invaded skylands", "Unexpected Guest" },
		{ "water is stirring", "Pearl of the Deep" },
		{ "fishman lord has risen", "Pearl of the Deep" },
		{ "junkyard", "Fountain Wire Repair" },
		{ "magnetized", "Fountain Wire Repair" },
		{ "military weaponry", "Fortress Under Fire" },
		{ "loud drilling", "Magma Ore Extraction" },
		{ "overflowing with bananas", "Banana Tree" },
		{ "pirate sails", "Battle Plans" },
		{ "fleet will be", "Battle Plans" },
		{ "lookouts have spotted", "Battle Plans" },
		{ "roar of excitement", "Crowd Favorite" },
		{ "light of a full moon", "Sewer Gangs" },
		{ "secret cloud", "The Clown's Jewels" },
		{ "skylands castle", "Unexpected Guest" },
	}
	HiddenAnnounceDriven = {}
	for _, v6 in ipairs(HiddenAnnouncements) do
		HiddenAnnounceDriven[v6[2]] = true
	end
	HiddenRemoteChecks = {
		["Crowd Favorite"] = function()
			return workspace:FindFirstChild("Ring") ~= nil
		end,
		["Archaeologist's Tablet"] = function()
			return workspace:FindFirstChild("Archaeologist's Tablet") ~= nil
		end,
		["Breaking the Ice"] = function()
			local iceberg = workspace:FindFirstChild("Iceberg")
			return iceberg ~= nil and iceberg:FindFirstChild("IceRock") ~= nil
		end,
		["Rescue Hasan"] = function()
			local rescueHasan = workspace:FindFirstChild("Rescue Hasan")
			return rescueHasan ~= nil and rescueHasan:FindFirstChild("CutsceneTrigger") ~= nil
		end,
		["Battle Plans"] = function()
			local v6 = GetHiddenIsland("Marine Fortress")
			return v6 ~= nil and #ListHiddenRaidShips(v6.World.Position) > 0
		end,
	}
	for _, v6 in ipairs(HiddenQuests) do
		if v6.BossNames and not HiddenRemoteChecks[v6.Name] then
			local bossNames = v6.BossNames
			HiddenRemoteChecks[v6.Name] = function()
				return FindAwakenedBoss(nil, bossNames) ~= nil
			end
		end
	end
	SweepHiddenRemote = function(arg)
		if tick() - (HiddenEvent.remoteSweep or 0) < 5 then
			return
		end
		HiddenEvent.remoteSweep = tick()
		HiddenEvent.remoteSeen = HiddenEvent.remoteSeen or {}
		for _, v6 in ipairs(HiddenQuests) do
			local v7 = HiddenRemoteChecks[v6.Name]
			if v7 and arg["Sea1/" .. v6.Island .. "/" .. v6.Name] ~= true then
				local ok, result = pcall(v7)
				if ok and result then
					if not HiddenEvent.remoteSeen[v6.Name] then
						HiddenEvent.remoteSeen[v6.Name] = true
						HiddenEvent.skipped[v6.Name] = nil
						HiddenEvent.announced = HiddenEvent.announced or {}
						HiddenEvent.announced[v6.Name] = tick()
						HiddenNotify(v6.Name .. " is up (seen from afar), heading there", v6.Name .. "remote", "found")
					end
				else
					HiddenEvent.remoteSeen[v6.Name] = nil
				end
			end
		end
	end
	HiddenPresenceQuests = {
		["Battle Plans"] = "Marine Fortress",
		["Magma Ore Extraction"] = "Magma Village",
		["Crowd Favorite"] = "Colosseum",
		["Unexpected Guest"] = "Sky",
		["The Clown's Jewels"] = "Sky",
		Snowman = "Frozen Village",
		["Prickly Harvest"] = "Desert",
		["The Thieving Monkey"] = "Jungle",
		["Tavern Brawl"] = "Pirate Village",
		["Sewer Gangs"] = "Fountain",
	}
	NearestHiddenSpawn = function(arg)
		local playerSpawns = workspace._WorldOrigin:FindFirstChild("PlayerSpawns")
		local v6, v7, v8 = ipairs(playerSpawns and playerSpawns:GetDescendants() or {})
		local v9 = nil
		local v10 = nil
		for _, v11 in pairs(v6, v7, v8) do
			if v11:IsA("BasePart") then
				local magnitude = (v11.Position - arg).Magnitude
				if not v9 or magnitude < v9 then
					v9 = magnitude
					v10 = v11
				end
			end
		end
		return v10 and v10.Position + Vector3.new(0, 4, 0), v9
	end
	PickHiddenParkSpot = function(arg)
		local tbl9 = {}
		for _, v6 in ipairs(HiddenQuests) do
			local island = HiddenPresenceQuests[v6.Name] and v6.Island
			if island and arg["Sea1/" .. v6.Island .. "/" .. v6.Name] ~= true and (not v6.Requires or arg[v6.Requires] == true) and not table.find(tbl9, island) then
				table.insert(tbl9, island)
			end
		end
		local park = HiddenEvent.park
		local flag
		if park then
			flag = not table.find(tbl9, park.island)
			if not flag then
				local since = park.since
				flag = tick() - since > 900
			end
		else
			flag = park
		end
		if flag then
			local n = (table.find(tbl9, park.island) or 0) % math.max(#tbl9, 1) + 1
			park = tbl9[n] and { island = tbl9[n], since = tick() } or nil
		elseif not park and #tbl9 > 0 then
			park = { island = tbl9[1], since = tick() }
		end
		HiddenEvent.park = park
		if park then
			local v6 = GetHiddenIsland(park.island)
			if v6 then
				local v7, v8 = NearestHiddenSpawn(v6.World.Position)
				if v7 and v8 < 2500 then
					return v7
				end
				return v6.TeleportPoints[1].Position + Vector3.new(0, 4, 0)
			end
		end
		return NearestHiddenSpawn(localPlayer.Character:GetPivot().Position) or Vector3.new(-826, 30, 1613)
	end
	HiddenSkipFile = "Vxeze Hub/hidden_skip.json"
	SaveHiddenSkip = function()
		if type(writefile) ~= "function" then
			return
		end
		local tbl9 = { user = localPlayer.UserId, skips = {} }
		for k, v6 in pairs(HiddenEvent.skipped) do
			if type(k) == "string" and not k:find("^Reward:") and v6 > tick() then
				local floor = math.floor
				tbl9.skips[k] = os.time() + floor(v6 - tick())
			end
		end
		pcall(function()
			writefile(HiddenSkipFile, game:GetService("HttpService"):JSONEncode(tbl9))
		end)
	end
	LoadHiddenSkip = function()
		if HiddenEvent.skipLoaded then
			return
		end
		HiddenEvent.skipLoaded = true
		pcall(function()
			if type(isfile) == "function" and isfile(HiddenSkipFile) then
				local data = game:GetService("HttpService"):JSONDecode(readfile(HiddenSkipFile))
				if data.user == localPlayer.UserId then
					local v6 = pairs
					local skips = data.skips or {}
					for k, skip in v6(skips) do
						local n = skip - os.time()
						if n > 0 and not HiddenEvent.skipped[k] then
							HiddenEvent.skipped[k] = tick() + n
						end
					end
				end
			end
		end)
	end
	HiddenRetryDelay = function(arg)
		local retryOverride = HiddenEvent.retryOverride and HiddenEvent.retryOverride[arg.Name]
		if retryOverride then
			HiddenEvent.retryOverride[arg.Name] = nil
			return math.max(retryOverride, 120)
		end
		local retryDelay = arg.RetryDelay or 420
		if HiddenAnnounceDriven[arg.Name] then
			return math.max(retryDelay, 3600)
		end
		return retryDelay
	end
	OnHiddenAnnouncement = function(arg)
		local v6 = string.lower(tostring(arg))
		for _, v7 in ipairs(HiddenAnnouncements) do
			if string.find(v6, v7[1], 1, true) then
				HiddenEvent.announced = HiddenEvent.announced or {}
				HiddenEvent.announced[v7[2]] = tick()
				HiddenEvent.skipped[v7[2]] = nil
			end
		end
	end
	WatchHiddenAnnouncements = function()
		if HiddenEvent.watching then
			return
		end
		HiddenEvent.watching = true
		HiddenEvent.momentEvent = {}
		ReplicatedStorage.Remotes.BonusMomentsRemoteEvent.OnClientEvent:Connect(function(arg)
			HiddenEvent.momentEvent[tostring(arg)] = tick()
		end)
		local notifications = localPlayer.PlayerGui:WaitForChild("Notifications", 10)
		if notifications then
			notifications.DescendantAdded:Connect(function(descendant)
				if descendant:IsA("TextLabel") then
					task.wait(0.1)
					OnHiddenAnnouncement(descendant.Text)
				end
			end)
		end
		pcall(function()
			game:GetService("TextChatService").MessageReceived:Connect(function(arg)
				if not arg.TextSource then
					OnHiddenAnnouncement(arg.Text)
				end
			end)
		end)
	end
	CheckHiddenStall = function()
		local current = HiddenEvent.current
		local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
		if not current or not humanoidRootPart then
			HiddenEvent.stall = nil
			return
		end
		local stall = HiddenEvent.stall
		local position = humanoidRootPart.Position
		local parent = not stall or stall.quest ~= current or stall.step ~= HiddenEvent.step or (position - stall.position).Magnitude > 25 or HiddenEvent.fighting and HiddenEvent.fighting.Parent
		if not parent then
			parent = tick() < (HiddenEvent.stallGrace or 0)
		end
		local flag
		if parent then
			flag = parent
		else
			flag = tick() - (HiddenEvent.momentEvent and HiddenEvent.momentEvent[current] or 0) < 20
		end
		local flag2
		if flag then
			flag2 = flag
		else
			flag2 = tick() - (HiddenEvent.announced and HiddenEvent.announced[current] or 0) < 420
		end
		if flag2 then
			HiddenEvent.stall = { quest = current, step = HiddenEvent.step, position = position, time = tick() }
			return
		end
		if os.date("!*t").min < 8 and string.find(tostring(HiddenEvent.step), "awaken", 1, true) then
			return
		end
		local time_ = stall.time
		if tick() - time_ < 60 then
			return
		end
		HiddenEvent.stall = nil
		HiddenEvent.skipped[current] = tick() + 120
		HiddenEvent.current = nil
		HiddenEvent.arrived = nil
		HiddenEvent.islandArrived = nil
		HiddenEvent.waitingSince = nil
		LeaveHiddenCannon()
		pcall(require(ReplicatedStorage.DialogueController).close)
		HiddenNotify(current .. " got stuck on \"" .. tostring(stall.step) .. "\", trying another quest", current .. "stall", "warning")
	end
	AutoHiddenEvent = function()
		WatchHiddenAnnouncements()
		LoadHiddenSkip()
		local v6 = GetHiddenProgress()
		SweepHiddenRemote(v6)
		if ClaimHiddenReward() then
			return
		end
		local v7 = GetHiddenRaidHint()
		local flag = v7.State == "Arming" or v7.State == "Armed" or v7.State == "Triggered"
		if not flag then
			flag = (tonumber(v7.Seconds) or math.huge) < 300
		end
		local flag2 = v7.State ~= "Triggered"
		if flag2 then
			flag2 = (tonumber(v7.Seconds) or 0) > 180
		end
		local tbl9 = {}
		local tbl10 = {}
		local tbl11 = {}
		for k, v8 in pairs(v6) do
			local flag3 = v8 == true and string.match(k, "^Sea1/([^/]+)/")
			if flag3 then
				tbl11[flag3] = (tbl11[flag3] or 0) + 1
			end
		end
		for _, v8 in ipairs(HiddenQuests) do
			local active = GetHiddenMoment(v8.Name)
			local flag3 = v8.Name == "Rescue Hasan" and active
			if flag3 then
				flag3 = tick() - (HiddenEvent.hasanHelped or 0) < 150
			end
			if flag3 then
				tbl10[v8] = -2
				HiddenEvent.skipped[v8.Name] = nil
			else
				local hintIsland = v8.HintIsland
				if hintIsland then
					active = active and active.Active
					if active then
						local name_ = v8.Name
						hintIsland = not GetHiddenBossHour().checked[name_]
					else
						hintIsland = active
					end
					hintIsland = hintIsland or flag and not flag2 and IsHiddenBossHinted(v7, v8.HintIsland, v8.BossNames)
				end
				if hintIsland then
					tbl10[v8] = -1
					HiddenEvent.skipped[v8.Name] = nil
				elseif tick() - ((HiddenEvent.announced or {})[v8.Name] or 0) < 600 then
					tbl10[v8] = -0.5
				elseif v8.Name == HiddenEvent.current then
					tbl10[v8] = 0
				else
					local n = GetHiddenIsland(v8.Island)
					n = n and localPlayer:DistanceFromCharacter(n.World.Position) or 1000000
					if v8.Island == HiddenEvent.currentIsland then
						n = n * (0.0001)
					end
					tbl10[v8] = 1 + math.max(n - (tbl11[v8.Island] or 0) * 4000, 0)
				end
			end
			table.insert(tbl9, v8)
		end
		if HiddenEvent.current then
			for _, q in ipairs(HiddenQuests) do
				if q.Name == HiddenEvent.current and tbl10[q] and v6["Sea1/" .. q.Island .. "/" .. q.Name] ~= true and GetHiddenMoment(q.Name) then
					tbl10[q] = math.min(tbl10[q], -3)
				end
			end
		end
		table.sort(tbl9, function(arg, arg2)
			return tbl10[arg] < tbl10[arg2]
		end)
		HiddenEvent.waiting = HiddenEvent.waiting or {}
		local n = 0
		for _, v8 in ipairs(tbl9) do repeat
			local str2 = "Sea1/" .. v8.Island .. "/" .. v8.Name
			if v6[str2] ~= true then
				n = n + (1)
			end
			local flag3 = v6[str2] ~= true and (not v8.Requires or v6[v8.Requires] == true)
			if flag3 then
				flag3 = tick() >= (HiddenEvent.skipped[v8.Name] or 0)
			end
			if flag3 then
				flag3 = not (tick() < (HiddenEvent.prepUntil or 0) and tbl10[v8] >= 1)
			end
			if flag3 then
				local v9 = GetHiddenMoment(v8.Name)
				local v10 = HiddenRemoteChecks[v8.Name]
				local flag4 = v10 and HiddenPresenceQuests[v8.Name] and not v8.HintIsland and not v9
				if flag4 then
					flag4 = tick() - ((HiddenEvent.announced or {})[v8.Name] or 0) > 900
				end
				if flag4 then
					local flag5 = v8.Name == "Rescue Hasan"
					if flag5 then
						flag5 = tick() - (HiddenEvent.hasanHelped or 0) < 150
					end
					flag4 = not flag5
				end
				local flag5 = true
				local awakenedBossQuests = nil
				if flag4 then
					local ok, result = pcall(v10)
					ok = ok and not result
					awakenedBossQuests = nil
					if ok then
						flag5 = false
						awakenedBossQuests = "not up yet (checked from afar)"
					end
				end
				if flag5 and v8.Precheck and (not v9 or v8.HintIsland and not v9.Active) then
					local okPc, pa, pb = pcall(v8.Precheck, v7)
					if okPc then flag5, awakenedBossQuests = pa, pb
					else flag5, awakenedBossQuests = false, "loi precheck: " .. string.sub(tostring(pa), 1, 60) end
				end
				if not flag5 then
					if HiddenEvent.waiting[v8.Name] ~= awakenedBossQuests then
						if v8.HintIsland then
							HiddenNotify("Awakened boss quests: " .. awakenedBossQuests, "bosshint", "found")
						else
							HiddenNotify(v8.Name .. ": " .. awakenedBossQuests, v8.Name .. awakenedBossQuests)
						end
					end
					HiddenEvent.waiting[v8.Name] = awakenedBossQuests
					HiddenEvent.skipped[v8.Name] = tick() + 30
					break
				end
				if HiddenEvent.current ~= v8.Name then
					HiddenEvent.current = v8.Name
					HiddenEvent.currentIsland = v8.Island
					HiddenEvent.waitingSince = nil
					HiddenEvent.arrived = nil
					HiddenEvent.islandArrived = nil
					HiddenNotify("Start " .. v8.Name .. " (" .. v8.Island .. ")", v8.Name, "start")
				end
				HiddenEvent.idleSince = nil
				local flag6 = not v9
				if flag6 and v8.BossNames then
					for _, child in ipairs(workspace.Enemies:GetChildren()) do
						if child:GetAttribute("BossIndicatorAwakened") and IsHiddenTarget(child) then
							for _, bossName in ipairs(v8.BossNames) do
								if string.find(child.Name, bossName, 1, true) and localPlayer:DistanceFromCharacter(child:GetPivot().Position) < 2500 then
									SetHiddenStep("Defeat the awakened " .. child.Name)
									KillHiddenEnemy(child)
									HiddenEvent.checked = 0
									return
								end
							end
						end
					end
				end
				if flag6 and v8.NoMoment then
					local okNm, v11 = pcall(v8.NoMoment)
					if not okNm then
						print("[SecretQuest]", v8.Name, tostring(v11))
						SetHiddenStep(v8.Name .. " loi -> chuyen quest khac")
						HiddenEvent.skipped[v8.Name] = tick() + 300
						HiddenEvent.current = nil
						return
					end
					if v11 then
						SetHiddenStep(v11)
						return
					end
				end
				if flag6 then
					if HiddenGoToIsland(v8.Island) then
						HiddenEvent.islandArrived = HiddenEvent.islandArrived or tick()
						local islandArrived = HiddenEvent.islandArrived
						if tick() - islandArrived > 8 then
							HiddenEvent.islandArrived = nil
							if v8.HintIsland then
								local name_ = v8.Name
								GetHiddenBossHour().checked[name_] = true
							end
							HiddenEvent.skipped[v8.Name] = math.max(HiddenEvent.skipped[v8.Name] or 0, tick() + HiddenRetryDelay(v8))
							SaveHiddenSkip()
							HiddenEvent.waiting[v8.Name] = v8.Name .. " is not happening on " .. v8.Island
							HiddenEvent.current = nil
							HiddenNotify(HiddenEvent.waiting[v8.Name] .. " yet, checking again later", v8.Name .. "notloaded", "warning")
						end
					else
						HiddenEvent.islandArrived = nil
					end
					return
				end
				HiddenEvent.islandArrived = nil
				local okRun, v11, v12 = pcall(v8.Run, v9)
				if not okRun then
					print("[SecretQuest]", v8.Name, tostring(v11))
					SetHiddenStep(v8.Name .. " loi -> chuyen quest khac")
					HiddenEvent.skipped[v8.Name] = tick() + 300
					HiddenEvent.current = nil
					return
				end
				SetHiddenStep(v11 or "Working")
				if v12 then
					HiddenEvent.waitingSince = HiddenEvent.waitingSince or tick()
					local announced = HiddenEvent.announced and HiddenEvent.announced[v8.Name]
					local waitingSince = HiddenEvent.waitingSince
					local n3 = tick() - waitingSince
					announced = announced and tick() - announced < 420
					if announced then
						announced = v9 and v9.Active and 420 or 60
					end
					if (announced or 6) < n3 then
						HiddenEvent.waiting[v8.Name] = v11
						HiddenEvent.skipped[v8.Name] = math.max(HiddenEvent.skipped[v8.Name] or 0, tick() + HiddenRetryDelay(v8))
						SaveHiddenSkip()
						HiddenEvent.current = nil
						local name_ = v8.Name
						HiddenNotify(v8.Name .. ": " .. tostring(v11) .. ", switching to another quest", name_ .. tostring(v11), "warning")
					end
				else
					HiddenEvent.waiting[v8.Name] = nil
					HiddenEvent.waitingSince = nil
				end
				return
			end
		 until true end
		HiddenEvent.current = nil
		if n == 0 then
			SetHiddenStep("All 39 secrets are complete")
			SaveSettings("Auto Secret Quest", false)
			if getgenv().ToggleSecretQuest and getgenv().ToggleSecretQuest.SetStage then
				getgenv().ToggleSecretQuest:SetStage(false)
			end
			HiddenNotify("All 39 secret quests are done, turning off", "secretalldone", "success")
			return
		end
		HiddenEvent.idleSince = HiddenEvent.idleSince or tick()
		if tick() - (HiddenEvent.idleNotified or 0) > 300 then
			HiddenEvent.idleNotified = tick()
			HiddenNotify("No secret quest is available right now (" .. n .. " left), checking again soon", "idle", "warning")
		end
		local tbl12 = {}
		for k in pairs(HiddenEvent.waiting) do
			local str2 = nil
			for _, v8 in ipairs(HiddenQuests) do
				if v8.Name == k then
					str2 = "Sea1/" .. v8.Island .. "/" .. v8.Name
				end
			end
			if str2 and v6[str2] ~= true then
				table.insert(tbl12, k)
			end
		end
		local v8 = nil
		for _, v9 in pairs(HiddenEvent.skipped) do
			if v9 > tick() and (not v8 or v9 < v8) then
				v8 = v9
			end
		end
		if PrepareHiddenChef(v6) then
			return
		end
		local min = os.date("!*t").min
		local flag3 = SQSettings["Hidden Hop Dead Hour"] ~= false and min >= 50 and min <= 58
		if flag3 then
			flag3 = tick() - (HiddenEvent.hopAt or 0) > 100
		end
		if flag3 and not IsHiddenHourUseful(v6) then
			HiddenEvent.hopAt = tick()
			if HopHiddenServer() then
				SetHiddenStep("Next awakened boss is not needed here, switching server")
				return
			end
		end
		local park = HiddenEvent.park
		local flag4 = SQSettings["Hidden Hop Dead Hour"] ~= false and park
		local flag5
		if flag4 then
			flag5 = tick() - (HiddenEvent.idleSince or tick()) > 1200
		else
			flag5 = flag4
		end
		flag5 = flag5 and min >= 5 and min < 45
		if flag5 then
			flag5 = tick() - (HiddenEvent.hopAt or 0) > 1200
		end
		if flag5 then
			HiddenEvent.hopAt = tick()
			if HopHiddenServer() then
				SetHiddenStep("Nothing triggered on " .. park.island .. " for 20 min, switching server")
				return
			end
		end
		local farmedIdle = false
		if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
			local okM, mob = pcall(function()
				local best, bd
				for _, e in ipairs(workspace.Enemies:GetChildren()) do
					local eh, er = e:FindFirstChild("Humanoid"), e:FindFirstChild("HumanoidRootPart")
					if eh and er and eh.Health > 0 and not e:GetAttribute("BossIndicatorAwakened")
						and not (IsHiddenTarget and IsHiddenTarget(e)) then
						local d = localPlayer:DistanceFromCharacter(er.Position)
						if not bd or d < bd then best, bd = e, d end
					end
				end
				return best
			end)
			local mhrp = okM and mob and mob:FindFirstChild("HumanoidRootPart")
			local mhum = okM and mob and mob:FindFirstChild("Humanoid")
			if mhrp and mhum and mhum.Health > 0 and localPlayer:DistanceFromCharacter(mhrp.Position) < 1500 then
				HiddenRelease()
				SetHiddenStep("Waiting " .. n .. " quests - farm " .. tostring(mob.Name))
				pcall(CombatController.Attack, {mob.Name}, true, 1500)
				farmedIdle = true
			end
		end
		if farmedIdle then return end
		if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
			local v9 = PickHiddenParkSpot(v6)
			HiddenEvent.idlePark = v9
			if HiddenGoTo(v9, 60) then
				HiddenHold(CFrame.new(v9))
			end
		end
		SetHiddenStep("Waiting " .. n .. " quests" .. (v8 and " (next check in " .. math.ceil(v8 - tick()) .. "s)" or "") .. ": " .. table.concat(tbl12, ", "))
	end
        _G.__SQ_API = {
            HitChargedCloud = HitChargedCloud, GetChargedClouds = GetChargedClouds,
            HiddenRelease = HiddenRelease, GetHiddenMoment = GetHiddenMoment,
            HiddenGoToIsland = HiddenGoToIsland, HitHiddenPart = HitHiddenPart, EquipHiddenWeapon = EquipHiddenWeapon,
            GetHiddenQuests = function() return HiddenQuests end,
        }
    end
    function EnsureSQLoaded()
        if _G.__SQ_LOADED then return true end
        local ok, err = pcall(__LoadSecretQuest)
        if ok then _G.__SQ_LOADED = true else print("[SecretQuest] load lỗi:", err) end
        return ok
    end
    FunctionsHandler.SecretQuest:Register()
    local SQLoaded = false
    FunctionsHandler.SecretQuest:RegisterMethod("Refresh", function()
        if Config.Items.AutoSecretQuest == false then return nil end
        if Storage:Get("SecretQuestDone") then return nil end
        local lv = ScriptStorage.PlayerData.Level or 0
        if lv < (Config.Items.SecretQuestStartLevel or 2800) then return nil end
        if lv >= 3000 then return nil end
        return true
    end)
    FunctionsHandler.SecretQuest:RegisterMethod("Start", function()
        if SeaIndex ~= 1 then
            SetTask('MainTask', 'Secret Quest - Đang về Sea 1')
            SetTask('SubTask', 'TravelMain (script cần chạy lại sau khi teleport)')
            pcall(function() Remotes.CommF_:InvokeServer("TravelMain") end)
            task.wait(10)
            return
        end
        if not SQLoaded then
            SQLoaded = true
            if not EnsureSQLoaded() then SQLoaded = false; task.wait(3); return end
        end
        if not SQSettings["Auto Secret Quest"] then
            SQSettings["Auto Secret Quest"] = true
            pcall(function() Remotes.CommF_:InvokeServer("BuyHaki", "Geppo") end)
            if type(HiddenDialogueLoop) == "function" then task.spawn(HiddenDialogueLoop) end
        end
        local ok, err = pcall(AutoHiddenEvent)
        if not ok then
            HiddenEvent.errors = (HiddenEvent.errors or 0) + 1
            if HiddenEvent.errors % 20 == 1 then print("[SecretQuest]", err) end
            pcall(SetTask, 'SubTask', "Secret Quest lỗi: " .. tostring(err):sub(1, 90))
            task.wait(1)
        end
        pcall(function() if CheckHiddenStall then CheckHiddenStall() end end)
        local anchored = HiddenEvent.anchored
        if anchored and tick() - (HiddenEvent.holdTime or 0) > 0.6 and HiddenRelease then pcall(HiddenRelease) end
        pcall(function() GetHiddenProgress() end)
        SetTask('MainTask', string.format("Secret Quest %d/39", HiddenEvent.done or 0))
        SetTask('SubTask', tostring(HiddenEvent.current and (HiddenEvent.current .. " | ") or "") .. tostring(HiddenEvent.step or ""))
        if HiddenEvent.step == "All 39 secrets are complete" then
            Storage:Set("SecretQuestDone", true)
            pcall(function() Storage:Save() end)
        end
        local s = tostring(HiddenEvent.step or "")
        if s:find("^Waiting") or s:find(" stirs on ") or s == "Idle" then task.wait(0.6) else task.wait(0.15) end
    end)
    local EXP_CODES = {"SUB2GAMERROBOT_EXP1", "Sub2Fer999", "Enyu_is_Pro", "Magicbus", "JCWK", "Starcodeheo",
        "Bluxxy", "Axiore", "kittgaming", "TheGreatAce", "Sub2OfficialNoobie", "Sub2CaptainMaui",
        "StrawHatMaine", "Sub2Daigrock", "Sub2NoobMaster123", "TantaiGaming", "1lostadmin ", "LIGHTNINGABUSE"}
    task.spawn(function()
        while task.wait(5) do
            local ok = pcall(function()
                if _G.Stop then error("stop") end
                if (Config.Items or {}).AutoRedeemExp == false then return end
                if (ScriptStorage.PlayerData.Level or 0) <= 0 then error("chưa load") end
                local rem = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
                rem = rem and rem:FindFirstChild("Redeem")
                if not rem then return end
                for _, code in ipairs(EXP_CODES) do
                    local key = "ExpCode_" .. code
                    if not Storage:Get(key) then
                        local okc, res = pcall(function() return rem:InvokeServer(code) end)
                        if okc then
                            Storage:Set(key, true)
                            print("[RedeemExp]", code, tostring(res))
                        end
                        task.wait(1.5)
                    end
                end
                pcall(function() Storage:Save() end)
                _G.__ExpCodesDone = true
            end)
            if ok and (_G.__ExpCodesDone or (Config.Items or {}).AutoRedeemExp == false) then break end
        end
    end)
    while task.wait() do
        if Config.Configuration.HopWhenIdle and LastIdling and os.time() - LastIdling > 300.0 and not (V4Trial and V4Trial.state.busy) then
            SetTask('MainTask', "Rejoining due idle in 10 min!")
            task.wait(1)
            while task.wait(1) do AxiomHop() end
        end
        if not AnimationDelay or os.time() - AnimationDelay > 60 then
            AnimationDelay = os.time()
        end
        if ScriptStorage.PlayerData.Level and ScriptStorage.PlayerData.Level > 0 then
            local J, r = xpcall(RefreshTasksData, debug.traceback)
            if not J then
                print('[ Error ]', r)
                task.wait(1)
            end
        else
            task.wait(1)
            pcall(RefreshPlayerData)
        end
    end
end
hoangtuveu()
