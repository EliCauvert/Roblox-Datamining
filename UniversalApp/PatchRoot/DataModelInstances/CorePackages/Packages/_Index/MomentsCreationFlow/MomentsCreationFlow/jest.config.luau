-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local Parent = script.Parent

return {
	projects = {
		require(Parent.Components.Tests)["jest.config"],
		require(Parent.Thunks.Tests)["jest.config"],
		require(Parent.Utils.Tests)["jest.config"]
	}
}