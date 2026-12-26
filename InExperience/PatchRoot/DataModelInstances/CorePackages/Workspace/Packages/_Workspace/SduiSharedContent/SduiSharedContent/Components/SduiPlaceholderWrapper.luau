-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local Sine = Enum.EasingStyle.Sine
local Set = {
	isPlaceholder = true,
	real = true,
	placeholder = true,
	transitionDurationSeconds = true,
	mountRealDuringPlaceholder = true,
	layoutOrder = true,
	zIndex = true,
	componentConfig = true,
	sduiContext = true,
	debugName = true,
	analyticsContext = true
}

local function PlaceholderHost(p1)
	-- upvalues: ReactModule (copy), ReactOtterModule (copy), Sine (copy)
	local FadeOut = p1.fadeOut
	local DurationSeconds = p1.durationSeconds
	local OnFadeCompleteFunction = p1.onFadeComplete
	local UseResult = ReactModule.useCallback(function(A: number)
		-- upvalues: OnFadeCompleteFunction (copy)
		if A >= 1 then
			OnFadeCompleteFunction()
		end
	end, { OnFadeCompleteFunction })
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(if FadeOut then 1 else 0, UseResult)
	local UseRefResult = ReactModule.useRef(FadeOut)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), FadeOut (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), DurationSeconds (copy), Sine (upval)
		local Current = UseRefResult.current
		UseRefResult.current = FadeOut
		
		if Current ~= FadeOut then
			UseAnimatedBindingResult2((ReactOtterModule.ease(if FadeOut then 1 else 0, { duration = DurationSeconds, easingStyle = Sine })))
		end
	end, { FadeOut, DurationSeconds, UseAnimatedBindingResult2 })
	
	return ReactModule.cloneElement(p1.placeholder, {
		transparencyBinding = UseAnimatedBindingResult,
		zIndex = p1.zIndex
	})
end

return ReactModule.memo(function(List)
	-- upvalues: ReactModule (copy), Set (copy), PlaceholderHost (copy)
	local IsIsPlaceholder = List.isPlaceholder == true
	local TransitionDurationSeconds = List.transitionDurationSeconds or 0.15
	local UseStateResult, UseStateResult2 = ReactModule.useState(IsIsPlaceholder)
	ReactModule.useEffect(function()
		-- upvalues: IsIsPlaceholder (copy), UseStateResult (copy), UseStateResult2 (copy)
		if IsIsPlaceholder and not UseStateResult then
			UseStateResult2(true)
		end
	end, { IsIsPlaceholder, UseStateResult })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(false)
	end, {})
	local IsMountRealDuringPlaceholder = List.mountRealDuringPlaceholder == true
	local NoUseStateResult: boolean = not UseStateResult or (not IsIsPlaceholder or IsMountRealDuringPlaceholder)
	local CloneElementResult = nil
	
	if NoUseStateResult and List.real then
		local v1 = nil
		
		for i, Value in List do
			if not Set[i] then
				if v1 == nil then
					v1 = {}
				end
				v1[i] = Value
			end
		end
		CloneElementResult = if v1 then ReactModule.cloneElement(List.real, v1) else List.real
	end
	local Element = if UseStateResult and List.placeholder then ReactModule.createElement(PlaceholderHost, {
		zIndex = math.huge,
		placeholder = List.placeholder,
		fadeOut = not IsIsPlaceholder,
		durationSeconds = TransitionDurationSeconds,
		onFadeComplete = UseResult
	}) else nil
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = List.layoutOrder,
		Size = UDim2.fromScale(1, 0),
		ZIndex = List.zIndex
	}, { Real = CloneElementResult, Placeholder = Element })
end)