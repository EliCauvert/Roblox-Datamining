local ClaimTetheredModule = require(script:FindFirstAncestor("PageRuntime").Parent.AppShell.claimTethered)

return function(p1, p2, p3, EntryKey)
	-- upvalues: ClaimTetheredModule (copy)
	return function(p4, p5)
		-- upvalues: ClaimTetheredModule (upval), p2 (copy), p3 (copy), EntryKey (copy), p1 (copy)
		local ClaimTetheredModuleResult, ClaimTetheredModuleResult2 = ClaimTetheredModule(p2.tethered, p2.focusFrames, `{p3}/{p4}`, {
			onOpenChanged = if p5 then p5.onOpenChanged else nil,
			entryKey = EntryKey
		})
		p1.onDispose(ClaimTetheredModuleResult2)
		
		return ClaimTetheredModuleResult
	end
end