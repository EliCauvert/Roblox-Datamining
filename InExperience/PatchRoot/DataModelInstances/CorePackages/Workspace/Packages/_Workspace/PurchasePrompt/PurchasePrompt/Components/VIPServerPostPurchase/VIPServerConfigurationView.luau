-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.3ms ]]

local Parent = script:FindFirstAncestor("PurchasePrompt").Parent
local ReactModule = require(Parent.React)
local GetFirstFocusableDescendantFunction = require(Parent.FocusNavigationUtils).getFirstFocusableDescendant
local FoundationModule = require(Parent.Foundation)
local View = FoundationModule.View
local Text = FoundationModule.Text
local Avatar = FoundationModule.Avatar
local Icon = FoundationModule.Icon
local Button = FoundationModule.Button
local TextInput = FoundationModule.TextInput
local SearchInput = FoundationModule.SearchInput
local Toggle = FoundationModule.Toggle
local Chip = FoundationModule.Chip
local Menu = FoundationModule.Menu
local ScrollView = FoundationModule.ScrollView
local UseTokensFunction = FoundationModule.Hooks.useTokens
local Sheet = FoundationModule.Sheet
local AvatarSize = FoundationModule.Enums.AvatarSize
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local FillBehavior = FoundationModule.Enums.FillBehavior
local IconName = FoundationModule.Enums.IconName
local IconSize = FoundationModule.Enums.IconSize
local InputFocusBehavior = FoundationModule.Enums.InputFocusBehavior
local InputSize = FoundationModule.Enums.InputSize
local SnapPoints = { 0.5, 0.9 }

local function renderPlayerRow(p1, p2, LayoutOrder)
	-- upvalues: ReactModule (copy), View (copy), Avatar (copy), AvatarSize (copy), Text (copy), Button (copy), IconName (copy), ButtonVariant (copy), InputSize (copy)
	return ReactModule.createElement(View, {
		tag = "row align-y-center gap-medium size-full-0 auto-y",
		LayoutOrder = LayoutOrder
	}, {
		Avatar = ReactModule.createElement(Avatar, {
			LayoutOrder = 1,
			userId = p2.userId,
			size = AvatarSize.Small
		}),
		Name = ReactModule.createElement(Text, {
			tag = "fill auto-xy text-body-medium text-align-x-left text-truncate-end content-default",
			LayoutOrder = 2,
			Text = p2.displayName
		}),
		AddButton = ReactModule.createElement(Button, {
			LayoutOrder = 3,
			testId = `--purchase-prompt-button-add-player-{p1.userId}`,
			text = p1.locales.add,
			icon = if p2.isAdded then IconName.Check else IconName.PlusLarge,
			variant = if p2.isAdded then ButtonVariant.SoftEmphasis else ButtonVariant.Standard,
			size = InputSize.Small,
			onActivated = p2.onToggleAdded
		})
	})
end

local function renderPlayerList(ViewProps)
	-- upvalues: renderPlayerRow (copy), ReactModule (copy), Text (copy)
	local T = {}
	
	for i, Player in ViewProps.players do
		T[`Player{Player.userId}`] = renderPlayerRow(ViewProps, Player, i)
	end
	if #ViewProps.players == 0 then
		T.Empty = ReactModule.createElement(Text, {
			tag = "auto-xy text-body-medium text-align-x-left content-muted",
			Text = ViewProps.locales.noOne
		})
	end
	T.MaxHeight = ReactModule.createElement("UISizeConstraint", { MaxSize = Vector2.new(math.huge, 180) })
	
	return T
end

local function renderAddedPlayerChips(ViewProps)
	-- upvalues: ReactModule (copy), Chip (copy), IconName (copy), View (copy)
	if #ViewProps.addedPlayers == 0 then
		return nil
	end
	local Elements = {}
	
	for LayoutOrder, AddedPlayer in ViewProps.addedPlayers do
		Elements[`Added{AddedPlayer.userId}`] = ReactModule.createElement(Chip, {
			testId = `--purchase-prompt-chip-added-player-{AddedPlayer.userId}`,
			text = AddedPlayer.displayName,
			leading = {
				type = "AvatarGroup",
				props = { avatars = { AddedPlayer.userId } }
			},
			trailing = IconName.X,
			onActivated = AddedPlayer.onRemove,
			LayoutOrder = LayoutOrder
		})
	end
	return ReactModule.createElement(View, {
		tag = "row wrap gap-small size-full-0 auto-y",
		LayoutOrder = 3
	}, Elements)
end

local function PeopleSearch(Frame)
	-- upvalues: ReactModule (copy), GetFirstFocusableDescendantFunction (copy), View (copy), SearchInput (copy), Menu (copy)
	local ViewProps = Frame.viewProps
	local UseRefResult = ReactModule.useRef(nil)
	local UseStateResult, UseStateResult2 = ReactModule.useState(0)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(nil)
	local SearchResults = ViewProps.searchResults
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: SearchResults (copy), UseStateResult2_1 (copy)
		local List = {}
		
		for i, SearchResult in SearchResults do
			table.insert(List, {
				id = SearchResult.userId,
				text = SearchResult.displayName,
				leading = { type = "Avatar", userId = SearchResult.userId },
				ref = if i == 1 then UseStateResult2_1 else nil
			})
		end
		return List
	end, { SearchResults })
	local UseResult = ReactModule.useCallback(function(UserId)
		-- upvalues: SearchResults (copy)
		for _, SearchResult in SearchResults do
			if SearchResult.userId == UserId then
				SearchResult.onSelected()
				break
			end
		end
	end, { SearchResults })
	local UseResult1 = ReactModule.useCallback(function(Frame)
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(Frame.AbsoluteSize.X)
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), GetFirstFocusableDescendantFunction (upval), UseStateResult1 (copy)
		local FirstFocusableDescendant = if UseRefResult.current then GetFirstFocusableDescendantFunction(UseRefResult.current) else nil
		
		if FirstFocusableDescendant == nil or UseStateResult1 == nil then
			return nil
		else
			FirstFocusableDescendant.NextSelectionDown = UseStateResult1
			UseStateResult1.NextSelectionUp = FirstFocusableDescendant
			
			return function()
				-- upvalues: FirstFocusableDescendant (copy), UseStateResult1 (copy)
				FirstFocusableDescendant.NextSelectionDown = nil
				UseStateResult1.NextSelectionUp = nil
			end
		end
	end, { UseStateResult1 })
	
	return ReactModule.createElement(View, {
		tag = "size-full-0 auto-y",
		ref = UseRefResult,
		onAbsoluteSizeChanged = UseResult1,
		LayoutOrder = Frame.LayoutOrder
	}, {
		Search = ReactModule.createElement(SearchInput, {
			testId = "--purchase-prompt-searchinput-people",
			text = ViewProps.searchText,
			placeholder = ViewProps.locales.searchPeople,
			onChanged = ViewProps.onSearchTextChanged,
			width = UDim.new(1, 0)
		}),
		Results = ReactModule.createElement(Menu, {
			testId = "--purchase-prompt-menu-search-results",
			maxHeight = 240,
			isOpen = ViewProps.isSearchMenuOpen,
			items = UseMemoResult,
			anchorRef = UseRefResult,
			width = UDim.new(0, UseStateResult),
			onPressedOutside = ViewProps.onSearchMenuDismissed,
			onActivated = UseResult
		})
	})
end

local function renderPrivateServerLink(ViewProps)
	-- upvalues: ReactModule (copy), View (copy), Text (copy), Button (copy), ButtonVariant (copy), InputSize (copy), TextInput (copy), InputFocusBehavior (copy), IconName (copy)
	return ReactModule.createElement(View, {
		tag = "col gap-small size-full-0 auto-y",
		LayoutOrder = 4
	}, {
		Header = ReactModule.createElement(View, {
			tag = "row align-y-center gap-medium size-full-0 auto-y",
			LayoutOrder = 1
		}, {
			Text = ReactModule.createElement(View, { tag = "col fill gap-xsmall auto-y", LayoutOrder = 1 }, {
				Heading = ReactModule.createElement(Text, {
					tag = "auto-xy text-title-large content-emphasis",
					LayoutOrder = 1,
					Text = ViewProps.locales.privateServerLink
				}),
				Description = ReactModule.createElement(Text, {
					tag = "auto-xy text-body-small content-muted",
					LayoutOrder = 2,
					Text = ViewProps.locales.anyoneWithThisLinkCanJoin
				})
			}),
			Generate = if ViewProps.link == nil then ReactModule.createElement(Button, {
				testId = "--purchase-prompt-button-generate-link",
				LayoutOrder = 2,
				text = ViewProps.locales.generate,
				variant = ButtonVariant.Standard,
				size = InputSize.Small,
				isLoading = ViewProps.isGeneratingLink,
				onActivated = ViewProps.onGenerateLink
			}) else nil
		}),
		Field = ReactModule.createElement(TextInput, {
			testId = "--purchase-prompt-textinput-link",
			label = "",
			LayoutOrder = 2,
			text = ViewProps.linkText,
			placeholder = ViewProps.locales.generateLinkPlaceholder,
			onChanged = ViewProps.onLinkTextChanged,
			isDisabled = ViewProps.link == nil,
			focusBehavior = InputFocusBehavior.Highlight,
			iconTrailing = if ViewProps.link then {
				name = if ViewProps.isLinkCopied then IconName.Check else IconName.TwoStackedSquares,
				onActivated = ViewProps.onCopyLink
			} else nil,
			width = UDim.new(1, 0)
		})
	})
end

return function(ViewProps)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), Sheet (copy), SnapPoints (copy), Text (copy), View (copy), Icon (copy), IconName (copy), IconSize (copy), TextInput (copy), PeopleSearch (copy), renderAddedPlayerChips (copy), ScrollView (copy), renderPlayerList (copy), Toggle (copy), renderPrivateServerLink (copy), Button (copy), ButtonVariant (copy), FillBehavior (copy)
	local UseTokensResult = UseTokensFunction()
	
	return ReactModule.createElement(Sheet.Root, {
		preferCenterSheet = true,
		testId = "VIPServerConfigurationView",
		onClose = ViewProps.onDismiss,
		snapPoints = SnapPoints,
		defaultSnapPointIndex = #SnapPoints,
		ref = ViewProps.focusRootRef
	}, {
		Header = ReactModule.createElement(Sheet.Header, {}, {
			Title = ReactModule.createElement(Text, {
				tag = "auto-xy text-heading-small text-align-x-left content-emphasis",
				Text = ViewProps.locales.title
			})
		}),
		Content = ReactModule.createElement(Sheet.Content, { LayoutOrder = 2 }, {
			Body = ReactModule.createElement(View, { tag = "col gap-large size-full-0 auto-y" }, {
				Purchased = ReactModule.createElement(View, {
					tag = "row align-y-center gap-small size-full-0 auto-y",
					LayoutOrder = 0
				}, {
					Icon = ReactModule.createElement(Icon, {
						LayoutOrder = 1,
						name = IconName.CircleCheck,
						size = IconSize.Small
					}),
					Text = ReactModule.createElement(Text, {
						testId = "--purchase-prompt-text-purchased",
						tag = "fill auto-y text-body-medium text-wrap text-align-x-left content-default",
						LayoutOrder = 2,
						Text = ViewProps.locales.purchased
					})
				}),
				ServerName = ReactModule.createElement(TextInput, {
					testId = "--purchase-prompt-textinput-server-name",
					LayoutOrder = 1,
					label = ViewProps.locales.serverName,
					text = ViewProps.serverName,
					onChanged = ViewProps.onServerNameChanged,
					width = UDim.new(1, 0)
				}),
				WhoCanJoin = ReactModule.createElement(View, {
					tag = "col gap-small size-full-0 auto-y",
					LayoutOrder = 2
				}, {
					Heading = ReactModule.createElement(Text, {
						tag = "auto-xy text-title-large content-emphasis",
						LayoutOrder = 1,
						Text = ViewProps.locales.whoCanJoin
					}),
					Search = ReactModule.createElement(PeopleSearch, { LayoutOrder = 2, viewProps = ViewProps }),
					AddedPlayers = renderAddedPlayerChips(ViewProps),
					InThisServer = ReactModule.createElement(Text, {
						tag = "auto-xy text-title-small content-default",
						LayoutOrder = 4,
						Text = ViewProps.locales.inThisServer
					}),
					PlayerList = ReactModule.createElement(ScrollView, {
						LayoutOrder = 5,
						Size = UDim2.fromScale(1, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
						layout = {
							FillDirection = Enum.FillDirection.Vertical,
							Padding = UDim.new(0, UseTokensResult.Gap.Small)
						},
						scroll = {
							ScrollingDirection = Enum.ScrollingDirection.Y,
							AutomaticSize = Enum.AutomaticSize.Y,
							AutomaticCanvasSize = Enum.AutomaticSize.Y,
							CanvasSize = UDim2.fromScale(0, 0)
						}
					}, (renderPlayerList(ViewProps)))
				}),
				FriendsAllowed = ReactModule.createElement(View, {
					tag = "row align-y-center gap-medium size-full-0 auto-y",
					LayoutOrder = 3
				}, {
					Text = ReactModule.createElement(View, { tag = "col fill gap-xxsmall auto-y", LayoutOrder = 1 }, {
						Label = ReactModule.createElement(Text, {
							tag = "auto-xy text-body-medium content-emphasis",
							LayoutOrder = 1,
							Text = ViewProps.locales.friendsAllowed
						}),
						Description = ReactModule.createElement(Text, {
							tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-muted",
							LayoutOrder = 2,
							Text = ViewProps.locales.friendsAllowedDescription
						})
					}),
					Toggle = ReactModule.createElement(Toggle, {
						testId = "--purchase-prompt-toggle-friends-allowed",
						label = "",
						LayoutOrder = 2,
						isChecked = ViewProps.friendsAllowed,
						onActivated = ViewProps.onFriendsAllowedChanged
					})
				}),
				PrivateServerLink = renderPrivateServerLink(ViewProps),
				Error = if ViewProps.hasError then ReactModule.createElement(Text, {
					testId = "--purchase-prompt-text-error",
					tag = "auto-xy text-body-medium content-system-alert",
					LayoutOrder = 5,
					Text = ViewProps.locales.somethingWentWrong
				}) else nil
			})
		}),
		Actions = ReactModule.createElement(Sheet.Actions, { LayoutOrder = 3 }, {
			Continue = ReactModule.createElement(Button, {
				testId = "--purchase-prompt-button-continue",
				text = ViewProps.locales["continue"],
				variant = ButtonVariant.Emphasis,
				fillBehavior = FillBehavior.Fill,
				onActivated = ViewProps.onSave,
				isLoading = ViewProps.isSaving
			})
		})
	})
end