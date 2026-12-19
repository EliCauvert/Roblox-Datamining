local Parent = script:FindFirstAncestor("TextFeedbackForm").Parent
local TextFeedbackFormDialog = require(Parent.GameTile.Generated.GameTileSheetRoutes).TextFeedbackFormDialog
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent.Signals)

return function(p1)
	-- upvalues: TextFeedbackFormDialog (copy), Parent (copy), SignalsModule (copy), GetRuntimeHostFunction (copy)
	local EntryKey = p1.entryKey
	local PayloadOfResult = if EntryKey == nil then nil else TextFeedbackFormDialog.payloadOf(EntryKey)
	local LocalizationStore = require(Parent.Localization.createLocalizationStore).getLocalizationStore()
	local FeatureGameDetailsLabelTellUsMorePlaceholderText = LocalizationStore.getText("Feature.GameDetails.Label.TellUsMorePlaceholder")
	local CommonUIControlsActionSubmitText = LocalizationStore.getText("CommonUI.Controls.Action.Submit")
	local Signal, Signal2 = SignalsModule.createSignal("")
	local Computed = SignalsModule.createComputed(function(p2): boolean
		-- upvalues: Signal (copy)
		return #Signal(p2) >= 10
	end)
	
	local function onSubmit()
		-- upvalues: PayloadOfResult (copy), Computed (copy), Signal (copy), EntryKey (copy), GetRuntimeHostFunction (upval)
		if PayloadOfResult == nil or not Computed(false) then return end
		local SignalResult = Signal(false)
		
		if EntryKey ~= nil then
			GetRuntimeHostFunction().navigation.dismiss(EntryKey)
		end
		PayloadOfResult.onSubmit(SignalResult)
	end
	
	return {
		dialogTitle = SignalsModule.createComputed(function()
			-- upvalues: PayloadOfResult (copy)
			return if PayloadOfResult == nil then "" else PayloadOfResult.dialogTitle
		end),
		dialogText = SignalsModule.createComputed(function()
			-- upvalues: PayloadOfResult (copy)
			return if PayloadOfResult == nil then nil else PayloadOfResult.dialogText
		end),
		placeholderText = SignalsModule.createComputed(function(p2)
			-- upvalues: PayloadOfResult (copy), FeatureGameDetailsLabelTellUsMorePlaceholderText (copy)
			return (if PayloadOfResult == nil then nil else PayloadOfResult.placeholderText) or FeatureGameDetailsLabelTellUsMorePlaceholderText(p2)
		end),
		textResponse = Signal,
		canSubmit = Computed,
		actions = SignalsModule.createComputed(function(p2)
			-- upvalues: CommonUIControlsActionSubmitText (copy), onSubmit (copy), Computed (copy)
			return {
				{
					variant = "Emphasis",
					text = CommonUIControlsActionSubmitText(p2),
					onActivated = onSubmit,
					isDisabled = not Computed(p2)
				}
			}
		end),
		onTextResponseChanged = function(Text: string)
			-- upvalues: Signal2 (copy)
			Signal2((string.sub(Text, 1, 500)))
		end,
		onSubmit = onSubmit
	}
end