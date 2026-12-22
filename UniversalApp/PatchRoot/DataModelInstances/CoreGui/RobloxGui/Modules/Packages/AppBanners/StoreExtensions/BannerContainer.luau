local _ = script:FindFirstAncestor("AppBanners").Parent

return {
	api = function(p1, _)
		local t = {}
		
		return {
			register = function(Key, p2)
				-- upvalues: t (copy), p1 (copy)
				local t1 = {}
				t[Key] = t1
				p1.kindsMap.set(Key, p2)
				
				return function()
					-- upvalues: t (upval), Key (copy), t1 (copy), p1 (upval)
					if t[Key] == t1 then
						t[Key] = nil
						p1.kindsMap.set(Key, nil)
					end
				end
			end
		}
	end
}