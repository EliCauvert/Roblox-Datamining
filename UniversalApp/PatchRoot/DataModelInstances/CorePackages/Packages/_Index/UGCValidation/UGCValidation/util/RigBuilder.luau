-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Players = game:GetService("Players")

return {
	createDefaultCharacter = function(p1)
		-- upvalues: Players (copy)
		local HumanoidModelFromDescriptionAsync = if game:GetEngineFeature("AsyncRenamesUsedInLuaApps") then Players:CreateHumanoidModelFromDescriptionAsync(Instance.new("HumanoidDescription"), Enum.HumanoidRigType.R15) else game.Players:CreateHumanoidModelFromDescription(Instance.new("HumanoidDescription"), Enum.HumanoidRigType.R15)
		
		for _, Descendant in HumanoidModelFromDescriptionAsync:GetDescendants() do
			if Descendant:IsA("Decal") then
				Descendant.Transparency = 1
			elseif Descendant:IsA("MeshPart") then
				Descendant.Transparency = 0
				Descendant.CanCollide = false
			elseif Descendant:IsA("Motor6D") and p1 then
				Descendant:Destroy()
			end
		end
		return HumanoidModelFromDescriptionAsync
	end
}