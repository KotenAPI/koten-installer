# Plugins
!include "MUI2.nsh"
!include "LogicLib.nsh"
!include "WinVer.nsh"
!include "x64.nsh"
!include "replacebetween.nsh"
Unicode true

# Definitions
!define COMPANY_NAME "Koten"
!define PRODUCT_NAME "Koten"
!define PRODUCT_DESCRIPTION "Automatiseret viden, LCA og Beskrivelses-værktøjer"
!define COPYRIGHT "Copyright © 2026 Koten"
!define PRODUCT_VERSION "2.2.0.0"
!define SETUP_VERSION 2.2.0.0

# Icons and images: KOTEN mark and colours from app.koten.dk and the Revit theme.
# Regenerate with: powershell -File branding\make-branding.ps1 -OutDir branding
!define MUI_ICON "branding\koten.ico"
!define MUI_UNICON "branding\koten.ico"
!define MUI_HEADERIMAGE
!define MUI_HEADERIMAGE_RIGHT
!define MUI_HEADERIMAGE_BITMAP "branding\header.bmp"
!define MUI_HEADERIMAGE_UNBITMAP "branding\header.bmp"
!define MUI_WELCOMEFINISHPAGE_BITMAP "branding\wizard.bmp"
!define MUI_UNWELCOMEFINISHPAGE_BITMAP "branding\wizard.bmp"
# Header and welcome/finish pages: Koten forest (#283B30) with white text.
!define MUI_BGCOLOR "283B30"
!define MUI_TEXTCOLOR "FFFFFF"

!define ADDIN_DIR "$AppData\Autodesk\Revit\Addins"
Name "Koten"
OutFile "koten-installer.exe"
InstallDir "$PROGRAMFILES\Koten"
InstallDirRegKey HKCU "Software\Koten\Koten" ""
RequestExecutionLevel admin ; user|highest|admin

# Version Info
VIProductVersion "${PRODUCT_VERSION}"
VIAddVersionKey "ProductName" "${PRODUCT_NAME}"
VIAddVersionKey "ProductVersion" "${PRODUCT_VERSION}"
VIAddVersionKey "FileDescription" "${PRODUCT_DESCRIPTION}"
VIAddVersionKey "LegalCopyright" "${COPYRIGHT}"
VIAddVersionKey "FileVersion" "${SETUP_VERSION}"

## These will be displayed by the "Click here for support information" link in "Add/Remove Programs"
## It is possible to use "mailto:" links in here to open the email client
!define HELPURL "https://koten.dk/support"
!define UPDATEURL "https://github.com/KotenAPI/koten-installer"
!define ABOUTURL "https://koten.dk"
!define UNINSTALLER_NAME "uninstall-koten.exe"

## Install size (in kilobytes), use installer estimate here
!define INSTALLSIZE 210000

# Welcome page
!define MUI_WELCOMEPAGE_TITLE "Velkommen til Koten!"
!define MUI_WELCOMEPAGE_TEXT "Koten understøtter flere forskellige versioner af Autodesk. Vælg hvilke(n) version(er) Koten skal installeres for på en af de følgende sider."

# Finish page
!define MUI_FINISHPAGE_TITLE "Koten er installeret"
!define MUI_FINISHPAGE_TEXT "Start Revit (eller genstart det, hvis det er åbent). Du finder Koten som en fane i Revit-båndet."
!define MUI_FINISHPAGE_LINK "Kom godt i gang på koten.dk"
!define MUI_FINISHPAGE_LINK_LOCATION "${HELPURL}"
!define MUI_FINISHPAGE_LINK_COLOR "E3D8C1"
!define MUI_FINISHPAGE_NOREBOOTSUPPORT

### CODING FOLLOWS! DO NOT CHANGE UNLESS YOU KNOW WHAT YOU ARE DOING ###
!define MUI_COMPONENTSPAGE_NODESC true

# The pages of the installer
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_LICENSE "License.rtf"
!insertmacro MUI_PAGE_COMPONENTS
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH

# Languages
!insertmacro MUI_LANGUAGE "Danish"
!insertmacro MUI_LANGUAGE "English"

# What the installer actually does
Section "Autodesk Revit 2025"
	SetOutPath "${ADDIN_DIR}\2025\"
	File "2025\Koten.addin"
	${ReplaceBetween} "<Assembly>" "</Assembly>" "$INSTDIR\2025\Koten.dll" "${ADDIN_DIR}\2025\Koten.addin"

	; Remove files left by an earlier version before copying the new ones
	RMDir /r "$INSTDIR\2025\"
	SetOutPath "$INSTDIR\2025\"
	File "2025\*.*"
SectionEnd

Section "Autodesk Revit 2026"
	SetOutPath "${ADDIN_DIR}\2026\"
	File "2026\Koten.addin"
	${ReplaceBetween} "<Assembly>" "</Assembly>" "$INSTDIR\2026\Koten.dll" "${ADDIN_DIR}\2026\Koten.addin"

	; Remove files left by an earlier version before copying the new ones
	RMDir /r "$INSTDIR\2026\"
	SetOutPath "$INSTDIR\2026\"
	File "2026\*.*"
SectionEnd

Section "Autodesk Revit 2027"
	SetOutPath "${ADDIN_DIR}\2027\"
	File "2027\Koten.addin"
	${ReplaceBetween} "<Assembly>" "</Assembly>" "$INSTDIR\2027\Koten.dll" "${ADDIN_DIR}\2027\Koten.addin"

	; Remove files left by an earlier version before copying the new ones
	RMDir /r "$INSTDIR\2027\"
	SetOutPath "$INSTDIR\2027\"
	File "2027\*.*"
SectionEnd

Section "-hidden section"
	# Write an uninstaller (and Windows registry to register the uninstaller)
    SetOutPath "$INSTDIR"
    File "branding\koten.ico"
    writeUninstaller "$INSTDIR\${UNINSTALLER_NAME}"
    
    # Registry information for add/remove programs
	WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${COMPANY_NAME} ${PRODUCT_NAME}" "DisplayName" "${PRODUCT_NAME} - ${PRODUCT_DESCRIPTION}"
	WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${COMPANY_NAME} ${PRODUCT_NAME}" "UninstallString" "$\"$INSTDIR\${UNINSTALLER_NAME}$\""
	WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${COMPANY_NAME} ${PRODUCT_NAME}" "QuietUninstallString" "$\"$INSTDIR\${UNINSTALLER_NAME}$\" /S"
	WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${COMPANY_NAME} ${PRODUCT_NAME}" "InstallLocation" "$\"$INSTDIR$\""
	WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${COMPANY_NAME} ${PRODUCT_NAME}" "DisplayIcon" "$INSTDIR\koten.ico"
	WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${COMPANY_NAME} ${PRODUCT_NAME}" "Publisher" "$\"${COMPANY_NAME}$\""
	WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${COMPANY_NAME} ${PRODUCT_NAME}" "HelpLink" "$\"${HELPURL}$\""
	WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${COMPANY_NAME} ${PRODUCT_NAME}" "URLUpdateInfo" "$\"${UPDATEURL}$\""
	WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${COMPANY_NAME} ${PRODUCT_NAME}" "URLInfoAbout" "$\"${ABOUTURL}$\""
	WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${COMPANY_NAME} ${PRODUCT_NAME}" "DisplayVersion" "$\"${PRODUCT_VERSION}$\""
	# There is no option for modifying or repairing the install
	WriteRegDWORD HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${COMPANY_NAME} ${PRODUCT_NAME}" "NoModify" 1
	WriteRegDWORD HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${COMPANY_NAME} ${PRODUCT_NAME}" "NoRepair" 1
	# Set the INSTALLSIZE constant (!defined at the top of this script) so Add/Remove Programs can accurately report the size
	WriteRegDWORD HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${COMPANY_NAME} ${PRODUCT_NAME}" "EstimatedSize" ${INSTALLSIZE}
SectionEnd

# Uninstaller

section "Uninstall"
	# Remove addin file from autodesk folder
	delete "${ADDIN_DIR}\2025\Koten.addin"
	delete "${ADDIN_DIR}\2026\Koten.addin"
	delete "${ADDIN_DIR}\2027\Koten.addin"

	# Remove our local files (usually in the program files folder)
	RMDir /r "$INSTDIR\2025\"
	RMDir /r "$INSTDIR\2026\"
	RMDir /r "$INSTDIR\2027\"
 
	delete "$INSTDIR\koten.ico"

	# Always delete uninstaller as the last action
	delete "$INSTDIR\${UNINSTALLER_NAME}"

    RMDir "$INSTDIR"
 
	# Remove uninstaller information from the registry
	DeleteRegKey HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${COMPANY_NAME} ${PRODUCT_NAME}"
sectionEnd
