local Parent = script:FindFirstAncestor("DiscoverySdui").Parent
local GetFocusManagerFunction = require(Parent.AppFocus.createFocusManager).getFocusManager
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local GuiService = game:GetService("GuiService")

local function v2(_)
	return function() end
end

local function _(p1, p2, p3)
	-- upvalues: GuiService (copy), GetFocusManagerFunction (copy)
	return function()
		-- upvalues: p2 (copy), GuiService (upval), p3 (copy), p1 (copy), GetFocusManagerFunction (upval)
		local Current = p2.current
		local IsSelectedCoreObjectMatch: boolean = Current ~= nil and (Current:FindFirstAncestorWhichIsA("DataModel") ~= nil and GuiService.SelectedCoreObject == Current)
		p3()
		
		if IsSelectedCoreObjectMatch then
			task.defer(function()
				-- upvalues: p1 (upval), GetFocusManagerFunction (upval)
				local Current = if p1 then p1.current else nil
				local v1 = GetFocusManagerFunction()
				
				if Current == nil then
					v1.clearSelection()
					
					return
				else
					v1.select(Current)
				end
			end)
		end
	end
end

return table.freeze({
	create = function(_, p1)
		-- upvalues: GuiService (copy), GetFocusManagerFunction (copy), ChildNodeFunction (copy), v2 (copy)
		local ButtonRef = { current = nil }
		
		return {
			inputs = function(p2, p3)
				-- upvalues: p1 (copy), ButtonRef (copy), GuiService (upval), GetFocusManagerFunction (upval)
				local InputsResult = p1.inputs(p2, p3)
				
				if InputsResult == nil then
					return nil
				end
				local ParentRef = p2.props(p3).parentRef
				local OnUndoActivated = InputsResult.onUndoActivated
				
				if OnUndoActivated ~= nil then
					function InputsResult.onUndoActivated()
						-- upvalues: ButtonRef (copy), GuiService (upval), OnUndoActivated (copy), ParentRef (copy), GetFocusManagerFunction (upval)
						local Current = ButtonRef.current
						local IsSelectedCoreObjectMatch: boolean = Current ~= nil and (Current:FindFirstAncestorWhichIsA("DataModel") ~= nil and GuiService.SelectedCoreObject == Current)
						OnUndoActivated()
						
						if IsSelectedCoreObjectMatch then
							task.defer(function()
								-- upvalues: ParentRef (upval), GetFocusManagerFunction (upval)
								local Current = if ParentRef then ParentRef.current else nil
								local v1 = GetFocusManagerFunction()
								
								if Current == nil then
									v1.clearSelection()
									
									return
								else
									v1.select(Current)
								end
							end)
						end
					end
				end
				return InputsResult
			end,
			slotNodes = function(p2, p3)
				-- upvalues: ChildNodeFunction (upval), v2 (upval), p1 (copy), ButtonRef (copy), GuiService (upval), GetFocusManagerFunction (upval)
				return {
					undoButtonComponent = ChildNodeFunction(p2, function(p4)
						-- upvalues: v2 (upval), p3 (copy), p1 (upval), ButtonRef (upval), GuiService (upval), GetFocusManagerFunction (upval)
						local P10 = p4 or v2
						local PropsResult = p3.props(P10)
						local OnUndoActivatedFunction = PropsResult.onUndoActivated
						local UndoButtonComponent = p1.configs(p3, P10).undoButtonComponent
						
						if OnUndoActivatedFunction == nil or UndoButtonComponent == nil then
							return nil
						else
							local ParentRef = PropsResult.parentRef
							
							return {
								debugName = "SduiGameTileHiddenState.UndoButton",
								config = UndoButtonComponent,
								sduiContext = p3.sduiContext(P10),
								extraLocalProps = {
									testId = "--sdui-game-tile-undo",
									buttonRef = ButtonRef,
									onActivated = function()
										-- upvalues: ButtonRef (copy), GuiService (upval), OnUndoActivatedFunction (copy), ParentRef (copy), GetFocusManagerFunction (upval)
										local Current = ButtonRef.current
										local IsSelectedCoreObjectMatch: boolean = Current ~= nil and (Current:FindFirstAncestorWhichIsA("DataModel") ~= nil and GuiService.SelectedCoreObject == Current)
										OnUndoActivatedFunction()
										
										if IsSelectedCoreObjectMatch then
											task.defer(function()
												-- upvalues: ParentRef (upval), GetFocusManagerFunction (upval)
												local Current = if ParentRef then ParentRef.current else nil
												local v1 = GetFocusManagerFunction()
												
												if Current == nil then
													v1.clearSelection()
													
													return
												else
													v1.select(Current)
												end
											end)
										end
									end
								}
							}
						end
					end)
				}
			end
		}
	end
})