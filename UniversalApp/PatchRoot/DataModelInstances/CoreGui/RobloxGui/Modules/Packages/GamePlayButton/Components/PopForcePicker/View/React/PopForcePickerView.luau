local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local _ = script:FindFirstAncestor("Components")
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactResult = require(Parent.TetheredPopover.Components.TetheredPopover).react()
local PopForcePickerModelModule = require(script:FindFirstAncestor("PopForcePicker").ViewModel.PopForcePickerModel)
local MemoByIdentityModule = require(Parent.DesignTokens.memoByIdentity)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local UseTokensFunction = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact).useTokens
local View = FoundationModule.View
local Text = FoundationModule.Text
local Icon = FoundationModule.Icon
local IconName = FoundationModule.Enums.IconName
local config = { Transparency = 0, Color3 = Color3.fromRGB(66, 49, 17) }
local config1 = { Transparency = 0, Color3 = Color3.fromRGB(255, 222, 128) }
local _Color3 = Color3.fromRGB(255, 205, 77)
local Selection = { Selectable = true }
local Callback = MemoByIdentityModule(function(p1)
	-- upvalues: _Color3 (copy)
	return {
		Transparency = 0,
		Color = _Color3,
		Thickness = p1.Stroke.Standard
	}
end)
local Callback1 = MemoByIdentityModule(function(p1)
	return {
		Transparency = 1,
		Color = p1.Color.Stroke.Default.Color3,
		Thickness = p1.Stroke.Standard
	}
end)
local Callback2 = MemoByIdentityModule(function(p1)
	-- upvalues: FoundationModule (copy)
	return {
		hasArrow = false,
		side = {
			position = FoundationModule.Enums.PopoverSide.Bottom,
			offset = p1.Padding.Small
		},
		align = FoundationModule.Enums.PopoverAlign.End,
		backgroundStyle = { Transparency = 1, Color3 = Color3.new() }
	}
end)

local function PickerRow(Frame)
	-- upvalues: TypedReactModule (copy), View (copy), Selection (copy), config (copy), Callback (copy), Callback1 (copy), Icon (copy), IconName (copy), config1 (copy), Text (copy)
	return TypedReactModule.createElement(View, {
		tag = "row align-y-center gap-small size-full-0 auto-y padding-small radius-small",
		LayoutOrder = Frame.LayoutOrder,
		testId = Frame.testId,
		onActivated = Frame.onActivated,
		selection = Selection,
		backgroundStyle = if Frame.isSelected then config else Frame.tokens.Color.Surface.Surface_100,
		stroke = if Frame.isSelected then Callback(Frame.tokens) else Callback1(Frame.tokens)
	}, {
		Choice = TypedReactModule.createElement(Icon, {
			LayoutOrder = 1,
			name = IconName.Check,
			size = Frame.tokens.Size.Size_400,
			style = if Frame.isSelected then config1 else { Transparency = 1 },
			testId = Frame.testId .. "-check"
		}),
		Location = TypedReactModule.createElement(View, {
			LayoutOrder = 2,
			tag = "col fill gap-xxsmall size-0-0 auto-y"
		}, {
			Name = TypedReactModule.createElement(Text, {
				LayoutOrder = 1,
				tag = "size-full-0 auto-y text-label-medium text-wrap",
				Text = Frame.name,
				textStyle = if Frame.isSelected then config1 else Frame.tokens.Color.Content.Emphasis
			}),
			Detail = TypedReactModule.createElement(Text, {
				LayoutOrder = 2,
				tag = "size-full-0 auto-y text-body-small text-wrap content-muted",
				Text = Frame.detail
			})
		}),
		Ping = if Frame.ping then TypedReactModule.createElement(Text, {
			LayoutOrder = 3,
			tag = "auto-xy text-label-small",
			Text = Frame.ping,
			textStyle = Frame.pingStyle
		}) else nil
	})
end

return function(p1)
	-- upvalues: UseViewModelModule (copy), UseTokensFunction (copy), PopForcePickerModelModule (copy), TypedReactModule (copy), View (copy), config (copy), _Color3 (copy), Text (copy), config1 (copy), Icon (copy), IconName (copy), PickerRow (copy), FoundationModule (copy), ReactResult (copy), Callback2 (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.isSupported)
	local UseViewModelModuleResultResult1 = UseViewModelModuleResult(ViewModel.forcedPop)
	local UseViewModelModuleResultResult2 = UseViewModelModuleResult(ViewModel.viewportSize)
	local UseViewModelModuleResultResult3 = UseViewModelModuleResult(ViewModel.rows)
	local YOffset = UseViewModelModuleResult(ViewModel.maxHeight)
	local UseViewModelModuleResultResult4 = UseViewModelModuleResult(ViewModel.hasMore)
	local UseViewModelModuleResultResult5 = UseViewModelModuleResult(ViewModel.shouldShowAll)
	local UseViewModelModuleResultResult6 = UseViewModelModuleResult(ViewModel.errorText)
	local UseViewModelModuleResultResult7 = UseViewModelModuleResult(ViewModel.popover)
	local UseTokensResult = UseTokensFunction()
	
	if UseViewModelModuleResultResult then
		local IsNotUseViewModelModuleResultResultMatch = UseViewModelModuleResultResult1 ~= ""
		local DisplayCode = PopForcePickerModelModule.getDisplayCode(UseViewModelModuleResultResult1)
		local Smallest = math.min(UseTokensResult.Size.Size_1200 * 7, (math.max(1, UseViewModelModuleResultResult2.X - UseTokensResult.Margin.Medium * 2)))
		
		return TypedReactModule.createElement(ReactResult, {
			viewModel = UseViewModelModuleResultResult7,
			renderAnchor = function(OnActivated, _)
				-- upvalues: TypedReactModule (upval), View (upval), IsNotUseViewModelModuleResultResultMatch (copy), config (upval), UseTokensResult (copy), _Color3 (upval), Text (upval), DisplayCode (copy), config1 (upval), Icon (upval), IconName (upval)
				return TypedReactModule.createElement(View, {
					testId = "pop-force-picker",
					tag = "row align-y-center gap-xsmall auto-xy padding-small radius-small",
					onActivated = OnActivated,
					selection = { Selectable = true },
					backgroundStyle = if IsNotUseViewModelModuleResultResultMatch then config else UseTokensResult.Color.Surface.Surface_200,
					stroke = {
						Color = if IsNotUseViewModelModuleResultResultMatch then _Color3 else UseTokensResult.Color.Stroke.Default.Color3,
						Transparency = if IsNotUseViewModelModuleResultResultMatch then 0 else UseTokensResult.Color.Stroke.Default.Transparency,
						Thickness = UseTokensResult.Stroke.Standard
					}
				}, {
					Label = TypedReactModule.createElement(Text, {
						LayoutOrder = 1,
						tag = "auto-xy shrink text-truncate-end text-label-small",
						Text = if IsNotUseViewModelModuleResultResultMatch then DisplayCode else "Server: Auto",
						textStyle = if IsNotUseViewModelModuleResultResultMatch then config1 else UseTokensResult.Color.Content.Emphasis
					}),
					Chevron = TypedReactModule.createElement(Icon, {
						LayoutOrder = 2,
						name = IconName.ChevronSmallDown,
						size = UseTokensResult.Size.Size_400,
						style = if IsNotUseViewModelModuleResultResultMatch then config1 else UseTokensResult.Color.Content.Emphasis
					})
				})
			end,
			renderContent = function(Callback)
				-- upvalues: ViewModel (copy), TypedReactModule (upval), PickerRow (upval), IsNotUseViewModelModuleResultResultMatch (copy), UseTokensResult (copy), UseViewModelModuleResultResult3 (copy), PopForcePickerModelModule (upval), UseViewModelModuleResultResult1 (copy), View (upval), Smallest (copy), YOffset (copy), FoundationModule (upval), Text (upval), UseViewModelModuleResultResult4 (copy), UseViewModelModuleResultResult5 (copy), UseViewModelModuleResultResult6 (copy)
				local function _(p2)
					-- upvalues: ViewModel (upval), Callback (copy)
					if ViewModel.onSelect(p2) then
						Callback()
					end
				end
				
				local config = {
					Auto = TypedReactModule.createElement(PickerRow, {
						LayoutOrder = 0,
						name = "Automatic matchmaking",
						detail = "Let Roblox choose a server",
						testId = "pop-picker-auto",
						isSelected = not IsNotUseViewModelModuleResultResultMatch,
						tokens = UseTokensResult,
						onActivated = function()
							-- upvalues: ViewModel (upval), Callback (copy)
							if ViewModel.onSelect("") then
								Callback()
							end
						end
					})
				}
				
				for LayoutOrder, value in UseViewModelModuleResultResult3 do
					config[value.popCode] = TypedReactModule.createElement(PickerRow, {
						LayoutOrder = LayoutOrder,
						name = PopForcePickerModelModule.getLocationName(value.popCode),
						detail = PopForcePickerModelModule.getDisplayCode(value.popCode),
						ping = PopForcePickerModelModule.formatPing(value.rttMs),
						pingStyle = if value.rttMs == nil then UseTokensResult.Color.Content.Muted elseif value.rttMs < 80 then UseTokensResult.Color.System.Success elseif value.rttMs < 160 then UseTokensResult.Color.System.Warning else UseTokensResult.Color.System.Alert,
						isSelected = value.popCode == UseViewModelModuleResultResult1,
						tokens = UseTokensResult,
						testId = "pop-picker-row-" .. value.popCode,
						onActivated = function()
							-- upvalues: value (copy), ViewModel (upval), Callback (copy)
							if ViewModel.onSelect(value.popCode) then
								Callback()
							end
						end
					})
				end
				return TypedReactModule.createElement(View, { tag = "col", Size = UDim2.fromOffset(Smallest, YOffset) }, {
					Menu = TypedReactModule.createElement(FoundationModule.ScrollView, {
						testId = "pop-picker-menu",
						tag = "shrink",
						Size = UDim2.new(1, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
						backgroundStyle = UseTokensResult.Color.Surface.Surface_200,
						radius = FoundationModule.Enums.Radius.Medium,
						scroll = {
							AutomaticSize = Enum.AutomaticSize.Y,
							CanvasSize = UDim2.fromOffset(0, 0),
							AutomaticCanvasSize = Enum.AutomaticSize.Y,
							ScrollingDirection = Enum.ScrollingDirection.Y
						}
					}, {
						Panel = TypedReactModule.createElement(View, { tag = "col gap-small size-full-0 auto-y padding-medium" }, {
							Title = TypedReactModule.createElement(Text, {
								LayoutOrder = 1,
								Text = "Choose your server location",
								tag = "size-full-0 auto-y text-label-large text-wrap content-emphasis"
							}),
							Subtitle = TypedReactModule.createElement(Text, {
								LayoutOrder = 2,
								Text = "Server ping · lowest first",
								tag = "size-full-0 auto-y text-body-small text-wrap content-muted"
							}),
							Rows = TypedReactModule.createElement(View, {
								LayoutOrder = 3,
								tag = "col gap-small size-full-0 auto-y",
								padding = UDim.new(0, UseTokensResult.Stroke.Standard)
							}, config),
							More = if UseViewModelModuleResultResult4 then TypedReactModule.createElement(FoundationModule.Button, {
								LayoutOrder = 4,
								testId = "pop-picker-show-all",
								text = if UseViewModelModuleResultResult5 then "Show closest five" else "Show all locations",
								variant = FoundationModule.Enums.ButtonVariant.Utility,
								size = FoundationModule.Enums.InputSize.Small,
								onActivated = ViewModel.onToggleShowAll
							}) else nil,
							Empty = if #UseViewModelModuleResultResult3 == 0 then TypedReactModule.createElement(Text, {
								LayoutOrder = 5,
								Text = "No server ping samples yet. Reopen to refresh.",
								tag = "size-full-0 auto-y text-body-small text-wrap content-muted"
							}) else nil,
							Error = if UseViewModelModuleResultResult6 then TypedReactModule.createElement(Text, {
								LayoutOrder = 6,
								tag = "size-full-0 auto-y text-body-small text-wrap content-alert",
								Text = UseViewModelModuleResultResult6
							}) else nil,
							Hint = TypedReactModule.createElement(Text, {
								LayoutOrder = 7,
								Text = "Applies to all experiences until you choose Auto or restart Roblox.",
								tag = "size-full-0 auto-y text-body-small text-wrap content-muted"
							})
						})
					})
				})
			end,
			contentProps = Callback2(UseTokensResult)
		})
	else
		return nil
	end
end