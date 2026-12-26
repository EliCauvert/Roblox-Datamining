-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local ApiUrlModule = require(Parent.API_URL)
local _ = require(Parent.networkingShareLinkTypes)
local TutilsModule = require(Parent1.tutils)
local HttpService = game:GetService("HttpService")

return function(p1)
	-- upvalues: TutilsModule (copy), ApiUrlModule (copy), HttpService (copy)
	local GetOrCreateLink = p1.roduxNetworking.POST("get-or-create-link", function(Callback, p2)
		-- upvalues: TutilsModule (upval), ApiUrlModule (upval), HttpService (upval)
		local DeepCopyResult = TutilsModule.deepCopy(p2)
		DeepCopyResult.linkType = nil
		
		return Callback(ApiUrlModule):path("sharelinks"):path("v1"):path("get-or-create-link"):body({
			linkType = p2.linkType,
			data = if next(DeepCopyResult) == nil then nil else HttpService:JSONEncode(DeepCopyResult)
		})
	end)
	
	if p1.useMockedResponse then
		GetOrCreateLink.Mock.clear()
		GetOrCreateLink.Mock.reply(function()
			return { responseBody = { linkId = "42685" } }
		end)
	end
	return GetOrCreateLink
end