local Parent = script.Parent
local _ = require(Parent.types)
local JestMatchersObject = require(Parent.Parent.Symbol).for_("$$jest-matchers-object")

return {
	JEST_MATCHERS_OBJECT = JestMatchersObject,
	getState = function()
		-- upvalues: JestMatchersObject (copy)
		return _G[JestMatchersObject].state
	end
}