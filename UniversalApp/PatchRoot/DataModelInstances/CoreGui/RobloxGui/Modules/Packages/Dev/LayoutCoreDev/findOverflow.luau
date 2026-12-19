local BoundsModule = require(script:FindFirstAncestor("LayoutCoreDev").Parent.Parent.Geometry.Bounds)
local PaintGeometryModule = require(script.Parent.paintGeometry)
local TOLERANCE = PaintGeometryModule.TOLERANCE
local StyledFunction = PaintGeometryModule.styled
local RectOfFunction = PaintGeometryModule.rectOf
local HasSizeFunction = PaintGeometryModule.hasSize
local ContainsFunction = PaintGeometryModule.contains
local PaintsFunction = PaintGeometryModule.paints

local function _(p1, p2): boolean
	-- upvalues: TOLERANCE (copy)
	return p1.Min.X < p2.Min.X - TOLERANCE or p2.Max.X + TOLERANCE < p1.Max.X
end

local _ = function(p1, p2): boolean
	-- upvalues: TOLERANCE (copy)
	return p1.Min.Y < p2.Min.Y - TOLERANCE or p2.Max.Y + TOLERANCE < p1.Max.Y
end

local _ = function(p1): boolean
	local Parent = p1.Parent
	local Parent1 = if Parent == nil then nil else Parent.Parent
	
	return p1.Name == "Knob" and (Parent ~= nil and (Parent.Name == "Fill" and (Parent1 ~= nil and Parent1.Name == "Bar")))
end

local function intersects(p1, ParentRect): boolean
	-- upvalues: BoundsModule (copy), TOLERANCE (copy)
	local Exclusive = BoundsModule.intersect({ min = p1.Min, max = p1.Max }, { min = ParentRect.Min, max = ParentRect.Max }, "exclusive")
	
	return Exclusive ~= nil and (TOLERANCE < Exclusive.max.X - Exclusive.min.X and TOLERANCE < Exclusive.max.Y - Exclusive.min.Y)
end

local _ = function(p1, p2): boolean
	return p1.Max.X <= p2.Min.X or (p2.Max.X <= p1.Min.X or (p1.Max.Y <= p2.Min.Y or p2.Max.Y <= p1.Min.Y))
end

local function isHalo(ImageLabel): boolean
	-- upvalues: StyledFunction (copy), RectOfFunction (copy), TOLERANCE (copy)
	if not ImageLabel:IsA("ImageLabel") or #ImageLabel:GetChildren() > 0 or StyledFunction(ImageLabel, "Active") then
		return false
	end
	local RectOfResult = RectOfFunction(ImageLabel)
	
	for _, Gui in ImageLabel.Parent:GetChildren() do
		if Gui ~= ImageLabel and Gui:IsA("GuiObject") and ImageLabel.ZIndex < Gui.ZIndex and StyledFunction(Gui, "Visible") then
			local RectOfResult1 = RectOfFunction(Gui)
			local Width = RectOfResult1.Width
			local Height = RectOfResult1.Height
			
			if RectOfResult.Min.X - TOLERANCE <= RectOfResult1.Min.X and RectOfResult.Min.Y - TOLERANCE <= RectOfResult1.Min.Y and RectOfResult1.Max.X <= RectOfResult.Max.X + TOLERANCE and RectOfResult1.Max.Y <= RectOfResult.Max.Y + TOLERANCE and RectOfResult1.Min.X - RectOfResult.Min.X <= Width and RectOfResult.Max.X - RectOfResult1.Max.X <= Width and RectOfResult1.Min.Y - RectOfResult.Min.Y <= Height and RectOfResult.Max.Y - RectOfResult1.Max.Y <= Height then
				return true
			end
		end
	end
	return false
end

local _ = function(Object): boolean
	return Object:FindFirstChildWhichIsA("UIListLayout") ~= nil or Object:FindFirstChildWhichIsA("UIGridLayout") ~= nil
end

local t = {}

local function canMeasure(Family)
	-- upvalues: t (copy)
	if t[Family] == nil then
		local IsSuccessMatch = false
		game:GetService("ContentProvider"):PreloadAsync({ Family }, function(_, AssetFetchStatus)
			-- upvalues: IsSuccessMatch (ref)
			IsSuccessMatch = AssetFetchStatus == Enum.AssetFetchStatus.Success
		end)
		t[Family] = IsSuccessMatch
	end
	return t[Family]
end

local function scaleOn(Label): number
	-- upvalues: StyledFunction (copy)
	local ScaledScale = 1
	
	for _, UIScale in Label:GetChildren() do
		if UIScale:IsA("UIScale") then
			ScaledScale *= StyledFunction(UIScale, "Scale")
		end
	end
	return ScaledScale
end

local list = {
	"FontFace",
	"TextSize",
	"LineHeight",
	"RichText",
	"MaxVisibleGraphemes"
}
local list1 = {
	"PaddingTop",
	"PaddingBottom",
	"PaddingLeft",
	"PaddingRight"
}

local _ = function(p1, p2, List)
	-- upvalues: StyledFunction (copy)
	for _, value in List do
		p2[value] = StyledFunction(p1, value)
	end
end

local function unclippedBounds(Label)
	-- upvalues: StyledFunction (copy), scaleOn (copy), list (copy), list1 (copy)
	if not StyledFunction(Label, "TextWrapped") then
		return Label.TextBounds
	end
	local LayerCollector = Label:FindFirstAncestorWhichIsA("LayerCollector")
	
	if LayerCollector == nil then
		return Label.TextBounds
	end
	local v1 = 1
	local Parent = Label.Parent
	while Parent ~= nil and Parent ~= LayerCollector do
		v1 *= scaleOn(Parent)
		Parent = Parent.Parent
	end
	local LabelClone = Label:Clone()
	
	if LabelClone == nil then
		return Label.TextBounds
	end
	LabelClone:ClearAllChildren()
	local ScaledScaleOnResult = v1 * scaleOn(Label)
	
	for _, value in list do
		LabelClone[value] = StyledFunction(Label, value)
	end
	LabelClone.TextWrapped = true
	
	for _, UIPadding1 in Label:GetChildren() do
		local UIPadding = nil
		
		if UIPadding1:IsA("UIPadding") then
			UIPadding = Instance.new("UIPadding")
			
			for _, value1 in list1 do
				UIPadding[value1] = StyledFunction(UIPadding1, value1)
			end
		end
		if UIPadding ~= nil then
			UIPadding.Parent = LabelClone
		end
	end
	local Scale = Instance.new("UIScale")
	Scale.Scale = ScaledScaleOnResult
	Scale.Parent = LabelClone
	LabelClone.Position = UDim2.new()
	LabelClone.Size = UDim2.fromOffset(Label.AbsoluteSize.X / ScaledScaleOnResult, 0)
	LabelClone.AutomaticSize = Enum.AutomaticSize.Y
	LabelClone.Parent = LayerCollector
	local _Vector2 = Vector2.new(LabelClone.TextBounds.X, LabelClone.AbsoluteSize.Y)
	LabelClone:Destroy()
	
	return _Vector2
end

local function textOverflows(Label): boolean
	-- upvalues: StyledFunction (copy), canMeasure (copy), unclippedBounds (copy), TOLERANCE (copy)
	if not Label:IsA("TextLabel") and not Label:IsA("TextButton") and not Label:IsA("TextBox") then
		return false
	elseif Label.Text == "" or Label.TextFits or StyledFunction(Label, "TextTruncate") ~= Enum.TextTruncate.None or not canMeasure(Label.FontFace.Family) then
		return false
	else
		local UnclippedBoundsResult = unclippedBounds(Label)
		
		return Label.AbsoluteSize.X + TOLERANCE < UnclippedBoundsResult.X or Label.AbsoluteSize.Y + TOLERANCE < UnclippedBoundsResult.Y
	end
end

local _ = function(Object): boolean
	return Object:FindFirstChildWhichIsA("GuiObject", true) == nil
end

return function(p3, p4)
	-- upvalues: StyledFunction (copy), HasSizeFunction (copy), RectOfFunction (copy), TOLERANCE (copy), PaintsFunction (copy), isHalo (copy), ContainsFunction (copy), textOverflows (copy), intersects (copy)
	local t = {}
	local Exempt = p4 and p4.exempt or {}
	for _, value in Exempt do
		t[value] = true
	end
	local IsScreen = if p4 and p4.isScreen ~= nil then p4.isScreen else p3.Parent ~= nil and p3.Parent:IsA("LayerCollector")
	local List = {}
	
	local function _(p5)
		-- upvalues: List (copy)
		table.insert(List, p5)
	end
	
	local v2 = nil
	local v3 = nil
	
	local function visit(Object, Path, p5, p6)
		-- upvalues: StyledFunction (upval), HasSizeFunction (upval), RectOfFunction (upval), v3 (ref), p3 (copy), TOLERANCE (upval), List (copy), PaintsFunction (upval), isHalo (upval), v2 (ref), ContainsFunction (upval), textOverflows (upval), IsScreen (copy), t (copy), visit (copy), intersects (upval)
		local Config = p5
		local v4: Vector2? = p6
		
		if Object:IsA("GuiObject") then
			if not StyledFunction(Object, "Visible") then return end
			if Object:IsA("CanvasGroup") and StyledFunction(Object, "GroupTransparency") >= 1 then return end
			if HasSizeFunction(Object) then
				local RectOfResult = RectOfFunction(Object)
				
				if v3 ~= nil and Object ~= p3 then
					local v5 = v3
					
					if RectOfResult.Max.X <= v5.Min.X or (v5.Max.X <= RectOfResult.Min.X or (RectOfResult.Max.Y <= v5.Min.Y or RectOfResult.Min.Y >= v5.Max.Y)) then return end
				end
				local Parent = Object.Parent
				local Parent1 = if Parent == nil then nil else Parent.Parent
				
				if Object.Name == "Knob" and (Parent ~= nil and (Parent.Name == "Fill" and (Parent1 ~= nil and Parent1.Name == "Bar"))) then
					v4 = Vector2.new(RectOfResult.Width / 2, RectOfResult.Height / 2)
					local Parent2 = Object.Parent.Parent.Parent
					local Parent21 = if Parent2 == nil then nil else Parent2.Parent
					
					if Parent21 ~= nil and Parent21:IsA("GuiObject") then
						local RectOfResult1 = RectOfFunction(Parent21)
						
						if RectOfResult.Min.X < RectOfResult1.Min.X - TOLERANCE or RectOfResult.Max.X > RectOfResult1.Max.X + TOLERANCE then
							table.insert(List, {
								kind = "overflow",
								path = Path,
								rect = RectOfResult,
								parentRect = RectOfFunction(Parent21)
							})
						end
					end
				end
				local Config1 = if p5 ~= nil and v4 ~= nil then {
					rect = Rect.new(p5.rect.Min - v4, p5.rect.Max + v4),
					shouldCheckX = p5.shouldCheckX,
					shouldCheckY = p5.shouldCheckY
				} else p5
				repeat
					if not p5 or not Config1 or not PaintsFunction(Object) or isHalo(Object) then break end
					if Config1.shouldCheckX then
						local ConfigRect = Config1.rect
						
						if RectOfResult.Min.X < ConfigRect.Min.X - TOLERANCE or RectOfResult.Max.X > ConfigRect.Max.X + TOLERANCE then
							if v2 ~= nil and ContainsFunction(RectOfResult, v2) and Object:FindFirstChildWhichIsA("GuiObject", true) == nil then break end
							table.insert(List, {
								kind = "overflow",
								path = Path,
								rect = RectOfResult,
								parentRect = p5.rect
							})
						end
					end
					if not Config1.shouldCheckY then break end
					local ConfigRect = Config1.rect
					
					if RectOfResult.Min.Y >= ConfigRect.Min.Y - TOLERANCE and RectOfResult.Max.Y <= ConfigRect.Max.Y + TOLERANCE then break end
				until true
				if textOverflows(Object) then
					table.insert(List, {
						kind = "text",
						path = Path,
						rect = RectOfResult,
						parentRect = RectOfResult
					})
				end
				if Object == p3 then
					v3 = if IsScreen then RectOfResult else nil
					
					if StyledFunction(Object, "ClipsDescendants") then
						v2 = RectOfResult
					end
				end
				if Object:IsA("ScrollingFrame") then
					local ScrollingDirection = StyledFunction(Object, "ScrollingDirection")
					Config = {
						rect = RectOfResult,
						shouldCheckX = ScrollingDirection == Enum.ScrollingDirection.Y,
						shouldCheckY = ScrollingDirection == Enum.ScrollingDirection.X
					}
				elseif Object == p3 or not StyledFunction(Object, "ClipsDescendants") then
					if Object == p3 or PaintsFunction(Object) then
						Config = {
							shouldCheckX = true,
							shouldCheckY = true,
							rect = RectOfResult
						}
					end
				else
					Config = nil
				end
				if Config ~= p5 then
					v4 = nil
				end
			end
		end
		local List1 = {}
		local HasUIListLayout: boolean = Object:FindFirstChildWhichIsA("UIListLayout") ~= nil or Object:FindFirstChildWhichIsA("UIGridLayout") ~= nil
		for _, Gui in Object:GetChildren() do
			if not t[Gui] then
				local Text: string = `{Path}/{Gui.Name}`
				visit(Gui, Text, Config, v4)
				
				if HasUIListLayout and Gui:IsA("GuiObject") and StyledFunction(Gui, "Visible") and HasSizeFunction(Gui) then
					table.insert(List1, { object = Gui, path = Text })
				end
			end
		end
		for i = 1, #List1 - 1 do
			for i1 = i + 1, #List1 do
				local RectOfResult2 = RectOfFunction(List1[i].object)
				local RectOfResult3 = RectOfFunction(List1[i1].object)
				
				if intersects(RectOfResult2, RectOfResult3) then
					table.insert(List, {
						kind = "overlap",
						path = List1[i].path,
						rect = RectOfResult2,
						parentRect = RectOfResult3,
						other = List1[i1].path
					})
				end
			end
		end
	end
	
	if not t[p3] then
		visit(p3, p3.Name, nil)
	end
	return List
end