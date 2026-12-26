-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local SignalsModule = require(Parent.Signals)
local _ = require(Parent.DataHydration.MomentsStoreTypes)
local _ = require(Moments.Components.Feed.FeedTypes)

return function(p1, p2)
	-- upvalues: SignalsModule (copy)
	return SignalsModule.createComputed(function(p3)
		-- upvalues: p2 (copy), p1 (copy)
		return p2.getPendingUserMoments(p3)[p1] or {}
	end)
end