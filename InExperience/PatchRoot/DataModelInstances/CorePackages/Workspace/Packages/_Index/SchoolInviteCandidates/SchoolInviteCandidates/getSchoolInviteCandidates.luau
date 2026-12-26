-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local HttpClientModule = require(Parent1.HttpClient)
local UrlBase = require(Parent1.UrlBuilder).UrlBase
local _ = require(Parent.Types)
local VerificationName: string = `{UrlBase.APIS}/school-verification-api/v1/school-verification/invite-candidates`

return function(Network)
	-- upvalues: HttpClientModule (copy), VerificationName (copy)
	local FetchResult = HttpClientModule.fetch({
		method = "GET",
		analyticsKey = "school-verification.get-invite-candidates",
		url = VerificationName,
		network = Network,
		decode = function(p1)
			if type(p1) ~= "table" then
				error("invite-candidates response is not an object")
			end
			local List = {}
			
			for _, Entry in p1.data do
				table.insert(List, { userId = tostring(Entry.userId), invited = Entry.invited })
			end
			return List
		end
	})
	
	return HttpClientModule.asPromise(FetchResult)
end