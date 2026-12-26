-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local AppCommonLibModule = require(script:FindFirstAncestor("SduiSharedUtilities").Parent.AppCommonLib)

return function()
	-- upvalues: AppCommonLibModule (copy)
	local Meta = setmetatable({}, { __mode = "v" })
	
	return {
		register = function(Key, p1)
			-- upvalues: Meta (copy), AppCommonLibModule (upval)
			local Entry = Meta[Key]
			
			if Entry == nil then
				Entry = AppCommonLibModule.Signal.new()
				Meta[Key] = Entry
			end
			local Connection = Entry:connect(p1)
			
			return function()
				-- upvalues: Connection (copy)
				Connection.disconnect()
			end
		end,
		activate = function(p1)
			-- upvalues: Meta (copy)
			local Entry = Meta[p1]
			
			if Entry then
				Entry:fire()
			end
		end
	}
end