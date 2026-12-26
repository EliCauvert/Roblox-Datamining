-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local RoduxModule = require(Parent1.Rodux)
local LlamaModule = require(Parent1.llama)
local _ = require(Parent.roduxFriendsTypes)
local T = {}

return function(p1)
	-- upvalues: RoduxModule (copy), T (copy), LlamaModule (copy)
	return RoduxModule.createReducer(T, {
		[p1.friendsNetworking.GetFriendsFromUserId.Succeeded.name] = function(p2, p3)
			-- upvalues: LlamaModule (upval)
			if p3.queryArgs and p3.queryArgs.userSort then
				return LlamaModule.Dictionary.join(p2, {
					[tostring(p3.namedIds.users)] = LlamaModule.Dictionary.map(p3.responseBody.data or {}, function(p4, p5)
						return p5, (tostring(p4.id))
					end)
				})
			else
				return p2
			end
		end
	})
end