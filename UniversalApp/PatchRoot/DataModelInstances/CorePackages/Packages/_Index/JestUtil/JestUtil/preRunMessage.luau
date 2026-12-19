local Parent = script.Parent.Parent
local ChalkLuaModule = require(Parent.ChalkLua)
local DefaultFunction = require(script.Parent.clearLine).default
local Default = require(script.Parent.isInteractive).default
local _ = require(Parent.RobloxShared)

return {
	print = function(p1)
		-- upvalues: Default (copy), ChalkLuaModule (copy)
		if Default then
			p1:write(ChalkLuaModule.bold.dim("Determining test suites to run..."))
		end
	end,
	remove = function(p1)
		-- upvalues: Default (copy), DefaultFunction (copy)
		if Default then
			DefaultFunction(p1)
		end
	end
}