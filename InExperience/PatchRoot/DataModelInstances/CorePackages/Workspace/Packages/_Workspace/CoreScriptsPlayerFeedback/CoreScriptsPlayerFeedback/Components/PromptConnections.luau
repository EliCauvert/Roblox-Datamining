-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local CoreScriptsPlayerFeedback = script:FindFirstAncestor("CoreScriptsPlayerFeedback")
local Parent = CoreScriptsPlayerFeedback.Parent
local ReactUtilsModule = require(Parent.ReactUtils)
local GetFFlagEnablePlayerSupportPromptModule = require(CoreScriptsPlayerFeedback.Flags.GetFFlagEnablePlayerSupportPrompt)
local ReactModule = require(Parent.React)
local UseEventConnectionFunction = ReactUtilsModule.useEventConnection
local FFlagEnablePlayerSupportPromptModule = GetFFlagEnablePlayerSupportPromptModule()
local MemoResult = ReactModule.memo(function(p1)
	-- upvalues: UseEventConnectionFunction (copy)
	UseEventConnectionFunction(p1.event, p1.handler)
	
	return nil
end)

return (ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), FFlagEnablePlayerSupportPromptModule (copy), MemoResult (copy)
	local SocialService = game:GetService("SocialService")
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: p1 (copy)
		p1.openFeedbackPrompt()
	end, { p1.openFeedbackPrompt })
	local UseResult1 = ReactModule.useCallback(function(FeedbackType, p2)
		-- upvalues: p1 (copy)
		local IsPlayerSupportMatch = false
		pcall(function()
			-- upvalues: IsPlayerSupportMatch (ref), FeedbackType (copy)
			IsPlayerSupportMatch = FeedbackType == Enum.FeedbackType.PlayerSupport
		end)
		
		if not IsPlayerSupportMatch then
			p1.openFeedbackPrompt()
		elseif p1.openPlayerSupportPrompt then
			p1.openPlayerSupportPrompt(p2)
		else
			p1.openFeedbackPrompt()
		end
	end, { p1.openFeedbackPrompt, p1.openPlayerSupportPrompt })
	local UseResult2 = if FFlagEnablePlayerSupportPromptModule then UseResult1 else UseResult
	local UseResult3 = ReactModule.useCallback(function(p2)
		-- upvalues: p1 (copy)
		if p1.openUnavailablePrompt then
			p1.openUnavailablePrompt(p2)
		end
	end, { p1.openUnavailablePrompt })
	local UseResult31 = ReactModule.useCallback(function(p2, FeedbackType)
		-- upvalues: p1 (copy)
		local IsPlayerSupportMatch = false
		pcall(function()
			-- upvalues: IsPlayerSupportMatch (ref), FeedbackType (copy)
			IsPlayerSupportMatch = FeedbackType == Enum.FeedbackType.PlayerSupport
		end)
		
		if IsPlayerSupportMatch then
			if p1.openPlayerSupportUnavailablePrompt then
				p1.openPlayerSupportUnavailablePrompt(p2)
			end
		elseif p1.openUnavailablePrompt then
			p1.openUnavailablePrompt(p2)
		end
	end, {
		p1.openUnavailablePrompt,
		p1.openPlayerSupportUnavailablePrompt
	})
	local UseResult4 = if FFlagEnablePlayerSupportPromptModule then UseResult31 else UseResult3
	local Event = nil
	local Event1 = nil
	
	if SocialService then
		local Success, Result = pcall(function()
			-- upvalues: SocialService (copy)
			return SocialService.ShowPromptFeedbackSubmission
		end)
		
		if Success then
			Event = Result
		end
		local Success1, Result1 = pcall(function()
			-- upvalues: SocialService (copy)
			return SocialService.ShowPromptFeedbackUnavailable
		end)
		
		if Success1 then
			Event1 = Result1
		end
	end
	return ReactModule.createElement(ReactModule.Fragment, {}, {
		Show = Event and ReactModule.createElement(MemoResult, { event = Event, handler = UseResult2 }) or nil,
		Unavailable = Event1 and ReactModule.createElement(MemoResult, { event = Event1, handler = UseResult4 }) or nil
	})
end))