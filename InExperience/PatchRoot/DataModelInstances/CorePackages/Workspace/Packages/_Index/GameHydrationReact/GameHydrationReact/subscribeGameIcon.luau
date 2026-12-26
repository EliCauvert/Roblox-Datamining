-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("GameHydrationReact").Parent
local SignalsModule = require(Parent.Signals)
local DataHydrationModule = require(Parent.DataHydration)

local function toId(UniverseId) --[[ Line: 27 | Recovered 2 calls inlined by the compiler ]]
	return if UniverseId == nil then nil else tostring(UniverseId)
end

return function(p1)
	-- upvalues: DataHydrationModule (copy), SignalsModule (copy), toId (copy)
	local GameIconStore = DataHydrationModule.Game.getGameIconStore(false)
	local UniverseId = p1.universeId
	local Signal, Signal2 = SignalsModule.createSignal(toId(UniverseId))
	local DataResult = nil
	local Flag = true
	
	return {
		getCurrent = function()
			-- upvalues: DataResult (ref)
			return DataResult
		end,
		update = function(p2)
			-- upvalues: Signal2 (copy), toId (upval)
			Signal2(toId(p2))
		end,
		dispose = SignalsModule.createEffect(function(p2)
			-- upvalues: Signal (copy), DataResult (ref), GameIconStore (copy), p1 (copy), Flag (ref)
			local SignalResult = Signal(p2)
			DataResult = if SignalResult == nil then nil else GameIconStore.getGameIcon(SignalResult, p1.size).data(p2)
			
			if Flag then
				Flag = false
			else
				p1.onChange(DataResult)
			end
		end)
	}
end