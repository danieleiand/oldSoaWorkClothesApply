//添加table行数  回调函数 
function callBackMaterial(returnValue){
	if(null == returnValue){
		return;
	}
	//returnValue 为物料对象的数组
	for(var i=0;i<returnValue.length;i++){
		if(null != mids && mids.length>0){
			var curMid = returnValue[i].matnr;
			if(mids.indexOf(curMid) >= 0){
				continue;
			}
		}
		if(checkinfo(returnValue[i].matnr)){
			var dictid=getDictid(returnValue[i].maktx);
			if(dictid>0){
				var trHtml = getTrHtml(returnValue[i],dictid);
				jQuery("#tabid tr:last").before(trHtml);
			}
		}else {
			if(i==returnValue.length-1){
				alert(gongfutypes.join()+'\n'+"以上“工服类型”已经存在，不能重复添加！");
				history.go(0);//刷新页面
			}
		}
	}
}
/**
*	tbId --> table id
*	startRowNum --> 序号启始行号 可选
*	inputNo --> 隐藏序号input位于第几个input 		可选
*/
function refreshTableOrderNo(tbId,startRowNum,inputNo){
	if(!startRowNum) startRowNum=1;
	var tbRows = $id(tbId).rows;
	for(var i=startRowNum;i<tbRows.length ;i++){
		if(tbRows[i].cells[1]){
			tbRows[i].cells[1].innerText=i-startRowNum+1;
			if(inputNo){
				var inputs = tbRows[i].getElementsByTagName("input");
				if(inputs){
					inputs[inputNo].value=i-startRowNum+1;
				}
			}
		}
	}
} 
var gongfutypes=new Array();
//检查新增的工服是否已存在
function checkinfo(mid){
 var mAjax = new Ajax("com.yd.soa.bpsbangong.workclothes.workclothesbizs.checkGongfutype.biz"); 
   //  mAjax.addParam("dicttypeid","YD_BG_GZF_CHIMA");
     mAjax.addParam("matnr",mid);
	 mAjax.submit();
	var gongfutype = mAjax.getValue("root/data/gongfutype");
	if(gongfutype!="-1"){//存在重复
		gongfutypes.push(gongfutype);
		return false;
	}else{
		return true;
	} 	 
}
function getDictid(maktx){
   var mAjax = new Ajax("com.yd.soa.bpsbangong.workclothes.workclothesbizs.getDictinfo.biz"); 
       mAjax.addParam("dicttypeid","YD_BG_GZF_CHIMA");
       mAjax.addParam("dictname",maktx);
	   mAjax.submit();    
	   var dictid = mAjax.getValue("root/data/dictid");
	   if(dictid=="-1"){
	   	 alert("”"+maktx+"“不在“YD_BG_GZF_CHIMA”业务字典之内，请前往配置！");
	   	 return -1;	
	   }else{
	     return dictid;
	   }
}

//获取tr的
function getTrHtml(m,dictid){
var length=jQuery(".chk").length; //长度    
var addHtml="" //字符串 
var xuhaonum=length+1;//
	 addHtml+="<tr>"+
         "<input type='hidden' name='workclothtypes["+xuhaonum+"]/matnr' value='"+m.matnr+"' />"+         
        "<td align='center'> <input class='chk' type='checkbox' /></td>"+
        "<td align='center'><input   name='workclothtypes["+xuhaonum+"]/fkdictypeid' size='3' value='"+dictid+"'readOnly='true'/></td>"+ 
         "<td align='center'><input  name='workclothtypes["+xuhaonum+"]/fkdictype' size='30' value='"+m.maktx+"'readOnly='true'/></td>"+
         "<td align='center'><input  name='workclothtypes["+xuhaonum+"]/bismt' value='"+m.bismt+"'readOnly='true'/> </td>"+
         "<td align='center'><input  name='workclothtypes["+xuhaonum+"]/cankaochima' validateAttr='maxLength=300;allowNull=false;'/> </td>"+
		"<td align='center'><input  name='workclothtypes["+xuhaonum+"]/money' size='6'  validateAttr='allowNull=false;type=double;fracDigit=2;totalDigit=20;' /> </td>"+
		"<td align='center'><select id='belongtypeid"+xuhaonum+"'   name='workclothtypes["+xuhaonum+"]/belongtypeid'  datacellEditor='true' >"+
			document.getElementById("bltype").innerHTML+
		" </select></td></tr>";
	return addHtml;
}

