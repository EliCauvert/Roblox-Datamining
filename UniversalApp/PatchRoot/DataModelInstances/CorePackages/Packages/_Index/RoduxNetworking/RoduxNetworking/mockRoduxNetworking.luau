-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local MakeActionCreatorModule = require(script.Parent.makeActionCreator)

local function makeMockRequestObject(p1)
	-- upvalues: MakeActionCreatorModule (copy)
	local ActionCreatorModule = MakeActionCreatorModule(p1)
	
	local function Clear() end
	
	function ActionCreatorModule.API()
		-- upvalues: ActionCreatorModule (copy)
		return ActionCreatorModule.Succeeded()
	end
	
	ActionCreatorModule.Mock = { reply = Clear, clear = Clear, replyWithError = Clear }
	
	return ActionCreatorModule
end

return function()
	-- upvalues: makeMockRequestObject (copy)
	return {
		GET = makeMockRequestObject,
		POST = makeMockRequestObject,
		PATCH = makeMockRequestObject,
		DELETE = makeMockRequestObject
	}
end