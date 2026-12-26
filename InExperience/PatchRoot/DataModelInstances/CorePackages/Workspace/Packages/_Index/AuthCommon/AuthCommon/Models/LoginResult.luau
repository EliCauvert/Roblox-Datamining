-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local ArgCheckModule = require(Parent.ArgCheck)
local TModule = require(Parent.t)
local FFlagEnableLuaAccountSwitch = require(Parent.SharedFlags).FFlagEnableLuaAccountSwitch
local T = {}
local Module = { [T] = true }
local InterfaceResult = TModule.interface({
	user = TModule.interface({ id = TModule.number, name = TModule.string }),
	twoStepVerificationData = TModule.optional(TModule.interface({ mediaType = TModule.string, ticket = TModule.string })),
	twoStepVerificationDataV2 = TModule.optional(TModule.interface({ mediaType = TModule.string, ticket = TModule.string })),
	accountBlob = TModule.optional(TModule.string)
})

function Module.new(p1)
	-- upvalues: FFlagEnableLuaAccountSwitch (copy), Module (copy)
	local Config = { user = { id = "0", name = "" } }
	
	if p1 and type(p1) == "table" then
		if p1.user then
			Config.user.id = tostring(p1.user.id) or Config.user.id
			Config.user.name = p1.user.name or Config.user.name
		end
		if p1.twoStepVerificationData then
			Config.twoStepVerificationData = {
				mediaType = p1.twoStepVerificationData.mediaType or "",
				ticket = p1.twoStepVerificationData.ticket or ""
			}
		end
		if FFlagEnableLuaAccountSwitch and p1.accountBlob then
			Config.accountBlob = p1.accountBlob
		end
	end
	setmetatable(Config, Module)
	
	return Config
end

function Module.mock()
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	NewModule.user = { id = "1", name = "ROBLOX" }
	NewModule.twoStepVerificationData = {
		mediaType = "Email",
		ticket = "00000000-0000-0000-0000-000000000000"
	}
	
	return NewModule
end

function Module:fromJsonData()
	-- upvalues: Module (copy), InterfaceResult (copy), FFlagEnableLuaAccountSwitch (copy), ArgCheckModule (copy)
	local NewModule = Module.new()
	local InterfaceResultResult, InterfaceResultResult2 = InterfaceResult(self)
	
	if InterfaceResultResult then
		NewModule.user = { id = tostring(self.user.id), name = self.user.name }
		
		if self.twoStepVerificationData then
			NewModule.twoStepVerificationData = {
				mediaType = self.twoStepVerificationData.mediaType,
				ticket = self.twoStepVerificationData.ticket
			}
		end
		if FFlagEnableLuaAccountSwitch and self.accountBlob then
			NewModule.accountBlob = self.accountBlob
			
			return NewModule
		end
	else
		ArgCheckModule.assert(false, InterfaceResultResult2)
	end
	return NewModule
end

function Module:is(): boolean
	-- upvalues: T (copy)
	return type(self) == "table" and self[T] == true
end

function Module:hasTwoStepData(): boolean
	-- upvalues: Module (copy)
	return Module.is(self) and type(self.twoStepVerificationData) == "table"
end

Module.__index = Module

return Module