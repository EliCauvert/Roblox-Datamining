-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local Parent = script.Parent.Parent.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local StyleModule = require(Parent.Style)
local SharedFlagsModule = require(Parent.SharedFlags)
local SocialCommonModule = require(Parent.SocialCommon)
local UIBloxModule = require(Parent.UIBlox)
local FFlagSocialPlayIarcRatingLogo = SharedFlagsModule.FFlagSocialPlayIarcRatingLogo
local UseDesignTokensFunction = StyleModule.useDesignTokens
local PlayerName = UIBloxModule.App.Indicator.PlayerName
local PlayerContext = UIBloxModule.App.Indicator.PlayerContext
local Button = UIBloxModule.App.Button.Button
local ButtonType = UIBloxModule.App.Button.Enum.ButtonType
local View = FoundationModule.View
local AppendIarcRatingIconFunction = SocialCommonModule.Components.appendIarcRatingIcon

return function(p1)
	-- upvalues: UseDesignTokensFunction (copy), FFlagSocialPlayIarcRatingLogo (copy), ReactModule (copy), Button (copy), ButtonType (copy), PlayerName (copy), PlayerContext (copy), View (copy), AppendIarcRatingIconFunction (copy)
	local UseDesignTokensResult = UseDesignTokensFunction(function(p2)
		-- upvalues: FFlagSocialPlayIarcRatingLogo (upval)
		return {
			contextTextSpacing = p2.Size.Size_150,
			joinEventSpacing = p2.Size.Size_300,
			padding = p2.Size.Size_400,
			joinEventButtonHeight = p2.Size.Size_1200,
			iarcRatingIconHeight = if FFlagSocialPlayIarcRatingLogo then p2.Size.Size_1300 else nil
		}
	end)
	local HasIarcRatingIconAspectRatio: boolean = FFlagSocialPlayIarcRatingLogo and (p1.iarcRatingIcon ~= nil and p1.iarcRatingIconAspectRatio ~= nil)
	local Element = ReactModule.createElement(PlayerName, {
		layoutOrder = 1,
		automaticSize = Enum.AutomaticSize.XY,
		displayNameItem = p1.displayNameItem,
		userNameItem = p1.userNameItem,
		vendorNameItem = p1.vendorNameItem
	})
	local Frame = if p1.contextText then ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		LayoutOrder = 2,
		Size = UDim2.new(1, 0, 0, UseDesignTokensResult.contextTextSpacing)
	}) else nil
	local Element1 = if p1.contextText then ReactModule.createElement(PlayerContext, {
		layoutOrder = 3,
		Selectable = false,
		icon = p1.contextIcon,
		iconColor = p1.contextIconColor,
		iconTransparency = p1.contextIconTransparency,
		text = p1.contextText
	}) else nil
	
	return ReactModule.createElement("Frame", {
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.new(1, 0, 0, 0),
		BackgroundTransparency = 1,
		[ReactModule.Change.AbsoluteSize] = function(Frame)
			-- upvalues: p1 (copy)
			p1.onHeaderHeightChanged(Frame.AbsoluteSize.Y)
		end
	}, {
		UIListLayout = ReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder,
			HorizontalAlignment = Enum.HorizontalAlignment.Left
		}),
		UIPadding = ReactModule.createElement("UIPadding", {
			PaddingTop = UDim.new(0, UseDesignTokensResult.padding),
			PaddingBottom = UDim.new(0, UseDesignTokensResult.padding),
			PaddingLeft = UDim.new(0, UseDesignTokensResult.padding),
			PaddingRight = UDim.new(0, UseDesignTokensResult.padding)
		}),
		HeaderInfoRow = if FFlagSocialPlayIarcRatingLogo and p1.contextText and HasIarcRatingIconAspectRatio then ReactModule.createElement(View, {
			tag = "row align-y-center gap-small size-full-0 auto-y",
			LayoutOrder = 1
		}, AppendIarcRatingIconFunction({
			HeaderInfoColumn = ReactModule.createElement(View, { tag = "col fill auto-y", LayoutOrder = 1 }, {
				PlayerName = Element,
				ContextTextSpacing = Frame,
				PlayerContext = Element1
			})
		}, p1.iarcRatingIcon, p1.iarcRatingIconAspectRatio, UseDesignTokensResult.iarcRatingIconHeight)) else nil,
		PlayerName = if FFlagSocialPlayIarcRatingLogo and p1.contextText and HasIarcRatingIconAspectRatio then nil else Element,
		ContextTextSpacing = if FFlagSocialPlayIarcRatingLogo and p1.contextText and HasIarcRatingIconAspectRatio then nil else Frame,
		PlayerContext = if FFlagSocialPlayIarcRatingLogo and (p1.contextText and HasIarcRatingIconAspectRatio) then nil else Element1,
		JoinButton = (function()
			-- upvalues: p1 (copy), ReactModule (upval), UseDesignTokensResult (copy), Button (upval), ButtonType (upval)
			if p1.renderJoinEventButton or p1.joinEventText then
				return ReactModule.createElement("Frame", {
					LayoutOrder = 5,
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y
				}, {
					UIListLayout = ReactModule.createElement("UIListLayout", {
						FillDirection = Enum.FillDirection.Vertical,
						SortOrder = Enum.SortOrder.LayoutOrder,
						HorizontalAlignment = Enum.HorizontalAlignment.Left
					}),
					JoinEventSpacing = ReactModule.createElement("Frame", {
						BackgroundTransparency = 1,
						LayoutOrder = 4,
						Size = UDim2.new(1, 0, 0, UseDesignTokensResult.joinEventSpacing)
					}),
					JoinButton = if p1.renderJoinEventButton then p1.renderJoinEventButton() else ReactModule.createElement(Button, {
						isLoading = false,
						layoutOrder = 5,
						buttonType = ButtonType.PrimaryContextual,
						onActivated = p1.joinEventOnActivated,
						size = UDim2.new(1, 0, 0, UseDesignTokensResult.joinEventButtonHeight),
						text = p1.joinEventText
					})
				})
			else
				return nil
			end
		end)()
	})
end