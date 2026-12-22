local Parent = script:FindFirstAncestor("AppShell").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)
local TraversalModule = require(Parent.AppFocus.traversal)
local FindContentFrameModule = require(script.Parent.findContentFrame)
local GetDefaultControlsModule = require(Parent.AppShell.getDefaultControls)
local GetRowEscapeModule = require(Parent.AppShell.getRowEscape)
local FirstSelectableFunction = require(Parent.AppFocus.Selection).firstSelectable
local GuiService = game:GetService("GuiService")

local function _(Gui, p1)
	return if p1 == "right" then Gui.NextSelectionRight else Gui.NextSelectionLeft
end

local _ = function(p1, p2, NextSelectionLeft)
	if p2 == "right" then
		p1.NextSelectionRight = NextSelectionLeft
		
		return
	else
		p1.NextSelectionLeft = NextSelectionLeft
	end
end

local function getSelectionGroupRowContainer(Frame)
	-- upvalues: TraversalModule (copy)
	local Parent = Frame.Parent
	while Parent ~= nil do
		if Parent:IsA("ScrollingFrame") then
			return Parent
		end
		if Parent:IsA("GuiObject") and TraversalModule.isGroup(Parent) then
			return Parent
		end
		Parent = Parent.Parent
	end
	return nil
end

local function getRowBandContainer(Frame: Frame, Parent)
	local Y = Frame.AbsolutePosition.Y
	local NewY = Y + Frame.AbsoluteSize.Y
	local Y1 = Frame.AbsoluteSize.Y
	local v1 = nil
	local Parent1 = Frame.Parent
	while Parent1 ~= nil and (Parent1 ~= Parent and Parent1:IsA("GuiObject")) do
		local Frame1 = Parent1
		local Y2 = Frame1.AbsolutePosition.Y
		local NewY1 = Y2 + Frame1.AbsoluteSize.Y
		
		if Y2 < Y - Y1 or NewY + Y1 < NewY1 then break end
		v1 = Frame1
		Parent1 = Frame1.Parent
	end
	return v1
end

local function getFocusRowContainer(Frame, UseSignalStateResult, p1)
	-- upvalues: getSelectionGroupRowContainer (copy), getRowBandContainer (copy)
	for _, value in UseSignalStateResult do
		if Frame:IsDescendantOf(value) then
			return value
		end
	end
	return if Frame:FindFirstAncestorWhichIsA("ScrollingFrame") == nil then getRowBandContainer(Frame, p1) else getSelectionGroupRowContainer(Frame)
end

local _ = function(p2, p3, p4, p5)
	-- upvalues: GetDefaultControlsModule (copy), FirstSelectableFunction (copy)
	return GetDefaultControlsModule(p2, p3, p4, p5, true)[1] or FirstSelectableFunction(p5, nil, true)
end

return function(p2, p3, p4)
	-- upvalues: TypedReactModule (copy), GetDefaultControlsModule (copy), FirstSelectableFunction (copy), SignalsReactModule (copy), GuiService (copy), FindContentFrameModule (copy), getFocusRowContainer (copy), GetRowEscapeModule (copy)
	local P17 = p4 or "right"
	local FocusFrames = p2.focusFrames
	local UseResult = TypedReactModule.useCallback(function(p5)
		-- upvalues: p2 (copy), FocusFrames (copy), GetDefaultControlsModule (upval), FirstSelectableFunction (upval)
		local Support = p2.shell.active(p5).regions.support
		local EntriesResultEntry = if Support == nil then nil else FocusFrames.entries(p5)[Support.key]
		local v2 = nil
		
		if Support == nil or EntriesResultEntry == nil then
			v2 = nil
		else
			v2 = GetDefaultControlsModule(FocusFrames, p5, Support.key, EntriesResultEntry, true)[1]
			
			if not v2 then
				return (FirstSelectableFunction(EntriesResultEntry, nil, true))
			end
		end
		return v2
	end, { p2, FocusFrames })
	local UseSignalStateResult = SignalsReactModule.useSignalState(TypedReactModule.useCallback(function(p5)
		-- upvalues: p2 (copy), FocusFrames (copy)
		local Support = p2.shell.active(p5 or false).regions.support
		
		return if Support == nil then nil else FocusFrames.entries(p5 or false)[Support.key]
	end, { p2, FocusFrames }))
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(FocusFrames.headerBars)
	local UseRefResult = TypedReactModule.useRef(nil)
	TypedReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), P17 (copy), GuiService (upval), FindContentFrameModule (upval), p3 (copy), UseResult (copy), getFocusRowContainer (upval), UseSignalStateResult1 (copy), GetRowEscapeModule (upval), UseSignalStateResult (copy)
		local function _()
			-- upvalues: UseRefResult (upval), P17 (upval)
			local Current = UseRefResult.current
			
			if Current ~= nil then
				local Object = Current.object
				
				if (if P17 == "right" then Object.NextSelectionRight else Object.NextSelectionLeft) == Current.target then
					local Object1 = Current.object
					
					if P17 == "right" then
						Object1.NextSelectionRight = nil
					else
						Object1.NextSelectionLeft = nil
					end
				end
				UseRefResult.current = nil
			end
		end
		
		local function onSelectionChanged()
			-- upvalues: GuiService (upval), FindContentFrameModule (upval), p3 (upval), UseResult (upval), UseRefResult (upval), P17 (upval), getFocusRowContainer (upval), UseSignalStateResult1 (upval), GetRowEscapeModule (upval)
			local SelectedCoreObject = GuiService.SelectedCoreObject
			local ContentFrameModule = if SelectedCoreObject == nil then nil else FindContentFrameModule(SelectedCoreObject, p3)
			local UseResultResult = UseResult(false)
			
			if UseResultResult == nil or SelectedCoreObject == nil or ContentFrameModule == nil then
				local Current = UseRefResult.current
				
				if Current ~= nil then
					local Object = Current.object
					
					if (if P17 == "right" then Object.NextSelectionRight else Object.NextSelectionLeft) == Current.target then
						local Object1 = Current.object
						
						if P17 == "right" then
							Object1.NextSelectionRight = nil
						else
							Object1.NextSelectionLeft = nil
						end
					end
					UseRefResult.current = nil
				end
				return
			else
				local FocusRowContainer = getFocusRowContainer(SelectedCoreObject, UseSignalStateResult1, ContentFrameModule)
				
				if FocusRowContainer == nil or not GetRowEscapeModule(SelectedCoreObject, FocusRowContainer:GetDescendants(), P17) then
					local Current = UseRefResult.current
					
					if Current ~= nil then
						local Object = Current.object
						
						if (if P17 == "right" then Object.NextSelectionRight else Object.NextSelectionLeft) == Current.target then
							local Object2 = Current.object
							
							if P17 == "right" then
								Object2.NextSelectionRight = nil
							else
								Object2.NextSelectionLeft = nil
							end
						end
						UseRefResult.current = nil
					end
				else
					local Current1 = UseRefResult.current
					
					if Current1 ~= nil and (Current1.object ~= SelectedCoreObject or Current1.target ~= UseResultResult) then
						local Current2 = UseRefResult.current
						
						if Current2 ~= nil then
							local Object = Current2.object
							
							if (if P17 == "right" then Object.NextSelectionRight else Object.NextSelectionLeft) == Current2.target then
								local Object3 = Current2.object
								
								if P17 == "right" then
									Object3.NextSelectionRight = nil
								else
									Object3.NextSelectionLeft = nil
								end
							end
							UseRefResult.current = nil
						end
					end
					if (if P17 == "right" then SelectedCoreObject.NextSelectionRight else SelectedCoreObject.NextSelectionLeft) == nil then
						if P17 == "right" then
							SelectedCoreObject.NextSelectionRight = UseResultResult
						else
							SelectedCoreObject.NextSelectionLeft = UseResultResult
						end
						UseRefResult.current = { object = SelectedCoreObject, target = UseResultResult }
						
						return
					end
				end
			end
		end
		
		onSelectionChanged()
		local Connection = GuiService:GetPropertyChangedSignal("SelectedCoreObject"):Connect(onSelectionChanged)
		local Flag = true
		local List = {}
		local t = {}
		local Flag1 = false
		
		local function refresh()
			-- upvalues: Flag (ref), Flag1 (ref), onSelectionChanged (copy)
			if Flag and not Flag1 then
				Flag1 = true
				task.defer(function()
					-- upvalues: Flag1 (upval), Flag (upval), onSelectionChanged (upval)
					Flag1 = false
					
					if Flag then
						onSelectionChanged()
					end
				end)
			end
		end
		
		local function watchControl(Gui)
			-- upvalues: t (copy), refresh (copy)
			if Gui:IsA("GuiObject") and t[Gui] == nil then
				t[Gui] = {
					Gui:GetPropertyChangedSignal("Visible"):Connect(refresh),
					Gui:GetPropertyChangedSignal("Selectable"):Connect(refresh)
				}
			end
		end
		
		local _ = function(Key)
			-- upvalues: t (copy)
			local Entry = t[Key]
			
			if Entry ~= nil then
				for _, Connection in Entry do
					Connection:Disconnect()
				end
				t[Key] = nil
			end
		end
		
		if UseSignalStateResult ~= nil then
			watchControl(UseSignalStateResult)
			
			for _, descendant in UseSignalStateResult:GetDescendants() do
				watchControl(descendant)
			end
			table.insert(List, UseSignalStateResult.DescendantAdded:Connect(function(Descendant)
				-- upvalues: watchControl (copy), Flag (ref), Flag1 (ref), onSelectionChanged (copy)
				if Descendant:IsA("GuiObject") then
					watchControl(Descendant)
					
					if Flag and not Flag1 then
						Flag1 = true
						task.defer(function()
							-- upvalues: Flag1 (upval), Flag (upval), onSelectionChanged (upval)
							Flag1 = false
							
							if Flag then
								onSelectionChanged()
							end
						end)
					end
				end
			end))
			table.insert(List, UseSignalStateResult.DescendantRemoving:Connect(function(Descendant)
				-- upvalues: t (copy), Flag (ref), Flag1 (ref), onSelectionChanged (copy)
				if Descendant:IsA("GuiObject") then
					local Entry = t[Descendant]
					
					if Entry ~= nil then
						for _, Connection in Entry do
							Connection:Disconnect()
						end
						t[Descendant] = nil
					end
					if Flag and not Flag1 then
						Flag1 = true
						task.defer(function()
							-- upvalues: Flag1 (upval), Flag (upval), onSelectionChanged (upval)
							Flag1 = false
							
							if Flag then
								onSelectionChanged()
							end
						end)
					end
				end
			end))
		end
		return function()
			-- upvalues: Flag (ref), Connection (copy), List (copy), t (copy), UseRefResult (upval), P17 (upval)
			Flag = false
			Connection:Disconnect()
			
			for _, Connection1 in List do
				Connection1:Disconnect()
			end
			for _, value in t do
				for _, Connection2 in value do
					Connection2:Disconnect()
				end
			end
			local Current = UseRefResult.current
			
			if Current ~= nil then
				local Object = Current.object
				
				if (if P17 == "right" then Object.NextSelectionRight else Object.NextSelectionLeft) == Current.target then
					local Object1 = Current.object
					
					if P17 == "right" then
						Object1.NextSelectionRight = nil
					else
						Object1.NextSelectionLeft = nil
					end
				end
				UseRefResult.current = nil
			end
		end
	end, {
		SignalsReactModule.useSignalState(TypedReactModule.useCallback(function(p5)
			-- upvalues: UseResult (copy)
			return UseResult(p5 or false)
		end, { UseResult })),
		UseSignalStateResult,
		UseResult,
		UseSignalStateResult1,
		p3,
		P17
	})
end