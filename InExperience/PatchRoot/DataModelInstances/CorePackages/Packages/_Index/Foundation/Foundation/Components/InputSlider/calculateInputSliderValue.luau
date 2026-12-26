-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local GetStepGridPositionModule = require(script.Parent.getStepGridPosition)

return function(Value1: number, Scale, Scale1, p1, p2): number
	-- upvalues: GetStepGridPositionModule (copy)
	local Value = Scale * Scale1
	local ScaledSign = math.sign(Value) * math.floor((math.abs(Value)))
	
	if ScaledSign == 0 then
		return (math.clamp(Value1, p2.Min, p2.Max))
	end
	local NewValue = Value1 + ScaledSign
	
	if p1 ~= nil then
		local StepGridPositionModule: number = GetStepGridPositionModule(Value1, p1, p2)
		NewValue = p2.Min + ((if ScaledSign > 0 then math.floor(StepGridPositionModule) else math.ceil(StepGridPositionModule)) + ScaledSign) * p1
	end
	return (math.clamp(NewValue, p2.Min, p2.Max))
end