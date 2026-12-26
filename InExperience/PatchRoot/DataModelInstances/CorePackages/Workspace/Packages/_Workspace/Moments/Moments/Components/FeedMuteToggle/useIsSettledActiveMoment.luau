-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local VerticalPagerModule = require(Moments.Components.VerticalPager)
local UseFeedOptionalFunction = require(Moments.Components.Feed.FeedContext).useFeedOptional

return function()
	-- upvalues: VerticalPagerModule (copy), UseFeedOptionalFunction (copy), ReactModule (copy), SignalsModule (copy), SignalsReactModule (copy)
	local UseVerticalPagerResult = VerticalPagerModule.useVerticalPager()
	local Item = VerticalPagerModule.usePagerItem().item
	local UseFeedOptionalResult = UseFeedOptionalFunction()
	
	return SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), Item (copy), UseVerticalPagerResult (copy)
		return SignalsModule.createComputed(function(p1): boolean
			-- upvalues: Item (upval), UseVerticalPagerResult (upval)
			return Item ~= nil and UseVerticalPagerResult.store.getCurrentItem(p1) == Item
		end)
	end, { UseVerticalPagerResult, Item }))) and (UseFeedOptionalResult ~= nil and UseFeedOptionalResult.isActiveFeed)
end