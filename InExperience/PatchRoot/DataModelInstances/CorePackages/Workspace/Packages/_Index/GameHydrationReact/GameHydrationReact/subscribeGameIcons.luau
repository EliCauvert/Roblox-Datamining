-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local Parent = script:FindFirstAncestor("GameHydrationReact").Parent
local SignalsModule = require(Parent.Signals)
local DataHydrationModule = require(Parent.DataHydration)

local function toIds(UniverseIds)
	local List = {}
	
	if UniverseIds == nil then
		return List
	end
	local T = {}
	
	for _, UniverseId in UniverseIds do
		local Text = tostring(UniverseId)
		
		if not T[Text] then
			T[Text] = true
			table.insert(List, Text)
		end
	end
	return List
end

local function sameIds(List, List1): boolean
	if #List ~= #List1 then
		return false
	end
	local T = {}
	
	for _, Value in List do
		T[Value] = true
	end
	for _, Value1 in List1 do
		if not T[Value1] then
			return false
		end
	end
	return true
end

return function(p1)
	-- upvalues: DataHydrationModule (copy), SignalsModule (copy), toIds (copy), sameIds (copy)
	local GameIconStore = DataHydrationModule.Game.getGameIconStore(false)
	local Signal, Signal2 = SignalsModule.createSignal(toIds(p1.universeIds), sameIds)
	local T = {}
	local Flag = true
	
	return {
		getCurrent = function()
			-- upvalues: T (ref)
			return T
		end,
		update = function(p2)
			-- upvalues: Signal2 (copy), toIds (upval)
			Signal2((toIds(p2)))
		end,
		dispose = SignalsModule.createEffect(function(p2)
			-- upvalues: Signal (copy), GameIconStore (copy), p1 (copy), T (ref), Flag (ref)
			local SignalResult = Signal(p2)
			local DataResults = {}
			
			if #SignalResult > 0 then
				for i, Value in GameIconStore.getGameIcons(SignalResult, p1.size) do
					local DataResult = Value.data(p2)
					
					if DataResult ~= nil then
						DataResults[i] = DataResult
					end
				end
			end
			T = DataResults
			
			if Flag then
				Flag = false
			else
				p1.onChange(DataResults)
			end
		end)
	}
end