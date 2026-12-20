local Parent = script:FindFirstAncestor("AppBannersDev").Parent.Parent
local CreateFakeHostModule = require(Parent.Dev.HostDev.createFakeHost)

return table.freeze({
	AppTopBanner = function(p1, p2)
		-- upvalues: Parent (copy), CreateFakeHostModule (copy)
		local CreateResult = require(Parent.AppBanners.Generated.StateStores.AppTopBannerStateStore).create(CreateFakeHostModule())
		local P0 = p1 or {}
		for Text, value in P0 do
			CreateResult["set" .. string.upper((string.sub(Text, 1, 1))) .. string.sub(Text, 2)](value)
		end
		local Copy = table.clone(CreateResult)
		local P1 = p2 or {}
		for i, value1 in P1 do
			Copy[i] = value1
		end
		return Copy
	end,
	BannerContainer = function(p3, p4)
		-- upvalues: Parent (copy), CreateFakeHostModule (copy)
		local CreateResult = require(Parent.AppBanners.Generated.StateStores.BannerContainerStateStore).create(CreateFakeHostModule())
		local P2 = p3 or {}
		for Text, value in P2 do
			if Text ~= "kinds" then
				CreateResult["set" .. string.upper((string.sub(Text, 1, 1))) .. string.sub(Text, 2)](value)
			end
		end
		if p3 ~= nil and p3.kinds ~= nil then
			local Kinds = p3.kinds
			CreateResult.kindsMap.update(function(p5)
				-- upvalues: Kinds (copy)
				for i, kind in Kinds do
					p5[i] = kind
				end
			end)
		end
		local Copy = table.clone(CreateResult)
		local P3 = p4 or {}
		for i, value1 in P3 do
			Copy[i] = value1
		end
		return Copy
	end
})