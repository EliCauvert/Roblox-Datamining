-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local _ = require(AmpV2Wizard.Types)
local FFlagAmpV2WizardRetryAmpModule = require(AmpV2Wizard.Flags.FFlagAmpV2WizardRetryAmp)
local TextScreenNodeModule = require(AmpV2Wizard.Nodes.TextScreenNode)
local OdpHandoffNodeModule = require(AmpV2Wizard.Nodes.OdpHandoffNode)
local CreateOdpSessionNodeModule = require(AmpV2Wizard.Nodes.CreateOdpSessionNode)
local PinEntryNodeModule = require(AmpV2Wizard.Nodes.PinEntryNode)
local UserAgreementNodeModule = require(AmpV2Wizard.Nodes.UserAgreementNode)
local AgreementConsentsNodeModule = require(AmpV2Wizard.Nodes.AgreementConsentsNode)
local VerificationMethodSelectionNodeModule = require(AmpV2Wizard.Nodes.VerificationMethodSelectionNode)
local SessionPollingNodeModule = require(AmpV2Wizard.Nodes.SessionPollingNode)
local RedirectNodeModule = require(AmpV2Wizard.Nodes.RedirectNode)
local RemoteParentRequestNodeModule = require(AmpV2Wizard.Nodes.RemoteParentRequestNode)
local Default = {
	TextScreen = { component = TextScreenNodeModule },
	OdpHandoff = { fillsViewport = true, component = OdpHandoffNodeModule },
	CreateOdpSession = {
		ownsLoadingState = true,
		component = CreateOdpSessionNodeModule
	},
	PinEntry = { fillsViewport = true, component = PinEntryNodeModule },
	UserAgreement = {
		fillsViewport = true,
		component = UserAgreementNodeModule
	},
	AgreementConsents = {
		fillsViewport = true,
		component = AgreementConsentsNodeModule
	},
	VerificationMethodSelection = {
		fillsViewport = true,
		component = VerificationMethodSelectionNodeModule
	},
	SessionPolling = {
		ownsLoadingState = true,
		component = SessionPollingNodeModule
	},
	Redirect = { ownsLoadingState = true, component = RedirectNodeModule },
	RemoteParentRequest = {
		ownsLoadingState = true,
		component = RemoteParentRequestNodeModule
	},
	OdpAgeEstimation = {
		ownsLoadingState = true,
		component = require(AmpV2Wizard.Nodes.OdpAgeEstimationNode)
	},
	OdpGovernmentId = {
		ownsLoadingState = true,
		component = require(AmpV2Wizard.Nodes.OdpGovernmentIdNode)
	}
}
local Module = {
	default = Default,
	get = function(p1, p2)
		local v1 = p1[p2]
		
		return if v1 then v1.component else nil
	end,
	ownsLoadingState = function(p1, p2): boolean
		local v1 = p1[p2]
		
		return v1 ~= nil and v1.ownsLoadingState == true
	end,
	fillsViewport = function(p1, p2): boolean
		local v1 = p1[p2]
		
		return v1 ~= nil and v1.fillsViewport == true
	end
}

function Module.capabilities(p1)
	-- upvalues: Default (copy), FFlagAmpV2WizardRetryAmpModule (copy), Module (copy), RemoteParentRequestNodeModule (copy)
	local p2 = p1 or Default
	local List = {}
	
	for i in p2 do
		table.insert(List, i)
	end
	if FFlagAmpV2WizardRetryAmpModule and Module.get(p2, "RemoteParentRequest") == RemoteParentRequestNodeModule then
		table.insert(List, "RemoteParentRequestRetryAmp")
	end
	table.sort(List)
	
	return List
end

return Module