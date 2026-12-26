-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local _ = require(script.Parent.Parent.Parent.LuauPolyfill)

return {
	didYouMean = function(p1, p2): string
		local v1 = nil
		local v2 = nil
		
		if p2 then
			v1 = p1
			v2 = p2
		else
			v2 = p1
		end
		local Text = " Did you mean "
		
		if v1 then
			Text ..= v1 .. " "
		end
		local T = {}
		
		for i = 1, #v2 do
			T[i] = ("%q"):format(v2[i])
		end
		local CountT = #T
		
		if CountT == 0 then
			return ""
		elseif CountT == 1 then
			return Text .. T[1] .. "?"
		elseif CountT == 2 then
			return Text .. T[1] .. " or " .. T[2] .. "?"
		else
			local List = {}
			table.move(T, 1, 5, 1, List)
			
			return Text .. table.concat(List, ", ") .. ", or " .. tostring((table.remove(List))) .. "?"
		end
	end
}