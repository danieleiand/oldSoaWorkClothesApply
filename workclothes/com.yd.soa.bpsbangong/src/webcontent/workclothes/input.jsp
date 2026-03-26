<%@page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8"%>
<%@include file="/common.jsp"%>
<%@page import="com.eos.runtime.core.ApplicationContext"%> <!-- 导出模板 -->

<html>
<head> 
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
<title>工作服申领流程基本信息</title>
<h:css href="/ydsoacomm/scripts/OwesAutoComplete.css" />
<h:script src="/ydsoacomm/scripts/OwesAutoComplete.js" />
<h:script src="/ydsoacomm/flashupload/flashupload.js" /> 
<h:script src="/ydsoacomm/jquery/jquery-1.7.1.min.js" />

<!-- 工作服申领js -->
<h:script src="/bpsbangong/workclothes/js/workclothesInfo.js" />


<script type="text/javascript">
 //jQuery防止冲突，必须放置在第一行
 jQuery.noConflict();
 //flash上传的，参数配置
 var path = "apply";											//附件上传的路径（手动配置）
 var filetype = "workflow";									//文件上传所属区分类型（手动配置）
 var fileAllowNull = true;									//附件是否允许为空，true:可以空；false:不可以空（手动配置） 
 var btnIds = "submit_id,goback_id";							//在点击“提交”时，需要禁用的按钮ID,不包括上传表单里的“添加”、“删除”（手动配置）
 // var fileListSize="<b:size property='fileList' />" ;         // 附件数组   

 var app_name_save = "<%=request.getContextPath()%>";		//项目名称获取
 var relationId = "<b:write property='relationId'/>";		//relationId
	
 //flash上传的，参数配置
 var path = "apply";										//附件上传的路径（手动配置）
 var filetype = "workflow";									//文件上传所属区分类型（手动配置）
 var fileAllowNull = true;									//附件是否允许为空，true:可以空；false:不可以空（手动配置） 
 var btnIds = "submit_id,goback_id";							//在点击“提交”时，需要禁用的按钮ID,不包括上传表单里的“添加”、“删除”（手动配置）
 //  var fileListSize="<b:size property='fileList' />" ;         // 附件数组   
 var selforgtype="<b:write property='emp/orgtype'/>"; //所属单位
 var times="<b:write property='ydbgworkcloth/appdate' />"; // 当前部时间 
 var applyusername="<b:write property='ydbgworkcloth/applyusername' />";//申请人  
 var address="<b:write property='ydbgworkcloth/applyunit' />"; //地址
 var orgseq="<b:write property='emp/orgseq' />";//orgseq 
 var applyuserids="<b:write property='ydbgworkcloth/applyuserid' />"; 
 var orgid="<b:write property='emp/orgid' />"; 
  var kindStr = "<b:write property='kindStr'/>";  
 // var userID='<b:write property="userObject/userId" scope="session" />'; 
//  alert("orgseq:"+orgseq+" ");
 
 
 var companyid="<b:write property='org/companyid' />"; 

  //验证表单
  function checkFormBeforeSubmit(){     
  
  	 if(selforgtype!=1){   
  	if(!versionnumber()){
  	alert("申领总数量之和与申领数量之和不相等，不允许提交，请检测！");
  	return;
  	}
  	}
  	var processinstid=$name("ydbgworkcloth/processinstid").value;
  
  	if(processinstid==""||processinstid==null)
  	{
  	  	if(selforgtype!=1)
	  	{
	  			var lingyongType;
		  		for(var k=1;k<fenbomaxIndex+1;k++){
		           var wlobj=$name("ydbgworkcloth/ydBgWorkclothesHuizongs["+k+"]/lingyongtype");// 库存内外
		           var code = "";
		           if(wlobj!=null)var code=wlobj.value; //获取物料编码 
		           if(code!=""){
		           		if(lingyongType==null){//第一个给领用类型
		           			lingyongType = code;
		           		}else{
		           			if(code!=lingyongType){
								alert("“库存内”和“库存外”不能同时存在一个流程中，请分开提交！");  
								return false;         			
		           			}
		           		}
		           		
		           }
		      	}
		      	var mAjax = new Ajax("com.yd.soa.bpsbangong.workclothes.workclothesbizs.isFaqi.biz"); 	
					mAjax.addParam("companyid",companyid);
					mAjax.submit();
					var result=mAjax.getValues("root/data/result");
				   if(result=="true")
				   {
				   		alert("有未结束的工作服流程，请到我发起过的流程中查看！");
				   		return false;
				   
				   }      
	  		  	
	  	}

  	}


         
  	/**
 	 * 进行表单验证
	 */	 
    var mTable = $id("tabid");
	var mTrs = mTable.getElementsByTagName("tr");
	var mTrLength = mTrs.length;
	
	if(mTrLength < 3){
		alert("请至少添加一行详情..."); 
		return false;
	} 	  	
	 
	
	var flag = true;
	var k=0;//标记工服类型
	var cv=0;//标记申请数量	
	var wlcodes=0;
	// gongzfchimaid
	var gongzfchimaido = jQuery('td select[id^=gongzfchimaid]'); 
	 jQuery(gongzfchimaido).each(function(i){
	 //alert(jQuery(this).find("option:selected").val());
	 //alert("11:"+jQuery(this).find("option:selected").parent().parent().siblings().html());
	  var valcount=1;
	   var wlcodeval=0;
	   
	 var cin = jQuery(this).find("option:selected").parent().parent().siblings();
	 // var gzfchima = jQuery(cin).eq(6).find("select option:selected").val();//工服类型
	 var gzfchima = jQuery(this).find("option:selected").val();//工服类型
	 //alert("22:"+jQuery(cin).eq(6).find("select option:selected").val());
	 var utype = jQuery(cin).eq(7).find("select option:selected").val();//员工类选
	 var wlcodeobj = jQuery(cin).eq(8).find("span");//物料编码
	 if(wlcodeobj!=null){
	       wlcodeval=jQuery(wlcodeobj).text();//物料编码知道 
	       if(wlcodeval==""||wlcodeval==null)wlcodes++;	//物料编码没有 
	   }
	 var vcountobj = jQuery(cin).eq(9).find("input");//申领数量对象
	 if(vcountobj!=null)valcount= jQuery(vcountobj).val();//获取申请数量值
	 if(gzfchima==null||gzfchima=='undefined'||gzfchima ==""||gzfchima==0){
	 alert("第"+(i+1)+"条工作服类型未选择,"+"请选择工作服类型！");
	 	flag = false;
	 return false;
	 }
	  //标记没有 选择的工服类型 
	   if(gzfchima=='0')k++;	 
	  if(valcount==0)cv++;	
	   if(utype=="" ||utype==null ) 
	   {
	   	alert("第"+(i+1)+"条员工类型未选择,"+"请选择员工类型！");
	   	flag = false;
	   	return false;
	   } 
	   	if(cv>0){
	  alert("第"+(i+1)+"条"+"申领数量填入大于0的数字!");
	  cv = 0;
	  	flag = false;
	  return false;      	      	   
	}
	if(wlcodes>0){
	  alert("第"+(i+1)+"条"+"申请工作服物料编码不能为空!请联系体系组维护!");
	  	flag = false;
	  return false;
	} 
  });
  /**
  
  for(var i=1;i<=gongzfchimaido.length;i++){
	     var gzfchima= jQuery(gongzfchimaido)[i];
	     alert(gzfchima);
	    var gzfchima=jQuery("#gongzfchimaid"+i).val();//工服类型 尺码 gongzfchimaid  
	   /var vcountobj=$name("ydbgworkcloth/ydBgWorkclothesDetails["+i+"]/applycount");//对象
	   var wlcodeobj=$name("ydbgworkcloth/ydBgWorkclothesDetails["+i+"]/wuliaocode");//物料对象
	   var valcount=1;//获取申请数量值
	   var wlcodeval=0;
	   if(vcountobj!=null)valcount= vcountobj.value;//获取申请数量值
	   if(wlcodeobj!=null){
	       wlcodeval=wlcodeobj.value;//物料编码知道 
	       if(wlcodeval==""||wlcodeval==null)wlcodes++;	//物料编码没有 
	   }	   
	   //标记没有 选择的工服类型 
	   if(gzfchima=='0')k++;	 
	   if(valcount==0)cv++;	 
	   if(jQuery("#usertype"+i).val()=="" ||jQuery("#usertype"+i).val()==null ) 
	   {
	   	alert("请选择员工类型！");
	   	return false;
	   }  
	}
  
  **/

	//if(k>0){
	  // alert("请选择工服类型!");
	 // return ;      	      	   
	//}
	if(!flag){
	return false;
	}
    return checkForm($name("query_form"));
        
 } 
 

</script>

<h:script src="/ydsoacomm/flashupload/flashupload_comm.js"></h:script>

</head>
<body>
<e:datasource name="ydbgworkcloth" type="entity" path="com.yd.soa.bpsbangong.workclothes.workclothdata.YdBgWorkclothes" />


<dataform id="4054dd5f-6d45-4638-a8e6-a7a3d7001f50">
 
 
<h:form name="query_form" enctype="multipart/form-data" action="com.yd.soa.bpsbangong.workclothes.workclothesapply.flow" method="post" onsubmit="return checkForm(this);">
	<h:hidden name="clock" property="version" scope="flow" />
	<h:hidden property="ydbgworkcloth/id" />
	<h:hidden property="ydbgworkcloth/appno" />
	<h:hidden property="ydbgworkcloth/processinstid" />
	<h:hidden property="workItemID" />	
	<h:hidden name="oaapplyinfo/APPCATE" property="helptopic/appcate" /><!-- 流程类别 -->
	<h:hidden property="relationId" name="oaapplyinfo/RELATIONID" />
	<input type="hidden" name="_eosFlowAction" value="save"  />

	<h:hiddendata property="criteria" />
	<h:hidden property="page/begin" />
	<h:hidden property="page/length" />
	<h:hidden property="page/isCount" />
	
	<%@ include file="/comm/helptopic/helptopicView.jsp"%>
	<w:panel id="panel1" width="100%" title="工作服申请表">
		<input type="hidden" id="t_rownum" value="1">
		<table align="center" border="0" width="100%" class="form_table" id="form_table">
			<tr>
				<td class="form_label" width="15%">经办人(填表人)</td>
				<td colspan="1" width="35%"><h:hidden
					property="userObject/userId" name="ydbgworkcloth/handlerid"
					scope="session" /> <h:text property="userObject/userName" onblur="trimspace(this);"
					name="ydbgworkcloth/handlername" scope="session" readonly="true"
					onfocus="this.blur()" /></td>
				<td class="form_label" width="15%">申请人</td>
				<td colspan="1" width="35%"><h:text
					property="ydbgworkcloth/applyusername" validateAttr="allowNull=false" onblur="trimspace(this);"
					readonly="true" onfocus="this.blur()" /> <w:lookup
					name="lookupName"
					lookupUrl="com.yd.soa.comm.org.SelectEmpsExt.flow" height="470"
					width="450" dialogTitle="选择申请人" style="width: 0px"
					onReturnFunc="returnFunc1">
					<h:param name="maxLength" value="1" />
					
				</w:lookup> <script type="text/javascript">
				function returnFunc1(args){

					if(null != args && args.length == 2)
					{
						var employee = args[1][0];
						var uid = employee.userID;//id
						var uname  = employee.empName;//姓名
						$name("ydbgworkcloth/applyunit").value = employee.companyname;//原公司
						$name("ydbgworkcloth/applyuserid").value = employee.userID;//工号
						$name("ydbgworkcloth/applyusername").value = employee.empName;//姓名
						$name("ydbgworkcloth/applyoid").value = employee.orgID;//部门ID
						$name("ydbgworkcloth/applyoname").value = employee.orgName;//所属部门
						$name("ydbgworkcloth/applypid").value = employee.position;//岗位ID
						$name("ydbgworkcloth/applypname").value = employee.positionname;//岗位
						
						companyid=employee.companyid;
						
						orgseq= employee.orgseq;//orgseq 
					 	applyuserids=employee.userID;//工号 							 	 
					 	getAppDate();//最近领用日期
					    			
						applyusername=employee.empName; // 姓名 
						address=employee.companyname;//原公司
						//重新赋值  
 						orgid=employee.orgID;//部门id 
												
					 	
					 	 if("董事会办公室" == employee.orgName ){
					            //alert("6666");
					            getCostCenter1(uid);
						  }else{
						       getCostCenter(uid);
						  }//获取成本中心
					 	
					 	selforgtype=employee.orgtype;//orgtype
					 	hiddenblock();//切换显示    
					 						 	 		
					    checkPower();//检查权限 		
					 	getOrgid();//重新获取单位id					 	 						 
						//最近领用记录 
					    var mAjax = new Ajax("com.yd.soa.bpsbangong.workclothes.workclothesbizs.queryAppDate.biz"); 
					    mAjax.addParam("applyuserid",uid);//人员id 
						mAjax.submit();	
						agodates = mAjax.getValue("root/data/appdate"); 						 						 
						if(agodates==''||agodates=='undefined'||agodates==null)agodates="";						 						
		 			 							 
				 	}
				}
				
					//获取成本中心
					function getCostCenter(uid){					 
					     try{
							//var mAjax = new Ajax("com.yd.soa.bpsbangong.zichanshenqing.ZiChan.getCostCenter.biz");
							var mAjax = new Ajax("com.yd.soa.budget.comm.comm.getCostCenterByPeizhi.biz");
							mAjax.addParam("userid",uid);
							mAjax.submit();
							
							var costCenter = mAjax.getValue("root/data/costCenter");
							//var costCenterDetail = mAjax.getValue("root/data/costCenter");
							var costCenterDetail = mAjax.getValue("root/data/costCenterDetail");
							var applyunit = mAjax.getValue("root/data/applyunit");
							
							if(applyunit == null){
								     applyunit="";
							}
							//alert(costCenter);
							if(null == costCenter){
								$name("ydbgworkcloth/costcenter").value = "";
								$name("ydbgworkcloth/costcenterdetail").value = "";
								$name("ydbgworkcloth/applyunit").value = "";
								//$id("ccspan").innerHTML = "";	
							}else{
								$name("ydbgworkcloth/costcenter").value = costCenter;
								$name("ydbgworkcloth/costcenterdetail").value = costCenterDetail;
								$name("ydbgworkcloth/applyunit").value = applyunit;
								//$id("ccspan").innerHTML = costCenter;								
							}							 
						}catch(e){}
					}
					
					
						//获取成本中心
					function getCostCenter1(uid){
						try{
							var mAjax = new Ajax("com.yd.soa.bpsbangong.zichanshenqing.ZiChan.getCostCenter.biz")
							mAjax.addParam("userid",uid);
							mAjax.submit();
							
							var costCenter = mAjax.getValue("root/data/costCenter");
							var costCenterDetail = mAjax.getValue("root/data/costCenter");
							if(null == costCenter){
								$name("ydbgworkcloth/costcenter").value = "";
								$name("ydbgworkcloth/costcenterdetail").value = "";
								$name("ydbgworkcloth/applyunit").value = "";
								//$id("ccspan").innerHTML = "";	
							}else{
								$name("ydbgworkcloth/costcenter").value = costCenter;
								$name("ydbgworkcloth/costcenterdetail").value = costCenterDetail;
								$name("ydbgworkcloth/applyunit").value = applyunit;
								//$id("ccspan").innerHTML = costCenter;								
							}
						}catch(e){}
					}
				</script> <font style="color: red">&nbsp;*</font></td>
			</tr>

			<tr>
			   <td class="form_label">成本中心</td>
				<td colspan="1"> <span id="ccspan"><h:text property="ydbgworkcloth/costcenter" readonly="true"/></span>
					
					<h:hidden property="ydbgworkcloth/costcenterdetail"/></td>
			   
				<td class="form_label">申请人工号</td>
				<td colspan="1"><h:text property="ydbgworkcloth/applyuserid" onblur="trimspace(this);"
					readonly="true" onfocus="this.blur()" /></td>				
			</tr>
			<tr>
			   <td class="form_label">申请人单位</td>
			   <td colspan="1"><h:text property="ydbgworkcloth/applyunit" readonly="true" onfocus="this.blur()" onblur="trimspace(this);"/></td>			    
				
				 <td class="form_label">申请人所属部门</td>
				<td colspan="1"><h:hidden property="ydbgworkcloth/applyoid" /><h:text
					property="ydbgworkcloth/applyoname" readonly="true" onfocus="this.blur()" onblur="trimspace(this);"/></td>		      				
			</tr>
		    <tr>	      		      
		        <td class="form_label">申请人所属岗位</td>
				<td colspan="1"><h:hidden property="ydbgworkcloth/applypid" /><h:text
					property="ydbgworkcloth/applypname" readonly="true" onfocus="this.blur()" onblur="trimspace(this);"/></td>
				       					
					<td class="form_label">申请日期</td>
				<td colspan="1"><w:date property="ydbgworkcloth/appdate" 
					allowNull="false" format="yyyy-MM-dd HH:mm:ss" id="ydbgworkcloth/appdate"
					submitFormat="yyyy-MM-dd HH:mm:ss"  /><font style="color: red">&nbsp;*</font></td>					
		    </tr>			
			<tr>
				<td class="form_label">紧急程度</td>
					<td colspan="1">
						<d:select property="ydbgworkcloth/jinjichengdu"  dictTypeId="YD_CW_ZC_URGENCY_DEGREE" ></d:select>
					</td>	
				 
				<td class="form_label">要求到货时间</td>
				<td colspan="1"><w:date property="ydbgworkcloth/yaoqiudate" 
					allowNull="false" format="yyyy-MM-dd HH:mm:ss" id="ydbgworkcloth/"
					submitFormat="yyyy-MM-dd HH:mm:ss" 
					 /><font style="color: red">&nbsp;*</font></td>			
				
			</tr>
			
			<tr>
				<td class="form_label">
					详细收货地址
				</td>
				<td colspan="3">
					<h:text property="ydbgworkcloth/address"  validateAttr="allowNull=false;maxLength=300;" style="width: 75%; height: 25"/>
					<font style="color: red">&nbsp;*（不大于300字）</font>
				</td>
			</tr>
			
			<tr>
			   <td class="form_label">领用说明</td><!-- maxLength=11;minLength=11; -->
				<td colspan="3">
				<h:hidden property="ydbgworkcloth/lingyongexplan" 
				    value= " \<font style='color:red' \> 1、工服申领补贴标准及管理详见实施细则；\<\/font\>"/> 
					<font style="color:red" > 1、工服申领补贴标准及管理详见实施细则；<br/>2、申领流程发起即确认按类型数量扣款；<br/>3、工服类型数量仅流程发起人能修改；<br/>4、申领属于库存外的由总部仓库发货；<br/>5、仓库发货，收货人十日内办理流程收货手续；否则，加处考核50元/次。</font>
				</td>
			</tr>
			<tr>
				<td class="form_label">
					申请原因说明
				</td>
				<td colspan="3">
					<h:textarea property="ydbgworkcloth/applyreason" validateAttr="allowNull=false;maxLength=300;"
					style="width: 75%; height: 60"/>
					<font style="color: red">&nbsp;*（不大于300字）</font>
				</td>
			</tr>			 		 	
 	
	  	<%--<tr>
			<td class="form_label" rowspan="2" >附件</td>
			<td colspan="3"><font style="color: red">（单个文件<script
					type="text/javascript">document.write(fileMaxSize)</script>M以内,总大小<script
					type="text/javascript">document.write(fileAllSize)</script>M以内,限doc/docx/xls/xlsx/ppt/pptx/txt/jpg/gif/png/rar/zip格式）</font>
			</td>
		</tr>
		<tr>
			<td colspan="3">
				<div style="display: inline">
					<div style="float: left"><object
						classid="clsid:d27cdb6e-ae6d-11cf-96b8-444553540000"
						codebase="<%=request.getContextPath()%>/ydsoacomm/flashupload/flash_upload.cab#version=9,0,0,0"
						width="550" height="20" id="flashUpload" align="middle">
						<param name="movie"
							value="<%=request.getContextPath()%>/ydsoacomm/flashupload/flash_upload.swf" />
						<param name="allowScriptAccess" value="always" />
						<param name="swLiveConnect" value="true" />
						<param name="wmode" value="opaque" />
						<embed
							src="<%=request.getContextPath()%>/ydsoacomm/flashupload/flash_upload.swf"
							width="550" allowScriptAccess="always" height="20"
							name="flashUpload" align="middle"
							type="application/x-shockwave-flash" pluginspage="" wmode="opaque"
							swLiveConnect="true" /></object></div>
					<div style="float: left">
					<input type='button'
						style="height: 20px" value='增加' id="add_btn"
						onclick='AddFileSelectInput_flash("form_table","t_rownum");'
						size="20" class="button">                                                               						 
						</div>
				</div>
			</td>
		</tr>--%>
 	</table>
	</w:panel>	 
	
  <div id='fenbodiv' style="display:none;">
   <w:panel id="idfenbo" title="工作服申请数据汇总">
    <table id="tabidfenboid" align="center" border="0" width="100%" class="EOS_table">   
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
		  <tbody id="fenbotbod" >
				<!-- <tr></tr>-->
		 </tbody> 
    </table>
   </w:panel>	
 </div> 
	
	
	<!-- 导入 -->
	<table align="center" border="0" width="100%" class="form_table" id="excelimport" style="display: none;" >
		<tr height="4%"  >
			<td class="eos-panel-title" colspan="3" >Excel导入</td>
		</tr>
		 <tr>
			<td class="form_label" align="center" width="14%">
				Excel文件：
			</td>
			<td width="50%">
				<div style="display: inline">
				<div style="float: left"><object
					classid="clsid:d27cdb6e-ae6d-11cf-96b8-444553540000"
					codebase="<%=request.getContextPath()%>/ydsoacomm/flashupload/flash_upload.cab#version=9,0,0,0"
					width="550" height="20" id="flashUploadpz" align="middle">
					<param name="movie"
						value="<%=request.getContextPath()%>/ydsoacomm/flashupload/flash_upload1.swf" />
					<param name="allowScriptAccess" value="always" />
					<param name="swLiveConnect" value="true" /><!-- swLiveConnect属性的含义是：指定此参数会让Flash Player在第一次加载时，启动Java，从而使fscommand可以起作用。-->
					<param name="wmode" value="opaque" />
					<embed
						src="<%=request.getContextPath()%>/ydsoacomm/flashupload/flash_upload1.swf"
						width="550" allowScriptAccess="always" height="20"
						name="flashUploadpz" align="middle"
						type="application/x-shockwave-flash" pluginspage="" wmode="opaque"
						swLiveConnect="true" /></object></div>
			</td>
			<td width="30%">
				<script type="text/javascript">
					function printFileName(){
						document.write(encodeURI('工作服申领信息表'));
					}
				</script>                            
               <a href="<%=request.getContextPath()%>/bpsbangong/workclothes/importExcel.xls" target="_blank" class="button"> <p align="center"> <font style="color: red">工作服申领信息批量导入模板下载</font></p></a>
			</td>
		</tr>
		<tr>
			<td colspan="3" align="center">
				<input type="button" class="button" id="btn_upload" value="上传" onclick="subUploadFile()"/><!--上传-->
				<!--<input type="button" class="button" id="reset_file" value="重新上传" onclick="upload_again()"/><!--上传-->
			</td>
		 </tr>
	</table>
	

<!-- 导入 -->
	
	
	
	<w:panel id="showpanel2" title="工作服申请详情"> 
	  <w:checkGroup id="group1">
		    <table id="tabid" align="center" border="0" width="100%" class="EOS_table">  <!-- 手动填写 --> 
		      <tr>
		        <th width="2%">选择</th>
		        <th width="2%">序号</th>
		        <th width="4%">工号</th>
		        <th width="6%">姓名</th>
		        <th width="6%">部门</th>
		        <th width="6%">岗位</th>
		        <th width="6%">入职日期</th>
		        <th width="6%">工服类型</th>  
		        <th width="4%">员工类型</th>
		        <th width="6%">物料编码</th>
                <th width="4%">申领数量(单位"件")</th>
		        <th width="6%">最近领用记录</th>
		        <th width="6%">申领日期</th>
		     
		    <%--    <th id="dividkucun" width="6%" >期初数量</th>		        
		        <th id="dividkucun1" width="6%">期初日期</th>	
		        <th id="dividkucun2" width="4%">入库数量</th>	
		        <th id="dividkucun3" width="6%">入库日期</th>	
		        <th id="dividkucun4" width="4%">入库员</th>	
		        <th id="dividkucun5" width="6%">库存数量</th>			        
		        <th id="dividkucun6" width="6%">库存地点</th>	
	       	    <th id="dividkucun7" width="10%">领用类型</th>--%>	
       	   	        
		      </tr>			      	    	
		    <l:iterate id="idinfo" property="ydbgworkcloth/ydBgWorkclothesDetails" >
		      	<script type="text/javascript">
		         	var xuhao="<b:write property='xuhao' iterateId='idinfo'/>";
		    		var empid="<b:write property='empid' iterateId='idinfo'/>";	
					var empname="<b:write property='empname' iterateId='idinfo'/>";
					var deptname="<b:write property='deptname' iterateId='idinfo'/>";
					var positionname="<b:write property='positionname' iterateId='idinfo'/>";
					var ruzhitime="<b:write property='ruzhitime' iterateId='idinfo' formatPattern='yyyy-MM-dd' />";	
					
					//var gongfutypename="<b:write property='gongfutypename' iterateId='idinfo' />";												    	 
		    	    var gongfuchima="<b:write property='gongfuchima' iterateId='idinfo'/>";
		    	    var usertype= "<b:write property='usertype' iterateId='idinfo'/>";		    	    
		    	    var wuliaocode="<b:write property='wuliaocode' iterateId='idinfo'/>";
		    	    var applycount="<b:write property='applycount' iterateId='idinfo'/>";
		    	    
		    	    var agoapplytime="<b:write property='agoapplytime' iterateId='idinfo' formatPattern='yyyy-MM-dd'/>";
		    	    var applytime="<b:write property='applytime' iterateId='idinfo'/>";
		    	    var agototal="<b:write property='agototal' iterateId='idinfo'/>";
		    	    var agotime="<b:write property='agotime' iterateId='idinfo' formatPattern='yyyy-MM-dd'/>";
		    	    var cameinnum="<b:write property='cameinnum' iterateId='idinfo'  />";
		    	    var cameintime="<b:write property='cameintime' iterateId='idinfo' formatPattern='yyyy-MM-dd' />";
		    	    
		    	    var cameinusername="<b:write property='cameinusername' iterateId='idinfo'/>";
	    	        var nowtotal="<b:write property='nowtotal' iterateId='idinfo'/>";
                    var cameinaddress="<b:write property='cameinaddress' iterateId='idinfo'/>";
		    	    var lingyongtype="<b:write property='lingyongtype' iterateId='idinfo'/>";
	    	        var prices="<b:write property='prices' iterateId='idinfo'/>";
                    var koukuanmoney="<b:write property='koukuanmoney' iterateId='idinfo'/>";	  		    	   		    	     		    	     		    	     	  
		    	                                  	    	            
		    	    trHtmlInit(xuhao,empid,empname,deptname,positionname,ruzhitime,gongfuchima,usertype,wuliaocode,applycount,agoapplytime,applytime,agototal,agotime,cameinnum,cameintime,cameinusername,nowtotal,cameinaddress,lingyongtype,prices,koukuanmoney); 
		    	    		    	   
					// jQuery("#gongzftypeid"+(mIndex-1)).get(0).options[gongfutypename-1].selected=true; 	
					  											    	     		    	     		    	      
		    	     // jQuery("#gongzftypeid"+(mIndex-1)).val(gongfutypename); //工作服类型		
		    	     jQuery("#wlcodeid"+(mIndex-1)).html(wuliaocode);// 物料编码      	   
		    	     jQuery("#gongzfchimaid"+(mIndex-1)).val(gongfuchima);//工作尺码 		
	    	         jQuery("#agoapplytimeid"+(mIndex-1)).html(agoapplytime);// 最近领用日期  
	    	             	     	
		    	     jQuery("#lingyong"+(mIndex-1)).val(lingyongtype);//领用类型		    	       	
					 jQuery("#agonum"+(mIndex-1)).html(agototal); //期初数量
					 jQuery("#agotimeid"+(mIndex-1)).html(agotime);//期初日期
					 jQuery("#cameinnum_"+(mIndex-1)).html(cameinnum);//入库数量 
					// jQuery("#kucnunshuliangid"+(mIndex-1)).html(nowtotal);	//   库存数量 
					 // id='wlcodeid"+mIndex+"'  编码 		    	     
		    	   
		    	    
		    	  </script>  
		      </l:iterate>
		      
		      <l:iterate id="idhuizong" property="ydbgworkcloth/ydBgWorkclothesHuizongs" >
		      	<script type="text/javascript">
		      	    var wlcode="<b:write property='wlcode' iterateId='idhuizong'/>";//物料编码
		    	    var gongfuchima="<b:write property='gongfuchima' iterateId='idhuizong'/>";//工服id 
		    	    var gongfuchimaname="<b:write property='gongfuchimaname' iterateId='idhuizong'/>"; //工服名称 
		    	    
		      	    var agototal="<b:write property='agototal' iterateId='idhuizong'/>";  //期初数量 
		    	    var agotime="<b:write property='agotime' iterateId='idhuizong' formatPattern='yyyy-MM-dd'/>"; // 期初日期
		    	    var applytotalnum="<b:write property='applytotalnum' iterateId='idhuizong'  />";//申领总数量 
		    	    
		    	    var cameintime="<b:write property='cameintime' iterateId='idhuizong' formatPattern='yyyy-MM-dd' />";//入库日期
		    	    var cameinusername="<b:write property='cameinusername' iterateId='idhuizong'/>";//入库员
	    	        var nowtotal="<b:write property='nowtotal' iterateId='idhuizong'/>";//库存数量
                    var cameinaddress="<b:write property='cameinaddress' iterateId='idhuizong'/>";// 地点
		    	    var lingyongtype="<b:write property='lingyongtype' iterateId='idhuizong'/>";//领用类型 
		    	    var hzcameinnum="<b:write property='hzcameinnum' iterateId='idhuizong'/>";// 入库数量 
		    	    
		    	    trInitHuiZong(wlcode,gongfuchima,gongfuchimaname,agototal,agotime,applytotalnum,cameintime,cameinusername,nowtotal,cameinaddress,lingyongtype,hzcameinnum);
		      	    jQuery("#lingyong"+(mIndexHZ-1)).val(lingyongtype);//领用类型
		      	    jQuery("#applytotalnum"+(mIndexHZ-1)).html(applytotalnum);//申领总数量 
		      	    jQuery("#cameinnum_"+(mIndexHZ-1)).html(hzcameinnum);//入库数量  
		      	    jQuery("#kucnunshuliangid"+(mIndexHZ-1)).html(nowtotal);//  库存数量 
		      	     
		      	 </script>  
		      </l:iterate>	      		 			       		    
		      <tbody id="selfadd" >
				<tr id="addtrs">
					<td colspan="13" class="command_sort_area"><input
						type="button" class="button" id="addMBtn" onclick="addInfos()"
						value="添加" /> <input type="button" class="button" id="deleteMBtn"
						onclick="deleteTr()" disabled="disabled" value="删除" /></td><!--  -->
				</tr>
				</tbody> 
		    </table>
		   </w:checkGroup>   
       </w:panel>	
	
	<table>
     <tr>              
         <td colspan="3"><input value="批量导入" class="button" type="button" onclick="importExcel()" style="margin-left:120px"/></td> 
       <!--    <td colspan="3"><input value="导出excel" class="button" type="button" onclick="exportExcel()" style="margin-left:200px"/></td>-->
   </tr>
</table>
	
		<%--<table align="center" border="0" width="100%" class="form_table">
			<tr class="form_bottom">
				<td colspan="4"><input type="button" id="submit_id" value="提交"
					onclick="subFormData()" class="button"> <input
					type="reset" id="goback_id" value="重置"
					onclick="" class="button"></td>
			</tr>
		</table>		--%>		
	
	<%@ include file="/comm/common/jsp/commFileList.jsp"%>

	<iframe name="_result1" style="display:none"></iframe>
</h:form>
<%@ include file="/comm/common/jsp/commuploadFile.jsp"%>
</dataform>
</body>
</html>

<script>

 window.onload=function(){ 
    getMaxIndex();//获取汇总表格中最大下标    
    getOrgid();//重新获取单位id   	 
	// if(fileListSize==0)fileAllowNull = false; //不可以为空   
	checkPower();//检查权限 
	hiddenblock();//切换显示  
	getAppDate();//最近领用日期
	
	var uid = "<b:write property='ydbgworkcloth/handlerid'/>";
	var applyoname = "<b:write property='ydbgworkcloth/applyoname'/>";
	    
	     if("董事会办公室" == applyoname ){
	            //alert("6666");
		  }else{
		       getCostCenter(uid);
		  }	
 }
 //检查权限 
 function checkPower(){
    //  由分拨中心综合管理员发起 和总部
	var mAjax = new Ajax("com.yd.soa.bpsclient.auth.bpsAuth.isSubmitWorkflow.biz"); 	
	mAjax.addParam("empcode",applyuserids);
	mAjax.addParam("roleid","YD_ZZ_GZF_HANDLER");
	mAjax.submit();
	var result=mAjax.getValues("root/data/flag");
	
	//判断 alert(result+"selforgtype"+selforgtype);  
	if(result==2&&selforgtype!=1){ 
		 alert("该流程分拨中心由综合管理员或总部人员发起!"); 
		 $id("submit_id").disabled=true;
	}else{
		$id("submit_id").disabled=false;
	} 
 }
 
 function  hiddenblock(){
 
    <%-- $id("dividkucun").style.display='none';
     $id("dividkucun1").style.display='none';
     $id("dividkucun2").style.display='none';
     $id("dividkucun3").style.display='none';
     $id("dividkucun4").style.display='none';             
     $id("dividkucun5").style.display='none';
     $id("dividkucun6").style.display='none';
     $id("dividkucun7").style.display='none';--%>
  
    if(selforgtype!='1'){ //分拨中心            
     //分拨中心的汇总表格
     $id("fenbodiv").style.display='block';                

   }else{          
     //分拨中心的汇总表格
     $id("fenbodiv").style.display='none';  
   }
 }
   	
 function getAppDate(){
     //最近领用记录 
	 var mAjax = new Ajax("com.yd.soa.bpsbangong.workclothes.workclothesbizs.queryAppDate.biz"); 
	 mAjax.addParam("applyuserid",applyuserids);//人员id  
	 mAjax.submit();	
	 agodates = mAjax.getValue("root/data/appdate"); 
	  //  alert(agodates==''||agodates=='undefined'||agodates==null);  	 
	 if(agodates==''||agodates=='undefined'||agodates==null)agodates="";//最近领用日期  
 
 }
 
 
 
 //添加table行数
	function addCellRow(args){
           if(args[1]==null || args[3]==null || args[4]==null||args[2]==null)
           {
            return;
           }
			var myajax = new Ajax("com.yd.soa.mydocument.YDSendDocument.searchempswithpage4ajax.biz");
			myajax.addParam("empname", args[1]);
			myajax.submit();
			var returnXMLDom = myajax.retDom;
			message_nodes=returnXMLDom.getElementsByTagName("emps");
			var n_messages=message_nodes.length;	
			if (n_messages<=0)
			{
				return;
			}
			  else
			{ 
			
		   var userType ='';//excel中的操作类型
		   var applycount =args[4];//excel中的申请数量
		   var gongzfchima =args[2];//excel中的工服类型
			if(args[3]== "操作")
			{
			 userType ='0';
			
			}else{
			 userType ='1';
			}
			var opid = "";
			if(message_nodes[0].getElementsByTagName("operatorid")[0] == null){
			alert("工号不存在!");
			return;
			}
			var opObj = message_nodes[0].getElementsByTagName("operatorid")[0].firstChild;
			if(null != opObj)
			{
				opid = message_nodes[0].getElementsByTagName("operatorid")[0].firstChild.data;
			}
			
			var empname = "";
			var nameObj = message_nodes[0].getElementsByTagName("empname")[0].firstChild;
			if(null != nameObj)
			{
				empname = message_nodes[0].getElementsByTagName("empname")[0].firstChild.data;
				
			}
			var userid = "";
			var useridObj = message_nodes[0].getElementsByTagName("userid")[0].firstChild;
			if(null != useridObj)
			{
				userid = message_nodes[0].getElementsByTagName("userid")[0].firstChild.data;
			}
			
			var empcode = "";
			var empcodeObj = message_nodes[0].getElementsByTagName("empcode")[0].firstChild;
			if(null != empcodeObj)
			{
				empcode = message_nodes[0].getElementsByTagName("empcode")[0].firstChild.data;
			}
			
			
			var empid = "";
			var empidObj = message_nodes[0].getElementsByTagName("empid")[0].firstChild;
			if(null != empidObj)
			{
				empid = message_nodes[0].getElementsByTagName("empid")[0].firstChild.data;
			}
			//empid
			var orgid = "";
			var orgidObj = message_nodes[0].getElementsByTagName("inorgid")[0].firstChild;
			if(null != orgidObj)
			{
				orgid = message_nodes[0].getElementsByTagName("inorgid")[0].firstChild.data;
			}
			
			var orgseq = "";
			var orgseqObj = message_nodes[0].getElementsByTagName("orgseq")[0].firstChild;
			if(null != orgseqObj)
			{
				orgseq = message_nodes[0].getElementsByTagName("orgseq")[0].firstChild.data;
			}
			
			var orgname = "";
			var orgnameObj = message_nodes[0].getElementsByTagName("inorgname")[0].firstChild;
			if(null != orgnameObj)
			{
				orgname = message_nodes[0].getElementsByTagName("inorgname")[0].firstChild.data;
			}
			
			var ydDuties = "";
			var ydDutiesObj = message_nodes[0].getElementsByTagName("ydDuties")[0].firstChild;
			if(null != ydDutiesObj)
			{
				ydDuties = message_nodes[0].getElementsByTagName("ydDuties")[0].firstChild.data;
			}
			
			//empid,position,positionname,gender,ydMarriage,
			var position = "";
			var positionObj = message_nodes[0].getElementsByTagName("position")[0].firstChild;
			if(null != positionObj)
			{
				position = message_nodes[0].getElementsByTagName("position")[0].firstChild.data;
			}
			
			//alert(1);
			var positionname = "";
			var positionnameObj = message_nodes[0].getElementsByTagName("posiname")[0].firstChild;
			if(null != positionnameObj)
			{
				positionname = message_nodes[0].getElementsByTagName("posiname")[0].firstChild.data;
			}
			//alert(2);
			var gender = "";
			var genderObj = message_nodes[0].getElementsByTagName("gender")[0].firstChild;
			if(null != genderObj)
			{
				gender = message_nodes[0].getElementsByTagName("gender")[0].firstChild.data;
			}
			
			var ydMarriage = "";
			var ydMarriageObj = message_nodes[0].getElementsByTagName("ydMarriage")[0].firstChild;
			if(null != ydMarriageObj)
			{
				ydMarriage = message_nodes[0].getElementsByTagName("ydMarriage")[0].firstChild.data;
			}
			//ydRtdate,ydRddate,ydEducation,ydDegree,ydXindeng,ydXinji
			var ydRtdate = "";
			var ydRtdateObj = message_nodes[0].getElementsByTagName("ydRtdate")[0].firstChild;
			if(null != ydRtdateObj)
			{
				ydRtdate = message_nodes[0].getElementsByTagName("ydRtdate")[0].firstChild.data;
			}
			
			var ydRddate = "";
			var ydRddateObj = message_nodes[0].getElementsByTagName("ydRddate")[0].firstChild;
			if(null != ydRddateObj)
			{
				ydRddate = message_nodes[0].getElementsByTagName("ydRddate")[0].firstChild.data;
			}
			
			var ydEducation = "";
			var ydEducationObj = message_nodes[0].getElementsByTagName("ydEducation")[0].firstChild;
			if(null != ydEducationObj)
			{
				ydEducation = message_nodes[0].getElementsByTagName("ydEducation")[0].firstChild.data;
			}
			
			var ydDegree = "";
			var ydDegreeObj = message_nodes[0].getElementsByTagName("ydDegree")[0].firstChild;
			if(null != ydDegreeObj)
			{
				ydDegree = message_nodes[0].getElementsByTagName("ydDegree")[0].firstChild.data;
			}
			
			var ydXindeng = "";
			var ydXindengObj = message_nodes[0].getElementsByTagName("ydXindeng")[0].firstChild;
			if(null != ydXindengObj)
			{
				ydXindeng = message_nodes[0].getElementsByTagName("ydXindeng")[0].firstChild.data;
			}
			
			var ydXinji = "";
			var ydXinjiObj = message_nodes[0].getElementsByTagName("ydXinji")[0].firstChild;
			if(null != ydXinjiObj)
			{
				ydXinji = message_nodes[0].getElementsByTagName("ydXinji")[0].firstChild.data;
			}
			
			
			//inDate,outDate
			var inDate = "";
			var inDateObj = message_nodes[0].getElementsByTagName("indate")[0].firstChild;
			if(null != inDateObj)
			{
				inDate = message_nodes[0].getElementsByTagName("indate")[0].firstChild.data;
			}
			
			var outDate = "";
			var outDateObj = message_nodes[0].getElementsByTagName("outdate")[0].firstChild;
			if(null != outDateObj)
			{
				outDate = message_nodes[0].getElementsByTagName("outdate")[0].firstChild.data;
			}
			//birthdate,party,ydBirthplace,ydAccount
			var birthdate = "";
			var birthdateObj = message_nodes[0].getElementsByTagName("birthdate")[0].firstChild;
			if(null != birthdateObj)
			{
				birthdate = message_nodes[0].getElementsByTagName("birthdate")[0].firstChild.data;
			}
			var cardno = "";
			var cardnoObj = message_nodes[0].getElementsByTagName("cardno")[0].firstChild;
			if(null != cardnoObj)
			{
				cardno = message_nodes[0].getElementsByTagName("cardno")[0].firstChild.data;
			}
			var party = "";
			var partyObj = message_nodes[0].getElementsByTagName("party")[0].firstChild;
			if(null != partyObj)
			{
				party = message_nodes[0].getElementsByTagName("party")[0].firstChild.data;
			}
			
			var ydBirthplace = "";
			var ydBirthplaceObj = message_nodes[0].getElementsByTagName("ydBirthplace")[0].firstChild;
			if(null != ydBirthplaceObj)
			{
				ydBirthplace = message_nodes[0].getElementsByTagName("ydBirthplace")[0].firstChild.data;
			}
			
			var ydAccount = "";
			var ydAccountObj = message_nodes[0].getElementsByTagName("ydAccount")[0].firstChild;
			if(null != ydAccountObj)
			{
				ydAccount = message_nodes[0].getElementsByTagName("ydAccount")[0].firstChild.data;
			}
			
			//ydNational,ydSchools,ydDutiestype
			var ydNational = "";
			var ydNationalObj = message_nodes[0].getElementsByTagName("ydNational")[0].firstChild;
			if(null != ydNationalObj)
			{
				ydNational = message_nodes[0].getElementsByTagName("ydNational")[0].firstChild.data;
			}
			
			//mobileNo:   mobileno
			var mobileNo = "";
			var mobileNoObj = message_nodes[0].getElementsByTagName("mobileno")[0].firstChild;
			if(null != mobileNoObj)
			{
				mobileNo = message_nodes[0].getElementsByTagName("mobileno")[0].firstChild.data;
			}
			
			var orgdegreeNo = "";
			var orgdegreeObj = message_nodes[0].getElementsByTagName("orgdegree")[0].firstChild;
			if(null != orgdegreeObj)
			{
				orgdegreeNo = message_nodes[0].getElementsByTagName("orgdegree")[0].firstChild.data;
			}
			
			var ydSchools = "";
			var ydSchoolsObj = message_nodes[0].getElementsByTagName("ydSchools")[0].firstChild;
			if(null != ydSchoolsObj)
			{
				ydSchools = message_nodes[0].getElementsByTagName("ydSchools")[0].firstChild.data;
			}
			
			var ydDutiestype = "";
			var ydDutiestypeObj = message_nodes[0].getElementsByTagName("ydDutiestype")[0].firstChild;
			if(null != ydDutiestypeObj)
			{
				ydDutiestype = message_nodes[0].getElementsByTagName("ydDutiestype")[0].firstChild.data;
			}
			var ydSecuritylevel = "";
			var ydSecuritylevelObj = message_nodes[0].getElementsByTagName("ydSecuritylevel")[0].firstChild;
			if(null != ydSecuritylevelObj)
			{
				ydSecuritylevel = message_nodes[0].getElementsByTagName("ydSecuritylevel")[0].firstChild.data;
			}
			var companyname = "";
			var companynameObj = message_nodes[0].getElementsByTagName("companyname")[0].firstChild;
			if(null != companynameObj)
			{
				companyname = message_nodes[0].getElementsByTagName("companyname")[0].firstChild.data;
			}
			
			var companyid = "";
			var companyidObj = message_nodes[0].getElementsByTagName("companyid")[0].firstChild;
			if(null != companyidObj)
			{
				companyid = message_nodes[0].getElementsByTagName("companyid")[0].firstChild.data;
			}
			
			
			var bqq = "";
			var bqqObj = message_nodes[0].getElementsByTagName("bqq")[0].firstChild;
			if(null != bqqObj)
			{
				bqq = message_nodes[0].getElementsByTagName("bqq")[0].firstChild.data;
			}
			
			var ydProfessional = "";
			var ydProfessionalObj = message_nodes[0].getElementsByTagName("ydProfessional")[0].firstChild;
			if(null != ydProfessionalObj)
			{
				ydProfessional = message_nodes[0].getElementsByTagName("ydProfessional")[0].firstChild.data;
			}
			ydProfessional = ydProfessional.replace(/\\/g,"_");   //因为专业中含有/转义符，在设置到html中会出现问题，所以需要跟换/为_
			var orgtype = "";
			var orgtypeObj = message_nodes[0].getElementsByTagName("orgtype")[0].firstChild;
			if(null != orgtypeObj)
			{
				orgtype = message_nodes[0].getElementsByTagName("orgtype")[0].firstChild.data;
			}
			var companyfullname = "";
			var companyfullnameObj = message_nodes[0].getElementsByTagName("companyfullname")[0].firstChild;
			if(null != companyfullnameObj)
			{
				companyfullname = message_nodes[0].getElementsByTagName("companyfullname")[0].firstChild.data;
			}
			
			selectSearchValue(gongzfchima,applycount,userType,opid ,empname,userid,empcode,orgid,orgname,orgseq,ydDuties,empid,position,positionname,gender,ydMarriage,ydRtdate,ydRddate,ydEducation, ydDegree,ydXindeng,ydXinji,inDate,outDate,birthdate,cardno,party,ydBirthplace,ydAccount,ydNational,ydSchools,ydDutiestype,ydSecuritylevel,companyname,companyid,ydProfessional,orgtype,companyfullname,mobileNo,orgdegreeNo,bqq);
			
			}
			
					
		}









	function selectSearchValue(gongzfchima,applycount,userType,operatorid,empname,userid,empcode,orgid,orgname,orgseq,ydDuties,empid,position,positionname,gender,ydMarriage,ydRtdate,ydRddate,ydEducation,ydDegree,ydXindeng,ydXinji,inDate,outDate,birthdate,cardno,party,ydBirthplace,ydAccount,ydNational,ydSchools,ydDutiestype,ydSecuritylevel,companyname,companyid,ydProfessional,orgtype,companyfullname,mobileNo,orgdegree,bqq)
			{
				//alert(operatorid + empname + userid +empcode+orgid+orgname+orgseq);
				//alert(position+ "-" +positionname+ "-" +gender+ "-" +ydMarriage+ "-" +ydRtdate+ "-" +ydRddate+ "-" +ydEducation+ "-" +ydDegree+ "-" +ydXindeng+ "-" +ydXinji);
				//alert( inDate+ "','" + outDate);
				//alert(birthdate + "','" + party + "','" + ydBirthplace + "','" + ydAccount + "','" + ydNational + "','" + ydSchools + "','" + ydDutiestype );
				//alert(+" aaaaaa "+mobileNo);
				
			    
				var participant = {
					 id: operatorid,//operatorid
					 name: empname,//empname
					 type:"oEmp",
					 empID: empid,
					 userType: userType,
					 applycount: applycount,
					 gongzfchima: gongzfchima,
						empCode: empcode,
						operatorID: operatorid,
						userID: userid,
						empName: empname,
						realName: "",
						gender: gender,
						birthDate: birthdate,//生日
						position: position,
						empStatus: "",
						cardType: "",
						cardNo: cardno,
						inDate: inDate,
						outDate: outDate,
						oTel: "",
						oaddress: "",
						ozipCode: "",
						oEmail: "",
						faxNo: "",
						mobileNo: mobileNo,
						msn: "",
						htel: "",
						hAddress: "",
						hZipCode: "",
						pEmail: "",
						party: party,//政治面貌
						degree: "",
						major: "",
						specialty: "",
						workExp: "",
						regDate: "",
						createTime: "",
						lastModyTime: "",
						orgidList: "",
						orgID: orgid,
						remark: "",
						orgName: orgname,
						orgCode: "",
						ydDuties: ydDuties,
						positionname: positionname,
						ydMarriage: ydMarriage,//婚否
						ydRtdate: ydRtdate,//入团日期
						ydRddate: ydRddate,//入党日期
						ydEducation: ydEducation,//学历
						ydDegree: ydDegree,//学位
						ydXindeng: ydXindeng,//薪等
						ydXinji: ydXinji,	//薪级
						ydBirthplace: ydBirthplace, //籍贯
						ydAccount: ydAccount, //户口
						ydNational: ydNational, //民族
						ydSchools: ydSchools, //毕业院校
						ydProfessional: ydProfessional,//专业
						ydDutiestype: ydDutiestype, //职务类型\职务级别
						ydSecuritylevel: ydSecuritylevel, //岗位级别
						companyname: companyname,//公司名称
						companyid: companyid,//公司ID
						orgtype: orgtype,//部门类别
						orgseq: orgseq,//部门seq
						orgdegree:orgdegree, //机构等级
						companyfullname: orgname,//部门全称
						bqq: bqq
						
					};
				//participant.id=id;
				//participant.name=name;
				//participant.type=type;
				//participant.email=email;
				var returnValues = new Array();
				returnValues.push(participant);
				var returnValue = ['user',returnValues];
				var flag = true;
				callBackMaterial(returnValue,flag);
			}
</script>
