-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local ScriptContext = game:GetService("ScriptContext")
local LuaAppCompressionEngineFeature = game:GetEngineFeature("LuaAppCompression")
local Signal = require(script:FindFirstAncestor("AppStartup").Parent.AppCommonLib).Signal
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Signal (copy), Module (copy)
	local Config = { isInteractive = false, changed = Signal.new() }
	setmetatable(Config, Module)
	
	return Config
end

function Module:setInteractive()
	-- upvalues: LuaAppCompressionEngineFeature (copy), ScriptContext (copy)
	if self.isInteractive then return end
	self.isInteractive = true
	
	if LuaAppCompressionEngineFeature then
		ScriptContext:CompressLuaApp()
	end
	self.changed:fire()
end

Module.default = Module.new()

return Module