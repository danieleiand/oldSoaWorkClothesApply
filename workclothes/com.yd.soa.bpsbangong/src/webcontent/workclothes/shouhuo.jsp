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
<title>收货员页面</title>

</head>
<body>
<e:datasource name="ydbgworkcloth" type="entity" path="com.yd.soa.bpsbangong.workclothes.workclothdata.YdBgWorkclothes" />
 
<h:form name="commit_form" action="" checkType="blur" method="post" onsubmit="return checkForm(this);">	
  <!--提交表单 -->    
     <h:hidden property="ydbgworkcloth/processinstid" />
     <h:hidden property="ydbgworkcloth/id" />
 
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
				<td colspan="3"> 
				<font style="color:red" > 1、工服申领补贴标准及管理详见实施细则；<br/>2、申领流程发起即确认按类型数量扣款；<br/>3、工服类型数量仅流程发起人能修改；<br/>4、申领属于库存外的由总部仓库发货；<br/>5、仓库发货，收货人十日内办理流程收货手续；否则，加处考核50元/次。</font>
				
				</td>
			</tr>
			<tr>
			  <td class="form_label">
					申请原因说明
				</td>
				<td colspan="3">
					<h:textarea property="ydbgworkcloth/applyreason" readonly="true" />
				</td>
			</tr>
		</table>		
	</w:panel>
	
     <l:equal property="ydbgworkcloth/iskaipiao" targetValue="1">
		 <w:panel title="总部仓库管理组审核填写" id="cangku_id">
		  <table align="center" border="0" width="100%" class="form_table" id="tableid_fh">	  
		  <tr>
		    <td class="form_label" width="15%">选择开票员</td>
			<td colspan="3" width="85%"> 				   
				 <b:write property="ydbgworkcloth/kaipiaoyuanname"/>
			</td>
		  </tr>	 
		 </table>
		</w:panel>
    </l:equal>
    
    <l:notEmpty property="ydbgworkcloth/fahuorenname" >
	<w:panel title="总部仓库管理组发货员填写" id="fahuo_id">
	 <table align="center" border="0" width="100%" class="form_table" id="tableid_fh">	   	
	  <tr >
	    <td class="form_label" width="15%">发货人</td>
		<td colspan="1" width="35%"> 
		  <b:write property="ydbgworkcloth/fahuorenname"/>			    
		</td>	  
	    <td class="form_label" width="15%">收货人</td>
		<td colspan="1" width="35%"> 			
				<b:write property="ydbgworkcloth/shouhuorenname"/>					  
		</td>
	  </tr>	 
	 <!-- <l:notEmpty property="ydbgworkcloth/fahuodanhao"> </l:notEmpty>-->
	  <tr>
	    <td class="form_label" width="15%">发货单号</td>
		<td colspan="1" width="35%"> 				
		   <h:textarea property="ydbgworkcloth/fahuodanhao" readonly="true" />     			 	
		</td>
	   </tr>	
	 
	 </table>	
	</w:panel>
  </l:notEmpty>
  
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
	     
         <l:iterate id="idhuizong" property="ydbgworkcloth/ydBgWorkclothesHuizongs" indexId="indexhz"  >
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
		    <%-- <l:notEmpty property="ishavevalue">		     
		        <th width="6%">期初数量</th>		        
		        <th width="6%">期初日期</th>	
		        <th width="4%">入库数量</th>	
		        <th width="6%">入库日期</th>	
		        <th width="4%">入库员</th>	
		        <th width="6%">库存数量</th>			        
		        <th width="6%">库存地点</th>	
	       	    <th width="10%">领用类型</th>	
	       	 </l:notEmpty>	--%>
	       	    <!-- YD_ZB_XZGFTJY2  总部行政部工服统计员 activityDefID -->	       	 
	       	    <th width="4%">单价</th>
	       	    
	       	    
	       	    <th width="4%">实发数量</th>
		        <th width="4%">领用状态</th>
		        <th width="6%">备注</th>
		        
		        
       	     <l:notEmpty   property="prices" >
	       	    <th width="6%">扣款金额</th>   
	       	  </l:notEmpty>	
		      </tr>			      	    	
           <l:iterate property="ydbgworkcloth/ydBgWorkclothesDetails" indexId="index" id="id1" >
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
	            <b:write iterateId="id1" property="ruzhitime"/>
	          </td>
	         <!-- <td>
	            <d:write  property="gongfutypename" iterateId="id1" dictTypeId="YD_BG_GZF_WORKCLOTH"/>
	          </td>-->
	           <td align='center'>
	            <d:write  property="gongfuchima" iterateId="id1" dictTypeId="YD_BG_GZF_CHIMA"/>
	          </td>	
	          <td align='center'>
	            <d:write  property="usertype" iterateId="id1" dictTypeId="YD_ISOPT"/>
	          </td>	           
	            <td align='center'>
	            <b:write iterateId="id1" property="wuliaocode"/>
	          </td> 
	           <td align='center'>
	            <b:write iterateId="id1" property="applycount"/>
	          </td> 
	            <td align='center'>
	            <b:write iterateId="id1" property="agoapplytime" formatPattern="yyyy-MM-dd" />
	          </td> 
	           <td align='center'>
	            <b:write iterateId="id1" property="applytime" formatPattern="yyyy-MM-dd"/>
	          </td> 
	          <!-- 不为空的时候 -->
	      <%--  <l:notEmpty  property="ishavevalue" >	          	          
	          <td align='center'>
	            <b:write iterateId="id1" property="agototal"/>
	          </td> 
	           <td align='center'>
	            <b:write iterateId="id1" property="agotime" formatPattern="yyyy-MM-dd"/>
	          </td> 
	           <td align='center'>
	            <b:write iterateId="id1" property="cameinnum"/>
	          </td> 
	           <td align='center'>
	            <b:write iterateId="id1" property="cameintime" />
	          </td> 
	           <td align='center'>
	            <b:write iterateId="id1" property="cameinusername"/>
	          </td> 
	           <td align='center'>
	            <b:write iterateId="id1" property="nowtotal"/>
	          </td> 
	            <td align='center'>
	            <b:write iterateId="id1" property="cameinaddress"/>
	          </td> 
	            <td align='center'>
	            <d:write  property="lingyongtype" iterateId="id1" dictTypeId="YD_BG_GZF_LINGYONGTYPE"/>	            
	          </td> 
	        </l:notEmpty>--%>
	           <!-- YD_ZB_XZGFTJY2  总部行政部工服统计员  -->	         	                    
	          <td align='center'>
	            <b:write iterateId="id1"  property="prices"  /> 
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
	          
	          
             <!-- 不为空的时候 -->		          
	         <l:notEmpty property="prices" >	
	          <td align='center'>
	            <b:write iterateId="id1"   property="koukuanmoney"  />
	          </td> 
	        </l:notEmpty>
	        </tr>
	      </l:iterate>
	    </table>	    	     
	  </w:panel>	 	 	 
 
	<%@ include file="/comm/common/jsp/commFileList.jsp"%>
  <w:panel title="收货人填写" id="shouhuo_id">
   <table align="center" border="0" width="100%" class="form_table">		 	 	 
	  <tr>
	    <td class="form_label" width="15%">收货说明</td>
		<td colspan="3" width="85%"> 				   
				 <h:textarea validateAttr="maxLength=300;allowNull=false;"  property="ydbgworkcloth/shouhuoinfo" style="width: 75%; height: 60" /><font style="color: red">&nbsp;*不大于300字</font>  
		</td>
	  </tr>
	<tr class="form_bottom">
		<td colspan="4">
		<input type="button" id="submit_id" value="保存" onclick="submitUpdateForm()" class="button">
		<input
					type="button" id="goback_id" value="重置"
					onclick="chongzhi()" class="button" /></td>
	</tr>
  </table>
 </w:panel>
	<!--<iframe name="_result1" style="display:none"></iframe>-->
</h:form>

<script type="text/javascript">
   // var processid='<b:write property="ydbgworkcloth/processinstid"/>';    
   // $name("ydfdbkkuan/processinstid").value=processid; //流程号 
	var tijiaoBtn;
	try{
		tijiaoBtn = parent.parent.window.$id("tijiao");
		tijiaoBtn.disabled = true;
	}catch(e){
	
	}
  //提交表单 
  function submitUpdateForm(){    				  
     var form = $name("commit_form"); //获取表单对象 
     if(!checkForm(form)){ 
		return;
	}
	if(!confirm("确认提交数据？")){
		return;
	}     
     var mAjax = new Ajax("com.yd.soa.bpsbangong.workclothes.workclothesbizs.saveMenuInfo.biz"); 
     mAjax.addParam("shenhe",0);//否为审核组人员 
	 mAjax.submitForm(form);
	
	 var success = mAjax.getValue("root/data/success"); 
	 if(success=='1'){	  	    
		   alert("数据保存成功，请提交审批表单。");	
		   tijiaoBtn.disabled = false;
	       $id("submit_id").disabled = true;	
	         $name("ydbgworkcloth/shouhuoinfo").disabled = true;//收货说明	 	  
	  }else{
	    alert("保存数据失败，请重新尝试...");
		tijiaoBtn.disabled = true;
		$id("submit_id").disabled = false;   
	    $name("ydbgworkcloth/shouhuoinfo").disabled = false;//收货说明	 
	  } 		
   }
    
  //重置 
  function chongzhi(){    	   
  	    $id("submit_id").disabled = false;  //可提交 
  	    tijiaoBtn.disabled = true;  	   
 	    $name("ydbgworkcloth/shouhuoinfo").disabled = false;//收货说明
  	    
  }
  
</script>

</body>
</html>