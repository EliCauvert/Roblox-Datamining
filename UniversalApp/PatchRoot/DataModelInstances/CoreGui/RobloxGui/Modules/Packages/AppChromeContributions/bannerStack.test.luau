local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local BannerStackModule = require(script.Parent.bannerStack)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function _(p1, p2)
	-- upvalues: SignalsModule (copy)
	return {
		getShown = SignalsModule.createSignal(p1),
		getHeight = function()
			-- upvalues: p2 (copy)
			return p2
		end
	}
end

DescribeFunction("shownBanners", function()
	-- upvalues: ItFunction (copy), BannerStackModule (copy), SignalsModule (copy), ExpectFunction (copy)
	ItFunction("stacks the shown kinds in draw order and sums their heights", function()
		-- upvalues: BannerStackModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local v1 = 30
		local CacheFallback = {
			getShown = SignalsModule.createSignal(true),
			getHeight = function()
				-- upvalues: v1 (copy)
				return v1
			end
		}
		local v2 = 20
		local SiteMessage = {
			getShown = SignalsModule.createSignal(true),
			getHeight = function()
				-- upvalues: v2 (copy)
				return v2
			end
		}
		local v3 = 40
		local ShownBannersResult = BannerStackModule.shownBanners(false, {
			cacheFallback = CacheFallback,
			siteMessage = SiteMessage,
			securityPrompt = {
				getShown = SignalsModule.createSignal(false),
				getHeight = function()
					-- upvalues: v3 (copy)
					return v3
				end
			}
		})
		ExpectFunction(ShownBannersResult).toEqual({
			{ kind = "siteMessage", height = 20 },
			{ kind = "cacheFallback", height = 30 }
		})
		ExpectFunction(BannerStackModule.stackHeight(ShownBannersResult)).toBe(50)
		ExpectFunction(BannerStackModule.stackHeight(BannerStackModule.shownBanners(false, {}))).toBe(0)
	end)
end)