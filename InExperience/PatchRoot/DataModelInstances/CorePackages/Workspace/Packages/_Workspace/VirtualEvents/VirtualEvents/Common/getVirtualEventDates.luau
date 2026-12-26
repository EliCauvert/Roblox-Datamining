-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(script:FindFirstAncestor("VirtualEvents").Parent.GraphQLServer)

return function(p1)
	return {
		startDate = (if p1.eventTime and p1.eventTime.startUtc then DateTime.fromIsoDate(p1.eventTime.startUtc) else nil) or DateTime.now(),
		endDate = (if p1.eventTime and p1.eventTime.endUtc then DateTime.fromIsoDate(p1.eventTime.endUtc) else nil) or DateTime.now()
	}
end