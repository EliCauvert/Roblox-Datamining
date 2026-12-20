local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local String = LuauPolyfillModule.String
local ChalkLuaModule = require(Parent.ChalkLua)
local _ = require(Parent.JestTypes)
local GetTypeFunction = require(Parent.JestGetType).getType
local ValidationError = require(Parent.JestValidate).ValidationError
local UtilsModule = require(script.Parent.utils)
local BULLET = UtilsModule.BULLET
local DOCUMENTATIONNOTE = UtilsModule.DOCUMENTATION_NOTE
local JSON = require(Parent.RobloxShared).nodeUtils.JSON
local Callback = nil
local list = { "table", "string", "ModuleScript" }
local Message: string = ("%sReporter Validation Error"):format((tostring(BULLET)))

local function createReporterError(p1, p2)
	-- upvalues: ChalkLuaModule (copy), Array (copy), list (copy), GetTypeFunction (copy), ValidationError (copy), Message (copy), DOCUMENTATIONNOTE (copy)
	return ValidationError.new(Message, ("  Reporter at index %s must be of type:\n"):format((tostring(p1))) .. ("    %s\n"):format(ChalkLuaModule.green(ChalkLuaModule.bold(Array.join(list, " or ")))) .. "  but instead received:\n" .. ("    %s"):format(ChalkLuaModule.red(ChalkLuaModule.bold(GetTypeFunction(p2)))), DOCUMENTATIONNOTE)
end

local function createArrayReporterError(p1, p2, p3, Options, p4, p5)
	-- upvalues: ChalkLuaModule (copy), GetTypeFunction (copy), Array (copy), String (copy), JSON (copy), ValidationError (copy), Message (copy), DOCUMENTATIONNOTE (copy)
	return ValidationError.new(Message, ("  Unexpected value for %s "):format(p5) .. ("at index %s of reporter at index %s\n"):format(tostring(p3), (tostring(p2))) .. "  Expected:\n" .. ("    %s\n"):format(ChalkLuaModule.red(ChalkLuaModule.bold(p4))) .. "  Got:\n" .. ("    %s\n"):format(ChalkLuaModule.green(ChalkLuaModule.bold(GetTypeFunction(Options)))) .. "  Reporter configuration:\n" .. ("    %s"):format(ChalkLuaModule.green(ChalkLuaModule.bold(Array.join(String.split(JSON.stringify(p1, nil, 2), "\n"), "\n    ")))), DOCUMENTATIONNOTE)
end

local ReporterValidationErrorsModule = {
	createReporterError = createReporterError,
	createArrayReporterError = createArrayReporterError,
	validateReporters = function(p1)
		-- upvalues: Array (copy), Callback (ref), createReporterError (copy)
		return Array.every(p1, function(p2, p3): boolean
			-- upvalues: Callback (upval), createReporterError (upval)
			if typeof(p2) == "table" then
				Callback(p2, p3)
			elseif typeof(p2) ~= "string" and typeof(p2) ~= "Instance" then
				error(createReporterError(p3, p2))
			end
			return true
		end)
	end
}

Callback = function(p1, p2)
	-- upvalues: createArrayReporterError (copy)
	local Reporter = p1.reporter
	local Options = p1.options
	
	if typeof(Reporter) ~= "string" and (typeof(Reporter) ~= "Instance" or not Reporter:IsA("ModuleScript")) then
		error(createArrayReporterError(p1, p2, 0, Reporter, "ModuleScript or string", "reporter name"))
		
		return
	end
	if typeof(Options) ~= "table" then
		error(createArrayReporterError(p1, p2, 1, Options, "table", "Reporter Configuration"))
	end
end

return ReporterValidationErrorsModule