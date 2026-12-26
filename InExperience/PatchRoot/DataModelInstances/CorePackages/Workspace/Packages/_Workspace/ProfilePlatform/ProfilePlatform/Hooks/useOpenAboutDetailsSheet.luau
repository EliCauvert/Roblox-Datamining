-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local SharedFlagsModule = require(Parent.SharedFlags)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDownFunction = require(Parent.NavigationRodux).Thunks.NavigateDown
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local UseAboutSectionsModule = require(ProfilePlatform.Hooks.useAboutSections)
local FFlagSignalsNavP3Dispatch = SharedFlagsModule.FFlagSignalsNavP3Dispatch
local FFlagProfileAboutDetailsUseSheet = SharedFlagsModule.FFlagProfileAboutDetailsUseSheet
local NavigationCommands = if FFlagSignalsNavP3Dispatch then require(Parent.RobloxAppNavigation).NavigationCommands else nil

return function()
	-- upvalues: UseDispatchFunction (copy), UseAboutSectionsModule (copy), ReactModule (copy), AppPage (copy), FFlagProfileAboutDetailsUseSheet (copy), FFlagSignalsNavP3Dispatch (copy), NavigationCommands (copy), NavigateDownFunction (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseAboutSectionsModuleResult = UseAboutSectionsModule()
	
	return ReactModule.useCallback(function()
		-- upvalues: AppPage (upval), UseAboutSectionsModuleResult (copy), FFlagProfileAboutDetailsUseSheet (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), UseDispatchResult (copy), NavigateDownFunction (upval)
		local Data = {
			name = AppPage.AboutDetailsSheet,
			extraProps = {
				sections = UseAboutSectionsModuleResult.aboutSections,
				profileName = if FFlagProfileAboutDetailsUseSheet then UseAboutSectionsModuleResult.profileName else nil
			}
		}
		
		if FFlagSignalsNavP3Dispatch then
			NavigationCommands.down(NavigationCommands.fromLegacyPage(Data))
		else
			UseDispatchResult(NavigateDownFunction(Data))
		end
	end, {
		UseDispatchResult,
		UseAboutSectionsModuleResult.aboutSections,
		UseAboutSectionsModuleResult.profileName
	})
end