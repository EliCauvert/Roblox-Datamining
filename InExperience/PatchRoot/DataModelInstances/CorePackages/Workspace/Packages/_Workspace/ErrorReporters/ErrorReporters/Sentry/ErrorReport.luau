-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.9ms ]]

local Parent = script:FindFirstAncestor("ErrorReporters").Parent
local CryoModule = require(Parent.Cryo)
local TModule = require(Parent.t)
local _ = require(Parent.SentrySdk)
local ProcessErrorStackModule = require(script.Parent.Parent.ProcessErrorStack)
local ConstantsModule = require(script.Parent.Constants)
local OptionalResult = TModule.optional(TModule.map(TModule.string, TModule.some(TModule.string, TModule.number, TModule.boolean)))
local OptionalResult1 = TModule.optional(TModule.map(TModule.string, function(p1)
	-- upvalues: TModule (copy)
	local function checkTypeRecursive(List)
		-- upvalues: checkTypeRecursive (copy), TModule (upval)
		if type(List) ~= "table" then
			return TModule.some(TModule.string, TModule.number, TModule.boolean)(List), nil
		end
		local CheckTypeRecursiveResult2 = nil
		for i, Value in pairs(List) do
			local CheckTypeRecursiveResult
			CheckTypeRecursiveResult, CheckTypeRecursiveResult2 = checkTypeRecursive(Value)
			
			if not CheckTypeRecursiveResult then
				return false, string.format("error when checking key: %s - %s", i, CheckTypeRecursiveResult2 or "unknown error")
			end
		end
		return true, nil
	end
	
	local CheckTypeRecursiveResult, CheckTypeRecursiveResult2 = checkTypeRecursive(p1)
	
	return CheckTypeRecursiveResult, CheckTypeRecursiveResult2
end))
local OptionalResult2 = TModule.optional(TModule.map(TModule.string, (TModule.map(TModule.string, TModule.some(TModule.string, TModule.number, TModule.boolean)))))
local InterfaceResult = TModule.interface({
	type = TModule.optional(TModule.string),
	category = TModule.optional(TModule.string),
	message = TModule.optional(TModule.string),
	data = TModule.optional(TModule.table),
	level = TModule.optional(TModule.string),
	timestamp = TModule.optional(TModule.number),
	origin = TModule.optional(TModule.string)
})
local OptionalResult3 = TModule.optional(TModule.array(InterfaceResult))
local StrictInterfaceResult = TModule.strictInterface({
	guessed_frame = TModule.optional(TModule.boolean),
	funcName = TModule.optional(TModule.string),
	address = TModule.optional(TModule.string),
	line = TModule.optional(TModule.string),
	column = TModule.optional(TModule.string),
	sourceCode = TModule.optional(TModule.string),
	library = TModule.optional(TModule.string),
	debug_identifier = TModule.optional(TModule.string),
	faulted = TModule.optional(TModule.boolean),
	registers = TModule.optional(TModule.map(TModule.string, TModule.some(TModule.string, TModule.number)))
})
local StrictInterfaceResult1 = TModule.strictInterface({
	name = TModule.optional(TModule.string),
	fault = TModule.optional(TModule.boolean),
	stack = TModule.optional(TModule.array(StrictInterfaceResult))
})
local IntersectionResult = TModule.intersection(TModule.strictInterface({
	threads = TModule.map(TModule.string, StrictInterfaceResult1),
	message = TModule.optional(TModule.string),
	level = TModule.optional(TModule.string),
	attributes = OptionalResult,
	annotations = OptionalResult1,
	tags = TModule.optional(TModule.map(TModule.string, TModule.string)),
	customMetadata = OptionalResult2,
	breadcrumbs = OptionalResult3,
	timestamp = TModule.optional(TModule.number)
}))
local Module = {
	IAttributes = OptionalResult,
	IAnnotations = OptionalResult1,
	ICustomMetadata = OptionalResult2,
	IBreadcrumbs = OptionalResult3
}
Module.__index = Module

function Module.validate(p2)
	-- upvalues: IntersectionResult (copy)
	return IntersectionResult(p2)
end

function Module.new()
	-- upvalues: Module (copy)
	local Config = {
		threads = {},
		attributes = {},
		annotations = {},
		customMetadata = {},
		breadcrumbs = {}
	}
	setmetatable(Config, Module)
	
	return Config
end

function Module:addAttributes(p2)
	-- upvalues: CryoModule (copy)
	if type(p2) == "table" then
		self.attributes = CryoModule.Dictionary.join(self.attributes, p2)
	else
		warn("Cannot add attributes of type: ", (type(p2)))
	end
end

function Module:addAnnotations(Annotations)
	-- upvalues: CryoModule (copy)
	if type(Annotations) == "table" then
		self.annotations = CryoModule.Dictionary.join(self.annotations, Annotations)
	else
		warn("Cannot add annotations of type: ", (type(Annotations)))
	end
end

local function sanitizeCustomMetadataGroup(List)
	if type(List) ~= "table" then
		return nil
	end
	local T = {}
	
	for i, Value in pairs(List) do
		local ValueType = type(Value)
		
		if ValueType == "string" or ValueType == "number" or ValueType == "boolean" then
			T[i] = Value
		end
	end
	return if next(T) == nil then nil else T
end

function Module:addCustomMetadata(List)
	-- upvalues: sanitizeCustomMetadataGroup (copy), CryoModule (copy)
	if type(List) ~= "table" then
		warn("Cannot add custom metadata of type: ", (type(List)))
		
		return
	end
	local CustomMetadata = self.customMetadata
	
	for i, Value in pairs(List) do
		local SanitizeCustomMetadataGroupResult = sanitizeCustomMetadataGroup(Value)
		
		if SanitizeCustomMetadataGroupResult ~= nil then
			local CustomMeta = CustomMetadata[i]
			
			if CustomMeta == nil then
				CustomMetadata[i] = SanitizeCustomMetadataGroupResult
			else
				CustomMetadata[i] = CryoModule.Dictionary.join(CustomMeta, SanitizeCustomMetadataGroupResult)
			end
		end
	end
	self.customMetadata = CustomMetadata
end

function Module:addBreadcrumb(p2)
	if type(p2) == "table" then
		table.insert(self.breadcrumbs, {
			type = p2.type or "default",
			category = p2.category,
			message = p2.message,
			data = p2.data,
			level = p2.level or "info",
			origin = p2.origin,
			timestamp = p2.timestamp or os.time()
		})
	else
		warn("Cannot add breadcrumb of type: ", (type(p2)))
	end
end

function Module:addBreadcrumbs(List)
	if type(List) ~= "table" then
		warn("Cannot add breadcrumbs of type: ", (type(List)))
		
		return
	end
	for _, Value in ipairs(List) do
		self:addBreadcrumb(Value)
	end
end

function Module.fromMessageAndStack(Message, Stack, Level)
	-- upvalues: Module (copy), ConstantsModule (copy), ProcessErrorStackModule (copy)
	local NewModule = Module.new()
	NewModule.message = Message
	NewModule.level = Level or ConstantsModule.DEFAULT_ERROR_LEVEL
	local ProcessErrorStackModuleResult, ProcessErrorStackModuleResult2 = ProcessErrorStackModule(Stack)
	
	for _, Value in ProcessErrorStackModuleResult do
		if Value.sourceCode and ProcessErrorStackModuleResult2[Value.sourceCode] then
			Value.sourceCode = ProcessErrorStackModuleResult2[Value.sourceCode].path
		end
	end
	NewModule.threads = {
		main = { name = "main", stack = ProcessErrorStackModuleResult }
	}
	
	return NewModule
end

function Module:fromDetails()
	-- upvalues: Module (copy), ConstantsModule (copy)
	local FromMessageAndStackResult = nil
	if self.stack then
		FromMessageAndStackResult = Module.fromMessageAndStack(self.message, self.stack, self.level)
	else
		FromMessageAndStackResult = Module.new()
		FromMessageAndStackResult.message = self.message
		FromMessageAndStackResult.level = self.level or ConstantsModule.DEFAULT_ERROR_LEVEL
	end
	if self.annotations then
		FromMessageAndStackResult:addAnnotations(self.annotations)
	end
	return FromMessageAndStackResult
end

return Module