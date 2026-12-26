-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local GetUniverseIdModule = require(InExperienceSideSheet.Utils.getUniverseId)
local GetRbxThumbFunction = FoundationModule.Utility.getRbxThumb
local ThumbnailType = FoundationModule.Enums.ThumbnailType
local ThumbnailSize = FoundationModule.Enums.ThumbnailSize

return function()
	-- upvalues: GetUniverseIdModule (copy), ReactModule (copy), GetRbxThumbFunction (copy), ThumbnailType (copy), ThumbnailSize (copy)
	local UniverseIdModule = GetUniverseIdModule()
	
	return ReactModule.useMemo(function()
		-- upvalues: UniverseIdModule (copy), GetRbxThumbFunction (upval), ThumbnailType (upval), ThumbnailSize (upval)
		if UniverseIdModule then
			return GetRbxThumbFunction(ThumbnailType.GameIcon, UniverseIdModule, ThumbnailSize.Small)
		else
			return nil
		end
	end, { UniverseIdModule })
end