local BlockerModule = require(script.Parent.Selection.blocker)
local SelectionModule = require(script.Parent.Selection)

return function(p1, p2, Callback)
	-- upvalues: SelectionModule (copy), BlockerModule (copy)
	local v1 = nil
	local v2 = nil
	
	local function _(p3)
		for _, connection in p3.connections do
			connection:Disconnect()
		end
		table.clear(p3.connections)
	end
	
	local function resolve(p4): boolean
		-- upvalues: SelectionModule (upval), v1 (ref), BlockerModule (upval), resolve (copy), Callback (copy), v2 (ref), p1 (copy), p2 (copy)
		for _, connection in p4.connections do
			connection:Disconnect()
		end
		table.clear(p4.connections)
		local Target = p4.target
		
		if SelectionModule.isLive(Target) then
			local FirstSelectableResult = SelectionModule.firstSelectable(Target) or Target
			local BlockerModuleResult, BlockerModuleResult2 = BlockerModule(FirstSelectableResult)
			
			if BlockerModuleResult == nil or BlockerModuleResult2 == nil then
				if v1 == p4 then
					v1 = nil
				end
				Callback()
				v2 = FirstSelectableResult
				p1:focusGuiObject(FirstSelectableResult, false)
				p2.commit()
				
				for _, value in table.clone(p4.onWritten) do
					value(FirstSelectableResult)
				end
				return true
			else
				local function again()
					-- upvalues: v1 (upval), p4 (copy), resolve (upval)
					if v1 == p4 then
						resolve(p4)
					end
				end
				
				table.insert(p4.connections, BlockerModuleResult:GetPropertyChangedSignal(BlockerModuleResult2):Connect(again))
				table.insert(p4.connections, Target.AncestryChanged:Connect(again))
				
				if FirstSelectableResult ~= Target then
					table.insert(p4.connections, FirstSelectableResult.AncestryChanged:Connect(again))
				end
				table.insert(p4.connections, Target.DescendantAdded:Connect(function(Descendant)
					-- upvalues: v1 (upval), p4 (copy), resolve (upval)
					if Descendant:IsA("GuiObject") and Descendant.Selectable and v1 == p4 then
						resolve(p4)
					end
				end))
				
				return false
			end
		else
			if v1 == p4 then
				v1 = nil
			end
			return false
		end
	end
	
	local OnChangedResult = p2.onChanged(function(p5)
		-- upvalues: v1 (ref), v2 (ref)
		if v1 ~= nil and p5 ~= nil and p5 ~= v2 and v1 ~= nil then
			local v3 = v1
			
			for _, connection in v3.connections do
				connection:Disconnect()
			end
			table.clear(v3.connections)
			v1 = nil
		end
	end)
	
	return {
		focusInto = function(Target, p6, p7)
			-- upvalues: v1 (ref), resolve (copy)
			local v4 = v1
			local v5 = v1
			
			if v1 ~= nil then
				local v6 = v1
				
				for _, connection in v6.connections do
					connection:Disconnect()
				end
				table.clear(v6.connections)
				v1 = nil
			end
			if v5 ~= nil and v5.target ~= Target then
				for _, value in v5.onSuperseded do
					value()
				end
			end
			local config = {
				target = Target,
				onWritten = if p6 then { p6 } else {},
				onSuperseded = if p7 then { p7 } else {},
				connections = {}
			}
			
			if v4 ~= nil and v4.target == Target then
				for _, value1 in v4.onWritten do
					if table.find(config.onWritten, value1) == nil then
						table.insert(config.onWritten, value1)
					end
				end
				for _, value2 in v4.onSuperseded do
					if table.find(config.onSuperseded, value2) == nil then
						table.insert(config.onSuperseded, value2)
					end
				end
			end
			v1 = config
			
			return (resolve(config))
		end,
		cancel = function(Target)
			-- upvalues: v1 (ref)
			if v1 ~= nil and (Target == nil or v1.target == Target) then
				local v7 = v1
				
				for _, connection in v7.connections do
					connection:Disconnect()
				end
				table.clear(v7.connections)
				v1 = nil
			end
		end,
		supersede = function(Target)
			-- upvalues: v1 (ref)
			local v8 = v1
			
			if v1 ~= nil then
				local v9 = v1
				
				for _, connection in v9.connections do
					connection:Disconnect()
				end
				table.clear(v9.connections)
				v1 = nil
			end
			if v8 ~= nil and v8.target ~= Target then
				for _, value in v8.onSuperseded do
					value()
				end
			end
		end,
		destroy = function()
			-- upvalues: v1 (ref), OnChangedResult (copy)
			if v1 ~= nil then
				local v10 = v1
				
				for _, connection in v10.connections do
					connection:Disconnect()
				end
				table.clear(v10.connections)
				v1 = nil
			end
			OnChangedResult()
		end
	}
end