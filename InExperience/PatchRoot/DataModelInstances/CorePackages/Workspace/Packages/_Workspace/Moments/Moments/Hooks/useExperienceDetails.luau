-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local GameGetGameInfoStoreModule = require(Parent.DataHydration.GameGetGameInfoStore)
local FFlagMomentsServeEDPVideos = require(Parent.SharedFlags).FFlagMomentsServeEDPVideos
local UseSignalStateFunction = SignalsReactModule.useSignalState
local CreateComputedFunction = SignalsModule.createComputed
local Config = {
	name = nil,
	creatorName = nil,
	isCreatorVerified = false,
	rootPlaceId = nil
}
local Computed = CreateComputedFunction(function()
	return nil
end)

return function(p1)
	-- upvalues: GameGetGameInfoStoreModule (copy), Computed (copy), UseSignalStateFunction (copy), Config (copy), FFlagMomentsServeEDPVideos (copy)
	local Text = if p1 and p1 ~= 0 then tostring(p1) else nil
	local UseSignalStateResult = UseSignalStateFunction(if Text then GameGetGameInfoStoreModule(false).getAndFetchGameInfo(Text).data else Computed)
	
	if UseSignalStateResult == nil then
		return Config
	else
		local Creator = UseSignalStateResult.creator
		
		return {
			name = UseSignalStateResult.name,
			creatorName = if Creator then Creator.name else nil,
			isCreatorVerified = if Creator then Creator.hasVerifiedBadge == true else false,
			rootPlaceId = if FFlagMomentsServeEDPVideos then tonumber(UseSignalStateResult.rootPlaceId) else nil
		}
	end
end