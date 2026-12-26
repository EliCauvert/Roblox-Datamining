-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.6ms ]]

local MusicPicker = script:FindFirstAncestor("MusicPicker")
local Parent = MusicPicker.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local Icon = FoundationModule.Icon
local IconButton = FoundationModule.IconButton
local Text = FoundationModule.Text
local View = FoundationModule.View
local UseStyleTagsFunction = FoundationModule.Hooks.useStyleTags
local UseTokensFunction = FoundationModule.Hooks.useTokens
local MusicPickerListModule = require(MusicPicker.Components.MusicPickerList)
local MusicPickerTabStripModule = require(MusicPicker.Components.MusicPickerTabStrip)
local _ = require(MusicPicker.Types.MusicPickerTypes)
local MagnifyingGlass = BuilderIconsModule.Icon.MagnifyingGlass
local X = BuilderIconsModule.Icon.X

local function findActiveTab(Entry, Id)
	for _, Value in Entry do
		if Value.id == Id then
			return Value
		end
	end
	return if #Entry > 0 then Entry[1] else nil
end

return function(p1)
	-- upvalues: UseTokensFunction (copy), UseStyleTagsFunction (copy), ReactModule (copy), MusicPickerListModule (copy), MusicPickerTabStripModule (copy), View (copy), FoundationModule (copy), Text (copy), IconButton (copy), X (copy), Icon (copy), MagnifyingGlass (copy)
	local UseTokensResult = UseTokensFunction()
	local FillSize0FullTextBodyLargeTextAlignXLeftTextAlignYCenterTextNoWrapClipGuiObjectDefaults = UseStyleTagsFunction("fill size-0-full text-body-large text-align-x-left text-align-y-center text-no-wrap clip gui-object-defaults")
	local Emphasis = UseTokensResult.Color.Content.Emphasis
	local Element = nil
	local SafeAreaInsets = nil
	
	if p1.mode == "search" then
		Element = ReactModule.createElement(MusicPickerListModule, {
			LayoutOrder = 1,
			content = p1.searchContent,
			onSelect = p1.onSelect
		})
	else
		local Tabs = p1.tabs
		local ActiveTabId = p1.activeTabId
		local Tab1 = nil
		local T = nil
		
		for _, Tab in Tabs do
			if Tab.id == ActiveTabId then
				Tab1 = Tab
				T = {}
				
				if p1.showTabs ~= false then
					T.TabStrip = ReactModule.createElement(MusicPickerTabStripModule, {
						LayoutOrder = 1,
						tabs = p1.tabs,
						activeTabId = p1.activeTabId,
						onTabSelected = p1.onTabSelected
					})
				end
				if Tab1 ~= nil then
					T.Content = ReactModule.createElement(MusicPickerListModule, {
						LayoutOrder = 2,
						content = Tab1.content,
						onSelect = p1.onSelect
					})
				end
				Element = ReactModule.createElement(ReactModule.Fragment, nil, T)
				SafeAreaInsets = p1.safeAreaInsets
				
				return ReactModule.createElement(View, {
					tag = "col align-x-center align-y-top gap-small position-bottom-center anchor-bottom-center size-full-0 radius-medium bg-surface-100",
					ZIndex = 5,
					onActivated = function() end,
					Size = UDim2.fromScale(1, 2 / 3),
					stateLayer = {
						affordance = FoundationModule.Enums.StateLayerAffordance.None
					},
					padding = {
						top = UDim.new(0, UseTokensResult.Padding.Medium),
						left = UDim.new(0, (math.max(if SafeAreaInsets == nil then 0 else SafeAreaInsets.left, UseTokensResult.Padding.XLarge))),
						right = UDim.new(0, (math.max(if SafeAreaInsets == nil then 0 else SafeAreaInsets.right, UseTokensResult.Padding.XLarge)))
					}
				}, {
					DragHandle = ReactModule.createElement(View, {
						LayoutOrder = 1,
						tag = "radius-circle bg-surface-300",
						Size = UDim2.fromOffset(32, 4)
					}),
					ModalHeaderBar = ReactModule.createElement(View, {
						LayoutOrder = 2,
						tag = "row flex-x-between align-x-center align-y-center size-full-0 auto-y"
					}, {
						Title = ReactModule.createElement(Text, {
							LayoutOrder = 1,
							tag = "auto-xy text-heading-small text-align-x-left text-align-y-top text-truncate-end content-emphasis",
							Text = p1.titleText
						}),
						CloseButton = ReactModule.createElement(IconButton, {
							LayoutOrder = 2,
							icon = X,
							onActivated = p1.onClose,
							size = FoundationModule.Enums.IconSize.Small,
							variant = FoundationModule.Enums.ButtonVariant.Utility
						})
					}),
					SearchBar = ReactModule.createElement(View, {
						LayoutOrder = 3,
						tag = "row align-y-center gap-large size-full-1000 padding-x-medium stroke-standard stroke-emphasis",
						cornerRadius = UDim.new(0.5, 0)
					}, {
						SearchIcon = ReactModule.createElement(Icon, {
							name = MagnifyingGlass,
							size = FoundationModule.Enums.IconSize.Medium,
							style = Emphasis
						}),
						Input = ReactModule.createElement("TextBox", {
							BackgroundTransparency = 1,
							BorderSizePixel = 0,
							ClearTextOnFocus = false,
							MultiLine = false,
							PlaceholderColor3 = Emphasis.Color3,
							PlaceholderText = p1.searchPlaceholder,
							Text = p1.searchText,
							TextColor3 = Emphasis.Color3,
							TextTransparency = Emphasis.Transparency,
							[ReactModule.Tag] = FillSize0FullTextBodyLargeTextAlignXLeftTextAlignYCenterTextNoWrapClipGuiObjectDefaults,
							[ReactModule.Change.Text] = function(p2)
								-- upvalues: p1 (copy)
								p1.onSearchChanged(p2.Text)
							end,
							[ReactModule.Event.FocusLost] = function(_, p2)
								-- upvalues: p1 (copy)
								if p2 then
									p1.onSubmitSearch()
								end
							end
						})
					}),
					Body = ReactModule.createElement(View, {
						LayoutOrder = 4,
						tag = "col align-x-center align-y-top gap-xsmall size-full",
						flexItem = { FlexMode = Enum.UIFlexMode.Shrink }
					}, Element)
				})
			end
		end
		Tab1 = if #Tabs > 0 then Tabs[1] else nil
		T = {}
		
		if p1.showTabs ~= false then
			T.TabStrip = ReactModule.createElement(MusicPickerTabStripModule, {
				LayoutOrder = 1,
				tabs = p1.tabs,
				activeTabId = p1.activeTabId,
				onTabSelected = p1.onTabSelected
			})
		end
		if Tab1 ~= nil then
			T.Content = ReactModule.createElement(MusicPickerListModule, {
				LayoutOrder = 2,
				content = Tab1.content,
				onSelect = p1.onSelect
			})
		end
		Element = ReactModule.createElement(ReactModule.Fragment, nil, T)
	end
	SafeAreaInsets = p1.safeAreaInsets
	
	return ReactModule.createElement(View, {
		tag = "col align-x-center align-y-top gap-small position-bottom-center anchor-bottom-center size-full-0 radius-medium bg-surface-100",
		ZIndex = 5,
		onActivated = function() end,
		Size = UDim2.fromScale(1, 2 / 3),
		stateLayer = {
			affordance = FoundationModule.Enums.StateLayerAffordance.None
		},
		padding = {
			top = UDim.new(0, UseTokensResult.Padding.Medium),
			left = UDim.new(0, (math.max(if SafeAreaInsets == nil then 0 else SafeAreaInsets.left, UseTokensResult.Padding.XLarge))),
			right = UDim.new(0, (math.max(if SafeAreaInsets == nil then 0 else SafeAreaInsets.right, UseTokensResult.Padding.XLarge)))
		}
	}, {
		DragHandle = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = "radius-circle bg-surface-300",
			Size = UDim2.fromOffset(32, 4)
		}),
		ModalHeaderBar = ReactModule.createElement(View, {
			LayoutOrder = 2,
			tag = "row flex-x-between align-x-center align-y-center size-full-0 auto-y"
		}, {
			Title = ReactModule.createElement(Text, {
				LayoutOrder = 1,
				tag = "auto-xy text-heading-small text-align-x-left text-align-y-top text-truncate-end content-emphasis",
				Text = p1.titleText
			}),
			CloseButton = ReactModule.createElement(IconButton, {
				LayoutOrder = 2,
				icon = X,
				onActivated = p1.onClose,
				size = FoundationModule.Enums.IconSize.Small,
				variant = FoundationModule.Enums.ButtonVariant.Utility
			})
		}),
		SearchBar = ReactModule.createElement(View, {
			LayoutOrder = 3,
			tag = "row align-y-center gap-large size-full-1000 padding-x-medium stroke-standard stroke-emphasis",
			cornerRadius = UDim.new(0.5, 0)
		}, {
			SearchIcon = ReactModule.createElement(Icon, {
				name = MagnifyingGlass,
				size = FoundationModule.Enums.IconSize.Medium,
				style = Emphasis
			}),
			Input = ReactModule.createElement("TextBox", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ClearTextOnFocus = false,
				MultiLine = false,
				PlaceholderColor3 = Emphasis.Color3,
				PlaceholderText = p1.searchPlaceholder,
				Text = p1.searchText,
				TextColor3 = Emphasis.Color3,
				TextTransparency = Emphasis.Transparency,
				[ReactModule.Tag] = FillSize0FullTextBodyLargeTextAlignXLeftTextAlignYCenterTextNoWrapClipGuiObjectDefaults,
				[ReactModule.Change.Text] = function(p2)
					-- upvalues: p1 (copy)
					p1.onSearchChanged(p2.Text)
				end,
				[ReactModule.Event.FocusLost] = function(_, p2)
					-- upvalues: p1 (copy)
					if p2 then
						p1.onSubmitSearch()
					end
				end
			})
		}),
		Body = ReactModule.createElement(View, {
			LayoutOrder = 4,
			tag = "col align-x-center align-y-top gap-xsmall size-full",
			flexItem = { FlexMode = Enum.UIFlexMode.Shrink }
		}, Element)
	})
end