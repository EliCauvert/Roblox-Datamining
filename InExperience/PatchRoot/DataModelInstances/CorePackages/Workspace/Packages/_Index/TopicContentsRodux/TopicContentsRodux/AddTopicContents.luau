-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script:FindFirstAncestor("TopicContentsRodux").Parent
local MakeActionCreatorFunction = require(Parent.Rodux).makeActionCreator
local _ = require(Parent.DiscoveryTypes)

return MakeActionCreatorFunction(script.Name, function(TopicKey, TopicContents, IsAppend)
	return {
		topicKey = TopicKey,
		topicContents = TopicContents,
		isAppend = IsAppend
	}
end)