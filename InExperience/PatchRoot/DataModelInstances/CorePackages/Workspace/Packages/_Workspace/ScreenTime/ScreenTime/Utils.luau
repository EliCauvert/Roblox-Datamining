-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("ScreenTime").Parent
local ArgCheckModule = require(Parent.ArgCheck)
local Logging = require(Parent.AppCommonLib).Logging

return {
	globalGetter = nil,
	globalSetter = nil,
	new = function(Module, p1)
		-- upvalues: ArgCheckModule (copy)
		ArgCheckModule.isType(p1.globalGetter, "function", "globalGetter")
		ArgCheckModule.isType(p1.globalSetter, "function", "globalSetter")
		local Data = {
			globalGetter = p1.globalGetter,
			globalSetter = p1.globalSetter
		}
		setmetatable(Data, Module)
		Module.__index = Module
		
		return Data
	end,
	isLockedOut = function(p1): boolean
		-- upvalues: ArgCheckModule (copy)
		ArgCheckModule.isType(p1.globalGetter, "function", "globalGetter")
		
		return p1.globalGetter("ScreenTime.lockedOut") == "true"
	end,
	setLockedOut = function(p1)
		-- upvalues: Logging (copy), ArgCheckModule (copy)
		Logging.warn("Utils setLockedOut")
		ArgCheckModule.isType(p1.globalSetter, "function", "globalSetter")
		p1.globalSetter("ScreenTime.lockedOut", "true")
	end
}