local Parent = script:FindFirstAncestor("Components").Parent.Parent
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local CheckAndFormatPossibleLinkModule = require(Parent.Localization.checkAndFormatPossibleLink)
local SduiTextModule = require(Parent.SduiFoundation.Generated.View.React.Components.SduiText)

local function _(p1): string
	return string.format("rgb(%d, %d, %d)", math.round(p1.R * 255), math.round(p1.G * 255), (math.round(p1.B * 255)))
end

return function(Tbl)
	-- upvalues: TypedFoundationHooksReactModule (copy), CheckAndFormatPossibleLinkModule (copy), TypedReactModule (copy), SduiTextModule (copy)
	local UseTokensResult = TypedFoundationHooksReactModule.useTokens()
	local LinkStyle = Tbl.linkStyle
	local LinkStyleColor3 = if LinkStyle and LinkStyle.Color3 then LinkStyle.Color3 else UseTokensResult.Color.Content.Link.Color3
	local Text = Tbl.text
	local RichText = Tbl.richText
	
	if Text then
		local ColorName: string = `<font color="{string.format("rgb(%d, %d, %d)", math.round(LinkStyleColor3.R * 255), math.round(LinkStyleColor3.G * 255), (math.round(LinkStyleColor3.B * 255)))}">`
		local Text1 = "</font>"
		
		if Tbl.isLinkUnderlined == true then
			ColorName ..= "<u>"
			Text1 = "</u>" .. Text1
		end
		if Tbl.isLinkBold ~= false then
			ColorName ..= "<b>"
			Text1 = "</b>" .. Text1
		end
		local CheckAndFormatPossibleLinkModuleResult, CheckAndFormatPossibleLinkModuleResult2 = CheckAndFormatPossibleLinkModule(Text, ColorName, Text1)
		
		if CheckAndFormatPossibleLinkModuleResult then
			Text = CheckAndFormatPossibleLinkModuleResult2
			RichText = true
		end
	end
	local Copy = table.clone(Tbl)
	Copy.text = Text
	Copy.richText = RichText
	Copy.linkStyle = nil
	Copy.isLinkBold = nil
	Copy.isLinkUnderlined = nil
	
	return TypedReactModule.createElement(SduiTextModule, Copy)
end