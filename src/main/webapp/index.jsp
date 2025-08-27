<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<form action="">
		<label for="subject" class="hidden">주제</label>
		<input type="text" id="subject" autofocus/>  <!--  새로고침시 자동 포커스 -->
		<button>추가</button>
	</form>
	<hr> <!-- 줄 표시 -->
	<ul id="itemList">
	
	</ul>
	
	<script>
		function newRegister(){
			const newItem = document.createElement("li");
			const subject = document.querySelector("#subject");
			const newText = document.createTextNode(subject.value);
			newItem.appendChild(newText);
			
			const itemList = document.getElementById("itemList");
			itemList.appendChild(newItem)
			
			subject.value='';
			subject.focus();
		}
		
		document.addEventListener("DOMContentLoaded",function(){
			const button = document.querySelector("button");   // 처음 만나는 버튼 
			button.addEventListener("click",function(event){
				event.preventDefault();
				newRegister();
			});
			
			const itemList = document.getElementById("itemList");
			itemList.addEventListener("click",(event) =>{
				if(event.target.tagName=="LI"){
					if(confirm("삭제하시겠습니까?")){
						event.target.remove();
					}
					
				}
			});
			
		
			
		});
		
	</script>
</body>
</html>