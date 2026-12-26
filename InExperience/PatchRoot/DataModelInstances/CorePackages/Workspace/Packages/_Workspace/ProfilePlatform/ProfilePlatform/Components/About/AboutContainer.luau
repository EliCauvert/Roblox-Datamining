-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local NavigationRoduxModule = require(Parent.NavigationRodux)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local RoactUtilsModule = require(Parent.RoactUtils)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local TextKeysModule = require(ProfilePlatform.Common.TextKeys)
local UseAboutSectionsModule = require(ProfilePlatform.Hooks.useAboutSections)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local UseProfileJsonComponentModule = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local DescriptionModule = require(ProfilePlatform.Components.Description)
local UseProfileWrapperContextModule = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local ParseSectionsFromDataModule = require(script.Parent.parseSectionsFromData)
local NavigateDownFunction = NavigationRoduxModule.Thunks.NavigateDown
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagProfilePlatformNewProfileHeader = SharedFlagsModule.FFlagProfilePlatformNewProfileHeader
local FFlagProfileAboutDetailsUseSheet = SharedFlagsModule.FFlagProfileAboutDetailsUseSheet
local FFlagSignalsNavP3Dispatch = SharedFlagsModule.FFlagSignalsNavP3Dispatch
local NavigationCommands = if FFlagSignalsNavP3Dispatch then require(Parent.RobloxAppNavigation).NavigationCommands else nil

return function(p1)
	-- upvalues: UseDispatchFunction (copy), FFlagProfilePlatformNewProfileHeader (copy), UseAboutSectionsModule (copy), UseProfileWrapperContextModule (copy), UseProfileJsonComponentModule (copy), EnumsModule (copy), ReactModule (copy), ParseSectionsFromDataModule (copy), FFlagProfileAboutDetailsUseSheet (copy), UseLocalizationFunction (copy), TextKeysModule (copy), AppPage (copy), FFlagSignalsNavP3Dispatch (copy), NavigationCommands (copy), NavigateDownFunction (copy), DescriptionModule (copy)
	local UseDispatchResult = UseDispatchFunction()
	local AboutDetails = nil
	local AboutSections = nil
	
	if FFlagProfilePlatformNewProfileHeader then
		local UseAboutSectionsModuleResult = UseAboutSectionsModule()
		AboutDetails = UseAboutSectionsModuleResult.aboutDetails
		AboutSections = UseAboutSectionsModuleResult.aboutSections
	else
		local ProfileType = UseProfileWrapperContextModule().profileType
		AboutDetails = UseProfileJsonComponentModule(EnumsModule.Components.About)
		AboutSections = ReactModule.useMemo(function()
			-- upvalues: ParseSectionsFromDataModule (upval), AboutDetails (ref), ProfileType (copy), EnumsModule (upval)
			return ParseSectionsFromDataModule(AboutDetails, ProfileType, if ProfileType == EnumsModule.ProfileTypes.User then `@{AboutDetails.name}` else AboutDetails.name)
		end, { AboutDetails, ProfileType, AboutDetails.name })
	end
	local Text = if FFlagProfileAboutDetailsUseSheet then if UseProfileWrapperContextModule().profileType == EnumsModule.ProfileTypes.User then `@{AboutDetails.name}` else AboutDetails.name else nil
	local Description = AboutDetails.description
	local UseLocalizationResult = UseLocalizationFunction({ noBioYet = TextKeysModule.NoBioYet })
	
	if Description == nil or Description == "" then
		Description = if FFlagProfilePlatformNewProfileHeader then nil else UseLocalizationResult.noBioYet
	end
	return ReactModule.createElement(DescriptionModule, {
		description = Description,
		layoutOrder = p1.layoutOrder,
		onActivateMoreButton = ReactModule.useCallback(function()
			-- upvalues: AppPage (upval), AboutSections (ref), Text (copy), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), UseDispatchResult (copy), NavigateDownFunction (upval)
			local Data = {
				name = AppPage.AboutDetailsSheet,
				extraProps = { sections = AboutSections, profileName = Text }
			}
			
			if FFlagSignalsNavP3Dispatch then
				NavigationCommands.down(NavigationCommands.fromLegacyPage(Data))
			else
				UseDispatchResult(NavigateDownFunction(Data))
			end
		end, { UseDispatchResult, AboutSections, Text })
	})
end