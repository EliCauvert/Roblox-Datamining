local PageRuntimeErrorsModule = require(script.Parent.Generated.PageRuntimeErrors)
local PageRuntime = require(script:FindFirstAncestor("PageRuntime").Parent.Host.createLogger)("PageRuntime")
local Frozen = table.freeze({ current = nil })

return table.freeze({
	frameRef = function(p1)
		-- upvalues: Frozen (copy), PageRuntime (copy), PageRuntimeErrorsModule (copy)
		return if p1 == nil then Frozen else setmetatable({}, {
			__index = function(_, p2)
				-- upvalues: p1 (copy)
				return if p2 == "current" then p1.getScrollingFrame(false) else nil
			end,
			__newindex = function()
				-- upvalues: PageRuntime (upval), PageRuntimeErrorsModule (upval)
				PageRuntime.warning("the page's scrolling frame ref is read-only; the write is ignored (the page frame owns the scroller)")
				PageRuntimeErrorsModule.report("layout", "the page's scrolling frame ref is read-only; the write is ignored (the page frame owns the scroller)", nil)
			end
		})
	end,
	changed = function(p1)
		return if p1 == nil then nil else p1.scrollChanged
	end
})