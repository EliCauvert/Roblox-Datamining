-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local _ = require(Parent.RobloxAppEnums)
local _ = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local ReactModule = require(Parent.React)
local GetSduiFeedStoreModule = require(ServerDrivenUi.DataStore.getSduiFeedStore)
local GetItemCollectionKeyModule = require(ServerDrivenUi.DataStore.getItemCollectionKey)
local _ = require(ServerDrivenUi.DataStore.SduiFeedStoreTypes)
local FFlagLuaAppFixInlineSignalsReactPattern = require(Parent.SharedFlags).FFlagLuaAppFixInlineSignalsReactPattern

return function(p1, p2, p3, p4)
	-- upvalues: GetItemCollectionKeyModule (copy), FFlagLuaAppFixInlineSignalsReactPattern (copy), ReactModule (copy), GetSduiFeedStoreModule (copy), SignalsReactModule (copy)
	local ItemCollectionKeyModule = GetItemCollectionKeyModule(p2, p3)
	local p5 = p4 or p1
	
	return if FFlagLuaAppFixInlineSignalsReactPattern then SignalsReactModule.useSignalState((ReactModule.useCallback(function(p6)
		-- upvalues: GetSduiFeedStoreModule (upval), p5 (copy), ItemCollectionKeyModule (copy)
		return GetSduiFeedStoreModule(p5).getItemCollection(ItemCollectionKeyModule, true)(p6)
	end, { ItemCollectionKeyModule, p5 }))) else SignalsReactModule.useSignalState(function(p6)
		-- upvalues: GetSduiFeedStoreModule (upval), p5 (copy), ItemCollectionKeyModule (copy)
		return GetSduiFeedStoreModule(p5).getItemCollection(ItemCollectionKeyModule, true)(p6)
	end)
end