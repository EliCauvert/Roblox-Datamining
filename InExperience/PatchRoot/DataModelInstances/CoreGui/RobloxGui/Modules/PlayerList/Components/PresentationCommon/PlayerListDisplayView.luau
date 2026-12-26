-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 15.6ms ]]

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local LocalPlayer = game:GetService("Players").LocalPlayer
local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local ReactModule = require(CorePackages.Packages.React)
local _ = require(CorePackages.Packages.Signals)
local UIBloxModule = require(CorePackages.Packages.UIBlox)
local OtterModule = require(CorePackages.Packages.Otter)
local _ = require(CorePackages.Workspace.Packages.LeaderboardStore)
local PlayerListModule = require(CorePackages.Workspace.Packages.PlayerList)
local EnabledFunction = require(CorePackages.Workspace.Packages.Chrome).Enabled
local UseLayoutValuesFunction = PlayerListModule.Common.useLayoutValues
local UsePlayerListFocusNavigationFunction = PlayerListModule.Hooks.usePlayerListFocusNavigation
local UseStyleFunction = UIBloxModule.Core.Style.useStyle
local IconButton = UIBloxModule.App.Button.IconButton
local IconSize = UIBloxModule.App.ImageSet.Enum.IconSize
local IconSize1 = UIBloxModule.App.ImageSet.getIconSize(IconSize.Small)
local Images = UIBloxModule.App.ImageSet.Images
local PlayerEntryContainerModule = require(Parent1.Components.Container.PlayerEntryContainer)
local TeamListContainerModule = require(Parent1.Components.Container.TeamListContainer)
local TitleBarContainerModule = require(Parent1.Components.Container.TitleBarContainer)
local PlayerDropDownModule = require(Parent.Presentation.PlayerDropDown)
local FFlagPlayerListFixMobileScrollingModule = require(Parent1.Flags.FFlagPlayerListFixMobileScrolling)
local FFlagPlayerListDropDownGuardMissingRelationshipModule = require(Parent1.Flags.FFlagPlayerListDropDownGuardMissingRelationship)
local DisablePlayerListDisplayCloseBtn = game:DefineFastFlag("DisablePlayerListDisplayCloseBtn", false)
local FFlagPlayerListTwoTabsOnLegacy = PlayerListModule.Flags.FFlagPlayerListTwoTabsOnLegacy
local LegacyTwoTabsBody = PlayerListModule.Presentation.LegacyTwoTabsBody
local NoDisablePlayerListDisplayCloseBtn: boolean = EnabledFunction() and not DisablePlayerListDisplayCloseBtn
local Config = { dampingRatio = 1, frequency = 4 }

return ReactModule.memo(function(p1)
	-- upvalues: UseLayoutValuesFunction (copy), UseStyleFunction (copy), UsePlayerListFocusNavigationFunction (copy), ReactModule (copy), OtterModule (copy), Config (copy), GuiService (copy), LocalPlayer (copy), PlayerEntryContainerModule (copy), TitleBarContainerModule (copy), TeamListContainerModule (copy), FFlagPlayerListFixMobileScrollingModule (copy), FFlagPlayerListTwoTabsOnLegacy (copy), EnabledFunction (copy), LegacyTwoTabsBody (copy), PlayerDropDownModule (copy), FFlagPlayerListDropDownGuardMissingRelationshipModule (copy), NoDisablePlayerListDisplayCloseBtn (copy), IconSize1 (copy), IconButton (copy), IconSize (copy), Images (copy)
	local UseLayoutValuesResult = UseLayoutValuesFunction()
	local UseStyleResult = UseStyleFunction()
	local ScaledPreferredTransparency = (UseLayoutValuesResult.OverrideBackgroundTransparency or 0) * UseStyleResult.Settings.PreferredTransparency
	local UsePlayerListFocusNavigationResult = UsePlayerListFocusNavigationFunction()
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(OtterModule.createSingleMotor(0))
	local UseStateResult, UseStateResult2 = ReactModule.useState(Vector2.new(0, 0))
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(100)
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(0)
	local UseStateResult4, UseStateResult2_3 = ReactModule.useState(true)
	local UseStateResult5, UseStateResult2_4 = ReactModule.useState(Vector2.new(0, 0))
	local UseStateResult6, UseStateResult2_5 = ReactModule.useState(0)
	local UseStateResult7, UseStateResult2_6 = ReactModule.useState(0)
	local UseStateResult8, UseStateResult2_7 = ReactModule.useState(0)
	local UseStateResult9, UseStateResult2_8 = ReactModule.useState(nil)
	local Binding, Binding2 = ReactModule.createBinding(0)
	local Binding1, Binding2_1 = ReactModule.createBinding(0)
	local Binding3, Binding2_2 = ReactModule.createBinding(0)
	local MapResult = ReactModule.joinBindings({ Binding, Binding1, Binding3 }):map(function(Entry)
		local Entry1 = Entry[2]
		
		return Entry1 + (Entry[3] - Entry1) * Entry[1]
	end)
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: UseStateResult2_6 (copy)
		UseStateResult2_6(Frame.AbsoluteSize.Y)
	end, {})
	local UseResult1 = ReactModule.useCallback(function(Frame)
		-- upvalues: UseStateResult2_1 (copy)
		UseStateResult2_1(Frame.AbsoluteSize.Y)
	end, {})
	local UseResult2 = ReactModule.useCallback(function(ScrollFrame)
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(ScrollFrame.CanvasPosition)
	end, {})
	local UseResult3 = ReactModule.useCallback(function(Frame)
		-- upvalues: UseStateResult2_2 (copy)
		UseStateResult2_2(Frame.AbsolutePosition.Y)
	end, {})
	local UseResult4 = ReactModule.useCallback(function(): boolean
		-- upvalues: p1 (copy)
		if p1.isSmallTouchDevice then
			local IsGameStatsCountAbove = p1.gameStatsCount > 0
			
			return (if p1.teamList then p1.teamList.getCount(false) > 0 else false) or IsGameStatsCountAbove
		else
			return false
		end
	end, { p1.gameStatsCount, p1.isSmallTouchDevice, p1.teamList })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult1 (copy), Binding2 (copy), UseStateResult2_3 (copy)
		UseRefResult1.current:onStep(Binding2)
		UseRefResult1.current:onComplete(function(p2)
			-- upvalues: UseStateResult2_3 (upval)
			if p2 == 0 then
				UseStateResult2_3(true)
			end
		end)
	end, { Binding2 })
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseStateResult2_3 (copy), UseRefResult1 (copy), OtterModule (upval), Config (upval)
		if p1.isSmallTouchDevice then
			UseStateResult2_3(not p1.isMinimized)
			
			return
		end
		if UseRefResult1.current then
			UseRefResult1.current:setGoal(OtterModule.spring(if p1.isMinimized then 1 else 0, Config))
		end
		if p1.isMinimized then
			UseStateResult2_3(false)
		end
	end, {
		p1.isSmallTouchDevice,
		p1.isMinimized,
		UseRefResult1.current
	})
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult1 (copy), p1 (copy), UseLayoutValuesResult (copy), UseStateResult7 (copy), UseStateResult2_5 (copy)
		local UseStateResultDelta = UseStateResult1 - 8
		
		if p1.gameStatsCount > 0 then
			UseStateResultDelta -= UseLayoutValuesResult.TitleBarSizeY or 0
		end
		UseStateResult2_5((math.min(UseStateResult7, UseStateResultDelta)))
	end, {
		UseStateResult1,
		UseStateResult7,
		p1.gameStatsCount,
		UseLayoutValuesResult.TitleBarSizeY
	})
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult5 (copy), UseRefResult (copy), p1 (copy), UseStateResult2_7 (copy), UseStateResult2_8 (copy)
		local X = UseStateResult5.X
		local Y = UseStateResult5.Y
		local Current = UseRefResult.current
		
		if p1.isSmallTouchDevice or not Current then
			UseStateResult2_7(X)
			UseStateResult2_8(nil)
			
			return
		end
		local XDelta = X - Current.AbsolutePosition.Y
		
		if Current.AbsoluteSize.Y <= XDelta + Y then
			local XDeltaDelta = XDelta + Y - Current.AbsoluteSize.Y
			UseStateResult2_7(XDelta - XDeltaDelta)
			UseStateResult2_8(Vector2.new(0, Current.CanvasPosition.Y + XDeltaDelta))
		else
			UseStateResult2_7(XDelta)
			UseStateResult2_8(nil)
		end
	end, {
		UseStateResult5,
		p1.isSmallTouchDevice,
		UseRefResult.current
	})
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UsePlayerListFocusNavigationResult (copy)
		if p1.isVisible and p1.isSmallTouchDevice and p1.isUsingGamepad and not p1.dropDownVisible then
			UsePlayerListFocusNavigationResult.getFocus()
		end
	end, {
		UsePlayerListFocusNavigationResult,
		p1.isVisible,
		p1.isSmallTouchDevice,
		p1.isUsingGamepad,
		p1.dropDownVisible
	})
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseRefResult (copy), GuiService (upval), UsePlayerListFocusNavigationResult (copy)
		if not p1.isVisible then
			local IsDescendantOf = UseRefResult.current and (GuiService.SelectedCoreObject and GuiService.SelectedCoreObject:IsDescendantOf(UseRefResult.current))
			UsePlayerListFocusNavigationResult.cleanup(IsDescendantOf)
		end
	end, { UsePlayerListFocusNavigationResult, p1.isVisible })
	local UseResult5 = ReactModule.useCallback(function(_, p2, _)
		-- upvalues: UsePlayerListFocusNavigationResult (copy)
		UsePlayerListFocusNavigationResult.setTitlePlayerInstance(p2)
	end, { UsePlayerListFocusNavigationResult })
	local UseResult6 = ReactModule.useCallback(function(_)
		-- upvalues: UsePlayerListFocusNavigationResult (copy)
		UsePlayerListFocusNavigationResult.setTitlePlayerInstance(nil)
	end, { UsePlayerListFocusNavigationResult })
	local Data = {
		UIListLayout = ReactModule.createElement("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Vertical,
			VerticalAlignment = Enum.VerticalAlignment.Top,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			Padding = if p1.isDirectionalPreferred then UDim.new(0, UseLayoutValuesResult.EntryPadding) else nil
		})
	}
	
	if LocalPlayer and p1.isSmallTouchDevice and UseResult4() then
		Data.TitlePlayer = ReactModule.createElement(PlayerEntryContainerModule, {
			layoutOrder = -3,
			titlePlayerEntry = true,
			entrySizeX = p1.entrySizeX,
			player = LocalPlayer,
			playerIconInfo = p1.playerIconInfo[LocalPlayer.UserId] or { isPlaceOwner = false },
			playerRelationship = p1.playerRelationship[LocalPlayer.UserId] or {
				isBlocked = false,
				isFollowing = false,
				isFollower = false,
				friendStatus = Enum.FriendStatus.NotFriend
			},
			setDropDownPlayerDimensionY = UseStateResult2_4,
			registerPlayerInstance = UseResult5,
			unregisterPlayerInstance = UseResult6,
			setSelectedPlayerId = UsePlayerListFocusNavigationResult.setSelectedPlayerId
		})
		Data.BottomDiv = ReactModule.createElement("Frame", {
			BackgroundTransparency = 0.8,
			LayoutOrder = -2,
			Size = UDim2.new(1, 0, 0, 1),
			Position = UDim2.new(0, 0, 0, 0),
			AnchorPoint = Vector2.new(0, 0),
			BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		})
	end
	if p1.isSmallTouchDevice then
		Data.TitleBar = ReactModule.createElement(TitleBarContainerModule, {
			layoutOrder = -1,
			isSmallTouchDevice = true,
			size = UDim2.new(1, 0, 0, UseLayoutValuesResult.TitleBarSizeY),
			entrySizeX = p1.entrySizeX,
			contentsVisible = UseStateResult4
		})
	end
	if p1.teamListCount > 0 then
		p1.teamList.iterateData(function(TeamId, TeamData)
			-- upvalues: Data (copy), ReactModule (upval), TeamListContainerModule (upval), p1 (copy), UseStateResult2_4 (copy), UsePlayerListFocusNavigationResult (copy)
			Data["TeamList_" .. tostring(TeamId)] = ReactModule.createElement(TeamListContainerModule, {
				entrySizeX = p1.entrySizeX,
				teamId = TeamId,
				teamData = TeamData,
				playerIconInfos = p1.playerIconInfo,
				playerRelationships = p1.playerRelationship,
				setDropDownPlayerDimensionY = UseStateResult2_4,
				registerTeamInstance = UsePlayerListFocusNavigationResult.registerTeamInstance,
				unregisterTeamInstance = UsePlayerListFocusNavigationResult.unregisterTeamInstance,
				setSelectedPlayerId = UsePlayerListFocusNavigationResult.setSelectedPlayerId,
				isSmallTouchDevice = p1.isSmallTouchDevice,
				isDirectionalPreferred = p1.isDirectionalPreferred
			})
		end, false)
	end
	if p1.isSmallTouchDevice then
		local ScrollingFrame = ReactModule.createElement("ScrollingFrame", {
			Active = FFlagPlayerListFixMobileScrollingModule,
			Size = UDim2.fromScale(1, 1),
			CanvasSize = UDim2.new(0, 0, 0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			ScrollBarImageColor3 = UseLayoutValuesResult.ScrollImageColor,
			ScrollBarImageTransparency = UseLayoutValuesResult.ScrollImageTransparency,
			BorderSizePixel = 0,
			ScrollBarThickness = UseLayoutValuesResult.ScrollBarSizeMobile,
			VerticalScrollBarInset = Enum.ScrollBarInset.None,
			HorizontalScrollBarInset = Enum.ScrollBarInset.None,
			ClipsDescendants = true,
			ScrollingEnabled = if FFlagPlayerListFixMobileScrollingModule then true else not p1.dropDownVisible,
			ElasticBehavior = Enum.ElasticBehavior.Never,
			Selectable = false,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			SelectionGroup = true,
			SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
			SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
			SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
			SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
			ref = UseRefResult,
			[ReactModule.Change.CanvasPosition] = UseResult2,
			[ReactModule.Change.AbsoluteSize] = UseResult1
		}, Data)
		
		if FFlagPlayerListTwoTabsOnLegacy then
			local Color = if EnabledFunction() then UseStyleResult.Theme.BackgroundUIContrast.Color else UseStyleResult.Theme.BackgroundContrast.Color
			
			return ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				Size = UseLayoutValuesResult.PlayerScrollListSizeTwoTabsOnLegacy
			}, {
				TwoTabsBody = ReactModule.createElement(LegacyTwoTabsBody, {
					serverBody = ScrollingFrame,
					isVisible = p1.isVisible,
					isDirectionalPreferred = p1.isDirectionalPreferred,
					backgroundColor = Color,
					backgroundTransparency = ScaledPreferredTransparency
				})
			})
		else
			return ScrollingFrame
		end
	elseif p1.isDirectionalPreferred then
		local ScrollingFrame = ReactModule.createElement("ScrollingFrame", {
			Size = UDim2.new(1, 0, 1, 0),
			CanvasSize = UDim2.new(0, 0, 0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			ScrollBarImageColor3 = UseLayoutValuesResult.ScrollImageColor,
			ScrollBarImageTransparency = UseLayoutValuesResult.ScrollImageTransparency,
			BorderSizePixel = 0,
			ScrollBarThickness = 6,
			VerticalScrollBarInset = Enum.ScrollBarInset.Always,
			ClipsDescendants = true,
			ScrollingEnabled = not p1.dropDownVisible,
			Selectable = false,
			CanvasPosition = p1.dropDownVisible and UseStateResult9 or UseStateResult,
			ref = UseRefResult,
			[ReactModule.Change.CanvasPosition] = UseResult2
		}, Data)
		
		return ReactModule.createElement("Frame", {
			Position = UseLayoutValuesResult.PlayerScrollListPosition,
			Size = UseLayoutValuesResult.PlayerScrollListSize,
			BackgroundTransparency = 1,
			[ReactModule.Change.AbsoluteSize] = UseResult1
		}, {
			TenFootScrollingFrame = if FFlagPlayerListTwoTabsOnLegacy then nil else ScrollingFrame,
			TwoTabsBody = if FFlagPlayerListTwoTabsOnLegacy then ReactModule.createElement(LegacyTwoTabsBody, {
				serverBody = ScrollingFrame,
				isVisible = p1.isVisible,
				isDirectionalPreferred = p1.isDirectionalPreferred,
				backgroundColor = if EnabledFunction() then UseStyleResult.Theme.BackgroundUIContrast.Color else UseStyleResult.Theme.BackgroundContrast.Color,
				backgroundTransparency = ScaledPreferredTransparency
			}) else nil
		})
	else
		local FadedBackgroundScaleDelta = UseLayoutValuesResult.FadedBackgroundScaleDelta or 0
		local ScrollBarOffset = UseLayoutValuesResult.ScrollBarOffset or 0
		local ScrollBarSize = UseLayoutValuesResult.ScrollBarSize or 0
		local Color = if EnabledFunction() then UseStyleResult.Theme.BackgroundUIContrast.Color else UseStyleResult.Theme.BackgroundContrast.Color
		Binding2_1(ScaledPreferredTransparency)
		Binding2_2(UseLayoutValuesResult.FadedBackgroundTransparency or 0)
		local Frame = ReactModule.createElement("Frame", {
			LayoutOrder = 3,
			Position = UDim2.new(0, 0, 0, 0),
			Size = UDim2.new(1, 0, 0, UseStateResult6),
			BackgroundColor3 = Color,
			BackgroundTransparency = MapResult,
			BorderSizePixel = 0,
			[ReactModule.Change.AbsolutePosition] = UseResult3
		}, {
			PlayerDropDown = if UseStateResult4 then ReactModule.createElement(PlayerDropDownModule, {
				contentsVisible = UseStateResult4,
				selectedPlayer = if FFlagPlayerListDropDownGuardMissingRelationshipModule then nil else p1.dropDownPlayer,
				positionY = UseStateResult8,
				minPositionBoundY = -UseStateResult3 + UseLayoutValuesResult.DropDownScreenSidePadding,
				maxPositionBoundY = p1.screenSizeY - UseStateResult3 - UseLayoutValuesResult.DropDownScreenSidePadding
			}) else nil,
			ScrollingFrameClippingFrame = ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				ClipsDescendants = true,
				Visible = UseStateResult4,
				Size = UDim2.new(1, 0, 1, 0)
			}, {
				ScrollingFrame = ReactModule.createElement("ScrollingFrame", {
					Size = UDim2.new(1, -ScrollBarOffset, 0, UseStateResult6),
					CanvasSize = UDim2.new(0, 0, 0, 0),
					AutomaticCanvasSize = Enum.AutomaticSize.Y,
					BackgroundTransparency = 1,
					ScrollBarImageColor3 = UseLayoutValuesResult.ScrollImageColor,
					ScrollBarImageTransparency = UseLayoutValuesResult.ScrollImageTransparency,
					BorderSizePixel = 0,
					ScrollBarThickness = UseLayoutValuesResult.ScrollBarSize,
					VerticalScrollBarInset = Enum.ScrollBarInset.Always,
					ClipsDescendants = false,
					ScrollingEnabled = not p1.dropDownVisible,
					Selectable = false,
					CanvasPosition = p1.dropDownVisible and UseStateResult9 or UseStateResult,
					ref = UseRefResult,
					[ReactModule.Change.CanvasPosition] = UseResult2
				}, {
					OffsetUndoFrame = ReactModule.createElement("Frame", {
						Size = UDim2.new(1, ScrollBarOffset + ScrollBarSize, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
						BackgroundTransparency = 1,
						[ReactModule.Change.AbsoluteSize] = UseResult
					}, Data)
				})
			})
		})
		local Element = if p1.gameStatsCount > 0 then ReactModule.createElement(TitleBarContainerModule, {
			layoutOrder = 2,
			showBackground = true,
			size = UDim2.new(1, 0, 0, UseLayoutValuesResult.TitleBarSizeY),
			entrySizeX = p1.entrySizeX,
			contentsVisible = UseStateResult4,
			backgroundTransparency = MapResult
		}) else nil
		
		return ReactModule.createElement("Frame", {
			Position = UseLayoutValuesResult.PlayerScrollListPosition,
			Size = UseLayoutValuesResult.PlayerScrollListSize,
			BackgroundTransparency = 1,
			[ReactModule.Change.AbsoluteSize] = UseResult1
		}, {
			SizeOffsetFrame = ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.fromScale(1, 1),
				Position = UDim2.fromScale(0.5, 0.5),
				AnchorPoint = Vector2.new(0.5, 0.5)
			}, {
				UIScale = ReactModule.createElement("UIScale", {
					Scale = Binding:map(function(Scale): number
						-- upvalues: FadedBackgroundScaleDelta (copy)
						return 1 - FadedBackgroundScaleDelta * Scale
					end)
				}),
				UIListLayout = ReactModule.createElement("UIListLayout", {
					SortOrder = Enum.SortOrder.LayoutOrder,
					FillDirection = Enum.FillDirection.Vertical,
					VerticalAlignment = Enum.VerticalAlignment.Top,
					HorizontalAlignment = Enum.HorizontalAlignment.Left
				}),
				TopRoundedRect = if NoDisablePlayerListDisplayCloseBtn then ReactModule.createElement("Frame", {
					LayoutOrder = 1,
					ClipsDescendants = true,
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, IconSize1 + 2)
				}, {
					DismissIconFrame = ReactModule.createElement("Frame", {
						Size = UDim2.new(1, 0, 0, (IconSize1 + 2) * 2),
						BackgroundColor3 = Color,
						BackgroundTransparency = MapResult
					}, {
						DismissButton = ReactModule.createElement(IconButton, {
							position = UDim2.new(0, 1, 0, 1),
							iconSize = IconSize.Small,
							icon = Images["icons/navigation/close"],
							onActivated = p1.dismissPlayerList
						}),
						UICorner = ReactModule.createElement("UICorner", { CornerRadius = UDim.new(0, 7) })
					})
				}) else ReactModule.createElement("ImageLabel", {
					LayoutOrder = 1,
					BackgroundTransparency = 1,
					Image = "rbxasset://textures/ui/TopRoundedRect8px.png",
					SliceScale = 0.5,
					ImageColor3 = Color,
					ImageTransparency = MapResult,
					ScaleType = Enum.ScaleType.Slice,
					SliceCenter = Rect.new(8, 8, 24, 18),
					Size = UDim2.new(1, 0, 0, 4)
				}),
				TitleBar = if FFlagPlayerListTwoTabsOnLegacy then nil else p1.gameStatsCount > 0 and ReactModule.createElement(TitleBarContainerModule, {
					layoutOrder = 2,
					showBackground = true,
					size = UDim2.new(1, 0, 0, UseLayoutValuesResult.TitleBarSizeY),
					entrySizeX = p1.entrySizeX,
					contentsVisible = UseStateResult4,
					backgroundTransparency = MapResult
				}),
				ScrollingFrameContainer = if FFlagPlayerListTwoTabsOnLegacy then nil else Frame,
				TwoTabsBody = if FFlagPlayerListTwoTabsOnLegacy then ReactModule.createElement(LegacyTwoTabsBody, {
					layoutOrder = 2,
					titleBar = Element,
					serverBody = Frame,
					isVisible = p1.isVisible,
					isDirectionalPreferred = p1.isDirectionalPreferred,
					platformBodyHeight = UseStateResult6 + (p1.gameStatsCount > 0 and UseLayoutValuesResult.TitleBarSizeY or 0),
					backgroundColor = Color,
					backgroundTransparency = MapResult
				}) else nil,
				BottomRoundedRect = if NoDisablePlayerListDisplayCloseBtn then ReactModule.createElement("Frame", {
					LayoutOrder = 4,
					ClipsDescendants = true,
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Size = UDim2.new(1, 0, 0, 7)
				}, {
					ReactModule.createElement("Frame", {
						BorderSizePixel = 0,
						Position = UDim2.new(0, 0, 0, -8),
						Size = UDim2.new(1, 0, 0, 14),
						BackgroundColor3 = Color,
						BackgroundTransparency = MapResult
					}, {
						ReactModule.createElement("UICorner", { CornerRadius = UDim.new(0, 7) })
					})
				}) else ReactModule.createElement("ImageLabel", {
					LayoutOrder = 4,
					BackgroundTransparency = 1,
					Image = "rbxasset://textures/ui/BottomRoundedRect8px.png",
					SliceScale = 0.5,
					ImageColor3 = Color,
					ImageTransparency = MapResult,
					ScaleType = Enum.ScaleType.Slice,
					SliceCenter = Rect.new(8, 8, 24, 16),
					Size = UDim2.new(1, 0, 0, 4)
				})
			})
		})
	end
end)