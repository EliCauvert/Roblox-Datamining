-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AssetService = game:GetService("AssetService")

return function(p1)
	-- upvalues: AssetService (copy)
	local Success, Result = pcall(function()
		-- upvalues: AssetService (upval), p1 (copy)
		return AssetService:ReadImageContentAsync(p1)
	end)
	
	return if Success then Result else nil
end