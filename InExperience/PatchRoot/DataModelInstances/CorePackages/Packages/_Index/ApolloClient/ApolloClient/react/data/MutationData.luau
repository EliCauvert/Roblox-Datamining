-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local Parent = script.Parent.Parent.Parent
local LuauPolyfillModule = require(Parent.Parent.LuauPolyfill)
local Boolean = LuauPolyfillModule.Boolean
local Object = LuauPolyfillModule.Object
local EqualModule = require(Parent.jsutils.equal)
local DocumentType = require(script.Parent.Parent.parser).DocumentType
local ApolloError = require(Parent.errors).ApolloError
local _ = require(script.Parent.Parent.types.types)
local OperationData = require(script.Parent.OperationData).OperationData
local MergeOptionsFunction = require(Parent.core).mergeOptions
local _ = require(Parent.link.core)
local Meta = setmetatable({}, { __index = OperationData })
Meta.__index = Meta

function Meta.new(Options)
	-- upvalues: OperationData (copy), Boolean (copy), DocumentType (copy), Meta (copy)
	local NewOperationData = OperationData.new(Options.options, Options.context)
	
	function NewOperationData.runMutation(p1)
		-- upvalues: NewOperationData (copy), Boolean (upval)
		if p1 == nil then
			p1 = {}
		end
		NewOperationData:onMutationStart()
		local NewMutationId = NewOperationData:generateNewMutationId()
		
		return NewOperationData:mutate(p1):andThen(function(Result)
			-- upvalues: NewOperationData (upval), NewMutationId (copy)
			NewOperationData:onMutationCompleted(Result, NewMutationId)
			
			return Result
		end):catch(function(Err)
			-- upvalues: NewOperationData (upval), NewMutationId (copy), Boolean (upval)
			local Options = NewOperationData:getOptions()
			local OnErrorFunction: (any, any) -> () = Options.onError
			NewOperationData:onMutationError(Err, NewMutationId)
			
			if not Boolean.toJSBoolean(OnErrorFunction) then
				error(Err)
				
				return
			end
			OnErrorFunction(Options, Err)
			
			return { data = nil, errors = Err }
		end)
	end
	
	NewOperationData:verifyDocumentType(Options.options.mutation, DocumentType.Mutation)
	NewOperationData.result = Options.result
	NewOperationData.setResult = Options.setResult
	NewOperationData.mostRecentMutationId = 0
	
	return (setmetatable(NewOperationData, Meta))
end

function Meta:execute(p1)
	-- upvalues: DocumentType (copy), Object (copy)
	self.isMounted = true
	self:verifyDocumentType(self:getOptions().mutation, DocumentType.Mutation)
	
	return {
		self.runMutation,
		Object.assign({}, p1, { client = self:refreshClient().client })
	}
end

function Meta:afterExecute()
	self.isMounted = true
	
	return function(...)
		-- upvalues: self (copy)
		return self:unmount(...)
	end
end

function Meta:cleanup() end

function Meta:mutate(p1)
	-- upvalues: MergeOptionsFunction (copy)
	return self:refreshClient().client:mutate(MergeOptionsFunction(self:getOptions(), p1))
end

function Meta:onMutationStart()
	if not self.result.loading and not self:getOptions().ignoreResults then
		self:updateResult({ loading = true, error = nil, data = nil, called = true })
	end
end

function Meta:onMutationCompleted(p1, NewMutationId)
	-- upvalues: ApolloError (copy), Boolean (copy)
	local Options = self:getOptions()
	local OnCompletedFunction = Options.onCompleted
	local IgnoreResults = Options.ignoreResults
	local Data = p1.data
	local Errors = p1.errors
	local NewApolloError = if Errors and #Errors > 0 then ApolloError.new({ graphQLErrors = Errors }) else nil
	
	local function callOncomplete()
		-- upvalues: Boolean (upval), OnCompletedFunction (copy), Data (copy)
		if Boolean.toJSBoolean(OnCompletedFunction) then
			return OnCompletedFunction(Data)
		else
			return nil
		end
	end
	
	if self:isMostRecentMutation(NewMutationId) and not IgnoreResults then
		self:updateResult({
			called = true,
			loading = false,
			data = Data,
			error = NewApolloError
		})
	end
	if Boolean.toJSBoolean(OnCompletedFunction) then
		local _ = OnCompletedFunction(Data)
	end
end

function Meta:onMutationError(Errors, NewMutationId)
	if self:isMostRecentMutation(NewMutationId) then
		self:updateResult({
			loading = false,
			data = nil,
			called = true,
			error = Errors
		})
	end
end

function Meta:generateNewMutationId()
	self.mostRecentMutationId += 1
	
	return self.mostRecentMutationId
end

function Meta:isMostRecentMutation(MostRecentMutationId): boolean
	return self.mostRecentMutationId == MostRecentMutationId
end

function Meta:updateResult(PreviousResult)
	-- upvalues: EqualModule (copy)
	if self.isMounted and (not self.previousResult or not EqualModule(self.previousResult, PreviousResult)) then
		self:setResult(PreviousResult)
		self.previousResult = PreviousResult
		
		return PreviousResult
	else
		return nil
	end
end

return { MutationData = Meta }