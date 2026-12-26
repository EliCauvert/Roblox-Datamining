-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local FontScalesModule = require(script:FindFirstAncestor("Foundation").Components.Text.FontScales)

return function(Value: number, A: number, B: number): number
	-- upvalues: FontScalesModule (copy)
	if Value <= 0 or A <= 0 then
		return 0
	end
	if B <= 1 then
		B = 1
	end
	local Floored = math.floor(Value)
	local Value1 = 0
	local FontScalesModuleEntry = FontScalesModule[Font.fromEnum(Enum.Font.BuilderSans).Family]
	
	if FontScalesModuleEntry ~= nil then
		Value1 = (Floored / FontScalesModuleEntry * (B * FontScalesModuleEntry) - Floored) / 2
	end
	return math.ceil((A - 1) * B * Floored) + Floored + (if Value1 >= 1 then math.ceil(Value1) else math.floor(Value1))
end