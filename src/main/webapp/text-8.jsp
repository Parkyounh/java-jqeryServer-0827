<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
 	<div id="box" style="width: 200px; height: 200px; background-color: lightgray; " onmouseover="hoverBox()" onmouseout="restBox()"></div> 	
 	
    <script>
    	function hoverBox(){
    		document.getElementById("box").style.backgroundColor = "orange";   		
    	}
    	function resetBox(){
    		document.getElementById("box").style.backgroundColor = "lightgray";   		
    	}
    	
    </script>
</body>
</html>
