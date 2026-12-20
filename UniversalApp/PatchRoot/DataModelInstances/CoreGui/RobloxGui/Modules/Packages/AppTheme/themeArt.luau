local _ = script:FindFirstAncestor("AppTheme").Parent
local config = {
	Classic_Light = {
		header = {
			image = "rbxasset://textures/ui/LuaApp/graphic/starburst_center_classic_light.png",
			gradientColor = Color3.fromHex("#CDECFF")
		}
	},
	Classic_Dark = {
		header = {
			image = "rbxasset://textures/ui/LuaApp/graphic/starburst_center_classic_dark.png",
			gradientColor = Color3.fromHex("#042349")
		}
	},
	Halloween2026_Light = {
		pageImage = "rbxasset://textures/ui/LuaApp/graphic/home_background_halloween2026.jpg"
	},
	Halloween2026_Dark = {
		pageImage = "rbxasset://textures/ui/LuaApp/graphic/home_background_halloween2026.jpg"
	}
}
local t = {}

return function(p1)
	-- upvalues: config (copy), t (copy)
	return config[`{p1.name}_{p1.colorMode}`] or t
end