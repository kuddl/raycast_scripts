#!/usr/bin/osascript

# @raycast.schemaVersion 1
# @raycast.title CP Translate (AppleScript)
# @raycast.mode silent
# @raycast.icon 🔄
# @raycast.packageName MS Copilot
# @raycast.description Translate selected text with Microsoft Copilot

use framework "AppKit"
use scripting additions

on run
	try
		set selectedText to my copySelection()
		set promptText to "Übersetze den Text ins Englische oder Deutsche. Benutze den gleichen Ton wie im Original, behalte auch die Struktur des Dokuments. Stelle den Text als Kopierlage zur Verfügung, dass ich mit einem Klick den Text kopieren kann, ohne zusätzliche Informationen: " & selectedText
		open location "ms-copilot://chat?window=quickview&q=" & my encodePrompt(promptText)
	on error errorMessage number errorNumber
		display notification errorMessage with title "CP Translate"
		error errorMessage number errorNumber
	end try
end run

on encodePrompt(promptText)
	set allowedCharacters to current application's NSCharacterSet's characterSetWithCharactersInString:"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-._~"
	set encodedPrompt to (current application's NSString's stringWithString:promptText)'s stringByAddingPercentEncodingWithAllowedCharacters:allowedCharacters
	if encodedPrompt is missing value then error "Der Text konnte nicht für den Copilot-Link kodiert werden."
	return encodedPrompt as text
end encodePrompt

on copySelection()
	repeat 40 times
		tell application "System Events" to set frontApp to name of first application process whose frontmost is true
		if frontApp is not "Raycast" then exit repeat
		delay 0.05
	end repeat
	if frontApp is "Raycast" then error "Bitte zuerst Text in einer anderen App auswählen."
	set pasteboard to current application's NSPasteboard's generalPasteboard()
	set savedClipboard to the clipboard as record
	set previousChangeCount to pasteboard's changeCount()
	tell application "System Events" to keystroke "c" using command down
	repeat 40 times
		delay 0.05
		if (pasteboard's changeCount()) is not previousChangeCount then
			try
				set selectedText to the clipboard as text
			on error
				set the clipboard to savedClipboard
				error "Die Auswahl enthält keinen kopierbaren Text."
			end try
			set the clipboard to savedClipboard
			set trimmedText to (current application's NSString's stringWithString:selectedText)'s stringByTrimmingCharactersInSet:(current application's NSCharacterSet's whitespaceAndNewlineCharacterSet())
			if (trimmedText's |length|()) is 0 then error "Kein Text ausgewählt."
			return selectedText
		end if
	end repeat
	error "Kein Text kopiert. Bitte Text auswählen und die Bedienungshilfen für Raycast erlauben."
end copySelection
