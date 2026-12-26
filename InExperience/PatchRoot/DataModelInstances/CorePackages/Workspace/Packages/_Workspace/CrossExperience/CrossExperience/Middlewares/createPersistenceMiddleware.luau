-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local MemStorageService = game:GetService("MemStorageService")
local HttpService = game:GetService("HttpService")

return function(p1)
	-- upvalues: MemStorageService (copy), HttpService (copy)
	local Methods = {
		persist = function(_, Input)
			-- upvalues: MemStorageService (upval), p1 (copy), HttpService (upval)
			local Success, _ = pcall(function()
				-- upvalues: MemStorageService (upval), p1 (upval), HttpService (upval), Input (copy)
				MemStorageService:SetItem(p1.storeKey, HttpService:JSONEncode(Input))
			end)
			
			if not Success then
				print("PersistenceMiddleware - failed to update the store", p1.storeKey)
			end
			return Success
		end,
		restore = function()
			-- upvalues: MemStorageService (upval), p1 (copy), HttpService (upval)
			local Success, Result = pcall(function()
				-- upvalues: MemStorageService (upval), p1 (upval), HttpService (upval)
				local Item = MemStorageService:GetItem(p1.storeKey)
				
				if Item and Item ~= "" then
					return HttpService:JSONDecode(Item)
				else
					return nil
				end
			end)
			
			return if Success then Result else nil
		end,
		clean = function()
			-- upvalues: MemStorageService (upval), p1 (copy)
			local Success, _ = pcall(function()
				-- upvalues: MemStorageService (upval), p1 (upval)
				MemStorageService:SetItem(p1.storeKey, "")
			end)
			
			if not Success then
				print("PersistenceMiddleware - failed to clean the store", p1.storeKey)
			end
			return Success
		end
	}
	
	function Methods:getMiddleware()
		-- upvalues: Methods (copy)
		return function(Callback, p2)
			-- upvalues: Methods (upval)
			p2.changed:connect(function(Value, _)
				-- upvalues: Methods (upval), p2 (copy)
				Methods.persist(p2, Value)
			end)
			
			return function(p3)
				-- upvalues: Callback (copy)
				return Callback(p3)
			end
		end
	end
	
	return Methods
end