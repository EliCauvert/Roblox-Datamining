-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local HttpService = game:GetService("HttpService")
local AppStorageService = game:GetService("AppStorageService")

return {
	getTableAppStorageKey = function(Key)
		-- upvalues: AppStorageService (copy), HttpService (copy)
		local Success, Result = pcall(function()
			-- upvalues: AppStorageService (upval), Key (copy)
			return AppStorageService:GetItem(Key)
		end)
		
		if Success and Result ~= nil then
			return HttpService:JSONDecode(Result)
		else
			return {}
		end
	end,
	setTableAppStorageKey = function(Key, p1)
		-- upvalues: AppStorageService (copy)
		pcall(function()
			-- upvalues: AppStorageService (upval), Key (copy), p1 (copy)
			AppStorageService:SetItem(Key, (tostring(p1)))
			AppStorageService:Flush()
		end)
	end
}