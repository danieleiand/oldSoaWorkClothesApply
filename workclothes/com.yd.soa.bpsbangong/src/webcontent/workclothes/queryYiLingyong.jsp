<%@page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8"%>
<%@ include file="/comm/statistic/query_head.jsp"%>
<%--1 action需要修改 --%>
<script type="text/javascript">
	var apply_button_ids="applystart,applyend";
	var mc=3;//月数
	var isTime = false;//是否显示时分秒
	var isInit = false;
	
	
	function queryProcess(){
    	document.getElementById("query_form").submit();
	}
</script>
<h:form id="query_form" name="query_form" action="com.yd.soa.bpsbangong.workclothes.queryHasLingqu.flow" checkType="blur" target="_self" method="post" onsubmit="return checkForm(this);">
    <input type="hidden" name="_eosFlowAction" value="pageQuery"/>    
    <w:panel id="panel1" width="100%" title="工作服领用流程查询 ">	<%--2 title需要修改 --%>
     	<%@ include file="/bpsbangong/workclothes/query_form.jsp"%>	
    </w:panel>
</h:form>
<h:form name="page_form" action="com.yd.soa.bpsbangong.workclothes.queryHasLingqu.flow" method="post"><%--3 action需要修改 --%>
	<input type="hidden" name="_eosFlowAction" id="page_form_action" value="pageQuery">
	<h:hiddendata property="criteria" />
	<h:hidden property="page/begin" />
	<h:hidden property="page/length" />
	<h:hidden property="page/count" />
	<h:hidden property="page/isCount" />
	<w:panel id="list_panel" width="100%" title="工作服领用记录"><%--4 title需要修改 --%>
		<table align="center" border="0" width="100%" class="EOS_table">
			<tr>
				<th>序号</th>
				<th>流程号</th>
				<th>领用人工号</th>
				<th>领用人姓名</th>
				<th>所属单位</th> 
				<th>所属部门</th>     
				<th>领用日期</th>
				<th>工作服类型</th>
				<th>申请数量</th> 
				<th>扣款金额</th>
				<th>查看</th>
			</tr>
		<l:iterate property="querys" id="id1" indexId="index">
			<tr class="<l:output evenOutput='EOS_table_row'/>">
				<td><b:write property='index' scope='p'/>  </td>
				<td><b:write iterateId="id1" property="processinstid" />
				<td><b:write iterateId="id1" property="empid" /></td>
				<td><b:write iterateId="id1" property="empname"/></td>
				<td><b:write iterateId="id1" property="applyunit"	 /></td>
				<td><b:write iterateId="id1" property="orgfullname"	 /></td>
				<td><b:write iterateId="id1" property="lingyongdate"	formatPattern="yyyy-MM-dd HH:mm:ss" /></td>
				<td>
					 <d:write  property="gongfuchima" iterateId="id1" dictTypeId="YD_BG_GZF_CHIMA"/>
				</td>
				<td><b:write iterateId="id1" property="applycount" /></td>
				<td><b:write iterateId="id1" property="koukuanmoney" /></td>
				<td align="center"><input type="button" value="查  看" class="button"
					onclick="workflowdetailstatistic('<b:write iterateId='id1' property='processinstid'/>', '<b:write iterateId='id1' property='applyno'/>','<b:write iterateId='id1' property='processdefname'/>');">&nbsp&nbsp
				</td>
			</tr>
		</l:iterate>
            <tr>
	<td colspan="14" class="command_sort_area">
	<div align="center"><input type="button" value="导出查询结果"
		class="button" onclick="download();" <l:empty property="querys" >disabled</l:empty> >
		<script type="text/javascript">
	var rows=5000//设置默认行数
</script>
		<font color="red">大于<script type="text/javascript">document.write(rows);</script> 不能导出，请缩小查询范围</font></div>
	<h4><l:equal property="page/isCount" targetValue="true">
                    共
                    <b:write property="page/count" />
                    条记录 第
                    <b:write property="page/currentPage" />
                    页/
                    <b:write property="page/totalPage" />
                    页
                  </l:equal> <l:equal property="page/isCount" targetValue="false">
                    第
                    <b:write property="page/currentPage" />
                    页
                  </l:equal> <input class="button" type="button"
		onclick="firstPage('page', 'pageQuery', null, null, 'page_form');"
		value="首  页"
		<l:equal property="page/isFirst" targetValue="true">disabled</l:equal>>
	<input class="button" type="button"
		onclick="prevPage('page', 'pageQuery', null, null, 'page_form');"
		value="上  页"
		<l:equal property="page/isFirst" targetValue="true">disabled</l:equal>>
	<input class="button" type="button"
		onclick="nextPage('page', 'pageQuery', null, null, 'page_form');"
		value="下  页"
		<l:equal property="page/isLast" targetValue="true">disabled</l:equal>>
	<l:equal property="page/isCount" targetValue="true">
		<input class="button" type="button"
			onclick="lastPage('page', 'pageQuery', null, null, 'page_form');"
			value="尾  页"
			<l:equal property="page/isLast" targetValue="true">disabled</l:equal>>
	</l:equal></h4>
	</td>
</tr>
		</table>
	</w:panel>
</h:form>
</viewlist>
</body>
</html>