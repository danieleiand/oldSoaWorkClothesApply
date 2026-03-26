<%@page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8"%>
<%@ include file="/comm/statistic/query_head.jsp"%>
<%--1 action需要修改 --%>
<h:script src="/ydsoacomm/jquery/jquery-1.7.2.min.js"/>
<h:form id="query_form" name="query_form" action="com.yd.soa.bpsbangong.workclothes.query.flow" checkType="blur" target="_self" method="post" onsubmit="return checkForm(this);">
    <input type="hidden" name="_eosFlowAction" value="pageQuery"/>    
    <w:panel id="panel1" width="100%" title="工作服申领流程查询 ">	<%--2 title需要修改 --%>
     	<%@ include file="/comm/statistic/query_form.jsp"%>	
    </w:panel>
</h:form>
<script type="text/javascript">
		$jq = jQuery.noConflict();
		function downWorkclothExcle(){
			var url = "<%=com.yd.soa.comm.PropertiesCacheUtil.getKey("soa.ireport.project.url") %>com.yd.soa.pb.report.workclothInfo.flow?";	
			url += $jq("#query_form input[type='hidden'][name^='criteria']").serialize();
			window.open(url, "chartIframe1629");
		}
</script>
<h:form name="page_form" id="sss" action="com.yd.soa.bpsbangong.workclothes.query.flow" method="post"><%--3 action需要修改 --%>
<h:script src="/ydsoacomm/scripts/applytime_checked.js"/>
	<input type="hidden" name="_eosFlowAction" id="page_form_action" value="pageQuery">
	<h:hiddendata property="criteria" />
	<h:hidden property="page/begin" />
	<h:hidden property="page/length" />
	<h:hidden property="page/count" />
	<h:hidden property="page/isCount" />
	<w:panel id="list_panel" width="100%" title="工作服申领流程列表"><%--4 title需要修改 --%>
		<table align="center" border="0" width="100%" class="EOS_table">
			<tr>
				<th>申请序号</th>
				<th>流程序号</th>
				<th>申请人</th>
				<th>申请时间</th>     
				<th>填表时间</th>
				<th>申请人单位</th>
				<th>申请人部门</th> 
				<th>经办人</th>
				<%-- <th>最后修改时间</th>业务1 --%>
				<%-- <th>其他备注</th>  业务2 --%>
				<th>状态</th>
				<th>操作</th>
			</tr>
		<l:iterate property="querys" id="id1">
			<tr class="<l:output evenOutput='EOS_table_row'/>">
				<td><b:write iterateId="id1" property="applyno"/></td>
				<td><b:write iterateId="id1" property="processinstid" /></td>
				<td><b:write iterateId="id1" property="applerid"/>_<b:write iterateId="id1" property="appler"/></td>
				<td><b:write iterateId="id1" property="appdate"	formatPattern="yyyy-MM-dd HH:mm:ss" /></td>
				<td><b:write iterateId="id1" property="createtime"	formatPattern="yyyy-MM-dd HH:mm:ss" /></td>
				<td><b:write iterateId="id1" property="applyunit" /></td>
				<td title="<b:write iterateId='id1' property='department'/>">
				<script type="text/javascript">
					var department = '<b:write iterateId="id1" property="department"/>';
					if(department.lastIndexOf("/")>0) {
						department = department.substr(department.lastIndexOf("/")+1,department.length-1);
					}
					document.write(department);
				</script>
				</td>
				<td><b:write iterateId="id1" property="fillman" /></td>	
				<%--<td><b:write iterateId="id1" property="updatetime" formatPattern="yyyy-MM-dd HH:mm:ss" /></td>		
				<td><b:write iterateId="id1" property="remark"   /></td>--%>
				<td><d:write iterateId="id1" property="condition" dictTypeId="DIP_CONDITION"/></td>
				<td align="center"><input type="button" value="查  看" class="button"
					onclick="workflowdetailstatistic('<b:write iterateId='id1' property='processinstid'/>', '<b:write iterateId='id1' property='applyno'/>','<b:write iterateId='id1' property='processdefname'/>');">&nbsp;&nbsp;
				</td>
			</tr>
		</l:iterate>
           <tr>
				<td colspan="14" class="command_sort_area">
				<div align="center"><input type="button" value="导出查询结果"
					class="button" onclick="downWorkclothExcle();" <l:empty property="querys" >disabled</l:empty> >
					<font color="red">大于5000 不能导出，请缩小查询范围</font></div>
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
<div id="chartDiv1629" style="display: none;">
<iframe id="chartIframe1629" name="chartIframe1629" frameborder="no" border="0" marginwidth="0" marginheight="0" scrolling="no" 
			 style="width:100%;height:300px;border-style: none;" src="#"></iframe>
</div>
</body>
</html>