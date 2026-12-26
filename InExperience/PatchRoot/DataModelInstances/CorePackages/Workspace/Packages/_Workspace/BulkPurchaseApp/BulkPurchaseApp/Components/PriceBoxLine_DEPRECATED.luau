-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local ReactModule = require(Parent.React)
local UseDesignTokensFunction = require(Parent.Style).useDesignTokens
local StyledTextLabel = require(Parent.UIBlox).App.Text.StyledTextLabel
local LineItemLayoutModule = require(script.Parent.LineItemLayout)
local PriceDeprecatedModule = require(script.Parent.Price_DEPRECATED)
local PriceBoxLineVariantEnumModule = require(BulkPurchaseApp.Enums.PriceBoxLineVariantEnum)

return function(Frame)
	-- upvalues: UseDesignTokensFunction (copy), PriceBoxLineVariantEnumModule (copy), ReactModule (copy), LineItemLayoutModule (copy), StyledTextLabel (copy), PriceDeprecatedModule (copy)
	local UseDesignTokensResult = UseDesignTokensFunction()
	local Data = if Frame.variant == PriceBoxLineVariantEnumModule.Danger then {
		LineHeight = UseDesignTokensResult.Typography.BodyLarge.LineHeight,
		Font = UseDesignTokensResult.Typography.TitleLarge.Font,
		FontSize = UseDesignTokensResult.Typography.BodyLarge.FontSize,
		LetterSpacing = UseDesignTokensResult.Typography.BodyLarge.LetterSpacing
	} else UseDesignTokensResult.Typography.BodyLarge
	local Emphasis = if Frame.variant == PriceBoxLineVariantEnumModule.Highlight then UseDesignTokensResult.Color.Content.Emphasis elseif Frame.variant == PriceBoxLineVariantEnumModule.Danger then UseDesignTokensResult.Color.System.Alert else UseDesignTokensResult.Color.Content.Default
	
	return ReactModule.createElement(LineItemLayoutModule, {
		LayoutOrder = Frame.LayoutOrder,
		startSlot = ReactModule.createElement(StyledTextLabel, {
			fontStyle = Data,
			colorStyle = Emphasis,
			text = Frame.text
		}),
		endSlot = ReactModule.createElement(PriceDeprecatedModule, {
			colorStyle = Emphasis,
			fontStyle = Data,
			amount = Frame.amount
		})
	})
end