-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.0ms ]]

local Parent = script:FindFirstAncestor("BlockingUtility").Parent
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local Url = require(Parent.Http).Url
local Module = {}
Module.__index = Module
local UpdatePlayerBlockList = nil
spawn(function()
	-- upvalues: UpdatePlayerBlockList (ref), RobloxReplicatedStorage (copy)
	UpdatePlayerBlockList = RobloxReplicatedStorage:WaitForChild("UpdatePlayerBlockList", math.huge)
end)
local BindableEvent = Instance.new("BindableEvent")
local BindableEvent1 = Instance.new("BindableEvent")
local BindableEvent2 = Instance.new("BindableEvent")
local Flag = false
local BindableEvent3 = Instance.new("BindableEvent")
local T = {}
local T1 = {}

local function getBlockedUserIdsFromBlockedList() --[[ Line: 32 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: T (ref)
	local List = {}
	
	for i, _ in T do
		table.insert(List, i)
	end
	return List
end

local function getBlockedUserIds()
	-- upvalues: Players (copy), Flag (ref), T (ref), getBlockedUserIdsFromBlockedList (copy)
	if Players.LocalPlayer.UserId > 0 then
		local NewElapsed = 0
		while true do
			if Flag then break end
			NewElapsed += wait()
			
			if NewElapsed > 5 then
				return {}
			end
		end
	end
	return {}
end

local function isBlocked(UserId): boolean --[[ Line: 57 | Recovered 5 calls inlined by the compiler ]]
	-- upvalues: T (ref)
	return if T[UserId] then true else false
end

local function isMuted(p1): boolean --[[ Line: 64 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: T1 (copy)
	return T1[p1] ~= nil and T1[p1] == true
end

local function BlockPlayerAsync(Player: Player)
	-- upvalues: Players (copy), T (ref), BindableEvent (copy), Url (copy), HttpRbxApiService (copy), HttpService (copy), UpdatePlayerBlockList (ref), BindableEvent1 (copy), isBlocked (copy)
	local LocalPlayer = Players.LocalPlayer
	
	if Player and LocalPlayer ~= Player then
		local UserId: number = Player.UserId
		
		if UserId > 0 then
			if isBlocked(UserId) then
				return true
			end
			T[UserId] = true
			BindableEvent:Fire(UserId, true)
			local Success, Result = pcall(function()
				-- upvalues: Url (upval), Player (copy), HttpRbxApiService (upval), HttpService (upval)
				local PostAsyncFullUrlResult = HttpRbxApiService:PostAsyncFullUrl(Url.APIS_URL .. "user-blocking-api/v1/users/" .. tostring(Player.UserId) .. "/block-user", "")
				
				if not PostAsyncFullUrlResult then return end
				return (HttpService:JSONDecode(PostAsyncFullUrlResult))
			end)
			
			if Success and Result then
				if UpdatePlayerBlockList then
					UpdatePlayerBlockList:FireServer(UserId, true)
				end
				BindableEvent1:Fire(UserId, true)
			else
				T[UserId] = nil
				BindableEvent:Fire(UserId, false)
			end
			return Success and Result
		end
	end
	return false
end

local function UnblockPlayerAsync(Player: Player)
	-- upvalues: T (ref), BindableEvent (copy), Url (copy), HttpRbxApiService (copy), HttpService (copy), UpdatePlayerBlockList (ref), BindableEvent1 (copy), isBlocked (copy)
	if not Player then
		return false
	end
	local UserId = Player.UserId
	
	if not isBlocked(UserId) then
		return true
	end
	T[UserId] = nil
	BindableEvent:Fire(UserId, false)
	local Success, Result = pcall(function(): boolean?
		-- upvalues: Url (upval), Player (copy), HttpRbxApiService (upval), HttpService (upval)
		local PostAsyncFullUrlResult = HttpRbxApiService:PostAsyncFullUrl(Url.APIS_URL .. "user-blocking-api/v1/users/" .. tostring(Player.UserId) .. "/unblock-user", "")
		
		if not PostAsyncFullUrlResult then return end
		local Data = HttpService:JSONDecode(PostAsyncFullUrlResult)
		
		return Data and not Data.errors
	end)
	
	if Success and Result then
		if UpdatePlayerBlockList then
			UpdatePlayerBlockList:FireServer(UserId, false)
		end
		BindableEvent1:Fire(UserId, false)
	else
		T[UserId] = true
		BindableEvent:Fire(UserId, true)
	end
	return Success and Result
end

local function AddPlayerToBlockList(Player): boolean
	-- upvalues: Players (copy), T (ref), BindableEvent (copy), UpdatePlayerBlockList (ref), BindableEvent1 (copy), isBlocked (copy)
	local LocalPlayer = Players.LocalPlayer
	
	if Player and LocalPlayer ~= Player then
		local UserId: number = Player.UserId
		
		if UserId > 0 then
			if not isBlocked(UserId) then
				T[UserId] = true
				BindableEvent:Fire(UserId, true)
				
				if UpdatePlayerBlockList then
					UpdatePlayerBlockList:FireServer(UserId, true)
				end
				if BindableEvent1 then
					BindableEvent1:Fire(UserId, true)
				end
			end
			return true
		end
	end
	return false
end

local function RemovePlayerFromBlockList(Player): boolean
	-- upvalues: T (ref), BindableEvent (copy), UpdatePlayerBlockList (ref), BindableEvent1 (copy), isBlocked (copy)
	if not Player then
		return false
	end
	local UserId = Player.UserId
	
	if isBlocked(UserId) then
		T[UserId] = nil
		BindableEvent:Fire(UserId, false)
		
		if UpdatePlayerBlockList then
			UpdatePlayerBlockList:FireServer(UserId, false)
		end
		if BindableEvent1 then
			BindableEvent1:Fire(UserId, false)
		end
	end
	return true
end

local function MutePlayer(Player)
	-- upvalues: Players (copy), T1 (copy), BindableEvent2 (copy)
	local LocalPlayer = Players.LocalPlayer
	
	if Player and LocalPlayer ~= Player then
		local UserId: number = Player.UserId
		
		if UserId > 0 and (T1[UserId] == nil or T1[UserId] ~= true) then
			T1[UserId] = true
			BindableEvent2:Fire(UserId, true)
		end
	end
end

local function UnmutePlayer(Player)
	-- upvalues: T1 (copy), BindableEvent2 (copy)
	if Player then
		local UserId = Player.UserId
		T1[UserId] = nil
		BindableEvent2:Fire(UserId, false)
	end
end

local BindableEvent4 = Instance.new("BindableEvent")
local BindableEvent5 = Instance.new("BindableEvent")
local BindableEvent6 = Instance.new("BindableEvent")
local BindableEvent7 = Instance.new("BindableEvent")
BindableEvent.Event:Connect(function(UserId, p1)
	-- upvalues: Players (copy), BindableEvent4 (copy), BindableEvent5 (copy)
	local Player = Players:GetPlayerByUserId(UserId)
	
	if Player then
		if p1 then
			BindableEvent4:Fire(Player)
			
			return
		end
		BindableEvent5:Fire(Player)
	end
end)
BindableEvent2.Event:Connect(function(UserId, p1)
	-- upvalues: Players (copy), BindableEvent6 (copy), BindableEvent7 (copy)
	local Player = Players:GetPlayerByUserId(UserId)
	
	if Player then
		if p1 then
			BindableEvent6:Fire(Player)
			
			return
		end
		BindableEvent7:Fire(Player)
	end
end)
StarterGui:RegisterGetCore("PlayerBlockedEvent", function()
	-- upvalues: BindableEvent4 (copy)
	return BindableEvent4
end)
StarterGui:RegisterGetCore("PlayerUnblockedEvent", function()
	-- upvalues: BindableEvent5 (copy)
	return BindableEvent5
end)
StarterGui:RegisterGetCore("PlayerMutedEvent", function()
	-- upvalues: BindableEvent6 (copy)
	return BindableEvent6
end)
StarterGui:RegisterGetCore("PlayerUnmutedEvent", function()
	-- upvalues: BindableEvent7 (copy)
	return BindableEvent7
end)
task.spawn(function()
	-- upvalues: T (ref), Flag (ref), BindableEvent (copy), BindableEvent3 (copy)
	game:GetService("RobloxReplicatedStorage"):WaitForChild("SendPlayerBlockList", math.huge).OnClientEvent:Connect(function(List)
		-- upvalues: T (upval), Flag (upval), BindableEvent (upval), BindableEvent3 (upval)
		local T1 = {}
		
		for i, _ in List do
			T1[tonumber(i)] = true
		end
		local T2 = T
		T = T1
		Flag = true
		
		for i1 in T1 do
			if not T2[i1] then
				BindableEvent:Fire(i1, true)
			end
		end
		for i2 in T2 do
			if not T1[i2] then
				BindableEvent:Fire(i2, false)
			end
		end
		BindableEvent3:Fire()
	end)
end)
task.spawn(function()
	-- upvalues: T (ref), BindableEvent (copy)
	game:GetService("RobloxReplicatedStorage"):WaitForChild("UpdateLocalPlayerBlockList", math.huge).OnClientEvent:Connect(function(Key, p1)
		-- upvalues: T (upval), BindableEvent (upval)
		T[Key] = if p1 then true else nil
		BindableEvent:Fire(Key, p1)
	end)
end)

function Module:BlockPlayerAsync(Player)
	-- upvalues: BlockPlayerAsync (copy)
	return (BlockPlayerAsync(Player))
end

function Module:UnblockPlayerAsync(Player)
	-- upvalues: UnblockPlayerAsync (copy)
	return (UnblockPlayerAsync(Player))
end

function Module:MutePlayer(Player)
	-- upvalues: MutePlayer (copy)
	return MutePlayer(Player)
end

function Module:UnmutePlayer(Player)
	-- upvalues: UnmutePlayer (copy)
	return UnmutePlayer(Player)
end

function Module:IsPlayerBlockedByUserId(p1): boolean
	-- upvalues: T (ref), isBlocked (copy)
	return isBlocked(p1)
end

function Module:GetBlockedStatusChangedEvent()
	-- upvalues: BindableEvent (copy)
	return BindableEvent.Event
end

function Module:GetAfterBlockedStatusChangedEvent()
	-- upvalues: BindableEvent1 (copy)
	return BindableEvent1.Event
end

function Module:GetMutedStatusChangedEvent()
	-- upvalues: BindableEvent2 (copy)
	return BindableEvent2.Event
end

function Module:IsPlayerMutedByUserId(p1): boolean
	-- upvalues: T1 (copy), isMuted (copy)
	return isMuted(p1)
end

function Module:GetBlockedUserIdsAsync()
	-- upvalues: getBlockedUserIds (copy)
	return (getBlockedUserIds())
end

function Module:AddPlayerToBlockList(Player)
	-- upvalues: AddPlayerToBlockList (copy)
	return (AddPlayerToBlockList(Player))
end

function Module:RemovePlayerFromBlockList(Player)
	-- upvalues: RemovePlayerFromBlockList (copy)
	return (RemovePlayerFromBlockList(Player))
end

return Module