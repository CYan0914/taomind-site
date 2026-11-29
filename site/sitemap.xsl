<?xml version="1.0" encoding="UTF-8"?>
<!-- 仅用于让浏览器把 sitemap.xml 渲染成可读目录；Google 不看这个样式表 -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:sm="http://www.sitemaps.org/schemas/sitemap/0.9"
                exclude-result-prefixes="sm">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <xsl:template match="/">
    <html lang="zh">
      <head>
        <meta charset="utf-8"/>
        <meta name="viewport" content="width=device-width, initial-scale=1"/>
        <title>TaoMind · 站点地图</title>
        <style>
          body{margin:0;padding:2rem 1rem;background:#fbf9f4;color:#3d372f;
               font-family:-apple-system,BlinkMacSystemFont,"Segoe UI","PingFang SC","Hiragino Sans GB","Microsoft YaHei",sans-serif;
               line-height:1.65}
          .wrap{max-width:780px;margin:0 auto}
          h1{font-size:1.5rem;font-weight:600;margin:0 0 .3rem}
          p.sub{color:#8a8175;margin:0 0 1.6rem;font-size:.92rem}
          ul{list-style:none;padding:0;margin:0}
          li{border-bottom:1px solid #e8e2d6;padding:.45rem 0;font-size:.95rem}
          a{color:#8a6d3b;text-decoration:none}
          a:hover{text-decoration:underline}
          .lm{color:#a89e90;font-size:.8rem;margin-left:.5rem}
          footer{margin-top:2rem;color:#8a8175;font-size:.85rem}
        </style>
      </head>
      <body>
        <div class="wrap">
          <h1>站点地图</h1>
          <p class="sub">
            TaoMind 经文库的全部页面。
            <a href="https://www.taomindapp.com/library/">返回全部经文 →</a>
          </p>
          <ul>
            <xsl:for-each select="//sm:url">
              <xsl:sort select="sm:loc"/>
              <li>
                <a>
                  <xsl:attribute name="href"><xsl:value-of select="sm:loc"/></xsl:attribute>
                  <xsl:value-of select="sm:loc"/>
                </a>
                <span class="lm"><xsl:value-of select="sm:lastmod"/></span>
              </li>
            </xsl:for-each>
          </ul>
          <footer>© 2026 TaoMind · <a href="https://apps.apple.com/app/id6792008756">下载 App</a></footer>
        </div>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
