-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(p1)
	return {
		account = function(Text)
			-- upvalues: p1 (copy)
			return p1.fromString("auth:v1/" .. Text .. "/account")
		end,
		connect = function(Text)
			-- upvalues: p1 (copy)
			return p1.fromString("auth:v1/" .. Text .. "/connect")
		end,
		disconnect = function(Text)
			-- upvalues: p1 (copy)
			return p1.fromString("auth:v1/" .. Text .. "/disconnect")
		end,
		login = function(Text)
			-- upvalues: p1 (copy)
			return p1.fromString("auth:v1/" .. Text .. "/login")
		end,
		signup = function(Text)
			-- upvalues: p1 (copy)
			return p1.fromString("auth:v1/" .. Text .. "/signup")
		end
	}
end