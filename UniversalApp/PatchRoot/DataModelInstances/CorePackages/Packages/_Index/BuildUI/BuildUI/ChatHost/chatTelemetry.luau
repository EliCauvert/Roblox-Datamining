local _ = require(script.Parent.types)
local v1 = require(script.Parent.createBuildTelemetryObserver)()
local v2 = v1

return {
	getObserver = function()
		-- upvalues: v2 (ref)
		return v2
	end,
	setObserverForTests = function(p1)
		-- upvalues: v2 (ref), v1 (copy)
		v2 = p1 or v1
	end,
	resetForTests = function()
		-- upvalues: v2 (ref), v1 (copy)
		v2 = v1
	end
}