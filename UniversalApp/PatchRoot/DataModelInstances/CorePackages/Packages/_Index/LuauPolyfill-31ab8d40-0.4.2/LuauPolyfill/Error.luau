local Module = {}
Module.__index = Module

function Module.__tostring(p1)
	-- upvalues: Module (copy)
	return getmetatable(Module).__tostring(p1)
end

function Module.new(p1)
	-- upvalues: Module (copy)
	return (setmetatable({
		name = "Error",
		message = p1 or "",
		stack = debug.traceback(nil, 2)
	}, Module))
end

return (setmetatable(Module, {
	__call = function(_, ...)
		-- upvalues: Module (copy)
		local NewModule = Module.new(...)
		NewModule.stack = debug.traceback(nil, 2)
		
		return NewModule
	end,
	__tostring = function(p1): string
		return if p1.name == nil then tostring("Error") elseif p1.message and p1.message ~= "" then string.format("%s: %s", tostring(p1.name), (tostring(p1.message))) else tostring(p1.name)
	end
}))