local Module = {}
local config = {
	print = print,
	warn = warn,
	math = { random = math.random }
}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	local self = setmetatable({}, Module)
	self.automocks = self:_createGlobalAutomocks()
	self.envObject = self:_createGlobalEnv(self.automocks)
	self.currentlyMocked = false
	
	return self
end

function Module:isMockGlobalLibrary(p1): boolean
	return typeof(p1) == "table" and p1._isMockGlobalLibrary == true
end

function Module:_createGlobalAutomocks()
	-- upvalues: config (copy)
	local function implement(List, p1)
		-- upvalues: implement (copy)
		for i, value in List do
			if typeof(value) == "function" then
				p1[i] = {
					_isGlobalAutomockFn = true,
					_maybeMock = nil,
					_maybeUnmocked = nil
				}
			elseif typeof(value) == "table" then
				local t = {}
				implement(value, t)
				p1[i] = t
			else
				error("Unexpected mockable global type - this is an internal bug")
			end
		end
	end
	
	local t = {}
	implement(config, t)
	
	return t
end

function Module:_createGlobalEnv(Automocks)
	local function makeSentinelForLibrary(AutomocksRef, Tbl)
		-- upvalues: makeSentinelForLibrary (copy)
		local config = {
			_isMockGlobalLibrary = true,
			_automocksRef = AutomocksRef
		}
		
		for i, value in AutomocksRef do
			if typeof(value) == "table" and not value._isGlobalAutomockFn then
				local Copy = table.clone(Tbl)
				table.insert(Copy, i)
				config[i] = makeSentinelForLibrary(value, Copy)
			end
		end
		setmetatable(config, {
			__index = function(_, Text: string)
				-- upvalues: AutomocksRef (copy), Tbl (copy)
				if typeof(Text) ~= "string" then
					error(`Cannot index globalEnv with {Text} (expected string)`)
				end
				if string.sub(Text, 1, 2) == "$$" then
					return nil
				end
				local AutomocksRefEntry = AutomocksRef[Text]
				
				if typeof(AutomocksRefEntry) == "table" and AutomocksRefEntry._isGlobalAutomockFn then
					return AutomocksRefEntry._maybeUnmocked or error("globalEnv has not been initialised by Jest here")
				end
				local Text1 = ""
				
				for _, value in Tbl do
					Text1 ..= value .. "."
				end
				error(`Jest does not yet support mocking the {Text1 .. Text} global.`)
			end
		})
		
		return table.freeze(config)
	end
	
	return (makeSentinelForLibrary(Automocks, {}))
end

return { GlobalMocker = Module, MOCKABLE_GLOBALS = config }