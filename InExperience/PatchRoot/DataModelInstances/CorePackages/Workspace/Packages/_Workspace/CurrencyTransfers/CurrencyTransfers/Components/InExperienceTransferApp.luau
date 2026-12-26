-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local ReactModule = require(Parent.React)
local SharedFlagsModule = require(Parent.SharedFlags)
local InExperienceTransferFlowModule = require(CurrencyTransfers.Flows.InExperienceTransferFlow)
local InExperienceTransferUpsellAppModule = require(CurrencyTransfers.Components.InExperienceTransferUpsellApp)
local UseInExperienceTransferListenerEffectModule = require(CurrencyTransfers.Hooks.useInExperienceTransferListenerEffect)

return function()
	-- upvalues: ReactModule (copy), UseInExperienceTransferListenerEffectModule (copy), InExperienceTransferFlowModule (copy), SharedFlagsModule (copy), InExperienceTransferUpsellAppModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseResult = ReactModule.useCallback(function(p1)
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(function(p2)
			-- upvalues: p1 (copy)
			return if p2 == nil then p1 else p2
		end)
	end, {})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(nil)
	end, {})
	UseInExperienceTransferListenerEffectModule(UseResult)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseStateResult (copy), InExperienceTransferFlowModule (upval), UseResult1 (copy)
		if UseStateResult == nil then
			return nil
		else
			return InExperienceTransferFlowModule({ initiateResponse = UseStateResult, onClose = UseResult1 })
		end
	end, { UseStateResult, UseResult1 })
	local Element = if SharedFlagsModule.GetEngineFeatureEnablePromptRobuxTransferDedicatedUpsellEvent() then ReactModule.createElement(InExperienceTransferUpsellAppModule) else nil
	local ScreenGui = if UseMemoResult then ReactModule.createElement("ScreenGui", {
		DisplayOrder = 8,
		ScreenInsets = Enum.ScreenInsets.None,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	}, { InExperienceTransferFlow = UseMemoResult }) else nil
	
	if not ScreenGui and not Element then
		return nil
	elseif Element then
		return ReactModule.createElement(ReactModule.Fragment, nil, { FlowScreen = ScreenGui, UpsellApp = Element })
	else
		return ScreenGui
	end
end