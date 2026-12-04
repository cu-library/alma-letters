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
<!-- 
    INTERNAL CODE: LegantoMarkedAsBrokenResolvedLetter
    LETTER EDITOR NAME: Leganto Mark as broken resolved letter
-->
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

				<xsl:call-template name="head" /><!-- header.xsl -->
				<div class="down-with-unnecessary-tables">
    				<xsl:call-template name="toWhomIsConcerned2" /> <!-- mailReason.xsl -->
    
    				<div class="messageArea">
    					<div class="messageBody">
    					    <p>
    					        Thank you for reporting a broken link in your reading list.
    					    </p>
    					    <table style="text-align:left;">
    					        <tr>
    					            <th>List:</th>
    					            <td>
    					                <xsl:value-of select="notification_data/list_name" />
    					            </td>
    					        </tr>
    					        <tr>
    					            <th>
    					                Item:
    					            </th>
    					            <td>
    					                <xsl:value-of select="notification_data/item_title" />
    					            </td>
    					        </tr>
    					        <tr>
    					            <th>
    					                Reported on:
    					            </th>
    					            <td>
    					                <xsl:value-of select="notification_data/assertion/create_date" />
    					            </td>
    					        </tr>
    					    </table>
    					    <xsl:choose>
    					        <xsl:when test="notification_data/note_to_student!=''">
    					                					        <p>
    					            <xsl:value-of select="notification_data/note_to_student" />
    					        </p>
    					        </xsl:when>
    					        <xsl:otherwise>
    					            <p>This issue has been marked as resolved. 
    					            If you still cannot access the resource, please contact 
    					            <xsl:call-template name="courseReservesEmail" />.</p>
    					        </xsl:otherwise>
    					    </xsl:choose>
    					    <xsl:if test="notification_data/note_to_student!=''">
    					        <p>
    					            <xsl:value-of select="notification_data/note_to_student" />
    					        </p>
    					    </xsl:if>
    						<xsl:if test="notification_data/leganto_url  !=''">
    						    <p>
    						        <strong>
    						            View 
    						            <xsl:element name="a">
    									    <xsl:attribute name="href">
    										    <xsl:value-of select="notification_data/leganto_url" />
    									    </xsl:attribute>
    									    <xsl:value-of select="normalize-space(notification_data/item_title)" />
    								    </xsl:element>
    								    in <xsl:value-of select="notification_data/list_name" />.
    						        </strong>
    						    </p>
    						</xsl:if>
    					</div>
    				</div>
                    <xsl:call-template name="courseReservesSignature" />
				</div>
			</body>
		</html>
	</xsl:template>
</xsl:stylesheet>
