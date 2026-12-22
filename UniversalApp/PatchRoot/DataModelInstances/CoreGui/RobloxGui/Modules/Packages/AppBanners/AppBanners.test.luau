local Parent = script:FindFirstAncestor("AppBanners").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AppBannersStateStoreFakesModule = require(Parent.Dev.AppBannersDev.Generated.AppBannersStateStoreFakes)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
DescribeFunction("AppTopBanner", function()
	-- upvalues: ItFunction (copy), AppBannersStateStoreFakesModule (copy), ExpectFunction (copy)
	ItFunction("shows with its type, handler and declared height, keeps them on a later show and collapses to the defaults", function()
		-- upvalues: AppBannersStateStoreFakesModule (upval), ExpectFunction (upval)
		local AppTopBannerResult = AppBannersStateStoreFakesModule.AppTopBanner()
		
		local function onClick() end
		
		AppTopBannerResult.setAppTopBanner(true, "ActiveSquad", onClick, 64)
		ExpectFunction(AppTopBannerResult.getExpanded(false)).toBe(true)
		ExpectFunction(AppTopBannerResult.getType(false)).toBe("ActiveSquad")
		ExpectFunction(AppTopBannerResult.getContentHeight(false)).toBe(64)
		AppTopBannerResult.setAppTopBanner(true)
		ExpectFunction(AppTopBannerResult.getType(false)).toBe("ActiveSquad")
		ExpectFunction(AppTopBannerResult.getOnClick(false).callback).toBe(onClick)
		ExpectFunction(AppTopBannerResult.getContentHeight(false)).toBe(48)
		AppTopBannerResult.setAppTopBanner(false)
		ExpectFunction(AppTopBannerResult.getExpanded(false)).toBe(false)
		ExpectFunction(AppTopBannerResult.getType(false)).toBe("None")
		ExpectFunction(AppTopBannerResult.getOnClick(false)).toBe(nil)
		ExpectFunction(AppTopBannerResult.getContentHeight(false)).toBe(0)
	end)
end)
DescribeFunction("BannerContainer", function()
	-- upvalues: ItFunction (copy), AppBannersStateStoreFakesModule (copy), ExpectFunction (copy)
	ItFunction("replaces a kind on a second register and releases only its own registration", function()
		-- upvalues: AppBannersStateStoreFakesModule (upval), ExpectFunction (upval)
		local BannerContainerResult = AppBannersStateStoreFakesModule.BannerContainer()
		
		local function entry()
			return {
				getShown = function(): boolean
					return true
				end,
				getHeight = function(): number
					return 40
				end
			}
		end
		
		local EntryResult = entry()
		local EntryResult1 = entry()
		local SiteMessage: () -> () = BannerContainerResult.register("siteMessage", EntryResult)
		local SiteMessage1: () -> () = BannerContainerResult.register("siteMessage", EntryResult1)
		SiteMessage()
		ExpectFunction(BannerContainerResult.getKinds(false).siteMessage).toBe(EntryResult1)
		SiteMessage1()
		ExpectFunction(BannerContainerResult.getKinds(false).siteMessage).toBe(nil)
	end)
	ItFunction("keeps a registration live when another register of the same entry is released", function()
		-- upvalues: AppBannersStateStoreFakesModule (upval), ExpectFunction (upval)
		local BannerContainerResult = AppBannersStateStoreFakesModule.BannerContainer()
		local config = {
			getShown = function(): boolean
				return true
			end,
			getHeight = function(): number
				return 40
			end
		}
		local SiteMessage: () -> () = BannerContainerResult.register("siteMessage", config)
		BannerContainerResult.register("siteMessage", config)()
		ExpectFunction(BannerContainerResult.getKinds(false).siteMessage).toBe(config)
		SiteMessage()
		ExpectFunction(BannerContainerResult.getKinds(false).siteMessage).toBe(nil)
	end)
end)