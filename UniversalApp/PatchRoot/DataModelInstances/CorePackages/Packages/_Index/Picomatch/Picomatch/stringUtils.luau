local Parent = script.Parent.Parent
local Array = require(Parent.LuauPolyfill).Array
local _ = require(Parent.RegExp)

return {
	stringReplace = function(Text: string, p1, Callback)
		-- upvalues: Array (copy)
		local ExecResult = p1:exec(Text)
		local NewIndex = 0
		local List = {}
		while ExecResult ~= nil and ExecResult.index ~= nil do
			local ExecResultEntry = ExecResult[1]
			local SliceResult = Array.slice(ExecResult, 1, ExecResult.n + 1)
			local NewIndex1 = ExecResult.index + NewIndex
			table.insert(SliceResult, NewIndex1)
			table.insert(List, {
				from = NewIndex1,
				length = #ExecResultEntry,
				value = Callback(table.unpack(SliceResult))
			})
			NewIndex += #ExecResultEntry + ExecResult.index - 1
			ExecResult = p1:exec((Text:sub(NewIndex + 1)))
		end
		local Segment = Text:sub(1)
		
		for _, value in ipairs(Array.reverse(List)) do
			local From: number = value.from
			Segment = Segment:sub(1, From - 1) .. value.value .. Segment:sub(From + value.length)
		end
		return Segment
	end
}