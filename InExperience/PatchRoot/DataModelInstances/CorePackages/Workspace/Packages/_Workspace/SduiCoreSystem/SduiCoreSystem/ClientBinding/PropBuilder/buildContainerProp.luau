-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local _ = require(SduiCoreSystem.Parent.Signals)
local BuildRepeatedPropModule = require(SduiCoreSystem.ClientBinding.PropBuilder.buildRepeatedProp)
local BuildTablePropModule = require(SduiCoreSystem.ClientBinding.PropBuilder.buildTableProp)
local _ = require(SduiCoreSystem.SduiBuilderTypes)
local PropResultCategory = require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes).PropResultCategory

local function isArrayLike(Array): boolean --[[ Line: 21 | Recovered 1 call inlined by the compiler ]]
	local CountArray = #Array
	
	return CountArray > 0 and next(Array, CountArray) == nil
end

return function(_, Array, p1, p2, p3, p4)
	-- upvalues: PropResultCategory (copy), BuildRepeatedPropModule (copy), BuildTablePropModule (copy), isArrayLike (copy)
	if next(Array) == nil then
		return Array, PropResultCategory.Literal
	end
	if isArrayLike(Array) then
		return BuildRepeatedPropModule("literal", { array = Array }, p1, p2, p3, p4)
	else
		return BuildTablePropModule("literal", Array, p1, p2, p3, p4)
	end
end