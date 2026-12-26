-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local HttpService = game:GetService("HttpService")
local AppStorageService = game:GetService("AppStorageService")

return function(p1)
	-- upvalues: HttpService (copy), AppStorageService (copy)
	local Json = HttpService:JSONEncode({
		itemsPerRow = p1.items_per_row,
		rowsAboveFold = p1.rows_above_fold
	})
	local Success, Result = pcall(function()
		-- upvalues: AppStorageService (upval)
		return AppStorageService:GetItem("HomePageSduiCollectionLayout")
	end)
	
	if not Success or Result ~= Json then
		pcall(function()
			-- upvalues: AppStorageService (upval), Json (copy)
			AppStorageService:SetItem("HomePageSduiCollectionLayout", Json)
			AppStorageService:Flush()
		end)
	end
end