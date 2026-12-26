-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local UseFeedFunction = require(Moments.Components.Feed.FeedContext).useFeed
local MomentsEndStateViewModule = require(script.Parent.MomentsEndStateView)
local Signal = SignalsModule.createSignal(true)

return function(Frame)
	-- upvalues: UseFeedFunction (copy), SignalsReactModule (copy), Signal (copy), ReactModule (copy), MomentsEndStateViewModule (copy)
	local UseFeedResult = UseFeedFunction()
	local UseSignalStateResult = SignalsReactModule.useSignalState(UseFeedResult.getCanLoadMoreBeyondLimit or Signal)
	local LoadMoreBeyondLimitFunction = UseFeedResult.loadMoreBeyondLimit
	
	return ReactModule.createElement(MomentsEndStateViewModule, {
		LayoutOrder = Frame.LayoutOrder,
		onLoadMore = ReactModule.useCallback(function()
			-- upvalues: LoadMoreBeyondLimitFunction (copy)
			if LoadMoreBeyondLimitFunction ~= nil then
				LoadMoreBeyondLimitFunction()
			end
		end, { LoadMoreBeyondLimitFunction }),
		showLoadMore = UseSignalStateResult
	})
end