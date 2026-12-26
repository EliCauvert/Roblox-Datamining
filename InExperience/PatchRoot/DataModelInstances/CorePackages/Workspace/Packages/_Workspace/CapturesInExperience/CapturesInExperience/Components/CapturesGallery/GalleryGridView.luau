-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.5ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local DashModule = require(Parent1.Dash)
local ReactModule = require(Parent1.React)
local RoactUtilsModule = require(Parent1.RoactUtils)
local RobloxAppHooksModule = require(Parent1.RobloxAppHooks)
local UIBloxModule = require(Parent1.UIBlox)
local UseEffectOnceFunction = RoactUtilsModule.Hooks.useEffectOnce
local UseScreenSizeFunction = RobloxAppHooksModule.useScreenSize
local GridView = UIBloxModule.App.Grid.GridView
local GalleryActionContainerModule = require(Parent.Components.CapturesGallery.GalleryActionContainer)
local GalleryItemModule = require(Parent.Components.CapturesGallery.GalleryItem)
local ShowMoreButtonModule = require(Parent.Components.Common.ShowMoreButton)
local _ = require(Parent.Types)

local function getItemsPerRow(X: number): number --[[ Line: 40 | Recovered 6 calls inlined by the compiler ]]
	return (math.clamp(math.floor(X / 120), 1, 4))
end

local function getGalleryItemSize(Scale, A: number): Vector2
	-- upvalues: getItemsPerRow (copy)
	local ItemsPerRow: number = getItemsPerRow(A)
	local B = A - 4 * (ItemsPerRow - 1)
	local Smallest = math.min(B / ItemsPerRow, B)
	
	return Vector2.new(math.floor(Smallest), (math.floor(Smallest * Scale)))
end

local function getItemsPerPage(YDelta: number, X: number, ItemSize): number --[[ Line: 54 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: getItemsPerRow (copy)
	if YDelta <= 0 then
		return 0
	end
	local FlooredYDelta = math.floor(YDelta / ItemSize.Y)
	
	if YDelta < ItemSize.Y * FlooredYDelta + (FlooredYDelta - 1) * 4 then
		FlooredYDelta -= 1
	end
	return (math.max(FlooredYDelta * getItemsPerRow(X), 8))
end

local function renderGalleryItem(Capture, CaptureIndex)
	-- upvalues: ReactModule (copy), GalleryItemModule (copy)
	return ReactModule.createElement(GalleryItemModule, { capture = Capture, captureIndex = CaptureIndex })
end

return function(Frame)
	-- upvalues: ReactModule (copy), UseScreenSizeFunction (copy), UseEffectOnceFunction (copy), DashModule (copy), GalleryActionContainerModule (copy), GridView (copy), renderGalleryItem (copy), ShowMoreButtonModule (copy), getItemsPerRow (copy), getItemsPerPage (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(Vector2.new(0, 0))
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(0)
	local UseScreenSizeResult = UseScreenSizeFunction()
	local IsUseStateResultBelow = UseStateResult1 < #Frame.captures
	local IsYAbove: boolean = UseStateResult.X > 0 and UseStateResult.Y > 0
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(Frame.AbsoluteSize)
	end, {})
	local ClampedY = math.clamp(UseScreenSizeResult.Y / UseScreenSizeResult.X, 0.42857142857142855, 1)
	local YDelta = UseStateResult.Y - 12 - 40 - 36
	local X: number = UseStateResult.X
	local ItemsPerRow: number = getItemsPerRow(X)
	local XDelta = X - 4 * (ItemsPerRow - 1)
	local Smallest = math.min(XDelta / ItemsPerRow, XDelta)
	local _Vector2 = Vector2.new(math.floor(Smallest), (math.floor(Smallest * ClampedY)))
	local ItemsPerPage: number = getItemsPerPage(YDelta, X, _Vector2)
	if UseStateResult1 > ItemsPerPage then
		local XDelta1 = X - 9
		local ItemsPerRow1: number = getItemsPerRow(XDelta1)
		local XDeltaDelta = XDelta1 - 4 * (ItemsPerRow1 - 1)
		local Smallest1 = math.min(XDeltaDelta / ItemsPerRow1, XDeltaDelta)
		_Vector2 = Vector2.new(math.floor(Smallest1), (math.floor(Smallest1 * ClampedY)))
		local ItemsPerPage1: number = getItemsPerPage(YDelta, XDelta1, _Vector2)
		ItemsPerPage = ItemsPerPage1
	end
	UseEffectOnceFunction(function()
		-- upvalues: UseStateResult2_1 (copy), ItemsPerPage (ref)
		UseStateResult2_1(ItemsPerPage)
	end, ItemsPerPage ~= 0)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult1 (copy), ItemsPerPage (ref), UseStateResult2_1 (copy)
		if UseStateResult1 < ItemsPerPage then
			UseStateResult2_1(ItemsPerPage)
		end
	end, { UseStateResult })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_1 (copy), UseStateResult1 (copy), ItemsPerPage (ref)
		UseStateResult2_1(UseStateResult1 + ItemsPerPage)
	end, { UseStateResult1, ItemsPerPage })
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Frame (copy), UseStateResult1 (copy), DashModule (upval)
		return DashModule.slice(Frame.captures, 1, (math.min(#Frame.captures, UseStateResult1)))
	end, { Frame.captures, UseStateResult1 })
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		LayoutOrder = Frame.LayoutOrder,
		Size = Frame.Size or UDim2.fromScale(1, 1),
		[ReactModule.Change.AbsoluteSize] = UseResult
	}, {
		UIListLayout = ReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			VerticalAlignment = Enum.VerticalAlignment.Top
		}),
		GalleryActionContainer = ReactModule.createElement(GalleryActionContainerModule, {
			isDisabled = false,
			LayoutOrder = 1,
			itemCount = #Frame.captures
		}),
		ScrollingFrame = ReactModule.createElement("ScrollingFrame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			LayoutOrder = 2,
			ScrollBarThickness = 1,
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			CanvasSize = UDim2.fromScale(1, 0),
			ScrollingDirection = Enum.ScrollingDirection.Y,
			Size = UDim2.new(1, 0, 1, -36)
		}, {
			UIListLayout = ReactModule.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Vertical,
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder,
				VerticalAlignment = Enum.VerticalAlignment.Top,
				Padding = UDim.new(0, 12)
			}),
			GridView = IsYAbove and ReactModule.createElement(GridView, {
				LayoutOrder = 1,
				itemPadding = Vector2.new(4, 4),
				items = UseMemoResult,
				itemSize = _Vector2,
				renderItem = renderGalleryItem
			}),
			ShowMoreButton = IsUseStateResultBelow and ReactModule.createElement(ShowMoreButtonModule, {
				LayoutOrder = 2,
				buttonHeight = 40,
				onActivated = UseResult1
			})
		})
	})
end