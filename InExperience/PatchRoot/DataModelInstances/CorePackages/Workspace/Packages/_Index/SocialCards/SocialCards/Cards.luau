-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local CryoModule = require(Parent1.Cryo)
local FoundationModule = require(Parent1.Foundation)
local ReactModule = require(Parent1.React)
local AltTextCard = require(Parent.Components).AltTextCard.AltTextCard
local CardComponent = require(Parent.utils).CardsHelper.CardComponent
local _ = require(Parent.CardsType)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local Config = {
	layoutOrder = 1,
	anchorPoint = Vector2.new(0, 0),
	position = UDim2.fromScale(0, 0)
}

local function renderCard(p1, ConversationId, OtherParticipantIds, AnalyticsInfo, p2)
	-- upvalues: CardComponent (copy), CryoModule (copy), ReactModule (copy), AltTextCard (copy), FoundationModule (copy)
	local Elements = {}
	
	for _, Component in ipairs(p1.components) do
		if not CardComponent[Component.type] then
			Elements = {
				ReactModule.createElement(AltTextCard, { altText = p1.alt_text })
			}
			break
		end
		local JoinResult = CryoModule.Dictionary.join(Component.data, {
			conversationId = ConversationId,
			otherParticipantIds = OtherParticipantIds
		})
		
		if AnalyticsInfo then
			JoinResult = CryoModule.Dictionary.join(JoinResult, AnalyticsInfo)
		end
		table.insert(Elements, ReactModule.createElement(CardComponent[Component.type], JoinResult))
	end
	return ReactModule.createElement(FoundationModule.View, {
		AutomaticSize = Enum.AutomaticSize.XY,
		backgroundStyle = p2.Color.Shift.Shift_200,
		cornerRadius = UDim.new(0, p2.Radius.Large)
	}, Elements)
end

return function(p3)
	-- upvalues: CryoModule (copy), Config (copy), UseTokensFunction (copy), renderCard (copy), ReactModule (copy), FoundationModule (copy)
	local UnionResult = CryoModule.Dictionary.union(Config, p3)
	local UseTokensResult = UseTokensFunction()
	local List = {}
	
	for _, Card in pairs(UnionResult.cards) do
		table.insert(List, renderCard(Card, UnionResult.conversationId, UnionResult.otherParticipantIds, UnionResult.analyticsInfo, UseTokensResult))
	end
	return ReactModule.createElement(FoundationModule.View, {
		AutomaticSize = Enum.AutomaticSize.XY,
		AnchorPoint = UnionResult.anchorPoint,
		Position = UnionResult.position,
		LayoutOrder = UnionResult.layoutOrder
	}, List)
end