-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Players = game:GetService("Players")
local SetDialogInUse = Instance.new("RemoteEvent")
SetDialogInUse.Name = "SetDialogInUse"
SetDialogInUse.Parent = game:GetService("RobloxReplicatedStorage")
local T = {}

local function setDialogInUse(Player: Player, Dialog, IsUsing)
	-- upvalues: T (copy)
	if typeof(Dialog) ~= "Instance" or not Dialog:IsA("Dialog") then return end
	if type(IsUsing) ~= "boolean" then return end
	if typeof(Player) ~= "Instance" or not Player:IsA("Player") then return end
	if Dialog then
		Dialog:SetPlayerIsUsing(Player, IsUsing)
		T[Player] = IsUsing and Dialog or nil
	end
end

Players.PlayerRemoving:Connect(function(Player)
	-- upvalues: T (copy)
	local Entry = T[Player]
	
	if Entry then
		Entry:SetPlayerIsUsing(Player, false)
		T[Player] = nil
	end
end)
SetDialogInUse.OnServerEvent:Connect(setDialogInUse)