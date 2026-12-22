local Parent = script.Parent.Parent
local _ = require(Parent.LuauPolyfill)
local _ = require(Parent.JestTestResult)
local _ = require(Parent.JestTypes)

return {
	shouldRunInBand = function(_, _, _): boolean
		return true
	end
}