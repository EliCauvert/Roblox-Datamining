-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.2ms ]]

local AvatarExperienceNavigation = script:FindFirstAncestor("AvatarExperienceNavigation")
local Parent = AvatarExperienceNavigation.Parent
local AvatarScreenModule = require(AvatarExperienceNavigation.Enums.AvatarScreen)
local UnifiedLoggingSurfaceModule = require(AvatarExperienceNavigation.Enums.UnifiedLoggingSurface)
local CryoModule = require(Parent.Cryo)
local _ = require(Parent.Dash)
local _ = require(Parent.UnifiedEventEnums)
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local FFlagAXEditorSubcategoryFilters = AvatarExperienceFlagsModule.FFlagAXEditorSubcategoryFilters
local FFlagAXEnableExpiredUserLookCheckout = AvatarExperienceFlagsModule.FFlagAXEnableExpiredUserLookCheckout
local FFlagAXOutfitPageRevamp = AvatarExperienceFlagsModule.FFlagAXOutfitPageRevamp
local FFlagAXAvatarFoldersEnabled = AvatarExperienceFlagsModule.FFlagAXAvatarFoldersEnabled
local FFlagAXBackgroundGenerationAnalytics = AvatarExperienceFlagsModule.FFlagAXBackgroundGenerationAnalytics
local FFlagAXPhotoboothMomentsPage = AvatarExperienceFlagsModule.FFlagAXPhotoboothMomentsPage
local FFlagAXPhotoboothMomentsLogging = AvatarExperienceFlagsModule.FFlagAXPhotoboothMomentsLogging
local FFlagAXEnableInventorySearch = AvatarExperienceFlagsModule.FFlagAXEnableInventorySearch
local FFlagAXInventorySearchUnifiedLogging = AvatarExperienceFlagsModule.FFlagAXInventorySearchUnifiedLogging
local FFlagAXFavoritesSavedLogging = AvatarExperienceFlagsModule.FFlagAXFavoritesSavedLogging
local FFlagAXFixAvatarScreenVR = AvatarExperienceFlagsModule.FFlagAXFixAvatarScreenVR
local FFlagAXGifting = AvatarExperienceFlagsModule.FFlagAXGifting
local FFlagAXMakeupReleaseFTUX = AvatarExperienceFlagsModule.FFlagAXMakeupReleaseFTUX
local FFlagAXCatalogMakeupSupport = AvatarExperienceFlagsModule.FFlagAXCatalogMakeupSupport
local FFlagAXEnableProfileTab = require(Parent.SharedFlags).FFlagAXEnableProfileTab
local FFlagEditProfileImageV2Enabled = require(Parent.SharedFlags).FFlagEditProfileImageV2Enabled
local Config = {
	isTransparent = false,
	coversSceneWhenExpanded = false,
	isTryOnOutfitResetPage = false,
	isRefinementPage = false,
	refinementButtonVisible = false,
	VRPanelRoundedCorners = false,
	VRPanelPlacement = "Center"
}
local Map = {
	[AvatarScreenModule.AccessoryAdjustment] = {
		isRefinementPage = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.CUSTOMIZE
		}
	},
	[AvatarScreenModule.AvatarExperienceLandingPage] = { isTryOnOutfitResetPage = true },
	[AvatarScreenModule.AvatarExperienceRoot] = {},
	[AvatarScreenModule.AvatarBackground] = { isTransparent = false },
	[AvatarScreenModule.BackgroundGeneration] = {
		analyticsData = if FFlagAXBackgroundGenerationAnalytics then {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.BACKGROUND_GENERATION
		} else nil
	},
	[AvatarScreenModule.Catalog] = {
		refinementButtonVisible = true,
		VRPanelPlacement = "None",
		VRPanelRoundedCorners = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.CATALOG
		}
	},
	[AvatarScreenModule.CatalogContextMenu] = { VRPanelPlacement = "Right" },
	[AvatarScreenModule.CatalogSearch] = {
		refinementButtonVisible = true,
		VRPanelPlacement = "None",
		VRPanelRoundedCorners = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.SEARCH_RESULTS
		}
	},
	[AvatarScreenModule.CatalogSearchLanding] = {
		refinementButtonVisible = true,
		VRPanelPlacement = "None",
		VRPanelRoundedCorners = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.SEARCH_LANDING_PAGE
		}
	},
	[AvatarScreenModule.ItemDetails] = {
		isTransparent = true,
		coversSceneWhenExpanded = true,
		VRPanelPlacement = "Right",
		VRPanelRoundedCorners = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.ITEM_DETAILS
		}
	},
	[AvatarScreenModule.OutfitDetails] = {
		isTransparent = true,
		coversSceneWhenExpanded = true,
		VRPanelPlacement = "Right",
		VRPanelRoundedCorners = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.ITEM_DETAILS
		}
	},
	[AvatarScreenModule.ItemOwnershipPage] = {
		isTransparent = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.ITEM_DETAILS
		}
	},
	[AvatarScreenModule.CreateOrUpdateOutfitMenu] = { VRPanelPlacement = "Left" },
	[AvatarScreenModule.LayeredClothingSort] = {
		isRefinementPage = true,
		VRPanelPlacement = "Center",
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.CUSTOMIZE
		}
	},
	[AvatarScreenModule.LCSortContextMenu] = { VRPanelPlacement = "Right" },
	[AvatarScreenModule.AvatarEditor] = {
		refinementButtonVisible = true,
		VRPanelPlacement = "None",
		VRPanelRoundedCorners = true,
		isTryOnOutfitResetPage = not game:DefineFastFlag("AXKeepTryOnsInAvatarEditor", false),
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.CUSTOMIZE
		}
	},
	[AvatarScreenModule.AvatarRefinement] = {
		VRPanelPlacement = "Right",
		VRPanelRoundedCorners = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.CUSTOMIZE
		}
	},
	[AvatarScreenModule.ManageOutfitPage] = {
		isTransparent = false,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.CUSTOMIZE
		}
	},
	[AvatarScreenModule.ProfilePictureEditorEmotes] = { isTryOnOutfitResetPage = true },
	[AvatarScreenModule.ResellersPage] = {
		isTransparent = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.ITEM_DETAILS
		}
	},
	[AvatarScreenModule.SellItemPage] = {
		isTransparent = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.ITEM_DETAILS
		}
	},
	[AvatarScreenModule.SellItemPeekView] = {
		isTransparent = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.ITEM_DETAILS
		}
	},
	[AvatarScreenModule.SortAndFilters] = { isTransparent = true, VRPanelPlacement = "Left" },
	[AvatarScreenModule.TryOnItem] = {
		isTransparent = false,
		VRPanelPlacement = "Right",
		VRPanelRoundedCorners = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.ITEM_DETAILS
		}
	},
	[AvatarScreenModule.UpdateOutfitPage] = {
		isTransparent = true,
		VRPanelPlacement = "Left",
		VRPanelRoundedCorners = true
	},
	[AvatarScreenModule.AdjustAccessoryView] = {
		isTransparent = false,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.CUSTOMIZE
		}
	},
	[AvatarScreenModule.HeadRefinement] = {
		isRefinementPage = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.CUSTOMIZE
		}
	},
	[AvatarScreenModule.LookDetails] = {
		isTransparent = true,
		coversSceneWhenExpanded = true,
		VRPanelPlacement = "Right",
		VRPanelRoundedCorners = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.ITEM_DETAILS
		}
	},
	[AvatarScreenModule.ContextMenu] = { VRPanelPlacement = "Right" },
	[AvatarScreenModule.MySharedAvatars] = {
		isTryOnOutfitResetPage = true,
		refinementButtonVisible = true,
		VRPanelPlacement = "None",
		VRPanelRoundedCorners = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.CUSTOMIZE
		}
	},
	[AvatarScreenModule.FavoritesSaved] = {
		refinementButtonVisible = true,
		VRPanelPlacement = "None",
		VRPanelRoundedCorners = true,
		analyticsData = if FFlagAXFavoritesSavedLogging then {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.FAVORITES_SAVED_PAGE
		} else nil
	},
	[AvatarScreenModule.CommunityAvatarEntryMenu] = { VRPanelPlacement = "Left" },
	[AvatarScreenModule.SearchLandingFocusedWidgetPage] = {
		refinementButtonVisible = true,
		VRPanelPlacement = "None",
		VRPanelRoundedCorners = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.SEARCH_LANDING_PAGE
		}
	},
	[AvatarScreenModule.BodyShape] = {
		isRefinementPage = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.CUSTOMIZE
		}
	},
	[AvatarScreenModule.AvatarSwitcher] = {
		isTransparent = false,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.CUSTOMIZE
		}
	},
	[AvatarScreenModule.EditEmotes] = {
		isTransparent = false,
		isTryOnOutfitResetPage = true,
		VRPanelPlacement = "None",
		VRPanelRoundedCorners = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.CUSTOMIZE
		}
	}
}

if FFlagAXOutfitPageRevamp then
	Map[AvatarScreenModule.AddOutfitDialog] = {
		isTransparent = false,
		VRPanelPlacement = "Left",
		VRPanelRoundedCorners = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.CUSTOMIZE
		}
	}
	Map[AvatarScreenModule.DuplicateOutfitDialog] = { isTransparent = false, VRPanelPlacement = "Left" }
	Map[AvatarScreenModule.DuplicateOutfitNameDialog] = { isTransparent = false, VRPanelPlacement = "Left" }
	Map[AvatarScreenModule.RenameOutfitDialog] = { isTransparent = false, VRPanelPlacement = "Right" }
	Map[AvatarScreenModule.DeleteOutfitDialog] = { isTransparent = false, VRPanelPlacement = "Right" }
	Map[AvatarScreenModule.BulkDeleteOutfitDialog] = { isTransparent = false, VRPanelPlacement = "Left" }
	Map[AvatarScreenModule.ManageOutfitsPage] = {
		isTransparent = false,
		VRPanelPlacement = "Left",
		VRPanelRoundedCorners = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.CUSTOMIZE
		}
	}
end
if FFlagAXAvatarFoldersEnabled then
	Map[AvatarScreenModule.CreateFolderDialog] = {
		isTransparent = false,
		VRPanelPlacement = "Left",
		VRPanelRoundedCorners = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.CUSTOMIZE
		}
	}
	Map[AvatarScreenModule.RenameFolderDialog] = {
		isTransparent = false,
		VRPanelPlacement = "Left",
		VRPanelRoundedCorners = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.CUSTOMIZE
		}
	}
	Map[AvatarScreenModule.DuplicateFolderNameDialog] = {
		isTransparent = false,
		VRPanelPlacement = "Left",
		VRPanelRoundedCorners = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.CUSTOMIZE
		}
	}
	Map[AvatarScreenModule.FolderNameNotAllowedDialog] = {
		isTransparent = false,
		VRPanelPlacement = "Left",
		VRPanelRoundedCorners = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.CUSTOMIZE
		}
	}
	Map[AvatarScreenModule.FolderLimitReachedDialog] = {
		isTransparent = false,
		VRPanelPlacement = "Left",
		VRPanelRoundedCorners = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.CUSTOMIZE
		}
	}
	Map[AvatarScreenModule.FolderErrorDialog] = {
		isTransparent = false,
		VRPanelPlacement = "Left",
		VRPanelRoundedCorners = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.CUSTOMIZE
		}
	}
	Map[AvatarScreenModule.DeleteFolderPrompt] = {
		isTransparent = false,
		VRPanelPlacement = "Left",
		VRPanelRoundedCorners = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.CUSTOMIZE
		}
	}
	Map[AvatarScreenModule.SelectFolderMenu] = {
		isTransparent = false,
		VRPanelPlacement = "Left",
		VRPanelRoundedCorners = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.CUSTOMIZE
		}
	}
	Map[AvatarScreenModule.RemoveFromFolderDialog] = {
		isTransparent = false,
		VRPanelPlacement = "Left",
		VRPanelRoundedCorners = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.CUSTOMIZE
		}
	}
	Map[AvatarScreenModule.FolderItemsErrorDialog] = {
		isTransparent = false,
		VRPanelPlacement = "Left",
		VRPanelRoundedCorners = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.CUSTOMIZE
		}
	}
end
if FFlagAXFixAvatarScreenVR then
	if FFlagAXCatalogMakeupSupport then
		Map[AvatarScreenModule.MakeupMax6LayersPrompt] = {
			isTransparent = false,
			VRPanelPlacement = "Left",
			VRPanelRoundedCorners = true
		}
	end
	if FFlagAXMakeupReleaseFTUX then
		Map[AvatarScreenModule.MakeupReleaseFtuxPrompt] = {
			isTransparent = false,
			VRPanelPlacement = "Left",
			VRPanelRoundedCorners = true
		}
	end
end
if FFlagAXEditorSubcategoryFilters then
	Map[AvatarScreenModule.SubcategoryFiltersDropdown] = { isTransparent = true, VRPanelPlacement = "Left" }
end
Map[AvatarScreenModule.Checkout] = {
	isTransparent = true,
	coversSceneWhenExpanded = true,
	VRPanelPlacement = "Right",
	VRPanelRoundedCorners = true,
	analyticsData = {
		unifiedLoggingSurface = UnifiedLoggingSurfaceModule.CATALOG
	}
}

if FFlagAXEnableProfileTab then
	Map[AvatarScreenModule.Profile] = {
		refinementButtonVisible = true,
		isTryOnOutfitResetPage = true,
		VRPanelPlacement = "None",
		VRPanelRoundedCorners = true
	}
end
if FFlagAXEnableExpiredUserLookCheckout then
	Map[AvatarScreenModule.ExpiredUserLookActionBar] = {
		isTransparent = true,
		VRPanelPlacement = "Right",
		VRPanelRoundedCorners = true
	}
	Map[AvatarScreenModule.ExpiredUserLookCheckout] = {
		isTransparent = true,
		coversSceneWhenExpanded = true,
		VRPanelPlacement = "Right",
		VRPanelRoundedCorners = true,
		analyticsData = {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.CUSTOMIZE
		}
	}
end
if FFlagAXGifting then
	Map[AvatarScreenModule.SendGiftRecipientPicker] = { isTransparent = true, VRPanelPlacement = "Left" }
	Map[AvatarScreenModule.SendGiftReview] = { isTransparent = true, VRPanelPlacement = "Left" }
end
if FFlagEditProfileImageV2Enabled then
	Map[AvatarScreenModule.EditProfileImage] = { isTryOnOutfitResetPage = true }
	Map[AvatarScreenModule.AppCatalogContextMenuHost] = { isTransparent = true }
end
if FFlagAXPhotoboothMomentsPage then
	Map[AvatarScreenModule.PhotoboothMomentsPage] = {
		isTryOnOutfitResetPage = true,
		analyticsData = if FFlagAXPhotoboothMomentsLogging then {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.PHOTOBOOTH_MOMENTS
		} else nil
	}
end
if FFlagAXEnableInventorySearch then
	Map[AvatarScreenModule.InventorySearchLanding] = {
		refinementButtonVisible = true,
		VRPanelPlacement = "None",
		VRPanelRoundedCorners = true,
		analyticsData = if FFlagAXInventorySearchUnifiedLogging then {
			unifiedLoggingSurface = UnifiedLoggingSurfaceModule.INVENTORY_SEARCH_LANDING_PAGE
		} else nil
	}
end
local JoinResults = {}

for _, Value in AvatarScreenModule do
	JoinResults[Value] = CryoModule.Dictionary.join(Config, Map[Value] or {})
end
return JoinResults