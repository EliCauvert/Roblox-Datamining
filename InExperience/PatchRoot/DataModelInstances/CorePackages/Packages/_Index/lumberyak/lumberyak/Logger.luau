-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

local CryoModule = require(script.Parent.Parent.Cryo)
local Module = {}
Module.__index = Module
Module.Levels = {
	Error = "Error",
	Warning = "Warning",
	Info = "Info",
	Debug = "Debug",
	Trace = "Trace"
}
local List = {
	Module.Levels.Error,
	Module.Levels.Warning,
	Module.Levels.Info,
	Module.Levels.Debug,
	Module.Levels.Trace
}
local T = {}

for i, Value in pairs(List) do
	T[Value] = i
end
function Module.Levels.fromString(Text: string): string?
	-- upvalues: List (copy)
	if type(Text) ~= "string" then
		return nil
	end
	for _, Value in pairs(List) do
		if string.lower(Value) == string.lower(Text) then
			return Value
		end
	end
	return nil
end

function Module.new(Parent, Name)
	-- upvalues: Module (copy)
	local Data = {
		dirty = true,
		name = Name,
		sinks = {},
		children = {},
		parent = Parent,
		context = {},
		active = {},
		cache = { sinks = {}, context = {} }
	}
	
	for i, _ in pairs(Module.Levels) do
		if Parent then
			Data.active[i] = Parent.active[i]
		else
			Data.active[i] = false
		end
	end
	if Parent then
		Parent.children[Data] = true
	end
	setmetatable(Data, Module)
	
	return Data
end

local function setActive(MaxLevel, p1)
	-- upvalues: T (copy), List (copy), setActive (copy)
	local Entry = T[MaxLevel]
	
	if Entry then
		for i = 1, Entry do
			p1.active[List[i]] = true
		end
		for i, _ in pairs(p1.children) do
			setActive(MaxLevel, i)
		end
	end
end

local function setDirty(p2) --[[ Line: 85 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: setDirty (copy)
	p2.dirty = true
	
	for i, _ in pairs(p2.children) do
		setDirty(i)
	end
end

local function updateCache(Parent)
	-- upvalues: updateCache (copy), CryoModule (copy)
	if not Parent.dirty then return end
	if not Parent.parent then
		Parent.cache.context = Parent.context
		Parent.cache.sinks = Parent.sinks
		Parent.dirty = false
		
		return
	end
	updateCache(Parent.parent)
	Parent.cache.context = CryoModule.Dictionary.join(Parent.parent.cache.context, Parent.context)
	
	if Parent.parent.cache.context.prefix and Parent.context.prefix then
		Parent.cache.context.prefix = Parent.parent.cache.context.prefix .. Parent.context.prefix
	end
	Parent.cache.sinks = CryoModule.List.join(Parent.parent.cache.sinks, Parent.sinks)
	Parent.dirty = false
end

function Module:setParent(Parent)
	-- upvalues: updateCache (copy), T (copy), setActive (copy), List (copy), setDirty (copy)
	if self.parent then
		self.parent.children[self] = nil
	end
	updateCache(Parent)
	self.parent = Parent
	self.parent.children[self] = true
	local Largest = -1
	
	for _, Sink in pairs(Parent.cache.sinks) do
		if T[Sink.maxLevel] then
			Largest = math.max(Largest, T[Sink.maxLevel])
		end
	end
	if Largest > -1 then
		setActive(List[Largest], self)
	end
	setDirty(self)
end

function Module:addSink(p3)
	-- upvalues: setActive (copy), setDirty (copy)
	setActive(p3.maxLevel, self)
	table.insert(self.sinks, p3)
	setDirty(self)
end

function Module:setContext(Context)
	-- upvalues: setDirty (copy)
	self.context = Context
	setDirty(self)
end

local function log(Level, p3, Entry)
	-- upvalues: updateCache (copy), T (copy)
	if p3.dirty then
		updateCache(p3)
	end
	local Data = { level = Level, rawMessage = Entry, loggerName = p3.name }
	
	for i, Value in pairs(p3.cache.context) do
		if type(Value) == "function" then
			Data[i] = Value()
		else
			Data[i] = Value
		end
	end
	local LumberyakInternalNoLogMessageGiven = if Entry.n == 0 then "LUMBERYAK INTERNAL: No log message given" else Entry[1]
	
	if Data.prefix then
		LumberyakInternalNoLogMessageGiven = Data.prefix .. LumberyakInternalNoLogMessageGiven
	end
	if LumberyakInternalNoLogMessageGiven:find("{") then
		local Index = 1
		LumberyakInternalNoLogMessageGiven = LumberyakInternalNoLogMessageGiven:gsub("{(.-)}", function(p4)
			-- upvalues: Index (ref), Entry (copy), Data (copy)
			if p4 == "" then
				Index += 1
				
				return (tostring(Entry[Index]))
			else
				local Entry1 = Data[p4]
				
				return Entry1 and tostring(Entry1)
			end
		end)
		
		if Index < Entry.n then
			LumberyakInternalNoLogMessageGiven ..= "\nLUMBERYAK INTERNAL: Too many arguments given for format string"
		elseif Entry.n < Index then
			LumberyakInternalNoLogMessageGiven ..= "\nLUMBERYAK INTERNAL: Too few arguments given for format string"
		end
	elseif Entry.n > 1 then
		LumberyakInternalNoLogMessageGiven ..= "\nLUMBERYAK INTERNAL: Too many arguments given for format string"
	end
	local Entry1 = T[Level]
	
	for _, Sink in pairs(p3.cache.sinks) do
		if T[Sink.maxLevel] and Entry1 <= T[Sink.maxLevel] then
			Sink:log(LumberyakInternalNoLogMessageGiven, Data)
		end
	end
end

function Module:error(...)
	-- upvalues: Module (copy), log (copy)
	if self.active[Module.Levels.Error] then
		log(Module.Levels.Error, self, table.pack(...))
	end
end

function Module:warning(...)
	-- upvalues: Module (copy), log (copy)
	if self.active[Module.Levels.Warning] then
		log(Module.Levels.Warning, self, table.pack(...))
	end
end

function Module:info(...)
	-- upvalues: Module (copy), log (copy)
	if self.active[Module.Levels.Info] then
		log(Module.Levels.Info, self, table.pack(...))
	end
end

function Module:debug(...)
	-- upvalues: Module (copy), log (copy)
	if self.active[Module.Levels.Debug] then
		log(Module.Levels.Debug, self, table.pack(...))
	end
end

function Module:trace(...)
	-- upvalues: Module (copy), log (copy)
	if self.active[Module.Levels.Trace] then
		log(Module.Levels.Trace, self, table.pack(...))
	end
end

return Module