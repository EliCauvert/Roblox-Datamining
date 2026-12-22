local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local DiffLayoutFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).diffLayout
local DiffLayoutPairedFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).diffLayoutPaired
local OnLayoutFramesFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).onLayoutFrames
local SampleLayoutFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).sampleLayout
local CollectionService = game:GetService("CollectionService")

local function isInView(Frame: Frame): boolean
	local ScrollingFrame = Frame:FindFirstAncestorWhichIsA("ScrollingFrame")
	
	if ScrollingFrame == nil then
		return true
	else
		local AbsolutePosition = Frame.AbsolutePosition
		local AbsoluteSize = Frame.AbsoluteSize
		local AbsolutePosition1 = ScrollingFrame.AbsolutePosition
		local AbsoluteWindowSize = ScrollingFrame.AbsoluteWindowSize
		
		return AbsolutePosition.X < AbsolutePosition1.X + AbsoluteWindowSize.X and (AbsolutePosition1.X < AbsolutePosition.X + AbsoluteSize.X and AbsolutePosition.Y < AbsolutePosition1.Y + AbsoluteWindowSize.Y) and AbsolutePosition1.Y < AbsolutePosition.Y + AbsoluteSize.Y
	end
end

local function isRendered(Gui): boolean
	if not Gui:IsDescendantOf(game) then
		return false
	end
	local Gui1 = Gui
	while Gui1 ~= nil do
		if Gui1:IsA("GuiObject") and not Gui1.Visible then
			return false
		end
		Gui1 = Gui1.Parent
	end
	return true
end

return {
	isRendered = isRendered,
	visibleRowYs = function(Frame)
		-- upvalues: CollectionService (copy), isRendered (copy), isInView (copy)
		local List = {}
		
		for _, Frame1 in CollectionService:GetTagged("data-testid=PageListEntry") do
			if Frame1:IsDescendantOf(Frame) and isRendered(Frame1) and isInView(Frame1) then
				table.insert(List, Frame1.AbsolutePosition.Y - Frame.AbsolutePosition.Y + Frame.CanvasPosition.Y)
			end
		end
		table.sort(List)
		
		return List
	end,
	watchShown = function(Object, List)
		-- upvalues: isRendered (copy)
		local Count = 0
		local Connections = {}
		
		local function watch(Descendant)
			-- upvalues: Connections (copy), isRendered (upval), Count (ref)
			if Descendant:IsA("GuiObject") and Connections[Descendant] == nil then
				Connections[Descendant] = Descendant:GetPropertyChangedSignal("Visible"):Connect(function()
					-- upvalues: Descendant (copy), isRendered (upval), Count (upval)
					if Descendant.Visible and isRendered(Descendant) then
						Count += 1
					end
				end)
			end
		end
		
		for _, descendant in Object:GetDescendants() do
			watch(descendant)
		end
		local DescendantAddedConnection = Object.DescendantAdded:Connect(watch)
		table.insert(List, function()
			-- upvalues: DescendantAddedConnection (copy), Connections (copy)
			DescendantAddedConnection:Disconnect()
			
			for _, connection in Connections do
				connection:Disconnect()
			end
		end)
		
		return function(): number
			-- upvalues: Count (ref)
			local Count1: number = Count
			Count = 0
			
			return Count1
		end
	end,
	visibleRowsDetached = function(List)
		local List1 = {}
		
		for i, value in List do
			if value.inView and not value.entry:IsDescendantOf(game) then
				table.insert(List1, `row {i}: in the viewport on its first frame, then detached`)
			end
		end
		return List1
	end,
	watchNewRows = function(List, Callback)
		-- upvalues: OnLayoutFramesFunction (copy), CollectionService (copy), isRendered (copy), SampleLayoutFunction (copy), isInView (copy)
		local List1 = {}
		local t = {}
		table.insert(List, (OnLayoutFramesFunction(function()
			-- upvalues: CollectionService (upval), t (copy), isRendered (upval), Callback (copy), List1 (copy), SampleLayoutFunction (upval), isInView (upval)
			for _, Entry in CollectionService:GetTagged("data-testid=PageListEntry") do
				if not t[Entry] and isRendered(Entry) and Callback(Entry) then
					t[Entry] = true
					table.insert(List1, {
						entry = Entry,
						first = SampleLayoutFunction(Entry),
						inView = isInView(Entry)
					})
				end
			end
		end)))
		
		return List1
	end,
	firstFrameShifts = function(p1, p2, Callback: (any) -> (), Callback1)
		-- upvalues: SampleLayoutFunction (copy), DiffLayoutFunction (copy), DiffLayoutPairedFunction (copy)
		local t = {}
		local v1 = 0
		Callback(function()
			-- upvalues: p2 (copy), p1 (copy), SampleLayoutFunction (upval), t (copy), DiffLayoutFunction (upval), v1 (ref), Callback1 (copy)
			local Flag = false
			
			for i = p2, #p1 do
				local Entry = p1[i].entry
				
				if Entry:IsDescendantOf(game) then
					local SampleLayoutResult = SampleLayoutFunction(Entry)
					local Entry1 = t[Entry]
					
					if Entry1 == nil or #DiffLayoutFunction(Entry1, SampleLayoutResult, "order") > 0 or Entry1.count ~= SampleLayoutResult.count then
						Flag = true
					end
					t[Entry] = SampleLayoutResult
				end
			end
			v1 = if Flag then 0 else v1 + 1
			Callback1(v1 >= 5).toBe(true)
		end)
		local List = {}
		
		for i = p2, #p1 do
			local v2 = p1[i]
			
			if t[v2.entry] ~= nil and v2.entry:IsDescendantOf(game) then
				local DiffLayoutPairedResult = DiffLayoutPairedFunction(v2.first, t[v2.entry])
				
				for _, change in DiffLayoutPairedResult.changes do
					table.insert(List, `row {i} {change.path}: {change.from.x},{change.from.y} {change.from.width}x{change.from.height} -> {change.to.x},{change.to.y} {change.to.width}x{change.to.height}`)
				end
				for _, value in DiffLayoutPairedResult.unpaired do
					table.insert(List, `row {i} {value}: unpaired`)
				end
			end
		end
		return List
	end
}