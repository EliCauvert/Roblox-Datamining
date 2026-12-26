-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local GetMockNameModule = require(script.Parent.getMockName)
local _ = require(script.Parent.Parent.Types.ContactTypes)
local DashModule = require(script.Parent.Parent.Parent.Dash)
local Module = {}

function Module.new(JoinResult)
	-- upvalues: Module (copy)
	Module.__index = Module
	local Data = {
		id = JoinResult.id,
		phoneNumbers = JoinResult.phoneNumbers,
		contactName = JoinResult.contactName
	}
	setmetatable(Data, Module)
	
	return Data
end

function Module.mock(p1)
	-- upvalues: GetMockNameModule (copy), DashModule (copy), Module (copy)
	local MockNameModule = GetMockNameModule()
	
	return Module.new((DashModule.join({
		id = MockNameModule,
		contactName = MockNameModule,
		phoneNumbers = { "123456" }
	}, p1)))
end

function Module.formatFromDevice(p1)
	-- upvalues: Module (copy)
	return Module.new({
		id = Module.generateId(p1),
		contactName = (p1.firstname or "") .. " " .. (p1.lastname or ""),
		phoneNumbers = p1.phonenumber
	})
end

function Module.generateId(p1): string
	return (p1.firstname or "") .. (p1.lastname or "") .. tostring(p1.phonenumber[1])
end

return Module