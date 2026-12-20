local Parent = script:FindFirstAncestor("NotInterestedFeedback").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent.Signals)
local CreateSignalMapModule = require(Parent.Data.createSignalMap)

local function _()
	-- upvalues: Parent (copy)
	return require(Parent.GameTile.notInterestedFeedback)
end

return function(p1)
	-- upvalues: Parent (copy), CreateSignalMapModule (copy), SignalsModule (copy), GetRuntimeHostFunction (copy)
	local LocalizationStore = require(Parent.Localization.createLocalizationStore).getLocalizationStore()
	local SignalMapModule = CreateSignalMapModule({})
	local Signal, Signal2 = SignalsModule.createSignal("")
	local Flag = false
	
	local function _()
		-- upvalues: p1 (copy)
		return p1.routeParameters(false)
	end
	
	local function selection(GetResult)
		-- upvalues: Parent (upval)
		local Flag = false
		local Flag1 = false
		
		for _, cHECKBOXITEM in require(Parent.GameTile.notInterestedFeedback).CHECKBOX_ITEMS do
			if GetResult[cHECKBOXITEM.id] then
				if cHECKBOXITEM.triggersOtherTextbox then
					Flag1 = true
				else
					Flag = true
				end
			end
		end
		return Flag, Flag1
	end
	
	p1.setDismissHandler(function()
		-- upvalues: Flag (ref), Parent (upval), p1 (copy)
		if not Flag then
			require(Parent.GameTile.notInterestedFeedback).closed(p1.routeParameters(false), false)
		end
	end)
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: selection (copy), SignalMapModule (copy), Signal (copy)
		local SelectionResult, SelectionResult2 = selection(SignalMapModule.get(p2))
		
		return (not SelectionResult2 or #Signal(p2) >= 10) and (SelectionResult or SelectionResult2)
	end)
	local CommonUIControlsActionSubmitText = LocalizationStore.getText("CommonUI.Controls.Action.Submit")
	
	local function onSubmit()
		-- upvalues: Computed (copy), Parent (upval), p1 (copy), SignalMapModule (copy), Signal (copy), Flag (ref), GetRuntimeHostFunction (upval)
		if Computed(false) then
			local NotInterestedFeedbackModule = require(Parent.GameTile.notInterestedFeedback)
			local RouteParametersResult = p1.routeParameters(false)
			local GetResult = SignalMapModule.get(false)
			local SignalResult = Signal(false)
			Flag = true
			NotInterestedFeedbackModule.closed(RouteParametersResult, true)
			GetRuntimeHostFunction().navigation.goBack()
			NotInterestedFeedbackModule.submit(RouteParametersResult, GetResult, SignalResult)
			
			return
		end
	end
	
	return {
		dialogText = LocalizationStore.getText(require(Parent.GameTile.notInterestedFeedback).DIALOG_TEXT_KEY),
		checkboxListTitle = LocalizationStore.getText(require(Parent.GameTile.notInterestedFeedback).CHECKBOX_LIST_TITLE_KEY),
		items = SignalsModule.createComputed(function(p2)
			-- upvalues: SignalMapModule (copy), Parent (upval), LocalizationStore (copy)
			local GetResult = SignalMapModule.get(p2)
			local List = {}
			
			for _, cHECKBOXITEM in require(Parent.GameTile.notInterestedFeedback).CHECKBOX_ITEMS do
				table.insert(List, {
					id = cHECKBOXITEM.id,
					text = LocalizationStore.getText(cHECKBOXITEM.textKey)(p2),
					isChecked = GetResult[cHECKBOXITEM.id] == true
				})
			end
			return List
		end),
		isOtherSelected = SignalsModule.createComputed(function(p3)
			-- upvalues: selection (copy), SignalMapModule (copy)
			local _, SelectionResult2 = selection(SignalMapModule.get(p3))
			
			return SelectionResult2
		end),
		textResponse = Signal,
		placeholderText = LocalizationStore.getText("Feature.GameDetails.Label.TellUsMorePlaceholder"),
		canSubmit = Computed,
		actions = SignalsModule.createComputed(function(p3)
			-- upvalues: CommonUIControlsActionSubmitText (copy), onSubmit (copy), Computed (copy)
			return {
				{
					variant = "Standard",
					text = CommonUIControlsActionSubmitText(p3),
					onActivated = onSubmit,
					isDisabled = not Computed(p3)
				}
			}
		end),
		onItemToggled = function(p3)
			-- upvalues: SignalMapModule (copy)
			SignalMapModule.set(p3, not SignalMapModule.get(false)[p3])
		end,
		onTextResponseChanged = function(Text: string)
			-- upvalues: Signal2 (copy)
			Signal2((string.sub(Text, 1, 500)))
		end,
		onSubmit = onSubmit
	}
end