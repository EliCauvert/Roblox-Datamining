-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local _ = require(ProfilePlatform.Components.CTARow.Types)
local FoundationModule = require(Parent.Foundation)
local IconName = FoundationModule.Enums.IconName
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local ReactModule = require(Parent.React)
local RoactUtilsModule = require(Parent.RoactUtils)
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local UseEffectOnceFunction = RoactUtilsModule.Hooks.useEffectOnce
local NavigateDownFunction = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if FFlagSignalsNavP3Dispatch then require(Parent.RobloxAppNavigation).NavigationCommands else nil
local UseProfileActionsModule = require(ProfilePlatform.Hooks.useProfileActions)
local UseProfileJsonComponentModule = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local UseProfileWrapperContextModule = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local FFlagEnableProfilePlatformDisabledActions = require(Parent.SharedFlags).FFlagEnableProfilePlatformDisabledActions
local FFlagEnableCommunityVerificationModalModule = require(ProfilePlatform.Flags.FFlagEnableCommunityVerificationModal)
local FFlagPortEnableCommunityVerificationModalModule = require(ProfilePlatform.Flags.FFlagPortEnableCommunityVerificationModal)
local FFlagEnableProfilePlatformDisabledReasonTextModule = require(ProfilePlatform.Flags.FFlagEnableProfilePlatformDisabledReasonText)
local FFlagProfilePlatformAddCurrentlyPlayingModule = require(ProfilePlatform.Flags.FFlagProfilePlatformAddCurrentlyPlaying)
local FFlagJoinabilityCTARefactor = require(Parent.SharedFlags).FFlagJoinabilityCTARefactor
local GetResult = require(Parent.DataHydration).Presence.PresenceStore.get()
local UseProfileAnalyticsContextModule = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local EventNamesModule = require(ProfilePlatform.Analytics.EventNames)

local function profileMenuItemFromResolvedAction(Id, p1, ProfileType)
	local OnActivatedEntry = p1.onActivated[ProfileType]
	
	if OnActivatedEntry then
		return {
			id = Id,
			displayValue = { icon = p1.icon, text = p1.text },
			onActivated = OnActivatedEntry,
			isDisabled = p1.isDisabled
		}
	else
		warn("profileMenuItemFromResolvedAction: action not available for profile type", Id, ProfileType)
		
		return nil
	end
end

local function contextualMenuItemsFromJsonActions(Contextual, p1, ProfileType)
	-- upvalues: profileMenuItemFromResolvedAction (copy)
	local List = {}
	
	for _, Value in ipairs(Contextual or {}) do
		local Config = { items = {} }
		
		for _, Value1 in ipairs(if type(Value) == "table" then Value else { Value }) do
			local v1 = p1[Value1]
			
			if v1 then
				local ProfileMenuItemFromResolvedActionResult = profileMenuItemFromResolvedAction(Value1, v1, ProfileType)
				
				if ProfileMenuItemFromResolvedActionResult then
					table.insert(Config.items, ProfileMenuItemFromResolvedActionResult)
				end
			end
		end
		if #Config.items > 0 then
			table.insert(List, Config)
		end
	end
	return List
end

local function hasJoinExperience(Buttons): boolean
	-- upvalues: EnumsModule (copy), FFlagJoinabilityCTARefactor (copy)
	for _, Button in Buttons do
		if Button.type == EnumsModule.ProfileActions.JoinExperience then
			return true
		elseif FFlagJoinabilityCTARefactor and Button.type == EnumsModule.ProfileActions.PlayExperience then
			return true
		end
	end
	return false
end

return function(p2)
	-- upvalues: UseDispatchFunction (copy), UseProfileJsonComponentModule (copy), EnumsModule (copy), UseProfileActionsModule (copy), UseProfileWrapperContextModule (copy), UseProfileAnalyticsContextModule (copy), FFlagProfilePlatformAddCurrentlyPlayingModule (copy), ReactModule (copy), hasJoinExperience (copy), GetResult (copy), UseEffectOnceFunction (copy), contextualMenuItemsFromJsonActions (copy), FFlagEnableProfilePlatformDisabledActions (copy), FFlagEnableCommunityVerificationModalModule (copy), FFlagPortEnableCommunityVerificationModalModule (copy), IconName (copy), FFlagSignalsNavP3Dispatch (copy), NavigationCommands (copy), NavigateDownFunction (copy), FFlagEnableProfilePlatformDisabledReasonTextModule (copy), ButtonVariant (copy), profileMenuItemFromResolvedAction (copy), EventNamesModule (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseProfileJsonComponentModuleResult = UseProfileJsonComponentModule(EnumsModule.Components.Actions) or {}
	local UseProfileActionsModuleResult = UseProfileActionsModule(EnumsModule.ButtonSurface.Actions)
	local ProfileType = UseProfileWrapperContextModule().profileType
	local UseProfileAnalyticsContextModuleResult = UseProfileAnalyticsContextModule()
	
	if FFlagProfilePlatformAddCurrentlyPlayingModule then
		ReactModule.useEffect(function()
			-- upvalues: UseProfileJsonComponentModuleResult (copy), hasJoinExperience (upval), GetResult (upval), p2 (copy)
			if UseProfileJsonComponentModuleResult.buttons and hasJoinExperience(UseProfileJsonComponentModuleResult.buttons) then
				GetResult.RefreshPresenceByUserId(p2)
			end
		end, {
			UseProfileJsonComponentModuleResult.buttons,
			UseDispatchResult,
			p2
		})
	else
		UseEffectOnceFunction(function()
			-- upvalues: GetResult (upval), p2 (copy)
			GetResult.RefreshPresenceByUserId(p2)
		end, UseProfileJsonComponentModuleResult.buttons ~= nil and (hasJoinExperience(UseProfileJsonComponentModuleResult.buttons) and true))
	end
	return (ReactModule.useMemo(function()
		-- upvalues: UseProfileJsonComponentModuleResult (copy), UseProfileActionsModuleResult (copy), contextualMenuItemsFromJsonActions (upval), ProfileType (copy), FFlagEnableProfilePlatformDisabledActions (upval), FFlagEnableCommunityVerificationModalModule (upval), EnumsModule (upval), FFlagPortEnableCommunityVerificationModalModule (upval), IconName (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), UseDispatchResult (copy), NavigateDownFunction (upval), FFlagEnableProfilePlatformDisabledReasonTextModule (upval), ButtonVariant (upval), profileMenuItemFromResolvedAction (upval), UseProfileAnalyticsContextModuleResult (copy), EventNamesModule (upval)
		local List = {}
		
		for _, Value in ipairs(UseProfileJsonComponentModuleResult.buttons or {}) do
			local UseProfileActionsModuleResultEntry = UseProfileActionsModuleResult[Value.type]
			
			if not UseProfileActionsModuleResultEntry then
				warn("useMapJsonToButtonList: unrecognized action type", Value.type)
				continue
			end
			local Copy = table.clone(UseProfileActionsModuleResultEntry)
			local ContextualMenuItemsFromJsonActionsResult = contextualMenuItemsFromJsonActions(Value.subActions, UseProfileActionsModuleResult, ProfileType)
			
			if FFlagEnableProfilePlatformDisabledActions and Value.disabledReason then
				if FFlagEnableCommunityVerificationModalModule and Value.type == EnumsModule.ProfileActions.JoinCommunity and (Value.disabledReason == EnumsModule.DisabledReasons.InsufficientVerificationLevelLow or Value.disabledReason == EnumsModule.DisabledReasons.InsufficientVerificationLevelMedium or Value.disabledReason == EnumsModule.DisabledReasons.InsufficientVerificationLevelHigh) then
					Copy.icon = if FFlagEnableCommunityVerificationModalModule and FFlagPortEnableCommunityVerificationModalModule then IconName.LockClosed else nil
					Copy.onActivated = {
						[ProfileType] = function()
							-- upvalues: EnumsModule (upval), Value (copy), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), UseDispatchResult (upval), NavigateDownFunction (upval)
							local Data = {
								name = EnumsModule.Screens.CommunityVerificationModal,
								extraProps = { disabledReason = Value.disabledReason }
							}
							
							if FFlagSignalsNavP3Dispatch then
								return NavigationCommands.down(NavigationCommands.fromLegacyPage(Data))
							else
								return UseDispatchResult(NavigateDownFunction(Data))
							end
						end
					}
				else
					Copy.isDisabled = true
					Copy.disabledReason = if FFlagEnableProfilePlatformDisabledReasonTextModule then Value.disabledReason else nil
				end
			end
			local Variant = if #List == 0 and not Copy.isDisabled then Copy.variant or ButtonVariant.Emphasis else ButtonVariant.Standard
			local ProfileMenuItemFromResolvedActionResult = profileMenuItemFromResolvedAction(Value.type, Copy, ProfileType)
			
			if ProfileMenuItemFromResolvedActionResult then
				table.insert(List, {
					contextualMenuItems = ContextualMenuItemsFromJsonActionsResult,
					menuItem = ProfileMenuItemFromResolvedActionResult,
					buttonStyle = Variant,
					isLoading = Copy.isLoading,
					disabledReason = Copy.disabledReason
				})
			end
		end
		local ContextualMenuItemsFromJsonActionsResult = contextualMenuItemsFromJsonActions(UseProfileJsonComponentModuleResult.contextual, UseProfileActionsModuleResult, ProfileType)
		
		if #ContextualMenuItemsFromJsonActionsResult > 0 then
			table.insert(List, {
				menuItem = {
					id = EnumsModule.ProfileActions.ContextualOverflow,
					displayValue = { icon = IconName.ThreeDotsHorizontal },
					onActivated = function()
						-- upvalues: UseProfileAnalyticsContextModuleResult (upval), EventNamesModule (upval)
						UseProfileAnalyticsContextModuleResult.fireAnalyticsEvent(EventNamesModule.ContextualMenuButton)
					end
				},
				contextualMenuItems = ContextualMenuItemsFromJsonActionsResult,
				buttonStyle = ButtonVariant.Standard
			})
		end
		return List
	end, {
		UseProfileJsonComponentModuleResult.buttons,
		UseProfileJsonComponentModuleResult.contextual, UseProfileActionsModuleResult,
		UseDispatchResult, ProfileType, UseProfileAnalyticsContextModuleResult
	}))
end