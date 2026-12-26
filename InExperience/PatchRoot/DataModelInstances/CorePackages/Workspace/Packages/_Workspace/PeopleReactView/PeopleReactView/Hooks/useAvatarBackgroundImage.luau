-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("PeopleReactView").Parent
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local AvatarBackgroundModule = require(Parent.DataHydration.AvatarBackground)
local Signal = SignalsModule.createSignal(nil)

return function(A: number)
	-- upvalues: AvatarBackgroundModule (copy), Signal (copy), SignalsReactModule (copy)
	local AvatarBackgroundStore = AvatarBackgroundModule.getAvatarBackgroundStore(false)
	local Data = if A > 0 then AvatarBackgroundStore.getAndFetchAvatarBackground(A).data else Signal
	local UseSignalStateResult = SignalsReactModule.useSignalState(Data)
	local AssetId = UseSignalStateResult and UseSignalStateResult.assetId
	
	return if AssetId then AvatarBackgroundModule.getAvatarBackgroundImageUrl(AssetId) else nil
end