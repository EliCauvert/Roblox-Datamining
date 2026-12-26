-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ChatIntervention = script:FindFirstAncestor("ChatIntervention")
local Parent = ChatIntervention.Parent
local RoduxModule = require(Parent.Rodux)
local Actions = ChatIntervention.Actions
local Dictionary = require(Parent.llama).Dictionary

return RoduxModule.createReducer({
	isShowChatFeedbackModal = false,
	isShowChatFeedbackPill = false,
	isShowChatNudgeModal = false,
	isShowChatTimeoutModal = false
}, {
	[require(Actions.UpdateShowChatFeedbackModalAction).name] = function(p1, p2)
		-- upvalues: Dictionary (copy)
		return Dictionary.set(p1, "isShowChatFeedbackModal", p2.isShow)
	end,
	[require(Actions.UpdateShowChatFeedbackPillAction).name] = function(p1, p2)
		-- upvalues: Dictionary (copy)
		return Dictionary.set(p1, "isShowChatFeedbackPill", p2.isShow)
	end,
	[require(Actions.UpdateShowChatNudgeModalAction).name] = function(p1, p2)
		-- upvalues: Dictionary (copy)
		return Dictionary.set(p1, "isShowChatNudgeModal", p2.isShow)
	end,
	[require(Actions.UpdateShowChatTimeoutModalAction).name] = function(p1, p2)
		-- upvalues: Dictionary (copy)
		return Dictionary.set(p1, "isShowChatTimeoutModal", p2.isShow)
	end
})