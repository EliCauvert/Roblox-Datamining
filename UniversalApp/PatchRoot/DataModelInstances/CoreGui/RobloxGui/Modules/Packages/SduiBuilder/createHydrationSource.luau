local _ = script:FindFirstAncestor("SduiBuilder").Parent
local SplitHydrationRecordsModule = require(script.Parent.splitHydrationRecords)

return function(Callback, p1)
	-- upvalues: SplitHydrationRecordsModule (copy)
	local P0 = p1 or {}
	local Read = P0.read
	local UpdateFreshness = P0.updateFreshness
	local OnWriteFunction = P0.onWrite
	local SplitFunction = P0.split
	
	return {
		kind = "hydration",
		read = function(p2, p3)
			-- upvalues: Callback (copy), Read (copy)
			local CallbackResult = Callback()
			
			return if Read == nil then if p3 then CallbackResult.getAndFetch(p2) else CallbackResult.get(p2) else CallbackResult[Read](p2)
		end,
		write = function(p2, Enabled)
			-- upvalues: SplitFunction (copy), SplitHydrationRecordsModule (upval), Callback (copy), UpdateFreshness (copy), OnWriteFunction (copy)
			if SplitFunction ~= nil then
				SplitHydrationRecordsModule.write(SplitFunction(), p2, Enabled == true)
				
				return
			end
			local CallbackResult = Callback()
			
			if Enabled == true then
				CallbackResult.fillMany(p2)
			else
				CallbackResult.updateMany(p2, UpdateFreshness)
			end
			if OnWriteFunction then
				OnWriteFunction(p2, Enabled == true)
			end
		end,
		calculateDerivedField = P0.calculateDerivedField,
		resolveField = P0.resolveField,
		hydrationKey = P0.hydrationKey,
		idPath = if P0.idKey == nil then nil else { P0.idKey }
	}
end