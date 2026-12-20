local Parent = script:FindFirstAncestor("AppSdui").Parent
local GetSduiComponentRegistryModule = require(Parent.SduiBuilder.getSduiComponentRegistry)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local SduiComponentTypeModule = require(Parent.SduiBuilder.Generated.SduiComponentType)

return function()
	-- upvalues: SduiComponentTypeModule (copy), GetSduiComponentRegistryModule (copy), GetSduiNodeDefinitionsModule (copy)
	GetSduiComponentRegistryModule().registerAll({
		[SduiComponentTypeModule.AgeCheckUpsellRow] = {
			propBuilders = { position = "UiScaledUDim2TokenValueProp" }
		},
		[SduiComponentTypeModule.AssociatedItemsRow] = {},
		[SduiComponentTypeModule.BadgeTile] = {
			propBuilders = { thumbnailBackgroundStyle = "ColorStyleFromColorProp" }
		},
		[SduiComponentTypeModule.GameSortDropDown] = { propBuilders = { size = "UDim2TokenValueProp" } },
		[SduiComponentTypeModule.GameTile] = {
			propBuilders = { thumbnailBackgroundStyle = "ColorStyleFromColorProp" }
		},
		[SduiComponentTypeModule.GameTileActiveFriendsFooter] = {
			propBuilders = {
				anchorPoint = "Vector2TokenValueProp",
				automaticSize = "AutomaticSizeProp",
				position = "UDim2TokenValueProp",
				size = "UDim2TokenValueProp"
			}
		},
		[SduiComponentTypeModule.GameTileHiddenState] = {},
		[SduiComponentTypeModule.HeroUnit] = {},
		[SduiComponentTypeModule.HeroUnitBottomRow] = { propBuilders = { position = "UDim2TokenValueProp" } },
		[SduiComponentTypeModule.SongTile] = {
			propBuilders = { thumbnailBackgroundStyle = "ColorStyleFromColorProp" }
		},
		[SduiComponentTypeModule.SponsoredTwoByOneTile] = {},
		[SduiComponentTypeModule.VirtualGameItemText] = {},
		[SduiComponentTypeModule.CollectionCarousel] = {
			propBuilders = { itemHeightFromWidth = "UDimTokenValueProp" }
		},
		[SduiComponentTypeModule.CollectionCarouselPlaceholder] = {
			placeholder = true,
			propBuilders = {
				anchorPoint = "Vector2TokenValueProp",
				cornerRadius = "UDimTokenValueProp",
				itemHeightFromWidth = "UDimTokenValueProp",
				position = "UDim2TokenValueProp"
			}
		},
		[SduiComponentTypeModule.CollectionGrid] = {
			propBuilders = { itemHeightFromWidth = "UDimTokenValueProp" }
		},
		[SduiComponentTypeModule.FilterPillsCarousel] = {},
		[SduiComponentTypeModule.OptionSelectorCollection] = {},
		[SduiComponentTypeModule.RevealRowsButtonWithDivider] = {},
		[SduiComponentTypeModule.SingleItemCollection] = {
			propBuilders = {
				anchorPoint = "Vector2TokenValueProp",
				position = "UDim2TokenValueProp",
				size = "UDim2TokenValueProp"
			}
		},
		[SduiComponentTypeModule.VariableItemWidthCarousel] = { propBuilders = { position = "UDim2TokenValueProp" } },
		[SduiComponentTypeModule.Button] = {
			propBuilders = {
				anchorPoint = "Vector2TokenValueProp",
				position = "UDim2TokenValueProp",
				width = "UDimTokenValueProp"
			}
		},
		[SduiComponentTypeModule.Card] = {},
		[SduiComponentTypeModule.Checkbox] = {
			propBuilders = {
				anchorPoint = "Vector2TokenValueProp",
				position = "UDim2TokenValueProp"
			}
		},
		[SduiComponentTypeModule.Chip] = {
			propBuilders = {
				anchorPoint = "Vector2TokenValueProp",
				position = "UDim2TokenValueProp"
			}
		},
		[SduiComponentTypeModule.Dialog] = { propBuilders = { imageHeight = "UDimTokenValueProp" } },
		[SduiComponentTypeModule.Divider] = {
			propBuilders = {
				anchorPoint = "Vector2TokenValueProp",
				backgroundColor3 = "Color3Prop",
				position = "UDim2TokenValueProp",
				size = "UDim2TokenValueProp"
			}
		},
		[SduiComponentTypeModule.Icon] = {
			propBuilders = {
				anchorPoint = "Vector2TokenValueProp",
				children = "NestedComponentListProp",
				position = "UDim2TokenValueProp"
			}
		},
		[SduiComponentTypeModule.IconButton] = {
			propBuilders = {
				anchorPoint = "Vector2TokenValueProp",
				position = "UDim2TokenValueProp",
				width = "UDimTokenValueProp"
			}
		},
		[SduiComponentTypeModule.Image] = {
			propBuilders = {
				anchorPoint = "Vector2TokenValueProp",
				position = "UDim2TokenValueProp",
				size = "UiScaledUDim2TokenValueProp",
				tileSize = "UDim2TokenValueProp"
			}
		},
		[SduiComponentTypeModule.ListItem] = {},
		[SduiComponentTypeModule.Skeleton] = {
			propBuilders = {
				anchorPoint = "Vector2TokenValueProp",
				position = "UDim2TokenValueProp",
				size = "UDim2TokenValueProp"
			}
		},
		[SduiComponentTypeModule.Text] = {
			propBuilders = {
				anchorPoint = "Vector2TokenValueProp",
				automaticSize = "AutomaticSizeProp",
				position = "UDim2TokenValueProp",
				size = "UDim2TokenValueProp",
				textTruncate = "TextTruncateProp",
				textXAlignment = "TextXAlignmentProp",
				textYAlignment = "TextYAlignmentProp"
			}
		},
		[SduiComponentTypeModule.View] = {
			propBuilders = {
				anchorPoint = "Vector2TokenValueProp",
				cornerRadius = "UDimTokenValueProp",
				position = "UDim2TokenValueProp",
				size = "UDim2TokenValueProp"
			}
		},
		[SduiComponentTypeModule.ActionBar] = {
			propBuilders = {
				anchorPoint = "Vector2TokenValueProp",
				position = "UDim2TokenValueProp",
				size = "UDim2TokenValueProp"
			}
		},
		[SduiComponentTypeModule.AiOverview] = {},
		[SduiComponentTypeModule.AvatarGroup] = { propBuilders = { avatars = "ArrayOfNumericAvatarProp" } },
		[SduiComponentTypeModule.Badge] = {
			propBuilders = {
				anchorPoint = "Vector2TokenValueProp",
				position = "UDim2TokenValueProp"
			}
		},
		[SduiComponentTypeModule.Banner] = {
			propBuilders = {
				anchorPoint = "Vector2TokenValueProp",
				position = "UDim2TokenValueProp"
			}
		},
		[SduiComponentTypeModule.CircleIcon] = { propBuilders = { size = "UDim2TokenValueProp" } },
		[SduiComponentTypeModule.ContentRatingLabel] = {},
		[SduiComponentTypeModule.ContentRow] = {
			propBuilders = { position = "UiScaledUDim2TokenValueProp" }
		},
		[SduiComponentTypeModule.DualActionChip] = {
			propBuilders = {
				anchorPoint = "Vector2TokenValueProp",
				position = "UDim2TokenValueProp"
			}
		},
		[SduiComponentTypeModule.FocusNavActions] = {
			propBuilders = { focusNavActions = "FocusNavActionsBoundProp" }
		},
		[SduiComponentTypeModule.LineLimitedText] = {
			propBuilders = {
				anchorPoint = "Vector2TokenValueProp",
				position = "UiScaledUDim2TokenValueProp",
				size = "UiScaledUDim2TokenValueProp"
			}
		},
		[SduiComponentTypeModule.LinkText] = {
			propBuilders = {
				anchorPoint = "Vector2TokenValueProp",
				position = "UiScaledUDim2TokenValueProp",
				size = "UiScaledUDim2TokenValueProp"
			}
		},
		[SduiComponentTypeModule.ListRoot] = {},
		[SduiComponentTypeModule.OverflowMenu] = {
			propBuilders = {
				anchorPoint = "Vector2TokenValueProp",
				buttonIconBackgroundStyle = "ColorStyleFromColorProp",
				buttonSize = "IconSizeNameProp",
				buttonVariant = "ButtonVariantProp",
				menuWidth = "UDim2TokenValueProp",
				popoverAlign = "PopoverAlignProp",
				popoverSide = "PopoverSideProp",
				position = "UDim2TokenValueProp"
			}
		},
		[SduiComponentTypeModule.PlaceholderTile] = {
			placeholder = true,
			propBuilders = {
				cornerRadius = "UDimTokenValueProp",
				imageCornerRadius = "UDimTokenValueProp",
				position = "UDim2TokenValueProp",
				size = "UDim2TokenValueProp"
			}
		},
		[SduiComponentTypeModule.PlaceholderWrapper] = { placeholder = { placeholderProp = "isPlaceholder" } },
		[SduiComponentTypeModule.PlayButton] = {
			propBuilders = {
				position = "UDim2TokenValueProp",
				width = "UiScaledUDimTokenValueProp"
			}
		},
		[SduiComponentTypeModule.PlayButtonContextualMessage] = {},
		[SduiComponentTypeModule.PlusEarlyAccessUpsell] = {},
		[SduiComponentTypeModule.RevealText] = {
			propBuilders = {
				anchorPoint = "Vector2TokenValueProp",
				position = "UiScaledUDim2TokenValueProp",
				size = "UiScaledUDim2TokenValueProp"
			}
		},
		[SduiComponentTypeModule.SectionHeader] = {
			propBuilders = {
				automaticSize = "AutomaticSizeProp",
				position = "UDim2TokenValueProp",
				size = "UDim2TokenValueProp"
			}
		},
		[SduiComponentTypeModule.SeeAllTile] = { propBuilders = { size = "UDim2TokenValueProp" } },
		[SduiComponentTypeModule.ShimmerText] = {
			propBuilders = {
				anchorPoint = "Vector2TokenValueProp",
				position = "UiScaledUDim2TokenValueProp",
				size = "UiScaledUDim2TokenValueProp"
			}
		},
		[SduiComponentTypeModule.SlotOverlay] = {
			propBuilders = {
				anchorPoint = "Vector2TokenValueProp",
				automaticSize = "AutomaticSizeProp",
				position = "UDim2TokenValueProp",
				size = "UDim2TokenValueProp"
			}
		},
		[SduiComponentTypeModule.TextIconRow] = {
			propBuilders = {
				anchorPoint = "Vector2TokenValueProp",
				automaticSize = "AutomaticSizeProp",
				cornerRadius = "UDimTokenValueProp",
				iconColor = "Color3Prop",
				position = "UDim2TokenValueProp",
				size = "UDim2TokenValueProp",
				textColor = "Color3Prop",
				textFlexMode = "UIFlexModeProp"
			}
		},
		[SduiComponentTypeModule.Tile] = {
			propBuilders = { thumbnailBackgroundStyle = "ColorStyleFromColorProp" }
		},
		[SduiComponentTypeModule.TileFooter] = {
			propBuilders = {
				anchorPoint = "Vector2TokenValueProp",
				automaticSize = "AutomaticSizeProp",
				iconColor = "Color3Prop",
				leftTextFlexMode = "UIFlexModeProp",
				position = "UDim2TokenValueProp",
				rightTextFlexMode = "UIFlexModeProp",
				size = "UDim2TokenValueProp",
				textColor = "Color3Prop"
			}
		},
		[SduiComponentTypeModule.Tooltip] = {
			propBuilders = { align = "PopoverAlignProp", side = "PopoverSideProp" }
		},
		[SduiComponentTypeModule.VerticalListWithImpressions] = {},
		[SduiComponentTypeModule.VerticalFeed] = {
			propBuilders = { backgroundStyle = "ColorStyleFromColorProp" }
		},
		[SduiComponentTypeModule.VideoPlayer] = {},
		[SduiComponentTypeModule.SearchAutocompleteSuggestion] = {},
		[SduiComponentTypeModule.FriendCarousel] = {},
		[SduiComponentTypeModule.FriendRequestButton] = {},
		[SduiComponentTypeModule.PymkCarousel] = {}
	})
	GetSduiNodeDefinitionsModule().registerAll({
		[SduiComponentTypeModule.AgeCheckUpsellRow] = function()
			return require(script.Parent.SduiDefinitions.AgeCheckUpsellRowDefinition)()
		end,
		[SduiComponentTypeModule.AssociatedItemsRow] = function()
			return require(script.Parent.SduiDefinitions.AssociatedItemsRowDefinition)()
		end,
		[SduiComponentTypeModule.BadgeTile] = function()
			return require(script.Parent.SduiDefinitions.BadgeTileDefinition)()
		end,
		[SduiComponentTypeModule.GameSortDropDown] = function()
			return require(script.Parent.SduiDefinitions.GameSortDropDownDefinition)()
		end,
		[SduiComponentTypeModule.GameTile] = function()
			return require(script.Parent.SduiDefinitions.GameTileDefinition)()
		end,
		[SduiComponentTypeModule.GameTileActiveFriendsFooter] = function()
			return require(script.Parent.SduiDefinitions.GameTileActiveFriendsFooterDefinition)()
		end,
		[SduiComponentTypeModule.GameTileHiddenState] = function()
			return require(script.Parent.SduiDefinitions.GameTileHiddenStateDefinition)()
		end,
		[SduiComponentTypeModule.HeroUnit] = function()
			return require(script.Parent.SduiDefinitions.HeroUnitDefinition)()
		end,
		[SduiComponentTypeModule.HeroUnitBottomRow] = function()
			return require(script.Parent.SduiDefinitions.HeroUnitBottomRowDefinition)()
		end,
		[SduiComponentTypeModule.SongTile] = function()
			return require(script.Parent.SduiDefinitions.SongTileDefinition)()
		end,
		[SduiComponentTypeModule.SponsoredTwoByOneTile] = function()
			return require(script.Parent.SduiDefinitions.SponsoredTwoByOneTileDefinition)()
		end,
		[SduiComponentTypeModule.VirtualGameItemText] = function()
			return require(script.Parent.SduiDefinitions.VirtualGameItemTextDefinition)()
		end,
		[SduiComponentTypeModule.CollectionCarousel] = function()
			return require(script.Parent.SduiDefinitions.CollectionCarouselDefinition)()
		end,
		[SduiComponentTypeModule.CollectionCarouselPlaceholder] = function()
			return require(script.Parent.SduiDefinitions.CollectionCarouselPlaceholderDefinition)()
		end,
		[SduiComponentTypeModule.CollectionGrid] = function()
			return require(script.Parent.SduiDefinitions.CollectionGridDefinition)()
		end,
		[SduiComponentTypeModule.FilterPillsCarousel] = function()
			return require(script.Parent.SduiDefinitions.FilterPillsCarouselDefinition)()
		end,
		[SduiComponentTypeModule.OptionSelectorCollection] = function()
			return require(script.Parent.SduiDefinitions.OptionSelectorCollectionDefinition)()
		end,
		[SduiComponentTypeModule.RevealRowsButtonWithDivider] = function()
			return require(script.Parent.SduiDefinitions.RevealRowsButtonWithDividerDefinition)()
		end,
		[SduiComponentTypeModule.SingleItemCollection] = function()
			return require(script.Parent.SduiDefinitions.SingleItemCollectionDefinition)()
		end,
		[SduiComponentTypeModule.VariableItemWidthCarousel] = function()
			return require(script.Parent.SduiDefinitions.VariableItemWidthCarouselDefinition)()
		end,
		[SduiComponentTypeModule.Button] = function()
			return require(script.Parent.SduiDefinitions.ButtonDefinition)()
		end,
		[SduiComponentTypeModule.Card] = function()
			return require(script.Parent.SduiDefinitions.CardDefinition)()
		end,
		[SduiComponentTypeModule.Checkbox] = function()
			return require(script.Parent.SduiDefinitions.CheckboxDefinition)()
		end,
		[SduiComponentTypeModule.Chip] = function()
			return require(script.Parent.SduiDefinitions.ChipDefinition)()
		end,
		[SduiComponentTypeModule.Dialog] = function()
			return require(script.Parent.SduiDefinitions.DialogDefinition)()
		end,
		[SduiComponentTypeModule.Divider] = function()
			return require(script.Parent.SduiDefinitions.DividerDefinition)()
		end,
		[SduiComponentTypeModule.Icon] = function()
			return require(script.Parent.SduiDefinitions.IconDefinition)()
		end,
		[SduiComponentTypeModule.IconButton] = function()
			return require(script.Parent.SduiDefinitions.IconButtonDefinition)()
		end,
		[SduiComponentTypeModule.Image] = function()
			return require(script.Parent.SduiDefinitions.ImageDefinition)()
		end,
		[SduiComponentTypeModule.ListItem] = function()
			return require(script.Parent.SduiDefinitions.ListItemDefinition)()
		end,
		[SduiComponentTypeModule.Skeleton] = function()
			return require(script.Parent.SduiDefinitions.SkeletonDefinition)()
		end,
		[SduiComponentTypeModule.Text] = function()
			return require(script.Parent.SduiDefinitions.TextDefinition)()
		end,
		[SduiComponentTypeModule.View] = function()
			return require(script.Parent.SduiDefinitions.ViewDefinition)()
		end,
		[SduiComponentTypeModule.ActionBar] = function()
			return require(script.Parent.SduiDefinitions.ActionBarDefinition)()
		end,
		[SduiComponentTypeModule.AiOverview] = function()
			return require(script.Parent.SduiDefinitions.AiOverviewDefinition)()
		end,
		[SduiComponentTypeModule.AvatarGroup] = function()
			return require(script.Parent.SduiDefinitions.AvatarGroupDefinition)()
		end,
		[SduiComponentTypeModule.Badge] = function()
			return require(script.Parent.SduiDefinitions.BadgeDefinition)()
		end,
		[SduiComponentTypeModule.Banner] = function()
			return require(script.Parent.SduiDefinitions.BannerDefinition)()
		end,
		[SduiComponentTypeModule.CircleIcon] = function()
			return require(script.Parent.SduiDefinitions.CircleIconDefinition)()
		end,
		[SduiComponentTypeModule.ContentRatingLabel] = function()
			return require(script.Parent.SduiDefinitions.ContentRatingLabelDefinition)()
		end,
		[SduiComponentTypeModule.ContentRow] = function()
			return require(script.Parent.SduiDefinitions.ContentRowDefinition)()
		end,
		[SduiComponentTypeModule.DualActionChip] = function()
			return require(script.Parent.SduiDefinitions.DualActionChipDefinition)()
		end,
		[SduiComponentTypeModule.FocusNavActions] = function()
			return require(script.Parent.SduiDefinitions.FocusNavActionsDefinition)()
		end,
		[SduiComponentTypeModule.LineLimitedText] = function()
			return require(script.Parent.SduiDefinitions.LineLimitedTextDefinition)()
		end,
		[SduiComponentTypeModule.LinkText] = function()
			return require(script.Parent.SduiDefinitions.LinkTextDefinition)()
		end,
		[SduiComponentTypeModule.ListRoot] = function()
			return require(script.Parent.SduiDefinitions.ListRootDefinition)()
		end,
		[SduiComponentTypeModule.OverflowMenu] = function()
			return require(script.Parent.SduiDefinitions.OverflowMenuDefinition)()
		end,
		[SduiComponentTypeModule.PlaceholderTile] = function()
			return require(script.Parent.SduiDefinitions.PlaceholderTileDefinition)()
		end,
		[SduiComponentTypeModule.PlaceholderWrapper] = function()
			return require(script.Parent.SduiDefinitions.PlaceholderWrapperDefinition)()
		end,
		[SduiComponentTypeModule.PlayButton] = function()
			return require(script.Parent.SduiDefinitions.PlayButtonDefinition)()
		end,
		[SduiComponentTypeModule.PlayButtonContextualMessage] = function()
			return require(script.Parent.SduiDefinitions.PlayButtonContextualMessageDefinition)()
		end,
		[SduiComponentTypeModule.PlusEarlyAccessUpsell] = function()
			return require(script.Parent.SduiDefinitions.PlusEarlyAccessUpsellDefinition)()
		end,
		[SduiComponentTypeModule.RevealText] = function()
			return require(script.Parent.SduiDefinitions.RevealTextDefinition)()
		end,
		[SduiComponentTypeModule.SectionHeader] = function()
			return require(script.Parent.SduiDefinitions.SectionHeaderDefinition)()
		end,
		[SduiComponentTypeModule.SeeAllTile] = function()
			return require(script.Parent.SduiDefinitions.SeeAllTileDefinition)()
		end,
		[SduiComponentTypeModule.ShimmerText] = function()
			return require(script.Parent.SduiDefinitions.ShimmerTextDefinition)()
		end,
		[SduiComponentTypeModule.SlotOverlay] = function()
			return require(script.Parent.SduiDefinitions.SlotOverlayDefinition)()
		end,
		[SduiComponentTypeModule.TextIconRow] = function()
			return require(script.Parent.SduiDefinitions.TextIconRowDefinition)()
		end,
		[SduiComponentTypeModule.Tile] = function()
			return require(script.Parent.SduiDefinitions.TileDefinition)()
		end,
		[SduiComponentTypeModule.TileFooter] = function()
			return require(script.Parent.SduiDefinitions.TileFooterDefinition)()
		end,
		[SduiComponentTypeModule.Tooltip] = function()
			return require(script.Parent.SduiDefinitions.TooltipDefinition)()
		end,
		[SduiComponentTypeModule.VerticalListWithImpressions] = function()
			return require(script.Parent.SduiDefinitions.VerticalListWithImpressionsDefinition)()
		end,
		[SduiComponentTypeModule.VerticalFeed] = function()
			return require(script.Parent.SduiDefinitions.VerticalFeedDefinition)()
		end,
		[SduiComponentTypeModule.VideoPlayer] = function()
			return require(script.Parent.SduiDefinitions.VideoPlayerDefinition)()
		end,
		[SduiComponentTypeModule.SearchAutocompleteSuggestion] = function()
			return require(script.Parent.SduiDefinitions.SearchAutocompleteSuggestionDefinition)()
		end,
		[SduiComponentTypeModule.FriendCarousel] = function()
			return require(script.Parent.SduiDefinitions.FriendCarouselDefinition)()
		end,
		[SduiComponentTypeModule.FriendRequestButton] = function()
			return require(script.Parent.SduiDefinitions.FriendRequestButtonDefinition)()
		end,
		[SduiComponentTypeModule.PymkCarousel] = function()
			return require(script.Parent.SduiDefinitions.PymkCarouselDefinition)()
		end
	})
end