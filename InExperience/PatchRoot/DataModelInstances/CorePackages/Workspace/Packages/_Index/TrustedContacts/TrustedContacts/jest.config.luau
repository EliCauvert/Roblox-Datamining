-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local TrustedContacts = script:FindFirstAncestor("TrustedContacts")
local JestConfigsModule = require(TrustedContacts.Parent.Dev.JestConfigs)

return {
	displayName = "TrustedContacts",
	testMatch = { "**/*.test" },
	setupFilesAfterEnv = {
		JestConfigsModule.setupFiles.LogHandler,
		JestConfigsModule.setupFiles.UIBloxInitializer,
		JestConfigsModule.setupFiles.createPromiseRejectionHandler(),
		TrustedContacts.TestHelpers.NetworkImplHandler,
		JestConfigsModule.setupFiles.RemoveLeakedScreenGuis,
		JestConfigsModule.setupFiles.RetryTimes
	}
}