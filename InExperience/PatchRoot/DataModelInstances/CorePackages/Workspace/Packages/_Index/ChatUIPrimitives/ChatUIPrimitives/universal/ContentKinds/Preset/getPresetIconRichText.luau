-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local FoundationModule = require(ChatUIPrimitives.Parent.Foundation)
local FormatInlineIconModule = require(ChatUIPrimitives.Utils.formatInlineIcon)
local IconName = FoundationModule.Enums.IconName

local function ceilToEven(A: number): number --[[ Line: 13 | Recovered 2 calls inlined by the compiler ]]
	return (math.max(0, math.ceil(A / 2) * 2))
end

local function getPresetIconSize(Scale: number): number --[[ Line: 18 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ceilToEven (copy)
	return ceilToEven(Scale * 3 / 4)
end

return function(A: number)
	-- upvalues: FormatInlineIconModule (copy), IconName (copy), ceilToEven (copy), getPresetIconSize (copy)
	return FormatInlineIconModule(IconName.LightningBolt, { weight = "700", size = tostring(getPresetIconSize(A)) })
end