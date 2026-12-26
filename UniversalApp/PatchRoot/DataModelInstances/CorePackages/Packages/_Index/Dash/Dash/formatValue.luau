-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script.Parent

return function(p1: number, p2): string
	-- upvalues: Parent (copy)
	local p3 = p2 or ""
	local StartIndex, EndIndex = p3:find("[A-Za-z#?]+")
	
	if StartIndex then
		local Segment: string = p3:sub(StartIndex, EndIndex)
		local Text = "%" .. p3:sub(1, StartIndex - 1) .. p3:sub(EndIndex + 1) .. "s"
		local PrettyModule = require(Parent.pretty)
		
		if Segment == "#?" then
			return Text:format(PrettyModule(p1, { multiline = true }))
		elseif Segment == "?" then
			return Text:format(PrettyModule(p1))
		else
			return ("%" .. p3):format(p1)
		end
	else
		local D = "s"
		
		if type(p1) == "number" then
			local _, FractionalPart = math.modf(p1)
			D = if FractionalPart == 0 then "d" else "f"
		end
		return ("%" .. p3 .. D):format((tostring(p1)))
	end
end