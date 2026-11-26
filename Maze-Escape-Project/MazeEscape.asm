INCLUDE Irvine32.inc

MAZE_WIDTH        = 39
MAZE_HEIGHT        = 15
MAZE_SIZE     = MAZE_WIDTH * MAZE_HEIGHT
MAZE_SCREEN_COLUMN        = 5
MAZE_SCREEN_ROW        = 4
MESSAGE_SCREEN_ROW       = MAZE_SCREEN_ROW + MAZE_HEIGHT + 1

TOTAL_LEVELS     = 3
MAX_ENEMIES_PER_LEVEL   = 3
STARTING_LIVES   = 3
TIME_BONUS_SECONDS    = 300

TOP_SCORE_COUNT       = 5
MAX_NAME_LENGTH       = 15
NAME_SLOT_SIZE        = MAX_NAME_LENGTH + 1
TOP_NAMES_BYTES       = TOP_SCORE_COUNT * NAME_SLOT_SIZE
TOP_SCORES_BYTES      = TOP_SCORE_COUNT * 4

VK_ESCAPE     = 1Bh
VK_LEFT       = 25h
VK_UP         = 26h
VK_RIGHT      = 27h
VK_DOWN       = 28h
VK_A          = 41h
VK_D          = 44h
VK_S          = 53h
VK_W          = 57h

.data
currentLevel          BYTE   1
livesLeft          BYTE   STARTING_LIVES
moveCount          DWORD  0
finalScore          DWORD  0
playerName            BYTE   NAME_SLOT_SIZE DUP(0)
defaultPlayerName     BYTE   "Player",0
topNames              BYTE   TOP_NAMES_BYTES DUP(0)
topScores             DWORD  TOP_SCORE_COUNT DUP(0)
scoreFileHandle       DWORD  0
scoreFileName         BYTE   "topscores.dat",0
levelsCompleted  DWORD  0
timeBonusPoints      DWORD  0
playerWon        BYTE   0
exitProgramFlag       BYTE   0

gameStartTimeMs      DWORD  0
secondsPlayed    DWORD  0
lastDisplayedSeconds      DWORD  0FFFFFFFFh
lastEnemyMoveTimeMs  DWORD  0
enemyMoveDelayMs  DWORD  400
wallColor   DWORD  blue

playerRow           DWORD  1
playerColumn           DWORD  1
playerStartRow       DWORD  1
playerStartColumn       DWORD  1

enemyCount     DWORD  0
enemyRow       DWORD  MAX_ENEMIES_PER_LEVEL DUP(0)
enemyColumn       DWORD  MAX_ENEMIES_PER_LEVEL DUP(0)
enemyStartRow  DWORD  MAX_ENEMIES_PER_LEVEL DUP(0)
enemyStartColumn  DWORD  MAX_ENEMIES_PER_LEVEL DUP(0)

moveRowStep           SDWORD 0
moveColumnStep           SDWORD 0

enemyRowStepTable         SDWORD -1, 1, 0, 0
enemyColumnStepTable         SDWORD  0, 0,-1, 1

wallColorByLevel   DWORD  blue, magenta, cyan
enemyDelayByLevel  DWORD  450, 380, 300

currentMaze           BYTE   MAZE_SIZE DUP(0)

allMazesData       LABEL BYTE
               BYTE "#######################################"
               BYTE "#P#         # #           #       #   #"
               BYTE "# ### ##### # # ####### ### # ### ###X#"
               BYTE "# #   #     #   #   #   #       #   # #"
               BYTE "# # ### ####### # # # ### ##### ### # #"
               BYTE "# #   #           # #       #   # #   #"
               BYTE "# ### ############# # ##### # ### ### #"
               BYTE "#     #     #       # #     # #       #"
               BYTE "####### # ### ##### # #####X# ##### ###"
               BYTE "#     # #     #             #     #   #"
               BYTE "# # ### ####### ########### ##### ### #"
               BYTE "# #   # #     #   #   #         #   # #"
               BYTE "# ### # # ### ##### # ##### ######  # #"
               BYTE "#   #     #         #               #E#"
               BYTE "#######################################"
               BYTE "#######################################"
               BYTE "#P      #   #             #           #"
               BYTE "## #### # # ##### # # # #   ### #######"
               BYTE "#     #   #     #   #   #     # #     #"
               BYTE "# ############# ##### ### ### ### ##  #"
               BYTE "#         #X  #   #   # #   #     #   #"
               BYTE "# ##### ### # ### # ### ### # ##### # #"
               BYTE "# #   #   # #   # # # #     # #     # #"
               BYTE "# # # ### # ### # # # # ## #### ### # #"
               BYTE "#       # #   # #   #   #     # #     #"
               BYTE "### ### # # # # ##### ##### # # #X### #"
               BYTE "# #     #   #   #     #   # # #     # #"
               BYTE "# ##### ##  # ### ## ## # # # # ### # #"
               BYTE "# X         #           #   #       #E#"
               BYTE "#######################################"
               BYTE "#######################################"
               BYTE "#P    #   #           #   #   #     # #"
               BYTE "##### # # # ##### # # # # # # # # # # #"
               BYTE "#     # #       # #   # #   # # # #   #"
               BYTE "# # ### ####### # # # # ### # #   ### #"
               BYTE "# #     #       #   #   #   # # #   # #"
               BYTE "#   ###   ####### ### # #   # ### # # #"
               BYTE "# # # # #   #             # #       # #"
               BYTE "# #   # ### # # ### # ###  X###### ## #"
               BYTE "#     # #     #X  # #         #       #"
               BYTE "# #####   ##### # # ####### # ### #####"
               BYTE "#   # X #       # # #     # #   #   # #"
               BYTE "### # ### ##  #   ### # # ##### # #   #"
               BYTE "#     #       #       #         #    E#"
               BYTE "#######################################"

titleBannerLine1   BYTE "+==========================================+",0
titleBannerLine2   BYTE "|            M A Z E   E S C A P E         |",0
titleBannerLine3   BYTE "|     A Console Maze and Dodge Game        |",0
titleBannerLine4   BYTE "+==========================================+",0
projectTitleText   BYTE "            FAST NUCES PROJECT              ",0
member1Text        BYTE "         MEMBER 1: KHUNAIS BAIG             ",0
member2Text        BYTE "         MEMBER 2: YASH RAJ                 ",0

menuOptionStartGame    BYTE "   1.  Start Game",0
menuOptionInstructions    BYTE "   2.  Instructions",0
menuOptionHighScore    BYTE "   3.  Top 5 High Scores",0
menuOptionExit    BYTE "   4.  Exit",0
menuPrompt   BYTE "   Enter your choice (1-4): ",0
menuInvalidChoiceText   BYTE "   Invalid choice! Please press 1, 2, 3 or 4.",0

instructionsHeader   BYTE "================  INSTRUCTIONS  ================",0
controlsTitle     BYTE " CONTROLS",0
controlUpText     BYTE "   W / Up Arrow    : move up",0
controlDownText     BYTE "   S / Down Arrow  : move down",0
controlLeftText     BYTE "   A / Left Arrow  : move left",0
controlRightText     BYTE "   D / Right Arrow : move right",0
controlEscText     BYTE "   ESC             : quit to main menu",0
symbolsTitle     BYTE " SYMBOLS",0
symbolPlayer   BYTE "   @  ",0
symbolPlayerText  BYTE "You (the player)",0
symbolEnemy   BYTE "   X  ",0
symbolEnemyText  BYTE "Enemy - touching it costs one life",0
symbolExit   BYTE "   E  ",0
symbolExitText  BYTE "Exit  - reach it to finish the level",0
symbolWall   BYTE "   ",0DBh,"  ",0
symbolWallText  BYTE "Wall  - you and the enemies cannot pass",0
scoringTitle     BYTE " SCORING",0
scoringFormulaText     BYTE "   Score = (Levels Cleared x 100) + (Lives Left x 50) + Time Bonus",0
scoringTimeBonusText    BYTE "   Time Bonus = 300 - seconds played (only when you win)",0
scoringLivesText    BYTE "   You have 3 lives. Clear all 3 levels to win!",0

highScoreHeader    BYTE "==================  TOP 5 SCORES  ==================",0
scoreTableHeaderText  BYTE "Rank   Name              Score",0
emptySlotText      BYTE "-----",0
namePromptText     BYTE "   Enter your name (max 15 characters): ",0

hudLevelLabel  BYTE "Level: ",0
hudLivesLabel     BYTE "/3    Lives: ",0
hudMovesLabel  BYTE "   Moves: ",0
hudTimeLabel   BYTE "   Time: ",0
hudSecondsSuffix    BYTE "s     ",0
hudHelpText   BYTE "Move: W A S D / Arrows     ESC: Menu",0
gameTitleText  BYTE "MAZE ESCAPE",0

messageHitByEnemy    BYTE "OUCH! An enemy caught you! Back to the start...        ",0
messageLevelComplete  BYTE "LEVEL COMPLETE!  Get ready for the next maze...         ",0
messageBlankLine  BYTE "                                                        ",0

resultWinText    BYTE "*****  YOU ESCAPED!  YOU WIN!  *****",0
resultGameOverText   BYTE "*****     GAME  OVER     *****",0
resultLevelsLabel    BYTE "   Levels cleared : ",0
resultLivesLabel  BYTE "   Lives left     : ",0
resultMovesLabel  BYTE "   Total moves    : ",0
resultTimeLabel   BYTE "   Time played    : ",0
resultSecondsSuffix   BYTE " seconds",0
resultBonusLabel  BYTE "   Time bonus     : ",0
resultScoreLabel  BYTE "   FINAL SCORE    : ",0
resultPlayerLabel  BYTE "   Player         : ",0
resultRankStartText  BYTE "   *** TOP 5! You are ranked #",0
resultRankEndText    BYTE " ***",0
resultPromptText    BYTE "   Press M for the main menu, any other key to exit...",0

.code
main PROC
    call Randomize
    call LoadTopScores
    call MainMenu
    call Clrscr
    mov  eax, lightGray + (black * 16)
    call SetTextColor
    exit
main ENDP

DisplayTitle PROC USES eax edx
    mov  eax, yellow + (black * 16)
    call SetTextColor
    mov  dh, 2
    mov  dl, 15
    call Gotoxy
    mov  edx, OFFSET titleBannerLine1
    call WriteString
    mov  dh, 3
    mov  dl, 15
    call Gotoxy
    mov  edx, OFFSET titleBannerLine2
    call WriteString
    mov  dh, 4
    mov  dl, 15
    call Gotoxy
    mov  edx, OFFSET titleBannerLine3
    call WriteString
    mov  dh, 5
    mov  dl, 15
    call Gotoxy
    mov  edx, OFFSET titleBannerLine4
    call WriteString

    mov  eax, lightCyan + (black * 16)
    call SetTextColor
    mov  dh, 6
    mov  dl, 15
    call Gotoxy
    mov  edx, OFFSET projectTitleText
    call WriteString
    mov  eax, white + (black * 16)
    call SetTextColor
    mov  dh, 7
    mov  dl, 15
    call Gotoxy
    mov  edx, OFFSET member1Text
    call WriteString
    mov  dh, 8
    mov  dl, 15
    call Gotoxy
    mov  edx, OFFSET member2Text
    call WriteString
    ret
DisplayTitle ENDP

MainMenu PROC USES eax edx
showMenuAgain:
    call Clrscr
    call DisplayTitle

    mov  eax, white + (black * 16)
    call SetTextColor
    mov  dh, 11
    mov  dl, 15
    call Gotoxy
    mov  edx, OFFSET menuOptionStartGame
    call WriteString
    mov  dh, 13
    mov  dl, 15
    call Gotoxy
    mov  edx, OFFSET menuOptionInstructions
    call WriteString
    mov  dh, 15
    mov  dl, 15
    call Gotoxy
    mov  edx, OFFSET menuOptionHighScore
    call WriteString
    mov  dh, 17
    mov  dl, 15
    call Gotoxy
    mov  edx, OFFSET menuOptionExit
    call WriteString

    mov  eax, lightGreen + (black * 16)
    call SetTextColor
    mov  dh, 20
    mov  dl, 15
    call Gotoxy
    mov  edx, OFFSET menuPrompt
    call WriteString

    call ReadChar
    cmp  al, '1'
    je   chooseStartGame
    cmp  al, '2'
    je   chooseInstructions
    cmp  al, '3'
    je   chooseHighScore
    cmp  al, '4'
    je   chooseExit

    mov  eax, lightRed + (black * 16)
    call SetTextColor
    mov  dh, 22
    mov  dl, 15
    call Gotoxy
    mov  edx, OFFSET menuInvalidChoiceText
    call WriteString
    mov  eax, 1000
    call Delay
    jmp  showMenuAgain

chooseStartGame:
    call PlayGame
    cmp  exitProgramFlag, 1
    jne  showMenuAgain
    jmp  leaveMenu
chooseInstructions:
    call ShowInstructions
    jmp  showMenuAgain
chooseHighScore:
    call ShowHighScore
    jmp  showMenuAgain
chooseExit:
    mov  exitProgramFlag, 1
leaveMenu:
    ret
MainMenu ENDP

ShowInstructions PROC USES eax edx
    call Clrscr
    mov  eax, yellow + (black * 16)
    call SetTextColor
    mov  edx, OFFSET instructionsHeader
    call WriteString
    call Crlf
    call Crlf

    mov  eax, lightCyan + (black * 16)
    call SetTextColor
    mov  edx, OFFSET controlsTitle
    call WriteString
    call Crlf
    mov  eax, white + (black * 16)
    call SetTextColor
    mov  edx, OFFSET controlUpText
    call WriteString
    call Crlf
    mov  edx, OFFSET controlDownText
    call WriteString
    call Crlf
    mov  edx, OFFSET controlLeftText
    call WriteString
    call Crlf
    mov  edx, OFFSET controlRightText
    call WriteString
    call Crlf
    mov  edx, OFFSET controlEscText
    call WriteString
    call Crlf
    call Crlf

    mov  eax, lightCyan + (black * 16)
    call SetTextColor
    mov  edx, OFFSET symbolsTitle
    call WriteString
    call Crlf

    mov  eax, yellow + (black * 16)
    call SetTextColor
    mov  edx, OFFSET symbolPlayer
    call WriteString
    mov  eax, white + (black * 16)
    call SetTextColor
    mov  edx, OFFSET symbolPlayerText
    call WriteString
    call Crlf

    mov  eax, lightRed + (black * 16)
    call SetTextColor
    mov  edx, OFFSET symbolEnemy
    call WriteString
    mov  eax, white + (black * 16)
    call SetTextColor
    mov  edx, OFFSET symbolEnemyText
    call WriteString
    call Crlf

    mov  eax, lightGreen + (green * 16)
    call SetTextColor
    mov  edx, OFFSET symbolExit
    call WriteString
    mov  eax, white + (black * 16)
    call SetTextColor
    mov  edx, OFFSET symbolExitText
    call WriteString
    call Crlf

    mov  eax, blue + (black * 16)
    call SetTextColor
    mov  edx, OFFSET symbolWall
    call WriteString
    mov  eax, white + (black * 16)
    call SetTextColor
    mov  edx, OFFSET symbolWallText
    call WriteString
    call Crlf
    call Crlf

    mov  eax, lightCyan + (black * 16)
    call SetTextColor
    mov  edx, OFFSET scoringTitle
    call WriteString
    call Crlf
    mov  eax, white + (black * 16)
    call SetTextColor
    mov  edx, OFFSET scoringFormulaText
    call WriteString
    call Crlf
    mov  edx, OFFSET scoringTimeBonusText
    call WriteString
    call Crlf
    mov  edx, OFFSET scoringLivesText
    call WriteString
    call Crlf
    call Crlf

    mov  eax, lightGreen + (black * 16)
    call SetTextColor
    call WaitMsg
    ret
ShowInstructions ENDP

ShowHighScore PROC USES eax ebx edx esi
    call Clrscr
    mov  eax, yellow + (black * 16)
    call SetTextColor
    mov  edx, OFFSET highScoreHeader
    call WriteString

    mov  eax, lightCyan + (black * 16)
    call SetTextColor
    mov  dh, 3
    mov  dl, 8
    call Gotoxy
    mov  edx, OFFSET scoreTableHeaderText
    call WriteString

    mov  esi, 0
showScoreLoop:
    cmp  esi, TOP_SCORE_COUNT
    jae  showScoreFinished
    mov  eax, white + (black * 16)
    call SetTextColor
    mov  ebx, esi
    add  ebx, 5
    mov  dh, bl
    mov  dl, 8
    call Gotoxy
    mov  eax, esi
    inc  eax
    call WriteDec
    mov  al, '.'
    call WriteChar
    cmp  topScores[esi*4], 0
    je   emptyScoreSlot
    mov  dh, bl
    mov  dl, 15
    call Gotoxy
    imul eax, esi, NAME_SLOT_SIZE
    lea  edx, topNames[eax]
    call WriteString
    mov  dh, bl
    mov  dl, 33
    call Gotoxy
    mov  eax, topScores[esi*4]
    call WriteDec
    jmp  nextScoreSlot
emptyScoreSlot:
    mov  dh, bl
    mov  dl, 15
    call Gotoxy
    mov  edx, OFFSET emptySlotText
    call WriteString
nextScoreSlot:
    inc  esi
    jmp  showScoreLoop
showScoreFinished:
    mov  dh, 12
    mov  dl, 0
    call Gotoxy
    mov  eax, lightGreen + (black * 16)
    call SetTextColor
    call WaitMsg
    ret
ShowHighScore ENDP

AskPlayerName PROC USES eax ecx edx esi edi
    call Clrscr
    call DisplayTitle
    mov  eax, white + (black * 16)
    call SetTextColor
    mov  dh, 11
    mov  dl, 15
    call Gotoxy
    mov  edx, OFFSET namePromptText
    call WriteString
    mov  eax, lightGreen + (black * 16)
    call SetTextColor
    mov  edx, OFFSET playerName
    mov  ecx, MAX_NAME_LENGTH
    call ReadString
    cmp  eax, 0
    jne  nameWasEntered
    mov  esi, OFFSET defaultPlayerName
    mov  edi, OFFSET playerName
    mov  ecx, LENGTHOF defaultPlayerName
    cld
    rep  movsb
nameWasEntered:
    ret
AskPlayerName ENDP

ClearTopScores PROC USES eax ecx edi
    cld
    xor  eax, eax
    mov  edi, OFFSET topNames
    mov  ecx, TOP_NAMES_BYTES
    rep  stosb
    mov  edi, OFFSET topScores
    mov  ecx, TOP_SCORE_COUNT
    rep  stosd
    ret
ClearTopScores ENDP

LoadTopScores PROC USES eax ecx edx esi
    call ClearTopScores
    mov  edx, OFFSET scoreFileName
    call OpenInputFile
    cmp  eax, INVALID_HANDLE_VALUE
    je   loadScoresFinished
    mov  scoreFileHandle, eax

    mov  edx, OFFSET topNames
    mov  ecx, TOP_NAMES_BYTES
    call ReadFromFile
    jc   loadScoresBad
    cmp  eax, TOP_NAMES_BYTES
    jne  loadScoresBad

    mov  eax, scoreFileHandle
    mov  edx, OFFSET topScores
    mov  ecx, TOP_SCORES_BYTES
    call ReadFromFile
    jc   loadScoresBad
    cmp  eax, TOP_SCORES_BYTES
    jne  loadScoresBad

    mov  eax, scoreFileHandle
    call CloseFile

    mov  esi, 0
endNameLoop:
    cmp  esi, TOP_SCORE_COUNT
    jae  loadScoresFinished
    imul eax, esi, NAME_SLOT_SIZE
    mov  topNames[eax + NAME_SLOT_SIZE - 1], 0
    inc  esi
    jmp  endNameLoop

loadScoresBad:
    mov  eax, scoreFileHandle
    call CloseFile
    call ClearTopScores
loadScoresFinished:
    ret
LoadTopScores ENDP

SaveTopScores PROC USES eax ecx edx
    mov  edx, OFFSET scoreFileName
    call CreateOutputFile
    cmp  eax, INVALID_HANDLE_VALUE
    je   saveScoresFinished
    mov  scoreFileHandle, eax

    mov  edx, OFFSET topNames
    mov  ecx, TOP_NAMES_BYTES
    call WriteToFile

    mov  eax, scoreFileHandle
    mov  edx, OFFSET topScores
    mov  ecx, TOP_SCORES_BYTES
    call WriteToFile

    mov  eax, scoreFileHandle
    call CloseFile
saveScoresFinished:
    ret
SaveTopScores ENDP

InsertTopScore PROC USES ebx ecx edx esi edi
    cmp  finalScore, 0
    je   notInTopFive

    mov  ebx, 0
findPositionLoop:
    cmp  ebx, TOP_SCORE_COUNT
    jae  notInTopFive
    mov  eax, finalScore
    cmp  eax, topScores[ebx*4]
    ja   positionFound
    inc  ebx
    jmp  findPositionLoop

positionFound:
    mov  ecx, TOP_SCORE_COUNT - 1
shiftDownLoop:
    cmp  ecx, ebx
    jbe  storeNewScore
    mov  edx, ecx
    dec  edx
    mov  eax, topScores[edx*4]
    mov  topScores[ecx*4], eax
    imul eax, edx, NAME_SLOT_SIZE
    lea  esi, topNames[eax]
    imul eax, ecx, NAME_SLOT_SIZE
    lea  edi, topNames[eax]
    push ecx
    mov  ecx, NAME_SLOT_SIZE
    cld
    rep  movsb
    pop  ecx
    dec  ecx
    jmp  shiftDownLoop

storeNewScore:
    mov  eax, finalScore
    mov  topScores[ebx*4], eax
    imul eax, ebx, NAME_SLOT_SIZE
    lea  edi, topNames[eax]
    mov  esi, OFFSET playerName
    mov  ecx, NAME_SLOT_SIZE
    cld
    rep  movsb
    mov  eax, ebx
    inc  eax
    jmp  insertFinished

notInTopFive:
    mov  eax, 0
insertFinished:
    ret
InsertTopScore ENDP

PlayGame PROC USES eax ebx ecx edx
    call AskPlayerName
    mov  currentLevel, 1
    mov  livesLeft, STARTING_LIVES
    mov  moveCount, 0
    mov  finalScore, 0
    mov  levelsCompleted, 0
    mov  timeBonusPoints, 0
    mov  playerWon, 0
    mov  lastDisplayedSeconds, 0FFFFFFFFh
    call GetMseconds
    mov  gameStartTimeMs, eax
    call StartLevel

gameLoopStart:
    mov  eax, 35
    call Delay

    call ReadInput
    cmp  eax, 2
    je   gameAbandoned
    cmp  eax, 1
    jne  checkEnemyTimer
    call MovePlayer
    test eax, eax
    jz   checkEnemyTimer
    call CheckCollisionAndExit
    test eax, eax
    jnz  gameFinished

checkEnemyTimer:
    call GetMseconds
    sub  eax, lastEnemyMoveTimeMs
    cmp  eax, enemyMoveDelayMs
    jb   checkClockUpdate
    call GetMseconds
    mov  lastEnemyMoveTimeMs, eax
    call MoveEnemies
    call DrawEntities
    call CheckCollisionAndExit
    test eax, eax
    jnz  gameFinished

checkClockUpdate:
    call CalculateSecondsPlayed
    cmp  eax, lastDisplayedSeconds
    je   gameLoopStart
    call UpdateHUD
    jmp  gameLoopStart

gameFinished:
    call DisplayResults
gameAbandoned:
    ret
PlayGame ENDP

StartLevel PROC USES eax edx
    call Clrscr
    mov  eax, lightGray + (black * 16)
    call SetTextColor
    call LoadLevel
    call DrawMaze
    call DrawEntities
    mov  lastDisplayedSeconds, 0FFFFFFFFh
    call UpdateHUD

    mov  eax, gray + (black * 16)
    call SetTextColor
    mov  dh, MESSAGE_SCREEN_ROW + 2
    mov  dl, MAZE_SCREEN_COLUMN
    call Gotoxy
    mov  edx, OFFSET hudHelpText
    call WriteString

    call GetMseconds
    mov  lastEnemyMoveTimeMs, eax
    ret
StartLevel ENDP

LoadLevel PROC USES eax ebx ecx edx esi edi
    movzx eax, currentLevel
    dec  eax
    mov  ecx, MAZE_SIZE
    mul  ecx
    mov  esi, OFFSET allMazesData
    add  esi, eax
    mov  edi, OFFSET currentMaze
    mov  ecx, MAZE_SIZE
    cld
    rep  movsb

    movzx eax, currentLevel
    dec  eax
    mov  ebx, wallColorByLevel[eax*4]
    mov  wallColor, ebx
    mov  ebx, enemyDelayByLevel[eax*4]
    mov  enemyMoveDelayMs, ebx

    mov  enemyCount, 0
    mov  esi, 0
scanMazeLoop:
    cmp  esi, MAZE_SIZE
    jae  scanFinished
    mov  al, currentMaze[esi]
    cmp  al, 'P'
    je   foundPlayerStart
    cmp  al, 'X'
    je   foundEnemyStart
    jmp  scanNextCell

foundPlayerStart:
    mov  currentMaze[esi], ' '
    mov  eax, esi
    xor  edx, edx
    mov  ecx, MAZE_WIDTH
    div  ecx
    mov  playerRow, eax
    mov  playerColumn, edx
    mov  playerStartRow, eax
    mov  playerStartColumn, edx
    jmp  scanNextCell

foundEnemyStart:
    mov  currentMaze[esi], ' '
    mov  ebx, enemyCount
    cmp  ebx, MAX_ENEMIES_PER_LEVEL
    jae  scanNextCell
    mov  eax, esi
    xor  edx, edx
    mov  ecx, MAZE_WIDTH
    div  ecx
    mov  enemyRow[ebx*4], eax
    mov  enemyColumn[ebx*4], edx
    mov  enemyStartRow[ebx*4], eax
    mov  enemyStartColumn[ebx*4], edx
    inc  enemyCount

scanNextCell:
    inc  esi
    jmp  scanMazeLoop
scanFinished:
    ret
LoadLevel ENDP

GetMazeCell PROC USES ecx edx esi
    mov  ecx, MAZE_WIDTH
    mul  ecx
    add  eax, ebx
    mov  esi, eax
    mov  al, currentMaze[esi]
    ret
GetMazeCell ENDP

DrawMazeCell PROC USES eax ebx ecx edx
    mov  ecx, eax
    mov  edx, ebx
    call GetMazeCell
    mov  bl, al
    mov  dh, cl
    add  dh, MAZE_SCREEN_ROW
    add  dl, MAZE_SCREEN_COLUMN
    call Gotoxy

    cmp  bl, '#'
    je   cellIsWall
    cmp  bl, 'E'
    je   cellIsExit

    mov  eax, lightGray + (black * 16)
    call SetTextColor
    mov  al, ' '
    jmp  printCellCharacter
cellIsWall:
    mov  eax, wallColor
    call SetTextColor
    mov  al, 0DBh
    jmp  printCellCharacter
cellIsExit:
    mov  eax, lightGreen + (green * 16)
    call SetTextColor
    mov  al, 'E'
printCellCharacter:
    call WriteChar
    ret
DrawMazeCell ENDP

DrawMaze PROC USES eax ebx
    mov  eax, 0
drawMazeRowLoop:
    mov  ebx, 0
drawMazeColumnLoop:
    call DrawMazeCell
    inc  ebx
    cmp  ebx, MAZE_WIDTH
    jb   drawMazeColumnLoop
    inc  eax
    cmp  eax, MAZE_HEIGHT
    jb   drawMazeRowLoop
    ret
DrawMaze ENDP

DrawPlayer PROC USES eax edx
    mov  eax, yellow + (black * 16)
    call SetTextColor
    mov  dh, BYTE PTR playerRow
    add  dh, MAZE_SCREEN_ROW
    mov  dl, BYTE PTR playerColumn
    add  dl, MAZE_SCREEN_COLUMN
    call Gotoxy
    mov  al, '@'
    call WriteChar
    ret
DrawPlayer ENDP

DrawEnemies PROC USES eax edx esi
    mov  eax, white + (red * 16)
    call SetTextColor
    mov  esi, 0
drawEnemyLoop:
    cmp  esi, enemyCount
    jae  drawEnemiesFinished
    mov  dh, BYTE PTR enemyRow[esi*4]
    add  dh, MAZE_SCREEN_ROW
    mov  dl, BYTE PTR enemyColumn[esi*4]
    add  dl, MAZE_SCREEN_COLUMN
    call Gotoxy
    mov  al, 'X'
    call WriteChar
    inc  esi
    jmp  drawEnemyLoop
drawEnemiesFinished:
    ret
DrawEnemies ENDP

DrawEntities PROC
    call DrawEnemies
    call DrawPlayer
    ret
DrawEntities ENDP

CalculateSecondsPlayed PROC USES ecx edx
    call GetMseconds
    sub  eax, gameStartTimeMs
    xor  edx, edx
    mov  ecx, 1000
    div  ecx
    mov  secondsPlayed, eax
    ret
CalculateSecondsPlayed ENDP

UpdateHUD PROC USES eax ecx edx
    call CalculateSecondsPlayed
    mov  lastDisplayedSeconds, eax

    mov  eax, yellow + (black * 16)
    call SetTextColor
    mov  dh, 0
    mov  dl, MAZE_SCREEN_COLUMN
    call Gotoxy
    mov  edx, OFFSET gameTitleText
    call WriteString

    mov  dh, 2
    mov  dl, MAZE_SCREEN_COLUMN
    call Gotoxy
    mov  eax, lightCyan + (black * 16)
    call SetTextColor
    mov  edx, OFFSET hudLevelLabel
    call WriteString
    movzx eax, currentLevel
    call WriteDec
    mov  edx, OFFSET hudLivesLabel
    call WriteString

    mov  eax, lightRed + (black * 16)
    call SetTextColor
    movzx eax, livesLeft
    call WriteDec
    mov  al, ' '
    call WriteChar
    mov  ecx, 0
drawHeartLoop:
    movzx eax, livesLeft
    cmp  ecx, eax
    jb   heartIsFull
    mov  al, ' '
    jmp  printHeartOrBlank
heartIsFull:
    mov  al, '*'
printHeartOrBlank:
    call WriteChar
    inc  ecx
    cmp  ecx, STARTING_LIVES
    jb   drawHeartLoop

    mov  eax, lightCyan + (black * 16)
    call SetTextColor
    mov  edx, OFFSET hudMovesLabel
    call WriteString
    mov  eax, moveCount
    call WriteDec
    mov  edx, OFFSET hudTimeLabel
    call WriteString
    mov  eax, secondsPlayed
    call WriteDec
    mov  edx, OFFSET hudSecondsSuffix
    call WriteString
    ret
UpdateHUD ENDP

ShowMessage PROC USES edx
    call SetTextColor
    push edx
    mov  dh, MESSAGE_SCREEN_ROW
    mov  dl, MAZE_SCREEN_COLUMN
    call Gotoxy
    pop  edx
    call WriteString
    ret
ShowMessage ENDP

ClearMessage PROC USES eax edx
    mov  eax, lightGray + (black * 16)
    mov  edx, OFFSET messageBlankLine
    call ShowMessage
    ret
ClearMessage ENDP

ReadInput PROC
    call ReadKey
    jz   noUsableKey
    cmp  dx, VK_ESCAPE
    je   keyIsEscape
    cmp  dx, VK_UP
    je   keyMoveUp
    cmp  dx, VK_W
    je   keyMoveUp
    cmp  dx, VK_DOWN
    je   keyMoveDown
    cmp  dx, VK_S
    je   keyMoveDown
    cmp  dx, VK_LEFT
    je   keyMoveLeft
    cmp  dx, VK_A
    je   keyMoveLeft
    cmp  dx, VK_RIGHT
    je   keyMoveRight
    cmp  dx, VK_D
    je   keyMoveRight
    jmp  noUsableKey

keyMoveUp:
    mov  moveRowStep, -1
    mov  moveColumnStep, 0
    jmp  keyIsMovement
keyMoveDown:
    mov  moveRowStep, 1
    mov  moveColumnStep, 0
    jmp  keyIsMovement
keyMoveLeft:
    mov  moveRowStep, 0
    mov  moveColumnStep, -1
    jmp  keyIsMovement
keyMoveRight:
    mov  moveRowStep, 0
    mov  moveColumnStep, 1
keyIsMovement:
    mov  eax, 1
    ret
keyIsEscape:
    mov  eax, 2
    ret
noUsableKey:
    mov  eax, 0
    ret
ReadInput ENDP

MovePlayer PROC USES ebx ecx edx
    mov  eax, playerRow
    add  eax, moveRowStep
    mov  ebx, playerColumn
    add  ebx, moveColumnStep

    cmp  eax, MAZE_HEIGHT
    jae  moveBlockedByWall
    cmp  ebx, MAZE_WIDTH
    jae  moveBlockedByWall

    mov  ecx, eax
    mov  edx, ebx
    call GetMazeCell
    cmp  al, '#'
    je   moveBlockedByWall

    mov  eax, playerRow
    mov  ebx, playerColumn
    call DrawMazeCell
    mov  playerRow, ecx
    mov  playerColumn, edx
    inc  moveCount
    call DrawPlayer
    call UpdateHUD
    mov  eax, 1
    jmp  movePlayerFinished
moveBlockedByWall:
    mov  eax, 0
movePlayerFinished:
    ret
MovePlayer ENDP

MoveEnemies PROC USES eax ebx ecx edx esi
    mov  esi, 0
moveEnemyLoop:
    cmp  esi, enemyCount
    jae  moveEnemiesFinished

    mov  eax, 4
    call RandomRange
    mov  ebx, enemyRow[esi*4]
    add  ebx, enemyRowStepTable[eax*4]
    mov  ecx, enemyColumn[esi*4]
    add  ecx, enemyColumnStepTable[eax*4]

    cmp  ebx, MAZE_HEIGHT
    jae  tryNextEnemy
    cmp  ecx, MAZE_WIDTH
    jae  tryNextEnemy

    mov  edx, ebx
    mov  eax, ebx
    mov  ebx, ecx
    call GetMazeCell
    cmp  al, ' '
    jne  tryNextEnemy

    mov  eax, enemyRow[esi*4]
    mov  ebx, enemyColumn[esi*4]
    call DrawMazeCell
    mov  enemyRow[esi*4], edx
    mov  enemyColumn[esi*4], ecx
tryNextEnemy:
    inc  esi
    jmp  moveEnemyLoop
moveEnemiesFinished:
    ret
MoveEnemies ENDP

CheckCollision PROC USES ebx esi
    mov  esi, 0
collisionLoop:
    cmp  esi, enemyCount
    jae  noCollisionFound
    mov  ebx, enemyRow[esi*4]
    cmp  ebx, playerRow
    jne  checkNextEnemy
    mov  ebx, enemyColumn[esi*4]
    cmp  ebx, playerColumn
    jne  checkNextEnemy
    mov  eax, 1
    jmp  collisionCheckFinished
checkNextEnemy:
    inc  esi
    jmp  collisionLoop
noCollisionFound:
    mov  eax, 0
collisionCheckFinished:
    ret
CheckCollision ENDP

HandleHit PROC USES eax ebx ecx edx esi
    dec  livesLeft
    call UpdateHUD
    mov  eax, lightRed + (black * 16)
    mov  edx, OFFSET messageHitByEnemy
    call ShowMessage
    mov  eax, 900
    call Delay
    call ClearMessage

    mov  eax, playerStartRow
    mov  playerRow, eax
    mov  eax, playerStartColumn
    mov  playerColumn, eax

    mov  esi, 0
resetEnemyLoop:
    cmp  esi, enemyCount
    jae  resetEnemiesFinished
    mov  eax, enemyStartRow[esi*4]
    mov  enemyRow[esi*4], eax
    mov  eax, enemyStartColumn[esi*4]
    mov  enemyColumn[esi*4], eax
    inc  esi
    jmp  resetEnemyLoop
resetEnemiesFinished:
    call DrawMaze
    call DrawEntities
    call ClearKeyboardBuffer
    call GetMseconds
    mov  lastEnemyMoveTimeMs, eax
    ret
HandleHit ENDP

ClearKeyboardBuffer PROC USES eax edx
readKeyUntilEmpty:
    call ReadKey
    jnz  readKeyUntilEmpty
    ret
ClearKeyboardBuffer ENDP

CheckCollisionAndExit PROC USES ebx
    call CheckCollision
    cmp  eax, 1
    jne  checkPlayerOnExit
    call HandleHit
    cmp  livesLeft, 0
    jne  keepPlaying
    mov  playerWon, 0
    mov  eax, 1
    jmp  stateCheckFinished

checkPlayerOnExit:
    mov  eax, playerRow
    mov  ebx, playerColumn
    call GetMazeCell
    cmp  al, 'E'
    jne  keepPlaying
    call NextLevel
    jmp  stateCheckFinished

keepPlaying:
    mov  eax, 0
stateCheckFinished:
    ret
CheckCollisionAndExit ENDP

NextLevel PROC USES edx
    inc  levelsCompleted
    cmp  currentLevel, TOTAL_LEVELS
    jae  allLevelsDone

    mov  eax, lightGreen + (black * 16)
    mov  edx, OFFSET messageLevelComplete
    call ShowMessage
    mov  eax, 1300
    call Delay
    inc  currentLevel
    call StartLevel
    call ClearKeyboardBuffer
    mov  eax, 0
    jmp  nextLevelFinished
allLevelsDone:
    mov  playerWon, 1
    mov  eax, 2
nextLevelFinished:
    ret
NextLevel ENDP

CalcScore PROC USES eax ebx edx
    mov  eax, levelsCompleted
    mov  ebx, 100
    mul  ebx
    mov  finalScore, eax

    movzx eax, livesLeft
    mov  ebx, 50
    mul  ebx
    add  finalScore, eax

    mov  timeBonusPoints, 0
    cmp  playerWon, 1
    jne  scoreCalculated
    mov  eax, TIME_BONUS_SECONDS
    sub  eax, secondsPlayed
    jbe  scoreCalculated
    mov  timeBonusPoints, eax
    add  finalScore, eax
scoreCalculated:
    ret
CalcScore ENDP

DisplayResults PROC USES eax ecx edx
    call CalculateSecondsPlayed
    call CalcScore
    call Clrscr

    mov  dh, 3
    mov  dl, 20
    call Gotoxy
    cmp  playerWon, 1
    jne  showGameOverHeadline
    mov  eax, lightGreen + (black * 16)
    call SetTextColor
    mov  edx, OFFSET resultWinText
    jmp  printHeadline
showGameOverHeadline:
    mov  eax, lightRed + (black * 16)
    call SetTextColor
    mov  edx, OFFSET resultGameOverText
printHeadline:
    call WriteString

    mov  eax, white + (black * 16)
    call SetTextColor
    mov  dh, 6
    mov  dl, 0
    call Gotoxy
    mov  edx, OFFSET resultPlayerLabel
    call WriteString
    mov  edx, OFFSET playerName
    call WriteString
    call Crlf
    mov  edx, OFFSET resultLevelsLabel
    call WriteString
    mov  eax, levelsCompleted
    call WriteDec
    call Crlf
    mov  edx, OFFSET resultLivesLabel
    call WriteString
    movzx eax, livesLeft
    call WriteDec
    call Crlf
    mov  edx, OFFSET resultMovesLabel
    call WriteString
    mov  eax, moveCount
    call WriteDec
    call Crlf
    mov  edx, OFFSET resultTimeLabel
    call WriteString
    mov  eax, secondsPlayed
    call WriteDec
    mov  edx, OFFSET resultSecondsSuffix
    call WriteString
    call Crlf
    mov  edx, OFFSET resultBonusLabel
    call WriteString
    mov  eax, timeBonusPoints
    call WriteDec
    call Crlf
    call Crlf

    mov  eax, yellow + (black * 16)
    call SetTextColor
    mov  edx, OFFSET resultScoreLabel
    call WriteString
    mov  eax, finalScore
    call WriteDec
    call Crlf

    call InsertTopScore
    cmp  eax, 0
    je   askMenuOrExit
    mov  ecx, eax
    mov  eax, lightCyan + (black * 16)
    call SetTextColor
    mov  edx, OFFSET resultRankStartText
    call WriteString
    mov  eax, ecx
    call WriteDec
    mov  edx, OFFSET resultRankEndText
    call WriteString
    call Crlf
    call SaveTopScores

askMenuOrExit:
    call Crlf
    mov  eax, lightGreen + (black * 16)
    call SetTextColor
    mov  edx, OFFSET resultPromptText
    call WriteString
    mov  eax, 600
    call Delay
    call ClearKeyboardBuffer
    call ReadChar
    or   al, 20h
    cmp  al, 'm'
    je   resultsFinished
    mov  exitProgramFlag, 1
resultsFinished:
    ret
DisplayResults ENDP

END main