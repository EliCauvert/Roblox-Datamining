local StartAutoFocusModule = require(script.Parent.Parent.startAutoFocus)
local AutoFocusGateModule = require(script.Parent.autoFocusGate)

local function startAttempt(p1, Targets, FocusedGuiObject)
	-- upvalues: StartAutoFocusModule (copy)
	local function v3() end
	
	local function restartCycle()
		-- upvalues: v3 (ref), StartAutoFocusModule (upval), p1 (copy), Targets (copy)
		v3()
		v3 = StartAutoFocusModule(p1.clock, Targets, p1.coreGuiInterface.getSelection, p1.autoFocusInto)
	end
	
	v3()
	v3 = StartAutoFocusModule(p1.clock, Targets, p1.coreGuiInterface.getSelection, p1.autoFocusInto)
	local DelayResult = p1.clock.delay(5, function()
		-- upvalues: Targets (copy), FocusedGuiObject (copy), p1 (copy), v3 (ref), StartAutoFocusModule (upval)
		local config = {
			targets = Targets,
			focusedGuiObject = FocusedGuiObject,
			selectedCoreObject = p1.coreGuiInterface.getSelection(),
			selectedObject = p1.playerGuiInterface.getSelection()
		}
		
		for i in table.clone(p1.failureListeners) do
			i(config)
		end
		p1.hasLostFocus = true
		v3()
		v3 = StartAutoFocusModule(p1.clock, Targets, p1.coreGuiInterface.getSelection, p1.autoFocusInto)
	end)
	
	local function DelayResult1() end
	
	local OnExperienceLeaveResult = p1.onExperienceLeave(function()
		-- upvalues: DelayResult1 (ref), p1 (copy), restartCycle (copy)
		DelayResult1()
		DelayResult1 = p1.clock.delay(5, restartCycle)
	end)
	
	function p1.cancelAttempt()
		-- upvalues: v3 (ref), DelayResult (copy), DelayResult1 (ref), OnExperienceLeaveResult (copy)
		v3()
		DelayResult()
		DelayResult1()
		OnExperienceLeaveResult()
	end
end

return {
	apply = function(p2, p3)
		if p3.selection ~= nil and p2.hasLostFocus then
			p2.hasLostFocus = false
			
			for i in table.clone(p2.recoveryListeners) do
				i()
			end
		end
	end,
	settle = function(p4, p5)
		-- upvalues: AutoFocusGateModule (copy), startAttempt (copy)
		p5.shouldAutoFocus = AutoFocusGateModule.shouldAutoFocus(p4, p5)
		
		if p5.didTargetsChange or (p5.selection ~= p4.lastSelection or p5.shouldAutoFocus ~= p4.isLastShouldAutoFocus) then
			p4.cancelAttempt()
			
			function p4.cancelAttempt() end
			
			if p5.shouldAutoFocus then
				startAttempt(p4, p5.targets, p5.selection)
			end
		end
	end,
	start = function(p4)
		return function()
			-- upvalues: p4 (copy)
			p4.cancelAttempt()
		end
	end
}