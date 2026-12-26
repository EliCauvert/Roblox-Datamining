-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("GameHydrationReact").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local DataHydrationModule = require(Parent.DataHydration)
local Signal = SignalsModule.createSignal(false)
local T = {}

return function(List)
	-- upvalues: ReactModule (copy), DataHydrationModule (copy), Signal (copy), T (copy), SignalsReactModule (copy)
	local List1 = {}
	
	for _, Value in List do
		table.insert(List1, (tostring(Value)))
	end
	table.sort(List1)
	local Joined = table.concat(List1, ",")
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Joined (copy)
		return if Joined == "" then {} else string.split(Joined, ",")
	end, { Joined })
	
	return SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: DataHydrationModule (upval), UseMemoResult (copy), Signal (upval), T (upval)
		local GameInfos = DataHydrationModule.Game.getGameInfoStore(false).getGameInfos(UseMemoResult)
		
		return function(p1)
			-- upvalues: GameInfos (copy), Signal (upval), T (upval)
			if next(GameInfos) == nil then
				Signal(p1)
				
				return T
			end
			local DataResults = {}
			
			for i, GameInfo in GameInfos do
				local DataResult = GameInfo.data(p1)
				
				if DataResult then
					DataResults[i] = DataResult
				end
			end
			return DataResults
		end
	end, { UseMemoResult })))
end