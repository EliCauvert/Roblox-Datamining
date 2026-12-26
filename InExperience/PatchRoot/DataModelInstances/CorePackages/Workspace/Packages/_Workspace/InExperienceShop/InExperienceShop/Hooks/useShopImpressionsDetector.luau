-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local ReactModule = require(Parent.React)
local Signal = require(Parent.AppCommonLib).Signal

return function(p1)
	-- upvalues: ReactModule (copy), Signal (copy), InExperienceShop (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Signal (upval)
		return Signal.new()
	end, {})
	local UseRefResult = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseMemoResult (copy)
		local ExternalScrollSignal = p1.externalScrollSignal
		
		if ExternalScrollSignal == nil then
			return function() end
		else
			local Connection = ExternalScrollSignal:connect(function()
				-- upvalues: UseMemoResult (upval)
				UseMemoResult:fire()
			end)
			
			return function()
				-- upvalues: Connection (copy)
				Connection:disconnect()
			end
		end
	end, { p1.externalScrollSignal, UseMemoResult })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseMemoResult (copy)
		UseMemoResult:fire()
	end, { UseMemoResult })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: p1 (copy)
		return p1.isPageActive
	end, { p1.isPageActive })
	
	return {
		gridRef = UseRefResult,
		onLayoutChange = UseResult,
		impressionsDetector = ReactModule.useMemo(function()
			-- upvalues: InExperienceShop (upval), ReactModule (upval), UseRefResult (copy), UseResult1 (copy), UseMemoResult (copy), p1 (copy)
			local AnalyticsModule = require(InExperienceShop.Analytics)
			
			return ReactModule.createElement(AnalyticsModule.ShopTagBasedImpressionsDetector, {
				parentRef = UseRefResult,
				pageFilter = UseResult1,
				requestImpressionsSignal = UseMemoResult,
				extensions = {
					AnalyticsModule.InExperienceShopUnifiedImpressionsReporter(p1.pageType)
				}
			})
		end, { p1.pageType, UseResult1, UseMemoResult })
	}
end