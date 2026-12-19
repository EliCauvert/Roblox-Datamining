local Boolean = require(script.Parent.Parent.LuauPolyfill).Boolean

local function getPromiseErrorStack(Parent)
	-- upvalues: Boolean (copy)
	local Parent1 = Parent
	while not Boolean.toJSBoolean(Parent1.trace) and Parent1.parent do
		Parent1 = Parent1.parent
	end
	return Parent1.trace or ""
end

local function getPromiseErrorMessage(Parent)
	-- upvalues: Boolean (copy)
	local Parent1 = Parent
	local Error = Parent.error
	while not Boolean.toJSBoolean(Parent1.trace) and Parent1.parent do
		Parent1 = Parent1.parent
		Error = Parent1.error or Error
	end
	return Parent1.message or Error
end

return function(p1)
	-- upvalues: getPromiseErrorMessage (copy), getPromiseErrorStack (copy)
	p1.message = getPromiseErrorMessage(p1)
	p1.stack = getPromiseErrorStack(p1)
	
	return p1
end