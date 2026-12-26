-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local CoreGui = game:GetService("CoreGui")
local RoactModule = require(game:GetService("CorePackages").Packages.Roact)
local LuobuWarningToastComponentModule = require(script.LuobuWarningToastComponent)
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy), RoactModule (copy), LuobuWarningToastComponentModule (copy), CoreGui (copy)
	local Meta = setmetatable({}, Module)
	Meta.element = RoactModule.createElement(LuobuWarningToastComponentModule)
	Meta.root = RoactModule.mount(Meta.element, CoreGui, "LuobuWarningToast")
	task.delay(10, function()
		-- upvalues: RoactModule (upval), Meta (copy)
		RoactModule.unmount(Meta.root)
	end)
	
	return Meta
end

return Module.new()