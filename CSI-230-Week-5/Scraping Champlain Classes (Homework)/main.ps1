. (Join-Path $PSScriptRoot scraping_champlain_functions.ps1)

#Q5
$FullTable = gatherClasses
daysTranslator $FullTable


#Q6-1
$FullTable | Select-Object "Class Code", Instructor, Location, Days, "Time Start", "Time End" |
             Where-Object { $_.Instructor -ilike "Furkan Paligu" }
          
#Q6-2
$FullTable | Where-Object { ($_.Location -ilike "JOYC 310") -and ($_.Days -contains "Monday") } |
             Sort-Object "Time Start" |
             Select-Object "Time Start", "Time End", "Class Code"


#Q6-3
$ITSInstructors = $FullTable | Where-Object { 
                                             $_."Class Code" -ilike "SYS*" -or 
                                             $_."Class Code" -ilike "NET*" -or 
                                             $_."Class Code" -ilike "SEC*" -or 
                                             $_."Class Code" -ilike "FOR*" -or 
                                             $_."Class Code" -ilike "CSI*" -or 
                                             $_."Class Code" -ilike "DAT*" 
                                              } | 
                               Select-Object "Instructor" | 
                               Sort-Object   "Instructor" -Unique
$ITSInstructors

#Q6-4
$FullTable | Where-Object {$_.Instructor -in $ITSInstructors.Instructor } |
             Group-Object  "Instructor" | 
             Select-Object Count, Name |
             Sort-Object Count  -Descending
