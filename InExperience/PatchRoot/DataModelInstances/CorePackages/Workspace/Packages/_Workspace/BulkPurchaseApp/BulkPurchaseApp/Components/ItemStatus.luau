-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local ReactModule = require(Parent.React)
local UseDesignTokensFunction = require(Parent.Style).useDesignTokens
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local StyledTextLabel = require(Parent.UIBlox).App.Text.StyledTextLabel
local ItemStatusToItemStatusKeyModule = require(BulkPurchaseApp.Enums.ItemStatusToItemStatusKey)
local ItemStatusKeyToLocalizationKeyModule = require(BulkPurchaseApp.Enums.ItemStatusKeyToLocalizationKey)

local function mapTokens(p1)
	return {
		successColor = p1.Color.System.Success,
		failureColor = p1.Color.System.Alert,
		fontStyle = p1.Typography.BodySmall
	}
end

return function(p1)
	-- upvalues: UseDesignTokensFunction (copy), mapTokens (copy), UseLocalizationFunction (copy), ItemStatusKeyToLocalizationKeyModule (copy), ItemStatusToItemStatusKeyModule (copy), ReactModule (copy), StyledTextLabel (copy)
	local UseDesignTokensResult = UseDesignTokensFunction(mapTokens)
	local UseLocalizationResult = UseLocalizationFunction(ItemStatusKeyToLocalizationKeyModule)
	
	return ReactModule.createElement(StyledTextLabel, {
		textWrapped = true,
		fontStyle = UseDesignTokensResult.fontStyle,
		colorStyle = if p1.status == Enum.MarketplaceItemPurchaseStatus.Success then UseDesignTokensResult.successColor else UseDesignTokensResult.failureColor,
		text = UseLocalizationResult[ItemStatusToItemStatusKeyModule[p1.status]],
		size = UDim2.fromScale(1, 1),
		textXAlignment = Enum.TextXAlignment.Right,
		textYAlignment = Enum.TextYAlignment.Top,
		lineHeight = UseDesignTokensResult.fontStyle.LineHeight
	})
end