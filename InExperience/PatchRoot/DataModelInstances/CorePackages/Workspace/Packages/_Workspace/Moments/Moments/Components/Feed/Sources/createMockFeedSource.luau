-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local _ = require(Moments.Components.Feed.FeedTypes)
local MomentsMomentFixturesModule = require(Parent.DataHydration.MomentsMomentFixtures)

return function(p1)
	-- upvalues: MomentsMomentFixturesModule (copy)
	local p2 = p1 or {}
	local PageSize = p2.pageSize or 5
	local Total = p2.total
	local LatencySeconds = p2.latencySeconds or 0
	local FailAfterPages = p2.failAfterPages
	local IsDeferred = p2.deferred == true
	local Count = 0
	local List = {}
	
	local function buildPage(p3: number)
		-- upvalues: Total (copy), PageSize (copy), MomentsMomentFixturesModule (upval)
		local Smallest = math.min(PageSize, if Total == nil then PageSize else math.max(Total - (p3 - 1), 0))
		local NewSmallest = p3 + Smallest
		local NoTotal: boolean = Total == nil or NewSmallest <= Total
		
		return {
			items = MomentsMomentFixturesModule.buildMomentFeedItems(p3, Smallest),
			nextCursor = if NoTotal then NewSmallest else nil
		}
	end
	
	return {
		fetchAsync = function(p3)
			-- upvalues: Count (ref), IsDeferred (copy), List (copy), LatencySeconds (copy), FailAfterPages (copy), buildPage (copy)
			local p4 = p3 or 1
			Count += 1
			local Count1: number = Count
			
			if IsDeferred then
				table.insert(List, coroutine.running())
				local YieldResult, YieldResult2 = coroutine.yield()
				
				if not YieldResult then
					error(YieldResult2 or "mock feed source fetch rejected")
				end
			else
				if LatencySeconds > 0 then
					task.wait(LatencySeconds)
				end
				if FailAfterPages ~= nil and FailAfterPages < Count1 then
					error(`mock feed source failed on page {Count1}`)
				end
			end
			return (buildPage(p4))
		end,
		id = p2.id or "mock",
		recommendationSource = p2.recommendationSource or "Trending",
		endsWithCaughtUp = p2.endsWithCaughtUp,
		dispose = function() end,
		getPendingCount = function(): number
			-- upvalues: List (copy)
			return #List
		end,
		resolveNext = function()
			-- upvalues: List (copy)
			local Removed = table.remove(List, 1)
			
			if Removed ~= nil then
				local Success, Result = coroutine.resume(Removed, true)
				
				if not Success then
					error(Result)
				end
			end
		end,
		rejectNext = function(p3)
			-- upvalues: List (copy)
			local Removed = table.remove(List, 1)
			
			if Removed ~= nil then
				local Success, Result = coroutine.resume(Removed, false, p3)
				
				if not Success then
					error(Result)
				end
			end
		end
	}
end