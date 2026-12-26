-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("GameHydrationReact").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local DataHydrationModule = require(Parent.DataHydration)
local Signal = SignalsModule.createSignal(false)
local T = {}

return function(List, p1, p2)
	-- upvalues: ReactModule (copy), DataHydrationModule (copy), Signal (copy), T (copy), SignalsReactModule (copy)
	local List1 = {}
	
	for _, Value in List do
		table.insert(List1, (tostring(Value)))
	end
	table.sort(List1)
	
	return SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: DataHydrationModule (upval), p2 (copy), List1 (copy), p1 (copy), Signal (upval), T (upval)
		local GameIconStore = DataHydrationModule.Game.getGameIconStore(false)
		local AndFetchGameIcons = if p2 then GameIconStore.getAndFetchGameIcons(List1, p1) else GameIconStore.getGameIcons(List1, p1)
		
		return function(p3)
			-- upvalues: AndFetchGameIcons (copy), Signal (upval), T (upval)
			if next(AndFetchGameIcons) == nil then
				Signal(p3)
				
				return T
			end
			local Urls = {}
			
			for i, AndFetchGameIcon in AndFetchGameIcons do
				local DataResult = AndFetchGameIcon.data(p3)
				
				if DataResult and DataResult.url then
					Urls[i] = DataResult.url
				end
			end
			return Urls
		end
	end, { table.concat(List1, ","), p1, p2 })))
end