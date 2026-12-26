-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local AppStorageService = game:GetService("AppStorageService")
local ConstantsModule = require(SquadsCore.Common.Constants)
local RoduxSquadsModule = require(SquadsCore.RoduxSquads)

return function()
	-- upvalues: AppStorageService (copy), ConstantsModule (copy), RoduxSquadsModule (copy)
	AppStorageService:SetItem(ConstantsModule.ACTIVE_SQUAD_APP_STORAGE_KEY, "")
	AppStorageService:Flush()
	RoduxSquadsModule.PersistManagers.currentSquadPersistManager.reset()
end