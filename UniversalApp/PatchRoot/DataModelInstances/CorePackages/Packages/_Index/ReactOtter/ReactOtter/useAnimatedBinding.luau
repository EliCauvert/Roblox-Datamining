-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script.Parent.Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.Otter)
local UseMotorModule = require(script.Parent.useMotor)

return function(p1, p2)
	-- upvalues: ReactModule (copy), UseMotorModule (copy)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(p1)
	
	return UseBindingResult, (UseMotorModule(p1, UseBindingResult2, p2))
end