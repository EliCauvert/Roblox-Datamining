-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local SignalsReactModule = require(Parent1.SignalsReact)
local UseTokensFunction = require(Parent1.Foundation).Hooks.useTokens
local PlayerIconInfoStore = require(Parent1.PlayerIconInfoStore).PlayerIconInfoStore
local GetPlayerBadgeIconModule = require(Parent.Common.getPlayerBadgeIcon)
local LayoutValuesContextModule = require(Parent.Common.LayoutValuesContext)
local PlayerListIconModule = require(Parent.Common.PlayerListIcon)
local PlayerRelationshipStoreModule = require(Parent.Common.PlayerRelationshipStore)

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), LayoutValuesContextModule (copy), UseTokensFunction (copy), SignalsReactModule (copy), PlayerIconInfoStore (copy), PlayerRelationshipStoreModule (copy), GetPlayerBadgeIconModule (copy), PlayerListIconModule (copy)
	local UseContextResult = ReactModule.useContext(LayoutValuesContextModule)
	local UseTokensResult = UseTokensFunction()
	local UseSignalStateResult = SignalsReactModule.useSignalState(PlayerIconInfoStore.getPlayerIconInfoReactive(p1.player.UserId))
	
	return ReactModule.createElement(PlayerListIconModule, {
		icon = GetPlayerBadgeIconModule(UseContextResult, p1.player, UseSignalStateResult, (SignalsReactModule.useSignalState(PlayerRelationshipStoreModule.getPlayerRelationshipReactive(p1.player.UserId)))),
		size = UseTokensResult.Size.Size_400,
		layoutOrder = p1.layoutOrder
	})
end)