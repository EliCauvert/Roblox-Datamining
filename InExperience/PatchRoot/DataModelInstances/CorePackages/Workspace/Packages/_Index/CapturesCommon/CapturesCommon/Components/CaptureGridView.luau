-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.0ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local DashModule = require(Parent1.Dash)
local FoundationModule = require(Parent1.Foundation)
local ReactModule = require(Parent1.React)
local GridView = require(Parent1.UIBlox).App.Grid.GridView
local ScrollBarVisibility = FoundationModule.Enums.ScrollBarVisibility
local ScrollView = FoundationModule.ScrollView
local View = FoundationModule.View
local MenuButtonModule = require(Parent.Components.MenuButton)
local _ = require(Parent.Types)
local UseScreenSizeModule = require(Parent.Hooks.useScreenSize)

local function getItemsPerRow(XDelta: number): number --[[ Line: 41 | Recovered 3 calls inlined by the compiler ]]
	return (math.clamp(math.floor(XDelta / 120), 1, 4))
end

local function getGalleryItemSize(ClampedY, XDelta: number): Vector2
	-- upvalues: getItemsPerRow (copy)
	local ItemsPerRow: number = getItemsPerRow(XDelta)
	local XDeltaDelta = XDelta - 4 * (ItemsPerRow - 1)
	local Smallest = math.min(XDeltaDelta / ItemsPerRow, XDeltaDelta)
	
	return Vector2.new(math.floor(Smallest), (math.floor(Smallest * ClampedY)))
end

local function getItemsPerPage(A: number, B: number, Vector): number
	-- upvalues: getItemsPerRow (copy)
	if A <= 0 then
		return 0
	end
	local FlooredY = math.floor(A / Vector.Y)
	
	if A < Vector.Y * FlooredY + (FlooredY - 1) * 4 then
		FlooredY -= 1
	end
	return (math.max(FlooredY * getItemsPerRow(B), 8))
end

return function(p1)
	-- upvalues: ReactModule (copy), UseScreenSizeModule (copy), getGalleryItemSize (copy), DashModule (copy), View (copy), ScrollView (copy), ScrollBarVisibility (copy), GridView (copy), MenuButtonModule (copy), getItemsPerRow (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(Vector2.new(0, 0))
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(0)
	local UseScreenSizeModuleResult = UseScreenSizeModule()
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(Frame.AbsoluteSize)
	end, {})
	local IsYAbove: boolean = UseStateResult.X > 0 and UseStateResult.Y > 0
	local IsUseStateResultBelow: boolean = p1.shouldShowShowMoreButton and UseStateResult1 < #p1.captures
	local ClampedY = math.clamp(UseScreenSizeModuleResult.Y / UseScreenSizeModuleResult.X, 0.42857142857142855, 1)
	local YDelta = UseStateResult.Y - 12 - 40 - 36
	local XDelta = UseStateResult.X - 12 - 8
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: getGalleryItemSize (upval), ClampedY (ref), XDelta (copy)
		return getGalleryItemSize(ClampedY, XDelta)
	end, { ClampedY, XDelta })
	local UseMemoResult1 = ReactModule.useMemo(function(): number
		-- upvalues: YDelta (copy), XDelta (copy), UseMemoResult (copy), getItemsPerRow (upval)
		if YDelta <= 0 then
			return 0
		end
		local FlooredYDelta = math.floor(YDelta / UseMemoResult.Y)
		
		if YDelta < UseMemoResult.Y * FlooredYDelta + (FlooredYDelta - 1) * 4 then
			FlooredYDelta -= 1
		end
		return (math.max(FlooredYDelta * getItemsPerRow(XDelta), 8))
	end, { YDelta, XDelta, UseMemoResult })
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult1 (copy), UseMemoResult1 (copy), UseStateResult2_1 (copy)
		if UseStateResult1 < UseMemoResult1 then
			UseStateResult2_1(UseMemoResult1)
		end
	end, { UseStateResult, UseMemoResult1, UseStateResult1 })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_1 (copy), UseStateResult1 (copy), UseMemoResult1 (copy)
		UseStateResult2_1(UseStateResult1 + UseMemoResult1)
	end, { UseStateResult1, UseMemoResult1 })
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: IsUseStateResultBelow (copy), p1 (copy), UseStateResult1 (copy), DashModule (upval)
		if IsUseStateResultBelow then
			return DashModule.slice(p1.captures, 1, (math.min(#p1.captures, UseStateResult1)))
		else
			return p1.captures
		end
	end, { p1.captures, IsUseStateResultBelow, UseStateResult1 })
	
	return ReactModule.createElement(View, {
		BorderSizePixel = 0,
		tag = "bg-surface-0",
		onAbsoluteSizeChanged = UseResult,
		Position = if p1.position then p1.position else UDim2.fromOffset(0, 0),
		Size = if p1.size then p1.size else UDim2.fromScale(1, 1)
	}, {
		CaptureGridViewContainer = ReactModule.createElement(View, {
			tag = "bg-action-subtle size-full gap-xsmall col align-x-center align-y-top shrink"
		}, {
			Header = p1.header,
			ScrollView = ReactModule.createElement(ScrollView, {
				BorderSizePixel = 0,
				tag = "auto-y size-full-0 gap-xsmall col align-x-center align-y-top shrink padding-x-xsmall",
				LayoutOrder = if p1.layoutOrder then p1.layoutOrder else 1,
				scroll = {
					AutomaticCanvasSize = Enum.AutomaticSize.Y,
					CanvasSize = UDim2.fromScale(1, 0),
					ScrollingDirection = Enum.ScrollingDirection.Y,
					scrollBarVisibility = ScrollBarVisibility.Auto
				}
			}, {
				GridView = if IsYAbove then ReactModule.createElement(GridView, {
					LayoutOrder = 1,
					itemPadding = Vector2.new(4, 4),
					items = UseMemoResult2,
					itemSize = UseMemoResult,
					renderItem = p1.renderItem
				}) else nil,
				ShowMore = if IsUseStateResultBelow then ReactModule.createElement(MenuButtonModule, {
					buttonHeight = 40,
					LayoutOrder = 2,
					text = "Show More",
					onActivated = UseResult1
				}) else nil
			})
		})
	})
end