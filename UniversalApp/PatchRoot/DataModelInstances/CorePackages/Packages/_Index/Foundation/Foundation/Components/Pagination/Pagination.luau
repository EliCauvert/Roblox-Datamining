local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local PaginationVariantModule = require(Foundation.Enums.PaginationVariant)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local DirectionalPaginationModule = require(script.Parent.Variants.DirectionalPagination)
local MultiPagePaginationModule = require(script.Parent.Variants.MultiPagePagination)
local config = {
	testId = "--foundation-pagination",
	variant = PaginationVariantModule.MultiPage
}

local function Pagination(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), Pagination (copy), WithDefaultsModule (copy), config (copy), PaginationVariantModule (copy), ReactModule (copy), MultiPagePaginationModule (copy), DirectionalPaginationModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(7, Pagination)
	local CgResultEntry = CgResult[3]
	
	if CgResult[1] ~= p1 or CgResult[2] ~= Ref then
		CgResultEntry = WithDefaultsModule(p1, config)
		CgResultEntry.ref = Ref
		CgResult[1] = p1
		CgResult[2] = Ref
		CgResult[3] = CgResultEntry
	end
	if CgResultEntry.variant == PaginationVariantModule.MultiPage then
		local CgResultEntry1 = CgResult[7]
		
		if CgResult[6] ~= CgResultEntry then
			CgResultEntry1 = ReactModule.createElement(MultiPagePaginationModule, CgResultEntry)
			CgResult[6] = CgResultEntry
			CgResult[7] = CgResultEntry1
		end
		return CgResultEntry1
	else
		local CgResultEntry2 = CgResult[5]
		
		if CgResult[4] ~= CgResultEntry then
			CgResultEntry2 = ReactModule.createElement(DirectionalPaginationModule, CgResultEntry)
			CgResult[4] = CgResultEntry
			CgResult[5] = CgResultEntry2
		end
		return CgResultEntry2
	end
end

ReactCompilerRuntimeModule.am(Pagination, true)

return ReactModule.memo(ReactModule.forwardRef(Pagination))