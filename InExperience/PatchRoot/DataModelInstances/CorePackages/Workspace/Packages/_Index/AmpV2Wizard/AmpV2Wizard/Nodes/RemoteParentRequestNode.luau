-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local _ = require(AmpV2Wizard.Types)
local CreateVpcNodeModule = require(AmpV2Wizard.Nodes.createVpcNode)
local ParentConsent = CreateVpcNodeModule("ParentConsent")
local ParentLink = CreateVpcNodeModule("ParentLink")

return function(p1)
	-- upvalues: ParentConsent (copy), ParentLink (copy)
	if (p1.props.action or "ParentLink") == "ParentConsent" then
		return ParentConsent(p1)
	else
		return ParentLink(p1)
	end
end