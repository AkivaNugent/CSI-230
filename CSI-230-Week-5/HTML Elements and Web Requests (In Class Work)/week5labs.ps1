<# START 

#Q9 
$scraped_page = Invoke-WebRequest -Uri http://10.0.17.40/ToBeScraped.html
$scraped_page.Links.Count

#Q10
$scraped_page = Invoke-WebRequest -Uri http://10.0.17.40/ToBeScraped.html
$scraped_page.Links

#Q11
$scraped_page = Invoke-WebRequest -Uri http://10.0.17.40/ToBeScraped.html
$scraped_page.Links | Select-Object outerText, href

#Q12
$scraped_page = Invoke-WebRequest -Uri http://10.0.17.40/ToBeScraped.html
$h2s = $scraped_page.ParsedHtml.body.getElementsByTagName("h2") | ForEach-Object { $_.outerText }
$h2s

#>

#Q13
$scraped_page = Invoke-WebRequest -Uri http://10.0.17.40/ToBeScraped.html
$divs1 = $scraped_page.ParsedHtml.body.getElementsByTagName("div") | where {
    $_.getAttributeNode("class").value -like 'div-1' 
    } | select innerText

$divs1