-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AvatarEditorService = game:GetService("AvatarEditorService")
local Players = game:GetService("Players")

return if require(script.Parent.Parent.Flags.FFlagTopBarDeprecateRespawnRodux) then nil else function(p1)
	-- upvalues: AvatarEditorService (copy), Players (copy)
	local State = p1:getState()
	AvatarEditorService:BustAvatarFetchCache()
	
	if State.respawn.customCallback then
		State.respawn.customCallback:Fire()
		
		return
	end
	local Character = Players.LocalPlayer.Character
	
	if Character ~= nil then
		local Humanoid = Character:FindFirstChild("Humanoid")
		
		if Humanoid ~= nil and Humanoid:IsA("Humanoid") then
			Humanoid.Health = 0
		end
	end
end