local BuildExperience = script:FindFirstAncestor("BuildExperience")
local SignalsModule = require(BuildExperience.Parent.Signals)
local FFlagBuildExperienceAnswerFormModule = require(BuildExperience.Flags.FFlagBuildExperienceAnswerForm)
local _ = require(script.Parent.chatTypes)

return function()
	-- upvalues: SignalsModule (copy), FFlagBuildExperienceAnswerFormModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal({
		submittedToolCallIds = {},
		askUserByToolCallId = {},
		planByToolCallId = {},
		devProductByToolCallId = {}
	})
	local Signal1, Signal2_1 = SignalsModule.createSignal({
		onAnswerSelectedByToolCallId = {},
		onAnswerConfirmedByToolCallId = {},
		onAnswerBackByToolCallId = if FFlagBuildExperienceAnswerFormModule then {} else nil,
		onPlanAcceptedByToolCallId = {},
		onDevProductApprovedByToolCallId = {},
		onDevProductRejectedByToolCallId = {}
	})
	
	local function updateOptimistic(Callback: (any) -> ())
		-- upvalues: Signal (copy), Signal2 (copy)
		local SignalResult = Signal(false)
		local config = {
			submittedToolCallIds = table.clone(SignalResult.submittedToolCallIds),
			askUserByToolCallId = table.clone(SignalResult.askUserByToolCallId),
			planByToolCallId = table.clone(SignalResult.planByToolCallId),
			devProductByToolCallId = table.clone(SignalResult.devProductByToolCallId)
		}
		Callback(config)
		Signal2(config)
	end
	
	local function updateActions(Callback: (any) -> ())
		-- upvalues: Signal1 (copy), FFlagBuildExperienceAnswerFormModule (upval), Signal2_1 (copy)
		local SignalResult = Signal1(false)
		local config = {
			onAnswerSelectedByToolCallId = table.clone(SignalResult.onAnswerSelectedByToolCallId),
			onAnswerConfirmedByToolCallId = table.clone(SignalResult.onAnswerConfirmedByToolCallId),
			onAnswerBackByToolCallId = if FFlagBuildExperienceAnswerFormModule then table.clone(SignalResult.onAnswerBackByToolCallId) else nil,
			onPlanAcceptedByToolCallId = table.clone(SignalResult.onPlanAcceptedByToolCallId),
			onDevProductApprovedByToolCallId = table.clone(SignalResult.onDevProductApprovedByToolCallId),
			onDevProductRejectedByToolCallId = table.clone(SignalResult.onDevProductRejectedByToolCallId)
		}
		Callback(config)
		Signal2_1(config)
	end
	
	return {
		getOptimisticLocalTools = Signal,
		getLocalToolActions = Signal1,
		markSubmitted = function(p1)
			-- upvalues: updateOptimistic (copy)
			updateOptimistic(function(p2)
				-- upvalues: p1 (copy)
				p2.submittedToolCallIds[p1] = true
			end)
		end,
		clearSubmitted = function(p1)
			-- upvalues: updateOptimistic (copy)
			updateOptimistic(function(p2)
				-- upvalues: p1 (copy)
				p2.submittedToolCallIds[p1] = nil
			end)
		end,
		setAskUserTool = function(p1)
			-- upvalues: updateOptimistic (copy)
			updateOptimistic(function(p2)
				-- upvalues: p1 (copy)
				p2.askUserByToolCallId[p1.toolCallId] = p1
			end)
		end,
		removeAskUserTool = function(p1)
			-- upvalues: updateOptimistic (copy)
			updateOptimistic(function(p2)
				-- upvalues: p1 (copy)
				p2.askUserByToolCallId[p1] = nil
			end)
		end,
		setPlanTool = function(p1)
			-- upvalues: updateOptimistic (copy)
			updateOptimistic(function(p2)
				-- upvalues: p1 (copy)
				p2.planByToolCallId[p1.toolCallId] = p1
			end)
		end,
		removePlanTool = function(p1)
			-- upvalues: updateOptimistic (copy)
			updateOptimistic(function(p2)
				-- upvalues: p1 (copy)
				p2.planByToolCallId[p1] = nil
			end)
		end,
		setAnswerAction = function(p1, p2, p3, p4)
			-- upvalues: updateActions (copy), FFlagBuildExperienceAnswerFormModule (upval)
			updateActions(function(p5)
				-- upvalues: p1 (copy), p2 (copy), p3 (copy), FFlagBuildExperienceAnswerFormModule (upval), p4 (copy)
				p5.onAnswerSelectedByToolCallId[p1] = p2
				
				if p3 == nil then
					p5.onAnswerConfirmedByToolCallId[p1] = nil
				else
					p5.onAnswerConfirmedByToolCallId[p1] = p3
				end
				if FFlagBuildExperienceAnswerFormModule then
					if p4 ~= nil then
						p5.onAnswerBackByToolCallId[p1] = p4
						
						return
					end
					p5.onAnswerBackByToolCallId[p1] = nil
				end
			end)
		end,
		removeAnswerAction = function(p1)
			-- upvalues: updateActions (copy), FFlagBuildExperienceAnswerFormModule (upval)
			updateActions(function(p2)
				-- upvalues: p1 (copy), FFlagBuildExperienceAnswerFormModule (upval)
				p2.onAnswerSelectedByToolCallId[p1] = nil
				p2.onAnswerConfirmedByToolCallId[p1] = nil
				
				if FFlagBuildExperienceAnswerFormModule then
					p2.onAnswerBackByToolCallId[p1] = nil
				end
			end)
		end,
		setPlanAction = function(p1, p2)
			-- upvalues: updateActions (copy)
			updateActions(function(p3)
				-- upvalues: p1 (copy), p2 (copy)
				p3.onPlanAcceptedByToolCallId[p1] = p2
			end)
		end,
		removePlanAction = function(p1)
			-- upvalues: updateActions (copy)
			updateActions(function(p2)
				-- upvalues: p1 (copy)
				p2.onPlanAcceptedByToolCallId[p1] = nil
			end)
		end,
		setDevProductTool = function(p1)
			-- upvalues: updateOptimistic (copy)
			updateOptimistic(function(p2)
				-- upvalues: p1 (copy)
				p2.devProductByToolCallId[p1.toolCallId] = p1
			end)
		end,
		removeDevProductTool = function(p1)
			-- upvalues: updateOptimistic (copy)
			updateOptimistic(function(p2)
				-- upvalues: p1 (copy)
				p2.devProductByToolCallId[p1] = nil
			end)
		end,
		setDevProductAction = function(p1, p2, p3)
			-- upvalues: updateActions (copy)
			updateActions(function(p4)
				-- upvalues: p1 (copy), p2 (copy), p3 (copy)
				p4.onDevProductApprovedByToolCallId[p1] = p2
				p4.onDevProductRejectedByToolCallId[p1] = p3
			end)
		end,
		removeDevProductAction = function(p1)
			-- upvalues: updateActions (copy)
			updateActions(function(p2)
				-- upvalues: p1 (copy)
				p2.onDevProductApprovedByToolCallId[p1] = nil
				p2.onDevProductRejectedByToolCallId[p1] = nil
			end)
		end
	}
end