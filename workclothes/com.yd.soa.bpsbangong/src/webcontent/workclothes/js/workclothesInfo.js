  var mSeq = 1;//控件下标 
  var mIndex = 1;//申请详情下标 
  var maxindex=0;//新增时  汇总表格行最大下标
  var mids = "";
  var mIndexHZ= 1;//回退时候汇总详情下标   
  var agodates;//最近领用时间
  var havecm=0;//标记已经存在的申请表格中尺码元素 
  var fenbomaxIndex=1;//汇总表格中的最大下标
var $jq = jQuery.noConflict();
function addInfos(){
    //  alert("dd");
    var url = "com.yd.soa.comm.org.SelectEmpsExt.flow";
	url += "?maxLength=10000";
	url += "&select=true";
	url += "&orgids="+orgid;//筛选条件
	
	//
	showModalCenter(url, "", callBackMaterial, 450, 470, '选择申领人');    
 }
  
//添加table行数
function callBackMaterial(args,flag){
	var applyorgname=$name("ydbgworkcloth/applyunit").value;	//申请人单位
	if(null == args){
		return;
	}          		     
	//args 为工作服对象的数组
	for(var i=0;i<args[1].length;i++){		
		/**if(null != mids && mids.length>0){// 判断选择的人 是否重复
			var curMid = args[1][i].userID;
			if(mids.indexOf(curMid) >= 0){
				continue;
			}			   										  			 
		}	*/			
		var trHtml = getTrHtml(args[1][i]);	//累加行	
		//判断添加的员工是否与申请人单位相同
		var orgidlength=orgid.length;	//申请人单位id长度
		var companyidadd = args[1][i].companyid;	
		var orgidadd = companyidadd.substr(companyidadd.length-orgidlength-1,orgidlength);	//添加人单位id
		if(orgid!=orgidadd){
			alert("工号为"+args[1][i].userID+"的员工不属于"+applyorgname+"，不可添加！");
			mSeq--;//控件下标 
			mIndex--;//申请详情下标 
			return;
		}
		
		appendToMids(args[1][i].userID);//人员编码 添加到变量中
		//添加到表格   添加行 
		jQuery("#tabid tr:last").before(trHtml);
		//如果通过导入增加列表
		if(flag)
		{
		document.getElementById("usertype"+(mIndex-1)).value=args[1][i].userType;
		var gongzfchima = args[1][i].gongzfchima.substr(0,args[1][i].gongzfchima.lastIndexOf("."));	//添加人单位id
		//获取工作服类型单元格并赋值并且出发其onchange事件
		var gongzfchimaid1=document.getElementById("gongzfchimaid"+(mIndex-1));
        gongzfchimaid1.focus();
		gongzfchimaid1.value=gongzfchima;
        gongzfchimaid1.fireEvent("onchange");
        //获取申请数量单元格并赋值并且出发其onblur事件
		var applycountid1=document.getElementById("applycountid_"+(mIndex-1));
		applycountid1.focus();
		applycountid1.value=args[1][i].applycount;
        applycountid1.fireEvent("onblur");
		}		 							 						 						 	 	 
		//checkbox
		var eos_rowbox = new rowCheckBox("group1_"+(mSeq-1));
		with(eos_rowbox){
			//params = [{name:'selectedObjects['+(mSeq-1)+']/matnr',value:'0000'}];
			selectStyle = "eos-table-selectrow";
			isChecked = false;
			groupid = "group1";
			rowEvent = "click";
			afterSelectFunc = "checkBoxSelected";
			afterUnSelectFunc = "checkBoxSelected";
			showCheckBox = true;
			tagName = "tr";
			init();
		}
		$o("group1").init();		
	}
	
	//更新序号
	var mTable = $id("tabid");
	var mTrs = mTable.getElementsByTagName("tr");
	for(var i=1;i < (mTrs.length - 1);i++){
		var mTds = mTrs[i].getElementsByTagName("td");
		var sTd  = mTds[1];					//第二个td
		sTd.innerHTML = ""+i;
		var xuhaoobj=$name("ydbgworkcloth/ydBgWorkclothesDetails["+i+"]/xuhao");//序号对象
		if(xuhaoobj!=null)xuhaoobj.value=i;
	}		
	//name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/xuhao'
 }

//更新mids
function refreshMids(){
	//
	mids = "";
	for(var i=0;i<mIndex;i++){
		var curName = "ydbgworkcloth/ydBgWorkclothesDetails["+i+"]/empid";
		try{
			var inTag = $name(curName);
			if(inTag!=null && inTag != undefined){
				var curId = inTag.value;
				
				if(null != curId && curId != ""){
					appendToMids(curId);
				}
			}
		}catch(e){}
	}

}
//更新Mids
function appendToMids(curMid){
	if(null == mids || mids == ""){
		mids = curMid;
	}else{
		mids += ","+curMid;
	}
}

//获取tr的html
function getTrHtml(m){      
 
   //userID;//人员编码 
   //empName;//人员名称
    if(m.inDate!=""&&m.inDate!=null)    //入职日期 
    {
    	m.inDate=m.inDate.split(" ")[0];
    }        	   
    
   
	//m为物料对象   
	var trHTML = "";
	trHTML += "<tr>"+
		"<td align='center'>"+
		"<div id='group1_"+mSeq+"_container'></div>"+
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/xuhao' value='"+mSeq+"'/>"+ 
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/empid' value='"+m.userID+"'/>"+ 
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/empname' value='"+m.empName+"'/>"+ 
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/deptname' value='"+m.orgName+"'/>"+
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/positionname' value='"+m.positionname+"'/>"+  
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/ruzhitime' value='"+m.inDate+"'/>"+ 
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/applytime'   value='"+times+"' />"+
		
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/nowtotal'  />"+
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/wuliaocode' />"+
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/agoapplytime' value='"+agodates+"' />"+
		 
		"<td align='center'>"+mSeq+"</td>"+
		"<td align='center'>"+m.userID+"</td>"+
		"<td align='center'>"+m.empName+"</td>"+
		"<td align='center'>"+m.orgName+"</td>"+
		"<td align='center'>"+m.positionname+"</td>"+
		"<td align='center'>"+m.inDate+"</td>"+
		
		 //删除两个类型2016-04-21 17:00
		 // <option value='7'>夏季工作服 M（中码）</option><option value='8'>夏季工作服 L（大码）</option> 
		 //新增5个新工服类型2016-10-11 12:00
		//"<option value='27'>冬装 冲锋衣外套+摇粒绒胆 S</option><option value='28'>冬装 冲锋衣外套+摇粒绒胆 M</option><option value='29'>冬装 冲锋衣外套+摇粒绒胆 L</option><option value='30'>冬装 冲锋衣外套+摇粒绒胆 XL</option><option value='31'>冬装 冲锋衣外套+摇粒绒胆 XXL</option></select>"+
		
		//2016-10-21 12:00
		//删除0360 冬季工作服 S（小码）  11
            //0363 冬季工作服 XL（加大码） 14
            //0373 新标冲锋衣（总部版） M码 17
            //0374 新标冲锋衣（总部版） L码 18
        //新增 2014 新标冲锋衣  M
              //2015 新标冲锋衣  L
              //新增 201611291122 <option value='32'>冬装 冲锋衣外套+棉胆S</option>
              
		 "<td align='center'><select id='gongzfchimaid"+mIndex+"' onchange='getWuLiaoInfo("+mIndex+",this),getAgoDate("+mIndex+",this.value)' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/gongfuchima'   datacellEditor='true' ><option value='0'>--请选择--</option>";
			 var arr01 = kindStr.split("|");
			 for(var i=0;i<arr01.length;i++){
				var str01 = arr01[i];
				var arr02 = str01.split(",");
				var option = document.createElement("option");
				option.value = arr02[0];
				option.text = arr02[1];
				trHTML += "<option value="+arr02[0]+" >"+arr02[1]+"</option>";
			}
		trHTML += "</td>"+
		"<td align='center'><select id='usertype"+mIndex+"' onchange='' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/usertype'   datacellEditor='true'>"+		
		"<option value='0'>操作</option><option value='1'>非操作</option>"+				
		"</td>"+
	    "<td align='center'><span id='wlcodeid"+mIndex+"'></span></td>"+	   	 			   	  				
	    	     
  	    "<td align='center'><input type='text' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/applycount' size='6' onblur='cameinnumvalue("+mIndex+")' onkeydown='cameinnumvalue("+mIndex+")' onkeyup='cameinnumvalue("+mIndex+")' id='applycountid_"+mIndex+"' validateAttr='allowNull=false;type=number;maxLength=20;'/></td>"+
   	    "<td align='center' id='agodates_"+mIndex+"'>"+agodates+"</td>"+   	    
	    "<td align='center'>"+times+"</td>";
	 
	 /***      
	  if(selforgtype!='1'){	   	      //  期初数量agonum  期初日期agotimeid 	 入库数量   cameinnum_ 库存数量 kucnunshuliangid
	    trHTML +="<td align='center'><span id='agonum"+mIndex+"'></span> </td>"+
   	    "<td align='center'><span id='agotimeid"+mIndex+"'></span></td>"+
   	    "<td align='center'><span id='cameinnum_"+mIndex+"'></span></td>"+
	    "<td align='center'>"+times+"</td>"+
	    "<td align='center'>"+applyusername+"</td>"+	    	    	    
	    "<td align='center'><span id='kucnunshuliangid"+mIndex+"'></span></td>"+	    
	    "<td align='center'>"+address+"</td>"+
	    "<td align='center'><select id='lingyong"+mIndex+"' disabled='true' >"+
	    "<option value='1'>库存内</option><option value='2'>库存外</option></select></td>"+
	    
	    "<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/agotime' />"+   // 期初日期 
	    "<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/agototal' />"+   ////期初数量
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/cameinnum' />"+  // 入库数量
	    
	    "<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/cameinusername' value='"+applyusername+"' />"+		
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/cameintime'   value='"+times+"' />"+
				
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/cameinaddress'  value='"+address+"' />"+
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/lingyongtype' value='1' />";
	  }	
	  */		
		trHTML +="</tr>";	
	  mSeq ++;		
      mIndex++;	 		 
	return trHTML;
 }


//更新按钮状态  
function checkBoxSelected(){
	var g = $id("group1");
	var length = g.getSelectLength();
	
	try{
		if(length > 0){
			$id("deleteMBtn").disabled = false;
		}else{
			$id("deleteMBtn").disabled = true;
		}
	}catch(e){}
}

 
//删除
function deleteTr(){
	flag = true;
	var mTable = $id("tabid");
	var mTrs = mTable.getElementsByTagName("tr");
	var mTrLength = mTrs.length;
	var delindex=0;//标记下标
	for(var i=0;i<mTrLength;i++){
		//循环table删除列前 tr数
		var g = $id("group1");
		var trs = g.getSelectRows();
		var rLength = g.getSelectLength();
		for(var j=0;j<rLength;j++){
			var ctr = trs[j].row;
			var mTr = null;
			try{
				mTr = mTrs[i];
			}catch(e){
				mTr = null;
			}
			if(null!=mTr){
				if(mTr.rowIndex == ctr.rowIndex){
					try{
					    delindex=ctr.rowIndex;//行下标
					    var val=mTrs[i].getElementsByTagName("td")[7].innerHTML;
					    //删除的下标
					    var haveindex=val.substring(val.indexOf("e")+3,val.indexOf("e")+4);
					    havecm=jQuery("#gongzfchimaid"+haveindex).val();//申请的工服类型 尺码 ;
						mTable.deleteRow(ctr.rowIndex);
						
					}catch(e){
					}
				}
			}
		}
	}
	//更新序号
	for(var i=1;i < (mTrs.length - 1);i++){
		var mTds = mTrs[i].getElementsByTagName("td");
		var sTd  = mTds[1];		//第二个td
		sTd.innerHTML = ""+i;
	}
		
	//删除之后刷新
	var g = $o("group1");
	g.init();
	
	//更新删除按钮
	checkBoxSelected();
	
	//更新mids
	refreshMids();
	// delindex
	 if(selforgtype!='1'){ //分拨中心            
	     //分拨中心的汇总表格
	     deleteHuiZongTr();// 循环查找 汇总中的工服类型在申请表格中是否对应的工服类型  如果不存在 则删除对应的工服类型 
		//var hzlength=jQuery("#tabidfenboid").find("tr").length;//获取汇总的所有行
		var sqlength=jQuery("#tabid").find("tr").length;//获取申请表格的所有行	  
	     //删除对应的行 jQuery("#tabidfenboid")
	     if(sqlength<3){
	     for(var i=0;i<sqlength;i++){        
	       //汇总的表格
	       document.getElementById("tabidfenboid").deleteRow(1);  
	       for(var k=0;k<gftypeList.length;k++){ 
	       // 移除对应的元素  
	        gftypeList.remove(gftypeList[k]);  
	       }       
	      }
	     }                
   }
    // mSeq--;//控件下标 
	 // mIndex--;//申请详情下标    
 }
  
  

  //初始化tr的html
function trHtmlInit(xuhao,empid,empname,deptname,positionname,ruzhitime,gongfuchima,usertype,wuliaocode,applycount,agoapplytime,applytime,agototal,agotime,cameinnum,cameintime,cameinusername,nowtotal,cameinaddress,lingyongtype,prices,koukuanmoney){   
	// 工作服信息 
	//alert(positionname);  
	var trHTML = "";
	trHTML +=  "<tr>"+
		"<td align='center'>"+
		"<div id='group1_"+mSeq+"_container'></div>"+
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/xuhao' value='"+xuhao+"'/>"+ 
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/empid' value='"+empid+"'/>"+ 
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/empname' value='"+empname+"'/>"+ 
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/deptname' value='"+deptname+"'/>"+
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/positionname' value='"+positionname+"'/>"+ 
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/ruzhitime' value='"+ruzhitime+"'/>"+ 
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/applytime'   value='"+applytime+"' />"+
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/prices'   value='"+prices+"' />"+
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/koukuanmoney'   value='"+koukuanmoney+"' />"+
	
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/nowtotal'  value='"+nowtotal+"'  />"+
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/wuliaocode' value='"+wuliaocode+"' />"+
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/agoapplytime' value='"+agoapplytime+"' />"+
		 
		"<td align='center'>"+xuhao+"</td>"+
		"<td align='center'>"+empid+"</td>"+
		"<td align='center'>"+empname+"</td>"+
		"<td align='center'>"+deptname+"</td>"+
		"<td align='center'>"+positionname+"</td>"+
		"<td align='center'>"+ruzhitime+"</td>"+ 

		//删除两个类型2016-04-21 17:00
		//<option value='7'>夏季工作服 M（中码）</option><option value='8'>夏季工作服 L（大码）</option>
		//新增5个新工服类型2016-10-11 12:00
		//"<option value='27'>冬装 冲锋衣外套+摇粒绒胆 S</option><option value='28'>冬装 冲锋衣外套+摇粒绒胆 M</option><option value='29'>冬装 冲锋衣外套+摇粒绒胆 L</option><option value='30'>冬装 冲锋衣外套+摇粒绒胆 XL</option><option value='31'>冬装 冲锋衣外套+摇粒绒胆 XXL</option></select>"+
		
		//2016-10-21 12:00
		//删除0360 冬季工作服 S（小码）  11 <option value='11'>冬季工作服 S（小码）</option>
            //0363 冬季工作服 XL（加大码） 14 <option value='14'>冬季工作服 XL（加大码）</option>
            //0373 新标冲锋衣（总部版） M码 17
            //0374 新标冲锋衣（总部版） L码 18
        //新增 2014 新标冲锋衣  M 17
             //2015 新标冲锋衣  L 18
             //新增 201611291122 <option value='32'>冬装 冲锋衣外套+棉胆S</option>
       "<td align='center'><select id='gongzfchimaid"+mIndex+"' onchange='getWuLiaoInfo("+mIndex+",this),getAgoDate("+mIndex+",this.value)' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/gongfuchima'   datacellEditor='true' ><option value='0'>--请选择--</option>";
		 var arr01 = kindStr.split("|");
		 for(var i=0;i<arr01.length;i++){
			var str01 = arr01[i];
			var arr02 = str01.split(",");
			var option = document.createElement("option");
			option.value = arr02[0];
			option.text = arr02[1];
			trHTML += "<option value="+arr02[0]+" >"+arr02[1]+"</option>";
		}
			trHTML += "</td>"+
		"<td align='center'><select id='usertype"+mIndex+"' onchange='' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/usertype'   datacellEditor='true' >";
		
		if(usertype==0){
			trHTML += "<option value='0' selected>操作</option><option value='1'>非操作</option>";
		}else{
			trHTML += "<option value='0'>操作</option><option value='1' selected>非操作</option>";
		}
			
		//trHTML += "<option value='0'>操作</option><option value='1'>非操作</option>"+				
		trHTML += "</td>"+
		
		 
	    "<td align='center'><span id='wlcodeid"+mIndex+"'></span></td>"+
  	    "<td align='center'><input type='text' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/applycount'  value='"+applycount+"' size='6' onblur='cameinnumvalue("+mIndex+")' onkeydown='cameinnumvalue("+mIndex+")' onkeyup='cameinnumvalue("+mIndex+")' id='applycountid_"+mIndex+"' validateAttr='allowNull=false;type=number;maxLength=20;'/></td>"+
   	    "<td align='center'><span id='agoapplytimeid"+mIndex+"'></span></td>"+
	    "<td align='center'>"+applytime+"</td>";
	
	
	/***    
	  if(selforgtype!='1'){	
	    // alert(selforgtype); //期初数量    	 期初日期 agotime    库存数量  	kucnunshuliangid  	  
	    trHTML +="<td align='center'><span id='agonum"+mIndex+"'></span> </td>"+
   	    "<td align='center'><span id='agotimeid"+mIndex+"'></span></td>"+
   	    "<td align='center'><span id='cameinnum_"+mIndex+"'></span></td>"+
	    "<td align='center'>"+cameintime+"</td>"+
	    "<td align='center'>"+cameinusername+"</td>"+	    	    	    
	    "<td align='center'><span id='kucnunshuliangid"+mIndex+"'></span></td>"+	    
	    "<td align='center'>"+cameinaddress+"</td>"+
	    "<td align='center'><select id='lingyong"+mIndex+"' disabled='true' value='"+lingyongtype+"'>"+
	    "<option value='1'>库存内</option><option value='2'>库存外</option></select></td>"+
	    
	    "<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/agototal'  value='"+agototal+"' />"+
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/agotime'   value='"+agotime+"'/>"+
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/cameinnum' value='"+cameinnum+"' />"+
	    
	    "<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/cameinusername' value='"+cameinusername+"' />"+		
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/cameintime'   value='"+cameintime+"' />"+				
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/cameinaddress'  value='"+cameinaddress+"' />"+
		"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesDetails["+mIndex+"]/lingyongtype' value='"+lingyongtype+"'/>";			
				
	  }	
	  */			
		trHTML += "</tr>";// 
		 
	mSeq ++;
	mIndex ++;

	jQuery("#tabid tr:last").after(trHTML);	//添加到表格 		 			 		
		//checkbox
		var eos_rowbox = new rowCheckBox("group1_"+(mSeq-1));
		with(eos_rowbox){
			//params = [{name:'selectedObjects['+(mSeq-1)+']/matnr',value:'0000'}];
			selectStyle = "eos-table-selectrow";
			isChecked = false;
			groupid = "group1";
			rowEvent = "click";
			afterSelectFunc = "checkBoxSelected";
			afterUnSelectFunc = "checkBoxSelected";
			showCheckBox = true;
			tagName = "tr";
			init();
		}
		$o("group1").init();	
 }
 //填充入库数量 
 function cameinnumvalue(idnum){    
 
  var kucunsl=null; //库存数量     
 
  var fblengthes=jQuery("#tabidfenboid").find("tr").length+1;//获取所有行 
  
  fenbomaxIndex=getMaxIndex();//获取汇总表格中最大下标 
  //循环汇总表格里面的数据
  for(var k=1;k<fenbomaxIndex+1;k++){
    var applyallnum=0;//申领总数量
    var chimaobj=$name("ydbgworkcloth/ydBgWorkclothesHuizongs["+k+"]/gongfuchima");//获取尺码对象
    var ruobj= $name("ydbgworkcloth/ydBgWorkclothesHuizongs["+k+"]/hzcameinnum");//入库数量对象
    var kucunobj=$name("ydbgworkcloth/ydBgWorkclothesHuizongs["+k+"]/nowtotal");//对象 库存
    //var hzcameinnum=$name("ydbgworkcloth/ydBgWorkclothesHuizongs["+k+"]/hzcameinnum")//入库数量  
    if(kucunobj!=null)kucunsl=parseInt(kucunobj.value); //获取库存数量     	        
    var hzgfchima="";
    if(chimaobj!=null)hzgfchima=chimaobj.value;//汇总的工服尺码 
    if(hzgfchima!=null&&hzgfchima!=""){//不为空
          
     for(var j=1;j<mIndex;j++){ //循环申请表格 中申请数量累加   wlcodeid    
       var chimacode= jQuery("#gongzfchimaid"+j).val();//申请的工服类型 尺码
       if(hzgfchima==chimacode){//相同尺码                    
	        var applynum=jQuery("#applycountid_"+j).val();//申请数量
	        applyallnum+=parseInt(applynum);//开始原来有申领总数量             
            
	       if(!isNaN(applyallnum)){//为数字 
	         var applyobjs=jQuery("#applytotalnum"+k);//获取申领总数量 对象 
	         var cameinobj=jQuery("#cameinnum_"+k);// 入库数量 对象
	         if(isNaN(kucunsl))kucunsl=0;//非数字
	         if(applyobjs!=null)applyobjs.html(applyallnum);   //申领总数量	         
	         if(cameinobj!=null)cameinobj.html(applyallnum-kucunsl);  //入库数量根据申领总数量自动显示。
	         if(ruobj!=null)ruobj.value=applyallnum-kucunsl;//入库数量 	         
	         
	         // 申领总数量对象       applytotalnum   
	        var applynumobj=$name("ydbgworkcloth/ydBgWorkclothesHuizongs["+k+"]/applytotalnum");
	        if(applynumobj!=null)applynumobj.value=applyallnum; //不为空
	       }	                       
         }   //相同尺码
       }     //循环申请表格 中申请数量累加         
       
       //领用类型 
	   if(jQuery("#lingyong"+k).val()=='1'||jQuery("#lingyong"+k).val()=='2'){      
	      
	   // kucnunshuliangid 库存数量
	   if(kucunsl!=''&&kucunsl!=null)kucunsl=parseInt(kucunsl);//库存数量	    
	 
	   //申领总数量小于或等于库存数量时，领用类型为“库存内”
	   var lyobj=$name("ydbgworkcloth/ydBgWorkclothesHuizongs["+k+"]/lingyongtype");
	   var lyshowobj=jQuery("#lingyong"+k);//领用类型 显示对象
	   if(applyallnum<=kucunsl){
	     if(lyshowobj!=null)lyshowobj.val(1);//领用类型 显示值
	     if(lyobj!=null) lyobj.value='1'; //库存内
	     //库存内 入库数量为 0
	     if(jQuery("#cameinnum_"+k)!=null)jQuery("#cameinnum_"+k).html(0);// cameinnum_6 
	     if(ruobj!=null)ruobj.value=0;//入库数量 hzcameinnum 
	    }else {  
	     // 领用类型为“库存外"
	     if(lyshowobj!=null) lyshowobj.val(2); 		     
	     if(lyobj!=null)lyobj.value='2';
	    }  
	   }                            
     }  //不为空         
  }      
 }
 //根据申请人及工服类型带出人员最近领用改工服类型的时间
 function getAgoDate(idnum,gongfuchima)
 {	
 	if(gongfuchima==0 || gongfuchima=="")
 	{
 		alert("请先选择工作服类型！");
 		return false;
 	}
 	var bltype=0;
 	var userId= $name("ydbgworkcloth/ydBgWorkclothesDetails["+idnum+"]/empid").value;
 	agodates = "";
    var mAjax = new Ajax("com.yd.soa.bpsbangong.workclothes.workclothesbizs.queryLingyongDate.biz"); 	
	mAjax.addParam("applyuserid",userId);
	mAjax.addParam("_random",Math.random());
	mAjax.addParam("gongfuchima",gongfuchima);
	mAjax.submit();
	var agodates=mAjax.getValues("root/data/appdate");
	//alert(agodates+";"+idnum+";"+gongfuchima);
	$name("ydbgworkcloth/ydBgWorkclothesDetails["+idnum+"]/agoapplytime").value=agodates;
 	$id('agodates_'+idnum).innerHTML=agodates;
 }
 
  //获取物料信息
 function  getWuLiaoInfo(idnum,oSelect){   
     jQuery("#applycountid_"+idnum).val(0);//申请数量
     //workclothtype='封车条码';// 物料号 0305   封车条码   0102  快递服务费(五联)      有期初日期 
     var gongzfchima=jQuery("#gongzfchimaid"+idnum).val();//工服类型 尺码 gongzfchimaid    oSelect.options[oSelect.selectedIndex].text
     var gongzfchimaText=oSelect.options[oSelect.selectedIndex].text;
     if(gongzfchima==0) return; 
     //判断 当前人 是否重复选择相同尺码
    /** var sameas=0;
     for(var h=1;h<fenbomaxIndex+1;h++){
        if(null != mids && mids.length>0){// 判断选择的人 是否重复
             var curMid=1;
			 // gongzfchima 
			if(mids.indexOf(curMid) >= 0){
				;
			}			   										  			 
		}	
     }*/ 
     var applyorgid=$name("ydbgworkcloth/applyoid").value;                             
                                 
     //获取物料信息
	 var mAjax = new Ajax("com.yd.soa.bpsbangong.workclothes.workclothesbizs.getwuliaoInfoByorgseq.biz"); 
	 mAjax.addParam("orgseq",orgseq);// 申请人 orgseq
	 mAjax.addParam("orgid",applyorgid);// 申请人 orgseq
	 mAjax.addParam("workclothchima",gongzfchimaText);//选择的工服尺码编码  		  
	 mAjax.submit();	
	 var bismt=mAjax.getValue("root/data/ydwuliao/bismt"); //编码 
     if(bismt==""||bismt==null) bismt="";//物料编码为空的时候 
	 var kucunnum=mAjax.getValue("root/data/ydwuliao/kucunnum");//库存  	 
	 var qichu=mAjax.getValue("root/data/ydwuliao/qichu"); //期初数量 	 
	 //qichu=kucunnum;//if(qichu<=0)  //期初数量 按 库存数量 显示
	 var qichutime=mAjax.getValue("root/data/ydwuliao/qichutime"); //期初时间
	 var workclothchima=mAjax.getValue("root/data/workclothchima"); //工服尺码名称
	 if(qichu==null||qichu=="")
	 {
	 	qichu=0;
	 }
	 if(null==kucunnum||""==kucunnum)
	 {
		 kucunnum=0;
	 }
      //alert("bismt:"+bismt+"qichutime: "+qichutime);        
      //期初数量agonum  期初日期agotimeid 	 入库数量   cameinnum_ 库存数量 kucnunshuliangid 
	  if(bismt!=null)$name("ydbgworkcloth/ydBgWorkclothesDetails["+idnum+"]/wuliaocode").value=bismt; //编码 		  	    
	  jQuery("#wlcodeid"+idnum).html(bismt);//编码 wlcodeid1        
	  //不是总部 在详情表单中 
     /** if(selforgtype!='1'){	
       $name("ydbgworkcloth/ydBgWorkclothesDetails["+idnum+"]/agototal").value=qichu;//期初数量agonum 	  
	   $name("ydbgworkcloth/ydBgWorkclothesDetails["+idnum+"]/nowtotal").value=kucunnum;// 库存数量	
	   if(qichu!=""&&qichu!=null)jQuery("#agonum"+idnum).html(qichu); //  期初数量agonum
	   if(qichutime!=""&&qichutime!=null)jQuery("#agotimeid"+idnum).html(qichutime);// 期初日期agotimeid 	  	  	  	 
	   if(kucunnum!=""&&kucunnum!=null)jQuery("#kucnunshuliangid"+idnum).html(kucunnum);	// 库存数量 kucnunshuliangid		  
	  }*/
	 	  
	  if(qichutime!=""&&qichutime!=null){    //期初日期         	   
	      qichutime=qichutime.substring(0,qichutime.indexOf(" "));
	     // $name("ydbgworkcloth/ydBgWorkclothesDetails["+idnum+"]/agotime").value= qichutime;// 期初日期
	   }else{
	      qichutime="";
	     /** if($name("ydbgworkcloth/ydBgWorkclothesDetails["+idnum+"]/agotime")!=null){
	          $name("ydbgworkcloth/ydBgWorkclothesDetails["+idnum+"]/agotime").value="";// 期初日期	         
	     } 	  */   
	   }		   
      deleteHuiZongTr();//更新入库数量 申领总数量 idnum	  
      
	  if(selforgtype!='1'){	
	    //分拨中心 添加汇总表格
	    var trhtmlfb=addFenbotableTr(bismt,gongzfchima,workclothchima,qichutime,qichu,kucunnum,idnum);	     
	     // bismt 
	    jQuery("#tabidfenboid tr:last").after(trhtmlfb);	 // tr:last	    
	     
	  //循环汇总表格里面的数据 =
      for(var k=1;k<fenbomaxIndex+1;k++){
           //var kucunobj=$name("ydbgworkcloth/ydBgWorkclothesHuizongs["+k+"]/nowtotal");//对象 库存 
           //if(kucunobj!=null)var kucunnum=kucunobj.value; //获取库存数量
        
           var wlobj=$name("ydbgworkcloth/ydBgWorkclothesHuizongs["+k+"]/wlcode");// 物料对象 
           if(wlobj!=null)var code=wlobj.value; //获取物料编码 
           if(code==bismt){             
            for(var f=1;f<fenbomaxIndex+1;f++){
               var cmobj= $name("ydbgworkcloth/ydBgWorkclothesHuizongs["+f+"]/gongfuchima");// 尺码对象  
               if(cmobj!=null){
                 if(cmobj.value==gongzfchima)jQuery("#kucnunshuliangid"+f).html(kucunnum);//对象 库存
               }
             }          
           }else if(k==fenbomaxIndex){
             var ko=jQuery("#kucnunshuliangid"+fblength);//对象
             if(ko!=null)ko.html(kucunnum);          
           }         
       } 	   	   	    	   	 
      }      
	    //获取汇总表格的对象
	    var mTable = $id("tabidfenboid");
		var mTrs = mTable.getElementsByTagName("tr");
		var mTrLength = mTrs.length;
	    var getmax=0;
	     
	    //更新序号  (mTrs.length - 1)
		for(var i=1;i < mTrs.length;i++){
			var mTds = mTrs[i].getElementsByTagName("td");
			var sTd  = mTds[0];		//第一个td
			sTd.innerHTML = ""+i;
		}                        
  }
  
  var gftypeList=new Array();//保存工服类型id 
  // 删除 gftypeList.remove(3); 
  var applytotalnum =0;//申领总数量
  var fblength=0;
  // 添加汇总表格
  function  addFenbotableTr(wlcode,gftypeid,gftypename,qichutime,qichu,kucunnum,idnum){
     // 分拨中心对应的数据汇总字符串
     var  fenbohtml="";
     var  listLength=gftypeList.length;//集合长度 
      
     // alert(gftypeList.length+"list");
     fblength=jQuery("#tabidfenboid").find("tr").length;//获取汇总的所有行 
	 var some=0;      
     if(listLength==0){  //汇总表格中不存在对应的尺码  
        //设置汇总表格中行下标             
        if(maxindex>0)fblength=maxindex+1;
        if(maxindex==0)fblength+=1;
         //添加汇总信息
        fenbohtml= addfenbohtml(fblength,wlcode,gftypeid,gftypename,qichutime,qichu,kucunnum);      	
     }
     for(var r=0;r<listLength;r++){       
         //判断集合中是否存在相同的工服类型              
        if(gftypeList[r]==gftypeid)   some++;                      	    		              	      
     }
        
     if(some==0){
       gftypeList.push(gftypeid);//不存在对应的工服类型 添加工服类型id
       //设置汇总表格中行下标 
        if(maxindex>0)fblength=maxindex+1;
        if(maxindex==0)fblength+=1;
       //添加汇总信息
       fenbohtml= addfenbohtml(fblength,wlcode,gftypeid,gftypename,qichutime,qichu,kucunnum);
     }    
     deleteHuiZongTr();// 循环查找 汇总中的工服类型在申请表格中是否对应的工服类型  如果不存在 则删除对应的工服类型 idnum
     
    return fenbohtml;
  }
  
  //添加表格汇总信息 
  function addfenbohtml(fblength,wlcode,gftypeid,gftypename,qichutime,qichu,kucunnum){
   var fenbohtml="";
     if(selforgtype!='1'){	
	        fenbohtml +="<tr><td align='center'>"+fblength+"</td> <td align='center'>"+gftypename+"</td><td align='center'>"+wlcode+"</td>";
		    // alert(selforgtype); //期初数量    	 期初日期 agotime    库存数量  	kucnunshuliangid   	  
		    fenbohtml +="<td align='center'>"+qichu+" </td>"+   	            // <span id='agonum"+fblength+"'></span>
	   	    "<td align='center'>"+qichutime+"</td>"+                            // <span id='agotimeid"+fblength+"'></span>
	   	    "<td align='center'><span id='cameinnum_"+fblength+"'></span></td>"+
		    "<td align='center'>"+times+"</td>"+
		    "<td align='center'>"+applyusername+"</td>"+	    	    	    
		    "<td align='center'><span id='kucnunshuliangid"+fblength+"'></span></td>"+	      // <span id='kucnunshuliangid"+fblength+"'></span>
		    "<td align='center'>"+address+"</td>"+
		    "<td align='center'> <span id='applytotalnum"+fblength+"'></span></td>"+
		    "<td align='center'><select id='lingyong"+fblength+"' disabled='true' >"+    // id='lingyong"
		    "<option value='1'>库存内</option><option value='2'>库存外</option></select></td>"+
	
	        "<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesHuizongs["+fblength+"]/wlcode' value='"+wlcode+"' />"+//物料编码 mIndex
		    "<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesHuizongs["+fblength+"]/gongfuchima' value='"+gftypeid+"' />"+//工服类型编码 mIndex
		    "<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesHuizongs["+fblength+"]/gongfuchimaname' value='"+gftypename+"' />"+ //工服类型名称
		    "<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesHuizongs["+fblength+"]/applytotalnum' value='"+applytotalnum+"' />"+ //申领总数量 即为 
		    
		    "<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesHuizongs["+fblength+"]/hzcameinnum' value='0' />"+// 入库数量
	 	   
		    "<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesHuizongs["+fblength+"]/agotime'  value='"+qichutime+"' />"+   // 期初日期  mIndex
		    "<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesHuizongs["+fblength+"]/agototal' value='"+qichu+"' />"+   ////期初数量
		 	"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesHuizongs["+fblength+"]/nowtotal' value='"+kucunnum+"' />"+  // 库存数量
		    
		    "<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesHuizongs["+fblength+"]/cameinusername' value='"+applyusername+"' />"+		
			"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesHuizongs["+fblength+"]/cameintime'   value='"+times+"' />"+
					
			"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesHuizongs["+fblength+"]/cameinaddress'  value='"+address+"' />"+   				
			"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesHuizongs["+fblength+"]/lingyongtype' value='1' />"+						
			"</tr>";	
		  }		  		  
		   return fenbohtml;
  }
  //循环查找 汇总中的工服类型在申请表格中是否对应的工服类型  如果不存在 则删除对应的工服类型 
  function  deleteHuiZongTr(){    //idnum    
     //循环汇总表格元素 
    for(var r=0;r<gftypeList.length;r++){ //汇总中的行 
     for(var j=1;j<mIndex;j++){ //循环申请表格  wlcodeid    
       var chimacode= jQuery("#gongzfchimaid"+j).val();//申请的工服类型 尺码      
         if(gftypeList[r]==chimacode) break;  //汇总表格里面存在对应元素 跳出外循环                                               
           else if(j==mIndex-1&&gftypeList[r]!=chimacode){//汇总表格中的工服类型在申请表格中最后一个类型都不存在 删除汇总中对应的行 
           //获取对应的行 
           var trindex=r+1;          
           // 移除对应的元素  
           gftypeList.remove(gftypeList[r]); 
           fblength--;
           //删除对应的行 jQuery("#tabidfenboid")
           document.getElementById("tabidfenboid").deleteRow(trindex); 
         }
       }              
     }      
      fenbomaxIndex=getMaxIndex();//获取汇总表格中最大下标 
      for(var j=1;j<fenbomaxIndex;j++){ //循环申请表格  是否删除后的元素
	  var chimaexist= jQuery("#gongzfchimaid"+j)==null?0:jQuery("#gongzfchimaid"+j).val();//申请的工服类型 尺码
      //汇总表格中是否存在删除的对应的尺码
      if(havecm==chimaexist&&havecm!=0)jQuery("#applycountid_"+j).val(0);//申请数量赋为0                     
    }        
    //获取汇总表格的对象
    var mTable = $id("tabidfenboid");
	var mTrs = mTable.getElementsByTagName("tr");
	var mTrLength = mTrs.length;
    var bjmax=0;
    //更新序号  (mTrs.length - 1)
	for(var i=1;i < mTrs.length;i++){
		var mTds = mTrs[i].getElementsByTagName("td");
		var sTd  = mTds[0];		//第一个td
		sTd.innerHTML = ""+i;
		var kval= mTds[5].innerHTML;//获取里面最大下标文本	 
		
		bjmax=parseInt(kval.substring(kval.indexOf("_")+1,kval.length));//获取里面最大下标
		if(i==1)maxindex=bjmax;//首先赋值
		if(maxindex<bjmax)maxindex=bjmax;//拿取最大值
	}
      //cameinnumvalue(idnum);//更新入库数量 申领总数量          
  }
  
  //初始化汇总表格  mIndexHZ 下标
  function trInitHuiZong(wlcode,gongfuchima,gongfuchimaname,agototal,agotime,applytotalnum,cameintime,cameinusername,nowtotal,cameinaddress,lingyongtype,hzcameinnum){
     	// 工作服信息  
	var trHTML = "";	 

	 trHTML +="<tr><td align='center'>"+mIndexHZ+"</td> <td align='center'>"+gongfuchimaname+"</td><td align='center'>"+wlcode+"</td>"+
		    // alert(selforgtype); //期初数量    	 期初日期 agotime    库存数量  	kucnunshuliangid   	  
		    "<td align='center'>"+agototal+" </td>"+   	            // <span id='agonum"+fblength+"'></span>
	   	    "<td align='center'>"+agotime+"</td>"+                            // <span id='agotimeid"+fblength+"'></span>
	   	    "<td align='center'><span id='cameinnum_"+mIndexHZ+"'></span></td>"+
		    "<td align='center'>"+cameintime+"</td>"+
		    "<td align='center'>"+cameinusername+"</td>"+	    	    	    
		    "<td align='center'><span id='kucnunshuliangid"+mIndexHZ+"'></span></td>"+	     //kucnunshuliangid 库存数量
		    "<td align='center'>"+cameinaddress+"</td>"+
		    "<td align='center'> <span id='applytotalnum"+mIndexHZ+"'></span></td>"+
		    "<td align='center'><select id='lingyong"+mIndexHZ+"' disabled='true' >"+    // id='lingyong"
		    "<option value='1'>库存内</option><option value='2'>库存外</option></select></td>"+
	
	        "<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesHuizongs["+mIndexHZ+"]/wlcode' value='"+wlcode+"' />"+//物料编码 mIndex
		    "<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesHuizongs["+mIndexHZ+"]/gongfuchima' value='"+gongfuchima+"' />"+//工服类型编码 mIndex
		    "<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesHuizongs["+mIndexHZ+"]/gongfuchimaname' value='"+gongfuchimaname+"' />"+ //工服类型名称
		    "<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesHuizongs["+mIndexHZ+"]/applytotalnum' value='"+applytotalnum+"' />"+ //申领总数量 即为 
		    "<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesHuizongs["+mIndexHZ+"]/hzcameinnum' value='"+hzcameinnum+"' />"+ //入库数量 
	 	   
		    "<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesHuizongs["+mIndexHZ+"]/agotime'  value='"+agotime+"' />"+   // 期初日期  mIndex
		    "<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesHuizongs["+mIndexHZ+"]/agototal' value='"+agototal+"' />"+   ////期初数量
		 	"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesHuizongs["+mIndexHZ+"]/nowtotal' value='"+nowtotal+"' />"+  // 库存数量
		    
		    "<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesHuizongs["+mIndexHZ+"]/cameinusername' value='"+cameinusername+"' />"+		
			"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesHuizongs["+mIndexHZ+"]/cameintime'   value='"+cameintime+"' />"+
					
			"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesHuizongs["+mIndexHZ+"]/cameinaddress'  value='"+cameinaddress+"' />"+   				
			"<input type='hidden' name='ydbgworkcloth/ydBgWorkclothesHuizongs["+mIndexHZ+"]/lingyongtype' value='"+lingyongtype+"' />"+						
			"</tr>";				 					 	 
	 
	 mIndexHZ ++;
    gftypeList.push(gongfuchima);//不存在对应的工服类型 添加工服类型id
	jQuery("#tabidfenboid tr:last").after(trHTML);	//添加到表格 	  
  }
  
  //修改申请数量 
  function updateNum(){    
    //获取汇总表格的对象
    var mTable = $id("tabidfenboid");
    var hzmTrs = mTable.getElementsByTagName("tr");//汇总表格行 
    // 申请表格 
    var mTrs = $id("tabid").getElementsByTagName("tr");    		    
    //更新申请数量 hztableTrs spilt(),
   
	for(var k=1;k < hzmTrs.length;k++){//汇总值 	    
		var hzds = hzmTrs[k].getElementsByTagName("td");//汇总单元格
	    var hzTdxuhao  = hzds[0].innerHTML;		//第一个td  汇总表格中序号
		var hzchimaval  = hzds[1].innerHTML;//汇总中尺码名称
		var hzkcval  = parseInt(hzds[8].innerHTML); //库存数量 	
		var hzrukuval  = parseInt(hzds[5].innerHTML); //入库数量 
		
		hzTdxuhao=hzTdxuhao.trim();//parseInt
         
		var sTdnum=0;//申请数量
		for(var i=1;i < mTrs.length;i++){
		  var mTds = mTrs[i].getElementsByTagName("td");//申请tds
		  
		  if(hzchimaval==mTds[5].innerHTML){		   
			 sTdnum  +=parseInt($name("ydBgWorkclothesDetails["+i+"]/applycount").value);//获取申请数量
		     hzds[10].innerHTML=sTdnum;//汇总显示 申请总数量 
		     // 库存小于申请数量 时候   
		      if(hzkcval<sTdnum){
		          hzrukuval=sTdnum-hzkcval;//申请数量-库存数量=入库数量
		          hzds[5].innerHTML=hzrukuval; //入库数量显示	
		     }else {
		        hzds[5].innerHTML=0;//入库数量显示
		        hzrukuval=0;//入库数量保存
		      } 		      
		  } 
		}		
		 
		if(hzTdxuhao!=null&&hzTdxuhao!="") hzTdxuhao=parseInt(hzTdxuhao);//下标 		   			        
         //设置入库数量 
        $name("ydBgWorkclothesHuizongs["+hzTdxuhao+"]/hzcameinnum").value=hzrukuval; 
         //设置领用类型  
        if(hzrukuval>0){
          $name("ydBgWorkclothesHuizongs["+hzTdxuhao+"]/lingyongtype").value="2";//库存外 
          hzds[11].innerHTML="库存外";
        } 	  		 
        else {
         $name("ydBgWorkclothesHuizongs["+hzTdxuhao+"]/lingyongtype").value="1"; //库存内 	
         hzds[11].innerHTML="库存内";  		 
        }
		//设置总数量
		$name("ydBgWorkclothesHuizongs["+hzTdxuhao+"]/applytotalnum").value=sTdnum;		   		 		 		 
	}
	getkoukuan();
  }
  
  function getMaxIndex(){
     var spanArray = $jq("span[id^='cameinnum_']");
     
	for(var i=0;i < spanArray.length;i++){
		var id = spanArray[i].id;
		getmax=parseInt(id.substring(id.indexOf("_")+1,id.length))+1;//获取里面最大下标
		if(i==0)fenbomaxIndex=getmax;//第一次赋值		
		if(getmax>fenbomaxIndex)fenbomaxIndex=getmax;//拿取最大值
	}  
	return fenbomaxIndex;  
  }
  
  //获取部门id 
  function  getOrgid(){
           //根据申请人的单位ID  
			  var mAjax = new Ajax("com.yd.soa.bpsbangong.workclothes.workclothesbizs.getCompanyInfo.biz"); //新建一个ajax请求
			  mAjax.addParam("orgid",orgid);//增加参数 orgid 流程申请人岗位ID  
			  mAjax.submit();//ajax提交  getValues --返回的是数组
			  //分拨中心
			  orgid = mAjax.getValue("root/data/companyid");//获取单位id值		  
  }
  
  	 	           	    
  function getkoukuan(){ //扣款金额，改为以实发数量来进行处理
       var tabl =  $id("tabid");
       for(var i=1;i<tabl.rows.length;i++){
		  	var  prices     =   $name("ydBgWorkclothesDetails["+i+"]/prices").value;
		  	//var applycount =	$name("ydBgWorkclothesDetails["+i+"]/applycount").value;
		  	var usenum =	$name("ydBgWorkclothesDetails["+i+"]/usenum").value;
			var  agoapply  =    $name("ydBgWorkclothesDetails["+i+"]/agoapplytime").value;
			var  usertype  =    $name("ydBgWorkclothesDetails["+i+"]/usertype").value;
			
			var jine;
			if(agoapply==""){//初次领用
				if(usenum<=2){//申请数量小于2
					jine = usenum*prices/2
				}
				else{
					
				    jine =  parseFloat( prices)  + parseFloat((usenum-2) * prices);
				}
				
			}else{//不是初次领用
				var days = xiangchaTiansu(agoapply);
				if((usertype==0&&days/1>=366) || (usertype==1&& days/1>=366*2))
				{	
					if(usenum<=2){//申请数量小于2
						jine = usenum*prices/2;
					}
					else{						
					    jine =  parseFloat( prices)  + parseFloat((usenum-2) * prices);
					}					
				}
				else{
					jine=usenum*prices;
				}
				/*if(days<366){//小于1年
					jine = applycount*prices;
				}else { //大于1年
					if(applycount<=2){//申请数量小于2
						jine = applycount*prices/2
					}
					else{
						
					    jine =parseFloat( prices) + parseFloat((applycount-2) * prices);
					}
				
				}*/
				
			}
			$name("ydBgWorkclothesDetails["+i+"]/koukuanmoney").value = jine;
		}
  }
  function versionnumber(){
  		var sqTablecount=0;
  		var hzTablecount=0;
  		var sqTable=$id("tabid").getElementsByTagName("tr").length ;
  		var hzTable=$id("tabidfenboid").getElementsByTagName("tr").length ;
  		for(var j=1;j<hzTable;j++){
  		var hzTablenum=$id("tabidfenboid").getElementsByTagName("tr")[j].getElementsByTagName("td")[10].getElementsByTagName("span")[0].innerHTML;
  		hzTablecount=hzTablecount+hzTablenum/1;
 		}
 		for(var j=1;j<sqTable-1;j++){
 		var sqTablenum=$id("tabid").getElementsByTagName("tr")[j].getElementsByTagName("td")[10].getElementsByTagName("INPUT")[0].value;	 			
  		sqTablecount=sqTablecount+sqTablenum/1;
 		}		
 	return sqTablecount==hzTablecount?true:false;
  }
  
  	/*
	 * 功能：导入Excel
	 * //批量导入功能
	 */
   function importExcel(){
	    //切换显示隐藏导入 
	 	jQuery("#excelimport").toggle();
   }
   
 
  