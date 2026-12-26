-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local CorePackages = game:GetService("CorePackages")
local Constants = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Constants
local FFlagEnableGetIsVipServerOwnerRemote = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableGetIsVipServerOwnerRemote
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local GetServerType = Instance.new("RemoteFunction")
GetServerType.Name = "GetServerType"
GetServerType.Parent = RobloxReplicatedStorage

function GetServerType.OnServerInvoke()
	-- upvalues: Constants (copy)
	return if game.PrivateServerId == "" then Constants.STANDARD_SERVER elseif game.PrivateServerOwnerId == 0 then Constants.RESERVED_SERVER else Constants.VIP_SERVER
end

if FFlagEnableGetIsVipServerOwnerRemote then
	local GetIsVipServerOwner = Instance.new("RemoteFunction")
	GetIsVipServerOwner.Name = "GetIsVipServerOwner"
	GetIsVipServerOwner.Parent = RobloxReplicatedStorage
	
	function GetIsVipServerOwner.OnServerInvoke(Player): boolean
		return game.PrivateServerOwnerId ~= 0 and Player.UserId == game.PrivateServerOwnerId
	end
end