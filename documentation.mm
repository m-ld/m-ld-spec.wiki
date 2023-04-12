<map version="freeplane 1.8.0">
<!--To view this file, download free mind mapping software Freeplane from http://freeplane.sourceforge.net -->
<node TEXT="documentation" FOLDED="false" ID="ID_210430498" CREATED="1595835228285" MODIFIED="1595835274332" STYLE="oval">
<font SIZE="18"/>
<hook NAME="MapStyle">
    <properties edgeColorConfiguration="#808080ff,#ff0000ff,#0000ffff,#00ff00ff,#ff00ffff,#00ffffff,#7c0000ff,#00007cff,#007c00ff,#7c007cff,#007c7cff,#7c7c00ff" show_icon_for_attributes="true" show_note_icons="true" fit_to_viewport="false"/>

<map_styles>
<stylenode LOCALIZED_TEXT="styles.root_node" STYLE="oval" UNIFORM_SHAPE="true" VGAP_QUANTITY="24.0 pt">
<font SIZE="24"/>
<stylenode LOCALIZED_TEXT="styles.predefined" POSITION="right" STYLE="bubble">
<stylenode LOCALIZED_TEXT="default" ICON_SIZE="12.0 pt" COLOR="#000000" STYLE="fork">
<font NAME="SansSerif" SIZE="10" BOLD="false" ITALIC="false"/>
</stylenode>
<stylenode LOCALIZED_TEXT="defaultstyle.details"/>
<stylenode LOCALIZED_TEXT="defaultstyle.attributes">
<font SIZE="9"/>
</stylenode>
<stylenode LOCALIZED_TEXT="defaultstyle.note" COLOR="#000000" BACKGROUND_COLOR="#ffffff" TEXT_ALIGN="LEFT"/>
<stylenode LOCALIZED_TEXT="defaultstyle.floating">
<edge STYLE="hide_edge"/>
<cloud COLOR="#f0f0f0" SHAPE="ROUND_RECT"/>
</stylenode>
</stylenode>
<stylenode LOCALIZED_TEXT="styles.user-defined" POSITION="right" STYLE="bubble">
<stylenode LOCALIZED_TEXT="styles.topic" COLOR="#18898b" STYLE="fork">
<font NAME="Liberation Sans" SIZE="10" BOLD="true"/>
</stylenode>
<stylenode LOCALIZED_TEXT="styles.subtopic" COLOR="#cc3300" STYLE="fork">
<font NAME="Liberation Sans" SIZE="10" BOLD="true"/>
</stylenode>
<stylenode LOCALIZED_TEXT="styles.subsubtopic" COLOR="#669900">
<font NAME="Liberation Sans" SIZE="10" BOLD="true"/>
</stylenode>
<stylenode LOCALIZED_TEXT="styles.important">
<icon BUILTIN="yes"/>
</stylenode>
</stylenode>
<stylenode LOCALIZED_TEXT="styles.AutomaticLayout" POSITION="right" STYLE="bubble">
<stylenode LOCALIZED_TEXT="AutomaticLayout.level.root" COLOR="#000000" STYLE="oval" SHAPE_HORIZONTAL_MARGIN="10.0 pt" SHAPE_VERTICAL_MARGIN="10.0 pt">
<font SIZE="18"/>
</stylenode>
<stylenode LOCALIZED_TEXT="AutomaticLayout.level,1" COLOR="#0033ff">
<font SIZE="16"/>
</stylenode>
<stylenode LOCALIZED_TEXT="AutomaticLayout.level,2" COLOR="#00b439">
<font SIZE="14"/>
</stylenode>
<stylenode LOCALIZED_TEXT="AutomaticLayout.level,3" COLOR="#990000">
<font SIZE="12"/>
</stylenode>
<stylenode LOCALIZED_TEXT="AutomaticLayout.level,4" COLOR="#111111">
<font SIZE="10"/>
</stylenode>
<stylenode LOCALIZED_TEXT="AutomaticLayout.level,5"/>
<stylenode LOCALIZED_TEXT="AutomaticLayout.level,6"/>
<stylenode LOCALIZED_TEXT="AutomaticLayout.level,7"/>
<stylenode LOCALIZED_TEXT="AutomaticLayout.level,8"/>
<stylenode LOCALIZED_TEXT="AutomaticLayout.level,9"/>
<stylenode LOCALIZED_TEXT="AutomaticLayout.level,10"/>
<stylenode LOCALIZED_TEXT="AutomaticLayout.level,11"/>
</stylenode>
</stylenode>
</map_styles>
</hook>
<hook NAME="AutomaticEdgeColor" COUNTER="10" RULE="ON_BRANCH_CREATION"/>
<node TEXT="missing" POSITION="left" ID="ID_1442224558" CREATED="1595835380656" MODIFIED="1596783972569">
<edge COLOR="#00ff00"/>
<node TEXT="garbage collection" ID="ID_1431266124" CREATED="1597147301102" MODIFIED="1597147315156"><richcontent TYPE="NOTE">

<html>
  <head>
    
  </head>
  <body>
    <p>
      e.g. journal
    </p>
  </body>
</html>
</richcontent>
</node>
</node>
<node TEXT="m-ld.org" POSITION="right" ID="ID_118559334" CREATED="1595835346948" MODIFIED="1595835521839">
<edge COLOR="#ff00ff"/>
<node TEXT="home" ID="ID_853602176" CREATED="1595835563373" MODIFIED="1595836443049">
<node TEXT="why are you here" ID="ID_1973314954" CREATED="1595866712026" MODIFIED="1595918940769">
<node TEXT="I&apos;m trying to build collaboration features" ID="ID_742978813" CREATED="1595867562791" MODIFIED="1596881879925"/>
<node TEXT="I&apos;m constructing state from messages" ID="ID_1698592456" CREATED="1595867819177" MODIFIED="1596881879926"/>
<node TEXT="Decentralise all the things!" ID="ID_1697436670" CREATED="1595867722192" MODIFIED="1596881879926"/>
</node>
<node TEXT="developer preview terms" ID="ID_1151236239" CREATED="1596442861125" MODIFIED="1596443004513" LINK="http://m-ld.org/#developer-preview"/>
</node>
<node TEXT="docs" ID="ID_1884028735" CREATED="1596272798747" MODIFIED="1596442983205" LINK="http://m-ld.org/doc">
<node TEXT="overview" ID="ID_1544868693" CREATED="1596524642100" MODIFIED="1596524648323">
<node TEXT="architecture" ID="ID_1330636977" CREATED="1596449858409" MODIFIED="1596881879926"/>
<node TEXT="use-cases" ID="ID_320747004" CREATED="1596353819097" MODIFIED="1596881879926"><richcontent TYPE="NOTE">

<html>
  <head>
    
  </head>
  <body>
    <p>
      from Narrative doc and Introduction doc
    </p>
  </body>
</html>
</richcontent>
</node>
</node>
<node TEXT="principles" ID="ID_857479262" CREATED="1595865988234" MODIFIED="1595865990961">
<node TEXT="Decentralisation" ID="ID_618583013" CREATED="1595835606110" MODIFIED="1596524339889"><richcontent TYPE="NOTE">

<html>
  <head>
    
  </head>
  <body>
    <p>
      In principle, **m-ld** clones are &quot;cattle, not pets&quot;, and can be created and
    </p>
    <p>
      destroyed with impunity; thus achieving comparable resilience and cost savings
    </p>
    <p>
      over traditional databases to microservices in containers over monolithic
    </p>
    <p>
      application servers.
    </p>
  </body>
</html>
</richcontent>
<node TEXT="how authority?" ID="ID_921104487" CREATED="1595866799536" MODIFIED="1595866808041"/>
<node TEXT="traceability" ID="ID_328686790" CREATED="1595866823507" MODIFIED="1595866826739"/>
</node>
<node TEXT="Structured Data" ID="ID_782235523" CREATED="1595835756388" MODIFIED="1595835762489">
<node TEXT="graphiness" ID="ID_225323170" CREATED="1595836677401" MODIFIED="1595836683529"/>
<node TEXT="data types" ID="ID_122313987" CREATED="1595866761459" MODIFIED="1595866767206"/>
<node TEXT="volume" ID="ID_633591930" CREATED="1595867075351" MODIFIED="1595867079764"/>
<node TEXT="W3C Standards" ID="ID_855652035" CREATED="1595835599411" MODIFIED="1595835779712">
<node TEXT="why JSON?" ID="ID_792928320" CREATED="1595866565616" MODIFIED="1595866569354"/>
</node>
</node>
<node TEXT="Concurrency Model" ID="ID_1276500002" CREATED="1595835797833" MODIFIED="1596443053973" LINK="http://m-ld.org/doc/#concurrency">
<node TEXT="eventual consistency" ID="ID_1319345244" CREATED="1596440049319" MODIFIED="1596441899585"><richcontent TYPE="NOTE">

<html>
  <head>
    
  </head>
  <body>
    <p>
      The *C* in the ACID (Atomicity, Consistency, Isolation, Durability) properties
    </p>
    <p>
      of database transactions is usually taken to include both consistency and
    </p>
    <p>
      integrity, as defined here.
    </p>
    <p>
      
    </p>
    <p>
      <a charset="utf-8" href="https://people.eecs.berkeley.edu/~brewer/cs262b-2004/PODC-keynote.pdf">https://people.eecs.berkeley.edu/~brewer/cs262b-2004/PODC-keynote.pdf</a>
    </p>
    <p>
      <a charset="utf-8" href="http://blog.thislongrun.com/2015/03/the-confusing-cap-and-acid-wording.html">http://blog.thislongrun.com/2015/03/the-confusing-cap-and-acid-wording.html </a>
    </p>
    <p>
      <a charset="utf-8" href="https://www.quora.com/What-is-the-difference-between-integrity-and-consistency-in-databases">https://www.quora.com/What-is-the-difference-between-integrity-and-consistency-in-databases</a>
    </p>
  </body>
</html>
</richcontent>
</node>
<node TEXT="conflict principle" ID="ID_1649008389" CREATED="1595836222350" MODIFIED="1595836675785">
<node TEXT="integrity constraints" ID="ID_901949394" CREATED="1595866527787" MODIFIED="1595866535335"/>
</node>
</node>
<node TEXT="Realtime updates" ID="ID_1370343413" CREATED="1595835762805" MODIFIED="1595835766739">
<node TEXT="liveness in principle" ID="ID_146001098" CREATED="1595865912736" MODIFIED="1596637013780"/>
</node>
<node TEXT="Multi-platform" ID="ID_1086638236" CREATED="1595835782914" MODIFIED="1595835791202"/>
<node TEXT="Security" ID="ID_1941253811" CREATED="1596697894032" MODIFIED="1596697896048">
<node TEXT="encryption" ID="ID_21056097" CREATED="1596699588650" MODIFIED="1596699602760">
<node TEXT="at rest" ID="ID_866107935" CREATED="1596699603265" MODIFIED="1596699605583"/>
<node TEXT="wire" ID="ID_655459447" CREATED="1596699606055" MODIFIED="1596699608284"/>
</node>
<node TEXT="access control" ID="ID_1269766435" CREATED="1595866776504" MODIFIED="1596622754981"/>
<node TEXT="non-repudiation" ID="ID_1919454523" CREATED="1596626187850" MODIFIED="1596626194388"/>
<node TEXT="bad actors" ID="ID_209114990" CREATED="1595865414775" MODIFIED="1595865434914"/>
</node>
</node>
<node TEXT="implementation" ID="ID_1956485522" CREATED="1595866006786" MODIFIED="1596524557598">
<node TEXT="platforms" ID="ID_887637363" CREATED="1595866026963" MODIFIED="1595866034405"/>
<node TEXT="messaging" ID="ID_675686911" CREATED="1595866034912" MODIFIED="1595866038261">
<node TEXT="Ably limits" ID="ID_1827884405" CREATED="1595917227144" MODIFIED="1595917250378"/>
</node>
<node TEXT="trade-offs" ID="ID_13675993" CREATED="1595866511539" MODIFIED="1595866515168">
<node TEXT="scale vs. resilience" ID="ID_1686421638" CREATED="1596620253216" MODIFIED="1596620268821"/>
</node>
</node>
</node>
<node TEXT="FAQ" ID="ID_1583879864" CREATED="1595835834066" MODIFIED="1595835836710">
<node TEXT="how is data secured" ID="ID_806095466" CREATED="1595836105706" MODIFIED="1595836136578"/>
<node TEXT="what do i need" ID="ID_523131174" CREATED="1595836119338" MODIFIED="1595836123682"/>
<node TEXT="where is my data" ID="ID_1708586680" CREATED="1595836124758" MODIFIED="1595836129462"/>
<node TEXT="what can it do" ID="ID_1354993307" CREATED="1595866943898" MODIFIED="1595866949613">
<node TEXT="what do I use it for" ID="ID_111658313" CREATED="1595867447984" MODIFIED="1595867457038"/>
<node TEXT="what can&apos;t it do" ID="ID_1411513121" CREATED="1595916474131" MODIFIED="1595916478583"/>
</node>
<node TEXT="why not x" ID="ID_90064612" CREATED="1595867457522" MODIFIED="1595867495455"/>
<node TEXT="can I use it now" ID="ID_297879588" CREATED="1595916479482" MODIFIED="1595916505526"/>
<node TEXT="how does it work?" ID="ID_1280669976" CREATED="1595865693079" MODIFIED="1595865698623"/>
</node>
<node TEXT="keywords" ID="ID_1033787214" CREATED="1595867026952" MODIFIED="1595867034402"/>
</node>
<node TEXT="spec.m-ld.org" POSITION="right" ID="ID_173946195" CREATED="1595835352336" MODIFIED="1596286013779">
<edge COLOR="#00ffff"/>
<node TEXT="architecture" ID="ID_1151774851" CREATED="1595836466884" MODIFIED="1596449877962">
<arrowlink SHAPE="CUBIC_CURVE" COLOR="#000000" WIDTH="2" TRANSPARENCY="200" FONT_SIZE="9" FONT_FAMILY="SansSerif" DESTINATION="ID_1330636977" STARTINCLINATION="556;0;" ENDINCLINATION="556;0;" STARTARROW="NONE" ENDARROW="DEFAULT"/>
</node>
<node TEXT="API" ID="ID_460299398" CREATED="1595836469827" MODIFIED="1595836471363">
<node TEXT="json-rql" ID="ID_1399438385" CREATED="1595836476587" MODIFIED="1595836504418"/>
<node TEXT="follow + ticks" ID="ID_599965331" CREATED="1595836504794" MODIFIED="1595836542220"/>
<node TEXT="integrity" ID="ID_649949023" CREATED="1595836549242" MODIFIED="1596448891249">
<arrowlink SHAPE="CUBIC_CURVE" COLOR="#000000" WIDTH="2" TRANSPARENCY="200" FONT_SIZE="9" FONT_FAMILY="SansSerif" DESTINATION="ID_901949394" STARTINCLINATION="678;0;" ENDINCLINATION="678;0;" STARTARROW="NONE" ENDARROW="DEFAULT"/>
<richcontent TYPE="NOTE">

<html>
  <head>
    
  </head>
  <body>
    <p>
      Just how conflicts can be noticed and resolved with the available APIs.
    </p>
  </body>
</html>
</richcontent>
</node>
</node>
<node TEXT="data semantics" ID="ID_1183460698" CREATED="1597691457571" MODIFIED="1597691460803">
<node TEXT="@list + list constraints" ID="ID_893120393" CREATED="1595836274864" MODIFIED="1596784023747"/>
<node TEXT="no NULLs" ID="ID_502424926" CREATED="1597240327708" MODIFIED="1597240331075">
<node TEXT="equivalence of [], undefined, null" ID="ID_1525459485" CREATED="1597240335235" MODIFIED="1597240345598"/>
</node>
<node TEXT="set semantics" ID="ID_1655028359" CREATED="1597421448089" MODIFIED="1597421453893"/>
</node>
<node TEXT="protocol" ID="ID_315247935" CREATED="1595867923525" MODIFIED="1596449828641">
<icon BUILTIN="button_cancel"/>
<node TEXT="tba" ID="ID_1929641715" CREATED="1595867930046" MODIFIED="1595867934444"/>
<node TEXT="registry &amp; genesis" ID="ID_756479411" CREATED="1596446796169" MODIFIED="1596446802516"/>
<node TEXT="messaging requirements" ID="ID_516035768" CREATED="1595918530500" MODIFIED="1595918536659">
<node TEXT="split-brain" ID="ID_1709615646" CREATED="1595918537508" MODIFIED="1595918588920"/>
</node>
</node>
</node>
<node TEXT="js.m-ld.org" POSITION="right" ID="ID_993534497" CREATED="1595835357479" MODIFIED="1595835525502">
<edge COLOR="#7c0000"/>
<node TEXT="local dev: in-browser?" ID="ID_1749591151" CREATED="1595865451134" MODIFIED="1595865462331"/>
</node>
<node TEXT="json-rql.org" POSITION="right" ID="ID_401022348" CREATED="1595835362555" MODIFIED="1595835527267">
<edge COLOR="#00007c"/>
</node>
</node>
</map>
