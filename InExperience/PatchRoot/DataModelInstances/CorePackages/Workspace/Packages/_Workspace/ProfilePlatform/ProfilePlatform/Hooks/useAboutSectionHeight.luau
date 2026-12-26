-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local GetTextSizeFunction = require(Parent.Style).GetTextSize
local ResponsiveModule = require(Parent.Responsive)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseIsSpatialFunction = ResponsiveModule.useIsSpatial
local UsePreferredInputFunction = ResponsiveModule.usePreferredInput

return function(p1, X, p2)
	-- upvalues: UseTokensFunction (copy), UseIsSpatialFunction (copy), UsePreferredInputFunction (copy), ResponsiveModule (copy), ReactModule (copy), GetTextSizeFunction (copy)
	local UseTokensResult = UseTokensFunction()
	local BodyMedium = UseTokensResult.Typography.BodyMedium
	local UseIsSpatialResult = UseIsSpatialFunction()
	local IsUsePreferredInputResultMatch = UsePreferredInputFunction() == ResponsiveModule.Input.Directional
	local UseIsSpatialResult1 = UseIsSpatialResult or IsUsePreferredInputResultMatch
	local UseMemoResult, UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), GetTextSizeFunction (upval), BodyMedium (copy), UseIsSpatialResult1 (copy), X (copy), UseTokensResult (copy)
		local Y = GetTextSizeFunction(string.gsub(p1 or "", "[\r\n]+", " "), BodyMedium.FontSize, BodyMedium.Font, Vector2.new(math.huge, math.huge), { addTemporaryPadding = false }).Y
		local ScaledFontSize = BodyMedium.FontSize * ((if UseIsSpatialResult1 then 1.3 else 1) * BodyMedium.LineHeight) * 2
		
		if p1 and p1 ~= "" then
			local TextSize = GetTextSizeFunction(p1, BodyMedium.FontSize, BodyMedium.Font, Vector2.new(X, math.huge), { addTemporaryPadding = false })
			local IsScaledFontSizeBelow = ScaledFontSize < TextSize.Y
			
			return if IsScaledFontSizeBelow then ScaledFontSize + Y + UseTokensResult.Gap.XSmall else TextSize.Y, ScaledFontSize
		else
			return 0, ScaledFontSize
		end
	end, {
		p1, BodyMedium.FontSize, BodyMedium.Font, BodyMedium.LineHeight, X, p2,
		UseIsSpatialResult1, UseTokensResult.Gap.XSmall
	})
	
	return UseMemoResult, UseMemoResult2
end