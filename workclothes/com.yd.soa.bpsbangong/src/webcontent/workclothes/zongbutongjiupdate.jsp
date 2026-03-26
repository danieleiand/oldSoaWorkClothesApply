<%@page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8"%>
<%@include file="/common.jsp"%>

 <!-- js -->
 
<html>
<!-- 
  - Author(s): 易鹤
  - Date: 2014-01-13 08:54:43
  - Description:
-->

<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
<title>总部行政部工服统计员节点审核页面</title>
<h:script src="/ydsoacomm/jquery/jquery-1.7.1.min.js" />
<script type="text/javascript">
 //jQuery防止冲突，必须放置在第一行
 jQuery.noConflict();
 </script>
<!-- 工作服申领js -->
<h:script src="/bpsbangong/workclothes/js/workclothesInfo.js" />
</head>
<body>
<e:datasource name="ydbgworkcloth" type="entity" path="com.yd.soa.bpsbangong.workclothes.workclothdata.YdBgWorkclothes" />
 
<h:form name="commit_form" action="" checkType="blur" method="post" onsubmit="return checkForm(this);">	
  <!--提交表单 -->    
     <h:hidden property="ydbgworkcloth/processinstid" />
 
   <!--<input type="hidden" name="_eosFlowAction" id="form_action" value="toexecelview">-->

	<%@ include file="/comm/helptopic/helptopicView.jsp"%>
	<w:panel id="panel1" width="100%" title="工作服申请表">
	<%@ include file="/comm/common/jsp/showProcessNum.jsp"%>
				<input type="hidden" id="t_rownum" value="1">		 			
		
		<table align="center" border="0" width="100%" class="form_table" id="form_table">
			<tr>
				<td class="form_label" width="15%">经办人(填表人)</td>
				<td colspan="1" width="35%"><b:write property="ydbgworkcloth/handlername"/></td>
				 
				<td class="form_label" width="15%">申请人</td>
				<td colspan="1" width="35%"> 
			        <b:write property="ydbgworkcloth/applyusername"/> </td>				 				
			</tr>
			<tr>			  
			   <td class="form_label">成本中心</td>
				<td colspan="1">  <b:write property="ydbgworkcloth/costcenter"/>
				 </td>
				<td class="form_label">申请人工号</td>
				<td colspan="1"><b:write property="ydbgworkcloth/applyuserid"/>
				 </td>				
			</tr>			
			 <tr>
		       <td class="form_label">申请人单位</td>
				<td colspan="1"> <b:write property="ydbgworkcloth/applyunit"/>
				</td>
		
		        <td class="form_label">申请人所属部门</td>
				<td colspan="1">  <b:write property="ydbgworkcloth/applyoname"/></td>					
		    </tr>								    
			<tr>	       			
			    <td class="form_label">申请人所属岗位</td>
				<td colspan="1"><b:write property="ydbgworkcloth/applypname"/></td>
				<td class="form_label">申请日期</td>
				<td colspan="1">  <b:write property="ydbgworkcloth/appdate"/> </td>								 							
			</tr>
		    <tr>
		       <td class="form_label">紧急程度</td> 
				<td colspan="1"> <d:write property="ydbgworkcloth/jinjichengdu" dictTypeId="YD_CW_ZC_URGENCY_DEGREE"/></td>					
		        <td class="form_label">要求到货时间 </td>
				<td colspan="1">  <b:write property="ydbgworkcloth/yaoqiudate" formatPattern="yyyy-MM-dd" />	</td>				
		    </tr>			
			<tr>
				<td class="form_label">领用说明</td>			 				   
				<td colspan="3"> <font style="color:red" > 1、工服申领补贴标准及管理详见实施细则；<br/>2、申领流程发起即确认按类型数量扣款；<br/>3、工服类型数量仅流程发起人能修改；<br/>4、申领属于库存外的由总部仓库发货；<br/>5、仓库发货，收货人十日内办理流程收货手续；否则，加处考核50元/次。</font>
</td>
			</tr>
			<tr>
			  <td class="form_label">
					申请原因说明
				</td>
				<td colspan="3">
					<h:textarea property="ydbgworkcloth/applyreason" readonly="true" style="width: 75%; height: 60" />
				</td>
			</tr>
		</table>		
	</w:panel>
	
 <l:notEmpty property="ishavevalue"> <!-- 不为空的时候 -->
  <w:panel id="idfenbo" title="工作服申请数据汇总" width="100%" >
	    <table id="tabidfenboid" align="center" border="0" width="100%" class="EOS_table">  <!-- 手动填写 --> 
	     <tr>	      	 
		       <th width="6%">序号</th>  
		       <th width="6%">工服类型</th>  
		       <!-- <th width="4%">标准尺码</th>-->
		        <th width="6%">物料编码</th>
		        <th  width="6%" >期初数量</th>		        
		        <th  width="6%">期初日期</th>	
		        <th  width="4%">入库数量</th>	
		        <th  width="6%">入库日期</th>	
		        <th  width="4%">入库员</th>	
		        <th  width="6%">库存数量</th>			        
		        <th  width="6%">库存地点</th>	
		        <th  width="6%">申领总数量 </th>	
	       	    <th  width="10%">领用类型</th>	  
		</tr>
	     
         <l:iterate id="idhuizong" property="ydbgworkcloth/ydBgWorkclothesHuizongs" indexId="indexhz">
	      <tr>
             <input type="hidden" name="ydBgWorkclothesHuizongs[<b:write property='indexhz' scope='p'/>]/menupkid" value="<b:write property='menupkid' iterateId='idhuizong'/>"/>	        	      
	         <td align='center'><b:write property='indexhz' scope='p'/>    
	          </td> 	
	          <td align='center'>
	            <b:write iterateId="idhuizong" property="gongfuchimaname"/>
	          </td>       
	          <td align='center'>
	            <b:write iterateId="idhuizong" property="wlcode"/>
	          </td> 	          
	           <td align='center'>
	            <b:write iterateId="idhuizong" property="agototal"/>
	          </td> 	          
	          <td align='center'>
	            <b:write iterateId="idhuizong" property="agotime" formatPattern="yyyy-MM-dd"/>
	          </td> 
	          <td align='center'>
	            <b:write iterateId="idhuizong" property="hzcameinnum"/>
	          </td> 
	          <td align='center'>
	            <b:write iterateId="idhuizong" property="cameintime" formatPattern="yyyy-MM-dd" />
	          </td> 
	          <td align='center'>
	            <b:write iterateId="idhuizong" property="cameinusername"/>
	          </td> 
	          <td align='center'>
	            <b:write iterateId="idhuizong" property="nowtotal"/>
	          </td> 
	          <td align='center'>
	            <b:write iterateId="idhuizong" property="cameinaddress"/>
	          </td> 	          	          	          
	           <td align='center'>
	            <b:write iterateId="idhuizong" property="applytotalnum"/> 	            	          
	          </td> 
	           <td align='center'>
	            <d:write  property="lingyongtype" iterateId="idhuizong" dictTypeId="YD_BG_GZF_LINGYONGTYPE"/>	            
	          </td> 
	          <input type="hidden" indexed="true" name="ydBgWorkclothesHuizongs[<b:write property='indexhz' scope='p'/>]/applytotalnum"  value="<b:write property='applytotalnum' iterateId='idhuizong'/>"/> 
	          <input type="hidden" indexed="true" name="ydBgWorkclothesHuizongs[<b:write property='indexhz' scope='p'/>]/hzcameinnum"  value="<b:write property='hzcameinnum' iterateId='idhuizong'/>"/> 
	          <input type="hidden" indexed="true" name="ydBgWorkclothesHuizongs[<b:write property='indexhz' scope='p'/>]/lingyongtype"  value="<b:write property='lingyongtype' iterateId='idhuizong'/>"/> 
	        </tr>	           
	     </l:iterate>		         			    		        	         
	    </table>	    	     
	  </w:panel>     
 </l:notEmpty>		        
		 
	  <w:panel id="list_panel" width="100%" title="工作服申请详情">
	    <table id="tabid" align="center" border="0" width="100%" class="EOS_table">  <!-- 手动填写 --> 	     
		      <tr>		       
		        <th width="2%">序号</th>
		        <th width="4%">工号</th>
		        <th width="6%">姓名</th>
		        <th width="8%">部门</th>
		        <th width="8%">岗位</th>
		        <th width="6%">入职日期</th>
		        <th width="6%">工服类型</th>  
		        <th width="4%">员工类型</th>
		        <th width="6%">物料编码</th>
                <th width="4%">申领数量(单位"件")</th>
		        <th width="6%">最近领用记录</th>
		        <th width="6%">申领日期</th>
		     
	       	    <!-- YD_ZB_XZGFTJY2  总部行政部工服统计员  activityDefID" -->	       	  
	       	    <th width="4%">单价</th>
	       	    
	       	    <th width="4%">实发数量</th>
		        <th width="4%">领用状态</th>
		        <th width="6%">备注</th>
		        
		        
	       	    <th width="6%">扣款金额</th>   	       	         	 
		      </tr>			      	    	
           <l:iterate property="ydbgworkcloth/ydBgWorkclothesDetails" indexId="index" id="id1">
             <input type="hidden" name="ydBgWorkclothesDetails[<b:write property='index' scope='p'/>]/menupkid" value="<b:write property='menupkid' iterateId='id1'/>"/>
	        <tr class="<l:output evenOutput='EOS_table_row' />">
	           <td align='center'>
	             <b:write property='index' scope='p'/>  
	          </td>
	         <td align='center'>
	            <b:write iterateId="id1" property="empid"/>
	          </td>
	          <td align='center'>
	            <b:write iterateId="id1" property="empname"/>
	          </td>
	           <td align='center'>
	            <b:write iterateId="id1" property="deptname"/>
	          </td>
	          <td align='center'>
	            <b:write iterateId="id1" property="positionname"/>
	          </td>
	           <td align='center'>
	            <b:write iterateId="id1" property="ruzhitime" formatPattern="yyyy-MM-dd" />
	          </td>	          
	          <td align='center'>
	            <d:write  property="gongfuchima" iterateId="id1" dictTypeId="YD_BG_GZF_CHIMA"/>
	          </td>	 
	          <td align='center'>
	            <d:write  property="usertype" iterateId="id1" dictTypeId="YD_ISOPT"/>
	            <input type="hidden" value="<b:write property='usertype' iterateId='id1'/>" name="ydBgWorkclothesDetails[<b:write property='index' scope='p'/>]/usertype" />
	          </td>          
	           <td align='center'>
	            <b:write iterateId="id1" property="wuliaocode"/>
	          </td> 	          
	          <td align='center'>
					<b:write iterateId="id1" property="applycount"/>
	           		<input type="hidden" name="ydBgWorkclothesDetails[<b:write property='index' scope='p'/>]/applycount" value="<b:write property='applycount' iterateId='id1'/>"/>
	           		<input type="hidden" name="ydBgWorkclothesDetails[<b:write property='index' scope='p'/>]/usenum" value="<b:write property='usenum' iterateId='id1'/>"/>
	          </td> 
	          <td align='center'>
	          	<h:hidden iterateId="id1" property="agoapplytime"/>
	            <b:write iterateId="id1" property="agoapplytime" formatPattern="yyyy-MM-dd" />
	            <input type="hidden" name="ydBgWorkclothesDetails[<b:write property='index' scope='p'/>]/agoapplytime" value="<b:write property='agoapplytime' iterateId='id1'/>"/>
	          </td> 
	          <td align='center'>
	            <b:write iterateId="id1" property="applytime" formatPattern="yyyy-MM-dd"/>
	          </td> 	        
	           <!-- YD_ZB_XZGFTJY2  总部行政部工服统计员 20150630wxr YD_DQ_HQCLY、YD_ZZ_HQCLY分拨中心、省级后勤处理员-->
	          <l:in property="activityDefID" targetValue="YD_ZB_XZGFTJY3,YD_ZB_XZGFTJY2,YD_ZB_XZGFTJY1,YD_DQ_HQCLY,YD_ZZ_HQCLY">
	           <td align='center'>
	           	<b:write iterateId="id1" property="prices"/>
	           	<input type="hidden" name="ydBgWorkclothesDetails[<b:write property='index' scope='p'/>]/prices" value="<b:write property='prices' iterateId='id1'/>"/>
	          </td> 
	          
	          
	          
          	  <td align='center'>
	          	 <b:write property="usenum" iterateId="id1" />
	          </td>
	          <td align='center'>
	            <d:write  property="usetype" iterateId="id1" dictTypeId="YD_ZB_USE_TYPE" />
	          </td>
	          <td align='center'>
	          	 <b:write property="remark" iterateId="id1" />
	          </td>
	          
	          
	          
	          <td align='center'>
	          		<h:text iterateId="id1" name="ydBgWorkclothesDetails/koukuanmoney" size="6" property="koukuanmoney" validateAttr="allowNull=false;type=double;fracDigit=2;totalDigit=20;" indexed="true" />
	          </td> 
	          </l:in> 
	        </tr>
	      </l:iterate>
	    </table>	    	     
	  </w:panel>	 	 	 
 
	<%@ include file="/comm/common/jsp/commFileList.jsp"%>
	<table align="center" border="0" width="100%" class="form_table">
	<tr class="form_bottom">
		<td colspan="4">
		<input type="button" id="submit_id" value="保存" onclick="submitUpdateForm()" class="button">
		<input
					type="button" id="goback_id" value="重置"
					onclick="chongzhi()" class="button" /></td>
	</tr>
</table>

	<!--<iframe name="_result1" style="display:none"></iframe>-->
</h:form>

<script type="text/javascript">
   var processid='<b:write property="ydbgworkcloth/processinstid"/>'; 
      
   // $name("ydfdbkkuan/processinstid").value=processid; //流程号 
	var tijiaoBtn;
	var huituiBtn;
	try{
		tijiaoBtn = parent.parent.window.$id("tijiao");
		tijiaoBtn.disabled = true;
		huituiBtn = parent.parent.window.$id("huitui");
		huituiBtn.disabled = true;
	}catch(e){
	
	}
  
   function submitUpdateForm(){
    var form = $name("commit_form"); //获取表单对象  
    if(!checkForm(form)){
		return;
	}
	if(!confirm("确认提交数据？")){
		return;
	}     
	$name("ydbgworkcloth/processinstid").value=processid; 
     var mAjax = new Ajax("com.yd.soa.bpsbangong.workclothes.workclothesbizs.saveCommitInfo.biz"); 
   // mAjax.addParam("_random",Math.random());
	 mAjax.submitForm(form);
	//返回值 
	 var success = mAjax.getValue("root/data/success"); 	 
	 if(success=='1'){	  
	   	var txtArrs = document.getElementsByTagName('input');
		 for(var i=0; i<txtArrs.length; i++){	 
		   var txt =  txtArrs[i];
		  if(txt.type == 'text'){		   
		    txt.disabled = true;
		   }
  	    }	
		  alert("数据保存成功，请提交审批表单。");
		  tijiaoBtn.disabled = false;
		  $id("submit_id").disabled = true;		  
	 }else{
	    alert("保存数据失败，请重新尝试...");
		tijiaoBtn.disabled = true;
		// $id("itfzr_clyj").disabled = false;
		$id("submit_id").disabled = false;   
		chongzhi();   //重置  	 
	 }	 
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
  	    $id("submit_id").disabled = false;  //可提交 
  	    tijiaoBtn.disabled = true; 
  }
   	           	   
   function getkou(){
  	var tabl =  $id("tabid");
  	if(tabl.rows.length==1) return;
	var jine = $name("ydBgWorkclothesDetails[1]/koukuanmoney").value ;
	if(jine =="") {
		getkoukuan();
		
	} 
	
  }	    	    
  window.onload = getkou;
  
  function xiangchaTiansu(agoapply){
  	var  nowDate = new Date();
    s1 = new Date(agoapply.replace(/-/g, "/"));
    var times = nowDate.getTime() - s1.getTime();
    var days = parseInt(times / (1000 * 60 * 60 * 24));
    return days;
  }

  
<%--   //填充入库数量 
 function cameinnumvalue(idnum){
   // alert( jQuery("#cameinnum_"+idnum).val()+"dd"+jQuery("#applycountid_"+idnum).val());
   // ydBgWorkclothesDetails/applycount
   // ydBgWorkclothesDetails/lingyongtype 
   // ydBgWorkclothesDetails/cameinnum 
   var lingyongval=$name("ydBgWorkclothesDetails["+idnum+"]/lingyongtype").value; 
   
  if(lingyongval=='1'||lingyongval=='2'){     
   var applynum=$name("ydBgWorkclothesDetails["+idnum+"]/applycount").value;//申请数量 
   applynum=parseInt(applynum);//申请数量 
   //入库数量根据申领数量自动显示。
   $name("ydBgWorkclothesDetails["+idnum+"]/cameinnum").value=applynum; 
   // kucnunshuliangid 库存数量 nowtotal 
   var kucunsl= $name("ydBgWorkclothesDetails["+idnum+"]/nowtotal").value;
   kucunsl=parseInt(kucunsl);//库存数量
   //申领数量小于或等于库存数量时，领用类型为“库存内”
   if(applynum<=kucunsl){     
     $name("ydBgWorkclothesDetails["+idnum+"]/lingyongtype").value='1';
     }else {  
     // 领用类型为“库存外"      
     $name("ydBgWorkclothesDetails["+idnum+"]/lingyongtype").value='2';
     }  
   }
 }--%>
</script>

</body>
</html>