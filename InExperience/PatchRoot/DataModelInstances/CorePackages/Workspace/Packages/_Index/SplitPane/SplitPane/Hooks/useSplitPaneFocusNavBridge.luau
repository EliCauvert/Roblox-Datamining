-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.3ms ]]

local Parent = script:FindFirstAncestor("SplitPane").Parent
local GuiService = game:GetService("GuiService")
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local SplitPaneStoreModule = require(script.Parent.Parent.Stores.SplitPaneStore)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local UseRegistryEntryFunction = FocusNavigationUtilsModule.FocusNavigableSurfaceRegistry.useRegistryEntry

local function getSelectionGroupRowContainer(Frame)
	local Parent = Frame.Parent
	while Parent ~= nil do
		if Parent:IsA("ScrollingFrame") then
			return Parent
		end
		if Parent:IsA("GuiObject") and Parent.SelectionGroup then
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

local function getFocusRowContainer(Frame, Ancestor, Current) --[[ Line: 84 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: getSelectionGroupRowContainer (copy), getRowBandContainer (copy)
	return if Ancestor == nil or not Frame:IsDescendantOf(Ancestor) then if Frame:FindFirstAncestorWhichIsA("ScrollingFrame") == nil then getRowBandContainer(Frame, Current) else getSelectionGroupRowContainer(Frame) else Ancestor
end

local function hasSelectableToTheRight(Frame: Frame, Object): boolean
	local X: number = Frame.AbsolutePosition.X
	local Y = Frame.AbsolutePosition.Y
	local NewY = Y + Frame.AbsoluteSize.Y
	
	for _, Gui in Object:GetDescendants() do
		if Gui ~= Frame and Gui:IsA("GuiObject") and Gui.Selectable and Gui.Visible then
			local X1 = Gui.AbsolutePosition.X
			local Y1 = Gui.AbsolutePosition.Y
			
			if Y < Y1 + Gui.AbsoluteSize.Y and NewY > Y1 and X + 2 < X1 then
				return true
			end
		end
	end
	return false
end

return function(p1)
	-- upvalues: SplitPaneStoreModule (copy), SignalsReactModule (copy), UseRegistryEntryFunction (copy), FocusNavigableSurfaceIdentifierEnum (copy), ReactModule (copy), GuiService (copy), getSelectionGroupRowContainer (copy), getRowBandContainer (copy), hasSelectableToTheRight (copy), getFocusRowContainer (copy)
	local Store = SplitPaneStoreModule.getStore()
	local UseSignalStateResult = SignalsReactModule.useSignalState(Store.getSupportPaneEntryTarget)
	local UseRegistryEntryResult = UseRegistryEntryFunction(FocusNavigableSurfaceIdentifierEnum.HeaderView)
	local UseRefResult = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), Store (copy), p1 (copy), GuiService (upval), UseSignalStateResult (copy), UseRegistryEntryResult (copy), getSelectionGroupRowContainer (upval), getRowBandContainer (upval), hasSelectableToTheRight (upval), getFocusRowContainer (upval)
		local function clearOverride() --[[ Line: 135 | Recovered 4 calls inlined by the compiler ]]
			-- upvalues: UseRefResult (upval)
			local Current = UseRefResult.current
			
			if Current ~= nil then
				if Current.object.NextSelectionRight == Current.target then
					Current.object.NextSelectionRight = nil
				end
				UseRefResult.current = nil
			end
		end
		
		local function onSelectedCoreObjectChanged()
			-- upvalues: Store (upval), p1 (upval), GuiService (upval), UseSignalStateResult (upval), UseRefResult (upval), UseRegistryEntryResult (upval), getSelectionGroupRowContainer (upval), getRowBandContainer (upval), hasSelectableToTheRight (upval), clearOverride (copy), getFocusRowContainer (upval)
			local Current = p1.current
			local SelectedCoreObject = GuiService.SelectedCoreObject
			
			if Store.getIsSplitEnabled(false) and SelectedCoreObject ~= nil and Current ~= nil and UseSignalStateResult ~= nil and SelectedCoreObject:IsDescendantOf(Current) then
				local FocusRowContainer = getFocusRowContainer(SelectedCoreObject, UseRegistryEntryResult, Current)
				
				if FocusRowContainer ~= nil and not hasSelectableToTheRight(SelectedCoreObject, FocusRowContainer) then
					local Current1 = UseRefResult.current
					
					if Current1 ~= nil and Current1.object ~= SelectedCoreObject then
						clearOverride()
					end
					if SelectedCoreObject.NextSelectionRight == nil then
						SelectedCoreObject.NextSelectionRight = UseSignalStateResult
						UseRefResult.current = {
							object = SelectedCoreObject,
							target = UseSignalStateResult
						}
						
						return
					end
				else
					clearOverride()
				end
			else
				clearOverride()
			end
		end
		
		onSelectedCoreObjectChanged()
		local Connection = GuiService:GetPropertyChangedSignal("SelectedCoreObject"):Connect(onSelectedCoreObjectChanged)
		
		return function()
			-- upvalues: Connection (copy), UseRefResult (upval), clearOverride (copy)
			Connection:Disconnect()
			clearOverride()
		end
	end, { UseRegistryEntryResult, UseSignalStateResult, p1 })
end