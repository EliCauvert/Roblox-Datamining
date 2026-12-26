-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local PaginationVariantModule = require(Foundation.Enums.PaginationVariant)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local DirectionalPaginationModule = require(script.Parent.Variants.DirectionalPagination)
local MultiPagePaginationModule = require(script.Parent.Variants.MultiPagePagination)
local Data = {
	testId = "--foundation-pagination",
	variant = PaginationVariantModule.MultiPage
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Data (copy), PaginationVariantModule (copy), ReactModule (copy), MultiPagePaginationModule (copy), DirectionalPaginationModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Data)
	WithDefaultsModuleResult.ref = Ref
	
	if WithDefaultsModuleResult.variant == PaginationVariantModule.MultiPage then
		return ReactModule.createElement(MultiPagePaginationModule, WithDefaultsModuleResult)
	else
		return ReactModule.createElement(DirectionalPaginationModule, WithDefaultsModuleResult)
	end
end))