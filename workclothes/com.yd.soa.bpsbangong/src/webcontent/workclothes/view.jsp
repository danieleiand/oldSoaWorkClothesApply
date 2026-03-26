<%@page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8"%>
<%@include file="/common.jsp"%>
<h:script src="/ydsoacomm/jquery/jquery-1.7.1.min.js" />
 <!-- js -->
<html>
<head>
<script>
 //jQuery防止冲突，必须放置在第一行
jQuery.noConflict();
var paramStr="";
</script>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
<title>工作服申领详情</title>

</head>
<body>
<e:datasource name="ydbgcloth" type="entity" path="com.yd.soa.bpsbangong.workclothes.workclothdata.YdBgWorkclothes" />

<h:form name="commit_form" enctype="multipart/form-data"
	action="com.yd.soa.bpsbangong.workclothes.workclothapprove.flow" method="post" >
  <!--提交表单 -->    
     <h:hidden property="ydbgworkcloth/processinstid" />
 
   <input type="hidden" name="_eosFlowAction" id="form_action" value="toexecelview">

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
		       <td class="form_label">详细收货地址</td> 
				<td colspan="3"> <b:write property="ydbgworkcloth/address" /></td>							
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
					<h:textarea property="ydbgworkcloth/applyreason" readonly="true"  style="width: 75%; height: 60"/>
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
	  <tr>
	    <td class="form_label" width="15%">发货单号</td>
		<td colspan="1" width="35%"> 				
		   <h:textarea property="ydbgworkcloth/fahuodanhao" readonly="true"  />     			 	
		</td>
	   </tr>	
	 </table>	
	</w:panel>
  </l:notEmpty>
  
 <l:notEmpty property="ydbgworkcloth/shouhuoinfo" >
  <w:panel title="收货人填写" id="shouhuo_id">
   <table align="center" border="0" width="100%" class="form_table">		 	 	 
	  <tr>
	    <td class="form_label" width="15%">收货说明</td>
		<td colspan="3" width="85%"> 				   
				 <h:textarea   property="ydbgworkcloth/shouhuoinfo" readonly="true"  style="width: 75%; height: 60" /> 
		</td>
	  </tr>
	 </table>
  </w:panel>
 </l:notEmpty>
 
 <l:notEmpty property="ishavevalue">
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
	     
         <l:iterate id="idhuizong" property="ydbgworkcloth/ydBgWorkclothesHuizongs" indexId="index"  >
	      <tr>
    
	       <l:notEmpty  property="ishavevalue" >
	         <td align='center'>
	            <b:write property='index' scope='p'/>    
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
		           <l:equal property="activityDefID" targetValue="YD_ZB_PXFZBFZR">
		            	<l:equal property="type" targetValue="update">
		            		<h:text iterateId="idhuizong" property="applytotalnum" onblur='cameinnumvalue(this)' />
		            	</l:equal>
		            	<l:notEqual property="type" targetValue="update">
		            		<b:write iterateId="idhuizong" property="applytotalnum"/>
		            	</l:notEqual>
		           </l:equal>
		           <l:notEqual  property="activityDefID" targetValue="YD_ZB_PXFZBFZR">
		           		<b:write iterateId="idhuizong" property="applytotalnum"/>
		           </l:notEqual>
	          </td> 
	           <td align='center'>
	            <d:write  property="lingyongtype" iterateId="idhuizong" dictTypeId="YD_BG_GZF_LINGYONGTYPE"/>	            
	          </td> 
	        </l:notEmpty>       
	        </tr>	           
	     </l:iterate>
	     	<l:equal property="activityDefID" targetValue="YD_ZB_PXFZBFZR">
	        	<l:equal property="type" targetValue="update">
			        <tr class="form_bottom">
			          <td colspan="17">
			          	<input type="button" id="push_order_id" value="推送订单" onclick="pushOrder();" class="button">
			          	<input type="button" id="submit_id1" value="保存" onclick="saveData()" class="button"  >
			          </td>
			        </tr>  
		        </l:equal>
	        </l:equal>		         			    		        	         
	    </table>	    	     
	  </w:panel>     
 </l:notEmpty>		        
	
	 <w:panel id="list_pal" width="100%" title="工作服申请详情">
	 <w:checkGroup id="xqgroup">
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
		           	   
	       	  <th width="10%">单价</th>
	       	  
		       <l:equal property="activityDefID" targetValue="handler">
		       	 <l:equal property="condition" targetValue="4">
			       	<th width="4%">实发数量</th>
			        <th width="4%">领用状态</th>
			        <th width="6%">备注</th>
		       	 </l:equal>
		       </l:equal>
		       <l:in property="activityDefID" targetValue="YD_ZB_PXFZBFZR,YD_ZB_CKGLZFHY,YD_ZB_XZGFTJY2,YD_ZZ_HQCLY,YD_DQ_HQCLY,YD_ZB_SHR,YD_ZB_SHR2,YD_ZB_FZGSZHGLBRY">
		        <th width="4%">实发数量</th>
		        <th width="4%">领用状态</th>
		        <th width="6%">备注</th>
		       </l:in>
		        
     	     <l:notEmpty  property="prices">
	       	    <th width="10%">扣款金额</th>
	       	 </l:notEmpty>	  	       	   
		    </tr>			 		    		    
		    <l:iterate property="ydbgworkcloth/ydBgWorkclothesDetails" indexId="index" id="id1">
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
	          <td align='center'>
	            <b:write iterateId="id1" property="prices"/>
	          </td>
	          
	          
	          <l:in property="activityDefID" targetValue="YD_ZB_PXFZBFZR">
	          	<l:equal property="type" targetValue="update">
		          <td align='center'>
		          	 <h:hidden property="menupkid" id="uid"  iterateId="id1"/>
		          	 <h:text property="usenum" id="unum" iterateId="id1" onblur="trimspace(this);"/>
		          </td>
		          <td align='center'>
		        	<d:select property="usetype" id="utype"  iterateId="id1" dictTypeId="YD_ZB_USE_TYPE" ></d:select>
		          </td>
		          <td align='center'>
		          	 <h:text property="remark" id="uremark" iterateId="id1" onblur="trimspace(this);"/>
		          </td>
		         </l:equal>
	          </l:in>
	           <l:in property="activityDefID" targetValue="YD_ZB_PXFZBFZR,YD_ZB_CKGLZFHY,YD_ZB_XZGFTJY2,YD_ZZ_HQCLY,YD_DQ_HQCLY,YD_ZB_SHR,YD_ZB_SHR2,YD_ZB_FZGSZHGLBRY">
	          	<l:notEqual property="type" targetValue="update">
	          	  <td align='center'>
		          	 <b:write property="usenum" iterateId="id1" />
		          </td>
		          <td align='center'>
		            <d:write  property="usetype" iterateId="id1" dictTypeId="YD_ZB_USE_TYPE" />
		          </td>
		          <td align='center'>
		          	 <b:write property="remark" iterateId="id1" />
		          </td>
		        </l:notEqual>
		       </l:in>
		       <l:equal property="activityDefID" targetValue="handler">
		       	 <l:equal property="condition" targetValue="4">
				      <td align='center'>
			          	 <b:write property="usenum" iterateId="id1" />
			          </td>
			          <td align='center'>
			            <d:write  property="usetype" iterateId="id1" dictTypeId="YD_ZB_USE_TYPE" />
			          </td>
			          <td align='center'>
			          	 <b:write property="remark" iterateId="id1" />
			          </td>
		       	 </l:equal>
		       </l:equal>
	          
	          
             <l:notEmpty  property="prices" >	
	           <td align='center'>
	            <b:write iterateId="id1" property="koukuanmoney"/>
	          </td> 
	        </l:notEmpty> 
	        </tr>
	       </l:iterate>	
	       
	        
	        <l:in property="activityDefID" targetValue="YD_ZB_PXFZBFZR">
	        	<l:equal property="type" targetValue="update">
			        <tr class="form_bottom">
			          <td colspan="17">
			    	   	<input type="button" id="push_order_id" value="推送订单" onclick="pushOrder();" class="button">
			          	<input type="button" id="submit_id" value="保存" onclick="saveData()" class="button"  >
			          </td>
			        </tr>  
		        </l:equal>
	        </l:in>
	       
	       	         			    		        	         
	    </table>
	    </w:checkGroup>	    	     
	  </w:panel>
  		 
	 	 
 
	<%@ include file="/comm/common/jsp/commFileList.jsp"%>

	<iframe name="_result1" style="display:none"></iframe>
</h:form>

<script type="text/javascript">
function getParamStr(){
	var rowlen=$id("tabid").rows.length;
	var celllen=$id("tabid").rows[0].cells.length;
	if(celllen==17 || celllen==16){
		for(var i=1;i<rowlen-1;i++){
			//id、unum、utype、remark：
			paramStr=paramStr+";"+$id("tabid").rows[i].cells[13].getElementsByTagName("input")[0].value+","+$id("tabid").rows[i].cells[13].getElementsByTagName("input")[1].value+","+document.getElementsByTagName("select")[i-1].value+","+$id("tabid").rows[i].cells[15].getElementsByTagName("input")[0].value;
		}
		return paramStr;
	}else{
		return false;
	}
}

  function saveData(){
  		paramStr="";
  		paramStr=getParamStr();
  		paramStr=paramStr.slice(1);
		 var myAjax = new Ajax("com.yd.soa.bpsbangong.workclothes.workclothesbizs.saveDetialData.biz");
		 myAjax.addParam("paramStr",paramStr);
		 myAjax.submit();
		 var resultStr =myAjax.getValue("root/data/resultStr")
         if (resultStr == "1"){
        	 alert("保存成功！");
        	 window.location.reload();
	     }else{
	        alert("保存失败,请联系体系组！");
	        window.location.reload();
	        return false;
	     }
	}
	
	function cameinnumvalue(obj){
		if(obj.value!=0){
			alert("汇总数量只能改为0！");
			obj.value = "";
			return;
		}
	
		//行数
		var rowlen=$id("tabid").rows.length-1;
		//列数
		var celllen=$id("tabid").rows[0].cells.length;
		//当前元素物料编码
		var wlcode = obj.parentNode.parentNode.children[2].innerHTML;
		//变更后的申领总数量
		var slznum = obj.value;
		//入库数量的值跟申领总数量保持一致
		obj.parentNode.parentNode.children[5].innerHTML = slznum;
		
		//详情迭代
  		for(var i=1;i<rowlen;i++){
  			//详情单条数据物料编码
  			var zwlcode = $id("tabid").rows[i].children[9].innerHTML;
  			//alert("wlcode:"+wlcode+",zwlcode:"+zwlcode);
  			//当物料编码匹配上时，详情数量赋值为0
			if(wlcode == zwlcode){
				$id("tabid").rows[i].cells[13].getElementsByTagName("input")[1].value=0;
			}  			
  		}
	}
  
	function updateAppnum(){
	}
	
	function pushOrder(){
		var lch = $name("ydbgworkcloth/processinstid").value;
		if(lch){
			var myAjax1 = new Ajax("com.yd.soa.bpsbangong.materialapply.MApply.workclothesOrderTuSong.biz");
			myAjax1.addParam("processInstID",lch);
			myAjax1.submit();
			alert("已推送，请前往物料系统查看订单信息!");
		}

	}
</script>

</body>
</html>