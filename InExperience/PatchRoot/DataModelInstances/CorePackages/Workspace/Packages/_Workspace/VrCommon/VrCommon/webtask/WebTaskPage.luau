-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("VrCommon").Parent
local Url = require(Parent.Http).Url
local Data = {
	AccountInfo = require(Parent.UrlBuilder).UrlBuilder.static.settings.account
}

return {
	AccountInfo = "AccountInfo",
	getReturnPath = function(p1)
		-- upvalues: Data (copy), Url (copy)
		local Entry = Data[p1]
		
		if Entry then
			local Text: string = Entry()
			local WwwUrl = Url.WWW_URL
			
			return if string.sub(Text, 1, #WwwUrl) == WwwUrl then "/" .. string.sub(Text, #WwwUrl + 1) else nil
		else
			return nil
		end
	end,
	PAGES = Data,
	toReturnPath = function(Text: string, Segment)
		return if string.sub(Text, 1, #Segment) == Segment then "/" .. string.sub(Text, #Segment + 1) else nil
	end
}