-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local UserInputService = game:GetService("UserInputService")
local UpsellFlowModule = require(Parent.Enums.UpsellFlow)
local GetUpsellFlowModule = require(Parent.NativeUpsell.getUpsellFlow)
local GetAppFeaturePoliciesFunction = require(Parent1.UniversalAppPolicy).getAppFeaturePolicies

return function(): boolean
	-- upvalues: UserInputService (copy), GetUpsellFlowModule (copy), GetAppFeaturePoliciesFunction (copy), UpsellFlowModule (copy)
	local UpsellFlowModule1 = GetUpsellFlowModule((UserInputService:GetPlatform()))
	
	return if GetAppFeaturePoliciesFunction().getShouldUseDMCCALegalDisclosureInApp() then true else UpsellFlowModule1 == UpsellFlowModule.Web
end