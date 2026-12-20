local _ = script:FindFirstAncestor("Impressions").Parent
local ImpressionFramesModule = require(script.Parent.impressionFrames)

return function(p1, p2, RowRoot)
	-- upvalues: ImpressionFramesModule (copy)
	local TablesResult = ImpressionFramesModule.tables()
	TablesResult.rowRoots[p2] = RowRoot
	TablesResult.rowCountByEntry[p1] = (TablesResult.rowCountByEntry[p1] or 0) + 1
	local Flag = true
	
	return function()
		-- upvalues: Flag (ref), TablesResult (copy), p2 (copy), RowRoot (copy), p1 (copy)
		if not Flag then return end
		Flag = false
		
		if TablesResult.rowRoots[p2] == RowRoot then
			TablesResult.rowRoots[p2] = nil
		end
		local v1 = (TablesResult.rowCountByEntry[p1] or 1) - 1
		TablesResult.rowCountByEntry[p1] = if v1 > 0 then v1 else nil
	end
end