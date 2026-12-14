local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local UseClockFunction = require(Parent.ReactUtils).useClock
local Components = Foundation.Components
local _ = require(Components.Types)
local ViewModule = require(Components.View)
local RadiusModule = require(Foundation.Enums.Radius)
local UsePreferencesModule = require(Foundation.Providers.Preferences.usePreferences)
local UsePulseBindingModule = require(Foundation.Utility.usePulseBinding)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local LerpModule = require(Foundation.Utility.lerp)
local config = {
	testId = "--foundation-skeleton",
	radius = RadiusModule.None,
	Size = UDim2.fromScale(1, 1)
}
local list = {
	function(p1: number): Vector2
		return Vector2.new(p1 * 2 % 3 - 1.5, 0)
	end,
	{ "Color", "Offset", "Transparency", plainKeys = true }
}

local function Skeleton(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), Skeleton (copy), WithDefaultsModule (copy), config (copy), UseClockFunction (copy), UsePulseBindingModule (copy), UseTokensModule (copy), UsePreferencesModule (copy), RadiusModule (copy), LerpModule (copy), WithCommonPropsModule (copy), list (copy), ReactModule (copy), ViewModule (copy)
	local Shimmer1 = nil
	local CgResult = ReactCompilerRuntimeModule.cg(30, Skeleton)
	local CgResultEntry = CgResult[2]
	
	if CgResult[1] ~= p1 then
		CgResultEntry = WithDefaultsModule(p1, config)
		CgResult[1] = p1
		CgResult[2] = CgResultEntry
	end
	local UseClockResult = UseClockFunction()
	local UsePulseBindingModuleResult = UsePulseBindingModule(2)
	local UseTokensModuleResult = UseTokensModule()
	local UsePreferencesModuleResult = UsePreferencesModule()
	local _UDim = if CgResultEntry.radius == RadiusModule.None then nil else UDim.new(0, UseTokensModuleResult.Radius[CgResultEntry.radius])
	local Shimmer = UseTokensModuleResult.Color.Common.Shimmer
	Shimmer1 = Shimmer
	local Extended = UseTokensModuleResult.Color.Extended
	local ReducedMotion = UsePreferencesModuleResult.reducedMotion
	local CgResultEntry1 = CgResult[10]
	
	if CgResult[3] ~= Ref or CgResult[4] ~= CgResultEntry or CgResult[5] ~= UsePulseBindingModuleResult or CgResult[6] ~= Shimmer or CgResult[7] ~= Extended or CgResult[8] ~= ReducedMotion or CgResult[9] ~= _UDim then
		local White100 = nil
		if UsePreferencesModuleResult.reducedMotion then
			local CgResultEntry2 = CgResult[13]
			
			if CgResult[11] ~= UsePulseBindingModuleResult or CgResult[12] ~= Shimmer then
				local MapFunction = UsePulseBindingModuleResult.map
				local CgResultEntry3: (any) -> any = CgResult[15]
				
				if CgResult[14] ~= Shimmer then
					CgResultEntry3 = function(p2)
						-- upvalues: Shimmer1 (ref), LerpModule (upval)
						local Transparency: number = Shimmer1.Transparency
						
						return {
							Color3 = Shimmer1.Color3,
							Transparency = LerpModule(Transparency, Transparency - 0.1, p2)
						}
					end
					
					CgResult[14] = Shimmer
					CgResult[15] = CgResultEntry3
				end
				CgResultEntry2 = MapFunction(UsePulseBindingModuleResult, CgResultEntry3)
				CgResult[11] = UsePulseBindingModuleResult
				CgResult[12] = Shimmer
				CgResult[13] = CgResultEntry2
			end
			White100 = CgResultEntry2
		else
			White100 = UseTokensModuleResult.Color.Extended.White.White_100
		end
		CgResultEntry1 = WithCommonPropsModule(CgResultEntry, {
			cornerRadius = _UDim,
			backgroundStyle = White100,
			Size = CgResultEntry.Size,
			ref = Ref
		})
		CgResult[3] = Ref
		CgResult[4] = CgResultEntry
		CgResult[5] = UsePulseBindingModuleResult
		CgResult[6] = Shimmer
		CgResult[7] = Extended
		CgResult[8] = ReducedMotion
		CgResult[9] = _UDim
		CgResult[10] = CgResultEntry1
	end
	local Gradient = nil
	if UsePreferencesModuleResult.reducedMotion then
		Gradient = nil
	else
		local ShimmerColor3 = UseTokensModuleResult.Color.Common.Shimmer.Color3
		local WhiteColor3 = UseTokensModuleResult.Color.Extended.White.White_30.Color3
		local CgResultEntry4 = CgResult[18]
		
		if CgResult[16] ~= ShimmerColor3 or CgResult[17] ~= WhiteColor3 then
			CgResultEntry4 = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Shimmer1.Color3),
				ColorSequenceKeypoint.new(0.5, UseTokensModuleResult.Color.Extended.White.White_30.Color3),
				ColorSequenceKeypoint.new(1, Shimmer1.Color3)
			})
			CgResult[16] = ShimmerColor3
			CgResult[17] = WhiteColor3
			CgResult[18] = CgResultEntry4
		end
		local Transparency = UseTokensModuleResult.Color.Common.Shimmer.Transparency
		local Transparency1 = UseTokensModuleResult.Color.Extended.White.White_30.Transparency
		local NumberSequence1 = CgResult[21]
		
		if CgResult[19] ~= Transparency or CgResult[20] ~= Transparency1 then
			NumberSequence1 = NumberSequence.new({
				NumberSequenceKeypoint.new(0, Shimmer1.Transparency),
				NumberSequenceKeypoint.new(0.5, UseTokensModuleResult.Color.Extended.White.White_30.Transparency),
				NumberSequenceKeypoint.new(1, Shimmer1.Transparency)
			})
			CgResult[19] = Transparency
			CgResult[20] = Transparency1
			CgResult[21] = NumberSequence1
		end
		local CgResultEntry41 = CgResult[23]
		
		if CgResult[22] ~= UseClockResult then
			CgResultEntry41 = UseClockResult.map(UseClockResult, list[1])
			CgResult[22] = UseClockResult
			CgResult[23] = CgResultEntry41
		end
		local UIGradient = CgResult[27]
		
		if CgResult[24] ~= CgResultEntry4 or CgResult[25] ~= NumberSequence1 or CgResult[26] ~= CgResultEntry41 then
			UIGradient = ReactCompilerRuntimeModule.el("UIGradient", {
				Rotation = 15,
				Color = CgResultEntry4,
				Transparency = NumberSequence1,
				Offset = CgResultEntry41
			}, nil, list[2])
			CgResult[24] = CgResultEntry4
			CgResult[25] = NumberSequence1
			CgResult[26] = CgResultEntry41
			CgResult[27] = UIGradient
		end
		Gradient = UIGradient
	end
	local Element = CgResult[30]
	
	if CgResult[28] ~= CgResultEntry1 or CgResult[29] ~= Gradient then
		Element = ReactModule.createElement(ViewModule, CgResultEntry1, { Gradient = Gradient })
		CgResult[28] = CgResultEntry1
		CgResult[29] = Gradient
		CgResult[30] = Element
	end
	return Element
end

return ReactModule.memo(ReactModule.forwardRef(Skeleton))