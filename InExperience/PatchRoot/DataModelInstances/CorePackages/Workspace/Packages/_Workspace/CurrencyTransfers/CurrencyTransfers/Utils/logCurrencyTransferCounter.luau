-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local LoggingProtocolModule = require(CurrencyTransfers.Parent.LoggingProtocol)
local _ = require(CurrencyTransfers.Stores.createTransferStore)

return function(p1, p2, List)
	-- upvalues: LoggingProtocolModule (copy)
	local Direction = p1.getDirection(false)
	local TransferOrigination = p1.getTransferOrigination(false)
	local Data = {
		direction = if Direction then tostring(Direction) else "unknown",
		transferOrigination = if TransferOrigination then tostring(TransferOrigination) else "unknown"
	}
	
	if List then
		for i, Value in List do
			Data[i] = Value
		end
	end
	LoggingProtocolModule.default:logRobloxTelemetryCounter(p2, 1, Data)
end