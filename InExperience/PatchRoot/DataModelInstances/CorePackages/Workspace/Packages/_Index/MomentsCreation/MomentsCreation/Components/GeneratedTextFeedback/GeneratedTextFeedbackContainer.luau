-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("MomentsCreation").Parent.React)
local GeneratedTextFeedbackViewModule = require(script.Parent.GeneratedTextFeedbackView)
local UseGeneratedTextFeedbackViewModelModule = require(script.Parent.useGeneratedTextFeedbackViewModel)

return function(p1)
	-- upvalues: UseGeneratedTextFeedbackViewModelModule (copy), ReactModule (copy), GeneratedTextFeedbackViewModule (copy)
	return ReactModule.createElement(GeneratedTextFeedbackViewModule, (UseGeneratedTextFeedbackViewModelModule(p1)))
end