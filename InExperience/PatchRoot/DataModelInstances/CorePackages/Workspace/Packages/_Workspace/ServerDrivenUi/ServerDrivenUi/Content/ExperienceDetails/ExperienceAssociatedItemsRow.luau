-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local SignalsReactModule = require(Parent.SignalsReact)
local RoactUtilsModule = require(Parent.RoactUtils)
local CryoModule = require(Parent.Cryo)
local Game = require(Parent.DataHydration).Game
local _ = require(Parent.SduiCoreSystem)
local PlayerFeedbackModule = require(Parent.PlayerFeedback)
local CentralOverlayModule = require(Parent.CentralOverlay)
local RobloxAppEnumsModule = require(Parent.RobloxAppEnums)
local SharedFlagsModule = require(Parent.SharedFlags)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local GamePlayerFeedbackPrompt = PlayerFeedbackModule.GamePlayerFeedbackPrompt
local SetCentralOverlayFunction = CentralOverlayModule.Actions.SetCentralOverlay
local CentralOverlayType = RobloxAppEnumsModule.CentralOverlayType
local SduiAssociatedItemsRowModule = require(ServerDrivenUi.Content.SduiAssociatedItemsRow)
local GetFFlagEdpPlayerFeedbackEnabledFunction = SharedFlagsModule.GetFFlagEdpPlayerFeedbackEnabled

return ReactModule.memo(function(p1)
	-- upvalues: UseTokensFunction (copy), UseDispatchFunction (copy), Game (copy), SignalsReactModule (copy), ReactModule (copy), GetFFlagEdpPlayerFeedbackEnabledFunction (copy), SetCentralOverlayFunction (copy), CentralOverlayType (copy), SduiAssociatedItemsRowModule (copy), CryoModule (copy), GamePlayerFeedbackPrompt (copy)
	local LayoutOrder = p1.layoutOrder
	local UseTokensResult = UseTokensFunction()
	local UseDispatchResult = UseDispatchFunction()
	local UniverseId = p1.universeId
	local UseSignalStateResult = SignalsReactModule.useSignalState(Game.getGameInfoStore(false).getAndFetchGameInfo(UniverseId).data)
	local RootPlaceId = UseSignalStateResult and UseSignalStateResult.rootPlaceId
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(Game.getVotesStore(false).getAndFetchUserVote(UniverseId).data)
	local UseSignalStateResult11 = SignalsReactModule.useSignalState((ReactModule.useCallback(function(p2)
		-- upvalues: RootPlaceId (copy), Game (upval)
		if RootPlaceId then
			return Game.getUserVoteFeedbackMetadataStore(p2).getUserVoteFeedbackMetadata(RootPlaceId).data(p2)
		else
			return nil
		end
	end, { RootPlaceId })))
	local CanSubmitReview = GetFFlagEdpPlayerFeedbackEnabledFunction() and (UseSignalStateResult11 and UseSignalStateResult11.canSubmitReview)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: RootPlaceId (copy), Game (upval)
		if RootPlaceId then
			Game.getUserVoteFeedbackMetadataStore(false).clearItem(RootPlaceId)
		end
	end, { RootPlaceId })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseSignalStateResult11 (copy), UseSignalStateResult1 (copy), UseDispatchResult (copy), SetCentralOverlayFunction (upval), CentralOverlayType (upval), UniverseId (copy), UseResult (copy)
		if UseSignalStateResult11 and UseSignalStateResult11.canSubmitReview and UseSignalStateResult1 and (UseSignalStateResult1.userVote == true or UseSignalStateResult1.userVote == false) then
			local Map = { [true] = "Upvote", [false] = "Downvote" }
			local Category = nil
			
			for _, Category1 in UseSignalStateResult11.categories do
				if Category1.type == Map[UseSignalStateResult1.userVote] then
					Category = Category1
					break
				end
			end
			UseDispatchResult(SetCentralOverlayFunction(CentralOverlayType.GamePlayerFeedbackForm, {
				universeId = UniverseId,
				playerFeedbackMetadata = {
					rootPlaceId = UseSignalStateResult11.rootPlaceId,
					canSubmitReview = UseSignalStateResult11.canSubmitReview,
					canSubmitComment = UseSignalStateResult11.canSubmitComment,
					categoryType = Map[UseSignalStateResult1.userVote],
					category = Category,
					comment = UseSignalStateResult11.comment,
					metadata = UseSignalStateResult11.metadata
				},
				onSubmitted = UseResult
			}))
		end
	end, {
		UseSignalStateResult11,
		UniverseId,
		UseDispatchResult,
		UseSignalStateResult1,
		UseResult
	})
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = LayoutOrder
	}, {
		MinHeightConstraint = ReactModule.createElement("UISizeConstraint", { MinSize = Vector2.new(0, UseTokensResult.Size.Size_700) }),
		Layout = ReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, UseTokensResult.Padding.Small)
		}),
		ChipsRow = ReactModule.createElement(SduiAssociatedItemsRowModule, CryoModule.Dictionary.join(p1, { universeId = nil, layoutOrder = 1 })),
		FeedbackPrompt = if CanSubmitReview and RootPlaceId then ReactModule.createElement(GamePlayerFeedbackPrompt, {
			LayoutOrder = 2,
			placeId = RootPlaceId,
			onButtonClick = UseResult1,
			onDimiss = UseResult
		}) else nil
	})
end)