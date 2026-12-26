-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.0ms ]]

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local Input = {}
local Count = 0
local LeaderstatsOrder = Instance.new("StringValue")
LeaderstatsOrder.Name = "LeaderstatsOrder"
LeaderstatsOrder.Parent = game:GetService("RobloxReplicatedStorage")

function updateStats()
	-- upvalues: LeaderstatsOrder (copy), HttpService (copy), Input (copy)
	LeaderstatsOrder.Value = HttpService:JSONEncode(Input)
end

updateStats()

local function addLeaderstat(Key)
	-- upvalues: Input (copy), Count (ref)
	if not Input[Key] then
		Input[Key] = Count
		Count += 1
		updateStats()
	end
end

local function isValidStat(Object)
	return Object:IsA("StringValue") or (Object:IsA("IntValue") or (Object:IsA("BoolValue") or (Object:IsA("NumberValue") or (Object:IsA("DoubleConstrainedValue") or Object:IsA("IntConstrainedValue")))))
end

local function isValidContainer(Object)
	return Object:IsA("ValueBase") or (Object:IsA("Folder") or (Object:IsA("Configuration") or Object:IsA("Model")))
end

local T = {}

local function getLeaderstatConnections(p1, p2) --[[ Line: 62 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: T (copy)
	return if T[p1] then T[p1].leaderstats[p2] else nil
end

local function leaderstatChildAdded(p1, p2, Object)
	-- upvalues: isValidStat (copy), T (copy), Input (copy), Count (ref), getLeaderstatConnections (copy)
	if not isValidStat(Object) then return end
	local LeaderstatConnections = getLeaderstatConnections(p1, p2)
	
	if not LeaderstatConnections then return end
	assert(LeaderstatConnections ~= nil)
	LeaderstatConnections.leaderStatNameChanged[Object] = Object:GetPropertyChangedSignal("Name"):Connect(function()
		-- upvalues: Object (copy), Input (upval), Count (upval)
		local Name = Object.Name
		
		if not Input[Name] then
			Input[Name] = Count
			Count += 1
			updateStats()
		end
	end)
	local Name = Object.Name
	
	if not Input[Name] then
		Input[Name] = Count
		Count += 1
		updateStats()
	end
end

local function leaderstatChildRemoved(p1, p2, p3)
	-- upvalues: T (copy), getLeaderstatConnections (copy)
	local LeaderstatConnections = getLeaderstatConnections(p1, p2)
	
	if not LeaderstatConnections then return end
	assert(LeaderstatConnections ~= nil)
	
	if LeaderstatConnections.leaderStatNameChanged[p3] then
		LeaderstatConnections.leaderStatNameChanged[p3]:Disconnect()
		LeaderstatConnections.leaderStatNameChanged[p3] = nil
	end
end

local function leaderstatsAdded(p1, Object)
	-- upvalues: T (copy), leaderstatChildAdded (copy), getLeaderstatConnections (copy)
	if not T[p1] then return end
	T[p1].leaderstats[Object] = {
		childAdded = Object.ChildAdded:Connect(function(Child)
			-- upvalues: leaderstatChildAdded (upval), p1 (copy), Object (copy)
			leaderstatChildAdded(p1, Object, Child)
		end),
		childRemoved = Object.ChildRemoved:Connect(function(Child)
			-- upvalues: p1 (copy), Object (copy), T (upval), getLeaderstatConnections (upval)
			local LeaderstatConnections = getLeaderstatConnections(p1, Object)
			
			if not LeaderstatConnections then return end
			assert(LeaderstatConnections ~= nil)
			
			if LeaderstatConnections.leaderStatNameChanged[Child] then
				LeaderstatConnections.leaderStatNameChanged[Child]:Disconnect()
				LeaderstatConnections.leaderStatNameChanged[Child] = nil
			end
		end),
		leaderStatNameChanged = {}
	}
	
	for _, Child in Object:GetChildren() do
		leaderstatChildAdded(p1, Object, Child)
	end
end

local function disconnectTableOfConnections(LeaderStatNameChanged) --[[ Line: 125 | Recovered 7 calls inlined by the compiler ]]
	for _, Connection in LeaderStatNameChanged do
		Connection:Disconnect()
	end
end

local function leaderstatsRemoved(p2, p3)
	-- upvalues: T (copy), disconnectTableOfConnections (copy)
	if not T[p2] then return end
	local Leaderstat = T[p2].leaderstats[p3]
	
	if not Leaderstat then return end
	Leaderstat.childAdded:Disconnect()
	Leaderstat.childRemoved:Disconnect()
	disconnectTableOfConnections(Leaderstat.leaderStatNameChanged)
	T[p2].leaderstats[p3] = nil
end

local function playerChildNameChanged(p2, p3)
	-- upvalues: leaderstatsAdded (copy), T (copy), disconnectTableOfConnections (copy)
	if p3.Name == "leaderstats" then
		leaderstatsAdded(p2, p3)
		
		return
	end
	if not T[p2] then return end
	local Leaderstat = T[p2].leaderstats[p3]
	
	if not Leaderstat then return end
	Leaderstat.childAdded:Disconnect()
	Leaderstat.childRemoved:Disconnect()
	disconnectTableOfConnections(Leaderstat.leaderStatNameChanged)
	T[p2].leaderstats[p3] = nil
end

local function playerChildAdded(Key, Object)
	-- upvalues: T (copy), leaderstatsAdded (copy), disconnectTableOfConnections (copy)
	if not Object:IsA("ValueBase") and (not Object:IsA("Folder") and (not Object:IsA("Configuration") and not Object:IsA("Model"))) then return end
	if not T[Key] then return end
	T[Key].namedChanged[Object] = Object:GetPropertyChangedSignal("Name"):Connect(function()
		-- upvalues: Key (copy), Object (copy), leaderstatsAdded (upval), T (upval), disconnectTableOfConnections (upval)
		if Object.Name == "leaderstats" then
			leaderstatsAdded(Key, Object)
			
			return
		end
		if not T[Key] then return end
		local Leaderstat = T[Key].leaderstats[Object]
		
		if not Leaderstat then return end
		Leaderstat.childAdded:Disconnect()
		Leaderstat.childRemoved:Disconnect()
		disconnectTableOfConnections(Leaderstat.leaderStatNameChanged)
		T[Key].leaderstats[Object] = nil
	end)
	
	if Object.Name == "leaderstats" then
		leaderstatsAdded(Key, Object)
		
		return
	end
	if not T[Key] then return end
	local Leaderstat = T[Key].leaderstats[Object]
	
	if not Leaderstat then return end
	Leaderstat.childAdded:Disconnect()
	Leaderstat.childRemoved:Disconnect()
	disconnectTableOfConnections(Leaderstat.leaderStatNameChanged)
	T[Key].leaderstats[Object] = nil
end

local function playerChildRemoved(p2, p3)
	-- upvalues: T (copy), disconnectTableOfConnections (copy)
	if not T[p2] then return end
	if T[p2].namedChanged[p3] then
		T[p2].namedChanged[p3]:Disconnect()
		T[p2].namedChanged[p3] = nil
	end
	if p3.Name == "leaderstats" then
		if not T[p2] then return end
		local Leaderstat = T[p2].leaderstats[p3]
		
		if not Leaderstat then return end
		Leaderstat.childAdded:Disconnect()
		Leaderstat.childRemoved:Disconnect()
		disconnectTableOfConnections(Leaderstat.leaderStatNameChanged)
		T[p2].leaderstats[p3] = nil
	end
end

local function playerAdded(Player)
	-- upvalues: T (copy), playerChildAdded (copy), disconnectTableOfConnections (copy)
	T[Player] = {
		childAdded = Player.ChildAdded:Connect(function(Child)
			-- upvalues: playerChildAdded (upval), Player (copy)
			playerChildAdded(Player, Child)
		end),
		childRemoved = Player.ChildRemoved:Connect(function(Child)
			-- upvalues: Player (copy), T (upval), disconnectTableOfConnections (upval)
			if not T[Player] then return end
			if T[Player].namedChanged[Child] then
				T[Player].namedChanged[Child]:Disconnect()
				T[Player].namedChanged[Child] = nil
			end
			if Child.Name == "leaderstats" then
				if not T[Player] then return end
				local Leaderstat = T[Player].leaderstats[Child]
				
				if not Leaderstat then return end
				Leaderstat.childAdded:Disconnect()
				Leaderstat.childRemoved:Disconnect()
				disconnectTableOfConnections(Leaderstat.leaderStatNameChanged)
				T[Player].leaderstats[Child] = nil
			end
		end),
		namedChanged = {},
		leaderstats = {}
	}
	
	for _, Child in Player:GetChildren() do
		playerChildAdded(Player, Child)
	end
end

local function playerRemoving(Player)
	-- upvalues: T (copy), disconnectTableOfConnections (copy)
	if not T[Player] then return end
	T[Player].childAdded:Disconnect()
	T[Player].childRemoved:Disconnect()
	disconnectTableOfConnections(T[Player].namedChanged)
	for _, Leaderstat in T[Player].leaderstats do
		Leaderstat.childAdded:Disconnect()
		Leaderstat.childRemoved:Disconnect()
		
		for _, Connection in Leaderstat.leaderStatNameChanged do
			Connection:Disconnect()
		end
	end
	T[Player] = nil
end

Players.PlayerAdded:Connect(playerAdded)
Players.PlayerRemoving:Connect(playerRemoving)

for _, Player in Players:GetPlayers() do
	playerAdded(Player)
end