Import-Module posh-git
$omp_config = Join-Path $PSScriptRoot ".\user.omp.json"
oh-my-posh init pwsh --config $omp_config | Invoke-Expression

Import-Module -Name Terminal-Icons

# PSReadLine
Set-PSReadLineOption -EditMode Emacs
Set-PSReadLineOption -BellStyle None
Set-PSReadLineKeyHandler -Chord 'Ctrl+d' -Function DeleteChar
Set-PSReadLineOption -PredictionSource History

# The default colors assume a dark background
# https://learn.microsoft.com/powershell/scripting/learn/shell/using-light-theme
$ISETheme = @{
  Command                = $PSStyle.Foreground.FromRGB(0x0000FF)
  Comment                = $PSStyle.Foreground.FromRGB(0x006400)
  ContinuationPrompt     = $PSStyle.Foreground.FromRGB(0x0000FF)
  Default                = $PSStyle.Foreground.FromRGB(0x0000FF)
  Emphasis               = $PSStyle.Foreground.FromRGB(0x287BF0)
  Error                  = $PSStyle.Foreground.FromRGB(0xE50000)
  InlinePrediction       = $PSStyle.Foreground.FromRGB(0x93A1A1)
  Keyword                = $PSStyle.Foreground.FromRGB(0x00008b)
  ListPrediction         = $PSStyle.Foreground.FromRGB(0x06DE00)
  Member                 = $PSStyle.Foreground.FromRGB(0x000000)
  Number                 = $PSStyle.Foreground.FromRGB(0x800080)
  Operator               = $PSStyle.Foreground.FromRGB(0x757575)
  Parameter              = $PSStyle.Foreground.FromRGB(0x000080)
  String                 = $PSStyle.Foreground.FromRGB(0x8b0000)
  Type                   = $PSStyle.Foreground.FromRGB(0x008080)
  Variable               = $PSStyle.Foreground.FromRGB(0xff4500)
  ListPredictionSelected = $PSStyle.Background.FromRGB(0x93A1A1)
  Selection              = $PSStyle.Background.FromRGB(0x00BFFF)
}
Set-PSReadLineOption -Colors $ISETheme

$PSStyle.Formatting.FormatAccent       = $PSStyle.Foreground.Green
$PSStyle.Formatting.TableHeader        = $PSStyle.Foreground.Green
$PSStyle.Formatting.ErrorAccent        = $PSStyle.Foreground.Cyan
$PSStyle.Formatting.Error              = $PSStyle.Foreground.Red
$PSStyle.Formatting.Warning            = $PSStyle.Foreground.Yellow
$PSStyle.Formatting.Verbose            = $PSStyle.Foreground.Yellow
$PSStyle.Formatting.Debug              = $PSStyle.Foreground.Yellow
$PSStyle.Progress.Style                = $PSStyle.Foreground.Yellow
$PSStyle.FileInfo.Directory            = $PSStyle.Background.FromRgb(0x2f6aff) +
                                         $PSStyle.Foreground.BrightWhite
$PSStyle.FileInfo.SymbolicLink         = $PSStyle.Foreground.Cyan
$PSStyle.FileInfo.Executable           = $PSStyle.Foreground.BrightMagenta
$PSStyle.FileInfo.Extension['.ps1']    = $PSStyle.Foreground.Cyan
$PSStyle.FileInfo.Extension['.ps1xml'] = $PSStyle.Foreground.Cyan
$PSStyle.FileInfo.Extension['.psd1']   = $PSStyle.Foreground.Cyan
$PSStyle.FileInfo.Extension['.psm1']   = $PSStyle.Foreground.Cyan

# Fzf
Import-Module PSFzf
Set-PsFzfOption -PSReadlineChordProvider 'Ctrl+f' -PSReadlineChordReverseHistory 'Ctrl+r'

# Env
$env:GIT_SSH = "C:\Windows\system32\OpenSSH\ssh.exe"

# Alias
Set-Alias -Name vim -Value nvim
Set-Alias ll ls
Set-Alias g git
Set-Alias grep findstr
Set-Alias tig 'C:\Program Files\Git\usr\bin\tig.exe'
Set-Alias less 'C:\Program Files\Git\usr\bin\less.exe'

# Paths
$env:PATH += ';.\node_modules\.bin'
$env:PATH += ';C:\Program Files (x86)\Windows Kits\10\bin\10.0.19041.0\x64'
$env:PATH += [IO.Path]::PathSeparator + (Join-Path $HOME "bin")

# Utilities
function which ($command) {
  Get-Command -Name $command -ErrorAction SilentlyContinue |
    Select-Object -ExpandProperty Path -ErrorAction SilentlyContinue
}

