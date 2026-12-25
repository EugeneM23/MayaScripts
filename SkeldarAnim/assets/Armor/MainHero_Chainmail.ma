//Maya ASCII 2027 scene
//Name: MainHero_Chainmail.ma
//Last modified: Fri, Dec 25, 2026 02:42:57 PM
//Codeset: 1252
requires maya "2027";
currentUnit -l centimeter -a degree -t ntsc;
fileInfo "application" "maya";
fileInfo "product" "Maya 2027";
fileInfo "version" "2027";
fileInfo "cutIdentifier" "202607171511-52c21617ee";
fileInfo "osv" "Windows 11 Home v2009 (Build: 26300)";
fileInfo "UUID" "25FA8DF1-4182-2F00-9089-F995BE8B5B9D";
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
createNode transform -n "MainHero_Chainmail";
	rename -uid "BB5CC283-4085-E21B-0D52-C1B20B49F717";
createNode transform -n "Chainmail" -p "MainHero_Chainmail";
	rename -uid "BB5B2CE0-42E9-A375-A4DF-38A480AE4F23";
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
createNode mesh -n "ChainmailShape" -p "Chainmail";
	rename -uid "B99C2F20-4011-6EEB-3E69-BEBFE09DA582";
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
createNode mesh -n "ChainmailShapeOrig" -p "Chainmail";
	rename -uid "FACEB2E0-426A-9E45-DD7F-A982F303FF70";
	setAttr -k off ".v";
	setAttr ".io" yes;
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 328 ".uvst[0].uvsp";
	setAttr ".uvst[0].uvsp[0:249]" -type "float2" 0.70608848 0.36923409 0.74130839
		 0.34386039 0.72317868 0.37783432 0.72145855 0.33381194 0.73971969 0.38502681 0.7595489
		 0.3539443 0.71381754 0.42495477 0.69971311 0.41800117 0.68493247 0.41025376 0.70141816
		 0.32319641 0.67230034 0.34468055 0.68142825 0.31276965 0.68923694 0.35784972 0.67098975
		 0.39867008 0.6576466 0.38383639 0.66261661 0.30308336 0.63672578 0.3238312 0.64423406
		 0.29308778 0.65471905 0.33386981 0.64328581 0.36993796 0.62698913 0.35979152 0.62542486
		 0.28195632 0.59969389 0.30506945 0.60672134 0.27110708 0.61822593 0.31392908 0.60966122
		 0.35142726 0.59159923 0.34522486 0.58872551 0.26185882 0.58161479 0.29830408 0.57105309
		 0.25477582 0.56393665 0.29372251 0.57321548 0.34086871 0.55562568 0.33793628 0.52971375
		 0.28989136 0.55326152 0.2506479 0.54670471 0.29108387 0.53523046 0.24848008 0.53920901
		 0.3365339 0.52341282 0.33592385 0.49765506 0.28950477 0.51660526 0.24746329 0.51230466
		 0.28943062 0.49781004 0.24721265 0.50780898 0.33541965 0.49748892 0.33568728 0.46559113
		 0.28969699 0.47901356 0.24734193 0.48300958 0.28933233 0.46038374 0.24825758 0.48717049
		 0.33535188 0.47156045 0.33575332 0.44234154 0.25036806 0.43133393 0.29337215 0.42452249
		 0.25441957 0.44858962 0.29081947 0.45575491 0.33625865 0.43932068 0.33754957 0.40679803
		 0.26134598 0.41361269 0.29780519 0.38872597 0.27041459 0.3954652 0.30440223 0.42169726
		 0.34035897 0.40326315 0.34458113 0.37683758 0.31311452 0.35097891 0.2921145 0.36991727
		 0.28111631 0.35822681 0.32288122 0.38513553 0.35064423 0.36773488 0.35886776 0.34012079
		 0.33279252 0.31346074 0.31159484 0.3324616 0.30197835 0.32243153 0.3434943 0.35137701
		 0.36888123 0.33698139 0.38267303 0.3054117 0.35659468 0.27304277 0.3325966 0.29324919
		 0.32198894 0.28853327 0.36797297 0.32365564 0.39744496 0.30976719 0.40901625 0.27145529
		 0.37664759 0.23486309 0.35293972 0.25312185 0.34271455 0.2549476 0.38396454 0.29504797
		 0.41677642 0.28101909 0.42377692 0.21973763 0.36266416 0.2284264 0.40305936 0.20631547
		 0.37247568 0.24084234 0.39281738 0.26852322 0.43270612 0.25665197 0.44293106 0.19360627
		 0.38254493 0.20419277 0.42503697 0.1807429 0.39374012 0.21681191 0.41417778 0.24443437
		 0.45301521 0.23182312 0.463265 0.16652583 0.40722239 0.17611331 0.44616681 0.15262109
		 0.42209685 0.19008929 0.43646717 0.21755554 0.47266787 0.2044891 0.47870165 0.82828873
		 0.40730953 0.79077792 0.42562795 0.81394434 0.39398468 0.8049894 0.43690062 0.84235197
		 0.42202723 0.81906104 0.44645619 0.79090708 0.47928703 0.77778041 0.47336888 0.76341611
		 0.46409094 0.80099148 0.38292551 0.76634699 0.4039585 0.78822178 0.37298232 0.77806067
		 0.41491902 0.75069928 0.45395535 0.7383756 0.4439708 0.75389034 0.39371264 0.7746976
		 0.36351931 0.726403 0.43381822 0.73464978 0.30714679 0.75049788 0.28197575 0.7577222
		 0.31942695 0.77620661 0.29580665 0.7998926 0.30667359 0.77885163 0.32972479 0.69013017
		 0.28282452 0.70136452 0.25518644 0.71202612 0.29463565 0.72563279 0.26862103 0.65057904
		 0.26126122 0.65871173 0.23132443 0.67010289 0.27222157 0.67976803 0.24349773 0.61009461
		 0.23327035 0.61355424 0.19710487 0.63004893 0.24758601 0.63521218 0.21531266 0.5944714
		 0.18067241 0.5915305 0.22073531 0.57586002 0.167153 0.57346946 0.21092427 0.55723369
		 0.1580649 0.55536532 0.20473731 0.53816909 0.152161 0.53685838 0.20101154 0.49798435
		 0.19763744 0.49814749 0.14660859 0.51755548 0.19856805 0.5183242 0.1481657 0.45909455
		 0.20077038 0.45809582 0.15190279 0.47840866 0.19843984 0.47796232 0.14803326 0.42032519
		 0.16666037 0.44057119 0.20441514 0.42243457 0.21051025 0.43900013 0.15769017 0.40164167
		 0.18004954 0.40431654 0.22017485 0.38247582 0.19634491 0.38567686 0.23254836 0.34493852
		 0.26028752 0.36073339 0.2144053 0.3656275 0.24671865 0.33696982 0.23037738 0.30452895
		 0.28203678 0.31513053 0.24280143 0.32500875 0.27132165 0.29268372 0.25469804 0.28222334
		 0.29390001 0.24300396 0.28121281 0.26796457 0.26808935 0.25941679 0.30639499 0.21746968
		 0.29509413 0.21526824 0.32907838 0.19390714 0.30631447 0.23636165 0.31868142 0.17532858
		 0.3145982 0.19830871 0.33783793 0.15871613 0.32357317 0.18308459 0.34667909 0.1684106
		 0.35651708 0.12481602 0.34627807 0.14222752 0.33380944 0.15349962 0.36839098 0.1372631
		 0.38345444 0.089349359 0.38336873 0.10583217 0.36274791 0.12233841 0.40130734 0.88839912
		 0.36197364 0.85725439 0.38310105 0.8692252 0.3457042 0.84085745 0.36822015 0.90511703
		 0.38240969 0.87238276 0.40077889 0.85166514 0.33340973 0.81105709 0.3468613 0.83504725
		 0.32333755 0.82582694 0.35651511 0.81842464 0.31460643 0.79579556 0.3382504 0.81041533
		 0.24474442 0.79496539 0.26987159 0.78310388 0.22936416 0.7668491 0.25583851 0.81933111
		 0.28387141 0.83795846 0.25944209 0.83760369 0.2937696 0.85496855 0.27396667 0.87216538
		 0.28620464 0.8551206 0.30385923 0.89073032 0.29832613 0.87279028 0.31494659 0.91868895
		 0.31058341 0.89273059 0.3279649 0.95306367 0.32628274 0.91924888 0.34408855 0.97230732
		 0.34732711 0.93803179 0.3653084 0.040751096 0.32777739 0.056216016 0.3666414 0.02173735
		 0.34902716 0.074761249 0.34521866 0.074944042 0.31171119 0.10108858 0.32881725 0.10275339
		 0.29917324 0.12086526 0.31560957 0.13838299 0.30437529 0.12116659 0.28689349 0.15581866
		 0.29410589 0.13822503 0.27455288 0.15524095 0.25981295 0.17410119 0.28383911 0.17879564
		 0.24407119 0.19740513 0.26888394 0.20816532 0.22928727 0.22496921 0.25484306 0.23846881
		 0.21983206 0.25347832 0.24477804 0.27129948 0.21100044 0.28084692 0.23214889 0.29718593
		 0.19697756 0.3047969 0.2188856 0.32425219 0.18308747 0.32947889 0.20575094 0.35604087
		 0.18666989;
	setAttr ".uvst[0].uvsp[250:327]" 0.35212183 0.16194832 0.37197649 0.13534582
		 0.37780565 0.16448116 0.39764941 0.14335823 0.39260182 0.10899258 0.41709977 0.12472069
		 0.4125385 0.084058464 0.43674937 0.1114912 0.43342558 0.065829575 0.45686904 0.10285771
		 0.45497534 0.053960204 0.47745791 0.097891092 0.47665426 0.048102379 0.49829876 0.096356392
		 0.4984462 0.046723962 0.5202291 0.048238158 0.51913011 0.098024845 0.54187208 0.054232299
		 0.53968906 0.10312408 0.5633499 0.066238761 0.55975747 0.11188835 0.58412743 0.084602594
		 0.57933021 0.125247 0.60391742 0.10966903 0.59867615 0.14401472 0.62439507 0.13616163
		 0.61841017 0.1652717 0.64411891 0.16290033 0.64007705 0.18760347 0.67191136 0.18419147
		 0.66644204 0.20677191 0.69021636 0.21961129 0.69829839 0.19790661 0.71315116 0.23264563
		 0.72321624 0.21172899 0.74006945 0.24541408 0.75554723 0.22061574 0.84844208 0.23713243
		 0.82168889 0.21988976 0.86433792 0.25443923 0.88191456 0.26805592 0.90143245 0.28126359
		 0.93376446 0.29414421 0.97259313 0.31182349 0.99429965 0.33523786 0.020959927 0.31372756
		 0.0027169657 0.3371464 0.059595477 0.29562426 0.091787152 0.2824043 0.11119004 0.2690118
		 0.12871216 0.25527245 0.14478831 0.23777199 0.16735332 0.21932781 0.19620755 0.20282382
		 0.22777088 0.19573009 0.2610797 0.18833333 0.28586611 0.17356098 0.31338578 0.16051793
		 0.3414368 0.13862503 0.36199746 0.11119312 0.38264278 0.081743181 0.40385923 0.054087579
		 0.42660835 0.033692002 0.45034716 0.020339549 0.4744055 0.013705373 0.49865729 0.012068927
		 0.52289975 0.013848245 0.54691857 0.020625472 0.57057697 0.034119368 0.59320247 0.054649889
		 0.61425084 0.08242929 0.63471705 0.11199498 0.65511096 0.13953519 0.68302482 0.16154611
		 0.70976347 0.17434585 0.73339838 0.18892056 0.76612043 0.19626725 0.79504257 0.20300829;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 320 ".vt";
	setAttr ".vt[0:165]"  17.1893692 149.080093384 -2.87342834 13.38581085 150.34448242 -8.55970764
		 9.51741028 150.71643066 -9.95402527 5.33634281 149.95172119 -11.078323364 0.005645263 147.99267578 -11.807724
		 -5.38792086 149.8795166 -10.97160339 -9.67419815 150.73300171 -9.77406311 -13.52341366 150.693573 -8.44711304
		 -17.18317413 149.97201538 -3.1348114 -16.96295738 149.75045776 2.79101563 -15.19922638 148.88813782 6.983078
		 -12.53545189 145.72039795 10.50196838 -8.66587639 141.52362061 13.14680481 -4.20398951 139.090942383 15.29730225
		 0.010294579 138.29255676 16.19403839 4.2274251 139.093002319 15.48318481 8.69311237 141.51641846 13.08354187
		 12.58186626 145.67178345 9.96038818 15.58093166 148.49407959 6.48158264 17.31898689 149.24743652 2.63157654
		 8.58564568 166.077713013 -1.52093506 7.59492111 165.60917664 -4.58831787 5.55742884 165.36962891 -6.88523865
		 2.8353982 165.067565918 -8.29902649 0.0095276255 164.67236328 -8.66604614 -2.81634212 165.073440552 -8.27987671
		 -5.53837252 165.3719635 -6.8540802 -7.57586384 165.60519409 -4.56442261 -8.56658745 166.07093811 -1.52682495
		 -8.68073845 165.17936707 2.22991943 -7.96565294 164.07611084 6.086196899 -6.829319 163.46037292 9.82859802
		 -5.050911427 163.14094543 13.054870605 -2.50839448 163.0036621094 14.99121094 -0.00045610615 162.98794556 15.45584106
		 2.41718388 163.0034179688 14.98930359 4.92304516 163.14064026 13.053665161 6.84114552 163.45922852 9.82591248
		 7.95479012 164.060287476 6.089874268 8.69979286 165.19699097 2.23310852 9.060613632 158.12484741 -0.58712769
		 8.031543732 157.79743958 3.33140564 6.99058342 157.88162231 6.94761658 5.54488373 157.12203979 9.96166992
		 3.63356233 156.43859863 12.1943512 1.18785584 156.055633545 13.94044495 -1.078894973 156.040924072 14.60772705
		 -3.0081958771 156.11035156 13.8853302 -4.58923483 156.48907471 12.20396423 -6.41730547 157.049591064 9.81411743
		 -7.98680496 157.91096497 6.75814819 -8.82740974 158.080886841 3.28385925 -8.80935764 158.14454651 -0.39894104
		 -7.72822666 158.22279358 -3.49394226 -6.025233746 158.34422302 -5.42207336 -3.52584052 158.12486267 -6.70199585
		 0.0095185665 157.92492676 -7.30383301 3.544837 158.089492798 -7.013534546 6.10906553 158.3760376 -5.81100464
		 8.16477108 158.39953613 -3.86262512 12.40837193 153.3961792 -0.8065033 11.4576273 152.84970093 3.91764832
		 10.72852039 152.63995361 7.52001953 9.47828197 151.2275238 10.45629883 7.13998938 149.12599182 12.8553772
		 3.60202909 147.93757629 14.80354309 0.29441434 147.031570435 15.24172974 -3.61140752 147.97799683 14.77209473
		 -6.89488554 149.1035614 12.90951538 -8.73270321 151.33610535 10.51490784 -10.57809639 153.13621521 7.64622498
		 -11.69280243 153.41567993 3.86740112 -11.57584572 153.91333008 -0.78219604 -9.76303959 154.03918457 -4.91326904
		 -7.82708025 153.95436096 -7.21748352 -4.51895332 153.36750793 -8.72424316 0.0095261335 152.66305542 -9.32115173
		 4.5235014 153.54647827 -8.69883728 7.87269592 154.030990601 -7.30796814 10.37212944 153.99502563 -5.031585693
		 -7.04002285 154.17623901 10.093566895 -9.59513283 152.44387817 9.15943909 -8.21456337 155.32672119 7.2739563
		 -11.26511574 153.3299408 5.87864685 -9.30741978 155.39855957 3.67955017 -11.92823029 153.64285278 1.55187988
		 -9.33699036 155.67578125 -0.37869263 -10.65726662 154.050888062 -3.035018921 -8.39577961 155.99610901 -3.88275146
		 -8.90202236 153.99111938 -6.23474121 -6.62409019 155.93415833 -5.84463501 -6.21331787 153.80032349 -8.0071716309
		 -4.0045285225 155.58538818 -7.27345276 -2.37747598 152.83889771 -9.18495178 0.0095214965 155.21133423 -7.93476868
		 2.39416957 152.96969604 -9.1463623 4.023003578 155.68907166 -7.42997742 6.19870901 153.97186279 -8.022506714
		 6.79346132 156.06880188 -6.12016296 9.19232464 154.04800415 -6.33177185 15.45463562 149.58557129 -5.80255127
		 11.98304081 152.3785553 -6.5042572 15.24498844 151.14523315 -1.7906189 11.37745571 150.77374268 -9.21389771
		 8.71965694 152.4995575 -8.56602478 7.61092424 150.87213135 -10.50552368 5.11329126 151.87234497 -9.97621155
		 2.52218199 148.39291382 -11.60404968 0.0035899738 150.89346313 -10.4281311 -2.52106237 148.32192993 -11.53121948
		 -5.16739988 151.99446106 -9.87689209 -7.72026968 150.83784485 -10.35217285 -8.87027264 152.61338806 -8.46426392
		 -11.56552029 150.9284668 -9.054962158 -11.56277943 152.39459229 -6.36752319 -15.5248909 150.19636536 -6.2565918
		 -14.52206421 151.65484619 -2.00390625 -17.67612267 149.8704071 -0.14424133 -14.6881628 151.30574036 3.27996826
		 -16.44980621 149.43128967 4.97619629 -13.36736774 150.67248535 7.22140503 -13.69187737 147.61009216 8.92282104
		 -11.34945297 148.33343506 10.46034241 -10.67013645 143.55627441 11.91529846 -7.96137524 145.12409973 13.032226563
		 -6.2812233 140.26156616 14.36447906 -4.1335969 143.39547729 14.98242188 -2.10223484 138.41149902 15.92455292
		 0.017108969 142.93060303 15.82989502 2.12426066 138.41241455 16.10601044 4.011720181 143.49542236 15.1650238
		 6.30618334 140.26052856 14.53103638 8.024050713 145.14653015 12.82756042 10.69130516 143.54936218 11.5244751
		 11.81457901 148.20503235 10.065643311 13.99146557 147.34573364 8.31185913 13.87794495 150.033203125 6.75700378
		 16.7990799 148.97528076 4.65739441 14.91356945 150.76861572 3.22952271 17.96391106 149.28282166 -0.2157135
		 8.89507008 158.32319641 -2.34489441 7.95205784 161.53652954 -4.27786255 8.20569611 165.90161133 -3.14974976
		 9.10173988 161.93644714 -1.10421753 8.64836121 157.94566345 1.37846375 8.7599144 165.85021973 0.29519653
		 8.6431694 161.080307007 2.7542572 7.55297089 158.056564331 5.22052002 8.42010784 164.50457764 4.17962646
		 7.62093925 160.46495056 6.46685791 6.30003166 157.49514771 8.56874084 7.44641209 163.70394897 7.98306274
		 6.22152662 159.76698303 9.96803284 4.67114735 156.78199768 11.15602112 5.98311472 163.27886963 11.56719971
		 4.083721161 159.30352783 12.89736938 2.42307067 156.18457031 13.1428833 3.72374797 163.047943115 14.18663025
		 1.5767107 159.07359314 14.7151947 0.024047727 156.010848999 14.43656921 0.96648574 162.9732666 15.29319763
		 -0.64441901 159.029632568 15.35974121 -2.096718311 156.050552368 14.40310669 -0.9951371 162.97344971 15.29490662
		 -2.89162469 159.044616699 14.67448425 -3.81017494 156.22433472 13.12509155;
	setAttr ".vt[166:319]" -3.85939479 163.048233032 14.18804932 -5.018110275 159.24632263 12.881073
		 -5.46166229 156.39402771 10.95600891 -6.044020653 163.2797699 11.56988525 -6.86334515 159.91943359 9.9306488
		 -7.28577042 157.6005249 8.42126465 -7.446733 163.71487427 7.98214722 -8.28633499 160.64491272 6.41000366
		 -8.48470211 158.014373779 5.048904419 -8.41147804 164.48735046 4.17672729 -9.0051994324 161.16259766 2.73536682
		 -8.94395351 158.16441345 1.43505859 -8.74085808 165.84217834 0.28964233 -9.012449265 161.80580139 -1.0010681152
		 -8.35785866 158.16844177 -2.049804688 -8.18663883 165.89459229 -3.14465332 -7.89489317 161.46458435 -4.023391724
		 -6.96237707 158.29211426 -4.58598328 -6.67654657 165.46347046 -5.80555725 -5.84245205 161.35414124 -6.12194824
		 -4.90646696 158.29179382 -6.12980652 -4.24182367 165.22816467 -7.67889404 -3.17238641 161.16073608 -7.53196716
		 -1.83216488 157.98472595 -7.09866333 -1.26450527 164.97746277 -8.59759521 0.0095215291 160.85321045 -8.063827515
		 1.85118318 157.96446228 -7.2855835 1.28356075 164.98231506 -8.60276794 3.19140172 161.10415649 -7.7510376
		 4.92547512 158.25680542 -6.49902344 4.26087952 165.22363281 -7.7074585 5.86150122 161.28178406 -6.41078186
		 7.19772148 158.43649292 -4.96897888 6.69560385 165.46366882 -5.83831787 11.63319206 153.78103638 -3.14343262
		 9.081041336 156.07699585 -4.197052 9.82020283 155.35877991 -0.50418091 12.13969517 153.076980591 1.63885498
		 8.66616821 154.95579529 3.78347778 11.11030483 152.7428894 5.80757141 7.66791821 154.90037537 7.35784912
		 10.10578823 152.1242218 9.079345703 6.62273073 153.85882568 10.10131836 8.45793152 150.14511108 11.67784119
		 4.84697247 152.48144531 12.072250366 5.65069723 148.30575562 13.84567261 2.28062725 151.55123901 13.54153442
		 1.8552072 147.53469849 15.26876831 -0.44535959 151.25827026 14.16931152 -1.83615088 147.56448364 15.24601746
		 -3.059487104 151.5513916 13.54144287 -5.1490078 148.52359009 14.1464386 -5.016355515 152.37155151 12.011672974
		 -7.90776157 150.13246155 11.74484253 8.66676331 161.80247498 -2.82025146 9.075473785 161.62437439 0.76867676
		 8.12127209 160.75079346 4.63925171 7.0049114227 160.12887573 8.26179504 5.26447487 159.18437195 11.48948669
		 2.79851651 159.14199829 13.94935608 0.36307546 159.023284912 15.18980408 -1.67945302 159.032104492 15.16645813
		 -3.98980522 159.10868835 13.93035889 -5.9745121 159.51928711 11.54037476 -7.66903591 160.3352356 8.21157837
		 -8.72089672 160.88815308 4.59164429 -9.13969994 161.58418274 0.80859375 -8.57676506 161.68200684 -2.6366272
		 -6.97146034 161.38554382 -5.16604614 -4.59040403 161.31106567 -6.92131042 -1.53914165 160.99876404 -7.93153381
		 1.5581702 160.96159363 -8.058944702 4.60943317 161.24453735 -7.1882782 6.99205208 161.3901062 -5.45085144
		 9.61081314 155.64001465 -2.58146667 9.34403992 155.075531006 1.67416382 8.18545723 154.93734741 5.6492157
		 7.13171482 154.509552 8.85546875 6.238482 153.27058411 11.1444397 3.59224987 151.90664673 12.87843323
		 0.93697226 151.33100891 13.99172974 -1.82250237 151.34268188 13.99554443 -4.11257553 151.84584045 12.85501099
		 -6.15143633 153.18733215 11.044891357 -7.47496033 154.82783508 8.7787323 -8.80618668 155.4047699 5.54708862
		 -9.55874729 155.53674316 1.65551758 -8.75971889 155.70172119 -2.32633972 -7.51332378 156.0062408447 -4.99812317
		 -5.50632143 155.82067871 -6.61523438 -2.091954947 155.29501343 -7.74890137 2.11098576 155.3724823 -7.82585144
		 5.53819323 155.9370575 -6.84765625 7.91301155 156.14907837 -5.28614807 13.72410393 151.61042786 -4.33547974
		 10.29539013 152.52235413 -7.56988525 7.05775404 152.38871765 -9.43548584 2.57509518 151.19035339 -10.25486755
		 -2.57922673 151.1497345 -10.20565796 -7.16262627 152.47663879 -9.32907104 -10.35329533 152.73730469 -7.49246216
		 -13.26425457 152.09854126 -4.54882813 -14.90954399 151.50947571 0.74867249 -14.32868862 151.013763428 5.32421875
		 -12.23936653 149.76040649 8.96549988 -10.19083786 146.3238678 11.56079102 -6.071703434 144.084503174 14.11703491
		 -2.13671756 143.020523071 15.56416321 2.026937246 143.066009521 15.70344543 6.075544357 144.39900208 14.39724731
		 10.34181976 146.31158447 11.21173096 12.93315601 149.42808533 8.53979492 14.59506321 150.49369812 5.10707092
		 15.51934052 151.01675415 0.78285217 19.46967125 148.477005 -3.76824951 17.45761681 148.70913696 -7.071136475
		 15.049489975 149.25367737 -9.77426147 12.72872734 149.39439392 -10.52056885 10.61148834 149.34007263 -11.041046143
		 8.49414921 149.59596252 -11.60328674 5.91850901 148.55548096 -12.2285614 2.78707051 146.77711487 -12.84220886
		 0.0053032739 146.22198486 -13.061660767 -2.75952387 146.71783447 -12.78343201 -5.9508996 148.477005 -12.11450195
		 -8.60097694 149.58728027 -11.43641663 -10.765975 149.40174866 -10.84811401 -12.90479469 149.60952759 -10.34674072
		 -15.28349304 149.64459229 -9.65841675 -17.83170319 149.43177795 -7.52658081 -19.952425 149.62135315 -4.097122192
		 -20.42217445 149.5475769 -0.65878296 -19.64532661 149.15901184 2.63404846 -18.99116135 148.68313599 5.0057983398
		 -17.52691269 147.76528931 7.13563538 -15.49413872 146.12568665 9.24832153 -13.79965591 143.87417603 10.99360657
		 -11.76339054 141.38232422 12.54522705 -9.55666351 139.094696045 13.87135315 -7.02283144 137.56747437 15.10383606
		 -4.70774364 136.011230469 16.1552887 -2.35655069 135.3053894 16.82909393 0.019889692 135.20214844 17.17840576
		 2.39676762 135.31188965 17.058166504 4.74845695 136.019546509 16.41191101 7.06475687 137.57261658 15.37705994
		 9.61124229 139.089935303 13.98192596 11.80858898 141.37522888 12.2134552 13.84009552 143.86373901 10.45344543
		 15.54482841 145.93804932 8.60632324 17.62109375 147.39074707 6.59954834 19.1725235 148.23530579 4.69065857
		 19.70919991 148.57926941 2.46408081 20.20554161 148.7567749 -0.71299744;
	setAttr -s 878 ".ed";
	setAttr ".ed[0:165]"  143 140 1 140 220 1 220 143 1 143 40 1 40 140 1 140 141 1
		 141 220 1 140 59 1 59 141 1 141 21 1 21 220 1 142 220 1 21 142 0 142 143 1 20 143 1
		 142 20 0 144 146 1 146 41 1 41 144 1 144 221 1 221 146 1 221 40 1 143 221 1 144 40 1
		 143 145 1 145 221 1 20 145 0 221 39 1 39 146 1 145 39 0 147 149 1 149 42 1 42 147 1
		 147 222 1 222 149 1 41 222 1 147 41 1 146 222 1 146 148 1 148 222 1 39 148 0 222 38 1
		 38 149 1 148 38 0 150 152 1 152 43 1 43 150 1 150 223 1 223 152 1 42 223 1 150 42 1
		 149 223 1 149 151 1 151 223 1 38 151 0 223 37 1 37 152 1 151 37 0 153 224 1 224 44 1
		 44 153 1 155 44 1 224 155 1 43 224 1 153 43 1 152 224 1 152 154 1 154 224 1 37 154 0
		 154 155 1 36 155 1 154 36 0 158 156 1 156 225 1 225 158 1 158 45 1 45 156 1 225 44 1
		 155 225 1 156 44 1 157 155 1 36 157 0 157 225 1 35 225 1 157 35 0 35 158 1 161 159 1
		 159 226 1 226 161 1 161 46 1 46 159 1 226 45 1 158 226 1 159 45 1 160 158 1 35 160 0
		 160 226 1 34 226 1 160 34 0 34 161 1 164 162 1 162 227 1 227 164 1 164 47 1 47 162 1
		 227 46 1 161 227 1 162 46 1 163 161 1 34 163 0 163 227 1 33 227 1 163 33 0 33 164 1
		 165 167 1 167 48 1 48 165 1 165 228 1 228 167 1 165 164 1 164 228 1 165 47 1 166 164 1
		 33 166 0 166 228 1 32 167 1 167 166 1 166 32 0 168 229 1 229 49 1 49 168 1 229 170 1
		 170 49 1 48 229 1 168 48 1 167 229 1 32 229 1 32 169 0 169 229 1 169 170 1 169 31 0
		 31 170 1 230 50 1 50 171 1 171 230 1 230 173 1 173 50 1 170 171 1 171 49 1 170 230 1
		 31 230 1 31 172 0 172 230 1 172 173 1 172 30 0 30 173 1 231 51 1 51 174 1 174 231 1
		 231 176 1 176 51 1 173 174 1 174 50 1 173 231 1 30 231 1 30 175 0;
	setAttr ".ed[166:331]" 175 231 1 175 176 1 175 29 0 29 176 1 232 52 1 52 177 1
		 177 232 1 232 179 1 179 52 1 176 177 1 177 51 1 176 232 1 29 232 1 29 178 0 178 232 1
		 178 179 1 178 28 0 28 179 1 233 53 1 53 180 1 180 233 1 233 182 1 182 53 1 179 180 1
		 180 52 1 179 233 1 28 233 1 28 181 0 181 233 1 27 233 1 181 27 0 27 182 1 183 185 1
		 185 54 1 54 183 1 183 234 1 234 185 1 182 183 1 183 53 1 182 234 1 27 234 1 27 184 0
		 184 234 1 234 26 1 26 185 1 184 26 0 186 188 1 188 55 1 55 186 1 186 235 1 235 188 1
		 54 235 1 186 54 1 185 235 1 26 235 1 26 187 0 187 235 1 235 25 1 25 188 1 187 25 0
		 189 191 1 191 56 1 56 189 1 189 236 1 236 191 1 188 189 1 189 55 1 188 236 1 188 190 1
		 190 236 1 25 190 0 236 24 1 24 191 1 190 24 0 192 194 1 194 57 1 57 192 1 192 237 1
		 237 194 1 56 237 1 192 56 1 191 237 1 24 237 1 24 193 0 193 237 1 237 23 1 23 194 1
		 193 23 0 195 197 1 197 58 1 58 195 1 195 238 1 238 197 1 57 238 1 195 57 1 194 238 1
		 23 238 1 23 196 0 196 238 1 238 22 1 22 197 1 196 22 0 59 239 1 239 141 1 59 198 1
		 198 239 1 197 198 1 198 58 1 197 239 1 22 239 1 22 199 0 199 239 1 199 141 1 199 21 0
		 202 60 1 60 240 1 240 202 1 60 200 1 200 240 1 79 240 1 200 79 1 79 201 1 201 240 1
		 140 240 1 240 59 1 201 59 1 40 202 1 202 140 1 204 61 1 61 241 1 241 204 1 61 203 1
		 203 241 1 203 202 1 202 241 1 203 60 1 144 202 1 144 241 1 241 41 1 41 204 1 206 62 1
		 62 242 1 242 206 1 62 205 1 205 242 1 205 204 1 204 242 1 205 61 1 147 204 1 147 242 1
		 242 42 1 42 206 1 208 63 1 63 243 1 243 208 1 63 207 1 207 243 1 207 206 1 206 243 1
		 207 62 1 206 150 1 150 243 1 243 43 1 43 208 1 209 244 1 244 64 1;
	setAttr ".ed[332:497]" 64 209 1 210 64 1 244 210 1 63 244 1 209 63 1 208 244 1
		 208 153 1 153 244 1 244 44 1 44 210 1 211 245 1 245 65 1 65 211 1 212 65 1 245 212 1
		 210 211 1 211 64 1 210 245 1 156 210 1 156 245 1 45 212 1 212 156 1 214 66 1 66 246 1
		 246 214 1 66 213 1 213 246 1 213 212 1 212 246 1 213 65 1 159 246 1 246 45 1 46 214 1
		 214 159 1 216 67 1 67 247 1 247 216 1 67 215 1 215 247 1 215 214 1 214 247 1 215 66 1
		 162 247 1 247 46 1 47 216 1 216 162 1 68 248 1 248 218 1 218 68 1 68 217 1 217 248 1
		 216 217 1 217 67 1 216 248 1 165 248 1 248 47 1 165 218 1 48 218 1 219 249 1 249 69 1
		 69 219 1 249 80 1 80 69 1 218 219 1 219 68 1 218 249 1 48 249 1 168 249 1 168 80 1
		 49 80 1 82 81 1 81 250 1 250 82 1 82 70 1 70 81 1 80 81 1 81 69 1 80 250 1 49 250 1
		 171 250 1 171 82 1 50 82 1 84 83 1 83 251 1 251 84 1 84 71 1 71 83 1 251 70 1 82 251 1
		 83 70 1 50 251 1 174 251 1 174 84 1 51 84 1 252 72 1 72 85 1 85 252 1 252 86 1 86 72 1
		 71 252 1 85 71 1 84 252 1 51 252 1 177 252 1 177 86 1 52 86 1 87 88 1 88 73 1 73 87 1
		 87 253 1 253 88 1 86 87 1 87 72 1 86 253 1 86 180 1 180 253 1 253 53 1 53 88 1 89 254 1
		 254 74 1 74 89 1 254 90 1 90 74 1 73 254 1 89 73 1 88 254 1 183 88 1 183 254 1 183 90 1
		 54 90 1 255 75 1 75 91 1 91 255 1 255 92 1 92 75 1 90 91 1 91 74 1 90 255 1 54 255 1
		 186 255 1 186 92 1 55 92 1 256 76 1 76 93 1 93 256 1 256 94 1 94 76 1 75 256 1 93 75 1
		 92 256 1 55 256 1 189 256 1 189 94 1 56 94 1 95 257 1 257 77 1 77 95 1 257 96 1 96 77 1
		 94 95 1 95 76 1 94 257 1 94 192 1 192 257 1 257 57 1 57 96 1;
	setAttr ".ed[498:663]" 97 98 1 98 78 1 78 97 1 97 258 1 258 98 1 77 258 1 97 77 1
		 96 258 1 96 195 1 195 258 1 258 58 1 58 98 1 99 201 1 79 99 1 99 259 1 259 201 1
		 78 259 1 99 78 1 98 259 1 98 198 1 198 259 1 259 59 1 100 260 1 260 0 1 0 100 0 260 102 1
		 102 0 1 101 100 1 100 1 1 1 101 1 101 260 1 101 200 1 200 260 1 101 79 1 200 102 1
		 60 102 1 79 261 1 261 99 1 101 261 1 103 261 1 101 103 1 1 103 1 103 2 1 2 261 1
		 2 104 1 104 261 1 104 78 1 99 104 1 105 104 1 2 105 1 105 262 1 262 104 1 105 3 1
		 3 106 1 106 105 1 106 262 1 106 97 1 97 262 1 106 77 1 262 78 1 3 107 1 107 263 1
		 263 3 1 263 106 1 4 108 1 108 107 1 107 4 1 108 263 1 108 76 1 76 263 1 95 263 1
		 95 106 1 109 108 1 4 109 1 109 264 1 264 108 1 5 264 1 109 5 1 5 110 1 110 264 1
		 110 93 1 93 264 1 110 75 1 264 76 1 111 110 1 5 111 1 111 265 1 265 110 1 112 111 1
		 111 6 1 6 112 1 112 265 1 91 265 1 265 74 1 112 74 1 91 110 1 266 6 1 6 113 1 113 266 1
		 266 112 1 7 114 1 114 113 1 113 7 1 114 266 1 114 73 1 73 266 1 89 266 1 89 112 1
		 115 267 1 267 7 1 7 115 1 267 114 1 8 267 1 115 8 1 8 116 1 116 267 1 116 87 1 87 267 1
		 116 72 1 87 114 1 117 116 1 8 117 1 117 268 1 268 116 1 268 9 1 9 118 1 118 268 1
		 117 9 1 118 85 1 85 268 1 118 71 1 268 72 1 118 119 1 119 269 1 269 118 1 9 119 1
		 269 10 1 10 120 1 120 269 1 119 10 1 83 120 1 120 70 1 83 269 1 269 71 1 270 10 1
		 10 121 1 121 270 1 270 120 1 11 122 1 122 121 1 121 11 1 122 270 1 122 69 1 69 270 1
		 81 270 1 81 120 1 271 11 1 11 123 1 123 271 1 271 122 1 124 123 1 123 12 1 12 124 1
		 124 271 1 68 271 1 124 68 1;
	setAttr ".ed[664:829]" 219 271 1 219 122 1 272 12 1 12 125 1 125 272 1 272 124 1
		 126 125 1 125 13 1 13 126 1 126 272 1 67 272 1 126 67 1 217 272 1 217 124 1 13 273 1
		 273 126 1 13 127 1 127 273 1 127 128 1 128 273 1 127 14 1 14 128 1 215 273 1 273 66 1
		 128 66 1 126 215 1 128 129 1 129 274 1 274 128 1 14 129 1 274 15 1 15 130 1 130 274 1
		 129 15 1 213 130 1 130 65 1 213 274 1 66 274 1 130 131 1 131 275 1 275 130 1 15 131 1
		 275 16 1 16 132 1 132 275 1 131 16 1 211 132 1 132 64 1 211 275 1 65 275 1 132 133 1
		 133 276 1 276 132 1 16 133 1 17 276 1 133 17 1 17 134 1 134 276 1 134 209 1 209 276 1
		 134 63 1 64 276 1 135 134 1 17 135 1 135 277 1 277 134 1 18 277 1 135 18 1 18 136 1
		 136 277 1 207 277 1 277 62 1 136 62 1 277 63 1 278 136 1 18 278 1 18 137 1 137 278 1
		 137 138 1 138 278 1 137 19 1 19 138 1 138 61 1 61 278 1 205 278 1 136 205 1 19 279 1
		 279 138 1 19 139 1 139 279 1 139 102 1 102 279 1 139 0 1 60 279 1 203 279 1 138 203 1
		 282 100 1 100 281 0 281 282 0 282 1 1 1 283 1 283 103 1 282 283 0 284 103 1 283 284 0
		 284 2 1 2 285 1 285 105 1 284 285 0 105 286 1 286 3 1 285 286 0 286 107 1 286 287 0
		 287 107 1 287 288 0 288 4 1 4 287 1 289 4 1 288 289 0 289 109 1 290 109 1 289 290 0
		 290 5 1 290 291 0 291 111 1 111 290 1 291 6 1 291 292 0 292 6 1 293 113 1 113 292 1
		 292 293 0 293 7 1 293 294 0 294 7 1 294 295 0 295 115 1 115 294 1 295 296 0 296 8 1
		 8 295 1 297 8 1 296 297 0 297 117 1 117 298 1 298 9 1 297 298 0 9 299 1 299 119 1
		 298 299 0 119 300 1 300 10 1 299 300 0 301 10 1 300 301 0 301 121 1 301 302 0 302 11 1
		 11 301 1 302 303 0 303 123 1 123 302 1 304 12 1 12 303 1 303 304 0;
	setAttr ".ed[830:877]" 305 125 1 125 304 1 304 305 0 306 13 1 13 305 1 305 306 0
		 306 127 1 306 307 0 307 127 1 307 14 1 307 308 0 308 14 1 14 309 1 309 129 1 308 309 0
		 129 310 1 310 15 1 309 310 0 15 311 1 311 131 1 310 311 0 131 312 1 312 16 1 311 312 0
		 313 16 1 312 313 0 313 133 1 314 133 1 313 314 0 314 17 1 315 17 1 314 315 0 315 135 1
		 316 135 1 315 316 0 316 18 1 316 137 1 316 317 0 317 137 1 317 19 1 317 318 0 318 19 1
		 318 139 1 318 319 0 319 139 1 319 280 0 280 0 0 0 319 1;
	setAttr -s 320 ".n";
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
	setAttr ".n[166:319]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20;
	setAttr -s 558 -ch 1674 ".fc";
	setAttr ".fc[0:499]" -type "polyFaces" 
		f 3 0 1 2
		mu 0 3 0 1 2
		f 3 -1 3 4
		mu 0 3 1 0 3
		f 3 -2 5 6
		mu 0 3 2 1 4
		f 3 7 8 -6
		mu 0 3 1 5 4
		f 3 9 10 -7
		mu 0 3 4 6 2
		f 3 11 -11 12
		mu 0 3 7 2 6
		f 3 -12 13 -3
		mu 0 3 2 7 0
		f 3 14 -14 15
		mu 0 3 8 0 7
		f 3 16 17 18
		mu 0 3 9 10 11
		f 3 -17 19 20
		mu 0 3 10 9 12
		f 3 21 -4 22
		mu 0 3 12 3 0
		f 3 -22 -20 23
		mu 0 3 3 12 9
		f 3 24 25 -23
		mu 0 3 0 13 12
		f 3 -25 -15 26
		mu 0 3 13 0 8
		f 3 27 28 -21
		mu 0 3 12 14 10
		f 3 -28 -26 29
		mu 0 3 14 12 13
		f 3 30 31 32
		mu 0 3 15 16 17
		f 3 -31 33 34
		mu 0 3 16 15 18
		f 3 35 -34 36
		mu 0 3 11 18 15
		f 3 -36 -18 37
		mu 0 3 18 11 10
		f 3 38 39 -38
		mu 0 3 10 19 18
		f 3 -39 -29 40
		mu 0 3 19 10 14
		f 3 41 42 -35
		mu 0 3 18 20 16
		f 3 -42 -40 43
		mu 0 3 20 18 19
		f 3 44 45 46
		mu 0 3 21 22 23
		f 3 -45 47 48
		mu 0 3 22 21 24
		f 3 49 -48 50
		mu 0 3 17 24 21
		f 3 -50 -32 51
		mu 0 3 24 17 16
		f 3 52 53 -52
		mu 0 3 16 25 24
		f 3 -53 -43 54
		mu 0 3 25 16 20
		f 3 55 56 -49
		mu 0 3 24 26 22
		f 3 -56 -54 57
		mu 0 3 26 24 25
		f 3 58 59 60
		mu 0 3 27 28 29
		f 3 61 -60 62
		mu 0 3 30 29 28
		f 3 63 -59 64
		mu 0 3 23 28 27
		f 3 -64 -46 65
		mu 0 3 28 23 22
		f 3 66 67 -66
		mu 0 3 22 31 28
		f 3 -67 -57 68
		mu 0 3 31 22 26
		f 3 -68 69 -63
		mu 0 3 28 31 30
		f 3 70 -70 71
		mu 0 3 32 30 31
		f 3 72 73 74
		mu 0 3 33 34 35
		f 3 -73 75 76
		mu 0 3 34 33 36
		f 3 77 -62 78
		mu 0 3 35 29 30
		f 3 -78 -74 79
		mu 0 3 29 35 34
		f 3 80 -71 81
		mu 0 3 37 30 32
		f 3 -81 82 -79
		mu 0 3 30 37 35
		f 3 83 -83 84
		mu 0 3 38 35 37
		f 3 -84 85 -75
		mu 0 3 35 38 33
		f 3 86 87 88
		mu 0 3 39 40 41
		f 3 -87 89 90
		mu 0 3 40 39 42
		f 3 91 -76 92
		mu 0 3 41 36 33
		f 3 -92 -88 93
		mu 0 3 36 41 40
		f 3 94 -86 95
		mu 0 3 43 33 38
		f 3 -95 96 -93
		mu 0 3 33 43 41
		f 3 97 -97 98
		mu 0 3 44 41 43
		f 3 -98 99 -89
		mu 0 3 41 44 39
		f 3 100 101 102
		mu 0 3 45 46 47
		f 3 -101 103 104
		mu 0 3 46 45 48
		f 3 105 -90 106
		mu 0 3 47 42 39
		f 3 -106 -102 107
		mu 0 3 42 47 46
		f 3 108 -100 109
		mu 0 3 49 39 44
		f 3 -109 110 -107
		mu 0 3 39 49 47
		f 3 111 -111 112
		mu 0 3 50 47 49
		f 3 -112 113 -103
		mu 0 3 47 50 45
		f 3 114 115 116
		mu 0 3 51 52 53
		f 3 -115 117 118
		mu 0 3 52 51 54
		f 3 -118 119 120
		mu 0 3 54 51 45
		f 3 -120 121 -104
		mu 0 3 45 51 48
		f 3 122 -114 123
		mu 0 3 55 45 50
		f 3 -123 124 -121
		mu 0 3 45 55 54
		f 3 125 126 127
		mu 0 3 56 52 55
		f 3 -127 -119 -125
		mu 0 3 55 52 54
		f 3 128 129 130
		mu 0 3 57 58 59
		f 3 -130 131 132
		mu 0 3 59 58 60
		f 3 133 -129 134
		mu 0 3 53 58 57
		f 3 -134 -116 135
		mu 0 3 58 53 52
		f 3 136 -136 -126
		mu 0 3 56 58 52
		f 3 -137 137 138
		mu 0 3 58 56 61
		f 3 139 -132 -139
		mu 0 3 61 60 58
		f 3 -140 140 141
		mu 0 3 60 61 62
		f 3 142 143 144
		mu 0 3 63 64 65
		f 3 -143 145 146
		mu 0 3 64 63 66
		f 3 -133 147 148
		mu 0 3 59 60 65
		f 3 -148 149 -145
		mu 0 3 65 60 63
		f 3 150 -150 -142
		mu 0 3 62 63 60
		f 3 -151 151 152
		mu 0 3 63 62 67
		f 3 153 -146 -153
		mu 0 3 67 66 63
		f 3 -154 154 155
		mu 0 3 66 67 68
		f 3 156 157 158
		mu 0 3 69 70 71
		f 3 -157 159 160
		mu 0 3 70 69 72
		f 3 161 162 -147
		mu 0 3 66 71 64
		f 3 -162 163 -159
		mu 0 3 71 66 69
		f 3 164 -164 -156
		mu 0 3 68 69 66
		f 3 -165 165 166
		mu 0 3 69 68 73
		f 3 167 -160 -167
		mu 0 3 73 72 69
		f 3 -168 168 169
		mu 0 3 72 73 74
		f 3 170 171 172
		mu 0 3 75 76 77
		f 3 -171 173 174
		mu 0 3 76 75 78
		f 3 175 176 -161
		mu 0 3 72 77 70
		f 3 -176 177 -173
		mu 0 3 77 72 75
		f 3 178 -178 -170
		mu 0 3 74 75 72
		f 3 -179 179 180
		mu 0 3 75 74 79
		f 3 181 -174 -181
		mu 0 3 79 78 75
		f 3 -182 182 183
		mu 0 3 78 79 80
		f 3 184 185 186
		mu 0 3 81 82 83
		f 3 -185 187 188
		mu 0 3 82 81 84
		f 3 189 190 -175
		mu 0 3 78 83 76
		f 3 -190 191 -187
		mu 0 3 83 78 81
		f 3 192 -192 -184
		mu 0 3 80 81 78
		f 3 -193 193 194
		mu 0 3 81 80 85
		f 3 195 -195 196
		mu 0 3 86 81 85
		f 3 -196 197 -188
		mu 0 3 81 86 84
		f 3 198 199 200
		mu 0 3 87 88 89
		f 3 -199 201 202
		mu 0 3 88 87 90
		f 3 203 204 -189
		mu 0 3 84 87 82
		f 3 -204 205 -202
		mu 0 3 87 84 90
		f 3 206 -206 -198
		mu 0 3 86 90 84
		f 3 -207 207 208
		mu 0 3 90 86 91
		f 3 209 210 -203
		mu 0 3 90 92 88
		f 3 -210 -209 211
		mu 0 3 92 90 91
		f 3 212 213 214
		mu 0 3 93 94 95
		f 3 -213 215 216
		mu 0 3 94 93 96
		f 3 217 -216 218
		mu 0 3 89 96 93
		f 3 -218 -200 219
		mu 0 3 96 89 88
		f 3 220 -220 -211
		mu 0 3 92 96 88
		f 3 -221 221 222
		mu 0 3 96 92 97
		f 3 223 224 -217
		mu 0 3 96 98 94
		f 3 -224 -223 225
		mu 0 3 98 96 97
		f 3 226 227 228
		mu 0 3 99 100 101
		f 3 -227 229 230
		mu 0 3 100 99 102
		f 3 231 232 -214
		mu 0 3 94 99 95
		f 3 -232 233 -230
		mu 0 3 99 94 102
		f 3 234 235 -234
		mu 0 3 94 103 102
		f 3 -235 -225 236
		mu 0 3 103 94 98
		f 3 237 238 -231
		mu 0 3 102 104 100
		f 3 -238 -236 239
		mu 0 3 104 102 103
		f 3 240 241 242
		mu 0 3 105 106 107
		f 3 -241 243 244
		mu 0 3 106 105 108
		f 3 245 -244 246
		mu 0 3 109 108 105
		f 3 -246 -228 247
		mu 0 3 108 109 110
		f 3 -239 248 -248
		mu 0 3 110 111 108
		f 3 -249 249 250
		mu 0 3 108 111 112
		f 3 251 252 -245
		mu 0 3 108 113 106
		f 3 -252 -251 253
		mu 0 3 113 108 112
		f 3 254 255 256
		mu 0 3 114 115 116
		f 3 -255 257 258
		mu 0 3 115 114 117
		f 3 259 -258 260
		mu 0 3 107 117 114
		f 3 -260 -242 261
		mu 0 3 117 107 106
		f 3 -253 262 -262
		mu 0 3 106 113 117
		f 3 -263 263 264
		mu 0 3 117 113 118
		f 3 265 266 -259
		mu 0 3 117 119 115
		f 3 -266 -265 267
		mu 0 3 119 117 118
		f 3 -9 268 269
		mu 0 3 4 5 120
		f 3 270 271 -269
		mu 0 3 5 121 120
		f 3 -256 272 273
		mu 0 3 116 115 121
		f 3 -273 274 -272
		mu 0 3 121 115 120
		f 3 -267 275 -275
		mu 0 3 115 119 120
		f 3 -276 276 277
		mu 0 3 120 119 122
		f 3 -278 278 -270
		mu 0 3 120 122 4
		f 3 -10 -279 279
		mu 0 3 6 4 122
		f 3 280 281 282
		mu 0 3 123 124 125
		f 3 283 284 -282
		mu 0 3 124 126 125
		f 3 285 -285 286
		mu 0 3 127 125 126
		f 3 -286 287 288
		mu 0 3 125 127 128
		f 3 289 290 -8
		mu 0 3 1 125 5
		f 3 -289 291 -291
		mu 0 3 125 128 5
		f 3 292 293 -5
		mu 0 3 3 123 1
		f 3 -283 -290 -294
		mu 0 3 123 125 1
		f 3 294 295 296
		mu 0 3 129 130 131
		f 3 297 298 -296
		mu 0 3 130 132 131
		f 3 -299 299 300
		mu 0 3 131 132 123
		f 3 301 -281 -300
		mu 0 3 132 124 123
		f 3 302 -293 -24
		mu 0 3 9 123 3
		f 3 -303 303 -301
		mu 0 3 123 9 131
		f 3 304 305 -297
		mu 0 3 131 11 129
		f 3 -305 -304 -19
		mu 0 3 11 131 9
		f 3 306 307 308
		mu 0 3 133 134 135
		f 3 309 310 -308
		mu 0 3 134 136 135
		f 3 -311 311 312
		mu 0 3 135 136 129
		f 3 313 -295 -312
		mu 0 3 136 130 129
		f 3 314 -306 -37
		mu 0 3 15 129 11
		f 3 -315 315 -313
		mu 0 3 129 15 135
		f 3 316 317 -309
		mu 0 3 135 17 133
		f 3 -317 -316 -33
		mu 0 3 17 135 15
		f 3 318 319 320
		mu 0 3 137 138 139
		f 3 321 322 -320
		mu 0 3 138 140 139
		f 3 -323 323 324
		mu 0 3 139 140 133
		f 3 325 -307 -324
		mu 0 3 140 134 133
		f 3 326 327 -325
		mu 0 3 133 21 139
		f 3 -327 -318 -51
		mu 0 3 21 133 17
		f 3 328 329 -321
		mu 0 3 139 23 137
		f 3 -329 -328 -47
		mu 0 3 23 139 21
		f 3 330 331 332
		mu 0 3 141 142 143
		f 3 333 -332 334
		mu 0 3 144 143 142
		f 3 335 -331 336
		mu 0 3 138 142 141
		f 3 -336 -319 337
		mu 0 3 142 138 137
		f 3 338 339 -338
		mu 0 3 137 27 142
		f 3 -339 -330 -65
		mu 0 3 27 137 23
		f 3 340 341 -335
		mu 0 3 142 29 144
		f 3 -341 -340 -61
		mu 0 3 29 142 27
		f 3 342 343 344
		mu 0 3 145 146 147
		f 3 345 -344 346
		mu 0 3 148 147 146
		f 3 -334 347 348
		mu 0 3 143 144 145
		f 3 -343 -348 349
		mu 0 3 146 145 144
		f 3 350 -342 -80
		mu 0 3 34 144 29
		f 3 -351 351 -350
		mu 0 3 144 34 146
		f 3 352 353 -77
		mu 0 3 36 148 34
		f 3 -347 -352 -354
		mu 0 3 148 146 34
		f 3 354 355 356
		mu 0 3 149 150 151
		f 3 357 358 -356
		mu 0 3 150 152 151
		f 3 -359 359 360
		mu 0 3 151 152 148
		f 3 361 -346 -360
		mu 0 3 152 147 148
		f 3 362 363 -94
		mu 0 3 40 151 36
		f 3 -361 -353 -364
		mu 0 3 151 148 36
		f 3 364 365 -91
		mu 0 3 42 149 40
		f 3 -357 -363 -366
		mu 0 3 149 151 40
		f 3 366 367 368
		mu 0 3 153 154 155
		f 3 -368 369 370
		mu 0 3 155 154 156
		f 3 -371 371 372
		mu 0 3 155 156 149
		f 3 373 -355 -372
		mu 0 3 156 150 149
		f 3 374 375 -108
		mu 0 3 46 155 42
		f 3 -373 -365 -376
		mu 0 3 155 149 42
		f 3 376 377 -105
		mu 0 3 48 153 46
		f 3 -369 -375 -378
		mu 0 3 153 155 46
		f 3 378 379 380
		mu 0 3 157 158 159
		f 3 -379 381 382
		mu 0 3 158 157 160
		f 3 383 384 -367
		mu 0 3 153 160 154
		f 3 -384 385 -383
		mu 0 3 160 153 158
		f 3 386 387 -122
		mu 0 3 51 158 48
		f 3 -388 -386 -377
		mu 0 3 48 158 153
		f 3 -387 388 -380
		mu 0 3 158 51 159
		f 3 -389 -117 389
		mu 0 3 159 51 53
		f 3 390 391 392
		mu 0 3 161 162 163
		f 3 -392 393 394
		mu 0 3 163 162 164
		f 3 395 396 -381
		mu 0 3 159 161 157
		f 3 -396 397 -391
		mu 0 3 161 159 162
		f 3 -390 398 -398
		mu 0 3 159 53 162
		f 3 -399 -135 399
		mu 0 3 162 53 57
		f 3 400 -394 -400
		mu 0 3 57 164 162
		f 3 -401 -131 401
		mu 0 3 164 57 59
		f 3 402 403 404
		mu 0 3 165 166 167
		f 3 -403 405 406
		mu 0 3 166 165 168
		f 3 -395 407 408
		mu 0 3 163 164 166
		f 3 -408 409 -404
		mu 0 3 166 164 167
		f 3 -402 410 -410
		mu 0 3 164 59 167
		f 3 -411 -149 411
		mu 0 3 167 59 65
		f 3 -412 412 -405
		mu 0 3 167 65 165
		f 3 -413 -144 413
		mu 0 3 165 65 64
		f 3 414 415 416
		mu 0 3 169 170 171
		f 3 -415 417 418
		mu 0 3 170 169 172
		f 3 419 -406 420
		mu 0 3 171 168 165
		f 3 -420 -416 421
		mu 0 3 168 171 170
		f 3 422 -421 -414
		mu 0 3 64 171 165
		f 3 -423 -163 423
		mu 0 3 171 64 71
		f 3 424 -417 -424
		mu 0 3 71 169 171
		f 3 -425 -158 425
		mu 0 3 169 71 70
		f 3 426 427 428
		mu 0 3 173 174 175
		f 3 -427 429 430
		mu 0 3 174 173 176
		f 3 431 -429 432
		mu 0 3 172 173 175
		f 3 -432 -418 433
		mu 0 3 173 172 169
		f 3 434 -434 -426
		mu 0 3 70 173 169
		f 3 -435 -177 435
		mu 0 3 173 70 77
		f 3 436 -430 -436
		mu 0 3 77 176 173
		f 3 -437 -172 437
		mu 0 3 176 77 76
		f 3 438 439 440
		mu 0 3 177 178 179
		f 3 -439 441 442
		mu 0 3 178 177 180
		f 3 443 444 -431
		mu 0 3 176 177 174
		f 3 -444 445 -442
		mu 0 3 177 176 180
		f 3 446 447 -446
		mu 0 3 176 83 180
		f 3 -447 -438 -191
		mu 0 3 83 176 76
		f 3 448 449 -443
		mu 0 3 180 82 178
		f 3 -449 -448 -186
		mu 0 3 82 180 83
		f 3 450 451 452
		mu 0 3 181 182 183
		f 3 -452 453 454
		mu 0 3 183 182 184
		f 3 455 -451 456
		mu 0 3 179 182 181
		f 3 -456 -440 457
		mu 0 3 182 179 178
		f 3 458 -450 -205
		mu 0 3 87 178 82
		f 3 -459 459 -458
		mu 0 3 178 87 182
		f 3 460 -454 -460
		mu 0 3 87 184 182
		f 3 -461 -201 461
		mu 0 3 184 87 89
		f 3 462 463 464
		mu 0 3 185 186 187
		f 3 -463 465 466
		mu 0 3 186 185 188
		f 3 467 468 -455
		mu 0 3 184 187 183
		f 3 -468 469 -465
		mu 0 3 187 184 185
		f 3 470 -470 -462
		mu 0 3 89 185 184
		f 3 -471 -219 471
		mu 0 3 185 89 93
		f 3 472 -466 -472
		mu 0 3 93 188 185
		f 3 -473 -215 473
		mu 0 3 188 93 95
		f 3 474 475 476
		mu 0 3 189 190 191
		f 3 -475 477 478
		mu 0 3 190 189 192
		f 3 479 -477 480
		mu 0 3 186 189 191
		f 3 -480 -467 481
		mu 0 3 189 186 188
		f 3 482 -482 -474
		mu 0 3 95 189 188
		f 3 -483 -233 483
		mu 0 3 189 95 99
		f 3 484 -478 -484
		mu 0 3 99 192 189
		f 3 -485 -229 485
		mu 0 3 192 99 101
		f 3 486 487 488
		mu 0 3 193 194 195
		f 3 -488 489 490
		mu 0 3 195 194 196
		f 3 -479 491 492
		mu 0 3 197 198 193
		f 3 -492 493 -487
		mu 0 3 193 198 194
		f 3 494 495 -494
		mu 0 3 198 105 194
		f 3 -495 -486 -247
		mu 0 3 105 198 109
		f 3 496 497 -490
		mu 0 3 194 107 196
		f 3 -497 -496 -243
		mu 0 3 107 194 105
		f 3 498 499 500
		mu 0 3 199 200 201
		f 3 -499 501 502
		mu 0 3 200 199 202
		f 3 503 -502 504
		mu 0 3 195 202 199
		f 3 -504 -491 505
		mu 0 3 202 195 196
		f 3 506 507 -506
		mu 0 3 196 114 202
		f 3 -507 -498 -261
		mu 0 3 114 196 107
		f 3 508 509 -503
		mu 0 3 202 116 200
		f 3 -509 -508 -257
		mu 0 3 116 202 114
		f 3 510 -288 511
		mu 0 3 203 128 127
		f 3 -511 512 513
		mu 0 3 128 203 204
		f 3 514 -513 515
		mu 0 3 201 204 203
		f 3 -515 -500 516
		mu 0 3 204 201 200
		f 3 517 518 -517
		mu 0 3 200 121 204
		f 3 -518 -510 -274
		mu 0 3 121 200 116
		f 3 519 -292 -514
		mu 0 3 204 5 128
		f 3 -520 -519 -271
		mu 0 3 5 204 121
		f 3 520 521 522
		mu 0 3 205 206 207
		f 3 -522 523 524
		mu 0 3 207 206 208
		f 3 525 526 527
		mu 0 3 209 205 210
		f 3 -526 528 -521
		mu 0 3 205 209 206
		f 3 529 530 -529
		mu 0 3 209 126 206
		f 3 -530 531 -287
		mu 0 3 126 209 127
		f 3 -531 532 -524
		mu 0 3 206 126 208
		f 3 -533 -284 533
		mu 0 3 208 126 124
		f 3 534 535 -512
		mu 0 3 127 211 203
		f 3 -535 -532 536
		mu 0 3 211 127 209
		f 3 537 -537 538
		mu 0 3 212 211 209
		f 3 -528 539 -539
		mu 0 3 209 210 212
		f 3 540 541 -538
		mu 0 3 212 213 211
		f 3 -542 542 543
		mu 0 3 211 213 214
		f 3 544 -516 545
		mu 0 3 214 201 203
		f 3 -546 -536 -544
		mu 0 3 214 203 211
		f 3 546 -543 547
		mu 0 3 215 214 213
		f 3 -547 548 549
		mu 0 3 214 215 216
		f 3 550 551 552
		mu 0 3 215 217 218
		f 3 -553 553 -549
		mu 0 3 215 218 216
		f 3 554 555 -554
		mu 0 3 218 199 216
		f 3 -555 556 -505
		mu 0 3 199 218 195
		f 3 557 -545 -550
		mu 0 3 216 201 214
		f 3 -558 -556 -501
		mu 0 3 201 216 199
		f 3 558 559 560
		mu 0 3 217 219 220
		f 3 -561 561 -552
		mu 0 3 217 220 218
		f 3 562 563 564
		mu 0 3 221 222 219
		f 3 -564 565 -560
		mu 0 3 219 222 220
		f 3 -566 566 567
		mu 0 3 220 222 197
		f 3 -568 -493 568
		mu 0 3 220 197 193
		f 3 -562 -569 569
		mu 0 3 218 220 193
		f 3 -570 -489 -557
		mu 0 3 218 193 195
		f 3 570 -563 571
		mu 0 3 223 224 225
		f 3 -571 572 573
		mu 0 3 224 223 226
		f 3 574 -573 575
		mu 0 3 227 226 223
		f 3 -575 576 577
		mu 0 3 226 227 228
		f 3 578 579 -578
		mu 0 3 228 191 226
		f 3 -579 580 -481
		mu 0 3 191 228 186
		f 3 581 -567 -574
		mu 0 3 226 190 224
		f 3 -582 -580 -476
		mu 0 3 190 226 191
		f 3 582 -577 583
		mu 0 3 229 228 227
		f 3 -583 584 585
		mu 0 3 228 229 230
		f 3 586 587 588
		mu 0 3 231 229 232
		f 3 -587 589 -585
		mu 0 3 229 231 230
		f 3 590 591 -469
		mu 0 3 187 230 183
		f 3 -590 592 -592
		mu 0 3 230 231 183
		f 3 593 -586 -591
		mu 0 3 187 228 230
		f 3 -594 -464 -581
		mu 0 3 228 187 186
		f 3 594 595 596
		mu 0 3 233 232 234
		f 3 -595 597 -589
		mu 0 3 232 233 231
		f 3 598 599 600
		mu 0 3 235 236 234
		f 3 -600 601 -597
		mu 0 3 234 236 233
		f 3 602 603 -602
		mu 0 3 236 179 233
		f 3 -604 -457 604
		mu 0 3 233 179 181
		f 3 -605 605 -598
		mu 0 3 233 181 231
		f 3 -606 -453 -593
		mu 0 3 231 181 183
		f 3 606 607 608
		mu 0 3 237 238 235
		f 3 -608 609 -599
		mu 0 3 235 238 236
		f 3 610 -607 611
		mu 0 3 239 238 237
		f 3 -611 612 613
		mu 0 3 238 239 240
		f 3 614 615 -614
		mu 0 3 240 177 238
		f 3 -615 616 -445
		mu 0 3 177 240 174
		f 3 -616 617 -610
		mu 0 3 238 177 236
		f 3 -618 -441 -603
		mu 0 3 236 177 179
		f 3 618 -613 619
		mu 0 3 241 240 239
		f 3 -619 620 621
		mu 0 3 240 241 242
		f 3 622 623 624
		mu 0 3 242 243 244
		f 3 -623 -621 625
		mu 0 3 243 242 241
		f 3 626 627 -625
		mu 0 3 244 175 242
		f 3 -627 628 -433
		mu 0 3 175 244 172
		f 3 629 -617 -622
		mu 0 3 242 174 240
		f 3 -630 -628 -428
		mu 0 3 174 242 175
		f 3 630 631 632
		mu 0 3 244 245 246
		f 3 -631 -624 633
		mu 0 3 245 244 243
		f 3 634 635 636
		mu 0 3 246 247 248
		f 3 -635 -632 637
		mu 0 3 247 246 245
		f 3 638 639 -422
		mu 0 3 170 248 168
		f 3 -639 640 -637
		mu 0 3 248 170 246
		f 3 641 -629 -633
		mu 0 3 246 172 244
		f 3 -642 -641 -419
		mu 0 3 172 246 170
		f 3 642 643 644
		mu 0 3 249 247 250
		f 3 -643 645 -636
		mu 0 3 247 249 248
		f 3 646 647 648
		mu 0 3 251 252 250
		f 3 -648 649 -645
		mu 0 3 250 252 249
		f 3 650 651 -650
		mu 0 3 252 163 249
		f 3 -652 -409 652
		mu 0 3 249 163 166
		f 3 653 -646 -653
		mu 0 3 166 248 249
		f 3 -654 -407 -640
		mu 0 3 248 166 168
		f 3 654 655 656
		mu 0 3 253 251 254
		f 3 -655 657 -647
		mu 0 3 251 253 252
		f 3 658 659 660
		mu 0 3 255 254 256
		f 3 -659 661 -657
		mu 0 3 254 255 253
		f 3 662 -662 663
		mu 0 3 157 253 255
		f 3 -663 -397 664
		mu 0 3 253 157 161
		f 3 -665 665 -658
		mu 0 3 253 161 252
		f 3 -666 -393 -651
		mu 0 3 252 161 163
		f 3 666 667 668
		mu 0 3 257 256 258
		f 3 -667 669 -661
		mu 0 3 256 257 255
		f 3 670 671 672
		mu 0 3 259 258 260
		f 3 673 -669 -671
		mu 0 3 259 257 258
		f 3 674 -674 675
		mu 0 3 154 257 259
		f 3 -675 -385 676
		mu 0 3 257 154 160
		f 3 677 -670 -677
		mu 0 3 160 255 257
		f 3 -678 -382 -664
		mu 0 3 255 160 157
		f 3 -673 678 679
		mu 0 3 259 260 261
		f 3 -679 680 681
		mu 0 3 261 260 262
		f 3 -682 682 683
		mu 0 3 261 262 263
		f 3 -683 684 685
		mu 0 3 263 262 264
		f 3 -374 686 687
		mu 0 3 150 156 261
		f 3 -688 -684 688
		mu 0 3 150 261 263
		f 3 -676 689 -370
		mu 0 3 154 259 156
		f 3 -690 -680 -687
		mu 0 3 156 259 261
		f 3 690 691 692
		mu 0 3 263 265 266
		f 3 -691 -686 693
		mu 0 3 265 263 264
		f 3 694 695 696
		mu 0 3 266 267 268
		f 3 -695 -692 697
		mu 0 3 267 266 265
		f 3 698 699 -362
		mu 0 3 152 268 147
		f 3 -699 700 -697
		mu 0 3 268 152 266
		f 3 701 -701 -358
		mu 0 3 150 266 152
		f 3 -702 -689 -693
		mu 0 3 266 150 263
		f 3 702 703 704
		mu 0 3 268 269 270
		f 3 -703 -696 705
		mu 0 3 269 268 267
		f 3 706 707 708
		mu 0 3 270 271 272
		f 3 -707 -704 709
		mu 0 3 271 270 269
		f 3 710 711 -349
		mu 0 3 145 272 143
		f 3 -711 712 -709
		mu 0 3 272 145 270
		f 3 713 -713 -345
		mu 0 3 147 270 145
		f 3 -714 -700 -705
		mu 0 3 270 147 268
		f 3 714 715 716
		mu 0 3 272 273 274
		f 3 -715 -708 717
		mu 0 3 273 272 271
		f 3 718 -716 719
		mu 0 3 275 274 273
		f 3 -719 720 721
		mu 0 3 274 275 276
		f 3 722 723 -722
		mu 0 3 276 141 274
		f 3 -723 724 -337
		mu 0 3 141 276 138
		f 3 725 -724 -333
		mu 0 3 143 274 141
		f 3 -726 -712 -717
		mu 0 3 274 143 272
		f 3 726 -721 727
		mu 0 3 277 276 275
		f 3 -727 728 729
		mu 0 3 276 277 278
		f 3 730 -729 731
		mu 0 3 279 278 277
		f 3 -731 732 733
		mu 0 3 278 279 280
		f 3 734 735 -326
		mu 0 3 140 278 134
		f 3 -734 736 -736
		mu 0 3 278 280 134
		f 3 737 -725 -730
		mu 0 3 278 138 276
		f 3 -738 -735 -322
		mu 0 3 138 278 140
		f 3 738 -733 739
		mu 0 3 281 280 279
		f 3 740 741 -740
		mu 0 3 279 282 281
		f 3 -742 742 743
		mu 0 3 281 282 283
		f 3 744 745 -743
		mu 0 3 282 284 283
		f 3 746 747 -744
		mu 0 3 283 130 281
		f 3 748 -748 -314
		mu 0 3 136 281 130
		f 3 -737 749 -310
		mu 0 3 134 280 136
		f 3 -739 -749 -750
		mu 0 3 280 281 136
		f 3 -746 750 751
		mu 0 3 283 284 285
		f 3 752 753 -751
		mu 0 3 284 286 285
		f 3 -754 754 755
		mu 0 3 285 286 208
		f 3 756 -525 -755
		mu 0 3 286 207 208
		f 3 -534 757 -756
		mu 0 3 208 124 285
		f 3 758 -758 -302
		mu 0 3 132 285 124
		f 3 -747 759 -298
		mu 0 3 130 283 132
		f 3 -752 -759 -760
		mu 0 3 283 285 132
		f 3 760 761 762
		mu 0 3 287 205 288
		f 3 -761 763 -527
		mu 0 3 205 287 210
		f 3 764 765 -540
		mu 0 3 210 289 212
		f 3 -765 -764 766
		mu 0 3 289 210 287
		f 3 767 -766 768
		mu 0 3 290 212 289
		f 3 -768 769 -541
		mu 0 3 212 290 213
		f 3 770 771 -548
		mu 0 3 213 291 215
		f 3 -771 -770 772
		mu 0 3 291 213 290
		f 3 773 774 -551
		mu 0 3 215 292 217
		f 3 -774 -772 775
		mu 0 3 292 215 291
		f 3 776 -559 -775
		mu 0 3 292 219 217
		f 3 777 778 -777
		mu 0 3 292 293 219
		f 3 779 780 781
		mu 0 3 293 294 221
		f 3 -782 -565 -779
		mu 0 3 293 221 219
		f 3 782 -781 783
		mu 0 3 295 225 296
		f 3 -783 784 -572
		mu 0 3 225 295 223
		f 3 785 -785 786
		mu 0 3 297 223 295
		f 3 -786 787 -576
		mu 0 3 223 297 227
		f 3 788 789 790
		mu 0 3 297 298 229
		f 3 -584 -788 -791
		mu 0 3 229 227 297;
	setAttr ".fc[500:557]"
		f 3 791 -588 -790
		mu 0 3 298 232 229
		f 3 -792 792 793
		mu 0 3 232 298 299
		f 3 794 795 796
		mu 0 3 300 234 299
		f 3 -596 -794 -796
		mu 0 3 234 232 299
		f 3 797 -601 -795
		mu 0 3 300 235 234
		f 3 798 799 -798
		mu 0 3 300 301 235
		f 3 800 801 802
		mu 0 3 301 302 237
		f 3 -803 -609 -800
		mu 0 3 301 237 235
		f 3 803 804 805
		mu 0 3 302 303 239
		f 3 -806 -612 -802
		mu 0 3 302 239 237
		f 3 806 -805 807
		mu 0 3 304 239 303
		f 3 -807 808 -620
		mu 0 3 239 304 241
		f 3 809 810 -626
		mu 0 3 241 305 243
		f 3 -810 -809 811
		mu 0 3 305 241 304
		f 3 812 813 -634
		mu 0 3 243 306 245
		f 3 -813 -811 814
		mu 0 3 306 243 305
		f 3 815 816 -638
		mu 0 3 245 307 247
		f 3 -816 -814 817
		mu 0 3 307 245 306
		f 3 818 -817 819
		mu 0 3 308 247 307
		f 3 -819 820 -644
		mu 0 3 247 308 250
		f 3 821 822 823
		mu 0 3 308 309 251
		f 3 -649 -821 -824
		mu 0 3 251 250 308
		f 3 824 825 826
		mu 0 3 309 310 254
		f 3 -656 -823 -827
		mu 0 3 254 251 309
		f 3 827 828 829
		mu 0 3 311 256 310
		f 3 -660 -826 -829
		mu 0 3 256 254 310
		f 3 830 831 832
		mu 0 3 312 258 311
		f 3 -668 -828 -832
		mu 0 3 258 256 311
		f 3 833 834 835
		mu 0 3 313 260 312
		f 3 -672 -831 -835
		mu 0 3 260 258 312
		f 3 -834 836 -681
		mu 0 3 260 313 262
		f 3 -837 837 838
		mu 0 3 262 313 314
		f 3 -839 839 -685
		mu 0 3 262 314 264
		f 3 -840 840 841
		mu 0 3 264 314 315
		f 3 842 843 -694
		mu 0 3 264 316 265
		f 3 -843 -842 844
		mu 0 3 316 264 315
		f 3 845 846 -698
		mu 0 3 265 317 267
		f 3 -846 -844 847
		mu 0 3 317 265 316
		f 3 848 849 -706
		mu 0 3 267 318 269
		f 3 -849 -847 850
		mu 0 3 318 267 317
		f 3 851 852 -710
		mu 0 3 269 319 271
		f 3 -852 -850 853
		mu 0 3 319 269 318
		f 3 854 -853 855
		mu 0 3 320 271 319
		f 3 -855 856 -718
		mu 0 3 271 320 273
		f 3 857 -857 858
		mu 0 3 321 273 320
		f 3 -858 859 -720
		mu 0 3 273 321 275
		f 3 860 -860 861
		mu 0 3 322 275 321
		f 3 -861 862 -728
		mu 0 3 275 322 277
		f 3 863 -863 864
		mu 0 3 323 277 322
		f 3 -864 865 -732
		mu 0 3 277 323 279
		f 3 -866 866 -741
		mu 0 3 279 323 282
		f 3 -867 867 868
		mu 0 3 282 323 324
		f 3 869 -745 -869
		mu 0 3 324 284 282
		f 3 -870 870 871
		mu 0 3 284 324 325
		f 3 872 -753 -872
		mu 0 3 325 286 284
		f 3 -873 873 874
		mu 0 3 286 325 326
		f 3 875 876 877
		mu 0 3 326 327 207
		f 3 -878 -757 -875
		mu 0 3 326 207 286;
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
createNode skinCluster -n "Chainmail_skinCluster";
	rename -uid "665DACF2-4D08-69A3-A6F0-F7A07B5D1C3A";
	setAttr -s 320 ".wl";
	setAttr ".wl[0:202].w"
		3 1 0.062607764264825519 2 0.24275578196710673 5 0.69463645376806771
		3 1 0.1578088104724884 2 0.37096208333969116 5 0.47122910618782043
		3 1 0.33075455323986042 2 0.48119325162758309 5 0.1880521951325565
		3 1 0.5642633606273938 2 0.42014191806739326 5 0.015594721305213013
		2 1 0.87464714050292969 2 0.12535285949707031
		3 1 0.58339817201194422 2 0.39995423555305953 6 0.016647592434996254
		3 1 0.35355153679847717 2 0.44504463672637939 6 0.20140382647514343
		3 1 0.16688792158830282 2 0.35666438405715845 6 0.47644769435453871
		3 1 0.05947966962277397 2 0.29156938629700818 6 0.64895094408021781
		3 1 0.07075608574417297 2 0.24879835731385913 6 0.68044555694196784
		3 1 0.16658274643216939 2 0.052399481992429324 6 0.78101777157540131
		2 1 0.56784923576859347 6 0.43215076423140658
		3 0 0.092652780381703895 1 0.85774014143578337 6 0.049607078182512719
		2 0 0.25255206979966371 1 0.74744793020033629
		2 0 0.31308460235595703 1 0.68691539764404297
		2 0 0.25239948190449124 1 0.74760051809550876
		3 0 0.092988478582051962 1 0.85708399861897522 5 0.0499275227989728
		2 1 0.56531624301325556 5 0.4346837569867445
		3 1 0.1459067602015528 2 0.046280614686901755 5 0.80781262511154539
		3 1 0.065918975069515218 2 0.23463797744093817 5 0.69944304748954655
		1 4 1
		1 4 1
		1 4 1
		1 4 1
		1 4 1
		1 4 1
		1 4 1
		1 4 1
		1 4 1
		1 4 1
		1 4 1
		1 4 1
		1 4 1
		1 4 1
		1 4 1
		1 4 1
		1 4 1
		1 4 1
		1 4 1
		1 4 1
		2 3 0.31102464529945389 4 0.68897535470054616
		3 2 0.0065003434566384037 3 0.3827878313417904 4 0.61071182520157119
		3 2 0.0127412838814592 3 0.23939879929773769 4 0.74785991682080311
		3 2 0.040527963054060111 3 0.18805219653365454 4 0.77141984041228528
		3 2 0.088792250883463777 3 0.20355534856848939 4 0.70765240054804679
		3 2 0.13749904725702036 3 0.22250705625851369 4 0.63999389648446592
		3 2 0.1396353116577165 3 0.22304112051488639 4 0.63732356782739708
		3 2 0.12973220839697433 3 0.22040132016541542 4 0.64986647143761023
		3 2 0.083314264192750995 3 0.20035095960686267 4 0.71633477620038633
		3 2 0.045517659660034036 3 0.1981841728497109 4 0.75629816749025502
		3 2 0.0063782710057984672 3 0.21805141368670422 4 0.77557031530749732
		2 3 0.30490577220916748 4 0.69509422779083252
		2 3 0.30397498607635498 4 0.69602501392364502
		3 2 0.0015259021992621155 3 0.3621423566108537 4 0.63633174118988423
		3 2 0.0070191501558282896 3 0.4071106959995246 4 0.58587015384464713
		3 2 0.020492866329955065 3 0.45610743081409588 4 0.52339970285594906
		3 2 0.032654308025943546 3 0.48142212988005673 4 0.48592356209399967
		3 2 0.022400245404247125 3 0.46082246990237341 4 0.51677728469337947
		3 2 0.0081788356890221924 3 0.41324484117378568 4 0.57857632313719209
		2 3 0.34258029885829383 4 0.65741970114170611
		4 2 0.32506293603324599 3 0.49983979109406101 4 0.15767146911293869 
		5 0.017425803759754138
		4 2 0.56807811337884029 3 0.32205692653485224 4 0.057724879482199537 
		5 0.052140080604107991
		4 1 0.13124284637133951 2 0.66601052381137471 3 0.10241856062481405 
		5 0.1003280691924717
		3 1 0.36171510815620422 2 0.47396048903465271 5 0.16432440280914307
		3 1 0.68702220404876613 2 0.22256809307211567 5 0.090409702879118148
		2 1 0.88091859576348674 2 0.11908140423651326
		2 1 0.96360723369555112 2 0.036392766304448876
		2 1 0.87634088567661239 2 0.12365911432338761
		3 1 0.69573510211508793 2 0.22685587575179245 6 0.077409022133119565
		3 1 0.36176089530470656 2 0.52127869490619583 6 0.11696040978909759
		4 1 0.0938734987257384 2 0.62763409403784365 3 0.15495536875079494 
		4 0.12353703848562303
		4 2 0.47173266548515858 3 0.39415579153249136 4 0.10084687693014271 
		6 0.033264666052207362
		4 2 0.32004271939263579 3 0.51026169853865455 4 0.16276798634535861 
		6 0.0069275957233510387
		4 1 0.014618143330379252 2 0.49010452262979354 3 0.4215457408015002 
		4 0.073731593238326953
		4 1 0.035278860446737281 2 0.68430608447240104 3 0.2708323893408921 
		4 0.0095826657399696626
		3 1 0.083833067984632637 2 0.81995879992873366 3 0.096208132086633646
		3 1 0.16726939255543505 2 0.8117341934760347 3 0.020996413968530192
		3 1 0.065842681614200496 2 0.80976576819666879 3 0.12439155018913076
		4 1 0.028442817815418426 2 0.6581826442954507 3 0.29730678656851678 
		4 0.016067751320614061
		4 1 0.011627375159065589 2 0.42545205394313862 3 0.4593118135438411 
		4 0.10360875735395472
		4 1 0.028747998392194496 2 0.53884184761972609 3 0.16974136359796943 
		4 0.26266879039010993
		4 1 0.19299610802171763 2 0.66233310863003891 4 0.052429998398311486 
		6 0.092240784949932
		3 2 0.2695963978767395 3 0.35976195335388184 4 0.37064164876937866
		4 1 0.052674145683813373 2 0.54854656491905218 3 0.27902648476570441 
		4 0.11975280463143001
		3 2 0.18596169352531433 3 0.5230792760848999 4 0.29095903038978577
		4 2 0.369878680202884 3 0.48183414429767829 4 0.13180743182414664 
		6 0.016479743675291061
		3 2 0.12562753072936042 3 0.546425572836018 4 0.32794689643462155
		4 1 0.0068513010596617588 2 0.37543296796482384 3 0.48744946695517311 
		4 0.13026626402034133
		3 2 0.15687800710085023 3 0.54987411871740044 4 0.2932478741817493
		4 1 0.025589380317965968 2 0.59656673447576636 3 0.34470128884650286 
		4 0.033142596359764798
		3 2 0.27890440406047695 3 0.53040360614055981 4 0.19069198979896324
		4 1 0.048538948436473522 2 0.76482795244403279 3 0.18321507827909517 
		6 0.0034180208403985792
		3 2 0.43187609958464057 3 0.46559853055474953 4 0.10252536986060992
		3 1 0.14529641026741419 2 0.8208285600722901 3 0.033875029660295805
		3 2 0.52700083466245173 3 0.41116961070951802 4 0.06182955462803031
		3 1 0.12971694864121786 2 0.82481116670974464 3 0.045471884649037453
		3 2 0.40592050552368164 3 0.47876706719398499 4 0.11531242728233337
		4 1 0.035339896252959087 2 0.74309910641341304 3 0.21904325867729363 
		5 0.0025177386563342064
		3 2 0.25891509652137756 3 0.53615623712539673 4 0.20492866635322571
		4 1 0.019302661814823908 2 0.54535744745948533 3 0.38399328494094476 
		4 0.051346605784746063
		3 1 0.088044551371200347 2 0.30002289116314379 5 0.61193255746565589
		4 1 0.081269547343254089 2 0.58556497097015381 3 0.2073701024055481 
		5 0.12579537928104401
		4 1 0.050202184547532752 2 0.50106049703941857 3 0.17637904382599243 
		5 0.27235827458705619
		3 1 0.23436331748962402 2 0.46698710322380066 5 0.29864957928657532
		4 1 0.15101853996825643 2 0.72478828384319494 3 0.066926067313795509 
		5 0.057267108874753191
		3 1 0.37505149282438321 2 0.54570840976076707 5 0.079240097414849733
		3 1 0.26274511523946553 2 0.73217363017813342 5 0.0050812545824010695
		2 1 0.82552833595169095 2 0.17447166404830908
		2 1 0.43460746304370573 2 0.56539253695629432
		2 1 0.83468376346403717 2 0.16531623653596286
		3 1 0.25120929175998657 2 0.74369419486837218 6 0.0050965133716412052
		3 1 0.40006103217465361 2 0.51444267076754557 6 0.085496297057800805
		4 1 0.15396353487697589 2 0.72248416600760701 3 0.064042113244219767 
		6 0.059510185871197385
		3 1 0.24821850657463074 2 0.43759822845458984 6 0.31418326497077942
		4 1 0.10696574061440511 2 0.61927215860920792 3 0.14341954566345635 
		6 0.13034255511293064
		3 1 0.092912180827376525 2 0.29146256608571758 6 0.61562525308690585
		4 1 0.063065537729834115 2 0.52129394981177035 3 0.17433433624359226 
		6 0.24130617621480321
		3 1 0.05761806752708655 2 0.28584725090633706 6 0.65653468156657635
		4 1 0.085465779480357926 2 0.51084153702464241 3 0.082078276230135347 
		6 0.32161440726486429
		3 1 0.094636456588453904 2 0.1499961934983163 6 0.75536734991322985
		3 1 0.20294499397277832 2 0.35684749484062195 6 0.44020751118659973
		2 1 0.34334325790405273 6 0.65665674209594727
		3 1 0.51427481930205243 2 0.027496756115099687 6 0.4582284245828479
		3 0 0.014801251219544754 1 0.79511711389841611 6 0.19008163488203919
		2 1 0.88545052218175258 6 0.11454947781824742
		3 0 0.1703669720501938 1 0.8235446780042921 6 0.0060883499455140905
		2 0 0.022430762982826872 1 0.97756923701717313
		2 0 0.30385291576385498 1 0.69614708423614502
		2 0 0.036621651724987068 1 0.9633783482750129
		2 0 0.30379188060760498 1 0.69620811939239502
		2 0 0.019790951088849637 1 0.98020904891115035
		3 0 0.17041276046160542 1 0.82337681752230041 5 0.0062104220160941739
		2 1 0.8817425834872934 5 0.11825741651270663
		3 0 0.014938583041859551 1 0.79443045468034434 5 0.19063096227779611
		3 1 0.47740901405753594 2 0.01835660298087826 5 0.50423438296158585
		2 1 0.32196535700662859 5 0.67803464299337135
		3 1 0.19365224819339061 2 0.28880751993678572 5 0.51754023186982367
		3 1 0.085160599427828179 2 0.14110017033070579 5 0.77373923024146607
		4 1 0.085358971775151157 2 0.49504844460744657 3 0.065506981287307614 
		5 0.35408560233009462
		3 1 0.058503091335296631 2 0.268757164478302 5 0.67273974418640137
		2 3 0.30717937073646101 4 0.69282062926353905
		2 3 0.0068513011617541012 4 0.99314869883824586
		1 4 1
		1 4 1
		2 3 0.34865339551408903 4 0.65134660448591097
		1 4 1
		2 3 0.013138017335744203 4 0.98686198266425584
		3 2 0.0053864348382058986 3 0.29321735428289958 4 0.70139621087889448
		1 4 1
		2 3 0.0043488214420004181 4 0.99565117855799956
		3 2 0.027008468436124557 3 0.20740062114261437 4 0.76559091042126104
		1 4 1
		1 4 1
		3 2 0.058716717013777849 3 0.18840314096951594 4 0.75288014201670617
		1 4 1
		1 4 1
		3 2 0.11964598953987665 3 0.21721216874411575 4 0.66314184171600754
		1 4 1
		2 3 0.0023498894273510022 4 0.99765011057264896
		3 2 0.14406043076425148 3 0.22406346762085755 4 0.63187610161489094
		1 4 1
		2 3 0.0033417258233865385 4 0.99665827417661346
		3 2 0.13823148196245783 3 0.2226901584061933 4 0.63907835963134885
		1 4 1
		2 3 0.002990768332836707 4 0.99700923166716326
		3 2 0.11444265799395269 3 0.21533531798913128 4 0.670222024016916
		1 4 1
		1 4 1
		3 2 0.099351485833119924 3 0.2184786747736035 4 0.68216983939327658
		1 4 1
		1 4 1
		3 2 0.017502097445544037 3 0.18945601617816094 4 0.79304188637629502
		1 4 1
		1 4 1
		3 2 0.001861600729044177 3 0.26967270023565315 4 0.72846569903530267
		1 4 1
		2 3 0.0051117724718195857 4 0.9948882275281804
		2 3 0.29442282633713407 4 0.70557717366286599
		1 4 1
		1 4 1
		2 3 0.33113604784011841 4 0.66886395215988159
		1 4 1
		2 3 0.0063630125015329509 4 0.99363698749846707
		3 2 0.0039673456885224714 3 0.38715189659301946 4 0.60888075771845807
		1 4 1
		2 3 0.0184939357413938 4 0.9815060642586062
		3 2 0.012115663769832211 3 0.43021285253438168 4 0.55767148369578612
		1 4 1
		2 3 0.030701153209069021 4 0.96929884679093092
		3 2 0.028671701782590299 3 0.47418936115487859 4 0.49713893706253115
		1 4 1
		2 3 0.055756463769726997 4 0.94424353623027302
		3 2 0.029983978383422139 3 0.4766765779628242 4 0.49333944365375365
		1 4 1
		2 3 0.034805830697737003 4 0.96519416930226298
		3 2 0.014206149919649072 3 0.43770504935385302 4 0.5480888007264979
		1 4 1
		2 3 0.022735942409216715 4 0.97726405759078327
		3 2 0.0029602502900025617 3 0.37850004980969315 4 0.61853969990030433
		1 4 1
		4 2 0.32634470869728865 3 0.50554664496615442 4 0.15838864932472391 
		5 0.0097199970118328014
		3 2 0.12542915344238281 3 0.54637980461120605 4 0.32819104194641113
		2 2 0.14637979428828377 3 0.54926375897932767;
	setAttr ".wl[202:319].w"
		1 4 0.30435644673238854
		4 2 0.42909895734341508 3 0.44104676781525065 4 0.098237580087220971 
		5 0.031616694754113335
		3 2 0.30516517617054545 3 0.49619287991811156 4 0.19864194391134299
		4 1 0.085847257288586235 2 0.63564508206181103 3 0.20210574266156939 
		5 0.076401917988033322
		4 1 0.0012970168739025773 2 0.39603266516453695 3 0.32460517016193419 
		4 0.27806514779962632
		4 1 0.21791408956050873 2 0.61657130718231201 4 0.036240175366401672 
		5 0.12927442789077759
		4 1 0.047852293369953239 2 0.61438924989684296 3 0.13141070502118327 
		4 0.20634775171202052
		3 1 0.52664988448247485 2 0.32442205660906348 5 0.14892805890846164
		4 1 0.18240634553413554 2 0.74824140226121538 3 0.010269321195205414 
		4 0.059082931009443673
		3 1 0.82194247158083522 2 0.14962996960515071 5 0.028427558814014087
		3 1 0.32704659824332011 2 0.67005418763883418 4 0.0028992141178456892
		2 1 0.9226977962657481 2 0.077302203734251909
		2 1 0.37483787536621094 2 0.62516212463378906
		2 1 0.91985961556016249 2 0.080140384439837467
		3 1 0.32703133945447788 2 0.67006944642767641 4 0.0028992141178456892
		3 1 0.80183107780987972 2 0.18442054350516587 6 0.01374837868495442
		4 1 0.1996795519280469 2 0.74505227214382563 3 0.0061188679635428098 
		4 0.049149307964584679
		3 1 0.53963530867748422 2 0.34587625184470788 6 0.11448843947780787
		1 4 1
		1 4 1
		2 3 0.014129855054539182 4 0.98587014494546077
		1 4 1
		2 3 0.0010986495578887946 4 0.99890135044211126
		2 3 0.0011596856433581308 4 0.99884031435664189
		2 3 0.0035095750566685926 4 0.9964904249433314
		2 3 0.0032959487596149442 4 0.99670405124038508
		2 3 0.0016937513863652936 4 0.99830624861363471
		1 4 1
		1 4 1
		2 3 0.0041199358977193241 4 0.99588006410228069
		1 4 1
		1 4 1
		2 3 0.014282444784616851 4 0.98571755521538318
		2 3 0.020965896078216372 4 0.97903410392178358
		2 3 0.043076217174530029 4 0.95692378282546997
		2 3 0.046173800299023841 4 0.95382619970097615
		2 3 0.025070571664874568 4 0.97492942833512541
		2 3 0.016327153708854836 4 0.98367284629114515
		3 2 0.13495079085084172 3 0.5479972525834218 4 0.31705195656573643
		3 2 0.21742580183071489 3 0.54529641433666898 4 0.23727778383261611
		3 2 0.35831234392989192 3 0.41214618700960559 4 0.22954146906050249
		4 1 0.012680247237082613 2 0.48979934320152785 3 0.22868695514370568 
		4 0.26883345441768386
		4 1 0.09571984481602791 2 0.69188982763804363 3 0.065827422334458097 
		4 0.14656290521147031
		3 1 0.26874190268581472 2 0.71488516723865458 4 0.016372930075530746
		2 1 0.36308842897415161 2 0.63691157102584839
		2 1 0.36121155735219845 2 0.63878844264780155
		3 1 0.27869078672690756 2 0.70798808731877105 4 0.013321125954321358
		4 1 0.10409704867258422 2 0.70429541517074379 3 0.058381018819910035 
		4 0.13322651733676202
		4 1 0.0037232014632896065 2 0.39722285969443627 3 0.26655984793751936 
		4 0.33249409090475474
		3 2 0.22359045183048326 3 0.44744030307889437 4 0.32896924509062236
		3 2 0.13736172225120249 3 0.54830242020342379 4 0.31433585754537369
		3 2 0.16122682152350512 3 0.54998093023924632 4 0.28879224823724853
		3 2 0.21271076481475287 3 0.5460746206928101 4 0.24121461449243703
		3 2 0.35136950016021729 3 0.50377660989761353 4 0.14485388994216919
		3 2 0.50574500875905182 3 0.42412452173604137 4 0.070130469504906812
		3 2 0.48607614636421204 3 0.43572136759757996 4 0.078202486038208008
		3 2 0.33235675096511841 3 0.51155871152877808 4 0.15608453750610352
		3 2 0.18377965140999403 3 0.54937057049958193 4 0.26684977809042398
		4 1 0.066605626544272503 2 0.53342490593455871 3 0.19577324098686516 
		5 0.20419622653430364
		4 1 0.1126421002649948 2 0.66341649497424826 3 0.13676661049177333 
		5 0.087174794268983682
		4 1 0.18493934492411124 2 0.76317997918967095 3 0.02485694805691805 
		5 0.027023727829299713
		2 1 0.38585489988327026 2 0.61414510011672974
		2 1 0.39247729204662762 2 0.60752270795337238
		4 1 0.18608377735254333 2 0.76160829691880716 3 0.02446021121397457 
		6 0.027847714514674882
		4 1 0.11480887979269028 2 0.66747540235519409 3 0.13212786614894867 
		6 0.085587851703166962
		4 1 0.077363237738609314 2 0.55442130565643311 3 0.18425269424915314 
		6 0.18396276235580444
		4 1 0.063065536790084364 2 0.51567864802240326 3 0.15284963066018842 
		6 0.26840618452732401
		4 1 0.12373540827040541 2 0.45758755037756749 3 0.019470513302173763 
		6 0.39920652804985335
		3 1 0.34630349278450012 2 0.1737087070941925 6 0.47998780012130737
		2 1 0.70467688753237989 6 0.29532311246762016
		3 0 0.0072938124683191129 1 0.964888990374696 6 0.027817197156984916
		2 0 0.033630885935520063 1 0.96636911406447989
		2 0 0.032150759813923242 1 0.96784924018607676
		3 0 0.0031738766483627753 1 0.96676584979193958 5 0.030060273559697676
		2 1 0.69376669246653644 5 0.30623330753346362
		3 1 0.30576028508662328 2 0.13699549028290836 5 0.5572442246304683
		4 1 0.12130922350233547 2 0.42821393374086769 3 0.012191958997963943 
		5 0.4382848837588329
		4 1 0.053589686751365662 2 0.49996185302734375 3 0.14566262066364288 
		5 0.30078583955764771
		3 1 0.074555584964653518 2 0.068146796557608164 5 0.85729761847773833
		3 1 0.073105977074890985 2 0.086091400475671889 5 0.84080262244943715
		3 1 0.11960021317303021 2 0.13061723015742577 5 0.74978255666954396
		3 1 0.24959182739257812 2 0.18393224477767944 5 0.56647592782974243
		3 1 0.40523383625200149 2 0.22171359094550597 5 0.37305257280249254
		3 1 0.51158922910690308 2 0.31303882598876953 5 0.17537194490432739
		3 1 0.76162356421956257 2 0.19772639944302439 5 0.040650036337413029
		2 1 0.9789272905773394 2 0.021072709422660579
		2 1 0.99819943546607781 2 0.0018005645339222124
		2 1 0.98193331767469605 2 0.018066682325303906
		3 1 0.77911039238338453 2 0.17970550528890838 6 0.041184102327707098
		3 1 0.53481345571855521 2 0.2825360554078809 6 0.18265048887356386
		3 1 0.42478063702583313 2 0.18925765156745911 6 0.38596171140670776
		3 1 0.26144808141219494 2 0.1606927639142757 6 0.57785915467352933
		3 1 0.1223163223094022 2 0.12002746671417752 6 0.75765621097642022
		3 1 0.072480352892886193 2 0.093965056358726512 6 0.83355459074838734
		3 1 0.069855800199751558 2 0.12687876536968129 6 0.80326543443056719
		3 1 0.069642178195400695 2 0.12944228850720607 6 0.80091553329739318
		3 1 0.073182271566590781 2 0.085221642670519113 6 0.84159608576289013
		3 1 0.078950181603431702 2 0.022446021437644958 6 0.89860379695892334
		2 1 0.12674143532689108 6 0.87325856467310892
		2 1 0.3534294559529586 6 0.6465705440470414
		3 0 0.007324330344997413 1 0.64339666120566441 6 0.34927900844933818
		3 0 0.094087133424441513 1 0.80238040094927854 6 0.10353246562627999
		3 0 0.25038528558977546 1 0.74212253439297216 6 0.0074921800172523595
		2 0 0.37070268392562866 1 0.62929731607437134
		2 0 0.49906158447265625 1 0.50093841552734375
		2 0 0.55777829885482788 1 0.44222170114517212
		2 0 0.56630808115005493 1 0.43369191884994507
		2 0 0.55722896584186055 1 0.4427710341581394
		2 0 0.49837492401525152 1 0.50162507598474848
		2 0 0.37029069662094116 1 0.62970930337905884
		3 0 0.25072097871721155 1 0.74172580518471376 5 0.0075532160980746749
		3 0 0.094377049719945344 1 0.80161745550658492 5 0.10400549477346979
		3 0 0.0074464025035440315 1 0.64260320299520779 5 0.34995039450124815
		2 1 0.35249865055084229 5 0.64750134944915771
		2 1 0.12639047017111674 5 0.87360952982888329
		3 1 0.079606314907803372 2 0.019745174280493633 5 0.90064851081170305
		3 1 0.074341952246860021 2 0.070771343478773951 5 0.85488670427436597
		3 1 0.072190431589173334 2 0.097611960839868755 5 0.83019760757095795;
	setAttr -s 7 ".pm";
	setAttr ".pm[0]" -type "matrix" 0 -7.8457562571503513e-06 -0.99999999996922206 -0
		 0.98641974755132822 -0.16424396987138712 1.2886181543573101e-06 0 -0.16424396987644216 -0.98641974752096839 7.7392089065275019e-06 0
		 -119.65995581271704 23.693152323860112 -0.00018589069810239194 1;
	setAttr ".pm[1]" -type "matrix" -1.8369095133075878e-13 1.5897534116537124e-11 -1 -0
		 0.98439676970875678 -0.17596306370077874 -2.9782035882479106e-12 0 -0.17596306370077869 -0.984396769708757 -1.5617158413075801e-11 0
		 -138.80815577827528 25.345680206388408 4.2901809001282565e-10 1;
	setAttr ".pm[2]" -type "matrix" -6.6158600073637137e-12 1.4456684603152542e-11 -1 -0
		 0.97116051578906692 0.23842661884175731 -2.9782035882479102e-12 -0 0.23842661884175742 -0.97116051578906704 -1.5617158413075794e-11 -0
		 -148.02413413726134 -37.954183218738514 4.2901649057184837e-10 1;
	setAttr ".pm[3]" -type "matrix" -6.1294451675869628e-12 1.7098227304699728e-06 -0.99999999999853828 -0
		 0.97858030038111177 0.20586547963631138 3.5198747834748905e-07 -0 0.20586547963661239 -0.97858030037968147 -1.6732001030229328e-06 -0
		 -154.31633419745555 -32.819682332318422 -5.6114928351548255e-05 1;
	setAttr ".pm[4]" -type "matrix" 2.0731685376878032e-14 -5.2736972103718422e-13 -1 -0
		 0.99999999999999956 -2.7642915900707262e-08 2.0731699180479388e-14 0 -2.7642915845119117e-08 -0.99999999999999922 5.2736971586760892e-13 0
		 -162.57510095546689 0.6631271895736045 -6.9220508941227083e-11 1;
	setAttr ".pm[5]" -type "matrix" 0.98722325285369872 -0.045885930500282487 0.15259334981277803 -0
		 -0.15258975017460899 0.0036018072449419116 0.98828305415312145 0 -0.045897899370362635 -0.99894019258747058 -0.0034459348070639737 -0
		 20.834526686610335 -2.1993972353802893 -144.81073304490477 1;
	setAttr ".pm[6]" -type "matrix" 0.98722325285135626 -0.045885930531461817 0.15259334981855666 -0
		 0.15258975018048893 -0.0036018072452173393 -0.98828305415221207 0 0.04589789940119781 0.99894019258603728 0.0034459348118278778 -0
		 -20.834547706916286 2.1994343628065227 144.81067317362968 1;
	setAttr ".gm" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1;
	setAttr -s 7 ".ma";
	setAttr -s 7 ".dpf[0:6]"  4 4 4 4 4 4 4;
	setAttr -s 7 ".lw";
	setAttr -s 7 ".lw";
	setAttr ".mi" 5;
	setAttr ".ucm" yes;
	setAttr -s 7 ".ifcl";
	setAttr -s 7 ".ifcl";
createNode phong -n "MainHero_Chainmail1";
	rename -uid "BAC0016E-47AB-7AB8-C7C4-2DBAD7BA7425";
	setAttr ".dc" 1;
	setAttr ".c" -type "float3" 0.30000001 0.30000001 0.31 ;
	setAttr ".sc" -type "float3" 0.2 0.2 0.2 ;
	setAttr ".rfl" 0;
createNode shadingEngine -n "MainHero_Chainmail1SG";
	rename -uid "422BBD92-4F39-3FEE-BA83-5098F8EAE798";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo1";
	rename -uid "30571546-4936-1580-5206-868C15CCF258";
createNode dagPose -n "bindPose1";
	rename -uid "65670B1E-4BDA-8EBD-93BC-79849099A4A9";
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
select -ne :defaultRenderingList1;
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
connectAttr "Chainmail_skinCluster.og[0]" "ChainmailShape.i";
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "MainHero_Chainmail1SG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "MainHero_Chainmail1SG.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "ChainmailShapeOrig.w" "Chainmail_skinCluster.ip[0].ig";
connectAttr "ChainmailShapeOrig.o" "Chainmail_skinCluster.orggeom[0]";
connectAttr "spine_04.wm" "Chainmail_skinCluster.ma[0]";
connectAttr "spine_05.wm" "Chainmail_skinCluster.ma[1]";
connectAttr "neck_01.wm" "Chainmail_skinCluster.ma[2]";
connectAttr "neck_02.wm" "Chainmail_skinCluster.ma[3]";
connectAttr "head.wm" "Chainmail_skinCluster.ma[4]";
connectAttr "clavicle_l.wm" "Chainmail_skinCluster.ma[5]";
connectAttr "clavicle_r.wm" "Chainmail_skinCluster.ma[6]";
connectAttr "spine_04.liw" "Chainmail_skinCluster.lw[0]";
connectAttr "spine_05.liw" "Chainmail_skinCluster.lw[1]";
connectAttr "neck_01.liw" "Chainmail_skinCluster.lw[2]";
connectAttr "neck_02.liw" "Chainmail_skinCluster.lw[3]";
connectAttr "head.liw" "Chainmail_skinCluster.lw[4]";
connectAttr "clavicle_l.liw" "Chainmail_skinCluster.lw[5]";
connectAttr "clavicle_r.liw" "Chainmail_skinCluster.lw[6]";
connectAttr "spine_04.obcc" "Chainmail_skinCluster.ifcl[0]";
connectAttr "spine_05.obcc" "Chainmail_skinCluster.ifcl[1]";
connectAttr "neck_01.obcc" "Chainmail_skinCluster.ifcl[2]";
connectAttr "neck_02.obcc" "Chainmail_skinCluster.ifcl[3]";
connectAttr "head.obcc" "Chainmail_skinCluster.ifcl[4]";
connectAttr "clavicle_l.obcc" "Chainmail_skinCluster.ifcl[5]";
connectAttr "clavicle_r.obcc" "Chainmail_skinCluster.ifcl[6]";
connectAttr "bindPose1.msg" "Chainmail_skinCluster.bp";
connectAttr "MainHero_Chainmail1.oc" "MainHero_Chainmail1SG.ss";
connectAttr "ChainmailShape.iog" "MainHero_Chainmail1SG.dsm" -na;
connectAttr "MainHero_Chainmail1SG.msg" "materialInfo1.sg";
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
connectAttr "MainHero_Chainmail1SG.pa" ":renderPartition.st" -na;
connectAttr "MainHero_Chainmail1.msg" ":defaultShaderList1.s" -na;
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
// End of MainHero_Chainmail.ma
