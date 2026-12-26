-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local NewResult = require(script:FindFirstAncestor("TimeToInteractiveTracker").Logger):new(script.Name)
local _ = require(script.Parent.Parent.types)
local MergeTTIEventMetadataModule = require(script.Parent.Parent.Parent.Utils.mergeTTIEventMetadata)

return function(Callback)
	-- upvalues: NewResult (copy), MergeTTIEventMetadataModule (copy)
	return function(p1, p2)
		-- upvalues: Callback (copy), NewResult (upval), MergeTTIEventMetadataModule (upval)
		Callback(function(Tbl1)
			-- upvalues: p1 (copy), NewResult (upval), MergeTTIEventMetadataModule (upval), p2 (copy)
			local Tbl = Tbl1[p1]
			
			if Tbl == nil then
				NewResult:warning(`called before trackStart for eventName={p1}`)
				
				return Tbl1
			else
				local Copy = table.clone(Tbl1)
				local Copy1 = table.clone(Tbl)
				Copy1.metadata = MergeTTIEventMetadataModule(Tbl.metadata, p2)
				Copy[p1] = Copy1
				
				return Copy
			end
		end)
	end
end