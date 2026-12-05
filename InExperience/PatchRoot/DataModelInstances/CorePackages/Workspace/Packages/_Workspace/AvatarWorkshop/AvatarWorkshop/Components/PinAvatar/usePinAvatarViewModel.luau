local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local LocalizationModule = require(Parent.Localization)
local DataHydrationModule = require(Parent.DataHydration)
local GameGetGameInfoStoreModule = require(Parent.DataHydration.GameGetGameInfoStore)
local FFlagAXAvatarWorkshopPinningModule = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopPinning)
local UsePinnedOutfitIdModule = require(AvatarWorkshop.Hooks.usePinnedOutfitId)
local UseCanUseCustomOutfitNamesModule = require(AvatarWorkshop.Hooks.useCanUseCustomOutfitNames)
local UseShowToastModule = require(AvatarWorkshop.Hooks.useShowToast)
local UseStartSaveAvatarFlowModule = require(AvatarWorkshop.Hooks.useStartSaveAvatarFlow)
local UseWornOutfitModule = require(AvatarWorkshop.Hooks.useWornOutfit)
local PinnedOutfitGetPinnedOutfitStoreModule = require(Parent.DataHydration.PinnedOutfitGetPinnedOutfitStore)
local EscapeRichTextModule = require(AvatarWorkshop.Utils.escapeRichText)
local GetUniverseIdModule = require(AvatarWorkshop.Utils.getUniverseId)
local _ = require(script.Parent.PinAvatarView)
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local UseSignalStateFunction = SignalsReactModule.useSignalState
local DataStatus = DataHydrationModule.DataStatus
local Signal, Signal2 = SignalsModule.createSignal(0)
local Computed = SignalsModule.createComputed(function()
	return nil
end)

local function useGameName(p1)
	-- upvalues: GameGetGameInfoStoreModule (copy), UseSignalStateFunction (copy), Computed (copy), DataStatus (copy)
	local AndFetchGameInfo = if p1 then GameGetGameInfoStoreModule(false).getAndFetchGameInfo(p1) else nil
	local UseSignalStateResult = UseSignalStateFunction(if AndFetchGameInfo then AndFetchGameInfo.data else Computed)
	
	return if UseSignalStateResult then UseSignalStateResult.name else nil, UseSignalStateFunction(if AndFetchGameInfo then AndFetchGameInfo.status else Computed) == DataStatus.NotReady
end

return function()
	-- upvalues: GetUniverseIdModule (copy), UseSignalStateFunction (copy), PinnedOutfitGetPinnedOutfitStoreModule (copy), UsePinnedOutfitIdModule (copy), UseWornOutfitModule (copy), FFlagAXAvatarWorkshopPinningModule (copy), UseStartSaveAvatarFlowModule (copy), useGameName (copy), UseCanUseCustomOutfitNamesModule (copy), UseLocalizationFunction (copy), DataStatus (copy), EscapeRichTextModule (copy), ReactModule (copy), Signal (copy), UseShowToastModule (copy), Signal2 (copy)
	local UniverseIdModule = GetUniverseIdModule()
	local UseSignalStateResult = UseSignalStateFunction(PinnedOutfitGetPinnedOutfitStoreModule)
	local UsePinnedOutfitIdModuleResult, UsePinnedOutfitIdModuleResult2 = UsePinnedOutfitIdModule(UniverseIdModule)
	local UseWornOutfitModuleResult = UseWornOutfitModule(if FFlagAXAvatarWorkshopPinningModule then UsePinnedOutfitIdModuleResult else nil)
	local Text = if UseWornOutfitModuleResult then tostring(UseWornOutfitModuleResult.itemId) else nil
	local UseStartSaveAvatarFlowModuleResult = UseStartSaveAvatarFlowModule()
	local UseGameNameResult, UseGameNameResult2 = useGameName(UniverseIdModule)
	local UseCanUseCustomOutfitNamesModuleResult = UseCanUseCustomOutfitNamesModule()
	local Avatar = UseLocalizationFunction({ avatar = "CommonUI.Features.Label.Avatar" }).avatar
	local ItemName = if UseWornOutfitModuleResult and UseCanUseCustomOutfitNamesModuleResult then UseWornOutfitModuleResult.itemName else Avatar
	local IsUsePinnedOutfitIdModuleResultMatch = UsePinnedOutfitIdModuleResult2 == DataStatus.NotReady
	local UseGameNameResult1 = UseGameNameResult or ""
	local UseLocalizationResult = UseLocalizationFunction({
		confirmText = "CommonUI.Controls.Action.OK",
		cancelText = "CommonUI.Controls.Action.Cancel",
		pinErrorText = "Feature.AvatarWorkshop.Message.PinAvatarError",
		unpinErrorText = "Feature.AvatarWorkshop.Message.UnpinAvatarError",
		confirmTitle = {
			"Feature.AvatarWorkshop.Heading.PinAvatarToGame",
			gameName = UseGameNameResult1
		},
		confirmBody = {
			"Feature.AvatarWorkshop.Description.PinAvatarToGame",
			gameName = EscapeRichTextModule(UseGameNameResult1)
		},
		pinnedText = {
			"Feature.AvatarWorkshop.Message.AvatarPinned",
			avatarName = ItemName,
			gameName = UseGameNameResult1
		},
		unpinnedText = {
			"Feature.AvatarWorkshop.Message.AvatarUnpinned",
			avatarName = ItemName,
			gameName = UseGameNameResult1
		}
	})
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local IsUseSignalStateResultAbove = UseSignalStateFunction(Signal) > 0
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseShowToastModuleResult = UseShowToastModule()
	local UseRefResult = ReactModule.useRef(true)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy)
		UseRefResult.current = true
		
		return function()
			-- upvalues: UseRefResult (upval)
			UseRefResult.current = false
		end
	end, {})
	local UseResult = ReactModule.useCallback(function(Title)
		-- upvalues: UseShowToastModuleResult (copy)
		if Title ~= "" then
			UseShowToastModuleResult({
				testId = "avatar-workshop-pin-avatar-toast",
				title = Title
			})
			
			return
		end
	end, { UseShowToastModuleResult })
	local UseResult1 = ReactModule.useCallback(function(Callback, p1, p2)
		-- upvalues: Signal2 (upval), Signal (upval), UseRefResult (copy), UseResult (copy)
		Signal2(Signal() + 1)
		Callback():andThen(function()
			-- upvalues: UseRefResult (upval), UseResult (upval), p1 (copy)
			if UseRefResult.current then
				UseResult(p1)
			end
		end, function()
			-- upvalues: UseRefResult (upval), UseResult (upval), p2 (copy)
			if UseRefResult.current then
				UseResult(p2)
			end
		end):finally(function()
			-- upvalues: Signal2 (upval), Signal (upval)
			Signal2(Signal() - 1)
		end)
	end, { UseResult })
	local IsTextMatch: boolean = Text ~= nil and Text == UsePinnedOutfitIdModuleResult
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UniverseIdModule (copy), Text (copy), UseStartSaveAvatarFlowModuleResult (copy), UseRefResult (copy), UseStateResult2_1 (copy), IsTextMatch (copy), UseResult1 (copy), UseSignalStateResult (copy), UseGameNameResult (copy), UseLocalizationResult (copy), UseResult (copy), UseStateResult2 (copy)
		if not UniverseIdModule then return end
		if not Text then
			UseStartSaveAvatarFlowModuleResult({
				onSaved = function()
					-- upvalues: UseRefResult (upval), UseStateResult2_1 (upval)
					if UseRefResult.current then
						UseStateResult2_1(true)
					end
				end
			})
			
			return
		end
		if IsTextMatch then
			UseResult1(function()
				-- upvalues: UseSignalStateResult (upval), UniverseIdModule (upval), Text (upval)
				return UseSignalStateResult.unpinOutfit(UniverseIdModule, Text)
			end, if UseGameNameResult == nil then "" else UseLocalizationResult.unpinnedText, UseLocalizationResult.unpinErrorText)
			
			return
		end
		if UseGameNameResult == nil then
			UseResult(UseLocalizationResult.pinErrorText)
			
			return
		else
			UseStateResult2(true)
		end
	end, {
		UniverseIdModule, Text, UseStartSaveAvatarFlowModuleResult, IsTextMatch,
		UseGameNameResult, UseSignalStateResult, UseResult1, UseResult,
		UseLocalizationResult.unpinnedText, UseLocalizationResult.pinErrorText,
		UseLocalizationResult.unpinErrorText
	})
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), UniverseIdModule (copy), Text (copy), UseResult1 (copy), UseSignalStateResult (copy), UseLocalizationResult (copy)
		UseStateResult2(false)
		
		if UniverseIdModule and Text then
			UseResult1(function()
				-- upvalues: UseSignalStateResult (upval), UniverseIdModule (upval), Text (upval)
				return UseSignalStateResult.pinOutfit(UniverseIdModule, Text)
			end, UseLocalizationResult.pinnedText, UseLocalizationResult.pinErrorText)
			
			return
		end
	end, {
		UniverseIdModule, Text, UseSignalStateResult, UseResult1,
		UseLocalizationResult.pinnedText, UseLocalizationResult.pinErrorText
	})
	local UseResult4 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(false)
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult1 (copy), Text (copy), UseGameNameResult (copy), UseGameNameResult2 (copy), IsUsePinnedOutfitIdModuleResultMatch (copy), IsUseSignalStateResultAbove (copy), UseStateResult2_1 (copy), UseResult (copy), UseLocalizationResult (copy), UseStateResult2 (copy)
		if not UseStateResult1 or Text == nil then return end
		if UseGameNameResult == nil and UseGameNameResult2 then return end
		if IsUsePinnedOutfitIdModuleResultMatch or IsUseSignalStateResultAbove then return end
		UseStateResult2_1(false)
		
		if UseGameNameResult == nil then
			UseResult(UseLocalizationResult.pinErrorText)
			
			return
		else
			UseStateResult2(true)
		end
	end, {
		UseStateResult1, Text, UseGameNameResult, UseGameNameResult2,
		IsUsePinnedOutfitIdModuleResultMatch, IsUseSignalStateResultAbove, UseResult,
		UseLocalizationResult.pinErrorText
	})
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult1 (copy), UseStateResult2_1 (copy), UseResult (copy), UseLocalizationResult (copy)
		if UseStateResult1 then
			local DelayedThread = task.delay(10, function()
				-- upvalues: UseStateResult2_1 (upval), UseResult (upval), UseLocalizationResult (upval)
				UseStateResult2_1(false)
				UseResult(UseLocalizationResult.pinErrorText)
			end)
			
			return function()
				-- upvalues: DelayedThread (copy)
				task.cancel(DelayedThread)
			end
		else
			return nil
		end
	end, {
		UseStateResult1,
		UseResult,
		UseLocalizationResult.pinErrorText
	})
	
	return {
		isPinVisible = UniverseIdModule ~= nil,
		isPinned = IsTextMatch,
		isPinDisabled = IsUseSignalStateResultAbove or (UseStateResult1 or (if Text == nil then Text ~= nil and (UseGameNameResult == nil and UseGameNameResult2) else IsUsePinnedOutfitIdModuleResultMatch or Text ~= nil and (UseGameNameResult == nil and UseGameNameResult2))),
		onPinActivated = UseResult2,
		isConfirmOpen = UseStateResult,
		confirmTitle = UseLocalizationResult.confirmTitle,
		confirmBody = UseLocalizationResult.confirmBody,
		confirmText = UseLocalizationResult.confirmText,
		cancelText = UseLocalizationResult.cancelText,
		onConfirm = UseResult3,
		onCancel = UseResult4
	}
end