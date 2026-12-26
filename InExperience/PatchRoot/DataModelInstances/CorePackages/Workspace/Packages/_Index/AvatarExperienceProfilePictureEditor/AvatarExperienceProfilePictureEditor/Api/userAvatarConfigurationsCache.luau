-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local PromiseModule = require(AvatarExperienceProfilePictureEditor.Parent.Promise)
local ParseUserAvatarConfigurationsV4Function = require(AvatarExperienceProfilePictureEditor.Shared.parseUserAvatarConfigurationsV4).parseUserAvatarConfigurationsV4
local _ = require(AvatarExperienceProfilePictureEditor.Shared.parseCloseupCameraConfig)
local UserAvatarConfigurationsApiModule = require(script.Parent.userAvatarConfigurationsApi)
local Tbl = {}
local Tbl1 = {}

local function normalizeSelectionTypes(Tbl) --[[ Line: 25 | Recovered 2 calls inlined by the compiler ]]
	if typeof(Tbl) == "string" then
		return { Tbl }
	else
		local Copy = table.clone(Tbl)
		table.sort(Copy)
		
		return Copy
	end
end

local function clearCacheEntry(Key) --[[ Line: 39 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Tbl (copy), Tbl1 (copy)
	Tbl[Key] = nil
	Tbl1[Key] = nil
end

return {
	buildCacheKey = function(p1, p2): string
		-- upvalues: normalizeSelectionTypes (copy)
		local Str = "%*:%*"
		local ConcatFunction = table.concat
		local NormalizeSelectionTypesResult = normalizeSelectionTypes(p2)
		return (Str:format(p1, (ConcatFunction(NormalizeSelectionTypesResult, ","))))
	end,
	fetchCached = function(p1, p2, p3)
		-- upvalues: UserAvatarConfigurationsApiModule (copy), Tbl (copy), PromiseModule (copy), Tbl1 (copy), ParseUserAvatarConfigurationsV4Function (copy), normalizeSelectionTypes (copy)
		local p4 = p3 or UserAvatarConfigurationsApiModule.DEFAULT_SELECTION_TYPES
		local Str = "%*:%*"
		local ConcatFunction = table.concat
		local NormalizeSelectionTypesResult = normalizeSelectionTypes(p4)
		local FormatResult: string = Str:format(p2, (ConcatFunction(NormalizeSelectionTypesResult, ",")))
		local Entry = Tbl[FormatResult]
		
		if Entry then
			return PromiseModule.resolve(Entry)
		end
		local Entry1 = Tbl1[FormatResult]
		
		if Entry1 then
			return Entry1
		else
			local v1 = UserAvatarConfigurationsApiModule.fetchUserAvatarConfigurations(p1, p2, p4):andThen(function(Result)
				-- upvalues: ParseUserAvatarConfigurationsV4Function (upval), Tbl (upval), FormatResult (copy), Tbl1 (upval)
				local Data = {
					response = Result,
					parsed = ParseUserAvatarConfigurationsV4Function(Result.responseBody)
				}
				Tbl[FormatResult] = Data
				Tbl1[FormatResult] = nil
				
				return Data
			end):catch(function(Err)
				-- upvalues: Tbl1 (upval), FormatResult (copy), PromiseModule (upval)
				Tbl1[FormatResult] = nil
				
				return PromiseModule.reject(Err)
			end)
			Tbl1[FormatResult] = v1
			
			return v1
		end
	end,
	invalidate = function(p1)
		-- upvalues: Tbl (copy), Tbl1 (copy), clearCacheEntry (copy)
		local Text: string = `{p1}:`
		
		for i in Tbl do
			if string.sub(i, 1, #Text) == Text then
				clearCacheEntry(i)
			end
		end
	end,
	clearCacheForTests = function()
		-- upvalues: Tbl (copy), Tbl1 (copy)
		table.clear(Tbl)
		table.clear(Tbl1)
	end
}