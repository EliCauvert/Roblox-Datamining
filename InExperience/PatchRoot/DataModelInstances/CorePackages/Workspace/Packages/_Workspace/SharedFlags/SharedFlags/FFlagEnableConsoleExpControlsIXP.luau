-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AppStorageService = game:GetService("AppStorageService")
local EnableConsoleExpControlsIXP684 = game:DefineFastFlag("EnableConsoleExpControlsIXP684", false)
local Success, Result = pcall(function()
	-- upvalues: AppStorageService (copy)
	return AppStorageService:GetItem("ExperienceMenuVersion")
end)

return if Success and (Result == "hamburger" or Result == "submenu") then EnableConsoleExpControlsIXP684 else false