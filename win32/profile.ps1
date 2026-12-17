Set-PSReadLineOption -EditMode Emacs
# Set-PSReadLineOption -EditMode Vi

# Varialbes
$Env:EDITOR = "notepad" #lmao who uses line editors anyways
# $VISUAL has higher preference over $EDITOR
$Env:VISUAL = "nvim"
# $Env:VISUAL = "vim"

# Aliases
Set-Alias -Name vi -Value vim
Set-Alias -Name nvi -Value nvim

# Readline
# ctrl-_ and ctrl-x,ctrl-u are hard to hit ctrl-/ can also be mapped
Set-PSReadLineKeyHandler -Chord ctrl-z -Function Undo

# yazi integration
function y {
	$tmp = (New-TemporaryFile).FullName
	yazi.exe @args --cwd-file="$tmp"
	$cwd = Get-Content -Path $tmp -Encoding UTF8
	if ($cwd -and $cwd -ne $PWD.Path -and (Test-Path -LiteralPath $cwd -PathType Container)) {
		Set-Location -LiteralPath (Resolve-Path -LiteralPath $cwd).Path
	}
	Remove-Item -Path $tmp
}
