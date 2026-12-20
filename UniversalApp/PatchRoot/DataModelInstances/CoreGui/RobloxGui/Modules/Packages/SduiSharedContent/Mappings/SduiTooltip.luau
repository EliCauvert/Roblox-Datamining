local SduiSharedContentTooltipGates = require(script:FindFirstAncestor("SduiSharedContent").Parent.Host.HostScope).declare("SduiSharedContent.tooltipGates", function()
	return {}
end)

return table.freeze({
	create = function(_, Key)
		-- upvalues: SduiSharedContentTooltipGates (copy)
		local GetResult = SduiSharedContentTooltipGates.get()
		local GetResultEntry = GetResult[Key]
		
		if GetResultEntry == nil then
			GetResultEntry = {
				inputs = function(p1, p2)
					-- upvalues: Key (copy)
					return if p1.nested("anchor", p2) == nil then nil else Key.inputs(p1, p2)
				end
			}
			GetResult[Key] = GetResultEntry
		end
		return GetResultEntry
	end,
	title = function(p1, p2)
		return p1.props(p2).title or ""
	end
})