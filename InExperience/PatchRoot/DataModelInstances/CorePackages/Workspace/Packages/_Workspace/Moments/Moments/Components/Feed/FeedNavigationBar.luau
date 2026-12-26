-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(script.Parent.FeedTypes)
local NavigationBarModule = require(script.Parent.NavigationBar)

return function(p1)
	-- upvalues: SignalsReactModule (copy), ReactModule (copy), NavigationBarModule (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(p1.pager.getItems)
	local UseSignalStateResult1: number = SignalsReactModule.useSignalState(p1.pager.getCurrentIndex)
	local CountUseSignalStateResult = #UseSignalStateResult
	local UseSignalStateResultEntry = UseSignalStateResult[CountUseSignalStateResult]
	local CountUseSignalStateResult1: number = if UseSignalStateResultEntry == nil or UseSignalStateResultEntry.kind ~= "skeleton" then CountUseSignalStateResult else CountUseSignalStateResult - 1
	
	return ReactModule.createElement(NavigationBarModule, {
		active = p1.active,
		currentIndex = math.min(UseSignalStateResult1, (math.max(CountUseSignalStateResult1, 1))),
		numItems = CountUseSignalStateResult1,
		onScrollToNext = p1.onScrollToNext,
		onScrollToPrevious = p1.onScrollToPrevious,
		zIndex = p1.zIndex
	})
end