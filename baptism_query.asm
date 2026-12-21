; ============================================================
; baptism_query.asm - Windows x64 MASM / ml64
;
; baptism_query(HWND owner in RCX)
;   RAX = a valid Baptism HWND on success (new or existing)
;   RAX = 0 on failure; GetLastError is restored before return.
;
; Modeless owned window: uses MenuStrip's existing message loop.
; Closing Baptism never posts WM_QUIT or terminates the application.
; All calls must be made on the application's UI thread.
; ============================================================

OPTION CASEMAP:NONE
includelib user32.lib

EXTERN GetWindowTextW:PROC
EXTERN GetModuleHandleW:PROC
EXTERN GetWindowLongPtrW:PROC
EXTERN RegisterClassExW:PROC
EXTERN CreateWindowExW:PROC
EXTERN DefWindowProcW:PROC
EXTERN ShowWindow:PROC
EXTERN UpdateWindow:PROC
EXTERN LoadIconW:PROC
EXTERN LoadCursorW:PROC
EXTERN CreateSolidBrush:PROC
EXTERN DeleteObject:PROC
EXTERN DestroyWindow:PROC
EXTERN IsWindow:PROC
EXTERN IsIconic:PROC
EXTERN SetForegroundWindow:PROC
EXTERN SetChildInitialFocus:PROC
EXTERN GetLastError:PROC
EXTERN SetLastError:PROC
EXTERN MessageBoxA:PROC
EXTERN wsprintfA:PROC
EXTERN FindBaptismRecord:PROC
EXTERN DisableChildClose:PROC
EXTERN MainMenuWindowOpened:PROC
EXTERN MainMenuWindowClosed:PROC
EXTERN CloseChildWindow:PROC
EXTERN IsDlgButtonChecked:PROC
EXTERN SendMessageA:PROC
EXTERN NavigateBaptismRecord:PROC
EXTERN ResetBaptismNavigation:PROC
EXTERN DbEnsureConnected:PROC
EXTERN DbOpen:PROC
EXTERN DbGetConnectionHandle:PROC
EXTERN SQLAllocHandle:PROC
EXTERN SQLFreeHandle:PROC
EXTERN DbClose:PROC
EXTERN SQLExecDirectA:PROC
EXTERN SQLFetch:PROC
EXTERN ResetBaptismSearch:PROC
EXTERN AppendBaptismSearchString:PROC
EXTERN AppendBaptismTextCondition:PROC
EXTERN GetComboSelectedID:PROC
EXTERN ReadBaptismSearchMother:PROC
EXTERN ReadBaptismSearchMarain:PROC
EXTERN ReadBaptismSearchParain:PROC
EXTERN ReadBaptismSearchParishVillage:PROC
EXTERN ReadBaptismSearchReverend:PROC
EXTERN ReadBaptismSearchReverendVillage:PROC
EXTERN ReadBaptismSearchBaptismVillage:PROC
EXTERN ReadBaptismSearchBirthday:PROC
EXTERN AppendBaptismGenderCondition:PROC
EXTERN SearchColumnFatherVillage:BYTE
EXTERN BaptismSearchFatherVillageID:SDWORD
EXTERN BaptismSearchReverendVillageID:SDWORD
EXTERN SearchColumnParishVillage:BYTE
EXTERN BaptismSearchMotherID:SDWORD
EXTERN BaptismSearchParishVillageID:SDWORD
EXTERN SearchColumnBaptVillage:BYTE
EXTERN SearchColumnBirthday:BYTE
EXTERN BaptismSearchBirthdayID:SDWORD
EXTERN BaptismSearchBaptismVillageID:SDWORD
EXTERN SearchColumnMarainVillage:BYTE
EXTERN BaptismSearchMarainID:SDWORD
EXTERN SearchColumnParainVillage:BYTE
EXTERN BaptismSearchParainID:SDWORD
EXTERN SearchColumnMotherVillage:BYTE
EXTERN BaptismSearchMotherID:SDWORD
EXTERN SearchColumnReverend:BYTE
EXTERN BaptismSearchReverendID:SDWORD
EXTERN BaptismCurrentID:SDWORD
EXTERN BaptismUpdateRecord:PROC
EXTERN hInstance:QWORD
; Existing exports from MenuStrip.asm / generated strings.inc.
; The title MUST be NUL-terminated UTF-16.
EXTERN hBaptismStmt:QWORD
EXTERN FetchResult:DWORD
EXTERN ConfigDestinations:QWORD
EXTERN hStmt:QWORD
EXTERN hEnv:QWORD
EXTERN hDbc:QWORD
;======from new_data_base
EXTERN hEtatCivilRegister:QWORD
EXTERN hEtatCivilPage:QWORD
EXTERN hEtatCivilNumber:QWORD
;================================
EXTERN BaptismWindowTitle:WORD
EXTERN BaptismClassName:WORD
EXTERN StaticClassNameW:WORD

EXTERN ParishNameError:WORD
EXTERN ParishNameTitle:WORD
EXTERN ParishVillageError:WORD
EXTERN ParishVillageTitle:WORD
EXTERN ReverendError:WORD
EXTERN ReverendTitle:WORD

EXTERN ExtraReverendError:WORD
EXTERN ExtraReverendTitle:WORD

EXTERN ReverendChurchError:WORD
EXTERN ReverendChurchTitle:WORD

EXTERN BaptismChurchError:WORD
EXTERN BaptismChurchTitle:WORD

EXTERN BaptismVilleError:WORD
EXTERN BaptismVilleTitle:WORD

EXTERN BaptismLabel1:WORD
EXTERN BaptismLabel2:WORD
EXTERN BaptismLabel3:WORD
EXTERN BaptismLabel4:WORD
EXTERN BaptismLabel5:WORD
EXTERN BaptismLabel6:WORD
EXTERN BaptismLabel7:WORD
EXTERN BaptismLabel8:WORD
EXTERN BaptismLabel9:WORD
EXTERN BaptismLabel10:WORD
EXTERN BaptismLabel11:WORD
EXTERN BaptismLabel12:WORD
EXTERN BaptismLabel13:WORD
EXTERN BaptismLabel14:WORD
EXTERN BaptismLabel15:WORD
EXTERN BaptismLabel16:WORD
EXTERN BaptismLabel17:WORD
EXTERN BaptismLabel18:WORD
EXTERN BaptismLabel19:WORD
EXTERN BaptismLabel20:WORD
EXTERN BaptismLabel21:WORD
EXTERN BaptismLabel22:WORD
EXTERN BaptismLabel23:WORD
EXTERN BaptismLabel24:WORD
EXTERN BaptismLabel25:WORD
EXTERN BaptismLabel26:WORD
EXTERN BaptismLabel27:WORD
EXTERN BaptismLabel28:WORD
EXTERN BaptismLabel29:WORD
EXTERN BaptismLabel30:WORD
EXTERN BaptismLabel31:WORD

EXTERN Data_Nbre_1:WORD
EXTERN Data_Nbre_2:WORD
EXTERN Data_Nbre_3:WORD
EXTERN UpdateButtonText:WORD
EXTERN FindButtonText:WORD
EXTERN ClearButtonText:WORD
EXTERN SaveButtonText:WORD
EXTERN ExitButtonText:WORD
EXTERN PrintButtonText:WORD

EXTERN UpdParoisseBuffer:WORD
EXTERN UpdExtraFatherBuffer:WORD
EXTERN UpdFatherChurchBuffer:WORD
EXTERN UpdBaptChurchBuffer:WORD
EXTERN BuildBirthWords:PROC
EXTERN BuildBaptismWords:PROC
EXTERN BuildConfirmationWords:PROC

EXTERN BaptismSearchActive:DWORD

EXTERN ClearChildWindow:PROC
EXTERN RadioMaleText:WORD
EXTERN RadioFemaleText:WORD
EXTERN LoadComboByTableColumn:PROC
EXTERN LoadComboByTableAndColumns:PROC

EXTERN BaptismSearchNumberBuffer:BYTE
EXTERN SearchAndID:BYTE
EXTERN SearchEqual:BYTE
EXTERN SearchColumnReverendVillage:BYTE
EXTERN SearchColumnFirstName:BYTE
EXTERN SearchColumnBaptName:BYTE
EXTERN SearchColumnFatherFirst:BYTE
EXTERN SearchColumnFatherMiddle:BYTE
EXTERN SearchColumnFatherLast:BYTE
EXTERN SearchColumnMotherFirst:BYTE
EXTERN SearchColumnMotherMiddle:BYTE
EXTERN SearchColumnMotherLast:BYTE
EXTERN SearchColumnGodfatherFirst:BYTE
EXTERN SearchColumnGodfatherMid:BYTE
EXTERN SearchColumnGodfatherLast:BYTE
EXTERN SearchColumnGodmotherFirst:BYTE
EXTERN SearchColumnGodmotherMid:BYTE
EXTERN SearchColumnGodmotherLast:BYTE
EXTERN SearchColumnRemarks:BYTE
EXTERN SearchColumnExtraFather:BYTE
EXTERN SearchColumnParishName:BYTE
EXTERN SearchColumnFatherChurch:BYTE
EXTERN SearchColumnBaptismChurch:BYTE
EXTERN SearchColumnRegister:BYTE
EXTERN SearchColumnPage:BYTE
EXTERN SearchColumnNumber:BYTE
EXTERN SearchColumnYear:BYTE
EXTERN UpdRegisterValue:SDWORD
EXTERN UpdNumberValue:SDWORD
EXTERN UpdPageValue:SDWORD
;etat_civil
EXTERN EtatCivilWindow:PROC
PUBLIC BaptismWndProc
PUBLIC EditClassNameW
;============================
PUBLIC ClearBaptismScreen
PUBLIC BuildBaptismSearchConditions
PUBLIC CreateLabel
PUBLIC CreateTextBox
PUBLIC baptism_data_entry
PUBLIC hBaptismParainCombo
PUBLIC hBaptismMarainCombo
PUBLIC hBaptismBirthdayCombo
PUBLIC hBaptismWnd
; The database module selects the Parish Village from SQL when browsing.
PUBLIC hVillageParishCombo
PUBLIC hReverendCombo
PUBLIC hReverendVilleCombo
PUBLIC hBaptismBaptVilleCombo
PUBLIC hBaptismFatherCombo
PUBLIC hBaptismMotherCombo

PUBLIC BaptismLastError
PUBLIC BaptismLastErrorStage
PUBLIC hBaptismParoisseName
PUBLIC hBaptismExtraFather
PUBLIC hBaptismFatherChurch
PUBLIC hBaptismBaptChurch
PUBLIC hBaptismRegister
PUBLIC hBaptismPage
PUBLIC hBaptismNbre
PUBLIC hBaptismYear
PUBLIC hBaptismFirstName
PUBLIC hBaptismBaptName
;RadioButtonSex
PUBLIC hRadioMale
PUBLIC hRadioFemale
;Pere
PUBLIC hBaptismTextName
PUBLIC hBaptismTextMiddle
PUBLIC hBaptismTextMLast
PUBLIC hBaptismTextFatherCaza
;Mere
PUBLIC hBaptismTextMName
PUBLIC hBaptismTextMMiddle
PUBLIC hBaptismTextLast
PUBLIC hBaptismTextMotherCaza
;Birthday info
PUBLIC hBaptismTextBirthCaza
PUBLIC hBaptismTextBirthDay
PUBLIC hBaptismTextBirthMonth
PUBLIC hBaptismTextBirthYear
;Parain
PUBLIC hBaptismTextParName
PUBLIC hBaptismTextParMiddle
PUBLIC hBaptismTextParLast
PUBLIC hBaptismTextParainCaza
;Marain
PUBLIC hBaptismTextMarName
PUBLIC hBaptismTextMarMiddle
PUBLIC hBaptismTextMarLast
PUBLIC hBaptismTextMarainCaza
;Birthday info
PUBLIC hBaptismTextBaptDay
PUBLIC hBaptismTextBaptMonth
PUBLIC hBaptismTextBaptYear
;Confirmation info
PUBLIC hBaptismTextConfDay
PUBLIC hBaptismTextConfMonth
PUBLIC hBaptismTextConfYear
;Notes
PUBLIC hBaptismTextNotes
PUBLIC hBaptismTextModifyDate

PUBLIC hBaptismCurrentPosition
PUBLIC hBaptismTotalRecords
PUBLIC hBaptismLabel2

SW_SHOWNORMAL       EQU 1
SW_RESTORE          EQU 9
WM_NCDESTROY        EQU 0082h
WS_OVERLAPPEDWINDOW EQU 00CF0000h
IFNDEF WS_CHILD
    WS_CHILD EQU 40000000h
ENDIF
IFNDEF WS_VISIBLE
    WS_VISIBLE EQU 10000000h
ENDIF
SS_LEFT             EQU 0
SS_CENTER           EQU 1
SS_RIGHT            EQU 2
SS_CENTERIMAGE      EQU 0200h
;this section for textbox
ES_LEFT             EQU 0
ES_CENTER           EQU 1
ES_RIGHT            EQU 2
IFNDEF ES_MULTILINE
    ES_MULTILINE        EQU 0004h
ENDIF

ES_AUTOHSCROLL      EQU 0080h

IFNDEF WS_TABSTOP
    WS_TABSTOP EQU 00010000h
ENDIF
IFNDEF BS_PUSHBUTTON
    BS_PUSHBUTTON EQU 00000000h
ENDIF
WS_BORDER           EQU 00800000h

WS_EX_CLIENTEDGE    EQU 00000200h
WS_EX_RTLREADING    EQU 00002000h

WS_EX_LAYOUTRTL     EQU 00400000h
WS_EX_NOINHERITLAYOUT EQU 00100000h
WS_OVERLAPPED       EQU 00000000h
WS_CAPTION          EQU 00C00000h
WS_SYSMENU          EQU 00080000h
WS_MINIMIZEBOX      EQU 00020000h
;======================================================================
; These specify VISUAL alignment, regardless of inherited RTL mirroring.
;======================================================================
NAV_FIRST EQU 0
NAV_NEXT  EQU 1
NAV_PREV  EQU 2
NAV_LAST  EQU 3
NAV_FIND  EQU 4
WM_COMMAND          EQU 0111h
MB_ICONERROR        EQU 10h
SQL_NO_DATA         EQU 100
SQL_SUCCESS         EQU 0
BN_CLICKED          EQU 0
LABEL_ALIGN_LEFT    EQU 0
MB_OK               EQU 0
SQL_SUCCESS_WITH_INFO  EQU 1
LABEL_ALIGN_CENTER  EQU 1
LABEL_ALIGN_RIGHT   EQU 2
SQL_HANDLE_STMT     EQU 3
GWL_EXSTYLE         EQU -20
GWLP_HINSTANCE      EQU -6
ERROR_INVALID_PARAMETER EQU 87
ERROR_INVALID_WINDOW_HANDLE EQU 1400
WS_EX_LAYOUTRTL     EQU 00400000h
WS_EX_RTLREADING    EQU 00002000h
IDC_ARROW           EQU 32512
IDI_APPLICATION     EQU 32512
WINDOW_BG_COLOR     EQU 00858585h
WINDOW_WIDTH        EQU 1000
WINDOW_HEIGHT       EQU 650
WS_TABSTOP          EQU 00010000h
BAPTSIMLABEL1_ID                    EQU 101
BAPTSIMLABEL2_ID                    EQU 102
BAPTSIMLABEL3_ID                    EQU 103
BAPTSIMLABEL4_ID                    EQU 104
BAPTSIMLABEL5_ID                    EQU 105
BAPTSIMLABEL6_ID                    EQU 106
BAPTSIMLABEL7_ID                    EQU 107
BAPTSIMLABEL8_ID                    EQU 108
BAPTSIMLABEL9_ID                    EQU 109
BAPTSIMLABEL10_ID                   EQU 110
BAPTSIMLABEL11_ID                   EQU 111
BAPTSIMLABEL12_ID                   EQU 112
BAPTSIMLABEL13_ID                   EQU 113
BAPTSIMLABEL14_ID                   EQU 114
BAPTSIMLABEL15_ID                   EQU 115
BAPTSIMLABEL16_ID                   EQU 116
BAPTSIMLABEL17_ID                   EQU 117
BAPTSIMLABEL18_ID                   EQU 118
BAPTSIMLABEL19_ID                   EQU 119
BAPTSIMLABEL20_ID                   EQU 120
BAPTSIMLABEL21_ID                   EQU 121
BAPTSIMLABEL22_ID                   EQU 122
BAPTSIMLABEL23_ID                   EQU 123
BAPTSIMLABEL24_ID                   EQU 124
BAPTSIMLABEL25_ID                   EQU 125
BAPTSIMLABEL26_ID                   EQU 126
BAPTSIMLABEL27_ID                   EQU 127
BAPTSIMLABEL28_ID                   EQU 128
BAPTSIMLABEL29_ID                   EQU 129
BAPTSIMLABEL30_ID                   EQU 130
BAPTSIMLABEL31_ID                   EQU 131
BAPTISM_PAROISSENAME_ID             EQU 132
BAPTISM_EXTRAFATHER_ID              EQU 133
BAPTISM_FATHERCHURCH_ID             EQU 134
BAPTISM_BAPTCHURCH_ID               EQU 135
BAPTISM_REGISTER_ID                 EQU 136
BAPTISM_PAGE_ID                     EQU 137
BAPTISM_NBRE_ID                     EQU 138
BAPTISM_YEAR_ID                     EQU 139

BAPTISM_FIRSTNAME_ID                EQU 140
BAPTISM_BAPTNAME_ID                 EQU 141
;Pere
BAPTISM_TEXTNAME_ID                 EQU 142
BAPTISM_TEXTMIDDLE_ID               EQU 143
BAPTISM_TEXTLAST_ID                 EQU 144
BAPTISM_TEXTFATHERCAZA_ID           EQU 145
;Mere
BAPTISM_TEXTMNAME_ID                EQU 146
BAPTISM_TEXTMMIDDLE_ID              EQU 147
BAPTISM_TEXTMLAST_ID                EQU 148
BAPTISM_TEXTMOTHERCAZA_ID           EQU 149

BAPTISM_TEXTBIRTHCAZA_ID            EQU 150
BAPTISM_TEXTBIRTHDAY_ID             EQU 151
BAPTISM_TEXTBIRTHMONTH_ID           EQU 152
BAPTISM_TEXTBIRTHYEAR_ID            EQU 153

BAPTISM_TEXTPARNAME_ID              EQU 154
BAPTISM_TEXTPARMIDDLE_ID            EQU 155
BAPTISM_TEXTPARLAST_ID              EQU 156

BAPTISM_TEXTMARNAME_ID              EQU 157
BAPTISM_TEXTMARMIDDLE_ID            EQU 158
BAPTISM_TEXTMARLAST_ID              EQU 159
BAPTISM_TEXTPARAINCAZA_ID           EQU 160
BAPTISM_TEXTMARAINCAZA_ID           EQU 161

BAPTISM_TEXTBAPTDAY_ID              EQU 162
BAPTISM_TEXTBAPTMONTH_ID            EQU 163
BAPTISM_TEXTBAPTYEAR_ID             EQU 164

BAPTISM_TEXTCONFDAY_ID              EQU 165
BAPTISM_TEXTCONFMONTH_ID            EQU 166
BAPTISM_TEXTCONFYEAR_ID             EQU 167

BAPTISM_TEXTNOTES_ID                EQU 168
BAPTISM_TEXTMODIFYDATE_ID           EQU 169

ID_EXIT_BUTTON                      EQU 5001
ID_FIND_BUTTON                      EQU 5002
ID_UPDATE_BUTTON                    EQU 5003
ID_PRINT_BUTTON                     EQU 5004
ID_CANCEL_BUTTON                    EQU 5005
ID_CLEAR_BUTTON                     EQU 5006
ID_LAST_BUTTON                      EQU 5007
ID_NEXT_BUTTON                      EQU 5008
DATA_NBRE_1_ID                      EQU 5009
DATA_NBRE_2_ID                      EQU 5010
DATA_NBRE_3_ID                      EQU 5011
ID_PREVIOUS_BUTTON                  EQU 5012
ID_FIRST_BUTTON                     EQU 5013

RADIO_MALE_ID                       EQU 2001
RADIO_FEMALE_ID                     EQU 2002

Cmb_Parish_Ville_ID                 EQU 6001
Cmb_Reverend_ID                     EQU 6002
Cmb_Reverend_Ville_ID               EQU 6003
Cmb_Baptism_Ville_ID                EQU 6004
Cmb_Baptism_Father_ID               EQU 6005
Cmb_Baptism_Mother_ID               EQU 6006
Cmb_Baptism_Birthday_ID             EQU 6006
Cmb_Baptism_Parain_ID               EQU 6006
Cmb_Baptism_Marain_ID               EQU 6006
;Constants for radionbutton
BM_SETCHECK     EQU 00F1h
BST_CHECKED     EQU 1
BST_UNCHECKED   EQU 0
; Set to 0 to use only MenuStrip's existing generic error popup.
; With 1, a precise API/stage popup is displayed first on failure.
BAPTISM_SHOW_ERROR_DETAILS          EQU 1

; ============================================================
; GENERIC WINDOW CONTROLS
; ============================================================
INCLUDE ChildWindowControls.inc
GetWindowTextLengthA PROTO :QWORD, :QWORD, :DWORD
GetWindowTextA       PROTO :QWORD
TextToInteger        PROTO :QWORD

.data
    hwnd                    QWORD 0
    hBrushEdit              QWORD 0
    hLabelBrush             QWORD 0
    
    hBaptismLabel2          QWORD 0
    hBaptismParoisseName    QWORD 0
    hBaptismExtraFather     QWORD 0
    hBaptismFatherChurch    QWORD 0
    hBaptismBaptChurch      QWORD 0
    hBaptismRegister        QWORD 0
    PUBLIC BaptismRegisterValue
    PUBLIC BaptismPageValue
    ;to get the value of textbox
    BaptismRegisterBuffer   BYTE 100 DUP(0)
    ;toconvert text to int
    NumericTextBuffer       WORD 64 DUP(0)
    BaptismRegisterValue    DWORD 0
    BaptismPageValue        DWORD 0
    SqlFindString           BYTE 512 DUP(0)
    SqlFindFormat           BYTE 512 DUP(0)
    hBaptismPage            QWORD 0
    hBaptismNbre            QWORD 0
    hBaptismYear            QWORD 0
;=======to send value to etat_civil window
    EtatRegisterBuffer WORD 32 DUP(0)
    EtatPageBuffer     WORD 32 DUP(0)
    EtatNumberBuffer   WORD 32 DUP(0)
;==========================================    
    hBaptismFirstName       QWORD 0
    hBaptismBaptName        QWORD 0
    ;Pere
    hBaptismTextName        QWORD 0
    hBaptismTextMiddle      QWORD 0
    hBaptismTextLast        QWORD 0
    hBaptismTextFatherCaza  QWORD 0
    ;Mere
    hBaptismTextMName       QWORD 0
    hBaptismTextMMiddle     QWORD 0
    hBaptismTextMLast       QWORD 0
    hBaptismTextMotherCaza  QWORD 0
    ;birthday info
    hBaptismTextBirthCaza   QWORD 0
    hBaptismTextBirthDay    QWORD 0
    hBaptismTextBirthMonth  QWORD 0
    hBaptismTextBirthYear   QWORD 0
    ;Parain
    hBaptismTextParName     QWORD 0
    hBaptismTextParMiddle   QWORD 0
    hBaptismTextParLast     QWORD 0
    hBaptismTextParainCaza  QWORD 0
    ;Marain
    hBaptismTextMarName     QWORD 0
    hBaptismTextMarMiddle   QWORD 0
    hBaptismTextMarLast     QWORD 0
    hBaptismTextMarainCaza  QWORD 0
    ;Baptism info
    hBaptismTextBaptDay    QWORD 0
    hBaptismTextBaptMonth  QWORD 0
    hBaptismTextBaptYear   QWORD 0
    ;Confirmation info
    hBaptismTextConfDay    QWORD 0
    hBaptismTextConfMonth  QWORD 0
    hBaptismTextConfYear   QWORD 0

    hBaptismTextNotes      QWORD 0
    hBaptismTextModifyDate QWORD 0

    hBaptismCurrentPosition QWORD 0
    hBaptismTotalRecords    QWORD 0
    ;combo  parameter
    CB_SETITEMHEIGHT EQU 0153h
    BaptismNumericInput BYTE 64 DUP(0)
    ButtonClass         BYTE "BUTTON", 0
    CancelButtonText    BYTE "Cancel", 0
     
    LastButtonText      WORD '<','<',0
    NextButtonText      WORD '<',0
    PreviousButtonText  WORD '>',0
    FirstButtonText     WORD '>','>',0
    NextTestMessage     BYTE "Next button clicked!", 0
    NextTestTitle       BYTE "Debug", 0
    BaptismReadError BYTE "Unable to read baptism records!",0
    DbErrorText      BYTE "Database connection failed!",0
    BaptismCaption   BYTE "Baptism Database",0
    
    hRadioMale   QWORD 0
    hRadioFemale QWORD 0

    ; ============================================================
    ; COMBOBOX DATA SOURCES
    ; ============================================================
    hReverendCombo       dq 0
    ReverendTable        db "dbo.Fathers",0
    ColumnIdReverend     db "Code_Id",0
    ColumnNameReverend   db "name",0

    hVillageParishCombo         dq 0
    PUBLIC hBaptismReverendCombo
    hBaptismReverendCombo       dq 0
    hReverendVilleCombo         dq 0
    hBaptismBaptVilleCombo      dq 0
    PUBLIC hBaptismFatherCombo
    hBaptismFatherCombo         dq 0
    hBaptismMotherCombo         dq 0
    hBaptismBirthdayCombo       dq 0
    hBaptismParainCombo         dq 0
    hBaptismMarainCombo         dq 0

    VillageTable        db "dbo.village",0
    ColumnIdVillage     db "Code_Id",0
    ColumnNameVillage   db "name",0

    ; Class names and Arabic label are defined in strings.json, emitted
    ; in strings.inc and exported by MenuStrip.asm (not duplicated here).

    ErrorTitle   db "Baptism - creation error",0
    ErrorFormat  db "%s - Windows error code: %u",0
    StageModule  db "GetModuleHandleW (Baptism)",0
    StageIcon    db "LoadIconW (Baptism)",0
    StageCursor  db "LoadCursorW (Baptism)",0
    StageBrush   db "CreateSolidBrush (Baptism)",0
    StageRegister db "RegisterClassExW (Baptism)",0
    StageWindow  db "CreateWindowExW (Baptism window/title)",0
    StageLabel   db "CreateLabel (Baptism STATIC label)",0
    StageTextBox db "CreateTextBox (Baptism STATIC textbox)",0
    StageRadio   db "CreateWindowExW (Baptism radio button)",0
;this for textbox
    EditClassNameW WORD "E","D","I","T",0
    
.data?
    hBaptismWnd      dq ?
    BaptismMenuTracked DWORD ?
    hBackgroundBrush dq ?
    classRegistered  dd ?
    BaptismLastError dd ?
    BaptismLastErrorStage dq ?

    ALIGN 8
    wc               db 80 dup(?)
    ErrorBuffer      db 256 dup(?)

.code
ReadBaptismSearchFatherVillage PROC FRAME
    sub rsp, 28h
    .allocstack 28h
    .endprolog

    mov rcx, qword ptr [hBaptismFatherCombo]
    call GetComboSelectedID

    mov dword ptr [BaptismSearchFatherVillageID], eax

    add rsp, 28h
    ret

ReadBaptismSearchFatherVillage ENDP

;================================================================
;this is the main procedure that builds all the search conditions
;================================================================
BuildBaptismSearchConditions PROC FRAME

    sub rsp, 28h
    .allocstack 28h
    .endprolog

    ; Clear previous search conditions
    call ResetBaptismSearch

    ; Build ComboBox conditions
    call BuildBaptismSearchIDConditions
    test eax, eax
    jz BuildSearchFailed

    ; Build text conditions
    call BuildBaptismSearchTextConditions
    test eax, eax
    jz BuildSearchFailed

    ; Build numeric conditions
    call BuildBaptismSearchNumericConditions
    test eax, eax
    jz BuildSearchFailed

    ; Build optional gender condition
    call AppendBaptismGenderCondition
    test eax, eax
    jz BuildSearchFailed

    mov eax, 1
    jmp BuildSearchFinished

BuildSearchFailed:
    xor eax, eax

BuildSearchFinished:
    add rsp, 28h
    ret

BuildBaptismSearchConditions ENDP
;============================================================
;the procedure that applies it to your four numeric textboxes
;============================================================
BuildBaptismSearchNumericConditions PROC FRAME

    sub rsp, 28h
    .allocstack 28h
    .endprolog

    ; Register
    mov rcx, qword ptr [hBaptismRegister]
    lea rdx, SearchColumnRegister
    call AppendBaptismNumericCondition
    test eax, eax
    jz BuildNumericConditionsFailed

    ; Page
    mov rcx, qword ptr [hBaptismPage]
    lea rdx, SearchColumnPage
    call AppendBaptismNumericCondition
    test eax, eax
    jz BuildNumericConditionsFailed

    ; Number
    mov rcx, qword ptr [hBaptismNbre]
    lea rdx, SearchColumnNumber
    call AppendBaptismNumericCondition
    test eax, eax
    jz BuildNumericConditionsFailed

    ; Year
    mov rcx, qword ptr [hBaptismYear]
    lea rdx, SearchColumnYear
    call AppendBaptismNumericCondition
    test eax, eax
    jz BuildNumericConditionsFailed

    mov eax, 1
    jmp BuildNumericConditionsFinished

BuildNumericConditionsFailed:
    xor eax, eax

BuildNumericConditionsFinished:
    add rsp, 28h
    ret

BuildBaptismSearchNumericConditions ENDP
;===========================================
AppendBaptismNumericCondition PROC FRAME

    ; RCX = textbox handle
    ; RDX = SQL column address

    push rbx
    .pushreg rbx
    push rsi
    .pushreg rsi

    sub rsp, 28h
    .allocstack 28h
    .endprolog

    mov rbx, rdx
    mov rsi, rcx

    ; Read textbox into temporary buffer
    mov rcx, rsi
    lea rdx, BaptismNumericInput
    mov r8d, 64
    call GetWindowTextA

    ; Empty textbox: no condition
    test eax, eax
    jz NumericConditionSuccess

    ; Convert text to integer
    lea rcx, BaptismNumericInput
    call TextToInteger

    ; Append SQL condition
    mov edx, eax
    mov rcx, rbx
    call AppendBaptismIDCondition

    test eax, eax
    jz NumericConditionFailed

NumericConditionSuccess:
    mov eax, 1
    jmp NumericConditionFinished

NumericConditionFailed:
    xor eax, eax

NumericConditionFinished:
    add rsp, 28h
    pop rsi
    pop rbx
    ret

AppendBaptismNumericCondition ENDP
;============================================================================
;this procedure that reads all your textboxes and builds their SQL conditions.
;=============================================================================
BuildBaptismSearchTextConditions PROC FRAME

    sub rsp, 28h
    .allocstack 28h
    .endprolog

    ; Parish name
    mov rcx, qword ptr [hBaptismParoisseName]
    lea rdx, SearchColumnParishName
    call AppendBaptismTextCondition
    test eax, eax
    jz BuildTextConditionsFailed

    ; Extra father
    mov rcx, qword ptr [hBaptismExtraFather]
    lea rdx, SearchColumnExtraFather
    call AppendBaptismTextCondition
    test eax, eax
    jz BuildTextConditionsFailed

    ; Father church
    mov rcx, qword ptr [hBaptismFatherChurch]
    lea rdx, SearchColumnFatherChurch
    call AppendBaptismTextCondition
    test eax, eax
    jz BuildTextConditionsFailed

    ; Baptism church
    mov rcx, qword ptr [hBaptismBaptChurch]
    lea rdx, SearchColumnBaptismChurch
    call AppendBaptismTextCondition
    test eax, eax
    jz BuildTextConditionsFailed

    ; First name
    mov rcx, qword ptr [hBaptismFirstName]
    lea rdx, SearchColumnFirstName
    call AppendBaptismTextCondition
    test eax, eax
    jz BuildTextConditionsFailed

    ; Baptism name
    mov rcx, qword ptr [hBaptismBaptName]
    lea rdx, SearchColumnBaptName
    call AppendBaptismTextCondition
    test eax, eax
    jz BuildTextConditionsFailed

    ; Father names
    mov rcx, qword ptr [hBaptismTextName]
    lea rdx, SearchColumnFatherFirst
    call AppendBaptismTextCondition
    test eax, eax
    jz BuildTextConditionsFailed

    mov rcx, qword ptr [hBaptismTextMiddle]
    lea rdx, SearchColumnFatherMiddle
    call AppendBaptismTextCondition
    test eax, eax
    jz BuildTextConditionsFailed

    mov rcx, qword ptr [hBaptismTextLast]
    lea rdx, SearchColumnFatherLast
    call AppendBaptismTextCondition
    test eax, eax
    jz BuildTextConditionsFailed

    ; Mother names
    mov rcx, qword ptr [hBaptismTextMName]
    lea rdx, SearchColumnMotherFirst
    call AppendBaptismTextCondition
    test eax, eax
    jz BuildTextConditionsFailed

    mov rcx, qword ptr [hBaptismTextMMiddle]
    lea rdx, SearchColumnMotherMiddle
    call AppendBaptismTextCondition
    test eax, eax
    jz BuildTextConditionsFailed

    mov rcx, qword ptr [hBaptismTextMLast]
    lea rdx, SearchColumnMotherLast
    call AppendBaptismTextCondition
    test eax, eax
    jz BuildTextConditionsFailed

    ; Godfather names
    mov rcx, qword ptr [hBaptismTextParName]
    lea rdx, SearchColumnGodfatherFirst
    call AppendBaptismTextCondition
    test eax, eax
    jz BuildTextConditionsFailed

    mov rcx, qword ptr [hBaptismTextParMiddle]
    lea rdx, SearchColumnGodfatherMid
    call AppendBaptismTextCondition
    test eax, eax
    jz BuildTextConditionsFailed

    mov rcx, qword ptr [hBaptismTextParLast]
    lea rdx, SearchColumnGodfatherLast
    call AppendBaptismTextCondition
    test eax, eax
    jz BuildTextConditionsFailed

    ; Godmother names
    mov rcx, qword ptr [hBaptismTextMarName]
    lea rdx, SearchColumnGodmotherFirst
    call AppendBaptismTextCondition
    test eax, eax
    jz BuildTextConditionsFailed

    mov rcx, qword ptr [hBaptismTextMarMiddle]
    lea rdx, SearchColumnGodmotherMid
    call AppendBaptismTextCondition
    test eax, eax
    jz BuildTextConditionsFailed

    mov rcx, qword ptr [hBaptismTextMarLast]
    lea rdx, SearchColumnGodmotherLast
    call AppendBaptismTextCondition
    test eax, eax
    jz BuildTextConditionsFailed

    ; Remarks
    mov rcx, qword ptr [hBaptismTextNotes]
    lea rdx, SearchColumnRemarks
    call AppendBaptismTextCondition
    test eax, eax
    jz BuildTextConditionsFailed

    mov eax, 1
    jmp BuildTextConditionsFinished

BuildTextConditionsFailed:
    xor eax, eax

BuildTextConditionsFinished:
    add rsp, 28h
    ret

BuildBaptismSearchTextConditions ENDP
;==========================================
BuildBaptismSearchIDConditions PROC FRAME

    sub rsp, 28h
    .allocstack 28h
    .endprolog

    ; Father village: fath_from
    call ReadBaptismSearchFatherVillage

    lea rcx, SearchColumnFatherVillage
    mov edx, dword ptr [BaptismSearchFatherVillageID]
    call AppendBaptismIDCondition

    test eax, eax
    jz BuildIDConditionsFailed

    ; Reverend: father_Id
    call ReadBaptismSearchReverend

    lea rcx, SearchColumnReverend
    mov edx, dword ptr [BaptismSearchReverendID]
    call AppendBaptismIDCondition
    test eax, eax
    jz BuildIDConditionsFailed

    ; Mother village: moth_from
    call ReadBaptismSearchMother

    lea rcx, SearchColumnMotherVillage
    mov edx, dword ptr [BaptismSearchMotherID]
    call AppendBaptismIDCondition
    test eax, eax
    jz BuildIDConditionsFailed

    ; Godfather village: par_from
    call ReadBaptismSearchParain

    lea rcx, SearchColumnParainVillage
    mov edx, dword ptr [BaptismSearchParainID]
    call AppendBaptismIDCondition
    test eax, eax
    jz BuildIDConditionsFailed

    ; Godmother village: mar_from
    call ReadBaptismSearchMarain

    lea rcx, SearchColumnMarainVillage
    mov edx, dword ptr [BaptismSearchMarainID]
    call AppendBaptismIDCondition
    test eax, eax
    jz BuildIDConditionsFailed

    ; Baptism village: bapt_vill
    call ReadBaptismSearchBaptismVillage

    lea rcx, SearchColumnBaptVillage
    mov edx, dword ptr [BaptismSearchBaptismVillageID]
    call AppendBaptismIDCondition
    test eax, eax
    jz BuildIDConditionsFailed

    ; Parish village: par_vill
    call ReadBaptismSearchParishVillage

    lea rcx, SearchColumnParishVillage
    mov edx, dword ptr [BaptismSearchParishVillageID]
    call AppendBaptismIDCondition
    test eax, eax
    jz BuildIDConditionsFailed
    ; Birthday village: birth_vill (verify actual SQL column name)
    call ReadBaptismSearchBirthday

    lea rcx, SearchColumnBirthday
    mov edx, dword ptr [BaptismSearchBirthdayID]
    call AppendBaptismIDCondition

    test eax, eax
    jz BuildIDConditionsFailed

    ; Reverend village: fath_vill
    call ReadBaptismSearchReverendVillage

    lea rcx, SearchColumnReverendVillage
    mov edx, dword ptr [BaptismSearchReverendVillageID]
    call AppendBaptismIDCondition
    test eax, eax
    jz BuildIDConditionsFailed

    mov eax, 1
    jmp BuildIDConditionsFinished

BuildIDConditionsFailed:
    xor eax, eax

BuildIDConditionsFinished:
    add rsp, 28h
    ret

BuildBaptismSearchIDConditions ENDP
;This procedure uses your existing SearchAndID, SearchEqual, 
;AppendBaptismSearchString, and IntegerToASCII
AppendBaptismIDCondition PROC FRAME

    ; RCX = SQL column address
    ; EDX = selected ID
    ; EDX = -1 means no filter

    push rbx
    .pushreg rbx
    push rsi
    .pushreg rsi

    sub rsp, 28h
    .allocstack 28h
    .endprolog

    mov rbx, rcx
    mov esi, edx

    ; No selection?
    cmp esi, -1
    je AppendIDSuccess

    ; A concrete ID filter is present.
    mov dword ptr [BaptismSearchActive], 1

    ; Append AND
    lea rcx, SearchAndID
    call AppendBaptismSearchString
    test eax, eax
    jz AppendIDFailed

    ; Append column name
    mov rcx, rbx
    call AppendBaptismSearchString
    test eax, eax
    jz AppendIDFailed

    ; Append =
    lea rcx, SearchEqual
    call AppendBaptismSearchString
    test eax, eax
    jz AppendIDFailed

    ; Convert ID to ASCII
    mov ecx, esi
    call IntegerToASCII

    ; RAX = address of converted number
    mov rcx, rax
    call AppendBaptismSearchString
    test eax, eax
    jz AppendIDFailed

AppendIDSuccess:
    mov eax, 1
    jmp AppendIDFinished

AppendIDFailed:
    xor eax, eax

AppendIDFinished:
    add rsp, 28h
    pop rsi
    pop rbx
    ret

AppendBaptismIDCondition ENDP
; ============================================================
; CreateLabel(HWND parent, PCWSTR text, int x, int y,
;             int width, int height, UINT id, UINT visualAlignment)
; Public Windows x64 function; usable without the macro as well.
; Pixel coordinates follow the parent's coordinate system (RTL: X from right).
; Width/height describe the control rectangle, NOT the font size.
; Valid parent on the calling UI thread; valid NUL-terminated UTF-16 text.
; The control uses the default font. The parent owns its lifetime.
; ============================================================
CreateLabel PROC FRAME
    sub rsp, 152
    .allocstack 152
    .endprolog
    ; 0..95 outgoing CreateWindowExW arguments; 96..143 local values.
    ; Incoming arguments 5..8: original RSP+40,+48,+56,+64 => +192..216.
    mov qword ptr [rsp+96], rcx
    mov qword ptr [rsp+104], rdx
    mov dword ptr [rsp+112], r8d
    mov dword ptr [rsp+116], r9d
    test rdx, rdx
    jz LabelBadParameter
    cmp dword ptr [rsp+192], 0
    jle LabelBadParameter
    cmp dword ptr [rsp+200], 0
    jle LabelBadParameter
    cmp dword ptr [rsp+216], LABEL_ALIGN_RIGHT
    ja LabelBadParameter

    call IsWindow
    test eax, eax
    jz LabelBadParent

    mov rcx, qword ptr [rsp+96]
    mov edx, GWL_EXSTYLE
    call GetWindowLongPtrW
    ; The child inherits WS_EX_LAYOUTRTL unless parent blocks inheritance.
    ; WS_EX_NOINHERITLAYOUT = 00100000h.
    mov r10d, eax
    mov eax, dword ptr [rsp+216]
    xor r11d, r11d
    test r10d, WS_EX_LAYOUTRTL
    jz LabelAlignmentReady
    test r10d, 00100000h
    jnz LabelAlignmentReady
    mov r11d, WS_EX_RTLREADING
    cmp eax, LABEL_ALIGN_CENTER
    je LabelAlignmentReady
    xor eax, 2                  ; mirrored LEFT <-> RIGHT; CENTER unchanged
LabelAlignmentReady:
    or eax, SS_CENTERIMAGE
    or eax, WS_CHILD OR WS_VISIBLE
    mov dword ptr [rsp+120], eax
    mov dword ptr [rsp+124], r11d

    mov rcx, qword ptr [rsp+96]
    mov edx, GWLP_HINSTANCE
    call GetWindowLongPtrW
    mov qword ptr [rsp+80], rax

    mov eax, dword ptr [rsp+112]
    mov qword ptr [rsp+32], rax
    mov eax, dword ptr [rsp+116]
    mov qword ptr [rsp+40], rax
    mov eax, dword ptr [rsp+192]
    mov qword ptr [rsp+48], rax
    mov eax, dword ptr [rsp+200]
    mov qword ptr [rsp+56], rax
    mov rax, qword ptr [rsp+96]
    mov qword ptr [rsp+64], rax
    mov eax, dword ptr [rsp+208]
    mov qword ptr [rsp+72], rax
    mov qword ptr [rsp+88], 0
    mov ecx, dword ptr [rsp+124]
    lea rdx, StaticClassNameW
    mov r8, qword ptr [rsp+104]
    mov r9d, dword ptr [rsp+120]
    call CreateWindowExW
    ; Return HWND and preserve the failing API's LastError without any call.
    jmp LabelReturn

LabelBadParent:
    mov ecx, ERROR_INVALID_WINDOW_HANDLE
    jmp LabelSetError
LabelBadParameter:
    mov ecx, ERROR_INVALID_PARAMETER
LabelSetError:
    call SetLastError
    xor eax, eax
LabelReturn:
    add rsp, 152
    ret
CreateLabel ENDP
;this section for texbox
CreateTextBox PROC FRAME

    sub rsp, 152
    .allocstack 152
    .endprolog

    mov qword ptr [rsp+96], rcx
    mov qword ptr [rsp+104], rdx
    mov dword ptr [rsp+112], r8d
    mov dword ptr [rsp+116], r9d

    ; Validate dimensions
    cmp dword ptr [rsp+192], 0
    jle TextBoxBadParameter

    cmp dword ptr [rsp+200], 0
    jle TextBoxBadParameter

    ; Keep additional EDIT styles (for example ES_MULTILINE).
    ; The low two bits contain the text alignment.
    mov eax, dword ptr [rsp+216]
    mov r10d, eax
    and r10d, NOT 3
    mov dword ptr [rsp+128], r10d

    and eax, 3
    cmp eax, ES_RIGHT
    ja TextBoxBadParameter
    mov dword ptr [rsp+132], eax

    ; Validate parent window
    mov rcx, qword ptr [rsp+96]
    call IsWindow

    test eax, eax
    jz TextBoxBadParent

    ; Get parent extended style
    mov rcx, qword ptr [rsp+96]
    mov edx, GWL_EXSTYLE
    call GetWindowLongPtrW

    mov r10d, eax

    ; Get requested alignment (additional EDIT styles are stored separately)
    mov eax, dword ptr [rsp+132]

    xor r11d, r11d

    ; Check RTL layout
    test r10d, WS_EX_LAYOUTRTL
    jz TextBoxAlignmentReady

    test r10d, WS_EX_NOINHERITLAYOUT
    jnz TextBoxAlignmentReady

    ; Enable RTL reading
    mov r11d, WS_EX_RTLREADING

    ; Mirror LEFT and RIGHT alignment
    cmp eax, ES_CENTER
    je TextBoxAlignmentReady

    xor eax, 2

TextBoxAlignmentReady:

    ; Add EDIT control styles and preserve caller-supplied EDIT styles.
    ; ES_AUTOHSCROLL is not combined with ES_MULTILINE.
    or eax, dword ptr [rsp+128]
    or eax, WS_CHILD OR WS_VISIBLE OR WS_TABSTOP OR WS_BORDER

    test dword ptr [rsp+128], ES_MULTILINE
    jnz TextBoxStoreStyle
    or eax, ES_AUTOHSCROLL

TextBoxStoreStyle:
    mov dword ptr [rsp+120], eax

    ; Add 3D border and RTL reading style
    or r11d, WS_EX_CLIENTEDGE

    mov dword ptr [rsp+124], r11d

    ; Get parent instance handle
    mov rcx, qword ptr [rsp+96]
    mov edx, GWLP_HINSTANCE
    call GetWindowLongPtrW

    mov qword ptr [rsp+80], rax

    ; X position
    mov eax, dword ptr [rsp+112]
    mov qword ptr [rsp+32], rax

    ; Y position
    mov eax, dword ptr [rsp+116]
    mov qword ptr [rsp+40], rax

    ; Width
    mov eax, dword ptr [rsp+192]
    mov qword ptr [rsp+48], rax

    ; Height
    mov eax, dword ptr [rsp+200]
    mov qword ptr [rsp+56], rax

    ; Parent HWND
    mov rax, qword ptr [rsp+96]
    mov qword ptr [rsp+64], rax

    ; Control ID
    mov eax, dword ptr [rsp+208]
    mov qword ptr [rsp+72], rax

    ; No additional creation parameter
    mov qword ptr [rsp+88], 0

    ; Create EDIT control
    mov ecx, dword ptr [rsp+124]
    lea rdx, EditClassNameW
    mov r8, qword ptr [rsp+104]
    mov r9d, dword ptr [rsp+120]

    call CreateWindowExW

    jmp TextBoxReturn

TextBoxBadParameter:
    xor eax, eax
    jmp TextBoxReturn

TextBoxBadParent:
    xor eax, eax

TextBoxReturn:
    add rsp, 152
    ret

CreateTextBox ENDP
; =========================================
; TextToInteger
; RCX = Address of text buffer
; EAX = Converted integer
; =========================================
IntegerToASCII PROC FRAME

    push rbx
    .pushreg rbx
    push rdi
    .pushreg rdi

    sub rsp, 28h
    .allocstack 28h
    .endprolog

    lea rdi, BaptismSearchNumberBuffer
    add rdi, 30
    mov byte ptr [rdi], 0

    mov eax, ecx
    xor ebx, ebx

    test eax, eax
    jns IntegerPositive

    neg eax
    mov ebx, 1

IntegerPositive:

    mov ecx, 10

IntegerConvertLoop:
    xor edx, edx
    div ecx
    add dl, '0'
    dec rdi
    mov byte ptr [rdi], dl
    test eax, eax
    jnz IntegerConvertLoop

    test ebx, ebx
    jz IntegerConvertFinished

    dec rdi
    mov byte ptr [rdi], '-'

IntegerConvertFinished:
    mov rax, rdi

    add rsp, 28h
    pop rdi
    pop rbx
    ret

IntegerToASCII ENDP
;=================================
TextToInteger PROC pText:QWORD

    xor eax, eax

TextToIntegerLoop:
    movzx edx, BYTE PTR [rcx]

    test edx, edx
    jz TextToIntegerDone

    sub edx, '0'

    cmp edx, 9
    ja TextToIntegerDone

    imul eax, eax, 10
    add eax, edx

    inc rcx
    jmp TextToIntegerLoop

TextToIntegerDone:
    ret

TextToInteger ENDP
; ============================================================
; WINDOW PROCEDURE
; ============================================================
BaptismWndProc PROC FRAME
    sub rsp, 40
    .allocstack 40
    .endprolog

; =========================================
; WM_COMMAND - Handle button clicks
; =========================================
    
    cmp edx, WM_COMMAND

    jne CheckNCDestroy
    ; Extract notification code
    mov eax, r8d
    shr eax, 16
    cmp eax, 0
    jne BaptismDefaultMessage

    ; Extract control ID
    mov eax, r8d
    and eax, 0FFFFh

    ; Navigation buttons share one SQL fetch/render procedure.
    cmp eax, ID_NEXT_BUTTON
    je NextButtonClicked
    cmp eax, ID_PREVIOUS_BUTTON
    je PreviousButtonClicked
    cmp eax, ID_FIRST_BUTTON
    je FirstButtonClicked
    cmp eax, ID_LAST_BUTTON
    je LastButtonClicked

    ; Check Update button
    cmp eax, ID_UPDATE_BUTTON
    je UpdateButtonClicked
    
    ; Check Find button
    cmp eax, ID_FIND_BUTTON
    je FindButtonClicked

    ; Check Exit button
    cmp eax, ID_EXIT_BUTTON
    je ExitButtonClicked
    
    ; Check Clear button
    cmp eax, ID_CLEAR_BUTTON
    je ClearButtonClicked

    ; Check Print button
    cmp eax, ID_PRINT_BUTTON
    je PrintButtonClicked

    jmp BaptismDefaultMessage

TestNextButton:
    nop
    jmp BaptismDefaultMessage
; =========================================
; UPDATE BUTTON CLICKED
; =========================================    
UpdateButtonClicked:

    call BaptismUpdateRecord

    test eax, eax
    jz UpdateButton_Done

    ; Validation passed
    ; We will add the database update here later

UpdateButton_Done:
    xor eax, eax
    jmp MessageHandled
; =========================================
; FIND BUTTON CLICKED
; =========================================
FindButtonClicked:
    call DbEnsureConnected

    test eax, eax
    jz FindConnectionFailed
    ; Check BN_CLICKED notification
    mov eax, r8d
    shr eax, 16
    test eax, eax
    jne BaptismDefaultMessage
    
FindConnectionFailed:
    ; Execute multi-field Find
    mov rcx, qword ptr [hBaptismWnd]
    mov edx, NAV_FIND
    call NavigateBaptismRecord

    test eax, eax
    jz FindQueryFailed

    jmp FindButtonFinished

FindQueryFailed:
    ; No matching record or database error
    ; You can display an error message here

FindButtonFinished:
    xor eax, eax
    add rsp, 40
    ret
    
; ============================================================
; NAVIGATION BUTTONS (reuse existing 40-byte shadow space)
; 0=FIRST, 1=NEXT, 2=PREVIOUS, 3=LAST
; ============================================================
NextButtonClicked:
    mov edx, 1
    jmp NavigateSelected

PreviousButtonClicked:
    mov edx, 2
    jmp NavigateSelected

FirstButtonClicked:
    xor edx, edx
    jmp NavigateSelected

LastButtonClicked:
    mov edx, 3
    jmp NavigateSelected
    

NavigateSelected:
    mov rcx, qword ptr [hBaptismWnd]
    call NavigateBaptismRecord

    ; MessageHandled performs the stack cleanup.
    xor eax, eax
    jmp MessageHandled
; =========================================
; PRINT BUTTON CLICKED
; =========================================
PrintButtonClicked:

    ; Open or activate Etat Civil window
    mov rcx, qword ptr [hBaptismWnd]
    call EtatCivilWindow

    ; Check window creation
    test rax, rax
    jz PrintButtonDone

    ; =====================================
    ; TRANSFER REGISTER
    ; =====================================
    mov rcx, qword ptr [hBaptismRegister]
    lea rdx, EtatRegisterBuffer
    mov r8d, 32
    call GetWindowTextW

    mov rcx, qword ptr [hEtatCivilRegister]
    lea rdx, EtatRegisterBuffer
    call SetWindowTextW

    ; =====================================
    ; TRANSFER PAGE
    ; =====================================
    mov rcx, qword ptr [hBaptismPage]
    lea rdx, EtatPageBuffer
    mov r8d, 32
    call GetWindowTextW

    mov rcx, qword ptr [hEtatCivilPage]
    lea rdx, EtatPageBuffer
    call SetWindowTextW

    ; =====================================
    ; TRANSFER NUMBER
    ; =====================================
    mov rcx, qword ptr [hBaptismNbre]
    lea rdx, EtatNumberBuffer
    mov r8d, 32
    call GetWindowTextW

    mov rcx, qword ptr [hEtatCivilNumber]
    lea rdx, EtatNumberBuffer
    call SetWindowTextW

PrintButtonDone:
    xor eax, eax
    jmp MessageHandled
; =========================================
; EXIT BUTTON CLICKED
; =========================================
ExitButtonClicked:
    ; Ensure we have the correct child window handle
    mov rcx, qword ptr [hBaptismWnd]
    test rcx, rcx
    jz WrongWindowHandle

    ; If this is a Modeless Window / Dialog:
    call DestroyWindow

    ; NOTE: If this is a Modal Dialog (created via DialogBoxParam), 
    ; comment out 'call DestroyWindow' above and use EndDialog instead:
    ; xor edx, edx          ; nResult = 0
    ; call EndDialog

    xor eax, eax
    add rsp, 40
    ret

WrongWindowHandle:
    jmp BaptismDefaultMessage
; ============================================================
; CLEAR BUTTON CLICKED
; ============================================================
ClearButtonClicked:

    ; Verify BN_CLICKED notification
    mov eax, r8d
    shr eax, 16
    test eax, eax
    jne BaptismDefaultMessage

    call ClearBaptismScreen

    ; WM_COMMAND handled
    xor eax, eax
    add rsp, 40
    ret
; =========================================
; WM_NCDESTROY
; =========================================

CheckNCDestroy:
    cmp edx, WM_NCDESTROY
    jne BaptismDefaultMessage

    cmp rcx, qword ptr [hBaptismWnd]
    jne BaptismDefaultMessage

    mov qword ptr [hBaptismWnd], 0
    cmp dword ptr [BaptismMenuTracked], 0
    je BaptismDefaultMessage
    mov dword ptr [BaptismMenuTracked], 0
    ; Call the default handler first, then notify the main menu while
    ; preserving the WndProc result in the local stack slot.
    call DefWindowProcW
    mov dword ptr [rsp+20h], eax
    call MainMenuWindowClosed
    mov eax, dword ptr [rsp+20h]
    add rsp, 40
    ret

    ; =========================================
    ; DEFAULT MESSAGE PROCESSING
    ; =========================================
BaptismDefaultMessage:

    call DefWindowProcW

    add rsp, 40
    ret
MessageHandled:
    ; Clean up your shadow space / stack space ONCE here at the very end
    add rsp, 40       ; Match whatever stack allocation you did at the start of the proc
    ret               ; Returns safely back to Windows
BaptismWndProc ENDP
;========================================
; Clear all Baptism controls
;========================================
ClearBaptismScreen PROC FRAME

    sub rsp, 28h
    .allocstack 28h
    .endprolog

    ; Clear all EDIT controls
    mov rcx, qword ptr [hBaptismWnd]
    call ClearChildWindow

    ; Clear ComboBox selections
    CLEAR_COMBO hVillageParishCombo
    CLEAR_COMBO hBaptismReverendCombo
    CLEAR_COMBO hReverendVilleCombo
    CLEAR_COMBO hBaptismBaptVilleCombo
    CLEAR_COMBO hBaptismFatherCombo
    CLEAR_COMBO hBaptismMotherCombo
    CLEAR_COMBO hBaptismBirthdayCombo
    CLEAR_COMBO hBaptismParainCombo
    CLEAR_COMBO hBaptismMarainCombo

    ; Clear labels
    CLEAR_LABEL hBaptismTotalRecords
    CLEAR_LABEL hBaptismLabel2
    CLEAR_LABEL hBaptismCurrentPosition

    ; Reset internal values
    mov dword ptr [BaptismRegisterValue], 0
    mov dword ptr [BaptismPageValue], 0

    ; CLEAR GENDER RADIO BUTTONS
    ; Uncheck Male
    mov rcx, qword ptr [hRadioMale]
    mov edx, BM_SETCHECK
    mov r8d, BST_UNCHECKED
    xor r9d, r9d
    call SendMessageW

    ; Uncheck Female
    mov rcx, qword ptr [hRadioFemale]
    mov edx, BM_SETCHECK
    mov r8d, BST_UNCHECKED
    xor r9d, r9d
    call SendMessageW
    ; Return focus to Register textbox
    mov rcx, qword ptr [hBaptismRegister]
    call SetChildInitialFocus

    add rsp, 28h
    ret

ClearBaptismScreen ENDP

; ============================================================
; PUBLIC ENTRY POINT
; ============================================================
baptism_data_entry PROC FRAME

    push rbx
    .pushreg rbx
    ; Entry RSP=8 mod 16; after PUSH it is aligned.
    ; 32 bytes home + 64 bytes extra arguments + 16 bytes locals.
    sub rsp, 112
    .allocstack 112
    .endprolog

    mov rbx, rcx                 ; preserve supplied owner across API calls
    mov dword ptr [BaptismLastError], 0
    mov qword ptr [BaptismLastErrorStage], 0

    ; Reuse the existing modeless window instead of creating duplicates.
    mov rcx, [hBaptismWnd]
    call IsWindow
    test eax, eax
    jz PrepareBaptism
    mov rcx, [hBaptismWnd]
    call IsIconic
    mov edx, SW_SHOWNORMAL
    test eax, eax
    jz ShowExistingBaptism
    mov edx, SW_RESTORE
ShowExistingBaptism:
    mov rcx, [hBaptismWnd]
    call ShowWindow
    mov rcx, [hBaptismWnd]
    call SetForegroundWindow
    jmp BaptismSuccess

PrepareBaptism:
    mov qword ptr [hBaptismWnd], 0
    call ResetBaptismNavigation

    xor ecx, ecx
    call GetModuleHandleW
    test rax, rax
    jz ModuleFailed
    mov [hInstance], rax

    cmp dword ptr [classRegistered], 1
    je CreateBaptismWindow

    ; WNDCLASSEXW: native x64 offsets, total size 80 bytes.
    lea r10, wc
    xor eax, eax
    mov ecx, 10
ClearBaptismClass:
    mov qword ptr [r10], rax
    add r10, 8
    loop ClearBaptismClass

    mov dword ptr [wc+0], 80
    mov dword ptr [wc+4], 3       ; CS_HREDRAW | CS_VREDRAW
    lea rax, BaptismWndProc
    mov qword ptr [wc+8], rax
    mov rax, [hInstance]
    mov qword ptr [wc+24], rax
    lea rax, BaptismClassName
    mov qword ptr [wc+64], rax
    ; cbClsExtra, cbWndExtra and lpszMenuName remain zero.

    xor ecx, ecx
    mov edx, IDI_APPLICATION
    call LoadIconW
    test rax, rax
    jz IconFailed
    mov qword ptr [wc+32], rax
    mov qword ptr [wc+72], rax

    xor ecx, ecx
    mov edx, IDC_ARROW
    call LoadCursorW
    test rax, rax
    jz CursorFailed
    mov qword ptr [wc+40], rax

    mov ecx, WINDOW_BG_COLOR
    call CreateSolidBrush
    test rax, rax
    jz BrushFailed
    mov [hBackgroundBrush], rax
    mov qword ptr [wc+48], rax

    lea rcx, wc
    call RegisterClassExW
    test ax, ax
    jz RegistrationFailed
    mov dword ptr [classRegistered], 1
    ; Windows owns this class brush after registration. The class stays
    ; registered for this executable's lifetime, including after close.

; ============================================================
; CREATE BAPTISM WINDOW
; ============================================================
CreateBaptismWindow:
    ; Position
    mov qword ptr [rsp+32], 150
    mov qword ptr [rsp+40], 50

    ; Window dimensions
    mov qword ptr [rsp+48], WINDOW_WIDTH
    mov qword ptr [rsp+56], WINDOW_HEIGHT

    ; Owner window
    mov qword ptr [rsp+64], rbx

    ; No menu
    mov qword ptr [rsp+72], 0

    ; Application instance
    mov rax, [hInstance]
    mov qword ptr [rsp+80], rax

    ; Additional parameters
    mov qword ptr [rsp+88], 0

    ; Window properties
    mov ecx, WS_EX_LAYOUTRTL OR WS_EX_CLIENTEDGE
    lea rdx, BaptismClassName
    lea r8, BaptismWindowTitle
    mov r9d, WS_OVERLAPPED OR WS_CAPTION OR WS_SYSMENU OR WS_MINIMIZEBOX

    ; Create the actual Baptism window
    call CreateWindowExW

    ; Verify creation
    test rax, rax
    jz WindowFailed

    ; Save Baptism HWND
    mov [hBaptismWnd], rax

    ; ============================================================
    ;                               CREATE LABELS
    ; ============================================================
    ; Edit this call to change the label; text stays in strings.json.
    ;             parent        text         X  Y  W   H   ID                visual alignment
    ;========================================================================================
    CREATE_LABEL hBaptismWnd, BaptismLabel1, 9, 9, 50, 20, BAPTSIMLABEL1_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed
    CREATE_LABEL hBaptismWnd, BaptismLabel2, 230, 10, 50, 22, BAPTSIMLABEL2_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed
    CREATE_LABEL hBaptismWnd, BaptismLabel3, 9, 50, 62, 22, BAPTSIMLABEL3_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed
    CREATE_LABEL hBaptismWnd, BaptismLabel4, 320, 50, 60, 20, BAPTSIMLABEL4_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed
    CREATE_LABEL hBaptismWnd, BaptismLabel5, 620, 50, 60, 20, BAPTSIMLABEL5_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed
    CREATE_LABEL hBaptismWnd, BaptismLabel6, 9, 79, 62, 22, BAPTSIMLABEL6_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed
    CREATE_LABEL hBaptismWnd, BaptismLabel7, 320, 79, 94, 20, BAPTSIMLABEL7_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed
    CREATE_LABEL hBaptismWnd, BaptismLabel8, 620, 79, 60, 22, BAPTSIMLABEL8_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed
    CREATE_LABEL hBaptismWnd, BaptismLabel9, 9, 116, 64, 20, BAPTSIMLABEL9_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed
    CREATE_LABEL hBaptismWnd, BaptismLabel10, 224, 116, 60, 20, BAPTSIMLABEL10_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed
    CREATE_LABEL hBaptismWnd, BaptismLabel11, 428, 116, 60, 20, BAPTSIMLABEL11_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed
    CREATE_LABEL hBaptismWnd, BaptismLabel12, 632, 116, 60, 20, BAPTSIMLABEL12_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed
    CREATE_LABEL hBaptismWnd, BaptismLabel13, 9, 150, 60, 20, BAPTSIMLABEL13_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed
    CREATE_LABEL hBaptismWnd, BaptismLabel14, 224, 150, 100, 20, BAPTSIMLABEL14_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed
    CREATE_LABEL hBaptismWnd, BaptismLabel15, 516, 186, 30, 22, BAPTSIMLABEL15_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed
    CREATE_LABEL hBaptismWnd, BaptismLabel16, 516, 212, 30, 22, BAPTSIMLABEL16_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed
    CREATE_LABEL hBaptismWnd, BaptismLabel17, 9, 245, 100, 22, BAPTSIMLABEL17_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed
    CREATE_LABEL hBaptismWnd, BaptismLabel18, 548, 245, 70, 22, BAPTSIMLABEL18_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed
    CREATE_LABEL hBaptismWnd, BaptismLabel19, 650, 245, 50, 22, BAPTSIMLABEL19_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed
    CREATE_LABEL hBaptismWnd, BaptismLabel20, 731, 245, 50, 22, BAPTSIMLABEL20_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed
    CREATE_LABEL hBaptismWnd, BaptismLabel21, 9, 282, 50, 22, BAPTSIMLABEL21_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed
    CREATE_LABEL hBaptismWnd, BaptismLabel22, 9, 310, 50, 22, BAPTSIMLABEL22_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed
    CREATE_LABEL hBaptismWnd, BaptismLabel23, 516, 283, 30, 22, BAPTSIMLABEL23_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed
    CREATE_LABEL hBaptismWnd, BaptismLabel24, 516, 311, 30, 22, BAPTSIMLABEL24_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed
    CREATE_LABEL hBaptismWnd, BaptismLabel25, 9, 348, 100, 22, BAPTSIMLABEL25_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed
    CREATE_LABEL hBaptismWnd, BaptismLabel26, 142, 348, 30, 22, BAPTSIMLABEL26_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed
    CREATE_LABEL hBaptismWnd, BaptismLabel27, 205, 348, 30, 22, BAPTSIMLABEL27_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed   
    CREATE_LABEL hBaptismWnd, BaptismLabel28, 320, 348, 100, 22, BAPTSIMLABEL28_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed   
    CREATE_LABEL hBaptismWnd, BaptismLabel29, 451, 348, 30, 22, BAPTSIMLABEL29_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed  
    CREATE_LABEL hBaptismWnd, BaptismLabel30, 512, 348, 30, 22, BAPTSIMLABEL30_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed  
    CREATE_LABEL hBaptismWnd, BaptismLabel31, 9, 390, 60, 22, BAPTSIMLABEL31_ID, LABEL_ALIGN_RIGHT
    test rax, rax
    jz LabelFailed                   
    ; ============================================================
    ;                               CREATE TEXTBOXES
    ; ============================================================
    ;textbox paroisse رعية
    CREATE_TEXTBOX hBaptismWnd, hBaptismParoisseName, 60, 8, 150, 22, BAPTISM_PAROISSENAME_ID, ES_RIGHT OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismParoisseName, rax
    ;textbox extra father name الصفة
    CREATE_TEXTBOX hBaptismWnd, hBaptismExtraFather, 361, 49, 200, 22, BAPTISM_EXTRAFATHER_ID, ES_RIGHT OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismExtraFather, rax
    ;textbox father church خادم الرعية
    CREATE_TEXTBOX hBaptismWnd, hBaptismFatherChurch, 681, 49, 200, 22, BAPTISM_FATHERCHURCH_ID, ES_RIGHT OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismFatherChurch, rax
    ;textbox baptem church كنيسة العماد
    CREATE_TEXTBOX hBaptismWnd, hBaptismBaptChurch, 415, 78, 165, 22, BAPTISM_BAPTCHURCH_ID, ES_RIGHT OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismBaptChurch, rax
    ;textbox baptem registre رقم السجل
    CREATE_TEXTBOX hBaptismWnd, hBaptismRegister, 73, 115, 85, 22, BAPTISM_REGISTER_ID, ES_CENTER OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismRegister, rax
    ;textbox baptem page رقم الصفحة
    CREATE_TEXTBOX hBaptismWnd, hBaptismPage, 279, 115, 85, 22, BAPTISM_PAGE_ID, ES_CENTER OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismPage, rax
    ;textbox baptem number العدد
    CREATE_TEXTBOX hBaptismWnd, hBaptismNbre, 478, 115, 85, 22, BAPTISM_NBRE_ID, ES_CENTER OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismNbre, rax
    ;textbox baptism annee   السنة
    CREATE_TEXTBOX hBaptismWnd, hBaptismYear, 678, 115, 85, 22, BAPTISM_YEAR_ID, ES_CENTER OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismYear, rax
    ;textbox first name اسم المعمد
    CREATE_TEXTBOX hBaptismWnd, hBaptismFirstName, 69, 149, 125, 22, BAPTISM_FIRSTNAME_ID, ES_RIGHT OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismFirstName, rax
    ;textbox baptism name  الاسم في العماد
    CREATE_TEXTBOX hBaptismWnd, hBaptismBaptName, 325, 149, 125, 22, BAPTISM_BAPTNAME_ID, ES_RIGHT OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismBaptName, rax
    ;textbox nom du pere  إسم الاب
    CREATE_TEXTBOX hBaptismWnd, hBaptismTextName, 60, 185, 150, 22, BAPTISM_TEXTNAME_ID, ES_RIGHT OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismTextName, rax
    ;textbox middle du pere إسم والد الاب
    CREATE_TEXTBOX hBaptismWnd, hBaptismTextMiddle, 212, 185, 150, 22, BAPTISM_TEXTMIDDLE_ID, ES_RIGHT OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismTextMiddle, rax
    ;textbox last name du pere إسم شهرة الاب
    CREATE_TEXTBOX hBaptismWnd, hBaptismTextLast, 365, 185, 150, 22, BAPTISM_TEXTLAST_ID, ES_RIGHT OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismTextLast, rax
    ;textbox father caza
    CREATE_TEXTBOX hBaptismWnd, hBaptismTextFatherCaza, 764, 185, 150, 25, BAPTISM_TEXTFATHERCAZA_ID, ES_CENTER OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismTextFatherCaza, rax
    ;textbox first name de la mere إسم الام
    CREATE_TEXTBOX hBaptismWnd, hBaptismTextMName, 60, 211, 150, 22, BAPTISM_TEXTMNAME_ID, ES_RIGHT OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismTextMName, rax
    ;textbox middle name de la mere  إسم والد الام
    CREATE_TEXTBOX hBaptismWnd, hBaptismTextMMiddle, 212, 211, 150, 22, BAPTISM_TEXTMMIDDLE_ID, ES_RIGHT OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismTextMMiddle, rax
    ;textbox last name de la mere  إسم شهرة الام
    CREATE_TEXTBOX hBaptismWnd, hBaptismTextMLast, 365, 211, 150, 22, BAPTISM_TEXTMLAST_ID, ES_RIGHT OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismTextMLast, rax
    ;textbox mother caza
    CREATE_TEXTBOX hBaptismWnd, hBaptismTextMotherCaza, 764, 211, 150, 25, BAPTISM_TEXTMOTHERCAZA_ID, ES_CENTER OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismTextMotherCaza, rax
    ;textbox birth caza
    CREATE_TEXTBOX hBaptismWnd, hBaptismTextBirthCaza, 327, 245, 150, 25, BAPTISM_TEXTBIRTHCAZA_ID, ES_CENTER OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismTextBirthCaza, rax
    ;textbox birth day يوم الولادة
    CREATE_TEXTBOX hBaptismWnd, hBaptismTextBirthDay, 618, 244, 30, 24, BAPTISM_TEXTBIRTHDAY_ID, ES_CENTER OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismTextBirthDay, rax
    ;textbox birth month  شهر الولادة
    CREATE_TEXTBOX hBaptismWnd, hBaptismTextBirthMonth, 700, 244, 30, 24, BAPTISM_TEXTBIRTHMONTH_ID, ES_CENTER OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismTextBirthMonth, rax
    ;textbox birth year  سنة الولادة
    CREATE_TEXTBOX hBaptismWnd, hBaptismTextBirthYear, 782, 244, 50, 24, BAPTISM_TEXTBIRTHYEAR_ID, ES_CENTER OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismTextBirthYear, rax
    ;textbox first name marin إسم العراب 
    CREATE_TEXTBOX hBaptismWnd, hBaptismTextParName, 60, 282, 150, 22, BAPTISM_TEXTPARNAME_ID, ES_RIGHT OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismTextParName, rax
    ;textbox middle name marin إسم والد العراب
    CREATE_TEXTBOX hBaptismWnd, hBaptismTextParMiddle, 212, 282, 150, 22, BAPTISM_TEXTPARMIDDLE_ID, ES_RIGHT OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismTextParMiddle, rax
    ;textbox last name marin شهرة العراب
    CREATE_TEXTBOX hBaptismWnd, hBaptismTextParLast, 365, 282, 150, 22, BAPTISM_TEXTPARLAST_ID, ES_RIGHT OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismTextParLast, rax
    ;textbox first name marin العرابة 
    CREATE_TEXTBOX hBaptismWnd, hBaptismTextMarName, 60, 310, 150, 22, BAPTISM_TEXTMARNAME_ID, ES_RIGHT OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismTextMarName, rax
    ;textbox middle name marin العرابة
    CREATE_TEXTBOX hBaptismWnd, hBaptismTextMarMiddle, 212, 310, 150, 22, BAPTISM_TEXTMARMIDDLE_ID, ES_RIGHT OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismTextMarMiddle, rax
    ;textbox last name marin العرابة
    CREATE_TEXTBOX hBaptismWnd, hBaptismTextMarLast, 365, 310, 150, 22, BAPTISM_TEXTMARLAST_ID, ES_RIGHT OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismTextMarLast, rax
    ;textbox Parain caza
    CREATE_TEXTBOX hBaptismWnd, hBaptismTextParainCaza, 764, 282, 150, 25, BAPTISM_TEXTPARAINCAZA_ID, ES_CENTER OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismTextParainCaza, rax
    ;textbox Marain caza
    CREATE_TEXTBOX hBaptismWnd, hBaptismTextMarainCaza, 764, 310, 150, 25, BAPTISM_TEXTMARAINCAZA_ID, ES_CENTER OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismTextMarainCaza, rax
    ;textbox baptism day  تاريخ يوم الولادة
    CREATE_TEXTBOX hBaptismWnd, hBaptismTextBaptDay, 109, 347, 30, 24, BAPTISM_TEXTBAPTDAY_ID, ES_CENTER OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismTextBaptDay, rax
    ;textbox baptism  month  تاريخ شهر الولادة
    CREATE_TEXTBOX hBaptismWnd, hBaptismTextBaptMonth, 173, 347, 30, 24, BAPTISM_TEXTBAPTMONTH_ID, ES_CENTER OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismTextBaptMonth, rax
    ;textbox baptism year  تاريخ سنة الولادة
    CREATE_TEXTBOX hBaptismWnd, hBaptismTextBaptYear, 236, 347, 50, 24, BAPTISM_TEXTBAPTYEAR_ID, ES_CENTER OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismTextBaptYear, rax
    ;textbox Confirmation day  تاريخ يوم التثبيت
    CREATE_TEXTBOX hBaptismWnd, hBaptismTextConfDay, 420, 347, 30, 24, BAPTISM_TEXTCONFDAY_ID, ES_CENTER OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismTextConfDay, rax
    ;textbox Confirmation  month تاريخ شهر التثبيت
    CREATE_TEXTBOX hBaptismWnd, hBaptismTextConfMonth, 481, 347, 30, 24, BAPTISM_TEXTCONFMONTH_ID, ES_CENTER OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismTextConfMonth, rax
    ;textbox Confirmation year تاريخ سنة التثبيت
    CREATE_TEXTBOX hBaptismWnd, hBaptismTextConfYear, 543, 347, 50, 24, BAPTISM_TEXTCONFYEAR_ID, ES_CENTER OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismTextConfYear, rax
    ;textbox Notes
    CREATE_TEXTBOX hBaptismWnd, hBaptismTextNotes, 69, 389, 900, 24, BAPTISM_TEXTNOTES_ID, ES_RIGHT OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismTextNotes, rax
    ;textbox entry and modify date
    CREATE_TEXTBOX hBaptismWnd, hBaptismTextModifyDate, 250, 438, 500, 24, BAPTISM_TEXTMODIFYDATE_ID, ES_CENTER OR WS_TABSTOP
    test rax, rax
    jz TextBoxFailed
    mov hBaptismTextModifyDate, rax
    ;===========================================================================
    ;                               Create buttons                             =
    ;===========================================================================
    CREATE_BUTTON hBaptismWnd, ExitButtonText, 40, 550, 80, 28, ID_EXIT_BUTTON
    CREATE_BUTTON hBaptismWnd, ClearButtonText, 150, 550, 80, 28, ID_CLEAR_BUTTON
    ;===========================================================================
    CREATE_BUTTON hBaptismWnd, LastButtonText, 387, 555, 38, 22, ID_LAST_BUTTON
    CREATE_BUTTON hBaptismWnd, NextButtonText, 423, 555, 38, 22, ID_NEXT_BUTTON
    ; COUNTER FIX: use EDIT controls, same as the proven DEBUG field.
    ; Preserve original IDs, positions, and exported HWND variables.
    ; Total count (5011), original rectangle X=461 Y=555 W=50 H=22.
    CREATE_TEXTBOX hBaptismWnd, hBaptismTotalRecords, 461, 555, 50, 22, DATA_NBRE_3_ID, ES_CENTER
    test rax, rax
    jz TextBoxFailed
    ; Keep the literal 'Of' separator as its original STATIC label.
    CREATE_LABEL hBaptismWnd, Data_Nbre_2, 515, 555, 30, 22, DATA_NBRE_2_ID, LABEL_ALIGN_CENTER
    mov qword ptr [hBaptismLabel2], rax
    test rax, rax
    jz LabelFailed
    ; Current position (5009), original rectangle X=550 Y=555 W=50 H=22.
    CREATE_TEXTBOX hBaptismWnd, hBaptismCurrentPosition, 550, 555, 50, 22, DATA_NBRE_1_ID, ES_CENTER
    test rax, rax
    jz TextBoxFailed
    CREATE_BUTTON hBaptismWnd, PreviousButtonText, 600, 555, 38, 22, ID_PREVIOUS_BUTTON
    CREATE_BUTTON hBaptismWnd, FirstButtonText, 638, 555, 38, 22, ID_FIRST_BUTTON
    ;===========================================================================
    CREATE_BUTTON hBaptismWnd, FindButtonText, 750, 500, 80, 28, ID_FIND_BUTTON
    CREATE_BUTTON hBaptismWnd, UpdateButtonText, 870, 500, 80, 28, ID_UPDATE_BUTTON
    CREATE_BUTTON hBaptismWnd, PrintButtonText, 810, 550, 80, 28, ID_PRINT_BUTTON

; =========================================
; Create Male / Female Radio Buttons
; =========================================

    CREATE_RADIOBUTTON hBaptismWnd, RadioMaleText, 9, 185, 50, 22, RADIO_MALE_ID

    test rax, rax
    jz RadioFailed

    mov qword ptr [hRadioMale], rax


    CREATE_RADIOBUTTON hBaptismWnd, RadioFemaleText, 9, 211, 50, 22, RADIO_FEMALE_ID

    test rax, rax
    jz RadioFailed

    mov qword ptr [hRadioFemale], rax

; ============================================================
; CREATE COMBOBOXES
; ============================================================
; Parish Village COMBOBOXE1
; ============================================================
    CREATE_COMBOLIST hBaptismWnd, 281, 9, 200, 22, Cmb_Parish_Ville_ID

    test rax, rax
    jz WindowFailed

    ;mov hVillageParishCombo, rax
    ; Save the correct ComboBox HWND
    mov qword ptr [hVillageParishCombo], rax
    ; ComboBox
    mov rcx, [hVillageParishCombo]
    ; SQL table
    lea rdx, VillageTable
    ; SQL ID column
    lea r8, ColumnIdVillage
    ; Visible name column
    lea r9, ColumnNameVillage
    call LoadComboByTableAndColumns

    ; Check loading result
    cmp eax, -1
    je ComboLoadFailed

; Reverend COMBOBOX2
;===================
    CREATE_COMBOLIST hBaptismWnd, 71, 49, 217, 22, Cmb_Reverend_ID

    test rax, rax
    jz WindowFailed

    mov hBaptismReverendCombo, rax
    ; Save the correct ComboBox HWND
    mov qword ptr [hReverendCombo], rax
    ; ComboBox
    mov rcx, [hReverendCombo]
    ; SQL table
    lea rdx, ReverendTable
    ; SQL ID column
    lea r8, ColumnIdReverend
    ; Visible name column
    lea r9, ColumnNameReverend
    call LoadComboByTableAndColumns

    ; Check loading result
    cmp eax, -1
    je ComboLoadFailed

;Reverend Ville COMBOBOX3
;========================
    CREATE_COMBOLIST hBaptismWnd, 70, 78, 217, 22, Cmb_Reverend_Ville_ID

    test rax, rax
    jz WindowFailed
    mov hReverendVilleCombo, rax
    ; Save the correct ComboBox HWND
    mov qword ptr [hReverendVilleCombo], rax
    ; ComboBox
    mov rcx, [hReverendVilleCombo]
    ; SQL table
    lea rdx, VillageTable
    ; SQL ID column
    lea r8, ColumnIdVillage
    ; Visible name column
    lea r9, ColumnNameVillage
    call LoadComboByTableAndColumns

    ; Check loading result
    cmp eax, -1
    je ComboLoadFailed

;Baptism ville COMBOBOX4
;========================
    CREATE_COMBOLIST hBaptismWnd, 681, 78, 217, 22, Cmb_Baptism_Ville_ID

    test rax, rax
    jz WindowFailed
    mov hBaptismBaptVilleCombo, rax
    ; Save the correct ComboBox HWND
    mov qword ptr [hBaptismBaptVilleCombo], rax
    ; ComboBox
    mov rcx, [hBaptismBaptVilleCombo]
    ; SQL table
    lea rdx, VillageTable
    ; SQL ID column
    lea r8, ColumnIdVillage
    ; Visible name column
    lea r9, ColumnNameVillage
    call LoadComboByTableAndColumns

    ; Check loading result
    cmp eax, -1
    je ComboLoadFailed

;Father from village COMBOBOX5
;=============================
    CREATE_COMBOLIST hBaptismWnd, 547, 185, 217, 22, Cmb_Baptism_Father_ID

    test rax, rax
    jz WindowFailed
    mov hBaptismFatherCombo, rax
    ; Save the correct ComboBox HWND
    mov qword ptr [hBaptismFatherCombo], rax
    ; ComboBox
    mov rcx, [hBaptismFatherCombo]
    ; SQL table
    lea rdx, VillageTable
    ; SQL ID column
    lea r8, ColumnIdVillage
    ; Visible name column
    lea r9, ColumnNameVillage
    call LoadComboByTableAndColumns

    ; Check loading result
    cmp eax, -1
    je ComboLoadFailed    

;Mother from village COMBOBOX6
;==============================
    CREATE_COMBOLIST hBaptismWnd, 547, 212, 217, 22, Cmb_Baptism_Mother_ID

    test rax, rax
    jz WindowFailed
    mov hBaptismMotherCombo, rax
    ; Save the correct ComboBox HWND
    mov qword ptr [hBaptismMotherCombo], rax
    ; ComboBox
    mov rcx, [hBaptismMotherCombo]
    ; SQL table
    lea rdx, VillageTable
    ; SQL ID column
    lea r8, ColumnIdVillage
    ; Visible name column
    lea r9, ColumnNameVillage
    call LoadComboByTableAndColumns

    ; Check loading result
    cmp eax, -1
    je ComboLoadFailed    

;Birth village COMBOBOX7
;=======================
    CREATE_COMBOLIST hBaptismWnd, 110, 245, 217, 22, Cmb_Baptism_Birthday_ID

    test rax, rax
    jz WindowFailed
    mov hBaptismBirthdayCombo, rax
    ; Save the correct ComboBox HWND
    mov qword ptr [hBaptismBirthdayCombo], rax
    ; ComboBox
    mov rcx, [hBaptismBirthdayCombo]
    ; SQL table
    lea rdx, VillageTable
    ; SQL ID column
    lea r8, ColumnIdVillage
    ; Visible name column
    lea r9, ColumnNameVillage
    call LoadComboByTableAndColumns

    ; Check loading result
    cmp eax, -1
    je ComboLoadFailed   

;village7 COMBOBOX7 Parain from
;==============================
    CREATE_COMBOLIST hBaptismWnd, 547, 283, 217, 22, Cmb_Baptism_Parain_ID

    test rax, rax
    jz WindowFailed
    mov hBaptismParainCombo, rax
    ; Save the correct ComboBox HWND
    mov qword ptr [hBaptismParainCombo], rax
    ; ComboBox
    mov rcx, [hBaptismParainCombo]
    ; SQL table
    lea rdx, VillageTable
    ; SQL ID column
    lea r8, ColumnIdVillage
    ; Visible name column
    lea r9, ColumnNameVillage
    call LoadComboByTableAndColumns

    ; Check loading result
    cmp eax, -1
    je ComboLoadFailed  

;village8 COMBOBOX8 Marain from
;==============================
    CREATE_COMBOLIST hBaptismWnd, 547, 310, 217, 22, Cmb_Baptism_Marain_ID

    test rax, rax
    jz WindowFailed
    mov hBaptismMarainCombo, rax
    ; Save the correct ComboBox HWND
    mov qword ptr [hBaptismMarainCombo], rax
    ; ComboBox
    mov rcx, [hBaptismMarainCombo]
    ; SQL table
    lea rdx, VillageTable
    ; SQL ID column
    lea r8, ColumnIdVillage
    ; Visible name column
    lea r9, ColumnNameVillage
    call LoadComboByTableAndColumns

    ; Check loading result
    cmp eax, -1
    je ComboLoadFailed 
;============================================================
;    after cretion of all combos
;============================================================
    jmp ComboLoadDone
;============================================================
ComboLoadFailed:
    ; SQL loading failed
    ; Keep the ComboBox visible

ComboLoadDone:
    ; Continue creating/showing the form

    ;============================================
    ; Create label background brush (light gray)
    ;============================================
    mov ecx, 00F0F0F0h
    call CreateSolidBrush
    mov hLabelBrush, rax
    ; Display Baptism window
    mov rcx, [hBaptismWnd]
    mov edx, SW_SHOWNORMAL
    call ShowWindow

    ; Disable X button
    mov rcx, [hBaptismWnd]
    ;disable X
    call DisableChildClose
    mov rcx, [hBaptismWnd]
    call UpdateWindow
    ; Give keyboard focus to Name
    mov rcx, [hBaptismParoisseName]
    call SetChildInitialFocus
    ; ShowWindow returns the PREVIOUS visibility, not a success BOOL.
    ; UpdateWindow may return zero if no update region exists.

BaptismSuccess:
    cmp dword ptr [BaptismMenuTracked], 0
    jne BaptismAlreadyTracked
    mov dword ptr [BaptismMenuTracked], 1
    call MainMenuWindowOpened
BaptismAlreadyTracked:
    mov rax, [hBaptismWnd]
    jmp BaptismReturn

    
; ============================================================
; PRECISE FAILURE CAPTURE
; Only MOV/LEA/JMP occur between the failing API and GetLastError.
; rsp+96 is the stage pointer, rsp+104 is the saved error DWORD.
; Both are outside the callee's home area and all 12 API arguments.
; ============================================================
ModuleFailed:
    lea rax, StageModule
    jmp CaptureBaptismError
IconFailed:
    lea rax, StageIcon
    jmp CaptureBaptismError
CursorFailed:
    lea rax, StageCursor
    jmp CaptureBaptismError
BrushFailed:
    lea rax, StageBrush
    jmp CaptureBaptismError
RegistrationFailed:
    ; Do not silently accept 1410 for a class we did not register here:
    ; it might have a different procedure or belong to another module.
    lea rax, StageRegister
    jmp CaptureBaptismError
WindowFailed:
    lea rax, StageWindow
    jmp CaptureBaptismError
LabelFailed:
    lea rax, StageLabel
TextBoxFailed:
    lea rax, StageTextBox
RadioFailed:
    lea rax, StageRadio
    jmp CaptureBaptismError
CaptureBaptismError:
    mov qword ptr [rsp+96], rax
    call GetLastError
    mov dword ptr [rsp+104], eax
    mov dword ptr [BaptismLastError], eax
    mov rax, qword ptr [rsp+96]
    mov [BaptismLastErrorStage], rax

    ; If a control failed, destroy the incomplete Baptism window.
    ; Preserve the original error despite cleanup APIs and callbacks.
    mov rcx, [hBaptismWnd]
    test rcx, rcx
    jz CleanupUnregisteredBrush
    call DestroyWindow
    mov qword ptr [hBaptismWnd], 0

CleanupUnregisteredBrush:
    cmp dword ptr [classRegistered], 0
    jne ReportBaptismError
    mov rcx, [hBackgroundBrush]
    test rcx, rcx
    jz ReportBaptismError
    call DeleteObject
    mov qword ptr [hBackgroundBrush], 0

ReportBaptismError:
IF BAPTISM_SHOW_ERROR_DETAILS
    lea rcx, ErrorBuffer
    lea rdx, ErrorFormat
    mov r8, qword ptr [rsp+96]
    mov r9d, dword ptr [rsp+104]
    call wsprintfA
    mov rcx, rbx
    lea rdx, ErrorBuffer
    lea r8, ErrorTitle
    mov r9d, 10h
    call MessageBoxA
ENDIF

    ; MenuStrip immediately reads GetLastError after a NULL return.
    mov ecx, dword ptr [rsp+104]
    call SetLastError
    xor eax, eax

BaptismReturn:
    add rsp, 112
    pop rbx
    ret

baptism_data_entry ENDP

END
