-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local UserLib = script:FindFirstAncestor("UserLib")
local Parent = UserLib.Parent
local CryoModule = require(Parent.Cryo)
local PromiseUtilities = require(Parent.AppCommonLib).Utils.PromiseUtilities
local _ = require(UserLib.Utils)
local PromiseModule = require(Parent.Promise)
local ConstantsModule = require(UserLib.Utils.Constants)
local GetRbxthumbWithTypeSizeAndOptionsFunction = require(UserLib.Utils).getRbxthumbWithTypeSizeAndOptions

local function subdivideEntries(p1, p2: number)
	-- upvalues: CryoModule (copy)
	local Ranges = {}
	
	for i = 1, #p1, p2 do
		table.insert(Ranges, (CryoModule.List.getRange(p1, i, i + p2 - 1)))
	end
	return Ranges
end

local function makePreloadAsyncPromise(p3, p4, p5)
	-- upvalues: PromiseModule (copy), ConstantsModule (copy), GetRbxthumbWithTypeSizeAndOptionsFunction (copy)
	return (PromiseModule.new(function(Callback: () -> (), _)
		-- upvalues: p3 (copy), p4 (copy), ConstantsModule (upval), GetRbxthumbWithTypeSizeAndOptionsFunction (upval), p5 (copy)
		local List = {}
		local T = {}
		
		for _, Value in p3 do
			T[Value] = {}
			
			for _, Value1 in p4 do
				T[Value][Value1.thumbnailType] = T[Value][Value1.thumbnailType] or {}
				local v1 = GetRbxthumbWithTypeSizeAndOptionsFunction(Value, ConstantsModule.RbxAvatarThumbnailTypeFromEnumToRbxthumbType[Value1.thumbnailType], ConstantsModule.RbxThumbnailSizeToNumberSize[Value1.thumbnailSize])
				T[Value][Value1.thumbnailType][Value1.thumbnailSize] = v1
				table.insert(List, v1)
			end
		end;
		(p5 or game:GetService("ContentProvider")):PreloadAsync(List)
		Callback()
	end))
end

return function(p6, p7, p8)
	-- upvalues: subdivideEntries (copy), PromiseModule (copy), ConstantsModule (copy), GetRbxthumbWithTypeSizeAndOptionsFunction (copy), PromiseUtilities (copy)
	return function(_)
		-- upvalues: subdivideEntries (upval), p6 (copy), p7 (copy), p8 (copy), PromiseModule (upval), ConstantsModule (upval), GetRbxthumbWithTypeSizeAndOptionsFunction (upval), PromiseUtilities (upval)
		local NewResults = {}
		
		for _, Value in pairs((subdivideEntries(p6, 100))) do
			table.insert(NewResults, (PromiseModule.new(function(Callback: () -> (), _)
				-- upvalues: Value (copy), p7 (copy), ConstantsModule (upval), GetRbxthumbWithTypeSizeAndOptionsFunction (upval), p8 (copy)
				local List = {}
				local T = {}
				
				for _, Value1 in Value do
					T[Value1] = {}
					
					for _, Value11 in p7 do
						T[Value1][Value11.thumbnailType] = T[Value1][Value11.thumbnailType] or {}
						local v2 = GetRbxthumbWithTypeSizeAndOptionsFunction(Value1, ConstantsModule.RbxAvatarThumbnailTypeFromEnumToRbxthumbType[Value11.thumbnailType], ConstantsModule.RbxThumbnailSizeToNumberSize[Value11.thumbnailSize])
						T[Value1][Value11.thumbnailType][Value11.thumbnailSize] = v2
						table.insert(List, v2)
					end
				end;
				(p8 or game:GetService("ContentProvider")):PreloadAsync(List)
				Callback()
			end)))
		end
		return PromiseUtilities.Batch(NewResults)
	end
end