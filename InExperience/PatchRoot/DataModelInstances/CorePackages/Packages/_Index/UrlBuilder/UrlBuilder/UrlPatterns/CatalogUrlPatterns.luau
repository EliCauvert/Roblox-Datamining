-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

return function(p1)
	local T = {}
	T.info = {
		webbundle = p1.fromString("www:bundles/{assetId}"),
		webasset = p1.fromString("www:catalog/{assetId}"),
		webpage = function(p2)
			-- upvalues: T (copy)
			if p2.assetType == "Bundle" then
				return T.info.webbundle(p2)
			elseif p2.assetType == "Asset" then
				return T.info.webasset(p2)
			else
				warn(string.format("%s - unknown assetType of %s", tostring(script.name), (tostring(p2.assetType))))
				
				return nil
			end
		end,
		appsflyer = function(p2)
			-- upvalues: p1 (copy), T (copy)
			return p1.fromString("appsflyer:Ebh5?pid=share&is_retargeting=true&af_dp={mobileUrl}&af_web_dp={webUrl}")({
				mobileUrl = p1.fromString("mobilenav:item_details?itemId={assetId}&itemType={assetType}")(p2),
				webUrl = T.info.webpage(p2)
			})
		end
	}
	
	return T
end