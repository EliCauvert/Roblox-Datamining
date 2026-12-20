local _ = script:FindFirstAncestor("Components").Parent.Parent

local function _(p1: number): boolean
	return p1 ~= nil and p1 > 0
end

local _ = function(p1, p2: number)
	if p1 == nil or p2 == nil then
		return nil, false
	end
	local v1 = p1 - (p2 - 1)
	
	if v1 <= 0 then
		return nil, true
	else
		return v1, false
	end
end

return function(p1)
	local function _(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).sduiContext
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).initialFeedVisibleRows
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).visibleRowsPerReveal
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).startRow
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).revealRowsComponent
	end
	
	return {
		revealRows = function(p2)
			-- upvalues: p1 (copy)
			if not (if p1.inputs(p2).initialFeedVisibleRows == nil then p1.inputs(p2).visibleRowsPerReveal ~= nil and (p1.inputs(p2).revealRowsComponent ~= nil and p1.inputs(p2).entryLayout ~= nil) else p1.inputs(p2).revealRowsComponent ~= nil and p1.inputs(p2).entryLayout ~= nil) then
				return nil
			end
			local InitialFeedVisibleRows = p1.inputs(p2).initialFeedVisibleRows
			local StartRow: number = p1.inputs(p2).startRow
			local InitialRows = nil
			
			if InitialFeedVisibleRows == nil or StartRow == nil then
				InitialRows = nil
			else
				local InitialFeedVisibleRowsDelta = InitialFeedVisibleRows - (StartRow - 1)
				InitialRows = if InitialFeedVisibleRowsDelta <= 0 then nil else InitialFeedVisibleRowsDelta
			end
			local VisibleRowsPerReveal = p1.inputs(p2).visibleRowsPerReveal
			local InitialFeedVisibleRows1: number = p1.inputs(p2).initialFeedVisibleRows
			local IsInitialFeedVisibleRowsAbove: boolean = InitialFeedVisibleRows1 ~= nil and InitialFeedVisibleRows1 > 0
			
			if IsInitialFeedVisibleRowsAbove then
				local VisibleRowsPerReveal1: number = p1.inputs(p2).visibleRowsPerReveal
				IsInitialFeedVisibleRowsAbove = VisibleRowsPerReveal1 ~= nil and VisibleRowsPerReveal1 > 0
			end
			if IsInitialFeedVisibleRowsAbove then
				local InitialFeedVisibleRows2 = p1.inputs(p2).initialFeedVisibleRows
				local StartRow1: number = p1.inputs(p2).startRow
				
				if (InitialFeedVisibleRows2 == nil or StartRow1 == nil or InitialFeedVisibleRows2 - (StartRow1 - 1) > 0) and InitialRows ~= nil then
					return {
						initialRows = InitialRows,
						rowsPerReveal = VisibleRowsPerReveal,
						resetKey = table.concat({
							tostring(p1.inputs(p2).initialFeedVisibleRows),
							tostring(VisibleRowsPerReveal),
							tostring(p1.inputs(p2).startRow),
							(tostring(p1.inputs(p2).sduiContext.dataUpdatedTimestamp))
						}, "|")
					}
				end
			end
			return nil
		end,
		revealConfigured = function(p2): boolean
			-- upvalues: p1 (copy)
			return if p1.inputs(p2).initialFeedVisibleRows == nil then p1.inputs(p2).visibleRowsPerReveal ~= nil and (p1.inputs(p2).revealRowsComponent ~= nil and p1.inputs(p2).entryLayout ~= nil) else p1.inputs(p2).revealRowsComponent ~= nil and p1.inputs(p2).entryLayout ~= nil
		end,
		hasRevealRowsConfig = function(p2): boolean
			-- upvalues: p1 (copy)
			local InitialFeedVisibleRows: number = p1.inputs(p2).initialFeedVisibleRows
			local IsInitialFeedVisibleRowsAbove: boolean = InitialFeedVisibleRows ~= nil and InitialFeedVisibleRows > 0
			
			if IsInitialFeedVisibleRowsAbove then
				local VisibleRowsPerReveal: number = p1.inputs(p2).visibleRowsPerReveal
				IsInitialFeedVisibleRowsAbove = VisibleRowsPerReveal ~= nil and VisibleRowsPerReveal > 0
			end
			return IsInitialFeedVisibleRowsAbove
		end,
		isFeedThresholdInvalid = function(p2): boolean
			-- upvalues: p1 (copy)
			local InitialFeedVisibleRows = p1.inputs(p2).initialFeedVisibleRows
			local StartRow: number = p1.inputs(p2).startRow
			
			return InitialFeedVisibleRows ~= nil and StartRow ~= nil and InitialFeedVisibleRows - (StartRow - 1) <= 0
		end
	}
end