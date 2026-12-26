-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script.Parent.Parent
local GetDeepValueModule = require(Parent.getDeepValue)
local _ = require(Parent.roduxFriendsTypes)
local FilterByKeysModule = require(script.Parent.filterByKeys)

return function(p1)
	-- upvalues: GetDeepValueModule (copy), FilterByKeysModule (copy)
	local KeyPath = p1.keyPath
	
	return function(p2)
		-- upvalues: GetDeepValueModule (upval), KeyPath (copy), FilterByKeysModule (upval)
		return function(p3)
			-- upvalues: GetDeepValueModule (upval), p2 (copy), KeyPath (upval), FilterByKeysModule (upval)
			local DeepValueModule = GetDeepValueModule(p2, string.format("%s.friendshipStatus", KeyPath)) or {}
			
			if p3 then
				return FilterByKeysModule(p3, DeepValueModule)
			else
				return DeepValueModule
			end
		end
	end
end