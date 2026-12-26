-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local AvatarExperienceUIKit = script:FindFirstAncestor("AvatarExperienceUIKit")
local Parent = AvatarExperienceUIKit.Parent
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local FoundationModule = require(Parent.Foundation)
local MakeOtterSpringValueModule = require(AvatarExperienceUIKit.Utils.makeOtterSpringValue)
local View = FoundationModule.View
local Config = { dampingRatio = 1, frequency = 3.5 }

local function toFullWidthSize(YOffset): UDim2
	return UDim2.new(1, 0, 0, YOffset)
end

return function(Frame)
	-- upvalues: ReactOtterModule (copy), ReactModule (copy), MakeOtterSpringValueModule (copy), Config (copy), toFullWidthSize (copy), View (copy)
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(Frame.height)
	local UseRefResult = ReactModule.useRef(Frame.isExpanded)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), Frame (copy), UseAnimatedBindingResult2 (copy), MakeOtterSpringValueModule (upval), Config (upval), ReactOtterModule (upval)
		if UseRefResult.current == Frame.isExpanded then
			UseAnimatedBindingResult2((ReactOtterModule.instant(Frame.height)))
		else
			UseRefResult.current = Frame.isExpanded
			UseAnimatedBindingResult2(MakeOtterSpringValueModule(Frame.height, Config))
		end
	end, { Frame.height, Frame.isExpanded })
	
	return ReactModule.createElement(View, {
		tag = "clip",
		Size = ReactModule.useMemo(function()
			-- upvalues: UseAnimatedBindingResult (copy), toFullWidthSize (upval)
			return UseAnimatedBindingResult:map(toFullWidthSize)
		end, { UseAnimatedBindingResult }),
		LayoutOrder = Frame.LayoutOrder,
		testId = Frame.testId
	}, Frame.children)
end