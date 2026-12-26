-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local _ = require(Foundation.Enums.ColorMode)
local _ = require(Foundation.Enums.Device)
local FlagsModule = require(Foundation.Utility.Flags)
local _ = require(Foundation.Enums.ThemeName)
local _ = require(Foundation.Providers.Style.Tokens)
local _ = require(script.Parent.createStyleSheetRules)
local GetOverrideAttributesModule = require(script.Parent.getOverrideAttributes)
local ScaleValueModule = require(Foundation.Utility.scaleValue)

return function(Object, p1, p2, p3, p4, p5, p6)
	-- upvalues: GetOverrideAttributesModule (copy), FlagsModule (copy), ScaleValueModule (copy)
	for AttributeName, Value in GetOverrideAttributesModule(p1, p2, p3, p5) do
		local ScaleValueModuleResult = if FlagsModule.FoundationDisableTokenScaling then Value else ScaleValueModule(Value, p4)
		Object:SetAttribute(AttributeName, ScaleValueModuleResult)
		
		if p6 then
			p6[AttributeName] = ScaleValueModuleResult
		end
	end
end