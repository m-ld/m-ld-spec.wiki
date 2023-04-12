<map version="freeplane 1.8.0">
<!--To view this file, download free mind mapping software Freeplane from http://freeplane.sourceforge.net -->
<node TEXT="m-ld&#xa;constraints" FOLDED="false" ID="ID_1575690723" CREATED="1596794278322" MODIFIED="1597144737645" STYLE="oval">
<font SIZE="18"/>
<hook NAME="MapStyle">
    <properties edgeColorConfiguration="#808080ff,#ff0000ff,#0000ffff,#00ff00ff,#ff00ffff,#00ffffff,#7c0000ff,#00007cff,#007c00ff,#7c007cff,#007c7cff,#7c7c00ff" show_note_icons="true" fit_to_viewport="false"/>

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
<hook NAME="AutomaticEdgeColor" COUNTER="15" RULE="ON_BRANCH_CREATION"/>
<node TEXT="types" POSITION="right" ID="ID_608677235" CREATED="1596814403959" MODIFIED="1596880308901">
<edge COLOR="#ff00ff"/>
<node TEXT="single-value" ID="ID_1452671780" CREATED="1596814411508" MODIFIED="1596876404712"><richcontent TYPE="NOTE">

<html>
  <head>
    
  </head>
  <body>
    <p>
      <font face="Monospaced">if patch resolves to multiple values, </font>
    </p>
    <p>
      <font face="Monospaced">pick best value and remove others from patch or delete from state </font>
    </p>
    <p>
      
    </p>
    <p>
      <font face="Monospaced">{ </font>
    </p>
    <p>
      <font face="Monospaced">&nbsp;&nbsp;app1: insert val1 </font>
    </p>
    <p>
      <font face="Monospaced">&nbsp;&nbsp;app2: ? </font>
    </p>
    <p>
      <font face="Monospaced">&nbsp;&nbsp;app3: [ </font>
    </p>
    <p>
      <font face="Monospaced">&nbsp;&nbsp;&nbsp;&nbsp;insert val2 </font>
    </p>
    <p>
      <font face="Monospaced">&nbsp;&nbsp;&nbsp;&nbsp;delete val2 </font>
    </p>
    <p>
      <font face="Monospaced">&nbsp;&nbsp;] </font>
    </p>
    <p>
      <font face="Monospaced">} </font>
    </p>
    <p>
      
    </p>
    <p>
      <font face="Monospaced">val2 is the winner </font>
    </p>
    <p>
      <font face="Monospaced">no causality between apps </font>
    </p>
    <p>
      <font face="Monospaced">anyone who gets val2 after val1 will have nothing </font>
    </p>
    <p>
      <font face="Monospaced">anyone who gets val1 after (delete val2) will have val1 </font>
    </p>
    <p>
      
    </p>
    <p>
      <font face="Monospaced">the loser value matters when the winner is deleted </font>
    </p>
    <p>
      <font face="Monospaced">causality = &quot;because I got val2, I deleted val1 (so you'd better wait for val2)&quot; </font>
    </p>
    <p>
      
    </p>
    <p>
      <font face="Monospaced">--- </font>
    </p>
    <p>
      <font face="Monospaced">INSTANT + PUBLISH </font>
    </p>
    <p>
      
    </p>
    <p>
      <font face="Monospaced">{ </font>
    </p>
    <p>
      <font face="Monospaced">&nbsp;&nbsp;app1: [ </font>
    </p>
    <p>
      <font face="Monospaced">&nbsp;&nbsp;&nbsp;&nbsp;insert val1 </font>
    </p>
    <p>
      <font face="Monospaced">&nbsp;&nbsp;&nbsp;&nbsp;receive val2 -&gt; delete val1 </font>
    </p>
    <p>
      <font face="Monospaced">&nbsp;&nbsp;&nbsp;&nbsp;receive (delete val2) </font>
    </p>
    <p>
      <font face="Monospaced">&nbsp;&nbsp;] </font>
    </p>
    <p>
      <font face="Monospaced">&nbsp;&nbsp;app3: [ </font>
    </p>
    <p>
      <font face="Monospaced">&nbsp;&nbsp;&nbsp;&nbsp;insert val2 </font>
    </p>
    <p>
      <font face="Monospaced">&nbsp;&nbsp;&nbsp;&nbsp;delete val2 </font>
    </p>
    <p>
      <font face="Monospaced">&nbsp;&nbsp;&nbsp;&nbsp;receive val1 </font>
    </p>
    <p>
      <font face="Monospaced">&nbsp;&nbsp;&nbsp;&nbsp;receive (delete val1) </font>
    </p>
    <p>
      <font face="Monospaced">&nbsp;&nbsp;] </font>
    </p>
    <p>
      <font face="Monospaced">}</font>
    </p>
    <p>
      
    </p>
    <p>
      IF MANDATORY
    </p>
    <p>
      
    </p>
    <p>
      <font face="Monospaced">{ </font>
    </p>
    <p>
      <font face="Monospaced">&nbsp;&nbsp;app1: [ </font>
    </p>
    <p>
      <font face="Monospaced">&nbsp;&nbsp;&nbsp;&nbsp;insert val1 </font>
    </p>
    <p>
      <font face="Monospaced">&nbsp;&nbsp;&nbsp;&nbsp;receive val2 -&gt; delete val1</font>
    </p>
    <p>
      <font face="Monospaced">&nbsp;&nbsp;] </font>
    </p>
    <p>
      <font face="Monospaced">&nbsp;&nbsp;app3: [ </font>
    </p>
    <p>
      <font face="Monospaced">&nbsp;&nbsp;&nbsp;&nbsp;insert val2 </font>
    </p>
    <p>
      <font face="Monospaced">&nbsp;&nbsp;&nbsp;&nbsp;//delete val2 (can't)</font>
    </p>
    <p>
      <font face="Monospaced">&nbsp;&nbsp;&nbsp;&nbsp;receive val1 -&gt; delete val1 (never seen)</font>
    </p>
    <p>
      <font face="Monospaced">&nbsp;&nbsp;&nbsp;&nbsp;receive (delete val1)</font>
    </p>
    <p>
      <font face="Monospaced">&nbsp;&nbsp;] </font>
    </p>
    <p>
      <font face="Monospaced">}</font>
    </p>
  </body>
</html>
</richcontent>
</node>
<node TEXT="unique" ID="ID_1953611633" CREATED="1596814420137" MODIFIED="1596874964580">
<arrowlink SHAPE="CUBIC_CURVE" COLOR="#000000" WIDTH="2" TRANSPARENCY="200" DASH="3 3" FONT_SIZE="9" FONT_FAMILY="SansSerif" DESTINATION="ID_1452671780" STARTINCLINATION="41;0;" ENDINCLINATION="41;0;" STARTARROW="NONE" ENDARROW="DEFAULT"/>
<richcontent TYPE="NOTE">

<html>
  <head>
    
  </head>
  <body>
    <p>
      unique-key != single-value because unique key is first past the post
    </p>
    <p>
      
    </p>
    <p>
      {
    </p>
    <p>
      &nbsp;&nbsp;app1: js is boss
    </p>
    <p>
      &nbsp;&nbsp;app2: ?
    </p>
    <p>
      &nbsp;&nbsp;app3: [
    </p>
    <p>
      &nbsp;&nbsp;&nbsp;&nbsp;gs is boss
    </p>
    <p>
      &nbsp;&nbsp;&nbsp;&nbsp;oh wait no
    </p>
    <p>
      &nbsp;&nbsp;]
    </p>
    <p>
      }
    </p>
    <p>
      
    </p>
    <p>
      app1: js is boss (ignore gs)
    </p>
    <p>
      app3: js is boss
    </p>
    <p>
      app2: js OR nothing
    </p>
    <p>
      
    </p>
  </body>
</html>
</richcontent>
</node>
<node TEXT="mandatory" ID="ID_938124959" CREATED="1596814429768" MODIFIED="1596818226426"><richcontent TYPE="NOTE">

<html>
  <head>
    
  </head>
  <body>
    <p>
      if mandatory property is missing =&gt; delete properties of subject including @reverse properties
    </p>
    <p>
      
    </p>
    <p>
      all [
    </p>
    <p>
      &nbsp;&nbsp;app1: delete subject,
    </p>
    <p>
      &nbsp;&nbsp;app2: update property
    </p>
    <p>
      ]
    </p>
    <p>
      
    </p>
    <p>
      app1: (update, state) =&gt; {
    </p>
    <p>
      &nbsp;&nbsp;missing mandatory!
    </p>
    <p>
      &nbsp;&nbsp;remove inserts from update
    </p>
    <p>
      }
    </p>
    <p>
      
    </p>
    <p>
      app2: (update, state) =&gt; {
    </p>
    <p>
      &nbsp;&nbsp;missing mandatory!
    </p>
    <p>
      &nbsp;&nbsp;remove properties from state
    </p>
    <p>
      }
    </p>
  </body>
</html>
</richcontent>
</node>
<node TEXT="foreign" ID="ID_337359323" CREATED="1596817126353" MODIFIED="1596817924517">
<arrowlink SHAPE="CUBIC_CURVE" COLOR="#000000" WIDTH="2" TRANSPARENCY="200" DASH="3 3" FONT_SIZE="9" FONT_FAMILY="SansSerif" DESTINATION="ID_938124959" STARTINCLINATION="40;0;" ENDINCLINATION="40;0;" STARTARROW="NONE" ENDARROW="DEFAULT"/>
</node>
</node>
<node TEXT="n^n" POSITION="right" ID="ID_1338145554" CREATED="1596799312845" MODIFIED="1596880051266">
<icon BUILTIN="help"/>
<edge COLOR="#00ff00"/>
</node>
<node TEXT="resolution" POSITION="right" ID="ID_1639841878" CREATED="1596879670729" MODIFIED="1596879674476">
<edge COLOR="#7c7c00"/>
<node TEXT="requirements" ID="ID_1973538585" CREATED="1596879675904" MODIFIED="1596879678515">
<node TEXT="queries cannot return violating data" ID="ID_1957927004" CREATED="1596879678908" MODIFIED="1596879695763">
<node TEXT="garbage collection allowed" ID="ID_211497844" CREATED="1596813913486" MODIFIED="1596880415352"><richcontent TYPE="NOTE">

<html>
  <head>
    
  </head>
  <body>
    <p>
      
    </p>
    <p>
      
    </p>
    <p>
      must never 'expose' garbage values
    </p>
    <p>
      
    </p>
    <p>
      e.g. when deleting a single-valued field value, prior conflicting values should not appear
    </p>
  </body>
</html>
</richcontent>
</node>
</node>
<node TEXT="does not require total ordering" ID="ID_1712843154" CREATED="1596879751114" MODIFIED="1596879756942">
<node TEXT="decisions may be invalidated" ID="ID_59182540" CREATED="1596879767213" MODIFIED="1596880007962"><richcontent TYPE="NOTE">

<html>
  <head>
    
  </head>
  <body>
    <p>
      as always
    </p>
  </body>
</html>
</richcontent>
</node>
</node>
<node TEXT="convergence" ID="ID_780559087" CREATED="1596879696099" MODIFIED="1596879699171"/>
<node TEXT="procedural encoding" ID="ID_1999175716" CREATED="1596879700565" MODIFIED="1596880126936">
<node TEXT="due to limited query support" ID="ID_741631883" CREATED="1596879942608" MODIFIED="1596879959833"/>
</node>
</node>
<node TEXT="non-requirements" ID="ID_1973459153" CREATED="1596879808423" MODIFIED="1596879813543">
<node TEXT="every clone has the same constraints" ID="ID_35133579" CREATED="1596879814307" MODIFIED="1596879821846">
<node TEXT="app&apos;s problem to deploy" ID="ID_1368069537" CREATED="1596879855799" MODIFIED="1596879864958"/>
</node>
</node>
<node TEXT="model" ID="ID_89427014" CREATED="1596880189622" MODIFIED="1596880194180">
<node TEXT="in-transaction correction" ID="ID_601025761" CREATED="1596814616413" MODIFIED="1596880223027"><richcontent TYPE="NOTE">

<html>
  <head>
    
  </head>
  <body>
    <p>
      - inject resolver, takes InsertDelete
    </p>
    <p>
      
    </p>
    <p>
      MUST resolve locally based on current knowledge
    </p>
    <p>
      strict function (state, update) =&gt; (state, update)
    </p>
    <p>
      
    </p>
    <p>
      quadstore (read-uncommitted, concrete quads):
    </p>
    <p>
      cannot write intermediate patch
    </p>
    <p>
      =&gt; resolve prior to final patch; modify patch
    </p>
    <p>
      
    </p>
    <p>
      Jena (fully serialised):
    </p>
    <p>
      cannot know InsertDelete until updates made
    </p>
    <p>
      =&gt; make updates, resolve prior to commit; modify dataset
    </p>
    <p>
      
    </p>
  </body>
</html>
</richcontent>
<node TEXT="O(number of clones)" ID="ID_73012703" CREATED="1597155562760" MODIFIED="1597156969498"><richcontent TYPE="NOTE">

<html>
  <head>
    
  </head>
  <body>
    <p>
      Every clone resolves independently and sends out their resolution.
    </p>
  </body>
</html>
</richcontent>
</node>
</node>
<node TEXT="packaged classes" ID="ID_1117159225" CREATED="1596880223947" MODIFIED="1596880302728">
<arrowlink SHAPE="CUBIC_CURVE" COLOR="#000000" WIDTH="2" TRANSPARENCY="200" FONT_SIZE="9" FONT_FAMILY="SansSerif" DESTINATION="ID_608677235" STARTINCLINATION="526;0;" ENDINCLINATION="526;0;" STARTARROW="NONE" ENDARROW="DEFAULT"/>
</node>
</node>
</node>
<node TEXT="future" POSITION="right" ID="ID_638065627" CREATED="1596880087063" MODIFIED="1596880089336">
<edge COLOR="#0000ff"/>
<node TEXT="declarative" ID="ID_751098788" CREATED="1596880106853" MODIFIED="1596880147828">
<node TEXT="SHACL" ID="ID_1642615722" CREATED="1596880089831" MODIFIED="1596880091890"/>
<node TEXT="json-rql" ID="ID_881273649" CREATED="1596880140840" MODIFIED="1596880143429"/>
</node>
</node>
<node TEXT="related" POSITION="right" ID="ID_374164388" CREATED="1596879902961" MODIFIED="1596879904604">
<edge COLOR="#ff0000"/>
<node TEXT="counter" ID="ID_1177814366" CREATED="1596815441083" MODIFIED="1596815444830"/>
</node>
</node>
</map>
