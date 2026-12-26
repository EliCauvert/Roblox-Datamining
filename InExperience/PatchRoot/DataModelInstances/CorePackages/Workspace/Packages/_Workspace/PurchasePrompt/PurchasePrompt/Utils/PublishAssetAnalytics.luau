-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local ItemDetails = nil
local ItemDetails1 = nil

local function sendEvent(Section, Action, Element)
	-- upvalues: RbxAnalyticsService (copy), ItemDetails (ref), ItemDetails1 (ref)
	RbxAnalyticsService:SendEventDeferred("client", "publish_avatar_prompt", "iec_funnel_user_creation", {
		section = Section,
		action = Action,
		element = Element,
		itemType = ItemDetails,
		itemSubType = ItemDetails1,
		universeid = tostring(game.GameId),
		placeid = tostring(game.PlaceId),
		sessionid = RbxAnalyticsService:GetSessionId()
	})
end

local Module = {
	ItemType = { Asset = "Asset", Outfit = "Outfit" },
	Section = {
		BuyCreationPage = "buy_creation_page",
		BuyItemModal = "buy_item_modal",
		ProcessCompleteModal = "process_complete_modal"
	},
	Action = {
		FieldTouched = "field_touched",
		ButtonClicked = "button_clicked",
		PageLoad = "page_load"
	},
	Element = {
		Name = "name",
		Description = "description",
		X = "x",
		Expand = "expand",
		Buy = "buy",
		Cancel = "cancel"
	},
	setItemDetails = function(Value, Value1)
		-- upvalues: ItemDetails (ref), ItemDetails1 (ref)
		ItemDetails = Value
		ItemDetails1 = Value1
	end
}

function Module.sendPageLoad(Section)
	-- upvalues: sendEvent (copy), Module (copy)
	sendEvent(Section, Module.Action.PageLoad)
end

function Module.sendFieldTouched(Section, Element)
	-- upvalues: sendEvent (copy), Module (copy)
	sendEvent(Section, Module.Action.FieldTouched, Element)
end

function Module.sendButtonClicked(Section, Element)
	-- upvalues: sendEvent (copy), Module (copy)
	sendEvent(Section, Module.Action.ButtonClicked, Element)
end

return Module