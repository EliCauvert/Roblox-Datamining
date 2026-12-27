return function(Text: string): boolean
	return type(Text) == "string" and (string.match(Text, "^rbxthumb://") ~= nil or string.match(Text, "^rbxasset") ~= nil)
end