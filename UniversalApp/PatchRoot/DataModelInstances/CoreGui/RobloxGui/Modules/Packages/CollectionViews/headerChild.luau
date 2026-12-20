local Parent = script:FindFirstAncestor("CollectionViews").Parent
local GetStoreModule = require(Parent.DesignTokens.getStore)
local CheckAndFormatPossibleLinkModule = require(Parent.Localization.checkAndFormatPossibleLink)
local IconsActionsCycleRight = require(Parent.FoundationImages).Images["icons/actions/cycleRight"]
local config = {
	Image = IconsActionsCycleRight.Image,
	imageRect = {
		offset = IconsActionsCycleRight.ImageRectOffset,
		size = IconsActionsCycleRight.ImageRectSize
	}
}

return function(p1, p2)
	-- upvalues: Parent (copy), GetStoreModule (copy), CheckAndFormatPossibleLinkModule (copy), config (copy)
	local SectionHeaderModule = require(Parent.SectionHeader.Components.SectionHeader)
	local StoreModule = GetStoreModule()
	
	return p1.createOptionalChild(SectionHeaderModule.definition, function(p3)
		-- upvalues: p2 (copy), CheckAndFormatPossibleLinkModule (upval), StoreModule (copy), config (upval)
		local SubtitleResult = p2.subtitle(p3)
		local InfoTextResult = p2.infoText(p3)
		local TitleResult = if p2.title then p2.title(p3) else nil
		local TitleResult1 = if TitleResult == "" then nil else TitleResult
		
		if SubtitleResult == nil and InfoTextResult == nil and TitleResult1 == nil then
			return nil
		else
			local CheckAndFormatPossibleLinkModuleResult, CheckAndFormatPossibleLinkModuleResult2 = CheckAndFormatPossibleLinkModule(SubtitleResult)
			local OnActivateSubtitleResult = p2.onActivateSubtitle(p3)
			local OnActivateHeaderResult = if p2.onActivateHeader then p2.onActivateHeader(p3) else nil
			local Inverted: boolean = TitleResult1 ~= nil and (OnActivateHeaderResult ~= nil and not p2.hideHeaderButton(p3))
			local OnActivateSubtitleResult1 = OnActivateSubtitleResult or OnActivateHeaderResult
			local CheckAndFormatPossibleLinkModuleResult1 = CheckAndFormatPossibleLinkModuleResult or OnActivateSubtitleResult ~= nil
			local Inverted1: boolean = Inverted or p2.hideSubtitleChevron ~= nil and p2.hideSubtitleChevron(p3) == true
			local Tokens = StoreModule.getTokens(p3)
			local BodySmall = Tokens.Typography.BodySmall
			
			return {
				layoutOrder = 1,
				allowInteractionForDirectionalInput = true,
				tag = if p2.tag then p2.tag(p3) else nil,
				titleText = TitleResult1,
				titleIcon = if Inverted then config else nil,
				titleIconWidth = if Inverted then Tokens.Size.Size_500 else nil,
				sideGap = Tokens.Size.Size_300,
				titleGap = Tokens.Size.Size_100,
				onTitleActivated = if Inverted then OnActivateHeaderResult else nil,
				subtitleText = CheckAndFormatPossibleLinkModuleResult2,
				isSubtitleRichText = CheckAndFormatPossibleLinkModuleResult1,
				subtitleFontStyle = {
					Font = BodySmall.Font,
					FontSize = 17.64 * Tokens.Stroke.Standard,
					LineHeight = BodySmall.LineHeight
				},
				subtitleIcon = if CheckAndFormatPossibleLinkModuleResult1 and not Inverted1 then config else nil,
				subtitleIconWidth = Tokens.Size.Size_250,
				subtitleGap = Tokens.Size.Size_50,
				onSubtitleActivated = if CheckAndFormatPossibleLinkModuleResult1 then OnActivateSubtitleResult1 else nil,
				subtitleColor = {
					Color3 = Tokens.Color.Content.Default.Color3,
					Transparency = Tokens.Color.Content.Emphasis.Transparency
				},
				infoText = InfoTextResult,
				onInfoIconActivated = p2.onActivateInfoIcon(p3),
				iconAlign = if CheckAndFormatPossibleLinkModuleResult2 == nil or CheckAndFormatPossibleLinkModuleResult2 == "" then "Center" else "Top"
			}
		end
	end)
end