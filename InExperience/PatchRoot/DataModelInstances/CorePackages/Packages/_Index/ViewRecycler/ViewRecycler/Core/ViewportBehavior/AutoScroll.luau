-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local AutoScrollPolicyModule = require(ViewRecycler.Core.Enums.AutoScrollPolicy)
local AutoScrollTargetModule = require(ViewRecycler.Core.Enums.AutoScrollTarget)
local _ = require(ViewRecycler.Core.Types)
local Module = {
	followedEdge = function(WhenAtEnd)
		-- upvalues: AutoScrollPolicyModule (copy), AutoScrollTargetModule (copy)
		return if WhenAtEnd == AutoScrollPolicyModule.WhenAtStart then AutoScrollTargetModule.Start elseif WhenAtEnd == AutoScrollPolicyModule.WhenAtEnd then AutoScrollTargetModule.End else nil
	end,
	distanceFromEdge = function(FollowedEdgeResult, p1)
		-- upvalues: AutoScrollTargetModule (copy)
		return if FollowedEdgeResult == AutoScrollTargetModule.Start then p1.scrollOffset else p1.distanceFromEnd
	end
}

function Module.validate(p1)
	-- upvalues: Module (copy)
	assert(p1 == nil or Module.followedEdge(p1) ~= nil, "Virtualizer: autoScrollOnChange must be AutoScrollPolicy.WhenAtStart or AutoScrollPolicy.WhenAtEnd")
end

function Module.resolveTarget(p1, p2, p3)
	-- upvalues: Module (copy)
	local FollowedEdgeResult = Module.followedEdge(p1)
	
	return FollowedEdgeResult ~= nil and Module.distanceFromEdge(FollowedEdgeResult, p2) <= p3 and FollowedEdgeResult
end

function Module.getTargetOffset(Start, p1, p2): number
	-- upvalues: AutoScrollTargetModule (copy)
	return if Start == AutoScrollTargetModule.Start then 0 else math.max(0, p1 - p2)
end

function Module.create()
	-- upvalues: Module (copy)
	local v1 = nil
	local Flag = false
	
	return {
		onDataSourceChanged = function(Enabled)
			-- upvalues: Flag (ref), v1 (ref)
			if Enabled ~= false then
				Flag = Flag and Enabled == v1
				v1 = Enabled
				
				return Enabled
			elseif Flag then
				return v1
			else
				Flag = Flag and v1 == nil
				v1 = nil
				
				return false
			end
		end,
		settleAt = function(p1)
			-- upvalues: Flag (ref), v1 (ref)
			Flag = Flag and p1 == v1
			v1 = p1
		end,
		pin = function(p1)
			-- upvalues: v1 (ref), Flag (ref)
			v1 = p1
			Flag = true
		end,
		getSettleOffset = function(p1, p2)
			-- upvalues: v1 (ref), Module (upval)
			local v2 = v1
			
			if v2 == nil then
				return nil
			else
				return Module.getTargetOffset(v2, p1, p2)
			end
		end,
		onScrollOffsetChanged = function(p1, p2, p3)
			-- upvalues: v1 (ref), Module (upval), Flag (ref)
			local v2 = v1
			
			if v2 ~= nil and Module.distanceFromEdge(v2, p1) <= p2 then return end
			if p3 ~= nil and Module.distanceFromEdge(p3, p1) <= p2 then
				Flag = Flag and p3 == v1
				v1 = p3
			else
				Flag = Flag and v1 == nil
				v1 = nil
			end
		end
	}
end

return Module