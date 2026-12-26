-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local DataHydrationModule = require(Parent.DataHydration)
local SignalsReactModule = require(Parent.SignalsReact)

return function(p1)
	-- upvalues: SignalsReactModule (copy), DataHydrationModule (copy)
	return (SignalsReactModule.useSignalState(DataHydrationModule.Game.getGameInfoStore(false).getAndFetchGameInfo(p1).data))
end