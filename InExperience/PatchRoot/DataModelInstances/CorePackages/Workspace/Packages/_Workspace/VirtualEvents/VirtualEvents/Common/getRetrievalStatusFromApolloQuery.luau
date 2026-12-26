-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local _ = require(VirtualEvents.Parent.ApolloClient)
local RetrievalStatus = require(VirtualEvents.Parent.Http).Enum.RetrievalStatus

return function(p1)
	-- upvalues: RetrievalStatus (copy)
	return if p1.loading then RetrievalStatus.Fetching elseif p1.data then RetrievalStatus.Done elseif p1.error then RetrievalStatus.Failed else RetrievalStatus.NotStarted
end