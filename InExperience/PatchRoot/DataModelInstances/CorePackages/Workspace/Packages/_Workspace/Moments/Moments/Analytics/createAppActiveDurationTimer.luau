local Parent = script:FindFirstAncestor("Moments").Parent
local SignalsModule = require(Parent.Signals)
local GetAppAttentionStoreModule = require(Parent.AppAttention.GetAppAttentionStore)

return function(p1)
	-- upvalues: GetAppAttentionStoreModule (copy), SignalsModule (copy)
	local P0 = p1 or {}
	local GetIsAway = P0.getIsAway or GetAppAttentionStoreModule(false).getIsAway
	local Clock = P0.clock or os.clock
	local NewLargest = 0
	local v1 = nil
	local v2 = false
	local IsVisible = true
	local Flag = false
	
	local function _()
		-- upvalues: Clock (copy), v1 (ref), NewLargest (ref), Flag (ref), v2 (ref), IsVisible (ref)
		local ClockResult = Clock()
		
		if v1 ~= nil then
			NewLargest += math.max(0, ClockResult - v1)
		end
		v1 = if Flag or v2 or not IsVisible then nil else ClockResult
	end
	
	local Effect = SignalsModule.createEffect(function(p2)
		-- upvalues: v2 (ref), GetIsAway (copy), Clock (copy), v1 (ref), NewLargest (ref), Flag (ref), IsVisible (ref)
		v2 = GetIsAway(p2)
		local ClockResult = Clock()
		
		if v1 ~= nil then
			NewLargest += math.max(0, ClockResult - v1)
		end
		v1 = if Flag or v2 or not IsVisible then nil else ClockResult
	end)
	
	return {
		setIsVisible = function(Value)
			-- upvalues: Flag (ref), IsVisible (ref), Clock (copy), v1 (ref), NewLargest (ref), v2 (ref)
			if not Flag and IsVisible ~= Value then
				IsVisible = Value
				local ClockResult = Clock()
				
				if v1 ~= nil then
					NewLargest += math.max(0, ClockResult - v1)
				end
				v1 = if Flag or v2 or not IsVisible then nil else ClockResult
			end
		end,
		finish = function()
			-- upvalues: Flag (ref), Effect (copy), Clock (copy), v1 (ref), NewLargest (ref), v2 (ref), IsVisible (ref)
			if not Flag then
				Flag = true
				Effect()
				local ClockResult = Clock()
				
				if v1 ~= nil then
					NewLargest += math.max(0, ClockResult - v1)
				end
				v1 = if Flag or v2 or not IsVisible then nil else ClockResult
			end
			return NewLargest
		end
	}
end