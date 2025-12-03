# 🚀 Neovim Configuration για Windows

Αυτό είναι το Neovim configuration μου για Windows με Catppuccin Frappe theme και πλήρη LSP υποστήριξη.

## 📋 Περιεχόμενα
- [Προαπαιτούμενα](#προαπαιτούμενα)
- [Εγκατάσταση](#εγκατάσταση)
- [Χαρακτηριστικά](#χαρακτηριστικά)
- [Plugins](#plugins)
- [Keybindings](#keybindings)

---

## 🔧 Προαπαιτούμενα

Πριν εγκαταστήσεις το Neovim config, χρειάζεσαι τα παρακάτω εργαλεία:

### 1. Εγκατάσταση Neovim

```powershell
# Εγκατάσταση μέσω winget
winget install Neovim.Neovim
```

### 2. Εγκατάσταση Βασικών Εργαλείων

Άνοιξε το PowerShell ως **Administrator** και τρέξε τις παρακάτω εντολές:

```powershell
# Git (για version control)
winget install Git.Git

# Ripgrep (για γρήγορη αναζήτηση στο Telescope)
winget install BurntSushi.ripgrep.MSVC

# Node.js (για LSP servers και formatters)
winget install OpenJS.NodeJS

# Go (για μερικά LSP servers)
winget install GoLang.Go

# GCC/Make (για compilation)
winget install --id BrechtSanders.WinLibs.POSIX.UCRT

# Make (για build scripts)
winget install GnuWin32.Make

# FZF (για fuzzy finding - προαιρετικό)
winget install --id junegunn.fzf
```

### 3. Ρύθμιση PowerShell Execution Policy

```powershell
Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### 4. Εγκατάσταση NPM Packages

Μετά την εγκατάσταση του Node.js, άνοιξε ένα **νέο** PowerShell παράθυρο και τρέξε:

```powershell
npm install -g prettier @fsouza/prettierd eslint typescript live-server neovim
```

**Τι κάνει κάθε package:**
- **prettier** & **prettierd**: Code formatting (HTML, CSS, JS, JSON, κλπ)
- **eslint**: JavaScript/TypeScript linting
- **typescript**: TypeScript language server
- **live-server**: Live preview για HTML files
- **neovim**: Neovim Node.js provider

### 5. Εγκατάσταση Nerd Font

Για να εμφανίζονται σωστά τα icons, χρειάζεσαι ένα Nerd Font:

1. Κατέβασε το [MesloLGS Nerd Font](https://github.com/romkatv/powerlevel10k-media/raw/master/MesloLGS%20NF%20Regular.ttf)
2. Κάνε δεξί κλικ στο αρχείο `.ttf` → **Install**
3. Άνοιξε το terminal σου (WezTerm/Windows Terminal)
4. Πήγαινε στις ρυθμίσεις και άλλαξε το font σε **MesloLGS Nerd Font**

---

## 📦 Εγκατάσταση Configuration

### Μέθοδος 1: Clone από GitHub (Συνιστάται)

```powershell
# Backup παλιό config (αν υπάρχει)
mv $env:LOCALAPPDATA\nvim $env:LOCALAPPDATA\nvim.backup

# Clone το repository
git clone https://github.com/Yerontaki/nvim-win.git $env:LOCALAPPDATA\nvim

# Άνοιξε το Neovim
nvim
```

### Μέθοδος 2: Manual Installation

1. Κατέβασε το repository ως ZIP
2. Αποσυμπίεσε το στο `C:\Users\<YourUsername>\AppData\Local\nvim`
3. Άνοιξε το Neovim

### Πρώτη Εκκίνηση

Κατά την πρώτη εκκίνηση, το **Lazy.nvim** θα εγκαταστήσει αυτόματα όλα τα plugins. Περίμενε να ολοκληρωθεί η εγκατάσταση.

Αν χρειαστεί, τρέξε μέσα στο Neovim:
```vim
:Lazy sync
```

---

## ✨ Χαρακτηριστικά

- 🎨 **Catppuccin Frappe** color scheme
- 🔍 **Telescope** - Fuzzy finder για αρχεία, text, buffers
- 🌳 **Treesitter** - Syntax highlighting & code understanding
- 💡 **LSP** - Language Server Protocol support
- 📝 **Auto-completion** - Intelligent code completion
- 🎯 **Multi-cursor** - Πολλαπλοί cursors όπως στο VS Code
- 📦 **Auto-pairs** - Αυτόματο κλείσιμο brackets, quotes
- 🔧 **Formatting** - Auto-format με Prettier/Prettierd
- 📊 **Git integration** - Gitsigns για git changes
- 🚦 **Status line** - Όμορφο lualine status bar
- 📑 **Buffer tabs** - Bufferline για tabs
- 💬 **Better UI** - Noice για καλύτερο UI/UX
- 🔴 **Live Server** - Live preview για HTML files

---

## 🔌 Plugins

### Core Plugins

| Plugin | Περιγραφή |
|--------|-----------|
| [lazy.nvim](https://github.com/folke/lazy.nvim) | Plugin manager |
| [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) | Fuzzy finder |
| [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) | Syntax highlighting |
| [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) | LSP configuration |
| [mason.nvim](https://github.com/williamboman/mason.nvim) | LSP/DAP/Linter installer |

### UI Plugins

| Plugin | Περιγραφή |
|--------|-----------|
| [catppuccin](https://github.com/catppuccin/nvim) | Color scheme |
| [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) | Status line |
| [bufferline.nvim](https://github.com/akinsho/bufferline.nvim) | Buffer tabs |
| [noice.nvim](https://github.com/folke/noice.nvim) | Better UI |
| [indent-blankline](https://github.com/lukas-reineke/indent-blankline.nvim) | Indent guides |
| [nvim-colorizer](https://github.com/norcalli/nvim-colorizer.lua) | Color preview |

### Editing Plugins

| Plugin | Περιγραφή |
|--------|-----------|
| [nvim-autopairs](https://github.com/windwp/nvim-autopairs) | Auto-close brackets |
| [Comment.nvim](https://github.com/numToStr/Comment.nvim) | Easy commenting |
| [nvim-multicursor](https://github.com/smoka7/multicursors.nvim) | Multi-cursor editing |
| [conform.nvim](https://github.com/stevearc/conform.nvim) | Code formatting |

### Git & Tools

| Plugin | Περιγραφή |
|--------|-----------|
| [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) | Git decorations |
| [trouble.nvim](https://github.com/folke/trouble.nvim) | Diagnostics list |
| [live-server.nvim](https://github.com/barrett-ruth/live-server.nvim) | HTML live preview |
| [persistence.nvim](https://github.com/folke/persistence.nvim) | Session management |

---

## ⌨️ Keybindings

### Βασικά

| Keybinding | Περιγραφή |
|------------|-----------|
| `<leader>` = `Space` | Leader key |
| `jk` | Exit Insert mode (ESC alternative) |
| `<C-s>` | Save file |
| `<C-q>` | Quit |

### Telescope (Fuzzy Finder)

| Keybinding | Περιγραφή |
|------------|-----------|
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep (search text) |
| `<leader>fb` | Find buffers |
| `<leader>fh` | Find help tags |
| `<leader>fo` | Find old files |
| `<leader>fw` | Find word under cursor |

### Buffer Management

| Keybinding | Περιγραφή |
|------------|-----------|
| `<Tab>` | Next buffer |
| `<S-Tab>` | Previous buffer |
| `<leader>bd` | Delete buffer |
| `<leader>ba` | Delete all buffers |
| `<leader>bn` | New buffer |

### Window Navigation

| Keybinding | Περιγραφή |
|------------|-----------|
| `<C-h>` | Move to left window |
| `<C-j>` | Move to bottom window |
| `<C-k>` | Move to top window |
| `<C-l>` | Move to right window |

### LSP

| Keybinding | Περιγραφή |
|------------|-----------|
| `gd` | Go to definition |
| `gr` | Go to references |
| `K` | Hover documentation |
| `<leader>ca` | Code actions |
| `<leader>rn` | Rename symbol |
| `<leader>f` | Format document |

### Git (Gitsigns)

| Keybinding | Περιγραφή |
|------------|-----------|
| `<leader>gb` | Git blame line |
| `<leader>gp` | Preview hunk |
| `<leader>gr` | Reset hunk |
| `]c` | Next git change |
| `[c` | Previous git change |

### Multi-cursor

| Keybinding | Περιγραφή |
|------------|-----------|
| `<C-n>` | Add cursor on next match |
| `<C-p>` | Add cursor on previous match |
| `<C-x>` | Skip current and go to next |

### Comment

| Keybinding | Περιγραφή |
|------------|-----------|
| `gcc` | Toggle line comment |
| `gbc` | Toggle block comment |
| `gc` (Visual) | Toggle comment on selection |

### Live Server

| Keybinding | Περιγραφή |
|------------|-----------|
| `<leader>ls` | Start live server |
| `<leader>lx` | Stop live server |

### Trouble (Diagnostics)

| Keybinding | Περιγραφή |
|------------|-----------|
| `<leader>xx` | Toggle trouble |
| `<leader>xw` | Workspace diagnostics |
| `<leader>xd` | Document diagnostics |

---

## 🎨 Customization

### Αλλαγή Color Scheme

Επεξεργάσου το `lua/plugins/catppuccin.lua`:
```lua
-- Διαθέσιμα themes: latte, frappe, macchiato, mocha
config.colorscheme = "catppuccin-frappe"
```

### Αλλαγή Font Size (στο terminal)

Αν χρησιμοποιείς WezTerm, επεξεργάσου το `~/.wezterm.lua`:
```lua
config.font_size = 16.0  -- Άλλαξε σε 14, 18, κλπ
```

### Προσθήκη LSP Servers

Τρέξε μέσα στο Neovim:
```vim
:Mason
```
Και διάλεξε τα LSP servers που θέλεις (π.χ. `html`, `cssls`, `pyright`, κλπ)

---

## 🐛 Troubleshooting

### Τα icons δεν εμφανίζονται σωστά
➡️ Εγκατέστησε ένα Nerd Font και ρύθμισέ το στο terminal σου

### Το LSP δεν δουλεύει
➡️ Τρέξε `:Mason` και εγκατέστησε το αντίστοιχο LSP server

### Το Telescope δεν βρίσκει αρχεία
➡️ Βεβαιώσου ότι έχεις εγκαταστήσει το `ripgrep`: `winget install BurntSushi.ripgrep.MSVC`

### Errors κατά την πρώτη εκκίνηση
➡️ Είναι φυσιολογικό. Τρέξε `:Lazy sync` και επανεκκίνησε το Neovim

### Το formatting δεν δουλεύει
➡️ Βεβαιώσου ότι έχεις εγκαταστήσει το `prettier`: `npm install -g prettier @fsouza/prettierd`

---

## 📚 Χρήσιμοι Σύνδεσμοι

- [Neovim Documentation](https://neovim.io/doc/)
- [Lazy.nvim](https://github.com/folke/lazy.nvim)
- [Telescope Cheatsheet](https://github.com/nvim-telescope/telescope.nvim)
- [LSP Configuration Guide](https://github.com/neovim/nvim-lspconfig)
- [Catppuccin Theme](https://github.com/catppuccin/nvim)

---

## 📝 Credits

Config by [@Yerontaki](https://github.com/Yerontaki)

Βασισμένο στο [LazyVim](https://www.lazyvim.org/) και προσαρμοσμένο για Windows.

---

## 📄 License

MIT License - Ελεύθερο για χρήση και τροποποίηση!

---

**Enjoy coding with Neovim! 🚀**
