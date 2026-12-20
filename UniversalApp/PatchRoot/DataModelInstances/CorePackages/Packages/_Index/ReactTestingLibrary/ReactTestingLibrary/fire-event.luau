local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object
local Module = {}
local FireEventFunction = require(Parent.DomTestingLibrary).fireEvent
local self = setmetatable({}, {
	__call = function(_, ...)
		-- upvalues: FireEventFunction (copy)
		return FireEventFunction(...)
	end
})
Array.forEach(Object.keys(FireEventFunction), function(Key)
	-- upvalues: self (copy), FireEventFunction (copy)
	self[Key] = function(...)
		-- upvalues: FireEventFunction (upval), Key (copy)
		return FireEventFunction[Key](...)
	end
end)
local PointerEnterFunction = self.pointerEnter
local PointerLeaveFunction = self.pointerLeave

function self.pointerEnter(...)
	-- upvalues: PointerEnterFunction (copy), self (copy)
	PointerEnterFunction(...)
	
	return self.pointerOver(...)
end

function self.pointerLeave(...)
	-- upvalues: PointerLeaveFunction (copy), self (copy)
	PointerLeaveFunction(...)
	
	return self.pointerOut(...)
end

local BlurFunction = self.blur
local FocusFunction = self.focus

function self.blur(...)
	-- upvalues: self (copy), BlurFunction (copy)
	self.focusOut(...)
	
	return BlurFunction(...)
end

function self.focus(...)
	-- upvalues: self (copy), FocusFunction (copy)
	self.focusIn(...)
	
	return FocusFunction(...)
end

Module.fireEvent = self

return Module