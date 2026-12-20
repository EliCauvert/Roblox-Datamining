local AppFocusTraversalProps = require(script:FindFirstAncestor("AppFocus").Parent.Host.hostScoped)("AppFocus.traversalProps", function(_)
	return { byEdges = {}, dispose = function() end }
end)

local function _(p1): number
	return if p1 == nil then 0 else p1.Value + 1
end

local _ = function(p1): number
	local Up = p1.up
	local v1 = (if Up == nil then 0 else Up.Value + 1) * 16
	local Down = p1.down
	local v2 = (v1 + (if Down == nil then 0 else Down.Value + 1)) * 16
	local Left = p1.left
	local v3 = (v2 + (if Left == nil then 0 else Left.Value + 1)) * 16
	local Right = p1.right
	
	return v3 + (if Right == nil then 0 else Right.Value + 1)
end

return table.freeze({
	isolated = table.freeze({
		SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
		SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
		SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
		SelectionBehaviorRight = Enum.SelectionBehavior.Stop
	}),
	groupProps = function(p1)
		-- upvalues: AppFocusTraversalProps (copy)
		local Up = p1.up
		local v1 = (if Up == nil then 0 else Up.Value + 1) * 16
		local Down = p1.down
		local v2 = (v1 + (if Down == nil then 0 else Down.Value + 1)) * 16
		local Left = p1.left
		local v3 = (v2 + (if Left == nil then 0 else Left.Value + 1)) * 16
		local Right = p1.right
		local v4 = v3 + (if Right == nil then 0 else Right.Value + 1)
		local ByEdges = AppFocusTraversalProps.get().byEdges
		local ByEdge = ByEdges[v4]
		
		if ByEdge == nil then
			ByEdge = table.freeze({
				SelectionBehaviorUp = p1.up,
				SelectionBehaviorDown = p1.down,
				SelectionBehaviorLeft = p1.left,
				SelectionBehaviorRight = p1.right
			})
			ByEdges[v4] = ByEdge
		end
		return ByEdge
	end,
	groupFrameProps = function(p1)
		return {
			SelectionGroup = true,
			SelectionBehaviorUp = p1.up,
			SelectionBehaviorDown = p1.down,
			SelectionBehaviorLeft = p1.left,
			SelectionBehaviorRight = p1.right
		}
	end,
	isGroup = function(p1)
		return p1.SelectionGroup
	end,
	redirectOnEntry = function(p1, Ancestor, p2)
		local Object = nil
		local RestoreFunction = p2.restore
		local TargetsFunction = p2.targets
		local config = {
			getTargets = function()
				-- upvalues: Object (ref), Ancestor (copy), RestoreFunction (copy), TargetsFunction (copy)
				local List = {}
				
				if Object == nil or not Object:IsDescendantOf(Ancestor) then
					if RestoreFunction ~= nil then
						local RestoreResult = RestoreFunction()
						
						if RestoreResult ~= nil and RestoreResult:IsDescendantOf(Ancestor) then
							table.insert(List, RestoreResult)
						end
					end
				else
					table.insert(List, Object)
				end
				for _, value in TargetsFunction() do
					table.insert(List, value)
				end
				return List
			end,
			onDescendantFocusChanged = function(p3)
				-- upvalues: Object (ref)
				if p3 ~= nil then
					Object = p3
				end
			end
		}
		p1:registerFocusBehavior(Ancestor, config)
		local Flag = false
		
		return function()
			-- upvalues: Flag (ref), p1 (copy), Ancestor (copy), config (copy)
			if not Flag then
				Flag = true
				p1:deregisterFocusBehavior(Ancestor, config)
			end
		end
	end
})