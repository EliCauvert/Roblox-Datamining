-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script.Parent.IdentityRoleTypes)
local GetMockPlayerRolesModule = require(script.Parent.getMockPlayerRoles)
local FFlagDebugExpChatTextChannelWindowMockPlayerRolesModule = require(script.Parent.Parent.Flags.FFlagDebugExpChatTextChannelWindowMockPlayerRoles)
local EngineFeatureTextChatPlayerRolesSnapshotModule = require(script.Parent.Parent.Flags.EngineFeatureTextChatPlayerRolesSnapshot)

return function(p1)
	-- upvalues: FFlagDebugExpChatTextChannelWindowMockPlayerRolesModule (copy), GetMockPlayerRolesModule (copy), EngineFeatureTextChatPlayerRolesSnapshotModule (copy)
	if FFlagDebugExpChatTextChannelWindowMockPlayerRolesModule then
		return GetMockPlayerRolesModule(p1)
	elseif EngineFeatureTextChatPlayerRolesSnapshotModule then
		return p1:GetPlayerRolesInternal()
	else
		return {}
	end
end