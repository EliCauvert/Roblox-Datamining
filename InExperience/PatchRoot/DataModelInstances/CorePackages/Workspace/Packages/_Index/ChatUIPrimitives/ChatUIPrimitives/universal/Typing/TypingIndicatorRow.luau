local Players = game:GetService("Players")
local TextService = game:GetService("TextService")
local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local ComputeNameColorModule = require(ChatUIPrimitives.Utils.computeNameColor)
local EscapeRichTextModule = require(ChatUIPrimitives.Utils.escapeRichText)
local UseInExperienceLocalizationModule = require(ChatUIPrimitives.Hooks.useInExperienceLocalization)
local DebugModule = require(script.Parent.Debug)
local TypingDotsModule = require(script.Parent.TypingDots)
local _ = require(script.Parent.TypingTypes)
local FormatTypingTextModule = require(script.Parent.formatTypingText)
local RowHeightTweenModule = require(script.Parent.rowHeightTween)
local TypingDotsClockModule = require(script.Parent.typingDotsClock)
local UseReducedMotionModule = require(script.Parent.useReducedMotion)
local _Color3 = Color3.fromHex("#D5D7DD")
local BuilderSansMedium = Enum.Font.BuilderSansMedium
local _Vector2 = Vector2.new(100000, 100000)

local function resolvePlayer(UserId)
	-- upvalues: Players (copy), DebugModule (copy), ComputeNameColorModule (copy)
	local Player = Players:GetPlayerByUserId(UserId)
	
	return if Player == nil then DebugModule.resolveFake(UserId) else {
		displayName = Player.DisplayName,
		nameColor = if Player.Team then Player.TeamColor.Color else ComputeNameColorModule(Player.Name)
	}
end

local function toRichText(FormatResult, p1): string
	-- upvalues: EscapeRichTextModule (copy)
	local Buffer = table.create(#FormatResult)
	
	for _, value in FormatResult do
		local EscapeRichTextModuleResult = EscapeRichTextModule(value.text)
		
		if value.nameIndex then
			table.insert(Buffer, `<font color="#{p2[value.nameIndex].nameColor:ToHex()}">{EscapeRichTextModuleResult}</font>`)
		else
			table.insert(Buffer, EscapeRichTextModuleResult)
		end
	end
	return table.concat(Buffer)
end

return ReactModule.memo(function(Frame)
	-- upvalues: ReactModule (copy), SignalsReactModule (copy), TypingDotsClockModule (copy), UseReducedMotionModule (copy), RowHeightTweenModule (copy), DebugModule (copy), UseInExperienceLocalizationModule (copy), resolvePlayer (copy), BuilderSansMedium (copy), TextService (copy), _Vector2 (copy), FormatTypingTextModule (copy), toRichText (copy), _Color3 (copy), TypingDotsModule (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: Frame (copy)
		return Frame.store.heldTypers(Frame.channel)
	end, { Frame.store, Frame.channel })))
	local UserIds = UseSignalStateResult.userIds
	local UseTypingDotsClockResult = TypingDotsClockModule.useTypingDotsClock()
	local UseReducedMotionModuleResult = UseReducedMotionModule()
	local UseRefResult = ReactModule.useRef({ phase = "hidden", segment = nil })
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseRefResult (copy), RowHeightTweenModule (upval), UseSignalStateResult (copy), DebugModule (upval)
		local Current = UseRefResult.current
		Current.segment = RowHeightTweenModule.transition(Current.segment, Current.phase, UseSignalStateResult.phase, os.clock(), DebugModule.getExpandSeconds(), DebugModule.getCollapseSeconds())
		Current.phase = UseSignalStateResult.phase
		
		return Current.segment
	end, { UseSignalStateResult.phase })
	local UseInExperienceLocalizationModuleResult = UseInExperienceLocalizationModule()
	local UseStateResult, UseStateResult2 = ReactModule.useState(0)
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(Frame.AbsoluteSize.X)
	end, {})
	local ResolveTyper = Frame.resolveTyper or resolvePlayer
	local TextSize = Frame.textSize or 14
	local _Font = Frame.font or BuilderSansMedium
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UserIds (copy), ResolveTyper (copy), UseStateResult (copy), TextService (upval), TextSize (copy), _Font (copy), _Vector2 (upval), FormatTypingTextModule (upval), UseInExperienceLocalizationModuleResult (copy), toRichText (upval)
		local List = {}
		local DisplayNames = {}
		
		for _, userId in UserIds do
			local ResolveTyperResult = ResolveTyper(userId)
			
			if ResolveTyperResult then
				table.insert(List, ResolveTyperResult)
				table.insert(DisplayNames, ResolveTyperResult.displayName)
			end
		end
		if #DisplayNames == 0 then
			return nil
		else
			local FormatResult = FormatTypingTextModule.format(DisplayNames, UseInExperienceLocalizationModuleResult, function(String): boolean
				-- upvalues: UseStateResult (upval), TextService (upval), TextSize (upval), _Font (upval), _Vector2 (upval)
				return UseStateResult <= 0 or TextService:GetTextSize(String, TextSize, _Font, _Vector2).X <= UseStateResult
			end)
			local PlainText = FormatTypingTextModule.toPlainText(FormatResult)
			local IsUseStateResultBelow: boolean = UseStateResult <= 0 or TextService:GetTextSize(PlainText, TextSize, _Font, _Vector2).X <= UseStateResult
			
			return if IsUseStateResultBelow then toRichText(FormatResult, List) else ""
		end
	end, {
		UserIds, ResolveTyper, UseInExperienceLocalizationModuleResult, UseStateResult,
		TextSize, _Font
	})
	local IsNotHidden = UseSignalStateResult.phase ~= "hidden"
	local UseRefResult1 = ReactModule.useRef(false)
	local Ceiled = math.ceil(TextSize * 1.25)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult1 (copy), IsNotHidden (copy), DebugModule (upval), Frame (copy), Ceiled (copy)
		if UseRefResult1.current ~= IsNotHidden then
			UseRefResult1.current = IsNotHidden
			DebugModule.recordRowShift(Frame.channel, IsNotHidden, Ceiled)
		end
	end, { IsNotHidden, Frame.channel, Ceiled })
	local UseRefResult2 = ReactModule.useRef(nil)
	local Hidden = ReactModule.useRef("hidden")
	ReactModule.useEffect(function()
		-- upvalues: Hidden (copy), UseSignalStateResult (copy), DebugModule (upval), Frame (copy), UseRefResult2 (copy), UseMemoResult (copy)
		if Hidden.current ~= UseSignalStateResult.phase then
			Hidden.current = UseSignalStateResult.phase
			DebugModule.traceRowPhase(Frame.channel, UseSignalStateResult.phase, UseRefResult2.current, if UseMemoResult then UseMemoResult.seconds else nil)
		end
	end, { UseSignalStateResult.phase })
	ReactModule.useEffect(function()
		-- upvalues: Hidden (copy), DebugModule (upval), Frame (copy)
		return function()
			-- upvalues: Hidden (upval), DebugModule (upval), Frame (upval)
			if Hidden.current ~= "hidden" then
				Hidden.current = "hidden"
				DebugModule.traceRowPhase(Frame.channel, "hidden", nil, nil)
			end
		end
	end, { Frame.channel })
	
	if IsNotHidden then
		local MapResult = UseTypingDotsClockResult:map(function(p2)
			-- upvalues: UseReducedMotionModuleResult (copy), UseMemoResult (copy), RowHeightTweenModule (upval)
			return if UseReducedMotionModuleResult then if UseMemoResult then UseMemoResult.to else 1 else RowHeightTweenModule.evaluate(UseMemoResult, p2)
		end)
		local TextColor = Frame.textColor or _Color3
		local Largest = math.max(3, (math.floor(TextSize * 0.3)))
		
		return ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			ref = UseRefResult2,
			Size = MapResult:map(function(p2): UDim2
				-- upvalues: Ceiled (copy)
				return UDim2.new(1, 0, 0, (math.ceil(Ceiled * p2)))
			end),
			LayoutOrder = Frame.LayoutOrder
		}, if UseMemoResult1 == nil then nil else {
			Layout = ReactModule.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, 6)
			}),
			Dots = ReactModule.createElement(TypingDotsModule, {
				LayoutOrder = 1,
				dotSize = Largest,
				color = TextColor,
				strokeColor = Frame.textStrokeColor,
				strokeTransparency = Frame.textStrokeTransparency
			}),
			Label = ReactModule.createElement("TextLabel", {
				LayoutOrder = 2,
				BackgroundTransparency = 1,
				Size = UDim2.fromScale(0, 1),
				Font = _Font,
				TextSize = TextSize,
				TextColor3 = TextColor,
				TextStrokeColor3 = Frame.textStrokeColor,
				TextStrokeTransparency = Frame.textStrokeTransparency,
				RichText = true,
				Text = UseMemoResult1,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				[ReactModule.Change.AbsoluteSize] = UseResult
			}, {
				Flex = ReactModule.createElement("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill })
			})
		})
	else
		return nil
	end
end)