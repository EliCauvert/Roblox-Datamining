-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local NavigationSymbolModule = require(script.Parent.NavigationSymbol)
local Back = NavigationSymbolModule("BACK")
local Init = NavigationSymbolModule("INIT")
local Navigate = NavigationSymbolModule("NAVIGATE")
local SetParams = NavigationSymbolModule("SET_PARAMS")
local Module = {
	Back = Back,
	Init = Init,
	Navigate = Navigate,
	SetParams = SetParams
}
setmetatable(Module, {
	__index = function(_, p1)
		error(("%q is not a valid member of NavigationActions"):format((tostring(p1))), 2)
	end
})

function Module.back(p1)
	-- upvalues: Back (copy)
	local p2 = p1 or {}
	
	return { type = Back, key = p2.key, immediate = p2.immediate }
end

function Module.init(p1)
	-- upvalues: Init (copy)
	return { type = Init, params = (p1 or {}).params }
end

function Module.navigate(p1)
	-- upvalues: Navigate (copy)
	local p2 = p1 or {}
	
	return {
		type = Navigate,
		routeName = p2.routeName,
		params = p2.params,
		action = p2.action,
		key = p2.key
	}
end

function Module.setParams(p1)
	-- upvalues: SetParams (copy)
	local p2 = p1 or {}
	
	return {
		preserveFocus = true,
		type = SetParams,
		key = p2.key,
		params = p2.params
	}
end

return Module