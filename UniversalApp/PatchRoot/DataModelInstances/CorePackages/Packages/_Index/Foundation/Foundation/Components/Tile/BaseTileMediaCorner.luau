local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local GetBaseTileMediaCornersModule = require(script.Parent.getBaseTileMediaCorners)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

local function BaseTileMediaCorner(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), BaseTileMediaCorner (copy), GetBaseTileMediaCornersModule (copy), UseTokensModule (copy), ReactModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(2, BaseTileMediaCorner)
	local BaseTileMediaCornersModule = GetBaseTileMediaCornersModule(UseTokensModule(), p1.isContained)
	local CgResultEntry = CgResult[2]
	
	if CgResult[1] ~= BaseTileMediaCornersModule then
		CgResultEntry = ReactModule.createElement("UICorner", BaseTileMediaCornersModule)
		CgResult[1] = BaseTileMediaCornersModule
		CgResult[2] = CgResultEntry
	end
	return CgResultEntry
end

return ReactModule.memo(BaseTileMediaCorner)