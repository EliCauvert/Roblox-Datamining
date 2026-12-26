-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.8ms ]]

local Parent = script:FindFirstAncestor("ErrorReporters").Parent
local HttpService = game:GetService("HttpService")
local CryoModule = require(Parent.Cryo)
local TModule = require(Parent.t)
local ProcessErrorStackModule = require(script.Parent.Parent.ProcessErrorStack)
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
local StrictInterfaceResult2 = TModule.strictInterface({
	name = TModule.string,
	registers = TModule.map(TModule.string, TModule.string)
})
local StrictInterfaceResult21 = TModule.strictInterface({
	text = TModule.optional(TModule.string),
	startLine = TModule.optional(TModule.number),
	startColumn = TModule.optional(TModule.number),
	startPos = TModule.optional(TModule.number),
	path = TModule.optional(TModule.string),
	tabWidth = TModule.optional(TModule.number)
})
local StrictInterfaceResult3 = TModule.strictInterface({
	read = TModule.boolean,
	write = TModule.boolean,
	exec = TModule.boolean
})
local StrictInterfaceResult4 = TModule.strictInterface({
	start = TModule.string,
	size = TModule.optional(TModule.number),
	data = TModule.optional(TModule.string),
	perms = TModule.optional(StrictInterfaceResult3)
})
local StrictInterfaceResult5 = TModule.strictInterface({
	start = TModule.string,
	size = TModule.number,
	code_file = TModule.optional(TModule.string),
	version = TModule.optional(TModule.string),
	debug_file = TModule.optional(TModule.string),
	debug_identifier = TModule.optional(TModule.string),
	debug_file_exists = TModule.optional(TModule.boolean)
})
local OptionalResult = TModule.optional(TModule.map(TModule.string, TModule.some(TModule.string, TModule.number, TModule.boolean)))
local OptionalResult1 = TModule.optional(TModule.map(TModule.string, function(p1)
	-- upvalues: TModule (copy)
	local function checkTypeRecursive(List)
		-- upvalues: checkTypeRecursive (copy), TModule (upval)
		if type(List) ~= "table" then
			return TModule.some(TModule.string, TModule.number, TModule.boolean)(List)
		end
		local CheckTypeRecursiveResult2 = nil
		for i, Value in pairs(List) do
			local CheckTypeRecursiveResult
			CheckTypeRecursiveResult, CheckTypeRecursiveResult2 = checkTypeRecursive(Value)
			
			if not CheckTypeRecursiveResult then
				return false, string.format("error when checking key: %s - %s", i, CheckTypeRecursiveResult2)
			end
		end
		return true
	end
	
	return checkTypeRecursive(p1)
end))
local IntersectionResult = TModule.intersection(TModule.strictInterface({
	uuid = TModule.string,
	timestamp = TModule.number,
	lang = TModule.string,
	langVersion = TModule.string,
	agent = TModule.string,
	agentVersion = TModule.string,
	threads = TModule.map(TModule.string, StrictInterfaceResult1),
	mainThread = TModule.string,
	attributes = OptionalResult,
	annotations = OptionalResult1,
	symbolication = TModule.optional(TModule.literal("minidump")),
	entryThread = TModule.optional(TModule.string),
	arch = TModule.optional(StrictInterfaceResult2),
	fingerprint = TModule.optional(TModule.string),
	classifiers = TModule.optional(TModule.array(TModule.string)),
	sourceCode = TModule.optional(TModule.map(TModule.string, StrictInterfaceResult21)),
	memory = TModule.optional(TModule.array(StrictInterfaceResult4)),
	modules = TModule.optional(TModule.array(StrictInterfaceResult5))
}), function(p2)
	local Flag = false
	
	for _, Thread in pairs(p2.threads) do
		local Stack = Thread.stack
		
		if Stack ~= nil then
			for _, Value in ipairs(Stack) do
				if Value.registers ~= nil then
					Flag = true
					break
				end
			end
		end
		if Flag then break end
	end
	if Flag and p2.arch == nil then
		return false, "arch must exist if you want to have registers in the stack"
	else
		return true
	end
end)
local Module = {
	IAttributes = OptionalResult,
	IAnnotations = OptionalResult1
}
Module.__index = Module

local function _(p3)
	-- upvalues: CryoModule (copy)
	if p3 and type(p3) == "table" then
		local KeysResult = CryoModule.Dictionary.keys(p3)
		
		if #KeysResult > 0 then
			local v1 = p3[KeysResult[1]]
			
			if v1 and v1.path ~= nil then
				return v1.path
			end
		end
	end
	return ""
end

function Module.validate(p3)
	-- upvalues: IntersectionResult (copy)
	return IntersectionResult(p3)
end

function Module.new()
	-- upvalues: HttpService (copy), Module (copy)
	local Data = {
		lang = "lua",
		langVersion = "Roblox",
		agent = "backtrace-Lua",
		agentVersion = "0.1.0",
		mainThread = "default",
		uuid = HttpService:GenerateGUID(false):lower(),
		timestamp = os.time(),
		threads = {}
	}
	setmetatable(Data, Module)
	
	return Data
end

function Module:addAttributes(p3)
	-- upvalues: CryoModule (copy)
	if type(p3) == "table" then
		self.attributes = CryoModule.Dictionary.join(self.attributes or {}, p3)
	else
		warn("Cannot add attributes of type: ", (type(p3)))
	end
end

function Module:addAnnotations(Annotations)
	-- upvalues: CryoModule (copy)
	if type(Annotations) == "table" then
		self.annotations = CryoModule.Dictionary.join(self.annotations or {}, Annotations)
	else
		warn("Cannot add annotations of type: ", (type(Annotations)))
	end
end

function Module:addStackToThread(Stack, Name)
	-- upvalues: CryoModule (copy)
	self.threads = CryoModule.Dictionary.join(self.threads, { [Name] = { name = Name, stack = Stack } })
end

function Module:addStackToMainThread(Stack)
	self:addStackToThread(Stack, self.mainThread)
end

function Module.fromMessageAndStack(p3, p4)
	-- upvalues: Module (copy), ProcessErrorStackModule (copy), CryoModule (copy)
	local NewModule = Module.new()
	NewModule:addAttributes({ ["error.message"] = p3 })
	local ProcessErrorStackModuleResult, ProcessErrorStackModuleResult2 = ProcessErrorStackModule(p4)
	NewModule:addStackToMainThread(ProcessErrorStackModuleResult)
	NewModule.sourceCode = ProcessErrorStackModuleResult2
	local T = {}
	local SourceCode = NewModule.sourceCode
	local Flag = false
	local Path = nil
	
	if SourceCode and type(SourceCode) == "table" then
		local KeysResult = CryoModule.Dictionary.keys(SourceCode)
		
		if #KeysResult > 0 then
			local SourceCodeEntry = SourceCode[KeysResult[1]]
			
			if SourceCodeEntry and SourceCodeEntry.path ~= nil then
				Path = SourceCodeEntry.path
			else
				Flag = true
			end
		else
			Flag = true
		end
	else
		Flag = true
	end
	if Flag then
		Path = ""
	end
	T.MainSourcePath = Path
	NewModule:addAttributes(T)
	
	return NewModule
end

function Module:fromDetails()
	-- upvalues: Module (copy), ProcessErrorStackModule (copy), CryoModule (copy)
	local NewModule = Module.new()
	NewModule:addAttributes({ ["error.message"] = self.message })
	NewModule.sourceCode = {}
	local A = 0
	
	for i, Stack in ipairs(self.stacks) do
		local ProcessErrorStackModuleResult, ProcessErrorStackModuleResult2, ProcessErrorStackModuleResult3 = ProcessErrorStackModule(Stack, A)
		
		if i == 1 then
			NewModule:addStackToMainThread(ProcessErrorStackModuleResult)
		else
			NewModule:addStackToThread(ProcessErrorStackModuleResult, "stack" .. i)
		end
		NewModule.sourceCode = CryoModule.Dictionary.join(NewModule.sourceCode, ProcessErrorStackModuleResult2)
		A = ProcessErrorStackModuleResult3
	end
	NewModule:addAnnotations(self.annotations)
	local T = {}
	local SourceCode = NewModule.sourceCode
	local Flag = false
	local Path = nil
	
	if SourceCode and type(SourceCode) == "table" then
		local KeysResult = CryoModule.Dictionary.keys(SourceCode)
		
		if #KeysResult > 0 then
			local SourceCodeEntry = SourceCode[KeysResult[1]]
			
			if SourceCodeEntry and SourceCodeEntry.path ~= nil then
				Path = SourceCodeEntry.path
			else
				Flag = true
			end
		else
			Flag = true
		end
	else
		Flag = true
	end
	if Flag then
		Path = ""
	end
	T.MainSourcePath = Path
	NewModule:addAttributes(T)
	
	return NewModule
end

return Module