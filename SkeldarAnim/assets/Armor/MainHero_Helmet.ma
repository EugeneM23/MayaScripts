//Maya ASCII 2027 scene
//Name: MainHero_Helmet.ma
//Last modified: Thu, Dec 10, 2026 11:11:09 AM
//Codeset: 1252
requires maya "2027";
currentUnit -l centimeter -a degree -t ntsc;
fileInfo "application" "maya";
fileInfo "product" "Maya 2027";
fileInfo "version" "2027";
fileInfo "cutIdentifier" "202607171511-52c21617ee";
fileInfo "osv" "Windows 11 Home v2009 (Build: 26300)";
fileInfo "UUID" "5F546A03-41C6-EB8B-2582-438D4302F7C4";
createNode transform -s -n "persp";
	rename -uid "10CD3A6C-4C23-6E6A-0980-EDBE857D9CE2";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 28 21 28 ;
	setAttr ".r" -type "double3" -27.938352729602379 44.999999999999972 -5.172681101354183e-14 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "5D580F4C-42FD-D35A-2F2C-D894B8BB72E7";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 44.82186966202994;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "A0242A53-4AD4-2DB9-D2C9-72A7E35FD2D0";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "81FE5D7A-4AED-B88F-F410-3EBB358B3816";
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
	rename -uid "56E2599D-4083-11D8-79FC-5A8672B6078D";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "377321B9-4D5A-0F86-965D-87BA059688CC";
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
	rename -uid "905B3C1F-420C-A880-1FB7-4788011F742B";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "393D95D5-429C-4221-BB1C-65A1961867E0";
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
	rename -uid "8C4C9A68-45A2-0E71-D836-41AE63FEAD22";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".jo" -type "double3" -90 0 0 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 0 -1 0 0 1 0 0 0 0 0 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 2;
createNode joint -n "pelvis" -p "root";
	rename -uid "0D0DD5BB-4CB8-ABEF-F349-AC8B36630923";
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
	rename -uid "4A96D4B9-4980-1EC3-EDC8-7685E4EC58E0";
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
	rename -uid "D5E246C1-496F-429B-7CFC-DDA26E26404A";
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
	rename -uid "5A7D0FD3-474E-579B-8CA4-7C9AF0DC68EE";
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
	rename -uid "023505B5-4564-ABF3-E15A-FC8195B3E742";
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
	rename -uid "C040C243-4679-6CFC-C56B-AC84A91CDD4C";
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
	rename -uid "77F58B62-485F-0991-47D3-D29BB9E79B37";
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
	rename -uid "B37839A4-4AB5-42C0-6F7F-14977AA1195F";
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
	rename -uid "3BF92F72-4686-BCF0-B5F1-DA8F718F76C5";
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
createNode joint -n "clavicle_l" -p "spine_05";
	rename -uid "ABABFD2C-4E02-B549-9292-019D2DBBE143";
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
	rename -uid "8C223C7D-40F3-F7A8-15C2-DDB91DCA7002";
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
	rename -uid "AC40A82F-44A0-DC98-D14A-89B1EE4EAD1D";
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
	rename -uid "D45B5D9C-49B8-BD64-903C-8E8BB46E4FFE";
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
	rename -uid "99126F95-4CD2-BB42-6D71-B686158E5915";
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
	rename -uid "C920DF36-433C-351D-97DD-4DA6A134BB87";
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
	rename -uid "DE2E2698-41FC-3948-0D5D-8CB27FE90358";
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
	rename -uid "6976A468-4C9F-BED4-4EAA-AE85A0CF315D";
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
	rename -uid "1EF570A5-4E67-4D96-4155-A5948A72ABE5";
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
	rename -uid "BE1BDD73-465C-B814-53E4-FCB60C165A52";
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
	rename -uid "DA6BFF73-48F5-5F42-7BD8-E181A9ADEF45";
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
	rename -uid "8191BA9A-4CDA-9B04-0E9D-1BB9CA1FDF29";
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
	rename -uid "AA69CAE9-4DF7-1058-3371-AEB85D92A093";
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
	rename -uid "A94B224D-4FF9-A17D-5680-5DA66F43F781";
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
	rename -uid "0941C7A8-43D8-186A-F94E-1B80F8A79895";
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
	rename -uid "E00335A2-4831-1B46-4EED-5B8C99C584D5";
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
	rename -uid "2ED2A435-423D-771B-0919-BD9007B57E34";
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
	rename -uid "E7BAC7EF-4E64-32C0-8B2E-46B08FFC90FD";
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
	rename -uid "20EAB6CC-4B8B-3B41-16E1-3497343254EC";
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
	rename -uid "607AA2DD-4CFC-5823-1C89-8CB59365BE89";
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
	rename -uid "82E27046-490E-AC62-BCCB-6A8C2C08DE52";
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
	rename -uid "F711A781-49F1-7E44-1CD5-96A6E4FE72B4";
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
	rename -uid "734F01BD-45D2-6F7A-B0DD-39A8F2616CA8";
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
	rename -uid "7EDF35A5-4439-E4A0-5458-7F9B29F7BB2A";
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
	rename -uid "F7447E21-4AF2-366A-8690-218F6C369C91";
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
	rename -uid "4F29BDA3-4AF3-1965-7C2F-E080342BBE7C";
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
	rename -uid "F1619D38-4BF0-DBDF-9A63-00BBD63E3B1E";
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
	rename -uid "13369A01-46FC-6145-E087-5A9BD9B146A6";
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
	rename -uid "28B77670-447A-FCAA-8F02-47B31ECA2A14";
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
	rename -uid "12751BCF-4545-5E0A-0C49-9C8B1E888F58";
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
	rename -uid "996F9A75-4AA8-7A0C-5487-628447E218D7";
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
	rename -uid "83ECDF6B-4D93-1F21-D4F9-69A17FFBFC9E";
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
	rename -uid "27915EFF-45B0-DE41-41B7-A687D701C74E";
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
	rename -uid "27C179F8-4FA0-830F-1C0F-BBA2FE87B10E";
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
	rename -uid "1C41B16E-4DE4-DD99-2BA8-709FF0EF1A94";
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
	rename -uid "22016421-4771-5915-DA6E-D2BC77EFDAD2";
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
	rename -uid "D36F25CB-4344-AB2C-DD53-038059E8922D";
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
	rename -uid "CD55B4AE-491B-ED72-BC95-1DA997AF582C";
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
	rename -uid "3DA597D9-4E8B-9B72-AFCA-DE9FFFC6035F";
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
	rename -uid "0F22E022-4896-7603-67DE-15B56471CFEB";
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
	rename -uid "6C832DD9-4631-9428-B829-FD808EF87FE5";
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
	rename -uid "3B1C5402-476B-9E4B-2E23-5AB548E125F4";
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
	rename -uid "F1612CF8-4580-2269-14E3-11845962C08A";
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
	rename -uid "A4DCBD6F-45C4-46E6-07C7-5A9629774046";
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
	rename -uid "A4D2187D-40C4-BA43-09A8-3486B8CFC3B8";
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
	rename -uid "65937DEE-4627-11D8-3086-1195B9ED1503";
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
	rename -uid "B3491DFE-4381-6BDC-F76D-67A03FD57754";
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
	rename -uid "71DE4100-4C18-D221-4375-759FEFAB7DC1";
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
	rename -uid "A755C569-46C0-149A-880B-E7A6D7954863";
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
	rename -uid "5A11D783-4CDB-ABA0-7368-9DB33186520F";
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
	rename -uid "AC856278-4799-EE21-D1CB-7EA42CE74AAE";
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
	rename -uid "59F13760-41EB-262D-49B8-CCA5FDBD9104";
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
	rename -uid "FADDCF64-4752-A467-7C5C-999A09CCD104";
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
	rename -uid "7F72882F-4B36-03EE-D736-4BA91C44CE68";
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
	rename -uid "A75F036E-4FF4-0ACA-58CE-CBBD06639F64";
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
	rename -uid "117CBD00-4A42-5130-A41F-AE9EB36F82C8";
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
	rename -uid "73002AB6-432D-263E-5C92-A299D34029F3";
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
	rename -uid "264E98F2-4288-EF08-1A11-6D8AD2BEEC5C";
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
	rename -uid "1B2D7068-4B0A-A23C-8636-0F8D89FFE72D";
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
	rename -uid "5D93D0A4-47F4-2883-1C3D-13BA979ABB5A";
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
	rename -uid "67A4D1D0-47C3-CDF0-129A-AAA81CB30EA7";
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
	rename -uid "FE683172-45CA-DDB7-F775-C1A06F083531";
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
	rename -uid "2BD115ED-4890-58A3-7A37-05A1220E5E8A";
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
	rename -uid "63D47378-4A87-AF67-5ACC-CCA72FD6E485";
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
	rename -uid "16963079-462E-FC4C-70C4-0F9AF7770E9F";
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
	rename -uid "415CB232-4A43-B477-7A57-178FBBEBBC73";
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
	rename -uid "B3840A3B-4F79-8398-B831-CDAFD4EAB396";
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
	rename -uid "5577563E-411A-51C4-5849-0191951FB53F";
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
	rename -uid "1B0127FE-4A81-7857-B9DC-DDAAC60E8E35";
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
	rename -uid "0E4085FC-4E83-D9CF-F3B8-89A66DA93F8F";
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
	rename -uid "8FB88030-4782-177C-1EC3-6F9E70C2FCEB";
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
	rename -uid "13DFE940-48D1-B238-7C95-498AA61326E3";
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
	rename -uid "D661FC88-4DC8-41CD-81DE-56AAEE87B44E";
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
	rename -uid "0AC27AB1-4F4D-DED6-3782-F0BCE052E738";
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
	rename -uid "04A779F8-43C5-FB4F-42D7-6BA1DE80BBFB";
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
	rename -uid "6CFD85B1-4EC4-0207-3033-548527511207";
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
	rename -uid "161B8BEA-4A20-49B7-0782-FEBA0A975437";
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
	rename -uid "BB21107F-49AD-AF17-307E-A5BA4D538B90";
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
	rename -uid "FB683A50-4CF6-06AF-8BDD-1E906A007865";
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
	rename -uid "AEE81247-4EC0-0555-9808-92BED8F77D51";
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
	rename -uid "9E3A5786-4318-BB18-AECA-7D9C2302287A";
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
	rename -uid "62414FE4-480A-1250-704E-A597EBDF23B8";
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
	rename -uid "6D2DBBCD-4257-9DC0-0ABB-1E9C9883E192";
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
	rename -uid "0D1ED08A-417B-300F-4F3F-6CB82BB0A099";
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
	rename -uid "1EE1FF27-4DB9-FDC3-E970-8EAB8ABBAB26";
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
	rename -uid "D9231B20-483A-FEDD-2F4C-EFA424925088";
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
	rename -uid "9CFDDD40-482B-BA38-A99C-38B4BD4C4E3B";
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
	rename -uid "E18ED85E-41CB-CAE0-D76D-B094800F6ECE";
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
	rename -uid "25F8BB7B-46F0-5CF5-0EED-CF90F6D5EEAB";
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
	rename -uid "B9049641-492C-68B7-6E76-F2B96AA77AB9";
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
	rename -uid "F9A399B8-44F5-072B-6DF4-B09246291B8C";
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
	rename -uid "58556EE6-41D7-7E1A-2C6D-97AE7FE7730B";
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
	rename -uid "C305AC03-4597-D1FA-66A9-C6A56AF65908";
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
	rename -uid "ED2A9841-4FF5-CD98-1A0D-F58E8089396D";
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
	rename -uid "C594B7E7-4698-475C-27B6-07B4A03EE5DE";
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
	rename -uid "D452DA78-4098-03B4-AC18-64BFDE49F5E4";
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
	rename -uid "12D7FB29-43DB-6CD3-3B5A-C59F6294D0E3";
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
	rename -uid "B836258A-48CB-D982-F6A3-43AFC3D30F99";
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
	rename -uid "A104122A-4FE8-BEEF-0145-BDB1CDDB5626";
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
	rename -uid "90AC8BD4-4568-41FB-683D-8FBCB883E4D8";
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
	rename -uid "235EE99C-47A0-97EA-C7FE-878C0E72DA1E";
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
	rename -uid "F2F7C455-4B62-5744-6234-7AAADBFE348C";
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
	rename -uid "2DACAA0B-4DF2-FBBF-71D6-7684E3F085AA";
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
	rename -uid "D49B1CA4-46BB-0295-5872-8C8B5E5955B6";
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
	rename -uid "644C7C67-4153-D0B4-D6D2-A4B0FEB94917";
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
	rename -uid "BF26D597-4E3F-DC9A-5123-6CAF439FA229";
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
	rename -uid "49EB8E0F-40F2-10A5-81C3-AA8CAAC83E10";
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
	rename -uid "72FF1DA2-4502-61B0-758B-73BF8410415B";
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
	rename -uid "A5824F4B-4298-BBA6-4AA9-EE9A6BB3635F";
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
	rename -uid "3C2C3F56-4511-DD3D-459E-8C97A448DB4E";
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
	rename -uid "99CA7907-4A3B-BAEF-77C5-7E8659384C50";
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
	rename -uid "B3B24278-4CD5-DF51-3409-638BEC727801";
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
	rename -uid "584E4D27-4818-904F-9394-64B3E5121005";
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
	rename -uid "B127A259-4E7B-09C0-2A99-BDBE3E6E6F18";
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
	rename -uid "3BB739AD-461D-C3AD-86AB-2A900636DD3C";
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
	rename -uid "7018E167-4ED9-A0D1-A803-AF8B34A7CBA1";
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
	rename -uid "4F837F03-4837-AA94-265D-FEBA6E36F585";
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
	rename -uid "809E6CD1-4945-59FD-EDE2-5DB45D076DB3";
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
	rename -uid "2837589C-4ABD-3DE7-5C90-2AA3BD1DD542";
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
	rename -uid "D513D07A-4B2C-263C-C56C-128326D97A0A";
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
	rename -uid "61D8EFB8-4467-7C36-CD37-6E9BFAFB42F3";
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
	rename -uid "80E0EAC9-4AFE-1DBA-418E-8FBD3D53E8E3";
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
	rename -uid "EE21B080-46F7-F070-496C-8A832CBB6466";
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
	rename -uid "61B47193-4BDA-29A1-6DE4-E4905DE04FE5";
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
	rename -uid "02E232E5-46FA-1443-7734-BCB312CEF15F";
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
	rename -uid "C660978D-452A-E34B-17F7-EAB8BCB08A84";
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
	rename -uid "A6A6CF7A-46AE-B089-6B14-0BA2153C3C40";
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
	rename -uid "13356326-42B2-BB04-2949-AC96258EED49";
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
	rename -uid "0B4302AA-4D1B-E5DC-FC07-7D91D9E35751";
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
	rename -uid "262BD9D6-4854-139B-2678-5389F48C559B";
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
	rename -uid "4332D717-4ED2-48E9-D81E-C4A6927937B2";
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
	rename -uid "6D193F29-4E52-A359-9D0C-E4A2538A41A7";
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
	rename -uid "2234B39A-40F8-9989-BB8A-9B927AF24E01";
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
	rename -uid "46F8A4D7-4E54-5C9C-0005-D59B292981DF";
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
	rename -uid "987D4A15-470E-8502-079C-D68BB51147AF";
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
	rename -uid "B96B00DD-4094-C0E9-5B5E-4E975980D4D8";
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
	rename -uid "445A4375-4D03-E6A6-3E6B-D6B85912CF30";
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
	rename -uid "049BC508-4AB7-4277-0CFA-D991E5765FF8";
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
	rename -uid "BBB2F115-42C7-342D-F768-6E9A31F8F241";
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
	rename -uid "8CD545A5-4B2D-0739-D913-43BB02F8A3D9";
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
	rename -uid "66A024A8-4ABE-0A68-F67F-6798F2C58F65";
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
	rename -uid "6DF2444A-46DD-DFD6-1BE4-CE9A0F978714";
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
	rename -uid "34503621-46CF-A3A7-5BF1-3B8C14C396FC";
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
	rename -uid "426580E3-430D-8B9D-FB23-F8A28750258B";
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
	rename -uid "4EB2E4BB-4FF7-CAF2-9BE0-F89B76D8FF09";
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
	rename -uid "691F9D66-41AC-E139-1973-339E7353FC21";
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
	rename -uid "BFF15B63-4AB6-AE04-6FDB-9893725CD7BD";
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
	rename -uid "4350BDB7-47C8-C3F5-11C5-DF8566E633C7";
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
	rename -uid "94A1641F-43AF-5E67-F839-EB8FC0E7A73C";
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
	rename -uid "98EE5269-4828-8A54-6411-44A6801A2C09";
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
	rename -uid "9DB3BCDB-4C32-9383-64A0-EAAEBFC83845";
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
	rename -uid "1BDE42F8-4A30-824E-0516-BD9DF5BC7954";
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
	rename -uid "CA580134-49A7-B3FC-394A-6E8B46ED9B6E";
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
	rename -uid "049912A3-40C9-7863-3A75-7DAA618656DD";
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
	rename -uid "4DB47807-461D-58AE-C008-E98F80D4F11C";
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
	rename -uid "B0E1DB86-4F17-2CF1-A6E4-83A9EAF44C90";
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
	rename -uid "004E3DDF-431E-CF38-CC31-9FA616C29628";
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
	rename -uid "390ECB66-4361-47E3-A593-998EBF658286";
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
	rename -uid "612CB458-45B1-5628-3FE0-F4876DEA3F0B";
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
	rename -uid "7C447D16-4EE7-AAAA-FD2B-55A8C4544C70";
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
	rename -uid "E0B49824-4793-5011-65EB-5D9442CF3DCB";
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
	rename -uid "5EC9AF7A-49D8-6EA3-38A4-9C8B4BFE139B";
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
	rename -uid "35285A6B-4A8E-8631-0993-9F9EF2D674A1";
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
	rename -uid "D44BAC63-4C2C-E8E7-3ED8-698F77AC552F";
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
	rename -uid "80F76844-43AE-E609-2691-5BABB140C086";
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
	rename -uid "67638F18-4660-2BB0-5E6E-7C8A2FBB4252";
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
	rename -uid "1B3F3AC7-4E37-1F0D-B766-CE82B3FCB2F3";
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
	rename -uid "652448CE-492F-4E46-3568-B59C83C06714";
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
	rename -uid "4F447574-47B2-BD4C-BB9E-ED9B38D04C64";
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
	rename -uid "1A249A31-4CC5-B940-FA44-948914FB60E6";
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
createNode joint -n "thigh_r" -p "pelvis";
	rename -uid "A1C3B5CE-4B7F-97AE-7CAF-6CA407CAC369";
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
	rename -uid "262A24F7-436F-5C60-26C4-17ABB65D2946";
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
	rename -uid "5F3F1D8E-4A2F-AA8B-E122-4F968D78C98E";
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
	rename -uid "2E1C073A-4EA5-BA6C-1A4B-0780E34A7C15";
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
	rename -uid "3F86A21C-4D48-1658-4E36-ECA1090CBF84";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 14.072649955749519 6.8833827526759706e-15 0.037728950381282544 ;
	setAttr ".r" -type "double3" -0.0046559128746518717 0.25816272471228668 2.6643342814062057 ;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999967 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.044064310719183021 -0.99828778764580239 -0.038468552846355794 0
		 -0.14803750057573373 -0.031556185440510864 0.98847817658445691 0 -0.98799961282590232 0.049251397926289076 -0.14639352737800071 0
		 -12.954605151152517 36.259187911723764 1.4029634704098872 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "calf_twist_01_r" -p "calf_r";
	rename -uid "64F3B674-4C77-C42C-2DCA-939BC8958260";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 28.145299911499034 8.4376949871511897e-15 0.075457900762563312 ;
	setAttr ".r" -type "double3" -0.0046559128746518717 0.25816272471228668 2.6643342814062057 ;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999967 1 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.044064310719183021 -0.99828778764580239 -0.038468552846355794 0
		 -0.14803750057573373 -0.031556185440510864 0.98847817658445691 0 -0.98799961282590232 0.049251397926289076 -0.14639352737800071 0
		 -13.576983745264235 22.251750161301715 0.20078511242941532 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thigh_twist_01_r" -p "thigh_r";
	rename -uid "2634B46D-46FC-472D-CDB5-05B32A817356";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 14.447087287902804 -3.5527136788005009e-15 -3.5527136788005009e-15 ;
	setAttr ".r" -type "double3" -2.065027893746282e-10 0.25820470285918773 -1.3073006136480809 ;
	setAttr ".s" -type "double3" 0.99999999999999956 1 0.99999999999999989 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.046726521766803475 -0.99869449405102062 -0.02063830699820695 0
		 -0.14721887520437615 -0.013550178981221524 0.98901111997445978 0 -0.98799961282742133 0.049251397967495933 -0.14639352735388469 0
		 -10.75680311195109 79.117796699877033 2.568396098834052 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thigh_twist_02_r" -p "thigh_r";
	rename -uid "E99A350A-40A0-D2A5-7223-E8BF3A1EFD3E";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 28.894174575805629 -1.2434497875801753e-14 -3.3750779948604759e-14 ;
	setAttr ".r" -type "double3" -2.065027893746282e-10 0.25820470285918773 -1.3073006136480809 ;
	setAttr ".s" -type "double3" 0.99999999999999956 1 0.99999999999999989 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.046726521766803475 -0.99869449405102062 -0.02063830699820695 0
		 -0.14721887520437615 -0.013550178981221524 0.98901111997445978 0 -0.98799961282742133 0.049251397967495933 -0.14639352735388469 0
		 -11.544514808496881 64.692211657138884 2.5867689630058006 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thigh_l" -p "pelvis";
	rename -uid "AA154FCA-40C5-4448-D9C0-CB87A72814F9";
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
	rename -uid "F58BD72D-4C30-BC72-3306-07A49576C4A4";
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
	rename -uid "754D78C8-43C5-F0A1-024C-22A0B75FF9D5";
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
	rename -uid "E338BA0D-411A-5339-8371-6C94C475EFDB";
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
	rename -uid "72FE2FB4-487A-B5F8-8D8D-43B22903EF21";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -14.072638511657715 1.7763568394002505e-15 1.9539925233402755e-14 ;
	setAttr ".r" -type "double3" -0.0046559128746502809 0.2581627247122899 2.6643342814062074 ;
	setAttr ".s" -type "double3" 1.0000000000000004 1.0000000000000004 1.0000000000000004 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.04406431071918307 0.99828778764580262 0.03846855284635569 0
		 -0.14803750057573373 0.031556185440510726 -0.98847817658445736 0 -0.98799961282590276 -0.049251397926289082 0.14639352737800065 0
		 12.917450885992871 36.256542156327747 1.3990582106820248 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "calf_twist_01_l" -p "calf_l";
	rename -uid "EA413F29-485A-98FC-5C87-A19574110E8B";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -28.145277023315437 5.0670109880135428e-06 -0.075448110699655402 ;
	setAttr ".r" -type "double3" -0.0046559128746502809 0.2581627247122899 2.6643342814062074 ;
	setAttr ".s" -type "double3" 1.0000000000000004 1.0000000000000004 1.0000000000000004 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.04406431071918307 0.99828778764580262 0.03846855284635569 0
		 -0.14803750057573373 0.031556185440510726 -0.98847817658445736 0 -0.98799961282590276 -0.049251397926289082 0.14639352737800065 0
		 13.577086437874987 22.251143655655984 0.19135755517993358 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thigh_twist_01_l" -p "thigh_l";
	rename -uid "9A52189F-4D51-5432-7D22-878028175A35";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -14.447102546691895 8.8817841970012523e-16 3.5527136788005009e-15 ;
	setAttr ".r" -type "double3" -2.0649642897718216e-10 0.25820470285919295 -1.3073006136480436 ;
	setAttr ".s" -type "double3" 0.99999999999999978 1 0.99999999999999978 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.046726521766803475 0.99869449405102062 0.020638306998206814 0
		 -0.14721887520437604 0.013550178981221378 -0.98901111997445978 0 -0.98799961282742133 -0.049251397967495884 0.14639352735388458 0
		 10.756915523814962 79.117198012417944 2.5589701181548041 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "thigh_twist_02_l" -p "thigh_l";
	rename -uid "FB37A11E-4AA9-620C-2D92-B09F824CC239";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -28.894205093383796 -2.2688980125806779e-06 -8.0748641266836785e-06 ;
	setAttr ".r" -type "double3" -2.0649642897718216e-10 0.25820470285919295 -1.3073006136480436 ;
	setAttr ".s" -type "double3" 0.99999999999999978 1 0.99999999999999978 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" -0.046726521766803475 0.99869449405102062 0.020638306998206814 0
		 -0.14721887520437604 0.013550178981221378 -0.98901111997445978 0 -0.98799961282742133 -0.049251397967495884 0.14639352735388458 0
		 11.544636359799362 64.691598188585999 2.5773440648706107 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ik_hand_root" -p "root";
	rename -uid "255859E3-4072-55ED-C170-4A9993543A7D";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 0 -1 0 0 1 0 0 0 0 0 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ik_hand_gun" -p "ik_hand_root";
	rename -uid "2EB3DD6C-404E-1BF8-4493-9A9826864DE7";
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
	rename -uid "F905CDB8-4085-C16A-478A-81B3D08CF49E";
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
	rename -uid "E16931AD-40C2-F467-E0E3-E2B0BD775040";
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
	rename -uid "C9080EF9-4A76-D62C-0ED6-619DB65288B0";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 0 -1 0 0 1 0 0 0 0 0 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "ik_foot_l" -p "ik_foot_root";
	rename -uid "E1868875-44DB-9A39-9703-319E59FE40A8";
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
	rename -uid "24A27ED3-4F28-05DE-81D2-CEB6B3048B0C";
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
	rename -uid "02082F7B-4350-A501-15D7-E0BA5D106675";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 0 -1 0 0 1 0 0 0 0 0 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "center_of_mass" -p "root";
	rename -uid "D9880660-4651-EF54-1168-A4BDBF49F1E6";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 0 -1 0 0 1 0 0 0 0 0 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "camera_root" -p "root";
	rename -uid "5EFAEF07-4B2F-67D2-ADAA-CDA8BF0B88BF";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 2.8421709430404007e-14 0 168 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 0 -1 0 0 1 0 0 2.8421709430404007e-14 168 0 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode joint -n "camera_bone" -p "camera_root";
	rename -uid "E3534A14-4905-DD1E-755B-3592A08164ED";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 0 -3 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 0 -1 0 0 1 0 0 2.8421709430404007e-14 165 0 1;
	setAttr ".radi" 3;
	setAttr ".fbxID" 5;
createNode transform -n "MainHero_Helmet";
	rename -uid "8766E5F0-4CC1-EBEA-D646-06B2067DD0D1";
createNode transform -n "Helmet" -p "MainHero_Helmet";
	rename -uid "E8A5FF1C-46DD-5813-F4FA-199ADDC1D748";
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
createNode mesh -n "HelmetShape" -p "Helmet";
	rename -uid "0F8079B3-425A-3A5B-5E81-DF8E35CA3C42";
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
createNode mesh -n "HelmetShapeOrig" -p "Helmet";
	rename -uid "5778B6A8-483D-D523-C492-7EB38AC94EC8";
	setAttr -k off ".v";
	setAttr ".io" yes;
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 2472 ".uvst[0].uvsp";
	setAttr ".uvst[0].uvsp[0:249]" -type "float2" 0.40201157 0.22164446 0.40372145
		 0.22023332 0.40742946 0.22317398 0.40881482 0.21107912 0.41071004 0.21091944 0.41239667
		 0.21318549 0.39802551 0.21177179 0.396429 0.2151348 0.39242736 0.21279407 0.39563847
		 0.092903495 0.39478093 0.094914615 0.39382049 0.09185034 0.41695189 0.21572447 0.41259235
		 0.21140611 0.4208582 0.21731323 0.37899089 0.20597798 0.37495068 0.19965112 0.38277361
		 0.2048192 0.39055794 0.21601802 0.41422492 0.22863817 0.40597454 0.22473443 0.40895128
		 0.22498941 0.39596289 0.096135139 0.3965371 0.21543604 0.39258444 0.21800077 0.38993478
		 0.2167905 0.41603777 0.20671189 0.41903254 0.20541662 0.41952434 0.20947486 0.43169135
		 0.23164582 0.42316285 0.23262691 0.42667261 0.22821844 0.4197458 0.22539109 0.38967985
		 0.19340414 0.39380759 0.20303214 0.38780519 0.19368219 0.41972262 0.19860053 0.41935185
		 0.20274889 0.41487643 0.20387417 0.38944292 0.22151566 0.39107034 0.22196889 0.38809878
		 0.22577989 0.4132593 0.20046747 0.37376359 0.1911999 0.37552494 0.18841374 0.37900895
		 0.19323421 0.40110776 0.22822624 0.39957818 0.22732753 0.40050265 0.22582626 0.33325842
		 0.042798698 0.33429363 0.03720057 0.3370257 0.041642487 0.38522759 0.10126203 0.38784382
		 0.095921457 0.38962576 0.098323941 0.39290634 0.23107678 0.38976482 0.22818244 0.39345226
		 0.22737384 0.36002585 0.20358062 0.36690119 0.21102762 0.35972196 0.21361041 0.24659859
		 0.0081182718 0.25217867 0.012601376 0.24517202 0.011805713 0.24935642 0.0085766315
		 0.25334001 0.0096452236 0.25293317 0.011937022 0.38003379 0.10152209 0.37776777 0.096621811
		 0.38421562 0.096263885 0.32428706 0.058434248 0.32444674 0.063955069 0.31867865 0.058521807
		 0.37833172 0.11404705 0.38275817 0.10898966 0.3837212 0.11182994 0.3218382 0.25915217
		 0.31884086 0.2589308 0.32300472 0.25267857 0.37753606 0.11148745 0.37557122 0.11025143
		 0.31930953 0.25340474 0.32188201 0.25308037 0.37413442 0.11858165 0.37926644 0.1163491
		 0.37508455 0.12095326 0.2508834 0.021147907 0.25940931 0.023158967 0.25505495 0.02794081
		 0.3694247 0.10885835 0.36918005 0.10201651 0.37663731 0.1051864 0.36727458 0.10285342
		 0.37301427 0.11441785 0.36906937 0.11452085 0.37236536 0.1110729 0.25471506 0.029854
		 0.25373656 0.030593038 0.25215805 0.028504729 0.3388823 0.21083707 0.3365545 0.20711875
		 0.3418977 0.20488107 0.35993573 0.16518956 0.35740447 0.17170185 0.35556072 0.16646165
		 0.3677097 0.15347326 0.36375445 0.1524381 0.36419994 0.1490339 0.26557907 0.039137006
		 0.26315856 0.033219576 0.26631039 0.03414917 0.30700094 0.071744561 0.31053901 0.068033934
		 0.31484702 0.070317984 0.26023334 0.042093158 0.25287393 0.041542113 0.34791806 0.17714542
		 0.34479198 0.18073243 0.34259552 0.17616433 0.31559893 0.082044601 0.31083515 0.076631904
		 0.31802461 0.077834487 0.31304452 0.23440623 0.31194499 0.24283433 0.30224228 0.23671347
		 0.32798481 0.20298576 0.32213435 0.19900227 0.33128086 0.19833535 0.35418051 0.13319749
		 0.34410703 0.13767028 0.34554389 0.13011003 0.33733729 0.1025573 0.34730008 0.10484391
		 0.33436573 0.1134342 0.32623124 0.193932 0.32699084 0.188182 0.33105165 0.19013906
		 0.25363097 0.051643908 0.2417601 0.060841918 0.24659084 0.048940122 0.28753373 0.078164101
		 0.28259486 0.076168418 0.28527802 0.072305858 0.32481238 0.15922582 0.31697914 0.16012454
		 0.31814563 0.15613836 0.32152662 0.13915348 0.3163251 0.14180326 0.31543416 0.13777846
		 0.33980161 0.09573859 0.33578196 0.098645806 0.34307963 0.089527667 0.34025478 0.062289059
		 0.3283942 0.058042824 0.33084565 0.050979555 0.28673548 0.054981112 0.28108588 0.055532217
		 0.28575441 0.048154771 0.29842353 0.037154198 0.31230548 0.040262282 0.307055 0.045458674
		 0.35028964 0.20679682 0.34608725 0.20636421 0.34868801 0.20072496 0.35216171 0.17852306
		 0.3571547 0.18062687 0.35225442 0.18292636 0.35262519 0.10729533 0.34922618 0.11724776
		 0.34545633 0.10993987 0.3569693 0.12762773 0.34949139 0.1201061 0.35924044 0.11778337
		 0.32284763 0.17223489 0.32654533 0.16999722 0.3286646 0.17459619 0.31655684 0.19195962
		 0.31427023 0.18888235 0.31865808 0.18570739 0.29376531 0.08142662 0.28962725 0.081527054
		 0.2929078 0.077600121 0.29886127 0.089826345 0.29509401 0.091816843 0.29739094 0.088008404
		 0.30820602 0.19170713 0.30363795 0.18568677 0.30805412 0.18309891 0.30874938 0.16136569
		 0.30500272 0.16038203 0.30977422 0.15542507 0.27289471 0.09497124 0.27638903 0.091778219
		 0.27713582 0.09550941 0.28835005 0.10833049 0.29008818 0.10480785 0.29237223 0.10804981
		 0.26592928 0.094718874 0.2637431 0.090197146 0.26729661 0.088258147 0.29920891 0.17910242
		 0.29792911 0.17506999 0.30314872 0.17792308 0.3170847 0.11638516 0.32479435 0.1163671
		 0.32452911 0.12221241 0.29748878 0.10269892 0.29625535 0.10678542 0.29356706 0.10390913
		 0.27302605 0.18229032 0.27977517 0.1819942 0.27696326 0.18587476 0.27939409 0.20513594
		 0.28629518 0.20548356 0.28822899 0.20861995 0.30305344 0.19847953 0.3070035 0.19577831
		 0.3063263 0.2033515 0.30992618 0.20816159 0.31253207 0.20491964 0.31887436 0.20968086
		 0.35455906 0.081107318 0.34705287 0.088731945 0.34809056 0.084519207 0.35634869 0.086463392
		 0.24239615 0.077679932 0.24974009 0.074839711 0.25242844 0.082366526 0.25863683 0.048324704
		 0.26161611 0.057301223 0.25074178 0.064060628 0.35862502 0.16231072 0.35324836 0.16173649
		 0.35603711 0.15721476 0.34178433 0.17000234 0.33839303 0.17500561 0.33842394 0.16939461
		 0.27995029 0.2106027 0.31289515 0.22878504 0.30295816 0.22631556 0.30612025 0.21942735
		 0.26468813 0.08649683 0.28164467 0.061323404 0.28574154 0.063367963 0.28005075 0.069043338
		 0.32083911 0.083460867 0.31574056 0.085783541 0.31833619 0.081756234 0.33920678 0.070042491
		 0.33817673 0.074010551;
	setAttr ".uvst[0].uvsp[250:499]" 0.32552567 0.064243495 0.32623893 0.15060723
		 0.32247683 0.14734209 0.32852039 0.14789057 0.34851032 0.16051853 0.3419517 0.15893227
		 0.34553102 0.15622342 0.26095438 0.10644817 0.25380352 0.1069271 0.25776905 0.10193157
		 0.24206911 0.085075438 0.37825698 0.15643191 0.37101603 0.15399855 0.3778888 0.14901328
		 0.37877715 0.18561727 0.36851054 0.18528765 0.37629229 0.17814708 0.32137731 0.21734929
		 0.32640889 0.22225469 0.31653881 0.21893036 0.33733985 0.22439969 0.33959559 0.22534472
		 0.33087915 0.22409582 0.29177997 0.12140131 0.29560903 0.12562954 0.28818265 0.12581748
		 0.24900624 0.11175525 0.25408933 0.11510539 0.24664494 0.11750525 0.28690803 0.14501429
		 0.2882908 0.15089047 0.27865246 0.14595932 0.27747568 0.16886413 0.27175915 0.17000484
		 0.26953432 0.16119319 0.29710254 0.052037895 0.29206324 0.056155324 0.29658753 0.068548918
		 0.29531807 0.073547065 0.28918177 0.067073464 0.26279035 0.17906123 0.26596019 0.18441987
		 0.26464435 0.18801975 0.26763394 0.19438261 0.27456591 0.19895333 0.26979184 0.19862628
		 0.30638552 0.12501407 0.30823952 0.12826633 0.30374095 0.13152111 0.29242373 0.13507211
		 0.28951392 0.13006109 0.29451981 0.13104737 0.31077334 0.13491249 0.30692109 0.13585496
		 0.30445164 0.1332258 0.2959747 0.14644343 0.2988793 0.1452924 0.29792655 0.14952314
		 0.30297616 0.10211694 0.30915105 0.1015504 0.30309203 0.1069271 0.31609073 0.093220234
		 0.32105026 0.092187643 0.3179422 0.096068203 0.27420542 0.05250138 0.27366206 0.048445702
		 0.27921385 0.045342803 0.27339688 0.042654514 0.27364406 0.032807589 0.27395049 0.040326655
		 0.33503008 0.12887663 0.33638194 0.1372841 0.32943198 0.13275975 0.33882567 0.14867854
		 0.3457782 0.15311015 0.33805832 0.15273941 0.2984879 0.11670703 0.29153788 0.11555338
		 0.29496786 0.11501265 0.38436499 0.1842705 0.38454264 0.17038858 0.38858286 0.18933302
		 0.27362087 0.098663867 0.27799329 0.098697305 0.27547747 0.10202938 0.27284321 0.12186742
		 0.27032229 0.12911868 0.26911202 0.12078846 0.31344107 0.049612164 0.3031899 0.051520288
		 0.30827811 0.049367607 0.29771543 0.063239217 0.2946305 0.060828984 0.29831022 0.057654023
		 0.2637611 0.13420945 0.26753095 0.12736505 0.26428643 0.1373021 0.2786628 0.14226156
		 0.27849025 0.13979214 0.28699043 0.13923335 0.34159124 0.18720865 0.3376154 0.18387651
		 0.34476623 0.18699491 0.35316852 0.18984026 0.35454103 0.1949234 0.35224667 0.19452429
		 0.32681832 0.069522262 0.32202107 0.066929221 0.31605214 0.062005818 0.34866223 0.19882202
		 0.34350449 0.19687784 0.34699878 0.19401699 0.33351338 0.20180386 0.33551675 0.19880402
		 0.30373579 0.034216166 0.30185348 0.030690908 0.31423414 0.032812774 0.28522396 0.040651143
		 0.28353474 0.039850295 0.28489175 0.032962084 0.33753815 0.12196523 0.3253943 0.13625664
		 0.32132322 0.13119155 0.32774532 0.12748098 0.34629837 0.22905022 0.34187704 0.23329902
		 0.36883759 0.21658713 0.35987645 0.22495592 0.28743333 0.18431944 0.28836548 0.17868787
		 0.29052335 0.18091786 0.29123148 0.19559288 0.29534635 0.19018537 0.29945868 0.19100934
		 0.31986058 0.1667707 0.32343471 0.16608053 0.31163597 0.16878176 0.30576232 0.16637665
		 0.31042057 0.16703844 0.28754404 0.13725317 0.30227575 0.13247389 0.30716315 0.13221896
		 0.2728484 0.21169972 0.27997088 0.21796215 0.27875292 0.2200557 0.29037914 0.22944158
		 0.3009007 0.2391237 0.32827836 0.12653846 0.3253454 0.12671876 0.32765263 0.12429821
		 0.31823316 0.12413335 0.28267723 0.15950906 0.28187126 0.16386861 0.27150163 0.15850222
		 0.2675181 0.14226931 0.26710093 0.14577907 0.26249936 0.14093548 0.31715426 0.06730777
		 0.31241104 0.066501796 0.30890903 0.057484031 0.30583704 0.062688172 0.30310491 0.0591681
		 0.26462889 0.10098648 0.26298347 0.10291523 0.25973117 0.097293913 0.27297196 0.10253668
		 0.27045363 0.10440099 0.26888543 0.10094273 0.36314934 0.19396549 0.35737357 0.1915012
		 0.3611846 0.18833649 0.37353444 0.1923973 0.36886334 0.19647872 0.36681873 0.1903013
		 0.26244271 0.077623308 0.26317403 0.083944976 0.26054233 0.089064121 0.27775639 0.071839809
		 0.27413332 0.071644068 0.27691436 0.067160964 0.26847342 0.066828847 0.26692325 0.073781371
		 0.2657851 0.069269955 0.27397111 0.056217134 0.27914172 0.049377859 0.27679333 0.054502189
		 0.36863676 0.19672847 0.36867532 0.20253003 0.3627708 0.19899964 0.36304632 0.19421273
		 0.35751003 0.19662297 0.3573581 0.19191319 0.31668302 0.17550772 0.32155496 0.17584503
		 0.3263883 0.17928529 0.31135014 0.16909593 0.30734342 0.17089069 0.30551517 0.16664445
		 0.331716 0.036603153 0.32871097 0.033950865 0.32982594 0.031429946 0.32109663 0.031048834
		 0.31768471 0.034365475 0.3150942 0.030173361 0.31905463 0.10259074 0.31727266 0.10739833
		 0.31322992 0.10756826 0.32791784 0.088804066 0.32613337 0.094765246 0.32423297 0.09370172
		 0.30963776 0.091160178 0.30541727 0.088003218 0.31223854 0.087341428 0.31127548 0.093918085
		 0.30942404 0.098653555 0.30627733 0.09753859 0.35676327 0.1526956 0.36528403 0.15636498
		 0.36642218 0.1588499 0.36136487 0.17348373 0.36575526 0.16085327 0.36662045 0.17318505
		 0.30416325 0.12624234 0.30105004 0.12941736 0.30093673 0.12688613 0.29698926 0.1205284
		 0.29381165 0.1178143 0.3430281 0.18389457 0.34511128 0.18623781 0.33763084 0.18365252
		 0.35847309 0.18738115 0.35615042 0.18603182 0.26859185 0.19790274 0.26496106 0.19287622
		 0.24103652 0.10384995 0.2421927 0.097409785 0.24760799 0.097051859 0.36663076 0.18154615
		 0.36247984 0.18019938 0.3644729 0.17603564 0.35728341 0.18340015 0.35858896 0.18682241
		 0.35721391 0.18544471 0.28257424 0.19329602 0.28266951 0.19577575 0.27948678 0.1945371
		 0.28824186 0.19385219 0.33062676 0.089491606 0.33071175 0.08467114 0.32867491 0.07961899;
	setAttr ".uvst[0].uvsp[500:749]" 0.3358824 0.078194976 0.27121583 0.2056458
		 0.27464578 0.211146 0.27362603 0.20251453 0.27623194 0.20240128 0.27380112 0.20521581
		 0.35556847 0.22322297 0.34996778 0.22194827 0.35547578 0.21680593 0.34966907 0.21020103
		 0.34018782 0.21743166 0.30150068 0.16639984 0.30285513 0.16971648 0.29696348 0.16657758
		 0.29906985 0.15791517 0.30237615 0.15221149 0.30206206 0.15909964 0.32024941 0.17850763
		 0.31653881 0.1788398 0.30179167 0.17352235 0.3066842 0.17207009 0.30767044 0.17583215
		 0.32451111 0.23914945 0.321264 0.24168324 0.31625298 0.24365312 0.33568928 0.22851974
		 0.25341466 0.033168077 0.25509101 0.034738839 0.25342497 0.035215259 0.30972272 0.24228841
		 0.38895884 0.20027685 0.39134842 0.20393854 0.38743439 0.20396429 0.39902976 0.2119984
		 0.40073183 0.21087307 0.40015757 0.21267563 0.34013379 0.19044799 0.33944881 0.1949569
		 0.33492193 0.19212437 0.3329649 0.18783951 0.29906985 0.17080313 0.296433 0.16745305
		 0.27681395 0.1734606 0.27288702 0.077579558 0.27019355 0.083041191 0.26772666 0.077679932
		 0.28542483 0.087506294 0.28632349 0.091309607 0.28252274 0.090905309 0.32637283 0.17943722
		 0.33400008 0.18598807 0.32782257 0.18362933 0.33366272 0.18234444 0.30815712 0.13248676
		 0.3253634 0.12515056 0.31800658 0.12757367 0.31805292 0.18178821 0.31133729 0.18336409
		 0.31372947 0.17990839 0.30201054 0.18158478 0.30747217 0.18060887 0.27619332 0.1236158
		 0.27436507 0.14329934 0.27342519 0.14035863 0.27587402 0.14027107 0.3205198 0.20327938
		 0.32670242 0.20649296 0.3210451 0.20739424 0.3357614 0.21187741 0.33000621 0.21357429
		 0.33121905 0.20875639 0.31264022 0.15322089 0.31725985 0.15387493 0.31341532 0.15755463
		 0.30538377 0.13886255 0.30254102 0.13979983 0.29894367 0.13587809 0.3304671 0.026756287
		 0.33323273 0.027279019 0.30291438 0.21423608 0.30875966 0.21595103 0.30987468 0.21812952
		 0.29167956 0.20558393 0.29155079 0.20093089 0.30065608 0.2057308 0.40663639 0.21425408
		 0.41556394 0.220617 0.40747839 0.21573734 0.40374976 0.21842307 0.41549185 0.2262305
		 0.40348968 0.21923423 0.34268308 0.18195295 0.3370077 0.17977452 0.32435915 0.17510855
		 0.33085594 0.17739004 0.31210977 0.222574 0.33657509 0.23717183 0.33444813 0.2316947
		 0.33771583 0.23438305 0.30369976 0.20928687 0.30153158 0.21213746 0.29796517 0.20800197
		 0.31317326 0.21660769 0.31373718 0.21452701 0.3171182 0.21589696 0.38225862 0.092190206
		 0.3866542 0.1044808 0.3905682 0.10265255 0.38742414 0.10646105 0.36328068 0.11971724
		 0.36395791 0.12203735 0.3616893 0.1170032 0.37037748 0.14787513 0.39701092 0.22688204
		 0.3993001 0.22664255 0.39901686 0.23192132 0.39680237 0.22273624 0.39912501 0.22375339
		 0.36367205 0.1189602 0.36696294 0.11651134 0.35391274 0.11818767 0.25800851 0.019322217
		 0.32504153 0.25270438 0.28363517 0.072504163 0.28285751 0.072228611 0.28579563 0.0686571
		 0.27500367 0.079902232 0.2776199 0.082042038 0.32091123 0.24533987 0.31624269 0.2441141
		 0.32198501 0.24215966 0.32966629 0.24239141 0.32850239 0.24516213 0.32650673 0.24481964
		 0.2927559 0.17150867 0.28737152 0.17246664 0.28707796 0.16951048 0.29286405 0.1756236
		 0.29374468 0.033361256 0.28982297 0.037885547 0.29031992 0.032944083 0.3417818 0.23672897
		 0.35205871 0.23143464 0.34480485 0.23660535 0.2914452 0.16775948 0.29623732 0.17126149
		 0.29022977 0.16883326 0.28801012 0.16259915 0.27804992 0.033132076 0.27683195 0.039865732
		 0.26762107 0.052310824 0.26986906 0.050940931 0.26598081 0.056832552 0.30832189 0.20477545
		 0.309921 0.19981593 0.31603926 0.20049834 0.31149179 0.19261879 0.28263092 0.045345426
		 0.28579044 0.043725669 0.28117859 0.049050868 0.28841957 0.039348125 0.28555614 0.04058677
		 0.28370467 0.10970294 0.28203094 0.10917765 0.28590119 0.10592282 0.27580965 0.11575687
		 0.27843875 0.11664009 0.2761032 0.11956531 0.30727905 0.047114432 0.31165916 0.042878509
		 0.31001627 0.047644913 0.32992893 0.043511987 0.33010921 0.037777364 0.31553715 0.085474551
		 0.31275612 0.088788629 0.31458437 0.084241152 0.31788814 0.081843793 0.38076764 0.16830796
		 0.3754811 0.17253351 0.37579533 0.16457671 0.37014568 0.16315019 0.29204777 0.041562676
		 0.30229124 0.045788288 0.30253583 0.050729752 0.30406025 0.048813939 0.39149779 0.20910662
		 0.39524445 0.20775992 0.33695361 0.085595608 0.33302671 0.090856373 0.33456141 0.086795568
		 0.34589925 0.065644324 0.34811375 0.06840986 0.34303838 0.071718812 0.34665114 0.16393304
		 0.33964452 0.16305232 0.32218069 0.15308702 0.3282088 0.15461397 0.3504802 0.069831312
		 0.34942445 0.06174314 0.3516055 0.066882849 0.38032991 0.14673185 0.38269377 0.15032911
		 0.38389379 0.15936232 0.25923938 0.087534547 0.25866514 0.080986321 0.26821336 0.055385411
		 0.33681971 0.089872718 0.33801451 0.084496021 0.34103763 0.089622915 0.35346726 0.079057574
		 0.34694213 0.08016485 0.35071969 0.074167609 0.30561814 0.13554597 0.30327228 0.13358629
		 0.32267764 0.14507091 0.31593364 0.14340746 0.25279409 0.038544774 0.25647378 0.033332884
		 0.34092173 0.074427724 0.34284526 0.067333519 0.34035262 0.055990517 0.33646694 0.045335054
		 0.34435424 0.056134701 0.34945276 0.18838799 0.34608725 0.18947977 0.34804165 0.18548852
		 0.35313505 0.14861929 0.34907681 0.14714384 0.35081756 0.14438599 0.35990736 0.14765882
		 0.26550698 0.18072212 0.37642875 0.14101267 0.3763206 0.14479023 0.37148988 0.14455849
		 0.35877952 0.13804883 0.35005793 0.13835788 0.34509584 0.21899474 0.32735136 0.21715099
		 0.33929175 0.21911317 0.33616823 0.21986771 0.3218511 0.1431371 0.33561459 0.14416969
		 0.33085337 0.14192683 0.33597767 0.1408118 0.35327154 0.14389676 0.35481143 0.14294398
		 0.36268583 0.14586663 0.34365124 0.14188564 0.33837762 0.13999814 0.3455362 0.14085561;
	setAttr ".uvst[0].uvsp[750:999]" 0.38634774 0.21430814 0.37809998 0.21451676
		 0.37779868 0.21290219 0.37765187 0.21443951 0.37416273 0.21726179 0.26487094 0.069017589
		 0.26262811 0.07032311 0.26421174 0.06520915 0.27896664 0.049303234 0.27385005 0.055447221
		 0.38571173 0.16927099 0.38590744 0.16147643 0.38759664 0.17049158 0.38608253 0.18050843
		 0.28722474 0.1964401 0.29592833 0.19833016 0.30073592 0.20176524 0.29402536 0.20011467
		 0.29209414 0.22116804 0.28924614 0.21434426 0.29903126 0.21497256 0.30332381 0.21545923
		 0.3109948 0.21996033 0.24585438 0.10473317 0.24752302 0.099817455 0.24894445 0.10317528
		 0.25637853 0.087552607 0.2860325 0.10845411 0.280146 0.11711645 0.28233993 0.11864346
		 0.27833575 0.12146825 0.28737664 0.068955779 0.29577124 0.058601618 0.31170037 0.19755763
		 0.31443247 0.19437754 0.34515506 0.1694178 0.35321745 0.16841352 0.3536604 0.1752013
		 0.30643699 0.079776049 0.30148521 0.07584399 0.30296332 0.069687068 0.35395133 0.093840837
		 0.35763106 0.092391074 0.35288528 0.10678291 0.3533076 0.10499322 0.35629204 0.11279815
		 0.285878 0.15685165 0.30005351 0.16414154 0.29442194 0.16251934 0.29474124 0.16094595
		 0.35964218 0.11411399 0.36338109 0.11257929 0.3636798 0.1152702 0.36431068 0.11091322
		 0.3609966 0.10088354 0.27187502 0.14492929 0.27743709 0.14896178 0.37585708 0.10814762
		 0.36876544 0.11077678 0.37677637 0.10539752 0.38073674 0.10186976 0.38565767 0.096511126
		 0.38475639 0.09966296 0.31322992 0.17409408 0.31567878 0.17185634 0.31297755 0.17716861
		 0.32392138 0.10207057 0.33779564 0.094237387 0.36203179 0.22677898 0.35518733 0.23148614
		 0.35978118 0.22664511 0.36779469 0.21986508 0.33760768 0.094912052 0.32456776 0.10267317
		 0.32152662 0.10622925 0.32088545 0.1049211 0.34369501 0.19206768 0.32355061 0.11094928
		 0.32742858 0.10794681 0.33102334 0.11721689 0.3272638 0.10572195 0.32394201 0.10836649
		 0.3221781 0.10742152 0.28078973 0.039119005 0.28021038 0.032575846 0.29025039 0.029048085
		 0.29563475 0.028620601 0.28834745 0.031360388 0.32006919 0.21158123 0.32700372 0.21546435
		 0.31620923 0.21135724 0.33652616 0.21687549 0.32013357 0.098480999 0.31977049 0.096518874
		 0.32431024 0.091381669 0.31493714 0.10334778 0.24830067 0.017004669 0.24693075 0.018747985
		 0.24517459 0.014620185 0.25029886 0.023833632 0.25069803 0.021204531 0.34799272 0.15239429
		 0.3453379 0.15019524 0.36286867 0.1588499 0.35537273 0.15378737 0.3052628 0.11634135
		 0.31065232 0.115453 0.30587563 0.11882627 0.31098965 0.10942745 0.30926183 0.11339813
		 0.34308732 0.075990736 0.3449671 0.077574372 0.34318775 0.076186419 0.31758684 0.16477758
		 0.32356861 0.16429859 0.32765517 0.16070902 0.33173147 0.15744907 0.33095378 0.16139144
		 0.37365547 0.12894869 0.3728649 0.130916 0.37202805 0.12343299 0.36965901 0.1189447
		 0.36871657 0.11688727 0.26047021 0.089967966 0.25397858 0.10059512 0.25549272 0.10124147
		 0.25169456 0.10528678 0.31851128 0.1286757 0.3135801 0.13058639 0.3130677 0.12995553
		 0.31890786 0.13476568 0.26830345 0.038058102 0.26933092 0.033698559 0.27073944 0.047356486
		 0.26571041 0.051512599 0.26143071 0.043313682 0.29377303 0.088580012 0.29556525 0.088549137
		 0.29243401 0.092988491 0.28693891 0.097329974 0.28700846 0.10016507 0.28509778 0.10015476
		 0.2576094 0.097865582 0.25393999 0.10008782 0.25742656 0.094891429 0.25823513 0.093155861
		 0.25504982 0.093668282 0.27252132 0.11805373 0.26952919 0.11754131 0.27354106 0.11437404
		 0.28018463 0.11327195 0.27823019 0.11144882 0.28890109 0.044307649 0.29306489 0.037208319
		 0.28820327 0.040803075 0.27292049 0.084931195 0.26982275 0.088482201 0.29794461 0.15277028
		 0.30059171 0.14823818 0.31158704 0.14463836 0.30571085 0.14904678 0.30728418 0.14451218
		 0.35152054 0.10184914 0.34373108 0.092337012 0.35172909 0.096315384 0.34138265 0.097718775
		 0.32632652 0.16501963 0.3303358 0.1643939 0.33014011 0.17174304 0.33303183 0.16452271
		 0.33407986 0.17371809 0.37398764 0.10704553 0.32193607 0.049254298 0.3200846 0.048432827
		 0.32277292 0.044657826 0.3216683 0.054612935 0.31910613 0.053237855 0.32038334 0.050652504
		 0.29145038 0.086350083 0.29522535 0.083370745 0.29224086 0.087735415 0.2840935 0.098699868
		 0.34129512 0.12564498 0.35109565 0.12619859 0.337327 0.12447846 0.33614507 0.12472051
		 0.28424543 0.094518065 0.28015885 0.094775558 0.28832686 0.094664812 0.28578013 0.094963551
		 0.2834034 0.21849775 0.28343946 0.21978527 0.28156739 0.22166502 0.41979989 0.21836388
		 0.41778105 0.22627687 0.3066121 0.23249304 0.29632747 0.2277987 0.29078856 0.2257387
		 0.2923027 0.22858155 0.41896042 0.22308129 0.41765746 0.22454649 0.41866943 0.22273368
		 0.41326702 0.22114229 0.40987572 0.21768665 0.31492171 0.046854377 0.31742719 0.049030244
		 0.32095242 0.044472456 0.32086486 0.046303332 0.3179422 0.046947062 0.39378953 0.22491986
		 0.39510795 0.22442031 0.39622551 0.22875154 0.39345998 0.21920073 0.39274409 0.22185558
		 0.39098021 0.21878356 0.3237077 0.034422159 0.32004857 0.03672421 0.3234064 0.032462537
		 0.31910613 0.03911382 0.31919107 0.07889539 0.32511365 0.075411379 0.38941973 0.10064149
		 0.38612369 0.10294092 0.31014246 0.16482651 0.30452377 0.16295707 0.35365522 0.19539976
		 0.35451525 0.19554913 0.35302436 0.19649673 0.35593668 0.20471621 0.35199693 0.20271802
		 0.26341093 0.138587 0.26255602 0.13599914 0.2662254 0.16269952 0.26520574 0.17314899
		 0.26397228 0.16324031 0.35090768 0.19702458 0.3491824 0.1941303 0.35034889 0.1956985
		 0.34978235 0.19164801 0.35577703 0.17814195 0.29532835 0.097646713 0.29305977 0.094955802
		 0.29724416 0.093838215 0.32339868 0.24547112 0.32125884 0.24945724 0.3219927 0.24591148
		 0.25010577 0.030464292 0.25150403 0.028033495 0.25295886 0.032089174 0.28887019 0.095542908;
	setAttr ".uvst[0].uvsp[1000:1249]" 0.28979462 0.097103357 0.29097143 0.098074138
		 0.29276106 0.10127491 0.32506987 0.13983595 0.32345533 0.13831151 0.32885259 0.13943678
		 0.33248854 0.13972771 0.33072463 0.1406213 0.29232585 0.14837468 0.29630169 0.15685165
		 0.29844409 0.16136825 0.29362109 0.15820098 0.3284792 0.10213494 0.32425103 0.10489023
		 0.32918733 0.1033169 0.33636394 0.20427334 0.34194145 0.20007348 0.34571898 0.19954038
		 0.33755875 0.23963094 0.33553991 0.23862416 0.30385685 0.09262538 0.30731252 0.095035613
		 0.30288088 0.097327411 0.3193765 0.22262037 0.31830016 0.22055775 0.32902509 0.22580826
		 0.33778277 0.23230505 0.33497083 0.23085529 0.33294433 0.22912484 0.29683474 0.084166467
		 0.30149552 0.077497125 0.30618981 0.077074826 0.24917361 0.10840261 0.24419093 0.11018962
		 0.24882081 0.10584557 0.24337465 0.1106686 0.39802805 0.093760967 0.4002271 0.20831615
		 0.3069005 0.067869127 0.30874678 0.062222123 0.31171581 0.063226342 0.31716198 0.056361318
		 0.31356466 0.058084011 0.31853959 0.050425947 0.33294174 0.08614409 0.33977324 0.077427626
		 0.33991492 0.080584586 0.33806604 0.081478119 0.34627005 0.17377216 0.34840989 0.17183572
		 0.34938586 0.16835177 0.27901557 0.054221511 0.27433673 0.065093279 0.26839873 0.071615815
		 0.27251104 0.063962817 0.31472859 0.15135914 0.31355438 0.14903903 0.31725985 0.14670604
		 0.31786495 0.14610869 0.32689556 0.058650553 0.32513937 0.056482375 0.32869038 0.052841306
		 0.32860023 0.04434371 0.29338935 0.13715529 0.29132932 0.1358704 0.2965695 0.13608408
		 0.30214185 0.14283067 0.29739866 0.14165646 0.2608462 0.068005621 0.26285985 0.065052032
		 0.26060674 0.073328137 0.25616479 0.074208856 0.24731185 0.068834782 0.25838962 0.068785846
		 0.32894015 0.23096859 0.32466561 0.23768431 0.31959793 0.2352792 0.25896898 0.072241485
		 0.26371735 0.073444068 0.26214144 0.073323011 0.36748824 0.13050658 0.36710972 0.14116716
		 0.36246696 0.1303212 0.367975 0.12845945 0.28553292 0.11164451 0.28336996 0.11531138
		 0.26957551 0.053685904 0.26599109 0.066308677 0.2659061 0.061431587 0.26736102 0.062755108
		 0.30080542 0.071955681 0.30113503 0.062438369 0.3750537 0.19932669 0.37851453 0.19463241
		 0.38288179 0.19932413 0.38402766 0.1984486 0.31928894 0.10930127 0.3188512 0.10793394
		 0.31553197 0.11162132 0.37907848 0.14057237 0.37643906 0.13867712 0.38495466 0.21266013
		 0.35804048 0.14368814 0.36523256 0.14429325 0.37178084 0.14626575 0.37637213 0.14665198
		 0.37641591 0.21254432 0.37718838 0.2097916 0.38086036 0.20933324 0.3832629 0.20932037
		 0.38274011 0.20735818 0.38510397 0.20646465 0.2484732 0.12014729 0.25678796 0.11954987
		 0.27185699 0.10715628 0.26927939 0.11000681 0.26826227 0.1067726 0.38214016 0.22151566
		 0.38454783 0.21899217 0.38385767 0.22286755 0.38827643 0.21401203 0.38917771 0.21654075
		 0.28478876 0.13737935 0.28183267 0.13346016 0.28510034 0.13116837 0.27407411 0.13960928
		 0.27674699 0.1382162 0.41458803 0.22724509 0.41766775 0.22613525 0.27352563 0.13363266
		 0.27662081 0.12609816 0.27651519 0.13173485 0.28166267 0.1285882 0.28006873 0.13021302
		 0.27843103 0.12902337 0.27853143 0.12558317 0.28138977 0.12615997 0.28283176 0.12012154
		 0.28092623 0.12409222 0.40311116 0.21539742 0.40398666 0.21200097 0.40708184 0.2158609
		 0.33372968 0.18216157 0.25487727 0.016028762 0.25011608 0.019783139 0.24912724 0.016778052
		 0.31843662 0.17066926 0.31940225 0.17317218 0.28120691 0.20039022 0.2860119 0.19794905
		 0.28758782 0.20358062 0.27747828 0.19560575 0.36061037 0.18299848 0.36347637 0.18543446
		 0.3610687 0.18674511 0.37353444 0.19148058 0.28819299 0.20551962 0.29286921 0.20657027
		 0.29443741 0.20864058 0.29726994 0.21044052 0.29636607 0.2086457 0.29960802 0.2109735
		 0.27224582 0.14191651 0.3561298 0.19739282 0.35670146 0.19996792 0.35289818 0.19958937
		 0.36743423 0.20323557 0.36312103 0.19990611 0.36830714 0.20288533 0.28360167 0.081609428
		 0.27932972 0.084712327 0.27966961 0.079971731 0.26653442 0.19870615 0.2709789 0.20139188
		 0.34847686 0.18197358 0.35246298 0.18659836 0.34744167 0.13982821 0.33950287 0.13923591
		 0.35394102 0.18470573 0.3534286 0.184425 0.35617617 0.18382245 0.29930159 0.12175667
		 0.30115563 0.11880052 0.30065346 0.12274802 0.29687592 0.1291315 0.29910076 0.12781054
		 0.29785442 0.13237345 0.27811947 0.10730821 0.27997088 0.10841286 0.28063011 0.10362589
		 0.26899871 0.2028107 0.26990515 0.20628697 0.2429266 0.091304421 0.23987262 0.096006393
		 0.23812933 0.093307793 0.41006371 0.20459002 0.41216496 0.20088458 0.41234776 0.20387673
		 0.33167222 0.12282789 0.32723546 0.11711901 0.29240054 0.063205719 0.29098943 0.062440991
		 0.36830196 0.22161615 0.29652572 0.031275451 0.24822858 0.072694719 0.24116786 0.069936872
		 0.24563295 0.061063349 0.38044834 0.21758878 0.38455296 0.21627808 0.38190836 0.21903849
		 0.3961328 0.20428622 0.25678024 0.043720543 0.2663413 0.041173816 0.27215055 0.11324877
		 0.26934636 0.11275434 0.26773182 0.11332345 0.26567951 0.11739457 0.26404694 0.11406249
		 0.31977305 0.22809231 0.32378235 0.2254014 0.32928517 0.22774208 0.32885519 0.22814119
		 0.26616105 0.12028891 0.26382032 0.12318063 0.26356283 0.11863571 0.25702745 0.077916861
		 0.25444469 0.082585394 0.25961277 0.076747775 0.26126334 0.076513469 0.26548123 0.12991691
		 0.26234999 0.13112718 0.26002994 0.12603378 0.25768405 0.12438577 0.26156721 0.12077296
		 0.37519789 0.16190386 0.36971569 0.15873915 0.38366458 0.16115201 0.37550434 0.15982324
		 0.37716267 0.15846622 0.25992945 0.13034952 0.25983936 0.13154948 0.26141527 0.13800764
		 0.25852093 0.13226789 0.30175817 0.17380822 0.30733052 0.17646307 0.3053349 0.17669737
		 0.30841205 0.17773771 0.35898551 0.096794367 0.35408267 0.097157478 0.26386929 0.081372559;
	setAttr ".uvst[0].uvsp[1250:1499]" 0.26867425 0.084022284 0.33921966 0.14147878
		 0.3390986 0.14645886 0.39772418 0.22185045 0.39994392 0.22239888 0.40031728 0.22342122
		 0.40205029 0.22222126 0.33616564 0.14813006 0.33103621 0.14506578 0.34303066 0.14739358
		 0.26988196 0.097093105 0.34556448 0.14838243 0.34487954 0.14892316 0.36259311 0.15442598
		 0.38771507 0.17999339 0.34666404 0.061776638 0.28574926 0.22466755 0.28809768 0.22758245
		 0.24114984 0.066051126 0.33501717 0.12210172 0.33777249 0.17786646 0.3417818 0.17973334
		 0.28288066 0.20319444 0.281073 0.20064259 0.28755951 0.20382524 0.27410758 0.20142531
		 0.27177975 0.15145445 0.26639023 0.15427411 0.2680099 0.14953345 0.26913261 0.1471644
		 0.266864 0.19106865 0.26724771 0.18713909 0.27548262 0.19056904 0.37333617 0.20515144
		 0.37848362 0.20865601 0.28875172 0.059791267 0.28858179 0.06512934 0.35288012 0.21245414
		 0.35555044 0.2098766 0.40510681 0.21159667 0.40736511 0.21197784 0.41943422 0.22065043
		 0.40163568 0.20699251 0.40085027 0.20828265 0.39679205 0.20436859 0.30554864 0.10892528
		 0.29994535 0.11372519 0.29731885 0.10988063 0.40752736 0.20274633 0.4096337 0.20797873
		 0.41018218 0.20801997 0.27171022 0.10989612 0.27543887 0.11101109 0.36690632 0.20684063
		 0.37260485 0.20640546 0.37314302 0.20788091 0.37356788 0.20631534 0.37882352 0.20794016
		 0.27385265 0.1062215 0.27673924 0.10627306 0.27375221 0.10470486 0.2824223 0.18906778
		 0.30396238 0.20448709 0.37050623 0.17375928 0.37032592 0.17761922 0.37849137 0.10620093
		 0.38131613 0.10425162 0.37790683 0.10435724 0.28588831 0.20500457 0.29450178 0.21002591
		 0.29487258 0.2117306 0.30013335 0.21311593 0.26197404 0.093964398 0.26568723 0.098432064
		 0.25978786 0.094000459 0.32154211 0.18092042 0.31317326 0.18624043 0.33235717 0.15474528
		 0.33525151 0.15025187 0.33686861 0.15809798 0.30292982 0.14661592 0.30735114 0.20685089
		 0.30835536 0.20990747 0.30478901 0.21366441 0.29309067 0.11233461 0.28914055 0.11056048
		 0.31755593 0.12731355 0.31325823 0.12894613 0.31272006 0.12544668 0.3915441 0.20200729
		 0.31038707 0.13165247 0.30672538 0.13103706 0.38604644 0.20492995 0.38564992 0.20189142
		 0.38774857 0.20140731 0.38034022 0.1928634 0.38062862 0.19155264 0.38431865 0.19699883
		 0.31519207 0.13348335 0.3126325 0.13252026 0.31453031 0.13162154 0.31759456 0.12961823
		 0.38472807 0.19521439 0.38646364 0.19877052 0.38660523 0.19256473 0.31561956 0.13759047
		 0.31835163 0.13702911 0.3962487 0.23366463 0.39445651 0.22985107 0.39755422 0.23277628
		 0.31215355 0.13349104 0.3139638 0.13536823 0.37161604 0.21704286 0.34153977 0.081251502
		 0.33987111 0.081962228 0.42086595 0.22150278 0.42849061 0.22366065 0.31262478 0.06497997
		 0.34364608 0.22100329 0.34781766 0.22329247 0.35310674 0.23026562 0.30718634 0.061024725
		 0.31381187 0.054072142 0.32693678 0.21796215 0.32440034 0.21677762 0.32131293 0.21568841
		 0.32280642 0.21488243 0.38680866 0.18575376 0.38665932 0.1866653 0.32106826 0.072120488
		 0.31937906 0.074968457 0.32085714 0.07067591 0.31558087 0.07348007 0.32575226 0.039448559
		 0.32750067 0.040053725 0.32320556 0.041155815 0.32291973 0.037769675 0.30350921 0.083486617
		 0.29932222 0.084488332 0.30177104 0.080821514 0.30112728 0.087833285 0.32990834 0.23999661
		 0.32694191 0.23630142 0.33027914 0.2380628 0.33443007 0.23568088 0.36819637 0.13387215
		 0.37382799 0.14055175 0.37198424 0.13467038 0.37005818 0.13410127 0.37234735 0.13163441
		 0.30655289 0.14991713 0.31061625 0.14982444 0.30879316 0.15309471 0.30606622 0.15587831
		 0.27792376 0.20244503 0.27485687 0.20955473 0.26363236 0.16444284 0.26321778 0.17422283
		 0.25173834 0.12456858 0.31351319 0.064902663 0.31391487 0.062994599 0.41951662 0.21987283
		 0.41385415 0.21467644 0.41893211 0.21935523 0.27661824 0.10384738 0.27909026 0.10252374
		 0.36282229 0.1408273 0.36560592 0.14323491 0.35663453 0.14175689 0.33042336 0.062484741
		 0.3267411 0.062237561 0.24856591 0.0214414 0.24325104 0.02227056 0.30142343 0.054945111
		 0.29827932 0.13402152 0.30155221 0.1342352 0.3027367 0.13588327 0.38280192 0.21096581
		 0.38581213 0.20738649 0.38650739 0.2116971 0.3125295 0.16175711 0.3151097 0.1659801
		 0.31328401 0.16845477 0.31822801 0.21483862 0.32004085 0.21568066 0.32633421 0.21947622
		 0.28854316 0.090843499 0.28866935 0.084282339 0.29116195 0.084557891 0.28840667 0.088255584
		 0.32974356 0.13874668 0.32166055 0.13744885 0.33155635 0.13752866 0.33602917 0.13934922
		 0.2981171 0.072537661 0.29961577 0.076310039 0.29632747 0.077785552 0.29828188 0.079294503
		 0.31174409 0.18750471 0.29903638 0.080267847 0.40896422 0.22343409 0.31444791 0.12033272
		 0.3132093 0.12282014 0.30704212 0.11954212 0.28050905 0.042541206 0.27642509 0.044330835
		 0.27555472 0.042559206 0.27468696 0.045425236 0.3154676 0.24408835 0.30976391 0.24464196
		 0.31884605 0.24142063 0.28172448 0.043942034 0.24774702 0.092488885 0.35756928 0.11522895
		 0.2815803 0.11383587 0.32807493 0.030587912 0.327117 0.035089076 0.32611275 0.034965456
		 0.28196138 0.098156571 0.35712379 0.19589418 0.34692922 0.14418256 0.28435874 0.22279286
		 0.24191204 0.073928177 0.27955374 0.13399577 0.27750659 0.13727117 0.27948937 0.13046801
		 0.38378814 0.16766167 0.38004151 0.16368067 0.29875568 0.13090062 0.2998372 0.12744749
		 0.36788481 0.1553247 0.37249157 0.15644997 0.28858694 0.10155559 0.36891997 0.13317943
		 0.36907962 0.13090312 0.37050623 0.1290105 0.26856869 0.064140499 0.26814124 0.065203965
		 0.26722196 0.066687226 0.26834983 0.062639236 0.26672497 0.065435708 0.32880878 0.18576407
		 0.32402956 0.18398982 0.4010357 0.20285451 0.40342534 0.20348275 0.40468448 0.2071625
		 0.39969409 0.20402354 0.40251631 0.2060166 0.27787226 0.11389256 0.27636331 0.11296552;
	setAttr ".uvst[0].uvsp[1500:1749]" 0.3249025 0.22863817 0.31958765 0.22423488
		 0.3288835 0.22863305 0.29749912 0.16471064 0.29515579 0.16876376 0.29114652 0.16126525
		 0.29192415 0.16461539 0.36914662 0.11266685 0.36618012 0.11062998 0.40111548 0.22341603
		 0.38592288 0.22623312 0.27782077 0.059721768 0.27626801 0.057635963 0.27406639 0.057952702
		 0.34148568 0.082992196 0.34431815 0.087604105 0.31780058 0.090292454 0.31405908 0.088299394
		 0.38487479 0.22579795 0.38680866 0.22247362 0.38706875 0.22081012 0.2773006 0.20122707
		 0.2839905 0.20484239 0.29676777 0.22208989 0.35952628 0.19909239 0.35721132 0.1971817
		 0.36047131 0.1984306 0.39626417 0.21679568 0.39931303 0.2170248 0.39606592 0.22140241
		 0.26515165 0.083561301 0.27208617 0.075395942 0.27529466 0.076843083 0.31937134 0.11164969
		 0.3160547 0.11498952 0.3085717 0.12048972 0.31272778 0.11857134 0.27904904 0.076168418
		 0.27875033 0.073405385 0.28542736 0.068626165 0.2820541 0.0725016 0.3204065 0.11322302
		 0.36590719 0.18940771 0.36146528 0.18782151 0.36472267 0.18804294 0.36527377 0.18981194
		 0.31989661 0.13681024 0.31495777 0.13472706 0.335594 0.19614655 0.3293058 0.1957165
		 0.33887714 0.13044477 0.28861526 0.1659466 0.2653293 0.10975188 0.26737642 0.10400957
		 0.29013452 0.16972679 0.29438588 0.17119968 0.29590258 0.17701411 0.26430699 0.10572457
		 0.25874239 0.11142308 0.30908155 0.1086781 0.31522039 0.099075854 0.31278184 0.099320471
		 0.32365361 0.05171597 0.32722002 0.050464571 0.33146363 0.043787479 0.31233379 0.097160041
		 0.31409767 0.093039989 0.31340241 0.090405703 0.3178727 0.036425531 0.31774905 0.035192072
		 0.31455863 0.04316175 0.27054113 0.061117411 0.27160725 0.062708795 0.27004418 0.063231468
		 0.26871032 0.061284781 0.32666898 0.053495347 0.33400264 0.10183114 0.33103365 0.10667729
		 0.27141926 0.14037406 0.26848114 0.13792783 0.27341744 0.1295976 0.29528716 0.18271005
		 0.29638669 0.18423188 0.31203768 0.04494369 0.27413073 0.18796825 0.26684856 0.18509972
		 0.27743709 0.18908322 0.35392559 0.14162815 0.24862513 0.10482073 0.24395661 0.10910296
		 0.33750466 0.081143379 0.33823854 0.077177823 0.318501 0.21459657 0.31807351 0.2131958
		 0.31421101 0.21385241 0.26214916 0.12356174 0.35190162 0.10161221 0.35306296 0.10121572
		 0.26310194 0.059994698 0.25874239 0.064869225 0.32814187 0.12232828 0.28607628 0.045633793
		 0.28122237 0.049516916 0.28670457 0.043478489 0.32514712 0.099140227 0.33160785 0.099686146
		 0.3268415 0.10081398 0.32875732 0.099408031 0.31260416 0.21172029 0.31494489 0.21191597
		 0.31511998 0.21282238 0.26212853 0.041464806 0.26139465 0.04290688 0.30537349 0.064864039
		 0.38684469 0.21757329 0.32698056 0.2377435 0.3268286 0.2409597 0.3295221 0.24064302
		 0.31945893 0.15235054 0.35414189 0.19740057 0.32625955 0.23834085 0.42092258 0.2034055
		 0.42114404 0.19987518 0.39279047 0.10193157 0.39376381 0.10158134 0.38867298 0.10680866
		 0.35258144 0.15159345 0.35483202 0.1507901 0.41267222 0.20646209 0.34937811 0.14877379
		 0.35078409 0.149827 0.3517909 0.14922959 0.35789886 0.15018493 0.28919464 0.073462069
		 0.37540132 0.099083543 0.30729961 0.13863593 0.30794853 0.14026332 0.31085056 0.14245468
		 0.31002659 0.14020151 0.31271234 0.14116716 0.32467073 0.086108029 0.32640374 0.082266092
		 0.32420206 0.089058995 0.30496666 0.14168221 0.31431913 0.1454469 0.35747913 0.22620225
		 0.35255826 0.22591639 0.30262339 0.1940273 0.29884583 0.19818854 0.30107322 0.18786269
		 0.33802223 0.22386158 0.33664203 0.22342634 0.33766174 0.222368 0.34259552 0.22459286
		 0.33230311 0.14786226 0.28522655 0.19209862 0.28891912 0.1900695 0.29291552 0.18156415
		 0.25358203 0.038910389 0.25177181 0.042324901 0.32755476 0.098195195 0.32583207 0.10020113
		 0.33403611 0.090825438 0.33640772 0.087053061 0.29909563 0.16270214 0.29526654 0.16027641
		 0.30068436 0.16253221 0.33154091 0.093029678 0.32966629 0.09558928 0.33024824 0.092671752
		 0.32937017 0.097778022 0.33319148 0.093418539 0.32982594 0.095625281 0.33156151 0.093696594
		 0.29857287 0.18408769 0.2889809 0.14163584 0.35055491 0.1740734 0.35156173 0.1579203
		 0.29324517 0.059999824 0.29844669 0.055910707 0.29101774 0.06191051 0.33883339 0.19876021
		 0.32703719 0.21021134 0.39417842 0.20459265 0.3941063 0.20305532 0.39647275 0.20366818
		 0.33885658 0.2219792 0.33548585 0.22095948 0.34687519 0.22491467 0.34479973 0.22497904
		 0.35897264 0.18592113 0.2782611 0.032135487 0.27306208 0.031435132 0.266846 0.032287419
		 0.26440227 0.031419635 0.39059138 0.21883506 0.39204368 0.22191483 0.24720371 0.007832408
		 0.34781766 0.19041705 0.28489175 0.058120072 0.31855506 0.19364619 0.32124853 0.19458354
		 0.31842116 0.19708639 0.32086745 0.075864553 0.32248455 0.070003808 0.31997132 0.078336596
		 0.32300985 0.079567432 0.28714749 0.22193283 0.28669944 0.22320229 0.33334085 0.17653257
		 0.28465489 0.11712158 0.28565913 0.11377919 0.28801271 0.11603755 0.28879809 0.11334664
		 0.33568156 0.1620326 0.33554766 0.16560161 0.28685653 0.11099046 0.26613787 0.17573947
		 0.33609095 0.048978746 0.33208424 0.045134246 0.331801 0.12602091 0.33200699 0.12460464
		 0.26712671 0.12210172 0.26358086 0.12712818 0.3166315 0.036502719 0.31146345 0.034772336
		 0.2883217 0.064995408 0.36498019 0.10212469 0.362194 0.099191725 0.35553241 0.11318952
		 0.33849862 0.23600793 0.3388488 0.23459935 0.33523861 0.22871292 0.32259014 0.18690223
		 0.28712431 0.1203301 0.28446689 0.12316775 0.35959837 0.093863964 0.36040953 0.095524907
		 0.35542685 0.077015638 0.35773405 0.085935473 0.2980012 0.12614453 0.29707938 0.09995389
		 0.3396883 0.1882695 0.33721885 0.18918622 0.30930555 0.08468914 0.28376648 0.17170441
		 0.28067389 0.1664024 0.28565395 0.16722906 0.37193534 0.099943638 0.38476151 0.10919565;
	setAttr ".uvst[0].uvsp[1750:1999]" 0.38378814 0.10697347 0.3856293 0.1077897
		 0.27020642 0.2018373 0.26867169 0.20109057 0.39212096 0.22376108 0.38697863 0.22769576
		 0.37870762 0.14479798 0.3739773 0.15825504 0.36419737 0.1546011 0.36842558 0.15635467
		 0.30909702 0.13071001 0.27561653 0.13576734 0.29935053 0.068314612 0.27683964 0.13230652
		 0.27588433 0.1362772 0.29783127 0.1334756 0.29622445 0.031090081 0.29911104 0.028744221
		 0.25621885 0.031476319 0.25476915 0.029403389 0.29041004 0.15817267 0.28760329 0.1547659
		 0.29377046 0.15449297 0.34759876 0.058096945 0.29949731 0.055207729 0.29862952 0.056155324
		 0.4016434 0.21057439 0.40094557 0.21265244 0.40383473 0.20838052 0.28602734 0.13986939
		 0.28815949 0.13741797 0.28949076 0.13923335 0.31403846 0.17931622 0.292622 0.13784802
		 0.29153532 0.13872606 0.29526398 0.14132428 0.30745926 0.11254579 0.31974989 0.26204395
		 0.3181302 0.2606715 0.3200537 0.26054275 0.32317722 0.25769478 0.2755805 0.14481598
		 0.27842331 0.14301348 0.32412484 0.21109194 0.32188201 0.12812728 0.26012003 0.02301991
		 0.32229659 0.06957382 0.31112611 0.053443849 0.30967125 0.057373345 0.27730316 0.21531761
		 0.27762249 0.21411765 0.37232673 0.2087307 0.35028452 0.15536582 0.27748343 0.16327894
		 0.26749489 0.15866709 0.34732839 0.082278967 0.3436873 0.08651489 0.34813181 0.081905603
		 0.25016242 0.10429025 0.25003108 0.099230349 0.25185165 0.10070843 0.31930697 0.048561573
		 0.28998002 0.17401934 0.2793529 0.17842007 0.26838845 0.17420477 0.2782276 0.17607421
		 0.332728 0.15036261 0.25172547 0.087490797 0.25166106 0.09229064 0.2535975 0.093145549
		 0.24714963 0.015024483 0.24823888 0.014936924 0.25185421 0.013332665 0.39895505 0.21246964
		 0.39888036 0.21430814 0.39778599 0.21534848 0.40110263 0.21607721 0.24878994 0.086808443
		 0.24625868 0.089414358 0.39903748 0.214679 0.40034559 0.21344554 0.28970963 0.092393637
		 0.2903946 0.092839122 0.41674331 0.22532159 0.40601063 0.2182222 0.41508499 0.22296798
		 0.41306102 0.21127224 0.41514939 0.21262413 0.41294 0.20859158 0.41717336 0.21186191
		 0.3139329 0.1696856 0.40834099 0.22667342 0.40660802 0.2253499 0.40344849 0.23100978
		 0.40061855 0.22464174 0.31181109 0.21259063 0.30716828 0.14104354 0.30158567 0.12375492
		 0.30363023 0.12440377 0.27936578 0.090699315 0.2813099 0.08734405 0.27719244 0.088186085
		 0.29936853 0.096959174 0.30054793 0.10053849 0.32754964 0.18424219 0.32056355 0.18138391
		 0.40007266 0.22449756 0.39928213 0.22532159 0.25702229 0.12681913 0.26048055 0.12737536
		 0.32458833 0.24878258 0.32687241 0.24855602 0.32474801 0.24511576 0.32261589 0.25068551
		 0.36889678 0.10112041 0.38540784 0.11062998 0.38267058 0.11360925 0.32049665 0.10072899
		 0.32994953 0.092617691 0.27751175 0.15586287 0.27480283 0.057674587 0.28405744 0.17493093
		 0.28522655 0.17787671 0.28512868 0.18254268 0.39391574 0.22133547 0.39554828 0.21955097
		 0.39878765 0.21809858 0.40239528 0.21657681 0.40076786 0.21792096 0.3039006 0.11350113
		 0.30340877 0.11848891 0.34607691 0.073248327 0.23757569 0.087400675 0.41447729 0.2063024
		 0.34703743 0.083576739 0.31912413 0.22318685 0.34168908 0.22133547 0.34300232 0.2239877
		 0.29514551 0.17250782 0.39392859 0.098452687 0.39250466 0.097239852 0.39122227 0.096014142
		 0.36900243 0.18963689 0.31841344 0.17196447 0.32431796 0.17408115 0.32260302 0.17410433
		 0.33115208 0.17677206 0.36703765 0.17680299 0.3435972 0.1465258 0.3411921 0.15494096
		 0.31672937 0.20545012 0.31593364 0.061065912 0.36876032 0.12189829 0.37057829 0.12131119
		 0.36937833 0.12903881 0.3685827 0.12642777 0.35929197 0.15224236 0.3735061 0.11754906
		 0.26070714 0.11861771 0.27909541 0.039180756 0.27948678 0.035009205 0.28115281 0.16533893
		 0.27873489 0.039173067 0.26372504 0.17548454 0.26462632 0.17694455 0.2680099 0.17646563
		 0.27415392 0.1788733 0.26643145 0.17828101 0.26926392 0.058328688 0.27189305 0.056961298
		 0.25180012 0.037100136 0.25186193 0.036623776 0.36357936 0.20112151 0.35242951 0.2084474
		 0.31603155 0.10143971 0.28706253 0.15555131 0.29532319 0.14380401 0.28488407 0.19242561
		 0.30560783 0.074610531 0.30984631 0.074262917 0.27806023 0.19219387 0.27472556 0.19316208
		 0.27014205 0.19097847 0.26722971 0.19297153 0.33264557 0.20563811 0.35179603 0.16496301
		 0.32175842 0.26004839 0.29841578 0.19380844 0.29637122 0.041812479 0.33680943 0.066174746
		 0.33984795 0.23668516 0.28246608 0.10432887 0.28406259 0.10533315 0.27077806 0.071031272
		 0.32271373 0.24332613 0.32346308 0.24366087 0.31911126 0.038346469 0.3187868 0.037357688
		 0.31004202 0.12311625 0.31007293 0.1292088 0.31227714 0.1291135 0.31062141 0.12986797
		 0.3586688 0.17930591 0.30071273 0.12357205 0.30300191 0.12035072 0.38096339 0.2072655
		 0.37826991 0.20755386 0.27231279 0.20525956 0.27171022 0.20539343 0.31697142 0.21452701
		 0.31582296 0.21314174 0.26605031 0.15824473 0.30177104 0.21673644 0.33929688 0.13739741
		 0.40115413 0.22043931 0.30274954 0.13376141 0.30698806 0.13793552 0.35210761 0.11683321
		 0.35694352 0.11757737 0.35884133 0.11498952 0.25163791 0.039124131 0.33285674 0.22193027
		 0.32926717 0.21915442 0.33227995 0.21956897 0.38742414 0.093135297 0.38799575 0.093488038
		 0.40040481 0.22393876 0.39214668 0.10043287 0.39680752 0.096693933 0.39623585 0.098457813
		 0.3931587 0.10100967 0.24950323 0.025978625 0.38481304 0.10601294 0.38558814 0.10726184
		 0.38410231 0.10391945 0.24843715 0.028515041 0.25034526 0.027842939 0.32026231 0.25120568
		 0.31179306 0.064488113 0.31578693 0.06064105 0.31953356 0.055560529 0.32367939 0.24897832
		 0.31421357 0.060198128 0.31386596 0.061941445 0.31237245 0.21300006 0.26608896 0.059126914
		 0.26199207 0.063988566 0.26790178 0.057623088 0.31324536 0.11966062 0.33445585 0.096856177;
	setAttr ".uvst[0].uvsp[2000:2249]" 0.33307821 0.095872521 0.33065766 0.10370058
		 0.3341597 0.09872818 0.30395985 0.12915987 0.30097795 0.13138467 0.29051563 0.11828041
		 0.24396691 0.10196757 0.24098761 0.106152 0.24346992 0.10623443 0.29731369 0.11320245
		 0.27412042 0.11037248 0.27714095 0.05453819 0.39370975 0.22764677 0.36152965 0.18738627
		 0.38894853 0.21398628 0.25052807 0.039937854 0.25028858 0.10352033 0.25485927 0.097304225
		 0.39137158 0.094067395 0.38906953 0.093441725 0.31716713 0.264328 0.31791645 0.26204658
		 0.31922716 0.26225257 0.24176784 0.017135978 0.24456431 0.018124819 0.2431532 0.019064665
		 0.24338496 0.020431995 0.35513845 0.11339039 0.41888317 0.2216419 0.4134447 0.21879131
		 0.40909806 0.21493387 0.28576985 0.1677826 0.40549818 0.20910919 0.31038707 0.13107824
		 0.25019333 0.087485671 0.35237545 0.11621267 0.29058 0.15778124 0.39652938 0.2178334
		 0.31978333 0.077800989 0.32028031 0.075244009 0.33973977 0.23379594 0.34232256 0.23538476
		 0.34725371 0.23285609 0.37946984 0.14798844 0.38144746 0.15326464 0.38459411 0.089174867
		 0.38174877 0.20769554 0.34576535 0.14605463 0.34573701 0.14699966 0.26128909 0.029686689
		 0.26233199 0.02847898 0.36370555 0.14641511 0.35445607 0.1445843 0.25758106 0.13056064
		 0.255588 0.12792897 0.25677764 0.13069457 0.32758307 0.095339477 0.32798222 0.09633857
		 0.36683166 0.12316519 0.36889678 0.12568617 0.36632952 0.12370598 0.36847192 0.12498313
		 0.36459908 0.10351002 0.36877838 0.11509508 0.34760389 0.18348515 0.35305268 0.18429887
		 0.28043443 0.074880898 0.35242179 0.18543959 0.35363463 0.18539834 0.38509113 0.20112926
		 0.38551345 0.20473164 0.38447571 0.20402354 0.38363108 0.20413685 0.35412899 0.1965276
		 0.25348422 0.031934619 0.32108375 0.24666333 0.28535786 0.18672973 0.30985406 0.13819045
		 0.33326364 0.087822974 0.3355605 0.084158719 0.2814799 0.13779908 0.28106532 0.13621545
		 0.2779263 0.13716304 0.285157 0.084058285 0.3045392 0.11603755 0.30223972 0.11621523
		 0.31200421 0.092071772 0.26926136 0.075864553 0.33922994 0.12075239 0.33826432 0.11754906
		 0.38436753 0.15430236 0.35381743 0.071618378 0.38751167 0.20599341 0.3007153 0.092473447
		 0.37393096 0.12507844 0.29428032 0.059899449 0.28000954 0.030623972 0.28137428 0.029879808
		 0.34917983 0.2349419 0.28574154 0.029037774 0.30213928 0.20035672 0.4170472 0.22855842
		 0.34822193 0.14817643 0.34793869 0.14990687 0.34715071 0.14873779 0.3492468 0.14907253
		 0.34654042 0.14817125 0.34503663 0.14739871 0.34760389 0.14839274 0.33274084 0.23024243
		 0.27768683 0.19119215 0.35553756 0.19635254 0.37423739 0.13138211 0.3733387 0.13247389
		 0.37516439 0.13385153 0.386152 0.20123482 0.26664773 0.18614256 0.34536362 0.12126994
		 0.27890998 0.063040972 0.27646372 0.064101875 0.35550925 0.11817735 0.38254443 0.2309866
		 0.26980469 0.064686418 0.2690708 0.060386121 0.34424865 0.19046348 0.34890947 0.19305915
		 0.34116119 0.22439456 0.35017893 0.19341183 0.37389234 0.10934246 0.23944001 0.10061568
		 0.32024169 0.18176758 0.31823316 0.17123061 0.32439005 0.17368716 0.30087236 0.16381192
		 0.30457523 0.16466945 0.29642528 0.17187947 0.29950505 0.17406058 0.38962835 0.21907461
		 0.38898715 0.21742135 0.28138977 0.046040654 0.29605964 0.083605111 0.27189049 0.05881536
		 0.27320117 0.059350967 0.38036081 0.22027451 0.38069817 0.22164702 0.39923832 0.20451283
		 0.38268864 0.22546834 0.37226492 0.15775549 0.2587398 0.093212485 0.33131173 0.1763832
		 0.3301298 0.098532498 0.33107743 0.096601248 0.38542849 0.20039022 0.39312521 0.099750519
		 0.28318709 0.12808347 0.32143393 0.10875535 0.31324536 0.21246707 0.31604442 0.2137211
		 0.25948659 0.07453841 0.26273882 0.17537642 0.2624504 0.17104006 0.33225417 0.24066609
		 0.39405221 0.22828543 0.29593605 0.23158658 0.41064051 0.20154119 0.40725434 0.20086652
		 0.41031089 0.20152837 0.3341597 0.12524325 0.32655567 0.036734462 0.32813931 0.035936236
		 0.32544839 0.18377095 0.32837364 0.032163799 0.41134089 0.20771611 0.34432849 0.1915012
		 0.39125058 0.23018324 0.38925496 0.22902191 0.38815027 0.22822624 0.37512317 0.11301959
		 0.37367606 0.11149776 0.37598071 0.1152727 0.37462625 0.11523926 0.40072671 0.21981096
		 0.40122885 0.21878099 0.37742528 0.1134882 0.39723238 0.2209183 0.39847609 0.22092342
		 0.39724523 0.21931922 0.39833447 0.2201767 0.31567362 0.05128336 0.31443503 0.050147831
		 0.3118265 0.053670406 0.39722466 0.22039551 0.31315008 0.051674783 0.2658855 0.17953503
		 0.31359556 0.051793218 0.30982316 0.057919204 0.31115186 0.058547556 0.27056432 0.18045694
		 0.30792022 0.061256468 0.30928239 0.059827328 0.26023075 0.065137029 0.24625868 0.092092395
		 0.31093043 0.12381148 0.33025599 0.10544646 0.2811065 0.16570461 0.26638249 0.13991058
		 0.26802281 0.13995177 0.34299204 0.080909014 0.34375682 0.081547618 0.32559776 0.037288129
		 0.30542758 0.15395987 0.31068063 0.14771807 0.29024526 0.13785315 0.3220571 0.044323087
		 0.32369739 0.041580677 0.3241815 0.042072535 0.34837899 0.18274611 0.31440926 0.17032933
		 0.26216719 0.17990839 0.34042475 0.07644397 0.38260111 0.15887821 0.27308786 0.070163488
		 0.40689129 0.20466983 0.30933392 0.17666388 0.31443247 0.17889386 0.40476948 0.2048707
		 0.40652823 0.20885944 0.40688869 0.20207167 0.40574023 0.20341325 0.40533599 0.20175493
		 0.39279559 0.093106925 0.29860377 0.18707216 0.39364281 0.20408273 0.36775094 0.13242757
		 0.28900665 0.13604546 0.33520517 0.22155941 0.33468759 0.22232676 0.33342326 0.2203595
		 0.41818792 0.22232425 0.41746691 0.22455418 0.42150968 0.20273864 0.3798947 0.22181952
		 0.29177997 0.090202332 0.29210183 0.088698506 0.26356027 0.18728077 0.31346679 0.13402665
		 0.3186658 0.13670725 0.31442213 0.13511842 0.24417548 0.015009046 0.2811915 0.074924707;
	setAttr ".uvst[0].uvsp[2250:2471]" 0.28213906 0.07498908 0.27802932 0.21530211
		 0.32671273 0.23863959 0.32560548 0.23967218 0.2692408 0.14101267 0.32597375 0.23633754
		 0.32541749 0.23699158 0.27654868 0.14278173 0.31100509 0.090977371 0.406057 0.22327441
		 0.40448621 0.22332078 0.40186745 0.22362202 0.40368283 0.22260237 0.28028247 0.20275921
		 0.27350503 0.20194805 0.31029695 0.21879393 0.31638172 0.2216779 0.33882824 0.044106781
		 0.34211656 0.049975276 0.38847989 0.18661892 0.3797428 0.19442385 0.34737217 0.14018869
		 0.34633958 0.1406213 0.35627401 0.14276111 0.3723782 0.21854925 0.30772194 0.029920995
		 0.31260416 0.030098677 0.3913562 0.20280039 0.24598315 0.013713777 0.33443522 0.097958267
		 0.3913433 0.10289204 0.38637352 0.10808331 0.37691543 0.098426938 0.38526109 0.096384943
		 0.38311869 0.098774552 0.36313644 0.15349126 0.2709094 0.20202792 0.37492749 0.10924464
		 0.26340574 0.084197342 0.28919721 0.09390521 0.41268763 0.21258807 0.40743205 0.20841396
		 0.41138473 0.21132886 0.41138729 0.20924312 0.27311105 0.047673225 0.27129048 0.050611317
		 0.354711 0.18554777 0.35562769 0.18491429 0.35472903 0.18495291 0.29054654 0.14075518
		 0.31091756 0.13120186 0.31130382 0.13198984 0.31437838 0.21302581 0.33623001 0.17827845
		 0.34082389 0.18010157 0.29214561 0.027608633 0.33233917 0.18649793 0.33669096 0.18817937
		 0.39830616 0.23266554 0.26678935 0.05723685 0.369968 0.13091862 0.23748298 0.077509999
		 0.38054365 0.2018348 0.23908982 0.075197637 0.24030265 0.072388291 0.32408106 0.24163437
		 0.32455742 0.24080777 0.35796064 0.14268649 0.29369578 0.20907575 0.38216332 0.098898172
		 0.35002702 0.061967194 0.3522132 0.064781666 0.36796206 0.19002569 0.32217041 0.25038946
		 0.33797333 0.1233815 0.338442 0.12328881 0.34143418 0.12252659 0.33762568 0.12163049
		 0.33863771 0.2336337 0.33608839 0.23226643 0.34007454 0.23528433 0.29523566 0.23083985
		 0.29049504 0.20732212 0.35910654 0.092084646 0.35816154 0.091845155 0.29174137 0.23139346
		 0.31249088 0.13984102 0.31017849 0.13996726 0.40798312 0.21144992 0.34038097 0.18963689
		 0.33530301 0.18718547 0.33246794 0.18615031 0.28253049 0.072419226 0.33935353 0.13982046
		 0.26817727 0.061068475 0.34230196 0.089365423 0.34183589 0.12281758 0.34667692 0.12131631
		 0.29648197 0.23152739 0.3524707 0.1499635 0.36175883 0.15349126 0.35767224 0.15187931
		 0.2479376 0.0079277158 0.25432107 0.012892365 0.25323442 0.013695776 0.28124037 0.19660228
		 0.26892921 0.03234154 0.39803323 0.20327419 0.39789417 0.20379436 0.2766079 0.18123716
		 0.31968293 0.048976183 0.34421259 0.18118048 0.28862554 0.095166922 0.3456057 0.078954577
		 0.33641025 0.17871106 0.34052518 0.18036163 0.26836011 0.055843771 0.32463214 0.24152362
		 0.3262544 0.2401073 0.33680168 0.082765639 0.32980531 0.098099887 0.32389826 0.21722311
		 0.37189671 0.099552214 0.327117 0.21887887 0.32691872 0.21830201 0.42216632 0.22018182
		 0.31440926 0.21348423 0.28232962 0.039731801 0.28021809 0.044565141 0.26875925 0.06413275
		 0.26869744 0.066061437 0.38482332 0.10016769 0.29942521 0.21042246 0.31309345 0.090225518
		 0.35131708 0.195647 0.35252735 0.19558001 0.35070166 0.19485646 0.34938067 0.19371319
		 0.35069138 0.19438261 0.35248873 0.19518089 0.35127333 0.19503152 0.35108534 0.19440329
		 0.2679584 0.032501161 0.33100274 0.241364 0.39200506 0.10161483 0.24736594 0.026109934
		 0.3798947 0.14797556 0.33596995 0.084872007 0.34444433 0.086290836 0.35685083 0.15069222
		 0.32712731 0.033065081 0.27653837 0.043571174 0.37099543 0.14555246 0.37626398 0.14577389
		 0.35710061 0.18570739 0.35682765 0.18599325 0.35608348 0.18550909 0.35502511 0.18517697
		 0.4015249 0.23087329 0.40002111 0.23171538 0.27241063 0.21212971 0.23863146 0.096318007
		 0.33223099 0.09268719 0.38450921 0.20500982 0.38494954 0.20607066 0.38251352 0.2068792
		 0.34121785 0.22375339 0.32780713 0.18469024 0.26190966 0.17643213 0.37868965 0.14588463
		 0.34528899 0.14783907 0.27983439 0.046558261 0.37302199 0.15738469 0.36836377 0.15589893
		 0.38889185 0.09334898 0.33787289 0.1882953 0.32051468 0.2616809 0.30860257 0.060344934
		 0.33805314 0.22197402 0.25588155 0.015923142 0.25782827 0.018426061 0.36572435 0.15481997
		 0.38401732 0.19744438 0.29498586 0.16057253 0.30046809 0.16388404 0.2428648 0.015992701
		 0.24362701 0.01578927 0.25292543 0.014164388 0.25407389 0.013507783 0.25402498 0.014383316
		 0.40418753 0.22257912 0.29342797 0.17056364 0.37499189 0.098426938 0.3767069 0.097996891
		 0.40218675 0.22874123 0.3142007 0.17910761 0.3438392 0.18151784 0.31348741 0.063038349
		 0.307758 0.17629313 0.32513425 0.25373697 0.29010618 0.16927361 0.32080564 0.074628592
		 0.32068205 0.21517086 0.42045134 0.20543468 0.31816107 0.17150611 0.30780432 0.1378969
		 0.31965461 0.047928154 0.36470723 0.12123394 0.35476246 0.15020812 0.35192996 0.19710189
		 0.29875055 0.1319924 0.33742741 0.041593552 0.30783266 0.13847631 0.31350803 0.21299231
		 0.33324814 0.026792347 0.28073567 0.029771686 0.35543713 0.075934112 0.34799531 0.083180189
		 0.40137818 0.22678673 0.36178714 0.22727859 0.28393129 0.2232461 0.34479198 0.12157124;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 2354 ".vt";
	setAttr ".vt[0:165]"  -0.46749777 160.78416443 15.96990967 0.74565238 162.055023193 15.50468445
		 -2.11609817 161.89004517 15.27845764 3.15207767 161.42671204 15.34524536 2.48709321 161.05418396 15.30673218
		 -1.91853046 161.46391296 14.98144531 -0.90998614 166.4841156 13.95022583 -2.63540578 163.20019531 14.50701904
		 -4.39107847 162.89181519 14.43238831 4.31171608 163.25767517 13.89227295 2.24675941 172.75683594 10.97509766
		 -7.36364794 162.050582886 10.58424377 7.68879557 162.40393066 10.12968445 7.24967337 164.63098145 8.18940735
		 8.15962219 163.51228333 8.77966309 8.5283947 162.92881775 7.76702881 -8.0068244934 164.8344574 5.91661072
		 -9.54698563 162.79214478 6.62457275 -1.4714824 177.55899048 4.91818237 -8.28676605 169.79367065 5.82925415
		 8.55125046 164.86659241 3.70254517 -5.84390974 174.29052734 -3.95925903 7.72828865 170.70449829 -3.99797058
		 -3.83207345 173.62359619 -5.32873535 1.3145417 161.50334167 -9.45890808 -6.080830574 174.81336975 4.11766052
		 3.74461174 176.060501099 1.56257629 1.71224344 175.68339539 9.13031006 -10.035535812 162.94540405 1.44769287
		 0.057337433 178.70706177 1.47068787 3.36963558 176.073471069 -0.12359619 1.035349727 174.4980011 -6.85012817
		 0.11804705 175.68528748 -5.26594543 5.55460405 165.54559326 -7.6031189 -4.61205578 168.71472168 -8.96858215
		 4.55331993 170.75086975 -8.3817749 6.97581863 172.6374054 -4.58233643 -6.75809097 173.140625 6.79174805
		 9.038805008 166.48231506 -3.36791992 -6.25190926 175.13925171 3.35150146 9.032814026 162.73953247 -1.97512817
		 6.96195984 172.88017273 -3.53994751 -3.13645506 175.77488708 5.99769592 -8.41447449 169.4384613 -4.57414246
		 6.3089962 166.84843445 -7.23451233 -6.32130146 166.82981873 9.6245575 7.96421671 173.43130493 2.3152771
		 -2.23474216 167.69151306 -9.30625916 4.11596012 165.95381165 -9.31452942 2.81235838 171.83250427 11.56488037
		 6.047131062 162.10606384 -8.39764404 -7.29692698 168.67950439 -6.08380127 -6.092293262 162.11553955 -8.37557983
		 -8.70831108 170.45817566 0.1946106 6.72241735 170.28715515 7.81559753 -9.40378761 168.78704834 -0.85147095
		 -4.1066432 172.45863342 -6.32824707 -3.52827287 167.39752197 13.415802 4.88781643 169.48614502 -7.6782074
		 -0.90885854 175.68370056 7.95724487 0.0077740503 160.58078003 -8.9680481 4.42600393 174.16249084 8.76748657
		 -2.77078557 171.86521912 11.56599426 1.61149001 177.81109619 2.18766785 5.43420649 168.16137695 11.34448242
		 -9.0048904419 162.73043823 -1.99812317 6.0090055466 169.5983429 10.91960144 7.09419632 165.51248169 -8.064422607
		 -2.96989012 175.51515198 -4.85404968 -6.14706373 162.13859558 -7.59825134 9.079900742 162.59936523 -4.10757446
		 -7.93948889 164.0026245117 -6.074478149 0.0074009513 163.95483398 -10.72360229 -0.926265 176.20213318 6.74746704
		 4.23882198 164.2644043 -8.15391541 -1.14403653 172.25007629 12.43389893 8.63625336 170.015396118 -1.11779785
		 8.37442398 171.84925842 2.25878906 0.056378584 171.81381226 13.42605591 -0.46260053 177.35671997 -3.47016907
		 3.54204416 167.39996338 13.42126465 -8.51585197 171.59092712 -1.037216187 -4.74669886 175.5184021 3.50741577
		 -5.96175385 169.55497742 10.97434998 -6.70137262 166.43234253 -7.28111267 0.15552859 178.14761353 6.047653198
		 8.32978821 162.47805786 -5.21917725 -3.10008335 175.85496521 7.99633789 7.53059244 165.17176819 -6.64241028
		 -8.088199615 171.76142883 4.3556366 7.6892395 162.36891174 -6.32209778 4.66944122 170.25640869 11.62628174
		 -1.57311463 170.24966431 -9.62905884 0.0098560862 176.19354248 -6.33985901 9.045175552 166.42811584 4.12748718
		 7.69754314 163.071578979 8.074020386 -1.15500438 168.87016296 13.85865784 4.36189699 176.65689087 2.43855286
		 0.010757779 167.80783081 -11.0337677 7.23042345 173.53276062 -1.72201538 0.48074526 177.36138916 -3.46182251
		 -7.6637702 162.37097168 -6.30834961 3.68502569 175.7696991 -3.88420105 -1.47134876 162.534729 -9.42320251
		 6.27258873 175.1381073 3.35021973 -8.010284424 167.43345642 -5.77090454 0.0079159308 164.11991882 14.61943054
		 9.47631836 169.12168884 0.061096191 -0.26949027 155.081817627 16.55041504 -2.46031141 177.40432739 0.37934875
		 9.040708542 168.10069275 2.94624329 9.21074677 169.96903992 -1.043014526 -6.42227888 163.83656311 10.42579651
		 -8.6429081 163.5005188 7.36383057 5.76205158 162.82733154 13.046890259 -8.51261711 163.18885803 5.87599182
		 5.86418152 163.61112976 11.96203613 5.069336414 175.24153137 -0.16567993 8.19685173 164.1776123 8.077301025
		 1.58807147 170.24996948 -9.63008118 5.42450857 167.85255432 10.75526428 1.67606306 168.348526 -9.99760437
		 6.87734365 168.19230652 8.089675903 7.29636383 174.41705322 1.39611816 5.90877199 170.34025574 10.04045105
		 0.011707902 171.19822693 -8.91764832 2.51454806 168.37518311 13.030807495 -6.91664076 174.37042236 0.49508667
		 -4.65820074 170.24755859 11.62564087 3.48265362 173.51570129 10.034393311 0.0095456988 162.05015564 16.74945068
		 -6.81128645 170.29684448 7.39801025 -7.27666569 174.41833496 1.39076233 -5.67230463 169.18254089 10.85784912
		 8.73174095 170.45184326 0.19680786 -7.71667528 169.018035889 6.4414978 -8.36523056 170.29370117 -4.79135132
		 9.15032578 162.74249268 3.80299377 -4.79556513 166.96478271 11.82762146 0.0095541161 176.65252686 9.14428711
		 -8.49268341 170.65263367 1.74984741 4.035633087 161.86248779 -9.17996216 -8.33369827 166.22476196 7.64663696
		 7.38182449 171.75447083 7.6058197 -8.74530983 167.034072876 -4.41867065 -9.35291862 167.72183228 -0.62860107
		 -0.20014901 165.39007568 14.19454956 8.46190834 169.43199158 3.97077942 -5.016218662 167.16876221 12.57569885
		 8.11909485 169.32992554 -6.0066070557 9.3711834 167.72494507 -0.6295929 6.77636862 165.51481628 -6.62045288
		 -1.1744225 171.096633911 -8.45826721 6.096805573 174.81614685 4.11886597 5.014475346 175.90962219 -1.92222595
		 -4.34203005 176.65675354 2.45118713 -1.52025163 176.96960449 3.27310181 -7.1419692 168.15817261 7.13288879
		 -0.94315159 166.15478516 -10.38804626 -8.034236908 162.65214539 9.10426331 -0.855946 161.14337158 -9.77914429
		 -6.43043804 161.4618988 11.56446838 0.0076493649 173.24780273 -9.13900757 -8.53136063 169.10125732 1.37702942
		 5.33250713 168.63858032 11.94581604 -8.63389969 169.43078613 3.014907837;
	setAttr ".vt[166:331]" 1.18715 175.67405701 8.36590576 -8.54133987 166.21720886 -1.56613159
		 6.31786823 166.54676819 9.44537354 8.51939011 170.7504425 4.0074310303 -6.49927616 173.16708374 -2.80969238
		 5.52159834 161.85714722 12.69445801 -7.94478035 173.42955017 2.33119202 -7.57000399 168.34381104 -4.66349792
		 -5.3927269 167.82926941 10.77670288 -2.63358116 177.046188354 -1.13835144 -8.037490845 164.26034546 8.72946167
		 7.14472818 168.24584961 -6.50050354 -9.07998848 162.60345459 -4.077804565 7.16305399 168.15487671 7.12980652
		 -1.13066661 174.66938782 -5.34783936 6.39319134 164.30755615 -7.64295959 0.018310862 168.43182373 -9.6421051
		 6.97024584 171.49450684 7.93910217 5.90806532 173.36491394 -3.75007629 -5.41691828 165.80274963 -8.88088989
		 -8.25303841 165.75224304 4.72216797 -4.99621534 175.90945435 -1.92199707 -7.67962027 163.076034546 8.072280884
		 -2.49408054 168.37796021 13.029891968 1.14500153 174.67822266 -5.337677 -9.55504227 165.50267029 0.38986206
		 2.96815062 173.30671692 -6.23129272 9.94826508 163.61984253 0.046417236 -0.29721636 156.58657837 16.54837036
		 10.015205383 162.92956543 1.76266479 1.48919249 156.20111084 16.41290283 0.015331239 172.28788757 12.29092407
		 3.28971291 163.03302002 15.058227539 -0.66997683 167.0076751709 13.98234558 -4.76390982 175.23735046 6.32313538
		 -6.0078673363 162.8677063 12.87646484 -4.80207109 172.27888489 -6.92533875 0.84543723 175.22262573 9.71624756
		 1.41540587 162.50733948 -9.39161682 1.4916476 177.16293335 6.29205322 -4.40785456 174.16294861 8.76600647
		 -2.14832735 175.61134338 -3.25119019 8.05768013 164.23680115 8.74891663 -1.15560389 172.35148621 -7.65797424
		 -9.02110672 166.48927307 -3.36036682 -4.42229462 166.98402405 -9.23930359 -8.61037064 170.018310547 -1.12649536
		 3.66080308 176.84333801 4.42443848 7.077127457 166.76463318 9.11605835 -5.0555439 175.23497009 -0.19070435
		 8.15502167 169.014953613 6.78862 -1.091786265 176.47807312 -1.59355164 6.54619932 162.25386047 -6.82009888
		 -1.32573414 163.041488647 14.92417908 0.87324315 175.55357361 8.24263 -6.87442923 170.89996338 8.50097656
		 -3.64132643 176.8447876 4.41772461 7.47281313 172.4099884 5.5612793 -7.11164141 164.85795593 -7.067886353
		 -1.96014643 172.18057251 11.46200562 -3.99021912 161.86174011 -9.18559265 8.55269814 169.10249329 1.37013245
		 8.17633629 165.96160889 8.45785522 8.3345089 168.18533325 -1.34448242 -9.025949478 166.42900085 4.12667847
		 -2.33172107 170.10971069 -9.04057312 7.89280653 170.34953308 5.27708435 2.61225486 176.42976379 4.23117065
		 0.010229427 164.055053711 15.94140625 -8.022403717 170.37110901 -2.17411804 -6.85620165 166.7820282 9.26260376
		 1.17902422 168.87301636 13.86149597 -7.834764 168.23492432 6.96917725 0.94394833 164.69195557 15.31784058
		 1.015670061 163.28027344 -9.039505005 -0.0034560682 169.48106384 14.55735779 0.043950096 162.073196411 15.24673462
		 -2.28722763 163.27101135 -9.25035095 1.56980836 156.39875793 16.84851074 -1.18698871 166.9513092 -9.16078186
		 -2.42411256 164.89242554 -8.98049927 -0.097144254 158.4552002 16.11709595 -0.01245709 178.3009491 -1.47486877
		 6.20788765 161.51327515 12.0065917969 -1.18794358 174.48455811 -6.72790527 7.92570114 164.58529663 -5.50115967
		 -0.84765172 175.14291382 9.8140564 8.74650383 167.062896729 -4.44979858 -0.032709319 161.13442993 -8.79866028
		 2.058299065 172.63893127 11.8765564 2.16521978 175.61158752 -3.25212097 7.984972 162.57151794 -4.93829346
		 -1.51348889 176.60186768 7.60542297 -8.46926689 169.076934814 4.21316528 -0.89660299 176.13601685 8.18592834
		 -6.28370428 166.89042664 -7.23521423 0.79494536 168.48678589 -9.43693542 7.30774498 163.41899109 -5.67713928
		 -4.067486763 161.97914124 14.0070495605 -8.71548271 165.74497986 0.86616516 4.27877665 175.19555664 6.21385193
		 3.42211723 167.2215271 12.99765015 8.83908653 165.16416931 -0.27529907 -0.78231508 164.2303772 14.80172729
		 -2.88652086 171.53491211 -8.7039032 7.89885426 165.10430908 6.045501709 1.96867359 168.15922546 -9.34686279
		 8.30454826 167.9959259 6.260849 2.41330671 164.7741394 -9.028717041 7.94973707 169.14350891 -3.048233032
		 1.10159671 162.071762085 -8.96963501 -6.79854679 170.2623291 9.092712402 4.74048328 162.0066375732 -8.12394714
		 2.2995472 173.56568909 -7.46972656 -7.22890329 164.64956665 8.18052673 8.051986694 172.03237915 -2.11264038
		 -8.9171257 171.21748352 -2.067642212 1.83625603 159.46099854 16.047973633 -9.072750092 170.83929443 -0.080978394
		 3.28475714 172.073440552 -7.17034912 -8.80530739 171.63795471 1.92318726 -3.38208556 167.21453857 13.012268066
		 9.26502609 163.23750305 -0.014251709 -9.24990273 163.22663879 0.0082397461 -1.2589283 177.80030823 1.74368286
		 8.27111244 165.71658325 -5.56048584 0.26795617 160.9588623 -10.098556519 6.9968133 162.25756836 -7.45539856
		 0.7008884 167.20158386 14.5266571 5.76387167 174.62423706 5.59741211 4.43675375 171.76800537 10.85609436
		 -1.84705758 162.91978455 15.53581238 -5.6439662 171.96923828 -4.9427948 -1.80387437 159.32521057 16.19380188
		 2.34401798 170.13665771 -9.037689209 1.80410695 170.27996826 13.10491943 1.19290495 171.10948181 -8.44950867
		 5.63517523 168.90985107 -8.34889221 9.07172966 171.63243103 -0.13183594 -4.50048637 172.787323 9.99029541
		 -5.011240959 161.90487671 14.015716553 8.85029984 167.71177673 -2.53703308 6.6850915 170.43077087 -5.33782959
		 1.477265 177.68151855 0.52798462 -7.8949585 171.64898682 -3.70892334 -6.34632111 165.50114441 -8.24580383
		 8.82852364 171.61947632 1.90136719 -4.72331953 169.63314819 -7.5135498 -8.40731049 163.97781372 -3.60546875
		 -1.55358994 168.58149719 13.92529297 -7.80663824 162.84197998 -5.68002319 -0.51623607 166.23622131 14.66905212
		 -8.52804565 162.69761658 -5.36952209 -1.017706513 166.41766357 14.93667603 -8.70818138 165.13371277 -4.70410156
		 4.36747074 162.88935852 14.46739197 -8.083086014 164.53083801 -5.25128174 1.82872033 166.48994446 14.19630432
		 -6.10717535 169.54260254 8.9548645 -1.47395074 156.19644165 16.42037964 0.74494153 176.87153625 4.98931885
		 7.083974361 169.75152588 8.47930908 1.1117872 174.69291687 9.29161072 8.26699257 171.8299408 5.094787598
		 -1.81521094 166.50706482 14.18443298 -4.25402498 175.18942261 6.24601746;
	setAttr ".vt[332:497]" -0.13087395 168.17829895 14.40240479 -3.34796572 176.074829102 -0.12242126
		 8.41879654 166.1086731 7.5708313 -7.68049002 166.6209259 8.89694214 -5.37235403 170.20211792 -7.95346069
		 8.68192291 164.72813416 -4.92736816 1.87277842 162.071456909 -9.17955017 -1.098797679 174.75489807 9.19618225
		 -1.55146277 156.39176941 16.84114075 1.63282657 171.65988159 -8.089385986 -8.062395096 167.73339844 7.3331604
		 -3.45996165 173.52941895 10.027770996 6.19526815 161.89416504 12.94265747 3.76033092 174.8789978 7.67527771
		 -6.97521353 162.25575256 -7.46594238 1.013001323 166.40982056 14.94929504 -2.27081609 173.5741272 -7.46578979
		 8.33161736 170.94804382 3.41676331 0.70422733 176.51678467 -2.11889648 -8.90809059 167.9083252 -2.64027405
		 -0.32887715 177.35092163 2.31852722 2.98655581 175.51564026 -4.85426331 0.30315048 177.21206665 -0.63700867
		 1.14102793 156.050643921 16.86273193 -7.46228361 162.82872009 -5.30525208 7.52972174 169.043640137 7.32647705
		 9.59045219 162.73815918 6.55854797 6.13042021 169.4987793 8.96820068 7.92029715 164.047714233 -4.79029846
		 -8.83031845 163.074401855 7.11534119 -0.7984516 169.72674561 -9.24424744 1.56122041 166.40130615 13.78511047
		 1.17906415 172.35395813 -7.65486145 -0.017177111 175.74615479 10.59083557 -9.029712677 169.70973206 3.25567627
		 9.093105316 163.40893555 -1.088348389 -2.16573763 164.29338074 -9.42303467 -6.34675837 167.8671875 10.41877747
		 -6.49145603 163.668396 -7.091949463 -7.23530722 169.8679657 8.1930542 -2.95144868 173.30656433 -6.23023987
		 -7.25193644 165.69287109 8.39836121 8.042470932 171.11625671 2.099395752 2.47835827 177.4047699 0.38015747
		 -1.39976478 161.47499084 15.89811707 -0.26749247 169.28634644 -9.51605225 7.81926394 168.28245544 6.97999573
		 -0.13647342 171.060409546 -10.22123718 -2.62763095 177.43249512 3.53286743 -0.70160168 168.3994751 -10.56546021
		 -8.08445549 163.22787476 8.92945862 1.3856951 158.071380615 15.9024353 8.10267067 171.76670837 4.36386108
		 -6.66712618 168.95812988 8.90167236 -5.58043718 175.54766846 2.4747467 1.6597712 162.6832428 14.88186646
		 8.22130394 165.87767029 -4.80639648 9.57261848 165.51750183 0.37716675 0.85950458 172.80726624 12.045333862
		 1.18028104 161.28268433 15.67456055 6.43460655 171.62760925 -4.84700012 8.87799454 169.41737366 3.832901
		 6.93489552 174.37184143 0.49726868 -8.025642395 167.16137695 -3.26081848 6.11900806 175.032180786 -0.71180725
		 -8.44853783 168.98490906 -0.84732056 -1.00022912025 173.15246582 11.7885437 -8.21778107 165.78642273 -4.69741821
		 2.64716983 177.43260193 3.53225708 -9.52173805 163.73794556 -0.81855774 0.7276774 168.44522095 -10.5546875
		 3.070195913 169.30288696 -8.57835388 0.72972435 172.11088562 -9.27163696 4.11168385 168.54838562 -8.28581238
		 -4.22849703 175.41052246 -3.99610901 -7.74381828 172.78549194 0.49217224 -0.81484574 168.92788696 13.58129883
		 -6.098767757 175.02986145 -0.71769714 8.46551514 168.9828949 -0.86436462 8.88606262 168.61395264 2.26622009
		 1.2984494 168.3127594 13.47344971 7.88365459 170.91127014 2.72183228 -0.4214642 171.47523499 12.88153076
		 -8.0045681 168.19892883 4.55741882 -3.15361238 172.54527283 -7.96495056 0.0018237429 164.022567749 -9.058731079
		 3.16705489 172.55410767 -7.96138 0.46728647 171.45783997 12.85884094 6.34922647 165.47650146 -8.24641418
		 -9.02264595 168.098327637 2.94425964 5.96479225 162.53443909 -7.47018433 -6.78843164 170.40318298 8.5193634
		 8.31573868 171.065261841 2.88546753 1.95183122 162.30001831 -9.38916016 -7.67274427 166.41471863 6.80613708
		 8.022386551 168.21075439 4.5536499 -8.97687721 163.87911987 -1.37626648 6.67825317 170.35321045 8.90989685
		 -8.3530674 171.86036682 2.24378967 9.093305588 170.83422852 -0.085418701 7.69770765 166.41381836 6.78901672
		 0.9174298 176.18690491 6.80622864 0.011539445 163.092773438 14.71659851 6.87590075 166.13415527 8.98503113
		 -6.8676362 171.53987122 -5.51130676 2.14217424 174.96034241 9.96755981 8.56926918 165.30656433 7.88336182
		 -3.4838686 163.41873169 14.46554565 -8.24749756 171.82888794 5.097015381 -0.083640933 158.17152405 15.90419006
		 -8.49430847 170.74632263 4.037002563 -8.076154709 171.12849426 4.59745789 2.11250734 176.82759094 2.48666382
		 -5.54958916 161.77827454 12.8717041 -6.87823057 168.75500488 -7.48057556 -7.45354557 172.40950012 5.56239319
		 -7.28249979 165.70721436 -7.51187134 -7.48576736 173.50619507 1.79325867 6.4159441 166.75050354 10.78918457
		 7.068339348 174.2723999 -1.98735046 6.24611568 169.35639954 10.49516296 5.86220932 174.29078674 -3.95974731
		 -9.19560051 169.954422 -1.036499023 7.64800596 167.70191956 -7.18009949 -8.91475105 163.91941833 7.39569092
		 8.53405762 163.19778442 5.86045837 -5.13756275 174.8653717 -1.67816162 -7.86496782 170.86427307 1.60145569
		 -1.050707817 171.220047 -9.37164307 -7.77923441 170.76980591 4.55220032 -8.35698509 170.60702515 2.75827026
		 6.53521347 170.99343872 -6.49655151 -4.64631367 165.64143372 -9.10572815 -6.19015598 174.7613678 5.075698853
		 4.77155733 175.25965881 6.30438232 6.20132446 174.7664032 5.082794189 -0.9010964 164.64138794 15.34030151
		 6.92549562 170.10664368 8.17500305 -1.50217903 175.82347107 8.8301239 7.85142612 165.65364075 8.42581177
		 2.65107346 163.20251465 14.50918579 1.5406121 176.59957886 7.6055603 7.50459766 173.50547791 1.80206299
		 5.15277195 176.18786621 -0.10671997 -5.29859924 174.19580078 7.087295532 9.72920036 163.61294556 -1.98997498
		 -1.26527369 177.5798645 -0.13865662 -3.049995184 169.30792236 -8.5788269 -6.11117887 175.48435974 0.98809814
		 -2.7205112 171.20030212 -8.028442383 5.30661011 174.47306824 -2.51210022 8.43517303 169.44392395 -4.56642151
		 4.11880684 162.88519287 -9.27816772 -1.94003129 170.77258301 12.3196106 -9.69614029 163.64376831 -2.03666687
		 0.95817095 166.042160034 -9.27644348 1.71338916 171.2769165 12.062469482 1.83912885 164.6491394 -9.53126526
		 5.5993495 175.54600525 2.49961853 -7.12167406 164.40065002 9.27674866 7.50126314 168.24261475 7.85035706
		 -9.12800789 162.74121094 3.83370972 7.097402096 166.21261597 9.74131775 -0.99976748 177.39628601 6.26791382
		 2.65525603 177.043746948 -1.14558411 -4.456357 167.35253906 -8.10717773;
	setAttr ".vt[498:663]" -6.24428654 168.97486877 10.29589844 -7.83563471 165.60858154 8.32640076
		 -5.53010035 165.57843018 -7.60609436 -3.33954167 174.9776001 -3.67927551 1.48877025 177.56088257 4.91200256
		 -2.094798088 176.82681274 2.48274231 0.77811629 164.16912842 14.82641602 0.96505803 166.20013428 -10.38778687
		 -5.2526536 163.2684021 13.028396606 7.96856022 163.44099426 -5.35699463 -7.47630835 168.36531067 8.39523315
		 1.94566345 161.47499084 14.97671509 -6.7265234 166.19200134 9.96307373 3.76945138 175.99433899 6.94966125
		 -6.37527275 169.28405762 9.55555725 -7.85713434 162.65698242 -5.0098266602 -0.97030473 163.1605072 -9.0085754395
		 3.15274763 175.77693176 5.99542236 -1.77247167 162.079681396 -9.24159241 -3.75001907 175.99559021 6.94851685
		 -4.17540693 162.11645508 -8.15168762 4.80256557 166.96585083 11.87632751 7.64929819 162.51429749 9.063964844
		 -1.13578629 169.22174072 -9.95187378 -6.88576603 164.44125366 -8.22073364 -8.86741829 165.61727905 6.33876038
		 -5.030348301 167.69033813 11.92868042 8.88518333 165.62110901 6.34022522 4.50443506 173.5769043 8.86280823
		 -0.30192778 161.64041138 15.87658691 -5.35078239 162.015853882 -8.7048645 1.49436963 175.91571045 -4.81196594
		 -3.19753695 163.63269043 -9.48861694 -7.98445463 170.89364624 -3.2225647 5.020629883 163.19285583 12.82958984
		 -1.63370395 162.59516907 -9.77020264 7.77334976 172.54846191 5.59031677 -9.67550659 162.81552124 -2.31307983
		 -3.74907756 174.8687439 7.69274902 7.41779232 164.83062744 8.6918335 -4.48466063 173.57713318 8.8631897
		 1.017059565 173.68969727 10.64749146 9.49047089 162.76516724 -3.0090484619 1.36692524 167.16119385 14.40576172
		 -7.75498581 172.54534912 5.59324646 0.99595463 162.85231018 -9.9707489 4.59594297 173.58729553 -6.02142334
		 -6.85639477 168.19273376 8.091247559 6.78323364 166.57698059 -7.21846008 0.099987961 171.87973022 12.96286011
		 -9.15097618 168.91482544 -2.24920654 4.13415241 169.28910828 -9.15328979 -9.071718216 171.41256714 -0.943573
		 7.58992529 168.36004639 -4.65641785 -1.77377295 170.28785706 13.10549927 4.075489998 161.72709656 14.2177887
		 -0.020840134 161.36659241 15.99697876 7.79982853 166.8603363 -4.41589355 0.36228412 160.57435608 15.96891785
		 -1.20730364 168.47354126 -9.12910461 7.327456 165.32345581 8.16136169 -1.61469471 165.6950531 -9.19685364
		 0.15114151 176.19662476 -4.41366577 8.45326424 168.51467896 0.0063781738 -7.36744928 165.91513062 7.015136719
		 0.3878611 155.35649109 16.80451965 0.71003997 171.17514038 -8.75744629 0.23884436 174.42396545 -8.029067993
		 -2.41348219 161.076385498 15.2052002 -0.22145435 174.43313599 -8.018295288 9.17480469 168.92277527 -2.21699524
		 -1.46209085 175.91680908 -4.81523132 1.9377197 160.30554199 15.65324402 8.86707497 170.53903198 1.85105896
		 -8.88788033 168.59043884 2.19496155 -7.64233828 166.86131287 -7.03326416 -6.59584379 164.54171753 -7.55361938
		 3.36094594 174.97627258 -3.6803894 -8.43421936 168.51551819 0.0070648193 2.33766389 174.87940979 -4.55787659
		 6.77842855 173.13697815 6.79515076 -7.36379719 171.75700378 7.60250854 -2.31730294 174.8800354 -4.55677795
		 1.56447494 176.62536621 -3.34649658 5.11323929 161.87130737 13.9344635 1.14560091 175.93403625 -3.09475708
		 -0.64518154 167.080764771 14.55740356 2.28605294 163.33319092 -9.28263855 -0.62284648 175.90657043 -3.95837402
		 -6.85880804 166.13565063 8.97962952 -7.66518211 173.46066284 -1.89599609 7.14758778 162.97372437 10.42192078
		 -5.77268505 163.34043884 12.54197693 -8.52092552 171.10704041 1.056442261 0.0077872444 161.9723053 -10.56544495
		 -6.29076719 174.0019836426 -2.20419312 3.85699463 173.61657715 -5.33413696 8.0788517 170.85888672 1.36068726
		 4.5987587 166.3487854 -9.13052368 7.38782358 165.91885376 7.016662598 8.72098923 172.11032104 -1.1774292
		 1.50335729 162.88749695 15.30276489 1.1738559 160.10267639 16.14750671 -5.072772026 170.19796753 -6.93154907
		 -5.84470415 167.4112854 10.016311646 0.93810469 166.46670532 13.94488525 6.57278395 167.91778564 -6.87954712
		 8.58390045 162.53396606 -3.97966003 -1.12064433 161.21932983 15.45458984 -7.1134305 168.38421631 8.17785645
		 8.4509716 169.058486938 4.29212952 7.33594608 170.82810974 7.7596283 2.9065485 171.54312134 -8.69929504
		 -3.28414297 163.031341553 15.05305481 -1.73665559 174.15092468 10.9440918 -1.54159224 176.62464905 -3.3507843
		 -4.42410231 171.76078796 10.8553009 -8.91432953 170.9606781 1.083953857 5.85312462 167.41607666 10.02545166
		 -8.58993149 172.11914063 2.85083008 8.61024475 172.1199646 2.84385681 -7.63904333 170.5428009 -3.9413147
		 -7.58613348 162.49951172 9.062255859 1.018302917 177.098587036 1.33724976 -2.4350009 168.84222412 -9.22209167
		 -1.51345313 166.35466003 13.79824829 -1.13091528 173.78240967 10.39151001 -8.14143372 165.65345764 7.68081665
		 -7.43992567 170.85334778 6.97543335 -7.48386812 164.10089111 9.66992188 2.052158117 166.31938171 -9.051513672
		 6.85634518 168.59260559 8.84077454 2.43593502 165.41007996 -9.74897766 6.99771023 168.25338745 8.51971436
		 5.3555088 162.019546509 -8.71342468 7.059156418 173.52789307 -3.39614868 8.46691704 170.4594574 2.025558472
		 8.85218239 163.071884155 7.098831177 0.23215699 177.47509766 1.18264771 1.12522399 170.81947327 13.084579468
		 -0.99962968 177.098342896 1.33334351 1.22773993 173.69560242 11.52099609 4.53244066 172.77444458 9.98852539
		 -7.58155346 173.16268921 -1.1131134 -1.51919019 166.13000488 -9.99838257 -5.78649521 174.9377594 -3.053192139
		 -5.17661142 163.85714722 -8.69009399 7.66004372 166.87619019 -7.040588379 -0.73512262 176.84860229 5.058166504
		 7.084325314 164.53051758 -7.028717041 7.15140629 174.23620605 3.615448 7.017319202 162.35728455 -7.069732666
		 -7.13036251 174.23843384 3.61317444 8.091444016 173.36357117 0.8908844 6.0281353 163.70652771 11.2293396
		 8.38433075 170.29618835 -4.79232788 3.75670767 168.50430298 12.20210266 -3.73510337 168.50569153 12.20297241
		 -2.039105892 172.63642883 11.8777771 -2.22002649 171.84942627 -7.78840637 7.69685078 166.6199646 8.90368652
		 0.0042523956 172.58766174 -7.97627258 -1.26201403 168.28642273 13.47825623 9.16256714 168.71199036 -0.16928101
		 3.22713375 167.98616028 -8.69252014 8.5347538 171.58728027 -1.037063599;
	setAttr ".vt[664:829]" 8.49697113 164.33439636 7.52502441 0.88258153 168.71359253 13.53947449
		 -6.75760174 165.51020813 -6.59594727 2.74061441 171.23486328 -8.006149292 8.12774467 170.55543518 2.095092773
		 -7.29327631 163.42793274 -5.67225647 -8.28364372 167.99575806 6.26803589 -9.080522537 168.44497681 0.12219238
		 -2.88767076 174.36645508 9.97898865 1.20554698 166.96994019 -9.1633606 -8.073028564 173.36230469 0.89335632
		 -7.29923105 167.58633423 -6.040679932 0.70561302 166.2038269 14.68727112 2.65700126 169.60006714 -9.58554077
		 -8.1449852 171.29794312 5.33601379 8.54269791 162.73199463 -5.38674927 8.69028473 170.89775085 1.31227112
		 8.081884384 167.73297119 7.331604 1.64708054 162.58865356 -9.77444458 9.40226555 167.85688782 0.14138794
		 -9.38390541 167.85531616 0.13786316 2.49338078 162.35420227 15.38760376 -7.034653187 162.36988831 -7.040023804
		 -8.91959 162.53181458 6.2192688 8.944561 162.53033447 6.2227478 -8.51003647 162.92964172 7.77249146
		 -2.64238644 169.59848022 -9.58486938 0.0096210428 166.2157135 -9.47920227 7.55144882 170.21537781 7.15100098
		 -0.55215895 163.28636169 15.82752991 -2.96821547 161.65596008 14.76274109 1.70361602 160.67256165 15.46557617
		 -4.30832672 163.25013733 13.89259338 7.1261363 161.75750732 11.23027039 -5.37515593 163.031494141 13.57359314
		 7.1206212 162.85906982 11.1698761 -6.32518673 163.14282227 12.46533203 7.14136267 163.51751709 10.87846375
		 -0.39429784 175.50511169 8.27615356 7.40994596 163.59822083 10.22631836 -0.48245797 174.73202515 9.41253662
		 2.51128411 175.71377563 8.75259399 -6.95813513 167.033157349 -7.82795715 5.033226967 167.17082214 12.574646
		 -7.55088282 165.81394958 9.29898071 8.92543602 171.0055084229 1.13539124 9.43607521 165.70233154 -2.12612915
		 8.85591125 169.42098999 1.16091919 -8.01559639 167.81417847 -3.38241577 -8.72178459 169.76512146 2.30525208
		 0.010020334 177.00044250488 -5.15188599 -7.8825717 168.86602783 4.57574463 -6.60965586 162.48573303 -6.44003296
		 -3.92821765 168.53079224 -8.29190063 6.51252747 163.68444824 -7.090927124 -4.64701128 171.31632996 -6.4609375
		 0.05688028 173.83557129 12.24180603 -7.95978212 169.42597961 -6.079162598 1.22864604 168.53533936 -9.12156677
		 7.95153093 171.19973755 5.18435669 1.88506031 169.38513184 -9.22859192 -0.49703583 174.053482056 -6.52284241
		 2.3825345 163.42645264 15.0028686523 -1.21736586 175.28039551 9.88789368 3.59419727 163.10087585 14.087310791
		 -1.029909015 174.5067749 10.68504333 0.56431884 163.26806641 15.8361969 -6.37930202 170.79985046 9.72503662
		 8.77338219 162.78683472 6.49206543 6.86193991 165.87097168 -7.15377808 8.79892731 163.11904907 5.70796204
		 -3.26393485 172.070831299 -7.17176819 -3.81575489 161.70620728 14.91362 5.39480639 163.03263855 13.57165527
		 0.51824474 174.04498291 -6.53253174 6.33498621 163.13989258 12.48066711 9.046583176 163.97012329 1.22070313
		 -8.74609184 162.78201294 6.48059082 8.73459435 165.7444458 0.86697388 -8.32984543 168.1730957 -1.23190308
		 5.31608629 174.19779968 7.087036133 -7.87038469 170.338974 5.29269409 -0.55140394 155.66847229 16.95677185
		 6.39576674 170.79705811 9.72921753 6.13214731 175.48249817 0.9901123 7.91361856 168.87176514 4.51872253
		 0.53766304 159.47499084 16.3400116 4.77258253 175.51437378 3.51242065 -2.76324153 176.52134705 6.9675293
		 -8.16559982 172.36399841 0.11231995 8.16409874 171.29827881 5.34156799 0.013870211 176.51742554 6.19526672
		 1.37349689 169.27035522 -9.81105042 -9.41718292 165.70217896 -2.12452698 -0.62325007 160.66372681 16.16278076
		 -5.1325407 176.18893433 -0.099899292 -8.28612137 162.48226929 -5.21972656 7.77077007 166.37875366 -4.31242371
		 -0.013278573 178.72561646 3.059036255 -0.83103997 169.5249176 -10.27737427 -4.97026491 167.56292725 12.62994385
		 2.78546238 176.51699829 6.97525024 -8.78506851 163.12640381 5.66505432 -5.85794544 170.87878418 -7.14898682
		 -1.66713607 168.35275269 -9.99584961 1.86201036 162.91429138 15.5453949 -5.2723918 175.52867126 4.036895752
		 -7.33229494 167.56381226 8.32705688 -3.73207998 176.057357788 1.56011963 -1.82864761 164.68395996 -9.52996826
		 6.89577579 166.91401672 9.82052612 4.68157625 171.46105957 -7.93911743 -6.86915398 166.91664124 9.83015442
		 -3.56956434 163.052841187 14.10185242 6.8911891 170.89889526 8.50605774 0.85298616 169.51986694 -10.27264404
		 0.8993665 165.76924133 15.11010742 7.94134045 169.56950378 7.0064849854 -7.71495724 172.9173584 2.66651917
		 0.6245662 172.45802307 -7.92680359 -8.86124992 170.52844238 1.81855774 9.44059944 169.29846191 1.22930908
		 7.04960537 164.15643311 8.96717834 7.24478865 167.17546082 -5.76707458 -8.20596886 169.051879883 6.4556427
		 2.45418072 162.67071533 -8.74118042 -8.23656082 171.35997009 3.46762085 -7.96497011 163.85925293 8.72372437
		 -1.32907784 167.15757751 14.41642761 -8.089347839 164.93966675 7.69300842 3.45169497 167.77380371 -9.63293457
		 -7.20364904 162.55493164 9.46746826 2.55991554 177.51091003 1.98245239 -8.29713631 163.42982483 8.39466858
		 -3.30260205 174.81213379 -5.63725281 -0.53438884 177.52069092 6.77854919 5.96597767 175.27909851 -0.14831543
		 -0.85065782 176.54988098 8.016311646 -0.085057586 165.7613678 15.18464661 1.21619034 175.26416016 9.91212463
		 -6.94894409 171.50057983 7.93515015 8.017360687 163.14604187 8.93676758 6.98302126 167.11909485 -7.81202698
		 7.52936649 162.91233826 8.56330872 -8.25357628 165.71730042 -5.55714417 8.048736572 162.64355469 9.11985779
		 -1.86925101 169.39405823 -9.22792053 -7.23031569 167.17955017 -5.75534058 -7.9579525 171.3061676 5.19515991
		 -2.0091862679 161.84284973 -8.83041382 2.9161396 175.74946594 -2.25221252 7.96069145 164.026031494 -6.074462891
		 -6.5495882 167.96331787 -6.86802673 -5.92906809 175.29928589 -0.072402954 -9.41833687 169.30169678 1.23905945
		 7.75897169 172.79972839 0.54441833 -5.74919081 166.53486633 10.65301514 -9.027935028 163.96784973 1.22132874
		 -6.16646385 166.3449707 10.22674561 -8.81950378 165.16572571 -0.27885437 -0.44867501 165.58810425 15.40013123
		 -3.78642607 175.55325317 -1.7051239 -7.56310129 165.25872803 8.58428955 5.25794744 175.52651978 4.041671753
		 1.58287632 168.56918335 13.92753601 5.77066612 166.5408783 10.65397644;
	setAttr ".vt[830:995]" -2.54382682 177.509552 1.98220825 6.25527143 166.3729248 9.86625671
		 6.94041491 173.91410828 5.18112183 8.6694622 170.92015076 -3.23258972 8.56082344 166.21636963 -1.56526184
		 0.78780997 155.44987488 16.51502991 -8.29673004 170.86875916 2.55082703 -8.43568802 171.13630676 1.75111389
		 -6.92023516 173.91514587 5.18247986 -5.7396884 174.62802124 5.60173035 7.47498035 167.91026306 7.86346436
		 -7.070611954 173.68336487 4.099731445 1.0046530962 176.87257385 -0.21295166 7.25674677 165.4756012 -7.55291748
		 0.83359462 174.72344971 10.59759521 -2.033981562 166.29110718 -9.04826355 7.14420462 164.39649963 9.29931641
		 -7.26703644 174.49203491 -0.32014465 7.5613246 165.81921387 9.3195343 -7.21006775 173.53469849 -1.72068787
		 -7.51305342 165.44184875 8.59465027 -0.46482053 172.7361908 11.67707825 3.32013845 174.81176758 -5.63926697
		 -8.042100906 165.60998535 6.0042114258 -0.86873013 165.75596619 15.11756897 -8.39957428 164.56861877 5.64334106
		 6.38378191 162.23902893 -8.25973511 7.28500986 174.49353027 -0.32006836 8.042648315 170.36967468 -2.16870117
		 -9.89608002 162.83078003 3.70079041 -0.68959033 171.18333435 -8.75343323 7.092494965 173.68031311 4.098175049
		 -9.66658592 162.67494202 5.53833008 8.051368713 172.52015686 2.1322937 -4.73317337 174.84967041 7.51329041
		 -8.15781975 165.96955872 8.44763184 2.45685363 168.83947754 -9.22134399 -9.87923813 163.72639465 -0.4367981
		 0.036086157 159.84020996 15.65621948 -0.926247 166.089141846 -9.28669739 8.31472206 167.94595337 2.93925476
		 0.0041147997 169.29560852 -10.83387756 8.37545395 171.31987 2.47831726 -1.15745544 161.33506775 15.64505005
		 8.48770714 170.30583191 3.35771179 -2.61467361 167.51631165 -9.85430908 8.047218323 167.99913025 -6.076568604
		 0.58957112 177.50039673 6.75245667 6.66111279 169.45913696 9.10791016 0.65105766 176.60575867 8.1439209
		 -7.68708181 162.39302063 10.076644897 5.10134315 170.15116882 -7.22720337 -5.30426455 167.27398682 10.58996582
		 -2.81633568 177.00028991699 5.4216156 2.83740211 176.9989624 5.42398071 6.63035393 162.46995544 -6.43785095
		 1.11671162 176.95718384 -2.69915771 3.98830676 170.59040833 -7.73233032 3.57821584 173.31295776 -7.081329346
		 4.14330006 166.062072754 -8.32302856 4.69144344 169.37332153 11.35723877 9.85258675 163.8011322 -0.99232483
		 -1.12925017 176.94555664 -2.65861511 5.93314505 172.31088257 -4.83848572 -6.61074352 162.37252808 -8.1918335
		 -1.5311749 172.38742065 -8.61428833 -4.67098045 169.36909485 11.35949707 -0.70302701 172.12217712 -9.27099609
		 4.7524457 174.84819031 7.51506042 -1.049198151 172.93188477 -8.2648468 -8.29422188 167.95095825 2.9462738
		 2.054582357 171.9967041 -8.66246033 -7.016125202 164.14768982 9.0078887939 1.16741693 172.90879822 -8.20429993
		 1.20244765 163.40718079 14.94406128 1.10126793 171.23376465 -9.33029175 7.59006262 163.88293457 9.75817871
		 6.78427696 169.84164429 7.98400879 -0.30082256 177.20817566 -0.60820007 7.80262136 171.015899658 4.34434509
		 -1.1840179 163.45095825 14.93261719 0.91271847 177.058868408 3.91973877 -0.97323108 162.93043518 -9.98370361
		 0.86578369 161.22529602 15.4654541 -0.98228997 176.87373352 -0.21339417 -7.039346218 170.3999939 7.71165466
		 -7.69933605 173.2779541 4.32923889 2.82412124 166.75018311 -8.84985352 -1.3561244 162.092605591 15.75395203
		 -6.54644871 162.25869751 -6.79460144 7.49017572 169.69145203 -5.25714111 -1.51662385 177.3216095 -1.24046326
		 -6.78785944 174.097854614 -1.27708435 -0.60417444 172.45823669 -7.92687988 -8.47525024 170.29437256 3.34448242
		 -1.065454364 166.94081116 14.27340698 -2.35780382 163.41845703 15.014572144 -4.21050835 164.2406311 -8.15760803
		 -8.23032379 169.37362671 -1.99835205 -7.17814112 170.96916199 -4.16082764 8.74438286 170.6993103 2.8092804
		 8.42285919 171.11955261 1.74528503 8.2554512 169.36576843 -1.98750305 -1.82398057 160.71539307 15.43589783
		 4.23371124 162.080215454 -8.55825806 7.010036945 165.83485413 9.20625305 -6.17960072 161.89373779 12.93882751
		 3.21744061 163.46836853 14.68429565 0.0079466756 177.45327759 7.81748962 9.91760826 162.8339386 3.66711426
		 9.54881287 162.57809448 5.99707031 -2.59860849 176.42756653 4.22988892 3.95061207 174.73680115 8.24821472
		 -2.61009097 160.98223877 15.65687561 9.69659042 164.88569641 -0.46707153 -8.70152664 172.11157227 -1.17590332
		 -9.6783123 164.88153076 -0.46502686 3.80915332 175.55212402 -1.70330811 -5.89200783 170.33874512 10.039337158
		 -2.75282407 173.20700073 11.045471191 0.22331643 166.8001709 14.29907227 1.52199793 177.32601929 -1.23582458
		 0.02898577 165.7676239 14.096237183 0.69654149 155.68582153 16.99902344 -3.9565208 174.73284912 8.22183228
		 7.49571276 168.35752869 8.34187317 -1.92145216 160.30929565 15.66290283 5.69970369 169.20831299 10.84251404
		 -3.27933431 167.77380371 -8.72268677 -1.27612567 161.49038696 -9.48667908 1.25075912 176.256073 8.24963379
		 2.77103567 173.20333862 11.048492432 -7.61764479 163.86636353 9.71897888 2.99394965 161.67617798 14.75439453
		 -7.13067007 162.98161316 10.40081787 5.33080196 167.27565002 10.57121277 -7.080740452 162.9455719 11.16940308
		 1.38910079 162.076416016 15.76121521 -6.99095678 163.67576599 10.98695374 2.61664248 161.81115723 15.47904968
		 5.80324507 174.93655396 -3.058624268 2.26019192 161.5604248 15.58659363 1.05032742 172.48480225 11.59078979
		 2.10658431 161.86842346 15.29797363 1.16372681 173.62644958 10.54318237 1.97557855 162.35081482 15.60974121
		 4.53363514 162.26142883 -8.63389587 0.47685108 172.74728394 11.65975952 0.51163733 174.75706482 9.37811279
		 5.22190094 163.62536621 -8.67697144 0.51600665 175.63044739 8.10012817 8.31193733 168.82344055 2.40351868
		 -7.51137877 165.10635376 -6.64433289 8.47302246 168.25457764 0.97454834 -2.88731146 175.75228882 -2.2540741
		 7.6017499 164.96861267 -5.042282104 -7.57949114 164.99113464 -5.039077759 -7.89658976 164.10292053 -4.79086304
		 -8.29611778 168.84072876 2.37619019 0.94355309 166.87640381 14.2651062 -8.4520874 168.27101135 0.98617554
		 1.36607277 161.83624268 -9.70474243 5.27830267 175.67536926 4.70838928 -8.89619827 170.091674805 -2.32325745
		 0.33602783 160.97093201 -8.82017517 -6.8353982 169.91696167 7.82574463;
	setAttr ".vt[996:1161]" 9.19408607 167.51277161 -1.87919617 -5.28923893 174.46850586 -2.51556396
		 2.75707078 165.066207886 -8.75238037 7.55148458 162.50810242 -5.65235901 -9.17456436 167.51234436 -1.88267517
		 -0.017061481 167.22053528 14.49784851 -5.26493168 175.67181396 4.70454407 -4.66431522 169.84460449 -8.5806427
		 -1.069912672 172.51213074 11.55778503 -5.86212397 168.35557556 -8.37782288 -0.8999421 173.18882751 11.25965881
		 -7.62341356 167.83374023 -7.19326782 0.97896993 163.97447205 15.21052551 2.0061860085 176.77215576 0.84069824
		 -4.070861816 161.9808197 -8.51330566 8.91525841 170.092712402 -2.32138062 -1.98901379 176.77085876 0.83625793
		 7.71867943 173.27807617 4.326828 0.92675954 161.18159485 -9.75318909 -8.098480225 170.56193542 2.12721252
		 -3.93412733 162.53813171 14.73358154 -7.88323545 170.93196106 2.6750946 0.36211947 172.054473877 12.41870117
		 -3.63928795 165.55883789 -9.45724487 6.44421625 169.60925293 -6.20388794 0.21551003 170.44920349 13.63249207
		 -1.32075191 161.84454346 -9.70858765 -3.2687614 174.41015625 8.84266663 -2.31918573 175.22175598 7.99156189
		 -4.98001671 175.4335022 1.36181641 4.99244642 175.43669128 1.36199951 6.83141232 161.64241028 12.11660767
		 -1.17592347 176.39587402 8.013015747 -1.24254739 165.3938446 -9.18685913 -6.72025824 174.54833984 1.61445618
		 5.83543396 167.005279541 11.66690063 -8.027429581 172.040863037 -2.10661316 6.60438204 167.36929321 9.2146759
		 2.33828092 175.22216797 7.99092102 -6.81345367 161.63813782 12.11314392 -8.15812492 169.90339661 -1.90065002
		 5.88187647 164.082260132 -7.5327301 -0.82834923 175.88218689 -5.56422424 6.69690275 164.69378662 -7.28089905
		 -6.31136131 166.5776062 9.40489197 3.22911429 173.6270752 9.88487244 -3.55004907 173.3130188 -7.086410522
		 4.25866699 162.10983276 -8.12794495 -6.48035288 170.0055084229 9.25292969 1.17325592 173.72634888 -6.48712158
		 -0.77855414 168.47654724 -9.43649292 -5.8117919 167.032104492 11.67584229 7.5927043 173.34135437 0.20527649
		 6.7376833 174.5493927 1.61883545 -6.21299076 169.33370972 10.53320313 6.34851551 173.99320984 -2.17607117
		 -6.12953043 165.20802307 -7.49575806 7.082379818 172.4082489 -3.8865509 -7.089727879 167.96377563 -6.6114502
		 6.39058447 161.47349548 11.57928467 -6.15127563 175.44534302 -0.3956604 -5.93464518 175.26622009 -1.97572327
		 -2.55772495 161.78541565 15.48381042 0.83127671 175.89442444 -5.57214355 -1.8509295 161.86528015 15.70358276
		 -2.14162183 161.51757813 15.62236023 -6.6348176 169.724823 -5.84194946 -3.22889948 162.50241089 15.052154541
		 4.71152735 172.34825134 -7.22436523 3.29311419 174.41355896 8.83540344 8.54687119 171.7936554 -0.30422974
		 6.17416668 175.44309998 -0.39155579 -1.15316617 173.72459412 -6.48995972 5.95566702 175.26322937 -1.97973633
		 -0.96875507 164.10693359 15.18013 -8.52654648 165.635849 7.56173706 8.065498352 165.61199951 5.98562622
		 -6.21597004 161.5004425 11.97216797 8.42460442 164.53956604 5.65132141 4.33713293 176.34628296 4.83920288
		 -5.93911219 162.29742432 -7.4629364 -8.54656982 165.3144989 7.88226318 -4.70462561 162.0099639893 -8.14044189
		 -3.87729073 176.37789917 5.83804321 7.49492693 170.82424927 6.73583984 -7.81720066 172.55175781 4.017227173
		 1.26210904 165.63928223 15.055175781 0.25291654 157.095504761 16.40945435 1.90904319 166.85470581 14.22612
		 -3.19614291 173.62644958 9.88970947 -8.74181747 169.54098511 -1.19134521 -1.10971642 162.027618408 15.54423523
		 -5.29977083 163.55114746 -7.66850281 -1.3769455 162.88638306 15.2973175 5.87476301 166.81367493 11.46575928
		 0.82448304 169.73547363 -9.23788452 0.0089684082 160.57495117 -9.79193115 -1.22668612 165.61245728 15.069839478
		 0.16701159 176.68829346 -2.85133362 -1.91322887 166.85897827 14.21166992 6.23858452 162.1428833 -7.5664978
		 -1.018865347 162.20211792 15.2184906 -7.76650095 163.70016479 -5.54019165 1.23985803 164.97198486 -9.95663452
		 -0.6639688 163.40823364 14.82678223 5.16082287 162.17758179 13.93502808 5.43357992 175.17747498 0.10147095
		 1.49175453 163.66622925 -9.53468323 9.056125641 162.8500061 -4.44003296 4.13923264 168.23405457 -9.29951477
		 6.36130905 169.74223328 9.52952576 -1.50502098 174.7988739 -6.40751648 -0.74588579 164.19232178 -8.98538208
		 8.10411263 165.66000366 7.77284241 -1.24965191 161.73730469 -9.022476196 8.54389763 165.65141296 7.550354
		 -5.87362909 166.99209595 -8.55870056 -1.99884439 161.80004883 -9.52459717 -6.85577965 165.93119812 -7.1295929
		 -5.41205645 175.17848206 0.090621948 -6.43456125 164.45199585 -7.65237427 0.19662493 171.038024902 -10.20889282
		 1.40291953 158.19902039 16.56587219 -2.81536722 166.72535706 -8.84362793 2.032464743 160.32530212 16.033859253
		 -8.49209404 170.67463684 0.1723938 4.77058458 176.30784607 3.48066711 1.63644111 165.70703125 -9.19354248
		 6.45406437 173.22132874 6.51734924 8.068078995 164.61251831 -5.23745728 -0.90997249 155.83711243 16.9664917
		 -7.27756453 162.34602356 -6.87713623 8.94234467 168.82830811 1.93476868 -2.56005192 166.97962952 13.38916016
		 -1.32736385 168.50050354 13.82609558 -8.93945885 168.88458252 1.89996338 -0.87853479 170.54074097 13.18331909
		 2.079599857 161.76133728 -9.42149353 -6.93735504 172.049163818 -4.76431274 -1.23931944 175.92471313 -4.78344727
		 -6.23235798 171.73114014 -6.037780762 -9.036380768 162.84158325 -4.44285583 5.31863976 163.55895996 -7.66854858
		 1.52975082 174.78952026 -6.4176178 1.51492906 163.22824097 14.99058533 -2.76571488 176.62211609 -2.49191284
		 -0.17792934 177.47380066 1.0061950684 1.035372257 162.17623901 15.22515869 -1.62181735 171.66213989 -8.091629028
		 0.65490788 163.41297913 14.81936646 2.78499174 176.62200928 -2.49183655 5.15579557 174.86709595 -1.67585754
		 -4.74930096 176.30961609 3.48014832 -2.71645236 165.057891846 -8.75117493 -3.73033881 171.96707153 10.84492493
		 9.43377495 164.48478699 3.69352722 2.43121457 166.8959198 13.44276428 -8.72541618 170.70092773 2.7958374
		 1.095930576 164.80966187 14.97865295 -9.17777061 164.94868469 5.1078186 -1.073313832 164.80091858 14.98620605
		 7.44518089 166.28781128 7.54458618 6.92293358 169.0834198 -7.25900269 4.083234787 161.97483826 14.010513306
		 1.078936934 174.89263916 10.1809082 1.29442215 161.097198486 15.39196777;
	setAttr ".vt[1162:1327]" 3.75175214 171.96789551 10.8421936 -1.54716015 163.68789673 -9.53208923
		 1.38796401 168.46330261 13.83856201 8.76374245 169.5406189 -1.1918335 -6.442729 170.83442688 9.15142822
		 -8.8307209 169.89659119 -0.28335571 -6.62795067 173.62678528 5.44570923 -6.44425917 166.65586853 10.74386597
		 6.45614767 170.84521484 9.14831543 -5.84223986 166.81747437 11.47618103 -2.13871789 172.95109558 -6.92683411
		 7.92334747 164.65222168 8.85908508 -1.26146781 166.17140198 -10.0059051514 -8.84400368 169.4183197 1.13302612
		 -0.22259958 160.89982605 -10.087814331 2.28044486 165.62579346 -8.97749329 7.5782733 168.59753418 5.91049194
		 0.0090215495 165.82785034 -10.95968628 -8.03074646 168.0047302246 -6.067672729 0.52820033 167.29084778 -9.50514221
		 2.16287541 172.95054626 -6.92579651 -4.92829418 163.21076965 12.89149475 2.22813177 171.84075928 -7.79971313
		 -5.59220839 163.14678955 12.12054443 5.51538563 172.18074036 -6.6468811 -4.028135777 161.7195282 14.31088257
		 -7.50466108 170.30006409 7.11196899 7.80481482 162.70726013 -5.61167908 -7.32969904 162.34042358 10.95191956
		 7.072882175 170.91114807 -4.42446899 -0.034259468 176.56523132 -3.38645935 7.99415445 170.88064575 -3.25753784
		 4.11536455 172.45770264 -6.33682251 7.53119564 171.25299072 -3.78495789 1.40326571 160.7640686 16.063812256
		 4.42829943 171.44259644 -6.9214325 7.83950758 172.54679871 4.013824463 0.97165197 170.61682129 13.13624573
		 -8.42700577 171.43873596 4.10203552 -1.51905215 158.79336548 16.43734741 3.71752977 170.37477112 12.21176147
		 -1.37835729 159.94482422 16.24992371 7.32094193 167.58668518 -6.037109375 -2.03079772 160.39241028 16.011383057
		 7.55499697 165.38867188 -5.23667908 7.92527056 169.38247681 6.14050293 -3.70952678 170.2644043 12.25952148
		 8.51497269 170.68534851 0.18624878 -8.80851936 169.37237549 3.89329529 -0.48666316 178.12182617 4.90742493
		 1.82336533 160.68304443 15.95474243 0.5116905 178.10624695 4.95613098 8.85198212 169.88735962 -0.28501892
		 -0.11164279 178.16639709 6.04649353 6.89555359 171.57815552 8.50944519 7.30049419 165.84526062 -6.73526001
		 8.77419853 171.24417114 1.6749115 7.26496601 162.35075378 -6.90423584 -7.55783701 168.59939575 5.91244507
		 0.73928934 160.97271729 15.93002319 8.018253326 162.89683533 7.73306274 -1.13520038 175.41838074 8.72486877
		 -7.42819834 166.28031921 7.54470825 -7.20921803 173.10617065 -3.072250366 8.63086319 170.49858093 1.016067505
		 -4.53310966 162.2724762 -8.66471863 8.37924576 170.80664063 0.95578003 -7.98746538 162.89517212 7.73667908
		 -2.59531331 174.71034241 -6.21311951 6.47368288 163.80152893 10.38111877 -5.076471329 173.48130798 -4.12921143
		 -7.74887991 166.37121582 -4.3327179 -4.27672434 174.1053009 -4.31002808 -7.53922892 165.37695313 -5.23265076
		 -8.80220604 164.11630249 -2.14759827 -8.60054207 163.27804565 -5.32392883 -9.027587891 163.18635559 -1.52781677
		 -7.9865489 163.40493774 -5.35664368 -2.25394225 165.63591003 -8.97680664 -7.51394987 162.49830627 -5.66665649
		 1.15180457 162.080535889 15.53355408 2.61267257 174.7098999 -6.21432495 -9.28160667 167.9744873 1.39382935
		 1.2444936 175.91101074 -4.80381775 -7.13374281 171.13090515 8.51187134 2.28495598 171.1118927 -8.65779114
		 8.20520401 170.98847961 2.11813354 1.96465051 170.74954224 -8.86711121 -1.9819622 170.79953003 -8.8525238
		 8.48220634 166.44850159 -4.24751282 -2.27771211 171.12283325 -8.64216614 0.75689995 164.14596558 -8.97821045
		 8.27227592 165.75123596 4.72114563 5.13134718 162.21681213 -8.74801636 8.8612175 169.86038208 1.20191956
		 -8.53290176 164.8657074 3.69873047 -1.58289719 177.81376648 2.18170166 5.18103123 166.73983765 11.085021973
		 -6.55130863 164.015533447 10.56504822 5.27719307 166.74530029 11.58230591 -2.13392711 176.40736389 -0.87437439
		 -1.5161618 168.48847961 13.55221558 8.18481255 172.3626709 0.075271606 -1.53178751 167.78236389 13.69267273
		 8.0047092438 172.40348816 -1.48164368 -2.27201056 167.71405029 13.47286987 -5.6735568 162.38804626 13.37312317
		 -8.84976006 167.75761414 -2.35877991 9.30467033 167.97001648 1.36686707 3.093956947 161.46942139 14.9262085
		 0.64224344 175.91183472 -3.9447937 1.14787436 177.86618042 1.75392151 -2.46631908 168.69526672 -9.82568359
		 1.52654064 168.48225403 13.55937195 3.93489766 162.53692627 14.74478149 1.57264113 167.77589417 13.6849823
		 2.15567279 176.40719604 -0.87069702 2.28360605 167.71914673 13.47386169 -1.20815647 173.6839447 11.52897644
		 8.28173447 169.19552612 3.37078857 -7.8994298 164.65264893 8.86526489 -0.2112323 166.79284668 14.29164124
		 2.28699422 173.99989319 -5.81626892 -1.12591541 175.9394989 -3.082290649 -8.025741577 165.3142395 8.052032471
		 2.8214035 170.57318115 -9.1905365 -7.006336689 164.99443054 -5.98599243 7.020693779 164.99461365 -5.9931488
		 -8.38093185 170.75978088 0.92546082 8.82104111 164.11605835 -2.14825439 -0.11230848 166.088088989 15.1960907
		 9.044563293 163.16593933 -1.55685425 7.97528267 164.68696594 7.75244141 -8.379879 168.60411072 -4.58894348
		 -8.49872208 168.74569702 3.94602966 6.6967783 170.28915405 9.51876831 3.048388958 167.91191101 13.54811096
		 8.12407303 171.049957275 -4.33061218 8.031339645 167.43721008 -5.76834106 -5.28700018 168.50785828 12.019088745
		 8.39965057 168.59487915 -4.5921936 -8.20127296 165.87202454 -4.81829834 9.10728073 168.37844849 -0.81773376
		 -8.56332588 166.98538208 -3.85578918 8.95193672 167.96466064 -2.55386353 -5.48990536 161.87515259 12.70350647
		 -5.15941811 166.74407959 11.1028595 -2.27091837 174.00076293945 -5.81388855 -5.31084538 166.72973633 11.53970337
		 -1.062679291 170.64178467 13.14001465 0.90432167 176.53401184 -4.33764648 -6.9874959 169.35610962 9.001083374
		 7.65827227 163.21437073 9.94317627 -9.94178772 163.13117981 0.49386597 -0.89274418 176.52946472 -4.33358765
		 -9.51169014 162.88616943 0.48654175 -0.91572791 177.25253296 -2.57305908 -0.73096156 161.97216797 15.52578735
		 -7.97685814 172.42266846 -1.46612549 -7.53858328 169.29208374 -4.80081177 0.42273992 177.322052 2.36103821
		 -8.52883148 171.79089355 -0.32290649 -8.19650841 168.55488586 -2.26600647 -1.12699878 175.38079834 -4.25622559
		 -6.87725401 171.58093262 8.50585938 -8.59540939 170.52146912 1.073791504;
	setAttr ".vt[1328:1493]" -2.92543221 167.91169739 13.5933075 8.17944527 169.89672852 -1.8986969
		 8.2156868 168.56292725 -2.27462769 -9.32302094 162.94927979 1.034164429 6.90137529 166.93241882 9.18237305
		 -2.80207276 170.56924438 -9.19165039 10.029191971 163.057952881 0.62026978 8.5791626 166.94647217 -3.91696167
		 9.48745537 162.88290405 0.46589661 -6.95513582 165.85505676 9.25431824 -3.077823162 161.47540283 14.91419983
		 -4.37839699 174.77279663 -3.13061523 1.36921632 170.62559509 12.69424438 9.34150314 162.95347595 1.021820068
		 1.97973454 169.96182251 12.68534851 -7.70903826 166.66082764 -6.44120789 -8.75396729 171.24913025 1.68409729
		 1.75875235 174.15003967 10.94296265 -0.67481709 170.77532959 -9.96821594 -1.14436495 160.037963867 16.16299438
		 1.12958872 177.89030457 2.82974243 -2.37938929 175.78817749 6.78082275 0.97154075 178.077316284 2.21353149
		 2.39287138 175.79075623 6.77909851 -8.59668732 162.54431152 -3.87101746 5.78246832 175.45254517 0.9140625
		 2.14613533 164.26887512 -9.42611694 8.42471123 163.97930908 -3.61061096 1.14348733 175.39016724 -4.23806763
		 8.041423798 167.16807556 -3.26940918 4.29975748 174.10414124 -4.31004333 -5.41194534 175.1522522 5.89704895
		 -4.95021677 175.49983215 2.68783569 5.42248297 175.15594482 5.90473938 -9.091659546 168.39358521 -0.782547
		 -7.17201757 164.66410828 -6.85964966 -8.28589249 169.21539307 3.29559326 8.45888138 170.43959045 2.53939819
		 -7.52224016 162.92726135 8.5308075 9.16186523 169.85595703 2.18847656 7.23749304 170.60317993 6.53044128
		 1.64026904 158.65010071 15.86376953 -8.5247879 172.071029663 -1.91786194 -8.29669762 169.40544128 4.58773804
		 -1.37872624 170.61689758 12.68496704 -7.90086603 169.44429016 6.10383606 -1.96460915 169.9627533 12.68254089
		 4.39647055 174.77130127 -3.13475037 -7.63162756 163.22103882 9.95550537 6.40081978 162.86717224 -6.98326111
		 -7.78607273 171.69291687 5.57058716 8.40019608 168.84643555 4.31118774 -9.82403374 163.94851685 1.23323059
		 0.68401909 170.75325012 -9.98770142 9.84268951 163.94926453 1.23535156 7.79961061 171.69351196 5.58644104
		 4.97402716 175.49778748 2.67648315 -7.3453002 169.81489563 -5.11657715 7.73770189 172.91175842 2.6375885
		 -6.37787676 162.8598175 -6.9899292 -7.91842604 164.64701843 -5.49832153 -8.044330597 172.50370789 2.10047913
		 -1.67107451 159.017196655 15.80210876 0.30999795 165.5189209 15.46401978 7.36390305 166.62393188 -5.42982483
		 -8.29927254 170.92193604 3.6620636 5.3391366 167.58786011 12.32818604 0.94805533 177.24971008 -2.54660034
		 5.81967068 168.25119019 11.48413086 5.27578545 163.26927185 13.013931274 9.096494675 168.45439148 0.13182068
		 5.60572672 163.21847534 12.10020447 0.93708801 160.11048889 16.22639465 -2.9527986 170.26873779 -8.3245697
		 -1.91819346 176.58450317 4.77676392 7.25761271 169.89076233 8.16799927 7.7695179 166.15934753 -6.32304382
		 -1.12370777 156.040313721 16.83093262 8.98991966 167.76832581 -3.56878662 7.24425602 165.69607544 8.46214294
		 1.92997515 176.58808899 4.77197266 7.59008074 165.28198242 8.57168579 6.7307744 164.71470642 -6.46572876
		 -7.34489012 166.62020874 -5.42973328 0.9625091 171.62414551 12.26799011 -1.24130857 174.75117493 10.53538513
		 -8.9766674 167.63713074 -3.62382507 -1.51327538 163.22792053 14.99911499 -1.59682214 174.056350708 -7.24665833
		 9.38393593 165.48814392 2.055618286 -2.037955999 171.99308777 -8.66371155 -6.71225405 164.70968628 -6.46607971
		 5.29475927 165.49468994 -8.71618652 6.45548105 172.095489502 -5.74008179 7.22359896 162.51228333 9.48797607
		 -6.57147026 168.88204956 -6.47735596 -8.29198837 170.41160583 -0.96846008 -5.73987484 168.90553284 -7.094924927
		 4.59282589 167.5491333 -8.12585449 1.61724937 174.059417725 -7.24371338 0.0068545649 170.090194702 -9.37818909
		 1.55052328 172.39328003 -8.60974121 0.29034895 169.35462952 -9.50805664 -4.51199532 167.062683105 12.30706787
		 -4.60145712 173.5634613 -6.027999878 -1.1664207 169.62254333 -8.94195557 2.48604059 168.69537354 -9.82566833
		 8.30306625 170.40115356 -1.0043334961 -0.32340637 172.037902832 12.44326782 5.62920284 170.65356445 -6.41178894
		 -0.93120718 171.57228088 12.30717468 -9.36487198 165.48924255 2.053939819 2.62222385 167.51676941 -9.85639954
		 -2.27300072 163.42521667 14.75180054 8.38260651 172.85661316 -0.19769287 -1.24153519 177.79164124 3.52407837
		 9.090419769 171.41522217 -0.94065857 4.52119732 167.083007813 12.30888367 -4.99661016 170.6519928 10.56022644
		 0.6715858 174.97761536 -5.40249634 -2.12837172 174.96405029 9.96026611 -0.65614963 174.96733093 -5.40872192
		 4.37616014 175.80282593 -3.11184692 -0.2013526 175.49946594 -5.36660767 -6.38123178 169.079574585 8.96626282
		 0.0094431806 174.90345764 -6.062683105 -8.62291527 167.5269165 5.2301178 0.0071430649 173.91931152 -6.83378601
		 6.40843534 167.86888123 10.34991455 -0.9781248 177.83113098 -0.17759705 2.98328805 170.30679321 -8.30392456
		 6.81166124 170.25054932 9.07989502 3.76778197 169.65454102 -8.20648193 2.25188804 167.69007874 -9.30702209
		 5.028018951 170.62515259 10.56352234 -0.95860022 178.072555542 2.2183075 9.052520752 169.69830322 3.24824524
		 -1.95320141 168.16453552 -9.34721375 5.81011915 162.40254211 13.23582458 8.70372963 169.47241211 2.89558411
		 6.05361414 162.92689514 12.8258667 5.8357892 167.39398193 -7.39894104 -5.90299845 174.42990112 6.35676575
		 5.92074728 174.43148804 6.35662842 -7.86015177 162.64814758 -6.23594666 6.26001835 168.95144653 10.29754639
		 -9.45661736 169.11715698 0.023757935 -7.49939203 166.198349 9.41920471 8.64143944 167.52516174 5.23524475
		 -7.85799646 168.5652771 -6.71208191 -2.86361265 167.15263367 13.72033691 -5.046587467 175.35890198 5.44041443
		 2.9182713 167.17701721 13.75372314 8.10800743 170.66545105 3.95623779 1.22227395 167.69775391 -10.051712036
		 6.14010477 165.19606018 -7.49729919 5.61095285 161.78485107 12.86312866 -7.082746983 165.57507324 -8.047088623
		 -8.16811943 172.78926086 3.72840881 0.47392514 161.55451965 15.70542908 -3.25755382 172.90567017 10.59417725
		 8.13245964 165.31382751 7.93890381 -2.64592528 172.33334351 11.38334656 8.049024582 165.20202637 8.11837769
		 -6.74785089 170.33587646 7.73643494 5.44554234 175.35658264 1.061721802;
	setAttr ".vt[1494:1659]" -5.86470842 164.1230011 -7.53388977 8.18664742 172.78952026 3.72946167
		 -9.13308334 169.88682556 2.17927551 6.89164209 166.38021851 10.10797119 -2.41364217 163.1065979 15.37380981
		 -8.46849442 170.38424683 2.18659973 7.87680769 162.66421509 -6.23370361 -9.1432991 168.70596313 -0.19229126
		 7.47066832 173.36782837 3.2421875 8.11293602 170.60314941 5.36779785 -5.97892475 163.64274597 11.31225586
		 7.88218927 170.98841858 5.30131531 -7.45495319 173.36531067 3.23387146 8.10411644 171.15480042 4.55744934
		 6.8784852 169.017913818 -6.28637695 9.3139019 168.70666504 -1.48466492 6.30992889 168.59913635 -6.81599426
		 1.88308418 176.22200012 -1.85848999 7.96388006 165.97891235 -4.1368103 -0.96882588 155.65090942 16.44776917
		 -8.35961342 172.86366272 -0.19470215 0.22426696 155.75975037 16.36698914 -9.053447723 171.6315155 -0.13156128
		 1.13798118 175.79693604 7.47572327 8.54192924 170.64294434 1.76034546 1.1795392 169.61482239 -8.94448853
		 8.98904991 170.67863464 1.13395691 -4.24147654 176.70327759 1.27909851 -0.14602055 176.17729187 -4.42962646
		 -7.94579458 165.96910095 -4.1373291 6.40701866 169.094833374 8.94789124 2.90532756 174.36711121 9.97932434
		 6.6605711 168.95977783 8.9254303 2.24334955 163.43162537 14.76792908 7.363832 170.8614502 6.99226379
		 7.78533506 163.68534851 -5.5223999 -4.15728092 167.60771179 12.41340637 -1.86316764 176.22151184 -1.86009216
		 7.90796614 170.82756042 1.65931702 6.76551628 166.17340088 9.90847778 8.24577141 171.47241211 -3.25715637
		 7.87920475 172.063247681 -3.52125549 1.0031298399 177.82736206 -0.17198181 -5.82675171 168.27250671 11.44421387
		 8.72693634 169.8061676 2.29200745 -1.48733866 160.061950684 15.5660553 3.26327443 172.89230347 10.61531067
		 -8.84017944 169.87963867 1.19007874 2.6623075 172.31588745 11.39541626 -0.0078434255 177.34765625 2.83956909
		 -4.35379696 175.80484009 -3.11091614 -5.65714931 167.4928894 -7.46434021 -8.60589027 171.30635071 2.63465881
		 1.61719179 171.033981323 -9.31730652 -5.13789082 162.17552185 13.93617249 7.52041483 166.20979309 9.40919495
		 -5.72671747 162.8392334 13.078018188 -1.60319424 171.034561157 -9.31526184 6.81051922 174.096557617 -1.2698822
		 9.18255424 168.37564087 -2.29116821 6.56381416 174.78909302 0.11808777 2.95141912 175.31072998 8.94134521
		 5.80200672 163.32997131 12.54963684 3.12032819 175.85713196 7.99163818 -5.43349457 175.35359192 1.040252686
		 3.25405192 164.064483643 -8.51695251 -6.54366255 174.79037476 0.11221313 1.15884674 175.25085449 9.047958374
		 -5.93385935 175.36135864 0.67953491 1.33507383 175.66499329 8.46841431 -8.13255692 170.64788818 3.86532593
		 9.60743141 163.48677063 -1.7361145 2.43335962 163.11064148 15.37490845 7.49965143 165.59106445 8.71255493
		 -3.90138388 163.30891418 14.069534302 -8.45057487 169.23106384 -1.47210693 -7.3001771 165.2530365 8.16618347
		 1.02441299 175.42680359 8.89498901 7.34143448 162.36569214 10.94387817 -2.46611476 169.42871094 13.23834229
		 7.52918911 162.57383728 10.37428284 -3.66228104 175.77149963 -3.88272095 -6.95105314 166.3425293 9.80993652
		 -4.89211798 162.39704895 -8.94963074 8.62003326 163.17016602 -5.33334351 -6.15507698 173.39070129 7.44555664
		 6.1759963 173.38716125 7.4468689 4.24768496 175.41108704 -3.99557495 -9.63397408 163.49282837 -1.78535461
		 6.76111555 164.079528809 10.30630493 -7.40365458 164.83108521 8.68557739 -2.49589252 175.7169342 8.74565125
		 -7.78167009 166.86659241 -4.41104126 -2.93473077 175.30970764 8.93978882 8.03494072 167.81237793 -3.38204956
		 4.19011974 167.60456848 12.40675354 -9.41539001 164.48403931 3.68873596 2.60975099 160.96826172 15.66091919
		 9.19758034 164.94548035 5.10800171 -7.26169157 170.78256226 7.90480042 -5.56594753 164.30856323 -8.57551575
		 -4.48445177 175.36695862 5.1733551 8.47613525 169.24568176 -1.44929504 -6.8375783 168.58328247 8.84092712
		 -7.56405401 170.97697449 6.30102539 -7.57293177 169.071258545 7.17909241 6.65027332 173.62413025 5.44419861
		 3.25746202 174.32733154 -4.80374146 4.28753328 176.68592834 1.21495056 -6.4360137 173.22247314 6.51309204
		 -3.23622632 174.33277893 -4.79727173 5.5886488 164.35826111 -8.57038879 -8.074195862 170.60345459 5.4135437
		 -8.4533844 162.66543579 -3.90483093 -7.71245432 170.83622742 5.89515686 3.13658047 163.75544739 -9.51023865
		 -0.27974764 155.29612732 16.6945343 -5.12111473 162.21844482 -8.74671936 -7.69995928 165.47116089 6.27075195
		 0.037981991 166.69500732 14.34869385 -5.23326731 176.011734009 -1.045333862 0.19651406 165.39613342 14.19892883
		 7.95903111 169.073226929 5.10968018 0.01071313 174.43559265 9.84414673 -0.50858521 167.31105042 -9.50672913
		 5.08391428 175.36170959 5.3807373 0.65650189 166.97808838 14.018341064 -7.24456072 167.8215332 8.49198914
		 -8.47876549 172.51307678 2.21617126 -4.87520409 162.12431335 -7.86907959 8.31906128 169.80340576 5.7795105
		 5.25284576 176.0099945068 -1.053009033 4.50709009 175.36769104 5.16323853 -7.90920782 169.5736084 7.032974243
		 -1.70251298 171.28358459 12.053787231 8.4991188 172.51109314 2.21716309 8.92972565 171.21426392 -2.095870972
		 -1.25911915 175.24969482 9.1541748 7.68131733 173.46574402 -1.89346313 -1.27253377 175.59915161 8.51014709
		 8.60687447 171.98806763 -1.88026428 -7.96104956 164.65837097 7.74995422 2.48900223 169.43019104 13.23609924
		 -0.95962113 161.23504639 -9.1415863 1.26599443 165.40170288 -9.18370056 -9.18028259 168.41944885 -2.21859741
		 -7.52492666 162.56526184 10.36315918 7.093437195 167.16645813 -6.79638672 1.17140436 172.26783752 12.42112732
		 7.55969477 169.28918457 -4.79394531 6.8779254 164.51306152 -8.22143555 7.32000065 168.68774414 -6.2003479
		 -6.82277155 166.90501404 9.34692383 -6.97779799 169.66729736 -6.91993713 -9.17241096 164.015914917 -3.82391357
		 8.17686081 171.22689819 3.52087402 -9.43266296 162.84988403 -3.29211426 7.88742447 170.88269043 3.47279358
		 7.60791302 173.15246582 -1.11587524 -7.57420063 173.33918762 0.20246887 4.86062813 168.71891785 -7.88731384
		 9.19177628 164.016998291 -3.82272339 -0.055266712 161.6519928 -8.95684814 9.44913864 162.84771729 -3.29956055
		 0.83645022 161.40298462 -8.83221436 4.08528614 161.75364685 14.69482422;
	setAttr ".vt[1660:1825]" 8.470541 162.65008545 -3.91360474 -8.62554169 169.76077271 3.45256042
		 -8.06457901 171.13871765 2.16711426 -7.04703331 174.2726593 -1.98876953 -7.78205824 171.020858765 4.37554932
		 7.49094391 162.87139893 -5.28779602 -1.96361423 162.34298706 15.60800171 -7.92622328 170.9831543 3.62496948
		 8.53951836 162.92713928 6.67207336 -0.90106124 177.054656982 3.9370575 -5.44800997 168.21755981 11.27786255
		 -3.67180514 172.036804199 11.26522827 5.048155785 167.65531921 11.89071655 3.6929388 172.036651611 11.26358032
		 8.62532616 171.30215454 2.60598755 8.45669556 168.7454071 0.97319031 -1.057253003 175.473526 8.063919067
		 8.60283089 169.1855011 0.28266907 -1.47066116 177.67958069 0.53729248 0.8951391 168.11210632 13.57974243
		 8.6453476 169.76821899 3.42922974 -0.51757282 173.64181519 10.72644043 1.11818576 176.48097229 -1.57754517
		 -8.43889618 168.75856018 0.99382019 0.516846 173.57511902 10.80491638 -8.58258438 169.18287659 0.29434204
		 -7.75167227 168.48808289 6.91114807 0.96646142 161.22003174 -9.16152954 6.69006443 163.48384094 -6.41397095
		 -0.92682427 168.47444153 13.46755981 -8.67381287 170.95358276 -3.12005615 -4.90723324 171.074523926 -7.76712036
		 1.97495222 172.17886353 11.46473694 -1.17358315 167.56210327 -10.092987061 1.95966387 170.75921631 12.32693481
		 1.53629601 176.970047 3.272995 -5.85319424 163.64547729 11.88392639 0.093815945 165.97538757 15.27401733
		 -6.66623592 163.48944092 -6.42533875 0.025122235 177.30171204 -0.58015442 -4.066150188 162.93482971 -9.28997803
		 -4.4486351 162.28031921 -9.10084534 -7.086368084 167.22320557 -6.77433777 1.88334215 161.90293884 15.69465637
		 4.48027039 162.29704285 -9.10653687 -7.40691614 163.49960327 10.17002869 1.49159861 177.75688171 3.78170776
		 -0.69215262 176.5178833 -2.10508728 -1.46566558 177.75804138 3.7900238 6.28575945 169.078979492 9.82891846
		 -2.15208364 172.72262573 11.022781372 3.89840126 176.37767029 5.83459473 1.26448882 177.40719604 -0.82649231
		 0.22961298 165.62815857 15.18667603 -7.31094313 163.66595459 10.43902588 0.21510161 166.41195679 15.052536011
		 -4.32317114 176.33992004 4.85624695 -8.36472702 171.31214905 2.38319397 -3.91639733 169.52359009 -8.06048584
		 -8.33627129 170.97073364 2.93730164 8.31592178 163.42970276 8.39627075 -0.1663662 166.18955994 14.20176697
		 3.35250497 162.042037964 -8.40319824 8.10757637 164.96487427 7.70458984 -0.4926528 159.1413269 16.39115906
		 -7.038691044 166.22210693 9.7794342 7.78852749 170.81311035 4.50260925 -8.49954605 162.92549133 6.68608093
		 -8.47323418 170.82270813 1.51983643 2.9011848 162.22885132 15.31030273 -8.94363785 170.69979858 1.23587036
		 6.9923687 169.35264587 8.16828918 -6.50900698 169.28366089 9.38967896 -1.372949 158.097518921 15.90097046
		 -3.14497089 161.43759155 15.26023865 -0.39848056 168.020202637 14.11402893 0.96617228 177.89477539 4.44628906
		 -0.11425349 170.24134827 13.82165527 8.46797371 171.44439697 3.9914093 5.48260212 172.80023193 -6.0809021
		 -3.94110799 170.61706543 -7.54374695 -7.07785368 162.39093018 -5.95167542 5.51231337 163.0075836182 12.64398193
		 -8.13566017 163.53710938 8.76701355 -6.42415285 171.13967896 -4.82754517 -8.23410988 170.99537659 2.0094909668
		 5.31736565 168.20042419 -8.68109131 -1.48990083 161.00024414063 15.37225342 -7.74108839 166.11668396 -6.33714294
		 3.71700168 163.25947571 14.10038757 1.063151479 168.60469055 13.84489441 4.87732887 164.74069214 -8.96536255
		 8.30060959 170.86228943 2.49661255 4.94407272 162.39022827 -8.92562866 -8.094278336 164.23754883 8.19308472
		 0.090294816 161.33561707 15.45915222 0.44652316 168.064605713 14.081222534 1.42825198 161.48158264 15.89671326
		 7.10520411 162.38827515 -5.94096375 4.56779099 169.99075317 -8.68840027 -2.8579731 162.20115662 15.32475281
		 -8.79142761 163.57206726 7.27856445 7.12001753 163.78965759 10.67228699 -0.78125805 161.33226013 -8.81471252
		 -5.16763306 167.10696411 -8.94343567 1.0046042204 174.6953125 9.49533081 -0.1286803 165.31985474 15.57337952
		 1.049554586 176.47070313 8.023376465 -0.94076747 177.90179443 4.43560791 9.54688644 163.73971558 -0.81881714
		 4.97377872 167.57485962 12.63438416 7.73363495 166.67160034 -6.42530823 1.2152046 177.59173584 4.85116577
		 -8.37088013 164.10560608 -5.26603699 -0.28008571 176.72984314 -2.51081848 0.90646213 168.87831116 13.91046143
		 -2.55721426 162.182724 -8.58782959 0.676 160.67797852 16.16212463 -2.48615861 163.4533844 -8.70921326
		 -2.071316481 160.27693176 15.92887878 -2.43760276 162.66390991 -8.72943115 6.78032923 170.20652771 8.40156555
		 5.70183039 163.47010803 12.079620361 -7.13472414 168.85450745 -6.18611145 -9.828125 163.81359863 -1.022750854
		 -7.37651491 170.59088135 7.0096588135 -5.75003481 172.52839661 -5.77711487 -1.19543862 160.96713257 16.0039672852
		 -0.59045804 176.58358765 8.24668884 -1.39655876 160.8041687 16.053878784 -1.11909044 176.13546753 8.24740601
		 5.4202013 166.47949219 -8.7164917 -0.99272031 168.50930786 13.862854 -0.88251776 168.86634827 13.92214966
		 -5.2532177 162.63078308 13.77386475 -7.91708899 169.094390869 -3.1217041 1.001003027 173.47744751 11.52127075
		 8.34502792 164.31144714 7.69511414 -5.31608486 167.59515381 12.33261108 -4.91095877 164.69093323 -8.95240784
		 1.031868458 177.39476013 6.25057983 -1.17277503 171.24978638 -9.27732849 1.24878752 177.1499176 6.38934326
		 5.28198433 162.63519287 13.76274109 -8.18930054 165.35871887 7.89257813 5.090801716 162.95223999 12.82063293
		 7.20323467 171.52470398 -5.32922363 -1.63302469 162.68629456 14.88128662 -7.020323277 163.064376831 -7.52290344
		 2.090656519 160.26747131 15.92675781 -0.95445263 166.95137024 14.2472229 1.30247235 170.66772461 -9.42422485
		 1.2144146 161.57510376 -8.9223938 -3.2284956 164.056228638 -8.51966858 1.21694112 160.95539856 16.022903442
		 -1.36904168 169.20065308 -9.83061218 -0.34555933 160.97305298 -8.81602478 -5.58262157 163.35842896 12.16894531
		 1.24913836 174.7411499 10.54742432 -6.84158134 170.10115051 8.25061035 -7.25590563 165.55764771 -7.2116394
		 3.89804626 173.59539795 9.86022949 -0.70042479 166.2381897 14.62754822 4.65613747 161.76333618 13.71014404
		 -1.46740162 177.16482544 6.28977966 -8.96825981 168.31376648 -1.71478271;
	setAttr ".vt[1826:1991]" 7.028673649 169.76182556 7.69812012 1.26996386 176.86680603 -2.70915222
		 -1.27243149 177.59515381 4.78700256 0.96111912 176.022277832 8.23100281 7.98355103 163.87757874 8.71662903
		 -0.68141997 175.16607666 8.98529053 -1.11276245 163.52041626 15.10223389 -0.98296916 174.71096802 9.48681641
		 7.13840055 164.84762573 -7.6652832 1.070331335 176.024703979 -4.80506897 7.050924301 163.2387085 -7.510849
		 1.26463544 174.42869568 -6.79415894 -2.41111994 165.41647339 -9.75094604 -8.2833271 171.15086365 3.41944885
		 1.10701835 166.89076233 14.32794189 8.43841553 168.5925293 4.56326294 -4.70361757 168.64002991 -7.83369446
		 6.54631472 163.9803009 10.42980957 1.14329648 169.21678162 -9.96313477 -8.68500519 165.67079163 -1.10673523
		 6.58399153 164.38232422 -7.5479126 -6.99201822 169.34634399 8.13661194 -5.7437067 169.88911438 -6.53483582
		 -1.22919953 177.16487122 6.36019897 -3.29525709 162.058761597 -8.41429138 1.32667732 163.05015564 14.92225647
		 8.098100662 170.95471191 4.49330139 -4.51223135 175.2102356 6.65664673 8.21694756 171.10096741 3.69711304
		 -0.9195506 160.0859375 16.22822571 4.98578978 171.72032166 -7.51164246 0.99106538 175.12754822 9.78074646
		 7.89474678 168.62921143 -6.67796326 -3.73437095 167.93582153 -9.46511841 2.54429913 162.15863037 -8.59385681
		 -3.88727689 173.58607483 9.86108398 2.52221251 163.30152893 -8.69747925 -8.12219048 169.2850647 -5.90855408
		 7.91023064 165.10289001 -4.56871033 -8.0069885254 162.58059692 -4.85279846 0.55580199 165.98571777 14.76255798
		 -7.64682055 162.52822876 -5.31124878 8.98332596 168.29086304 -1.78004456 4.29526854 175.10012817 7.076034546
		 -6.56771612 170.59526062 -6.66488647 6.32415152 168.14279175 -8.087738037 8.7050705 165.66926575 -1.10035706
		 -0.99909699 175.14776611 9.77706909 1.55032361 166.13523865 -9.99601746 0.092115365 161.74942017 16.36286926
		 6.53040028 164.90733337 -7.5716095 -7.89005136 165.13293457 -4.56144714 -6.67593336 164.68792725 -7.28216553
		 -7.15725279 164.60455322 -7.5032959 3.58435726 165.44534302 -9.46717834 -3.79647875 165.80448914 -8.33889771
		 -0.88992465 174.56596375 10.6965332 -4.4724226 162.91371155 -9.15042114 -5.81178284 168.80329895 -8.28659058
		 -5.54853249 162.97888184 12.64460754 -4.26068068 170.50500488 -8.49153137 -0.83755827 162.59089661 15.17028809
		 -1.042426467 176.099868774 -4.67977905 -6.4019351 169.45805359 -7.53196716 3.88733149 172.85392761 10.4903717
		 7.79715109 168.5513916 6.97006226 7.71568251 165.47177124 6.27952576 -1.12916124 177.64361572 -0.14176941
		 -8.78291512 169.48190308 4.2454071 -1.26064217 176.87940979 -2.67835999 7.15731239 171.12980652 8.50152588
		 4.58623695 162.83033752 -9.1116333 -3.77695441 172.90672302 10.52125549 -0.41067812 161.47702026 15.7293396
		 7.51636505 164.094314575 9.67088318 -0.031635065 171.93701172 12.92674255 -5.32085419 163.0089874268 12.4957428
		 -7.12091684 163.41308594 10.90267944 0.85851467 162.60391235 15.1647644 -0.86976498 172.79566956 12.018508911
		 7.16977692 170.33589172 7.57286072 1.28189087 175.48242188 8.6289978 -8.18120193 167.8571167 -2.19508362
		 1.46979189 175.85522461 8.74655151 -8.32723427 168.9299469 4.58262634 7.28392696 165.54229736 -7.30587769
		 8.15645218 171.37483215 4.15281677 -0.37689534 159.8120575 16.038925171 5.27894258 163.040222168 12.58776855
		 7.60787344 162.52929688 -5.34458923 4.78661919 162.11418152 -7.91371155 8.98551559 163.91065979 -1.41165161
		 5.26110077 162.40922546 13.74290466 0.85938019 175.42764282 8.63017273 2.30653667 161.89933777 15.28182983
		 0.99737084 172.55610657 12.16938782 -9.12661362 163.52970886 -0.68922424 -5.3765769 163.069946289 12.59884644
		 1.11480224 176.24539185 8.22543335 0.04956704 169.18486023 14.34301758 -8.30395126 171.12872314 2.24996948
		 0.19430716 166.16288757 14.19673157 -1.10003221 175.68649292 8.35224915 -7.33098936 163.76402283 -6.81459045
		 -0.95858252 175.79646301 8.43234253 8.35497093 163.066558838 6.57073975 -1.15731359 172.91346741 -8.20446777
		 -8.20616531 168.74523926 5.003036499 -1.043123603 175.24436951 -5.90065002 6.11006975 162.61485291 -7.34950256
		 -1.056467175 174.50317383 -6.79196167 5.96695948 162.26899719 -7.45840454 0.10766999 167.53771973 14.43145752
		 6.80301094 170.25695801 7.47793579 -7.90098429 164.066955566 -5.36613464 -6.98180342 166.63621521 9.26138306
		 5.90410471 175.40093994 0.81622314 0.93313116 174.49508667 10.72828674 0.66898406 162.10383606 15.54772949
		 -3.59184647 163.29144287 14.15382385 0.08344727 175.67144775 10.61109924 -1.13837969 175.84063721 8.36425781
		 8.35193825 170.96255493 2.85855103 6.69491816 170.28112793 8.69215393 -7.95529032 164.61090088 -5.36755371
		 -10.034965515 163.07182312 1.5397644 1.35362172 167.78672791 -10.0031280518 -0.88563073 175.34458923 8.73075867
		 1.15739024 177.65045166 -0.12693787 0.17708266 169.12113953 14.29396057 1.70445085 160.84289551 15.89581299
		 0.059593443 171.043884277 13.50668335 0.6633091 166.44288635 14.54141235 0.055623677 170.26541138 13.82823181
		 2.051714182 161.5892334 15.66394043 -8.41871452 165.98634338 7.58129883 7.35202074 170.6401062 7.067230225
		 1.18544078 163.53593445 15.034057617 -7.82376909 171.13591003 5.64485168 1.56417346 158.64129639 16.45698547
		 -0.65127802 162.10098267 15.54304504 7.82548094 165.5252533 8.43437195 -8.34085274 164.33998108 7.64419556
		 -8.083068848 170.94009399 4.52822876 -0.62274873 175.69406128 7.95600891 -0.099373646 169.25294495 14.30152893
		 7.25129414 168.84547424 -6.23231506 -8.47278214 166.47160339 -4.1927948 -0.80855799 166.83621216 14.36909485
		 -4.98175716 175.42938232 5.12522888 2.130656 162.03012085 -8.80155945 -4.070999622 175.0035400391 7.36834717
		 2.21529484 161.85375977 -8.76147461 -3.84208655 174.74169922 8.30639648 -1.005841732 172.489151 12.21298218
		 -6.86789751 166.4513855 10.077972412 5.49280214 163.17192078 12.4879303 -5.66723871 175.47225952 1.41836548
		 5.053062439 161.92437744 13.11439514 -8.17725182 171.061508179 3.89031982 5.087795734 161.77278137 13.37191772
		 -7.39560652 170.72271729 5.7792511 -6.98639917 162.35169983 -7.15826416 1.32670367 175.3928833 9.56626892
		 -8.28476524 168.98426819 5.098205566 1.26832533 175.22453308 9.15037537;
	setAttr ".vt[1992:2157]" -4.77985048 161.92558289 13.36555481 -9.1774807 162.67106628 4.63581848
		 -4.006919384 161.77070618 14.21183777 -9.032852173 162.70346069 4.7354126 8.38358879 170.60351563 2.786026
		 -2.58085513 162.025543213 15.41862488 9.021509171 168.94073486 1.74891663 6.15908766 169.36802673 9.71847534
		 -1.15308189 177.85969543 1.86637878 3.91861892 163.31144714 14.065826416 -3.75404596 163.18925476 13.98474121
		 -7.56336069 171.13850403 6.42466736 7.36732244 167.5423584 8.32992554 7.78870964 168.4103241 6.91200256
		 -7.22941446 170.83122253 7.42253113 10.027984619 163.047149658 1.84893799 -7.74668169 165.61857605 8.50808716
		 10.084394455 162.95265198 1.51829529 0.87207103 170.58395386 13.18916321 -8.36097527 165.98788452 -4.4803772
		 1.2591114 177.80232239 1.77113342 5.48647833 175.56707764 2.54191589 8.2991581 170.58000183 2.50926208
		 8.3392601 166.19526672 7.70251465 -6.21944904 163.23777771 -7.48796082 0.040997177 161.52688599 16.056762695
		 0.18641666 161.41584778 15.9568634 -5.97351646 162.73570251 -7.48835754 1.01703763 168.460495 13.46290588
		 -5.46179342 175.56680298 2.52111816 -1.44031024 163.83901978 -9.49816895 7.023167133 167.32991028 8.96017456
		 5.97744322 163.71717834 11.4415741 0.39782074 161.63829041 15.75999451 7.63047934 168.96504211 6.86299133
		 -1.16368115 175.0011444092 -6.041503906 8.33410072 169.44390869 4.50733948 -0.37154016 157.41593933 16.48118591
		 0.0053316522 166.28773499 15.14021301 1.21712327 163.40957642 15.080917358 8.48309898 165.95828247 -4.44271851
		 -8.19736481 170.98457336 2.36593628 8.5473156 166.47117615 -4.11123657 -7.22504473 170.65719604 7.37744141
		 -7.83088064 170.97631836 5.43782043 0.39753228 156.37051392 16.65263367 -7.98582315 170.80805969 5.13044739
		 -1.13019156 177.83140564 3.46551514 -3.77583981 163.31079102 14.35827637 -6.74737978 170.18495178 8.48188782
		 -9.41369438 162.91395569 0.54881287 -6.74560833 170.11001587 8.4025116 -1.67612791 161.63336182 -9.43966675
		 0.75606483 175.27255249 8.85922241 -2.066698551 161.76855469 -9.38056946 6.41629028 169.46897888 9.43757629
		 0.91640431 167.095001221 14.22996521 6.092046261 169.52670288 9.027206421 6.57223368 169.60316467 9.026626587
		 8.93457794 167.71951294 -2.24134827 6.83963585 170.21630859 8.21353149 -6.37207317 161.53204346 11.55062866
		 7.41541195 169.63671875 -5.49230957 -4.88892078 161.84155273 14.018432617 -8.30859566 170.50947571 2.18174744
		 -8.41567612 170.97320557 1.60800171 -8.49596596 170.4624939 1.73703003 5.32689476 163.091567993 12.6572876
		 8.85517502 163.22918701 7.16703796 -5.97768164 163.72239685 11.39054871 6.34082985 166.85116577 9.62446594
		 1.056890249 175.46958923 8.14147949 6.38754749 166.74752808 9.26535034 -1.57380271 161.69104004 -8.88085938
		 7.038087368 167.73887634 7.60690308 -1.16121197 161.55258179 -8.9226532 8.3045845 171.16654968 3.49436951
		 -0.2020227 159.35568237 15.95710754 6.49935722 169.32290649 9.39021301 -0.10813883 159.43432617 15.93128967
		 7.44245005 163.46813965 10.1530304 -1.0011662245 175.4420166 8.88014221 -1.72813404 159.079742432 15.93756104
		 -1.78123701 159.55505371 16.23471069 -8.064023972 163.10812378 9.046524048 -1.72410214 158.83470154 16.32952881
		 7.78255987 170.63336182 -3.93457031 -1.6322962 157.40490723 16.53843689 8.44810867 170.57298279 1.27030945
		 5.021139622 175.4316864 5.21707153 1.71465945 158.89006042 15.90524292 -2.23353863 166.77964783 13.58558655
		 -7.1257062 164.88990784 -6.92750549 -2.15144396 166.82922363 13.54168701 -7.05927515 164.54745483 -7.0098571777
		 8.53029633 169.56672668 3.88841248 -6.13674402 168.37715149 10.33966064 7.94983912 171.099182129 5.2762146
		 7.85115099 163.47219849 -5.43615723 -1.40379214 163.22872925 15.10978699 7.82493925 162.89451599 -5.66885376
		 1.24786818 177.79537964 3.44122314 -9.039405823 168.97802734 1.69522095 1.14644003 177.79844666 3.84609985
		 -9.099365234 168.65109253 0.068389893 -8.65373421 169.53056335 3.22679138 8.17206001 165.88638306 7.76928711
		 -1.92888117 162.29673767 -9.39051819 1.082951188 172.91481018 -8.26094055 -2.0036711693 162.35675049 -9.31272888
		 -8.29921913 171.065429688 2.91717529 1.9494468 159.74838257 16.10250854 1.87841332 159.61187744 16.17425537
		 -8.31397057 164.616745 5.74163818 1.76771808 158.99867249 16.27900696 -7.96559 165.58473206 6.095977783
		 -6.83485174 169.53637695 8.099395752 -8.48080063 164.40690613 7.54554749 -7.094661236 169.87454224 7.49943542
		 8.091821671 169.25918579 5.38430786 -7.16666269 170.63026428 6.60647583 1.10240901 175.58462524 8.48652649
		 -7.35074472 170.76728821 6.21379089 -0.0090910364 171.79327393 13.4671936 -1.13865054 177.66389465 4.72062683
		 0.059105087 169.45573425 14.53321838 -8.13965607 169.066879272 6.75398254 -0.79199994 175.42449951 8.67185974
		 7.43132639 170.97642517 6.92315674 0.71408099 161.77661133 15.60852051 7.96130419 171.29550171 5.23643494
		 -0.85458761 173.28175354 11.68891907 -7.80354548 169.19372559 6.36087036 8.79758644 163.11051941 7.23712158
		 -7.50230742 168.83900452 7.0058898926 1.25584781 177.61418152 0.037719727 -6.129282 169.29093933 9.90368652
		 -1.59318066 160.69856262 15.93920898 -6.6306324 170.2170105 8.77639771 7.21274662 168.51164246 7.45251465
		 7.87498283 162.82821655 -5.56820679 1.42212832 175.49769592 8.81782532 -2.25736141 164.38224792 -9.30943298
		 3.93750858 161.78140259 14.8404541 1.091507792 174.47373962 10.71705627 6.4410634 161.4513855 11.60733032
		 -1.020286441 164.76231384 15.15008545 4.5030179 175.25630188 6.47824097 -0.99741369 163.93486023 15.25186157
		 -9.93873024 163.52362061 0.32662964 2.10870242 163.09262085 -9.38291931 -10.0082092285 163.068527222 0.60025024
		 -2.39112926 162.3454895 15.42124939 5.35203552 175.50082397 4.045776367 -3.92846584 161.92581177 -8.42376709
		 8.11903191 165.215271 -5.02482605 -1.24503398 169.19299316 -9.86096191 -7.47634649 165.58763123 8.70625305
		 -1.27420747 167.51734924 -10.016555786 -7.29608774 165.65454102 8.57051086 1.052050114 175.15092468 9.473526
		 1.39139664 159.96975708 16.24633789 -7.82621813 170.88676453 3.81245422 -8.28607941 169.34106445 4.40959167
		 -7.89488268 170.85688782 3.473526 3.76433635 174.57284546 8.56199646;
	setAttr ".vt[2158:2323]" -7.91872835 164.79777527 7.82069397 -9.60936165 162.67041016 5.074554443
		 2.75590277 167.041046143 13.32090759 -9.58453941 162.5826416 5.98197937 0.055499107 178.70225525 3.089035034
		 1.33764946 166.19128418 -10.0020446777 -1.096160054 175.80757141 7.46788025 -0.11388489 165.61262512 15.20436096
		 0.10906862 171.67800903 13.14746094 -0.47091267 166.0034790039 14.75971985 -3.15612984 163.46089172 14.7195282
		 -7.82631159 163.065719604 -5.51760864 8.072629929 163.21226501 9.037780762 -7.89837313 162.76399231 -5.57313538
		 3.56600952 161.61175537 15.056472778 -7.78838778 162.69499207 -5.60261536 8.33953094 171.13792419 1.97203064
		 -7.14205599 161.77711487 11.20120239 1.55897367 163.19255066 15.054840088 -7.31893301 162.043395996 10.8740387
		 7.16148663 167.34866333 8.63075256 -5.92991161 167.070922852 11.25325012 7.27917528 167.75119019 8.33483887
		 0.82936752 168.94599915 13.57676697 -5.3497262 175.46246338 4.14892578 -4.90068388 175.39082336 5.55915833
		 2.1797049 160.66670227 15.47406006 -0.89281976 174.68373108 9.59153748 -1.13713181 175.95739746 -4.77574158
		 6.93615294 166.48225403 9.63505554 8.012716293 165.52929688 6.052154541 7.15256119 166.37464905 9.47038269
		 7.099267483 170.15670776 7.23242188 9.053413391 167.89015198 -3.20184326 7.18681002 169.78361511 7.43019104
		 -7.50231791 168.88249207 7.31628418 8.44828033 170.91616821 1.59690857 7.0033764839 168.31259155 8.58322144
		 8.9228344 170.662323 1.30618286 8.56072235 168.89497375 3.55412292 -8.86697578 168.70455933 2.17214966
		 8.099481583 168.68836975 5.53175354 -7.7665658 165.50192261 8.47013855 -1.14597237 156.24713135 16.84030151
		 1.24778855 169.21551514 -9.86022949 7.22637892 170.65786743 6.53924561 -8.37856102 168.61398315 4.65151978
		 0.038736504 178.29771423 -1.45367432 7.71102905 170.82939148 5.95314026 7.90359211 170.81239319 5.43003845
		 0.30478016 176.7277832 -2.50819397 0.87307447 173.12509155 11.32589722 8.46920967 165.89494324 7.57078552
		 0.97720683 173.11221313 11.26005554 8.10964584 164.23669434 8.2313385 0.81267142 172.54756165 11.65979004
		 7.52640057 165.46641541 8.60671997 0.80521643 155.50979614 16.46202087 -1.70031512 175.67953491 9.11843872
		 5.53295708 162.91694641 12.77198792 -1.1599735 176.32354736 8.1414032 6.64132643 165.04598999 -7.48724365
		 8.27428246 165.3318634 7.88543701 6.68611717 166.52282715 -7.27363586 7.54048109 162.49079895 9.15405273
		 -1.38616824 162.66688538 -9.4065094 1.44345129 175.11546326 10.027801514 1.14862049 174.51283264 -6.72764587
		 1.61694741 175.51422119 9.40939331 7.35914326 170.13894653 7.58885193 -3.73401976 161.93049622 -9.24978638
		 -2.75682926 167.15437317 13.82351685 -0.80120021 164.099029541 14.83821106 8.45553207 170.77435303 1.7077179
		 8.61975288 170.76805115 1.44544983 2.00021839142 161.83103943 -8.84718323 1.066756845 174.89752197 -6.33834839
		 1.15306532 175.94728088 -4.80455017 0.41480109 155.43516541 16.84283447 -1.15778399 163.37254333 15.11573792
		 -0.028473236 161.76605225 16.43896484 -1.51947427 162.88510132 15.33024597 -5.74912405 168.62705994 9.68315125
		 -8.20445442 171.27961731 3.50271606 -6.098891735 169.57514954 8.99066162 7.008225441 169.36244202 8.99533081
		 7.59202528 167.83987427 -7.23144531 7.22524643 169.60392761 8.41622925 6.25270081 166.29289246 10.084732056
		 -5.82597494 175.42976379 0.6681366 6.16365242 166.36149597 10.11001587 -0.6619308 166.0083312988 14.80465698
		 1.24525321 166.17208862 -10.04800415 -9.93129158 163.61099243 0.048828125 -6.19265795 166.31422424 10.071594238
		 0.17713162 165.71424866 15.168396 -7.025803089 168.37838745 8.48129272 2.099684 163.10891724 14.68478394
		 -6.95543146 168.19337463 8.63548279 -0.97370213 176.90028381 -3.21884155 -6.93028498 168.21157837 8.35704041
		 -1.86684382 159.84521484 15.87277222 9.30964279 162.70567322 -3.013427734 1.22712731 170.3196106 -9.53263855
		 9.6889534 162.81022644 -2.3150177 1.26418698 171.33172607 -9.21554565 -5.5345273 162.91389465 12.77146912
		 1.69502389 158.065231323 16.37670898 3.67303705 161.73513794 14.38383484 -6.7281661 166.085266113 -7.30412292
		 3.49323535 161.58055115 14.68717957 7.9435029 164.800354 7.83010864 7.81117392 169.084503174 6.20941162
		 8.01449585 164.15408325 -5.30258179 3.86956549 174.77624512 8.19966125 6.83313036 166.85939026 9.41261292
		 4.16357517 161.9604187 -8.36251831 -1.13299775 170.60829163 13.16670227 3.99740982 161.91639709 -8.52041626
		 5.72817945 175.25292969 -0.034500122 4.51257896 167.095031738 12.40943909 -8.71087837 163.15846252 5.75474548
		 -4.50928307 175.27397156 6.37696838 -7.15279722 170.67707825 7.37290955 9.14469147 163.5307312 -0.68560791
		 -7.41004229 170.91035461 6.94068909 9.25274467 163.46350098 -1.11737061 5.02971077 167.7210083 11.92800903
		 0.97556859 163.85566711 15.31221008 -4.9138937 166.88548279 11.84074402 1.048649073 163.32580566 15.188797
		 0.90472579 174.83280945 9.41290283 -7.47839975 170.77780151 6.65263367 -0.09942688 167.51219177 14.90441895
		 0.5855481 177.11958313 7.4044342 -0.0032031077 173.85676575 12.26341248 -0.29074222 155.58688354 16.83175659
		 2.36152244 161.090148926 15.18673706 -3.16654253 161.48419189 15.3183136 7.47171211 168.87695313 7.47131348
		 -6.43096638 169.52508545 9.44026184 0.4719713 166.11355591 14.74211121 5.71388578 175.43199158 1.019012451
		 7.14577198 170.53956604 7.59716797 -0.069081187 175.60256958 -5.34335327 -4.1223793 163.28578186 13.78097534
		 0.0031911025 175.91087341 -4.92852783 6.19363832 162.35426331 -8.35771179 8.53872299 171.12312317 1.077590942
		 6.61650896 162.38467407 -8.22528076 8.38217735 171.14625549 1.76052856 1.46596003 167.99725342 13.61967468
		 8.41080475 171.085586548 1.27713013 -8.048599243 165.61373901 7.85900879 6.92685032 166.65270996 9.29371643
		 -0.057007685 171.7668457 13.13423157 -7.89298868 170.88252258 2.69953918 -7.29804564 167.82757568 8.27159119
		 7.72671223 162.42959595 9.88839722 -0.0070264037 178.72731018 1.46228027 8.11631584 171.24543762 3.97325134
		 -6.12533903 162.81529236 -7.3825531 8.2702198 165.64929199 -5.50468445 -1.13466299 174.55227661 10.68238831
		 8.75132179 167.01574707 -4.39398193 -1.25272489 171.33117676 -9.21458435;
	setAttr ".vt[2324:2353]" 8.18754387 165.66163635 7.67425537 -1.29447818 170.66094971 -9.4303894
		 -8.23155594 166.051879883 7.75405884 -8.22320366 166.08921814 8.031692505 7.8966651 170.90008545 1.68263245
		 -6.77404261 161.83215332 10.71125793 -1.39896977 158.22377014 16.56355286 6.022060394 169.077270508 10.14103699
		 -8.25991631 165.66931152 -5.48796082 -1.058598638 175.29023743 9.072921753 -8.60926437 163.90800476 7.38136292
		 -1.17486203 175.2244873 9.10307312 7.47031784 168.41653442 8.42608643 9.42479706 168.80999756 -0.80812073
		 -9.99419975 162.9087677 2.39076233 9.29857826 168.6275177 -1.33544922 -9.93677711 162.88264465 2.55757141
		 -6.29303789 169.16194153 9.8187561 -9.92768669 162.99505615 2.89649963 -7.29787874 165.90937805 -6.77133179
		 8.67996979 167.2039032 -3.25764465 -7.32001925 165.84327698 -6.70425415 -6.7028513 163.95787048 9.77264404
		 8.43124771 162.5861969 -5.3144989 -6.83682108 166.35218811 10.13624573 -7.14655352 163.45230103 -6.93025208
		 8.53846169 169.39263916 3.3888092 -4.69464779 161.80656433 13.59420776 8.9718647 164.022201538 7.40405273
		 1.706622 166.46217346 13.83905029;
	setAttr -s 7068 ".ed";
	setAttr ".ed[0:165]"  1120 2153 1 2153 1965 1 1965 1120 1 1203 2075 1 2075 1201 1
		 1201 1203 1 130 1944 1 1944 730 1 730 130 1 297 1498 1 1498 1666 1 1666 297 1 2079 2074 1
		 2074 325 1 325 2079 1 294 2117 1 2117 1715 1 1715 294 1 2288 730 1 1944 2288 1 196 2082 1
		 2082 2265 1 2265 196 1 297 926 1 926 1498 1 1 599 1 599 2031 1 2031 1 1 606 1097 1
		 1097 1755 1 1755 606 1 868 383 1 383 441 1 441 868 1 383 1515 1 1515 441 1 623 269 1
		 269 330 1 330 623 1 7 1807 1 1807 5 1 5 7 1 387 2255 1 2255 509 1 509 387 1 694 7 1
		 5 694 1 2275 552 1 552 96 1 96 2275 1 553 1659 1 1659 2268 1 2268 553 1 1265 623 1
		 623 2085 1 2085 1265 1 1548 736 1 736 1016 1 1016 1548 1 1159 963 1 963 728 1 728 1159 1
		 255 1636 1 1636 1202 1 1202 255 1 728 532 1 532 1159 1 9 737 1 737 1397 1 1397 9 1
		 1307 1183 1 1183 264 1 264 1307 1 1710 1085 1 1085 624 1 624 1710 1 968 700 1 700 1696 1
		 1696 968 1 116 739 1 739 1762 1 1762 116 1 700 966 1 966 1190 1 1190 700 1 739 699 1
		 699 701 1 701 739 1 627 1260 1 1260 491 1 491 627 1 1055 1231 1 1231 1422 1 1422 1055 1
		 795 112 1 112 2053 1 2053 795 1 795 2346 1 2346 112 1 1376 2076 1 2076 880 1 880 1376 1
		 520 809 1 809 2316 1 2316 520 1 1580 1471 1 1471 898 1 898 1580 1 1579 864 1 864 1470 1
		 1470 1579 1 371 1188 1 1188 1627 1 1627 371 1 597 13 1 13 558 1 558 597 1 646 73 1
		 73 1349 1 1349 646 1 13 271 1 271 457 1 457 13 1 883 18 1 18 380 1 380 883 1 82 941 1
		 941 1595 1 1595 82 1 1592 358 1 358 939 1 939 1592 1 104 748 1 748 1122 1 1122 104 1
		 230 1244 1 1244 1439 1 1439 230 1 900 186 1 186 265 1 265 900 1 1602 375 1 375 796 1
		 796 1602 1 20 1341 1 1341 137 1 137 20 1 30 117 1 117 1026 1 1026 30 1 21 1432 1
		 1432 1786 1 1786 21 1 144 105 1 105 808 1 808 144 1 715 1364 1 1364 135 1 135 715 1
		 896 62 1 62 1374 1 1374 896 1 1124 223 1 223 183 1 183 1124 1 890 1342 1;
	setAttr ".ed[166:331]" 1342 49 1 49 890 1 1821 61 1 61 1555 1 1555 1821 1 752 1585 1
		 1585 258 1 258 752 1 855 493 1 493 1257 1 1257 855 1 1155 859 1 859 17 1 17 1155 1
		 613 1141 1 1141 921 1 921 613 1 154 1450 1 1450 1146 1 1146 154 1 842 1278 1 1278 1009 1
		 1009 842 1 1531 1285 1 1285 217 1 217 1531 1 453 544 1 544 852 1 852 453 1 416 270 1
		 270 1691 1 1691 416 1 1194 594 1 594 192 1 192 1194 1 657 1172 1 1172 735 1 735 657 1
		 1437 308 1 308 392 1 392 1437 1 418 901 1 901 279 1 279 418 1 395 167 1 167 1236 1
		 1236 395 1 23 56 1 56 372 1 372 23 1 1605 1791 1 1791 420 1 420 1605 1 337 2034 1
		 2034 38 1 38 337 1 1535 633 1 633 1634 1 1634 1535 1 304 1442 1 1442 1629 1 1629 304 1
		 1040 157 1 157 545 1 545 1040 1 587 157 1 1040 587 1 1291 834 1 834 1357 1 1357 1291 1
		 1254 870 1 870 742 1 742 1254 1 37 838 1 838 542 1 542 37 1 155 830 1 830 1521 1
		 1521 155 1 38 1655 1 1655 337 1 94 1417 1 1417 1270 1 1270 94 1 308 1191 1 1191 392 1
		 861 153 1 153 1049 1 1049 861 1 25 386 1 386 2182 1 2182 25 1 948 1166 1 1166 343 1
		 343 948 1 310 136 1 136 1690 1 1690 310 1 650 132 1 132 172 1 172 650 1 1426 33 1
		 33 1469 1 1469 1426 1 1357 1355 1 1355 1291 1 369 1313 1 1313 776 1 776 369 1 1573 656 1
		 656 1208 1 1208 1573 1 169 1624 1 1624 1464 1 1464 169 1 2245 2243 1 2243 781 1 781 2245 1
		 497 500 1 500 1881 1 1881 497 1 1138 74 1 74 1916 1 1916 1138 1 530 1838 1 1838 533 1
		 533 530 1 630 1609 1 1609 682 1 682 630 1 526 744 1 744 183 1 183 526 1 233 444 1
		 444 751 1 751 233 1 278 50 1 50 1096 1 1096 278 1 1219 815 1 815 1500 1 1500 1219 1
		 1288 669 1 669 716 1 716 1288 1 1623 927 1 927 1088 1 1088 1623 1 71 1929 1 1929 1127 1
		 1127 71 1 464 185 1 185 211 1 211 464 1 1232 170 1 170 298 1 298 1232 1 127 449 1
		 449 1653 1 1653 127 1 232 1207 1 1207 2192 1 2192 232 1 179 435 1 435 2066 1 2066 179 1;
	setAttr ".ed[332:497]" 946 145 1 145 757 1 757 946 1 1516 1622 1 1622 1514 1
		 1514 1516 1 298 56 1 56 1232 1 1425 1718 1 1718 313 1 313 1425 1 1328 1208 1 1208 764 1
		 764 1328 1 330 2083 1 2083 623 1 285 1182 1 1182 1184 1 1184 285 1 691 417 1 417 487 1
		 487 691 1 972 1041 1 1041 10 1 10 972 1 515 266 1 266 345 1 345 515 1 276 1253 1
		 1253 1658 1 1658 276 1 2046 813 1 813 226 1 226 2046 1 1213 2162 1 2162 85 1 85 1213 1
		 139 203 1 203 1571 1 1571 139 1 1166 538 1 538 343 1 1023 339 1 339 1085 1 1085 1023 1
		 705 765 1 765 473 1 473 705 1 992 1122 1 1122 1075 1 1075 992 1 654 1589 1 1589 1279 1
		 1279 654 1 359 1524 1 1524 616 1 616 359 1 859 1317 1 1317 493 1 493 859 1 210 1648 1
		 1648 486 1 486 210 1 1456 774 1 774 2243 1 2243 1456 1 1202 1298 1 1298 1770 1 1770 1202 1
		 303 549 1 549 1759 1 1759 303 1 149 463 1 463 1421 1 1421 149 1 68 1575 1 1575 613 1
		 613 68 1 250 1932 1 1932 1416 1 1416 250 1 2146 226 1 813 2146 1 1127 919 1 919 101 1
		 101 1127 1 605 2262 1 2262 40 1 40 605 1 1336 939 1 939 137 1 137 1336 1 1582 535 1
		 535 1238 1 1238 1582 1 1236 314 1 314 395 1 1179 505 1 505 543 1 543 1179 1 60 1092 1
		 1092 1014 1 1014 60 1 1024 2164 1 2164 339 1 339 1024 1 328 1517 1 1517 1034 1 1034 328 1
		 58 1654 1 1654 1510 1 1510 58 1 667 1458 1 1458 887 1 887 667 1 2293 365 1 365 1882 1
		 1882 2293 1 1132 2115 1 2115 1905 1 1905 1132 1 858 2078 1 2078 920 1 920 858 1 394 1048 1
		 1048 474 1 474 394 1 2306 663 1 663 1209 1 1209 2306 1 909 2203 1 2203 723 1 723 909 1
		 78 2010 1 2010 390 1 390 78 1 720 1943 1 1943 1946 1 1946 720 1 714 79 1 79 248 1
		 248 714 1 1936 567 1 567 899 1 899 1936 1 6 1721 1 1721 146 1 146 6 1 363 1277 1
		 1277 1152 1 1152 363 1 81 235 1 235 531 1 531 81 1 1081 430 1 430 1389 1 1389 1081 1
		 215 333 1 333 1025 1 1025 215 1 409 593 1 593 997 1 997 409 1 678 1593 1 1593 1246 1
		 1246 678 1;
	setAttr ".ed[498:663]" 206 1326 1 1326 305 1 305 206 1 1419 370 1 370 1878 1
		 1878 1419 1 1425 1545 1 1545 1842 1 1842 1425 1 1211 1215 1 1215 762 1 762 1211 1
		 252 139 1 139 2073 1 2073 252 1 1219 90 1 90 218 1 218 1219 1 885 263 1 263 1289 1
		 1289 885 1 949 672 1 672 1861 1 1861 949 1 2216 1873 1 1873 1631 1 1631 2216 1 645 1771 1
		 1771 1217 1 1217 645 1 1858 463 1 149 1858 1 1081 89 1 89 430 1 447 1603 1 1603 804 1
		 804 447 1 86 70 1 70 605 1 605 86 1 507 2271 1 2271 1578 1 1578 507 1 164 66 1 66 91 1
		 91 164 1 61 640 1 640 1216 1 1216 61 1 897 162 1 162 379 1 379 897 1 690 34 1 34 1333 1
		 1333 690 1 100 1312 1 1312 714 1 714 100 1 2100 565 1 565 31 1 31 2100 1 438 664 1
		 664 2060 1 2060 438 1 774 2336 1 2336 2243 1 1720 1222 1 1222 15 1 15 1720 1 939 940 1
		 940 137 1 1093 468 1 468 824 1 824 1093 1 2238 527 1 527 2017 1 2017 2238 1 502 884 1
		 884 400 1 400 502 1 63 796 1 375 63 1 404 1117 1 1117 162 1 162 404 1 630 1880 1
		 1880 1609 1 99 41 1 41 281 1 281 99 1 256 1356 1 1356 577 1 577 256 1 714 2205 1
		 2205 100 1 1350 1536 1 1536 29 1 29 1350 1 1472 71 1 1127 1472 1 65 535 1 535 1352 1
		 1352 65 1 581 353 1 353 529 1 529 581 1 888 279 1 279 1243 1 1243 888 1 869 417 1
		 691 869 1 959 2067 1 2067 2065 1 2065 959 1 123 648 1 648 46 1 46 123 1 578 534 1
		 534 832 1 832 578 1 767 1136 1 1136 202 1 202 767 1 1879 522 1 522 894 1 894 1879 1
		 623 146 1 146 106 1 106 623 1 106 269 1 661 785 1 785 1998 1 1998 661 1 1406 1302 1
		 1302 1011 1 1011 1406 1 1913 194 1 194 2069 1 2069 1913 1 1400 355 1 355 600 1 600 1400 1
		 1768 762 1 762 1463 1 1463 1768 1 1318 1457 1 1457 248 1 248 1318 1 110 94 1 1270 110 1
		 1549 2004 1 2004 214 1 214 1549 1 111 2337 1 2337 568 1 568 111 1 1367 571 1 571 930 1
		 930 1367 1 1183 777 1 777 264 1 698 696 1 696 506 1 506 698 1 1761 456 1 456 361 1;
	setAttr ".ed[664:829]" 361 1761 1 1313 508 1 508 776 1 1276 2135 1 2135 1101 1
		 1101 1276 1 1729 3 1 3 1276 1 1276 1729 1 113 361 1 361 797 1 797 113 1 2159 859 1
		 493 2159 1 652 1231 1 1055 652 1 1762 1583 1 1583 116 1 1493 2300 1 2300 2013 1 2013 1493 1
		 1051 482 1 482 41 1 41 1051 1 1720 2125 1 2125 1797 1 1797 1720 1 1409 537 1 537 1173 1
		 1173 1409 1 119 1434 1 1434 121 1 121 119 1 1287 1759 1 549 1287 1 64 2331 1 2331 120 1
		 120 64 1 1533 1090 1 1090 2246 1 2246 1533 1 779 905 1 905 1844 1 1844 779 1 1179 98 1
		 98 505 1 2064 122 1 122 179 1 179 2064 1 749 1616 1 1616 1281 1 1281 749 1 598 1632 1
		 1632 857 1 857 598 1 970 1450 1 154 970 1 54 1949 1 1949 1528 1 1528 54 1 120 1999 1
		 1999 2049 1 2049 120 1 152 860 1 860 209 1 209 152 1 182 1046 1 1046 1618 1 1618 182 1
		 1542 1694 1 1694 1692 1 1692 1542 1 1689 199 1 199 6 1 6 1689 1 2021 1558 1 1558 1360 1
		 1360 2021 1 1360 770 1 770 2021 1 1301 128 1 128 83 1 83 1301 1 731 305 1 1326 731 1
		 124 1162 1 1162 129 1 129 124 1 1041 1540 1 1540 10 1 234 130 1 730 234 1 234 693 1
		 693 130 1 2114 1664 1 1664 1964 1 1964 2114 1 1670 174 1 174 2128 1 2128 1670 1 39 480 1
		 480 132 1 132 39 1 21 1134 1 1134 1225 1 1225 21 1 882 138 1 138 1308 1 1308 882 1
		 510 822 1 822 1171 1 1171 510 1 858 1643 1 1643 275 1 275 858 1 1616 147 1 147 1281 1
		 745 2112 1 2112 1373 1 1373 745 1 45 1597 1 1597 602 1 602 45 1 1929 2349 1 2349 686 1
		 686 1929 1 43 1180 1 1180 105 1 105 43 1 1222 1668 1 1668 15 1 457 95 1 95 13 1 1670 1044 1
		 1044 133 1 133 1670 1 655 1267 1 1267 1530 1 1530 655 1 938 877 1 877 85 1 85 938 1
		 938 1215 1 1215 799 1 799 938 1 442 1153 1 1153 366 1 366 442 1 19 442 1 366 19 1
		 632 50 1 278 632 1 420 50 1 50 1605 1 1475 1941 1 1941 771 1 771 1475 1 230 1454 1
		 1454 421 1 421 230 1 640 747 1 747 1216 1 754 1896 1 1896 609 1 609 754 1 1295 105 1;
	setAttr ".ed[830:995]" 144 1295 1 454 548 1 548 55 1 55 454 1 1210 259 1 259 788 1
		 788 1210 1 818 1501 1 1501 2094 1 2094 818 1 504 363 1 363 323 1 323 504 1 2353 1152 1
		 1152 323 1 323 2353 1 134 1214 1 1214 1256 1 1256 134 1 232 1368 1 1368 1726 1 1726 232 1
		 148 1310 1 1310 1431 1 1431 148 1 1431 57 1 57 148 1 149 876 1 876 1858 1 653 833 1
		 833 483 1 483 653 1 944 710 1 710 150 1 150 944 1 1398 411 1 411 1270 1 1270 1398 1
		 718 1410 1 1410 1039 1 1039 718 1 1643 551 1 551 275 1 209 1144 1 1144 152 1 557 1465 1
		 1465 245 1 245 557 1 1384 1493 1 2013 1384 1 266 1869 1 1869 345 1 857 451 1 451 1069 1
		 1069 857 1 104 123 1 123 748 1 39 1148 1 1148 480 1 1359 864 1 864 517 1 517 1359 1
		 82 503 1 503 941 1 1543 326 1 326 646 1 646 1543 1 1224 157 1 157 373 1 373 1224 1
		 2105 16 1 16 115 1 115 2105 1 1179 158 1 158 98 1 460 763 1 763 521 1 521 460 1 1727 1229 1
		 1229 689 1 689 1727 1 188 115 1 115 280 1 280 188 1 160 1092 1 60 160 1 912 158 1
		 1179 912 1 2175 620 1 620 161 1 161 2175 1 445 1187 1 1187 2055 1 2055 445 1 93 567 1
		 567 1038 1 1038 93 1 565 93 1 93 1059 1 1059 565 1 81 1121 1 1121 235 1 1371 745 1
		 1373 1371 1 2278 1261 1 1261 707 1 707 2278 1 707 80 1 80 2278 1 1364 2155 1 2155 135 1
		 53 212 1 212 1424 1 1424 53 1 502 205 1 205 884 1 877 1213 1 743 576 1 576 823 1
		 823 743 1 1685 397 1 397 1086 1 1086 1685 1 616 629 1 629 2062 1 2062 616 1 1259 519 1
		 519 965 1 965 1259 1 618 329 1 329 312 1 312 618 1 534 143 1 143 329 1 329 534 1
		 753 407 1 407 782 1 782 753 1 1032 81 1 531 1032 1 1484 344 1 344 582 1 582 1484 1
		 520 697 1 697 2137 1 2137 520 1 617 1516 1 1516 286 1 286 617 1 579 542 1 542 440 1
		 440 579 1 51 173 1 173 675 1 675 51 1 619 235 1 235 1321 1 1321 619 1 174 2242 1
		 2242 2128 1 1452 324 1 324 602 1 602 1452 1 798 21 1 21 406 1 406 798 1;
	setAttr ".ed[996:1161]" 643 1663 1 1663 1057 1 1057 643 1 826 2200 1 2200 1282 1
		 1282 826 1 1376 791 1 791 1743 1 1743 1376 1 308 2054 1 2054 1191 1 2221 44 1 44 1483 1
		 1483 2221 1 178 318 1 318 760 1 760 178 1 210 320 1 320 1648 1 179 1157 1 1157 1407 1
		 1407 179 1 1178 427 1 427 1072 1 1072 1178 1 1774 1707 1 1707 586 1 586 1774 1 1453 725 1
		 725 1455 1 1455 1453 1 604 546 1 546 177 1 177 604 1 551 1645 1 1645 1204 1 1204 551 1
		 1181 673 1 673 262 1 262 1181 1 860 362 1 362 1428 1 1428 860 1 129 1170 1 1170 124 1
		 957 1106 1 1106 64 1 64 957 1 184 1194 1 1194 893 1 893 184 1 482 184 1 184 41 1
		 34 1859 1 1859 1764 1 1764 34 1 1007 1005 1 1005 706 1 706 1007 1 853 1220 1 1220 426 1
		 426 853 1 853 415 1 415 1220 1 1544 643 1 643 187 1 187 1544 1 175 1614 1 1614 109 1
		 109 175 1 797 689 1 1229 797 1 2329 620 1 620 795 1 795 2329 1 414 2313 1 2313 1737 1
		 1737 414 1 1004 851 1 851 1436 1 1436 1004 1 350 354 1 354 2208 1 2208 350 1 1455 738 1
		 738 1453 1 1439 1380 1 1380 1590 1 1590 1439 1 2141 1380 1 1380 2251 1 2251 2141 1
		 577 190 1 190 1284 1 1284 577 1 32 738 1 738 1447 1 1447 32 1 38 477 1 477 1655 1
		 1565 1293 1 1293 2262 1 2262 1565 1 325 340 1 340 2079 1 383 2215 1 2215 1515 1 1417 1151 1
		 1151 1382 1 1382 1417 1 193 1382 1 1382 1334 1 1334 193 1 108 563 1 563 1610 1 1610 108 1
		 1083 247 1 247 194 1 194 1083 1 1412 1018 1 1018 972 1 972 1412 1 1021 1957 1 1957 419 1
		 419 1021 1 937 198 1 198 321 1 321 937 1 769 726 1 726 2176 1 2176 769 1 1620 1679 1
		 1679 603 1 603 1620 1 419 2181 1 2181 1021 1 1975 82 1 1595 1975 1 804 476 1 476 538 1
		 538 804 1 8 696 1 698 8 1 1794 8 1 698 1794 1 798 1432 1 416 348 1 348 1418 1 1418 416 1
		 2152 1857 1 1857 1989 1 1989 2152 1 961 1821 1 1821 1525 1 1525 961 1 60 1687 1 1687 1812 1
		 1812 60 1 1133 141 1 141 2233 1 2233 1133 1 27 960 1 960 1909 1 1909 27 1 1571 879 1
		 879 139 1;
	setAttr ".ed[1162:1327]" 672 206 1 206 1861 1 87 517 1 864 87 1 580 1325 1 1325 207 1
		 207 580 1 1232 997 1 997 170 1 1830 1314 1 1314 14 1 14 1830 1 1314 12 1 12 2170 1
		 2170 1314 1 1451 1449 1 1449 725 1 725 1451 1 180 580 1 580 1309 1 1309 180 1 1414 1305 1
		 1305 351 1 351 1414 1 1825 55 1 55 1639 1 1639 1825 1 1019 1838 1 530 1019 1 1274 92 1
		 92 768 1 768 1274 1 53 1541 1 1541 1167 1 1167 53 1 1086 1175 1 1175 1685 1 898 1361 1
		 1361 511 1 511 898 1 511 1557 1 1557 898 1 2246 935 1 935 1533 1 935 848 1 848 1533 1
		 215 825 1 825 333 1 825 458 1 458 1339 1 1339 825 1 608 393 1 393 216 1 216 608 1
		 2023 2180 1 2180 492 1 492 2023 1 908 1707 1 1774 908 1 503 352 1 352 156 1 156 503 1
		 1037 422 1 422 181 1 181 1037 1 1916 1937 1 1937 1138 1 297 1415 1 1415 926 1 1966 130 1
		 693 1966 1 755 980 1 980 702 1 702 755 1 1681 1617 1 1617 197 1 197 1681 1 804 1378 1
		 1378 447 1 423 1492 1 1492 2281 1 2281 423 1 155 222 1 222 380 1 380 155 1 1716 1148 1
		 1148 1002 1 1002 1716 1 223 1383 1 1383 183 1 863 1066 1 1066 77 1 77 863 1 1870 1647 1
		 1647 721 1 721 1870 1 43 1863 1 1863 1180 1 1490 225 1 225 485 1 485 1490 1 408 414 1
		 1737 408 1 528 1078 1 1078 52 1 52 528 1 311 1594 1 1594 52 1 52 311 1 1677 711 1
		 711 1165 1 1165 1677 1 229 268 1 268 561 1 561 229 1 681 1111 1 1111 525 1 525 681 1
		 525 438 1 438 358 1 358 525 1 410 1677 1 1165 410 1 1435 76 1 76 134 1 134 1435 1
		 1071 342 1 342 523 1 523 1071 1 17 1077 1 1077 523 1 523 17 1 152 1250 1 1250 810 1
		 810 152 1 1545 497 1 497 1842 1 232 2028 1 2028 1207 1 1226 1538 1 1538 634 1 634 1226 1
		 1543 911 1 911 326 1 1351 1034 1 1517 1351 1 241 1793 1 1793 584 1 584 241 1 1793 1974 1
		 1974 584 1 1086 928 1 928 1036 1 1036 1086 1 928 1795 1 1795 1036 1 1337 510 1 510 708 1
		 708 1337 1 1337 822 1 1636 1298 1 1154 504 1 323 1154 1 788 1990 1 1990 1686 1 1686 788 1;
	setAttr ".ed[1328:1493]" 508 1621 1 1621 1646 1 1646 508 1 1084 541 1 541 347 1
		 347 1084 1 780 1866 1 1866 1713 1 1713 780 1 1043 74 1 74 1559 1 1559 1043 1 300 866 1
		 866 403 1 403 300 1 241 2115 1 1132 241 1 78 2117 1 2117 2010 1 1887 434 1 434 242 1
		 242 1887 1 1008 1963 1 1963 504 1 504 1008 1 1850 1778 1 1778 1813 1 1813 1850 1
		 2065 1110 1 1110 516 1 516 2065 1 2265 244 1 244 196 1 108 835 1 835 563 1 514 1029 1
		 1029 2022 1 2022 514 1 246 1778 1 1778 2134 1 2134 246 1 773 559 1 559 1240 1 1240 773 1
		 47 845 1 845 245 1 245 47 1 556 0 1 0 2071 1 2071 556 1 2071 1083 1 1083 556 1 1457 2317 1
		 2317 248 1 1536 2205 1 2205 29 1 1399 249 1 249 171 1 171 1399 1 1484 249 1 249 344 1
		 569 68 1 613 569 1 714 1316 1 1316 79 1 291 1300 1 1300 253 1 253 291 1 1219 88 1
		 88 815 1 1448 612 1 612 1413 1 1413 1448 1 1905 1311 1 1311 1132 1 1335 2191 1 2191 1306 1
		 1306 1335 1 1868 1553 1 1553 2339 1 2339 1868 1 60 2067 1 2067 1637 1 1637 60 1 1253 417 1
		 417 1658 1 1818 1345 1 1345 437 1 437 1818 1 637 1921 1 1921 1199 1 1199 637 1 947 1375 1
		 1375 1147 1 1147 947 1 30 947 1 947 117 1 90 1758 1 1758 218 1 815 2092 1 2092 1500 1
		 258 1824 1 1824 752 1 1788 938 1 799 1788 1 572 671 1 671 1244 1 1244 572 1 421 1244 1
		 1790 2218 1 2218 470 1 470 1790 1 1788 2073 1 139 1788 1 261 816 1 816 84 1 84 261 1
		 1494 1116 1 1116 2019 1 2019 1494 1 564 125 1 125 1428 1 1428 564 1 783 738 1 1455 783 1
		 1915 86 1 86 257 1 257 1915 1 360 1665 1 1665 257 1 257 360 1 1187 736 1 736 2055 1
		 943 1338 1 1338 566 1 566 943 1 1257 265 1 186 1257 1 823 1922 1 1922 1845 1 1845 823 1
		 1626 233 1 751 1626 1 751 2081 1 2081 1626 1 267 2278 1 80 267 1 654 2285 1 2285 1589 1
		 268 1872 1 1872 2282 1 2282 268 1 740 1341 1 20 740 1 2230 106 1 106 1100 1 1100 2230 1
		 693 1832 1 1832 1966 1 1418 270 1 1333 92 1 92 690 1 271 1074 1 1074 457 1 1072 432 1
		 432 1178 1;
	setAttr ".ed[1494:1659]" 722 673 1 673 272 1 272 722 1 1461 628 1 628 917 1 917 1461 1
		 110 1476 1 1476 94 1 2199 1891 1 1891 2005 1 2005 2199 1 1461 673 1 673 628 1 1123 489 1
		 489 1177 1 1177 1123 1 1330 275 1 275 1588 1 1588 1330 1 932 1165 1 1165 1329 1 1329 932 1
		 240 276 1 276 204 1 204 240 1 585 1862 1 1862 274 1 274 585 1 1050 1246 1 1246 277 1
		 277 1050 1 1047 498 1 498 2088 1 2088 1047 1 425 1812 1 1812 338 1 338 425 1 24 2233 1
		 2233 1812 1 1812 24 1 903 1837 1 1837 1427 1 1427 903 1 1243 1139 1 1139 529 1 529 1243 1
		 1570 280 1 280 562 1 562 1570 1 16 280 1 1193 281 1 281 1053 1 1053 1193 1 1193 858 1
		 858 663 1 663 1193 1 136 43 1 43 1690 1 454 1474 1 1474 284 1 284 454 1 969 1120 1
		 1120 1591 1 1591 969 1 4 1591 1 1591 1809 1 1809 4 1 550 993 1 993 284 1 284 550 1
		 615 286 1 1516 615 1 285 667 1 887 285 1 893 1197 1 1197 1437 1 1437 893 1 837 1344 1
		 1344 615 1 615 837 1 678 626 1 626 1593 1 287 57 1 1431 287 1 524 655 1 1530 524 1
		 2282 193 1 193 288 1 288 2282 1 288 268 1 289 2251 1 2251 1922 1 1922 289 1 823 289 1
		 1258 380 1 380 1708 1 1708 1258 1 921 175 1 109 921 1 388 2320 1 2320 2322 1 2322 388 1
		 1529 2092 1 815 1529 1 592 1014 1 1014 292 1 292 592 1 160 592 1 592 1176 1 1176 160 1
		 50 293 1 293 1096 1 2307 1834 1 1834 293 1 293 2307 1 294 1775 1 1775 2117 1 1840 347 1
		 541 1840 1 295 153 1 861 295 1 2013 827 1 827 1384 1 66 296 1 296 91 1 1202 1673 1
		 1673 255 1 758 1855 1 1855 1126 1 1126 758 1 1087 1319 1 1319 2237 1 2237 1087 1
		 1744 1848 1 1848 719 1 719 1744 1 1321 51 1 51 619 1 1203 1058 1 1058 1205 1 1205 1203 1
		 566 1779 1 1779 943 1 300 724 1 724 866 1 1428 1091 1 1091 564 1 301 637 1 637 237 1
		 237 301 1 1164 1750 1 1750 989 1 989 1164 1 724 1249 1 1249 302 1 302 724 1 667 1247 1
		 1247 1458 1 1791 806 1 806 420 1 645 1858 1 876 645 1 304 618 1 312 304 1 483 1630 1
		 1630 1011 1;
	setAttr ".ed[1660:1825]" 1011 483 1 128 614 1 614 83 1 656 1671 1 1671 1208 1
		 1035 936 1 936 700 1 700 1035 1 1035 1073 1 1073 936 1 1251 2051 1 2051 996 1 996 1251 1
		 996 1304 1 1304 150 1 150 996 1 1020 881 1 881 1510 1 1510 1020 1 177 1508 1 1508 604 1
		 1536 1395 1 1395 2205 1 1146 102 1 102 581 1 581 1146 1 588 945 1 945 847 1 847 588 1
		 1663 847 1 847 1057 1 311 185 1 185 1594 1 1005 1112 1 1112 706 1 1444 431 1 431 1011 1
		 1011 1444 1 107 111 1 111 431 1 431 107 1 1740 481 1 481 735 1 735 1740 1 298 719 1
		 719 56 1 760 1352 1 1352 178 1 1607 1865 1 1865 987 1 987 1607 1 1328 1573 1 1156 1093 1
		 1093 330 1 330 1156 1 1472 316 1 316 71 1 919 1741 1 1741 101 1 2165 2167 1 2167 854 1
		 854 2165 1 1130 315 1 315 925 1 925 1130 1 1773 1239 1 1239 1237 1 1237 1773 1 320 1237 1
		 1237 1137 1 1137 320 1 792 319 1 319 925 1 925 792 1 792 1095 1 1095 319 1 320 1773 1
		 2332 1303 1 1303 144 1 144 2332 1 321 737 1 9 321 1 321 1803 1 1803 737 1 1098 71 1
		 316 1098 1 2332 1388 1 1388 1303 1 1152 1480 1 1480 323 1 1084 1480 1 1480 541 1
		 995 131 1 131 324 1 324 995 1 2242 1492 1 423 2242 1 1513 1733 1 1733 108 1 108 1513 1
		 1126 1513 1 108 1126 1 646 755 1 755 73 1 755 59 1 59 73 1 1297 66 1 66 452 1 452 1297 1
		 66 1031 1 1031 452 1 2063 1517 1 328 2063 1 1617 1684 1 1684 197 1 609 2089 1 2089 754 1
		 1507 1854 1 1854 1738 1 1738 1507 1 1478 2083 1 330 1478 1 792 2229 1 2229 1095 1
		 1977 331 1 331 536 1 536 1977 1 941 42 1 42 1595 1 332 1735 1 1735 408 1 408 332 1
		 1955 2181 1 2181 1756 1 1756 1955 1 1012 914 1 914 638 1 638 1012 1 1262 914 1 1012 1262 1
		 471 2015 1 2015 228 1 228 471 1 681 658 1 658 2015 1 2015 681 1 142 335 1 335 342 1
		 342 142 1 865 2327 1 2327 499 1 499 865 1 1884 1889 1 1889 336 1 336 1884 1 270 1886 1
		 1886 1691 1 337 1578 1 1578 1125 1 1125 337 1 337 1104 1 1104 1578 1 1978 141 1 141 2276 1
		 2276 1978 1 1559 1862 1;
	setAttr ".ed[1826:1991]" 1862 1722 1 1722 1559 1 339 1676 1 1676 1953 1 1953 339 1
		 197 851 1 851 1681 1 1405 340 1 340 1513 1 1513 1405 1 2330 2201 1 2201 1203 1 1203 2330 1
		 1247 341 1 341 302 1 302 1247 1 364 302 1 341 364 1 771 342 1 335 771 1 670 238 1
		 238 2204 1 2204 670 1 343 1150 1 1150 948 1 1488 1085 1 1710 1488 1 1027 344 1 249 1027 1
		 739 344 1 1027 739 1 1041 328 1 328 1065 1 1065 1041 1 129 526 1 526 1170 1 52 69 1
		 69 346 1 346 52 1 1808 1879 1 894 1808 1 1082 1154 1 323 1082 1 1391 239 1 239 1082 1
		 1082 1391 1 348 1042 1 1042 1230 1 1230 348 1 1230 569 1 569 1107 1 1107 1230 1 930 1948 1
		 1948 349 1 349 930 1 169 1503 1 1503 1624 1 2208 1272 1 1272 350 1 1511 1682 1 1682 583 1
		 583 1511 1 1269 1973 1 1973 1000 1 1000 1269 1 1000 145 1 145 1362 1 1362 1000 1
		 444 1695 1 1695 1322 1 1322 444 1 621 636 1 636 842 1 842 621 1 102 353 1 852 1581 1
		 1581 453 1 621 1322 1 1322 636 1 914 1142 1 1142 638 1 1118 600 1 355 1118 1 355 835 1
		 835 244 1 244 355 1 1523 314 1 314 1877 1 1877 1523 1 173 811 1 811 675 1 629 1731 1
		 1731 357 1 357 629 1 2131 2026 1 2026 1178 1 1178 2131 1 358 635 1 635 688 1 688 358 1
		 2352 2060 1 2060 358 1 358 2352 1 359 907 1 907 1524 1 54 2049 1 2049 1949 1 1206 1289 1
		 263 1206 1 551 1588 1 361 17 1 17 687 1 687 361 1 456 17 1 152 362 1 810 1433 1 1433 152 1
		 363 106 1 106 1615 1 1615 363 1 1613 950 1 950 603 1 603 1613 1 1182 364 1 364 1184 1
		 190 1045 1 1045 1284 1 365 139 1 139 1882 1 139 1946 1 1946 844 1 844 139 1 284 818 1
		 818 1496 1 1496 284 1 1210 818 1 2094 1210 1 1565 2284 1 2284 1293 1 1872 1917 1
		 1917 2282 1 243 2099 1 2099 368 1 368 243 1 773 2022 1 1029 773 1 148 1171 1 1171 1310 1
		 1047 1798 1 1798 1537 1 1537 1047 1 370 2016 1 2016 574 1 574 370 1 69 919 1 919 346 1
		 371 1819 1 1819 1188 1 369 1732 1 1732 1313 1 1309 1068 1 1068 180 1 657 209 1 209 1172 1
		 2326 625 1 625 499 1;
	setAttr ".ed[1992:2157]" 499 2326 1 499 1286 1 1286 1282 1 1282 499 1 1532 595 1
		 595 1228 1 1228 1532 1 668 2080 1 2080 634 1 634 668 1 309 63 1 375 309 1 581 951 1
		 951 1146 1 1666 376 1 376 297 1 2239 918 1 918 1087 1 1087 2239 1 182 377 1 377 1046 1
		 262 1430 1 1430 182 1 182 262 1 273 1841 1 1841 378 1 378 273 1 681 2004 1 2004 658 1
		 1346 897 1 379 1346 1 404 1381 1 1381 1117 1 1258 830 1 830 380 1 158 381 1 381 98 1
		 871 763 1 763 379 1 379 871 1 2076 159 1 159 880 1 2076 1366 1 1366 159 1 2184 4 1
		 1809 2184 1 509 1161 1 1161 387 1 1198 77 1 77 384 1 384 1198 1 723 2318 1 2318 909 1
		 2112 2110 1 2110 1373 1 2126 545 1 545 1220 1 1220 2126 1 1030 386 1 25 1030 1 2021 1983 1
		 1983 1558 1 913 1143 1 1143 1161 1 1161 913 1 434 1904 1 1904 242 1 388 251 1 251 2320 1
		 1125 2032 1 2032 337 1 150 389 1 389 944 1 389 1382 1 1382 944 1 720 390 1 390 1943 1
		 639 2136 1 2136 1796 1 1796 639 1 1242 1 1 1 391 1 391 1242 1 198 685 1 685 1276 1
		 1276 198 1 1053 392 1 392 1195 1 1195 1053 1 893 41 1 608 785 1 785 393 1 431 1367 1
		 1367 785 1 785 431 1 394 99 1 99 1652 1 1652 394 1 41 1552 1 1552 1051 1 1795 1324 1
		 1324 712 1 712 1795 1 1411 173 1 173 1586 1 1586 1411 1 396 1552 1 1552 1554 1 1554 396 1
		 490 1942 1 1942 1049 1 1049 490 1 743 397 1 397 576 1 1324 1908 1 1908 712 1 398 729 1
		 729 1280 1 1280 398 1 1882 2123 1 2123 2293 1 320 2011 1 2011 322 1 322 320 1 1973 320 1
		 210 1973 1 213 97 1 97 400 1 400 213 1 796 97 1 97 1602 1 191 946 1 946 1380 1 1380 191 1
		 191 145 1 98 402 1 402 505 1 1117 779 1 779 871 1 871 1117 1 866 662 1 662 403 1
		 1460 1654 1 58 1460 1 756 1811 1 1811 119 1 119 756 1 418 610 1 610 901 1 405 403 1
		 662 405 1 1426 889 1 889 33 1 1141 1544 1 187 1141 1 1575 1141 1 1032 929 1 929 170 1
		 170 1032 1 641 849 1 849 127 1 127 641 1 1438 408 1 408 1372 1 1372 1438 1 1265 660 1;
	setAttr ".ed[2158:2323]" 660 6 1 6 1265 1 922 409 1 409 1560 1 1560 922 1 1030 1562 1
		 1562 386 1 561 410 1 410 229 1 1588 229 1 229 1330 1 411 110 1 273 110 1 110 1841 1
		 412 2309 1 2309 603 1 603 412 1 1412 1340 1 1340 2181 1 2181 1412 1 413 872 1 872 374 1
		 374 413 1 668 2014 1 2014 413 1 413 668 1 225 1438 1 1438 1628 1 1628 225 1 624 1004 1
		 1004 1710 1 415 988 1 988 715 1 715 415 1 990 900 1 265 990 1 1691 202 1 202 416 1
		 798 1042 1 1042 1432 1 1763 1656 1 1656 417 1 417 1763 1 869 1108 1 1108 417 1 418 775 1
		 775 610 1 1858 1856 1 1856 463 1 488 1412 1 1412 1692 1 1692 488 1 972 1692 1 420 1644 1
		 1644 2305 1 2305 420 1 806 67 1 67 420 1 421 572 1 1296 421 1 421 670 1 670 1296 1
		 718 1846 1 1846 1935 1 1935 718 1 293 218 1 218 1096 1 2006 221 1 221 423 1 423 2006 1
		 1044 221 1 221 133 1 1738 424 1 424 1674 1 1674 1738 1 571 1518 1 1518 930 1 425 204 1
		 204 1812 1 489 1354 1 1354 1177 1 2107 426 1 426 1612 1 1612 2107 1 562 1224 1 1224 1570 1
		 749 981 1 981 427 1 427 749 1 870 983 1 983 742 1 1845 428 1 428 1236 1 1236 1845 1
		 1238 1922 1 1922 1582 1 778 2120 1 2120 429 1 429 778 1 778 1106 1 957 778 1 81 591 1
		 591 1121 1 713 1327 1 1327 2058 1 2058 713 1 312 709 1 709 304 1 1218 931 1 931 709 1
		 709 1218 1 1892 432 1 432 2188 1 2188 1892 1 558 1157 1 1157 597 1 326 1351 1 1351 433 1
		 433 326 1 755 433 1 433 980 1 434 106 1 106 1145 1 1145 434 1 434 1100 1 471 2098 1
		 2098 2015 1 1491 1967 1 1967 1173 1 1173 1491 1 436 1870 1 721 436 1 1134 136 1 310 1134 1
		 2224 437 1 437 27 1 27 2224 1 27 705 1 473 27 1 438 1111 1 1111 2324 1 2324 438 1
		 219 7 1 7 1441 1 1441 219 1 2002 777 1 1183 2002 1 286 440 1 440 617 1 1200 443 1
		 443 678 1 678 1200 1 5 933 1 933 694 1 1807 606 1 606 5 1 442 1719 1 1719 1153 1
		 1200 1839 1 1839 443 1 442 1393 1 1393 1719 1 19 1606 1 1606 442 1 444 1009 1 1009 26 1;
	setAttr ".ed[2324:2489]" 26 444 1 1009 621 1 1073 445 1 445 936 1 1073 1185 1
		 1185 1307 1 1307 1073 1 224 1820 1 1820 1808 1 1808 224 1 573 2343 1 2343 1343 1
		 1343 573 1 447 841 1 841 1168 1 1168 447 1 1506 1030 1 1030 841 1 841 1506 1 1007 1485 1
		 1485 573 1 573 1007 1 1863 1477 1 1477 1180 1 1081 447 1 447 89 1 1081 841 1 1261 1090 1
		 1090 707 1 1394 1031 1 1031 1396 1 1396 1394 1 36 633 1 633 1299 1 1299 36 1 453 36 1
		 36 1739 1 1739 453 1 327 1403 1 1403 469 1 469 327 1 2070 1090 1 1090 2243 1 2243 2070 1
		 453 633 1 451 970 1 970 1069 1 1414 993 1 993 1295 1 1295 1414 1 993 282 1 282 43 1
		 43 993 1 2244 67 1 806 2244 1 1158 303 1 303 35 1 35 1158 1 1077 1071 1 1077 625 1
		 625 1071 1 457 1931 1 1931 95 1 1074 734 1 734 457 1 215 458 1 215 409 1 409 458 1
		 459 1290 1 1290 591 1 591 459 1 461 1664 1 1664 1987 1 1987 461 1 2325 1815 1 1815 92 1
		 92 2325 1 1418 1551 1 1551 270 1 1667 1017 1 1017 2241 1 2241 1667 1 1327 1015 1
		 1015 2058 1 1564 2314 1 2314 2156 1 2156 1564 1 1987 1564 1 1564 461 1 1064 775 1
		 418 1064 1 888 418 1 1019 1700 1 1700 464 1 464 1019 1 1594 528 1 1002 1359 1 1359 1079 1
		 1079 1002 1 916 838 1 838 650 1 650 916 1 466 744 1 744 942 1 942 466 1 295 1619 1
		 1619 153 1 1711 1361 1 1361 992 1 992 1711 1 648 832 1 832 1013 1 1013 648 1 269 1156 1
		 2140 2230 1 2230 910 1 910 2140 1 609 1781 1 1781 2301 1 2301 609 1 1473 1031 1 1031 1709 1
		 1709 1473 1 1585 2216 1 2216 258 1 727 2216 1 2216 1448 1 1448 727 1 168 435 1 435 935 1
		 935 168 1 1409 558 1 558 537 1 2255 1140 1 1140 1527 1 1527 2255 1 728 1749 1 1749 532 1
		 205 473 1 765 205 1 938 879 1 879 2292 1 2292 938 1 1600 861 1 861 223 1 223 1600 1
		 384 223 1 223 1198 1 1625 375 1 375 475 1 475 1625 1 1069 1067 1 1067 857 1 200 954 1
		 954 476 1 476 200 1 25 1479 1 1479 839 1 839 25 1 710 891 1 891 477 1 477 710 1 1565 1769 1
		 1769 2284 1 1678 109 1 109 1258 1;
	setAttr ".ed[2490:2655]" 1258 1678 1 1457 1463 1 1463 2317 1 622 231 1 231 479 1
		 479 622 1 1740 1401 1 1401 481 1 847 1056 1 1056 1057 1 1614 759 1 759 109 1 1401 1252 1
		 1252 481 1 1144 1250 1 117 1147 1 1147 396 1 396 117 1 1771 1300 1 291 1771 1 645 1300 1
		 141 1704 1 1704 2276 1 1609 141 1 141 682 1 655 1374 1 1374 189 1 189 655 1 1374 408 1
		 408 1263 1 1263 1374 1 1784 757 1 757 486 1 486 1784 1 401 1582 1 1922 401 1 1253 487 1
		 1638 240 1 240 1103 1 1103 1638 1 2181 1342 1 1342 1275 1 1275 2181 1 126 1342 1
		 1342 654 1 654 126 1 489 1103 1 1103 425 1 425 489 1 489 1638 1 153 490 1 2145 490 1
		 153 2145 1 491 112 1 2346 491 1 1570 1584 1 1584 280 1 1891 608 1 216 1891 1 2336 216 1
		 216 2243 1 2279 2105 1 115 2279 1 1727 115 1 115 1229 1 2189 1549 1 1549 2312 1 2312 2189 1
		 774 2023 1 2023 955 1 955 774 1 883 1824 1 1824 18 1 1211 799 1 1625 496 1 496 375 1
		 496 951 1 951 375 1 47 958 1 958 1119 1 1119 47 1 479 958 1 958 622 1 1050 83 1 83 1246 1
		 83 1537 1 1537 1301 1 850 826 1 826 1570 1 1570 850 1 587 2252 1 2252 1337 1 1337 587 1
		 1545 500 1 1052 261 1 84 1052 1 1232 1339 1 1339 997 1 1309 1604 1 1604 23 1 23 1309 1
		 1736 1350 1 1350 2162 1 2162 1736 1 1706 400 1 400 63 1 63 1706 1 638 503 1 503 1012 1
		 503 772 1 772 1012 1 504 106 1 504 1145 1 121 1440 1 1440 1874 1 1874 121 1 402 1844 1
		 1844 1482 1 1482 402 1 1504 1185 1 1073 1504 1 590 201 1 201 1885 1 1885 590 1 1189 999 1
		 999 90 1 90 1189 1 1189 86 1 1915 1189 1 1686 508 1 508 788 1 1313 1627 1 1627 508 1
		 472 963 1 963 509 1 509 472 1 963 695 1 695 509 1 1725 1941 1 1475 1725 1 1646 776 1
		 1711 511 1 765 884 1 498 277 1 277 2341 1 2341 498 1 1593 2035 1 2035 2041 1 2041 1593 1
		 760 1865 1 1865 1352 1 1741 1241 1 1241 101 1 2067 514 1 514 2223 1 2223 2067 1 1108 1763 1
		 515 233 1 1626 515 1 326 1408 1 1408 1351 1 2099 1163 1 1163 773 1 773 2099 1 103 2099 1
		 2099 1110 1;
	setAttr ".ed[2656:2821]" 1110 103 1 517 1079 1 883 752 1 1088 1076 1 1076 1623 1
		 1078 69 1 1672 120 1 120 519 1 519 1672 1 2285 1445 1 1445 1589 1 520 807 1 807 809 1
		 2222 1055 1 1422 2222 1 521 381 1 381 1693 1 1693 521 1 768 642 1 642 875 1 875 768 1
		 522 311 1 52 522 1 706 1485 1 523 1454 1 230 523 1 1439 1155 1 1155 230 1 138 174 1
		 174 524 1 524 138 1 1530 1431 1 1431 524 1 1476 525 1 525 94 1 94 1592 1 1592 1417 1
		 1065 2157 1 2157 129 1 129 1065 1 1869 2272 1 2272 345 1 1899 0 1 0 554 1 554 1899 1
		 1319 873 1 873 0 1 0 1319 1 2228 530 1 533 2228 1 1010 1701 1 1701 226 1 226 1010 1
		 1139 1837 1 1837 1245 1 1245 1139 1 1059 31 1 1611 1577 1 1577 1078 1 1078 1611 1
		 1611 644 1 644 1577 1 531 929 1 929 619 1 619 1385 1 1385 929 1 1742 1468 1 1468 1556 1
		 1556 1742 1 2024 116 1 1583 2024 1 160 912 1 912 592 1 2228 1022 1 1022 1113 1 1113 2228 1
		 329 1495 1 1495 534 1 534 1013 1 486 1650 1 1650 535 1 535 486 1 535 178 1 42 536 1
		 331 42 1 1349 2164 1 1024 1349 1 13 537 1 652 1843 1 1843 1231 1 536 1979 1 1979 1977 1
		 1979 1023 1 1023 343 1 343 1979 1 1041 974 1 974 328 1 1765 328 1 974 1765 1 70 2260 1
		 2260 605 1 477 2262 1 2262 1657 1 1657 477 1 1298 828 1 828 541 1 541 1298 1 541 1164 1
		 1164 1840 1 916 542 1 542 1486 1 1486 440 1 1099 991 1 991 543 1 543 1099 1 1014 1687 1
		 1739 544 1 888 1064 1 2254 1599 1 1599 1597 1 1597 2254 1 2256 1597 1 45 2256 1 1483 1876 1
		 1876 2221 1 151 733 1 733 1039 1 1039 151 1 1018 419 1 419 547 1 547 1018 1 414 1436 1
		 1436 2313 1 548 993 1 1414 548 1 1639 1414 1 351 1639 1 549 677 1 677 1287 1 596 484 1
		 484 48 1 48 596 1 550 282 1 588 1370 1 1370 945 1 555 551 1 551 1392 1 1392 555 1
		 1204 787 1 787 551 1 552 315 1 315 96 1 315 1573 1 1328 315 1 1986 1484 1 582 1986 1
		 1984 1159 1 1159 1805 1 1805 1984 1 1875 2017 1 2017 2025 1 2025 1875 1 2121 1221 1
		 1221 391 1 391 2121 1 1392 1206 1;
	setAttr ".ed[2822:2987]" 1206 555 1 1355 1512 1 1512 1864 1 1864 1355 1 1221 1487 1
		 1487 2018 1 2018 1221 1 1221 554 1 0 1221 1 245 1046 1 1046 557 1 1433 362 1 435 1407 1
		 1407 935 1 559 245 1 845 559 1 245 1618 1 1272 560 1 560 32 1 32 1272 1 1522 586 1
		 586 1451 1 1451 1522 1 561 1677 1 981 983 1 983 427 1 280 1612 1 1612 562 1 426 562 1
		 835 953 1 953 563 1 953 750 1 750 2037 1 2037 953 1 364 564 1 564 302 1 1091 302 1
		 162 565 1 565 404 1 162 93 1 325 1390 1 1390 1733 1 1733 325 1 1539 868 1 868 1733 1
		 1733 1539 1 567 162 1 897 567 1 1011 568 1 568 1406 1 2191 1553 1 1553 1306 1 2027 1107 1
		 569 2027 1 1936 1038 1 383 1369 1 1369 196 1 196 383 1 868 695 1 695 383 1 709 431 1
		 431 304 1 1520 1367 1 431 1520 1 1296 572 1 2094 259 1 573 1820 1 1820 2343 1 1485 448 1
		 448 573 1 1114 666 1 666 1878 1 1878 1114 1 84 1116 1 1116 1052 1 482 1375 1 1375 184 1
		 1601 1284 1 1284 594 1 594 1601 1 1685 576 1 415 990 1 990 988 1 575 256 1 577 575 1
		 1358 575 1 575 1601 1 1601 1358 1 578 143 1 1580 61 1 1216 1580 1 579 37 1 206 1579 1
		 1579 1326 1 207 501 1 501 580 1 1604 501 1 501 1234 1 1234 1604 1 1954 886 1 886 1395 1
		 1395 1954 1 886 1312 1 1312 1395 1 3 2135 1 3 1271 1 1271 2172 1 2172 3 1 1356 190 1
		 1447 1272 1 824 2165 1 854 824 1 1713 1391 1 1391 780 1 789 585 1 585 425 1 425 789 1
		 489 2142 1 2142 1354 1 586 1449 1 180 1325 1 587 373 1 1337 373 1 588 1225 1 1225 1370 1
		 1225 1663 1 643 1225 1 1900 1173 1 1173 846 1 846 1900 1 208 703 1 703 1830 1 1830 208 1
		 1260 112 1 1696 1817 1 1817 2061 1 2061 1696 1 1323 430 1 430 591 1 591 1323 1 89 790 1
		 790 430 1 912 72 1 72 592 1 72 543 1 543 592 1 593 170 1 170 849 1 849 1032 1 184 594 1
		 1375 1358 1 1358 184 1 1066 2306 1 2306 77 1 77 1912 1 1912 384 1 794 1105 1 1105 596 1
		 596 794 1 1791 1746 1 1746 806 1 597 432 1 1892 597 1 1892 13 1 304 598 1 598 1442 1;
	setAttr ".ed[2988:3153]" 1630 1444 1 769 1566 1 1566 726 1 769 975 1 975 1566 1
		 1757 1242 1 391 1757 1 1777 1814 1 1814 391 1 391 1777 1 1744 1385 1 1385 1062 1
		 1062 1744 1 816 1054 1 1054 84 1 2240 174 1 174 882 1 882 2240 1 363 603 1 603 1277 1
		 1615 603 1 604 44 1 2221 604 1 1654 1469 1 1469 1510 1 605 257 1 1660 360 1 257 1660 1
		 1747 606 1 606 868 1 868 1747 1 1747 5 1 2126 607 1 607 545 1 545 2256 1 2256 1040 1
		 608 1998 1 411 1379 1 1379 110 1 1459 1297 1 1297 1473 1 1473 1459 1 1473 2047 1
		 2047 1459 1 610 1547 1 1547 901 1 119 1287 1 677 119 1 2168 8 1 8 611 1 611 2168 1
		 611 1016 1 1016 1063 1 1063 611 1 75 398 1 1280 75 1 75 656 1 656 552 1 552 75 1
		 1888 892 1 892 2257 1 2257 1888 1 892 1893 1 1893 1318 1 1318 892 1 731 614 1 614 305 1
		 1671 949 1 949 1898 1 1898 1671 1 1516 284 1 284 615 1 1730 284 1 1496 1730 1 2049 965 1
		 965 120 1 1486 617 1 1622 172 1 172 674 1 674 1622 1 618 1495 1 1629 651 1 651 46 1
		 46 1629 1 531 619 1 1366 620 1 620 159 1 620 880 1 444 621 1 47 622 1 557 810 1 810 1465 1
		 6 623 1 624 339 1 339 1833 1 1833 624 1 1286 1754 1 1754 176 1 176 1286 1 1804 1077 1
		 1077 793 1 793 1804 1 443 626 1 1608 1627 1 1188 1608 1 491 1282 1 1282 627 1 791 962 1
		 962 176 1 176 791 1 998 917 1 917 1177 1 1177 998 1 274 1177 1 1354 274 1 629 2195 1
		 2195 1033 1 1033 629 1 357 2195 1 505 2250 1 2250 543 1 1482 505 1 631 122 1 2064 631 1
		 631 2026 1 2131 631 1 934 1704 1 1704 976 1 976 934 1 1897 1751 1 1751 1753 1 1753 1897 1
		 1632 1634 1 633 1632 1 451 633 1 633 970 1 874 2028 1 232 874 1 1481 874 1 232 1481 1
		 1668 635 1 635 15 1 15 2125 1 354 842 1 636 354 1 914 908 1 908 1142 1 1642 639 1
		 1796 1642 1 255 1642 1 1642 301 1 301 255 1 638 352 1 1142 352 1 255 639 1 1345 961 1
		 1525 1345 1 640 296 1 296 747 1 961 1673 1 1673 1890 1 1890 961 1 1320 849 1 641 1320 1
		 407 1653 1 1653 782 1;
	setAttr ".ed[3154:3319]" 912 1174 1 1174 158 1 158 1693 1 21 643 1 643 406 1
		 644 1799 1 1799 1577 1 185 1799 1 1799 1594 1 455 645 1 645 67 1 67 455 1 67 1834 1
		 2307 67 1 1669 1543 1 646 1669 1 1402 646 1 1349 1402 1 1911 647 1 647 1836 1 1836 1911 1
		 1217 88 1 88 649 1 649 1217 1 104 648 1 467 648 1 104 467 1 293 647 1 647 649 1 649 293 1
		 649 218 1 650 39 1 650 465 1 465 39 1 651 123 1 857 1442 1 1399 652 1 652 249 1 2024 1782 1
		 1782 116 1 149 1806 1 1806 653 1 653 149 1 483 149 1 49 1462 1 1462 890 1 2285 890 1
		 890 957 1 957 2285 1 896 1446 1 1446 62 1 133 896 1 896 524 1 524 133 1 1280 656 1
		 612 672 1 949 612 1 481 657 1 1252 657 1 658 228 1 494 848 1 848 1549 1 1549 494 1
		 659 125 1 125 783 1 783 659 1 860 923 1 923 209 1 1689 408 1 408 199 1 1689 1263 1
		 2051 1304 1 2337 1304 1 1304 1868 1 1868 2337 1 1426 662 1 662 889 1 998 889 1 889 917 1
		 663 281 1 1264 1066 1 863 1264 1 1797 118 1 118 14 1 14 1797 1 1491 208 1 208 2212 1
		 2212 1491 1 1620 665 1 665 1679 1 665 1275 1 1275 2020 1 2020 665 1 1586 1235 1 1235 1411 1
		 1235 669 1 1288 1235 1 667 1184 1 1184 1247 1 1532 668 1 413 1532 1 1532 2080 1 356 513 1
		 513 1741 1 1741 356 1 513 1867 1 1867 1741 1 670 523 1 342 670 1 342 238 1 1362 1269 1
		 1825 1362 1 1362 55 1 672 1587 1 1587 206 1 1585 1448 1 673 1123 1 1123 628 1 1181 487 1
		 487 673 1 132 674 1 945 1514 1 1514 847 1 1114 574 1 574 2267 1 2267 1114 1 1702 1114 1
		 2267 1702 1 1715 1958 1 1958 294 1 294 2048 1 2048 1775 1 1434 1440 1 1434 549 1
		 549 794 1 794 1434 1 440 678 1 1246 440 1 440 1200 1 1189 679 1 679 2347 1 2347 1189 1
		 679 70 1 70 2347 1 930 1752 1 1752 1948 1 2174 1674 1 424 2174 1 273 681 1 525 273 1
		 378 681 1 1014 991 1 991 24 1 24 1014 1 991 141 1 1133 991 1 150 683 1 683 389 1
		 150 1398 1 1398 683 1 191 684 1 684 145 1 671 145 1 684 671 1 769 1757 1 1757 975 1;
	setAttr ".ed[3320:3485]" 969 1212 1 1212 1120 1 1988 346 1 919 1988 1 2086 1808 1
		 1808 1988 1 1988 2086 1 1993 687 1 687 2161 1 2161 1993 1 115 741 1 741 2279 1 940 688 1
		 688 137 1 734 732 1 732 457 1 361 1727 1 689 361 1 875 1274 1 34 1274 1 1274 1859 1
		 1618 691 1 691 182 1 1181 691 1 692 781 1 781 2206 1 2206 692 1 1080 2089 1 609 1080 1
		 693 2140 1 2140 1832 1 234 468 1 468 693 1 777 694 1 694 264 1 1187 1338 1 1338 736 1
		 2295 2184 1 2184 695 1 695 2295 1 695 1369 1 2168 2040 1 2040 8 1 7 1945 1 1945 1441 1
		 2316 697 1 1027 1572 1 1572 739 1 1550 698 1 698 2264 1 2264 1550 1 1268 698 1 1550 1268 1
		 589 1572 1 1572 1574 1 1574 589 1 1027 12 1 12 1572 1 201 700 1 936 201 1 590 700 1
		 589 701 1 699 589 1 1314 589 1 1574 1314 1 702 1970 1 1970 755 1 2185 1681 1 1681 1006 1
		 1006 2185 1 208 906 1 906 703 1 589 703 1 703 701 1 704 1831 1 1831 702 1 702 704 1
		 702 1617 1 1617 704 1 437 705 1 1555 1525 1 706 311 1 311 1485 1 1112 311 1 1394 707 1
		 707 1031 1 1770 80 1 707 1770 1 1475 708 1 708 1725 1 142 865 1 865 335 1 1520 571 1
		 571 2196 1 2196 1518 1 38 710 1 2034 996 1 996 38 1 1467 711 1 711 227 1 227 1467 1
		 874 1538 1 1538 1680 1 1680 874 1 1908 395 1 395 712 1 1586 1233 1 1233 1235 1 1661 713 1
		 713 924 1 924 1661 1 163 1175 1 1175 165 1 165 163 1 714 93 1 1038 714 1 714 1059 1
		 157 1220 1 1224 1220 1 1419 1698 1 1698 370 1 1387 919 1 919 1076 1 1076 1387 1 717 958 1
		 479 717 1 1740 1718 1 1718 1401 1 718 1688 1 1688 1410 1 218 1377 1 1377 1937 1 1937 218 1
		 719 1740 1 735 719 1 719 601 1 601 1740 1 720 78 1 2115 2293 1 2293 1905 1 721 136 1
		 136 436 1 136 1863 1 722 262 1 1519 302 1 1091 1519 1 1912 2122 1 2122 384 1 778 1383 1
		 1383 2120 1 272 724 1 724 722 1 1519 724 1 1068 1172 1 209 1068 1 923 1068 1 1749 472 1
		 472 1527 1 1527 1749 1 9 937 1 727 1873 1 729 2321 1 2321 1280 1 472 728 1 729 1873 1
		 1873 2321 1;
	setAttr ".ed[3486:3651]" 252 1882 1 2286 730 1 730 1963 1 1963 2286 1 1391 730 1
		 730 239 1 83 731 1 731 1246 1 635 732 1 732 688 1 734 688 1 2219 733 1 733 546 1
		 546 2219 1 546 1641 1 1641 177 1 1074 137 1 137 734 1 735 56 1 735 372 1 1760 1016 1
		 1016 2296 1 2296 1760 1 1058 943 1 943 1205 1 737 114 1 114 2217 1 2217 737 1 737 1466 1
		 1466 114 1 1182 1045 1 1045 364 1 783 364 1 1045 783 1 739 1556 1 1468 739 1 1468 344 1
		 740 268 1 268 1341 1 268 742 1 742 561 1 687 766 1 766 741 1 741 687 1 741 361 1
		 742 740 1 20 742 1 1845 743 1 1908 167 1 466 295 1 295 744 1 744 1124 1 1371 924 1
		 924 745 1 745 1564 1 1987 745 1 1610 746 1 746 108 1 2029 1724 1 1724 746 1 746 2029 1
		 747 66 1 66 1896 1 1896 747 1 97 748 1 748 475 1 475 97 1 1067 1625 1 475 1067 1
		 1178 1157 1 179 1178 1 122 1178 1 750 556 1 556 2037 1 1221 1777 1 26 751 1 751 1384 1
		 1384 2081 1 87 752 1 752 517 1 752 1079 1 1323 1320 1 1320 753 1 753 1323 1 1323 1389 1
		 329 1896 1 754 329 1 329 1738 1 1738 312 1 326 755 1 756 121 1 121 1952 1 1952 756 1
		 757 210 1 210 1000 1 758 0 1 0 1787 1 1787 758 1 2029 1913 1 1913 1724 1 1614 1056 1
		 1056 759 1 480 155 1 155 759 1 759 480 1 760 1867 1 1867 1865 1 318 2173 1 2173 760 1
		 761 555 1 1206 761 1 1588 1357 1 1357 229 1 762 2317 1 29 2162 1 763 381 1 871 381 1
		 57 764 1 764 148 1 1047 148 1 148 1798 1 1711 765 1 765 511 1 765 1557 1 1995 766 1
		 687 1995 1 855 766 1 766 493 1 1691 767 1 1889 767 1 767 336 1 768 1815 1 1815 2150 1
		 2150 768 1 599 769 1 2176 599 1 967 769 1 599 967 1 200 839 1 1479 200 1 2183 331 1
		 331 2280 1 2280 2183 1 771 238 1 1686 1621 1 82 772 1 1360 82 1 1975 1360 1 1240 368 1
		 368 773 1 2273 774 1 774 1497 1 1497 2273 1 774 450 1 450 1497 1 775 35 1 35 610 1
		 775 1158 1 1981 776 1 1646 1981 1 1169 776 1 1981 1169 1 777 7 1 777 1945 1 778 183 1
		 183 1170 1;
	setAttr ".ed[3652:3817]" 779 402 1 402 871 1 780 347 1 347 676 1 676 780 1 347 1082 1
		 1082 1084 1 216 781 1 1624 216 1 216 1464 1 449 782 1 1081 1506 1 783 564 1 1730 784 1
		 784 140 1 140 1730 1 1496 784 1 785 107 1 661 107 1 786 13 1 95 786 1 786 846 1 846 13 1
		 787 733 1 151 787 1 1289 1410 1 1688 1289 1 2118 19 1 19 1894 1 1894 2118 1 1627 2118 1
		 2118 508 1 1976 789 1 425 1976 1 1860 1978 1 1978 1722 1 1722 1860 1 591 1717 1 1717 1662 1
		 1662 591 1 430 1717 1 1743 1754 1 1754 1968 1 1968 1743 1 1286 2158 1 2158 1754 1
		 792 315 1 1328 792 1 1077 2109 1 2109 793 1 1754 1635 1 1635 1968 1 48 794 1 630 1440 1
		 1440 1880 1 797 188 1 188 1366 1 1366 797 1 188 902 1 902 1366 1 400 796 1 1968 797 1
		 797 1743 1 382 797 1 1366 382 1 406 68 1 68 798 1 1230 68 1 1211 495 1 495 799 1
		 1028 799 1 495 1028 1 396 800 1 800 117 1 1554 800 1 801 799 1 1028 801 1 801 2218 1
		 2218 260 1 260 801 1 317 802 1 802 1292 1 1292 317 1 1715 241 1 241 2030 1 2030 1715 1
		 1857 803 1 803 1989 1 2136 1943 1 1943 1796 1 1166 804 1 804 221 1 221 1378 1 807 1720 1
		 1720 805 1 805 807 1 2170 14 1 1746 1871 1 1871 806 1 1871 2244 1 95 807 1 807 786 1
		 95 1720 1 808 982 1 982 71 1 71 808 1 2332 71 1 71 1388 1 805 809 1 12 809 1 809 2170 1
		 622 1465 1 810 622 1 810 231 1 1114 811 1 811 666 1 1419 1288 1 1288 1698 1 89 812 1
		 812 790 1 2003 1378 1 221 2003 1 1850 813 1 813 1776 1 1776 1850 1 1780 813 1 813 2101 1
		 2101 1780 1 814 256 1 575 814 1 583 256 1 256 1511 1 88 291 1 291 815 1 815 2320 1
		 251 815 1 313 601 1 601 1425 1 1062 1783 1 1783 1423 1 1423 1062 1 817 409 1 215 817 1
		 817 1560 1 818 1474 1 1474 1501 1 1266 281 1 663 1266 1 1266 99 1 602 2252 1 2252 45 1
		 1040 2252 1 1331 823 1 823 821 1 821 1331 1 493 1331 1 1331 1257 1 822 820 1 820 1171 1
		 820 2252 1 2252 882 1 882 820 1 576 265 1 265 823 1 265 821 1 1766 468 1;
	setAttr ".ed[3818:3983]" 234 1766 1 1391 234 1 207 984 1 984 501 1 1531 207 1
		 207 1285 1 491 280 1 1584 491 1 1584 1282 1 466 1619 1 2081 2139 1 2139 266 1 266 2081 1
		 237 828 1 828 301 1 1636 828 1 935 831 1 831 168 1 2062 2248 1 2248 616 1 109 830 1
		 109 1521 1 1090 829 1 829 2246 1 2248 829 1 829 965 1 965 2248 1 467 832 1 832 1471 1
		 1471 578 1 1534 1634 1 1634 833 1 833 1534 1 1630 598 1 598 1444 1 834 229 1 229 1872 1
		 835 196 1 196 2215 1 140 1153 1 1153 836 1 836 140 1 1546 1926 1 1926 2102 1 2102 1546 1
		 140 1745 1 1745 1728 1 1728 140 1 836 2033 1 2033 140 1 838 465 1 1470 838 1 37 1470 1
		 476 839 1 1603 476 1 2005 492 1 492 840 1 840 2005 1 378 2004 1 841 25 1 839 841 1
		 350 842 1 1511 842 1 842 1682 1 645 843 1 843 67 1 1217 1911 1 1911 645 1 844 203 1
		 1160 1857 1 1857 1943 1 1943 1160 1 845 1240 1 958 1881 1 1881 1119 1 846 537 1 132 847 1
		 847 674 1 480 847 1 228 848 1 848 471 1 228 1549 1 922 593 1 922 170 1 850 2200 1
		 708 2008 1 2008 2149 1 2149 708 1 624 1006 1 1006 1004 1 1833 1006 1 852 353 1 353 1581 1
		 353 1243 1 853 186 1 186 415 1 186 855 1 319 854 1 854 2249 1 2249 319 1 1095 1093 1
		 1093 319 1 853 855 1 2105 2107 1 2107 16 1 50 856 1 856 293 1 1644 2307 1 2307 2305 1
		 123 857 1 857 748 1 651 857 1 1435 1209 1 1209 858 1 858 1435 1 2340 1317 1 859 2340 1
		 1380 859 1 859 1590 1 125 860 1 125 923 1 1502 861 1 1049 1502 1 1048 1386 1 1386 474 1
		 859 862 1 862 17 1 17 2161 1 1502 1198 1 1198 861 1 206 864 1 1587 864 1 865 708 1
		 1475 865 1 865 2008 1 866 1461 1 1461 662 1 272 866 1 2251 401 1 1784 946 1 868 913 1
		 1161 868 1 1755 868 1 869 1029 1 1029 1108 1 869 245 1 245 1029 1 870 427 1 1254 427 1
		 98 871 1 2308 374 1 872 2308 1 2306 872 1 872 77 1 873 1787 1 918 376 1 376 873 1
		 873 918 1 1996 1538 1 874 1996 1 1481 1996 1 875 1859 1 211 1019 1 483 876 1 1300 1302 1
		 1302 253 1;
	setAttr ".ed[3984:4149]" 877 1800 1 1800 1213 1 1767 1800 1 877 1767 1 469 878 1
		 878 327 1 2047 1781 1 1781 1459 1 879 1829 1 1829 1767 1 1767 879 1 1767 2292 1 620 11 1
		 11 880 1 1190 1035 1 881 58 1 1197 887 1 887 881 1 881 1197 1 602 882 1 324 882 1
		 222 883 1 883 1079 1 884 213 1 1711 884 1 1758 885 1 885 218 1 885 1377 1 1245 1827 1
		 1827 581 1 581 1245 1 1827 951 1 887 1460 1 58 887 1 544 1064 1 888 544 1 888 852 1
		 889 1559 1 74 889 1 74 33 1 890 654 1 944 891 1 2282 1769 1 1769 193 1 1135 613 1
		 613 1895 1 1895 1135 1 921 1895 1 392 893 1 1053 893 1 52 894 1 346 894 1 2323 1551 1
		 1551 895 1 895 2323 1 897 899 1 896 655 1 897 460 1 460 899 1 1346 460 1 898 61 1
		 898 1555 1 895 1932 1 1932 2323 1 895 1416 1 415 900 1 1547 2263 1 2263 1429 1 1429 1547 1
		 2100 404 1 902 280 1 491 902 1 1429 903 1 1427 1429 1 2263 903 1 1851 504 1 504 904 1
		 904 1851 1 2176 2031 1 905 404 1 2100 905 1 905 1381 1 906 701 1 701 1762 1 359 1939 1
		 1939 907 1 2192 1368 1 1774 1699 1 1699 908 1 1699 1142 1 1651 909 1 909 1649 1 1649 1651 1
		 1481 413 1 413 1996 1 2230 219 1 219 910 1 2237 1089 1 1089 1087 1 911 1408 1 233 1695 1
		 533 1174 1 1174 1022 1 1022 533 1 242 1755 1 1755 1887 1 1904 1755 1 217 914 1 914 1531 1
		 914 1707 1 277 2041 1 2041 2298 1 2298 277 1 1732 1819 1 1819 1313 1 1486 650 1 172 1486 1
		 1622 1486 1 662 917 1 918 297 1 2239 297 1 716 919 1 1387 716 1 716 1741 1 920 1643 1
		 308 1972 1 1972 2054 1 1678 921 1 478 1895 1 921 478 1 922 849 1 922 127 1 725 923 1
		 923 1455 1 659 923 1 1499 924 1 713 1499 1 462 2314 1 1564 462 1 319 1822 1 1822 925 1
		 317 584 1 1974 317 1 926 2168 1 2168 1498 1 1945 439 1 439 1441 1 1240 1119 1 1119 1149 1
		 1149 1240 1 1149 1778 1 246 1149 1 397 1569 1 1569 1086 1 1324 397 1 743 1324 1 929 298 1
		 298 1744 1 930 169 1 1464 930 1 349 169 1 931 680 1 680 709 1 424 1248 1 1248 2174 1
		 1165 1596 1;
	setAttr ".ed[4150:4315]" 1596 410 1 410 1330 1 933 566 1 566 694 1 1390 1539 1
		 976 278 1 278 934 1 2274 1722 1 1978 2274 1 1967 1409 1 848 1567 1 1567 471 1 2055 936 1
		 1016 1268 1 1268 1548 1 2001 1527 1 1527 937 1 937 2001 1 1566 937 1 937 726 1 938 139 1
		 1151 939 1 939 1382 1 1336 195 1 195 939 1 358 940 1 156 941 1 1402 1669 1 526 942 1
		 129 942 1 1734 1338 1 943 1734 1 2296 943 1 943 1760 1 944 193 1 193 891 1 945 282 1
		 550 945 1 945 1516 1 946 2251 1 1784 867 1 867 946 1 1278 947 1 30 1278 1 947 814 1
		 814 1375 1 133 1166 1 948 133 1 133 1446 1 656 949 1 656 612 1 1001 1735 1 332 1001 1
		 1001 1613 1 1613 1283 1 1283 1001 1 951 309 1 1827 1712 1 1712 951 1 1721 952 1 952 146 1
		 146 1615 1 1400 953 1 953 355 1 954 538 1 954 343 1 955 1891 1 216 955 1 492 955 1
		 933 956 1 956 566 1 956 1779 1 957 124 1 1170 957 1 1462 957 1 958 497 1 717 497 1
		 959 1022 1 1022 160 1 160 959 1 1637 160 1 960 473 1 473 1802 1 1802 960 1 961 255 1
		 1345 255 1 962 627 1 1282 962 1 627 968 1 968 1260 1 963 2266 1 2266 1271 1 1271 963 1
		 963 2295 1 964 1376 1 1376 1640 1 1640 964 1 962 968 1 965 616 1 965 359 1 966 964 1
		 964 1190 1 964 1714 1 1714 1705 1 1705 964 1 600 1956 1 1956 1196 1 1196 600 1 1196 1400 1
		 1903 964 1 966 1903 1 700 1903 1 1956 1212 1 969 1956 1 685 1729 1 453 970 1 1581 970 1
		 1920 971 1 971 969 1 969 1920 1 1703 1196 1 1196 1960 1 1960 1703 1 977 2213 1 2213 1018 1
		 1018 977 1 539 1765 1 974 539 1 973 1703 1 1960 973 1 969 685 1 685 1920 1 972 974 1
		 972 2211 1 2211 974 1 685 975 1 975 973 1 973 685 1 198 975 1 1255 632 1 278 1255 1
		 632 1605 1 2209 2213 1 977 2209 1 1684 2289 1 2289 2209 1 2209 1684 1 978 2289 1
		 1684 978 1 980 978 1 978 702 1 1255 979 1 979 632 1 1255 1751 1 1751 979 1 433 220 1
		 220 980 1 980 2045 1 2045 978 1 1281 981 1 561 1675 1 1675 1677 1 1343 808 1 105 1343 1
		 105 573 1 561 983 1;
	setAttr ".ed[4316:4481]" 983 1675 1 1339 984 1 984 825 1 1262 333 1 825 1262 1
		 360 985 1 985 1665 1 1512 985 1 985 1864 1 669 986 1 986 356 1 356 669 1 356 987 1
		 987 513 1 986 987 1 1877 986 1 986 1523 1 988 1364 1 1683 576 1 1685 1683 1 1958 2048 1
		 1840 676 1 576 990 1 1683 990 1 2163 682 1 682 991 1 991 2163 1 992 467 1 104 992 1
		 993 454 1 994 60 1 1812 994 1 994 254 1 254 60 1 2108 324 1 1452 2108 1 1599 1847 1
		 1847 1597 1 996 710 1 997 458 1 998 274 1 1862 998 1 999 1758 1 263 1665 1 985 263 1
		 757 1000 1 1001 950 1 1938 1955 1 1756 1938 1 39 1002 1 465 1002 1 1003 1333 1 34 1003 1
		 336 1003 1 1003 1884 1 225 1004 1 1004 1438 1 1436 1438 1 1005 34 1 1764 1005 1 34 1884 1
		 1006 851 1 1007 446 1 446 1884 1 1884 1007 1 1647 1477 1 1477 721 1 1154 1008 1 2286 239 1
		 30 1009 1 30 26 1 1227 1010 1 1010 1078 1 1078 1227 1 813 1078 1 1078 2146 1 111 1011 1
		 1012 333 1 772 333 1 1495 1629 1 46 1495 1 648 1495 1 543 1014 1 1327 459 1 459 1015 1
		 462 1015 1 1015 2314 1 8 1016 1 1794 1016 1 1717 1017 1 1017 1662 1 459 2314 1 1018 197 1
		 197 977 1 547 197 1 875 1838 1 1019 875 1 211 875 1 1020 308 1 1437 1020 1 308 1508 1
		 1508 1972 1 1959 1925 1 1925 1971 1 1971 1959 1 332 1925 1 1925 1001 1 1022 912 1
		 536 1023 1 536 1349 1 1024 536 1 1023 1024 1 772 1025 1 1360 772 1 1026 26 1 26 1384 1
		 697 1027 1 1027 2137 1 697 12 1 258 1028 1 1028 1849 1 1849 258 1 2216 1028 1 1029 559 1
		 1030 1560 1 1560 1562 1 127 1030 1 1030 449 1 1031 1090 1 1090 1709 1 1320 81 1 1032 1320 1
		 2064 1033 1 1033 631 1 2062 168 1 831 2062 1 1351 345 1 345 1034 1 2272 1065 1 1065 345 1
		 1190 2175 1 2175 1035 1 161 1035 1 235 1036 1 1795 235 1 1121 1424 1 1424 235 1 1037 1138 1
		 1138 422 1 33 1483 1 44 33 1 1936 1934 1 1934 1038 1 2257 1316 1 1316 1888 1 1846 181 1
		 422 1846 1 2219 1846 1 1846 733 1 45 1040 1 1041 129 1 129 1540 1 1042 416 1 202 1042 1
		 1916 2274 1 2274 278 1;
	setAttr ".ed[4482:4647]" 278 1916 1 1096 1916 1 1044 423 1 2130 2128 1 2242 2130 1
		 190 738 1 738 1045 1 362 1046 1 377 362 1 362 557 1 1047 1171 1 2088 2179 1 2179 1047 1
		 819 1386 1 1048 819 1 1266 1652 1 1049 394 1 474 1049 1 1942 1554 1 1554 1049 1 498 1050 1
		 1047 1050 1 396 482 1 1051 396 1 1052 500 1 500 261 1 1088 1494 1 1494 1076 1 41 1053 1
		 1054 51 1 675 1054 1 1783 1054 1 1054 1423 1 1055 249 1 249 2137 1 480 1056 1 1614 1057 1
		 1057 187 1 1061 1058 1 1203 1061 1 1760 1063 1 2234 1059 1 1059 1835 1 1835 2234 1
		 886 1835 1 1835 1312 1 1060 1061 1 1061 1789 1 1789 1060 1 1997 2 1 2 2144 1 2144 1997 1
		 1061 2 1 2 1058 1 1060 2 1 1423 1848 1 1848 1062 1 1666 611 1 611 2144 1 2144 1666 1
		 2 1666 1 1856 1186 1 1186 463 1 1186 1421 1 1065 1034 1 663 1066 1 1066 1266 1 1067 748 1
		 1068 725 1 725 180 1 1069 1625 1 154 1069 1 1070 1156 1 269 1070 1 468 2140 1 1071 1961 1
		 1961 342 1 625 1961 1 1254 1072 1 1074 20 1 161 1073 1 1073 2053 1 2053 1504 1 1254 1074 1
		 1074 1072 1 271 2188 1 2188 1074 1 213 1075 1 1122 213 1 1711 213 1 1076 69 1 69 1623 1
		 456 2109 1 1077 456 1 1078 1623 1 813 518 1 518 1078 1 222 1079 1 1716 222 1 222 1148 1
		 1906 469 1 469 2227 1 2227 1906 1 1962 692 1 2206 1962 1 1389 782 1 782 1081 1 782 1506 1
		 780 1082 1 1083 2294 1 2294 2236 1 2236 1083 1 1083 2037 1 1084 323 1 1085 343 1
		 1488 343 1 212 1086 1 1036 212 1 1167 1175 1 1086 1167 1 873 1087 1 927 500 1 500 1088 1
		 500 1494 1 1415 219 1 1441 1415 1 1415 910 1 1090 1456 1 1090 1497 1 450 1090 1 1091 262 1
		 722 1091 1 1091 1430 1 1176 1092 1 1092 292 1 1093 854 1 1192 1094 1 1094 1699 1
		 1699 1192 1 2208 560 1 1095 330 1 2229 330 1 1937 1096 1 1807 1097 1 1887 1100 1
		 1239 322 1 322 1940 1 1940 1239 1 322 399 1 399 1950 1 1950 322 1 2163 1874 1 1874 682 1
		 1874 1952 1 1100 219 1 1887 219 1 1101 582 1 344 1101 1 1466 344 1 1468 1466 1 117 2277 1
		 2277 1102 1 1102 117 1 1102 1026 1 1103 204 1 679 1104 1;
	setAttr ".ed[4648:4813]" 1104 70 1 540 70 1 70 1657 1 1657 540 1 549 1105 1 1746 549 1
		 303 1746 1 429 1106 1 1999 1949 1 1416 1230 1 1107 1416 1 1107 250 1 514 1108 1 514 1763 1
		 1109 1967 1 1491 1109 1 2324 2220 1 2220 438 1 1816 2067 1 60 1816 1 2067 1763 1
		 681 334 1 334 1111 1 2210 2324 1 1111 2210 1 1112 185 1 185 1764 1 1764 211 1 2044 959 1
		 2065 2044 1 2044 1022 1 1702 675 1 675 1114 1 215 1115 1 1115 817 1 1025 1115 1 574 1116 1
		 1116 2267 1 2016 1116 1 1117 379 1 244 1118 1 1965 244 1 244 2106 1 2106 1965 1 845 1119 1
		 2106 1120 1 283 570 1 570 2103 1 2103 283 1 1121 53 1 1290 1121 1 97 1122 1 673 1638 1
		 1638 1123 1 295 1124 1 1600 295 1 1125 2147 1 2147 1251 1 1251 1125 1 2090 1529 1
		 1529 2271 1 2271 2090 1 746 1126 1 746 758 1 686 1127 1 686 919 1 1398 1128 1 1128 411 1
		 1128 2197 1 2197 411 1 1129 287 1 287 1267 1 1267 1129 1 1478 287 1 1129 1478 1 1130 96 1
		 1793 1792 1 1792 1974 1 671 2198 1 2198 1131 1 1131 671 1 2198 1910 1 1910 1131 1
		 1311 96 1 96 1132 1 1132 1793 1 1133 24 1 1786 1134 1 1134 436 1 569 1135 1 1135 2027 1
		 1134 1136 1 1136 436 1 1136 1870 1 1137 318 1 178 1137 1 1650 178 1 1138 33 1 1037 33 1
		 1139 1427 1 1243 1427 1 2255 1851 1 1851 1140 1 904 1140 1 1141 175 1 187 175 1 1142 636 1
		 636 1543 1 1543 1142 1 1699 636 1 1143 387 1 1145 1904 1 1144 657 1 1252 1144 1 1145 1851 1
		 1851 1904 1 1146 496 1 496 154 1 1147 482 1 1148 155 1 1881 1149 1 927 518 1 518 1813 1
		 1813 927 1 1446 1150 1 1150 62 1 1710 1490 1 1490 1488 1 525 1592 1 1480 2160 1 2160 267 1
		 267 1480 1 1279 267 1 2160 1279 1 784 1153 1 1496 1153 1 239 1154 1 2286 1154 1 1155 523 1
		 468 2138 1 2138 2140 1 1093 2138 1 432 1157 1 2244 303 1 1158 2244 1 455 1858 1 1159 2266 1
		 1823 1159 1 1984 1823 1 1160 803 1 2224 1818 1 1161 695 1 49 1162 1 1162 1462 1 1542 10 1
		 1540 1542 1 103 1163 1 2022 2223 1 237 1164 1 1164 828 1 76 1329 1 1165 76 1 1214 1165 1
		 711 1214 1 221 1166 1 1167 212 1;
	setAttr ".ed[4814:4979]" 839 1168 1 1603 839 1 1171 1169 1 1169 510 1 1169 369 1
		 778 1170 1 1171 369 1 2179 1732 1 369 2179 1 1172 372 1 1309 1172 1 208 1173 1 1173 906 1
		 642 1174 1 533 642 1 2150 642 1 1541 1175 1 1541 2097 1 2097 1175 1 1176 292 1 1177 628 1
		 1178 749 1 2026 749 1 1179 72 1 1477 573 1 573 1180 1 1181 182 1 1182 1284 1 285 192 1
		 192 1182 1 1183 506 1 506 2303 1 2303 1183 1 506 1923 1 1923 698 1 341 1184 1 1307 1902 1
		 1902 1183 1 1183 1923 1 1856 1064 1 1064 1186 1 1739 1064 1 694 1994 1 1994 264 1
		 2351 264 1 1994 2351 1 1188 1785 1 1785 1608 1 1819 1785 1 1578 2132 1 2132 507 1
		 2090 2092 1 2177 1190 1 1190 880 1 880 2177 1 1640 1190 1 22 1191 1 2054 22 1 1195 1193 1
		 1192 560 1 560 1094 1 2304 560 1 560 1522 1 1522 2304 1 22 1193 1 1195 22 1 1193 2078 1
		 285 1194 1 1197 285 1 1195 1191 1 1703 1757 1 1757 1196 1 1814 1757 1 1194 1197 1
		 1198 863 1 1502 1386 1 1386 1198 1 1199 237 1 1775 2010 1 286 1200 1 1344 1926 1
		 1546 1344 1 1201 2077 1 2077 340 1 340 1201 1 2330 340 1 340 2201 1 1202 91 1 91 1673 1
		 1202 164 1 1061 2129 1 2129 1789 1 758 1789 1 1789 1855 1 1204 177 1 1641 1204 1
		 1204 733 1 2075 2077 1 299 1779 1 1779 2259 1 2259 299 1 985 1206 1 985 761 1 2270 1207 1
		 1207 2111 1 2111 2270 1 1207 357 1 357 2192 1 1301 1208 1 1208 128 1 1671 128 1 134 1209 1
		 1226 134 1 1256 1226 1 366 1894 1 366 818 1 818 1894 1 1768 1211 1 1768 495 1 600 1212 1
		 1118 2153 1 2153 600 1 1213 1736 1 1800 1736 1 1214 76 1 85 1215 1 85 762 1 1216 143 1
		 143 1580 1 143 1896 1 647 1217 1 312 1218 1 1738 1218 1 649 1219 1 135 1220 1 1220 715 1
		 556 1221 1 556 1777 1 1931 1222 1 1222 95 1 1788 1930 1 1930 2073 1 470 1633 1 1633 1947 1
		 1947 470 1 1224 426 1 1225 310 1 310 1370 1 1226 1209 1 1209 1228 1 1228 2306 1 1227 1701 1
		 1799 1883 1 1883 1577 1 1226 1228 1 1226 1532 1 188 1229 1 798 1230 1 786 1422 1
		 1231 786 1 1843 786 1 1234 1232 1 56 1234 1 1234 1339 1 395 1233 1 1586 395 1;
	setAttr ".ed[4980:5145]" 1523 395 1 23 1234 1 1235 986 1 1233 986 1 1607 1236 1
		 1236 65 1 65 1607 1 65 1238 1 1237 2171 1 2171 318 1 318 1237 1 428 1238 1 1238 1236 1
		 1239 2171 1 1940 2169 1 2169 1239 1 2134 1240 1 1240 246 1 2173 101 1 1241 2173 1
		 2173 1867 1 1242 599 1 1242 967 1 1243 852 1 684 1244 1 191 1244 1 1245 529 1 1246 579 1
		 1579 579 1 579 1326 1 1247 300 1 403 1247 1 1249 1247 1 931 1248 1 1248 2194 1 2194 931 1
		 1518 1752 1 300 1249 1 1250 231 1 1252 479 1 231 1252 1 2147 388 1 388 1251 1 2322 1251 1
		 1252 1250 1 240 1253 1 1638 1253 1 20 1254 1 976 1753 1 1753 278 1 1704 1753 1 711 1256 1
		 1467 1256 1 1257 821 1 290 1258 1 1258 1443 1 1443 290 1 290 1678 1 829 1259 1 1259 1261 1
		 1261 519 1 590 1817 1 1696 590 1 1261 829 1 1262 1531 1 984 1262 1 1263 189 1 1265 1263 1
		 1263 660 1 819 1264 1 1264 1386 1 1264 1266 1 1265 189 1 1267 1265 1 1265 1129 1
		 1048 1266 1 1266 819 1 189 1267 1 1268 936 1 936 1548 1 1268 201 1 1305 1269 1 1269 351 1
		 1825 1269 1 1270 389 1 683 1270 1 1271 2295 1 4 1271 1 1271 1591 1 1272 583 1 583 350 1
		 1356 1272 1 1447 1356 1 2012 63 1 309 2012 1 2012 2093 1 2093 63 1 1274 690 1 126 1275 1
		 1275 2309 1 412 1275 1 1276 1918 1 1918 321 1 321 1276 1 1277 1279 1 1279 1152 1
		 1277 1275 1 126 1277 1 1278 814 1 1511 1278 1 1279 126 1 1280 612 1 1280 1413 1 1675 1281 1
		 1281 227 1 227 1675 1 1281 2350 1 2350 227 1 176 1282 1 199 1283 1 1283 6 1 1283 1735 1
		 192 1284 1 1707 1285 1 1285 586 1 586 1325 1 1325 1449 1 499 2311 1 2311 1286 1 1804 625 1
		 1287 1547 1 610 1287 1 35 1287 1 1411 1288 1 1419 1411 1 1392 1289 1 1392 1410 1
		 1290 53 1 1327 1290 1 1291 1660 1 1660 40 1 40 1291 1 1293 40 1 1292 584 1 2291 241 1
		 584 2291 1 1293 1291 1 367 1917 1 1917 1293 1 1293 367 1 1294 118 1 1797 1294 1 438 1723 1
		 1723 664 1 43 1295 1 259 1131 1 1910 259 1 1990 1933 1 1933 1686 1 1216 1896 1 1298 80 1
		 1480 1298 1 653 36 1 1299 653 1 1299 833 1 876 1300 1;
	setAttr ".ed[5146:5311]" 483 1300 1 1798 1301 1 1301 764 1 483 1302 1 399 1303 1
		 1303 1950 1 1303 1973 1 1973 144 1 661 1304 1 2337 661 1 661 1128 1 1398 661 1 1973 1305 1
		 1305 144 1 307 1335 1 1306 307 1 307 1868 1 1304 307 1 1307 445 1 264 1992 1 1992 1307 1
		 1308 820 1 2287 1310 1 1310 1308 1 1308 2287 1 1309 372 1 1310 820 1 1980 75 1 75 1311 1
		 1311 1980 1 2275 75 1 1312 1059 1 1313 371 1 2072 589 1 1314 2072 1 1830 2072 1 1315 2251 1
		 289 1315 1 2143 1317 1 1317 28 1 28 2143 1 1038 1316 1 1038 1888 1 1317 1315 1 289 1317 1
		 1331 289 1 1316 1318 1 1318 79 1 1899 1319 1 1966 527 1 527 130 1 1320 407 1 1320 1653 1
		 1321 173 1 712 173 1 173 1795 1 1322 1543 1 1322 911 1 81 1323 1 1324 1569 1 928 1324 1
		 1325 1285 1 1246 1326 1 1327 53 1 1327 1541 1 1328 2229 1 57 1328 1 1329 858 1 275 1329 1
		 275 932 1 1330 932 1 1596 1330 1 1331 2042 1 2042 289 1 493 2042 1 1332 214 1 214 2178 1
		 2178 1332 1 1497 2187 1 2187 2273 1 1333 270 1 1551 1333 1 1333 1886 1 1334 288 1
		 1336 1334 1 1334 2009 1 2009 1336 1 1335 1251 1 2322 1335 1 2344 1251 1 1335 2344 1
		 1336 288 1 288 1341 1 2149 1337 1 2149 2151 1 2151 1337 1 694 1338 1 1338 1994 1
		 501 1339 1 1340 1342 1 488 1340 1 1341 1336 1 1342 1694 1 1542 1342 1 1340 1694 1
		 982 1748 1 1748 2345 1 2345 982 1 808 1748 1 286 1344 1 1344 1200 1 1345 639 1 1818 639 1
		 763 1346 1 1347 1203 1 2201 1347 1 1203 2129 1 502 1772 1 1772 1802 1 1802 502 1
		 1706 502 1 42 1402 1 1349 42 1 1348 1273 1 1273 1350 1 1350 1348 1 1273 1536 1 1351 515 1
		 1408 515 1 1607 314 1 1607 1877 1 2277 1353 1 1353 1102 1 1942 800 1 1354 585 1 2142 585 1
		 1355 1660 1 1864 1660 1 1356 583 1 761 1357 1 1357 555 1 1357 1512 1 1358 594 1 465 1359 1
		 1470 465 1 1360 1025 1 1558 1025 1 1361 467 1 467 1471 1 671 1362 1 1131 2096 1 2096 671 1
		 2349 2086 1 2086 686 1 224 2343 1 163 1364 1 1364 1683 1 1683 163 1 165 1364 1 1365 634 1
		 1538 1365 1 634 2014 1 902 795 1 795 1366 1 785 1464 1 1464 393 1;
	setAttr ".ed[5312:5477]" 2203 54 1 1528 2203 1 54 1939 1 1939 2049 1 695 570 1
		 570 1369 1 2082 570 1 283 2082 1 1690 1370 1 1370 282 1 1371 1661 1 165 2155 1 1374 1372 1
		 1372 1628 1 1373 2124 1 2124 1371 1 2110 1599 1 1599 1373 1 485 1374 1 62 485 1 485 1372 1
		 1375 575 1 1705 1376 1 1705 791 1 718 1377 1 1377 1688 1 1935 1377 1 89 1378 1 1378 812 1
		 2199 608 1 2197 1998 1 608 2197 1 2143 1951 1 1951 1380 1 1380 2143 1 1380 2342 1
		 2342 859 1 1381 779 1 1382 2009 1 939 2007 1 2007 1382 1 1383 384 1 2122 1383 1 1026 1493 1
		 1384 1026 1 51 1385 1 1385 1783 1 863 1386 1 1698 1387 1 1387 370 1 1076 370 1 1098 1388 1
		 1950 1940 1 753 1389 1 956 1539 1 1390 956 1 2259 2074 1 2074 299 1 1391 1766 1 1713 1766 1
		 787 1392 1 787 1410 1 1839 1985 1 1985 443 1 2290 2036 1 2036 1608 1 1608 2290 1
		 164 1394 1 1396 164 1 1770 164 1 100 1395 1 66 1396 1 1397 532 1 532 2001 1 2001 1397 1
		 2217 1397 1 1304 1398 1 532 1805 1 2059 532 1 1397 2059 1 750 1777 1 953 1777 1 1401 479 1
		 1718 479 1 156 1402 1 1402 941 1 692 1403 1 1403 781 1 1403 2227 1 88 1404 1 1404 291 1
		 1217 1404 1 1126 1405 1 2201 1126 1 1126 1347 1 1406 253 1 2322 2191 1 558 1407 1
		 558 1567 1 1567 1407 1 1408 233 1 1408 1695 1 1567 935 1 151 1410 1 1411 811 1 1419 811 1
		 1412 419 1 1413 727 1 727 2321 1 1414 144 1 2239 1415 1 2091 1415 1 2239 2091 1 1416 348 1
		 895 348 1 1417 389 1 1418 895 1 666 1419 1 1751 1420 1 1420 979 1 1791 596 1 1105 1791 1
		 36 1421 1 1421 1739 1 1806 36 1 807 1422 1 807 2222 1 816 1423 1 1423 1425 1 1425 1848 1
		 1424 1036 1 816 1545 1 1425 816 1 1654 1426 1 1426 405 1 1427 279 1 279 1429 1 377 1428 1
		 182 1428 1 1429 901 1 1430 1428 1 2287 1431 1 1431 138 1 1432 202 1 202 1786 1 557 1433 1
		 677 1434 1 1329 1435 1 1436 197 1 197 1901 1 1901 1436 1 1437 881 1 414 1438 1 191 1439 1
		 794 1440 1 794 1880 1 926 1441 1 1441 2168 1 651 1442 1 1849 1828 1 1828 18 1 18 1849 1
		 18 1708 1 304 1444 1 1445 519 1 1261 1445 1;
	setAttr ".ed[5478:5643]" 1445 1672 1 948 1446 1 190 1447 1 672 1448 1 1448 1587 1
		 1449 180 1 1581 1450 1 1450 102 1 1453 1451 1 2302 2304 1 1522 2302 1 385 2108 1
		 1452 385 1 602 385 1 32 1453 1 32 2302 1 2302 1453 1 670 1454 1 659 1455 1 450 1456 1
		 1893 1457 1 2000 1457 1 1893 2000 1 403 1458 1 405 1460 1 1460 403 1 609 1459 1 609 1297 1
		 1458 1460 1 1461 272 1 1462 124 1 2000 1463 1 2000 2039 1 2039 1463 1 1367 1464 1
		 1465 47 1 1466 1101 1 1101 1918 1 2350 1467 1 2087 2028 1 874 2087 1 1468 114 1 1468 2217 1
		 44 1469 1 604 1469 1 1470 1359 1 1361 1471 1 101 1472 1 2173 1472 1 452 1473 1 55 1501 1
		 1474 55 1 1475 335 1 273 1476 1 1477 446 1 1007 1477 1 1478 57 1 57 2229 1 2182 1479 1
		 1975 770 1 1480 80 1 909 1726 1 1726 2203 1 1651 1726 1 1482 2250 1 2163 1952 1 1483 1037 1
		 181 1483 1 1484 171 1 1986 171 1 522 1485 1 522 448 1 1486 916 1 2121 1487 1 130 2025 1
		 2025 1944 1 1490 1150 1 1150 1488 1 1294 664 1 1723 1294 1 2269 1491 1 2212 2269 1
		 62 1490 1 1489 1491 1 2269 1489 1 1489 1109 1 131 1492 1 2242 131 1 2112 2283 1 2283 1492 1
		 1492 2112 1 1102 1493 1 1353 1493 1 1494 1052 1 1495 1013 1 366 1496 1 494 1497 1
		 1090 494 1 494 2187 1 611 1498 1 1499 462 1 462 924 1 2056 1015 1 462 2056 1 90 1500 1
		 1500 1189 1 1362 1501 1 2096 1362 1 474 1502 1 781 1503 1 1503 2206 1 1852 1503 1
		 169 1852 1 112 1504 1 2061 112 1 1260 2061 1 2207 1503 1 1852 2207 1 1507 1852 1
		 1852 1854 1 1506 449 1 1507 1505 1 1505 1852 1 1080 2206 1 2206 2089 1 1508 1020 1
		 1510 1508 1 107 2337 1 604 1510 1 814 1511 1 1512 761 1 1513 325 1 1514 674 1 2215 108 1
		 108 1515 1 1733 1515 1 550 1516 1 1517 433 1 1517 220 1 2231 1518 1 2196 2231 1 2231 1248 1
		 1248 1518 1 722 1519 1 709 1520 1 680 1520 1 759 1521 1 1192 1522 1 1522 1774 1 1233 1523 1
		 629 1526 1 1526 1731 1 616 1526 1 437 1525 1 1555 437 1 1826 1526 1 1526 1524 1 1524 1826 1
		 1527 726 1 1140 726 1 1528 723 1 2122 2120 1 251 1529 1 1125 1529 1 251 1125 1 287 1530 1;
	setAttr ".ed[5644:5809]" 1531 984 1 2328 374 1 374 2310 1 2310 2328 1 2328 413 1
		 494 1533 1 1534 1535 1 1299 1534 1 1535 1299 1 1954 1536 1 1273 1954 1 1050 1537 1
		 1538 1256 1 1467 1538 1 1539 1747 1 933 1539 1 1162 1540 1 1162 1542 1 1541 713 1
		 713 2097 1 1542 49 1 1543 352 1 1669 352 1 1544 406 1 406 1575 1 1545 261 1 2102 1200 1
		 1200 1546 1 119 1547 1 119 2263 1 306 1548 1 936 306 1 306 736 1 658 1549 1 201 1550 1
		 2264 201 1 92 1551 1 2323 92 1 99 1552 1 394 1552 1 568 1509 1 1509 1553 1 1553 568 1
		 2191 568 1 394 1554 1 1555 705 1 1557 1555 1 116 1556 1 1782 1556 1 1557 705 1 1558 1115 1
		 2247 1115 1 1558 2247 1 1559 998 1 127 1560 1 203 2152 1 2152 1571 1 27 2133 1 2133 1991 1
		 1991 27 1 817 1562 1 2247 817 1 1563 1924 1 1924 166 1 166 1563 1 1561 1907 1 1907 2113 1
		 2113 1561 1 924 1564 1 477 1565 1 891 1565 1 1566 198 1 1409 2214 1 2214 558 1 1967 2214 1
		 1568 2040 1 2040 439 1 439 1568 1 696 2303 1 1569 928 1 1570 373 1 373 850 1 1571 2113 1
		 2113 879 1 1571 1561 1 1572 699 1 1573 552 1 1574 12 1 1544 1575 1 1169 2348 1 2348 510 1
		 510 1725 1 1227 1577 1 1577 1701 1 1578 679 1 679 2132 1 1579 37 1 1580 578 1 102 1581 1
		 1582 486 1 1582 1784 1 1583 1900 1 846 1583 1 1843 846 1 1584 826 1 87 1585 1 1587 87 1
		 1586 712 1 1587 1585 1 1588 555 1 1589 267 1 1445 267 1 1590 1155 1 1729 1591 1 1591 3 1
		 1592 1151 1 1593 277 1 1594 644 1 1611 1594 1 331 1595 1 2183 1595 1 1596 932 1 1847 385 1
		 385 1597 1 1964 1598 1 1598 2114 1 2283 2003 1 221 2283 1 135 1371 1 2124 135 1 2126 2193 1
		 2193 607 1 1600 1124 1 1601 577 1 1602 475 1 1168 1603 1 580 1604 1 979 1605 1 1420 1605 1
		 1606 2038 1 2038 442 1 2038 1608 1 2036 2038 1 1607 1352 1 1606 1608 1 1606 1627 1
		 1609 484 1 484 141 1 1880 484 1 194 2294 1 194 746 1 746 2294 1 528 1611 1 16 1612 1
		 1721 1927 1 1927 952 1 1927 603 1 1615 1927 1 187 1614 1 1615 952 1 631 2297 1 2297 2026 1
		 1207 2026 1 2026 357 1 978 1617 1 1618 869 1;
	setAttr ".ed[5810:5975]" 1619 2145 1 827 2081 1 950 1620 1 950 1938 1 1756 950 1
		 771 2315 1 2315 1686 1 1686 771 1 236 2315 1 771 236 1 1622 617 1 518 1623 1 781 1624 1
		 154 1625 1 1626 266 1 19 1627 1 485 1628 1 618 1629 1 1634 1630 1 1630 833 1 1631 1633 1
		 1633 2216 1 2335 252 1 252 2333 1 2333 2335 1 451 1632 1 1631 1223 1 1223 1633 1
		 1930 1928 1 1928 2073 1 598 1634 1 1635 793 1 2109 1635 1 1286 793 1 793 2158 1 301 1636 1
		 1637 959 1 487 1638 1 1639 548 1 880 1640 1 733 1641 1 637 1642 1 1642 1921 1 1643 1645 1
		 920 1645 1 1644 67 1 1645 177 1 177 1972 1 1646 2315 1 236 1646 1 236 1981 1 1889 1647 1
		 1647 767 1 1647 446 1 1648 1650 1 1137 1648 1 413 1649 1 1649 872 1 872 1912 1 1650 1137 1
		 413 1651 1 1481 1651 1 1048 1652 1 1653 641 1 405 1654 1 1657 1655 1 1655 1104 1
		 1656 1658 1 994 1656 1 1656 254 1 1657 1104 1 994 1658 1 1812 1658 1 1823 582 1 582 1659 1
		 1659 1823 1 2135 582 1 1660 605 1 1661 2097 1 1371 2097 1 1662 459 1 1017 459 1 1663 588 1
		 1664 1667 1 2241 1664 1 2241 1964 1 1915 1665 1 1665 1758 1 1758 1915 1 1060 1666 1
		 1060 376 1 2154 461 1 1564 2154 1 2154 1664 1 1668 732 1 732 1931 1 1669 156 1 1670 524 1
		 1671 305 1 614 1671 1 1672 64 1 64 2285 1 1673 296 1 640 1673 1 1674 1218 1 2174 1218 1
		 1675 981 1 73 2164 1 59 2164 1 1677 227 1 1678 478 1 290 478 1 2020 412 1 603 2020 1
		 1467 1680 1 2350 2087 1 2087 1467 1 704 1681 1 2185 704 1 1682 350 1 1683 988 1 977 1684 1
		 1685 163 1 238 1686 1 1933 238 1 24 1687 1 885 1688 1 660 1689 1 282 1690 1 336 1691 1
		 1691 1003 1 1692 10 1 1174 1693 1 2150 1174 1 1694 488 1 1695 911 1 1696 1260 1 802 1697 1
		 1697 1292 1 1715 2253 1 2253 2299 1 2299 1715 1 1698 716 1 1699 354 1 1094 354 1
		 1700 530 1 530 226 1 226 1700 1 1701 1700 1 1883 464 1 1700 1883 1 1702 84 1 1054 1702 1
		 975 1703 1 484 1704 1 596 1897 1 1897 484 1 1705 962 1 1714 962 1 2093 1706 1 1706 1772 1
		 217 1707 1 1708 1443 1 1828 1708 1 2070 2047 1 2047 1090 1;
	setAttr ".ed[5976:6141]" 2047 878 1 878 2050 1 2050 2047 1 225 1710 1 1075 1711 1
		 951 2127 1 2127 309 1 2127 2012 1 2165 1766 1 1713 2165 1 802 2253 1 2253 1697 1
		 1714 968 1 968 1903 1 1715 1697 1 2030 1697 1 1079 1716 1 790 1717 1 1717 2241 1
		 1842 1718 1 1718 717 1 1719 836 1 1719 2033 1 14 1720 1 2170 1720 1 1283 1721 1 1613 1721 1
		 1722 1043 1 2274 1043 1 2220 1723 1 2269 1723 1 1723 1489 1 758 1724 1 1913 758 1
		 1725 1576 1 1576 1941 1 2348 1725 1 1481 1726 1 1727 741 1 1728 1730 1 2057 837 1
		 615 2057 1 1729 969 1 1728 615 1 615 1730 1 907 1826 1 907 2190 1 2190 1826 1 2088 1732 1
		 512 2043 1 2043 1732 1 1732 512 1 1733 441 1 1734 736 1 736 2296 1 199 1735 1 1736 2095 1
		 2095 1350 1 2093 1772 1 332 1971 1 408 1971 1 1738 754 1 754 1507 1 1739 1186 1 313 1740 1
		 669 1741 1 1556 1982 1 1982 1742 1 2217 2059 1 382 1743 1 1743 2076 1 929 1744 1
		 1745 837 1 2057 1745 1 837 1926 1 1105 1746 1 1747 933 1 1748 1343 1 1343 2345 1
		 2001 9 1 237 1750 1 1199 1775 1 1775 237 1 596 1751 1 596 1420 1 1752 1248 1 1248 1948 1
		 1753 1255 1 1754 791 1 1755 913 1 1755 1143 1 1620 1756 1 1756 665 1 1757 967 1 1758 263 1
		 35 1759 1 1997 1760 1 943 1997 1 2144 1760 1 113 1761 1 2109 1968 1 1762 1900 1 906 1762 1
		 1763 1816 1 1816 1656 1 1764 1112 1 1765 1919 1 1919 328 1 2045 2289 1 824 1766 1
		 1767 960 1 1802 1767 1 1924 1767 1 1829 1924 1 2039 1768 1 1828 1443 1 891 1769 1
		 1770 1394 1 1771 1404 1 1772 2095 1 1736 1772 1 1736 1802 1 322 1773 1 1192 1774 1
		 2048 1750 1 1750 1775 1 1780 1776 1 1776 1778 1 1777 1400 1 1196 1777 1 1778 243 1
		 243 2134 1 243 1780 1 2101 243 1 299 1205 1 1205 1779 1 1778 1780 1 2052 469 1 1906 2052 1
		 2052 878 1 1399 1782 1 2024 1399 1 1805 1399 1 171 1805 1 1783 51 1 401 1784 1 401 867 1
		 1785 2290 1 2035 1785 1 1785 915 1 915 2035 1 1786 1136 1 376 1787 1 1789 376 1 801 1788 1
		 260 1788 1 1789 1787 1 1790 260 1 1930 1947 1 1947 1928 1 1420 1791 1 1810 1792 1
		 1792 1130 1 1130 1810 1 1792 96 1 96 1793 1;
	setAttr ".ed[6142:6307]" 1794 1268 1 1795 1321 1 390 1796 1 1796 1921 1 1797 664 1
		 1797 2060 1 764 1798 1 464 1799 1 1802 205 1 2148 1801 1 1801 460 1 460 2148 1 1801 899 1
		 1800 1802 1 1803 1466 1 1466 1918 1 1286 1804 1 2311 1804 1 1914 1782 1 1399 1914 1
		 2059 1742 1 1982 2059 1 1806 1421 1 219 1807 1 219 1097 1 1808 346 1 1120 1809 1
		 1120 2104 1 2104 2103 1 2103 1120 1 925 1810 1 1822 1810 1 2261 905 1 905 1811 1
		 1811 2261 1 2263 905 1 905 903 1 276 1812 1 1149 1813 1 1881 1813 1 1814 1196 1 2148 1815 1
		 2325 2148 1 2148 2150 1 254 1816 1 1504 1817 1 1817 1185 1 1902 1923 1 1818 2136 1
		 1818 803 1 1160 1818 1 2043 1819 1 1819 915 1 1820 1879 1 448 1820 1 1821 640 1 640 1890 1
		 317 1810 1 1822 317 1 2167 2249 1 553 1159 1 1823 553 1 1849 1824 1 1825 351 1 1826 1731 1
		 1731 2192 1 1827 886 1 1954 1827 1 1827 2235 1 2235 886 1 2116 1849 1 1849 1768 1
		 1768 2116 1 2039 2116 1 2113 1829 1 1829 166 1 118 1830 1 1830 2212 1 1676 59 1 59 1953 1
		 702 2119 1 2119 1970 1 1415 1832 1 1832 910 1 1953 1833 1 2185 1831 1 1836 1834 1
		 1834 843 1 843 1836 1 1837 2235 1 2235 1245 1 293 1836 1 1837 2225 1 2225 2235 1
		 903 2225 1 642 1838 1 1839 1719 1 1719 1985 1 2102 2033 1 1719 2102 1 1840 989 1
		 989 676 1 1379 1841 1 1379 378 1 717 1842 1 1843 2024 1 1583 1843 1 1482 2202 1 2202 756 1
		 756 1482 1 2202 1811 1 167 1845 1 167 743 1 1846 1039 1 2110 1847 1 1847 2108 1 1848 601 1
		 495 1849 1 518 1850 1 387 1851 1 1143 1851 1 349 1852 1 349 1854 1 200 1853 1 1853 954 1
		 200 2183 1 2183 1853 1 2068 424 1 1738 2068 1 2068 349 1 349 424 1 1789 1347 1 1347 1855 1
		 775 1856 1 1856 1158 1 844 1857 1 1857 203 1 1158 1858 1 1858 2244 1 1859 211 1 1862 1860 1
		 1860 789 1 1976 1860 1 305 1861 1 1898 305 1 789 1862 1 1863 721 1 360 1864 1 513 1865 1
		 676 1866 1 989 1958 1 1958 676 1 1867 1241 1 1306 1868 1 942 1869 1 1869 466 1 2081 466 1
		 466 2139 1 767 1870 1 1871 303 1 1872 834 1 1291 1872 1 2335 1873 1 1873 252 1 729 252 1
		 1874 630 1;
	setAttr ".ed[6308:6473]" 130 1875 1 2238 130 1 1846 1876 1 1876 181 1 1877 987 1
		 574 1878 1 1879 448 1 48 1880 1 1881 927 1 1882 729 1 729 2123 1 1883 1701 1 1005 1884 1
		 1923 590 1 1885 1923 1 1923 2264 1 1003 1886 1 1887 1097 1 2186 892 1 1888 2186 1
		 2027 2186 1 2186 1934 1 1934 2027 1 446 1889 1 1821 1890 1 1891 492 1 271 1892 1
		 478 1893 1 1893 1895 1 478 2000 1 1894 1210 1 788 1894 1 892 1895 1 2186 1895 1 1896 1297 1
		 1704 1897 1 1898 1861 1 1966 1899 1 1899 527 1 1899 2017 1 1900 906 1 547 1901 1
		 1957 1737 1 2313 1957 1 1817 1902 1 1902 1185 1 1903 1714 1 1143 1904 1 1905 1980 1
		 398 2123 1 2301 2052 1 1906 2301 1 1080 1962 1 1907 1563 1 166 1907 1 1909 2133 1
		 743 1908 1 1909 1924 1 1563 1909 1 1563 2133 1 1296 1910 1 1910 572 1 1933 2204 1
		 843 1911 1 1649 1912 1 723 1912 1 1912 2318 1 1913 0 1 2069 0 1 1805 1914 1 532 1914 1
		 999 1915 1 1916 1043 1 1917 1291 1 1803 1918 1 1919 2063 1 220 1919 1 1919 980 1
		 973 1920 1 973 971 1 390 1921 1 390 1199 1 428 1922 1 1923 1817 1 1924 960 1 1959 1955 1
		 1955 1925 1 1938 1925 1 1745 1926 1 1926 2033 1 1613 1927 1 1223 1928 1 1928 1633 1
		 1929 982 1 982 1363 1 1363 1929 1 260 1947 1 1930 260 1 1668 1931 1 1801 1932 1 1932 899 1
		 250 899 1 1296 1933 1 1933 1910 1 1990 1910 1 1934 1888 1 422 1935 1 1937 422 1 250 1936 1
		 1936 2027 1 1935 1937 1 1001 1938 1 2203 1939 1 1939 2190 1 1940 1098 1 1098 2169 1
		 1940 1388 1 1576 236 1 236 1941 1 1353 800 1 1942 1353 1 2300 1942 1 490 2300 1 1943 844 1
		 2031 1944 1 1944 1 1 2025 1 1 1945 1568 1 2303 2002 1 2293 1946 1 1946 365 1 1790 1947 1
		 424 1948 1 429 1949 1 1949 1106 1 429 1528 1 1950 1388 1 28 1951 1 2342 2340 1 1482 1952 1
		 1952 2250 1 1953 1831 1 2185 1953 1 1831 2119 1 2127 1954 1 1273 2127 1 1954 1712 1
		 1955 1021 1 1959 1021 1 971 1956 1 1956 1960 1 1957 2166 1 2166 419 1 2313 2166 1
		 1958 1866 1 2253 1866 1 1866 2299 1 1957 1959 1 1959 1737 1 1960 971 1 1961 142 1
		 2326 1961 1 1962 2301 1 1906 1962 1 1906 692 1 1963 904 1;
	setAttr ".ed[6474:6639]" 1963 1140 1 1964 790 1 812 1964 1 1378 1964 1 1118 1965 1
		 1966 2237 1 1319 1966 1 471 2214 1 1967 471 1 1109 471 1 1968 2334 1 2334 113 1 113 1968 1
		 1985 1969 1 1969 443 1 442 1969 1 1969 1393 1 59 1970 1 2119 59 1 1737 1971 1 1645 2054 1
		 1972 1645 1 1303 2011 1 2011 1973 1 1810 1974 1 2182 1975 1 1975 1479 1 1479 2183 1
		 338 1976 1 2233 338 1 1853 1977 1 1977 954 1 1977 2280 1 1976 1978 1 2233 1976 1
		 1979 954 1 1980 398 1 1905 398 1 1981 2348 1 1576 1981 1 1782 1982 1 1914 1982 1
		 1562 1983 1 1983 386 1 2247 1562 1 1984 171 1 1986 1984 1 1393 1985 1 1823 1986 1
		 131 2110 1 2112 131 1 686 1988 1 803 2226 1 2226 1989 1 1991 1989 1 1989 27 1 1990 259 1
		 1991 2152 1 1561 1991 1 1991 1907 1 1992 445 1 445 2351 1 2351 1187 1 1993 1995 1
		 493 1993 1 1993 2159 1 1187 1994 1 1995 493 1 1996 1365 1 2014 1996 1 1058 1997 1
		 1128 1998 1 1999 1106 1 2331 1999 1 1443 2000 1 2000 290 1 1749 2001 1 1945 2002 1
		 2002 1568 1 2003 1964 1 2003 1598 1 840 2004 1 378 840 1 2004 2178 1 2005 378 1 378 2199 1
		 2283 1598 1 2283 2114 1 2007 2009 1 195 2007 1 499 2008 1 2200 499 1 195 2009 1 1199 2010 1
		 2011 399 1 1273 2012 1 1348 2012 1 490 2013 1 2145 2013 1 2014 1365 1 2015 334 1
		 2098 334 1 2016 2019 1 1076 2319 1 2319 370 1 554 2017 1 2017 2018 1 2018 2025 1
		 554 2018 1 1076 2019 1 2019 2319 1 1679 2020 1 2021 386 1 770 386 1 2022 1163 1 1163 2223 1
		 2023 1332 1 2178 2023 1 2273 2023 1 2024 652 1 2121 2025 1 2025 1487 1 2026 1616 1
		 1616 2270 1 2111 1616 1 250 2027 1 2087 147 1 147 2028 1 2111 147 1 194 2029 1 2030 1292 1
		 2291 2030 1 2031 2288 1 2176 1963 1 1963 2031 1 1251 2032 1 2032 2034 1 1745 2033 1
		 1251 2034 1 626 2035 1 2290 626 1 626 2036 1 1969 2036 1 2036 443 1 2236 2037 1 2236 953 1
		 2038 1969 1 1443 2039 1 1828 2039 1 1568 696 1 696 2040 1 1819 2041 1 2041 915 1
		 2042 1317 1 2043 2041 1 2043 2298 1 2044 1113 1 1113 2046 1 226 1113 1 1919 2045 1
		 1919 2289 1 2046 2044 1 2044 813 1 1709 2047 1 989 2048 1 2049 359 1;
	setAttr ".ed[6640:6805]" 2052 2050 1 2050 1781 1 2051 307 1 2344 2051 1 1781 2052 1
		 161 2053 1 2329 161 1 2078 2054 1 2054 920 1 306 2055 1 2056 2058 1 1499 2056 1 2057 1728 1
		 1499 2058 1 2059 1914 1 2125 2060 1 2060 635 1 2061 1504 1 1033 2062 1 1033 168 1
		 2063 220 1 2064 168 1 2066 2064 1 2065 813 1 516 813 1 168 2066 1 2067 1110 1 2223 1110 1
		 2068 1854 1 247 2069 1 2069 2071 1 2243 878 1 878 2070 1 2071 247 1 703 2072 1 1223 2073 1
		 2073 2333 1 2074 1390 1 2259 1390 1 1205 2075 1 299 2075 1 382 2076 1 2077 2079 1
		 299 2077 1 2078 22 1 2079 299 1 2080 1226 1 1619 2081 1 2081 2145 1 1369 2082 1 1129 2083 1
		 2083 2085 1 1363 2084 1 2084 224 1 224 1363 1 2345 1363 1 2085 1129 1 2086 224 1
		 2086 1363 1 1680 2087 1 2088 512 1 2341 2088 1 1507 2089 1 2089 1505 1 507 2090 1
		 2132 2090 1 2091 1832 1 1832 2237 1 2092 1189 1 2132 2092 1 1348 2093 1 2093 2095 1
		 1131 2094 1 2094 2096 1 1348 2095 1 1501 2096 1 2097 165 1 1371 165 1 1109 2098 1
		 2210 2098 1 2098 2324 1 2099 516 1 516 2101 1 903 2100 1 31 903 1 2101 2099 1 2102 1839 1
		 2103 1809 1 570 1809 1 2104 283 1 283 2106 1 2106 2082 1 2279 855 1 855 2105 1 853 2105 1
		 2106 2104 1 853 2107 1 2108 995 1 995 2110 1 456 2334 1 2334 2109 1 2110 2108 1 2111 2028 1
		 1987 2112 1 2114 1987 1 2113 166 1 2112 2114 1 78 2293 1 2115 78 1 2115 2117 1 2116 1828 1
		 241 2117 1 2118 788 1 2119 1953 1 2120 1528 1 2120 723 1 1 2121 1 2122 723 1 2123 1905 1
		 1599 2124 1 2254 2193 1 2193 1599 1 2125 635 1 2124 2126 1 2126 135 1 2127 1712 1
		 2130 1044 1 1044 2128 1 2129 1347 1 423 2130 1 122 2131 1 1189 2132 1 2133 1907 1
		 368 2134 1 2135 1659 1 1659 2172 1 2172 2268 1 2136 1160 1 2222 2137 1 2137 1055 1
		 1070 2138 1 2138 1156 1 2139 1869 1 1070 2140 1 1070 2230 1 2141 2143 1 1315 2141 1
		 425 2142 1 1315 2143 1 1063 2144 1 2145 827 1 2146 1010 1 251 2147 1 2148 521 1 521 2150 1
		 2008 850 1 850 2149 1 850 2151 1 1693 2150 1 373 2151 1 2152 1561 1 1212 2153 1 2154 1667 1
		 1667 2156 1 2156 1017 1 2155 1371 1;
	setAttr ".ed[6806:6971]" 2156 2154 1 2157 942 1 942 2272 1 2158 1635 1 2159 862 1
		 862 2161 1 1152 2160 1 2161 2159 1 2162 762 1 2162 2317 1 1099 2163 1 2163 2250 1
		 2164 1676 1 802 2167 1 2165 802 1 2165 2253 1 2166 547 1 2313 547 1 317 2167 1 317 2249 1
		 2168 439 1 316 2169 1 2169 2171 1 805 2170 1 316 2171 1 2173 316 1 2135 2172 1 2173 2171 1
		 931 2174 1 2175 11 1 11 2177 1 2176 1140 1 2175 2177 1 2178 2180 1 2004 2180 1 1171 2179 1
		 2180 840 1 665 2181 1 770 2182 1 1975 2183 1 2184 570 1 2185 1833 1 1135 2186 1 2187 2312 1
		 2312 2273 1 2187 2189 1 2188 1072 1 2189 494 1 1368 2190 1 1939 1368 1 2192 2190 1
		 2191 253 1 1406 2191 1 1826 2192 1 2124 2193 1 2194 680 1 2232 2196 1 2196 680 1
		 680 2232 1 2195 2297 1 631 2195 1 1520 2196 1 608 1379 1 1379 2197 1 572 2198 1 1379 2199 1
		 2008 2200 1 2201 1405 1 1844 2202 1 2261 1844 1 2203 1368 1 1296 2204 1 248 2205 1
		 2317 2205 1 2206 1505 1 1505 2207 1 2207 2206 1 1094 2208 1 2289 539 1 539 2209 1
		 2211 539 1 334 2210 1 2211 2209 1 2211 2213 1 118 2212 1 1294 2212 1 2213 972 1 2214 1567 1
		 2215 835 1 470 1028 1 2216 470 1 1742 2217 1 2218 1028 1 2219 1876 1 2219 2221 1
		 2220 1489 1 2220 1109 1 546 2221 1 520 2222 1 2223 103 1 803 2224 1 2224 2226 1 31 2225 1
		 2234 31 1 2226 27 1 2227 692 1 226 2228 1 1478 2229 1 269 2230 1 2231 2194 1 2194 2232 1
		 2231 2232 1 1978 2233 1 2234 2225 1 2234 2235 1 1835 2235 1 2236 1610 1 563 2236 1
		 2237 2091 1 2091 1089 1 2238 1875 1 2239 1089 1 2240 2242 1 324 2240 1 790 2241 1
		 2242 324 1 327 2243 1 2245 327 1 2244 455 1 1403 2245 1 2248 831 1 935 2248 1 2247 1983 1
		 2246 2248 1 1822 2249 1 2250 1099 1 2251 867 1 2252 822 1 1713 2253 1 2254 607 1
		 545 2258 1 2258 2256 1 472 2255 1 2254 2256 1 2258 2254 1 2257 1318 1 607 2258 1
		 2259 956 1 540 2260 1 2262 540 1 2261 2202 1 2262 2260 1 1811 2263 1 2264 1885 1
		 2265 2106 1 553 2266 1 2268 2266 1 84 2267 1 1271 2268 1 2269 1294 1 2026 2270 1
		 2271 1125 1 2272 2157 1 2312 1332 1 1332 2273 1 2274 934 1;
	setAttr ".ed[6972:7067]" 2276 2274 1 2275 1311 1 934 2276 1 2277 800 1 2278 1445 1
		 766 2279 1 2280 1853 1 2283 2281 1 2281 2006 1 367 2282 1 2282 2284 1 2006 2283 1
		 2284 367 1 1672 2285 1 2286 1008 1 2287 138 1 1963 2288 1 1765 2289 1 2290 2035 1
		 1292 2291 1 877 2292 1 720 2293 1 1610 2294 1 4 2295 1 1734 2296 1 2297 357 1 512 2298 1
		 2341 512 1 2299 1958 1 2300 1353 1 1080 2301 1 2302 1451 1 1568 2303 1 2304 32 1
		 2305 50 1 2305 856 1 595 2306 1 595 2328 1 2310 595 1 856 2307 1 2308 2310 1 2306 2308 1
		 2309 1277 1 2310 2306 1 2311 625 1 2312 214 1 1901 2313 1 1017 2314 1 2315 1621 1
		 12 2316 1 29 2317 1 1649 2318 1 2016 2319 1 291 2320 1 291 2322 1 2321 1413 1 253 2322 1
		 1801 2323 1 2325 1801 1 1109 2324 1 2325 2323 1 2327 2326 1 2326 142 1 2327 142 1
		 1532 2328 1 2053 2329 1 1201 2330 1 1106 2331 1 808 2332 1 1223 2333 1 1631 2333 1
		 2334 1761 1 1631 2335 1 955 2336 1 2339 2337 1 2337 1509 1 28 2338 1 2338 1951 1
		 1951 2342 1 1509 2339 1 2340 28 1 2340 2338 1 2298 2341 1 2338 2342 1 2084 2343 1
		 2345 2084 1 2344 307 1 2343 2345 1 902 2346 1 2347 86 1 1576 2348 1 2349 1363 1 2350 147 1
		 2351 1992 1 2352 438 1 363 2353 1;
	setAttr -s 2354 ".n";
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
	setAttr ".n[1162:1327]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[1328:1493]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[1494:1659]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[1660:1825]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[1826:1991]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[1992:2157]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[2158:2323]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[2324:2353]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20;
	setAttr -s 4712 -ch 14136 ".fc";
	setAttr ".fc[0:499]" -type "polyFaces" 
		f 3 0 1 2
		mu 0 3 0 1 2
		f 3 3 4 5
		mu 0 3 3 4 5
		f 3 6 7 8
		mu 0 3 6 7 8
		f 3 9 10 11
		mu 0 3 9 10 11
		f 3 12 13 14
		mu 0 3 12 13 14
		f 3 15 16 17
		mu 0 3 15 16 17
		f 3 18 -8 19
		mu 0 3 18 8 7
		f 3 20 21 22
		mu 0 3 19 20 21
		f 3 -10 23 24
		mu 0 3 10 9 22
		f 3 25 26 27
		mu 0 3 23 24 25
		f 3 28 29 30
		mu 0 3 26 27 28
		f 3 31 32 33
		mu 0 3 29 30 31
		f 3 34 35 -33
		mu 0 3 30 32 31
		f 3 36 37 38
		mu 0 3 33 34 35
		f 3 39 40 41
		mu 0 3 36 37 38
		f 3 42 43 44
		mu 0 3 39 40 41
		f 3 45 -42 46
		mu 0 3 42 36 38
		f 3 47 48 49
		mu 0 3 43 44 45
		f 3 50 51 52
		mu 0 3 46 47 48
		f 3 53 54 55
		mu 0 3 49 50 51
		f 3 56 57 58
		mu 0 3 52 53 54
		f 3 59 60 61
		mu 0 3 55 56 57
		f 3 62 63 64
		mu 0 3 58 59 60
		f 3 65 66 -62
		mu 0 3 61 62 63
		f 3 67 68 69
		mu 0 3 64 65 66
		f 3 70 71 72
		mu 0 3 67 68 69
		f 3 73 74 75
		mu 0 3 70 71 72
		f 3 76 77 78
		mu 0 3 73 74 75
		f 3 79 80 81
		mu 0 3 76 77 78
		f 3 82 83 84
		mu 0 3 74 79 80
		f 3 85 86 87
		mu 0 3 77 81 82
		f 3 88 89 90
		mu 0 3 83 84 85
		f 3 91 92 93
		mu 0 3 86 87 88
		f 3 94 95 96
		mu 0 3 89 90 91
		f 3 97 98 -95
		mu 0 3 89 92 90
		f 3 99 100 101
		mu 0 3 93 94 95
		f 3 102 103 104
		mu 0 3 96 97 98
		f 3 105 106 107
		mu 0 3 99 100 101
		f 3 108 109 110
		mu 0 3 102 103 104
		f 3 111 112 113
		mu 0 3 105 106 107
		f 3 114 115 116
		mu 0 3 108 109 110
		f 3 117 118 119
		mu 0 3 111 112 113
		f 3 120 121 122
		mu 0 3 109 114 115
		f 3 123 124 125
		mu 0 3 116 117 118
		f 3 126 127 128
		mu 0 3 119 120 121
		f 3 129 130 131
		mu 0 3 122 123 124
		f 3 132 133 134
		mu 0 3 125 126 127
		f 3 135 136 137
		mu 0 3 128 129 130
		f 3 138 139 140
		mu 0 3 131 132 133
		f 3 141 142 143
		mu 0 3 134 135 136
		f 3 144 145 146
		mu 0 3 137 138 139
		f 3 147 148 149
		mu 0 3 140 141 142
		f 3 150 151 152
		mu 0 3 143 144 145
		f 3 153 154 155
		mu 0 3 146 147 148
		f 3 156 157 158
		mu 0 3 149 150 151
		f 3 159 160 161
		mu 0 3 152 153 154
		f 3 162 163 164
		mu 0 3 155 156 157
		f 3 165 166 167
		mu 0 3 158 159 160
		f 3 168 169 170
		mu 0 3 161 162 163
		f 3 171 172 173
		mu 0 3 164 165 166
		f 3 174 175 176
		mu 0 3 167 168 169
		f 3 177 178 179
		mu 0 3 170 171 172
		f 3 180 181 182
		mu 0 3 173 174 175
		f 3 183 184 185
		mu 0 3 176 177 178
		f 3 186 187 188
		mu 0 3 179 180 181
		f 3 189 190 191
		mu 0 3 182 183 184
		f 3 192 193 194
		mu 0 3 185 186 187
		f 3 195 196 197
		mu 0 3 188 189 190
		f 3 198 199 200
		mu 0 3 191 192 193
		f 3 201 202 203
		mu 0 3 194 195 196
		f 3 204 205 206
		mu 0 3 197 198 199
		f 3 207 208 209
		mu 0 3 200 201 202
		f 3 210 211 212
		mu 0 3 203 204 205
		f 3 213 214 215
		mu 0 3 206 207 208
		f 3 216 217 218
		mu 0 3 209 210 211
		f 3 219 220 221
		mu 0 3 212 213 214
		f 3 222 223 224
		mu 0 3 215 216 217
		f 3 225 226 227
		mu 0 3 218 219 220
		f 3 228 229 230
		mu 0 3 221 222 223
		f 3 231 -229 232
		mu 0 3 224 222 221
		f 3 233 234 235
		mu 0 3 225 226 227
		f 3 236 237 238
		mu 0 3 228 229 230
		f 3 239 240 241
		mu 0 3 231 232 233
		f 3 242 243 244
		mu 0 3 234 235 236
		f 3 -222 245 246
		mu 0 3 212 214 237
		f 3 247 248 249
		mu 0 3 238 239 240
		f 3 -206 250 251
		mu 0 3 199 198 241
		f 3 252 253 254
		mu 0 3 242 243 244
		f 3 255 256 257
		mu 0 3 245 246 247
		f 3 258 259 260
		mu 0 3 248 249 250
		f 3 261 262 263
		mu 0 3 251 252 253
		f 3 264 265 266
		mu 0 3 254 255 256
		f 3 267 268 269
		mu 0 3 257 258 259
		f 3 -236 270 271
		mu 0 3 225 227 260
		f 3 272 273 274
		mu 0 3 261 262 263
		f 3 275 276 277
		mu 0 3 264 265 266
		f 3 278 279 280
		mu 0 3 267 268 269
		f 3 281 282 283
		mu 0 3 270 271 272
		f 3 284 285 286
		mu 0 3 273 274 275
		f 3 287 288 289
		mu 0 3 276 277 278
		f 3 290 291 292
		mu 0 3 279 280 281
		f 3 293 294 295
		mu 0 3 282 283 284
		f 3 296 297 298
		mu 0 3 285 286 157
		f 3 299 300 301
		mu 0 3 287 288 289
		f 3 302 303 304
		mu 0 3 290 291 292
		f 3 305 306 307
		mu 0 3 293 294 295
		f 3 308 309 310
		mu 0 3 296 297 298
		f 3 311 312 313
		mu 0 3 299 300 301
		f 3 314 315 316
		mu 0 3 302 303 304
		f 3 317 318 319
		mu 0 3 305 306 307
		f 3 320 321 322
		mu 0 3 308 309 310
		f 3 323 324 325
		mu 0 3 311 312 313
		f 3 326 327 328
		mu 0 3 314 315 316
		f 3 329 330 331
		mu 0 3 317 318 319
		f 3 332 333 334
		mu 0 3 320 321 322
		f 3 335 336 337
		mu 0 3 323 324 325
		f 3 -323 338 339
		mu 0 3 308 310 207
		f 3 340 341 342
		mu 0 3 326 327 328
		f 3 343 344 345
		mu 0 3 329 266 330
		f 3 346 347 -39
		mu 0 3 35 331 33
		f 3 348 349 350
		mu 0 3 332 333 334
		f 3 351 352 353
		mu 0 3 335 336 337
		f 3 354 355 356
		mu 0 3 338 339 340
		f 3 357 358 359
		mu 0 3 341 342 343
		f 3 360 361 362
		mu 0 3 344 345 346
		f 3 363 364 365
		mu 0 3 347 348 349
		f 3 366 367 368
		mu 0 3 350 351 352
		f 3 369 370 371
		mu 0 3 353 354 355
		f 3 372 373 -260
		mu 0 3 249 356 250
		f 3 374 375 376
		mu 0 3 357 358 71
		f 3 377 378 379
		mu 0 3 359 360 361
		f 3 380 381 382
		mu 0 3 362 127 363
		f 3 383 384 385
		mu 0 3 364 365 366
		f 3 386 387 388
		mu 0 3 367 368 369
		f 3 389 390 391
		mu 0 3 171 370 168
		f 3 392 393 394
		mu 0 3 371 372 373
		f 3 395 396 397
		mu 0 3 374 375 271
		f 3 398 399 400
		mu 0 3 60 376 377
		f 3 401 402 403
		mu 0 3 378 379 380
		f 3 404 405 406
		mu 0 3 381 382 383
		f 3 407 408 409
		mu 0 3 384 385 173
		f 3 410 411 412
		mu 0 3 386 387 388
		f 3 413 -365 414
		mu 0 3 389 349 348
		f 3 415 416 417
		mu 0 3 304 390 391
		f 3 418 419 420
		mu 0 3 392 393 394
		f 3 421 422 423
		mu 0 3 395 124 396
		f 3 424 425 426
		mu 0 3 397 398 399
		f 3 427 428 -213
		mu 0 3 205 400 203
		f 3 429 430 431
		mu 0 3 401 402 403
		f 3 432 433 434
		mu 0 3 404 405 406
		f 3 435 436 437
		mu 0 3 407 408 358
		f 3 438 439 440
		mu 0 3 409 410 411
		f 3 441 442 443
		mu 0 3 412 413 414
		f 3 444 445 446
		mu 0 3 415 416 417
		f 3 447 448 449
		mu 0 3 418 419 420
		f 3 450 451 452
		mu 0 3 421 422 423
		f 3 453 454 455
		mu 0 3 424 425 426
		f 3 456 457 458
		mu 0 3 427 428 429
		f 3 459 460 461
		mu 0 3 430 431 432
		f 3 462 463 464
		mu 0 3 433 434 435
		f 3 465 466 467
		mu 0 3 436 437 438
		f 3 468 469 470
		mu 0 3 439 440 441
		f 3 471 472 473
		mu 0 3 442 443 444
		f 3 474 475 476
		mu 0 3 445 446 447
		f 3 477 478 479
		mu 0 3 448 449 450
		f 3 480 481 482
		mu 0 3 451 452 453
		f 3 483 484 485
		mu 0 3 454 455 456
		f 3 486 487 488
		mu 0 3 457 458 459
		f 3 489 490 491
		mu 0 3 460 461 462
		f 3 492 493 494
		mu 0 3 463 464 465
		f 3 495 496 497
		mu 0 3 466 467 468
		f 3 498 499 500
		mu 0 3 469 470 471
		f 3 501 502 503
		mu 0 3 472 473 474
		f 3 504 505 506
		mu 0 3 326 475 476
		f 3 507 508 509
		mu 0 3 477 478 479
		f 3 510 511 512
		mu 0 3 480 353 481
		f 3 513 514 515
		mu 0 3 293 482 483
		f 3 516 517 518
		mu 0 3 484 485 486
		f 3 519 520 521
		mu 0 3 487 488 489
		f 3 522 523 524
		mu 0 3 490 491 492
		f 3 525 526 527
		mu 0 3 493 494 495
		f 3 528 -405 529
		mu 0 3 496 382 381
		f 3 -487 530 531
		mu 0 3 458 457 497
		f 3 532 533 534
		mu 0 3 498 499 500
		f 3 535 536 537
		mu 0 3 501 502 392
		f 3 538 539 540
		mu 0 3 503 504 505
		f 3 541 542 543
		mu 0 3 506 507 508
		f 3 544 545 546
		mu 0 3 162 509 510
		f 3 547 548 549
		mu 0 3 511 512 513
		f 3 550 551 552
		mu 0 3 514 515 516
		f 3 553 554 555
		mu 0 3 517 518 442
		f 3 556 557 558
		mu 0 3 519 520 521
		f 3 559 560 561
		mu 0 3 522 523 524
		f 3 -397 562 563
		mu 0 3 271 375 525
		f 3 564 565 566
		mu 0 3 526 527 528
		f 3 -423 567 568
		mu 0 3 396 124 529
		f 3 569 570 571
		mu 0 3 530 531 532
		f 3 572 573 574
		mu 0 3 533 534 535
		f 3 575 576 577
		mu 0 3 536 537 538
		f 3 578 -143 579
		mu 0 3 539 136 135
		f 3 580 581 582
		mu 0 3 540 541 512
		f 3 583 584 -294
		mu 0 3 282 542 283
		f 3 585 586 587
		mu 0 3 543 544 545
		f 3 588 589 590
		mu 0 3 546 547 548
		f 3 -556 591 592
		mu 0 3 517 442 549
		f 3 593 594 595
		mu 0 3 550 551 552
		f 3 596 -317 597
		mu 0 3 553 302 304
		f 3 598 599 600
		mu 0 3 554 398 555
		f 3 601 602 603
		mu 0 3 556 557 558
		f 3 604 605 606
		mu 0 3 559 202 560
		f 3 607 -352 608
		mu 0 3 561 336 335
		f 3 609 610 611
		mu 0 3 562 563 564
		f 3 612 613 614
		mu 0 3 565 566 567
		f 3 615 616 617
		mu 0 3 568 569 570
		f 3 618 619 620
		mu 0 3 571 572 573
		f 3 621 622 623
		mu 0 3 574 575 576
		f 3 624 625 626
		mu 0 3 50 450 577
		f 3 -37 -627 627
		mu 0 3 578 50 577
		f 3 628 629 630
		mu 0 3 579 580 581
		f 3 631 632 633
		mu 0 3 582 583 584
		f 3 634 635 636
		mu 0 3 585 586 587
		f 3 637 638 639
		mu 0 3 588 589 590
		f 3 640 641 642
		mu 0 3 591 479 592
		f 3 643 644 645
		mu 0 3 593 594 444
		f 3 646 -250 647
		mu 0 3 595 238 240
		f 3 648 649 650
		mu 0 3 596 597 598
		f 3 651 652 653
		mu 0 3 599 600 601
		f 3 654 655 656
		mu 0 3 602 603 604
		f 3 -72 657 658
		mu 0 3 69 68 605
		f 3 659 660 661
		mu 0 3 606 607 608
		f 3 662 663 664
		mu 0 3 609 610 611
		f 3 665 666 -274
		mu 0 3 262 612 263
		f 3 667 668 669
		mu 0 3 613 614 615
		f 3 670 671 672
		mu 0 3 616 617 613
		f 3 673 674 675
		mu 0 3 618 611 619
		f 3 676 -392 677
		mu 0 3 620 171 168
		f 3 678 -92 679
		mu 0 3 621 87 86
		f 3 -82 680 681
		mu 0 3 76 78 622
		f 3 682 683 684
		mu 0 3 623 624 625
		f 3 685 686 687
		mu 0 3 626 627 544
		f 3 688 689 690
		mu 0 3 628 629 630
		f 3 691 692 693
		mu 0 3 631 632 633
		f 3 694 695 696
		mu 0 3 634 635 636
		f 3 697 -403 698
		mu 0 3 637 380 379
		f 3 699 700 701
		mu 0 3 638 639 640
		f 3 702 703 704
		mu 0 3 641 642 643
		f 3 705 706 707
		mu 0 3 644 645 646
		f 3 -430 708 709
		mu 0 3 402 401 647
		f 3 710 711 712
		mu 0 3 648 649 317
		f 3 713 714 715
		mu 0 3 650 651 652
		f 3 716 717 718
		mu 0 3 653 654 655
		f 3 719 -184 720
		mu 0 3 656 177 176
		f 3 721 722 723
		mu 0 3 657 658 659
		f 3 724 725 726
		mu 0 3 640 660 661
		f 3 727 728 729
		mu 0 3 662 663 664
		f 3 730 731 732
		mu 0 3 665 666 667
		f 3 733 734 735
		mu 0 3 668 669 670
		f 3 736 737 738
		mu 0 3 671 672 448
		f 3 739 740 741
		mu 0 3 673 674 675
		f 3 -742 742 743
		mu 0 3 673 675 676
		f 3 744 745 746
		mu 0 3 677 678 679
		f 3 747 -500 748
		mu 0 3 680 471 470
		f 3 749 750 751
		mu 0 3 681 682 683
		f 3 752 753 -356
		mu 0 3 339 684 340
		f 3 754 -9 755
		mu 0 3 685 6 8
		f 3 -755 756 757
		mu 0 3 6 685 686
		f 3 758 759 760
		mu 0 3 687 688 689
		f 3 761 762 763
		mu 0 3 690 691 692
		f 3 764 765 766
		mu 0 3 693 694 255
		f 3 767 768 769
		mu 0 3 143 695 696
		f 3 770 771 772
		mu 0 3 697 698 699
		f 3 773 774 775
		mu 0 3 700 701 702
		f 3 776 777 778
		mu 0 3 424 703 704
		f 3 779 780 -715
		mu 0 3 651 705 652
		f 3 781 782 783
		mu 0 3 706 707 708
		f 3 784 785 786
		mu 0 3 709 710 711
		f 3 787 788 789
		mu 0 3 303 712 713
		f 3 790 791 792
		mu 0 3 714 715 147
		f 3 793 794 -566
		mu 0 3 527 716 528
		f 3 795 796 -123
		mu 0 3 115 717 109
		f 3 797 798 799
		mu 0 3 690 718 719
		f 3 800 801 802
		mu 0 3 720 721 722
		f 3 803 804 805
		mu 0 3 723 724 352
		f 3 806 807 808
		mu 0 3 723 478 725
		f 3 809 810 811
		mu 0 3 726 727 728
		f 3 812 -812 813
		mu 0 3 729 726 728
		f 3 814 -303 815
		mu 0 3 730 291 290
		f 3 -219 816 817
		mu 0 3 209 211 291
		f 3 818 819 820
		mu 0 3 731 732 733
		f 3 821 822 823
		mu 0 3 128 734 735
		f 3 824 825 -546
		mu 0 3 509 736 510
		f 3 826 827 828
		mu 0 3 737 738 739
		f 3 829 -154 830
		mu 0 3 740 147 146
		f 3 831 832 833
		mu 0 3 741 742 743
		f 3 834 835 836
		mu 0 3 744 745 746
		f 3 837 838 839
		mu 0 3 747 748 749
		f 3 840 841 842
		mu 0 3 750 751 752
		f 3 843 844 845
		mu 0 3 753 754 752
		f 3 846 847 848
		mu 0 3 755 756 757
		f 3 849 850 851
		mu 0 3 314 758 759
		f 3 852 853 854
		mu 0 3 760 761 762
		f 3 -855 855 856
		mu 0 3 760 762 763
		f 3 -530 857 858
		mu 0 3 496 381 764
		f 3 859 860 861
		mu 0 3 765 766 767
		f 3 862 863 864
		mu 0 3 768 769 770
		f 3 865 866 867
		mu 0 3 771 772 240
		f 3 868 869 870
		mu 0 3 773 774 775
		f 3 871 872 -778
		mu 0 3 703 776 704
		f 3 873 874 -730
		mu 0 3 664 777 662
		f 3 875 876 877
		mu 0 3 778 779 780
		f 3 878 -685 879
		mu 0 3 781 623 625
		f 3 -359 880 881
		mu 0 3 343 342 782
		f 3 882 883 884
		mu 0 3 655 783 784
		f 3 885 886 -133
		mu 0 3 125 565 126
		f 3 887 888 -765
		mu 0 3 693 785 694
		f 3 889 890 891
		mu 0 3 786 103 787
		f 3 892 893 -127
		mu 0 3 119 788 120
		f 3 894 895 896
		mu 0 3 789 790 111
		f 3 897 898 899
		mu 0 3 791 222 792
		f 3 900 901 902
		mu 0 3 793 794 795
		f 3 -709 903 904
		mu 0 3 647 401 796
		f 3 905 906 907
		mu 0 3 797 798 799
		f 3 908 909 910
		mu 0 3 800 801 802
		f 3 911 912 913
		mu 0 3 803 795 804
		f 3 914 -433 915
		mu 0 3 805 405 404
		f 3 916 -904 917
		mu 0 3 806 796 401
		f 3 918 919 920
		mu 0 3 807 808 809
		f 3 921 922 923
		mu 0 3 810 811 812
		f 3 924 925 926
		mu 0 3 813 446 814
		f 3 927 928 929
		mu 0 3 520 813 815
		f 3 930 931 -484
		mu 0 3 454 816 455
		f 3 932 -784 933
		mu 0 3 817 706 708
		f 3 934 935 936
		mu 0 3 818 819 820
		f 3 -937 937 938
		mu 0 3 818 820 821
		f 3 -158 939 940
		mu 0 3 151 150 822
		f 3 941 942 943
		mu 0 3 823 824 825
		f 3 944 945 -576
		mu 0 3 536 826 537
		f 3 946 -369 -805
		mu 0 3 724 350 352
		f 3 947 948 949
		mu 0 3 827 828 829
		f 3 950 951 952
		mu 0 3 830 831 832
		f 3 953 954 955
		mu 0 3 369 833 834
		f 3 956 957 958
		mu 0 3 835 836 837
		f 3 959 960 961
		mu 0 3 838 839 840
		f 3 962 963 964
		mu 0 3 569 841 839
		f 3 965 966 967
		mu 0 3 842 843 844
		f 3 968 -486 969
		mu 0 3 845 454 456
		f 3 970 971 972
		mu 0 3 846 847 848
		f 3 973 974 975
		mu 0 3 96 849 850
		f 3 976 977 978
		mu 0 3 851 323 852
		f 3 979 980 981
		mu 0 3 853 233 854
		f 3 982 983 984
		mu 0 3 855 856 857
		f 3 985 986 987
		mu 0 3 858 455 859
		f 3 988 989 -763
		mu 0 3 691 860 692
		f 3 990 991 992
		mu 0 3 861 862 711
		f 3 993 994 995
		mu 0 3 863 143 864
		f 3 996 997 998
		mu 0 3 865 866 867
		f 3 999 1000 1001
		mu 0 3 868 869 870
		f 3 1002 1003 1004
		mu 0 3 93 871 872
		f 3 -251 1005 1006
		mu 0 3 241 198 873
		f 3 1007 1008 1009
		mu 0 3 874 875 876
		f 3 1010 1011 1012
		mu 0 3 877 878 879
		f 3 1013 1014 -393
		mu 0 3 371 880 372
		f 3 1015 1016 1017
		mu 0 3 317 881 882
		f 3 1018 1019 1020
		mu 0 3 883 884 885
		f 3 1021 1022 1023
		mu 0 3 886 887 888
		f 3 1024 1025 1026
		mu 0 3 889 890 891
		f 3 1027 1028 1029
		mu 0 3 892 893 894
		f 3 1030 1031 1032
		mu 0 3 776 895 896
		f 3 1033 1034 1035
		mu 0 3 897 898 899
		f 3 1036 1037 1038
		mu 0 3 663 900 901
		f 3 -752 1039 1040
		mu 0 3 681 683 902
		f 3 1041 1042 1043
		mu 0 3 903 904 638
		f 3 1044 1045 1046
		mu 0 3 905 191 906
		f 3 1047 1048 -687
		mu 0 3 627 905 544
		f 3 1049 1050 1051
		mu 0 3 515 907 908
		f 3 1052 1053 1054
		mu 0 3 909 910 911
		f 3 1055 1056 1057
		mu 0 3 912 913 914
		f 3 1058 1059 -1056
		mu 0 3 912 915 913
		f 3 1060 1061 1062
		mu 0 3 916 865 917
		f 3 1063 1064 1065
		mu 0 3 918 919 920
		f 3 1066 -910 1067
		mu 0 3 619 802 801
		f 3 1068 1069 1070
		mu 0 3 921 808 89
		f 3 1071 1072 1073
		mu 0 3 922 923 924
		f 3 1074 1075 1076
		mu 0 3 925 926 927
		f 3 1077 1078 1079
		mu 0 3 928 929 930
		f 3 -1027 1080 1081
		mu 0 3 889 891 931
		f 3 1082 1083 1084
		mu 0 3 130 932 933
		f 3 1085 1086 1087
		mu 0 3 934 932 935
		f 3 1088 1089 1090
		mu 0 3 548 936 937
		f 3 1091 1092 1093
		mu 0 3 938 931 939
		f 3 -246 1094 1095
		mu 0 3 237 214 940
		f 3 1096 1097 1098
		mu 0 3 941 942 393
		f 3 -15 1099 1100
		mu 0 3 12 14 943
		f 3 1101 1102 -35
		mu 0 3 30 944 32
		f 3 1103 1104 1105
		mu 0 3 239 945 946
		f 3 1106 1107 1108
		mu 0 3 947 946 948
		f 3 1109 1110 1111
		mu 0 3 949 950 951
		f 3 1112 1113 1114
		mu 0 3 952 953 586
		f 3 1115 1116 1117
		mu 0 3 954 955 338
		f 3 1118 1119 1120
		mu 0 3 956 957 958
		f 3 1121 1122 1123
		mu 0 3 959 960 961
		f 3 1124 1125 1126
		mu 0 3 962 963 964
		f 3 1127 1128 1129
		mu 0 3 965 966 967
		f 3 1130 1131 -1121
		mu 0 3 958 968 956
		f 3 1132 -129 1133
		mu 0 3 969 119 121
		f 3 1134 1135 1136
		mu 0 3 500 970 356
		f 3 1137 -660 1138
		mu 0 3 971 607 606
		f 3 1139 -1139 1140
		mu 0 3 972 971 606
		f 3 1141 -151 -994
		mu 0 3 863 144 143
		f 3 1142 1143 1144
		mu 0 3 188 973 974
		f 3 1145 1146 1147
		mu 0 3 975 976 977
		f 3 1148 1149 1150
		mu 0 3 978 161 979
		f 3 1151 1152 1153
		mu 0 3 404 980 981
		f 3 1154 1155 1156
		mu 0 3 982 983 984
		f 3 1157 1158 1159
		mu 0 3 985 986 987
		f 3 -372 1160 1161
		mu 0 3 353 355 988
		f 3 -521 1162 1163
		mu 0 3 489 488 469
		f 3 1164 -891 1165
		mu 0 3 989 787 103
		f 3 1166 1167 1168
		mu 0 3 990 991 992
		f 3 1169 1170 -321
		mu 0 3 308 465 309
		f 3 1171 1172 1173
		mu 0 3 993 994 995
		f 3 1174 1175 1176
		mu 0 3 996 997 998
		f 3 1177 1178 1179
		mu 0 3 999 1000 890
		f 3 1180 1181 1182
		mu 0 3 1001 990 1002
		f 3 1183 1184 1185
		mu 0 3 1003 1004 1005
		f 3 1186 1187 1188
		mu 0 3 1006 743 1007
		f 3 1189 -291 1190
		mu 0 3 1008 280 279
		f 3 1191 1192 1193
		mu 0 3 1009 1010 1011
		f 3 1194 1195 1196
		mu 0 3 823 1012 1013
		f 3 1197 1198 -953
		mu 0 3 832 1014 830
		f 3 1199 1200 1201
		mu 0 3 101 1015 1016
		f 3 -1202 1202 1203
		mu 0 3 101 1016 1017
		f 3 1204 1205 -705
		mu 0 3 643 1018 641
		f 3 -1206 1206 1207
		mu 0 3 641 1018 1019
		f 3 1208 1209 -490
		mu 0 3 460 1020 461
		f 3 1210 1211 1212
		mu 0 3 1020 1021 1022
		f 3 1213 1214 1215
		mu 0 3 1023 1024 1025
		f 3 1216 1217 1218
		mu 0 3 1026 1027 1028
		f 3 1219 -1022 1220
		mu 0 3 1029 887 886
		f 3 1221 1222 1223
		mu 0 3 788 1030 1031
		f 3 1224 1225 1226
		mu 0 3 1032 1033 1034
		f 3 -290 1227 1228
		mu 0 3 276 278 1035
		f 3 -24 1229 1230
		mu 0 3 22 9 1036
		f 3 1231 -758 1232
		mu 0 3 1037 6 686
		f 3 1233 1234 1235
		mu 0 3 1038 1039 1040
		f 3 1236 1237 1238
		mu 0 3 1041 1042 1043
		f 3 1239 1240 -535
		mu 0 3 500 1044 498
		f 3 1241 1242 1243
		mu 0 3 1045 1046 1047
		f 3 1244 1245 1246
		mu 0 3 234 1048 118
		f 3 1247 1248 1249
		mu 0 3 1049 785 1050
		f 3 1250 1251 -164
		mu 0 3 156 1051 157
		f 3 1252 1253 1254
		mu 0 3 1052 1053 1054
		f 3 1255 1256 1257
		mu 0 3 1055 1056 1057
		f 3 1258 1259 -791
		mu 0 3 714 1058 715
		f 3 1260 1261 1262
		mu 0 3 1059 1060 1061
		f 3 1263 -1074 1264
		mu 0 3 1062 922 924
		f 3 1265 1266 1267
		mu 0 3 1063 1064 1065
		f 3 1268 1269 1270
		mu 0 3 1066 1067 1065
		f 3 1271 1272 1273
		mu 0 3 1068 1069 1070
		f 3 1274 1275 1276
		mu 0 3 1071 1072 1073
		f 3 1277 1278 1279
		mu 0 3 1074 1075 1076
		f 3 1280 1281 1282
		mu 0 3 1076 522 123
		f 3 1283 -1274 1284
		mu 0 3 1077 1068 1070
		f 3 1285 1286 1287
		mu 0 3 1078 1079 755
		f 3 1288 1289 1290
		mu 0 3 1080 1081 1082
		f 3 1291 1292 1293
		mu 0 3 172 1083 1082
		f 3 1294 1295 1296
		mu 0 3 662 1084 1085
		f 3 1297 1298 -506
		mu 0 3 475 273 476
		f 3 -327 1299 1300
		mu 0 3 315 314 1086
		f 3 1301 1302 1303
		mu 0 3 1087 1088 1089
		f 3 -895 1304 1305
		mu 0 3 790 789 1090
		f 3 1306 -440 1307
		mu 0 3 1091 411 410
		f 3 1308 1309 1310
		mu 0 3 1092 1093 1094
		f 3 -1310 1311 1312
		mu 0 3 1094 1093 1095
		f 3 1313 1314 1315
		mu 0 3 832 1096 1097
		f 3 1316 1317 -1315
		mu 0 3 1096 1098 1097
		f 3 1318 1319 1320
		mu 0 3 1099 700 1100
		f 3 -1319 1321 -774
		mu 0 3 700 1099 701
		f 3 1322 -399 -64
		mu 0 3 59 376 60
		f 3 1323 -843 1324
		mu 0 3 1101 750 752
		f 3 1325 1326 1327
		mu 0 3 746 1102 1103
		f 3 1328 1329 1330
		mu 0 3 612 1104 1105
		f 3 1331 1332 1333
		mu 0 3 1106 1107 1108
		f 3 1334 1335 1336
		mu 0 3 1109 1110 1111
		f 3 1337 1338 1339
		mu 0 3 1112 277 1113
		f 3 1340 1341 1342
		mu 0 3 1114 1115 1116
		f 3 1343 -451 1344
		mu 0 3 1092 422 421
		f 3 -466 1345 1346
		mu 0 3 437 436 16
		f 3 1347 1348 1349
		mu 0 3 1117 1118 1119
		f 3 1350 1351 1352
		mu 0 3 1120 1121 750
		f 3 1353 1354 1355
		mu 0 3 1122 1123 1124
		f 3 1356 1357 1358
		mu 0 3 564 1125 1126
		f 3 1359 1360 -23
		mu 0 3 21 1127 19
		f 3 1361 1362 -1110
		mu 0 3 949 1128 950
		f 3 1363 1364 1365
		mu 0 3 1129 1130 1131
		f 3 1366 1367 1368
		mu 0 3 1132 1123 1133
		f 3 1369 1370 1371
		mu 0 3 1134 1135 1136
		f 3 1372 1373 1374
		mu 0 3 1137 1138 780
		f 3 1375 1376 1377
		mu 0 3 1139 1140 1141
		f 3 -1378 1378 1379
		mu 0 3 1139 1141 952;
	setAttr ".fc[500:999]"
		f 3 1380 1381 -645
		mu 0 3 594 1142 444
		f 3 1382 1383 -595
		mu 0 3 551 549 552
		f 3 1384 1385 1386
		mu 0 3 1143 1144 1145
		f 3 -971 1387 1388
		mu 0 3 847 846 1144
		f 3 1389 -410 1390
		mu 0 3 1146 384 173
		f 3 1391 1392 -472
		mu 0 3 442 1147 443
		f 3 1393 1394 1395
		mu 0 3 1148 1149 1150
		f 3 -306 1396 1397
		mu 0 3 294 293 1151
		f 3 1398 1399 1400
		mu 0 3 1152 1153 1154
		f 3 1401 1402 -453
		mu 0 3 423 1155 421
		f 3 1403 1404 1405
		mu 0 3 1156 1157 1158
		f 3 1406 1407 1408
		mu 0 3 1159 1160 1161
		f 3 1409 1410 1411
		mu 0 3 404 563 1162
		f 3 1412 1413 -362
		mu 0 3 345 336 346
		f 3 1414 1415 1416
		mu 0 3 1163 1164 1165
		f 3 1417 1418 1419
		mu 0 3 1166 1167 1168
		f 3 1420 1421 1422
		mu 0 3 1169 1170 1171
		f 3 -148 1423 1424
		mu 0 3 141 140 1169
		f 3 -515 1425 1426
		mu 0 3 483 482 1172
		f 3 1427 1428 -307
		mu 0 3 294 1173 295
		f 3 -174 1429 1430
		mu 0 3 164 166 1174
		f 3 1431 -809 1432
		mu 0 3 1175 723 725
		f 3 1433 1434 1435
		mu 0 3 1176 1177 129
		f 3 -824 1436 -136
		mu 0 3 128 735 129
		f 3 1437 1438 1439
		mu 0 3 1178 1179 1180
		f 3 1440 -512 1441
		mu 0 3 1175 481 353
		f 3 1442 1443 1444
		mu 0 3 1181 1182 1183
		f 3 1445 1446 1447
		mu 0 3 1184 1185 1186
		f 3 1448 1449 1450
		mu 0 3 1187 1188 901
		f 3 1451 -1081 1452
		mu 0 3 1189 931 891
		f 3 1453 1454 1455
		mu 0 3 1190 501 1191
		f 3 1456 1457 1458
		mu 0 3 1192 1193 1194
		f 3 -923 1459 1460
		mu 0 3 812 811 53
		f 3 1461 1462 1463
		mu 0 3 1195 1196 1197
		f 3 1464 -140 1465
		mu 0 3 169 133 132
		f 3 1466 1467 1468
		mu 0 3 829 1198 1199
		f 3 1469 -302 1470
		mu 0 3 1200 287 289
		f 3 -1471 1471 1472
		mu 0 3 1200 289 1201
		f 3 1473 -939 1474
		mu 0 3 1202 818 821
		f 3 -384 1475 1476
		mu 0 3 365 364 1203
		f 3 1477 1478 1479
		mu 0 3 1072 1204 1205
		f 3 1480 -145 1481
		mu 0 3 1206 138 137
		f 3 1482 1483 1484
		mu 0 3 1207 1208 1209
		f 3 1485 1486 -1233
		mu 0 3 686 1210 1037
		f 3 1487 -196 -1145
		mu 0 3 974 189 188
		f 3 -553 1488 1489
		mu 0 3 514 516 1010
		f 3 1490 1491 -122
		mu 0 3 114 1211 115
		f 3 -1021 1492 1493
		mu 0 3 883 885 1212
		f 3 1494 1495 1496
		mu 0 3 1213 898 1214
		f 3 1497 1498 1499
		mu 0 3 1215 1216 1217
		f 3 1500 1501 -647
		mu 0 3 595 1218 238
		f 3 1502 1503 1504
		mu 0 3 1219 1220 1221
		f 3 -1498 1505 1506
		mu 0 3 1216 1215 898
		f 3 1507 1508 1509
		mu 0 3 1222 1223 1224
		f 3 1510 1511 1512
		mu 0 3 1225 704 1226
		f 3 1513 1514 1515
		mu 0 3 1227 1070 1228
		f 3 1516 1517 1518
		mu 0 3 1229 344 1230
		f 3 1519 1520 1521
		mu 0 3 1231 1232 1233
		f 3 1522 1523 1524
		mu 0 3 1234 468 1235
		f 3 1525 1526 1527
		mu 0 3 1236 1237 1238
		f 3 1528 1529 1530
		mu 0 3 1239 981 1240
		f 3 1531 1532 1533
		mu 0 3 1241 1242 981
		f 3 1534 1535 1536
		mu 0 3 1243 1244 1245
		f 3 1537 1538 1539
		mu 0 3 560 1246 558
		f 3 1540 1541 1542
		mu 0 3 1247 804 1248
		f 3 -913 -902 1543
		mu 0 3 804 795 794
		f 3 1544 1545 1546
		mu 0 3 1249 545 1250
		f 3 1547 1548 1549
		mu 0 3 1249 424 431
		f 3 1550 1551 -263
		mu 0 3 252 714 253
		f 3 1552 1553 1554
		mu 0 3 741 1251 1252
		f 3 1555 1556 1557
		mu 0 3 1253 0 1254
		f 3 1558 1559 1560
		mu 0 3 1255 1254 1256
		f 3 1561 1562 1563
		mu 0 3 1257 1258 1252
		f 3 1564 -978 1565
		mu 0 3 1259 852 323
		f 3 1566 -447 1567
		mu 0 3 332 415 417
		f 3 1568 1569 1570
		mu 0 3 906 1260 197
		f 3 1571 1572 1573
		mu 0 3 1261 1262 1259
		f 3 1574 1575 -496
		mu 0 3 466 1263 467
		f 3 1576 -856 1577
		mu 0 3 1264 763 762
		f 3 1578 -803 1579
		mu 0 3 1265 720 722
		f 3 1580 1581 1582
		mu 0 3 1266 947 1267
		f 3 -1583 1583 -1480
		mu 0 3 1205 1268 1072
		f 3 1584 1585 1586
		mu 0 3 1269 935 1198
		f 3 -1587 -1467 1587
		mu 0 3 1269 1198 829
		f 3 1588 1589 1590
		mu 0 3 1270 118 1271
		f 3 1591 -1066 1592
		mu 0 3 175 918 920
		f 3 1593 1594 1595
		mu 0 3 1272 1273 1274
		f 3 1596 -1428 1597
		mu 0 3 1275 1173 294
		f 3 1598 1599 1600
		mu 0 3 1276 1277 1278
		f 3 1601 1602 1603
		mu 0 3 805 1276 1279
		f 3 1604 1605 -304
		mu 0 3 291 1280 292
		f 3 1606 1607 1608
		mu 0 3 1281 1282 1280
		f 3 -16 1609 1610
		mu 0 3 16 15 1283
		f 3 1611 -1333 1612
		mu 0 3 1284 1108 1107
		f 3 1613 -253 1614
		mu 0 3 1285 243 242
		f 3 -880 1615 1616
		mu 0 3 781 625 1286
		f 3 -543 1617 1618
		mu 0 3 508 507 1287
		f 3 1619 1620 -65
		mu 0 3 60 1288 58
		f 3 1621 1622 1623
		mu 0 3 1289 1290 1291
		f 3 1624 1625 1626
		mu 0 3 1292 1293 1294
		f 3 1627 1628 1629
		mu 0 3 1295 1296 1297
		f 3 -988 1630 1631
		mu 0 3 858 859 855
		f 3 1632 1633 1634
		mu 0 3 3 1298 1299
		f 3 1635 1636 -1464
		mu 0 3 1197 1300 1195
		f 3 1637 1638 -1341
		mu 0 3 1114 1301 1115
		f 3 1639 1640 -1451
		mu 0 3 901 1302 1187
		f 3 1641 1642 1643
		mu 0 3 1303 1166 1304
		f 3 1644 1645 1646
		mu 0 3 1305 1306 1307
		f 3 1647 1648 1649
		mu 0 3 1301 1308 1309
		f 3 1650 1651 -445
		mu 0 3 415 1310 416
		f 3 -218 1652 1653
		mu 0 3 211 210 1311
		f 3 1654 -859 1655
		mu 0 3 493 496 764
		f 3 1656 -962 1657
		mu 0 3 218 838 840
		f 3 1658 1659 1660
		mu 0 3 767 1312 584
		f 3 1661 1662 -746
		mu 0 3 678 1313 679
		f 3 1663 1664 -277
		mu 0 3 265 1314 266
		f 3 1665 1666 1667
		mu 0 3 1315 1316 74
		f 3 1668 1669 -1666
		mu 0 3 1315 1317 1316
		f 3 1670 1671 1672
		mu 0 3 1318 1319 1320
		f 3 1673 1674 1675
		mu 0 3 1320 1321 770
		f 3 1676 1677 1678
		mu 0 3 1322 1323 414
		f 3 1679 1680 -1030
		mu 0 3 894 1324 892
		f 3 1681 1682 -1383
		mu 0 3 551 1325 549
		f 3 1683 1684 1685
		mu 0 3 178 1326 556
		f 3 1686 1687 1688
		mu 0 3 1327 1328 1329
		f 3 1689 1690 -998
		mu 0 3 866 1329 867
		f 3 1691 1692 -1269
		mu 0 3 1066 306 1067
		f 3 -1054 1693 1694
		mu 0 3 911 910 1330
		f 3 1695 1696 1697
		mu 0 3 1331 1332 584
		f 3 1698 1699 1700
		mu 0 3 1333 599 1332
		f 3 1701 1702 1703
		mu 0 3 1334 1335 196
		f 3 -339 1704 1705
		mu 0 3 207 310 1297
		f 3 -1013 1706 1707
		mu 0 3 877 879 555
		f 3 1708 1709 1710
		mu 0 3 1336 1337 1338
		f 3 -344 1711 -278
		mu 0 3 266 329 264
		f 3 1712 1713 1714
		mu 0 3 1339 530 35
		f 3 -597 1715 1716
		mu 0 3 302 553 1340
		f 3 1717 1718 -417
		mu 0 3 390 1341 391
		f 3 1719 1720 1721
		mu 0 3 1342 1343 1344
		f 3 1722 1723 1724
		mu 0 3 1345 1346 1347
		f 3 1725 1726 1727
		mu 0 3 1348 1349 1350
		f 3 1728 1729 1730
		mu 0 3 880 1350 1351
		f 3 1731 1732 1733
		mu 0 3 1352 1353 1347
		f 3 -1732 1734 1735
		mu 0 3 1353 1352 1354
		f 3 -1728 -1729 1736
		mu 0 3 1348 1350 880
		f 3 1737 1738 1739
		mu 0 3 1355 1356 146
		f 3 1740 -68 1741
		mu 0 3 961 1357 1358
		f 3 1742 1743 -1741
		mu 0 3 961 1359 1357
		f 3 1744 -1717 1745
		mu 0 3 1360 302 1340
		f 3 -1738 1746 1747
		mu 0 3 1356 1355 1361
		f 3 -845 1748 1749
		mu 0 3 752 754 1362
		f 3 -1332 1750 1751
		mu 0 3 1107 1106 1362
		f 3 1752 1753 1754
		mu 0 3 1363 1364 862
		f 3 1755 -1242 1756
		mu 0 3 860 1046 1045
		f 3 1757 1758 1759
		mu 0 3 1365 1366 949
		f 3 1760 -1760 1761
		mu 0 3 1291 1365 949
		f 3 -118 1762 1763
		mu 0 3 112 111 1038
		f 3 -1764 1764 1765
		mu 0 3 112 1038 1367
		f 3 1766 1767 1768
		mu 0 3 1368 507 1369
		f 3 1769 1770 -1768
		mu 0 3 507 1370 1369
		f 3 1771 -439 1772
		mu 0 3 1371 410 409
		f 3 1773 1774 -1238
		mu 0 3 1042 1372 1043
		f 3 1775 1776 -829
		mu 0 3 739 1373 737
		f 3 1777 1778 1779
		mu 0 3 1374 1375 1376
		f 3 1780 -347 1781
		mu 0 3 1377 331 35
		f 3 1782 1783 -1735
		mu 0 3 1352 1378 1354
		f 3 1784 1785 1786
		mu 0 3 1379 1380 1381
		f 3 1787 1788 -128
		mu 0 3 120 1382 121
		f 3 1789 1790 1791
		mu 0 3 1383 1384 1062
		f 3 1792 1793 1794
		mu 0 3 1385 968 1386
		f 3 1795 1796 1797
		mu 0 3 1387 1388 1389
		f 3 1798 -1796 1799
		mu 0 3 1390 1388 1387
		f 3 1800 1801 1802
		mu 0 3 1391 1392 1393
		f 3 1803 1804 1805
		mu 0 3 1074 1394 1392
		f 3 1806 1807 1808
		mu 0 3 1395 1396 1081
		f 3 1809 1810 1811
		mu 0 3 1397 1398 1399
		f 3 1812 1813 1814
		mu 0 3 1400 1401 1402
		f 3 -197 1815 1816
		mu 0 3 190 189 1403
		f 3 1817 1818 1819
		mu 0 3 212 505 1404
		f 3 -1818 1820 1821
		mu 0 3 505 212 1405
		f 3 1822 1823 1824
		mu 0 3 1406 983 1407
		f 3 1825 1826 1827
		mu 0 3 1113 1232 1408
		f 3 1828 1829 1830
		mu 0 3 358 1409 1410
		f 3 -1239 1831 1832
		mu 0 3 1041 1043 926
		f 3 1833 1834 1835
		mu 0 3 1411 943 1365
		f 3 1836 1837 1838
		mu 0 3 1412 1413 3
		f 3 1839 1840 1841
		mu 0 3 1310 1414 1309
		f 3 1842 -1841 1843
		mu 0 3 1415 1309 1414
		f 3 1844 -1808 1845
		mu 0 3 733 1081 1396
		f 3 1846 1847 1848
		mu 0 3 1416 1417 1418
		f 3 -261 1849 1850
		mu 0 3 248 250 1419
		f 3 1851 -74 1852
		mu 0 3 1420 71 70
		f 3 1853 -1389 1854
		mu 0 3 1421 847 1144
		f 3 1855 -1854 1856
		mu 0 3 1422 847 1421
		f 3 1857 1858 1859
		mu 0 3 339 409 1423
		f 3 -1040 1860 1861
		mu 0 3 902 683 285
		f 3 1862 1863 1864
		mu 0 3 1065 1424 1425
		f 3 1865 -624 1866
		mu 0 3 1426 574 576
		f 3 1867 -1325 1868
		mu 0 3 1427 1101 752
		f 3 1869 1870 1871
		mu 0 3 1428 1429 1427
		f 3 1872 1873 1874
		mu 0 3 973 1430 1431
		f 3 1875 1876 1877
		mu 0 3 1431 1146 1432
		f 3 1878 1879 1880
		mu 0 3 604 1433 1434
		f 3 1881 1882 -279
		mu 0 3 267 1435 268
		f 3 1883 1884 -1080
		mu 0 3 930 1436 928
		f 3 1885 1886 1887
		mu 0 3 1437 1438 1439
		f 3 1888 1889 1890
		mu 0 3 1440 1441 1442
		f 3 1891 1892 1893
		mu 0 3 1442 321 1443
		f 3 1894 1895 1896
		mu 0 3 288 1444 1445
		f 3 1897 1898 1899
		mu 0 3 1446 1447 179
		f 3 -602 -1685 1900
		mu 0 3 557 556 1326
		f 3 -195 1901 1902
		mu 0 3 185 187 1448
		f 3 -1898 1903 1904
		mu 0 3 1447 1446 1445
		f 3 1905 1906 -1797
		mu 0 3 1388 1449 1389
		f 3 1907 -639 1908
		mu 0 3 1450 590 589
		f 3 1909 1910 1911
		mu 0 3 589 1128 1127
		f 3 1912 1913 1914
		mu 0 3 1451 400 1452
		f 3 1915 1916 -984
		mu 0 3 856 1453 857
		f 3 1917 1918 1919
		mu 0 3 833 1454 1455
		f 3 1920 1921 1922
		mu 0 3 1456 1457 883
		f 3 1923 1924 1925
		mu 0 3 123 1458 1459
		f 3 1926 1927 1928
		mu 0 3 1460 524 123
		f 3 -387 1929 1930
		mu 0 3 368 367 1461
		f 3 1931 1932 -722
		mu 0 3 657 661 658
		f 3 1933 -518 1934
		mu 0 3 1462 486 485
		f 3 -873 1935 -1512
		mu 0 3 704 776 1226
		f 3 1936 1937 1938
		mu 0 3 611 172 1463
		f 3 1939 -1937 -664
		mu 0 3 610 172 611
		f 3 -728 1940 -1037
		mu 0 3 663 662 900
		f 3 -1297 1941 1942
		mu 0 3 662 1085 1464
		f 3 1943 1944 1945
		mu 0 3 451 577 1465
		f 3 1946 1947 1948
		mu 0 3 1466 1467 967
		f 3 -350 1949 1950
		mu 0 3 334 333 1415
		f 3 1951 1952 -1090
		mu 0 3 936 1468 937
		f 3 -449 1953 1954
		mu 0 3 420 419 353
		f 3 1955 1956 1957
		mu 0 3 353 441 1469
		f 3 1958 1959 1960
		mu 0 3 1252 747 1470
		f 3 1961 -840 1962
		mu 0 3 744 747 749
		f 3 -1097 1963 1964
		mu 0 3 942 941 1471
		f 3 1965 1966 -1479
		mu 0 3 1204 1472 1205
		f 3 1967 1968 1969
		mu 0 3 1473 1474 1475
		f 3 1970 -1365 1971
		mu 0 3 1134 1131 1130
		f 3 1972 1973 -853
		mu 0 3 760 702 761
		f 3 1974 1975 1976
		mu 0 3 1236 1476 1477
		f 3 1977 1978 1979
		mu 0 3 473 1478 1479
		f 3 -1864 1980 1981
		mu 0 3 1425 1424 390
		f 3 1982 1983 -112
		mu 0 3 105 1480 106
		f 3 1984 1985 -273
		mu 0 3 261 1481 262
		f 3 -1183 1986 1987
		mu 0 3 1001 1002 1482
		f 3 -202 1988 1989
		mu 0 3 195 194 664
		f 3 1990 1991 1992
		mu 0 3 1483 1484 1399
		f 3 1993 1994 1995
		mu 0 3 1399 1485 870
		f 3 1996 1997 1998
		mu 0 3 1486 1487 1488
		f 3 1999 2000 2001
		mu 0 3 1489 1490 1089
		f 3 2002 -580 2003
		mu 0 3 1491 539 135
		f 3 2004 2005 -1686
		mu 0 3 556 1492 178
		f 3 -12 2006 2007
		mu 0 3 1493 1494 1495
		f 3 2008 2009 2010
		mu 0 3 1496 1497 1292
		f 3 -731 2011 2012
		mu 0 3 666 665 1498
		f 3 2013 2014 2015
		mu 0 3 899 1499 665
		f 3 2016 2017 2018
		mu 0 3 1500 1501 1502
		f 3 -1804 2019 2020
		mu 0 3 1394 1074 597
		f 3 2021 -550 2022
		mu 0 3 1503 511 513
		f 3 2023 2024 -581
		mu 0 3 540 1504 541
		f 3 -1589 2025 2026
		mu 0 3 118 1270 235
		f 3 -243 -1247 -2027
		mu 0 3 235 234 118
		f 3 2027 2028 -905
		mu 0 3 796 1505 647
		f 3 2029 2030 2031
		mu 0 3 1506 798 513
		f 3 -101 2032 2033
		mu 0 3 95 94 1507
		f 3 2034 2035 -2033
		mu 0 3 94 1508 1507
		f 3 2036 -1561 2037
		mu 0 3 1509 1255 1256
		f 3 2038 2039 -45
		mu 0 3 41 1510 39
		f 3 2040 2041 2042
		mu 0 3 1511 1054 1512
		f 3 -465 2043 2044
		mu 0 3 433 435 1513
		f 3 -783 2045 2046
		mu 0 3 708 707 1514
		f 3 2047 2048 2049
		mu 0 3 1515 223 913
		f 3 2050 -256 2051
		mu 0 3 1516 246 245
		f 3 2052 2053 -740
		mu 0 3 673 1517 674
		f 3 2054 2055 2056
		mu 0 3 1518 1519 1510
		f 3 2057 2058 -1349
		mu 0 3 1118 1520 1119
		f 3 2059 2060 -1594
		mu 0 3 1272 1521 1273
		f 3 -1820 2061 2062
		mu 0 3 212 1404 1522
		f 3 -865 2063 2064
		mu 0 3 768 770 1523
		f 3 -2065 2065 2066
		mu 0 3 768 1523 946
		f 3 2067 2068 -469
		mu 0 3 439 438 440
		f 3 2069 2070 2071
		mu 0 3 1524 1525 1526
		f 3 2072 2073 2074
		mu 0 3 1527 23 1528
		f 3 2075 2076 2077
		mu 0 3 960 1529 613
		f 3 2078 2079 2080
		mu 0 3 1250 199 1530
		f 3 -1049 -1047 2081
		mu 0 3 544 905 906
		f 3 2082 2083 -1214
		mu 0 3 1023 580 1024
		f 3 2084 2085 2086
		mu 0 3 1332 602 580
		f 3 2087 2088 2089
		mu 0 3 427 543 1531
		f 3 -688 2090 2091
		mu 0 3 626 544 1532
		f 3 2092 2093 2094
		mu 0 3 1098 1533 1534
		f 3 2095 2096 2097
		mu 0 3 1535 856 1536
		f 3 2098 2099 2100
		mu 0 3 1537 1532 1538
		f 3 2101 2102 2103
		mu 0 3 1539 1540 244
		f 3 2104 2105 -948
		mu 0 3 827 831 828
		f 3 2106 2107 -2094
		mu 0 3 1533 1541 1534
		f 3 2108 2109 2110
		mu 0 3 1542 1543 1544
		f 3 -450 2111 2112
		mu 0 3 418 420 1545
		f 3 2113 2114 2115
		mu 0 3 880 1546 1547
		f 3 2116 -1014 2117
		mu 0 3 1441 880 371
		f 3 2118 2119 2120
		mu 0 3 1548 1549 538
		f 3 -144 2121 2122
		mu 0 3 134 136 1549
		f 3 2123 2124 2125
		mu 0 3 1550 320 932
		f 3 2126 -333 -2124
		mu 0 3 1550 321 320
		f 3 2127 2128 -710
		mu 0 3 647 1551 402
		f 3 2129 2130 2131
		mu 0 3 541 644 1506
		f 3 -1342 2132 2133
		mu 0 3 1116 1115 1552
		f 3 2134 -442 2135
		mu 0 3 1553 413 412
		f 3 2136 2137 2138
		mu 0 3 1554 1555 634
		f 3 -208 2139 2140
		mu 0 3 201 200 1556
		f 3 2141 -2134 2142
		mu 0 3 1557 1116 1552
		f 3 2143 2144 -268
		mu 0 3 257 1558 258
		f 3 2145 -1063 2146
		mu 0 3 174 916 917
		f 3 2147 -181 -409
		mu 0 3 385 174 173
		f 3 2148 2149 2150
		mu 0 3 845 1559 309
		f 3 2151 2152 2153
		mu 0 3 1560 1561 311
		f 3 2154 2155 2156
		mu 0 3 1562 1062 1563
		f 3 2157 2158 2159
		mu 0 3 49 1564 448
		f 3 2160 2161 2162
		mu 0 3 1565 463 1566
		f 3 2163 2164 -2051
		mu 0 3 1516 1567 246
		f 3 2165 2166 -1277
		mu 0 3 1073 1077 1071
		f 3 2167 2168 -1513
		mu 0 3 1226 1071 1225
		f 3 -867 2169 -648
		mu 0 3 240 772 595
		f 3 -2017 2170 2171
		mu 0 3 1501 1500 595
		f 3 2172 2173 2174
		mu 0 3 1568 1569 967
		f 3 2175 2176 2177
		mu 0 3 954 1570 968
		f 3 2178 2179 2180
		mu 0 3 1571 1572 1573
		f 3 2181 2182 2183
		mu 0 3 1489 1574 1571
		f 3 2184 2185 2186
		mu 0 3 1060 1562 1575
		f 3 2187 2188 -76
		mu 0 3 72 925 70
		f 3 2189 2190 2191
		mu 0 3 915 1576 149
		f 3 2192 -141 2193
		mu 0 3 1577 131 133
		f 3 2194 2195 -198
		mu 0 3 190 573 188
		f 3 2196 2197 -1142
		mu 0 3 863 1430 144
		f 3 2198 2199 2200
		mu 0 3 1578 1579 336
		f 3 2201 2202 -608
		mu 0 3 561 1580 336
		f 3 -2140 2203 2204
		mu 0 3 1556 200 1581
		f 3 2205 2206 -529
		mu 0 3 496 1582 382
		f 3 2207 2208 2209
		mu 0 3 1583 954 670
		f 3 -1118 2210 -2209
		mu 0 3 954 338 670
		f 3 2211 2212 2213
		mu 0 3 211 1584 1585
		f 3 -1654 2214 2215
		mu 0 3 211 1311 1586
		f 3 2216 -1436 -1437
		mu 0 3 735 1176 129
		f 3 2217 2218 2219
		mu 0 3 1587 735 1416
		f 3 2220 2221 2222
		mu 0 3 773 1588 1589
		f 3 -1606 2223 2224
		mu 0 3 292 1280 483
		f 3 2225 2226 2227
		mu 0 3 1590 1591 1045
		f 3 2228 2229 -799
		mu 0 3 718 1591 719
		f 3 2230 2231 2232
		mu 0 3 1376 1592 1593
		f 3 2233 2234 -656
		mu 0 3 603 1594 604
		f 3 -1529 2235 2236
		mu 0 3 981 1239 1230
		f 3 2237 2238 -1509
		mu 0 3 1223 1595 1224
		f 3 2239 2240 2241
		mu 0 3 1596 914 1597
		f 3 2242 2243 -1543
		mu 0 3 1248 791 1247
		f 3 2244 2245 2246
		mu 0 3 650 1598 884
		f 3 2247 2248 -238
		mu 0 3 229 1599 230
		f 3 2249 2250 2251
		mu 0 3 1199 1600 205
		f 3 -427 2252 2253
		mu 0 3 397 399 1198
		f 3 2254 2255 2256
		mu 0 3 1601 1602 1603
		f 3 2257 -1042 2258
		mu 0 3 1601 904 903
		f 3 2259 2260 -931
		mu 0 3 454 1604 816
		f 3 2261 2262 2263
		mu 0 3 1605 1606 1607
		f 3 -1658 2264 2265
		mu 0 3 218 840 1608
		f 3 2266 2267 2268
		mu 0 3 1609 1610 1608
		f 3 2269 2270 2271
		mu 0 3 1611 1212 1612
		f 3 2272 2273 -117
		mu 0 3 110 881 108
		f 3 2274 2275 2276
		mu 0 3 790 1091 1613
		f 3 2277 2278 -1234
		mu 0 3 1038 1613 1039
		f 3 2279 2280 2281
		mu 0 3 1118 1208 1614
		f 3 -2280 2282 -1484
		mu 0 3 1208 1118 1209
		f 3 2283 2284 -1801
		mu 0 3 1391 1615 1392
		f 3 2285 2286 2287
		mu 0 3 1616 1617 633
		f 3 2288 -1258 2289
		mu 0 3 1618 1055 1057
		f 3 2290 -262 2291
		mu 0 3 695 252 251
		f 3 2292 2293 2294
		mu 0 3 1619 1165 985
		f 3 2295 -380 2296
		mu 0 3 985 359 361
		f 3 2297 2298 2299
		mu 0 3 522 1075 1620
		f 3 -2298 -1281 -1279
		mu 0 3 1075 522 1076
		f 3 2300 2301 2302
		mu 0 3 1621 36 1622
		f 3 2303 -658 2304
		mu 0 3 1623 1624 1625
		f 3 -979 2305 2306
		mu 0 3 851 852 854
		f 3 2307 2308 2309
		mu 0 3 1626 1627 466
		f 3 -47 2310 2311
		mu 0 3 42 38 1628
		f 3 -41 2312 2313
		mu 0 3 38 37 26
		f 3 -810 2314 2315
		mu 0 3 727 726 1629
		f 3 2316 2317 -2308
		mu 0 3 1626 1630 1627
		f 3 -2315 2318 2319
		mu 0 3 1629 726 1631
		f 3 2320 2321 -813
		mu 0 3 729 1632 726
		f 3 2322 2323 2324
		mu 0 3 288 181 1633
		f 3 -189 2325 -1900
		mu 0 3 179 181 1446
		f 3 2326 2327 -1670
		mu 0 3 1317 810 1316
		f 3 2328 2329 2330
		mu 0 3 1317 1634 67
		f 3 2331 2332 2333
		mu 0 3 1635 1636 1426
		f 3 2334 2335 2336
		mu 0 3 1637 1638 1639
		f 3 2337 2338 2339
		mu 0 3 498 1640 1641
		f 3 2340 2341 2342
		mu 0 3 1642 1516 1640
		f 3 2343 2344 2345
		mu 0 3 909 1643 1637
		f 3 2346 2347 -1260
		mu 0 3 1058 1644 715
		f 3 2348 2349 -531
		mu 0 3 457 498 497
		f 3 -2349 2350 -2338
		mu 0 3 498 457 1640
		f 3 2351 2352 -936
		mu 0 3 819 642 820
		f 3 2353 2354 2355
		mu 0 3 1645 1370 1646
		f 3 2356 2357 2358
		mu 0 3 1647 216 1648
		f 3 2359 2360 2361
		mu 0 3 185 1647 1649
		f 3 2362 2363 2364
		mu 0 3 1650 1651 1652
		f 3 2365 2366 2367
		mu 0 3 1653 642 271
		f 3 -2357 -2360 2368
		mu 0 3 216 1647 185
		f 3 2369 2370 -884
		mu 0 3 783 656 784
		f 3 2371 2372 2373
		mu 0 3 1003 1258 740
		f 3 2374 2375 2376
		mu 0 3 1258 1654 714
		f 3 2377 -2215 2378
		mu 0 3 1655 1586 1311
		f 3 2379 2380 2381
		mu 0 3 1656 378 1657
		f 3 -1291 -1293 2382
		mu 0 3 1080 1082 1083
		f 3 2383 2384 -2383
		mu 0 3 1083 1484 1080
		f 3 2385 2386 -796
		mu 0 3 115 1658 717
		f 3 -1492 2387 2388
		mu 0 3 115 1211 1659
		f 3 -1211 -1209 2389
		mu 0 3 1021 1020 460
		f 3 -2390 2390 2391
		mu 0 3 1021 460 463
		f 3 2392 2393 2394
		mu 0 3 1660 1661 1604
		f 3 2395 2396 2397
		mu 0 3 1662 688 1663
		f 3 2398 2399 2400
		mu 0 3 1664 1665 1010
		f 3 -1488 2401 2402
		mu 0 3 189 974 1666
		f 3 2403 2404 2405
		mu 0 3 1667 1668 1669
		f 3 -2263 2406 2407
		mu 0 3 1607 1606 1670
		f 3 2408 2409 2410
		mu 0 3 1671 1672 1673
		f 3 2411 2412 -2398
		mu 0 3 1663 1671 1662
		f 3 2413 -2204 2414
		mu 0 3 1674 1581 200
		f 3 2415 -210 -605
		mu 0 3 559 200 202
		f 3 2416 2417 2418
		mu 0 3 1008 1675 305
		f 3 -1270 2419 -1268
		mu 0 3 1065 1067 1063
		f 3 2420 2421 2422
		mu 0 3 1050 786 1676
		f 3 2423 2424 2425
		mu 0 3 1677 232 254
		f 3 2426 2427 2428
		mu 0 3 1678 286 1679
		f 3 2429 2430 -1614
		mu 0 3 1285 1680 243
		f 3 2431 2432 2433
		mu 0 3 1681 1015 362
		f 3 2434 2435 2436
		mu 0 3 566 570 1682
		f 3 -1715 -38 2437
		mu 0 3 1339 35 34
		f 3 2438 2439 2440
		mu 0 3 1683 1684 1685
		f 3 2441 2442 2443
		mu 0 3 739 1686 1687
		f 3 2444 2445 2446
		mu 0 3 1688 1370 1689
		f 3 2447 2448 -173
		mu 0 3 165 490 166
		f 3 2449 2450 2451
		mu 0 3 1690 490 1152
		f 3 2452 2453 2454
		mu 0 3 1691 318 1692
		f 3 2455 2456 -692
		mu 0 3 1693 110 1694
		f 3 2457 2458 2459
		mu 0 3 40 1695 1696
		f 3 2460 2461 -66
		mu 0 3 61 1697 62
		f 3 2462 -379 2463
		mu 0 3 826 361 360
		f 3 2464 2465 2466
		mu 0 3 723 988 1698
		f 3 2467 2468 2469
		mu 0 3 1699 242 156
		f 3 -2043 2470 2471
		mu 0 3 1511 1512 156
		f 3 2472 2473 2474
		mu 0 3 1700 135 1701
		f 3 -885 2475 2476
		mu 0 3 655 784 1702
		f 3 2477 2478 2479
		mu 0 3 1703 1704 970
		f 3 2480 2481 2482
		mu 0 3 245 1705 1706
		f 3 2483 2484 2485
		mu 0 3 769 1707 940
		f 3 2486 2487 -1964
		mu 0 3 941 1708 1471
		f 3 2488 2489 2490
		mu 0 3 1709 920 1270
		f 3 2491 2492 -1381
		mu 0 3 594 592 1142
		f 3 2493 2494 2495
		mu 0 3 1710 1711 1712
		f 3 2496 2497 -1702
		mu 0 3 1334 1713 1335
		f 3 2498 2499 -1691
		mu 0 3 1329 1714 867
		f 3 2500 2501 -1065
		mu 0 3 919 1715 920
		f 3 -2498 2502 2503
		mu 0 3 1335 1713 1716
		f 3 -1295 -875 2504
		mu 0 3 1084 662 777
		f 3 2505 2506 2507
		mu 0 3 141 1171 1537
		f 3 -1423 -2506 -1425
		mu 0 3 1169 1171 141
		f 3 2508 -1394 2509
		mu 0 3 494 1149 1148
		f 3 -526 2510 -2509
		mu 0 3 494 493 1149
		f 3 2511 2512 -1824
		mu 0 3 983 1717 1407
		f 3 -295 2513 2514
		mu 0 3 284 283 983
		f 3 2515 2516 2517
		mu 0 3 720 154 1718
		f 3 2518 2519 2520
		mu 0 3 154 1062 1719
		f 3 2521 2522 2523
		mu 0 3 1720 322 373
		f 3 2524 -2254 2525
		mu 0 3 1721 397 1198
		f 3 2526 -353 -1413
		mu 0 3 345 337 336
		f 3 2527 2528 2529
		mu 0 3 1722 1229 1723
		f 3 2530 2531 2532
		mu 0 3 968 159 1724
		f 3 2533 2534 2535
		mu 0 3 1725 159 364
		f 3 2536 2537 2538
		mu 0 3 1223 1723 1239
		f 3 2539 -2530 -2537
		mu 0 3 1223 1722 1723
		f 3 -2104 -254 2540
		mu 0 3 1539 244 243
		f 3 2541 -2541 2542
		mu 0 3 1726 1539 243
		f 3 2543 -99 2544
		mu 0 3 1727 90 92
		f 3 2545 2546 -1541
		mu 0 3 1247 1728 804
		f 3 2547 -1216 2548
		mu 0 3 1220 1023 1025
		f 3 -564 2549 2550
		mu 0 3 271 525 1025
		f 3 2551 -903 2552
		mu 0 3 1729 793 795
		f 3 2553 2554 -909
		mu 0 3 800 795 801
		f 3 2555 2556 2557
		mu 0 3 1730 596 1731
		f 3 2558 2559 2560
		mu 0 3 375 1026 1732
		f 3 2561 2562 -124
		mu 0 3 116 1174 117
		f 3 -808 -508 2563
		mu 0 3 725 478 477
		f 3 2564 2565 -2473
		mu 0 3 1700 1733 135
		f 3 2566 2567 -2566
		mu 0 3 1733 1492 135
		f 3 2568 2569 2570
		mu 0 3 1137 1734 1735
		f 3 2571 2572 -2496
		mu 0 3 1712 1734 1710;
	setAttr ".fc[1000:1499]"
		f 3 2573 2574 -1523
		mu 0 3 1234 679 468
		f 3 -747 2575 2576
		mu 0 3 677 679 1477
		f 3 2577 2578 2579
		mu 0 3 1736 1737 1247
		f 3 2580 2581 2582
		mu 0 3 224 1738 1739
		f 3 -1298 2583 -285
		mu 0 3 273 475 274
		f 3 2584 -1445 2585
		mu 0 3 1740 1181 1183
		f 3 2586 2587 -1170
		mu 0 3 308 1022 465
		f 3 2588 2589 2590
		mu 0 3 1002 1741 206
		f 3 2591 2592 2593
		mu 0 3 1742 550 351
		f 3 2594 2595 2596
		mu 0 3 1743 538 539
		f 3 -1798 2597 2598
		mu 0 3 1387 1389 788
		f 3 -2599 2599 2600
		mu 0 3 1387 788 1744
		f 3 -1944 -841 2601
		mu 0 3 1208 751 750
		f 3 -2602 2602 -2281
		mu 0 3 1208 750 1614
		f 3 2603 2604 2605
		mu 0 3 636 1745 1746
		f 3 2606 2607 2608
		mu 0 3 1551 646 1747
		f 3 2609 -2329 2610
		mu 0 3 1748 1634 1317
		f 3 2611 2612 2613
		mu 0 3 1749 1750 1751
		f 3 2614 2615 2616
		mu 0 3 1752 1753 482
		f 3 2617 -1454 2618
		mu 0 3 1752 501 1190
		f 3 -1328 2619 2620
		mu 0 3 746 1103 612
		f 3 -666 2621 2622
		mu 0 3 612 262 107
		f 3 2623 2624 2625
		mu 0 3 1754 56 41
		f 3 -2625 2626 2627
		mu 0 3 41 56 1755
		f 3 2628 -819 2629
		mu 0 3 1756 732 731
		f 3 -1331 2630 -667
		mu 0 3 612 1105 263
		f 3 -1201 -2432 2631
		mu 0 3 1016 1015 1681
		f 3 2632 -946 -2464
		mu 0 3 360 537 826
		f 3 2633 2634 2635
		mu 0 3 1237 1235 1757
		f 3 2636 2637 2638
		mu 0 3 467 1758 1759
		f 3 2639 2640 -1707
		mu 0 3 879 1337 555
		f 3 -1719 2641 2642
		mu 0 3 391 1341 1760
		f 3 2643 2644 2645
		mu 0 3 563 1129 1761
		f 3 -2201 -2203 2646
		mu 0 3 1578 336 1580
		f 3 2647 -1470 2648
		mu 0 3 341 287 1200
		f 3 -2275 2649 2650
		mu 0 3 1091 790 1762
		f 3 2651 2652 2653
		mu 0 3 1474 1763 1134
		f 3 2654 2655 2656
		mu 0 3 1764 1474 1125
		f 3 -2422 -892 2657
		mu 0 3 1676 786 787
		f 3 2658 -1431 -2562
		mu 0 3 116 164 1174
		f 3 2659 2660 -314
		mu 0 3 301 1765 299
		f 3 -1863 -1267 2661
		mu 0 3 1424 1065 1064
		f 3 2662 2663 2664
		mu 0 3 1766 640 836
		f 3 -1477 2665 2666
		mu 0 3 365 1203 1767
		f 3 -103 2667 2668
		mu 0 3 97 96 1768
		f 3 2669 -94 2670
		mu 0 3 1769 86 88
		f 3 2671 2672 2673
		mu 0 3 799 1505 1770
		f 3 2674 2675 2676
		mu 0 3 1011 1771 1772
		f 3 2677 -1271 2678
		mu 0 3 575 1066 1065
		f 3 -2344 -1055 2679
		mu 0 3 1643 909 911
		f 3 2680 -822 2681
		mu 0 3 1082 734 128
		f 3 -138 2682 2683
		mu 0 3 128 130 170
		f 3 2684 2685 2686
		mu 0 3 698 691 1265
		f 3 2687 2688 -1580
		mu 0 3 722 1773 1265
		f 3 -1502 2689 2690
		mu 0 3 238 1218 1076
		f 3 2691 2692 -248
		mu 0 3 238 122 239
		f 3 2693 2694 2695
		mu 0 3 1423 1774 683
		f 3 -882 2696 2697
		mu 0 3 343 782 1775
		f 3 2698 2699 2700
		mu 0 3 1776 1140 1777
		f 3 2701 2702 2703
		mu 0 3 1293 1778 1140
		f 3 2704 -293 2705
		mu 0 3 1779 279 281
		f 3 2706 2707 2708
		mu 0 3 1780 1781 349
		f 3 2709 2710 2711
		mu 0 3 1246 1244 1782
		f 3 -558 -930 2712
		mu 0 3 521 520 815
		f 3 2713 2714 2715
		mu 0 3 1783 1784 1064
		f 3 2716 2717 -2714
		mu 0 3 1783 1785 1784
		f 3 -970 2718 -2149
		mu 0 3 845 456 1559
		f 3 2719 2720 2721
		mu 0 3 1559 858 1786
		f 3 2722 2723 2724
		mu 0 3 1787 1788 1789
		f 3 2725 -682 2726
		mu 0 3 1790 76 622
		f 3 2727 2728 -1602
		mu 0 3 805 806 1276
		f 3 2729 2730 2731
		mu 0 3 1779 1791 1792
		f 3 -965 2732 2733
		mu 0 3 569 839 1793
		f 3 -617 2734 -2436
		mu 0 3 570 569 1682
		f 3 2735 2736 2737
		mu 0 3 373 1794 398
		f 3 -1708 -600 2738
		mu 0 3 877 555 398
		f 3 2739 -1786 2740
		mu 0 3 1382 1381 1380
		f 3 2741 -436 2742
		mu 0 3 113 408 407
		f 3 -2457 -116 2743
		mu 0 3 1694 110 109
		f 3 2744 2745 -679
		mu 0 3 621 1795 87
		f 3 -1787 2746 2747
		mu 0 3 1379 1381 1796
		f 3 2748 2749 2750
		mu 0 3 1796 357 250
		f 3 -1858 2751 2752
		mu 0 3 409 339 1797
		f 3 2753 -2753 2754
		mu 0 3 1798 409 1797
		f 3 2755 2756 -537
		mu 0 3 502 1799 392
		f 3 2757 2758 2759
		mu 0 3 940 393 1800
		f 3 2760 2761 2762
		mu 0 3 376 1801 1107
		f 3 2763 2764 -1613
		mu 0 3 1107 1305 1284
		f 3 -241 -2424 2765
		mu 0 3 233 232 1677
		f 3 2766 2767 -981
		mu 0 3 233 1802 854
		f 3 2768 2769 2770
		mu 0 3 1803 1804 403
		f 3 2771 -1152 -435
		mu 0 3 406 980 404
		f 3 2772 -193 -2362
		mu 0 3 1649 186 185
		f 3 -2415 -2416 2773
		mu 0 3 1674 200 559
		f 3 2774 2775 2776
		mu 0 3 1805 1806 710
		f 3 2777 -785 2778
		mu 0 3 1807 710 709
		f 3 -1010 2779 2780
		mu 0 3 874 876 1808
		f 3 2781 2782 2783
		mu 0 3 1809 1810 775
		f 3 2784 2785 2786
		mu 0 3 955 958 1811
		f 3 2787 2788 -1072
		mu 0 3 922 927 923
		f 3 2789 -2372 2790
		mu 0 3 742 1258 1003
		f 3 2791 -1186 2792
		mu 0 3 1007 1003 1005
		f 3 2793 2794 -699
		mu 0 3 379 1812 637
		f 3 2795 2796 2797
		mu 0 3 1813 1814 1815
		f 3 2798 -2375 -1562
		mu 0 3 1257 1654 1258
		f 3 -1687 2799 2800
		mu 0 3 1328 1327 1816
		f 3 2801 2802 2803
		mu 0 3 1817 776 1818
		f 3 -1033 2804 2805
		mu 0 3 776 896 1819
		f 3 -49 2806 2807
		mu 0 3 45 44 1346
		f 3 2808 -1712 2809
		mu 0 3 1346 264 329
		f 3 2810 -973 2811
		mu 0 3 1820 846 848
		f 3 2812 2813 2814
		mu 0 3 1821 63 1822
		f 3 2815 2816 2817
		mu 0 3 1823 535 1824
		f 3 2818 2819 2820
		mu 0 3 1825 1826 1528
		f 3 -2804 2821 2822
		mu 0 3 1817 1818 1462
		f 3 2823 2824 2825
		mu 0 3 260 1827 1828
		f 3 2826 2827 2828
		mu 0 3 1826 1829 1830
		f 3 2829 -2700 2830
		mu 0 3 1826 1777 1140
		f 3 -878 2831 2832
		mu 0 3 778 780 666
		f 3 -1943 2833 -1941
		mu 0 3 662 1464 900
		f 3 2834 2835 -2454
		mu 0 3 318 882 1692
		f 3 -1018 -2835 -330
		mu 0 3 317 882 318
		f 3 2836 -1374 2837
		mu 0 3 1135 780 1138
		f 3 2838 -732 -2832
		mu 0 3 780 667 666
		f 3 2839 2840 2841
		mu 0 3 1436 1831 938
		f 3 2842 2843 2844
		mu 0 3 1832 888 999
		f 3 -2166 2845 -1284
		mu 0 3 1077 1073 1068
		f 3 2846 2847 -2246
		mu 0 3 1598 1599 884
		f 3 2848 2849 -1542
		mu 0 3 804 1597 1248
		f 3 -2241 2850 -2850
		mu 0 3 1597 914 1248
		f 3 2851 2852 -1363
		mu 0 3 1128 1833 950
		f 3 2853 2854 2855
		mu 0 3 1833 1834 1835
		f 3 -1843 2856 2857
		mu 0 3 1309 1415 1187
		f 3 -1641 2858 -2858
		mu 0 3 1187 1302 1309
		f 3 -583 2859 2860
		mu 0 3 540 512 520
		f 3 -2860 2861 -928
		mu 0 3 520 512 813
		f 3 2862 2863 2864
		mu 0 3 14 1836 1837
		f 3 2865 2866 2867
		mu 0 3 1838 1839 1837
		f 3 2868 -548 2869
		mu 0 3 446 512 511
		f 3 -2869 -925 -2862
		mu 0 3 512 446 813
		f 3 -634 2870 2871
		mu 0 3 582 584 601
		f 3 -1405 2872 2873
		mu 0 3 1158 1157 1160
		f 3 2874 -1877 2875
		mu 0 3 1840 1432 1146
		f 3 2876 -926 -475
		mu 0 3 445 814 446
		f 3 2877 2878 2879
		mu 0 3 1841 1842 19
		f 3 2880 2881 -32
		mu 0 3 1843 1844 1841
		f 3 -2266 2882 2883
		mu 0 3 218 1608 1332
		f 3 2884 -2085 2885
		mu 0 3 1845 602 1332
		f 3 -2218 2886 -2217
		mu 0 3 735 1587 1176
		f 3 -1963 2887 -835
		mu 0 3 744 749 745
		f 3 -2335 2888 2889
		mu 0 3 1638 1637 1636
		f 3 -2345 2890 2891
		mu 0 3 1637 1643 1846
		f 3 2892 2893 2894
		mu 0 3 1847 1848 474
		f 3 2895 2896 -2586
		mu 0 3 1183 1185 1740
		f 3 2897 2898 -1048
		mu 0 3 627 1170 905
		f 3 2899 2900 2901
		mu 0 3 1849 937 192
		f 3 2902 -2106 -951
		mu 0 3 830 828 831
		f 3 -2190 2903 2904
		mu 0 3 1576 915 1577
		f 3 2905 -591 2906
		mu 0 3 1850 546 548
		f 3 2907 2908 2909
		mu 0 3 1851 1850 1849
		f 3 2910 -963 -616
		mu 0 3 568 841 569
		f 3 2911 -547 2912
		mu 0 3 99 162 510
		f 3 2913 -242 -980
		mu 0 3 853 231 233
		f 3 2914 2915 -499
		mu 0 3 469 102 470
		f 3 -1169 2916 2917
		mu 0 3 990 992 1852
		f 3 2918 2919 2920
		mu 0 3 1741 1852 1853
		f 3 2921 2922 2923
		mu 0 3 1854 1855 1325
		f 3 2924 2925 -2923
		mu 0 3 1855 518 1325
		f 3 -672 2926 -668
		mu 0 3 613 617 614
		f 3 2927 2928 2929
		mu 0 3 617 1856 1857
		f 3 -1089 -590 2930
		mu 0 3 936 548 547
		f 3 2931 -2842 -1094
		mu 0 3 939 1436 938
		f 3 2932 -1722 2933
		mu 0 3 532 1342 1344
		f 3 -1337 2934 2935
		mu 0 3 1109 1111 1428
		f 3 2936 2937 2938
		mu 0 3 1858 1231 1239
		f 3 2939 2940 -2238
		mu 0 3 1223 1859 1595
		f 3 -2844 2941 -1178
		mu 0 3 999 888 1000
		f 3 2942 -1167 -1181
		mu 0 3 1001 991 990
		f 3 2943 -899 -232
		mu 0 3 224 792 222
		f 3 -2944 -2583 2944
		mu 0 3 792 224 1739
		f 3 2945 2946 -2800
		mu 0 3 1327 696 1816
		f 3 2947 -997 2948
		mu 0 3 696 866 865
		f 3 2949 2950 2951
		mu 0 3 1860 633 1861
		f 3 2952 2953 2954
		mu 0 3 1862 1863 993
		f 3 2955 -2544 -90
		mu 0 3 1864 90 1727
		f 3 2956 2957 2958
		mu 0 3 75 1865 1866
		f 3 2959 2960 2961
		mu 0 3 1867 458 1604
		f 3 2962 2963 -532
		mu 0 3 497 1868 458
		f 3 -2729 2964 2965
		mu 0 3 1276 806 1869
		f 3 -2966 2966 2967
		mu 0 3 1276 1869 403
		f 3 -494 2968 -1171
		mu 0 3 465 464 309
		f 3 2969 2970 -2151
		mu 0 3 309 1561 845
		f 3 2971 -199 -1045
		mu 0 3 905 192 191
		f 3 -2899 2972 2973
		mu 0 3 905 1170 1851
		f 3 -1254 2974 2975
		mu 0 3 1054 1053 430
		f 3 2976 2977 -2042
		mu 0 3 1054 1870 1512
		f 3 2978 2979 2980
		mu 0 3 1871 1872 1813
		f 3 2981 2982 -1653
		mu 0 3 210 1873 1311
		f 3 2983 -2270 2984
		mu 0 3 108 1212 1611
		f 3 -2985 2985 -115
		mu 0 3 108 1611 109
		f 3 2986 2987 -226
		mu 0 3 218 653 219
		f 3 -1660 2988 -1698
		mu 0 3 584 1312 1331
		f 3 2989 2990 -1125
		mu 0 3 962 1874 963
		f 3 -2990 2991 2992
		mu 0 3 1874 962 1875
		f 3 2993 -2075 2994
		mu 0 3 1876 1527 1528
		f 3 2995 2996 2997
		mu 0 3 1877 1878 1528
		f 3 2998 2999 3000
		mu 0 3 1295 1786 1879
		f 3 3001 3002 -1444
		mu 0 3 1182 1880 1183
		f 3 3003 3004 3005
		mu 0 3 1881 691 697
		f 3 -3005 -2685 -771
		mu 0 3 697 691 698
		f 3 -481 3006 3007
		mu 0 3 452 451 967
		f 3 3008 -3007 -1946
		mu 0 3 1465 967 451
		f 3 3009 -1008 3010
		mu 0 3 892 875 874
		f 3 3011 3012 -443
		mu 0 3 413 259 414
		f 3 -1455 -538 3013
		mu 0 3 1191 501 392
		f 3 3014 -1459 3015
		mu 0 3 1882 1192 1194
		f 3 3016 3017 3018
		mu 0 3 1883 26 1839
		f 3 3019 -2314 -3017
		mu 0 3 1883 38 26
		f 3 -2048 3020 3021
		mu 0 3 223 1515 1884
		f 3 3022 3023 -231
		mu 0 3 223 1807 221
		f 3 -630 -2083 3024
		mu 0 3 581 580 1023
		f 3 -2170 3025 3026
		mu 0 3 595 772 1885
		f 3 3027 3028 3029
		mu 0 3 1886 1368 1688
		f 3 -3030 3030 3031
		mu 0 3 1886 1688 1887
		f 3 -2141 3032 3033
		mu 0 3 201 1556 1888
		f 3 3034 -2795 3035
		mu 0 3 634 637 1812
		f 3 3036 3037 3038
		mu 0 3 1889 971 1890
		f 3 3039 3040 3041
		mu 0 3 1890 54 1891
		f 3 3042 -2111 3043
		mu 0 3 1892 1542 1544
		f 3 3044 3045 3046
		mu 0 3 1892 265 44
		f 3 3047 3048 3049
		mu 0 3 1893 1894 1895
		f 3 3050 3051 3052
		mu 0 3 1894 1896 593
		f 3 -748 3053 3054
		mu 0 3 471 680 1313
		f 3 3055 3056 3057
		mu 0 3 1314 487 1897
		f 3 3058 3059 -1566
		mu 0 3 323 1252 1259
		f 3 3060 -1961 3061
		mu 0 3 1898 1252 1470
		f 3 -727 3062 3063
		mu 0 3 640 661 837
		f 3 -3064 -958 -2664
		mu 0 3 640 837 836
		f 3 3064 -2307 -2768
		mu 0 3 1802 851 854
		f 3 3065 3066 3067
		mu 0 3 324 256 1899
		f 3 -2733 -960 3068
		mu 0 3 1793 839 838
		f 3 3069 3070 3071
		mu 0 3 220 1900 567
		f 3 3072 -2720 -2719
		mu 0 3 456 858 1559
		f 3 -485 -986 -3073
		mu 0 3 456 455 858
		f 3 -2036 3073 3074
		mu 0 3 1507 1508 808
		f 3 -2034 -3075 3075
		mu 0 3 95 1507 808
		f 3 -2326 -2323 3076
		mu 0 3 1446 181 288
		f 3 -1904 -3077 -1897
		mu 0 3 1445 1446 288
		f 3 -2573 -2569 3077
		mu 0 3 1710 1734 1137
		f 3 3078 3079 -876
		mu 0 3 778 1085 779
		f 3 -2160 3080 -54
		mu 0 3 49 448 50
		f 3 -3081 -480 -625
		mu 0 3 50 448 450
		f 3 3081 3082 3083
		mu 0 3 72 358 1901
		f 3 -376 -3082 -75
		mu 0 3 71 358 72
		f 3 3084 3085 3086
		mu 0 3 1485 1902 1903
		f 3 3087 3088 3089
		mu 0 3 1904 1083 1905
		f 3 -2309 3090 -1575
		mu 0 3 466 1627 1263
		f 3 3091 -113 3092
		mu 0 3 1906 107 106
		f 3 -91 3093 3094
		mu 0 3 83 85 870
		f 3 3095 3096 3097
		mu 0 3 871 1907 1903
		f 3 3098 3099 3100
		mu 0 3 1908 1217 1224
		f 3 3101 -2239 3102
		mu 0 3 1233 1224 1595
		f 3 3103 3104 3105
		mu 0 3 833 1909 1910
		f 3 3106 -3104 -1920
		mu 0 3 1455 1909 833
		f 3 -431 3107 3108
		mu 0 3 403 402 1911
		f 3 -2129 -2609 3109
		mu 0 3 402 1551 1747
		f 3 3110 -711 3111
		mu 0 3 1912 649 648
		f 3 3112 -1921 3113
		mu 0 3 1912 1457 1456
		f 3 3114 3115 3116
		mu 0 3 1913 1717 1914
		f 3 3117 3118 3119
		mu 0 3 1915 1916 1917
		f 3 3120 -224 3121
		mu 0 3 654 217 216
		f 3 -2370 3122 3123
		mu 0 3 656 783 216
		f 3 3124 -1300 3125
		mu 0 3 1918 1086 314
		f 3 3126 -3126 3127
		mu 0 3 1919 1918 314
		f 3 3128 3129 -795
		mu 0 3 716 1920 528
		f 3 -689 -567 3130
		mu 0 3 1921 526 528
		f 3 3131 -1899 3132
		mu 0 3 929 179 1447
		f 3 3133 3134 -1906
		mu 0 3 1388 1029 1449
		f 3 3135 -2072 3136
		mu 0 3 1922 1524 1526
		f 3 3137 3138 3139
		mu 0 3 58 1922 1303
		f 3 -2598 3140 -1222
		mu 0 3 788 1389 1030
		f 3 -1907 3141 -3141
		mu 0 3 1389 1449 1030
		f 3 -3138 3142 -3136
		mu 0 3 1922 58 1524
		f 3 3143 -1151 3144
		mu 0 3 1164 978 979
		f 3 3145 3146 -825
		mu 0 3 509 1287 736
		f 3 3147 3148 3149
		mu 0 3 978 1288 1923
		f 3 3150 -2152 3151
		mu 0 3 1924 1561 1560
		f 3 -967 3152 3153
		mu 0 3 844 843 313
		f 3 -917 3154 3155
		mu 0 3 796 806 1925
		f 3 -2673 -2028 3156
		mu 0 3 1770 1505 796
		f 3 3157 3158 -995
		mu 0 3 143 865 864
		f 3 -770 -2949 -3158
		mu 0 3 143 696 865
		f 3 3159 3160 -2718
		mu 0 3 1785 1926 1784
		f 3 -1693 3161 3162
		mu 0 3 1067 306 1926
		f 3 3163 3164 3165
		mu 0 3 1927 493 1586
		f 3 3166 -1607 3167
		mu 0 3 1586 1282 1281
		f 3 3168 -897 3169
		mu 0 3 1928 789 111
		f 3 3170 -120 3171
		mu 0 3 1929 111 113
		f 3 3172 3173 3174
		mu 0 3 1930 1931 1932
		f 3 3175 3176 3177
		mu 0 3 495 1151 1933
		f 3 -613 -886 3178
		mu 0 3 566 565 125
		f 3 3179 -3179 3180
		mu 0 3 1934 566 125
		f 3 3181 3182 3183
		mu 0 3 1280 1931 1933
		f 3 -2224 -3184 3184
		mu 0 3 483 1280 1933
		f 3 3185 -767 -265
		mu 0 3 254 693 255
		f 3 3186 3187 -3186
		mu 0 3 254 1935 693
		f 3 -615 -3071 3188
		mu 0 3 565 567 1900
		f 3 -719 3189 -2988
		mu 0 3 653 655 219
		f 3 3190 3191 -1385
		mu 0 3 1143 621 1144
		f 3 3192 3193 -2726
		mu 0 3 1790 1936 76
		f 3 3194 3195 3196
		mu 0 3 381 1937 765
		f 3 -3197 -862 3197
		mu 0 3 381 765 767
		f 3 3198 3199 -168
		mu 0 3 160 1938 158
		f 3 3200 3201 3202
		mu 0 3 1203 158 903
		f 3 3203 3204 -160
		mu 0 3 152 1939 153
		f 3 3205 3206 3207
		mu 0 3 719 152 1265
		f 3 3208 -3045 -3044
		mu 0 3 1544 265 1892
		f 3 3209 -520 3210
		mu 0 3 1153 488 487
		f 3 3211 -204 -1703
		mu 0 3 1335 194 196
		f 3 -2504 3212 -3212
		mu 0 3 1335 1716 194
		f 3 -1805 3213 -1802
		mu 0 3 1392 1394 1393
		f 3 3214 3215 3216
		mu 0 3 1940 1019 596
		f 3 3217 3218 3219
		mu 0 3 1941 1188 1189
		f 3 -729 3220 3221
		mu 0 3 664 663 1942
		f 3 3222 3223 -737
		mu 0 3 671 1062 672
		f 3 3224 -2520 -3223
		mu 0 3 671 1719 1062
		f 3 -1672 3225 -1674
		mu 0 3 1320 1319 1321
		f 3 3226 3227 3228
		mu 0 3 600 1321 1159
		f 3 3229 3230 -2144
		mu 0 3 257 1552 1558
		f 3 -3099 3231 3232
		mu 0 3 1217 1908 1558
		f 3 -1550 3233 -1545
		mu 0 3 1249 431 545
		f 3 3234 -1253 3235
		mu 0 3 1943 1053 1052
		f 3 3236 3237 3238
		mu 0 3 630 1944 995
		f 3 3239 3240 3241
		mu 0 3 1616 1862 1945
		f 3 3242 3243 -1128
		mu 0 3 965 1946 966
		f 3 3244 3245 3246
		mu 0 3 1946 1724 1947
		f 3 3247 3248 -2098
		mu 0 3 1536 1948 1535
		f 3 3249 -309 3250
		mu 0 3 1948 297 296
		f 3 3251 3252 -1651
		mu 0 3 415 334 1310
		f 3 -1567 -351 -3252
		mu 0 3 415 332 334
		f 3 3253 -2184 3254
		mu 0 3 1486 1489 1571
		f 3 3255 -2000 -3254
		mu 0 3 1486 1490 1489
		f 3 3256 3257 3258
		mu 0 3 1949 1950 1341
		f 3 3259 3260 -3258
		mu 0 3 1950 1951 1341
		f 3 3261 -1290 3262
		mu 0 3 1416 1082 1081
		f 3 -1847 -3263 3263
		mu 0 3 1417 1416 1081
		f 3 3264 -1891 -1894
		mu 0 3 1443 1440 1442
		f 3 -1187 3265 3266
		mu 0 3 743 1006 1443
		f 3 3267 3268 -1163
		mu 0 3 488 1952 469
		f 3 -2448 3269 -2451
		mu 0 3 490 165 1152
		f 3 3270 3271 -1507
		mu 0 3 898 1222 1216
		f 3 3272 3273 -1034
		mu 0 3 897 337 898
		f 3 -3067 -266 3274
		mu 0 3 1899 256 255
		f 3 3275 3276 -1688
		mu 0 3 1328 325 1329
		f 3 3277 3278 3279
		mu 0 3 1847 1479 1953
		f 3 3280 -3280 3281
		mu 0 3 1954 1847 1953
		f 3 -18 3282 3283
		mu 0 3 15 17 1955
		f 3 -1610 3284 3285
		mu 0 3 1283 15 1956
		f 3 -696 3286 -2604
		mu 0 3 636 635 1745
		f 3 3287 3288 3289
		mu 0 3 635 379 1871
		f 3 3290 -498 3291
		mu 0 3 854 466 468
		f 3 3292 -2310 -3291
		mu 0 3 854 1626 466
		f 3 3293 3294 3295
		mu 0 3 1752 1957 1958
		f 3 -3295 3296 3297
		mu 0 3 1958 1957 502
		f 3 3298 3299 -1879
		mu 0 3 604 1959 1433
		f 3 3300 -2232 3301
		mu 0 3 1960 1593 1592
		f 3 3302 -1280 3303
		mu 0 3 1500 1074 1076
		f 3 3304 -3303 -2019
		mu 0 3 1502 1074 1500
		f 3 3305 3306 3307
		mu 0 3 1277 1804 1961
		f 3 3308 -1155 3309
		mu 0 3 1804 983 982
		f 3 3310 3311 -2064
		mu 0 3 770 1962 1523
		f 3 -3311 3312 3313
		mu 0 3 1962 770 771
		f 3 -2127 3314 3315
		mu 0 3 321 1550 1963
		f 3 3316 -3316 3317
		mu 0 3 1177 321 1963
		f 3 3318 3319 -2992
		mu 0 3 962 1876 1875
		f 3 -1556 3320 3321
		mu 0 3 0 1253 1964
		f 3 3322 -1982 3323
		mu 0 3 1965 1425 390
		f 3 3324 3325 3326
		mu 0 3 1966 1426 1965
		f 3 3327 3328 3329
		mu 0 3 1967 1463 1968
		f 3 -2553 3330 3331
		mu 0 3 1729 795 1969
		f 3 -569 3332 3333
		mu 0 3 396 529 1459
		f 3 -2389 3334 3335
		mu 0 3 115 1659 1970
		f 3 3336 -911 3337
		mu 0 3 611 800 802
		f 3 -3338 -1067 -675
		mu 0 3 611 802 619
		f 3 -1194 -2677 3338
		mu 0 3 1009 1011 1772
		f 3 -1050 3339 3340
		mu 0 3 907 515 1009
		f 3 3341 3342 -733
		mu 0 3 667 335 665
		f 3 3343 -354 -3273
		mu 0 3 897 335 337
		f 3 3344 3345 3346
		mu 0 3 1971 272 1972
		f 3 3347 -1776 3348
		mu 0 3 1973 1373 739
		f 3 3349 3350 -1486
		mu 0 3 686 1683 1210
		f 3 3351 3352 -757
		mu 0 3 685 531 686
		f 3 -659 3353 3354
		mu 0 3 69 605 1974
		f 3 3355 3356 -1460
		mu 0 3 811 1975 53
		f 3 3357 3358 3359
		mu 0 3 1976 1509 1844
		f 3 -2882 3360 -2878
		mu 0 3 1841 1844 1842
		f 3 3361 3362 -3037
		mu 0 3 1889 1977 971
		f 3 -2302 3363 3364
		mu 0 3 1978 1979 1980
		f 3 -974 -105 3365
		mu 0 3 849 96 98
		f 3 -1857 3366 3367
		mu 0 3 1422 1421 1981
		f 3 3368 3369 3370
		mu 0 3 1982 606 1983
		f 3 3371 -3369 3372
		mu 0 3 1984 606 1982
		f 3 3373 3374 3375
		mu 0 3 1985 1981 1986
		f 3 -3367 3376 3377
		mu 0 3 1981 1421 997
		f 3 3378 -1667 3379
		mu 0 3 1750 74 1316
		f 3 3380 -3379 -2612
		mu 0 3 1749 74 1750
		f 3 3381 -87 3382
		mu 0 3 1987 82 81
		f 3 3383 -3376 3384
		mu 0 3 996 1985 1986
		f 3 -1236 3385 3386
		mu 0 3 1038 1040 1988
		f 3 3387 3388 3389
		mu 0 3 1989 1041 1990
		f 3 3390 3391 -2953
		mu 0 3 1862 1991 1863
		f 3 -3382 3392 3393
		mu 0 3 82 1987 1863
		f 3 3394 3395 3396
		mu 0 3 1992 1993 1040
		f 3 3397 3398 -3397
		mu 0 3 1040 1042 1992
		f 3 -2294 3399 -2296
		mu 0 3 985 1165 359
		f 3 -171 3400 -1150
		mu 0 3 161 163 979
		f 3 3401 3402 -2680
		mu 0 3 911 1066 1643
		f 3 -1695 3403 -3402
		mu 0 3 911 1330 1066
		f 3 -2354 3404 3405
		mu 0 3 1370 1645 820
		f 3 3406 -938 3407
		mu 0 3 377 821 820
		f 3 -2630 3408 3409
		mu 0 3 1756 731 1100
		f 3 -1807 3410 3411
		mu 0 3 1396 1395 1397
		f 3 -2885 3412 -655
		mu 0 3 602 1845 603
		f 3 -2234 3413 3414
		mu 0 3 1594 603 1994
		f 3 3415 -2486 -1095
		mu 0 3 214 769 940
		f 3 3416 3417 -221
		mu 0 3 213 1320 214
		f 3 3418 3419 3420
		mu 0 3 1995 1069 1996
		f 3 3421 3422 3423
		mu 0 3 1918 1088 1997
		f 3 -2108 3424 3425
		mu 0 3 1534 1541 203
		f 3 -3248 3426 3427
		mu 0 3 1948 1536 1998
		f 3 3428 3429 3430
		mu 0 3 1999 1605 2000
		f 3 3431 3432 3433
		mu 0 3 2001 1014 2002
		f 3 3434 -927 3435
		mu 0 3 442 813 814
		f 3 -3435 3436 -929
		mu 0 3 813 442 815
		f 3 3437 -2049 -230
		mu 0 3 222 913 223
		f 3 -3438 -898 3438
		mu 0 3 913 222 791
		f 3 -502 3439 3440
		mu 0 3 473 472 2003
		f 3 3441 3442 3443
		mu 0 3 2004 390 1765
		f 3 3444 -2572 3445
		mu 0 3 2005 1734 1712
		f 3 3446 3447 -2497
		mu 0 3 1334 327 1713
		f 3 -869 3448 3449
		mu 0 3 774 773 2006
		f 3 3450 3451 3452
		mu 0 3 2007 2008 1035
		f 3 3453 -1704 3454
		mu 0 3 1297 1334 196
		f 3 3455 3456 -3454
		mu 0 3 1297 2009 1334
		f 3 3457 -468 -2068
		mu 0 3 439 436 438
		f 3 3458 3459 -452
		mu 0 3 422 418 423
		f 3 -2290 3460 3461
		mu 0 3 1618 1057 252
		f 3 -1551 3462 -1259
		mu 0 3 714 252 1058
		f 3 -1495 3463 -1035
		mu 0 3 898 1213 899
		f 3 3464 -2859 3465
		mu 0 3 2010 1309 1302
		f 3 -2978 3466 3467
		mu 0 3 1512 1870 2011
		f 3 3468 3469 -2255
		mu 0 3 1601 1051 1602
		f 3 -1497 3470 3471
		mu 0 3 1213 1214 1301
		f 3 -1650 -3465 3472
		mu 0 3 1301 1309 2010
		f 3 3473 -1990 3474
		mu 0 3 1482 195 664
		f 3 3475 -3475 -3222
		mu 0 3 1942 1482 664
		f 3 3476 3477 3478
		mu 0 3 2012 1754 1696
		f 3 -1124 -1742 3479
		mu 0 3 959 961 1358
		f 3 -2450 3480 -523
		mu 0 3 490 1690 491
		f 3 -2110 3481 3482
		mu 0 3 1544 1543 2013
		f 3 3483 -61 -2624
		mu 0 3 1754 57 56
		f 3 -3477 -2461 -3484
		mu 0 3 1754 2012 57
		f 3 -3482 3484 3485
		mu 0 3 2013 1543 491
		f 3 3486 -1955 -511
		mu 0 3 480 420 353
		f 3 3487 3488 3489
		mu 0 3 2014 8 1121
		f 3 -1870 3490 3491
		mu 0 3 1429 1428 8
		f 3 3492 3493 -2575
		mu 0 3 679 680 468
		f 3 -3054 -3493 -1663
		mu 0 3 1313 680 679
		f 3 3494 3495 -1925
		mu 0 3 1920 1970 2015
		f 3 3496 -3496 -3335
		mu 0 3 1659 2015 1970
		f 3 3497 3498 3499
		mu 0 3 2016 1810 893
		f 3 -1029 3500 3501
		mu 0 3 894 893 2017
		f 3 3502 3503 -2388
		mu 0 3 1211 139 1659
		f 3 -3334 -3497 -3504
		mu 0 3 139 2015 1659
		f 3 -3455 3504 -1706
		mu 0 3 1297 196 207
		f 3 -215 -3505 3505
		mu 0 3 208 207 196
		f 3 3506 3507 3508
		mu 0 3 2018 54 2019
		f 3 3509 3510 -1634
		mu 0 3 1298 1195 1299
		f 3 3511 3512 3513
		mu 0 3 2020 2021 2022
		f 3 3514 3515 -3512
		mu 0 3 2023 2024 2025
		f 3 3516 3517 -1950
		mu 0 3 333 1468 1415
		f 3 3518 -3518 3519
		mu 0 3 1189 1415 1468
		f 3 3520 -2724 3521
		mu 0 3 77 1789 1788
		f 3 3522 -1856 -3522
		mu 0 3 2026 847 1422
		f 3 3523 3524 -1481
		mu 0 3 1206 1072 138
		f 3 3525 3526 -1276
		mu 0 3 1072 230 1073
		f 3 3527 3528 3529
		mu 0 3 1463 2027 1969
		f 3 3530 -1939 -3530
		mu 0 3 1969 611 1463
		f 3 3531 -1482 3532
		mu 0 3 230 1206 137
		f 3 -3526 -3524 -3532
		mu 0 3 230 1072 1206
		f 3 -950 -1469 3533
		mu 0 3 827 829 1199
		f 3 3534 -211 -3425
		mu 0 3 1541 204 203
		f 3 -2427 3535 3536
		mu 0 3 286 1678 1285
		f 3 -165 -298 3537
		mu 0 3 155 157 286
		f 3 3538 3539 -933
		mu 0 3 817 2000 706
		f 3 3540 -2412 3541
		mu 0 3 706 1671 1663
		f 3 -1112 3542 3543
		mu 0 3 949 951 2028
		f 3 3544 3545 3546
		mu 0 3 2029 2030 2028
		f 3 3547 3548 3549
		mu 0 3 736 507 738
		f 3 -3548 -3147 -1618
		mu 0 3 507 736 1287;
	setAttr ".fc[1500:1999]"
		f 3 3550 3551 3552
		mu 0 3 1549 126 1701
		f 3 3553 -2475 3554
		mu 0 3 1702 1700 1701
		f 3 3555 -1016 3556
		mu 0 3 883 881 317
		f 3 -712 3557 -3557
		mu 0 3 317 649 883
		f 3 -2855 3558 3559
		mu 0 3 1835 1834 1139
		f 3 -2998 -2820 3560
		mu 0 3 1877 1528 1826
		f 3 -2325 3561 -301
		mu 0 3 288 1633 289
		f 3 3562 3563 -1472
		mu 0 3 289 781 1201
		f 3 -1165 3564 3565
		mu 0 3 787 989 164
		f 3 -2658 -3566 3566
		mu 0 3 1676 787 164
		f 3 3567 3568 3569
		mu 0 3 1867 1924 842
		f 3 3570 -488 -2960
		mu 0 3 1867 459 458
		f 3 3571 -827 3572
		mu 0 3 839 738 737
		f 3 -961 3573 3574
		mu 0 3 840 839 1376
		f 3 -896 3575 -1763
		mu 0 3 111 790 1038
		f 3 -3576 -2277 -2278
		mu 0 3 1038 790 1613
		f 3 3576 3577 3578
		mu 0 3 1554 636 2031
		f 3 -3577 -2139 -697
		mu 0 3 636 1554 634
		f 3 3579 -395 -2523
		mu 0 3 322 371 373
		f 3 -1890 -2118 3580
		mu 0 3 1442 1441 371
		f 3 3581 3582 3583
		mu 0 3 1289 1140 2032
		f 3 -3545 3584 3585
		mu 0 3 2030 2029 585
		f 3 3586 3587 -2501
		mu 0 3 919 1714 1715
		f 3 3588 3589 3590
		mu 0 3 694 234 1715
		f 3 3591 3592 -2640
		mu 0 3 879 1951 1337
		f 3 -1012 3593 3594
		mu 0 3 879 878 2033
		f 3 3595 -2823 3596
		mu 0 3 2034 1817 1462
		f 3 -2168 3597 3598
		mu 0 3 1071 1226 227
		f 3 -642 3599 -2493
		mu 0 3 592 479 1142
		f 3 -2593 -596 3600
		mu 0 3 351 550 552
		f 3 3601 -2672 -907
		mu 0 3 798 1505 799
		f 3 -3602 -2030 3602
		mu 0 3 1505 798 1506
		f 3 3603 3604 -857
		mu 0 3 763 330 760
		f 3 -1975 3605 3606
		mu 0 3 1476 1236 760
		f 3 -2632 3607 3608
		mu 0 3 1016 1681 360
		f 3 -1203 -3609 3609
		mu 0 3 1017 1016 360
		f 3 3610 -3528 3611
		mu 0 3 2035 2027 1463
		f 3 -175 3612 3613
		mu 0 3 168 167 2027
		f 3 -621 -2195 3614
		mu 0 3 571 573 190
		f 3 3615 3616 -1814
		mu 0 3 1401 571 1402
		f 3 3617 3618 3619
		mu 0 3 1011 1665 2036
		f 3 -1193 -2400 -3618
		mu 0 3 1011 1010 1665
		f 3 3620 -1127 3621
		mu 0 3 24 962 964
		f 3 3622 -3621 3623
		mu 0 3 2037 962 24
		f 3 3624 -2482 3625
		mu 0 3 1703 1706 1705
		f 3 3626 3627 3628
		mu 0 3 2038 1380 2039
		f 3 3629 -3264 -1845
		mu 0 3 733 1417 1081
		f 3 -2620 3630 -1329
		mu 0 3 612 1103 1104
		f 3 -2600 -893 3631
		mu 0 3 1744 788 119
		f 3 3632 -1133 3633
		mu 0 3 675 119 969
		f 3 3634 3635 -1372
		mu 0 3 1136 1475 1134
		f 3 -3636 -1969 -2654
		mu 0 3 1134 1475 1474
		f 3 3636 3637 3638
		mu 0 3 2040 375 2041
		f 3 3639 3640 -3638
		mu 0 3 375 2042 2041
		f 3 -2205 3641 3642
		mu 0 3 1556 1581 1657
		f 3 -2382 -3642 3643
		mu 0 3 1656 1657 1581
		f 3 3644 -2631 3645
		mu 0 3 2043 263 1105
		f 3 3646 -3645 3647
		mu 0 3 2044 263 2043
		f 3 3648 -46 -3354
		mu 0 3 605 2045 1974
		f 3 3649 -3364 -3649
		mu 0 3 1624 1980 1979
		f 3 -3469 3650 -1252
		mu 0 3 1051 1601 157
		f 3 -1862 -299 3651
		mu 0 3 902 285 157
		f 3 -2131 3652 3653
		mu 0 3 1506 644 1551
		f 3 -3653 -708 -2607
		mu 0 3 1551 644 646
		f 3 3654 3655 3656
		mu 0 3 1109 1108 2046
		f 3 -1334 3657 3658
		mu 0 3 1106 1108 1427
		f 3 -2551 3659 -283
		mu 0 3 271 1025 272
		f 3 3660 3661 -280
		mu 0 3 268 1025 269
		f 3 -3154 -325 3662
		mu 0 3 844 313 312
		f 3 -2343 -2351 3663
		mu 0 3 1642 1640 457
		f 3 -3519 3664 -2857
		mu 0 3 1415 1189 1187
		f 3 -1449 -3665 -3219
		mu 0 3 1188 1187 1189
		f 3 3665 3666 3667
		mu 0 3 1898 2047 2048
		f 3 -3666 -3062 3668
		mu 0 3 2047 1898 1470
		f 3 -1701 -2087 3669
		mu 0 3 1333 1332 580
		f 3 3670 -3670 -629
		mu 0 3 579 1333 580
		f 3 3671 -797 3672
		mu 0 3 2049 109 717
		f 3 3673 3674 -3672
		mu 0 3 2049 2050 109
		f 3 3675 -2782 3676
		mu 0 3 1819 1810 1809
		f 3 3677 -3450 3678
		mu 0 3 486 774 2006
		f 3 3679 3680 3681
		mu 0 3 2051 729 2052
		f 3 -2623 3682 3683
		mu 0 3 612 107 2051
		f 3 3684 -2939 3685
		mu 0 3 2053 1858 1239
		f 3 3686 3687 3688
		mu 0 3 2054 2055 1408
		f 3 3689 3690 3691
		mu 0 3 1604 2056 2057
		f 3 3692 -3690 -2961
		mu 0 3 458 2056 1604
		f 3 3693 3694 3695
		mu 0 3 872 1902 2058
		f 3 3696 3697 -3085
		mu 0 3 1485 2059 1902
		f 3 3698 -2810 3699
		mu 0 3 1352 1346 329
		f 3 -1724 -3699 -1734
		mu 0 3 1347 1346 1352
		f 3 3700 3701 -3089
		mu 0 3 1083 2060 1905
		f 3 3702 3703 -3695
		mu 0 3 1902 2061 2058
		f 3 -2981 -2798 3704
		mu 0 3 1871 1813 1815
		f 3 3705 3706 -584
		mu 0 3 282 1745 542
		f 3 3707 3708 3709
		mu 0 3 619 803 1508
		f 3 -3709 3710 3711
		mu 0 3 1508 803 2062
		f 3 -2596 3712 -579
		mu 0 3 539 538 136
		f 3 -2120 -2122 -3713
		mu 0 3 538 1549 136
		f 3 3713 3714 -3696
		mu 0 3 2058 619 872
		f 3 3715 -3710 3716
		mu 0 3 2063 619 1508
		f 3 -996 3717 3718
		mu 0 3 863 864 384
		f 3 3719 -1390 -1876
		mu 0 3 1431 384 1146
		f 3 3720 3721 -2564
		mu 0 3 477 2064 725
		f 3 3722 -3722 3723
		mu 0 3 2065 725 2064
		f 3 3724 3725 -2508
		mu 0 3 1537 2066 141
		f 3 3726 -3725 -2101
		mu 0 3 1538 2066 1537
		f 3 3727 -3723 3728
		mu 0 3 2067 725 2065
		f 3 3729 3730 3731
		mu 0 3 2067 1179 2068
		f 3 3732 3733 3734
		mu 0 3 2069 2070 2071
		f 3 3735 3736 3737
		mu 0 3 17 1092 2072
		f 3 3738 3739 -1147
		mu 0 3 976 2073 977
		f 3 3740 3741 -2071
		mu 0 3 1525 440 1526
		f 3 -1137 -373 3742
		mu 0 3 500 356 249
		f 3 -1240 3743 3744
		mu 0 3 1044 500 1591
		f 3 3745 3746 3747
		mu 0 3 1768 526 2074
		f 3 -1177 3748 -1173
		mu 0 3 994 2075 995
		f 3 3749 3750 -2983
		mu 0 3 1873 2076 1311
		f 3 3751 -2379 -3751
		mu 0 3 2076 1655 1311
		f 3 3752 3753 -3673
		mu 0 3 717 1768 2049
		f 3 3754 -3746 -3753
		mu 0 3 717 526 1768
		f 3 3755 3756 3757
		mu 0 3 148 2077 302
		f 3 3758 3759 -1747
		mu 0 3 1355 302 1361
		f 3 -2669 -3748 3760
		mu 0 3 97 1768 2074
		f 3 -1176 3761 3762
		mu 0 3 998 997 97
		f 3 3763 -3080 3764
		mu 0 3 1710 779 1085
		f 3 3765 -2494 -3765
		mu 0 3 1085 1711 1710
		f 3 3766 3767 -2893
		mu 0 3 1847 1453 1848
		f 3 3768 3769 -3440
		mu 0 3 472 296 2003
		f 3 3770 3771 -2963
		mu 0 3 497 2078 1868
		f 3 3772 -3745 3773
		mu 0 3 2079 1044 1591
		f 3 3774 3775 3776
		mu 0 3 1122 348 2080
		f 3 3777 3778 3779
		mu 0 3 2081 348 2082
		f 3 3780 -2906 3781
		mu 0 3 2083 546 1850
		f 3 -1888 3782 3783
		mu 0 3 1437 1439 546
		f 3 -1398 3784 3785
		mu 0 3 294 1151 1148
		f 3 3786 -2061 3787
		mu 0 3 294 1273 1521
		f 3 -343 3788 3789
		mu 0 3 326 328 2009
		f 3 3790 3791 3792
		mu 0 3 1879 2084 2085
		f 3 3793 -2391 3794
		mu 0 3 2086 463 460
		f 3 -2162 -3794 3795
		mu 0 3 1566 463 2086
		f 3 3796 3797 -838
		mu 0 3 747 1251 748
		f 3 -1959 -1554 -3797
		mu 0 3 747 1252 1251
		f 3 3798 -3234 3799
		mu 0 3 2087 545 431
		f 3 -3799 3800 -588
		mu 0 3 545 2087 543
		f 3 -787 3801 3802
		mu 0 3 709 711 1738
		f 3 -2581 -233 3803
		mu 0 3 1738 224 221
		f 3 3804 3805 3806
		mu 0 3 2088 829 2089
		f 3 -176 3807 3808
		mu 0 3 169 168 2088
		f 3 3809 3810 -775
		mu 0 3 701 2090 702
		f 3 3811 3812 3813
		mu 0 3 2091 1738 697
		f 3 -949 3814 3815
		mu 0 3 829 828 133
		f 3 -3806 -3816 3816
		mu 0 3 2089 829 133
		f 3 3817 -3352 3818
		mu 0 3 2092 531 685
		f 3 -756 -3491 3819
		mu 0 3 685 8 1428
		f 3 3820 3821 -2917
		mu 0 3 992 2093 1852
		f 3 -190 3822 3823
		mu 0 3 183 182 992
		f 3 3824 -2547 3825
		mu 0 3 1727 804 1728
		f 3 -3826 3826 -3094
		mu 0 3 85 2094 870
		f 3 3827 -2430 -3536
		mu 0 3 1678 1680 1285
		f 3 3828 3829 3830
		mu 0 3 1201 2095 342
		f 3 -1644 3831 3832
		mu 0 3 1303 1304 1801
		f 3 3833 -2761 -1323
		mu 0 3 59 1801 376
		f 3 -2455 3834 3835
		mu 0 3 1691 1692 2096
		f 3 3836 3837 -956
		mu 0 3 834 2097 369
		f 3 -2026 -2490 3838
		mu 0 3 235 1270 920
		f 3 3839 -244 -3839
		mu 0 3 920 236 235
		f 3 3840 3841 -704
		mu 0 3 642 2098 643
		f 3 3842 3843 3844
		mu 0 3 2097 2099 837
		f 3 -2435 -3180 3845
		mu 0 3 570 566 1934
		f 3 -618 3846 3847
		mu 0 3 568 570 100
		f 3 3848 3849 3850
		mu 0 3 2100 217 766
		f 3 -2989 3851 3852
		mu 0 3 1331 1312 653
		f 3 3853 -3599 -235
		mu 0 3 226 1071 227
		f 3 -1275 3854 -1478
		mu 0 3 1072 1071 1204
		f 3 -1911 3855 -1361
		mu 0 3 1127 1128 2101
		f 3 -2880 3856 -1102
		mu 0 3 30 2101 944
		f 3 3857 3858 3859
		mu 0 3 2048 727 2102
		f 3 3860 3861 3862
		mu 0 3 2103 2104 2105
		f 3 3863 3864 3865
		mu 0 3 2048 2106 2107
		f 3 -3860 3866 3867
		mu 0 3 2048 2102 2108
		f 3 -2425 3868 -3187
		mu 0 3 254 232 1935
		f 3 3869 -240 3870
		mu 0 3 104 232 231
		f 3 3871 -3625 -2480
		mu 0 3 970 1706 1703
		f 3 -534 3872 -1135
		mu 0 3 500 499 970
		f 3 3873 3874 3875
		mu 0 3 1221 1028 2109
		f 3 3876 -2020 -3305
		mu 0 3 1502 597 1074
		f 3 3877 -2483 3878
		mu 0 3 1640 245 1706
		f 3 -2342 -2052 -3878
		mu 0 3 1640 1516 245
		f 3 -1078 3879 -3132
		mu 0 3 929 928 179
		f 3 -1886 3880 3881
		mu 0 3 1438 1437 179
		f 3 -3165 3882 3883
		mu 0 3 1586 493 2110
		f 3 3884 3885 -528
		mu 0 3 495 1930 493
		f 3 -1958 3886 -370
		mu 0 3 353 1469 354
		f 3 3887 3888 3889
		mu 0 3 2111 976 440
		f 3 -1371 -2838 3890
		mu 0 3 1136 1135 1138
		f 3 3891 3892 -2570
		mu 0 3 1734 275 1735
		f 3 -3675 3893 -2744
		mu 0 3 109 2050 1694
		f 3 -2951 -693 -3894
		mu 0 3 1861 633 632
		f 3 3894 3895 -3275
		mu 0 3 255 1329 1899
		f 3 3896 -3895 -766
		mu 0 3 694 1329 255
		f 3 3897 3898 -1803
		mu 0 3 1393 1019 1391
		f 3 -3216 -3898 3899
		mu 0 3 596 1019 1393
		f 3 -2161 3900 -493
		mu 0 3 463 1565 464
		f 3 -3901 3901 -2969
		mu 0 3 464 1565 309
		f 3 3902 -1000 -2578
		mu 0 3 2112 869 868
		f 3 3903 3904 3905
		mu 0 3 1100 2113 2114
		f 3 -2188 3906 3907
		mu 0 3 925 72 1990
		f 3 -3084 3908 -3907
		mu 0 3 72 1901 1990
		f 3 -1902 3909 3910
		mu 0 3 1448 187 557
		f 3 3911 -1540 -603
		mu 0 3 557 560 558
		f 3 3912 3913 -1059
		mu 0 3 912 132 915
		f 3 -1466 3914 -177
		mu 0 3 169 132 167
		f 3 3915 3916 3917
		mu 0 3 1353 1344 2115
		f 3 -1736 3918 3919
		mu 0 3 1353 1354 530
		f 3 -3913 3920 -3915
		mu 0 3 132 912 167
		f 3 -901 3921 3922
		mu 0 3 794 793 1596
		f 3 3923 3924 -1605
		mu 0 3 291 2116 1280
		f 3 3925 3926 -2213
		mu 0 3 1584 1281 1585
		f 3 3927 3928 -887
		mu 0 3 565 655 126
		f 3 -3189 3929 -3928
		mu 0 3 565 1900 655
		f 3 3930 3931 3932
		mu 0 3 1078 432 424
		f 3 -1549 -3932 -461
		mu 0 3 431 424 432
		f 3 3933 -390 3934
		mu 0 3 2117 370 171
		f 3 -1084 3935 3936
		mu 0 3 933 932 171
		f 3 -1039 -1450 3937
		mu 0 3 663 901 1188
		f 3 3938 -3221 -3938
		mu 0 3 1188 1942 663
		f 3 3939 -255 3940
		mu 0 3 2118 242 244
		f 3 -458 3941 3942
		mu 0 3 429 428 2119
		f 3 -179 3943 3944
		mu 0 3 172 171 2120
		f 3 -3329 -1938 3945
		mu 0 3 1968 1463 172
		f 3 3946 3947 -3940
		mu 0 3 2118 1511 242
		f 3 -3948 -2472 -2469
		mu 0 3 242 1511 156
		f 3 3948 -109 -2915
		mu 0 3 469 103 102
		f 3 -3269 3949 -3949
		mu 0 3 469 1952 103
		f 3 3950 -3409 3951
		mu 0 3 1397 1100 731
		f 3 3952 -3904 -3951
		mu 0 3 1397 2113 1100
		f 3 -2133 3953 3954
		mu 0 3 1552 1115 1215
		f 3 -3471 3955 -1639
		mu 0 3 1301 1214 1115
		f 3 3956 -2526 -1586
		mu 0 3 935 1721 1198
		f 3 -335 -2522 3957
		mu 0 3 320 322 1720
		f 3 3958 -2057 3959
		mu 0 3 2121 1518 1510
		f 3 -31 3960 -3018
		mu 0 3 26 28 1839
		f 3 -2202 3961 3962
		mu 0 3 1580 561 1130
		f 3 -3962 3963 3964
		mu 0 3 1130 561 780
		f 3 -2848 -2248 3965
		mu 0 3 884 1599 229
		f 3 -3966 -237 3966
		mu 0 3 884 229 228
		f 3 -2128 3967 -3654
		mu 0 3 1551 647 1506
		f 3 -3603 -3968 -2029
		mu 0 3 1505 1506 647
		f 3 3968 -2180 3969
		mu 0 3 2122 1573 1572
		f 3 -2976 3970 3971
		mu 0 3 1054 430 1572
		f 3 -3583 -2703 3972
		mu 0 3 2032 1140 1778
		f 3 3973 3974 3975
		mu 0 3 1497 1495 1778
		f 3 3976 -3422 3977
		mu 0 3 2123 1088 1918
		f 3 -3978 -3127 3978
		mu 0 3 2123 1918 1919
		f 3 -3341 -3339 3979
		mu 0 3 907 1009 1772
		f 3 3980 -2419 -320
		mu 0 3 307 1008 305
		f 3 -3198 3981 -858
		mu 0 3 381 767 764
		f 3 3982 3983 -1395
		mu 0 3 1149 583 1150
		f 3 3984 3985 -947
		mu 0 3 724 2124 350
		f 3 3986 -3985 3987
		mu 0 3 2125 2124 724
		f 3 -2365 3988 3989
		mu 0 3 1650 1652 2126
		f 3 -3032 3990 3991
		mu 0 3 1886 1887 1686
		f 3 3992 3993 3994
		mu 0 3 988 2127 2125
		f 3 -3995 3995 -2466
		mu 0 3 988 2125 1698
		f 3 -3076 3996 3997
		mu 0 3 95 808 2128
		f 3 -85 3998 -1668
		mu 0 3 74 80 1315
		f 3 3999 -444 -1678
		mu 0 3 1323 412 414
		f 3 4000 4001 4002
		mu 0 3 1260 417 1323
		f 3 -3802 4003 -3813
		mu 0 3 1738 711 697
		f 3 -992 4004 -4004
		mu 0 3 711 862 697
		f 3 4005 -126 -1246
		mu 0 3 1048 116 118
		f 3 -2659 4006 -3567
		mu 0 3 164 116 1676
		f 3 4007 -2121 -577
		mu 0 3 537 1548 538
		f 3 4008 -2633 -3608
		mu 0 3 1681 537 360
		f 3 4009 4010 -1427
		mu 0 3 2129 484 2007
		f 3 -4011 4011 -3451
		mu 0 3 2007 484 2008
		f 3 4012 4013 4014
		mu 0 3 1782 2130 556
		f 3 -4014 4015 -2005
		mu 0 3 556 2130 1492
		f 3 4016 -2136 4017
		mu 0 3 417 1553 412
		f 3 -4018 -4000 -4002
		mu 0 3 417 412 1323
		f 3 4018 -2774 4019
		mu 0 3 186 1674 559
		f 3 4020 -194 -4020
		mu 0 3 559 187 186
		f 3 4021 -1339 4022
		mu 0 3 1558 1113 277
		f 3 4023 -2145 -4023
		mu 0 3 277 258 1558
		f 3 -166 4024 -2535
		mu 0 3 159 158 364
		f 3 -3201 -1476 -4025
		mu 0 3 158 1203 364
		f 3 -863 4025 -2484
		mu 0 3 769 768 1707
		f 3 4026 4027 -1581
		mu 0 3 1266 1708 947
		f 3 4028 4029 4030
		mu 0 3 2131 173 2132
		f 3 -4030 -183 4031
		mu 0 3 2132 173 175
		f 3 -1571 -207 4032
		mu 0 3 906 197 199
		f 3 4033 -4033 -2079
		mu 0 3 1250 906 199
		f 3 -2679 4034 -623
		mu 0 3 575 1065 576
		f 3 -4035 -1865 4035
		mu 0 3 576 1065 1425
		f 3 4036 4037 4038
		mu 0 3 2133 1666 2134
		f 3 -476 -2870 4039
		mu 0 3 447 446 511
		f 3 -1579 -3207 4040
		mu 0 3 720 1265 152
		f 3 -4041 -162 -2516
		mu 0 3 720 152 154
		f 3 -4040 4041 4042
		mu 0 3 447 511 797
		f 3 -2022 4043 -4042
		mu 0 3 511 1503 797
		f 3 -2912 -108 4044
		mu 0 3 162 99 101
		f 3 -170 -4045 4045
		mu 0 3 163 162 101
		f 3 -4039 4046 4047
		mu 0 3 2133 2134 387
		f 3 -4047 4048 -412
		mu 0 3 387 2134 388
		f 3 -2904 4049 -2193
		mu 0 3 1577 915 131
		f 3 -3914 -139 -4050
		mu 0 3 915 132 131
		f 3 4050 4051 4052
		mu 0 3 1888 2135 2136
		f 3 4053 -2861 -557
		mu 0 3 519 540 520
		f 3 4054 -3825 4055
		mu 0 3 2062 804 1727
		f 3 -914 -4055 -3711
		mu 0 3 803 804 2062
		f 3 4056 -1537 4057
		mu 0 3 2136 1243 1245
		f 3 -4052 4058 -4057
		mu 0 3 2136 2135 1243
		f 3 4059 4060 4061
		mu 0 3 2137 750 2138
		f 3 -3622 4062 -27
		mu 0 3 24 964 25
		f 3 4063 -4054 4064
		mu 0 3 645 540 519
		f 3 -2024 -4064 4065
		mu 0 3 1504 540 645
		f 3 4066 -3394 -3392
		mu 0 3 1991 82 1863
		f 3 -88 4067 -81
		mu 0 3 77 82 78
		f 3 4068 4069 -1930
		mu 0 3 367 2139 1461
		f 3 -850 -329 4070
		mu 0 3 758 314 316
		f 3 -1221 4071 4072
		mu 0 3 1029 886 2140
		f 3 -4073 4073 -3135
		mu 0 3 1029 2140 1449
		f 3 4074 4075 4076
		mu 0 3 2141 433 2142
		f 3 4077 4078 -3979
		mu 0 3 1919 1571 2123
		f 3 -2440 4079 4080
		mu 0 3 2143 1207 2144
		f 3 -1627 4081 4082
		mu 0 3 1292 1294 2145
		f 3 4083 -2650 -1306
		mu 0 3 1090 1762 790
		f 3 -1895 -300 4084
		mu 0 3 1444 288 287
		f 3 4085 4086 4087
		mu 0 3 281 1925 1791
		f 3 -4088 -2730 -2706
		mu 0 3 281 1791 1779
		f 3 -1350 4088 4089
		mu 0 3 1117 1119 2146
		f 3 4090 -4089 -2059
		mu 0 3 1520 2146 1119
		f 3 4091 4092 -192
		mu 0 3 184 1388 182
		f 3 -3134 4093 -1220
		mu 0 3 1029 1388 887
		f 3 4094 4095 4096
		mu 0 3 1235 1759 2147
		f 3 4097 4098 -1986
		mu 0 3 1481 1480 262
		f 3 4099 -267 4100
		mu 0 3 1802 254 256
		f 3 -4101 -3066 4101
		mu 0 3 1802 256 324
		f 3 -3231 4102 -3233
		mu 0 3 1558 1552 1217
		f 3 -4103 -3955 -1500
		mu 0 3 1217 1552 1215
		f 3 -3974 4103 -2008
		mu 0 3 1495 1497 1493
		f 3 4104 -4104 -2009
		mu 0 3 1496 1493 1497
		f 3 4105 -3442 4106
		mu 0 3 298 390 2004
		f 3 4107 -1718 -4106
		mu 0 3 298 1341 390
		f 3 -456 4108 -777
		mu 0 3 424 426 703
		f 3 -1006 4109 4110
		mu 0 3 873 198 2148
		f 3 -1593 -2489 4111
		mu 0 3 175 920 1709
		f 3 4112 -4032 4113
		mu 0 3 2149 2132 175
		f 3 4114 -2970 -3902
		mu 0 3 1565 1561 309
		f 3 -2153 -4115 4115
		mu 0 3 311 1561 1565
		f 3 -1026 4116 4117
		mu 0 3 891 890 1942
		f 3 4118 -3939 -3218
		mu 0 3 1941 1942 1188
		f 3 4119 -3430 4120
		mu 0 3 2150 2000 1605
		f 3 4121 -2409 4122
		mu 0 3 2151 1672 1671
		f 3 4123 4124 -1733
		mu 0 3 1353 2152 1347
		f 3 4125 -1313 4126
		mu 0 3 2069 1094 1095
		f 3 -25 4127 4128
		mu 0 3 10 22 1889
		f 3 -3365 4129 4130
		mu 0 3 1978 1980 2153
		f 3 4131 4132 4133
		mu 0 3 1136 1735 2154
		f 3 4134 -1367 4135
		mu 0 3 2154 1123 1132
		f 3 4136 4137 -952
		mu 0 3 831 2155 832
		f 3 4138 -2105 4139
		mu 0 3 1533 831 827
		f 3 -2150 4140 -322
		mu 0 3 309 1559 310
		f 3 4141 -1630 -1705
		mu 0 3 310 1295 1297
		f 3 4142 -281 4143
		mu 0 3 604 267 269
		f 3 -4143 -1881 4144
		mu 0 3 267 604 1434
		f 3 -2268 4145 4146
		mu 0 3 1608 1610 2156
		f 3 4147 4148 -3302
		mu 0 3 1592 2157 1960
		f 3 -1285 4149 4150
		mu 0 3 1077 1070 2158
		f 3 4151 -2169 -2167
		mu 0 3 1077 1225 1071
		f 3 -2312 4152 4153
		mu 0 3 42 1628 1197
		f 3 4154 -2868 -2864
		mu 0 3 1836 1838 1837
		f 3 -3117 4155 4156
		mu 0 3 1913 1914 290
		f 3 4157 -3688 4158
		mu 0 3 2159 2160 1406
		f 3 4159 -694 -2287
		mu 0 3 1617 631 633
		f 3 4160 4161 -3899
		mu 0 3 1019 2161 1391
		f 3 -924 4162 -2328
		mu 0 3 810 812 1316
		f 3 -59 4163 4164
		mu 0 3 52 54 1984
		f 3 4165 4166 4167
		mu 0 3 2162 1696 959
		f 3 4168 4169 -2991
		mu 0 3 1874 959 963
		f 3 4170 -1162 -2465
		mu 0 3 723 353 988
		f 3 -4171 -1432 -1442
		mu 0 3 353 723 1175
		f 3 4171 4172 -1105
		mu 0 3 945 124 946
		f 3 4173 4174 -422
		mu 0 3 395 2163 124
		f 3 -131 4175 -568
		mu 0 3 124 123 529
		f 3 -4176 -1926 -3333
		mu 0 3 529 123 1459
		f 3 -894 -1224 4176
		mu 0 3 120 788 1031
		f 3 -3170 -3171 4177
		mu 0 3 1928 111 1929
		f 3 -297 4178 -2428
		mu 0 3 286 285 1679
		f 3 -1861 4179 -4179
		mu 0 3 285 683 1679
		f 3 4180 -1462 4181
		mu 0 3 2164 1196 1195
		f 3 -3509 4182 4183
		mu 0 3 2165 2166 1195
		f 3 4184 4185 -4026
		mu 0 3 768 947 1707
		f 3 -2067 -1107 -4185
		mu 0 3 768 946 947
		f 3 4186 -2799 4187
		mu 0 3 1328 1654 1257
		f 3 4188 -338 -3276
		mu 0 3 1328 323 325
		f 3 -2125 4189 -1087
		mu 0 3 932 320 935
		f 3 -3958 4190 4191
		mu 0 3 320 1720 2167
		f 3 4192 -1424 4193
		mu 0 3 180 1169 140
		f 3 4194 4195 -1421
		mu 0 3 1169 2083 1170
		f 3 4196 -259 4197
		mu 0 3 719 249 248
		f 3 4198 -3204 -3206
		mu 0 3 719 1939 152
		f 3 4199 -3056 -1664
		mu 0 3 265 487 1314
		f 3 -3211 -4200 4200
		mu 0 3 1153 487 265
		f 3 4201 -1790 4202
		mu 0 3 2168 1384 1383
		f 3 4203 4204 4205
		mu 0 3 2168 1466 2169
		f 3 -2568 4206 -2004
		mu 0 3 135 1492 1491
		f 3 4207 4208 -4016
		mu 0 3 2130 2170 1492
		f 3 -479 4209 4210
		mu 0 3 450 449 2171
		f 3 4211 -1945 -626
		mu 0 3 450 1465 577
		f 3 4212 4213 -638
		mu 0 3 588 1833 589
		f 3 -4214 -2852 -1910
		mu 0 3 589 1833 1128
		f 3 -1136 -2479 4214
		mu 0 3 356 970 1704
		f 3 -4215 4215 -374
		mu 0 3 356 1704 250
		f 3 4216 -2549 4217
		mu 0 3 1732 1220 1025
		f 3 4218 -2560 -1219
		mu 0 3 1028 1732 1026
		f 3 -4153 4219 4220
		mu 0 3 1197 1628 2172
		f 3 -4221 4221 -1636
		mu 0 3 1197 2172 1300
		f 3 4222 -1041 4223
		mu 0 3 903 681 902
		f 3 -3202 -3200 4224
		mu 0 3 903 158 1938
		f 3 -3892 4225 -287
		mu 0 3 275 1734 273
		f 3 4226 -4226 -3445
		mu 0 3 2005 273 1734
		f 3 4227 4228 4229
		mu 0 3 562 1791 805
		f 3 4230 -916 -1412
		mu 0 3 1162 805 404
		f 3 4231 4232 4233
		mu 0 3 986 361 2173
		f 3 -1158 -2297 -4232
		mu 0 3 986 985 361
		f 3 -1621 -3148 4234
		mu 0 3 58 1288 978
		f 3 -3144 4235 -4235
		mu 0 3 978 1164 58
		f 3 4236 -3095 4237
		mu 0 3 1907 83 870
		f 3 4238 4239 -89
		mu 0 3 83 73 84
		f 3 4240 4241 4242
		mu 0 3 56 2174 2175
		f 3 4243 -3360 -2627
		mu 0 3 56 2176 1755
		f 3 4244 4245 4246
		mu 0 3 2177 93 2178
		f 3 -4239 -4237 4247
		mu 0 3 73 83 1907
		f 3 4248 -3838 -3845
		mu 0 3 837 369 2097
		f 3 4249 -389 -4249
		mu 0 3 837 367 369
		f 3 -84 4250 4251
		mu 0 3 80 79 2177
		f 3 4252 4253 4254
		mu 0 3 2177 2179 2180
		f 3 4255 4256 4257
		mu 0 3 590 2181 2182
		f 3 4258 -640 -4258
		mu 0 3 2182 588 590
		f 3 4259 -4251 4260
		mu 0 3 2183 2177 79
		f 3 -83 4261 -4261
		mu 0 3 79 74 2183
		f 3 4262 -3321 4263
		mu 0 3 2181 1964 1253
		f 3 -2077 4264 -673
		mu 0 3 613 1529 616
		f 3 -3124 -2369 4265
		mu 0 3 656 216 185
		f 3 -4266 -1903 4266
		mu 0 3 656 185 1448
		f 3 4267 4268 4269
		mu 0 3 2184 2185 1253
		f 3 4270 4271 4272
		mu 0 3 2186 2182 2187
		f 3 4273 4274 4275
		mu 0 3 2188 2189 955
		f 3 4276 -2755 4277
		mu 0 3 2190 1798 1797
		f 3 4278 -4273 4279
		mu 0 3 2191 2186 2187
		f 3 4280 4281 -4270
		mu 0 3 1253 1529 2184
		f 3 -355 4282 -2752
		mu 0 3 339 338 1797
		f 3 -4283 4283 4284
		mu 0 3 1797 338 2192
		f 3 4285 4286 4287
		mu 0 3 1529 1875 2191
		f 3 4288 -4286 -2076
		mu 0 3 960 1875 1529
		f 3 4289 -816 4290
		mu 0 3 2193 730 290
		f 3 -815 4291 -818
		mu 0 3 291 730 209
		f 3 4292 -4274 4293
		mu 0 3 2194 2189 2188
		f 3 4294 4295 4296
		mu 0 3 1372 2195 2194
		f 3 4297 -4295 4298
		mu 0 3 2196 2195 1372
		f 3 4299 4300 -1235
		mu 0 3 1039 2196 1040
		f 3 4301 4302 -4290
		mu 0 3 2193 2197 730
		f 3 4303 4304 -4302
		mu 0 3 2193 1916 2197
		f 3 4305 4306 -2279
		mu 0 3 1613 2198 1039
		f 3 -4300 4307 4308
		mu 0 3 2196 1039 2199
		f 3 4309 -2245 -716
		mu 0 3 652 1598 650
		f 3 -2846 4310 4311
		mu 0 3 1068 1073 2200
		f 3 4312 -155 4313
		mu 0 3 1639 148 147
		f 3 -2337 -4314 4314
		mu 0 3 1637 1639 147
		f 3 -4311 4315 4316
		mu 0 3 2200 1073 1599
		f 3 -4316 -3527 -2249
		mu 0 3 1599 1073 230
		f 3 -1213 4317 4318
		mu 0 3 1020 1022 2093
		f 3 4319 -1210 4320
		mu 0 3 1390 461 1020
		f 3 4321 4322 -1457
		mu 0 3 1192 2201 1193
		f 3 -2825 4323 4324
		mu 0 3 1828 1827 2201
		f 3 4325 4326 4327
		mu 0 3 297 2202 1949
		f 3 -3257 4328 4329
		mu 0 3 1950 1949 1338
		f 3 -4329 -4327 4330
		mu 0 3 1338 1949 2202
		f 3 -1915 4331 4332
		mu 0 3 1451 1452 2202
		f 3 4333 -157 -2191
		mu 0 3 1576 150 149
		f 3 4334 -2903 4335
		mu 0 3 2203 828 830
		f 3 -3285 -3284 4336
		mu 0 3 1956 15 1955
		f 3 -1612 4337 -3656
		mu 0 3 1108 1284 2046
		f 3 4338 -2194 -3815
		mu 0 3 828 1577 133
		f 3 -4335 4339 -4339
		mu 0 3 828 2203 1577
		f 3 4340 4341 4342
		mu 0 3 2204 284 1804
		f 3 -2515 -3309 -4342
		mu 0 3 284 983 1804
		f 3 4343 -3181 4344
		mu 0 3 362 1934 125
		f 3 -381 -4345 -135
		mu 0 3 127 362 125
		f 3 -1563 4345 -1555
		mu 0 3 1252 1258 741
		f 3 -4346 -2790 -832
		mu 0 3 741 1258 742
		f 3 4346 -1154 4347
		mu 0 3 2205 404 981
		f 3 4348 4349 -4347
		mu 0 3 2205 2206 404
		f 3 4350 -991 4351
		mu 0 3 2207 862 861
		f 3 -2776 4352 4353
		mu 0 3 710 1806 2208
		f 3 -3418 4354 -3416
		mu 0 3 214 1320 769
		f 3 -1676 -864 -4355
		mu 0 3 1320 770 769
		f 3 -2392 -495 4355
		mu 0 3 1021 463 465
		f 3 -2588 -1212 -4356
		mu 0 3 465 1022 1021;
	setAttr ".fc[2000:2499]"
		f 3 4356 -1521 4357
		mu 0 3 1908 1233 1232
		f 3 -3102 -4357 -3101
		mu 0 3 1224 1233 1908
		f 3 -2616 4358 -1426
		mu 0 3 482 1753 1172
		f 3 4359 -4323 4360
		mu 0 3 485 1193 2201
		f 3 -3581 -3580 4361
		mu 0 3 1442 371 322
		f 3 -1892 -4362 -334
		mu 0 3 321 1442 322
		f 3 -4204 4362 -1947
		mu 0 3 1466 2168 1467
		f 3 4363 -1795 4364
		mu 0 3 2209 1385 1386
		f 3 4365 -1249 -888
		mu 0 3 693 1050 785
		f 3 4366 -4366 -3188
		mu 0 3 1935 1050 693
		f 3 4367 -552 4368
		mu 0 3 2210 516 515
		f 3 -1815 4369 4370
		mu 0 3 1400 1402 2210
		f 3 -2185 4371 4372
		mu 0 3 1562 1060 925
		f 3 -4373 -1077 4373
		mu 0 3 1562 925 927
		f 3 4374 -1052 4375
		mu 0 3 910 515 908
		f 3 -4371 -4369 4376
		mu 0 3 1400 2210 515
		f 3 -3908 4377 -1075
		mu 0 3 925 1990 926
		f 3 -4378 -3389 -1833
		mu 0 3 926 1990 1041
		f 3 4378 4379 4380
		mu 0 3 909 2211 1400
		f 3 -1257 4381 4382
		mu 0 3 1057 1056 1644
		f 3 -1353 -1324 4383
		mu 0 3 1120 750 1101
		f 3 -3492 -3488 4384
		mu 0 3 1429 8 2014
		f 3 -188 -4194 4385
		mu 0 3 181 180 140
		f 3 -4386 4386 -2324
		mu 0 3 181 140 1633
		f 3 4387 4388 4389
		mu 0 3 2212 1780 1064
		f 3 -415 4390 4391
		mu 0 3 389 348 1064
		f 3 4392 -1697 -1700
		mu 0 3 599 584 1332
		f 3 -4393 -654 -2871
		mu 0 3 584 599 601
		f 3 -1800 4393 -4320
		mu 0 3 1390 1387 461
		f 3 -4394 -2601 4394
		mu 0 3 461 1387 1744
		f 3 4395 -3072 4396
		mu 0 3 1793 220 567
		f 3 -4397 -614 4397
		mu 0 3 1793 567 566
		f 3 -2968 4398 -1599
		mu 0 3 1276 403 1277
		f 3 -4399 -2770 -3306
		mu 0 3 1277 403 1804
		f 3 -2407 4399 4400
		mu 0 3 1670 1606 1660
		f 3 4401 4402 -4122
		mu 0 3 2151 1670 1672
		f 3 -3040 -3038 4403
		mu 0 3 54 1890 971
		f 3 4404 -4404 -1140
		mu 0 3 972 54 971
		f 3 4405 4406 -3691
		mu 0 3 2056 1668 2057
		f 3 -4401 4407 -4403
		mu 0 3 1670 1660 1672
		f 3 4408 4409 -4276
		mu 0 3 955 1043 2188
		f 3 -4409 -2787 4410
		mu 0 3 1043 955 1811
		f 3 4411 -1190 4412
		mu 0 3 1772 280 1008
		f 3 4413 -4413 -3981
		mu 0 3 307 1772 1008
		f 3 4414 -205 4415
		mu 0 3 1322 198 197
		f 3 -4110 4416 4417
		mu 0 3 2148 198 1324
		f 3 4418 4419 4420
		mu 0 3 2213 2214 2215
		f 3 4421 4422 -4203
		mu 0 3 1383 2214 2168
		f 3 4423 -2728 -4229
		mu 0 3 1791 806 805
		f 3 -4087 -3155 -4424
		mu 0 3 1791 1925 806
		f 3 -2747 4424 -2749
		mu 0 3 1796 1381 357
		f 3 4425 -2743 4426
		mu 0 3 1381 113 407
		f 3 -438 -375 4427
		mu 0 3 407 358 357
		f 3 -4427 -4428 -4425
		mu 0 3 1381 407 357
		f 3 -491 -4395 4428
		mu 0 3 462 461 1744
		f 3 4429 -3632 -3633
		mu 0 3 675 1744 119
		f 3 -4387 -150 4430
		mu 0 3 1633 140 142
		f 3 -3562 4431 -3563
		mu 0 3 289 1633 781
		f 3 -975 4432 4433
		mu 0 3 850 849 1421
		f 3 -3377 -4433 4434
		mu 0 3 997 1421 849
		f 3 4435 4436 4437
		mu 0 3 166 2065 2216
		f 3 4438 -4436 -2449
		mu 0 3 490 2065 166
		f 3 4439 -1370 -1972
		mu 0 3 1130 1135 1134
		f 3 -2837 -4440 -3965
		mu 0 3 780 1135 1130
		f 3 4440 4441 -2164
		mu 0 3 1516 1566 1567
		f 3 4442 4443 -324
		mu 0 3 311 1516 312
		f 3 -2446 4444 4445
		mu 0 3 1689 1370 642
		f 3 -3406 -2353 -4445
		mu 0 3 1370 820 642
		f 3 4446 -969 4447
		mu 0 3 1924 454 845
		f 3 -4448 -2971 -3151
		mu 0 3 1924 845 1561
		f 3 -3112 4448 4449
		mu 0 3 1912 648 1910
		f 3 4450 -3836 4451
		mu 0 3 834 1691 2096
		f 3 -1307 4452 4453
		mu 0 3 411 1091 343
		f 3 -2698 4454 4455
		mu 0 3 343 1775 1423
		f 3 -3999 4456 4457
		mu 0 3 1315 80 807
		f 3 -921 4458 -4458
		mu 0 3 807 809 1315
		f 3 4459 -1318 4460
		mu 0 3 455 1097 1098
		f 3 4461 4462 -932
		mu 0 3 816 825 455
		f 3 -1225 4463 4464
		mu 0 3 1033 1032 276
		f 3 4465 -1009 4466
		mu 0 3 258 876 875
		f 3 -2877 4467 4468
		mu 0 3 814 445 2217
		f 3 4469 4470 -3050
		mu 0 3 1895 1147 1893
		f 3 4471 -1226 4472
		mu 0 3 1588 1034 1033
		f 3 -3498 4473 4474
		mu 0 3 1810 2016 1588
		f 3 -3024 -2779 4475
		mu 0 3 221 1807 709
		f 3 -3803 -3804 -4476
		mu 0 3 709 1738 221
		f 3 4476 4477 -753
		mu 0 3 339 683 684
		f 3 -4477 -1860 -2696
		mu 0 3 683 339 1423
		f 3 4478 -2196 4479
		mu 0 3 1430 188 573
		f 3 -1143 -4479 -1873
		mu 0 3 973 188 1430
		f 3 4480 4481 4482
		mu 0 3 2218 2159 290
		f 3 -4483 -305 4483
		mu 0 3 2218 290 292
		f 3 4484 -2227 -2229
		mu 0 3 718 1045 1591
		f 3 4485 -990 4486
		mu 0 3 2219 692 860
		f 3 4487 4488 -1952
		mu 0 3 936 931 1468
		f 3 -1452 -3520 -4489
		mu 0 3 931 1189 1468
		f 3 4489 -2013 4490
		mu 0 3 900 666 1498
		f 3 -4490 4491 -2833
		mu 0 3 666 900 778
		f 3 -3606 4492 -1973
		mu 0 3 760 1236 702
		f 3 -1528 4493 4494
		mu 0 3 1236 1238 2220
		f 3 4495 -3942 4496
		mu 0 3 2221 2119 428
		f 3 -3801 4497 -2089
		mu 0 3 543 2087 1531
		f 3 4498 -459 4499
		mu 0 3 244 427 429
		f 3 4500 4501 -2103
		mu 0 3 1540 1538 244
		f 3 4502 -1525 -2634
		mu 0 3 1237 1234 1235
		f 3 4503 -4503 -1526
		mu 0 3 1236 1234 1237
		f 3 4504 -686 4505
		mu 0 3 1537 627 626
		f 3 -4506 -2092 -2099
		mu 0 3 1537 626 1532
		f 3 4506 4507 -2585
		mu 0 3 1740 274 1181
		f 3 4508 4509 -2660
		mu 0 3 301 1184 1765
		f 3 -587 4510 -1546
		mu 0 3 545 544 1250
		f 3 -2082 -4034 -4511
		mu 0 3 544 906 1250
		f 3 4511 -985 4512
		mu 0 3 1880 855 857
		f 3 -3792 4513 4514
		mu 0 3 2085 2084 1880
		f 3 -680 4515 -3192
		mu 0 3 621 86 1144
		f 3 -4434 -1855 4516
		mu 0 3 850 1421 1144
		f 3 -3897 4517 -2499
		mu 0 3 1329 694 1714
		f 3 -4518 -3591 -3588
		mu 0 3 1714 694 1715
		f 3 -2500 -3587 4518
		mu 0 3 867 1714 919
		f 3 -999 4519 -1062
		mu 0 3 865 867 917
		f 3 4520 -1633 4521
		mu 0 3 2222 1298 3
		f 3 -3041 -3507 4522
		mu 0 3 1891 54 2018
		f 3 4523 4524 4525
		mu 0 3 2223 815 2224
		f 3 4526 4527 -2925
		mu 0 3 1855 2224 518
		f 3 4528 4529 4530
		mu 0 3 2225 2222 2226
		f 3 4531 4532 4533
		mu 0 3 2227 2228 2229
		f 3 4534 4535 -4521
		mu 0 3 2222 2228 1298
		f 3 -4529 4536 -4535
		mu 0 3 2222 2225 2228
		f 3 -3793 4537 4538
		mu 0 3 1879 2085 1296
		f 3 -1628 -3001 -4539
		mu 0 3 1296 1295 1879
		f 3 4539 4540 4541
		mu 0 3 11 1890 2230
		f 3 -4542 -4533 4542
		mu 0 3 1494 2229 2228
		f 3 -2207 4543 4544
		mu 0 3 382 1582 2231
		f 3 -4545 4545 -406
		mu 0 3 382 2231 383
		f 3 4546 -4454 -4456
		mu 0 3 1423 411 343
		f 3 -441 -4547 -1859
		mu 0 3 409 411 1423
		f 3 4547 4548 -3800
		mu 0 3 431 1053 2087
		f 3 -4548 -460 -2975
		mu 0 3 1053 431 430
		f 3 -2477 4549 -3929
		mu 0 3 655 1702 126
		f 3 -4550 -3555 -3552
		mu 0 3 126 1702 1701
		f 3 -1988 4550 4551
		mu 0 3 1001 1482 890
		f 3 -3476 -4117 -4551
		mu 0 3 1482 1942 890
		f 3 -2476 4552 -3554
		mu 0 3 1702 784 1700
		f 3 -721 4553 -2371
		mu 0 3 656 176 784
		f 3 4554 -2438 4555
		mu 0 3 2232 1339 34
		f 3 -3353 4556 -3350
		mu 0 3 686 531 1683
		f 3 4557 4558 -1289
		mu 0 3 1080 2233 1081
		f 3 -4558 -2385 4559
		mu 0 3 2233 1080 1484
		f 3 -3967 4560 -1020
		mu 0 3 884 228 885
		f 3 -147 -3503 4561
		mu 0 3 137 139 1211
		f 3 -4459 4562 -1669
		mu 0 3 1315 809 1317
		f 3 4563 4564 -2611
		mu 0 3 1317 91 1748
		f 3 -4561 4565 4566
		mu 0 3 885 228 1211
		f 3 4567 4568 -1491
		mu 0 3 114 1612 1211
		f 3 4569 -382 4570
		mu 0 3 1548 363 127
		f 3 -4009 4571 -4008
		mu 0 3 537 1681 1548
		f 3 -2661 4572 4573
		mu 0 3 299 1765 1424
		f 3 -1981 -4573 -3443
		mu 0 3 390 1424 1765
		f 3 4574 -3701 4575
		mu 0 3 610 2060 1083
		f 3 -4576 -1292 -1940
		mu 0 3 610 1083 172
		f 3 4576 -4574 -2662
		mu 0 3 1064 299 1424
		f 3 -4391 4577 4578
		mu 0 3 1064 348 2234
		f 3 -4006 4579 -4007
		mu 0 3 116 1048 1676
		f 3 4580 4581 -1248
		mu 0 3 1049 1048 785
		f 3 4582 4583 4584
		mu 0 3 2235 1652 2236
		f 3 4585 -3347 4586
		mu 0 3 2237 1971 1972
		f 3 4587 4588 -489
		mu 0 3 459 844 457
		f 3 -4589 4589 -3664
		mu 0 3 457 844 1642
		f 3 -3658 -3655 4590
		mu 0 3 1427 1108 1109
		f 3 -4591 -2936 -1872
		mu 0 3 1427 1109 1428
		f 3 4591 4592 4593
		mu 0 3 952 2238 2239
		f 3 -3560 -1380 4594
		mu 0 3 1835 1139 952
		f 3 -1750 -1751 4595
		mu 0 3 752 1362 1106
		f 3 -3659 -1869 -4596
		mu 0 3 1106 1427 752
		f 3 -377 4596 -2750
		mu 0 3 357 71 250
		f 3 -4597 -1852 4597
		mu 0 3 250 71 1420
		f 3 4598 -1316 4599
		mu 0 3 824 832 1097
		f 3 4600 -1198 4601
		mu 0 3 1013 1014 832
		f 3 -3976 4602 -2010
		mu 0 3 1497 1778 1292
		f 3 -1625 -4603 -2702
		mu 0 3 1293 1292 1778
		f 3 4603 4604 -313
		mu 0 3 300 274 301
		f 3 -4605 4605 -4509
		mu 0 3 301 274 1184
		f 3 4606 -2303 4607
		mu 0 3 2240 1621 1622
		f 3 4608 -4081 -4607
		mu 0 3 2241 2143 2144
		f 3 4609 -398 -2367
		mu 0 3 642 374 271
		f 3 4610 -3641 4611
		mu 0 3 642 2041 2042
		f 3 4612 -3464 4613
		mu 0 3 1302 899 1213
		f 3 -4613 4614 -2014
		mu 0 3 899 1302 1499
		f 3 4615 -915 -1604
		mu 0 3 1279 405 805
		f 3 -1600 -434 4616
		mu 0 3 1278 1277 405
		f 3 -3920 4617 -3916
		mu 0 3 1353 530 1344
		f 3 -4618 -572 -2934
		mu 0 3 1344 530 532
		f 3 4618 4619 4620
		mu 0 3 2242 2243 2140
		f 3 -1884 4621 -2840
		mu 0 3 1436 930 1831
		f 3 -1714 -3919 4622
		mu 0 3 35 530 1354
		f 3 4623 -4623 -1784
		mu 0 3 1378 35 1354
		f 3 4624 -2225 -3453
		mu 0 3 2244 292 483
		f 3 -4625 -1228 -4484
		mu 0 3 292 2244 2218
		f 3 -29 -2313 4625
		mu 0 3 27 26 37
		f 3 -2283 -1348 4626
		mu 0 3 1209 1118 1117
		f 3 4627 4628 4629
		mu 0 3 1349 1547 2245
		f 3 4630 4631 4632
		mu 0 3 1547 2246 2247
		f 3 4633 4634 -4341
		mu 0 3 2204 1746 284
		f 3 -3578 -2606 4635
		mu 0 3 2031 636 1746
		f 3 -4080 -1485 4636
		mu 0 3 2144 1207 1209
		f 3 -4637 -4627 4637
		mu 0 3 2144 1209 1117
		f 3 4638 -972 4639
		mu 0 3 2248 848 847
		f 3 4640 -3523 4641
		mu 0 3 2024 847 2026
		f 3 4642 4643 4644
		mu 0 3 141 2249 2250
		f 3 -149 -4645 4645
		mu 0 3 142 141 2250
		f 3 -2538 4646 -2236
		mu 0 3 1239 1723 1230
		f 3 -1519 -4647 -2529
		mu 0 3 1229 1230 1723
		f 3 4647 4648 -3297
		mu 0 3 1957 1405 502
		f 3 4649 4650 4651
		mu 0 3 2251 502 1800
		f 3 -2979 -3289 4652
		mu 0 3 1872 1871 379
		f 3 4653 -402 4654
		mu 0 3 1873 379 378
		f 3 -2257 4655 -2258
		mu 0 3 1601 1603 904
		f 3 4656 -1933 -726
		mu 0 3 660 658 661
		f 3 4657 -1878 4658
		mu 0 3 388 1431 1432
		f 3 -4659 4659 -413
		mu 0 3 388 1432 386
		f 3 -3963 -1364 4660
		mu 0 3 1580 1130 1129
		f 3 -4661 4661 -2647
		mu 0 3 1580 1129 1578
		f 3 4662 -2286 4663
		mu 0 3 2252 1617 1616
		f 3 -2300 4664 4665
		mu 0 3 522 1620 2253
		f 3 4666 -1410 4667
		mu 0 3 2254 563 404
		f 3 -4662 -2644 4668
		mu 0 3 1578 1129 563
		f 3 4669 4670 -1278
		mu 0 3 1074 2255 1075
		f 3 4671 -2299 4672
		mu 0 3 2256 1620 1075
		f 3 -3404 4673 -1692
		mu 0 3 1066 1330 306
		f 3 4674 4675 -319
		mu 0 3 306 908 307
		f 3 4676 -612 4677
		mu 0 3 2257 562 564
		f 3 4678 -4228 -4677
		mu 0 3 2257 1791 562
		f 3 4679 4680 -3281
		mu 0 3 1954 857 1847
		f 3 -4681 -1917 -3767
		mu 0 3 1847 857 1453
		f 3 -3795 4681 4682
		mu 0 3 2086 460 2258
		f 3 -4682 -492 4683
		mu 0 3 2258 460 462
		f 3 -3279 4684 4685
		mu 0 3 1953 1479 1185
		f 3 -1979 4686 -4685
		mu 0 3 1479 1478 1185
		f 3 4687 -549 -582
		mu 0 3 541 513 512
		f 3 -2032 -4688 -2132
		mu 0 3 1506 513 541
		f 3 -1909 -1912 4688
		mu 0 3 1450 589 1127
		f 3 4689 4690 4691
		mu 0 3 2 1127 2259
		f 3 -4132 -3891 4692
		mu 0 3 1735 1136 1138
		f 3 -1373 -2571 -4693
		mu 0 3 1138 1137 1735
		f 3 -3 -4692 4693
		mu 0 3 0 2 2259
		f 3 4694 4695 4696
		mu 0 3 2260 2261 2262
		f 3 4697 -944 -4462
		mu 0 3 816 823 825
		f 3 -2394 4698 -2261
		mu 0 3 1604 1661 816
		f 3 -3551 4699 -134
		mu 0 3 126 1549 127
		f 3 -4571 -4700 -2119
		mu 0 3 1548 127 1549
		f 3 4700 4701 -3271
		mu 0 3 898 1722 1222
		f 3 -2540 -1508 -4702
		mu 0 3 1722 1223 1222
		f 3 4702 -3538 -3537
		mu 0 3 1285 155 286
		f 3 -2468 4703 -1615
		mu 0 3 242 1699 1285
		f 3 4704 4705 4706
		mu 0 3 1404 2263 1318
		f 3 4707 4708 4709
		mu 0 3 2264 1275 504
		f 3 4710 -1762 -3544
		mu 0 3 2028 1291 949
		f 3 -1624 -4711 4711
		mu 0 3 1289 1291 2028
		f 3 -316 -790 4712
		mu 0 3 304 303 713
		f 3 4713 -416 -4713
		mu 0 3 713 390 304
		f 3 4714 4715 -866
		mu 0 3 771 2265 772
		f 3 4716 4717 -4716
		mu 0 3 2265 2266 772
		f 3 4718 4719 4720
		mu 0 3 2267 2268 721
		f 3 4721 -4719 4722
		mu 0 3 1377 1264 2269
		f 3 -2808 -1723 4723
		mu 0 3 45 1346 1345
		f 3 -1312 4724 4725
		mu 0 3 1095 1093 2270
		f 3 4726 4727 4728
		mu 0 3 1177 2271 2272
		f 3 4729 4730 -4728
		mu 0 3 2271 2273 2272
		f 3 -1403 4731 4732
		mu 0 3 421 1155 45
		f 3 -1345 4733 -1309
		mu 0 3 1092 421 1093
		f 3 -3310 4734 -3307
		mu 0 3 1804 982 1961
		f 3 -4735 -1157 -1532
		mu 0 3 1961 982 984
		f 3 -153 4735 -768
		mu 0 3 143 145 695
		f 3 -2291 4736 -3462
		mu 0 3 252 695 1618
		f 3 -2876 4737 4738
		mu 0 3 1840 1146 2131
		f 3 -4738 -1391 -4029
		mu 0 3 2131 1146 173
		f 3 -4737 4739 4740
		mu 0 3 1618 695 572
		f 3 4741 -2289 -4741
		mu 0 3 572 1055 1618
		f 3 4742 -1011 4743
		mu 0 3 1351 878 877
		f 3 -2737 4744 -2739
		mu 0 3 398 1794 877
		f 3 4745 -4024 -288
		mu 0 3 276 258 277
		f 3 4746 -4746 -4464
		mu 0 3 1032 258 276
		f 3 -1536 -2710 4747
		mu 0 3 1245 1244 1246
		f 3 4748 -4748 -1538
		mu 0 3 560 1245 1246
		f 3 4749 4750 -2458
		mu 0 3 40 2137 1695
		f 3 -4062 4751 -4751
		mu 0 3 2137 2138 1695
		f 3 4752 -1592 -182
		mu 0 3 174 918 175
		f 3 -2147 4753 -4753
		mu 0 3 174 917 918
		f 3 4754 4755 4756
		mu 0 3 1449 1447 789
		f 3 4757 -4755 -4074
		mu 0 3 2140 1447 1449
		f 3 4758 -2040 -2056
		mu 0 3 1519 39 1510
		f 3 4759 -2058 -2282
		mu 0 3 1614 1520 1118
		f 3 4760 -3213 4761
		mu 0 3 777 194 1716
		f 3 -1989 -4761 -874
		mu 0 3 664 194 777
		f 3 4762 4763 -4760
		mu 0 3 1614 2137 1520
		f 3 -4060 -4763 -2603
		mu 0 3 750 2137 1614
		f 3 -186 4764 4765
		mu 0 3 176 178 1733
		f 3 -4765 -2006 -2567
		mu 0 3 1733 178 1492
		f 3 -2507 4766 -4505
		mu 0 3 1537 1171 627
		f 3 -1422 -2898 -4767
		mu 0 3 1171 1170 627
		f 3 4767 -3589 -889
		mu 0 3 785 234 694
		f 3 -4582 -1245 -4768
		mu 0 3 785 1048 234
		f 3 4768 -4133 -3893
		mu 0 3 275 2154 1735
		f 3 4769 4770 4771
		mu 0 3 300 2234 1124
		f 3 4772 4773 -3205
		mu 0 3 1939 1419 153
		f 3 -1853 4774 4775
		mu 0 3 1420 70 1059
		f 3 -2691 4776 -2692
		mu 0 3 238 1076 122
		f 3 -1283 -130 -4777
		mu 0 3 1076 123 122
		f 3 4777 4778 4779
		mu 0 3 1362 2274 1202
		f 3 4780 -4779 4781
		mu 0 3 366 2275 2276
		f 3 4782 -3858 -3667
		mu 0 3 2047 727 2048
		f 3 -3669 4783 -4783
		mu 0 3 2047 1470 727
		f 3 -1868 -1871 4784
		mu 0 3 1101 1427 1429
		f 3 -4385 4785 -4785
		mu 0 3 1429 2014 1101
		f 3 -2682 -2684 4786
		mu 0 3 1082 128 170
		f 3 -4787 -180 -1294
		mu 0 3 1082 170 172
		f 3 4787 4788 -4557
		mu 0 3 531 2277 1683
		f 3 -570 4789 -4788
		mu 0 3 531 530 2277
		f 3 4790 -3556 -1494
		mu 0 3 1212 881 883
		f 3 -2274 -4791 -2984
		mu 0 3 108 881 1212
		f 3 4791 -2380 4792
		mu 0 3 1655 378 1656
		f 3 4793 -1655 -3164
		mu 0 3 1927 496 493
		f 3 -4241 -60 4794
		mu 0 3 2174 56 55
		f 3 4795 -2813 4796
		mu 0 3 2278 63 1821
		f 3 4797 -3739 -3888
		mu 0 3 2111 2073 976
		f 3 -1417 -2293 4798
		mu 0 3 1163 1165 1619
		f 3 4799 -2881 -3960
		mu 0 3 1510 1755 2121
		f 3 -2039 -2628 -4800
		mu 0 3 1510 41 1755
		f 3 -3199 4800 4801
		mu 0 3 1938 160 682
		f 3 4802 -754 4803
		mu 0 3 668 340 684
		f 3 -2652 -2655 4804
		mu 0 3 1763 1474 1764
		f 3 -1366 4805 -2645
		mu 0 3 1129 1131 1761
		f 3 4806 4807 -3832
		mu 0 3 1304 1305 1801
		f 3 -4808 -2764 -2762
		mu 0 3 1801 1305 1107
		f 3 4808 -1515 4809
		mu 0 3 1079 1228 1070
		f 3 4810 -1273 4811
		mu 0 3 756 1070 1069
		f 3 4812 -4197 -2230
		mu 0 3 1591 249 719
		f 3 -3744 -3743 -4813
		mu 0 3 1591 500 249
		f 3 -1197 4813 -942
		mu 0 3 823 1013 824
		f 3 -4814 -4602 -4599
		mu 0 3 824 1013 832
		f 3 4814 -2339 -3879
		mu 0 3 1706 1641 1640
		f 3 4815 -3872 -3873
		mu 0 3 499 1706 970
		f 3 4816 4817 -776
		mu 0 3 702 2044 700
		f 3 4818 -275 -3647
		mu 0 3 2044 261 263
		f 3 -3652 -3651 4819
		mu 0 3 902 157 1601
		f 3 -4224 -4820 -2259
		mu 0 3 903 902 1601
		f 3 4820 -4819 -4817
		mu 0 3 702 261 2044
		f 3 4821 -1985 4822
		mu 0 3 2220 1481 261
		f 3 4823 -3506 -203
		mu 0 3 195 208 196
		f 3 -1987 4824 -3474
		mu 0 3 1482 1002 195
		f 3 -3391 4825 4826
		mu 0 3 1991 1862 633
		f 3 -4826 -3240 -2288
		mu 0 3 633 1862 1616
		f 3 4827 -4086 4828
		mu 0 3 1771 1925 281
		f 3 -2675 -3620 4829
		mu 0 3 1771 1011 2036
		f 3 -1196 4830 -4601
		mu 0 3 1013 1012 1014
		f 3 -4831 4831 4832
		mu 0 3 1014 1012 2279
		f 3 4833 -4617 -4616
		mu 0 3 1279 1278 405
		f 3 -1601 -4834 -1603
		mu 0 3 1276 1278 1279
		f 3 -3272 -1510 4834
		mu 0 3 1216 1222 1224
		f 3 -1499 -4835 -3100
		mu 0 3 1217 1216 1224
		f 3 -2247 -1019 4835
		mu 0 3 650 884 883
		f 3 -1922 4836 -4836
		mu 0 3 883 1457 650
		f 3 -918 4837 -2965
		mu 0 3 806 401 1869
		f 3 -4838 -432 -2967
		mu 0 3 1869 401 403
		f 3 -2348 4838 4839
		mu 0 3 715 1644 1637
		f 3 -4315 -792 -4840
		mu 0 3 1637 147 715
		f 3 4840 -3343 -3344
		mu 0 3 897 665 335
		f 3 -4841 -1036 -2016
		mu 0 3 665 897 899
		f 3 -1953 -3517 4841
		mu 0 3 937 1468 333
		f 3 4842 4843 -349
		mu 0 3 332 193 333
		f 3 4844 4845 4846
		mu 0 3 1625 608 2280
		f 3 -662 4847 4848
		mu 0 3 606 608 2281
		f 3 -1951 -1844 4849
		mu 0 3 334 1415 1414
		f 3 -4850 -1840 -3253
		mu 0 3 334 1414 1310
		f 3 4850 4851 -71
		mu 0 3 67 2282 68
		f 3 -4848 -4845 4852
		mu 0 3 2281 608 1625
		f 3 -4544 4853 4854
		mu 0 3 2231 1582 1674
		f 3 -2773 4855 -4019
		mu 0 3 186 1649 1674
		f 3 -3355 4856 4857
		mu 0 3 69 1974 2283
		f 3 4858 -4858 4859
		mu 0 3 2284 69 2283
		f 3 -3093 4860 4861
		mu 0 3 1906 106 2285
		f 3 4862 -4861 -1984
		mu 0 3 1480 2285 106
		f 3 -541 4863 4864
		mu 0 3 503 505 2286
		f 3 -1597 -4708 4865
		mu 0 3 1173 1275 2264
		f 3 4866 4867 4868
		mu 0 3 2287 80 95
		f 3 4869 -4252 -4247
		mu 0 3 2178 80 2177
		f 3 4870 -1007 4871
		mu 0 3 2288 241 873
		f 3 -2081 4872 -1547
		mu 0 3 1250 1530 1249
		f 3 -4619 4873 4874
		mu 0 3 2243 2242 1831
		f 3 4875 4876 4877
		mu 0 3 2289 1831 1832
		f 3 4878 -4873 4879
		mu 0 3 2288 1249 1530
		f 3 -1548 4880 -454
		mu 0 3 424 1249 425
		f 3 -201 -4843 4881
		mu 0 3 191 193 332
		f 3 4882 -1568 -4001
		mu 0 3 1260 332 417
		f 3 4883 -4871 -4880
		mu 0 3 1530 241 2288
		f 3 -2080 -252 -4884
		mu 0 3 1530 199 241
		f 3 4884 4885 -4271
		mu 0 3 2186 1876 2182
		f 3 4886 -2995 -2997
		mu 0 3 1878 1876 1528
		f 3 -1046 4887 -1569
		mu 0 3 906 191 1260
		f 3 -4882 -4883 -4888
		mu 0 3 191 332 1260
		f 3 -1255 -2041 4888
		mu 0 3 1052 1054 1511
		f 3 4889 4890 -3947
		mu 0 3 2118 2119 1511
		f 3 -1420 4891 -1643
		mu 0 3 1166 1168 1304
		f 3 -1611 4892 -1347
		mu 0 3 16 1283 437
		f 3 -2306 4893 -3293
		mu 0 3 854 852 1626
		f 3 4894 -3861 4895
		mu 0 3 1262 2104 2103
		f 3 4896 4897 4898
		mu 0 3 5 2290 943
		f 3 4899 4900 -1837
		mu 0 3 1412 943 1413
		f 3 4901 4902 -1620
		mu 0 3 60 508 1288
		f 3 -544 -4902 4903
		mu 0 3 506 508 60
		f 3 -4530 4904 4905
		mu 0 3 2226 2222 2291
		f 3 -1622 4906 4907
		mu 0 3 1290 1289 2226
		f 3 4908 -3502 4909
		mu 0 3 896 894 2017
		f 3 4910 -3676 -2805
		mu 0 3 896 1810 1819
		f 3 -5 4911 -4897
		mu 0 3 5 4 2290
		f 3 4912 4913 4914
		mu 0 3 2292 1300 2293
		f 3 4915 -1935 -4361
		mu 0 3 2201 1462 485
		f 3 -3597 -4916 4916
		mu 0 3 2034 1462 2201
		f 3 4917 4918 4919
		mu 0 3 2294 315 2295
		f 3 4920 4921 -328
		mu 0 3 315 1455 316
		f 3 -745 4922 4923
		mu 0 3 678 677 266
		f 3 4924 -4924 -1665
		mu 0 3 1314 678 266
		f 3 -3931 -1288 4925
		mu 0 3 432 1078 755
		f 3 4926 -849 4927
		mu 0 3 1087 755 757
		f 3 -814 4928 -3681
		mu 0 3 729 728 2052
		f 3 -4929 4929 4930
		mu 0 3 2052 728 747
		f 3 -641 4931 -510
		mu 0 3 479 591 477
		f 3 4932 -3721 -4932
		mu 0 3 591 2064 477
		f 3 -4263 -4256 4933
		mu 0 3 1964 2181 590
		f 3 4934 4935 -1908
		mu 0 3 1450 1 590
		f 3 4936 -2594 -367
		mu 0 3 350 1742 351
		f 3 4937 -4937 -3986
		mu 0 3 2124 1742 350
		f 3 -4811 4938 -4810
		mu 0 3 1070 756 1079
		f 3 -1287 -4939 -847
		mu 0 3 755 1079 756
		f 3 -806 4939 -807
		mu 0 3 723 352 478
		f 3 -4940 4940 -509
		mu 0 3 478 352 479
		f 3 -2913 4941 4942
		mu 0 3 99 510 841
		f 3 4943 -3572 -964
		mu 0 3 841 738 839
		f 3 4944 -3178 -3183
		mu 0 3 1931 495 1933
		f 3 -3885 -4945 -3173
		mu 0 3 1930 495 1931
		f 3 4945 -2269 -2265
		mu 0 3 840 1609 1608
		f 3 -3575 4946 -4946
		mu 0 3 840 1376 1609
		f 3 4947 -516 -3185
		mu 0 3 1933 293 483
		f 3 -3177 -1397 -4948
		mu 0 3 1933 1151 293
		f 3 4948 4949 -159
		mu 0 3 151 913 149
		f 3 -4950 -1060 -2192
		mu 0 3 149 913 915
		f 3 4950 -2831 -1376
		mu 0 3 1139 1826 1140
		f 3 -4951 4951 -3561
		mu 0 3 1826 1139 1877
		f 3 4952 4953 -2387
		mu 0 3 1658 527 717
		f 3 -3755 -4954 -565
		mu 0 3 526 717 527
		f 3 4954 4955 -1441
		mu 0 3 1175 2296 481
		f 3 4956 4957 4958
		mu 0 3 1180 2297 2298
		f 3 -1057 -3439 4959
		mu 0 3 914 913 791
		f 3 -2851 -4960 -2243
		mu 0 3 1248 914 791
		f 3 -2947 4960 4961
		mu 0 3 1816 696 251
		f 3 -4961 -769 -2292
		mu 0 3 251 696 695
		f 3 -4926 -4927 4962
		mu 0 3 432 755 1087
		f 3 4963 4964 -462
		mu 0 3 432 1488 430
		f 3 4965 -2707 -4388
		mu 0 3 2212 1781 1780
		f 3 4966 4967 -3161
		mu 0 3 1926 2299 1784
		f 3 -4964 -4963 4968
		mu 0 3 1488 432 1087
		f 3 -4969 4969 -1999
		mu 0 3 1488 1087 1486
		f 3 -2555 -912 4970
		mu 0 3 801 795 803
		f 3 -3708 -1068 -4971
		mu 0 3 803 619 801
		f 3 -1874 -2197 4971
		mu 0 3 1431 1430 863
		f 3 -4972 -3719 -3720
		mu 0 3 1431 863 384
		f 3 4972 -93 4973
		mu 0 3 2049 88 87
		f 3 -4974 -2746 4974
		mu 0 3 2049 87 1795
		f 3 4975 -340 4976
		mu 0 3 1853 308 207
		f 3 4977 -2587 -4976
		mu 0 3 1853 1022 308
		f 3 4978 -3427 4979
		mu 0 3 203 1998 1536
		f 3 4980 -429 -1913
		mu 0 3 1451 203 400
		f 3 4981 -4977 -214
		mu 0 3 206 1853 207
		f 3 -2590 -2921 -4982
		mu 0 3 206 1741 1853
		f 3 -4326 -3250 4982
		mu 0 3 2202 297 1948
		f 3 -3428 4983 -4983
		mu 0 3 1948 1998 2202
		f 3 4984 4985 4986
		mu 0 3 1336 205 554
		f 3 4987 -426 -599
		mu 0 3 554 399 398
		f 3 4988 4989 4990
		mu 0 3 1350 2300 878
		f 3 -4991 -4743 -1730
		mu 0 3 1350 878 1351
		f 3 -2251 4991 4992
		mu 0 3 205 1600 399
		f 3 -4988 -4986 -4993
		mu 0 3 399 554 205
		f 3 -4989 -1727 4993
		mu 0 3 2300 1350 1349
		f 3 -4630 4994 4995
		mu 0 3 1349 2245 2301
		f 3 -1369 4996 4997
		mu 0 3 1132 1133 1136
		f 3 -4998 -4134 -4136
		mu 0 3 1132 1136 2154
		f 3 4998 -2643 4999
		mu 0 3 2033 391 1760
		f 3 5000 -3592 -3595
		mu 0 3 2033 1951 879
		f 3 -26 -2073 5001
		mu 0 3 24 23 1527
		f 3 -5002 5002 -3624
		mu 0 3 24 1527 2037
		f 3 -607 5003 -4021
		mu 0 3 559 560 187
		f 3 -3910 -5004 -3912
		mu 0 3 557 187 560
		f 3 -1435 -3318 5004
		mu 0 3 129 1177 1963
		f 3 -5005 -3315 5005
		mu 0 3 129 1963 1550
		f 3 -2712 5006 -1539
		mu 0 3 1246 1782 558
		f 3 -5007 -4015 -604
		mu 0 3 558 1782 556
		f 3 -3292 5007 -982
		mu 0 3 854 468 853
		f 3 -2916 5008 5009
		mu 0 3 470 102 853
		f 3 5010 -1343 5011
		mu 0 3 1310 1114 1116
		f 3 -1842 -1649 5012
		mu 0 3 1310 1309 1308;
	setAttr ".fc[2500:2999]"
		f 3 5013 5014 5015
		mu 0 3 1610 2157 2302
		f 3 -2235 5016 -3299
		mu 0 3 604 1594 1959
		f 3 -1638 5017 -1648
		mu 0 3 1301 1114 1308
		f 3 -5018 -5011 -5013
		mu 0 3 1308 1114 1310
		f 3 5018 -3766 -1296
		mu 0 3 1084 1711 1085
		f 3 5019 -2495 5020
		mu 0 3 1716 1712 1711
		f 3 5021 5022 -4706
		mu 0 3 2263 1272 1318
		f 3 5023 -5023 -1596
		mu 0 3 1274 1318 1272
		f 3 -4762 5024 -2505
		mu 0 3 777 1716 1084
		f 3 -5021 -5019 -5025
		mu 0 3 1716 1711 1084
		f 3 -1517 5025 -361
		mu 0 3 344 1229 345
		f 3 5026 -5026 -2528
		mu 0 3 1722 345 1229
		f 3 -3533 5027 -239
		mu 0 3 230 137 228
		f 3 -5028 -4562 -4566
		mu 0 3 228 137 1211
		f 3 5028 5029 -4156
		mu 0 3 1914 1917 290
		f 3 5030 -5029 -3116
		mu 0 3 1717 1917 1914
		f 3 -848 -4812 5031
		mu 0 3 757 756 1069
		f 3 -5032 -3419 5032
		mu 0 3 757 1069 1995
		f 3 -1465 5033 -3817
		mu 0 3 133 169 2089
		f 3 -3809 -3807 -5034
		mu 0 3 169 2088 2089
		f 3 5034 5035 5036
		mu 0 3 2303 1270 2304
		f 3 5037 -2491 -5035
		mu 0 3 2303 1709 1270
		f 3 5038 -959 -3844
		mu 0 3 2099 835 837
		f 3 -957 5039 5040
		mu 0 3 836 835 2305
		f 3 5041 -2957 5042
		mu 0 3 1749 1865 75
		f 3 -5043 -78 -3381
		mu 0 3 1749 75 74
		f 3 -3841 -2352 5043
		mu 0 3 2098 642 819
		f 3 -5039 -5044 -5040
		mu 0 3 835 2099 2305
		f 3 -1799 5044 -4093
		mu 0 3 1388 1390 182
		f 3 5045 -4321 -4319
		mu 0 3 2093 1390 1020
		f 3 -2521 5046 -2517
		mu 0 3 154 1719 1718
		f 3 5047 5048 -2158
		mu 0 3 49 1719 1564
		f 3 5049 5050 -4496
		mu 0 3 2221 1943 2119
		f 3 5051 -4549 -3235
		mu 0 3 1943 2087 1053
		f 3 -5047 -5048 5052
		mu 0 3 1718 1719 49
		f 3 5053 5054 -4721
		mu 0 3 721 49 2267
		f 3 -4497 5055 5056
		mu 0 3 2221 428 2087
		f 3 -5057 -5052 -5050
		mu 0 3 2221 2087 1943
		f 3 5057 -801 -2518
		mu 0 3 1718 721 720
		f 3 -5053 -5054 -5058
		mu 0 3 1718 49 721
		f 3 -4165 5058 5059
		mu 0 3 52 1984 1316
		f 3 5060 -3380 -5059
		mu 0 3 1984 1750 1316
		f 3 -1185 5061 5062
		mu 0 3 1005 1004 1440
		f 3 5063 -3265 -3266
		mu 0 3 1006 1440 1443
		f 3 5064 -3312 5065
		mu 0 3 240 1523 1962
		f 3 -3314 -868 -5066
		mu 0 3 1962 771 240
		f 3 5066 -4244 -4243
		mu 0 3 2175 2176 56
		f 3 5067 5068 -1559
		mu 0 3 1255 1856 1254
		f 3 5069 5070 -1885
		mu 0 3 1436 1439 928
		f 3 5071 -2932 5072
		mu 0 3 547 1436 939
		f 3 5073 -2003 5074
		mu 0 3 2306 539 1491
		f 3 -5074 5075 5076
		mu 0 3 539 2306 2307
		f 3 -1490 -1192 5077
		mu 0 3 514 1010 1009
		f 3 -5078 -3340 -551
		mu 0 3 514 1009 515
		f 3 5078 -2532 -2534
		mu 0 3 1725 1724 159
		f 3 5079 -2173 5080
		mu 0 3 1724 1569 1568
		f 3 5081 5082 5083
		mu 0 3 613 2308 961
		f 3 -2078 -5084 -1123
		mu 0 3 960 613 961
		f 3 -482 5084 5085
		mu 0 3 453 452 366
		f 3 5086 -5079 5087
		mu 0 3 452 1724 1725
		f 3 -4195 -4193 5088
		mu 0 3 2083 1169 180
		f 3 5089 -187 -3881
		mu 0 3 1437 180 179
		f 3 -2536 -386 5090
		mu 0 3 1725 364 366
		f 3 -5088 -5091 -5085
		mu 0 3 452 1725 366
		f 3 5091 -4201 -3209
		mu 0 3 1544 1153 265
		f 3 5092 -1400 -5092
		mu 0 3 1544 1154 1153
		f 3 5093 5094 5095
		mu 0 3 2200 652 1996
		f 3 5096 5097 -5095
		mu 0 3 652 2309 1996
		f 3 -1995 -3087 5098
		mu 0 3 870 1485 1903
		f 3 -4238 -5099 -3097
		mu 0 3 1907 870 1903
		f 3 -738 5099 5100
		mu 0 3 448 672 2169
		f 3 5101 -4202 -4206
		mu 0 3 2169 1384 2168
		f 3 -4844 5102 -4842
		mu 0 3 333 193 937
		f 3 -2901 -5103 -200
		mu 0 3 192 937 193
		f 3 -1023 5103 5104
		mu 0 3 888 887 183
		f 3 5105 5106 -2942
		mu 0 3 888 991 1000
		f 3 -1994 5107 5108
		mu 0 3 1485 1399 2310
		f 3 -3088 5109 -2384
		mu 0 3 1083 1904 1484
		f 3 5110 -3033 5111
		mu 0 3 637 1888 1556
		f 3 5112 -5112 -3643
		mu 0 3 1657 637 1556
		f 3 5113 -3769 5114
		mu 0 3 1535 296 472
		f 3 -3249 -3251 -5114
		mu 0 3 1535 1948 296
		f 3 -2822 5115 -1934
		mu 0 3 1462 1818 486
		f 3 5116 -3678 -5116
		mu 0 3 1818 774 486
		f 3 -4698 -4699 5117
		mu 0 3 823 816 1661
		f 3 5118 -2393 -4400
		mu 0 3 1606 1661 1660
		f 3 5119 5120 5121
		mu 0 3 225 1882 2311
		f 3 -420 -1098 5122
		mu 0 3 394 393 942
		f 3 5123 -4126 -3735
		mu 0 3 2071 1094 2069
		f 3 5124 -1311 5125
		mu 0 3 2312 1092 1094
		f 3 -5123 5126 -5122
		mu 0 3 2311 2313 225
		f 3 5127 5128 5129
		mu 0 3 2314 1472 2313
		f 3 5130 -3237 5131
		mu 0 3 2315 1944 630
		f 3 5132 5133 -560
		mu 0 3 522 2316 523
		f 3 5134 -2373 -2377
		mu 0 3 714 740 1258
		f 3 -793 -830 -5135
		mu 0 3 714 147 740
		f 3 5135 -4731 5136
		mu 0 3 745 2272 2273
		f 3 5137 5138 -1327
		mu 0 3 1102 2317 1103
		f 3 5139 -4944 -4942
		mu 0 3 510 738 841
		f 3 -3550 -5140 -826
		mu 0 3 736 738 510
		f 3 5140 -3407 -400
		mu 0 3 376 821 377
		f 3 -2763 -1752 5141
		mu 0 3 376 1107 1362
		f 3 5142 -2359 5143
		mu 0 3 765 1647 1648
		f 3 5144 -860 -5144
		mu 0 3 1648 766 765
		f 3 -1656 5145 -2511
		mu 0 3 493 764 1149
		f 3 -5146 -3982 5146
		mu 0 3 1149 764 767
		f 3 -2577 -1976 5147
		mu 0 3 677 1477 1476
		f 3 -4923 5148 -345
		mu 0 3 266 677 330
		f 3 -5147 5149 -3983
		mu 0 3 1149 767 583
		f 3 -1661 -633 -5150
		mu 0 3 767 584 583
		f 3 5150 5151 -4632
		mu 0 3 2246 1356 2247
		f 3 -1739 5152 5153
		mu 0 3 146 1356 1441
		f 3 5154 -3227 5155
		mu 0 3 579 1321 600
		f 3 5156 -4715 5157
		mu 0 3 579 2265 771
		f 3 5158 5159 -5154
		mu 0 3 1441 1004 146
		f 3 -5159 -1889 -5062
		mu 0 3 1004 1441 1440
		f 3 5160 -1406 5161
		mu 0 3 2318 1156 1158
		f 3 5162 -3228 5163
		mu 0 3 2318 1159 1321
		f 3 -2331 5164 -2327
		mu 0 3 1317 67 810
		f 3 -73 5165 5166
		mu 0 3 67 69 2319
		f 3 -3814 -773 5167
		mu 0 3 2091 697 699
		f 3 5168 5169 5170
		mu 0 3 2320 2321 699
		f 3 5171 -4824 -4825
		mu 0 3 1002 208 195
		f 3 -5172 -2591 -216
		mu 0 3 208 1002 206
		f 3 5172 -5168 -5170
		mu 0 3 2321 2091 699
		f 3 -5173 -1974 -3811
		mu 0 3 2090 761 702
		f 3 5173 5174 5175
		mu 0 3 2322 1892 1155
		f 3 -3047 -48 5176
		mu 0 3 1892 44 43
		f 3 -3437 -555 5177
		mu 0 3 815 442 518
		f 3 -4528 -4525 -5178
		mu 0 3 518 2224 815
		f 3 5178 -114 -2622
		mu 0 3 262 105 107
		f 3 -1983 -5179 -4099
		mu 0 3 1480 105 262
		f 3 5179 -3384 5180
		mu 0 3 2323 1987 994
		f 3 -5181 -1172 5181
		mu 0 3 2323 994 993
		f 3 5182 -1585 5183
		mu 0 3 2324 935 1269
		f 3 5184 5185 5186
		mu 0 3 2325 370 2326
		f 3 5187 -1392 -3436
		mu 0 3 814 1147 442
		f 3 -4471 -5188 5188
		mu 0 3 1893 1147 814
		f 3 5189 -5184 5190
		mu 0 3 370 2324 1269
		f 3 5191 -1588 -3805
		mu 0 3 2088 1269 829
		f 3 5192 5193 -1393
		mu 0 3 1147 593 443
		f 3 -646 -473 -5194
		mu 0 3 593 444 443
		f 3 5194 -2704 -2699
		mu 0 3 1776 1293 1140
		f 3 -1232 5195 5196
		mu 0 3 6 1037 534
		f 3 -3569 5197 -966
		mu 0 3 842 1924 843
		f 3 -5198 5198 -3153
		mu 0 3 843 1924 313
		f 3 -1631 5199 -983
		mu 0 3 855 859 856
		f 3 -2095 5200 5201
		mu 0 3 1098 1534 856
		f 3 -1905 5202 -4756
		mu 0 3 1447 1445 789
		f 3 -5203 5203 -1305
		mu 0 3 789 1445 1090
		f 3 5204 -2962 -2260
		mu 0 3 454 1867 1604
		f 3 -4447 -3568 -5205
		mu 0 3 454 1924 1867
		f 3 -4137 -4139 5205
		mu 0 3 2155 831 1533
		f 3 -1317 5206 -2093
		mu 0 3 1098 1096 1533
		f 3 5207 -3824 -1168
		mu 0 3 991 183 992
		f 3 -5208 -5106 -5105
		mu 0 3 183 991 888
		f 3 5208 -5010 -5008
		mu 0 3 468 470 853
		f 3 -749 -5209 -3494
		mu 0 3 680 470 468
		f 3 -5118 -5119 5209
		mu 0 3 823 1661 1606
		f 3 -5210 5210 -1195
		mu 0 3 823 1606 1012
		f 3 5211 -1783 -3700
		mu 0 3 329 1378 1352
		f 3 -346 -3604 5212
		mu 0 3 329 330 763
		f 3 5213 -779 5214
		mu 0 3 1228 424 704
		f 3 -5215 5215 -1516
		mu 0 3 1228 704 1227
		f 3 -1511 5216 -5216
		mu 0 3 704 1225 1227
		f 3 5217 -4152 -4151
		mu 0 3 2158 1225 1077
		f 3 -5192 5218 5219
		mu 0 3 1269 2088 2327
		f 3 -3808 5220 -5219
		mu 0 3 2088 168 2327
		f 3 5221 5222 5223
		mu 0 3 2328 598 2329
		f 3 -3639 5224 5225
		mu 0 3 2040 2041 2330
		f 3 5226 -2403 5227
		mu 0 3 516 189 1666
		f 3 -1816 -5227 5228
		mu 0 3 1403 189 516
		f 3 -1582 -1109 5229
		mu 0 3 1267 947 948
		f 3 5230 5231 5232
		mu 0 3 395 948 2331
		f 3 5233 -5024 5234
		mu 0 3 1156 1318 1274
		f 3 5235 -5234 5236
		mu 0 3 2332 1318 1156
		f 3 -5231 5237 -5230
		mu 0 3 948 395 1267
		f 3 -1584 5238 -3525
		mu 0 3 1072 1268 138
		f 3 5239 -1321 -3906
		mu 0 3 2114 1099 1100
		f 3 5240 5241 -5240
		mu 0 3 2333 2334 1739
		f 3 5242 5243 -4857
		mu 0 3 1974 1975 2283
		f 3 -4154 -1463 -5243
		mu 0 3 42 1197 1196
		f 3 -2920 5244 -4978
		mu 0 3 1853 1852 1022
		f 3 -4318 -5245 -3822
		mu 0 3 2093 1022 1852
		f 3 5245 -2531 -2177
		mu 0 3 1570 159 968
		f 3 -2176 -2208 5246
		mu 0 3 1570 954 1583
		f 3 5247 -424 -146
		mu 0 3 2335 395 396
		f 3 -5238 -5248 -5239
		mu 0 3 1267 395 2335
		f 3 5248 -734 5249
		mu 0 3 159 669 668
		f 3 -5249 -5246 5250
		mu 0 3 669 159 1570
		f 3 5251 5252 5253
		mu 0 3 2077 2336 2337
		f 3 5254 -5252 -3756
		mu 0 3 148 2336 2077
		f 3 5255 5256 -4894
		mu 0 3 852 1262 1626
		f 3 -1565 -1573 -5256
		mu 0 3 852 1259 1262
		f 3 -4236 5257 -3143
		mu 0 3 58 1164 1524
		f 3 -1415 5258 -5258
		mu 0 3 1164 1163 1524
		f 3 -2023 -2031 5259
		mu 0 3 1503 513 798
		f 3 -5260 -906 -4044
		mu 0 3 1503 798 797
		f 3 5260 -1838 5261
		mu 0 3 2338 3 1413
		f 3 -4522 5262 -4905
		mu 0 3 2222 3 2291
		f 3 5263 5264 5265
		mu 0 3 536 2339 2173
		f 3 -2595 5266 -578
		mu 0 3 538 1743 536
		f 3 5267 -3172 5268
		mu 0 3 1382 1929 113
		f 3 -2740 -5269 -4426
		mu 0 3 1381 1382 113
		f 3 5269 5270 5271
		mu 0 3 2340 2341 550
		f 3 5272 -594 -5271
		mu 0 3 2341 551 550
		f 3 5273 -360 -4453
		mu 0 3 1091 341 343
		f 3 5274 -5274 -2651
		mu 0 3 1762 341 1091
		f 3 -4985 5275 -428
		mu 0 3 205 1336 400
		f 3 -5276 5276 -1914
		mu 0 3 400 1336 1452
		f 3 5277 5278 -4644
		mu 0 3 2249 2342 2250
		f 3 5279 -3727 -4501
		mu 0 3 1540 2066 1538
		f 3 -3103 5280 -1522
		mu 0 3 1233 1595 1231
		f 3 -5281 -2941 5281
		mu 0 3 1231 1595 1859
		f 3 -5120 -272 5282
		mu 0 3 1882 225 260
		f 3 -2826 5283 -5283
		mu 0 3 260 1828 1882
		f 3 -5072 5284 -5070
		mu 0 3 1436 547 1439
		f 3 -589 -3783 -5285
		mu 0 3 547 546 1439
		f 3 5285 5286 -3596
		mu 0 3 2034 227 1817
		f 3 -2824 -271 5287
		mu 0 3 1827 260 227
		f 3 -2974 5288 -2972
		mu 0 3 905 1851 192
		f 3 -2910 -2902 -5289
		mu 0 3 1851 1849 192
		f 3 -4367 5289 -2421
		mu 0 3 1050 1935 786
		f 3 -3870 5290 -3869
		mu 0 3 232 104 1935
		f 3 -4429 -4430 5291
		mu 0 3 462 1744 675
		f 3 5292 -5292 -741
		mu 0 3 674 462 675
		f 3 5293 -4344 -2433
		mu 0 3 1015 1934 362
		f 3 5294 -3847 -3846
		mu 0 3 1934 100 570
		f 3 5295 -1893 -3317
		mu 0 3 1177 1443 321
		f 3 5296 5297 -4729
		mu 0 3 2272 2343 1177
		f 3 5298 5299 -789
		mu 0 3 712 1966 713
		f 3 -2890 -2332 5300
		mu 0 3 1638 1636 1635
		f 3 5301 5302 5303
		mu 0 3 2001 150 2203
		f 3 -5302 -3434 5304
		mu 0 3 150 2001 2002
		f 3 5305 -1303 5306
		mu 0 3 2344 1089 1088
		f 3 -2002 5307 -2182
		mu 0 3 1489 1089 1574
		f 3 -3712 5308 5309
		mu 0 3 1508 2062 89
		f 3 -3074 -5310 -1070
		mu 0 3 808 1508 89
		f 3 5310 5311 -2084
		mu 0 3 580 269 1024
		f 3 -3662 -1215 -5312
		mu 0 3 269 1025 1024
		f 3 5312 -724 5313
		mu 0 3 434 657 659
		f 3 5314 5315 -1932
		mu 0 3 657 2139 661
		f 3 5316 5317 -3361
		mu 0 3 1844 2261 1842
		f 3 5318 -4695 5319
		mu 0 3 20 2261 2260
		f 3 -264 5320 -4962
		mu 0 3 251 253 1816
		f 3 5321 -4187 -2801
		mu 0 3 1816 1654 1328
		f 3 -3431 -3539 5322
		mu 0 3 1999 2000 817
		f 3 -5305 5323 -940
		mu 0 3 150 2002 822
		f 3 5324 -2156 -2519
		mu 0 3 154 1563 1062
		f 3 -2186 -2157 5325
		mu 0 3 1575 1562 1563
		f 3 5326 5327 -934
		mu 0 3 708 2345 817
		f 3 5328 5329 -2047
		mu 0 3 1514 1806 708
		f 3 5330 -161 5331
		mu 0 3 1061 154 153
		f 3 -5331 5332 -5325
		mu 0 3 154 1061 1563
		f 3 5333 -2908 -2973
		mu 0 3 1170 1850 1851
		f 3 -4196 -3782 -5334
		mu 0 3 1170 2083 1850
		f 3 -4245 -4255 5334
		mu 0 3 93 2177 2180
		f 3 -5335 5335 -1003
		mu 0 3 93 2180 871
		f 3 -3449 5336 5337
		mu 0 3 2006 773 2008
		f 3 -2223 5338 -5337
		mu 0 3 773 1589 2008
		f 3 5339 5340 -3771
		mu 0 3 497 1044 2078
		f 3 -5340 -2350 -1241
		mu 0 3 1044 497 498
		f 3 -1503 5341 -2548
		mu 0 3 1220 1219 1023
		f 3 5342 -3025 5343
		mu 0 3 2266 581 1023
		f 3 5344 5345 5346
		mu 0 3 2325 2346 932
		f 3 5347 5348 -3936
		mu 0 3 932 2347 171
		f 3 -2025 5349 -2130
		mu 0 3 541 1504 644
		f 3 -5350 -4066 -706
		mu 0 3 644 1504 645
		f 3 5350 -5232 -1108
		mu 0 3 946 2331 948
		f 3 -4173 5351 5352
		mu 0 3 946 124 2348
		f 3 5353 -3468 5354
		mu 0 3 1051 1512 2011
		f 3 -5354 -1251 -2471
		mu 0 3 1512 1051 156
		f 3 5355 -879 5356
		mu 0 3 142 623 781
		f 3 -4432 -4431 -5357
		mu 0 3 781 1633 142
		f 3 -2721 -1632 5357
		mu 0 3 1786 858 855
		f 3 -3000 5358 -3791
		mu 0 3 1879 1786 2084
		f 3 -5051 -3236 5359
		mu 0 3 2119 1943 1052
		f 3 -5360 -4889 -4891
		mu 0 3 2119 1052 1511
		f 3 -3441 5360 5361
		mu 0 3 473 2003 2004
		f 3 -5362 -3444 5362
		mu 0 3 473 2004 1765
		f 3 -3760 -1745 5363
		mu 0 3 1361 302 1360
		f 3 -4633 5364 -4629
		mu 0 3 1547 2247 2245
		f 3 -3571 -3570 5365
		mu 0 3 459 1867 842
		f 3 -5366 -968 -4588
		mu 0 3 459 842 844
		f 3 5366 -4155 5367
		mu 0 3 2172 1838 1836
		f 3 -4915 5368 5369
		mu 0 3 2292 2293 13
		f 3 5370 -3819 -3820
		mu 0 3 1428 2092 685
		f 3 -5371 -2935 5371
		mu 0 3 2092 1428 1111
		f 3 -2806 5372 -2803
		mu 0 3 776 1819 1818
		f 3 -5117 -5373 5373
		mu 0 3 774 1818 1819
		f 3 -2318 5374 5375
		mu 0 3 1627 1630 2349
		f 3 5376 5377 5378
		mu 0 3 2350 2351 1906
		f 3 5379 -2356 5380
		mu 0 3 506 1645 1646
		f 3 -401 5381 -4904
		mu 0 3 60 377 506
		f 3 -554 5382 -2926
		mu 0 3 518 517 1325
		f 3 -5383 -593 -1683
		mu 0 3 1325 517 549
		f 3 5383 -2355 -1770
		mu 0 3 507 1646 1370
		f 3 -542 -5381 -5384
		mu 0 3 507 506 1646
		f 3 5384 5385 5386
		mu 0 3 66 62 2352
		f 3 -3514 5387 -69
		mu 0 3 65 2353 66
		f 3 -1675 5388 -3313
		mu 0 3 770 1321 771
		f 3 -5155 -5158 -5389
		mu 0 3 1321 579 771
		f 3 -67 5389 -2814
		mu 0 3 63 62 1822
		f 3 5390 -5385 5391
		mu 0 3 2354 62 66
		f 3 5392 -4952 -3559
		mu 0 3 1834 1877 1139
		f 3 -5393 -2854 5393
		mu 0 3 1877 1834 1833
		f 3 -5020 -2503 5394
		mu 0 3 1712 1716 1713
		f 3 -3448 5395 -5395
		mu 0 3 1713 327 1712
		f 3 -4177 5396 5397
		mu 0 3 120 1031 1929
		f 3 -5398 -5268 -1788
		mu 0 3 120 1929 1382
		f 3 5398 5399 -3345
		mu 0 3 1971 1651 272
		f 3 -2364 5400 -4584
		mu 0 3 1652 1651 2236
		f 3 5401 5402 -3785
		mu 0 3 1151 2355 1148
		f 3 -3176 5403 -5402
		mu 0 3 1151 495 2355
		f 3 -1836 -1761 5404
		mu 0 3 1411 1365 1291
		f 3 -5262 5405 5406
		mu 0 3 2338 1413 1291
		f 3 -3984 -632 5407
		mu 0 3 1150 583 582
		f 3 -5235 5408 -1404
		mu 0 3 1156 1274 1157
		f 3 -1017 -2273 5409
		mu 0 3 882 881 110
		f 3 -5410 5410 5411
		mu 0 3 882 110 2356
		f 3 -2648 -5275 5412
		mu 0 3 287 341 1762
		f 3 5413 -4085 -5413
		mu 0 3 1762 1444 287
		f 3 -5412 5414 -2836
		mu 0 3 882 2356 1692
		f 3 -1207 -5415 -4161
		mu 0 3 1019 1018 2161
		f 3 -5374 -3677 5415
		mu 0 3 774 1819 1809
		f 3 -2784 -870 -5416
		mu 0 3 1809 775 774
		f 3 -1916 -2096 5416
		mu 0 3 1453 856 1535
		f 3 -5417 -5115 5417
		mu 0 3 1453 1535 472
		f 3 -2785 -1116 5418
		mu 0 3 958 955 954
		f 3 -5419 -2178 -1131
		mu 0 3 958 954 968
		f 3 -1401 5419 -2452
		mu 0 3 1152 1154 1690
		f 3 5420 -3486 -3481
		mu 0 3 1690 2013 491
		f 3 5421 -5160 -1184
		mu 0 3 1003 146 1004
		f 3 -2374 -831 -5422
		mu 0 3 1003 740 146
		f 3 -4105 5422 -1230
		mu 0 3 1493 1496 2357
		f 3 5423 -5423 5424
		mu 0 3 2358 2357 1496
		f 3 5425 -1875 -4658
		mu 0 3 388 973 1431
		f 3 5426 -5426 -4049
		mu 0 3 2134 973 388
		f 3 -5065 -249 5427
		mu 0 3 1523 240 239
		f 3 -2066 -5428 -1106
		mu 0 3 946 1523 239
		f 3 -4038 -2402 5428
		mu 0 3 2134 1666 974
		f 3 -5429 -1144 -5427
		mu 0 3 2134 974 973
		f 3 5429 -504 -2894
		mu 0 3 1848 472 474
		f 3 -3768 -5418 -5430
		mu 0 3 1848 1453 472
		f 3 5430 5431 -4305
		mu 0 3 1916 2359 2197
		f 3 5432 -2980 5433
		mu 0 3 210 1813 1872
		f 3 5434 5435 -2361
		mu 0 3 1647 383 1649
		f 3 5436 -5143 -3196
		mu 0 3 1937 1647 765
		f 3 -3754 5437 -4973
		mu 0 3 2049 1768 88
		f 3 5438 -2671 -5438
		mu 0 3 1768 1769 88
		f 3 -4515 -3002 5439
		mu 0 3 2085 1880 1182
		f 3 -4538 5440 5441
		mu 0 3 1296 2085 326
		f 3 -4463 5442 -4460
		mu 0 3 455 825 1097
		f 3 -4600 -5443 -943
		mu 0 3 824 1097 825
		f 3 5443 -505 5444
		mu 0 3 1182 475 326
		f 3 -5445 -5441 -5440
		mu 0 3 1182 326 2085
		f 3 5445 -270 -3012
		mu 0 3 413 257 259
		f 3 -3230 5446 -2143
		mu 0 3 1552 257 1557
		f 3 -4058 5447 5448
		mu 0 3 2136 1245 202
		f 3 -606 -5448 -4749
		mu 0 3 560 202 1245
		f 3 5449 -1038 -4491
		mu 0 3 1498 901 900
		f 3 -5450 -2012 5450
		mu 0 3 901 1498 665
		f 3 -4053 5451 -3034
		mu 0 3 1888 2136 201
		f 3 -209 -5452 -5449
		mu 0 3 202 201 2136
		f 3 5452 -5451 -2015
		mu 0 3 1499 901 665
		f 3 -1640 -5453 -4615
		mu 0 3 1302 901 1499
		f 3 -5169 5453 -854
		mu 0 3 2321 2320 1773
		f 3 -2687 -2689 5454
		mu 0 3 698 1265 1773
		f 3 5455 5456 -152
		mu 0 3 144 573 145
		f 3 -4480 -5456 -2198
		mu 0 3 1430 573 144
		f 3 5457 -1942 -3079
		mu 0 3 778 1464 1085
		f 3 -4492 -2834 -5458
		mu 0 3 778 900 1464
		f 3 -3036 5458 -695
		mu 0 3 634 1812 635
		f 3 -2794 -3288 -5459
		mu 0 3 1812 379 635
		f 3 -5214 5459 -3933
		mu 0 3 424 1228 1078
		f 3 -4809 -1286 -5460
		mu 0 3 1228 1079 1078
		f 3 5460 5461 5462
		mu 0 3 927 1043 2360
		f 3 -5461 -1076 -1832
		mu 0 3 1043 927 926
		f 3 5463 -1677 -4416
		mu 0 3 197 1323 1322
		f 3 -1570 -4003 -5464
		mu 0 3 197 1260 1323
		f 3 -4374 -2788 5464
		mu 0 3 1562 927 922
		f 3 -5465 -1264 -2155
		mu 0 3 1562 922 1062
		f 3 -137 -5006 5465
		mu 0 3 130 129 1550
		f 3 -2126 -1083 -5466
		mu 0 3 1550 932 130
		f 3 5466 -3287 -3290
		mu 0 3 1871 1745 635
		f 3 -5467 5467 -3707
		mu 0 3 1745 1871 542
		f 3 5468 5469 -4128
		mu 0 3 22 1978 1889
		f 3 -4608 -5469 -1231
		mu 0 3 1036 1978 22
		f 3 5470 -3190 -3930
		mu 0 3 1900 219 655
		f 3 -5471 -3070 -227
		mu 0 3 219 1900 220
		f 3 5471 5472 5473
		mu 0 3 2216 2361 117
		f 3 -125 5474 -1590
		mu 0 3 118 117 1271
		f 3 -3853 -2987 5475
		mu 0 3 1331 653 218
		f 3 -2884 -1696 -5476
		mu 0 3 218 1332 1331
		f 3 5476 -5041 5477
		mu 0 3 1767 836 2305
		f 3 5478 -2665 -5477
		mu 0 3 1767 1766 836
		f 3 -4198 5479 -4199
		mu 0 3 719 248 1939
		f 3 -4773 -5480 -1851
		mu 0 3 1419 1939 248
		f 3 -1093 -4488 5480
		mu 0 3 939 931 936
		f 3 -5073 -5481 -2931
		mu 0 3 547 939 936
		f 3 5481 5482 -3268
		mu 0 3 488 1152 1952
		f 3 -1399 -5482 -3210
		mu 0 3 1153 1152 488
		f 3 5483 -4552 -1179
		mu 0 3 1000 1001 890
		f 3 -2943 -5484 -5107
		mu 0 3 991 1001 1000
		f 3 -4267 5484 -720
		mu 0 3 656 1448 177
		f 3 5485 -1684 -185
		mu 0 3 177 1326 178
		f 3 5486 -1180 -1025
		mu 0 3 889 999 890
		f 3 5487 -4878 5488
		mu 0 3 2362 2289 1832
		f 3 5489 -4352 5490
		mu 0 3 2363 2207 861
		f 3 -5491 -993 5491
		mu 0 3 2363 861 711
		f 3 5492 -1082 -1092
		mu 0 3 938 889 931
		f 3 5493 5494 -5493
		mu 0 3 938 2362 889
		f 3 5495 -2681 -3262
		mu 0 3 1416 734 1082
		f 3 -5496 -2219 -823
		mu 0 3 734 1416 735
		f 3 -4118 -4119 5496
		mu 0 3 891 1942 1941
		f 3 -1453 -5497 -3220
		mu 0 3 1189 891 1941
		f 3 -4612 5497 -4610
		mu 0 3 642 2042 374
		f 3 -396 -5498 -3640
		mu 0 3 375 374 2042
		f 3 5498 -644 -3052
		mu 0 3 1896 594 593
		f 3 5499 -5499 5500
		mu 0 3 2364 594 1896
		f 3 -1652 -5012 5501
		mu 0 3 416 1310 1116
		f 3 -2142 5502 5503
		mu 0 3 1116 1557 1553
		f 3 -3992 -2442 5504
		mu 0 3 1886 1686 739
		f 3 5505 -3028 -5505
		mu 0 3 739 1368 1886
		f 3 -446 5506 -4017
		mu 0 3 417 416 1553
		f 3 -5502 -5504 -5507
		mu 0 3 416 1116 1553
		f 3 -1496 -1506 5507
		mu 0 3 1214 898 1215
		f 3 -3956 -5508 -3954
		mu 0 3 1115 1214 1215
		f 3 -4225 5508 -4223
		mu 0 3 903 1938 681
		f 3 -4802 -750 -5509
		mu 0 3 1938 682 681
		f 3 5509 -2492 -5500
		mu 0 3 2364 592 594
		f 3 5510 5511 -5510
		mu 0 3 2364 2365 592
		f 3 -2086 5512 -5311
		mu 0 3 580 602 269
		f 3 -657 -4144 -5513
		mu 0 3 602 604 269
		f 3 5513 -1375 -877
		mu 0 3 779 1137 780
		f 3 -5514 -3764 -3078
		mu 0 3 1137 779 1710
		f 3 -4640 -4641 5514
		mu 0 3 2248 847 2024
		f 3 5515 -5082 -670
		mu 0 3 615 2308 613
		f 3 -5098 5516 -3421
		mu 0 3 1996 2309 1995
		f 3 5517 -3125 5518
		mu 0 3 2366 1086 1918
		f 3 5519 -3516 -4642
		mu 0 3 2026 2025 2024
		f 3 -3513 -5520 5520
		mu 0 3 2022 2021 1788
		f 3 -269 -4467 5521
		mu 0 3 259 258 875
		f 3 -5522 -3010 5522
		mu 0 3 259 875 892
		f 3 -5290 -5291 5523
		mu 0 3 786 1935 104
		f 3 -5524 -110 -890
		mu 0 3 786 104 103
		f 3 5524 -5295 -5294
		mu 0 3 1015 100 1934
		f 3 -107 -5525 -1200
		mu 0 3 101 100 1015
		f 3 5525 -598 -418
		mu 0 3 391 553 304
		f 3 5526 -5526 -4999
		mu 0 3 2033 553 391
		f 3 -1769 5527 -3029
		mu 0 3 1368 1369 1688
		f 3 -1771 -2445 -5528
		mu 0 3 1369 1370 1688
		f 3 5528 -3798 5529
		mu 0 3 743 748 1251
		f 3 -1553 -834 -5530
		mu 0 3 1251 741 743
		f 3 -3952 5530 -3412
		mu 0 3 1397 731 1396
		f 3 -821 -1846 -5531
		mu 0 3 731 733 1396
		f 3 5531 -1501 -2171
		mu 0 3 1500 1218 595
		f 3 -5532 -3304 -2690
		mu 0 3 1218 1500 1076
		f 3 5532 -4379 5533
		mu 0 3 1644 2211 909
		f 3 -5534 -2346 -4839
		mu 0 3 1644 909 1637
		f 3 5534 -1577 -4722
		mu 0 3 1377 763 1264
		f 3 -5213 5535 -5212
		mu 0 3 329 763 1378
		f 3 -2481 -258 5536
		mu 0 3 1705 245 247
		f 3 -743 -3634 5537
		mu 0 3 676 675 969
		f 3 -5141 -5142 5538
		mu 0 3 821 376 1362
		f 3 -5539 -4780 -1475
		mu 0 3 821 1362 1202
		f 3 5539 5540 -463
		mu 0 3 433 759 434
		f 3 -4075 5541 -5540
		mu 0 3 433 2141 759
		f 3 -3110 5542 -3108
		mu 0 3 402 1747 1911
		f 3 -4636 -4634 5543
		mu 0 3 2031 1746 2204
		f 3 5544 -1227 5545
		mu 0 3 876 1032 1034
		f 3 -4466 -4747 -5545
		mu 0 3 876 258 1032
		f 3 -1386 -1388 5546
		mu 0 3 1145 1144 846
		f 3 -5547 -2811 5547
		mu 0 3 1145 846 1820
		f 3 5548 -3403 -2678
		mu 0 3 575 1643 1066
		f 3 -2891 -5549 5549
		mu 0 3 1846 1643 575
		f 3 5550 -2426 -4100
		mu 0 3 1802 1677 254
		f 3 -2767 -2766 -5551
		mu 0 3 1802 233 1677
		f 3 5551 -2827 -2819
		mu 0 3 1825 1829 1826
		f 3 5552 5553 -7
		mu 0 3 6 1824 7
		f 3 -4776 5554 5555
		mu 0 3 1420 1059 1419
		f 3 -5556 -1850 -4598
		mu 0 3 1420 1419 250
		f 3 5556 -5134 5557
		mu 0 3 2315 523 2316
		f 3 5558 -3242 5559
		mu 0 3 2367 1616 1945
		f 3 -1263 -5332 5560
		mu 0 3 1059 1061 153
		f 3 -5555 -5561 -4774
		mu 0 3 1419 1059 153
		f 3 5561 -5559 5562
		mu 0 3 2368 1616 2367
		f 3 -4664 -5562 5563
		mu 0 3 2252 1616 2368
		f 3 5564 -1756 5565
		mu 0 3 1364 1046 860
		f 3 5566 5567 5568
		mu 0 3 707 2369 1046
		f 3 -5356 -4646 5569
		mu 0 3 623 142 2250
		f 3 -5279 5570 -5570
		mu 0 3 2250 2342 623
		f 3 5571 -2897 -1446
		mu 0 3 1184 1740 1185
		f 3 -4507 -5572 -4606
		mu 0 3 274 1740 1184
		f 3 -2735 -2734 5572
		mu 0 3 1682 569 1793
		f 3 -5573 -4398 -2437
		mu 0 3 1682 1793 566
		f 3 5573 -1960 -4930
		mu 0 3 728 1470 747
		f 3 -811 -4784 -5574
		mu 0 3 728 727 1470
		f 3 5574 -4611 5575
		mu 0 3 1940 2041 642
		f 3 -5575 5576 -5225
		mu 0 3 2041 1940 2330;
	setAttr ".fc[3000:3499]"
		f 3 -3039 5577 -4129
		mu 0 3 1889 1890 10
		f 3 -11 -5578 -4540
		mu 0 3 11 10 1890
		f 3 5578 5579 -4120
		mu 0 3 2150 2151 2000
		f 3 5580 -4402 5581
		mu 0 3 2370 1670 2151
		f 3 -2617 5582 5583
		mu 0 3 1752 482 295
		f 3 -308 -5583 -514
		mu 0 3 293 295 482
		f 3 -3267 5584 -5529
		mu 0 3 743 1443 748
		f 3 5585 -5296 -5298
		mu 0 3 2343 1443 1177
		f 3 -4500 5586 -3941
		mu 0 3 244 429 2118
		f 3 -5587 -3943 -4890
		mu 0 3 2118 429 2119
		f 3 -3346 5587 5588
		mu 0 3 1972 272 1435
		f 3 5589 -1882 5590
		mu 0 3 2371 1435 267
		f 3 5591 -4565 -96
		mu 0 3 90 1748 91
		f 3 5592 -2956 5593
		mu 0 3 2372 90 1864
		f 3 5594 -5590 5595
		mu 0 3 2373 1435 2371
		f 3 5596 5597 -1778
		mu 0 3 1374 2371 1375
		f 3 -4444 -2341 5598
		mu 0 3 312 1516 1642
		f 3 -4590 -3663 -5599
		mu 0 3 1642 844 312
		f 3 5599 5600 -5597
		mu 0 3 1374 2374 2371
		f 3 5601 5602 -3348
		mu 0 3 1973 1972 1373
		f 3 5603 -1679 5604
		mu 0 3 1324 1322 414
		f 3 -4415 -5604 -4417
		mu 0 3 198 1322 1324
		f 3 -1699 5605 -652
		mu 0 3 599 1333 600
		f 3 -3671 -5156 -5606
		mu 0 3 1333 579 600
		f 3 5606 -3013 -5523
		mu 0 3 892 414 259
		f 3 -1681 -5605 -5607
		mu 0 3 892 1324 414
		f 3 5607 -3784 -3781
		mu 0 3 2083 1437 546
		f 3 -5090 -5608 -5089
		mu 0 3 180 1437 2083
		f 3 -4324 5608 -4917
		mu 0 3 2201 1827 2034
		f 3 -5286 -5609 -5288
		mu 0 3 227 2034 1827
		f 3 -1758 5609 -2865
		mu 0 3 1366 1365 2375
		f 3 -1100 -5610 -1835
		mu 0 3 943 2375 1365
		f 3 -3896 -3277 5610
		mu 0 3 1899 1329 325
		f 3 -5611 -337 -3068
		mu 0 3 1899 325 324
		f 3 -1103 5611 5612
		mu 0 3 32 944 949
		f 3 5613 -5613 -1759
		mu 0 3 1366 32 949
		f 3 -4188 5614 -4189
		mu 0 3 1328 1257 323
		f 3 -5615 -1564 -3059
		mu 0 3 323 1257 1252
		f 3 5615 -2276 -1308
		mu 0 3 410 1613 1091
		f 3 -5616 5616 -4306
		mu 0 3 1613 410 2198
		f 3 5617 -3415 5618
		mu 0 3 2376 1594 1994
		f 3 -5618 5619 5620
		mu 0 3 1594 2376 2157
		f 3 5621 -3466 -4614
		mu 0 3 1213 2010 1302
		f 3 -3473 -5622 -3472
		mu 0 3 1301 2010 1213
		f 3 -2883 5622 -2886
		mu 0 3 1332 1608 1845
		f 3 5623 -5623 -4147
		mu 0 3 2156 1845 1608
		f 3 -2502 5624 -3840
		mu 0 3 920 1715 236
		f 3 -5625 -3590 -245
		mu 0 3 236 1715 234
		f 3 -4877 -4874 5625
		mu 0 3 1832 1831 2242
		f 3 -2843 5626 -1024
		mu 0 3 888 1832 886
		f 3 -4333 -4984 5627
		mu 0 3 1451 2202 1998
		f 3 -4981 -5628 -4979
		mu 0 3 203 1451 1998
		f 3 -1918 5628 5629
		mu 0 3 1454 833 2377
		f 3 5630 -5629 -954
		mu 0 3 369 2377 833
		f 3 5631 -3401 5632
		mu 0 3 1165 979 163
		f 3 -5632 -1416 -3145
		mu 0 3 979 1165 1164
		f 3 5633 5634 5635
		mu 0 3 2378 2377 368
		f 3 -388 -5635 -5631
		mu 0 3 369 368 2377
		f 3 -4167 5636 -4170
		mu 0 3 959 1696 963
		f 3 -2459 5637 -5637
		mu 0 3 1696 1695 963
		f 3 -5314 5638 -464
		mu 0 3 434 659 435
		f 3 -5355 5639 -3470
		mu 0 3 1051 2011 1602
		f 3 5640 -1598 -3788
		mu 0 3 1521 1275 294
		f 3 5641 -5641 5642
		mu 0 3 1404 1275 1521
		f 3 5643 -802 -4720
		mu 0 3 2268 722 721
		f 3 -5644 -1578 -2688
		mu 0 3 722 2268 1773
		f 3 -3821 -3823 5644
		mu 0 3 2093 992 182
		f 3 -5645 -5045 -5046
		mu 0 3 2093 182 1390
		f 3 5645 5646 5647
		mu 0 3 2379 1573 2380
		f 3 5648 -2181 -5646
		mu 0 3 2379 1571 1573
		f 3 5649 -1208 -3215
		mu 0 3 1940 641 1019
		f 3 -5576 -703 -5650
		mu 0 3 1940 642 641
		f 3 5650 -225 -3849
		mu 0 3 2100 215 217
		f 3 -5145 5651 -3851
		mu 0 3 766 1648 2100
		f 3 -2358 -223 5652
		mu 0 3 1648 216 215
		f 3 -5651 -5652 -5653
		mu 0 3 215 2100 1648
		f 3 5653 -5273 5654
		mu 0 3 1854 551 2341
		f 3 -2924 -1682 -5654
		mu 0 3 1854 1325 551
		f 3 -2574 5655 -2576
		mu 0 3 679 1234 1477
		f 3 -1977 -5656 -4504
		mu 0 3 1236 1477 1234
		f 3 5656 -5033 5657
		mu 0 3 1088 757 1995
		f 3 -4928 -5657 -1302
		mu 0 3 1087 757 1088
		f 3 -3019 -2866 5658
		mu 0 3 1883 1839 1838
		f 3 -4220 5659 -5367
		mu 0 3 2172 1628 1838
		f 3 -4478 -751 5660
		mu 0 3 684 683 682
		f 3 -4804 -5661 5661
		mu 0 3 668 684 682
		f 3 5662 5663 -4832
		mu 0 3 1012 1605 2279
		f 3 -2262 -5663 -5211
		mu 0 3 1606 1605 1012
		f 3 -5250 5664 -167
		mu 0 3 159 668 160
		f 3 -5665 -5662 -4801
		mu 0 3 160 668 682
		f 3 -3142 -4757 5665
		mu 0 3 1030 1449 789
		f 3 -5666 -3169 5666
		mu 0 3 1030 789 1928
		f 3 -3159 -1061 5667
		mu 0 3 864 865 916
		f 3 -3718 5668 -408
		mu 0 3 384 864 385
		f 3 5669 -4508 -2584
		mu 0 3 475 1181 274
		f 3 -1443 -5670 -5444
		mu 0 3 1182 1181 475
		f 3 -3863 5670 5671
		mu 0 3 2103 2105 1626
		f 3 -5672 -5257 -4896
		mu 0 3 2103 1626 1262
		f 3 5672 -5111 -3035
		mu 0 3 634 1888 637
		f 3 5673 -4051 -5673
		mu 0 3 634 2135 1888
		f 3 5674 -5060 5675
		mu 0 3 2381 52 1316
		f 3 5676 -57 -5675
		mu 0 3 2381 53 52
		f 3 5677 -3900 -3214
		mu 0 3 1394 596 1393
		f 3 -5678 -2021 -649
		mu 0 3 596 1394 597
		f 3 5678 -3371 5679
		mu 0 3 1750 1982 1983
		f 3 -3373 -5679 -5061
		mu 0 3 1984 1982 1750
		f 3 5680 -4037 5681
		mu 0 3 1010 1666 2133
		f 3 -5228 -5681 -1489
		mu 0 3 516 1666 1010
		f 3 5682 -2091 -586
		mu 0 3 543 1532 544
		f 3 5683 -5683 -2088
		mu 0 3 427 1532 543
		f 3 5684 5685 5686
		mu 0 3 601 2382 1160
		f 3 5687 -5687 -2873
		mu 0 3 1157 601 1160
		f 3 -2100 -5684 5688
		mu 0 3 1538 1532 427
		f 3 -5689 -4499 -4502
		mu 0 3 1538 427 244
		f 3 5689 -3400 -5633
		mu 0 3 163 359 1165
		f 3 -1204 5690 -4046
		mu 0 3 101 1017 163
		f 3 -3521 -80 5691
		mu 0 3 1789 77 76
		f 3 -5692 -3194 5692
		mu 0 3 1789 76 1936
		f 3 -5691 5693 -5690
		mu 0 3 163 1017 359
		f 3 -5694 -3610 -378
		mu 0 3 359 1017 360
		f 3 -4684 -5293 5694
		mu 0 3 2258 462 674
		f 3 5695 -5695 5696
		mu 0 3 2383 2258 674
		f 3 5697 -4358 -1826
		mu 0 3 1113 1908 1232
		f 3 -3232 -5698 -4022
		mu 0 3 1558 1908 1113
		f 3 5698 -4441 -4443
		mu 0 3 311 1566 1516
		f 3 -4116 -2163 -5699
		mu 0 3 311 1565 1566
		f 3 -371 5699 5700
		mu 0 3 355 354 975
		f 3 5701 5702 5703
		mu 0 3 985 2384 2385
		f 3 -4442 -3796 5704
		mu 0 3 1567 1566 2086
		f 3 -4683 -5696 5705
		mu 0 3 2086 2258 2383
		f 3 5706 5707 5708
		mu 0 3 2386 2387 2388
		f 3 5709 5710 5711
		mu 0 3 2389 2390 2391
		f 3 -3540 5712 -3541
		mu 0 3 706 2000 1671
		f 3 -5580 -4123 -5713
		mu 0 3 2000 2151 1671
		f 3 -1099 -2758 5713
		mu 0 3 941 393 940
		f 3 -2485 5714 -5714
		mu 0 3 940 1707 941
		f 3 -1122 -4169 5715
		mu 0 3 960 959 1874
		f 3 -2993 -4289 -5716
		mu 0 3 1874 1875 960
		f 3 -2456 5716 5717
		mu 0 3 110 1693 2392
		f 3 -4160 5718 -5717
		mu 0 3 631 1617 2393
		f 3 5719 5720 5721
		mu 0 3 2394 1977 2153
		f 3 5722 -4846 -661
		mu 0 3 607 2280 608
		f 3 -1314 -4138 5723
		mu 0 3 1096 832 2155
		f 3 -5206 -5207 -5724
		mu 0 3 2155 1533 1096
		f 3 -2580 5724 5725
		mu 0 3 1736 1247 792
		f 3 -2244 -900 -5725
		mu 0 3 1247 791 792
		f 3 5726 5727 -1161
		mu 0 3 355 2391 988
		f 3 5728 -5712 -5727
		mu 0 3 355 2389 2391
		f 3 -86 -3368 5729
		mu 0 3 2395 1422 1981
		f 3 -3383 -5730 -3374
		mu 0 3 1985 2395 1981
		f 3 -276 5730 -3046
		mu 0 3 265 264 44
		f 3 -5731 -2809 -2807
		mu 0 3 44 264 1346
		f 3 -3385 5731 -1175
		mu 0 3 996 1986 997
		f 3 -3375 -3378 -5732
		mu 0 3 1986 1981 997
		f 3 -5669 -5668 5732
		mu 0 3 385 864 916
		f 3 -5733 -2146 -2148
		mu 0 3 385 916 174
		f 3 5733 5734 -4818
		mu 0 3 2044 2396 700
		f 3 -1320 5735 -3410
		mu 0 3 1100 700 1756
		f 3 5736 5737 -4966
		mu 0 3 2212 1784 1781
		f 3 -5737 -4390 -2715
		mu 0 3 1784 2212 1064
		f 3 -4864 5738 5739
		mu 0 3 2286 505 1957
		f 3 -1822 -4648 -5739
		mu 0 3 505 1405 1957
		f 3 -5009 5740 -2914
		mu 0 3 853 102 231
		f 3 -5741 -111 -3871
		mu 0 3 231 102 104
		f 3 -106 5741 -3848
		mu 0 3 100 99 568
		f 3 -4943 -2911 -5742
		mu 0 3 99 841 568
		f 3 -3911 -1901 5742
		mu 0 3 1448 557 1326
		f 3 -5485 -5743 -5486
		mu 0 3 177 1448 1326
		f 3 5743 -2738 -425
		mu 0 3 397 373 398
		f 3 -5744 5744 -2524
		mu 0 3 373 397 1720
		f 3 5745 -2952 5746
		mu 0 3 622 1860 1861
		f 3 -4975 5747 -3674
		mu 0 3 2049 1795 2050
		f 3 -1002 -3827 5748
		mu 0 3 868 870 2094
		f 3 -5749 -2546 -2579
		mu 0 3 1737 1728 1247
		f 3 5749 -172 -3565
		mu 0 3 989 165 164
		f 3 -3950 5750 -1166
		mu 0 3 103 1952 989
		f 3 5751 -3426 -4980
		mu 0 3 1536 1534 203
		f 3 -5201 -5752 -2097
		mu 0 3 856 1534 1536
		f 3 5752 -5750 -5751
		mu 0 3 1952 165 989
		f 3 -5483 -3270 -5753
		mu 0 3 1952 1152 165
		f 3 5753 -5287 -3598
		mu 0 3 1226 1817 227
		f 3 -1936 -2802 -5754
		mu 0 3 1226 776 1817
		f 3 -4781 -385 5754
		mu 0 3 2275 366 365
		f 3 -5755 -2667 5755
		mu 0 3 2275 365 1767
		f 3 -1085 5756 -2683
		mu 0 3 130 933 170
		f 3 -5757 -3937 -178
		mu 0 3 170 933 171
		f 3 5757 5758 -671
		mu 0 3 616 1254 617
		f 3 -5069 -2928 -5759
		mu 0 3 1254 1856 617
		f 3 -2693 5759 -1104
		mu 0 3 239 122 945
		f 3 -4172 -5760 -132
		mu 0 3 124 945 122
		f 3 -497 5760 -1524
		mu 0 3 468 467 1235
		f 3 -2639 -4095 -5761
		mu 0 3 467 1759 1235
		f 3 5761 -2717 5762
		mu 0 3 1067 1785 1783
		f 3 -3163 -3160 -5762
		mu 0 3 1067 1926 1785
		f 3 -1789 -2741 5763
		mu 0 3 121 1382 1380
		f 3 5764 -5764 -3627
		mu 0 3 2038 121 1380
		f 3 -5218 5765 -5217
		mu 0 3 1225 2158 1227
		f 3 -4150 -1514 -5766
		mu 0 3 2158 1070 1227
		f 3 -4354 5766 5767
		mu 0 3 710 2208 2363
		f 3 -5768 -5492 -786
		mu 0 3 710 2363 711
		f 3 -761 5768 5769
		mu 0 3 687 689 2397
		f 3 5770 -3774 5771
		mu 0 3 2369 2079 1591
		f 3 5772 -5328 5773
		mu 0 3 151 817 2345
		f 3 -3021 5774 5775
		mu 0 3 1884 1515 2398
		f 3 -4704 5776 -4703
		mu 0 3 1285 1699 155
		f 3 -2470 -163 -5777
		mu 0 3 1699 156 155
		f 3 5777 -1091 -2900
		mu 0 3 1849 548 937
		f 3 -2907 -5778 -2909
		mu 0 3 1850 548 1849
		f 3 5778 -2474 -142
		mu 0 3 134 1701 135
		f 3 -3553 -5779 -2123
		mu 0 3 1549 1701 134
		f 3 -2340 5779 -533
		mu 0 3 498 1641 499
		f 3 -4815 -4816 -5780
		mu 0 3 1641 1706 499
		f 3 5780 -2589 -1182
		mu 0 3 990 1741 1002
		f 3 -2918 -2919 -5781
		mu 0 3 990 1852 1741
		f 3 5781 -4292 -4303
		mu 0 3 2197 209 730
		f 3 -5432 5782 -5782
		mu 0 3 2197 2359 209
		f 3 5783 5784 -2322
		mu 0 3 1632 2399 726
		f 3 5785 -5378 5786
		mu 0 3 2399 1906 2351
		f 3 5787 -2641 -1709
		mu 0 3 1336 555 1337
		f 3 -5788 -4987 -601
		mu 0 3 555 1336 554
		f 3 5788 -5786 -5784
		mu 0 3 1632 1906 2399
		f 3 -5789 5789 -3092
		mu 0 3 1906 1632 107
		f 3 5790 5791 -2514
		mu 0 3 283 1814 983
		f 3 -585 5792 -5791
		mu 0 3 283 542 1814
		f 3 -1115 5793 -4592
		mu 0 3 952 586 2238
		f 3 5794 5795 -5794
		mu 0 3 586 2028 2238
		f 3 -2716 -1266 5796
		mu 0 3 1783 1064 1063
		f 3 -5763 -5797 -2420
		mu 0 3 1067 1783 1063
		f 3 5797 -2849 -1544
		mu 0 3 794 1597 804
		f 3 -3923 -2242 -5798
		mu 0 3 794 1596 1597
		f 3 5798 5799 -4210
		mu 0 3 449 2400 2171
		f 3 5800 -3009 5801
		mu 0 3 2400 967 1465
		f 3 5802 -1064 -4754
		mu 0 3 917 919 918
		f 3 -4519 -5803 -4520
		mu 0 3 867 919 917
		f 3 -5800 -5802 5803
		mu 0 3 2171 2400 1465
		f 3 -5804 -4212 -4211
		mu 0 3 2171 1465 450
		f 3 5804 5805 -3113
		mu 0 3 1912 2401 1457
		f 3 -4921 5806 5807
		mu 0 3 1455 315 1457
		f 3 -4301 5808 -3398
		mu 0 3 1040 2196 1042
		f 3 -5809 -4299 -1774
		mu 0 3 1042 2196 1372
		f 3 -609 -3342 5809
		mu 0 3 561 335 667
		f 3 -5810 -2839 -3964
		mu 0 3 561 667 780
		f 3 -2543 -2431 5810
		mu 0 3 1726 243 1680
		f 3 -1617 5811 -3564
		mu 0 3 781 1286 1201
		f 3 5812 -1130 -1948
		mu 0 3 1467 965 967
		f 3 5813 -4365 5814
		mu 0 3 1467 2209 1386
		f 3 5815 5816 5817
		mu 0 3 733 2402 1103
		f 3 5818 -5816 5819
		mu 0 3 2403 2402 733
		f 3 5820 -3065 -4102
		mu 0 3 324 851 1802
		f 3 -977 -5821 -336
		mu 0 3 323 851 324
		f 3 -4579 5821 -4577
		mu 0 3 1064 2234 299
		f 3 -5822 -4770 -312
		mu 0 3 299 2234 300
		f 3 -5588 5822 -1883
		mu 0 3 1435 272 268
		f 3 -5823 -3660 -3661
		mu 0 3 268 272 1025
		f 3 -4553 -4554 5823
		mu 0 3 1700 784 176
		f 3 -5824 -4766 -2565
		mu 0 3 1700 176 1733
		f 3 -2649 5824 -358
		mu 0 3 341 1200 342
		f 3 -1473 -3831 -5825
		mu 0 3 1200 1201 342
		f 3 -5790 -2321 5825
		mu 0 3 107 1632 729
		f 3 -3683 -5826 -3680
		mu 0 3 2051 107 729
		f 3 5826 -5326 -5333
		mu 0 3 1061 1575 1563
		f 3 -2187 -5827 -1262
		mu 0 3 1060 1575 1061
		f 3 -3069 5827 -4396
		mu 0 3 1793 838 220
		f 3 -1657 -228 -5828
		mu 0 3 838 218 220
		f 3 -3850 5828 5829
		mu 0 3 766 217 1312
		f 3 -861 -5830 -1659
		mu 0 3 767 766 1312
		f 3 -525 5830 5831
		mu 0 3 490 492 2297
		f 3 5832 5833 5834
		mu 0 3 2404 480 2405
		f 3 -3123 5835 -3122
		mu 0 3 216 783 654
		f 3 -5836 -883 -718
		mu 0 3 654 783 655
		f 3 5836 5837 -5831
		mu 0 3 492 2406 2297
		f 3 -4956 5838 5839
		mu 0 3 481 2296 2407
		f 3 -3121 -717 5840
		mu 0 3 217 654 653
		f 3 -5829 -5841 -3852
		mu 0 3 1312 217 653
		f 3 5841 -3702 5842
		mu 0 3 2061 1905 2060
		f 3 -3697 5843 5844
		mu 0 3 2059 1485 1905
		f 3 -63 -3140 5845
		mu 0 3 59 58 1303
		f 3 -5846 -3833 -3834
		mu 0 3 59 1303 1801
		f 3 -4230 -4231 5846
		mu 0 3 562 805 1162
		f 3 -610 -5847 -1411
		mu 0 3 563 562 1162
		f 3 5847 -4701 -3274
		mu 0 3 337 1722 898
		f 3 -5848 -2527 -5027
		mu 0 3 1722 337 345
		f 3 -2791 -2792 5848
		mu 0 3 742 1003 1007
		f 3 -5849 -1188 -833
		mu 0 3 742 1007 743
		f 3 5849 -4246 -102
		mu 0 3 95 2178 93
		f 3 -4870 -5850 -4868
		mu 0 3 80 2178 95
		f 3 5850 -3501 -3499
		mu 0 3 1810 2017 893
		f 3 -4910 -5851 -4911
		mu 0 3 896 2017 1810
		f 3 5851 5852 -1418
		mu 0 3 1166 1922 1167
		f 3 -3139 -5852 -1642
		mu 0 3 1303 1922 1166
		f 3 -872 5853 -1031
		mu 0 3 776 703 895
		f 3 -4109 5854 -5854
		mu 0 3 703 426 895
		f 3 5855 -3168 -3926
		mu 0 3 1584 1586 1281
		f 3 -2216 -5856 -2212
		mu 0 3 211 1586 1584
		f 3 -1032 5856 -4909
		mu 0 3 896 895 894
		f 3 -4418 -1680 5857
		mu 0 3 2148 1324 894
		f 3 5858 -5819 5859
		mu 0 3 1105 2402 2403
		f 3 -3646 -5860 5860
		mu 0 3 2043 1105 2403
		f 3 5861 5862 -3616
		mu 0 3 1401 1056 571
		f 3 -4382 5863 -5533
		mu 0 3 1644 1056 2211
		f 3 -394 5864 -2736
		mu 0 3 373 372 1794
		f 3 -1015 -1731 5865
		mu 0 3 372 880 1351
		f 3 -2179 5866 5867
		mu 0 3 1572 1571 2142
		f 3 -3972 5868 -2977
		mu 0 3 1054 1572 1870
		f 3 5869 -4744 -4745
		mu 0 3 1794 1351 877
		f 3 -5866 -5870 -5865
		mu 0 3 372 1351 1794
		f 3 5870 -4077 -5867
		mu 0 3 1571 2141 2142
		f 3 -5871 -4078 5871
		mu 0 3 2141 1571 1919
		f 3 5872 -4498 -5056
		mu 0 3 428 1531 2087
		f 3 -2090 -5873 -457
		mu 0 3 427 1531 428
		f 3 5873 -2154 -326
		mu 0 3 313 1560 311
		f 3 -3152 -5874 -5199
		mu 0 3 1924 1560 313
		f 3 -5503 5874 -2135
		mu 0 3 1553 1557 413
		f 3 -5447 -5446 -5875
		mu 0 3 1557 257 413
		f 3 -1096 -2760 5875
		mu 0 3 237 940 1800
		f 3 -247 5876 -1821
		mu 0 3 212 237 1405
		f 3 -1414 -2200 5877
		mu 0 3 346 336 1579
		f 3 5878 5879 -4349
		mu 0 3 2205 1579 2206
		f 3 -5877 -5876 5880
		mu 0 3 1405 237 1800
		f 3 -5881 -4651 -4649
		mu 0 3 1405 1800 502
		f 3 -5878 -5879 5881
		mu 0 3 346 1579 2205
		f 3 -5882 -4348 5882
		mu 0 3 346 2205 981
		f 3 5883 5884 5885
		mu 0 3 2408 2409 47
		f 3 -669 5886 -4639
		mu 0 3 615 614 2409
		f 3 5887 -421 -5121
		mu 0 3 2410 392 394
		f 3 -3016 -3014 -5888
		mu 0 3 2410 1191 392
		f 3 -3429 5888 -5664
		mu 0 3 1605 1999 2279
		f 3 -5323 5889 -5889
		mu 0 3 1999 817 2279
		f 3 -2395 -3692 5890
		mu 0 3 1660 1604 2057
		f 3 5891 -5891 -4407
		mu 0 3 1668 1660 2057
		f 3 -1690 5892 -1689
		mu 0 3 1329 866 1327
		f 3 -2948 -2946 -5893
		mu 0 3 866 696 1327
		f 3 5893 -2406 5894
		mu 0 3 688 1667 1669
		f 3 -5895 5895 -760
		mu 0 3 688 1669 689
		f 3 5896 5897 5898
		mu 0 3 2411 1193 2129
		f 3 -1456 -1458 -5897
		mu 0 3 2411 1194 1193
		f 3 5899 -4543 -4537
		mu 0 3 2225 1494 2228
		f 3 -2007 -5900 5900
		mu 0 3 1495 1494 2225
		f 3 5901 -2413 5902
		mu 0 3 2412 1662 1671
		f 3 5903 -2396 -5902
		mu 0 3 2412 688 1662
		f 3 -3129 5904 -3495
		mu 0 3 1920 716 1970
		f 3 -2386 -3336 5905
		mu 0 3 1658 115 1970
		f 3 -5667 5906 -1223
		mu 0 3 1030 1928 1031
		f 3 -5907 -4178 -5397
		mu 0 3 1031 1928 1929
		f 3 -2686 -762 5907
		mu 0 3 1265 691 690
		f 3 -800 -3208 -5908
		mu 0 3 690 719 1265
		f 3 5908 -3055 5909
		mu 0 3 1314 471 1313
		f 3 -5910 -1662 -4925
		mu 0 3 1314 1313 678
		f 3 5910 -702 -2663
		mu 0 3 1766 638 640
		f 3 -3203 -1044 5911
		mu 0 3 1203 903 638
		f 3 5912 -3146 5913
		mu 0 3 1288 1287 509
		f 3 -1619 -5913 -4903
		mu 0 3 508 1287 1288
		f 3 -4947 -2233 5914
		mu 0 3 1609 1376 1593
		f 3 5915 -5915 -3301
		mu 0 3 1960 1609 1593
		f 3 -5094 5916 -4310
		mu 0 3 652 2200 1598
		f 3 -5917 -4317 -2847
		mu 0 3 1598 2200 1599
		f 3 -119 5917 -2742
		mu 0 3 113 112 408
		f 3 -5918 -1766 5918
		mu 0 3 408 112 1367
		f 3 -3420 -1272 5919
		mu 0 3 1996 1069 1068
		f 3 -5096 -5920 -4312
		mu 0 3 2200 1996 1068
		f 3 -4114 -4112 5920
		mu 0 3 2149 175 1709
		f 3 -5921 -5038 5921
		mu 0 3 2149 1709 2303
		f 3 5922 -2175 5923
		mu 0 3 1947 1568 967
		f 3 -5923 -3246 -5081
		mu 0 3 1568 1947 1724
		f 3 -3423 -5658 5924
		mu 0 3 1997 1088 1995
		f 3 5925 5926 -5517
		mu 0 3 2309 2366 1995
		f 3 5927 -3388 5928
		mu 0 3 1992 1041 1989
		f 3 -3399 -1237 -5928
		mu 0 3 1992 1042 1041
		f 3 -1887 5929 -5071
		mu 0 3 1439 1438 928
		f 3 -5930 -3882 -3880
		mu 0 3 928 1438 179
		f 3 5930 -2905 -4340
		mu 0 3 2203 1576 1577
		f 3 -5303 -4334 -5931
		mu 0 3 2203 150 1576
		f 3 -4294 5931 -4297
		mu 0 3 2194 2188 1372
		f 3 -5932 -4410 -1775
		mu 0 3 1372 2188 1043
		f 3 -4336 5932 -5304
		mu 0 3 2203 830 2001
		f 3 -5933 -1199 -3432
		mu 0 3 2001 830 1014
		f 3 5933 -5139 5934
		mu 0 3 1417 1103 2317
		f 3 -5818 -5934 -3630
		mu 0 3 733 1103 1417
		f 3 -2772 -3308 5935
		mu 0 3 980 406 1241
		f 3 -5936 -1534 -1153
		mu 0 3 980 1241 981
		f 3 -5338 -4012 5936
		mu 0 3 2006 2008 484
		f 3 -519 -3679 -5937
		mu 0 3 484 486 2006
		f 3 -739 -2159 5937
		mu 0 3 671 448 1564
		f 3 -5049 -3225 -5938
		mu 0 3 1564 1719 671
		f 3 -1552 -2376 5938
		mu 0 3 253 714 1654
		f 3 -5939 -5322 -5321
		mu 0 3 253 1654 1816
		f 3 5939 5940 -4370
		mu 0 3 1402 190 2210
		f 3 -3617 -3615 -5940
		mu 0 3 1402 571 190
		f 3 -4803 -736 5941
		mu 0 3 340 668 670
		f 3 -2211 -357 -5942
		mu 0 3 670 338 340
		f 3 -3157 -3156 5942
		mu 0 3 1770 796 1925
		f 3 5943 -4828 -4830
		mu 0 3 2036 1925 1771
		f 3 -2210 -735 5944
		mu 0 3 1583 670 669
		f 3 -5251 -5247 -5945
		mu 0 3 669 1570 1583
		f 3 -5204 -1896 5945
		mu 0 3 1090 1445 1444
		f 3 -4084 -5946 -5414
		mu 0 3 1762 1090 1444
		f 3 -4240 -79 5946
		mu 0 3 84 73 75
		f 3 -5594 -5947 -2959
		mu 0 3 1866 84 75
		f 3 -3734 5947 5948
		mu 0 3 2071 2070 2413
		f 3 5949 5950 5951
		mu 0 3 17 2414 2415
		f 3 -5361 5952 -4107
		mu 0 3 2004 2003 298
		f 3 -311 -5953 -3770
		mu 0 3 296 298 2003
		f 3 5953 -3133 -4758
		mu 0 3 2140 929 1447
		f 3 -4620 5954 -5954
		mu 0 3 2140 2243 929
		f 3 5955 5956 5957
		mu 0 3 1675 279 349
		f 3 -1191 -5956 -2417
		mu 0 3 1008 279 1675
		f 3 -5958 -2708 5958
		mu 0 3 1675 349 1781
		f 3 5959 -2418 5960
		mu 0 3 2299 305 1675
		f 3 5961 -3003 5962
		mu 0 3 1954 1183 1880
		f 3 -5963 -4513 -4680
		mu 0 3 1954 1880 857
		f 3 5963 -4279 -4287
		mu 0 3 1875 2186 2191
		f 3 -3320 -4885 -5964
		mu 0 3 1875 1876 2186
		f 3 5964 -2512 -5792
		mu 0 3 1814 1717 983
		f 3 -2796 5965 5966
		mu 0 3 1814 1813 1915
		f 3 -5336 5967 -3096
		mu 0 3 871 2180 1907
		f 3 -5968 -4254 5968
		mu 0 3 1907 2180 2179
		f 3 -5077 5969 -2597
		mu 0 3 539 2307 1743
		f 3 -5264 -5267 5970
		mu 0 3 2339 536 1743
		f 3 5971 -4094 -4092
		mu 0 3 184 887 1388
		f 3 -5972 -191 -5104
		mu 0 3 887 184 183
		f 3 -5036 -1591 5972
		mu 0 3 2304 1270 1271
		f 3 -5475 -5473 5973
		mu 0 3 1271 117 2361
		f 3 5974 5975 -2366
		mu 0 3 1653 1887 642
		f 3 5976 5977 5978
		mu 0 3 1887 2126 2416
		f 3 5979 -2189 -4372
		mu 0 3 1060 70 925
		f 3 -1261 -4775 -5980
		mu 0 3 1060 1059 70
		f 3 -2434 -383 5980
		mu 0 3 1681 362 363
		f 3 -5981 -4570 -4572
		mu 0 3 1681 363 1548
		f 3 5981 5982 -4207
		mu 0 3 1492 2417 1491
		f 3 -5983 5983 -5075
		mu 0 3 1491 2417 2306
		f 3 5984 -5372 5985
		mu 0 3 1342 2092 1111
		f 3 -5948 5986 5987
		mu 0 3 2413 2070 2414
		f 3 5988 -4248 -5969
		mu 0 3 2179 73 1907
		f 3 -77 5989 -4262
		mu 0 3 74 73 2183
		f 3 5990 -5988 -5950
		mu 0 3 17 2413 2414
		f 3 -3738 5991 -5991
		mu 0 3 17 2072 2413
		f 3 5992 -1250 -2423
		mu 0 3 1676 1049 1050
		f 3 -4580 -4581 -5993
		mu 0 3 1676 1048 1049
		f 3 5993 -3693 -2964
		mu 0 3 1868 2056 458
		f 3 -4406 5994 -2405
		mu 0 3 1668 2056 1669
		f 3 -507 5995 -341
		mu 0 3 326 476 327
		f 3 -3446 -5396 5996
		mu 0 3 2005 1712 327
		f 3 -2316 5997 -3859
		mu 0 3 727 1629 2102
		f 3 -5998 5998 -3867
		mu 0 3 2102 1629 2108
		f 3 -3239 5999 -691
		mu 0 3 630 995 628
		f 3 -3749 6000 -6000
		mu 0 3 995 2075 628
		f 3 6001 -478 -5101
		mu 0 3 2169 449 448
		f 3 -4205 6002 -6002
		mu 0 3 2169 1466 449
		f 3 -1340 -1828 6003
		mu 0 3 1112 1113 1408
		f 3 -6004 -4158 6004
		mu 0 3 2418 2160 2159
		f 3 6005 -5133 -4666
		mu 0 3 2253 2316 522
		f 3 -5563 6006 6007
		mu 0 3 2368 2367 2316
		f 3 6008 -3586 6009
		mu 0 3 1289 2030 585
		f 3 -6009 -4712 -3546
		mu 0 3 2030 1289 2028
		f 3 6010 6011 -2629
		mu 0 3 1756 2419 732
		f 3 -5735 6012 -5736
		mu 0 3 700 2396 1756
		f 3 -5542 -5872 6013
		mu 0 3 759 2141 1919
		f 3 -3128 -852 -6014
		mu 0 3 1919 314 759
		f 3 -3331 -2554 6014
		mu 0 3 1969 795 800
		f 3 -3337 -3531 -6015
		mu 0 3 800 611 1969
		f 3 -3668 -3866 6015
		mu 0 3 1898 2048 2107
		f 3 6016 -1574 6017
		mu 0 3 2420 1261 1259
		f 3 -5758 6018 -1558
		mu 0 3 1254 616 1253
		f 3 -4281 -6019 -4265
		mu 0 3 1529 1253 616
		f 3 6019 6020 -6016
		mu 0 3 2107 1259 1898
		f 3 -3060 -3061 -6021
		mu 0 3 1259 1252 1898
		f 3 -1931 6021 -5636
		mu 0 3 368 1461 2378
		f 3 -6022 6022 6023
		mu 0 3 2378 1461 2421
		f 3 -4494 6024 -4822
		mu 0 3 2220 1238 1481
		f 3 6025 6026 6027
		mu 0 3 2422 2423 1481
		f 3 6028 -36 -5614
		mu 0 3 1366 31 32
		f 3 -2867 -34 -6029
		mu 0 3 1366 29 31
		f 3 -3357 -4181 6029
		mu 0 3 53 1975 2424
		f 3 6030 -3508 -58
		mu 0 3 53 2019 54
		f 3 6031 -5102 -5100
		mu 0 3 672 1384 2169
		f 3 -3224 -1791 -6032
		mu 0 3 672 1062 1384
		f 3 6032 6033 -2592
		mu 0 3 1742 2425 550
		f 3 6034 -5971 -5970
		mu 0 3 2307 2339 1743
		f 3 -4420 -4422 6035
		mu 0 3 2215 2214 1383
		f 3 6036 -6036 -1792
		mu 0 3 1062 2215 1383
		f 3 6037 6038 -1780
		mu 0 3 1376 737 1374
		f 3 -3574 -3573 -6038
		mu 0 3 1376 839 737
		f 3 -4855 -4856 6039
		mu 0 3 2231 1674 1649
		f 3 -4546 -6040 -5436
		mu 0 3 383 2231 1649
		f 3 -3789 6040 -3457
		mu 0 3 2009 328 1334
		f 3 -3447 -6041 -342
		mu 0 3 327 1334 328
		f 3 -4108 -310 6041
		mu 0 3 1341 298 297
		f 3 -4328 -3259 -6042
		mu 0 3 297 1949 1341
		f 3 -2725 6042 6043
		mu 0 3 1787 1789 2426
		f 3 6044 -5392 -5388
		mu 0 3 2353 2354 66
		f 3 6045 -3715 -3716
		mu 0 3 2063 872 619
		f 3 -1005 6046 -100
		mu 0 3 93 872 94
		f 3 6047 -4142 -4141
		mu 0 3 1559 1295 310
		f 3 -2722 -2999 -6048
		mu 0 3 1559 1786 1295
		f 3 6048 -6017 6049
		mu 0 3 2106 1261 2420
		f 3 -4895 -1572 6050
		mu 0 3 2104 1262 1261
		f 3 6051 -2982 -5434
		mu 0 3 1872 1873 210
		f 3 -4653 -4654 -6052
		mu 0 3 1872 379 1873
		f 3 -3020 6052 -2311
		mu 0 3 38 1883 1628
		f 3 -6053 -5659 -5660
		mu 0 3 1628 1883 1838;
	setAttr ".fc[3500:3999]"
		f 3 6053 6054 -5253
		mu 0 3 2336 1639 2337
		f 3 -4313 -6054 -5255
		mu 0 3 148 1639 2336
		f 3 -70 -5387 6055
		mu 0 3 64 66 2352
		f 3 -3480 -6056 -4168
		mu 0 3 959 1358 2162
		f 3 6056 -1645 -4807
		mu 0 3 1304 1306 1305
		f 3 -4892 6057 6058
		mu 0 3 1304 1168 1283
		f 3 6059 -3118 -5966
		mu 0 3 1813 1916 1915
		f 3 -6060 6060 -5431
		mu 0 3 1916 1813 2359
		f 3 6061 6062 -3300
		mu 0 3 1959 2157 1433
		f 3 -5017 -5621 -6062
		mu 0 3 1959 1594 2157
		f 3 -5030 6063 -4291
		mu 0 3 290 1917 2193
		f 3 -3119 -4304 -6064
		mu 0 3 1917 1916 2193
		f 3 -3086 6064 -3098
		mu 0 3 1903 1902 871
		f 3 -6065 -3694 -1004
		mu 0 3 871 1902 872
		f 3 6065 -3959 -3961
		mu 0 3 2146 1518 2121
		f 3 6066 -2055 -6066
		mu 0 3 2146 1519 1518
		f 3 6067 6068 -3243
		mu 0 3 965 1386 1946
		f 3 -5815 -6068 -5813
		mu 0 3 1467 1386 965
		f 3 6069 -5003 -2994
		mu 0 3 1876 2037 1527
		f 3 -3623 -6070 -3319
		mu 0 3 962 2037 1876
		f 3 6070 -517 -4010
		mu 0 3 2129 485 484
		f 3 -6071 -5898 -4360
		mu 0 3 485 2129 1193
		f 3 -5113 6071 -698
		mu 0 3 637 1657 380
		f 3 -404 -6072 -2381
		mu 0 3 378 380 1657
		f 3 6072 -4184 6073
		mu 0 3 2227 2165 1195
		f 3 -4534 6074 -6073
		mu 0 3 2227 2229 2165
		f 3 -674 6075 -665
		mu 0 3 611 618 609
		f 3 -3704 -5843 6076
		mu 0 3 2058 2061 2060
		f 3 -681 6077 -5746
		mu 0 3 622 78 1860
		f 3 -4067 6078 -4068
		mu 0 3 82 1991 78
		f 3 -2199 6079 6080
		mu 0 3 1579 1578 2254
		f 3 -4669 -4667 -6080
		mu 0 3 1578 563 2254
		f 3 -1694 -4376 6081
		mu 0 3 1330 910 908
		f 3 -6082 -4675 -4674
		mu 0 3 1330 908 306
		f 3 6082 6083 -2754
		mu 0 3 1798 2427 409
		f 3 -4309 6084 -4298
		mu 0 3 2196 2199 2195
		f 3 -5985 -2933 6085
		mu 0 3 2092 1342 532
		f 3 -3818 -6086 -571
		mu 0 3 531 2092 532
		f 3 6086 -4234 6087
		mu 0 3 2125 986 2173
		f 3 6088 -3994 6089
		mu 0 3 2387 2125 2127
		f 3 -5512 6090 -643
		mu 0 3 592 2365 591
		f 3 -5973 -5974 6091
		mu 0 3 2304 1271 2361
		f 3 -5715 6092 -2487
		mu 0 3 941 1707 1708
		f 3 -6093 -4186 -4028
		mu 0 3 1708 1707 947
		f 3 -5380 -5382 6093
		mu 0 3 1645 506 377
		f 3 -3408 -3405 -6094
		mu 0 3 377 820 1645
		f 3 -5404 -527 6094
		mu 0 3 2355 495 494
		f 3 -6095 -2510 -5403
		mu 0 3 2355 494 1148
		f 3 6095 -6033 6096
		mu 0 3 2339 2425 1742
		f 3 6097 -5265 -6097
		mu 0 3 1742 2173 2339
		f 3 -1737 -2116 6098
		mu 0 3 1348 880 1547
		f 3 -1726 -6099 -4628
		mu 0 3 1349 1348 1547
		f 3 6099 -5627 -5626
		mu 0 3 2242 886 1832
		f 3 -4621 -4072 -6100
		mu 0 3 2242 2140 886
		f 3 -3286 6100 6101
		mu 0 3 1283 1956 1306
		f 3 -6057 -6059 -6102
		mu 0 3 1306 1304 1283
		f 3 -3776 -3778 6102
		mu 0 3 2080 348 2081
		f 3 -1354 -3777 6103
		mu 0 3 1123 1122 2080
		f 3 6104 -4259 6105
		mu 0 3 1877 588 2182
		f 3 -6105 -5394 -4213
		mu 0 3 588 1877 1833
		f 3 -1368 6106 6107
		mu 0 3 1133 1123 1473
		f 3 6108 -3780 6109
		mu 0 3 1473 2081 2082
		f 3 6110 6111 -4913
		mu 0 3 2292 1299 1300
		f 3 -6112 -3511 -1637
		mu 0 3 1300 1299 1195
		f 3 -6107 6112 -6109
		mu 0 3 1473 1123 2081
		f 3 -6104 -6103 -6113
		mu 0 3 1123 2080 2081
		f 3 6113 -4583 6114
		mu 0 3 2428 1652 2235
		f 3 6115 -3989 -6114
		mu 0 3 2428 2126 1652
		f 3 6116 -3193 6117
		mu 0 3 1143 2429 2430
		f 3 6118 -1387 6119
		mu 0 3 1822 1143 1145
		f 3 -4512 -4514 6120
		mu 0 3 855 1880 2084
		f 3 -5359 -5358 -6121
		mu 0 3 2084 1786 855
		f 3 6121 -5745 -2525
		mu 0 3 1721 1720 397
		f 3 -4191 -6122 6122
		mu 0 3 2167 1720 1721
		f 3 6123 -5379 -4862
		mu 0 3 2285 2350 1906
		f 3 6124 6125 6126
		mu 0 3 1758 2285 2431
		f 3 6127 -4740 -4736
		mu 0 3 145 572 695
		f 3 -6128 -5457 -620
		mu 0 3 572 145 573
		f 3 6128 -3973 -3975
		mu 0 3 1495 2032 1778
		f 3 -5901 -4531 6129
		mu 0 3 1495 2225 2226
		f 3 -1433 -3728 6130
		mu 0 3 1175 725 2067
		f 3 6131 -6131 -3732
		mu 0 3 2068 1175 2067
		f 3 -6130 6132 -6129
		mu 0 3 1495 2226 2032
		f 3 -6133 -4907 -3584
		mu 0 3 2032 2226 1289
		f 3 -3731 -1438 6133
		mu 0 3 2068 1179 1178
		f 3 6134 6135 -5839
		mu 0 3 2296 2298 2407
		f 3 6136 -217 -5783
		mu 0 3 2359 210 209
		f 3 -5433 -6137 -6061
		mu 0 3 1813 210 2359
		f 3 6137 6138 6139
		mu 0 3 2432 2270 1345
		f 3 6140 -4724 -6139
		mu 0 3 2270 45 1345
		f 3 -4733 6141 -4734
		mu 0 3 421 45 1093
		f 3 -6142 -6141 -4725
		mu 0 3 1093 45 2270
		f 3 6142 -4164 -4405
		mu 0 3 972 1984 54
		f 3 -1141 -3372 -6143
		mu 0 3 972 606 1984
		f 3 -987 -4461 6143
		mu 0 3 859 455 1098
		f 3 -6144 -5202 -5200
		mu 0 3 859 1098 856
		f 3 -3742 -2069 6144
		mu 0 3 1526 440 438
		f 3 -5853 -3137 6145
		mu 0 3 1167 1922 1526
		f 3 -5132 6146 -5557
		mu 0 3 2315 630 523
		f 3 -6147 6147 -561
		mu 0 3 523 630 524
		f 3 -3605 6148 -3607
		mu 0 3 760 330 1476
		f 3 -5149 -5148 -6149
		mu 0 3 330 677 1476
		f 3 -3162 -318 6149
		mu 0 3 1926 306 305
		f 3 -6150 -5960 -4967
		mu 0 3 1926 305 2299
		f 3 -5266 6150 -945
		mu 0 3 536 2173 826
		f 3 -6151 -4233 -2463
		mu 0 3 826 2173 361
		f 3 6151 6152 6153
		mu 0 3 2433 2434 797
		f 3 6154 -4043 -6153
		mu 0 3 2434 447 797
		f 3 6155 -6098 -4938
		mu 0 3 2124 2173 1742
		f 3 -6088 -6156 -3987
		mu 0 3 2125 2173 2124
		f 3 -1744 6156 -3515
		mu 0 3 2023 2435 2024
		f 3 -5516 -5515 6157
		mu 0 3 2436 2248 2024
		f 3 6158 -3090 -5844
		mu 0 3 1485 1904 1905
		f 3 -5109 6159 -6159
		mu 0 3 1485 2310 1904
		f 3 6160 -6117 6161
		mu 0 3 2437 2429 1143
		f 3 6162 -6044 6163
		mu 0 3 2354 2438 2439
		f 3 6164 -5435 -5437
		mu 0 3 1937 383 1647
		f 3 -6165 -3195 -407
		mu 0 3 383 1937 381
		f 3 -2301 6165 -40
		mu 0 3 36 1621 37
		f 3 -6166 6166 -4626
		mu 0 3 37 1621 27
		f 3 6167 -3323 -3326
		mu 0 3 1426 1425 1965
		f 3 -6168 -1867 -4036
		mu 0 3 1425 1426 576
		f 3 -1557 6168 -1560
		mu 0 3 1254 0 1256
		f 3 6169 6170 6171
		mu 0 3 0 2440 2262
		f 3 -6140 -1725 6172
		mu 0 3 2432 1345 1347
		f 3 -4125 6173 -6173
		mu 0 3 1347 2152 2432
		f 3 6174 6175 6176
		mu 0 3 2441 645 1555
		f 3 6177 6178 -4059
		mu 0 3 2135 645 1243
		f 3 6179 -2237 -1518
		mu 0 3 344 981 1230
		f 3 -6180 -363 -5883
		mu 0 3 981 344 346
		f 3 6180 -1355 -4135
		mu 0 3 2154 1124 1123
		f 3 -4769 6181 -6181
		mu 0 3 2154 275 1124
		f 3 -4887 6182 -4886
		mu 0 3 1876 1878 2182
		f 3 -6183 -2996 -6106
		mu 0 3 2182 1878 1877
		f 3 6183 -2399 6184
		mu 0 3 2433 1665 1664
		f 3 -6184 6185 -3619
		mu 0 3 1665 2433 2036
		f 3 -4350 6186 -4668
		mu 0 3 404 2206 2254
		f 3 -5880 -6081 -6187
		mu 0 3 2206 1579 2254
		f 3 6187 6188 -2610
		mu 0 3 1748 2442 1634
		f 3 6189 -4853 -4852
		mu 0 3 2282 2443 68
		f 3 -5259 6190 -2070
		mu 0 3 1524 1163 1525
		f 3 6191 -4798 6192
		mu 0 3 1163 2073 2111
		f 3 -6027 6193 -4098
		mu 0 3 1481 2423 1480
		f 3 6194 -6126 -4863
		mu 0 3 1480 2431 2285
		f 3 6195 -1866 -2333
		mu 0 3 1636 574 1426
		f 3 -2892 6196 -2889
		mu 0 3 1637 1846 1636
		f 3 -545 -169 6197
		mu 0 3 509 162 161
		f 3 -5914 6198 -3149
		mu 0 3 1288 509 1923
		f 3 6199 -6174 6200
		mu 0 3 2069 2432 2152
		f 3 -1721 6201 -3917
		mu 0 3 1344 1343 2115
		f 3 6202 -4796 6203
		mu 0 3 46 2444 2408
		f 3 -6204 -5886 -51
		mu 0 3 46 2408 47
		f 3 -4438 6204 -1430
		mu 0 3 166 2216 1174
		f 3 -2563 -6205 -5474
		mu 0 3 117 1174 2216
		f 3 -5063 -5064 6205
		mu 0 3 1005 1440 1006
		f 3 -6206 -1189 -2793
		mu 0 3 1005 1006 1007
		f 3 -5634 6206 -5630
		mu 0 3 2377 2378 1454
		f 3 -4922 -1919 6207
		mu 0 3 316 1455 1454
		f 3 6208 -2922 6209
		mu 0 3 2130 1855 1854
		f 3 6210 6211 -6209
		mu 0 3 2130 2445 1855
		f 3 6212 6213 6214
		mu 0 3 2446 2216 591
		f 3 6215 -6215 -6091
		mu 0 3 2365 2446 591
		f 3 -5728 6216 -3993
		mu 0 3 988 2391 2127
		f 3 -5708 -6090 6217
		mu 0 3 2388 2387 2127
		f 3 6218 -1174 -3238
		mu 0 3 1944 993 995
		f 3 -3241 -2955 6219
		mu 0 3 1945 1862 993
		f 3 6220 6221 -1830
		mu 0 3 1409 1367 1410
		f 3 -3386 6222 6223
		mu 0 3 1988 1040 2447
		f 3 6224 6225 -4609
		mu 0 3 2357 1210 1685
		f 3 -2441 -6226 -3351
		mu 0 3 1683 1685 1210
		f 3 -3083 -1831 6226
		mu 0 3 1901 358 1410
		f 3 6227 -3395 -5929
		mu 0 3 1989 1993 1992
		f 3 6228 6229 6230
		mu 0 3 1932 1282 2110
		f 3 -6230 -3167 -3884
		mu 0 3 2110 1282 1586
		f 3 6231 6232 -2711
		mu 0 3 1244 2445 1782
		f 3 -6233 -6211 -4013
		mu 0 3 1782 2445 2130
		f 3 -3174 -3182 6233
		mu 0 3 1932 1931 1280
		f 3 -6229 -6234 -1608
		mu 0 3 1282 1932 1280
		f 3 6234 6235 -6232
		mu 0 3 1244 2448 2445
		f 3 -1535 6236 -6235
		mu 0 3 1244 1243 2448
		f 3 -2676 6237 -4412
		mu 0 3 1772 1771 280
		f 3 -6238 -4829 -292
		mu 0 3 280 1771 281
		f 3 6238 6239 -5375
		mu 0 3 1630 1629 2349
		f 3 6240 -5999 6241
		mu 0 3 2105 2108 1629
		f 3 -4338 6242 6243
		mu 0 3 2046 1284 1307
		f 3 -1647 -6243 -2765
		mu 0 3 1305 1307 1284
		f 3 6244 -2172 -3027
		mu 0 3 1885 1501 595
		f 3 6245 -2018 -6245
		mu 0 3 1885 1502 1501
		f 3 -4227 6246 -1299
		mu 0 3 273 2005 476
		f 3 -6247 -5997 -5996
		mu 0 3 476 2005 327
		f 3 6247 -2727 6248
		mu 0 3 2449 1790 622
		f 3 -6249 -5747 -5748
		mu 0 3 2449 622 1861
		f 3 6249 6250 6251
		mu 0 3 1747 2450 1554
		f 3 6252 -2137 -6251
		mu 0 3 2450 1555 1554
		f 3 -2252 -212 6253
		mu 0 3 1199 205 204
		f 3 -3534 -6254 6254
		mu 0 3 827 1199 204
		f 3 -4475 6255 -2783
		mu 0 3 1810 1588 775
		f 3 -871 -6256 -2221
		mu 0 3 773 775 1588
		f 3 -5329 6256 -4353
		mu 0 3 1806 1514 2208
		f 3 -5767 6257 -5490
		mu 0 3 2363 2208 2207
		f 3 -1629 6258 -3456
		mu 0 3 1297 1296 2009
		f 3 -3790 -6259 -5442
		mu 0 3 326 2009 1296
		f 3 -3724 6259 -4437
		mu 0 3 2065 2064 2216
		f 3 -6214 -6260 -4933
		mu 0 3 591 2216 2064
		f 3 -1356 -4771 6260
		mu 0 3 1122 1124 2234
		f 3 -3775 -6261 -4578
		mu 0 3 348 1122 2234
		f 3 -4750 -43 6261
		mu 0 3 2137 40 39
		f 3 6262 -6262 -4759
		mu 0 3 1519 2137 39
		f 3 -5591 -4145 6263
		mu 0 3 2371 267 1434
		f 3 -5598 -6264 6264
		mu 0 3 1375 2371 1434
		f 3 6265 6266 -2478
		mu 0 3 1703 2451 1704
		f 3 6267 6268 -6266
		mu 0 3 1703 2038 2451
		f 3 6269 -2231 6270
		mu 0 3 2452 1592 1376
		f 3 -6270 6271 6272
		mu 0 3 1592 2452 1434
		f 3 -4908 6273 6274
		mu 0 3 1290 2226 2338
		f 3 -6275 -5407 -1623
		mu 0 3 1290 2338 1291
		f 3 -3644 6275 6276
		mu 0 3 1656 1581 1582
		f 3 -6276 -2414 -4854
		mu 0 3 1582 1581 1674
		f 3 -3887 6277 6278
		mu 0 3 354 1469 976
		f 3 -6279 -1146 -5700
		mu 0 3 354 976 975
		f 3 6279 6280 -4793
		mu 0 3 1656 496 1655
		f 3 -6277 -2206 -6280
		mu 0 3 1656 1582 496
		f 3 -1051 6281 -4676
		mu 0 3 908 907 307
		f 3 -3980 -4414 -6282
		mu 0 3 907 1772 307
		f 3 -3689 -1827 6282
		mu 0 3 2054 1408 1232
		f 3 6283 -3685 6284
		mu 0 3 2054 1858 2053
		f 3 -1164 -501 6285
		mu 0 3 489 469 471
		f 3 6286 -5909 -3058
		mu 0 3 1897 471 1314
		f 3 6287 -1520 -2937
		mu 0 3 1858 1232 1231
		f 3 -6283 -6288 -6284
		mu 0 3 2054 1232 1858
		f 3 6288 -4383 -2347
		mu 0 3 1058 1057 1644
		f 3 -3461 -6289 -3463
		mu 0 3 252 1057 1058
		f 3 6289 -4325 -4322
		mu 0 3 1192 1828 2201
		f 3 -6290 -3015 -5284
		mu 0 3 1828 1192 1882
		f 3 6290 -3593 -3260
		mu 0 3 1950 1337 1951
		f 3 -1710 -6291 -4330
		mu 0 3 1338 1337 1950
		f 3 6291 -1335 -3657
		mu 0 3 2046 1110 1109
		f 3 -6244 6292 6293
		mu 0 3 2046 1307 1955
		f 3 -2642 -3261 6294
		mu 0 3 1760 1341 1951
		f 3 -5000 -6295 -5001
		mu 0 3 2033 1760 1951
		f 3 6295 -5163 -5162
		mu 0 3 1158 1159 2318
		f 3 -1407 -6296 -2874
		mu 0 3 1160 1159 1158
		f 3 6296 6297 -2429
		mu 0 3 1679 782 1678
		f 3 6298 6299 -3829
		mu 0 3 1201 1678 2095
		f 3 6300 -4742 -619
		mu 0 3 571 1055 572
		f 3 -6301 -5863 -1256
		mu 0 3 1055 571 1056
		f 3 6301 -4792 -3752
		mu 0 3 2076 378 1655
		f 3 -4655 -6302 -3750
		mu 0 3 1873 378 2076
		f 3 6302 -234 6303
		mu 0 3 1204 226 225
		f 3 -3855 -3854 -6303
		mu 0 3 1204 1071 226
		f 3 6304 6305 -5833
		mu 0 3 2404 491 480
		f 3 6306 -6306 -3485
		mu 0 3 1543 480 491
		f 3 6307 -296 -4635
		mu 0 3 1746 282 284
		f 3 -2605 -3706 -6308
		mu 0 3 1746 1745 282
		f 3 6308 -2818 -5553
		mu 0 3 6 1823 1824
		f 3 -573 6309 -5197
		mu 0 3 534 533 6
		f 3 6310 6311 -4472
		mu 0 3 1588 1808 1034
		f 3 -2780 -5546 -6312
		mu 0 3 1808 876 1034
		f 3 6312 -4331 -4332
		mu 0 3 1452 1338 2202
		f 3 -6313 -5277 -1711
		mu 0 3 1338 1452 1336
		f 3 6313 -503 -1980
		mu 0 3 1479 474 473
		f 3 -2895 -6314 -3278
		mu 0 3 1847 474 1479
		f 3 -5550 -622 6314
		mu 0 3 1846 575 574
		f 3 -6197 -6315 -6196
		mu 0 3 1636 1846 574
		f 3 -3705 6315 -5468
		mu 0 3 1871 1815 542
		f 3 -6316 -2797 -5793
		mu 0 3 542 1815 1814
		f 3 -6182 6316 -4772
		mu 0 3 1124 275 300
		f 3 -6317 -286 -4604
		mu 0 3 300 275 274
		f 3 6317 6318 -2112
		mu 0 3 420 1543 1545
		f 3 -3487 -6307 -6318
		mu 0 3 420 480 1543
		f 3 -4968 6319 -5738
		mu 0 3 1784 2299 1781
		f 3 -5961 -5959 -6320
		mu 0 3 2299 1675 1781
		f 3 -4377 -4375 6320
		mu 0 3 1400 515 910
		f 3 -1053 -4381 -6321
		mu 0 3 910 909 1400
		f 3 6321 -2614 6322
		mu 0 3 2281 1749 1751
		f 3 -4849 6323 -3370
		mu 0 3 606 2281 1983
		f 3 -5229 -4368 6324
		mu 0 3 1403 516 2210
		f 3 -5941 -1817 -6325
		mu 0 3 2210 190 1403
		f 3 -4638 6325 -6167
		mu 0 3 1621 2453 27
		f 3 -4090 -30 -6326
		mu 0 3 2453 28 27
		f 3 6326 -3048 6327
		mu 0 3 2454 1894 1893
		f 3 6328 6329 6330
		mu 0 3 1840 2454 2217
		f 3 6331 -1813 -4380
		mu 0 3 2211 1401 1400
		f 3 -6332 -5864 -5862
		mu 0 3 1401 2211 1056
		f 3 -6199 -6198 6332
		mu 0 3 1923 509 161
		f 3 -3150 -6333 -1149
		mu 0 3 978 1923 161
		f 3 6333 -3874 -1504
		mu 0 3 1220 1028 1221
		f 3 -6334 -4217 -4219
		mu 0 3 1028 1220 1732
		f 3 -4568 6334 -2272
		mu 0 3 1612 114 1611
		f 3 -2986 -6335 -121
		mu 0 3 109 1611 114
		f 3 -4113 6335 6336
		mu 0 3 2132 2149 1896
		f 3 -6336 6337 -5501
		mu 0 3 1896 2149 2364
		f 3 6338 -837 6339
		mu 0 3 2052 744 746
		f 3 -4931 -1962 -6339
		mu 0 3 2052 747 744
		f 3 6340 -6337 -3051
		mu 0 3 1894 2132 1896
		f 3 6341 -6341 -6327
		mu 0 3 2454 2132 1894
		f 3 -828 6342 -5506
		mu 0 3 739 738 1368
		f 3 -3549 -1767 -6343
		mu 0 3 738 507 1368
		f 3 -3120 -5031 6343
		mu 0 3 1915 1917 1717
		f 3 -5967 -6344 -5965
		mu 0 3 1814 1915 1717
		f 3 -6286 -6287 6344
		mu 0 3 489 471 1897
		f 3 -522 -6345 -3057
		mu 0 3 487 489 1897
		f 3 -5196 6345 6346
		mu 0 3 534 1037 1776
		f 3 -6347 6347 -574
		mu 0 3 534 1776 535
		f 3 6348 -4827 -2950
		mu 0 3 1860 1991 633
		f 3 -6079 -6349 -6078
		mu 0 3 78 1991 1860
		f 3 -4411 6349 -5462
		mu 0 3 1043 1811 2360
		f 3 6350 -1073 6351
		mu 0 3 957 924 923
		f 3 -6189 6352 6353
		mu 0 3 1634 2442 2282
		f 3 -2330 -6354 -4851
		mu 0 3 67 1634 2282
		f 3 6354 -4253 -4260
		mu 0 3 2183 2179 2177
		f 3 -5990 -5989 -6355
		mu 0 3 2183 73 2179
		f 3 6355 -4764 -6263
		mu 0 3 1519 1520 2137
		f 3 -4091 -6356 -6067
		mu 0 3 2146 1520 1519
		f 3 6356 -5176 -1402
		mu 0 3 423 2322 1155
		f 3 -6319 -2109 6357
		mu 0 3 1545 1543 1542
		f 3 6358 -6115 6359
		mu 0 3 1687 2428 2235
		f 3 6360 -4587 -5602
		mu 0 3 1973 2237 1972
		f 3 6361 -5709 6362
		mu 0 3 2390 2386 2388
		f 3 -1160 6363 -5702
		mu 0 3 985 987 2384
		f 3 -4140 6364 -2107
		mu 0 3 1533 827 1541
		f 3 -6255 -3535 -6365
		mu 0 3 827 204 1541
		f 3 6365 -5707 6366
		mu 0 3 987 2387 2386
		f 3 -6367 6367 -6364
		mu 0 3 987 2386 2384
		f 3 6368 6369 -2887
		mu 0 3 1587 2273 1176
		f 3 -5935 6370 -1848
		mu 0 3 1417 2317 1418
		f 3 6371 -3175 -6231
		mu 0 3 2110 1930 1932
		f 3 -3883 -3886 -6372
		mu 0 3 2110 493 1930
		f 3 6372 -5869 -5868
		mu 0 3 2142 1870 1572
		f 3 -2044 6373 6374
		mu 0 3 1513 435 1870
		f 3 -6010 6375 -3582
		mu 0 3 1289 585 1140
		f 3 -6376 -637 6376
		mu 0 3 1140 585 587
		f 3 6377 -6162 -6119
		mu 0 3 1822 2437 1143
		f 3 -5390 6378 -6378
		mu 0 3 1822 62 2437
		f 3 -4359 6379 -5899
		mu 0 3 1172 1753 1190
		f 3 -6380 -2615 -2619
		mu 0 3 1190 1753 1752
		f 3 6380 -6005 -4481
		mu 0 3 2218 2418 2159
		f 3 -1338 -6381 -289
		mu 0 3 277 1112 278
		f 3 -5129 6381 -5127
		mu 0 3 2313 1472 225
		f 3 -1966 -6304 -6382
		mu 0 3 1472 1204 225
		f 3 6382 -6158 -6157
		mu 0 3 2435 2436 2024
		f 3 -5083 -6383 -1743
		mu 0 3 961 2308 1359
		f 3 6383 -1773 -6084
		mu 0 3 2427 1371 409
		f 3 -4307 6384 6385
		mu 0 3 1039 2198 2427
		f 3 -4288 6386 -4282
		mu 0 3 1529 2191 2184
		f 3 6387 -4268 -6387
		mu 0 3 2191 2185 2184
		f 3 6388 -6146 -6145
		mu 0 3 438 1167 1526
		f 3 -1419 -6389 6389
		mu 0 3 1168 1167 438
		f 3 6390 -2253 -4992
		mu 0 3 1600 1198 399
		f 3 -6391 -2250 -1468
		mu 0 3 1198 1600 1199
		f 3 6391 -5042 -6322
		mu 0 3 2281 1865 1749
		f 3 -6353 -6392 -6190
		mu 0 3 2282 2442 2443
		f 3 6392 -6087 -6089
		mu 0 3 2387 986 2125
		f 3 -6393 -6366 -1159
		mu 0 3 986 2387 987
		f 3 6393 6394 -4419
		mu 0 3 2213 1385 2214
		f 3 6395 -6395 -4364
		mu 0 3 2209 2214 1385
		f 3 -6051 -6049 6396
		mu 0 3 2104 1261 2106
		f 3 -3862 6397 -6241
		mu 0 3 2105 2104 2108
		f 3 -5799 -6003 6398
		mu 0 3 2400 449 1466
		f 3 -6399 -1949 -5801
		mu 0 3 2400 1466 967
		f 3 6399 6400 -5838
		mu 0 3 2406 2407 2297
		f 3 -4958 -6401 -6136
		mu 0 3 2298 2297 2407
		f 3 6401 6402 6403
		mu 0 3 303 2077 2455
		f 3 -3757 -6402 -315
		mu 0 3 302 2077 303
		f 3 6404 -6135 6405
		mu 0 3 2068 2298 2296
		f 3 -4955 -6132 -6406
		mu 0 3 2296 1175 2068
		f 3 6406 -5906 -5905
		mu 0 3 716 1658 1970
		f 3 -4953 -6407 -794
		mu 0 3 527 1658 716
		f 3 6407 6408 -6155
		mu 0 3 2434 387 447
		f 3 -411 6409 -6409
		mu 0 3 387 386 447
		f 3 -6369 6410 6411
		mu 0 3 2273 1587 2317
		f 3 6412 -6412 -5138
		mu 0 3 1102 2273 2317
		f 3 -5189 -4469 6413
		mu 0 3 1893 814 2217
		f 3 -6414 -6330 -6328
		mu 0 3 1893 2217 2454
		f 3 -2222 -4473 6414
		mu 0 3 1589 1588 1033
		f 3 -4465 -1229 6415
		mu 0 3 1033 276 1035
		f 3 -477 -6410 6416
		mu 0 3 445 447 386
		f 3 -4468 6417 -6331
		mu 0 3 2217 445 1840
		f 3 -3452 -5339 6418
		mu 0 3 1035 2008 1589
		f 3 -6419 -6415 -6416
		mu 0 3 1035 1589 1033
		f 3 6419 -5814 -4363
		mu 0 3 2168 2209 1467
		f 3 -4423 -6396 -6420
		mu 0 3 2168 2214 2209
		f 3 -5315 -5313 6420
		mu 0 3 2139 657 434
		f 3 6421 -6023 -4070
		mu 0 3 2139 2421 1461
		f 3 -4995 6422 6423
		mu 0 3 2301 2245 1360
		f 3 -5364 -6423 6424
		mu 0 3 1361 1360 2245
		f 3 6425 6426 -6012
		mu 0 3 2419 2403 732
		f 3 -5820 -820 -6427
		mu 0 3 2403 733 732
		f 3 6427 -5280 6428
		mu 0 3 2342 2066 1540
		f 3 6429 -2102 6430
		mu 0 3 624 1540 1539
		f 3 -470 6431 -1957
		mu 0 3 441 440 1469
		f 3 -6432 -3889 -6278
		mu 0 3 1469 440 976
		f 3 -28 6432 6433
		mu 0 3 23 25 7
		f 3 -5554 6434 -6434
		mu 0 3 7 1824 23
		f 3 6435 -5722 -4130
		mu 0 3 1980 2394 2153
		f 3 6436 -2305 -4847
		mu 0 3 2280 1623 1625
		f 3 6437 6438 -448
		mu 0 3 418 441 419
		f 3 -6439 -1956 -1954
		mu 0 3 419 441 353
		f 3 -6134 6439 -6405
		mu 0 3 2068 1178 2298
		f 3 -4959 -6440 -1440
		mu 0 3 1180 2298 1178
		f 3 -6063 -4148 6440
		mu 0 3 1433 2157 1592
		f 3 -6273 -1880 -6441
		mu 0 3 1592 1434 1433
		f 3 6441 6442 -4656
		mu 0 3 1603 658 904
		f 3 6443 -723 -6442
		mu 0 3 1603 659 658
		f 3 -5365 6444 -6425
		mu 0 3 2245 2247 1361
		f 3 -6445 -5152 -1748
		mu 0 3 1361 2247 1356
		f 3 -5187 6445 -5345
		mu 0 3 2325 2326 2346
		f 3 6446 -3935 -5349
		mu 0 3 2347 2117 171
		f 3 -5543 6447 6448
		mu 0 3 1911 1747 2031
		f 3 -6252 -3579 -6448
		mu 0 3 1747 1554 2031
		f 3 6449 -6228 6450
		mu 0 3 1410 1993 1989
		f 3 -6223 -3396 6451
		mu 0 3 2447 1040 1993
		f 3 6452 -5655 6453
		mu 0 3 2417 1854 2341
		f 3 -4208 -6210 6454
		mu 0 3 2170 2130 1854
		f 3 -1793 6455 -1132
		mu 0 3 968 1385 956
		f 3 6456 -6456 -6394
		mu 0 3 2213 956 1385
		f 3 6457 -4264 -4269
		mu 0 3 2185 2181 1253
		f 3 6458 -4272 -4257
		mu 0 3 2181 2187 2182
		f 3 6459 6460 -1120
		mu 0 3 957 2456 958
		f 3 -6352 6461 -6460
		mu 0 3 957 923 2456
		f 3 -6294 6462 -6292
		mu 0 3 2046 1955 1110
		f 3 -5951 6463 6464
		mu 0 3 2415 2414 1110
		f 3 -6351 6465 6466
		mu 0 3 924 957 2213
		f 3 -1119 -6457 -6466
		mu 0 3 957 956 2213
		f 3 6467 -6388 -4280
		mu 0 3 2187 2185 2191
		f 3 -6459 -6458 -6468
		mu 0 3 2187 2181 2185
		f 3 -1809 -4559 6468
		mu 0 3 1395 1081 2233
		f 3 -4560 -1991 6469
		mu 0 3 2233 1484 1483
		f 3 6470 -6360 6471
		mu 0 3 2237 1687 2235
		f 3 -6472 6472 -4586
		mu 0 3 2237 2235 1971
		f 3 -4061 -1352 6473
		mu 0 3 2138 750 1121
		f 3 6474 -4752 -6474
		mu 0 3 1121 1695 2138
		f 3 6475 -3772 6476
		mu 0 3 689 1868 2078
		f 3 -6477 -5341 6477
		mu 0 3 689 2078 1044
		f 3 -2 -4935 6478
		mu 0 3 2 1 1450
		f 3 -6479 -4689 -4690
		mu 0 3 2 1450 1127
		f 3 6479 -1626 6480
		mu 0 3 1037 1294 1293
		f 3 -6481 -5195 -6346
		mu 0 3 1037 1293 1776
		f 3 6481 -5719 6482
		mu 0 3 1391 2393 1617
		f 3 6483 -6483 -4663
		mu 0 3 2252 1391 1617
		f 3 6484 6485 6486
		mu 0 3 2058 2457 618
		f 3 -3714 -6487 -676
		mu 0 3 619 2058 618
		f 3 -5376 6487 6488
		mu 0 3 1627 2349 2458
		f 3 6489 6490 -2319
		mu 0 3 726 2458 1631
		f 3 6491 -6224 6492
		mu 0 3 1367 1988 2447
		f 3 -1765 -3387 -6492
		mu 0 3 1367 1038 1988
		f 3 -6037 -1265 6493
		mu 0 3 2215 1062 924
		f 3 -6494 -6467 -4421
		mu 0 3 2215 924 2213
		f 3 6494 -4111 6495
		mu 0 3 895 873 2148
		f 3 -6496 -5858 -5857
		mu 0 3 895 2148 894
		f 3 6496 6497 -5153
		mu 0 3 1356 1546 1441
		f 3 -6498 -2114 -2117
		mu 0 3 1441 1546 880
		f 3 -4726 -6138 6498
		mu 0 3 1095 2270 2432
		f 3 -4127 -6499 -6200
		mu 0 3 2069 1095 2432
		f 3 6499 6500 -5537
		mu 0 3 247 969 1705
		f 3 6501 -6268 -3626
		mu 0 3 1705 2038 1703
		f 3 -3686 -1531 6502
		mu 0 3 2053 1239 1240
		f 3 6503 -1530 -1533
		mu 0 3 1242 1240 981
		f 3 6504 6505 -6267
		mu 0 3 2451 1379 1704
		f 3 -3628 -1785 6506
		mu 0 3 2039 1380 1379
		f 3 -3687 -6285 6507
		mu 0 3 2055 2054 2053
		f 3 -6503 -6504 6508
		mu 0 3 2053 1240 1242
		f 3 -6506 -2748 6509
		mu 0 3 1704 1379 1796
		f 3 -2751 -4216 -6510
		mu 0 3 1796 250 1704
		f 3 -5174 6510 -3043
		mu 0 3 1892 2322 1542
		f 3 6511 -6511 -6357
		mu 0 3 423 1542 2322
		f 3 -5734 -3648 6512
		mu 0 3 2396 2044 2043
		f 3 -5861 -6426 6513
		mu 0 3 2043 2403 2419
		f 3 -6043 -5693 6514
		mu 0 3 2426 1789 1936
		f 3 -6515 -6161 6515
		mu 0 3 2439 2429 2437
		f 3 -2165 6516 6517
		mu 0 3 246 1567 1517
		f 3 -5705 -5706 6518
		mu 0 3 1567 2086 2383
		f 3 6519 -5548 6520
		mu 0 3 1821 1145 1820
		f 3 -2815 -6120 -6520
		mu 0 3 1821 1822 1145
		f 3 -2320 6521 -6240
		mu 0 3 1629 1631 2349
		f 3 -6488 -6522 -6491
		mu 0 3 2458 2349 1631
		f 3 6522 -2812 -5884
		mu 0 3 2278 1820 848
		f 3 -4797 -6521 -6523
		mu 0 3 2278 1821 1820
		f 3 6523 -2046 6524
		mu 0 3 1364 1514 707
		f 3 -6525 -5569 -5565
		mu 0 3 1364 707 1046
		f 3 6525 -3324 -4714
		mu 0 3 713 1965 390
		f 3 -5300 -3327 -6526
		mu 0 3 713 1966 1965
		f 3 6526 6527 -3740
		mu 0 3 2073 2459 977
		f 3 -5704 6528 6529
		mu 0 3 985 2385 977
		f 3 -5137 -6413 6530
		mu 0 3 745 2273 1102
		f 3 -836 -6531 -1326
		mu 0 3 746 745 1102
		f 3 -1148 -6529 6531
		mu 0 3 975 977 2385
		f 3 6532 6533 -5710
		mu 0 3 2389 2385 2390
		f 3 -5167 6534 -5165
		mu 0 3 67 2319 810
		f 3 6535 6536 -922
		mu 0 3 810 2284 811
		f 3 6537 -3612 -3328
		mu 0 3 1967 2035 1463
		f 3 -678 6538 6539
		mu 0 3 620 168 1967
		f 3 -5244 -3356 6540
		mu 0 3 2283 1975 811
		f 3 -6537 -4860 -6541
		mu 0 3 811 2284 2283
		f 3 -3614 -3611 6541
		mu 0 3 168 2027 2035
		f 3 -6539 -6542 -6538
		mu 0 3 1967 168 2035
		f 3 6542 -5307 -3977
		mu 0 3 2123 2344 1088
		f 3 -2183 6543 -4079
		mu 0 3 1571 1574 2123
		f 3 6544 -6074 -3510
		mu 0 3 1298 2227 1195
		f 3 -4536 -4532 -6545
		mu 0 3 1298 2228 2227;
	setAttr ".fc[4000:4499]"
		f 3 -4717 6545 -5343
		mu 0 3 2266 2265 581
		f 3 -5157 -631 -6546
		mu 0 3 2265 579 581
		f 3 6546 -6443 -4657
		mu 0 3 660 904 658
		f 3 -701 6547 -725
		mu 0 3 640 639 660
		f 3 -5037 6548 6549
		mu 0 3 2303 2304 2364
		f 3 -6338 -5922 -6550
		mu 0 3 2364 2149 2303
		f 3 -2462 6550 -5386
		mu 0 3 62 1697 2352
		f 3 -3479 -4166 -6551
		mu 0 3 2012 1696 2162
		f 3 6551 6552 -6436
		mu 0 3 1980 1623 2394
		f 3 -2304 -6552 -3650
		mu 0 3 1624 1623 1980
		f 3 6553 -6478 -3773
		mu 0 3 2079 689 1044
		f 3 -6554 6554 -5769
		mu 0 3 689 2079 2397
		f 3 6555 -3877 6556
		mu 0 3 2109 597 1502
		f 3 6557 -5223 -650
		mu 0 3 597 2329 598
		f 3 -1505 6558 6559
		mu 0 3 1219 1221 1502
		f 3 -3876 -6557 -6559
		mu 0 3 1221 2109 1502
		f 3 -5771 6560 -6555
		mu 0 3 2079 2369 2397
		f 3 6561 -5770 -6561
		mu 0 3 2369 687 2397
		f 3 -5351 -5353 6562
		mu 0 3 2331 946 2348
		f 3 -5352 -4175 6563
		mu 0 3 2348 124 2163
		f 3 -1812 6564 -3953
		mu 0 3 1397 1399 2113
		f 3 -1001 6565 -1996
		mu 0 3 870 869 1399
		f 3 -6564 6566 -6563
		mu 0 3 2348 2163 2331
		f 3 -5233 -6567 -4174
		mu 0 3 395 2331 2163
		f 3 -6058 6567 -4893
		mu 0 3 1283 1168 437
		f 3 -6390 -467 -6568
		mu 0 3 1168 438 437
		f 3 6568 -4631 -2115
		mu 0 3 1546 2246 1547
		f 3 -5151 -6569 -6497
		mu 0 3 1356 2246 1546
		f 3 -5984 -6454 6569
		mu 0 3 2306 2417 2341
		f 3 -6570 -5270 6570
		mu 0 3 2306 2341 2340
		f 3 -684 -6431 6571
		mu 0 3 625 624 1539
		f 3 -6572 -2542 6572
		mu 0 3 625 1539 1726
		f 3 -6544 6573 -6543
		mu 0 3 2123 1574 2344
		f 3 -5308 -5306 -6574
		mu 0 3 1574 1089 2344
		f 3 -1806 6574 -4670
		mu 0 3 1074 1392 2255
		f 3 -6575 -2285 6575
		mu 0 3 2255 1392 1615
		f 3 -4687 6576 -1447
		mu 0 3 1185 1478 1186
		f 3 -5363 6577 6578
		mu 0 3 473 1765 2460
		f 3 6579 -6348 -2701
		mu 0 3 1777 535 1776
		f 3 6580 6581 -2817
		mu 0 3 535 1830 1824
		f 3 -6580 6582 -6581
		mu 0 3 535 1777 1830
		f 3 -6583 -2830 -2829
		mu 0 3 1830 1777 1826
		f 3 -6578 6583 6584
		mu 0 3 2460 1765 1186
		f 3 -6584 -4510 -1448
		mu 0 3 1186 1765 1184
		f 3 6585 -5924 -1129
		mu 0 3 966 1947 967
		f 3 -3247 -6586 -3244
		mu 0 3 1946 1947 966
		f 3 -2053 6586 -6518
		mu 0 3 1517 673 246
		f 3 -6587 -744 6587
		mu 0 3 246 673 676
		f 3 -4806 6588 6589
		mu 0 3 1761 1131 1763
		f 3 -1971 -2653 -6589
		mu 0 3 1131 1134 1763
		f 3 6590 -5224 6591
		mu 0 3 1026 2328 2329
		f 3 6592 -2559 -3637
		mu 0 3 2040 1026 375
		f 3 6593 -3191 -6118
		mu 0 3 2430 621 1143
		f 3 -6594 -6248 -2745
		mu 0 3 621 2430 1795
		f 3 6594 6595 -5552
		mu 0 3 1825 1824 1829
		f 3 -6582 -2828 -6596
		mu 0 3 1824 1830 1829
		f 3 -714 -4837 6596
		mu 0 3 651 650 1457
		f 3 6597 -4920 6598
		mu 0 3 651 2294 2295
		f 3 6599 -6418 -6417
		mu 0 3 386 1840 445
		f 3 -4660 -2875 -6600
		mu 0 3 386 1432 1840
		f 3 -5518 6600 6601
		mu 0 3 1086 2366 705
		f 3 -6599 6602 -780
		mu 0 3 651 2295 705
		f 3 -3547 -5795 6603
		mu 0 3 2029 2028 586
		f 3 -3585 -6604 -635
		mu 0 3 585 2029 586
		f 3 6604 -5949 -5992
		mu 0 3 2072 2071 2413
		f 3 -5125 6605 -3737
		mu 0 3 1092 2312 2072
		f 3 -20 -6433 6606
		mu 0 3 18 7 25
		f 3 6607 6608 -4063
		mu 0 3 964 1121 25
		f 3 -2062 -4707 6609
		mu 0 3 1522 1404 1318
		f 3 -2063 6610 -220
		mu 0 3 212 1522 213
		f 3 -6397 6611 -6398
		mu 0 3 2104 2106 2108
		f 3 -6612 -3864 -3868
		mu 0 3 2108 2106 2048
		f 3 -6610 6612 -6611
		mu 0 3 1522 1318 213
		f 3 -6613 -1673 -3417
		mu 0 3 213 1318 1320
		f 3 -1576 6613 -2637
		mu 0 3 467 1263 1758
		f 3 6614 6615 -5377
		mu 0 3 2350 1263 2351
		f 3 6616 6617 -6489
		mu 0 3 2458 2351 1627
		f 3 -6618 -6616 -3091
		mu 0 3 1627 2351 1263
		f 3 -4595 -4594 6618
		mu 0 3 1835 952 2239
		f 3 -2856 -6619 6619
		mu 0 3 1833 1835 2239
		f 3 6620 -6490 -5785
		mu 0 3 2399 2458 726
		f 3 -5787 -6617 -6621
		mu 0 3 2399 2351 2458
		f 3 6621 -5511 -6549
		mu 0 3 2304 2365 2364
		f 3 -6092 6622 -6622
		mu 0 3 2304 2361 2365
		f 3 -5720 6623 6624
		mu 0 3 1977 2394 607
		f 3 -6625 -1138 -3363
		mu 0 3 1977 607 971
		f 3 6625 6626 -6195
		mu 0 3 1480 1759 2431
		f 3 -6127 -6627 -2638
		mu 0 3 1758 2431 1759
		f 3 6627 -5191 -5220
		mu 0 3 2327 370 1269
		f 3 -6628 -5221 -391
		mu 0 3 370 2327 168
		f 3 -6626 -6194 6628
		mu 0 3 1759 1480 2423
		f 3 -4096 -6629 6629
		mu 0 3 2147 1759 2423
		f 3 6630 -2731 -4679
		mu 0 3 2257 1792 1791
		f 3 6631 -366 6632
		mu 0 3 1792 347 349
		f 3 -4308 -6386 6633
		mu 0 3 2199 1039 2427
		f 3 -6634 6634 -6085
		mu 0 3 2199 2427 2195
		f 3 -364 6635 6636
		mu 0 3 348 347 2257
		f 3 -6632 -6631 -6636
		mu 0 3 347 1792 2257
		f 3 -3031 -2447 6637
		mu 0 3 1887 1688 1689
		f 3 -6638 -4446 -5976
		mu 0 3 1887 1689 642
		f 3 6638 -4337 -6293
		mu 0 3 1307 1956 1955
		f 3 -1646 -6101 -6639
		mu 0 3 1307 1306 1956
		f 3 -3063 6639 -4250
		mu 0 3 837 661 367
		f 3 -5316 -4069 -6640
		mu 0 3 661 2139 367
		f 3 -6116 6640 -5978
		mu 0 3 2126 2428 2416
		f 3 -3991 -5979 6641
		mu 0 3 1686 1887 2416
		f 3 6642 -5164 -3226
		mu 0 3 1319 2318 1321
		f 3 -5236 6643 -1671
		mu 0 3 1318 2332 1319
		f 3 -6359 -2443 6644
		mu 0 3 2428 1687 1686
		f 3 -6642 -6641 -6645
		mu 0 3 1686 2416 2428
		f 3 -4563 6645 -4564
		mu 0 3 1317 809 91
		f 3 -920 -1069 6646
		mu 0 3 809 808 921
		f 3 -455 6647 6648
		mu 0 3 426 425 873
		f 3 -6649 -6495 -5855
		mu 0 3 426 873 895
		f 3 -1461 -5677 6649
		mu 0 3 812 53 2381
		f 3 -6650 -5676 -4163
		mu 0 3 812 2381 1316
		f 3 -2408 -5581 6650
		mu 0 3 1607 1670 2370
		f 3 6651 -5582 -5579
		mu 0 3 2150 2370 2151
		f 3 -6050 6652 -3865
		mu 0 3 2106 2420 2107
		f 3 -6018 -6020 -6653
		mu 0 3 2420 1259 2107
		f 3 -6651 -6652 6653
		mu 0 3 1607 2370 2150
		f 3 -6654 -4121 -2264
		mu 0 3 1607 2150 1605
		f 3 -6379 -5391 6654
		mu 0 3 2437 62 2354
		f 3 -6164 -6516 -6655
		mu 0 3 2354 2439 2437
		f 3 -6148 -690 6655
		mu 0 3 524 630 629
		f 3 -1928 6656 -1924
		mu 0 3 123 524 1458
		f 3 -5593 6657 -5592
		mu 0 3 90 2372 1748
		f 3 -6188 -6658 -2958
		mu 0 3 2442 1748 2372
		f 3 -3106 6658 -955
		mu 0 3 833 1910 834
		f 3 -4451 -6659 6659
		mu 0 3 1691 834 1910
		f 3 -5617 -1772 6660
		mu 0 3 2198 410 1371
		f 3 -6385 -6661 -6384
		mu 0 3 2427 2198 1371
		f 3 -4449 6661 -6660
		mu 0 3 1910 648 1691
		f 3 -332 6662 -713
		mu 0 3 317 319 648
		f 3 -6637 -4678 6663
		mu 0 3 348 2257 564
		f 3 -6664 -1359 6664
		mu 0 3 348 564 1126
		f 3 6665 -331 -2453
		mu 0 3 1691 319 318
		f 3 -6663 -6666 -6662
		mu 0 3 648 319 1691
		f 3 -611 6666 -1357
		mu 0 3 564 563 1125
		f 3 6667 -6667 -2646
		mu 0 3 1761 1125 563
		f 3 6668 -6265 -6272
		mu 0 3 2452 1375 1434
		f 3 -6669 -6271 -1779
		mu 0 3 1375 2452 1376
		f 3 6669 -636 -1114
		mu 0 3 953 587 586
		f 3 -1377 -6377 6670
		mu 0 3 1141 1140 587
		f 3 -2368 6671 6672
		mu 0 3 1653 271 2126
		f 3 -5975 -6673 -5977
		mu 0 3 1887 1653 2126
		f 3 6673 -1113 -1379
		mu 0 3 1141 953 952
		f 3 -6674 -6671 -6670
		mu 0 3 953 1141 587
		f 3 -2954 6674 -5182
		mu 0 3 993 1863 2323
		f 3 -3393 -5180 -6675
		mu 0 3 1863 1987 2323
		f 3 6675 -5840 -6400
		mu 0 3 2406 481 2407
		f 3 -5834 -513 6676
		mu 0 3 2405 480 481
		f 3 6677 -2863 -14
		mu 0 3 13 1836 14
		f 3 6678 -6678 -5369
		mu 0 3 2293 1836 13
		f 3 -1635 6679 -4
		mu 0 3 3 1299 4
		f 3 -6680 -6111 6680
		mu 0 3 4 1299 2292
		f 3 -6046 6681 -6047
		mu 0 3 872 2063 94
		f 3 -6682 -3717 -2035
		mu 0 3 94 2063 1508
		f 3 6682 -1101 -4898
		mu 0 3 2290 12 943
		f 3 -6681 6683 -4912
		mu 0 3 4 2292 2290
		f 3 -6648 6684 -4872
		mu 0 3 873 425 2288
		f 3 -4881 -4879 -6685
		mu 0 3 425 1249 2288
		f 3 -5370 -13 6685
		mu 0 3 2292 13 12
		f 3 -6684 -6686 -6683
		mu 0 3 2290 2292 12
		f 3 -2001 6686 -1304
		mu 0 3 1089 1490 1087
		f 3 -4970 -6687 -3256
		mu 0 3 1486 1087 1490
		f 3 6687 6688 -5811
		mu 0 3 1680 1201 1726
		f 3 -6299 -6688 -3828
		mu 0 3 1678 1201 1680
		f 3 -2879 6689 -21
		mu 0 3 19 1842 20
		f 3 -5318 -5319 -6690
		mu 0 3 1842 2261 20
		f 3 -4723 6690 -1781
		mu 0 3 1377 2269 331
		f 3 6691 -55 -348
		mu 0 3 2461 51 50
		f 3 6692 6693 6694
		mu 0 3 2455 2462 1635
		f 3 -5254 6695 -6403
		mu 0 3 2077 2337 2455
		f 3 -5055 -56 6696
		mu 0 3 2267 49 51
		f 3 -6692 -6691 -6697
		mu 0 3 51 2461 2267
		f 3 -2334 -3325 6697
		mu 0 3 1635 1426 1966
		f 3 -6695 -6698 6698
		mu 0 3 2455 1635 1966
		f 3 -5519 -3424 6699
		mu 0 3 2366 1918 1997
		f 3 -6700 -5925 -5927
		mu 0 3 2366 1997 1995
		f 3 6700 -6028 -6025
		mu 0 3 1238 2422 1481
		f 3 -2636 6701 -1527
		mu 0 3 1237 1757 1238
		f 3 -5600 6702 6703
		mu 0 3 2374 1374 1373
		f 3 -6703 -6039 -1777
		mu 0 3 1373 1374 737
		f 3 -4710 -539 6704
		mu 0 3 2264 504 503
		f 3 6705 -6705 -4865
		mu 0 3 2286 2264 503
		f 3 6706 -6225 -5424
		mu 0 3 2358 1210 2357
		f 3 -1487 6707 -6480
		mu 0 3 1037 1210 1294
		f 3 6708 -5584 -1429
		mu 0 3 1173 1752 295
		f 3 -4866 -6706 6709
		mu 0 3 1173 2264 2286
		f 3 -5076 -6571 6710
		mu 0 3 2307 2306 2340
		f 3 -6035 6711 -6096
		mu 0 3 2339 2307 2425
		f 3 -5297 6712 6713
		mu 0 3 2343 2272 749
		f 3 -6713 -5136 -2888
		mu 0 3 749 2272 745
		f 3 -6712 -6711 6714
		mu 0 3 2425 2307 2340
		f 3 -6034 -6715 -5272
		mu 0 3 550 2425 2340
		f 3 -839 6715 -6714
		mu 0 3 749 748 2343
		f 3 -5585 -5586 -6716
		mu 0 3 748 1443 2343
		f 3 -4833 6716 -3433
		mu 0 3 1014 2279 2002
		f 3 -6717 -5890 6717
		mu 0 3 2002 2279 817
		f 3 -6484 6718 -2284
		mu 0 3 1391 2252 1615
		f 3 -4672 6719 6720
		mu 0 3 1620 2256 1615
		f 3 -1358 -2656 6721
		mu 0 3 1126 1125 1474
		f 3 -3779 -6665 6722
		mu 0 3 2082 348 1126
		f 3 6723 -559 6724
		mu 0 3 1243 519 521
		f 3 -4065 -6724 -6179
		mu 0 3 645 519 1243
		f 3 -6110 6725 -1968
		mu 0 3 1473 2082 1474
		f 3 -6723 -6722 -6726
		mu 0 3 2082 1126 1474
		f 3 -5671 6726 -2317
		mu 0 3 1626 2105 1630
		f 3 -6727 -6242 -6239
		mu 0 3 1630 2105 1629
		f 3 -6172 6727 -6169
		mu 0 3 0 2262 1256
		f 3 6728 -6728 -4696
		mu 0 3 2261 1256 2262
		f 3 6729 -4697 -6171
		mu 0 3 2440 2260 2262
		f 3 -5320 6730 6731
		mu 0 3 20 2260 2259
		f 3 6732 6733 -2552
		mu 0 3 1729 167 793
		f 3 -3921 6734 -6734
		mu 0 3 167 912 793
		f 3 -4694 6735 -6170
		mu 0 3 0 2259 2440
		f 3 -6730 -6736 -6731
		mu 0 3 2260 2440 2259
		f 3 -6735 6736 -3922
		mu 0 3 793 912 1596
		f 3 -6737 -1058 -2240
		mu 0 3 1596 912 914
		f 3 6737 -1755 -4351
		mu 0 3 2207 1363 862
		f 3 -6524 -1753 6738
		mu 0 3 1514 1364 1363
		f 3 -4575 6739 6740
		mu 0 3 2060 610 2457
		f 3 -6077 -6741 -6485
		mu 0 3 2058 2060 2457
		f 3 6741 -6258 -6257
		mu 0 3 1514 2207 2208
		f 3 -6742 -6739 -6738
		mu 0 3 2207 1514 1363
		f 3 -6602 -6603 6742
		mu 0 3 1086 705 2295
		f 3 -6743 -4919 -1301
		mu 0 3 1086 2295 315
		f 3 -3542 6743 -782
		mu 0 3 706 1663 707
		f 3 -2397 -759 6744
		mu 0 3 1663 688 687
		f 3 6745 -6218 -6217
		mu 0 3 2391 2388 2127
		f 3 -5711 -6363 -6746
		mu 0 3 2391 2390 2388
		f 3 6746 -6562 -5567
		mu 0 3 707 687 2369
		f 3 -6747 -6744 -6745
		mu 0 3 687 707 1663
		f 3 6747 -3459 6748
		mu 0 3 436 418 422
		f 3 6749 -1346 -6749
		mu 0 3 422 16 436
		f 3 -5472 -6213 6750
		mu 0 3 2361 2216 2446
		f 3 -6751 -6216 -6623
		mu 0 3 2361 2446 2365
		f 3 -6750 -1344 6751
		mu 0 3 16 422 1092
		f 3 -17 -6752 -3736
		mu 0 3 17 16 1092
		f 3 -2621 -3684 6752
		mu 0 3 746 612 2051
		f 3 -6340 -6753 -3682
		mu 0 3 2052 746 2051
		f 3 -6493 6753 -6222
		mu 0 3 1367 2447 1410
		f 3 -6754 -6452 -6450
		mu 0 3 1410 2447 1993
		f 3 -2256 6754 -6444
		mu 0 3 1603 1602 659
		f 3 -6755 6755 -5639
		mu 0 3 659 1602 435
		f 3 6756 -2821 -2074
		mu 0 3 23 1825 1528
		f 3 -6757 -6435 -6595
		mu 0 3 1825 23 1824
		f 3 -5640 6757 -6756
		mu 0 3 1602 2011 435
		f 3 -6758 -3467 -6374
		mu 0 3 435 2011 1870
		f 3 -2113 6758 -3460
		mu 0 3 418 1545 423
		f 3 -6759 -6358 -6512
		mu 0 3 423 1545 1542
		f 3 6759 -5327 -5330
		mu 0 3 1806 2345 708
		f 3 6760 6761 -2775
		mu 0 3 1805 2398 1806
		f 3 6762 -6657 -6656
		mu 0 3 629 1458 524
		f 3 -6763 -3131 -3130
		mu 0 3 1920 1921 528
		f 3 -5774 6763 6764
		mu 0 3 151 2345 1515
		f 3 -4949 -6765 -2050
		mu 0 3 913 151 1515
		f 3 -6455 -6453 6765
		mu 0 3 2170 1854 2417
		f 3 -4209 -6766 -5982
		mu 0 3 1492 2170 2417
		f 3 6766 6767 -4486
		mu 0 3 2219 718 692
		f 3 -6768 -798 -764
		mu 0 3 692 718 690
		f 3 -6274 -4906 6768
		mu 0 3 2338 2226 2291
		f 3 -6769 -5263 -5261
		mu 0 3 2338 2291 3
		f 3 -1757 6769 -4487
		mu 0 3 860 1045 2219
		f 3 -6767 -6770 -4485
		mu 0 3 718 2219 1045
		f 3 6770 -1923 -3558
		mu 0 3 649 1456 883
		f 3 -6771 -3111 -3114
		mu 0 3 1456 649 1912
		f 3 6771 -5740 -3294
		mu 0 3 1752 2286 1957
		f 3 -6709 -6710 -6772
		mu 0 3 1752 1173 2286
		f 3 -6534 -5703 6772
		mu 0 3 2390 2385 2384
		f 3 -6368 -6362 -6773
		mu 0 3 2384 2386 2390
		f 3 -6108 -1970 6773
		mu 0 3 1133 1473 1475
		f 3 -6774 -3635 -4997
		mu 0 3 1133 1475 1136
		f 3 6774 -5885 -5887
		mu 0 3 614 47 2409
		f 3 -52 6775 6776
		mu 0 3 48 47 1857
		f 3 -3741 6777 -3890
		mu 0 3 440 1525 2111
		f 3 -6191 -6193 -6778
		mu 0 3 1525 1163 2111
		f 3 6778 6779 -2670
		mu 0 3 1769 850 86
		f 3 -6780 -4517 -4516
		mu 0 3 86 850 1144
		f 3 6780 6781 -4555
		mu 0 3 2232 2277 1339
		f 3 -1713 -6782 -4790
		mu 0 3 530 1339 2277
		f 3 -3830 6782 -881
		mu 0 3 342 2095 782
		f 3 -6300 -6298 -6783
		mu 0 3 2095 1678 782
		f 3 6783 -4789 -6781
		mu 0 3 2232 1683 2277
		f 3 -2439 -6784 6784
		mu 0 3 1684 1683 2232
		f 3 -1086 6785 -5347
		mu 0 3 932 934 2325
		f 3 -1088 -5183 6786
		mu 0 3 934 935 2324
		f 3 -2940 -2539 6787
		mu 0 3 1859 1223 1239
		f 3 -5282 -6788 -2938
		mu 0 3 1231 1859 1239
		f 3 -6787 6788 -6786
		mu 0 3 934 2324 2325
		f 3 -5190 -5185 -6789
		mu 0 3 2324 370 2325
		f 3 -3042 6789 -4541
		mu 0 3 1890 1891 2230
		f 3 -6790 -4523 -6075
		mu 0 3 2230 1891 2018
		f 3 -1616 -6573 6790
		mu 0 3 1286 625 1726
		f 3 -6791 -6689 -5812
		mu 0 3 1286 1726 1201
		f 3 -2709 -414 6791
		mu 0 3 1780 349 389
		f 3 -4389 -6792 -4392
		mu 0 3 1064 1780 389
		f 3 6792 -4705 -5643
		mu 0 3 1521 2263 1404
		f 3 -2060 -5022 -6793
		mu 0 3 1521 1272 2263
		f 3 -6186 6793 6794
		mu 0 3 2036 2433 799
		f 3 -6154 -908 -6794
		mu 0 3 2433 797 799
		f 3 -3905 6795 6796
		mu 0 3 2114 2113 2112
		f 3 -5241 -6797 6797
		mu 0 3 2334 2333 1736
		f 3 -6795 -2674 6798
		mu 0 3 2036 799 1770
		f 3 -5944 -6799 -5943
		mu 0 3 1925 2036 1770
		f 3 -5726 6799 -6798
		mu 0 3 1736 792 2334
		f 3 -5242 -6800 -2945
		mu 0 3 1739 2334 792
		f 3 -5701 6800 -5729
		mu 0 3 355 975 2389
		f 3 -6801 -6532 -6533
		mu 0 3 2389 975 2385
		f 3 -3322 6801 -1
		mu 0 3 0 1964 1
		f 3 -4934 -4936 -6802
		mu 0 3 1964 590 1
		f 3 6802 -5894 -5904
		mu 0 3 2412 1667 688
		f 3 -2404 6803 6804
		mu 0 3 1668 1667 1673
		f 3 6805 -5773 -941
		mu 0 3 822 817 151
		f 3 -5324 -6718 -6806
		mu 0 3 822 2002 817
		f 3 -2411 6806 -5903
		mu 0 3 1671 1673 2412
		f 3 -6807 -6804 -6803
		mu 0 3 2412 1673 1667
		f 3 -2695 6807 -4180
		mu 0 3 683 1774 1679
		f 3 -6297 6808 -2697
		mu 0 3 782 1679 1775
		f 3 -3698 6809 -3703
		mu 0 3 1902 2059 2061
		f 3 -5842 -6810 -5845
		mu 0 3 1905 2061 2059
		f 3 -677 6810 -3944
		mu 0 3 171 620 2120
		f 3 -3945 6811 -3946
		mu 0 3 172 2120 1968
		f 3 -4778 -1749 6812
		mu 0 3 2274 1362 754
		f 3 -4782 -6813 -5086
		mu 0 3 366 2276 453
		f 3 -6540 -3330 6813
		mu 0 3 620 1967 1968
		f 3 -6811 -6814 -6812
		mu 0 3 2120 620 1968
		f 3 6814 -4941 -368
		mu 0 3 351 479 352
		f 3 6815 -3600 -6815
		mu 0 3 351 1142 479
		f 3 6816 -4343 -2769
		mu 0 3 1803 2204 1804
		f 3 -6449 -5544 6817
		mu 0 3 1911 2031 2204
		f 3 6818 -1829 -437
		mu 0 3 408 1409 358
		f 3 -6819 -5919 -6221
		mu 0 3 1409 408 1367
		f 3 6819 -1720 6820
		mu 0 3 2070 1343 1342
		f 3 6821 -5987 -6821
		mu 0 3 1342 2414 2070
		f 3 -2786 -6461 6822
		mu 0 3 1811 958 2456
		f 3 -6462 6823 -6823
		mu 0 3 2456 923 1811
		f 3 6824 -6820 -3733
		mu 0 3 2069 1343 2070
		f 3 -6202 -6825 6825
		mu 0 3 2115 1343 2069
		f 3 -3362 6826 -5721
		mu 0 3 1977 1889 2153
		f 3 -4131 -6827 -5470
		mu 0 3 1978 2153 1889
		f 3 -1746 6827 -6424
		mu 0 3 1360 1340 2301
		f 3 -4994 -4996 6828
		mu 0 3 2300 1349 2301
		f 3 -3761 6829 -3763
		mu 0 3 97 2074 998
		f 3 -6830 -3747 -6001
		mu 0 3 998 2074 526
		f 3 -6828 6830 -6829
		mu 0 3 2301 1340 2300
		f 3 -5527 6831 -1716
		mu 0 3 553 2033 1340
		f 3 -6775 6832 -6776
		mu 0 3 47 614 1857
		f 3 -2930 -6833 -2927
		mu 0 3 617 1857 614
		f 3 -6831 -6832 6833
		mu 0 3 2300 1340 2033
		f 3 -3594 -4990 -6834
		mu 0 3 2033 878 2300
		f 3 -4149 -5014 6834
		mu 0 3 1960 2157 1610
		f 3 -6835 -2267 -5916
		mu 0 3 1960 1610 1609
		f 3 -3997 -919 6835
		mu 0 3 2128 808 807
		f 3 -4869 -3998 6836
		mu 0 3 2287 95 2128
		f 3 6837 -6475 -6608
		mu 0 3 964 1695 1121
		f 3 -6838 -1126 -5638
		mu 0 3 1695 964 963
		f 3 -6836 6838 -6837
		mu 0 3 2128 807 2287
		f 3 -4457 -4867 -6839
		mu 0 3 807 80 2287
		f 3 -6592 6839 -1217
		mu 0 3 1026 2329 1027
		f 3 -6840 -6558 6840
		mu 0 3 1027 2329 597
		f 3 -4823 -4821 6841
		mu 0 3 2220 261 702
		f 3 -4493 -4495 -6842
		mu 0 3 702 1236 2220
		f 3 -1218 6842 -3875
		mu 0 3 1028 1027 2109
		f 3 -6841 -6556 -6843
		mu 0 3 1027 597 2109
		f 3 -2533 -3245 6843
		mu 0 3 968 1724 1946
		f 3 -1794 -6844 -6069
		mu 0 3 1386 968 1946
		f 3 -257 -6588 6844
		mu 0 3 247 246 676
		f 3 -6845 -5538 -6500
		mu 0 3 247 676 969
		f 3 6845 -6502 -6501
		mu 0 3 969 2038 1705
		f 3 -6846 -1134 -5765
		mu 0 3 2038 969 121
		f 3 6846 -5317 -3359
		mu 0 3 1509 2261 1844
		f 3 -6847 -2038 -6729
		mu 0 3 2261 1509 1256
		f 3 -6227 -6451 6847
		mu 0 3 1901 1410 1989
		f 3 -6848 -3390 -3909
		mu 0 3 1901 1989 1990
		f 3 -4739 6848 -6329
		mu 0 3 1840 2131 2454
		f 3 -6849 -4031 -6342
		mu 0 3 2454 2131 2132
		f 3 -5226 6849 6850
		mu 0 3 2040 2330 1731
		f 3 6851 -2558 -6850
		mu 0 3 2330 1730 1731
		f 3 -4567 -4569 6852
		mu 0 3 885 1211 1612
		f 3 -1493 -6853 -2271
		mu 0 3 1212 885 1612
		f 3 -3217 -2556 6853
		mu 0 3 1940 596 1730
		f 3 -5577 -6854 -6852
		mu 0 3 2330 1940 1730
		f 3 6854 -6422 6855
		mu 0 3 758 2421 2139
		f 3 -4071 6856 -6855
		mu 0 3 758 316 2421
		f 3 6857 -5408 6858
		mu 0 3 1157 1150 582
		f 3 -6859 -2872 -5688
		mu 0 3 1157 582 601
		f 3 6859 -6208 -6207
		mu 0 3 2378 316 1454
		f 3 -6857 -6860 -6024
		mu 0 3 2421 316 2378
		f 3 -5775 -6764 6860
		mu 0 3 2398 1515 2345
		f 3 -6861 -6760 -6762
		mu 0 3 2398 2345 1806
		f 3 -5016 6861 -4146
		mu 0 3 1610 2302 2156
		f 3 6862 6863 6864
		mu 0 3 2463 1994 2156
		f 3 6865 -5805 6866
		mu 0 3 1909 2401 1912
		f 3 -6867 -4450 -3105
		mu 0 3 1909 1912 1910
		f 3 -3413 6867 -3414
		mu 0 3 603 1845 1994
		f 3 -6864 -6868 -5624
		mu 0 3 2156 1994 1845
		f 3 -5344 6868 6869
		mu 0 3 2266 1023 1885
		f 3 -6870 -3026 -4718
		mu 0 3 2266 1885 772
		f 3 6870 -4727 -1434
		mu 0 3 1176 2271 1177
		f 3 -4730 -6871 -6370
		mu 0 3 2273 2271 1176
		f 3 6871 -6560 -6246
		mu 0 3 1885 1219 1502
		f 3 -5342 -6872 -6869
		mu 0 3 1023 1219 1885
		f 3 6872 -3903 -6796
		mu 0 3 2113 869 2112
		f 3 -6873 -6565 -6566
		mu 0 3 869 2113 1399
		f 3 -5405 -5406 6873
		mu 0 3 1411 1291 1413
		f 3 -1834 -6874 -4901
		mu 0 3 943 1411 1413
		f 3 6874 -6250 -2608
		mu 0 3 646 2450 1747
		f 3 6875 -707 -6175
		mu 0 3 2441 646 645
		f 3 6876 -6856 -6421
		mu 0 3 434 758 2139
		f 3 -5541 -851 -6877
		mu 0 3 434 759 758
		f 3 -6371 -6411 6877
		mu 0 3 1418 2317 1587
		f 3 -1849 -6878 -2220
		mu 0 3 1416 1418 1587
		f 3 -474 6878 -592
		mu 0 3 442 444 549
		f 3 -6879 -1382 6879
		mu 0 3 549 444 1142
		f 3 -5603 6880 -6704
		mu 0 3 1373 1972 2374
		f 3 6881 -5596 -5601
		mu 0 3 2374 2373 2371
		f 3 6882 -5589 -5595
		mu 0 3 2373 1972 1435
		f 3 -6881 -6883 -6882
		mu 0 3 2374 1972 2373
		f 3 -5955 6883 -1079
		mu 0 3 929 2243 930
		f 3 -6884 -4875 -4622
		mu 0 3 930 2243 1831
		f 3 6884 6885 -4296
		mu 0 3 2195 2190 2194
		f 3 6886 -4278 -4285
		mu 0 3 2192 2190 1797
		f 3 6887 -4673 -4671
		mu 0 3 2255 2256 1075
		f 3 -6576 -6720 -6888
		mu 0 3 2255 1615 2256
		f 3 -6886 -6887 6888
		mu 0 3 2194 2190 2192
		f 3 -4293 -6889 6889
		mu 0 3 2189 2194 2192
		f 3 -6220 -6219 6890
		mu 0 3 1945 993 1944
		f 3 6891 -6891 -5131
		mu 0 3 2315 1945 1944
		f 3 -4275 6892 -1117
		mu 0 3 955 2189 338
		f 3 -6893 -6890 -4284
		mu 0 3 338 2189 2192
		f 3 -5411 -5718 6893
		mu 0 3 2356 110 2392
		f 3 -4162 -6894 -6482
		mu 0 3 1391 2161 2393
		f 3 -5612 6894 -1362
		mu 0 3 949 944 1128
		f 3 -3857 -3856 -6895
		mu 0 3 944 2101 1128
		f 3 6895 -4439 6896
		mu 0 3 1180 2065 490
		f 3 -5832 -4957 -6897
		mu 0 3 490 2297 1180
		f 3 -5521 -2723 6897
		mu 0 3 2022 1788 1787
		f 3 -6045 -6898 -6163
		mu 0 3 2354 2353 2438
		f 3 -6896 -1439 6898
		mu 0 3 2065 1180 1179
		f 3 -3729 -6899 -3730
		mu 0 3 2067 2065 1179
		f 3 -4474 6899 -6311
		mu 0 3 1588 2016 1808
		f 3 -6900 6900 -2781
		mu 0 3 1808 2016 874
		f 3 6901 -6008 -6006
		mu 0 3 2253 2368 2316
		f 3 6902 -5564 -6902
		mu 0 3 2253 2252 2368
		f 3 -3500 6903 -6901
		mu 0 3 2016 893 874
		f 3 -3011 -6904 -1028
		mu 0 3 892 874 893
		f 3 -2668 6904 -5439
		mu 0 3 1768 96 1769
		f 3 -6905 -976 -6779
		mu 0 3 1769 96 850
		f 3 6905 -2657 -6668
		mu 0 3 1761 1764 1125
		f 3 -6590 -4805 -6906
		mu 0 3 1761 1763 1764
		f 3 6906 6907 -6527
		mu 0 3 2073 1619 2459
		f 3 -4799 -6907 -6192
		mu 0 3 1163 1619 2073
		f 3 -6725 6908 -6237
		mu 0 3 1243 521 2448
		f 3 -2713 -4524 6909
		mu 0 3 521 815 2223
		f 3 -6528 6910 -6530
		mu 0 3 977 2459 985
		f 3 -2295 -6911 -6908
		mu 0 3 1619 985 2459
		f 3 -4585 6911 -6473
		mu 0 3 2235 2236 1971
		f 3 -5401 -5399 -6912
		mu 0 3 2236 1651 1971
		f 3 -2732 -6633 6912
		mu 0 3 1779 1792 349
		f 3 -5957 -2705 -6913
		mu 0 3 349 279 1779
		f 3 -5536 -5535 6913
		mu 0 3 1378 763 1377
		f 3 -6914 -1782 -4624
		mu 0 3 1378 1377 35
		f 3 -4556 6914 -6785
		mu 0 3 2232 34 1684
		f 3 -628 -1483 -6915
		mu 0 3 578 577 2464
		f 3 -5015 -5620 6915
		mu 0 3 2302 2157 2376
		f 3 -6862 6916 -6865
		mu 0 3 2156 2302 2463
		f 3 -6916 6917 -6917
		mu 0 3 2302 2376 2463
		f 3 -5619 -6863 -6918
		mu 0 3 2376 1994 2463
		f 3 -1156 -1823 6918
		mu 0 3 984 983 1406
		f 3 -6509 -6919 -6508
		mu 0 3 2053 1242 2055
		f 3 -6910 6919 -6909
		mu 0 3 521 2223 2448
		f 3 -6920 6920 -6236
		mu 0 3 2448 2223 2445
		f 3 -4526 6921 -6921
		mu 0 3 2223 2224 2445
		f 3 -6212 -6922 -4527
		mu 0 3 1855 2445 2224
		f 3 6922 -1111 6923
		mu 0 3 2239 951 950
		f 3 -6620 -6924 -2853
		mu 0 3 1833 2239 950
		f 3 6924 6925 -4082
		mu 0 3 1294 2358 2145
		f 3 -6708 -6707 -6925
		mu 0 3 1294 1210 2358
		f 3 -6310 6926 -6309
		mu 0 3 6 533 1823
		f 3 -6927 -575 -2816
		mu 0 3 1823 533 535
		f 3 6927 -6926 -5425
		mu 0 3 1496 2145 2358
		f 3 -2011 -4083 -6928
		mu 0 3 1496 1292 2145
		f 3 6928 -989 -3004
		mu 0 3 1881 860 691
		f 3 6929 -3006 -4005
		mu 0 3 862 1881 697
		f 3 -5995 -5994 6930
		mu 0 3 1669 2056 1868
		f 3 -5896 -6931 -6476
		mu 0 3 689 1669 1868
		f 3 -5566 6931 -1754
		mu 0 3 1364 860 862
		f 3 -6932 -6929 -6930
		mu 0 3 862 860 1881
		f 3 6932 -282 6933
		mu 0 3 1650 271 270
		f 3 -6933 -3990 -6672
		mu 0 3 271 1650 2126
		f 3 -2378 6934 -3166
		mu 0 3 1586 1655 1927
		f 3 -4794 -6935 -6281
		mu 0 3 496 1927 1655
		f 3 6935 -284 -5400
		mu 0 3 1651 270 272
		f 3 -6934 -6936 -2363
		mu 0 3 1650 270 1651
		f 3 6936 -3835 6937
		mu 0 3 2097 2096 1692
		f 3 -4452 -6937 -3837
		mu 0 3 834 2096 2097
		f 3 6938 -6517 -6519
		mu 0 3 2383 1517 1567
		f 3 -6939 -5697 -2054
		mu 0 3 1517 2383 674;
	setAttr ".fc[4500:4711]"
		f 3 -6938 -1205 6939
		mu 0 3 2097 1692 2465
		f 3 -3843 -6940 -3842
		mu 0 3 2099 2097 2465
		f 3 -6201 6940 -6826
		mu 0 3 2069 2152 2115
		f 3 -6941 -4124 -3918
		mu 0 3 2115 2152 1353
		f 3 -2771 -3109 6941
		mu 0 3 1803 403 1911
		f 3 -6818 -6817 -6942
		mu 0 3 1911 2204 1803
		f 3 -6123 -3957 6942
		mu 0 3 2167 1721 935
		f 3 -4192 -6943 -4190
		mu 0 3 320 2167 935
		f 3 -2582 6943 -1322
		mu 0 3 1739 1738 2466
		f 3 -3812 -3810 -6944
		mu 0 3 1738 2091 2466
		f 3 -6822 -5986 6944
		mu 0 3 2414 1342 1111
		f 3 -1336 -6464 -6945
		mu 0 3 1111 1110 2414
		f 3 -5776 -6761 6945
		mu 0 3 1884 2398 1805
		f 3 -3023 6946 6947
		mu 0 3 1807 223 2467
		f 3 -2460 -3478 6948
		mu 0 3 40 1696 1754
		f 3 -44 -6949 -2626
		mu 0 3 41 40 1754
		f 3 6949 -6948 6950
		mu 0 3 1805 1807 2467
		f 3 -6950 -2777 -2778
		mu 0 3 1807 1805 710
		f 3 -5193 -4470 6951
		mu 0 3 593 1147 1895
		f 3 -3053 -6952 -3049
		mu 0 3 1894 593 1895
		f 3 6952 -6947 -3022
		mu 0 3 1884 2467 223
		f 3 -6953 -6946 -6951
		mu 0 3 2467 1884 1805
		f 3 -5368 -6679 6953
		mu 0 3 2172 1836 2293
		f 3 -4914 -4222 -6954
		mu 0 3 2293 1300 2172
		f 3 -4650 6954 -2756
		mu 0 3 502 2251 1799
		f 3 -4652 -2759 6955
		mu 0 3 2251 1800 393
		f 3 -6875 -6876 6956
		mu 0 3 2450 646 2441
		f 3 -6177 -6253 -6957
		mu 0 3 2441 1555 2450
		f 3 -6955 -6956 6957
		mu 0 3 1799 2251 393
		f 3 -2757 -6958 -419
		mu 0 3 392 1799 393
		f 3 6958 -5674 -2138
		mu 0 3 1555 2135 634
		f 3 -6176 -6178 -6959
		mu 0 3 1555 645 2135
		f 3 -5680 6959 -2613
		mu 0 3 1750 1983 1751
		f 3 -6960 -6324 -6323
		mu 0 3 1751 1983 2281
		f 3 -1360 6960 -4691
		mu 0 3 1127 21 2259
		f 3 -22 -6732 -6961
		mu 0 3 21 20 2259
		f 3 -4795 -6203 6961
		mu 0 3 2468 2444 46
		f 3 -6962 -53 6962
		mu 0 3 2468 46 48
		f 3 6963 -4686 -2896
		mu 0 3 1183 1953 1185
		f 3 -3282 -6964 -5962
		mu 0 3 1954 1953 1183
		f 3 -6777 -2929 6964
		mu 0 3 48 1857 1856
		f 3 -6963 -6965 -4242
		mu 0 3 2468 48 1856
		f 3 -6007 6965 -5558
		mu 0 3 2316 2367 2315
		f 3 -5560 -6892 -6966
		mu 0 3 2367 1945 2315
		f 3 -6598 -6597 6966
		mu 0 3 2294 651 1457
		f 3 -4918 -6967 -5807
		mu 0 3 315 2294 1457
		f 3 -540 6967 -1819
		mu 0 3 505 504 1404
		f 3 -5642 -6968 -4709
		mu 0 3 1275 1404 504
		f 3 6968 -2694 -4455
		mu 0 3 1775 1774 1423
		f 3 -6969 -6809 -6808
		mu 0 3 1774 1775 1679
		f 3 -6851 6969 6970
		mu 0 3 2040 1731 2328
		f 3 -6971 -6591 -6593
		mu 0 3 2040 2328 1026
		f 3 -4157 -4482 6971
		mu 0 3 1913 290 2159
		f 3 -1825 6972 -4159
		mu 0 3 1406 1407 2159
		f 3 -5175 -5177 6973
		mu 0 3 1155 1892 43
		f 3 -6974 -50 -4732
		mu 0 3 1155 43 45
		f 3 -2513 -3115 6974
		mu 0 3 1407 1717 1913
		f 3 -6975 -6972 -6973
		mu 0 3 1407 1913 2159
		f 3 -6428 -5278 6975
		mu 0 3 2066 2342 2249
		f 3 -4643 -3726 -6976
		mu 0 3 2249 141 2066
		f 3 6976 -5478 -935
		mu 0 3 818 2469 819
		f 3 -5756 -6977 -1474
		mu 0 3 1202 2469 818
		f 3 6977 -3332 -3529
		mu 0 3 2027 1729 1969
		f 3 -3613 -6733 -6978
		mu 0 3 2027 167 1729
		f 3 -3629 6978 -6269
		mu 0 3 2038 2039 2451
		f 3 -6979 -6507 -6505
		mu 0 3 2451 2039 1379
		f 3 -1243 -5568 6979
		mu 0 3 1047 1046 2369
		f 3 -1244 6980 -2228
		mu 0 3 1045 1047 1590
		f 3 -5128 6981 -1967
		mu 0 3 1472 2314 1205
		f 3 -4027 6982 -2488
		mu 0 3 1708 1266 1471
		f 3 -5772 -2226 6983
		mu 0 3 2369 1591 1590
		f 3 -6980 -6984 -6981
		mu 0 3 1047 2369 1590
		f 3 -1965 6984 -5130
		mu 0 3 942 1471 2470
		f 3 -6982 -6985 -6983
		mu 0 3 1266 2470 1471
		f 3 -5912 -5911 6985
		mu 0 3 1203 638 1766
		f 3 -2666 -6986 -5479
		mu 0 3 1767 1203 1766
		f 3 6986 -4384 -4786
		mu 0 3 2014 1120 1101
		f 3 -6987 -3490 -1351
		mu 0 3 1120 2014 1121
		f 3 -5455 -5454 6987
		mu 0 3 698 1773 2320
		f 3 -5171 -772 -6988
		mu 0 3 2320 699 698
		f 3 -6607 -6609 6988
		mu 0 3 18 25 1121
		f 3 -19 -6989 -3489
		mu 0 3 8 18 1121
		f 3 -6083 6989 -6635
		mu 0 3 2427 1798 2195
		f 3 -6990 -4277 -6885
		mu 0 3 2195 1798 2190
		f 3 6990 -6614 -6615
		mu 0 3 2350 1758 1263
		f 3 -6125 -6991 -6124
		mu 0 3 2285 1758 2350
		f 3 -5126 -5124 6991
		mu 0 3 2312 1094 2071
		f 3 -6606 -6992 -6605
		mu 0 3 2072 2312 2071
		f 3 -3996 -3988 6992
		mu 0 3 1698 2125 724
		f 3 -2467 -6993 -804
		mu 0 3 723 1698 724
		f 3 6993 -6748 -3458
		mu 0 3 439 418 436
		f 3 -471 -6438 -6994
		mu 0 3 439 441 418
		f 3 -5796 -3543 6994
		mu 0 3 2238 2028 951
		f 3 -6995 -6923 -4593
		mu 0 3 2238 951 2239
		f 3 -5067 -5068 6995
		mu 0 3 1976 1856 1255
		f 3 -6996 -2037 -3358
		mu 0 3 1976 1255 1509
		f 3 6996 -6031 -6030
		mu 0 3 2424 2019 53
		f 3 -4182 -4183 -6997
		mu 0 3 2164 1195 2166
		f 3 -5806 6997 -5808
		mu 0 3 1457 2401 1455
		f 3 -3107 -6998 -6866
		mu 0 3 1909 1455 2401
		f 3 -6630 -6026 6998
		mu 0 3 2147 2423 2422
		f 3 -6702 6999 -6701
		mu 0 3 1238 1757 2422
		f 3 -5952 7000 -3283
		mu 0 3 17 2415 1955
		f 3 -6465 -6463 -7001
		mu 0 3 2415 1110 1955
		f 3 7001 -6429 -6430
		mu 0 3 624 2342 1540
		f 3 -5571 -7002 -683
		mu 0 3 623 2342 624
		f 3 -6471 -6361 7002
		mu 0 3 1687 2237 1973
		f 3 -2444 -7003 -3349
		mu 0 3 739 1687 1973
		f 3 7003 -5487 -5495
		mu 0 3 2362 999 889
		f 3 -2845 -7004 -5489
		mu 0 3 1832 999 2362
		f 3 -5723 -6624 7004
		mu 0 3 2280 607 2394
		f 3 -6437 -7005 -6553
		mu 0 3 1623 2280 2394
		f 3 7005 -2841 -4876
		mu 0 3 2289 938 1831
		f 3 -5494 -7006 -5488
		mu 0 3 2362 938 2289
		f 3 -817 -2214 7006
		mu 0 3 291 211 1585
		f 3 7007 -3924 -7007
		mu 0 3 1585 2116 291
		f 3 -4965 -1998 7008
		mu 0 3 430 1488 1487
		f 3 7009 -5648 7010
		mu 0 3 1487 2379 2380
		f 3 7011 -1609 -3925
		mu 0 3 2116 1281 1280
		f 3 -3927 -7012 -7008
		mu 0 3 1585 1281 2116
		f 3 7012 -5647 -3969
		mu 0 3 2122 2380 1573
		f 3 -3970 -3971 7013
		mu 0 3 2122 1572 430
		f 3 7014 -3008 -2174
		mu 0 3 1569 452 967
		f 3 -5080 -5087 -7015
		mu 0 3 1569 1724 452
		f 3 7015 -7009 -7011
		mu 0 3 2380 430 1487
		f 3 -7013 -7014 -7016
		mu 0 3 2380 2122 430
		f 3 -6160 7016 -5110
		mu 0 3 1904 2310 1484
		f 3 -5108 -1992 -7017
		mu 0 3 2310 1399 1484
		f 3 -6970 7017 -5222
		mu 0 3 2328 1731 598
		f 3 -2557 -651 -7018
		mu 0 3 1731 596 598
		f 3 -5463 7018 -2789
		mu 0 3 927 2360 923
		f 3 -7019 -6350 -6824
		mu 0 3 923 2360 1811
		f 3 -5892 7019 -4408
		mu 0 3 1660 1668 1672
		f 3 -7020 -6805 -2410
		mu 0 3 1672 1668 1673
		f 3 -3631 -5817 7020
		mu 0 3 1104 1103 2402
		f 3 -7021 -5859 -1330
		mu 0 3 1104 2402 1105
		f 3 -104 -3762 7021
		mu 0 3 98 97 997
		f 3 -3366 -7022 -4435
		mu 0 3 849 98 997
		f 3 -6816 -3601 7022
		mu 0 3 1142 351 552
		f 3 -6880 -7023 -1384
		mu 0 3 549 1142 552
		f 3 7023 -6375 -6373
		mu 0 3 2142 1513 1870
		f 3 -4076 -2045 -7024
		mu 0 3 2142 433 1513
		f 3 7024 -6585 -6577
		mu 0 3 1478 2460 1186
		f 3 -1978 -6579 -7025
		mu 0 3 1478 473 2460
		f 3 7025 -3787 -3786
		mu 0 3 1148 1273 294
		f 3 7026 -1595 -7026
		mu 0 3 1148 1274 1273
		f 3 -3483 7027 -5093
		mu 0 3 1544 2013 1154
		f 3 -7028 -5421 -5420
		mu 0 3 1154 2013 1690
		f 3 -7027 -1396 7028
		mu 0 3 1274 1148 1150
		f 3 -6858 -5409 -7029
		mu 0 3 1150 1157 1274
		f 3 7029 -4048 -6408
		mu 0 3 2434 2133 387
		f 3 7030 -6152 -6185
		mu 0 3 1664 2434 2433
		f 3 -6719 7031 -6721
		mu 0 3 1615 2252 1620
		f 3 -4665 -7032 -6903
		mu 0 3 2253 1620 2252
		f 3 -7031 7032 -7030
		mu 0 3 2434 1664 2133
		f 3 -2401 -5682 -7033
		mu 0 3 1664 1010 2133
		f 3 7033 -1993 -1811
		mu 0 3 1398 1483 1399
		f 3 7034 -6469 -6470
		mu 0 3 1483 1395 2233
		f 3 -7035 -7034 7035
		mu 0 3 1395 1483 1398
		f 3 -3411 -7036 -1810
		mu 0 3 1397 1395 1398
		f 3 -7010 -1997 7036
		mu 0 3 2379 1487 1486
		f 3 -5649 -7037 -3255
		mu 0 3 1571 2379 1486
		f 3 -1071 -97 7037
		mu 0 3 921 89 91
		f 3 -7038 -6646 -6647
		mu 0 3 921 91 809
		f 3 -1839 -6 7038
		mu 0 3 1412 3 5
		f 3 -7039 -4899 -4900
		mu 0 3 1412 5 943
		f 3 7039 -700 -1043
		mu 0 3 904 639 638
		f 3 -7040 -6547 -6548
		mu 0 3 639 904 660
		f 3 -156 7040 -1740
		mu 0 3 146 148 1355
		f 3 -7041 -3758 -3759
		mu 0 3 1355 148 302
		f 3 -6677 -6676 7041
		mu 0 3 2405 481 2406
		f 3 7042 -7042 -5837
		mu 0 3 492 2405 2406
		f 3 -6076 -6486 7043
		mu 0 3 609 618 2457
		f 3 -6740 -663 -7044
		mu 0 3 2457 610 609
		f 3 7044 -5835 -7043
		mu 0 3 492 2404 2405
		f 3 -6305 -7045 -524
		mu 0 3 491 2404 492
		f 3 -563 -2561 7045
		mu 0 3 525 375 1732
		f 3 -2550 -7046 -4218
		mu 0 3 1025 525 1732
		f 3 -3229 -1409 7046
		mu 0 3 600 1159 1161
		f 3 -653 7047 -5685
		mu 0 3 601 600 2382
		f 3 -6446 7048 7049
		mu 0 3 2346 2326 2471
		f 3 7050 -5348 -5346
		mu 0 3 2346 2347 932
		f 3 7051 -1408 -5686
		mu 0 3 2382 1161 1160
		f 3 -7052 -7048 -7047
		mu 0 3 1161 2382 600
		f 3 -5186 -3934 7052
		mu 0 3 2326 370 2117
		f 3 -7053 7053 -7049
		mu 0 3 2326 2117 2471
		f 3 -4097 7054 -2635
		mu 0 3 1235 2147 1757
		f 3 -6999 -7000 -7055
		mu 0 3 2147 2422 1757
		f 3 -7050 7055 -7051
		mu 0 3 2346 2471 2347
		f 3 -7056 -7054 -6447
		mu 0 3 2347 2471 2117
		f 3 -5301 -6694 7056
		mu 0 3 1638 1635 2462
		f 3 -6696 7057 -6693
		mu 0 3 2455 2337 2462
		f 3 -6644 7058 -6643
		mu 0 3 1319 2332 2318
		f 3 -5161 -7059 -5237
		mu 0 3 1156 2318 2332
		f 3 7059 -6055 -2336
		mu 0 3 1638 2337 1639
		f 3 -7060 -7057 -7058
		mu 0 3 2337 1638 2462
		f 3 -5309 7060 -98
		mu 0 3 89 2062 92
		f 3 -7061 -4056 -2545
		mu 0 3 92 2062 1727
		f 3 7061 -2618 -3296
		mu 0 3 1958 501 1752
		f 3 -3298 -536 -7062
		mu 0 3 1958 502 501
		f 3 -6513 -6514 7062
		mu 0 3 2396 2043 2419
		f 3 -7063 -6011 -6013
		mu 0 3 2396 2419 1756
		f 3 7063 -6699 -5299
		mu 0 3 712 2455 1966
		f 3 -6404 -7064 -788
		mu 0 3 303 2455 712
		f 3 7064 -6601 -5926
		mu 0 3 2309 705 2366
		f 3 -781 -7065 -5097
		mu 0 3 652 705 2309
		f 3 7065 -5166 -4859
		mu 0 3 2284 2319 69
		f 3 -6535 -7066 -6536
		mu 0 3 810 2319 2284
		f 3 7066 -562 -1927
		mu 0 3 1460 522 524
		f 3 -7067 -1929 -1282
		mu 0 3 522 1460 123
		f 3 7067 -846 -842
		mu 0 3 751 753 752
		f 3 -483 -844 -7068
		mu 0 3 751 754 753;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
	setAttr ".vcs" 2;
createNode lightLinker -s -n "lightLinker1";
	rename -uid "9B456AC9-42CB-EDFE-1EF0-A7BBB885860E";
	setAttr -s 2 ".lnk";
	setAttr -s 2 ".slnk";
createNode displayLayerManager -n "layerManager";
	rename -uid "FE375475-4B9C-187E-D598-9499192CD9D8";
createNode displayLayer -n "defaultLayer";
	rename -uid "C2C17F47-4C4B-3979-2A99-1EB69B048421";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "5D6F7106-40C8-74FA-D092-8E9137710B7B";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "8B859E9D-44B3-9E85-A1FC-9882D066ED70";
	setAttr ".g" yes;
createNode skinCluster -n "Helmet_skinCluster";
	rename -uid "0569B490-405B-D609-EAA2-499884796E5F";
	setAttr -s 2354 ".wl";
	setAttr ".wl[0:499].w"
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
		1 0 1;
	setAttr ".wl[500:999].w"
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
		1 0 1;
	setAttr ".wl[1000:1499].w"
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
		1 0 1;
	setAttr ".wl[1500:1999].w"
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
		1 0 1;
	setAttr ".wl[2000:2353].w"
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
		1 0 1;
	setAttr ".pm[0]" -type "matrix" 2.0731685376878032e-14 -5.2736972103718422e-13 -1 -0
		 0.99999999999999956 -2.7642915900707262e-08 2.0731699180479388e-14 0 -2.7642915845119117e-08 -0.99999999999999922 5.2736971586760892e-13 0
		 -162.57510095546689 0.6631271895736045 -6.9220508941227083e-11 1;
	setAttr ".gm" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1;
	setAttr ".dpf[0]"  4;
	setAttr ".mi" 5;
	setAttr ".ucm" yes;
createNode dagPose -n "bindPose1";
	rename -uid "5A43965B-4FF4-E6F3-A0DE-6B9FE47A8139";
	setAttr -s 207 ".wm";
	setAttr -s 207 ".xm";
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
	setAttr ".xm[10]" -type "matrix" "xform" 1.0000000000000004 1.0000000000000002 0.99999999999999944 2.8494871086844684
		 1.4107710302056788 2.6725246597991861 0 5.5162687301636311 1.3147660493850672
		 -1.4279042482376099 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999978 1 no;
	setAttr ".xm[11]" -type "matrix" "xform" 1 0.99999999999999978 0.99999999999999967 -0.075700955616242127
		 0.80336814696867653 -0.076070501056283102 0 17.809522628784187 1.6431300764452317e-14
		 5.6843418860808015e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 0.99999999999999978 1.0000000000000007 no;
	setAttr ".xm[12]" -type "matrix" "xform" 1.0000000000000002 1 1 -2.0122792321330962e-16
		 6.2450045135165068e-17 -0.68030878144743478 0 27.771139144897504 1.3322676295501878e-14
		 -1.1368683772161603e-13 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000002
		 1.0000000000000004 no;
	setAttr ".xm[13]" -type "matrix" "xform" 1.0000000000000004 1 1 0.022439294079822175
		 -0.030151140935290543 0.034659238401632195 0 9.0836915969848633 -7.1054273576010019e-14
		 9.9475983006414026e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 1 no;
	setAttr ".xm[14]" -type "matrix" "xform" 1.0000000000000004 1.0000000000000002 1.0000000000000002 0.022439294486885784
		 -0.030151008698346637 0.034659239879545549 0 18.167383193969734 -2.8421709430404007e-14
		 7.1054273576010019e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 1 no;
	setAttr ".xm[15]" -type "matrix" "xform" 1.0000000000000002 1.0000000000000011 0.99999999999999956 -1.1828228767081526
		 0.025716916543067354 0.032269676501439172 0 27.251073837280284 -2.1316282072803006e-14
		 9.9475983006414026e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 1 no;
	setAttr ".xm[16]" -type "matrix" "xform" 0.99999999999999978 0.99999999999999967
		 0.99999999999999978 -0.074569197575235543 -0.0022820379734449945 -0.040463566458286797 0 3.3758335113525533
		 -0.75357073545451669 -0.18286436796188354 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 0.99999999999999978 0.99999999999999889 1.0000000000000004 no;
	setAttr ".xm[17]" -type "matrix" "xform" 1.0000000000000009 1 1.0000000000000004 1.1102230246251568e-16
		 -5.551115123125779e-17 0.5510472548888049 0 6.0982089042663432 5.6843418860808015e-14
		 1.4210854715202004e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000004 1.0000000000000002 no;
	setAttr ".xm[18]" -type "matrix" "xform" 1.0000000000000002 1 1 1.1102230246251565e-16
		 2.4980018054066027e-16 0.36249110587625905 0 5.1690001487731934 -1.4210854715202004e-14
		 4.2632564145606011e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999911
		 1 0.99999999999999956 no;
	setAttr ".xm[19]" -type "matrix" "xform" 1 0.99999999999999989 0.99999999999999967 4.4408920985006271e-16
		 9.7144514654701197e-17 0.17453292469247375 0 2.4739999771118164 4.2632564145606011e-14
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978 1 1 no;
	setAttr ".xm[20]" -type "matrix" "xform" 0.99999999999999978 0.99999999999999989
		 0.99999999999999989 1.1102230246251568e-16 1.1102230246251568e-16 6.9388939039072296e-17 0 0
		 7.1054273576010019e-15 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000002
		 1.0000000000000004 no;
	setAttr ".xm[21]" -type "matrix" "xform" 0.9999996316517169 0.99999981507862401 1.0000002528266176 -1.7409453364821168
		 0.0093664423370746243 -0.0062341522340832959 0 -0.026051871478557587 0.8372567892074585
		 -0.13588717579841614 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000002 1.0000000000000002 no;
	setAttr ".xm[22]" -type "matrix" "xform" 1.000000009650917 1.0000002839078339 1.0000006056330468 1.4607142444651497
		 0.018527703714381939 0.056854586160323684 0 0.02307400107383728 -1.2556303739547729
		 0.20771951973438263 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000002 1.0000000000000002 no;
	setAttr ".xm[23]" -type "matrix" "xform" 0.99999999999999989 1.0000000000000002 0.99999999999999967 2.7755575615628909e-16
		 1.9428902930940242e-16 2.775557561562892e-17 0 0 7.1054273576010019e-15 0 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978 1 1 no;
	setAttr ".xm[24]" -type "matrix" "xform" 1.0000008389197823 1.00000003147498 1.0000008000115874 1.4521295356545496
		 -0.0054920740258540268 -0.12677017567499557 0 -0.11467906087636948 -1.0599122047424316
		 0.078904859721660614 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 0.99999999999999978 1.0000000000000004 no;
	setAttr ".xm[25]" -type "matrix" "xform" 1.0000003950449767 1.0000000750726692 1.0000000362585935 -1.6969877075244761
		 0.014713472843873237 0.024770673537747243 0 0.22618305683135986 1.0043277740478516
		 -0.17148947715759277 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 0.99999999999999978 1.0000000000000004 no;
	setAttr ".xm[26]" -type "matrix" "xform" 1.0000000000000004 1.0000000000000002 0.99999999999999989 5.5511151231257815e-17
		 -0 2.7755575615628901e-17 0 0 -1.4210854715202004e-14 0 0 0 0 0 0 0 0 0 0 0
		 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999911 1 0.99999999999999956 no;
	setAttr ".xm[27]" -type "matrix" "xform" 0.99999990917698656 0.99999998719095429
		 1.0000004534925364 1.5641145668482133 0.067896608331522959 -0.030594677852394038 0 0.024000829085707664
		 -0.95245260000228882 0.17066174745559692 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 0.99999999999999978 1.0000000000000002 no;
	setAttr ".xm[28]" -type "matrix" "xform" 0.99999968144438944 1.0000001289909664 1.0000001069018631 -1.6325643838951414
		 -0.10050122053759425 -0.40696670970340787 0 0.7936587929725647 2.2543637752532959
		 -0.40005671977996826 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 0.99999999999999978 1.0000000000000002 no;
	setAttr ".xm[29]" -type "matrix" "xform" 0.99999959643127334 1.0000001380230064 1.0000003098924723 1.6062074447785186
		 -0.0039197405992290723 0.018557934088980009 0 3.0127959251403809 -1.1746264696121216
		 -0.25765565037727356 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000004 1.0000000000000002 no;
	setAttr ".xm[30]" -type "matrix" "xform" 1.0000000000000002 1 0.99999999999999944 -0.48466133745210704
		 -0.3408227139232512 0.20683246463072913 0 3.3143784999847554 -0.30591726303099165
		 2.3911108970642037 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999889 1.0000000000000004 no;
	setAttr ".xm[31]" -type "matrix" "xform" 1.0000000000000002 1 1.0000000000000002 0.18311366302368809
		 0.010559986230106639 0.25889657159602564 0 4.9575676918029927 -0.14312039315700531
		 -0.19884027540683746 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 1.0000000000000007 no;
	setAttr ".xm[32]" -type "matrix" "xform" 1.0000000000000004 1 1 -5.5511151231257827e-17
		 -0 0.37152822127820773 0 3.8159999847411825 1.8474111129762605e-13 6.3948846218409017e-14 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978 1 0.99999999999999978 no;
	setAttr ".xm[33]" -type "matrix" "xform" 1 1 1 0 -5.5511151231257827e-17 0.08581784014125636 0 2.0399999618530416
		 7.1054273576010019e-15 1.7763568394002505e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 0.99999999999999956 1 1 no;
	setAttr ".xm[34]" -type "matrix" "xform" 0.99999999999999978 1 0.99999999999999978 0
		 -5.5511151231257839e-17 3.4694469519536148e-17 0 -1.4210854715202004e-14 -7.1054273576010019e-15
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[35]" -type "matrix" "xform" 0.99999946480614721 1.0000001770959435 0.9999997508001981 -1.5609512298852535
		 -0.042159402183274589 0.015204622239493829 0 -0.054713461548089981 0.71343755722045898
		 -0.014652246609330177 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1 1.0000000000000002 no;
	setAttr ".xm[36]" -type "matrix" "xform" 1.0000001428084215 0.99999988469054224 1.0000003883697175 1.5596492166521927
		 0.0341006338599711 -0.026988945936961987 0 0.0004720540891867131 -0.8191680908203125
		 0.026693591848015785 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1 1.0000000000000002 no;
	setAttr ".xm[37]" -type "matrix" "xform" 0.99999999999999967 0.99999999999999978
		 1 -5.5511151231257839e-17 2.7755575615628926e-17 3.4694469519536154e-17 0 0
		 0 -7.1054273576010019e-15 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 1 1 no;
	setAttr ".xm[38]" -type "matrix" "xform" 0.99999988946596841 0.999999454827179 1.0000007217093581 -1.4359692657740715
		 -0.018836745539018821 -0.016266454339930087 0 0.20186616480350494 0.80776137113571167
		 0.1402687132358551 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000004
		 1.0000000000000002 1 no;
	setAttr ".xm[39]" -type "matrix" "xform" 0.9999998587022888 1.0000002928037157 1.0000005095807429 1.5475661337456235
		 0.029802952879196074 -0.15786395923333499 0 -0.18117344379425049 -0.95169156789779663
		 0.05974341556429863 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000004
		 1.0000000000000002 1 no;
	setAttr ".xm[40]" -type "matrix" "xform" 1.0000000000000002 1.0000000000000004 1 8.3266726846886704e-17
		 -5.5511151231257815e-17 -6.9388939039072268e-18 0 -2.8421709430404007e-14 1.4210854715202004e-14
		 7.1054273576010019e-15 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 0.99999999999999978 no;
	setAttr ".xm[41]" -type "matrix" "xform" 1.0000001409490069 0.99999954102064292 0.99999961403560966 1.6406996076240148
		 0.17690468103159296 0.10407747281150763 0 -0.31624341011047363 -1.1258573532104492
		 -0.041761618107557297 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999956 1 no;
	setAttr ".xm[42]" -type "matrix" "xform" 0.99999965600226426 1.0000004190616893 0.99999977234468207 -1.2191081251906755
		 0.15038579510988906 -0.15626738683326372 0 0.66327989101409912 1.2714208364486694
		 0.66612738370895386 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999956 1 no;
	setAttr ".xm[43]" -type "matrix" "xform" 0.99999966214935876 1.0000002112316997 1.0000006635977112 1.6789820458871862
		 0.064067227725963002 0.057698293663884778 0 2.1307656764984131 -0.93637555837631226
		 -0.042818330228328705 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 1.0000000000000007 no;
	setAttr ".xm[44]" -type "matrix" "xform" 0.99999999999999989 0.99999999999999989
		 0.99999999999999967 -0.23212590879105988 -0.20611149294555786 -0.027830380771128975 0 3.3743038177490234
		 -0.54251688718794355 1.0917565822601283 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999889 1.0000000000000004 no;
	setAttr ".xm[45]" -type "matrix" "xform" 1.0000000000000002 1 1.0000000000000004 0.1116285440033984
		 -0.0020409533590841928 0.51337956704180743 0 5.6455168724060023 -0.041624534875168706
		 -0.020689174532893873 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000002 1.0000000000000004 no;
	setAttr ".xm[46]" -type "matrix" "xform" 1.0000000000000002 1 1.0000000000000002 -5.5511151231257839e-17
		 1.3877787807814452e-16 0.33098423135410443 0 4.9770002365112447 -7.1054273576010019e-14
		 -9.5923269327613525e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 0.99999999999999956 no;
	setAttr ".xm[47]" -type "matrix" "xform" 1.0000000000000002 1.0000000000000002 1 0
		 3.8857805861880474e-16 0.1600117814250466 0 2.265000104904189 3.5527136788005009e-14
		 1.5987211554602254e-13 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 0.99999999999999978 no;
	setAttr ".xm[48]" -type "matrix" "xform" 0.99999999999999967 0.99999999999999944
		 0.99999999999999956 0 4.1633363423443385e-16 -1.110223024625157e-16 0 0 7.1054273576010019e-15
		 -3.5527136788005009e-15 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999978 1 no;
	setAttr ".xm[49]" -type "matrix" "xform" 0.99999975306999345 0.99999963989934137
		 1.0000007688403454 1.6192838575793556 -0.065981721150420058 -0.069194057761615912 0 -0.29134967923164368
		 -0.83934855461120605 0.10798317939043045 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000004
		 1.0000000000000007 1.0000000000000004 no;
	setAttr ".xm[50]" -type "matrix" "xform" 0.99999919712436802 1.0000000820379971 1.0000006702841624 -1.5234293696932564
		 -0.047647231760897135 -0.12346384849996439 0 -0.28514593839645386 0.95045852661132812
		 0.12603393197059631 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000004
		 1.0000000000000007 1.0000000000000004 no;
	setAttr ".xm[51]" -type "matrix" "xform" 1 1 0.99999999999999989 -1.1102230246251564e-16
		 1.3877787807814457e-16 9.7144514654701185e-17 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
		 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978 1 0.99999999999999978 no;
	setAttr ".xm[52]" -type "matrix" "xform" 1.0000000264064073 0.9999999396013004 1.0000000435020089 -1.7339966232510031
		 -0.10392338356941043 -0.11966693973431904 0 0.32797184586524963 0.9215092658996582
		 -0.085949592292308807 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1.0000000000000002 no;
	setAttr ".xm[53]" -type "matrix" "xform" 0.99999932683657933 0.99999993039625046
		 1.0000002070983376 1.5721648815870313 -0.014209383886978713 -0.16513384808834886 0 0.024140262976288795
		 -1.0388995409011841 -0.060721941292285919 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1 1 1.0000000000000002 no;
	setAttr ".xm[54]" -type "matrix" "xform" 1.0000000000000002 1 1.0000000000000002 5.5511151231257827e-17
		 -5.5511151231257815e-17 -3.8857805861880469e-16 0 1.4210854715202004e-14 1.4210854715202004e-14
		 -3.5527136788005009e-15 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 0.99999999999999956 no;
	setAttr ".xm[55]" -type "matrix" "xform" 0.99999972456906949 0.99999941808954806
		 1.0000007527339339 1.4949871170900277 -0.025855884748706433 0.066852258259669922 0 0.2205377072095871
		 -0.85365182161331177 0.17308798432350159 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 0.99999999999999978 no;
	setAttr ".xm[56]" -type "matrix" "xform" 0.99999957936798312 0.99999988361196257
		 1.000000599607004 -1.4011216604973136 -0.037867635935197833 -0.25602314186279429 0 0.84601008892059326
		 2.2463278770446777 -0.36374911665916443 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 0.99999999999999978 no;
	setAttr ".xm[57]" -type "matrix" "xform" 0.99999993702015921 1.0000004725531628 1.0000006823909877 1.614657629255686
		 0.020837269334543225 -0.055219995972395235 0 2.9306397438049316 -1.0530205965042114
		 0.10622538626194 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000002 1.0000000000000004 no;
	setAttr ".xm[58]" -type "matrix" "xform" 1.0000000000000004 1.0000000000000004 0.99999999999999867 1.2839421076547719
		 0.69645929885484559 0.35794391277517801 0 1.992446541786201 1.3566048145294474
		 -2.5815360546112114 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999889 1.0000000000000004 no;
	setAttr ".xm[59]" -type "matrix" "xform" 1 1.0000000000000004 1.0000000000000002 0.061621083266618436
		 -0.033724831256182378 0.40571933881715627 0 4.3779997825622416 9.9475983006414026e-14
		 -7.1054273576010019e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 0.99999999999999956 1.0000000000000013 no;
	setAttr ".xm[60]" -type "matrix" "xform" 1 0.99999999999999978 0.99999999999999989 -5.5511151231257839e-17
		 -5.5511151231257821e-17 0.17453292469247381 0 3.0859999656677246 4.2632564145606011e-14
		 7.1054273576010019e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 0.99999999999999956
		 0.99999999999999978 no;
	setAttr ".xm[61]" -type "matrix" "xform" 1.0000000000000002 1 1.0000000000000002 0
		 2.7755575615628907e-17 5.5511151231257815e-17 0 -1.4210854715202004e-14 0 0 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000002 1.0000000000000002 no;
	setAttr ".xm[62]" -type "matrix" "xform" 0.99999973433928968 1.0000001462562786 0.99999964709905353 1.4332710648136535
		 0.053277825214941683 -0.010850733322946159 0 0.032609831541776657 -1.2505120038986206
		 0.23255948722362518 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 0.99999999999999978 no;
	setAttr ".xm[63]" -type "matrix" "xform" 1.0000002949494462 1.0000006879354686 1.0000000746940501 -1.6410508857957131
		 0.05004429823685929 -0.10985573842526836 0 0.025126185268163681 1.0055598020553589
		 -0.1642291396856308 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 0.99999999999999978 no;
	setAttr ".xm[64]" -type "matrix" "xform" 1 0.99999999999999978 1 5.5511151231257839e-17
		 -1.1102230246251565e-16 1.6653345369377348e-16 0 -1.4210854715202004e-14 -1.4210854715202004e-14
		 -1.4210854715202004e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 0.99999999999999956
		 0.99999999999999978 no;
	setAttr ".xm[65]" -type "matrix" "xform" 0.99999950663216208 1.0000010766839063 1.000000076818832 -1.9693627397531599
		 0.0046023009588228459 -0.16129289610502648 0 0.9717247486114502 1.4014512300491333
		 -0.14114634692668915 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000002
		 1 no;
	setAttr ".xm[66]" -type "matrix" "xform" 1.0000002152704877 0.99999946225935088 1.0000002346373011 1.5992081291367986
		 -0.12513701209549655 -0.12650328243416961 0 -0.667408287525177 -1.0775562524795532
		 -0.12794335186481476 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000002
		 1 no;
	setAttr ".xm[67]" -type "matrix" "xform" 0.99999985938807279 0.99999929097918383
		 1.0000013629716229 2.2279050115451207 -0.1544668307832982 -0.01146766206148264 0 0.64729577302932739
		 -0.96654504537582397 -1.6289659738540649 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 0.99999999999999956 1.0000000000000013 no;
	setAttr ".xm[68]" -type "matrix" "xform" 1.0000005297746932 0.99999994925870539 1.0000000413519912 -1.2154490532785094
		 1.1486536606352626 -1.015420957452394 0 4.4936628341674805 1.3014988899230957
		 1.6121578216552734 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 0.99999999999999956 1.0000000000000013 no;
	setAttr ".xm[69]" -type "matrix" "xform" 1 0.99999999999999956 0.99999999999999989 0.057382000604555151
		 0.12785412347368244 -0.010579529318345349 0 3.4445061683654821 -0.3846808075904562
		 -2.3793244361877459 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999889 1.0000000000000004 no;
	setAttr ".xm[70]" -type "matrix" "xform" 1.0000000000000002 1 1 2.2204460492503141e-16
		 2.2204460492503131e-16 0.40793579989913942 0 5.8770980834960902 0.043181736022219752
		 0.24087569117545549 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000004
		 1.0000000000000002 no;
	setAttr ".xm[71]" -type "matrix" "xform" 1.0000000000000002 0.99999999999999967 0.99999999999999989 5.5511151231257876e-17
		 1.6653345369377348e-16 0.25992435299201333 0 4.0799999237060547 0 -9.0594198809412774e-14 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978 1 1 no;
	setAttr ".xm[72]" -type "matrix" "xform" 1.0000000000000002 0.99999999999999933 1 -5.5511151231257864e-17
		 3.053113317719181e-16 0.21845240790709738 0 2.5950000286102437 7.1054273576010019e-14
		 -2.1316282072803006e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1.0000000000000004 1.0000000000000002 no;
	setAttr ".xm[73]" -type "matrix" "xform" 1 1.0000000000000002 1.0000000000000002 0
		 2.7755575615628914e-16 0 0 0 -7.1054273576010019e-15 -3.5527136788005009e-15 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978 1.0000000000000007
		 1 no;
	setAttr ".xm[74]" -type "matrix" "xform" 0.99999886471819233 0.99999983790507996
		 1.0000003427745672 1.3606801118293657 -0.025005629151750645 0.12626220880750536 0 -0.063993111252784729
		 -0.85745382308959961 0.10691250860691071 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1
		 0.99999999999999978 0.99999999999999978 no;
	setAttr ".xm[75]" -type "matrix" "xform" 0.99999960537877297 0.99999938826991797
		 1.0000002495356564 -1.7221446856375353 -0.016275980875410927 -0.025306448205291911 0 0.010526166297495365
		 0.81960934400558472 -0.13341586291790009 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1
		 0.99999999999999978 0.99999999999999978 no;
	setAttr ".xm[76]" -type "matrix" "xform" 1 0.99999999999999978 1 5.5511151231257827e-17
		 1.6653345369377348e-16 5.5511151231257827e-17 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
		 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978 1.0000000000000004 1.0000000000000002 no;
	setAttr ".xm[77]" -type "matrix" "xform" 0.99999996566862637 0.99999944896817794
		 1.0000004852974091 -1.6172376859738047 -0.047691678711290604 0.10048856934139264 0 0.26480457186698914
		 0.85484915971755981 -0.19481898844242096 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1
		 1.0000000000000002 1 no;
	setAttr ".xm[78]" -type "matrix" "xform" 0.99999996967203331 1.0000000889709162 1.0000000579795725 1.5493194150901559
		 -0.021525439221598327 -0.02596213896471173 0 0.069226585328578949 -1.0913615226745605
		 0.043683923780918121 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000002
		 1 no;
	setAttr ".xm[79]" -type "matrix" "xform" 1 1.0000000000000002 0.99999999999999989 3.3306690738754691e-16
		 1.6653345369377351e-16 -3.8857805861880474e-16 0 0 -1.4210854715202004e-14 3.5527136788005009e-15 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978 1 1 no;
	setAttr ".xm[80]" -type "matrix" "xform" 1.0000000313653405 0.99999985475846309 1.0000005936606244 1.5983579680449838
		 0.043978281202556299 -0.011118333274334249 0 -0.29782053828239441 -1.2285306453704834
		 0.24912306666374207 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 0.99999999999999978
		 1.0000000000000002 no;
	setAttr ".xm[81]" -type "matrix" "xform" 1.0000005583202496 0.99999973982171531 0.99999956766612874 -1.6653882974364476
		 0.052462901360085322 -0.36203537393717983 0 0.50059968233108521 1.8029537200927734
		 -0.63873136043548584 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 0.99999999999999978
		 1.0000000000000002 no;
	setAttr ".xm[82]" -type "matrix" "xform" 0.99999957714433663 0.99999945615395336
		 0.99999972901885237 1.5055952899562182 -0.041522176277796537 0.10394815574482717 0 2.7877869606018066
		 -1.1705151796340942 -0.049520816653966904 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1 1.0000000000000004 1.0000000000000002 no;
	setAttr ".xm[83]" -type "matrix" "xform" 1 1 1 -0.20276557329418868 -0.27590811869800336
		 0.14865119937913093 0 1.1633778810501099 1.317058801651001 0.5195159912109375 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978 0.99999999999999889
		 1.0000000000000004 no;
	setAttr ".xm[84]" -type "matrix" "xform" 1 1.0000000000000007 0.99999999999999911 -1.5707963267948963
		 -3.0814879110195774e-33 2.775557561562891e-17 0 -0.30493038892745972 2.553955078125
		 -0.31007954478263855 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999889 1.0000000000000004 no;
	setAttr ".xm[85]" -type "matrix" "xform" 1 1.0000000000000007 0.99999999999999911 1.5707963267948961
		 -5.5511151231257827e-17 -8.3266726846886741e-17 0 0.1662900298833847 -2.3569538593292236
		 -0.57057946920394897 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999889 1.0000000000000004 no;
	setAttr ".xm[86]" -type "matrix" "xform" 1.000000975898407 0.99999988309838517 0.99999978553530278 4.7170862121234788e-07
		 2.3087252754486541e-07 9.099573766574037e-07 0 0.00014082015612615351 9.9294510008007819e-05
		 -7.3835904501606819e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 1 no;
	setAttr ".xm[87]" -type "matrix" "xform" 0.99999902410254571 1.0000001169016286 1.0000002144647435 3.1415921818812911
		 -2.3087350620475144e-07 -9.0995925668266661e-07 0 0.90345364809036255 0.045634780079126358
		 -5.8869633674621582 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999902410254538
		 1.0000001169016286 1.0000002144647433 no;
	setAttr ".xm[88]" -type "matrix" "xform" 0.99999902410254593 1.0000001169016286 1.0000002144647437 -4.7170850362563966e-07
		 -2.3087350631577384e-07 -9.0995925668266639e-07 0 0.52354937791824341 2.2767336368560791
		 3.3924446105957031 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999902410254538
		 1.0000001169016286 1.0000002144647433 no;
	setAttr ".xm[89]" -type "matrix" "xform" 0.99999902410254526 1.0000002144647431 1.0000001169016288 1.5707958550863939
		 -2.3087350631577355e-07 -9.0995925668266629e-07 0 1.7487338781356812 -6.5995640754699707
		 1.441718578338623 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999902410254538
		 1.0000001169016286 1.0000002144647433 no;
	setAttr ".xm[90]" -type "matrix" "xform" 0.99999902410254526 1.0000002144647433 1.0000001169016286 -1.5707967985033986
		 -2.308735062047513e-07 -9.099592566826665e-07 0 1.4017719030380249 5.5079383850097656
		 -1.5861266851425171 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999902410254538
		 1.0000001169016286 1.0000002144647433 no;
	setAttr ".xm[91]" -type "matrix" "xform" 1.0000000000000004 0.99999999999999978 1.0000000000000002 4.6824455033833496e-12
		 -0.037582720016429066 -0.0057004004254963374 0 9.2570457458496378 1.1546319456101628e-14
		 -9.9475983006414026e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000002
		 1.0000000000000004 no;
	setAttr ".xm[92]" -type "matrix" "xform" 1.0000000000000004 0.99999999999999989 1.0000000000000002 -4.8572257327350605e-17
		 7.762887554996208e-17 6.9388939039072253e-18 0 18.514091491699276 8.8817841970012523e-15
		 -9.9475983006414026e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000002
		 1.0000000000000004 no;
	setAttr ".xm[93]" -type "matrix" "xform" 1.000000195336185 0.99999991204319383 0.99999976350341568 -1.6555180584207754
		 0.067735261213715786 0.026613771259245616 0 -0.33336412906646729 6.2225546836853027
		 -0.11083313822746277 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 1.0000000000000002 0.99999999999999978 no;
	setAttr ".xm[94]" -type "matrix" "xform" 1.000000195336185 0.99999991204319361 0.99999976350341568 1.4860745951690193
		 0.067735261213715772 0.02661377125924546 0 0.67768645286560059 -6.1670284271240234
		 -0.695564866065979 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 1.0000000000000002 0.99999999999999978 no;
	setAttr ".xm[95]" -type "matrix" "xform" 1.0000000000000004 1.0000000000000004 0.99999999999999967 2.8494871086844702
		 1.4107710302056791 -0.46906799379060754 0 5.5162200927734375 1.314811229705807
		 1.4278726577758791 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999978 1 no;
	setAttr ".xm[96]" -type "matrix" "xform" 1 0.99999999999999978 0.99999999999999944 -0.075700955616242183
		 0.80336814696867653 -0.076070501056282894 0 -17.809625625610355 2.8716144648832653e-06
		 0.00043809693306684494 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 0.99999999999999956 1.0000000000000004 no;
	setAttr ".xm[97]" -type "matrix" "xform" 1 1 1.0000000000000002 -2.0122792321330962e-16
		 2.7061686225238191e-16 -0.6803087814474349 0 -27.770694732666016 -3.4638958368304884e-14
		 5.6843418860808015e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000002
		 1.0000000000000007 no;
	setAttr ".xm[98]" -type "matrix" "xform" 1 1 1.0000000000000002 0.022439294079822283
		 -0.030151140935290387 0.034659238401632479 0 -9.0836620330810547 -1.4210854715202004e-14
		 -1.4210854715202004e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 0.99999999999999978 no;
	setAttr ".xm[99]" -type "matrix" "xform" 1.0000000000000002 1.0000000000000002 1.0000000000000002 0.022439294486885905
		 -0.030151008698346519 0.034659239879545889 0 -18.167304992675781 -7.1054273576010019e-15
		 -1.4210854715202004e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 0.99999999999999978 no;
	setAttr ".xm[100]" -type "matrix" "xform" 1.0000000000000002 1.0000000000000007 0.99999999999999956 -1.182822876708153
		 0.025716916543067622 0.032269676501439297 0 -27.251010894775412 -7.1054273576010019e-15
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 0.99999999999999978 no;
	setAttr ".xm[101]" -type "matrix" "xform" 0.99999999999999967 0.99999999999999933
		 0.99999999999999989 -0.074569197575235072 -0.0022820379734449399 -0.040463566458286901 0 -3.3758001327514471
		 0.75400394201277265 0.18280552327632194 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999933 1.0000000000000004 no;
	setAttr ".xm[102]" -type "matrix" "xform" 1.0000000000000004 1 1.0000000000000004 1.1102230246251568e-16
		 5.5511151231257815e-17 0.55104725488880479 0 -6.0983657836914205 -0.0001238507247620646
		 1.430381864508945e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000004
		 1.0000000000000007 1.0000000000000002 no;
	setAttr ".xm[103]" -type "matrix" "xform" 1.0000000000000007 1.0000000000000002 1.0000000000000002 5.5511151231257815e-17
		 2.4980018054066007e-16 0.36249110587625921 0 -5.1689915657043315 -7.7438591688405722e-05
		 -3.7045669152746541e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 1 0.99999999999999956 no;
	setAttr ".xm[104]" -type "matrix" "xform" 0.99999999999999989 0.99999999999999989
		 1.0000000000000002 5.5511151231257839e-17 1.8041124150158796e-16 0.17453292469247383 0 -2.4740469455719136
		 4.577730578603223e-05 3.4385015172944122e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 0.99999999999999933 0.99999999999999978 0.99999999999999978 no;
	setAttr ".xm[105]" -type "matrix" "xform" 0.99999999999999989 1 0.99999999999999989 -1.6653345369377348e-16
		 1.8041124150158796e-16 4.1633363423443383e-17 0 9.9999705582831666e-07 -7.9999998021662577e-06
		 -9.0000005350532319e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000002 0.99999999999999978 no;
	setAttr ".xm[106]" -type "matrix" "xform" 0.99999963165171735 0.99999981507862357
		 1.0000002528266181 -1.7409453364821177 0.0093664423370748429 -0.0062341522340827538 0 0.02605208195745945
		 -0.83725690841674805 0.13588663935661316 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1 1.0000000000000002 no;
	setAttr ".xm[107]" -type "matrix" "xform" 1.000000009650917 1.0000002839078332 1.0000006056330477 1.46071424446515
		 0.018527703714382657 0.056854586160323635 0 -0.02307378314435482 1.2556301355361938
		 -0.20772004127502441 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1 1.0000000000000002 no;
	setAttr ".xm[108]" -type "matrix" "xform" 0.99999999999999489 0.99999999606456824
		 1.0000000000000171 -3.1753462817537773e-08 -8.4932061383824886e-15 9.4077049123120866e-08 0 2.9999952460002532e-06
		 2.4602740396062472e-06 -8.9999997854306457e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 0.99999999999999933 0.99999999999999978 0.99999999999999978 no;
	setAttr ".xm[109]" -type "matrix" "xform" 1.0000008389826986 1.000000031529882 1.0000008038291917 1.4521295675960046
		 -0.0054920700108779929 -0.12677027041860559 0 0.11467871814966202 1.0599030256271362
		 -0.078905835747718811 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000051
		 1.0000000039354318 0.9999999999999829 no;
	setAttr ".xm[110]" -type "matrix" "xform" 1.0000003950473935 1.0000000751353133 1.0000000401289522 -1.6969876753019038
		 0.014713472057374777 0.024770580025234433 0 -0.22618307173252106 -1.0043362379074097
		 0.17148871719837189 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000051
		 1.0000000039354318 0.9999999999999829 no;
	setAttr ".xm[111]" -type "matrix" "xform" 1.0000000000000002 1.0000000000000004 1 0
		 1.6653345369377346e-16 1.3877787807814454e-16 0 5.0000018916307454e-06 -5.0000028153363019e-06
		 -9.0000008050594715e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 1 0.99999999999999956 no;
	setAttr ".xm[112]" -type "matrix" "xform" 0.99999990426642948 0.99999998719115801
		 0.9999999910069558 1.5641144978582249 0.067896611734216641 -0.030594167426317952 0 -0.023995624855160713
		 0.95242995023727417 -0.17066290974617004 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999956 1 no;
	setAttr ".xm[113]" -type "matrix" "xform" 0.99999968144438978 1.0000001289909661
		 1.000000106901864 -1.632564383895142 -0.10050122053759369 -0.40696670970340754 0 -0.79365825653076172
		 -2.2543647289276123 0.40005683898925781 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999956 1 no;
	setAttr ".xm[114]" -type "matrix" "xform" 0.99999959643127312 1.0000001380230059
		 1.0000003098924728 1.6062074447785186 -0.003919740599229238 0.018557934088979919 0 -3.0127890110015869
		 1.1746246814727783 0.25764673948287964 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000004
		 1.0000000000000007 1.0000000000000002 no;
	setAttr ".xm[115]" -type "matrix" "xform" 0.99999999999999989 0.99999999999999978
		 0.99999999999999944 -0.48466133745210677 -0.34082271392325142 0.20683246463072907 0 -3.3146772384643484
		 0.30593535304068098 -2.3912868499755913 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999933 1.0000000000000004 no;
	setAttr ".xm[116]" -type "matrix" "xform" 1.0000000000000004 1.0000000000000002 1.0000000000000004 0.18311366302368837
		 0.010559986230106516 0.25889657159602564 0 -4.9573006629943919 0.14326146245002747
		 0.19892024993895774 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000002 1.0000000000000007 no;
	setAttr ".xm[117]" -type "matrix" "xform" 1 0.99999999999999989 1.0000000000000002 1.110223024625157e-16
		 2.4980018054066027e-16 0.37152822127820773 0 -3.8160362243652344 3.0366025399075625e-05
		 3.2629206547341028e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 0.99999999999999978 0.99999999999999956 no;
	setAttr ".xm[118]" -type "matrix" "xform" 1.0000000000000004 1.0000000000000002 1.0000000000000007 2.9802322609739917e-08
		 1.6653345348697833e-16 0.085817840141256277 0 -2.0399997234344625 -1.7523876529423887e-05
		 -3.1002964529847077e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000002
		 0.99999999999999978 no;
	setAttr ".xm[119]" -type "matrix" "xform" 0.99999999999999978 1.0000000000000002
		 0.99999999999999989 0 1.9428902930940244e-16 4.8572257327350611e-17 0 1.9999988012386893e-06
		 -3.0000027422261155e-06 -1.1000000224470341e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 0.99999999999999956 0.99999999999999978 0.99999999999999933 no;
	setAttr ".xm[120]" -type "matrix" "xform" 0.9999994648061471 0.99999923394741708
		 1.0000000494261336 -1.5609515540096095 -0.042159546653056469 0.015204474765732777 0 0.054713848978281021
		 -0.71341860294342041 0.01463453471660614 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 0.99999999999999978 1.0000000000000002 no;
	setAttr ".xm[121]" -type "matrix" "xform" 1.0000001428084158 0.99999988469053647
		 1.0000003791572984 1.5596491961321723 0.034100634930631764 -0.026988849836918866 0 -0.0004728590720333159
		 0.81917691230773926 -0.026694096624851227 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1.0000000000000002 0.99999999999999978 1.0000000000000002 no;
	setAttr ".xm[122]" -type "matrix" "xform" 1 1.0000000000000007 1.0000000000000007 0
		 2.4980018054066027e-16 0 0 2.9999965960314512e-06 -2.9999976831618369e-06 -1.1999999916412207e-05 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000002 0.99999999999999978 no;
	setAttr ".xm[123]" -type "matrix" "xform" 0.99999988946596896 0.99999945482717867
		 1.0000007217093585 -1.4359692657740704 -0.01883674553901853 -0.016266454339929945 0 -0.20186634361743927
		 -0.80776065587997437 -0.14026825129985809 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1 0.99999999999999933 0.99999999999999933 no;
	setAttr ".xm[124]" -type "matrix" "xform" 0.99999985870228913 1.0000002928037155
		 1.0000005095807436 1.5475661337456235 0.029802952879196449 -0.15786395923333499 0 0.18117275834083557
		 0.95169192552566528 -0.059742990881204605 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1 0.99999999999999933 0.99999999999999933 no;
	setAttr ".xm[125]" -type "matrix" "xform" 1 0.99999999999999989 1 8.3266726846886753e-17
		 -0 -1.3877787807814457e-17 0 3.9999972187843014e-06 -1.9999929747882561e-06
		 -1.1000000061045512e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 0.99999999999999978 0.99999999999999956 no;
	setAttr ".xm[126]" -type "matrix" "xform" 1.0000001409490069 0.99999954102064226
		 0.99999961403561033 1.6406996076240143 0.17690468103159279 0.10407747281150745 0 0.31624287366867065
		 1.1258581876754761 0.041762605309486389 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1
		 1.0000000000000002 1 no;
	setAttr ".xm[127]" -type "matrix" "xform" 1.0000001133989531 1.0000004190617857 0.99999977234450788 -1.2191081251905629
		 0.150385795109889 -0.15626738683326391 0 -0.66329741477966309 -1.2714176177978516
		 -0.66612523794174194 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000002
		 1 no;
	setAttr ".xm[128]" -type "matrix" "xform" 1.0000000038634644 1.0000002112314594 1.0000006635977188 1.6789820458871751
		 0.064067227725962766 0.057698293663884639 0 -2.130779504776001 0.93637526035308838
		 0.042808365076780319 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000002 1.0000000000000007 no;
	setAttr ".xm[129]" -type "matrix" "xform" 0.99999999999999978 0.99999999999999978
		 0.99999999999999978 -0.23212590879105943 -0.20611149294555794 -0.027830380771128815 0 -3.3742079734802175
		 0.54299175739286909 -1.0917816162109411 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999933 1.0000000000000004 no;
	setAttr ".xm[130]" -type "matrix" "xform" 1 0.99999999999999989 1.0000000000000002 0.11162854400339839
		 -0.0020409533590840857 0.51337956704180732 0 -5.6457118988037216 0.041443493217229843
		 0.02067497372626903 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000002 1.0000000000000002 no;
	setAttr ".xm[131]" -type "matrix" "xform" 1.0000000000000004 1.0000000000000002 1.0000000000000002 1.6653345369377346e-16
		 -5.5511151231257796e-17 0.3309842313541051 0 -4.9770674705505371 -2.0846833649557084e-05
		 -2.3612021323060617e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000002
		 0.99999999999999978 no;
	setAttr ".xm[132]" -type "matrix" "xform" 1 0.99999999999999956 1 1.110223024625157e-16
		 -1.1102230246251565e-16 0.1600117814250463 0 -2.2649745941161967 5.0017570174532011e-05
		 -1.1221488421142567e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 0.99999999999999978 0.99999999999999978 no;
	setAttr ".xm[133]" -type "matrix" "xform" 0.99999999999969369 0.99999999999999944
		 1.0000002831333092 -3.8361632481737626e-08 -9.4534140773804018e-07 -4.6490589156213448e-15 0 9.999349259715018e-07
		 -6.0000003898608156e-06 8.2014721346723718e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1 1.0000000000000004 1 no;
	setAttr ".xm[134]" -type "matrix" "xform" 0.99999975183947443 0.99999935865925083
		 1.0000007596528901 1.6192837918788443 -0.065980761497285711 -0.069193958788689919 0 0.29135161638259888
		 0.83935868740081787 -0.1080755740404129 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000003064
		 1.0000000000000007 0.99999971686677092 no;
	setAttr ".xm[135]" -type "matrix" "xform" 0.99999919648242475 0.99999980018031576
		 1.0000006696508414 -1.5234294614326851 -0.047646275421306526 -0.12346384476397065 0 0.28514567017555237
		 -0.95045763254165649 -0.12612688541412354 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1.0000000000003064 1.0000000000000007 0.99999971686677092 no;
	setAttr ".xm[136]" -type "matrix" "xform" 0.999999999999996 0.99999999954659946 1.0000000000000087 0
		 0 4.7951859177830732e-08 0 2.0000070435344242e-06 -1.2906600943551894e-06 -1.0000000244758667e-05 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956 0.99999999999999978
		 0.99999999999999978 no;
	setAttr ".xm[137]" -type "matrix" "xform" 1.0000000264128237 0.99999993961493527
		 1.0000000513752823 -1.7339966411075405 -0.10392336601950297 -0.11966689221286764 0 -0.32797035574913025
		 -0.92150378227233887 0.085948221385478973 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1.000000000000004 1.0000000004534007 0.99999999999999134 no;
	setAttr ".xm[138]" -type "matrix" "xform" 0.99999932684881676 0.99999993039624147
		 1.0000002075395051 1.5721648953638931 -0.014209381590992316 -0.16513389630949094 0 -0.024140559136867523
		 1.0388948917388916 0.060721345245838165 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.000000000000004
		 1.0000000004534007 0.99999999999999134 no;
	setAttr ".xm[139]" -type "matrix" "xform" 0.99999999999963995 0.99999999999998612
		 1.0000002831332429 4.0447249649596248e-07 -9.0993049956012812e-07 -2.3239743462984088e-13 0 3.9999250560640576e-06
		 -4.0000226562142416e-06 8.8715654836590829e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1 1.0000000000000002 0.99999999999999978 no;
	setAttr ".xm[140]" -type "matrix" "xform" 1.0000000616488551 0.99999913676923635
		 0.99999982902509732 1.4949867137370538 -0.025854934309155978 0.066852375181372659 0 -0.22055414319038391
		 0.85359638929367065 -0.17318330705165863 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000003602
		 1.000000000000014 0.99999971686683731 no;
	setAttr ".xm[141]" -type "matrix" "xform" 0.99999957896254621 0.99999960894627959
		 1.0000005915453727 -1.4011223270310831 -0.037866847379739277 -0.25602311830875052 0 -0.84600949287414551
		 -2.2463269233703613 0.36365097761154175 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000003602
		 1.000000000000014 0.99999971686683731 no;
	setAttr ".xm[142]" -type "matrix" "xform" 0.99999993702013468 1.0000004725531189
		 1.0000006772805015 1.6146576037647276 0.020837267209819477 -0.055219947550730182 0 -2.9306347370147705
		 1.0530189275741577 -0.10623572766780853 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000002 1.0000000000000002 no;
	setAttr ".xm[143]" -type "matrix" "xform" 1.0000000000000002 1.0000000000000002 0.99999999999999867 1.2839421076547719
		 0.69645929885484559 0.35794391277517801 0 -1.9928325414657593 -1.3566571474075317
		 2.5813255310058487 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999933 1.0000000000000004 no;
	setAttr ".xm[144]" -type "matrix" "xform" 0.99999999999999989 1 1 0.061621083266618769
		 -0.033724831256182371 0.40571933881715622 0 -4.3778247833251811 0.00042712956201285124
		 -0.00013574546028394252 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999978 1.0000000000000013 no;
	setAttr ".xm[145]" -type "matrix" "xform" 0.99999999999999989 1.0000000000000002
		 1.0000000000000002 2.2204460492503128e-16 2.775557561562892e-17 0.174532924692474 0 -3.0859522819519114
		 -1.4851160820228415e-05 4.5825581779013191e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1.0000000000000002 1 1 no;
	setAttr ".xm[146]" -type "matrix" "xform" 1.0000000000000004 0.99999999999999989
		 1 2.7755575615628918e-16 2.7755575615628901e-17 5.5511151231257809e-17 0 6.0000064507903517e-06
		 -9.0000008796664588e-06 5.0000038385178414e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1.0000000000000002 0.99999999999999978 0.99999999999999978 no;
	setAttr ".xm[147]" -type "matrix" "xform" 1.0000002473634757 1.0000001462561823 1.0000001299962049 1.433271382978978
		 0.05327794299043638 -0.010849881123685352 0 -0.032630737870931625 1.2506107091903687
		 -0.23257267475128174 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 1.0000000000000002 1 no;
	setAttr ".xm[148]" -type "matrix" "xform" 0.99999948567083474 1.0000006879352716
		 0.99999935235522419 -1.6410510098109246 0.050044339266129959 -0.10985515464748244 0 -0.025225698947906494
		 -1.0055721998214722 0.16423569619655609 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 1.0000000000000002 1 no;
	setAttr ".xm[149]" -type "matrix" "xform" 1 1.0000000000000002 1 1.6653345369377346e-16
		 -5.5511151231257827e-17 5.5511151231257821e-17 0 7.0000018297378119e-06 -8.0000006335012586e-06
		 4.0000047931698646e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1 1 no;
	setAttr ".xm[150]" -type "matrix" "xform" 1.0000002498226344 1.0000010766838967 0.99999942525698393 -1.9693626931796
		 0.0046025893891954031 -0.16129221116004713 0 -0.97174865007400513 -1.4014673233032227
		 0.14115473628044128 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 0.99999999999999978
		 1 no;
	setAttr ".xm[151]" -type "matrix" "xform" 1.000000215175662 0.99999984363114769 1.0000002346371368 1.5992072730340776
		 -0.12513637271601732 -0.12650326412061794 0 0.6674225926399231 1.0775580406188965
		 0.12784288823604584 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 0.99999999999999978
		 1 no;
	setAttr ".xm[152]" -type "matrix" "xform" 0.99999985938807268 0.99999929097918361
		 1.0000013629716236 2.2279050115451198 -0.1544668307832979 -0.0114676620614826 0 -0.64728617668151855
		 0.96654099225997925 1.6289684772491455 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999978 1.0000000000000013 no;
	setAttr ".xm[153]" -type "matrix" "xform" 1.0000005297762 0.99999994925870572 1.0000000413519914 -1.2154490533279065
		 1.1486536606352629 -1.0154209574523962 0 -4.4936518669128418 -1.3015028238296509
		 -1.6121538877487183 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999978 1.0000000000000013 no;
	setAttr ".xm[154]" -type "matrix" "xform" 0.99999999999999978 0.99999999999999967
		 0.99999999999999989 0.057382000604555554 0.12785412347368241 -0.010579529318345288 0 -3.4445140361785747
		 0.38516682386398315 2.3793087005615163 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999933 1.0000000000000004 no;
	setAttr ".xm[155]" -type "matrix" "xform" 1.0000000000000002 1.0000000000000002 1 1.6653345369377356e-16
		 -6.1629758220391561e-33 0.40793579989913936 0 -5.8772053718566966 -0.043412361294045354
		 -0.24095164239406408 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000004 1.0000000000000002 no;
	setAttr ".xm[156]" -type "matrix" "xform" 0.99999999999999956 0.99999999999999956
		 1 1.6653345369377363e-16 -2.7755575615628938e-17 0.25992435299201333 0 -4.079932689666748
		 5.0402059201815064e-06 3.2106661814523818e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 0.99999999999999978 0.99999999999999978 1 no;
	setAttr ".xm[157]" -type "matrix" "xform" 1.0000000000000002 1.0000000000000002 1 5.5511151231257827e-17
		 -7.7037197775489451e-34 0.21845240790709736 0 -2.5950763225555562 3.9602185992748673e-05
		 -3.5606819821509816e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000004
		 1.0000000000000004 1 no;
	setAttr ".xm[158]" -type "matrix" "xform" 1.0000000000000175 1.0000000017025463 0.99999999999997302 -3.2739527144657741e-08
		 4.5213832677858711e-14 9.4761247765305471e-08 0 1.9999999523179213e-06 1.3886830885212476e-06
		 -7.0000006644477253e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999978 1 no;
	setAttr ".xm[159]" -type "matrix" "xform" 0.99999886469119492 0.9999998378343754
		 1.000000341169732 1.3606801440054768 -0.025005633275258753 0.12626211302124596 0 0.063992768526077271
		 0.85744428634643555 -0.10691262781620026 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999998246
		 0.99999999829745367 1.0000000000000271 no;
	setAttr ".xm[160]" -type "matrix" "xform" 0.99999984134809161 0.99999938823119439
		 1.0000002475590193 -1.7221446722841969 -0.016275971435477411 -0.025306486984995619 0 -0.010552272200584412
		 -0.81961327791213989 0.13341408967971802 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999998246
		 0.99999999829745367 1.0000000000000271 no;
	setAttr ".xm[161]" -type "matrix" "xform" 0.99999999999994282 0.99999999999996114
		 1.0000003189687943 3.812846171571045e-07 -9.2140178417650662e-07 -3.3134606169953766e-13 0 3.9999519998445976e-06
		 -8.0000317552730849e-06 8.8277698022665163e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1.0000000000000004 1.0000000000000004 1 no;
	setAttr ".xm[162]" -type "matrix" "xform" 0.9999999649437874 0.999999410916801 1.000000484611522 -1.6172377053289215
		 -0.047691660651812753 0.10048862733658517 0 -0.26480862498283386 -0.85484540462493896
		 0.19481898844242096 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000573
		 1.0000000000000389 0.99999968103130743 no;
	setAttr ".xm[163]" -type "matrix" "xform" 1.0000003586884676 0.99999977029710363
		 1.0000000578323605 1.5493189750389982 -0.021524521164642998 -0.02596213024395078 0 -0.069248147308826447
		 1.0913618803024292 -0.043780222535133362 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000573
		 1.0000000000000389 0.99999968103130743 no;
	setAttr ".xm[164]" -type "matrix" "xform" 0.99999999999999933 0.99999999999999922
		 0.99999999999999989 5.5511151231257876e-17 -0 -2.7755575615628938e-16 0 6.0000013633043636e-06
		 -6.0000007096050467e-06 -8.0000022997239739e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 0.99999999999999978 0.99999999999999978 1 no;
	setAttr ".xm[165]" -type "matrix" "xform" 1.0000000313653707 1.0000005797359872 1.0000005936606235 1.5983576467094776
		 0.043978191539288725 -0.0111183357486128 0 0.29781818389892578 1.2285317182540894
		 -0.24917475879192352 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000007
		 1.0000000000000009 1.0000000000000002 no;
	setAttr ".xm[166]" -type "matrix" "xform" 1.0000005583202496 0.99999973982171497
		 0.99999956766612896 -1.6653882974364476 0.052462901360085447 -0.36203537393717999 0 -0.50060009956359863
		 -1.8029539585113525 0.63873130083084106 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000007
		 1.0000000000000009 1.0000000000000002 no;
	setAttr ".xm[167]" -type "matrix" "xform" 1.0000002304809972 0.9999994561542257 0.99999972901895107 1.5055952899562846
		 -0.041522176277796828 0.10394815574482714 0 -2.7878012657165527 1.1705087423324585
		 0.049513500183820724 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000004 1.0000000000000002 no;
	setAttr ".xm[168]" -type "matrix" "xform" 1 1 1 -0.20276557828828717 -0.27590811459533865
		 0.14865123738628727 0 -1.1633833646774292 -1.3170545101165771 -0.51951736211776733 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978 0.99999999999999933
		 1.0000000000000004 no;
	setAttr ".xm[169]" -type "matrix" "xform" 0.99999999999999978 1 0.99999999999999867 -1.5707963267948968
		 -5.5511151231257852e-17 1.3877787807814459e-16 0 0.30493739247322083 -2.5539579391479492
		 0.31007054448127747 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999933 1.0000000000000004 no;
	setAttr ".xm[170]" -type "matrix" "xform" 0.99999999999999956 1.0000000000000002
		 0.99999999999999878 1.5707963267948961 5.5511151231257852e-17 2.7755575615628926e-17 0 -0.1662830263376236
		 2.3569519519805908 0.57057046890258789 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 0.99999999999999933 1.0000000000000004 no;
	setAttr ".xm[171]" -type "matrix" "xform" 1.0000009758984074 0.99999988309838617
		 0.99999978553530289 5.1845418693295822e-07 2.6451617454025072e-07 9.9154578111536578e-07 0 -0.00013793800727768257
		 -0.00010195004278301667 7.257988907838353e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1 1 0.99999999999999978 no;
	setAttr ".xm[172]" -type "matrix" "xform" 0.99999902410255859 1.0000001169016233
		 1.0000002200988787 3.1415920810153271 -1.9991095426139886e-07 -9.9154783748211776e-07 0 -0.90344977378845215
		 -0.045640774071216583 5.8869633674621582 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999902410254493
		 1.0000001169016275 1.0000002144647431 no;
	setAttr ".xm[173]" -type "matrix" "xform" 0.99999902410255859 1.000000116901623 1.0000002200988787 -5.725744656506266e-07
		 -1.9991095437242124e-07 -9.9154783742660661e-07 0 -0.5235443115234375 -2.2767400741577148
		 -3.3924446105957031 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999902410254493
		 1.0000001169016275 1.0000002144647431 no;
	setAttr ".xm[174]" -type "matrix" "xform" 0.99999902410255781 1.0000002200988791
		 1.0000001169016228 1.5707957542204305 -1.9991095426139888e-07 -9.9154783748211797e-07 0 -1.7487281560897827
		 6.5995578765869141 -1.4417183399200439 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999902410254493
		 1.0000001169016275 1.0000002144647431 no;
	setAttr ".xm[175]" -type "matrix" "xform" 0.99999902410255781 1.0000002200988793
		 1.0000001169016228 -1.5707968993693622 -1.9991095437242108e-07 -9.9154783742660639e-07 0 -1.401767373085022
		 -5.5079455375671387 1.5861266851425171 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999902410254493
		 1.0000001169016275 1.0000002144647431 no;
	setAttr ".xm[176]" -type "matrix" "xform" 1.0000000000000002 0.99999999999999978
		 1.0000000000000002 4.6825010808855376e-12 -0.037582720016428761 -0.0057004004254963235 0 -9.2568979263305522
		 1.0202637897194222e-05 -0.00010078256310919187 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1 1.0000000000000002 1.0000000000000007 no;
	setAttr ".xm[177]" -type "matrix" "xform" 1.0000000000000002 1 1.0000000000000002 3.4694469519536142e-17
		 1.8496489062602701e-16 -2.0816681711721682e-17 0 -18.513795852661133 2.0405275791723909e-05
		 -0.00020156512620417288 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000002
		 1.0000000000000007 no;
	setAttr ".xm[178]" -type "matrix" "xform" 1.0000001976043333 0.99999991209159322
		 0.99999976127140788 -1.6555180568217371 0.067735252298769949 0.026613771512242718 0 0.33336472511291504
		 -6.2225637435913086 0.11083412170410156 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 0.99999999999999978 no;
	setAttr ".xm[179]" -type "matrix" "xform" 1.0000001976043333 0.99999991209159345
		 0.99999976127140822 1.4860745967680582 0.067735252298769838 0.026613771512242961 0 -0.67768669128417969
		 6.1670198440551758 0.69556653499603271 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1 0.99999999999999978 no;
	setAttr ".xm[180]" -type "matrix" "xform" 1 0.99999999999999989 1 0.14675668491959673
		 -0.05455096215892502 3.0794566049833967 0 -2.3657262325286723 -0.11948779225349782
		 9.9690914154052734 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[181]" -type "matrix" "xform" 0.99999999999999967 0.99999999999999989
		 1 -1.1102230246251568e-16 -8.1532003370909958e-17 -0.087351016050521424 0 43.341262817382777
		 -2.5757174171303632e-14 1.0658141036401503e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1 1.0000000000000002 1 no;
	setAttr ".xm[182]" -type "matrix" "xform" 0.99999999999999989 1.0000000000000002
		 1.0000000000000002 -8.1377868058169335e-05 0.05377711914424417 0.04649739873768536 0 42.217948913574233
		 1.1102230246251565e-16 1.0658141036401503e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1.0000000000000004 1.0000000000000002 1 no;
	setAttr ".xm[183]" -type "matrix" "xform" 0.99999999999999967 1 0.99999999999999978 1.2177758801357188e-15
		 -1.1379786002407858e-15 -1.5707963267948968 0 7.0094366073608354 15.237594604492184
		 -0.53894561529159546 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 0.99999999999999978 0.99999999999999978 no;
	setAttr ".xm[184]" -type "matrix" "xform" 0.99999999999999989 0.99999999999999967
		 1 -8.1261009348669198e-05 0.0045057895521491333 0.046501405584295427 0 14.072649955749519
		 6.8833827526759706e-15 0.037728950381282544 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1.0000000000000004 1.0000000000000002 1 no;
	setAttr ".xm[185]" -type "matrix" "xform" 0.99999999999999989 0.99999999999999967
		 1 -8.1261009348669198e-05 0.0045057895521491333 0.046501405584295427 0 28.145299911499034
		 8.4376949871511897e-15 0.075457900762563312 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1.0000000000000004 1.0000000000000002 1 no;
	setAttr ".xm[186]" -type "matrix" "xform" 0.99999999999999956 1 0.99999999999999989 -3.604153589139624e-12
		 0.0045065222090264426 -0.022816700021501331 0 14.447087287902804 -3.5527136788005009e-15
		 -3.5527136788005009e-15 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000002
		 1 no;
	setAttr ".xm[187]" -type "matrix" "xform" 0.99999999999999956 1 0.99999999999999989 -3.604153589139624e-12
		 0.0045065222090264426 -0.022816700021501331 0 28.894174575805629 -1.2434497875801753e-14
		 -3.3750779948604759e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1.0000000000000002
		 1 no;
	setAttr ".xm[188]" -type "matrix" "xform" 1 1 1 0.14675668491959665 -0.054550962158925013
		 -0.062136048606397057 0 -2.3657112121582031 -0.11004376411438344 -9.969202995300293 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[189]" -type "matrix" "xform" 0.99999999999999967 0.99999999999999967
		 0.99999999999999989 -5.5511151231257864e-17 -0 -0.087351016050520799 0 -43.341308593749993
		 6.2172489379008766e-15 5.3290705182007514e-15 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1 1 1 no;
	setAttr ".xm[190]" -type "matrix" "xform" 1.0000000000000004 1.0000000000000011 1.0000000000000004 -8.1377868058141756e-05
		 0.053777119144244226 0.046497398737685401 0 -42.217914581298842 -3.5527136788005009e-15
		 5.3290705182007514e-15 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000004
		 1.0000000000000004 1.0000000000000002 no;
	setAttr ".xm[191]" -type "matrix" "xform" 0.99999999999999956 1.0000000000000002
		 0.99999999999999978 1.5785983631388942e-16 -1.110223024625157e-16 -1.5707963267948968 0 -7.0094366073608327
		 -15.237588882446284 0.53888744115829468 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999956
		 0.99999999999999889 0.99999999999999956 no;
	setAttr ".xm[192]" -type "matrix" "xform" 1.0000000000000004 1.0000000000000004 1.0000000000000004 -8.1261009348641429e-05
		 0.0045057895521491897 0.046501405584295455 0 -14.072638511657715 1.7763568394002505e-15
		 1.9539925233402755e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000004
		 1.0000000000000004 1.0000000000000002 no;
	setAttr ".xm[193]" -type "matrix" "xform" 1.0000000000000004 1.0000000000000004 1.0000000000000004 -8.1261009348641429e-05
		 0.0045057895521491897 0.046501405584295455 0 -28.145277023315437 5.0670109880135428e-06
		 -0.075448110699655402 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000004
		 1.0000000000000004 1.0000000000000002 no;
	setAttr ".xm[194]" -type "matrix" "xform" 0.99999999999999978 1 0.99999999999999978 -3.6040425792624552e-12
		 0.0045065222090265337 -0.022816700021500678 0 -14.447102546691895 8.8817841970012523e-16
		 3.5527136788005009e-15 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[195]" -type "matrix" "xform" 0.99999999999999978 1 0.99999999999999978 -3.6040425792624552e-12
		 0.0045065222090265337 -0.022816700021500678 0 -28.894205093383796 -2.2688980125806779e-06
		 -8.0748641266836785e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[196]" -type "matrix" "xform" 1 1 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0
		 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[197]" -type "matrix" "xform" 1 1 1 1.1950811745653398 -0.68783621143055851
		 0.93665733272538265 0 -47.768318176269531 -15.69880485534668 104.4664306640625 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[198]" -type "matrix" "xform" 1 1 1 3.8857805861880479e-16 -3.05311331771918e-16
		 -5.5511151231257889e-17 0 -7.1054273576010019e-15 0 7.1054273576010019e-15 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[199]" -type "matrix" "xform" 1 1 1 -1.8803756031765697 -0.59405406535441252
		 -2.3475899264856186 0 43.733570098876953 -61.669849395751953 58.408111572265625 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[200]" -type "matrix" "xform" 1 1 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0
		 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[201]" -type "matrix" "xform" 1 1 1 1.5715746675411473 -1.5392348934121389
		 -1.4229168665858911 0 14.087671279907227 0.99425750970840454 8.2376375198364258 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[202]" -type "matrix" "xform" 1 1 1 -1.5700179860486319 1.5392348934121389
		 1.4229168665858911 0 -14.087558746337891 0.98483455181121826 8.2382316589355469 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[203]" -type "matrix" "xform" 1 1 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0
		 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[204]" -type "matrix" "xform" 1 1 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0
		 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[205]" -type "matrix" "xform" 1 1 1 0 0 0 0 2.8421709430404007e-14
		 0 168 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[206]" -type "matrix" "xform" 1 1 1 0 0 0 0 0 0 -3 0 0 0 0 0 0 0
		 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr -s 207 ".m";
	setAttr -s 207 ".p";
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
	setAttr -s 2 ".st";
select -ne :renderGlobalsList1;
select -ne :defaultShaderList1;
	setAttr -s 6 ".s";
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
connectAttr "Helmet_skinCluster.og[0]" "HelmetShape.i";
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "HelmetShapeOrig.w" "Helmet_skinCluster.ip[0].ig";
connectAttr "HelmetShapeOrig.o" "Helmet_skinCluster.orggeom[0]";
connectAttr "head.wm" "Helmet_skinCluster.ma[0]";
connectAttr "head.liw" "Helmet_skinCluster.lw[0]";
connectAttr "head.obcc" "Helmet_skinCluster.ifcl[0]";
connectAttr "bindPose1.msg" "Helmet_skinCluster.bp";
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
connectAttr "clavicle_l.msg" "bindPose1.m[10]";
connectAttr "upperarm_l.msg" "bindPose1.m[11]";
connectAttr "lowerarm_l.msg" "bindPose1.m[12]";
connectAttr "lowerarm_twist_02_l.msg" "bindPose1.m[13]";
connectAttr "lowerarm_twist_01_l.msg" "bindPose1.m[14]";
connectAttr "hand_l.msg" "bindPose1.m[15]";
connectAttr "middle_metacarpal_l.msg" "bindPose1.m[16]";
connectAttr "middle_01_l.msg" "bindPose1.m[17]";
connectAttr "middle_02_l.msg" "bindPose1.m[18]";
connectAttr "middle_03_l.msg" "bindPose1.m[19]";
connectAttr "middle_03_half_l.msg" "bindPose1.m[20]";
connectAttr "middle_03_in_l.msg" "bindPose1.m[21]";
connectAttr "middle_02_dip_l.msg" "bindPose1.m[22]";
connectAttr "middle_02_half_l.msg" "bindPose1.m[23]";
connectAttr "middle_02_pip_l.msg" "bindPose1.m[24]";
connectAttr "middle_02_in_l.msg" "bindPose1.m[25]";
connectAttr "middle_01_half_l.msg" "bindPose1.m[26]";
connectAttr "middle_01_mcp_l.msg" "bindPose1.m[27]";
connectAttr "middle_01_palm_l.msg" "bindPose1.m[28]";
connectAttr "middle_metacarpal_slide_l.msg" "bindPose1.m[29]";
connectAttr "pinky_metacarpal_l.msg" "bindPose1.m[30]";
connectAttr "pinky_01_l.msg" "bindPose1.m[31]";
connectAttr "pinky_02_l.msg" "bindPose1.m[32]";
connectAttr "pinky_03_l.msg" "bindPose1.m[33]";
connectAttr "pinky_03_half_l.msg" "bindPose1.m[34]";
connectAttr "pinky_03_in_l.msg" "bindPose1.m[35]";
connectAttr "pinky_02_dip_l.msg" "bindPose1.m[36]";
connectAttr "pinky_02_half_l.msg" "bindPose1.m[37]";
connectAttr "pinky_02_in_l.msg" "bindPose1.m[38]";
connectAttr "pinky_02_pip_l.msg" "bindPose1.m[39]";
connectAttr "pinky_01_half_l.msg" "bindPose1.m[40]";
connectAttr "pinky_01_mcp_l.msg" "bindPose1.m[41]";
connectAttr "pinky_01_palm_l.msg" "bindPose1.m[42]";
connectAttr "pinky_metacarpal_slide_l.msg" "bindPose1.m[43]";
connectAttr "ring_metacarpal_l.msg" "bindPose1.m[44]";
connectAttr "ring_01_l.msg" "bindPose1.m[45]";
connectAttr "ring_02_l.msg" "bindPose1.m[46]";
connectAttr "ring_03_l.msg" "bindPose1.m[47]";
connectAttr "ring_03_half_l.msg" "bindPose1.m[48]";
connectAttr "ring_02_dip_l.msg" "bindPose1.m[49]";
connectAttr "ring_03_in_l.msg" "bindPose1.m[50]";
connectAttr "ring_02_half_l.msg" "bindPose1.m[51]";
connectAttr "ring_02_in_l.msg" "bindPose1.m[52]";
connectAttr "ring_02_pip_l.msg" "bindPose1.m[53]";
connectAttr "ring_01_half_l.msg" "bindPose1.m[54]";
connectAttr "ring_01_mcp_l.msg" "bindPose1.m[55]";
connectAttr "ring_01_palm_l.msg" "bindPose1.m[56]";
connectAttr "ring_metacarpal_slide_l.msg" "bindPose1.m[57]";
connectAttr "thumb_01_l.msg" "bindPose1.m[58]";
connectAttr "thumb_02_l.msg" "bindPose1.m[59]";
connectAttr "thumb_03_l.msg" "bindPose1.m[60]";
connectAttr "thumb_03_half_l.msg" "bindPose1.m[61]";
connectAttr "thumb_03_pip_l.msg" "bindPose1.m[62]";
connectAttr "thumb_03_in_l.msg" "bindPose1.m[63]";
connectAttr "thumb_02_half_l.msg" "bindPose1.m[64]";
connectAttr "thumb_02_in_l.msg" "bindPose1.m[65]";
connectAttr "thumb_02_mcp_l.msg" "bindPose1.m[66]";
connectAttr "thumb_01_side_out_l.msg" "bindPose1.m[67]";
connectAttr "thumb_01_side_inn_l.msg" "bindPose1.m[68]";
connectAttr "index_metacarpal_l.msg" "bindPose1.m[69]";
connectAttr "index_01_l.msg" "bindPose1.m[70]";
connectAttr "index_02_l.msg" "bindPose1.m[71]";
connectAttr "index_03_l.msg" "bindPose1.m[72]";
connectAttr "index_03_half_l.msg" "bindPose1.m[73]";
connectAttr "index_02_dip_l.msg" "bindPose1.m[74]";
connectAttr "index_03_in_l.msg" "bindPose1.m[75]";
connectAttr "index_02_half_l.msg" "bindPose1.m[76]";
connectAttr "index_02_in_l.msg" "bindPose1.m[77]";
connectAttr "index_02_pip_l.msg" "bindPose1.m[78]";
connectAttr "index_01_half_l.msg" "bindPose1.m[79]";
connectAttr "index_01_mcp_l.msg" "bindPose1.m[80]";
connectAttr "index_01_palm_l.msg" "bindPose1.m[81]";
connectAttr "index_metacarpal_slide_l.msg" "bindPose1.m[82]";
connectAttr "weapon_l.msg" "bindPose1.m[83]";
connectAttr "wrist_inner_l.msg" "bindPose1.m[84]";
connectAttr "wrist_outer_l.msg" "bindPose1.m[85]";
connectAttr "lowerarm_correctiveRoot_l.msg" "bindPose1.m[86]";
connectAttr "lowerarm_in_l.msg" "bindPose1.m[87]";
connectAttr "lowerarm_out_l.msg" "bindPose1.m[88]";
connectAttr "lowerarm_fwd_l.msg" "bindPose1.m[89]";
connectAttr "lowerarm_bck_l.msg" "bindPose1.m[90]";
connectAttr "upperarm_twist_01_l.msg" "bindPose1.m[91]";
connectAttr "upperarm_twist_02_l.msg" "bindPose1.m[92]";
connectAttr "upperarm_tricep_l.msg" "bindPose1.m[93]";
connectAttr "upperarm_bicep_l.msg" "bindPose1.m[94]";
connectAttr "clavicle_r.msg" "bindPose1.m[95]";
connectAttr "upperarm_r.msg" "bindPose1.m[96]";
connectAttr "lowerarm_r.msg" "bindPose1.m[97]";
connectAttr "lowerarm_twist_02_r.msg" "bindPose1.m[98]";
connectAttr "lowerarm_twist_01_r.msg" "bindPose1.m[99]";
connectAttr "hand_r.msg" "bindPose1.m[100]";
connectAttr "middle_metacarpal_r.msg" "bindPose1.m[101]";
connectAttr "middle_01_r.msg" "bindPose1.m[102]";
connectAttr "middle_02_r.msg" "bindPose1.m[103]";
connectAttr "middle_03_r.msg" "bindPose1.m[104]";
connectAttr "middle_03_half_r.msg" "bindPose1.m[105]";
connectAttr "middle_03_in_r.msg" "bindPose1.m[106]";
connectAttr "middle_02_dip_r.msg" "bindPose1.m[107]";
connectAttr "middle_02_half_r.msg" "bindPose1.m[108]";
connectAttr "middle_02_pip_r.msg" "bindPose1.m[109]";
connectAttr "middle_02_in_r.msg" "bindPose1.m[110]";
connectAttr "middle_01_half_r.msg" "bindPose1.m[111]";
connectAttr "middle_01_mcp_r.msg" "bindPose1.m[112]";
connectAttr "middle_01_palm_r.msg" "bindPose1.m[113]";
connectAttr "middle_metacarpal_slide_r.msg" "bindPose1.m[114]";
connectAttr "pinky_metacarpal_r.msg" "bindPose1.m[115]";
connectAttr "pinky_01_r.msg" "bindPose1.m[116]";
connectAttr "pinky_02_r.msg" "bindPose1.m[117]";
connectAttr "pinky_03_r.msg" "bindPose1.m[118]";
connectAttr "pinky_03_half_r.msg" "bindPose1.m[119]";
connectAttr "pinky_03_in_r.msg" "bindPose1.m[120]";
connectAttr "pinky_02_dip_r.msg" "bindPose1.m[121]";
connectAttr "pinky_02_half_r.msg" "bindPose1.m[122]";
connectAttr "pinky_02_in_r.msg" "bindPose1.m[123]";
connectAttr "pinky_02_pip_r.msg" "bindPose1.m[124]";
connectAttr "pinky_01_half_r.msg" "bindPose1.m[125]";
connectAttr "pinky_01_mcp_r.msg" "bindPose1.m[126]";
connectAttr "pinky_01_palm_r.msg" "bindPose1.m[127]";
connectAttr "pinky_metacarpal_slide_r.msg" "bindPose1.m[128]";
connectAttr "ring_metacarpal_r.msg" "bindPose1.m[129]";
connectAttr "ring_01_r.msg" "bindPose1.m[130]";
connectAttr "ring_02_r.msg" "bindPose1.m[131]";
connectAttr "ring_03_r.msg" "bindPose1.m[132]";
connectAttr "ring_03_half_r.msg" "bindPose1.m[133]";
connectAttr "ring_02_dip_r.msg" "bindPose1.m[134]";
connectAttr "ring_03_in_r.msg" "bindPose1.m[135]";
connectAttr "ring_02_half_r.msg" "bindPose1.m[136]";
connectAttr "ring_02_in_r.msg" "bindPose1.m[137]";
connectAttr "ring_02_pip_r.msg" "bindPose1.m[138]";
connectAttr "ring_01_half_r.msg" "bindPose1.m[139]";
connectAttr "ring_01_mcp_r.msg" "bindPose1.m[140]";
connectAttr "ring_01_palm_r.msg" "bindPose1.m[141]";
connectAttr "ring_metacarpal_slide_r.msg" "bindPose1.m[142]";
connectAttr "thumb_01_r.msg" "bindPose1.m[143]";
connectAttr "thumb_02_r.msg" "bindPose1.m[144]";
connectAttr "thumb_03_r.msg" "bindPose1.m[145]";
connectAttr "thumb_03_half_r.msg" "bindPose1.m[146]";
connectAttr "thumb_03_pip_r.msg" "bindPose1.m[147]";
connectAttr "thumb_03_in_r.msg" "bindPose1.m[148]";
connectAttr "thumb_02_half_r.msg" "bindPose1.m[149]";
connectAttr "thumb_02_in_r.msg" "bindPose1.m[150]";
connectAttr "thumb_02_mcp_r.msg" "bindPose1.m[151]";
connectAttr "thumb_01_side_out_r.msg" "bindPose1.m[152]";
connectAttr "thumb_01_side_inn_r.msg" "bindPose1.m[153]";
connectAttr "index_metacarpal_r.msg" "bindPose1.m[154]";
connectAttr "index_01_r.msg" "bindPose1.m[155]";
connectAttr "index_02_r.msg" "bindPose1.m[156]";
connectAttr "index_03_r.msg" "bindPose1.m[157]";
connectAttr "index_03_half_r.msg" "bindPose1.m[158]";
connectAttr "index_02_dip_r.msg" "bindPose1.m[159]";
connectAttr "index_03_in_r.msg" "bindPose1.m[160]";
connectAttr "index_02_half_r.msg" "bindPose1.m[161]";
connectAttr "index_02_in_r.msg" "bindPose1.m[162]";
connectAttr "index_02_pip_r.msg" "bindPose1.m[163]";
connectAttr "index_01_half_r.msg" "bindPose1.m[164]";
connectAttr "index_01_mcp_r.msg" "bindPose1.m[165]";
connectAttr "index_01_palm_r.msg" "bindPose1.m[166]";
connectAttr "index_metacarpal_slide_r.msg" "bindPose1.m[167]";
connectAttr "weapon_r.msg" "bindPose1.m[168]";
connectAttr "wrist_inner_r.msg" "bindPose1.m[169]";
connectAttr "wrist_outer_r.msg" "bindPose1.m[170]";
connectAttr "lowerarm_correctiveRoot_r.msg" "bindPose1.m[171]";
connectAttr "lowerarm_in_r.msg" "bindPose1.m[172]";
connectAttr "lowerarm_out_r.msg" "bindPose1.m[173]";
connectAttr "lowerarm_fwd_r.msg" "bindPose1.m[174]";
connectAttr "lowerarm_bck_r.msg" "bindPose1.m[175]";
connectAttr "upperarm_twist_01_r.msg" "bindPose1.m[176]";
connectAttr "upperarm_twist_02_r.msg" "bindPose1.m[177]";
connectAttr "upperarm_tricep_r.msg" "bindPose1.m[178]";
connectAttr "upperarm_bicep_r.msg" "bindPose1.m[179]";
connectAttr "thigh_r.msg" "bindPose1.m[180]";
connectAttr "calf_r.msg" "bindPose1.m[181]";
connectAttr "foot_r.msg" "bindPose1.m[182]";
connectAttr "ball_r.msg" "bindPose1.m[183]";
connectAttr "calf_twist_02_r.msg" "bindPose1.m[184]";
connectAttr "calf_twist_01_r.msg" "bindPose1.m[185]";
connectAttr "thigh_twist_01_r.msg" "bindPose1.m[186]";
connectAttr "thigh_twist_02_r.msg" "bindPose1.m[187]";
connectAttr "thigh_l.msg" "bindPose1.m[188]";
connectAttr "calf_l.msg" "bindPose1.m[189]";
connectAttr "foot_l.msg" "bindPose1.m[190]";
connectAttr "ball_l.msg" "bindPose1.m[191]";
connectAttr "calf_twist_02_l.msg" "bindPose1.m[192]";
connectAttr "calf_twist_01_l.msg" "bindPose1.m[193]";
connectAttr "thigh_twist_01_l.msg" "bindPose1.m[194]";
connectAttr "thigh_twist_02_l.msg" "bindPose1.m[195]";
connectAttr "ik_hand_root.msg" "bindPose1.m[196]";
connectAttr "ik_hand_gun.msg" "bindPose1.m[197]";
connectAttr "ik_hand_r.msg" "bindPose1.m[198]";
connectAttr "ik_hand_l.msg" "bindPose1.m[199]";
connectAttr "ik_foot_root.msg" "bindPose1.m[200]";
connectAttr "ik_foot_l.msg" "bindPose1.m[201]";
connectAttr "ik_foot_r.msg" "bindPose1.m[202]";
connectAttr "interaction.msg" "bindPose1.m[203]";
connectAttr "center_of_mass.msg" "bindPose1.m[204]";
connectAttr "camera_root.msg" "bindPose1.m[205]";
connectAttr "camera_bone.msg" "bindPose1.m[206]";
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
connectAttr "bindPose1.m[6]" "bindPose1.p[10]";
connectAttr "bindPose1.m[10]" "bindPose1.p[11]";
connectAttr "bindPose1.m[11]" "bindPose1.p[12]";
connectAttr "bindPose1.m[12]" "bindPose1.p[13]";
connectAttr "bindPose1.m[12]" "bindPose1.p[14]";
connectAttr "bindPose1.m[12]" "bindPose1.p[15]";
connectAttr "bindPose1.m[15]" "bindPose1.p[16]";
connectAttr "bindPose1.m[16]" "bindPose1.p[17]";
connectAttr "bindPose1.m[17]" "bindPose1.p[18]";
connectAttr "bindPose1.m[18]" "bindPose1.p[19]";
connectAttr "bindPose1.m[19]" "bindPose1.p[20]";
connectAttr "bindPose1.m[20]" "bindPose1.p[21]";
connectAttr "bindPose1.m[20]" "bindPose1.p[22]";
connectAttr "bindPose1.m[18]" "bindPose1.p[23]";
connectAttr "bindPose1.m[23]" "bindPose1.p[24]";
connectAttr "bindPose1.m[23]" "bindPose1.p[25]";
connectAttr "bindPose1.m[17]" "bindPose1.p[26]";
connectAttr "bindPose1.m[26]" "bindPose1.p[27]";
connectAttr "bindPose1.m[26]" "bindPose1.p[28]";
connectAttr "bindPose1.m[16]" "bindPose1.p[29]";
connectAttr "bindPose1.m[15]" "bindPose1.p[30]";
connectAttr "bindPose1.m[30]" "bindPose1.p[31]";
connectAttr "bindPose1.m[31]" "bindPose1.p[32]";
connectAttr "bindPose1.m[32]" "bindPose1.p[33]";
connectAttr "bindPose1.m[33]" "bindPose1.p[34]";
connectAttr "bindPose1.m[34]" "bindPose1.p[35]";
connectAttr "bindPose1.m[34]" "bindPose1.p[36]";
connectAttr "bindPose1.m[32]" "bindPose1.p[37]";
connectAttr "bindPose1.m[37]" "bindPose1.p[38]";
connectAttr "bindPose1.m[37]" "bindPose1.p[39]";
connectAttr "bindPose1.m[31]" "bindPose1.p[40]";
connectAttr "bindPose1.m[40]" "bindPose1.p[41]";
connectAttr "bindPose1.m[40]" "bindPose1.p[42]";
connectAttr "bindPose1.m[30]" "bindPose1.p[43]";
connectAttr "bindPose1.m[15]" "bindPose1.p[44]";
connectAttr "bindPose1.m[44]" "bindPose1.p[45]";
connectAttr "bindPose1.m[45]" "bindPose1.p[46]";
connectAttr "bindPose1.m[46]" "bindPose1.p[47]";
connectAttr "bindPose1.m[47]" "bindPose1.p[48]";
connectAttr "bindPose1.m[48]" "bindPose1.p[49]";
connectAttr "bindPose1.m[48]" "bindPose1.p[50]";
connectAttr "bindPose1.m[46]" "bindPose1.p[51]";
connectAttr "bindPose1.m[51]" "bindPose1.p[52]";
connectAttr "bindPose1.m[51]" "bindPose1.p[53]";
connectAttr "bindPose1.m[45]" "bindPose1.p[54]";
connectAttr "bindPose1.m[54]" "bindPose1.p[55]";
connectAttr "bindPose1.m[54]" "bindPose1.p[56]";
connectAttr "bindPose1.m[44]" "bindPose1.p[57]";
connectAttr "bindPose1.m[15]" "bindPose1.p[58]";
connectAttr "bindPose1.m[58]" "bindPose1.p[59]";
connectAttr "bindPose1.m[59]" "bindPose1.p[60]";
connectAttr "bindPose1.m[60]" "bindPose1.p[61]";
connectAttr "bindPose1.m[61]" "bindPose1.p[62]";
connectAttr "bindPose1.m[61]" "bindPose1.p[63]";
connectAttr "bindPose1.m[59]" "bindPose1.p[64]";
connectAttr "bindPose1.m[64]" "bindPose1.p[65]";
connectAttr "bindPose1.m[64]" "bindPose1.p[66]";
connectAttr "bindPose1.m[58]" "bindPose1.p[67]";
connectAttr "bindPose1.m[58]" "bindPose1.p[68]";
connectAttr "bindPose1.m[15]" "bindPose1.p[69]";
connectAttr "bindPose1.m[69]" "bindPose1.p[70]";
connectAttr "bindPose1.m[70]" "bindPose1.p[71]";
connectAttr "bindPose1.m[71]" "bindPose1.p[72]";
connectAttr "bindPose1.m[72]" "bindPose1.p[73]";
connectAttr "bindPose1.m[73]" "bindPose1.p[74]";
connectAttr "bindPose1.m[73]" "bindPose1.p[75]";
connectAttr "bindPose1.m[71]" "bindPose1.p[76]";
connectAttr "bindPose1.m[76]" "bindPose1.p[77]";
connectAttr "bindPose1.m[76]" "bindPose1.p[78]";
connectAttr "bindPose1.m[70]" "bindPose1.p[79]";
connectAttr "bindPose1.m[79]" "bindPose1.p[80]";
connectAttr "bindPose1.m[79]" "bindPose1.p[81]";
connectAttr "bindPose1.m[69]" "bindPose1.p[82]";
connectAttr "bindPose1.m[15]" "bindPose1.p[83]";
connectAttr "bindPose1.m[15]" "bindPose1.p[84]";
connectAttr "bindPose1.m[15]" "bindPose1.p[85]";
connectAttr "bindPose1.m[12]" "bindPose1.p[86]";
connectAttr "bindPose1.m[86]" "bindPose1.p[87]";
connectAttr "bindPose1.m[86]" "bindPose1.p[88]";
connectAttr "bindPose1.m[86]" "bindPose1.p[89]";
connectAttr "bindPose1.m[86]" "bindPose1.p[90]";
connectAttr "bindPose1.m[11]" "bindPose1.p[91]";
connectAttr "bindPose1.m[11]" "bindPose1.p[92]";
connectAttr "bindPose1.m[92]" "bindPose1.p[93]";
connectAttr "bindPose1.m[92]" "bindPose1.p[94]";
connectAttr "bindPose1.m[6]" "bindPose1.p[95]";
connectAttr "bindPose1.m[95]" "bindPose1.p[96]";
connectAttr "bindPose1.m[96]" "bindPose1.p[97]";
connectAttr "bindPose1.m[97]" "bindPose1.p[98]";
connectAttr "bindPose1.m[97]" "bindPose1.p[99]";
connectAttr "bindPose1.m[97]" "bindPose1.p[100]";
connectAttr "bindPose1.m[100]" "bindPose1.p[101]";
connectAttr "bindPose1.m[101]" "bindPose1.p[102]";
connectAttr "bindPose1.m[102]" "bindPose1.p[103]";
connectAttr "bindPose1.m[103]" "bindPose1.p[104]";
connectAttr "bindPose1.m[104]" "bindPose1.p[105]";
connectAttr "bindPose1.m[105]" "bindPose1.p[106]";
connectAttr "bindPose1.m[105]" "bindPose1.p[107]";
connectAttr "bindPose1.m[103]" "bindPose1.p[108]";
connectAttr "bindPose1.m[108]" "bindPose1.p[109]";
connectAttr "bindPose1.m[108]" "bindPose1.p[110]";
connectAttr "bindPose1.m[102]" "bindPose1.p[111]";
connectAttr "bindPose1.m[111]" "bindPose1.p[112]";
connectAttr "bindPose1.m[111]" "bindPose1.p[113]";
connectAttr "bindPose1.m[101]" "bindPose1.p[114]";
connectAttr "bindPose1.m[100]" "bindPose1.p[115]";
connectAttr "bindPose1.m[115]" "bindPose1.p[116]";
connectAttr "bindPose1.m[116]" "bindPose1.p[117]";
connectAttr "bindPose1.m[117]" "bindPose1.p[118]";
connectAttr "bindPose1.m[118]" "bindPose1.p[119]";
connectAttr "bindPose1.m[119]" "bindPose1.p[120]";
connectAttr "bindPose1.m[119]" "bindPose1.p[121]";
connectAttr "bindPose1.m[117]" "bindPose1.p[122]";
connectAttr "bindPose1.m[122]" "bindPose1.p[123]";
connectAttr "bindPose1.m[122]" "bindPose1.p[124]";
connectAttr "bindPose1.m[116]" "bindPose1.p[125]";
connectAttr "bindPose1.m[125]" "bindPose1.p[126]";
connectAttr "bindPose1.m[125]" "bindPose1.p[127]";
connectAttr "bindPose1.m[115]" "bindPose1.p[128]";
connectAttr "bindPose1.m[100]" "bindPose1.p[129]";
connectAttr "bindPose1.m[129]" "bindPose1.p[130]";
connectAttr "bindPose1.m[130]" "bindPose1.p[131]";
connectAttr "bindPose1.m[131]" "bindPose1.p[132]";
connectAttr "bindPose1.m[132]" "bindPose1.p[133]";
connectAttr "bindPose1.m[133]" "bindPose1.p[134]";
connectAttr "bindPose1.m[133]" "bindPose1.p[135]";
connectAttr "bindPose1.m[131]" "bindPose1.p[136]";
connectAttr "bindPose1.m[136]" "bindPose1.p[137]";
connectAttr "bindPose1.m[136]" "bindPose1.p[138]";
connectAttr "bindPose1.m[130]" "bindPose1.p[139]";
connectAttr "bindPose1.m[139]" "bindPose1.p[140]";
connectAttr "bindPose1.m[139]" "bindPose1.p[141]";
connectAttr "bindPose1.m[129]" "bindPose1.p[142]";
connectAttr "bindPose1.m[100]" "bindPose1.p[143]";
connectAttr "bindPose1.m[143]" "bindPose1.p[144]";
connectAttr "bindPose1.m[144]" "bindPose1.p[145]";
connectAttr "bindPose1.m[145]" "bindPose1.p[146]";
connectAttr "bindPose1.m[146]" "bindPose1.p[147]";
connectAttr "bindPose1.m[146]" "bindPose1.p[148]";
connectAttr "bindPose1.m[144]" "bindPose1.p[149]";
connectAttr "bindPose1.m[149]" "bindPose1.p[150]";
connectAttr "bindPose1.m[149]" "bindPose1.p[151]";
connectAttr "bindPose1.m[143]" "bindPose1.p[152]";
connectAttr "bindPose1.m[143]" "bindPose1.p[153]";
connectAttr "bindPose1.m[100]" "bindPose1.p[154]";
connectAttr "bindPose1.m[154]" "bindPose1.p[155]";
connectAttr "bindPose1.m[155]" "bindPose1.p[156]";
connectAttr "bindPose1.m[156]" "bindPose1.p[157]";
connectAttr "bindPose1.m[157]" "bindPose1.p[158]";
connectAttr "bindPose1.m[158]" "bindPose1.p[159]";
connectAttr "bindPose1.m[158]" "bindPose1.p[160]";
connectAttr "bindPose1.m[156]" "bindPose1.p[161]";
connectAttr "bindPose1.m[161]" "bindPose1.p[162]";
connectAttr "bindPose1.m[161]" "bindPose1.p[163]";
connectAttr "bindPose1.m[155]" "bindPose1.p[164]";
connectAttr "bindPose1.m[164]" "bindPose1.p[165]";
connectAttr "bindPose1.m[164]" "bindPose1.p[166]";
connectAttr "bindPose1.m[154]" "bindPose1.p[167]";
connectAttr "bindPose1.m[100]" "bindPose1.p[168]";
connectAttr "bindPose1.m[100]" "bindPose1.p[169]";
connectAttr "bindPose1.m[100]" "bindPose1.p[170]";
connectAttr "bindPose1.m[97]" "bindPose1.p[171]";
connectAttr "bindPose1.m[171]" "bindPose1.p[172]";
connectAttr "bindPose1.m[171]" "bindPose1.p[173]";
connectAttr "bindPose1.m[171]" "bindPose1.p[174]";
connectAttr "bindPose1.m[171]" "bindPose1.p[175]";
connectAttr "bindPose1.m[96]" "bindPose1.p[176]";
connectAttr "bindPose1.m[96]" "bindPose1.p[177]";
connectAttr "bindPose1.m[177]" "bindPose1.p[178]";
connectAttr "bindPose1.m[177]" "bindPose1.p[179]";
connectAttr "bindPose1.m[1]" "bindPose1.p[180]";
connectAttr "bindPose1.m[180]" "bindPose1.p[181]";
connectAttr "bindPose1.m[181]" "bindPose1.p[182]";
connectAttr "bindPose1.m[182]" "bindPose1.p[183]";
connectAttr "bindPose1.m[181]" "bindPose1.p[184]";
connectAttr "bindPose1.m[181]" "bindPose1.p[185]";
connectAttr "bindPose1.m[180]" "bindPose1.p[186]";
connectAttr "bindPose1.m[180]" "bindPose1.p[187]";
connectAttr "bindPose1.m[1]" "bindPose1.p[188]";
connectAttr "bindPose1.m[188]" "bindPose1.p[189]";
connectAttr "bindPose1.m[189]" "bindPose1.p[190]";
connectAttr "bindPose1.m[190]" "bindPose1.p[191]";
connectAttr "bindPose1.m[189]" "bindPose1.p[192]";
connectAttr "bindPose1.m[189]" "bindPose1.p[193]";
connectAttr "bindPose1.m[188]" "bindPose1.p[194]";
connectAttr "bindPose1.m[188]" "bindPose1.p[195]";
connectAttr "bindPose1.m[0]" "bindPose1.p[196]";
connectAttr "bindPose1.m[196]" "bindPose1.p[197]";
connectAttr "bindPose1.m[197]" "bindPose1.p[198]";
connectAttr "bindPose1.m[197]" "bindPose1.p[199]";
connectAttr "bindPose1.m[0]" "bindPose1.p[200]";
connectAttr "bindPose1.m[200]" "bindPose1.p[201]";
connectAttr "bindPose1.m[200]" "bindPose1.p[202]";
connectAttr "bindPose1.m[0]" "bindPose1.p[203]";
connectAttr "bindPose1.m[0]" "bindPose1.p[204]";
connectAttr "bindPose1.m[0]" "bindPose1.p[205]";
connectAttr "bindPose1.m[205]" "bindPose1.p[206]";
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
connectAttr "clavicle_l.bps" "bindPose1.wm[10]";
connectAttr "upperarm_l.bps" "bindPose1.wm[11]";
connectAttr "lowerarm_l.bps" "bindPose1.wm[12]";
connectAttr "lowerarm_twist_02_l.bps" "bindPose1.wm[13]";
connectAttr "lowerarm_twist_01_l.bps" "bindPose1.wm[14]";
connectAttr "hand_l.bps" "bindPose1.wm[15]";
connectAttr "middle_metacarpal_l.bps" "bindPose1.wm[16]";
connectAttr "middle_01_l.bps" "bindPose1.wm[17]";
connectAttr "middle_02_l.bps" "bindPose1.wm[18]";
connectAttr "middle_03_l.bps" "bindPose1.wm[19]";
connectAttr "middle_03_half_l.bps" "bindPose1.wm[20]";
connectAttr "middle_03_in_l.bps" "bindPose1.wm[21]";
connectAttr "middle_02_dip_l.bps" "bindPose1.wm[22]";
connectAttr "middle_02_half_l.bps" "bindPose1.wm[23]";
connectAttr "middle_02_pip_l.bps" "bindPose1.wm[24]";
connectAttr "middle_02_in_l.bps" "bindPose1.wm[25]";
connectAttr "middle_01_half_l.bps" "bindPose1.wm[26]";
connectAttr "middle_01_mcp_l.bps" "bindPose1.wm[27]";
connectAttr "middle_01_palm_l.bps" "bindPose1.wm[28]";
connectAttr "middle_metacarpal_slide_l.bps" "bindPose1.wm[29]";
connectAttr "pinky_metacarpal_l.bps" "bindPose1.wm[30]";
connectAttr "pinky_01_l.bps" "bindPose1.wm[31]";
connectAttr "pinky_02_l.bps" "bindPose1.wm[32]";
connectAttr "pinky_03_l.bps" "bindPose1.wm[33]";
connectAttr "pinky_03_half_l.bps" "bindPose1.wm[34]";
connectAttr "pinky_03_in_l.bps" "bindPose1.wm[35]";
connectAttr "pinky_02_dip_l.bps" "bindPose1.wm[36]";
connectAttr "pinky_02_half_l.bps" "bindPose1.wm[37]";
connectAttr "pinky_02_in_l.bps" "bindPose1.wm[38]";
connectAttr "pinky_02_pip_l.bps" "bindPose1.wm[39]";
connectAttr "pinky_01_half_l.bps" "bindPose1.wm[40]";
connectAttr "pinky_01_mcp_l.bps" "bindPose1.wm[41]";
connectAttr "pinky_01_palm_l.bps" "bindPose1.wm[42]";
connectAttr "pinky_metacarpal_slide_l.bps" "bindPose1.wm[43]";
connectAttr "ring_metacarpal_l.bps" "bindPose1.wm[44]";
connectAttr "ring_01_l.bps" "bindPose1.wm[45]";
connectAttr "ring_02_l.bps" "bindPose1.wm[46]";
connectAttr "ring_03_l.bps" "bindPose1.wm[47]";
connectAttr "ring_03_half_l.bps" "bindPose1.wm[48]";
connectAttr "ring_02_dip_l.bps" "bindPose1.wm[49]";
connectAttr "ring_03_in_l.bps" "bindPose1.wm[50]";
connectAttr "ring_02_half_l.bps" "bindPose1.wm[51]";
connectAttr "ring_02_in_l.bps" "bindPose1.wm[52]";
connectAttr "ring_02_pip_l.bps" "bindPose1.wm[53]";
connectAttr "ring_01_half_l.bps" "bindPose1.wm[54]";
connectAttr "ring_01_mcp_l.bps" "bindPose1.wm[55]";
connectAttr "ring_01_palm_l.bps" "bindPose1.wm[56]";
connectAttr "ring_metacarpal_slide_l.bps" "bindPose1.wm[57]";
connectAttr "thumb_01_l.bps" "bindPose1.wm[58]";
connectAttr "thumb_02_l.bps" "bindPose1.wm[59]";
connectAttr "thumb_03_l.bps" "bindPose1.wm[60]";
connectAttr "thumb_03_half_l.bps" "bindPose1.wm[61]";
connectAttr "thumb_03_pip_l.bps" "bindPose1.wm[62]";
connectAttr "thumb_03_in_l.bps" "bindPose1.wm[63]";
connectAttr "thumb_02_half_l.bps" "bindPose1.wm[64]";
connectAttr "thumb_02_in_l.bps" "bindPose1.wm[65]";
connectAttr "thumb_02_mcp_l.bps" "bindPose1.wm[66]";
connectAttr "thumb_01_side_out_l.bps" "bindPose1.wm[67]";
connectAttr "thumb_01_side_inn_l.bps" "bindPose1.wm[68]";
connectAttr "index_metacarpal_l.bps" "bindPose1.wm[69]";
connectAttr "index_01_l.bps" "bindPose1.wm[70]";
connectAttr "index_02_l.bps" "bindPose1.wm[71]";
connectAttr "index_03_l.bps" "bindPose1.wm[72]";
connectAttr "index_03_half_l.bps" "bindPose1.wm[73]";
connectAttr "index_02_dip_l.bps" "bindPose1.wm[74]";
connectAttr "index_03_in_l.bps" "bindPose1.wm[75]";
connectAttr "index_02_half_l.bps" "bindPose1.wm[76]";
connectAttr "index_02_in_l.bps" "bindPose1.wm[77]";
connectAttr "index_02_pip_l.bps" "bindPose1.wm[78]";
connectAttr "index_01_half_l.bps" "bindPose1.wm[79]";
connectAttr "index_01_mcp_l.bps" "bindPose1.wm[80]";
connectAttr "index_01_palm_l.bps" "bindPose1.wm[81]";
connectAttr "index_metacarpal_slide_l.bps" "bindPose1.wm[82]";
connectAttr "weapon_l.bps" "bindPose1.wm[83]";
connectAttr "wrist_inner_l.bps" "bindPose1.wm[84]";
connectAttr "wrist_outer_l.bps" "bindPose1.wm[85]";
connectAttr "lowerarm_correctiveRoot_l.bps" "bindPose1.wm[86]";
connectAttr "lowerarm_in_l.bps" "bindPose1.wm[87]";
connectAttr "lowerarm_out_l.bps" "bindPose1.wm[88]";
connectAttr "lowerarm_fwd_l.bps" "bindPose1.wm[89]";
connectAttr "lowerarm_bck_l.bps" "bindPose1.wm[90]";
connectAttr "upperarm_twist_01_l.bps" "bindPose1.wm[91]";
connectAttr "upperarm_twist_02_l.bps" "bindPose1.wm[92]";
connectAttr "upperarm_tricep_l.bps" "bindPose1.wm[93]";
connectAttr "upperarm_bicep_l.bps" "bindPose1.wm[94]";
connectAttr "clavicle_r.bps" "bindPose1.wm[95]";
connectAttr "upperarm_r.bps" "bindPose1.wm[96]";
connectAttr "lowerarm_r.bps" "bindPose1.wm[97]";
connectAttr "lowerarm_twist_02_r.bps" "bindPose1.wm[98]";
connectAttr "lowerarm_twist_01_r.bps" "bindPose1.wm[99]";
connectAttr "hand_r.bps" "bindPose1.wm[100]";
connectAttr "middle_metacarpal_r.bps" "bindPose1.wm[101]";
connectAttr "middle_01_r.bps" "bindPose1.wm[102]";
connectAttr "middle_02_r.bps" "bindPose1.wm[103]";
connectAttr "middle_03_r.bps" "bindPose1.wm[104]";
connectAttr "middle_03_half_r.bps" "bindPose1.wm[105]";
connectAttr "middle_03_in_r.bps" "bindPose1.wm[106]";
connectAttr "middle_02_dip_r.bps" "bindPose1.wm[107]";
connectAttr "middle_02_half_r.bps" "bindPose1.wm[108]";
connectAttr "middle_02_pip_r.bps" "bindPose1.wm[109]";
connectAttr "middle_02_in_r.bps" "bindPose1.wm[110]";
connectAttr "middle_01_half_r.bps" "bindPose1.wm[111]";
connectAttr "middle_01_mcp_r.bps" "bindPose1.wm[112]";
connectAttr "middle_01_palm_r.bps" "bindPose1.wm[113]";
connectAttr "middle_metacarpal_slide_r.bps" "bindPose1.wm[114]";
connectAttr "pinky_metacarpal_r.bps" "bindPose1.wm[115]";
connectAttr "pinky_01_r.bps" "bindPose1.wm[116]";
connectAttr "pinky_02_r.bps" "bindPose1.wm[117]";
connectAttr "pinky_03_r.bps" "bindPose1.wm[118]";
connectAttr "pinky_03_half_r.bps" "bindPose1.wm[119]";
connectAttr "pinky_03_in_r.bps" "bindPose1.wm[120]";
connectAttr "pinky_02_dip_r.bps" "bindPose1.wm[121]";
connectAttr "pinky_02_half_r.bps" "bindPose1.wm[122]";
connectAttr "pinky_02_in_r.bps" "bindPose1.wm[123]";
connectAttr "pinky_02_pip_r.bps" "bindPose1.wm[124]";
connectAttr "pinky_01_half_r.bps" "bindPose1.wm[125]";
connectAttr "pinky_01_mcp_r.bps" "bindPose1.wm[126]";
connectAttr "pinky_01_palm_r.bps" "bindPose1.wm[127]";
connectAttr "pinky_metacarpal_slide_r.bps" "bindPose1.wm[128]";
connectAttr "ring_metacarpal_r.bps" "bindPose1.wm[129]";
connectAttr "ring_01_r.bps" "bindPose1.wm[130]";
connectAttr "ring_02_r.bps" "bindPose1.wm[131]";
connectAttr "ring_03_r.bps" "bindPose1.wm[132]";
connectAttr "ring_03_half_r.bps" "bindPose1.wm[133]";
connectAttr "ring_02_dip_r.bps" "bindPose1.wm[134]";
connectAttr "ring_03_in_r.bps" "bindPose1.wm[135]";
connectAttr "ring_02_half_r.bps" "bindPose1.wm[136]";
connectAttr "ring_02_in_r.bps" "bindPose1.wm[137]";
connectAttr "ring_02_pip_r.bps" "bindPose1.wm[138]";
connectAttr "ring_01_half_r.bps" "bindPose1.wm[139]";
connectAttr "ring_01_mcp_r.bps" "bindPose1.wm[140]";
connectAttr "ring_01_palm_r.bps" "bindPose1.wm[141]";
connectAttr "ring_metacarpal_slide_r.bps" "bindPose1.wm[142]";
connectAttr "thumb_01_r.bps" "bindPose1.wm[143]";
connectAttr "thumb_02_r.bps" "bindPose1.wm[144]";
connectAttr "thumb_03_r.bps" "bindPose1.wm[145]";
connectAttr "thumb_03_half_r.bps" "bindPose1.wm[146]";
connectAttr "thumb_03_pip_r.bps" "bindPose1.wm[147]";
connectAttr "thumb_03_in_r.bps" "bindPose1.wm[148]";
connectAttr "thumb_02_half_r.bps" "bindPose1.wm[149]";
connectAttr "thumb_02_in_r.bps" "bindPose1.wm[150]";
connectAttr "thumb_02_mcp_r.bps" "bindPose1.wm[151]";
connectAttr "thumb_01_side_out_r.bps" "bindPose1.wm[152]";
connectAttr "thumb_01_side_inn_r.bps" "bindPose1.wm[153]";
connectAttr "index_metacarpal_r.bps" "bindPose1.wm[154]";
connectAttr "index_01_r.bps" "bindPose1.wm[155]";
connectAttr "index_02_r.bps" "bindPose1.wm[156]";
connectAttr "index_03_r.bps" "bindPose1.wm[157]";
connectAttr "index_03_half_r.bps" "bindPose1.wm[158]";
connectAttr "index_02_dip_r.bps" "bindPose1.wm[159]";
connectAttr "index_03_in_r.bps" "bindPose1.wm[160]";
connectAttr "index_02_half_r.bps" "bindPose1.wm[161]";
connectAttr "index_02_in_r.bps" "bindPose1.wm[162]";
connectAttr "index_02_pip_r.bps" "bindPose1.wm[163]";
connectAttr "index_01_half_r.bps" "bindPose1.wm[164]";
connectAttr "index_01_mcp_r.bps" "bindPose1.wm[165]";
connectAttr "index_01_palm_r.bps" "bindPose1.wm[166]";
connectAttr "index_metacarpal_slide_r.bps" "bindPose1.wm[167]";
connectAttr "weapon_r.bps" "bindPose1.wm[168]";
connectAttr "wrist_inner_r.bps" "bindPose1.wm[169]";
connectAttr "wrist_outer_r.bps" "bindPose1.wm[170]";
connectAttr "lowerarm_correctiveRoot_r.bps" "bindPose1.wm[171]";
connectAttr "lowerarm_in_r.bps" "bindPose1.wm[172]";
connectAttr "lowerarm_out_r.bps" "bindPose1.wm[173]";
connectAttr "lowerarm_fwd_r.bps" "bindPose1.wm[174]";
connectAttr "lowerarm_bck_r.bps" "bindPose1.wm[175]";
connectAttr "upperarm_twist_01_r.bps" "bindPose1.wm[176]";
connectAttr "upperarm_twist_02_r.bps" "bindPose1.wm[177]";
connectAttr "upperarm_tricep_r.bps" "bindPose1.wm[178]";
connectAttr "upperarm_bicep_r.bps" "bindPose1.wm[179]";
connectAttr "thigh_r.bps" "bindPose1.wm[180]";
connectAttr "calf_r.bps" "bindPose1.wm[181]";
connectAttr "foot_r.bps" "bindPose1.wm[182]";
connectAttr "ball_r.bps" "bindPose1.wm[183]";
connectAttr "calf_twist_02_r.bps" "bindPose1.wm[184]";
connectAttr "calf_twist_01_r.bps" "bindPose1.wm[185]";
connectAttr "thigh_twist_01_r.bps" "bindPose1.wm[186]";
connectAttr "thigh_twist_02_r.bps" "bindPose1.wm[187]";
connectAttr "thigh_l.bps" "bindPose1.wm[188]";
connectAttr "calf_l.bps" "bindPose1.wm[189]";
connectAttr "foot_l.bps" "bindPose1.wm[190]";
connectAttr "ball_l.bps" "bindPose1.wm[191]";
connectAttr "calf_twist_02_l.bps" "bindPose1.wm[192]";
connectAttr "calf_twist_01_l.bps" "bindPose1.wm[193]";
connectAttr "thigh_twist_01_l.bps" "bindPose1.wm[194]";
connectAttr "thigh_twist_02_l.bps" "bindPose1.wm[195]";
connectAttr "ik_hand_root.bps" "bindPose1.wm[196]";
connectAttr "ik_hand_gun.bps" "bindPose1.wm[197]";
connectAttr "ik_hand_r.bps" "bindPose1.wm[198]";
connectAttr "ik_hand_l.bps" "bindPose1.wm[199]";
connectAttr "ik_foot_root.bps" "bindPose1.wm[200]";
connectAttr "ik_foot_l.bps" "bindPose1.wm[201]";
connectAttr "ik_foot_r.bps" "bindPose1.wm[202]";
connectAttr "interaction.bps" "bindPose1.wm[203]";
connectAttr "center_of_mass.bps" "bindPose1.wm[204]";
connectAttr "camera_root.bps" "bindPose1.wm[205]";
connectAttr "camera_bone.bps" "bindPose1.wm[206]";
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
connectAttr "HelmetShape.iog" ":initialShadingGroup.dsm" -na;
// End of MainHero_Helmet.ma
