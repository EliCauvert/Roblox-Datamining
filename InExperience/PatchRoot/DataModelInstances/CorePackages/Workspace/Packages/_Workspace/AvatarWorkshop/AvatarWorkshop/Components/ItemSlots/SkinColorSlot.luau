-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local _Color3 = Color3.new(1, 1, 1)

local function deduplicateColors(SkinColors)
	local List = {}
	local T = {}
	
	for _, SkinColor in SkinColors do
		local Text = tostring(SkinColor)
		
		if not T[Text] then
			table.insert(List, SkinColor)
			T[Text] = true
		end
	end
	return List
end

local function generateColorSequence(UseMemoResult): ColorSequence
	local CountUseMemoResult = #UseMemoResult
	local A = 1 / (CountUseMemoResult - 1 + 1.6)
	local Keypoints = {}
	
	for i, Value in UseMemoResult do
		table.insert(Keypoints, ColorSequenceKeypoint.new(if i == 1 then 0 elseif i == CountUseMemoResult then 1 else (i - 1 + 0.8) * A, Value))
	end
	return ColorSequence.new(Keypoints)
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
	
	if #UseMemoResult == 0 then
		return nil
	else
		return ReactModule.createElement(FoundationModule.View, {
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
end