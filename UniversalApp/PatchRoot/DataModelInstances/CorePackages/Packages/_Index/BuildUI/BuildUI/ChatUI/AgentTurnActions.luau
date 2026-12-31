local BuildUI = script:FindFirstAncestor("BuildUI")
local Parent = BuildUI.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ChatHostModule = require(BuildUI.ChatHost)
local _ = require(BuildUI.ChatCore.chatTypes)
local IconButton = FoundationModule.IconButton
local View = FoundationModule.View
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local IconName = FoundationModule.Enums.IconName
local IconVariant = FoundationModule.Enums.IconVariant
local InputSize = FoundationModule.Enums.InputSize
local t = {}

local function useAgentMessageCopy(MessageText, Callback)
	-- upvalues: ReactModule (copy), ChatHostModule (copy), IconName (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseRefResult = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: MessageText (copy), ChatHostModule (upval), Callback (copy), UseStateResult2 (copy), UseRefResult (copy)
		if MessageText ~= nil and MessageText ~= "" then
			ChatHostModule.copyToClipboard(MessageText, { context = "Build-AgentMessage" })
		end
		if Callback ~= nil then
			Callback()
		end
		UseStateResult2(true)
		
		if UseRefResult.current ~= nil then
			task.cancel(UseRefResult.current)
		end
		UseRefResult.current = task.delay(2, function()
			-- upvalues: UseRefResult (upval), UseStateResult2 (upval)
			UseRefResult.current = nil
			UseStateResult2(false)
		end)
	end, { MessageText, Callback })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy)
		return function()
			-- upvalues: UseRefResult (upval)
			if UseRefResult.current ~= nil then
				task.cancel(UseRefResult.current)
			end
		end
	end, {})
	
	return if UseStateResult then IconName.CheckLarge else IconName.TwoStackedSquares, UseResult
end

return function(Frame)
	-- upvalues: t (copy), ReactModule (copy), useAgentMessageCopy (copy), IconButton (copy), InputSize (copy), ButtonVariant (copy), IconName (copy), IconVariant (copy), View (copy)
	local TestId = Frame.testId or "ChatUI.AgentTurnActions"
	local TurnFeedbackIds = Frame.turnFeedbackIds or t
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseAgentMessageCopyResult, UseAgentMessageCopyResult2 = useAgentMessageCopy(Frame.messageText, (ReactModule.useCallback(function()
		-- upvalues: Frame (copy), TurnFeedbackIds (copy)
		if Frame.onFeedback ~= nil then
			Frame.onFeedback("copy", TurnFeedbackIds)
		end
	end, { Frame.onFeedback, TurnFeedbackIds })))
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult (copy), UseStateResult2 (copy), Frame (copy), TurnFeedbackIds (copy)
		if UseStateResult == "thumbs_up" then return end
		UseStateResult2("thumbs_up")
		
		if Frame.onFeedback ~= nil then
			Frame.onFeedback("thumbs_up", TurnFeedbackIds)
		end
	end, { UseStateResult, Frame.onFeedback, TurnFeedbackIds })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult (copy), UseStateResult2 (copy), Frame (copy), TurnFeedbackIds (copy)
		if UseStateResult == "thumbs_down" then return end
		UseStateResult2("thumbs_down")
		
		if Frame.onFeedback ~= nil then
			Frame.onFeedback("thumbs_down", TurnFeedbackIds)
		end
	end, { UseStateResult, Frame.onFeedback, TurnFeedbackIds })
	local IsNotMessageTextMatch: boolean = Frame.messageText ~= nil and Frame.messageText ~= ""
	local HasOnFeedback = Frame.onFeedback ~= nil
	
	if not IsNotMessageTextMatch and not HasOnFeedback and Frame.extraActions == nil then
		return nil
	end
	local t1 = {}
	
	if IsNotMessageTextMatch then
		t1.Copy = ReactModule.createElement(IconButton, {
			LayoutOrder = 1,
			icon = UseAgentMessageCopyResult,
			onActivated = UseAgentMessageCopyResult2,
			size = InputSize.Small,
			variant = ButtonVariant.Utility,
			testId = `{TestId}.Copy`
		})
	end
	if HasOnFeedback then
		local Config = if UseStateResult == "thumbs_down" then { name = IconName.ThumbDown, variant = IconVariant.Filled } else IconName.ThumbDown
		t1.ThumbsUp = ReactModule.createElement(IconButton, {
			LayoutOrder = 2,
			icon = if UseStateResult == "thumbs_up" then { name = IconName.ThumbUp, variant = IconVariant.Filled } else IconName.ThumbUp,
			isDisabled = Frame.isRatingDisabled,
			onActivated = UseResult,
			size = InputSize.Small,
			variant = ButtonVariant.Utility,
			testId = `{TestId}.ThumbsUp`
		})
		t1.ThumbsDown = ReactModule.createElement(IconButton, {
			LayoutOrder = 3,
			icon = Config,
			isDisabled = Frame.isRatingDisabled,
			onActivated = UseResult1,
			size = InputSize.Small,
			variant = ButtonVariant.Utility,
			testId = `{TestId}.ThumbsDown`
		})
	end
	if Frame.extraActions ~= nil then
		t1.Extra = ReactModule.createElement(View, {
			LayoutOrder = 4,
			tag = "row align-y-center gap-small auto-xy"
		}, { Content = Frame.extraActions })
	end
	return ReactModule.createElement(View, {
		tag = "row align-y-center size-full-0 auto-y padding-top-small",
		LayoutOrder = Frame.LayoutOrder,
		testId = TestId
	}, {
		Actions = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = "row wrap align-x-right align-y-center gap-small auto-xy"
		}, t1)
	})
end