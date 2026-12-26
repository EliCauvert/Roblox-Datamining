-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local _ = require(script:FindFirstAncestor("VirtualEvents").Parent.GraphQLServer)

return function(Tbl)
	local Copy = table.clone(Tbl)
	table.sort(Copy, function(A, B): boolean
		return not A.eventTime or not A.eventTime.startUtc or not B.eventTime or not B.eventTime.startUtc or (DateTime.fromIsoDate(A.eventTime.startUtc) or DateTime.now()).UnixTimestamp < (DateTime.fromIsoDate(B.eventTime.startUtc) or DateTime.now()).UnixTimestamp
	end)
	
	return Copy
end