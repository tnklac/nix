{ pkgs, ... }:
{
  programs.neovim.plugins = with pkgs.vimPlugins; [
    {
      plugin = catppuccin-nvim;
      type = "lua";
      config = ''
        local theme_dir = vim.fn.expand("~/.config/kitty/themes")
        local theme_file = theme_dir .. "/noctalia.conf"

        local function parse_noctalia_kitty(path)
          local f = io.open(path, "r")
          if not f then
            return nil
          end
          local colors = {}
          for line in f:lines() do
            local key, val = line:match("^%s*([%w_]+)%s+(#%x%x%x%x%x%x)")
            if key and val then
              colors[key] = val
            end
          end
          f:close()
          if not colors.background then
            return nil
          end
          return colors
        end

        local function is_light_hex(hex)
          local r = tonumber(hex:sub(2, 3), 16) or 0
          local g = tonumber(hex:sub(4, 5), 16) or 0
          local b = tonumber(hex:sub(6, 7), 16) or 0
          return (0.299 * r + 0.587 * g + 0.114 * b) > 150
        end

        local function apply_noctalia_theme()
          local c = parse_noctalia_kitty(theme_file)
          local flavour = "mocha"
          local overrides = {}

          if c then
            flavour = is_light_hex(c.background) and "latte" or "mocha"
            overrides = {
              base = c.background,
              mantle = c.active_tab_foreground or c.background,
              crust = c.active_tab_foreground or c.background,
              surface0 = c.color0,
              surface1 = c.color8,
              surface2 = c.color8,
              overlay0 = c.color8,
              overlay1 = c.inactive_tab_foreground,
              overlay2 = c.inactive_tab_foreground,
              text = c.foreground,
              subtext1 = c.inactive_tab_foreground,
              subtext0 = c.inactive_tab_foreground,
              mauve = c.cursor or c.color3,
              lavender = c.color3,
              blue = c.color4,
              sapphire = c.color4,
              red = c.color1,
              maroon = c.color1,
              pink = c.color2,
              flamingo = c.color2,
              rosewater = c.color7,
              teal = c.color6,
            }
          end

          require("catppuccin").setup({
            flavour = flavour,
            transparent_background = true,
            color_overrides = {
              all = overrides,
            },
            integrations = {
              cmp = true,
              dashboard = true,
              markdown = true,
              neotree = true,
              telescope = { enabled = true },
              treesitter = true,
            },
          })

          vim.cmd.colorscheme("catppuccin")

          -- Reload lualine if already loaded so statusline stays in sync
          local ok, lualine = pcall(require, "lualine")
          if ok then
            lualine.setup({
              options = {
                theme = "catppuccin-nvim",
                globalstatus = true,
              },
            })
          end
        end

        apply_noctalia_theme()

        -- Live-reload Neovim colors whenever Noctalia updates noctalia.conf
        local uv = vim.uv or vim.loop
        if uv and vim.fn.isdirectory(theme_dir) == 1 then
          local handle = uv.new_fs_event()
          if handle then
            local timer = uv.new_timer()
            handle:start(theme_dir, {}, function(err, fname)
              if err or (fname and fname ~= "noctalia.conf") then
                return
              end
              if timer then
                timer:stop()
                timer:start(150, 0, vim.schedule_wrap(function()
                  pcall(apply_noctalia_theme)
                end))
              end
            end)
          end
        end
      '';
    }
  ];
}
