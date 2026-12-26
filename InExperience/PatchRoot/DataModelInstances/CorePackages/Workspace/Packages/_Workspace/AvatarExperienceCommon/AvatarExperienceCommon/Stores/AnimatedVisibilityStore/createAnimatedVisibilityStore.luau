-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local SignalsModule = require(Parent.Signals)
local OtterModule = require(Parent.Otter)
local Config = {
	dampingRatio = 1,
	frequency = 3,
	restingVelocityLimit = 0.1,
	restingPositionLimit = 0.1
}

return function(p1)
	-- upvalues: SignalsModule (copy), OtterModule (copy), Config (copy)
	local p2 = p1 or 1
	local Signal, Signal2 = SignalsModule.createSignal(p2)
	local Signal1, Signal2_1 = SignalsModule.createSignal(false)
	local Signal3, Signal2_2 = SignalsModule.createSignal(p2 > 0.5)
	local SingleMotor = OtterModule.createSingleMotor(p2)
	SingleMotor:onStep(function(p3)
		-- upvalues: Signal2 (copy)
		Signal2(p3)
	end)
	SingleMotor:onComplete(function()
		-- upvalues: Signal2_1 (copy)
		Signal2_1(false)
	end)
	
	return {
		getVisibilityRatio = Signal,
		getIsVisible = Signal3,
		getIsAnimating = Signal1,
		show = function()
			-- upvalues: Signal2_2 (copy), Signal2_1 (copy), SingleMotor (copy), OtterModule (upval), Config (copy)
			Signal2_2(true)
			Signal2_1(true)
			SingleMotor:setGoal(OtterModule.spring(1, Config))
		end,
		hide = function()
			-- upvalues: Signal2_2 (copy), Signal2_1 (copy), SingleMotor (copy), OtterModule (upval), Config (copy)
			Signal2_2(false)
			Signal2_1(true)
			SingleMotor:setGoal(OtterModule.spring(0, Config))
		end,
		destroy = function()
			-- upvalues: SingleMotor (copy)
			SingleMotor:destroy()
		end
	}
end