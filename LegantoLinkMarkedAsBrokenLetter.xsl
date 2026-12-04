<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0"
				xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

	<xsl:include href="header.xsl" />
	<xsl:include href="senderReceiver.xsl" />
	<xsl:include href="mailReason.xsl" />
	<xsl:include href="footer.xsl" />
	<xsl:include href="style.xsl" />
	<xsl:include href="recordTitle.xsl" />
	<xsl:template match="/">
		<html>
			<xsl:if test="notification_data/languages/string">
				<xsl:attribute name="lang">
					<xsl:value-of select="notification_data/languages/string"/>
				</xsl:attribute>
			</xsl:if>

			<head>
				<title>
					<xsl:value-of select="notification_data/general_data/subject"/>
				</title>

				<xsl:call-template name="generalStyle" />
			</head>
			<body>
				<xsl:attribute name="style">
					<xsl:call-template name="bodyStyleCss" /><!-- style.xsl -->
				</xsl:attribute>
				
				<!--
				    COMMENTING THE REGULAR HEADER OUT because these are going to be sent to Jira, and the logo and title and date are 
				    a) unnecessary, and 
				    b) cluttering up the ticket.
				    
				<xsl:call-template name="head" />
				
				-->
				
				<div class="down-with-unnecessary-tables">
			        <div class="messageArea">
    					<div class="messageBody">
    					    <table style="text-align:left;">
    					        <tr>
    					            <th>List:</th>
    					            <td>
    					                <xsl:value-of select="notification_data/list_name" />
    					            </td>
    					        </tr>
    					        <tr>
    					            <th>
    					                Citation title:
    					            </th>
    					            <td>
    					                <xsl:value-of select="notification_data/item_title" />
    					            </td>
    					        </tr>
    					        <tr>
    					            <th>
    					                Citation ID:
    					            </th>
    					            <td>
    					                <xsl:value-of select="notification_data/assertion/entity_id" />
    					            </td>
    					        </tr>
    					        <xsl:if test="notification_data/type  !='fileDownload'">
    					            <tr>
    					                <th>
    					                    Reported link:
    					                </th>
    					                <td>
    					                    <xsl:element name="a">
    									        <xsl:attribute name="href">
    										        <xsl:value-of select="notification_data/item_url" />
    									        </xsl:attribute>
    									    <xsl:value-of select="/notification_data/assertion/parameters_map/map_entry/name/value" />
    								</xsl:element>
    					                </td>
    					            </tr>
    					        </xsl:if>
    					        <xsl:if test="notification_data/type  ='fileDownload'">
    					            <tr>
    					                <th>
    					                    Reported file:
    					                </th>
    					                <td>
    					                    <xsl:value-of select="notification_data/name" />
    					                </td>
    					            </tr>
    					        </xsl:if>
    					        <xsl:if test="/notification_data/user_feedback/feedback !=''">
    					            <tr>
    					                <th>
    					                    Submission comment:
    					                </th>
    					                <td>
    					                    <xsl:value-of select="/notification_data/user_feedback/feedback"/>
    					                </td>
    					            </tr>
    					        </xsl:if>

    					    </table>
    					    <xsl:if test="notification_data/leganto_url  !=''">
    					        <p>
    					            <xsl:element name="a">
								        <xsl:attribute name="href">
									        <xsl:value-of select="notification_data/leganto_url" />
								        </xsl:attribute>
								        View citation in Leganto.
							        </xsl:element>
    					        </p>
    					   </xsl:if>
    					</div>
				    </div>
			    </div>
				<!-- footer.xsl -->
			</body>
		</html>
	</xsl:template>
</xsl:stylesheet>
