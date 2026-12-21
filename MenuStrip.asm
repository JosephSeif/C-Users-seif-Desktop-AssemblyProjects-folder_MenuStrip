
; ============================================================
; MenuStrip.asm - Windows x64 MASM (ml64), corrected complete source
; Arabic UI / SQL Server / Modal Login
; ============================================================

OPTION CASEMAP:NONE
; 0 = Application normale
; 1 = Mode développement local sans login
DEV_UI_ONLY EQU 0

; ================= WINDOWS API =================
EXTERN GetModuleHandleW       :PROC
EXTERN SQLExecDirectW         :PROC
EXTERN GetKeyboardLayout      :PROC
EXTERN LoadKeyboardLayoutW    :PROC
EXTERN ActivateKeyboardLayout :PROC
EXTERN lstrcpyW               :PROC
EXTERN lstrcatW               :PROC
EXTERN wsprintfW              :PROC
EXTERN wsprintfA              :PROC
;======================================
; call the .asm files
;=======================================
EXTERN baptism_data_entry   :PROC
EXTERN BaptismDataEntryOpen  :PROC
EXTERN mariage_query        :PROC
EXTERN death_query          :PROC
EXTERN Akalil_data_entry    :PROC
EXTERN Akalil_summary       :PROC
EXTERN Akalil_bordereau     :PROC
;========================================
EXTERN CreateMenu           :PROC
EXTERN CreatePopupMenu      :PROC
EXTERN AppendMenuW          :PROC
EXTERN EnableMenuItem        :PROC
EXTERN DrawMenuBar           :PROC
EXTERN RegisterClassExW     :PROC
EXTERN CreateWindowExW      :PROC
EXTERN ShowWindow           :PROC
EXTERN UpdateWindow         :PROC
EXTERN GetLastError         :PROC     

EXTERN VisualDesignerOpen   :PROC
EXTERN GetMessageW:PROC
EXTERN TranslateMessage     :PROC
EXTERN DispatchMessageW     :PROC
EXTERN DefWindowProcW       :PROC
EXTERN PostQuitMessage      :PROC
EXTERN MessageBoxW          :PROC
EXTERN MessageBoxA          :PROC
EXTERN SendMessageW         :PROC
EXTERN DestroyWindow        :PROC
EXTERN ExitProcess          :PROC
EXTERN LoadIconW            :PROC
EXTERN LoadCursorW          :PROC
EXTERN CreateSolidBrush     :PROC
EXTERN SetMenuInfo          :PROC
EXTERN TaskDialogIndirect   :PROC
EXTERN IsDialogMessageW     :PROC
EXTERN EnableWindow         :PROC
EXTERN SetForegroundWindow  :PROC
EXTERN IsWindow             :PROC
EXTERN IsMenu               :PROC
EXTERN DestroyMenu          :PROC
EXTERN DeleteObject         :PROC
EXTERN UnregisterClassW     :PROC
EXTERN SQLAllocHandle       :PROC
EXTERN SQLExecDirectA       :PROC
EXTERN SQLFetch             :PROC
EXTERN SQLGetData           :PROC
EXTERN SQLFreeHandle        :PROC
EXTERN SetWindowTextW       :PROC
EXTERN ProcessChildKeyboard :PROC
EXTERN GetWindowTextA       :PROC
EXTERN VDLA_Init            :PROC
EXTERN lstrlenA             :PROC
EXTERN lstrcpyA             :PROC
EXTERN lstrcatA             :PROC
EXTERN lstrlenA             :PROC
EXTERN hEtatCivilWnd        :QWORD
; ================= PROJECT MODULES =================
EXTERN ShowLogin   :PROC
EXTERN DbReadName  :PROC
EXTERN DbResult    :BYTE
EXTERN ReadCodeFile:PROC
EXTERN LoadConfiguration:PROC
; ================= PUBLIC VARIABLES =================
PUBLIC  ParishNameError
PUBLIC  ParishNameTitle

PUBLIC  ParishVillageError
PUBLIC  ParishVillageTitle

PUBLIC  ReverendError
PUBLIC  ReverendTitle

PUBLIC ExtraReverendError
PUBLIC ExtraReverendTitle

PUBLIC ReverendChurchError
PUBLIC ReverendChurchTitle

PUBLIC BaptismChurchError
PUBLIC BaptismChurchTitle

PUBLIC BaptismVilleError
PUBLIC BaptismVilleTitle

PUBLIC RegisterError
PUBLIC RegisterTitle

PUBLIC PageError
PUBLIC PageTitle

PUBLIC NbreError
PUBLIC NbreTitle

PUBLIC YearError
PUBLIC YearTitle

PUBLIC FirstNameError
PUBLIC FirstNameTitle

PUBLIC BaptNameError
PUBLIC BaptNameTitle

PUBLIC FatherNameError
PUBLIC FatherNameTitle

PUBLIC FatherMiddleError
PUBLIC FatherMiddleTitle

PUBLIC FatherLastError
PUBLIC FatherLastTitle

PUBLIC FatherFromError
PUBLIC FatherFromTitle

PUBLIC MotherNameError
PUBLIC MotherNameTitle

PUBLIC MotherMiddleError
PUBLIC MotherMiddleTitle

PUBLIC MotherLastError
PUBLIC MotherLastTitle

PUBLIC MotherFromError
PUBLIC MotherFromTitle

Public BirthVilleError
PUBLIC BirthVilleTitle

PUBLIC BirthDayError
PUBLIC BirthDayTitle

PUBLIC ParNameError
PUBLIC ParNameTitle

PUBLIC ParMiddleError
PUBLIC ParMiddleTitle

PUBLIC ParLastError
PUBLIC ParLastTitle

PUBLIC ParFromError
PUBLIC ParFromTitle

PUBLIC MarNameError
PUBLIC MarNameTitle

PUBLIC MarMiddleError
PUBLIC MarMiddleTitle

PUBLIC MarLastError
PUBLIC MarLastTitle

PUBLIC MarFromError
PUBLIC MarFromTitle

PUBLIC BaptismDateError
PUBLIC BaptismDateTitle

PUBLIC ConfDateError
PUBLIC ConfDateTitle
PUBLIC MariageQueryWindowTitle
PUBLIC MariageQueryClassName
PUBLIC DeathQueryWindowTitle
PUBLIC AkalilQueryWindowTitle
PUBLIC DeathQueryClassName
PUBLIC BaptismWindowTitle
PUBLIC EtatCivilClassName
PUBLIC EtatCivilWindowTitle

PUBLIC AkalilQueryClassName
PUBLIC BaptismClassName
PUBLIC StaticClassNameW
PUBLIC BaptismLabel1
PUBLIC BaptismLabel2
PUBLIC BaptismLabel3
PUBLIC BaptismLabel4
PUBLIC BaptismLabel5
PUBLIC BaptismLabel51
PUBLIC BaptismLabel6
PUBLIC BaptismLabel7
PUBLIC BaptismLabel8
PUBLIC BaptismLabel9
PUBLIC BaptismLabel10
PUBLIC BaptismLabel11
PUBLIC BaptismLabel12
PUBLIC BaptismLabel13
PUBLIC BaptismLabel14
PUBLIC BaptismLabel15
PUBLIC BaptismLabel16
PUBLIC BaptismLabel17
PUBLIC BaptismLabel18
PUBLIC BaptismLabel19
PUBLIC BaptismLabel20
PUBLIC BaptismLabel21
PUBLIC BaptismLabel22
PUBLIC BaptismLabel23
PUBLIC BaptismLabel24
PUBLIC BaptismLabel25
PUBLIC BaptismLabel26
PUBLIC BaptismLabel27
PUBLIC BaptismLabel28
PUBLIC BaptismLabel29
PUBLIC BaptismLabel30
PUBLIC BaptismLabel31
PUBLIC MariageLabel5
PUBLIC MariageLabel6
PUBLIC MariageLabel8
PUBLIC MariageLabel9
PUBLIC MariageLabel10
PUBLIC MariageLabel12
PUBLIC MariageLabel14
PUBLIC MariageLabel15
PUBLIC MariageLabel16
PUBLIC MariageLabel17
PUBLIC MariageLabel18
PUBLIC MariageLabel19
PUBLIC MariageLabel20
PUBLIC MariageLabel21
PUBLIC MariageLabel22
PUBLIC MariageLabel23
PUBLIC MariageLabel24
PUBLIC MariageLabel25
Public MariageLabel26
PUBLIC MariageLabel27
PUBLIC MariageLabel28
PUBLIC DeathLabel11
PUBLIC DeathLabel12
PUBLIC DeathLabel13
PUBLIC DeathLabel14
PUBLIC DeathLabel15
PUBLIC DeathLabel16
PUBLIC DeathLabel17
PUBLIC DeathLabel18
PUBLIC DeathLabel19
;Badal akalil labels
PUBLIC AkalilLabel1
PUBLIC AkalilLabel2
PUBLIC AkalilLabel3
PUBLIC AkalilLabel4
PUBLIC AkalilLabel5
PUBLIC AkalilLabel6
PUBLIC AkalilLabel7
PUBLIC AkalilLabel8
PUBLIC AkalilLabel9
PUBLIC AkalilLabel10
PUBLIC AkalilSummaryFirstReceiptLabel
PUBLIC AkalilSummaryLastReceiptLabel
;==================
PUBLIC Data_Nbre_1
PUBLIC Data_Nbre_2
PUBLIC Data_Nbre_3
PUBLIC EtatCivilLabelRemarks
PUBLIC EtatCivilLabelChurch
PUBLIC EtatCivilLabelStatus
PUBLIC UpdDay01
PUBLIC UpdDay02
PUBLIC UpdDay03
PUBLIC UpdDay04
PUBLIC UpdDay05
PUBLIC UpdDay06
PUBLIC UpdDay07
PUBLIC UpdDay08
PUBLIC UpdDay09
PUBLIC UpdDay10
PUBLIC UpdDay20
PUBLIC UpdDay30
PUBLIC UpdDay11
PUBLIC UpdDay12
PUBLIC UpdDay13
PUBLIC UpdDay14
PUBLIC UpdDay15
PUBLIC UpdDay16
PUBLIC UpdDay17
PUBLIC UpdDay18
PUBLIC UpdDay19
PUBLIC UpdDay21
PUBLIC UpdDay22
PUBLIC UpdDay23
PUBLIC UpdDay24
PUBLIC UpdDay25
PUBLIC UpdDay26
PUBLIC UpdDay27
PUBLIC UpdDay28
PUBLIC UpdDay29
PUBLIC UpdDay31
PUBLIC UpdDayDefault
PUBLIC UpdMonth01
PUBLIC UpdMonth02
PUBLIC UpdMonth03
PUBLIC UpdMonth04
PUBLIC UpdMonth05
PUBLIC UpdMonth06
PUBLIC UpdMonth07
PUBLIC UpdMonth08
PUBLIC UpdMonth09
PUBLIC UpdMonth10
PUBLIC UpdMonth11
PUBLIC UpdMonth12
PUBLIC UpdMonthDefault
PUBLIC UpdYearThousand1
PUBLIC UpdYearThousand2
PUBLIC UpdYearThousand2And
PUBLIC UpdYear100
PUBLIC UpdYear200
PUBLIC UpdYear300
PUBLIC UpdYear400
PUBLIC UpdYear500
PUBLIC UpdYear600
PUBLIC UpdYear700
PUBLIC UpdYear800
PUBLIC UpdYear900
PUBLIC UpdYear01
PUBLIC UpdYear02
PUBLIC UpdYear03
PUBLIC UpdYear04
PUBLIC UpdYear05
PUBLIC UpdYear06
PUBLIC UpdYear07
PUBLIC UpdYear08
PUBLIC UpdYear09
PUBLIC UpdYear10
PUBLIC UpdYear11
PUBLIC UpdYear12
PUBLIC UpdYear13
PUBLIC UpdYear14
PUBLIC UpdYear15
PUBLIC UpdYear16
PUBLIC UpdYear17
PUBLIC UpdYear18
PUBLIC UpdYear19
PUBLIC UpdYear20
PUBLIC UpdYearAnd01
PUBLIC UpdYearAnd02
PUBLIC UpdYearAnd03
PUBLIC UpdYearAnd04
PUBLIC UpdYearAnd05
PUBLIC UpdYearAnd06
PUBLIC UpdYearAnd07
PUBLIC UpdYearAnd08
PUBLIC UpdYearAnd09
PUBLIC UpdYear30
PUBLIC UpdYear40
PUBLIC UpdYear50
PUBLIC UpdYear60
PUBLIC UpdYear70
PUBLIC UpdYear80
PUBLIC UpdYear90
PUBLIC UpdYearDefault

PUBLIC SaveButtonText
PUBLIC UpdateButtonText
PUBLIC ClearButtonText
PUBLIC FindButtonText
PUBLIC PrintButtonText
PUBLIC DeleteButtonText
PUBLIC ExitButtonText
PUBLIC RadioMaleText
PUBLIC RadioFemaleText
PUBLIC RadioDeathMale
PUBLIC RadioDeathFemale
PUBLIC UpdateSuccessMessage
PUBLIC UpdateSuccessTitle
PUBLIC UpdateErrorMessage
PUBLIC UpdateErrorTitle
PUBLIC Gender_Error
PUBLIC Gender_Title
PUBLIC mariagequeryOpen

;for arabic keyboard
PUBLIC SetArabicKeyboard
PUBLIC RestoreOriginalKeyboard
PUBLIC MainMenuWindowOpened
PUBLIC MainMenuWindowClosed
; ================= COMMAND IDS =================

SIJILAT_OPEN         EQU 101
ISTIMARA_OPEN        EQU 102
REPORT_TEXT          EQU 103
IDM_FILE_EXIT        EQU 104

QUERY_OPEN           EQU 201

BAPTISM_OPEN         EQU 301
MARIAGE_OPEN         EQU 302
DEATH_OPEN           EQU 303
COMMUNION_OPEN       EQU 304

MOUSTALAHAT_OPEN     EQU 305
AAILAT_OPEN          EQU 306
CHAWARIAA_OPEN       EQU 307
MADARES_OPEN         EQU 308
MANATIK_OPEN         EQU 309
ASSBABALWAFAT_OPEN   EQU 310
ALMIHAN_OPEN         EQU 311
ALHAJA_OPEN          EQU 312
ALMADAFIN_OPEN       EQU 313
ALHARAKAT_OPEN       EQU 314
FATHERS_OPEN         EQU 315

BADALAKALIL_OPEN     EQU 316
ISALAT_OPEN          EQU 317
MAJMOUAA_OPEN        EQU 318
JADWAL_OPEN          EQU 319
CASH_OPEN            EQU 320

VISUAL_DESIGNER_OPEN EQU 399
BAPTISMQUERY_OPEN    EQU 321
MARIAGEQUERY_OPEN    EQU 322
DEATHQUERY_OPEN      EQU 323
COMMUNIONQUERY_OPEN  EQU 324

ISTIMARAQUERY_OPEN   EQU 325

BADALAKALILQUERY_OPEN   EQU 326
ISALATQUERY_OPEN        EQU 327

LIST1_OPEN              EQU 328
LIST2_OPEN              EQU 329
LIST3_OPEN              EQU 330
LIST4_OPEN              EQU 331
LIST5_OPEN              EQU 332
LIST6_OPEN              EQU 333
LIST7_OPEN              EQU 334
LIST8_OPEN              EQU 335
; ================= WINDOWS CONSTANTS =================

WM_CREATE            EQU 0001h
WM_COMMAND           EQU 0111h
WM_CLOSE             EQU 0010h
WM_DESTROY           EQU 0002h

WM_NCDESTROY         EQU 0082h
IDOK                 EQU 1
MB_ICONERROR         EQU 10h
TDF_ALLOW_DIALOG_CANCELLATION EQU 0008h
TDF_POSITION_RELATIVE_TO_WINDOW EQU 1000h
TDF_RTL_LAYOUT       EQU 2000h

MF_STRING            EQU 00000000h
MF_POPUP             EQU 00000010h
MF_BYCOMMAND         EQU 00000000h
MF_ENABLED           EQU 00000000h
MF_GRAYED            EQU 00000001h

SW_SHOWMAXIMIZED     EQU 3

IDC_ARROW            EQU 32512
IDI_APPLICATION      EQU 32512

WS_OVERLAPPEDWINDOW  EQU 00CF0000h
WS_EX_LAYOUTRTL      EQU 00400000h
CW_USEDEFAULT        EQU 80000000h

ID_BUTTON_YES        EQU 1001
ID_BUTTON_NO         EQU 1002

WINDOW_BG_COLOR      EQU 00858585h
MENU_BG_COLOR        EQU 00FFFFFFh ;white = 00FFFFFFh black = 00808080h 

ID_EXIT_BUTTON       EQU 5001

; ============================================================
; MENU MACROS
; ============================================================

; Add clickable menu command
ADD_MENU_ITEM MACRO parent, commandId, textName

    lea rax, StageAppendMenuItem
    mov qword ptr [MenuBuildStagePtr], rax
    mov rcx, [parent]
    mov edx, MF_STRING
    mov r8d, commandId
    lea r9, textName
    call AppendMenuW
    test eax, eax
    jz MenuBuildError

ENDM

; Attach child submenu to parent
ADD_SUBMENU MACRO parent, child, textName

    lea rax, StageAttachSubmenu
    mov qword ptr [MenuBuildStagePtr], rax
    mov rcx, [parent]
    mov edx, MF_POPUP
    mov r8, [child]
    lea r9, textName
    call AppendMenuW
    test eax, eax
    jz MenuBuildError

ENDM

; ============================================================
; DATA
; ============================================================
.data

    ErrorFormat       db "%s - Windows error code: %u", 0
    HResultFormat     db "TaskDialogIndirect failed (HRESULT 0x%08X). Exit cancelled.",0
    ErrorBuffer       db 256 dup(0)
    ErrorTitle        db "Application error",0
    StageRegister     db "RegisterClassExW",0
    StageCreate       db "CreateWindowExW (main)",0
    StageMenu         db "Menu construction",0
    StageCreateMenu   db "CreateMenu",0
    StageCreatePopupDataEntry db "CreatePopupMenu (Data Entry)",0
    StageCreatePopupSijilat db "CreatePopupMenu (Data Entry - Sijilat)",0
    StageCreatePopupMoustalahat db "CreatePopupMenu (Moustalahat)",0
    StageCreatePopupBadal db "CreatePopupMenu (Badal Akalil)",0
    StageCreatePopupQuery db "CreatePopupMenu (Query)",0
    StageCreatePopupSijilatQuery db "CreatePopupMenu (Query - Sijilat)",0
    StageCreatePopupBadalQuery db "CreatePopupMenu (Query - Badal Akalil)",0
    StageCreatePopupReport db "CreatePopupMenu (Report)",0
    StageAppendMenuItem db "AppendMenuW (menu item)",0
    StageAttachSubmenu db "AppendMenuW (attach submenu)",0
    StageMenuInfo     db "SetMenuInfo",0
    StageBrush        db "CreateSolidBrush",0
    StageModule       db "GetModuleHandleW",0
    StageIcon         db "LoadIconW",0
    StageCursor       db "LoadCursorW",0
    StageMessages     db "GetMessageW",0
    StageBaptism      db "baptism_data_entry (see module return contract)",0
    StageBaptismDataEntry db "BaptismDataEntryOpen",0

; Generated from strings.json. This is the single definition site for
; these UTF-16 texts; Baptism accesses the PUBLIC symbols via EXTERN.
INCLUDE strings.inc
VisualDesignerMenuText WORD 'V','i','s','u','a','l',' ','D','e','s','i','g','n','e','r',0

SqlTestTitle db "SQL Server",0
SqlErrorText db "Database query failed!",0

hOriginalKeyboardLayout QWORD 0
hArabicKeyboardLayout   QWORD 0
ArabicLayoutName WORD '0','0','0','0','0','4','0','1',0

.data?
PUBLIC hInstance
hInstance            QWORD ?
hwnd                 dq ?

MenuBuildStagePtr        dq ?
hMenu                    dq ?
hSubMenuDataEntry        dq ?
hSubMenuSijilat          dq ?
hSubMenuMoustalahat      dq ?
hSubMenuBadalAkalil      dq ?
hSubMenuQuery            dq ?
hSubMenuSijilatQuery     dq ?
hSubMenuBadalakalilQuery dq ?
hSubMenuReport       dq ?

hBackgroundBrush     dq ?
hMenuBrush           dq ?

ALIGN 8
wc                   db 80 dup(?)
msg                  db 48 dup(?)
menuInfo             db 40 dup(?)

ALIGN 8
taskConfig           db 160 dup(?)

ALIGN 8
taskButtons          db 24 dup(?)
selectedButton       dd ?
authenticated        dd ?
baptismOpening       dd ?
baptismDataEntryOpening dd ?
mariagequeryOpen     dd ?
exitDialogOpen       dd ?
openMainMenuWindowCount dd ?
classRegistered      dd ?
processExitCode      dd ?

hActiveChild dq ?
.code

; ============================================================
; WINDOW PROCEDURE
; ============================================================
SetArabicKeyboard PROC FRAME

    sub rsp, 40
    .allocstack 40
    .endprolog

    ; Save current keyboard layout
    xor ecx, ecx
    call GetKeyboardLayout
    mov hOriginalKeyboardLayout, rax

    ; Load Arabic keyboard layout
    lea rcx, ArabicLayoutName
    mov edx, 1
    call LoadKeyboardLayoutW

    mov hArabicKeyboardLayout, rax

    add rsp, 40
    ret

SetArabicKeyboard ENDP

RestoreOriginalKeyboard PROC

    mov rcx, hOriginalKeyboardLayout
    xor edx, edx
    call ActivateKeyboardLayout

    ret
RestoreOriginalKeyboard ENDP

; Keep the main-menu Exit command disabled while one or more
; modeless application windows opened from the menu remain alive.
MainMenuWindowOpened PROC FRAME
    sub rsp, 28h
    .allocstack 28h
    .endprolog

    inc dword ptr [openMainMenuWindowCount]
    cmp dword ptr [openMainMenuWindowCount], 1
    jne MainMenuOpenedDone

    mov rcx, qword ptr [hMenu]
    test rcx, rcx
    jz MainMenuOpenedDone
    mov edx, IDM_FILE_EXIT
    mov r8d, MF_BYCOMMAND OR MF_GRAYED
    call EnableMenuItem

    mov rcx, qword ptr [hwnd]
    test rcx, rcx
    jz MainMenuOpenedDone
    call DrawMenuBar

MainMenuOpenedDone:
    add rsp, 28h
    ret
MainMenuWindowOpened ENDP

MainMenuWindowClosed PROC FRAME
    sub rsp, 28h
    .allocstack 28h
    .endprolog

    cmp dword ptr [openMainMenuWindowCount], 0
    je MainMenuClosedDone
    dec dword ptr [openMainMenuWindowCount]
    jnz MainMenuClosedDone

    mov rcx, qword ptr [hMenu]
    test rcx, rcx
    jz MainMenuClosedDone
    mov edx, IDM_FILE_EXIT
    mov r8d, MF_BYCOMMAND OR MF_ENABLED
    call EnableMenuItem

    mov rcx, qword ptr [hwnd]
    test rcx, rcx
    jz MainMenuClosedDone
    call DrawMenuBar

MainMenuClosedDone:
    add rsp, 28h
    ret
MainMenuWindowClosed ENDP
; ReportWin32Error(HWND owner, const char *stage, DWORD error).
; The caller captures GetLastError immediately, before calling other APIs.
ReportWin32Error PROC FRAME
    push rbx
    .pushreg rbx
    sub rsp, 32
    .allocstack 32
    .endprolog
    mov rbx, rcx
    mov r9d, r8d
    mov r8, rdx
    lea rdx, ErrorFormat
    lea rcx, ErrorBuffer
    call wsprintfA
    mov rcx, rbx
    lea rdx, ErrorBuffer
    lea r8, ErrorTitle
    mov r9d, MB_ICONERROR
    call MessageBoxA
    add rsp, 32
    pop rbx
    ret
ReportWin32Error ENDP

WndProc PROC FRAME
    push rbx
    .pushreg rbx
    sub rsp, 32
    .allocstack 32
    .endprolog
    mov rbx, rcx

    cmp edx, WM_CREATE
    je Handled
    cmp edx, WM_COMMAND
    je HandleCommand
    cmp edx, WM_CLOSE
    je ConfirmExit
    cmp edx, WM_DESTROY
    je HandleDestroy
    cmp edx, WM_NCDESTROY
    je HandleNcDestroy

DefaultMessage:
    ; Original RCX/RDX/R8/R9 are intact along all paths reaching here.
    call DefWindowProcW
    jmp Finish

HandleCommand:
    ; Menu and accelerator commands have lParam=0. Control notifications
    ; must not be interpreted as menu commands with the same low-word ID.
    test r9, r9
    jnz DefaultMessage
    cmp r8d, DEATHQUERY_OPEN
    je OpenDeathQuery

    ; Ignore control notifications with unrelated high-word codes.
    mov rax, r8
    mov rax, r8
    shr rax, 16
    and eax, 0FFFFh
    cmp eax, 1
    ja DefaultMessage
    cmp dword ptr [authenticated], 1
    jne Handled
    movzx eax, r8w

    cmp eax, IDM_FILE_EXIT
    je DoExit
    ;===================new line
    ; Save child window handle
    ; mov [hActiveChild], rax
    ; xor eax, eax
    ; jmp Finish
    ;============================
    cmp eax, VISUAL_DESIGNER_OPEN
    je OpenVisualDesigner

    cmp eax, MARIAGEQUERY_OPEN
    je OpenMariageQuery

    cmp eax, ISALAT_OPEN
    je OpenAkalilDataEntry

    cmp eax, MAJMOUAA_OPEN
    je OpenAkalilSummary

    cmp eax, JADWAL_OPEN
    je OpenAkalilBordereau

    cmp eax, BAPTISM_OPEN
    je OpenBaptismDataEntry

    cmp eax, BAPTISMQUERY_OPEN
    jne DefaultMessage

    ; One call path, with the existing 32-byte home area reused.
    cmp dword ptr [baptismOpening], 0
    jne Handled
    mov dword ptr [baptismOpening], 1

    ; Open Baptism window
    mov rcx, rbx
    call baptism_data_entry

    ; Check if window creation succeeded
    test rax, rax
    jz BaptismOpenFailed

    ; Save valid HWND for keyboard shortcuts
    mov qword ptr [hActiveChild], rax

    jmp BaptismReturned

BaptismOpenFailed:

    ; Clear invalid window handle
    mov qword ptr [hActiveChild], 0

    ; Display error
    call GetLastError
    mov r8d, eax
    mov rcx, rbx
    lea rdx, StageBaptism
    call ReportWin32Error

    ;======================
    mov [hActiveChild], rax
    jmp BaptismReturned
    ;======================
    ; Contract inherited from the supplied source: NULL means failure.
    ; This error code is meaningful only if Baptism preserves LastError.
    call GetLastError
    mov r8d, eax
    mov rcx, rbx
    lea rdx, StageBaptism
    call ReportWin32Error

OpenVisualDesigner:
    mov rcx, rbx
    call VisualDesignerOpen
    jmp Handled
OpenDeathQuery:
    ; Keep the same login requirement as the other query windows.
    cmp dword ptr [authenticated], 1
    jne Handled
    mov rcx, rbx
    call death_query
    test rax, rax
    jz DeathQueryOpenFailed
    mov qword ptr [hActiveChild], rax
    jmp Handled

DeathQueryOpenFailed:
    mov qword ptr [hActiveChild], 0
    jmp Handled

OpenAkalilDataEntry:
    mov rcx, rbx
    call Akalil_data_entry
    test rax, rax
    jz AkalilDataEntryOpenFailed
    mov qword ptr [hActiveChild], rax
    jmp Handled

AkalilDataEntryOpenFailed:
    mov qword ptr [hActiveChild], 0
    jmp Handled

OpenAkalilSummary:
    mov rcx, rbx
    call Akalil_summary
    test rax, rax
    jz AkalilSummaryOpenFailed
    mov qword ptr [hActiveChild], rax
    jmp Handled

AkalilSummaryOpenFailed:
    mov qword ptr [hActiveChild], 0
    jmp Handled

OpenAkalilBordereau:
    mov rcx, rbx
    call Akalil_bordereau
    test rax, rax
    jz AkalilBordereauOpenFailed
    mov qword ptr [hActiveChild], rax
    jmp Handled

AkalilBordereauOpenFailed:
    mov qword ptr [hActiveChild], 0
    jmp Handled

OpenMariageQuery:
    cmp dword ptr [mariagequeryOpen], 0
    jne Handled

    mov rcx, rbx
    call mariage_query

    test eax, eax
    jz MariageQueryFailed

    mov dword ptr [mariagequeryOpen], 1
    jmp Handled

MariageQueryFailed:
    mov dword ptr [mariagequeryOpen], 0
    jmp Handled
    
BaptismReturned:
    mov dword ptr [baptismOpening], 0
    jmp Handled

; Independent Data Entry window. The Query route above remains unchanged.
OpenBaptismDataEntry:
    cmp dword ptr [baptismDataEntryOpening], 0
    jne Handled
    mov dword ptr [baptismDataEntryOpening], 1
    mov rcx, rbx
    call BaptismDataEntryOpen
    test rax, rax
    jz BaptismDataEntryOpenFailed
    mov qword ptr [hActiveChild], rax
    mov dword ptr [baptismDataEntryOpening], 0
    jmp Handled

BaptismDataEntryOpenFailed:
    mov qword ptr [hActiveChild], 0
    call GetLastError
    mov r8d, eax
    mov rcx, rbx
    lea rdx, StageBaptismDataEntry
    call ReportWin32Error
    mov dword ptr [baptismDataEntryOpening], 0
    jmp Handled

DoExit:
    mov rcx, rbx
    mov edx, WM_CLOSE
    xor r8d, r8d
    xor r9d, r9d
    call SendMessageW
    jmp Handled

ConfirmExit:
    cmp dword ptr [authenticated], 1
    jne Handled
    cmp dword ptr [exitDialogOpen], 0
    jne Handled
    mov dword ptr [exitDialogOpen], 1

    ; SDK TASKDIALOGCONFIG and TASKDIALOG_BUTTON are packed to 1 byte:
    ; x64 sizes are 160 and 12, NOT the naturally aligned struct sizes.
    lea r10, taskConfig
    xor eax, eax
    mov ecx, 20
ClearTaskConfig:
    mov qword ptr [r10], rax
    add r10, 8
    loop ClearTaskConfig

    lea rax, taskButtons
    mov dword ptr [rax], ID_BUTTON_YES
    lea rdx, YesText
    mov qword ptr [rax+4], rdx
    mov dword ptr [rax+12], ID_BUTTON_NO
    lea rdx, NoText
    mov qword ptr [rax+16], rdx

    lea rax, taskConfig
    mov dword ptr [rax], 160
    mov qword ptr [rax+4], rbx
    mov rdx, [hInstance]
    mov qword ptr [rax+12], rdx
    mov dword ptr [rax+20], TDF_ALLOW_DIALOG_CANCELLATION OR TDF_POSITION_RELATIVE_TO_WINDOW OR TDF_RTL_LAYOUT
    lea rdx, MsgExitTitle
    mov qword ptr [rax+28], rdx
    lea rdx, MsgExitText
    mov qword ptr [rax+44], rdx
    mov dword ptr [rax+60], 2
    lea rdx, taskButtons
    mov qword ptr [rax+64], rdx
    mov dword ptr [rax+72], ID_BUTTON_NO
    mov dword ptr [selectedButton], 0

    lea rcx, taskConfig
    lea rdx, selectedButton
    xor r8d, r8d
    xor r9d, r9d
    call TaskDialogIndirect
    test eax, eax
    js TaskDialogFailed
    cmp dword ptr [selectedButton], ID_BUTTON_YES
    jne ExitCancelled

    ; Restore original keyboard layout
    call RestoreOriginalKeyboard

    mov rcx, rbx
    call DestroyWindow
ExitCancelled:
    mov dword ptr [exitDialogOpen], 0
    jmp Handled

TaskDialogFailed:
    ; HRESULT is the function result, not GetLastError.
    mov r8d, eax
    lea rdx, HResultFormat
    lea rcx, ErrorBuffer
    call wsprintfW
    mov rcx, rbx
    lea rdx, ErrorBuffer
    lea r8, ErrorTitle
    mov r9d, MB_ICONERROR
    call MessageBoxA
    jmp ExitCancelled

;HandleDestroy:
    ; mov dword ptr [authenticated], 0
    ; ; Windows destroys the attached menu with its owning window.
    ; mov qword ptr [hMenu], 0
    ; xor ecx, ecx
    ; call PostQuitMessage
    ; jmp Handled
HandleDestroy:

    ; Check whether this is the main application window
    cmp rbx, qword ptr [hwnd]
    jne Handled

    ; Main window is being destroyed
    mov dword ptr [authenticated], 0

    ; Windows destroys the attached menu with its owning window
    mov qword ptr [hMenu], 0

    xor ecx, ecx
    call PostQuitMessage

    jmp Handled

HandleNcDestroy:
    mov qword ptr [hwnd], 0
    jmp DefaultMessage

Handled:
    xor eax, eax
Finish:
    add rsp, 32
    pop rbx
    ret
WndProc ENDP

; ============================================================
; MAIN PROGRAM
; ============================================================

PUBLIC main
main PROC FRAME
    ; Entry RSP is 8 mod 16. 104 bytes = 32 home + 64 args + 8 align.
    sub rsp, 104
    .allocstack 104
    .endprolog

; ============================================================
; 1. DATABASE TEST
; ============================================================
IF DEV_UI_ONLY
    jmp StartWindows
ENDIF

    ;read text file
    call ReadCodeFile

    call DbReadName

    cmp eax, 1
    jne DbConfigSkipped
    call LoadConfiguration
    jmp StartWindows
DbConfigSkipped:

    ; Show SQL error but continue to login
    xor ecx, ecx
    lea rdx, SqlErrorText
    lea r8, SqlTestTitle
    mov r9d, 10h
    call MessageBoxA

; ============================================================
; 2. WINDOWS INITIALIZATION
; ============================================================

StartWindows:

    xor ecx, ecx
    call GetModuleHandleW
    mov [hInstance], rax
    test rax, rax
    jz ModuleError

    ; Create main menu
    lea rax, StageCreateMenu
    mov qword ptr [MenuBuildStagePtr], rax
    call CreateMenu
    mov [hMenu], rax
    test rax, rax
    jz MenuBuildError

; ============================================================
; 3. DATA ENTRY MENU
; ============================================================

    lea rax, StageCreatePopupDataEntry
    mov qword ptr [MenuBuildStagePtr], rax
    call CreatePopupMenu
    mov [hSubMenuDataEntry], rax
    test rax, rax
    jz MenuBuildError

; ================= SIJILAT =================

    lea rax, StageCreatePopupSijilat
    mov qword ptr [MenuBuildStagePtr], rax
    call CreatePopupMenu
    mov [hSubMenuSijilat], rax
    test rax, rax
    jz MenuBuildError

    ADD_MENU_ITEM hSubMenuSijilat, BAPTISM_OPEN, baptismText
    ADD_MENU_ITEM hSubMenuSijilat, MARIAGE_OPEN, mariageText
    ADD_MENU_ITEM hSubMenuSijilat, DEATH_OPEN, deathText
    ADD_MENU_ITEM hSubMenuSijilat, COMMUNION_OPEN, communionText

    ADD_SUBMENU hSubMenuDataEntry, hSubMenuSijilat, SijilatText

; ================= ISTIMARA =================

    ADD_MENU_ITEM hSubMenuDataEntry, ISTIMARA_OPEN, IstimaraText

; ================= MOUSTALAHAT =================

    lea rax, StageCreatePopupMoustalahat
    mov qword ptr [MenuBuildStagePtr], rax
    call CreatePopupMenu
    mov [hSubMenuMoustalahat], rax
    test rax, rax
    jz MenuBuildError

    ADD_MENU_ITEM hSubMenuMoustalahat, AAILAT_OPEN, AlaailatText
    ADD_MENU_ITEM hSubMenuMoustalahat, CHAWARIAA_OPEN, AlchawariaaText
    ADD_MENU_ITEM hSubMenuMoustalahat, MADARES_OPEN, AlmadaresText
    ADD_MENU_ITEM hSubMenuMoustalahat, MANATIK_OPEN, AlmanatikText
    ADD_MENU_ITEM hSubMenuMoustalahat, ASSBABALWAFAT_OPEN, AsbabalwafatText
    ADD_MENU_ITEM hSubMenuMoustalahat, ALMIHAN_OPEN, AlmihanText
    ADD_MENU_ITEM hSubMenuMoustalahat, ALHAJA_OPEN, AlhajaText
    ADD_MENU_ITEM hSubMenuMoustalahat, ALMADAFIN_OPEN, AlmadafinText
    ADD_MENU_ITEM hSubMenuMoustalahat, ALHARAKAT_OPEN, AlharakatText
    ADD_MENU_ITEM hSubMenuMoustalahat, FATHERS_OPEN, FathersText

    ADD_SUBMENU hSubMenuDataEntry, hSubMenuMoustalahat, AlmoustalhatText

; ================= BADAL AKALIL =================

    lea rax, StageCreatePopupBadal
    mov qword ptr [MenuBuildStagePtr], rax
    call CreatePopupMenu
    mov [hSubMenuBadalAkalil], rax
    test rax, rax
    jz MenuBuildError

    ADD_MENU_ITEM hSubMenuBadalAkalil, ISALAT_OPEN, IsalatText
    ADD_MENU_ITEM hSubMenuBadalAkalil, MAJMOUAA_OPEN, MajmouaaText
    ADD_MENU_ITEM hSubMenuBadalAkalil, JADWAL_OPEN, ALJadwalText
    ADD_MENU_ITEM hSubMenuBadalAkalil, CASH_OPEN, CashText

    ADD_SUBMENU hSubMenuDataEntry, hSubMenuBadalAkalil, BadalAkalilText

; ================= ATTACH DATA ENTRY =================

    ADD_SUBMENU hMenu, hSubMenuDataEntry, DataEntryText

; ============================================================
; 4. QUERY MENU
; ============================================================

    lea rax, StageCreatePopupQuery
    mov qword ptr [MenuBuildStagePtr], rax
    call CreatePopupMenu
    mov [hSubMenuQuery], rax
    test rax, rax
    jz MenuBuildError

    lea rax, StageCreatePopupSijilatQuery
    mov qword ptr [MenuBuildStagePtr], rax
    call CreatePopupMenu
    mov [hSubMenuSijilatQuery], rax
    test rax, rax
    jz MenuBuildError

    lea rax, StageCreatePopupBadalQuery
    mov qword ptr [MenuBuildStagePtr], rax
    call CreatePopupMenu
    mov [hSubMenuBadalakalilQuery], rax
    test rax, rax
    jz MenuBuildError

    ADD_MENU_ITEM hSubMenuSijilatQuery, BAPTISMQUERY_OPEN, BaptismQueryText
    ADD_MENU_ITEM hSubMenuSijilatQuery, MARIAGEQUERY_OPEN, MariageQueryText
    ADD_MENU_ITEM hSubMenuSijilatQuery, DEATHQUERY_OPEN, DeathQueryText
    ADD_MENU_ITEM hSubMenuSijilatQuery, COMMUNIONQUERY_OPEN, CommunionQueryText

    ADD_SUBMENU hSubMenuQuery, hSubMenuSijilatQuery, SijilatQueryText

    ADD_MENU_ITEM hSubMenuQuery, ISTIMARAQUERY_OPEN, IstimaraText

    ADD_SUBMENU hSubMenuQuery, hSubMenuBadalakalilQuery, BadalAkalilQueryText
    ADD_MENU_ITEM hSubMenuBadalakalilQuery, ISALATQUERY_OPEN, IsalatQueryText

    ADD_SUBMENU hMenu, hSubMenuQuery, Query

; ============================================================
; 5. REPORT MENU
; ============================================================

    lea rax, StageCreatePopupReport
    mov qword ptr [MenuBuildStagePtr], rax
    call CreatePopupMenu
    mov [hSubMenuReport], rax
    test rax, rax
    jz MenuBuildError

    ADD_MENU_ITEM hSubMenuReport, LIST1_OPEN, List1Text
    ADD_MENU_ITEM hSubMenuReport, LIST2_OPEN, List2Text
    ADD_MENU_ITEM hSubMenuReport, LIST3_OPEN, List3Text
    ADD_MENU_ITEM hSubMenuReport, LIST4_OPEN, List4Text
    ADD_MENU_ITEM hSubMenuReport, LIST5_OPEN, List5Text
    ADD_MENU_ITEM hSubMenuReport, LIST6_OPEN, List6Text
    ADD_MENU_ITEM hSubMenuReport, LIST7_OPEN, List7Text
    ADD_MENU_ITEM hSubMenuReport, LIST8_OPEN, List8Text

    ADD_SUBMENU hMenu, hSubMenuReport, ReportText

; ============================================================
; 6. EXIT MENU
; ============================================================

    ADD_MENU_ITEM hMenu, VISUAL_DESIGNER_OPEN, VisualDesignerMenuText
    ADD_MENU_ITEM hMenu, IDM_FILE_EXIT, ExitText

; ============================================================
; 7. WINDOW CLASS
; ============================================================

    ; Explicitly initialize all 80 bytes, including both extra-byte fields.
    lea r10, wc
    xor eax, eax
    mov ecx, 10
ClearWindowClass:
    mov qword ptr [r10], rax
    add r10, 8
    loop ClearWindowClass

    mov dword ptr [wc+0], 80
    mov dword ptr [wc+4], 3
    lea rax, WndProc
    mov qword ptr [wc+8], rax
    mov rax, [hInstance]
    mov qword ptr [wc+24], rax
    lea rax, ClassName
    mov qword ptr [wc+64], rax

    ; Store directly by symbol: no pointer is kept in a volatile register
    ; across an API call. RCX/RDX/R8/R9/R10/R11 may all be overwritten.
    xor ecx, ecx
    mov edx, IDI_APPLICATION
    call LoadIconW
    mov qword ptr [wc+32], rax
    mov qword ptr [wc+72], rax
    test rax, rax
    jz IconError
    xor ecx, ecx
    mov edx, IDC_ARROW
    call LoadCursorW
    mov qword ptr [wc+40], rax
    test rax, rax
    jz CursorError

; ================= WINDOW BACKGROUND =================

    mov ecx, WINDOW_BG_COLOR
    call CreateSolidBrush

    mov [hBackgroundBrush], rax
    test rax, rax
    jz BrushError

    lea rdx, wc
    mov [rdx+48], rax

; ================= MENU BACKGROUND =================

    mov ecx, MENU_BG_COLOR
    call CreateSolidBrush

    mov [hMenuBrush], rax
    test rax, rax
    jz BrushError

    lea rdx, menuInfo

    mov dword ptr [rdx], 40
    mov dword ptr [rdx+4], 80000002h

    mov rax, [hMenuBrush]
    mov [rdx+16], rax

    mov rcx, [hMenu]
    lea rdx, menuInfo
    call SetMenuInfo
    test eax, eax
    jz MenuInfoError

; ============================================================
; REGISTER WINDOW CLASS
; ============================================================

    lea rcx, wc
    call RegisterClassExW

    test ax, ax
    jz RegistrationError
    mov dword ptr [classRegistered], 1

; ============================================================
; 8. CREATE WINDOW
; ============================================================

    mov eax, CW_USEDEFAULT
    mov qword ptr [rsp+32], rax
    mov qword ptr [rsp+40], rax

    mov qword ptr [rsp+48], 650
    mov qword ptr [rsp+56], 450
    mov qword ptr [rsp+64], 0

    mov rax, [hMenu]
    mov [rsp+72], rax

    mov rax, [hInstance]
    mov [rsp+80], rax

    mov qword ptr [rsp+88], 0

    mov ecx, WS_EX_LAYOUTRTL
    lea rdx, ClassName
    lea r8, AppName
    mov r9d, WS_OVERLAPPEDWINDOW

    call CreateWindowExW

    mov [hwnd], rax
    test rax, rax
    jz MainWindowError

; ============================================================
; 9. SHOW DISABLED MAIN WINDOW / 10. MODAL LOGIN
; ============================================================

    ; Disabling the owner is not an error: EnableWindow returns its old state.
    mov rcx, [hwnd]
    xor edx, edx
    call EnableWindow
    mov rcx, [hwnd]
    mov edx, SW_SHOWMAXIMIZED
    call ShowWindow
    mov rcx, [hwnd]
    call UpdateWindow

IF DEV_UI_ONLY
    mov dword ptr [authenticated], 1

    mov rcx, [hwnd]
    mov edx, 1
    call EnableWindow

    jmp MessageLoop
ENDIF

    ; Existing module contract: ShowLogin(hInstance, owner) -> IDOK only
    ; after authentication. It must run a modal message loop and return.
    mov rcx, [hInstance]
    mov rdx, [hwnd]
    call ShowLogin
    cmp eax, IDOK
    jne LoginCancelled
    mov rcx, [hwnd]
    call IsWindow
    test eax, eax
    jz ExitLoop
    mov dword ptr [authenticated], 1
    mov rcx, [hwnd]
    mov edx, 1
    call EnableWindow
    mov rcx, [hwnd]
    call SetForegroundWindow
    jmp MessageLoop

LoginCancelled:
    ; No confirmation is needed when access has never been granted.
    jmp ExitLoop

; ============================================================
; 11. MESSAGE LOOP
; ============================================================

MessageLoop:
    call VDLA_Init

    lea rcx, msg
    xor edx, edx
    xor r8d, r8d
    xor r9d, r9d
    call GetMessageW

    ; GetMessageW:
    ; > 0 = message received
    ;   0 = WM_QUIT
    ;  -1 = error

    cmp eax, -1
    je MessageLoopError

    test eax, eax
    jz MessageLoopQuit

    ; =========================================
    ; ETAT CIVIL TAB NAVIGATION
    ; =========================================

;     mov rcx, qword ptr [hEtatCivilWnd]
;     test rcx, rcx
;     jz CheckActiveChild

;     call IsWindow
;     test eax, eax
;     jz CheckActiveChild

;     mov rcx, qword ptr [hEtatCivilWnd]
;     lea rdx, msg
;     call IsDialogMessageW

;     test eax, eax
;     jnz MessageLoop

;     ; =========================================
;     ; EXISTING CHILD KEYBOARD PROCESSING
;     ; =========================================

; CheckActiveChild:

;     mov rcx, [hActiveChild]
;     lea rdx, msg
;     call ProcessChildKeyboard

;     test eax, eax
;     jnz MessageLoop
    ; =========================================
    ; SHARED KEYBOARD NAVIGATION
    ; All application forms
    ; =========================================

    mov rcx, qword ptr [msg]
    lea rdx, msg

    call ProcessChildKeyboard

    test eax, eax
    jnz MessageLoop
    ; =========================================
    ; NORMAL MESSAGE PROCESSING
    ; =========================================

    lea rcx, msg
    call TranslateMessage

    lea rcx, msg
    call DispatchMessageW

    ; =========================================
    ; CHECK ACTIVE CHILD
    ; =========================================

    mov rcx, [hActiveChild]
    test rcx, rcx
    jz MessageLoop

    call IsWindow

    test eax, eax
    jnz MessageLoop

    mov qword ptr [hActiveChild], 0

    jmp MessageLoop
; ================= ERROR DIAGNOSTICS ====================
; MOV/LEA/JMP do not change the thread's last-error value.
;=========================================================
RegistrationError:
    mov dword ptr [processExitCode], 2
    lea rdx, StageRegister
    jmp StartupError
MainWindowError:
    mov dword ptr [processExitCode], 3
    lea rdx, StageCreate
    jmp StartupError
ModuleError:
    lea rdx, StageModule
    jmp GeneralStartupError
IconError:
    lea rdx, StageIcon
    jmp GeneralStartupError
CursorError:
    lea rdx, StageCursor
    jmp GeneralStartupError
MenuBuildError:
    mov rdx, qword ptr [MenuBuildStagePtr]
    test rdx, rdx
    jnz MenuBuildErrorStageReady
    lea rdx, StageMenu
MenuBuildErrorStageReady:
    jmp GeneralStartupError
MenuInfoError:
    lea rdx, StageMenuInfo
    jmp GeneralStartupError
BrushError:
    lea rdx, StageBrush
    jmp GeneralStartupError
MessageLoopError:
    lea rdx, StageMessages
GeneralStartupError:
    mov dword ptr [processExitCode], 1
StartupError:
    ; Save the stage outside the callee's 32-byte home area.
    mov qword ptr [rsp+96], rdx
    call GetLastError
    mov r8d, eax
    mov rdx, qword ptr [rsp+96]
    mov rcx, [hwnd]
    call ReportWin32Error
    jmp ExitLoop

MessageLoopQuit:
    ; MSG.wParam is at offset 16 on x64.
    mov eax, dword ptr [msg+16]
    mov dword ptr [processExitCode], eax

; ================= CLEANUP AND PROCESS EXIT =================
ExitLoop:
    mov rcx, [hwnd]
    call IsWindow
    test eax, eax
    jz CleanupMenu
    mov rcx, [hwnd]
    call DestroyWindow
CleanupMenu:
    ; Handles unattached menus on startup failure too.
    mov rcx, [hMenu]
    call IsMenu
    test eax, eax
    jz CleanupMenuBrush
    mov rcx, [hMenu]
    call DestroyMenu
CleanupMenuBrush:
    mov rcx, [hMenuBrush]
    test rcx, rcx
    jz CleanupClass
    call DeleteObject
CleanupClass:
    cmp dword ptr [classRegistered], 0
    je CleanupUnregisteredBrush
    lea rcx, ClassName
    mov rdx, [hInstance]
    call UnregisterClassW
    ; Windows owns/deletes the registered class background brush.
    jmp TerminateProcessNormally
CleanupUnregisteredBrush:
    mov rcx, [hBackgroundBrush]
    test rcx, rcx
    jz TerminateProcessNormally
    call DeleteObject
TerminateProcessNormally:
    mov ecx, dword ptr [processExitCode]
    call ExitProcess
    ; ExitProcess never returns; provide a conventional epilogue for tools.
    add rsp, 104
    ret
main ENDP

END
