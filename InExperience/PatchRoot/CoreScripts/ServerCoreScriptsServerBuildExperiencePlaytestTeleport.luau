-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local AssetService = game:GetService("AssetService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local v1 = nil
local T = {}
local BuildExperiencePlaytestTeleport = Instance.new("RemoteEvent")
BuildExperiencePlaytestTeleport.Name = "BuildExperiencePlaytestTeleport"
BuildExperiencePlaytestTeleport.Parent = game:GetService("RobloxReplicatedStorage")
Players.PlayerRemoving:Connect(function(Player)
	-- upvalues: T (copy)
	T[Player.UserId] = nil
end)

local function getCurrentExperiencePlaceIds()
	-- upvalues: v1 (ref), AssetService (copy)
	if v1 ~= nil then
		return v1
	end
	local T = {}
	local GamePlacesAsync = AssetService:GetGamePlacesAsync()
	while true do
		for _, Value in GamePlacesAsync:GetCurrentPage() do
			T[Value.PlaceId] = true
		end
		if GamePlacesAsync.IsFinished then break end
		GamePlacesAsync:AdvanceToNextPageAsync()
	end
	v1 = T
	
	return T
end

BuildExperiencePlaytestTeleport.OnServerEvent:Connect(function(Player: Player, PlaceId: number)
	-- upvalues: T (copy), getCurrentExperiencePlaceIds (copy), HttpService (copy), TeleportService (copy)
	local Entry: number = T[Player.UserId]
	
	if Entry ~= nil and Entry > 5 then return end
	if Entry == nil then
		T[Player.UserId] = 1
	else
		T[Player.UserId] = Entry + 1
	end
	if not Player:GetCanManageAsync() then return end
	if typeof(PlaceId) ~= "number" or PlaceId <= 0 then return end
	if game.PlaceId == PlaceId or getCurrentExperiencePlaceIds()[PlaceId] then
		local TeleportOptions = Instance.new("TeleportOptions")
		TeleportOptions.ReservedServerId = HttpService:GenerateGUID(false)
		TeleportService:TeleportAsync(PlaceId, { Player }, TeleportOptions)
	end
end)