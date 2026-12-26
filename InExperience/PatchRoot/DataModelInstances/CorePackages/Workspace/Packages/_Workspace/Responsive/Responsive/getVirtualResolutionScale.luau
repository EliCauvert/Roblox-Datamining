-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script:FindFirstAncestor("Responsive").Parent
local IsTenFootInterfaceFunction = require(Parent.AppCommonLib).isTenFootInterface
local GetFFlagApplyResolutionScaleFunction = require(Parent.SharedFlags).GetFFlagApplyResolutionScale

function getVirtualResolutionScale()
	-- upvalues: GetFFlagApplyResolutionScaleFunction (copy), IsTenFootInterfaceFunction (copy)
	return if GetFFlagApplyResolutionScaleFunction() then if IsTenFootInterfaceFunction() then 1.5 else 1 else nil
end

return getVirtualResolutionScale