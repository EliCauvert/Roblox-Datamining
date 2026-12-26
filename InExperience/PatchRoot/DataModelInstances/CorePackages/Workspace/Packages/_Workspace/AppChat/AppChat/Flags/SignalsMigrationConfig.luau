-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FFlagAppChatReadMessageListFromSignalsStoreModule = require(script.Parent.FFlagAppChatReadMessageListFromSignalsStore)
local FFlagAppChatIncrementalPaginationProjectionModule = require(script.Parent.FFlagAppChatIncrementalPaginationProjection)

return {
	shouldReadMessageListFromSignalsStore = FFlagAppChatReadMessageListFromSignalsStoreModule,
	shouldUseViewRecyclerMessageList = require(script.Parent.FFlagAppChatUseViewRecyclerMessageList) and (FFlagAppChatIncrementalPaginationProjectionModule and FFlagAppChatReadMessageListFromSignalsStoreModule)
}