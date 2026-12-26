-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local CloudClientOffer = script:FindFirstAncestor("CloudClientOffer")
local SignalsModule = require(CloudClientOffer.Parent.Signals)
local CreateCloudClientOfferModule = require(CloudClientOffer.createCloudClientOffer)
local GetDefaultCloudClientOfferDependenciesFunction = require(CloudClientOffer.getDefaultCloudClientOfferDependencies).getDefaultCloudClientOfferDependencies

return SignalsModule.createComputed(function()
	-- upvalues: CreateCloudClientOfferModule (copy), GetDefaultCloudClientOfferDependenciesFunction (copy)
	return CreateCloudClientOfferModule(GetDefaultCloudClientOfferDependenciesFunction())
end)