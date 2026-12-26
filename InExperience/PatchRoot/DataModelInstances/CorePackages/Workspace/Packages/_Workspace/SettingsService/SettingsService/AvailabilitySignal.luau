-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local Parent = script.Parent
local _ = require(Parent.Types)
local ValueChangedSignalModule = require(Parent.ValueChangedSignal)
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: ValueChangedSignalModule (copy)
	return ValueChangedSignalModule.new(p1)
end

return Module