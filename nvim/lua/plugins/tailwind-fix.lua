return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        tailwindcss = {
          settings = {
            tailwindCSS = {
              experimental = {
                classRegex = {
                  "\\w+\\s*:\\s*['\"`]([^'\"`]*)['\"`]",
                  "className\\s*=\\s*\\{?[\"'`]([^\"'`]*)",
                },
              },
            },
          },
        },
      },
    },
  },
}
