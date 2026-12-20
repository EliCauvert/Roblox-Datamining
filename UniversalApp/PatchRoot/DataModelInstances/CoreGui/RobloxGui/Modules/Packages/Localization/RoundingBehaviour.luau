local function member(p1)
	return table.freeze((setmetatable({}, {
		__tostring = function(): string
			-- upvalues: p1 (copy)
			return `RoundingBehaviour.{p1}`
		end
	})))
end

return table.freeze({
	RoundToClosest = member("RoundToClosest"),
	Truncate = member("Truncate")
})