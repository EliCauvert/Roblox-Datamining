-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.6ms ]]

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local DialogTypeModule = require(MomentsCreation.Enums.DialogType)
local _ = require(MomentsCreation.Components.Reframe.ReframePanelView)
local _ = require(MomentsCreation.Reframe.createReframeSession)
local _ = require(MomentsCreation.Types.CreationFlowTypes)
local ReframeModesModule = require(MomentsCreation.Reframe.reframeModes)
local UseCreationFlowStringsModule = require(MomentsCreation.Hooks.useCreationFlowStrings)
local UseCallbackFunction = ReactModule.useCallback
local UseMemoFunction = ReactModule.useMemo
local UseSignalStateFunction = SignalsReactModule.useSignalState
local Config = {
	original = "ReframeModeOriginal",
	follow = "ReframeModeFollow",
	front = "ReframeModeFront",
	above = "ReframeModeAbove",
	orbit = "ReframeModeOrbit",
	drone = "ReframeModeDrone",
	action = "ReframeModeAction"
}

return function(p1)
	-- upvalues: UseCreationFlowStringsModule (copy), UseMemoFunction (copy), SignalsModule (copy), UseSignalStateFunction (copy), ReframeModesModule (copy), UseCallbackFunction (copy), DialogTypeModule (copy), Config (copy)
	local UseCreationFlowStringsModuleResult = UseCreationFlowStringsModule()
	local Playback = p1.preview.playback
	local UseSignalStateResult = UseSignalStateFunction((UseMemoFunction(function()
		-- upvalues: SignalsModule (upval), p1 (copy)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: p1 (upval)
			local ActiveSession = p1.getActiveSession(p2)
			
			return if ActiveSession == nil then nil else ActiveSession.getDraft(p2)
		end)
	end, { p1 }))) or ReframeModesModule.DEFAULT_DRAFT
	local UseSignalStateResult1: number = UseSignalStateFunction(Playback.getDuration)
	local UseSignalStateResult2 = if UseSignalStateResult1 > 0 then UseSignalStateResult1 else nil
	local UseCallbackResult = UseCallbackFunction(function(Callback)
		-- upvalues: p1 (copy), ReframeModesModule (upval)
		local ActiveSession = p1.getActiveSession(false)
		
		if ActiveSession ~= nil then
			ActiveSession.update(Callback(ActiveSession.getDraft(false) or ReframeModesModule.DEFAULT_DRAFT))
		end
	end, { p1 })
	local UseCallbackResult1 = UseCallbackFunction(function(Value)
		-- upvalues: ReframeModesModule (upval), UseCallbackResult (copy)
		if table.find(ReframeModesModule.CROPS, Value) ~= nil then
			UseCallbackResult(function(p2)
				-- upvalues: Value (copy)
				return {
					crop = Value,
					mode = p2.mode,
					distance = p2.distance,
					reverse = p2.reverse
				}
			end)
		end
	end, { UseCallbackResult })
	local UseCallbackResult2 = UseCallbackFunction(function(p2)
		-- upvalues: UseCallbackResult (copy), ReframeModesModule (upval)
		UseCallbackResult(function(p3)
			-- upvalues: ReframeModesModule (upval), p2 (copy)
			return ReframeModesModule.withMode(p3, p2)
		end)
	end, { UseCallbackResult })
	local UseCallbackResult3 = UseCallbackFunction(function(Value)
		-- upvalues: UseCallbackResult (copy)
		UseCallbackResult(function(p2)
			-- upvalues: Value (copy)
			return {
				crop = p2.crop,
				mode = p2.mode,
				distance = math.clamp(Value, 0, 1),
				reverse = p2.reverse
			}
		end)
	end, { UseCallbackResult })
	local UseCallbackResult4 = UseCallbackFunction(function(Reverse)
		-- upvalues: UseCallbackResult (copy)
		UseCallbackResult(function(p2)
			-- upvalues: Reverse (copy)
			return {
				crop = p2.crop,
				mode = p2.mode,
				distance = p2.distance,
				reverse = Reverse
			}
		end)
	end, { UseCallbackResult })
	local UseCallbackResult5 = UseCallbackFunction(function()
		-- upvalues: UseCallbackResult (copy), ReframeModesModule (upval)
		UseCallbackResult(ReframeModesModule.withReset)
	end, { UseCallbackResult })
	local UseCallbackResult6 = UseCallbackFunction(function()
		-- upvalues: p1 (copy), ReframeModesModule (upval), DialogTypeModule (upval)
		local ActiveSession = p1.getActiveSession(false)
		
		if ActiveSession == nil or ReframeModesModule.framesTheSame(ActiveSession.getDraft(false), ActiveSession.getBaseline()) then
			p1.discardActiveTool()
		else
			p1.showModal({
				modalType = DialogTypeModule.ReframeDiscard,
				modalProps = {
					onConfirm = function()
						-- upvalues: p1 (upval)
						p1.dismissModal()
						p1.discardActiveTool()
					end,
					onCancel = p1.dismissModal
				}
			})
		end
	end, { p1 })
	local UseCallbackResult7 = UseCallbackFunction(function()
		-- upvalues: p1 (copy), ReframeModesModule (upval)
		local ActiveSession = p1.getActiveSession(false)
		
		if ActiveSession ~= nil and ActiveSession.getDraft(false) == nil then
			ActiveSession.update(ReframeModesModule.DEFAULT_DRAFT)
		end
		p1.commitActiveTool()
	end, { p1 })
	local Crops = {}
	
	for _, Crop in ReframeModesModule.CROPS do
		table.insert(Crops, { id = Crop, label = Crop })
	end
	local Modes = {}
	
	for _, Mode in ReframeModesModule.MODES do
		table.insert(Modes, {
			id = Mode.id,
			label = UseCreationFlowStringsModuleResult[Config[Mode.id]],
			icon = Mode.icon,
			isDisabled = not ReframeModesModule.isModeEnabled(Mode.id, UseSignalStateResult2) or nil
		})
	end
	local HasAdjustments = ReframeModesModule.hasAdjustments(UseSignalStateResult.mode)
	
	return {
		status = "ready",
		strings = {
			title = UseCreationFlowStringsModuleResult.ReframeTitle,
			save = UseCreationFlowStringsModuleResult.GeneralCtaSave,
			cropHeading = UseCreationFlowStringsModuleResult.ReframeCropHeading,
			cameraHeading = UseCreationFlowStringsModuleResult.ReframeCameraHeading,
			adjustHeading = UseCreationFlowStringsModuleResult.ReframeAdjustHeading,
			reset = UseCreationFlowStringsModuleResult.ReframeReset,
			distance = UseCreationFlowStringsModuleResult.ReframeDistance,
			distanceClose = UseCreationFlowStringsModuleResult.ReframeDistanceClose,
			distanceFar = UseCreationFlowStringsModuleResult.ReframeDistanceFar,
			reverseDirection = UseCreationFlowStringsModuleResult.ReframeReverseDirection
		},
		crops = Crops,
		selectedCrop = UseSignalStateResult.crop,
		onCropSelected = UseCallbackResult1,
		modes = Modes,
		selectedMode = UseSignalStateResult.mode,
		onModeSelected = UseCallbackResult2,
		showAdjustments = HasAdjustments,
		showDistance = HasAdjustments,
		distance = UseSignalStateResult.distance,
		onDistanceChanged = UseCallbackResult3,
		showReverse = ReframeModesModule.isReversible(UseSignalStateResult.mode),
		isReversed = UseSignalStateResult.reverse,
		onReverseChanged = UseCallbackResult4,
		showReset = HasAdjustments and ReframeModesModule.isAdjusted(UseSignalStateResult),
		onReset = UseCallbackResult5,
		onBack = UseCallbackResult6,
		onSave = UseCallbackResult7
	}
end