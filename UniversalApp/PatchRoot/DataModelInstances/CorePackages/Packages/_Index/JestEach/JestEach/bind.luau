local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object
local String = LuauPolyfillModule.String
local NilPlaceholderModule = require(script.Parent.nilPlaceholder)
local _ = require(Parent.JestTypes)
local JestUtilModule = require(Parent.JestUtil)
local ErrorWithStack = JestUtilModule.ErrorWithStack
local ConvertDescriptorToStringFunction = JestUtilModule.convertDescriptorToString
local DefaultFunction = require(script.Parent.table.array).default
local DefaultFunction1 = require(script.Parent.table.template).default
local ValidationModule = require(script.Parent.validation)
local ExtractValidTemplateHeadingsFunction = ValidationModule.extractValidTemplateHeadings
local ValidateArrayTableFunction = ValidationModule.validateArrayTable
local ValidateTemplateTableArgumentsFunction = ValidationModule.validateTemplateTableArguments

local function v10()
	error("Method unavailable")
end

local Callback = nil
local Callback1 = nil
local Callback2 = nil
local Callback4 = nil
local Callback3 = nil
local BindModule = {
	default = function(p1, p2)
		-- upvalues: v10 (copy), ConvertDescriptorToStringFunction (copy), Callback (ref), Callback1 (ref), Callback2 (ref), Array (copy), Callback3 (ref), ErrorWithStack (copy)
		local v1 = p2 == nil or p2
		local Callback4 = p1 or v10
		
		return function(p3, ...)
			-- upvalues: ConvertDescriptorToStringFunction (upval), Callback (upval), Callback1 (upval), Callback2 (upval), Array (upval), Callback4 (copy), Callback3 (upval), v1 (copy), ErrorWithStack (upval)
			local List = if select("#", ...) > 0 then { ... } else {}
			
			local function eachBind(p4, p5, p6)
				-- upvalues: ConvertDescriptorToStringFunction (upval), Callback (upval), List (copy), Callback1 (upval), p3 (copy), Callback2 (upval), Array (upval), Callback4 (upval), Callback3 (upval), v1 (upval), ErrorWithStack (upval), eachBind (copy)
				local ConvertDescriptorToStringResult = ConvertDescriptorToStringFunction(p4)
				local Success, Result = pcall(function()
					-- upvalues: Callback (upval), List (upval), Callback1 (upval), ConvertDescriptorToStringResult (ref), p3 (upval), Callback2 (upval), Array (upval), Callback4 (upval), Callback3 (upval), v1 (upval), p5 (copy), p6 (copy)
					return (Array.forEach(if Callback(List) then Callback1(ConvertDescriptorToStringResult, p3) else Callback2(ConvertDescriptorToStringResult, p3, List), function(p7)
						-- upvalues: Callback4 (upval), Callback3 (upval), v1 (upval), p5 (upval), p6 (upval)
						return Callback4(p7.title, Callback3(v1, p7.arguments, p5), p6)
					end))
				end)
				
				if Success then
					return Result
				else
					local NewErrorWithStack = ErrorWithStack.new(Result.message, eachBind)
					
					return Callback4(ConvertDescriptorToStringResult, function()
						-- upvalues: NewErrorWithStack (copy)
						error(NewErrorWithStack)
					end)
				end
			end
			
			return eachBind
		end
	end
}

Callback = function(p1): boolean
	return #p1 == 0
end

Callback1 = function(p1, p2)
	-- upvalues: ValidateArrayTableFunction (copy), DefaultFunction (copy)
	ValidateArrayTableFunction(p2)
	
	return DefaultFunction(p1, p2)
end

Callback2 = function(p1, Entry, p2)
	-- upvalues: Array (copy), Callback4 (ref), ValidateTemplateTableArgumentsFunction (copy), DefaultFunction1 (copy)
	local CallbackResult = Callback4(if Array.isArray(Entry) then Entry[1] else Entry)
	ValidateTemplateTableArgumentsFunction(CallbackResult, p2)
	
	return DefaultFunction1(p1, CallbackResult, p2)
end

Callback4 = function(p1)
	-- upvalues: String (copy), ExtractValidTemplateHeadingsFunction (copy)
	return String.split(ExtractValidTemplateHeadingsFunction(p1):gsub("%s+", ""), "|")
end

Callback3 = function(p1, Arguments, Callback)
	-- upvalues: NilPlaceholderModule (copy), Array (copy), Object (copy)
	local DebugInfo = if typeof(Callback) == "function" then debug.info(Callback, "a") else 0
	local _ = nil
	
	local function replaceNilPlaceholders(NilPlaceholderModule1)
		-- upvalues: NilPlaceholderModule (upval), Array (upval), replaceNilPlaceholders (ref), Object (upval)
		if NilPlaceholderModule1 == NilPlaceholderModule then
			return nil
		elseif Array.isArray(NilPlaceholderModule1) then
			return Array.map(NilPlaceholderModule1, function(p2)
				-- upvalues: replaceNilPlaceholders (upval)
				return replaceNilPlaceholders(p2)
			end)
		elseif typeof(NilPlaceholderModule1) == "table" then
			Array.forEach(Object.keys(NilPlaceholderModule1), function(Key)
				-- upvalues: NilPlaceholderModule1 (copy), replaceNilPlaceholders (upval)
				NilPlaceholderModule1[Key] = replaceNilPlaceholders(NilPlaceholderModule1[Key])
			end)
			
			return NilPlaceholderModule1
		else
			return NilPlaceholderModule1
		end
	end
	
	local _ = nil
	
	local function unpackTable(p2, p3, ...)
		-- upvalues: unpackTable (ref), replaceNilPlaceholders (ref)
		local CountP18 = if p3 == nil then #p2 else p3
		
		return if CountP18 == 0 then ... else unpackTable(p2, CountP18 - 1, replaceNilPlaceholders(p2[CountP18]), ...)
	end
	
	return if p1 and #Arguments < DebugInfo then function(p2)
		-- upvalues: Callback (copy), unpackTable (ref), Arguments (copy)
		return Callback(unpackTable(Arguments), p2)
	end else function()
		-- upvalues: Callback (copy), unpackTable (ref), Arguments (copy)
		return Callback(unpackTable(Arguments))
	end
end

return BindModule