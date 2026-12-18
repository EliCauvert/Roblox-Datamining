local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local RecycledInlineLayoutModule = require(Parent.RecycledInlineLayout)
local ConstantsModule = require(AppChat.Constants)
local _ = require(script.Parent.Grouping.MessageGroupShape)
local ShareLinkV2PresentationModule = require(script.Parent.ShareLinkComponents.ShareLinkV2Presentation)
local _ = require(script.Parent.Utils.attachTextToLinkCard)
local GetGroupCornerRadiiModule = require(script.Parent.Grouping.getGroupCornerRadii)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseScaledValueFunction = FoundationModule.Hooks.useScaledValue
local Frozen = table.freeze({ table.freeze({ name = "u", attributes = {} }) })

return function(Frame)
	-- upvalues: UseTokensFunction (copy), UseScaledValueFunction (copy), ConstantsModule (copy), ReactModule (copy), ShareLinkV2PresentationModule (copy), RecycledInlineLayoutModule (copy), Frozen (copy), FoundationModule (copy), GetGroupCornerRadiiModule (copy)
	local UseTokensResult = UseTokensFunction()
	local BodyLarge = UseTokensResult.Typography.BodyLarge
	local Emphasis = UseTokensResult.Color.Content.Emphasis
	local Link = UseTokensResult.Color.Content.Link
	local Text = Frame.text
	local CardPresentations = Frame.cardPresentations
	local OnLinkActivatedFunction = Frame.onLinkActivated
	
	return ReactModule.createElement(FoundationModule.View, {
		tag = "auto-y padding-medium",
		testId = "AttachedLinkCardsText",
		Size = UDim2.fromOffset(UseScaledValueFunction(ConstantsModule.AssetCard.WIDTH), 0),
		backgroundStyle = UseTokensResult.Color.Shift.Shift_400,
		cornerRadius = GetGroupCornerRadiiModule(Frame.groupShape, UseTokensResult.Size.Size_500),
		LayoutOrder = Frame.LayoutOrder
	}, {
		Layout = ReactModule.createElement(RecycledInlineLayoutModule.InlineLayout, {
			mergeText = true,
			elements = ReactModule.useMemo(function()
				-- upvalues: Text (copy), CardPresentations (copy), ShareLinkV2PresentationModule (upval), RecycledInlineLayoutModule (upval), BodyLarge (copy), Emphasis (copy), OnLinkActivatedFunction (copy), Frozen (upval), Link (copy)
				local Buffer = table.create(#Text)
				
				for i, value in Text do
					local CardIndex = value.cardIndex
					
					if CardIndex == nil or CardPresentations[CardIndex] == ShareLinkV2PresentationModule.Fallback then
						Buffer[i] = RecycledInlineLayoutModule.Text({
							key = `run{i}`,
							Text = value.text,
							fontStyle = BodyLarge,
							textStyle = Emphasis
						})
					else
						Buffer[i] = RecycledInlineLayoutModule.Link({
							key = `run{i}`,
							testId = `AttachedLinkCardsTextLink{CardIndex}`,
							onActivated = function()
								-- upvalues: OnLinkActivatedFunction (upval), CardIndex (copy)
								OnLinkActivatedFunction(CardIndex)
							end
						}, {
							RecycledInlineLayoutModule.Text({
								Text = value.text,
								EngineTags = Frozen,
								fontStyle = BodyLarge,
								textStyle = Link
							})
						})
					end
				end
				return Buffer
			end, {
				Text, CardPresentations, OnLinkActivatedFunction, BodyLarge, Emphasis, Link
			}),
			HorizontalAlignment = Enum.HorizontalAlignment.Left
		})
	})
end