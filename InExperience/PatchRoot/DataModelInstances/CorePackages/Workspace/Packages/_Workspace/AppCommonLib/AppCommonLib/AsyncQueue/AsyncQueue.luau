-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local PromiseModule = require(script:FindFirstAncestor("AppCommonLib").Parent.Promise)
local _ = require(script.Parent.AsyncQueueTypes)
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: PromiseModule (copy), Module (copy)
	local Config = { head = PromiseModule.resolve() }
	setmetatable(Config, Module)
	
	return Config
end

function Module:request(p1)
	-- upvalues: PromiseModule (copy)
	local BindableEvent = Instance.new("BindableEvent")
	local Flag = false
	local Flag1 = false
	self.head = self.head:andThen(function()
		-- upvalues: PromiseModule (upval), Flag (ref), p1 (copy), Flag1 (ref), BindableEvent (copy)
		return PromiseModule.new(function(Callback: () -> ())
			-- upvalues: Flag (upval), p1 (upval), Flag1 (upval), BindableEvent (upval)
			if not Flag then
				pcall(p1)
			end
			if not Flag then
				Flag1 = true
				BindableEvent.Event:Wait()
			end
			BindableEvent:Destroy()
			Callback()
		end)
	end)
	
	return function()
		-- upvalues: Flag1 (ref), BindableEvent (copy), Flag (ref)
		if Flag1 then
			BindableEvent:Fire()
		else
			Flag = true
		end
	end
end

return Module