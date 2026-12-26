-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local TopicInfosRodux = script:FindFirstAncestor("TopicInfosRodux")
local AddTopicInfosModule = require(TopicInfosRodux.AddTopicInfos)
local Parent = TopicInfosRodux.Parent
local CryoModule = require(Parent.Cryo)
local _ = require(Parent.DiscoveryTypes)

return {
	key = "TopicInfosKey",
	reducer = function(p1, p2)
		-- upvalues: AddTopicInfosModule (copy), CryoModule (copy)
		local p3 = p1 or {}
		assert(p3, "")
		
		if p2.type == AddTopicInfosModule.name then
			local T = {}
			
			for _, TopicInfo in p2.topicInfos do
				T[TopicInfo.uniqueKey] = TopicInfo
			end
			p3 = CryoModule.Dictionary.join(p3, T)
		end
		return p3
	end
}