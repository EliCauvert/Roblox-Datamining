-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local Parent = script:FindFirstAncestor("ServerTriggeredModals").Parent
local ReactModule = require(Parent.React)
local MessageBus = require(Parent.MessageBus).MessageBus
local TModule = require(Parent.t)
local UniversalAppPolicyModule = require(Parent.UniversalAppPolicy)
local PromptsHandler = require(script.Parent.PromptsHandler).PromptsHandler
local PromptsEntryPointModule = require(script.Parent.PromptsEntryPoint)
local IsPinShortcutAvailableModule = require(script.Parent.isPinShortcutAvailable)
local IsCustomAppEntryPointAutoJoinAvailableModule = require(script.Parent.isCustomAppEntryPointAutoJoinAvailable)
local IsRecentInstallModule = require(script.Parent.isRecentInstall)
local GetOsInfoModule = require(script.Parent.getOsInfo)
local ConsumeCoplaySessionModule = require(script.Parent.consumeCoplaySession)
local UseLocalUserIdFunction = require(Parent.RobloxAppHooks).useLocalUserId
local GetAppFeaturePoliciesFunction = UniversalAppPolicyModule.getAppFeaturePolicies
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagEdpGameLeavePromptsPassPinShortcutAvailable = require(Parent.SharedFlags).FFlagEdpGameLeavePromptsPassPinShortcutAvailable
local FFlagEdpGameLeavePromptsPassCustomAppEntryPointAutoJoin = require(Parent.SharedFlags).FFlagEdpGameLeavePromptsPassCustomAppEntryPointAutoJoin
local FFlagAddPinExperienceTargetDestinationGUACPolicy = SharedFlagsModule.FFlagAddPinExperienceTargetDestinationGUACPolicy
local AvoidShowingMobileUpsellDialogOnDesktopHackyLuaFix = game:DefineFastFlag("AvoidShowingMobileUpsellDialogOnDesktopHackyLuaFix", false)
local PassInPinShortcutTargetDestinationToUpsellResolver = game:DefineFastFlag("PassInPinShortcutTargetDestinationToUpsellResolver", false)
local FFlagEdpGameLeavePromptsPassIsRecentInstall = SharedFlagsModule.FFlagEdpGameLeavePromptsPassIsRecentInstall
local FFlagEdpGameLeavePromptsPassOsVersion = SharedFlagsModule.FFlagEdpGameLeavePromptsPassOsVersion
local FFlagEdpGameLeavePromptsPassIsCoplaySession = SharedFlagsModule.FFlagEdpGameLeavePromptsPassIsCoplaySession

return function(p1)
	-- upvalues: ReactModule (copy), IsPinShortcutAvailableModule (copy), FFlagEdpGameLeavePromptsPassCustomAppEntryPointAutoJoin (copy), IsCustomAppEntryPointAutoJoinAvailableModule (copy), FFlagEdpGameLeavePromptsPassOsVersion (copy), GetOsInfoModule (copy), FFlagEdpGameLeavePromptsPassIsRecentInstall (copy), UseLocalUserIdFunction (copy), FFlagAddPinExperienceTargetDestinationGUACPolicy (copy), GetAppFeaturePoliciesFunction (copy), FFlagEdpGameLeavePromptsPassPinShortcutAvailable (copy), AvoidShowingMobileUpsellDialogOnDesktopHackyLuaFix (copy), IsRecentInstallModule (copy), FFlagEdpGameLeavePromptsPassIsCoplaySession (copy), PassInPinShortcutTargetDestinationToUpsellResolver (copy), MessageBus (copy), TModule (copy), ConsumeCoplaySessionModule (copy), PromptsHandler (copy), PromptsEntryPointModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState({ count = 0 })
	local Count = UseStateResult.count
	local CoplaySession = UseStateResult.coplaySession
	local UseMemoResult = ReactModule.useMemo(IsPinShortcutAvailableModule, {})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: FFlagEdpGameLeavePromptsPassCustomAppEntryPointAutoJoin (upval), IsCustomAppEntryPointAutoJoinAvailableModule (upval)
		return FFlagEdpGameLeavePromptsPassCustomAppEntryPointAutoJoin and IsCustomAppEntryPointAutoJoinAvailableModule()
	end, {})
	local UseMemoResult2 = if FFlagEdpGameLeavePromptsPassOsVersion then ReactModule.useMemo(GetOsInfoModule, {}) else nil
	local UseLocalUserIdResult = if FFlagEdpGameLeavePromptsPassIsRecentInstall then UseLocalUserIdFunction() else nil
	local PinExperienceTargetDestination = if FFlagAddPinExperienceTargetDestinationGUACPolicy then GetAppFeaturePoliciesFunction().getPinExperienceTargetDestination() else "HomeScreen"
	local UseMemoResult3 = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), FFlagEdpGameLeavePromptsPassPinShortcutAvailable (upval), AvoidShowingMobileUpsellDialogOnDesktopHackyLuaFix (upval), FFlagAddPinExperienceTargetDestinationGUACPolicy (upval), PinExperienceTargetDestination (copy), UseMemoResult (copy), FFlagEdpGameLeavePromptsPassCustomAppEntryPointAutoJoin (upval), UseMemoResult1 (copy), FFlagEdpGameLeavePromptsPassOsVersion (upval), UseMemoResult2 (copy), FFlagEdpGameLeavePromptsPassIsRecentInstall (upval), Count (copy), IsRecentInstallModule (upval), UseLocalUserIdResult (copy), FFlagEdpGameLeavePromptsPassIsCoplaySession (upval), CoplaySession (copy), PassInPinShortcutTargetDestinationToUpsellResolver (upval), GetAppFeaturePoliciesFunction (upval)
		if p1.universeId == nil then
			return nil
		end
		local Data = { universeId = p1.universeId }
		
		if FFlagEdpGameLeavePromptsPassPinShortcutAvailable then
			if AvoidShowingMobileUpsellDialogOnDesktopHackyLuaFix and FFlagAddPinExperienceTargetDestinationGUACPolicy then
				if PinExperienceTargetDestination == "Desktop" then
					Data.isPinnedShortcutAvailableDesktop = tostring(UseMemoResult)
					Data.isPinnedShortcutAvailable = "false"
				else
					Data.isPinnedShortcutAvailable = tostring(UseMemoResult)
				end
			else
				Data.isPinnedShortcutAvailable = tostring(UseMemoResult)
			end
		end
		if FFlagEdpGameLeavePromptsPassCustomAppEntryPointAutoJoin then
			Data.isCustomAppEntryPointAutoJoinAvailable = tostring(UseMemoResult1)
		end
		if FFlagEdpGameLeavePromptsPassOsVersion and UseMemoResult2 ~= nil then
			Data.osName = UseMemoResult2.osName
			Data.osMajorVersion = UseMemoResult2.osMajorVersion
		end
		if FFlagEdpGameLeavePromptsPassIsRecentInstall and Count > 0 then
			Data.isRecentInstall = tostring(IsRecentInstallModule(UseLocalUserIdResult))
		end
		if FFlagEdpGameLeavePromptsPassIsCoplaySession and Count > 0 then
			Data.isCoplaySession = tostring(CoplaySession ~= nil and (CoplaySession.universeId == Data.universeId and CoplaySession.isCoplaySession))
		end
		if PassInPinShortcutTargetDestinationToUpsellResolver and FFlagAddPinExperienceTargetDestinationGUACPolicy then
			Data.pinnedShortcutTargetDestination = GetAppFeaturePoliciesFunction().getPinExperienceTargetDestination()
		end
		return Data
	end, {
		p1.universeId, UseMemoResult, UseMemoResult1, PinExperienceTargetDestination,
		UseLocalUserIdResult, Count, CoplaySession
	})
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), FFlagEdpGameLeavePromptsPassPinShortcutAvailable (upval), UseMemoResult (copy), MessageBus (upval), TModule (upval), FFlagEdpGameLeavePromptsPassIsCoplaySession (upval), ConsumeCoplaySessionModule (upval), UseStateResult2 (copy)
		if p1.universeId == nil then return end
		if not FFlagEdpGameLeavePromptsPassPinShortcutAvailable and not UseMemoResult then return end
		local NewResult = MessageBus.Subscriber.new()
		local GameMessageId = MessageBus.getMessageId("Game", "onGameLeave")
		NewResult:subscribe({ mid = GameMessageId, validateParams = TModule.table }, function()
			-- upvalues: p1 (upval), FFlagEdpGameLeavePromptsPassIsCoplaySession (upval), ConsumeCoplaySessionModule (upval), UseStateResult2 (upval)
			local UniverseId = p1.universeId
			local Data = if FFlagEdpGameLeavePromptsPassIsCoplaySession then {
				universeId = UniverseId,
				isCoplaySession = ConsumeCoplaySessionModule(UniverseId)
			} else nil
			UseStateResult2(function(p2)
				-- upvalues: Data (copy)
				return { count = p2.count + 1, coplaySession = Data }
			end)
		end)
		
		return function()
			-- upvalues: NewResult (copy), GameMessageId (copy)
			NewResult:unsubscribeWithMsgId(GameMessageId)
		end
	end, { UseMemoResult, p1.universeId })
	
	if Count == 0 or UseMemoResult3 == nil then
		return nil
	elseif FFlagEdpGameLeavePromptsPassPinShortcutAvailable or UseMemoResult then
		return ReactModule.createElement(PromptsHandler, {
			key = "EdpPrompts" .. tostring(Count),
			entryPoint = PromptsEntryPointModule.ExperienceDetailsPageSessionEnd,
			clientAttributes = UseMemoResult3
		})
	else
		return nil
	end
end