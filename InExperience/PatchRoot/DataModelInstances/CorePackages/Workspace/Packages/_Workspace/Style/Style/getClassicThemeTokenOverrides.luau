-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local FoundationModule = require(script:FindFirstAncestor("Style").Parent.Foundation)
local ColorMode = FoundationModule.Enums.ColorMode
local ThemeName = FoundationModule.Enums.ThemeName
local Map = {
	["Color.ActionEmphasis.Background.Color3"] = Color3.fromHex("#137F1F"),
	["Color.ActionSoftEmphasis.Background.Color3"] = Color3.fromHex("#137F1F"),
	["Color.ActionSoftEmphasis.Foreground.Color3"] = Color3.fromHex("#E2F8E3")
}
local Map1 = {
	["Color.ActionEmphasis.Background.Color3"] = Color3.fromHex("#12891D"),
	["Color.ActionEmphasis.Foreground.Color3"] = Color3.fromHex("#FFFFFF"),
	["Color.ActionSoftEmphasis.Background.Color3"] = Color3.fromHex("#12891D"),
	["Color.ActionSoftEmphasis.Foreground.Color3"] = Color3.fromHex("#022708")
}

return function(Classic, Light)
	-- upvalues: ThemeName (copy), ColorMode (copy), Map1 (copy), Map (copy)
	return if Classic == ThemeName.Classic then if Light == ColorMode.Light then Map1 else Map else nil
end