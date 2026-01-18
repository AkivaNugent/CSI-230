function gatherClasses() {

    $page = Invoke-WebRequest -TimeoutSec 2 http://10.0.17.40/Courses-1.html

    $trs = $page.ParsedHtml.body.getElementsByTagName("tr")

    $FullTable = @()
    for($i=1; $i -lt $trs.length; $i++){
        $tds = $trs[$i].getElementsByTagName("td")

        $Times = $tds[5].innerText.split("-")

        $FullTable += [PSCustomObject]@{ "Class Code" = $tds[0].innertext
                                              "Title" = $tds[1].innertext
                                               "Days" = $tds[4].innertext
                                         "Time Start" = $Times[0]
                                           "Time End" = $Times[1]
                                         "Instructor" = $tds[6].innertext
                                           "Location" = $tds[9].innertext
                                       }

    }
    return $FullTable
}

function daysTranslator($FullTable){
    for($i = 0; $i -lt $FullTable.length; $i++) {
        $days = @()
        
        if($FullTable[$i].Days -ilike "M*" ){$days += "Monday"   }
        if($FullTable[$i].Days -ilike "*T*" -and $FullTable[$i].Days -notlike "*TH*"){$days += "Tuesday"  }
        if($FullTable[$i].Days -ilike "*W*" ){$days += "Wednesday"}
        if($FullTable[$i].Days -ilike "*TH*"){$days += "Thursday" }
        if($FullTable[$i].Days -ilike "*F*" ){$days += "Friday"   }

        $FullTable[$i].Days = $days
    }
return $FullTable
}