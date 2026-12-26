-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local InputSizeModule = require(Foundation.Enums.InputSize)
local InputLabelSizeModule = require(Foundation.Enums.InputLabelSize)
local Map = {
	[InputSizeModule.Large] = InputLabelSizeModule.Large,
	[InputSizeModule.Medium] = InputLabelSizeModule.Medium,
	[InputSizeModule.Small] = InputLabelSizeModule.Small,
	[InputSizeModule.XSmall] = InputLabelSizeModule.XSmall
}

return function(p1)
	-- upvalues: Map (copy)
	return Map[p1]
end