local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local ConstantsModule = require(Foundation.Constants)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local MapBindableModule = require(Foundation.Utility.mapBindable)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local config = {
	transparency = 0,
	testId = "--foundation-backdrop",
	Size = UDim2.fromScale(2, 2)
}

local function Backdrop(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), Backdrop (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), MapBindableModule (copy), DashModule (copy), StateLayerAffordanceModule (copy), WithCommonPropsModule (copy), ConstantsModule (copy), ReactModule (copy), ViewModule (copy)
	local UseTokensModuleResult = nil
	local CgResult = ReactCompilerRuntimeModule.cg(7, Backdrop)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	UseTokensModuleResult = UseTokensModule()
	local Size = WithDefaultsModuleResult.Size
	local MapBindableModuleResult = MapBindableModule(WithDefaultsModuleResult.transparency, function(Alpha: number)
		-- upvalues: UseTokensModuleResult (ref)
		return {
			Color3 = UseTokensModuleResult.Color.Common.Backdrop.Color3,
			Transparency = math.lerp(UseTokensModuleResult.Color.Common.Backdrop.Transparency, 1, Alpha)
		}
	end)
	local OnActivated = WithDefaultsModuleResult.onActivated or DashModule.noop
	local CgResultEntry = CgResult[2]
	
	if CgResult[1] ~= true then
		CgResultEntry = { affordance = StateLayerAffordanceModule.None }
		CgResult[1] = true
		CgResult[2] = CgResultEntry
	end
	local AnchorPoint = WithDefaultsModuleResult.AnchorPoint
	local Position = WithDefaultsModuleResult.Position
	local CgResultEntry1 = CgResult[5]
	
	if CgResult[3] ~= AnchorPoint or CgResult[4] ~= Position then
		CgResultEntry1 = {
			["position-center-center"] = WithDefaultsModuleResult.Position == nil,
			["anchor-center-center"] = WithDefaultsModuleResult.AnchorPoint == nil
		}
		CgResult[3] = AnchorPoint
		CgResult[4] = Position
		CgResult[5] = CgResultEntry1
	end
	local WithCommonPropsModuleResult = WithCommonPropsModule(WithDefaultsModuleResult, {
		Size = Size,
		backgroundStyle = MapBindableModuleResult,
		onActivated = OnActivated,
		selection = ConstantsModule.MODAL.DISABLE_SELECTION,
		stateLayer = CgResultEntry,
		tag = CgResultEntry1,
		ref = Ref
	})
	local CgResultEntry2 = CgResult[7]
	
	if CgResult[6] ~= WithCommonPropsModuleResult then
		CgResultEntry2 = ReactModule.createElement(ViewModule, WithCommonPropsModuleResult)
		CgResult[6] = WithCommonPropsModuleResult
		CgResult[7] = CgResultEntry2
	end
	return CgResultEntry2
end

return ReactModule.memo(ReactModule.forwardRef(Backdrop))