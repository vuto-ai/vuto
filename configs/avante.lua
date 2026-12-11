-- avante.nvim (Neovim) configuration for Vuto 2
-- Get your API key at https://vuto.ai/console/keys and export VUTO_API_KEY
return {
  provider = "vuto",
  providers = {
    vuto = {
      __inherited_from = "openai",
      endpoint = "https://vuto.ai/v2",
      api_key_name = "VUTO_API_KEY",
      model = "vuto-2",
      timeout = 60000,
      extra_request_body = {
        max_tokens = 16384,
      },
    },
  },
}
