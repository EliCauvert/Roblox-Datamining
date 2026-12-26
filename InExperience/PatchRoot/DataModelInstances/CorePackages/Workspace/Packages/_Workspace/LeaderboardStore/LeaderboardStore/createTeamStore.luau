-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local Parent = script.Parent.Parent
local SignalsModule = require(Parent.Signals)
local CreateSignalMapFunction = require(Parent.CoreScriptsRoactCommon).Utilities.createSignalMap
local _ = require(script.Parent.LeaderboardStoreTypes)

return function(p1, _)
	-- upvalues: CreateSignalMapFunction (copy), SignalsModule (copy)
	local Connections = {}
	local Signal2 = nil
	local Signal2_1 = nil
	local Signal2_2 = nil
	local SignalMap = CreateSignalMapFunction()
	local SignalMap1 = CreateSignalMapFunction()
	local T = {}
	local Signal1 = nil
	local Signal = nil
	local Neutral = nil
	
	if p1 == "Neutral" then
		local _
		Neutral, _ = SignalsModule.createSignal("Neutral")
		local _
		Signal, _ = SignalsModule.createSignal(BrickColor.White().Color)
		local _
		Signal1, _ = SignalsModule.createSignal(1000)
	else
		Neutral, Signal2 = SignalsModule.createSignal(p1.Name)
		Signal, Signal2_1 = SignalsModule.createSignal(p1.TeamColor.Color)
		Signal1, Signal2_2 = SignalsModule.createSignal(p1.ChildOrder)
		Connections.teamPropChanged = p1.Changed:Connect(function(p2)
			-- upvalues: Signal2 (ref), p1 (copy), Signal2_1 (ref), Signal2_2 (ref)
			if p2 == "Name" then
				Signal2(p1.Name)
				
				return
			end
			if p2 == "TeamColor" then
				Signal2_1(p1.TeamColor.Color)
				
				return
			end
			if p2 == "ChildOrder" then
				Signal2_2(p1.ChildOrder)
			end
		end)
	end
	local function updateAllStats() --[[ Line: 108 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: T (ref), SignalsModule (upval), SignalMap1 (copy), SignalMap (copy)
		for i, Value in pairs(T) do
			SignalMap.setData(i, SignalsModule.createComputed(function(p2)
				-- upvalues: SignalMap1 (upval), Value (copy), i (copy)
				local Total = nil
				local AllData = SignalMap1.getAllData(p2)
				
				if typeof(AllData) == "table" then
					for i1, _ in pairs(AllData) do
						local v1 = Value(i1, i, p2)
						
						if v1 and type(v1) == "number" then
							if Total then
								Total += v1
							else
								Total = v1
							end
						end
					end
				end
				return Total
			end), false)
			T[i] = Value
		end
	end
	
	return {
		getName = Neutral,
		getColor = Signal,
		getOrder = Signal1,
		getStats = SignalMap,
		getPlayers = SignalMap1,
		updateStat = function(Key, p2)
			-- upvalues: SignalsModule (upval), SignalMap1 (copy), SignalMap (copy), T (ref)
			SignalMap.setData(Key, SignalsModule.createComputed(function(p3)
				-- upvalues: SignalMap1 (upval), p2 (copy), Key (copy)
				local Total = nil
				local AllData = SignalMap1.getAllData(p3)
				
				if typeof(AllData) == "table" then
					for i1, _ in pairs(AllData) do
						local v1 = p2(i1, Key, p3)
						
						if v1 and type(v1) == "number" then
							if Total then
								Total += v1
							else
								Total = v1
							end
						end
					end
				end
				return Total
			end), false)
			T[Key] = p2
		end,
		removeStat = function(Key)
			-- upvalues: SignalMap (copy), T (ref)
			SignalMap.removeData(Key, false)
			T[Key] = nil
		end,
		addPlayer = function(Player)
			-- upvalues: SignalMap1 (copy), T (ref), SignalsModule (upval), SignalMap (copy), updateAllStats (copy)
			SignalMap1.setData(Player, Player.UserId, false)
			updateAllStats()
		end,
		removePlayer = function(p3)
			-- upvalues: SignalMap1 (copy), T (ref), SignalsModule (upval), SignalMap (copy), updateAllStats (copy)
			SignalMap1.removeData(p3, false)
			updateAllStats()
		end,
		destroy = function()
			-- upvalues: Connections (ref), T (ref)
			for _, Connection in pairs(Connections) do
				if Connection.Disconnect then
					Connection:Disconnect()
				end
			end
			Connections = {}
			T = {}
		end
	}
end