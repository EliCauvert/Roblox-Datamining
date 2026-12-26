-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local SessionTypeModule = require(script.Parent.SessionType)

return function(SessionService, ChildSid, p1)
	-- upvalues: SessionTypeModule (copy)
	assert(SessionService, "sessionManager can't be nil")
	SessionService:RemoveSessionsWithMetadataKey(SessionTypeModule.Metadata.GamePlay.GamePlaySession)
	SessionService:SetSession(SessionTypeModule.StructuralIdentifier.Level1, ChildSid, ChildSid)
	SessionService:SetMetadata(ChildSid, SessionTypeModule.Metadata.GamePlay.GamePlaySession, "True")
	
	if p1 then
		SessionService:SetMetadata(ChildSid, SessionTypeModule.Metadata.GamePlay.DeleteOnGameLeave, "True")
	end
end