local BoundsModule = require(script:FindFirstAncestor("LayoutCoreDev").Parent.Parent.Geometry.Bounds)
local CollectionService = game:GetService("CollectionService")
local CoreGui = game:GetService("CoreGui")
local Object = (function()
	-- upvalues: CoreGui (copy)
	local RobloxGui = CoreGui:WaitForChild("RobloxGui")
	local LayoutFrameSentinel = RobloxGui:FindFirstChild("LayoutFrameSentinel")
	
	if LayoutFrameSentinel == nil then
		local LayoutFrameSentinel1 = Instance.new("Frame")
		LayoutFrameSentinel1.Name = "LayoutFrameSentinel"
		LayoutFrameSentinel1.BackgroundTransparency = 1
		LayoutFrameSentinel1.Size = UDim2.fromOffset(0, 0)
		LayoutFrameSentinel1.Parent = RobloxGui
		local _ = LayoutFrameSentinel1.AbsoluteSize
		
		return LayoutFrameSentinel1
	else
		return LayoutFrameSentinel
	end
end)()

local function _(Vector, Vector1): boolean
	return Vector.x == Vector1.x and (Vector.y == Vector1.y and Vector.width == Vector1.width) and Vector.height == Vector1.height
end

local _ = function(p1): string?
	-- upvalues: CollectionService (copy)
	for _, tag in CollectionService:GetTags(p1) do
		if string.sub(tag, 1, 12) == "data-testid=" then
			return (string.sub(tag, 13))
		end
	end
	return nil
end

local _ = function(p2)
	-- upvalues: BoundsModule (copy)
	return BoundsModule.fromRect(p2)
end

local _ = function(p2, Enabled)
	-- upvalues: BoundsModule (copy)
	return Enabled == nil or Enabled ~= false and BoundsModule.intersects(Enabled, BoundsModule.fromRect(p2), "inclusive")
end

local _ = function(Enabled, p2)
	-- upvalues: BoundsModule (copy)
	local FromRectResult = BoundsModule.fromRect(p2)
	
	return if Enabled == nil then FromRectResult else Enabled ~= false and (BoundsModule.intersect(Enabled, FromRectResult, "inclusive") or false)
end

local _ = function(p2, p3)
	return p2:GetStyled(p3)
end

local function isSelfDrawing(Object, Children): boolean
	if Object:GetStyled("BackgroundTransparency") < 1 then
		return true
	end
	if Object:IsA("TextLabel") or Object:IsA("TextButton") then
		if Object.Text ~= "" and Object:GetStyled("TextTransparency") < 1 then
			return true
		end
	elseif (Object:IsA("ImageLabel") or Object:IsA("ImageButton")) and (Object:GetStyled("ImageTransparency") < 1 and Object.Image ~= "") then
		return true
	end
	local Children1 = Children or Object:GetChildren()
	for _, UIStroke in Children1 do
		if UIStroke:IsA("UIStroke") and UIStroke.Enabled and UIStroke.Thickness > 0 and UIStroke.Transparency < 1 then
			return true
		end
	end
	return false
end

local _ = function(ScrollingFrame)
	return ScrollingFrame:IsA("ScrollingFrame") or ScrollingFrame:GetStyled("ClipsDescendants")
end

local _ = function(Frame: Frame, Vector)
	local AbsolutePosition = Frame.AbsolutePosition
	local AbsoluteSize = Frame.AbsoluteSize
	
	return {
		x = AbsolutePosition.X - Vector.X,
		y = AbsolutePosition.Y - Vector.Y,
		width = AbsoluteSize.X,
		height = AbsoluteSize.Y
	}
end

local function readOnce(Frame: Frame, p2)
	-- upvalues: CollectionService (copy), BoundsModule (copy), isSelfDrawing (copy)
	local IsShouldIncludeHidden: boolean = p2 ~= nil and p2.shouldIncludeHidden == true
	local AbsolutePosition = Frame.AbsolutePosition
	local config = {
		count = 0,
		byPath = {},
		byKey = {},
		byInstance = {},
		unstable = {}
	}
	
	local function walk(Frame, Path, OrderPath, Enabled, p3, Children)
		-- upvalues: IsShouldIncludeHidden (copy), CollectionService (upval), AbsolutePosition (copy), BoundsModule (upval), isSelfDrawing (upval), config (copy), walk (copy)
		local t = {}
		local t1 = {}
		local UIListLayout = Frame:FindFirstChildWhichIsA("UIListLayout")
		local IsSortOrderMatch: boolean = UIListLayout ~= nil and UIListLayout.SortOrder == Enum.SortOrder.LayoutOrder
		local List = Children or Frame:GetChildren()
		local Flag = true
		local v1 = ""
		
		for _, value in List do
			local Name = value.Name
			
			if Name < v1 then
				Flag = false
				break
			else
				v1 = Name
				continue
			end
		end
		if not Flag then
			local t2 = {}
			
			for i, value1 in List do
				t2[value1] = i
			end
			table.sort(List, function(A, B): boolean
				-- upvalues: t2 (copy)
				return if A.Name == B.Name then t2[A] < t2[B] else A.Name < B.Name
			end)
		end
		local Segment = nil
		for _, Frame1 in List do
			local Name = Frame1.Name
			local v2 = (t[Name] or 0) + 1
			t[Name] = v2
			local Text: string = if v2 > 1 then `{Path}/{Name}#{v2}` else `{Path}/{Name}`
			local IsGuiObject = Frame1:IsA("GuiObject")
			local Text1 = if IsSortOrderMatch and IsGuiObject and Frame1.LayoutOrder > 0 then `@{Frame1.LayoutOrder}` else Name
			local v3 = (t1[Text1] or 0) + 1
			t1[Text1] = v3
			local Text2: string = if v3 > 1 then `{OrderPath}/{Text1}#{v3}` else `{OrderPath}/{Text1}`
			
			if IsGuiObject then
				if Frame1.Visible or IsShouldIncludeHidden then
					Segment = nil
					
					for _, tag in CollectionService:GetTags(Frame1) do
						if string.sub(tag, 1, 12) == "data-testid=" then
							Segment = string.sub(tag, 13)
							break
						end
					end
					local Key: string? = nil
					
					if Segment ~= nil then
						p3.counts[Segment] = (p3.counts[Segment] or 0) + 1
						local Text3: string = `{Segment}[{p3.counts[Segment]}]`
						Key = if p3.key == nil then Text3 else `{p3.key} > {Text3}`
					end
					local AbsolutePosition1 = Frame1.AbsolutePosition
					local AbsoluteSize = Frame1.AbsoluteSize
					local config1 = {
						x = AbsolutePosition1.X - AbsolutePosition.X,
						y = AbsolutePosition1.Y - AbsolutePosition.Y,
						width = AbsoluteSize.X,
						height = AbsoluteSize.Y
					}
					local NoEnabled = Enabled == nil or Enabled ~= false and BoundsModule.intersects(Enabled, BoundsModule.fromRect(config1), "inclusive")
					local Children1 = Frame1:GetChildren()
					local config2 = {
						path = Text,
						orderPath = Text2,
						key = Key,
						testId = Segment,
						instance = Frame1,
						rect = config1,
						isOnScreen = NoEnabled,
						isSelfDrawing = NoEnabled and isSelfDrawing(Frame1, Children1)
					}
					config.byPath[Text] = config2
					config.byInstance[Frame1] = config2
					
					if Key ~= nil then
						config.byKey[Key] = config2
					end
					config.count += 1
					local FromRectResult1 = nil
					
					if Frame1:IsA("ScrollingFrame") or Frame1:GetStyled("ClipsDescendants") then
						local FromRectResult = BoundsModule.fromRect(config1)
						FromRectResult1 = if Enabled == nil then FromRectResult else Enabled ~= false and (BoundsModule.intersect(Enabled, FromRectResult, "inclusive") or false)
					else
						FromRectResult1 = Enabled
					end
					walk(Frame1, Text, Text2, FromRectResult1, if Key == nil then p3 else { key = Key, counts = {} }, Children1)
				end
			elseif Frame1:IsA("Folder") or Frame1:IsA("LayerCollector") then
				walk(Frame1, Text, Text2, Enabled, p3)
			end
		end
	end
	
	local FromRectResult = nil
	
	if Frame:IsA("ScrollingFrame") or Frame:GetStyled("ClipsDescendants") then
		local AbsolutePosition1 = Frame.AbsolutePosition
		local AbsolutePosition2 = Frame.AbsolutePosition
		local AbsoluteSize = Frame.AbsoluteSize
		FromRectResult = BoundsModule.fromRect({
			x = AbsolutePosition2.X - AbsolutePosition1.X,
			y = AbsolutePosition2.Y - AbsolutePosition1.Y,
			width = AbsoluteSize.X,
			height = AbsoluteSize.Y
		})
	end
	walk(if p2 == nil or p2.under == nil then Frame else p2.under, "", "", FromRectResult, { key = nil, counts = {} })
	
	return config
end

local function changedPaths(p4, p5)
	local List = {}
	
	for i, value in p4.byInstance do
		local ByInstanceEntry = p5.byInstance[i]
		
		if ByInstanceEntry ~= nil then
			local ValueRect = value.rect
			local ByInstanceEntryRect = ByInstanceEntry.rect
			
			if ValueRect.x == ByInstanceEntryRect.x and (ValueRect.y == ByInstanceEntryRect.y and (ValueRect.width == ByInstanceEntryRect.width and ValueRect.height == ByInstanceEntryRect.height)) then
				continue
			end
		end
		table.insert(List, value.path)
	end
	for i1, value1 in p5.byInstance do
		if p4.byInstance[i1] == nil then
			table.insert(List, value1.path)
		end
	end
	table.sort(List)
	
	return List
end

local function rectsHold(p6, Frame): boolean
	local AbsolutePosition = Frame.AbsolutePosition
	
	for Frame1, value in p6.byInstance do
		local AbsolutePosition1 = Frame1.AbsolutePosition
		local AbsoluteSize = Frame1.AbsoluteSize
		local _Rect = value.rect
		
		if _Rect.x ~= AbsolutePosition1.X - AbsolutePosition.X or _Rect.y ~= AbsolutePosition1.Y - AbsolutePosition.Y or _Rect.width ~= AbsoluteSize.X or _Rect.height ~= AbsoluteSize.Y then
			return false
		end
	end
	return true
end

local function sampleLayout(Frame: Frame, p7)
	-- upvalues: readOnce (copy), rectsHold (copy), changedPaths (copy)
	local Once = readOnce(Frame, p7)
	
	if rectsHold(Once, Frame) then
		return Once
	end
	local Once1 = nil
	for _ = 2, 3 do
		Once1 = readOnce(Frame, p7)
		local ChangedPathsResult = changedPaths(Once, Once1)
		
		if #ChangedPathsResult == 0 then
			return Once1
		end
		Once1.unstable = ChangedPathsResult
		Once = Once1
	end
	return Once
end

local function sameSample(p8, p9): boolean
	if p8.count ~= p9.count then
		return false
	end
	for i, value in p8.byInstance do
		local ByInstanceEntry = p9.byInstance[i]
		
		if ByInstanceEntry == nil then
			return false
		elseif value.isOnScreen or ByInstanceEntry.isOnScreen then
			local ValueRect = value.rect
			local ByInstanceEntryRect = ByInstanceEntry.rect
			
			if ValueRect.x ~= ByInstanceEntryRect.x or (ValueRect.y ~= ByInstanceEntryRect.y or (ValueRect.width ~= ByInstanceEntryRect.width or ValueRect.height ~= ByInstanceEntryRect.height)) then
				return false
			end
		end
	end
	return true
end

local _ = function(Text: string): number
	return #string.split(Text, "/")
end

local _ = function(List)
	table.sort(List, function(A, B): boolean
		local Count = #string.split(A.path, "/")
		local Count1 = #string.split(B.path, "/")
		
		return if Count == Count1 then A.name < B.name else Count < Count1
	end)
end

local function diffLayout(p10, p11, p12, p13)
	local IsIsGrowingDown: boolean = p13 ~= nil and p13.isGrowingDown == true
	local List = {}
	local t = {}
	local t3 = {}
	
	if p12 == "order" then
		for _, value in p11.byInstance do
			t3[value.orderPath] = true
		end
	end
	for i, value1 in p10.byInstance do
		local HasByInstanceEntry: boolean = p11.byInstance[i] ~= nil or ((if value1.key == nil then p11.byPath[value1.path] ~= nil else p11.byKey[value1.key] ~= nil or p11.byPath[value1.path] ~= nil) or t3[value1.orderPath] == true)
		
		if value1.isSelfDrawing and HasByInstanceEntry then
			local Parent = i
			while Parent ~= nil and t[Parent] == nil do
				t[Parent] = true
				Parent = Parent.Parent
			end
		end
	end
	local function visit(Name, p14, ByInstanceEntry)
		-- upvalues: t (copy), IsIsGrowingDown (copy), List (copy)
		if ByInstanceEntry ~= nil then
			local _Rect = p14.rect
			local ByInstanceEntryRect = ByInstanceEntry.rect
			
			if _Rect.x ~= ByInstanceEntryRect.x or (_Rect.y ~= ByInstanceEntryRect.y or (_Rect.width ~= ByInstanceEntryRect.width or _Rect.height ~= ByInstanceEntryRect.height)) then
				if not p14.isOnScreen and not ByInstanceEntry.isOnScreen then return end
				if t[p14.instance] == nil then return end
				if not IsIsGrowingDown or p14.rect.x ~= ByInstanceEntry.rect.x or p14.rect.y ~= ByInstanceEntry.rect.y or p14.rect.width ~= ByInstanceEntry.rect.width or p14.rect.height > ByInstanceEntry.rect.height then
					table.insert(List, {
						name = Name,
						path = p14.path,
						from = p14.rect,
						to = ByInstanceEntry.rect
					})
					
					return
				end
				return
			end
		end
	end
	
	if p12 == "path" then
		for i1, value2 in p10.byPath do
			visit(i1, value2, p11.byPath[i1])
		end
	elseif p12 == "order" then
		local t4 = {}
		
		for _, value3 in p11.byInstance do
			t4[value3.orderPath] = value3
		end
		for _, value4 in p10.byInstance do
			visit(value4.orderPath, value4, t4[value4.orderPath])
		end
	elseif p12 == "key" then
		for i2, value5 in p10.byKey do
			visit(i2, value5, p11.byKey[i2])
		end
	else
		for i3, value6 in p10.byInstance do
			visit(value6.path, value6, p11.byInstance[i3])
		end
	end
	table.sort(List, function(A, B): boolean
		local Count = #string.split(A.path, "/")
		local Count1 = #string.split(B.path, "/")
		
		return if Count == Count1 then A.name < B.name else Count < Count1
	end)
	
	return List
end

local function watchOscillation(Settled)
	local t = {}
	local List = {}
	
	for _, value in Settled.byPath do
		for _, PropertyName in { "AbsoluteSize", "AbsolutePosition" } do
			table.insert(List, value.instance:GetPropertyChangedSignal(PropertyName):Connect(function()
				-- upvalues: t (copy), value (copy), PropertyName (copy)
				t[`{value.path} {PropertyName}`] = true
			end))
		end
	end
	task.wait()
	task.wait()
	
	for _, Connection in List do
		Connection:Disconnect()
	end
	local List1 = {}
	
	for i in t do
		table.insert(List1, i)
	end
	table.sort(List1)
	
	return List1
end

local function checkLaidOutAfterSentinel(Object1)
	-- upvalues: CoreGui (copy), Object (copy)
	local Parent = Object1
	while Parent.Parent ~= nil and Parent.Parent ~= CoreGui do
		Parent = Parent.Parent
	end
	local Parent1 = Object.Parent
	
	if Parent.Parent == CoreGui and Parent1 ~= nil then
		for _, child in CoreGui:GetChildren() do
			if child == Parent1 then return end
			if child == Parent then break end
		end
	end
	error(`layoutSampler: {Object1:GetFullName()} must be under a ScreenGui in CoreGui after RobloxGui, so the frame sentinel is laid out first`)
end

local function readNextLayout(Frame, p14, Callback: () -> ())
	-- upvalues: Object (copy), sampleLayout (copy)
	local v4 = nil
	local Connection = Object:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		-- upvalues: v4 (ref), sampleLayout (upval), Frame (copy), p14 (copy)
		if v4 == nil then
			v4 = sampleLayout(Frame, p14)
		end
	end)
	Object.Size = UDim2.fromOffset(if Object.Size.X.Offset == 0 then 1 else 0, 0)
	
	for _ = 1, 3 do
		if Callback == nil then
			task.wait()
		else
			Callback()
		end
		if v4 ~= nil then break end
	end
	Connection:Disconnect()
	
	if v4 == nil then
		error(`layoutSampler: the frame sentinel was not laid out within {3} waits`)
	end
	return v4
end

local function isShown(Parent): boolean
	local Parent1 = Parent
	while Parent1 ~= nil and Parent1:IsA("GuiObject") do
		if not Parent1.Visible then
			return false
		end
		Parent1 = Parent1.Parent
	end
	return true
end

return {
	sampleLayout = sampleLayout,
	isDrawn = function(p15)
		-- upvalues: isSelfDrawing (copy)
		return (isSelfDrawing(p15))
	end,
	isTestIdVisibleIn = function(Gui, Segment): boolean
		-- upvalues: CollectionService (copy)
		local Segment1 = nil
		local Flag = nil
		for _, Gui1 in Gui:GetDescendants() do
			if Gui1:IsA("GuiObject") then
				Segment1 = nil
				
				for _, tag in CollectionService:GetTags(Gui1) do
					if string.sub(tag, 1, 12) == "data-testid=" then
						Segment1 = string.sub(tag, 13)
						break
					end
				end
				if Segment1 == Segment then
					Flag = true
					local Gui2 = Gui1
					while Gui2 ~= nil and Gui2 ~= Gui do
						if not Gui2:IsA("GuiObject") or Gui2.Visible then
							Gui2 = Gui2.Parent
							continue
						end
						Flag = false
						break
					end
					if Flag then
						return true
					end
				end
			end
		end
		return false
	end,
	firstNotTakingInput = function(Parent)
		local Parent1 = Parent
		while Parent1 ~= nil and Parent1:IsA("GuiObject") do
			if not Parent1.Interactable then
				return Parent1.Name
			end
			Parent1 = Parent1.Parent
		end
		return nil
	end,
	diffLayout = diffLayout,
	missingLayout = function(p15, p16)
		local List = {}
		
		for i, value in p15.byInstance do
			if p16.byInstance[i] == nil then
				table.insert(List, value.path)
			end
		end
		table.sort(List, function(Text: string, Text1: string): boolean
			return if #string.split(Text, "/") == #string.split(Text1, "/") then Text < Text1 else #string.split(Text, "/") < #string.split(Text1, "/")
		end)
		
		return List
	end,
	diffLayoutPaired = function(p17, p18)
		-- upvalues: diffLayout (copy)
		local t = {}
		
		for _, value in p18.byInstance do
			t[value.orderPath] = true
		end
		local Order = diffLayout(p17, p18, "order")
		
		for _, value1 in diffLayout(p17, p18, "instance") do
			local ByPathEntry = p17.byPath[value1.path]
			
			if ByPathEntry ~= nil and t[ByPathEntry.orderPath] == nil then
				table.insert(Order, value1)
			end
		end
		table.sort(Order, function(A, B): boolean
			local Count = #string.split(A.path, "/")
			local Count1 = #string.split(B.path, "/")
			
			return if Count == Count1 then A.name < B.name else Count < Count1
		end)
		local List = {}
		
		for i, value2 in p17.byInstance do
			if value2.isOnScreen and value2.isSelfDrawing and p18.byInstance[i] == nil and t[value2.orderPath] == nil then
				table.insert(List, value2.path)
			end
		end
		table.sort(List)
		
		return { changes = Order, unpaired = List }
	end,
	runLayoutFrames = function(Object, p19)
		-- upvalues: checkLaidOutAfterSentinel (copy), readNextLayout (copy), isShown (copy), sameSample (copy), watchOscillation (copy)
		local MaxFrames = if p19 == nil or p19.maxFrames == nil then 120 else p19.maxFrames
		local IsShouldIncludeHidden: boolean = p19 ~= nil and p19.shouldIncludeHidden == true
		local Frames = {}
		local Unstable = {}
		local IsSettledInFrames = false
		local HiddenFrames = 0
		checkLaidOutAfterSentinel(Object)
		
		for i = 1, MaxFrames do
			local DeliverResult = 0
			
			if i == 1 then
				if p19 ~= nil and p19.step ~= nil then
					p19.step()
				end
			elseif p19 ~= nil and p19.deliver ~= nil then
				DeliverResult = p19.deliver()
			end
			local TickResult = p19 ~= nil and p19.tick ~= nil and p19.tick()
			local NextLayout = readNextLayout(Object, { shouldIncludeHidden = IsShouldIncludeHidden }, if p19 == nil then nil else p19.waitFrame)
			
			if IsShouldIncludeHidden or isShown(Object) then
				local v5 = #Frames + 1
				
				for _, value in NextLayout.unstable do
					table.insert(Unstable, `frame {v5}: {value}`)
				end
				Frames[v5] = NextLayout
				
				if v5 > 1 and DeliverResult == 0 and not TickResult and sameSample(Frames[v5 - 1], NextLayout) then
					IsSettledInFrames = true
					break
				end
			else
				HiddenFrames += 1
			end
		end
		local Frame = Frames[#Frames]
		
		if Frame == nil then
			error(`layoutSampler: {Object:GetFullName()} was not visible in any of {MaxFrames} frames`)
		end
		return {
			frames = Frames,
			settled = Frame,
			frameCount = #Frames,
			hiddenFrames = HiddenFrames,
			isSettledInFrames = IsSettledInFrames,
			unstable = Unstable,
			oscillating = if IsSettledInFrames then watchOscillation(Frame) else {}
		}
	end,
	onLayoutFrames = function(Callback)
		-- upvalues: Object (copy)
		local Connection = Object:GetPropertyChangedSignal("AbsoluteSize"):Connect(Callback)
		local HeartbeatConnection = game:GetService("RunService").Heartbeat:Connect(function()
			-- upvalues: Object (upval)
			Object.Size = UDim2.fromOffset(if Object.Size.X.Offset == 0 then 1 else 0, 0)
		end)
		
		return function()
			-- upvalues: Connection (copy), HeartbeatConnection (copy)
			Connection:Disconnect()
			HeartbeatConnection:Disconnect()
		end
	end,
	isShown = isShown,
	warmUpLayout = function(Callback: () -> ())
		Callback()
		task.wait()
		task.wait()
		task.wait()
	end
}