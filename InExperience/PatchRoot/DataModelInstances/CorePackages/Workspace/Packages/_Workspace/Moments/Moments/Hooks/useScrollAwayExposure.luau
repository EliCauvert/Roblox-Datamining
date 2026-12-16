local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local AppNavBarModule = require(Parent.AppNavBar)
local MomentsCommonModule = require(Parent.MomentsCommon)
local ReactModule = require(Parent.React)
local FStringMomentsScrollAwayIxpLayerModule = require(Moments.Flags.FStringMomentsScrollAwayIxpLayer)

return function(p1, p2: number)
	-- upvalues: MomentsCommonModule (copy), AppNavBarModule (copy), ReactModule (copy), FStringMomentsScrollAwayIxpLayerModule (copy)
	local IsUseFormFactorResultMatch = MomentsCommonModule.Hooks.useFormFactor() == MomentsCommonModule.Enums.FormFactor.MobilePortrait
	local ScrollAwayEnabled = p1 and (p2 > 0 and (IsUseFormFactorResultMatch and AppNavBarModule.getScrollAwayEnabled()))
	ReactModule.useEffect(function()
		-- upvalues: ScrollAwayEnabled (copy), MomentsCommonModule (upval), FStringMomentsScrollAwayIxpLayerModule (upval)
		if ScrollAwayEnabled then
			MomentsCommonModule.Utils.logMomentsLayerExposure(FStringMomentsScrollAwayIxpLayerModule)
		end
	end, { ScrollAwayEnabled })
end