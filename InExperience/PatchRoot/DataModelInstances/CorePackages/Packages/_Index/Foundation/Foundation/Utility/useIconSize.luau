-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local _ = require(Foundation.Components.Types)
local IconSizeModule = require(Foundation.Enums.IconSize)
local FlagsModule = require(Foundation.Utility.Flags)
local DevAssertModule = require(Foundation.Utility.devAssert)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

local function isNumber(p1): boolean --[[ Line: 13 | Recovered 1 call inlined by the compiler ]]
	return typeof(p1) == "number" or typeof(p1) == "table" and typeof(p1:getValue()) == "number"
end

return function(p1, p2, p3)
	-- upvalues: UseTokensModule (copy), IconSizeModule (copy), FlagsModule (copy), DevAssertModule (copy), isNumber (copy)
	local UseTokensModuleResult = UseTokensModule()
	local Map = if p2 then {
		[IconSizeModule.XSmall] = if p3 then UseTokensModuleResult.Size.Size_400 else UseTokensModuleResult.Size.Size_300,
		[IconSizeModule.Small] = if p3 then UseTokensModuleResult.Size.Size_500 else UseTokensModuleResult.Size.Size_400,
		[IconSizeModule.Medium] = if p3 then UseTokensModuleResult.Size.Size_600 else UseTokensModuleResult.Size.Size_500,
		[IconSizeModule.Large] = if p3 then UseTokensModuleResult.Size.Size_700 else UseTokensModuleResult.Size.Size_600,
		[IconSizeModule.XLarge] = if p3 then UseTokensModuleResult.Size.Size_800 else UseTokensModuleResult.Size.Size_700,
		[IconSizeModule.XXLarge] = if p3 then UseTokensModuleResult.Size.Size_900 else UseTokensModuleResult.Size.Size_800
	} else {
		[IconSizeModule.XSmall] = UseTokensModuleResult.Size.Size_200,
		[IconSizeModule.Small] = UseTokensModuleResult.Size.Size_400,
		[IconSizeModule.Medium] = UseTokensModuleResult.Size.Size_900,
		[IconSizeModule.Large] = UseTokensModuleResult.Size.Size_1200,
		[IconSizeModule.XLarge] = UseTokensModuleResult.Size.Size_2400,
		[IconSizeModule.XXLarge] = 24 * UseTokensModuleResult.Size.Size_200
	}
	local XOffset = nil
	
	if p2 and isNumber(p1) then
		XOffset = p1
	elseif typeof(p1) ~= "number" and (typeof(p1) ~= "table" or typeof(p1:getValue()) ~= "number") then
		XOffset = Map[p1]
	end
	if XOffset == nil then
		if FlagsModule.FoundationDevOnlyPropAsserts then
			DevAssertModule(false, "Invalid icon size: " .. tostring(p1))
			XOffset = Map[IconSizeModule.Medium]
		else
			error("Invalid icon size: " .. tostring(p1))
		end
	end
	return if typeof(XOffset) == "table" then XOffset:map(function(XOffset): UDim2
		return UDim2.fromOffset(XOffset, XOffset)
	end) else UDim2.fromOffset(XOffset, XOffset)
end