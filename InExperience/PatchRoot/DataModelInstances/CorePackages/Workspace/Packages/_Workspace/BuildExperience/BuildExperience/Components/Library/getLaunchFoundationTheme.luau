-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local BuildModeLaunchModule = require(Parent.BuildExperiencePlaytestLaunch.BuildModeLaunch)
local FoundationModule = require(Parent.Foundation)
local ColorMode = FoundationModule.Enums.ColorMode

local function toThemeName(p1)
	-- upvalues: FoundationModule (copy)
	if p1 == nil then
		return nil
	end
	for _, Value in FoundationModule.Enums.ThemeName do
		if Value == p1 then
			return p1
		end
	end
	return nil
end

return function(p2)
	-- upvalues: BuildModeLaunchModule (copy), ColorMode (copy), FoundationModule (copy)
	local LaunchSelectedTheme = BuildModeLaunchModule:getLaunchSelectedTheme() or p2
	local LaunchThemeName = BuildModeLaunchModule:getLaunchThemeName()
	local Data = {
		colorMode = if LaunchSelectedTheme == "light" then ColorMode.Light else ColorMode.Dark
	}
	local ThemeName = nil
	
	if LaunchThemeName == nil then
		ThemeName = nil
	else
		ThemeName = nil
		
		for _, Value in FoundationModule.Enums.ThemeName do
			if Value == LaunchThemeName then
				ThemeName = LaunchThemeName
				break
			end
		end
	end
	Data.themeName = ThemeName
	
	return Data
end