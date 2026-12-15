local _ = require(script.Parent.types)
local Reporter = nil

return {
	setReporter = function(Value)
		-- upvalues: Reporter (ref)
		Reporter = Value
	end,
	reportAck = function(p1)
		-- upvalues: Reporter (ref)
		if Reporter ~= nil then
			task.spawn(Reporter.ack, p1)
		end
	end,
	reportRefresh = function(p1)
		-- upvalues: Reporter (ref)
		if Reporter ~= nil then
			task.spawn(Reporter.refresh, p1)
		end
	end
}