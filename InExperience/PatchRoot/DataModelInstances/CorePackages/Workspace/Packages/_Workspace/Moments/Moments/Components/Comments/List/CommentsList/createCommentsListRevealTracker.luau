-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local _ = require(script:FindFirstAncestor("Moments").Parent.ViewRecycler)

return function(p1)
	local Schedule = p1.schedule or function(Callback)
		task.defer(Callback)
	end
	local T = {}
	local v1 = nil
	local Flag = false
	local Flag1 = false
	
	local function reveal()
		-- upvalues: Flag (ref), p1 (copy)
		if not Flag then
			Flag = true
			p1.onReady()
		end
	end
	
	local function isVisibleRangeMeasured(): boolean
		-- upvalues: v1 (ref), p1 (copy), T (copy)
		local v2 = v1
		
		if v2 == nil or v2.lastIndex < v2.firstIndex then
			return false
		end
		for i = v2.firstIndex, v2.lastIndex do
			local ItemKey = p1.getItemKey(i)
			
			if ItemKey == nil or not T[ItemKey] then
				return false
			end
		end
		return true
	end
	
	local function check()
		-- upvalues: Flag1 (ref), Flag (ref), isVisibleRangeMeasured (copy), p1 (copy)
		Flag1 = false
		
		if not Flag and isVisibleRangeMeasured() then
			if Flag then return end
			Flag = true
			p1.onReady()
		end
	end
	
	local function scheduleCheck()
		-- upvalues: Flag (ref), Flag1 (ref), Schedule (copy), check (copy)
		if not Flag and not Flag1 then
			Flag1 = true
			Schedule(check)
		end
	end
	
	local Layout = p1.layout
	local UpdateItemMeasurementFunction = Layout.updateItemMeasurement
	
	function Layout.updateItemMeasurement(p2)
		-- upvalues: UpdateItemMeasurementFunction (copy), Flag (ref), T (copy), Flag1 (ref), Schedule (copy), check (copy)
		local UpdateItemMeasurementResult = UpdateItemMeasurementFunction(p2)
		
		if UpdateItemMeasurementResult.accepted and not Flag then
			T[p2.itemKey] = true
			
			if not Flag then
				if Flag1 then
					return UpdateItemMeasurementResult
				end
				Flag1 = true
				Schedule(check)
			end
		end
		return UpdateItemMeasurementResult
	end
	
	return {
		onVisibleRangeChanged = function(p2)
			-- upvalues: v1 (ref), Flag (ref), Flag1 (ref), Schedule (copy), check (copy)
			v1 = p2
			
			if not Flag then
				if Flag1 then return end
				Flag1 = true
				Schedule(check)
			end
		end,
		reveal = reveal,
		destroy = function()
			-- upvalues: Flag (ref)
			Flag = true
		end
	}
end