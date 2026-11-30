-- jdtls richiede Java 21+: usa quello di sdkman se il default è più vecchio
local java21 = vim.fn.expand("~/.sdkman/candidates/java/21.0.9-amzn")
if vim.uv.fs_stat(java21) then
	return { cmd_env = { JAVA_HOME = java21 } }
end
return {}
