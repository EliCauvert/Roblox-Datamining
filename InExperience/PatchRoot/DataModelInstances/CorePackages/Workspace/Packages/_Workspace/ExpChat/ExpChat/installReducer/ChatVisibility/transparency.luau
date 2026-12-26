-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatSharedModule = require(Parent.ExpChatShared)
local RoduxModule = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local Actions = ExpChat.Actions
local ChatInputBarConfigurationEnabledModule = require(Actions.ChatInputBarConfigurationEnabled)
local ChatTopBarButtonActivatedModule = require(Actions.ChatTopBarButtonActivated)
local SetCoreGuiEnabledChangedModule = require(Actions.SetCoreGuiEnabledChanged)
local ClientAppLoaded = ExpChatSharedModule.Actions.ClientAppLoaded
local UserInteractionModule = require(ExpChat.Actions.UserInteraction)
local IncomingMessageReceivedModule = require(Actions.IncomingMessageReceived)
local Config = {
	textDurationUntilFadeout = 30,
	backgroundDurationUntilFadeout = 3.5,
	lastGeneralActivityTimestamp = 0,
	lastMessageActivityTimestamp = 0,
	isTextBoxFocused = false
}

local function reset(p1)
	-- upvalues: Dictionary (copy), Config (copy)
	local ClockTime = os.clock()
	
	return Dictionary.join(Config, {
		isTextBoxFocused = p1.isTextBoxFocused,
		lastGeneralActivityTimestamp = ClockTime,
		lastMessageActivityTimestamp = ClockTime
	})
end

local function resetTextOnly(p1)
	-- upvalues: Dictionary (copy)
	return Dictionary.join(p1, {
		isTextBoxFocused = p1.isTextBoxFocused,
		lastMessageActivityTimestamp = os.clock()
	})
end

return RoduxModule.createReducer(Config, {
	[ChatInputBarConfigurationEnabledModule.name] = function(p1, p2)
		-- upvalues: reset (copy)
		if p2.enabled then
			return reset(p1)
		else
			return p1
		end
	end,
	[ChatTopBarButtonActivatedModule.name] = function(p1, p2)
		-- upvalues: reset (copy)
		if p2.isVisible then
			return reset(p1)
		else
			return p1
		end
	end,
	[SetCoreGuiEnabledChangedModule.name] = function(p1, p2)
		-- upvalues: reset (copy)
		if p2.enabled then
			return reset(p1)
		else
			return p1
		end
	end,
	[ClientAppLoaded.name] = function(p1, _)
		-- upvalues: reset (copy)
		return reset(p1)
	end,
	[UserInteractionModule.name] = function(p1, p2)
		-- upvalues: Dictionary (copy), Config (copy), reset (copy)
		if p2.interaction == "focus" then
			local JoinFunction = Dictionary.join
			local ClockTime = os.clock()
			
			return JoinFunction(Dictionary.join(Config, {
				isTextBoxFocused = p1.isTextBoxFocused,
				lastGeneralActivityTimestamp = ClockTime,
				lastMessageActivityTimestamp = ClockTime
			}), { isTextBoxFocused = true })
		elseif p2.interaction == "unfocus" then
			local JoinFunction1 = Dictionary.join
			local ClockTime = os.clock()
			
			return JoinFunction1(Dictionary.join(Config, {
				isTextBoxFocused = p1.isTextBoxFocused,
				lastGeneralActivityTimestamp = ClockTime,
				lastMessageActivityTimestamp = ClockTime
			}), { isTextBoxFocused = false })
		else
			return reset(p1)
		end
	end,
	[IncomingMessageReceivedModule.name] = function(p1, _)
		-- upvalues: resetTextOnly (copy)
		return resetTextOnly(p1)
	end
})