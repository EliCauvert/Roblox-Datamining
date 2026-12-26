-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SessionService = game:GetService("SessionService")

return {
	setPlayIntent = function(Value)
		-- upvalues: SessionService (copy)
		if SessionService:SessionExists("level2a") then
			SessionService:SetMetadata("level2a", "playIntentId", Value)
		end
	end
}