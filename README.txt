To make this work you will need to make this a shortcut that points to this.

Make the shortcut run as administrator by clicking advanced under the shortcut tab.

Now add the name of the service to the end of the target.
EG: "C:\...\ServiceToggler.bat" Winmgmt
This will toggle the service Winmgmt.

Recomended: Set Run to Minimized, it will keep the CMD window minimized.

Click Apply and OK

Place the shortcut where you want it and happy toggling!

(PS: When run, the program will create a file called message.vbs. You will find message.vbs in the path defined by "Start in" in your shortcut. This file is harmless and is designed to only display a message.)