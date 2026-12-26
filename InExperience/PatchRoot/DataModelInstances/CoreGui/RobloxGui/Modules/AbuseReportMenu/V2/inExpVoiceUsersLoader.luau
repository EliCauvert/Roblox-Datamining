-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local FoundationModule = require(CorePackages.Packages.Foundation)
local RobloxGui = game:GetService("CoreGui").RobloxGui
local AccessoryType = FoundationModule.Enums.AccessoryType
local PromiseModule = require(CorePackages.Packages.Promise)
local Default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default

return {
	type = "listItem",
	fetch = function(_)
		-- upvalues: Default (copy), PromiseModule (copy), Players (copy), AccessoryType (copy)
		local Success, Result = pcall(function()
			-- upvalues: Default (upval)
			return Default:getRecentUsersInteractionData()
		end)
		
		if not Success then
			return PromiseModule.reject("Failed to fetch voice users")
		end
		if not Result then
			return PromiseModule.resolve({})
		end
		local LocalPlayer = Players.LocalPlayer
		local List = {}
		
		for _, Value in pairs(Result) do
			local Player = Value.player
			local IsUserIdMatch: boolean = if LocalPlayer then Player.UserId == LocalPlayer.UserId else false
			
			if Player and not IsUserIdMatch then
				table.insert(List, {
					leading = { type = AccessoryType.Avatar, userId = Player.UserId },
					id = tostring(Player.UserId),
					label = Player.DisplayName,
					description = "@" .. Player.Name,
					meta = { username = Player.Name, displayName = Player.DisplayName }
				})
			end
		end
		table.sort(List, function(A, B): boolean
			return A.label < B.label
		end)
		
		return PromiseModule.resolve(List)
	end
}