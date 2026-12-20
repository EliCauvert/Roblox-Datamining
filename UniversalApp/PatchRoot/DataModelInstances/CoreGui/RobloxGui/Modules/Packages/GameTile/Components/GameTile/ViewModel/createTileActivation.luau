local Parent = script:FindFirstAncestor("Components").Parent.Parent

local function _()
	-- upvalues: Parent (copy)
	require(Parent.DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics).reportError("GameTileMissingTriggerFeedback", "useTriggerGameTileFeedbackCallbacks called without triggerFeedbackFn; interaction feedback is disabled")
end

return function(p1, Callback1, Callback)
	-- upvalues: Parent (copy)
	local Idle = nil
	
	local function _()
		-- upvalues: p1 (copy), Parent (upval), Idle (ref)
		local TriggerFeedbackFunction: (any, any) -> () = p1.peekInputs().triggerFeedback
		
		if not TriggerFeedbackFunction then
			require(Parent.DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics).reportError("GameTileMissingTriggerFeedback", "useTriggerGameTileFeedbackCallbacks called without triggerFeedbackFn; interaction feedback is disabled")
			
			return
		end
		if Idle == Enum.GuiState.Press then
			TriggerFeedbackFunction("Default", "Release")
		end
		Idle = Enum.GuiState.Idle
	end
	
	return {
		onActivated = function()
			-- upvalues: Callback (copy), Callback1 (copy), p1 (copy), Parent (upval), Idle (ref)
			local CallbackResult: (any) -> () = Callback()
			
			if CallbackResult then
				CallbackResult(Callback1())
			end
			local TriggerFeedbackFunction: (any, any) -> () = p1.peekInputs().triggerFeedback
			
			if not TriggerFeedbackFunction then
				require(Parent.DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics).reportError("GameTileMissingTriggerFeedback", "useTriggerGameTileFeedbackCallbacks called without triggerFeedbackFn; interaction feedback is disabled")
				
				return
			end
			if Idle == Enum.GuiState.Press then
				TriggerFeedbackFunction("Default", "Release")
			end
			Idle = Enum.GuiState.Idle
		end,
		onGuiStateChanged = function(p2)
			-- upvalues: p1 (copy), Parent (upval), Idle (ref)
			local TriggerFeedbackFunction: (any, any) -> () = p1.peekInputs().triggerFeedback
			
			if not TriggerFeedbackFunction then
				require(Parent.DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics).reportError("GameTileMissingTriggerFeedback", "useTriggerGameTileFeedbackCallbacks called without triggerFeedbackFn; interaction feedback is disabled")
				
				return
			end
			local GuiState = p2.GuiState
			
			if Idle == Enum.GuiState.Press then
				TriggerFeedbackFunction("Default", "Release")
			end
			if GuiState == Enum.GuiState.Hover then
				TriggerFeedbackFunction("Default", "Hover")
			end
			if GuiState == Enum.GuiState.Press then
				TriggerFeedbackFunction("Default", "Press")
			end
			Idle = GuiState
		end
	}
end