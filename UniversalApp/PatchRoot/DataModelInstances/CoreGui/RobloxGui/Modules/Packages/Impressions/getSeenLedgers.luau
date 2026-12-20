local CreateSeenLedgerModule = require(script.Parent.createSeenLedger)

local function createSeenLedgers()
	-- upvalues: CreateSeenLedgerModule (copy)
	local Tbl = {}
	
	return {
		get = function(Key)
			-- upvalues: Tbl (copy), CreateSeenLedgerModule (upval)
			local Entry = Tbl[Key]
			
			if Entry == nil then
				Entry = CreateSeenLedgerModule()
				Tbl[Key] = Entry
			end
			return Entry
		end,
		release = function(Key)
			-- upvalues: Tbl (copy)
			Tbl[Key] = nil
		end
	}, function()
		-- upvalues: Tbl (copy)
		table.clear(Tbl)
	end
end

local ImpressionsSeenLedgers = require(script:FindFirstAncestor("Impressions").Parent.Host.hostScoped)("Impressions.seenLedgers", function(_)
	-- upvalues: createSeenLedgers (copy)
	local SeenLedgers, SeenLedgers2 = createSeenLedgers()
	
	return { ledgers = SeenLedgers, dispose = SeenLedgers2 }
end)

return {
	getSeenLedgers = function()
		-- upvalues: ImpressionsSeenLedgers (copy)
		return ImpressionsSeenLedgers.get().ledgers
	end,
	releaseSeenLedger = function(p1)
		-- upvalues: ImpressionsSeenLedgers (copy)
		local PeekResult = ImpressionsSeenLedgers.peek()
		
		if PeekResult ~= nil then
			PeekResult.ledgers.release(p1)
		end
	end
}