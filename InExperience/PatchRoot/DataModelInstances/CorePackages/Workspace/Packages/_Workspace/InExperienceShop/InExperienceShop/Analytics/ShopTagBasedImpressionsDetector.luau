-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local Parent = script:FindFirstAncestor("InExperienceShop").Parent
local CollectionService = game:GetService("CollectionService")
local ReactModule = require(Parent.React)
local UnifiedEventLogConstants = require(Parent.AvatarExperienceAnalytics).UnifiedEventLogConstants
local ShopScreenSizeImpressionsDetectorModule = require(script.Parent.ShopScreenSizeImpressionsDetector)

return function(p1)
	-- upvalues: ReactModule (copy), CollectionService (copy), UnifiedEventLogConstants (copy), ShopScreenSizeImpressionsDetectorModule (copy)
	local UseRefResult = ReactModule.useRef({})
	local UseRefResult1 = ReactModule.useRef({})
	local UseResult = ReactModule.useCallback(function(Object): boolean
		-- upvalues: UseRefResult (copy)
		return not UseRefResult.current[Object:GetFullName()]
	end, {})
	local UseResult1 = ReactModule.useCallback(function(List)
		-- upvalues: UseRefResult (copy), UseRefResult1 (copy), p1 (copy)
		local VisibleInstances = {}
		
		for _, Value in List do
			local FullName = Value:GetFullName()
			
			if not UseRefResult.current[FullName] then
				VisibleInstances[FullName] = Value
				
				if not UseRefResult1.current[FullName] then
					UseRefResult1.current[FullName] = Value.AncestryChanged:Connect(function()
						-- upvalues: Value (copy), UseRefResult (upval), FullName (copy), UseRefResult1 (upval)
						if not Value.Parent then
							UseRefResult.current[FullName] = nil
							
							if UseRefResult1.current[FullName] then
								UseRefResult1.current[FullName]:Disconnect()
								UseRefResult1.current[FullName] = nil
							end
						end
					end)
				end
				UseRefResult.current[FullName] = true
			end
		end
		if next(VisibleInstances) and p1.extensions then
			for _, VisibleInstance in VisibleInstances do
				for _, Extension in p1.extensions do
					Extension({ visibleInstance = VisibleInstance })
				end
			end
		end
	end, { p1.extensions })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult1 (copy)
		return function()
			-- upvalues: UseRefResult1 (upval)
			for _, Connection in UseRefResult1.current do
				if Connection then
					Connection:Disconnect()
				end
			end
			UseRefResult1.current = {}
		end
	end, {})
	
	return ReactModule.createElement(ShopScreenSizeImpressionsDetectorModule, {
		parentRef = p1.parentRef,
		pageFilter = p1.pageFilter,
		onRequestImpressionsSignal = p1.requestImpressionsSignal,
		filterImpressionFunc = UseResult,
		onImpressionsDetected = UseResult1,
		collectObjectsFunc = ReactModule.useCallback(function()
			-- upvalues: CollectionService (upval), UnifiedEventLogConstants (upval)
			return CollectionService:GetTagged(UnifiedEventLogConstants.TAG_NAME)
		end, {})
	})
end