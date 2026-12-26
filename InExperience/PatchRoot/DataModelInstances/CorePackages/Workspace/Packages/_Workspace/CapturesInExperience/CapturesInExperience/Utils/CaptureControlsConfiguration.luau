-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local CryoModule = require(Parent1.Cryo)
local GetDeepValueFunction = require(Parent1.LuaSocialLibrariesDeps).SocialLibraries.config({}).Dictionary.getDeepValue
local GetLocalUserIdModule = require(Parent.Utils.getLocalUserId)
local ConstantsModule = require(Parent.Constants)
local CaptureControlsAppStorageEnabledEngineFeature = game:GetEngineFeature("CaptureControlsAppStorageEnabled")
local _Vector2 = Vector2.new(1, 0.5)
local T = {}
local Text = tostring(game.GameId)
local LocalUserIdModule = GetLocalUserIdModule((game:GetService("Players")))
local CaptureControlsStoredAnchorPoints = game:DefineFastInt("CaptureControlsStoredAnchorPoints", 100)

return {
	getStoredSnapAnchorPoint = function()
		-- upvalues: CaptureControlsAppStorageEnabledEngineFeature (copy), LocalUserIdModule (copy), _Vector2 (copy), AppStorageService (copy), ConstantsModule (copy), HttpService (copy), T (ref), GetDeepValueFunction (copy), Text (copy)
		if not CaptureControlsAppStorageEnabledEngineFeature or not LocalUserIdModule then
			return _Vector2
		end
		local Success, Result = pcall(function()
			-- upvalues: AppStorageService (upval), ConstantsModule (upval)
			return AppStorageService:GetItem(ConstantsModule.CaptureControlsPositionStorageKey)
		end)
		
		if not Success then
			return _Vector2
		end
		local Success1, Result1 = pcall(function()
			-- upvalues: HttpService (upval), Result (copy)
			return HttpService:JSONDecode(Result)
		end)
		
		if Success1 then
			T = Result1
			local DeepValue = GetDeepValueFunction(Result1, string.format("%s.%s", LocalUserIdModule, Text))
			
			return if DeepValue then Vector2.new(DeepValue.X, DeepValue.Y) else _Vector2
		else
			return _Vector2
		end
	end,
	setStoredSnapAnchorPoint = function(Vector)
		-- upvalues: CaptureControlsAppStorageEnabledEngineFeature (copy), LocalUserIdModule (copy), T (ref), Text (copy), CryoModule (copy), CaptureControlsStoredAnchorPoints (copy), AppStorageService (copy), ConstantsModule (copy), HttpService (copy)
		if not CaptureControlsAppStorageEnabledEngineFeature or not LocalUserIdModule then return end
		local Entry = T[LocalUserIdModule] or {}
		Entry[Text] = { X = Vector.X, Y = Vector.Y, timestamp = os.time() }
		local KeysResult = CryoModule.Dictionary.keys(Entry)
		
		if CaptureControlsStoredAnchorPoints < #KeysResult then
			local SortResult = CryoModule.List.sort(KeysResult, function(p1, p2): boolean
				-- upvalues: Entry (ref)
				return Entry[p2].timestamp < Entry[p1].timestamp
			end)
			local Set = CryoModule.List.toSet(CryoModule.List.removeRange(SortResult, CaptureControlsStoredAnchorPoints + 1, #SortResult))
			Entry = CryoModule.Dictionary.filter(Entry, function(_, p1)
				-- upvalues: Set (copy)
				return Set[p1]
			end)
		end
		local UnionResult = CryoModule.Dictionary.union(T, { [LocalUserIdModule] = Entry })
		AppStorageService:SetItem(ConstantsModule.CaptureControlsPositionStorageKey, HttpService:JSONEncode(UnionResult))
		T = UnionResult
	end
}