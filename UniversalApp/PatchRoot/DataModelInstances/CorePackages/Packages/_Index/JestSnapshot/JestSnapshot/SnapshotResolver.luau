local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local ErrorFunction = LuauPolyfillModule.Error
local Map = LuauPolyfillModule.Map
local String1 = LuauPolyfillModule.String
local PromiseModule = require(Parent.Promise)
local _ = require(Parent.JestTypes)
local RobloxSharedModule = require(Parent.RobloxShared)
local GetParentFunction = RobloxSharedModule.getParent
local CoreScriptSyncServiceDataModelService = RobloxSharedModule.getDataModelService("CoreScriptSyncService")
local Callback = nil
local Callback1 = nil
local NewMap = Map.new()
local SnapshotResolverModule = {
	EXTENSION = "snap",
	DOT_EXTENSION = ".snap",
	isSnapshotPath = function(p1)
		-- upvalues: String1 (copy)
		return String1.endsWith(p1, ".snap")
	end,
	buildSnapshotResolver = function(p1, _)
		-- upvalues: PromiseModule (copy), NewMap (copy), Callback (ref)
		return PromiseModule.resolve():andThen(function()
			-- upvalues: p1 (copy), NewMap (upval), Callback (upval)
			local RootDir = p1.rootDir
			local GetResult = NewMap:get(RootDir)
			local GetResult1 = if GetResult == nil then Callback():expect() else GetResult
			NewMap:set(RootDir, GetResult1)
			
			return GetResult1
		end)
	end
}

Callback = function()
	-- upvalues: PromiseModule (copy), Callback1 (ref)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: Callback1 (upval)
		return Callback1()
	end)
end

Callback1 = function()
	-- upvalues: CoreScriptSyncServiceDataModelService (copy), ErrorFunction (copy), GetParentFunction (copy)
	return {
		resolveSnapshotPath = function(_, Script1)
			-- upvalues: CoreScriptSyncServiceDataModelService (upval), ErrorFunction (upval), GetParentFunction (upval)
			return {
				getInstance = function()
					-- upvalues: Script1 (copy)
					local Name = Script1.Name
					local Snapshot = nil
					pcall(function()
						-- upvalues: Snapshot (ref), Script1 (upval), Name (copy)
						Snapshot = Script1.Parent.__snapshots__[Name .. ".snap"]
					end)
					
					return Snapshot
				end,
				getPath = function(): string
					-- upvalues: CoreScriptSyncServiceDataModelService (upval), ErrorFunction (upval), Script1 (copy), GetParentFunction (upval)
					if not CoreScriptSyncServiceDataModelService then
						error(ErrorFunction("Attempting to save snapshots in an environment where CoreScriptSyncService is inaccessible.\nYou may need to pass in --load.asRobloxScript."))
					end
					local Success, Result = pcall(function()
						-- upvalues: CoreScriptSyncServiceDataModelService (upval), Script1 (upval)
						return CoreScriptSyncServiceDataModelService:GetScriptFilePath(Script1)
					end)
					
					if not Success then
						if string.find(Result, "lacking permission 5") then
							error(ErrorFunction.new(string.format("Could not get a snapshot path for test file '%s'. You may need to pass in --load.asRobloxScript", Script1.Name)))
						else
							error(ErrorFunction.new(string.format("Could not get a snapshot path for test file '%s' because of the following error: %s", Script1.Name, Result)))
						end
					end
					return ("%s/__snapshots__/%s"):format(GetParentFunction(Result, 1), Script1.Name .. ".snap" .. ".lua")
				end
			}
		end
	}
end

return SnapshotResolverModule