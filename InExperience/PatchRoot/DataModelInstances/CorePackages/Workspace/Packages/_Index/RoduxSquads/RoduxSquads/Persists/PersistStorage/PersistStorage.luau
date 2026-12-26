-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local MemStorageService = game:GetService("MemStorageService")
local HttpService = game:GetService("HttpService")
local Module = {}
Module.__index = Module

function Module.new(MemStorageKey)
	-- upvalues: Module (copy)
	return (setmetatable({ memStorageKey = MemStorageKey }, Module))
end

function Module.getItem(p1)
	-- upvalues: MemStorageService (copy), HttpService (copy)
	local Success, Result = pcall(function()
		-- upvalues: MemStorageService (upval), p1 (copy), HttpService (upval)
		local Item = MemStorageService:GetItem(p1.memStorageKey)
		
		if Item and Item ~= "" then
			return HttpService:JSONDecode(Item)
		else
			return nil
		end
	end)
	
	return if Success then Result else nil
end

function Module.setItem(p1, Input)
	-- upvalues: MemStorageService (copy), HttpService (copy)
	local Success, _ = pcall(function()
		-- upvalues: MemStorageService (upval), p1 (copy), Input (copy), HttpService (upval)
		MemStorageService:SetItem(p1.memStorageKey, if Input and Input ~= "" then HttpService:JSONEncode(Input) else "")
	end)
	
	return Success
end

function Module:bindAndFire(Callback)
	-- upvalues: MemStorageService (copy), HttpService (copy)
	return (MemStorageService:BindAndFire(self.memStorageKey, function(Input)
		-- upvalues: HttpService (upval), Callback (copy)
		local Data = if Input and Input ~= "" then HttpService:JSONDecode(Input) else nil
		
		if Callback then
			Callback(Data)
		end
	end))
end

return Module