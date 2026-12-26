-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script.Parent.Parent
local LlamaModule = require(Parent.Parent.llama)
local _ = require(Parent.roduxFriendsTypes)
local GetDeepValueModule = require(Parent.getDeepValue)

local function v4(p1, p2): boolean
	return p1.rank < p2.rank
end

return function(p1)
	-- upvalues: GetDeepValueModule (copy), LlamaModule (copy), v4 (copy)
	local KeyPath = p1.keyPath
	
	return function(p2, p3)
		-- upvalues: GetDeepValueModule (upval), KeyPath (copy), LlamaModule (upval), v4 (upval)
		local DeepValueModule = GetDeepValueModule(p2, string.format("%s.recommendations.byUserId.%s", KeyPath, p3)) or {}
		
		return LlamaModule.List.sort(LlamaModule.Dictionary.values(DeepValueModule), v4)
	end
end