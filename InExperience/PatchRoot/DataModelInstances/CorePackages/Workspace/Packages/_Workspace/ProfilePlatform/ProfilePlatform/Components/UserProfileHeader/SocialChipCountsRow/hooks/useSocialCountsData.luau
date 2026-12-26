-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local CryoModule = require(Parent.Cryo)
local LocalizationModule = require(Parent.Localization)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local UseProfileJsonComponentModule = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local UseProfileJsonModule = require(ProfilePlatform.Hooks.useProfileJson)
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local AbbreviateCountFunction = LocalizationModule.abbreviateCount
local SocialCountsConfigModule = require(script.Parent.Parent.config.SocialCountsConfig)
local FFlagProfilePlatformGracefulVisibilityModule = require(ProfilePlatform.Flags.FFlagProfilePlatformGracefulVisibility)

return function(_, p1, p2, MutualFriendIds)
	-- upvalues: UseProfileJsonComponentModule (copy), EnumsModule (copy), FFlagProfilePlatformGracefulVisibilityModule (copy), UseProfileJsonModule (copy), ReactModule (copy), CryoModule (copy), SocialCountsConfigModule (copy), UseLocalizationFunction (copy), AbbreviateCountFunction (copy)
	local Counts = UseProfileJsonComponentModule(EnumsModule.Components.UserProfileHeader).counts
	local HasComponent = true
	
	if FFlagProfilePlatformGracefulVisibilityModule then
		local UseProfileJsonModuleResult = UseProfileJsonModule()
		HasComponent = UseProfileJsonModuleResult.components ~= nil and UseProfileJsonModuleResult.components[EnumsModule.Components.Friends] ~= nil
	end
	local UseLocalizationResult = UseLocalizationFunction((ReactModule.useMemo(function()
		-- upvalues: CryoModule (upval), SocialCountsConfigModule (upval)
		return CryoModule.Dictionary.map(SocialCountsConfigModule.RowConfig, function(p3)
			return p3.textKey
		end)
	end, {})))
	local UseLocalizationResult1 = UseLocalizationFunction((ReactModule.useMemo(function()
		-- upvalues: CryoModule (upval), SocialCountsConfigModule (upval)
		return CryoModule.Dictionary.map(SocialCountsConfigModule.RowConfig, function(p3)
			return p3.singleTextKey
		end)
	end, {})))
	
	return ReactModule.useMemo(function()
		-- upvalues: Counts (copy), SocialCountsConfigModule (upval), FFlagProfilePlatformGracefulVisibilityModule (upval), HasComponent (ref), UseLocalizationResult (copy), UseLocalizationResult1 (copy), MutualFriendIds (copy), AbbreviateCountFunction (upval), p2 (copy), p1 (copy)
		local List = {}
		
		for FieldName, Count in Counts do
			local RowSetting = SocialCountsConfigModule.RowConfig[FieldName]
			
			if RowSetting then
				local Count1 = Counts[RowSetting.enabledKey]
				
				if Count1 == nil then
					Count1 = true
				end
				if FFlagProfilePlatformGracefulVisibilityModule and FieldName == "friendsCount" then
					Count1 = Count1 and HasComponent
				end
				table.insert(List, {
					fieldName = FieldName,
					count = AbbreviateCountFunction(Count),
					text = if Count == 1 and UseLocalizationResult1[FieldName] then UseLocalizationResult1[FieldName] else UseLocalizationResult[FieldName],
					layoutOrder = RowSetting.layoutOrder,
					leading = if RowSetting.getLeading and MutualFriendIds then RowSetting.getLeading({ mutualFriendIds = MutualFriendIds }) else nil,
					isDisabled = RowSetting.getIsDisabled(p2, p1, Count1)
				})
			end
		end
		table.sort(List, function(A, B): boolean
			return A.layoutOrder < B.layoutOrder
		end)
		
		return List
	end, {
		Counts, UseLocalizationResult, UseLocalizationResult1, p2, p1, MutualFriendIds,
		HasComponent
	})
end