local Parent = script:FindFirstAncestor("AppShell").Parent
local BroadcastBackNotConsumedFunction = require(Parent.EngineSignals.engineMembers).broadcastBackNotConsumed
local ShowLeaveConfirmationFunction = require(Parent.EngineSignals.engineMembers).showLeaveConfirmation

return function(p1)
	-- upvalues: ShowLeaveConfirmationFunction (copy), BroadcastBackNotConsumedFunction (copy)
	local Commands = p1.shell.commands
	local Connection = ShowLeaveConfirmationFunction():Connect(function()
		-- upvalues: Commands (copy), BroadcastBackNotConsumedFunction (upval)
		if not Commands.handleBackButton() then
			BroadcastBackNotConsumedFunction()
		end
	end)
	
	return {
		destroy = function()
			-- upvalues: Connection (copy)
			Connection:Disconnect()
		end
	}
end