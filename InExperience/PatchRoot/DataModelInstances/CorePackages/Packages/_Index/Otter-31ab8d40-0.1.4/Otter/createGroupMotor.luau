-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local RunService = game:GetService("RunService")
local AssignModule = require(script.Parent.assign)
local CreateSignalModule = require(script.Parent.createSignal)
local Config = { prototype = {} }
Config.__index = Config.prototype

local function createGroupMotor(List)
	-- upvalues: CreateSignalModule (copy), Config (copy)
	assert(typeof(List) == "table")
	local T = {}
	
	for i, Value in pairs(List) do
		T[i] = { complete = true, value = Value }
	end
	local Metatable = {
		__allComplete = true,
		__running = false,
		__goals = {},
		__states = T,
		__onComplete = CreateSignalModule(),
		__onStep = CreateSignalModule()
	}
	setmetatable(Metatable, Config)
	
	return Metatable
end

function Config.prototype.start(p1)
	-- upvalues: RunService (copy)
	if not p1.__running then
		p1.__connection = RunService.Heartbeat:Connect(function(DeltaTime)
			-- upvalues: p1 (copy)
			p1:step(DeltaTime)
		end)
		p1.__running = true
	end
end

function Config.prototype.stop(p1)
	if p1.__connection ~= nil then
		p1.__connection:Disconnect()
		p1.__running = false
	end
end

function Config.prototype.step(p1, StepResult)
	assert(typeof(StepResult) == "number")
	
	if p1.__allComplete then return end
	local Flag = true
	local T = {}
	
	for i, State in pairs(p1.__states) do
		if not State.complete then
			local Goal = p1.__goals[i]
			
			if Goal == nil then
				State.complete = true
			else
				local StepResult1 = Goal:step(State, StepResult)
				
				if StepResult1 ~= nil then
					State = StepResult1
					p1.__states[i] = StepResult1
				end
			end
			if not State.complete then
				Flag = false
			end
		end
		T[i] = State.value
	end
	local AllComplete = p1.__allComplete
	p1.__allComplete = Flag
	p1.__onStep:fire(T)
	
	if p1.__allComplete and not AllComplete and p1.__running then
		p1:stop()
		p1.__onComplete:fire(T)
	end
end

function Config.prototype.setGoal(p2, List)
	-- upvalues: AssignModule (copy)
	assert(typeof(List) == "table")
	p2.__goals = AssignModule({}, p2.__goals, List)
	
	for i in pairs(List) do
		local State = p2.__states[i]
		
		if State == nil then
			error(("Cannot set goal for the value %s because it doesn't exist"):format((tostring(i))), 2)
		end
		State.complete = false
	end
	p2.__allComplete = false
	p2:start()
end

function Config.prototype.onStep(p3, p4)
	assert(typeof(p4) == "function")
	
	return p3.__onStep:subscribe(p4)
end

function Config.prototype.onComplete(p3, p4)
	assert(typeof(p4) == "function")
	
	return p3.__onComplete:subscribe(p4)
end

function Config.prototype.destroy(p3)
	p3:stop()
end

return createGroupMotor