-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("GameHydrationReact").Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local DataHydrationModule = require(Parent.DataHydration)

return function(p1)
	-- upvalues: ReactModule (copy), DataHydrationModule (copy), SignalsReactModule (copy)
	local Text = tostring(p1)
	
	return SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: DataHydrationModule (upval), Text (copy)
		return DataHydrationModule.Game.getGameInfoStore(false).getGameInfo(Text).data
	end, { Text })))
end