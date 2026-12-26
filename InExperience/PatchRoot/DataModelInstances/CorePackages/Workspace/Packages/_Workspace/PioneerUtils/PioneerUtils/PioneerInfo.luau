-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local GetFStringPioneerLaunchPlaceIdFunction = require(script:FindFirstAncestor("PioneerUtils").Parent.SharedFlags).GetFStringPioneerLaunchPlaceId
local PioneerDataModelApiEngineFeature = game:GetEngineFeature("PioneerDataModelApi")
local Module = {
	isPioneerApp = function(): boolean
		-- upvalues: PioneerDataModelApiEngineFeature (copy)
		return if PioneerDataModelApiEngineFeature then game:IsPioneerApp() == true else false
	end,
	getPioneerSource = function()
		-- upvalues: PioneerDataModelApiEngineFeature (copy)
		if PioneerDataModelApiEngineFeature then
			return game:GetPioneerSource()
		else
			return nil
		end
	end
}

function Module.isDaveyBazooka()
	-- upvalues: Module (copy)
	local Success, Result = pcall(function(): boolean
		-- upvalues: Module (upval)
		return Module.getPioneerSource() == Enum.PioneerSource.DaveyBazooka
	end)
	
	return Success and Result
end

function Module.getPioneerRootPlaceId()
	-- upvalues: GetFStringPioneerLaunchPlaceIdFunction (copy), PioneerDataModelApiEngineFeature (copy)
	local FStringPioneerLaunchPlaceId = GetFStringPioneerLaunchPlaceIdFunction()
	
	if FStringPioneerLaunchPlaceId then
		return FStringPioneerLaunchPlaceId
	elseif PioneerDataModelApiEngineFeature then
		local PioneerRootPlaceId: number = game:GetPioneerRootPlaceId()
		
		return if type(PioneerRootPlaceId) == "number" and not (PioneerRootPlaceId <= 0) then PioneerRootPlaceId else nil
	else
		return nil
	end
end

return Module