-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local ReactModule = require(script:FindFirstAncestor("ReactUtils").Parent.React)
local Module = {
	map = function(BindingResult, p1)
		return BindingResult:map(p1)
	end,
	binding = function(JoinBindingsResult)
		return JoinBindingsResult
	end
}

function Module.useBinding(p1)
	-- upvalues: ReactModule (copy), Module (copy)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(p1)
	
	return Module.binding(UseBindingResult), UseBindingResult2
end

function Module.createBinding(p1)
	-- upvalues: ReactModule (copy), Module (copy)
	local Binding, Binding2 = ReactModule.createBinding(p1)
	
	return Module.binding(Binding), Binding2
end

function Module.joinBindings2(First, Second)
	-- upvalues: Module (copy), ReactModule (copy)
	return Module.binding(ReactModule.joinBindings({ first = First, second = Second }))
end

function Module.mapBindings2(First, Second, Callback)
	-- upvalues: Module (copy), ReactModule (copy)
	return Module.map(Module.binding(ReactModule.joinBindings({ first = First, second = Second })), function(p1)
		-- upvalues: Callback (copy)
		return Callback(p1.first, p1.second)
	end)
end

function Module.joinBindings3(First, Second, Third)
	-- upvalues: Module (copy), ReactModule (copy)
	return Module.binding(ReactModule.joinBindings({ first = First, second = Second, third = Third }))
end

function Module.mapBindings3(First, Second, Third, Callback)
	-- upvalues: Module (copy), ReactModule (copy)
	return Module.map(Module.binding(ReactModule.joinBindings({ first = First, second = Second, third = Third })), function(p1)
		-- upvalues: Callback (copy)
		return Callback(p1.first, p1.second, p1.third)
	end)
end

function Module.mapBindings4(First, Second, Third, Fourth, Callback)
	-- upvalues: Module (copy), ReactModule (copy)
	return Module.map(Module.binding(ReactModule.joinBindings({
		first = First,
		second = Second,
		third = Third,
		fourth = Fourth
	})), function(p1)
		-- upvalues: Callback (copy)
		return Callback(p1.first, p1.second, p1.third, p1.fourth)
	end)
end

return Module