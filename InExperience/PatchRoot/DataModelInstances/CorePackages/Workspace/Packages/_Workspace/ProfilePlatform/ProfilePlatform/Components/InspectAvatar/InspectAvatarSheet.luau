-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 15.9ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local DisplayBackground = require(Parent.EditProfileBackground).DisplayBackground
local BuyActionBar = require(Parent.AvatarExperienceInspectAndBuy).Components.BuyActionBar
local DashModule = require(Parent.Dash)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local AppFocusRoot = FocusNavigationUtilsModule.AppFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtilsModule.FocusNavigationEventNameEnum
local InputHandlersModule = require(Parent.InputHandlers)
local FFlagSocialEnableProfileInspectAndBuyConsoleFocusNav = require(Parent.SharedFlags).FFlagSocialEnableProfileInspectAndBuyConsoleFocusNav
local FFlagProfileInspectAvatarBuyAllModule = require(ProfilePlatform.Flags.FFlagProfileInspectAvatarBuyAll)
local FFlagProfileInspectAvatarBackgroundModule = require(ProfilePlatform.Flags.FFlagProfileInspectAvatarBackground)
local FFlagProfileInspectAvatarSpin = require(Parent.SharedFlags).FFlagProfileInspectAvatarSpin
local FFlagProfileInspectAvatarSlideIn = require(Parent.SharedFlags).FFlagProfileInspectAvatarSlideIn
local View = FoundationModule.View
local Image = FoundationModule.Image
local Text = FoundationModule.Text
local IconButton = FoundationModule.IconButton
local Divider = FoundationModule.Divider
local Skeleton = FoundationModule.Skeleton
local ScrollView = FoundationModule.ScrollView
local ScrollBarVisibility = FoundationModule.Enums.ScrollBarVisibility
local IconName = FoundationModule.Enums.IconName
local IconSize = FoundationModule.Enums.IconSize
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local _ = require(ProfilePlatform.Common.Types)
local ItemDisplayHelpersModule = require(script.Parent.ItemDisplayHelpers)
local CatalogItemRowCardContainerModule = require(script.Parent.CatalogItemRowCardContainer)
local SpinnableAvatarViewportContainerModule = if FFlagProfileInspectAvatarSpin then require(script.Parent.SpinnableAvatarViewport.SpinnableAvatarViewportContainer) else nil
local _ = require(script.Parent.SlideIn.Types)
local _ = require(script.Parent.SpinnableAvatarViewport.Types)
local IsItemPurchasableFunction = require(script.Parent.InspectAvatarUtils).isItemPurchasable

return function(p1)
	-- upvalues: FFlagProfileInspectAvatarSpin (copy), UseLocalizationFunction (copy), ItemDisplayHelpersModule (copy), FFlagProfileInspectAvatarBackgroundModule (copy), UseTokensFunction (copy), ReactModule (copy), DashModule (copy), CatalogItemRowCardContainerModule (copy), IsItemPurchasableFunction (copy), FFlagSocialEnableProfileInspectAndBuyConsoleFocusNav (copy), InputHandlersModule (copy), View (copy), Image (copy), SpinnableAvatarViewportContainerModule (copy), DisplayBackground (copy), IconButton (copy), IconName (copy), IconSize (copy), ButtonVariant (copy), Text (copy), Skeleton (copy), Divider (copy), BuyActionBar (copy), FFlagProfileInspectAvatarBuyAllModule (copy), FFlagProfileInspectAvatarSlideIn (copy), ScrollView (copy), ScrollBarVisibility (copy), AppFocusRoot (copy), FocusNavigableSurfaceIdentifierEnum (copy), FocusNavigationEventNameEnum (copy)
	local OnBuyItem = if FFlagProfileInspectAvatarSpin then p1.onBuyItem else nil
	local UseLocalizationResult = UseLocalizationFunction({
		buyItems = "Feature.Catalog.Label.BuyItems",
		buyWholeLook = "Feature.Profile.Header.BuyWholeLook",
		bundle = "Feature.Catalog.Label.Bundle",
		title = {
			"Feature.Profile.Header.InspectAndBuy",
			username = p1.username
		},
		buyHeader = {
			"Feature.Profile.Header.InspectAndBuy.BuySection",
			numberOfSelectedItems = p1.purchaseSummary.count,
			totalNumberOfItems = #p1.displayItems
		}
	})
	local UseLocalizationResult1 = UseLocalizationFunction(ItemDisplayHelpersModule.PRICE_STATUS_LOCALIZATION_KEYS)
	local XLarge = if FFlagProfileInspectAvatarBackgroundModule then UseTokensFunction().Padding.XLarge else nil
	local UseLocalizationResult2 = UseLocalizationFunction(ItemDisplayHelpersModule.ASSET_TYPE_LOCALIZATION_KEYS)
	local UseLocalizationResult3 = UseLocalizationFunction(ItemDisplayHelpersModule.BUNDLE_TYPE_LOCALIZATION_KEYS)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseLocalizationResult (copy), DashModule (upval), UseLocalizationResult2 (copy), UseLocalizationResult3 (copy)
		return {
			bundleParts = nil,
			bundle = UseLocalizationResult.bundle,
			assetTypeNames = DashModule.join(UseLocalizationResult2, UseLocalizationResult3)
		}
	end, {
		UseLocalizationResult.bundle,
		UseLocalizationResult2,
		UseLocalizationResult3
	})
	local Elements = {}
	
	for Index, DisplayItem in p1.displayItems do
		local Id = DisplayItem.id
		Elements[`item_{Id}`] = ReactModule.createElement(CatalogItemRowCardContainerModule, {
			rowHeight = 72,
			asset = DisplayItem,
			index = Index,
			isChecked = p1.selectedItems[Id] == true,
			isPurchasable = IsItemPurchasableFunction(DisplayItem),
			localizedStrings = UseMemoResult,
			priceStatusLocalized = UseLocalizationResult1,
			onToggleItem = p1.onToggleItem,
			openItemDetails = FFlagProfileInspectAvatarSpin and p1.openRowItem or p1.openItemDetails
		})
	end
	local UseMemoResult1 = if FFlagSocialEnableProfileInspectAndBuyConsoleFocusNav then ReactModule.useMemo(function()
		-- upvalues: InputHandlersModule (upval), p1 (copy)
		return InputHandlersModule.onRelease(function(p2)
			-- upvalues: p1 (upval)
			p2:cancel()
			p1.onClose()
		end)
	end, { p1.onClose }) else nil
	local Data = {
		Scrim = ReactModule.createElement("TextButton", {
			Size = UDim2.new(1, -p1.cardWidth, 1, 0),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Text = "",
			AutoButtonColor = false,
			Selectable = not FFlagSocialEnableProfileInspectAndBuyConsoleFocusNav and nil,
			[ReactModule.Event.Activated] = p1.onDismiss
		})
	}
	local CreateElementFunction2 = ReactModule.createElement
	local Data1 = {
		tag = "col position-top-right anchor-top-right margin-bottom-small padding-x-xlarge bg-surface-0",
		Size = UDim2.new(0, p1.cardWidth, 1, 0)
	}
	local Data2 = {
		StatusBarSpacer = if p1.topOffset > 0 then ReactModule.createElement(View, {
			tag = "bg-surface-0",
			LayoutOrder = 0,
			Size = UDim2.new(1, 0, 0, p1.topOffset)
		}) else nil,
		AvatarViewport = ReactModule.createElement(View, {
			LayoutOrder = 1,
			Size = UDim2.new(1, 0, 0, p1.avatarViewportHeight)
		}, {
			BackgroundClipper = if FFlagProfileInspectAvatarBackgroundModule and p1.avatarBackgroundImage ~= nil then ReactModule.createElement(View, {
				ClipsDescendants = true,
				ZIndex = 1,
				Size = UDim2.new(1, XLarge * 2, 1, 0),
				Position = UDim2.new(0, -XLarge, 0, 0)
			}, {
				BackgroundImage = ReactModule.createElement(Image, {
					Size = UDim2.fromScale(1.35, 1.35),
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromScale(0.5, 0.5),
					Image = p1.avatarBackgroundImage,
					ScaleType = Enum.ScaleType.Crop
				})
			}) else nil,
			Background = if FFlagProfileInspectAvatarSpin and OnBuyItem then ReactModule.createElement(SpinnableAvatarViewportContainerModule, {
				height = p1.avatarViewportHeight,
				userId = tonumber(p1.profileId),
				userThumbnail = p1.avatarThumbnail,
				displayItems = p1.displayItems,
				onBuyItem = OnBuyItem,
				openItemDetails = p1.openItemDetails,
				controllerRef = p1.spinControllerRef,
				onSpinStarted = p1.onSpinStarted,
				onCalloutsShown = p1.onCalloutsShown
			}) else ReactModule.createElement(DisplayBackground, {
				height = p1.avatarViewportHeight,
				userId = tonumber(p1.profileId),
				userThumbnail = p1.avatarThumbnail
			}),
			TopBar = ReactModule.createElement(View, {
				tag = {
					["row align-y-center"] = FFlagProfileInspectAvatarBackgroundModule,
					["row align-y-center size-full-0 auto-y padding-small"] = not FFlagProfileInspectAvatarBackgroundModule
				},
				Size = if FFlagProfileInspectAvatarBackgroundModule then UDim2.new(1, 0, 0, 56) else nil,
				Position = if FFlagProfileInspectAvatarBackgroundModule then UDim2.new(0, 10 - XLarge, 0, 0) else nil,
				ZIndex = if FFlagProfileInspectAvatarSpin then 3 else 2
			}, {
				BackButtonCircle = if FFlagProfileInspectAvatarBackgroundModule then ReactModule.createElement(View, {
					tag = "radius-circle bg-over-media-0",
					Size = UDim2.fromOffset(36, 36)
				}, {
					BackButton = ReactModule.createElement(IconButton, {
						isCircular = true,
						icon = IconName.ChevronLargeLeft,
						size = IconSize.Small,
						variant = ButtonVariant.Utility,
						onActivated = p1.onClose,
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.fromScale(0.5, 0.5)
					})
				}) else nil,
				BackButton = if FFlagProfileInspectAvatarBackgroundModule then nil else ReactModule.createElement(IconButton, {
					isCircular = true,
					icon = IconName.ChevronLargeLeft,
					size = IconSize.Medium,
					variant = ButtonVariant.Utility,
					onActivated = p1.onClose
				})
			})
		}),
		Title = ReactModule.createElement(Text, {
			tag = "size-full-0 auto-y padding-y-small text-heading-small text-align-x-left",
			LayoutOrder = 2,
			Text = UseLocalizationResult.title
		})
	}
	local CreateElementFunction6 = ReactModule.createElement
	local Config = { tag = "fill size-full-0", LayoutOrder = 3 }
	local T = {}
	local CreateElementFunction5 = ReactModule.createElement
	local Str = "ScrollingFrame"
	local Properties = {
		ScrollBarThickness = 0,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 1),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		CanvasSize = UDim2.new(0, 0, 0, 0)
	}
	local Data3 = {
		ItemList = if p1.isLoading then nil else ReactModule.createElement(View, {
			tag = "col gap-large size-full-0 auto-y padding-bottom-large padding-top-medium"
		}, Elements)
	}
	local LoadingShimmer = nil
	
	if p1.isLoading then
		local CreateElementFunction4 = ReactModule.createElement
		local Config1 = { tag = "col size-full-0 auto-y" }
		local Elements1 = {}
		
		for i = 1, 4 do
			Elements1[`Shimmer{i}`] = ReactModule.createElement(Skeleton, { Size = UDim2.new(1, 0, 0, 72), LayoutOrder = i })
		end
		LoadingShimmer = CreateElementFunction4(View, Config1, Elements1)
	else
		LoadingShimmer = nil
	end
	Data3.LoadingShimmer = LoadingShimmer
	T.ScrollContent = CreateElementFunction5(Str, Properties, Data3)
	Data2.ScrollWrapper = CreateElementFunction6(View, Config, T)
	Data2.FooterDivider = ReactModule.createElement(Divider, { LayoutOrder = 4, Size = UDim2.new(1, 0, 0, 1) })
	Data2.Footer = ReactModule.createElement(View, { tag = "size-full-2500 bg-surface-0", LayoutOrder = 5 }, {
		ActionBar = ReactModule.createElement(BuyActionBar, {
			priceLabel = {
				leftLabel = UseLocalizationResult.buyHeader,
				priceInRobux = tostring(p1.purchaseSummary.totalPrice)
			},
			purchaseButtonProps = {
				purchaseButtonText = if FFlagProfileInspectAvatarBuyAllModule then UseLocalizationResult.buyWholeLook else UseLocalizationResult.buyItems,
				onPurchase = p1.onBuyAll,
				isDisabled = p1.isLoading or p1.purchaseSummary.count == 0,
				variant = ButtonVariant.Emphasis
			}
		})
	})
	Data.Sheet = CreateElementFunction2(View, Data1, Data2)
	local SlideIn = p1.slideIn
	
	if FFlagProfileInspectAvatarSlideIn and SlideIn and OnBuyItem then
		local Data4 = {
			Title = ReactModule.createElement(Text, {
				tag = "size-full-0 auto-y padding-y-small text-heading-small text-align-x-left",
				LayoutOrder = 2,
				Text = UseLocalizationResult.title
			})
		}
		local CreateElementFunction3 = ReactModule.createElement
		local Config2 = { tag = "fill size-full-0", LayoutOrder = 3 }
		local T1 = {}
		local CreateElementFunction = ReactModule.createElement
		local Data5 = {
			tag = "size-full",
			scroll = {
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				CanvasSize = UDim2.fromScale(1, 0),
				ScrollingDirection = Enum.ScrollingDirection.Y,
				scrollBarVisibility = ScrollBarVisibility.None
			}
		}
		local Data6 = {
			ItemList = if p1.isLoading then nil else ReactModule.createElement(View, {
				tag = "col gap-large size-full-0 auto-y padding-bottom-large padding-top-medium"
			}, Elements)
		}
		local LoadingShimmer1 = nil
		
		if p1.isLoading then
			local CreateElementFunction1 = ReactModule.createElement
			local Config21 = { tag = "col size-full-0 auto-y" }
			local Elements2 = {}
			
			for i = 1, 4 do
				Elements2[`Shimmer{i}`] = ReactModule.createElement(Skeleton, { Size = UDim2.new(1, 0, 0, 72), LayoutOrder = i })
			end
			LoadingShimmer1 = CreateElementFunction1(View, Config21, Elements2)
		else
			LoadingShimmer1 = nil
		end
		Data6.LoadingShimmer = LoadingShimmer1
		T1.ScrollContent = CreateElementFunction(ScrollView, Data5, Data6)
		Data4.ScrollWrapper = CreateElementFunction3(View, Config2, T1)
		Data4.FooterDivider = ReactModule.createElement(Divider, { LayoutOrder = 4, Size = UDim2.new(1, 0, 0, 1) })
		Data4.Footer = ReactModule.createElement(View, { tag = "size-full-2500 bg-surface-0", LayoutOrder = 5 }, {
			ActionBar = ReactModule.createElement(BuyActionBar, {
				priceLabel = {
					leftLabel = UseLocalizationResult.buyHeader,
					priceInRobux = tostring(p1.purchaseSummary.totalPrice)
				},
				purchaseButtonProps = {
					purchaseButtonText = if FFlagProfileInspectAvatarBuyAllModule then UseLocalizationResult.buyWholeLook else UseLocalizationResult.buyItems,
					onPurchase = p1.onBuyAll,
					isDisabled = p1.isLoading or p1.purchaseSummary.count == 0,
					variant = ButtonVariant.Emphasis
				}
			})
		})
		Data = {
			Scrim = Data.Scrim,
			SlideInRoot = ReactModule.createElement(View, { tag = "size-full", ZIndex = 2, ref = SlideIn.rootRef }, {
				Hero = ReactModule.createElement(View, {
					ZIndex = 1,
					Position = SlideIn.heroPosition,
					Size = SlideIn.heroSize
				}, {
					Spin = ReactModule.createElement(SpinnableAvatarViewportContainerModule, {
						height = p1.avatarViewportHeight,
						userId = tonumber(p1.profileId),
						userThumbnail = p1.avatarThumbnail,
						displayItems = p1.displayItems,
						onBuyItem = OnBuyItem,
						openItemDetails = p1.openItemDetails,
						scene = SlideIn.scene,
						isClosing = SlideIn.isClosing,
						controllerRef = p1.spinControllerRef,
						onSpinStarted = p1.onSpinStarted,
						onCalloutsShown = p1.onCalloutsShown
					}),
					BackButtonCircle = ReactModule.createElement(View, {
						tag = "radius-circle bg-over-media-0",
						ZIndex = 3,
						Size = UDim2.fromOffset(36, 36),
						Position = UDim2.fromOffset(12, 12),
						Visible = not SlideIn.isClosing
					}, {
						BackButton = ReactModule.createElement(IconButton, {
							testId = "InspectAvatarHeroBackButton",
							isCircular = true,
							icon = IconName.ChevronLargeLeft,
							size = IconSize.Small,
							variant = ButtonVariant.Utility,
							onActivated = p1.onClose,
							AnchorPoint = Vector2.new(0.5, 0.5),
							Position = UDim2.fromScale(0.5, 0.5)
						})
					})
				}),
				Panel = ReactModule.createElement(View, {
					tag = "col padding-x-xlarge radius-large bg-surface-0",
					ZIndex = 2,
					Position = SlideIn.panelPosition,
					Size = SlideIn.panelSize
				}, DashModule.join({
					Handle = ReactModule.createElement("Frame", {
						Size = UDim2.new(1, 0, 0, 20),
						BackgroundTransparency = 1,
						Active = true,
						LayoutOrder = 1,
						[ReactModule.Event.InputBegan] = SlideIn.onHandleInputBegan
					}, {
						Grabber = ReactModule.createElement(View, {
							tag = "position-center-center anchor-center-center radius-circle bg-shift-400",
							Size = UDim2.fromOffset(36, 4)
						})
					})
				}, Data4))
			})
		}
	end
	if FFlagSocialEnableProfileInspectAndBuyConsoleFocusNav then
		return ReactModule.createElement(AppFocusRoot, {
			isAutoFocusRoot = true,
			isIsolated = true,
			surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
			customEventHandlers = {
				[FocusNavigationEventNameEnum.NavigateBack] = { handler = UseMemoResult1 }
			}
		}, Data)
	else
		return ReactModule.createElement(View, { Size = UDim2.fromScale(1, 1) }, Data)
	end
end