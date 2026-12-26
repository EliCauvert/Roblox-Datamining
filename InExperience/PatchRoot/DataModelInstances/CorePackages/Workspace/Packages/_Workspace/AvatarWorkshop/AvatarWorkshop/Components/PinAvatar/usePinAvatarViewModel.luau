-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.6ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local LocalizationModule = require(Parent.Localization)
local DataHydrationModule = require(Parent.DataHydration)
local GameGetGameInfoStoreModule = require(Parent.DataHydration.GameGetGameInfoStore)
local FFlagAXAvatarWorkshopDecodeStringOutfitIdModule = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopDecodeStringOutfitId)
local FFlagAXAvatarWorkshopPinningModule = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopPinning)
local UsePinnedOutfitIdModule = require(AvatarWorkshop.Hooks.usePinnedOutfitId)
local UseCanUseCustomOutfitNamesModule = require(AvatarWorkshop.Hooks.useCanUseCustomOutfitNames)
local UseShowToastModule = require(AvatarWorkshop.Hooks.useShowToast)
local UseStartSaveAvatarFlowModule = require(AvatarWorkshop.Hooks.useStartSaveAvatarFlow)
local UseWornOutfitModule = require(AvatarWorkshop.Hooks.useWornOutfit)
local PinnedOutfitGetPinnedOutfitStoreModule = require(Parent.DataHydration.PinnedOutfitGetPinnedOutfitStore)
local GetWornOutfitStoreModule = require(AvatarWorkshop.Stores.Getters.getWornOutfitStore)
local EscapeRichTextModule = require(AvatarWorkshop.Utils.escapeRichText)
local GetUniverseIdModule = require(AvatarWorkshop.Utils.getUniverseId)
local _ = require(script.Parent.PinAvatarView)
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local UseSignalStateFunction = SignalsReactModule.useSignalState
local DataStatus = DataHydrationModule.DataStatus
local Signal, Signal2 = SignalsModule.createSignal(0)
local Count = 0
local Computed = SignalsModule.createComputed(function()
	return nil
end)

local function outfitIdToString(p1): string
	return string.format("%.0f", p1)
end

local function useGameName(p1)
	-- upvalues: GameGetGameInfoStoreModule (copy), UseSignalStateFunction (copy), Computed (copy), DataStatus (copy)
	local AndFetchGameInfo = if p1 then GameGetGameInfoStoreModule(false).getAndFetchGameInfo(p1) else nil
	local UseSignalStateResult = UseSignalStateFunction(if AndFetchGameInfo then AndFetchGameInfo.data else Computed)
	
	return if UseSignalStateResult then UseSignalStateResult.name else nil, UseSignalStateFunction(if AndFetchGameInfo then AndFetchGameInfo.status else Computed) == DataStatus.NotReady
end

return function()
	-- upvalues: GetUniverseIdModule (copy), UseSignalStateFunction (copy), PinnedOutfitGetPinnedOutfitStoreModule (copy), UsePinnedOutfitIdModule (copy), UseWornOutfitModule (copy), FFlagAXAvatarWorkshopPinningModule (copy), GetWornOutfitStoreModule (copy), UseStartSaveAvatarFlowModule (copy), useGameName (copy), UseCanUseCustomOutfitNamesModule (copy), UseLocalizationFunction (copy), DataStatus (copy), EscapeRichTextModule (copy), ReactModule (copy), Signal (copy), UseShowToastModule (copy), Signal2 (copy), Count (ref), FFlagAXAvatarWorkshopDecodeStringOutfitIdModule (copy)
	local UniverseIdModule = GetUniverseIdModule()
	local UseSignalStateResult = UseSignalStateFunction(PinnedOutfitGetPinnedOutfitStoreModule)
	local UsePinnedOutfitIdModuleResult, UsePinnedOutfitIdModuleResult2 = UsePinnedOutfitIdModule(UniverseIdModule)
	local UseWornOutfitModuleResult = UseWornOutfitModule(if FFlagAXAvatarWorkshopPinningModule then UsePinnedOutfitIdModuleResult else nil)
	local Text = if UseWornOutfitModuleResult then tostring(UseWornOutfitModuleResult.itemId) else nil
	local UseSignalStateResult1 = UseSignalStateFunction(GetWornOutfitStoreModule)
	local UseSignalStateResult2 = UseSignalStateFunction(UseSignalStateResult1.getIsSearchComplete)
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
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local IsUseSignalStateResultAbove = UseSignalStateFunction(Signal) > 0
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
	ReactModule.useEffect(function()
		-- upvalues: UniverseIdModule (copy), Text (copy), UseSignalStateResult1 (copy)
		if UniverseIdModule == nil or Text ~= nil then
			return function() end
		else
			return UseSignalStateResult1.fetchRemainingPages()
		end
	end, {
		UniverseIdModule,
		UseSignalStateResult1,
		Text == nil,
		UseSignalStateResult2
	})
	local UseResult = ReactModule.useCallback(function(Title)
		-- upvalues: UseShowToastModuleResult (copy)
		if Title ~= "" then
			UseShowToastModuleResult({
				testId = "avatar-workshop-pin-avatar-toast",
				title = Title
			})
		end
	end, { UseShowToastModuleResult })
	local UseResult1 = ReactModule.useCallback(function(Callback, p1, p2)
		-- upvalues: Signal2 (upval), Signal (upval), FFlagAXAvatarWorkshopPinningModule (upval), Count (upval), UseRefResult (copy), UseResult (copy)
		Signal2(Signal() + 1)
		
		if FFlagAXAvatarWorkshopPinningModule then
			Count += 1
		end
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
	
	return {
		isPinVisible = UniverseIdModule ~= nil,
		isPinned = IsTextMatch,
		isPinDisabled = IsUseSignalStateResultAbove or ((if Text == nil then Text == nil and not UseSignalStateResult2 else IsUsePinnedOutfitIdModuleResultMatch or Text == nil and not UseSignalStateResult2) or UseGameNameResult == nil and UseGameNameResult2),
		onPinActivated = ReactModule.useCallback(function()
			-- upvalues: UniverseIdModule (copy), Text (copy), UseGameNameResult (copy), UseResult (copy), UseLocalizationResult (copy), UseStateResult2_1 (copy), IsTextMatch (copy), UseResult1 (copy), UseSignalStateResult (copy), UseStateResult2 (copy)
			if not UniverseIdModule then return end
			if Text then
				if IsTextMatch then
					UseResult1(function()
						-- upvalues: UseSignalStateResult (upval), UniverseIdModule (upval), Text (upval)
						return UseSignalStateResult.unpinOutfit(UniverseIdModule, Text)
					end, if UseGameNameResult == nil then "" else UseLocalizationResult.unpinnedText, UseLocalizationResult.unpinErrorText)
					
					return
				end
				if UseGameNameResult == nil then
					UseResult(UseLocalizationResult.pinErrorText)
				else
					UseStateResult2(true)
				end
			elseif UseGameNameResult == nil then
				UseResult(UseLocalizationResult.pinErrorText)
			else
				UseStateResult2_1(true)
			end
		end, {
			UniverseIdModule, Text, IsTextMatch, UseGameNameResult, UseSignalStateResult,
			UseResult1, UseResult, UseLocalizationResult.unpinnedText,
			UseLocalizationResult.pinErrorText, UseLocalizationResult.unpinErrorText
		}),
		isConfirmOpen = UseStateResult,
		confirmTitle = UseLocalizationResult.confirmTitle,
		confirmBody = UseLocalizationResult.confirmBody,
		confirmText = UseLocalizationResult.confirmText,
		cancelText = UseLocalizationResult.cancelText,
		onConfirm = ReactModule.useCallback(function()
			-- upvalues: UseStateResult2 (copy), UniverseIdModule (copy), Text (copy), UseResult1 (copy), UseSignalStateResult (copy), UseLocalizationResult (copy)
			UseStateResult2(false)
			
			if UniverseIdModule and Text then
				UseResult1(function()
					-- upvalues: UseSignalStateResult (upval), UniverseIdModule (upval), Text (upval)
					return UseSignalStateResult.pinOutfit(UniverseIdModule, Text)
				end, UseLocalizationResult.pinnedText, UseLocalizationResult.pinErrorText)
			end
		end, {
			UniverseIdModule, Text, UseSignalStateResult, UseResult1,
			UseLocalizationResult.pinnedText, UseLocalizationResult.pinErrorText
		}),
		onCancel = ReactModule.useCallback(function()
			-- upvalues: UseStateResult2 (copy)
			UseStateResult2(false)
		end, {}),
		isAddFirstOpen = UseStateResult1,
		addFirstGameName = UseGameNameResult1,
		onAddFirstConfirm = ReactModule.useCallback(function()
			-- upvalues: UseStateResult2_1 (copy), Count (upval), UseStartSaveAvatarFlowModuleResult (copy), FFlagAXAvatarWorkshopPinningModule (upval), UniverseIdModule (copy), UseRefResult (copy), UseResult (copy), UseLocalizationResult (copy), UseResult1 (copy), UseSignalStateResult (copy), FFlagAXAvatarWorkshopDecodeStringOutfitIdModule (upval)
			UseStateResult2_1(false)
			local Count1 = Count
			UseStartSaveAvatarFlowModuleResult({
				onSaved = function(p1)
					-- upvalues: FFlagAXAvatarWorkshopPinningModule (upval), Count (upval), Count1 (copy), UniverseIdModule (upval), UseRefResult (upval), UseResult (upval), UseLocalizationResult (upval), UseResult1 (upval), UseSignalStateResult (upval), FFlagAXAvatarWorkshopDecodeStringOutfitIdModule (upval)
					if FFlagAXAvatarWorkshopPinningModule and Count ~= Count1 then return end
					if p1 ~= nil and UniverseIdModule ~= nil then
						UseResult1(function()
							-- upvalues: UseSignalStateResult (upval), UniverseIdModule (upval), FFlagAXAvatarWorkshopDecodeStringOutfitIdModule (upval), p1 (copy)
							return UseSignalStateResult.pinOutfit(UniverseIdModule, if FFlagAXAvatarWorkshopDecodeStringOutfitIdModule then string.format("%.0f", p1) else tostring(p1))
						end, UseLocalizationResult.pinnedText, UseLocalizationResult.pinErrorText)
						
						return
					end
					if UseRefResult.current then
						UseResult(UseLocalizationResult.pinErrorText)
					end
				end
			})
		end, {
			UniverseIdModule, UseStartSaveAvatarFlowModuleResult, UseSignalStateResult,
			UseResult1, UseResult, UseLocalizationResult.pinnedText,
			UseLocalizationResult.pinErrorText
		}),
		onAddFirstCancel = ReactModule.useCallback(function()
			-- upvalues: UseStateResult2_1 (copy)
			UseStateResult2_1(false)
		end, {})
	}
end