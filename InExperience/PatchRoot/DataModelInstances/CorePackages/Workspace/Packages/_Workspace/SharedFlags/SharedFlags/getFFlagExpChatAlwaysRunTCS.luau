-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Chat = game:GetService("Chat")
game:DefineFastFlag("DebugExpChatAlwaysRunTCS", false)
local ExpChatMigrationReplicationFix = game:DefineFastFlag("ExpChatMigrationReplicationFix", false)
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local IsAutoMigrated = Chat.IsAutoMigrated

if game:GetService("RunService"):IsServer() then
	RobloxReplicatedStorage:SetAttribute("ChatMigratedToExpChat", Chat.IsAutoMigrated)
	Chat:GetPropertyChangedSignal("IsAutoMigrated"):Connect(function()
		-- upvalues: RobloxReplicatedStorage (copy), Chat (copy), IsAutoMigrated (ref)
		RobloxReplicatedStorage:SetAttribute("ChatMigratedToExpChat", Chat.IsAutoMigrated)
		IsAutoMigrated = Chat.IsAutoMigrated
	end)
else
	IsAutoMigrated = RobloxReplicatedStorage:GetAttribute("ChatMigratedToExpChat") == true
	RobloxReplicatedStorage:GetAttributeChangedSignal("ChatMigratedToExpChat"):Connect(function()
		-- upvalues: IsAutoMigrated (ref), RobloxReplicatedStorage (copy), Chat (copy)
		IsAutoMigrated = RobloxReplicatedStorage:GetAttribute("ChatMigratedToExpChat") == true
		Chat.IsAutoMigrated = IsAutoMigrated
	end)
end
local function IsChatAutoMigrated() --[[ Line: 29 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ExpChatMigrationReplicationFix (copy), Chat (copy), IsAutoMigrated (ref)
	return if game:GetEngineFeature("ChatServiceCompatibilityForAll") then true elseif ExpChatMigrationReplicationFix and game:GetEngineFeature("TCSMigrationReplicationFix") then Chat.IsAutoMigrated else IsAutoMigrated
end

return function()
	-- upvalues: ExpChatMigrationReplicationFix (copy), Chat (copy), IsAutoMigrated (ref), IsChatAutoMigrated (copy)
	return IsChatAutoMigrated() or game:GetFastFlag("DebugExpChatAlwaysRunTCS")
end