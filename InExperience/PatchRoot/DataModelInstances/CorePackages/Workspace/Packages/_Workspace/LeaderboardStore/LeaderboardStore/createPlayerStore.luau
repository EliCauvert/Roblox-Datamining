-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

local Parent = script.Parent.Parent
local SignalsModule = require(Parent.Signals)
local CreateSignalMapFunction = require(Parent.CoreScriptsRoactCommon).Utilities.createSignalMap
local CreateRBXEventSignalModule = require(script.Parent.createRBXEventSignal)
local IsValidStatModule = require(script.Parent.isValidStat)
local GetScoreValueModule = require(script.Parent.getScoreValue)
local _ = require(script.Parent.LeaderboardStoreTypes)

return function(Object, Callback, Callback3, Callback1, Callback2, Callback4)
	-- upvalues: SignalsModule (copy), CreateSignalMapFunction (copy), CreateRBXEventSignalModule (copy), GetScoreValueModule (copy), IsValidStatModule (copy)
	local Connections = {}
	local T = {}
	local Signal, Signal2 = SignalsModule.createSignal(0)
	local SignalMap = CreateSignalMapFunction()
	local Team = "Neutral"
	local Data = { order = Signal, stats = SignalMap }
	
	local function getPlayerTeam() --[[ Line: 72 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Object (copy)
		return Object.Team or "Neutral"
	end
	
	local function addStatConnection(Name, Str, ChildAddedConnection) --[[ Line: 77 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: T (ref)
		if T[Name] == nil then
			T[Name] = {}
		end
		T[Name][Str] = ChildAddedConnection
	end
	
	local function _removeStatConnection(p1, Key)
		-- upvalues: T (ref)
		local Entry = T[p1]
		
		if Entry == nil then return end
		local Entry1 = Entry[Key]
		
		if Entry1 then
			if Entry1.Disconnect then
				Entry1:Disconnect()
			end
			Entry[Key] = nil
		end
	end
	
	local function onStatAdded(p1)
		-- upvalues: CreateRBXEventSignalModule (upval), SignalsModule (upval), GetScoreValueModule (upval), Callback (copy), SignalMap (copy), Callback1 (copy), Team (ref), Callback2 (copy), T (ref), addStatConnection (copy)
		local RBXEventSignalModule, RBXEventSignalModule2 = CreateRBXEventSignalModule(p1.Changed, p1.Value)
		local Computed = SignalsModule.createComputed(function(p2)
			-- upvalues: GetScoreValueModule (upval), RBXEventSignalModule (copy)
			return GetScoreValueModule(RBXEventSignalModule(p2))
		end)
		Callback(p1)
		SignalMap.setData(p1.Name, Computed, false)
		local Effect = SignalsModule.createEffect(function(p2)
			-- upvalues: Computed (copy), Callback1 (upval), Team (upval), p1 (copy), Callback2 (upval)
			Computed(p2)
			Callback1(Team, p1.Name)
			Callback2(Team, p1.Name)
		end)
		local Name = p1.Name
		local Methods = {
			Disconnect = function()
				-- upvalues: Effect (copy), RBXEventSignalModule2 (copy)
				Effect()
				RBXEventSignalModule2:Disconnect()
			end
		}
		addStatConnection(Name, "StatChanged", Methods)
		local ChildAddedConnection = p1.ChildAdded:Connect(function()
			-- upvalues: Callback (upval), p1 (copy)
			Callback(p1)
		end)
		local Name1 = p1.Name
		addStatConnection(Name1, "StatChildAdded", ChildAddedConnection)
		local ChildRemovedConnection = p1.ChildRemoved:Connect(function()
			-- upvalues: Callback (upval), p1 (copy)
			Callback(p1)
		end)
		local Name2 = p1.Name
		addStatConnection(Name2, "StatChildRemoved", ChildRemovedConnection)
	end
	
	local function onStatRemoved(p1)
		-- upvalues: T (ref), SignalMap (copy), Callback3 (copy)
		local Entry = T[p1.Name]
		
		if Entry == nil then return end
		for _, Connection in pairs(Entry) do
			if Connection.Disconnect then
				Connection:Disconnect()
			end
		end
		T[p1.Name] = nil
		SignalMap.removeData(p1.Name, false)
		Callback3(p1)
	end
	
	local function leaderstatsAdded(Leaderstats)
		-- upvalues: IsValidStatModule (upval), onStatAdded (copy), Connections (ref), onStatRemoved (copy)
		Connections.leaderstatsChildAdded = Leaderstats.ChildAdded:Connect(function(Child)
			-- upvalues: IsValidStatModule (upval), onStatAdded (upval)
			if IsValidStatModule(Child) then
				onStatAdded(Child)
			end
		end)
		Connections.leaderstatsChildRemoved = Leaderstats.ChildRemoved:Connect(function(Child)
			-- upvalues: IsValidStatModule (upval), onStatRemoved (upval)
			if IsValidStatModule(Child) then
				onStatRemoved(Child)
			end
		end)
		
		for _, Child in ipairs((Leaderstats:GetChildren())) do
			if IsValidStatModule(Child) then
				onStatAdded(Child)
			end
		end
	end
	
	local function onPlayerChildAdded(Object)
		-- upvalues: leaderstatsAdded (copy), Connections (ref)
		local IsLeaderstats = Object.Name == "leaderstats"
		local IsValueBase = Object:IsA("ValueBase") or (Object:IsA("Folder") or Object:IsA("Model"))
		
		if not IsLeaderstats and not IsValueBase then return end
		Connections.LeaderstatNameChanged = Object.Changed:Connect(function(p2)
			-- upvalues: Object (copy), leaderstatsAdded (upval)
			if p2 == "Name" and Object.Name == "leaderstats" then
				leaderstatsAdded(Object)
			end
		end)
		
		if Object.Name == "leaderstats" then
			leaderstatsAdded(Object)
		end
	end
	
	local function onPlayerChildRemoved(Object)
		-- upvalues: IsValidStatModule (upval), onStatRemoved (copy), Callback4 (copy), Callback2 (copy), Team (ref)
		if Object.Name == "leaderstats" then
			for _, Child in ipairs((Object:GetChildren())) do
				if IsValidStatModule(Child) then
					onStatRemoved(Child)
				end
			end
			Callback4()
		end
		Callback2(Team)
	end
	
	Team = getPlayerTeam()
	local function connectPlayerEvents()
		-- upvalues: Object (copy), onPlayerChildAdded (copy), Connections (ref), onPlayerChildRemoved (copy), leaderstatsAdded (copy)
		Connections.PlayerChildAdded = Object.ChildAdded:Connect(function(Child)
			-- upvalues: onPlayerChildAdded (upval)
			onPlayerChildAdded(Child)
		end)
		Connections.PlayerChildRemoved = Object.ChildRemoved:Connect(function(Child)
			-- upvalues: onPlayerChildRemoved (upval)
			onPlayerChildRemoved(Child)
		end)
		local Leaderstats = Object:FindFirstChild("leaderstats")
		
		if Leaderstats then
			leaderstatsAdded(Leaderstats)
			
			return
		end
		for _, Child in ipairs(Object:GetChildren()) do
			onPlayerChildAdded(Child)
		end
	end
	
	connectPlayerEvents()
	
	return {
		getPlayer = function()
			-- upvalues: Object (copy)
			return Object
		end,
		getPlayerEntry = function()
			-- upvalues: Data (copy)
			return Data
		end,
		getStatValue = function(p2, p3)
			-- upvalues: SignalMap (copy)
			local Data = SignalMap.getData(p2, false)
			
			if Data then
				return Data(p3)
			else
				return nil
			end
		end,
		getTeam = function()
			-- upvalues: Team (ref)
			return Team
		end,
		setOrder = function(p2)
			-- upvalues: Signal2 (copy)
			Signal2(p2)
		end,
		setTeam = function(Value)
			-- upvalues: Team (ref)
			Team = Value
		end,
		destroy = function()
			-- upvalues: T (ref), Connections (ref)
			for _, Value in pairs(T) do
				for _, Connection in pairs(Value) do
					if Connection.Disconnect then
						Connection:Disconnect()
					end
				end
			end
			T = {}
			
			for _, Connection in pairs(Connections) do
				if Connection.Disconnect then
					Connection:Disconnect()
				end
			end
			Connections = {}
		end
	}
end