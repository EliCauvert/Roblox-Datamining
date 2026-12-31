local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UsePreferencesFunction = FoundationModule.Hooks.usePreferences
local View = FoundationModule.View
local Text = FoundationModule.Text
local MarqueeTextMotionModule = require(script.Parent.MarqueeTextMotion)
local MarqueePlayStatus = require(SocialCarousel.Common.Enums).MarqueePlayStatus
local FFlagSocialCarouselSubtitleLineHeightModule = require(SocialCarousel.Flags.FFlagSocialCarouselSubtitleLineHeight)

local function renderCopy(Text1, UseMemoResult, XOffset1, XOffset)
	-- upvalues: ReactModule (copy), Text (copy)
	return ReactModule.createElement(Text, {
		tag = "auto-y text-align-x-left content-default",
		Text = Text1,
		fontStyle = UseMemoResult,
		TextTruncate = Enum.TextTruncate.None,
		Size = UDim2.fromOffset(XOffset, 0),
		Position = UDim2.fromOffset(XOffset1, 0)
	})
end

return function(Frame)
	-- upvalues: UseTokensFunction (copy), UsePreferencesFunction (copy), FFlagSocialCarouselSubtitleLineHeightModule (copy), ReactModule (copy), MarqueeTextMotionModule (copy), MarqueePlayStatus (copy), View (copy), renderCopy (copy), Text (copy)
	local UseTokensResult = UseTokensFunction()
	local UsePreferencesResult = UsePreferencesFunction()
	local FontStyle = Frame.fontStyle or UseTokensResult.Typography.LabelSmall
	local UseMemoResult = if FFlagSocialCarouselSubtitleLineHeightModule then ReactModule.useMemo(function()
		-- upvalues: FontStyle (copy)
		if FontStyle.LineHeight == nil or FontStyle.LineHeight >= 1 then
			return FontStyle
		else
			local Copy = table.clone(FontStyle)
			Copy.LineHeight = 1
			
			return Copy
		end
	end, { FontStyle }) else FontStyle
	local DEFAULTSPEED = if Frame.speed == nil then MarqueeTextMotionModule.DEFAULT_SPEED else Frame.speed
	local DEFAULTMAXLOOPS = if Frame.maxLoops == nil then MarqueeTextMotionModule.DEFAULT_MAX_LOOPS else Frame.maxLoops
	local PlayStatus = Frame.playStatus or MarqueePlayStatus.Playing
	local ReducedMotion = if Frame.reducedMotion == nil then UsePreferencesResult.reducedMotion else Frame.reducedMotion
	local Direction = Frame.direction or MarqueeTextMotionModule.textDirectionFromLocale(game:GetService("LocalizationService").RobloxLocaleId)
	local Heartbeat = Frame.heartbeat or game:GetService("RunService").Heartbeat
	local UseStateResult, UseStateResult2 = ReactModule.useState(0)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(0)
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(false)
	local UseRefResult = ReactModule.useRef(if Frame.initialOffset == nil then 0 else Frame.initialOffset)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(UseRefResult.current)
	local UseRefResult1 = ReactModule.useRef(0)
	local UseRefResult2 = ReactModule.useRef(false)
	local UseRefResult3 = ReactModule.useRef(Frame.saveOffset)
	UseRefResult3.current = Frame.saveOffset
	local TravelDistanceResult: number = MarqueeTextMotionModule.travelDistance(UseStateResult, UseStateResult1)
	local OverflowsResult = MarqueeTextMotionModule.overflows(UseStateResult, UseStateResult1)
	local OverflowsResult1 = PlayStatus ~= MarqueePlayStatus.Idle and (not ReducedMotion and (not UseStateResult3 and (TravelDistanceResult > 0 and (OverflowsResult or Frame.marqueeShortTitlesEnabled == true))))
	local OverflowsResult2 = Frame.holdForNextLoop == true and (UseStateResult3 and (PlayStatus ~= MarqueePlayStatus.Idle and (not ReducedMotion and (TravelDistanceResult > 0 and (OverflowsResult or Frame.marqueeShortTitlesEnabled == true)))))
	local IsPlayStatusMatch: boolean = OverflowsResult1 and PlayStatus == MarqueePlayStatus.Playing
	local OverflowsResult1_1 = OverflowsResult1 or OverflowsResult2
	local OverflowsResult3 = not OverflowsResult1_1 and OverflowsResult
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), UseRefResult1 (copy), UseRefResult2 (copy), UseBindingResult2 (copy), UseStateResult2_2 (copy), UseRefResult3 (copy)
		local Current = UseRefResult.current
		UseRefResult.current = 0
		UseRefResult1.current = 0
		UseRefResult2.current = false
		UseBindingResult2(Current)
		UseStateResult2_2(false)
		local CurrentFunction: (any) -> () = UseRefResult3.current
		
		if CurrentFunction ~= nil then
			CurrentFunction(Current)
		end
	end, {
		Frame.text,
		DEFAULTMAXLOOPS,
		ReducedMotion,
		Frame.runId,
		UseRefResult3
	})
	local UseResult = ReactModule.useCallback(function(p1)
		-- upvalues: IsPlayStatusMatch (copy), MarqueeTextMotionModule (upval), UseBindingResult (copy), UseRefResult1 (copy), TravelDistanceResult (copy), DEFAULTSPEED (copy), DEFAULTMAXLOOPS (copy), UseRefResult2 (copy), UseBindingResult2 (copy), UseStateResult2_2 (copy), Frame (copy), UseRefResult3 (copy)
		if not IsPlayStatusMatch then return end
		local AdvanceResult = MarqueeTextMotionModule.advance({
			finished = false,
			offset = UseBindingResult:getValue(),
			loopsCompleted = UseRefResult1.current
		}, TravelDistanceResult, DEFAULTSPEED, p1, DEFAULTMAXLOOPS)
		UseRefResult1.current = AdvanceResult.loopsCompleted
		
		if not AdvanceResult.finished then
			UseBindingResult2(AdvanceResult.offset)
			local CurrentFunction: (any) -> () = UseRefResult3.current
			
			if CurrentFunction ~= nil then
				CurrentFunction(AdvanceResult.offset)
			end
		elseif UseRefResult2.current then return end
		UseRefResult2.current = true
		UseBindingResult2(0)
		UseStateResult2_2(true)
		
		if Frame.onFinished then
			Frame.onFinished()
			
			return
		end
	end, {
		IsPlayStatusMatch, TravelDistanceResult, DEFAULTSPEED, DEFAULTMAXLOOPS,
		Frame.onFinished, UseBindingResult, UseRefResult3
	})
	ReactModule.useEffect(function()
		-- upvalues: IsPlayStatusMatch (copy), Heartbeat (copy), UseResult (copy)
		if IsPlayStatusMatch then
			local Connection = Heartbeat:Connect(UseResult)
			
			return function()
				-- upvalues: Connection (copy)
				Connection:Disconnect()
			end
		else
			return function() end
		end
	end, { IsPlayStatusMatch, Heartbeat, UseResult })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult2 (copy), UseRefResult3 (copy), UseBindingResult (copy)
		return function()
			-- upvalues: UseRefResult2 (upval), UseRefResult3 (upval), UseBindingResult (upval)
			if UseRefResult2.current then return end
			local CurrentFunction: (any) -> () = UseRefResult3.current
			
			if CurrentFunction ~= nil then
				CurrentFunction(UseBindingResult:getValue())
			end
		end
	end, { UseBindingResult, UseRefResult3 })
	local IsDirectionMatch = Direction == Enum.TextDirection.RightToLeft
	local MapResult = UseBindingResult:map(function(p1): UDim2
		-- upvalues: OverflowsResult1_1 (copy), MarqueeTextMotionModule (upval), Direction (copy), IsDirectionMatch (copy)
		if OverflowsResult1_1 then
			local SignedOffsetResult = MarqueeTextMotionModule.signedOffset(p1, Direction)
			
			return if IsDirectionMatch then UDim2.new(1, SignedOffsetResult, 0, 0) else UDim2.fromOffset(SignedOffsetResult, 0)
		else
			return UDim2.fromOffset(0, 0)
		end
	end)
	
	return ReactModule.createElement(View, {
		tag = "size-full-0 auto-y clip",
		LayoutOrder = Frame.LayoutOrder,
		onAbsoluteSizeChanged = function(Frame)
			-- upvalues: UseStateResult2_1 (copy)
			UseStateResult2_1(Frame.AbsoluteSize.X)
		end
	}, {
		Measure = ReactModule.createElement(Text, {
			TextTransparency = 1,
			tag = "size-0 auto-x",
			Text = Frame.text,
			fontStyle = UseMemoResult,
			TextTruncate = Enum.TextTruncate.None,
			onAbsoluteSizeChanged = function(Frame)
				-- upvalues: UseStateResult2 (copy)
				UseStateResult2(Frame.AbsoluteSize.X)
			end
		}),
		Content = if OverflowsResult1_1 then ReactModule.createElement(View, {
			tag = "auto-y no-clip",
			Size = UDim2.fromOffset(TravelDistanceResult + UseStateResult, 0),
			AnchorPoint = if IsDirectionMatch then Vector2.new(1, 0) else Vector2.new(0, 0),
			Position = MapResult
		}, {
			Leading = renderCopy(Frame.text, UseMemoResult, if IsDirectionMatch then TravelDistanceResult else 0, UseStateResult),
			Trailing = renderCopy(Frame.text, UseMemoResult, if IsDirectionMatch then 0 else TravelDistanceResult, UseStateResult)
		}) else ReactModule.createElement(Text, {
			testId = "marquee-text",
			Text = Frame.text,
			fontStyle = UseMemoResult,
			TextTruncate = if OverflowsResult3 then Enum.TextTruncate.AtEnd else Enum.TextTruncate.None,
			tag = {
				["size-full-0 auto-y text-align-x-center text-truncate-end content-default"] = OverflowsResult3,
				["size-full-0 auto-y text-align-x-center content-default"] = not OverflowsResult3
			}
		})
	})
end