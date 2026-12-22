return table.freeze({
	ORDER = { "production", "sitetest1", "sitetest3" },
	ORIGINS = {
		production = "https://apis.simulprod.com",
		sitetest1 = "https://snc2-apis.sitetest1.simulpong.com",
		sitetest3 = "https://apis.sitetest3.simulpong.com"
	}
})