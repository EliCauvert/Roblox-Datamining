local Parent = script:FindFirstAncestor("BuildExperience").Parent
local BuildModeLaunchModule = require(Parent.BuildExperiencePlaytestLaunch.BuildModeLaunch)
local FoundationModule = require(Parent.Foundation)
local ColorMode = FoundationModule.Enums.ColorMode

local function _(p1)
	-- upvalues: FoundationModule (copy)
	if p1 == nil then
		return nil
	end
	for _, value in FoundationModule.Enums.ThemeName do
		if value == p1 then
			return p1
		end
	end
	return nil
end

return function(p2)
	-- upvalues: BuildModeLaunchModule (copy), ColorMode (copy), FoundationModule (copy)
	local LaunchThemeName = BuildModeLaunchModule:getLaunchThemeName()
	local config = {
		colorMode = if (BuildModeLaunchModule:getLaunchSelectedTheme() or p2) == "light" then ColorMode.Light else ColorMode.Dark
	}
	local ThemeName = nil
	
	if LaunchThemeName == nil then
		ThemeName = nil
	else
		ThemeName = nil
		
		for _, value in FoundationModule.Enums.ThemeName do
			if value == LaunchThemeName then
				ThemeName = LaunchThemeName
				break
			end
		end
	end
	config.themeName = ThemeName
	
	return config
end