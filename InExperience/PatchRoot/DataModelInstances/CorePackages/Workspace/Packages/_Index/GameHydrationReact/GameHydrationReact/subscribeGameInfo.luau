-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("GameHydrationReact").Parent
local SignalsModule = require(Parent.Signals)
local DataHydrationModule = require(Parent.DataHydration)

local function toId(UniverseId) --[[ Line: 32 | Recovered 2 calls inlined by the compiler ]]
	return if UniverseId == nil then nil else tostring(UniverseId)
end

return function(p1)
	-- upvalues: DataHydrationModule (copy), SignalsModule (copy), toId (copy)
	local GameInfoStore = DataHydrationModule.Game.getGameInfoStore(false)
	local VotesStore = DataHydrationModule.Game.getVotesStore(false)
	local UniverseId = p1.universeId
	local Signal, Signal2 = SignalsModule.createSignal(toId(UniverseId))
	local T = {}
	
	return {
		getCurrent = function()
			-- upvalues: T (ref)
			return T
		end,
		update = function(p2)
			-- upvalues: Signal2 (copy), toId (upval)
			Signal2(toId(p2))
		end,
		dispose = SignalsModule.createEffect(function(p2)
			-- upvalues: Signal (copy), T (ref), GameInfoStore (copy), VotesStore (copy), p1 (copy)
			local SignalResult = Signal(p2)
			T = if SignalResult == nil then {} else {
				gameInfo = GameInfoStore.getGameInfo(SignalResult).data(p2),
				votes = VotesStore.getVote(SignalResult).data(p2)
			}
			p1.onChange(T)
		end)
	}
end