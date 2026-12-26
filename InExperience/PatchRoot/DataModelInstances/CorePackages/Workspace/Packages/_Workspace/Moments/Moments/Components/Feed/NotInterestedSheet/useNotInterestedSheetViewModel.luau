-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local _ = require(Parent.MomentsTypes)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local UseFeedFunction = require(script.Parent.Parent.FeedContext).useFeed
local SignalActionTypeModule = require(Moments.Enums.SignalActionType)
local _ = require(Moments.Analytics.RecommendationContentType)
local MakeRecommendationAttributionModule = require(Moments.Analytics.makeRecommendationAttribution)

return function(p1)
	-- upvalues: UseFeedFunction (copy), ReactModule (copy), SignalsReactModule (copy), MakeRecommendationAttributionModule (copy), SignalActionTypeModule (copy)
	local UseFeedResult = UseFeedFunction()
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState("")
	local IsLimitReached: boolean = SignalsReactModule.useSignalState(UseFeedResult.getStatus) == "LimitReached" or not UseFeedResult.isActiveFeed
	local SetNotInterestedSheetOpenFunction = UseFeedResult.setNotInterestedSheetOpen
	local OnCloseFunction = p1.onClose
	ReactModule.useEffect(function()
		-- upvalues: IsLimitReached (copy), OnCloseFunction (copy), SetNotInterestedSheetOpenFunction (copy)
		if IsLimitReached then
			OnCloseFunction()
			
			return
		end
		if SetNotInterestedSheetOpenFunction == nil then
			return nil
		else
			SetNotInterestedSheetOpenFunction(true)
			
			return function()
				-- upvalues: SetNotInterestedSheetOpenFunction (upval)
				SetNotInterestedSheetOpenFunction(false)
			end
		end
	end, {
		IsLimitReached,
		OnCloseFunction,
		SetNotInterestedSheetOpenFunction
	})
	local UseResult = ReactModule.useCallback(function(NotInterestedCategory, NotInterestedComment)
		-- upvalues: MakeRecommendationAttributionModule (upval), p1 (copy), UseFeedResult (copy), SignalActionTypeModule (upval)
		local RecommendationAttributionModule = MakeRecommendationAttributionModule(p1.moment.recommendationMetadata, nil, p1.contentType)
		
		if RecommendationAttributionModule == nil then return end
		local Success, Result = pcall(function()
			-- upvalues: UseFeedResult (upval), SignalActionTypeModule (upval), RecommendationAttributionModule (copy), NotInterestedCategory (copy), NotInterestedComment (copy)
			UseFeedResult.logAction(SignalActionTypeModule.NotInterested, RecommendationAttributionModule, {
				notInterestedCategory = NotInterestedCategory,
				notInterestedComment = NotInterestedComment
			})
		end)
		
		if Success then
			UseFeedResult.removeCurrentItem()
		else
			warn("Failed to log NotInterested action event", Result)
		end
	end, { UseFeedResult, p1.moment, p1.contentType })
	local UseResult1 = ReactModule.useCallback(function(p2)
		-- upvalues: UseStateResult2 (copy), UseResult (copy), OnCloseFunction (copy)
		if p2 == "other" then
			UseStateResult2(true)
		else
			UseResult(p2, nil)
			OnCloseFunction()
		end
	end, { UseResult, OnCloseFunction })
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult1 (copy), UseResult (copy), OnCloseFunction (copy)
		UseResult("other", if UseStateResult1 == "" then nil else UseStateResult1)
		OnCloseFunction()
	end, { UseResult, UseStateResult1, OnCloseFunction })
	
	return if IsLimitReached then nil else {
		showOtherFeedback = UseStateResult,
		otherText = UseStateResult1,
		onClose = OnCloseFunction,
		onSelectOption = UseResult1,
		onOtherTextChanged = UseStateResult2_1,
		onSubmitOther = UseResult2
	}
end