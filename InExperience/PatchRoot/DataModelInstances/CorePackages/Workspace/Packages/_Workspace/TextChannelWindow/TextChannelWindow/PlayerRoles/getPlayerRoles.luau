local _ = require(script.Parent.IdentityRoleTypes)
local GetMockPlayerRolesModule = require(script.Parent.getMockPlayerRoles)
local FFlagDebugExpChatTextChannelWindowMockPlayerRolesModule = require(script.Parent.Parent.Flags.FFlagDebugExpChatTextChannelWindowMockPlayerRoles)
local EngineFeatureTextChatPlayerRolesSnapshotModule = require(script.Parent.Parent.Flags.EngineFeatureTextChatPlayerRolesSnapshot)

return function(p1)
	-- upvalues: FFlagDebugExpChatTextChannelWindowMockPlayerRolesModule (copy), GetMockPlayerRolesModule (copy), EngineFeatureTextChatPlayerRolesSnapshotModule (copy)
	return if FFlagDebugExpChatTextChannelWindowMockPlayerRolesModule then GetMockPlayerRolesModule(p1) elseif EngineFeatureTextChatPlayerRolesSnapshotModule then p1:GetPlayerRolesInternal() else {}
end