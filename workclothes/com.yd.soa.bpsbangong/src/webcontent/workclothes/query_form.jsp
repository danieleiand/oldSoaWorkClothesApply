<%@page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8"%>
<h:script src="/ydsoacomm/jquery/jquery-1.7.1.min.js" />
<script type="text/javascript">
jQuery.noConflict();
</script>
<table align="center" id="condition_table" border="0" width="100%" class="form_table">
        <tr>
          <td class="form_label" width="10%">
            领用人工号
          </td>
          <td colspan="1" width="23%">
            <h:text property="criteria/_expr[1]/empid"  id="empid"/>
            <h:hidden property="criteria/_expr[1]/_op" value="=" />
            
          </td>
          <td class="form_label" width="10%">
            领用人姓名
          </td>
          <td colspan="1" width="23%">
            <h:text property="criteria/_expr[2]/empname"  id="empname"/>
            <h:hidden property="criteria/_expr[2]/_op" value="like"/>
            <h:hidden property="criteria/_expr[2]/_likeRule" value="all"/>
            
          </td>
           <td class="form_label" width="10%">
           所属单位
          </td>
          <td width="24%">
            <h:text property="criteria/_expr[3]/applyunit" size="20" id="applyunit"/>
            <h:hidden property="criteria/_expr[3]/_op" value="like"/>
            <h:hidden property="criteria/_expr[3]/_likeRule" value="all"/>
          		<w:lookup name="lookupName2" id="lookupName2"
					lookupUrl="com.yd.soa.comm.org.SelectOrgsExt.flow" height="470"
					width="450" dialogTitle="选择单位" style="width: 0px"
					onReturnFunc="returnFunc6"/>
				<script type="text/javascript">
				function returnFunc6(args){
					if(null != args && args.length == 2)
					{
						var org = args[1][0];
						$id("applyunit").value=org.orgname;
				 	}
				}
				</script>
          </td>
        </tr>
        <tr>
         
          <td class="form_label" >
          所属部门
          </td>
          <td colspan="1" >
            <h:text property="criteria/_expr[4]/department" id="department"/>
            <h:hidden property="criteria/_expr[4]/_op" value="like"/>
            <h:hidden property="criteria/_expr[4]/_likeRule" value="all"/>
          </td>
          <td class="form_label">
           领用时间
          </td>
          <td colspan="1">
			 <h:hidden property="criteria/_expr[5]/lingyongDate" id="lingyongDate"/>
             <h:hidden property="criteria/_expr[5]/_op" value="like"/>
             <h:hidden property="criteria/_expr[5]/_likeRule" value="all"/>
          	
            <select onchange="getAppDate();" id="lingquYear">
            	<option value="" selected>请选择</option>
            	<option value="2011">2011</option>
            	<option value="2012">2012</option>
            	<option value="2013">2013</option>
            	<option value="2014">2014</option>
            	<option value="2015">2015</option>
				<option value="2016">2016</option>
				<option value="2017">2017</option>
				<option value="2018">2018</option>
				<option value="2019">2019</option>
				<option value="2020">2020</option>
				<option value="2021">2021</option>
				<option value="2022">2022</option>            
            </select>
            年
            
            &nbsp;&nbsp;
             <select  onchange="getAppDate();"  id="lingquMonth"> 
             		<option  value="" selected>请选择</option>
	             	<option value="1">1</option>
	            	<option value="2">2</option>
	            	<option value="3">3</option>
	            	<option value="4">4</option>
	            	<option value="5">5</option>
					<option value="6">6</option>
					<option value="7">7</option>
					<option value="8">8</option>
					<option value="9">9</option>
					<option value="10">10</option>
					<option value="11">11</option>
					<option value="12">12</option>  
	             </select>
	             月
          </td>
          
           <td class="form_label">
            工作服类型
          </td>
          <td>
            <d:select dictTypeId="YD_BG_GZF_CHIMA" property="criteria/_expr[6]/gongfuchima" nullLabel="----全部----" id="gongfuchima"/>
            <h:hidden property="criteria/_expr[6]/_op" value="="/>
          </td>
        </tr>
        <tr>
          <td class="form_label" width="10%">
            流程号
          </td>
          <td colspan="1" width="23%">
             <h:text property="criteria/_expr[7]/processinstid"  onblur="trimspace(this);" validateAttr="minValue=1;type=integer;isNull=true" />
             <h:hidden property="criteria/_expr[7]/_op" value="="/>  
          </td>
            
          </td>
          
        </tr>        
        
        <tr class="form_bottom">
          <td colspan="6" class="form_bottom">
            <input type="hidden" name="criteria/_entity" value="com.yd.soa.bpsclient.statistic.statistic.WorkItemList">
            每页显示
            <h:text size="2" property="page/length"  value="10" validateAttr="minValue=1;maxValue=100;type=integer;isNull=true" />
            <input type="hidden" name="page/begin" value="0">
            <input type="hidden" name="page/isCount" value="true">
            <input type="button" value="查询" class="button" onclick="queryProcess();">
            <input type="button" value="重置" class="button" onclick="resetForm();">
          </td>
        </tr>
</table>
<script type="text/javascript">
  		function  getAppDate(){
  			var year=jQuery('#lingquYear option:selected') .val();
  			var month=jQuery('#lingquMonth option:selected') .val();
  			if(year!="" && month != ""){
  				$id("lingyongDate").value= year+"-"+month+"-1";
  			}else{
  				$id("lingyongDate").value= "";
  			}
  		}
  		window.onload=function()//
		{
		   //获得领用日期， 如果不为空那么
		   var lingyongDate = $id("lingyongDate").value;
		   if(lingyongDate!=""){
		   		ary=lingyongDate.split("-");
		   		$id("lingquYear").value=ary[0];
		   		$id("lingquMonth").value=ary[1];
		   }
		}
		function resetForm(){
			$id("lingquYear").value = "";
			$id("lingquMonth").value= "";
			$id("lingyongDate").value="";
			
			$id("empid").value="";
			$id("empname").value="";
			$id("applyunit").value="";
			$id("department").value="";
			$id("gongfuchima").value="";
		}
</script>
