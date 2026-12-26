-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local MemStorageService = game:GetService("MemStorageService")

return function(Key)
	-- upvalues: MemStorageService (copy)
	local Success, Result = pcall(function()
		-- upvalues: MemStorageService (upval), Key (copy)
		return MemStorageService:GetItem(Key)
	end)
	
	return if Success and Result and Result ~= "" then Result else nil
end