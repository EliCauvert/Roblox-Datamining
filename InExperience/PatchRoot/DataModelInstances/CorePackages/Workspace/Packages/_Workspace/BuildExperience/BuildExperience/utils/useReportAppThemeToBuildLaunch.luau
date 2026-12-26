-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local BuildModeLaunchModule = require(Parent.BuildExperiencePlaytestLaunch.BuildModeLaunch)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)

return function(p1)
	-- upvalues: FoundationModule (copy), ReactModule (copy), BuildModeLaunchModule (copy)
	local Config = FoundationModule.Hooks.useTokens().Config
	local Name = (if Config == nil or Config.Theme == nil then nil else Config.Theme.Name) or FoundationModule.Enums.ThemeName.Default
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), BuildModeLaunchModule (upval), Name (copy)
		if p1 then
			BuildModeLaunchModule:setAppThemeName(Name)
		end
	end, { p1, Name })
end