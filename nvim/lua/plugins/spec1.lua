return {
	-- {
	--   "folke/tokyonight.nvim",
	--   lazy = true,
	--   opts = {},
	-- },
  	{"nvim-treesitter/nvim-treesitter", branch = 'master', lazy = false, build = ":TSUpdate",
	  opts = {
	    -- LazyVim config for treesitter
	    indent = { enable = true }, ---@type lazyvim.TSFeat
	    highlight = { enable = true }, ---@type lazyvim.TSFeat
	    folds = { enable = true }, ---@type lazyvim.TSFeat
	    ensure_installed = {
	      "bash",
	      "c",
	      "diff",
	      "html",
	      "javascript",
	      "jsdoc",
	      "json",
	      "jsonc",
	      "lua",
	      "luadoc",
	      "luap",
	      "markdown",
	      "markdown_inline",
	      "printf",
	      "python",
	      "query",
	      "regex",
	      "toml",
	      "tsx",
	      "typescript",
	      "vim",
	      "vimdoc",
	      "xml",
	      "yaml",
	    },
	  }
	},
	{
	  "danymat/neogen",
	  dependencies = "nvim-treesitter/nvim-treesitter",
	  config = function()
	    require('neogen').setup({
	      enabled = true,
	      languages = {
	        python = {
	          template = {
	            annotation_convention = "numpydoc"  -- or "google_docstrings", "reST"
	          }
	        }
	      }
	    })
	  end,
  	},
	{"sphamba/smear-cursor.nvim",
  		opts = {},
	},
	{ "nvim-tree/nvim-tree.lua",
  	  version = "*",
  	  lazy = false,
  	  dependencies = {
  	    "nvim-tree/nvim-web-devicons",
  	  },
  	  config = function()
  	    require("nvim-tree").setup {}
  	  end,
	},
	{
	    'nvim-lualine/lualine.nvim',
	    dependencies = { 'nvim-tree/nvim-web-devicons' }
	},

}
