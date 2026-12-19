local Parent = script:FindFirstAncestor("AppSdui").Parent
local GetSduiComponentViewsModule = require(Parent.SduiRenderer.View.React.getSduiComponentViews)
local GetSduiListAdapterReactModule = require(Parent.SduiPage.List.View.React.getSduiListAdapterReact)
local SduiComponentTypeModule = require(Parent.SduiBuilder.Generated.SduiComponentType)

return function()
	-- upvalues: SduiComponentTypeModule (copy), Parent (copy), GetSduiComponentViewsModule (copy), GetSduiListAdapterReactModule (copy)
	GetSduiComponentViewsModule().registerAll({
		[SduiComponentTypeModule.AgeCheckUpsellRow] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.DiscoverySdui.Components.AgeCheckUpsellRow).react()
			}
		end,
		[SduiComponentTypeModule.AssociatedItemsRow] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.DiscoverySdui.Components.AssociatedItemsRow).react()
			}
		end,
		[SduiComponentTypeModule.BadgeTile] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.Tile.Components.BoundTile).react()
			}
		end,
		[SduiComponentTypeModule.GameSortDropDown] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.DiscoverySdui.Components.GameSortDropDown).react()
			}
		end,
		[SduiComponentTypeModule.GameTile] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.GameTile.Components.GameTile).react()
			}
		end,
		[SduiComponentTypeModule.GameTileActiveFriendsFooter] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.GameTile.Components.GameTileActiveFriendsFooter).react()
			}
		end,
		[SduiComponentTypeModule.GameTileHiddenState] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.GameTile.Components.GameTileHiddenState).react()
			}
		end,
		[SduiComponentTypeModule.HeroUnit] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.HeroUnit.Components.HeroUnit).react()
			}
		end,
		[SduiComponentTypeModule.HeroUnitBottomRow] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.DiscoverySdui.View.React.Components.SduiHeroUnitBottomRow)
			}
		end,
		[SduiComponentTypeModule.SongTile] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.DiscoverySdui.Components.SongTile).react()
			}
		end,
		[SduiComponentTypeModule.SponsoredTwoByOneTile] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SponsoredTile.Components.SponsoredTwoByOneTile).react()
			}
		end,
		[SduiComponentTypeModule.VirtualGameItemText] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.ExperienceStoreSdui.Components.VirtualGameItemText).react()
			}
		end,
		[SduiComponentTypeModule.CollectionCarousel] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiCollections.Components.SduiCollectionCarousel).react()
			}
		end,
		[SduiComponentTypeModule.CollectionCarouselPlaceholder] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiCollections.Components.CollectionCarouselPlaceholder).react()
			}
		end,
		[SduiComponentTypeModule.CollectionGrid] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiCollections.Components.SduiCollectionGrid).react(),
				listRowViews = require(Parent.SduiCollections.View.React.ListRows.collectionGridViews)
			}
		end,
		[SduiComponentTypeModule.FilterPillsCarousel] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiCollections.Components.FilterPillsCarousel).react()
			}
		end,
		[SduiComponentTypeModule.OptionSelectorCollection] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiCollections.Components.OptionSelectorCollection).react(),
				listRowViews = require(Parent.SduiCollections.View.React.ListRows.optionSelectorRowComponents)
			}
		end,
		[SduiComponentTypeModule.RevealRowsButtonWithDivider] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.CollectionViews.Components.RevealRowsButtonWithDivider).react()
			}
		end,
		[SduiComponentTypeModule.SingleItemCollection] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiCollections.Components.SingleItemCollection).react()
			}
		end,
		[SduiComponentTypeModule.VariableItemWidthCarousel] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiCollections.Components.SduiVariableItemWidthCarousel).react()
			}
		end,
		[SduiComponentTypeModule.Button] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiFoundation.Generated.View.React.Components.SduiButton)
			}
		end,
		[SduiComponentTypeModule.Card] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiFoundation.View.React.Components.SduiCard)
			}
		end,
		[SduiComponentTypeModule.Checkbox] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiFoundation.Components.Checkbox).react()
			}
		end,
		[SduiComponentTypeModule.Chip] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiFoundation.View.React.Components.SduiChip)
			}
		end,
		[SduiComponentTypeModule.Dialog] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiFoundation.Components.SduiDialog).react()
			}
		end,
		[SduiComponentTypeModule.Divider] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiFoundation.View.React.Components.SduiDivider)
			}
		end,
		[SduiComponentTypeModule.Icon] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiFoundation.Generated.View.React.Components.SduiIcon)
			}
		end,
		[SduiComponentTypeModule.IconButton] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiFoundation.View.React.Components.SduiIconButton)
			}
		end,
		[SduiComponentTypeModule.Image] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiFoundation.Generated.View.React.Components.SduiImage)
			}
		end,
		[SduiComponentTypeModule.ListItem] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiFoundation.View.React.Components.SduiListItem)
			}
		end,
		[SduiComponentTypeModule.Skeleton] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiFoundation.Generated.View.React.Components.SduiSkeleton)
			}
		end,
		[SduiComponentTypeModule.Text] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiFoundation.Generated.View.React.Components.SduiText)
			}
		end,
		[SduiComponentTypeModule.View] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiFoundation.Generated.View.React.Components.SduiView)
			}
		end,
		[SduiComponentTypeModule.ActionBar] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiSharedContent.Components.ActionBar).react()
			}
		end,
		[SduiComponentTypeModule.AiOverview] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiSharedContent.Components.AiOverview).react()
			}
		end,
		[SduiComponentTypeModule.AvatarGroup] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiSharedContent.Components.AvatarGroup).react()
			}
		end,
		[SduiComponentTypeModule.Badge] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiSharedContent.Generated.View.React.Components.SduiBadge)
			}
		end,
		[SduiComponentTypeModule.Banner] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiSharedContent.View.React.Components.SduiBanner)
			}
		end,
		[SduiComponentTypeModule.CircleIcon] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiSharedContent.View.React.Components.SduiCircleIcon)
			}
		end,
		[SduiComponentTypeModule.ContentRatingLabel] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiSharedContent.Components.ContentRatingLabel).react()
			}
		end,
		[SduiComponentTypeModule.ContentRow] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiSharedContent.Components.ContentRow).react()
			}
		end,
		[SduiComponentTypeModule.DualActionChip] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiSharedContent.View.React.Components.SduiDualActionChip)
			}
		end,
		[SduiComponentTypeModule.FocusNavActions] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiSharedContent.Components.FocusNavActions).react()
			}
		end,
		[SduiComponentTypeModule.LineLimitedText] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiSharedContent.View.React.Components.SduiLineLimitedText)
			}
		end,
		[SduiComponentTypeModule.LinkText] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiSharedContent.Components.LinkText).react()
			}
		end,
		[SduiComponentTypeModule.ListRoot] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiSharedContent.Components.ListRoot).react()
			}
		end,
		[SduiComponentTypeModule.OverflowMenu] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.OverflowMenu.Components.OverflowMenu).react()
			}
		end,
		[SduiComponentTypeModule.PlaceholderTile] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiSharedContent.Components.PlaceholderTile).react()
			}
		end,
		[SduiComponentTypeModule.PlaceholderWrapper] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiSharedContent.Components.PlaceholderWrapper).react()
			}
		end,
		[SduiComponentTypeModule.PlayButton] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.GamePlayButton.Components.PlayButton).react()
			}
		end,
		[SduiComponentTypeModule.PlayButtonContextualMessage] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.GamePlayButton.Components.PlayButtonContextualMessage).react()
			}
		end,
		[SduiComponentTypeModule.PlusEarlyAccessUpsell] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiSharedContent.View.React.Components.SduiPlusEarlyAccessUpsell)
			}
		end,
		[SduiComponentTypeModule.RevealText] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiSharedContent.Components.RevealText).react()
			}
		end,
		[SduiComponentTypeModule.SectionHeader] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SectionHeader.Components.SectionHeader).react()
			}
		end,
		[SduiComponentTypeModule.SeeAllTile] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.CollectionViews.Components.SeeAllTile).react()
			}
		end,
		[SduiComponentTypeModule.ShimmerText] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiSharedContent.Components.ShimmerText).react()
			}
		end,
		[SduiComponentTypeModule.SlotOverlay] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiSharedContent.Components.SlotOverlay).react()
			}
		end,
		[SduiComponentTypeModule.TextIconRow] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiSharedContent.View.React.Components.SduiTextIconRow)
			}
		end,
		[SduiComponentTypeModule.Tile] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.Tile.Components.BoundTile).react()
			}
		end,
		[SduiComponentTypeModule.TileFooter] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.Tile.Components.TileFooter).react()
			}
		end,
		[SduiComponentTypeModule.Tooltip] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.Tooltip.Components.Tooltip).react()
			}
		end,
		[SduiComponentTypeModule.VerticalListWithImpressions] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiSharedContent.Components.VerticalListWithImpressions).react()
			}
		end,
		[SduiComponentTypeModule.VerticalFeed] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiVerticalFeed.Components.VerticalFeed).react()
			}
		end,
		[SduiComponentTypeModule.VideoPlayer] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SduiVideoPlayback.Components.VideoPlayer).react()
			}
		end,
		[SduiComponentTypeModule.SearchAutocompleteSuggestion] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SearchAutocomplete.Components.SearchAutocompleteSuggestion).react()
			}
		end,
		[SduiComponentTypeModule.FriendCarousel] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.FriendsCarousel.Components.FriendsCarousel).react()
			}
		end,
		[SduiComponentTypeModule.FriendRequestButton] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.SocialSdui.Components.FriendRequestButton).react()
			}
		end,
		[SduiComponentTypeModule.PymkCarousel] = function()
			-- upvalues: Parent (upval)
			return {
				component = require(Parent.PymkCarousel.Components.PymkCarousel).react()
			}
		end
	})
	GetSduiListAdapterReactModule().set(function()
		-- upvalues: Parent (upval)
		return (require(Parent.SduiVerticalFeed.View.React.listAdapterReact))
	end)
end