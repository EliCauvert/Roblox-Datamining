-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent.Parent.Parent
local Types = Parent.Types
local RoduxModule = require(Parent.Parent.Rodux)
local SetContactsInStoreModule = require(script.Parent.utils.setContactsInStore)
local UpdateContactsInStoreModule = require(script.Parent.utils.updateContactsInStore)
local _ = require(Types.ActionTypes)
local _ = require(Types.ReducerTypes)
local T = {}

return function(p1)
	-- upvalues: RoduxModule (copy), T (copy), SetContactsInStoreModule (copy), UpdateContactsInStoreModule (copy)
	local NetworkingContacts = p1.networkingContacts
	
	return RoduxModule.createReducer(T, {
		[NetworkingContacts.FindContactFriends.Succeeded.name] = function(_, p2)
			-- upvalues: SetContactsInStoreModule (upval)
			return SetContactsInStoreModule(p2)
		end,
		[NetworkingContacts.GetContactEntitiesByContactId.Succeeded.name] = function(p2, p3)
			-- upvalues: UpdateContactsInStoreModule (upval)
			return UpdateContactsInStoreModule(p2, p3)
		end
	})
end