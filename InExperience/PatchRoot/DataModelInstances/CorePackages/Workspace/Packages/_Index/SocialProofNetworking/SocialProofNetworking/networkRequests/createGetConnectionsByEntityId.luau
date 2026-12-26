-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local SocialProofNetworking = script:FindFirstAncestor("SocialProofNetworking")
local SocialProofUrlModule = require(SocialProofNetworking.SOCIAL_PROOF_URL)
local _ = require(SocialProofNetworking.types)

return function(p1)
	-- upvalues: SocialProofUrlModule (copy)
	return p1.roduxNetworking.POST("GetConnectionsByEntityId", function(Callback, p2)
		-- upvalues: SocialProofUrlModule (upval)
		return (Callback(SocialProofUrlModule):path("social-proof-api"):path("v1"):path("social-proof"):path("entity"):path("connections"):body({
			entityId = p2.entityId,
			entityType = p2.entityType,
			connectionType = p2.connectionType,
			cursor = p2.cursor
		}))
	end)
end