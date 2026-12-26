-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local FFlagMomentsCommentRowRedesignModule = require(Moments.Flags.FFlagMomentsCommentRowRedesign)
local GetColorStyleWithTransparencyModule = require(Moments.Utils.getColorStyleWithTransparency)
local ControlState = FoundationModule.Enums.ControlState
local UseTokensFunction = FoundationModule.Hooks.useTokens
local Data = { duration = 0.08, easingStyle = Enum.EasingStyle.Quad }
local Data1 = { duration = 0.15, easingStyle = Enum.EasingStyle.Quad }

local function isFadingState(Current): boolean --[[ Line: 32 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: ControlState (copy)
	return Current == ControlState.Hover or Current == ControlState.Pressed
end

return function(p1, Current)
	-- upvalues: UseTokensFunction (copy), ReactOtterModule (copy), ReactModule (copy), ControlState (copy), Data (copy), Data1 (copy), FFlagMomentsCommentRowRedesignModule (copy), GetColorStyleWithTransparencyModule (copy), isFadingState (copy)
	local UseTokensResult = UseTokensFunction()
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(0)
	local UseRefResult = ReactModule.useRef(ControlState.Default)
	local UseRefResult1 = ReactModule.useRef(Current)
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseRefResult1 (copy), Current (copy), UseRefResult (copy), ControlState (upval), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), isFadingState (upval)
		UseRefResult1.current = Current
		local Current1: boolean = Current
		
		if Current1 then
			local Current2 = UseRefResult.current
			Current1 = isFadingState(Current2)
		end
		UseAnimatedBindingResult2((ReactOtterModule.instant(if Current1 then 1 else 0)))
	end, { p1, Current })
	local Default = if FFlagMomentsCommentRowRedesignModule then UseTokensResult.Color.Content.Default else UseTokensResult.Color.Content.Emphasis
	
	return {
		onStateChanged = ReactModule.useCallback(function(Current)
			-- upvalues: UseRefResult (copy), UseRefResult1 (copy), ControlState (upval), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), Data (upval), Data1 (upval), isFadingState (upval)
			UseRefResult.current = Current
			
			if UseRefResult1.current then
				local IsFadingState: boolean = isFadingState(Current)
				UseAnimatedBindingResult2(ReactOtterModule.ease(if IsFadingState then 1 else 0, if IsFadingState then Data else Data1))
			end
		end, { UseAnimatedBindingResult2 }),
		textStyle = ReactModule.useMemo(function()
			-- upvalues: UseAnimatedBindingResult (copy), GetColorStyleWithTransparencyModule (upval), Default (copy)
			return UseAnimatedBindingResult:map(function(Scale: number)
				-- upvalues: GetColorStyleWithTransparencyModule (upval), Default (upval)
				return GetColorStyleWithTransparencyModule(Default, Scale * 0.4)
			end)
		end, { UseAnimatedBindingResult, Default })
	}
end