-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")

if not game:GetService("RunService"):IsStudio() then return end
local function ensureRemote(ChildName) --[[ Line: 16 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: RobloxReplicatedStorage (copy)
	local ChildName1 = RobloxReplicatedStorage:FindFirstChild(ChildName)
	
	if ChildName1 and ChildName1:IsA("RemoteEvent") then
		return ChildName1
	else
		local RemoteEvent = Instance.new("RemoteEvent")
		RemoteEvent.Name = ChildName
		RemoteEvent.Parent = RobloxReplicatedStorage
		
		return RemoteEvent
	end
end

local function waitForBindable(ChildName) --[[ Line: 27 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: ReplicatedStorage (copy)
	local ChildName1 = ReplicatedStorage:WaitForChild(ChildName, 5)
	
	return if ChildName1 == nil or not ChildName1:IsA("BindableEvent") then nil else ChildName1
end



local PlatformLeaderboardPush = ensureRemote("PlatformLeaderboardPush")
local PlatformLeaderboardTabOpened = ensureRemote("PlatformLeaderboardTabOpened")
local PlatformLeaderboardTabClosed = RobloxReplicatedStorage:FindFirstChild("PlatformLeaderboardTabClosed")

if not PlatformLeaderboardTabClosed or not PlatformLeaderboardTabClosed:IsA("RemoteEvent") then
	local PlatformLeaderboardTabClosed1 = Instance.new("RemoteEvent")
	PlatformLeaderboardTabClosed1.Name = "PlatformLeaderboardTabClosed"
	PlatformLeaderboardTabClosed1.Parent = RobloxReplicatedStorage
end
local PlatformLeaderboardMockPushToAll = waitForBindable("PlatformLeaderboardMockPushToAll")

if PlatformLeaderboardMockPushToAll == nil then return end
local PlatformLeaderboardMockPushToPlayer = waitForBindable("PlatformLeaderboardMockPushToPlayer")
local PlatformLeaderboardMockTabOpened = waitForBindable("PlatformLeaderboardMockTabOpened")

if PlatformLeaderboardMockPushToPlayer ~= nil and PlatformLeaderboardMockTabOpened ~= nil then
	PlatformLeaderboardMockPushToAll.Event:Connect(function(p1)
		-- upvalues: PlatformLeaderboardPush (copy)
		PlatformLeaderboardPush:FireAllClients(p1)
	end)
	PlatformLeaderboardMockPushToPlayer.Event:Connect(function(Player: Player, p1)
		-- upvalues: PlatformLeaderboardPush (copy)
		if typeof(Player) == "Instance" and Player:IsA("Player") then
			PlatformLeaderboardPush:FireClient(Player, p1)
		end
	end)
	PlatformLeaderboardTabOpened.OnServerEvent:Connect(function(Player, p1)
		-- upvalues: PlatformLeaderboardMockTabOpened (copy)
		PlatformLeaderboardMockTabOpened:Fire(Player, p1)
	end)
end