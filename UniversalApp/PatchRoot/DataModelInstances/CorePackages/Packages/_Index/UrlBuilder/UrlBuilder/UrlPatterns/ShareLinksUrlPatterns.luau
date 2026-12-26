-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(p1)
	return {
		appsflyer = function(LinkId, LinkType)
			-- upvalues: p1 (copy)
			local Data = { linkId = LinkId, linkType = LinkType }
			
			return p1.fromString("appsflyer:Ebh5?pid=share&is_retargeting=true&af_dp={mobileUrl}&af_web_dp={webUrl}")({
				mobileUrl = p1.fromString("mobilenav:share_links?code={linkId}&type={linkType}")(Data),
				webUrl = p1.fromString("www:share-links?code={linkId}&type={linkType}")(Data)
			})
		end,
		shortUrl = function(p2)
			-- upvalues: p1 (copy)
			return p1.fromString("www:share?code={linkId}&type={type}&stamp={stamp|}")(p2)
		end
	}
end