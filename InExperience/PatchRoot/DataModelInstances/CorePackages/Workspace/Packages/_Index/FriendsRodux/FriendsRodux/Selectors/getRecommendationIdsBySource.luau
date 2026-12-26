-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local GetDeepValueModule = require(Parent.getDeepValue)
local _ = require(Parent.roduxFriendsTypes)
local Object = require(Parent1.LuauPolyfill).Object

return function(p1)
	-- upvalues: GetDeepValueModule (copy), Object (copy)
	local KeyPath = p1.keyPath
	
	return function(p2)
		-- upvalues: GetDeepValueModule (upval), KeyPath (copy), Object (upval)
		return function(p3)
			-- upvalues: GetDeepValueModule (upval), p2 (copy), KeyPath (upval), Object (upval)
			local DeepValueModule = GetDeepValueModule(p2, string.format("%s.recommendations.bySource.%s", KeyPath, p3 or "")) or {}
			
			return Object.keys(DeepValueModule)
		end
	end
end