local ReactModule = require(script:FindFirstAncestor("Impressions").Parent.React)
local CreateImpressionsSeenStoreModule = require(script.Parent.createImpressionsSeenStore)
local UseMemoResults = {}

local function _(Key)
	-- upvalues: UseMemoResults (copy), CreateImpressionsSeenStoreModule (copy)
	local UseMemoResult = UseMemoResults[Key]
	
	if UseMemoResult == nil then
		UseMemoResult = {
			trackerCount = 0,
			store = CreateImpressionsSeenStoreModule()
		}
		UseMemoResults[Key] = UseMemoResult
	end
	return UseMemoResult
end

local _ = function(Key, p1)
	-- upvalues: UseMemoResults (copy)
	if UseMemoResults[Key] ~= p1 then
		UseMemoResults[Key] = p1
	end
	p1.trackerCount += 1
end

local _ = function(p1, p2)
	-- upvalues: UseMemoResults (copy)
	p2.trackerCount -= 1
	
	if p2.trackerCount <= 0 then
		task.defer(function()
			-- upvalues: p2 (copy), UseMemoResults (upval), p1 (copy)
			if p2.trackerCount <= 0 and UseMemoResults[p1] == p2 then
				UseMemoResults[p1] = nil
			end
		end)
		
		return
	end
end

return function(p1, p2)
	-- upvalues: ReactModule (copy), UseMemoResults (copy), CreateImpressionsSeenStoreModule (copy)
	local P5 = p1 or "\0unscoped"
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p2 (copy), P5 (copy), UseMemoResults (upval), CreateImpressionsSeenStoreModule (upval)
		local UseMemoResult = nil
		if p2 then
			UseMemoResult = UseMemoResults[P5]
			
			if UseMemoResult == nil then
				local config = {
					trackerCount = 0,
					store = CreateImpressionsSeenStoreModule()
				}
				UseMemoResults[P5] = config
				
				return config
			end
		else
			UseMemoResult = nil
		end
		return UseMemoResult
	end, { P5, p2 })
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy), P5 (copy), UseMemoResults (upval)
		if UseMemoResult == nil then
			return nil
		end
		if UseMemoResults[P5] ~= UseMemoResult then
			UseMemoResults[P5] = UseMemoResult
		end
		UseMemoResult.trackerCount += 1
		
		return function()
			-- upvalues: P5 (upval), UseMemoResult (upval), UseMemoResults (upval)
			UseMemoResult.trackerCount -= 1
			
			if UseMemoResult.trackerCount <= 0 then
				task.defer(function()
					-- upvalues: UseMemoResult (copy), UseMemoResults (upval), P5 (copy)
					if UseMemoResult.trackerCount <= 0 and UseMemoResults[P5] == UseMemoResult then
						UseMemoResults[P5] = nil
					end
				end)
				
				return
			end
		end
	end, { P5, UseMemoResult })
	
	return if UseMemoResult then UseMemoResult.store else nil
end