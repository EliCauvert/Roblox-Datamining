-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local TopicContentsRodux = script:FindFirstAncestor("TopicContentsRodux")
local TopicContentsModelModule = require(TopicContentsRodux.TopicContentsModel)
local AddTopicContentsModule = require(TopicContentsRodux.AddTopicContents)
local Parent = TopicContentsRodux.Parent
local CryoModule = require(Parent.Cryo)
local AddTopicInfos = require(Parent.TopicInfosRodux).AddTopicInfos
local _ = require(Parent.DiscoveryTypes)

return {
	key = "TopicContentsKey",
	reducer = function(p1, p2)
		-- upvalues: AddTopicInfos (copy), TopicContentsModelModule (copy), CryoModule (copy), AddTopicContentsModule (copy)
		local p3 = p1 or {}
		
		if p2.type == AddTopicInfos.name then
			local T = {}
			
			for _, TopicInfo in pairs(p2.topicInfos) do
				T[TopicInfo.uniqueKey] = p3[TopicInfo.uniqueKey] or TopicContentsModelModule.new()
			end
			p3 = CryoModule.Dictionary.join(p3, T)
			
			return p3
		else
			if p2.type == AddTopicContentsModule.name then
				local TopicContents = p2.topicContents
				local Entry = p3[p2.topicKey]
				
				if Entry ~= nil then
					if p2.isAppend then
						TopicContents.entries = CryoModule.List.join(Entry.entries, TopicContents.entries)
					end
					if TopicContents.updatedTimestamp == nil then
						TopicContents.updatedTimestamp = Entry.updatedTimestamp
					end
				end
				if TopicContents.updatedTimestamp == nil then
					TopicContents.updatedTimestamp = tick()
				end
				p3 = CryoModule.Dictionary.join(p3, { [p2.topicKey] = TopicContents })
			end
			return p3
		end
	end
}