-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local HttpService = game:GetService("HttpService")
local SquadUrlModule = require(script.Parent.Parent.SQUAD_URL)
local _ = require(script.Parent.Parent.networkingSquadTypes)
local Packages = script:FindFirstAncestor("Packages")
local FFlagEnableSquadRegroupExperimentation = require(Packages.SharedFlags).FFlagEnableSquadRegroupExperimentation
local FFlagEnablePrivatePartyStartJoin = require(Packages.SharedFlags).FFlagEnablePrivatePartyStartJoin

return function(p1)
	-- upvalues: SquadUrlModule (copy), HttpService (copy), FFlagEnableSquadRegroupExperimentation (copy), FFlagEnablePrivatePartyStartJoin (copy)
	return (p1.roduxNetworking.POST("CreateExperienceInvite", function(Callback, p2)
		-- upvalues: SquadUrlModule (upval), HttpService (upval), FFlagEnableSquadRegroupExperimentation (upval), FFlagEnablePrivatePartyStartJoin (upval)
		return Callback(SquadUrlModule):path("group-up"):path("v1"):path("invite-to-experience"):body({
			membershipEntityId = p2.membershipEntityId,
			placeId = p2.placeId,
			requestId = HttpService:GenerateGUID(false),
			voteIdentifier = p2.voteIdentifier,
			source = if FFlagEnableSquadRegroupExperimentation then p2.source else nil,
			inviteType = if FFlagEnablePrivatePartyStartJoin then p2.inviteType else nil
		})
	end))
end