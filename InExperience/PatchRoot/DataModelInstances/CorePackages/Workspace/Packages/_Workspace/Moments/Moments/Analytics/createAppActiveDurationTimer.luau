-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local SignalsModule = require(Parent.Signals)
local GetAppAttentionStoreModule = require(Parent.AppAttention.GetAppAttentionStore)

return function(p1)
	-- upvalues: GetAppAttentionStoreModule (copy), SignalsModule (copy)
	local p2 = p1 or {}
	local GetIsAway = p2.getIsAway or GetAppAttentionStoreModule(false).getIsAway
	local Clock = p2.clock or os.clock
	local NewLargest = 0
	local v1 = nil
	local v2 = false
	local IsVisible = true
	local Flag = false
	
	local function updateActiveTime() --[[ Line: 28 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: Clock (copy), v1 (ref), NewLargest (ref), Flag (ref), v2 (ref), IsVisible (ref)
		local ClockResult = Clock()
		
		if v1 ~= nil then
			NewLargest += math.max(0, ClockResult - v1)
		end
		v1 = if Flag or v2 or not IsVisible then nil else ClockResult
	end
	
	local Effect = SignalsModule.createEffect(function(p3)
		-- upvalues: v2 (ref), GetIsAway (copy), Clock (copy), v1 (ref), NewLargest (ref), Flag (ref), IsVisible (ref), updateActiveTime (copy)
		v2 = GetIsAway(p3)
		updateActiveTime()
	end)
	
	return {
		setIsVisible = function(Value)
			-- upvalues: Flag (ref), IsVisible (ref), Clock (copy), v1 (ref), NewLargest (ref), v2 (ref), updateActiveTime (copy)
			if not Flag and IsVisible ~= Value then
				IsVisible = Value
				updateActiveTime()
			end
		end,
		finish = function()
			-- upvalues: Flag (ref), Effect (copy), Clock (copy), v1 (ref), NewLargest (ref), v2 (ref), IsVisible (ref), updateActiveTime (copy)
			if not Flag then
				Flag = true
				Effect()
				updateActiveTime()
			end
			return NewLargest
		end
	}
end