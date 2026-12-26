-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local UserList = script:FindFirstAncestor("UserList")
local ReactModule = require(UserList.Parent.React)
local ContactsContextModule = require(UserList.Context.ContactsContext)
local _ = require(UserList.Common.Types)

return function(p1)
	-- upvalues: ReactModule (copy), ContactsContextModule (copy)
	local Contact = ReactModule.useContext(ContactsContextModule).contacts[p1]
	
	return ReactModule.useMemo(function()
		-- upvalues: Contact (copy)
		return if Contact == nil then nil else {
			isLoading = Contact.isLoading or false,
			name = Contact.name or "",
			avatarThumbnailUrl = Contact.avatarThumbnailUrl or ""
		}
	end, { p1, Contact })
end