local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local EncodeJsonModule = require(Parent.HttpClient.encodeJson)
local NotInterestedAnalyticsModule = require(GameTile.NotInterestedAnalytics)
local SendUserSignalModule = require(GameTile.sendUserSignal)
local Frozen = table.freeze({
	table.freeze({
		id = "TooRepetitive",
		textKey = "Feature.GameDetails.Label.TooRepetitive"
	}),
	table.freeze({
		id = "DontLikeGame",
		textKey = "Feature.GameDetails.Label.DontLikeGame"
	}),
	table.freeze({
		id = "DontLikeImage",
		textKey = "Feature.GameDetails.Label.DontLikeImage"
	}),
	table.freeze({
		id = "InappropriateContent",
		textKey = "Feature.GameDetails.Label.InappropriateContent"
	}),
	table.freeze({
		id = "SomethingElse",
		textKey = "Feature.GameDetails.Label.SomethingElse",
		triggersOtherTextbox = true
	})
})

local function _(RouteParameters, ActionType)
	-- upvalues: NotInterestedAnalyticsModule (copy)
	NotInterestedAnalyticsModule.sendNotInterestedFeedbackFormAction(RouteParameters.appPage, {
		universeId = RouteParameters.universeId,
		sortId = RouteParameters.collectionId,
		actionType = ActionType
	})
end

local _ = function(_) end

return table.freeze({
	DIALOG_TEXT_KEY = "Feature.GameDetails.Message.HelpImproveExperience",
	CHECKBOX_LIST_TITLE_KEY = "Feature.GameDetails.Message.HidingExperienceQuestion",
	CHECKBOX_ITEMS = Frozen,
	open = function(RouteParameters)
		-- upvalues: NotInterestedAnalyticsModule (copy), GetRuntimeHostFunction (copy)
		NotInterestedAnalyticsModule.sendNotInterestedFeedbackFormAction(RouteParameters.appPage, {
			actionType = "NotInterestedFeedbackFormOpened",
			universeId = RouteParameters.universeId,
			sortId = RouteParameters.collectionId
		})
		local RouteParameters1 = {
			universeId = RouteParameters.universeId,
			collectionId = RouteParameters.collectionId,
			appPage = RouteParameters.appPage
		}
		
		if RouteParameters.placeId ~= nil then
			RouteParameters1.placeId = RouteParameters.placeId
		end
		if RouteParameters.isSponsored ~= nil then
			RouteParameters1.isSponsored = RouteParameters.isSponsored
		end
		GetRuntimeHostFunction().showDialog({
			route = "CheckboxFeedbackFormModal",
			routeParameters = RouteParameters1
		})
	end,
	closed = function(RouteParameters, p1)
		-- upvalues: NotInterestedAnalyticsModule (copy)
		if not p1 then
			NotInterestedAnalyticsModule.sendNotInterestedFeedbackFormAction(RouteParameters.appPage, {
				actionType = "NotInterestedFeedbackFormClosedWithoutSubmit",
				universeId = RouteParameters.universeId,
				sortId = RouteParameters.collectionId
			})
			
			return
		end
	end,
	submit = function(RouteParameters, p1, TextResponse)
		-- upvalues: Frozen (copy), SendUserSignalModule (copy), EncodeJsonModule (copy), NotInterestedAnalyticsModule (copy)
		local Items = {}
		
		for _, value in Frozen do
			local Selected = p1[value.id] or false
			table.insert(Items, { id = value.id, selected = Selected })
			
			if value.id == "InappropriateContent" and Selected then
			end
		end
		SendUserSignalModule({
			signalType = "NotInterestedFeedback",
			signalValueType = "String",
			universeId = RouteParameters.universeId,
			isSponsored = RouteParameters.isSponsored,
			appPage = RouteParameters.appPage,
			collectionId = RouteParameters.collectionId,
			signalValue = {
				stringValue = EncodeJsonModule({
					formId = "NotInterestedFeedback1",
					titleId = "WhyHideExperience",
					textResponse = TextResponse,
					items = Items
				})
			}
		})
		NotInterestedAnalyticsModule.sendNotInterestedFeedbackFormAction(RouteParameters.appPage, {
			actionType = "NotInterestedFeedbackFormSubmitted",
			universeId = RouteParameters.universeId,
			sortId = RouteParameters.collectionId
		})
	end
})