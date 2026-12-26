-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local LuauPolyfillModule = require(Parent1.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Error1 = LuauPolyfillModule.Error
local DevAssertFunction = require(Parent1.jsutils.devAssert).devAssert
local GraphQLError = require(Parent1.error.GraphQLError).GraphQLError
local _ = require(Parent1.language.ast)
local _ = require(Parent1.type.schema)
local VisitorModule = require(Parent1.language.visitor)
local VisitFunction = VisitorModule.visit
local VisitInParallelFunction = VisitorModule.visitInParallel
local AssertValidSchemaFunction = require(Parent1.type.validate).assertValidSchema
local TypeInfoModule = require(Parent1.utilities.TypeInfo)
local TypeInfo = TypeInfoModule.TypeInfo
local VisitWithTypeInfoFunction = TypeInfoModule.visitWithTypeInfo
local SpecifiedRulesModule = require(Parent.specifiedRules)
local SpecifiedRules = SpecifiedRulesModule.specifiedRules
local SpecifiedSDLRules = SpecifiedRulesModule.specifiedSDLRules
local ValidationContextModule = require(Parent.ValidationContext)
local SDLValidationContext = ValidationContextModule.SDLValidationContext
local ValidationContext = ValidationContextModule.ValidationContext
local Module = {
	validate = function(p1, p2, p3, p4, p5)
		-- upvalues: SpecifiedRules (copy), TypeInfo (copy), DevAssertFunction (copy), AssertValidSchemaFunction (copy), ValidationContext (copy), GraphQLError (copy), VisitInParallelFunction (copy), Array (copy), VisitFunction (copy), VisitWithTypeInfoFunction (copy)
		local SpecifiedRules1 = if p3 then p3 else SpecifiedRules
		local Config = if p4 then p4 else { maxErrors = nil }
		local NewTypeInfo = if p5 then p5 else TypeInfo.new(p1)
		DevAssertFunction(p2, "Must provide document.")
		AssertValidSchemaFunction(p1)
		local T = {}
		local List = {}
		local NewValidationContext = ValidationContext.new(p1, p2, NewTypeInfo, function(p6)
			-- upvalues: Config (copy), List (copy), GraphQLError (upval), T (copy)
			if Config.maxErrors ~= nil and Config.maxErrors <= #List then
				table.insert(List, GraphQLError.new("Too many validation errors, error limit reached. Validation aborted."))
				error(T)
			end
			table.insert(List, p6)
		end)
		local VisitInParallelResult = VisitInParallelFunction(Array.map(SpecifiedRules1, function(Callback)
			-- upvalues: NewValidationContext (copy)
			return Callback(NewValidationContext)
		end))
		local Success, Result = pcall(function()
			-- upvalues: VisitFunction (upval), p2 (copy), VisitWithTypeInfoFunction (upval), NewTypeInfo (copy), VisitInParallelResult (copy)
			VisitFunction(p2, VisitWithTypeInfoFunction(NewTypeInfo, VisitInParallelResult))
		end)
		
		if not Success and Result ~= T then
			error(Result)
		end
		return List
	end,
	validateSDL = function(p1, p2, p3)
		-- upvalues: SpecifiedSDLRules (copy), SDLValidationContext (copy), Array (copy), VisitFunction (copy), VisitInParallelFunction (copy)
		local List = {}
		local NewSDLValidationContext = SDLValidationContext.new(p1, p2, function(p4)
			-- upvalues: List (copy)
			table.insert(List, p4)
		end)
		VisitFunction(p1, VisitInParallelFunction((Array.map(if p3 then p3 else SpecifiedSDLRules, function(Callback)
			-- upvalues: NewSDLValidationContext (copy)
			return Callback(NewSDLValidationContext)
		end))))
		
		return List
	end
}

function Module.assertValidSDL(p1)
	-- upvalues: Module (copy), Error1 (copy), Array (copy)
	local ValidateSDLResult = Module.validateSDL(p1)
	
	if #ValidateSDLResult ~= 0 then
		error(Error1.new(table.concat(Array.map(ValidateSDLResult, function(p2)
			return p2.message
		end), "\n\n")))
	end
end

function Module.assertValidSDLExtension(p1, p2)
	-- upvalues: Module (copy), Error1 (copy), Array (copy)
	local ValidateSDLResult = Module.validateSDL(p1, p2)
	
	if #ValidateSDLResult ~= 0 then
		error(Error1.new(table.concat(Array.map(ValidateSDLResult, function(p3)
			return if typeof(p3) == "string" then p3 else p3.message
		end), "\n\n")))
	end
end

return Module