local _ = require(script.Parent.Parent.PrettyFormat)

return {
	serialize = function(p1, p2, Text, p3, p4, Callback): string
		local MockName = p1.getMockName()
		local Text1: string = if MockName == "jest.fn()" then "" else " " .. MockName
		local v1 = ""
		
		if #p1.mock.calls ~= 0 then
			local Text2 = Text .. p2.indent
			local Text3 = " {" .. p2.spacingOuter .. Text2 .. "\"calls\": " .. Callback(p1.mock.calls, p2, Text2, p3, p4)
			local Text4 = (if p2.min then Text3 .. ", " else Text3 .. ",") .. p2.spacingOuter .. Text2 .. "\"results\": " .. Callback(p1.mock.results, p2, Text2, p3, p4)
			
			if not p2.min then
				Text4 ..= ","
			end
			v1 = Text4 .. p2.spacingOuter .. Text .. "}"
		end
		return "[MockFunction" .. Text1 .. "]" .. v1
	end,
	test = function(p1)
		return p1 and (typeof(p1) == "table" and p1._isMockFunction)
	end
}