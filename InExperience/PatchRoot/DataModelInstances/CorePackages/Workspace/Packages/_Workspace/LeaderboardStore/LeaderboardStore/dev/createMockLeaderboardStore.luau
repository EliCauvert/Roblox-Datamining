-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.4ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local SignalsModule = require(Parent1.Signals)
local CreateSignalMapFunction = require(Parent1.CoreScriptsRoactCommon).Utilities.createSignalMap
local _ = require(Parent.LeaderboardStoreTypes)

return function()
	-- upvalues: SignalsModule (copy), CreateSignalMapFunction (copy)
	return function()
		-- upvalues: SignalsModule (upval), CreateSignalMapFunction (upval)
		Instance.new("Team").Name = "Neutral"
		local Team = Instance.new("Team")
		Team.Name = "Team 1"
		local Team1 = Instance.new("Team")
		Team1.Name = "Team 2"
		local Player1Info = {
			Name = "player1",
			Team = Team,
			UserId = math.random(1, 1234567890),
			leaderstats = { stat1 = { Value = 100 }, stat2 = { Value = 200 } }
		}
		local Data = {
			order = SignalsModule.createSignal(1),
			stats = CreateSignalMapFunction()
		}
		Data.stats.setData("stat1", SignalsModule.createSignal(Player1Info.leaderstats.stat1.Value), false)
		Data.stats.setData("stat2", SignalsModule.createSignal(Player1Info.leaderstats.stat2.Value), false)
		local Player2Info = {
			Name = "player2",
			Team = Team,
			UserId = math.random(1, 1234567890),
			leaderstats = { stat1 = { Value = 30 }, stat2 = { Value = 40 } }
		}
		local Data1 = {
			order = SignalsModule.createSignal(2),
			stats = CreateSignalMapFunction()
		}
		Data1.stats.setData("stat1", SignalsModule.createSignal(Player2Info.leaderstats.stat1.Value), false)
		Data1.stats.setData("stat2", SignalsModule.createSignal(Player2Info.leaderstats.stat2.Value), false)
		local Player3Info = {
			Name = "player3",
			Team = Team1,
			UserId = math.random(1, 1234567890),
			leaderstats = { stat1 = { Value = 500 }, stat2 = { Value = 600 } }
		}
		local Data2 = {
			order = SignalsModule.createSignal(1),
			stats = CreateSignalMapFunction()
		}
		Data2.stats.setData("stat1", SignalsModule.createSignal(Player3Info.leaderstats.stat1.Value), false)
		Data2.stats.setData("stat2", SignalsModule.createSignal(Player3Info.leaderstats.stat2.Value), false)
		local Player4Info = {
			Name = "player4",
			Team = Team1,
			UserId = math.random(1, 1234567890),
			leaderstats = { stat1 = { Value = 70 }, stat2 = { Value = 80 } }
		}
		local Data3 = {
			order = SignalsModule.createSignal(2),
			stats = CreateSignalMapFunction()
		}
		Data3.stats.setData("stat1", SignalsModule.createSignal(Player4Info.leaderstats.stat1.Value), false)
		Data3.stats.setData("stat2", SignalsModule.createSignal(Player4Info.leaderstats.stat2.Value), false)
		local Player5Info = {
			Name = "player5",
			UserId = math.random(1, 1234567890),
			leaderstats = { stat1 = { Value = 90 }, stat2 = { Value = 100 } }
		}
		local Data4 = {
			order = SignalsModule.createSignal(1),
			stats = CreateSignalMapFunction()
		}
		local SetDataFunction3: (any, any, any) -> () = Data4.stats.setData
		local Signal = SignalsModule.createSignal(Player5Info.leaderstats.stat1.Value)
		SetDataFunction3("stat1", Signal, false)
		local SetDataFunction5: (any, any, any) -> () = Data4.stats.setData
		local Signal1 = SignalsModule.createSignal(Player5Info.leaderstats.stat2.Value)
		SetDataFunction5("stat2", Signal1, false)
		local SignalMap = CreateSignalMapFunction()
		SignalMap.setData(Player1Info, Data, false)
		SignalMap.setData(Player2Info, Data1, false)
		SignalMap.setData(Player3Info, Data2, false)
		SignalMap.setData(Player4Info, Data3, false)
		SignalMap.setData(Player5Info, Data4, false)
		local SignalMap1 = CreateSignalMapFunction()
		local SignalMap2 = CreateSignalMapFunction()
		SignalMap2.setData("Neutral", {
			name = SignalsModule.createSignal("Neutral"),
			color = SignalsModule.createSignal(Color3.fromRGB(0, 0, 0)),
			order = SignalsModule.createSignal(1),
			stats = CreateSignalMapFunction(),
			players = CreateSignalMapFunction()
		}, false)
		local NeutralData = SignalMap2.getData("Neutral", false)
		NeutralData.players.setData(Player5Info, Player5Info.UserId, false)
		local SetDataFunction7: (any, any, any) -> () = NeutralData.stats.setData
		local Signal2 = SignalsModule.createSignal(Player5Info.leaderstats.stat1.Value)
		SetDataFunction7("stat1", Signal2, false)
		local SetDataFunction2: (any, any, any) -> () = NeutralData.stats.setData
		local Signal3 = SignalsModule.createSignal(Player5Info.leaderstats.stat2.Value)
		SetDataFunction2("stat2", Signal3, false)
		SignalMap2.setData(Team, {
			name = SignalsModule.createSignal("Team 1"),
			color = SignalsModule.createSignal(Color3.fromRGB(255, 0, 0)),
			order = SignalsModule.createSignal(2),
			stats = CreateSignalMapFunction(),
			players = CreateSignalMapFunction()
		}, false)
		local Data5 = SignalMap2.getData(Team, false)
		Data5.players.setData(Player1Info, Player1Info.UserId, false)
		Data5.players.setData(Player2Info, Player2Info.UserId, false)
		local SetDataFunction1: (any, any, any) -> () = Data5.stats.setData
		local Signal4 = SignalsModule.createSignal(Player1Info.leaderstats.stat1.Value + Player2Info.leaderstats.stat1.Value)
		SetDataFunction1("stat1", Signal4, false)
		local SetDataFunction6: (any, any, any) -> () = Data5.stats.setData
		local Signal5 = SignalsModule.createSignal(Player1Info.leaderstats.stat2.Value + Player2Info.leaderstats.stat2.Value)
		SetDataFunction6("stat2", Signal5, false)
		SignalMap2.setData(Team1, {
			name = SignalsModule.createSignal("Team 2"),
			color = SignalsModule.createSignal(Color3.fromRGB(0, 255, 0)),
			order = SignalsModule.createSignal(3),
			stats = CreateSignalMapFunction(),
			players = CreateSignalMapFunction()
		}, false)
		local Data6 = SignalMap2.getData(Team1, false)
		Data6.players.setData(Player3Info, Player3Info.UserId, false)
		Data6.players.setData(Player4Info, Player4Info.UserId, false)
		local SetDataFunction4: (any, any, any) -> () = Data6.stats.setData
		local Signal6 = SignalsModule.createSignal(Player3Info.leaderstats.stat1.Value + Player4Info.leaderstats.stat1.Value)
		SetDataFunction4("stat1", Signal6, false)
		local SetDataFunction: (any, any, any) -> () = Data6.stats.setData
		local Signal7 = SignalsModule.createSignal(Player3Info.leaderstats.stat2.Value + Player4Info.leaderstats.stat2.Value)
		SetDataFunction("stat2", Signal7, false)
		local SignalMap3 = CreateSignalMapFunction()
		SignalMap3.setData("Neutral", SignalMap2.getData("Neutral", false), false)
		SignalMap3.setData(Team, SignalMap2.getData(Team, false), false)
		SignalMap3.setData(Team1, SignalMap2.getData(Team1, false), false)
		
		return {
			getGameStatsList = function()
				-- upvalues: SignalMap1 (ref)
				return SignalMap1
			end,
			getTeamList = function()
				-- upvalues: SignalMap3 (ref)
				return SignalMap3
			end,
			getTeamPlayerList = function(p1, _)
				-- upvalues: SignalMap2 (ref)
				return SignalMap2.getData(p1, false).players
			end,
			getPlayerEntry = function(p1)
				-- upvalues: SignalMap (ref)
				return (SignalMap.getData(p1, false))
			end,
			cleanUp = function()
				-- upvalues: SignalMap1 (ref), SignalMap3 (ref), SignalMap2 (ref), SignalMap (ref)
				SignalMap1 = nil
				SignalMap3 = nil
				SignalMap2 = nil
				SignalMap = nil
			end
		}
	end
end