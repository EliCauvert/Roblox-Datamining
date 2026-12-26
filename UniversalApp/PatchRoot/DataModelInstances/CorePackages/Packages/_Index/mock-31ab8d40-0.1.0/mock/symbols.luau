-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local function newSymbol(p1)
	local Proxy = newproxy(true)
	local MocksName: string = ("Mocks.%s"):format(p1)
	
	getmetatable(Proxy).__tostring = function()
		-- upvalues: MocksName (ref)
		return MocksName
	end
	
	return Proxy
end

local Proxy = newproxy(true)
local MocksName: string = ("Mocks.%s"):format("Calls")

getmetatable(Proxy).__tostring = function()
	-- upvalues: MocksName (ref)
	return MocksName
end

local Proxy1 = newproxy(true)
local MocksName1: string = ("Mocks.%s"):format("Children")

getmetatable(Proxy1).__tostring = function()
	-- upvalues: MocksName1 (ref)
	return MocksName1
end

local Proxy2 = newproxy(true)
local MocksName2: string = ("Mocks.%s"):format("Lock")

getmetatable(Proxy2).__tostring = function()
	-- upvalues: MocksName2 (ref)
	return MocksName2
end

local Proxy3 = newproxy(true)
local MocksName3: string = ("Mocks.%s"):format("None")

getmetatable(Proxy3).__tostring = function()
	-- upvalues: MocksName3 (ref)
	return MocksName3
end

local Proxy4 = newproxy(true)
local MocksName4: string = ("Mocks.%s"):format("ReturnValue")

getmetatable(Proxy4).__tostring = function()
	-- upvalues: MocksName4 (ref)
	return MocksName4
end

return {
	Calls = Proxy,
	Children = Proxy1,
	Lock = Proxy2,
	None = Proxy3,
	ReturnValue = Proxy4
}