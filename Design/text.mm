<map version="freeplane 1.8.0">
<!--To view this file, download free mind mapping software Freeplane from http://freeplane.sourceforge.net -->
<node TEXT="text&#xa;CRDT" FOLDED="false" ID="ID_1269891073" CREATED="1679669429261" MODIFIED="1679669438402" STYLE="oval">
<font SIZE="18"/>
<hook NAME="MapStyle">
    <properties edgeColorConfiguration="#808080ff,#ff0000ff,#0000ffff,#00ff00ff,#ff00ffff,#00ffffff,#7c0000ff,#00007cff,#007c00ff,#7c007cff,#007c7cff,#7c7c00ff" fit_to_viewport="false"/>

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
<hook NAME="AutomaticEdgeColor" COUNTER="7" RULE="ON_BRANCH_CREATION"/>
<node TEXT="types" POSITION="right" ID="ID_1456611174" CREATED="1679669795179" MODIFIED="1681231874648">
<edge COLOR="#00007c"/>
<node TEXT="BLOB" ID="ID_1918508764" CREATED="1681196873658" MODIFIED="1683800428645">
<node TEXT="no ops" ID="ID_1843881794" CREATED="1681200267101" MODIFIED="1681202003012"/>
</node>
<node TEXT="JSON" ID="ID_1607142111" CREATED="1683800402825" MODIFIED="1683800428646"/>
<node TEXT="counter" ID="ID_602886521" CREATED="1681196156885" MODIFIED="1683800428646">
<node TEXT="no kvp" ID="ID_579058795" CREATED="1681200259428" MODIFIED="1681202001887"/>
<node TEXT="ops" ID="ID_1430243106" CREATED="1681201872087" MODIFIED="1681201939638">
<node TEXT="increment" ID="ID_1745633481" CREATED="1681201940087" MODIFIED="1681201941303"/>
</node>
<node TEXT="lexical form" ID="ID_360341828" CREATED="1681207605906" MODIFIED="1681207610756">
<node TEXT="&apos;= the integer" ID="ID_819293366" CREATED="1681207611183" MODIFIED="1681207626430"/>
</node>
</node>
<node TEXT="TSEQ" ID="ID_1101048232" CREATED="1681200287814" MODIFIED="1683800428646"/>
<node TEXT="LSEQ" ID="ID_389212316" CREATED="1679669798352" MODIFIED="1681200235207">
<icon BUILTIN="button_cancel"/>
<node TEXT="insert(posId, value)" ID="ID_713480690" CREATED="1679669946554" MODIFIED="1679669985054"/>
<node TEXT="delete(posId)" ID="ID_1356802138" CREATED="1679669968189" MODIFIED="1679669990038"/>
</node>
</node>
<node TEXT="embedding" POSITION="right" ID="ID_297886149" CREATED="1681066945973" MODIFIED="1681066950229">
<edge COLOR="#7c0000"/>
<node TEXT="requirements" ID="ID_68464673" CREATED="1681195624803" MODIFIED="1681231741959">
<node TEXT="no flashing state to disk on every operation" ID="ID_742670846" CREATED="1681195627313" MODIFIED="1681231746144"/>
<node TEXT="simple API" ID="ID_1651981087" CREATED="1681231747020" MODIFIED="1681231762818">
<node TEXT="e.g. presents as xs:string literal" ID="ID_1556118161" CREATED="1681231763099" MODIFIED="1681231804412"/>
</node>
</node>
<node TEXT="literal" ID="ID_1781526720" CREATED="1679669524351" MODIFIED="1683359359255">
<icon BUILTIN="button_ok"/>
<node TEXT="merge-able" ID="ID_22447556" CREATED="1679669577001" MODIFIED="1679669588847"/>
<node TEXT="always value objects" ID="ID_1727670852" CREATED="1679670023215" MODIFIED="1679670028875"/>
<node TEXT="user-defined data type" ID="ID_243018721" CREATED="1681206991210" MODIFIED="1681206993383">
<node TEXT="Jena" ID="ID_1662882685" CREATED="1681068891871" MODIFIED="1681206989333" LINK="https://jena.apache.org/documentation/notes/typed-literals.html#user-defined-non-xsd-data-types">
<node TEXT="src" ID="ID_331782062" CREATED="1682058042696" MODIFIED="1682058045960" LINK="https://github.com/apache/jena/tree/main/jena-core/src/main/java/org/apache/jena/datatypes"/>
</node>
<node TEXT="Supporting Arbitrary&#xa;Custom Datatypes, 2016" ID="ID_916127282" CREATED="1681206894071" MODIFIED="1682496319642" LINK="https://ci.mines-stetienne.fr/lindt/acdt/LefrancoisZimmermann-ESWC2016-Supporting.pdf">
<node TEXT="spec" ID="ID_175784015" CREATED="1682496303478" MODIFIED="1682496307002" LINK="https://ci.mines-stetienne.fr/lindt/spec.html"/>
</node>
<node TEXT="sparqlee" ID="ID_1930276608" CREATED="1681206931154" MODIFIED="1681206940019" LINK="https://github.com/comunica/sparqlee/blob/master/lib/util/TypeHandling.ts">
<node TEXT="SPARQL function-oriented" ID="ID_1432244853" CREATED="1681207531010" MODIFIED="1681207536581"/>
</node>
</node>
<node TEXT="effectively a register" ID="ID_1172653070" CREATED="1681067095205" MODIFIED="1681067117569">
<node TEXT="ID&apos;d by SPO" ID="ID_1924764139" CREATED="1681068367230" MODIFIED="1683359398705">
<node TEXT="includes slot @item" ID="ID_1402105613" CREATED="1681068388167" MODIFIED="1681068411603"/>
</node>
<node TEXT="rql" ID="ID_497527940" CREATED="1681196643603" MODIFIED="1681196648678">
<node TEXT="@update in Update" ID="ID_1846668980" CREATED="1681196399878" MODIFIED="1683359438233">
<node TEXT="extension functions" ID="ID_291647903" CREATED="1681233825560" MODIFIED="1681233835397" LINK="https://blog.ldodds.com/2009/10/20/surveying-and-classifying-sparql-extensions/"/>
</node>
</node>
<node TEXT="lexical form" ID="ID_203406211" CREATED="1681208774318" MODIFIED="1681208777829">
<node TEXT="GUID/skolem" ID="ID_1429171114" CREATED="1681195508775" MODIFIED="1681196028987">
<node TEXT="like a subject" ID="ID_227975458" CREATED="1681195524312" MODIFIED="1681196197050">
<icon BUILTIN="help"/>
</node>
</node>
<node TEXT="decided by extension" ID="ID_1960450942" CREATED="1681196197702" MODIFIED="1681196203959"/>
</node>
<node TEXT="interop with SU-Set" ID="ID_1955242020" CREATED="1681215662919" MODIFIED="1681231410501">
<icon BUILTIN="help"/>
<node TEXT="DELETE" ID="ID_1268755850" CREATED="1681067181082" MODIFIED="1681208839775">
<node TEXT="by lexical form" ID="ID_1298929902" CREATED="1681208854457" MODIFIED="1681208857282"/>
</node>
</node>
</node>
<node TEXT="protocol tunnel" ID="ID_1670380808" CREATED="1679669655167" MODIFIED="1681067144308">
<node TEXT="for &quot;operations&quot;" ID="ID_1566233632" CREATED="1679669888929" MODIFIED="1679669894601"/>
<node TEXT="does not need prior" ID="ID_1557314142" CREATED="1679669730747" MODIFIED="1679669734979"/>
<node TEXT="fuse-able" ID="ID_1302240227" CREATED="1681067052228" MODIFIED="1681208563638"/>
<node TEXT="snapshot" ID="ID_442739425" CREATED="1681199889245" MODIFIED="1681199893037"/>
<node TEXT="operation" ID="ID_268043798" CREATED="1681208580198" MODIFIED="1681208598763">
<node TEXT="triple s-p-op" ID="ID_25924380" CREATED="1681196267254" MODIFIED="1681196632499"/>
</node>
</node>
<node TEXT="problems" ID="ID_551718388" CREATED="1683800128239" MODIFIED="1683800131477">
<icon BUILTIN="messagebox_warning"/>
<node TEXT="extra load" ID="ID_397870089" CREATED="1683800132365" MODIFIED="1683800305603">
<node TEXT="don&apos;t know if a triple has attached data" ID="ID_915370324" CREATED="1683800305802" MODIFIED="1683800324548"/>
<node TEXT="so every DEL must scan" ID="ID_163640842" CREATED="1683800324748" MODIFIED="1683800334471"/>
</node>
</node>
</node>
<node TEXT="Subject" ID="ID_1346969697" CREATED="1681066968817" MODIFIED="1683359362758">
<icon BUILTIN="button_cancel"/>
<node TEXT="CRDT instance is identified" ID="ID_980107371" CREATED="1681197408867" MODIFIED="1681197410376"/>
<node TEXT="can have a @type" ID="ID_1333284282" CREATED="1681197422233" MODIFIED="1681197423325">
<node TEXT="subject to an extension filter" ID="ID_47014282" CREATED="1681197429771" MODIFIED="1681197431347"/>
</node>
<node TEXT="updates resolve to the usual delete/insert" ID="ID_1665105434" CREATED="1681197443306" MODIFIED="1681197450934"/>
<node TEXT="Text content can be entailed" ID="ID_86004838" CREATED="1681197460924" MODIFIED="1681197461792"/>
<node TEXT="can leverage list syntax" ID="ID_262298278" CREATED="1681197471332" MODIFIED="1681197472728"/>
<node TEXT="operations are &apos;inserts&apos;" ID="ID_147223827" CREATED="1681067527675" MODIFIED="1681195470837">
<icon BUILTIN="idea"/>
<node TEXT="processed/removed in constraint" ID="ID_56353899" CREATED="1681067941107" MODIFIED="1681068099504"/>
<node TEXT="incurs TID overhead" ID="ID_507519893" CREATED="1681067961943" MODIFIED="1681067981328">
<icon BUILTIN="negative"/>
</node>
</node>
</node>
</node>
<node TEXT="CRDTs" POSITION="right" ID="ID_1985118235" CREATED="1679904897985" MODIFIED="1679904899618">
<edge COLOR="#00ffff"/>
<node TEXT="our LSEQ" ID="ID_1495107984" CREATED="1679670046109" MODIFIED="1679904916685">
<node TEXT="long posIds" ID="ID_1605417073" CREATED="1679904878364" MODIFIED="1679997429054">
<icon BUILTIN="negative"/>
</node>
<node TEXT="inefficient allocation" ID="ID_1253651270" CREATED="1679670049755" MODIFIED="1679997430156">
<icon BUILTIN="negative"/>
<node TEXT="skewed, ^3" ID="ID_272542635" CREATED="1679670215373" MODIFIED="1679670229122"/>
</node>
<node TEXT="interlacing anomaly" ID="ID_1005111385" CREATED="1679997415913" MODIFIED="1679997431157">
<icon BUILTIN="negative"/>
</node>
</node>
<node TEXT="Peritext" ID="ID_852693633" CREATED="1679904921128" MODIFIED="1679904955646">
<node TEXT="uses automerge List" ID="ID_801422371" CREATED="1679904956084" MODIFIED="1679997364589">
<icon BUILTIN="very_negative"/>
</node>
<node TEXT="adds rich intentions" ID="ID_1130452089" CREATED="1679904977583" MODIFIED="1679904981657"/>
</node>
<node TEXT="automerge" ID="ID_189482788" CREATED="1679911475662" MODIFIED="1679911477599">
<node TEXT="WASM" ID="ID_1140110999" CREATED="1679911480567" MODIFIED="1679997351077">
<icon BUILTIN="negative"/>
</node>
</node>
<node TEXT="Yjs" ID="ID_778903353" CREATED="1679904983951" MODIFIED="1679904987125">
<node TEXT="sync options" ID="ID_1613309556" CREATED="1679909711858" MODIFIED="1679909714368">
<node TEXT="whole state" ID="ID_1107688124" CREATED="1679909714727" MODIFIED="1679909719093">
<node TEXT="&quot;as update&quot;" ID="ID_56664323" CREATED="1679909905884" MODIFIED="1679909922311"/>
<node TEXT="inefficient for large" ID="ID_1848781887" CREATED="1679910751609" MODIFIED="1679997337419">
<icon BUILTIN="negative"/>
</node>
</node>
<node TEXT="compute diff" ID="ID_1574698325" CREATED="1679909719305" MODIFIED="1679909737307">
<node TEXT="compare state vector" ID="ID_1591937439" CREATED="1679909737599" MODIFIED="1679909748603"/>
<node TEXT="2-step" ID="ID_1570449860" CREATED="1679910722166" MODIFIED="1679911327848" LINK="https://github.com/yjs/y-protocols/blob/master/sync.js">
<node TEXT="incompatible with m-ld" ID="ID_396888791" CREATED="1679910725485" MODIFIED="1679997326090">
<icon BUILTIN="very_negative"/>
</node>
</node>
</node>
</node>
</node>
<node TEXT="Gun" ID="ID_1253276331" CREATED="1679912250986" MODIFIED="1679912252719">
<node TEXT="no sequence" ID="ID_1887220213" CREATED="1679912253090" MODIFIED="1681067375460">
<icon BUILTIN="very_negative"/>
</node>
</node>
<node TEXT="RGA/CT" ID="ID_1930124863" CREATED="1679990018927" MODIFIED="1679990030261" LINK="http://replicated.cc/rdts/rga/">
<node TEXT="Paper §3.5" ID="ID_1695038418" CREATED="1679997736576" MODIFIED="1679997743657" LINK="https://hal.inria.fr/inria-00555588/document">
<node TEXT="2011!" ID="ID_1266300521" CREATED="1679997760866" MODIFIED="1679997772444"/>
</node>
<node TEXT="Cronofold" ID="ID_787318645" CREATED="1679992558455" MODIFIED="1679992561045">
<node TEXT="local causal log" ID="ID_862836259" CREATED="1679992587573" MODIFIED="1679992620403"/>
<node TEXT="overlaps with m-ld" ID="ID_1689950521" CREATED="1679997274406" MODIFIED="1679997284689">
<icon BUILTIN="negative"/>
</node>
<node TEXT="Kotlin &amp; Rust" ID="ID_501146450" CREATED="1679991978084" MODIFIED="1679992057178" LINK="https://news.ycombinator.com/item?id=28018129"/>
<node TEXT="Purescript" ID="ID_921542561" CREATED="1679992562180" MODIFIED="1679992572451" LINK="https://github.com/jmatsushita/purescript-chronofold"/>
</node>
</node>
<node TEXT="TSEQ" ID="ID_1955456855" CREATED="1679904693798" MODIFIED="1679904919452">
<node TEXT="doc" ID="ID_1826954696" CREATED="1679677922239" MODIFIED="1679677932736">
<node TEXT="0,a:&quot;h☐☐☐☐&quot;" ID="ID_788972794" CREATED="1679677934063" MODIFIED="1679678889879"/>
<node TEXT="0,a,4,a,0,a:&quot;i&quot;" ID="ID_1545230055" CREATED="1679678944355" MODIFIED="1679678999776"/>
<node TEXT="0,a,5,b:&quot; world&quot;" ID="ID_1562794206" CREATED="1679678173169" MODIFIED="1679678913193"/>
<node TEXT="0,b:&quot;hi&quot;" ID="ID_1184123363" CREATED="1679677991238" MODIFIED="1679678357250"/>
</node>
</node>
</node>
</node>
</map>
