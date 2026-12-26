-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local RecipientListsModule = require(script.Parent.RecipientLists)
local _ = require(ShareSheet.Types)
local _ = require(script.Parent.RecipientSource)
local Data = {
	getResult = SignalsModule.createSignal({
		nextPageToken = nil,
		isFetchingNextPage = false,
		recipients = {},
		status = require(script.Parent.ListRecipientsStatus).Ready
	}),
	refresh = function() end,
	loadMore = function(_) end
}

return function(p1, p2)
	-- upvalues: ReactModule (copy), RecipientListsModule (copy), Data (copy), SignalsReactModule (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p2 (copy), RecipientListsModule (upval), p1 (copy), Data (upval)
		return if p2 then RecipientListsModule[p1]() else Data
	end, { p1, p2 })
	local UseSignalStateResult = SignalsReactModule.useSignalState(UseMemoResult.getResult)
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy)
		UseMemoResult.refresh()
	end, { UseMemoResult })
	
	return UseSignalStateResult, UseMemoResult
end