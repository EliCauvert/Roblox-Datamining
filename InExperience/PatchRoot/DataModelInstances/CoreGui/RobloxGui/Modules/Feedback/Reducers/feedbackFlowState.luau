-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local CorePackages = game:GetService("CorePackages")
local CryoModule = require(CorePackages.Packages.Cryo)
local RoduxModule = require(CorePackages.Packages.Rodux)
local Parent = script.Parent.Parent

return RoduxModule.createReducer({
	feedbackReason = 0,
	feedbackFlowState = require(Parent.Resources.Constants).State.Default
}, {
	[require(Parent.Actions.SetFeedbackFlowState).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { feedbackFlowState = p2.feedbackFlowState })
	end,
	[require(Parent.Actions.SetFeedbackReason).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { feedbackReason = p2.feedbackReason })
	end
})