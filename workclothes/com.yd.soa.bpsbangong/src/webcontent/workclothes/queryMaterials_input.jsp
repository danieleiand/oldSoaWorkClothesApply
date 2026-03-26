<%@page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8"%>
<%@include file="/common.jsp"%>
<html>
<!-- 
  - Author(s): 武少通
  - Date: 2011-12-14 16:54:39
  - Description:
-->
<head>
<title>选取物料</title>

<script type="text/javascript">
function shezhiDanXuan(){
	if(window["dialogArguments"]=="danxuan"){
		selectNone("group1");
	}
}

function refreshButton(){
	  var g = $id("group1");
	  var length = g.getSelectLength();
	  var selectBtn = $id("selectBtn");
	  if(length > 0){
	  	selectBtn.disabled = false;
	  }else{
	  	selectBtn.disabled = true;
	  }
}

//窗口关闭时候 返回函数
function selectMaterial(){
	var g = $id("group1");
	var trs = g.getSelectRows();
	/*
	var confirmResult = confirm("是否选择这"+trs.length+"项物料信息？");
	if(!confirmResult){
		return;
	}
	*/
	var mArr = new Array();
	
	for(var i=0;i<trs.length;i++){
		var trTag = trs[i].row;		//获取tr标签
		
		//“东普运维处理员”节点：
		if(window["dialogArguments"]=="danxuan"){
			if(trTag.cells[11].innerText=="电子产品类"||trTag.cells[11].innerText=="非电子产品类"||trTag.cells[11].innerText==""){
				alert("东普运维处理员，只能选择‘网络通信类’进行物料修改");
				selectNone("group1");
				return false;
			}
		}
		var inputTags = trTag.getElementsByTagName("input");	//获取tr中所有的input标签
		var m = new Material();
		for(var j=0;j<inputTags.length;j++){
			var inputName = inputTags[j].name;
			var inputValue = inputTags[j].value;
			
			switch(inputName){
				case "matnr":
					m.matnr = inputValue;
					break;
				case "bismt":
					m.bismt =inputValue;
					break;
				case "maktx":
					m.maktx = inputValue;
					break;
				case "mtart":
					m.mtart = inputValue;
					break;
				case "mtartText":
					m.mtartText = inputValue;
					break;
			}
			m.sum=0;
		}//end of inner for
		mArr.push(m);
	}//end of outer for
	window['returnValue'] = mArr;
	window.close();
}

//物料对象
function Material(matnr,maktx,mtart,mtartText){
	this.matnr = matnr;
	this.maktx = maktx;
	this.mtart = mtart;
	this.mtartText = mtartText;
}
</script>
</head>
<body>
<h:form  name="query_form" action="com.yd.soa.bpsbangong.workclothes.selectWorkclothByWuliao.flow" checkType="blur" target="_self"method="post" onsubmit="return checkForm(this);">
	<h:hidden property="_eosFlowAction" name="_eosFlowAction" value="query"/>
	<h:hidden property="kindStr"/>
	<h:hidden property="allowOld"/>
	<table align="center" border="0" width="100%" class="form_table">
	      <tr>
	        <td class="form_label" width="10%">
	              物料名称
	        </td>
	        <td colspan="1"  width="18%">
	           <h:text property="criteria/_expr[2]/maktx"/>
            <h:hidden property="criteria/_expr[2]/_op" value="like"/>
            <h:hidden property="criteria/_expr[2]/_likeRule" value="all"/>
	        </td>
	        <td class="form_label"  width="10%">
	          物料编码
	        </td>
	        <td colspan="1"  width="15%">
	          <h:text  property="criteria/_expr[1]/matnr"/>
            <h:hidden property="criteria/_expr[1]/_op" value="like"/>
            <h:hidden property="criteria/_expr[1]/_likeRule" value="all"/>
	        </td>
	         <td class="form_label"  width="10%">
	    	       旧物料号
	        </td>
	        <td colspan="1"  width="15%">
	         <h:text property="criteria/_expr[4]/bismt"/><%--<input type="checkbox" />空白 --%>
            <h:hidden property="criteria/_expr[4]/_op" value="like"/>
            <h:hidden property="criteria/_expr[4]/_likeRule" value="all"/>
	        </td>
			<td class="form_label" width="10%">
	          物料类别
	        </td>
			<td colspan="1"  width="12%">
	          <h:select id="kindSelect" property="criteria/_expr[3]/mtart"></h:select>
	          <h:hidden property="criteria/_expr[3]/_op" value="="/>
	          <h:hidden property="criteria/_expr[3]/_likeRule" value="all"/>
	        </td>
	      </tr>
	      <tr class="form_bottom">
	        <td colspan="8">
	         <input type="hidden" name="criteria/_entity" value="com.yd.soa.bpsbangong.zichanshenqing.zichan.YdCwZcMaterial">
	          每页显示
	          <h:text size="2" property="page/length" value="10" validateAttr="minValue=1;maxValue=100;type=integer;isNull=true" />
	          <input type="hidden" name="page/begin" value="0">
	          <input type="hidden" name="page/isCount" value="true">
	          <input type="submit" class="button" value="查询">&nbsp;
	          <input type="button" class="button" value="重置" onclick="javascript:$name('query_form').reset();" />
	        </td>
	      </tr>
	</table>
</h:form>
<h:form  name="list_form" action="com.yd.soa.bpsbangong.workclothes.selectWorkclothByWuliao.flow" method="post">
	<h:hidden property="_eosFlowAction" name="_eosFlowAction" value="query"/>  
	<h:hidden property="kindStr"/>
	 <h:hidden property="filtertype"/>
	<h:hiddendata property="criteria" />
    <h:hidden property="page/begin"/>
    <h:hidden property="page/length"/>
    <h:hidden property="page/count"/>
    <h:hidden property="page/isCount"/>
	<table align="center" border="0" width="100%" class="EOS_table">
		<tr >
			<th width="35px" >选择</th>
			<th width="120px">物料编码</th>
			<th width="60px">旧物料号</th>
			<th width="160px">工服类型</th>
			<th width="160px">所属类别</th>
		</tr>
		<w:checkGroup id="group1">
		<l:iterate property="materials" id="id1" >
			 <tr class="<l:output evenOutput='EOS_table_row' />" align="center">
			  <td align="center">
				<w:rowCheckbox  beforeSelectFunc="shezhiDanXuan"afterSelectFunc="refreshButton" afterUnSelectFunc="refreshButton">
					<h:param name='selectedObjects/matnr' iterateId='id1'property='matnr' indexed='true' />
				</w:rowCheckbox>
					<h:hidden iterateId="id1" property="matnr"/>
					<h:hidden iterateId="id1" property="bismt"/>
					<h:hidden iterateId="id1" property="maktx"/>
					<h:hidden iterateId="id1" property="mtart"/>
					<h:hidden iterateId="id1" property="mtartText"/>
			  </td>
				<td align="center"><b:write iterateId="id1" property="matnr"/></td>
				<td align="center"><b:write iterateId="id1" property="bismt"/></td>
				<td align="center"><b:write iterateId="id1" property="maktx"/></td>
				<td align="center"><b:write iterateId="id1" property="mtartText"/></td>
			</tr>
		</l:iterate>
		</w:checkGroup>
		<tr>
        <td colspan="12" class="command_sort_area">
          <div style="float:left" >
	          <input type="button" class="button" value="选择" onclick="selectMaterial()" id="selectBtn" disabled="true">
	          <input type="button" class="button" value="关闭" onclick="window.close()">
          </div>
          <div style="float:right" >
            <l:equal property="page/isCount" targetValue="true">
              		共
              <b:write property="page/count"/>
            	  条记录 第
              <b:write property="page/currentPage"/>
             	 页/
              <b:write property="page/totalPage"/>
             	 页
            </l:equal>
            <l:equal property="page/isCount" targetValue="false">
           		   第
              <b:write property="page/currentPage"/>
             	 页
            </l:equal>
            <input type="button" class="button" onclick="firstPage('page', 'query', null, null, 'list_form');" value="首页"  <l:equal property="page/isFirst" targetValue="true">disabled</l:equal> >
            <input type="button" class="button" onclick="prevPage('page', 'query', null, null, 'list_form');" value="上页" <l:equal property="page/isFirst" targetValue="true">disabled</l:equal> >
            <input type="button" class="button" onclick="nextPage('page', 'query', null, null, 'list_form');" value="下页" <l:equal property="page/isLast" targetValue="true">disabled</l:equal> >
            <l:equal property="page/isCount" targetValue="true">
              <input type="button" class="button" onclick="lastPage('page', 'query', null, null, 'list_form');" value="尾页" <l:equal property="page/isLast" targetValue="true">disabled</l:equal> >
            </l:equal>
          </div>
        </td>
      </tr>
	</table>
</h:form>
<br/>
<font color="red">操作提示：此功能应用于工服申领流程，为避免不必要的麻烦，请务必选择工作服，不要选择其他物料，谢谢！</font>
</body>
</html>
<script type="text/javascript">
var kindStr = "<b:write property='kindStr'/>";
var arr01 = kindStr.split("|");
var selectTag = $id("kindSelect");
var option0 = document.createElement("option");
option0.value="";
option0.text = "--请选择--";
selectTag.options.add(option0);
for(var i=0;i<arr01.length;i++){
	var str01 = arr01[i];
	var arr02 = str01.split(",");
	var option = document.createElement("option");
	option.value = arr02[0];
	option.text = arr02[1];
	selectTag.options.add(option);
}
selectTag.value = "<b:write property='criteria/_expr[3]/mtart' />";
</script>