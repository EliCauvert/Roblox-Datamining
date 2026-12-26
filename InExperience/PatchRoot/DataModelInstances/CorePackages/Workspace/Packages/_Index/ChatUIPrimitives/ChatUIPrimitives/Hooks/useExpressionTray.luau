-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.7ms ]]

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(ChatUIPrimitives.Components.ExpressionTray.ExpressionTrayView)
local UseExpressionTrayControllerModule = require(ChatUIPrimitives.Hooks.useExpressionTrayController)
local UseInExperienceLocalizationModule = require(ChatUIPrimitives.Hooks.useInExperienceLocalization)
local UseLayoutModeModule = require(ChatUIPrimitives.Hooks.useLayoutMode)
local WithPresetDisclaimerModule = require(ChatUIPrimitives.PresetChat.withPresetDisclaimer)
local GetExpressionCooldownStoreFunction = require(ChatUIPrimitives.getExpressionCooldownStore).getExpressionCooldownStore
local GetDefaultCooldownKeyModule = require(ChatUIPrimitives.getDefaultCooldownKey)
local ExpressionCatalogStoreModule = require(ChatUIPrimitives.expressionCatalogStore)
local _ = require(ChatUIPrimitives.createExpressionCatalogResource)
local _ = require(ChatUIPrimitives.UniversalMessage.Types)
local FFlagExpChatPresetGroupFooterModule = require(ChatUIPrimitives.Flags.FFlagExpChatPresetGroupFooter)
local FFlagExpChatExpressionTrayRecoverFromSendErrorModule = require(ChatUIPrimitives.Flags.FFlagExpChatExpressionTrayRecoverFromSendError)
local PresetChatCooldownLuaMsRatio = game:DefineFastInt("PresetChatCooldownLuaMs", 10000) / 1000
local Disabled = SignalsModule.createSignal("disabled")
local Signal = SignalsModule.createSignal({})
local Signal1 = SignalsModule.createSignal(nil)
local T = {}

return function(p1)
	-- upvalues: UseLayoutModeModule (copy), ExpressionCatalogStoreModule (copy), SignalsReactModule (copy), Disabled (copy), Signal (copy), Signal1 (copy), T (copy), FFlagExpChatPresetGroupFooterModule (copy), UseInExperienceLocalizationModule (copy), ReactModule (copy), WithPresetDisclaimerModule (copy), GetExpressionCooldownStoreFunction (copy), UseExpressionTrayControllerModule (copy), PresetChatCooldownLuaMsRatio (copy), GetDefaultCooldownKeyModule (copy), FFlagExpChatExpressionTrayRecoverFromSendErrorModule (copy)
	local UseLayoutModeModuleResult = UseLayoutModeModule()
	local CatalogResource = if p1 then p1.catalogResource else nil
	local ExpressionCatalogStoreModule1 = if p1 == nil or CatalogResource ~= nil then nil else ExpressionCatalogStoreModule
	local UseSignalStateResult = SignalsReactModule.useSignalState(if ExpressionCatalogStoreModule1 == nil then Disabled else ExpressionCatalogStoreModule1.getStatus)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(if ExpressionCatalogStoreModule1 == nil then Signal else ExpressionCatalogStoreModule1.getCategoryGroups)
	local UseSignalStateResult2 = SignalsReactModule.useSignalState(if CatalogResource == nil then Signal1 else CatalogResource.getCatalog)
	local T1 = nil
	local Disabled1 = nil
	
	if CatalogResource == nil then
		Disabled1 = UseSignalStateResult
		T1 = UseSignalStateResult1
	else
		Disabled1 = if UseSignalStateResult2 == nil then "disabled" else UseSignalStateResult2.status
		local CategoryGroups = if UseSignalStateResult2 == nil then nil else UseSignalStateResult2.categoryGroups
		T1 = if CategoryGroups == nil then T else CategoryGroups
	end
	if FFlagExpChatPresetGroupFooterModule then
		local UseInExperienceLocalizationModuleResult = UseInExperienceLocalizationModule()
		T1 = ReactModule.useMemo(function()
			-- upvalues: WithPresetDisclaimerModule (upval), T1 (ref), UseInExperienceLocalizationModuleResult (copy)
			return WithPresetDisclaimerModule(T1, UseInExperienceLocalizationModuleResult)
		end, { T1, UseInExperienceLocalizationModuleResult })
	end
	local ExpressionCooldownStore = GetExpressionCooldownStoreFunction(if p1 then p1.cooldownScope else nil)
	local UseSignalStateResult3 = SignalsReactModule.useSignalState(ExpressionCooldownStore.getCooldownEndsAtByKey)
	local UseExpressionTrayControllerModuleResult = UseExpressionTrayControllerModule({ categoryGroups = T1 })
	local CloseFunction = UseExpressionTrayControllerModuleResult.close
	local UseRefResult = ReactModule.useRef(false)
	local CanSend = if p1 then p1.canSend else false
	ReactModule.useEffect(function()
		-- upvalues: CatalogResource (copy), CanSend (copy), CloseFunction (copy), ExpressionCatalogStoreModule1 (copy)
		if CatalogResource == nil then
			if not CanSend or ExpressionCatalogStoreModule1 == nil then
				CloseFunction()
				
				return
			end
			ExpressionCatalogStoreModule1.acquire()
			
			return function()
				-- upvalues: ExpressionCatalogStoreModule1 (upval)
				ExpressionCatalogStoreModule1.release()
			end
		elseif not CanSend then
			CloseFunction()
		else
			CatalogResource.acquire()
			
			return function()
				-- upvalues: CatalogResource (copy)
				CatalogResource.release()
			end
		end
	end, {
		CanSend,
		CatalogResource,
		ExpressionCatalogStoreModule1,
		CloseFunction
	})
	local OnKeyboardActivated = if p1 then p1.onKeyboardActivated else nil
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: CloseFunction (copy), OnKeyboardActivated (copy)
		CloseFunction()
		
		if OnKeyboardActivated then
			OnKeyboardActivated()
		end
	end, { CloseFunction, OnKeyboardActivated })
	local SendExpression = if p1 then p1.sendExpression else nil
	local CooldownDurationSeconds = if p1 and p1.cooldownDurationSeconds ~= nil then p1.cooldownDurationSeconds else PresetChatCooldownLuaMsRatio
	local UseResult1 = ReactModule.useCallback(function(p2)
		-- upvalues: SendExpression (copy), GetDefaultCooldownKeyModule (upval), ExpressionCooldownStore (copy), UseRefResult (copy), CooldownDurationSeconds (copy), CloseFunction (copy), FFlagExpChatExpressionTrayRecoverFromSendErrorModule (upval)
		if SendExpression == nil then return end
		local DefaultCooldownKeyModule = GetDefaultCooldownKeyModule(p2)
		
		if DefaultCooldownKeyModule ~= nil then
			local CooldownEndsAt = ExpressionCooldownStore.getCooldownEndsAt(DefaultCooldownKeyModule)
			
			if CooldownEndsAt ~= nil and os.clock() < CooldownEndsAt then return end
		end
		if UseRefResult.current then return end
		UseRefResult.current = true
		
		if DefaultCooldownKeyModule ~= nil then
			ExpressionCooldownStore.startCooldown(DefaultCooldownKeyModule, os.clock() + CooldownDurationSeconds)
		end
		CloseFunction()
		task.spawn(function()
			-- upvalues: FFlagExpChatExpressionTrayRecoverFromSendErrorModule (upval), SendExpression (upval), p2 (copy), UseRefResult (upval), DefaultCooldownKeyModule (copy), ExpressionCooldownStore (upval)
			if FFlagExpChatExpressionTrayRecoverFromSendErrorModule then
				local Success, Result = pcall(SendExpression, p2)
				UseRefResult.current = false
				
				if Success and not Result and DefaultCooldownKeyModule ~= nil then
					ExpressionCooldownStore.clearCooldown(DefaultCooldownKeyModule)
				end
				if not Success then
					error(Result, 0)
				end
			else
				UseRefResult.current = false
				
				if not SendExpression(p2) and DefaultCooldownKeyModule ~= nil then
					ExpressionCooldownStore.clearCooldown(DefaultCooldownKeyModule)
				end
			end
		end)
	end, {
		SendExpression,
		CooldownDurationSeconds,
		CloseFunction,
		ExpressionCooldownStore
	})
	local OnOpenChanged = if p1 then p1.onOpenChanged else nil
	local IsVisible: boolean = CanSend and (Disabled1 == "enabled" and #T1 > 0)
	local IsVisible1: boolean = UseExpressionTrayControllerModuleResult.isOpen and IsVisible
	ReactModule.useEffect(function()
		-- upvalues: OnOpenChanged (copy), IsVisible1 (copy)
		if OnOpenChanged then
			OnOpenChanged(IsVisible1)
		end
	end, { IsVisible1, OnOpenChanged })
	
	return if p1 == nil then nil else {
		isVisible = IsVisible,
		isOpen = UseExpressionTrayControllerModuleResult.isOpen,
		layoutMode = UseLayoutModeModuleResult,
		focusNavEnabled = p1.focusNavEnabled,
		canLocalUserChat = p1.canLocalUserChat,
		footerText = p1.footerText,
		categoryGroups = T1,
		activeGroupId = UseExpressionTrayControllerModuleResult.activeGroupId,
		cooldownDurationSeconds = CooldownDurationSeconds,
		cooldownEndsAtByKey = UseSignalStateResult3,
		onEntryActivated = UseExpressionTrayControllerModuleResult.onEntryActivated,
		onPressedOutside = CloseFunction,
		onGroupActivated = UseExpressionTrayControllerModuleResult.onGroupActivated,
		onExpressionActivated = UseResult1,
		onKeyboardActivated = UseResult
	}
end