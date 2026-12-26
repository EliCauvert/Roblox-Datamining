-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local LocalizationModule = require(Parent.Localization)
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local _ = require(script.Parent.LibraryTypes)
local Data = {
	title = LocalizationStringsModule.LIBRARY_TITLE,
	empty = LocalizationStringsModule.LIBRARY_EMPTY,
	image = LocalizationStringsModule.LIBRARY_IMAGES_2D,
	sound = LocalizationStringsModule.LIBRARY_SOUNDS,
	modelUnavailable = LocalizationStringsModule.LIBRARY_MODEL_UNAVAILABLE,
	searchPlaceholder = LocalizationStringsModule.LIBRARY_SEARCH_PLACEHOLDER
}
local Data1 = {
	model = {
		LocalizationStringsModule.LIBRARY_OBJECTS_3D,
		"3D Objects"
	},
	object = { LocalizationStringsModule.LIBRARY_OBJECT, "Object" },
	world = { LocalizationStringsModule.LIBRARY_WORLD, "World" },
	searchEmpty = {
		LocalizationStringsModule.LIBRARY_SEARCH_EMPTY,
		"No search results found"
	},
	selectAll = {
		LocalizationStringsModule.LIBRARY_SELECT_ALL,
		"Select all"
	},
	selectFirst = {
		LocalizationStringsModule.LIBRARY_SELECT_FIRST,
		"Select first {count}"
	}
}

return function()
	-- upvalues: LocalizationModule (copy), Data (copy), ReactModule (copy), Data1 (copy)
	local UseLocalizationResult = LocalizationModule.Hooks.useLocalization(Data)
	local UseContextResult = ReactModule.useContext(LocalizationModule.LocalizationRoactContext)
	local Copy = table.clone(UseLocalizationResult)
	
	for i, Value in Data1 do
		local v1 = Value[1]
		local v2 = Value[2]
		local Success, Result = pcall(function()
			-- upvalues: UseContextResult (copy), v1 (copy)
			assert(UseContextResult ~= nil, "Library localization context is unavailable")
			
			return UseContextResult:Format(v1)
		end)
		Copy[i] = if Success and type(Result) == "string" and Result ~= "" and Result ~= v1 then Result else v2
	end
	local UseRefResult = ReactModule.useRef(Copy)
	
	for i1, Value1 in Copy do
		if UseRefResult.current[i1] ~= Value1 then
			UseRefResult.current = Copy
			break
		end
	end
	return UseRefResult.current
end