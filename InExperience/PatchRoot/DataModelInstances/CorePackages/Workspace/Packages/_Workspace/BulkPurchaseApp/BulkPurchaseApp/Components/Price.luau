-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local LocalizationService = game:GetService("LocalizationService")
local Parent = script:FindFirstAncestor("BulkPurchaseApp").Parent
local ReactModule = require(Parent.React)
local NumberLocalization = require(Parent.Localization).NumberLocalization
local FoundationModule = require(Parent.Foundation)
local View = FoundationModule.View
local Text = FoundationModule.Text
local GetIconRichTextFunction = FoundationModule.Utility.getIconRichText
local IconName = FoundationModule.Enums.IconName

return function(Frame: Frame)
	-- upvalues: NumberLocalization (copy), LocalizationService (copy), GetIconRichTextFunction (copy), IconName (copy), ReactModule (copy), Text (copy), View (copy)
	local LocalizeResult = NumberLocalization.localize(Frame.amount, LocalizationService.RobloxLocaleId)
	local Element = ReactModule.createElement(Text, {
		RichText = true,
		tag = "auto-xy text-align-x-right",
		Text = `{GetIconRichTextFunction(IconName.Robux)} {LocalizeResult}`,
		fontStyle = Frame.fontStyle,
		textStyle = Frame.textStyle
	})
	
	if Frame.strikethrough then
		return ReactModule.createElement(View, { tag = "auto-xy", LayoutOrder = Frame.LayoutOrder }, {
			Content = Element,
			Strikethrough = ReactModule.createElement(View, {
				tag = "position-center-center anchor-center-center size-full-50",
				backgroundStyle = Frame.textStyle
			})
		})
	else
		return ReactModule.createElement(View, { tag = "auto-xy", LayoutOrder = Frame.LayoutOrder }, { Content = Element })
	end
end