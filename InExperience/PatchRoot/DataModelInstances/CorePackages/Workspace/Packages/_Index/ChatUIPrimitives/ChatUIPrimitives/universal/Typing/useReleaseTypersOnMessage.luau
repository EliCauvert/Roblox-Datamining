local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local _ = require(script.Parent.TypingTypes)
local CreateTyperReleaserModule = require(script.Parent.createTyperReleaser)

return function(p1, p2, Callback, p3)
	-- upvalues: ReactModule (copy), CreateTyperReleaserModule (copy), SignalsModule (copy)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), p2 (copy), Callback (copy), CreateTyperReleaserModule (upval), p3 (copy), SignalsModule (upval)
		if p1 == nil or p2 == nil or Callback == nil then
			return nil
		else
			local TyperReleaserModule = CreateTyperReleaserModule(p1, p2, p3)
			
			return SignalsModule.createEffect(function(p4)
				-- upvalues: TyperReleaserModule (copy), Callback (upval)
				TyperReleaserModule(Callback(p4))
			end)
		end
	end, { p1, p2, Callback, p3 })
end