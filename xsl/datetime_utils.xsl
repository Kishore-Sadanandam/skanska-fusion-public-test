<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
				xmlns:xs="http://www.w3.org/2001/XMLSchema"
				xmlns:fn="http://www.w3.org/2005/xpath-functions"
				xmlns:xp20="http://www.oracle.com/XSL/Transform/java/oracle.tip.pc.services.functions.Xpath20"
				exclude-result-prefixes="xs fn xp20">

  <xsl:template name="adjustDatetimeToCET">
    <xsl:param name="dt"/> 
    <xsl:param name="debug">false</xsl:param> 
	<xsl:if test="$dt != ''">
      <xsl:variable name="year" select="year-from-dateTime($dt)"/>
      <xsl:variable name="referenceDate" select="xs:date('1901-01-06')"/>
      <xsl:variable name="mar31" select="xs:date(concat($year, '-03-31'))"/>
      <xsl:variable name="lastSunMarDate" select="$mar31 - xs:dayTimeDuration(concat('P', (days-from-duration($mar31 - $referenceDate) mod 7), 'D'))"/>
      <xsl:variable name="dstStart" select="dateTime($lastSunMarDate, xs:time('01:00:00Z'))"/>
      <xsl:variable name="oct31" select="xs:date(concat($year, '-10-31'))"/>
      <xsl:variable name="lastSunOctDate" select="$oct31 - xs:dayTimeDuration(concat('P', (days-from-duration($oct31 - $referenceDate) mod 7), 'D'))"/>
      <xsl:variable name="dstEnd" select="dateTime($lastSunOctDate, xs:time('01:00:00Z'))"/>
	  <xsl:variable name="dstOffset" select="
        if ((xs:dateTime($dt) ge $dstStart and xs:dateTime($dt) lt $dstEnd) and ($year = 1916 or $year > 1980)) 
        then xs:dayTimeDuration('PT2H') 
        else xs:dayTimeDuration('PT1H')"/>
      <xsl:if test="$debug = true()">
        <xsl:message>
          dt: <xsl:value-of select="$dt"/>
          dstStart: <xsl:value-of select="$dstStart"/>
          dstEnd: <xsl:value-of select="$dstEnd"/>
          dstOffset: <xsl:value-of select="$dstOffset"/>
        </xsl:message>
	  </xsl:if>
      <xsl:value-of select="xp20:format-dateTime (adjust-dateTime-to-timezone($dt, $dstOffset), '[Y0001]-[M01]-[D01]')"/>
	</xsl:if>
  </xsl:template>

  <xsl:template name="adjustDatetimeToCurrentYearCET">
    <xsl:param name="dt"/> 
    <xsl:param name="debug">false</xsl:param> 
	<xsl:if test="$dt != ''">
      <xsl:variable name="currentDateTime" select="current-dateTime()"/>
      <xsl:variable name="year" select="year-from-dateTime($currentDateTime)"/>
      <xsl:variable name="referenceDate" select="xs:date('1901-01-06')"/>
      <xsl:variable name="mar31" select="xs:date(concat($year, '-03-31'))"/>
      <xsl:variable name="lastSunMarDate" select="$mar31 - xs:dayTimeDuration(concat('P', (days-from-duration($mar31 - $referenceDate) mod 7), 'D'))"/>
      <xsl:variable name="dstStart" select="dateTime($lastSunMarDate, xs:time('01:00:00Z'))"/>
      <xsl:variable name="oct31" select="xs:date(concat($year, '-10-31'))"/>
      <xsl:variable name="lastSunOctDate" select="$oct31 - xs:dayTimeDuration(concat('P', (days-from-duration($oct31 - $referenceDate) mod 7), 'D'))"/>
      <xsl:variable name="dstEnd" select="dateTime($lastSunOctDate, xs:time('01:00:00Z'))"/>
	  <xsl:variable name="dstOffset" select="
        if ((xs:dateTime($currentDateTime) ge $dstStart and xs:dateTime($currentDateTime) lt $dstEnd) and ($year = 1916 or $year > 1980)) 
        then xs:dayTimeDuration('PT2H') 
        else xs:dayTimeDuration('PT1H')"/>
      <xsl:if test="$debug = true()">
        <xsl:message>
          dt: <xsl:value-of select="$dt"/>
          dstStart: <xsl:value-of select="$dstStart"/>
          dstEnd: <xsl:value-of select="$dstEnd"/>
          dstOffset: <xsl:value-of select="$dstOffset"/>
        </xsl:message>
	  </xsl:if>
	  <xsl:value-of select="xp20:format-dateTime (adjust-dateTime-to-timezone($dt, $dstOffset), '[Y0001]-[M01]-[D01]')"/>
	</xsl:if>
  </xsl:template>
</xsl:stylesheet>