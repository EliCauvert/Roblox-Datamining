-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("GameInvite").Parent
local DataHydrationModule = require(Parent.DataHydration)
local UserModel = require(Parent.UserLib).Models.UserModel
local IsInThisServerModule = require(script.Parent.isInThisServer)
local InGame = DataHydrationModule.Presence.PresenceEnums.PresenceType.InGame

return function(p1, p2, p3): boolean
	-- upvalues: InGame (copy), IsInThisServerModule (copy), UserModel (copy)
	return if p1 == nil then p2 == nil or p2.presence == UserModel.PresenceType.IN_GAME else p1.userPresenceType == InGame and not IsInThisServerModule(p1, p3)
end