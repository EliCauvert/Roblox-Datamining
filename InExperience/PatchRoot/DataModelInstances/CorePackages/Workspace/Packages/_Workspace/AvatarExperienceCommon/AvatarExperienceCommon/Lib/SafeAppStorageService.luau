-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local AppStorageService = game:GetService("AppStorageService")
local Dev = _G.__DEV__ or false
local T = {}

return {
	getItem = function(Key, p1)
		-- upvalues: Dev (copy), T (ref), AppStorageService (copy)
		if Dev or p1 then
			return T[Key] or ""
		else
			local Success, Result = pcall(function()
				-- upvalues: AppStorageService (upval), Key (copy)
				return AppStorageService:GetItem(Key)
			end)
			
			return if Success then Result else T[Key] or ""
		end
	end,
	setItem = function(Key, Value, p1)
		-- upvalues: Dev (copy), T (ref), AppStorageService (copy)
		if Dev or p1 then
			T[Key] = Value
			
			return
		end
		if not pcall(function()
			-- upvalues: AppStorageService (upval), Key (copy), Value (copy)
			AppStorageService:SetItem(Key, Value)
		end) then
			T[Key] = Value
		end
	end,
	flush = function()
		-- upvalues: AppStorageService (copy)
		pcall(function()
			-- upvalues: AppStorageService (upval)
			AppStorageService:Flush()
		end)
	end,
	_resetMemStorageForTesting = function(p1)
		-- upvalues: T (ref)
		T = p1 or {}
	end
}