-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local CorePackages = game:GetService("CorePackages")
local CryoModule = require(CorePackages.Packages.Cryo)

return (require(CorePackages.Packages.Rodux).createReducer({}, {
	[require(script.Parent.Parent.Actions.AddMessage).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { [p2.message.id] = p2.message })
	end,
	[require(script.Parent.Parent.Actions.RemoveMessage).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { [p2.message.id] = CryoModule.None })
	end,
	[require(script.Parent.Parent.Actions.SetMessageText).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		local v1 = p1[p2.messageId]
		
		if v1 then
			return CryoModule.Dictionary.join(p1, {
				[p2.messageId] = CryoModule.Dictionary.join(v1, { text = p2.newText })
			})
		else
			return p1
		end
	end
}))