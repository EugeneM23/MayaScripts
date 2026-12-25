//Maya ASCII 2027 scene
//Name: MainHero_Cape.ma
//Last modified: Fri, Dec 25, 2026 02:43:10 PM
//Codeset: 1252
requires maya "2027";
currentUnit -l centimeter -a degree -t ntsc;
fileInfo "application" "maya";
fileInfo "product" "Maya 2027";
fileInfo "version" "2027";
fileInfo "cutIdentifier" "202607171511-52c21617ee";
fileInfo "osv" "Windows 11 Home v2009 (Build: 26300)";
fileInfo "UUID" "F2F0445C-4EDE-7734-41ED-88A3F6767375";
createNode transform -s -n "persp";
	rename -uid "CD995F3C-4CE1-003B-53D6-4683E07B27BE";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 28 21 28 ;
	setAttr ".r" -type "double3" -27.938352729602379 44.999999999999972 -5.172681101354183e-14 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "D329EEBA-42A7-37B6-F91D-7D87A1286E7E";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 44.82186966202994;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "055F7A78-4884-5118-2217-0A91EDF8F530";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "8AC27ED5-4B53-7F43-9FAF-3D99159937AE";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1;
	setAttr ".ow" 30;
	setAttr ".imn" -type "string" "top";
	setAttr ".den" -type "string" "top_depth";
	setAttr ".man" -type "string" "top_mask";
	setAttr ".hc" -type "string" "viewSet -t %camera";
	setAttr ".o" yes;
createNode transform -s -n "front";
	rename -uid "ADBD343B-4FD4-DE81-0019-2B88BA2C404D";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "A26F2A02-4A6A-2A68-289D-C6BCFF180623";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1;
	setAttr ".ow" 30;
	setAttr ".imn" -type "string" "front";
	setAttr ".den" -type "string" "front_depth";
	setAttr ".man" -type "string" "front_mask";
	setAttr ".hc" -type "string" "viewSet -f %camera";
	setAttr ".o" yes;
createNode transform -s -n "side";
	rename -uid "C3155BF1-4FE3-5C23-F2D3-21B224C99661";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "CFE1F032-4AC4-2910-BDBD-0983A03495AA";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1;
	setAttr ".ow" 30;
	setAttr ".imn" -type "string" "side";
	setAttr ".den" -type "string" "side_depth";
	setAttr ".man" -type "string" "side_mask";
	setAttr ".hc" -type "string" "viewSet -s %camera";
	setAttr ".o" yes;
createNode joint -n "root";
	rename -uid "50D9EE6F-4C85-8C4B-A06D-548E29E7F7B4";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".jo" -type "double3" -90 0 0 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 0 -1 0 0 1 0 0 0 0 0 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 2;
createNode joint -n "pelvis" -p "root";
	rename -uid "188237A0-401E-74A7-8AE7-EB9443ED7EDD";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -3.4314998759166215e-17 -2.2808661460876465 95.896781921386719 ;
	setAttr ".r" -type "double3" -90 -86.366893050032431 90 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0 0.99799027986901867 -0.063367194090933054 0 0 -0.063367194090933054 -0.99799027986901856 0
		 -1 0 0 0 -3.4314998759166215e-17 95.896781921386719 2.2808661460876465 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "spine_01" -p "pelvis";
	rename -uid "8D149172-41B0-3A0F-66B4-CFBB7DC473F2";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.6770534515381001 7.1054273576010019e-15 -4.6633694517662434e-16 ;
	setAttr ".r" -type "double3" -4.8675251569720316e-17 2.1703504497372443e-16 -14.457321828304911 ;
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999989 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0 0.98220797016103356 0.18779644126591361 0 0 0.18779644126591366 -0.98220797016103356 0
		 -1 0 0 0 4.3202194641745812e-16 99.566445524580573 2.0478615863412895 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "spine_02" -p "spine_01";
	rename -uid "CB6CB34A-4A71-D32C-6267-5793E5D5E6F9";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 6.7950572967529155 1.7763568394002505e-14 1.8559423937125809e-16 ;
	setAttr ".r" -type "double3" -8.7467656525930775e-18 2.1960301960102488e-16 3.4644695084247532 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1.0000000000000002 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0 0.99176140629857157 0.12809884065314411 0 0 0.12809884065314417 -0.99176140629857157 0
		 -1 0 0 0 2.4642770704620003e-16 106.24060495915218 3.3239491648694486 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "spine_03" -p "spine_02";
	rename -uid "0D6351D7-4660-79C3-2ED6-9888A37B9F0F";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.2382278442382812 -1.9539925233402755e-14 1.2292061026364971e-16 ;
	setAttr ".r" -type "double3" 7.7116540289099159e-17 2.1691490646910566e-16 10.946079405533537 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1.0000000000000002 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0 0.99804167658749543 -0.062552472328609832 0 0 -0.062552472328609776 -0.99804167658749543 0
		 -1 0 0 0 1.2350709678255032e-16 113.41919998506341 4.2511577600996988 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "spine_04" -p "spine_03";
	rename -uid "37F3F5FF-408E-62E5-E068-74955E50DCA7";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 8.5238933563232422 -7.1054273576010019e-15 2.5229931328786502e-16 ;
	setAttr ".r" -type "double3" 0.00044952872062768446 -2.3921337171503338e-12 5.8669839318741532 ;
	setAttr ".s" -type "double3" 1 0.99999999999999989 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 5.2939559203393771e-23 0.98641974755132855 -0.16424396987644224 0
		 -7.8457562571503496e-06 -0.16424396987138709 -0.98641974752096839 0 -0.99999999996922206 1.2886181543573101e-06 7.7392089065275053e-06 0
		 -1.287922165053147e-16 121.92640080146128 3.7179671567962753 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "spine_05" -p "spine_04";
	rename -uid "95E5A9E9-4863-CBCC-B5A9-73A9763C9968";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 19.439800262451158 -1.7817309228007616e-07 8.1130192624775943e-13 ;
	setAttr ".r" -type "double3" -0.0004494978431558535 5.3458782907563942e-06 0.68138935939447021 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1.0000000000000002 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -1.8369095114106268e-13 0.98439676970875745 -0.17596306370077883 0
		 1.5897534121574511e-11 -0.17596306370077877 -0.98439676970875722 0 -1 -2.9782035875482524e-12 -1.561715840808363e-11 0
		 5.8647193620207408e-13 141.10220369806046 0.52509736383965011 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "neck_01" -p "spine_05";
	rename -uid "ADAE57AE-4867-AE08-7172-3983538122AE";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 11.887765884399442 1.0658141036401503e-14 1.5994409772213136e-15 ;
	setAttr ".r" -type "double3" -5.3236884653331409e-16 4.0208541712268971e-15 -23.928404052334628 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -6.6158600092334618e-12 0.9711605157890677 0.23842661884175748 0
		 1.4456684607833927e-11 0.23842661884175759 -0.97116051578906759 0 -1 -2.9782035875482524e-12 -1.561715840808363e-11 0
		 -1.5988025270225873e-12 152.80448203371725 -1.5667103417368851 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "neck_02" -p "neck_01";
	rename -uid "BFC1FECE-4E41-65AA-F577-309E5089CCBA";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 5.1102595329284384 -6.3948846218409017e-14 -4.1190754660973504e-14 ;
	setAttr ".r" -type "double3" -9.7964785669111379e-05 1.7913575251998921e-14 1.9135286365136508 ;
	setAttr ".s" -type "double3" 1 0.99999999999999989 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -6.1294451692525523e-12 0.97858030038111232 0.20586547963661239 0
		 1.7098227304699773e-06 0.20586547963631158 -0.9785803003796818 0 -0.99999999999853828 3.5198747834749016e-07 -1.6732001030229289e-06 0
		 -3.5366373453067859e-11 157.76736431753201 -0.34828843989683644 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "head" -p "neck_02";
	rename -uid "68EF222E-4586-58B8-A839-45AE3F6523E1";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 4.9129710197448446 -4.9737991503207013e-14 2.0180004314720307e-14 ;
	setAttr ".r" -type "double3" 9.5867333842692594e-05 -2.0167398412977789e-05 11.88016967271599 ;
	setAttr ".s" -type "double3" 0.99999999999999989 1.0000000000000002 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 2.0731684602442676e-14 0.99999999999999967 -2.7642915900707275e-08 0
		 -5.2736971644069353e-13 -2.764291584511913e-08 -1 0 -1 2.0731699954914845e-14 5.2736972046410003e-13 0
		 -6.5500340026078519e-11 162.57510097379762 0.66312269552376124 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_01_01" -p "head";
	rename -uid "B0730D77-4178-6B90-4BD2-2793FD50B36C";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.056088574230670929 -7.7651424407958984 8.5086374282836914 ;
	setAttr ".r" -type "double3" 59.611463121351584 -10.569815039992625 -177.12302049854409 ;
	setAttr ".s" -type "double3" 1.0000000136636242 1.0000004608136666 0.99999993036315427 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.18343349079651949 -0.9817931255419805 0.049340048844330742 0
		 -0.84797854129433392 0.18342313821534681 0.49728187931907719 0 -0.49727776659490763 0.049378821519228115 -0.86618497768205782 0
		 -8.5086374283450947 162.63118976267964 8.4282651347736959 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_01_02" -p "dread_front_01_01";
	rename -uid "669AADE2-4339-9377-BAA0-739C6BC5058C";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 8.063633918762207 -0.00010087896953336895 2.3223071821121266e-06 ;
	setAttr ".r" -type "double3" -12.585128075233831 7.4233029366966115 5.8542341632883561 ;
	setAttr ".s" -type "double3" 0.99999958505380826 0.99999980151271572 1.0000005199860165 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.20246676359198287 -0.95631420844404713 0.21087804098885299 0
		 -0.69001226465537946 0.29211605831713461 0.66223239400887968 0 -0.69490372903286124 -0.011428364003509599 -0.71901262734367632 0
		 -9.9876935581991617 154.71435102548739 8.8260730493570776 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_01_03" -p "dread_front_01_02";
	rename -uid "F34A26B7-46DD-87BE-ABFC-E8B5A9097ED7";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.9704608917236328 4.8094818339450285e-05 -7.4182394200761337e-06 ;
	setAttr ".r" -type "double3" -10.066413192215514 6.8922982757527835 -0.74750476897044693 ;
	setAttr ".s" -type "double3" 1.0000003991821611 0.99999983449276975 0.99999925864865846 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 0.99999958505380826 0.99999980151271572 1.0000005199860165 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" -0.10865888595319254 -0.9517349470406038 0.28704329536318252 0
		 -0.55729109046836922 0.29743094987211799 0.77521708827813729 0 -0.82317658935258042 -0.075732227701764993 -0.56271170248844982 0
		 -11.6014750103352 147.09210016093158 10.506905411736527 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_01_04" -p "dread_front_01_03";
	rename -uid "601AEAC3-4DAB-60D7-5293-3EA5699E06CC";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.8967013359069824 -4.2354731704108417e-06 -2.8776928502338706e-06 ;
	setAttr ".r" -type "double3" -7.0230211784034333 -1.578520318136502 -2.1778591266367315 ;
	setAttr ".s" -type "double3" 1.0000002881431016 0.99999953782604278 1.0000007445472827 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 1.0000003991821611 0.99999983449276975 0.99999925864865835 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" -0.11004523252259313 -0.96407162111370626 0.24177786109564281 0
		 -0.45649260535910757 0.26510468303455098 0.84931331773891539 0 -0.88289599242237071 -0.016906719108145937 -0.46926527308295923 0
		 -12.459517050959093 139.57653249137996 12.773598921594377 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_01_05" -p "dread_front_01_04";
	rename -uid "0A5E86B6-433D-FD42-1ACD-42B33B7EBA21";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.8157947063446045 -3.3458149118814617e-05 -9.7407728389953263e-06 ;
	setAttr ".r" -type "double3" -5.2886686836995755 -3.1813100807591703 2.0808844187485525 ;
	setAttr ".s" -type "double3" 0.99999964467575486 1.0000000942569844 0.99999911415453835 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 1.0000002881431016 0.99999953782604289 1.0000007445472827 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" -0.17534999385748479 -0.9532778625155276 0.24599502385838284 0
		 -0.36966379598576043 0.29533575494518949 0.88097941937891822 0 -0.91246938127971988 0.063544417049876456 -0.40417949858290964 0
		 -12.879403193190301 135.89782439776971 13.696149758629245 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_01_06" -p "dread_front_01_05";
	rename -uid "FAD3EABD-4C9B-4C4A-F4BF-F79894216110";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.2940549850463867 9.2470172603498213e-06 7.0834298639965709e-06 ;
	setAttr ".r" -type "double3" -6.5715110226908333 1.3211141352648639 -14.453903989734622 ;
	setAttr ".s" -type "double3" 0.99999980683837986 1.0000000633689805 1.0000002455934951 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 0.99999964467575475 1.0000000942569844 0.99999911415453835 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" -0.056473203931753799 -0.99802144382171587 0.027629400791528452 0
		 -0.29448884569099021 0.04309308974141747 0.95468254873298197 0 -0.95398473151537511 0.045777549153712307 -0.29633994316459489 0
		 -13.457025596284769 132.75767788370331 14.506476176721321 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_02_01" -p "head";
	rename -uid "1CE331BB-4331-405D-D4F9-31B08E23CA43";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -1.626895546913147 -10.453054428100586 7.5823135375976562 ;
	setAttr ".r" -type "double3" 49.729179163325675 -6.2453677713805904 -178.27236756857212 ;
	setAttr ".s" -type "double3" 1.0000002089691349 1.0000002789493001 0.99999984774004602 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.10878653011920422 -0.99361347771287334 0.029969412911599765 0
		 -0.75846954791954402 0.10245406580398148 0.64360521065140064 0 -0.64256488847576121 0.047284660300305183 -0.76477069797327668 0
		 -7.5823135376576776 160.94820571583753 11.116177168600482 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_02_02" -p "dread_front_02_01";
	rename -uid "95CA6B21-4EAF-7BC3-78AC-37B8CEDB1F43";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.8768229484558105 -5.217882790020667e-05 2.989423464327956e-08 ;
	setAttr ".r" -type "double3" 1.399287593262027 5.3127899335958908 5.1282329471230836 ;
	setAttr ".s" -type "double3" 1.0000000853686615 0.99999977959627095 0.99999963560984673 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.11589331729653116 -0.98064454040216908 0.15781510693162831 0
		 -0.76150921257059201 0.18973399808954081 0.61976192578947087 0 -0.63770848248269774 -0.048351419420535703 -0.76875809261881201 0
		 -8.4391662177404818 153.12168292817427 11.352207322546562 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_02_03" -p "dread_front_02_02";
	rename -uid "7CECD602-47B8-5BB3-9186-5598A254856C";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.9874024391174316 4.3432225993456086e-07 -3.4611461160238832e-05 ;
	setAttr ".r" -type "double3" -1.4466697242610764 4.3814860589397711 0.84134595861949102 ;
	setAttr ".s" -type "double3" 0.99999972968543871 0.99999998376449262 0.99999999868625478 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 1.0000000853686615 0.99999977959627095 0.99999963560984684 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" -0.077972337528513402 -0.97120116211538265 0.2251413802250484 0
		 -0.74318529143719159 0.20715097489784728 0.63621079779107326 0 -0.66452657226354828 -0.11771503450147791 -0.73793400471029491 0
		 -9.3648310417102341 145.28888209017776 12.612766969599093 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_02_04" -p "dread_front_02_03";
	rename -uid "8672D989-4478-C0AD-FB2B-CE94D807E930";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.9964981079101562 -6.2620216340292245e-05 2.1725551050622016e-05 ;
	setAttr ".r" -type "double3" -3.19902582367 0.25177194696347971 -1.5825311502816379 ;
	setAttr ".s" -type "double3" 0.99999988155606456 0.99999975296240451 1.0000008863483389 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 0.9999997296854386 0.99999998376449262 0.99999999868625467 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" -0.054497500897167081 -0.97602477762315532 0.21072598542340004 0
		 -0.70679668002495977 0.18677793888846514 0.68231373933418527 0 -0.70531463752685519 -0.11175628524528936 -0.7000304021721242 0
		 -9.9883045900085623 137.52265830565912 14.413053718900287 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_02_05" -p "dread_front_02_04";
	rename -uid "E771D006-45BF-6592-CDAB-99B03C689EB5";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.9977571964263916 4.8557652917224914e-05 2.2929029000806622e-05 ;
	setAttr ".r" -type "double3" -3.4433918363102838 -1.4501861031562184 -0.94390770368799959 ;
	setAttr ".s" -type "double3" 1.000000213024886 1.0000002117910964 0.99999969342286921 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 0.99999988155606445 0.99999975296240451 1.0000008863483389 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" -0.060682919007564479 -0.98148418784312319 0.18167716970882503 0
		 -0.66403703803362868 0.17558802159741357 0.72678997057704808 0 -0.74523318879691269 -0.076536839842876056 -0.66239697858019764 0
		 -10.206222858975115 133.62075473406091 15.255502124137069 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_02_06" -p "dread_front_02_05";
	rename -uid "FD8B93CE-49AA-40CB-B289-B3ACF41C792F";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.904865026473999 -1.7536332279632916e-06 -6.5503363657626323e-06 ;
	setAttr ".r" -type "double3" -4.3283002902256689 -1.5655070131626323 -0.94179474301214283 ;
	setAttr ".s" -type "double3" 1.0000000129847288 1.0000002067777423 0.99999972107751112 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 1.000000213024886 1.0000002117910964 0.99999969342286932 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" -0.070101245849673963 -0.98596129630201257 0.15154668353087783 0
		 -0.60692834990615607 0.16272210256910191 0.77792024672409665 0 -0.79165883212755872 -0.037444987798336757 -0.60981451968614231 0
		 -10.443175421106636 129.7881916483401 15.964930014641816 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_02_07" -p "dread_front_02_06";
	rename -uid "EA1F3558-4995-A455-4E2A-B9916B0C4BBA";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.8179202079772949 -5.1512070058379322e-05 -7.1929125624592416e-06 ;
	setAttr ".r" -type "double3" -5.4981688649754066 -0.46032881637481904 2.7320125124172483 ;
	setAttr ".s" -type "double3" 0.99999963305299555 0.99999951633173412 1.0000000672388516 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 1.0000000129847288 1.0000002067777423 0.99999972107751123 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" -0.10530762058343555 -0.97735352277233589 0.18354815021260065 0
		 -0.52434981131758507 0.21140393488404269 0.82484246722818333 0 -0.84496586641414073 -0.0093814269026860631 -0.53473768557002699 0
		 -10.710779425772051 126.02386197809133 16.543487474206565 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_02_08" -p "dread_front_02_07";
	rename -uid "4308E21D-4496-8651-52BE-2C88C1D5334E";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.259160041809082 5.3730229410575703e-05 1.3024488907831255e-05 ;
	setAttr ".r" -type "double3" -7.6006127602711517 -0.80508393115283727 -8.3459544890698876 ;
	setAttr ".s" -type "double3" 1.0000000861384413 1.0000005189582999 1.0000000918540259 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 0.99999963305299555 0.99999951633173401 1.0000000672388516 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" -0.039952868775212251 -0.99772169888535478 0.054358938979784478 0
		 -0.41769213481179229 0.066097702504145817 0.90618145270431061 0 -0.90770981954606422 0.01349906250327562 -0.41938118365718802 0
		 -11.054032993559783 122.83852166654403 17.141737625417381 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_03_01" -p "head";
	rename -uid "5285FDE2-4CC0-F94A-8703-FB8A31B16090";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -1.8284416198730469 -12.733335494995117 5.7649660110473633 ;
	setAttr ".r" -type "double3" 37.916022681782991 -3.4271238779955855 -179.88626381470283 ;
	setAttr ".s" -type "double3" 0.99999967639587672 0.99999976690346493 1.0000004765217656 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.059778915277841592 -0.99820935056398075 0.0019815465422723284 0
		 -0.61340674187572541 0.038300490844636222 0.78883761017680454 0 -0.78750178642428792 0.045940410124999685 -0.61459854225328325 0
		 -5.7649660111061864 160.74665970591121 13.396458241065377 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_03_02" -p "dread_front_03_01";
	rename -uid "1C337582-4984-728F-97CA-AFB49F50011A";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.8899955749511719 3.8230373320402578e-05 -3.9594565350853372e-06 ;
	setAttr ".r" -type "double3" -2.0010649946181975 4.5374862188278913 7.4382222731985888 ;
	setAttr ".s" -type "double3" 1.0000004758979857 1.0000004378477123 0.99999951517785768 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.075950804643479558 -0.9853993123181215 0.15238106238783247 0
		 -0.57234521250308301 0.16822305086482067 0.80257234623721763 0 -0.8164879008559327 -0.026258430886772766 -0.57676509462001546 0
		 -6.236641720813382 152.87079362942953 13.412125225548007 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_03_03" -p "dread_front_03_02";
	rename -uid "7F1D1F95-4E85-2D53-B3A0-AD9086C77C30";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.9601383209228516 -0.00010057457984657958 -1.0651987395249307e-05 ;
	setAttr ".r" -type "double3" -2.3954488351171199 2.7115785497314744 0.86596082004361741 ;
	setAttr ".s" -type "double3" 0.99999960978914959 0.9999992944887891 0.99999989622629437 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 1.0000004758979857 1.0000004378477123 0.99999951517785768 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" -0.045870755654785225 -0.98040139458248532 0.19159469835279871 0
		 -0.53637729603487727 0.1859758041299796 0.82323228536613291 0 -0.84273054669072156 -0.065004697670299386 -0.53439626233605264 0
		 -6.8411543707627658 145.02686216277684 14.625024984962327 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_03_04" -p "dread_front_03_03";
	rename -uid "2DED983B-46CF-589E-34ED-A6949129B7A0";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.966033935546875 0.00011457497021183372 8.6721729530836456e-06 ;
	setAttr ".r" -type "double3" -2.3814381820896688 -0.093176570220083632 -2.477656776899861 ;
	setAttr ".s" -type "double3" 1.0000004517183361 1.0000004706656143 1.0000002211961432 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 0.99999960978914959 0.9999992944887891 0.99999989622629448 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" -0.024010855162743545 -0.98762942055328229 0.15495823516503818 0
		 -0.50237902238727405 0.1459299399445271 0.85224393151277633 0 -0.8643141035142371 -0.057384561955778166 -0.49966822163370178 0
		 -7.2066311306757331 137.2169721275155 16.151364541349349 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_03_05" -p "dread_front_03_04";
	rename -uid "A5BAE452-4925-A416-EBF9-EEBD60D3643D";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.8977425098419189 -9.9935903563164175e-05 7.5752927841676865e-06 ;
	setAttr ".r" -type "double3" -1.9816009103692325 -0.91406412041919027 -1.8367083560204047 ;
	setAttr ".s" -type "double3" 1.000000132412397 1.0000003663556953 0.99999932352182386 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 1.0000004517183361 1.0000004706656143 1.0000002211961432 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" -0.021683896064376811 -0.99258858828864271 0.11957595138999343 0
		 -0.47271134331083986 0.11556901079023767 0.87360659341830571 0 -0.88095004469609361 -0.037581572596069396 -0.47171334396375891 0
		 -7.3001756032720744 133.36743193270917 16.755262886901772 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_03_06" -p "dread_front_03_05";
	rename -uid "E1FA616F-4F53-872E-BFAC-D2AB8E335BB0";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.8001785278320312 9.4749317213427275e-05 -3.3255398648179835e-06 ;
	setAttr ".r" -type "double3" -2.4712091264526119 -0.9967646471755871 0.37189345465274509 ;
	setAttr ".s" -type "double3" 0.9999995153462814 0.99999964354677284 1.0000010026703099 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 1.000000132412397 1.0000003663556953 0.99999932352182386 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" -0.040072871926301046 -0.99232075677718967 0.11701885877095794 0
		 -0.43416108100298612 0.12277192315479163 0.89242993564748585 0 -0.89994388467037312 -0.01504268056757161 -0.43574713246403418 0
		 -7.3826201389381856 129.59542916758744 17.209757192148881 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_03_07" -p "dread_front_03_06";
	rename -uid "4CE1FC76-4FEC-A44D-8AEE-489EFD99B74E";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.2524940967559814 -3.8756097637815401e-05 6.6203961068822537e-06 ;
	setAttr ".r" -type "double3" -3.3124329002843962 -2.2212000227557369 -8.110544258445314 ;
	setAttr ".s" -type "double3" 1.000000509816666 0.99999970176864683 0.99999922381349093 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 0.99999951534628151 0.99999964354677284 1.0000010026703099 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" -0.013314955236671693 -0.99954874506996316 -0.026939614875791516 0
		 -0.38273582641432613 -0.01979552671092322 0.92364540328678224 0 -0.92376147469700376 0.022609129156276719 -0.38229943491586516 0
		 -7.5129460499142828 126.36790690633205 17.590322867590203 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_04_01" -p "head";
	rename -uid "F71DC9B1-4DBB-CADF-1167-CE82DEF906EF";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -2.6397631168365479 -14.457218170166016 3.3344323635101318 ;
	setAttr ".r" -type "double3" 17.480339506239343 -0.54504866636181615 179.08856637487432 ;
	setAttr ".s" -type "double3" 1.0000002366126879 0.99999983879954502 0.99999998113744559 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.0095127525846768739 -0.99982847361220561 -0.015906103167706097 0
		 -0.3003648833237953 -0.012315177135665706 0.95374469900341607 0 -0.95377690318128594 0.013850370866930651 -0.30019618328629005 0
		 -3.3344323635680628 159.9353382566008 15.120340938662284 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_04_02" -p "dread_front_04_01";
	rename -uid "BD8F8271-41EE-0B7D-8361-A79170725373";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.5831394195556641 8.0279160101781599e-06 9.0241519501432776e-06 ;
	setAttr ".r" -type "double3" 0.052678010423966776 0.8998993532574745 7.6530493995176982 ;
	setAttr ".s" -type "double3" 0.99999933725312096 1.0000002082540969 0.99999963288931493 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.034443117663385224 -0.99265717224104721 0.1159506082014439 0
		 -0.29730002841930619 0.12094413638294535 0.94709308792303293 0 -0.95416228607750408 -0.0018512884455769187 -0.29928269702320442 0
		 -3.4065799110131625 152.35349957168057 14.999727688286098 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_04_03" -p "dread_front_04_02";
	rename -uid "C739393D-4239-E393-43CD-A4B5AF9A5E69";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.508265495300293 5.3563911933451891e-05 -9.1907886599074118e-06 ;
	setAttr ".r" -type "double3" -0.011624117582055777 1.7855165227830228 3.7797053809296965 ;
	setAttr ".s" -type "double3" 1.000000438864868 0.99999997866173773 1.0000000046860582 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 0.99999933725312085 1.0000002082540969 0.99999963288931504 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" -0.024210282315764005 -0.98199103166376378 0.18736989413722588 0
		 -0.29418901981457146 0.18612407132279771 0.93744905238162546 0 -0.95544020830834786 -0.032426250683045971 -0.29339697433372969 0
		 -3.6651951379643473 144.90037247193663 15.870369119658855 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_04_04" -p "dread_front_04_03";
	rename -uid "091ED1E6-4295-D1E7-195F-C1B49F1AC978";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.4320716857910156 -5.6038734328467399e-05 6.6959573814528994e-06 ;
	setAttr ".r" -type "double3" -0.027055698063973503 -0.40197910904936185 -1.9206294313866823 ;
	setAttr ".s" -type "double3" 0.99999946332192391 1.0000000113062715 0.99999993975579071 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 1.000000438864868 0.99999997866173773 1.0000000046860582 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" -0.021039742180680537 -0.98787997443653075 0.1537836663936186 0
		 -0.29438401643965917 0.15312007487890872 0.94334107750589036 0 -0.95545516922912743 -0.025423801041218386 -0.29403769715838496 0
		 -3.8451176032749355 137.60213408252548 17.262861106613762 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_04_05" -p "dread_front_04_04";
	rename -uid "04DEBCE7-4DB7-4454-4252-5C8143BF8854";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.5872504711151123 -3.751937038032338e-05 -8.4412722571869381e-06 ;
	setAttr ".r" -type "double3" -0.02464600690214222 -0.9984383411237161 1.1026654015770163 ;
	setAttr ".s" -type "double3" 1.000000972127137 0.99999953045168122 1.0000001381091332 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 0.9999994633219238 1.0000000113062715 0.99999993975579071 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" -0.043345900500485153 -0.98504485822634069 0.16675920955168227 0
		 -0.29351371869039045 0.1721058929780275 0.94033420421670311 0 -0.95497131098029642 -0.008186482902939763 -0.29658417069475401 0
		 -3.9205733179645623 134.05835564846328 17.814488724823054 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_04_06" -p "dread_front_04_05";
	rename -uid "FECC8A69-4BDD-DDD3-0D6A-FABA01B8CC0D";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.0781605243682861 3.509807720547542e-05 5.927326583332615e-06 ;
	setAttr ".r" -type "double3" 0.018695585453697261 -0.92584999335210216 -7.1498365265254265 ;
	setAttr ".s" -type "double3" 0.99999931372086326 1.0000005619515235 1.000000771964596 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 1.000000972127137 0.99999953045168133 1.0000001381091332 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" -0.021906759913671768 -0.9988074825535217 0.043625518990860285 0
		 -0.29693808328730698 0.048167040126814241 0.9536812956101437 0 -0.95464587623023245 0.0079380145835936649 -0.29763934006441489 0
		 -4.0540149199723485 131.02623544320096 18.327831586711159 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_05_01" -p "head";
	rename -uid "D7716BAE-42B8-27FB-1104-6CA24643B167";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -3.2649507522583008 -15.080120086669922 0.04471781849861145 ;
	setAttr ".r" -type "double3" -0.018127152425540763 0.57671690199573467 -179.6212276518813 ;
	setAttr ".s" -type "double3" 1.0000004912322458 1.0000000774821109 1.0000002923980276 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.01006544376836304 -0.99992798288707474 0.0066104724388494117 0
		 0.00031636248655634485 0.006613988680798385 0.99997815477776097 0 -0.99994958452559479 -0.010063129800402262 0.00038291232838967912 0
		 -0.044717818556226682 159.3101506383978 15.743242872446466 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_05_02" -p "dread_front_05_01";
	rename -uid "58D259B8-4EBB-1F26-9F7E-A68C4C76F72F";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.1878533363342285 -6.5408603404648602e-05 6.0375023167580366e-06 ;
	setAttr ".r" -type "double3" -0.070714249310545735 -0.75306947782793987 6.0866160704242667 ;
	setAttr ".s" -type "double3" 0.99999929986874558 0.99999954129372837 0.99999978308004711 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.0031011193433066898 -0.99363557963332838 0.11259791639478856 0
		 0.00048151256851927822 0.11259702935615049 0.99364023870752438 0 -0.99999515108391046 0.0031356216128323212 0.00012927131723213756 0
		 0.027625057125124544 152.12281445714106 15.79069257395809 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_05_03" -p "dread_front_05_02";
	rename -uid "A5C878C8-4CF8-A23B-2DD4-3EA0A846DAF2";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.1769146919250488 8.690755203133449e-05 3.4712326169028529e-07 ;
	setAttr ".r" -type "double3" -0.0072331242778640959 -0.2506851087999617 3.8280954298881826 ;
	setAttr ".s" -type "double3" 1.0000006122946239 1.0000007291133415 0.99999993635802931 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 0.99999929986874558 0.99999954129372826 0.99999978308004711 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" -0.0074372735805639748 -0.98387876097677529 0.17868423257741731 0
		 0.00081371771595220978 0.17868326131384871 0.9839066765416874 0 -0.99997202391062112 0.0074629789205010793 -0.00052831547829602856 0
		 0.0053682828742338852 144.9915864538718 16.598884569297617 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_05_04" -p "dread_front_05_03";
	rename -uid "F0CE9AED-45DB-DBD1-DAA1-53B6A707F079";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.1821079254150391 -5.6060049246298149e-05 4.4236230678507127e-07 ;
	setAttr ".r" -type "double3" 0.0043558213807685002 0.035716618902149617 -1.5363151542285567 ;
	setAttr ".s" -type "double3" 0.99999938431201751 0.9999998981096786 0.99999949762359208 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 1.0000006122946239 1.0000007291133415 0.9999999363580292 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" -0.0068330555660533528 -0.98831953604882039 0.15224113341612011 0
		 0.00053800616137668789 0.15224120948089473 0.98834347941790757 0 -0.99997601917086087 0.0068353112815959655 -0.00050854956911279081 0
		 -0.048047506619200972 137.92525299332189 17.882158854148141 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_05_05" -p "dread_front_05_04";
	rename -uid "31A3D802-4D31-9E36-D7C6-F0A06A73B032";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.5947635173797607 5.2269097068347037e-05 5.5388909458997659e-08 ;
	setAttr ".r" -type "double3" 0.0019812395956911081 0.36235640339518005 -1.9632723821958769 ;
	setAttr ".s" -type "double3" 0.99999981615442102 0.99999944881175862 1.0000003174218124 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 0.9999993843120174 0.99999989810967871 0.99999949762359208 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" -0.00052322047315084361 -0.99297818436659879 0.11829307251319372 0
		 0.00026901835944314554 0.11829309393866627 0.99297838315434772 0 -0.99999965386392087 0.00055136864612262849 0.00020523640019580545 0
		 -0.072610752746763194 134.37248593950906 18.429481386190048 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_05_06" -p "dread_front_05_05";
	rename -uid "2671386E-4C38-68D3-3E0A-399CD698734B";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.5913500785827637 -3.4510801924625412e-05 -1.4929982583566925e-08 ;
	setAttr ".r" -type "double3" -0.0032844523846873828 0.58898359015845225 -1.9423421985908198 ;
	setAttr ".s" -type "double3" 1.0000008720957649 0.99999981197730925 1.0000006176538117 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 0.99999981615442102 0.99999944881175851 1.0000003174218124 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 0.0097475169965198123 -0.99637094953039695 0.084562817243299421 0
		 0.00030845159087393003 0.084569889168965809 0.9964170065302187 0 -0.99995288888241951 -0.009686509480682351 0.0011316775704971001 0
		 -0.074489814988191488 130.80634957665535 18.854278952972741 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_05_07" -p "dread_front_05_06";
	rename -uid "6D083655-4505-67F9-F033-50BAB270464C";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.5071897506713867 1.2338877240836155e-05 5.4095767154649366e-06 ;
	setAttr ".r" -type "double3" -0.0078192293543926615 0.40991513125987639 -1.626560513829334 ;
	setAttr ".s" -type "double3" 0.99999919844786744 1.0000006041441398 0.99999967388745148 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 1.0000008720957649 0.99999981197730925 1.0000006176538117 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 0.016888541905377783 -0.99827434302274742 0.056235842911228323 0
		 0.00072146310328002243 0.05625613034231329 0.99841621637342248 0 -0.999857236490172 -0.016821225006594422 0.0016703002189789786 0
		 -0.040308828799420007 127.31188858569318 19.150869099685359 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_05_08" -p "dread_front_05_07";
	rename -uid "DFE371B2-45B1-69FF-347F-928577C23B51";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.4312288761138916 -7.8123339335434139e-06 -6.8073818511038553e-06 ;
	setAttr ".r" -type "double3" -0.0032906734764325224 0.32143576348686326 0.84675549623830926 ;
	setAttr ".s" -type "double3" 1.0000005616685672 0.99999978851823934 0.99999944120668194 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 0.99999919844786744 1.0000006041441398 0.99999967388745148 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 0.022506388307790878 -0.99722446524985475 0.070973982139694788 0
		 0.00052922161891259757 0.071003890739315123 0.99747579456809288 0 -0.99974611911074529 -0.022411996156123624 0.0021257894173006648 0
		 0.017646424635466458 123.88658050864673 19.34381933642371 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_05_09" -p "dread_front_05_08";
	rename -uid "9DC10062-4A8D-C84F-822B-0F8A96E4CEBA";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 2.9122483730316162 -4.4026514842698816e-06 1.7287777609453769e-06 ;
	setAttr ".r" -type "double3" 0.001508253231333226 -1.5397000900198992 -3.9252236322899687 ;
	setAttr ".s" -type "double3" 0.99999952105123846 0.999999698176257 1.0000004372974778 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 1.0000005616685672 0.99999978851823934 0.99999944120668194 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" -0.0044535057506056332 -0.99998651258394566 0.0025819932959639776 0
		 0.0020423194777802445 0.002572947022033866 0.99999419561263614 0 -0.99998799494630231 0.0044588002333164588 0.0020308320429549866 0
		 0.083188886698812581 120.98241483082477 19.550508812574343 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_06_01" -p "head";
	rename -uid "201291FC-4871-3F92-04BE-7490812542B2";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -2.6397628784179688 -14.457218170166016 -3.3344326019287109 ;
	setAttr ".r" -type "double3" -17.480339549853785 0.54505140775547878 179.08856637445945 ;
	setAttr ".s" -type "double3" 1.0000002366126877 0.99999983879954513 0.99999998113744581 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.0095128004288105358 -0.99982847315699674 -0.015906103167715745 0
		 0.30036488391411287 -0.012315162762497259 0.95374469900309888 0 -0.95377690251819514 -0.013850416507404749 0.30019618328729786 0
		 3.3344326018707799 159.93533849501924 15.120340938658762 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_06_02" -p "dread_front_06_01";
	rename -uid "0848505E-49D7-3E5B-D72D-8181880D2B15";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.5831394195556641 8.0279160101781599e-06 -9.0241519501432776e-06 ;
	setAttr ".r" -type "double3" -0.05267801042396323 -0.89989935325747894 7.6530493995177009 ;
	setAttr ".s" -type "double3" 0.99999933725312096 1.0000002082540966 0.99999963288931504 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.034443165164494416 -0.99265717059286152 0.11595060820140801 0
		 0.29730002263284416 0.12094415060945309 0.94709308792271873 0 -0.9541622861657757 0.0018512427866613865 0.29928269702421262 0
		 3.4065805121246147 152.35349981355142 14.999727688282503 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_06_03" -p "dread_front_06_02";
	rename -uid "0EBF2753-465F-CEA7-C31B-758BBDEEC9D0";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.508265495300293 5.3563911933451891e-05 9.1907886599074118e-06 ;
	setAttr ".r" -type "double3" 0.011624117582111215 -1.7855165227830252 3.7797053809296961 ;
	setAttr ".s" -type "double3" 1.0000004388648682 0.99999997866173784 1.0000000046860582 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 0.99999933725312085 1.0000002082540966 0.99999963288931504 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 0.024210329306548626 -0.98199103050524361 0.18736989413720084 0
		 0.29418901090908484 0.18612408540043629 0.93744905238131493 0 -0.95544020985971001 0.032426204962978669 0.29339697433473827 0
		 3.6651960957264276 144.90037272618284 15.87036911965499 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_06_04" -p "dread_front_06_03";
	rename -uid "A4FB7796-4613-4B80-7EA4-03A66818FEBA";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.4320716857910156 -5.6038734328467399e-05 -6.6959573814528994e-06 ;
	setAttr ".r" -type "double3" 0.027055698063928872 0.40197910904936029 -1.9206294313866836 ;
	setAttr ".s" -type "double3" 0.99999946332192413 1.0000000113062715 0.99999993975579082 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 1.0000004388648682 0.99999997866173773 1.0000000046860582 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 0.021039789453229485 -0.98787997342972866 0.15378366639359692 0
		 0.2943840091134986 0.15312008896587831 0.94334107750557938 0 -0.95545517044540496 0.025423755320435323 0.29403769715939432 0
		 3.8451189102764052 137.60213434538142 17.262861106609712 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_06_05" -p "dread_front_06_04";
	rename -uid "8DB189BC-4EA2-86CD-88BD-66B43E1FE2BD";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.5872504711151123 -3.751937038032338e-05 8.4412722571869381e-06 ;
	setAttr ".r" -type "double3" 0.024646006902143466 0.99843834112371788 1.1026654015770181 ;
	setAttr ".s" -type "double3" 1.000000972127137 0.999999530451681 1.000000138109133 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 0.99999946332192402 1.0000000113062715 0.99999993975579093 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 0.043345947637380831 -0.98504485615213633 0.16675920955163703 0
		 0.2935137104557104 0.1721059070233513 0.94033420421639291 0 -0.95497131137172486 0.0081864372053104366 0.29658417069576282 0
		 3.9205747945447702 134.05835591492993 17.814488724818926 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_06_06" -p "dread_front_06_05";
	rename -uid "2879CAAF-44BE-C021-C95E-A0894D36327F";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.0781605243682861 3.509807720547542e-05 -5.927326583332615e-06 ;
	setAttr ".r" -type "double3" -0.018695585453700161 0.92584999335210372 -7.1498365265254273 ;
	setAttr ".s" -type "double3" 0.99999931372086337 1.0000005619515235 1.0000007719645962 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 1.000000972127137 0.99999953045168111 1.000000138109133 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 0.021906807709011489 -0.99880748150523091 0.043625518990837699 0
		 0.29693808098340746 0.048167054336002033 0.95368129560982995 0 -0.95464587585006477 -0.0079380602656501844 0.29763934006542347 0
		 4.0540165416472016 131.02623571605312 18.327831586706893 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_07_01" -p "head";
	rename -uid "03E22C7A-4DB3-13B6-46A8-FD91F0AF0729";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -1.8284412622451782 -12.733335494995117 -5.7649664878845215 ;
	setAttr ".r" -type "double3" -37.916022676330677 3.4271266197307262 -179.88626381437692 ;
	setAttr ".s" -type "double3" 0.9999996763958765 0.99999976690346493 1.0000004765217654 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.059778963044515042 -0.99820934770341696 0.0019815465422089338 0
		 0.61340674004378848 0.038300520197595105 0.78883761017615672 0 -0.78750178422528105 -0.045940447808817383 0.61459854225411414 0
		 5.7649664878256983 160.74666006353885 13.396458241059285 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_07_02" -p "dread_front_07_01";
	rename -uid "886B7150-4C22-8B84-8701-46BA6F198665";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.8899955749511719 3.8230373320402578e-05 3.9594565350853372e-06 ;
	setAttr ".r" -type "double3" 2.0010649946181784 -4.5374862188278682 7.438222273198595 ;
	setAttr ".s" -type "double3" 1.0000004758979857 1.0000004378477123 0.99999951517785757 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.075950851797321584 -0.98539930868369474 0.15238106238775176 0
		 0.57234520445406001 0.16822307825288843 0.802572346236613 0 -0.81648790211185029 0.026258391815900672 0.57676509462087711 0
		 6.2366425744116745 152.87079400962799 13.412125225541415 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_07_03" -p "dread_front_07_02";
	rename -uid "FF8067CA-4C4D-D8B1-8073-FABE2D28F5EB";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.9601383209228516 -0.00010057457984657958 1.0651987395249307e-05 ;
	setAttr ".r" -type "double3" 2.3954488351171368 -2.7115785497314819 0.86596082004360286 ;
	setAttr ".s" -type "double3" 0.99999960978914937 0.99999929448878921 0.99999989622629448 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 1.0000004758979857 1.0000004378477123 0.99999951517785746 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 0.045870802569506312 -0.9804013923874596 0.19159469835274956 0
		 0.5363772871363649 0.18597582979689747 0.8232322853655667 0 -0.84273054980078432 0.065004657343654848 0.53439626233694182 0
		 6.8411555997129589 145.02686257190265 14.625024984955092 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_07_04" -p "dread_front_07_03";
	rename -uid "AB35FB6F-4181-B644-067B-A1A54CF19CAE";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.966033935546875 0.00011457497021183372 -8.6721729530836456e-06 ;
	setAttr ".r" -type "double3" 2.3814381820896888 0.093176570220093194 -2.4776567768998423 ;
	setAttr ".s" -type "double3" 1.0000004517183361 1.000000470665614 1.000000221196143 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 0.99999960978914937 0.9999992944887891 0.99999989622629448 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 0.024010902423304392 -0.98762941940430438 0.15495823516501228 0
		 0.50237901540508101 0.14592996398454774 0.85224393151224598 0 -0.86431410625969507 0.057384520596309316 0.49966822163461333 0
		 7.2066327333491937 137.21697255413028 16.151364541341721 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_07_05" -p "dread_front_07_04";
	rename -uid "91109178-473C-B2F5-6DC2-C38E9B0E7A80";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.8977425098419189 -9.9935903563164175e-05 -7.5752927841676865e-06 ;
	setAttr ".r" -type "double3" 1.9816009103692183 0.91406412041917617 -1.8367083560204107 ;
	setAttr ".s" -type "double3" 1.0000001324123968 1.0000003663556951 0.99999932352182375 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 1.0000004517183361 1.000000470665614 1.000000221196143 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 0.021683943562207916 -0.99258858725101506 0.11957595138997003 0
		 0.47271133778151159 0.11556903341058979 0.87360659341780633 0 -0.88095004649396103 0.037581530440531835 0.47171334396468811 0
		 7.3001773901557501 133.36743236380028 16.755262886894045 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_07_06" -p "dread_front_07_05";
	rename -uid "0B0CD8EC-4E0B-0845-A0DC-39871BFE07D6";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.8001785278320312 9.4749317213427275e-05 3.3255398648179835e-06 ;
	setAttr ".r" -type "double3" 2.4712091264525933 0.99676464717558866 0.37189345465274748 ;
	setAttr ".s" -type "double3" 0.99999951534628151 0.99999964354677306 1.0000010026703101 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 1.0000001324123968 1.0000003663556951 0.99999932352182386 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 0.040072919411313093 -0.99232075485960614 0.11701885877091517 0
		 0.43416107512900182 0.12277194393042282 0.89242993564702711 0 -0.89994388538973935 0.015042637503134088 0.43574713246498387 0
		 7.3826221063215698 129.59542960262371 17.209757192141065 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_07_07" -p "dread_front_07_06";
	rename -uid "BDDAEF00-4B51-803F-27A8-6985B406D64B";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.2524940967559814 -3.8756097637815401e-05 -6.6203961068822537e-06 ;
	setAttr ".r" -type "double3" 3.3124329002844006 2.221200022755716 -8.1105442584453282 ;
	setAttr ".s" -type "double3" 1.0000005098166658 0.99999970176864617 0.99999922381349071 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 0.99999951534628151 0.99999964354677306 1.0000010026703101 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 0.013315003067407599 -0.99954874443280883 -0.026939614875806053 0
		 0.38273582736256323 -0.019795508396111695 0.92364540328637701 0 -0.92376147361469818 -0.02260917336044161 0.38229943491683982 0
		 7.5129481717426208 126.36790734760474 17.590322867582248 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_08_01" -p "head";
	rename -uid "FC1D51BE-4150-E96B-0B3A-97B765F73130";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -1.6268950700759888 -10.453054428100586 -7.5823135375976562 ;
	setAttr ".r" -type "double3" -49.72917908017331 6.2453705118748513 -178.27236755952626 ;
	setAttr ".s" -type "double3" 1.0000002089691351 1.0000002789493001 0.99999984774004569 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.1087865776659841 -0.99361347250718046 0.029969412911484881 0
		 0.75846954301755387 0.10245410209853806 0.64360521065060028 0 -0.64256488621227048 -0.047284691048550563 0.7647706979739548 0
		 7.5823135375376349 160.94820619267438 11.116177168592472 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_08_02" -p "dread_front_08_01";
	rename -uid "09D5DD76-4254-C5C7-8F6F-BBAFD5786522";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.8768229484558105 -5.217882790020667e-05 -2.989423464327956e-08 ;
	setAttr ".r" -type "double3" -1.399287593262041 -5.3127899335958864 5.1282329471230987 ;
	setAttr ".s" -type "double3" 1.0000000853686617 0.99999977959627107 0.99999963560984695 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.11589336422285204 -0.98064453485639991 0.15781510693150608 0
		 0.76150920349202633 0.18973403452955273 0.61976192578866729 0 -0.63770848479561459 0.048351388904680694 0.76875809261948547 0
		 8.4391665921382621 153.12168344601352 11.352207322537646 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_08_03" -p "dread_front_08_02";
	rename -uid "BD19C6F4-46E4-CB24-E10F-7D88FBC7D2B6";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.9874024391174316 4.3432225993456086e-07 3.4611461160238832e-05 ;
	setAttr ".r" -type "double3" 1.4466697242610724 -4.3814860589397764 0.84134595861947636 ;
	setAttr ".s" -type "double3" 0.99999972968543882 0.9999999837644924 0.99999999868625478 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 1.0000000853686617 0.99999977959627118 0.99999963560984706 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 0.077972384003017245 -0.97120115838422194 0.22514138022496616 0
		 0.7431852815251998 0.20715101046101603 0.63621079779028888 0 -0.66452657789571012 0.11771500270231412 0.73793400471099668 0
		 9.3648317909273402 145.28888265231225 12.612766969589201 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_08_04" -p "dread_front_08_03";
	rename -uid "CE486675-4203-6865-5457-F5AC726D07AE";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.9964981079101562 -6.2620216340292245e-05 -2.1725551050622016e-05 ;
	setAttr ".r" -type "double3" 3.1990258236699933 -0.25177194696347888 -1.5825311502816428 ;
	setAttr ".s" -type "double3" 0.99999988155606467 0.99999975296240451 1.0000008863483389 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 0.99999972968543882 0.9999999837644924 0.99999999868625467 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 0.054497547602477069 -0.97602477501532114 0.2107259854233425 0
		 0.70679667108791455 0.1867779727103529 0.6823137393334392 0 -0.70531464287391676 0.11175625149432046 0.70003040217286916 0
		 9.9883057108596951 137.52265889762828 14.413053718889737 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_08_05" -p "dread_front_08_04";
	rename -uid "429592A0-41ED-C7D0-26CD-9282DF91229F";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.9977571964263916 4.8557652917224914e-05 -2.2929029000806622e-05 ;
	setAttr ".r" -type "double3" 3.4433918363102451 1.4501861031562144 -0.94390770368802823 ;
	setAttr ".s" -type "double3" 1.000000213024886 1.0000002117910964 0.99999969342286932 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 0.99999988155606467 0.99999975296240451 1.0000008863483389 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 0.060682965974089023 -0.98148418493930223 0.18167716970876066 0
		 0.6640370296320951 0.17558805337315109 0.72678997057634676 0 -0.74523319245868003 0.076536804181710591 0.66239697858098523 0
		 10.206224166542427 133.62075533645796 15.25550212412629 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_08_06" -p "dread_front_08_05";
	rename -uid "FC3D2EB1-4E64-0795-2444-3685E98FC0C5";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.904865026473999 -1.7536332279632916e-06 6.5503363657626323e-06 ;
	setAttr ".r" -type "double3" 4.3283002902257213 1.5655070131626374 -0.94179474301211508 ;
	setAttr ".s" -type "double3" 1.0000000129847293 1.0000002067777425 0.99999972107751134 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 1.000000213024886 1.0000002117910964 0.99999969342286932 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 0.070101293030407269 -0.9859612929475029 0.15154668353080392 0
		 0.60692834212034052 0.16272213161205457 0.77792024672345639 0 -0.79165883391874503 0.037444949915594564 0.60981451968697842 0
		 10.443176912071877 129.78819226207591 15.964930014630786 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_08_07" -p "dread_front_08_06";
	rename -uid "84CEF4E0-4A7D-DB3A-42A6-B49CE2565E47";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.8179202079772949 -5.1512070058379322e-05 7.1929125624592416e-06 ;
	setAttr ".r" -type "double3" 5.4981688649754039 0.46032881637482664 2.7320125124172505 ;
	setAttr ".s" -type "double3" 0.99999963305299544 0.99999951633173434 1.0000000672388514 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 1.0000000129847293 1.0000002067777425 0.99999972107751145 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 0.10530766735230045 -0.97735351773311818 0.18354815021248949 0
		 0.52434980120227881 0.21140395997541758 0.82484246722763044 0 -0.84496586686249853 0.0093813864690764637 0.53473768557091939 0
		 10.710781096869955 126.02386260463263 16.543487474195253 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_08_08" -p "dread_front_08_07";
	rename -uid "CCA33FA6-4FEB-F2F5-2A83-AC9280492E3C";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.259160041809082 5.3730229410575703e-05 -1.3024488907831255e-05 ;
	setAttr ".r" -type "double3" 7.6006127602711659 0.80508393115280397 -8.3459544890699036 ;
	setAttr ".s" -type "double3" 1.0000000861384413 1.0000005189582999 1.0000000918540259 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 0.99999963305299555 0.99999951633173423 1.0000000672388514 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 0.039952916518605365 -0.99772169697351587 0.054358938979742241 0
		 0.41769213164981761 0.066097722491699082 0.90618145270387029 0 -0.90770981889965863 -0.013499105939330729 0.41938118365814631 0
		 11.054034817084366 122.83852230951081 17.141737625405707 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_09_01" -p "head";
	rename -uid "AFFC5F3C-4DC7-9F9C-46EE-32BBDAC59AEC";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.056088980287313461 -7.7651424407958984 -8.5086374282836914 ;
	setAttr ".r" -type "double3" -59.611462981363694 10.569817778277489 -177.12302047286565 ;
	setAttr ".s" -type "double3" 1.0000000136636245 1.0000004608136668 0.9999999303631546 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.18343353777768778 -0.98179311676425463 0.049340048844136911 0
		 0.847978532517628 0.18342317879311945 0.49728187931818268 0 -0.49727776423110021 -0.049378845315142222 0.86618497768258274 0
		 8.5086374282222881 162.63119016873594 8.4282651347647093 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_09_02" -p "dread_front_09_01";
	rename -uid "923DC867-4F92-8050-5985-7F9598DDC5B1";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 8.063633918762207 -0.00010087896953336895 -2.3223071821121266e-06 ;
	setAttr ".r" -type "double3" 12.585128075233769 -7.4233029366966017 5.854234163288357 ;
	setAttr ".s" -type "double3" 0.99999958505380804 0.99999980151271539 1.0000005199860162 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.20246680935409531 -0.95631419875553414 0.21087804098863894 0
		 0.69001225067763561 0.29211609133584804 0.66223239400815093 0 -0.69490372957897506 0.011428330750727293 0.71901262734441029 0
		 9.9876939369161768 154.71435150232003 8.8260730493465278 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_09_03" -p "dread_front_09_02";
	rename -uid "2E5F2218-4D45-1274-C059-D8BB18515029";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.9704608917236328 4.8094818339450285e-05 7.4182394200761337e-06 ;
	setAttr ".r" -type "double3" 10.066413192215576 -6.8922982757527835 -0.74750476897043749 ;
	setAttr ".s" -type "double3" 1.0000003991821607 0.99999983449276997 0.99999925864865891 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 0.99999958505380804 0.9999998015127155 1.0000005199860162 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 0.10865893149625715 -0.95173494184101837 0.28704329536306755 0
		 0.55729107623641405 0.29743097653981054 0.77521708827754976 0 -0.82317659297595147 0.075732188310823484 0.56271170248931868 0
		 11.601475753796667 147.09210071498745 10.506905411724272 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_09_04" -p "dread_front_09_03";
	rename -uid "4712574F-4D6E-9FC1-4962-C39C991C6371";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.8967013359069824 -4.2354731704108417e-06 2.8776928502338706e-06 ;
	setAttr ".r" -type "double3" 7.0230211784034031 1.5785203181364991 -2.1778591266367422 ;
	setAttr ".s" -type "double3" 1.0000002881431018 0.99999953782604256 1.0000007445472823 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 1.0000003991821607 0.99999983449276997 0.9999992586486588 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 0.11004527865594881 -0.964071615847781 0.24177786109552626 0
		 0.45649259267411924 0.26510470487879806 0.84931331773843388 0 -0.8828959932309004 0.016906676859490433 0.46926527308389132 0
		 12.459518154060587 139.57653308649517 12.773598921581215 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_09_05" -p "dread_front_09_04";
	rename -uid "9E11F6A6-4805-1E59-C868-40B8DE332A44";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.8157947063446045 -3.3458149118814617e-05 9.7407728389953263e-06 ;
	setAttr ".r" -type "double3" 5.2886686836995986 3.1813100807591663 2.0808844187485684 ;
	setAttr ".s" -type "double3" 0.99999964467575497 1.0000000942569844 0.99999911415453835 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 1.0000002881431018 0.99999953782604267 1.0000007445472823 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 0.17535003947433805 -0.95327785412461552 0.24599502385819766 0
		 0.3696637818541772 0.29533577263447341 0.88097941937852853 0 -0.91246937823854168 -0.0635444607136883 0.40417949858387248 0
		 12.879404472327625 135.89782501297748 13.696149758615638 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_front_09_06" -p "dread_front_09_05";
	rename -uid "D283BF0B-4EB0-F2CB-9C8E-15A67F66EACB";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.2940549850463867 9.2470172603498213e-06 -7.0834298639965709e-06 ;
	setAttr ".r" -type "double3" 6.5715110226908173 -1.3211141352648594 -14.453903989734625 ;
	setAttr ".s" -type "double3" 0.99999980683837975 1.0000000633689805 1.0000002455934951 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 0.99999964467575497 1.0000000942569844 0.99999911415453835 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 0.056473251689462697 -0.99802144111933822 0.027629400791468459 0
		 0.29448884362989158 0.043093103833402945 0.95468254873267144 0 -0.95398472932449718 -0.045777594804131648 0.29633994316560186 0
		 13.457027025686365 132.75767852655167 14.506476176707105 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_transition_r_01" -p "head";
	rename -uid "79AAC2EA-4214-25BA-2851-03AD6DDAFE5E";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.40133312344551086 -5.0486783981323242 9.3080930709838867 ;
	setAttr ".r" -type "double3" 64.921454886551729 -14.991996808095926 -177.09287272505199 ;
	setAttr ".s" -type "double3" 0.99999987524831024 0.99999938806361166 0.99999986916744499 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.25868408780777408 -0.96471870855408048 0.04899088259506465 0
		 -0.87489786193093 0.25549266635057744 0.41143165259537118 0 -0.40943287182832638 0.063568841823881464 -0.91012277421812027 0
		 -9.3080930710467147 162.97643423680353 5.7118010825669767 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_transition_r_02" -p "dread_transition_r_01";
	rename -uid "8EA13EC5-47F9-D1DB-1F98-948CA839131C";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.980076789855957 2.5219926101271994e-05 2.0608582417480648e-05 ;
	setAttr ".r" -type "double3" -13.464294386400988 14.137969852011285 6.7654402341320745 ;
	setAttr ".s" -type "double3" 1.0000005465041311 1.0000004567197771 1.0000001547249162 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.24904040177978815 -0.91532464769552468 0.31648143336726275 0
		 -0.70237451628387571 0.39568503976467984 0.59169515403363981 0 -0.66681974760719709 -0.074932542767910962 -0.74144219053277993 0
		 -11.372442458757101 155.27791261550118 6.1027437076140822 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_transition_r_03" -p "dread_transition_r_02";
	rename -uid "79369E5B-4F5B-5987-D666-3DBACF0C15E0";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.9556937217712402 7.5323558121453971e-05 -5.3387439038488083e-06 ;
	setAttr ".r" -type "double3" -11.435693493298819 4.1192510492331511 -1.4429682306880411 ;
	setAttr ".s" -type "double3" 0.9999993725856493 1.0000002394943539 0.99999975026523991 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 1.0000005465041311 1.0000004567197771 1.0000001547249162 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" -0.1827773697155963 -0.91722576253248977 0.3539617382013367 0
		 -0.5591982011395783 0.39310719851834069 0.72990715013587626 0 -0.80863418482461635 -0.064524372184762729 -0.58476212439324549 0
		 -13.353780965031786 147.99590026689816 8.620621587065477 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_transition_r_04" -p "dread_transition_r_03";
	rename -uid "2294B6C4-4A81-9671-8726-30ACEE65ACB1";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.970792293548584 -0.00010024957009591162 -2.6810180315806065e-06 ;
	setAttr ".r" -type "double3" -8.3565833176394033 -0.022715577690713945 -8.5778008492664153 ;
	setAttr ".s" -type "double3" 1.0000006882382815 0.99999930257938208 1.0000002525251399 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 0.9999993725856493 1.0000002394943539 0.99999975026524002 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" -0.097647854171647272 -0.96562488845175365 0.24090343305447887 0
		 -0.45652840099248126 0.25855091937099933 0.85131205204575777 0 -0.8843338017709037 -0.02685053203526365 -0.46608218883369984 0
		 -14.810603187653848 140.68484499162332 11.441905477011542 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_transition_r_05" -p "dread_transition_r_04";
	rename -uid "8C70F206-46EE-3833-C0DA-C984F0B12FFB";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.8969640731811523 7.3300863732583821e-05 1.1964578334300313e-05 ;
	setAttr ".r" -type "double3" -5.9002536661057094 -0.16265587527544215 -4.0600865148495071 ;
	setAttr ".s" -type "double3" 0.9999998357664408 1.0000004035362571 1.0000001691293925 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 1.0000006882382815 0.99999930257938197 1.0000002525251399 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" -0.067589640990416894 -0.98157968890673752 0.17869984792360397 0
		 -0.36896001310701715 0.1910030136022445 0.90960768998094177 0 -0.92698441490869388 -0.0044531190145149675 -0.37507359317977385 0
		 -15.191177411791147 136.9218581239077 12.380754326162709 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_transition_r_06" -p "dread_transition_r_05";
	rename -uid "427E24F9-49C1-B24D-9DA7-4B90460E6A96";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.8156657218933105 -5.6635195505805314e-05 -5.892708486499032e-06 ;
	setAttr ".r" -type "double3" -6.8503010061555161 -0.24777661184096378 1.4159427861193168 ;
	setAttr ".s" -type "double3" 0.99999971159214096 0.99999989489715324 1.0000002761135318 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 0.99999983576644091 1.0000004035362571 1.0000001691293925 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" -0.08069414075173123 -0.97657005958952647 0.19949805970125742 0
		 -0.25402985539602713 0.2136909970463042 0.94329456058811212 0 -0.96382453808521573 0.025439817187049338 -0.26532190003255235 0
		 -15.449050529501951 133.17646736038748 13.062563904782342 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_transition_r_07" -p "dread_transition_r_06";
	rename -uid "B993296E-4EB9-0E3C-C8CE-0DABE11D7B0C";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.2756633758544922 4.7921792429406196e-05 7.7031527325743809e-06 ;
	setAttr ".r" -type "double3" -9.2023960137357808 -0.28935584965628697 -11.802275757021233 ;
	setAttr ".s" -type "double3" 0.99999963414018889 1.0000005062492905 0.99999986407075203 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 0.99999971159214096 0.99999989489715324 1.0000002761135318 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" -0.03189736967608834 -0.99949033554915234 0.0010038791339577809 0
		 -0.10763812450372559 0.0044336586232432097 0.99418062451684419 0 -0.99367841201993301 0.031603613605474395 -0.10772506742105467 0
		 -15.713396969062071 129.97756301865644 13.716095553050797 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_transition_l_01" -p "head";
	rename -uid "21C25F1F-49AC-476F-4119-E3A7F3C34E92";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.40133357048034668 -5.0486783981323242 -9.3080930709838867 ;
	setAttr ".r" -type "double3" -64.921454742598513 14.99199954630801 -177.09287268781353 ;
	setAttr ".s" -type "double3" 0.99999987524831047 0.99999938806361177 0.9999998691674451 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.25868413397189088 -0.9647186961754356 0.048990882594791896 0
		 0.87489784970543683 0.25549270821650338 0.41143165259444681 0 -0.40943286878544566 -0.063568861416209391 0.91012277421855292 0
		 9.3080930709210588 162.97643468383797 5.7118010825571464 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_transition_l_02" -p "dread_transition_l_01";
	rename -uid "FE2EAF27-4202-8307-496C-B9B163DDDCCA";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.980076789855957 2.5219926101271994e-05 -2.0608582417480648e-05 ;
	setAttr ".r" -type "double3" 13.464294386401018 -14.137969852011297 6.7654402341320541 ;
	setAttr ".s" -type "double3" 1.0000005465041311 1.0000004567197773 1.0000001547249162 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.24904044558056476 -0.91532463577835288 0.31648143336700019 0
		 0.70237449735003754 0.39568507337495656 0.59169515403289819 0 -0.66681975119211256 0.074932510859013784 0.74144219053348404 0
		 11.372442827024271 155.27791316131962 6.102743707602075 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_transition_l_03" -p "dread_transition_l_02";
	rename -uid "C16460B7-4E84-9A55-6EFF-3BB142DED0F1";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.9556937217712402 7.5323558121453971e-05 5.3387439038488083e-06 ;
	setAttr ".r" -type "double3" 11.435693493298794 -4.1192510492331333 -1.4429682306880187 ;
	setAttr ".s" -type "double3" 0.99999937258564964 1.0000002394943535 0.99999975026524002 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 1.0000005465041311 1.0000004567197773 1.0000001547249162 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 0.18277741360738592 -0.91722575378616034 0.35396173820114418 0
		 0.55919818232924201 0.39310722527729319 0.72990715013528518 0 -0.80863418791164132 0.064524333489710053 0.5847621243940998 0
		 13.353781681763074 147.99590090752832 8.6206215870513816 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_transition_l_04" -p "dread_transition_l_03";
	rename -uid "361F003E-4DB9-06DE-C85C-3B977AE811E6";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.970792293548584 -0.00010024957009591162 2.6810180315806065e-06 ;
	setAttr ".r" -type "double3" 8.3565833176394033 0.022715577690703606 -8.5778008492664171 ;
	setAttr ".s" -type "double3" 1.0000006882382815 0.99999930257938219 1.0000002525251399 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 0.99999937258564975 1.0000002394943535 0.99999975026524002 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 0.097647900379329744 -0.96562488377907219 0.24090343305437642 0
		 0.45652838862110867 0.2585509412169601 0.85131205204527527 0 -0.88433380305527187 0.026850489717805945 0.46608218883463409 0
		 14.810604254239353 140.68484570196588 11.441905476995911 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_transition_l_05" -p "dread_transition_l_04";
	rename -uid "7AF1AB4E-40DA-9378-55C7-47BA2F2E642A";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.8969640731811523 7.3300863732583821e-05 -1.1964578334300313e-05 ;
	setAttr ".r" -type "double3" 5.9002536661057041 0.16265587527544387 -4.0600865148495062 ;
	setAttr ".s" -type "double3" 0.99999983576644091 1.0000004035362569 1.0000001691293923 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 1.0000006882382815 0.99999930257938219 1.0000002525251399 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 0.067589687961508563 -0.98157968567241261 0.17869984792353333 0
		 0.36896000396803275 0.19100303125785148 0.90960768998055175 0 -0.92698441512138885 0.0044530746561248086 0.37507359318075317 0
		 15.191178658445438 136.92185885246164 12.380754326146679 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_transition_l_06" -p "dread_transition_l_05";
	rename -uid "62F79C1C-406D-5328-9C19-A6B28DD9AE73";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.8156657218933105 -5.6635195505805314e-05 5.892708486499032e-06 ;
	setAttr ".r" -type "double3" 6.850301006155517 0.24777661184097638 1.4159427861193294 ;
	setAttr ".s" -type "double3" 0.99999971159214096 0.99999989489715357 1.0000002761135318 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 0.99999983576644091 1.0000004035362569 1.0000001691293923 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 0.080694187483122543 -0.97657005572812039 0.19949805970117307 0
		 0.25402984517140492 0.21369100920223238 0.94329456058784378 0 -0.96382453686757907 -0.025439863308326528 0.2653219000335707 0
		 15.449051955382743 133.17646810128124 13.062563904766042 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "dread_transition_l_07" -p "dread_transition_l_06";
	rename -uid "938DAD44-444E-EE5B-B6D6-83B16D444FCE";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.2756633758544922 4.7921792429406196e-05 -7.7031527325743809e-06 ;
	setAttr ".r" -type "double3" 9.202396013735795 0.28935584965627908 -11.802275757021246 ;
	setAttr ".s" -type "double3" 0.999999634140189 1.0000005062492909 0.99999986407075248 ;
	setAttr ".ssc" no;
	setAttr -av ".is" -type "double3" 0.99999971159214096 0.99999989489715346 1.0000002761135318 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 0.031897417504059125 -0.99949033402278697 0.0010038791339247524 0
		 0.10763812429261435 0.0044336637739817988 0.99418062451673106 0 -0.99367841050751116 -0.031603661155329817 0.10772506742210433 0
		 15.713398548018668 129.9775637721998 13.71609555303422 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "clavicle_l" -p "spine_05";
	rename -uid "373F01B2-4658-A2F6-8205-7BB3A7BD0BAE";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 5.5162687301636311 1.3147660493850672 -1.4279042482376099 ;
	setAttr ".r" -type "double3" 163.26358510455574 80.83122589010857 153.12438365112951 ;
	setAttr ".s" -type "double3" 1.0000000000000004 1.0000000000000002 0.99999999999999944 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.98722325285369927 -0.15258975017460921 -0.04589789937036267 0
		 -0.045885930500282501 0.0036018072449419511 -0.99894019258747135 0 0.15259334981277772 0.98828305415312057 -0.0034459348070640019 0
		 1.4279042482580846 146.30105055478367 -1.7398136340318517 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "upperarm_l" -p "clavicle_l";
	rename -uid "3D66E0D0-4FB9-4CB2-65FC-638D91D244E6";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 17.809522628784187 1.6431300764452317e-14 5.6843418860808015e-14 ;
	setAttr ".r" -type "double3" -4.3373452619178403 46.029604216550808 -4.3585186559704923 ;
	setAttr ".s" -type "double3" 1 0.99999999999999978 0.99999999999999967 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.57603356970603881 -0.81709064454000013 0.023413781773248588 0
		 -0.032592100671480363 -0.051578494511193465 -0.99813697150129621 0 0.81677602899787549 0.57419729841681155 -0.056341644857918607 0
		 19.00987910961798 143.58349994612851 -2.5572333114820021 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "lowerarm_l" -p "upperarm_l";
	rename -uid "7674DBA4-42BC-3900-1850-4BB1428AACF0";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 27.771139144897504 1.3322676295501878e-14 -1.1368683772161603e-13 ;
	setAttr ".r" -type "double3" -1.1529510720305249e-14 3.5781240166464568e-15 -38.978821942625935 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.46829763500528582 -0.60274413765566637 0.64606255855774819 0
		 0.33700777958812461 -0.55407307010227569 -0.76120220013116158 0 0.81677602899787549 0.57419729841681155 -0.056341644857918607 0
		 35.006987526056307 120.89196196261412 -1.9070059199488574 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "lowerarm_twist_02_l" -p "lowerarm_l";
	rename -uid "4584E41C-4D84-C4E3-F821-7FAC18A22F24";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 9.0836915969848633 -7.1054273576010019e-14 9.9475983006414026e-14 ;
	setAttr ".r" -type "double3" 1.2856768460267047 -1.7275331230962776 1.9858280815512741 ;
	setAttr ".s" -type "double3" 1.0000000000000004 1 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.50409945495245201 -0.60398945624054479 0.61731716019149607 0
		 0.33849062611899527 -0.51942160302091644 -0.78461792889581128 0 0.79454882514934966 0.60448154236951845 -0.057395377761239416 0
		 39.260858818041761 115.41682010425956 3.96162711434875 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "lowerarm_twist_01_l" -p "lowerarm_l";
	rename -uid "DBD60A93-4227-1E5E-9B09-0F938700EEAD";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 18.167383193969734 -2.8421709430404007e-14 7.1054273576010019e-14 ;
	setAttr ".r" -type "double3" 1.2856768693497316 -1.7275255464774961 1.9858281662294717 ;
	setAttr ".s" -type "double3" 1.0000000000000004 1.0000000000000002 1.0000000000000002 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.50409934937944101 -0.60398953540120925 0.61731716895049749 0
		 0.3384906272290289 -0.51942160364797829 -0.7846179280018154 0 0.79454889165697262 0.60448146273446102 -0.057395295774846602 0
		 43.514730110027159 109.94167824590484 9.8302601486462819 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "hand_l" -p "lowerarm_l";
	rename -uid "B875C633-464D-C6A8-385C-7A8270860526";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 27.251073837280284 -2.1316282072803006e-14 9.9475983006414026e-14 ;
	setAttr ".r" -type "double3" -67.770758746900071 1.4734707800079263 1.8489162697849526 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1.0000000000000011 0.99999999999999956 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.45776606561811412 -0.63486683690404522 0.62241009677540249 0
		 -0.6455090443714524 -0.71872771411568381 -0.25835740089399245 0 0.61136593199422506 -0.28350409584606823 -0.73882144313449338 0
		 47.768600955409156 104.46653696237179 15.698892566810567 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "middle_metacarpal_l" -p "hand_l";
	rename -uid "DE8510F7-4053-2879-CD36-669A4F4DFB78";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.3758335113525533 -0.75357073545451669 -0.18286436796188354 ;
	setAttr ".r" -type "double3" -4.2725003027381687 -0.13075114456698561 -2.3183915821069538 ;
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999967 0.99999999999999978 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.48489773769626732 -0.60591821332048423 0.63066417588408685 0
		 -0.67018644860059928 -0.72073617183479377 -0.17717080662751097 0 0.56189350244433178 -0.33675286097587692 -0.7555615147262349 0
		 49.688582660644784 102.91678718852391 18.129840122146437 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "middle_01_l" -p "middle_metacarpal_l";
	rename -uid "207EA7D7-4B03-D935-4A32-CE9782B87F03";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 6.0982089042663432 5.6843418860808015e-14 1.4210854715202004e-14 ;
	setAttr ".r" -type "double3" 6.3611093629270351e-15 -3.1805546814635148e-15 31.57268201739824 ;
	setAttr ".s" -type "double3" 1.0000000000000009 1 1.0000000000000004 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.062225503872753773 -0.89359104695641389 0.44454811603146327 0
		 -0.8248658548992216 -0.29680389388264872 -0.48114838667242188 0 0.561893502444332 -0.33675286097587709 -0.75556151472623523 0
		 52.645590362322736 99.221771344795741 21.975762015124548 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "middle_02_l" -p "middle_01_l";
	rename -uid "A2BBFF98-4F36-B3B9-E423-CD8A961DC06F";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 5.1690001487731934 -1.4210854715202004e-14 4.2632564145606011e-14 ;
	setAttr ".r" -type "double3" 6.3611093629270335e-15 1.4312496066585827e-14 20.769210477739517 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.23431932551154863 -0.94077026842430223 0.24504235499333737 0
		 -0.79332852312434521 0.039354957418722358 -0.60752040436837751 0 0.561893502444332 -0.33675286097587709 -0.75556151472623523 0
		 52.967234001098525 94.602799090135633 24.273631293028 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "middle_03_l" -p "middle_02_l";
	rename -uid "778B0A9E-4999-B05C-113C-E39A0E95DF50";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 2.4739999771118164 4.2632564145606011e-14 0 ;
	setAttr ".r" -type "double3" 2.544443745170814e-14 5.5659706925611543e-15 9.9999999709533771 ;
	setAttr ".s" -type "double3" 1 0.99999999999999989 0.99999999999999967 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.36851954040065671 -0.91964393761217478 0.13582480022464374 0
		 -0.74058695657817952 0.20212010943431011 -0.6408419626620383 0 0.56189350244433178 -0.33675286097587698 -0.75556151472623501 0
		 52.387527995146066 92.275333467586435 24.879866073672915 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "middle_03_half_l" -p "middle_03_l";
	rename -uid "B8C21E8E-4625-9624-7F57-1A8FAB6AFFA4";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0 7.1054273576010019e-15 0 ;
	setAttr ".r" -type "double3" 6.3611093629270351e-15 6.3611093629270351e-15 3.9756933518293967e-15 ;
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999989 0.99999999999999989 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.36851954040065665 -0.91964393761217456 0.13582480022464372 0
		 -0.74058695657817941 0.20212010943431008 -0.64084196266203819 0 0.56189350244433167 -0.33675286097587692 -0.7555615147262349 0
		 52.387527995146058 92.275333467586435 24.879866073672911 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "middle_03_in_l" -p "middle_03_half_l";
	rename -uid "78893B2D-425F-6C9E-2304-BF8E391D543D";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.026051871478557587 0.8372567892074585 -0.13588717579841614 ;
	setAttr ".r" -type "double3" -99.748820143408281 0.53665761496702713 -0.3571906118550261 ;
	setAttr ".s" -type "double3" 0.9999996316517169 0.99999981507862401 1.0000002528266176 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.36914224526951689 -0.91769124356797482 0.14688787403871706 0
		 -0.42460641518856002 0.30712274781424065 0.85169515679791896 0 -0.82670646148284199 0.25202733199353472 -0.50302997537327632 0
		 51.700713040309701 92.514278742334426 24.442449419764156 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "middle_02_dip_l" -p "middle_03_half_l";
	rename -uid "4396C7BC-443F-BCE4-AEC7-F191CD67B671";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.02307400107383728 -1.2556303739547729 0.20771951973438263 ;
	setAttr ".r" -type "double3" 83.692761282493848 1.0615592269029439 3.2575278329494473 ;
	setAttr ".s" -type "double3" 1.000000009650917 1.0000002839078339 1.0000006056330468 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.42034680997359947 -0.90027821739588176 0.11317115325623811 0
		 0.47191781770340241 -0.32344304472479735 -0.82016994456573322 0 0.77498579989253102 -0.29134842708506886 0.56081575875366696 0
		 53.425644500579018 91.930375311238549 25.530715853513676 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "middle_02_half_l" -p "middle_02_l";
	rename -uid "3DBD8EE9-4D0B-67FB-F5BF-F88EFA53AB4E";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0 7.1054273576010019e-15 0 ;
	setAttr ".r" -type "double3" 1.5902773407317581e-14 1.113194138512231e-14 1.5902773407317588e-15 ;
	setAttr ".s" -type "double3" 0.99999999999999989 1.0000000000000002 0.99999999999999967 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.2343193255115486 -0.94077026842430211 0.24504235499333735 0
		 -0.79332852312434543 0.039354957418722365 -0.60752040436837762 0 0.56189350244433178 -0.33675286097587698 -0.75556151472623501 0
		 52.967234001098518 94.602799090135633 24.273631293027996 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "middle_02_pip_l" -p "middle_02_half_l";
	rename -uid "FD26E7D4-46C8-8D71-37B0-81A251644FAA";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.11467906087636948 -1.0599122047424316 0.078904859721660614 ;
	setAttr ".r" -type "double3" 83.200893699297694 -0.3146726624548587 -7.2633960343092587 ;
	setAttr ".s" -type "double3" 1.0000008389197823 1.00000003147498 1.0000008000115874 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.12904994057980271 -0.9400327633439346 0.315731206117776 0
		 0.46197954368821714 -0.33872281039117308 -0.81965957682704604 0 0.87745215671261356 0.040084336023961963 0.47798803197330908 0
		 53.87930023331203 94.642401504077554 24.829830881771969 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "middle_02_in_l" -p "middle_02_half_l";
	rename -uid "EEBAD2A5-4122-3CFC-97EC-4E881640C5D8";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.22618305683135986 1.0043277740478516 -0.17148947715759277 ;
	setAttr ".r" -type "double3" -97.230233526733414 0.84301989593428528 1.4192550494093088 ;
	setAttr ".s" -type "double3" 1.0000003950449767 1.0000000750726692 1.0000000362585935 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.2621364418865666 -0.93445096271246431 0.24101177193429812 0
		 -0.45457472530466864 0.33986783721491226 0.82331757085974211 0 -0.85126167705102074 0.10626363244219911 -0.51386931229804222 0
		 52.021114247109082 94.48728764388953 23.848476955646401 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "middle_01_half_l" -p "middle_01_l";
	rename -uid "8E3A774F-47B4-8DDE-7F33-91B9B7C2E37C";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0 -1.4210854715202004e-14 0 ;
	setAttr ".r" -type "double3" 3.180554681463516e-15 0 1.5902773407317576e-15 ;
	setAttr ".s" -type "double3" 1.0000000000000004 1.0000000000000002 0.99999999999999989 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.062225503872753801 -0.89359104695641434 0.44454811603146349 0
		 -0.82486585489922182 -0.29680389388264877 -0.48114838667242199 0 0.56189350244433189 -0.33675286097587703 -0.75556151472623512 0
		 52.64559036232275 99.221771344795741 21.975762015124555 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "middle_01_mcp_l" -p "middle_01_half_l";
	rename -uid "795AEB35-41AE-6976-A8FB-97B38F3A3474";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.024000829085707664 -0.95245260000228882 0.17066174745559692 ;
	setAttr ".r" -type "double3" 89.617163355335492 3.8901891006490477 -1.7529459165045518 ;
	setAttr ".s" -type "double3" 0.99999990917698656 0.99999998719095429 1.0000004534925364 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.049106145499795043 -0.8592097379602881 0.50926126008400618 0
		 0.56102154841300189 -0.39811383288644508 -0.72578245546627118 0 0.82634376594620007 0.32134709856870108 0.46248559946079304 0
		 53.528623181168939 99.425545227509744 22.315757121937477 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "middle_01_palm_l" -p "middle_01_half_l";
	rename -uid "CCD3D7F3-4168-0036-21ED-0CACB987CC90";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.7936587929725647 2.2543637752532959 -0.40005671977996826 ;
	setAttr ".r" -type "double3" -93.539048980567102 -5.7582957727176609 -23.317474868331036 ;
	setAttr ".s" -type "double3" 0.99999968144438944 1.0000001289909664 1.0000001069018631 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.4380862537738805 -0.73336396987983576 0.51986256340049875 0
		 -0.47433459035120268 0.30266200986824687 0.8266817175677823 0 -0.76360146089890846 -0.60874687323519339 -0.21526789598815346 0
		 50.610639206436808 97.978181251272588 21.546165504049803 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "middle_metacarpal_slide_l" -p "middle_metacarpal_l";
	rename -uid "4A8503C2-4696-FE0D-BE64-79A6BC514CE4";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.0127959251403809 -1.1746264696121216 -0.25765565037727356 ;
	setAttr ".r" -type "double3" 92.028907608301353 -0.2245845931219061 1.0632912997805128 ;
	setAttr ".s" -type "double3" 0.99999959643127334 1.0000001380230064 1.0000003098924723 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.47457633011258366 -0.62050345813026841 0.62430117588225009 0
		 0.5837281565351472 -0.30899940586604141 -0.75085356927202684 0 0.65881630781981915 0.72075992063022132 0.21556165973757696 0
		 51.791924295172436 102.02464132691883 20.432686793966063 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "pinky_metacarpal_l" -p "hand_l";
	rename -uid "3D298DE0-4F10-C0C1-4235-C89E8502A82C";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.3143784999847554 -0.30591726303099165 2.3911108970642037 ;
	setAttr ".r" -type "double3" -27.769049129171513 -19.527703069996932 11.850627289629655 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1 0.99999999999999944 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.50165929984922653 -0.81946977563034828 0.27714118009262256 0
		 -0.86150484141863282 -0.50229885137241914 0.074197520997708155 0 0.078405070544199928 -0.27598034484052558 -0.95796006919634324 0
		 50.945127063517511 101.90432945001062 16.074227195038095 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "pinky_01_l" -p "pinky_metacarpal_l";
	rename -uid "249355A0-4F52-97C0-FFB2-98AD070755E5";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 4.9575676918029927 -0.14312039315700531 -0.19884027540683746 ;
	setAttr ".r" -type "double3" 10.491640062438089 0.60504264270137542 14.833680882858816 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1 1.0000000000000002 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.2635405017513856 -0.91778928814692995 0.29700038131184431 0
		 -0.93037057822145863 -0.32317414573818048 -0.17311573789308446 0 0.25486661436229252 -0.23069740806768885 -0.93905362721963437 0
		 53.539845826532741 97.968517782802252 17.628035221144721 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "pinky_02_l" -p "pinky_01_l";
	rename -uid "13AC3794-4743-9C35-CF24-87A3820F1610";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.8159999847411825 1.8474111129762605e-13 6.3948846218409017e-14 ;
	setAttr ".r" -type "double3" -3.1805546814635168e-15 0 21.28699904924385 ;
	setAttr ".s" -type "double3" 1.0000000000000004 1 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.092201469831925953 -0.9724969364063768 0.21388921815053269 0
		 -0.96257046383334244 0.032068903802027982 -0.26912764176985227 0 0.25486661436229252 -0.23069740806768885 -0.93905362721963437 0
		 54.545516377194559 94.466233873237869 18.761388671698754 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "pinky_03_l" -p "pinky_02_l";
	rename -uid "7903E486-4C8B-2F88-9AB3-6292E9440953";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 2.0399999618530416 7.1054273576010019e-15 1.7763568394002505e-14 ;
	setAttr ".r" -type "double3" 0 -3.1805546814635168e-15 4.9170000470223698 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.17436652109979212 -0.96616935149144467 0.19003447202589094 0
		 -0.9511252941663676 0.11530607160706441 -0.28647021598673916 0 0.25486661436229252 -0.23069740806768885 -0.93905362721963437 0
		 54.357425382254632 92.482340160066656 19.197722668566598 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "pinky_03_half_l" -p "pinky_03_l";
	rename -uid "D11C5B8E-4D31-1D3D-8500-E18FC8155F78";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -1.4210854715202004e-14 -7.1054273576010019e-15 0 ;
	setAttr ".r" -type "double3" 0 -3.1805546814635176e-15 1.9878466759146984e-15 ;
	setAttr ".s" -type "double3" 0.99999999999999978 1 0.99999999999999978 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.17436652109979209 -0.96616935149144445 0.19003447202589088 0
		 -0.9511252941663676 0.11530607160706441 -0.28647021598673916 0 0.25486661436229247 -0.23069740806768879 -0.93905362721963415 0
		 54.35742538225464 92.48234016006667 19.197722668566598 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "pinky_03_in_l" -p "pinky_03_half_l";
	rename -uid "2E5CA3DA-4BF6-4B7E-6CF4-4E8FC28A5E2F";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.054713461548089981 0.71343755722045898 -0.014652246609330177 ;
	setAttr ".r" -type "double3" -89.43591749818016 -2.4155558118962621 0.87116068341374642 ;
	setAttr ".s" -type "double3" 0.99999946480614721 1.0000001770959435 0.9999997508001981 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.17789760385095682 -0.97317036132114421 0.14591374165151216 0
		 -0.27192170091283446 0.19112045659045013 0.94314999540754163 0 -0.94573282572668149 0.12810702538923616 -0.29862604372259349 0
		 53.68466270323534 92.620846547103611 18.99670585900401 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "pinky_02_dip_l" -p "pinky_03_half_l";
	rename -uid "F7E51548-463C-C459-0049-0D93F16D3072";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.0004720540891867131 -0.8191680908203125 0.026693591848015785 ;
	setAttr ".r" -type "double3" 89.361317635055599 1.9538223988972534 -1.5463526956946729 ;
	setAttr ".s" -type "double3" 1.0000001428084215 0.99999988469054224 1.0000003883697175 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.15723930599714797 -0.96050053131002677 0.22959707232357487 0
		 0.2389846275920475 -0.26258736833974272 -0.9348443673383261 0 0.95820814830978351 -0.092124141955044814 0.27083401507449179 0
		 55.143277868557981 92.381270878883754 19.407412920774544 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "pinky_02_half_l" -p "pinky_02_l";
	rename -uid "0A61CB6A-4575-F8EB-CD4F-7885945921E8";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0 0 -7.1054273576010019e-15 ;
	setAttr ".r" -type "double3" -3.1805546814635176e-15 1.5902773407317592e-15 1.9878466759146988e-15 ;
	setAttr ".s" -type "double3" 0.99999999999999967 0.99999999999999978 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.092201469831925925 -0.97249693640637647 0.21388921815053261 0
		 -0.96257046383334222 0.032068903802027975 -0.26912764176985221 0 0.25486661436229252 -0.23069740806768885 -0.93905362721963437 0
		 54.545516377194559 94.466233873237869 18.761388671698761 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "pinky_02_in_l" -p "pinky_02_half_l";
	rename -uid "4A5407B2-4354-65EB-70B4-2D8B1E27CAB3";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.20186616480350494 0.80776137113571167 0.1402687132358551 ;
	setAttr ".r" -type "double3" -82.274978439353916 -1.0792660191476595 -0.93199918132025528 ;
	setAttr ".s" -type "double3" 0.99999988946596841 0.999999454827179 1.0000007217093581 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.071718195044101957 -0.9770625300989576 0.20051207372173449 0
		 -0.38350921376530089 0.21258818243597916 0.89873569935790465 0 -0.9207487418671354 -0.012442542702371377 -0.3899594605858735 0
		 53.785126594452962 94.263464039531797 18.455454910983534 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "pinky_02_pip_l" -p "pinky_02_half_l";
	rename -uid "0E5BD43D-49EC-7333-A9A9-2798DAA98720";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.18117344379425049 -0.95169156789779663 0.05974341556429863 ;
	setAttr ".r" -type "double3" 88.669007981002508 1.7075834170052002 -9.0449386012953781 ;
	setAttr ".s" -type "double3" 0.9999998587022888 1.0000002928037157 1.0000005095807429 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.05264842274327395 -0.95814247975630296 0.28140868763008581 0
		 0.23406288399962968 -0.26210953501069501 -0.93622312703637545 0 0.97079539642369539 0.11515804121865879 0.21046601385256497 0
		 55.493517630999875 94.59812213582606 18.922661861728411 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "pinky_01_half_l" -p "pinky_01_l";
	rename -uid "3BD3E041-49A0-51A0-E0FC-64A48B4EA688";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -2.8421709430404007e-14 1.4210854715202004e-14 7.1054273576010019e-15 ;
	setAttr ".r" -type "double3" 4.7708320221952728e-15 -3.180554681463516e-15 -3.975693351829395e-16 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1.0000000000000004 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.26354050175138566 -0.91778928814693017 0.29700038131184436 0
		 -0.93037057822145908 -0.32317414573818065 -0.17311573789308454 0 0.25486661436229252 -0.23069740806768885 -0.93905362721963437 0
		 53.539845826532719 97.968517782802266 17.628035221144703 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "pinky_01_mcp_l" -p "pinky_01_half_l";
	rename -uid "A34021D9-4B71-1F63-CBF5-BCB3BB3434F4";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.31624341011047363 -1.1258573532104492 -0.041761618107557297 ;
	setAttr ".r" -type "double3" 94.005162965626226 10.135891599218306 5.9631999344869611 ;
	setAttr ".s" -type "double3" 1.0000001409490069 0.99999954102064292 0.99999961403560966 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.11802396986698474 -0.89102833901825695 0.43833676950632239 0
		 0.3458666018379053 -0.37689501192114344 -0.85925870712117702 0 0.93083073732666188 0.25301915549836701 0.26369428031371273 0
		 54.493323794040556 98.632244882449683 17.768230833180379 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "pinky_01_palm_l" -p "pinky_01_half_l";
	rename -uid "8A869234-4014-52C5-3AB8-D996F1B20312";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.66327989101409912 1.2714208364486694 0.66612738370895386 ;
	setAttr ".r" -type "double3" -69.849750343532108 8.6164713585157777 -8.9534617410842223 ;
	setAttr ".s" -type "double3" 0.99999965600226426 1.0000004190616893 0.99999977234468207 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.36236823444932253 -0.8120816677853453 0.45739691681700484 0
		 -0.59600987026935226 0.17539552988792562 0.78358757057548922 0 -0.71656225884588176 -0.55656015305813611 -0.4204507936905455 0
		 52.701528034062534 96.795202400228675 16.979397309555697 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "pinky_metacarpal_slide_l" -p "pinky_metacarpal_l";
	rename -uid "5BEBEC7C-45FE-5FE1-CB61-5EB638552FB1";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 2.1307656764984131 -0.93637555837631226 -0.042818330228328705 ;
	setAttr ".r" -type "double3" 96.198585107576093 3.6707817538012106 3.3058687120470172 ;
	setAttr ".s" -type "double3" 0.99999966214935876 1.0000002112316997 1.0000006635977112 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.44519923230890202 -0.82766448028655204 0.34171402652274718 0
		 0.20249137709915582 -0.27867645605497177 -0.93879555681978566 0 0.8722360797812867 0.48714558994620222 0.043528410487898024 0
		 52.8173803836576 100.64038876413716 16.636291614557756 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ring_metacarpal_l" -p "hand_l";
	rename -uid "C8FF31B2-4477-D766-C96A-1EB66BC8D30D";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.3743038177490234 -0.54251688718794355 1.0917565822601283 ;
	setAttr ".r" -type "double3" -13.299834889366425 -11.809318654920906 -1.5945633604277318 ;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999989 0.99999999999999967 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.59060503118117402 -0.65963271076520424 0.46483371653961758 0
		 -0.73083333884862711 -0.68147046384688714 -0.038479055753444874 0 0.34215249227625494 -0.31699005314497924 -0.88456146097164412 0
		 50.330905076088669 102.40470783030432 17.132643411823313 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ring_01_l" -p "ring_metacarpal_l";
	rename -uid "A93A6676-44FD-58F8-FEC2-438DC08840CB";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 5.6455168724060023 -0.041624534875168706 -0.020689174532893873 ;
	setAttr ".r" -type "double3" 6.3958444445851228 -0.11693801365857265 29.414482479749061 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1 1.0000000000000004 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.15623819408419617 -0.90993079452509829 0.38420772491483429 0
		 -0.88283473502988641 -0.30308700145347278 -0.35880510054158071 0 0.44293617749515529 -0.28313286408480798 -0.85067227763758335 0
		 53.688517489721136 98.715664385711946 19.776772520660199 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ring_02_l" -p "ring_01_l";
	rename -uid "2347115B-4D3E-358E-7D67-55BC711F9B34";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 4.9770002365112447 -7.1054273576010019e-14 -9.5923269327613525e-14 ;
	setAttr ".r" -type "double3" -3.1805546814635176e-15 7.9513867036587888e-15 18.963999541971795 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1 1.0000000000000002 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.13914028536722992 -0.95903783110600926 0.2467517365600666 0
		 -0.88569042201770853 0.0090675124822772735 -0.4641877384889419 0 0.4429361774951554 -0.28313286408480803 -0.85067227763758357 0
		 54.46611501863029 94.186938606151713 21.688974458430884 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ring_03_l" -p "ring_02_l";
	rename -uid "18745338-4C24-54AF-2153-BDABBF3A873F";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 2.265000104904189 3.5527136788005009e-14 1.5987211554602254e-13 ;
	setAttr ".r" -type "double3" 0 2.2263882770244614e-14 9.1679997480249913 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1.0000000000000002 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.27847973581337387 -0.94534178719106776 0.16964062641865238 0
		 -0.85220688767886321 0.16175502052651367 -0.49757284283527181 0 0.4429361774951554 -0.28313286408480803 -0.85067227763758357 0
		 54.150962257677158 92.014717818089466 22.247867167624573 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ring_03_half_l" -p "ring_03_l";
	rename -uid "64DD683D-4CA5-CECD-00F2-1BB7EC6BAB6F";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0 7.1054273576010019e-15 -3.5527136788005009e-15 ;
	setAttr ".r" -type "double3" 0 2.3854160110976384e-14 -6.3611093629270367e-15 ;
	setAttr ".s" -type "double3" 0.99999999999999967 0.99999999999999944 0.99999999999999956 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.27847973581337376 -0.94534178719106743 0.16964062641865232 0
		 -0.85220688767886277 0.16175502052651358 -0.49757284283527153 0 0.44293617749515518 -0.28313286408480792 -0.85067227763758324 0
		 54.150962257677151 92.014717818089466 22.247867167624573 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ring_02_dip_l" -p "ring_03_half_l";
	rename -uid "D2D1A3C5-438B-7409-1F5A-B69E991DCF2F";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.29134967923164368 -0.83934855461120605 0.10798317939043045 ;
	setAttr ".r" -type "double3" 92.778130872960148 -3.7804741469281482 -3.9645274771250278 ;
	setAttr ".s" -type "double3" 0.99999975306999345 0.99999963989934137 1.0000007688403454 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.18921188909242104 -0.97085450598241141 0.14710504879090128 0
		 0.49800778004231816 -0.22399371411110489 -0.83774360448459817 0 0.84627892388465631 -0.085251708493507716 0.52587609459724316 0
		 54.99522551549483 92.123800415018025 22.524221174821811 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ring_03_in_l" -p "ring_03_half_l";
	rename -uid "769429C0-435C-F716-2C52-8B864CDBF40E";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.28514593839645386 0.95045852661132812 0.12603393197059631 ;
	setAttr ".r" -type "double3" -87.28607326969879 -2.7299852853810953 -7.0739574414905597 ;
	setAttr ".s" -type "double3" 0.99999919712436802 1.0000000820379971 1.0000006702841624 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.15011896080547071 -0.97046335022885422 0.18884802810369777 0
		 -0.49176030572136253 0.23900192046762228 0.83728731496758069 0 -0.85769288733539528 0.032824783246628145 -0.51311478753575157 0
		 53.476207308500513 92.402335279454348 21.619358908962194 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ring_02_half_l" -p "ring_02_l";
	rename -uid "ED4C6BCF-437E-ACFA-2BDB-A99E03929EA5";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".r" -type "double3" -6.3611093629270327e-15 7.9513867036587919e-15 5.5659706925611536e-15 ;
	setAttr ".s" -type "double3" 1 1 0.99999999999999989 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.13914028536722992 -0.95903783110600926 0.2467517365600666 0
		 -0.88569042201770853 0.0090675124822772735 -0.4641877384889419 0 0.44293617749515535 -0.28313286408480798 -0.85067227763758346 0
		 54.46611501863029 94.186938606151713 21.688974458430884 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ring_02_in_l" -p "ring_02_half_l";
	rename -uid "6857BF96-45CA-1616-D91C-A3B2FFB01752";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.32797184586524963 0.9215092658996582 -0.085949592292308807 ;
	setAttr ".r" -type "double3" -99.350688202218748 -5.9543712712464218 -6.8564105940228535 ;
	setAttr ".s" -type "double3" 1.0000000264064073 0.9999999396013004 1.0000000435020089 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.013713338297376768 -0.97748992037957494 0.21053610788149918 0
		 -0.29243617698742624 0.19742893322285923 0.93568305420054887 0 -0.95618674743397081 -0.07439971853360694 -0.28314602755077489 0
		 53.566238807929061 93.905092149432988 21.415263714243697 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ring_02_pip_l" -p "ring_02_half_l";
	rename -uid "D8600C5B-4A99-032C-E608-F9BC8234F3A2";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.024140262976288795 -1.0388995409011841 -0.060721941292285919 ;
	setAttr ".r" -type "double3" 90.07841241362172 -0.81413772620507707 -9.4614725502168664 ;
	setAttr ".s" -type "double3" 0.99999932683657933 0.99999993039625046 1.0000002070983376 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.01463896767299493 -0.9514087024232033 0.30758061585945018 0
		 0.44399935527768819 -0.26943781475877454 -0.8545570181582498 0 0.89590768378349905 0.14907556930276478 0.41848095652187284 0
		 55.356003563799611 94.171559323300528 22.228830010751107 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ring_01_half_l" -p "ring_01_l";
	rename -uid "5911B54C-4DC2-9E3B-DDD9-A6AD81B25C42";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 1.4210854715202004e-14 1.4210854715202004e-14 -3.5527136788005009e-15 ;
	setAttr ".r" -type "double3" 3.1805546814635168e-15 -3.180554681463516e-15 -2.2263882770244611e-14 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1 1.0000000000000002 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.1562381940841962 -0.90993079452509851 0.3842077249148344 0
		 -0.88283473502988641 -0.30308700145347278 -0.35880510054158071 0 0.4429361774951554 -0.28313286408480803 -0.85067227763758357 0
		 53.688517489721121 98.715664385711932 19.776772520660202 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ring_01_mcp_l" -p "ring_01_half_l";
	rename -uid "974430DA-4259-6CF9-B365-11B58A2DF7BF";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.2205377072095871 -0.85365182161331177 0.17308798432350159 ;
	setAttr ".r" -type "double3" 85.656452235688818 -1.4814330716775517 3.8303522491976842 ;
	setAttr ".s" -type "double3" 0.99999972456906949 0.99999941808954806 1.0000007527339339 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.10833245671215519 -0.93515452030884816 0.33726777359666754 0
		 0.37151381887670859 -0.27659852922549338 -0.88626721263588071 0 0.92208604485667645 0.22131149932910052 0.31745874001783625 0
		 54.55327431271138 98.724714208725857 20.020558289230429 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ring_01_palm_l" -p "ring_01_half_l";
	rename -uid "DD7F884A-459A-C192-FEC4-7CB09319523D";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.84601008892059326 2.2463278770446777 -0.36374911665916443 ;
	setAttr ".r" -type "double3" -80.278357730857863 -2.1696557192247679 -14.669045486417259 ;
	setAttr ".s" -type "double3" 0.99999957936798312 0.99999988361196257 1.000000599607004 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.39121065820679135 -0.81366162573556788 0.43000946320622524 0
		 -0.55981691161623592 0.16046187731487019 0.81293098023201593 0 -0.73045169896625339 -0.55875446860616307 -0.39272758816300013 0
		 51.676442658769851 97.368010301997373 19.605253521964119 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ring_metacarpal_slide_l" -p "ring_metacarpal_l";
	rename -uid "E7CD503A-4EF0-CE3D-096F-CA886B28C885";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 2.9306397438049316 -1.0530205965042114 0.10622538626194 ;
	setAttr ".r" -type "double3" 92.513067514950009 1.1938875894467003 -3.1638727139476512 ;
	setAttr ".s" -type "double3" 0.99999993702015921 1.0000004725531628 1.0000006823909877 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.62277509568755329 -0.61427601664558773 0.4845781976169703 0
		 0.38543106783230069 -0.29811209329585853 -0.8732542681756339 0 0.68087795998624501 0.73061270190234273 0.051104287553680822 0
		 52.867683492431446 101.15549203532557 18.441459931153144 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thumb_01_l" -p "hand_l";
	rename -uid "606B6B88-45B4-5626-6A6F-EC9E8331ACDA";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 1.992446541786201 1.3566048145294474 -2.5815360546112114 ;
	setAttr ".r" -type "double3" 73.564463907750024 39.90417842702314 20.508675504416569 ;
	setAttr ".s" -type "double3" 1.0000000000000004 1.0000000000000004 0.99999999999999867 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.23677732947120186 -0.46744570505554739 0.85172237793403616 0
		 0.35804510680805463 -0.85693276787306882 -0.37076937958279521 0 0.90318336883453154 0.21716524623089306 0.37026889970693044 0
		 46.226711496376346 102.95844529643908 18.495816711153008 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thumb_02_l" -p "thumb_01_l";
	rename -uid "66177CE8-4572-EF09-E4E1-C79A898DEC70";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 4.3779997825622416 9.9475983006414026e-14 -7.1054273576010019e-14 ;
	setAttr ".r" -type "double3" 3.5306280002014567 -1.9322904957701326 23.246005781061328 ;
	setAttr ".s" -type "double3" 1 1.0000000000000004 1.0000000000000002 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.045744985004836883 -0.75995290887963518 0.64836638764844179 0
		 0.47737462531297947 -0.58677024939719435 -0.65407502744688883 0 0.87750832671502266 0.27959300904660811 0.38962403139188362 0
		 45.190100399435728 100.91196810134613 22.22465709655155 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thumb_03_l" -p "thumb_02_l";
	rename -uid "A6E75631-4332-7C8D-5005-1D8B9C7A50C0";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.0859999656677246 4.2632564145606011e-14 7.1054273576010019e-14 ;
	setAttr ".r" -type "double3" -3.1805546814635176e-15 -3.1805546814635164e-15 9.9999999709533807 ;
	setAttr ".s" -type "double3" 1 0.99999999999999978 0.99999999999999989 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.037845217613482196 -0.8502991008797891 0.5249373091587336 0
		 0.47806576540219692 -0.44589145353469928 -0.75672579949088947 0 0.87750832671502255 0.27959300904660805 0.38962403139188356 0
		 45.048931377281413 98.566753450634479 24.225515746574747 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thumb_03_half_l" -p "thumb_03_l";
	rename -uid "FE96AE36-4161-B4D5-10FE-C79DA915C22B";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -1.4210854715202004e-14 0 0 ;
	setAttr ".r" -type "double3" 0 1.590277340731758e-15 3.180554681463516e-15 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1 1.0000000000000002 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.037845217613482203 -0.85029910087978933 0.52493730915873371 0
		 0.47806576540219692 -0.44589145353469928 -0.75672579949088947 0 0.87750832671502277 0.27959300904660811 0.38962403139188367 0
		 45.048931377281413 98.566753450634494 24.225515746574739 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thumb_03_pip_l" -p "thumb_03_half_l";
	rename -uid "A549FFF6-4D1E-EAEA-9454-6DB8B467223A";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.032609831541776657 -1.2505120038986206 0.23255948722362518 ;
	setAttr ".r" -type "double3" 82.120382912043809 3.0525945264518364 -0.62170122402677819 ;
	setAttr ".s" -type "double3" 0.99999973433928968 1.0000001462562786 0.99999964709905353 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.014120225705273895 -0.8591001468137438 0.51161218285854726 0
		 0.93530401715706157 0.16957547965274963 0.31056536301233117 0 -0.35356354770771381 0.4828980701210297 0.80112518734836502 0
		 44.656411411659327 99.161639962090817 25.279539324670036 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thumb_03_in_l" -p "thumb_03_half_l";
	rename -uid "D59DAF0F-407D-34B5-7985-A2868A5C511A";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.025126185268163681 1.0055598020553589 -0.1642291396856308 ;
	setAttr ".r" -type "double3" -94.025289722299618 2.8673270776660242 -6.294270167061021 ;
	setAttr ".s" -type "double3" 1.0000002949494462 1.0000006879354686 1.0000000746940501 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.058673067910114528 -0.8092776826298006 0.58448925858251333 0
		 -0.90715773018423851 -0.20116409165590354 -0.36959333958642432 0 0.41668151373489343 -0.5519086230070176 -0.72233893523068715 0
		 45.386493562094572 98.05110083680006 23.413784754036254 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thumb_02_half_l" -p "thumb_02_l";
	rename -uid "AC282F16-4B28-A34C-08F1-7C9FFE45F671";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -1.4210854715202004e-14 -1.4210854715202004e-14 -1.4210854715202004e-14 ;
	setAttr ".r" -type "double3" 3.1805546814635176e-15 -6.3611093629270335e-15 9.5416640443905503e-15 ;
	setAttr ".s" -type "double3" 1 0.99999999999999978 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.045744985004836883 -0.75995290887963518 0.64836638764844179 0
		 0.47737462531297936 -0.58677024939719424 -0.65407502744688872 0 0.87750832671502266 0.27959300904660811 0.38962403139188362 0
		 45.190100399435707 100.91196810134615 22.224657096551542 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thumb_02_in_l" -p "thumb_02_half_l";
	rename -uid "4C5DF660-4F66-16F5-2623-56B97EE801F2";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.9717247486114502 1.4014512300491333 -0.14114634692668915 ;
	setAttr ".r" -type "double3" -112.83617331817678 0.26369242098956114 -9.2414022122600912 ;
	setAttr ".s" -type "double3" 0.99999950663216208 1.0000010766839063 1.000000076818832 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.12585214584864812 -0.65713653005484152 0.74319030639355199 0
		 -0.98821566171077135 0.01723995075769702 -0.15210109603939567 0 0.08713857804764541 -0.75357416804942068 -0.65156196566568347 0
		 45.690809026507189 99.311709632381437 21.883042501131662 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thumb_02_mcp_l" -p "thumb_02_half_l";
	rename -uid "9D6A2880-4863-8FC0-D447-A48F1517C533";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.667408287525177 -1.0775562524795532 -0.12794335186481476 ;
	setAttr ".r" -type "double3" 91.627876362550893 -7.1698226539494856 -7.2481041780293625 ;
	setAttr ".s" -type "double3" 1.0000002152704877 0.99999946225935088 1.0000002346373011 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.0047402423986207254 -0.63963759204413728 0.76866228702012129 0
		 0.87018162058387694 0.38137236618604048 0.31199036848381795 0 -0.49270759772786132 0.66739725644021275 0.55840898498499802 0
		 44.593961612650361 102.01567285513282 22.446884826954982 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thumb_01_side_out_l" -p "thumb_01_l";
	rename -uid "39E1BE17-4318-6C66-E33E-22A9728F4FE5";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.64729577302932739 -0.96654504537582397 -1.6289659738540649 ;
	setAttr ".r" -type "double3" 127.64955431758035 -8.8502974786444515 -0.6570486370052484 ;
	setAttr ".s" -type "double3" 0.99999985938807279 0.99999929097918383 1.0000013629716229 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.099042013421681951 -0.41872833893239814 0.90269428741321978 0
		 0.51890080029296648 0.75231680439983428 0.40590635278572607 0 -0.84907845319282083 0.50861169595403433 0.14276781502688676 0
		 44.256124831871745 103.13037899163005 18.802342874198043 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thumb_01_side_inn_l" -p "thumb_01_l";
	rename -uid "759D6E8D-49E7-12FA-FC18-FFAA908B628A";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 4.4936628341674805 1.3014988899230957 1.6121578216552734 ;
	setAttr ".r" -type "double3" -69.640100966030118 65.813006876652892 -58.179335291155311 ;
	setAttr ".s" -type "double3" 1.0000005297746932 0.99999994925870539 1.0000000413519912 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.99969540096692733 -0.00075249561627221961 -0.024690050335867852 0
		 0.015708871304969896 -0.79074096255650339 -0.61194922993247758 0 -0.01906293671175488 -0.61215041568516271 0.79051157848850739 0
		 47.084783452466809 100.09270950881705 22.437545872737672 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "index_metacarpal_l" -p "hand_l";
	rename -uid "626F63C6-4761-C351-9E1E-CA8197537C58";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.4445061683654821 -0.3846808075904562 -2.3793244361877459 ;
	setAttr ".r" -type "double3" 3.2877464546581483 7.3255016683865124 -0.60616237917610527 ;
	setAttr ".s" -type "double3" 1 0.99999999999999956 0.99999999999999989 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.38282471691666847 -0.58595958989602792 0.71421046976822766 0
		 -0.60140250132809681 -0.74492304281921029 -0.28879870441758848 0 0.70125620675611955 -0.31896868072876305 -0.63757251603262366 0
		 48.139056031148343 103.23076320707465 19.700069031658664 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "index_01_l" -p "index_metacarpal_l";
	rename -uid "208E3AA5-4374-D092-4A49-C3B4522A6746";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 5.8770980834960902 0.043181736022219752 0.24087569117545549 ;
	setAttr ".r" -type "double3" 1.2722218725854073e-14 1.2722218725854067e-14 23.372999646513961 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.11282515358796361 -0.8333991415651697 0.54103267512812159 0
		 -0.70392486616390482 -0.45133673853630707 -0.54843863033482487 0 0.70125620675611955 -0.31896868072876305 -0.63757251603262366 0
		 50.531900410692231 99.678022352664797 23.731507464854804 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "index_02_l" -p "index_01_l";
	rename -uid "2B65A61B-4B46-E8EF-7CE2-00A7B3C768E2";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 4.0799999237060547 0 -9.0594198809412774e-14 ;
	setAttr ".r" -type "double3" 3.1805546814635195e-15 9.5416640443905503e-15 14.892568419110976 ;
	setAttr ".s" -type "double3" 1.0000000000000002 0.99999999999999967 0.99999999999999989 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.071878640933651761 -0.92140168606419925 0.38190626323167681 0
		 -0.70927652820571307 -0.22198629154117516 -0.66906568653925691 0 0.70125620675611944 -0.318968680728763 -0.63757251603262355 0
		 50.992227028723185 96.277753918662242 25.93892073810008 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "index_03_l" -p "index_02_l";
	rename -uid "4A33D3C2-437B-EDBA-5C1A-82B2AFB880E4";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 2.5950000286102437 7.1054273576010019e-14 -2.1316282072803006e-14 ;
	setAttr ".r" -type "double3" -3.1805546814635187e-15 1.7493050748049344e-14 12.516400997546974 ;
	setAttr ".s" -type "double3" 1.0000000000000002 0.99999999999999933 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.22388412434001692 -0.94761232662415895 0.22783058903152797 0
		 -0.67684239772233667 -0.017025250192035518 -0.73593104942064802 0 0.70125620675611944 -0.318968680728763 -0.63757251603262355 0
		 50.80570195344383 93.886716516964114 26.929967502112678 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "index_03_half_l" -p "index_03_l";
	rename -uid "7FB459C7-45C9-EC76-EC4B-07988EBB0306";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0 -7.1054273576010019e-15 -3.5527136788005009e-15 ;
	setAttr ".r" -type "double3" 0 1.5902773407317584e-14 0 ;
	setAttr ".s" -type "double3" 1 1.0000000000000002 1.0000000000000002 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.22388412434001692 -0.94761232662415895 0.22783058903152797 0
		 -0.67684239772233679 -0.017025250192035522 -0.73593104942064813 0 0.70125620675611955 -0.31896868072876305 -0.63757251603262366 0
		 50.80570195344383 93.886716516964114 26.929967502112685 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "index_02_dip_l" -p "index_03_half_l";
	rename -uid "718890D1-4DBC-835E-CF22-A0B93945361C";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.063993111252784729 -0.85745382308959961 0.10691250860691071 ;
	setAttr ".r" -type "double3" 77.961227675211532 -1.4327170144646086 7.2342916766695877 ;
	setAttr ".s" -type "double3" 0.99999886471819233 0.99999983790507996 1.0000003427745672 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.28970469162129681 -0.9498923522395526 0.11736030098416259 0
		 0.55896673955027187 -0.2674495590263819 -0.78487361610855388 0 0.77693468045137792 -0.16178132946840193 0.60844062101128937 0
		 51.475363156917062 93.927853802048759 27.47825032863021 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "index_03_in_l" -p "index_03_half_l";
	rename -uid "EF6E5C79-4AF1-E8D5-0A90-589D919771F4";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.010526166297495365 0.81960934400558472 -0.13341586291790009 ;
	setAttr ".r" -type "double3" -98.671622197914687 -0.93254501159668901 -1.4499526766296431 ;
	setAttr ".s" -type "double3" 0.99999960537877297 0.99999938826991797 1.0000002495356564 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.19524520828128109 -0.95194361545891881 0.23597006672013271 0
		 -0.59360334296737716 0.30622728093643048 0.74421683679452211 0 -0.78071391870567275 0.0052321574320729827 -0.62486710646281673 0
		 50.155040256376388 93.9053432196703 26.414252007530717 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "index_02_half_l" -p "index_02_l";
	rename -uid "C035E15E-41B2-B8DB-00F2-088939DEACCA";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".r" -type "double3" 3.1805546814635168e-15 9.5416640443905503e-15 3.1805546814635168e-15 ;
	setAttr ".s" -type "double3" 1 0.99999999999999978 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.071878640933651761 -0.92140168606419925 0.38190626323167681 0
		 -0.70927652820571296 -0.22198629154117511 -0.6690656865392568 0 0.70125620675611944 -0.318968680728763 -0.63757251603262355 0
		 50.992227028723185 96.277753918662242 25.93892073810008 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "index_02_in_l" -p "index_02_half_l";
	rename -uid "0C450B1E-483B-2507-8A20-DBA287EF1861";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.26480457186698914 0.85484915971755981 -0.19481898844242096 ;
	setAttr ".r" -type "double3" -92.660893875802586 -2.7325319080508685 5.7575709125695163 ;
	setAttr ".s" -type "double3" 0.99999996566862637 0.99999944896817794 1.0000004852974091 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.10907668929404084 -0.95316167873788249 0.28210817318094028 0
		 -0.67407046615963984 0.27950638950959539 0.68374270219966138 0 -0.73056916098158431 -0.11558052126606826 -0.67298648925634641 0
		 50.230250767001131 95.906138900598094 25.592312255326696 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "index_02_pip_l" -p "index_02_half_l";
	rename -uid "C3194092-4540-AC7E-5E83-71A684FADDFE";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.069226585328578949 -1.0913615226745605 0.043683923780918121 ;
	setAttr ".r" -type "double3" 88.769463602343237 -1.233316819562952 -1.4875209898101267 ;
	setAttr ".s" -type "double3" 0.99999996967203331 1.0000000889709162 1.0000000579795725 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.038336086855823175 -0.92198191928030504 0.38533053902961867 0
		 0.68681530172820593 -0.30440375709326423 -0.66001763000797009 0 0.72582038459548481 0.23934841707958132 0.64490093852180874 0
		 51.791961850360032 96.44230191983182 26.667699681854813 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "index_01_half_l" -p "index_01_l";
	rename -uid "F62A1AE3-4016-E93B-9DD8-D9988EB0906E";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0 -1.4210854715202004e-14 3.5527136788005009e-15 ;
	setAttr ".r" -type "double3" 1.9083328088781097e-14 9.5416640443905519e-15 -2.2263882770244614e-14 ;
	setAttr ".s" -type "double3" 1 1.0000000000000002 0.99999999999999989 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.11282515358796361 -0.8333991415651697 0.54103267512812159 0
		 -0.70392486616390493 -0.45133673853630718 -0.54843863033482498 0 0.70125620675611944 -0.318968680728763 -0.63757251603262355 0
		 50.531900410692245 99.678022352664797 23.731507464854811 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "index_01_mcp_l" -p "index_01_half_l";
	rename -uid "DBF6B846-4EA9-3297-F8FE-D3958CCEF139";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.29782053828239441 -1.2285306453704834 0.24912306666374207 ;
	setAttr ".r" -type "double3" 91.579165720083665 2.5197699031459986 -0.63703357183922182 ;
	setAttr ".s" -type "double3" 1.0000000313653405 0.99999985475846309 1.0000005936606244 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.089697740730253675 -0.81350557186130035 0.57459817489197607 0
		 0.72497709962911017 -0.34224955129862039 -0.59772331321958849 0 0.68290769645137495 0.47018528173616764 0.55907429406811404 0
		 51.537791129583624 100.40124429237041 24.085316466376572 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "index_01_palm_l" -p "index_01_half_l";
	rename -uid "76AE2E8E-408C-FBD2-59F4-27AB26A215EB";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.50059968233108521 1.8029537200927734 -0.63873136043548584 ;
	setAttr ".r" -type "double3" -95.419720693586257 3.0059028289440355 -20.743098961040968 ;
	setAttr ".s" -type "double3" 1.0000005583202496 0.99999973982171531 0.99999956766612874 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.31756549562574915 -0.60194432486571636 0.73267748866110338 0
		 -0.65728175791246413 0.41719270917549145 0.62763876056997303 0 -0.68347079717825032 -0.68089146442951576 -0.26316082231973947 0
		 48.871322359666152 98.650819054761897 23.42077634189172 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "index_metacarpal_slide_l" -p "index_metacarpal_l";
	rename -uid "5D262E3F-4A57-39E8-1C67-DAAC781FE7CA";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 2.7877869606018066 -1.1705151796340942 -0.049520816653966904 ;
	setAttr ".r" -type "double3" 86.264255769266725 -2.3790454569159678 5.9557906123471591 ;
	setAttr ".s" -type "double3" 0.99999957714433663 0.99999945615395336 0.99999972901885237 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.34719093795467415 -0.67276197024976847 0.65333677248158639 0
		 0.64441481302282455 -0.33498606028917399 -0.6873956651571913 0 0.68131284749128274 0.65967789876301064 0.31723387549995008 0
		 49.875513761996935 102.48497202175875 22.060752045453327 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "weapon_l" -p "hand_l";
	rename -uid "D74A120E-4B8C-C9A2-5182-F79EAB30C19A";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 1.1633778810501099 1.317058801651001 0.5195159912109375 ;
	setAttr ".r" -type "double3" -11.617611580307567 -15.808370734790147 8.5170863439819264 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.51015708868982967 -0.78377147370740274 0.35417795225288085 0
		 -0.79058848355508882 -0.58949101850343322 -0.16574133091613227 0 0.33868804899137339 -0.19545489532449986 -0.92037372266058626 0
		 47.768596880562434 102.63405535367298 15.698889263164308 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "wrist_inner_l" -p "hand_l";
	rename -uid "084FF02E-4661-1711-18B4-9A9E18B473FD";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.30493038892745972 2.553955078125 -0.31007954478263855 ;
	setAttr ".r" -type "double3" -89.999999999999986 -1.7655625192200634e-31 1.5902773407317582e-15 ;
	setAttr ".s" -type "double3" 1 1.0000000000000007 0.99999999999999911 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.45776606561811412 -0.63486683690404522 0.62241009677540249 0
		 -0.61136593199422573 0.28350409584606834 0.73882144313449394 0 -0.64550904437145185 -0.71872771411568348 -0.25835740089399245 0
		 45.790840999245958 102.91243767959513 15.078361034706873 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "wrist_outer_l" -p "hand_l";
	rename -uid "6A3083C2-4886-05DB-D409-3E9F7F15FFC8";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.1662900298833847 -2.3569538593292236 -0.57057946920394897 ;
	setAttr ".r" -type "double3" 89.999999999999972 -3.1805546814635168e-15 -4.7708320221952752e-15 ;
	setAttr ".s" -type "double3" 1 1.0000000000000007 0.99999999999999911 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.45776606561811412 -0.63486683690404522 0.62241009677540249 0
		 0.61136593199422518 -0.28350409584606873 -0.73882144313449394 0 0.64550904437145207 0.71872771411568304 0.2583574008939919 0
		 49.017325072536963 106.21673461320788 16.832885980386607 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "lowerarm_correctiveRoot_l" -p "lowerarm_l";
	rename -uid "6464E932-48E2-D678-607E-5495B7D08833";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.00014082015612615351 9.9294510008007819e-05 -7.3835904501606819e-05 ;
	setAttr ".r" -type "double3" 2.7026913155402752e-05 1.3228021433838634e-05 5.2136717219265407e-05 ;
	setAttr ".s" -type "double3" 1.000000975898407 0.99999988309838517 0.99999978553530278 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.46829821010767947 -0.60274536262232481 0.64606250939440268 0
		 0.33700769934065677 -0.55407218600481922 -0.76120272561108371 0 0.81677580297600538 0.57419729747526271 -0.0563411245508725 0
		 35.007026627427848 120.89177967129966 -1.9069863644816638 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "lowerarm_in_l" -p "lowerarm_correctiveRoot_l";
	rename -uid "61E29746-435B-5CCE-CD21-359F1A2E09D5";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.90345364809036255 0.045634780079126358 -5.8869633674621582 ;
	setAttr ".r" -type "double3" 179.99997297309366 -1.3228077506919681e-05 -5.2136824936778349e-05 ;
	setAttr ".s" -type "double3" 0.99999902410254571 1.0000001169016286 1.0000002144647435 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.46829763500517513 -0.60274413765495771 0.64606255855848993 0
		 -0.33700777958948491 0.55407307010409979 0.76120220012923168 0 -0.81677602899753587 -0.57419729841723266 0.056341644858555466 0
		 30.637162394438967 116.94166375628004 -1.0263580161411605 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "lowerarm_out_l" -p "lowerarm_correctiveRoot_l";
	rename -uid "8982CFDD-4C23-6E02-EA5E-E492B28C298E";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.52354937791824341 2.2767336368560791 3.3924446105957031 ;
	setAttr ".r" -type "double3" -2.7026906418180644e-05 -1.3228077513280797e-05 -5.2136824936778335e-05 ;
	setAttr ".s" -type "double3" 0.99999902410254593 1.0000001169016286 1.0000002144647437 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.46829763500517529 -0.60274413765495782 0.64606255855849004 0
		 0.33700777958948375 -0.55407307010410056 -0.76120220012923157 0 0.81677602899753654 0.57419729841723199 -0.056341644858556666 0
		 38.79034729984923 121.26267045577066 -3.4929307337947164 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "lowerarm_fwd_l" -p "lowerarm_correctiveRoot_l";
	rename -uid "0A7C942C-4BC1-0117-D967-218194FA761E";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 1.7487338781356812 -6.5995640754699707 1.441718578338623 ;
	setAttr ".r" -type "double3" 89.999972973093634 -1.322807751328078e-05 -5.2136824936778329e-05 ;
	setAttr ".s" -type "double3" 0.99999902410254526 1.0000002144647431 1.0000001169016288 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.46829763500517502 -0.60274413765495749 0.64606255855848971 0
		 0.81677602899753576 0.57419729841723199 -0.05634164485855616 0 -0.33700777958948441 0.55407307010410034 0.76120220012923179 0
		 34.779412516276018 124.32220424116926 4.165183149192929 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "lowerarm_bck_l" -p "lowerarm_correctiveRoot_l";
	rename -uid "A3017630-4E6E-A0BE-7AEA-EC88031C4424";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 1.4017719030380249 5.5079383850097656 -1.5861266851425171 ;
	setAttr ".r" -type "double3" -90.000027026906324 -1.3228077506919674e-05 -5.2136824936778342e-05 ;
	setAttr ".s" -type "double3" 0.99999902410254526 1.0000002144647433 1.0000001169016286 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.46829763500517496 -0.60274413765495749 0.64606255855848971 0
		 -0.81677602899753565 -0.57419729841723255 0.056341644858555334 0 0.33700777958948502 -0.55407307010409967 -0.76120220012923168 0
		 36.224181646963075 116.08432303986477 -5.1046476412526172 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "upperarm_twist_01_l" -p "upperarm_l";
	rename -uid "D58BF41D-43C3-3446-93FB-D795FFAD7058";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 9.2570457458496378 1.1546319456101628e-14 -9.9475983006414026e-14 ;
	setAttr ".r" -type "double3" 2.6828436514387616e-10 -2.1533312395632254 -0.32660888591551879 ;
	setAttr ".s" -type "double3" 1.0000000000000004 0.99999999999999978 1.0000000000000002 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.60649254765415872 -0.79463176670251345 0.026965626030396716 0
		 -0.029307966917277297 -0.05623537513571026 -0.99798728732310094 0 0.7945488233677932 0.60448154473944693 -0.057395377464279168 0
		 24.342248215531768 136.0196544711159 -2.3404908625237053 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "upperarm_twist_02_l" -p "upperarm_l";
	rename -uid "B9ABA99E-4F24-26DE-03BB-85A4C07BF119";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 18.514091491699276 8.8817841970012523e-15 -9.9475983006414026e-14 ;
	setAttr ".r" -type "double3" -2.7829853462805776e-15 4.4478069373591348e-15 3.975693351829394e-16 ;
	setAttr ".s" -type "double3" 1.0000000000000004 0.99999999999999989 1.0000000000000002 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.57603356970603903 -0.81709064454000047 0.023413781773248599 0
		 -0.032592100671480356 -0.051578494511193458 -0.9981369715012961 0 0.81677602899787571 0.57419729841681166 -0.056341644857918621 0
		 29.674617321445631 128.45580899610337 -2.1237484135654001 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "upperarm_tricep_l" -p "upperarm_twist_02_l";
	rename -uid "FFF2F35D-4A62-F8F9-C45D-85B4427F2544";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.33336412906646729 6.2225546836853027 -0.11083313822746277 ;
	setAttr ".r" -type "double3" -94.854197655202881 3.8809445917620966 1.524856770081344 ;
	setAttr ".s" -type "double3" 1.000000195336185 0.99999991204319383 0.99999976350341568 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.51836166639041226 -0.8551614649695114 0.0006650718477734692 0
		 -0.84670188769358479 -0.5131244071266261 0.14070920465081183 0 -0.11998778372537534 -0.073501350112873592 -0.99005050896161118 0
		 29.189256412960265 128.34360761604549 -8.3362710941967446 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "upperarm_bicep_l" -p "upperarm_twist_02_l";
	rename -uid "80440A63-46E7-A4B3-995F-DDA10D07B757";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.67768645286560059 -6.1670284271240234 -0.695564866065979 ;
	setAttr ".r" -type "double3" 85.145802344797204 3.8809445917620957 1.5248567700813351 ;
	setAttr ".s" -type "double3" 1.000000195336185 0.99999991204319361 0.99999976350341568 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.51836166639041226 -0.8551614649695114 0.00066507184777361795 0
		 0.8467018876935849 0.51312440712662621 -0.14070920465081013 0 0.11998778372537378 0.073501350112872774 0.99005050896161151 0
		 29.697863170156122 127.82077231044545 4.0868471352241915 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "clavicle_r" -p "spine_05";
	rename -uid "E7FFA53E-4995-6E0E-646A-DAB7BB25705A";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 5.5162200927734375 1.314811229705807 1.4278726577758791 ;
	setAttr ".r" -type "double3" 163.26358510455586 80.831225890108584 -26.875616348870519 ;
	setAttr ".s" -type "double3" 1.0000000000000004 1.0000000000000004 0.99999999999999967 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.98722325285135692 0.15258975018048915 0.045897899401197824 0
		 -0.045885930531461866 -0.003601807245217459 0.99894019258603828 0 0.15259334981855652 -0.98828305415221218 0.0034459348118279862 0
		 -1.4278726577554037 146.30099472621771 -1.739849551054053 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "upperarm_r" -p "clavicle_r";
	rename -uid "56CADE54-4DF2-CB53-369F-C4A09B0083D9";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -17.809625625610355 2.8716144648832653e-06 0.00043809693306684494 ;
	setAttr ".r" -type "double3" -4.337345261917843 46.029604216550808 -4.3585186559704807 ;
	setAttr ".s" -type "double3" 1 0.99999999999999978 0.99999999999999944 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.57603356970190345 0.8170906445434315 -0.02341378175525494 0
		 -0.032592100702963554 0.051578494510997164 0.99813697150027847 0 0.81677602899953572 -0.574197298411947 0.056341644883428681 0
		 -19.009882481023482 143.58299542707977 -2.5572695781667329 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "lowerarm_r" -p "upperarm_r";
	rename -uid "282E5B50-4B18-DF2C-0252-A591D8754234";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -27.770694732666016 -3.4638958368304884e-14 5.6843418860808015e-14 ;
	setAttr ".r" -type "double3" -1.1529510720305249e-14 1.5505204072134644e-14 -38.978821942625942 ;
	setAttr ".s" -type "double3" 1 1 1.0000000000000002 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.46829763502187488 0.60274413765845714 -0.64606255854312011 0
		 0.33700777956104905 0.55407307010428153 0.76120220014168893 0 0.81677602899953594 -0.57419729841194711 0.056341644883428695 0
		 -35.006734900982885 120.89182056854678 -1.9070525925043142 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "lowerarm_twist_02_r" -p "lowerarm_r";
	rename -uid "3196D4D1-45E8-A244-75A2-8CB1A5BCF5C1";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -9.0836620330810547 -1.4210854715202004e-14 -1.4210854715202004e-14 ;
	setAttr ".r" -type "double3" 1.285676846026711 -1.7275331230962687 1.9858280815512903 ;
	setAttr ".s" -type "double3" 1 1 1.0000000000000002 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.50409945496813557 0.60398945624354872 -0.61731716017574922 0
		 0.33849062609139469 0.51942160302293094 0.78461792890638504 0 0.79454882515115777 -0.60448154236478657 0.057395377786055017 0
		 -39.260592348412757 115.41669652963647 3.9615613415290207 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "lowerarm_twist_01_r" -p "lowerarm_r";
	rename -uid "C7D5A788-44F1-A23F-51E9-489E59054E88";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -18.167304992675781 -7.1054273576010019e-15 -1.4210854715202004e-14 ;
	setAttr ".r" -type "double3" 1.2856768693497385 -1.7275255464774895 1.9858281662294912 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1.0000000000000002 1.0000000000000002 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.50409934939512469 0.60398953540421341 -0.61731716893475086 0
		 0.33849062720142825 0.51942160364999246 0.78461792801238917 0 0.79454889165878051 -0.60448146272972902 0.057395295799662197 0
		 -43.51444086377407 109.94158398715824 9.8301629528969965 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "hand_r" -p "lowerarm_r";
	rename -uid "FA2BD53D-414E-19F6-B16B-35B0990EBFC7";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -27.251010894775412 -7.1054273576010019e-15 0 ;
	setAttr ".r" -type "double3" -67.770758746900086 1.4734707800079416 1.8489162697849597 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1.0000000000000007 0.99999999999999956 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.45776606563377292 0.63486683690677337 -0.62241009676110326 0
		 -0.64550904438380341 0.71872771411183844 0.2583574008738318 0 0.61136593196945999 0.28350409584970843 0.73882144315358966 0
		 -47.768318854961556 104.46643350645415 15.698805229060721 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "middle_metacarpal_r" -p "hand_r";
	rename -uid "9C6175A1-4EEC-34DA-B780-00B2CE334925";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -3.3758001327514471 0.75400394201277265 0.18280552327632194 ;
	setAttr ".r" -type "double3" -4.2725003027381421 -0.1307511445669825 -2.3183915821069596 ;
	setAttr ".s" -type "double3" 0.99999999999999967 0.99999999999999933 0.99999999999999989 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.48489773771235634 0.60591821332337392 -0.6306641758689403 0
		 -0.67018644861042598 0.72073617183080163 0.17717080660657977 0 0.56189350241872704 0.33675286097922214 0.75556151474378597 0
		 -49.688600895060446 102.91699959841172 18.129800455563196 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "middle_01_r" -p "middle_metacarpal_r";
	rename -uid "B54BDBD9-4B9C-0A7B-2E8A-9984BF387743";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -6.0983657836914205 -0.0001238507247620646 1.430381864508945e-06 ;
	setAttr ".r" -type "double3" 6.3611093629270351e-15 3.180554681463516e-15 31.572682017398236 ;
	setAttr ".s" -type "double3" 1.0000000000000004 1 1.0000000000000004 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.062225503881316258 0.89359104695678526 -0.44454811602951783 0
		 -0.82486585491601749 0.29680389387773476 0.48114838664665849 0 0.56189350241872726 0.3367528609792223 0.7555615147437863 0
		 -52.645600860515195 99.221799916552953 21.975800424690974 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "middle_02_r" -p "middle_01_r";
	rename -uid "08FC5B55-4FC4-FBFA-D424-469E6C148106";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -5.1689915657043315 -7.7438591688405722e-05 -3.7045669152746541e-05 ;
	setAttr ".r" -type "double3" 3.180554681463516e-15 1.4312496066585818e-14 20.769210477739527 ;
	setAttr ".s" -type "double3" 1.0000000000000007 1.0000000000000002 1.0000000000000002 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.23431932550949874 0.94077026842290723 -0.24504235500065422 0
		 -0.79332852314308611 -0.039354957423448855 0.60752040434359866 0 0.56189350241872738 0.33675286097922236 0.75556151474378652 0
		 -52.967200904520077 94.602799872333804 24.273600637261946 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "middle_03_r" -p "middle_02_r";
	rename -uid "26677F66-4B97-CC5F-08B8-378A560F8502";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -2.4740469455719136 4.577730578603223e-05 3.4385015172944122e-05 ;
	setAttr ".r" -type "double3" 3.1805546814635176e-15 1.033680271475643e-14 9.9999999709533824 ;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999989 1.0000000000000002 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.36851954040189233 0.91964393760998009 -0.13582480023615218 0
		 -0.7405869565969917 -0.20212010943872263 0.64084196263890647 0 0.56189350241872749 0.33675286097922241 0.75556151474378674 0
		 -52.38750088868062 92.27529984094555 24.879900717828534 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "middle_03_half_r" -p "middle_03_r";
	rename -uid "F3A26FEB-4CB0-B437-7EE9-DFBBCFAB2989";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 9.9999705582831666e-07 -7.9999998021662577e-06 -9.0000005350532319e-06 ;
	setAttr ".r" -type "double3" -9.5416640443905503e-15 1.033680271475643e-14 2.3854160110976384e-15 ;
	setAttr ".s" -type "double3" 0.99999999999999989 1 0.99999999999999989 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.36851954040189228 0.91964393760997998 -0.13582480023615215 0
		 -0.7405869565969917 -0.20212010943872263 0.64084196263890647 0 0.56189350241872738 0.33675286097922236 0.75556151474378663 0
		 -52.387500389545394 92.275299346771689 24.879888655214522 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "middle_03_in_r" -p "middle_03_half_r";
	rename -uid "AEED4708-499E-ECFF-7E2C-B782F99670B1";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.02605208195745945 -0.83725690841674805 0.13588663935661316 ;
	setAttr ".r" -type "double3" -99.748820143408324 0.53665761496703968 -0.35719061185499507 ;
	setAttr ".s" -type "double3" 0.99999963165171735 0.99999981507862357 1.0000002528266181 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.36914224527039607 0.91769124356577669 -0.14688787405024484 0
		 -0.42460641516012848 -0.3071227478167679 -0.85169515681118302 0 -0.8267064614970534 -0.252027331998461 0.50302997534745386 0
		 -51.700685725400703 92.514244658535702 24.442471491029867 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "middle_02_dip_r" -p "middle_03_half_r";
	rename -uid "81073BEA-4BDD-2C53-1798-02A05DE153EF";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.02307378314435482 1.2556301355361938 -0.20772004127502441 ;
	setAttr ".r" -type "double3" 83.692761282493862 1.061559226902985 3.2575278329494446 ;
	setAttr ".s" -type "double3" 1.000000009650917 1.0000002839078332 1.0000006056330477 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.42034680997542773 0.90027821739337821 -0.11317115326936593 0
		 0.47191781767585894 0.32344304472760721 0.8201699445804741 0 0.77498579990831318 0.29134842708968645 -0.56081575872946121 0
		 -53.42561709178851 91.930341263394041 25.530737858577968 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "middle_02_half_r" -p "middle_02_r";
	rename -uid "8A9EABC9-4E6A-2E43-067A-D5AAE0C307A4";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 2.9999952460002532e-06 2.4602740396062472e-06 -8.9999997854306457e-06 ;
	setAttr ".r" -type "double3" -1.8193394043705021e-06 -4.8662486626392037e-13 5.3902178637997479e-06 ;
	setAttr ".s" -type "double3" 0.99999999999999489 0.99999999606456824 1.0000000000000171 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.23431940014350294 0.94077026472049996 -0.24504229784692497 0
		 -0.79332851581898578 -0.039355056466529731 0.60752040101390781 0 0.56189347722780958 0.33675285972956892 0.7555615340346763 0
		 -52.967208616323909 94.602799567040478 24.273594596749255 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "middle_02_pip_r" -p "middle_02_half_r";
	rename -uid "7AC758D4-4447-DB54-6FFA-689CA7A4EC08";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.11467871814966202 1.0599030256271362 -0.078905835747718811 ;
	setAttr ".r" -type "double3" 83.200895529408257 -0.31467243241367709 -7.2634014627182477 ;
	setAttr ".s" -type "double3" 1.0000008389826986 1.000000031529882 1.0000008038291917 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.12904994057554686 0.94003276334316965 -0.31573120612181277 0
		 0.46197954443293332 0.33872281046845759 0.81965957637537368 0 0.87745215686269018 -0.040084336933869584 -0.47798803162148573 0
		 -53.879268033424644 94.642401585811939 24.82978795700274 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "middle_02_in_r" -p "middle_02_half_r";
	rename -uid "E0A2F396-4F17-ED0F-2AA6-09A9AC5A4E1E";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.22618307173252106 -1.0043362379074097 0.17148871719837189 ;
	setAttr ".r" -type "double3" -97.230231680516013 0.84301985087124298 1.4192496915369932 ;
	setAttr ".s" -type "double3" 1.0000003950473935 1.0000000751353133 1.0000000401289522 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.26213644188460872 0.93445096271089889 -0.24101177194249027 0
		 -0.45457472610606237 -0.33986783729734027 -0.82331757038325104 0 -0.85126167702415967 -0.1062636326341833 0.51386931230283472 0
		 -52.021082566018691 94.48728828405352 23.848434540610398 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "middle_01_half_r" -p "middle_01_r";
	rename -uid "F262D8A8-4921-1FBE-09A2-E2BAB55B9720";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 5.0000018916307454e-06 -5.0000028153363019e-06 -9.0000008050594715e-06 ;
	setAttr ".r" -type "double3" 0 9.5416640443905487e-15 7.9513867036587903e-15 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1.0000000000000004 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.062225503881316271 0.89359104695678548 -0.44454811602951794 0
		 -0.82486585491601783 0.29680389387773487 0.48114838664665871 0 0.56189350241872726 0.3367528609792223 0.7555615147437863 0
		 -52.645601482097938 99.22179986971355 21.975788996152023 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "middle_01_mcp_r" -p "middle_01_half_r";
	rename -uid "F2C90645-4248-2624-367F-CCAFBB4CF49A";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.023995624855160713 0.95242995023727417 -0.17066290974617004 ;
	setAttr ".r" -type "double3" 89.61715940250032 3.8901892956090345 -1.7529166712446387 ;
	setAttr ".s" -type "double3" 0.99999990426642948 0.99999998719115801 0.9999999910069558 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.049105724444725225 0.85920989739086062 -0.50926102205569901 0
		 0.56102146276272524 0.39811386618762101 0.72578250340651895 0 0.82634346693122041 -0.32134647113064979 -0.46248556968394439 0
		 -53.528615947185834 99.425571288932986 22.31577001332656 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "middle_01_palm_r" -p "middle_01_half_r";
	rename -uid "5888F801-4C3B-8664-9F03-C8BCDA629E2A";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.79365825653076172 -2.2543647289276123 0.40005683898925781 ;
	setAttr ".r" -type "double3" -93.539048980567145 -5.7582957727176289 -23.317474868331018 ;
	setAttr ".s" -type "double3" 0.99999968144438978 1.0000001289909661 1.000000106901864 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.43808625378574939 0.73336396988244612 -0.51986256338681436 0
		 -0.47433459032357927 -0.30266200987107128 -0.82668171758259834 0 -0.7636014609092594 0.60874687323064491 0.21526789596430423 0
		 -50.610649439174502 97.978210012651928 21.546191877877728 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "middle_metacarpal_slide_r" -p "middle_metacarpal_r";
	rename -uid "BA245294-477E-99AC-76BB-CF8E88B432D1";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -3.0127890110015869 1.1746246814727783 0.25764673948287964 ;
	setAttr ".r" -type "double3" 92.028907608301353 -0.22458459312191559 1.0632912997805077 ;
	setAttr ".s" -type "double3" 0.99999959643127312 1.0000001380230059 1.0000003098924728 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.47457633012838701 0.62050345813309649 -0.62430117586742562 0
		 0.58372815650985443 0.30899940586951646 0.75085356929025959 0 0.65881630783084522 -0.72075992062629701 -0.21556165971700092 0
		 -51.791942985591355 102.02485363665083 20.432635717282523 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "pinky_metacarpal_r" -p "hand_r";
	rename -uid "2AF8C32E-4A6F-C5A2-23FD-2FAC80FBFAE6";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -3.3146772384643484 0.30593535304068098 -2.3912868499755913 ;
	setAttr ".r" -type "double3" -27.769049129171496 -19.527703069996946 11.850627289629651 ;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999978 0.99999999999999944 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.50165929985300162 0.81946977563333701 -0.27714118007695171 0
		 -0.86150484141930728 0.50229885136728791 -0.074197521024615631 0 0.078405070512635011 0.27598034484099043 0.95796006919879284 0
		 -50.945100964285352 101.90399945334072 16.074200470938983 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "pinky_01_r" -p "pinky_metacarpal_r";
	rename -uid "A19677B4-498C-DE14-FBD1-0B8D14C6F7D7";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -4.9573006629943919 0.14326146245002747 0.19892024993895774 ;
	setAttr ".r" -type "double3" 10.491640062438105 0.60504264270136832 14.833680882858816 ;
	setAttr ".s" -type "double3" 1.0000000000000004 1.0000000000000002 1.0000000000000004 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.2635405017551955 0.91778928814850058 -0.29700038130361062 0
		 -0.93037057822879088 0.32317414573263875 0.1731157378640259 0 0.25486661433158819 0.23069740806920463 0.93905362722759578 0
		 -53.539801031310596 97.968499538497568 17.628000637701916 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "pinky_02_r" -p "pinky_01_r";
	rename -uid "74B9457D-47B0-FA4F-E426-9490831C01E7";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -3.8160362243652344 3.0366025399075625e-05 3.2629206547341028e-05 ;
	setAttr ".r" -type "double3" 6.3611093629270367e-15 1.4312496066585827e-14 21.28699904924385 ;
	setAttr ".s" -type "double3" 1 0.99999999999999989 1.0000000000000002 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.092201469831037886 0.97249693640582791 -0.21388921815341003 0
		 -0.96257046384155742 -0.032068903807761784 0.26912764173978709 0 0.25486661433158825 0.23069740806920469 0.939053627227596 0
		 -54.545501068157023 94.466199709576202 18.761400748818435 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "pinky_03_r" -p "pinky_02_r";
	rename -uid "D83111BC-4343-4B3A-6FA6-E0A11F85B12B";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -2.0399997234344625 -1.7523876529423887e-05 -3.1002964529847077e-05 ;
	setAttr ".r" -type "double3" 1.7075473052254064e-06 9.5416640325420615e-15 4.9170000470223654 ;
	setAttr ".s" -type "double3" 1.0000000000000004 1.0000000000000002 1.0000000000000007 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.17436652109961143 0.96616935149040684 -0.19003447203133475 0
		 -0.95112528657901119 -0.1153060647374114 0.28647024394301029 0 0.25486664267733117 0.2306974115055935 0.93905361869011839 0
		 -54.357401128856097 92.482299637935398 19.197700865091143 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "pinky_03_half_r" -p "pinky_03_r";
	rename -uid "3EC6D8C5-4B8E-806A-F842-EDADA4FA625D";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 1.9999988012386893e-06 -3.0000027422261155e-06 -1.1000000224470341e-05 ;
	setAttr ".r" -type "double3" 0 1.1131941385122312e-14 2.782985346280578e-15 ;
	setAttr ".s" -type "double3" 0.99999999999999978 1.0000000000000002 0.99999999999999989 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.1743665210996114 0.96616935149040661 -0.19003447203133469 0
		 -0.95112528657901141 -0.11530606473741142 0.28647024394301035 0 0.25486664267733111 0.23069741150559347 0.93905361869011827 0
		 -54.357401427743589 92.482299378519869 19.197689296020894 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "pinky_03_in_r" -p "pinky_03_half_r";
	rename -uid "9571F227-4408-0B21-6577-E4864A8E576D";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.054713848978281021 -0.71341860294342041 0.01463453471660614 ;
	setAttr ".r" -type "double3" -89.435936069137796 -2.4155640894050312 0.87115223378964912 ;
	setAttr ".s" -type "double3" 0.9999994648061471 0.99999923394741708 1.0000000494261336 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.17789742487020085 0.97317040814885603 -0.14591364754718103 0
		 -0.27192118620369898 -0.19112009538087008 -0.9431492170015322 0 -0.94573321606670424 -0.12810697787910075 0.29862582791695108 0
		 -53.684661363340176 92.620799863398332 18.996661190182294 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "pinky_02_dip_r" -p "pinky_03_half_r";
	rename -uid "8EE164C6-48C0-B168-976B-F694AB4A250E";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.0004728590720333159 0.81917691230773926 -0.026694096624851227 ;
	setAttr ".r" -type "double3" 89.361316459345034 1.9538224602415908 -1.5463471895677912 ;
	setAttr ".s" -type "double3" 1.0000001428084158 0.99999988469053647 1.0000003791572984 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.15723939920297519 0.960500522157959 -0.22959704677854559 0
		 0.2389846331644844 0.26258736965339713 0.93484436554478678 0 0.95820812279773093 0.092124232782773638 -0.27083404042582487 0
		 -55.143262287215919 92.381228191501108 19.407381777413043 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "pinky_02_half_r" -p "pinky_02_r";
	rename -uid "9CD32B72-42E4-3625-E92E-18B3218D2B51";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 2.9999965960314512e-06 -2.9999976831618369e-06 -1.1999999916412207e-05 ;
	setAttr ".r" -type "double3" 0 1.4312496066585827e-14 0 ;
	setAttr ".s" -type "double3" 1 1.0000000000000007 1.0000000000000007 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.092201469831037886 0.97249693640582791 -0.21388921815341003 0
		 -0.96257046384155809 -0.032068903807761805 0.26912764173978726 0 0.25486661433158841 0.23069740806920486 0.93905362722759667 0
		 -54.545501515451306 94.466199954901455 18.761388031125758 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "pinky_02_in_r" -p "pinky_02_half_r";
	rename -uid "9CE77720-400D-8DC7-1C21-C78CE1CE3D08";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.20186634361743927 -0.80776065587997437 -0.14026825129985809 ;
	setAttr ".r" -type "double3" -82.274978439353845 -1.0792660191476426 -0.93199918132024717 ;
	setAttr ".s" -type "double3" 0.99999988946596896 0.99999945482717867 1.0000007217093585 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.071718195043659172 0.97706253009853161 -0.20051207372397245 0
		 -0.3835092137359648 -0.21258818243826172 -0.89873569936988418 0 -0.92074874187939038 0.012442542696886483 0.38995946055711611 0
		 -53.785112286964022 94.263430030933876 18.455454934958414 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "pinky_02_pip_r" -p "pinky_02_half_r";
	rename -uid "EEBB1018-4214-F4B7-E398-07AD32050C55";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.18117275834083557 0.95169192552566528 -0.059742990881204605 ;
	setAttr ".r" -type "double3" 88.669007981002508 1.7075834170052218 -9.0449386012953781 ;
	setAttr ".s" -type "double3" 0.99999985870228913 1.0000002928037155 1.0000005095807436 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.052648422746356414 0.9581424797566177 -0.28140868762843951 0
		 0.23406288396882674 0.26210953501208739 0.93622312704368782 0 0.97079539643095658 -0.11515804121287618 -0.21046601382224361 0
		 -55.493502942067117 94.598087637387209 18.92266186278464 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "pinky_01_half_r" -p "pinky_01_r";
	rename -uid "AAC75CB8-45D6-CA2E-31C8-6086A5377BDD";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.9999972187843014e-06 -1.9999929747882561e-06 -1.1000000061045512e-05 ;
	setAttr ".r" -type "double3" 4.7708320221952759e-15 0 -7.9513867036587919e-16 ;
	setAttr ".s" -type "double3" 1 0.99999999999999989 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.2635405017551955 0.91778928814850058 -0.29700038130361062 0
		 -0.93037057822879077 0.3231741457326387 0.17311573786402587 0 0.25486661433158819 0.23069740806920463 0.93905362722759578 0
		 -53.539800919947474 97.96850002563464 17.627988773881 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "pinky_01_mcp_r" -p "pinky_01_half_r";
	rename -uid "A572E651-4D48-A8C3-A2AA-D083E386F855";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.31624287366867065 1.1258581876754761 0.041762605309486389 ;
	setAttr ".r" -type "double3" 94.005162965626212 10.135891599218297 5.9631999344869513 ;
	setAttr ".s" -type "double3" 1.0000001409490069 0.99999954102064226 0.99999961403561033 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.11802396987536866 0.89102833901896095 -0.43833676950263362 0
		 0.34586660180882201 0.37689501192320113 0.85925870713198071 0 0.93083073733640542 -0.25301915549282233 -0.26369428028463948 0
		 -54.493279553594682 98.632227130358274 17.768185616704898 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "pinky_01_palm_r" -p "pinky_01_half_r";
	rename -uid "BB2077D0-435D-0710-C8C7-E9A4BAD49745";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.66329741477966309 -1.2714176177978516 -0.66612523794174194 ;
	setAttr ".r" -type "double3" -69.849750343525656 8.6164713585157742 -8.953461741084233 ;
	setAttr ".s" -type "double3" 1.0000001133989531 1.0000004190617857 0.99999977234450788 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.36236840020485944 0.81208203923109834 -0.45739712601759175 0
		 -0.59600987024397112 -0.17539552989142787 -0.78358757059413398 0 -0.71656225886213676 0.55656015305378981 0.4204507936681805 0
		 -52.701490193325604 96.795170095149388 16.979358639072824 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "pinky_metacarpal_slide_r" -p "pinky_metacarpal_r";
	rename -uid "EB71E849-45C5-1C60-3250-59974FEA17F0";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -2.130779504776001 0.93637526035308838 0.042808365076780319 ;
	setAttr ".r" -type "double3" 96.198585107575454 3.6707817538011973 3.3058687120470092 ;
	setAttr ".s" -type "double3" 1.0000000038634644 1.0000002112314594 1.0000006635977188 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.44519938444555418 0.82766476311392778 -0.34171414327738198 0
		 0.20249137706811496 0.27867645605611413 0.93879555682588633 0 0.87223607978555706 -0.48714558994100754 -0.04352841046064513 0
		 -52.817361746089482 100.64004453571789 16.636259198680648 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ring_metacarpal_r" -p "hand_r";
	rename -uid "C2C23B40-4D59-DB53-8779-10A09DF362DC";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -3.3742079734802175 0.54299175739286909 -1.0917816162109411 ;
	setAttr ".r" -type "double3" -13.299834889366398 -11.809318654920911 -1.5945633604277225 ;
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999978 0.99999999999999978 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.59060503119176344 0.65963271076872343 -0.46483371652116912 0
		 -0.73083333885388824 0.68147046384253407 0.038479055730619577 0 0.3421524922467386 0.31699005314701523 0.8845614609823319 0
		 -50.33090093933658 102.40499942786849 17.132600610165039 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ring_01_r" -p "ring_metacarpal_r";
	rename -uid "D221457C-443F-041F-C9AE-ADB5E0256114";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -5.6457118988037216 0.041443493217229843 0.02067497372626903 ;
	setAttr ".r" -type "double3" 6.3958444445851219 -0.1169380136585665 29.414482479749058 ;
	setAttr ".s" -type "double3" 1 0.99999999999999989 1.0000000000000002 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.15623819409077647 0.90993079452602965 -0.38420772490995236 0
		 -0.88283473504289867 0.30308700144821343 0.35880510051400683 0 0.44293617746689906 0.28313286408744437 0.85067227765141862 0
		 -53.688501084163399 98.715699461407652 19.776800845944017 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ring_02_r" -p "ring_01_r";
	rename -uid "B54CC8CB-4438-C304-BDF9-ED88DE521C89";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -4.9770674705505371 -2.0846833649557084e-05 -2.3612021323060617e-05 ;
	setAttr ".r" -type "double3" 9.5416640443905487e-15 -3.1805546814635152e-15 18.963999541971834 ;
	setAttr ".s" -type "double3" 1.0000000000000004 1.0000000000000002 1.0000000000000002 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.13914028536523607 0.95903783110518104 -0.24675173656441018 0
		 -0.88569042203215298 -0.0090675124875544411 0.46418773846127842 0 0.44293617746689917 0.28313286408744442 0.85067227765141884 0
		 -54.466101171939769 94.186899499776416 21.68900104948537 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ring_03_r" -p "ring_02_r";
	rename -uid "FD12919B-4222-6E77-3313-4FA974C887E5";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -2.2649745941161967 5.0017570174532011e-05 -1.1221488421142567e-05 ;
	setAttr ".r" -type "double3" 6.3611093629270367e-15 -6.3611093629270335e-15 9.1679997480249735 ;
	setAttr ".s" -type "double3" 1 0.99999999999999956 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.27847973581370661 0.9453417871894092 -0.16964062642734823 0
		 -0.85220688769344044 -0.16175502053159105 0.49757284280865344 0 0.44293617746689917 0.28313286408744442 0.85067227765141884 0
		 -54.151001231055453 92.014699546819784 22.24790113559148 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ring_03_half_r" -p "ring_03_r";
	rename -uid "50BC98DD-4D09-1DEF-BC35-31BDD1810B23";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 9.999349259715018e-07 -6.0000003898608156e-06 8.2014721346723718e-05 ;
	setAttr ".r" -type "double3" -2.1979596364355359e-06 -5.4164072862345604e-05 -2.6637145457277018e-13 ;
	setAttr ".s" -type "double3" 0.99999999999969369 0.99999999999999944 1.0000002831333092 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.27847931708758733 0.94534205484591749 -0.16963982225149199 0
		 -0.85220690468520433 -0.16175503139299544 0.49757281017546934 0 0.44293653344312994 0.28313204437548511 0.85067269796076095 0
		 -54.15096006898824 92.014724683693188 22.24796774817445 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ring_02_dip_r" -p "ring_03_half_r";
	rename -uid "371EAA69-433E-B521-A4EB-F59DBAE1E88E";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.29135161638259888 0.83935868740081787 -0.1080755740404129 ;
	setAttr ".r" -type "double3" 92.778127108598142 -3.7804191628537538 -3.9645218063940826 ;
	setAttr ".s" -type "double3" 0.99999975183947443 0.99999935865925083 1.0000007596528901 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.18921197125493228 0.9708544977045851 -0.1471049977419138 0
		 0.49800773422201361 0.22399374633636326 0.83774362310674311 0 0.84627890786921067 0.085251804417870614 -0.52587608860836743 0
		 -54.995273357176657 92.123781470351375 22.524248032441221 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ring_03_in_r" -p "ring_03_half_r";
	rename -uid "39C6E5B2-422C-8E20-50F7-C483E5202592";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.28514567017555237 -0.95045763254165649 -0.12612688541412354 ;
	setAttr ".r" -type "double3" -87.286078525980869 -2.7299304911587723 -7.073957227433886 ;
	setAttr ".s" -type "double3" 0.99999919648242475 0.99999980018031576 1.0000006696508414 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.15011896080536494 0.97046335022798835 -0.18884802810838711 0
		 -0.49176027878673551 -0.2390019457100841 -0.83728732358153102 0 -0.85769288751326234 -0.032824781999610537 0.51311478731821902 0
		 -53.47624688882577 92.402315618738839 21.619381114292992 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ring_02_half_r" -p "ring_02_r";
	rename -uid "71A2CCAA-43E8-2138-7297-8493601BDDDD";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 2.0000070435344242e-06 -1.2906600943551894e-06 -1.0000000244758667e-05 ;
	setAttr ".r" -type "double3" 0 0 2.7474391506953625e-06 ;
	setAttr ".s" -type "double3" 0.999999999999996 0.99999999954659946 1.0000000000000087 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.13914032783573774 0.95903783067037207 -0.24675171430574386 0
		 -0.88569041495854406 -0.0090675584710902188 0.46418775008301943 0 0.442936177466903 0.28313286408744687 0.85067227765142617 0
		 -54.466104736457922 94.186898598233199 21.688991450148585 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ring_02_in_r" -p "ring_02_half_r";
	rename -uid "E91372AD-41E5-F4F6-1BF1-75A76D11C05C";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.32797035574913025 -0.92150378227233887 0.085948221385478973 ;
	setAttr ".r" -type "double3" -99.350689225322981 -5.9543702657107938 -6.8564078712442518 ;
	setAttr ".s" -type "double3" 1.0000000264128237 0.99999993961493527 1.0000000513752823 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.013713245380539002 0.97748992719578343 -0.21053608228703305 0
		 -0.2924361694525428 -0.19742893566536734 -0.93568305604010349 0 -0.95618675822856525 0.074399623173048712 0.28314604243025454 0
		 -53.566234189691365 93.905053175242543 21.415281699531231 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ring_02_pip_r" -p "ring_02_half_r";
	rename -uid "81E2614B-4023-A812-4260-488B16545F34";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.024140559136867523 1.0388948917388916 0.060721345245838165 ;
	setAttr ".r" -type "double3" 90.078413202977757 -0.81413759465474667 -9.4614753130847919 ;
	setAttr ".s" -type "double3" 0.99999932684881676 0.99999993039624147 1.0000002075395051 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.014638966835899965 0.95140870177512138 -0.3075806179038868 0
		 0.44399936762275827 0.26943781489226892 0.85455701170207155 0 0.89590767767738422 -0.14907557333738825 -0.41848096815697367 0
		 -55.355989378354174 94.171518856981947 22.22884442193126 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ring_01_half_r" -p "ring_01_r";
	rename -uid "880FE75D-49A0-EBDC-932E-88936ACEF577";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.9999250560640576e-06 -4.0000226562142416e-06 8.8715654836590829e-05 ;
	setAttr ".r" -type "double3" 2.317456697833863e-05 -5.2135177275025952e-05 -1.3315392173957325e-11 ;
	setAttr ".s" -type "double3" 0.99999999999963995 0.99999999999998612 1.0000002831332429 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.15623859713179278 0.90993105215655379 -0.3842069508570044 0
		 -0.88283455588737025 0.30308711596730586 0.35880544458765368 0 0.44293651779316789 0.28313199368722225 0.85067272298018759 0
		 -53.688457632490355 98.715727007025208 19.776873341861542 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ring_01_mcp_r" -p "ring_01_half_r";
	rename -uid "5373A73B-4816-4560-FB22-A5B0EB75D062";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.22055414319038391 0.85359638929367065 -0.17318330705165863 ;
	setAttr ".r" -type "double3" 85.65642912526576 -1.4813786155026283 3.8303589483177847 ;
	setAttr ".s" -type "double3" 1.0000000616488551 0.99999913676923635 0.99999982902509732 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.10833239336277339 0.93515485968302159 -0.33726785295217759 0
		 0.3715137869624916 0.27659855090601887 0.88626721924815033 0 0.92208523584247593 -0.22131117105240433 -0.31745841413470266 0
		 -54.553210302628536 98.724718276286737 20.020564493290181 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ring_01_palm_r" -p "ring_01_half_r";
	rename -uid "683F8223-4A31-608A-C228-63AACFD8E299";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.84600949287414551 -2.2463269233703613 0.36365097761154175 ;
	setAttr ".r" -type "double3" -80.278395920429759 -2.1696105383250806 -14.66904413686996 ;
	setAttr ".s" -type "double3" 0.99999957896254621 0.99999960894627959 1.0000005915453727 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.39121065821518386 0.8136616257380388 -0.43000946319395106 0
		 -0.55981685306597861 -0.16046194558456556 -0.81293100707647414 0 -0.73045169606461946 0.5587544719754336 0.39272758876635372 0
		 -51.676427639330335 97.368045176613236 19.605269706424895 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ring_metacarpal_slide_r" -p "ring_metacarpal_r";
	rename -uid "1FBE9DFD-4234-77FA-6341-5995DB57C2C0";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -2.9306347370147705 1.0530189275741577 -0.10623572766780853 ;
	setAttr ".r" -type "double3" 92.513066054425678 1.1938874677089968 -3.1638699395906067 ;
	setAttr ".s" -type "double3" 0.99999993702013468 1.0000004725531189 1.0000006772805015 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.62277506270521354 0.61427605205310465 -0.48457819512112066 0
		 0.38543104976007442 0.29811211265927806 0.8732542695418839 0 0.68087799690475526 -0.73061266049811202 -0.051104287611717411 0
		 -52.867678717305402 101.15578252006785 18.441405590262818 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thumb_01_r" -p "hand_r";
	rename -uid "A8C22396-44C4-DACE-9543-CE93C39FF912";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -1.9928325414657593 -1.3566571474075317 2.5813255310058487 ;
	setAttr ".r" -type "double3" 73.564463907750024 39.90417842702314 20.508675504416569 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1.0000000000000002 0.99999999999999867 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.23677732944738347 0.46744570505413874 -0.85172237794143069 0
		 0.35804510679136936 0.85693276787520078 0.37076937959398015 0 0.90318336884739048 -0.21716524622551259 -0.37026889967872045 0
		 -46.226701019175849 102.95799948474078 18.495800563608931 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thumb_02_r" -p "thumb_01_r";
	rename -uid "036B0B83-4B4E-068B-85AA-2CB219D31554";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -4.3778247833251811 0.00042712956201285124 -0.00013574546028394252 ;
	setAttr ".r" -type "double3" 3.5306280002014754 -1.9322904957701323 23.246005781061324 ;
	setAttr ".s" -type "double3" 0.99999999999999989 1 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.0457449849891126 0.75995290887936373 -0.64836638764986898 0
		 0.47737462528905472 0.5867702494000363 0.6540750274617998 0 0.8775083267288577 -0.27959300904138068 -0.38962403136447582 0
		 -45.190101029584021 100.91199959280999 22.224700527158511 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thumb_03_r" -p "thumb_02_r";
	rename -uid "4374AE04-4CA8-053E-322A-5AA3386CAB23";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -3.0859522819519114 -1.4851160820228415e-05 4.5825581779013191e-05 ;
	setAttr ".r" -type "double3" 1.2722218725854065e-14 1.5902773407317588e-15 9.9999999709533913 ;
	setAttr ".s" -type "double3" 0.99999999999999989 1.0000000000000002 1.0000000000000002 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.037845217624813174 0.85029910088001526 -0.52493730915754966 0
		 0.47806576537590534 0.44589145353754533 0.75672579950582219 0 0.87750832672885792 -0.27959300904138074 -0.38962403136447593 0
		 -45.048901066006756 98.566799652746084 24.225500692146209 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thumb_03_half_r" -p "thumb_03_r";
	rename -uid "FA0D0351-4B33-8544-8B02-778923799EAE";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 6.0000064507903517e-06 -9.0000008796664588e-06 5.0000038385178414e-06 ;
	setAttr ".r" -type "double3" 1.5902773407317587e-14 1.5902773407317576e-15 3.1805546814635156e-15 ;
	setAttr ".s" -type "double3" 1.0000000000000004 0.99999999999999989 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.037845217624813188 0.85029910088001559 -0.52493730915754988 0
		 0.47806576537590528 0.44589145353754528 0.75672579950582208 0 0.87750832672885792 -0.27959300904138074 -0.38962403136447593 0
		 -45.048900753982515 98.566799343556582 24.225488783864453 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thumb_03_pip_r" -p "thumb_03_half_r";
	rename -uid "60A23C23-4D86-E499-AAE4-6B8B614831C7";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.032630737870931625 1.2506107091903687 -0.23257267475128174 ;
	setAttr ".r" -type "double3" 82.120401141574092 3.0526012744906126 -0.62165239660582983 ;
	setAttr ".s" -type "double3" 1.0000002473634757 1.0000001462561823 1.0000001299962049 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.014119929190802703 0.8591010024111535 -0.51161175708031992 0
		 0.93530392072132673 -0.16957561137408761 -0.31056558151669622 0 -0.35356398568070313 -0.4828975190013543 -0.80112592903009916 0
		 -44.656345964145956 99.161715777368897 25.279603167502682 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thumb_03_in_r" -p "thumb_03_half_r";
	rename -uid "26EE4C9D-45CC-E324-805A-9AA24C69BB57";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.025225698947906494 -1.0055721998214722 0.16423569619655609 ;
	setAttr ".r" -type "double3" -94.025296827847825 2.8673294284700703 -6.2942367190577144 ;
	setAttr ".s" -type "double3" 0.99999948567083474 1.0000006879352716 0.99999935235522419 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.058672776868350207 0.80927735028259629 -0.58448836337096766 0
		 -0.9071577940398492 0.20116400708822402 0.36959322888275403 0 0.41668110802496405 0.55190778215300862 0.72233881172542858 0
		 -45.386466878438732 98.051054752115164 23.413798093475002 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thumb_02_half_r" -p "thumb_02_r";
	rename -uid "50104FF7-4F60-5A9F-E487-2D8815F0DD1C";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.0000018297378119e-06 -8.0000006335012586e-06 4.0000047931698646e-06 ;
	setAttr ".r" -type "double3" 9.5416640443905487e-15 -3.1805546814635168e-15 3.1805546814635164e-15 ;
	setAttr ".s" -type "double3" 1 1.0000000000000002 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.0457449849891126 0.75995290887936373 -0.64836638764986898 0
		 0.47737462528905483 0.58677024940003641 0.65407502746179991 0 0.8775083267288577 -0.27959300904138068 -0.38962403136447582 0
		 -45.190101658758792 100.911999099946 22.224689197493984 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thumb_02_in_r" -p "thumb_02_half_r";
	rename -uid "5B896DA2-4298-D354-15DA-96AD7F7BADA0";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.97174865007400513 -1.4014673233032227 0.14115473628044128 ;
	setAttr ".r" -type "double3" -112.83617064970835 0.26370894683259205 -9.2413629678035765 ;
	setAttr ".s" -type "double3" 1.0000002498226344 1.0000010766838967 0.99999942525698393 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.1258521746010029 0.65713757848084042 -0.74319037449489889 0
		 -0.98821565793173383 -0.017239918042568192 0.15210112430021003 0 0.087138657688083987 0.75357318942073626 0.65156208686270045 0
		 -45.690809513221396 99.311710678344937 21.883076304073956 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thumb_02_mcp_r" -p "thumb_02_half_r";
	rename -uid "FB21BC07-45EE-1514-B11C-45B9D52645D7";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.6674225926399231 1.0775580406188965 0.12784288823604584 ;
	setAttr ".r" -type "double3" 91.627827311478157 -7.1697860202038193 -7.2481031287401434 ;
	setAttr ".s" -type "double3" 1.000000215175662 0.99999984363114769 1.0000002346371368 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.0047396858168247541 0.63963783592336887 -0.7686620873862573 0
		 0.87018237617229954 -0.38137153265436929 -0.31199050232708531 0 -0.49270685472974896 -0.66739758206520006 -0.55840925138304465 0
		 -44.59405083043265 102.01574386310503 22.44694796558181 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thumb_01_side_out_r" -p "thumb_01_r";
	rename -uid "35D3DBBC-430E-94E7-261E-BB8CE75E1F57";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.64728617668151855 0.96654099225997925 1.6289684772491455 ;
	setAttr ".r" -type "double3" 127.64955431758031 -8.8502974786444337 -0.65704863700524618 ;
	setAttr ".s" -type "double3" 0.99999985938807268 0.99999929097918361 1.0000013629716236 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.09904201339598151 0.41872833893181 -0.90269428741631197 0
		 0.51890080031012709 -0.75231680439674209 -0.40590635276952014 0 -0.84907845318533215 -0.50861169595909261 -0.14276781505340846 0
		 -44.256115817052944 103.12993364881687 18.802316123590753 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thumb_01_side_inn_r" -p "thumb_01_r";
	rename -uid "527FD4B6-4330-4A59-49B7-DB9E0B1D8925";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -4.4936518669128418 -1.3015028238296509 -1.6121538877487183 ;
	setAttr ".r" -type "double3" -69.640100968860366 65.813006876652906 -58.179335291155439 ;
	setAttr ".s" -type "double3" 1.0000005297762 0.99999994925870572 1.0000000413519914 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.9996954009692095 0.00075249561031803802 0.024690050304680855 0
		 0.015708871282087256 0.79074096252635873 0.61194922997201751 0 -0.019062936689935223 0.61215041572410966 -0.79051157845887388 0
		 -47.084773427646638 100.0922645983085 22.437517468935241 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "index_metacarpal_r" -p "hand_r";
	rename -uid "E5948078-4663-A8DC-E39E-0D9DCDA26C64";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -3.4445140361785747 0.38516682386398315 2.3793087005615163 ;
	setAttr ".r" -type "double3" 3.2877464546581714 7.3255016683865106 -0.60616237917610172 ;
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999967 0.99999999999999989 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.38282471693548581 0.58595958989830976 -0.71421046975626912 0
		 -0.60140250134155437 0.74492304281562782 0.28879870439880584 0 0.70125620673430589 0.31896868073293855 0.63757251605452758 0
		 -48.139100880562282 103.230999608392 19.700100530986685 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "index_01_r" -p "index_metacarpal_r";
	rename -uid "DB911DAB-4D2A-1325-F172-FC8F433053DA";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -5.8772053718566966 -0.043412361294045354 -0.24095164239406408 ;
	setAttr ".r" -type "double3" 9.541664044390555e-15 -3.5311250384401278e-31 23.372999646513961 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1.0000000000000002 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.11282515359989806 0.83339914156584305 -0.54103267512459574 0
		 -0.70392486618372341 0.45133673853211353 0.54843863031283946 0 0.70125620673430589 0.31896868073293855 0.63757251605452758 0
		 -50.531900895495319 99.677999863184866 23.731500561889256 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "index_02_r" -p "index_01_r";
	rename -uid "A4C118AC-478C-1EB0-9668-AC83FE6F57CD";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -4.079932689666748 5.0402059201815064e-06 3.2106661814523818e-05 ;
	setAttr ".r" -type "double3" 9.5416640443905582e-15 -1.5902773407317598e-15 14.892568419110976 ;
	setAttr ".s" -type "double3" 0.99999999999999956 0.99999999999999956 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.071878640927211662 0.9214016860637716 -0.38190626323391952 0
		 -0.70927652822793308 0.2219862915369494 0.66906568651710374 0 0.70125620673430589 0.31896868073293855 0.63757251605452758 0
		 -50.992200960814621 96.277799977819839 25.938900693876729 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "index_03_r" -p "index_02_r";
	rename -uid "38FD26EF-4B3A-6ACB-07C2-AFB5B3CA5E5A";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -2.5950763225555562 3.9602185992748673e-05 -3.5606819821509816e-06 ;
	setAttr ".r" -type "double3" 3.1805546814635168e-15 -4.4139062980501597e-32 12.516400997546972 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1.0000000000000002 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.22388412433854538 0.94761232662282568 -0.22783058903851844 0
		 -0.67684239774542487 0.017025250188002911 0.73593104939950804 0 0.70125620673430589 0.31896868073293855 0.63757251605452758 0
		 -50.80570098749827 93.886699934149348 26.930000821301533 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "index_03_half_r" -p "index_03_r";
	rename -uid "2B2A7A5B-4092-6AB7-522C-54A0F7063D1C";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 1.9999999523179213e-06 1.3886830885212476e-06 -7.0000006644477253e-06 ;
	setAttr ".r" -type "double3" -1.8758367286428835e-06 2.5905617880519892e-12 5.4294195583455073e-06 ;
	setAttr ".s" -type "double3" 1.0000000000000175 1.0000000017025463 0.99999999999997302 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.22388418847697847 0.94761232823617203 -0.22783051930077691 0
		 -0.67684240064103462 0.017025149977178685 0.73593105136814918 0 0.70125618457478722 0.31896868129032546 0.63757254014854536 0
		 -50.805707283980013 93.88669962023566 26.929996924607334 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "index_02_dip_r" -p "index_03_half_r";
	rename -uid "700A3B8D-4CA7-04D2-CB26-388D10707420";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.063992768526077271 0.85744428634643555 -0.10691262781620026 ;
	setAttr ".r" -type "double3" 77.961229518766899 -1.4327172507242201 7.2342861885211889 ;
	setAttr ".s" -type "double3" 0.99999886469119492 0.9999998378343754 1.000000341169732 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.28970469162325824 0.94989235223784152 -0.11736030099317964 0
		 0.55896673898981852 0.26744955900666417 0.78487361651442333 0 0.77693468057954751 0.16178132907270948 -0.60844062095282603 0
		 -51.475362043681784 93.927836294273234 27.478272738372358 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "index_03_in_r" -p "index_03_half_r";
	rename -uid "8109BFA2-4342-B489-5434-ECB8E525A3BF";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.010552272200584412 -0.81961327791213989 0.13341408967971802 ;
	setAttr ".r" -type "double3" -98.671621432824764 -0.93254447072833979 -1.4499548985429964 ;
	setAttr ".s" -type "double3" 0.99999984134809161 0.99999938823119439 1.0000002475590193 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.19524529894342624 0.95194383978954966 -0.2359700867178802 0
		 -0.593603328334258 -0.30622728082966411 -0.74421684851032766 0 -0.78071391811872204 -0.005232217463166676 0.62486710619088637 0
		 -50.155038322965162 93.905301034278423 26.414283352982125 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "index_02_half_r" -p "index_02_r";
	rename -uid "7AE79A61-4D2C-AFC5-E33C-99907A916CF4";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.9999519998445976e-06 -8.0000317552730849e-06 8.8277698022665163e-05 ;
	setAttr ".r" -type "double3" 2.1845999356363466e-05 -5.2792433469137787e-05 -1.8984730893664882e-11 ;
	setAttr ".s" -type "double3" 0.99999999999994282 0.99999999999996114 1.0000003189687943 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.071877994788456995 0.92140197996163942 -0.38190567577328177 0
		 -0.70927626084962436 0.22198641315445225 0.66906592961375599 0 0.7012567670782488 0.31896784885242202 0.63757281620463635 0
		 -50.992133668807334 96.277830045305848 25.93895009715731 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "index_02_in_r" -p "index_02_half_r";
	rename -uid "18D66935-431E-455D-94A6-708041CFC63D";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.26480862498283386 -0.85484540462493896 0.19481898844242096 ;
	setAttr ".r" -type "double3" -92.660894984769087 -2.7325308733190075 5.7575742354492814 ;
	setAttr ".s" -type "double3" 0.9999999649437874 0.999999410916801 1.000000484611522 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.1090760467929137 0.95316194515166319 -0.28210752146668538 0
		 -0.67407096324396043 -0.27950555513126318 -0.68374296201960028 0 -0.73056898879164534 0.11558059126148672 0.67298666415805908 0
		 -50.230160069643432 95.90621178242057 25.592345369821913 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "index_02_pip_r" -p "index_02_half_r";
	rename -uid "22AC2CFC-4AC3-2A32-42C5-AD87BC784E8D";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.069248147308826447 1.0913618803024292 -0.043780222535133362 ;
	setAttr ".r" -type "double3" 88.769438389269141 -1.2332642187740592 -1.48752049014733 ;
	setAttr ".s" -type "double3" 1.0000003586884676 0.99999977029710363 1.0000000578323605 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.038336101768563696 0.92198227808247102 -0.38533068898740913 0
		 0.68681528082992649 0.30440377646116934 0.66001764282233122 0 0.72582041326475544 -0.23934840410103386 -0.64490091107177039 0
		 -51.791934501847635 96.442327691124348 26.667676328865106 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "index_01_half_r" -p "index_01_r";
	rename -uid "F1B47BAD-498E-D6B4-4392-90987E52B054";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 6.0000013633043636e-06 -6.0000007096050467e-06 -8.0000022997239739e-06 ;
	setAttr ".r" -type "double3" 3.1805546814635195e-15 0 -1.5902773407317596e-14 ;
	setAttr ".s" -type "double3" 0.99999999999999933 0.99999999999999922 0.99999999999999989 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.11282515359989799 0.83339914156584249 -0.54103267512459541 0
		 -0.70392486618372285 0.4513367385321132 0.54843863031283901 0 0.70125620673430578 0.31896868073293849 0.63757251605452747 0
		 -50.53190160504581 99.677999603809923 23.7314889244787 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "index_01_mcp_r" -p "index_01_half_r";
	rename -uid "792D0EB4-4665-D5CD-60FA-06B7E3A04310";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.29781818389892578 1.2285317182540894 -0.24917475879192352 ;
	setAttr ".r" -type "double3" 91.579147308915353 2.5197647658191893 -0.6370337136049401 ;
	setAttr ".s" -type "double3" 1.0000000313653707 1.0000005797359872 1.0000005936606235 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.089697805771877512 0.81350560256073767 -0.57459812127498644 0
		 0.72497739778668779 0.34224987749294233 0.59772397770778685 0 0.68290792935379241 -0.47018517179230779 -0.55907410204189689 0
		 -51.537829594241401 100.40120357743024 24.085266830698021 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "index_01_palm_r" -p "index_01_half_r";
	rename -uid "CD22EF36-40AA-376B-BA54-F0A66E4C5B7F";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.50060009956359863 -1.8029539585113525 0.63873130083084106 ;
	setAttr ".r" -type "double3" -95.419720693586257 3.0059028289440426 -20.743098961040975 ;
	setAttr ".s" -type "double3" 1.0000005583202496 0.99999973982171497 0.99999956766612896 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.31756549564504793 0.60194432486760896 -0.73267748865118287 0
		 -0.65728175789037546 -0.41719270917940493 -0.62763876059050339 0 -0.68347079719052539 0.68089146442544446 0.26316082229839299 0
		 -48.871323475047575 98.650795831576616 23.420757858543656 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "index_metacarpal_slide_r" -p "index_metacarpal_r";
	rename -uid "A4A08735-47C6-6757-8F4E-B493FE92AFA3";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -2.7878012657165527 1.1705087423324585 0.049513500183820724 ;
	setAttr ".r" -type "double3" 86.264255769270534 -2.3790454569159842 5.9557906123471573 ;
	setAttr ".s" -type "double3" 1.0000002304809972 0.9999994561542257 0.99999972901895107 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.34719116480373718 0.6727624097920829 -0.65333719931978607 0
		 0.64441481299958026 0.33498606029305783 0.68739566517748618 0 0.68131284750514487 -0.65967789875903959 -0.31723387547874843 0
		 -49.875565347142462 102.48519291182743 22.060787237725179 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "weapon_r" -p "hand_r";
	rename -uid "9378FB37-4A94-2B82-0ECC-41A4B007ECBF";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -1.1633833646774292 -1.3170545101165771 -0.51951736211776733 ;
	setAttr ".r" -type "double3" -11.617611866448334 -15.808370499724774 8.5170885216315746 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.51015706085696033 0.78377149596726137 -0.35417794308374112 0
		 -0.79058850044401563 0.58949099082372414 0.16574134880393651 0 0.33868805149203529 0.19545488954463586 0.92037372296780762 0
		 -47.768320898672435 102.63395111216923 15.698805434373785 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "wrist_inner_r" -p "hand_r";
	rename -uid "9769BE62-4DDF-4BBF-0452-1C83883E77BF";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.30493739247322083 -2.5539579391479492 0.31007054448127747 ;
	setAttr ".r" -type "double3" -90.000000000000014 -3.1805546814635183e-15 7.9513867036587935e-15 ;
	setAttr ".s" -type "double3" 0.99999999999999978 1 0.99999999999999867 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.45776606563377281 0.63486683690677326 -0.62241009676110315 0
		 -0.61136593196945987 -0.28350409584970859 -0.73882144315358977 0 -0.64550904438380263 0.71872771411183733 0.2583574008738313 0
		 -45.790559348445576 102.91233406208943 15.07826194915911 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "wrist_outer_r" -p "hand_r";
	rename -uid "CDB923EE-4B43-8871-3859-EC81F52B676D";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.1662830263376236 2.3569519519805908 0.57057046890258789 ;
	setAttr ".r" -type "double3" 89.999999999999972 3.1805546814635183e-15 1.5902773407317592e-15 ;
	setAttr ".s" -type "double3" 0.99999999999999956 1.0000000000000002 0.99999999999999878 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.4577660656337727 0.63486683690677304 -0.62241009676110304 0
		 0.61136593196945976 0.28350409584970881 0.73882144315358989 0 0.64550904438380285 -0.71872771411183745 -0.25835740087383113 0
		 -49.017044037416454 106.21663168111512 16.832787141126889 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "lowerarm_correctiveRoot_r" -p "lowerarm_r";
	rename -uid "5ED4E539-4F24-B697-EC59-13906D67EFE3";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.00013793800727768257 -0.00010195004278301667 7.257988907838353e-05 ;
	setAttr ".r" -type "double3" 2.9705236782145141e-05 1.5155660414102206e-05 5.6811388451912986e-05 ;
	setAttr ".s" -type "double3" 1.0000009758984074 0.99999988309838617 0.99999978553530289 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.46829821014083106 0.60274542714915591 -0.64606244916992606 0
		 0.33700769928656149 0.55407210998868572 0.76120278096644589 0 0.81677580297931862 -0.57419730309224715 0.056341067257649896 0
		 -35.006774573469428 120.8916392642721 -1.9070369912489469 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "lowerarm_in_r" -p "lowerarm_correctiveRoot_r";
	rename -uid "19887069-4B28-3067-73AB-14BD61602981";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.90344977378845215 -0.045640774071216583 5.8869633674621582 ;
	setAttr ".r" -type "double3" 179.99996719389964 -1.1454053957610994e-05 -5.6811506273049005e-05 ;
	setAttr ".s" -type "double3" 0.99999902410255859 1.0000001169016233 1.0000002200988787 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.46829758225290791 0.60274417475444231 -0.64606256218395375 0
		 -0.33700773535824913 -0.5540731011820681 -0.76120219709035408 0 -0.81677608209502284 0.57419723271969969 -0.056341644658390415 0
		 -30.636910546181362 116.94152227547139 -1.0264161028121286 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "lowerarm_out_r" -p "lowerarm_correctiveRoot_r";
	rename -uid "2BBB637B-4C9A-B3C1-4839-2FAC4A9231C5";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.5235443115234375 -2.2767400741577148 -3.3924446105957031 ;
	setAttr ".r" -type "double3" -3.2806100338739227e-05 -1.1454053963972108e-05 -5.6811506269868451e-05 ;
	setAttr ".s" -type "double3" 0.99999902410255859 1.000000116901623 1.0000002200988787 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.46829758225290802 0.60274417475444231 -0.64606256218395364 0
		 0.33700773535824946 0.55407310118206754 0.76120219709035419 0 0.81677608209502262 -0.57419723271970002 0.056341644658390075 0
		 -38.790095042632842 121.26252969410092 -3.4929894970571613 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "lowerarm_fwd_r" -p "lowerarm_correctiveRoot_r";
	rename -uid "51AE93BA-4BFA-7B92-BF20-9C9AE8DCA83A";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -1.7487281560897827 6.5995578765869141 -1.4417183399200439 ;
	setAttr ".r" -type "double3" 89.999967193899636 -1.1454053957610995e-05 -5.6811506273049019e-05 ;
	setAttr ".s" -type "double3" 0.99999902410255781 1.0000002200988791 1.0000001169016228 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.46829758225290752 0.60274417475444186 -0.64606256218395319 0
		 0.81677608209502317 -0.57419723271970002 0.05634164465839047 0 -0.33700773535824896 -0.55407310118206787 -0.76120219709035375 0
		 -34.779159677450295 124.3220631051357 4.1651244630577766 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "lowerarm_bck_r" -p "lowerarm_correctiveRoot_r";
	rename -uid "A237F34E-454D-3C45-6525-03B1C1AEF29E";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -1.401767373085022 -5.5079455375671387 1.5861266851425171 ;
	setAttr ".r" -type "double3" -90.000032806100336 -1.1454053963972099e-05 -5.6811506269868437e-05 ;
	setAttr ".s" -type "double3" 0.99999902410255781 1.0000002200988793 1.0000001169016228 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.46829758225290763 0.60274417475444186 -0.64606256218395308 0
		 -0.81677608209502317 0.57419723271970047 -0.056341644658390137 0 0.33700773535824918 0.55407310118206754 0.76120219709035397 0
		 -36.22392988184594 116.08418171954415 -5.1047071193882081 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "upperarm_twist_01_r" -p "upperarm_r";
	rename -uid "E44ED1B6-44E3-6191-DD28-4F8F92E66ABA";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -9.2568979263305522 1.0202637897194222e-05 -0.00010078256310919187 ;
	setAttr ".r" -type "double3" 2.6828754950018744e-10 -2.153331239563208 -0.32660888591551801 ;
	setAttr ".s" -type "double3" 1.0000000000000002 0.99999999999999978 1.0000000000000002 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.60649254765026761 0.79463176670612623 -0.026965626011451752 0
		 -0.029307966948783556 0.056235375135533512 0.99798728732218578 0 0.79454882336960109 -0.60448154473471449 0.057395377489094922 0
		 -24.342249087200909 136.01932912929374 -2.3405260850142464 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "upperarm_twist_02_r" -p "upperarm_r";
	rename -uid "D4D6DE69-4D30-E5B2-E24E-DABA94A0900B";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -18.513795852661133 2.0405275791723909e-05 -0.00020156512620417288 ;
	setAttr ".r" -type "double3" 1.987846675914698e-15 1.0597707590970231e-14 -1.1927080055488186e-15 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1 1.0000000000000002 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.57603356970190356 0.81709064454343172 -0.023413781755254943 0
		 -0.032592100702963554 0.051578494510997164 0.99813697150027847 0 0.81677602899953594 -0.57419729841194711 0.056341644883428695 0
		 -29.674615693378339 128.45566283150771 -2.1237825918617612 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "upperarm_tricep_r" -p "upperarm_twist_02_r";
	rename -uid "0C3E6CDD-43E4-D14D-C6B3-CE9A2F2BC8B4";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 0.33336472511291504 -6.2225637435913086 0.11083412170410156 ;
	setAttr ".r" -type "double3" -94.854197563584748 3.8809440809733258 1.5248567845770102 ;
	setAttr ".s" -type "double3" 1.0000001976043333 0.99999991209159322 0.99999976127140788 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.51836167516071441 0.85516146230623957 -0.00066507107803970809 0
		 -0.84670188330737439 0.51312441487732885 -0.14070920312381349 0 -0.11998778188884193 0.073501349566421181 0.99005050697031816 0
		 -29.189253342793986 128.34346090647077 -8.3363142740500997 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "upperarm_bicep_r" -p "upperarm_twist_02_r";
	rename -uid "C15A0794-4FFF-F983-45C2-978A9722A8FE";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -0.67768669128417969 6.1670198440551758 0.69556653499603271 ;
	setAttr ".r" -type "double3" 85.14580243641538 3.8809440809733191 1.5248567845770242 ;
	setAttr ".s" -type "double3" 1.0000001976043333 0.99999991209159345 0.99999976127140822 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.51836167516071452 0.85516146230623957 -0.00066507107803946653 0
		 0.84670188330737484 -0.51312441487732929 0.14070920312381122 0 0.11998778188884011 -0.073501349566419807 -0.99005050697031893 0
		 -29.697860036733832 127.82062455004315 4.0868044894613043 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "belt_pouch_l" -p "spine_02";
	rename -uid "7585B3D2-4AF8-809F-AEE4-78A1980B3680";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 5.2845702171325684 -8.2873802185058594 -13.100000381469727 ;
	setAttr ".r" -type "double3" 82.640247583389282 90 0 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1.0000003443502778 1.0000003443502776 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 1.0000000000000002 0 0 0 0 1.0000003443502703 -1.2298812596123199e-07 0
		 0 1.2298812596123199e-07 1.0000003443502701 0 13.100000381469727 110.42003395133672 12.220000343070598 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "belt_flask_l" -p "spine_02";
	rename -uid "9F9BB21A-4F34-6A21-2A70-8F83DEA422BD";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -3.4642915725708008 2.4604427814483643 -19.420000076293945 ;
	setAttr ".r" -type "double3" 82.640247583389282 90 0 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1.0000003443502778 1.0000003443502776 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 1.0000000000000002 0 0 0 0 1.0000003443502703 -1.2298812596123199e-07 0
		 0 1.2298812596123199e-07 1.0000003443502701 0 19.420000076293945 103.12003414510801 0.44000523769227273 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "belt_bottleUpper_l" -p "spine_02";
	rename -uid "1D6CB05D-4D6C-B9D1-3868-5DAEFC6A658B";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 4.265192985534668 -0.16101375222206116 -16.729999542236328 ;
	setAttr ".r" -type "double3" 82.640247583389282 90 0 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1.0000003443502778 1.0000003443502776 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 1.0000000000000002 0 0 0 0 1.0000003443502703 -1.2298812596123199e-07 0
		 0 1.2298812596123199e-07 1.0000003443502701 0 16.729999542236328 110.45003307763199 4.0300026668155233 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "belt_bottleLower_l" -p "spine_02";
	rename -uid "FEE4DEF9-41E7-DA09-FE2D-8DA73F1E9866";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -3.3590171337127686 -2.6481573581695557 -19.299999237060547 ;
	setAttr ".r" -type "double3" 82.640247583389282 90 0 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1.0000003443502778 1.0000003443502776 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 1.0000000000000002 0 0 0 0 1.0000003443502703 -1.2298812596123199e-07 0
		 0 1.2298812596123199e-07 1.0000003443502701 0 19.299999237060547 102.5700355153916 5.520003229944944 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thigh_r" -p "pelvis";
	rename -uid "4DB70833-47A7-3983-314D-71AE23A8E479";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -2.3657262325286723 -0.11948779225349782 9.9690914154052734 ;
	setAttr ".r" -type "double3" 8.4085386612241084 -3.1255399000842652 176.43986665923373 ;
	setAttr ".s" -type "double3" 1 0.99999999999999989 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.054523910657437981 -0.99851165534365671 0.0012717348352381946 0
		 -0.14601293308005975 0.0092329884397982023 0.98923959448549603 0 -0.98777900693423204 0.053751521535134156 -0.14629903414814571 0
		 -9.9690914154052734 93.543381742615168 2.550023234662302 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "calf_r" -p "thigh_r";
	rename -uid "07B58B24-48DA-FCD9-6EE0-DDADD297F58A";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 43.341262817382777 -2.5757174171303632e-14 1.0658141036401503e-14 ;
	setAttr ".r" -type "double3" -6.3611093629270351e-15 -4.6714396883995417e-15 -5.0048445558743904 ;
	setAttr ".s" -type "double3" 0.99999999999999967 0.99999999999999989 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.041577864212587176 -0.9955101408023912 -0.085034350512737847 0
		 -0.15021289780688588 -0.07791234492852539 0.98557889173835111 0 -0.98777900693423204 0.053751521535134156 -0.14629903414814571 0
		 -12.332226557040798 50.266625662145813 2.6051418283903547 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "foot_r" -p "calf_r";
	rename -uid "C4B29AC9-444F-DA75-7DA7-3E99097C2C33";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 42.217948913574233 1.1102230246251565e-16 1.0658141036401503e-14 ;
	setAttr ".r" -type "double3" -0.0046626083855055749 3.0812019613373725 2.6641047060062926 ;
	setAttr ".s" -type "double3" 0.99999999999999989 1.0000000000000002 1.0000000000000002 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.0046495256007424712 -0.99950197930304507 -0.031211781124816901 0
		 -0.14803750047914047 -0.031556184277057628 0.98847817663606585 0 -0.98897081876240256 2.4559475175288392e-05 -0.14811049602663431 0
		 -14.087558704303341 8.2382293948053729 -0.98483403745537856 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ball_r" -p "foot_r";
	rename -uid "EC68BCA5-4027-C66D-F5DE-DF822CEBE46C";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 7.0094366073608354 15.237594604492184 -0.53894561529159546 ;
	setAttr ".r" -type "double3" 6.9773418324605905e-14 -6.5201370970002121e-14 -90.000000000000014 ;
	setAttr ".s" -type "double3" 0.99999999999999967 1 0.99999999999999978 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.14803750047914041 0.031556184277057836 -0.98847817663606552 0
		 0.0046495256007425042 -0.99950197930304507 -0.031211781124817119 0 -0.98897081876240234 2.4559475175288385e-05 -0.14811049602663429 0
		 -15.777702081490759 0.75143005244908334 13.938242194727604 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "calf_twist_02_r" -p "calf_r";
	rename -uid "835CAF30-4BB9-6E7D-4424-DEB1C36094CE";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 14.072649955749512 5.773159728050814e-15 0.037728950381278992 ;
	setAttr ".r" -type "double3" -0.0046559128746443803 0.25816272471228918 2.6643342814062052 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.044064310719182986 -0.9982877876458025 -0.038468552846355808 0
		 -0.14803750057573389 -0.031556185440510885 0.98847817658445725 0 -0.98799961282590232 0.049251397926289034 -0.14639352737800082 0
		 -12.954605151152514 36.259187911723771 1.4029634704098874 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "calf_twist_01_r" -p "calf_r";
	rename -uid "7C30BDB0-445C-97A1-2D1F-0AAE592AAD68";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 28.145299911499023 7.1054273576010019e-15 0.075457900762557983 ;
	setAttr ".r" -type "double3" -0.0046559128746443803 0.25816272471228918 2.6643342814062052 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.044064310719182986 -0.9982877876458025 -0.038468552846355808 0
		 -0.14803750057573389 -0.031556185440510885 0.98847817658445725 0 -0.98799961282590232 0.049251397926289034 -0.14639352737800082 0
		 -13.576983745264229 22.251750161301725 0.20078511242941577 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thigh_twist_01_r" -p "thigh_r";
	rename -uid "1C9C72AB-4D19-46F7-E3C5-48A35A7EF188";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 14.447087287902832 6.2172489379008766e-15 -3.5527136788005009e-15 ;
	setAttr ".r" -type "double3" -2.0648993424342083e-10 0.25820470285919306 -1.3073006136480441 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.046726521766803503 -0.99869449405102118 -0.020638306998206308 0
		 -0.14721887520437613 -0.013550178981220882 0.98901111997445978 0 -0.98799961282742144 0.04925139796749585 -0.14639352735388472 0
		 -10.756803111951093 79.117796699877005 2.5683960988340617 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thigh_twist_02_r" -p "thigh_r";
	rename -uid "82C47BDF-4609-ACE9-21CF-15A1022ACC1E";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 28.894174575805664 7.9936057773011271e-15 -3.5527136788005009e-14 ;
	setAttr ".r" -type "double3" -2.0648993424342083e-10 0.25820470285919306 -1.3073006136480441 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.046726521766803503 -0.99869449405102118 -0.020638306998206308 0
		 -0.14721887520437613 -0.013550178981220882 0.98901111997445978 0 -0.98799961282742144 0.04925139796749585 -0.14639352735388472 0
		 -11.544514808496883 64.692211657138856 2.586768963005821 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thigh_l" -p "pelvis";
	rename -uid "0EDC2E2F-4C6C-3E92-8AF0-009005699BCA";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -2.3657112121582031 -0.11004376411438344 -9.969202995300293 ;
	setAttr ".r" -type "double3" 8.4085386612241031 -3.1255399000842647 -3.5601333407662921 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.05452391065743796 0.99851165534365638 -0.0012717348352376742 0
		 -0.14601293308005966 -0.0092329884397976889 -0.98923959448549603 0 -0.98777900693423215 -0.053751521535134204 0.1462990341481456 0
		 9.969202995300293 93.542798291234817 2.5405972345779255 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "calf_l" -p "thigh_l";
	rename -uid "0F0ADDB5-4C5E-A930-61B2-FAB0A404E5B8";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -43.341308593749993 6.2172489379008766e-15 5.3290705182007514e-15 ;
	setAttr ".r" -type "double3" -3.1805546814635187e-15 0 -5.0048445558743548 ;
	setAttr ".s" -type "double3" 0.99999999999999967 0.99999999999999967 0.99999999999999989 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.041577864212587252 0.99551014080239086 0.085034350512737736 0
		 -0.15021289780688574 0.077912344928525237 -0.98557889173835078 0 -0.98777900693423204 -0.053751521535134197 0.14629903414814557 0
		 12.33234063284236 50.265996502529269 2.5957158865213779 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "foot_l" -p "calf_l";
	rename -uid "B35DCCE2-4B54-9002-A823-A6ABD50EE52C";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -42.217914581298842 -3.5527136788005009e-15 5.3290705182007514e-15 ;
	setAttr ".r" -type "double3" -0.0046626083855039946 3.0812019613373756 2.6641047060062952 ;
	setAttr ".s" -type "double3" 1.0000000000000004 1.0000000000000011 1.0000000000000004 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.0046495256007424504 0.9995019793030453 0.031211781124816786 0
		 -0.14803750047914047 0.031556184277057475 -0.9884781766360663 0 -0.98897081876240278 -2.455947517530227e-05 0.14811049602663423 0
		 14.087671352642205 8.2376344133171457 -0.99425705990160473 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ball_l" -p "foot_l";
	rename -uid "4B59709F-4B7E-F397-D03E-94AC18B2BEFE";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -7.0094366073608327 -15.237588882446284 0.53888744115829468 ;
	setAttr ".r" -type "double3" 9.0447023754118737e-15 -6.3611093629270367e-15 -90.000000000000014 ;
	setAttr ".s" -type "double3" 0.99999999999999956 1.0000000000000002 0.99999999999999978 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.14803750047914041 -0.031556184277057683 0.98847817663606585 0
		 0.0046495256007424842 0.99950197930304552 0.031211781124817012 0 -0.98897081876240256 -2.4559475175302263e-05 0.1481104960266342 0
		 15.777871415272493 0.75083525295552001 13.928804899964147 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "calf_twist_02_l" -p "calf_l";
	rename -uid "D7E4F1B5-4947-3EFD-3E31-2A8E8293F00D";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -14.072638511657715 2.2204460492503131e-15 1.9539925233402755e-14 ;
	setAttr ".r" -type "double3" -0.0046559128746443803 0.25816272471228918 2.6643342814062052 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.044064310719183056 0.99828778764580217 0.038468552846355711 0
		 -0.14803750057573375 0.031556185440510753 -0.98847817658445691 0 -0.98799961282590232 -0.049251397926289076 0.14639352737800068 0
		 12.917450885992871 36.256542156327747 1.3990582106820244 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "calf_twist_01_l" -p "calf_l";
	rename -uid "CE481281-4438-BA8D-5CB7-C797E5D62970";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -28.14527702331543 5.0670109885686543e-06 -0.075448110699653625 ;
	setAttr ".r" -type "double3" -0.0046559128746443803 0.25816272471228918 2.6643342814062052 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.044064310719183056 0.99828778764580217 0.038468552846355711 0
		 -0.14803750057573375 0.031556185440510753 -0.98847817658445691 0 -0.98799961282590232 -0.049251397926289076 0.14639352737800068 0
		 13.577086437874986 22.251143655655994 0.19135755517993314 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thigh_twist_01_l" -p "thigh_l";
	rename -uid "C060D832-4172-437E-7448-79B48A09D85B";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -14.447102546691895 -1.7763568394002505e-15 3.5527136788005009e-15 ;
	setAttr ".r" -type "double3" -2.0648993424342083e-10 0.25820470285919306 -1.3073006136480441 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.046726521766803482 0.99869449405102084 0.020638306998206825 0
		 -0.14721887520437604 0.013550178981221385 -0.98901111997445978 0 -0.98799961282742155 -0.049251397967495898 0.14639352735388461 0
		 10.756915523814962 79.117198012417944 2.5589701181548068 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thigh_twist_02_l" -p "thigh_l";
	rename -uid "349CC11D-48DE-A54B-D66D-A09A84DF58F5";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -28.894205093383789 -2.2688980152452132e-06 -8.0748641266836785e-06 ;
	setAttr ".r" -type "double3" -2.0648993424342083e-10 0.25820470285919306 -1.3073006136480441 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.046726521766803482 0.99869449405102084 0.020638306998206825 0
		 -0.14721887520437604 0.013550178981221385 -0.98901111997445978 0 -0.98799961282742155 -0.049251397967495898 0.14639352735388461 0
		 11.544636359799362 64.691598188585999 2.5773440648706134 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ik_hand_root" -p "root";
	rename -uid "C06D8973-47AD-3E2B-8C4A-21A427CDA380";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 0 -1 0 0 1 0 0 0 0 0 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ik_hand_gun" -p "ik_hand_root";
	rename -uid "9302943E-46DD-910F-8116-87A8EB47B58A";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -47.768318176269531 -15.69880485534668 104.4664306640625 ;
	setAttr ".r" -type "double3" 68.473107478131155 -39.410111911239156 53.666512015145315 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.4577659957796768 0.63486688008580838 -0.62241010409371789 0
		 -0.64550907761389864 0.71872766733298965 0.25835744798269888 0 0.61136594918746878 0.28350411774821038 0.73882142050289401 0
		 -47.768318176269531 104.4664306640625 15.69880485534668 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ik_hand_r" -p "ik_hand_gun";
	rename -uid "7DB3ED67-4711-1683-7647-3A8B30DC4B57";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -7.1054273576010019e-15 0 7.1054273576010019e-15 ;
	setAttr ".r" -type "double3" 2.2263882770244617e-14 -1.7493050748049341e-14 -3.1805546814635203e-15 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.4577659957796768 0.63486688008580838 -0.62241010409371789 0
		 -0.64550907761389864 0.71872766733298965 0.25835744798269888 0 0.61136594918746878 0.28350411774821038 0.73882142050289401 0
		 -47.768318176269531 104.4664306640625 15.698804855346689 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ik_hand_l" -p "ik_hand_gun";
	rename -uid "41AC6A99-471F-B132-2AC5-AB8DF44E028E";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 43.733570098876953 -61.669849395751953 58.408111572265625 ;
	setAttr ".r" -type "double3" -107.73758596138391 -34.036790747396616 -134.50699481505313 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.45776611850929977 -0.63486684526340853 0.62241004934867217 0
		 -0.64550905383748747 -0.71872771643705491 -0.25835737078513565 0 0.6113658823967536 -0.28350407124142579 -0.73882149361721672 0
		 47.76860126070882 104.46653900739913 15.698887991063721 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ik_foot_root" -p "root";
	rename -uid "A04C8527-4734-FFBF-3DA0-40B49711F3B0";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 0 -1 0 0 1 0 0 0 0 0 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ik_foot_l" -p "ik_foot_root";
	rename -uid "E831B50A-4198-4B21-9A89-B88AAD58BA64";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 14.087671279907227 0.99425750970840454 8.2376375198364258 ;
	setAttr ".r" -type "double3" 90.044595639783225 -88.191663071784689 -81.527131053351198 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.0046495233472999553 0.99950197930433915 0.031211781419062307 0
		 -0.14803749178976852 0.031556184234515013 -0.98847817793877046 0 -0.98897082007369508 -2.4561468945583087e-05 0.14811048727047357 0
		 14.087671279907227 8.2376375198364258 -0.99425750970840454 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ik_foot_r" -p "ik_foot_root";
	rename -uid "7D4F1448-46C1-D321-54AD-6B99FADE0D67";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -14.087558746337891 0.98483455181121826 8.2382316589355469 ;
	setAttr ".r" -type "double3" -89.955404360215965 88.191663071784689 81.527131053351198 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 0.0046495233472996222 -0.99950197930433926 -0.031211781419062251 0
		 -0.14803749178978248 -0.031556184234514909 0.98847817793876858 0 -0.98897082007369319 2.4561468946249221e-05 -0.14811048727048753 0
		 -14.087558746337891 8.2382316589355469 -0.98483455181121826 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "interaction" -p "root";
	rename -uid "54E8D3F9-456A-1699-549F-79B14799331D";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 0 -1 0 0 1 0 0 0 0 0 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "center_of_mass" -p "root";
	rename -uid "AB577853-4F05-DD18-D1B0-66A0177D4335";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 0 -1 0 0 1 0 0 0 0 0 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "camera_root" -p "root";
	rename -uid "3EE36FA3-4ACB-47C8-4007-21AF370173A5";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 2.8421709430404007e-14 0 168 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 0 -1 0 0 1 0 0 2.8421709430404007e-14 168 0 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "camera_bone" -p "camera_root";
	rename -uid "C86BED50-4FA4-EA6E-CE61-749D3D660ACD";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 0 -3 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 0 -1 0 0 1 0 0 2.8421709430404007e-14 165 0 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode transform -n "MainHero_Cape";
	rename -uid "CCD6BFBF-4BC4-63F7-48A4-04BFA01F5F33";
createNode transform -n "Cape" -p "MainHero_Cape";
	rename -uid "3A683EA7-4615-6AF9-345E-5AA1809905FE";
	setAttr -l on ".tx";
	setAttr -l on ".ty";
	setAttr -l on ".tz";
	setAttr -l on ".rx";
	setAttr -l on ".ry";
	setAttr -l on ".rz";
	setAttr -l on ".sx";
	setAttr -l on ".sy";
	setAttr -l on ".sz";
	setAttr ".it" no;
createNode mesh -n "CapeShape" -p "Cape";
	rename -uid "980831BF-41C4-84EE-EE83-5E89FD77A4F9";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr ".ndt" 0;
	setAttr ".vcs" 2;
createNode mesh -n "CapeShapeOrig" -p "Cape";
	rename -uid "78C9504C-4C4E-9157-AB44-B182DEA8E852";
	setAttr -k off ".v";
	setAttr ".io" yes;
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 1174 ".uvst[0].uvsp";
	setAttr ".uvst[0].uvsp[0:249]" -type "float2" 0.28059486 0.078772523 0.35801876
		 0.078333147 0.37702206 0.031447712 0.29199073 0.05099915 0.3177318 0.038685232 0.34071091
		 0.019560287 0.4144986 0.035802573 0.33305946 0.72533047 0.35361508 0.7456032 0.32293707
		 0.74686068 0.38028324 0.73157942 0.3801997 0.7455883 0.34007636 0.70811743 0.37588495
		 0.71287501 0.65556926 0.73862016 0.63435638 0.75688022 0.62394786 0.73734587 0.61741769
		 0.75390762 0.67334408 0.76757485 0.69780672 0.75435877 0.69435084 0.774589 0.71341646
		 0.7685225 0.71129596 0.7824477 0.7313416 0.77976942 0.72137636 0.79074132 0.74442512
		 0.79075587 0.48831841 0.90365863 0.48784396 0.91359448 0.46337786 0.90717703 0.433667
		 0.90850276 0.36199194 0.91828698 0.39556292 0.90990692 0.36390942 0.90922898 0.33767262
		 0.90776014 0.31602836 0.9039399 0.26693606 0.91910994 0.29571488 0.89826471 0.22170435
		 0.92324561 0.25705731 0.88743395 0.23648985 0.87298405 0.16857801 0.87181324 0.22715074
		 0.86305779 0.21756208 0.85299402 0.20960125 0.84296495 0.15767926 0.83215725 0.20916341
		 0.83279902 0.20960125 0.82184535 0.17359644 0.8074761 0.21310455 0.81340212 0.21980865
		 0.80412155 0.25278261 0.77041221 0.25316957 0.7553547 0.26525533 0.75972736 0.28820577
		 0.75204343 0.26931703 0.74354261 0.24590603 0.73778397 0.22056177 0.76173007 0.26513329
		 0.72595596 0.24176921 0.71996844 0.25649592 0.70735675 0.26752067 0.69451195 0.27420598
		 0.68098468 0.34462881 0.69292802 0.40528896 0.69947445 0.31392264 0.6728937 0.40570506
		 0.68332946 0.37354058 0.64890438 0.43476215 0.6520319 0.46327904 0.6695205 0.40398481
		 0.63368595 0.43442214 0.63547689 0.49357849 0.6380676 0.58480495 0.6244601 0.46092132
		 0.60538852 0.5559026 0.60846311 0.49145252 0.59140307 0.62161678 0.59352708 0.48574862
		 0.56161636 0.64145827 0.52207994 0.47986835 0.52005351 0.70765924 0.55087918 0.68912143
		 0.46112779 0.80130178 0.56876051 0.82116205 0.52158958 0.95407933 0.47746679 0.94829947
		 0.4943237 0.8427214 0.43876565 0.91100085 0.45557797 0.95789063 0.46432298 0.9133631
		 0.43988565 0.91634148 0.42370319 0.91980976 0.40761173 0.85168684 0.36989087 0.9254083
		 0.39129764 0.93990773 0.35705364 0.94779891 0.33869809 0.86364466 0.28117344 0.9525395
		 0.32049313 0.956792 0.30280709 0.9619379 0.28541622 0.91334093 0.2280926 0.9675681
		 0.26777849 0.97305512 0.249787 0.97713345 0.23151067 0.97822255 0.21101852 0.91149151
		 0.20382795 0.8878597 0.205625 0.81789148 0.20872404 0.8905322 0.19248344 0.89785254
		 0.13953327 0.86005688 0.10242546 0.90244997 0.11928944 0.906358 0.097851746 0.89886612
		 0.079776324 0.8941496 0.063576959 0.84443367 0.018135486 0.88233817 0.036122721 0.88718116
		 0.014722798 0.81205475 0.05511051 0.75151467 0.019115645 0.76442975 0.057705857 0.69639325
		 0.02158941 0.66867942 0.050505985 0.65396065 0.030360427 0.61594057 0.040769264 0.57233167
		 0.072639316 0.56652707 0.054504953 0.61168361 0.092073768 0.73970264 0.12600175 0.5746035
		 0.095937818 0.53836936 0.097134471 0.48640934 0.044326056 0.5220806 0.047487851 0.45046434
		 0.040326081 0.46169811 0.11213943 0.42287746 0.16289878 0.3601101 0.13301201 0.28970608
		 0.10821498 0.24811803 0.09872064 0.24557941 0.084968358 0.24331255 0.066706367 0.26651105
		 0.063347913 0.20696874 0.08601699 0.20947969 0.063427359 0.16555014 0.085712306 0.16610856
		 0.06198138 0.1630802 0.10266918 0.20748319 0.13206446 0.16248125 0.11900347 0.16200438
		 0.13503362 0.16156849 0.15073715 0.24979427 0.16001791 0.16083562 0.18204075 0.24726158
		 0.19174173 0.15887123 0.21316473 0.23838851 0.25389612 0.15447596 0.25723216 0.23655903
		 0.26902512 0.15347424 0.27178642 0.1531802 0.28615749 0.1920414 0.31368759 0.15271716
		 0.30039519 0.15169172 0.31396973 0.15059118 0.32784975 0.14911307 0.34213442 0.18840469
		 0.37023467 0.10562434 0.35680342 0.10613384 0.34322193 0.14710024 0.36981454 0.10595099
		 0.37004012 0.10738117 0.38381144 0.11025534 0.41162989 0.15018347 0.44033971 0.11121603
		 0.42587039 0.11161039 0.44070187 0.11554905 0.4717418 0.18936193 0.47066137 0.11882401
		 0.48734078 0.12409844 0.51762456 0.20771644 0.56177491 0.13113463 0.5474022 0.13588475
		 0.56140286 0.13962817 0.57486963 0.18238701 0.58764881 0.14222018 0.58768141 0.14826603
		 0.61274022 0.19423805 0.62693119 0.15185629 0.62608653 0.15434352 0.63949478 0.1949403
		 0.65376991 0.15515447 0.65227294 0.19078371 0.66690159 0.15493159 0.66422302 0.18359083
		 0.68016511 0.14955734 0.67629755 0.17045838 0.69256508 0.13868727 0.68812424 0.15366945
		 0.70473778 0.11966708 0.69868529 0.10431524 0.70996028 0.18511046 0.72489232 0.13012896
		 0.72876924 0.091802977 0.72115374 0.081464641 0.73303986 0.12027296 0.74056679 0.074633524
		 0.74663067 0.11270599 0.75299019 0.070833243 0.76150727 0.14265704 0.77394593 0.10165405
		 0.78273982 0.068586193 0.77834696 0.091091856 0.79778701 0.06088037 0.7944715 0.07931938
		 0.81296164 0.049820025 0.81075341 0.069453977 0.82873642 0.042319294 0.82741976 0.037207447
		 0.84489411 0.065073028 0.8457287 0.033984374 0.86392403 0.1205492 0.9488399 0.1841982
		 0.94734848 0.16952834 0.96133965 0.21834783 0.96780789 0.30753776 0.96114844 0.2635425
		 0.97168279 0.30587831 0.97208464 0.34642464 0.97026807 0.34728354 0.96007675 0.38633302
		 0.96794403 0.38430291 0.95881367 0.42252859 0.96680635 0.41984957 0.95796102 0.46183747
		 0.96536124 0.45687583 0.95704943 0.49543667 0.9542973 0.50091958 0.96233481 0.85666579
		 0.78291595 0.83795351 0.78511542 0.8496775 0.76869845 0.82776684 0.77026653 0.84173197
		 0.75402462 0.81711966 0.75533485 0.82979983 0.73231453 0.80325621 0.73341936 0.82232934
		 0.71242446 0.79485118 0.71329308 0.82547581 0.70176536 0.7961356 0.70212775 0.83039886
		 0.69133067;
	setAttr ".uvst[0].uvsp[250:499]" 0.80058861 0.69125825 0.80573112 0.67954248
		 0.83523494 0.68031502 0.84183776 0.66856712 0.8174147 0.65422577 0.84936422 0.656232
		 0.85673988 0.64420766 0.82434756 0.64184821 0.86449814 0.63224334 0.83195162 0.6294713
		 0.88889354 0.59240067 0.82544369 0.5860343 0.89823657 0.5777784 0.842242 0.55552393
		 0.90914619 0.56245708 0.92034638 0.54630226 0.74319309 0.61006856 0.64909297 0.6088087
		 0.64200085 0.63952333 0.61252129 0.64006948 0.60739219 0.6715219 0.52152461 0.67120278
		 0.48997587 0.70420754 0.43312439 0.70138413 0.43340415 0.71821326 0.4057031 0.7158888
		 0.40548566 0.7330392 0.43127665 0.73334229 0.40522125 0.74520934 0.4296928 0.74523264
		 0.45769081 0.74518353 0.51293373 0.73288709 0.48624524 0.74450445 0.51245683 0.74307889
		 0.53449005 0.74478149 0.5614928 0.74787647 0.59066451 0.75061786 0.59763354 0.72115016
		 0.62479043 0.72017854 0.65414304 0.71879262 0.681252 0.72981799 0.62894058 0.70337349
		 0.7145437 0.69665033 0.71185631 0.71039921 0.68971884 0.68413335 0.71776682 0.68223256
		 0.7757535 0.67949206 0.74999499 0.66644394 0.72454357 0.65243864 0.73565429 0.62393725
		 0.80778247 0.6139676 0.69607651 0.65311438 0.63893598 0.65502214 0.57349259 0.70501143
		 0.54341054 0.72092056 0.77139866 0.69190037 0.74062288 0.71950471 0.75029647 0.73902392
		 0.76592016 0.75976551 0.79412234 0.78888297 0.48843551 0.93522322 0.45419148 0.93801326
		 0.45635799 0.92743158 0.38705698 0.93902737 0.32541442 0.92701221 0.25260672 0.93004173
		 0.19246443 0.9143762 0.16791137 0.9031347 0.24546966 0.88174284 0.15022054 0.8899436
		 0.127322 0.84589541 0.10019374 0.83029401 0.13763514 0.8176614 0.14855267 0.80455053
		 0.16064884 0.79184103 0.19756341 0.78436017 0.17258535 0.77951032 0.22653301 0.7932207
		 0.18297657 0.76753235 0.2404018 0.7825529 0.19301444 0.75552177 0.20506513 0.74359703
		 0.20308642 0.71318191 0.21792087 0.69991702 0.22903506 0.68742311 0.23482345 0.67409724
		 0.23746437 0.65985525 0.27705893 0.66651297 0.27644518 0.65089148 0.23622248 0.64448917
		 0.31175563 0.64082915 0.27423513 0.6352672 0.34137359 0.62819296 0.30718246 0.62434155
		 0.42944914 0.60382175 0.40759972 0.5450753 0.44010672 0.53194273 0.80739701 0.40531927
		 0.81655926 0.31729716 0.77642298 0.22774678 0.81814069 0.1218468 0.77611917 0.10720288
		 0.89324683 0.17581387 0.57578415 0.12423573 0.57618195 0.16948166 0.35743508 0.16735236
		 0.28916496 0.15651591 0.28596956 0.18920241 0.27603301 0.26831582 0.23409553 0.29904088
		 0.27406615 0.29924592 0.23057249 0.34328154 0.31330195 0.38998175 0.30165845 0.49125367
		 0.1219596 0.50239843 0.26592892 0.52066028 0.24407409 0.56338876 0.26627481 0.60541219
		 0.22860759 0.60227019 0.27073044 0.62006998 0.23496974 0.63016897 0.30263695 0.60889566
		 0.35019529 0.57024014 0.33277479 0.52576125 0.49467307 0.47784096 0.72968501 0.39193681
		 0.69190371 0.32246253 0.73935622 0.19336341 0.65915453 0.18022409 0.45814991 0.17717604
		 0.3558329 0.18426093 0.31486702 0.25158194 0.3515622 0.26675969 0.31360731 0.29954657
		 0.31444547 0.36079085 0.26709914 0.44367921 0.37018552 0.49729747 0.42378625 0.4566305
		 0.65349609 0.37969214 0.54612017 0.40133667 0.6534369 0.34312364 0.65472764 0.2871699
		 0.5368799 0.22166704 0.45823392 0.19360669 0.4253909 0.26360989 0.3897498 0.28224033
		 0.43028826 0.29789925 0.39709491 0.36386904 0.47404784 0.39923292 0.58144498 0.36518481
		 0.54388642 0.3108671 0.51054728 0.34858003 0.13238047 0.78747755 0.12061789 0.80128765
		 0.10909005 0.8154608 0.096616335 0.8460077 0.035535127 0.88562852 0.049277414 0.90846121
		 0.076795585 0.93217307 0.3491511 0.94972235 0.38455147 0.94922113 0.41907227 0.94870043
		 0.45426068 0.94789135 0.31321746 0.068910629 0.32254121 0.085237525 0.35401487 0.056666419
		 0.39973336 0.059199348 0.39444804 0.077147476 0.29609987 0.73342764 0.54912585 0.070764944
		 0.59306526 0.068307653 0.57371444 0.082712546 0.5418129 0.083404832 0.60616219 0.078693181
		 0.45989832 0.91670376 0.42909333 0.9178772 0.39486662 0.9184109 0.33221242 0.91675538
		 0.30523491 0.91355819 0.28109246 0.90877426 0.25874743 0.90309691 0.27536586 0.89262038
		 0.23846315 0.89628822 0.22153978 0.88827664 0.20834948 0.87837148 0.19834374 0.86774111
		 0.19003451 0.85663629 0.18446012 0.84493703 0.1835088 0.83237076 0.1869528 0.82057464
		 0.19450641 0.81023806 0.2035559 0.79951447 0.21438447 0.78878301 0.22520909 0.77842516
		 0.24092713 0.76695293 0.23220229 0.74987268 0.22238386 0.73201758 0.28957957 0.714809
		 0.3033708 0.70138526 0.3109175 0.6874963 0.37670189 0.69686645 0.34589687 0.67794347
		 0.3755613 0.68121517 0.37415779 0.66519564 0.34621713 0.66234618 0.40474588 0.66706264
		 0.43481353 0.66844308 0.43398529 0.68486071 0.40376636 0.65063804 0.46362346 0.6530906
		 0.46378607 0.63683385 0.49325481 0.65399265 0.46282491 0.62101614 0.43305969 0.61940074
		 0.49359927 0.62238169 0.52433848 0.62349534 0.52367187 0.63916993 0.49299237 0.60678262
		 0.52460188 0.60785967 0.55469918 0.62419748 0.52423918 0.59237355 0.55686623 0.5928368
		 0.58930749 0.59315866 0.58697939 0.60870057 0.5232538 0.57713765 0.55748093 0.5775525
		 0.59154022 0.5779922 0.62558109 0.57850724 0.55785018 0.56279439 0.59373778 0.56333184
		 0.62964779 0.56390601 0.66525024 0.56459033 0.65930974 0.57907712 0.59599978 0.54925996
		 0.6337164 0.54974049 0.6710915 0.55025792 0.70021832 0.56531924 0.63768715 0.53589886
		 0.67623997 0.53605855 0.71304238 0.53628087 0.74761111 0.53631449 0.74200064 0.55142695
		 0.71682739 0.52134103 0.68036294 0.52175844 0.751656 0.52088499 0.78619754 0.52085674
		 0.78133231 0.53660798 0.75521362 0.50512218 0.72005385 0.50609267 0.79041046 0.50472659;
	setAttr ".uvst[0].uvsp[500:749]" 0.82603174 0.50522077 0.79479682 0.48835546
		 0.75902432 0.48913649 0.83095479 0.48851815 0.86789316 0.4896673 0.86297256 0.50659639
		 0.83613986 0.47172937 0.79934436 0.47199059 0.87286019 0.47248229 0.90657496 0.49162897
		 0.91019827 0.47448775 0.87694508 0.45512402 0.84037054 0.45507729 0.87896335 0.4390237
		 0.88090551 0.42247495 0.88334978 0.40561199 0.88716233 0.38855571 0.93212628 0.37451568
		 0.8922683 0.37123913 0.89789665 0.3537268 0.90296447 0.33603135 0.90654337 0.31813556
		 0.90933496 0.30017287 0.91195464 0.28229409 0.91400653 0.26439729 0.91446948 0.24653423
		 0.85702604 0.19133553 0.85756171 0.20763306 0.85800356 0.17432094 0.89545882 0.15817973
		 0.85851896 0.15664074 0.8586114 0.13853933 0.85938478 0.12032932 0.85809499 0.085021473
		 0.85663658 0.068369508 0.85386622 0.052589234 0.88771594 0.048771348 0.84908056 0.037757069
		 0.80146146 0.018627975 0.80712771 0.039194643 0.75764251 0.040947434 0.7088359 0.044156402
		 0.63224667 0.058405425 0.64259642 0.072082177 0.67882758 0.06616132 0.68640238 0.081818447
		 0.64896595 0.086813934 0.65348876 0.1018022 0.61468828 0.10634744 0.57528794 0.10988339
		 0.53662944 0.11157567 0.50173002 0.096926942 0.49912226 0.11209136 0.50565493 0.08230713
		 0.46848974 0.08054705 0.46434054 0.09614221 0.47561538 0.065414913 0.512398 0.068424754
		 0.4379822 0.062120441 0.43124256 0.078647241 0.42776448 0.095353894 0.3925049 0.095271751
		 0.42597896 0.11228567 0.39236802 0.11319837 0.3601788 0.09727522 0.36070511 0.11546101
		 0.32624757 0.10223709 0.32708082 0.11930882 0.29015088 0.12399795 0.28702864 0.092975378
		 0.2497147 0.11324935 0.20669498 0.1014165 0.20731269 0.11665644 0.20728995 0.14754353
		 0.20705721 0.16310933 0.16120577 0.1663592 0.20640685 0.17869642 0.20519511 0.19439939
		 0.15995103 0.19776848 0.20360829 0.20995611 0.20152777 0.22521891 0.15731703 0.22811635
		 0.19946405 0.24028404 0.15597679 0.24265549 0.19754711 0.25515386 0.19588616 0.27007958
		 0.1948805 0.28472102 0.19356793 0.299292 0.19060184 0.32806781 0.18911484 0.34249511
		 0.14722133 0.35641918 0.18834637 0.35649136 0.14769131 0.38339728 0.10884494 0.39765885
		 0.1485393 0.39729041 0.14938143 0.41134906 0.14986721 0.42567462 0.11327283 0.45613152
		 0.15092871 0.455347 0.15244931 0.47071615 0.15429164 0.4861652 0.15615718 0.50164169
		 0.15838447 0.51713955 0.12693208 0.53270137 0.16169798 0.53227085 0.16622421 0.54693884
		 0.17149962 0.5611456 0.17718917 0.57471859 0.14488928 0.60011131 0.18749343 0.60038573
		 0.19146024 0.61343575 0.195816 0.64063573 0.14080235 0.71677315 0.10832604 0.76754671
		 0.065558814 0.86372197 0.071465306 0.88283783 0.085044011 0.90266079 0.10874659 0.92106736
		 0.14314231 0.93630278 0.22670648 0.95459908 0.26789328 0.95935458 0.81107378 0.66689599
		 0.87291509 0.61977684 0.84032947 0.61663455 0.88107359 0.60651904 0.84900844 0.60322225
		 0.85747176 0.58903599 0.86632115 0.57411325 0.87592214 0.55855465 0.88539916 0.54245317
		 0.9314003 0.52938861 0.89419574 0.52589053 0.94060397 0.51174313 0.90127683 0.50883842
		 0.85724103 0.52325767 0.85010797 0.53954846 0.81534505 0.537637 0.80867451 0.55339575
		 0.77537388 0.55210119 0.76839554 0.56716841 0.73475736 0.56614423 0.76017129 0.58182144
		 0.72659296 0.58053917 0.69274724 0.57965839 0.71866268 0.59477067 0.68593985 0.59406269
		 0.65378326 0.59378636 0.67995626 0.60866708 0.61807495 0.60884905 0.64532375 0.62409842
		 0.61506778 0.62440586 0.58302546 0.64023793 0.55346274 0.6399309 0.58118898 0.65590167
		 0.5520519 0.65564442 0.52273142 0.6549651 0.55026346 0.67175364 0.4925501 0.67035651
		 0.51996249 0.68787605 0.49161217 0.6870476 0.46287876 0.6860373 0.46192101 0.70308089
		 0.46042758 0.719419 0.45847064 0.73328501 0.48609558 0.73304218 0.54015887 0.73378456
		 0.5671255 0.73545879 0.59509689 0.73703724 0.68306124 0.71454704 0.65765518 0.70197582
		 0.68629122 0.69947761 0.66111988 0.68573219 0.74624717 0.68062764 0.74226546 0.69386739
		 0.72104621 0.667225 0.69278383 0.66843188 0.78031373 0.66630971 0.75424701 0.65236676
		 0.78568304 0.65303725 0.79182529 0.64010793 0.75996625 0.63877714 0.7992484 0.62721741
		 0.7670899 0.62534267 0.77547818 0.61177868 0.81687355 0.60034013 0.78448766 0.5979746
		 0.79309386 0.58363694 0.83397919 0.5710299 0.7515794 0.59609497 0.7113775 0.60898286
		 0.70499712 0.62330782 0.67504209 0.62356198 0.6999346 0.63803959 0.67109263 0.63875228
		 0.66769063 0.6540879 0.61015314 0.6556713 0.63590121 0.67078894 0.57887274 0.67186236
		 0.60433859 0.68779504 0.57628423 0.68826902 0.54818738 0.68828833 0.5459522 0.70512283
		 0.51800561 0.70480478 0.5154773 0.72036779 0.4877046 0.72008103 0.57067573 0.72135985
		 0.60099393 0.70431072 0.63256496 0.68695784 0.66444623 0.66968882 0.7293821 0.63794053
		 0.76735765 0.70376825 0.7392624 0.70671427 0.76738197 0.71561158 0.71196806 0.72402298
		 0.71971488 0.74393559 0.73852199 0.76339602 0.75578195 0.77695847 0.78101152 0.77448076
		 0.76939821 0.79002571 0.4877615 0.92443889 0.42063734 0.93876684 0.42417669 0.92833555
		 0.39097047 0.92858297 0.35294935 0.93899047 0.35775483 0.92835194 0.31839302 0.93796986
		 0.28463033 0.93498838 0.29486093 0.92391527 0.24074081 0.91284841 0.21668738 0.90502083
		 0.19572802 0.89556593 0.18014838 0.88420349 0.13778883 0.87543064 0.16046003 0.85893524
		 0.13012354 0.8606562 0.15651841 0.8455615 0.12985666 0.83143318 0.1639134 0.81942809
		 0.18494196 0.79574656 0.20959976 0.77347475 0.15925471 0.74849278 0.1702864 0.73647314
		 0.3148329 0.65747291 0.34550104 0.64593577 0.37323418 0.63146377 0.37145609 0.61517781
		 0.33781102 0.61222804 0.4026584 0.61751282 0.39847118 0.6019941 0.36629334 0.5998081;
	setAttr ".uvst[0].uvsp[750:999]" 0.4249402 0.58853722 0.39178833 0.58684975
		 0.45840734 0.590078 0.45472521 0.57515693 0.42008388 0.57375622 0.48899201 0.57632691
		 0.4499588 0.56058979 0.52179396 0.56227446 0.52004701 0.54798746 0.48205259 0.54724777
		 0.55822575 0.54868245 0.55900013 0.53527397 0.51884073 0.53446335 0.59846717 0.53565717
		 0.56091118 0.52220029 0.60128409 0.52228433 0.60442358 0.50864625 0.64490026 0.5080139
		 0.68360782 0.50712037 0.64753431 0.49350759 0.68617606 0.49208942 0.72314948 0.49052623
		 0.68810195 0.47672832 0.72582549 0.47474638 0.7627579 0.47304997 0.76580995 0.45690325
		 0.7277711 0.4588322 0.80329138 0.45561683 0.80547816 0.4393256 0.76730633 0.44072315
		 0.84413278 0.42203984 0.80636281 0.42256033 0.84581298 0.40488225 0.84839457 0.38747224
		 0.80881488 0.38783932 0.81073278 0.37021571 0.81301594 0.35261554 0.85541946 0.35229829
		 0.8150273 0.33502308 0.85862422 0.33476523 0.86102396 0.31702194 0.81755108 0.29939106
		 0.86261773 0.29913712 0.8180517 0.2813879 0.81814706 0.26338172 0.8639105 0.26330677
		 0.81786782 0.24531236 0.86332589 0.24534284 0.81785202 0.22665973 0.86542124 0.22354119
		 0.77547121 0.24601372 0.77785474 0.20970902 0.77955955 0.19208473 0.81918132 0.19130112
		 0.78121066 0.17474933 0.82061452 0.17403285 0.78194362 0.15756476 0.82072175 0.1566087
		 0.78086478 0.14057785 0.81945372 0.13915911 0.77844971 0.123768 0.81717557 0.10485843
		 0.77284855 0.090767071 0.81506485 0.088226408 0.76934934 0.074265264 0.81430376 0.071543179
		 0.71805346 0.061248977 0.72563374 0.077632569 0.73178285 0.093708448 0.69227821 0.097408898
		 0.73622757 0.10981896 0.69670272 0.11306491 0.65670884 0.11684951 0.69961733 0.12887062
		 0.6588254 0.13218078 0.61642927 0.12083772 0.6174978 0.13564289 0.57612163 0.13881846
		 0.53589112 0.12634139 0.53564006 0.14128034 0.49749735 0.12757267 0.49665186 0.14311931
		 0.4598217 0.12835819 0.45876566 0.14463589 0.42472029 0.12922864 0.42368004 0.14611469
		 0.39189804 0.13067597 0.39091364 0.1479308 0.35894087 0.15026909 0.32674623 0.13629135
		 0.32558987 0.15316688 0.2899428 0.14016438 0.24999394 0.14407223 0.25015062 0.12841332
		 0.28777039 0.17294791 0.24885632 0.17596638 0.28387421 0.20524019 0.24529275 0.20745657
		 0.28151602 0.22118732 0.24289399 0.22307089 0.27926299 0.2369992 0.24057822 0.23848575
		 0.2773115 0.25270766 0.23539968 0.28404912 0.27503726 0.28382781 0.23279829 0.31392312
		 0.27335107 0.31454772 0.23160581 0.32870564 0.27265725 0.32966092 0.27223423 0.34453455
		 0.23012376 0.35754961 0.27229992 0.35911629 0.23023693 0.37147793 0.27233058 0.37336025
		 0.18862955 0.38396263 0.23017663 0.3852905 0.18890679 0.39775524 0.2284549 0.39979354
		 0.18899722 0.41182014 0.22719471 0.4141424 0.18886676 0.42611176 0.22784755 0.42765802
		 0.18872344 0.44067878 0.2277156 0.44173381 0.18888307 0.45547286 0.22694863 0.45645547
		 0.22718832 0.47160533 0.19078322 0.48613763 0.22858833 0.48722816 0.19243971 0.5017246
		 0.22955841 0.50299668 0.1936989 0.51746726 0.23035207 0.5187487 0.19641148 0.53277105
		 0.23247014 0.53418577 0.20155445 0.54753888 0.23732254 0.54906881 0.21456783 0.57541579
		 0.25203541 0.5772652 0.22219852 0.58874083 0.26012272 0.59114546 0.2326782 0.61605853
		 0.29647493 0.59413242 0.33203748 0.59709597 0.32416064 0.58241332 0.28857934 0.57977515
		 0.35859689 0.58486646 0.31550503 0.56797391 0.38483122 0.57211369 0.37794968 0.55775654
		 0.34240696 0.55578905 0.41413435 0.55934316 0.37097475 0.54343975 0.44451731 0.5462724
		 0.40231547 0.53045416 0.47905493 0.53333122 0.44064194 0.51791167 0.520091 0.52167499
		 0.52377808 0.50812531 0.48426861 0.50620127 0.56383282 0.5088318 0.52810615 0.49404737
		 0.56752038 0.49480891 0.60749447 0.49449044 0.5712173 0.48061636 0.61016399 0.48008522
		 0.64933217 0.47866085 0.61207408 0.46512151 0.65042377 0.46336669 0.65120953 0.44773701
		 0.68959725 0.44533059 0.72845453 0.44283542 0.69008654 0.42904618 0.72888499 0.42635593
		 0.76785928 0.42406908 0.72930408 0.40935141 0.76842666 0.40690577 0.76911259 0.38944712
		 0.73009127 0.37426478 0.77005547 0.37178865 0.73052907 0.35641783 0.77117282 0.35413682
		 0.73108655 0.33844292 0.77241963 0.33639678 0.73177642 0.32037076 0.77349246 0.31854805
		 0.73249793 0.30218071 0.77427435 0.30054063 0.73313302 0.28386459 0.77475071 0.28240818
		 0.73384118 0.26547989 0.775065 0.26420984 0.73477215 0.24712846 0.69490379 0.24852626
		 0.69407809 0.26694167 0.69598806 0.23032433 0.73600817 0.22891118 0.69738567 0.2124729
		 0.73761219 0.21095228 0.69887859 0.195026 0.7002089 0.17798576 0.74085516 0.17613637
		 0.70107079 0.1613078 0.74173385 0.15920091 0.70102578 0.14492969 0.74152172 0.14247957
		 0.65983456 0.14781269 0.65982068 0.16381955 0.61796677 0.15091419 0.61793864 0.16660483
		 0.57625014 0.15393043 0.5354538 0.15657811 0.53538311 0.17223646 0.49610671 0.15884344
		 0.49591541 0.17479035 0.45835698 0.16088927 0.42242575 0.17951657 0.38976118 0.16501217
		 0.38869077 0.18189061 0.32401735 0.16999152 0.32214385 0.18668506 0.35422981 0.20089935
		 0.32006782 0.20312692 0.35269633 0.21736731 0.31792605 0.21932326 0.35180882 0.23383617
		 0.31607679 0.23547557 0.35159829 0.2503047 0.31425276 0.26765424 0.31374821 0.28364417
		 0.35190368 0.28319907 0.35285503 0.29955935 0.3136889 0.31518623 0.35389477 0.31562504
		 0.31374767 0.33061308 0.35495874 0.33141339 0.31409904 0.34584472 0.35586309 0.34706289
		 0.35627964 0.36241579 0.31439951 0.37541458 0.35617986 0.37746802 0.35552904 0.39217547
		 0.27074918 0.38793144 0.26641518 0.40354723 0.30982387 0.40520477 0.26471913 0.41782436
		 0.30822074 0.4193452 0.26630005 0.43052688 0.3085123 0.43243152 0.30674759 0.44637632;
	setAttr ".uvst[0].uvsp[1000:1173]" 0.26526573 0.45826811 0.30378938 0.46090996
		 0.26523706 0.47339556 0.30232561 0.47583345 0.26575792 0.48897973 0.26583356 0.50481141
		 0.30070865 0.50708896 0.29990262 0.52306736 0.26771536 0.53620392 0.30194855 0.53858948
		 0.27280352 0.55115992 0.30776557 0.55349839 0.28012484 0.5655759 0.33572012 0.54110092
		 0.36658245 0.52836275 0.36665457 0.51264137 0.33361045 0.50980818 0.4024168 0.51539665
		 0.40711054 0.50057375 0.44517261 0.50364256 0.45085078 0.48927355 0.41280553 0.48588753
		 0.48932996 0.49208885 0.45663324 0.47484264 0.53269517 0.4798964 0.49961996 0.46328938
		 0.53701091 0.46524745 0.5743683 0.46589401 0.54042172 0.45006377 0.57689947 0.45044756
		 0.61360508 0.44961014 0.57880408 0.43460879 0.61498034 0.43361753 0.65200716 0.43163872
		 0.616117 0.41692343 0.65279835 0.41483033 0.69057578 0.41214779 0.65330189 0.39748821
		 0.69099486 0.39480242 0.69115943 0.37706599 0.65341306 0.36156192 0.69126469 0.35903651
		 0.6914643 0.34082749 0.65369821 0.32452157 0.65416473 0.30583802 0.6925723 0.30400991
		 0.69332248 0.28547898 0.65520006 0.26859483 0.61694026 0.27042338 0.61697787 0.28893155
		 0.61682916 0.25213662 0.65568584 0.25019333 0.61678809 0.23414242 0.65630215 0.23207051
		 0.61694127 0.21654089 0.65715009 0.21433103 0.61726397 0.19941683 0.65819585 0.1970493
		 0.61766726 0.1827772 0.57611716 0.18550308 0.57629013 0.20201711 0.53547746 0.18829599
		 0.53591573 0.20476194 0.49605882 0.19100171 0.49661976 0.20753276 0.45870239 0.21023591
		 0.42227057 0.19611564 0.42251623 0.21280918 0.38777652 0.19855276 0.38726208 0.2151905
		 0.42304894 0.22962351 0.3873916 0.23189087 0.4239355 0.24656817 0.38772565 0.24864627
		 0.38840216 0.2654328 0.42763349 0.2807346 0.39173988 0.29903638 0.39385948 0.31562224
		 0.43283826 0.31503463 0.39557278 0.33194789 0.43484268 0.33197805 0.39665207 0.34803632
		 0.43628222 0.34871158 0.43683374 0.36515322 0.39696097 0.37943912 0.43668845 0.38131213
		 0.39616531 0.39463413 0.43587008 0.39706609 0.39462447 0.40940735 0.43422049 0.41237864
		 0.35422239 0.4065145 0.35219872 0.42078447 0.39228302 0.42391366 0.34952465 0.43510285
		 0.38909552 0.43841693 0.34620276 0.44952655 0.38515589 0.45296031 0.34225425 0.46410939
		 0.38048434 0.46758741 0.3384431 0.47891971 0.37519214 0.48233297 0.33577403 0.49413097
		 0.41857064 0.47126356 0.46193686 0.46025768 0.46646309 0.44547504 0.42818993 0.44197899
		 0.50378788 0.44835836 0.50711811 0.43297958 0.4700183 0.43044353 0.54308391 0.43438691
		 0.54498357 0.41816324 0.50929952 0.41718912 0.58034843 0.41807604 0.58128834 0.40095836
		 0.61681378 0.39961436 0.58159471 0.38328522 0.61703813 0.38183141 0.61694622 0.36366218
		 0.58115143 0.346681 0.61681378 0.34510571 0.58073437 0.32796687 0.61676836 0.32636657
		 0.58024663 0.3092683 0.61688244 0.30759081 0.57969213 0.29073095 0.54260361 0.29257026
		 0.54122031 0.27447176 0.57900172 0.27238986 0.53976405 0.25659055 0.57821494 0.2542901
		 0.538275 0.23896524 0.5774436 0.23646951 0.57677644 0.21903068 0.49768272 0.22439192
		 0.49936986 0.24156193 0.45957017 0.22709149 0.46101323 0.24415682 0.50143802 0.25901151
		 0.46320343 0.2614111 0.50350124 0.27664834 0.46566746 0.27882025 0.50549132 0.29445854
		 0.46812057 0.29629549 0.50740379 0.31242326 0.47054553 0.31389689 0.50917393 0.33050796
		 0.47268435 0.33146694 0.47416052 0.34889087 0.47488797 0.36607042 0.51124066 0.36636972
		 0.47483605 0.38285246 0.51124364 0.383811 0.51057655 0.40071645 0.47249714 0.41513848
		 0.43170708 0.4272359 0.54658568 0.38396755 0.54643601 0.36608958 0.54593641 0.34782073
		 0.54502755 0.32932755 0.15065591 0.76086956 0.098403305 0.86235678 0.10533227 0.87914824
		 0.11842124 0.89597064 0.13865416 0.91142923 0.16722246 0.92470974 0.20251267 0.93463945
		 0.23883919 0.94183171 0.27531248 0.94680321 0.3122513 0.94943196 0.49078935 0.94514048
		 0.80524933 0.77233535 0.81688291 0.78733367 0.79255819 0.75731748 0.77772027 0.73565423;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 1167 ".vt";
	setAttr ".vt[0:165]"  15.041055679 55.8354187 -19.85570526 13.23272705 154.25657654 -4.52842712
		 0.20587075 57.91222382 -20.9305687 -9.49300575 155.49443054 -4.022445679 14.6113739 59.18813324 -19.43362808
		 16.9206543 60.30815125 -18.85388184 17.66855621 57.79168701 -19.084545135 19.24431038 55.06778717 -19.30480194
		 17.62209702 53.12636566 -19.94742584 16.21348 50.10894775 -20.53959656 13.68571854 51.88682938 -20.64922714
		 11.94759178 56.14647675 -20.20520782 12.17701149 58.94392395 -19.79536438 11.11819267 52.48428726 -20.80170822
		 10.88788033 155.40817261 -1.75622559 12.92222309 154.85491943 -1.10969543 15.20490551 153.88703918 -2.47906494
		 9.66181564 155.48883057 -4.33000183 8.67750549 155.46513367 -2.32498169 13.11474991 153.20544434 -7.22367859
		 10.39348507 154.19160461 -6.7817688 1.78777659 57.66808319 -20.88626099 0.70370609 55.087768555 -21.11582947
		 -1.17390537 57.18618393 -20.99721146 0.052867889 59.48102951 -20.76410294 2.20723534 59.65489578 -20.65011978
		 -2.12077355 58.77046967 -20.787323 -11.4590435 154.71897888 -5.10449219 -12.092939377 155.10153198 -1.014816284
		 -9.52720451 155.53315735 0.60472107 -12.62314129 154.64587402 1.30488586 -10.92996597 154.97377014 1.96328735
		 -13.41342831 153.79806519 2.8117981 -11.50825787 154.052993774 3.16273499 -13.6586132 153.09185791 4.17173767
		 -11.68996334 153.5111084 4.30857849 -13.19280624 152.080322266 5.43597412 -11.67850113 152.82357788 5.56439209
		 -12.48233604 150.65975952 6.56794739 -10.77189732 151.77522278 6.90052795 -11.19714737 149.28172302 7.98527527
		 -9.57073307 150.50389099 8.49304199 -9.6314106 148.26860046 9.53862 -8.24264908 149.61630249 10.027587891
		 -8.050599098 147.38803101 10.86401367 -7.17405462 148.50183105 10.93121338 -6.44909811 146.60653687 11.95477295
		 -5.68626785 147.97412109 11.72055054 -4.78621387 145.99008179 12.73361206 -4.063668251 147.56871033 12.17541504
		 -3.10856223 145.49604797 13.21662903 -2.47654676 147.13941956 12.50628662 -1.38846529 145.16377258 13.53492737
		 -1.05567944 146.74514771 12.77285767 0.84084964 145.018966675 13.63687134 0.77374637 146.65934753 12.82952881
		 2.65619421 145.096939087 13.45448303 2.26083326 146.86778259 12.63748169 4.44591761 145.31524658 13.0091552734
		 3.92327237 147.070617676 12.2431488 6.22577095 145.57577515 12.16413879 5.62398386 147.22192383 11.64181519
		 8.027579308 145.98271179 11.096435547 7.307899 147.44624329 10.88897705 9.90709782 146.60734558 9.98429871
		 8.78515816 147.95962524 9.93763733 11.76815033 147.41127014 8.84672546 10.5776329 148.35830688 8.82424927
		 12.8414793 148.39596558 7.55369568 11.62263966 148.96374512 7.86773682 13.79583836 149.5721283 6.49113464
		 12.4371624 149.64978027 6.75526428 14.67765903 150.9183197 5.70155334 13.5598402 150.82969666 5.84069824
		 15.38980579 151.91178894 4.77418518 13.99177456 152.17185974 4.91773987 15.59337902 152.73590088 3.43118286
		 14.60997963 152.77523804 3.49401855 15.96781254 153.072875977 1.7157135 14.95189381 153.25294495 1.94692993
		 16.12185669 153.59629822 -0.3522644 14.64118767 154.28218079 0.44062805 17.47743416 152.53604126 1.49942017
		 17.61911583 152.78495789 -0.60076904 17.25924683 152.94238281 -2.80905151 19.23601913 152.15032959 -0.76933289
		 18.96546555 152.44393921 -3.074447632 18.53134918 152.051986694 -6.028594971 16.27910233 152.998703 -5.40315247
		 17.74029922 151.16455078 -8.7481842 15.61678123 152.26477051 -7.92297363 16.49566269 149.70968628 -10.55615234
		 14.92472076 150.89776611 -9.63162231 12.80293369 151.70271301 -8.95849609 10.46594715 152.48348999 -8.61154175
		 13.93363285 149.11048889 -10.6925354 12.39636421 149.81723022 -10.20487976 10.51428986 150.30174255 -10.099609375
		 8.40967083 150.72554016 -10.081100464 8.39461899 152.96690369 -8.72080994 11.55008888 147.63002014 -11.23800659
		 10.10826588 147.97210693 -11.18528748 8.24442482 148.32292175 -11.22546387 6.28559637 148.46286011 -11.31375122
		 6.41457129 150.86592102 -10.13752747 9.33987427 145.6539917 -12.19744873 7.83715773 145.91418457 -12.3014679
		 6.12608767 146.18115234 -12.38801575 4.36270285 146.2283783 -12.30264282 4.3956418 148.68487549 -11.26313782
		 7.2684207 143.44952393 -13.079483032 5.90449381 143.77716064 -13.20831299 4.31882954 143.90437317 -13.18147278
		 2.46669555 144.0069732666 -13.067520142 2.42312837 146.23739624 -12.11143494 5.78332615 141.37051392 -13.677948
		 4.34351921 141.58854675 -13.83700562 2.51941586 141.7600708 -13.86888123 0.44980431 141.87055969 -13.87083435
		 0.42070913 144.10360718 -13.035354614 4.40546227 139.22259521 -14.26013184 2.61454916 139.44021606 -14.34420776
		 0.50691164 139.55265808 -14.39120483 -1.50213265 139.54406738 -14.42631531 -1.58549047 141.90649414 -13.92129517
		 2.63841534 137.089553833 -14.63845825 0.4462291 137.21266174 -14.67723083 -1.35217571 137.14709473 -14.69020081
		 -3.44316626 137.06842041 -14.71575928 -3.48134947 139.46867371 -14.45094299 0.54807448 134.91372681 -14.80140686
		 -1.23511291 134.80950928 -14.79496765 -3.49155235 134.82817078 -14.83062744 -5.25071764 134.76132202 -14.79881287
		 -5.14748716 137.020614624 -14.68862915 -1.53627634 132.83203125 -14.8768158 -3.53508186 132.68797302 -14.88679504
		 -5.36549377 132.61036682 -14.85873413 -6.77163553 132.52677917 -14.71589661 -6.61912632 134.67895508 -14.62608337
		 -3.60513544 130.69732666 -14.91723633 -5.4992218 130.58068848 -14.88386536 -6.94562721 130.45944214 -14.7663269
		 -8.1566534 130.13894653 -14.56149292 -7.87180662 132.0076446533 -14.46231079 -5.65552044 128.63555908 -14.88835144
		 -7.2069149 128.31582642 -14.73474121 -8.34064388 128.094360352 -14.68887329 -9.27662754 127.88394928 -14.70771027
		 -9.061905861 130.011459351 -14.55151367 -7.3645339 126.34622955 -14.81732941 -8.51562309 126.056304932 -14.78822327
		 -9.50414944 125.76763916 -14.79343414 -10.46219349 125.56838226 -14.78592682 -10.15513325 127.73905182 -14.71703339
		 -8.71339607 123.94726563 -14.86541748 -9.77390671 123.59955597 -14.84679413 -10.81840038 123.39070129 -14.80374146
		 -11.88216114 123.62889862 -14.69029999 -11.4874239 125.49626923 -14.65319061 -10.10810661 121.36026764 -14.88103485
		 -11.22519875 121.30548859 -14.8219986 -12.44179535 121.2229538 -14.63193512 -13.82968712 121.27667999 -14.27787018
		 -13.17861462 123.70082855 -14.33301544 -11.74143791 118.95355225 -14.81190491;
	setAttr ".vt[166:331]" -13.096920013 118.79611969 -14.60340118 -14.62033081 118.6716156 -14.24240112
		 -16.35835075 118.81237793 -13.7883606 -15.6151228 121.18156433 -13.79182434 -13.78672791 116.36698914 -14.60288239
		 -15.41674805 116.19343567 -14.25602722 -17.074901581 116.23569489 -13.89125824 -19.52137184 117.20487213 -13.059944153
		 -18.76323318 119.20115662 -13.10736084 -16.10821533 113.94119263 -14.27090454 -17.85146904 113.99502563 -13.87497711
		 -16.87385178 111.53509521 -14.29890442 -18.73693657 111.60212708 -13.85132599 -17.75532532 108.89505005 -14.31881714
		 -19.71410561 109.078514099 -13.82707977 -18.72356033 106.21770477 -14.33983612 -20.83830452 106.51117706 -13.81002045
		 -19.76502037 103.49353027 -14.37007141 -22.045566559 103.864151 -13.80921173 -20.81276512 100.73612976 -14.42724609
		 -23.31781769 101.10507202 -13.83021545 -21.77174759 97.95207977 -14.52557373 -24.56101799 98.20326996 -13.87001038
		 -22.54337692 95.14131165 -14.65462494 -25.46731567 95.33339691 -13.9102478 -23.13070488 92.32207489 -14.79577637
		 -26.18120003 92.54517365 -13.96383667 -23.54648781 89.51777649 -14.96466064 -26.78619576 89.79943848 -14.034057617
		 -23.74055481 86.71491241 -15.17504883 -27.23142815 87.012641907 -14.11880493 -23.67987633 83.92572784 -15.43408966
		 -27.48357964 84.17033386 -14.2179718 -23.50535774 81.055610657 -15.75360107 -27.61196136 81.2881546 -14.3302536
		 -23.23565865 77.28237915 -16.19236755 -27.49131393 78.071685791 -14.45414734 -21.77334976 77.6865921 -16.77458954
		 -19.75268936 78.098709106 -17.024101257 -19.64515686 75.56533813 -17.37207031 -21.89682961 75.6312027 -17.037391663
		 -19.62940216 72.9128952 -17.7090683 -22.00045585632 73.024505615 -17.35392761 -19.57198334 70.15486145 -18.034042358
		 -22.054208755 70.26344299 -17.64151001 -19.47646141 67.3302002 -18.34368896 -22.10193634 67.3381958 -17.88585663
		 -19.4216938 64.48641205 -18.64130402 -22.26093864 64.14801025 -18.029510498 -19.3600502 61.69164658 -18.93277359
		 -22.37099838 60.77780914 -18.24942398 -19.13837242 58.99213791 -19.30861282 -21.79236984 58.0004196167 -18.77257919
		 -18.96347618 56.41493225 -19.71624756 -21.41381454 55.51075363 -19.25754166 -18.69964218 53.97568512 -20.10306931
		 -20.91689682 53.23966599 -19.69472885 -18.30252457 51.69024658 -20.48010254 -20.47942543 51.28941727 -19.98091507
		 -17.89015961 48.66180801 -20.96498489 -20.60100555 47.91929245 -20.077907562 -15.48724937 52.051876068 -20.7683754
		 -14.99736786 48.8776474 -21.25992584 -12.15316582 52.4697113 -20.96395874 -11.6231041 49.099872589 -21.47881699
		 -8.8715229 53.11010742 -21.1041069 -7.91069651 49.64888 -21.6856308 -6.19210958 54.21341705 -21.14052582
		 -5.084142208 51.12368774 -21.59588623 -3.77133322 55.54299927 -21.10708618 -2.56502843 52.83211136 -21.38160324
		 -6.96462965 56.61758041 -20.78247452 -4.54825497 57.64163971 -20.8055191 -7.56656599 59.035713196 -20.48293304
		 -5.063291073 59.91746521 -20.51091003 -2.57148671 60.83818054 -20.51232529 -5.45429802 62.23647308 -20.19968414
		 -2.85607266 63.047084808 -20.19189835 -0.21233499 63.70302582 -20.19190216 -0.084951997 61.53941727 -20.51211166
		 2.39241362 64.052909851 -20.095359802 2.35931683 61.80223083 -20.39344025 4.92024755 64.20316315 -19.91025543
		 4.8340106 61.83834839 -20.21656799 4.65644789 59.55237579 -20.49206161 7.35919809 61.78368378 -20.010864258
		 7.17474747 59.34616089 -20.30636597 6.79043198 56.97713852 -20.62972641 4.28595161 57.37564087 -20.76624298
		 6.19393539 53.66816711 -21.041732788 3.75548196 54.082447052 -21.066249847 9.35131454 56.53311539 -20.44691086
		 8.65593529 53.12037659 -20.9622345 9.6948185 59.11517334 -20.074317932 9.82354736 61.72290421 -19.75477219
		 12.18896866 61.76708221 -19.45108795 9.84181404 64.36320496 -19.45027161 12.089094162 64.55864716 -19.14582062
		 14.19119453 64.9577179 -18.79238892 14.33805275 62.12871552 -19.097251892 16.40162468 65.59833527 -18.31468201
		 16.55992317 62.94442749 -18.58941269 18.81308365 66.36511993 -17.70980072 18.92946243 63.91098785 -17.94036484
		 19.20489693 61.54808044 -18.17017365 21.4891758 64.7114563 -17.084968567 21.6700325 62.45480728 -17.27373886
		 21.95154572 60.33251953 -17.53321838 19.74469948 59.36172867 -18.39283371 22.26191902 57.50563049 -17.92438126
		 20.85115433 57.030769348 -18.69300842 24.13737869 60.41369629 -16.095237732 23.95051575 56.88524246 -16.38909531
		 26.41898918 60.27186966 -14.46398544 26.28283501 56.54554749 -14.60876465 24.12893486 62.82240677 -15.91991806
		 26.64717865 62.94637299 -14.36801147 24.038093567 65.20645905 -15.75652313 26.69950867 65.52616882 -14.28383636
		 23.98419952 67.61993408 -15.62482452 26.72940636 68.0570755 -14.21877289 23.95689964 70.047042847 -15.51719666
		 26.75186539 70.53547668 -14.18069458 23.92658424 72.48879242 -15.42297363 26.76292801 72.99968719 -14.1625061
		 23.93401146 74.9357605 -15.37060547 26.77099609 75.47143555 -14.1654129 23.98060036 77.40156555 -15.33808136
		 26.8111763 77.9478302 -14.1794281 24.052524567 79.84431458 -15.31842041 26.86162186 80.368927 -14.19908905
		 24.15975952 82.24050903 -15.30536652 26.94292068 82.71701813 -14.21471405 24.2608223 84.60525513 -15.27947235
		 27.0054283142 84.99777985 -14.21941376 24.33587074 86.93847656 -15.23920441 27.049276352 87.28237152 -14.20276642
		 24.26255417 89.27928162 -15.16819763 26.91939735 89.56165314 -14.16351318 24.0013580322 91.57224274 -15.048919678
		 26.60564613 91.81082916 -14.10134125 23.64643669 93.8528595 -14.9136734 26.19077492 94.039039612 -14.025772095
		 23.20847702 96.10449219 -14.76006317 25.74402428 96.16473389 -13.95487213 22.6751976 98.35144043 -14.58518982
		 25.20759964 98.33901215 -13.88748932 22.0716362 100.60463715 -14.40978241 24.60277557 100.57714844 -13.83667755
		 21.39653969 102.79202271 -14.28015137 23.94591522 102.81095123 -13.66783905 26.57338333 102.88920593 -12.75993347
		 27.23139381 100.75810242 -12.75222015 23.20295715 104.90725708 -13.61306763 25.82628632 104.96450043 -12.77136993
		 22.37400627 107.031356812 -13.56615448 24.93902969 107.12108612 -12.78127289 21.49968338 109.20330048 -13.54413605
		 24.025007248 109.28707886 -12.78975677 20.61446381 111.3997879 -13.52220154 23.10287285 111.4695816 -12.79533386
		 19.78629303 113.53273773 -13.49449921 22.25 113.57158661 -12.79117584 19.016559601 115.59872437 -13.4515686
		 21.45838165 115.6648407 -12.76292419 18.24990463 117.67826843 -13.38650513;
	setAttr ".vt[332:497]" 20.60668373 117.78624725 -12.72220612 17.44222069 119.86544037 -13.33469391
		 19.73778534 119.99233246 -12.71120453 16.69108009 122.024452209 -13.31502533 18.85679245 122.17047119 -12.76333618
		 16.041296005 124.068000793 -13.29271698 18.114851 124.14286804 -12.79859924 15.4566164 126.089981079 -13.33204651
		 17.50241089 126.13584137 -12.87084198 14.90630341 128.086013794 -13.42614746 16.92532539 128.12664795 -12.99263
		 14.40183258 130.047866821 -13.55766296 16.36639404 130.073226929 -13.14039612 14.037273407 131.26533508 -13.6494751
		 15.97784233 131.19725037 -13.31190491 13.65002155 133.27613831 -13.69941711 15.63317108 133.062454224 -13.34832764
		 13.37114334 135.069473267 -13.68186951 15.38636112 134.81478882 -13.23852539 13.12404537 136.91192627 -13.71084595
		 15.18819332 136.47938538 -13.1710968 12.93529129 138.93489075 -13.8416748 15.001619339 138.23971558 -13.23446655
		 12.86431217 140.96018982 -13.89782715 15.10811806 140.095809937 -13.16529846 13.79316902 142.94487 -13.90827942
		 15.88204765 141.95230103 -13.098190308 15.51479244 144.52375793 -13.59048462 16.63030815 142.98852539 -13.15885925
		 17.74887276 145.77192688 -12.5316925 19.50624466 144.5138092 -11.45606995 20.95993233 147.33546448 -9.33357239
		 22.69050026 145.81793213 -8.57582092 23.25028992 148.18582153 -5.39093018 25.16147614 146.76344299 -4.95674133
		 24.12554741 148.45028687 -2.47097778 26.28620338 147.038742065 -2.30613708 24.21850204 148.69519043 -0.42835999
		 26.56995392 147.21705627 -0.30619812 24.094991684 148.81636047 1.56430054 26.44251633 146.95466614 1.59841919
		 23.7396946 148.59896851 3.48646545 26.15172577 146.78515625 3.53555298 22.9554348 147.95619202 5.2532959
		 25.21971321 146.11517334 5.38822937 21.65537071 147.08164978 6.98924255 23.83460045 145.16322327 7.069412231
		 20.24689293 145.78352356 8.60906982 22.06230545 143.97903442 8.72874451 18.87897873 143.99702454 10.033950806
		 20.47947311 142.29928589 10.16503906 17.45985413 141.97549438 10.67092896 18.8972187 140.25405884 11.41372681
		 15.81357861 140.055328369 10.90246582 17.047056198 138.43978882 11.86090851 13.10837555 138.99240112 11.75297546
		 14.88313198 136.93492126 11.94908142 9.99370861 138.39512634 13.22728729 11.1338644 136.58757019 13.34062958
		 7.29545403 137.57362366 14.92063904 8.29581261 135.44715881 15.16339111 4.2286377 136.91653442 16.27506256
		 4.84343243 134.58078003 16.74636841 0.91295457 136.69018555 16.51084137 0.71912771 134.12347412 17.11196136
		 -2.45391488 137.082000732 16.32321167 -3.10060596 134.84040833 16.77580261 -5.54039049 138.027770996 15.59954834
		 -6.68475389 136.039352417 15.83035278 -8.23607349 139.23878479 14.14077759 -9.53823757 137.57669067 14.18749237
		 -10.61871815 140.385849 12.50113678 -12.58489037 138.64222717 12.56676483 -13.2045002 141.47946167 10.66203308
		 -15.030143738 139.9372406 10.88015747 -15.082810402 143.26654053 9.045837402 -16.38800812 142.14337158 9.9045105
		 -16.35786438 145.31292725 8.22329712 -17.62488365 144.52024841 9.27676392 -17.58428001 147.23188782 7.85931396
		 -18.83755493 146.55760193 8.51325989 -18.74309158 149.031570435 6.78157043 -19.95557213 148.38493347 6.63813782
		 -19.53139496 150.63119507 4.69882202 -20.78311348 150.18196106 4.66659546 -19.75395393 151.54516602 2.44831848
		 -21.084163666 150.82835388 2.496521 -19.72241783 152.037796021 0.065994263 -21.23694229 151.3283844 0.1985321
		 -19.41819191 152.038757324 -3.4588623 -21.068054199 151.31115723 -3.26725769 -18.83262253 151.41946411 -8.024734497
		 -20.42938042 150.81329346 -7.96934509 -18.32472038 150.58319092 -10.18092346 -19.73494148 149.84515381 -10.21844482
		 -17.43867111 149.38623047 -11.72465515 -18.56218529 148.64878845 -12.10029602 -15.93721676 147.754776 -12.94000244
		 -16.92105484 147.22431946 -13.82318115 -14.32323074 146.036651611 -13.83566284 -14.84570694 145.13673401 -14.85528564
		 -12.80665588 144.17414856 -14.28643799 -13.81200981 143.87852478 -14.86419678 -11.79381371 142.37245178 -14.51202393
		 -12.90351391 142.28839111 -14.92227173 -11.53538513 140.40341187 -14.56895447 -12.67844296 140.46109009 -14.71627808
		 -11.74543095 138.22550964 -14.43641663 -12.93425941 138.43908691 -14.38897705 -11.98281193 136.016540527 -14.34860229
		 -13.20805836 136.32919312 -14.19801331 -12.23408318 133.92538452 -14.39013672 -13.49249458 134.27166748 -14.17878723
		 -12.53325558 131.74462891 -14.28175354 -13.88745975 132.067382813 -13.94332886 -12.93135071 130.23191833 -14.1628418
		 -14.39006805 130.62980652 -13.73269653 -13.49109173 128.036499023 -13.98490906 -15.12357044 128.43241882 -13.54086304
		 -14.16632271 125.79447937 -13.88755798 -16.023555756 126.16123199 -13.43784332 -14.78436089 123.92408752 -13.87490845
		 -16.95745659 123.79425812 -13.32967377 -17.90809059 121.40901947 -13.20555878 -12.68643379 125.56963348 -14.30919647
		 -12.16614151 127.79468536 -14.37662506 -11.085601807 127.70516968 -14.64202881 -11.74157047 129.98907471 -14.49978638
		 -10.75588989 129.90704346 -14.62878418 -9.8934021 129.92276001 -14.61413574 -10.52235699 131.36764526 -14.4745636
		 -9.68930054 131.65306091 -14.38893127 -8.86530685 131.74790955 -14.30278015 -9.50329876 133.87242126 -14.065856934
		 -8.68221283 133.9989624 -14.015686035 -7.70098543 134.27841187 -14.31242371 -8.47184563 136.41981506 -13.81993103
		 -7.56551027 136.59906006 -14.11665344 -6.48513746 136.90106201 -14.4760437 -7.44078588 138.85610962 -13.87510681
		 -6.37813663 139.16192627 -14.20761108 -5.065097809 139.32380676 -14.42318726 -6.40183163 141.50456238 -13.71899414
		 -5.08860445 141.70074463 -13.93409729 -3.47841597 141.83995056 -13.99058533 -5.18782902 144.0043487549 -13.26226807
		 -3.49464536 144.12799072 -13.24488831 -1.58766484 144.16072083 -13.1108551 -3.52121902 146.30305481 -12.26043701
		 -1.58711779 146.34062195 -12.11772156 0.40445879 146.29771423 -12.054595947 -1.56861162 148.66717529 -11.050628662
		 0.39762998 148.67950439 -11.00047302246 2.39388871 148.66195679 -11.072036743 0.38529187 150.74423218 -9.81570435
		 2.36271858 150.80253601 -9.88215637 4.38319016 150.84498596 -10.034362793 2.33566618 153.11271667 -8.57553101
		 4.31918287 153.12275696 -8.64216614 6.37729216 153.13334656 -8.76982117 4.1368413 154.63244629 -6.8609314
		 6.00016927719 154.63638306 -6.92462158 8.18222713 154.85198975 -6.99795532 5.85813284 155.52392578 -4.85725403
		 7.57979774 155.45918274 -4.63215637 5.68697214 155.90184021 -3.095870972;
	setAttr ".vt[498:663]" 7.23108101 155.83612061 -2.84580994 4.045070648 155.47184753 -4.98876953
		 3.88361454 155.88856506 -3.27581787 2.21176028 155.50547791 -5.17416382 2.03249836 155.91734314 -3.53443909
		 0.42239466 155.5541687 -5.34272766 0.35489848 156.022979736 -3.95599365 -1.40518546 155.50366211 -5.21617126
		 -1.086709619 155.97932434 -3.6446228 -3.21847939 155.47621155 -4.96405029 -2.85611367 155.93927002 -3.14241028
		 -5.10367346 155.52015686 -4.76235962 -4.75653601 155.98400879 -2.75917053 -7.062819004 155.47157288 -4.63682556
		 -6.45693207 156.035598755 -2.2043457 -5.25622654 154.63510132 -7.087341309 -7.28464746 154.71313477 -7.052322388
		 -9.36106682 154.14308167 -6.78643799 -11.43502045 153.37794495 -7.12078857 -7.40539169 152.68945313 -8.7837677
		 -9.42376423 152.2244873 -8.65194702 -11.44277573 151.47483826 -8.92929077 -13.26278782 150.85414124 -9.32688904
		 -13.4349823 152.44953918 -7.86070251 -9.3205719 150.021194458 -9.99736023 -11.11114788 149.42910767 -10.11299133
		 -12.68256092 149.062103271 -10.51307678 -13.91818523 148.60731506 -11.10658264 -14.77877903 150.28509521 -10.058044434
		 -10.41804981 147.29867554 -11.10786438 -11.71517944 147.090118408 -11.28077698 -12.77050018 146.87336731 -11.85997009
		 -13.63332081 146.5717926 -12.7207489 -14.90189648 148.13194275 -11.88543701 -10.59162426 145.080688477 -11.98023987
		 -11.46298695 144.97137451 -12.35719299 -12.2287035 144.75469971 -13.20025635 -10.34109783 142.94471741 -12.85113525
		 -11.070596695 142.79830933 -13.62516785 -9.78225803 140.81367493 -13.34979248 -10.56653214 140.66188049 -14.0084838867
		 -9.91043854 138.54910278 -13.6771698 -10.77699852 138.18092346 -14.13896179 -10.12612534 136.041625977 -13.89295959
		 -10.98436069 135.87518311 -14.24468994 -10.31137562 133.69343567 -14.20697021 -11.1952877 133.671875 -14.43133545
		 -11.44713402 131.4564209 -14.52581787 -9.32853794 136.19595337 -13.7447052 -9.13406849 138.60279846 -13.51846313
		 -8.33209038 138.65718079 -13.59461975 -9.035474777 140.79837036 -13.12272644 -8.26937485 140.87342834 -13.19372559
		 -7.41103458 141.10609436 -13.45339966 -8.74084663 143.0574646 -12.63824463 -7.78222466 143.34857178 -12.85006714
		 -6.63573027 143.78050232 -13.082397461 -8.35933685 145.54064941 -12.10992432 -6.95601273 145.98884583 -12.27624512
		 -5.32146454 146.1988678 -12.34799194 -7.21692944 148.085479736 -11.21737671 -5.42429399 148.49331665 -11.30178833
		 -3.52996373 148.61721802 -11.18455505 -5.47584248 150.65031433 -10.18409729 -3.5378499 150.73843384 -10.055801392
		 -1.59426737 150.7245636 -9.87194824 -3.51644635 153.054992676 -8.78639221 -1.6024431 153.04234314 -8.63356018
		 0.3780466 153.053314209 -8.5813446 -1.53266859 154.67304993 -6.95422363 0.37609997 154.69488525 -6.97412109
		 2.26883984 154.68986511 -6.9025116 -3.40136123 154.68534851 -6.99822998 -5.44058514 152.92080688 -8.83988953
		 -7.41178799 150.41969299 -10.12612915 -8.91438198 147.71128845 -11.16700745 -9.56819057 145.21383667 -11.9551239
		 -9.55644512 142.9303894 -12.59031677 -16.10555267 149.75683594 -10.89001465 -16.85061073 151.21591187 -9.57614136
		 -15.20654678 151.77983093 -8.63311768 -17.20798874 152.022521973 -7.56159973 -15.50504398 152.76992798 -6.71766663
		 -13.66550922 153.63417053 -6.010696411 -15.94566441 153.26292419 -3.097335815 -14.047814369 154.19480896 -2.67984009
		 -16.38126945 153.1124115 0.16902161 -14.52693176 153.80696106 0.52058411 -16.73259544 152.66314697 2.47618103
		 -15.12531757 153.24693298 2.57810974 -16.75982857 151.72111511 4.30749512 -15.19980907 152.45407104 4.18727112
		 -16.088119507 150.38755798 5.57298279 -14.79847336 151.16195679 5.29573059 -14.98555756 148.84541321 6.36183167
		 -13.7215271 149.74694824 6.37698364 -13.6954813 147.23928833 7.41903687 -12.45001888 148.25982666 7.69490051
		 -12.214715 145.71020508 9.061019897 -10.96953487 146.93479919 9.2625885 -10.18388748 144.55819702 10.78623962
		 -9.073056221 146.032226563 10.76559448 -8.25679111 143.6025238 12.29095459 -7.30814171 145.14616394 12.1191864
		 -6.25250578 142.73872375 13.64311218 -5.49005604 144.41085815 13.22761536 -4.090560913 142.0050201416 14.63591766
		 -3.58144403 143.82081604 13.94880676 -1.74546981 141.46450806 15.20113373 -1.57657301 143.41888428 14.3916626
		 0.96573335 141.21563721 15.35204315 0.88210022 143.20141602 14.5383606 3.38582706 141.28585815 15.016601563
		 2.98812747 143.25852966 14.30682373 5.76189137 141.63557434 14.20749664 5.081956863 143.54190063 13.77098083
		 7.9901433 142.14854431 12.88330078 7.080993652 143.90368652 12.63780212 10.12369633 142.80151367 11.50338745
		 9.056607246 144.43157959 11.30046082 12.5358057 143.64089966 9.97418213 11.26864338 145.077178955 9.94692993
		 14.25391006 145.047348022 8.434021 12.9043026 146.27520752 8.54573059 15.65470791 146.6729126 7.60697937
		 14.12424755 147.68226624 7.23652649 16.72145081 148.34585571 7.12478638 15.12879562 149.17214966 6.46284485
		 17.62825775 149.81344604 6.44340515 15.96131325 150.60778809 5.76844788 18.39795303 150.82807922 5.18121338
		 16.61753273 151.67303467 4.78286743 18.97799492 151.40194702 3.38180542 17.14766312 152.23971558 3.34619141
		 19.28486061 151.7366333 1.3729248 21.16296577 150.072113037 3.37745667 21.50473595 150.36134338 1.4052124
		 21.49431419 150.581604 -0.66203308 21.26653481 150.79550171 -2.85743713 20.75544739 150.45948792 -6.023345947
		 19.37801933 149.45968628 -9.25144958 17.39412117 148.041305542 -11.57858276 15.17314911 146.38699341 -13.064224243
		 14.92771244 148.022506714 -11.59597778 13.21728134 144.40533447 -13.89601135 13.18073845 146.017028809 -12.5133667
		 12.60664749 147.014129639 -11.63642883 11.52442551 143.74455261 -13.14326477 11.10422325 144.66143799 -12.37886047
		 10.39708614 145.32049561 -12.15382385 9.87711239 142.11357117 -12.88320923 9.23165512 142.64707947 -12.759552
		 8.40811825 143.10975647 -12.93450928 8.7780695 140.181427 -13.047058105 7.91397715 140.63674927 -13.23564148
		 6.94321156 141.0098114014 -13.45223999 8.027462006 138.25704956 -13.44622803 7.047093391 138.6486969 -13.71252441
		 5.88165379 138.9956665 -14.022857666 7.26858759 136.3031311 -13.8631897 6.072705746 136.65751648 -14.20214844
		 4.54836559 136.89173889 -14.503479 6.26710558 134.40104675 -14.34770203 4.73628426 134.61347961 -14.64657593
		 2.80354452 134.79864502 -14.77458191 4.96683216 132.4258728 -14.739151;
	setAttr ".vt[664:829]" 3.0033154488 132.61209106 -14.84709167 0.66587025 132.73513794 -14.85174561
		 3.26909828 130.58378601 -14.89100647 0.85131222 130.73986816 -14.88723755 -1.48360205 130.85845947 -14.91270447
		 1.022405028 128.91845703 -14.89964294 -1.44904566 129.012619019 -14.91633606 -3.71176577 128.81442261 -14.91648865
		 -1.4347403 127.20709991 -14.91727448 -3.85139132 126.95692444 -14.91270447 -5.81774998 126.70529175 -14.90409851
		 -4.052989006 125.060340881 -14.93151093 -6.01406765 124.77359772 -14.93395233 -7.51528692 124.31558228 -14.89329529
		 -6.12448883 122.63965607 -14.96285248 -7.66297197 122.2652359 -14.96477509 -8.94793701 121.74850464 -14.92552185
		 -7.81621122 120.0040664673 -14.99556732 -9.19588089 119.59383392 -14.97711945 -10.47258377 119.2173996 -14.92498016
		 -9.45734787 117.31544495 -15.0089797974 -10.87710953 116.91623688 -14.93556976 -12.29996109 116.57391357 -14.80841064
		 -11.26174545 114.58427429 -14.96995544 -12.82113457 114.26263428 -14.83545685 -14.42899513 114.031326294 -14.62596893
		 -13.34412766 111.81101227 -14.88643646 -15.084255219 111.59876251 -14.68132782 -13.93824196 109.11174774 -14.95451355
		 -15.83555984 108.91347504 -14.74167633 -14.55449104 106.37351227 -15.031860352 -16.64222145 106.18447876 -14.8034668
		 -15.18277359 103.61109161 -15.12152863 -17.47628021 103.42527771 -14.86190033 -15.79820251 100.85157013 -15.23071289
		 -18.30288124 100.66333771 -14.95290375 -16.34876442 98.09538269 -15.37445068 -19.039140701 97.91280365 -15.074111938
		 -16.80474281 95.32219696 -15.56554413 -19.64863968 95.13362122 -15.24236298 -17.13933372 92.52498627 -15.79833221
		 -20.096588135 92.33599854 -15.44065094 -17.33249092 89.71689606 -16.071258545 -20.37085342 89.52983093 -15.67649841
		 -17.36865997 86.91088104 -16.36471558 -20.43163681 86.74241638 -15.93497467 -17.26994324 84.097305298 -16.68077087
		 -20.30832672 83.94571686 -16.2368927 -17.18060303 81.19320679 -17.02444458 -20.34398842 80.54434967 -16.61290741
		 -14.42750359 84.34269714 -16.98512268 -14.40351868 81.4940033 -17.30327606 -14.41394043 78.68067932 -17.62900543
		 -17.10046387 78.40113068 -17.36717987 -14.44426155 75.93215179 -17.9585495 -17.10576057 75.6855545 -17.70088196
		 -14.47110176 73.2302475 -18.29821014 -17.11959457 72.99450684 -18.044593811 -14.43467903 70.55548859 -18.65020752
		 -17.037876129 70.28121948 -18.38552094 -14.27394104 67.91588593 -19.0012435913 -16.86057663 67.56813812 -18.73335266
		 -14.021043777 65.30649567 -19.34436798 -16.68039894 64.87817383 -19.088394165 -13.77345085 62.73442078 -19.67594147
		 -16.52592278 62.23879623 -19.44334793 -13.46051407 60.18357086 -19.99066162 -16.29143715 59.65538788 -19.76907349
		 -13.12946129 57.62088394 -20.28304672 -16.1476078 57.060142517 -20.085121155 -12.70267105 55.054443359 -20.58795166
		 -15.90400124 54.50849533 -20.3989296 -10.1946907 58.27205658 -20.40830612 -9.58818626 55.7397995 -20.71327972
		 -10.70259285 60.760746 -20.11355972 -8.052722931 61.44739532 -20.17962646 -11.093309402 63.25727463 -19.79890823
		 -8.43949318 63.87150574 -19.86075211 -5.75626278 64.56594849 -19.87104797 -8.72315979 66.32197571 -19.53152466
		 -5.98384094 66.9432373 -19.54191589 -3.20999813 67.58563995 -19.51273346 -3.05543232 65.28947449 -19.84541321
		 -0.43280828 68.18141937 -19.46235657 -0.32794082 65.91988373 -19.80238342 2.28630209 68.65641785 -19.35910034
		 2.3545413 66.33808136 -19.70381927 4.90587616 69.025634766 -19.22009277 4.93824196 66.60964966 -19.5602417
		 7.45093393 69.33917999 -19.057853699 7.47335768 66.80657959 -19.38671112 7.44233036 64.28025055 -19.71138763
		 9.82811928 67.0034713745 -19.14521027 9.80238533 69.63304901 -18.83430481 11.99058533 69.9693985 -18.56243896
		 12.019943237 67.28094482 -18.85176086 14.11706352 70.38078308 -18.24028015 14.13096046 67.69077301 -18.50531769
		 16.31939697 70.87223816 -17.80786896 16.33022881 68.24198151 -18.053977966 18.71417809 71.43103027 -17.27780151
		 18.74298859 68.88179016 -17.48641205 21.27272797 72.003112793 -16.56689453 21.32577133 69.51333618 -16.7141037
		 21.39291954 67.073295593 -16.90990448 18.73505974 73.99783325 -17.1075592 21.27450752 74.49724579 -16.44585419
		 18.7944622 76.54175568 -16.99290466 21.32656097 76.96757507 -16.35385132 18.88178062 79.055076599 -16.91983795
		 21.41331482 79.43120575 -16.30325317 18.98715782 81.55635071 -16.85432434 21.53040886 81.8812561 -16.26160431
		 19.08036232 84.037338257 -16.77111816 21.63656807 84.30134583 -16.20536041 19.14546013 86.502388 -16.67082977
		 21.72338867 86.72142029 -16.13545227 19.069665909 88.94966125 -16.53535461 21.66782188 89.095687866 -16.016166687
		 18.85190964 91.37858582 -16.35492706 21.43349648 91.44999695 -15.86138916 18.52766609 93.78849792 -16.1289978
		 21.093029022 93.79627228 -15.67118073 18.099990845 96.17360687 -15.85366058 20.65221977 96.1190033 -15.4311142
		 17.60800362 98.52571106 -15.55982971 20.12692261 98.42150879 -15.1686554 17.058368683 100.84038544 -15.27973938
		 19.54053497 100.69230652 -14.92378235 16.45938873 103.11230469 -15.041702271 18.89193916 102.91788483 -14.72870636
		 15.85758591 105.3366394 -14.8631897 18.20101357 105.093070984 -14.58590698 20.65078545 104.94049072 -14.18625641
		 17.51264191 107.25382996 -14.50888062 19.8758564 107.087234497 -14.12388611 16.86755562 109.52518463 -14.44011688
		 19.08489418 109.243927 -14.077377319 16.20620918 111.77211761 -14.39667511 18.29154778 111.44302368 -14.038131714
		 15.54372597 113.75831604 -14.34334564 17.54928207 113.56752014 -14.0018692017 14.94229317 115.74865723 -14.30718994
		 16.85206413 115.63005066 -13.9551239 14.35845375 117.86804962 -14.24832916 16.17319298 117.69497681 -13.89839172
		 13.77266312 119.9838562 -14.17022705 15.4850502 119.860672 -13.83023071 13.16982174 122.2010498 -14.095787048
		 14.80778217 122.043037415 -13.77420807 12.68405819 124.27101135 -14.014015198 14.22321892 124.090293884 -13.69919586
		 12.28281021 126.31547546 -14.0020751953 13.73855209 126.12728119 -13.70215607 11.91115284 128.4150238 -14.061752319
		 13.28042698 128.15786743 -13.78973389 11.5495615 130.49009705 -14.11010742 12.8273201 130.17182922 -13.92169189
		 11.24943161 131.95314026 -13.99783325 12.47032833 131.58355713 -13.93154907 10.97455406 134.16091919 -13.86550903
		 12.14918327 133.58633423 -13.904953 10.6880846 136.51792908 -13.73530579 11.85826874 135.56752014 -13.89187622
		 10.52229881 138.878479 -13.65527344 11.6369772 137.84359741 -13.99212646;
	setAttr ".vt[830:995]" 10.50871658 141.31893921 -13.50003052 11.4521389 140.17196655 -14.15312195
		 11.85065269 142.33581543 -14.1337738 9.6263504 139.63258362 -13.18778992 9.7732296 137.21563721 -13.39250183
		 8.91807652 137.79780579 -13.26249695 9.96799755 134.91172791 -13.59364319 9.10824776 135.46476746 -13.4646759
		 8.23691463 135.9317627 -13.59521484 9.3177681 133.18565369 -13.7003479 8.45413685 133.63580322 -13.75010681
		 7.47744465 133.98933411 -14.020507813 8.66703892 131.64515686 -13.99226379 7.68825388 131.97250366 -14.22052002
		 6.49367285 132.23309326 -14.48652649 7.94546986 129.91343689 -14.36503601 6.75879145 130.1628418 -14.59420776
		 5.23575926 130.35935974 -14.80247498 7.081160069 128.29151917 -14.67961121 5.52950239 128.45736694 -14.83787537
		 3.56000996 128.73150635 -14.90866089 5.57469225 126.5799408 -14.88339233 3.58375263 126.92636871 -14.90831757
		 1.022670269 127.16178131 -14.89476776 3.69938684 125.10077667 -14.92317963 1.17242289 125.30519867 -14.92127228
		 -1.53534031 125.27610779 -14.92167664 0.95165408 123.13508606 -14.92643738 -1.71134782 123.14115143 -14.9378891
		 -4.17024994 122.94857788 -14.9566803 -1.88651681 120.92884827 -14.98106384 -4.26829815 120.73249817 -14.99396515
		 -6.21010637 120.4082489 -14.99980164 -4.32503414 118.56557465 -15.071922302 -6.26944208 118.20519257 -15.068244934
		 -7.94829607 117.76704407 -15.051742554 -6.32003546 115.94212341 -15.16340637 -8.07021904 115.4852829 -15.1255722
		 -9.69399261 115.0091629028 -15.063575745 -8.20127296 113.12876129 -15.21701813 -9.93735695 112.62728119 -15.13606262
		 -11.63782883 112.17716217 -15.029563904 -10.21123886 109.99725342 -15.2246933 -12.067186356 109.48854065 -15.10384369
		 -10.48865318 107.26809692 -15.33152008 -12.50346184 106.75375366 -15.19834137 -10.75675201 104.49971771 -15.46111298
		 -12.93946266 103.98728943 -15.30715942 -11.0055427551 101.7051239 -15.61161804 -13.3557415 101.22206879 -15.43527985
		 -11.23156166 98.89212036 -15.79327393 -13.74103737 98.44437408 -15.5978775 -11.42812729 96.066070557 -16.010375977
		 -14.064876556 95.65286255 -15.80400085 -11.58189392 93.22520447 -16.27210999 -14.30545235 92.8409729 -16.058418274
		 -11.67587471 90.36828613 -16.5712738 -14.44523621 90.01361084 -16.35139465 -11.7094326 87.50101471 -16.87847137
		 -14.47809219 87.17823792 -16.66693878 -11.69320297 84.63809204 -17.18570709 -9.040712357 87.84610748 -17.052467346
		 -9.014303207 84.9717865 -17.34629059 -8.99741936 82.13011169 -17.63938141 -11.68748283 81.79498291 -17.49095154
		 -9.0030612946 79.34251404 -17.93099213 -11.70804596 78.99189758 -17.80090332 -9.016723633 76.61915588 -18.23093414
		 -11.73930931 76.24733734 -18.11711884 -9.020534515 73.96138 -18.54192352 -11.75517464 73.56210327 -18.44915771
		 -8.99333954 71.36368561 -18.86883545 -11.72883224 70.92527008 -18.78978729 -8.90440559 68.81576538 -19.19814301
		 -11.62765312 68.3249588 -19.13243866 -11.41676331 65.76639557 -19.47080231 -6.22013903 71.86208344 -18.89801025
		 -6.13654518 69.37168121 -19.21896362 -3.40642214 72.40113831 -18.88722992 -3.32479572 69.95874786 -19.19264984
		 -0.60264087 72.95141602 -18.84735107 -0.52427852 70.53124237 -19.15261078 2.13602448 73.47383881 -18.75408173
		 2.21468687 71.035827637 -19.048171997 4.78421688 73.95637512 -18.62019348 4.85592031 71.47278595 -18.91066742
		 7.31799793 74.40756226 -18.48646545 7.38882113 71.8686142 -18.75045013 9.71198082 74.84108734 -18.30738831
		 9.76550293 72.24796295 -18.54491425 11.96913528 75.27017212 -18.090545654 11.97815514 72.63298035 -18.29544067
		 14.16242599 75.69026184 -17.81970215 14.1321106 73.046813965 -18.0032043457 16.4009037 76.11120605 -17.45474243
		 16.34424019 73.49919891 -17.59925079 14.20032501 78.2951355 -17.68645477 16.47712898 78.68682861 -17.34505463
		 14.23519516 80.87489319 -17.56845093 16.5606842 81.22599792 -17.25674438 14.2250309 83.45483398 -17.45462036
		 16.62115669 83.75879669 -17.159729 14.16394997 86.03326416 -17.31601715 16.63204956 86.28356934 -17.040328979
		 14.041286469 88.6082077 -17.14774323 16.52965164 88.80093384 -16.88851929 13.80890846 91.17655945 -16.92858124
		 16.31471252 91.30254364 -16.69241333 13.46890068 93.727211 -16.66412354 15.98668861 93.78448486 -16.44032288
		 13.077705383 96.22718048 -16.36145782 15.57912636 96.2203064 -16.15074158 12.65609169 98.68125916 -16.040893555
		 15.12556267 98.61954498 -15.83917236 12.22553253 101.11440277 -15.72305298 14.62407875 100.98805237 -15.53504944
		 11.81811333 103.50676727 -15.44235992 14.11024857 103.31621552 -15.26943207 11.44051552 105.85986328 -15.22529602
		 13.61651611 105.60077667 -15.065124512 11.097969055 108.16571808 -15.080062866 13.17132568 107.88371277 -14.93390656
		 15.3138504 107.61936951 -14.75462341 12.80651093 110.27555847 -14.85728455 14.84472656 110.071144104 -14.68990326
		 12.3932476 112.47409821 -14.79244232 14.30279922 112.30387878 -14.63263702 11.974617 114.36587524 -14.72575378
		 13.73586273 114.1362915 -14.57235718 11.63091469 116.3613739 -14.67622375 13.21700668 116.0092315674 -14.52580261
		 11.33263969 118.4200058 -14.62493134 12.78204346 118.066970825 -14.47193909 10.98842621 120.54997253 -14.57089233
		 12.28546715 120.2227478 -14.40007019 10.64013863 122.78462982 -14.48906708 11.80667019 122.45379639 -14.33234406
		 10.36231136 124.90374756 -14.36940002 11.42722416 124.538414 -14.23944855 10.038598061 127.039291382 -14.31071472
		 11.017539024 126.71986389 -14.25717163 9.79322624 129.15145874 -14.16955566 10.7202816 128.81677246 -14.20698547
		 9.53790665 131.29194641 -13.97590637 10.43126392 130.94422913 -14.088882446 10.18882656 132.67236328 -13.83525085
		 8.91583824 129.53033447 -14.18850708 9.13581181 127.43173981 -14.36678314 8.18480968 127.87987518 -14.51309967
		 9.41424847 125.32876587 -14.4568634 8.36021233 125.87055969 -14.65054321 7.18606091 126.30450439 -14.77842712
		 8.50673676 123.70160675 -14.70165253 7.23195267 124.33689117 -14.82158661 5.68481159 124.76189423 -14.89313507
		 7.15088749 122.080703735 -14.84205627 5.50948572 122.54833984 -14.8901062 3.47266126 122.91836548 -14.91662598
		 5.32008028 120.31445313 -14.91964722 3.22237563 120.68183899 -14.94889832 0.71471596 120.91362762 -14.96631622
		 2.98963547 118.55921173 -15.033943176 0.49962854 118.76592255 -15.056632996 -2.021673918 118.77429199 -15.065567017
		 0.34879863 116.55358887 -15.17562103 -2.11054277 116.52606201 -15.18630981;
	setAttr ".vt[996:1161]" -4.36137629 116.31339264 -15.17928314 -2.15501189 114.22560883 -15.30820465
		 -4.38922405 113.99319458 -15.2984314 -6.37452412 113.6095047 -15.26865387 -4.40240383 111.52079773 -15.42518616
		 -6.43345499 111.08896637 -15.38592529 -8.3471508 110.55575562 -15.31712341 -6.480299 108.36721039 -15.51582336
		 -8.49533081 107.83540344 -15.43637848 -6.50465345 105.57743835 -15.6752243 -8.62314987 105.056282043 -15.5822525
		 -6.50350761 102.73867798 -15.86553192 -8.73317719 102.23348999 -15.75642395 -6.49632645 99.85395813 -16.083190918
		 -8.82838058 99.38454437 -15.95808411 -6.49096298 96.94610596 -16.33240509 -8.91395569 96.51321411 -16.19015503
		 -6.48448753 94.026977539 -16.59831238 -8.98674965 93.63108063 -16.46016693 -6.46919966 91.11183929 -16.87885284
		 -9.032258987 90.73838806 -16.74913788 -6.43169355 88.21265411 -17.16862488 -3.95413399 91.48638153 -16.93837738
		 -3.86327839 88.5981369 -17.22150421 -3.76541662 85.74467468 -17.49962616 -6.37874079 85.34164429 -17.46685028
		 -3.67258358 82.93638611 -17.77046967 -6.32925892 82.51096344 -17.73352814 -3.59460592 80.18849945 -18.032859802
		 -6.29775143 79.7412796 -18.01386261 -3.5300355 77.51628876 -18.3067627 -6.28120375 77.043144226 -18.29511261
		 -3.47223234 74.92072296 -18.58743286 -6.26023674 74.41862488 -18.59203339 -0.77736652 78.022247314 -18.28420258
		 -0.68159068 75.44765472 -18.55937195 1.93404353 78.54438782 -18.2207489 2.046554565 75.97593689 -18.47170258
		 4.57279205 79.065673828 -18.14948273 4.69218826 76.48485565 -18.36812592 7.11962271 79.57141113 -18.087059021
		 7.23106432 76.97278595 -18.26832581 9.54981995 80.045410156 -17.96445465 9.64378548 77.43532562 -18.12466431
		 11.91691208 80.48069 -17.79664612 11.95545959 77.87664795 -17.93018341 9.43561554 82.6749115 -17.81317139
		 11.83306503 83.093849182 -17.65987396 9.29427147 85.32337952 -17.64104462 11.73194313 85.71524811 -17.50933838
		 9.099945068 87.98484039 -17.44525146 11.57785988 88.3391571 -17.32260132 8.8161602 90.65421295 -17.20101929
		 11.31884575 90.96234131 -17.095115662 8.47895145 93.32644653 -16.92427063 10.97118187 93.57814789 -16.8188858
		 8.13348961 95.99123383 -16.6134491 10.58727455 96.15760803 -16.51113892 7.81815958 98.62692261 -16.29507446
		 10.21439362 98.69526672 -16.1859436 7.53849697 101.23160553 -15.97722626 9.87380409 101.19801331 -15.86512756
		 7.31726789 103.79804993 -15.70157623 9.57021904 103.66687012 -15.58071899 7.14291716 106.32860565 -15.49017334
		 9.3027401 106.10321045 -15.36408234 7.013201714 108.80184174 -15.33628082 9.07742691 108.48738861 -15.21238708
		 6.93316317 111.21005249 -15.21796417 8.89634132 110.80952454 -15.10593414 10.79553223 110.41753387 -14.98382568
		 8.7615366 113.023536682 -15.018348694 10.53120041 112.62614441 -14.90882111 8.67029381 115.13006592 -14.93896484
		 10.31256866 114.70281219 -14.84133148 8.60549355 117.24416351 -14.87213898 10.11832619 116.79586029 -14.78781891
		 8.56354141 119.37451935 -14.81853485 9.94678879 118.91506958 -14.74404907 8.53572655 121.57513428 -14.77933502
		 9.78387642 120.99279785 -14.68336487 9.58582497 123.21850586 -14.60037231 7.060251236 119.8547821 -14.8759613
		 6.97907257 117.72177887 -14.9426651 5.14209223 118.18723297 -14.99669647 6.92454767 115.58815765 -15.025398254
		 4.99580908 116.032218933 -15.096031189 2.80170345 116.38188934 -15.14864349 4.89622593 113.84564972 -15.20265961
		 2.66593742 114.14444733 -15.26499176 0.25134236 114.27450562 -15.30187988 2.60525322 111.82243347 -15.39204407
		 0.20853078 111.89653015 -15.43688202 -2.17165732 111.79640198 -15.44443512 0.22081065 109.25186157 -15.58931732
		 -2.14467669 109.10684967 -15.59358215 -4.38874769 108.80261993 -15.56801605 -2.071977615 106.33492279 -15.77725983
		 -4.34243727 106.014068604 -15.74097443 -1.96585417 103.50029755 -15.99189758 -4.27093077 103.16880035 -15.94558716
		 -1.84789062 100.60586548 -16.23405457 -4.19018364 100.26571655 -16.17712402 -1.72057557 97.68035889 -16.48444366
		 -4.1092639 97.33595276 -16.42506409 -1.5887084 94.75749969 -16.72261047 -4.034049034 94.40142822 -16.67921448
		 -1.45453501 91.86275482 -16.98003387 0.85551471 95.096710205 -16.74246216 1.038815498 92.24177551 -17.0053787231
		 1.22592533 89.42062378 -17.28439331 -1.31408024 89.0016174316 -17.25693512 1.41543102 86.63204193 -17.53913116
		 -1.16948247 86.1784668 -17.52682495 1.60462105 83.8822937 -17.77342224 -1.027842283 83.39746857 -17.77581024
		 1.78493702 81.18249512 -17.99117279 -0.89562356 80.67657471 -18.028907776 4.21988344 84.37809753 -17.74414825
		 4.41855335 81.69839478 -17.94999695 6.79931736 84.87030792 -17.72167969 6.98008871 82.20493317 -17.90567017
		 3.99220181 87.09992981 -17.5243454 6.5616765 87.56141663 -17.50226593 3.75976419 89.84873962 -17.27019501
		 6.28872967 90.27436066 -17.25485992 3.52847004 92.6236496 -16.9956131 6.0050215721 92.99512482 -16.97389221
		 3.30021977 95.42337799 -16.7155304 5.71694994 95.73524475 -16.67883301 3.081046104 98.24421692 -16.4434433
		 5.44714832 98.47122192 -16.37731171 2.88949728 101.064903259 -16.16828156 5.22325277 101.18701172 -16.078315735
		 2.74652958 103.84657288 -15.92333984 5.052350044 103.87122345 -15.81735229 2.65277863 106.57870483 -15.71068573
		 4.93671083 106.50032806 -15.60919189 2.6074338 109.23236847 -15.53591919 4.87123013 109.07220459 -15.44650269
		 4.85481644 111.57392883 -15.31588745 6.9045682 113.44488525 -15.11767578 0.28171575 106.52705383 -15.77487183
		 0.38740277 103.7273407 -15.99832153 0.51904988 100.8699646 -16.2427597 0.6796782 97.98027039 -16.49695587
		 20.49334145 149.54393005 5.21513367 19.5303669 148.65847778 6.92370605 18.42982674 147.23147583 8.35676575
		 17.24668503 145.44595337 8.90342712 15.90778732 143.56755066 9.25065613 13.94717789 142.042678833 10.058776855
		 11.26613903 141.082275391 11.65864563 8.945858 140.30395508 13.069030762 6.49035311 139.63128662 14.56212616
		 3.80515599 139.1499176 15.58575439 1.0046895742 139.018173218 15.91326141 -1.99268389 139.30754089 15.81323242
		 -4.71348381 140.061691284 15.18541718 -7.14584112 140.9985199 13.94211578 -9.35626698 141.98791504 12.40644836
		 -11.76280594 142.97702026 10.72625732 -13.54302025 144.50331116 8.87872314 -14.97856808 146.25222778 7.48223877
		 -16.31080246 147.98144531 6.88752747 -17.43590736 149.65679932 6.22966003;
	setAttr ".vt[1162:1166]" -18.15187454 151.14337158 4.65458679 -18.32410049 152.11096191 2.45640564
		 -18.14767075 152.58171082 0.045211792 -17.78598785 152.62286377 -3.42460632 -7.44789219 155.88014221 -1.58418274;
	setAttr -s 3323 ".ed";
	setAttr ".ed[0:165]"  6 4 1 4 5 1 5 6 1 6 0 1 0 4 1 7 0 1 6 7 1 7 8 0 8 0 1
		 10 8 1 8 9 0 9 10 0 10 0 1 11 4 1 0 11 1 11 12 1 12 4 1 11 10 1 10 13 0 13 11 1 16 1 1
		 1 15 1 15 16 1 1 14 1 14 15 0 14 17 1 17 18 1 18 14 0 1 17 1 1 20 1 20 17 1 1 19 1
		 19 20 1 2 21 1 21 22 1 22 2 1 22 23 1 23 2 1 24 21 1 2 24 1 24 25 1 25 21 1 23 26 1
		 26 2 1 26 24 1 511 1166 1 1166 512 0 512 511 1 511 3 1 3 1166 1 28 31 1 31 29 0 29 28 1
		 28 30 1 30 31 1 33 30 1 30 32 1 32 33 1 33 31 0 35 32 1 32 34 1 34 35 1 35 33 0 36 37 1
		 37 35 0 35 36 1 34 36 1 38 37 1 36 38 1 38 39 1 39 37 0 40 39 1 38 40 1 40 41 1 41 39 0
		 42 43 1 43 41 0 41 42 1 40 42 1 43 44 1 44 45 1 45 43 0 42 44 1 46 47 1 47 45 0 45 46 1
		 44 46 1 48 49 1 49 47 0 47 48 1 46 48 1 50 51 1 51 49 0 49 50 1 48 50 1 52 53 1 53 51 0
		 51 52 1 50 52 1 55 53 0 53 54 1 54 55 1 52 54 1 54 57 1 57 55 0 54 56 1 56 57 1 56 59 1
		 59 57 0 56 58 1 58 59 1 58 61 1 61 59 0 58 60 1 60 61 1 60 63 1 63 61 0 60 62 1 62 63 1
		 62 65 1 65 63 0 62 64 1 64 65 1 64 67 1 67 65 0 64 66 1 66 67 1 66 69 1 69 67 0 66 68 1
		 68 69 1 68 71 1 71 69 0 68 70 1 70 71 1 73 70 1 70 72 1 72 73 1 73 71 0 75 72 1 72 74 1
		 74 75 1 75 73 0 74 77 1 77 75 0 74 76 1 76 77 1 76 79 1 79 77 0 76 78 1 78 79 1 78 81 1
		 81 79 0 78 80 1 80 81 1 16 81 1 80 16 1 15 81 0 82 80 1 78 82 1 82 83 1 83 80 1 84 80 1
		 83 84 1 84 16 1 86 83 1;
	setAttr ".ed[166:331]" 83 85 1 85 86 1 86 84 1 87 84 1 86 87 1 87 88 1 88 84 1
		 88 16 1 88 1 1 87 90 1 90 88 1 87 89 1 89 90 1 88 19 1 90 19 1 91 90 1 89 91 1 91 92 1
		 92 90 1 92 93 1 93 90 1 93 19 1 19 94 1 94 20 1 93 94 1 96 92 1 92 95 1 95 96 1 96 93 1
		 93 97 1 97 94 1 96 97 1 98 94 1 97 98 1 98 99 1 99 94 1 101 97 1 97 100 1 100 101 1
		 96 100 1 97 102 1 102 98 1 101 102 1 103 98 1 102 103 1 103 104 1 104 98 1 106 102 1
		 102 105 1 105 106 1 101 105 1 103 106 1 106 107 1 107 103 1 108 103 1 107 108 1 108 109 1
		 109 103 1 111 106 1 106 110 1 110 111 1 111 107 1 111 108 1 111 112 1 112 108 1 113 108 1
		 112 113 1 113 114 1 114 108 1 116 111 1 111 115 1 115 116 1 116 112 1 117 112 1 116 117 1
		 117 113 1 118 113 1 117 118 1 118 119 1 119 113 1 121 116 1 116 120 1 120 121 1 121 117 1
		 122 117 1 121 122 1 122 118 1 123 118 1 122 123 1 123 124 1 124 118 1 126 121 1 121 125 1
		 125 126 1 126 122 1 126 123 1 126 127 1 127 123 1 128 123 1 127 128 1 128 129 1 129 123 1
		 130 131 1 131 127 1 127 130 1 126 130 1 131 128 1 131 132 1 132 128 1 133 134 1 134 132 1
		 132 133 1 134 128 1 135 136 1 136 132 1 132 135 1 131 135 1 136 133 1 136 137 1 137 133 1
		 138 139 1 139 137 1 137 138 1 139 133 1 140 141 1 141 137 1 137 140 1 136 140 1 141 138 1
		 141 142 1 142 138 1 143 144 1 144 142 1 142 143 1 144 138 1 145 146 1 146 142 1 142 145 1
		 141 145 1 143 146 1 146 147 1 147 143 1 148 149 1 149 147 1 147 148 1 149 143 1 151 147 1
		 147 150 1 150 151 1 146 150 1 151 148 1 151 152 1 152 148 1 153 154 1 154 152 1 152 153 1
		 154 148 1 156 152 1 152 155 1 155 156 1 151 155 1 153 156 1 156 157 1 157 153 1 159 157 1
		 157 158 1;
	setAttr ".ed[332:497]" 158 159 1 159 153 1 161 157 1 157 160 1 160 161 1 156 160 1
		 158 161 1 161 162 1 162 158 1 163 164 1 164 162 1 162 163 1 164 158 1 166 162 1 162 165 1
		 165 166 1 161 165 1 163 166 1 166 167 1 167 163 1 169 167 1 167 168 1 168 169 1 169 163 1
		 171 167 1 167 170 1 170 171 1 166 170 1 168 171 1 171 172 1 172 168 1 174 172 1 172 173 0
		 173 174 0 174 168 1 176 172 0 172 175 1 175 176 1 171 175 1 178 176 0 176 177 1 177 178 1
		 175 177 1 180 178 0 178 179 1 179 180 1 177 179 1 182 180 0 180 181 1 181 182 1 179 181 1
		 184 182 0 182 183 1 183 184 1 181 183 1 186 184 0 184 185 1 185 186 1 183 185 1 188 186 0
		 186 187 1 187 188 1 185 187 1 189 190 1 190 188 0 188 189 1 187 189 1 191 192 1 192 190 0
		 190 191 1 189 191 1 193 194 1 194 192 0 192 193 1 191 193 1 195 196 1 196 194 0 194 195 1
		 193 195 1 198 195 1 195 197 1 197 198 1 198 196 0 200 197 1 197 199 1 199 200 1 200 198 0
		 202 199 1 199 201 1 201 202 0 202 200 0 205 206 1 206 203 0 203 205 1 203 204 1 204 205 1
		 208 205 1 205 207 1 207 208 1 208 206 0 210 207 1 207 209 1 209 210 1 210 208 0 212 209 1
		 209 211 1 211 212 1 212 210 0 213 214 1 214 212 0 212 213 1 211 213 1 215 216 1 216 214 0
		 214 215 1 213 215 1 216 217 1 217 218 1 218 216 0 215 217 1 218 219 1 219 220 1 220 218 0
		 217 219 1 220 221 1 221 222 1 222 220 0 219 221 1 222 223 1 223 224 1 224 222 0 221 223 1
		 225 226 0 226 224 0 224 225 1 223 225 1 228 225 0 225 227 1 227 228 1 223 227 1 230 228 0
		 228 229 1 229 230 1 227 229 1 232 230 0 230 231 1 231 232 1 229 231 1 234 231 1 231 233 1
		 233 234 1 234 232 0 236 233 1 233 235 1 235 236 1 236 234 0 22 235 1 235 23 1 22 236 0
		 238 235 1 235 237 1 237 238 1 233 237 1 23 238 1 238 26 1 237 239 1;
	setAttr ".ed[498:663]" 239 238 1 239 240 1 240 238 1 26 240 1 240 241 1 241 26 1
		 240 242 1 242 241 1 242 243 1 243 241 1 245 243 1 243 244 1 244 245 1 245 241 1 241 24 1
		 245 24 1 247 244 1 244 246 1 246 247 1 247 245 1 245 25 1 247 25 1 249 246 1 246 248 1
		 248 249 1 249 247 1 250 25 1 247 250 1 249 250 1 252 249 1 249 251 1 251 252 1 252 250 1
		 253 254 1 254 250 1 250 253 1 252 253 1 254 25 1 254 21 1 256 254 1 254 255 1 255 256 0
		 253 255 1 21 256 1 256 22 0 253 257 1 257 255 1 257 258 1 258 255 0 257 13 1 13 258 0
		 257 11 1 252 257 1 252 259 1 259 257 1 257 12 1 259 12 1 251 259 1 251 260 1 260 259 1
		 12 260 1 260 261 1 261 12 1 260 262 1 262 261 1 262 263 1 263 261 1 265 263 1 263 264 1
		 264 265 1 265 261 1 261 4 1 265 4 1 267 264 1 264 266 1 266 267 1 267 265 1 265 5 1
		 267 5 1 269 266 1 266 268 1 268 269 1 269 267 1 270 267 1 269 270 1 270 5 1 272 269 1
		 269 271 1 271 272 1 272 270 1 270 273 1 273 274 1 274 270 1 272 273 1 274 5 1 274 6 1
		 275 274 1 273 275 1 275 276 0 276 274 1 276 6 1 276 7 0 278 275 0 275 277 1 277 278 1
		 273 277 1 280 278 0 278 279 1 279 280 0 277 279 1 281 279 1 277 281 1 281 282 1 282 279 0
		 281 283 1 283 282 1 283 284 1 284 282 0 283 285 1 285 284 1 285 286 1 286 284 0 285 287 1
		 287 286 1 287 288 1 288 286 0 287 289 1 289 288 1 289 290 1 290 288 0 289 291 1 291 290 1
		 291 292 1 292 290 0 291 293 1 293 292 1 293 294 1 294 292 0 293 295 1 295 294 1 295 296 1
		 296 294 0 295 297 1 297 296 1 297 298 1 298 296 0 297 299 1 299 298 1 299 300 1 300 298 0
		 299 301 1 301 300 1 301 302 1 302 300 0 301 303 1 303 302 1 303 304 1 304 302 0 303 306 1
		 306 304 0 303 305 1 305 306 1 305 308 1 308 306 0 305 307 1 307 308 1;
	setAttr ".ed[664:829]" 307 310 1 310 308 0 307 309 1 309 310 1 309 312 1 312 310 0
		 309 311 1 311 312 1 311 314 1 314 312 0 311 313 1 313 314 1 313 316 1 316 314 1 313 315 1
		 315 316 1 318 314 0 314 317 1 317 318 0 316 317 1 316 320 1 320 317 0 316 319 1 319 320 1
		 319 322 1 322 320 0 319 321 1 321 322 1 321 324 1 324 322 0 321 323 1 323 324 1 323 326 1
		 326 324 0 323 325 1 325 326 1 325 328 1 328 326 0 325 327 1 327 328 1 327 330 1 330 328 0
		 327 329 1 329 330 1 329 332 1 332 330 0 329 331 1 331 332 1 331 334 1 334 332 0 331 333 1
		 333 334 1 333 336 1 336 334 0 333 335 1 335 336 1 335 338 1 338 336 0 335 337 1 337 338 1
		 337 340 1 340 338 0 337 339 1 339 340 1 339 342 1 342 340 0 339 341 1 341 342 1 341 344 1
		 344 342 0 341 343 1 343 344 1 343 346 1 346 344 0 343 345 1 345 346 1 345 348 1 348 346 0
		 345 347 1 347 348 1 347 350 1 350 348 0 347 349 1 349 350 1 349 352 1 352 350 0 349 351 1
		 351 352 1 351 354 1 354 352 0 351 353 1 353 354 1 353 356 1 356 354 0 353 355 1 355 356 1
		 357 356 1 355 357 1 357 358 1 358 356 0 359 358 1 357 359 1 359 360 1 360 358 0 361 362 1
		 362 360 0 360 361 1 359 361 1 363 362 1 361 363 1 363 364 1 364 362 0 365 364 1 363 365 1
		 365 366 1 366 364 0 368 366 0 366 367 1 367 368 1 365 367 1 369 370 1 370 368 0 368 369 1
		 367 369 1 372 369 1 369 371 1 371 372 1 372 370 0 374 371 1 371 373 1 373 374 1 374 372 0
		 376 373 1 373 375 1 375 376 1 376 374 0 378 375 1 375 377 1 377 378 1 378 376 0 380 377 1
		 377 379 1 379 380 1 380 378 0 381 382 1 382 380 0 380 381 1 379 381 1 384 382 0 382 383 1
		 383 384 1 381 383 1 386 384 0 384 385 1 385 386 1 383 385 1 388 385 1 385 387 1 387 388 1
		 388 386 0 390 387 1 387 389 1 389 390 1 390 388 0 392 389 1 389 391 1;
	setAttr ".ed[830:995]" 391 392 1 392 390 0 394 391 1 391 393 1 393 394 1 394 392 0
		 396 393 1 393 395 1 395 396 1 396 394 0 397 396 1 395 397 1 397 398 1 398 396 0 399 398 1
		 397 399 1 399 400 1 400 398 0 399 401 1 401 400 1 401 402 1 402 400 0 401 403 1 403 402 1
		 403 404 1 404 402 0 403 405 1 405 404 1 405 406 1 406 404 0 405 408 1 408 406 0 405 407 1
		 407 408 1 410 407 1 407 409 1 409 410 1 410 408 0 412 410 0 410 411 1 411 412 1 409 411 1
		 414 412 0 412 413 1 413 414 1 411 413 1 416 414 0 414 415 1 415 416 1 413 415 1 415 417 1
		 417 416 1 417 418 1 418 416 0 417 420 1 420 418 0 417 419 1 419 420 1 419 422 1 422 420 0
		 419 421 1 421 422 1 421 424 1 424 422 0 421 423 1 423 424 1 423 426 1 426 424 0 423 425 1
		 425 426 1 425 428 1 428 426 0 425 427 1 427 428 1 427 430 1 430 428 0 427 429 1 429 430 1
		 431 430 1 429 431 1 431 432 1 432 430 0 431 434 1 434 432 0 431 433 1 433 434 1 436 433 1
		 433 435 1 435 436 1 436 434 0 438 435 1 435 437 1 437 438 1 438 436 0 440 437 1 437 439 1
		 439 440 1 440 438 0 442 439 1 439 441 1 441 442 1 442 440 0 444 441 1 441 443 1 443 444 1
		 444 442 0 446 443 1 443 445 1 445 446 1 446 444 0 448 446 0 446 447 1 447 448 1 445 447 1
		 450 448 0 448 449 1 449 450 1 447 449 1 452 450 0 450 451 1 451 452 1 449 451 1 454 452 0
		 452 453 1 453 454 1 451 453 1 455 454 0 454 169 1 169 455 1 453 169 1 174 455 0 455 168 1
		 451 164 1 164 453 1 451 456 1 456 164 1 453 163 1 449 456 1 449 457 1 457 456 1 457 159 1
		 159 456 1 457 458 1 458 159 1 456 158 1 459 458 1 457 459 1 459 460 1 460 458 1 154 460 1
		 460 461 1 461 154 1 154 458 1 458 153 1 460 462 1 462 461 1 462 463 1 463 461 1 149 463 1
		 463 464 1 464 149 1 149 461 1 461 148 1 463 465 1 465 464 1 465 466 1;
	setAttr ".ed[996:1161]" 466 464 1 144 466 1 466 467 1 467 144 1 144 464 1 464 143 1
		 466 468 1 468 467 1 468 469 1 469 467 1 139 469 1 469 470 1 470 139 1 139 467 1 467 138 1
		 469 471 1 471 470 1 471 472 1 472 470 1 134 472 1 472 473 1 473 134 1 134 470 1 470 133 1
		 472 474 1 474 473 1 474 475 1 475 473 1 129 475 1 475 476 1 476 129 1 129 473 1 473 128 1
		 475 477 1 477 476 1 477 478 1 478 476 1 124 478 1 478 479 1 479 124 1 124 476 1 476 123 1
		 478 480 1 480 479 1 480 481 1 481 479 1 119 479 1 479 482 1 482 119 1 481 482 1 124 119 1
		 481 484 1 484 482 1 481 483 1 483 484 1 114 482 1 482 485 1 485 114 1 484 485 1 119 114 1
		 486 485 1 484 486 1 486 487 1 487 485 1 109 487 1 487 488 1 488 109 1 109 485 1 485 108 1
		 487 490 1 490 488 1 487 489 1 489 490 1 104 488 1 488 491 1 491 104 1 490 491 1 109 104 1
		 493 490 1 490 492 1 492 493 1 493 491 1 494 491 1 493 494 1 494 99 1 99 491 1 104 99 1
		 496 493 1 493 495 1 495 496 1 496 494 1 17 494 1 496 17 1 20 494 1 20 99 1 496 497 1
		 497 498 0 498 496 1 495 497 1 18 496 1 498 18 0 500 497 0 497 499 1 499 500 1 495 499 1
		 502 499 1 499 501 1 501 502 1 502 500 0 504 501 1 501 503 1 503 504 1 504 502 0 503 505 1
		 505 504 1 505 506 1 506 504 0 505 507 1 507 506 1 507 508 1 508 506 0 507 510 1 510 508 0
		 507 509 1 509 510 1 509 512 1 512 510 0 509 511 1 513 511 1 509 513 1 513 514 1 514 511 1
		 511 515 1 515 3 1 514 515 1 27 3 1 515 27 1 515 516 1 516 27 1 517 518 1 518 515 1
		 515 517 1 514 517 1 518 516 1 518 519 1 519 516 1 519 521 1 521 516 1 519 520 1 520 521 1
		 519 522 1 522 523 1 523 519 1 518 522 1 523 520 1 523 524 1 524 520 1 525 520 1 524 525 1
		 525 526 1 526 520 1 528 523 1 523 527 1 527 528 1 528 524 1 529 524 1;
	setAttr ".ed[1162:1327]" 528 529 1 529 525 1 525 530 1 530 531 1 531 525 1 529 530 1
		 533 528 1 528 532 1 532 533 1 533 529 1 533 534 1 534 529 1 534 530 1 431 534 1 534 433 1
		 431 530 1 536 533 1 533 535 1 535 536 1 536 534 1 536 433 1 536 435 1 538 535 1 535 537 1
		 537 538 1 538 536 1 538 435 1 538 437 1 540 538 1 538 539 1 539 540 1 537 539 1 540 437 1
		 540 439 1 542 540 1 540 541 1 541 542 1 539 541 1 542 439 1 542 441 1 544 542 1 542 543 1
		 543 544 1 541 543 1 443 542 1 544 443 1 545 544 1 544 462 1 462 545 1 543 462 1 544 445 1
		 545 445 1 459 545 1 545 460 1 545 447 1 459 447 1 465 541 1 541 546 1 546 465 1 465 543 1
		 543 463 1 539 546 1 539 547 1 547 546 1 468 547 1 547 548 1 548 468 1 468 546 1 546 466 1
		 547 549 1 549 548 1 549 550 1 550 548 1 471 550 1 550 551 1 551 471 1 471 548 1 548 469 1
		 550 552 1 552 551 1 552 553 1 553 551 1 474 553 1 553 554 1 554 474 1 474 551 1 551 472 1
		 553 555 1 555 554 1 555 556 1 556 554 1 477 556 1 556 557 1 557 477 1 477 554 1 554 475 1
		 556 558 1 558 557 1 558 559 1 559 557 1 480 559 1 559 560 1 560 480 1 480 557 1 557 478 1
		 559 561 1 561 560 1 561 562 1 562 560 1 483 562 1 562 563 1 563 483 1 483 560 1 560 481 1
		 562 565 1 565 563 1 562 564 1 564 565 1 486 565 1 565 566 1 566 486 1 486 563 1 483 486 1
		 567 568 1 568 566 1 566 567 1 565 567 1 569 566 1 568 569 1 569 489 1 489 566 1 566 487 1
		 501 569 1 569 503 1 568 503 1 501 492 1 492 569 1 499 492 1 492 489 1 568 505 1 567 505 1
		 567 507 1 567 570 1 570 507 1 570 565 1 564 570 1 570 509 1 570 513 1 513 564 1 564 571 1
		 571 513 1 514 571 1 571 517 1 561 571 1 571 562 1 561 517 1 561 572 1 572 517 1 518 572 1
		 572 522 1 558 572 1 572 559 1 558 522 1 558 573 1 573 522 1 523 573 1;
	setAttr ".ed[1328:1493]" 573 527 1 573 556 1 555 573 1 574 573 1 555 574 1 574 527 1
		 532 527 1 574 532 1 552 555 1 552 574 1 575 574 1 552 575 1 575 532 1 535 532 1 575 535 1
		 549 552 1 549 575 1 537 575 1 549 537 1 547 537 1 429 576 1 576 531 1 531 429 1 427 576 1
		 531 526 1 576 526 1 431 531 1 427 577 1 577 576 1 425 577 1 577 526 1 577 578 1 578 526 1
		 579 578 1 577 579 1 579 580 1 580 578 1 580 521 1 521 578 1 580 581 1 581 521 1 578 520 1
		 582 581 1 580 582 1 582 583 1 583 581 1 581 27 1 516 581 1 583 584 1 584 585 1 585 583 1
		 582 584 1 585 28 1 28 583 1 585 30 1 587 584 1 584 586 1 586 587 1 587 585 1 32 585 1
		 587 32 1 589 586 1 586 588 1 588 589 1 589 587 1 34 587 1 589 34 1 588 591 1 591 589 1
		 588 590 1 590 591 1 591 36 1 36 589 1 592 591 1 590 592 1 592 593 1 593 591 1 38 591 1
		 593 38 1 594 593 1 592 594 1 594 595 1 595 593 1 595 38 1 595 40 1 595 596 1 596 597 1
		 597 595 1 594 596 1 597 40 1 597 42 1 598 599 1 599 597 1 597 598 1 596 598 1 599 42 1
		 599 44 1 600 601 1 601 599 1 599 600 1 598 600 1 601 44 1 601 46 1 602 603 1 603 601 1
		 601 602 1 600 602 1 46 603 1 603 48 1 604 605 1 605 603 1 603 604 1 602 604 1 48 605 1
		 605 50 1 607 604 1 604 606 1 606 607 1 607 605 1 605 52 1 607 52 1 609 606 1 606 608 1
		 608 609 1 609 607 1 607 54 1 609 54 1 608 611 1 611 609 1 608 610 1 610 611 1 609 56 1
		 611 56 1 610 613 1 613 611 1 610 612 1 612 613 1 611 58 1 613 58 1 612 615 1 615 613 1
		 612 614 1 614 615 1 613 60 1 615 60 1 614 617 1 617 615 1 614 616 1 616 617 1 615 62 1
		 617 62 1 616 619 1 619 617 1 616 618 1 618 619 1 617 64 1 619 64 1 618 621 1 621 619 1
		 618 620 1 620 621 1 619 66 1 621 66 1 620 623 1 623 621 1 620 622 1;
	setAttr ".ed[1494:1659]" 622 623 1 623 68 1 68 621 1 622 625 1 625 623 1 622 624 1
		 624 625 1 625 70 1 70 623 1 624 627 1 627 625 1 624 626 1 626 627 1 627 72 1 72 625 1
		 626 629 1 629 627 1 626 628 1 628 629 1 629 74 1 74 627 1 628 631 1 631 629 1 628 630 1
		 630 631 1 629 76 1 631 76 1 630 82 1 82 631 1 630 632 1 632 82 1 631 78 1 633 632 1
		 630 633 1 633 634 1 634 632 1 634 635 1 635 632 1 635 85 1 85 632 1 632 83 1 634 369 1
		 369 635 1 634 371 1 367 635 1 367 636 1 636 635 1 85 636 1 636 86 1 365 636 1 365 637 1
		 637 636 1 637 86 1 637 87 1 365 638 1 638 637 1 363 638 1 638 87 1 638 89 1 363 639 1
		 639 638 1 361 639 1 638 91 1 639 91 1 361 640 1 640 639 1 359 640 1 641 91 1 639 641 1
		 640 641 1 91 95 1 641 95 1 640 643 1 643 641 1 640 642 1 642 643 1 644 95 1 641 644 1
		 643 644 1 100 95 1 644 100 1 643 646 1 646 644 1 643 645 1 645 646 1 647 100 1 644 647 1
		 646 647 1 101 647 1 647 105 1 646 649 1 649 647 1 646 648 1 648 649 1 647 650 1 650 105 1
		 649 650 1 106 650 1 650 110 1 652 649 1 649 651 1 651 652 1 652 650 1 650 653 1 653 110 1
		 652 653 1 115 110 1 653 115 1 655 652 1 652 654 1 654 655 1 655 653 1 656 653 1 655 656 1
		 656 115 1 120 115 1 656 120 1 658 655 1 655 657 1 657 658 1 658 656 1 659 656 1 658 659 1
		 659 120 1 125 120 1 659 125 1 661 658 1 658 660 1 660 661 1 661 659 1 662 659 1 661 662 1
		 662 125 1 130 125 1 662 130 1 664 661 1 661 663 1 663 664 1 664 662 1 665 662 1 664 665 1
		 665 130 1 131 665 1 665 135 1 667 664 1 664 666 1 666 667 1 667 665 1 668 665 1 667 668 1
		 668 135 1 136 668 1 668 140 1 670 667 1 667 669 1 669 670 1 670 668 1 670 140 1 670 671 1
		 671 140 1 141 671 1 671 145 1 672 673 1 673 671 1 671 672 1 670 672 1;
	setAttr ".ed[1660:1825]" 673 145 1 673 674 1 674 145 1 146 674 1 674 150 1 675 676 1
		 676 674 1 674 675 1 673 675 1 676 150 1 676 677 1 677 150 1 151 677 1 677 155 1 678 679 1
		 679 677 1 677 678 1 676 678 1 679 155 1 679 680 1 680 155 1 156 680 1 680 160 1 681 680 1
		 679 681 1 681 682 1 682 680 1 160 682 1 682 683 1 683 160 1 161 683 1 683 165 1 685 683 1
		 683 684 1 684 685 1 682 684 1 165 685 1 685 686 1 686 165 1 166 686 1 686 170 1 688 686 1
		 686 687 1 687 688 1 685 687 1 170 688 1 688 689 1 689 170 1 171 689 1 689 175 1 691 689 1
		 689 690 1 690 691 1 688 690 1 175 691 1 691 177 1 693 691 1 691 692 1 692 693 1 690 692 1
		 177 693 1 693 179 1 695 693 1 693 694 1 694 695 1 692 694 1 179 695 1 695 181 1 697 695 1
		 695 696 1 696 697 1 694 696 1 181 697 1 697 183 1 698 699 1 699 697 1 697 698 1 696 698 1
		 183 699 1 699 185 1 700 701 1 701 699 1 699 700 1 698 700 1 185 701 1 701 187 1 702 703 1
		 703 701 1 701 702 1 700 702 1 187 703 1 703 189 1 704 705 1 705 703 1 703 704 1 702 704 1
		 705 189 1 705 191 1 706 707 1 707 705 1 705 706 1 704 706 1 707 191 1 707 193 1 708 709 1
		 709 707 1 707 708 1 706 708 1 709 193 1 709 195 1 710 711 1 711 709 1 709 710 1 708 710 1
		 197 709 1 711 197 1 712 713 1 713 711 1 711 712 1 710 712 1 199 711 1 713 199 1 715 710 1
		 710 714 1 714 715 1 715 712 1 716 717 1 717 712 1 712 716 1 715 716 1 717 713 1 717 204 1
		 204 713 1 718 719 1 719 717 1 717 718 1 716 718 1 719 204 1 719 205 1 720 721 1 721 719 1
		 719 720 1 718 720 1 721 205 1 721 207 1 722 723 1 723 721 1 721 722 1 720 722 1 723 207 1
		 723 209 1 724 725 1 725 723 1 723 724 1 722 724 1 725 209 1 725 211 1 726 727 1 727 725 1
		 725 726 1 724 726 1 727 211 1 727 213 1 728 729 1 729 727 1 727 728 1;
	setAttr ".ed[1826:1991]" 726 728 1 729 213 1 729 215 1 730 731 1 731 729 1 729 730 1
		 728 730 1 731 215 1 731 217 1 732 733 1 733 731 1 731 732 1 730 732 1 733 217 1 733 219 1
		 734 735 1 735 733 1 733 734 1 732 734 1 735 219 1 735 221 1 227 734 1 734 229 1 227 735 1
		 223 735 1 737 732 1 732 736 1 736 737 1 737 734 1 229 737 1 737 231 1 237 736 1 736 239 1
		 237 737 1 737 233 1 730 736 1 730 738 1 738 736 1 239 738 1 738 739 1 739 239 1 738 740 1
		 740 739 1 740 741 1 741 739 1 242 741 1 741 742 1 742 242 1 242 739 1 739 240 1 741 743 1
		 743 742 1 743 744 1 744 742 1 746 744 1 744 745 1 745 746 1 746 742 1 742 243 1 746 243 1
		 748 745 1 745 747 1 747 748 1 748 746 1 746 244 1 748 244 1 750 747 1 747 749 1 749 750 1
		 750 748 1 748 246 1 750 246 1 752 749 1 749 751 1 751 752 1 752 750 1 750 248 1 752 248 1
		 754 751 1 751 753 1 753 754 1 754 752 1 755 248 1 752 755 1 754 755 1 262 754 1 754 756 1
		 756 262 1 262 755 1 251 755 1 755 260 1 251 248 1 753 756 1 753 757 1 757 756 1 759 757 1
		 757 758 1 758 759 1 759 756 1 756 263 1 759 263 1 761 758 1 758 760 1 760 761 1 761 759 1
		 759 264 1 761 264 1 763 760 1 760 762 1 762 763 1 763 761 1 761 266 1 763 266 1 765 762 1
		 762 764 1 764 765 1 765 763 1 763 268 1 765 268 1 767 764 1 764 766 1 766 767 1 767 765 1
		 768 268 1 765 768 1 767 768 1 285 767 1 767 287 1 285 768 1 283 271 1 271 768 1 768 283 1
		 271 268 1 287 766 1 766 289 1 764 769 1 769 766 1 769 770 1 770 766 1 289 770 1 770 291 1
		 769 771 1 771 770 1 771 772 1 772 770 1 291 772 1 772 293 1 771 773 1 773 772 1 773 774 1
		 774 772 1 293 774 1 774 295 1 773 775 1 775 774 1 775 776 1 776 774 1 295 776 1 776 297 1
		 775 777 1 777 776 1 777 778 1 778 776 1 297 778 1 778 299 1 777 779 1;
	setAttr ".ed[1992:2157]" 779 778 1 779 780 1 780 778 1 299 780 1 780 301 1 779 781 1
		 781 780 1 781 782 1 782 780 1 301 782 1 782 303 1 781 784 1 784 782 1 781 783 1 783 784 1
		 782 305 1 784 305 1 783 786 1 786 784 1 783 785 1 785 786 1 784 307 1 786 307 1 785 788 1
		 788 786 1 785 787 1 787 788 1 786 309 1 788 309 1 787 790 1 790 788 1 787 789 1 789 790 1
		 788 311 1 790 311 1 789 792 1 792 790 1 789 791 1 791 792 1 790 313 1 792 313 1 791 794 1
		 794 792 1 791 793 1 793 794 1 792 315 1 794 315 1 793 796 1 796 794 1 793 795 1 795 796 1
		 794 797 1 797 315 1 796 797 1 796 799 1 799 797 1 796 798 1 798 799 1 319 797 1 797 321 1
		 799 321 1 315 319 1 798 801 1 801 799 1 798 800 1 800 801 1 799 323 1 801 323 1 800 803 1
		 803 801 1 800 802 1 802 803 1 801 325 1 803 325 1 802 805 1 805 803 1 802 804 1 804 805 1
		 803 327 1 805 327 1 804 807 1 807 805 1 804 806 1 806 807 1 805 329 1 807 329 1 806 809 1
		 809 807 1 806 808 1 808 809 1 807 331 1 809 331 1 808 811 1 811 809 1 808 810 1 810 811 1
		 809 333 1 811 333 1 810 813 1 813 811 1 810 812 1 812 813 1 811 335 1 813 335 1 812 815 1
		 815 813 1 812 814 1 814 815 1 813 337 1 815 337 1 814 817 1 817 815 1 814 816 1 816 817 1
		 815 339 1 817 339 1 816 819 1 819 817 1 816 818 1 818 819 1 817 341 1 819 341 1 818 821 1
		 821 819 1 818 820 1 820 821 1 819 343 1 821 343 1 820 823 1 823 821 1 820 822 1 822 823 1
		 821 345 1 823 345 1 822 825 1 825 823 1 822 824 1 824 825 1 823 347 1 825 347 1 824 827 1
		 827 825 1 824 826 1 826 827 1 825 349 1 827 349 1 829 826 1 826 828 1 828 829 1 829 827 1
		 827 351 1 829 351 1 831 828 1 828 830 1 830 831 1 831 829 1 829 353 1 831 353 1 832 830 1
		 830 645 1 645 832 1 832 831 1 832 355 1 355 831 1 642 645 1 642 832 1;
	setAttr ".ed[2158:2323]" 642 357 1 357 832 1 645 648 1 830 648 1 833 648 1 830 833 1
		 828 833 1 651 648 1 833 651 1 834 828 1 826 834 1 834 833 1 835 833 1 834 835 1 835 651 1
		 654 651 1 835 654 1 837 834 1 834 836 1 836 837 1 837 835 1 838 835 1 837 838 1 838 654 1
		 657 654 1 838 657 1 840 837 1 837 839 1 839 840 1 840 838 1 841 838 1 840 841 1 841 657 1
		 660 657 1 841 660 1 843 840 1 840 842 1 842 843 1 843 841 1 844 841 1 843 844 1 844 660 1
		 663 660 1 844 663 1 846 843 1 843 845 1 845 846 1 846 844 1 847 844 1 846 847 1 847 663 1
		 666 663 1 847 666 1 849 846 1 846 848 1 848 849 1 849 847 1 850 847 1 849 850 1 850 666 1
		 669 666 1 850 669 1 852 849 1 849 851 1 851 852 1 852 850 1 853 850 1 852 853 1 853 669 1
		 672 669 1 853 672 1 855 852 1 852 854 1 854 855 1 855 853 1 856 853 1 855 856 1 856 672 1
		 673 856 1 856 675 1 857 858 1 858 856 1 856 857 1 855 857 1 858 675 1 858 859 1 859 675 1
		 676 859 1 859 678 1 860 861 1 861 859 1 859 860 1 858 860 1 861 678 1 861 862 1 862 678 1
		 679 862 1 862 681 1 863 864 1 864 862 1 862 863 1 861 863 1 864 681 1 864 865 1 865 681 1
		 682 865 1 865 684 1 866 867 1 867 865 1 865 866 1 864 866 1 867 684 1 867 868 1 868 684 1
		 685 868 1 868 687 1 869 870 1 870 868 1 868 869 1 867 869 1 870 687 1 870 871 1 871 687 1
		 688 871 1 871 690 1 872 873 1 873 871 1 871 872 1 870 872 1 690 873 1 873 692 1 874 875 1
		 875 873 1 873 874 1 872 874 1 692 875 1 875 694 1 876 877 1 877 875 1 875 876 1 874 876 1
		 694 877 1 877 696 1 878 879 1 879 877 1 877 878 1 876 878 1 696 879 1 879 698 1 880 881 1
		 881 879 1 879 880 1 878 880 1 881 698 1 881 700 1 882 883 1 883 881 1 881 882 1 880 882 1
		 883 700 1 883 702 1 884 885 1 885 883 1 883 884 1 882 884 1 885 702 1;
	setAttr ".ed[2324:2489]" 885 704 1 886 887 1 887 885 1 885 886 1 884 886 1 887 704 1
		 887 706 1 888 889 1 889 887 1 887 888 1 886 888 1 889 706 1 889 708 1 890 714 1 714 889 1
		 889 890 1 888 890 1 714 708 1 892 888 1 888 891 1 891 892 1 892 890 1 893 894 1 894 890 1
		 890 893 1 892 893 1 894 714 1 894 715 1 895 896 1 896 894 1 894 895 1 893 895 1 896 715 1
		 896 716 1 897 898 1 898 896 1 896 897 1 895 897 1 898 716 1 898 718 1 899 900 1 900 898 1
		 898 899 1 897 899 1 900 718 1 900 720 1 901 902 1 902 900 1 900 901 1 899 901 1 902 720 1
		 902 722 1 903 904 1 904 902 1 902 903 1 901 903 1 904 722 1 904 724 1 743 905 1 905 904 1
		 904 743 1 903 743 1 905 724 1 905 726 1 740 905 1 905 741 1 740 726 1 740 728 1 907 901 1
		 901 906 1 906 907 1 907 903 1 903 744 1 907 744 1 909 906 1 906 908 1 908 909 1 909 907 1
		 907 745 1 909 745 1 911 908 1 908 910 1 910 911 1 911 909 1 909 747 1 911 747 1 913 910 1
		 910 912 1 912 913 1 913 911 1 911 749 1 913 749 1 915 912 1 912 914 1 914 915 1 915 913 1
		 913 751 1 915 751 1 917 914 1 914 916 1 916 917 1 917 915 1 915 753 1 917 753 1 919 916 1
		 916 918 1 918 919 1 919 917 1 917 757 1 919 757 1 921 918 1 918 920 1 920 921 1 921 919 1
		 919 758 1 921 758 1 923 920 1 920 922 1 922 923 1 923 921 1 921 760 1 923 760 1 925 922 1
		 922 924 1 924 925 1 925 923 1 923 762 1 925 762 1 769 924 1 924 771 1 769 925 1 925 764 1
		 922 926 1 926 924 1 926 927 1 927 924 1 771 927 1 927 773 1 926 928 1 928 927 1 928 929 1
		 929 927 1 773 929 1 929 775 1 928 930 1 930 929 1 930 931 1 931 929 1 775 931 1 931 777 1
		 930 932 1 932 931 1 932 933 1 933 931 1 777 933 1 933 779 1 932 934 1 934 933 1 934 935 1
		 935 933 1 779 935 1 935 781 1 934 937 1 937 935 1 934 936 1 936 937 1;
	setAttr ".ed[2490:2655]" 935 783 1 937 783 1 936 939 1 939 937 1 936 938 1 938 939 1
		 937 785 1 939 785 1 938 941 1 941 939 1 938 940 1 940 941 1 939 787 1 941 787 1 940 943 1
		 943 941 1 940 942 1 942 943 1 941 789 1 943 789 1 942 945 1 945 943 1 942 944 1 944 945 1
		 943 791 1 945 791 1 944 947 1 947 945 1 944 946 1 946 947 1 945 793 1 947 793 1 946 949 1
		 949 947 1 946 948 1 948 949 1 947 795 1 949 795 1 948 951 1 951 949 1 948 950 1 950 951 1
		 949 952 1 952 795 1 951 952 1 951 954 1 954 952 1 951 953 1 953 954 1 798 952 1 952 800 1
		 954 800 1 795 798 1 953 956 1 956 954 1 953 955 1 955 956 1 954 802 1 956 802 1 955 958 1
		 958 956 1 955 957 1 957 958 1 956 804 1 958 804 1 957 960 1 960 958 1 957 959 1 959 960 1
		 958 806 1 960 806 1 959 962 1 962 960 1 959 961 1 961 962 1 960 808 1 962 808 1 961 964 1
		 964 962 1 961 963 1 963 964 1 962 810 1 964 810 1 963 966 1 966 964 1 963 965 1 965 966 1
		 964 812 1 966 812 1 965 968 1 968 966 1 965 967 1 967 968 1 966 814 1 968 814 1 967 970 1
		 970 968 1 967 969 1 969 970 1 968 816 1 970 816 1 969 972 1 972 970 1 969 971 1 971 972 1
		 970 818 1 972 818 1 971 974 1 974 972 1 971 973 1 973 974 1 972 820 1 974 820 1 973 975 1
		 975 974 1 973 839 1 839 975 1 974 822 1 975 822 1 839 836 1 836 975 1 975 824 1 836 824 1
		 842 839 1 973 842 1 976 973 1 971 976 1 976 842 1 845 842 1 976 845 1 977 971 1 969 977 1
		 977 976 1 978 976 1 977 978 1 978 845 1 848 845 1 978 848 1 980 977 1 977 979 1 979 980 1
		 980 978 1 981 978 1 980 981 1 981 848 1 851 848 1 981 851 1 983 980 1 980 982 1 982 983 1
		 983 981 1 984 981 1 983 984 1 984 851 1 854 851 1 984 854 1 986 983 1 983 985 1 985 986 1
		 986 984 1 987 984 1 986 987 1 987 854 1 855 987 1 987 857 1 989 986 1;
	setAttr ".ed[2656:2821]" 986 988 1 988 989 1 989 987 1 989 857 1 989 990 1 990 857 1
		 858 990 1 990 860 1 991 992 1 992 990 1 990 991 1 989 991 1 992 860 1 992 993 1 993 860 1
		 861 993 1 993 863 1 994 995 1 995 993 1 993 994 1 992 994 1 995 863 1 995 996 1 996 863 1
		 864 996 1 996 866 1 997 998 1 998 996 1 996 997 1 995 997 1 998 866 1 998 999 1 999 866 1
		 867 999 1 999 869 1 1000 1001 1 1001 999 1 999 1000 1 998 1000 1 1001 869 1 1001 1002 1
		 1002 869 1 870 1002 1 1002 872 1 1003 1004 1 1004 1002 1 1002 1003 1 1001 1003 1
		 1004 872 1 1004 874 1 1005 1006 1 1006 1004 1 1004 1005 1 1003 1005 1 1006 874 1
		 1006 876 1 1007 1008 1 1008 1006 1 1006 1007 1 1005 1007 1 1008 876 1 1008 878 1
		 1009 1010 1 1010 1008 1 1008 1009 1 1007 1009 1 1010 878 1 1010 880 1 1011 1012 1
		 1012 1010 1 1010 1011 1 1009 1011 1 1012 880 1 1012 882 1 1013 1014 1 1014 1012 1
		 1012 1013 1 1011 1013 1 1014 882 1 1014 884 1 1015 1016 1 1016 1014 1 1014 1015 1
		 1013 1015 1 1016 884 1 1016 886 1 1017 891 1 891 1016 1 1016 1017 1 1015 1017 1 891 886 1
		 1019 1015 1 1015 1018 1 1018 1019 1 1019 1017 1 1020 1021 1 1021 1017 1 1017 1020 1
		 1019 1020 1 1021 891 1 1021 892 1 1022 1023 1 1023 1021 1 1021 1022 1 1020 1022 1
		 1023 892 1 1023 893 1 1024 1025 1 1025 1023 1 1023 1024 1 1022 1024 1 1025 893 1
		 1025 895 1 1026 1027 1 1027 1025 1 1025 1026 1 1024 1026 1 1027 895 1 1027 897 1
		 1028 1029 1 1029 1027 1 1027 1028 1 1026 1028 1 1029 897 1 1029 899 1 906 1029 1
		 1029 908 1 1028 908 1 906 899 1 1031 1026 1 1026 1030 1 1030 1031 1 1031 1028 1 1028 910 1
		 1031 910 1 1033 1030 1 1030 1032 1 1032 1033 1 1033 1031 1 1031 912 1 1033 912 1
		 1035 1032 1 1032 1034 1 1034 1035 1 1035 1033 1 1033 914 1 1035 914 1 1037 1034 1
		 1034 1036 1 1036 1037 1 1037 1035 1 1035 916 1 1037 916 1 1039 1036 1 1036 1038 1
		 1038 1039 1 1039 1037 1 1037 918 1 1039 918 1 1041 1038 1 1038 1040 1 1040 1041 1
		 1041 1039 1 1039 920 1 1041 920 1 926 1040 1;
	setAttr ".ed[2822:2987]" 1040 928 1 926 1041 1 1041 922 1 1038 1042 1 1042 1040 1
		 1042 1043 1 1043 1040 1 928 1043 1 1043 930 1 1042 1044 1 1044 1043 1 1044 1045 1
		 1045 1043 1 930 1045 1 1045 932 1 1044 1046 1 1046 1045 1 1046 1047 1 1047 1045 1
		 932 1047 1 1047 934 1 1046 1048 1 1048 1047 1 1048 1049 1 1049 1047 1 934 1049 1
		 1049 936 1 1048 1051 1 1051 1049 1 1048 1050 1 1050 1051 1 1049 938 1 1051 938 1
		 1050 1053 1 1053 1051 1 1050 1052 1 1052 1053 1 1051 940 1 1053 940 1 1052 1055 1
		 1055 1053 1 1052 1054 1 1054 1055 1 1053 942 1 1055 942 1 1054 1057 1 1057 1055 1
		 1054 1056 1 1056 1057 1 1055 944 1 1057 944 1 1056 1059 1 1059 1057 1 1056 1058 1
		 1058 1059 1 1057 946 1 1059 946 1 1058 1061 1 1061 1059 1 1058 1060 1 1060 1061 1
		 1059 948 1 1061 948 1 1060 1063 1 1063 1061 1 1060 1062 1 1062 1063 1 1061 950 1
		 1063 950 1 1062 1065 1 1065 1063 1 1062 1064 1 1064 1065 1 1063 1066 1 1066 950 1
		 1065 1066 1 1065 1068 1 1068 1066 1 1065 1067 1 1067 1068 1 953 1066 1 1066 955 1
		 1068 955 1 950 953 1 1067 1070 1 1070 1068 1 1067 1069 1 1069 1070 1 1068 957 1 1070 957 1
		 1069 1072 1 1072 1070 1 1069 1071 1 1071 1072 1 1070 959 1 1072 959 1 1071 1074 1
		 1074 1072 1 1071 1073 1 1073 1074 1 1072 961 1 1074 961 1 1073 1076 1 1076 1074 1
		 1073 1075 1 1075 1076 1 1074 963 1 1076 963 1 1075 1077 1 1077 1076 1 1075 982 1
		 982 1077 1 1076 965 1 1077 965 1 982 979 1 979 1077 1 1077 967 1 979 967 1 985 982 1
		 1075 985 1 1078 1075 1 1073 1078 1 1078 985 1 988 985 1 1078 988 1 1079 1073 1 1071 1079 1
		 1079 1078 1 1080 1078 1 1079 1080 1 1080 988 1 991 988 1 1080 991 1 1082 1079 1 1079 1081 1
		 1081 1082 1 1082 1080 1 1083 1080 1 1082 1083 1 1083 991 1 992 1083 1 1083 994 1
		 1085 1082 1 1082 1084 1 1084 1085 1 1085 1083 1 1086 1083 1 1085 1086 1 1086 994 1
		 995 1086 1 1086 997 1 1088 1085 1 1085 1087 1 1087 1088 1 1088 1086 1 1088 997 1
		 1088 1089 1 1089 997 1 998 1089 1 1089 1000 1 1090 1091 1 1091 1089 1 1089 1090 1
		 1088 1090 1 1091 1000 1 1091 1092 1;
	setAttr ".ed[2988:3153]" 1092 1000 1 1001 1092 1 1092 1003 1 1093 1094 1 1094 1092 1
		 1092 1093 1 1091 1093 1 1094 1003 1 1094 1005 1 1095 1096 1 1096 1094 1 1094 1095 1
		 1093 1095 1 1096 1005 1 1096 1007 1 1097 1098 1 1098 1096 1 1096 1097 1 1095 1097 1
		 1098 1007 1 1098 1009 1 1099 1100 1 1100 1098 1 1098 1099 1 1097 1099 1 1100 1009 1
		 1100 1011 1 1101 1102 1 1102 1100 1 1100 1101 1 1099 1101 1 1102 1011 1 1102 1013 1
		 1103 1018 1 1018 1102 1 1102 1103 1 1101 1103 1 1018 1013 1 1105 1101 1 1101 1104 1
		 1104 1105 1 1105 1103 1 1106 1107 1 1107 1103 1 1103 1106 1 1105 1106 1 1107 1018 1
		 1107 1019 1 1108 1109 1 1109 1107 1 1107 1108 1 1106 1108 1 1109 1019 1 1109 1020 1
		 1110 1111 1 1111 1109 1 1109 1110 1 1108 1110 1 1111 1020 1 1111 1022 1 1112 1113 1
		 1113 1111 1 1111 1112 1 1110 1112 1 1113 1022 1 1113 1024 1 1030 1113 1 1113 1032 1
		 1112 1032 1 1030 1024 1 1115 1110 1 1110 1114 1 1114 1115 1 1115 1112 1 1112 1034 1
		 1115 1034 1 1117 1114 1 1114 1116 1 1116 1117 1 1117 1115 1 1115 1036 1 1117 1036 1
		 1042 1116 1 1116 1044 1 1042 1117 1 1117 1038 1 1114 1118 1 1118 1116 1 1118 1119 1
		 1119 1116 1 1044 1119 1 1119 1046 1 1118 1120 1 1120 1119 1 1120 1121 1 1121 1119 1
		 1046 1121 1 1121 1048 1 1120 1122 1 1122 1121 1 1122 1123 1 1123 1121 1 1048 1123 1
		 1123 1050 1 1122 1124 1 1124 1123 1 1124 1125 1 1125 1123 1 1050 1125 1 1125 1052 1
		 1124 1126 1 1126 1125 1 1126 1127 1 1127 1125 1 1125 1054 1 1127 1054 1 1126 1129 1
		 1129 1127 1 1126 1128 1 1128 1129 1 1127 1056 1 1129 1056 1 1128 1131 1 1131 1129 1
		 1128 1130 1 1130 1131 1 1129 1058 1 1131 1058 1 1130 1133 1 1133 1131 1 1130 1132 1
		 1132 1133 1 1131 1060 1 1133 1060 1 1132 1135 1 1135 1133 1 1132 1134 1 1134 1135 1
		 1133 1062 1 1135 1062 1 1134 1136 1 1136 1135 1 1134 1087 1 1087 1136 1 1135 1064 1
		 1136 1064 1 1087 1084 1 1084 1136 1 1136 1137 1 1137 1064 1 1084 1137 1 1084 1081 1
		 1081 1137 1 1067 1137 1 1137 1069 1 1081 1069 1 1064 1067 1 1090 1087 1 1134 1090 1
		 1138 1134 1 1132 1138 1 1138 1090 1 1091 1138 1 1138 1093 1 1130 1139 1 1139 1138 1;
	setAttr ".ed[3154:3319]" 1138 1130 1 1139 1093 1 1139 1095 1 1128 1140 1 1140 1139 1
		 1139 1128 1 1140 1095 1 1140 1097 1 1126 1141 1 1141 1140 1 1140 1126 1 1141 1097 1
		 1141 1099 1 1124 1104 1 1104 1141 1 1141 1124 1 1104 1099 1 1122 1104 1 1122 1105 1
		 1120 1105 1 1120 1106 1 1118 1106 1 1118 1108 1 1114 1108 1 1081 1071 1 979 969 1
		 836 826 1 738 728 1 359 642 1 373 634 1 633 373 1 1142 630 1 628 1142 1 1142 633 1
		 375 633 1 1142 375 1 1143 628 1 626 1143 1 1143 1142 1 1143 377 1 377 1142 1 1144 626 1
		 624 1144 1 1144 1143 1 1143 379 1 1144 379 1 1145 1144 1 1144 622 1 622 1145 1 379 1145 1
		 1145 381 1 1146 1145 1 1145 620 1 620 1146 1 381 1146 1 1146 383 1 1147 620 1 618 1147 1
		 1147 1146 1 1146 385 1 1147 385 1 1148 618 1 616 1148 1 1148 1147 1 387 1147 1 1148 387 1
		 1149 616 1 614 1149 1 1149 1148 1 389 1148 1 1149 389 1 1150 614 1 612 1150 1 1150 1149 1
		 391 1149 1 1150 391 1 1151 612 1 610 1151 1 1151 1150 1 393 1150 1 1151 393 1 1152 610 1
		 608 1152 1 1152 1151 1 395 1151 1 1152 395 1 608 1153 1 1153 1152 1 606 1153 1 1153 395 1
		 1153 397 1 606 1154 1 1154 1153 1 604 1154 1 1154 397 1 1154 399 1 602 1154 1 602 1155 1
		 1155 1154 1 399 1155 1 1155 401 1 600 1155 1 600 1156 1 1156 1155 1 401 1156 1 1156 403 1
		 598 1156 1 598 1157 1 1157 1156 1 1157 403 1 1157 405 1 596 1157 1 596 1158 1 1158 1157 1
		 405 1158 1 1158 407 1 594 1158 1 1159 1158 1 594 1159 1 1158 409 1 1159 409 1 1160 1159 1
		 1159 592 1 592 1160 1 409 1160 1 1160 411 1 1161 1160 1 1160 590 1 590 1161 1 411 1161 1
		 1161 413 1 1162 1161 1 1161 588 1 588 1162 1 1162 413 1 1162 415 1 588 1163 1 1163 1162 1
		 586 1163 1 415 1163 1 1163 417 1 586 1164 1 1164 1163 1 584 1164 1 1163 419 1 1164 419 1
		 582 1164 1 582 1165 1 1165 1164 1 1164 421 1 1165 421 1 580 1165 1 579 1165 1 421 579 1
		 579 423 1 423 577 1 495 492 1 447 457 1 281 271 1 281 272 1 277 272 1 199 203 1 203 201 0
		 713 203 1 3 28 1 29 3 1;
	setAttr ".ed[3320:3322]" 29 1166 0 583 27 1 28 27 1;
	setAttr -s 1167 ".n";
	setAttr ".n[0:165]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20;
	setAttr ".n[166:331]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20;
	setAttr ".n[332:497]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20;
	setAttr ".n[498:663]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20;
	setAttr ".n[664:829]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20;
	setAttr ".n[830:995]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20;
	setAttr ".n[996:1161]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20;
	setAttr ".n[1162:1166]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20;
	setAttr -s 2156 -ch 6468 ".fc";
	setAttr ".fc[0:499]" -type "polyFaces" 
		f 3 0 1 2
		mu 0 3 413 1 414
		f 3 -1 3 4
		mu 0 3 1 413 415
		f 3 5 -4 6
		mu 0 3 3 415 413
		f 3 -6 7 8
		mu 0 3 415 3 4
		f 3 9 10 11
		mu 0 3 2 4 5
		f 3 -10 12 -9
		mu 0 3 4 2 415
		f 3 13 -5 14
		mu 0 3 416 1 415
		f 3 -14 15 16
		mu 0 3 1 416 417
		f 3 17 18 19
		mu 0 3 416 2 6
		f 3 -18 -15 -13
		mu 0 3 2 416 415
		f 3 20 21 22
		mu 0 3 418 7 9
		f 3 23 24 -22
		mu 0 3 7 8 9
		f 3 25 26 27
		mu 0 3 8 10 11
		f 3 -26 -24 28
		mu 0 3 10 8 7
		f 3 -29 29 30
		mu 0 3 10 7 13
		f 3 31 32 -30
		mu 0 3 7 12 13
		f 3 33 34 35
		mu 0 3 125 419 126
		f 3 -36 36 37
		mu 0 3 125 126 420
		f 3 38 -34 39
		mu 0 3 421 419 125
		f 3 -39 40 41
		mu 0 3 419 421 422
		f 3 -38 42 43
		mu 0 3 125 420 423
		f 3 -44 44 -40
		mu 0 3 125 423 421
		f 3 45 46 47
		mu 0 3 16 15 17
		f 3 -46 48 49
		mu 0 3 15 16 14
		f 3 50 51 52
		mu 0 3 19 20 18
		f 3 -51 53 54
		mu 0 3 20 19 21
		f 3 55 56 57
		mu 0 3 22 21 23
		f 3 -56 58 -55
		mu 0 3 21 22 20
		f 3 59 60 61
		mu 0 3 24 23 25
		f 3 -60 62 -58
		mu 0 3 23 24 22
		f 3 63 64 65
		mu 0 3 424 28 26
		f 3 -62 66 -66
		mu 0 3 26 27 424
		f 3 67 -64 68
		mu 0 3 425 28 424
		f 3 -68 69 70
		mu 0 3 28 425 29
		f 3 71 -70 72
		mu 0 3 426 29 425
		f 3 -72 73 74
		mu 0 3 29 426 31
		f 3 75 76 77
		mu 0 3 30 32 31
		f 3 -78 -74 78
		mu 0 3 30 31 426
		f 3 79 80 81
		mu 0 3 32 427 33
		f 3 -80 -76 82
		mu 0 3 427 32 30
		f 3 83 84 85
		mu 0 3 428 34 33
		f 3 -86 -81 86
		mu 0 3 428 33 427
		f 3 87 88 89
		mu 0 3 429 36 34
		f 3 -84 90 -90
		mu 0 3 34 428 429
		f 3 91 92 93
		mu 0 3 430 431 36
		f 3 -88 94 -94
		mu 0 3 36 429 430
		f 3 95 96 97
		mu 0 3 432 38 431
		f 3 -92 98 -98
		mu 0 3 431 430 432
		f 3 99 100 101
		mu 0 3 318 38 433
		f 3 -96 102 -101
		mu 0 3 38 432 433
		f 3 103 104 -102
		mu 0 3 433 39 318
		f 3 -104 105 106
		mu 0 3 39 433 434
		f 3 107 108 -107
		mu 0 3 434 41 39
		f 3 -108 109 110
		mu 0 3 41 434 435
		f 3 111 112 -111
		mu 0 3 435 42 41
		f 3 -112 113 114
		mu 0 3 42 435 436
		f 3 115 116 -115
		mu 0 3 436 43 42
		f 3 -116 117 118
		mu 0 3 43 436 437
		f 3 119 120 -119
		mu 0 3 437 45 43
		f 3 -120 121 122
		mu 0 3 45 437 438
		f 3 123 124 -123
		mu 0 3 438 46 45
		f 3 -124 125 126
		mu 0 3 46 438 439
		f 3 127 128 -127
		mu 0 3 439 48 46
		f 3 -128 129 130
		mu 0 3 48 439 440
		f 3 131 132 -131
		mu 0 3 440 49 48
		f 3 -132 133 134
		mu 0 3 49 440 441
		f 3 135 136 137
		mu 0 3 327 441 442
		f 3 -136 138 -135
		mu 0 3 441 327 49
		f 3 139 140 141
		mu 0 3 329 442 443
		f 3 -140 142 -138
		mu 0 3 442 329 327
		f 3 143 144 -142
		mu 0 3 443 50 329
		f 3 -144 145 146
		mu 0 3 50 443 444
		f 3 147 148 -147
		mu 0 3 444 52 50
		f 3 -148 149 150
		mu 0 3 52 444 51
		f 3 151 152 -151
		mu 0 3 51 53 52
		f 3 -152 153 154
		mu 0 3 53 51 54
		f 3 155 -155 156
		mu 0 3 418 53 54
		f 3 -156 -23 157
		mu 0 3 53 418 9
		f 3 158 -154 159
		mu 0 3 445 54 51
		f 3 -159 160 161
		mu 0 3 54 445 55
		f 3 162 -162 163
		mu 0 3 57 54 55
		f 3 -163 164 -157
		mu 0 3 54 57 418
		f 3 165 166 167
		mu 0 3 58 55 446
		f 3 -166 168 -164
		mu 0 3 55 58 57
		f 3 169 -169 170
		mu 0 3 59 57 58
		f 3 -170 171 172
		mu 0 3 57 59 447
		f 3 173 -165 -173
		mu 0 3 447 418 57
		f 3 -174 174 -21
		mu 0 3 418 447 7
		f 3 175 176 -172
		mu 0 3 59 448 447
		f 3 -176 177 178
		mu 0 3 448 59 60
		f 3 -175 179 -32
		mu 0 3 7 447 12
		f 3 -177 180 -180
		mu 0 3 447 448 12
		f 3 181 -179 182
		mu 0 3 61 448 60
		f 3 -182 183 184
		mu 0 3 448 61 449
		f 3 185 186 -185
		mu 0 3 449 62 448
		f 3 -187 187 -181
		mu 0 3 448 62 12
		f 3 188 189 -33
		mu 0 3 12 450 13
		f 3 -189 -188 190
		mu 0 3 450 12 62
		f 3 191 192 193
		mu 0 3 451 449 64
		f 3 -192 194 -186
		mu 0 3 449 451 62
		f 3 195 196 -191
		mu 0 3 62 452 450
		f 3 -196 -195 197
		mu 0 3 452 62 451
		f 3 198 -197 199
		mu 0 3 65 450 452
		f 3 -199 200 201
		mu 0 3 450 65 63
		f 3 202 203 204
		mu 0 3 453 452 454
		f 3 -198 205 -204
		mu 0 3 452 451 454
		f 3 206 207 -200
		mu 0 3 452 455 65
		f 3 -207 -203 208
		mu 0 3 455 452 453
		f 3 209 -208 210
		mu 0 3 456 65 455
		f 3 -210 211 212
		mu 0 3 65 456 457
		f 3 213 214 215
		mu 0 3 458 455 66
		f 3 -209 216 -215
		mu 0 3 455 453 66
		f 3 217 218 219
		mu 0 3 456 458 67
		f 3 -218 -211 -214
		mu 0 3 458 456 455
		f 3 220 -220 221
		mu 0 3 459 456 67
		f 3 -221 222 223
		mu 0 3 456 459 68
		f 3 224 225 226
		mu 0 3 70 458 69
		f 3 -225 227 -219
		mu 0 3 458 70 67
		f 3 228 -222 -228
		mu 0 3 70 459 67
		f 3 -229 229 230
		mu 0 3 459 70 460
		f 3 231 -231 232
		mu 0 3 71 459 460
		f 3 -232 233 234
		mu 0 3 459 71 461
		f 3 235 236 237
		mu 0 3 462 70 463
		f 3 -236 238 -230
		mu 0 3 70 462 460
		f 3 239 -239 240
		mu 0 3 464 460 462
		f 3 -240 241 -233
		mu 0 3 460 464 71
		f 3 242 -242 243
		mu 0 3 465 71 464
		f 3 -243 244 245
		mu 0 3 71 465 466
		f 3 246 247 248
		mu 0 3 467 462 73
		f 3 -247 249 -241
		mu 0 3 462 467 464
		f 3 250 -250 251
		mu 0 3 468 464 467
		f 3 -251 252 -244
		mu 0 3 464 468 465
		f 3 253 -253 254
		mu 0 3 74 465 468
		f 3 -254 255 256
		mu 0 3 465 74 469
		f 3 257 258 259
		mu 0 3 470 467 75
		f 3 -258 260 -252
		mu 0 3 467 470 468
		f 3 261 -255 -261
		mu 0 3 470 74 468
		f 3 -262 262 263
		mu 0 3 74 470 471
		f 3 264 -264 265
		mu 0 3 472 74 471
		f 3 -265 266 267
		mu 0 3 74 472 473
		f 3 268 269 270
		mu 0 3 474 475 471
		f 3 -271 -263 271
		mu 0 3 474 471 470
		f 3 272 -266 -270
		mu 0 3 475 472 471
		f 3 -273 273 274
		mu 0 3 472 475 476
		f 3 275 276 277
		mu 0 3 477 76 476
		f 3 -277 278 -275
		mu 0 3 476 76 472
		f 3 279 280 281
		mu 0 3 478 479 476
		f 3 -282 -274 282
		mu 0 3 478 476 475
		f 3 283 -278 -281
		mu 0 3 479 477 476
		f 3 -284 284 285
		mu 0 3 477 479 480
		f 3 286 287 288
		mu 0 3 481 482 480
		f 3 -288 289 -286
		mu 0 3 480 482 477
		f 3 290 291 292
		mu 0 3 483 484 480
		f 3 -293 -285 293
		mu 0 3 483 480 479
		f 3 294 -289 -292
		mu 0 3 484 481 480
		f 3 -295 295 296
		mu 0 3 481 484 485
		f 3 297 298 299
		mu 0 3 80 486 485
		f 3 -297 -299 300
		mu 0 3 481 485 486
		f 3 301 302 303
		mu 0 3 487 488 485
		f 3 -304 -296 304
		mu 0 3 487 485 484
		f 3 305 306 307
		mu 0 3 80 488 489
		f 3 -306 -300 -303
		mu 0 3 488 80 485
		f 3 308 309 310
		mu 0 3 490 491 489
		f 3 -310 311 -308
		mu 0 3 489 491 80
		f 3 312 313 314
		mu 0 3 492 489 493
		f 3 -314 -307 315
		mu 0 3 493 489 488
		f 3 316 -311 -313
		mu 0 3 492 490 489
		f 3 -317 317 318
		mu 0 3 490 492 494
		f 3 319 320 321
		mu 0 3 495 496 494
		f 3 -321 322 -319
		mu 0 3 494 496 490
		f 3 323 324 325
		mu 0 3 497 494 498
		f 3 -318 326 -325
		mu 0 3 494 492 498
		f 3 327 328 329
		mu 0 3 495 497 499
		f 3 -328 -322 -324
		mu 0 3 497 495 494
		f 3 330 331 332
		mu 0 3 83 499 500
		f 3 -331 333 -330
		mu 0 3 499 83 495
		f 3 334 335 336
		mu 0 3 501 499 502
		f 3 -329 337 -336
		mu 0 3 499 497 502
		f 3 338 339 340
		mu 0 3 500 501 503
		f 3 -339 -332 -335
		mu 0 3 501 500 499
		f 3 341 342 343
		mu 0 3 504 505 503
		f 3 -343 344 -341
		mu 0 3 503 505 500
		f 3 345 346 347
		mu 0 3 506 503 507
		f 3 -340 348 -347
		mu 0 3 503 501 507
		f 3 349 350 351
		mu 0 3 504 506 508
		f 3 -350 -344 -346
		mu 0 3 506 504 503
		f 3 352 353 354
		mu 0 3 509 508 510
		f 3 -353 355 -352
		mu 0 3 508 509 504
		f 3 356 357 358
		mu 0 3 511 508 512
		f 3 -351 359 -358
		mu 0 3 508 506 512
		f 3 360 361 362
		mu 0 3 510 511 87
		f 3 -361 -354 -357
		mu 0 3 511 510 508
		f 3 363 364 365
		mu 0 3 84 87 88
		f 3 -364 366 -363
		mu 0 3 87 84 510
		f 3 367 368 369
		mu 0 3 89 87 513
		f 3 -362 370 -369
		mu 0 3 87 511 513
		f 3 371 372 373
		mu 0 3 90 89 514
		f 3 -370 374 -373
		mu 0 3 89 513 514
		f 3 375 376 377
		mu 0 3 91 90 515
		f 3 -374 378 -377
		mu 0 3 90 514 515
		f 3 379 380 381
		mu 0 3 93 91 516
		f 3 -378 382 -381
		mu 0 3 91 515 516
		f 3 383 384 385
		mu 0 3 517 93 518
		f 3 -382 386 -385
		mu 0 3 93 516 518
		f 3 387 388 389
		mu 0 3 94 517 519
		f 3 -386 390 -389
		mu 0 3 517 518 519
		f 3 391 392 393
		mu 0 3 95 94 520
		f 3 -390 394 -393
		mu 0 3 94 519 520
		f 3 395 396 397
		mu 0 3 521 97 95
		f 3 -394 398 -398
		mu 0 3 95 520 521
		f 3 399 400 401
		mu 0 3 522 98 97
		f 3 -396 402 -402
		mu 0 3 97 521 522
		f 3 403 404 405
		mu 0 3 523 99 98
		f 3 -406 -400 406
		mu 0 3 523 98 522
		f 3 407 408 409
		mu 0 3 524 101 99
		f 3 -410 -404 410
		mu 0 3 524 99 523
		f 3 411 412 413
		mu 0 3 102 524 525
		f 3 -412 414 -408
		mu 0 3 524 102 101
		f 3 415 416 417
		mu 0 3 103 525 100
		f 3 -416 418 -414
		mu 0 3 525 103 102
		f 3 419 420 421
		mu 0 3 104 100 105
		f 3 -420 422 -418
		mu 0 3 100 104 103
		f 3 423 424 425
		mu 0 3 526 108 106
		f 3 -426 426 427
		mu 0 3 526 106 527
		f 3 428 429 430
		mu 0 3 352 526 528
		f 3 -429 431 -424
		mu 0 3 526 352 108
		f 3 432 433 434
		mu 0 3 529 528 530
		f 3 -433 435 -431
		mu 0 3 528 529 352
		f 3 436 437 438
		mu 0 3 109 530 531
		f 3 -437 439 -435
		mu 0 3 530 109 529
		f 3 440 441 442
		mu 0 3 532 111 109
		f 3 -443 -439 443
		mu 0 3 532 109 531
		f 3 444 445 446
		mu 0 3 110 112 111
		f 3 -447 -441 447
		mu 0 3 110 111 532
		f 3 448 449 450
		mu 0 3 112 533 113
		f 3 -449 -445 451
		mu 0 3 533 112 110
		f 3 452 453 454
		mu 0 3 113 534 114
		f 3 -453 -450 455
		mu 0 3 534 113 533
		f 3 456 457 458
		mu 0 3 114 535 536
		f 3 -457 -454 459
		mu 0 3 535 114 534
		f 3 460 461 462
		mu 0 3 536 537 116
		f 3 -461 -458 463
		mu 0 3 537 536 535
		f 3 464 465 466
		mu 0 3 115 117 116
		f 3 -467 -462 467
		mu 0 3 115 116 537
		f 3 468 469 470
		mu 0 3 538 115 539
		f 3 -468 471 -470
		mu 0 3 115 537 539
		f 3 472 473 474
		mu 0 3 119 538 540
		f 3 -471 475 -474
		mu 0 3 538 539 540
		f 3 476 477 478
		mu 0 3 121 119 541
		f 3 -475 479 -478
		mu 0 3 119 540 541
		f 3 480 481 482
		mu 0 3 123 541 122
		f 3 -481 483 -479
		mu 0 3 541 123 121
		f 3 484 485 486
		mu 0 3 124 122 542
		f 3 -485 487 -483
		mu 0 3 122 124 123
		f 3 488 489 -37
		mu 0 3 126 542 420
		f 3 -489 490 -487
		mu 0 3 542 126 124
		f 3 491 492 493
		mu 0 3 543 542 544
		f 3 -486 494 -493
		mu 0 3 542 122 544
		f 3 495 496 -43
		mu 0 3 420 543 423
		f 3 -496 -490 -492
		mu 0 3 543 420 542
		f 3 -494 497 498
		mu 0 3 543 544 545
		f 3 -499 499 500
		mu 0 3 543 545 546
		f 3 501 502 503
		mu 0 3 423 546 127
		f 3 -502 -497 -501
		mu 0 3 546 423 543
		f 3 -503 504 505
		mu 0 3 127 546 547
		f 3 -506 506 507
		mu 0 3 127 547 548
		f 3 508 509 510
		mu 0 3 129 548 549
		f 3 -509 511 -508
		mu 0 3 548 129 127
		f 3 512 -45 -504
		mu 0 3 127 421 423
		f 3 -513 -512 513
		mu 0 3 421 127 129
		f 3 514 515 516
		mu 0 3 130 549 550
		f 3 -515 517 -511
		mu 0 3 549 130 129
		f 3 -41 -514 518
		mu 0 3 422 421 129
		f 3 -519 -518 519
		mu 0 3 422 129 130
		f 3 520 521 522
		mu 0 3 551 550 552
		f 3 -521 523 -517
		mu 0 3 550 551 130
		f 3 524 -520 525
		mu 0 3 553 422 130
		f 3 -526 -524 526
		mu 0 3 553 130 551
		f 3 527 528 529
		mu 0 3 554 551 555
		f 3 -528 530 -527
		mu 0 3 551 554 553
		f 3 531 532 533
		mu 0 3 556 557 553
		f 3 -534 -531 534
		mu 0 3 556 553 554
		f 3 535 -525 -533
		mu 0 3 557 422 553
		f 3 -536 536 -42
		mu 0 3 422 557 419
		f 3 537 538 539
		mu 0 3 132 557 131
		f 3 -532 540 -539
		mu 0 3 557 556 131
		f 3 541 542 -35
		mu 0 3 419 132 126
		f 3 -542 -537 -538
		mu 0 3 132 419 557
		f 3 -541 543 544
		mu 0 3 131 556 558
		f 3 -545 545 546
		mu 0 3 131 558 133
		f 3 547 548 -546
		mu 0 3 558 6 133
		f 3 -548 549 -20
		mu 0 3 6 558 416
		f 3 550 -544 -535
		mu 0 3 554 558 556
		f 3 -551 551 552
		mu 0 3 558 554 559
		f 3 -550 553 -16
		mu 0 3 416 558 417
		f 3 -553 554 -554
		mu 0 3 558 559 417
		f 3 555 -552 -530
		mu 0 3 555 559 554
		f 3 -556 556 557
		mu 0 3 559 555 560
		f 3 558 559 560
		mu 0 3 417 560 561
		f 3 -559 -555 -558
		mu 0 3 560 417 559
		f 3 561 562 -560
		mu 0 3 560 562 561
		f 3 -563 563 564
		mu 0 3 561 562 563
		f 3 565 566 567
		mu 0 3 564 563 565
		f 3 -566 568 -565
		mu 0 3 563 564 561
		f 3 -17 -561 569
		mu 0 3 1 417 561
		f 3 -570 -569 570
		mu 0 3 1 561 564
		f 3 571 572 573
		mu 0 3 566 565 567
		f 3 -572 574 -568
		mu 0 3 565 566 564
		f 3 -2 -571 575
		mu 0 3 414 1 564
		f 3 -576 -575 576
		mu 0 3 414 564 566
		f 3 577 578 579
		mu 0 3 137 567 568
		f 3 -578 580 -574
		mu 0 3 567 137 566
		f 3 581 -581 582
		mu 0 3 569 566 137
		f 3 -582 583 -577
		mu 0 3 566 569 414
		f 3 584 585 586
		mu 0 3 138 137 570
		f 3 -585 587 -583
		mu 0 3 137 138 569
		f 3 588 589 590
		mu 0 3 569 139 0
		f 3 -589 -588 591
		mu 0 3 139 569 138
		f 3 592 -584 -591
		mu 0 3 0 414 569
		f 3 -593 593 -3
		mu 0 3 414 0 413
		f 3 594 -590 595
		mu 0 3 140 0 139
		f 3 -595 596 597
		mu 0 3 0 140 141
		f 3 598 -594 -598
		mu 0 3 141 413 0
		f 3 -599 599 -7
		mu 0 3 413 141 3
		f 3 600 601 602
		mu 0 3 143 140 142
		f 3 -596 603 -602
		mu 0 3 140 139 142
		f 3 604 605 606
		mu 0 3 145 143 144
		f 3 -603 607 -606
		mu 0 3 143 142 144
		f 3 608 -608 609
		mu 0 3 571 144 142
		f 3 -609 610 611
		mu 0 3 144 571 146
		f 3 612 613 -611
		mu 0 3 571 572 146
		f 3 -614 614 615
		mu 0 3 146 572 148
		f 3 616 617 -615
		mu 0 3 572 147 148
		f 3 -618 618 619
		mu 0 3 148 147 149
		f 3 620 621 -619
		mu 0 3 147 573 149
		f 3 -622 622 623
		mu 0 3 149 573 150
		f 3 624 625 -623
		mu 0 3 573 574 150
		f 3 -626 626 627
		mu 0 3 150 574 575
		f 3 628 629 -627
		mu 0 3 574 576 575
		f 3 -630 630 631
		mu 0 3 575 576 152
		f 3 632 633 -631
		mu 0 3 576 577 152
		f 3 -634 634 635
		mu 0 3 152 577 578
		f 3 636 637 -635
		mu 0 3 577 579 578
		f 3 -638 638 639
		mu 0 3 578 579 154
		f 3 640 641 -639
		mu 0 3 579 580 154
		f 3 -642 642 643
		mu 0 3 154 580 581
		f 3 644 645 -643
		mu 0 3 580 582 581
		f 3 -646 646 647
		mu 0 3 581 582 583
		f 3 648 649 -647
		mu 0 3 582 584 583
		f 3 -650 650 651
		mu 0 3 583 584 156
		f 3 652 653 -651
		mu 0 3 584 585 156
		f 3 -654 654 655
		mu 0 3 156 585 158
		f 3 656 657 -655
		mu 0 3 585 159 158
		f 3 -657 658 659
		mu 0 3 159 585 586
		f 3 660 661 -660
		mu 0 3 586 161 159
		f 3 -661 662 663
		mu 0 3 161 586 587
		f 3 664 665 -664
		mu 0 3 587 162 161
		f 3 -665 666 667
		mu 0 3 162 587 160
		f 3 668 669 -668
		mu 0 3 160 163 162
		f 3 -669 670 671
		mu 0 3 163 160 588
		f 3 672 673 -672
		mu 0 3 588 164 163
		f 3 -673 674 675
		mu 0 3 164 588 589
		f 3 676 677 -676
		mu 0 3 589 590 164
		f 3 -677 678 679
		mu 0 3 590 589 591
		f 3 680 681 682
		mu 0 3 167 164 166
		f 3 -678 683 -682
		mu 0 3 164 590 166
		f 3 684 685 -684
		mu 0 3 590 169 166
		f 3 -685 686 687
		mu 0 3 169 590 168
		f 3 688 689 -688
		mu 0 3 168 170 169
		f 3 -689 690 691
		mu 0 3 170 168 592
		f 3 692 693 -692
		mu 0 3 592 593 170
		f 3 -693 694 695
		mu 0 3 593 592 594
		f 3 696 697 -696
		mu 0 3 594 171 593
		f 3 -697 698 699
		mu 0 3 171 594 595
		f 3 700 701 -700
		mu 0 3 595 173 171
		f 3 -701 702 703
		mu 0 3 173 595 596
		f 3 704 705 -704
		mu 0 3 596 174 173
		f 3 -705 706 707
		mu 0 3 174 596 172
		f 3 708 709 -708
		mu 0 3 172 597 174
		f 3 -709 710 711
		mu 0 3 597 172 598
		f 3 712 713 -712
		mu 0 3 598 175 597
		f 3 -713 714 715
		mu 0 3 175 598 599
		f 3 716 717 -716
		mu 0 3 599 177 175
		f 3 -717 718 719
		mu 0 3 177 599 600
		f 3 720 721 -720
		mu 0 3 600 364 177
		f 3 -721 722 723
		mu 0 3 364 600 601
		f 3 724 725 -724
		mu 0 3 601 178 364
		f 3 -725 726 727
		mu 0 3 178 601 602
		f 3 728 729 -728
		mu 0 3 602 603 178
		f 3 -729 730 731
		mu 0 3 603 602 604
		f 3 732 733 -732
		mu 0 3 604 180 603
		f 3 -733 734 735
		mu 0 3 180 604 605
		f 3 736 737 -736
		mu 0 3 605 181 180
		f 3 -737 738 739
		mu 0 3 181 605 606
		f 3 740 741 -740
		mu 0 3 606 182 181
		f 3 -741 742 743
		mu 0 3 182 606 607
		f 3 744 745 -744
		mu 0 3 607 184 182
		f 3 -745 746 747
		mu 0 3 184 607 183
		f 3 748 749 -748
		mu 0 3 183 608 184
		f 3 -749 750 751
		mu 0 3 608 183 609
		f 3 752 753 -752
		mu 0 3 609 185 608
		f 3 -753 754 755
		mu 0 3 185 609 610
		f 3 756 757 -756
		mu 0 3 610 187 185
		f 3 -757 758 759
		mu 0 3 187 610 186
		f 3 760 -760 761
		mu 0 3 611 187 186
		f 3 -761 762 763
		mu 0 3 187 611 188
		f 3 764 -763 765
		mu 0 3 189 188 611
		f 3 -765 766 767
		mu 0 3 188 189 190
		f 3 768 769 770
		mu 0 3 191 192 190
		f 3 -771 -767 771
		mu 0 3 191 190 189
		f 3 772 -769 773
		mu 0 3 193 192 191
		f 3 774 775 -773
		mu 0 3 193 194 192
		f 3 776 -775 777
		mu 0 3 195 194 193
		f 3 -777 778 779
		mu 0 3 194 195 196
		f 3 780 781 782
		mu 0 3 198 196 197
		f 3 -779 783 -782
		mu 0 3 196 195 197
		f 3 784 785 786
		mu 0 3 612 199 198
		f 3 -787 -783 787
		mu 0 3 612 198 197
		f 3 788 789 790
		mu 0 3 202 612 201
		f 3 -789 791 -785
		mu 0 3 612 202 199
		f 3 792 793 794
		mu 0 3 203 201 204
		f 3 -793 795 -791
		mu 0 3 201 203 202
		f 3 796 797 798
		mu 0 3 205 204 206
		f 3 -797 799 -795
		mu 0 3 204 205 203
		f 3 800 801 802
		mu 0 3 207 206 613
		f 3 -801 803 -799
		mu 0 3 206 207 205
		f 3 804 805 806
		mu 0 3 210 613 209
		f 3 -805 807 -803
		mu 0 3 613 210 207
		f 3 808 809 810
		mu 0 3 211 212 210
		f 3 -807 811 -811
		mu 0 3 210 209 211
		f 3 812 813 814
		mu 0 3 214 212 213
		f 3 -809 815 -814
		mu 0 3 212 211 213
		f 3 816 817 818
		mu 0 3 216 214 215
		f 3 -815 819 -818
		mu 0 3 214 213 215
		f 3 820 821 822
		mu 0 3 217 215 218
		f 3 -821 823 -819
		mu 0 3 215 217 216
		f 3 824 825 826
		mu 0 3 219 218 614
		f 3 -825 827 -823
		mu 0 3 218 219 217
		f 3 828 829 830
		mu 0 3 406 614 615
		f 3 -829 831 -827
		mu 0 3 614 406 219
		f 3 832 833 834
		mu 0 3 407 615 616
		f 3 -833 835 -831
		mu 0 3 615 407 406
		f 3 836 837 838
		mu 0 3 408 616 617
		f 3 -837 839 -835
		mu 0 3 616 408 407
		f 3 840 -839 841
		mu 0 3 618 408 617
		f 3 -841 842 843
		mu 0 3 408 618 220
		f 3 844 -843 845
		mu 0 3 221 220 618
		f 3 -845 846 847
		mu 0 3 220 221 222
		f 3 848 849 -847
		mu 0 3 221 619 222
		f 3 -850 850 851
		mu 0 3 222 619 223
		f 3 852 853 -851
		mu 0 3 619 620 223
		f 3 -854 854 855
		mu 0 3 223 620 225
		f 3 856 857 -855
		mu 0 3 620 224 225
		f 3 -858 858 859
		mu 0 3 225 224 226
		f 3 860 861 -859
		mu 0 3 224 227 226
		f 3 -861 862 863
		mu 0 3 227 224 228
		f 3 864 865 866
		mu 0 3 229 228 230
		f 3 -865 867 -864
		mu 0 3 228 229 227
		f 3 868 869 870
		mu 0 3 231 229 232
		f 3 -867 871 -870
		mu 0 3 229 230 232
		f 3 872 873 874
		mu 0 3 233 231 234
		f 3 -871 875 -874
		mu 0 3 231 232 234
		f 3 876 877 878
		mu 0 3 236 233 235
		f 3 -875 879 -878
		mu 0 3 233 234 235
		f 3 880 881 -879
		mu 0 3 238 240 237
		f 3 -882 882 883
		mu 0 3 237 240 239
		f 3 884 885 -883
		mu 0 3 240 241 239
		f 3 -885 886 887
		mu 0 3 241 240 242
		f 3 888 889 -888
		mu 0 3 242 243 241
		f 3 -889 890 891
		mu 0 3 243 242 244
		f 3 892 893 -892
		mu 0 3 244 245 243
		f 3 -893 894 895
		mu 0 3 245 244 246
		f 3 896 897 -896
		mu 0 3 246 247 245
		f 3 -897 898 899
		mu 0 3 247 246 248
		f 3 900 901 -900
		mu 0 3 248 249 247
		f 3 -901 902 903
		mu 0 3 249 248 250
		f 3 904 905 -904
		mu 0 3 250 252 249
		f 3 -905 906 907
		mu 0 3 252 250 251
		f 3 908 -908 909
		mu 0 3 621 252 251
		f 3 -909 910 911
		mu 0 3 252 621 253
		f 3 912 913 -911
		mu 0 3 621 255 253
		f 3 -913 914 915
		mu 0 3 255 621 254
		f 3 916 917 918
		mu 0 3 256 254 257
		f 3 -917 919 -916
		mu 0 3 254 256 255
		f 3 920 921 922
		mu 0 3 258 257 259
		f 3 -921 923 -919
		mu 0 3 257 258 256
		f 3 924 925 926
		mu 0 3 622 259 623
		f 3 -925 927 -923
		mu 0 3 259 622 258
		f 3 928 929 930
		mu 0 3 624 623 625
		f 3 -929 931 -927
		mu 0 3 623 624 622
		f 3 932 933 934
		mu 0 3 260 625 626
		f 3 -933 935 -931
		mu 0 3 625 260 624
		f 3 936 937 938
		mu 0 3 262 626 627
		f 3 -937 939 -935
		mu 0 3 626 262 260
		f 3 940 941 942
		mu 0 3 264 262 628
		f 3 -939 943 -942
		mu 0 3 262 627 628
		f 3 944 945 946
		mu 0 3 265 264 629
		f 3 -943 947 -946
		mu 0 3 264 628 629
		f 3 948 949 950
		mu 0 3 630 265 631
		f 3 -947 951 -950
		mu 0 3 265 629 631;
	setAttr ".fc[500:999]"
		f 3 952 953 954
		mu 0 3 632 630 633
		f 3 -951 955 -954
		mu 0 3 630 631 633
		f 3 956 957 958
		mu 0 3 85 632 509
		f 3 -955 959 -958
		mu 0 3 632 633 509
		f 3 -367 960 961
		mu 0 3 510 84 85
		f 3 -959 -355 -962
		mu 0 3 85 509 510
		f 3 962 963 -956
		mu 0 3 631 505 633
		f 3 -963 964 965
		mu 0 3 505 631 634
		f 3 -960 966 -356
		mu 0 3 509 633 504
		f 3 -964 -342 -967
		mu 0 3 633 505 504
		f 3 967 -965 -952
		mu 0 3 629 634 631
		f 3 -968 968 969
		mu 0 3 634 629 635
		f 3 970 971 -970
		mu 0 3 635 83 634
		f 3 -971 972 973
		mu 0 3 83 635 636
		f 3 -966 974 -345
		mu 0 3 505 634 500
		f 3 -972 -333 -975
		mu 0 3 634 83 500
		f 3 975 -973 976
		mu 0 3 263 636 635
		f 3 -976 977 978
		mu 0 3 636 263 637
		f 3 979 980 981
		mu 0 3 496 637 638
		f 3 -980 982 -979
		mu 0 3 637 496 636
		f 3 -974 983 -334
		mu 0 3 83 636 495
		f 3 -983 -320 -984
		mu 0 3 636 496 495
		f 3 984 985 -981
		mu 0 3 637 82 638
		f 3 -986 986 987
		mu 0 3 638 82 639
		f 3 988 989 990
		mu 0 3 491 639 640
		f 3 -989 991 -988
		mu 0 3 639 491 638
		f 3 -982 992 -323
		mu 0 3 496 638 490
		f 3 -992 -309 -993
		mu 0 3 638 491 490
		f 3 993 994 -990
		mu 0 3 639 641 640
		f 3 -995 995 996
		mu 0 3 640 641 642
		f 3 997 998 999
		mu 0 3 486 642 643
		f 3 -998 1000 -997
		mu 0 3 642 486 640
		f 3 -991 1001 -312
		mu 0 3 491 640 80
		f 3 -1001 -298 -1002
		mu 0 3 640 486 80
		f 3 1002 1003 -999
		mu 0 3 642 644 643
		f 3 -1004 1004 1005
		mu 0 3 643 644 645
		f 3 1006 1007 1008
		mu 0 3 482 645 646
		f 3 -1007 1009 -1006
		mu 0 3 645 482 643
		f 3 -1000 1010 -301
		mu 0 3 486 643 481
		f 3 -1011 -1010 -287
		mu 0 3 481 643 482
		f 3 1011 1012 -1008
		mu 0 3 645 647 646
		f 3 -1013 1013 1014
		mu 0 3 646 647 267
		f 3 1015 1016 1017
		mu 0 3 76 267 648
		f 3 -1016 1018 -1015
		mu 0 3 267 76 646
		f 3 -290 -1009 1019
		mu 0 3 477 482 646
		f 3 -1020 -1019 -276
		mu 0 3 477 646 76
		f 3 1020 1021 -1017
		mu 0 3 267 649 648
		f 3 -1022 1022 1023
		mu 0 3 648 649 650
		f 3 1024 1025 1026
		mu 0 3 473 650 72
		f 3 -1025 1027 -1024
		mu 0 3 650 473 648
		f 3 -279 -1018 1028
		mu 0 3 472 76 648
		f 3 -1029 -1028 -267
		mu 0 3 472 648 473
		f 3 1029 1030 -1026
		mu 0 3 650 269 72
		f 3 -1031 1031 1032
		mu 0 3 72 269 651
		f 3 1033 1034 1035
		mu 0 3 469 651 652
		f 3 -1034 1036 -1033
		mu 0 3 651 469 72
		f 3 -268 -1027 1037
		mu 0 3 74 473 72
		f 3 -1038 -1037 -256
		mu 0 3 74 72 469
		f 3 1038 1039 -1035
		mu 0 3 651 653 652
		f 3 -1040 1040 1041
		mu 0 3 652 653 654
		f 3 1042 1043 1044
		mu 0 3 466 652 655
		f 3 -1042 1045 -1044
		mu 0 3 652 654 655
		f 3 1046 -245 -257
		mu 0 3 469 466 465
		f 3 -1047 -1036 -1043
		mu 0 3 466 469 652
		f 3 1047 1048 -1046
		mu 0 3 654 271 655
		f 3 -1048 1049 1050
		mu 0 3 271 654 656
		f 3 1051 1052 1053
		mu 0 3 461 655 657
		f 3 -1049 1054 -1053
		mu 0 3 655 271 657
		f 3 1055 -234 -246
		mu 0 3 466 461 71
		f 3 -1056 -1045 -1052
		mu 0 3 461 466 655
		f 3 1056 -1055 1057
		mu 0 3 658 657 271
		f 3 -1057 1058 1059
		mu 0 3 657 658 659
		f 3 1060 1061 1062
		mu 0 3 68 659 660
		f 3 -1061 1063 -1060
		mu 0 3 659 68 657
		f 3 -235 -1054 1064
		mu 0 3 459 461 657
		f 3 -1065 -1064 -223
		mu 0 3 459 657 68
		f 3 1065 1066 -1062
		mu 0 3 659 661 660
		f 3 -1066 1067 1068
		mu 0 3 661 659 272
		f 3 1069 1070 1071
		mu 0 3 457 660 273
		f 3 -1067 1072 -1071
		mu 0 3 660 661 273
		f 3 1073 -212 -224
		mu 0 3 68 457 456
		f 3 -1074 -1063 -1070
		mu 0 3 457 68 660
		f 3 1074 1075 1076
		mu 0 3 274 661 662
		f 3 -1075 1077 -1073
		mu 0 3 661 274 273
		f 3 1078 -1078 1079
		mu 0 3 275 273 274
		f 3 -1079 1080 1081
		mu 0 3 273 275 63
		f 3 1082 -201 -213
		mu 0 3 457 63 65
		f 3 -1083 -1072 -1082
		mu 0 3 63 457 273
		f 3 1083 1084 1085
		mu 0 3 276 274 277
		f 3 -1084 1086 -1080
		mu 0 3 274 276 275
		f 3 1087 -1087 1088
		mu 0 3 10 275 276
		f 3 -1088 -31 1089
		mu 0 3 275 10 13
		f 3 1090 -1081 -1090
		mu 0 3 13 63 275
		f 3 -1091 -190 -202
		mu 0 3 63 13 450
		f 3 1091 1092 1093
		mu 0 3 276 279 278
		f 3 -1092 -1086 1094
		mu 0 3 279 276 277
		f 3 1095 -1094 1096
		mu 0 3 11 276 278
		f 3 -1096 -27 -1089
		mu 0 3 276 11 10
		f 3 1097 1098 1099
		mu 0 3 280 279 663
		f 3 -1095 1100 -1099
		mu 0 3 279 277 663
		f 3 1101 1102 1103
		mu 0 3 282 663 664
		f 3 -1102 1104 -1100
		mu 0 3 663 282 280
		f 3 1105 1106 1107
		mu 0 3 283 664 281
		f 3 -1106 1108 -1104
		mu 0 3 664 283 282
		f 3 -1108 1109 1110
		mu 0 3 283 281 665
		f 3 -1111 1111 1112
		mu 0 3 283 665 284
		f 3 -1112 1113 1114
		mu 0 3 284 665 666
		f 3 -1115 1115 1116
		mu 0 3 284 666 285
		f 3 1117 1118 -1116
		mu 0 3 666 286 285
		f 3 -1118 1119 1120
		mu 0 3 286 666 667
		f 3 1121 1122 -1121
		mu 0 3 667 17 286
		f 3 -1122 1123 -48
		mu 0 3 17 667 16
		f 3 1124 -1124 1125
		mu 0 3 287 16 667
		f 3 -1125 1126 1127
		mu 0 3 16 287 288
		f 3 -49 1128 1129
		mu 0 3 14 16 289
		f 3 -1128 1130 -1129
		mu 0 3 16 288 289
		f 3 1131 -1130 1132
		mu 0 3 290 14 289
		f 3 -1133 1133 1134
		mu 0 3 290 289 668
		f 3 1135 1136 1137
		mu 0 3 291 669 289
		f 3 -1138 -1131 1138
		mu 0 3 291 289 288
		f 3 1139 -1134 -1137
		mu 0 3 669 668 289
		f 3 -1140 1140 1141
		mu 0 3 668 669 670
		f 3 -1142 1142 1143
		mu 0 3 668 670 293
		f 3 1144 1145 -1143
		mu 0 3 670 292 293
		f 3 1146 1147 1148
		mu 0 3 670 671 294
		f 3 -1147 -1141 1149
		mu 0 3 671 670 669
		f 3 1150 -1145 -1149
		mu 0 3 294 292 670
		f 3 -1151 1151 1152
		mu 0 3 292 294 295
		f 3 1153 -1153 1154
		mu 0 3 672 292 295
		f 3 -1154 1155 1156
		mu 0 3 292 672 673
		f 3 1157 1158 1159
		mu 0 3 674 294 675
		f 3 -1158 1160 -1152
		mu 0 3 294 674 295
		f 3 1161 -1161 1162
		mu 0 3 297 295 674
		f 3 -1162 1163 -1155
		mu 0 3 295 297 672
		f 3 1164 1165 1166
		mu 0 3 672 676 296
		f 3 -1165 -1164 1167
		mu 0 3 676 672 297
		f 3 1168 1169 1170
		mu 0 3 677 674 298
		f 3 -1169 1171 -1163
		mu 0 3 674 677 297
		f 3 -1172 1172 1173
		mu 0 3 297 677 678
		f 3 -1174 1174 -1168
		mu 0 3 297 678 676
		f 3 -915 1175 1176
		mu 0 3 254 621 678
		f 3 -1175 -1176 1177
		mu 0 3 676 678 621
		f 3 1178 1179 1180
		mu 0 3 679 677 680
		f 3 -1179 1181 -1173
		mu 0 3 677 679 678
		f 3 1182 -1177 -1182
		mu 0 3 679 254 678
		f 3 -1183 1183 -918
		mu 0 3 254 679 257
		f 3 1184 1185 1186
		mu 0 3 681 680 682
		f 3 -1185 1187 -1181
		mu 0 3 680 681 679
		f 3 1188 -1184 -1188
		mu 0 3 681 257 679
		f 3 -1189 1189 -922
		mu 0 3 257 681 259
		f 3 1190 1191 1192
		mu 0 3 300 681 683
		f 3 -1192 -1187 1193
		mu 0 3 683 681 682
		f 3 1194 -1190 -1191
		mu 0 3 300 259 681
		f 3 -1195 1195 -926
		mu 0 3 259 300 623
		f 3 1196 1197 1198
		mu 0 3 684 300 685
		f 3 -1193 1199 -1198
		mu 0 3 300 683 685
		f 3 1200 -1196 -1197
		mu 0 3 684 623 300
		f 3 -1201 1201 -930
		mu 0 3 623 684 625
		f 3 1202 1203 1204
		mu 0 3 261 684 686
		f 3 -1204 -1199 1205
		mu 0 3 686 684 685
		f 3 1206 -1203 1207
		mu 0 3 626 684 261
		f 3 -1207 -934 -1202
		mu 0 3 684 626 625
		f 3 1208 1209 1210
		mu 0 3 687 261 82
		f 3 -1205 1211 -1210
		mu 0 3 261 686 82
		f 3 1212 -938 -1208
		mu 0 3 261 627 626
		f 3 -1213 -1209 1213
		mu 0 3 627 261 687
		f 3 1214 1215 -978
		mu 0 3 263 687 637
		f 3 -1211 -985 -1216
		mu 0 3 687 82 637
		f 3 1216 -944 -1214
		mu 0 3 687 628 627
		f 3 -1217 -1215 1217
		mu 0 3 628 687 263
		f 3 1218 1219 1220
		mu 0 3 641 685 688
		f 3 -1219 1221 -1206
		mu 0 3 685 641 686
		f 3 -1212 1222 -987
		mu 0 3 82 686 639
		f 3 -1222 -994 -1223
		mu 0 3 686 641 639
		f 3 -1200 1223 -1220
		mu 0 3 685 683 688
		f 3 -1224 1224 1225
		mu 0 3 688 683 266
		f 3 1226 1227 1228
		mu 0 3 644 266 689
		f 3 -1227 1229 -1226
		mu 0 3 266 644 688
		f 3 -1221 1230 -996
		mu 0 3 641 688 642
		f 3 -1230 -1003 -1231
		mu 0 3 688 644 642
		f 3 1231 1232 -1228
		mu 0 3 266 299 689
		f 3 -1233 1233 1234
		mu 0 3 689 299 690
		f 3 1235 1236 1237
		mu 0 3 647 690 691
		f 3 -1236 1238 -1235
		mu 0 3 690 647 689
		f 3 -1229 1239 -1005
		mu 0 3 644 689 645
		f 3 -1240 -1239 -1012
		mu 0 3 645 689 647
		f 3 1240 1241 -1237
		mu 0 3 690 692 691
		f 3 -1242 1242 1243
		mu 0 3 691 692 693
		f 3 1244 1245 1246
		mu 0 3 649 693 268
		f 3 -1245 1247 -1244
		mu 0 3 693 649 691
		f 3 -1238 1248 -1014
		mu 0 3 647 691 267
		f 3 -1249 -1248 -1021
		mu 0 3 267 691 649
		f 3 1249 1250 -1246
		mu 0 3 693 694 268
		f 3 -1251 1251 1252
		mu 0 3 268 694 302
		f 3 1253 1254 1255
		mu 0 3 269 302 695
		f 3 -1254 1256 -1253
		mu 0 3 302 269 268
		f 3 -1023 -1247 1257
		mu 0 3 650 649 268
		f 3 -1258 -1257 -1030
		mu 0 3 650 268 269
		f 3 1258 1259 -1255
		mu 0 3 302 696 695
		f 3 -1260 1260 1261
		mu 0 3 695 696 270
		f 3 1262 1263 1264
		mu 0 3 653 270 697
		f 3 -1263 1265 -1262
		mu 0 3 270 653 695
		f 3 -1032 -1256 1266
		mu 0 3 651 269 695
		f 3 -1267 -1266 -1039
		mu 0 3 651 695 653
		f 3 1267 1268 -1264
		mu 0 3 270 698 697
		f 3 -1269 1269 1270
		mu 0 3 697 698 699
		f 3 1271 1272 1273
		mu 0 3 656 699 700
		f 3 -1272 1274 -1271
		mu 0 3 699 656 697
		f 3 -1041 -1265 1275
		mu 0 3 654 653 697
		f 3 -1276 -1275 -1050
		mu 0 3 654 697 656
		f 3 1276 1277 -1273
		mu 0 3 699 701 700
		f 3 -1277 1278 1279
		mu 0 3 701 699 303
		f 3 1280 1281 1282
		mu 0 3 658 701 702
		f 3 -1281 1283 -1278
		mu 0 3 701 658 700
		f 3 1284 -1058 -1051
		mu 0 3 656 658 271
		f 3 -1285 -1274 -1284
		mu 0 3 658 656 700
		f 3 1285 1286 1287
		mu 0 3 304 703 702
		f 3 -1288 -1282 1288
		mu 0 3 304 702 701
		f 3 1289 -1287 1290
		mu 0 3 704 702 703
		f 3 -1290 1291 1292
		mu 0 3 702 704 272
		f 3 -1059 -1283 1293
		mu 0 3 659 658 702
		f 3 -1294 -1293 -1068
		mu 0 3 659 702 272
		f 3 -1107 1294 1295
		mu 0 3 281 664 704
		f 3 -1296 -1291 1296
		mu 0 3 281 704 703
		f 3 1297 1298 -1295
		mu 0 3 664 662 704
		f 3 -1298 -1103 1299
		mu 0 3 662 664 663
		f 3 1300 -1292 -1299
		mu 0 3 662 272 704
		f 3 -1301 -1076 -1069
		mu 0 3 272 662 661
		f 3 -1110 -1297 1301
		mu 0 3 665 281 703
		f 3 -1302 -1286 1302
		mu 0 3 665 703 304
		f 3 -1114 -1303 1303
		mu 0 3 666 665 304
		f 3 -1304 1304 1305
		mu 0 3 666 304 705
		f 3 1306 -1280 1307
		mu 0 3 705 701 303
		f 3 -1307 -1305 -1289
		mu 0 3 701 705 304
		f 3 -1120 -1306 1308
		mu 0 3 667 666 705
		f 3 -1309 1309 -1126
		mu 0 3 667 705 287
		f 3 1310 1311 1312
		mu 0 3 287 303 706
		f 3 -1311 -1310 -1308
		mu 0 3 303 287 705
		f 3 -1139 1313 1314
		mu 0 3 291 288 706
		f 3 -1314 -1127 -1313
		mu 0 3 706 288 287
		f 3 -1270 1315 1316
		mu 0 3 699 698 706
		f 3 -1317 -1312 -1279
		mu 0 3 699 706 303
		f 3 1317 -1315 -1316
		mu 0 3 698 291 706
		f 3 -1318 1318 1319
		mu 0 3 291 698 707
		f 3 -1150 1320 1321
		mu 0 3 671 669 707
		f 3 -1321 -1136 -1320
		mu 0 3 707 669 291
		f 3 -1261 1322 1323
		mu 0 3 270 696 707
		f 3 -1324 -1319 -1268
		mu 0 3 270 707 698
		f 3 1324 -1322 -1323
		mu 0 3 696 671 707
		f 3 -1325 1325 1326
		mu 0 3 671 696 708
		f 3 -1159 1327 1328
		mu 0 3 675 294 708
		f 3 -1328 -1148 -1327
		mu 0 3 708 294 671
		f 3 1329 -1252 1330
		mu 0 3 708 302 694
		f 3 -1330 -1326 -1259
		mu 0 3 302 708 696
		f 3 1331 -1331 1332
		mu 0 3 301 708 694
		f 3 -1332 1333 -1329
		mu 0 3 708 301 675
		f 3 1334 -1334 1335
		mu 0 3 298 675 301
		f 3 -1335 -1170 -1160
		mu 0 3 675 298 674
		f 3 1336 -1250 -1243
		mu 0 3 692 694 693
		f 3 -1337 1337 -1333
		mu 0 3 694 692 301
		f 3 1338 -1338 1339
		mu 0 3 709 301 692
		f 3 -1339 1340 -1336
		mu 0 3 301 709 298
		f 3 1341 -1341 1342
		mu 0 3 680 298 709
		f 3 -1342 -1180 -1171
		mu 0 3 298 680 677
		f 3 1343 -1241 -1234
		mu 0 3 299 692 690
		f 3 -1344 1344 -1340
		mu 0 3 692 299 709
		f 3 1345 -1345 1346
		mu 0 3 682 709 299
		f 3 -1346 -1186 -1343
		mu 0 3 709 682 680
		f 3 1347 -1347 -1232
		mu 0 3 266 682 299
		f 3 -1348 -1225 -1194
		mu 0 3 682 266 683
		f 3 1348 1349 1350
		mu 0 3 251 305 296
		f 3 -1349 -907 1351
		mu 0 3 305 251 250
		f 3 -1156 -1167 1352
		mu 0 3 673 672 296
		f 3 -1353 -1350 1353
		mu 0 3 673 296 305
		f 3 1354 -1166 -1178
		mu 0 3 621 296 676
		f 3 -1355 -910 -1351
		mu 0 3 296 621 251
		f 3 1355 1356 -1352
		mu 0 3 250 710 305
		f 3 -1356 -903 1357
		mu 0 3 710 250 248
		f 3 1358 -1354 -1357
		mu 0 3 710 673 305
		f 3 -1359 1359 1360
		mu 0 3 673 710 711
		f 3 1361 -1360 1362
		mu 0 3 712 711 710
		f 3 -1362 1363 1364
		mu 0 3 711 712 306
		f 3 1365 1366 -1365
		mu 0 3 306 293 711
		f 3 -1366 1367 1368
		mu 0 3 293 306 713
		f 3 1369 -1157 -1361
		mu 0 3 711 292 673
		f 3 -1370 -1367 -1146
		mu 0 3 292 711 293
		f 3 1370 -1368 1371
		mu 0 3 307 713 306
		f 3 -1371 1372 1373
		mu 0 3 713 307 714
		f 3 1374 -1135 1375
		mu 0 3 713 290 668
		f 3 -1376 -1144 -1369
		mu 0 3 713 668 293
		f 3 1376 1377 1378
		mu 0 3 714 308 715
		f 3 -1377 -1373 1379
		mu 0 3 308 714 307
		f 3 1380 1381 -1379
		mu 0 3 715 19 714
		f 3 -1381 1382 -54
		mu 0 3 19 715 21
		f 3 1383 1384 1385
		mu 0 3 716 308 717
		f 3 -1384 1386 -1378
		mu 0 3 308 716 715
		f 3 1387 -1387 1388
		mu 0 3 23 715 716
		f 3 -1388 -57 -1383
		mu 0 3 715 23 21
		f 3 1389 1390 1391
		mu 0 3 718 717 309
		f 3 -1390 1392 -1386
		mu 0 3 717 718 716
		f 3 1393 -1393 1394
		mu 0 3 25 716 718
		f 3 -1394 -61 -1389
		mu 0 3 716 25 23
		f 3 1395 1396 -1392
		mu 0 3 310 312 719
		f 3 -1396 1397 1398
		mu 0 3 312 310 311
		f 3 1399 1400 -1397
		mu 0 3 312 424 719
		f 3 -1401 -67 -1395
		mu 0 3 719 424 27
		f 3 1401 -1399 1402
		mu 0 3 720 312 311
		f 3 -1402 1403 1404
		mu 0 3 312 720 721
		f 3 1405 -1405 1406
		mu 0 3 425 312 721
		f 3 -1406 -69 -1400
		mu 0 3 312 425 424
		f 3 1407 -1404 1408
		mu 0 3 313 721 720
		f 3 -1408 1409 1410
		mu 0 3 721 313 722
		f 3 1411 -1407 -1411
		mu 0 3 722 425 721
		f 3 -1412 1412 -73
		mu 0 3 425 722 426
		f 3 1413 1414 1415
		mu 0 3 722 723 724
		f 3 -1414 -1410 1416
		mu 0 3 723 722 313
		f 3 1417 -1413 -1416
		mu 0 3 724 426 722
		f 3 -1418 1418 -79
		mu 0 3 426 724 30
		f 3 1419 1420 1421
		mu 0 3 725 314 724
		f 3 -1422 -1415 1422
		mu 0 3 725 724 723
		f 3 1423 -1419 -1421
		mu 0 3 314 30 724
		f 3 -1424 1424 -83
		mu 0 3 30 314 427
		f 3 1425 1426 1427
		mu 0 3 726 727 314
		f 3 -1428 -1420 1428
		mu 0 3 726 314 725
		f 3 1429 -1425 -1427
		mu 0 3 727 427 314
		f 3 -1430 1430 -87
		mu 0 3 427 727 428
		f 3 1431 1432 1433
		mu 0 3 315 35 727
		f 3 -1434 -1426 1434
		mu 0 3 315 727 726
		f 3 1435 1436 -91
		mu 0 3 428 35 429
		f 3 -1436 -1431 -1433
		mu 0 3 35 428 727
		f 3 1437 1438 1439
		mu 0 3 37 728 35
		f 3 -1432 1440 -1440
		mu 0 3 35 315 37
		f 3 1441 1442 -95
		mu 0 3 429 728 430
		f 3 -1442 -1437 -1439
		mu 0 3 728 429 35
		f 3 1443 1444 1445
		mu 0 3 729 37 316
		f 3 -1444 1446 -1438
		mu 0 3 37 729 728
		f 3 1447 -99 -1443
		mu 0 3 728 432 430
		f 3 -1448 -1447 1448
		mu 0 3 432 728 729
		f 3 1449 1450 1451
		mu 0 3 730 316 317
		f 3 -1450 1452 -1446
		mu 0 3 316 730 729
		f 3 -103 -1449 1453
		mu 0 3 433 432 729
		f 3 -1454 -1453 1454
		mu 0 3 433 729 730
		f 3 1455 1456 -1452
		mu 0 3 317 731 730
		f 3 -1456 1457 1458
		mu 0 3 731 317 319
		f 3 -106 -1455 1459
		mu 0 3 434 433 730
		f 3 -1457 1460 -1460
		mu 0 3 730 731 434
		f 3 1461 1462 -1459
		mu 0 3 319 40 731
		f 3 -1462 1463 1464
		mu 0 3 40 319 732
		f 3 -110 -1461 1465
		mu 0 3 435 434 731
		f 3 -1463 1466 -1466
		mu 0 3 731 40 435
		f 3 1467 1468 -1465
		mu 0 3 732 733 40
		f 3 -1468 1469 1470
		mu 0 3 733 732 734
		f 3 -1467 1471 -114
		mu 0 3 435 40 436
		f 3 -1469 1472 -1472
		mu 0 3 40 733 436
		f 3 1473 1474 -1471
		mu 0 3 734 735 733
		f 3 -1474 1475 1476
		mu 0 3 735 734 320
		f 3 -1473 1477 -118
		mu 0 3 436 733 437
		f 3 -1475 1478 -1478
		mu 0 3 733 735 437
		f 3 1479 1480 -1477
		mu 0 3 320 44 735
		f 3 -1480 1481 1482
		mu 0 3 44 320 736
		f 3 -1479 1483 -122
		mu 0 3 437 735 438
		f 3 -1481 1484 -1484
		mu 0 3 735 44 438
		f 3 1485 1486 -1483
		mu 0 3 736 737 44
		f 3 -1486 1487 1488
		mu 0 3 737 736 322
		f 3 -1485 1489 -126
		mu 0 3 438 44 439
		f 3 -1487 1490 -1490
		mu 0 3 44 737 439
		f 3 1491 1492 -1489
		mu 0 3 322 47 737
		f 3 -1492 1493 1494
		mu 0 3 47 322 323
		f 3 1495 1496 -1493
		mu 0 3 47 440 737
		f 3 -1497 -130 -1491
		mu 0 3 737 440 439
		f 3 1497 1498 -1495
		mu 0 3 323 738 47
		f 3 -1498 1499 1500
		mu 0 3 738 323 324
		f 3 1501 1502 -1499
		mu 0 3 738 441 47
		f 3 -1503 -134 -1496
		mu 0 3 47 441 440
		f 3 1503 1504 -1501
		mu 0 3 324 325 738
		f 3 -1504 1505 1506
		mu 0 3 325 324 326
		f 3 1507 1508 -1505
		mu 0 3 325 442 738
		f 3 -1509 -137 -1502
		mu 0 3 738 442 441
		f 3 1509 1510 -1507
		mu 0 3 326 739 325
		f 3 -1510 1511 1512
		mu 0 3 739 326 328
		f 3 1513 1514 -1511
		mu 0 3 739 443 325
		f 3 -1515 -141 -1508
		mu 0 3 325 443 442
		f 3 1515 1516 -1513
		mu 0 3 328 56 739
		f 3 -1516 1517 1518
		mu 0 3 56 328 330
		f 3 -1514 1519 -146
		mu 0 3 443 739 444
		f 3 -1517 1520 -1520
		mu 0 3 739 56 444
		f 3 1521 1522 -1519
		mu 0 3 330 445 56
		f 3 -1522 1523 1524
		mu 0 3 445 330 331
		f 3 -1521 1525 -150
		mu 0 3 444 56 51
		f 3 -1523 -160 -1526
		mu 0 3 56 445 51
		f 3 1526 -1524 1527
		mu 0 3 740 331 330
		f 3 -1527 1528 1529
		mu 0 3 331 740 741
		f 3 1530 1531 -1530
		mu 0 3 741 200 331
		f 3 -1532 1532 1533
		mu 0 3 331 200 446
		f 3 -1525 1534 -161
		mu 0 3 445 331 55
		f 3 -1534 -167 -1535
		mu 0 3 331 446 55
		f 3 1535 1536 -1531
		mu 0 3 741 612 200
		f 3 -1536 1537 -790
		mu 0 3 612 741 201
		f 3 -788 1538 -1537
		mu 0 3 612 197 200
		f 3 -1539 1539 1540
		mu 0 3 200 197 332
		f 3 1541 1542 -168
		mu 0 3 446 332 58
		f 3 -1542 -1533 -1541
		mu 0 3 332 446 200
		f 3 -784 1543 -1540
		mu 0 3 197 195 332
		f 3 -1544 1544 1545
		mu 0 3 332 195 333
		f 3 1546 -1543 -1546
		mu 0 3 333 58 332
		f 3 -1547 1547 -171
		mu 0 3 58 333 59
		f 3 1548 1549 -1545
		mu 0 3 195 334 333
		f 3 -1549 -778 1550
		mu 0 3 334 195 193
		f 3 1551 -1548 -1550
		mu 0 3 334 59 333
		f 3 -1552 1552 -178
		mu 0 3 59 334 60
		f 3 1553 1554 -1551
		mu 0 3 193 335 334
		f 3 -1554 -774 1555
		mu 0 3 335 193 191
		f 3 -1553 1556 -183
		mu 0 3 60 334 61
		f 3 -1555 1557 -1557
		mu 0 3 334 335 61
		f 3 1558 1559 -1556
		mu 0 3 191 336 335
		f 3 -1559 -772 1560
		mu 0 3 336 191 189
		f 3 1561 -1558 1562
		mu 0 3 337 61 335
		f 3 -1560 1563 -1563
		mu 0 3 335 336 337
		f 3 1564 -193 -184
		mu 0 3 61 64 449
		f 3 -1565 -1562 1565
		mu 0 3 64 61 337
		f 3 1566 1567 -1564
		mu 0 3 336 338 337
		f 3 -1567 1568 1569
		mu 0 3 338 336 339
		f 3 1570 -1566 1571
		mu 0 3 742 64 337
		f 3 -1568 1572 -1572
		mu 0 3 337 338 742
		f 3 1573 -1571 1574
		mu 0 3 454 64 742
		f 3 -1574 -206 -194
		mu 0 3 64 454 451
		f 3 1575 1576 -1573
		mu 0 3 338 340 742
		f 3 -1576 1577 1578
		mu 0 3 340 338 341
		f 3 1579 -1575 1580
		mu 0 3 743 454 742
		f 3 -1577 1581 -1581
		mu 0 3 742 340 743
		f 3 1582 1583 -217
		mu 0 3 453 743 66
		f 3 -1583 -205 -1580
		mu 0 3 743 453 454
		f 3 1584 1585 -1582
		mu 0 3 340 342 743
		f 3 -1585 1586 1587
		mu 0 3 342 340 343
		f 3 1588 1589 -1584
		mu 0 3 743 744 66
		f 3 -1589 -1586 1590
		mu 0 3 744 743 342
		f 3 1591 1592 -226
		mu 0 3 458 744 69
		f 3 -1592 -216 -1590
		mu 0 3 744 458 66
		f 3 1593 1594 1595
		mu 0 3 745 342 746
		f 3 -1594 1596 -1591
		mu 0 3 342 745 744
		f 3 1597 1598 -1593
		mu 0 3 744 747 69
		f 3 -1598 -1597 1599
		mu 0 3 747 744 745
		f 3 1600 -1599 1601
		mu 0 3 463 69 747
		f 3 -1601 -237 -227
		mu 0 3 69 463 70
		f 3 1602 1603 1604
		mu 0 3 748 745 749
		f 3 -1603 1605 -1600
		mu 0 3 745 748 747
		f 3 1606 -1606 1607
		mu 0 3 344 747 748
		f 3 -1607 1608 -1602
		mu 0 3 747 344 463
		f 3 1609 -1609 1610
		mu 0 3 73 463 344
		f 3 -1610 -248 -238
		mu 0 3 463 73 462
		f 3 1611 1612 1613
		mu 0 3 750 748 751
		f 3 -1612 1614 -1608
		mu 0 3 748 750 344
		f 3 1615 -1615 1616
		mu 0 3 752 344 750
		f 3 -1616 1617 -1611
		mu 0 3 344 752 73
		f 3 1618 -1618 1619
		mu 0 3 75 73 752
		f 3 -1619 -259 -249
		mu 0 3 73 75 467
		f 3 1620 1621 1622
		mu 0 3 753 750 754
		f 3 -1621 1623 -1617
		mu 0 3 750 753 752
		f 3 1624 -1624 1625
		mu 0 3 755 752 753
		f 3 -1625 1626 -1620
		mu 0 3 752 755 75
		f 3 1627 -1627 1628
		mu 0 3 474 75 755
		f 3 -1628 -272 -260
		mu 0 3 75 474 470
		f 3 1629 1630 1631
		mu 0 3 77 753 756
		f 3 -1630 1632 -1626
		mu 0 3 753 77 755
		f 3 1633 -1633 1634
		mu 0 3 757 755 77
		f 3 -1634 1635 -1629
		mu 0 3 755 757 474
		f 3 1636 1637 -283
		mu 0 3 475 757 478
		f 3 -1637 -269 -1636
		mu 0 3 757 475 474
		f 3 1638 1639 1640
		mu 0 3 758 77 759
		f 3 -1639 1641 -1635
		mu 0 3 77 758 757
		f 3 1642 -1642 1643
		mu 0 3 760 757 758
		f 3 -1643 1644 -1638
		mu 0 3 757 760 478
		f 3 -294 1645 1646
		mu 0 3 483 479 760
		f 3 -1646 -280 -1645
		mu 0 3 760 479 478
		f 3 1647 1648 1649
		mu 0 3 761 758 762
		f 3 -1648 1650 -1644
		mu 0 3 758 761 760
		f 3 1651 -1647 -1651
		mu 0 3 761 483 760
		f 3 -1652 1652 1653
		mu 0 3 483 761 763
		f 3 -305 1654 1655
		mu 0 3 487 484 763
		f 3 -1655 -291 -1654
		mu 0 3 763 484 483
		f 3 1656 1657 1658
		mu 0 3 764 765 763
		f 3 -1659 -1653 1659
		mu 0 3 764 763 761
		f 3 1660 -1656 -1658
		mu 0 3 765 487 763
		f 3 -1661 1661 1662
		mu 0 3 487 765 78
		f 3 -316 1663 1664
		mu 0 3 493 488 78
		f 3 -1664 -302 -1663
		mu 0 3 78 488 487
		f 3 1665 1666 1667
		mu 0 3 766 767 78
		f 3 -1668 -1662 1668
		mu 0 3 766 78 765
		f 3 1669 -1665 -1667
		mu 0 3 767 493 78
		f 3 -1670 1670 1671
		mu 0 3 493 767 768
		f 3 -327 1672 1673
		mu 0 3 498 492 768
		f 3 -1673 -315 -1672
		mu 0 3 768 492 493
		f 3 1674 1675 1676
		mu 0 3 769 770 768
		f 3 -1677 -1671 1677
		mu 0 3 769 768 767
		f 3 1678 -1674 -1676
		mu 0 3 770 498 768
		f 3 -1679 1679 1680
		mu 0 3 498 770 771
		f 3 -338 1681 1682
		mu 0 3 502 497 771
		f 3 -1682 -326 -1681
		mu 0 3 771 497 498
		f 3 1683 -1680 1684
		mu 0 3 772 771 770
		f 3 1685 1686 -1684
		mu 0 3 772 773 771;
	setAttr ".fc[1000:1499]"
		f 3 1687 1688 1689
		mu 0 3 502 773 774
		f 3 -1688 -1683 -1687
		mu 0 3 773 502 771
		f 3 -349 1690 1691
		mu 0 3 507 501 774
		f 3 -1691 -337 -1690
		mu 0 3 774 501 502
		f 3 1692 1693 1694
		mu 0 3 775 774 776
		f 3 -1689 1695 -1694
		mu 0 3 774 773 776
		f 3 1696 1697 1698
		mu 0 3 507 775 777
		f 3 -1697 -1692 -1693
		mu 0 3 775 507 774
		f 3 -360 1699 1700
		mu 0 3 512 506 777
		f 3 -1700 -348 -1699
		mu 0 3 777 506 507
		f 3 1701 1702 1703
		mu 0 3 778 777 779
		f 3 -1698 1704 -1703
		mu 0 3 777 775 779
		f 3 1705 1706 1707
		mu 0 3 512 778 86
		f 3 -1706 -1701 -1702
		mu 0 3 778 512 777
		f 3 -371 1708 1709
		mu 0 3 513 511 86
		f 3 -1709 -359 -1708
		mu 0 3 86 511 512
		f 3 1710 1711 1712
		mu 0 3 780 86 781
		f 3 -1707 1713 -1712
		mu 0 3 86 778 781
		f 3 1714 1715 -375
		mu 0 3 513 780 514
		f 3 -1715 -1710 -1711
		mu 0 3 780 513 86
		f 3 1716 1717 1718
		mu 0 3 782 780 347
		f 3 -1713 1719 -1718
		mu 0 3 780 781 347
		f 3 1720 1721 -379
		mu 0 3 514 782 515
		f 3 -1721 -1716 -1717
		mu 0 3 782 514 780
		f 3 1722 1723 1724
		mu 0 3 783 782 784
		f 3 -1719 1725 -1724
		mu 0 3 782 347 784
		f 3 1726 1727 -383
		mu 0 3 515 783 516
		f 3 -1727 -1722 -1723
		mu 0 3 783 515 782
		f 3 1728 1729 1730
		mu 0 3 92 783 785
		f 3 -1725 1731 -1730
		mu 0 3 783 784 785
		f 3 1732 1733 -387
		mu 0 3 516 92 518
		f 3 -1733 -1728 -1729
		mu 0 3 92 516 783
		f 3 1734 1735 1736
		mu 0 3 786 787 92
		f 3 -1731 1737 -1737
		mu 0 3 92 785 786
		f 3 1738 1739 -391
		mu 0 3 518 787 519
		f 3 -1739 -1734 -1736
		mu 0 3 787 518 92
		f 3 1740 1741 1742
		mu 0 3 788 789 787
		f 3 -1735 1743 -1743
		mu 0 3 787 786 788
		f 3 1744 1745 -395
		mu 0 3 519 789 520
		f 3 -1745 -1740 -1742
		mu 0 3 789 519 787
		f 3 1746 1747 1748
		mu 0 3 348 790 789
		f 3 -1741 1749 -1749
		mu 0 3 789 788 348
		f 3 1750 1751 -399
		mu 0 3 520 790 521
		f 3 -1751 -1746 -1748
		mu 0 3 790 520 789
		f 3 1752 1753 1754
		mu 0 3 791 792 790
		f 3 -1755 -1747 1755
		mu 0 3 791 790 348
		f 3 1756 -1752 -1754
		mu 0 3 792 521 790
		f 3 -1757 1757 -403
		mu 0 3 521 792 522
		f 3 1758 1759 1760
		mu 0 3 793 96 792
		f 3 -1761 -1753 1761
		mu 0 3 793 792 791
		f 3 1762 -1758 -1760
		mu 0 3 96 522 792
		f 3 -1763 1763 -407
		mu 0 3 522 96 523
		f 3 1764 1765 1766
		mu 0 3 794 795 96
		f 3 -1767 -1759 1767
		mu 0 3 794 96 793
		f 3 1768 -1764 -1766
		mu 0 3 795 523 96
		f 3 -1769 1769 -411
		mu 0 3 523 795 524
		f 3 1770 1771 1772
		mu 0 3 796 797 795
		f 3 -1773 -1765 1773
		mu 0 3 796 795 794
		f 3 1774 -1772 1775
		mu 0 3 525 795 797
		f 3 -1775 -413 -1770
		mu 0 3 795 525 524
		f 3 1776 1777 1778
		mu 0 3 798 799 797
		f 3 -1779 -1771 1779
		mu 0 3 798 797 796
		f 3 1780 -1778 1781
		mu 0 3 100 797 799
		f 3 -1781 -417 -1776
		mu 0 3 797 100 525
		f 3 1782 1783 1784
		mu 0 3 349 796 800
		f 3 -1783 1785 -1780
		mu 0 3 796 349 798
		f 3 1786 1787 1788
		mu 0 3 801 107 798
		f 3 -1789 -1786 1789
		mu 0 3 801 798 349
		f 3 1790 -1777 -1788
		mu 0 3 107 799 798
		f 3 -1791 1791 1792
		mu 0 3 799 107 527
		f 3 1793 1794 1795
		mu 0 3 802 803 107
		f 3 -1796 -1787 1796
		mu 0 3 802 107 801
		f 3 1797 -1792 -1795
		mu 0 3 803 527 107
		f 3 -1798 1798 -428
		mu 0 3 527 803 526
		f 3 1799 1800 1801
		mu 0 3 804 805 803
		f 3 -1802 -1794 1802
		mu 0 3 804 803 802
		f 3 1803 -1799 -1801
		mu 0 3 805 526 803
		f 3 -1804 1804 -430
		mu 0 3 526 805 528
		f 3 1805 1806 1807
		mu 0 3 806 807 805
		f 3 -1808 -1800 1808
		mu 0 3 806 805 804
		f 3 1809 -1805 -1807
		mu 0 3 807 528 805
		f 3 -1810 1810 -434
		mu 0 3 528 807 530
		f 3 1811 1812 1813
		mu 0 3 808 809 807
		f 3 -1814 -1806 1814
		mu 0 3 808 807 806
		f 3 1815 -1811 -1813
		mu 0 3 809 530 807
		f 3 -1816 1816 -438
		mu 0 3 530 809 531
		f 3 1817 1818 1819
		mu 0 3 810 350 809
		f 3 -1820 -1812 1820
		mu 0 3 810 809 808
		f 3 1821 -1817 -1819
		mu 0 3 350 531 809
		f 3 -1822 1822 -444
		mu 0 3 531 350 532
		f 3 1823 1824 1825
		mu 0 3 351 811 350
		f 3 -1826 -1818 1826
		mu 0 3 351 350 810
		f 3 1827 -1823 -1825
		mu 0 3 811 532 350
		f 3 -1828 1828 -448
		mu 0 3 532 811 110
		f 3 1829 1830 1831
		mu 0 3 812 813 811
		f 3 -1832 -1824 1832
		mu 0 3 812 811 351
		f 3 1833 -1829 -1831
		mu 0 3 813 110 811
		f 3 -1834 1834 -452
		mu 0 3 110 813 533
		f 3 1835 1836 1837
		mu 0 3 814 815 813
		f 3 -1838 -1830 1838
		mu 0 3 814 813 812
		f 3 1839 -1835 -1837
		mu 0 3 815 533 813
		f 3 -1840 1840 -456
		mu 0 3 533 815 534
		f 3 1841 1842 1843
		mu 0 3 120 118 815
		f 3 -1844 -1836 1844
		mu 0 3 120 815 814
		f 3 1845 -1841 -1843
		mu 0 3 118 534 815
		f 3 -1846 1846 -460
		mu 0 3 534 118 535
		f 3 1847 1848 -476
		mu 0 3 539 120 540
		f 3 -1848 1849 -1842
		mu 0 3 120 539 118
		f 3 1850 -1850 -472
		mu 0 3 537 118 539
		f 3 -1851 -464 -1847
		mu 0 3 118 537 535
		f 3 1851 1852 1853
		mu 0 3 816 814 817
		f 3 -1852 1854 -1845
		mu 0 3 814 816 120
		f 3 1855 1856 -480
		mu 0 3 540 816 541
		f 3 -1856 -1849 -1855
		mu 0 3 816 540 120
		f 3 1857 1858 -498
		mu 0 3 544 817 545
		f 3 -1858 1859 -1854
		mu 0 3 817 544 816
		f 3 1860 -482 -1857
		mu 0 3 816 122 541
		f 3 -1861 -1860 -495
		mu 0 3 122 816 544
		f 3 -1839 1861 -1853
		mu 0 3 814 812 817
		f 3 -1862 1862 1863
		mu 0 3 817 812 818
		f 3 1864 1865 1866
		mu 0 3 545 818 819
		f 3 -1865 -1859 -1864
		mu 0 3 818 545 817
		f 3 1867 1868 -1866
		mu 0 3 818 820 819
		f 3 -1869 1869 1870
		mu 0 3 819 820 821
		f 3 1871 1872 1873
		mu 0 3 547 821 822
		f 3 -1872 1874 -1871
		mu 0 3 821 547 819
		f 3 1875 -500 -1867
		mu 0 3 819 546 545
		f 3 -1876 -1875 -505
		mu 0 3 546 819 547
		f 3 1876 1877 -1873
		mu 0 3 821 823 822
		f 3 -1878 1878 1879
		mu 0 3 822 823 824
		f 3 1880 1881 1882
		mu 0 3 825 824 826
		f 3 -1881 1883 -1880
		mu 0 3 824 825 822
		f 3 -507 -1874 1884
		mu 0 3 548 547 822
		f 3 -1885 -1884 1885
		mu 0 3 548 822 825
		f 3 1886 1887 1888
		mu 0 3 353 826 827
		f 3 -1887 1889 -1883
		mu 0 3 826 353 825
		f 3 -510 -1886 1890
		mu 0 3 549 548 825
		f 3 -1891 -1890 1891
		mu 0 3 549 825 353
		f 3 1892 1893 1894
		mu 0 3 828 827 829
		f 3 -1893 1895 -1889
		mu 0 3 827 828 353
		f 3 -516 -1892 1896
		mu 0 3 550 549 353
		f 3 -1897 -1896 1897
		mu 0 3 550 353 828
		f 3 1898 1899 1900
		mu 0 3 830 829 831
		f 3 -1899 1901 -1895
		mu 0 3 829 830 828
		f 3 -522 -1898 1902
		mu 0 3 552 550 828
		f 3 -1903 -1902 1903
		mu 0 3 552 828 830
		f 3 1904 1905 1906
		mu 0 3 832 831 833
		f 3 -1905 1907 -1901
		mu 0 3 831 832 830
		f 3 1908 -1904 1909
		mu 0 3 134 552 830
		f 3 -1910 -1908 1910
		mu 0 3 134 830 832
		f 3 1911 1912 1913
		mu 0 3 562 832 834
		f 3 -1912 1914 -1911
		mu 0 3 832 562 134
		f 3 -557 1915 1916
		mu 0 3 560 555 134
		f 3 -1917 -1915 -562
		mu 0 3 560 134 562
		f 3 1917 -1909 -1916
		mu 0 3 555 552 134
		f 3 -1918 -529 -523
		mu 0 3 552 555 551
		f 3 -1907 1918 -1913
		mu 0 3 832 833 834
		f 3 -1919 1919 1920
		mu 0 3 834 833 835
		f 3 1921 1922 1923
		mu 0 3 836 835 837
		f 3 -1922 1924 -1921
		mu 0 3 835 836 834
		f 3 -564 -1914 1925
		mu 0 3 563 562 834
		f 3 -1926 -1925 1926
		mu 0 3 563 834 836
		f 3 1927 1928 1929
		mu 0 3 136 837 838
		f 3 -1928 1930 -1924
		mu 0 3 837 136 836
		f 3 -567 -1927 1931
		mu 0 3 565 563 836
		f 3 -1932 -1931 1932
		mu 0 3 565 836 136
		f 3 1933 1934 1935
		mu 0 3 839 838 840
		f 3 -1934 1936 -1930
		mu 0 3 838 839 136
		f 3 -573 -1933 1937
		mu 0 3 567 565 136
		f 3 -1938 -1937 1938
		mu 0 3 567 136 839
		f 3 1939 1940 1941
		mu 0 3 841 840 356
		f 3 -1940 1942 -1936
		mu 0 3 840 841 839
		f 3 -579 -1939 1943
		mu 0 3 568 567 839
		f 3 -1944 -1943 1944
		mu 0 3 568 839 841
		f 3 1945 1946 1947
		mu 0 3 842 356 151
		f 3 -1946 1948 -1942
		mu 0 3 356 842 841
		f 3 1949 -1945 1950
		mu 0 3 843 568 841
		f 3 -1951 -1949 1951
		mu 0 3 843 841 842
		f 3 1952 1953 -621
		mu 0 3 147 842 573
		f 3 -1953 1954 -1952
		mu 0 3 842 147 843
		f 3 1955 1956 1957
		mu 0 3 572 570 843
		f 3 -1958 -1955 -617
		mu 0 3 572 843 147
		f 3 1958 -1950 -1957
		mu 0 3 570 568 843
		f 3 -1959 -586 -580
		mu 0 3 568 570 137
		f 3 1959 1960 -625
		mu 0 3 573 151 574
		f 3 -1960 -1954 -1948
		mu 0 3 151 573 842
		f 3 1961 1962 -1947
		mu 0 3 356 844 151
		f 3 -1963 1963 1964
		mu 0 3 151 844 845
		f 3 1965 1966 -629
		mu 0 3 574 845 576
		f 3 -1966 -1961 -1965
		mu 0 3 845 574 151
		f 3 1967 1968 -1964
		mu 0 3 844 357 845
		f 3 -1969 1969 1970
		mu 0 3 845 357 153
		f 3 1971 1972 -633
		mu 0 3 576 153 577
		f 3 -1972 -1967 -1971
		mu 0 3 153 576 845
		f 3 1973 1974 -1970
		mu 0 3 357 846 153
		f 3 -1975 1975 1976
		mu 0 3 153 846 847
		f 3 1977 1978 -637
		mu 0 3 577 847 579
		f 3 -1978 -1973 -1977
		mu 0 3 847 577 153
		f 3 1979 1980 -1976
		mu 0 3 846 848 847
		f 3 -1981 1981 1982
		mu 0 3 847 848 849
		f 3 1983 1984 -641
		mu 0 3 579 849 580
		f 3 -1984 -1979 -1983
		mu 0 3 849 579 847
		f 3 1985 1986 -1982
		mu 0 3 848 850 849
		f 3 -1987 1987 1988
		mu 0 3 849 850 851
		f 3 1989 1990 -645
		mu 0 3 580 851 582
		f 3 -1990 -1985 -1989
		mu 0 3 851 580 849
		f 3 1991 1992 -1988
		mu 0 3 850 852 851
		f 3 -1993 1993 1994
		mu 0 3 851 852 155
		f 3 1995 1996 -649
		mu 0 3 582 155 584
		f 3 -1996 -1991 -1995
		mu 0 3 155 582 851
		f 3 1997 1998 -1994
		mu 0 3 852 358 155
		f 3 -1999 1999 2000
		mu 0 3 155 358 157
		f 3 2001 2002 -653
		mu 0 3 584 157 585
		f 3 -2002 -1997 -2001
		mu 0 3 157 584 155
		f 3 2003 2004 -2000
		mu 0 3 358 853 157
		f 3 -2004 2005 2006
		mu 0 3 853 358 854
		f 3 -2003 2007 -659
		mu 0 3 585 157 586
		f 3 -2005 2008 -2008
		mu 0 3 157 853 586
		f 3 2009 2010 -2007
		mu 0 3 854 359 853
		f 3 -2010 2011 2012
		mu 0 3 359 854 360
		f 3 -2009 2013 -663
		mu 0 3 586 853 587
		f 3 -2011 2014 -2014
		mu 0 3 853 359 587
		f 3 2015 2016 -2013
		mu 0 3 360 855 359
		f 3 -2016 2017 2018
		mu 0 3 855 360 856
		f 3 -2015 2019 -667
		mu 0 3 587 359 160
		f 3 -2017 2020 -2020
		mu 0 3 359 855 160
		f 3 2021 2022 -2019
		mu 0 3 856 857 855
		f 3 -2022 2023 2024
		mu 0 3 857 856 858
		f 3 -2021 2025 -671
		mu 0 3 160 855 588
		f 3 -2023 2026 -2026
		mu 0 3 855 857 588
		f 3 2027 2028 -2025
		mu 0 3 858 361 857
		f 3 -2028 2029 2030
		mu 0 3 361 858 859
		f 3 -2027 2031 -675
		mu 0 3 588 857 589
		f 3 -2029 2032 -2032
		mu 0 3 857 361 589
		f 3 2033 2034 -2031
		mu 0 3 859 860 361
		f 3 -2034 2035 2036
		mu 0 3 860 859 861
		f 3 -2033 2037 -679
		mu 0 3 589 361 591
		f 3 -2035 2038 -2038
		mu 0 3 361 860 591
		f 3 2039 2040 -2037
		mu 0 3 861 862 860
		f 3 -2040 2041 2042
		mu 0 3 862 861 863
		f 3 -2039 2043 2044
		mu 0 3 591 860 165
		f 3 -2041 2045 -2044
		mu 0 3 860 862 165
		f 3 2046 2047 -2046
		mu 0 3 862 864 165
		f 3 -2047 2048 2049
		mu 0 3 864 862 865
		f 3 2050 2051 -691
		mu 0 3 168 165 592
		f 3 -2048 2052 -2052
		mu 0 3 165 864 592
		f 3 2053 -687 -680
		mu 0 3 591 168 590
		f 3 -2054 -2045 -2051
		mu 0 3 168 591 165
		f 3 2054 2055 -2050
		mu 0 3 865 866 864
		f 3 -2055 2056 2057
		mu 0 3 866 865 867
		f 3 -2053 2058 -695
		mu 0 3 592 864 594
		f 3 -2056 2059 -2059
		mu 0 3 864 866 594
		f 3 2060 2061 -2058
		mu 0 3 867 868 866
		f 3 -2061 2062 2063
		mu 0 3 868 867 869
		f 3 -2060 2064 -699
		mu 0 3 594 866 595
		f 3 -2062 2065 -2065
		mu 0 3 866 868 595
		f 3 2066 2067 -2064
		mu 0 3 869 870 868
		f 3 -2067 2068 2069
		mu 0 3 870 869 871
		f 3 -2066 2070 -703
		mu 0 3 595 868 596
		f 3 -2068 2071 -2071
		mu 0 3 868 870 596
		f 3 2072 2073 -2070
		mu 0 3 871 872 870
		f 3 -2073 2074 2075
		mu 0 3 872 871 873
		f 3 -2072 2076 -707
		mu 0 3 596 870 172
		f 3 -2074 2077 -2077
		mu 0 3 870 872 172
		f 3 2078 2079 -2076
		mu 0 3 873 874 872
		f 3 -2079 2080 2081
		mu 0 3 874 873 875
		f 3 -2078 2082 -711
		mu 0 3 172 872 598
		f 3 -2080 2083 -2083
		mu 0 3 872 874 598
		f 3 2084 2085 -2082
		mu 0 3 875 176 874
		f 3 -2085 2086 2087
		mu 0 3 176 875 876
		f 3 -2084 2088 -715
		mu 0 3 598 874 599
		f 3 -2086 2089 -2089
		mu 0 3 874 176 599
		f 3 2090 2091 -2088
		mu 0 3 876 877 176
		f 3 -2091 2092 2093
		mu 0 3 877 876 878
		f 3 -719 -2090 2094
		mu 0 3 600 599 176
		f 3 -2092 2095 -2095
		mu 0 3 176 877 600
		f 3 2096 2097 -2094
		mu 0 3 878 879 877
		f 3 -2097 2098 2099
		mu 0 3 879 878 880
		f 3 -2096 2100 -723
		mu 0 3 600 877 601
		f 3 -2098 2101 -2101
		mu 0 3 877 879 601
		f 3 2102 2103 -2100
		mu 0 3 880 881 879
		f 3 -2103 2104 2105
		mu 0 3 881 880 882
		f 3 -2102 2106 -727
		mu 0 3 601 879 602
		f 3 -2104 2107 -2107
		mu 0 3 879 881 602
		f 3 2108 2109 -2106
		mu 0 3 882 883 881
		f 3 -2109 2110 2111
		mu 0 3 883 882 884
		f 3 -2108 2112 -731
		mu 0 3 602 881 604
		f 3 -2110 2113 -2113
		mu 0 3 881 883 604
		f 3 2114 2115 -2112
		mu 0 3 884 885 883
		f 3 -2115 2116 2117
		mu 0 3 885 884 886
		f 3 -2114 2118 -735
		mu 0 3 604 883 605
		f 3 -2116 2119 -2119
		mu 0 3 883 885 605
		f 3 2120 2121 -2118
		mu 0 3 886 179 885
		f 3 -2121 2122 2123
		mu 0 3 179 886 366
		f 3 -2120 2124 -739
		mu 0 3 605 885 606
		f 3 -2122 2125 -2125
		mu 0 3 885 179 606
		f 3 2126 2127 -2124
		mu 0 3 366 887 179
		f 3 -2127 2128 2129
		mu 0 3 887 366 888
		f 3 -2126 2130 -743
		mu 0 3 606 179 607
		f 3 -2128 2131 -2131
		mu 0 3 179 887 607
		f 3 2132 2133 -2130
		mu 0 3 888 889 887
		f 3 -2133 2134 2135
		mu 0 3 889 888 890
		f 3 -2132 2136 -747
		mu 0 3 607 887 183
		f 3 -2134 2137 -2137
		mu 0 3 887 889 183
		f 3 2138 2139 2140
		mu 0 3 368 890 367
		f 3 -2139 2141 -2136
		mu 0 3 890 368 889
		f 3 -2138 2142 -751
		mu 0 3 183 889 609
		f 3 -2142 2143 -2143
		mu 0 3 889 368 609
		f 3 2144 2145 2146
		mu 0 3 891 367 369
		f 3 -2145 2147 -2141
		mu 0 3 367 891 368
		f 3 -2144 2148 -755
		mu 0 3 609 368 610
		f 3 -2148 2149 -2149
		mu 0 3 368 891 610
		f 3 2150 2151 2152
		mu 0 3 370 369 341
		f 3 -2151 2153 -2147
		mu 0 3 369 370 891
		f 3 2154 2155 -2154
		mu 0 3 370 186 891
		f 3 -2150 -2156 -759
		mu 0 3 610 891 186
		f 3 2156 -1578 -1570
		mu 0 3 339 341 338
		f 3 -2157 2157 -2153
		mu 0 3 341 339 370
		f 3 2158 2159 -2158
		mu 0 3 339 611 370
		f 3 -2160 -762 -2155
		mu 0 3 370 611 186
		f 3 2160 -1587 -1579
		mu 0 3 341 343 340
		f 3 -2161 -2152 2161
		mu 0 3 343 341 369
		f 3 2162 -2162 2163
		mu 0 3 371 343 369
		f 3 -2146 2164 -2164
		mu 0 3 369 367 371
		f 3 2165 -2163 2166
		mu 0 3 746 343 371
		f 3 -2166 -1595 -1588
		mu 0 3 343 746 342
		f 3 2167 -2140 2168
		mu 0 3 892 367 890
		f 3 -2168 2169 -2165
		mu 0 3 367 892 371
		f 3 2170 -2170 2171
		mu 0 3 893 371 892
		f 3 2172 -2167 -2171
		mu 0 3 893 746 371
		f 3 2173 -2173 2174
		mu 0 3 749 746 893
		f 3 -2174 -1604 -1596
		mu 0 3 746 749 745
		f 3 2175 2176 2177
		mu 0 3 894 892 895
		f 3 -2176 2178 -2172
		mu 0 3 892 894 893
		f 3 2179 -2179 2180
		mu 0 3 896 893 894
		f 3 2181 -2175 -2180
		mu 0 3 896 749 893
		f 3 2182 -2182 2183
		mu 0 3 751 749 896
		f 3 -2183 -1613 -1605
		mu 0 3 749 751 748
		f 3 2184 2185 2186
		mu 0 3 372 894 897
		f 3 -2185 2187 -2181
		mu 0 3 894 372 896
		f 3 2188 -2188 2189
		mu 0 3 898 896 372
		f 3 2190 -2184 -2189
		mu 0 3 898 751 896
		f 3 2191 -2191 2192
		mu 0 3 754 751 898
		f 3 -2192 -1622 -1614
		mu 0 3 751 754 750
		f 3 2193 2194 2195
		mu 0 3 899 372 900
		f 3 -2194 2196 -2190
		mu 0 3 372 899 898
		f 3 2197 -2197 2198
		mu 0 3 901 898 899
		f 3 -2198 2199 -2193
		mu 0 3 898 901 754
		f 3 2200 -2200 2201
		mu 0 3 756 754 901
		f 3 -2201 -1631 -1623
		mu 0 3 754 756 753
		f 3 2202 2203 2204
		mu 0 3 345 899 902
		f 3 -2203 2205 -2199
		mu 0 3 899 345 901
		f 3 2206 -2206 2207
		mu 0 3 903 901 345
		f 3 -2207 2208 -2202
		mu 0 3 901 903 756
		f 3 2209 -2209 2210
		mu 0 3 759 756 903
		f 3 -2210 -1640 -1632
		mu 0 3 756 759 77
		f 3 2211 2212 2213
		mu 0 3 346 345 904
		f 3 -2212 2214 -2208
		mu 0 3 345 346 903
		f 3 2215 -2215 2216
		mu 0 3 905 903 346
		f 3 -2216 2217 -2211
		mu 0 3 903 905 759
		f 3 2218 -2218 2219
		mu 0 3 762 759 905
		f 3 -2219 -1649 -1641
		mu 0 3 759 762 758
		f 3 2220 2221 2222
		mu 0 3 79 346 906
		f 3 -2221 2223 -2217
		mu 0 3 346 79 905
		f 3 2224 -2224 2225
		mu 0 3 907 905 79
		f 3 -2225 2226 -2220
		mu 0 3 905 907 762
		f 3 2227 -2227 2228
		mu 0 3 764 762 907
		f 3 -2228 -1660 -1650
		mu 0 3 762 764 761
		f 3 2229 2230 2231
		mu 0 3 908 79 909
		f 3 -2230 2232 -2226
		mu 0 3 79 908 907
		f 3 2233 -2233 2234
		mu 0 3 910 907 908
		f 3 -2234 2235 -2229
		mu 0 3 907 910 764
		f 3 -1669 2236 2237
		mu 0 3 766 765 910
		f 3 -2237 -1657 -2236
		mu 0 3 910 765 764
		f 3 2238 2239 2240
		mu 0 3 911 912 910
		f 3 -2241 -2235 2241
		mu 0 3 911 910 908
		f 3 2242 -2238 -2240
		mu 0 3 912 766 910
		f 3 -2243 2243 2244
		mu 0 3 766 912 913
		f 3 -1678 2245 2246
		mu 0 3 769 767 913
		f 3 -2246 -1666 -2245
		mu 0 3 913 767 766
		f 3 2247 2248 2249
		mu 0 3 914 915 913
		f 3 -2250 -2244 2250
		mu 0 3 914 913 912
		f 3 2251 -2247 -2249
		mu 0 3 915 769 913
		f 3 -2252 2252 2253
		mu 0 3 769 915 916
		f 3 -1685 2254 2255
		mu 0 3 772 770 916
		f 3 -2255 -1675 -2254
		mu 0 3 916 770 769
		f 3 2256 2257 2258
		mu 0 3 917 918 916
		f 3 -2259 -2253 2259
		mu 0 3 917 916 915
		f 3 2260 -2256 -2258
		mu 0 3 918 772 916
		f 3 -2261 2261 2262
		mu 0 3 772 918 81
		f 3 -1696 2263 2264
		mu 0 3 776 773 81
		f 3 -2264 -1686 -2263
		mu 0 3 81 773 772
		f 3 2265 2266 2267
		mu 0 3 919 920 81
		f 3 -2268 -2262 2268
		mu 0 3 919 81 918
		f 3 2269 -2265 -2267
		mu 0 3 920 776 81
		f 3 -2270 2270 2271
		mu 0 3 776 920 921
		f 3 -1705 2272 2273
		mu 0 3 779 775 921
		f 3 -2273 -1695 -2272
		mu 0 3 921 775 776
		f 3 2274 2275 2276
		mu 0 3 922 923 921
		f 3 -2277 -2271 2277
		mu 0 3 922 921 920
		f 3 2278 -2274 -2276
		mu 0 3 923 779 921
		f 3 -2279 2279 2280
		mu 0 3 779 923 924
		f 3 -1714 2281 2282
		mu 0 3 781 778 924
		f 3 -2282 -1704 -2281
		mu 0 3 924 778 779
		f 3 2283 2284 2285
		mu 0 3 925 926 924
		f 3 -2286 -2280 2286
		mu 0 3 925 924 923
		f 3 2287 2288 -1720
		mu 0 3 781 926 347
		f 3 -2288 -2283 -2285
		mu 0 3 926 781 924
		f 3 2289 2290 2291
		mu 0 3 375 927 926
		f 3 -2292 -2284 2292
		mu 0 3 375 926 925
		f 3 2293 2294 -1726
		mu 0 3 347 927 784
		f 3 -2294 -2289 -2291
		mu 0 3 927 347 926
		f 3 2295 2296 2297
		mu 0 3 928 929 927
		f 3 -2298 -2290 2298
		mu 0 3 928 927 375
		f 3 2299 2300 -1732
		mu 0 3 784 929 785
		f 3 -2300 -2295 -2297
		mu 0 3 929 784 927
		f 3 2301 2302 2303
		mu 0 3 930 931 929
		f 3 -2304 -2296 2304
		mu 0 3 930 929 928
		f 3 2305 2306 -1738
		mu 0 3 785 931 786
		f 3 -2306 -2301 -2303
		mu 0 3 931 785 929
		f 3 2307 2308 2309
		mu 0 3 932 933 931
		f 3 -2310 -2302 2310
		mu 0 3 932 931 930
		f 3 2311 -2307 -2309
		mu 0 3 933 786 931
		f 3 -2312 2312 -1744
		mu 0 3 786 933 788
		f 3 2313 2314 2315
		mu 0 3 934 935 933
		f 3 -2316 -2308 2316
		mu 0 3 934 933 932
		f 3 2317 -2313 -2315
		mu 0 3 935 788 933
		f 3 -2318 2318 -1750
		mu 0 3 788 935 348
		f 3 2319 2320 2321
		mu 0 3 936 937 935
		f 3 -2322 -2314 2322
		mu 0 3 936 935 934
		f 3 2323 -2319 -2321
		mu 0 3 937 348 935
		f 3 -2324 2324 -1756
		mu 0 3 348 937 791
		f 3 2325 2326 2327
		mu 0 3 938 939 937
		f 3 -2328 -2320 2328
		mu 0 3 938 937 936
		f 3 2329 -2325 -2327
		mu 0 3 939 791 937
		f 3 -2330 2330 -1762
		mu 0 3 791 939 793
		f 3 2331 2332 2333
		mu 0 3 940 941 939
		f 3 -2334 -2326 2334
		mu 0 3 940 939 938
		f 3 2335 -2331 -2333
		mu 0 3 941 793 939
		f 3 -2336 2336 -1768
		mu 0 3 793 941 794
		f 3 2337 2338 2339
		mu 0 3 942 800 941
		f 3 -2340 -2332 2340
		mu 0 3 942 941 940
		f 3 2341 -2337 -2339
		mu 0 3 800 794 941
		f 3 -2342 -1784 -1774
		mu 0 3 794 800 796
		f 3 2342 2343 2344
		mu 0 3 943 940 944
		f 3 -2343 2345 -2341
		mu 0 3 940 943 942
		f 3 2346 2347 2348
		mu 0 3 945 946 942
		f 3 -2349 -2346 2349
		mu 0 3 945 942 943
		f 3 2350 -2338 -2348
		mu 0 3 946 800 942
		f 3 -2351 2351 -1785
		mu 0 3 800 946 349
		f 3 2352 2353 2354
		mu 0 3 947 948 946
		f 3 -2355 -2347 2355
		mu 0 3 947 946 945
		f 3 2356 -2352 -2354
		mu 0 3 948 349 946
		f 3 -2357 2357 -1790
		mu 0 3 349 948 801
		f 3 2358 2359 2360
		mu 0 3 949 377 948
		f 3 -2361 -2353 2361
		mu 0 3 949 948 947
		f 3 2362 -2358 -2360
		mu 0 3 377 801 948
		f 3 -2363 2363 -1797
		mu 0 3 801 377 802
		f 3 2364 2365 2366
		mu 0 3 950 951 377
		f 3 -2367 -2359 2367
		mu 0 3 950 377 949
		f 3 2368 -2364 -2366
		mu 0 3 951 802 377
		f 3 -2369 2369 -1803
		mu 0 3 802 951 804
		f 3 2370 2371 2372
		mu 0 3 952 953 951
		f 3 -2373 -2365 2373
		mu 0 3 952 951 950
		f 3 2374 -2370 -2372
		mu 0 3 953 804 951
		f 3 -2375 2375 -1809
		mu 0 3 804 953 806
		f 3 2376 2377 2378
		mu 0 3 954 955 953
		f 3 -2379 -2371 2379
		mu 0 3 954 953 952
		f 3 2380 -2376 -2378
		mu 0 3 955 806 953
		f 3 -2381 2381 -1815
		mu 0 3 806 955 808
		f 3 2382 2383 2384
		mu 0 3 823 128 955
		f 3 -2385 -2377 2385
		mu 0 3 823 955 954
		f 3 2386 -2382 -2384
		mu 0 3 128 808 955
		f 3 -2387 2387 -1821
		mu 0 3 808 128 810
		f 3 -1870 2388 2389
		mu 0 3 821 820 128
		f 3 -2390 -2383 -1877
		mu 0 3 821 128 823
		f 3 2390 -2388 -2389
		mu 0 3 820 810 128
		f 3 -2391 2391 -1827
		mu 0 3 810 820 351
		f 3 2392 2393 2394
		mu 0 3 956 952 957
		f 3 -2393 2395 -2380
		mu 0 3 952 956 954
		f 3 -1879 -2386 2396
		mu 0 3 824 823 954
		f 3 -2397 -2396 2397
		mu 0 3 824 954 956
		f 3 2398 2399 2400
		mu 0 3 958 957 959
		f 3 -2399 2401 -2395
		mu 0 3 957 958 956
		f 3 -1882 -2398 2402
		mu 0 3 826 824 956
		f 3 -2403 -2402 2403
		mu 0 3 826 956 958
		f 3 2404 2405 2406
		mu 0 3 960 959 354
		f 3 -2405 2407 -2401
		mu 0 3 959 960 958
		f 3 -1888 -2404 2408
		mu 0 3 827 826 958
		f 3 -2409 -2408 2409
		mu 0 3 827 958 960
		f 3 2410 2411 2412
		mu 0 3 961 354 962
		f 3 -2411 2413 -2407
		mu 0 3 354 961 960
		f 3 -1894 -2410 2414
		mu 0 3 829 827 960
		f 3 -2415 -2414 2415
		mu 0 3 829 960 961
		f 3 2416 2417 2418
		mu 0 3 963 962 964
		f 3 -2417 2419 -2413
		mu 0 3 962 963 961
		f 3 -1900 -2416 2420
		mu 0 3 831 829 961
		f 3 -2421 -2420 2421
		mu 0 3 831 961 963
		f 3 2422 2423 2424
		mu 0 3 965 964 379
		f 3 -2423 2425 -2419
		mu 0 3 964 965 963;
	setAttr ".fc[1500:1999]"
		f 3 -1906 -2422 2426
		mu 0 3 833 831 963
		f 3 -2427 -2426 2427
		mu 0 3 833 963 965
		f 3 2428 2429 2430
		mu 0 3 135 379 966
		f 3 -2429 2431 -2425
		mu 0 3 379 135 965
		f 3 -1920 -2428 2432
		mu 0 3 835 833 965
		f 3 -2433 -2432 2433
		mu 0 3 835 965 135
		f 3 2434 2435 2436
		mu 0 3 967 966 968
		f 3 -2435 2437 -2431
		mu 0 3 966 967 135
		f 3 -1923 -2434 2438
		mu 0 3 837 835 135
		f 3 -2439 -2438 2439
		mu 0 3 837 135 967
		f 3 2440 2441 2442
		mu 0 3 355 968 380
		f 3 -2441 2443 -2437
		mu 0 3 968 355 967
		f 3 -1929 -2440 2444
		mu 0 3 838 837 967
		f 3 -2445 -2444 2445
		mu 0 3 838 967 355
		f 3 2446 2447 2448
		mu 0 3 969 380 970
		f 3 -2447 2449 -2443
		mu 0 3 380 969 355
		f 3 -1935 -2446 2450
		mu 0 3 840 838 355
		f 3 -2451 -2450 2451
		mu 0 3 840 355 969
		f 3 2452 2453 -1968
		mu 0 3 844 970 357
		f 3 -2453 2454 -2449
		mu 0 3 970 844 969
		f 3 -1941 -2452 2455
		mu 0 3 356 840 969
		f 3 -2456 -2455 -1962
		mu 0 3 356 969 844
		f 3 2456 2457 -2448
		mu 0 3 380 971 970
		f 3 -2458 2458 2459
		mu 0 3 970 971 972
		f 3 2460 2461 -1974
		mu 0 3 357 972 846
		f 3 -2461 -2454 -2460
		mu 0 3 972 357 970
		f 3 2462 2463 -2459
		mu 0 3 971 973 972
		f 3 -2464 2464 2465
		mu 0 3 972 973 974
		f 3 2466 2467 -1980
		mu 0 3 846 974 848
		f 3 -2467 -2462 -2466
		mu 0 3 974 846 972
		f 3 2468 2469 -2465
		mu 0 3 973 975 974
		f 3 -2470 2470 2471
		mu 0 3 974 975 976
		f 3 2472 2473 -1986
		mu 0 3 848 976 850
		f 3 -2473 -2468 -2472
		mu 0 3 976 848 974
		f 3 2474 2475 -2471
		mu 0 3 975 977 976
		f 3 -2476 2476 2477
		mu 0 3 976 977 381
		f 3 2478 2479 -1992
		mu 0 3 850 381 852
		f 3 -2479 -2474 -2478
		mu 0 3 381 850 976
		f 3 2480 2481 -2477
		mu 0 3 977 382 381
		f 3 -2482 2482 2483
		mu 0 3 381 382 978
		f 3 2484 2485 -1998
		mu 0 3 852 978 358
		f 3 -2485 -2480 -2484
		mu 0 3 978 852 381
		f 3 2486 2487 -2483
		mu 0 3 382 979 978
		f 3 -2487 2488 2489
		mu 0 3 979 382 980
		f 3 -2486 2490 -2006
		mu 0 3 358 978 854
		f 3 -2488 2491 -2491
		mu 0 3 978 979 854
		f 3 2492 2493 -2490
		mu 0 3 980 383 979
		f 3 -2493 2494 2495
		mu 0 3 383 980 981
		f 3 -2492 2496 -2012
		mu 0 3 854 979 360
		f 3 -2494 2497 -2497
		mu 0 3 979 383 360
		f 3 2498 2499 -2496
		mu 0 3 981 982 383
		f 3 -2499 2500 2501
		mu 0 3 982 981 983
		f 3 -2498 2502 -2018
		mu 0 3 360 383 856
		f 3 -2500 2503 -2503
		mu 0 3 383 982 856
		f 3 2504 2505 -2502
		mu 0 3 983 984 982
		f 3 -2505 2506 2507
		mu 0 3 984 983 985
		f 3 -2504 2508 -2024
		mu 0 3 856 982 858
		f 3 -2506 2509 -2509
		mu 0 3 982 984 858
		f 3 2510 2511 -2508
		mu 0 3 985 986 984
		f 3 -2511 2512 2513
		mu 0 3 986 985 987
		f 3 -2510 2514 -2030
		mu 0 3 858 984 859
		f 3 -2512 2515 -2515
		mu 0 3 984 986 859
		f 3 2516 2517 -2514
		mu 0 3 987 384 986
		f 3 -2517 2518 2519
		mu 0 3 384 987 988
		f 3 -2516 2520 -2036
		mu 0 3 859 986 861
		f 3 -2518 2521 -2521
		mu 0 3 986 384 861
		f 3 2522 2523 -2520
		mu 0 3 988 989 384
		f 3 -2523 2524 2525
		mu 0 3 989 988 990
		f 3 -2522 2526 -2042
		mu 0 3 861 384 863
		f 3 -2524 2527 -2527
		mu 0 3 384 989 863
		f 3 2528 2529 -2526
		mu 0 3 990 362 989
		f 3 -2529 2530 2531
		mu 0 3 362 990 991
		f 3 -2528 2532 2533
		mu 0 3 863 989 992
		f 3 -2530 2534 -2533
		mu 0 3 989 362 992
		f 3 2535 2536 -2535
		mu 0 3 362 993 992
		f 3 -2536 2537 2538
		mu 0 3 993 362 994
		f 3 2539 2540 -2057
		mu 0 3 865 992 867
		f 3 -2537 2541 -2541
		mu 0 3 992 993 867
		f 3 2542 -2049 -2043
		mu 0 3 863 865 862
		f 3 -2543 -2534 -2540
		mu 0 3 865 863 992
		f 3 2543 2544 -2539
		mu 0 3 994 995 993
		f 3 -2544 2545 2546
		mu 0 3 995 994 996
		f 3 -2542 2547 -2063
		mu 0 3 867 993 869
		f 3 -2545 2548 -2548
		mu 0 3 993 995 869
		f 3 2549 2550 -2547
		mu 0 3 996 997 995
		f 3 -2550 2551 2552
		mu 0 3 997 996 998
		f 3 -2549 2553 -2069
		mu 0 3 869 995 871
		f 3 -2551 2554 -2554
		mu 0 3 995 997 871
		f 3 2555 2556 -2553
		mu 0 3 998 385 997
		f 3 -2556 2557 2558
		mu 0 3 385 998 999
		f 3 -2555 2559 -2075
		mu 0 3 871 997 873
		f 3 -2557 2560 -2560
		mu 0 3 997 385 873
		f 3 2561 2562 -2559
		mu 0 3 999 1000 385
		f 3 -2562 2563 2564
		mu 0 3 1000 999 1001
		f 3 -2561 2565 -2081
		mu 0 3 873 385 875
		f 3 -2563 2566 -2566
		mu 0 3 385 1000 875
		f 3 2567 2568 -2565
		mu 0 3 1001 1002 1000
		f 3 -2568 2569 2570
		mu 0 3 1002 1001 1003
		f 3 -2087 -2567 2571
		mu 0 3 876 875 1000
		f 3 -2569 2572 -2572
		mu 0 3 1000 1002 876
		f 3 2573 2574 -2571
		mu 0 3 1003 1004 1002
		f 3 -2574 2575 2576
		mu 0 3 1004 1003 363
		f 3 -2093 -2573 2577
		mu 0 3 878 876 1002
		f 3 -2575 2578 -2578
		mu 0 3 1002 1004 878
		f 3 2579 2580 -2577
		mu 0 3 363 1005 1004
		f 3 -2580 2581 2582
		mu 0 3 1005 363 1006
		f 3 -2099 -2579 2583
		mu 0 3 880 878 1004
		f 3 -2581 2584 -2584
		mu 0 3 1004 1005 880
		f 3 2585 2586 -2583
		mu 0 3 1006 365 1005
		f 3 -2586 2587 2588
		mu 0 3 365 1006 1007
		f 3 -2105 -2585 2589
		mu 0 3 882 880 1005
		f 3 -2587 2590 -2590
		mu 0 3 1005 365 882
		f 3 2591 2592 -2589
		mu 0 3 1007 1008 365
		f 3 -2592 2593 2594
		mu 0 3 1008 1007 1009
		f 3 -2111 -2591 2595
		mu 0 3 884 882 365
		f 3 -2593 2596 -2596
		mu 0 3 365 1008 884
		f 3 2597 2598 -2595
		mu 0 3 1009 1010 1008
		f 3 -2598 2599 2600
		mu 0 3 1010 1009 1011
		f 3 -2117 -2597 2601
		mu 0 3 886 884 1008
		f 3 -2599 2602 -2602
		mu 0 3 1008 1010 886
		f 3 2603 2604 -2601
		mu 0 3 1011 1012 1010
		f 3 -2604 2605 2606
		mu 0 3 1012 1011 897
		f 3 -2603 2607 -2123
		mu 0 3 886 1010 366
		f 3 -2605 2608 -2608
		mu 0 3 1010 1012 366
		f 3 2609 2610 -2607
		mu 0 3 897 895 1012
		f 3 -2610 -2186 -2178
		mu 0 3 895 897 894
		f 3 -2129 -2609 2611
		mu 0 3 888 366 1012
		f 3 -2611 2612 -2612
		mu 0 3 1012 895 888
		f 3 2613 -2606 2614
		mu 0 3 900 897 1011
		f 3 -2614 -2195 -2187
		mu 0 3 897 900 372
		f 3 2615 -2600 2616
		mu 0 3 1013 1011 1009
		f 3 2617 -2615 -2616
		mu 0 3 1013 900 1011
		f 3 2618 -2618 2619
		mu 0 3 902 900 1013
		f 3 -2619 -2204 -2196
		mu 0 3 900 902 899
		f 3 2620 -2594 2621
		mu 0 3 373 1009 1007
		f 3 -2621 2622 -2617
		mu 0 3 1009 373 1013
		f 3 2623 -2623 2624
		mu 0 3 1014 1013 373
		f 3 2625 -2620 -2624
		mu 0 3 1014 902 1013
		f 3 2626 -2626 2627
		mu 0 3 904 902 1014
		f 3 -2627 -2213 -2205
		mu 0 3 902 904 345
		f 3 2628 2629 2630
		mu 0 3 1015 373 1016
		f 3 -2629 2631 -2625
		mu 0 3 373 1015 1014
		f 3 2632 -2632 2633
		mu 0 3 1017 1014 1015
		f 3 2634 -2628 -2633
		mu 0 3 1017 904 1014
		f 3 2635 -2635 2636
		mu 0 3 906 904 1017
		f 3 -2636 -2222 -2214
		mu 0 3 904 906 346
		f 3 2637 2638 2639
		mu 0 3 1018 1015 386
		f 3 -2638 2640 -2634
		mu 0 3 1015 1018 1017
		f 3 2641 -2641 2642
		mu 0 3 1019 1017 1018
		f 3 -2642 2643 -2637
		mu 0 3 1017 1019 906
		f 3 2644 -2644 2645
		mu 0 3 909 906 1019
		f 3 -2645 -2231 -2223
		mu 0 3 906 909 79
		f 3 2646 2647 2648
		mu 0 3 1020 1018 1021
		f 3 -2647 2649 -2643
		mu 0 3 1018 1020 1019
		f 3 2650 -2650 2651
		mu 0 3 1022 1019 1020
		f 3 -2651 2652 -2646
		mu 0 3 1019 1022 909
		f 3 2653 2654 -2242
		mu 0 3 908 1022 911
		f 3 -2654 -2232 -2653
		mu 0 3 1022 908 909
		f 3 2655 2656 2657
		mu 0 3 374 1020 1023
		f 3 -2656 2658 -2652
		mu 0 3 1020 374 1022
		f 3 2659 -2655 -2659
		mu 0 3 374 911 1022
		f 3 -2660 2660 2661
		mu 0 3 911 374 1024
		f 3 -2251 2662 2663
		mu 0 3 914 912 1024
		f 3 -2663 -2239 -2662
		mu 0 3 1024 912 911
		f 3 2664 2665 2666
		mu 0 3 1025 1026 1024
		f 3 -2667 -2661 2667
		mu 0 3 1025 1024 374
		f 3 2668 -2664 -2666
		mu 0 3 1026 914 1024
		f 3 -2669 2669 2670
		mu 0 3 914 1026 1027
		f 3 -2260 2671 2672
		mu 0 3 917 915 1027
		f 3 -2672 -2248 -2671
		mu 0 3 1027 915 914
		f 3 2673 2674 2675
		mu 0 3 1028 1029 1027
		f 3 -2676 -2670 2676
		mu 0 3 1028 1027 1026
		f 3 2677 -2673 -2675
		mu 0 3 1029 917 1027
		f 3 -2678 2678 2679
		mu 0 3 917 1029 1030
		f 3 -2269 2680 2681
		mu 0 3 919 918 1030
		f 3 -2681 -2257 -2680
		mu 0 3 1030 918 917
		f 3 2682 2683 2684
		mu 0 3 1031 1032 1030
		f 3 -2685 -2679 2685
		mu 0 3 1031 1030 1029
		f 3 2686 -2682 -2684
		mu 0 3 1032 919 1030
		f 3 -2687 2687 2688
		mu 0 3 919 1032 1033
		f 3 -2278 2689 2690
		mu 0 3 922 920 1033
		f 3 -2690 -2266 -2689
		mu 0 3 1033 920 919
		f 3 2691 2692 2693
		mu 0 3 1034 1035 1033
		f 3 -2694 -2688 2694
		mu 0 3 1034 1033 1032
		f 3 2695 -2691 -2693
		mu 0 3 1035 922 1033
		f 3 -2696 2696 2697
		mu 0 3 922 1035 1036
		f 3 -2287 2698 2699
		mu 0 3 925 923 1036
		f 3 -2699 -2275 -2698
		mu 0 3 1036 923 922
		f 3 2700 2701 2702
		mu 0 3 1037 1038 1036
		f 3 -2703 -2697 2703
		mu 0 3 1037 1036 1035
		f 3 2704 -2700 -2702
		mu 0 3 1038 925 1036
		f 3 -2705 2705 -2293
		mu 0 3 925 1038 375
		f 3 2706 2707 2708
		mu 0 3 388 1039 1038
		f 3 -2709 -2701 2709
		mu 0 3 388 1038 1037
		f 3 2710 -2706 -2708
		mu 0 3 1039 375 1038
		f 3 -2711 2711 -2299
		mu 0 3 375 1039 928
		f 3 2712 2713 2714
		mu 0 3 1040 1041 1039
		f 3 -2715 -2707 2715
		mu 0 3 1040 1039 388
		f 3 2716 -2712 -2714
		mu 0 3 1041 928 1039
		f 3 -2717 2717 -2305
		mu 0 3 928 1041 930
		f 3 2718 2719 2720
		mu 0 3 390 1042 1041
		f 3 -2721 -2713 2721
		mu 0 3 390 1041 1040
		f 3 2722 -2718 -2720
		mu 0 3 1042 930 1041
		f 3 -2723 2723 -2311
		mu 0 3 930 1042 932
		f 3 2724 2725 2726
		mu 0 3 1043 376 1042
		f 3 -2727 -2719 2727
		mu 0 3 1043 1042 390
		f 3 2728 -2724 -2726
		mu 0 3 376 932 1042
		f 3 -2729 2729 -2317
		mu 0 3 932 376 934
		f 3 2730 2731 2732
		mu 0 3 1044 1045 376
		f 3 -2733 -2725 2733
		mu 0 3 1044 376 1043
		f 3 2734 -2730 -2732
		mu 0 3 1045 934 376
		f 3 -2735 2735 -2323
		mu 0 3 934 1045 936
		f 3 2736 2737 2738
		mu 0 3 391 1046 1045
		f 3 -2739 -2731 2739
		mu 0 3 391 1045 1044
		f 3 2740 -2736 -2738
		mu 0 3 1046 936 1045
		f 3 -2741 2741 -2329
		mu 0 3 936 1046 938
		f 3 2742 2743 2744
		mu 0 3 1047 944 1046
		f 3 -2745 -2737 2745
		mu 0 3 1047 1046 391
		f 3 2746 -2742 -2744
		mu 0 3 944 938 1046
		f 3 -2747 -2344 -2335
		mu 0 3 938 944 940
		f 3 2747 2748 2749
		mu 0 3 1048 391 1049
		f 3 -2748 2750 -2746
		mu 0 3 391 1048 1047
		f 3 2751 2752 2753
		mu 0 3 1050 1051 1047
		f 3 -2754 -2751 2754
		mu 0 3 1050 1047 1048
		f 3 2755 -2743 -2753
		mu 0 3 1051 944 1047
		f 3 -2756 2756 -2345
		mu 0 3 944 1051 943
		f 3 2757 2758 2759
		mu 0 3 1052 1053 1051
		f 3 -2760 -2752 2760
		mu 0 3 1052 1051 1050
		f 3 2761 -2757 -2759
		mu 0 3 1053 943 1051
		f 3 -2762 2762 -2350
		mu 0 3 943 1053 945
		f 3 2763 2764 2765
		mu 0 3 1054 1055 1053
		f 3 -2766 -2758 2766
		mu 0 3 1054 1053 1052
		f 3 2767 -2763 -2765
		mu 0 3 1055 945 1053
		f 3 -2768 2768 -2356
		mu 0 3 945 1055 947
		f 3 2769 2770 2771
		mu 0 3 1056 1057 1055
		f 3 -2772 -2764 2772
		mu 0 3 1056 1055 1054
		f 3 2773 -2769 -2771
		mu 0 3 1057 947 1055
		f 3 -2774 2774 -2362
		mu 0 3 947 1057 949
		f 3 2775 2776 2777
		mu 0 3 1058 378 1057
		f 3 -2778 -2770 2778
		mu 0 3 1058 1057 1056
		f 3 2779 -2775 -2777
		mu 0 3 378 949 1057
		f 3 -2780 2780 -2368
		mu 0 3 949 378 950
		f 3 -2400 2781 2782
		mu 0 3 959 957 378
		f 3 -2783 -2776 2783
		mu 0 3 959 378 1058
		f 3 2784 -2781 -2782
		mu 0 3 957 950 378
		f 3 -2785 -2394 -2374
		mu 0 3 950 957 952
		f 3 2785 2786 2787
		mu 0 3 1059 1056 1060
		f 3 -2786 2788 -2779
		mu 0 3 1056 1059 1058
		f 3 -2406 -2784 2789
		mu 0 3 354 959 1058
		f 3 -2790 -2789 2790
		mu 0 3 354 1058 1059
		f 3 2791 2792 2793
		mu 0 3 1061 1060 1062
		f 3 -2792 2794 -2788
		mu 0 3 1060 1061 1059
		f 3 -2412 -2791 2795
		mu 0 3 962 354 1059
		f 3 -2796 -2795 2796
		mu 0 3 962 1059 1061
		f 3 2797 2798 2799
		mu 0 3 1063 1062 1064
		f 3 -2798 2800 -2794
		mu 0 3 1062 1063 1061
		f 3 -2418 -2797 2801
		mu 0 3 964 962 1061
		f 3 -2802 -2801 2802
		mu 0 3 964 1061 1063
		f 3 2803 2804 2805
		mu 0 3 393 1064 1065
		f 3 -2804 2806 -2800
		mu 0 3 1064 393 1063
		f 3 -2424 -2803 2807
		mu 0 3 379 964 1063
		f 3 -2808 -2807 2808
		mu 0 3 379 1063 393
		f 3 2809 2810 2811
		mu 0 3 1066 1065 1067
		f 3 -2810 2812 -2806
		mu 0 3 1065 1066 393
		f 3 -2430 -2809 2813
		mu 0 3 966 379 393
		f 3 -2814 -2813 2814
		mu 0 3 966 393 1066
		f 3 2815 2816 2817
		mu 0 3 1068 1067 1069
		f 3 -2816 2818 -2812
		mu 0 3 1067 1068 1066
		f 3 -2436 -2815 2819
		mu 0 3 968 966 1066
		f 3 -2820 -2819 2820
		mu 0 3 968 1066 1068
		f 3 2821 2822 -2463
		mu 0 3 971 1069 973
		f 3 -2822 2823 -2818
		mu 0 3 1069 971 1068
		f 3 -2442 -2821 2824
		mu 0 3 380 968 1068
		f 3 -2825 -2824 -2457
		mu 0 3 380 1068 971
		f 3 2825 2826 -2817
		mu 0 3 1067 1070 1069
		f 3 -2827 2827 2828
		mu 0 3 1069 1070 1071
		f 3 2829 2830 -2469
		mu 0 3 973 1071 975
		f 3 -2830 -2823 -2829
		mu 0 3 1071 973 1069
		f 3 2831 2832 -2828
		mu 0 3 1070 1072 1071
		f 3 -2833 2833 2834
		mu 0 3 1071 1072 1073
		f 3 2835 2836 -2475
		mu 0 3 975 1073 977
		f 3 -2836 -2831 -2835
		mu 0 3 1073 975 1071
		f 3 2837 2838 -2834
		mu 0 3 1072 394 1073
		f 3 -2839 2839 2840
		mu 0 3 1073 394 1074
		f 3 2841 2842 -2481
		mu 0 3 977 1074 382
		f 3 -2842 -2837 -2841
		mu 0 3 1074 977 1073
		f 3 2843 2844 -2840
		mu 0 3 394 1075 1074
		f 3 -2845 2845 2846
		mu 0 3 1074 1075 395
		f 3 2847 2848 -2489
		mu 0 3 382 395 980
		f 3 -2848 -2843 -2847
		mu 0 3 395 382 1074
		f 3 2849 2850 -2846
		mu 0 3 1075 1076 395
		f 3 -2850 2851 2852
		mu 0 3 1076 1075 396
		f 3 -2849 2853 -2495
		mu 0 3 980 395 981
		f 3 -2851 2854 -2854
		mu 0 3 395 1076 981
		f 3 2855 2856 -2853
		mu 0 3 396 1077 1076
		f 3 -2856 2857 2858
		mu 0 3 1077 396 1078
		f 3 -2855 2859 -2501
		mu 0 3 981 1076 983
		f 3 -2857 2860 -2860
		mu 0 3 1076 1077 983
		f 3 2861 2862 -2859
		mu 0 3 1078 1079 1077
		f 3 -2862 2863 2864
		mu 0 3 1079 1078 1080
		f 3 -2861 2865 -2507
		mu 0 3 983 1077 985
		f 3 -2863 2866 -2866
		mu 0 3 1077 1079 985
		f 3 2867 2868 -2865
		mu 0 3 1080 1081 1079
		f 3 -2868 2869 2870
		mu 0 3 1081 1080 1082
		f 3 -2867 2871 -2513
		mu 0 3 985 1079 987
		f 3 -2869 2872 -2872
		mu 0 3 1079 1081 987
		f 3 2873 2874 -2871
		mu 0 3 1082 397 1081
		f 3 -2874 2875 2876
		mu 0 3 397 1082 1083
		f 3 -2873 2877 -2519
		mu 0 3 987 1081 988
		f 3 -2875 2878 -2878
		mu 0 3 1081 397 988
		f 3 2879 2880 -2877
		mu 0 3 1083 1084 397
		f 3 -2880 2881 2882
		mu 0 3 1084 1083 1085
		f 3 -2879 2883 -2525
		mu 0 3 988 397 990
		f 3 -2881 2884 -2884
		mu 0 3 397 1084 990
		f 3 2885 2886 -2883
		mu 0 3 1085 1086 1084
		f 3 -2886 2887 2888
		mu 0 3 1086 1085 1087
		f 3 -2885 2889 -2531
		mu 0 3 990 1084 991
		f 3 -2887 2890 -2890
		mu 0 3 1084 1086 991
		f 3 2891 2892 -2889
		mu 0 3 1087 1088 1086
		f 3 -2892 2893 2894
		mu 0 3 1088 1087 1089
		f 3 -2891 2895 2896
		mu 0 3 991 1086 1090
		f 3 -2893 2897 -2896
		mu 0 3 1086 1088 1090
		f 3 2898 2899 -2898
		mu 0 3 1088 1091 1090
		f 3 -2899 2900 2901
		mu 0 3 1091 1088 1092
		f 3 2902 2903 -2546
		mu 0 3 994 1090 996
		f 3 -2900 2904 -2904
		mu 0 3 1090 1091 996
		f 3 2905 -2538 -2532
		mu 0 3 991 994 362
		f 3 -2906 -2897 -2903
		mu 0 3 994 991 1090
		f 3 2906 2907 -2902
		mu 0 3 1092 1093 1091
		f 3 -2907 2908 2909
		mu 0 3 1093 1092 1094
		f 3 -2905 2910 -2552
		mu 0 3 996 1091 998
		f 3 -2908 2911 -2911
		mu 0 3 1091 1093 998
		f 3 2912 2913 -2910
		mu 0 3 1094 1095 1093
		f 3 -2913 2914 2915
		mu 0 3 1095 1094 1096
		f 3 -2912 2916 -2558
		mu 0 3 998 1093 999
		f 3 -2914 2917 -2917
		mu 0 3 1093 1095 999
		f 3 2918 2919 -2916
		mu 0 3 1096 1097 1095
		f 3 -2919 2920 2921
		mu 0 3 1097 1096 1098
		f 3 -2918 2922 -2564
		mu 0 3 999 1095 1001
		f 3 -2920 2923 -2923
		mu 0 3 1095 1097 1001
		f 3 2924 2925 -2922
		mu 0 3 1098 1099 1097
		f 3 -2925 2926 2927
		mu 0 3 1099 1098 1100
		f 3 -2924 2928 -2570
		mu 0 3 1001 1097 1003
		f 3 -2926 2929 -2929
		mu 0 3 1097 1099 1003
		f 3 2930 2931 -2928
		mu 0 3 1100 1101 1099
		f 3 -2931 2932 2933
		mu 0 3 1101 1100 386
		f 3 -2576 -2930 2934
		mu 0 3 363 1003 1099
		f 3 -2932 2935 -2935
		mu 0 3 1099 1101 363
		f 3 2936 2937 -2934
		mu 0 3 386 1016 1101
		f 3 -2937 -2639 -2631
		mu 0 3 1016 386 1015
		f 3 -2582 -2936 2938
		mu 0 3 1006 363 1101
		f 3 -2938 2939 -2939
		mu 0 3 1101 1016 1006
		f 3 2940 -2933 2941
		mu 0 3 1021 386 1100
		f 3 -2941 -2648 -2640
		mu 0 3 386 1021 1018
		f 3 2942 -2927 2943
		mu 0 3 1102 1100 1098
		f 3 -2943 2944 -2942
		mu 0 3 1100 1102 1021
		f 3 2945 -2945 2946
		mu 0 3 1023 1021 1102
		f 3 -2946 -2657 -2649
		mu 0 3 1021 1023 1020
		f 3 2947 -2921 2948
		mu 0 3 387 1098 1096
		f 3 -2948 2949 -2944
		mu 0 3 1098 387 1102
		f 3 2950 -2950 2951
		mu 0 3 1103 1102 387
		f 3 -2951 2952 -2947
		mu 0 3 1102 1103 1023
		f 3 2953 -2953 2954
		mu 0 3 1025 1023 1103
		f 3 -2954 -2668 -2658
		mu 0 3 1023 1025 374
		f 3 2955 2956 2957
		mu 0 3 1104 387 1105
		f 3 -2956 2958 -2952
		mu 0 3 387 1104 1103
		f 3 2959 -2959 2960
		mu 0 3 1106 1103 1104
		f 3 -2960 2961 -2955
		mu 0 3 1103 1106 1025
		f 3 2962 2963 -2677
		mu 0 3 1026 1106 1028
		f 3 -2963 -2665 -2962
		mu 0 3 1106 1026 1025
		f 3 2964 2965 2966
		mu 0 3 1107 1104 1108
		f 3 -2965 2967 -2961
		mu 0 3 1104 1107 1106
		f 3 2968 -2968 2969
		mu 0 3 1109 1106 1107
		f 3 -2969 2970 -2964
		mu 0 3 1106 1109 1028
		f 3 -2686 2971 2972
		mu 0 3 1031 1029 1109
		f 3 -2972 -2674 -2971
		mu 0 3 1109 1029 1028
		f 3 2973 2974 2975
		mu 0 3 1110 1107 1111
		f 3 -2974 2976 -2970
		mu 0 3 1107 1110 1109
		f 3 2977 -2973 -2977
		mu 0 3 1110 1031 1109
		f 3 -2978 2978 2979
		mu 0 3 1031 1110 1112
		f 3 -2695 2980 2981
		mu 0 3 1034 1032 1112
		f 3 -2981 -2683 -2980
		mu 0 3 1112 1032 1031
		f 3 2982 2983 2984
		mu 0 3 389 1113 1112
		f 3 -2985 -2979 2985
		mu 0 3 389 1112 1110
		f 3 2986 -2982 -2984
		mu 0 3 1113 1034 1112
		f 3 -2987 2987 2988
		mu 0 3 1034 1113 1114
		f 3 -2704 2989 2990
		mu 0 3 1037 1035 1114
		f 3 -2990 -2692 -2989
		mu 0 3 1114 1035 1034
		f 3 2991 2992 2993
		mu 0 3 1115 1116 1114
		f 3 -2994 -2988 2994
		mu 0 3 1115 1114 1113
		f 3 2995 -2991 -2993
		mu 0 3 1116 1037 1114
		f 3 -2996 2996 -2710
		mu 0 3 1037 1116 388
		f 3 2997 2998 2999
		mu 0 3 399 1117 1116
		f 3 -3000 -2992 3000
		mu 0 3 399 1116 1115
		f 3 3001 -2997 -2999
		mu 0 3 1117 388 1116
		f 3 -3002 3002 -2716
		mu 0 3 388 1117 1040
		f 3 3003 3004 3005
		mu 0 3 1118 1119 1117
		f 3 -3006 -2998 3006
		mu 0 3 1118 1117 399
		f 3 3007 -3003 -3005
		mu 0 3 1119 1040 1117
		f 3 -3008 3008 -2722
		mu 0 3 1040 1119 390
		f 3 3009 3010 3011
		mu 0 3 1120 1121 1119
		f 3 -3012 -3004 3012
		mu 0 3 1120 1119 1118
		f 3 3013 -3009 -3011
		mu 0 3 1121 390 1119
		f 3 -3014 3014 -2728
		mu 0 3 390 1121 1043
		f 3 3015 3016 3017
		mu 0 3 1122 1123 1121
		f 3 -3018 -3010 3018
		mu 0 3 1122 1121 1120
		f 3 3019 -3015 -3017
		mu 0 3 1123 1043 1121
		f 3 -3020 3020 -2734
		mu 0 3 1043 1123 1044
		f 3 3021 3022 3023
		mu 0 3 1124 1049 1123
		f 3 -3024 -3016 3024
		mu 0 3 1124 1123 1122
		f 3 3025 -3021 -3023
		mu 0 3 1049 1044 1123
		f 3 -3026 -2749 -2740
		mu 0 3 1044 1049 391
		f 3 3026 3027 3028
		mu 0 3 1125 1122 400
		f 3 -3027 3029 -3025
		mu 0 3 1122 1125 1124
		f 3 3030 3031 3032
		mu 0 3 1126 1127 1124
		f 3 -3033 -3030 3033
		mu 0 3 1126 1124 1125
		f 3 3034 -3022 -3032
		mu 0 3 1127 1049 1124
		f 3 -3035 3035 -2750
		mu 0 3 1049 1127 1048
		f 3 3036 3037 3038
		mu 0 3 1128 1129 1127
		f 3 -3039 -3031 3039
		mu 0 3 1128 1127 1126
		f 3 3040 -3036 -3038
		mu 0 3 1129 1048 1127
		f 3 -3041 3041 -2755
		mu 0 3 1048 1129 1050
		f 3 3042 3043 3044
		mu 0 3 1130 1131 1129
		f 3 -3045 -3037 3045
		mu 0 3 1130 1129 1128
		f 3 3046 -3042 -3044
		mu 0 3 1131 1050 1129
		f 3 -3047 3047 -2761
		mu 0 3 1050 1131 1052
		f 3 3048 3049 3050
		mu 0 3 392 1132 1131
		f 3 -3051 -3043 3051
		mu 0 3 392 1131 1130
		f 3 3052 -3048 -3050
		mu 0 3 1132 1052 1131
		f 3 -3053 3053 -2767
		mu 0 3 1052 1132 1054
		f 3 -2793 3054 3055
		mu 0 3 1062 1060 1132
		f 3 -3056 -3049 3056
		mu 0 3 1062 1132 392
		f 3 3057 -3054 -3055
		mu 0 3 1060 1054 1132
		f 3 -3058 -2787 -2773
		mu 0 3 1054 1060 1056
		f 3 3058 3059 3060
		mu 0 3 1133 1130 1134
		f 3 -3059 3061 -3052
		mu 0 3 1130 1133 392
		f 3 -2799 -3057 3062
		mu 0 3 1064 1062 392
		f 3 -3063 -3062 3063
		mu 0 3 1064 392 1133
		f 3 3064 3065 3066
		mu 0 3 1135 1134 1136
		f 3 -3065 3067 -3061
		mu 0 3 1134 1135 1133
		f 3 -2805 -3064 3068
		mu 0 3 1065 1064 1133
		f 3 -3069 -3068 3069
		mu 0 3 1065 1133 1135
		f 3 3070 3071 -2832
		mu 0 3 1070 1136 1072
		f 3 -3071 3072 -3067
		mu 0 3 1136 1070 1135
		f 3 -2811 -3070 3073
		mu 0 3 1067 1065 1135
		f 3 -3074 -3073 -2826
		mu 0 3 1067 1135 1070
		f 3 3074 3075 -3066
		mu 0 3 1134 1137 1136
		f 3 -3076 3076 3077
		mu 0 3 1136 1137 1138
		f 3 3078 3079 -2838
		mu 0 3 1072 1138 394
		f 3 -3079 -3072 -3078
		mu 0 3 1138 1072 1136
		f 3 3080 3081 -3077
		mu 0 3 1137 1139 1138
		f 3 -3082 3082 3083
		mu 0 3 1138 1139 1140
		f 3 3084 3085 -2844
		mu 0 3 394 1140 1075
		f 3 -3085 -3080 -3084
		mu 0 3 1140 394 1138
		f 3 3086 3087 -3083
		mu 0 3 1139 1141 1140
		f 3 -3088 3088 3089
		mu 0 3 1140 1141 1142
		f 3 3090 3091 -2852
		mu 0 3 1075 1142 396
		f 3 -3091 -3086 -3090
		mu 0 3 1142 1075 1140
		f 3 3092 3093 -3089
		mu 0 3 1141 1143 1142
		f 3 -3094 3094 3095
		mu 0 3 1142 1143 1144
		f 3 3096 3097 -2858
		mu 0 3 396 1144 1078
		f 3 -3097 -3092 -3096
		mu 0 3 1144 396 1142
		f 3 3098 3099 -3095
		mu 0 3 1143 1145 1144
		f 3 -3100 3100 3101
		mu 0 3 1144 1145 1146
		f 3 -3098 3102 -2864
		mu 0 3 1078 1144 1080
		f 3 -3102 3103 -3103
		mu 0 3 1144 1146 1080
		f 3 3104 3105 -3101
		mu 0 3 1145 1147 1146
		f 3 -3105 3106 3107
		mu 0 3 1147 1145 401
		f 3 -3104 3108 -2870
		mu 0 3 1080 1146 1082
		f 3 -3106 3109 -3109
		mu 0 3 1146 1147 1082
		f 3 3110 3111 -3108
		mu 0 3 401 1148 1147
		f 3 -3111 3112 3113
		mu 0 3 1148 401 1149
		f 3 -3110 3114 -2876
		mu 0 3 1082 1147 1083
		f 3 -3112 3115 -3115
		mu 0 3 1147 1148 1083
		f 3 3116 3117 -3114
		mu 0 3 1149 1150 1148
		f 3 -3117 3118 3119
		mu 0 3 1150 1149 1151
		f 3 -3116 3120 -2882
		mu 0 3 1083 1148 1085
		f 3 -3118 3121 -3121
		mu 0 3 1148 1150 1085
		f 3 3122 3123 -3120
		mu 0 3 1151 398 1150
		f 3 -3123 3124 3125
		mu 0 3 398 1151 1152
		f 3 -3122 3126 -2888
		mu 0 3 1085 1150 1087
		f 3 -3124 3127 -3127
		mu 0 3 1150 398 1087
		f 3 3128 3129 -3126
		mu 0 3 1152 1153 398
		f 3 -3129 3130 3131
		mu 0 3 1153 1152 1111
		f 3 -3128 3132 -2894
		mu 0 3 1087 398 1089
		f 3 -3130 3133 -3133
		mu 0 3 398 1153 1089
		f 3 3134 3135 -3132
		mu 0 3 1111 1108 1153
		f 3 -3135 -2975 -2967
		mu 0 3 1108 1111 1107
		f 3 -3134 3136 3137
		mu 0 3 1089 1153 1154
		f 3 -3136 3138 -3137
		mu 0 3 1153 1108 1154
		f 3 3139 3140 -3139
		mu 0 3 1108 1105 1154
		f 3 -3140 -2966 -2958
		mu 0 3 1105 1108 1104
		f 3 3141 3142 -2909
		mu 0 3 1092 1154 1094
		f 3 -3141 3143 -3143
		mu 0 3 1154 1105 1094
		f 3 3144 -2901 -2895
		mu 0 3 1089 1092 1088
		f 3 -3145 -3138 -3142
		mu 0 3 1092 1089 1154
		f 3 3145 -3131 3146
		mu 0 3 389 1111 1152
		f 3 -3146 -2986 -2976
		mu 0 3 1111 389 1110
		f 3 3147 -3125 3148
		mu 0 3 1155 1152 1151
		f 3 -3148 3149 -3147
		mu 0 3 1152 1155 389;
	setAttr ".fc[2000:2155]"
		f 3 -2995 3150 3151
		mu 0 3 1115 1113 1155
		f 3 -3151 -2983 -3150
		mu 0 3 1155 1113 389
		f 3 3152 3153 3154
		mu 0 3 1149 1156 1155
		f 3 -3155 -3149 -3119
		mu 0 3 1149 1155 1151
		f 3 3155 -3152 -3154
		mu 0 3 1156 1115 1155
		f 3 -3156 3156 -3001
		mu 0 3 1115 1156 399
		f 3 3157 3158 3159
		mu 0 3 401 1157 1156
		f 3 -3160 -3153 -3113
		mu 0 3 401 1156 1149
		f 3 3160 -3157 -3159
		mu 0 3 1157 399 1156
		f 3 -3161 3161 -3007
		mu 0 3 399 1157 1118
		f 3 3162 3163 3164
		mu 0 3 1145 1158 1157
		f 3 -3165 -3158 -3107
		mu 0 3 1145 1157 401
		f 3 3165 -3162 -3164
		mu 0 3 1158 1118 1157
		f 3 -3166 3166 -3013
		mu 0 3 1118 1158 1120
		f 3 3167 3168 3169
		mu 0 3 1143 400 1158
		f 3 -3170 -3163 -3099
		mu 0 3 1143 1158 1145
		f 3 3170 -3167 -3169
		mu 0 3 400 1120 1158
		f 3 -3171 -3028 -3019
		mu 0 3 1120 400 1122
		f 3 3171 -3168 -3093
		mu 0 3 1141 400 1143
		f 3 -3172 3172 -3029
		mu 0 3 400 1141 1125
		f 3 3173 -3173 -3087
		mu 0 3 1139 1125 1141
		f 3 -3174 3174 -3034
		mu 0 3 1125 1139 1126
		f 3 3175 -3175 -3081
		mu 0 3 1137 1126 1139
		f 3 -3176 3176 -3040
		mu 0 3 1126 1137 1128
		f 3 3177 -3177 -3075
		mu 0 3 1134 1128 1137
		f 3 -3178 -3060 -3046
		mu 0 3 1128 1134 1130
		f 3 -3144 3178 -2915
		mu 0 3 1094 1105 1096
		f 3 -2957 -2949 -3179
		mu 0 3 1105 387 1096
		f 3 -2588 -2940 3179
		mu 0 3 1007 1006 1016
		f 3 -2630 -2622 -3180
		mu 0 3 1016 373 1007
		f 3 -2135 -2613 3180
		mu 0 3 890 888 895
		f 3 -2177 -2169 -3181
		mu 0 3 895 892 890
		f 3 3181 -2392 -1868
		mu 0 3 818 351 820
		f 3 -3182 -1863 -1833
		mu 0 3 351 818 812
		f 3 3182 -1569 -1561
		mu 0 3 189 339 336
		f 3 -3183 -766 -2159
		mu 0 3 339 189 611
		f 3 3183 -1529 3184
		mu 0 3 204 741 740
		f 3 -3184 -794 -1538
		mu 0 3 741 204 201
		f 3 3185 -1518 3186
		mu 0 3 1159 330 328
		f 3 -3186 3187 -1528
		mu 0 3 330 1159 740
		f 3 3188 -3188 3189
		mu 0 3 206 740 1159
		f 3 -3189 -798 -3185
		mu 0 3 740 206 204
		f 3 3190 -1512 3191
		mu 0 3 208 328 326
		f 3 -3191 3192 -3187
		mu 0 3 328 208 1159
		f 3 3193 3194 -3193
		mu 0 3 208 613 1159
		f 3 -3195 -802 -3190
		mu 0 3 1159 613 206
		f 3 3195 -1506 3196
		mu 0 3 402 326 324
		f 3 -3196 3197 -3192
		mu 0 3 326 402 208
		f 3 3198 -806 -3194
		mu 0 3 208 209 613
		f 3 -3199 -3198 3199
		mu 0 3 209 208 402
		f 3 3200 3201 3202
		mu 0 3 403 402 323
		f 3 -3197 -1500 -3202
		mu 0 3 402 324 323
		f 3 3203 3204 -812
		mu 0 3 209 403 211
		f 3 -3204 -3200 -3201
		mu 0 3 403 209 402
		f 3 3205 3206 3207
		mu 0 3 404 403 322
		f 3 -3203 -1494 -3207
		mu 0 3 403 323 322
		f 3 3208 3209 -816
		mu 0 3 211 404 213
		f 3 -3209 -3205 -3206
		mu 0 3 404 211 403
		f 3 3210 -1488 3211
		mu 0 3 321 322 736
		f 3 -3211 3212 -3208
		mu 0 3 322 321 404
		f 3 3213 -820 -3210
		mu 0 3 404 215 213
		f 3 -3214 -3213 3214
		mu 0 3 215 404 321
		f 3 3215 -1482 3216
		mu 0 3 405 736 320
		f 3 -3216 3217 -3212
		mu 0 3 736 405 321
		f 3 3218 -3218 3219
		mu 0 3 218 321 405
		f 3 -3219 -822 -3215
		mu 0 3 321 218 215
		f 3 3220 -1476 3221
		mu 0 3 1160 320 734
		f 3 -3221 3222 -3217
		mu 0 3 320 1160 405
		f 3 3223 -3223 3224
		mu 0 3 614 405 1160
		f 3 -3224 -826 -3220
		mu 0 3 405 614 218
		f 3 3225 -1470 3226
		mu 0 3 1161 734 732
		f 3 -3226 3227 -3222
		mu 0 3 734 1161 1160
		f 3 3228 -3228 3229
		mu 0 3 615 1160 1161
		f 3 -3229 -830 -3225
		mu 0 3 1160 615 614
		f 3 3230 -1464 3231
		mu 0 3 1162 732 319
		f 3 -3231 3232 -3227
		mu 0 3 732 1162 1161
		f 3 3233 -3233 3234
		mu 0 3 616 1161 1162
		f 3 -3234 -834 -3230
		mu 0 3 1161 616 615
		f 3 3235 -1458 3236
		mu 0 3 1163 319 317
		f 3 -3236 3237 -3232
		mu 0 3 319 1163 1162
		f 3 3238 -3238 3239
		mu 0 3 617 1162 1163
		f 3 -3239 -838 -3235
		mu 0 3 1162 617 616
		f 3 3240 3241 -3237
		mu 0 3 317 1164 1163
		f 3 -3241 -1451 3242
		mu 0 3 1164 317 316
		f 3 3243 -3240 -3242
		mu 0 3 1164 617 1163
		f 3 -3244 3244 -842
		mu 0 3 617 1164 618
		f 3 3245 3246 -3243
		mu 0 3 316 1165 1164
		f 3 -3246 -1445 3247
		mu 0 3 1165 316 37
		f 3 3248 -3245 -3247
		mu 0 3 1165 618 1164
		f 3 -3249 3249 -846
		mu 0 3 618 1165 221
		f 3 3250 -3248 -1441
		mu 0 3 315 1165 37
		f 3 -3251 3251 3252
		mu 0 3 1165 315 1166
		f 3 3253 3254 -849
		mu 0 3 221 1166 619
		f 3 -3254 -3250 -3253
		mu 0 3 1166 221 1165
		f 3 3255 -3252 -1435
		mu 0 3 726 1166 315
		f 3 -3256 3256 3257
		mu 0 3 1166 726 1167
		f 3 3258 3259 -853
		mu 0 3 619 1167 620
		f 3 -3259 -3255 -3258
		mu 0 3 1167 619 1166
		f 3 -1429 3260 -3257
		mu 0 3 726 725 1167
		f 3 -3261 3261 3262
		mu 0 3 1167 725 1168
		f 3 3263 -3260 -3263
		mu 0 3 1168 620 1167
		f 3 -3264 3264 -857
		mu 0 3 620 1168 224
		f 3 -1423 3265 -3262
		mu 0 3 725 723 1168
		f 3 -3266 3266 3267
		mu 0 3 1168 723 409
		f 3 3268 3269 -863
		mu 0 3 224 409 228
		f 3 -3269 -3265 -3268
		mu 0 3 409 224 1168
		f 3 -1417 3270 -3267
		mu 0 3 723 313 409
		f 3 3271 -3271 3272
		mu 0 3 410 409 313
		f 3 -866 -3270 3273
		mu 0 3 230 228 409
		f 3 -3274 -3272 3274
		mu 0 3 230 409 410
		f 3 3275 3276 3277
		mu 0 3 411 410 720
		f 3 -3273 -1409 -3277
		mu 0 3 410 313 720
		f 3 3278 3279 -872
		mu 0 3 230 411 232
		f 3 -3279 -3275 -3276
		mu 0 3 411 230 410
		f 3 3280 3281 3282
		mu 0 3 412 411 311
		f 3 -3278 -1403 -3282
		mu 0 3 411 720 311
		f 3 3283 3284 -876
		mu 0 3 232 412 234
		f 3 -3284 -3280 -3281
		mu 0 3 412 232 411
		f 3 3285 3286 3287
		mu 0 3 1169 412 310
		f 3 -3283 -1398 -3287
		mu 0 3 412 311 310
		f 3 3288 -3285 -3286
		mu 0 3 1169 234 412
		f 3 -3289 3289 -880
		mu 0 3 234 1169 235
		f 3 3290 3291 -3288
		mu 0 3 309 1170 1171
		f 3 -3291 -1391 3292
		mu 0 3 1170 309 717
		f 3 3293 3294 -881
		mu 0 3 238 1170 240
		f 3 -3294 -3290 -3292
		mu 0 3 1170 238 1171
		f 3 3295 3296 -3293
		mu 0 3 717 1172 1170
		f 3 -3296 -1385 3297
		mu 0 3 1172 717 308
		f 3 -3295 3298 -887
		mu 0 3 240 1170 242
		f 3 -3297 3299 -3299
		mu 0 3 1170 1172 242
		f 3 -1380 3300 -3298
		mu 0 3 308 307 1172
		f 3 -3301 3301 3302
		mu 0 3 1172 307 1173
		f 3 -891 -3300 3303
		mu 0 3 244 242 1172
		f 3 -3303 3304 -3304
		mu 0 3 1172 1173 244
		f 3 -1372 3305 -3302
		mu 0 3 307 306 1173
		f 3 3306 -3306 -1364
		mu 0 3 712 1173 306
		f 3 3307 3308 -895
		mu 0 3 244 712 246
		f 3 -3308 -3305 -3307
		mu 0 3 712 244 1173
		f 3 3309 -1358 -899
		mu 0 3 246 710 248
		f 3 -3310 -3309 -1363
		mu 0 3 710 246 712
		f 3 3310 -1300 -1101
		mu 0 3 277 662 663
		f 3 -3311 -1085 -1077
		mu 0 3 662 277 274
		f 3 3311 -969 -948
		mu 0 3 628 635 629
		f 3 -3312 -1218 -977
		mu 0 3 635 628 263
		f 3 3312 -1956 -613
		mu 0 3 571 570 572
		f 3 -3313 3313 -587
		mu 0 3 570 571 138
		f 3 3314 -3314 -610
		mu 0 3 142 138 571
		f 3 -3315 -604 -592
		mu 0 3 138 142 139
		f 3 3315 3316 -421
		mu 0 3 100 106 105
		f 3 -3316 -1782 3317
		mu 0 3 106 100 799
		f 3 -1793 -427 -3318
		mu 0 3 799 527 106
		f 3 3318 -53 3319
		mu 0 3 14 19 18
		f 3 -3320 3320 -50
		mu 0 3 14 18 15
		f 3 3321 -1375 -1374
		mu 0 3 714 290 713
		f 3 -3322 -1382 3322
		mu 0 3 290 714 19
		f 3 -3323 -3319 -1132
		mu 0 3 290 19 14;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
	setAttr ".vcs" 2;
createNode lightLinker -s -n "lightLinker1";
	rename -uid "4EDC1638-424B-36E7-499C-45A5DED9E7AE";
	setAttr -s 3 ".lnk";
	setAttr -s 3 ".slnk";
createNode displayLayerManager -n "layerManager";
	rename -uid "C193B41B-445F-49C8-472E-4C919F0F01BD";
createNode displayLayer -n "defaultLayer";
	rename -uid "DA1BD2FB-45DA-15F3-F0E1-CA8602F06339";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "9C89DC05-4BCB-2834-55A7-8CAC04F0754D";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "CD643D32-4BAC-CE16-B94C-4F821AB0D0A2";
	setAttr ".g" yes;
createNode skinCluster -n "Cape_skinCluster";
	rename -uid "C5C1674F-4AA4-8ECA-052C-2598066162E2";
	setAttr -s 1167 ".wl";
	setAttr ".wl[0:160].w"
		1 0 1
		4 5 0.45931181996035308 6 0.023270009432286163 7 0.49877164511042305 
		8 0.018646525496937714
		1 0 1
		4 4 0.0030670634397977239 5 0.64194703924169005 6 0.13830778179851547 
		10 0.21667811551999683
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		3 5 0.57715725468727008 6 0.061036087117820326 7 0.36180665819490954
		4 5 0.44032959339167754 6 0.011108568238232731 7 0.53607995765872185 
		8 0.012481880711367858
		4 5 0.31696038840483143 6 0.003189135515522217 7 0.60386054569093883 
		8 0.075989930388707577
		4 4 0.0024872205483138748 5 0.62452125040389506 6 0.13676661141523361 
		7 0.23622491763255743
		4 4 0.0059662778708412219 5 0.65729761980675783 6 0.14552529345951426 
		7 0.19121080886288669
		4 5 0.45152970475659215 6 0.018204012614428808 7 0.50649272640805354 
		8 0.023773556220925508
		4 5 0.58144502857140212 6 0.082368201126691312 7 0.33362325466683268 
		8 0.0025635156350738543
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		4 5 0.51461052223616532 6 0.043839170957218489 10 0.43387501866160866 
		11 0.0076752881450075344
		4 5 0.46103607964185889 6 0.012558175075452191 10 0.51851683130697113 
		11 0.0078889139757177696
		4 4 0.0090180824068433682 5 0.66118867929399294 6 0.067612724279199052 
		10 0.26218051401996462
		4 5 0.47820250046052737 6 0.013626306558865891 10 0.50145722322881903 
		11 0.0067139697517877676
		4 4 0.0028839551720492808 5 0.63041121516166532 6 0.043167774146785139 
		10 0.32353705551950024
		4 5 0.40250246742268636 6 0.0041351950657413606 10 0.5725490312219832 
		11 0.020813306289589068
		4 5 0.58780802459541759 6 0.028397041003626885 10 0.38228429120363777 
		11 0.001510643197317764
		4 5 0.42168307481107659 6 0.003982604963632042 10 0.55515372985805533 
		11 0.019180590367235854
		4 5 0.56554513155785968 6 0.018661783673577629 10 0.41376363489315848 
		11 0.0020294498754042105
		4 5 0.43408864696129351 6 0.0039520868994741823 10 0.53858244368938502 
		11 0.02337682244984729
		4 5 0.58292515633010022 6 0.016937515216618015 10 0.3973601863950168 
		11 0.0027771420582649751
		4 5 0.50307470021270284 6 0.003631647171672487 10 0.48451971488820694 
		11 0.0087739377274175332
		4 5 0.65165178344428054 6 0.01583886479615268 10 0.33112078080188401 
		11 0.0013885709576827725
		4 5 0.63382924916474226 6 0.0032654307527987605 10 0.36166933928350248 
		11 0.0012359807989565403
		3 5 0.74450294915488635 6 0.010879682194595897 10 0.24461736865051775
		4 4 0.0050507363124739947 5 0.75999084582582577 6 0.0019836727805245817 
		10 0.23297474508117563
		4 4 0.004623483754498346 5 0.84596017934850909 6 0.0086671242254364959 
		10 0.14074921267155602
		4 4 0.011810483435703057 5 0.85600060403905942 6 0.0016937514336881608 
		10 0.13049516109154943
		4 4 0.0065156026130606549 5 0.89477378567453703 6 0.0034027618988086471 
		10 0.095307849813593748
		3 4 0.029373617131529334 5 0.92417792228178497 10 0.046448460586685711
		4 4 0.016067750684633033 5 0.94894331295951739 6 0.0036926832826649075 
		10 0.031296253073184621
		4 4 0.045288777555052458 5 0.93966582728567749 6 0.0016174562747288343 
		10 0.013427938884541265
		4 4 0.021164262608166052 5 0.95683222741773666 6 0.0048065921157414314 
		10 0.01719691785835591
		4 4 0.063233391628291308 5 0.92726023732237961 6 0.0048828870967568289 
		10 0.0046234839525722705
		4 4 0.036179140698721204 5 0.95008773894633369 6 0.0069428552879685548 
		10 0.0067902650669765131
		4 4 0.077744715603603798 5 0.91061265082174925 6 0.0082551306843978746 
		10 0.0033875028902490413
		4 4 0.043137257261311374 5 0.94332798970848297 6 0.0087739380665292424 
		10 0.0047608149636764532
		4 4 0.084489204107535826 5 0.90634012348904303 6 0.0068207830285943807 
		10 0.0023498893748268804
		4 4 0.043961241595663642 5 0.94491493173922447 6 0.008316166652462445 
		10 0.0028076600126494093
		4 4 0.072037846218988441 5 0.92243838782739929 6 0.0041504539761948369 
		10 0.0013733119774174093
		4 4 0.037476160103388279 5 0.95408560045077984 6 0.0063935304864427651 
		10 0.0020447089593890783
		3 4 0.058106354719701915 5 0.93287556320940446 7 0.0090180820708936228
		4 4 0.025436789460694515 5 0.96261539585257982 6 0.0036621653498528804 
		7 0.0082856493368727909
		3 4 0.03981078892452837 5 0.9274738672834526 7 0.032715343792019062
		3 4 0.021606774799462644 5 0.94857709716468031 7 0.029816128035857082
		3 4 0.027649348241192404 5 0.85471885281981541 7 0.11763179893899225
		4 4 0.010116731554835107 5 0.8932021089730382 6 0.0018616006354216365 
		7 0.094819558836705092
		3 4 0.015243763416412096 5 0.77454795040195334 7 0.21020828618163456
		4 4 0.0078736555241824321 5 0.81049820140511197 6 0.0019531548587119214 
		7 0.17967498821199371
		4 4 0.0074464026110365733 5 0.66044097492971443 7 0.32721447624661776 
		8 0.0048981462126313378
		4 4 0.0046082247050748086 5 0.71143664370639903 6 0.0018768597308748394 
		7 0.28207827185765133
		4 4 0.00157167924950477 5 0.48662546107094223 7 0.48781567641598295 
		8 0.02398718326357013
		4 5 0.60773633538036975 6 0.0025482565986037044 7 0.38492407525478972 
		8 0.0047913327662369052
		3 5 0.37436484314294943 7 0.57325093443409902 8 0.052384222422951619
		4 5 0.51125353741402502 6 0.0027161059058330682 7 0.46939802322806146 
		8 0.016632333452080532
		3 5 0.30368504606973484 7 0.61359579742541459 8 0.082719156504850608
		4 5 0.40332647913915842 6 0.0023498893573188403 7 0.55519950053766676 
		8 0.039124130965856041
		3 5 0.20698863884772775 7 0.64998855143751355 8 0.1430228097147587
		4 5 0.37990387460422786 6 0.0033569847445835835 7 0.56989394397701998 
		8 0.046845196674168553
		3 5 0.24087892293275204 7 0.64437323328574569 8 0.11474784378150221
		4 5 0.33302816066274465 6 0.002319371280236013 7 0.60103760918339022 
		8 0.06361485887362911
		3 5 0.18310827016830444 7 0.65297931432723999 8 0.16391241550445557
		4 5 0.30199131228965098 6 0.0017700465313622423 7 0.62172883459493133 
		8 0.07450980658405551
		3 5 0.21698328529323213 7 0.64318304295565121 8 0.13983367175111663
		4 5 0.36513313345033843 6 0.0032349126142317305 7 0.59731441235558158 
		8 0.034317541579848274
		3 5 0.11645685968143388 7 0.62609291543135726 8 0.25745022488720881
		3 5 0.12288090952875941 7 0.61895169672226003 8 0.25816739374898057
		3 5 0.13444724278309217 7 0.62363622714173117 8 0.24191653007517666
		3 5 0.060028993040539269 7 0.49420920382595956 8 0.44576180313350111
		3 5 0.07608148455619812 7 0.53191423416137695 8 0.39200428128242493
		3 5 0.10614175586719266 7 0.54380102180989875 8 0.35005722232290853
		3 5 0.17665370335142921 7 0.62677957495390102 8 0.19656672169466977
		3 5 0.15217823016909107 7 0.59874875245613979 8 0.24907301737476911
		3 5 0.23643853908123763 7 0.61657129799468369 8 0.14699016292407865
		3 5 0.2368963211774826 7 0.61414510011672974 8 0.14895857870578766
		3 5 0.29140153527259827 7 0.59729915857315063 8 0.1112993061542511
		4 5 0.47318226980384942 6 0.010009918548351499 7 0.49289692366303745 
		8 0.023910887984761743
		4 5 0.59783321410242973 6 0.06306553609995566 7 0.33545434357788995 
		8 0.0036469062197246604
		4 4 0.0010986496070022585 5 0.42424659126195846 7 0.52103455330341741 
		8 0.053620205827621906
		4 5 0.54906539549446243 6 0.0069886318285453403 7 0.42758830167218742 
		8 0.016357671004804814
		4 5 0.64977491476839566 6 0.021377889628605873 7 0.32346076059423129 
		8 0.0053864350087671842
		3 5 0.74847028409033167 6 0.0536507203086996 7 0.19787899560096872
		3 5 0.66608683269957203 6 0.14459448621885521 7 0.18931868108157274
		4 4 0.0035858701323652517 5 0.66306555039575721 7 0.32693979029913972 
		8 0.0064087891727378967
		4 4 0.003250171598916737 5 0.74125276529079187 6 0.0058594642910048218 
		7 0.2496375988192866
		4 4 0.0019531547823131989 5 0.83152513844261267 6 0.014343480432612556 
		7 0.15217822634246156
		4 4 0.0011902036838332384 5 0.908873122613158 6 0.028213930682652155 
		7 0.061722743020356657
		3 5 0.80119020343713609 6 0.11032272957505829 7 0.088487066987805563
		3 4 0.013656825030696765 5 0.84074158729227766 7 0.14560158767702561
		4 4 0.012085145221190504 5 0.89372091611468274 6 0.0017395284788077241 
		7 0.09245441018531908
		4 4 0.011062790680910612 5 0.94947737809075927 6 0.0033569848289973468 
		7 0.036102846399332755
		4 4 0.011001754526510475 5 0.96859693301702643 6 0.0053253988611386182 
		7 0.015075913595324583
		4 4 0.0015106431522970889 5 0.9251392391088914 6 0.042740519661958715 
		7 0.030609598076852804
		3 4 0.02940413580430476 5 0.92675669209528122 7 0.043839172100413971
		3 4 0.027069505404939895 5 0.95732051490739178 7 0.015609979687668307
		3 4 0.026489661587100245 5 0.96771191018530878 7 0.005798428227591068
		3 4 0.024048218721961726 5 0.97325093437842713 7 0.0027008468996111835
		4 4 0.0090485995180565049 5 0.97878996011174857 6 0.0058747235112312285 
		7 0.0062867168589637486
		3 4 0.046540016935774607 5 0.94757000076980791 7 0.0058899822944174568
		3 4 0.044495307520316711 5 0.95396353124730482 7 0.0015411612323784532
		2 4 0.041962311297093498 5 0.95803768870290651
		2 4 0.040924696894744129 5 0.95907530310525591
		2 4 0.021911956859647263 5 0.97808804314035269
		2 4 0.084031435371382093 5 0.91596856462861787
		2 4 0.078553445051957327 5 0.92144655494804262
		2 4 0.076035705922970001 5 0.92396429407702996
		2 4 0.076188298350223851 5 0.92381170164977611
		2 4 0.042648967514369515 5 0.95735103248563047
		2 4 0.15609979629516602 5 0.84390020370483398
		2 4 0.15120165275337774 5 0.84879834724662229
		2 4 0.15379567215151083 5 0.8462043278484892
		2 4 0.15695430104502586 5 0.84304569895497417
		2 4 0.077897310256958008 5 0.92210268974304199
		2 4 0.25719082355499268 5 0.74280917644500732
		2 4 0.26269932798447226 5 0.73730067201552774
		2 4 0.26170748472213745 5 0.73829251527786255
		2 4 0.26532387733459473 5 0.73467612266540527
		2 4 0.15890746055405527 5 0.84109253944594475
		2 4 0.37669946620763939 5 0.62330053379236061
		2 4 0.38562599973756073 5 0.61437400026243927
		2 4 0.39064621925354004 5 0.60935378074645996
		3 4 0.39571222478657858 5 0.59421682081084315 10 0.010070954402578276
		3 4 0.26965743830688876 5 0.7199053905140731 10 0.010437171179038095
		2 4 0.51488518714904785 5 0.48511481285095215
		2 4 0.5230334997177124 5 0.4769665002822876
		3 4 0.53080034552589261 5 0.45978483814625909 10 0.0094148163278483764
		3 4 0.55230028260201636 5 0.42519266046870741 10 0.02250705692927624
		3 4 0.42873275040425685 5 0.54744791678647742 10 0.023819332809265705
		2 4 0.65294879674911499 5 0.34705120325088501
		4 3 0.0019226367325724731 4 0.67151903199308927 5 0.31786068844703957 
		10 0.0086976428272986586
		4 3 0.0034027618702870263 4 0.68432134150880863 5 0.29399558799110032 
		10 0.018280308629804145
		4 3 0.005233844761676508 4 0.69594872257094353 5 0.27116808396267922 
		10 0.027649348704700726
		3 4 0.56084535834654103 5 0.40401311504801762 10 0.03514152660544137
		4 3 0.031860839694219975 4 0.761776152110756 5 0.19952696636142941 
		10 0.0068360418335945972
		4 3 0.039612420309089708 4 0.77000076367520576 5 0.17691309931319588 
		10 0.013473716702508631
		4 3 0.048187989382535296 4 0.77674525397460714 5 0.15527580562773491 
		10 0.019790951015122599
		4 3 0.054627298393015403 4 0.78054474475811664 5 0.13833829528643812 
		10 0.026489661562429826
		4 3 0.0067292289472442816 4 0.70360875752222085 5 0.25212481840996609 
		10 0.037537195120568717
		4 3 0.12137026113699635 4 0.78431372373711838 5 0.085770963024888874 
		10 0.0085450521009964482
		4 3 0.13870451099740874 4 0.77871365733031139 5 0.07057298099704705 
		10 0.012008850675232861
		4 3 0.14953841519699571 4 0.77425803051948972 5 0.060410467057850588 
		10 0.015793087225664006
		4 3 0.13720913538059148 4 0.77926297737500771 5 0.060868238528107965 
		10 0.022659648716292873
		4 3 0.057053484660239719 4 0.78175021091569452 5 0.12635995588853907 
		10 0.034836348535526716
		3 3 0.26945907065732688 4 0.6997634817363938 5 0.025635156959540842;
	setAttr ".wl[160:383].w"
		1 10 0.0051422906467385402
		4 3 0.27302969099599655 4 0.69716943836163903 5 0.022827497251747347 
		10 0.0069733733906171052
		4 3 0.27841613059660963 4 0.69320208738076428 5 0.019485771910101927 
		10 0.0088960101125241647
		4 3 0.27490654587745667 4 0.69579613208770752 5 0.017364766448736191 
		10 0.011932555586099625
		4 3 0.13356222013291388 4 0.7805752637896648 5 0.055390249112393722 
		10 0.030472266965027646
		4 2 0.003448538974347009 3 0.43086901638160402 4 0.56377506689275081 
		5 0.0019073777512981244
		4 2 0.0046387425205104953 3 0.44065003304713074 4 0.55353627978078213 
		5 0.0011749446515766713
		3 2 0.0057526513231397928 3 0.44852368749680699 4 0.54572366118005322
		4 2 0.00451667049824805 3 0.43971923167706162 4 0.55468070726598895 
		10 0.0010833905587013903
		4 3 0.28111696086199789 4 0.69118791432387428 5 0.013138017543751648 
		10 0.014557107270376157
		3 2 0.053116656444097632 3 0.55741208376428419 4 0.38947125979161812
		3 2 0.059021897174254823 3 0.56304263649104058 4 0.37793546633470454
		3 2 0.057557030654593846 3 0.561699858878555 4 0.38074311046685116
		3 2 0.029449912610927019 3 0.52466620480640436 4 0.44588388258266864
		4 2 0.0019378958115621495 3 0.41528955769142589 4 0.57990385033501446 
		10 0.0028686961619975126
		3 2 0.16791027534141725 3 0.59626155203191111 4 0.23582817262667161
		3 2 0.16461432979660243 3 0.59638361345578395 4 0.23900205674761366
		3 2 0.34335851413489493 3 0.54668497631933555 4 0.10995650954576947
		3 2 0.33783473809432824 3 0.54918746912805427 4 0.11297779277761744
		4 1 0.024063477247835179 2 0.54624247449218766 3 0.40871289296315444 
		4 0.020981155296822721
		4 1 0.019668879024067668 2 0.53498131136406457 3 0.42026397664149101 
		4 0.025085832970376747
		3 1 0.14854657871345547 2 0.62159151765095466 3 0.22986190363558984
		3 1 0.12944228947162628 2 0.62160676717758179 3 0.24895094335079193
		3 1 0.37935454218617892 2 0.53977263778109308 3 0.080872820032728013
		3 1 0.34352636337280273 2 0.55890744924545288 3 0.097566187381744385
		4 0 0.028290227450759535 1 0.62252230321786794 2 0.34522012358373205 
		3 0.0039673457476405299
		4 0 0.019058517951959127 1 0.5974364826670584 2 0.37468528433501014 
		3 0.008819715045972322
		3 0 0.16554513080283609 1 0.69744412012564783 2 0.13701074907151611
		3 0 0.148363468820401 1 0.69846646937032841 2 0.15317006180927065
		3 0 0.40016785711237629 1 0.58692300975609213 2 0.012909133131531624
		3 0 0.38287936571391207 1 0.59963379615078327 2 0.017486838135304727
		2 0 0.63820858711625894 1 0.36179141288374106
		2 0 0.62017244100570679 1 0.37982755899429321
		2 0 0.84263371165642575 1 0.15736628834357427
		2 0 0.82462805509567261 1 0.17537194490432739
		2 0 0.97450217347132528 1 0.025497826528674734
		2 0 0.96528572563294857 1 0.034714274367051379
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		2 0 0.9676966522977255 1 0.032303347702274506
		2 0 0.95584039099811779 1 0.044159609001882205
		2 0 0.85731288365462077 1 0.14268711634537926
		2 0 0.83987182378768921 1 0.16012817621231079
		2 0 0.69739834375982457 1 0.30260165624017549
		2 0 0.67882812023162842 1 0.32117187976837158
		2 0 0.51226061582565308 1 0.48773938417434692
		2 0 0.49674218893051147 1 0.50325781106948853
		3 0 0.31400015365332079 1 0.64382390968829561 2 0.042175936658383595
		3 0 0.30870526339027443 1 0.64678417190646742 2 0.044510564703258169
		3 0 0.13864347132081581 1 0.6983443990596474 2 0.16301212961953684
		3 0 0.13943694324140335 1 0.69837491663731766 2 0.16218814012127905
		4 0 0.032089722606901919 1 0.6305943366361535 2 0.33463035280370534 
		3 0.0026855879532392307
		4 0 0.032913710791726343 1 0.63221180188758286 2 0.33241778480561862 
		3 0.0024567025150722026
		3 1 0.44899672102556853 2 0.49796292000277742 3 0.053040358971654031
		3 1 0.44710459638976163 2 0.49916838855790513 3 0.053727015052333252
		3 1 0.43930724263191223 2 0.50411230325698853 3 0.056580454111099243
		4 0 0.027679865896256151 1 0.6211184795645035 2 0.34699016453987752 
		3 0.0042114899993628361
		3 1 0.24896619472008363 2 0.59996948838324882 3 0.15106431689666758
		3 1 0.24411383271217346 2 0.60163271427154541 3 0.15425345301628113
		3 1 0.098863200826394576 2 0.617242703098695 3 0.2838940960749104
		3 1 0.094026092662435293 2 0.61593041509649105 3 0.29004349224107367
		4 1 0.016937514735502163 2 0.52697032591892345 3 0.4280155591144868 
		4 0.02807660023108758
		4 1 0.015243763444805818 2 0.5214312789164024 3 0.4331426121251869 
		4 0.030182345513604852
		3 2 0.35455863347058619 3 0.54145113596874717 4 0.10399023056066667
		3 2 0.34876022002667351 3 0.5441824834360367 4 0.10705729653728974
		3 2 0.19386588037014008 3 0.59397268295288086 4 0.21216143667697906
		3 2 0.19131761789321899 3 0.59430837631225586 4 0.21437400579452515
		3 2 0.081956207752227783 3 0.57917141914367676 4 0.33887237310409546
		3 2 0.079209579837179481 3 0.57761501405216731 4 0.34317540611065317
		3 2 0.019470512286707393 3 0.5024643390636343 4 0.47806514864965832
		3 2 0.017517358064651489 3 0.49706262350082397 4 0.48542001843452454
		4 3 0.37033646169256501 4 0.61986724631800105 5 0.0035858700355168027 
		7 0.0062104219539171838
		4 3 0.36157777139368069 4 0.62728314262750429 5 0.0029755092061191477 
		7 0.0081635767726959928
		4 3 0.22751201138336929 4 0.72901503466592088 5 0.017761501984857906 
		7 0.02571145196585194
		4 3 0.21860075078383367 4 0.73485923087171923 5 0.013931486807508345 
		7 0.03260853153693874
		4 3 0.11558709379722992 4 0.78571755279390187 5 0.046631571252879284 
		7 0.052063782155988975
		4 3 0.11204699677333974 4 0.78646524518278049 5 0.037109942073597212 
		7 0.064377815970282609
		4 3 0.038666360080242157 4 0.76911574602127075 5 0.11001754552125931 
		7 0.082200348377227783
		4 3 0.037399860986325792 4 0.76789502287184763 5 0.092149232905191822 
		7 0.1025558832366348
		4 3 0.0034637980189387869 4 0.68480963487489799 5 0.19880980535582596 
		7 0.11291676175033731
		4 3 0.003158617473782324 4 0.68249027665780582 5 0.17090104205971995 
		7 0.14345006380869191
		3 4 0.55841917631654703 5 0.29951933472632369 7 0.14206148895712925
		3 4 0.55671017532482481 5 0.2603494188137439 7 0.18294040586143126
		3 4 0.4771496128611209 5 0.36562142320903274 7 0.15722896392984634
		3 4 0.48163577914237976 5 0.31540396809577942 7 0.20296025276184082
		3 4 0.34962996319487744 5 0.46617838045688897 7 0.18419165634823356
		3 4 0.36255437135696411 5 0.3971312940120697 7 0.24031433463096619
		3 4 0.24908827616405899 5 0.54395360565116413 7 0.20695811818477688
		3 4 0.26240938901901245 5 0.46256199479103088 7 0.27502861618995667
		3 4 0.1633325641850745 5 0.60840772675860333 7 0.22825970905632215
		3 4 0.18171969056129456 5 0.51174181699752808 7 0.30653849244117737
		3 4 0.092072940676860948 5 0.65693139540455192 7 0.25099566391858708
		3 4 0.11381703936245145 5 0.54888228517464233 7 0.33730067546290621
		4 4 0.050385289609782086 5 0.67335010531227024 7 0.27475396188907131 
		8 0.0015106431888763873
		4 4 0.063843750637875937 5 0.55564201900170174 7 0.37927824956434353 
		8 0.0012359807960787982
		4 4 0.031235217989915576 5 0.6046082366172072 7 0.35428395801357188 
		8 0.0098725873793054607
		4 4 0.035248339077695257 5 0.5006027207693009 7 0.45027848952372052 
		8 0.013870450629283347
		4 4 0.018158236619969289 5 0.46820783876743821 7 0.47742426662197857 
		8 0.036209657990613903
		4 4 0.023895627949160891 5 0.44290836160564701 7 0.50214390263223985 
		8 0.031052107812952361
		4 4 0.0057984281519881707 5 0.30231173953817791 7 0.5806668233120148 
		8 0.11122300899781913
		4 4 0.0076600291223363377 5 0.2676432476857678 7 0.59499503207151605 
		8 0.12970169112037988
		4 5 0.14515907599432548 7 0.52254520179967079 8 0.33118181364333527 
		9 0.0011139085626682562
		4 5 0.18896772999953387 7 0.43895627985441754 8 0.34317540291458326 
		9 0.028900587231465366
		4 5 0.11400015172548945 7 0.13635462839982074 8 0.73992522293527663 
		9 0.009719996939413179
		4 5 0.12329289970328733 7 0.059174485063742954 8 0.73012893848025096 
		9 0.087403676752718706
		4 5 0.0089265273418810531 7 0.066132595900713756 8 0.90431067969584933 
		9 0.020630197061555909
		4 5 0.0025177385601963076 7 0.010528725353754927 8 0.83857480934049045 
		9 0.14837872674555827
		4 5 0.0068207828729618288 7 0.081803618109334994 8 0.89730678066792346 
		9 0.014068818349779749
		3 7 0.010803387812250315 8 0.83358510755108517 9 0.15561150463666454
		4 5 0.0092622264788382383 7 0.10133516741294801 8 0.87492179463188258 
		9 0.014480811476331151
		3 7 0.012970169207706918 8 0.81272602913899938 9 0.17430380165329373
		4 5 0.017090105045562114 7 0.16028076902894803 8 0.81049820291478258 
		9 0.012130923010707329
		4 5 0.0035095749324638298 7 0.029678796478656969 8 0.80677500980588346 
		9 0.16003661878299574
		4 5 0.024933241516723461 7 0.22084382361508387 8 0.74258030083330606 
		9 0.011642634034886683
		4 5 0.013885710647063529 7 0.080384531624327071 8 0.77830167074318357 
		9 0.12742808698542579
		4 5 0.054581523526168914 7 0.36963454284779473 8 0.57062638417091538 
		9 0.0051575494551209904
		4 5 0.038696882104443053 7 0.16545357118274218 8 0.69237811662961024 
		9 0.10347143008320463
		4 4 0.0034943160094619776 5 0.098130769913398225 7 0.45938810652658796 
		8 0.43898680755055181
		4 5 0.065613793301993406 7 0.21098650130589311 8 0.60698862692679845 
		9 0.11641107846531505
		4 4 0.029892424288535998 5 0.19993896894122828 7 0.42960250617714135 
		8 0.34056610059309433
		4 4 0.032120242714881897 5 0.18799115717411041 7 0.36330205202102661 
		8 0.41658654808998108
		1 4 0.080262452363967896;
	setAttr ".wl[383:528].w"
		3 5 0.32794690132141113 7 0.36887159943580627 8 0.2229190468788147
		4 4 0.13105973601341248 5 0.31006333231925964 7 0.28780040144920349 
		8 0.27107653021812439
		4 4 0.19494926929473877 5 0.44783702492713928 7 0.24666209518909454 
		8 0.1105516105890274
		4 4 0.28670176650060886 5 0.39877927006200498 7 0.19021896876231603 
		8 0.12429999467507008
		4 4 0.31012436978611624 5 0.55187303239012542 7 0.11557183500805374 
		8 0.022430762815704663
		4 4 0.45491721378793543 5 0.40531014641169189 7 0.10003814659941669 
		8 0.039734493200956039
		4 4 0.38312350927578626 5 0.58034639375048314 7 0.035202562095918016 
		8 0.0013275348778125982
		3 4 0.53073930938072245 5 0.44992751050713475 7 0.019333180112142787
		3 4 0.49764248972071623 5 0.49877164011686215 7 0.0035858701624216682
		3 4 0.64762341538884705 5 0.34998091819010518 7 0.0023956664210478015
		2 4 0.55963988779902119 5 0.44036011220097876
		2 4 0.69443809986114502 5 0.30556190013885498
		2 4 0.55843442678451538 5 0.44156557321548462
		2 4 0.75211719417222755 5 0.24788280582777245
		2 4 0.55384147167205811 5 0.44615852832794189
		2 4 0.72532234414451291 5 0.27467765585548709
		3 4 0.46010528698732617 5 0.53804837141561956 10 0.001846341597054309
		2 4 0.62896162271499634 5 0.37103837728500366
		3 4 0.3579156154083552 5 0.62543679215664849 10 0.016647592434996254
		3 4 0.47658502434176359 5 0.50688945586192202 10 0.016525519796314392
		4 4 0.24565499351787515 5 0.67829404413690719 10 0.074265656832353713 
		11 0.0017853055128639692
		4 4 0.37061113050093664 5 0.53946745295176757 10 0.0780804155802719 
		11 0.011841000967023892
		4 4 0.14003203470182335 5 0.5765621522528902 10 0.25737392279159094 
		11 0.026031890253695521
		4 4 0.21545739632440652 5 0.48871595031556447 10 0.22592507471088374 
		11 0.069901578649145202
		4 4 0.055237658321857452 5 0.40856030583381653 10 0.44484627246856689 
		11 0.091355763375759125
		4 4 0.077027545527034183 5 0.36005187571126035 10 0.38957808002200844 
		11 0.17334249873969701
		4 4 0.012710764814752865 5 0.24069580077088176 10 0.55748837355541625 
		11 0.18910506085894913
		4 4 0.024750133838038143 5 0.23126573731415492 10 0.48184939949671152 
		11 0.2621347293510955
		4 4 0.0025940336964676586 5 0.13292133678153711 10 0.55716794184384555 
		11 0.30731668767814968
		4 4 0.0043183034326120312 5 0.10897993306534359 10 0.49686425970575238 
		11 0.38983750379629201
		3 5 0.07656977268628945 10 0.51999693721535101 11 0.40343329009835949
		3 5 0.063385979285627295 10 0.47145799504902952 11 0.4651560256653432
		3 5 0.053437096130793844 10 0.47521171858928574 11 0.47135118527992043
		3 5 0.046829940284190782 10 0.43976501940980611 11 0.51340504030600309
		3 5 0.047058824274469821 10 0.45339131186384218 11 0.49954986386168798
		3 5 0.036987872033949855 10 0.39095140668604988 11 0.57206072128000029
		3 5 0.044464788337093851 10 0.43730830168780011 11 0.51822690997510601
		3 5 0.034027617044438234 10 0.37007703963581057 11 0.59589534331975125
		3 5 0.065018692575812914 10 0.47725642794198753 11 0.45772487948219953
		3 5 0.041000990837782893 10 0.35071336177845713 11 0.60828564738376001
		3 5 0.11792172315833385 10 0.54631876131417212 11 0.335759515527494
		3 5 0.087800413370132446 10 0.44232851266860962 11 0.46987107396125793
		3 5 0.14985884949354603 10 0.58573282637794055 11 0.26440832412851339
		3 5 0.10679789712129456 10 0.52834362185257389 11 0.3648584810261315
		3 5 0.20788891613483429 10 0.59353017807006836 11 0.19858090579509735
		3 5 0.19214160167748923 10 0.60000000596046432 11 0.20785839236204648
		4 4 0.0046997788262514379 5 0.33638513683464155 10 0.56322575612113757 
		11 0.095689328217969494
		4 4 0.005615320077595562 5 0.29835966340586417 10 0.56694895240272936 
		11 0.1290760641138109
		4 4 0.013199053901419847 5 0.50411231076884733 10 0.44805065465048932 
		11 0.034637980679243514
		4 4 0.018616007814332914 5 0.4942244635357006 10 0.44983596028607303 
		11 0.037323568363893479
		4 4 0.025268940678649519 5 0.64486153014703429 10 0.31911191879214212 
		11 0.01075761038217413
		4 4 0.025650415043990005 5 0.59314869619042487 10 0.36836805184921517 
		11 0.012832836916369933
		4 4 0.036118105962117071 5 0.72799267215263297 10 0.23363088658827724 
		11 0.002258335296972704
		4 4 0.037949186101177229 5 0.66404212015898612 10 0.29338520983893579 
		11 0.00462348390090081
		3 4 0.059876400754316148 5 0.74174105844743154 10 0.19838254079825229
		3 4 0.058304723569395853 5 0.68348211304650497 10 0.25821316338409916
		3 4 0.11430533400632939 5 0.70020599216529722 10 0.18548867382837345
		3 4 0.10730144541414746 5 0.64911879076240642 10 0.24357976382344609
		3 4 0.20259402994206593 5 0.62928206666234232 10 0.16812390339559172
		3 4 0.18835736530486696 5 0.58947127179099212 10 0.22217136290414091
		3 4 0.31149766777448856 5 0.53972686945578074 10 0.14877546276973078
		3 4 0.29193559288978577 5 0.51091784238815308 10 0.19714656472206116
		3 4 0.44573128887610569 5 0.42803082507894674 10 0.12623788604494759
		3 4 0.42488747202027632 5 0.40654610981723505 10 0.16856641816248866
		3 4 0.54604411125183105 5 0.34079498052597046 10 0.11316090822219849
		3 4 0.51940184057650207 5 0.32727550972587599 10 0.15332264969762191
		4 3 0.0038605325416618953 4 0.68758678484306679 5 0.21882963195827065 
		10 0.089723050657000661
		4 3 0.0013122758956429521 4 0.66453040295985455 5 0.2108796855567365 
		10 0.123277635587766
		4 3 0.047364003250539258 4 0.77618067300050453 5 0.11232165824887666 
		10 0.064133665500079609
		4 3 0.036697947309120314 4 0.76719309614285291 5 0.10679789871270728 
		10 0.089311057835319438
		4 3 0.1224994264077502 4 0.78400854796155262 5 0.050995650682679368 
		10 0.042496374948017765
		4 3 0.12889295960470618 4 0.78211642185728725 5 0.036499582638959395 
		10 0.05249103589904721
		4 3 0.26631569713550229 4 0.70205235088959883 5 0.010833905949254114 
		10 0.02079804602564473
		4 3 0.054581522331593309 4 0.78051423154196631 5 0.11825741695324983 
		10 0.046646829173190567
		4 3 0.0061341269124443407 4 0.70069427570657661 5 0.22714581008008056 
		10 0.066025787300898559
		4 3 0.0071107039869782703 4 0.70536355029389697 5 0.2379034089559123 
		10 0.04962233676321251
		3 4 0.56235599098834399 5 0.35321584080743906 10 0.084428168204216891
		3 4 0.567864498789031 5 0.36809338510384354 10 0.06404211610712543
		3 4 0.5668116254121931 5 0.38477149892428142 10 0.048416875663525427
		3 4 0.47040513157844543 5 0.45746546983718872 10 0.072129398584365845
		3 4 0.45169756153000562 5 0.49224079021990885 10 0.056061648250085472
		3 4 0.44553291133742168 5 0.514427415811607 10 0.040039672850971327
		3 4 0.31454946887755092 5 0.61951629922875096 10 0.065934231893698153
		3 4 0.30730144334217324 5 0.64634164595386556 10 0.046356910703961203
		3 4 0.29155411718954277 5 0.68169681821267125 10 0.026749064597786011
		3 4 0.18434424354984902 5 0.76467536455624985 10 0.050980391893901085
		3 4 0.17651637128668762 5 0.79411001048753049 10 0.029373618225781856
		3 4 0.1637903480902469 5 0.82568092615151556 10 0.010528725758237567
		3 4 0.09439230675104146 5 0.8745708432995869 10 0.031036849949371628
		3 4 0.085648889013119039 5 0.90380712636075211 10 0.010543984626128882
		2 4 0.081406884501925736 5 0.91859311549807421
		3 4 0.04525825724302996 5 0.94088655096832119 10 0.013855191788648868
		3 4 0.044220645598424306 5 0.9540093078372438 10 0.0017700465643319288
		2 4 0.043793390946909143 5 0.95620660905309085
		3 4 0.025452049709830941 5 0.96559090411430215 10 0.0089570461758668608
		3 4 0.024475471706006606 5 0.97180132700407884 10 0.0037232012899145305
		3 4 0.02363622495608619 5 0.97479209583246629 10 0.0015716792114475215
		4 4 0.0088502327515990586 5 0.97697413559102642 6 0.0054016937828725289 
		10 0.008773937874502126
		4 4 0.0085908296686819825 5 0.98133821552004707 6 0.0062714583112230072 
		10 0.0037994965000479265
		4 4 0.0072785537046695624 5 0.98464942368190744 6 0.0070191500986287259 
		7 0.0010528725147943088
		3 5 0.94396887231683391 6 0.0497749288380743 10 0.0062561988450917658
		3 5 0.95185778508450414 6 0.046509499607522861 7 0.0016327153079730707
		3 5 0.94268711352638579 6 0.046723124597136623 7 0.010589761876477638
		3 5 0.82256809654754326 6 0.17470053860671772 7 0.0027313648457389888
		3 5 0.81542687165261196 6 0.17267109148134407 7 0.011902036866043974
		3 5 0.80399786826969777 6 0.1534904975184016 7 0.042511634211900573
		4 4 0.0019226367952432989 5 0.68461127396163635 6 0.30104524471929994 
		7 0.012420844523820387
		4 4 0.0016632334246905775 5 0.68929578462622199 6 0.26736859103420063 
		7 0.041672390914886885
		4 4 0.0013275348679216929 5 0.68976883169205605 6 0.21869229664458351 
		7 0.09021133679543876
		4 4 0.0036011291701357152 5 0.63311207353427268 6 0.3200427296758096 
		7 0.043244067619782008
		4 4 0.0053864348783379647 5 0.64730297524435532 6 0.27551689320613748 
		7 0.071793696671169249
		4 4 0.0027771420737834661 5 0.63797970675891258 6 0.19278248273860257 
		7 0.16646066842870141
		4 4 0.0059662778708412219 5 0.64504463321587524 6 0.26028839093077694 
		7 0.088700697982506613
		4 4 0.0056763562446932947 5 0.65003431993597383 6 0.21680018689409228 
		7 0.12748913692524061
		4 4 0.0064393070380047096 5 0.65073625203253294 6 0.24476996790636896 
		7 0.098054473023093447
		4 4 0.0067139697455348962 5 0.65720606951947269 6 0.19926756954455399 
		7 0.13681239119043856
		4 4 0.0042877854067672229 5 0.63015181148968169 6 0.31168079535872151 
		7 0.053879607744829583
		4 4 0.0036469061110383891 5 0.63137254997010472 6 0.29832913478345929 
		7 0.066651409135397632
		4 4 0.004135195073443761 5 0.62371252573179026 6 0.35532157818999338 
		7 0.016830701004772609
		4 4 0.0046692607493107191 5 0.62607765868296206 6 0.34340429673823475 
		7 0.02584878382949253
		4 4 0.0040436409516631617 5 0.62456701906353751 6 0.36629282677691227 
		7 0.0050965132078870283
		4 4 0.003463798060875661 5 0.62285800426801541 6 0.36517892248584383 
		7 0.0084992751852651354
		4 4 0.0031586175855666128 5 0.62302584514973847 6 0.36052492873704056 
		10 0.013290608527654414
		4 4 0.0034332798548131465 5 0.62403296131199848 6 0.35901426525035185 
		10 0.013519493582836602
		4 4 0.0031891355511635836 5 0.62862592452562982 6 0.32800793395744127 
		10 0.040177005965765289
		4 4 0.0033569848196180396 5 0.62946516334029401 6 0.32367438108071162 
		10 0.043503470759376391
		4 4 0.004684520071821326 5 0.64176394168997786 6 0.27574578620971762 
		10 0.077805752028483249
		4 4 0.0077363242245792755 5 0.65908293995424727 6 0.22880902566748171 
		10 0.10437171015369179
		4 4 0.0052338447909228954 5 0.65262836825687787 6 0.20315861891171541 
		10 0.13897916804048388
		4 4 0.0096742202107670695 5 0.67486076604303769 6 0.1636224962264882 
		10 0.15184251751970709
		4 4 0.0035095749259267373 5 0.64338139672458483 6 0.28445868796727986 
		10 0.068650340382208672
		4 4 0.00457770648693999 5 0.65102617780724781 6 0.22787822379759862 
		10 0.11651789190821354
		3 5 0.62548255920410156 6 0.1430685967206955 10 0.23144884407520294
		4 5 0.54285496372197761 6 0.051728084587067208 10 0.39653620050002597 
		11 0.0088807511909292057
		3 5 0.69668115223469074 6 0.16997024670198926 10 0.13334860106332005
		4 5 0.65271992555130165 6 0.089265280926732735 10 0.25664148152920035 
		11 0.001373311992765367
		4 5 0.57248800193209204 6 0.02746623902395965 10 0.38951703361910256 
		11 0.010528725424845814
		4 5 0.45050736590463869 6 0.0061036086663066053 10 0.50749980647117188 
		11 0.035889218957882836
		4 5 0.42252230998380186 6 0.012359808302706363 10 0.52739757741482762 
		11 0.037720304298664201
		4 5 0.73119706613455893 6 0.035736628217902446 10 0.23125048202492057 
		11 0.0018158236226180496
		4 5 0.63710993825043527 6 0.010116731795094589 10 0.34370947044207467 
		11 0.0090638595123955033
		4 5 0.52918286499085321 6 0.0029449913014876735 10 0.44322882248051448 
		11 0.024643321227144601
		4 4 0.0012970168690708129 5 0.44429692905303486 10 0.50328833181149912 
		11 0.05111772226639523
		3 5 0.31508354291568824 10 0.58347447465284097 11 0.10144198243147082
		4 4 0.0036316472486183343 5 0.73463035399521848 10 0.2582436827060221 
		11 0.0034943160501411702
		1 4 0.0043030442820696123;
	setAttr ".wl[528:680].w"
		3 5 0.66569008116948625 10 0.3222858092763618 11 0.0077210652720823532
		4 4 0.0061036088027328905 5 0.583138768249294 10 0.39201954299226061 
		11 0.018738079955712555
		4 4 0.0074921798776996342 5 0.53043412421223535 10 0.43160142891665787 
		11 0.030472266993407156
		4 4 0.0032349125539767889 5 0.37407492580993768 10 0.54232089246874127 
		11 0.080369269167344271
		4 4 0.014221408503745276 5 0.77000076116528893 10 0.21385519355900023 
		11 0.001922636771965563
		4 4 0.015426871593085329 5 0.72735179537515227 10 0.25409323349778395 
		11 0.003128099533978447
		4 4 0.018234530752512648 5 0.67215992084398746 10 0.30147248983851849 
		11 0.0081330585649814421
		3 4 0.032211794489270612 5 0.80282292357614871 10 0.16496528193458074
		3 4 0.033371481422866112 5 0.76838330983401637 10 0.19824520874311757
		3 4 0.054459447483658295 5 0.82647440662488025 10 0.11906614589146144
		3 4 0.056366828388847941 5 0.79029525798364086 10 0.15333791362751115
		3 4 0.10379187172341156 5 0.78611428716949061 10 0.11009384110709788
		3 4 0.1158007151201314 5 0.74152743263894738 10 0.14267185224092116
		3 4 0.20143434255246562 5 0.69868009761959238 10 0.09988555982794195
		3 4 0.20921645191956914 5 0.66207369154911311 10 0.12870985653131772
		3 4 0.32491033785178752 5 0.58838789778369815 10 0.08670176436451428
		3 4 0.32617684469721814 5 0.56127260860936479 10 0.11255054669341713
		3 4 0.46456091903804364 5 0.44066529809437249 10 0.094773782867583894
		3 4 0.19435416306819142 5 0.7307545597162437 10 0.074891277215564822
		3 4 0.10209811554922249 5 0.81664759529119435 10 0.081254289159583215
		3 4 0.10041962676219225 5 0.84463263501933927 10 0.054947738218468482
		3 4 0.054413671117664507 5 0.85769436506978958 10 0.087891963812545881
		3 4 0.053177691996097565 5 0.88676279783248901 10 0.060059510171413422
		3 4 0.050064850971585889 5 0.91457999434009196 10 0.035355154688322205
		3 4 0.030945297676458556 5 0.87985045701098208 10 0.089204245312559369
		3 4 0.029922942424189768 5 0.91171129765407533 10 0.058365759921734928
		3 4 0.026565957666006175 5 0.94494544931717894 10 0.028488593016814851
		3 4 0.01336690294186477 5 0.88542000872736781 10 0.10121308833076742
		4 4 0.011520561571707978 5 0.92472724577979315 6 0.0024872205274662335 
		10 0.06126497212103265
		4 4 0.0094911119262992994 5 0.96375982360286938 6 0.00389105051842877 
		10 0.022858013952402632
		4 4 0.0024567024830404482 5 0.87804989514461673 6 0.015732051537269781 
		10 0.10376135083507314
		3 5 0.92611581432117451 6 0.031006332602375494 10 0.042877853076449979
		3 5 0.94042877766516242 6 0.043091478966505621 10 0.016479743368331919
		3 5 0.82201876093489146 6 0.11752499157618712 10 0.06045624748892145
		3 5 0.81695277259641119 6 0.15927367060700123 10 0.023773556796587603
		3 5 0.81589990094397313 6 0.17665369644152285 10 0.0074464026145040748
		4 4 0.0028381780972356833 5 0.69921416662869473 6 0.27016097546231865 
		10 0.027786679811750967
		4 4 0.0019378957736612213 5 0.68680858372195419 6 0.30322727455096105 
		10 0.0080262459534235098
		4 4 0.0018616007203754229 5 0.68874647061272931 6 0.30713359336676765 
		7 0.0022583353001275623
		4 4 0.0029297322989819854 5 0.62687112944246226 6 0.35767148110876029 
		10 0.012527657149795443
		4 4 0.0029602501783461735 5 0.62706951827114621 6 0.36749827006137303 
		10 0.0024719614891344334
		4 4 0.0030365453857226208 5 0.62470436692537723 6 0.35837337716792439 
		7 0.013885710520975788
		4 4 0.0041657130913303709 5 0.63935301871945427 6 0.32555123238888328 
		10 0.030930035800332118
		4 4 0.0016479743844118593 5 0.68844128488538481 6 0.24983597104239055 
		10 0.060074769687812779
		3 5 0.79020370819129893 6 0.073884183329735328 10 0.13591210847896579
		4 4 0.0028686961212543698 5 0.8245212451080256 6 0.0086976429609537925 
		10 0.16391241580976623
		4 4 0.013916228063750742 5 0.82075226880204133 10 0.16408026333023046 
		11 0.0012512398039775886
		3 4 0.03164721303915391 5 0.84049744040144569 10 0.12785534655940045
		3 5 0.2554055192381966 10 0.60311282579768932 11 0.14148165496411405
		3 5 0.1907530334816287 10 0.619073767038398 11 0.1901731994799733
		3 5 0.26448461807496276 10 0.60979629471594532 11 0.12571908720909189
		3 5 0.16813915967941284 10 0.60964369773864746 11 0.2222171425819397
		3 5 0.24933241307735443 10 0.61327534914016724 11 0.13739223778247833
		4 5 0.41409934106971208 6 0.014282444678204343 10 0.53986418951125692 
		11 0.031754024740826663
		4 5 0.22746624015451788 6 0.0010833905526474738 10 0.62854963438588951 
		11 0.1429007349069451
		4 5 0.40340276500649991 6 0.0082856489047425149 10 0.56565193846984363 
		11 0.022659647618913897
		3 5 0.16092164334888329 10 0.65102616992514817 11 0.18805218672596852
		4 5 0.35248338675557483 6 0.0021515220563758991 10 0.6115205797127552 
		11 0.033844511475294083
		3 5 0.14836347324197699 10 0.64582283267114804 11 0.20581369408687494
		4 5 0.27312122891567397 6 0.0011444266049481699 10 0.63506523699637785 
		11 0.090669107483000042
		3 5 0.14961471109434102 10 0.63831539864287967 11 0.21206989026277931
		4 5 0.26652932700736498 6 0.0011291676427024457 10 0.63326467351540039 
		11 0.099076831834532211
		3 5 0.18417639755939844 10 0.65146868450241269 11 0.16435491793818893
		3 5 0.29155413185221352 10 0.62650491674259057 11 0.08194095140519593
		3 5 0.23761349134485399 10 0.64618905324307241 11 0.11619745541207359
		4 5 0.38986800557990536 6 0.0011291675753988121 10 0.56838331356990079 
		11 0.040619513274795085
		4 4 0.0040436409799076674 5 0.38677042200400391 10 0.56559091042627752 
		11 0.043595026589810952
		4 4 0.0011444266433180621 5 0.55396354262945668 10 0.43636223724619744 
		11 0.0085297934810279336
		4 4 0.014724956312320351 5 0.62667276255182836 10 0.35368887594669191 
		11 0.0049134051891591944
		3 4 0.0070038911578488242 5 0.67803465120246786 10 0.31496145763968331
		3 4 0.045548181471807718 5 0.76525520423142013 10 0.18919661429677218
		3 4 0.023437858326371262 5 0.80639352817516119 10 0.1701686134984676
		3 4 0.10206759721040726 5 0.82804608345031738 10 0.06988631933927536
		3 4 0.052414741562361797 5 0.88714427086392145 10 0.060440987573716742
		3 4 0.14543374018216262 5 0.83659113232596904 10 0.017975127491868356
		3 4 0.088090330526400973 5 0.89449912476260052 10 0.017410544710998507
		3 4 0.2143587401678908 5 0.7835507738994304 10 0.0020904859326787823
		4 4 0.11606012155048413 5 0.87832455845559509 6 0.0017242694546550201 
		10 0.0038910505392657532
		4 4 0.2382391051895334 5 0.75666438159071336 6 0.0037842373607748854 
		10 0.0013122758589783877
		4 4 0.15132372151745355 5 0.8402075210595854 6 0.0062714582601164385 
		10 0.0021972991628446577
		4 4 0.24870680249416569 5 0.74634927441706023 6 0.0036774242728227526 
		10 0.0012664988159514043
		4 4 0.15571831308142614 5 0.83608759208755012 6 0.0060730907686172382 
		10 0.0021210040624065228
		2 4 0.24342716867585229 5 0.75657283132414777
		3 4 0.13202105379557041 5 0.86659037522088267 6 0.0013885709835469219
		3 4 0.20767529173407048 5 0.78113984552400284 7 0.011184862741926649
		3 4 0.11396963202380404 5 0.87902647666179801 7 0.0070038913143979911
		3 4 0.15649652714277099 5 0.80146486761368618 7 0.042038605243542866
		3 4 0.096620126118956123 5 0.85856412561887319 7 0.044815748262170725
		4 4 0.11062791257734457 5 0.75812924314219798 7 0.12915235826990201 
		8 0.0020904860105554523
		3 4 0.056565193636262605 5 0.81860074941513694 7 0.1248340569486005
		4 4 0.066620885581289771 5 0.59249257379219789 7 0.31667047385122099 
		8 0.024216066775291412
		4 4 0.028213930590685211 5 0.71418325430286933 7 0.25304036743379271 
		8 0.0045624476726528335
		4 4 0.020965897015464984 5 0.37950713290662613 7 0.52053101034159244 
		8 0.078995959736316498
		4 4 0.012130922649177651 5 0.5044632558752441 7 0.44875258249114508 
		8 0.034653238984433225
		4 4 0.0048676282892767828 5 0.25197223204332936 7 0.61399252137530624 
		8 0.12916761829208759
		4 4 0.0032654306927356654 5 0.31786069347956381 7 0.59839779277890404 
		8 0.080476083048796471
		4 4 0.001251239752704044 5 0.16589608224555197 7 0.6077210696583436 
		8 0.22513160834340035
		3 5 0.23907835781574249 7 0.64092469215393066 8 0.11999695003032684
		3 5 0.10760661959648132 7 0.57421225309371948 8 0.31818112730979919
		3 5 0.19142443226910283 7 0.64586860903901766 8 0.16270695869187948
		3 5 0.085297935346498599 7 0.55138475113648733 8 0.36331731351701402
		3 5 0.16144045178414737 7 0.64597543018983095 8 0.19258411802602166
		3 5 0.06033417052649262 7 0.50305943369337902 8 0.43660639578012833
		3 5 0.13546960257693533 7 0.62983138307677777 8 0.23469901434628687
		3 5 0.053360802184060259 7 0.47937742768558539 8 0.46726177013035436
		3 5 0.037170976400375366 7 0.38902875781059265 8 0.57380026578903198
		3 5 0.031052109895158518 7 0.3387655431363355 8 0.63018234696850595
		3 5 0.028961623249361048 7 0.32191959203362236 8 0.64911878471701656
		3 5 0.034027618058540265 7 0.3206073105448356 8 0.64536507139662413
		3 5 0.091554135084152222 7 0.3655451238155365 8 0.54290074110031128
		3 5 0.11883726059524163 7 0.52443731221882484 8 0.35672542718593347
		4 4 0.0015564202425225931 5 0.24005493667009947 7 0.5938963926027776 
		8 0.16449225048460031
		4 4 0.0085297936617536908 5 0.42235446920293129 7 0.50890363400214089 
		8 0.0602121031331741
		4 4 0.0030975813902172715 5 0.37219806855664234 7 0.54682229994524445 
		8 0.077882050107895923
		4 4 0.021057451418418735 5 0.6134432038182438 7 0.35231554967576423 
		8 0.01318379508757324
		4 4 0.01065079767764026 5 0.57300680502220291 7 0.39540701846792442 
		8 0.02093537883223253
		4 4 0.0059967957000047947 5 0.58855573980173503 7 0.38847943254025086 
		8 0.016968031958009319
		4 4 0.026169222274759218 5 0.73496605163617612 7 0.23675898103349113 
		8 0.0021057450555735627
		4 4 0.015884641713266017 5 0.74666971698406348 7 0.23540093234899434 
		8 0.0020447089536762275
		4 4 0.014267185344161461 5 0.77213702644435711 7 0.21158159737223467 
		8 0.0020141908392467046
		3 4 0.036560617659692596 5 0.82874799392184606 7 0.13469138841846129
		3 4 0.033066298935809355 5 0.8594644101689175 7 0.10746929089527313
		3 4 0.03186083898207473 5 0.88929579985708374 7 0.078843361160841563
		3 4 0.063141828383748877 5 0.86140230711095611 7 0.075455864505295026
		3 4 0.056198977562028664 5 0.89523155497645834 7 0.048569467461512993
		3 4 0.051148242676836521 5 0.92515449682077955 7 0.023697260502383927
		3 4 0.11323719879277948 5 0.84190127724703323 7 0.044861523960187319
		3 4 0.10067902280362645 5 0.87739376252754564 7 0.021927214668827921
		3 4 0.090302890725718066 5 0.90533302907584057 7 0.0043640801984414059
		3 4 0.18953230624026979 5 0.78771649323931903 7 0.022751200520411123
		3 4 0.17401388384782085 5 0.82049286823995149 7 0.00549324791222763
		2 4 0.16417181491851807 5 0.83582818508148193
		3 4 0.28476387898841232 5 0.70890362655156014 7 0.0063324944600275414
		2 4 0.27318227291107178 5 0.72681772708892822
		2 4 0.26326390316295911 5 0.73673609683704089
		2 4 0.40205997228622437 5 0.59794002771377563
		2 4 0.39035630226135254 5 0.60964369773864746
		2 4 0.38269627094268799 5 0.61730372905731201
		2 4 0.5224689245223999 5 0.4775310754776001
		2 4 0.51204699277877808 5 0.48795300722122192
		2 4 0.50414282083511353 5 0.49585717916488647
		2 4 0.63390554886774864 5 0.36609445113225136
		2 4 0.62766460693882087 5 0.37233539306117913
		2 4 0.64074158668518066 5 0.35925841331481934
		3 3 0.014007782485292577 4 0.72927444765749694 5 0.25671776985721045
		3 3 0.018402381451503344 4 0.73992522913725844 5 0.24167238941123825
		3 3 0.023498894602993699 4 0.7503623948425755 5 0.2261387105544308
		3 3 0.072846570749131687 4 0.78696878523309799 5 0.14018464401777039
		3 3 0.084336616727237523 4 0.78922713390907007 5 0.12643624936369247
		4 3 0.10408178523030533 4 0.78776226960565399 5 0.1035172025949284 
		10 0.0046387425691123575
		3 3 0.19099717834226695 4 0.7525597018453557 5 0.056443119812377401
		4 3 0.21289387414709532 4 0.73853665831021809 5 0.046097505987939678 
		10 0.0024719615547469497
		4 3 0.24466315729770516 4 0.71738765652949377 5 0.033951322546634806 
		10 0.0039978636261662681;
	setAttr ".wl[681:896].w"
		3 3 0.36098268123833444 4 0.62836652116337999 5 0.010650797598285635
		3 3 0.38930341293189769 4 0.60433357475620175 5 0.0063630123119004026
		4 2 0.0018616006315206974 3 0.41403829174174822 4 0.58066682777351664 
		5 0.0034332798532144011
		3 2 0.026916915701237967 3 0.51970702700153193 4 0.45337605729723007
		3 2 0.036713206645593292 3 0.53694971415958237 4 0.42633707919482439
		3 2 0.046524759555327741 3 0.55016404595287161 4 0.40331119449180064
		3 2 0.13076981902122498 3 0.59464406967163086 4 0.27458611130714417
		3 2 0.14876019511341468 3 0.59626154314692192 4 0.25497826173966343
		3 2 0.16241702195380595 3 0.5964293987090975 4 0.24115357933709652
		3 2 0.32085145715070729 3 0.55660333322746058 4 0.12254520962183213
		3 2 0.33812465508003559 3 0.54905014002956132 4 0.11282520489040304
		4 1 0.018905928957091256 2 0.53287555474580162 3 0.42233921434686827 
		4 0.025879301950238891
		4 1 0.023605705466696457 2 0.54514382645059145 3 0.40987257928035919 
		4 0.02137788880235288
		3 1 0.13824674487113953 2 0.62182039022445679 3 0.23993286490440369
		3 1 0.15078965054138974 2 0.62148470612592555 3 0.22772564333268469
		3 1 0.36789500713348389 2 0.54607462882995605 3 0.086030364036560059
		3 1 0.38603800535202026 2 0.53600364923477173 3 0.077958345413208008
		4 0 0.02517738597457736 1 0.61504537640429346 2 0.35449761597972163 
		3 0.0052796216414076206
		4 0 0.030365452930095918 1 0.62703899251807416 2 0.33936064202798061 
		3 0.0032349125238493193
		3 0 0.15564201540288305 1 0.69820706996013127 2 0.14615091463698573
		3 0 0.16830701137504014 1 0.69715418509108384 2 0.13453880353387604
		3 0 0.38388648843701828 1 0.59890133477133523 2 0.017212176791646574
		3 0 0.40085450374783721 1 0.58640421256056352 2 0.012741283691599272
		2 0 0.62182039022445679 1 0.37817960977554321
		2 0 0.63707941770553589 1 0.36292058229446411
		2 0 0.8299839743967049 1 0.17001602560329512
		2 0 0.84188601845842548 1 0.15811398154157455
		2 0 0.96858167287490637 1 0.031418327125093612
		2 0 0.97370870553586319 1 0.026291294464136753
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		2 0 0.98027008406717298 1 0.019729915932827011
		2 0 0.9743038055784059 1 0.025696194421594081
		2 0 0.87669183783289428 1 0.12330816216710572
		2 0 0.86823834282514967 1 0.13176165717485036
		2 0 0.71227588392126218 1 0.28772411607873788
		2 0 0.70681315660476685 1 0.29318684339523315
		2 0 0.51761655456970468 1 0.48238344543029532
		2 0 0.51697565665768552 1 0.48302434334231448
		3 0 0.30792706287124566 1 0.64721141316856701 2 0.044861523960187319
		3 0 0.31271839258342382 1 0.64454108716749059 2 0.042740520249085576
		3 0 0.12759594239008598 1 0.69752041406868659 2 0.17488364354122748
		3 0 0.13414205410864868 1 0.69810025843828538 2 0.16775768745306599
		4 0 0.025482566493230177 1 0.61577783724758628 2 0.35359730575611875 
		3 0.005142290503064602
		4 0 0.029526207664809675 1 0.62526893761304436 2 0.34169527967855168 
		3 0.0035095750435944068
		3 1 0.41701380845107849 2 0.51786069132906609 3 0.065125500219855456
		3 1 0.43643852418007667 2 0.50591289243231874 3 0.057648583387604604
		3 1 0.21351950188755248 2 0.61087966875552635 3 0.17560082935692115
		3 1 0.23334096372127533 2 0.60514229536056519 3 0.16151674091815948
		3 1 0.24614327779198769 2 0.60094605980893878 3 0.1529106623990735
		3 1 0.087098495469964968 2 0.61368734558950877 3 0.29921415894052622
		3 1 0.095826655626296997 2 0.61644923686981201 3 0.28772410750389099
		4 1 0.010971237178356148 2 0.50505835758630857 3 0.44747082232443286 
		4 0.036499582910902481
		4 1 0.016113527539352673 2 0.52429999288208762 3 0.43050278355747268 
		4 0.029083696021086992
		3 2 0.32399481776352834 3 0.555260543191884 4 0.1207446390445876
		3 2 0.35095751024069255 3 0.54316013646751538 4 0.10588235329179202
		3 2 0.17930877475900611 3 0.59555960588991053 4 0.22513161935108333
		3 2 0.19157702016200157 3 0.59427786758956114 4 0.2141451122484373
		3 2 0.07579156067812115 3 0.57557028960861478 4 0.34863814971326401
		3 2 0.080643928940266896 3 0.57843899295897039 4 0.34091707810076266
		3 2 0.016113527479325103 3 0.49288166670981792 4 0.49100480581085693
		3 2 0.019165332176054477 3 0.50162507878779716 4 0.47920958903614841
		4 3 0.36215762754229641 4 0.62679484016464848 5 0.0065918977218229341 
		7 0.0044556345712321683
		4 3 0.37065689651200484 4 0.61959258855603372 5 0.0046997786030239285 
		7 0.0050507363289375206
		4 3 0.21675441234290929 4 0.73606469166447541 5 0.03007553223717483 
		7 0.017105363755440511
		4 3 0.22636758986008701 4 0.72977798225647605 5 0.023102158379340341 
		7 0.02075226950409657
		4 3 0.10611123394013879 4 0.78748761140764478 5 0.073380632821831243 
		7 0.033020521830385147
		4 3 0.11453422244291173 4 0.78594643463154457 5 0.058335241364950247 
		7 0.041184101560593406
		4 3 0.032639049236767359 4 0.76272219987751688 5 0.1539177608036828 
		7 0.050720990082032902
		4 3 0.037628746681762935 4 0.76810864877457952 5 0.12976272114151594 
		7 0.06449988340214155
		4 3 0.0013885710249295629 4 0.66559852734800695 5 0.26375219846120385 
		7 0.069260703165859694
		4 3 0.0029297322253117875 4 0.68072021514713921 5 0.22815290263409094 
		7 0.088197149993458013
		3 4 0.52874036218942289 5 0.38509194210445707 7 0.086167695706120012
		3 4 0.55008774585956521 5 0.33995574459466527 7 0.10995650954576947
		3 4 0.4322423073071413 5 0.47241932505681605 7 0.095338367636042587
		3 4 0.45624475991361202 5 0.42151522008306952 7 0.12224002000331849
		3 4 0.29813078267969773 5 0.59098190509514437 7 0.11088731222515785
		3 4 0.33118181927231222 5 0.52751963544607705 7 0.1412985452816107
		3 4 0.18004119664492005 5 0.69597924792735655 7 0.12397955542772346
		3 4 0.22401770126872364 5 0.61841763908915637 7 0.15756465964211999
		3 4 0.093720911536799192 5 0.76847486542947796 7 0.13780422303372289
		3 4 0.12750439535832994 5 0.69625390613457427 7 0.17624169850709584
		3 4 0.046616311595406627 5 0.79653619829711098 7 0.15684749010748242
		3 4 0.063172346431635024 5 0.74465553288186637 7 0.19217212068649855
		4 4 0.036087587509385857 5 0.72620737620276155 7 0.23581291757134062 
		8 0.001892118716511986
		3 4 0.073975741863250732 5 0.82055389881134033 7 0.10547035932540894
		3 4 0.15107957681090586 5 0.75289539800073058 7 0.096025025188363519
		3 4 0.12913709878921509 5 0.80079346895217896 7 0.070069432258605957
		3 4 0.25729763316141341 5 0.65648889052503634 7 0.086213476313550197
		3 4 0.22908369855457994 5 0.70658426423990328 7 0.064332037205516737
		3 4 0.20656138581573447 5 0.75028609949988834 7 0.043152514684377183
		3 4 0.3550774534436491 5 0.58774699094326033 7 0.057175555613090595
		3 4 0.32828259101194229 5 0.63189136275770486 7 0.0398260462303529
		3 4 0.30785076606112327 5 0.67002365352493387 7 0.022125580413942806
		3 4 0.45221638174113205 5 0.5118486228006115 7 0.035934995458256506
		3 4 0.43099108659469398 5 0.54805827549143338 7 0.020950637913872583
		3 4 0.41428244615501891 5 0.57869840368915282 7 0.0070191501558282896
		3 4 0.56743723471148255 5 0.41338217489448659 7 0.01918059039403083
		3 4 0.55069810459780377 5 0.44185549267673208 7 0.0074464027254641206
		2 4 0.53759060688046789 5 0.46240939311953205
		4 3 0.002059968015527353 4 0.67295338681879768 5 0.31723506181835726 
		7 0.0077515833473177434
		3 3 0.0011902036860501656 4 0.66340123402297113 5 0.33540856229097865
		2 4 0.64615853566403791 5 0.35384146433596209
		3 3 0.026260776494184093 4 0.75446707150799608 5 0.21927215199781983
		3 3 0.018997482530828957 4 0.74114595187129184 5 0.23985656559787916
		3 3 0.014755474595890048 4 0.73127336263454246 5 0.25397116276956749
		3 3 0.071305411198896509 4 0.786633097727093 5 0.14206149107401048
		3 3 0.063736937465243504 4 0.78446632039199538 5 0.15179674214276118
		3 3 0.064789808803872695 4 0.78481727253781797 5 0.15039291865830928
		3 3 0.16321049265838058 4 0.76772717905654353 5 0.06906232828507583
		3 3 0.16287479809299713 4 0.76789502001121579 5 0.069230181895787057
		3 3 0.1734340488910675 4 0.7622186541557312 5 0.064347296953201294
		3 3 0.29782557432013457 4 0.67856871955363318 5 0.023605706126232247
		3 3 0.31097886371771255 4 0.66839093841377006 5 0.020630197868517386
		3 3 0.33302815570023853 4 0.65101090749873358 5 0.015960936801027881
		3 2 0.0067902648772587013 3 0.45468833386183793 4 0.53852140126090342
		3 2 0.011047531634570878 3 0.4749675598234695 4 0.51398490854195966
		3 2 0.017853055082808975 3 0.49802395515880005 4 0.48412298975839096
		3 2 0.068207830190658569 3 0.57047379016876221 4 0.36131837964057922
		3 2 0.086808575886360165 3 0.58165865269811967 4 0.33153277141552012
		3 2 0.10884260467322621 3 0.59005111895539697 4 0.30110627637137677
		3 2 0.22124056188403723 3 0.58918135480312472 4 0.18957808331283804
		3 2 0.25741970922678276 3 0.57976652055630862 4 0.1628137702169086
		3 2 0.29176775925313353 3 0.56815442002509919 4 0.14007782072176728
		4 1 0.0047608147863222768 2 0.47011521020796887 3 0.47449454223276544 
		4 0.050629432772943447
		4 1 0.01158159782815427 2 0.50763714218952294 3 0.44528877652196441 
		4 0.035492483460358375
		3 1 0.086366064203038329 2 0.61342793246039795 3 0.30020600333656366
		3 1 0.1146562893392975 2 0.62026397987610149 3 0.26507973078460101
		3 1 0.2846265435218811 2 0.58629739284515381 3 0.12907606363296509
		3 1 0.33183794224745206 2 0.56476692662337646 3 0.10339513112917152
		4 0 0.0082551304191553401 1 0.54995040805194506 2 0.42122529956453247 
		3 0.020569161964367099
		4 0 0.016556038959144384 1 0.58878461751983713 2 0.38391699242839239 
		3 0.010742351092626123
		3 0 0.10588235644733213 1 0.69333942294134399 2 0.20077822061132389
		3 0 0.13269245426815071 1 0.6979934469164395 2 0.16931409881540985
		3 0 0.31737239232790293 1 0.64190127617534809 2 0.040726331496749014
		3 0 0.35416188242387597 1 0.61931793843608063 2 0.026520179140043235
		2 0 0.56440068973304902 1 0.43559931026695103
		2 0 0.59604792010641339 1 0.40395207989358661
		2 0 0.78622109869451973 1 0.21377890130548033
		2 0 0.81046768458091267 1 0.18953231541908727
		2 0 0.94744793090173784 1 0.052552069098262176
		2 0 0.95960937143099734 1 0.040390628569002662
		1 0 1
		2 0 0.9329060842625343 1 0.067093915737465648
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1;
	setAttr ".wl[897:1096].w"
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		2 0 0.99049362937563878 1 0.0095063706243612087
		2 0 0.98547341091420626 1 0.014526589085793684
		2 0 0.89556725167583306 1 0.10443274832416696
		2 0 0.88505379367499515 1 0.11494620632500485
		2 0 0.72756542943613023 1 0.27243457056386977
		2 0 0.71805906295776367 1 0.28194093704223633
		2 0 0.5227283239364624 1 0.4772716760635376
		2 0 0.51795224791907524 1 0.48204775208092476
		3 0 0.30324254230669812 1 0.64975966717421141 2 0.046997790519090497
		3 0 0.30383765810667596 1 0.64943921807944482 2 0.046723123813879205
		3 0 0.11813534972273335 1 0.69614709460954516 2 0.18571755566772155
		3 0 0.12184329512481831 1 0.69675744618114011 2 0.18139925869404164
		4 0 0.018844891216685773 1 0.59674983827653449 2 0.37543296569210405 
		3 0.0089723048146756988
		4 0 0.021774623705257651 1 0.60575265143627421 2 0.36539253864729804 
		3 0.007080186211170153
		3 1 0.37805754227979138 2 0.54048979685075427 3 0.081452660869454296
		3 1 0.39678033595114448 2 0.52985428974249527 3 0.073365374306360268
		3 1 0.17360189039701551 2 0.61916534247501664 3 0.20723276712796787
		3 1 0.19288929722042986 2 0.6157625730108448 3 0.19134812976872534
		4 1 0.046753643332156536 2 0.58410010709268601 3 0.36101319141919902 
		4 0.0081330581559583993
		4 1 0.05780117750441275 2 0.59545280240598175 3 0.34203098195786119 
		4 0.0047150381317442869
		4 1 0.0693217352569023 2 0.60427253186231122 3 0.32407110257951355 
		4 0.0023346303012729396
		4 1 0.0023804074264150458 2 0.44823375553001538 3 0.48947891820910816 
		4 0.059906918834461455
		4 1 0.00404364101003514 2 0.46439307646960487 3 0.4785381824611703 
		4 0.053025100059189693
		3 2 0.2689250151652845 3 0.57615012788996289 4 0.15492485694475258
		3 2 0.28194094544473131 3 0.57172502791062063 4 0.14633402664464792
		3 2 0.1428549545152499 3 0.59591059100894361 4 0.26123445447580651
		3 2 0.1561455703356032 3 0.59645991628676776 4 0.24739451337762902
		3 2 0.05329976191148339 3 0.55759518923166995 4 0.3891050488568466
		3 2 0.065690091274155121 3 0.56856642882749975 4 0.36574347989834516
		3 2 0.0083619441765590725 3 0.46301976838098341 4 0.52861828744245754
		3 2 0.012985427996925737 3 0.48244449990511823 4 0.50457007209795601
		4 3 0.32330815779759892 4 0.65864041974244936 5 0.014084076915529485 
		7 0.003967345544422211
		4 3 0.3456778816280936 4 0.64052796214696028 5 0.0096131842359593513 
		7 0.0041809719889867774
		4 3 0.18261997197620602 4 0.75698482144268431 5 0.048432133550582825 
		7 0.011963073030526865
		4 3 0.20170901433971225 4 0.74557106645445714 5 0.038406956404350379 
		7 0.014312962801480254
		4 3 0.078980697710426567 4 0.78800641022610651 5 0.1113145628699183 
		7 0.021698329193548686
		4 3 0.094193942318518034 4 0.78861677205962999 5 0.090470738203428283 
		7 0.026718547418423663
		4 3 0.016891736096731749 4 0.73652247654029235 5 0.21495383417354211 
		7 0.031631953189433841
		4 3 0.023163195354294844 4 0.74911116437448311 5 0.18741130549592813 
		7 0.040314334775293843
		3 4 0.61843289096714726 5 0.339864200723622 7 0.041702908309230735
		3 4 0.64058900595369572 5 0.30553138597530932 7 0.053879608070995004
		3 4 0.4753948169775114 5 0.47396049080029312 7 0.050644692222195462
		3 4 0.49842068552970886 5 0.43504998087882996 7 0.066529333591461182
		3 4 0.3866025747865055 5 0.53833829554411328 7 0.075059129669381233
		3 4 0.59313343629687798 5 0.37616541140901866 7 0.030701152294103376
		4 3 0.010589761738402856 4 0.71892881929076324 5 0.246494235444771 
		7 0.023987183526062841
		4 3 0.0052643627933194343 4 0.69616234399773491 5 0.28245976606727546 
		7 0.016113527141670036
		4 3 0.062897688586117328 4 0.78416113730994941 5 0.13577477406342892 
		7 0.017166400040504334
		4 3 0.045029372522031742 4 0.77450216754202561 5 0.16856642271519032 
		7 0.011902037220752318
		4 3 0.032913711535068446 4 0.76304264297788305 5 0.19819943976028709 
		7 0.0058442057267614773
		4 3 0.13351644420162256 4 0.78059052512293536 5 0.078782326556016621 
		7 0.007110704119425452
		4 3 0.10312046656408377 4 0.78788433936554936 5 0.10528725182198875 
		7 0.0037079422483781337
		3 3 0.084779128432273865 4 0.78886091709136963 5 0.12635995447635651
		4 3 0.22406347492449546 4 0.73128862482913204 5 0.043121998030057139 
		7 0.0015259022163154018
		3 3 0.19620050197540967 4 0.74903487043030748 5 0.054764627594282814
		3 3 0.1751125305891037 4 0.7612726092338562 5 0.0636148601770401
		3 3 0.33939117540912977 4 0.64568550056083174 5 0.014923324030038494
		3 3 0.31439689563058248 4 0.66570533933894604 5 0.019897765030471505
		3 3 0.29884793519467295 4 0.67779050363813054 5 0.023361561167196523
		3 2 0.006851300957569419 3 0.45505454437024895 4 0.53809415467218169
		4 2 0.0048981463506244036 3 0.44220645048988738 4 0.55120165169819502 
		5 0.0016937514612931678
		4 2 0.0048218510114153923 3 0.4417029108529309 4 0.55175096862840711 
		5 0.0017242695072466436
		3 2 0.04715037700850376 3 0.55089646372610157 4 0.40195315926539466
		3 2 0.048004884809310193 3 0.55188829323524569 4 0.40010682195544417
		3 2 0.05490196103266641 3 0.55919736415446786 4 0.38590067481286572
		3 2 0.15091173125935001 3 0.59633784597608674 4 0.25275042276456322
		3 2 0.1647211413168567 3 0.59638361345578395 4 0.23889524522735939
		3 2 0.18884565217562993 3 0.59461356095393836 4 0.21654078687043171
		3 2 0.34453344345092773 3 0.54613566398620605 4 0.10933089256286621
		3 2 0.38063631028885114 3 0.52857250762838881 4 0.090791182082760061
		3 2 0.42581826765699882 3 0.50420385974797499 4 0.069977872595026136
		4 1 0.039642937555244076 2 0.57482260572691002 3 0.374425888758946 
		4 0.0111085679588999
		4 1 0.059830624972376102 2 0.59719235066487475 3 0.3387502750399306 
		4 0.0042267493228184717
		3 1 0.19467459038869767 2 0.61538110329565099 3 0.18994430631565135
		3 1 0.23640802150356738 2 0.60416572385779432 3 0.15942625463863827
		3 1 0.45430686900650386 2 0.49456015044987145 3 0.051132980543624681
		4 0 0.0026703287423921261 1 0.50270847792566931 2 0.45999847311065961 
		3 0.034622720221278956
		3 0 0.058777753044747735 1 0.66715496529953566 2 0.27406728165571659
		3 0 0.079942016602426516 1 0.68264286692972675 2 0.23741511646784669
		3 0 0.24228274280690976 1 0.67803464804512303 2 0.079682609147967196
		3 0 0.27850766932563226 1 0.66237888252813804 2 0.05911344814622968
		2 0 0.49774928397687423 1 0.50225071602312577
		2 0 0.53072404861450195 1 0.46927595138549805
		2 0 0.73241778410726144 1 0.26758221589273856
		2 0 0.7598992955714674 1 0.2401007044285326
		2 0 0.91580071794392814 1 0.084199282056071814
		2 0 0.70402073860168457 1 0.29597926139831543
		2 0 0.89610131597745379 1 0.10389868402254621
		2 0 0.9950102996917578 1 0.0049897003082422491
		2 0 0.99893186848488846 1 0.0010681315151114933
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		2 0 0.99539177543762569 1 0.0046082245623743322
		2 0 0.9266193647178913 1 0.073380635282108711
		2 0 0.90952926196508654 1 0.0904707380349134
		2 0 0.76597237586975098 1 0.23402762413024902
		2 0 0.74352636168975716 1 0.25647363831024284
		2 0 0.55602349507878701 1 0.44397650492121293
		2 0 0.53513389825820923 1 0.46486610174179077
		3 0 0.32399482138445268 1 0.63805599209025488 2 0.037949186525292444
		3 0 0.30933089331775837 1 0.64643320109980262 2 0.044235905582439013
		3 0 0.1214007836893376 1 0.69669641621477341 2 0.18190280009588897
		3 0 0.11729610141062888 1 0.69599450671664642 2 0.18670939187272476
		4 0 0.016357670997187681 1 0.58806745500295321 2 0.38466467342841915 
		3 0.010910200571439958
		4 0 0.017044328121385857 1 0.59058517107631048 2 0.38202488351236119 
		3 0.010345617289942471
		3 1 0.3498435966647207 2 0.55565727585043423 3 0.094499127484845041
		3 1 0.36247806390829146 2 0.54900435548259485 3 0.088517580609113702
		3 1 0.14117647707462311 2 0.62180513143539429 3 0.2370183914899826
		3 1 0.15635919570922852 2 0.62110322713851929 3 0.2225375771522522
		4 1 0.026504921338621777 2 0.55170519290260434 3 0.40276188483532654 
		4 0.019028000923447329
		4 1 0.035721368056384463 2 0.56884108331606387 3 0.38234530775555919 
		4 0.013092240871992459
		3 2 0.37042801468288855 3 0.53373007375806347 4 0.095841911559047949
		3 2 0.40436408224973142 3 0.51606011775180782 4 0.079575799998460706
		4 1 0.0015106431663660497 2 0.43677425354013155 3 0.49681848252880029 
		4 0.064896620764702123
		3 2 0.22864118899825778 3 0.58751811347955807 4 0.18384069752218418
		3 2 0.257511261962522 3 0.57973600297772887 4 0.1627527350597491
		3 2 0.1029983959421874 3 0.58823530551265246 4 0.30876629854516019
		3 2 0.12443732562987003 3 0.5936369940164461 4 0.28192568035368382
		3 2 0.028534370874345846 3 0.52292667845400653 4 0.44853895067164767
		3 2 0.0400244140621362 3 0.54175632384782546 4 0.41821926209003835
		4 2 0.0011596856600987727 3 0.40361639725728204 4 0.59031051204904283 
		5 0.0049134050335763787
		4 2 0.0037232012370351352 3 0.43314259024098201 4 0.56110475866736942 
		5 0.0020294498546134139
		4 3 0.25564965016457358 4 0.70969711098353983 5 0.03167772965130973 
		7 0.0029755092005768302
		4 3 0.2935835664424381 4 0.68180363100387842 5 0.020950637367542137 
		7 0.0036621651861413348
		4 3 0.15870909378052775 4 0.76998549628072843 5 0.061493858637759594 
		7 0.0098115513009842947
		3 3 0.37117569739877421 4 0.61942474534265379 5 0.009399557258571974
		3 2 0.018677043040728758 3 0.50029755290985645 4 0.4810254040494148
		3 2 0.011276417485377679 3 0.47595942330706487 4 0.51276415920755747
		3 2 0.082413980716779398 3 0.57940031393022051 4 0.33818570535300013
		3 2 0.064835587102970188 3 0.56789500790599756 4 0.36726940499103228
		3 2 0.052628366570819422 3 0.55690853128109785 4 0.39046310214808277
		3 2 0.17381551343752405 3 0.59597162616337462 4 0.23021286039910135
		3 2 0.15565727419171818 3 0.59645991628676776 4 0.24788280952151404
		3 2 0.14807354962606581 3 0.59623102556970642 4 0.2556954248042278
		3 2 0.31992064953086824 3 0.55698482522413661 4 0.1230945252449952
		3 2 0.31396964192390442 3 0.55947202444076538 4 0.1265583336353302
		3 2 0.32202640655676135 3 0.55609978073984057 4 0.12187381270339806
		4 1 0.015945678487723627 2 0.52378117745491948 3 0.43099108097520983 
		4 0.029282063082147036
		4 1 0.019012742346556148 2 0.53319598932626067 3 0.42203403855595489 
		4 0.025757229771228331
		4 1 0.0264744037598715 2 0.55167467532385406 3 0.40280766120345196 
		4 0.019043259712822468
		3 1 0.14076447696632857 2 0.62180514070101289 3 0.23743038233265851
		3 1 0.16256961226463318 2 0.62053865194320679 3 0.21689173579216003
		3 1 0.37868315545742448 2 0.54013884872405005 3 0.081177995818525486
		2 1 0.41139850633440178 2 0.52124816955995812;
	setAttr ".wl[1096:1166].w"
		1 3 0.067353324105640114
		4 0 0.032043946230548306 1 0.63051804254119492 2 0.33473716425318484 
		3 0.002700846975071977
		3 0 0.043091480812580754 1 0.64951552654284495 2 0.30739299264457431
		3 0 0.18509193979066699 1 0.69459067740156244 2 0.12031738280777063
		3 0 0.21116960363342768 1 0.68842602801957764 2 0.10040436834699465
		3 0 0.4345006480240462 1 0.55971618226788378 2 0.0057831697080699728
		3 0 0.46579690392546863 1 0.53255512165328445 2 0.0016479744212469585
		2 0 0.67475394383806153 1 0.32524605616193841
		3 0 0.40416572551861435 1 0.58388645979466003 2 0.011947814686725672
		2 0 0.64464789628982544 1 0.35535210371017456
		2 0 0.8486762769323033 1 0.15132372306769673
		2 0 0.87370108256189405 1 0.12629891743810598
		2 0 0.97682154542513766 1 0.023178454574862326
		2 0 0.98770122800300619 1 0.012298771996993833
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		2 0 0.96234073405729381 1 0.037659265942706154
		2 0 0.94500648623329964 1 0.05499351376670035
		2 0 0.82140840323877939 1 0.17859159676122063
		2 0 0.7927367091178894 1 0.2072632908821106
		2 0 0.61379414796829224 1 0.38620585203170776
		2 0 0.58338292191573748 1 0.41661707808426257
		3 0 0.37477683811573215 1 0.60535591502475039 2 0.019867246859517431
		3 0 0.34677653535893554 1 0.62409399196242932 2 0.029129472678635103
		3 0 0.14564735970426559 1 0.69848172815916354 2 0.15587091213657092
		3 0 0.13099869890512975 1 0.69785611781692336 2 0.17114518327794695
		4 0 0.01995880128873324 1 0.6003204500257906 2 0.37151139455598692 
		3 0.00820935412948922
		4 0 0.017288472986458046 1 0.59140916330951721 2 0.38115511409440395 
		3 0.010147249609620766
		3 1 0.34520485482804691 2 0.55805294874231592 3 0.096742196429637134
		3 1 0.3428549740995841 2 0.55924313843814177 3 0.097901887462274073
		3 1 0.12523078918457031 2 0.62134736776351929 3 0.2534218430519104
		3 1 0.13012893691851105 2 0.62163729401882428 3 0.24823376906266464
		4 1 0.016342413106549127 2 0.52506293235510793 3 0.4298008792422941 
		4 0.028793775296048922
		4 1 0.019806210025423057 2 0.53537804087764784 3 0.41986724890719074 
		4 0.024948500189738348
		3 2 0.34015411898838249 3 0.54814983639455961 4 0.11169604461705784
		3 2 0.19967955350875854 3 0.59314870834350586 4 0.2071717381477356
		3 1 0.12843519449234009 2 0.62156099081039429 3 0.25000381469726562
		3 1 0.35664913324005254 2 0.55210191422776811 3 0.091248952532179295
		4 0 0.024704356149142823 1 0.61380941676130973 2 0.35596246107420237 
		3 0.0055237660153451421
		3 0 0.1635767172701145 1 0.69764248437754861 2 0.13878079835233692
		3 5 0.048187990280106556 7 0.44382390875917571 8 0.50798810096071778
		3 5 0.070603498904485237 7 0.49298847823564285 8 0.4364080228598719
		4 4 0.0031280995951571129 5 0.11573968478798254 7 0.53273822700430629 
		8 0.34839398861255411
		4 4 0.01390096953998054 5 0.20749217812882828 7 0.5159380570484936 
		8 0.26266879528269754
		4 4 0.040650035731680294 5 0.34288549040013377 7 0.46521704869102259 
		8 0.15124742517716336
		4 4 0.10266269819932206 5 0.50762188812808606 7 0.32658884172580271 
		8 0.063126571946789112
		4 4 0.18573280753792507 5 0.68984512932944753 7 0.11955443502468388 
		8 0.0048676281079435028
		3 4 0.24139771995845855 5 0.721461821772727 7 0.037140458268814409
		3 4 0.32280459473926537 5 0.67026780943415443 7 0.0069275958265802573
		2 4 0.34674602746963501 5 0.65325397253036499
		3 4 0.39537651690770209 5 0.60294499062699469 6 0.0016784924653032562
		2 4 0.3923247041605501 5 0.6076752958394499
		3 4 0.32956436330148731 5 0.66858929504643316 10 0.0018463416520795766
		3 4 0.24834057781227148 5 0.73040360484422595 10 0.021255817343502556
		3 4 0.15034714341163635 5 0.77344930171966553 10 0.07620355486869812
		4 4 0.085938808781027345 5 0.68599985017534792 10 0.22322423101257227 
		11 0.0048371100310525246
		4 4 0.030792705141143777 5 0.46425574153185373 10 0.46234836313224653 
		11 0.042603190194755974
		4 4 0.0065156024659085579 5 0.27695124851346603 10 0.61249714005976397 
		11 0.10403600896086156
		4 4 0.0017090104583986493 5 0.18905928801394734 10 0.62609291309897941 
		11 0.18313878842867459
		3 5 0.11779964627474809 10 0.5977416590024407 11 0.28445869472281116
		3 5 0.090852217239919555 10 0.56700999389603723 11 0.34213778886404317
		3 5 0.0823834582275354 10 0.5571984441131933 11 0.3604180976592713
		3 5 0.09214923187534392 10 0.58429846971115207 11 0.32355229841350397
		3 5 0.11409171095627116 10 0.60720224093202113 11 0.27870604811170768
		4 4 0.010299839847630563 5 0.67859922765177971 6 0.11665522122463327 
		10 0.1944457112759565;
	setAttr -s 12 ".pm";
	setAttr ".pm[0]" -type "matrix" 0 -0 -1 -0 0.99799027986901856 -0.063367194090933054 -0 0
		 -0.063367194090933054 -0.99799027986901867 -0 0 -95.559524140488392 8.3529922361861715 -3.4314998759166221e-17 1;
	setAttr ".pm[1]" -type "matrix" 0 -0 -1 -0 0.98220797016103401 0.18779644126591369 -0 -0
		 0.18779644126591374 -0.98220797016103401 0 -0 -98.179537472967525 -16.686798167121658 4.3202194641745812e-16 1;
	setAttr ".pm[2]" -type "matrix" 0 -0 -1 -0 0.99176140629857179 0.12809884065314414 -0 -0
		 0.1280988406531442 -0.99176140629857179 0 -0 -105.79112581470955 -10.312733827340182 2.4642770704620008e-16 1;
	setAttr ".pm[3]" -type "matrix" 0 -0 -1 -0 0.99804167658749499 -0.062552472328609804 -0 0
		 -0.062552472328609748 -0.99804167658749499 0 0 -112.93116808215187 11.337483986926584 1.2350709678255032e-16 1;
	setAttr ".pm[4]" -type "matrix" 0 -7.8457562571503513e-06 -0.99999999996922206 -0
		 0.98641974755132822 -0.16424396987138712 1.2886181543573101e-06 0 -0.16424396987644216 -0.98641974752096839 7.7392089065275019e-06 0
		 -119.65995581271704 23.693152323860112 -0.00018589069810239194 1;
	setAttr ".pm[5]" -type "matrix" -1.8369095133075878e-13 1.5897534116537124e-11 -1 -0
		 0.98439676970875678 -0.17596306370077874 -2.9782035882479106e-12 0 -0.17596306370077869 -0.984396769708757 -1.5617158413075801e-11 0
		 -138.80815577827528 25.345680206388408 4.2901809001282565e-10 1;
	setAttr ".pm[6]" -type "matrix" -6.6158600073637137e-12 1.4456684603152542e-11 -1 -0
		 0.97116051578906692 0.23842661884175731 -2.9782035882479102e-12 -0 0.23842661884175742 -0.97116051578906704 -1.5617158413075794e-11 -0
		 -148.02413413726134 -37.954183218738514 4.2901649057184837e-10 1;
	setAttr ".pm[7]" -type "matrix" 0.98722325285369872 -0.045885930500282487 0.15259334981277803 -0
		 -0.15258975017460899 0.0036018072449419116 0.98828305415312145 0 -0.045897899370362635 -0.99894019258747058 -0.0034459348070639737 -0
		 20.834526686610335 -2.1993972353802893 -144.81073304490477 1;
	setAttr ".pm[8]" -type "matrix" 0.57603356970603825 -0.032592100671480384 0.81677602899787582 -0
		 -0.81709064454000069 -0.051578494511193576 0.57419729841681266 0 0.023413781773248543 -0.99813697150129566 -0.05634164485791858 -0
		 106.43028049579613 5.4729235446178173 -98.116150068235385 1;
	setAttr ".pm[9]" -type "matrix" 0.60649254765415761 -0.029307966917277328 0.79454882336779309 -0
		 -0.79463176670251312 -0.056235375135710391 0.60448154473944782 0 0.026965626030396646 -0.99798728732310105 -0.057395377464279113 -0
		 93.385259004106871 6.0267579735113301 -101.69680888390984 1;
	setAttr ".pm[10]" -type "matrix" 0.98722325285135626 -0.045885930531461817 0.15259334981855666 -0
		 0.15258975018048893 -0.0036018072452173393 -0.98828305415221207 0 0.04589789940119781 0.99894019258603728 0.0034459348118278778 -0
		 -20.834547706916286 2.1994343628065227 144.81067317362968 1;
	setAttr ".pm[11]" -type "matrix" 0.57603356970190278 -0.032592100702963533 0.81677602899953605 -0
		 0.81709064454343117 0.051578494510997296 -0.57419729841194778 0 -0.023413781755254815 0.99813697150027758 0.056341644883428618 -0
		 -106.42986716562406 -5.4728614336200669 98.115865171166732 1;
	setAttr ".gm" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1;
	setAttr -s 12 ".ma";
	setAttr -s 12 ".dpf[0:11]"  4 4 4 4 4 4 4 4 4 4 4 4;
	setAttr -s 12 ".lw";
	setAttr -s 12 ".lw";
	setAttr ".mi" 5;
	setAttr ".ucm" yes;
	setAttr -s 12 ".ifcl";
	setAttr -s 12 ".ifcl";
createNode phong -n "skeldarTexture_MainHero_Cape";
	rename -uid "24C104CC-48FF-1142-9F73-24A9D291D3B6";
	addAttr -ci true -sn "skeldarTexture" -ln "skeldarTexture" -dt "string";
	setAttr ".dc" 1;
	setAttr ".sc" -type "float3" 0.2 0.2 0.2 ;
	setAttr ".rfl" 0;
	setAttr ".skeldarTexture" -type "string" "MainHero/MainHero_Cape_Color.jpg";
createNode file -n "MainHero_Cape_color";
	rename -uid "C51EC283-4CAF-399D-F583-EBBB6625FEF0";
	addAttr -ci true -sn "skeldarAssetImage" -ln "skeldarAssetImage" -dt "string";
	setAttr ".ftn" -type "string" "MainHero/MainHero_Cape_Color.jpg";
	setAttr ".cs" -type "string" "sRGB";
	setAttr ".ifr" yes;
	setAttr ".skeldarAssetImage" -type "string" "MainHero/MainHero_Cape_Color.jpg";
createNode place2dTexture -n "MainHero_Cape_color_place2d";
	rename -uid "28F1BDE9-4747-C2D4-B5D2-3AA24B6BB478";
createNode shadingEngine -n "skeldarTexture_MainHero_CapeSG";
	rename -uid "7B742BF4-47B7-AFCF-FA02-20AFB1BA0B55";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo1";
	rename -uid "88F1ADE3-42FD-16E1-C1C3-84B13B45FB9D";
createNode file -n "MainHero_Cape_normal";
	rename -uid "11906DA8-4F53-0DD3-C7B0-E5A3FEE0A820";
	addAttr -ci true -sn "skeldarAssetImage" -ln "skeldarAssetImage" -dt "string";
	setAttr ".ail" yes;
	setAttr ".ftn" -type "string" "MainHero/MainHero_Cape_Normal.jpg";
	setAttr ".cs" -type "string" "Raw";
	setAttr ".ifr" yes;
	setAttr ".skeldarAssetImage" -type "string" "MainHero/MainHero_Cape_Normal.jpg";
createNode place2dTexture -n "MainHero_Cape_normal_place2d";
	rename -uid "D6CE682A-4ACD-95E2-04A4-608F85850D70";
createNode bump2d -n "MainHero_Cape_bump";
	rename -uid "608BDE84-40B4-8D8E-14EB-24A4B632F03A";
	setAttr ".bi" 1;
createNode dagPose -n "bindPose1";
	rename -uid "14244108-488B-BC38-7DC4-078F0428D089";
	setAttr -s 288 ".wm";
	setAttr -s 288 ".xm";
	setAttr ".xm[0]" -type "matrix" "xform" 1 1 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
		 0 0 0 0 0 0 0 0 0 0 1 -0.70710678118654757 0 0 0.70710678118654757 1 1 1 no;
	setAttr ".xm[1]" -type "matrix" "xform" 1 1 1 -1.5707963267948966 -1.5073866484408736
		 1.5707963267948966 0 -3.4314998759166215e-17 -2.2808661460876465 95.896781921386719 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[2]" -type "matrix" "xform" 0.99999999999999978 0.99999999999999989 1 -8.4954340412815775e-19
		 3.7879761270054613e-18 -0.25232786692436704 0 3.6770534515381001 7.1054273576010019e-15
		 -4.6633694517662434e-16 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[3]" -type "matrix" "xform" 1.0000000000000002 1.0000000000000002 1 -1.526598595380997e-19
		 3.8327957393595285e-18 0.060466399756961373 0 6.7950572967529155 1.7763568394002505e-14
		 1.8559423937125809e-16 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000002 1 no;
	setAttr ".xm[4]" -type "matrix" "xform" 1.0000000000000002 1.0000000000000002 1 1.3459375357916401e-18
		 3.7858793145414413e-18 0.19104512581130384 0 7.2382278442382812 -1.9539925233402755e-14
		 1.2292061026364971e-16 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999978 1 no;
	setAttr ".xm[5]" -type "matrix" "xform" 1 0.99999999999999989 1 7.8457562572308448e-06
		 -4.1750609512244074e-14 0.10239818677280667 0 8.5238933563232422 -7.1054273576010019e-15
		 2.5229931328786502e-16 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999978 1 no;
	setAttr ".xm[6]" -type "matrix" "xform" 1.0000000000000002 1.0000000000000002 1 -7.8452173436827024e-06
		 9.3303177584585829e-08 0.011892487809488461 0 19.439800262451158 -1.7817309228007616e-07
		 8.1130192624775943e-13 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000002
		 1 no;
	setAttr ".xm[7]" -type "matrix" "xform" 1 1 1 -9.2915892070507301e-18 7.0177144030457207e-17
		 -0.41762943546079279 0 11.887765884399442 1.0658141036401503e-14 1.5994409772213136e-15 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978 0.99999999999999978
		 1 no;
	setAttr ".xm[8]" -type "matrix" "xform" 1 0.99999999999999989 1 -1.7098080609365499e-06
		 3.1265086895115411e-16 0.033397375038360995 0 5.1102595329284384 -6.3948846218409017e-14
		 -4.1190754660973504e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[9]" -type "matrix" "xform" 0.99999999999999989 1.0000000000000002 1 1.6732006206635733e-06
		 -3.5198750386794149e-07 0.20734807648447118 0 4.9129710197448446 -4.9737991503207013e-14
		 2.0180004314720307e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000002
		 1 no;
	setAttr ".xm[10]" -type "matrix" "xform" 1.0000000136636242 1.0000004608136666 0.99999993036315427 1.0404163033987612
		 -0.18447807377468742 -3.0913798887770025 0 0.056088574230670929 -7.7651424407958984
		 8.5086374282836914 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 0.99999999999999978 1 no;
	setAttr ".xm[11]" -type "matrix" "xform" 0.99999958505380826 0.99999980151271572
		 1.0000005199860165 -0.21965192169800699 0.12956107761832006 0.10217566133211715 0 8.063633918762207
		 -0.00010087896953336895 2.3223071821121266e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 0.99999998633637599 0.99999953918654583 1.0000000696368505 no;
	setAttr ".xm[12]" -type "matrix" "xform" 1.0000003991821611 0.99999983449276975 0.99999925864865846 -0.17569205407035354
		 0.12029329794141412 -0.013046419392893843 0 7.9704608917236328 4.8094818339450285e-05
		 -7.4182394200761337e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000004149463639
		 1.0000001984873237 0.99999948001425387 no;
	setAttr ".xm[13]" -type "matrix" "xform" 1.0000002881431016 0.99999953782604278 1.0000007445472827 -0.12257484300043199
		 -0.02755037686111032 -0.038010812404419107 0 7.8967013359069824 -4.2354731704108417e-06
		 -2.8776928502338706e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999960081799821
		 1.0000001655072577 1.0000007413518912 no;
	setAttr ".xm[14]" -type "matrix" "xform" 0.99999964467575486 1.0000000942569844 0.99999911415453835 -0.09230468157767216
		 -0.055524335436134227 0.03631828446061066 0 3.8157947063446045 -3.3458149118814617e-05
		 -9.7407728389953263e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999971185698144
		 1.0000004621741707 0.99999925545327162 no;
	setAttr ".xm[15]" -type "matrix" "xform" 0.99999980683837986 1.0000000633689805 1.0000002455934951 -0.11469450417705483
		 0.023057791455009604 -0.25226821438801383 0 3.2940549850463867 9.2470172603498213e-06
		 7.0834298639965709e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000003553243715
		 0.99999990574302444 1.0000008858462464 no;
	setAttr ".xm[16]" -type "matrix" "xform" 1.0000002089691349 1.0000002789493001 0.99999984774004602 0.86793791071419202
		 -0.10900223060853179 -3.1114397793971413 0 -1.626895546913147 -10.453054428100586
		 7.5823135375976562 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 0.99999999999999978 1 no;
	setAttr ".xm[17]" -type "matrix" "xform" 1.0000000853686615 0.99999977959627095 0.99999963560984673 0.024422175684729593
		 0.092725676808059196 0.089504549736550074 0 7.8768229484558105 -5.217882790020667e-05
		 2.989423464327956e-08 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999979103090875
		 0.99999972105077772 1.0000001522599771 no;
	setAttr ".xm[18]" -type "matrix" "xform" 0.99999972968543871 0.99999998376449262
		 0.99999999868625478 -0.025249149877274276 0.076471357858729327 0.014684257126258083 0 7.9874024391174316
		 4.3432225993456086e-07 -3.4611461160238832e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 0.99999991463134585 1.0000002204037777 1.0000003643902859 no;
	setAttr ".xm[19]" -type "matrix" "xform" 0.99999988155606456 0.99999975296240451
		 1.0000008863483389 -0.055833533479365052 0.00439424943866926 -0.027620379087787771 0 7.9964981079101562
		 -6.2620216340292245e-05 2.1725551050622016e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1.0000002703146345 1.0000000162355076 1.0000000013137453 no;
	setAttr ".xm[20]" -type "matrix" "xform" 1.000000213024886 1.0000002117910964 0.99999969342286921 -0.060098524979908086
		 -0.025310522266742144 -0.016474297264294616 0 3.9977571964263916 4.8557652917224914e-05
		 2.2929029000806622e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000001184439495
		 1.0000002470376566 0.99999911365244665 no;
	setAttr ".xm[21]" -type "matrix" "xform" 1.0000000129847288 1.0000002067777423 0.99999972107751112 -0.075543091079464053
		 -0.02732325184275014 -0.016437419143535751 0 3.904865026473999 -1.7536332279632916e-06
		 -6.5503363657626323e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999978697515945
		 0.99999978820894841 1.0000003065772247 no;
	setAttr ".xm[22]" -type "matrix" "xform" 0.99999963305299555 0.99999951633173412
		 1.0000000672388516 -0.095961149524460387 -0.0080342534875489802 0.047682613547363452 0 3.8179202079772949
		 -5.1512070058379322e-05 -7.1929125624592416e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 0.99999998701527137 0.99999979322230048 1.0000002789225666 no;
	setAttr ".xm[23]" -type "matrix" "xform" 1.0000000861384413 1.0000005189582999 1.0000000918540259 -0.13265571783582605
		 -0.014051365353516358 -0.14566438505587062 0 3.259160041809082 5.3730229410575703e-05
		 1.3024488907831255e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000003669471391
		 1.0000004836684999 0.99999993276115295 no;
	setAttr ".xm[24]" -type "matrix" "xform" 0.99999967639587672 0.99999976690346493
		 1.0000004765217656 0.66175943505796342 -0.059814595544739411 -3.1396075826776992 0 -1.8284416198730469
		 -12.733335494995117 5.7649660110473633 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 0.99999999999999978 1 no;
	setAttr ".xm[25]" -type "matrix" "xform" 1.0000004758979857 1.0000004378477123 0.99999951517785768 -0.034925172702490161
		 0.079194074282414623 0.12982146916249254 0 7.8899955749511719 3.8230373320402578e-05
		 -3.9594565350853372e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000003236042281
		 1.0000002330965894 0.99999952347846144 no;
	setAttr ".xm[26]" -type "matrix" "xform" 0.99999960978914959 0.9999992944887891 0.99999989622629437 -0.041808469235856509
		 0.047325973619267027 0.015113867503031229 0 7.9601383209228516 -0.00010057457984657958
		 -1.0651987395249307e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.9999995241022408
		 0.99999956215247943 1.0000004848223774 no;
	setAttr ".xm[27]" -type "matrix" "xform" 1.0000004517183361 1.0000004706656143 1.0000002211961432 -0.041563937210172978
		 -0.0016262379360561568 -0.043243268491253158 0 7.966033935546875 0.00011457497021183372
		 8.6721729530836456e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000003902110026
		 1.0000007055117086 1.0000001037737163 no;
	setAttr ".xm[28]" -type "matrix" "xform" 1.000000132412397 1.0000003663556953 0.99999932352182386 -0.034585460346460151
		 -0.015953428475660801 -0.032056608211448276 0 3.8977425098419189 -9.9935903563164175e-05
		 7.5752927841676865e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999954828186799
		 0.99999952933460723 0.99999977880390578 no;
	setAttr ".xm[29]" -type "matrix" "xform" 0.9999995153462814 0.99999964354677284 1.0000010026703099 -0.043130735761930973
		 -0.017396824960693592 0.0064907652503066269 0 3.8001785278320312 9.4749317213427275e-05
		 -3.3255398648179835e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999986758762049
		 0.99999963364443889 1.0000006764786338 no;
	setAttr ".xm[30]" -type "matrix" "xform" 1.000000509816666 0.99999970176864683 0.99999922381349093 -0.05781286036134773
		 -0.038767253742460581 -0.14155570143859264 0 3.2524940967559814 -3.8756097637815401e-05
		 6.6203961068822537e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000004846539534
		 1.0000003564533542 0.99999899733069542 no;
	setAttr ".xm[31]" -type "matrix" "xform" 1.0000002366126879 0.99999983879954502 0.99999998113744559 0.30508947875031639
		 -0.0095128938116177553 3.1256851359179625 0 -2.6397631168365479 -14.457218170166016
		 3.3344323635101318 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 0.99999999999999978 1 no;
	setAttr ".xm[32]" -type "matrix" "xform" 0.99999933725312096 1.0000002082540969 0.99999963288931493 0.00091940472529811429
		 0.015706206650910489 0.13357090983935876 0 7.5831394195556641 8.0279160101781599e-06
		 9.0241519501432776e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999976338736807
		 1.000000161200481 1.0000000188625549 no;
	setAttr ".xm[33]" -type "matrix" "xform" 1.000000438864868 0.99999997866173773 1.0000000046860582 -0.00020287912444583544
		 0.031163142171324092 0.065968303652569699 0 7.508265495300293 5.3563911933451891e-05
		 -9.1907886599074118e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000006627473184
		 0.99999979174594655 1.0000003671108197 no;
	setAttr ".xm[34]" -type "matrix" "xform" 0.99999946332192391 1.0000000113062715 0.99999993975579071 -0.00047221101264179304
		 -0.0070158589771446974 -0.033521307288404127 0 7.4320716857910156 -5.6038734328467399e-05
		 6.6959573814528994e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999956113532462
		 1.0000000213382627 0.99999999531394179 no;
	setAttr ".xm[35]" -type "matrix" "xform" 1.000000972127137 0.99999953045168122 1.0000001381091332 -0.00043015396791162966
		 -0.017426036430759146 0.01924514180534441 0 3.5872504711151123 -3.751937038032338e-05
		 -8.4412722571869381e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000005366783642
		 0.99999998869372864 1.000000060244213 no;
	setAttr ".xm[36]" -type "matrix" "xform" 0.99999931372086326 1.0000005619515235 1.000000771964596 0.00032629952175497505
		 -0.016159130763561794 -0.12478818836722358 0 3.0781605243682861 3.509807720547542e-05
		 5.927326583332615e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999902787380801
		 1.0000004695485392 0.99999986189088585 no;
	setAttr ".xm[37]" -type "matrix" "xform" 1.0000004912322458 1.0000000774821109 1.0000002923980276 -0.00031637849383656254
		 0.010065608791727026 -3.1349818289996114 0 -3.2649507522583008 -15.080120086669922
		 0.04471781849861145 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 0.99999999999999978 1 no;
	setAttr ".xm[38]" -type "matrix" "xform" 0.99999929986874558 0.99999954129372837
		 0.99999978308004711 -0.0012341964785451533 -0.013143541884371985 0.1062314907337025 0 7.1878533363342285
		 -6.5408603404648602e-05 6.0375023167580366e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 0.99999950876799559 0.99999992251789505 0.99999970760205792 no;
	setAttr ".xm[39]" -type "matrix" "xform" 1.0000006122946239 1.0000007291133415 0.99999993635802931 -0.00012624183385466568
		 -0.004375280534279543 0.066812869332096528 0 7.1769146919250488 8.690755203133449e-05
		 3.4712326169028529e-07 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000007001317446
		 1.0000004587064821 1.00000021692 no;
	setAttr ".xm[40]" -type "matrix" "xform" 0.99999938431201751 0.9999998981096786 0.99999949762359208 7.6023424723175941e-05
		 0.00062337259752255321 -0.0268137577895728 0 7.1821079254150391 -5.6060049246298149e-05
		 4.4236230678507127e-07 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999938770575103
		 0.99999927088719009 1.0000000636419748 no;
	setAttr ".xm[41]" -type "matrix" "xform" 0.99999981615442102 0.99999944881175862
		 1.0000003174218124 3.4579154215691096e-05 0.0063243123049306514 -0.03426556718279055 0 3.5947635173797607
		 5.2269097068347037e-05 5.5388909458997659e-08 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1.0000006156883616 1.0000001018903317 1.0000005023766603 no;
	setAttr ".xm[42]" -type "matrix" "xform" 1.0000008720957649 0.99999981197730925 1.0000006176538117 -5.7324508237774215e-05
		 0.010279702888481863 -0.03390026656583537 0 3.5913500785827637 -3.4510801924625412e-05
		 -1.4929982583566925e-08 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000001838456127
		 1.0000005511885453 0.99999968257828842 no;
	setAttr ".xm[43]" -type "matrix" "xform" 0.99999919844786744 1.0000006041441398 0.99999967388745148 -0.00013647129720274249
		 0.0071543686942295744 -0.028388836449252636 0 3.5071897506713867 1.2338877240836155e-05
		 5.4095767154649366e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999912790499557
		 1.0000001880227261 0.99999938234656982 no;
	setAttr ".xm[44]" -type "matrix" "xform" 1.0000005616685672 0.99999978851823934 0.99999944120668194 -5.7433086771795543e-05
		 0.0056101124065075329 0.014778671368716956 0 3.4312288761138916 -7.8123339335434139e-06
		 -6.8073818511038553e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.000000801552775
		 0.99999939585622521 1.0000003261126549 no;
	setAttr ".xm[45]" -type "matrix" "xform" 0.99999952105123846 0.999999698176257 1.0000004372974778 2.6323984840608497e-05
		 -0.026872836064100323 -0.068508076260551165 0 2.9122483730316162 -4.4026514842698816e-06
		 1.7287777609453769e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999943833174831
		 1.0000002114818054 1.0000005587936303 no;
	setAttr ".xm[46]" -type "matrix" "xform" 1.0000002366126877 0.99999983879954513 0.99999998113744581 -0.30508947951153198
		 0.0095129416579632607 3.1256851359107216 0 -2.6397628784179688 -14.457218170166016
		 -3.3344326019287109 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 0.99999999999999978 1 no;
	setAttr ".xm[47]" -type "matrix" "xform" 0.99999933725312096 1.0000002082540966 0.99999963288931504 -0.00091940472529805238
		 -0.015706206650910565 0.13357090983935882 0 7.5831394195556641 8.0279160101781599e-06
		 -9.0241519501432776e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999976338736829
		 1.000000161200481 1.0000000188625546 no;
	setAttr ".xm[48]" -type "matrix" "xform" 1.0000004388648682 0.99999997866173784 1.0000000046860582 0.00020287912444680301
		 -0.031163142171324137 0.065968303652569685 0 7.508265495300293 5.3563911933451891e-05
		 9.1907886599074118e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000006627473184
		 0.99999979174594678 1.0000003671108197 no;
	setAttr ".xm[49]" -type "matrix" "xform" 0.99999946332192413 1.0000000113062715 0.99999993975579082 0.0004722110126410141
		 0.0070158589771446705 -0.033521307288404148 0 7.4320716857910156 -5.6038734328467399e-05
		 -6.6959573814528994e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.9999995611353244
		 1.0000000213382627 0.99999999531394179 no;
	setAttr ".xm[50]" -type "matrix" "xform" 1.000000972127137 0.999999530451681 1.000000138109133 0.00043015396791165139
		 0.017426036430759177 0.019245141805344441 0 3.5872504711151123 -3.751937038032338e-05
		 8.4412722571869381e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.000000536678364
		 0.99999998869372864 1.0000000602442127 no;
	setAttr ".xm[51]" -type "matrix" "xform" 0.99999931372086337 1.0000005619515235 1.0000007719645962 -0.00032629952175502569
		 0.016159130763561822 -0.12478818836722359 0 3.0781605243682861 3.509807720547542e-05
		 -5.927326583332615e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999902787380801
		 1.0000004695485394 0.99999986189088608 no;
	setAttr ".xm[52]" -type "matrix" "xform" 0.9999996763958765 0.99999976690346493 1.0000004765217654 -0.66175943496280254
		 0.059814643397044835 -3.1396075826720109 0 -1.8284412622451782 -12.733335494995117
		 -5.7649664878845215 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 0.99999999999999978 1 no;
	setAttr ".xm[53]" -type "matrix" "xform" 1.0000004758979857 1.0000004378477123 0.99999951517785757 0.034925172702489821
		 -0.07919407428241422 0.12982146916249265 0 7.8899955749511719 3.8230373320402578e-05
		 3.9594565350853372e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000003236042283
		 1.0000002330965894 0.99999952347846166 no;
	setAttr ".xm[54]" -type "matrix" "xform" 0.99999960978914937 0.99999929448878921
		 0.99999989622629448 0.0418084692358568 -0.047325973619267159 0.015113867503030976 0 7.9601383209228516
		 -0.00010057457984657958 1.0651987395249307e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 0.9999995241022408 0.99999956215247943 1.0000004848223776 no;
	setAttr ".xm[55]" -type "matrix" "xform" 1.0000004517183361 1.000000470665614 1.000000221196143 0.041563937210173325
		 0.0016262379360563238 -0.043243268491252831 0 7.966033935546875 0.00011457497021183372
		 -8.6721729530836456e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000003902110028
		 1.0000007055117086 1.0000001037737163 no;
	setAttr ".xm[56]" -type "matrix" "xform" 1.0000001324123968 1.0000003663556951 0.99999932352182375 0.034585460346459901
		 0.015953428475660555 -0.03205660821144838 0 3.8977425098419189 -9.9935903563164175e-05
		 -7.5752927841676865e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999954828186799
		 0.99999952933460745 0.999999778803906 no;
	setAttr ".xm[57]" -type "matrix" "xform" 0.99999951534628151 0.99999964354677306
		 1.0000010026703101 0.043130735761930654 0.01739682496069362 0.0064907652503066685 0 3.8001785278320312
		 9.4749317213427275e-05 3.3255398648179835e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 0.99999986758762072 0.99999963364443911 1.0000006764786338 no;
	setAttr ".xm[58]" -type "matrix" "xform" 1.0000005098166658 0.99999970176864617 0.99999922381349071 0.057812860361347806
		 0.038767253742460213 -0.14155570143859289 0 3.2524940967559814 -3.8756097637815401e-05
		 -6.6203961068822537e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000004846539534
		 1.0000003564533539 0.99999899733069519 no;
	setAttr ".xm[59]" -type "matrix" "xform" 1.0000002089691351 1.0000002789493001 0.99999984774004569 -0.86793790926290948
		 0.10900227843917977 -3.1114397792392614 0 -1.6268950700759888 -10.453054428100586
		 -7.5823135375976562 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 0.99999999999999978 1 no;
	setAttr ".xm[60]" -type "matrix" "xform" 1.0000000853686617 0.99999977959627107 0.99999963560984695 -0.024422175684729836
		 -0.092725676808059113 0.089504549736550337 0 7.8768229484558105 -5.217882790020667e-05
		 -2.989423464327956e-08 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999979103090852
		 0.99999972105077772 1.0000001522599775 no;
	setAttr ".xm[61]" -type "matrix" "xform" 0.99999972968543882 0.9999999837644924 0.99999999868625478 0.025249149877274203
		 -0.076471357858729425 0.014684257126257828 0 7.9874024391174316 4.3432225993456086e-07
		 3.4611461160238832e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999991463134563
		 1.0000002204037775 1.0000003643902857 no;
	setAttr ".xm[62]" -type "matrix" "xform" 0.99999988155606467 0.99999975296240451
		 1.0000008863483389 0.055833533479364934 -0.0043942494386692461 -0.027620379087787854 0 7.9964981079101562
		 -6.2620216340292245e-05 -2.1725551050622016e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1.0000002703146342 1.0000000162355078 1.0000000013137453 no;
	setAttr ".xm[63]" -type "matrix" "xform" 1.000000213024886 1.0000002117910964 0.99999969342286932 0.060098524979907406
		 0.025310522266742075 -0.016474297264295116 0 3.9977571964263916 4.8557652917224914e-05
		 -2.2929029000806622e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000001184439493
		 1.0000002470376566 0.99999911365244665 no;
	setAttr ".xm[64]" -type "matrix" "xform" 1.0000000129847293 1.0000002067777425 0.99999972107751134 0.075543091079464969
		 0.027323251842750231 -0.016437419143535265 0 3.904865026473999 -1.7536332279632916e-06
		 6.5503363657626323e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999978697515945
		 0.99999978820894841 1.0000003065772247 no;
	setAttr ".xm[65]" -type "matrix" "xform" 0.99999963305299544 0.99999951633173434
		 1.0000000672388514 0.095961149524460332 0.0080342534875491121 0.047682613547363487 0 3.8179202079772949
		 -5.1512070058379322e-05 7.1929125624592416e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 0.99999998701527093 0.99999979322230026 1.0000002789225664 no;
	setAttr ".xm[66]" -type "matrix" "xform" 1.0000000861384413 1.0000005189582999 1.0000000918540259 0.1326557178358263
		 0.014051365353515777 -0.14566438505587093 0 3.259160041809082 5.3730229410575703e-05
		 -1.3024488907831255e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000003669471391
		 1.0000004836684997 0.99999993276115318 no;
	setAttr ".xm[67]" -type "matrix" "xform" 1.0000000136636245 1.0000004608136668 0.9999999303631546 -1.0404163009555116
		 0.18447812156677415 -3.091379888328829 0 0.056088980287313461 -7.7651424407958984
		 -8.5086374282836914 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 0.99999999999999978 1 no;
	setAttr ".xm[68]" -type "matrix" "xform" 0.99999958505380804 0.99999980151271539
		 1.0000005199860162 0.2196519216980059 -0.12956107761831989 0.10217566133211718 0 8.063633918762207
		 -0.00010087896953336895 -2.3223071821121266e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 0.99999998633637577 0.99999953918654561 1.0000000696368503 no;
	setAttr ".xm[69]" -type "matrix" "xform" 1.0000003991821607 0.99999983449276997 0.99999925864865891 0.17569205407035463
		 -0.12029329794141412 -0.013046419392893678 0 7.9704608917236328 4.8094818339450285e-05
		 7.4182394200761337e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000004149463642
		 1.0000001984873239 0.99999948001425409 no;
	setAttr ".xm[70]" -type "matrix" "xform" 1.0000002881431018 0.99999953782604256 1.0000007445472823 0.12257484300043146
		 0.027550376861110271 -0.038010812404419288 0 7.8967013359069824 -4.2354731704108417e-06
		 2.8776928502338706e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999960081799866
		 1.0000001655072575 1.0000007413518908 no;
	setAttr ".xm[71]" -type "matrix" "xform" 0.99999964467575497 1.0000000942569844 0.99999911415453835 0.092304681577672562
		 0.055524335436134158 0.036318284460610945 0 3.8157947063446045 -3.3458149118814617e-05
		 9.7407728389953263e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999971185698122
		 1.0000004621741709 0.99999925545327206 no;
	setAttr ".xm[72]" -type "matrix" "xform" 0.99999980683837975 1.0000000633689805 1.0000002455934951 0.11469450417705455
		 -0.023057791455009524 -0.25226821438801389 0 3.2940549850463867 9.2470172603498213e-06
		 -7.0834298639965709e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000003553243713
		 0.99999990574302444 1.0000008858462464 no;
	setAttr ".xm[73]" -type "matrix" "xform" 0.99999987524831024 0.99999938806361166
		 0.99999986916744499 1.1330931429552893 -0.26165970574975439 -3.0908537108674197 0 0.40133312344551086
		 -5.0486783981323242 9.3080930709838867 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 0.99999999999999978 1 no;
	setAttr ".xm[74]" -type "matrix" "xform" 1.0000005465041311 1.0000004567197771 1.0000001547249162 -0.23499626850048685
		 0.24675412346529238 0.11807920743250075 0 7.980076789855957 2.5219926101271994e-05
		 2.0608582417480648e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000001247517054
		 1.0000006119367628 1.0000001308325721 no;
	setAttr ".xm[75]" -type "matrix" "xform" 0.9999993725856493 1.0000002394943539 0.99999975026523991 -0.1995905037069565
		 0.071894493525349532 -0.025184546627183401 0 7.9556937217712402 7.5323558121453971e-05
		 -5.3387439038488083e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999945349616759
		 0.9999995432804315 0.99999984527510777 no;
	setAttr ".xm[76]" -type "matrix" "xform" 1.0000006882382815 0.99999930257938208 1.0000002525251399 -0.14584989311003874
		 -0.00039646162219552847 -0.14971086740006478 0 7.970792293548584 -0.00010024957009591162
		 -2.6810180315806065e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000006274147444
		 0.99999976050570349 1.0000002497348224 no;
	setAttr ".xm[77]" -type "matrix" "xform" 0.9999998357664408 1.0000004035362571 1.0000001691293925 -0.10297885317641078
		 -0.0028388805712697041 -0.070861877599945541 0 3.8969640731811523 7.3300863732583821e-05
		 1.1964578334300313e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999931176219214
		 1.0000006974211044 0.99999974747492382 no;
	setAttr ".xm[78]" -type "matrix" "xform" 0.99999971159214096 0.99999989489715324
		 1.0000002761135318 -0.11956030731009409 -0.0043245176860607863 0.024712863637643939 0 3.8156657218933105
		 -5.6635195505805314e-05 -5.892708486499032e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1.0000001642335861 0.99999959646390579 0.99999983087063615 no;
	setAttr ".xm[79]" -type "matrix" "xform" 0.99999963414018889 1.0000005062492905 0.99999986407075203 -0.16061210951209071
		 -0.0050502122864079096 -0.20598857118832678 0 3.2756633758544922 4.7921792429406196e-05
		 7.7031527325743809e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000002884079422
		 1.0000001051028578 0.99999972388654446 no;
	setAttr ".xm[80]" -type "matrix" "xform" 0.99999987524831047 0.99999938806361177
		 0.9999998691674451 -1.1330931404428317 0.26165975354057086 -3.0908537102174862 0 0.40133357048034668
		 -5.0486783981323242 -9.3080930709838867 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 0.99999999999999978 1 no;
	setAttr ".xm[81]" -type "matrix" "xform" 1.0000005465041311 1.0000004567197773 1.0000001547249162 0.23499626850048738
		 -0.24675412346529257 0.11807920743250039 0 7.980076789855957 2.5219926101271994e-05
		 -2.0608582417480648e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000001247517052
		 1.0000006119367626 1.0000001308325721 no;
	setAttr ".xm[82]" -type "matrix" "xform" 0.99999937258564964 1.0000002394943535 0.99999975026524002 0.19959050370695605
		 -0.071894493525349212 -0.025184546627183009 0 7.9556937217712402 7.5323558121453971e-05
		 5.3387439038488083e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999945349616759
		 0.99999954328043128 0.99999984527510777 no;
	setAttr ".xm[83]" -type "matrix" "xform" 1.0000006882382815 0.99999930257938219 1.0000002525251399 0.14584989311003874
		 0.00039646162219534806 -0.14971086740006481 0 7.970792293548584 -0.00010024957009591162
		 2.6810180315806065e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000006274147439
		 0.99999976050570394 1.0000002497348224 no;
	setAttr ".xm[84]" -type "matrix" "xform" 0.99999983576644091 1.0000004035362569 1.0000001691293923 0.10297885317641069
		 0.002838880571269734 -0.070861877599945527 0 3.8969640731811523 7.3300863732583821e-05
		 -1.1964578334300313e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999931176219214
		 1.0000006974211042 0.99999974747492382 no;
	setAttr ".xm[85]" -type "matrix" "xform" 0.99999971159214096 0.99999989489715357
		 1.0000002761135318 0.11956030731009411 0.0043245176860610066 0.024712863637644161 0 3.8156657218933105
		 -5.6635195505805314e-05 5.892708486499032e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1.0000001642335861 0.99999959646390602 0.99999983087063637 no;
	setAttr ".xm[86]" -type "matrix" "xform" 0.999999634140189 1.0000005062492909 0.99999986407075248 0.16061210951209096
		 0.0050502122864077726 -0.205988571188327 0 3.2756633758544922 4.7921792429406196e-05
		 -7.7031527325743809e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000002884079422
		 1.0000001051028575 0.99999972388654446 no;
	setAttr ".xm[87]" -type "matrix" "xform" 1.0000000000000004 1.0000000000000002 0.99999999999999944 2.8494871086844684
		 1.4107710302056788 2.6725246597991861 0 5.5162687301636311 1.3147660493850672
		 -1.4279042482376099 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999978 1 no;
	setAttr ".xm[88]" -type "matrix" "xform" 1 0.99999999999999978 0.99999999999999967 -0.075700955616242127
		 0.80336814696867653 -0.076070501056283102 0 17.809522628784187 1.6431300764452317e-14
		 5.6843418860808015e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 0.99999999999999978 1.0000000000000007 no;
	setAttr ".xm[89]" -type "matrix" "xform" 1.0000000000000002 1 1 -2.0122792321330962e-16
		 6.2450045135165068e-17 -0.68030878144743478 0 27.771139144897504 1.3322676295501878e-14
		 -1.1368683772161603e-13 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000002
		 1.0000000000000004 no;
	setAttr ".xm[90]" -type "matrix" "xform" 1.0000000000000004 1 1 0.022439294079822175
		 -0.030151140935290543 0.034659238401632195 0 9.0836915969848633 -7.1054273576010019e-14
		 9.9475983006414026e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 1 no;
	setAttr ".xm[91]" -type "matrix" "xform" 1.0000000000000004 1.0000000000000002 1.0000000000000002 0.022439294486885784
		 -0.030151008698346637 0.034659239879545549 0 18.167383193969734 -2.8421709430404007e-14
		 7.1054273576010019e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 1 no;
	setAttr ".xm[92]" -type "matrix" "xform" 1.0000000000000002 1.0000000000000011 0.99999999999999956 -1.1828228767081526
		 0.025716916543067354 0.032269676501439172 0 27.251073837280284 -2.1316282072803006e-14
		 9.9475983006414026e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 1 no;
	setAttr ".xm[93]" -type "matrix" "xform" 0.99999999999999978 0.99999999999999967
		 0.99999999999999978 -0.074569197575235543 -0.0022820379734449945 -0.040463566458286797 0 3.3758335113525533
		 -0.75357073545451669 -0.18286436796188354 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 0.99999999999999978 0.99999999999999889 1.0000000000000004 no;
	setAttr ".xm[94]" -type "matrix" "xform" 1.0000000000000009 1 1.0000000000000004 1.1102230246251568e-16
		 -5.551115123125779e-17 0.5510472548888049 0 6.0982089042663432 5.6843418860808015e-14
		 1.4210854715202004e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000004 1.0000000000000002 no;
	setAttr ".xm[95]" -type "matrix" "xform" 1.0000000000000002 1 1 1.1102230246251565e-16
		 2.4980018054066027e-16 0.36249110587625905 0 5.1690001487731934 -1.4210854715202004e-14
		 4.2632564145606011e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999911
		 1 0.99999999999999956 no;
	setAttr ".xm[96]" -type "matrix" "xform" 1 0.99999999999999989 0.99999999999999967 4.4408920985006271e-16
		 9.7144514654701197e-17 0.17453292469247375 0 2.4739999771118164 4.2632564145606011e-14
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978 1 1 no;
	setAttr ".xm[97]" -type "matrix" "xform" 0.99999999999999978 0.99999999999999989
		 0.99999999999999989 1.1102230246251568e-16 1.1102230246251568e-16 6.9388939039072296e-17 0 0
		 7.1054273576010019e-15 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000002
		 1.0000000000000004 no;
	setAttr ".xm[98]" -type "matrix" "xform" 0.9999996316517169 0.99999981507862401 1.0000002528266176 -1.7409453364821168
		 0.0093664423370746243 -0.0062341522340832959 0 -0.026051871478557587 0.8372567892074585
		 -0.13588717579841614 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000002 1.0000000000000002 no;
	setAttr ".xm[99]" -type "matrix" "xform" 1.000000009650917 1.0000002839078339 1.0000006056330468 1.4607142444651497
		 0.018527703714381939 0.056854586160323684 0 0.02307400107383728 -1.2556303739547729
		 0.20771951973438263 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000002 1.0000000000000002 no;
	setAttr ".xm[100]" -type "matrix" "xform" 0.99999999999999989 1.0000000000000002
		 0.99999999999999967 2.7755575615628909e-16 1.9428902930940242e-16 2.775557561562892e-17 0 0
		 7.1054273576010019e-15 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 1 no;
	setAttr ".xm[101]" -type "matrix" "xform" 1.0000008389197823 1.00000003147498 1.0000008000115874 1.4521295356545496
		 -0.0054920740258540268 -0.12677017567499557 0 -0.11467906087636948 -1.0599122047424316
		 0.078904859721660614 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 0.99999999999999978 1.0000000000000004 no;
	setAttr ".xm[102]" -type "matrix" "xform" 1.0000003950449767 1.0000000750726692 1.0000000362585935 -1.6969877075244761
		 0.014713472843873237 0.024770673537747243 0 0.22618305683135986 1.0043277740478516
		 -0.17148947715759277 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 0.99999999999999978 1.0000000000000004 no;
	setAttr ".xm[103]" -type "matrix" "xform" 1.0000000000000004 1.0000000000000002 0.99999999999999989 5.5511151231257815e-17
		 -0 2.7755575615628901e-17 0 0 -1.4210854715202004e-14 0 0 0 0 0 0 0 0 0 0 0
		 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999911 1 0.99999999999999956 no;
	setAttr ".xm[104]" -type "matrix" "xform" 0.99999990917698656 0.99999998719095429
		 1.0000004534925364 1.5641145668482133 0.067896608331522959 -0.030594677852394038 0 0.024000829085707664
		 -0.95245260000228882 0.17066174745559692 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 0.99999999999999978 1.0000000000000002 no;
	setAttr ".xm[105]" -type "matrix" "xform" 0.99999968144438944 1.0000001289909664
		 1.0000001069018631 -1.6325643838951414 -0.10050122053759425 -0.40696670970340787 0 0.7936587929725647
		 2.2543637752532959 -0.40005671977996826 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 0.99999999999999978 1.0000000000000002 no;
	setAttr ".xm[106]" -type "matrix" "xform" 0.99999959643127334 1.0000001380230064
		 1.0000003098924723 1.6062074447785186 -0.0039197405992290723 0.018557934088980009 0 3.0127959251403809
		 -1.1746264696121216 -0.25765565037727356 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000004 1.0000000000000002 no;
	setAttr ".xm[107]" -type "matrix" "xform" 1.0000000000000002 1 0.99999999999999944 -0.48466133745210704
		 -0.3408227139232512 0.20683246463072913 0 3.3143784999847554 -0.30591726303099165
		 2.3911108970642037 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999889 1.0000000000000004 no;
	setAttr ".xm[108]" -type "matrix" "xform" 1.0000000000000002 1 1.0000000000000002 0.18311366302368809
		 0.010559986230106639 0.25889657159602564 0 4.9575676918029927 -0.14312039315700531
		 -0.19884027540683746 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 1.0000000000000007 no;
	setAttr ".xm[109]" -type "matrix" "xform" 1.0000000000000004 1 1 -5.5511151231257827e-17
		 -0 0.37152822127820773 0 3.8159999847411825 1.8474111129762605e-13 6.3948846218409017e-14 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978 1 0.99999999999999978 no;
	setAttr ".xm[110]" -type "matrix" "xform" 1 1 1 0 -5.5511151231257827e-17 0.08581784014125636 0 2.0399999618530416
		 7.1054273576010019e-15 1.7763568394002505e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 0.99999999999999956 1 1 no;
	setAttr ".xm[111]" -type "matrix" "xform" 0.99999999999999978 1 0.99999999999999978 0
		 -5.5511151231257839e-17 3.4694469519536148e-17 0 -1.4210854715202004e-14 -7.1054273576010019e-15
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[112]" -type "matrix" "xform" 0.99999946480614721 1.0000001770959435
		 0.9999997508001981 -1.5609512298852535 -0.042159402183274589 0.015204622239493829 0 -0.054713461548089981
		 0.71343755722045898 -0.014652246609330177 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1.0000000000000002 1 1.0000000000000002 no;
	setAttr ".xm[113]" -type "matrix" "xform" 1.0000001428084215 0.99999988469054224
		 1.0000003883697175 1.5596492166521927 0.0341006338599711 -0.026988945936961987 0 0.0004720540891867131
		 -0.8191680908203125 0.026693591848015785 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1 1.0000000000000002 no;
	setAttr ".xm[114]" -type "matrix" "xform" 0.99999999999999967 0.99999999999999978
		 1 -5.5511151231257839e-17 2.7755575615628926e-17 3.4694469519536154e-17 0 0
		 0 -7.1054273576010019e-15 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 1 1 no;
	setAttr ".xm[115]" -type "matrix" "xform" 0.99999988946596841 0.999999454827179 1.0000007217093581 -1.4359692657740715
		 -0.018836745539018821 -0.016266454339930087 0 0.20186616480350494 0.80776137113571167
		 0.1402687132358551 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000004
		 1.0000000000000002 1 no;
	setAttr ".xm[116]" -type "matrix" "xform" 0.9999998587022888 1.0000002928037157 1.0000005095807429 1.5475661337456235
		 0.029802952879196074 -0.15786395923333499 0 -0.18117344379425049 -0.95169156789779663
		 0.05974341556429863 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000004
		 1.0000000000000002 1 no;
	setAttr ".xm[117]" -type "matrix" "xform" 1.0000000000000002 1.0000000000000004 1 8.3266726846886704e-17
		 -5.5511151231257815e-17 -6.9388939039072268e-18 0 -2.8421709430404007e-14 1.4210854715202004e-14
		 7.1054273576010019e-15 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 0.99999999999999978 no;
	setAttr ".xm[118]" -type "matrix" "xform" 1.0000001409490069 0.99999954102064292
		 0.99999961403560966 1.6406996076240148 0.17690468103159296 0.10407747281150763 0 -0.31624341011047363
		 -1.1258573532104492 -0.041761618107557297 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 0.99999999999999978 0.99999999999999956 1 no;
	setAttr ".xm[119]" -type "matrix" "xform" 0.99999965600226426 1.0000004190616893
		 0.99999977234468207 -1.2191081251906755 0.15038579510988906 -0.15626738683326372 0 0.66327989101409912
		 1.2714208364486694 0.66612738370895386 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999956 1 no;
	setAttr ".xm[120]" -type "matrix" "xform" 0.99999966214935876 1.0000002112316997
		 1.0000006635977112 1.6789820458871862 0.064067227725963002 0.057698293663884778 0 2.1307656764984131
		 -0.93637555837631226 -0.042818330228328705 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 0.99999999999999978 1 1.0000000000000007 no;
	setAttr ".xm[121]" -type "matrix" "xform" 0.99999999999999989 0.99999999999999989
		 0.99999999999999967 -0.23212590879105988 -0.20611149294555786 -0.027830380771128975 0 3.3743038177490234
		 -0.54251688718794355 1.0917565822601283 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999889 1.0000000000000004 no;
	setAttr ".xm[122]" -type "matrix" "xform" 1.0000000000000002 1 1.0000000000000004 0.1116285440033984
		 -0.0020409533590841928 0.51337956704180743 0 5.6455168724060023 -0.041624534875168706
		 -0.020689174532893873 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000002 1.0000000000000004 no;
	setAttr ".xm[123]" -type "matrix" "xform" 1.0000000000000002 1 1.0000000000000002 -5.5511151231257839e-17
		 1.3877787807814452e-16 0.33098423135410443 0 4.9770002365112447 -7.1054273576010019e-14
		 -9.5923269327613525e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 0.99999999999999956 no;
	setAttr ".xm[124]" -type "matrix" "xform" 1.0000000000000002 1.0000000000000002 1 0
		 3.8857805861880474e-16 0.1600117814250466 0 2.265000104904189 3.5527136788005009e-14
		 1.5987211554602254e-13 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 0.99999999999999978 no;
	setAttr ".xm[125]" -type "matrix" "xform" 0.99999999999999967 0.99999999999999944
		 0.99999999999999956 0 4.1633363423443385e-16 -1.110223024625157e-16 0 0 7.1054273576010019e-15
		 -3.5527136788005009e-15 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999978 1 no;
	setAttr ".xm[126]" -type "matrix" "xform" 0.99999975306999345 0.99999963989934137
		 1.0000007688403454 1.6192838575793556 -0.065981721150420058 -0.069194057761615912 0 -0.29134967923164368
		 -0.83934855461120605 0.10798317939043045 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000004
		 1.0000000000000007 1.0000000000000004 no;
	setAttr ".xm[127]" -type "matrix" "xform" 0.99999919712436802 1.0000000820379971
		 1.0000006702841624 -1.5234293696932564 -0.047647231760897135 -0.12346384849996439 0 -0.28514593839645386
		 0.95045852661132812 0.12603393197059631 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000004
		 1.0000000000000007 1.0000000000000004 no;
	setAttr ".xm[128]" -type "matrix" "xform" 1 1 0.99999999999999989 -1.1102230246251564e-16
		 1.3877787807814457e-16 9.7144514654701185e-17 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
		 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978 1 0.99999999999999978 no;
	setAttr ".xm[129]" -type "matrix" "xform" 1.0000000264064073 0.9999999396013004 1.0000000435020089 -1.7339966232510031
		 -0.10392338356941043 -0.11966693973431904 0 0.32797184586524963 0.9215092658996582
		 -0.085949592292308807 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1.0000000000000002 no;
	setAttr ".xm[130]" -type "matrix" "xform" 0.99999932683657933 0.99999993039625046
		 1.0000002070983376 1.5721648815870313 -0.014209383886978713 -0.16513384808834886 0 0.024140262976288795
		 -1.0388995409011841 -0.060721941292285919 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1 1 1.0000000000000002 no;
	setAttr ".xm[131]" -type "matrix" "xform" 1.0000000000000002 1 1.0000000000000002 5.5511151231257827e-17
		 -5.5511151231257815e-17 -3.8857805861880469e-16 0 1.4210854715202004e-14 1.4210854715202004e-14
		 -3.5527136788005009e-15 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 0.99999999999999956 no;
	setAttr ".xm[132]" -type "matrix" "xform" 0.99999972456906949 0.99999941808954806
		 1.0000007527339339 1.4949871170900277 -0.025855884748706433 0.066852258259669922 0 0.2205377072095871
		 -0.85365182161331177 0.17308798432350159 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 0.99999999999999978 no;
	setAttr ".xm[133]" -type "matrix" "xform" 0.99999957936798312 0.99999988361196257
		 1.000000599607004 -1.4011216604973136 -0.037867635935197833 -0.25602314186279429 0 0.84601008892059326
		 2.2463278770446777 -0.36374911665916443 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 0.99999999999999978 no;
	setAttr ".xm[134]" -type "matrix" "xform" 0.99999993702015921 1.0000004725531628
		 1.0000006823909877 1.614657629255686 0.020837269334543225 -0.055219995972395235 0 2.9306397438049316
		 -1.0530205965042114 0.10622538626194 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000002 1.0000000000000004 no;
	setAttr ".xm[135]" -type "matrix" "xform" 1.0000000000000004 1.0000000000000004 0.99999999999999867 1.2839421076547719
		 0.69645929885484559 0.35794391277517801 0 1.992446541786201 1.3566048145294474
		 -2.5815360546112114 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999889 1.0000000000000004 no;
	setAttr ".xm[136]" -type "matrix" "xform" 1 1.0000000000000004 1.0000000000000002 0.061621083266618436
		 -0.033724831256182378 0.40571933881715627 0 4.3779997825622416 9.9475983006414026e-14
		 -7.1054273576010019e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 0.99999999999999956 1.0000000000000013 no;
	setAttr ".xm[137]" -type "matrix" "xform" 1 0.99999999999999978 0.99999999999999989 -5.5511151231257839e-17
		 -5.5511151231257821e-17 0.17453292469247381 0 3.0859999656677246 4.2632564145606011e-14
		 7.1054273576010019e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 0.99999999999999956
		 0.99999999999999978 no;
	setAttr ".xm[138]" -type "matrix" "xform" 1.0000000000000002 1 1.0000000000000002 0
		 2.7755575615628907e-17 5.5511151231257815e-17 0 -1.4210854715202004e-14 0 0 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000002 1.0000000000000002 no;
	setAttr ".xm[139]" -type "matrix" "xform" 0.99999973433928968 1.0000001462562786
		 0.99999964709905353 1.4332710648136535 0.053277825214941683 -0.010850733322946159 0 0.032609831541776657
		 -1.2505120038986206 0.23255948722362518 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 0.99999999999999978 no;
	setAttr ".xm[140]" -type "matrix" "xform" 1.0000002949494462 1.0000006879354686 1.0000000746940501 -1.6410508857957131
		 0.05004429823685929 -0.10985573842526836 0 0.025126185268163681 1.0055598020553589
		 -0.1642291396856308 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 0.99999999999999978 no;
	setAttr ".xm[141]" -type "matrix" "xform" 1 0.99999999999999978 1 5.5511151231257839e-17
		 -1.1102230246251565e-16 1.6653345369377348e-16 0 -1.4210854715202004e-14 -1.4210854715202004e-14
		 -1.4210854715202004e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 0.99999999999999956
		 0.99999999999999978 no;
	setAttr ".xm[142]" -type "matrix" "xform" 0.99999950663216208 1.0000010766839063
		 1.000000076818832 -1.9693627397531599 0.0046023009588228459 -0.16129289610502648 0 0.9717247486114502
		 1.4014512300491333 -0.14114634692668915 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1
		 1.0000000000000002 1 no;
	setAttr ".xm[143]" -type "matrix" "xform" 1.0000002152704877 0.99999946225935088
		 1.0000002346373011 1.5992081291367986 -0.12513701209549655 -0.12650328243416961 0 -0.667408287525177
		 -1.0775562524795532 -0.12794335186481476 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1
		 1.0000000000000002 1 no;
	setAttr ".xm[144]" -type "matrix" "xform" 0.99999985938807279 0.99999929097918383
		 1.0000013629716229 2.2279050115451207 -0.1544668307832982 -0.01146766206148264 0 0.64729577302932739
		 -0.96654504537582397 -1.6289659738540649 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 0.99999999999999956 1.0000000000000013 no;
	setAttr ".xm[145]" -type "matrix" "xform" 1.0000005297746932 0.99999994925870539
		 1.0000000413519912 -1.2154490532785094 1.1486536606352626 -1.015420957452394 0 4.4936628341674805
		 1.3014988899230957 1.6121578216552734 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 0.99999999999999956 1.0000000000000013 no;
	setAttr ".xm[146]" -type "matrix" "xform" 1 0.99999999999999956 0.99999999999999989 0.057382000604555151
		 0.12785412347368244 -0.010579529318345349 0 3.4445061683654821 -0.3846808075904562
		 -2.3793244361877459 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999889 1.0000000000000004 no;
	setAttr ".xm[147]" -type "matrix" "xform" 1.0000000000000002 1 1 2.2204460492503141e-16
		 2.2204460492503131e-16 0.40793579989913942 0 5.8770980834960902 0.043181736022219752
		 0.24087569117545549 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000004
		 1.0000000000000002 no;
	setAttr ".xm[148]" -type "matrix" "xform" 1.0000000000000002 0.99999999999999967
		 0.99999999999999989 5.5511151231257876e-17 1.6653345369377348e-16 0.25992435299201333 0 4.0799999237060547
		 0 -9.0594198809412774e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 1 no;
	setAttr ".xm[149]" -type "matrix" "xform" 1.0000000000000002 0.99999999999999933
		 1 -5.5511151231257864e-17 3.053113317719181e-16 0.21845240790709738 0 2.5950000286102437
		 7.1054273576010019e-14 -2.1316282072803006e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 0.99999999999999978 1.0000000000000004 1.0000000000000002 no;
	setAttr ".xm[150]" -type "matrix" "xform" 1 1.0000000000000002 1.0000000000000002 0
		 2.7755575615628914e-16 0 0 0 -7.1054273576010019e-15 -3.5527136788005009e-15 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978 1.0000000000000007
		 1 no;
	setAttr ".xm[151]" -type "matrix" "xform" 0.99999886471819233 0.99999983790507996
		 1.0000003427745672 1.3606801118293657 -0.025005629151750645 0.12626220880750536 0 -0.063993111252784729
		 -0.85745382308959961 0.10691250860691071 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1
		 0.99999999999999978 0.99999999999999978 no;
	setAttr ".xm[152]" -type "matrix" "xform" 0.99999960537877297 0.99999938826991797
		 1.0000002495356564 -1.7221446856375353 -0.016275980875410927 -0.025306448205291911 0 0.010526166297495365
		 0.81960934400558472 -0.13341586291790009 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1
		 0.99999999999999978 0.99999999999999978 no;
	setAttr ".xm[153]" -type "matrix" "xform" 1 0.99999999999999978 1 5.5511151231257827e-17
		 1.6653345369377348e-16 5.5511151231257827e-17 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
		 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978 1.0000000000000004 1.0000000000000002 no;
	setAttr ".xm[154]" -type "matrix" "xform" 0.99999996566862637 0.99999944896817794
		 1.0000004852974091 -1.6172376859738047 -0.047691678711290604 0.10048856934139264 0 0.26480457186698914
		 0.85484915971755981 -0.19481898844242096 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1
		 1.0000000000000002 1 no;
	setAttr ".xm[155]" -type "matrix" "xform" 0.99999996967203331 1.0000000889709162
		 1.0000000579795725 1.5493194150901559 -0.021525439221598327 -0.02596213896471173 0 0.069226585328578949
		 -1.0913615226745605 0.043683923780918121 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1
		 1.0000000000000002 1 no;
	setAttr ".xm[156]" -type "matrix" "xform" 1 1.0000000000000002 0.99999999999999989 3.3306690738754691e-16
		 1.6653345369377351e-16 -3.8857805861880474e-16 0 0 -1.4210854715202004e-14 3.5527136788005009e-15 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978 1 1 no;
	setAttr ".xm[157]" -type "matrix" "xform" 1.0000000313653405 0.99999985475846309
		 1.0000005936606244 1.5983579680449838 0.043978281202556299 -0.011118333274334249 0 -0.29782053828239441
		 -1.2285306453704834 0.24912306666374207 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1
		 0.99999999999999978 1.0000000000000002 no;
	setAttr ".xm[158]" -type "matrix" "xform" 1.0000005583202496 0.99999973982171531
		 0.99999956766612874 -1.6653882974364476 0.052462901360085322 -0.36203537393717983 0 0.50059968233108521
		 1.8029537200927734 -0.63873136043548584 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1
		 0.99999999999999978 1.0000000000000002 no;
	setAttr ".xm[159]" -type "matrix" "xform" 0.99999957714433663 0.99999945615395336
		 0.99999972901885237 1.5055952899562182 -0.041522176277796537 0.10394815574482717 0 2.7877869606018066
		 -1.1705151796340942 -0.049520816653966904 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1 1.0000000000000004 1.0000000000000002 no;
	setAttr ".xm[160]" -type "matrix" "xform" 1 1 1 -0.20276557329418868 -0.27590811869800336
		 0.14865119937913093 0 1.1633778810501099 1.317058801651001 0.5195159912109375 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978 0.99999999999999889
		 1.0000000000000004 no;
	setAttr ".xm[161]" -type "matrix" "xform" 1 1.0000000000000007 0.99999999999999911 -1.5707963267948963
		 -3.0814879110195774e-33 2.775557561562891e-17 0 -0.30493038892745972 2.553955078125
		 -0.31007954478263855 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999889 1.0000000000000004 no;
	setAttr ".xm[162]" -type "matrix" "xform" 1 1.0000000000000007 0.99999999999999911 1.5707963267948961
		 -5.5511151231257827e-17 -8.3266726846886741e-17 0 0.1662900298833847 -2.3569538593292236
		 -0.57057946920394897 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999889 1.0000000000000004 no;
	setAttr ".xm[163]" -type "matrix" "xform" 1.000000975898407 0.99999988309838517 0.99999978553530278 4.7170862121234788e-07
		 2.3087252754486541e-07 9.099573766574037e-07 0 0.00014082015612615351 9.9294510008007819e-05
		 -7.3835904501606819e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 1 no;
	setAttr ".xm[164]" -type "matrix" "xform" 0.99999902410254571 1.0000001169016286
		 1.0000002144647435 3.1415921818812911 -2.3087350620475144e-07 -9.0995925668266661e-07 0 0.90345364809036255
		 0.045634780079126358 -5.8869633674621582 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999902410254538
		 1.0000001169016286 1.0000002144647433 no;
	setAttr ".xm[165]" -type "matrix" "xform" 0.99999902410254593 1.0000001169016286
		 1.0000002144647437 -4.7170850362563966e-07 -2.3087350631577384e-07 -9.0995925668266639e-07 0 0.52354937791824341
		 2.2767336368560791 3.3924446105957031 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999902410254538
		 1.0000001169016286 1.0000002144647433 no;
	setAttr ".xm[166]" -type "matrix" "xform" 0.99999902410254526 1.0000002144647431
		 1.0000001169016288 1.5707958550863939 -2.3087350631577355e-07 -9.0995925668266629e-07 0 1.7487338781356812
		 -6.5995640754699707 1.441718578338623 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999902410254538
		 1.0000001169016286 1.0000002144647433 no;
	setAttr ".xm[167]" -type "matrix" "xform" 0.99999902410254526 1.0000002144647433
		 1.0000001169016286 -1.5707967985033986 -2.308735062047513e-07 -9.099592566826665e-07 0 1.4017719030380249
		 5.5079383850097656 -1.5861266851425171 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999902410254538
		 1.0000001169016286 1.0000002144647433 no;
	setAttr ".xm[168]" -type "matrix" "xform" 1.0000000000000004 0.99999999999999978
		 1.0000000000000002 4.6824455033833496e-12 -0.037582720016429066 -0.0057004004254963374 0 9.2570457458496378
		 1.1546319456101628e-14 -9.9475983006414026e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1 1.0000000000000002 1.0000000000000004 no;
	setAttr ".xm[169]" -type "matrix" "xform" 1.0000000000000004 0.99999999999999989
		 1.0000000000000002 -4.8572257327350605e-17 7.762887554996208e-17 6.9388939039072253e-18 0 18.514091491699276
		 8.8817841970012523e-15 -9.9475983006414026e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1 1.0000000000000002 1.0000000000000004 no;
	setAttr ".xm[170]" -type "matrix" "xform" 1.000000195336185 0.99999991204319383 0.99999976350341568 -1.6555180584207754
		 0.067735261213715786 0.026613771259245616 0 -0.33336412906646729 6.2225546836853027
		 -0.11083313822746277 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 1.0000000000000002 0.99999999999999978 no;
	setAttr ".xm[171]" -type "matrix" "xform" 1.000000195336185 0.99999991204319361 0.99999976350341568 1.4860745951690193
		 0.067735261213715772 0.02661377125924546 0 0.67768645286560059 -6.1670284271240234
		 -0.695564866065979 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 1.0000000000000002 0.99999999999999978 no;
	setAttr ".xm[172]" -type "matrix" "xform" 1.0000000000000004 1.0000000000000004 0.99999999999999967 2.8494871086844702
		 1.4107710302056791 -0.46906799379060754 0 5.5162200927734375 1.314811229705807
		 1.4278726577758791 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999978 1 no;
	setAttr ".xm[173]" -type "matrix" "xform" 1 0.99999999999999978 0.99999999999999944 -0.075700955616242183
		 0.80336814696867653 -0.076070501056282894 0 -17.809625625610355 2.8716144648832653e-06
		 0.00043809693306684494 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 0.99999999999999956 1.0000000000000004 no;
	setAttr ".xm[174]" -type "matrix" "xform" 1 1 1.0000000000000002 -2.0122792321330962e-16
		 2.7061686225238191e-16 -0.6803087814474349 0 -27.770694732666016 -3.4638958368304884e-14
		 5.6843418860808015e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000002
		 1.0000000000000007 no;
	setAttr ".xm[175]" -type "matrix" "xform" 1 1 1.0000000000000002 0.022439294079822283
		 -0.030151140935290387 0.034659238401632479 0 -9.0836620330810547 -1.4210854715202004e-14
		 -1.4210854715202004e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 0.99999999999999978 no;
	setAttr ".xm[176]" -type "matrix" "xform" 1.0000000000000002 1.0000000000000002 1.0000000000000002 0.022439294486885905
		 -0.030151008698346519 0.034659239879545889 0 -18.167304992675781 -7.1054273576010019e-15
		 -1.4210854715202004e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 0.99999999999999978 no;
	setAttr ".xm[177]" -type "matrix" "xform" 1.0000000000000002 1.0000000000000007 0.99999999999999956 -1.182822876708153
		 0.025716916543067622 0.032269676501439297 0 -27.251010894775412 -7.1054273576010019e-15
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 0.99999999999999978 no;
	setAttr ".xm[178]" -type "matrix" "xform" 0.99999999999999967 0.99999999999999933
		 0.99999999999999989 -0.074569197575235072 -0.0022820379734449399 -0.040463566458286901 0 -3.3758001327514471
		 0.75400394201277265 0.18280552327632194 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999933 1.0000000000000004 no;
	setAttr ".xm[179]" -type "matrix" "xform" 1.0000000000000004 1 1.0000000000000004 1.1102230246251568e-16
		 5.5511151231257815e-17 0.55104725488880479 0 -6.0983657836914205 -0.0001238507247620646
		 1.430381864508945e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000004
		 1.0000000000000007 1.0000000000000002 no;
	setAttr ".xm[180]" -type "matrix" "xform" 1.0000000000000007 1.0000000000000002 1.0000000000000002 5.5511151231257815e-17
		 2.4980018054066007e-16 0.36249110587625921 0 -5.1689915657043315 -7.7438591688405722e-05
		 -3.7045669152746541e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 1 0.99999999999999956 no;
	setAttr ".xm[181]" -type "matrix" "xform" 0.99999999999999989 0.99999999999999989
		 1.0000000000000002 5.5511151231257839e-17 1.8041124150158796e-16 0.17453292469247383 0 -2.4740469455719136
		 4.577730578603223e-05 3.4385015172944122e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 0.99999999999999933 0.99999999999999978 0.99999999999999978 no;
	setAttr ".xm[182]" -type "matrix" "xform" 0.99999999999999989 1 0.99999999999999989 -1.6653345369377348e-16
		 1.8041124150158796e-16 4.1633363423443383e-17 0 9.9999705582831666e-07 -7.9999998021662577e-06
		 -9.0000005350532319e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000002 0.99999999999999978 no;
	setAttr ".xm[183]" -type "matrix" "xform" 0.99999963165171735 0.99999981507862357
		 1.0000002528266181 -1.7409453364821177 0.0093664423370748429 -0.0062341522340827538 0 0.02605208195745945
		 -0.83725690841674805 0.13588663935661316 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1 1.0000000000000002 no;
	setAttr ".xm[184]" -type "matrix" "xform" 1.000000009650917 1.0000002839078332 1.0000006056330477 1.46071424446515
		 0.018527703714382657 0.056854586160323635 0 -0.02307378314435482 1.2556301355361938
		 -0.20772004127502441 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1 1.0000000000000002 no;
	setAttr ".xm[185]" -type "matrix" "xform" 0.99999999999999489 0.99999999606456824
		 1.0000000000000171 -3.1753462817537773e-08 -8.4932061383824886e-15 9.4077049123120866e-08 0 2.9999952460002532e-06
		 2.4602740396062472e-06 -8.9999997854306457e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 0.99999999999999933 0.99999999999999978 0.99999999999999978 no;
	setAttr ".xm[186]" -type "matrix" "xform" 1.0000008389826986 1.000000031529882 1.0000008038291917 1.4521295675960046
		 -0.0054920700108779929 -0.12677027041860559 0 0.11467871814966202 1.0599030256271362
		 -0.078905835747718811 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000051
		 1.0000000039354318 0.9999999999999829 no;
	setAttr ".xm[187]" -type "matrix" "xform" 1.0000003950473935 1.0000000751353133 1.0000000401289522 -1.6969876753019038
		 0.014713472057374777 0.024770580025234433 0 -0.22618307173252106 -1.0043362379074097
		 0.17148871719837189 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000051
		 1.0000000039354318 0.9999999999999829 no;
	setAttr ".xm[188]" -type "matrix" "xform" 1.0000000000000002 1.0000000000000004 1 0
		 1.6653345369377346e-16 1.3877787807814454e-16 0 5.0000018916307454e-06 -5.0000028153363019e-06
		 -9.0000008050594715e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 1 0.99999999999999956 no;
	setAttr ".xm[189]" -type "matrix" "xform" 0.99999990426642948 0.99999998719115801
		 0.9999999910069558 1.5641144978582249 0.067896611734216641 -0.030594167426317952 0 -0.023995624855160713
		 0.95242995023727417 -0.17066290974617004 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999956 1 no;
	setAttr ".xm[190]" -type "matrix" "xform" 0.99999968144438978 1.0000001289909661
		 1.000000106901864 -1.632564383895142 -0.10050122053759369 -0.40696670970340754 0 -0.79365825653076172
		 -2.2543647289276123 0.40005683898925781 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999956 1 no;
	setAttr ".xm[191]" -type "matrix" "xform" 0.99999959643127312 1.0000001380230059
		 1.0000003098924728 1.6062074447785186 -0.003919740599229238 0.018557934088979919 0 -3.0127890110015869
		 1.1746246814727783 0.25764673948287964 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000004
		 1.0000000000000007 1.0000000000000002 no;
	setAttr ".xm[192]" -type "matrix" "xform" 0.99999999999999989 0.99999999999999978
		 0.99999999999999944 -0.48466133745210677 -0.34082271392325142 0.20683246463072907 0 -3.3146772384643484
		 0.30593535304068098 -2.3912868499755913 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999933 1.0000000000000004 no;
	setAttr ".xm[193]" -type "matrix" "xform" 1.0000000000000004 1.0000000000000002 1.0000000000000004 0.18311366302368837
		 0.010559986230106516 0.25889657159602564 0 -4.9573006629943919 0.14326146245002747
		 0.19892024993895774 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000002 1.0000000000000007 no;
	setAttr ".xm[194]" -type "matrix" "xform" 1 0.99999999999999989 1.0000000000000002 1.110223024625157e-16
		 2.4980018054066027e-16 0.37152822127820773 0 -3.8160362243652344 3.0366025399075625e-05
		 3.2629206547341028e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 0.99999999999999978 0.99999999999999956 no;
	setAttr ".xm[195]" -type "matrix" "xform" 1.0000000000000004 1.0000000000000002 1.0000000000000007 2.9802322609739917e-08
		 1.6653345348697833e-16 0.085817840141256277 0 -2.0399997234344625 -1.7523876529423887e-05
		 -3.1002964529847077e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000002
		 0.99999999999999978 no;
	setAttr ".xm[196]" -type "matrix" "xform" 0.99999999999999978 1.0000000000000002
		 0.99999999999999989 0 1.9428902930940244e-16 4.8572257327350611e-17 0 1.9999988012386893e-06
		 -3.0000027422261155e-06 -1.1000000224470341e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 0.99999999999999956 0.99999999999999978 0.99999999999999933 no;
	setAttr ".xm[197]" -type "matrix" "xform" 0.9999994648061471 0.99999923394741708
		 1.0000000494261336 -1.5609515540096095 -0.042159546653056469 0.015204474765732777 0 0.054713848978281021
		 -0.71341860294342041 0.01463453471660614 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 0.99999999999999978 1.0000000000000002 no;
	setAttr ".xm[198]" -type "matrix" "xform" 1.0000001428084158 0.99999988469053647
		 1.0000003791572984 1.5596491961321723 0.034100634930631764 -0.026988849836918866 0 -0.0004728590720333159
		 0.81917691230773926 -0.026694096624851227 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1.0000000000000002 0.99999999999999978 1.0000000000000002 no;
	setAttr ".xm[199]" -type "matrix" "xform" 1 1.0000000000000007 1.0000000000000007 0
		 2.4980018054066027e-16 0 0 2.9999965960314512e-06 -2.9999976831618369e-06 -1.1999999916412207e-05 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000002 0.99999999999999978 no;
	setAttr ".xm[200]" -type "matrix" "xform" 0.99999988946596896 0.99999945482717867
		 1.0000007217093585 -1.4359692657740704 -0.01883674553901853 -0.016266454339929945 0 -0.20186634361743927
		 -0.80776065587997437 -0.14026825129985809 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1 0.99999999999999933 0.99999999999999933 no;
	setAttr ".xm[201]" -type "matrix" "xform" 0.99999985870228913 1.0000002928037155
		 1.0000005095807436 1.5475661337456235 0.029802952879196449 -0.15786395923333499 0 0.18117275834083557
		 0.95169192552566528 -0.059742990881204605 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1 0.99999999999999933 0.99999999999999933 no;
	setAttr ".xm[202]" -type "matrix" "xform" 1 0.99999999999999989 1 8.3266726846886753e-17
		 -0 -1.3877787807814457e-17 0 3.9999972187843014e-06 -1.9999929747882561e-06
		 -1.1000000061045512e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 0.99999999999999978 0.99999999999999956 no;
	setAttr ".xm[203]" -type "matrix" "xform" 1.0000001409490069 0.99999954102064226
		 0.99999961403561033 1.6406996076240143 0.17690468103159279 0.10407747281150745 0 0.31624287366867065
		 1.1258581876754761 0.041762605309486389 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1
		 1.0000000000000002 1 no;
	setAttr ".xm[204]" -type "matrix" "xform" 1.0000001133989531 1.0000004190617857 0.99999977234450788 -1.2191081251905629
		 0.150385795109889 -0.15626738683326391 0 -0.66329741477966309 -1.2714176177978516
		 -0.66612523794174194 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000002
		 1 no;
	setAttr ".xm[205]" -type "matrix" "xform" 1.0000000038634644 1.0000002112314594 1.0000006635977188 1.6789820458871751
		 0.064067227725962766 0.057698293663884639 0 -2.130779504776001 0.93637526035308838
		 0.042808365076780319 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000002 1.0000000000000007 no;
	setAttr ".xm[206]" -type "matrix" "xform" 0.99999999999999978 0.99999999999999978
		 0.99999999999999978 -0.23212590879105943 -0.20611149294555794 -0.027830380771128815 0 -3.3742079734802175
		 0.54299175739286909 -1.0917816162109411 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999933 1.0000000000000004 no;
	setAttr ".xm[207]" -type "matrix" "xform" 1 0.99999999999999989 1.0000000000000002 0.11162854400339839
		 -0.0020409533590840857 0.51337956704180732 0 -5.6457118988037216 0.041443493217229843
		 0.02067497372626903 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000002 1.0000000000000002 no;
	setAttr ".xm[208]" -type "matrix" "xform" 1.0000000000000004 1.0000000000000002 1.0000000000000002 1.6653345369377346e-16
		 -5.5511151231257796e-17 0.3309842313541051 0 -4.9770674705505371 -2.0846833649557084e-05
		 -2.3612021323060617e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000002
		 0.99999999999999978 no;
	setAttr ".xm[209]" -type "matrix" "xform" 1 0.99999999999999956 1 1.110223024625157e-16
		 -1.1102230246251565e-16 0.1600117814250463 0 -2.2649745941161967 5.0017570174532011e-05
		 -1.1221488421142567e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 0.99999999999999978 0.99999999999999978 no;
	setAttr ".xm[210]" -type "matrix" "xform" 0.99999999999969369 0.99999999999999944
		 1.0000002831333092 -3.8361632481737626e-08 -9.4534140773804018e-07 -4.6490589156213448e-15 0 9.999349259715018e-07
		 -6.0000003898608156e-06 8.2014721346723718e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1 1.0000000000000004 1 no;
	setAttr ".xm[211]" -type "matrix" "xform" 0.99999975183947443 0.99999935865925083
		 1.0000007596528901 1.6192837918788443 -0.065980761497285711 -0.069193958788689919 0 0.29135161638259888
		 0.83935868740081787 -0.1080755740404129 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000003064
		 1.0000000000000007 0.99999971686677092 no;
	setAttr ".xm[212]" -type "matrix" "xform" 0.99999919648242475 0.99999980018031576
		 1.0000006696508414 -1.5234294614326851 -0.047646275421306526 -0.12346384476397065 0 0.28514567017555237
		 -0.95045763254165649 -0.12612688541412354 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1.0000000000003064 1.0000000000000007 0.99999971686677092 no;
	setAttr ".xm[213]" -type "matrix" "xform" 0.999999999999996 0.99999999954659946 1.0000000000000087 0
		 0 4.7951859177830732e-08 0 2.0000070435344242e-06 -1.2906600943551894e-06 -1.0000000244758667e-05 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956 0.99999999999999978
		 0.99999999999999978 no;
	setAttr ".xm[214]" -type "matrix" "xform" 1.0000000264128237 0.99999993961493527
		 1.0000000513752823 -1.7339966411075405 -0.10392336601950297 -0.11966689221286764 0 -0.32797035574913025
		 -0.92150378227233887 0.085948221385478973 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1.000000000000004 1.0000000004534007 0.99999999999999134 no;
	setAttr ".xm[215]" -type "matrix" "xform" 0.99999932684881676 0.99999993039624147
		 1.0000002075395051 1.5721648953638931 -0.014209381590992316 -0.16513389630949094 0 -0.024140559136867523
		 1.0388948917388916 0.060721345245838165 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.000000000000004
		 1.0000000004534007 0.99999999999999134 no;
	setAttr ".xm[216]" -type "matrix" "xform" 0.99999999999963995 0.99999999999998612
		 1.0000002831332429 4.0447249649596248e-07 -9.0993049956012812e-07 -2.3239743462984088e-13 0 3.9999250560640576e-06
		 -4.0000226562142416e-06 8.8715654836590829e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1 1.0000000000000002 0.99999999999999978 no;
	setAttr ".xm[217]" -type "matrix" "xform" 1.0000000616488551 0.99999913676923635
		 0.99999982902509732 1.4949867137370538 -0.025854934309155978 0.066852375181372659 0 -0.22055414319038391
		 0.85359638929367065 -0.17318330705165863 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000003602
		 1.000000000000014 0.99999971686683731 no;
	setAttr ".xm[218]" -type "matrix" "xform" 0.99999957896254621 0.99999960894627959
		 1.0000005915453727 -1.4011223270310831 -0.037866847379739277 -0.25602311830875052 0 -0.84600949287414551
		 -2.2463269233703613 0.36365097761154175 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000003602
		 1.000000000000014 0.99999971686683731 no;
	setAttr ".xm[219]" -type "matrix" "xform" 0.99999993702013468 1.0000004725531189
		 1.0000006772805015 1.6146576037647276 0.020837267209819477 -0.055219947550730182 0 -2.9306347370147705
		 1.0530189275741577 -0.10623572766780853 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000002 1.0000000000000002 no;
	setAttr ".xm[220]" -type "matrix" "xform" 1.0000000000000002 1.0000000000000002 0.99999999999999867 1.2839421076547719
		 0.69645929885484559 0.35794391277517801 0 -1.9928325414657593 -1.3566571474075317
		 2.5813255310058487 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999933 1.0000000000000004 no;
	setAttr ".xm[221]" -type "matrix" "xform" 0.99999999999999989 1 1 0.061621083266618769
		 -0.033724831256182371 0.40571933881715622 0 -4.3778247833251811 0.00042712956201285124
		 -0.00013574546028394252 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999978 1.0000000000000013 no;
	setAttr ".xm[222]" -type "matrix" "xform" 0.99999999999999989 1.0000000000000002
		 1.0000000000000002 2.2204460492503128e-16 2.775557561562892e-17 0.174532924692474 0 -3.0859522819519114
		 -1.4851160820228415e-05 4.5825581779013191e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1.0000000000000002 1 1 no;
	setAttr ".xm[223]" -type "matrix" "xform" 1.0000000000000004 0.99999999999999989
		 1 2.7755575615628918e-16 2.7755575615628901e-17 5.5511151231257809e-17 0 6.0000064507903517e-06
		 -9.0000008796664588e-06 5.0000038385178414e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1.0000000000000002 0.99999999999999978 0.99999999999999978 no;
	setAttr ".xm[224]" -type "matrix" "xform" 1.0000002473634757 1.0000001462561823 1.0000001299962049 1.433271382978978
		 0.05327794299043638 -0.010849881123685352 0 -0.032630737870931625 1.2506107091903687
		 -0.23257267475128174 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 1.0000000000000002 1 no;
	setAttr ".xm[225]" -type "matrix" "xform" 0.99999948567083474 1.0000006879352716
		 0.99999935235522419 -1.6410510098109246 0.050044339266129959 -0.10985515464748244 0 -0.025225698947906494
		 -1.0055721998214722 0.16423569619655609 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 1.0000000000000002 1 no;
	setAttr ".xm[226]" -type "matrix" "xform" 1 1.0000000000000002 1 1.6653345369377346e-16
		 -5.5511151231257827e-17 5.5511151231257821e-17 0 7.0000018297378119e-06 -8.0000006335012586e-06
		 4.0000047931698646e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1 1 no;
	setAttr ".xm[227]" -type "matrix" "xform" 1.0000002498226344 1.0000010766838967 0.99999942525698393 -1.9693626931796
		 0.0046025893891954031 -0.16129221116004713 0 -0.97174865007400513 -1.4014673233032227
		 0.14115473628044128 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 0.99999999999999978
		 1 no;
	setAttr ".xm[228]" -type "matrix" "xform" 1.000000215175662 0.99999984363114769 1.0000002346371368 1.5992072730340776
		 -0.12513637271601732 -0.12650326412061794 0 0.6674225926399231 1.0775580406188965
		 0.12784288823604584 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 0.99999999999999978
		 1 no;
	setAttr ".xm[229]" -type "matrix" "xform" 0.99999985938807268 0.99999929097918361
		 1.0000013629716236 2.2279050115451198 -0.1544668307832979 -0.0114676620614826 0 -0.64728617668151855
		 0.96654099225997925 1.6289684772491455 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999978 1.0000000000000013 no;
	setAttr ".xm[230]" -type "matrix" "xform" 1.0000005297762 0.99999994925870572 1.0000000413519914 -1.2154490533279065
		 1.1486536606352629 -1.0154209574523962 0 -4.4936518669128418 -1.3015028238296509
		 -1.6121538877487183 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999978 1.0000000000000013 no;
	setAttr ".xm[231]" -type "matrix" "xform" 0.99999999999999978 0.99999999999999967
		 0.99999999999999989 0.057382000604555554 0.12785412347368241 -0.010579529318345288 0 -3.4445140361785747
		 0.38516682386398315 2.3793087005615163 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999933 1.0000000000000004 no;
	setAttr ".xm[232]" -type "matrix" "xform" 1.0000000000000002 1.0000000000000002 1 1.6653345369377356e-16
		 -6.1629758220391561e-33 0.40793579989913936 0 -5.8772053718566966 -0.043412361294045354
		 -0.24095164239406408 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000004 1.0000000000000002 no;
	setAttr ".xm[233]" -type "matrix" "xform" 0.99999999999999956 0.99999999999999956
		 1 1.6653345369377363e-16 -2.7755575615628938e-17 0.25992435299201333 0 -4.079932689666748
		 5.0402059201815064e-06 3.2106661814523818e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 0.99999999999999978 0.99999999999999978 1 no;
	setAttr ".xm[234]" -type "matrix" "xform" 1.0000000000000002 1.0000000000000002 1 5.5511151231257827e-17
		 -7.7037197775489451e-34 0.21845240790709736 0 -2.5950763225555562 3.9602185992748673e-05
		 -3.5606819821509816e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000004
		 1.0000000000000004 1 no;
	setAttr ".xm[235]" -type "matrix" "xform" 1.0000000000000175 1.0000000017025463 0.99999999999997302 -3.2739527144657741e-08
		 4.5213832677858711e-14 9.4761247765305471e-08 0 1.9999999523179213e-06 1.3886830885212476e-06
		 -7.0000006644477253e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999978 1 no;
	setAttr ".xm[236]" -type "matrix" "xform" 0.99999886469119492 0.9999998378343754
		 1.000000341169732 1.3606801440054768 -0.025005633275258753 0.12626211302124596 0 0.063992768526077271
		 0.85744428634643555 -0.10691262781620026 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999998246
		 0.99999999829745367 1.0000000000000271 no;
	setAttr ".xm[237]" -type "matrix" "xform" 0.99999984134809161 0.99999938823119439
		 1.0000002475590193 -1.7221446722841969 -0.016275971435477411 -0.025306486984995619 0 -0.010552272200584412
		 -0.81961327791213989 0.13341408967971802 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999998246
		 0.99999999829745367 1.0000000000000271 no;
	setAttr ".xm[238]" -type "matrix" "xform" 0.99999999999994282 0.99999999999996114
		 1.0000003189687943 3.812846171571045e-07 -9.2140178417650662e-07 -3.3134606169953766e-13 0 3.9999519998445976e-06
		 -8.0000317552730849e-06 8.8277698022665163e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1.0000000000000004 1.0000000000000004 1 no;
	setAttr ".xm[239]" -type "matrix" "xform" 0.9999999649437874 0.999999410916801 1.000000484611522 -1.6172377053289215
		 -0.047691660651812753 0.10048862733658517 0 -0.26480862498283386 -0.85484540462493896
		 0.19481898844242096 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000573
		 1.0000000000000389 0.99999968103130743 no;
	setAttr ".xm[240]" -type "matrix" "xform" 1.0000003586884676 0.99999977029710363
		 1.0000000578323605 1.5493189750389982 -0.021524521164642998 -0.02596213024395078 0 -0.069248147308826447
		 1.0913618803024292 -0.043780222535133362 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000573
		 1.0000000000000389 0.99999968103130743 no;
	setAttr ".xm[241]" -type "matrix" "xform" 0.99999999999999933 0.99999999999999922
		 0.99999999999999989 5.5511151231257876e-17 -0 -2.7755575615628938e-16 0 6.0000013633043636e-06
		 -6.0000007096050467e-06 -8.0000022997239739e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 0.99999999999999978 0.99999999999999978 1 no;
	setAttr ".xm[242]" -type "matrix" "xform" 1.0000000313653707 1.0000005797359872 1.0000005936606235 1.5983576467094776
		 0.043978191539288725 -0.0111183357486128 0 0.29781818389892578 1.2285317182540894
		 -0.24917475879192352 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000007
		 1.0000000000000009 1.0000000000000002 no;
	setAttr ".xm[243]" -type "matrix" "xform" 1.0000005583202496 0.99999973982171497
		 0.99999956766612896 -1.6653882974364476 0.052462901360085447 -0.36203537393717999 0 -0.50060009956359863
		 -1.8029539585113525 0.63873130083084106 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000007
		 1.0000000000000009 1.0000000000000002 no;
	setAttr ".xm[244]" -type "matrix" "xform" 1.0000002304809972 0.9999994561542257 0.99999972901895107 1.5055952899562846
		 -0.041522176277796828 0.10394815574482714 0 -2.7878012657165527 1.1705087423324585
		 0.049513500183820724 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000004 1.0000000000000002 no;
	setAttr ".xm[245]" -type "matrix" "xform" 1 1 1 -0.20276557828828717 -0.27590811459533865
		 0.14865123738628727 0 -1.1633833646774292 -1.3170545101165771 -0.51951736211776733 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978 0.99999999999999933
		 1.0000000000000004 no;
	setAttr ".xm[246]" -type "matrix" "xform" 0.99999999999999978 1 0.99999999999999867 -1.5707963267948968
		 -5.5511151231257852e-17 1.3877787807814459e-16 0 0.30493739247322083 -2.5539579391479492
		 0.31007054448127747 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999933 1.0000000000000004 no;
	setAttr ".xm[247]" -type "matrix" "xform" 0.99999999999999956 1.0000000000000002
		 0.99999999999999878 1.5707963267948961 5.5511151231257852e-17 2.7755575615628926e-17 0 -0.1662830263376236
		 2.3569519519805908 0.57057046890258789 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999933 1.0000000000000004 no;
	setAttr ".xm[248]" -type "matrix" "xform" 1.0000009758984074 0.99999988309838617
		 0.99999978553530289 5.1845418693295822e-07 2.6451617454025072e-07 9.9154578111536578e-07 0 -0.00013793800727768257
		 -0.00010195004278301667 7.257988907838353e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1 1 0.99999999999999978 no;
	setAttr ".xm[249]" -type "matrix" "xform" 0.99999902410255859 1.0000001169016233
		 1.0000002200988787 3.1415920810153271 -1.9991095426139886e-07 -9.9154783748211776e-07 0 -0.90344977378845215
		 -0.045640774071216583 5.8869633674621582 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999902410254493
		 1.0000001169016275 1.0000002144647431 no;
	setAttr ".xm[250]" -type "matrix" "xform" 0.99999902410255859 1.000000116901623 1.0000002200988787 -5.725744656506266e-07
		 -1.9991095437242124e-07 -9.9154783742660661e-07 0 -0.5235443115234375 -2.2767400741577148
		 -3.3924446105957031 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999902410254493
		 1.0000001169016275 1.0000002144647431 no;
	setAttr ".xm[251]" -type "matrix" "xform" 0.99999902410255781 1.0000002200988791
		 1.0000001169016228 1.5707957542204305 -1.9991095426139888e-07 -9.9154783748211797e-07 0 -1.7487281560897827
		 6.5995578765869141 -1.4417183399200439 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999902410254493
		 1.0000001169016275 1.0000002144647431 no;
	setAttr ".xm[252]" -type "matrix" "xform" 0.99999902410255781 1.0000002200988793
		 1.0000001169016228 -1.5707968993693622 -1.9991095437242108e-07 -9.9154783742660639e-07 0 -1.401767373085022
		 -5.5079455375671387 1.5861266851425171 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999902410254493
		 1.0000001169016275 1.0000002144647431 no;
	setAttr ".xm[253]" -type "matrix" "xform" 1.0000000000000002 0.99999999999999978
		 1.0000000000000002 4.6825010808855376e-12 -0.037582720016428761 -0.0057004004254963235 0 -9.2568979263305522
		 1.0202637897194222e-05 -0.00010078256310919187 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1 1.0000000000000002 1.0000000000000007 no;
	setAttr ".xm[254]" -type "matrix" "xform" 1.0000000000000002 1 1.0000000000000002 3.4694469519536142e-17
		 1.8496489062602701e-16 -2.0816681711721682e-17 0 -18.513795852661133 2.0405275791723909e-05
		 -0.00020156512620417288 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000002
		 1.0000000000000007 no;
	setAttr ".xm[255]" -type "matrix" "xform" 1.0000001976043333 0.99999991209159322
		 0.99999976127140788 -1.6555180568217371 0.067735252298769949 0.026613771512242718 0 0.33336472511291504
		 -6.2225637435913086 0.11083412170410156 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 0.99999999999999978 no;
	setAttr ".xm[256]" -type "matrix" "xform" 1.0000001976043333 0.99999991209159345
		 0.99999976127140822 1.4860745967680582 0.067735252298769838 0.026613771512242961 0 -0.67768669128417969
		 6.1670198440551758 0.69556653499603271 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 0.99999999999999978 no;
	setAttr ".xm[257]" -type "matrix" "xform" 1.0000000000000002 1.0000003443502778 1.0000003443502776 1.4423444149934301
		 1.5707963267948966 0 0 5.2845702171325684 -8.2873802185058594 -13.100000381469727 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978 0.99999999999999978
		 1 no;
	setAttr ".xm[258]" -type "matrix" "xform" 1.0000000000000002 1.0000003443502778 1.0000003443502776 1.4423444149934301
		 1.5707963267948966 0 0 -3.4642915725708008 2.4604427814483643 -19.420000076293945 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978 0.99999999999999978
		 1 no;
	setAttr ".xm[259]" -type "matrix" "xform" 1.0000000000000002 1.0000003443502778 1.0000003443502776 1.4423444149934301
		 1.5707963267948966 0 0 4.265192985534668 -0.16101375222206116 -16.729999542236328 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978 0.99999999999999978
		 1 no;
	setAttr ".xm[260]" -type "matrix" "xform" 1.0000000000000002 1.0000003443502778 1.0000003443502776 1.4423444149934301
		 1.5707963267948966 0 0 -3.3590171337127686 -2.6481573581695557 -19.299999237060547 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978 0.99999999999999978
		 1 no;
	setAttr ".xm[261]" -type "matrix" "xform" 1 0.99999999999999989 1 0.14675668491959673
		 -0.05455096215892502 3.0794566049833967 0 -2.3657262325286723 -0.11948779225349782
		 9.9690914154052734 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[262]" -type "matrix" "xform" 0.99999999999999967 0.99999999999999989
		 1 -1.1102230246251568e-16 -8.1532003370909958e-17 -0.087351016050521424 0 43.341262817382777
		 -2.5757174171303632e-14 1.0658141036401503e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1 1.0000000000000002 1 no;
	setAttr ".xm[263]" -type "matrix" "xform" 0.99999999999999989 1.0000000000000002
		 1.0000000000000002 -8.1377868058169335e-05 0.05377711914424417 0.04649739873768536 0 42.217948913574233
		 1.1102230246251565e-16 1.0658141036401503e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1.0000000000000004 1.0000000000000002 1 no;
	setAttr ".xm[264]" -type "matrix" "xform" 0.99999999999999967 1 0.99999999999999978 1.2177758801357188e-15
		 -1.1379786002407858e-15 -1.5707963267948968 0 7.0094366073608354 15.237594604492184
		 -0.53894561529159546 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 0.99999999999999978 0.99999999999999978 no;
	setAttr ".xm[265]" -type "matrix" "xform" 1 1 1 -8.1261009348538443e-05 0.0045057895521491767
		 0.046501405584295413 0 14.072649955749512 5.773159728050814e-15 0.037728950381278992 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000004 1.0000000000000002
		 1 no;
	setAttr ".xm[266]" -type "matrix" "xform" 1 1 1 -8.1261009348538443e-05 0.0045057895521491767
		 0.046501405584295413 0 28.145299911499023 7.1054273576010019e-15 0.075457900762557983 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000004 1.0000000000000002
		 1 no;
	setAttr ".xm[267]" -type "matrix" "xform" 1 1 1 -3.6039292247742798e-12 0.0045065222090265354
		 -0.022816700021500685 0 14.447087287902832 6.2172489379008766e-15 -3.5527136788005009e-15 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000002 1 no;
	setAttr ".xm[268]" -type "matrix" "xform" 1 1 1 -3.6039292247742798e-12 0.0045065222090265354
		 -0.022816700021500685 0 28.894174575805664 7.9936057773011271e-15 -3.5527136788005009e-14 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000002 1 no;
	setAttr ".xm[269]" -type "matrix" "xform" 1 1 1 0.14675668491959665 -0.054550962158925013
		 -0.062136048606397057 0 -2.3657112121582031 -0.11004376411438344 -9.969202995300293 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[270]" -type "matrix" "xform" 0.99999999999999967 0.99999999999999967
		 0.99999999999999989 -5.5511151231257864e-17 -0 -0.087351016050520799 0 -43.341308593749993
		 6.2172489379008766e-15 5.3290705182007514e-15 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1 1 1 no;
	setAttr ".xm[271]" -type "matrix" "xform" 1.0000000000000004 1.0000000000000011 1.0000000000000004 -8.1377868058141756e-05
		 0.053777119144244226 0.046497398737685401 0 -42.217914581298842 -3.5527136788005009e-15
		 5.3290705182007514e-15 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000004
		 1.0000000000000004 1.0000000000000002 no;
	setAttr ".xm[272]" -type "matrix" "xform" 0.99999999999999956 1.0000000000000002
		 0.99999999999999978 1.5785983631388942e-16 -1.110223024625157e-16 -1.5707963267948968 0 -7.0094366073608327
		 -15.237588882446284 0.53888744115829468 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 0.99999999999999889 0.99999999999999956 no;
	setAttr ".xm[273]" -type "matrix" "xform" 1 1 1 -8.1261009348538443e-05 0.0045057895521491767
		 0.046501405584295413 0 -14.072638511657715 2.2204460492503131e-15 1.9539925233402755e-14 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000004 1.0000000000000004
		 1.0000000000000002 no;
	setAttr ".xm[274]" -type "matrix" "xform" 1 1 1 -8.1261009348538443e-05 0.0045057895521491767
		 0.046501405584295413 0 -28.14527702331543 5.0670109885686543e-06 -0.075448110699653625 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000004 1.0000000000000004
		 1.0000000000000002 no;
	setAttr ".xm[275]" -type "matrix" "xform" 1 1 1 -3.6039292247742798e-12 0.0045065222090265354
		 -0.022816700021500685 0 -14.447102546691895 -1.7763568394002505e-15 3.5527136788005009e-15 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[276]" -type "matrix" "xform" 1 1 1 -3.6039292247742798e-12 0.0045065222090265354
		 -0.022816700021500685 0 -28.894205093383789 -2.2688980152452132e-06 -8.0748641266836785e-06 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[277]" -type "matrix" "xform" 1 1 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0
		 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[278]" -type "matrix" "xform" 1 1 1 1.1950811745653398 -0.68783621143055851
		 0.93665733272538265 0 -47.768318176269531 -15.69880485534668 104.4664306640625 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[279]" -type "matrix" "xform" 1 1 1 3.8857805861880479e-16 -3.05311331771918e-16
		 -5.5511151231257889e-17 0 -7.1054273576010019e-15 0 7.1054273576010019e-15 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[280]" -type "matrix" "xform" 1 1 1 -1.8803756031765697 -0.59405406535441252
		 -2.3475899264856186 0 43.733570098876953 -61.669849395751953 58.408111572265625 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[281]" -type "matrix" "xform" 1 1 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0
		 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[282]" -type "matrix" "xform" 1 1 1 1.5715746675411473 -1.5392348934121389
		 -1.4229168665858911 0 14.087671279907227 0.99425750970840454 8.2376375198364258 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[283]" -type "matrix" "xform" 1 1 1 -1.5700179860486319 1.5392348934121389
		 1.4229168665858911 0 -14.087558746337891 0.98483455181121826 8.2382316589355469 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[284]" -type "matrix" "xform" 1 1 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0
		 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[285]" -type "matrix" "xform" 1 1 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0
		 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[286]" -type "matrix" "xform" 1 1 1 0 0 0 0 2.8421709430404007e-14
		 0 168 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[287]" -type "matrix" "xform" 1 1 1 0 0 0 0 0 0 -3 0 0 0 0 0 0 0
		 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr -s 288 ".m";
	setAttr -s 288 ".p";
	setAttr ".bp" yes;
select -ne :time1;
	setAttr ".o" 0;
select -ne :hardwareRenderingGlobals;
	setAttr ".otfna" -type "stringArray" 22 "NURBS Curves" "NURBS Surfaces" "Polygons" "Subdiv Surface" "Particles" "Particle Instance" "Fluids" "Strokes" "Image Planes" "UI" "Lights" "Cameras" "Locators" "Joints" "IK Handles" "Deformers" "Motion Trails" "Components" "Hair Systems" "Follicles" "Misc. UI" "Ornaments"  ;
	setAttr ".otfva" -type "Int32Array" 22 0 1 1 1 1 1
		 1 1 1 0 0 0 0 0 0 0 0 0
		 0 0 0 0 ;
	setAttr ".fprt" yes;
	setAttr ".rtfm" 1;
select -ne :renderPartition;
	setAttr -s 3 ".st";
select -ne :renderGlobalsList1;
select -ne :defaultShaderList1;
	setAttr -s 7 ".s";
select -ne :postProcessList1;
	setAttr -s 2 ".p";
select -ne :defaultRenderUtilityList1;
	setAttr -s 3 ".u";
select -ne :defaultRenderingList1;
select -ne :defaultTextureList1;
	setAttr -s 2 ".tx";
select -ne :standardSurface1;
	setAttr ".bc" -type "float3" 0.40000001 0.40000001 0.40000001 ;
	setAttr ".sr" 0.5;
select -ne :openPBR_shader1;
	setAttr ".bc" -type "float3" 0.40000001 0.40000001 0.40000001 ;
	setAttr ".sr" 0.5;
select -ne :initialShadingGroup;
	setAttr ".ro" yes;
select -ne :initialParticleSE;
	setAttr ".ro" yes;
select -ne :defaultRenderGlobals;
	addAttr -ci true -h true -sn "dss" -ln "defaultSurfaceShader" -dt "string";
	setAttr ".dss" -type "string" "openPBR_shader1";
select -ne :defaultResolution;
	setAttr ".pa" 1;
select -ne :defaultColorMgtGlobals;
	setAttr ".cfe" yes;
	setAttr ".cfp" -type "string" "<MAYA_RESOURCES>/OCIO-configs/Maya2022-default/config.ocio";
	setAttr ".vtn" -type "string" "ACES 1.0 SDR-video (sRGB)";
	setAttr ".vn" -type "string" "ACES 1.0 SDR-video";
	setAttr ".dn" -type "string" "sRGB";
	setAttr ".wsn" -type "string" "ACEScg";
	setAttr ".otn" -type "string" "ACES 1.0 SDR-video (sRGB)";
	setAttr ".potn" -type "string" "ACES 1.0 SDR-video (sRGB)";
select -ne :hardwareRenderGlobals;
	setAttr ".ctrs" 256;
	setAttr ".btrs" 512;
connectAttr "root.s" "pelvis.is";
connectAttr "pelvis.s" "spine_01.is";
connectAttr "spine_01.s" "spine_02.is";
connectAttr "spine_02.s" "spine_03.is";
connectAttr "spine_03.s" "spine_04.is";
connectAttr "spine_04.s" "spine_05.is";
connectAttr "spine_05.s" "neck_01.is";
connectAttr "neck_01.s" "neck_02.is";
connectAttr "neck_02.s" "head.is";
connectAttr "head.s" "dread_front_01_01.is";
connectAttr "dread_front_01_01.s" "dread_front_01_02.is";
connectAttr "dread_front_01_02.s" "dread_front_01_03.is";
connectAttr "dread_front_01_03.s" "dread_front_01_04.is";
connectAttr "dread_front_01_04.s" "dread_front_01_05.is";
connectAttr "dread_front_01_05.s" "dread_front_01_06.is";
connectAttr "head.s" "dread_front_02_01.is";
connectAttr "dread_front_02_01.s" "dread_front_02_02.is";
connectAttr "dread_front_02_02.s" "dread_front_02_03.is";
connectAttr "dread_front_02_03.s" "dread_front_02_04.is";
connectAttr "dread_front_02_04.s" "dread_front_02_05.is";
connectAttr "dread_front_02_05.s" "dread_front_02_06.is";
connectAttr "dread_front_02_06.s" "dread_front_02_07.is";
connectAttr "dread_front_02_07.s" "dread_front_02_08.is";
connectAttr "head.s" "dread_front_03_01.is";
connectAttr "dread_front_03_01.s" "dread_front_03_02.is";
connectAttr "dread_front_03_02.s" "dread_front_03_03.is";
connectAttr "dread_front_03_03.s" "dread_front_03_04.is";
connectAttr "dread_front_03_04.s" "dread_front_03_05.is";
connectAttr "dread_front_03_05.s" "dread_front_03_06.is";
connectAttr "dread_front_03_06.s" "dread_front_03_07.is";
connectAttr "head.s" "dread_front_04_01.is";
connectAttr "dread_front_04_01.s" "dread_front_04_02.is";
connectAttr "dread_front_04_02.s" "dread_front_04_03.is";
connectAttr "dread_front_04_03.s" "dread_front_04_04.is";
connectAttr "dread_front_04_04.s" "dread_front_04_05.is";
connectAttr "dread_front_04_05.s" "dread_front_04_06.is";
connectAttr "head.s" "dread_front_05_01.is";
connectAttr "dread_front_05_01.s" "dread_front_05_02.is";
connectAttr "dread_front_05_02.s" "dread_front_05_03.is";
connectAttr "dread_front_05_03.s" "dread_front_05_04.is";
connectAttr "dread_front_05_04.s" "dread_front_05_05.is";
connectAttr "dread_front_05_05.s" "dread_front_05_06.is";
connectAttr "dread_front_05_06.s" "dread_front_05_07.is";
connectAttr "dread_front_05_07.s" "dread_front_05_08.is";
connectAttr "dread_front_05_08.s" "dread_front_05_09.is";
connectAttr "head.s" "dread_front_06_01.is";
connectAttr "dread_front_06_01.s" "dread_front_06_02.is";
connectAttr "dread_front_06_02.s" "dread_front_06_03.is";
connectAttr "dread_front_06_03.s" "dread_front_06_04.is";
connectAttr "dread_front_06_04.s" "dread_front_06_05.is";
connectAttr "dread_front_06_05.s" "dread_front_06_06.is";
connectAttr "head.s" "dread_front_07_01.is";
connectAttr "dread_front_07_01.s" "dread_front_07_02.is";
connectAttr "dread_front_07_02.s" "dread_front_07_03.is";
connectAttr "dread_front_07_03.s" "dread_front_07_04.is";
connectAttr "dread_front_07_04.s" "dread_front_07_05.is";
connectAttr "dread_front_07_05.s" "dread_front_07_06.is";
connectAttr "dread_front_07_06.s" "dread_front_07_07.is";
connectAttr "head.s" "dread_front_08_01.is";
connectAttr "dread_front_08_01.s" "dread_front_08_02.is";
connectAttr "dread_front_08_02.s" "dread_front_08_03.is";
connectAttr "dread_front_08_03.s" "dread_front_08_04.is";
connectAttr "dread_front_08_04.s" "dread_front_08_05.is";
connectAttr "dread_front_08_05.s" "dread_front_08_06.is";
connectAttr "dread_front_08_06.s" "dread_front_08_07.is";
connectAttr "dread_front_08_07.s" "dread_front_08_08.is";
connectAttr "head.s" "dread_front_09_01.is";
connectAttr "dread_front_09_01.s" "dread_front_09_02.is";
connectAttr "dread_front_09_02.s" "dread_front_09_03.is";
connectAttr "dread_front_09_03.s" "dread_front_09_04.is";
connectAttr "dread_front_09_04.s" "dread_front_09_05.is";
connectAttr "dread_front_09_05.s" "dread_front_09_06.is";
connectAttr "head.s" "dread_transition_r_01.is";
connectAttr "dread_transition_r_01.s" "dread_transition_r_02.is";
connectAttr "dread_transition_r_02.s" "dread_transition_r_03.is";
connectAttr "dread_transition_r_03.s" "dread_transition_r_04.is";
connectAttr "dread_transition_r_04.s" "dread_transition_r_05.is";
connectAttr "dread_transition_r_05.s" "dread_transition_r_06.is";
connectAttr "dread_transition_r_06.s" "dread_transition_r_07.is";
connectAttr "head.s" "dread_transition_l_01.is";
connectAttr "dread_transition_l_01.s" "dread_transition_l_02.is";
connectAttr "dread_transition_l_02.s" "dread_transition_l_03.is";
connectAttr "dread_transition_l_03.s" "dread_transition_l_04.is";
connectAttr "dread_transition_l_04.s" "dread_transition_l_05.is";
connectAttr "dread_transition_l_05.s" "dread_transition_l_06.is";
connectAttr "dread_transition_l_06.s" "dread_transition_l_07.is";
connectAttr "spine_05.s" "clavicle_l.is";
connectAttr "clavicle_l.s" "upperarm_l.is";
connectAttr "upperarm_l.s" "lowerarm_l.is";
connectAttr "lowerarm_l.s" "lowerarm_twist_02_l.is";
connectAttr "lowerarm_l.s" "lowerarm_twist_01_l.is";
connectAttr "lowerarm_l.s" "hand_l.is";
connectAttr "hand_l.s" "middle_metacarpal_l.is";
connectAttr "middle_metacarpal_l.s" "middle_01_l.is";
connectAttr "middle_01_l.s" "middle_02_l.is";
connectAttr "middle_02_l.s" "middle_03_l.is";
connectAttr "middle_03_l.s" "middle_03_half_l.is";
connectAttr "middle_03_half_l.s" "middle_03_in_l.is";
connectAttr "middle_03_half_l.s" "middle_02_dip_l.is";
connectAttr "middle_02_l.s" "middle_02_half_l.is";
connectAttr "middle_02_half_l.s" "middle_02_pip_l.is";
connectAttr "middle_02_half_l.s" "middle_02_in_l.is";
connectAttr "middle_01_l.s" "middle_01_half_l.is";
connectAttr "middle_01_half_l.s" "middle_01_mcp_l.is";
connectAttr "middle_01_half_l.s" "middle_01_palm_l.is";
connectAttr "middle_metacarpal_l.s" "middle_metacarpal_slide_l.is";
connectAttr "hand_l.s" "pinky_metacarpal_l.is";
connectAttr "pinky_metacarpal_l.s" "pinky_01_l.is";
connectAttr "pinky_01_l.s" "pinky_02_l.is";
connectAttr "pinky_02_l.s" "pinky_03_l.is";
connectAttr "pinky_03_l.s" "pinky_03_half_l.is";
connectAttr "pinky_03_half_l.s" "pinky_03_in_l.is";
connectAttr "pinky_03_half_l.s" "pinky_02_dip_l.is";
connectAttr "pinky_02_l.s" "pinky_02_half_l.is";
connectAttr "pinky_02_half_l.s" "pinky_02_in_l.is";
connectAttr "pinky_02_half_l.s" "pinky_02_pip_l.is";
connectAttr "pinky_01_l.s" "pinky_01_half_l.is";
connectAttr "pinky_01_half_l.s" "pinky_01_mcp_l.is";
connectAttr "pinky_01_half_l.s" "pinky_01_palm_l.is";
connectAttr "pinky_metacarpal_l.s" "pinky_metacarpal_slide_l.is";
connectAttr "hand_l.s" "ring_metacarpal_l.is";
connectAttr "ring_metacarpal_l.s" "ring_01_l.is";
connectAttr "ring_01_l.s" "ring_02_l.is";
connectAttr "ring_02_l.s" "ring_03_l.is";
connectAttr "ring_03_l.s" "ring_03_half_l.is";
connectAttr "ring_03_half_l.s" "ring_02_dip_l.is";
connectAttr "ring_03_half_l.s" "ring_03_in_l.is";
connectAttr "ring_02_l.s" "ring_02_half_l.is";
connectAttr "ring_02_half_l.s" "ring_02_in_l.is";
connectAttr "ring_02_half_l.s" "ring_02_pip_l.is";
connectAttr "ring_01_l.s" "ring_01_half_l.is";
connectAttr "ring_01_half_l.s" "ring_01_mcp_l.is";
connectAttr "ring_01_half_l.s" "ring_01_palm_l.is";
connectAttr "ring_metacarpal_l.s" "ring_metacarpal_slide_l.is";
connectAttr "hand_l.s" "thumb_01_l.is";
connectAttr "thumb_01_l.s" "thumb_02_l.is";
connectAttr "thumb_02_l.s" "thumb_03_l.is";
connectAttr "thumb_03_l.s" "thumb_03_half_l.is";
connectAttr "thumb_03_half_l.s" "thumb_03_pip_l.is";
connectAttr "thumb_03_half_l.s" "thumb_03_in_l.is";
connectAttr "thumb_02_l.s" "thumb_02_half_l.is";
connectAttr "thumb_02_half_l.s" "thumb_02_in_l.is";
connectAttr "thumb_02_half_l.s" "thumb_02_mcp_l.is";
connectAttr "thumb_01_l.s" "thumb_01_side_out_l.is";
connectAttr "thumb_01_l.s" "thumb_01_side_inn_l.is";
connectAttr "hand_l.s" "index_metacarpal_l.is";
connectAttr "index_metacarpal_l.s" "index_01_l.is";
connectAttr "index_01_l.s" "index_02_l.is";
connectAttr "index_02_l.s" "index_03_l.is";
connectAttr "index_03_l.s" "index_03_half_l.is";
connectAttr "index_03_half_l.s" "index_02_dip_l.is";
connectAttr "index_03_half_l.s" "index_03_in_l.is";
connectAttr "index_02_l.s" "index_02_half_l.is";
connectAttr "index_02_half_l.s" "index_02_in_l.is";
connectAttr "index_02_half_l.s" "index_02_pip_l.is";
connectAttr "index_01_l.s" "index_01_half_l.is";
connectAttr "index_01_half_l.s" "index_01_mcp_l.is";
connectAttr "index_01_half_l.s" "index_01_palm_l.is";
connectAttr "index_metacarpal_l.s" "index_metacarpal_slide_l.is";
connectAttr "hand_l.s" "weapon_l.is";
connectAttr "hand_l.s" "wrist_inner_l.is";
connectAttr "hand_l.s" "wrist_outer_l.is";
connectAttr "lowerarm_l.s" "lowerarm_correctiveRoot_l.is";
connectAttr "lowerarm_correctiveRoot_l.s" "lowerarm_in_l.is";
connectAttr "lowerarm_correctiveRoot_l.s" "lowerarm_out_l.is";
connectAttr "lowerarm_correctiveRoot_l.s" "lowerarm_fwd_l.is";
connectAttr "lowerarm_correctiveRoot_l.s" "lowerarm_bck_l.is";
connectAttr "upperarm_l.s" "upperarm_twist_01_l.is";
connectAttr "upperarm_l.s" "upperarm_twist_02_l.is";
connectAttr "upperarm_twist_02_l.s" "upperarm_tricep_l.is";
connectAttr "upperarm_twist_02_l.s" "upperarm_bicep_l.is";
connectAttr "spine_05.s" "clavicle_r.is";
connectAttr "clavicle_r.s" "upperarm_r.is";
connectAttr "upperarm_r.s" "lowerarm_r.is";
connectAttr "lowerarm_r.s" "lowerarm_twist_02_r.is";
connectAttr "lowerarm_r.s" "lowerarm_twist_01_r.is";
connectAttr "lowerarm_r.s" "hand_r.is";
connectAttr "hand_r.s" "middle_metacarpal_r.is";
connectAttr "middle_metacarpal_r.s" "middle_01_r.is";
connectAttr "middle_01_r.s" "middle_02_r.is";
connectAttr "middle_02_r.s" "middle_03_r.is";
connectAttr "middle_03_r.s" "middle_03_half_r.is";
connectAttr "middle_03_half_r.s" "middle_03_in_r.is";
connectAttr "middle_03_half_r.s" "middle_02_dip_r.is";
connectAttr "middle_02_r.s" "middle_02_half_r.is";
connectAttr "middle_02_half_r.s" "middle_02_pip_r.is";
connectAttr "middle_02_half_r.s" "middle_02_in_r.is";
connectAttr "middle_01_r.s" "middle_01_half_r.is";
connectAttr "middle_01_half_r.s" "middle_01_mcp_r.is";
connectAttr "middle_01_half_r.s" "middle_01_palm_r.is";
connectAttr "middle_metacarpal_r.s" "middle_metacarpal_slide_r.is";
connectAttr "hand_r.s" "pinky_metacarpal_r.is";
connectAttr "pinky_metacarpal_r.s" "pinky_01_r.is";
connectAttr "pinky_01_r.s" "pinky_02_r.is";
connectAttr "pinky_02_r.s" "pinky_03_r.is";
connectAttr "pinky_03_r.s" "pinky_03_half_r.is";
connectAttr "pinky_03_half_r.s" "pinky_03_in_r.is";
connectAttr "pinky_03_half_r.s" "pinky_02_dip_r.is";
connectAttr "pinky_02_r.s" "pinky_02_half_r.is";
connectAttr "pinky_02_half_r.s" "pinky_02_in_r.is";
connectAttr "pinky_02_half_r.s" "pinky_02_pip_r.is";
connectAttr "pinky_01_r.s" "pinky_01_half_r.is";
connectAttr "pinky_01_half_r.s" "pinky_01_mcp_r.is";
connectAttr "pinky_01_half_r.s" "pinky_01_palm_r.is";
connectAttr "pinky_metacarpal_r.s" "pinky_metacarpal_slide_r.is";
connectAttr "hand_r.s" "ring_metacarpal_r.is";
connectAttr "ring_metacarpal_r.s" "ring_01_r.is";
connectAttr "ring_01_r.s" "ring_02_r.is";
connectAttr "ring_02_r.s" "ring_03_r.is";
connectAttr "ring_03_r.s" "ring_03_half_r.is";
connectAttr "ring_03_half_r.s" "ring_02_dip_r.is";
connectAttr "ring_03_half_r.s" "ring_03_in_r.is";
connectAttr "ring_02_r.s" "ring_02_half_r.is";
connectAttr "ring_02_half_r.s" "ring_02_in_r.is";
connectAttr "ring_02_half_r.s" "ring_02_pip_r.is";
connectAttr "ring_01_r.s" "ring_01_half_r.is";
connectAttr "ring_01_half_r.s" "ring_01_mcp_r.is";
connectAttr "ring_01_half_r.s" "ring_01_palm_r.is";
connectAttr "ring_metacarpal_r.s" "ring_metacarpal_slide_r.is";
connectAttr "hand_r.s" "thumb_01_r.is";
connectAttr "thumb_01_r.s" "thumb_02_r.is";
connectAttr "thumb_02_r.s" "thumb_03_r.is";
connectAttr "thumb_03_r.s" "thumb_03_half_r.is";
connectAttr "thumb_03_half_r.s" "thumb_03_pip_r.is";
connectAttr "thumb_03_half_r.s" "thumb_03_in_r.is";
connectAttr "thumb_02_r.s" "thumb_02_half_r.is";
connectAttr "thumb_02_half_r.s" "thumb_02_in_r.is";
connectAttr "thumb_02_half_r.s" "thumb_02_mcp_r.is";
connectAttr "thumb_01_r.s" "thumb_01_side_out_r.is";
connectAttr "thumb_01_r.s" "thumb_01_side_inn_r.is";
connectAttr "hand_r.s" "index_metacarpal_r.is";
connectAttr "index_metacarpal_r.s" "index_01_r.is";
connectAttr "index_01_r.s" "index_02_r.is";
connectAttr "index_02_r.s" "index_03_r.is";
connectAttr "index_03_r.s" "index_03_half_r.is";
connectAttr "index_03_half_r.s" "index_02_dip_r.is";
connectAttr "index_03_half_r.s" "index_03_in_r.is";
connectAttr "index_02_r.s" "index_02_half_r.is";
connectAttr "index_02_half_r.s" "index_02_in_r.is";
connectAttr "index_02_half_r.s" "index_02_pip_r.is";
connectAttr "index_01_r.s" "index_01_half_r.is";
connectAttr "index_01_half_r.s" "index_01_mcp_r.is";
connectAttr "index_01_half_r.s" "index_01_palm_r.is";
connectAttr "index_metacarpal_r.s" "index_metacarpal_slide_r.is";
connectAttr "hand_r.s" "weapon_r.is";
connectAttr "hand_r.s" "wrist_inner_r.is";
connectAttr "hand_r.s" "wrist_outer_r.is";
connectAttr "lowerarm_r.s" "lowerarm_correctiveRoot_r.is";
connectAttr "lowerarm_correctiveRoot_r.s" "lowerarm_in_r.is";
connectAttr "lowerarm_correctiveRoot_r.s" "lowerarm_out_r.is";
connectAttr "lowerarm_correctiveRoot_r.s" "lowerarm_fwd_r.is";
connectAttr "lowerarm_correctiveRoot_r.s" "lowerarm_bck_r.is";
connectAttr "upperarm_r.s" "upperarm_twist_01_r.is";
connectAttr "upperarm_r.s" "upperarm_twist_02_r.is";
connectAttr "upperarm_twist_02_r.s" "upperarm_tricep_r.is";
connectAttr "upperarm_twist_02_r.s" "upperarm_bicep_r.is";
connectAttr "spine_02.s" "belt_pouch_l.is";
connectAttr "spine_02.s" "belt_flask_l.is";
connectAttr "spine_02.s" "belt_bottleUpper_l.is";
connectAttr "spine_02.s" "belt_bottleLower_l.is";
connectAttr "pelvis.s" "thigh_r.is";
connectAttr "thigh_r.s" "calf_r.is";
connectAttr "calf_r.s" "foot_r.is";
connectAttr "foot_r.s" "ball_r.is";
connectAttr "calf_r.s" "calf_twist_02_r.is";
connectAttr "calf_r.s" "calf_twist_01_r.is";
connectAttr "thigh_r.s" "thigh_twist_01_r.is";
connectAttr "thigh_r.s" "thigh_twist_02_r.is";
connectAttr "pelvis.s" "thigh_l.is";
connectAttr "thigh_l.s" "calf_l.is";
connectAttr "calf_l.s" "foot_l.is";
connectAttr "foot_l.s" "ball_l.is";
connectAttr "calf_l.s" "calf_twist_02_l.is";
connectAttr "calf_l.s" "calf_twist_01_l.is";
connectAttr "thigh_l.s" "thigh_twist_01_l.is";
connectAttr "thigh_l.s" "thigh_twist_02_l.is";
connectAttr "root.s" "ik_hand_root.is";
connectAttr "ik_hand_root.s" "ik_hand_gun.is";
connectAttr "ik_hand_gun.s" "ik_hand_r.is";
connectAttr "ik_hand_gun.s" "ik_hand_l.is";
connectAttr "root.s" "ik_foot_root.is";
connectAttr "ik_foot_root.s" "ik_foot_l.is";
connectAttr "ik_foot_root.s" "ik_foot_r.is";
connectAttr "root.s" "interaction.is";
connectAttr "root.s" "center_of_mass.is";
connectAttr "root.s" "camera_root.is";
connectAttr "camera_root.s" "camera_bone.is";
connectAttr "Cape_skinCluster.og[0]" "CapeShape.i";
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "skeldarTexture_MainHero_CapeSG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "skeldarTexture_MainHero_CapeSG.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "CapeShapeOrig.w" "Cape_skinCluster.ip[0].ig";
connectAttr "CapeShapeOrig.o" "Cape_skinCluster.orggeom[0]";
connectAttr "pelvis.wm" "Cape_skinCluster.ma[0]";
connectAttr "spine_01.wm" "Cape_skinCluster.ma[1]";
connectAttr "spine_02.wm" "Cape_skinCluster.ma[2]";
connectAttr "spine_03.wm" "Cape_skinCluster.ma[3]";
connectAttr "spine_04.wm" "Cape_skinCluster.ma[4]";
connectAttr "spine_05.wm" "Cape_skinCluster.ma[5]";
connectAttr "neck_01.wm" "Cape_skinCluster.ma[6]";
connectAttr "clavicle_l.wm" "Cape_skinCluster.ma[7]";
connectAttr "upperarm_l.wm" "Cape_skinCluster.ma[8]";
connectAttr "upperarm_twist_01_l.wm" "Cape_skinCluster.ma[9]";
connectAttr "clavicle_r.wm" "Cape_skinCluster.ma[10]";
connectAttr "upperarm_r.wm" "Cape_skinCluster.ma[11]";
connectAttr "pelvis.liw" "Cape_skinCluster.lw[0]";
connectAttr "spine_01.liw" "Cape_skinCluster.lw[1]";
connectAttr "spine_02.liw" "Cape_skinCluster.lw[2]";
connectAttr "spine_03.liw" "Cape_skinCluster.lw[3]";
connectAttr "spine_04.liw" "Cape_skinCluster.lw[4]";
connectAttr "spine_05.liw" "Cape_skinCluster.lw[5]";
connectAttr "neck_01.liw" "Cape_skinCluster.lw[6]";
connectAttr "clavicle_l.liw" "Cape_skinCluster.lw[7]";
connectAttr "upperarm_l.liw" "Cape_skinCluster.lw[8]";
connectAttr "upperarm_twist_01_l.liw" "Cape_skinCluster.lw[9]";
connectAttr "clavicle_r.liw" "Cape_skinCluster.lw[10]";
connectAttr "upperarm_r.liw" "Cape_skinCluster.lw[11]";
connectAttr "pelvis.obcc" "Cape_skinCluster.ifcl[0]";
connectAttr "spine_01.obcc" "Cape_skinCluster.ifcl[1]";
connectAttr "spine_02.obcc" "Cape_skinCluster.ifcl[2]";
connectAttr "spine_03.obcc" "Cape_skinCluster.ifcl[3]";
connectAttr "spine_04.obcc" "Cape_skinCluster.ifcl[4]";
connectAttr "spine_05.obcc" "Cape_skinCluster.ifcl[5]";
connectAttr "neck_01.obcc" "Cape_skinCluster.ifcl[6]";
connectAttr "clavicle_l.obcc" "Cape_skinCluster.ifcl[7]";
connectAttr "upperarm_l.obcc" "Cape_skinCluster.ifcl[8]";
connectAttr "upperarm_twist_01_l.obcc" "Cape_skinCluster.ifcl[9]";
connectAttr "clavicle_r.obcc" "Cape_skinCluster.ifcl[10]";
connectAttr "upperarm_r.obcc" "Cape_skinCluster.ifcl[11]";
connectAttr "bindPose1.msg" "Cape_skinCluster.bp";
connectAttr "MainHero_Cape_color.oc" "skeldarTexture_MainHero_Cape.c";
connectAttr "MainHero_Cape_bump.o" "skeldarTexture_MainHero_Cape.n";
connectAttr ":defaultColorMgtGlobals.cme" "MainHero_Cape_color.cme";
connectAttr ":defaultColorMgtGlobals.cfe" "MainHero_Cape_color.cmcf";
connectAttr ":defaultColorMgtGlobals.cfp" "MainHero_Cape_color.cmcp";
connectAttr ":defaultColorMgtGlobals.wsn" "MainHero_Cape_color.ws";
connectAttr "MainHero_Cape_color_place2d.c" "MainHero_Cape_color.c";
connectAttr "MainHero_Cape_color_place2d.tf" "MainHero_Cape_color.tf";
connectAttr "MainHero_Cape_color_place2d.rf" "MainHero_Cape_color.rf";
connectAttr "MainHero_Cape_color_place2d.mu" "MainHero_Cape_color.mu";
connectAttr "MainHero_Cape_color_place2d.mv" "MainHero_Cape_color.mv";
connectAttr "MainHero_Cape_color_place2d.s" "MainHero_Cape_color.s";
connectAttr "MainHero_Cape_color_place2d.wu" "MainHero_Cape_color.wu";
connectAttr "MainHero_Cape_color_place2d.wv" "MainHero_Cape_color.wv";
connectAttr "MainHero_Cape_color_place2d.re" "MainHero_Cape_color.re";
connectAttr "MainHero_Cape_color_place2d.of" "MainHero_Cape_color.of";
connectAttr "MainHero_Cape_color_place2d.r" "MainHero_Cape_color.ro";
connectAttr "MainHero_Cape_color_place2d.n" "MainHero_Cape_color.n";
connectAttr "MainHero_Cape_color_place2d.vt1" "MainHero_Cape_color.vt1";
connectAttr "MainHero_Cape_color_place2d.vt2" "MainHero_Cape_color.vt2";
connectAttr "MainHero_Cape_color_place2d.vt3" "MainHero_Cape_color.vt3";
connectAttr "MainHero_Cape_color_place2d.vc1" "MainHero_Cape_color.vc1";
connectAttr "MainHero_Cape_color_place2d.o" "MainHero_Cape_color.uv";
connectAttr "MainHero_Cape_color_place2d.ofs" "MainHero_Cape_color.fs";
connectAttr "skeldarTexture_MainHero_Cape.oc" "skeldarTexture_MainHero_CapeSG.ss"
		;
connectAttr "CapeShape.iog" "skeldarTexture_MainHero_CapeSG.dsm" -na;
connectAttr "skeldarTexture_MainHero_CapeSG.msg" "materialInfo1.sg";
connectAttr ":defaultColorMgtGlobals.cme" "MainHero_Cape_normal.cme";
connectAttr ":defaultColorMgtGlobals.cfe" "MainHero_Cape_normal.cmcf";
connectAttr ":defaultColorMgtGlobals.cfp" "MainHero_Cape_normal.cmcp";
connectAttr ":defaultColorMgtGlobals.wsn" "MainHero_Cape_normal.ws";
connectAttr "MainHero_Cape_normal_place2d.c" "MainHero_Cape_normal.c";
connectAttr "MainHero_Cape_normal_place2d.tf" "MainHero_Cape_normal.tf";
connectAttr "MainHero_Cape_normal_place2d.rf" "MainHero_Cape_normal.rf";
connectAttr "MainHero_Cape_normal_place2d.mu" "MainHero_Cape_normal.mu";
connectAttr "MainHero_Cape_normal_place2d.mv" "MainHero_Cape_normal.mv";
connectAttr "MainHero_Cape_normal_place2d.s" "MainHero_Cape_normal.s";
connectAttr "MainHero_Cape_normal_place2d.wu" "MainHero_Cape_normal.wu";
connectAttr "MainHero_Cape_normal_place2d.wv" "MainHero_Cape_normal.wv";
connectAttr "MainHero_Cape_normal_place2d.re" "MainHero_Cape_normal.re";
connectAttr "MainHero_Cape_normal_place2d.of" "MainHero_Cape_normal.of";
connectAttr "MainHero_Cape_normal_place2d.r" "MainHero_Cape_normal.ro";
connectAttr "MainHero_Cape_normal_place2d.n" "MainHero_Cape_normal.n";
connectAttr "MainHero_Cape_normal_place2d.vt1" "MainHero_Cape_normal.vt1";
connectAttr "MainHero_Cape_normal_place2d.vt2" "MainHero_Cape_normal.vt2";
connectAttr "MainHero_Cape_normal_place2d.vt3" "MainHero_Cape_normal.vt3";
connectAttr "MainHero_Cape_normal_place2d.vc1" "MainHero_Cape_normal.vc1";
connectAttr "MainHero_Cape_normal_place2d.o" "MainHero_Cape_normal.uv";
connectAttr "MainHero_Cape_normal_place2d.ofs" "MainHero_Cape_normal.fs";
connectAttr "MainHero_Cape_normal.oa" "MainHero_Cape_bump.bv";
connectAttr "root.msg" "bindPose1.m[0]";
connectAttr "pelvis.msg" "bindPose1.m[1]";
connectAttr "spine_01.msg" "bindPose1.m[2]";
connectAttr "spine_02.msg" "bindPose1.m[3]";
connectAttr "spine_03.msg" "bindPose1.m[4]";
connectAttr "spine_04.msg" "bindPose1.m[5]";
connectAttr "spine_05.msg" "bindPose1.m[6]";
connectAttr "neck_01.msg" "bindPose1.m[7]";
connectAttr "neck_02.msg" "bindPose1.m[8]";
connectAttr "head.msg" "bindPose1.m[9]";
connectAttr "dread_front_01_01.msg" "bindPose1.m[10]";
connectAttr "dread_front_01_02.msg" "bindPose1.m[11]";
connectAttr "dread_front_01_03.msg" "bindPose1.m[12]";
connectAttr "dread_front_01_04.msg" "bindPose1.m[13]";
connectAttr "dread_front_01_05.msg" "bindPose1.m[14]";
connectAttr "dread_front_01_06.msg" "bindPose1.m[15]";
connectAttr "dread_front_02_01.msg" "bindPose1.m[16]";
connectAttr "dread_front_02_02.msg" "bindPose1.m[17]";
connectAttr "dread_front_02_03.msg" "bindPose1.m[18]";
connectAttr "dread_front_02_04.msg" "bindPose1.m[19]";
connectAttr "dread_front_02_05.msg" "bindPose1.m[20]";
connectAttr "dread_front_02_06.msg" "bindPose1.m[21]";
connectAttr "dread_front_02_07.msg" "bindPose1.m[22]";
connectAttr "dread_front_02_08.msg" "bindPose1.m[23]";
connectAttr "dread_front_03_01.msg" "bindPose1.m[24]";
connectAttr "dread_front_03_02.msg" "bindPose1.m[25]";
connectAttr "dread_front_03_03.msg" "bindPose1.m[26]";
connectAttr "dread_front_03_04.msg" "bindPose1.m[27]";
connectAttr "dread_front_03_05.msg" "bindPose1.m[28]";
connectAttr "dread_front_03_06.msg" "bindPose1.m[29]";
connectAttr "dread_front_03_07.msg" "bindPose1.m[30]";
connectAttr "dread_front_04_01.msg" "bindPose1.m[31]";
connectAttr "dread_front_04_02.msg" "bindPose1.m[32]";
connectAttr "dread_front_04_03.msg" "bindPose1.m[33]";
connectAttr "dread_front_04_04.msg" "bindPose1.m[34]";
connectAttr "dread_front_04_05.msg" "bindPose1.m[35]";
connectAttr "dread_front_04_06.msg" "bindPose1.m[36]";
connectAttr "dread_front_05_01.msg" "bindPose1.m[37]";
connectAttr "dread_front_05_02.msg" "bindPose1.m[38]";
connectAttr "dread_front_05_03.msg" "bindPose1.m[39]";
connectAttr "dread_front_05_04.msg" "bindPose1.m[40]";
connectAttr "dread_front_05_05.msg" "bindPose1.m[41]";
connectAttr "dread_front_05_06.msg" "bindPose1.m[42]";
connectAttr "dread_front_05_07.msg" "bindPose1.m[43]";
connectAttr "dread_front_05_08.msg" "bindPose1.m[44]";
connectAttr "dread_front_05_09.msg" "bindPose1.m[45]";
connectAttr "dread_front_06_01.msg" "bindPose1.m[46]";
connectAttr "dread_front_06_02.msg" "bindPose1.m[47]";
connectAttr "dread_front_06_03.msg" "bindPose1.m[48]";
connectAttr "dread_front_06_04.msg" "bindPose1.m[49]";
connectAttr "dread_front_06_05.msg" "bindPose1.m[50]";
connectAttr "dread_front_06_06.msg" "bindPose1.m[51]";
connectAttr "dread_front_07_01.msg" "bindPose1.m[52]";
connectAttr "dread_front_07_02.msg" "bindPose1.m[53]";
connectAttr "dread_front_07_03.msg" "bindPose1.m[54]";
connectAttr "dread_front_07_04.msg" "bindPose1.m[55]";
connectAttr "dread_front_07_05.msg" "bindPose1.m[56]";
connectAttr "dread_front_07_06.msg" "bindPose1.m[57]";
connectAttr "dread_front_07_07.msg" "bindPose1.m[58]";
connectAttr "dread_front_08_01.msg" "bindPose1.m[59]";
connectAttr "dread_front_08_02.msg" "bindPose1.m[60]";
connectAttr "dread_front_08_03.msg" "bindPose1.m[61]";
connectAttr "dread_front_08_04.msg" "bindPose1.m[62]";
connectAttr "dread_front_08_05.msg" "bindPose1.m[63]";
connectAttr "dread_front_08_06.msg" "bindPose1.m[64]";
connectAttr "dread_front_08_07.msg" "bindPose1.m[65]";
connectAttr "dread_front_08_08.msg" "bindPose1.m[66]";
connectAttr "dread_front_09_01.msg" "bindPose1.m[67]";
connectAttr "dread_front_09_02.msg" "bindPose1.m[68]";
connectAttr "dread_front_09_03.msg" "bindPose1.m[69]";
connectAttr "dread_front_09_04.msg" "bindPose1.m[70]";
connectAttr "dread_front_09_05.msg" "bindPose1.m[71]";
connectAttr "dread_front_09_06.msg" "bindPose1.m[72]";
connectAttr "dread_transition_r_01.msg" "bindPose1.m[73]";
connectAttr "dread_transition_r_02.msg" "bindPose1.m[74]";
connectAttr "dread_transition_r_03.msg" "bindPose1.m[75]";
connectAttr "dread_transition_r_04.msg" "bindPose1.m[76]";
connectAttr "dread_transition_r_05.msg" "bindPose1.m[77]";
connectAttr "dread_transition_r_06.msg" "bindPose1.m[78]";
connectAttr "dread_transition_r_07.msg" "bindPose1.m[79]";
connectAttr "dread_transition_l_01.msg" "bindPose1.m[80]";
connectAttr "dread_transition_l_02.msg" "bindPose1.m[81]";
connectAttr "dread_transition_l_03.msg" "bindPose1.m[82]";
connectAttr "dread_transition_l_04.msg" "bindPose1.m[83]";
connectAttr "dread_transition_l_05.msg" "bindPose1.m[84]";
connectAttr "dread_transition_l_06.msg" "bindPose1.m[85]";
connectAttr "dread_transition_l_07.msg" "bindPose1.m[86]";
connectAttr "clavicle_l.msg" "bindPose1.m[87]";
connectAttr "upperarm_l.msg" "bindPose1.m[88]";
connectAttr "lowerarm_l.msg" "bindPose1.m[89]";
connectAttr "lowerarm_twist_02_l.msg" "bindPose1.m[90]";
connectAttr "lowerarm_twist_01_l.msg" "bindPose1.m[91]";
connectAttr "hand_l.msg" "bindPose1.m[92]";
connectAttr "middle_metacarpal_l.msg" "bindPose1.m[93]";
connectAttr "middle_01_l.msg" "bindPose1.m[94]";
connectAttr "middle_02_l.msg" "bindPose1.m[95]";
connectAttr "middle_03_l.msg" "bindPose1.m[96]";
connectAttr "middle_03_half_l.msg" "bindPose1.m[97]";
connectAttr "middle_03_in_l.msg" "bindPose1.m[98]";
connectAttr "middle_02_dip_l.msg" "bindPose1.m[99]";
connectAttr "middle_02_half_l.msg" "bindPose1.m[100]";
connectAttr "middle_02_pip_l.msg" "bindPose1.m[101]";
connectAttr "middle_02_in_l.msg" "bindPose1.m[102]";
connectAttr "middle_01_half_l.msg" "bindPose1.m[103]";
connectAttr "middle_01_mcp_l.msg" "bindPose1.m[104]";
connectAttr "middle_01_palm_l.msg" "bindPose1.m[105]";
connectAttr "middle_metacarpal_slide_l.msg" "bindPose1.m[106]";
connectAttr "pinky_metacarpal_l.msg" "bindPose1.m[107]";
connectAttr "pinky_01_l.msg" "bindPose1.m[108]";
connectAttr "pinky_02_l.msg" "bindPose1.m[109]";
connectAttr "pinky_03_l.msg" "bindPose1.m[110]";
connectAttr "pinky_03_half_l.msg" "bindPose1.m[111]";
connectAttr "pinky_03_in_l.msg" "bindPose1.m[112]";
connectAttr "pinky_02_dip_l.msg" "bindPose1.m[113]";
connectAttr "pinky_02_half_l.msg" "bindPose1.m[114]";
connectAttr "pinky_02_in_l.msg" "bindPose1.m[115]";
connectAttr "pinky_02_pip_l.msg" "bindPose1.m[116]";
connectAttr "pinky_01_half_l.msg" "bindPose1.m[117]";
connectAttr "pinky_01_mcp_l.msg" "bindPose1.m[118]";
connectAttr "pinky_01_palm_l.msg" "bindPose1.m[119]";
connectAttr "pinky_metacarpal_slide_l.msg" "bindPose1.m[120]";
connectAttr "ring_metacarpal_l.msg" "bindPose1.m[121]";
connectAttr "ring_01_l.msg" "bindPose1.m[122]";
connectAttr "ring_02_l.msg" "bindPose1.m[123]";
connectAttr "ring_03_l.msg" "bindPose1.m[124]";
connectAttr "ring_03_half_l.msg" "bindPose1.m[125]";
connectAttr "ring_02_dip_l.msg" "bindPose1.m[126]";
connectAttr "ring_03_in_l.msg" "bindPose1.m[127]";
connectAttr "ring_02_half_l.msg" "bindPose1.m[128]";
connectAttr "ring_02_in_l.msg" "bindPose1.m[129]";
connectAttr "ring_02_pip_l.msg" "bindPose1.m[130]";
connectAttr "ring_01_half_l.msg" "bindPose1.m[131]";
connectAttr "ring_01_mcp_l.msg" "bindPose1.m[132]";
connectAttr "ring_01_palm_l.msg" "bindPose1.m[133]";
connectAttr "ring_metacarpal_slide_l.msg" "bindPose1.m[134]";
connectAttr "thumb_01_l.msg" "bindPose1.m[135]";
connectAttr "thumb_02_l.msg" "bindPose1.m[136]";
connectAttr "thumb_03_l.msg" "bindPose1.m[137]";
connectAttr "thumb_03_half_l.msg" "bindPose1.m[138]";
connectAttr "thumb_03_pip_l.msg" "bindPose1.m[139]";
connectAttr "thumb_03_in_l.msg" "bindPose1.m[140]";
connectAttr "thumb_02_half_l.msg" "bindPose1.m[141]";
connectAttr "thumb_02_in_l.msg" "bindPose1.m[142]";
connectAttr "thumb_02_mcp_l.msg" "bindPose1.m[143]";
connectAttr "thumb_01_side_out_l.msg" "bindPose1.m[144]";
connectAttr "thumb_01_side_inn_l.msg" "bindPose1.m[145]";
connectAttr "index_metacarpal_l.msg" "bindPose1.m[146]";
connectAttr "index_01_l.msg" "bindPose1.m[147]";
connectAttr "index_02_l.msg" "bindPose1.m[148]";
connectAttr "index_03_l.msg" "bindPose1.m[149]";
connectAttr "index_03_half_l.msg" "bindPose1.m[150]";
connectAttr "index_02_dip_l.msg" "bindPose1.m[151]";
connectAttr "index_03_in_l.msg" "bindPose1.m[152]";
connectAttr "index_02_half_l.msg" "bindPose1.m[153]";
connectAttr "index_02_in_l.msg" "bindPose1.m[154]";
connectAttr "index_02_pip_l.msg" "bindPose1.m[155]";
connectAttr "index_01_half_l.msg" "bindPose1.m[156]";
connectAttr "index_01_mcp_l.msg" "bindPose1.m[157]";
connectAttr "index_01_palm_l.msg" "bindPose1.m[158]";
connectAttr "index_metacarpal_slide_l.msg" "bindPose1.m[159]";
connectAttr "weapon_l.msg" "bindPose1.m[160]";
connectAttr "wrist_inner_l.msg" "bindPose1.m[161]";
connectAttr "wrist_outer_l.msg" "bindPose1.m[162]";
connectAttr "lowerarm_correctiveRoot_l.msg" "bindPose1.m[163]";
connectAttr "lowerarm_in_l.msg" "bindPose1.m[164]";
connectAttr "lowerarm_out_l.msg" "bindPose1.m[165]";
connectAttr "lowerarm_fwd_l.msg" "bindPose1.m[166]";
connectAttr "lowerarm_bck_l.msg" "bindPose1.m[167]";
connectAttr "upperarm_twist_01_l.msg" "bindPose1.m[168]";
connectAttr "upperarm_twist_02_l.msg" "bindPose1.m[169]";
connectAttr "upperarm_tricep_l.msg" "bindPose1.m[170]";
connectAttr "upperarm_bicep_l.msg" "bindPose1.m[171]";
connectAttr "clavicle_r.msg" "bindPose1.m[172]";
connectAttr "upperarm_r.msg" "bindPose1.m[173]";
connectAttr "lowerarm_r.msg" "bindPose1.m[174]";
connectAttr "lowerarm_twist_02_r.msg" "bindPose1.m[175]";
connectAttr "lowerarm_twist_01_r.msg" "bindPose1.m[176]";
connectAttr "hand_r.msg" "bindPose1.m[177]";
connectAttr "middle_metacarpal_r.msg" "bindPose1.m[178]";
connectAttr "middle_01_r.msg" "bindPose1.m[179]";
connectAttr "middle_02_r.msg" "bindPose1.m[180]";
connectAttr "middle_03_r.msg" "bindPose1.m[181]";
connectAttr "middle_03_half_r.msg" "bindPose1.m[182]";
connectAttr "middle_03_in_r.msg" "bindPose1.m[183]";
connectAttr "middle_02_dip_r.msg" "bindPose1.m[184]";
connectAttr "middle_02_half_r.msg" "bindPose1.m[185]";
connectAttr "middle_02_pip_r.msg" "bindPose1.m[186]";
connectAttr "middle_02_in_r.msg" "bindPose1.m[187]";
connectAttr "middle_01_half_r.msg" "bindPose1.m[188]";
connectAttr "middle_01_mcp_r.msg" "bindPose1.m[189]";
connectAttr "middle_01_palm_r.msg" "bindPose1.m[190]";
connectAttr "middle_metacarpal_slide_r.msg" "bindPose1.m[191]";
connectAttr "pinky_metacarpal_r.msg" "bindPose1.m[192]";
connectAttr "pinky_01_r.msg" "bindPose1.m[193]";
connectAttr "pinky_02_r.msg" "bindPose1.m[194]";
connectAttr "pinky_03_r.msg" "bindPose1.m[195]";
connectAttr "pinky_03_half_r.msg" "bindPose1.m[196]";
connectAttr "pinky_03_in_r.msg" "bindPose1.m[197]";
connectAttr "pinky_02_dip_r.msg" "bindPose1.m[198]";
connectAttr "pinky_02_half_r.msg" "bindPose1.m[199]";
connectAttr "pinky_02_in_r.msg" "bindPose1.m[200]";
connectAttr "pinky_02_pip_r.msg" "bindPose1.m[201]";
connectAttr "pinky_01_half_r.msg" "bindPose1.m[202]";
connectAttr "pinky_01_mcp_r.msg" "bindPose1.m[203]";
connectAttr "pinky_01_palm_r.msg" "bindPose1.m[204]";
connectAttr "pinky_metacarpal_slide_r.msg" "bindPose1.m[205]";
connectAttr "ring_metacarpal_r.msg" "bindPose1.m[206]";
connectAttr "ring_01_r.msg" "bindPose1.m[207]";
connectAttr "ring_02_r.msg" "bindPose1.m[208]";
connectAttr "ring_03_r.msg" "bindPose1.m[209]";
connectAttr "ring_03_half_r.msg" "bindPose1.m[210]";
connectAttr "ring_02_dip_r.msg" "bindPose1.m[211]";
connectAttr "ring_03_in_r.msg" "bindPose1.m[212]";
connectAttr "ring_02_half_r.msg" "bindPose1.m[213]";
connectAttr "ring_02_in_r.msg" "bindPose1.m[214]";
connectAttr "ring_02_pip_r.msg" "bindPose1.m[215]";
connectAttr "ring_01_half_r.msg" "bindPose1.m[216]";
connectAttr "ring_01_mcp_r.msg" "bindPose1.m[217]";
connectAttr "ring_01_palm_r.msg" "bindPose1.m[218]";
connectAttr "ring_metacarpal_slide_r.msg" "bindPose1.m[219]";
connectAttr "thumb_01_r.msg" "bindPose1.m[220]";
connectAttr "thumb_02_r.msg" "bindPose1.m[221]";
connectAttr "thumb_03_r.msg" "bindPose1.m[222]";
connectAttr "thumb_03_half_r.msg" "bindPose1.m[223]";
connectAttr "thumb_03_pip_r.msg" "bindPose1.m[224]";
connectAttr "thumb_03_in_r.msg" "bindPose1.m[225]";
connectAttr "thumb_02_half_r.msg" "bindPose1.m[226]";
connectAttr "thumb_02_in_r.msg" "bindPose1.m[227]";
connectAttr "thumb_02_mcp_r.msg" "bindPose1.m[228]";
connectAttr "thumb_01_side_out_r.msg" "bindPose1.m[229]";
connectAttr "thumb_01_side_inn_r.msg" "bindPose1.m[230]";
connectAttr "index_metacarpal_r.msg" "bindPose1.m[231]";
connectAttr "index_01_r.msg" "bindPose1.m[232]";
connectAttr "index_02_r.msg" "bindPose1.m[233]";
connectAttr "index_03_r.msg" "bindPose1.m[234]";
connectAttr "index_03_half_r.msg" "bindPose1.m[235]";
connectAttr "index_02_dip_r.msg" "bindPose1.m[236]";
connectAttr "index_03_in_r.msg" "bindPose1.m[237]";
connectAttr "index_02_half_r.msg" "bindPose1.m[238]";
connectAttr "index_02_in_r.msg" "bindPose1.m[239]";
connectAttr "index_02_pip_r.msg" "bindPose1.m[240]";
connectAttr "index_01_half_r.msg" "bindPose1.m[241]";
connectAttr "index_01_mcp_r.msg" "bindPose1.m[242]";
connectAttr "index_01_palm_r.msg" "bindPose1.m[243]";
connectAttr "index_metacarpal_slide_r.msg" "bindPose1.m[244]";
connectAttr "weapon_r.msg" "bindPose1.m[245]";
connectAttr "wrist_inner_r.msg" "bindPose1.m[246]";
connectAttr "wrist_outer_r.msg" "bindPose1.m[247]";
connectAttr "lowerarm_correctiveRoot_r.msg" "bindPose1.m[248]";
connectAttr "lowerarm_in_r.msg" "bindPose1.m[249]";
connectAttr "lowerarm_out_r.msg" "bindPose1.m[250]";
connectAttr "lowerarm_fwd_r.msg" "bindPose1.m[251]";
connectAttr "lowerarm_bck_r.msg" "bindPose1.m[252]";
connectAttr "upperarm_twist_01_r.msg" "bindPose1.m[253]";
connectAttr "upperarm_twist_02_r.msg" "bindPose1.m[254]";
connectAttr "upperarm_tricep_r.msg" "bindPose1.m[255]";
connectAttr "upperarm_bicep_r.msg" "bindPose1.m[256]";
connectAttr "belt_pouch_l.msg" "bindPose1.m[257]";
connectAttr "belt_flask_l.msg" "bindPose1.m[258]";
connectAttr "belt_bottleUpper_l.msg" "bindPose1.m[259]";
connectAttr "belt_bottleLower_l.msg" "bindPose1.m[260]";
connectAttr "thigh_r.msg" "bindPose1.m[261]";
connectAttr "calf_r.msg" "bindPose1.m[262]";
connectAttr "foot_r.msg" "bindPose1.m[263]";
connectAttr "ball_r.msg" "bindPose1.m[264]";
connectAttr "calf_twist_02_r.msg" "bindPose1.m[265]";
connectAttr "calf_twist_01_r.msg" "bindPose1.m[266]";
connectAttr "thigh_twist_01_r.msg" "bindPose1.m[267]";
connectAttr "thigh_twist_02_r.msg" "bindPose1.m[268]";
connectAttr "thigh_l.msg" "bindPose1.m[269]";
connectAttr "calf_l.msg" "bindPose1.m[270]";
connectAttr "foot_l.msg" "bindPose1.m[271]";
connectAttr "ball_l.msg" "bindPose1.m[272]";
connectAttr "calf_twist_02_l.msg" "bindPose1.m[273]";
connectAttr "calf_twist_01_l.msg" "bindPose1.m[274]";
connectAttr "thigh_twist_01_l.msg" "bindPose1.m[275]";
connectAttr "thigh_twist_02_l.msg" "bindPose1.m[276]";
connectAttr "ik_hand_root.msg" "bindPose1.m[277]";
connectAttr "ik_hand_gun.msg" "bindPose1.m[278]";
connectAttr "ik_hand_r.msg" "bindPose1.m[279]";
connectAttr "ik_hand_l.msg" "bindPose1.m[280]";
connectAttr "ik_foot_root.msg" "bindPose1.m[281]";
connectAttr "ik_foot_l.msg" "bindPose1.m[282]";
connectAttr "ik_foot_r.msg" "bindPose1.m[283]";
connectAttr "interaction.msg" "bindPose1.m[284]";
connectAttr "center_of_mass.msg" "bindPose1.m[285]";
connectAttr "camera_root.msg" "bindPose1.m[286]";
connectAttr "camera_bone.msg" "bindPose1.m[287]";
connectAttr "bindPose1.w" "bindPose1.p[0]";
connectAttr "bindPose1.m[0]" "bindPose1.p[1]";
connectAttr "bindPose1.m[1]" "bindPose1.p[2]";
connectAttr "bindPose1.m[2]" "bindPose1.p[3]";
connectAttr "bindPose1.m[3]" "bindPose1.p[4]";
connectAttr "bindPose1.m[4]" "bindPose1.p[5]";
connectAttr "bindPose1.m[5]" "bindPose1.p[6]";
connectAttr "bindPose1.m[6]" "bindPose1.p[7]";
connectAttr "bindPose1.m[7]" "bindPose1.p[8]";
connectAttr "bindPose1.m[8]" "bindPose1.p[9]";
connectAttr "bindPose1.m[9]" "bindPose1.p[10]";
connectAttr "bindPose1.m[10]" "bindPose1.p[11]";
connectAttr "bindPose1.m[11]" "bindPose1.p[12]";
connectAttr "bindPose1.m[12]" "bindPose1.p[13]";
connectAttr "bindPose1.m[13]" "bindPose1.p[14]";
connectAttr "bindPose1.m[14]" "bindPose1.p[15]";
connectAttr "bindPose1.m[9]" "bindPose1.p[16]";
connectAttr "bindPose1.m[16]" "bindPose1.p[17]";
connectAttr "bindPose1.m[17]" "bindPose1.p[18]";
connectAttr "bindPose1.m[18]" "bindPose1.p[19]";
connectAttr "bindPose1.m[19]" "bindPose1.p[20]";
connectAttr "bindPose1.m[20]" "bindPose1.p[21]";
connectAttr "bindPose1.m[21]" "bindPose1.p[22]";
connectAttr "bindPose1.m[22]" "bindPose1.p[23]";
connectAttr "bindPose1.m[9]" "bindPose1.p[24]";
connectAttr "bindPose1.m[24]" "bindPose1.p[25]";
connectAttr "bindPose1.m[25]" "bindPose1.p[26]";
connectAttr "bindPose1.m[26]" "bindPose1.p[27]";
connectAttr "bindPose1.m[27]" "bindPose1.p[28]";
connectAttr "bindPose1.m[28]" "bindPose1.p[29]";
connectAttr "bindPose1.m[29]" "bindPose1.p[30]";
connectAttr "bindPose1.m[9]" "bindPose1.p[31]";
connectAttr "bindPose1.m[31]" "bindPose1.p[32]";
connectAttr "bindPose1.m[32]" "bindPose1.p[33]";
connectAttr "bindPose1.m[33]" "bindPose1.p[34]";
connectAttr "bindPose1.m[34]" "bindPose1.p[35]";
connectAttr "bindPose1.m[35]" "bindPose1.p[36]";
connectAttr "bindPose1.m[9]" "bindPose1.p[37]";
connectAttr "bindPose1.m[37]" "bindPose1.p[38]";
connectAttr "bindPose1.m[38]" "bindPose1.p[39]";
connectAttr "bindPose1.m[39]" "bindPose1.p[40]";
connectAttr "bindPose1.m[40]" "bindPose1.p[41]";
connectAttr "bindPose1.m[41]" "bindPose1.p[42]";
connectAttr "bindPose1.m[42]" "bindPose1.p[43]";
connectAttr "bindPose1.m[43]" "bindPose1.p[44]";
connectAttr "bindPose1.m[44]" "bindPose1.p[45]";
connectAttr "bindPose1.m[9]" "bindPose1.p[46]";
connectAttr "bindPose1.m[46]" "bindPose1.p[47]";
connectAttr "bindPose1.m[47]" "bindPose1.p[48]";
connectAttr "bindPose1.m[48]" "bindPose1.p[49]";
connectAttr "bindPose1.m[49]" "bindPose1.p[50]";
connectAttr "bindPose1.m[50]" "bindPose1.p[51]";
connectAttr "bindPose1.m[9]" "bindPose1.p[52]";
connectAttr "bindPose1.m[52]" "bindPose1.p[53]";
connectAttr "bindPose1.m[53]" "bindPose1.p[54]";
connectAttr "bindPose1.m[54]" "bindPose1.p[55]";
connectAttr "bindPose1.m[55]" "bindPose1.p[56]";
connectAttr "bindPose1.m[56]" "bindPose1.p[57]";
connectAttr "bindPose1.m[57]" "bindPose1.p[58]";
connectAttr "bindPose1.m[9]" "bindPose1.p[59]";
connectAttr "bindPose1.m[59]" "bindPose1.p[60]";
connectAttr "bindPose1.m[60]" "bindPose1.p[61]";
connectAttr "bindPose1.m[61]" "bindPose1.p[62]";
connectAttr "bindPose1.m[62]" "bindPose1.p[63]";
connectAttr "bindPose1.m[63]" "bindPose1.p[64]";
connectAttr "bindPose1.m[64]" "bindPose1.p[65]";
connectAttr "bindPose1.m[65]" "bindPose1.p[66]";
connectAttr "bindPose1.m[9]" "bindPose1.p[67]";
connectAttr "bindPose1.m[67]" "bindPose1.p[68]";
connectAttr "bindPose1.m[68]" "bindPose1.p[69]";
connectAttr "bindPose1.m[69]" "bindPose1.p[70]";
connectAttr "bindPose1.m[70]" "bindPose1.p[71]";
connectAttr "bindPose1.m[71]" "bindPose1.p[72]";
connectAttr "bindPose1.m[9]" "bindPose1.p[73]";
connectAttr "bindPose1.m[73]" "bindPose1.p[74]";
connectAttr "bindPose1.m[74]" "bindPose1.p[75]";
connectAttr "bindPose1.m[75]" "bindPose1.p[76]";
connectAttr "bindPose1.m[76]" "bindPose1.p[77]";
connectAttr "bindPose1.m[77]" "bindPose1.p[78]";
connectAttr "bindPose1.m[78]" "bindPose1.p[79]";
connectAttr "bindPose1.m[9]" "bindPose1.p[80]";
connectAttr "bindPose1.m[80]" "bindPose1.p[81]";
connectAttr "bindPose1.m[81]" "bindPose1.p[82]";
connectAttr "bindPose1.m[82]" "bindPose1.p[83]";
connectAttr "bindPose1.m[83]" "bindPose1.p[84]";
connectAttr "bindPose1.m[84]" "bindPose1.p[85]";
connectAttr "bindPose1.m[85]" "bindPose1.p[86]";
connectAttr "bindPose1.m[6]" "bindPose1.p[87]";
connectAttr "bindPose1.m[87]" "bindPose1.p[88]";
connectAttr "bindPose1.m[88]" "bindPose1.p[89]";
connectAttr "bindPose1.m[89]" "bindPose1.p[90]";
connectAttr "bindPose1.m[89]" "bindPose1.p[91]";
connectAttr "bindPose1.m[89]" "bindPose1.p[92]";
connectAttr "bindPose1.m[92]" "bindPose1.p[93]";
connectAttr "bindPose1.m[93]" "bindPose1.p[94]";
connectAttr "bindPose1.m[94]" "bindPose1.p[95]";
connectAttr "bindPose1.m[95]" "bindPose1.p[96]";
connectAttr "bindPose1.m[96]" "bindPose1.p[97]";
connectAttr "bindPose1.m[97]" "bindPose1.p[98]";
connectAttr "bindPose1.m[97]" "bindPose1.p[99]";
connectAttr "bindPose1.m[95]" "bindPose1.p[100]";
connectAttr "bindPose1.m[100]" "bindPose1.p[101]";
connectAttr "bindPose1.m[100]" "bindPose1.p[102]";
connectAttr "bindPose1.m[94]" "bindPose1.p[103]";
connectAttr "bindPose1.m[103]" "bindPose1.p[104]";
connectAttr "bindPose1.m[103]" "bindPose1.p[105]";
connectAttr "bindPose1.m[93]" "bindPose1.p[106]";
connectAttr "bindPose1.m[92]" "bindPose1.p[107]";
connectAttr "bindPose1.m[107]" "bindPose1.p[108]";
connectAttr "bindPose1.m[108]" "bindPose1.p[109]";
connectAttr "bindPose1.m[109]" "bindPose1.p[110]";
connectAttr "bindPose1.m[110]" "bindPose1.p[111]";
connectAttr "bindPose1.m[111]" "bindPose1.p[112]";
connectAttr "bindPose1.m[111]" "bindPose1.p[113]";
connectAttr "bindPose1.m[109]" "bindPose1.p[114]";
connectAttr "bindPose1.m[114]" "bindPose1.p[115]";
connectAttr "bindPose1.m[114]" "bindPose1.p[116]";
connectAttr "bindPose1.m[108]" "bindPose1.p[117]";
connectAttr "bindPose1.m[117]" "bindPose1.p[118]";
connectAttr "bindPose1.m[117]" "bindPose1.p[119]";
connectAttr "bindPose1.m[107]" "bindPose1.p[120]";
connectAttr "bindPose1.m[92]" "bindPose1.p[121]";
connectAttr "bindPose1.m[121]" "bindPose1.p[122]";
connectAttr "bindPose1.m[122]" "bindPose1.p[123]";
connectAttr "bindPose1.m[123]" "bindPose1.p[124]";
connectAttr "bindPose1.m[124]" "bindPose1.p[125]";
connectAttr "bindPose1.m[125]" "bindPose1.p[126]";
connectAttr "bindPose1.m[125]" "bindPose1.p[127]";
connectAttr "bindPose1.m[123]" "bindPose1.p[128]";
connectAttr "bindPose1.m[128]" "bindPose1.p[129]";
connectAttr "bindPose1.m[128]" "bindPose1.p[130]";
connectAttr "bindPose1.m[122]" "bindPose1.p[131]";
connectAttr "bindPose1.m[131]" "bindPose1.p[132]";
connectAttr "bindPose1.m[131]" "bindPose1.p[133]";
connectAttr "bindPose1.m[121]" "bindPose1.p[134]";
connectAttr "bindPose1.m[92]" "bindPose1.p[135]";
connectAttr "bindPose1.m[135]" "bindPose1.p[136]";
connectAttr "bindPose1.m[136]" "bindPose1.p[137]";
connectAttr "bindPose1.m[137]" "bindPose1.p[138]";
connectAttr "bindPose1.m[138]" "bindPose1.p[139]";
connectAttr "bindPose1.m[138]" "bindPose1.p[140]";
connectAttr "bindPose1.m[136]" "bindPose1.p[141]";
connectAttr "bindPose1.m[141]" "bindPose1.p[142]";
connectAttr "bindPose1.m[141]" "bindPose1.p[143]";
connectAttr "bindPose1.m[135]" "bindPose1.p[144]";
connectAttr "bindPose1.m[135]" "bindPose1.p[145]";
connectAttr "bindPose1.m[92]" "bindPose1.p[146]";
connectAttr "bindPose1.m[146]" "bindPose1.p[147]";
connectAttr "bindPose1.m[147]" "bindPose1.p[148]";
connectAttr "bindPose1.m[148]" "bindPose1.p[149]";
connectAttr "bindPose1.m[149]" "bindPose1.p[150]";
connectAttr "bindPose1.m[150]" "bindPose1.p[151]";
connectAttr "bindPose1.m[150]" "bindPose1.p[152]";
connectAttr "bindPose1.m[148]" "bindPose1.p[153]";
connectAttr "bindPose1.m[153]" "bindPose1.p[154]";
connectAttr "bindPose1.m[153]" "bindPose1.p[155]";
connectAttr "bindPose1.m[147]" "bindPose1.p[156]";
connectAttr "bindPose1.m[156]" "bindPose1.p[157]";
connectAttr "bindPose1.m[156]" "bindPose1.p[158]";
connectAttr "bindPose1.m[146]" "bindPose1.p[159]";
connectAttr "bindPose1.m[92]" "bindPose1.p[160]";
connectAttr "bindPose1.m[92]" "bindPose1.p[161]";
connectAttr "bindPose1.m[92]" "bindPose1.p[162]";
connectAttr "bindPose1.m[89]" "bindPose1.p[163]";
connectAttr "bindPose1.m[163]" "bindPose1.p[164]";
connectAttr "bindPose1.m[163]" "bindPose1.p[165]";
connectAttr "bindPose1.m[163]" "bindPose1.p[166]";
connectAttr "bindPose1.m[163]" "bindPose1.p[167]";
connectAttr "bindPose1.m[88]" "bindPose1.p[168]";
connectAttr "bindPose1.m[88]" "bindPose1.p[169]";
connectAttr "bindPose1.m[169]" "bindPose1.p[170]";
connectAttr "bindPose1.m[169]" "bindPose1.p[171]";
connectAttr "bindPose1.m[6]" "bindPose1.p[172]";
connectAttr "bindPose1.m[172]" "bindPose1.p[173]";
connectAttr "bindPose1.m[173]" "bindPose1.p[174]";
connectAttr "bindPose1.m[174]" "bindPose1.p[175]";
connectAttr "bindPose1.m[174]" "bindPose1.p[176]";
connectAttr "bindPose1.m[174]" "bindPose1.p[177]";
connectAttr "bindPose1.m[177]" "bindPose1.p[178]";
connectAttr "bindPose1.m[178]" "bindPose1.p[179]";
connectAttr "bindPose1.m[179]" "bindPose1.p[180]";
connectAttr "bindPose1.m[180]" "bindPose1.p[181]";
connectAttr "bindPose1.m[181]" "bindPose1.p[182]";
connectAttr "bindPose1.m[182]" "bindPose1.p[183]";
connectAttr "bindPose1.m[182]" "bindPose1.p[184]";
connectAttr "bindPose1.m[180]" "bindPose1.p[185]";
connectAttr "bindPose1.m[185]" "bindPose1.p[186]";
connectAttr "bindPose1.m[185]" "bindPose1.p[187]";
connectAttr "bindPose1.m[179]" "bindPose1.p[188]";
connectAttr "bindPose1.m[188]" "bindPose1.p[189]";
connectAttr "bindPose1.m[188]" "bindPose1.p[190]";
connectAttr "bindPose1.m[178]" "bindPose1.p[191]";
connectAttr "bindPose1.m[177]" "bindPose1.p[192]";
connectAttr "bindPose1.m[192]" "bindPose1.p[193]";
connectAttr "bindPose1.m[193]" "bindPose1.p[194]";
connectAttr "bindPose1.m[194]" "bindPose1.p[195]";
connectAttr "bindPose1.m[195]" "bindPose1.p[196]";
connectAttr "bindPose1.m[196]" "bindPose1.p[197]";
connectAttr "bindPose1.m[196]" "bindPose1.p[198]";
connectAttr "bindPose1.m[194]" "bindPose1.p[199]";
connectAttr "bindPose1.m[199]" "bindPose1.p[200]";
connectAttr "bindPose1.m[199]" "bindPose1.p[201]";
connectAttr "bindPose1.m[193]" "bindPose1.p[202]";
connectAttr "bindPose1.m[202]" "bindPose1.p[203]";
connectAttr "bindPose1.m[202]" "bindPose1.p[204]";
connectAttr "bindPose1.m[192]" "bindPose1.p[205]";
connectAttr "bindPose1.m[177]" "bindPose1.p[206]";
connectAttr "bindPose1.m[206]" "bindPose1.p[207]";
connectAttr "bindPose1.m[207]" "bindPose1.p[208]";
connectAttr "bindPose1.m[208]" "bindPose1.p[209]";
connectAttr "bindPose1.m[209]" "bindPose1.p[210]";
connectAttr "bindPose1.m[210]" "bindPose1.p[211]";
connectAttr "bindPose1.m[210]" "bindPose1.p[212]";
connectAttr "bindPose1.m[208]" "bindPose1.p[213]";
connectAttr "bindPose1.m[213]" "bindPose1.p[214]";
connectAttr "bindPose1.m[213]" "bindPose1.p[215]";
connectAttr "bindPose1.m[207]" "bindPose1.p[216]";
connectAttr "bindPose1.m[216]" "bindPose1.p[217]";
connectAttr "bindPose1.m[216]" "bindPose1.p[218]";
connectAttr "bindPose1.m[206]" "bindPose1.p[219]";
connectAttr "bindPose1.m[177]" "bindPose1.p[220]";
connectAttr "bindPose1.m[220]" "bindPose1.p[221]";
connectAttr "bindPose1.m[221]" "bindPose1.p[222]";
connectAttr "bindPose1.m[222]" "bindPose1.p[223]";
connectAttr "bindPose1.m[223]" "bindPose1.p[224]";
connectAttr "bindPose1.m[223]" "bindPose1.p[225]";
connectAttr "bindPose1.m[221]" "bindPose1.p[226]";
connectAttr "bindPose1.m[226]" "bindPose1.p[227]";
connectAttr "bindPose1.m[226]" "bindPose1.p[228]";
connectAttr "bindPose1.m[220]" "bindPose1.p[229]";
connectAttr "bindPose1.m[220]" "bindPose1.p[230]";
connectAttr "bindPose1.m[177]" "bindPose1.p[231]";
connectAttr "bindPose1.m[231]" "bindPose1.p[232]";
connectAttr "bindPose1.m[232]" "bindPose1.p[233]";
connectAttr "bindPose1.m[233]" "bindPose1.p[234]";
connectAttr "bindPose1.m[234]" "bindPose1.p[235]";
connectAttr "bindPose1.m[235]" "bindPose1.p[236]";
connectAttr "bindPose1.m[235]" "bindPose1.p[237]";
connectAttr "bindPose1.m[233]" "bindPose1.p[238]";
connectAttr "bindPose1.m[238]" "bindPose1.p[239]";
connectAttr "bindPose1.m[238]" "bindPose1.p[240]";
connectAttr "bindPose1.m[232]" "bindPose1.p[241]";
connectAttr "bindPose1.m[241]" "bindPose1.p[242]";
connectAttr "bindPose1.m[241]" "bindPose1.p[243]";
connectAttr "bindPose1.m[231]" "bindPose1.p[244]";
connectAttr "bindPose1.m[177]" "bindPose1.p[245]";
connectAttr "bindPose1.m[177]" "bindPose1.p[246]";
connectAttr "bindPose1.m[177]" "bindPose1.p[247]";
connectAttr "bindPose1.m[174]" "bindPose1.p[248]";
connectAttr "bindPose1.m[248]" "bindPose1.p[249]";
connectAttr "bindPose1.m[248]" "bindPose1.p[250]";
connectAttr "bindPose1.m[248]" "bindPose1.p[251]";
connectAttr "bindPose1.m[248]" "bindPose1.p[252]";
connectAttr "bindPose1.m[173]" "bindPose1.p[253]";
connectAttr "bindPose1.m[173]" "bindPose1.p[254]";
connectAttr "bindPose1.m[254]" "bindPose1.p[255]";
connectAttr "bindPose1.m[254]" "bindPose1.p[256]";
connectAttr "bindPose1.m[3]" "bindPose1.p[257]";
connectAttr "bindPose1.m[3]" "bindPose1.p[258]";
connectAttr "bindPose1.m[3]" "bindPose1.p[259]";
connectAttr "bindPose1.m[3]" "bindPose1.p[260]";
connectAttr "bindPose1.m[1]" "bindPose1.p[261]";
connectAttr "bindPose1.m[261]" "bindPose1.p[262]";
connectAttr "bindPose1.m[262]" "bindPose1.p[263]";
connectAttr "bindPose1.m[263]" "bindPose1.p[264]";
connectAttr "bindPose1.m[262]" "bindPose1.p[265]";
connectAttr "bindPose1.m[262]" "bindPose1.p[266]";
connectAttr "bindPose1.m[261]" "bindPose1.p[267]";
connectAttr "bindPose1.m[261]" "bindPose1.p[268]";
connectAttr "bindPose1.m[1]" "bindPose1.p[269]";
connectAttr "bindPose1.m[269]" "bindPose1.p[270]";
connectAttr "bindPose1.m[270]" "bindPose1.p[271]";
connectAttr "bindPose1.m[271]" "bindPose1.p[272]";
connectAttr "bindPose1.m[270]" "bindPose1.p[273]";
connectAttr "bindPose1.m[270]" "bindPose1.p[274]";
connectAttr "bindPose1.m[269]" "bindPose1.p[275]";
connectAttr "bindPose1.m[269]" "bindPose1.p[276]";
connectAttr "bindPose1.m[0]" "bindPose1.p[277]";
connectAttr "bindPose1.m[277]" "bindPose1.p[278]";
connectAttr "bindPose1.m[278]" "bindPose1.p[279]";
connectAttr "bindPose1.m[278]" "bindPose1.p[280]";
connectAttr "bindPose1.m[0]" "bindPose1.p[281]";
connectAttr "bindPose1.m[281]" "bindPose1.p[282]";
connectAttr "bindPose1.m[281]" "bindPose1.p[283]";
connectAttr "bindPose1.m[0]" "bindPose1.p[284]";
connectAttr "bindPose1.m[0]" "bindPose1.p[285]";
connectAttr "bindPose1.m[0]" "bindPose1.p[286]";
connectAttr "bindPose1.m[286]" "bindPose1.p[287]";
connectAttr "root.bps" "bindPose1.wm[0]";
connectAttr "pelvis.bps" "bindPose1.wm[1]";
connectAttr "spine_01.bps" "bindPose1.wm[2]";
connectAttr "spine_02.bps" "bindPose1.wm[3]";
connectAttr "spine_03.bps" "bindPose1.wm[4]";
connectAttr "spine_04.bps" "bindPose1.wm[5]";
connectAttr "spine_05.bps" "bindPose1.wm[6]";
connectAttr "neck_01.bps" "bindPose1.wm[7]";
connectAttr "neck_02.bps" "bindPose1.wm[8]";
connectAttr "head.bps" "bindPose1.wm[9]";
connectAttr "dread_front_01_01.bps" "bindPose1.wm[10]";
connectAttr "dread_front_01_02.bps" "bindPose1.wm[11]";
connectAttr "dread_front_01_03.bps" "bindPose1.wm[12]";
connectAttr "dread_front_01_04.bps" "bindPose1.wm[13]";
connectAttr "dread_front_01_05.bps" "bindPose1.wm[14]";
connectAttr "dread_front_01_06.bps" "bindPose1.wm[15]";
connectAttr "dread_front_02_01.bps" "bindPose1.wm[16]";
connectAttr "dread_front_02_02.bps" "bindPose1.wm[17]";
connectAttr "dread_front_02_03.bps" "bindPose1.wm[18]";
connectAttr "dread_front_02_04.bps" "bindPose1.wm[19]";
connectAttr "dread_front_02_05.bps" "bindPose1.wm[20]";
connectAttr "dread_front_02_06.bps" "bindPose1.wm[21]";
connectAttr "dread_front_02_07.bps" "bindPose1.wm[22]";
connectAttr "dread_front_02_08.bps" "bindPose1.wm[23]";
connectAttr "dread_front_03_01.bps" "bindPose1.wm[24]";
connectAttr "dread_front_03_02.bps" "bindPose1.wm[25]";
connectAttr "dread_front_03_03.bps" "bindPose1.wm[26]";
connectAttr "dread_front_03_04.bps" "bindPose1.wm[27]";
connectAttr "dread_front_03_05.bps" "bindPose1.wm[28]";
connectAttr "dread_front_03_06.bps" "bindPose1.wm[29]";
connectAttr "dread_front_03_07.bps" "bindPose1.wm[30]";
connectAttr "dread_front_04_01.bps" "bindPose1.wm[31]";
connectAttr "dread_front_04_02.bps" "bindPose1.wm[32]";
connectAttr "dread_front_04_03.bps" "bindPose1.wm[33]";
connectAttr "dread_front_04_04.bps" "bindPose1.wm[34]";
connectAttr "dread_front_04_05.bps" "bindPose1.wm[35]";
connectAttr "dread_front_04_06.bps" "bindPose1.wm[36]";
connectAttr "dread_front_05_01.bps" "bindPose1.wm[37]";
connectAttr "dread_front_05_02.bps" "bindPose1.wm[38]";
connectAttr "dread_front_05_03.bps" "bindPose1.wm[39]";
connectAttr "dread_front_05_04.bps" "bindPose1.wm[40]";
connectAttr "dread_front_05_05.bps" "bindPose1.wm[41]";
connectAttr "dread_front_05_06.bps" "bindPose1.wm[42]";
connectAttr "dread_front_05_07.bps" "bindPose1.wm[43]";
connectAttr "dread_front_05_08.bps" "bindPose1.wm[44]";
connectAttr "dread_front_05_09.bps" "bindPose1.wm[45]";
connectAttr "dread_front_06_01.bps" "bindPose1.wm[46]";
connectAttr "dread_front_06_02.bps" "bindPose1.wm[47]";
connectAttr "dread_front_06_03.bps" "bindPose1.wm[48]";
connectAttr "dread_front_06_04.bps" "bindPose1.wm[49]";
connectAttr "dread_front_06_05.bps" "bindPose1.wm[50]";
connectAttr "dread_front_06_06.bps" "bindPose1.wm[51]";
connectAttr "dread_front_07_01.bps" "bindPose1.wm[52]";
connectAttr "dread_front_07_02.bps" "bindPose1.wm[53]";
connectAttr "dread_front_07_03.bps" "bindPose1.wm[54]";
connectAttr "dread_front_07_04.bps" "bindPose1.wm[55]";
connectAttr "dread_front_07_05.bps" "bindPose1.wm[56]";
connectAttr "dread_front_07_06.bps" "bindPose1.wm[57]";
connectAttr "dread_front_07_07.bps" "bindPose1.wm[58]";
connectAttr "dread_front_08_01.bps" "bindPose1.wm[59]";
connectAttr "dread_front_08_02.bps" "bindPose1.wm[60]";
connectAttr "dread_front_08_03.bps" "bindPose1.wm[61]";
connectAttr "dread_front_08_04.bps" "bindPose1.wm[62]";
connectAttr "dread_front_08_05.bps" "bindPose1.wm[63]";
connectAttr "dread_front_08_06.bps" "bindPose1.wm[64]";
connectAttr "dread_front_08_07.bps" "bindPose1.wm[65]";
connectAttr "dread_front_08_08.bps" "bindPose1.wm[66]";
connectAttr "dread_front_09_01.bps" "bindPose1.wm[67]";
connectAttr "dread_front_09_02.bps" "bindPose1.wm[68]";
connectAttr "dread_front_09_03.bps" "bindPose1.wm[69]";
connectAttr "dread_front_09_04.bps" "bindPose1.wm[70]";
connectAttr "dread_front_09_05.bps" "bindPose1.wm[71]";
connectAttr "dread_front_09_06.bps" "bindPose1.wm[72]";
connectAttr "dread_transition_r_01.bps" "bindPose1.wm[73]";
connectAttr "dread_transition_r_02.bps" "bindPose1.wm[74]";
connectAttr "dread_transition_r_03.bps" "bindPose1.wm[75]";
connectAttr "dread_transition_r_04.bps" "bindPose1.wm[76]";
connectAttr "dread_transition_r_05.bps" "bindPose1.wm[77]";
connectAttr "dread_transition_r_06.bps" "bindPose1.wm[78]";
connectAttr "dread_transition_r_07.bps" "bindPose1.wm[79]";
connectAttr "dread_transition_l_01.bps" "bindPose1.wm[80]";
connectAttr "dread_transition_l_02.bps" "bindPose1.wm[81]";
connectAttr "dread_transition_l_03.bps" "bindPose1.wm[82]";
connectAttr "dread_transition_l_04.bps" "bindPose1.wm[83]";
connectAttr "dread_transition_l_05.bps" "bindPose1.wm[84]";
connectAttr "dread_transition_l_06.bps" "bindPose1.wm[85]";
connectAttr "dread_transition_l_07.bps" "bindPose1.wm[86]";
connectAttr "clavicle_l.bps" "bindPose1.wm[87]";
connectAttr "upperarm_l.bps" "bindPose1.wm[88]";
connectAttr "lowerarm_l.bps" "bindPose1.wm[89]";
connectAttr "lowerarm_twist_02_l.bps" "bindPose1.wm[90]";
connectAttr "lowerarm_twist_01_l.bps" "bindPose1.wm[91]";
connectAttr "hand_l.bps" "bindPose1.wm[92]";
connectAttr "middle_metacarpal_l.bps" "bindPose1.wm[93]";
connectAttr "middle_01_l.bps" "bindPose1.wm[94]";
connectAttr "middle_02_l.bps" "bindPose1.wm[95]";
connectAttr "middle_03_l.bps" "bindPose1.wm[96]";
connectAttr "middle_03_half_l.bps" "bindPose1.wm[97]";
connectAttr "middle_03_in_l.bps" "bindPose1.wm[98]";
connectAttr "middle_02_dip_l.bps" "bindPose1.wm[99]";
connectAttr "middle_02_half_l.bps" "bindPose1.wm[100]";
connectAttr "middle_02_pip_l.bps" "bindPose1.wm[101]";
connectAttr "middle_02_in_l.bps" "bindPose1.wm[102]";
connectAttr "middle_01_half_l.bps" "bindPose1.wm[103]";
connectAttr "middle_01_mcp_l.bps" "bindPose1.wm[104]";
connectAttr "middle_01_palm_l.bps" "bindPose1.wm[105]";
connectAttr "middle_metacarpal_slide_l.bps" "bindPose1.wm[106]";
connectAttr "pinky_metacarpal_l.bps" "bindPose1.wm[107]";
connectAttr "pinky_01_l.bps" "bindPose1.wm[108]";
connectAttr "pinky_02_l.bps" "bindPose1.wm[109]";
connectAttr "pinky_03_l.bps" "bindPose1.wm[110]";
connectAttr "pinky_03_half_l.bps" "bindPose1.wm[111]";
connectAttr "pinky_03_in_l.bps" "bindPose1.wm[112]";
connectAttr "pinky_02_dip_l.bps" "bindPose1.wm[113]";
connectAttr "pinky_02_half_l.bps" "bindPose1.wm[114]";
connectAttr "pinky_02_in_l.bps" "bindPose1.wm[115]";
connectAttr "pinky_02_pip_l.bps" "bindPose1.wm[116]";
connectAttr "pinky_01_half_l.bps" "bindPose1.wm[117]";
connectAttr "pinky_01_mcp_l.bps" "bindPose1.wm[118]";
connectAttr "pinky_01_palm_l.bps" "bindPose1.wm[119]";
connectAttr "pinky_metacarpal_slide_l.bps" "bindPose1.wm[120]";
connectAttr "ring_metacarpal_l.bps" "bindPose1.wm[121]";
connectAttr "ring_01_l.bps" "bindPose1.wm[122]";
connectAttr "ring_02_l.bps" "bindPose1.wm[123]";
connectAttr "ring_03_l.bps" "bindPose1.wm[124]";
connectAttr "ring_03_half_l.bps" "bindPose1.wm[125]";
connectAttr "ring_02_dip_l.bps" "bindPose1.wm[126]";
connectAttr "ring_03_in_l.bps" "bindPose1.wm[127]";
connectAttr "ring_02_half_l.bps" "bindPose1.wm[128]";
connectAttr "ring_02_in_l.bps" "bindPose1.wm[129]";
connectAttr "ring_02_pip_l.bps" "bindPose1.wm[130]";
connectAttr "ring_01_half_l.bps" "bindPose1.wm[131]";
connectAttr "ring_01_mcp_l.bps" "bindPose1.wm[132]";
connectAttr "ring_01_palm_l.bps" "bindPose1.wm[133]";
connectAttr "ring_metacarpal_slide_l.bps" "bindPose1.wm[134]";
connectAttr "thumb_01_l.bps" "bindPose1.wm[135]";
connectAttr "thumb_02_l.bps" "bindPose1.wm[136]";
connectAttr "thumb_03_l.bps" "bindPose1.wm[137]";
connectAttr "thumb_03_half_l.bps" "bindPose1.wm[138]";
connectAttr "thumb_03_pip_l.bps" "bindPose1.wm[139]";
connectAttr "thumb_03_in_l.bps" "bindPose1.wm[140]";
connectAttr "thumb_02_half_l.bps" "bindPose1.wm[141]";
connectAttr "thumb_02_in_l.bps" "bindPose1.wm[142]";
connectAttr "thumb_02_mcp_l.bps" "bindPose1.wm[143]";
connectAttr "thumb_01_side_out_l.bps" "bindPose1.wm[144]";
connectAttr "thumb_01_side_inn_l.bps" "bindPose1.wm[145]";
connectAttr "index_metacarpal_l.bps" "bindPose1.wm[146]";
connectAttr "index_01_l.bps" "bindPose1.wm[147]";
connectAttr "index_02_l.bps" "bindPose1.wm[148]";
connectAttr "index_03_l.bps" "bindPose1.wm[149]";
connectAttr "index_03_half_l.bps" "bindPose1.wm[150]";
connectAttr "index_02_dip_l.bps" "bindPose1.wm[151]";
connectAttr "index_03_in_l.bps" "bindPose1.wm[152]";
connectAttr "index_02_half_l.bps" "bindPose1.wm[153]";
connectAttr "index_02_in_l.bps" "bindPose1.wm[154]";
connectAttr "index_02_pip_l.bps" "bindPose1.wm[155]";
connectAttr "index_01_half_l.bps" "bindPose1.wm[156]";
connectAttr "index_01_mcp_l.bps" "bindPose1.wm[157]";
connectAttr "index_01_palm_l.bps" "bindPose1.wm[158]";
connectAttr "index_metacarpal_slide_l.bps" "bindPose1.wm[159]";
connectAttr "weapon_l.bps" "bindPose1.wm[160]";
connectAttr "wrist_inner_l.bps" "bindPose1.wm[161]";
connectAttr "wrist_outer_l.bps" "bindPose1.wm[162]";
connectAttr "lowerarm_correctiveRoot_l.bps" "bindPose1.wm[163]";
connectAttr "lowerarm_in_l.bps" "bindPose1.wm[164]";
connectAttr "lowerarm_out_l.bps" "bindPose1.wm[165]";
connectAttr "lowerarm_fwd_l.bps" "bindPose1.wm[166]";
connectAttr "lowerarm_bck_l.bps" "bindPose1.wm[167]";
connectAttr "upperarm_twist_01_l.bps" "bindPose1.wm[168]";
connectAttr "upperarm_twist_02_l.bps" "bindPose1.wm[169]";
connectAttr "upperarm_tricep_l.bps" "bindPose1.wm[170]";
connectAttr "upperarm_bicep_l.bps" "bindPose1.wm[171]";
connectAttr "clavicle_r.bps" "bindPose1.wm[172]";
connectAttr "upperarm_r.bps" "bindPose1.wm[173]";
connectAttr "lowerarm_r.bps" "bindPose1.wm[174]";
connectAttr "lowerarm_twist_02_r.bps" "bindPose1.wm[175]";
connectAttr "lowerarm_twist_01_r.bps" "bindPose1.wm[176]";
connectAttr "hand_r.bps" "bindPose1.wm[177]";
connectAttr "middle_metacarpal_r.bps" "bindPose1.wm[178]";
connectAttr "middle_01_r.bps" "bindPose1.wm[179]";
connectAttr "middle_02_r.bps" "bindPose1.wm[180]";
connectAttr "middle_03_r.bps" "bindPose1.wm[181]";
connectAttr "middle_03_half_r.bps" "bindPose1.wm[182]";
connectAttr "middle_03_in_r.bps" "bindPose1.wm[183]";
connectAttr "middle_02_dip_r.bps" "bindPose1.wm[184]";
connectAttr "middle_02_half_r.bps" "bindPose1.wm[185]";
connectAttr "middle_02_pip_r.bps" "bindPose1.wm[186]";
connectAttr "middle_02_in_r.bps" "bindPose1.wm[187]";
connectAttr "middle_01_half_r.bps" "bindPose1.wm[188]";
connectAttr "middle_01_mcp_r.bps" "bindPose1.wm[189]";
connectAttr "middle_01_palm_r.bps" "bindPose1.wm[190]";
connectAttr "middle_metacarpal_slide_r.bps" "bindPose1.wm[191]";
connectAttr "pinky_metacarpal_r.bps" "bindPose1.wm[192]";
connectAttr "pinky_01_r.bps" "bindPose1.wm[193]";
connectAttr "pinky_02_r.bps" "bindPose1.wm[194]";
connectAttr "pinky_03_r.bps" "bindPose1.wm[195]";
connectAttr "pinky_03_half_r.bps" "bindPose1.wm[196]";
connectAttr "pinky_03_in_r.bps" "bindPose1.wm[197]";
connectAttr "pinky_02_dip_r.bps" "bindPose1.wm[198]";
connectAttr "pinky_02_half_r.bps" "bindPose1.wm[199]";
connectAttr "pinky_02_in_r.bps" "bindPose1.wm[200]";
connectAttr "pinky_02_pip_r.bps" "bindPose1.wm[201]";
connectAttr "pinky_01_half_r.bps" "bindPose1.wm[202]";
connectAttr "pinky_01_mcp_r.bps" "bindPose1.wm[203]";
connectAttr "pinky_01_palm_r.bps" "bindPose1.wm[204]";
connectAttr "pinky_metacarpal_slide_r.bps" "bindPose1.wm[205]";
connectAttr "ring_metacarpal_r.bps" "bindPose1.wm[206]";
connectAttr "ring_01_r.bps" "bindPose1.wm[207]";
connectAttr "ring_02_r.bps" "bindPose1.wm[208]";
connectAttr "ring_03_r.bps" "bindPose1.wm[209]";
connectAttr "ring_03_half_r.bps" "bindPose1.wm[210]";
connectAttr "ring_02_dip_r.bps" "bindPose1.wm[211]";
connectAttr "ring_03_in_r.bps" "bindPose1.wm[212]";
connectAttr "ring_02_half_r.bps" "bindPose1.wm[213]";
connectAttr "ring_02_in_r.bps" "bindPose1.wm[214]";
connectAttr "ring_02_pip_r.bps" "bindPose1.wm[215]";
connectAttr "ring_01_half_r.bps" "bindPose1.wm[216]";
connectAttr "ring_01_mcp_r.bps" "bindPose1.wm[217]";
connectAttr "ring_01_palm_r.bps" "bindPose1.wm[218]";
connectAttr "ring_metacarpal_slide_r.bps" "bindPose1.wm[219]";
connectAttr "thumb_01_r.bps" "bindPose1.wm[220]";
connectAttr "thumb_02_r.bps" "bindPose1.wm[221]";
connectAttr "thumb_03_r.bps" "bindPose1.wm[222]";
connectAttr "thumb_03_half_r.bps" "bindPose1.wm[223]";
connectAttr "thumb_03_pip_r.bps" "bindPose1.wm[224]";
connectAttr "thumb_03_in_r.bps" "bindPose1.wm[225]";
connectAttr "thumb_02_half_r.bps" "bindPose1.wm[226]";
connectAttr "thumb_02_in_r.bps" "bindPose1.wm[227]";
connectAttr "thumb_02_mcp_r.bps" "bindPose1.wm[228]";
connectAttr "thumb_01_side_out_r.bps" "bindPose1.wm[229]";
connectAttr "thumb_01_side_inn_r.bps" "bindPose1.wm[230]";
connectAttr "index_metacarpal_r.bps" "bindPose1.wm[231]";
connectAttr "index_01_r.bps" "bindPose1.wm[232]";
connectAttr "index_02_r.bps" "bindPose1.wm[233]";
connectAttr "index_03_r.bps" "bindPose1.wm[234]";
connectAttr "index_03_half_r.bps" "bindPose1.wm[235]";
connectAttr "index_02_dip_r.bps" "bindPose1.wm[236]";
connectAttr "index_03_in_r.bps" "bindPose1.wm[237]";
connectAttr "index_02_half_r.bps" "bindPose1.wm[238]";
connectAttr "index_02_in_r.bps" "bindPose1.wm[239]";
connectAttr "index_02_pip_r.bps" "bindPose1.wm[240]";
connectAttr "index_01_half_r.bps" "bindPose1.wm[241]";
connectAttr "index_01_mcp_r.bps" "bindPose1.wm[242]";
connectAttr "index_01_palm_r.bps" "bindPose1.wm[243]";
connectAttr "index_metacarpal_slide_r.bps" "bindPose1.wm[244]";
connectAttr "weapon_r.bps" "bindPose1.wm[245]";
connectAttr "wrist_inner_r.bps" "bindPose1.wm[246]";
connectAttr "wrist_outer_r.bps" "bindPose1.wm[247]";
connectAttr "lowerarm_correctiveRoot_r.bps" "bindPose1.wm[248]";
connectAttr "lowerarm_in_r.bps" "bindPose1.wm[249]";
connectAttr "lowerarm_out_r.bps" "bindPose1.wm[250]";
connectAttr "lowerarm_fwd_r.bps" "bindPose1.wm[251]";
connectAttr "lowerarm_bck_r.bps" "bindPose1.wm[252]";
connectAttr "upperarm_twist_01_r.bps" "bindPose1.wm[253]";
connectAttr "upperarm_twist_02_r.bps" "bindPose1.wm[254]";
connectAttr "upperarm_tricep_r.bps" "bindPose1.wm[255]";
connectAttr "upperarm_bicep_r.bps" "bindPose1.wm[256]";
connectAttr "belt_pouch_l.bps" "bindPose1.wm[257]";
connectAttr "belt_flask_l.bps" "bindPose1.wm[258]";
connectAttr "belt_bottleUpper_l.bps" "bindPose1.wm[259]";
connectAttr "belt_bottleLower_l.bps" "bindPose1.wm[260]";
connectAttr "thigh_r.bps" "bindPose1.wm[261]";
connectAttr "calf_r.bps" "bindPose1.wm[262]";
connectAttr "foot_r.bps" "bindPose1.wm[263]";
connectAttr "ball_r.bps" "bindPose1.wm[264]";
connectAttr "calf_twist_02_r.bps" "bindPose1.wm[265]";
connectAttr "calf_twist_01_r.bps" "bindPose1.wm[266]";
connectAttr "thigh_twist_01_r.bps" "bindPose1.wm[267]";
connectAttr "thigh_twist_02_r.bps" "bindPose1.wm[268]";
connectAttr "thigh_l.bps" "bindPose1.wm[269]";
connectAttr "calf_l.bps" "bindPose1.wm[270]";
connectAttr "foot_l.bps" "bindPose1.wm[271]";
connectAttr "ball_l.bps" "bindPose1.wm[272]";
connectAttr "calf_twist_02_l.bps" "bindPose1.wm[273]";
connectAttr "calf_twist_01_l.bps" "bindPose1.wm[274]";
connectAttr "thigh_twist_01_l.bps" "bindPose1.wm[275]";
connectAttr "thigh_twist_02_l.bps" "bindPose1.wm[276]";
connectAttr "ik_hand_root.bps" "bindPose1.wm[277]";
connectAttr "ik_hand_gun.bps" "bindPose1.wm[278]";
connectAttr "ik_hand_r.bps" "bindPose1.wm[279]";
connectAttr "ik_hand_l.bps" "bindPose1.wm[280]";
connectAttr "ik_foot_root.bps" "bindPose1.wm[281]";
connectAttr "ik_foot_l.bps" "bindPose1.wm[282]";
connectAttr "ik_foot_r.bps" "bindPose1.wm[283]";
connectAttr "interaction.bps" "bindPose1.wm[284]";
connectAttr "center_of_mass.bps" "bindPose1.wm[285]";
connectAttr "camera_root.bps" "bindPose1.wm[286]";
connectAttr "camera_bone.bps" "bindPose1.wm[287]";
connectAttr "skeldarTexture_MainHero_CapeSG.pa" ":renderPartition.st" -na;
connectAttr "skeldarTexture_MainHero_Cape.msg" ":defaultShaderList1.s" -na;
connectAttr "MainHero_Cape_color_place2d.msg" ":defaultRenderUtilityList1.u" -na
		;
connectAttr "MainHero_Cape_normal_place2d.msg" ":defaultRenderUtilityList1.u" -na
		;
connectAttr "MainHero_Cape_bump.msg" ":defaultRenderUtilityList1.u" -na;
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
connectAttr "MainHero_Cape_color.msg" ":defaultTextureList1.tx" -na;
connectAttr "MainHero_Cape_normal.msg" ":defaultTextureList1.tx" -na;
dataStructure -fmt "raw" -as "name=externalContentTable:string=node:string=key:string=upath:uint32=upathcrc:string=rpath:string=roles";
applyMetadata -fmt "raw" -v "channel\nname externalContentTable\nstream\nname v1.0\nindexType numeric\nstructure externalContentTable\n0\n\"MainHero_Cape_color\" \"fileTextureName\" \"MainHero/MainHero_Cape_Color.jpg\" 651147497 \"\" \"sourceImages\"\n1\n\"MainHero_Cape_normal\" \"fileTextureName\" \"MainHero/MainHero_Cape_Normal.jpg\" 1950425556 \"\" \"sourceImages\"\nendStream\nendChannel\nendAssociations\n" 
		-scn;
// End of MainHero_Cape.ma
