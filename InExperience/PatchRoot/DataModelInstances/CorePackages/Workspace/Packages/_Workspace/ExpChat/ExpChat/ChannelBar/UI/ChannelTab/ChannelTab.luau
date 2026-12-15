local Players = game:GetService("Players")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ConfigModule = require(ExpChat.Config)
local ReactModule = require(Parent.React)
local Dictionary = require(Parent.llama).Dictionary
local UIBloxModule = require(Parent.UIBlox)
local ChannelTabDisplayLabel = require(Parent.ExpChatShared).ChannelTabDisplayLabel
local CursorKind = UIBloxModule.App.SelectionImage.CursorKind
local Interactable = UIBloxModule.Core.Control.Interactable
local UseSelectionCursorFunction = UIBloxModule.App.SelectionImage.useSelectionCursor
local TextService = game:GetService("TextService")
local LocalizationModule = require(ExpChat.Localization)
local GetUnreadIndicatorLayoutModule = require(script.Parent.getUnreadIndicatorLayout)
local UseTabImpressionModule = require(script.Parent.useTabImpression)
local FFlagExpChatGlobalTabDefaultModule = require(ExpChat.Flags.FFlagExpChatGlobalTabDefault)
local FFlagExpChatMemoizeChannelBarModule = require(ExpChat.Flags.FFlagExpChatMemoizeChannelBar)
local _Color3 = Color3.fromRGB(255, 255, 255)
local config = {
	channelName = "",
	hasUnreadMessages = false,
	isDividerVisible = false,
	isTabCollapsed = false,
	isTabSelected = false,
	tabIndex = 1,
	isTabVisibleToUser = true,
	isLayoutReady = true,
	onTabSelected = nil,
	setTransparency = nil
}

local function createUnreadDot(Position, SetTransparencyResult)
	-- upvalues: ReactModule (copy), ConfigModule (copy)
	return ReactModule.createElement("Frame", {
		BorderSizePixel = 0,
		Size = UDim2.new(0, 8, 0, 8),
		Position = Position,
		AnchorPoint = Vector2.new(1, 0.5),
		BackgroundColor3 = ConfigModule.ChannelTabsSettings.UnreadDotColor3,
		BackgroundTransparency = SetTransparencyResult
	}, {
		UICorner = ReactModule.createElement("UICorner", { CornerRadius = UDim.new(1, 0) })
	})
end

local function ChannelTab(p1)
	-- upvalues: Dictionary (copy), config (copy), UseTabImpressionModule (copy), FFlagExpChatGlobalTabDefaultModule (copy), LocalizationModule (copy), ChannelTabDisplayLabel (copy), Players (copy), ReactModule (copy), UseSelectionCursorFunction (copy), CursorKind (copy), TextService (copy), GetUnreadIndicatorLayoutModule (copy), FFlagExpChatMemoizeChannelBarModule (copy), Interactable (copy), createUnreadDot (copy), _Color3 (copy), ConfigModule (copy)
	local JoinResult = Dictionary.join(config, p1)
	UseTabImpressionModule({
		enabled = JoinResult.isLayoutReady,
		name = JoinResult.channelName,
		tabType = JoinResult.tabType,
		index = JoinResult.tabIndex,
		inOverflow = JoinResult.isTabCollapsed,
		visible = JoinResult.isTabVisibleToUser,
		hasUnreadMessages = JoinResult.hasUnreadMessages,
		isSelected = if FFlagExpChatGlobalTabDefaultModule then JoinResult.isTabSelected else nil
	})
	local DisplayLabel = ChannelTabDisplayLabel.getDisplayLabel(JoinResult.tabType, JoinResult.channelName, JoinResult.textChannel, Players.LocalPlayer, (LocalizationModule.useLocalization(ChannelTabDisplayLabel.LocalizationKeys)))
	local UseStateResult, UseStateResult2 = ReactModule.useState(JoinResult.channelTabsSettings.BackgroundColor3)
	local UseSelectionCursorResult = UseSelectionCursorFunction(CursorKind.RoundedSlot)
	local NoIsTabCollapsed: boolean = JoinResult.hasUnreadMessages and not JoinResult.isTabCollapsed
	local MapResult = nil
	local MapResult1 = nil
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(nil)
	local UseBindingResult1, UseBindingResult2_1 = ReactModule.useBinding(nil)
	
	local function v32(Frame)
		-- upvalues: UseBindingResult2_1 (copy)
		UseBindingResult2_1(Frame.AbsoluteSize.X)
	end
	
	ReactModule.useEffect(function()
		-- upvalues: UseBindingResult2 (copy), JoinResult (copy), DisplayLabel (copy), TextService (upval)
		UseBindingResult2(nil)
		
		if not JoinResult.hasUnreadMessages or JoinResult.isTabCollapsed then return end
		local Flag = false
		task.spawn(function()
			-- upvalues: DisplayLabel (upval), JoinResult (upval), TextService (upval), Flag (ref), UseBindingResult2 (upval)
			local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
			GetTextBoundsParams.Text = DisplayLabel
			GetTextBoundsParams.Font = JoinResult.channelTabsSettings.FontFace
			GetTextBoundsParams.Size = JoinResult.channelTabsSettings.TextSize
			GetTextBoundsParams.Width = 1e999
			local Success, Result = pcall(function()
				-- upvalues: TextService (upval), GetTextBoundsParams (copy)
				return TextService:GetTextBoundsAsync(GetTextBoundsParams)
			end)
			
			if Success and not Flag then
				UseBindingResult2((math.ceil(Result.X)))
			end
		end)
		
		return function()
			-- upvalues: Flag (ref)
			Flag = true
		end
	end, {
		JoinResult.channelTabsSettings.FontFace,
		JoinResult.channelTabsSettings.TextSize,
		JoinResult.hasUnreadMessages,
		JoinResult.isTabCollapsed,
		DisplayLabel
	})
	
	if NoIsTabCollapsed then
		local MapResult2 = ReactModule.joinBindings({
			naturalTextWidth = UseBindingResult,
			tabWidth = UseBindingResult1
		}):map(function(p2)
			-- upvalues: GetUnreadIndicatorLayoutModule (upval), JoinResult (copy)
			return GetUnreadIndicatorLayoutModule(JoinResult.hasUnreadMessages, JoinResult.isTabCollapsed, p2.tabWidth, p2.naturalTextWidth, 12, 8, 8)
		end)
		MapResult = MapResult2:map(function(p2): UDim2
			return if p2 then UDim2.new(0, p2.textWidth, 1, 0) else UDim2.new(1, -40, 1, 0)
		end)
		MapResult1 = MapResult2:map(function(p2): UDim2
			return if p2 then UDim2.fromOffset(p2.textLeft, 0) else UDim2.fromOffset(28, 0)
		end)
	end
	return ReactModule.createElement(Interactable, {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = JoinResult.isTabCollapsed and JoinResult.setTransparency(JoinResult.channelTabsSettings.BackgroundTransparency) or 1,
		BackgroundColor3 = JoinResult.isTabCollapsed and UseStateResult or JoinResult.channelTabsSettings.BackgroundColor3,
		BorderSizePixel = 0,
		ref = if FFlagExpChatMemoizeChannelBarModule then ReactModule.useCallback(function(p2)
			-- upvalues: JoinResult (copy)
			if JoinResult.tabRef then
				JoinResult.tabRef(p2, JoinResult.channelName)
			end
		end, { JoinResult.tabRef, JoinResult.channelName }) else JoinResult.tabRef,
		SelectionImageObject = UseSelectionCursorResult,
		onStateChanged = if FFlagExpChatMemoizeChannelBarModule then nil else function() end,
		[ReactModule.Change.AbsoluteSize] = v32,
		[ReactModule.Event.Activated] = if FFlagExpChatMemoizeChannelBarModule then ReactModule.useCallback(function()
			-- upvalues: JoinResult (copy)
			if JoinResult.onTabSelected then
				JoinResult.onTabSelected(JoinResult.channelName)
			end
		end, { JoinResult.onTabSelected, JoinResult.channelName }) else JoinResult.onTabSelected,
		[ReactModule.Event.MouseEnter] = function()
			-- upvalues: JoinResult (copy), UseStateResult2 (copy)
			if JoinResult.isTabCollapsed then
				UseStateResult2(JoinResult.channelTabsSettings.HoverBackgroundColor3)
			end
		end,
		[ReactModule.Event.MouseLeave] = function()
			-- upvalues: JoinResult (copy), UseStateResult2 (copy)
			if JoinResult.isTabCollapsed then
				UseStateResult2(JoinResult.channelTabsSettings.BackgroundColor3)
			end
		end
	}, {
		TextLabel = ReactModule.createElement("TextLabel", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = MapResult or UDim2.fromScale(1, 1),
			Position = MapResult1,
			Text = DisplayLabel,
			FontFace = JoinResult.channelTabsSettings.FontFace,
			TextSize = JoinResult.channelTabsSettings.TextSize,
			TextColor3 = JoinResult.isTabSelected and JoinResult.channelTabsSettings.SelectedTabTextColor3 or JoinResult.channelTabsSettings.TextColor3,
			TextTransparency = JoinResult.setTransparency(0),
			TextStrokeColor3 = JoinResult.channelTabsSettings.TextStrokeColor3,
			TextStrokeTransparency = JoinResult.setTransparency(JoinResult.channelTabsSettings.TextStrokeTransparency),
			TextXAlignment = if NoIsTabCollapsed then Enum.TextXAlignment.Left elseif JoinResult.isTabCollapsed then Enum.TextXAlignment.Left else Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center,
			TextTruncate = Enum.TextTruncate.AtEnd
		}, {
			UIPadding = if NoIsTabCollapsed then nil else ReactModule.createElement("UIPadding", {
				PaddingLeft = UDim.new(0, 12 + (if JoinResult.isTabCollapsed then 4 else 0)),
				PaddingRight = UDim.new(0, 12)
			}),
			UnreadDot = NoIsTabCollapsed and createUnreadDot(UDim2.new(0, -8, 0.5, 0), JoinResult.setTransparency(0))
		}),
		UnreadDot = JoinResult.hasUnreadMessages and (not NoIsTabCollapsed and createUnreadDot(UDim2.new(0, 10, 0.5, 0), JoinResult.setTransparency(0))),
		Highlight = JoinResult.isTabSelected and ReactModule.createElement("Frame", {
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 0, 4),
			Position = UDim2.new(0, 0, 1, -4),
			BackgroundColor3 = _Color3,
			BackgroundTransparency = JoinResult.setTransparency(0)
		}),
		Divider = JoinResult.isDividerVisible and ReactModule.createElement("Frame", {
			BorderSizePixel = 0,
			AnchorPoint = JoinResult.isTabCollapsed and Vector2.new(0, 1) or Vector2.new(0, 0.5),
			Position = JoinResult.isTabCollapsed and UDim2.fromScale(0, 1) or UDim2.fromScale(1, 0.5),
			Size = JoinResult.isTabCollapsed and UDim2.new(1, 0, 0, ConfigModule.ChannelTabsSettings.DividerSize) or UDim2.new(0, ConfigModule.ChannelTabsSettings.DividerSize, 0.8, 0),
			BackgroundTransparency = JoinResult.setTransparency(ConfigModule.ChannelTabsSettings.DividerTransparency),
			BackgroundColor3 = ConfigModule.ChannelTabsSettings.DividerColor3
		})
	})
end

return if FFlagExpChatMemoizeChannelBarModule then ReactModule.memo(ChannelTab) else ChannelTab