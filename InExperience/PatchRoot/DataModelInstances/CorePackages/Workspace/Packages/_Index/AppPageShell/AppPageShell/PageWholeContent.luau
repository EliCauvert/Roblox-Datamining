local AppPageShell = script:FindFirstAncestor("AppPageShell")
local Parent = AppPageShell.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseAnimateScrollViewToSelectionFunction = require(Parent.AppBlox).useAnimateScrollViewToSelection
local UseLastInputModeFunction = require(Parent.FocusNavigationUtils).useLastInputMode
local CollectionLayoutStoreProvider = require(Parent.CollectionViews).CollectionLayoutStoreProvider
local _ = require(AppPageShell.PageTypes)
local _ = require(AppPageShell.createPageScrollStore)
local View = FoundationModule.View
local UseTokensFunction = FoundationModule.Hooks.useTokens
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagSduiPageCanvasCollectionLayout = SharedFlagsModule.FFlagSduiPageCanvasCollectionLayout
local IsSubjectToDesktopPoliciesFunction = SharedFlagsModule.isSubjectToDesktopPolicies

return ReactModule.memo(function(p1)
	-- upvalues: FFlagSduiPageCanvasCollectionLayout (copy), ReactModule (copy), UseAnimateScrollViewToSelectionFunction (copy), UseLastInputModeFunction (copy), UseTokensFunction (copy), IsSubjectToDesktopPoliciesFunction (copy), View (copy), CollectionLayoutStoreProvider (copy)
	local ScrollStore = p1.scrollStore
	local Slots = p1.slots
	local ContentTopPadding: number = p1.contentTopPadding
	local ContentBottomPadding: number = p1.contentBottomPadding
	local ChromeDisplacement = p1.chromeDisplacement
	local ScrollingFrameRef = p1.scrollingFrameRef
	local Container = nil
	local v1 = nil
	
	if FFlagSduiPageCanvasCollectionLayout then
		Container, v17 = ReactModule.useState(nil)
	end
	UseAnimateScrollViewToSelectionFunction(ScrollingFrameRef, 0.4)
	local IsNotCursor = UseLastInputModeFunction() ~= "Cursor"
	local UseTokensResult = UseTokensFunction()
	local ScrollBarThickness: number = if IsSubjectToDesktopPoliciesFunction() then 4 else 0
	local UseResult = ReactModule.useCallback(function(Current)
		-- upvalues: ScrollStore (copy), ScrollingFrameRef (copy)
		ScrollStore.setScrollingFrame(Current)
		ScrollingFrameRef.current = Current
	end, { ScrollStore, ScrollingFrameRef })
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: ChromeDisplacement (copy), ContentTopPadding (copy)
		return if ChromeDisplacement == nil then UDim2.new(1, 0, 0, ContentTopPadding or 0) else ChromeDisplacement:map(function(p2): UDim2
			-- upvalues: ContentTopPadding (upval)
			return UDim2.new(1, 0, 0, (ContentTopPadding or 0) + p2)
		end)
	end, { ChromeDisplacement, ContentTopPadding })
	local Element = {
		TopSpacer = if ContentTopPadding and ContentTopPadding > 0 then ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			LayoutOrder = 1,
			Size = UseMemoResult
		}) elseif ChromeDisplacement == nil then nil else ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			LayoutOrder = 1,
			Size = UseMemoResult
		}),
		Content = ReactModule.createElement(View, { tag = "col size-full-0 auto-y", LayoutOrder = 2 }, (ReactModule.useMemo(function()
			-- upvalues: Slots (copy)
			if Slots == nil then
				return nil
			end
			local t = {}
			
			for i, slot in Slots do
				t[`Content{i}`] = slot
			end
			return t
		end, { Slots }))),
		BottomSpacer = if ContentBottomPadding and ContentBottomPadding > 0 then ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			LayoutOrder = 3,
			Size = UDim2.new(1, 0, 0, ContentBottomPadding)
		}) else nil
	}
	
	if FFlagSduiPageCanvasCollectionLayout then
		Element = ReactModule.createElement(CollectionLayoutStoreProvider, { container = Container }, Element)
	end
	return ReactModule.createElement("ScrollingFrame", {
		Size = p1.size or UDim2.fromScale(1, 1),
		LayoutOrder = p1.layoutOrder,
		ZIndex = p1.zIndex,
		AutoLocalize = false,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		CanvasSize = UDim2.new(1, 0, 0, 0),
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ScrollingEnabled = not IsNotCursor,
		Selectable = false,
		ClipsDescendants = true,
		ScrollBarThickness = ScrollBarThickness,
		ScrollBarImageColor3 = UseTokensResult.Color.Shift.Shift_400.Color3,
		ScrollBarImageTransparency = 0,
		ElasticBehavior = Enum.ElasticBehavior.Always,
		[ReactModule.Change.CanvasPosition] = ScrollStore.setCanvasPositionFromScrollingFrame,
		[ReactModule.Change.AbsoluteCanvasSize] = ScrollStore.setExtentsFromScrollingFrame,
		[ReactModule.Change.AbsoluteWindowSize] = ScrollStore.setExtentsFromScrollingFrame,
		ref = UseResult
	}, {
		FlexItem = if p1.flexMode == nil then nil else ReactModule.createElement("UIFlexItem", { FlexMode = p1.flexMode }),
		Canvas = ({
			Canvas = ReactModule.createElement(View, {
				tag = `col size-full-0 auto-y {p1.tag or ""}`,
				ref = if FFlagSduiPageCanvasCollectionLayout then v1 else nil
			}, Element)
		}).Canvas
	})
end)