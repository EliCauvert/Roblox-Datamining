local PaintGeometryModule = require(script.Parent.paintGeometry)
local TOLERANCE = PaintGeometryModule.TOLERANCE
local StyledFunction = PaintGeometryModule.styled
local RectOfFunction = PaintGeometryModule.rectOf
local HasSizeFunction = PaintGeometryModule.hasSize
local ContainsFunction = PaintGeometryModule.contains
local PaintsFunction = PaintGeometryModule.paints

local function visibleChildren(Object)
	-- upvalues: StyledFunction (copy)
	local Guis = {}
	
	for _, Gui in Object:GetChildren() do
		if Gui:IsA("GuiObject") and StyledFunction(Gui, "Visible") then
			table.insert(Guis, Gui)
		end
	end
	return Guis
end

local function rowsOf(p1)
	-- upvalues: visibleChildren (copy)
	local VisibleChildrenResult = visibleChildren(p1)
	while #VisibleChildrenResult == 1 and #visibleChildren(VisibleChildrenResult[1]) > 0 do
		VisibleChildrenResult = visibleChildren(VisibleChildrenResult[1])
	end
	local Frames = {}
	
	for _, Frame in VisibleChildrenResult do
		if Frame.AbsoluteSize.Y > 0 then
			table.insert(Frames, Frame)
		end
	end
	return Frames
end

return function(p2, p3)
	-- upvalues: StyledFunction (copy), RectOfFunction (copy), rowsOf (copy), ContainsFunction (copy), HasSizeFunction (copy), PaintsFunction (copy), TOLERANCE (copy)
	local List = {}
	local Screen = p3 and p3.screen
	
	if Screen == nil then
		local ScreenGui = p2:FindFirstAncestorWhichIsA("ScreenGui")
		
		if ScreenGui ~= nil then
			Screen = Rect.new(ScreenGui.AbsolutePosition, ScreenGui.AbsolutePosition + ScreenGui.AbsoluteSize)
		end
	end
	local function visit(Object, Path, p4)
		-- upvalues: StyledFunction (upval), RectOfFunction (upval), rowsOf (upval), ContainsFunction (upval), List (copy), HasSizeFunction (upval), PaintsFunction (upval), TOLERANCE (upval), p2 (copy), Screen (ref), visit (copy)
		local Config = p4
		
		if Object:IsA("GuiObject") then
			if not StyledFunction(Object, "Visible") then return end
			if Object:IsA("CanvasGroup") and StyledFunction(Object, "GroupTransparency") >= 1 then return end
			local RectOfResult = RectOfFunction(Object)
			
			if Object:IsA("ScrollingFrame") then
				local RowsOfResult = rowsOf(Object)
				
				if #RowsOfResult > 0 then
					local Flag = false
					
					for _, value in RowsOfResult do
						if ContainsFunction(RectOfResult, RectOfFunction(value)) then
							Flag = true
							break
						end
					end
					if not Flag then
						table.insert(List, {
							kind = "window",
							path = Path,
							rect = RectOfFunction(RowsOfResult[1]),
							parentRect = RectOfResult
						})
					end
				end
			end
			if HasSizeFunction(Object) then
				local IsYBelow: boolean = p4 ~= nil and (p4.scroller and (p4.shouldCheckX and (p4.rect.Max.Y <= RectOfResult.Min.Y or RectOfResult.Max.Y <= p4.rect.Min.Y) or p4.shouldCheckY and (p4.rect.Max.X <= RectOfResult.Min.X or RectOfResult.Max.X <= p4.rect.Min.X)))
				
				if p4 and not IsYBelow and PaintsFunction(Object) and (p4.shouldCheckX and (RectOfResult.Min.X < p4.rect.Min.X - TOLERANCE or p4.rect.Max.X + TOLERANCE < RectOfResult.Max.X) or p4.shouldCheckY and (RectOfResult.Min.Y < p4.rect.Min.Y - TOLERANCE or p4.rect.Max.Y + TOLERANCE < RectOfResult.Max.Y)) then
					table.insert(List, {
						kind = "clipped",
						path = Path,
						rect = RectOfResult,
						parentRect = p4.rect
					})
				end
			end
			if Object:IsA("ScrollingFrame") then
				local ScrollingDirection = StyledFunction(Object, "ScrollingDirection")
				Config = {
					scroller = true,
					rect = RectOfResult,
					shouldCheckX = ScrollingDirection == Enum.ScrollingDirection.Y,
					shouldCheckY = ScrollingDirection == Enum.ScrollingDirection.X
				}
			elseif Object ~= p2 and StyledFunction(Object, "ClipsDescendants") then
				Config = {
					shouldCheckX = true,
					shouldCheckY = true,
					scroller = false,
					rect = RectOfResult
				}
			end
			if Object == p2 and Screen ~= nil and HasSizeFunction(Object) and PaintsFunction(Object) and not ContainsFunction(Screen, RectOfResult) then
				table.insert(List, {
					kind = "offscreen",
					path = Path,
					rect = RectOfResult,
					parentRect = Screen
				})
			end
		end
		for _, child in Object:GetChildren() do
			visit(child, `{Path}/{child.Name}`, Config)
		end
	end
	
	visit(p2, p2.Name, nil)
	
	return List
end