-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("PeekView").Parent
local TModule = require(Parent.t)
local MutedErrorFunction = require(Parent.Loggers).mutedError
local StrictInterfaceResult = TModule.strictInterface({ page = TModule.string, dismissMethod = TModule.string })
local StrictInterfaceResult1 = TModule.strictInterface({
	page = TModule.string,
	dismissMethod = TModule.string,
	locale = TModule.optional(TModule.string),
	universeId = TModule.string,
	source = TModule.string,
	index = TModule.number
})
local UnionResult = TModule.union(StrictInterfaceResult, StrictInterfaceResult1)

return {
	dismissMethodEnum = {
		topBarTap = "topBarTap",
		scrimTap = "scrimTap",
		swipe = "swipe",
		handleTap = "handleTap"
	},
	logEvent = function(p1, p2, p3)
		-- upvalues: UnionResult (copy), MutedErrorFunction (copy)
		local UnionResultResult, UnionResultResult2 = UnionResult(p3)
		
		if not UnionResultResult then
			MutedErrorFunction(UnionResultResult2)
		end
		p1:sendEventDeferred(p2, "uiPeekViewDismissed", p3)
	end
}