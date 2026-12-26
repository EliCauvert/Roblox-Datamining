-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 19.1ms ]]

local TextChatService = game:GetService("TextChatService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ConfigModule = require(ExpChat.Config)
local ReactModule = require(Parent.React)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local SignalsReactModule = require(Parent.SignalsReact)
local CreateEffectFunction = require(Parent.Signals).createEffect
local ExpChatSharedModule = require(Parent.ExpChatShared)
local CryoModule = require(Parent.Cryo)
local UIBloxModule = require(Parent.UIBlox)
local Analytics = ExpChatSharedModule.Analytics
local CursorKind = UIBloxModule.App.SelectionImage.CursorKind
local Images = UIBloxModule.App.ImageSet.Images
local ImageSetLabel = UIBloxModule.Core.ImageSet.ImageSetLabel
local UseSelectionCursorFunction = UIBloxModule.App.SelectionImage.useSelectionCursor
local UseInterpolatedClientSettingsModule = require(ExpChat.ClientSettings.useInterpolatedClientSettings)
local v1 = require(ExpChat.Stores.GetFocusNavigationStore)(false)
local FFlagExpChatUseChannelTabsStore = require(Parent.SharedFlags).FFlagExpChatUseChannelTabsStore
local FFlagExpChatTabShortcutNav = require(Parent.SharedFlags).FFlagExpChatTabShortcutNav
local ExpChatPerfTracker = require(Parent.ChatUIPrimitives).Telemetry.ExpChatPerfTracker
local FFlagExpChatPerfTrackerTabName = require(Parent.ChatUIPrimitives).Flags.FFlagExpChatPerfTrackerTabName
local FFlagGlobalTextChatAddPlaySessionFieldModule = require(ExpChat.Flags.FFlagGlobalTextChatAddPlaySessionField)
local FFlagExpChatStickyTabs = require(Parent.SharedFlags).FFlagExpChatStickyTabs
local FFlagExpChatStickyTabsLogExposureModule = require(ExpChat.Flags.FFlagExpChatStickyTabsLogExposure)
local GetChatLayoutStoreModule = require(ExpChat.Stores.GetChatLayoutStore)
local FFlagExpChatMemoizeChannelBarModule = require(ExpChat.Flags.FFlagExpChatMemoizeChannelBar)
local ChannelTabModule = require(script.Parent.Parent.ChannelTab)
local LogStickyTabsExposureModule = require(ExpChat.StickyTabs.logStickyTabsExposure)
local JoinResult = CryoModule.List.join(Analytics.DefaultStandardizedFields, { Enum.TelemetryStandardizedField.AddPlaceInstanceId }, if FFlagGlobalTextChatAddPlaySessionFieldModule then { Enum.TelemetryStandardizedField.AddPlaySessionId } else {})
local IconsNavigationCycleDown = Images["icons/navigation/cycleDown"]
local _Color3 = Color3.fromRGB(255, 255, 255)
local _Color3_1 = Color3.fromRGB(100, 100, 100)
local ExpChatTabNavFocusPollDelayFrames = game:DefineFastInt("ExpChatTabNavFocusPollDelayFrames", 3)
local ExpChatTabNavFocusPollFrames = game:DefineFastInt("ExpChatTabNavFocusPollFrames", 4)

local function countAllChannelTabs(List): number
	local Count = 0
	
	for _ in pairs(List) do
		Count += 1
	end
	return Count
end

local function setTransparency(p1, TransparencyValue)
	return TransparencyValue:map(function(Alpha): number
		-- upvalues: p1 (copy)
		return if p1 == nil then 1 else p1 + Alpha * (1 - p1)
	end)
end

return function(p1)
	-- upvalues: ConfigModule (copy), ReactModule (copy), SignalsReactModule (copy), GetChatLayoutStoreModule (copy), v1 (copy), ReactFocusNavigationModule (copy), UseSelectionCursorFunction (copy), CursorKind (copy), FFlagExpChatTabShortcutNav (copy), FFlagExpChatMemoizeChannelBarModule (copy), setTransparency (copy), UserInputService (copy), CreateEffectFunction (copy), FFlagExpChatUseChannelTabsStore (copy), ExpChatTabNavFocusPollDelayFrames (copy), RunService (copy), ExpChatTabNavFocusPollFrames (copy), ExpChatPerfTracker (copy), FFlagExpChatPerfTrackerTabName (copy), Analytics (copy), JoinResult (copy), FFlagExpChatStickyTabs (copy), FFlagExpChatStickyTabsLogExposureModule (copy), LogStickyTabsExposureModule (copy), ChannelTabModule (copy), TextChatService (copy), UseInterpolatedClientSettingsModule (copy), _Color3_1 (copy), ImageSetLabel (copy), IconsNavigationCycleDown (copy), _Color3 (copy)
	local Count = 0
	
	for _ in pairs(p1.allChannelTabs) do
		Count += 1
	end
	local ScaledScale = ConfigModule.ChatWindowSize.Y.Scale * p1.chatWindowSettings.HeightScale * ConfigModule.ChatWindowMaxWidth
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseSignalStateResult = SignalsReactModule.useSignalState(GetChatLayoutStoreModule(false).getChatWindowWidth)
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(1024)
	local UseStateResult2_3 = nil
	local UseStateResult4
	UseStateResult4, UseStateResult2_3 = ReactModule.useState(false)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(v1.getChatInputBarFocused)
	local UseRefResult = ReactModule.useRef(nil)
	local UseFocusGuiObjectResult = ReactFocusNavigationModule.useFocusGuiObject()
	local UseSelectionCursorResult = UseSelectionCursorFunction(CursorKind.Invisible)
	local UseSelectionCursorResult1 = UseSelectionCursorFunction(CursorKind.RoundedSlot)
	local v2 = nil
	local v3 = nil
	
	if FFlagExpChatTabShortcutNav then
		v2, v56 = ReactModule.useState(nil)
	end
	local UseRefResult1 = if FFlagExpChatTabShortcutNav then ReactModule.useRef({}) else nil
	local v4 = nil
	local Callback = nil
	
	if FFlagExpChatTabShortcutNav then
		v4, Callback = ReactModule.useState(nil)
	end
	local UseSignalStateResult2 = UseSignalStateResult or UseStateResult3
	local IsUseSignalStateResultBelow = UseSignalStateResult2 < Count * ConfigModule.ChannelTabsSettings.MinTabWidth
	local FlooredUseSignalStateResult2: number = if IsUseSignalStateResultBelow then math.floor((UseSignalStateResult2 - ConfigModule.ChannelTabsSettings.DropdownIconContainerWidth) / ConfigModule.ChannelTabsSettings.MinTabWidth) else Count or math.floor((UseSignalStateResult2 - ConfigModule.ChannelTabsSettings.DropdownIconContainerWidth) / ConfigModule.ChannelTabsSettings.MinTabWidth)
	local XOffset = (UseSignalStateResult2 - (IsUseSignalStateResultBelow and ConfigModule.ChannelTabsSettings.DropdownIconContainerWidth or 0)) / FlooredUseSignalStateResult2
	local YOffset = (Count - FlooredUseSignalStateResult2) * 40
	local UseResult = if FFlagExpChatMemoizeChannelBarModule then ReactModule.useCallback(function(p2)
		-- upvalues: setTransparency (upval), p1 (copy)
		return setTransparency(p2, p1.transparencyValue)
	end, { p1.transparencyValue }) else nil
	ReactModule.useEffect(function()
		-- upvalues: FFlagExpChatTabShortcutNav (upval), v1 (upval), p1 (copy)
		if not FFlagExpChatTabShortcutNav then return end
		v1.setTabBarVisible(p1.visible)
		
		return function()
			-- upvalues: v1 (upval)
			v1.setTabBarVisible(false)
		end
	end, { p1.visible })
	ReactModule.useEffect(function()
		-- upvalues: FFlagExpChatTabShortcutNav (upval), v1 (upval), v2 (ref)
		if not FFlagExpChatTabShortcutNav then return end
		v1.setTabBarRoot(v2)
		
		return function()
			-- upvalues: v1 (upval)
			v1.setTabBarRoot(nil)
		end
	end, { v2 })
	
	local function somethingElseHoldsFocus(): boolean --[[ Line: 184 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: v1 (upval), UserInputService (upval)
		return v1.getIsChatFocused() and not v1.getIsTabBarFocused() or UserInputService:GetFocusedTextBox() ~= nil
	end
	
	ReactModule.useEffect(function()
		-- upvalues: FFlagExpChatTabShortcutNav (upval), CreateEffectFunction (upval), v1 (upval), p1 (copy), FFlagExpChatUseChannelTabsStore (upval), UseStateResult2_1 (copy), FlooredUseSignalStateResult2 (copy), ExpChatTabNavFocusPollDelayFrames (upval), RunService (upval), ExpChatTabNavFocusPollFrames (upval), UserInputService (upval), Callback (ref)
		if not FFlagExpChatTabShortcutNav then return end
		local Flag = false
		local Effect = CreateEffectFunction(function(p2)
			-- upvalues: v1 (upval), p1 (upval), FFlagExpChatUseChannelTabsStore (upval), UseStateResult2_1 (upval), FlooredUseSignalStateResult2 (upval), Flag (ref), ExpChatTabNavFocusPollDelayFrames (upval), RunService (upval), ExpChatTabNavFocusPollFrames (upval), UserInputService (upval), Callback (upval)
			local TabNavFocusRequestTime = v1.getTabNavFocusRequestTime(p2)
			local TabNavFocusTabName = v1.getTabNavFocusTabName(p2)
			
			if TabNavFocusRequestTime == nil then return end
			local AllChannelTab = if TabNavFocusTabName then p1.allChannelTabs[TabNavFocusTabName] else nil
			
			if AllChannelTab == nil then
				v1.clearTabNavFocusRequest()
			else
				UseStateResult2_1(FlooredUseSignalStateResult2 < (if FFlagExpChatUseChannelTabsStore then AllChannelTab.tabIndex else AllChannelTab.TabIndex))
				
				local function superseded() --[[ Line: 222 | Recovered 2 calls inlined by the compiler ]]
					-- upvalues: Flag (upval), v1 (upval), TabNavFocusRequestTime (copy)
					return Flag or v1.getTabNavFocusRequestTime(false) ~= TabNavFocusRequestTime
				end
				
				task.spawn(function()
					-- upvalues: ExpChatTabNavFocusPollDelayFrames (upval), RunService (upval), Flag (upval), v1 (upval), TabNavFocusRequestTime (copy), ExpChatTabNavFocusPollFrames (upval), UserInputService (upval), Callback (upval), TabNavFocusTabName (copy), superseded (copy)
					for _ = 1, ExpChatTabNavFocusPollDelayFrames do
						RunService.Heartbeat:Wait()
						
						if superseded() then return end
					end
					for i = 1, ExpChatTabNavFocusPollFrames do
						if i > 1 then
							RunService.Heartbeat:Wait()
						end
						if superseded() then return end
						if (not v1.getIsChatFocused() or v1.getIsTabBarFocused()) and UserInputService:GetFocusedTextBox() == nil then
							Callback(TabNavFocusTabName)
							v1.clearTabNavFocusRequest()
							
							return
						end
					end
					if not Flag and v1.getTabNavFocusRequestTime(false) == TabNavFocusRequestTime then
						v1.clearTabNavFocusRequest()
					end
				end)
			end
		end)
		
		return function()
			-- upvalues: Flag (ref), Effect (copy)
			Flag = true
			Effect()
		end
	end, { FlooredUseSignalStateResult2, p1.allChannelTabs })
	ReactModule.useEffect(function()
		-- upvalues: FFlagExpChatTabShortcutNav (upval), v4 (ref), v1 (upval), UserInputService (upval), Callback (ref), UseRefResult1 (copy), UseFocusGuiObjectResult (copy), p1 (copy), somethingElseHoldsFocus (copy)
		if not FFlagExpChatTabShortcutNav or v4 == nil then return end
		if somethingElseHoldsFocus() then
			Callback(nil)
			
			return
		end
		local CurrentEntry = UseRefResult1.current[v4]
		
		if CurrentEntry then
			UseFocusGuiObjectResult(CurrentEntry)
			Callback(nil)
			
			return
		end
		if p1.allChannelTabs[v4] == nil then
			Callback(nil)
		end
	end, {
		v4,
		UseStateResult1,
		p1.allChannelTabs,
		UseFocusGuiObjectResult
	})
	local UseMemoResult = ReactModule.useMemo(function(): boolean
		-- upvalues: p1 (copy), FFlagExpChatUseChannelTabsStore (upval), FlooredUseSignalStateResult2 (copy)
		for _, AllChannelTab in pairs(p1.allChannelTabs) do
			if FlooredUseSignalStateResult2 < (if FFlagExpChatUseChannelTabsStore then AllChannelTab.tabIndex else AllChannelTab.TabIndex) and AllChannelTab.HasUnreadMessages then
				return true
			end
		end
		return false
	end, { FlooredUseSignalStateResult2, p1.allChannelTabs })
	
	local function handleTabSelected(Name)
		-- upvalues: p1 (copy), FFlagExpChatUseChannelTabsStore (upval), FlooredUseSignalStateResult2 (copy), ExpChatPerfTracker (upval), FFlagExpChatPerfTrackerTabName (upval), UseSignalStateResult1 (copy), UseRefResult (copy), UseFocusGuiObjectResult (copy), Analytics (upval), JoinResult (upval), FFlagExpChatStickyTabs (upval), FFlagExpChatStickyTabsLogExposureModule (upval), LogStickyTabsExposureModule (upval), UseStateResult2_1 (copy)
		local AllChannelTab = p1.allChannelTabs[Name]
		
		if AllChannelTab == nil then return end
		local TabIndex = if FFlagExpChatUseChannelTabsStore then AllChannelTab.tabIndex else AllChannelTab.TabIndex
		local IsTabIndexBelow = TabIndex <= FlooredUseSignalStateResult2
		local Type = if FFlagExpChatUseChannelTabsStore then AllChannelTab.type else AllChannelTab.Type
		ExpChatPerfTracker.cancelAll()
		ExpChatPerfTracker.start(ExpChatPerfTracker.Events.ChatWindowTabSwitchTTI, { tabId = Name }, if FFlagExpChatPerfTrackerTabName then { tabName = Name } else nil)
		
		if not IsTabIndexBelow and UseSignalStateResult1 and UseRefResult.current then
			UseFocusGuiObjectResult(UseRefResult.current)
		end
		Analytics:TelemetryLogEvent(Analytics.ExpChatTabClickedConfig, {
			name = Name,
			type = Type or "Unknown",
			index = TabIndex,
			in_overflow = not IsTabIndexBelow,
			badge_count = if AllChannelTab.HasUnreadMessages then 1 else 0,
			previous_tab_name = p1.selectedTabName
		}, JoinResult)
		
		if FFlagExpChatStickyTabs and FFlagExpChatStickyTabsLogExposureModule then
			LogStickyTabsExposureModule(Name, p1.selectedTabName)
		end
		p1.onTabSelected(p1.allTextChannels[Name], not IsTabIndexBelow, Name, Type)
		UseStateResult2_1(false)
	end
	
	local UseRefResult2 = if FFlagExpChatMemoizeChannelBarModule then ReactModule.useRef(handleTabSelected) else nil
	
	if UseRefResult2 then
		UseRefResult2.current = handleTabSelected
	end
	local UseResult1 = if FFlagExpChatMemoizeChannelBarModule then ReactModule.useCallback(function(p3)
		-- upvalues: UseRefResult2 (copy)
		assert(UseRefResult2, "handleTabSelectedRef is set when channel bar memoization is on")
		UseRefResult2.current(p3)
	end, {}) else nil
	local UseResult2 = if FFlagExpChatMemoizeChannelBarModule and FFlagExpChatTabShortcutNav then ReactModule.useCallback(function(p3, p4)
		-- upvalues: UseRefResult1 (copy)
		UseRefResult1.current[p4] = p3
	end, {}) else nil
	local Map = {
		["$layout"] = ReactModule.createElement("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Horizontal
		})
	}
	local Map1 = {
		["$layout"] = ReactModule.createElement("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Vertical
		})
	}
	
	for ChannelName, AllChannelTab in pairs(p1.allChannelTabs) do
		local TabIndex = if FFlagExpChatUseChannelTabsStore then AllChannelTab.tabIndex else AllChannelTab.TabIndex
		local IsTabIndexBelow = TabIndex <= FlooredUseSignalStateResult2
		local Element = ReactModule.createElement(ChannelTabModule, {
			channelTabsSettings = p1.channelTabsSettings,
			channelName = ChannelName,
			textChannel = p1.allTextChannels[ChannelName],
			tabType = if FFlagExpChatUseChannelTabsStore then AllChannelTab.type else AllChannelTab.Type,
			hasUnreadMessages = AllChannelTab.HasUnreadMessages,
			isDividerVisible = if TabIndex < FlooredUseSignalStateResult2 then TabIndex < Count else IsUseSignalStateResultBelow and TabIndex < Count,
			isTabCollapsed = not IsTabIndexBelow,
			isTabSelected = p1.selectedTabName and p1.selectedTabName == ChannelName,
			tabIndex = TabIndex,
			isTabVisibleToUser = IsTabIndexBelow or UseStateResult1,
			isLayoutReady = UseStateResult4,
			tabRef = if FFlagExpChatTabShortcutNav then if FFlagExpChatMemoizeChannelBarModule then UseResult2 else function(p3)
				-- upvalues: UseRefResult1 (copy), ChannelName (copy)
				UseRefResult1.current[ChannelName] = p3
			end else nil,
			onTabSelected = if FFlagExpChatMemoizeChannelBarModule then UseResult1 else function()
				-- upvalues: handleTabSelected (copy), ChannelName (copy)
				handleTabSelected(ChannelName)
			end,
			setTransparency = if FFlagExpChatMemoizeChannelBarModule then UseResult else function(p3)
				-- upvalues: setTransparency (upval), p1 (copy)
				return setTransparency(p3, p1.transparencyValue)
			end
		})
		
		if IsTabIndexBelow then
			Map[TabIndex] = ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.new(0, XOffset, 1, 0),
				LayoutOrder = TabIndex
			}, { ChannelTab = Element })
		else
			local TabIndexDelta = TabIndex - FlooredUseSignalStateResult2
			Map1[TabIndexDelta] = ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 40),
				LayoutOrder = TabIndexDelta
			}, { ChannelTab = Element })
		end
	end
	local ChannelTabsConfiguration = TextChatService:FindFirstChildOfClass("ChannelTabsConfiguration")
	local ChannelTabsSettings = p1.channelTabsSettings
	local UseInterpolatedClientSettingsModuleResult = UseInterpolatedClientSettingsModule(ChannelTabsSettings)
	local BackgroundTransparency = UseInterpolatedClientSettingsModuleResult.BackgroundTransparency
	local BackgroundColor3 = (if FFlagExpChatMemoizeChannelBarModule then UseInterpolatedClientSettingsModuleResult else UseInterpolatedClientSettingsModule(ChannelTabsSettings)).BackgroundColor3
	local CreateElementFunction4 = ReactModule.createElement
	local Str = "Frame"
	local Map2 = {
		Size = UDim2.new(1, 0, 0, ConfigModule.ChannelTabsSettings.HorizontalBarHeight),
		BackgroundTransparency = 1,
		Visible = p1.visible,
		BorderSizePixel = 0,
		ZIndex = 3,
		ref = if FFlagExpChatTabShortcutNav then v3 else nil,
		[ReactModule.Event.MouseEnter] = p1.onHovered,
		[ReactModule.Event.MouseLeave] = p1.onUnhovered,
		[ReactModule.Change.AbsoluteSize] = function(Frame: Frame)
			-- upvalues: UseStateResult2_2 (copy), UseStateResult2_3 (ref), ChannelTabsConfiguration (copy)
			UseStateResult2_2(Frame.AbsoluteSize.X)
			UseStateResult2_3(true)
			
			if ChannelTabsConfiguration then
				ChannelTabsConfiguration:SetAbsoluteSize(Frame.AbsoluteSize)
			end
		end,
		[ReactModule.Change.AbsolutePosition] = function(Frame)
			-- upvalues: ChannelTabsConfiguration (copy)
			if ChannelTabsConfiguration then
				ChannelTabsConfiguration:SetAbsolutePosition(Frame.AbsolutePosition)
			end
		end
	}
	local BorderTransparency = ConfigModule.ChannelTabsSettings.BorderTransparency
	local Data = {
		HorizontalBar = ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.fromScale(1, 1)
		}, {
			ContentContainer = ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ClipsDescendants = true,
				Size = UDim2.fromScale(1, 1)
			}, Map),
			TopCorner = ReactModule.createElement("ImageLabel", {
				BackgroundTransparency = 1,
				Image = "rbxasset://textures/ui/TopRoundedRect8px.png",
				BorderSizePixel = 0,
				Selectable = true,
				ImageColor3 = BackgroundColor3,
				ImageTransparency = p1.transparencyValue:map(function(Alpha): number
					-- upvalues: BackgroundTransparency (copy)
					return if BackgroundTransparency == nil then 1 else BackgroundTransparency + Alpha * (1 - BackgroundTransparency)
				end),
				ScaleType = Enum.ScaleType.Slice,
				Size = UDim2.new(1, 0, 0, 8),
				SliceCenter = Rect.new(8, 8, 24, 32),
				SelectionImageObject = UseSelectionCursorResult,
				ref = p1.topBorderRef
			}),
			BottomBorder = ReactModule.createElement("Frame", {
				BorderSizePixel = 0,
				Size = UDim2.new(1, 0, 0, 1),
				Position = UDim2.new(0, 0, 1, -1),
				BackgroundColor3 = ConfigModule.ChannelTabsSettings.BorderColor3,
				BackgroundTransparency = p1.transparencyValue:map(function(Alpha): number
					-- upvalues: BorderTransparency (copy)
					return if BorderTransparency == nil then 1 else BorderTransparency + Alpha * (1 - BorderTransparency)
				end)
			}),
			Background = ReactModule.createElement("Frame", {
				BorderSizePixel = 0,
				Size = UDim2.new(1, 0, 0, ConfigModule.ChannelTabsSettings.HorizontalBarHeight - 8 - 1),
				Position = UDim2.new(0, 0, 0, 8),
				BackgroundColor3 = BackgroundColor3,
				BackgroundTransparency = p1.transparencyValue:map(function(Alpha): number
					-- upvalues: BackgroundTransparency (copy)
					return if BackgroundTransparency == nil then 1 else BackgroundTransparency + Alpha * (1 - BackgroundTransparency)
				end)
			})
		})
	}
	local DropdownButton = IsUseSignalStateResultBelow
	
	if DropdownButton then
		local CreateElementFunction = ReactModule.createElement
		local Str1 = "Frame"
		local Properties = {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, 0, 0, 8),
			Size = UDim2.new(0, ConfigModule.ChannelTabsSettings.DropdownIconContainerWidth, 1, -9),
			BackgroundColor3 = Color3.fromRGB(255, 0, 0)
		}
		local A: number = if UseStateResult then 0.3 else 1
		local B = 0
		local Data1 = {
			TextButton = ReactModule.createElement("TextButton", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -ConfigModule.ChannelTabsSettings.DropdownIconPadding / 2, 0.5, -4),
				Size = UDim2.new(0, 27, 0, 27),
				BackgroundTransparency = p1.transparencyValue:map(function(Alpha): number
					-- upvalues: A (copy)
					return if A == nil then 1 else A + Alpha * (1 - A)
				end),
				BackgroundColor3 = _Color3_1,
				Text = "",
				BorderSizePixel = 0,
				Selectable = true,
				SelectionImageObject = UseSelectionCursorResult1,
				ref = UseRefResult,
				[ReactModule.Event.MouseEnter] = function()
					-- upvalues: UseStateResult2 (copy)
					UseStateResult2(true)
				end,
				[ReactModule.Event.MouseLeave] = function()
					-- upvalues: UseStateResult2 (copy)
					UseStateResult2(false)
				end,
				[ReactModule.Event.Activated] = function()
					-- upvalues: UseStateResult2_1 (copy), UseStateResult1 (copy)
					UseStateResult2_1(not UseStateResult1)
				end
			}, {
				UICorner = ReactModule.createElement("UICorner", { CornerRadius = UDim.new(0, 27) }),
				DropdownIconImage = ReactModule.createElement(ImageSetLabel, {
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromScale(0.5, 0.5),
					Size = UDim2.fromScale(0.6, 0.6),
					Image = IconsNavigationCycleDown,
					ImageColor3 = _Color3,
					ImageTransparency = p1.transparencyValue:map(function(Alpha): number
						-- upvalues: B (copy)
						return if B == nil then 1 else B + Alpha * (1 - B)
					end),
					ScaleType = Enum.ScaleType.Stretch
				})
			})
		}
		local Frame = UseMemoResult
		
		if Frame then
			local C = 0
			Frame = ReactModule.createElement("Frame", {
				BorderSizePixel = 0,
				Size = UDim2.new(0, 8, 0, 8),
				Position = UDim2.new(0, 18, 0.5, -4),
				AnchorPoint = Vector2.new(1, 0.5),
				BackgroundColor3 = ConfigModule.ChannelTabsSettings.UnreadDotColor3,
				BackgroundTransparency = p1.transparencyValue:map(function(Alpha): number
					-- upvalues: C (copy)
					return if C == nil then 1 else C + Alpha * (1 - C)
				end)
			}, {
				UICorner = ReactModule.createElement("UICorner", { CornerRadius = UDim.new(1, 0) })
			})
		end
		Data1.UnreadDot = Frame
		DropdownButton = CreateElementFunction(Str1, Properties, Data1)
	end
	Data.DropdownButton = DropdownButton
	local Frame1 = IsUseSignalStateResultBelow
	
	if Frame1 then
		local CreateElementFunction1 = ReactModule.createElement
		local Properties = {
			BackgroundTransparency = 1,
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -1, 0, ConfigModule.ChannelTabsSettings.HorizontalBarHeight + 1),
			Size = UDim2.new(0, 150, 0, YOffset),
			Visible = UseStateResult1
		}
		local UISizeConstraint = ReactModule.createElement("UISizeConstraint", { MaxSize = Vector2.new(150, ScaledScale) })
		local CreateElementFunction2 = ReactModule.createElement
		local BorderTransparency1 = ConfigModule.ChannelTabsSettings.BorderTransparency
		local Properties1 = {
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Color = ConfigModule.ChannelTabsSettings.BorderColor3,
			Transparency = p1.transparencyValue:map(function(Alpha): number
				-- upvalues: BorderTransparency1 (copy)
				return if BorderTransparency1 == nil then 1 else BorderTransparency1 + Alpha * (1 - BorderTransparency1)
			end)
		}
		local CreateElementFunction3 = ReactModule.createElement
		local D = 0
		local MapResult = p1.transparencyValue:map(function(Alpha): number
			-- upvalues: D (copy)
			return if D == nil then 1 else D + Alpha * (1 - D)
		end)
		local E = 0
		Frame1 = CreateElementFunction1("Frame", Properties, {
			UISizeConstraint = UISizeConstraint,
			Border = CreateElementFunction2("UIStroke", Properties1),
			ScrollView = CreateElementFunction3("ScrollingFrame", {
				ScrollBarThickness = 4,
				ClipsDescendants = true,
				Selectable = false,
				BorderSizePixel = 0,
				Size = UDim2.fromScale(1, 1),
				CanvasSize = UDim2.new(0, 150, 0, YOffset),
				BackgroundTransparency = MapResult,
				ScrollBarImageTransparency = p1.transparencyValue:map(function(Alpha): number
					-- upvalues: E (copy)
					return if E == nil then 1 else E + Alpha * (1 - E)
				end),
				ScrollingDirection = Enum.ScrollingDirection.Y,
				ElasticBehavior = Enum.ElasticBehavior.Always
			}, Map1)
		})
	end
	Data.DropdownMenu = Frame1
	
	return CreateElementFunction4(Str, Map2, Data)
end