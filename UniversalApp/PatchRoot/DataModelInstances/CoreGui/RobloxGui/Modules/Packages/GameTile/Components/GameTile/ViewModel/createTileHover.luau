local Parent = script:FindFirstAncestor("Components").Parent.Parent
local GetInputStoreModule = require(Parent.Adaptivity.Input.getInputStore)
local HoverCoordinatorModule = require(Parent.AppFocus.HoverCoordinator)

return function(p1, Callback)
	-- upvalues: HoverCoordinatorModule (copy), GetInputStoreModule (copy)
	local GetResult = HoverCoordinatorModule.get()
	local InstanceKey = p1.instanceKey
	local IsHovered = GetResult:isHovered(InstanceKey)
	local Count = 0
	p1.whileAttached(function(p2)
		-- upvalues: IsHovered (copy), Count (ref), Callback (copy), GetResult (copy), InstanceKey (copy)
		p2.effect(function(p3)
			-- upvalues: IsHovered (upval), Count (upval), Callback (upval)
			local IsHovered1 = IsHovered(p3)
			
			if IsHovered1 == false then
				Count = 0
			end
			Callback(IsHovered1)
		end)
		p2.onDispose(function()
			-- upvalues: GetResult (upval), InstanceKey (upval), Count (upval)
			GetResult:cancelHover(InstanceKey)
			Count = 0
		end)
	end)
	
	return {
		isMouseOver = IsHovered,
		onMouseEnter = function()
			-- upvalues: GetInputStoreModule (upval), Count (ref), GetResult (copy), InstanceKey (copy)
			local InputStoreModule = GetInputStoreModule()
			
			if Count == 0 and InputStoreModule.getPreferredInput(false) == "Pointer" then
				GetResult:requestHover(InstanceKey)
			end
			Count += 1
		end,
		onMouseLeave = function()
			-- upvalues: Count (ref), GetResult (copy), InstanceKey (copy)
			Count -= 1
			
			if Count < 0 then
				Count = 0
			end
			if Count == 0 then
				GetResult:cancelHover(InstanceKey)
			end
		end,
		clearHover = function()
			-- upvalues: IsHovered (copy), GetResult (copy)
			if IsHovered(false) then
				GetResult:reset()
			end
		end
	}
end