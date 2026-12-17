local Parent = script:FindFirstAncestor("BuildExperience").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local View = FoundationModule.View
local UseTokensFunction = FoundationModule.Hooks.useTokens
local Vectors = {
	{ x = 0.12, y = 0.3 },
	{ x = 0.31, y = 0.7 },
	{ x = 0.5, y = 0.25 },
	{ x = 0.68, y = 0.65 },
	{ x = 0.86, y = 0.35 }
}
local Vectors1 = {
	{ x = 4, y = -6, size = 3 },
	{ x = 9, y = 5, size = 2 },
	{ x = 14, y = -2, size = 2 }
}

local function _(Value: number): number
	return (math.clamp(Value, 0, 1))
end

return function(Frame)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), Vectors (copy), View (copy), Vectors1 (copy)
	local UseTokensResult = UseTokensFunction()
	local TestId = Frame.testId or "build-promo-bonus-usage-bar"
	local ClampedValue = math.clamp(Frame.pctUsed / 100, 0, 1)
	local Yellow = UseTokensResult.Color.Extended.Yellow
	local UseMemoResult = ReactModule.useMemo(function(): ColorSequence
		-- upvalues: Yellow (copy)
		return ColorSequence.new({
			ColorSequenceKeypoint.new(0, Yellow.Yellow_500.Color3),
			ColorSequenceKeypoint.new(0.15, Yellow.Yellow_300.Color3),
			ColorSequenceKeypoint.new(0.3, Yellow.Yellow_400.Color3),
			ColorSequenceKeypoint.new(0.45, Yellow.Yellow_200.Color3),
			ColorSequenceKeypoint.new(0.6, Yellow.Yellow_500.Color3),
			ColorSequenceKeypoint.new(0.75, Yellow.Yellow_300.Color3),
			ColorSequenceKeypoint.new(0.9, Yellow.Yellow_400.Color3),
			ColorSequenceKeypoint.new(1, Yellow.Yellow_300.Color3)
		})
	end, { Yellow })
	local _UDim = UDim.new(0, UseTokensResult.Radius.Circle)
	local Size100: number = UseTokensResult.Size.Size_100
	local SizeRatio = Size100 / 4
	local Largest = math.max(1, (math.round(2 * SizeRatio)))
	local Elements = {}
	
	if ClampedValue >= 0.05 then
		for i, _vector in Vectors do
			Elements[`Glint{i}`] = ReactModule.createElement(View, {
				tag = "anchor-center-center",
				Position = UDim2.fromScale(_vector.x, _vector.y),
				Size = UDim2.fromOffset(Largest, Largest),
				backgroundStyle = Yellow.Yellow_100,
				cornerRadius = _UDim
			})
		end
	end
	local Elements1 = {}
	
	if ClampedValue > 0 and ClampedValue < 0.95 then
		for i1, value in Vectors1 do
			local Largest1 = math.max(1, (math.round(value.size * SizeRatio)))
			Elements1[`Sparkle{i1}`] = ReactModule.createElement(View, {
				tag = "anchor-center-center",
				Position = UDim2.new(ClampedValue, math.round(value.x * SizeRatio), 0.5, (math.round(value.y * SizeRatio))),
				Size = UDim2.fromOffset(Largest1, Largest1),
				backgroundStyle = Yellow.Yellow_200,
				cornerRadius = _UDim,
				testId = `{TestId}--sparkle`
			})
		end
	end
	return ReactModule.createElement(View, {
		LayoutOrder = Frame.LayoutOrder,
		Size = UDim2.new(1, 0, 0, Size100),
		testId = TestId
	}, {
		Track = ReactModule.createElement(View, {
			tag = "size-full clip bg-shift-400",
			cornerRadius = _UDim,
			testId = `{TestId}--track`
		}, {
			Fill = if ClampedValue > 0 then ReactModule.createElement(View, {
				tag = "clip",
				Size = UDim2.fromScale(ClampedValue, 1),
				backgroundStyle = { Transparency = 0, Color3 = Color3.new(1, 1, 1) },
				cornerRadius = _UDim,
				testId = `{TestId}--fill`
			}, {
				Glitter = ReactModule.createElement("UIGradient", { Rotation = 30, Color = UseMemoResult }),
				Glints = ReactModule.createElement(ReactModule.Fragment, nil, Elements)
			}) else nil
		}),
		Sparkles = ReactModule.createElement(ReactModule.Fragment, nil, Elements1)
	})
end