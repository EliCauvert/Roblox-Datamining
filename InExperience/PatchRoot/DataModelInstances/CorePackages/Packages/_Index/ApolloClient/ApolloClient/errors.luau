-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local Module = {}
local Parent = script.Parent
local Parent1 = Parent.Parent
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local Boolean = LuauPolyfillModule.Boolean
local Array = LuauPolyfillModule.Array
local Error = LuauPolyfillModule.Error
local ToJSBooleanFunction = require(script.Parent.utilities.globals.null).toJSBoolean
local InvariantFunction: (any, any) -> () = require(Parent.jsutils.invariant).invariant
local Dev = require(Parent.utilities).DEV
InvariantFunction(typeof(Dev) == "boolean", (tostring(Dev)))
local _ = require(Parent1.GraphQL)
local IsNonEmptyArrayFunction = require(Parent.utilities).isNonEmptyArray
local HasOwnPropertyModule = require(Parent.luaUtils.hasOwnProperty)
local Meta = setmetatable({}, { __index = Error })
Meta.__index = Meta

function Module.isApolloError(p1)
	-- upvalues: HasOwnPropertyModule (copy)
	return HasOwnPropertyModule(p1, "graphQLErrors")
end

local function generateErrorMessage(NewResult): string
	-- upvalues: IsNonEmptyArrayFunction (copy), Array (copy), Boolean (copy), ToJSBooleanFunction (copy)
	local Text = ""
	
	if IsNonEmptyArrayFunction(NewResult.graphQLErrors) and IsNonEmptyArrayFunction(NewResult.graphQLErrors) or IsNonEmptyArrayFunction(NewResult.clientErrors) then
		for _, Value in pairs((Array.concat(Boolean.toJSBoolean(NewResult.graphQLErrors) and NewResult.graphQLErrors or {}, Boolean.toJSBoolean(NewResult.clientErrors) and NewResult.clientErrors or {}))) do
			Text ..= ("%s\n"):format(if ToJSBooleanFunction(Value) then Value.message else "Error message not found.")
		end
	end
	if NewResult.networkError ~= nil then
		local NetworkError = NewResult.networkError
		Text ..= ("%s\n"):format(if typeof(NetworkError) == "string" then NetworkError elseif NetworkError.message then NetworkError.message else NetworkError.error)
	end
	return (string.gsub(Text, "\n$", ""))
end

function Meta.new(ErrorMessage)
	-- upvalues: Error (copy), Boolean (copy), generateErrorMessage (copy), Meta (copy)
	local GraphQLErrors = ErrorMessage.graphQLErrors
	local ClientErrors = ErrorMessage.clientErrors
	local NetworkError = ErrorMessage.networkError
	local ErrorMessage1 = ErrorMessage.errorMessage
	local ExtraInfo = ErrorMessage.extraInfo
	local NewError = Error.new(ErrorMessage1)
	NewError.graphQLErrors = Boolean.toJSBoolean(GraphQLErrors) and GraphQLErrors or {}
	NewError.clientErrors = Boolean.toJSBoolean(ClientErrors) and ClientErrors or {}
	NewError.networkError = Boolean.toJSBoolean(NetworkError) and NetworkError or nil
	NewError.message = Boolean.toJSBoolean(ErrorMessage1) and ErrorMessage1 or generateErrorMessage(NewError)
	NewError.extraInfo = ExtraInfo
	
	return (setmetatable(NewError, Meta))
end

Module.ApolloError = Meta

return Module