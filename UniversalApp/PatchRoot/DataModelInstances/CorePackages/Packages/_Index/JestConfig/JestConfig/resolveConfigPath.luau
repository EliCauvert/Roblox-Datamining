local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Error1 = LuauPolyfillModule.Error
local String = LuauPolyfillModule.String
local Console = LuauPolyfillModule.console
local ChalkLuaModule = require(Parent.ChalkLua)
local _ = require(Parent.JestTypes)
local JESTCONFIGBASENAME = require(script.Parent.constants).JEST_CONFIG_BASE_NAME
local DOCUMENTATIONNOTE = require(script.Parent.utils).DOCUMENTATION_NOTE
local Callback = nil
local Callback1 = nil
local Callback2 = nil

local function _(ModuleScript)
	-- upvalues: String (copy)
	return typeof(ModuleScript) == "Instance" and (ModuleScript:IsA("ModuleScript") and String.endsWith(ModuleScript.Name, ".config"))
end

local _ = function(Text): string
	-- upvalues: JESTCONFIGBASENAME (copy)
	return JESTCONFIGBASENAME .. Text
end

local ResolveConfigPathModule = {
	default = function(p1, p2, p3)
		-- upvalues: String (copy), Error1 (copy), Callback (ref)
		local P4 = p3 ~= nil and p3
		
		local function _(p4, p5)
			return p4[p5]
		end
		
		local ModuleScript = if typeof(p1) == "string" then p2[p1] else p1
		
		if typeof(ModuleScript) == "Instance" and (ModuleScript:IsA("ModuleScript") and String.endsWith(ModuleScript.Name, ".config")) then
			return ModuleScript
		end
		if ModuleScript == nil then
			error(Error1.new("Can't find a root directory while resolving a config file path.\n" .. ("Provided path to resolve: %s\n"):format((tostring(p1))) .. ("cwd: %s"):format((tostring(p2)))))
		end
		return Callback(ModuleScript, p1, p2, P4)
	end
}

local function isJestConfigFile(ModuleScript): boolean
	-- upvalues: JESTCONFIGBASENAME (copy)
	return ModuleScript:IsA("ModuleScript") and ModuleScript.Name == JESTCONFIGBASENAME
end

Callback = function(ModuleScript, p1, p2, p3)
	-- upvalues: Error1 (copy), Callback1 (ref), Array (copy), isJestConfigFile (copy), Console (copy), Callback2 (ref), Callback (ref)
	if ModuleScript == nil or typeof(ModuleScript.GetChildren) ~= "function" then
		error(Error1.new(Callback1(p1, p2)))
	end
	local FilterResult = Array.filter(ModuleScript:GetChildren(), function(p4)
		-- upvalues: isJestConfigFile (upval)
		local Success, Result = pcall(isJestConfigFile, p4)
		
		return Success and Result
	end)
	
	if not p3 and #FilterResult > 1 then
		Console.warn(Callback2(FilterResult))
	end
	if #FilterResult > 0 then
		return FilterResult[1]
	end
	if ModuleScript == game then
		error(Error1.new(Callback1(p1, p2)))
	end
	return Callback(ModuleScript.Parent, p1, p2, p3)
end

Callback1 = function(p1, p2): string
	-- upvalues: Array (copy), JESTCONFIGBASENAME (copy)
	return "Could not find a config file based on provided values:\n" .. ("path: \"%s\"\n"):format((tostring(p1))) .. ("cwd: \"%s\"\n"):format((tostring(p2))) .. "Config paths must be specified by either a direct path to a config script\n" .. "or a path to a directory. If directory is given, Jest will try to\n" .. ("traverse directory tree up, until it finds one of those files in exact order: %s."):format(Array.join(Array.map({ ".lua" }, function(Text): string
		-- upvalues: JESTCONFIGBASENAME (upval)
		return ("\"%s\""):format(JESTCONFIGBASENAME .. Text)
	end), " or "))
end

local _ = function(_): string
	return ""
end

Callback2 = function(FilterResult)
	-- upvalues: ChalkLuaModule (copy), Array (copy), DOCUMENTATIONNOTE (copy)
	return ChalkLuaModule.yellow({
		Array.join(Array.concat({}, {
			ChalkLuaModule.bold("● Multiple configurations found:")
		}, Array.map(FilterResult, function(p1): string
			return ("    * %s%s"):format(tostring(""), (tostring(p1)))
		end), {
			"",
			"  Implicit config resolution does not allow multiple configuration files.",
			"  Either remove unused config files or select one explicitly with `--config`."
		}), "\n"),
		DOCUMENTATIONNOTE
	})
end

return ResolveConfigPathModule