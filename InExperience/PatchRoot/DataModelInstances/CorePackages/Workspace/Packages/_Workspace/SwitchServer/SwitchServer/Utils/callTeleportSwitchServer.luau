-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local TeleportService = game:GetService("TeleportService")

return function(GameIdsToExclude)
	-- upvalues: TeleportService (copy)
	if GameIdsToExclude == nil then
		TeleportService:TeleportSwitchServer()
	else
		TeleportService:TeleportSwitchServer(GameIdsToExclude)
	end
end