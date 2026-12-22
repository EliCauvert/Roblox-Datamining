local Parent = script:FindFirstAncestor("AppSdui").Parent
local GetPoolItemHooksModule = require(Parent.SduiBuilder.getPoolItemHooks)
local GetSduiActionHandlerRegistryModule = require(Parent.SduiBuilder.getSduiActionHandlerRegistry)
local GetSduiImpressionHandlerRegistryModule = require(Parent.SduiBuilder.getSduiImpressionHandlerRegistry)
local GetSduiListAdapterModule = require(Parent.SduiPage.List.getSduiListAdapter)
local GetSduiListRowsRegistryModule = require(Parent.SduiPage.List.getSduiListRowsRegistry)
local GetSduiTelemetryHandlerNameRegistryModule = require(Parent.SduiBuilder.getSduiTelemetryHandlerNameRegistry)
local LazyListRowsMapperModule = require(Parent.SduiPage.List.lazyListRowsMapper)
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiComponentTypeModule = require(Parent.SduiBuilder.Generated.SduiComponentType)
local SduiImpressionEventTypeModule = require(Parent.SduiBuilder.SduiImpressionEventType)
local SduiRegistrationModule = require(Parent.SduiBuilder.SduiRegistration)
local DiscoverySduiPatchesModule = require(Parent.DiscoverySdui.DiscoverySduiPatches)

return function()
	-- upvalues: SduiActionTypeModule (copy), SduiRegistrationModule (copy), Parent (copy), DiscoverySduiPatchesModule (copy), GetSduiActionHandlerRegistryModule (copy), SduiImpressionEventTypeModule (copy), GetSduiImpressionHandlerRegistryModule (copy), SduiComponentTypeModule (copy), LazyListRowsMapperModule (copy), GetSduiListRowsRegistryModule (copy), GetSduiListAdapterModule (copy), GetPoolItemHooksModule (copy), GetSduiTelemetryHandlerNameRegistryModule (copy)
	GetSduiActionHandlerRegistryModule().registerAll({
		[SduiActionTypeModule.OpenAbuseReport] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.AbuseReportSdui.Generated.Actions.SduiOpenAbuseReportAction)
		end),
		[SduiActionTypeModule.OpenAmpWizard] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.AmpSdui.Generated.Actions.SduiOpenAmpWizardAction)
		end),
		[SduiActionTypeModule.OpenMarketplace] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.AvatarExperienceSdui.Generated.Actions.SduiOpenMarketplaceAction)
		end),
		[SduiActionTypeModule.OpenMarketplaceTryOn] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.AvatarExperienceSdui.Generated.Actions.SduiOpenMarketplaceTryOnAction)
		end),
		[SduiActionTypeModule.OpenIncomingTransferUpsell] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.CurrencyTransfersSdui.Generated.Actions.SduiOpenIncomingTransferUpsellAction)
		end),
		[SduiActionTypeModule.AiOverviewFeedback] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.DiscoverySdui.Generated.Actions.SduiAiOverviewFeedbackAction)
		end),
		[SduiActionTypeModule.ApplyChartsFilter] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.DiscoverySdui.Generated.Actions.SduiApplyChartsFilterAction)
		end),
		[SduiActionTypeModule.LaunchExperience] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.DiscoverySdui.Generated.Actions.SduiLaunchExperienceAction)
		end),
		[SduiActionTypeModule.Link] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.DiscoverySdui.Generated.Actions.SduiLinkAction)
		end),
		[SduiActionTypeModule.OpenChartsSortDetail] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.DiscoverySdui.Generated.Actions.SduiOpenChartsSortDetailAction)
		end),
		[SduiActionTypeModule.OpenGameDetails] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval), DiscoverySduiPatchesModule (upval)
			local Copy = table.clone(require(Parent.DiscoverySdui.Generated.Actions.SduiOpenGameDetailsAction))
			Copy.skipDefaultActionReport = if DiscoverySduiPatchesModule.SduiActionsFireOwnTelemetry() then true else false
			
			return Copy
		end),
		[SduiActionTypeModule.OpenJoinFriends] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.DiscoverySdui.Generated.Actions.SduiOpenJoinFriendsAction)
		end),
		[SduiActionTypeModule.OpenSeeAll] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval), DiscoverySduiPatchesModule (upval)
			local Copy = table.clone(require(Parent.DiscoverySdui.Generated.Actions.SduiOpenSeeAllAction))
			Copy.skipDefaultActionReport = if DiscoverySduiPatchesModule.SduiActionsFireOwnTelemetry() then true else false
			
			return Copy
		end),
		[SduiActionTypeModule.OpenTooltip] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.DiscoverySdui.Generated.Actions.SduiOpenTooltipAction)
		end),
		[SduiActionTypeModule.RefreshChartsSortDetail] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.DiscoverySdui.Generated.Actions.SduiRefreshChartsSortDetailAction)
		end),
		[SduiActionTypeModule.RefreshHome] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.DiscoverySdui.Generated.Actions.SduiRefreshHomeAction)
		end),
		[SduiActionTypeModule.RefreshOmniRecommendationFeedItem] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.DiscoverySdui.Generated.Actions.SduiRefreshOmniRecommendationFeedItemAction)
		end),
		[SduiActionTypeModule.SetGameTileNotInterested] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.DiscoverySdui.Generated.Actions.SduiSetGameTileNotInterestedAction)
		end),
		[SduiActionTypeModule.UndoGameTileNotInterested] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.DiscoverySdui.Generated.Actions.SduiUndoGameTileNotInterestedAction)
		end),
		[SduiActionTypeModule.OpenPurchasePrompt] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.PurchasePromptSdui.Generated.Actions.SduiOpenPurchasePromptAction)
		end),
		[SduiActionTypeModule.ActionSequence] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.SduiSharedContent.Generated.Actions.SduiActionSequenceAction)
		end),
		[SduiActionTypeModule.CustomAnalyticsEvent] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.SduiSharedContent.Generated.Actions.SduiCustomAnalyticsEventAction)
		end),
		[SduiActionTypeModule.DismissDialog] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.SduiSharedContent.Generated.Actions.SduiDismissDialogAction)
		end),
		[SduiActionTypeModule.Navigate] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.SduiSharedContent.Generated.Actions.SduiNavigateAction)
		end),
		[SduiActionTypeModule.OpenExternalLink] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.SduiSharedContent.Generated.Actions.SduiOpenExternalLinkAction)
		end),
		[SduiActionTypeModule.SetPageScopeField] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.SduiSharedContent.Generated.Actions.SduiSetPageScopeFieldAction)
		end),
		[SduiActionTypeModule.ShowToast] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.SduiSharedContent.Generated.Actions.SduiShowToastAction)
		end),
		[SduiActionTypeModule.LoadMoreFromApi] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.SduiVerticalFeed.Generated.Actions.SduiLoadMoreFromApiAction)
		end),
		[SduiActionTypeModule.RefreshFromApi] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.SduiVerticalFeed.Generated.Actions.SduiRefreshFromApiAction)
		end),
		[SduiActionTypeModule.OpenSearchResultsWithQuery] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.SearchAutocomplete.Generated.Actions.SduiOpenSearchResultsWithQueryAction)
		end),
		[SduiActionTypeModule.OpenSearchResultsTab] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.SearchResults.Generated.Actions.SduiOpenSearchResultsTabAction)
		end),
		[SduiActionTypeModule.OpenAccountSettings] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.SettingsSdui.Generated.Actions.SduiOpenAccountSettingsAction)
		end),
		[SduiActionTypeModule.HideProfileCompletion] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.SocialSdui.Generated.Actions.SduiHideProfileCompletionAction)
		end),
		[SduiActionTypeModule.OpenAddConnectionsPage] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.SocialSdui.Generated.Actions.SduiOpenAddConnectionsPageAction)
		end),
		[SduiActionTypeModule.OpenProfile] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.SocialSdui.Generated.Actions.SduiOpenProfileAction)
		end),
		[SduiActionTypeModule.OpenProfileFramesEditor] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.SocialSdui.Generated.Actions.SduiOpenProfileFramesEditorAction)
		end),
		[SduiActionTypeModule.RequestFriendship] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.SocialSdui.Generated.Actions.SduiRequestFriendshipAction)
		end),
		[SduiActionTypeModule.OpenFaeTrialUpsell] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.SubscriptionPurchaseSdui.Generated.Actions.SduiOpenFaeTrialUpsellAction)
		end),
		[SduiActionTypeModule.OpenEmailUpsellModal] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.VerificationUpsellSdui.Generated.Actions.SduiOpenEmailUpsellModalAction)
		end),
		[SduiActionTypeModule.OpenFacialAgeEstimation] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.VerificationUpsellSdui.Generated.Actions.SduiOpenFacialAgeEstimationAction)
		end),
		[SduiActionTypeModule.OpenPhoneUpsellModal] = SduiRegistrationModule.lazyActionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return require(Parent.VerificationUpsellSdui.Generated.Actions.SduiOpenPhoneUpsellModalAction)
		end)
	})
	GetSduiImpressionHandlerRegistryModule().registerAll({
		[SduiImpressionEventTypeModule.filterImpressions] = SduiRegistrationModule.lazyImpressionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return {
				skipItemImpressionsLog = true,
				handler = require(Parent.DiscoverySdui.Impressions.filterImpressions).handle
			}
		end),
		[SduiImpressionEventTypeModule.gameImpressions] = SduiRegistrationModule.lazyImpressionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return {
				skipItemImpressionsLog = false,
				handler = require(Parent.DiscoverySdui.Impressions.gameImpressions).handle
			}
		end),
		[SduiImpressionEventTypeModule.queryImpressions] = SduiRegistrationModule.lazyImpressionHandlerConfig(function()
			-- upvalues: Parent (upval)
			return {
				skipItemImpressionsLog = true,
				handler = require(Parent.SearchResults.Impressions.queryImpressions).handle
			}
		end)
	})
	GetSduiListRowsRegistryModule().registerAll({
		[SduiComponentTypeModule.CollectionGrid] = LazyListRowsMapperModule(function()
			-- upvalues: Parent (upval)
			return require(Parent.SduiCollections.ListRows.collectionGrid)
		end),
		[SduiComponentTypeModule.OptionSelectorCollection] = LazyListRowsMapperModule(function()
			-- upvalues: Parent (upval)
			return require(Parent.SduiCollections.ListRows.optionSelectorCollection)
		end)
	})
	GetSduiListAdapterModule().set(function()
		-- upvalues: Parent (upval)
		return require(Parent.SduiVerticalFeed.listAdapter)
	end)
	GetPoolItemHooksModule().register("OneByTwoTile", function()
		-- upvalues: Parent (upval)
		return require(Parent.SponsoredTile.createOneByTwoTileHook)()
	end)
	local SduiTelemetryHandlerNameRegistryModule = GetSduiTelemetryHandlerNameRegistryModule()
	SduiTelemetryHandlerNameRegistryModule.register("GameTileOverflowMenu", {
		lazyHandler = function()
			-- upvalues: Parent (upval)
			return require(Parent.DiscoverySdui.gameTileOverflowMenuTelemetry)
		end
	})
	SduiTelemetryHandlerNameRegistryModule.register("SearchSuggestionClicked", {
		lazyHandler = function()
			-- upvalues: Parent (upval)
			return require(Parent.SearchAutocomplete.Telemetry.searchSuggestionClickedTelemetryHandler)
		end
	})
	SduiTelemetryHandlerNameRegistryModule.register("PlayerTileClick", {
		lazyHandler = function()
			-- upvalues: Parent (upval)
			return require(Parent.SearchResults.Telemetry.playerTileClickTelemetryHandler)
		end
	})
	SduiTelemetryHandlerNameRegistryModule.register("QuerySuggestionClicked", {
		lazyHandler = function()
			-- upvalues: Parent (upval)
			return require(Parent.SearchResults.Telemetry.querySuggestionClickedTelemetryHandler)
		end
	})
end