-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local ReactModule = require(Parent.React)
local EnumsModule = require(EditProfile.Common.Enums)
local EditDisplayNameModule = require(EditProfile.Components.EditDisplayName)
local EditBioModule = require(EditProfile.Components.EditBio)
local TextKeysModule = require(EditProfile.Common.TextKeys)
local FFlagEditProfileAlignBioTranslationKeysModule = require(EditProfile.Flags.FFlagEditProfileAlignBioTranslationKeys)
local UseRealNamesInDisplayNamesEnabledModule = require(EditProfile.Hooks.useRealNamesInDisplayNamesEnabled)
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local PromiseModule = require(Parent.Promise)
local ProfileRefreshSignal = require(Parent.ProfilePlatformCommon).Signals.ProfileRefreshSignal
local Map = {
	[EnumsModule.Screens.EditDisplayName] = {
		component = EditDisplayNameModule,
		titleKey = TextKeysModule.EditDisplayName
	},
	[EnumsModule.Screens.EditBio] = {
		component = EditBioModule,
		titleKey = if FFlagEditProfileAlignBioTranslationKeysModule then TextKeysModule.EditBio else TextKeysModule.About
	}
}

return function(EditDisplayName)
	-- upvalues: Map (copy), UseNavigationFunction (copy), UseRealNamesInDisplayNamesEnabledModule (copy), ReactModule (copy), ProfileRefreshSignal (copy), PromiseModule (copy), EnumsModule (copy), TextKeysModule (copy)
	local Entry = Map[EditDisplayName]
	local UseNavigationResult = UseNavigationFunction()
	local UseRealNamesInDisplayNamesEnabledModuleResult = UseRealNamesInDisplayNamesEnabledModule()
	local UseRefResult = ReactModule.useRef(nil)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseResult = ReactModule.useCallback(function(p1)
		-- upvalues: UseStateResult2_1 (copy)
		UseStateResult2_1(p1)
	end, {})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: ProfileRefreshSignal (upval), UseNavigationResult (copy)
		ProfileRefreshSignal.notifyProfileRefresh()
		UseNavigationResult.goBack()
	end, { UseNavigationResult })
	
	return {
		component = Entry.component,
		titleKey = if EditDisplayName == EnumsModule.Screens.EditDisplayName then if UseRealNamesInDisplayNamesEnabledModuleResult then TextKeysModule.EditAgedUpDisplayName else TextKeysModule.EditDisplayName else Entry.titleKey,
		saveKey = TextKeysModule.SaveButtonText,
		onClose = UseResult1,
		onSave = ReactModule.useCallback(function()
			-- upvalues: UseRefResult (copy), UseStateResult1 (copy), UseStateResult2 (copy), PromiseModule (upval), UseResult1 (copy)
			if UseRefResult.current and not UseStateResult1 then
				UseStateResult2(true)
				PromiseModule.resolve(UseRefResult.current()):andThen(function()
					-- upvalues: UseStateResult2 (upval), UseResult1 (upval)
					UseStateResult2(false)
					UseResult1()
				end):catch(function(_)
					-- upvalues: UseStateResult2 (upval)
					UseStateResult2(false)
				end)
			end
		end, { UseStateResult1 }),
		isLoading = UseStateResult,
		registerSaveHandler = ReactModule.useCallback(function(Current)
			-- upvalues: UseRefResult (copy)
			UseRefResult.current = Current
		end, {}),
		updateErrorState = UseResult,
		hasError = UseStateResult1
	}
end