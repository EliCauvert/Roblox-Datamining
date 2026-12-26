-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("GraphQLServer").Parent
local PromiseModule = require(Parent.Promise)
local Error = require(Parent.LuauPolyfill).Error
local StringifyFunction = require(Parent.GraphQL).stringify
local Module = {}
Module.__index = Module

function Module.new(Body)
	-- upvalues: Module (copy)
	local Data = { body = Body }
	setmetatable(Data, Module)
	
	return Data
end

function Module.text(p1)
	-- upvalues: PromiseModule (copy), StringifyFunction (copy), Error (copy)
	return PromiseModule.new(function(Callback: (any) -> (), Callback1: (any) -> ())
		-- upvalues: p1 (copy), StringifyFunction (upval), Error (upval)
		local Success, Result = pcall(function()
			-- upvalues: p1 (upval), StringifyFunction (upval)
			if p1.body.errors then
				for i, Error in p1.body.errors do
					if type(Error) == "table" and Error.name == "GraphQLError" then
						p1.body.errors[i] = {
							message = Error.message,
							locations = Error.locations,
							extensions = Error.extensions,
							path = Error.path
						}
					end
				end
			end
			return StringifyFunction(p1.body)
		end)
		
		if Success then
			Callback(Result)
		else
			Callback1(Error.new(Result))
		end
	end)
end

return Module