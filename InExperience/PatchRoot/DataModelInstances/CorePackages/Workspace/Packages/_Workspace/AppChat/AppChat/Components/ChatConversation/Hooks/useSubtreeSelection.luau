local GuiService = game:GetService("GuiService")
local Parent = script:FindFirstAncestor("AppChat").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)

local function _()
	-- upvalues: GuiService (copy)
	local Success, Result = pcall(function()
		-- upvalues: GuiService (upval)
		return GuiService.SelectedCoreObject
	end)
	
	return if Success and Result ~= nil then Result else GuiService.SelectedObject
end

local _ = function(Ancestor, Object): string
	return if Object == nil or not Object:IsDescendantOf(game) then "none" elseif Object == Ancestor then "self" elseif Object:IsDescendantOf(Ancestor) then "descendant" else "none"
end

return function()
	-- upvalues: ReactModule (copy), SignalsModule (copy), GuiService (copy)
	local None, None2 = ReactModule.useState("none")
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval)
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		
		return {
			get = Signal,
			set = function(p1)
				-- upvalues: Signal2 (copy)
				Signal2(p1)
			end
		}
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: SignalsModule (upval), UseMemoResult (copy), None2 (copy), GuiService (upval)
		local SelectionChangedConnection = nil
		local AncestryChangedConnection = nil
		
		local function _()
			-- upvalues: AncestryChangedConnection (ref)
			if AncestryChangedConnection then
				AncestryChangedConnection:Disconnect()
				AncestryChangedConnection = nil
			end
		end
		
		local _ = function()
			-- upvalues: AncestryChangedConnection (ref), SelectionChangedConnection (ref)
			if AncestryChangedConnection then
				AncestryChangedConnection:Disconnect()
				AncestryChangedConnection = nil
			end
			if SelectionChangedConnection then
				SelectionChangedConnection:Disconnect()
				SelectionChangedConnection = nil
			end
		end
		
		local Effect = SignalsModule.createEffect(function(p1)
			-- upvalues: AncestryChangedConnection (ref), SelectionChangedConnection (ref), UseMemoResult (upval), None2 (upval), GuiService (upval)
			if AncestryChangedConnection then
				AncestryChangedConnection:Disconnect()
				AncestryChangedConnection = nil
			end
			if SelectionChangedConnection then
				SelectionChangedConnection:Disconnect()
				SelectionChangedConnection = nil
			end
			local GetResult = UseMemoResult.get(p1)
			
			if not GetResult then
				None2("none")
				
				return
			end
			local function syncSelectionScope()
				-- upvalues: AncestryChangedConnection (upval), GuiService (upval), GetResult (copy), syncSelectionScope (copy), None2 (upval)
				if AncestryChangedConnection then
					AncestryChangedConnection:Disconnect()
					AncestryChangedConnection = nil
				end
				local Success, Result = pcall(function()
					-- upvalues: GuiService (upval)
					return GuiService.SelectedCoreObject
				end)
				local Result1 = if Success and Result ~= nil then Result else GuiService.SelectedObject
				local None: string = if Result1 == nil or not Result1:IsDescendantOf(game) then "none" elseif Result1 == GetResult then "self" elseif Result1:IsDescendantOf(GetResult) then "descendant" else "none"
				
				if None ~= "none" and Result1 ~= nil then
					AncestryChangedConnection = Result1.AncestryChanged:Connect(syncSelectionScope)
				end
				None2(None)
			end
			
			if AncestryChangedConnection then
				AncestryChangedConnection:Disconnect()
				AncestryChangedConnection = nil
			end
			local Success, Result = pcall(function()
				-- upvalues: GuiService (upval)
				return GuiService.SelectedCoreObject
			end)
			local Result1 = if Success and Result ~= nil then Result else GuiService.SelectedObject
			local None: string = if Result1 == nil or not Result1:IsDescendantOf(game) then "none" elseif Result1 == GetResult then "self" elseif Result1:IsDescendantOf(GetResult) then "descendant" else "none"
			
			if None ~= "none" and Result1 ~= nil then
				AncestryChangedConnection = Result1.AncestryChanged:Connect(syncSelectionScope)
			end
			None2(None)
			SelectionChangedConnection = GetResult.SelectionChanged:Connect(syncSelectionScope)
		end)
		
		return function()
			-- upvalues: Effect (copy), AncestryChangedConnection (ref), SelectionChangedConnection (ref)
			Effect()
			
			if AncestryChangedConnection then
				AncestryChangedConnection:Disconnect()
				AncestryChangedConnection = nil
			end
			if SelectionChangedConnection then
				SelectionChangedConnection:Disconnect()
				SelectionChangedConnection = nil
			end
		end
	end, { UseMemoResult })
	
	return None, UseMemoResult.set
end