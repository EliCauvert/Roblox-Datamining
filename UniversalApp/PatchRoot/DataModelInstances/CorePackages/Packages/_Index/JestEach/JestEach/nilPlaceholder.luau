local Proxy = newproxy(true)

getmetatable(Proxy).__tostring = function(): string
	return "nil"
end

return Proxy