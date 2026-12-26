-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Config = {
	XSmall = "XSmall",
	Small = "Small",
	Medium = "Medium",
	Large = "Large",
	XLarge = "XLarge",
	X2Large = "X2Large",
	Landscape = "Landscape",
	Portrait = "Portrait"
}
local Map = {
	[Config.XSmall] = {
		minWidth = 320,
		maxWidth = 360,
		Key = Config.XSmall,
		size = Config.XSmall
	},
	[Config.Small] = {
		minWidth = 361,
		maxWidth = 600,
		Key = Config.Small,
		size = Config.Small
	},
	[Config.Medium] = {
		minWidth = 601,
		maxWidth = 1140,
		Key = Config.Medium,
		size = Config.Medium
	},
	[Config.Large] = {
		minWidth = 1141,
		maxWidth = 1520,
		Key = Config.Large,
		size = Config.Large
	},
	[Config.XLarge] = {
		minWidth = 1521,
		maxWidth = 1920,
		Key = Config.XLarge,
		size = Config.XLarge
	},
	[Config.X2Large] = {
		minWidth = 1920,
		maxWidth = 4096,
		Key = Config.X2Large,
		size = Config.X2Large
	}
}
local Map1 = {
	[Config.XSmall] = {
		maxWidth = 360,
		Key = Config.XSmall,
		size = Config.XSmall
	},
	[Config.Small] = { maxWidth = 600, Key = Config.Small, size = Config.Small },
	[Config.Medium] = {
		maxWidth = 1140,
		Key = Config.Medium,
		size = Config.Medium
	},
	[Config.Large] = { maxWidth = 1520, Key = Config.Large, size = Config.Large },
	[Config.XLarge] = {
		maxWidth = 1920,
		Key = Config.XLarge,
		size = Config.XLarge
	},
	[Config.X2Large] = {
		maxWidth = 4096,
		Key = Config.X2Large,
		size = Config.X2Large
	}
}
local Map2 = {
	[Config.XSmall] = {
		minHeight = 320,
		maxHeight = 360,
		Key = Config.XSmall,
		size = Config.XSmall
	},
	[Config.Small] = {
		minHeight = 361,
		maxHeight = 600,
		Key = Config.Small,
		size = Config.Small
	},
	[Config.Medium] = {
		minHeight = 601,
		maxHeight = 1140,
		Key = Config.Medium,
		size = Config.Medium
	},
	[Config.Large] = {
		minHeight = 1141,
		maxHeight = 1520,
		Key = Config.Large,
		size = Config.Large
	},
	[Config.XLarge] = {
		minHeight = 1521,
		maxHeight = 1920,
		Key = Config.XLarge,
		size = Config.XLarge
	},
	[Config.X2Large] = {
		minHeight = 1920,
		maxHeight = 4096,
		Key = Config.X2Large,
		size = Config.X2Large
	}
}
local Map3 = {
	[Config.XSmall] = {
		maxHeight = 360,
		Key = Config.XSmall,
		size = Config.XSmall
	},
	[Config.Small] = { maxHeight = 600, Key = Config.Small, size = Config.Small },
	[Config.Medium] = {
		maxHeight = 1140,
		Key = Config.Medium,
		size = Config.Medium
	},
	[Config.Large] = {
		maxHeight = 1520,
		Key = Config.Large,
		size = Config.Large
	},
	[Config.XLarge] = {
		maxHeight = 1920,
		Key = Config.XLarge,
		size = Config.XLarge
	},
	[Config.X2Large] = {
		maxHeight = 4096,
		Key = Config.X2Large,
		size = Config.X2Large
	}
}
local Orientation = {
	{ minRatio = 1, Key = Config.Landscape },
	{ minRatio = 0, Key = Config.Portrait }
}
local Default = {
	Map1[Config.XSmall], Map1[Config.Small], Map1[Config.Medium],
	Map1[Config.Large], Map1[Config.XLarge], Map1[Config.X2Large]
}
local List = {
	Map3[Config.XSmall], Map3[Config.Small], Map3[Config.Medium],
	Map3[Config.Large], Map3[Config.XLarge], Map3[Config.X2Large]
}
local KeyIndex = {}

for i, Value in Default do
	KeyIndex[Value.Key] = i
end
return {
	Enum = Config,
	sizes = Map1,
	sizesMinMax = Map,
	sizesY = Map3,
	sizesMinMaxY = Map2,
	rules = { default = Default, Y = List, Orientation = Orientation },
	keyIndex = KeyIndex,
	getMinWidthFor = function(p1)
		-- upvalues: Map (copy)
		local Entry = Map[p1]
		
		return if Entry == nil then 0 else Entry.minWidth
	end,
	getMinHeightFor = function(p1)
		-- upvalues: Map2 (copy)
		local Entry = Map2[p1]
		
		return if Entry == nil then 0 else Entry.minHeight
	end
}