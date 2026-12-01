local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local _Color3 = Color3.new(1, 1, 1)

local function deduplicateColors(SkinColors)
	local List = {}
	local t = {}
	
	for _, skinColor in SkinColors do
		local Text = tostring(skinColor)
		
		if not t[Text] then
			table.insert(List, skinColor)
			t[Text] = true
		end
	end
	return List
end

local function generateColorSequence(UseMemoResult): ColorSequence
	local CountUseMemoResult = #UseMemoResult
	local v1 = 1 / (CountUseMemoResult - 1 + 1.6)
	local ColorSequenceKeypoints = {}
	
	for i, value in UseMemoResult do
		table.insert(ColorSequenceKeypoints, ColorSequenceKeypoint.new(if i == 1 then 0 elseif i == CountUseMemoResult then 1 else (i - 1 + 0.8) * v1, value))
	end
	return ColorSequence.new(ColorSequenceKeypoints)
end

return function(p1)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), deduplicateColors (copy), generateColorSequence (copy), FoundationModule (copy), _Color3 (copy)
	local UseTokensResult = UseTokensFunction()
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: deduplicateColors (upval), p1 (copy)
		return (deduplicateColors(p1.skinColors))
	end, { p1.skinColors })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseMemoResult (copy), generateColorSequence (upval)
		return if #UseMemoResult > 1 then generateColorSequence(UseMemoResult) else nil
	end, { UseMemoResult })
	
	return if #UseMemoResult == 0 then nil else ReactModule.createElement(FoundationModule.View, {
		tag = "position-center-center anchor-center-center radius-circle",
		Size = UDim2.fromScale(0.4, 0.4),
		backgroundStyle = {
			Transparency = 0,
			Color3 = if UseMemoResult1 then _Color3 else UseMemoResult[1]
		},
		stroke = {
			Thickness = 2,
			Color = UseTokensResult.Color.System.Contrast.Color3
		}
	}, {
		Gradient = if UseMemoResult1 then ReactModule.createElement("UIGradient", { Rotation = 45, Color = UseMemoResult1 }) else nil
	})
end