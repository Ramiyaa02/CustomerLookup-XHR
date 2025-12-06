<meta charset="UTF-8">
<!DOCTYPE html>
<html>

<head>
<title>Enhanced XHR GET Example</title>
<link rel="stylesheet" href="style.css">

<script>
function getData() {
    let id = document.getElementById("cid").value.trim();
    let info = document.getElementById("info");

    info.style.display = "block"; 

    if (id === "") {
        info.innerHTML = "<span class='error'>Please enter a Customer ID.</span>";
        return;
    }

    info.innerHTML = "<span class='loading'> Loading customer data...</span>";

    let x = new XMLHttpRequest();

    x.onreadystatechange = function () {
        if (x.readyState === 4) {
            if (x.status === 200) {

                if (x.responseText.includes("not found")) {
                    info.innerHTML = "<span class='error'> " + x.responseText + "</span>";
                } else {
                    info.innerHTML =
                        "<div class='success'><b> Customer Found</b></div><br>" +
                        x.responseText
                }

            } else {
                info.innerHTML = "<span class='error'> Server error: " + x.status + "</span>";
            }
        }
    };

    x.open("GET", "getcustomer.jsp?id=" + encodeURIComponent(id), true);
    x.send();
}
</script>

</head>

<body>
<div class="container">

    <h2>Customer Lookup</h2>

    <label>Enter Customer ID:</label>
    <input type="text" id="cid" placeholder="e.g. 101">

    <button onclick="getData()">Get Customer Info</button>

    <div id="info"></div>

</div>
</body>
</html>
