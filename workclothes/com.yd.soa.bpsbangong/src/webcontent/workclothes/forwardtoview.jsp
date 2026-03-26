<%@page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8"%>
<%@include file="/common.jsp"%>
<html>
<%-- 
  - Author(s): lizhenhuan
  - Date: 2011-12-26 19:29:40
  - Description:
--%>
<head>
<title>跳转到审批查看页面</title>
</head>
<body>
    <h:form action="com.yd.soa.bpsbangong.workclothes.approveworkcloth.flow" name="dateform" method="post" >
	<input type="hidden" name="_eosFlowAction" value="detail"/>
	<h:hidden property="processInstID"/>
	<script type="text/javascript">
		$name("dateform").submit();
	</script>
  </h:form>
</body>
</html>