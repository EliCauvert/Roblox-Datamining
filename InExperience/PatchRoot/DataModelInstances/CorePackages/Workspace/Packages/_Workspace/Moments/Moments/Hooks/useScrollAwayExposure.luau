local Parent = script:FindFirstAncestor("Moments").Parent
local AppNavBarModule = require(Parent.AppNavBar)
local MomentsCommonModule = require(Parent.MomentsCommon)
local ReactModule = require(Parent.React)
local SharedFlagsModule = require(Parent.SharedFlags)

return function(p1, p2: number)
	-- upvalues: MomentsCommonModule (copy), AppNavBarModule (copy), ReactModule (copy), SharedFlagsModule (copy)
	local IsUseFormFactorResultMatch = MomentsCommonModule.Hooks.useFormFactor() == MomentsCommonModule.Enums.FormFactor.MobilePortrait
	local ScrollAwayEnabled = p1 and (p2 > 0 and (IsUseFormFactorResultMatch and AppNavBarModule.getScrollAwayEnabled()))
	ReactModule.useEffect(function()
		-- upvalues: ScrollAwayEnabled (copy), MomentsCommonModule (upval), SharedFlagsModule (upval)
		if ScrollAwayEnabled then
			MomentsCommonModule.Utils.logMomentsLayerExposure(SharedFlagsModule.FStringMomentsScrollAwayIxpLayer)
		end
	end, { ScrollAwayEnabled })
end