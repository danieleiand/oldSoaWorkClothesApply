<%@page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8"%>
<%@include file="/common.jsp"%>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
<h:script src="/ydsoacomm/jquery/jquery-1.7.1.min.js" />
<h:script src="/bpsbangong/workclothes/js/workclothprices.js" />

<title>工作服单价配置页面</title>
 
<script type="text/javascript">
jQuery.noConflict();

var app_name_save = "<%=request.getContextPath()%>";		//项目名称获取
var relationId = "<b:write property='relationId'/>";		//relationId
var savesuccess = "<b:write property='savesuccess'/>";       // 保存
var delsuccess = "<b:write property='delsuccess'/>";       // 删除
//验证表单
 function checkFormBeforeSubmit(){ 
	return checkForm($name("query_form")); 	
 } 
 
 function checkformsubmit(){	 
  if(checkForm($name("query_form"))){	 
	<%-- var form = $name("query_form"); //获取表单对象 
     var mAjax = new Ajax("com.yd.soa.bpsbangong.workclothes.workclothesbizs.saveWorkClothTypes.biz");      
	 mAjax.submitForm(form);--%>
	 //$id("cell1").submitAllByHidden(); //提交datacell
	 $name("query_form").submit();   //表单提交
	 alert("工作服信息修改成功!");	 
	<%-- var success = mAjax.getValue("root/data/success");
	 if(success=='1'){
	    	var txtArrs = document.getElementsByTagName('input');
		 for(var i=0; i<txtArrs.length; i++){		 
		   var txt =  txtArrs[i];
		  if(txt.type == 'text'){		   
		    txt.disabled = true;
		   } 		 	
         }	 
           alert("工作服单价配置成功!");		 
	       $id("submit_id").disabled = true;	
	      // $name("fkdictypeid").disabled = true;	  
	 }else {
	   $id("submit_id").disabled = false;    
	   alert("数据异常!工作服单价配置失败!请重新配置!");  
	 }--%>
   }
 }
</script>
</head>
<body>

<e:datasource name="delgzftype" type="entity" path="com.yd.soa.bpsbangong.workclothes.workclothdata.YdBgWorkclothGongfutype" />
 
<h:hiddendata  property="delgzftypes"/> <!-- 删除工作服对象数组 --> 
<h:form name="query_form" enctype="multipart/form-data"
	action="com.yd.soa.bpsbangong.workclothes.queryworkclothType.flow"  method="post"
	onsubmit="return checkForm(this);">
	<input type="hidden" name="_eosFlowAction" value="save" id="idaction" />
	<table id="deltabid" style="display:none;"></table><!-- 删除对象数组值 -->
<d:select dictTypeId="YD_BG_GZF_BLTYPE" style="display:none" nullLabel="-请选择-" name="" onchange="" id="bltype" /> 
<w:panel id="panel1" width="100%" title="工作服单价配置">

    <table id="tabid" align="center" border="0" width="100%" class="EOS_table">  <!-- 手动填写 --> 	     
		      <tr>		       
		        <th width="2%">选择</th>
	            <th width="2%">序号</th>
		        <th width="6%">工服类型</th>
		        <th width="4%">旧物料号</th>
		        <th width="6%">参考尺码</th>
		        <th width="4%">单价(元/每件)</th>	
		        <th width="4%">所属类型</th>		         
		      </tr>
		      
		  <l:iterate property="workclothtypes" indexId="index" id="id1">
		   <input type="hidden" name="workclothtypes[<b:write property='index' scope='p'/>]/menid" value="<b:write property='menid' iterateId='id1'/>"/>
	        <tr class="<l:output evenOutput='EOS_table_row' />">
	           <td align="center">
	            <h:checkbox   indexed="true" iterateId='id1'  styleClass="chk"    property="menid"  /> <!-- name="menid" -->
	           <!-- <b:write iterateId="id1" property="menid"/>-->
	          </td>
	          <td align="center" >
	           	<h:hidden iterateId="id1" property="matnr"/>
	            <b:write iterateId="id1" property="fkdictypeid"/>
	          </td>
	          <td align="center"   >
	            <h:text styleClass="selectchima0" size="25" name="workclothtypes/fkdictype"  property="fkdictype"   iterateId="id1" indexed="true"/> 
	          </td>
	           <td align="center">
	           <h:text styleClass="selectbismt" iterateId="id1" name="workclothtypes/bismt"  property="bismt" indexed="true"/>
	          </td>
	          <td align="center">
	            <h:text iterateId="id1" name="cankaochima" property="cankaochima" name="workclothtypes/cankaochima" validateAttr="maxLength=300;allowNull=false;" indexed="true"/>
	          </td>
	          <td align="center">	           
	            <h:text iterateId="id1"  name="money" size="6" property="money" name="workclothtypes/money"  validateAttr="allowNull=false;type=double;fracDigit=2;totalDigit=20;" indexed="true" /> 
	          </td>	  
	           <td align="center">
	            <d:select styleClass="selectbelong" dictTypeId="YD_BG_GZF_BLTYPE"name="workclothtypes/belongtypeid" property="belongtypeid" nullLabel="-请选择-"  iterateId="id1" indexed="true"/> 
	          </td>      
	         </tr>
         </l:iterate>
         
           <tbody id="selfadd" >
				<tr id="addtrs">
					<td colspan="11" class="command_sort_area">
					    <input type="button" class="button" id="addMBtn" onclick="addType()" value="添加" /> &nbsp;&nbsp;&nbsp;&nbsp;
						<input type="button" class="button" id="updateMBtn" onclick="updateType()" value="修改" /> 		&nbsp;&nbsp;&nbsp;&nbsp;				
						<input type="button" class="button" id="deleteMBtn" onclick="delType()" disabled="disabled" value="删除" />&nbsp;&nbsp;&nbsp;&nbsp;						
						<input type="button" class="button" id="saveMBtn" onclick="saveType()" disabled="disabled" value="保存" />
						<font color="red">提示信息：“所属类型“是为了区分不同工服类型或者相同工服类型的不同尺码共用一个最近领用记录（工作服申领流程发起页面）而存在的，请准确维护！</font>
					</td><!--  -->																		 
				 </tr>
			</tbody> 
      </table> 
 </w:panel>
 
</h:form>
</body>
<script type="text/javascript">  
 //添加
 	var mids="";
 function  addType(){
 	var url = "com.yd.soa.bpsbangong.workclothes.selectWorkclothByWuliao.flow";
	url += "?mids="+mids;
	url += "&allowOld=true";
	url += '&_ts='+(new Date()).getTime();
	showModalCenter(url, "", callBackMaterial, 1000, 400, '添加物料');
  
     //添加到表格   添加行 
     $id("saveMBtn").disabled=false; //保存按钮 可用  
     jQuery("#deleteMBtn").attr("disabled",null); // 删除 可用 
 }
 
 //修改 
 function  updateType(){
   chongzhi();//可写入 
   $id("saveMBtn").disabled=false; //保存按钮 可用    
   jQuery("#deleteMBtn").attr("disabled",null); // 删除 可用   
 }
 //保存 
 function saveType(){        
   var k=0;
   jQuery("#deleteMBtn").attr("disabled","true"); // 删除 可用

   for(var i=1;i<jQuery(".chk").length+1;i++){	   
	   var gzfchima=jQuery("#gongzfchimaid"+i).val();//工服类型 尺码 gongzfchimaid  
	   if(gzfchima=='0')k++;	 
	}	
   if(k>0){
	  alert("请选择工服类型!");
	  return ;      	      	   
	} 
	checkAddInfo();//检查输入的类型
	// alert(jQuery("#tabid").html());return;
	if(checkForm($name("query_form"))){	
	   if(typenum>1){ //k>0 typenum>=2  codeinfo typeinfo  
	     alert("您填写的"+typeinfo+"请重新填写!"); 
	     return;
	   }	
	   if(chimak>0){
	     alert("您填写的"+codeinfo+"请重新填写!");
	     return;
	   }
	   if(bltype>0){
	     alert(bltypeinfo);
	     return;
	   }
	   if(!confirm("确认要保存吗?"))return;    	   
	    $name("query_form").submit(); //提交 
	    stopwrite();//禁止写入 
	    //保存按钮
        $id("saveMBtn").disabled=true;        
	}           
 }
 
 //删除 
 function delType(){
  var numArray=new Array();
  var isHave=0;//标记
  var trHtml=""; 
  // alert(jQuery(".chk")[0].checked==true);  chkobj
  if(!confirm("确认要删除吗?"))return;
  var chkobj=jQuery(".chk");
  for(var i=0;i<chkobj.length;i++){
   if(chkobj[i].checked==true){                 
      var delchkobj=jQuery(".chk");//重新获取下标 
	   for(var k=0;k<delchkobj.length;k++) {
	    if(delchkobj[k].checked==true){
	       isHave++;//标记选中行 
	       numArray[isHave]=delchkobj[k].value;//id 值  
	      //选中行下标   deleteRow    
	      var index=delchkobj[k].parentNode.parentNode.rowIndex;
	      //删除选中行   
	      document.getElementById("tabid").deleteRow(index); 
	    }
	   }               
    }
  }
  
  //是否选择行   
  if(isHave==0){
   alert("请选中需要删除的行!"); 
   return; 
  }
  var delchkval=0;//标记删除中是否有原来的数据 
  if(isHave>0){
     for(var i=1;i<numArray.length;i++) {                      
       if(numArray[i]!='on'){
          // 添加删除id  workclothtype 
          trHtml+="<td><input type='hidden' name='delgzftypes["+i+"]/menid' value='"+numArray[i]+"' /></td>";   
          delchkval++;
       }          
     }
  }
   //添加到对象数组中
   jQuery("#deltabid").html(trHtml);  
   // alert(jQuery("#deltabid").html());    return; 
   // 删除 action  idaction
   $id("idaction").value='delAction';//删除acton 
   if(delchkval>0) $name("query_form").submit(); //提交  sd
 } 
 
   //重置 
  function chongzhi(){
    	var txtArrs = document.getElementsByTagName('input');
		 for(var i=0; i<txtArrs.length; i++){	 
		   var txt =  txtArrs[i];
		  if(txt.type == 'text'){		   
		    txt.disabled = false;
		   }
  	    }	  	     
  	    jQuery(".selectchima0").attr("disabled","true"); //物料编码
  	    jQuery(".selectchima1").attr("disabled",null); //物料编码
  	    jQuery(".selectbismt").attr("disabled","true");  //旧物料号	
  	    jQuery(".selectbelong").attr("disabled",null);  	 
  	    jQuery(".chk").attr("disabled",null); //checkbox  	      	     	     	    
  }
  
  //禁止写入 
  function stopwrite(){
        var txtArrs = document.getElementsByTagName('input');
		 for(var i=0; i<txtArrs.length; i++){	 
		   var txt =  txtArrs[i];
		  if(txt.type == 'text'){		   
		    txt.disabled = true; 
		   }
  	    }	  
  	    //下拉列表	   
    	jQuery(".selectchima0").attr("disabled","true");  
    	jQuery(".selectchima1").attr("disabled","true");  
    	jQuery(".selectbismt").attr("disabled","true");  //旧物料号	
    	jQuery(".selectbelong").attr("disabled","true");  	  
    	jQuery(".chk").attr("disabled","true"); //checkbox 
  }
  //加载时候 
  window.onload=function(){
    stopwrite();//禁止写入 
    //  savesuccess delsuccess 
    if(savesuccess=='1') alert("保存成功!");	 
    if(delsuccess=='1')  alert("删除成功!");	
    if(savesuccess=='0') alert("数据异常!保存失败!请重新配置!");
    if(delsuccess=='0')alert("数据异常!删除失败!请重新配置!");
    if(delsuccess=='2') alert("删除失败!删除信息不存在!");	     
  }             
  document.oncontextmenu = function() {
     event.returnValue = false;// 禁止右键 
  } 
  
  var typeList=new Array(); //集合 
  var codeinfo="";
  var typeinfo="";
  var bltypeinfo="";
  var chimak=0;//标记 尺码
  var typenum;//标记 类型
  var bltype=0;//标记 所属类型
  //检查新增的信息
  function checkAddInfo(){     
    var mTable = $id("tabid");//表格对象
    var hzmTrs = mTable.getElementsByTagName("tr");//表格行 
    // 表格 行
    var mTrs = $id("tabid").getElementsByTagName("tr");    		    
    var chimakcheck=/^\d{1,3}[c][m][/]\d{1,3}[c][m]$/;//检查输入尺码 
    // hzmTrs.length-1
    bltype=0
	for(var k=1;k <hzmTrs.length-1;k++){//汇总值  
	   //标记 次数
	    typenum=0;
        chimak=0;
		var hzds = hzmTrs[k].getElementsByTagName("td");//总单元格
	    var fkdictypeid  = hzds[2].childNodes[0].value;		//第一个td  汇总表格中序号  innerHTML
		var cankaochima  = hzds[4].childNodes[0].value;  //汇总中尺码名称 value 
	    // 是否有为空值 
        if(!chimakcheck.test(cankaochima)) chimak++; 	/**	*/ 
        if(typenum>1||chimak>0)break;//里面类型和尺码重复
        // mTrs.length-1
        for(var j=1;j<mTrs.length-1;j++){
	       var testtds = mTrs[j].getElementsByTagName("td");//总单元格
	       // 获取所有的详情具体信息 
	       var twotype =testtds[2].childNodes[0].value;//参考尺码 value
		   var twockchima =testtds[4].childNodes[0].value;//工服类型 
	       if(twotype==fkdictypeid&&cankaochima==twockchima)typenum++; 
       }   
       var belongtype =jQuery("#tabid  tr:eq("+k+") select").val();	//所属类型
       if(belongtype==null||""==belongtype)bltype++;
	}      
    if(chimak>0){// 
     codeinfo="'参考尺码不规范.(正确例如:193cm/178cm)'";  
     return codeinfo;
    }
    if(typenum>1){
     typeinfo="'类型和参考尺码重复'"; 
     return typeinfo;
    }
    if(bltype>0){
     bltypeinfo="“所属类型”不可为空，请选择！"; 
     return bltypeinfo;
    }
    
  }
</script>
</html>
