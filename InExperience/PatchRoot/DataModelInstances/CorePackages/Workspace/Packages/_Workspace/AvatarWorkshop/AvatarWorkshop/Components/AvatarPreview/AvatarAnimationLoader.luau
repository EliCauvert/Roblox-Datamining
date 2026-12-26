-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local InsertService = game:GetService("InsertService")

return {
	loadEmoteAnimation = function(AssetId)
		-- upvalues: InsertService (copy)
		local Success, Result = pcall(function()
			-- upvalues: InsertService (upval), AssetId (copy)
			return InsertService:LoadAsset(AssetId)
		end)
		
		if not Success then
			error(Result, 0)
		end
		local Animation = Result:FindFirstChildWhichIsA("Animation", true)
		local AnimationClone = if Animation then Animation:Clone() else nil
		Result:Destroy()
		
		return AnimationClone
	end
}