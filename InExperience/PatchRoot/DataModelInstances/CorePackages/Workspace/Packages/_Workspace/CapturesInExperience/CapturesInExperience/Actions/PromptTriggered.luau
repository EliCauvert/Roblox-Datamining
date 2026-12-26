-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent.Parent
local RoduxModule = require(Parent.Parent.Rodux)
local _ = require(Parent.Enums.PromptType)
local _ = require(Parent.Types)

return RoduxModule.makeActionCreator(script.Name, function(PromptId, PromptType, PromptData)
	return {
		promptData = PromptData,
		promptId = PromptId,
		promptType = PromptType
	}
end)