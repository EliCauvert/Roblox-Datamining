-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local ReactModule = require(script:FindFirstAncestor("GenericAbuseReporting").Parent.React)

return function()
	-- upvalues: ReactModule (copy)
	local Config = { mode = nil, renderCount = 0 }
	
	return {
		reset = function()
			-- upvalues: Config (copy)
			Config.mode = nil
			Config.renderCount = 0
		end,
		setMode = function(Mode)
			-- upvalues: Config (copy)
			Config.mode = Mode
		end,
		wrap = function(Callback)
			-- upvalues: Config (copy), ReactModule (upval)
			return function(p1)
				-- upvalues: Config (upval), ReactModule (upval), Callback (copy)
				Config.renderCount += 1
				local RenderCount: number = Config.renderCount
				local _, UseStateResult2 = ReactModule.useState(0)
				ReactModule.useEffect(function()
					-- upvalues: Config (upval), RenderCount (copy), UseStateResult2 (copy)
					if Config.mode == "afterFirst" and RenderCount == 1 then
						UseStateResult2(1)
					end
				end, { RenderCount })
				
				if Config.mode == "always" then
					error("simulated render error (pre-handle)")
				elseif Config.mode == "afterFirst" and RenderCount > 1 then
					error("simulated render error (post-handle)")
				end
				return Callback(p1)
			end
		end
	}
end