-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local LocalizationService = game:GetService("LocalizationService")
local Players = game:GetService("Players")
local Flag = false
task.spawn(function()
	-- upvalues: Players (copy), LocalizationService (copy), Flag (ref)
	local LocalPlayer = Players.LocalPlayer
	while not LocalPlayer do
		Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
		LocalPlayer = Players.LocalPlayer
	end
	local Success, Result = pcall(LocalizationService.GetCountryRegionForPlayerAsync, LocalizationService, LocalPlayer)
	
	if not Success then return end
	if Result == "GB" then
		Flag = true
	end
end)

return function()
	-- upvalues: Flag (ref)
	return Flag
end