set questions to {¬
	"What time is it in Tokyo?", ¬
	"Convert 120 USD to JPY.", ¬
	"What's the weather in Shibuya today?", ¬
	"Set a timer for 5 minutes.", ¬
	"What is 17 times 23?" ¬
}

set waitSeconds to 2.0

repeat with q in questions
	tell application "System Events"
		tell process "SystemUIServer"
			-- Click Siri menu bar item (name may vary)
			try
				click (menu bar item "Siri" of menu bar 1)
			on error
				try
					click (menu bar item "Ask Siri" of menu bar 1)
				on error
					-- Fallback: click Siri icon by position (adjust if needed)
					click menu bar item 1 of menu bar 1
				end try
			end try
		end tell

		delay 0.8
		keystroke (q as text)
		key code 36 -- Return
	end tell

	delay waitSeconds
end repeat
