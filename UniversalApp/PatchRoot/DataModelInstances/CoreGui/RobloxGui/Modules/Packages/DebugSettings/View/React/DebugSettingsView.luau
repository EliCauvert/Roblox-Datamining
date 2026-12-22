local Parent = script:FindFirstAncestor("DebugSettings").Parent
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseTextModule = require(Parent.Localization.View.React.useText)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedFoundationHooksReactModule (copy), UseTextModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseTokensResult = TypedFoundationHooksReactModule.useTokens()
	local LuaAppsNextDebugSettingsTheme = UseTextModule("LuaAppsNext.DebugSettings.Theme")
	local LuaAppsNextDebugSettingsColorMode = UseTextModule("LuaAppsNext.DebugSettings.ColorMode")
	local LuaAppsNextDebugSettingsImpressionsVisualizer = UseTextModule("LuaAppsNext.DebugSettings.ImpressionsVisualizer")
	local LuaAppsNextDebugSettingsPlusSubscriber = UseTextModule("LuaAppsNext.DebugSettings.PlusSubscriber")
	local LuaAppsNextDebugSettingsKidsAccount = UseTextModule("LuaAppsNext.DebugSettings.KidsAccount")
	local LuaAppsNextDebugSettingsRailExpand = UseTextModule("LuaAppsNext.DebugSettings.RailExpand")
	local LuaAppsNextDebugSettingsFloatingBar = UseTextModule("LuaAppsNext.DebugSettings.FloatingBar")
	local LuaAppsNextDebugSettingsContained = UseTextModule("LuaAppsNext.DebugSettings.Contained")
	local LuaAppsNextDebugSettingsLongNavNames = UseTextModule("LuaAppsNext.DebugSettings.LongNavNames")
	local LuaAppsNextDebugSettingsScrollAway = UseTextModule("LuaAppsNext.DebugSettings.ScrollAway")
	local LuaAppsNextDebugSettingsContentUnderInsets = UseTextModule("LuaAppsNext.DebugSettings.ContentUnderInsets")
	local FeatureAccessibilityHeadingPreferredTextSize = UseTextModule("Feature.Accessibility.Heading.PreferredTextSize")
	local FeatureAccessibilityDescriptionPreferredTextSize = UseTextModule("Feature.Accessibility.Description.PreferredTextSize")
	local FeatureAccessibilityPreferredTextSizeDefault = UseTextModule("Feature.Accessibility.PreferredTextSize.Default")
	local FeatureAccessibilityPreferredTextSizeLargest = UseTextModule("Feature.Accessibility.PreferredTextSize.Largest")
	local CoreScriptsInGameMenuGameSettingsUIScaleMode = UseTextModule("CoreScripts.InGameMenu.GameSettings.UIScaleMode")
	local FeatureAccessibilityDescriptionUIScaleMode = UseTextModule("Feature.Accessibility.Description.UIScaleMode")
	local FeatureAccessibilityHeadingUIScale = UseTextModule("Feature.Accessibility.Heading.UIScale")
	local FeatureAccessibilityDescriptionUIScaleV2 = UseTextModule("Feature.Accessibility.Description.UIScaleV2")
	local Element = TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-small",
		LayoutOrder = 2
	}, {
		Label = TypedReactModule.createElement(FoundationModule.Text, {
			tag = "auto-xy text-title-medium content-emphasis",
			LayoutOrder = 1,
			Text = LuaAppsNextDebugSettingsColorMode
		}),
		Choices = TypedReactModule.createElement(FoundationModule.View, { tag = "size-full-1000", LayoutOrder = 2 }, {
			Control = TypedReactModule.createElement(FoundationModule.SegmentedControl, {
				testId = "--debug-settings--color-mode",
				segments = UseViewModelModuleResult(ViewModel.colorModeSegments),
				value = UseViewModelModuleResult(ViewModel.colorModeChoice),
				onActivated = function(p2)
					-- upvalues: ViewModel (copy)
					local Text = tostring(p2)
					
					if Text == "Light" or Text == "Dark" or Text == "System" then
						ViewModel.onSelectColorMode(Text)
					end
				end
			})
		})
	})
	local Elements = {}
	
	if UseViewModelModuleResult(ViewModel.isNavBarAvailable) then
		Elements.RailExpand = TypedReactModule.createElement(FoundationModule.Toggle, {
			testId = "--debug-settings--rail-expand",
			LayoutOrder = 4,
			label = LuaAppsNextDebugSettingsRailExpand,
			isChecked = UseViewModelModuleResult(ViewModel.isRailExpandEnabled),
			onActivated = ViewModel.onToggleRailExpand
		})
		Elements.LongNavNames = TypedReactModule.createElement(FoundationModule.Toggle, {
			testId = "--debug-settings--long-nav-names",
			LayoutOrder = 5,
			label = LuaAppsNextDebugSettingsLongNavNames,
			isChecked = UseViewModelModuleResult(ViewModel.isLongNavNamesEnabled),
			onActivated = ViewModel.onToggleLongNavNames
		})
		Elements.FloatingBar = TypedReactModule.createElement(FoundationModule.Toggle, {
			testId = "--debug-settings--floating-bar",
			LayoutOrder = 6,
			label = LuaAppsNextDebugSettingsFloatingBar,
			isChecked = UseViewModelModuleResult(ViewModel.isFloatingBarEnabled),
			onActivated = ViewModel.onToggleFloatingBar
		})
		Elements.Contained = TypedReactModule.createElement(FoundationModule.Toggle, {
			testId = "--debug-settings--contained",
			LayoutOrder = 7,
			label = LuaAppsNextDebugSettingsContained,
			isChecked = UseViewModelModuleResult(ViewModel.isContainedEnabled),
			onActivated = ViewModel.onToggleContained
		})
		Elements["ScrollAway_" .. UseViewModelModuleResult(ViewModel.scrollAwayInstanceKey)] = TypedReactModule.createElement(FoundationModule.Dropdown.Root, {
			testId = "--debug-settings--scroll-away",
			LayoutOrder = 8,
			label = LuaAppsNextDebugSettingsScrollAway,
			items = UseViewModelModuleResult(ViewModel.scrollAwayItems),
			value = UseViewModelModuleResult(ViewModel.scrollAwayChoice),
			onItemChanged = function(p2)
				-- upvalues: ViewModel (copy)
				local Text = tostring(p2)
				
				if Text == "default" or Text == "on" or Text == "off" then
					ViewModel.onSelectScrollAway(Text)
				end
			end,
			width = UDim.new(1, 0),
			maxHeight = UseViewModelModuleResult(ViewModel.scrollAwayMaxHeight),
			scrollingFrameRef = ViewModel.onScrollAwayMenuScroller,
			ref = ViewModel.onScrollAwayRef
		})
	end
	local Element1 = TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-small",
		LayoutOrder = 10
	}, {
		Heading = TypedReactModule.createElement(FoundationModule.Text, {
			tag = "auto-xy text-title-medium content-emphasis",
			LayoutOrder = 1,
			Text = FeatureAccessibilityHeadingPreferredTextSize
		}),
		Description = TypedReactModule.createElement(FoundationModule.Text, {
			tag = "auto-y size-full-0 text-wrap text-body-small content-muted text-align-x-left",
			LayoutOrder = 2,
			Text = FeatureAccessibilityDescriptionPreferredTextSize
		}),
		SliderRow = TypedReactModule.createElement(FoundationModule.View, {
			tag = "size-full-0 auto-y",
			LayoutOrder = 3,
			padding = Vector2.new(UseTokensResult.Size.Size_600 / 2, 0)
		}, {
			Slider = TypedReactModule.createElement(FoundationModule.Slider, {
				step = 1,
				testId = "--debug-settings--text-size",
				range = NumberRange.new(0, 3),
				value = UseViewModelModuleResult(ViewModel.preferredTextSizeValue),
				onValueChanged = ViewModel.onSelectPreferredTextSize,
				ref = ViewModel.onTextSizeRef,
				onDragStarted = ViewModel.onTextSizeDragStarted,
				onDragEnded = ViewModel.onTextSizeDragEnded,
				size = FoundationModule.Enums.InputSize.Large,
				variant = FoundationModule.Enums.SliderVariant.Standard,
				knobVisibility = FoundationModule.Enums.Visibility.Always
			})
		}),
		Ends = TypedReactModule.createElement(FoundationModule.View, { tag = "size-full-0 auto-y row", LayoutOrder = 4 }, {
			Default = TypedReactModule.createElement(FoundationModule.Text, {
				tag = "fill auto-y text-body-small content-muted text-align-x-left text-truncate-end",
				LayoutOrder = 1,
				Text = FeatureAccessibilityPreferredTextSizeDefault
			}),
			Largest = TypedReactModule.createElement(FoundationModule.Text, {
				tag = "fill auto-y text-body-small content-muted text-align-x-right text-truncate-end",
				LayoutOrder = 2,
				Text = FeatureAccessibilityPreferredTextSizeLargest
			})
		})
	})
	local Elements1 = {}
	
	if UseViewModelModuleResult(ViewModel.isUIScaleAvailable) then
		Elements1.UIScaleMode = TypedReactModule.createElement(FoundationModule.View, {
			tag = "size-full-0 auto-y col gap-small",
			LayoutOrder = 13
		}, {
			Heading = TypedReactModule.createElement(FoundationModule.Text, {
				tag = "auto-xy text-title-medium content-emphasis",
				LayoutOrder = 1,
				Text = CoreScriptsInGameMenuGameSettingsUIScaleMode
			}),
			Description = TypedReactModule.createElement(FoundationModule.Text, {
				tag = "auto-y size-full-0 text-wrap text-body-small content-muted text-align-x-left",
				LayoutOrder = 2,
				Text = FeatureAccessibilityDescriptionUIScaleMode
			}),
			Choices = TypedReactModule.createElement(FoundationModule.View, { tag = "size-full-1000", LayoutOrder = 3 }, {
				Control = TypedReactModule.createElement(FoundationModule.SegmentedControl, {
					testId = "--debug-settings--ui-scale-mode",
					segments = UseViewModelModuleResult(ViewModel.uiScaleModeSegments),
					value = UseViewModelModuleResult(ViewModel.uiScaleMode),
					onActivated = function(p2)
						-- upvalues: ViewModel (copy)
						local Text = tostring(p2)
						
						if Text == "Auto" or Text == "Manual" then
							ViewModel.onSelectUIScaleMode(Text)
						end
					end
				})
			})
		})
		
		if UseViewModelModuleResult(ViewModel.uiScaleMode) == "Manual" then
			Elements1.UIScaleDescription = TypedReactModule.createElement(FoundationModule.Text, {
				tag = "auto-y size-full-0 text-wrap text-body-small content-muted text-align-x-left",
				LayoutOrder = 14,
				Text = FeatureAccessibilityDescriptionUIScaleV2
			})
			Elements1["UIScale_" .. UseViewModelModuleResult(ViewModel.uiScaleInstanceKey)] = TypedReactModule.createElement(FoundationModule.Dropdown.Root, {
				testId = "--debug-settings--ui-scale",
				LayoutOrder = 15,
				label = FeatureAccessibilityHeadingUIScale,
				items = UseViewModelModuleResult(ViewModel.uiScaleItems),
				value = UseViewModelModuleResult(ViewModel.uiScaleSelectedId),
				onItemChanged = function(p2)
					-- upvalues: ViewModel (copy)
					ViewModel.onSelectUIScaleOption((tostring(p2)))
				end,
				width = UDim.new(1, 0),
				maxHeight = UseViewModelModuleResult(ViewModel.uiScaleMaxHeight),
				scrollingFrameRef = ViewModel.onUIScaleMenuScroller,
				ref = ViewModel.onUIScaleRef
			})
		end
	end
	local config = {
		TextSize = Element1,
		["Theme_" .. UseViewModelModuleResult(ViewModel.themeInstanceKey)] = TypedReactModule.createElement(FoundationModule.Dropdown.Root, {
			testId = "--debug-settings--theme",
			LayoutOrder = 1,
			label = LuaAppsNextDebugSettingsTheme,
			items = UseViewModelModuleResult(ViewModel.themeItems),
			value = UseViewModelModuleResult(ViewModel.selectedTheme),
			onItemChanged = function(p2)
				-- upvalues: ViewModel (copy)
				ViewModel.onSelectTheme((tostring(p2)))
			end,
			width = UDim.new(1, 0),
			maxHeight = UseViewModelModuleResult(ViewModel.themeMaxHeight),
			scrollingFrameRef = ViewModel.onThemeMenuScroller,
			ref = ViewModel.onThemeRef
		}),
		ColorMode = Element,
		ImpressionsVisualizer = TypedReactModule.createElement(FoundationModule.Toggle, {
			testId = "--debug-settings--impressions-visualizer",
			LayoutOrder = 3,
			label = LuaAppsNextDebugSettingsImpressionsVisualizer,
			isChecked = UseViewModelModuleResult(ViewModel.isImpressionsVisualizerEnabled),
			onActivated = ViewModel.onToggleImpressionsVisualizer
		}),
		PlusSubscriber = TypedReactModule.createElement(FoundationModule.Toggle, {
			testId = "--debug-settings--plus-subscriber",
			LayoutOrder = 11,
			label = LuaAppsNextDebugSettingsPlusSubscriber,
			isChecked = UseViewModelModuleResult(ViewModel.isPlusSubscriberOverride),
			onActivated = ViewModel.onTogglePlusSubscriber
		}),
		ContentUnderInsets = TypedReactModule.createElement(FoundationModule.Toggle, {
			testId = "--debug-settings--content-under-insets",
			LayoutOrder = 9,
			label = LuaAppsNextDebugSettingsContentUnderInsets,
			isChecked = UseViewModelModuleResult(ViewModel.isContentUnderInsetsEnabled),
			onActivated = ViewModel.onToggleContentUnderInsets
		}),
		KidsAccount = TypedReactModule.createElement(FoundationModule.Toggle, {
			testId = "--debug-settings--kids-account",
			LayoutOrder = 12,
			label = LuaAppsNextDebugSettingsKidsAccount,
			isChecked = UseViewModelModuleResult(ViewModel.isKidsAccountOverride),
			onActivated = ViewModel.onToggleKidsAccount
		})
	}
	
	for i, element in Elements do
		config[i] = element
	end
	for i1, value in Elements1 do
		config[i1] = value
	end
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-xlarge padding-xlarge data-testid=DebugSettingsView"
	}, config)
end