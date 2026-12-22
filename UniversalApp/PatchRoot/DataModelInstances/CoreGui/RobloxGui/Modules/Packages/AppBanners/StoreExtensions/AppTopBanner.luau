local SignalsExperimentalModule = require(script:FindFirstAncestor("AppBanners").Parent.SignalsExperimental)

return {
	api = function(p1, _)
		-- upvalues: SignalsExperimentalModule (copy)
		return {
			setAppTopBanner = function(p2, p3, Callback, p4)
				-- upvalues: SignalsExperimentalModule (upval), p1 (copy)
				if p2 then
					SignalsExperimentalModule.batch(function()
						-- upvalues: p1 (upval), p3 (copy), Callback (copy), p4 (copy)
						p1.setExpanded(true)
						
						if p3 ~= nil then
							p1.setType(p3)
						end
						if Callback ~= nil then
							p1.setOnClick({ callback = Callback })
						end
						p1.setContentHeight(p4 or 48)
					end)
					
					return
				end
				if p1.getExpanded(false) then
					p1.reset()
				end
			end
		}
	end
}