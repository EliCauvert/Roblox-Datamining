-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Error1 = LuauPolyfillModule.Error
local Map = LuauPolyfillModule.Map
local PromiseModule = require(Parent.Promise)
local GraphQLModule = require(Parent.GraphQL)
local Kind = GraphQLModule.Kind
local ValidateFunction = GraphQLModule.validate
local SpecifiedRules = GraphQLModule.specifiedRules
local ConcatASTFunction = GraphQLModule.concatAST
local VersionInfo = GraphQLModule.versionInfo
local _ = require(script.Parent.loaders)
local AggregateError = require(script.Parent.AggregateError).AggregateError
local Callback = nil

local function validateGraphQlDocuments(p1, p2, p3)
	-- upvalues: Callback (ref), PromiseModule (copy), Map (copy), Kind (copy), Array (copy), ConcatASTFunction (copy), ValidateFunction (copy)
	local CallbackResult = if p3 == nil then Callback() else p3
	
	return PromiseModule.resolve():andThen(function()
		-- upvalues: Map (upval), p2 (copy), Kind (upval), Array (upval), PromiseModule (upval), ConcatASTFunction (upval), ValidateFunction (upval), p1 (copy), CallbackResult (copy)
		local NewMap = Map.new()
		local List = {}
		
		for _, Value in p2 do
			if Value.document then
				local Definitions = {}
				
				for _, Definition in Value.document.definitions do
					if Definition.kind == Kind.FRAGMENT_DEFINITION then
						NewMap:set(Definition.name.value, Definition)
					else
						table.insert(Definitions, Definition)
					end
				end
				table.insert(List, {
					location = Value.location,
					document = { kind = Kind.DOCUMENT, definitions = Definitions }
				})
			end
		end
		local List1 = {}
		local Data = {
			kind = Kind.DOCUMENT,
			definitions = Array.concat({}, NewMap:values())
		}
		PromiseModule.all(Array.map(List, function(p4)
			-- upvalues: PromiseModule (upval), ConcatASTFunction (upval), Data (copy), ValidateFunction (upval), p1 (upval), CallbackResult (upval), List1 (copy)
			return PromiseModule.resolve():andThen(function()
				-- upvalues: ConcatASTFunction (upval), Data (upval), p4 (copy), ValidateFunction (upval), p1 (upval), CallbackResult (upval), List1 (upval)
				local ValidateResult = ValidateFunction(p1, ConcatASTFunction({ Data, p4.document }), CallbackResult)
				
				if #ValidateResult > 0 then
					table.insert(List1, { filePath = p4.location, errors = ValidateResult })
				end
			end)
		end)):expect()
		
		return List1
	end)
end

Callback = function()
	-- upvalues: VersionInfo (copy), Array (copy), SpecifiedRules (copy)
	local MapResult = {
		"NoUnusedFragmentsRule",
		"NoUnusedVariablesRule",
		"KnownDirectivesRule"
	}
	
	if VersionInfo.major < 15 then
		MapResult = Array.map(MapResult, function(Text: string): string
			return (Text:gsub("Rule$", "", 1))
		end)
	end
	return Array.filter(SpecifiedRules, function(p4): boolean
		-- upvalues: Array (upval), MapResult (ref)
		return not Array.includes(MapResult, (debug.info(p4, "n")))
	end)
end

return {
	validateGraphQlDocuments = validateGraphQlDocuments,
	checkValidationErrors = function(List)
		-- upvalues: Error1 (copy), AggregateError (copy), Array (copy)
		if #List > 0 then
			local NewResults = {}
			
			for _, Value in List do
				for _, Error2 in Value.errors do
					local NewError = Error1.new()
					NewError.name = "GraphQLDocumentError"
					NewError.message = ("%s: %s"):format(tostring(NewError.name), (tostring(Error2.message)))
					NewError.stack = NewError.message
					
					if Error2.locations then
						for _, Location in Error2.locations do
							NewError.stack = tostring(NewError.stack) .. ("\n    at %s:%s:%s"):format(tostring(Value.filePath), tostring(Location.line), (tostring(Location.column)))
						end
					end
					table.insert(NewResults, NewError)
				end
			end
			error(AggregateError.new(NewResults, ("GraphQL Document Validation failed with %s errors;\n  %s"):format(tostring(#NewResults), (tostring(Array.join(Array.map(NewResults, function(p4, p5): string
				return ("Error %s: %s"):format(tostring(p5), (tostring(p4.stack)))
			end), "\n\n"))))))
		end
	end,
	createDefaultRules = Callback
}