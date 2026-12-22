local Parent = script:FindFirstAncestor("InteractionFeedback").Parent
local ActionMapModule = require(Parent.Adaptivity.Input.actionMap)
local InteractionFeedbackAnalyticsModule = require(script.Parent.InteractionFeedbackAnalytics)
local HapticEffectModule = require(script.Parent.hapticEffect)

return function(p1, p2)
	-- upvalues: ActionMapModule (copy), Parent (copy), HapticEffectModule (copy), InteractionFeedbackAnalyticsModule (copy)
	local CreateResults = {}
	local Flag = false
	local LaserPointerTriggeredConnection = game:GetService("VRService").LaserPointerTriggered:Connect(function(Input)
		-- upvalues: ActionMapModule (upval), Flag (ref)
		local VrHandOfResult = ActionMapModule.vrHandOf(Input.KeyCode)
		
		if VrHandOfResult == "Right" then
			Flag = false
			
			return
		end
		if VrHandOfResult == "Left" then
			Flag = true
		end
	end)
	
	local function currentConfig()
		-- upvalues: Parent (upval), p1 (copy)
		local v1 = require(Parent.Adaptivity.Input.getInputStore)()
		
		if v1.getUsesSpatialLayout(false) then
			return p1.spatial, true
		end
		local LastInput = v1.getLastInput(false)
		
		if LastInput == "Touch" then
			return p1.touch, false
		elseif LastInput == "Directional" then
			return p1.directional, false
		else
			return p1.pointer, false
		end
	end
	
	local function triggerHaptic(Haptic, p3, ContextKey, InteractionType, p4, p5)
		-- upvalues: CreateResults (copy), HapticEffectModule (upval), Flag (ref), InteractionFeedbackAnalyticsModule (upval)
		local CreateResult = CreateResults[Haptic]
		
		if CreateResult == nil then
			CreateResult = HapticEffectModule.create(Haptic)
			CreateResults[Haptic] = CreateResult
		end
		CreateResult.Position = if p3 and Flag then vector.create(-1, 0, 0) else vector.create(0, 0, 0)
		CreateResult.Radius = if p3 then 0.1 else 100
		CreateResult:Play()
		
		if p4 ~= nil then
			local HapticStrength: number = UserSettings():GetService("UserGameSettings").HapticStrength
			local IsHapticStrengthAbove = HapticStrength > 0
			local config = {
				hapticType = Haptic.Name,
				contextKey = ContextKey,
				interactionType = InteractionType,
				hapticEnabledByUser = IsHapticStrengthAbove,
				hapticStrength = HapticStrength
			}
			local P8 = p5 or {}
			for i, value in P8 do
				config[i] = value
			end
			config.hapticEnabledByUser = IsHapticStrengthAbove
			config.hapticStrength = HapticStrength
			InteractionFeedbackAnalyticsModule.sendHapticTriggerAttempt(p4, config)
		end
	end
	
	return {
		triggerFeedback = function(ContextKey, InteractionType, p6, p7)
			-- upvalues: currentConfig (copy), p2 (copy), triggerHaptic (copy)
			local CurrentConfigResult, CurrentConfigResult2 = currentConfig()
			local CurrentConfigResultEntry = CurrentConfigResult[ContextKey]
			local CurrentConfigResultEntry1 = if CurrentConfigResultEntry then CurrentConfigResultEntry[InteractionType] else nil
			
			if CurrentConfigResultEntry1 == nil then return end
			if CurrentConfigResultEntry1.Sound ~= nil and p2 ~= nil then
				p2.playSound(CurrentConfigResultEntry1.Sound)
			end
			if CurrentConfigResultEntry1.Haptic ~= nil then
				triggerHaptic(CurrentConfigResultEntry1.Haptic, CurrentConfigResult2, ContextKey, InteractionType, p6, p7)
			end
		end,
		destroy = function()
			-- upvalues: LaserPointerTriggeredConnection (copy), CreateResults (copy)
			LaserPointerTriggeredConnection:Disconnect()
			
			for _, createResult in CreateResults do
				createResult:Destroy()
			end
			table.clear(CreateResults)
		end
	}
end