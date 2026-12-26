-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CoreGui = game:GetService("CoreGui")
local RoactModule = require(game:GetService("CorePackages").Packages.Roact)
local WatermarkComponentModule = require(script.WatermarkComponent)
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy), RoactModule (copy), WatermarkComponentModule (copy), CoreGui (copy)
	local Meta = setmetatable({}, Module)
	Meta.root = RoactModule.createElement(WatermarkComponentModule)
	Meta.element = RoactModule.mount(Meta.root, CoreGui, "Watermark")
	
	return Meta
end

return Module.new()