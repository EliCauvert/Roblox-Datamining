-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local MakeActionCreatorFunction = require(game:GetService("CorePackages").Packages.Rodux).makeActionCreator
local MaybeAssertModule = require(script.Parent.Parent.Helpers.maybeAssert)
local TypesModule = require(script.Parent.Parent.Types)

return MakeActionCreatorFunction(script.Name, function(Message)
	-- upvalues: MaybeAssertModule (copy), TypesModule (copy)
	MaybeAssertModule(TypesModule.IMessage(Message))
	
	return { message = Message }
end)