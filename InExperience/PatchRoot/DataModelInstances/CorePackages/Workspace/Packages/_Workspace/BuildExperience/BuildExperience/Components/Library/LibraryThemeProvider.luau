-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseSelectedThemeFunction = require(Parent.RoactUtils).Hooks.useSelectedTheme
local FFlagBuildExperienceLibraryAppTheme = require(Parent.SharedFlags).FFlagBuildExperienceLibraryAppTheme
local GetLaunchFoundationThemeModule = if FFlagBuildExperienceLibraryAppTheme then require(script.Parent.getLaunchFoundationTheme) else nil
local UserGameSettings = UserSettings():GetService("UserGameSettings")

local function useReducedMotion()
	-- upvalues: ReactModule (copy), UserGameSettings (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(UserGameSettings.ReducedMotion)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy), UserGameSettings (upval)
		UseStateResult2(UserGameSettings.ReducedMotion)
		local Connection = UserGameSettings:GetPropertyChangedSignal("ReducedMotion"):Connect(function()
			-- upvalues: UseStateResult2 (upval), UserGameSettings (upval)
			UseStateResult2(UserGameSettings.ReducedMotion)
		end)
		
		return function()
			-- upvalues: Connection (copy)
			Connection:Disconnect()
		end
	end, {})
	
	return UseStateResult
end

return function(p1)
	-- upvalues: UseSelectedThemeFunction (copy), useReducedMotion (copy), FFlagBuildExperienceLibraryAppTheme (copy), GetLaunchFoundationThemeModule (copy), ReactModule (copy), FoundationModule (copy)
	local UseSelectedThemeResult = UseSelectedThemeFunction()
	local UseReducedMotionResult = useReducedMotion()
	local IsKeepDark: boolean = FFlagBuildExperienceLibraryAppTheme and p1.keepDark == true
	local LaunchFoundationThemeModule = if FFlagBuildExperienceLibraryAppTheme and not IsKeepDark then GetLaunchFoundationThemeModule(UseSelectedThemeResult) else nil
	
	return ReactModule.createElement(FoundationModule.FoundationProvider, {
		colorMode = if IsKeepDark then FoundationModule.Enums.ColorMode.Dark elseif LaunchFoundationThemeModule == nil then if UseSelectedThemeResult == "light" then FoundationModule.Enums.ColorMode.Light else FoundationModule.Enums.ColorMode.Dark else LaunchFoundationThemeModule.colorMode,
		themeName = if LaunchFoundationThemeModule == nil then nil else LaunchFoundationThemeModule.themeName,
		overlayGui = { DisplayOrder = p1.displayOrder },
		preferences = { reducedMotion = UseReducedMotionResult }
	}, p1.children)
end