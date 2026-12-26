-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local PromiseModule = require(script:FindFirstAncestor("ExpChat").Parent.Promise)
local Module = {}
Module.__index = Module

function Module.new(GoalTime)
	-- upvalues: Module (copy)
	return (setmetatable({ goalTime = GoalTime }, Module))
end

function Module:start()
	-- upvalues: PromiseModule (copy)
	self:stop()
	self.promise = PromiseModule.delay(self.goalTime)
	
	return self.promise
end

function Module:stop()
	if self.promise then
		self.promise:cancel()
	end
end

return Module