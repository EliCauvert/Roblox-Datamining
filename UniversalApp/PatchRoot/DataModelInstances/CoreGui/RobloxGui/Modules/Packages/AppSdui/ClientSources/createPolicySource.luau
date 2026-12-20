local TryGetPathFromDataModule = require(script:FindFirstAncestor("AppSdui").Parent.Data.tryGetPathFromData)

return function(p1, p2)
	-- upvalues: TryGetPathFromDataModule (copy)
	return table.freeze({
		kind = "client",
		read = function(Entry, p3)
			-- upvalues: p2 (copy), p1 (copy), TryGetPathFromDataModule (upval)
			if #Entry < 2 then
				return nil
			end
			local Callback = p2[Entry[2]]
			
			if Callback ~= nil then
				return Callback(p1, p3)
			end
			local TryGetPathFromDataModuleResult, TryGetPathFromDataModuleResult2 = TryGetPathFromDataModule({ [Entry[2]] = p1.experiments.policy(Entry[2], p3) }, Entry, 2)
			
			if TryGetPathFromDataModuleResult then
				return TryGetPathFromDataModuleResult2
			else
				error(`Failed to find policy value for '{table.concat(Entry, ".")}'`)
			end
		end
	})
end