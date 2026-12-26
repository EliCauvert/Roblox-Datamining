-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local CorePackages = game:GetService("CorePackages")
local CryoModule = require(CorePackages.Packages.Cryo)

return (require(CorePackages.Packages.Rodux).createReducer({}, {
	[require(script.Parent.Parent.Actions.AddMessage).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, {
			[p2.message.userId] = CryoModule.List.join(p1[p2.message.userId] or {}, { p2.message.id })
		})
	end,
	[require(script.Parent.Parent.Actions.RemoveMessage).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		local v1 = p1[p2.message.userId]
		
		if not v1 then
			return p1
		elseif #v1 == 1 and v1[1] == p2.message.id then
			return CryoModule.Dictionary.join(p1, { [p2.message.userId] = CryoModule.None })
		else
			return CryoModule.Dictionary.join(p1, {
				[p2.message.userId] = CryoModule.List.filter(v1, function(Id): boolean
					-- upvalues: p2 (copy)
					return Id ~= p2.message.id
				end)
			})
		end
	end,
	[require(game:GetService("CoreGui"):WaitForChild("RobloxGui").Modules.VoiceChat.Actions.PlayerRemoved).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		if p1[p2.userId] then
			return CryoModule.Dictionary.join(p1, { [p2.userId] = CryoModule.None })
		else
			return p1
		end
	end
}))