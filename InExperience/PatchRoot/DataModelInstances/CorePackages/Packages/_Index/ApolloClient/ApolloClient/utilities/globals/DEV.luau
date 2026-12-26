-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Boolean = require(script.Parent.Parent.Parent.Parent.LuauPolyfill).Boolean
local Default = require(script.Parent.Parent.common.global).default

local function getDEV()
	-- upvalues: Boolean (copy), Default (copy)
	local _, Result = xpcall(function()
		-- upvalues: Boolean (upval)
		return Boolean.toJSBoolean(_G.__DEV__)
	end, function()
		-- upvalues: Default (upval)
		Default.__DEV__ = true
		
		return Default.__DEV__
	end)
	
	return Result
end

local _, Result = xpcall(function()
	-- upvalues: Boolean (copy)
	return Boolean.toJSBoolean(_G.__DEV__)
end, function()
	-- upvalues: Default (copy)
	Default.__DEV__ = true
	
	return Default.__DEV__
end)

return { default = Result }