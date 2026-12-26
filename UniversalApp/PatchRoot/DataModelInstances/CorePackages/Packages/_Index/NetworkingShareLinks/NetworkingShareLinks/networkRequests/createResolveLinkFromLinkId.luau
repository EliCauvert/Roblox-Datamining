-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local SharelinksUrlModule = require(script.Parent.Parent.SHARELINKS_URL)
local _ = require(script.Parent.Parent.networkingShareLinkTypes)

return function(p1)
	-- upvalues: SharelinksUrlModule (copy)
	local ResolveLink = p1.roduxNetworking.POST({ Name = "resolve-link" }, function(Callback, p2)
		-- upvalues: SharelinksUrlModule (upval)
		return Callback(SharelinksUrlModule):path("v1"):path("resolve-link"):body({ linkType = p2.linkType, linkId = p2.linkId })
	end)
	
	if p1.useMockedResponse then
		ResolveLink.Mock.clear()
		ResolveLink.Mock.reply(function()
			return {
				responseBody = {
					experienceInviteData = {
						instanceId = "ABCDEF",
						inviterId = 46430379,
						placeId = 1818,
						status = "Valid",
						universeId = 13058
					}
				}
			}
		end)
	end
	return ResolveLink
end