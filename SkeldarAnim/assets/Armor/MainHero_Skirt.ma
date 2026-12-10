//Maya ASCII 2027 scene
//Name: MainHero_Skirt.ma
//Last modified: Thu, Dec 10, 2026 11:11:50 AM
//Codeset: 1252
requires maya "2027";
currentUnit -l centimeter -a degree -t ntsc;
fileInfo "application" "maya";
fileInfo "product" "Maya 2027";
fileInfo "version" "2027";
fileInfo "cutIdentifier" "202607171511-52c21617ee";
fileInfo "osv" "Windows 11 Home v2009 (Build: 26300)";
fileInfo "UUID" "A7F2C415-465C-5D55-2129-7ABEF4D1FBE4";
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
createNode transform -n "MainHero_Skirt";
	rename -uid "F83726AA-45E8-6761-FC0C-1C931CC82259";
createNode transform -n "Skirt" -p "MainHero_Skirt";
	rename -uid "F7571085-45E1-86E9-98D7-B59190B4B883";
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
createNode mesh -n "SkirtShape" -p "Skirt";
	rename -uid "76528A30-4167-259A-0B59-7BBD59BBB4D7";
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
createNode mesh -n "SkirtShapeOrig" -p "Skirt";
	rename -uid "BB7BB11F-40FF-939D-4133-1D8AB3DF7B53";
	setAttr -k off ".v";
	setAttr ".io" yes;
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 1854 ".uvst[0].uvsp";
	setAttr ".uvst[0].uvsp[0:249]" -type "float2" 0.90966499 0.084343851 0.9166643
		 0.078458667 0.91629219 0.084507406 0.90896869 0.076013446 0.9033727 0.083812535 0.90333045
		 0.068914711 0.91662598 0.072037339 0.94337028 0.33883584 0.93841147 0.33846021 0.94099468
		 0.33293724 0.93657535 0.33099115 0.94240731 0.32102734 0.93677872 0.3201344 0.94786066
		 0.32292354 0.95774591 0.066162944 0.96647167 0.068535566 0.95864767 0.074684381 0.96774024
		 0.075647175 0.95062405 0.074456513 0.94380939 0.06319654 0.95698273 0.05815196 0.965846
		 0.061437964 0.95982468 0.20200616 0.95935035 0.22212112 0.95133817 0.21538967 0.95181859
		 0.22409737 0.94311637 0.21142972 0.94360858 0.21796715 0.94416749 0.22526968 0.45772445
		 0.28711319 0.47046852 0.29216421 0.46029037 0.29414082 0.46892649 0.28344852 0.48085544
		 0.2846579 0.48073852 0.29145837 0.47427943 0.27592188 0.48196152 0.27893847 0.46073258
		 0.27598137 0.45279399 0.27985513 0.46665657 0.27058268 0.91975576 0.18104935 0.92182308
		 0.176705 0.92497009 0.18189883 0.92585766 0.17519629 0.91904861 0.17235053 0.92483336
		 0.16840494 0.91259557 0.18056405 0.44105667 0.27597022 0.43808472 0.27072251 0.44757852
		 0.27282023 0.44137037 0.26673698 0.4349384 0.27796865 0.4332535 0.27060258 0.43425739
		 0.26424587 0.43685973 0.25843966 0.44581395 0.26222181 0.42714778 0.26387632 0.42724025
		 0.27143395 0.42803544 0.25700998 0.42970365 0.25001401 0.43952703 0.25250208 0.41998574
		 0.25686681 0.42012239 0.26451516 0.41999671 0.24924999 0.41145524 0.24997276 0.41241786
		 0.25772166 0.40377605 0.25142717 0.40522498 0.25921214 0.39672628 0.2532075 0.39837357
		 0.26087308 0.39013356 0.25483739 0.39160919 0.26244509 0.38345659 0.25623691 0.38483161
		 0.26384783 0.37638405 0.25756925 0.37787807 0.26521975 0.36901847 0.25912923 0.3707656
		 0.2668125 0.36158946 0.26122832 0.36366233 0.26883709 0.35445869 0.26381427 0.35676298
		 0.2712962 0.34789234 0.26667297 0.35009739 0.2739867 0.34242076 0.26928496 0.34361961
		 0.27654004 0.3372263 0.27166265 0.33726534 0.27776778 0.33082014 0.27381682 0.33085129
		 0.27832854 0.32410291 0.27506369 0.32407132 0.27933192 0.31680766 0.28015023 0.31700712
		 0.27545261 0.3094745 0.2750085 0.308992 0.28016281 0.30138302 0.27394104 0.30085257
		 0.2795769 0.29255879 0.27276647 0.29238185 0.27887809 0.28221762 0.2690618 0.28350735
		 0.27832234 0.27029306 0.26944625 0.27453828 0.27767491 0.9921875 0.017067015 0.99070477
		 0.025151193 0.98614579 0.017057002 0.98585105 0.024122357 0.98563325 0.030840814
		 0.97631711 0.03560394 0.97682703 0.028083384 0.98528963 0.037398994 0.9756937 0.042703211
		 0.9661082 0.046061099 0.96623039 0.038743973 0.97626317 0.049683928 0.96599174 0.053634822
		 0.97679192 0.056776345 0.98316866 0.050990939 0.98179924 0.057863355 0.97728652 0.063841701
		 0.98062152 0.064548135 0.27954981 0.31951088 0.28771591 0.32521236 0.28057864 0.32624108
		 0.28683382 0.3185029 0.28869596 0.33187592 0.28162682 0.33277631 0.97774792 0.070711732
		 0.97948563 0.071047008 0.28973669 0.33864903 0.28268656 0.33950174 0.97826004 0.077732205
		 0.2908352 0.34564793 0.2838026 0.34662211 0.9683525 0.08328861 0.97683352 0.084803641
		 0.96808732 0.090946078 0.97514963 0.092141807 0.96152902 0.090493679 0.96097255 0.08291471
		 0.95450765 0.090247631 0.95360076 0.083047092 0.94696623 0.090376139 0.94642627 0.083654761
		 0.94404835 0.076764703 0.93910152 0.069280028 0.93763584 0.078662634 0.93861693 0.084592462
		 0.93511587 0.07230401 0.93005961 0.074927986 0.93059552 0.080484807 0.92422742 0.074935615
		 0.92373127 0.081136882 0.92363137 0.085053682 0.93108904 0.085066557 0.92372352 0.091020167
		 0.9314028 0.091104388 0.91645128 0.09098357 0.91688627 0.097426951 0.92398983 0.097129941
		 0.90982533 0.091349542 0.91034919 0.098128319 0.90305871 0.091993809 0.90376616 0.099028409
		 0.91102821 0.10472047 0.90469354 0.10571158 0.91167885 0.1112808 0.90534401 0.11224723
		 0.91217959 0.11794615 0.90555483 0.11882997 0.91250128 0.12498426 0.9055053 0.12546909
		 0.90558946 0.13236409 0.91284639 0.13244462 0.90619916 0.13954175 0.91299772 0.14013493
		 0.90754223 0.1481806 0.9139666 0.14792746 0.90876716 0.15621698 0.91554958 0.15541267
		 0.9172188 0.16261792 0.91030616 0.16433156 0.92324901 0.16170573 0.92171222 0.15491366
		 0.92843771 0.16102695 0.92714339 0.15423453 0.92964429 0.16783559 0.93426079 0.16712284
		 0.93343848 0.16009533 0.93027699 0.17518693 0.93478614 0.17486954 0.92972451 0.18287361
		 0.93469995 0.1831044 0.93979406 0.18284976 0.93934453 0.1743325 0.94461393 0.18234223
		 0.94398999 0.17374694 0.94905823 0.18180376 0.94876939 0.17322958 0.95375687 0.18130404
		 0.95390946 0.17334485 0.95974237 0.18074822 0.95938718 0.17318463 0.96562892 0.18028164
		 0.96497977 0.17222369 0.30709338 0.43398654 0.31338036 0.44087362 0.31019726 0.44159949
		 0.31093243 0.43214458 0.31674993 0.4401238 0.31533495 0.43082941 0.32035834 0.43928576
		 0.32001841 0.43010104 0.32538337 0.43813109 0.32532629 0.43004715 0.33028236 0.43710244
		 0.33089653 0.429699 0.33643183 0.43587309 0.33620566 0.42911959 0.34222582 0.43483186
		 0.34170875 0.42832375 0.34732553 0.42749637 0.34792039 0.43388891 0.35317573 0.42675436
		 0.35374457 0.43301135 0.35924336 0.42602909 0.35986373 0.43216693 0.36555576 0.42531896
		 0.36612147 0.43131244 0.37217247 0.4246437 0.37267449 0.43045449 0.3788878 0.42397404
		 0.37927341 0.42963368 0.38562062 0.4233743 0.38592675 0.4290067 0.39228123 0.42290246
		 0.39245334 0.4285804 0.39887232 0.42255545 0.39893925 0.42837781 0.40541983 0.42238033
		 0.40542436 0.42828393 0.41186193 0.42825615 0.41191807 0.42226732 0.4182286 0.42829359
		 0.41831031 0.42220008 0.42440081 0.42834198 0.42454141 0.42216605 0.43028051 0.42843616
		 0.43059245 0.42219603;
	setAttr ".uvst[0].uvsp[250:499]" 0.4357734 0.42866719 0.43625957 0.42234659
		 0.44092259 0.42904532 0.44147795 0.42267382 0.44645876 0.42298096 0.44576526 0.42963779
		 0.4512333 0.42293149 0.45040739 0.43044299 0.45535877 0.42313552 0.45399117 0.43119419
		 0.45915544 0.42396247 0.45734051 0.43199432 0.46275598 0.42495304 0.46061349 0.43281084
		 0.46618733 0.42631847 0.4635677 0.43361723 0.86983132 0.32341951 0.87067735 0.33096963
		 0.86567664 0.33136797 0.86422026 0.32381129 0.87604606 0.33059257 0.87543255 0.32320219
		 0.88143331 0.33032799 0.88105798 0.32310838 0.88675547 0.33019567 0.88667083 0.32321322
		 0.89209217 0.33026546 0.89228046 0.32354772 0.89745224 0.33055854 0.89787745 0.32415605
		 0.90279144 0.33118582 0.9035365 0.32498932 0.90921998 0.32591748 0.90821427 0.33225042
		 0.91495746 0.32680511 0.91355413 0.3337307 0.91914093 0.33553749 0.92045629 0.32764554
		 0.92588675 0.32835555 0.92527103 0.33715534 0.93122464 0.32865155 0.93185353 0.33744335
		 0.93122476 0.31982625 0.92587852 0.31968743 0.93113917 0.31159663 0.9252978 0.31172699
		 0.92050219 0.31962657 0.91990024 0.31211841 0.92482704 0.30426252 0.91944015 0.30480826
		 0.91503352 0.31960046 0.91459465 0.31256545 0.9144662 0.30532598 0.91462797 0.29790795
		 0.91941309 0.29720056 0.90952128 0.31233299 0.90980893 0.30519003 0.91013241 0.2979902
		 0.91477597 0.29029155 0.91058081 0.29039496 0.90561783 0.29750633 0.90492392 0.30456722
		 0.90630889 0.2901479 0.90669841 0.28258789 0.91094011 0.28267574 0.90052915 0.29661202
		 0.90147179 0.28957731 0.90196151 0.28233093 0.90214455 0.27512157 0.90699226 0.27502954
		 0.89514267 0.28203928 0.89450532 0.2889241 0.89539349 0.27516979 0.89528334 0.2682296
		 0.90217078 0.26798344 0.88702989 0.27505648 0.88702458 0.28177798 0.88695651 0.26819831
		 0.8869372 0.26129067 0.89508647 0.26129019 0.87929422 0.26789677 0.87930489 0.27484632
		 0.87936491 0.26074755 0.8795138 0.25344121 0.88695496 0.25422466 0.87268299 0.26020688
		 0.87278664 0.26750398 0.87260014 0.25275409 0.87963921 0.24590242 0.872509 0.24510896
		 0.86581862 0.26027846 0.86520272 0.25297284 0.86457646 0.24528027 0.87255502 0.23688066
		 0.86417586 0.23680913 0.85693556 0.25392288 0.85601687 0.24606675 0.85492516 0.23753172
		 0.85376805 0.22827721 0.86451417 0.22759813 0.48930714 0.34911728 0.4829748 0.34683579
		 0.49212468 0.34079504 0.48578158 0.3384248 0.49520627 0.33179343 0.48841479 0.32954526
		 0.49840882 0.32226455 0.49085563 0.32022583 0.4798989 0.33627355 0.48217461 0.3275317
		 0.48423159 0.31845748 0.4933559 0.31091273 0.48609474 0.30938649 0.47604802 0.32567358
		 0.47766146 0.31688505 0.47907135 0.3080349 0.48015589 0.29952717 0.48796466 0.30059528
		 0.47108445 0.30744886 0.47031116 0.31598628 0.47109303 0.29961085 0.46168458 0.30128396
		 0.46220607 0.30880189 0.45236921 0.3036561 0.45305651 0.31077349 0.45084023 0.29671919
		 0.44850317 0.28991997 0.44217628 0.29890347 0.44349736 0.30571377 0.44015387 0.29210019
		 0.43761578 0.28514683 0.44506466 0.28302479 0.43239775 0.29367083 0.4339253 0.3005411
		 0.43047696 0.28660011 0.42857364 0.27923119 0.42352819 0.28775275 0.42500961 0.29490268
		 0.42204455 0.28026605 0.42080721 0.27241254 0.41535258 0.28144169 0.41658062 0.28890115
		 0.41420361 0.27364647 0.41323426 0.26566541 0.40748659 0.27506703 0.4085443 0.28278029
		 0.40642056 0.26714516 0.39963001 0.26870155 0.40069482 0.2765227 0.3928574 0.27016985
		 0.39387313 0.2778815 0.3860358 0.27150333 0.38700047 0.27909815 0.37911594 0.27281535
		 0.38007703 0.28025651 0.37208191 0.27434331 0.37300125 0.28160965 0.36502492 0.27629924
		 0.36578673 0.28335881 0.35794106 0.2786653 0.35839084 0.28536022 0.35070568 0.28123033
		 0.35050067 0.28734469 0.34283775 0.28312856 0.3422778 0.28892285 0.33573839 0.28387237
		 0.3351191 0.28989577 0.32967535 0.28433204 0.32922611 0.29063839 0.32369441 0.28495765
		 0.32342249 0.29107362 0.31663123 0.28552234 0.31651679 0.29128146 0.30870527 0.28565133
		 0.30856171 0.29141837 0.30055544 0.29150331 0.30060899 0.28542447 0.29243171 0.28513038
		 0.29263371 0.29151654 0.28420112 0.28517199 0.28478301 0.29175377 0.27638334 0.28568697
		 0.27722228 0.29213941 0.27768171 0.29871488 0.28521347 0.2982899 0.98673707 0.037591577
		 0.98876774 0.031350553 0.27807087 0.30558312 0.28557464 0.30494022 0.98484957 0.044218063
		 0.28609291 0.31168127 0.27865517 0.31253809 0.29320702 0.30453193 0.29361629 0.3111136
		 0.29420501 0.31774342 0.30168411 0.31707704 0.30119202 0.31059623 0.30234021 0.32358611
		 0.29496741 0.32435882 0.29586479 0.33100665 0.30313119 0.33014822 0.29682833 0.33773625
		 0.30400273 0.33677894 0.29787642 0.34460431 0.30496433 0.34350914 0.29900867 0.35156965
		 0.30601621 0.35031843 0.29201266 0.35280383 0.29327637 0.36001813 0.30024922 0.35856152
		 0.28500497 0.35402679 0.28624836 0.36151648 0.28760502 0.36887038 0.29466754 0.36712039
		 0.9653486 0.1059227 0.96698427 0.098582089 0.973279 0.099525869 0.97138482 0.10675967
		 0.95947701 0.10507172 0.96098363 0.097897828 0.95300925 0.10431635 0.95432794 0.097284794
		 0.94578767 0.10404348 0.94669414 0.097116649 0.93901432 0.097219527 0.93843889 0.10393018
		 0.93916035 0.090854108 0.93152374 0.097235382 0.93135488 0.10368079 0.92429739 0.10336691
		 0.92425215 0.10983294 0.93073308 0.11055017 0.91797221 0.11003214 0.91748089 0.10371846
		 0.91826421 0.11690992 0.92373246 0.11680961 0.91818494 0.12448382 0.92323095 0.12445384
		 0.91821653 0.13251674 0.92309302 0.13236058 0.9187932 0.14069927 0.92391664 0.14026207
		 0.92002141 0.14807332 0.92548454 0.14742845 0.93066359 0.1463536 0.92923707 0.13931745
		 0.93223518 0.15325701 0.93739682 0.15234834 0.93601066 0.14545119 0.93828481 0.15929842;
	setAttr ".uvst[0].uvsp[500:749]" 0.94324744 0.15862155 0.94243348 0.15152299
		 0.93885458 0.16639471 0.94365817 0.16583622 0.94871527 0.16543865 0.94838232 0.15800637
		 0.95387501 0.15777415 0.95424473 0.16533697 0.95925331 0.15765655 0.9593448 0.16512191
		 0.96450973 0.1644845 0.96430302 0.1573301 0.30145472 0.41951895 0.30884585 0.42424178
		 0.30409509 0.42652446 0.30723047 0.41736412 0.31445011 0.422791 0.31357545 0.41617095
		 0.32066238 0.42221856 0.32034796 0.41520607 0.32625043 0.42184365 0.32613015 0.41403532
		 0.33152157 0.42130041 0.33170772 0.41303337 0.33676824 0.42078328 0.33744651 0.41248018
		 0.34206778 0.4204306 0.34312549 0.41222447 0.34860301 0.41209888 0.34756285 0.42022741
		 0.35393015 0.41207337 0.35327542 0.4198826 0.35966167 0.41220623 0.35918024 0.41945893
		 0.36592105 0.41233134 0.36546388 0.41906893 0.37205341 0.41862607 0.37234688 0.41219044
		 0.37889645 0.41183436 0.37874487 0.41809905 0.38548455 0.41138697 0.38544151 0.41754866
		 0.39215907 0.41701549 0.39209989 0.41087425 0.39877427 0.41660833 0.39867237 0.41045761
		 0.40522078 0.41017818 0.40535453 0.4163717 0.41186374 0.41620278 0.41170612 0.40997434
		 0.4182747 0.41608959 0.41811651 0.40980214 0.42456028 0.41597521 0.42431793 0.40955746
		 0.43079561 0.41578001 0.43061653 0.4091534 0.43662322 0.41554642 0.43656173 0.40840477
		 0.44203201 0.41540372 0.44204736 0.40732878 0.44672036 0.41530585 0.44697669 0.4068954
		 0.4512555 0.41516751 0.45173243 0.40721172 0.45693052 0.40799725 0.45618048 0.41544741
		 0.46167576 0.40891105 0.4605723 0.41621149 0.46633783 0.41008365 0.46469417 0.41732955
		 0.46890464 0.4189595 0.47133958 0.41172719 0.86787671 0.30887473 0.86879873 0.31605983
		 0.86295652 0.31622487 0.8620711 0.30886924 0.87383735 0.30890119 0.87463558 0.3159675
		 0.88001776 0.30887902 0.88055986 0.31593728 0.8863979 0.30909818 0.88651317 0.31614161
		 0.89267707 0.30966318 0.89242429 0.31666934 0.89877158 0.31057101 0.89827013 0.31747246
		 0.90436077 0.3115468 0.90392983 0.31842524 0.90941805 0.31924713 0.89951026 0.30360955
		 0.89310664 0.30265391 0.89379168 0.29574186 0.88658363 0.29524088 0.88641775 0.30216992
		 0.88685721 0.28848553 0.87930977 0.28833532 0.87940288 0.29512823 0.87927198 0.28159189
		 0.87279201 0.28136927 0.8728382 0.28821981 0.87282079 0.27454698 0.86667579 0.28109938
		 0.86636931 0.27426958 0.86616707 0.26736712 0.8593598 0.27467799 0.85853761 0.26795352
		 0.85774505 0.26113653 0.4824343 0.37060708 0.47768497 0.36217123 0.48450321 0.36388946
		 0.47574389 0.36902463 0.48676986 0.35680717 0.48012733 0.35473669 0.4718225 0.36070621
		 0.47463492 0.35306555 0.47735319 0.34481943 0.47207382 0.34298074 0.46952859 0.35130453
		 0.47420701 0.33423138 0.46632981 0.34094727 0.46809375 0.33247995 0.46923414 0.32419282
		 0.46135169 0.32417393 0.46069586 0.33229232 0.46198553 0.31644797 0.4532364 0.31806421
		 0.45309544 0.32547861 0.44454062 0.3198024 0.44460186 0.32695723 0.44423237 0.31268013
		 0.4357484 0.31432354 0.43605375 0.32131952 0.43507102 0.30739033 0.4271436 0.30872881
		 0.42761999 0.31563938 0.42625374 0.30183291 0.41879338 0.30297935 0.41953021 0.30980933
		 0.41777772 0.29605246 0.41056135 0.29724717 0.41139582 0.30413538 0.40959102 0.29015195
		 0.40253592 0.29144663 0.40336692 0.29847658 0.40165389 0.28415763 0.39473283 0.28541303
		 0.39549983 0.29265928 0.38779345 0.28649306 0.3884832 0.29364431 0.38079938 0.28747427
		 0.38142636 0.29447007 0.3736707 0.28857261 0.37425372 0.29534537 0.36634481 0.2900148
		 0.36685976 0.29646289 0.35872364 0.29164886 0.35911122 0.297782 0.35059246 0.2932598
		 0.35100538 0.29914743 0.34235409 0.29463524 0.3428801 0.30051649 0.33534664 0.29581797
		 0.33587274 0.30172026 0.32933506 0.296754 0.32963997 0.30261523 0.3232483 0.29716086
		 0.32329702 0.30310547 0.31649619 0.29731131 0.31650549 0.303397 0.30859023 0.2975086
		 0.30865079 0.30375528 0.30065778 0.29776549 0.30087256 0.30415636 0.29290795 0.29802954
		 0.30883476 0.31008017 0.31650922 0.30955184 0.30922616 0.31643701 0.31684822 0.31577241
		 0.30979526 0.32283813 0.31734544 0.32203305 0.31049117 0.32927626 0.31796673 0.32836282
		 0.31127009 0.33578771 0.31860882 0.33477026 0.31211075 0.34238982 0.31931251 0.34125423
		 0.31302238 0.34905958 0.32009196 0.34779024 0.31403321 0.35577357 0.32101691 0.35430729
		 0.30718213 0.35716224 0.30851227 0.36398298 0.31530362 0.36242735 0.30164999 0.3654958
		 0.30323881 0.37223554 0.31015971 0.37062168 0.29618016 0.37393534 0.2978195 0.38042575
		 0.30499825 0.3786841 0.28900391 0.37580025 0.29050457 0.38237715 0.96227634 0.11923069
		 0.96370125 0.11272788 0.96956038 0.11356556 0.96801794 0.12004763 0.9565329 0.11857653
		 0.95785564 0.11195332 0.94997317 0.11808187 0.95146382 0.11132258 0.94296968 0.11799139
		 0.94443136 0.11112785 0.93726498 0.1110065 0.93610728 0.11818248 0.92973536 0.11778671
		 0.92890775 0.12510484 0.93539822 0.12513429 0.92859584 0.13223463 0.93508273 0.13182282
		 0.93504947 0.13853264 0.9410035 0.13800752 0.94133115 0.13136685 0.94144964 0.1446709
		 0.94730419 0.14420807 0.94728047 0.13779539 0.9477464 0.15089822 0.95357102 0.15074098
		 0.95348138 0.14414454 0.95931667 0.1442287 0.95925921 0.15073258 0.96459162 0.14429617
		 0.96433663 0.15058917 0.29715055 0.40661621 0.30570278 0.41088533 0.29915208 0.41286111
		 0.30433813 0.40448129 0.31153485 0.40334558 0.31249541 0.40980804 0.31802458 0.40211225
		 0.31920049 0.40855706 0.32536566 0.40703785 0.32446638 0.40056205 0.33148655 0.40588844
		 0.33096614 0.39931262 0.33771548 0.40513659 0.33737591 0.39836133 0.34376454 0.40444076
		 0.34355187 0.3971622 0.34942946 0.39616024 0.34937751 0.40388274 0.35549524 0.39603651;
	setAttr ".uvst[0].uvsp[750:999]" 0.35483271 0.40388876 0.36165679 0.39688683
		 0.36062908 0.40456295 0.36759484 0.39755774 0.36674437 0.40513062 0.37359464 0.39782929
		 0.37293372 0.40525556 0.37962577 0.39788187 0.37920812 0.40512753 0.38563013 0.40480256
		 0.38580942 0.39772356 0.39209652 0.40435582 0.39207873 0.39739347 0.39854518 0.40396678
		 0.3984277 0.39704239 0.40498534 0.40368062 0.4047938 0.39673376 0.41145056 0.40345347
		 0.41109392 0.39639795 0.41775906 0.40315855 0.41722974 0.39594859 0.4238722 0.40279567
		 0.42320749 0.39540005 0.42993873 0.40215051 0.42907998 0.3947323 0.43581548 0.40094686
		 0.43501151 0.39361465 0.44167888 0.39954054 0.44154304 0.39247167 0.44746149 0.3990525
		 0.4479301 0.39215589 0.45272398 0.3997581 0.45357814 0.39276487 0.4585802 0.39363015
		 0.45773429 0.40076351 0.46372676 0.39463079 0.46268889 0.40171695 0.46937573 0.39590788
		 0.46788764 0.4028939 0.47339132 0.40455717 0.47515777 0.39753473 0.86707371 0.29485089
		 0.8672843 0.30185616 0.86147726 0.30170608 0.86104286 0.29475713 0.87293237 0.29514396
		 0.87324572 0.30201656 0.87963563 0.30198038 0.8669185 0.28792489 0.86063838 0.2880047
		 0.86011016 0.28136414 0.47684374 0.39068758 0.47081745 0.38909447 0.4786081 0.38397402
		 0.47235522 0.38232058 0.48047742 0.37727571 0.47401631 0.37564933 0.46612385 0.38088584
		 0.46761912 0.37411022 0.46940911 0.36748612 0.46356907 0.36557287 0.46151379 0.37270468
		 0.46641499 0.35854316 0.46089038 0.35670835 0.45815095 0.36429101 0.46379486 0.34914893
		 0.45732623 0.34808999 0.45477387 0.35591054 0.45959878 0.34001321 0.45186281 0.34039742
		 0.45021901 0.34794289 0.45276141 0.33301103 0.44447431 0.33405435 0.44387707 0.34106648
		 0.43600464 0.33510661 0.43571639 0.34198529 0.43611211 0.32827365 0.42780679 0.32935733
		 0.42780849 0.33611542 0.42778754 0.32254207 0.41987538 0.32356364 0.41992965 0.33049786
		 0.41987318 0.31668603 0.41234726 0.31772202 0.41251892 0.32470441 0.41201171 0.31091434
		 0.40467429 0.31212896 0.40511018 0.31895041 0.40408745 0.3053447 0.39689684 0.30644971
		 0.39746502 0.31321299 0.39623016 0.29962611 0.38915163 0.30059016 0.38978317 0.30735636
		 0.38203454 0.30129552 0.38262269 0.30799592 0.37481937 0.30197328 0.3753536 0.30851519
		 0.3673566 0.30282873 0.36785945 0.30914813 0.35957417 0.30389202 0.3600772 0.31000888
		 0.351522 0.305107 0.3520954 0.31109428 0.34350696 0.30642951 0.34412056 0.31236458
		 0.33640492 0.30760038 0.33692211 0.31351382 0.32997745 0.30847031 0.33040887 0.31438541
		 0.3235299 0.30905432 0.32391781 0.3150875 0.33096066 0.32043386 0.32445878 0.32121819
		 0.32507738 0.32746702 0.33161715 0.32663071 0.32573104 0.33381855 0.33235177 0.33289009
		 0.32643506 0.34023106 0.33319759 0.33923137 0.32719731 0.34664071 0.33412024 0.34554338
		 0.3281053 0.35300434 0.33514687 0.3518334 0.32913774 0.35930741 0.33623824 0.35810959
		 0.32216787 0.36073232 0.32365593 0.36718535 0.33042747 0.36560416 0.3169598 0.36892855
		 0.31883952 0.37535524 0.32546556 0.37360895 0.31199419 0.37702072 0.3137874 0.38327348
		 0.32062772 0.38168818 0.30678922 0.38486499 0.30852544 0.39094037 0.31541294 0.3894521
		 0.29952812 0.38661885 0.30123246 0.39264441 0.29206964 0.3886621 0.29369876 0.39472693
		 0.96017659 0.1318602 0.96120143 0.12563193 0.96678531 0.12628752 0.96580857 0.13235313
		 0.95544368 0.12506813 0.95442373 0.13143241 0.94882488 0.12472057 0.94786143 0.13128525
		 0.94198108 0.12466335 0.95368969 0.13775539 0.95959473 0.1379751 0.96508771 0.1383239
		 0.30287716 0.39854729 0.29538822 0.40067351 0.31020972 0.39702153 0.31678799 0.39568001
		 0.32344571 0.39422107 0.32217878 0.38795269 0.33014286 0.39288282 0.32892746 0.38646793
		 0.33654317 0.39170951 0.33531702 0.38510334 0.34270132 0.39034158 0.341537 0.3836717
		 0.34807533 0.38252103 0.34893566 0.38921452 0.35475421 0.38212651 0.35539439 0.38895488
		 0.36138102 0.38231277 0.36186245 0.38943046 0.36765817 0.38250196 0.36795512 0.38994849
		 0.37371543 0.38250202 0.37390944 0.39016163 0.37979403 0.38253218 0.3798649 0.39025974
		 0.38586831 0.3825469 0.38589612 0.39022911 0.39207143 0.39002275 0.39209676 0.38243735
		 0.39838532 0.38973808 0.39841029 0.3822242 0.40470254 0.38940442 0.40477297 0.38184607
		 0.41092563 0.38894254 0.41105905 0.38123834 0.41701636 0.38831037 0.41740581 0.38054132
		 0.42307663 0.38768238 0.42374715 0.37992764 0.42905167 0.38707459 0.42997894 0.37936389
		 0.43517235 0.3864491 0.43646848 0.37914819 0.44191736 0.38589275 0.44318932 0.37921464
		 0.44850922 0.38583422 0.44950706 0.3791796 0.45413083 0.38610965 0.45491773 0.37924123
		 0.46022037 0.37971801 0.45934123 0.38664794 0.46480986 0.38767773 0.45613185 0.37196523
		 0.45085946 0.37188125 0.45248833 0.36393571 0.44653711 0.36413926 0.44480446 0.37192386
		 0.448349 0.35589868 0.441522 0.35619926 0.44001386 0.36420226 0.44285011 0.34840202
		 0.43531841 0.34901381 0.4345257 0.35658288 0.42781419 0.35012448 0.42731529 0.35743058
		 0.42783645 0.34304816 0.42052466 0.34440035 0.42056349 0.35144293 0.42019334 0.33743405
		 0.41304967 0.33882296 0.41324744 0.34566623 0.41275868 0.33178586 0.40566954 0.33290255
		 0.40585297 0.33981514 0.40542617 0.3259213 0.39828983 0.3268888 0.39851975 0.33373135
		 0.39796931 0.32005 0.39080614 0.32080978 0.39115626 0.32755041 0.39033571 0.31407857
		 0.38315138 0.31459922 0.38361302 0.3212018 0.37585571 0.3149817 0.37634 0.32143396
		 0.36835822 0.31544089 0.36887333 0.3217169 0.36060402 0.31614518 0.36114958 0.32229954
		 0.3526828 0.31709814 0.35329947 0.32311875 0.34476143 0.3183375 0.34548053 0.32433796
		 0.33749372 0.31950641 0.33820921 0.3256008 0.34630901 0.3303833 0.33902684 0.33172804;
	setAttr ".uvst[0].uvsp[1000:1249]" 0.34721974 0.33649206 0.33997992 0.33790725
		 0.3481822 0.34269011 0.34106541 0.34412491 0.34918776 0.34903038 0.34217465 0.35039914
		 0.3502371 0.35545278 0.3432973 0.35672259 0.35137895 0.36198014 0.34447986 0.36307144
		 0.33739996 0.36433643 0.338718 0.37068862 0.34573528 0.36948025 0.33202749 0.3719734
		 0.33374038 0.37851584 0.34015661 0.37711561 0.32732791 0.38005805 0.34697506 0.3759625
		 0.35257331 0.36867785 0.35374501 0.37541234 0.35918874 0.36834335 0.36040115 0.37531805
		 0.36556491 0.36821914 0.36674082 0.37527812 0.37203419 0.3680464 0.37302944 0.375121
		 0.37867939 0.36789048 0.37937784 0.37501156 0.38535216 0.36773789 0.38571358 0.37497699
		 0.39200926 0.36758459 0.3920767 0.37489247 0.39849836 0.37471282 0.39869127 0.36740887
		 0.4049904 0.37432814 0.40540391 0.36703432 0.41156998 0.373703 0.41224355 0.36641377
		 0.41822636 0.37301666 0.41921863 0.36566204 0.42496204 0.37231731 0.42626888 0.36482805
		 0.43148971 0.37182045 0.43319619 0.36428803 0.43828052 0.37182069 0.42011595 0.3584764
		 0.41284236 0.35932374 0.4132019 0.35244638 0.40602514 0.3532455 0.40580958 0.3600114
		 0.40600508 0.34657043 0.39881507 0.34723639 0.39890379 0.35380304 0.39869162 0.34055686
		 0.39149117 0.3410356 0.39160222 0.34765172 0.39136314 0.33430529 0.38417849 0.3345108
		 0.38429913 0.34122795 0.38396579 0.32782328 0.3767629 0.32791501 0.37703544 0.33451873
		 0.36938289 0.32800579 0.36978957 0.33437514 0.36172509 0.32838798 0.36226389 0.33452559
		 0.35398421 0.32918727 0.354698 0.33532608 0.35543382 0.34153444 0.36270073 0.34083974
		 0.35624248 0.34790635 0.363213 0.34742665 0.35709095 0.35452771 0.36376879 0.35427999
		 0.3580603 0.36136901 0.36452168 0.36122108 0.3704206 0.3543421 0.3710987 0.36117089
		 0.3774161 0.35442984 0.37795308 0.36108744 0.3845512 0.35439539 0.38490644 0.3609463
		 0.3918964 0.36074626 0.39174476 0.35417897 0.39884895 0.36046267 0.38437399 0.34787166
		 0.37717152 0.34781647 0.37710837 0.34118909 0.36995214 0.34086096 0.37005329 0.34752369
		 0.49858457 0.29457998 0.4958064 0.30241388 0.49007437 0.29230833 0.50896412 0.28722364
		 0.50645423 0.2960698 0.50096738 0.28658223 0.49156421 0.28552687 0.49210262 0.27966762
		 0.50176853 0.27856982 0.51219833 0.2763772 0.87498957 0.21881032 0.87083465 0.20851684
		 0.87853801 0.21017069 0.86498839 0.21776742 0.87304837 0.22800541 0.86257553 0.20814645
		 0.88131046 0.22049922 0.88003749 0.22915137 0.87975097 0.23778576 0.88648146 0.23063296
		 0.88647366 0.23900098 0.8867808 0.2468856 0.89399493 0.24713582 0.8932023 0.2397995
		 0.89466107 0.25428724 0.90187317 0.25375366 0.90110886 0.24677205 0.90212524 0.26085079
		 0.90722144 0.26048028 0.90707397 0.25328076 0.90711451 0.2677142 0.91160858 0.26759946
		 0.9117856 0.26035511 0.91135466 0.27498901 0.91563356 0.27502316 0.91608429 0.26769805
		 0.91516715 0.28258824 0.91982645 0.2823205 0.92042994 0.27508485 0.91949898 0.28960043
		 0.9252491 0.28921133 0.9259091 0.28218496 0.92475325 0.29673576 0.93165112 0.28966033
		 0.93099779 0.29682195 0.93092746 0.30411869 0.93753415 0.30438387 0.93775004 0.29721111
		 0.93736243 0.31193238 0.94376194 0.31268162 0.94441962 0.30498874 0.95014143 0.3139075
		 0.95122546 0.30569983 0.95198554 0.29833937 0.94495201 0.29770112 0.95276403 0.29123414
		 0.94561833 0.29054666 0.95361638 0.2839787 0.94650984 0.28331041 0.9544459 0.27643573
		 0.94746298 0.27590185 0.94826138 0.26834559 0.95514005 0.26871532 0.94885117 0.26088262
		 0.95571965 0.26119828 0.94940448 0.253636 0.95637918 0.25414777 0.95017809 0.24663806
		 0.95732397 0.24728334 0.95113266 0.23945129 0.95850271 0.24002129 0.9518584 0.23195672
		 0.95962423 0.23176277 0.94422615 0.23242176 0.94370961 0.23952436 0.93696076 0.23315036
		 0.93654162 0.23996627 0.93686104 0.22650319 0.93614572 0.21998638 0.929914 0.22770339
		 0.92996818 0.23382539 0.92931646 0.22183841 0.92798078 0.2163868 0.93503457 0.21374208
		 0.9229722 0.22318363 0.92328817 0.22843874 0.92214173 0.2183907 0.91696507 0.21941555
		 0.91701746 0.2235961 0.91147417 0.2230612 0.91230971 0.21881711 0.90593952 0.22163653
		 0.9078114 0.21677482 0.90051097 0.21947849 0.90320385 0.21377796 0.89497215 0.21697235
		 0.89801848 0.20934588 0.88947892 0.21354544 0.89249521 0.20284915 0.88731587 0.20222497
		 0.88397801 0.21210182 0.88261503 0.20193839 0.87852907 0.19965065 0.87025386 0.19934922
		 0.88741833 0.22238374 0.89319211 0.22420275 0.89267641 0.2319783 0.89901775 0.22578788
		 0.89886755 0.23272872 0.89986742 0.2398479 0.90560007 0.23944271 0.90482581 0.23304337
		 0.90657282 0.24617624 0.91157544 0.24593645 0.91120535 0.23935688 0.91176426 0.25309825
		 0.91663504 0.24633151 0.91636711 0.25326872 0.91629976 0.26047879 0.92184782 0.25376946
		 0.92142206 0.26083219 0.92101556 0.26794314 0.92719632 0.26820135 0.92781168 0.26118016
		 0.92655897 0.27521932 0.93329775 0.27539361 0.93407017 0.26832128 0.93249458 0.28248835
		 0.94033974 0.27557909 0.93924397 0.28280878 0.93829787 0.2900362 0.94119865 0.26829284
		 0.94180512 0.26100707 0.93467307 0.2611891 0.93526763 0.25410938 0.94228798 0.25380427
		 0.92838675 0.2540952 0.92901134 0.24709952 0.93589723 0.24696887 0.92241037 0.24689108
		 0.92297959 0.24027139 0.92959434 0.24027467 0.91687286 0.23980778 0.91690743 0.23389953
		 0.92323786 0.23408604 0.9108727 0.23343492 0.91695613 0.228486 0.91093409 0.22801089
		 0.90492398 0.22705245 0.9429369 0.24665725 0.44942921 0.25732517 0.45856652 0.26386034
		 0.45375866 0.26867324 0.50415629 0.30408132 0.50182933 0.31170487 0.99172211 0.0078226328
		 0.8680985 0.18952107 0.85993963 0.18947947 0.85932487 0.18207407 0.84851366 0.18268192;
	setAttr ".uvst[0].uvsp[1250:1499]" 0.84681284 0.17149782 0.85265386 0.21848339
		 0.85155022 0.2076773 0.86153966 0.19943178 0.85074919 0.19991374 0.84976977 0.19175136
		 0.95611143 0.048566878 0.96105105 0.043697417 0.97126269 0.033874154 0.98165065 0.022433698
		 0.94979817 0.055491507 0.74508178 0.39109027 0.74510878 0.39821637 0.74314368 0.39610821
		 0.74204713 0.39064348 0.74008435 0.39784276 0.73865706 0.39061922 0.74164009 0.40190727
		 0.73374397 0.41781402 0.73028606 0.4091875 0.7377252 0.41403127 0.73677808 0.40760225
		 0.74293339 0.41513979 0.74231863 0.42298102 0.74307257 0.40579009 0.80501938 0.30520838
		 0.81212682 0.30482173 0.80941397 0.3069852 0.80745476 0.30069125 0.80363309 0.31076729
		 0.80957311 0.31074572 0.81403482 0.30952734 0.76321369 0.23929316 0.76810861 0.2346347
		 0.76698923 0.24059659 0.76635462 0.23127192 0.77162009 0.24073142 0.77165246 0.23241305
		 0.77136862 0.22270572 0.74667388 0.39875984 0.74770814 0.4068988 0.74921727 0.39916623
		 0.75032973 0.41591001 0.7365191 0.40298784 0.7577768 0.41279936 0.75647694 0.41780454
		 0.75032383 0.30827105 0.74439538 0.30030257 0.75171739 0.30156422 0.74330771 0.30729425
		 0.75689685 0.30947077 0.75859636 0.30272818 0.79112649 0.25580794 0.79175752 0.26174092
		 0.79019469 0.25573707 0.78992122 0.26364857 0.7566762 0.40655541 0.76099753 0.34499502
		 0.753465 0.34362972 0.75500655 0.33693659 0.76246697 0.33837926 0.75095063 0.42392886
		 0.83007222 0.41828549 0.82337815 0.41971815 0.82498652 0.415842 0.82563156 0.42343819
		 0.81611359 0.42429662 0.81705397 0.41892636 0.81858021 0.41393709 0.82575756 0.41022754
		 0.82021868 0.40850836 0.80977452 0.41721296 0.81175983 0.41182089 0.81380272 0.4062773
		 0.81571543 0.40049374 0.82187492 0.40257299 0.80454034 0.41010964 0.8063435 0.40440756
		 0.80799431 0.3986541 0.80926675 0.3929466 0.8173089 0.39445442 0.80116117 0.39777702
		 0.79982048 0.40350091 0.80226851 0.39214873 0.80328953 0.38630742 0.81044573 0.38706607
		 0.7954492 0.39201307 0.79452276 0.39773285 0.7960124 0.38595343 0.79669422 0.37957466
		 0.80414248 0.38029164 0.77839136 0.35428262 0.774158 0.36040938 0.77485633 0.35386872
		 0.77786458 0.36077416 0.77337515 0.36676824 0.77731365 0.36711431 0.77257413 0.37311077
		 0.77666432 0.37332249 0.7750147 0.39263105 0.78095269 0.3983891 0.7744782 0.39882123
		 0.78145492 0.39238489 0.78524196 0.37336946 0.78367114 0.36747015 0.78575343 0.36732292
		 0.78319609 0.37344241 0.78252727 0.37975824 0.7846539 0.37969488 0.79249257 0.37935328
		 0.79299986 0.37314862 0.79735345 0.37333268 0.79779392 0.36729729 0.79337305 0.36714923
		 0.79369664 0.36120468 0.79797983 0.36128891 0.78942823 0.36721349 0.78909731 0.37324589
		 0.78977501 0.36114907 0.79388279 0.35507202 0.79006326 0.35492647 0.75065714 0.37086725
		 0.75792497 0.36522436 0.75712585 0.37199569 0.75098747 0.3640427 0.76391578 0.33168256
		 0.75675458 0.3303563 0.7585144 0.32370472 0.76526606 0.32499886 0.75664884 0.42358339
		 0.74599236 0.29331017 0.75345385 0.29472005 0.76047099 0.29591435 0.7480914 0.28633976
		 0.7507053 0.27947187 0.75564659 0.28787613 0.7583214 0.28111821 0.78650922 0.35481024
		 0.78673202 0.34850597 0.7902146 0.34865099 0.79019129 0.34238809 0.78691137 0.34226912
		 0.79008567 0.33607805 0.78716964 0.33577448 0.78511155 0.34222281 0.78474712 0.34847176
		 0.78545564 0.33560461 0.78748667 0.32936406 0.78576308 0.32919067 0.7644763 0.4184339
		 0.76461661 0.41246563 0.76818985 0.41797477 0.76813996 0.41195083 0.76420039 0.4059763
		 0.78672242 0.40373945 0.78764057 0.40969592 0.78615636 0.41002196 0.78907967 0.40362644
		 0.74823248 0.32170284 0.74276227 0.31429636 0.74920827 0.31496567 0.7426337 0.32134587
		 0.74744207 0.32850933 0.75345361 0.32277632 0.7519809 0.3294003 0.78061682 0.32806635
		 0.7859931 0.32247484 0.78111029 0.32150757 0.78597116 0.31548858 0.78130817 0.31479406
		 0.78614402 0.30848932 0.78178579 0.30776268 0.78411943 0.38609558 0.78192925 0.38625085
		 0.78867602 0.37947607 0.78822291 0.38579273 0.77834016 0.31418335 0.77905554 0.30712575
		 0.78261107 0.30064833 0.77996159 0.29999149 0.78367019 0.29313481 0.78107101 0.29250813
		 0.77414215 0.32681048 0.77485222 0.32030785 0.77785891 0.32089365 0.77736372 0.32738101
		 0.778678 0.29197419 0.77741176 0.29939789 0.78031713 0.28434324 0.78260112 0.28478479
		 0.78215098 0.27641553 0.78434378 0.27676535 0.76641756 0.35973984 0.75897568 0.35840917
		 0.76736277 0.3529346 0.75992364 0.35168356 0.76835203 0.34628427 0.77203268 0.34679103
		 0.77121782 0.35344911 0.76543975 0.36646539 0.77042085 0.36008245 0.76962686 0.36661321
		 0.78004903 0.27626407 0.77802682 0.28390825 0.78215122 0.26878524 0.78378332 0.26874971
		 0.78599632 0.26303405 0.78526354 0.2622847 0.77946621 0.268417 0.7767815 0.27583587
		 0.78346533 0.26127172 0.75164318 0.35724282 0.78170383 0.2598176 0.77646339 0.26813173
		 0.76889777 0.26076674 0.77277601 0.26823515 0.76513714 0.26773369 0.77711266 0.26052606
		 0.77052832 0.25452077 0.77876204 0.2544716 0.77137369 0.24778652 0.77722281 0.247217
		 0.77658647 0.24046028 0.7762711 0.23264641 0.77621531 0.22041869 0.76801896 0.21289337
		 0.76853788 0.21809238 0.76531315 0.24761587 0.76288372 0.25399536 0.76045072 0.24551755
		 0.75707763 0.25160879 0.75249666 0.24837232 0.7563771 0.24266636 0.75975817 0.23711354
		 0.76352477 0.22973776 0.75671744 0.23483694 0.75276393 0.23999518 0.76113176 0.22720635
		 0.74839574 0.2450453 0.74344617 0.25057203 0.74821907 0.25428379 0.73821247 0.25679332
		 0.74382043 0.26057589 0.73327613 0.26374137 0.7396102 0.26733732 0.72881979 0.27134585
		 0.73590088 0.27452677 0.72522175 0.27942431 0.73280877 0.28207791 0.72246003 0.28797734;
	setAttr ".uvst[0].uvsp[1500:1749]" 0.73039287 0.28986621 0.72084904 0.29674101
		 0.72883272 0.29783428 0.72025973 0.30546606 0.72817206 0.30579758 0.72046083 0.31382501
		 0.72819126 0.31363273 0.72094834 0.32156479 0.72863251 0.32122672 0.72142333 0.32871902
		 0.72928363 0.32839453 0.72182727 0.33562666 0.73008096 0.33527362 0.72220111 0.34214604
		 0.73065001 0.34189129 0.72263241 0.34854853 0.73112917 0.34852052 0.72316468 0.3549751
		 0.73148209 0.35513961 0.72382712 0.36149919 0.73183185 0.3617816 0.72461921 0.36830282
		 0.73191357 0.36861682 0.72564173 0.37598038 0.73240095 0.37573332 0.72684425 0.38362831
		 0.73326999 0.38311684 0.72824764 0.39097333 0.73441452 0.39049029 0.72971261 0.39786524
		 0.73568499 0.39775646 0.73033619 0.40348256 0.73759484 0.38333225 0.74063087 0.37656391
		 0.74104929 0.38354397 0.73736054 0.37619495 0.74375647 0.37681234 0.74426937 0.38362432
		 0.74737889 0.38398069 0.74723524 0.37714463 0.74757385 0.39129871 0.75015467 0.38452232
		 0.75002569 0.39162093 0.75590962 0.39254075 0.75609416 0.38531983 0.75605953 0.39982265
		 0.75237584 0.35039693 0.77087706 0.32622564 0.7717889 0.31965792 0.76667494 0.31838679
		 0.77001941 0.33281761 0.77343631 0.33336353 0.77676368 0.33393884 0.76921952 0.33955824
		 0.77594918 0.37977922 0.77189219 0.37962985 0.78770298 0.39179552 0.78363931 0.39220047
		 0.77277368 0.34006119 0.76466423 0.42294097 0.76834017 0.42257321 0.76929951 0.42241591
		 0.76948965 0.4174484 0.77614439 0.34046435 0.77265203 0.42283893 0.77314031 0.41715461
		 0.77850288 0.42339516 0.77927279 0.41664469 0.77271473 0.31290591 0.76807809 0.31166399
		 0.7678566 0.405402 0.78055614 0.42349124 0.78132474 0.41658401 0.78428161 0.42351985
		 0.78510606 0.4173888 0.78630775 0.41586459 0.78504622 0.4213953 0.78444797 0.42363304
		 0.78797966 0.42448592 0.78910089 0.42050618 0.77395695 0.40495843 0.77041054 0.39877415
		 0.77014363 0.40504539 0.7755481 0.31357229 0.79357928 0.42583895 0.795057 0.42050326
		 0.7993722 0.42713225 0.80102772 0.42141485 0.80658597 0.42845088 0.8079558 0.42281353
		 0.81606382 0.42947567 0.82803398 0.42769521 0.83517063 0.42152894 0.83846486 0.41501349
		 0.8322283 0.41252065 0.84047747 0.40849298 0.8335582 0.40629297 0.84221381 0.40192461
		 0.83501482 0.39984608 0.8439877 0.39486593 0.83661824 0.39282191 0.8457281 0.38681799
		 0.83797693 0.38533694 0.84683394 0.3788358 0.83886147 0.377882 0.8474232 0.37042522
		 0.83926052 0.37019873 0.84823489 0.36230373 0.83971578 0.36252004 0.84463656 0.35339171
		 0.83731699 0.35432786 0.83986491 0.3451277 0.83416468 0.34654939 0.83102179 0.33917087
		 0.83631265 0.33774334 0.82946473 0.3319639 0.83456337 0.33062744 0.82818031 0.32486033
		 0.83282626 0.32320142 0.82667255 0.3173964 0.83198923 0.31510711 0.82542378 0.3106187
		 0.83061457 0.30804658 0.8213954 0.30469823 0.82485032 0.30171895 0.81769055 0.29932082
		 0.82107079 0.29682326 0.81392986 0.2940138 0.81776792 0.29118764 0.81015593 0.28909522
		 0.81483644 0.28592312 0.80255091 0.28015941 0.80862427 0.27535307 0.77636743 0.30648977
		 0.7736904 0.30584311 0.77096987 0.39264107 0.8025617 0.26725823 0.7970798 0.2765314
		 0.79412889 0.27586555 0.79743582 0.26537132 0.79475439 0.28566492 0.79823965 0.28728735
		 0.7922017 0.28550941 0.79116827 0.2939502 0.79365355 0.29417038 0.74737012 0.36354029
		 0.74808657 0.35676146 0.74870735 0.34989917 0.76276869 0.2890507 0.76552433 0.28225803
		 0.79024386 0.28557467 0.78907025 0.29369384 0.79127276 0.27653432 0.79185587 0.26729447
		 0.79029417 0.27671117 0.78902107 0.28556663 0.79047322 0.26797843 0.76381272 0.39959717
		 0.76779628 0.39907676 0.76941866 0.30473298 0.78219104 0.41024399 0.78268236 0.40410376
		 0.78770781 0.26917392 0.78662914 0.27706623 0.78670228 0.26366532 0.75517201 0.31612927
		 0.78541356 0.26900196 0.78641969 0.2636131 0.78009558 0.33462232 0.7794686 0.34103584
		 0.77549142 0.34723079 0.77887267 0.34772456 0.78512162 0.28533757 0.78772712 0.29359639
		 0.78680617 0.30114079 0.79017222 0.39764333 0.7872166 0.39771664 0.79109764 0.39184153
		 0.78005779 0.41043001 0.78055775 0.40434086 0.76367807 0.39312065 0.76773435 0.3928628
		 0.75070989 0.33612263 0.78757179 0.30860025 0.78743893 0.31562781 0.78759468 0.32261693
		 0.76393843 0.38667238 0.78990537 0.3159858 0.78983855 0.32295007 0.78990108 0.32968724
		 0.76761413 0.28978145 0.77010095 0.28283596 0.76554894 0.29675651 0.74412602 0.3631351
		 0.7415368 0.35603094 0.74478394 0.356354 0.74104577 0.36281753 0.7723465 0.29062736
		 0.7744388 0.28325069 0.79362547 0.3361187 0.79384059 0.34254408 0.79392332 0.34886873
		 0.74196118 0.34924519 0.74538571 0.34952521 0.79744673 0.34259385 0.79787427 0.34909439
		 0.79807568 0.35525084 0.79330164 0.40358591 0.76856327 0.37969428 0.7713607 0.38629425
		 0.76811796 0.38643122 0.76383877 0.3035332 0.80506873 0.36771846 0.80491841 0.36135978
		 0.80479652 0.37404084 0.81147128 0.37462187 0.81142586 0.36804104 0.81114709 0.38099051
		 0.81862962 0.38190591 0.8186236 0.37523508 0.81827259 0.38831675 0.82494581 0.38963181
		 0.82562262 0.38293529 0.82367927 0.39626491 0.83034366 0.39095497 0.82868087 0.39781088
		 0.82701671 0.4042117 0.83136517 0.38387781 0.83181435 0.37667775 0.82562298 0.37592912
		 0.83198929 0.36940014 0.82534158 0.36884081 0.81840682 0.36841297 0.82472754 0.36180604
		 0.81782085 0.36160016 0.81102431 0.36142594 0.81687891 0.35476768 0.81018734 0.35485715
		 0.80441731 0.35508633 0.80892372 0.34838182 0.80354631 0.3487854 0.80257237 0.34247565
		 0.77536768 0.38628209 0.77345151 0.41114736 0.76035488 0.31702816 0.76218152 0.3103292
		 0.79716176 0.33613586 0.79323047 0.32982451 0.79647249 0.32961941 0.79276609 0.32320786;
	setAttr ".uvst[0].uvsp[1750:1853]" 0.79569477 0.3232078 0.79256785 0.31635785
		 0.74246711 0.34228915 0.74608612 0.3424952 0.74956423 0.34298849 0.77071947 0.29770529
		 0.79017717 0.30893648 0.79057354 0.30163455 0.78817636 0.30128121 0.76021439 0.26016927
		 0.74269629 0.33526373 0.74680018 0.33545256 0.79306203 0.30196857 0.79265863 0.30930936
		 0.79567719 0.30234134 0.79539949 0.30969971 0.79537928 0.31656313 0.80079305 0.32953185
		 0.79977274 0.32316947 0.80174488 0.33601224 0.79044116 0.41506857 0.7967177 0.41483927
		 0.80625403 0.33555031 0.80519795 0.32917637 0.80749017 0.34199059 0.81415379 0.34135354
		 0.81270969 0.33477211 0.81567371 0.34800112 0.82229584 0.34757829 0.82060885 0.34065866
		 0.82371724 0.35473168 0.83030212 0.35457397 0.82841229 0.34712595 0.83156341 0.36204064
		 0.82610607 0.3399837 0.82461584 0.33296609 0.81897801 0.33389354 0.81757194 0.32734478
		 0.82317889 0.32618666 0.81150579 0.32836884 0.81045449 0.32209074 0.81629699 0.32100391
		 0.80426806 0.32290798 0.80356359 0.31677055 0.8096922 0.31613165 0.79907644 0.31680608
		 0.79903835 0.31023037 0.80009192 0.30358481 0.78308612 0.39816165 0.76433349 0.37979484
		 0.75650591 0.37859988 0.79627013 0.29480648 0.76468039 0.37309837 0.76897269 0.37308693
		 0.8061766 0.29306817 0.8027336 0.2978906 0.81046724 0.29718447 0.81468594 0.30207348
		 0.81766552 0.30744958 0.82004875 0.31334096 0.81515169 0.31497228 0.82150668 0.31964844
		 0.79694068 0.26083028 0.79342967 0.25542051 0.79092032 0.25132883 0.79074419 0.25133979
		 0.79061937 0.2513476 0.80274612 0.41567254 0.79830939 0.40924633 0.79186475 0.40942949
		 0.75046831 0.37766075 0.7697404 0.41146302 0.79183757 0.38575518 0.74267262 0.32830584
		 0.78449702 0.35479248 0.77483749 0.2987349 0.78614509 0.36113811 0.78409392 0.36116028
		 0.74709636 0.37034744 0.74377942 0.3699832 0.77624488 0.29141259 0.77281845 0.27567935
		 0.76877815 0.27543545 0.76150763 0.27442253 0.7537567 0.27283263 0.7570523 0.26642239
		 0.74985647 0.2638585 0.74634701 0.27041072 0.75347453 0.25766742 0.74316472 0.27726591
		 0.7404325 0.28441918 0.73824954 0.29170847 0.73673427 0.29904759 0.7359311 0.30647111
		 0.73573875 0.31390142 0.73616797 0.32124841 0.73680449 0.32838845 0.73737782 0.33531451
		 0.73773199 0.34218502 0.73778594 0.34900153 0.7376889 0.3556838 0.73751593 0.36248577
		 0.73735839 0.36936045 0.74072236 0.36967182;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 1807 ".vt";
	setAttr ".vt[0:165]"  9.91282749 76.014678955 17.31682968 -2.40182185 108.77761841 17.15032196
		 21.86359787 75.24794769 9.20214844 -8.27285099 68.89450073 16.63336945 -18.81711578 63.59994507 -8.6938324
		 7.18233299 109.45448303 15.63353729 -10.39671993 60.014259338 -12.011016846 11.94423199 77.21702576 16.75321198
		 11.60996342 79.16319275 17.052745819 9.75268269 78.71412659 17.59460831 7.95416355 78.26507568 17.66985321
		 8.58373451 73.50406647 17.27228546 12.19323826 75.18255615 16.46293259 -25.92239189 71.30802917 -1.92194366
		 -27.24685478 65.55207062 3.024303436 -26.68206787 68.77940369 -2.13253021 -1.33102798 110.33842468 17.19842529
		 -2.7627027 110.47038269 16.87691498 -3.81241083 108.39148712 16.90014648 -4.5005312 105.1764679 16.99153137
		 -2.77126765 105.2305603 17.21995544 -1.053269625 105.49032593 17.3252182 23.44739723 76.46770477 7.35931396
		 23.34361267 78.89431 7.16750336 21.68559456 78.17704773 9.19551086 19.84520149 77.69777679 10.61183167
		 19.085477829 73.69371796 11.97432709 20.74572182 71.32209778 10.69205093 23.7413826 74.021621704 7.44752502
		 -6.75914431 64.04826355 16.24837875 -5.47368908 70.44122314 16.96145248 -7.51396513 71.67732239 17.0075645447
		 -10.29784298 70.3510437 16.35400391 -10.86542988 68.31217194 15.94139099 -9.64384556 72.70158386 16.75753021
		 -19.2267952 66.37282562 -8.10548401 -16.273386 67.14627838 -8.53232574 -15.56736088 64.90847015 -9.036437988
		 -22.19429398 63.83284378 -7.91051102 -22.22764778 66.056045532 -7.77310181 -20.44634438 61.25095749 -9.1562767
		 -22.51303291 61.99871445 -8.15916824 -14.23468304 62.64809418 -9.82416916 -16.50670242 61.26601791 -9.42388535
		 -18.30707169 59.63618851 -9.90246201 8.30695152 109.076148987 15.094100952 7.7515626 110.99555206 15.21417999
		 6.41986132 110.6775589 15.8877182 6.63538933 108.12001038 15.93562317 8.41579247 107.049850464 15.26657867
		 4.51021719 110.30738068 16.70631409 -11.24002934 58.59860611 -11.68392563 -12.85422039 60.45768356 -10.68741226
		 -11.20896435 61.6666832 -11.54458237 -9.6769762 62.47727966 -12.3910675 -9.15732288 60.09734726 -12.65014267
		 -9.36550617 57.93038177 -12.59651184 -10.05766964 55.89974594 -12.46337509 -12.46435833 56.98908615 -11.3964119
		 -7.60507679 60.50873566 -13.34004974 -7.5094943 57.96980286 -13.41438293 -7.73689413 55.58000565 -13.38801193
		 -8.15106869 53.19628906 -13.39049911 -10.79037952 53.85906982 -12.39131927 -5.78003073 58.26634216 -14.043411255
		 -5.68330812 55.70177078 -14.14172745 -5.61036348 53.14313507 -14.29425049 -3.82015562 56.13170624 -14.72129059
		 -3.4571104 53.55595779 -14.94209671 -2.083548546 56.73309326 -15.11849213 -1.57874644 54.16732788 -15.37217712
		 -0.43024924 57.34752274 -15.28615189 0.13728753 54.82672119 -15.50896454 1.20921779 57.89273834 -15.18190002
		 1.72886038 55.38935089 -15.37142944 2.83593416 58.33970261 -14.85020065 3.32443237 55.84272003 -15.025993347
		 4.51309633 58.73751831 -14.38189697 5.028538227 56.24211502 -14.56579208 6.3080883 59.19108582 -13.90782166
		 6.8830452 56.69703674 -14.11601257 8.16425705 59.86634064 -13.50072098 8.81947041 57.39532471 -13.76745987
		 10.10468292 60.59627151 -13.078990936 10.82024574 58.1850853 -13.40619278 12.0010356903 61.39673615 -12.65517044
		 12.67981339 59.057353973 -13.02400589 13.84620857 62.13197327 -12.18769836 14.21006393 59.81127167 -12.54333496
		 15.64559937 62.40256119 -11.71032333 15.58928776 60.4212532 -11.86390305 17.22742462 62.35775757 -10.72189713
		 17.072803497 60.88629532 -10.72689438 18.58770943 62.3699646 -9.28500366 18.35804176 60.9913559 -9.29893494
		 19.615345 62.23487091 -7.42650604 19.54051018 60.72088623 -7.65758514 20.73129654 61.80514908 -5.45507431
		 20.79574203 60.17334366 -5.91083145 22.27754211 61.24205017 -3.67520905 22.32840157 59.44903946 -4.17947388
		 24.27673721 60.76454544 -2.21245956 24.34684753 58.77234268 -2.60044479 26.57532501 60.42220688 -0.97899628
		 27.042486191 57.36603165 -1.26034546 29.00018882751 60.11560822 0.062656403 30.25652122 57.38043594 0.17445374
		 29.17411041 60.22850418 1.83454895 28.27131081 62.69425583 0.48181534 28.51799583 62.45654297 1.90844727
		 28.33061218 61.82599258 3.099246979 27.83732796 64.54288483 1.95219421 27.33504295 63.45043182 4.43024445
		 26.77699661 65.84858704 4.59928131 26.093460083 65.10466766 5.83650208 26.39225006 68.1736145 4.86386871
		 24.91568565 66.47367096 7.024536133 25.88440323 70.48002625 4.67221069 23.64379692 67.84182739 8.20728683
		 24.11530495 71.37381744 7.27842712 22.39698601 69.25345612 9.30873108 26.46482658 71.15992737 2.76295471
		 25.95726013 73.43915558 3.19836426 25.43238068 75.64572144 3.57215118 24.47846603 73.40906525 1.61803436
		 23.95555115 75.61488342 2.044792175 23.41430664 77.75904846 2.43789673 24.89916611 77.757164 3.9254303
		 22.86035728 79.89054871 2.81507874 24.3338089 79.87753296 4.30390167 22.30699348 82.10047913 3.16492462
		 23.70158195 82.11778259 4.724617 23.066822052 81.42844391 7.10858917 22.98241806 84.45980835 5.17295074
		 22.55476952 83.96000671 7.20675659 21.28729057 83.49674988 8.6238327 21.65411949 80.97298431 8.71949005
		 19.57440186 82.97127533 9.71121979 19.89699936 80.60336304 9.95038605 18.13383865 82.67062378 11.39149475
		 18.29275894 80.44710541 11.33258057 18.21493912 78.13970184 11.80892944 17.76391983 75.54695892 12.95999908
		 16.57507515 80.37869263 12.88661194 16.71885109 78.41918182 13.059959412 16.74997711 76.34745789 13.76072693
		 15.11757469 78.66293335 14.46009827 15.47022247 76.91886139 14.71077728 13.5306263 78.48967743 15.70721436
		 14.043679237 76.55190277 15.6135025 14.93909454 80.15764618 14.37602997 13.29776001 79.75218201 15.79066086
		 14.72198296 82.14009094 14.43364716 12.98745155 81.69669342 15.83945465 11.33223915 81.28684235 17.16101837
		 12.72148705 83.74302673 15.86563873 11.095266342 83.45075989 17.15602112 9.21539688 83.37746429 17.64447784
		 9.44980526 81.049934387 17.67595673 7.24131727 83.37162781 17.62447357 7.43647337 80.94472504 17.68632507
		 9.00036048889 85.72659302 17.60107422 7.079442501 85.77825165 17.53538513 8.79601288 88.0912323 17.5345459
		 6.86528301 88.16821289 17.40840149 8.51516247 90.58120728 17.47640991;
	setAttr ".vt[166:331]" 6.49261856 90.63652802 17.25031281 8.099019051 93.30571747 17.42495728
		 6.025485039 93.058151245 17.067863464 7.61493015 95.88620758 17.29788971 5.56528282 95.34667969 16.86933899
		 7.013235092 98.2926178 16.95113373 5.12526846 97.66358948 16.67007446 6.56362009 100.75354004 16.37979889
		 4.70455456 100.44458008 16.52960968 6.41974115 103.046081543 15.98160553 4.46868181 102.98921967 16.53882599
		 6.55021095 105.18369293 15.93656158 4.54827118 105.48536682 16.66859436 8.19729519 102.99707031 15.46302032
		 8.28691864 104.98927307 15.33060455 9.70989895 102.76681519 14.84955597 9.71412849 104.84269714 14.70852661
		 9.65706635 106.91429138 14.55701447 10.80042648 104.55198669 13.70513916 10.62418556 106.70036316 13.61575317
		 10.38720894 109.029884338 13.5861969 9.38603592 109.099380493 14.41667175 10.16399193 111.47497559 13.82236481
		 8.92683029 111.32679749 14.56066895 11.37618256 108.91977692 12.71373749 11.42565727 111.46456909 13.025032043
		 12.45990944 108.79270935 11.90765381 12.56147194 111.37423706 12.18090057 13.54325676 108.72072601 11.037452698
		 13.49191666 111.29917908 11.27003479 14.4465313 108.88787842 9.87388611 14.29202271 111.27202606 10.14837646
		 15.2902565 108.99987793 8.52913666 15.056215286 111.27806854 8.56275177 15.97320747 108.85760498 7.024032593
		 15.64424324 111.28166199 6.94005585 15.89276123 108.72145844 5.78466797 15.72380829 111.39963531 6.004486084
		 15.8809166 108.79676819 4.43202209 15.74756432 111.52931213 5.0037994385 15.97767067 109.071090698 3.06300354
		 15.67093277 111.65388489 3.93038177 15.8616848 109.5877533 1.59371185 15.3684063 111.78690338 2.47168732
		 15.33601952 109.97568512 0.085067749 14.8643074 111.87644196 1.13266754 14.5383091 110.20065308 -1.25295258
		 14.0060806274 111.95066071 -0.42230988 13.49513054 110.30344391 -2.49909973 12.96093178 111.98314667 -1.70980835
		 12.27846718 110.33090973 -3.59954071 11.78684235 111.98659515 -2.82041931 10.88249969 110.3113327 -4.53443146
		 10.46097755 111.94703674 -3.77483368 9.35330582 110.24295044 -5.31887817 8.96199608 111.85053253 -4.56632996
		 7.73014355 110.13686371 -5.96189117 7.39560509 111.72651672 -5.24982452 6.037410736 110.031745911 -6.51613617
		 5.7530241 111.59010315 -5.84906006 4.32539654 109.95388031 -7.051223755 4.096393585 111.45746613 -6.3552475
		 2.57348967 109.83473206 -7.38358307 2.39096665 111.34040833 -6.70016479 0.81317508 109.68972015 -7.48983765
		 0.6880424 111.25819397 -6.91783905 -0.95031023 109.59374237 -7.54460907 -1.028213978 111.22431946 -7.012908936
		 -2.70258164 109.5486145 -7.52639008 -2.75417876 111.19993591 -6.96146393 -4.41228485 109.45397186 -7.26805878
		 -4.46015549 111.14220428 -6.71134186 -6.037541866 109.25521851 -6.69756317 -6.097392559 111.01990509 -6.22363281
		 -7.61794329 109.053955078 -6.048072815 -7.62815046 110.8420639 -5.57116699 -9.14518738 108.87471008 -5.38108063
		 -9.035764694 110.63702393 -4.80786133 -10.58049011 108.74568939 -4.70304108 -10.30000305 110.43791962 -3.96911621
		 -11.83423615 108.61068726 -3.90101624 -11.44708633 110.26887512 -3.089935303 -12.89148712 108.37088013 -2.94458771
		 -12.47629356 110.1463623 -2.15834808 -13.79467773 107.97458649 -1.94191742 -13.38150024 110.03527832 -1.14517212
		 -14.48563576 107.68729401 -0.98220062 -14.034900665 109.96954346 -0.30066681 -15.00014686584 107.56092834 0.034996033
		 -14.60002518 109.91650391 0.53379059 -15.55179787 107.51711273 0.98581696 -15.099451065 109.85185242 1.38841248
		 -16.25399208 107.63681793 1.80832672 -15.51691628 109.77846527 2.18534851 -16.18379402 107.50283813 3.46157074
		 -15.4554882 109.64880371 3.65975952 -15.98246956 107.37699127 5.10385895 -15.32077599 109.49423981 5.24118042
		 -15.63333893 107.23944855 6.73274994 -15.043106079 109.32485962 6.80954742 -15.19564629 107.15154266 8.33525085
		 -14.62048531 109.18056488 8.31060028 -14.54423332 107.12528229 9.85150909 -14.0070495605 109.10016632 9.72781372
		 -13.65418625 107.17671204 11.23321533 -13.22599411 109.10114288 11.058120728 -12.61205864 107.31240082 12.53032684
		 -12.2640152 109.21577454 12.26442719 -11.42815971 107.4967804 13.71181488 -11.10695839 109.4654541 13.35543823
		 -10.032684326 107.65341187 14.68133545 -9.80250168 109.82929993 14.28755188 -8.52679443 107.78709412 15.36060333
		 -8.27786636 110.24746704 15.079734802 -6.98714304 107.88883209 15.92527008 -6.53385258 110.56040192 15.78686523
		 -5.48757219 107.86560059 16.46299744 -4.68191004 110.43458557 16.38050079 -6.10615683 105.20890808 16.50073242
		 -7.59847021 105.23857117 15.93602753 -8.31552792 102.72109222 15.78572083 -6.6969533 102.65948486 16.41487885
		 -9.12939644 105.30949402 15.46670532 -9.88271809 102.95809937 15.49834442 -10.51565647 100.80427551 15.43835449
		 -8.96736622 100.44891357 15.6108551 -10.62762451 105.43514252 14.88365173 -11.3152914 103.28945923 14.9631958
		 -11.85794926 101.12075806 14.9577179 -12.40212345 98.92449188 15.086517334 -11.078570366 98.52223969 15.426651
		 -12.4599638 103.33829498 14.0063781738 -12.89875317 101.18753815 14.080970764 -13.40302181 99.09690094 14.2318573
		 -13.93264771 96.83696747 14.39754486 -12.91898918 96.62795258 15.096343994 -13.80582523 101.11432648 12.95883942
		 -14.21772766 99.033966064 13.15869904 -14.69412994 96.87158203 13.36845398 -15.13408089 94.62091064 13.4233551
		 -14.46214867 94.50070953 14.5078125 -14.9497261 98.87508392 11.8290863 -15.1883297 96.78123474 12.0086898804
		 -15.48799324 94.62149811 12.046676636 -15.91388512 92.26069641 12.0077972412 -15.56321716 92.085731506 13.39060211
		 -15.78420067 96.76282501 10.025436401 -16.010322571 94.71222687 10.088050842 -16.43801117 92.48356628 10.086708069
		 -17.093206406 90.13843536 10.058502197 -16.50250816 89.80603027 11.9879837 -17.056936264 94.91203308 7.93505859
		 -17.58236122 92.79798126 7.91043091 -18.27682686 90.51243591 7.92897034 -18.99589157 88.21028137 7.97425842
		 -17.84078979 87.82579041 10.054443359 -18.7564106 93.10811615 5.97496033 -19.47006416 90.8103714 6.019248962
		 -20.17300606 88.42173004 6.075119019 -20.890728 85.99208069 6.15398407 -19.72763252 85.87199402 8.0287323
		 -20.26892853 90.92760468 4.26570892 -20.91008186 88.45191193 4.23961639 -21.57835007 85.95100403 4.2230072
		 -22.25048447 83.4318161 4.20352936 -21.61613274 83.53231812 6.21820831;
	setAttr ".vt[332:497]" -20.75007439 88.36116791 2.22177887 -21.38465118 85.90384674 2.051109314
		 -22.1291256 83.41190338 1.86977386 -22.97751236 80.74717712 1.76285553 -22.98922348 80.77500153 4.23123169
		 -20.7155056 85.99902344 -0.30879211 -21.65349388 83.50978088 -0.62159729 -22.69275284 80.89485168 -0.95469666
		 -23.77439308 78.038490295 -1.29574585 -23.92794418 77.84909821 1.87628937 -21.092674255 83.51628876 -2.52307129
		 -22.037210464 80.81273651 -2.83698273 -22.96923637 78.0048751831 -3.241745 -23.8578167 74.95972443 -3.70799255
		 -24.83754349 74.87284851 -1.61746216 -21.22024155 80.66036224 -4.48045349 -22.015262604 77.85502625 -4.91657257
		 -22.78608513 74.89041901 -5.41968536 -23.45531273 71.80793762 -5.88928986 -24.72826004 71.7961731 -4.1046524
		 -20.58733559 77.49534607 -6.10930634 -21.15024757 74.50980377 -6.51927948 -21.66531944 71.52348328 -6.98989105
		 -22.053014755 68.70529175 -7.42324066 -24.098596573 68.82975006 -6.28707886 -18.99678993 74.33647156 -6.86094666
		 -19.310709 71.424263 -7.25100708 -19.37318993 68.78726196 -7.63824463 -16.73603058 72.03477478 -7.76686096
		 -16.65821838 69.49597168 -8.16972351 -14.54822731 73.027153015 -9.27213287 -14.38240147 70.59686279 -9.61148834
		 -13.92468929 68.25740051 -9.92747498 -13.2452879 66.074829102 -10.32321167 -12.20652962 71.58362579 -10.98046112
		 -11.79299927 69.25209045 -11.24867249 -11.18688107 67.019943237 -11.56746674 -10.45418835 64.77078247 -11.97647095
		 -12.29697704 63.88486099 -10.89145279 -9.61968803 70.031600952 -12.23472595 -9.1544075 67.73628998 -12.49635315
		 -8.58107758 65.42299652 -12.81053925 -8.016753197 63.04359436 -13.12882996 -7.13541031 68.28352356 -13.12886047
		 -6.70030546 65.95043945 -13.39547729 -6.2811141 63.51314545 -13.6759758 -5.92322874 60.95154572 -13.93386078
		 -4.82907248 66.4315567 -13.76668549 -4.70503807 63.82564545 -13.97579956 -4.36209106 61.34493256 -14.30080414
		 -4.089897633 58.76226044 -14.55587769 -3.00031399727 64.32923126 -14.17690277 -2.73157883 61.88674927 -14.57788086
		 -2.44792032 59.34083557 -14.92071533 -1.10610998 62.40943527 -14.63594437 -0.81339616 59.91323471 -15.05865097
		 0.51426423 62.86881256 -14.53778839 0.82023197 60.41835785 -14.97516632 2.16816282 63.25154877 -14.33152771
		 2.46092677 60.82820511 -14.66152573 3.62973619 63.7627182 -13.99632263 4.12485552 61.18897629 -14.16340256
		 5.5031147 64.11915588 -13.49423981 5.79687595 61.74300766 -13.7297554 7.48029852 64.59146118 -12.97776794
		 7.73237181 62.29306793 -13.23925018 9.5616951 65.14263916 -12.46484375 9.72691917 62.97407532 -12.76262283
		 11.81545639 65.68338776 -11.92932129 11.79521179 63.71588898 -12.28557587 14.19564247 66.10308075 -11.43096924
		 14.076656342 64.24324036 -11.84052277 16.27960396 66.32707977 -10.95225525 16.16031837 64.376297 -11.4175415
		 17.85416603 66.38222504 -10.12043762 17.78574371 64.29747009 -10.55606079 18.86190605 66.18269348 -8.68975067
		 18.89063454 64.19734192 -9.11283112 19.45455551 65.77663422 -6.73045349 19.59709167 63.95654678 -7.12031937
		 20.57124329 65.38995361 -4.66963196 20.57991219 63.53678894 -5.0028381348 22.16688538 65.092979431 -2.93626404
		 22.16210365 63.1110878 -3.21574783 23.9853363 64.84939575 -1.47954559 24.12941742 62.78434372 -1.81971359
		 25.93118286 64.74546814 -0.2273941 26.25160027 62.64766312 -0.63850403 27.77488136 64.68241882 1.029964447
		 25.65536308 66.82941437 0.19831848 27.35063171 66.71839905 1.63574219 25.36120987 68.97231293 0.66140747
		 26.92265701 68.89509583 2.2337265 24.96170616 71.16327667 1.15213776 23.68367004 69.15434265 -0.82944489
		 23.37514687 71.32003021 -0.3967514 22.94867706 73.47835541 0.066802979 21.7912674 71.43029022 -1.95165253
		 21.42956734 73.58594513 -1.52379608 21.022083282 75.72663879 -1.12679291 22.45875359 75.64163208 0.50436401
		 20.61284637 77.87197876 -0.78297424 21.93763351 77.77708435 0.90792084 20.26485062 80.0076904297 -0.51274872
		 21.46187592 79.91392517 1.2420578 19.96543121 82.19944763 -0.30084991 21.0089912415 82.10869598 1.52394867
		 19.647686 84.48631287 -0.10662842 20.56204987 84.39884186 1.76646423 21.71080017 84.3907547 3.50647736
		 20.055288315 86.74440002 2.0018386841 21.037193298 86.72429657 3.84724426 22.1886692 86.84715271 5.61660004
		 20.31952858 89.066970825 4.13784027 21.33419418 89.21179199 6.015808105 20.95715904 88.90428925 7.75861359
		 21.78189087 86.46647644 7.41848755 19.81035995 88.29135132 8.98064423 20.65003395 85.95607758 8.7157135
		 18.32118988 87.62361145 10.050765991 19.064235687 85.30528259 9.75341797 17.063756943 87.21033478 11.73618317
		 17.69411278 84.9087677 11.51507568 15.53356552 86.79480743 13.22389984 16.11847305 84.56454468 13.11906433
		 16.47474289 82.45779419 12.98731232 14.40774727 84.19108582 14.47734833 13.98731613 86.36552429 14.56534576
		 12.48240852 85.86662292 15.91862488 13.42853546 88.70404053 14.74004364 12.20367622 88.098007202 16.10787964
		 10.68554688 87.93029785 17.1787262 10.91224289 85.64987183 17.14658356 11.77536964 90.56988525 16.38461304
		 10.37652016 90.43473816 17.21770477 11.29355621 93.36535645 16.63570404 9.89692307 93.26899719 17.33235931
		 10.68058586 96.088874817 16.57590485 9.28646755 96.083351135 17.25608063 10.068217278 98.63352966 15.98519897
		 8.69837189 98.69651794 16.75431824 9.74601078 100.80236816 15.27954102 8.29287243 100.98368073 16.021217346
		 10.94393539 98.31455231 14.64847565 10.75351238 100.3862915 14.14672089 10.79837322 102.39330292 13.84287262
		 11.41072369 100.032241821 12.74704742 11.41784382 102.099372864 12.50411987 11.40835094 104.30631256 12.45548248
		 12.48178768 101.89888763 11.46998596 12.40749645 104.13961792 11.41407013 12.40142822 106.39035034 11.60108948
		 11.3425808 106.51168823 12.50657654 13.75547123 104.028892517 10.72301483 13.63716888 106.32408142 10.81223297
		 14.81740475 104.15142822 9.51857758 14.67109871 106.45778656 9.59662628 15.97843838 104.33013153 8.46116638
		 15.61806488 106.56790161 8.45304108 16.60447502 104.32409668 7.11734772 16.29137039 106.49514771 7.092636108
		 16.090600967 104.2315979 5.37073517 15.98643112 106.30644226 5.57982635 15.89914608 104.51668549 3.4761734
		 15.93544006 106.45832062 3.86765289 16.2162838 104.92455292 1.48719025;
	setAttr ".vt[498:663]" 16.20485497 106.92809296 2.076835632 16.21937943 105.15590668 -0.2762146
		 16.18639183 107.39498901 0.44705963 15.60918522 105.3596344 -1.86605835 15.66015625 107.71702576 -1.043228149
		 14.68657017 105.63890839 -3.31794739 14.82113838 107.97425079 -2.38678741 13.62555218 105.95135498 -4.62523651
		 13.79156303 108.22585297 -3.59197235 12.40329552 106.2100296 -5.67982483 12.51892853 108.42062378 -4.59239197
		 11.074197769 106.40897369 -6.49051666 11.09192276 108.50374603 -5.45641327 9.56509972 106.59763336 -7.14933014
		 9.55749512 108.51690674 -6.19122314 7.87086535 106.67436218 -7.53973389 7.88932419 108.46175385 -6.72286224
		 6.1784091 106.72386932 -7.98420715 6.16912222 108.40271759 -7.21265411 4.51345301 106.84471893 -8.67925262
		 4.45833731 108.41201782 -7.83431244 2.7592411 106.81732178 -9.053375244 2.69970703 108.31471252 -8.18064117
		 0.97343493 106.56887054 -8.8923111 0.91325641 108.092781067 -8.12792969 -0.84289575 106.39343262 -8.76793671
		 -0.88645983 107.95794678 -8.10359955 -2.6633935 106.36778259 -8.87754822 -2.68494868 107.93372345 -8.18090057
		 -4.41084528 106.22383118 -8.61676025 -4.42984104 107.83004761 -7.95720673 -6.0069556236 105.90447235 -7.88959503
		 -6.036882401 107.56828308 -7.27838135 -7.57602978 105.61421967 -7.29706573 -7.60654306 107.31229401 -6.60080719
		 -9.23760414 105.34651184 -6.80390167 -9.23101044 107.1021347 -6.032325745 -10.77783108 104.9491806 -6.26622772
		 -10.7628231 106.88694763 -5.4551239 -12.080647469 104.34774017 -5.53253937 -12.10008621 106.61566925 -4.71657562
		 -13.041077614 103.84573364 -4.55185699 -13.093109131 106.26015472 -3.82909393 -13.98925114 103.58274841 -3.52768707
		 -13.93477631 105.84783936 -2.85095978 -14.87971592 103.39091492 -2.24842834 -14.74488926 105.51670074 -1.66899872
		 -15.32093334 103.18610382 -0.8894577 -15.21882725 105.30059052 -0.45228577 -16.1615181 103.14086914 0.26725769
		 -15.89407444 105.25952148 0.61599731 -17.40512085 103.31352234 1.1910553 -16.90807152 105.45285034 1.4603653
		 -17.44109726 103.3116684 2.90532684 -16.85535431 105.38426971 3.18357849 -17.077455521 103.21246338 4.62828827
		 -16.59744835 105.27453613 4.8903656 -16.54880905 103.053100586 6.37239838 -16.16724014 105.13420105 6.59070587
		 -15.97926807 102.95126343 8.17008209 -15.71605778 105.060699463 8.3000946 -15.35437679 102.95508575 9.92279816
		 -15.043369293 105.069709778 9.92678833 -14.4265852 103.054977417 11.48376465 -14.072378159 105.14866638 11.36933136
		 -13.42571545 103.20347595 12.8161087 -13.036205292 105.30284882 12.69548035 -11.95790482 105.45172119 13.90999603
		 -14.69780254 100.96697235 11.61747742 -15.4655838 100.85076141 9.88382721 -15.61887169 98.78676605 9.94815063
		 -16.16624641 100.89543152 8.040969849 -16.43117332 98.85774994 7.98365021 -16.70829201 96.87761688 7.96459198
		 -17.24844742 99.046485901 6.039978027 -17.67119789 97.088729858 5.97297668 -18.13216972 95.14632416 5.93467712
		 -18.47609138 97.25923157 4.25383759 -18.94363594 95.2985611 4.22524261 -19.58752441 93.27285004 4.25778961
		 -19.05664444 95.23589325 2.43982697 -19.56047249 93.13591003 2.35914612 -20.13442802 90.78865814 2.31446838
		 -18.82007599 93.024024963 0.43074799 -19.29956627 90.69692993 0.22143555 -19.9261055 88.38289642 -0.026542664
		 -18.66341782 90.95584106 -1.69067383 -19.35194969 88.64385223 -2.0051727295 -20.17559624 86.13542175 -2.28360748
		 -18.58065224 88.74478912 -3.60297394 -19.48361015 86.16252899 -3.82585144 -20.3668766 83.42069244 -4.1188736
		 -18.41790962 85.86595154 -4.97351074 -19.24002266 83.10673523 -5.27731323 -19.94446945 80.28363037 -5.66262054
		 -17.65689087 82.54833984 -5.9295578 -18.22107315 79.80194092 -6.21911621 -18.60665703 77.088630676 -6.5128479
		 -16.1801796 79.92266846 -6.98458099 -16.3594532 77.24559784 -7.16191101 -16.58454132 74.63833618 -7.40371704
		 -14.53635216 77.97284698 -8.72992706 -14.56375313 75.49668121 -8.95824432 -12.49342537 78.74804688 -10.10451508
		 -12.5149765 76.36877441 -10.42920685 -12.42893028 73.96533203 -10.70578003 -10.16803169 77.061195374 -11.2143631
		 -10.13142395 74.73156738 -11.59939575 -9.96925163 72.382164 -11.96435547 -7.88685083 75.33491516 -12.2699585
		 -7.77677774 72.99901581 -12.5965271 -7.51499844 70.62503815 -12.87334442 -5.69094229 73.49084473 -13.07131958
		 -5.47204351 71.16332245 -13.29456329 -5.16027832 68.80469513 -13.52193451 -3.46984816 71.63317108 -13.36677551
		 -3.22663665 69.31239319 -13.60519409 -2.95686984 66.95898438 -13.91607666 -1.36715829 69.75816345 -13.40340424
		 -1.59212148 67.11275482 -13.71079254 -1.36208904 64.80917358 -14.14781952 0.062118765 67.51210785 -13.53988647
		 0.26685655 65.22720337 -14.022636414 1.35287035 68.16764832 -13.48535156 1.92615366 65.57820892 -13.87843323
		 3.18010259 68.43388367 -13.38404083 3.3929379 66.12772369 -13.69709778 5.086585045 68.64657593 -13.006111145
		 5.28495789 66.40480042 -13.25046539 7.098240852 68.9155426 -12.45537567 7.28603411 66.77485657 -12.71888733
		 9.24627876 69.24425507 -11.83599854 9.41911125 67.20162201 -12.15882874 11.52227592 69.587677 -11.21138
		 11.72561646 67.61965179 -11.57280731 13.82607841 69.94462585 -10.66506958 14.086429596 67.97668457 -11.04044342
		 15.79528427 70.23288727 -10.13276672 16.086011887 68.27065277 -10.53091431 17.36318398 70.30152893 -9.20970917
		 17.61429977 68.36743164 -9.62461853 18.4296093 70.063072205 -7.7118988 18.60962296 68.11293793 -8.14981842
		 19.27802849 69.71677399 -5.94860077 19.37417984 67.71488953 -6.34843445 20.54472733 69.43412781 -4.056030273
		 20.6235981 67.37171173 -4.41485596 22.040782928 69.2638092 -2.3542099 22.16689682 67.14775085 -2.68740082
		 23.86590004 66.98626709 -1.18351746 20.34182549 71.55990601 -3.644104 19.13279915 71.7850647 -5.513237
		 18.92904472 73.92681122 -5.15673065 20.073627472 73.74098206 -3.26156616 18.72359467 76.099998474 -4.8555069
		 19.76368523 75.90769958 -2.91498566 18.52682304 78.2279129 -4.60023499 19.50318909 78.034934998 -2.64135742
		 18.34088516 80.30199432 -4.35777283 19.26413727 80.15415192 -2.40843964 18.14765739 82.41163635 -4.12957764
		 19.04151535 82.32290649 -2.20207214 17.93427849 84.59777832 -3.91296387 18.7994709 84.56044769 -2.0042953491
		 17.69275475 86.8347168 -3.72674561 18.5352993 86.86954498 -1.82197571;
	setAttr ".vt[664:829]" 19.30009651 86.83089447 0.07408905 18.23282051 89.19707489 -1.69602203
		 18.90258408 89.17435455 0.23296356 19.47012329 89.082298279 2.21270752 18.38851929 91.46635437 0.3321228
		 18.84410858 91.36013794 2.36828613 19.54910088 91.32133484 4.38334656 18.10079002 93.49510193 2.48777008
		 18.77484322 93.4644928 4.56168365 19.68348694 93.56912231 6.59909821 20.4920063 91.43958282 6.34751129
		 19.22739983 93.26215363 8.2226944 20.045665741 91.12744904 8.0074081421 18.031053543 92.71380615 9.33164215
		 18.87743378 90.53830719 9.18112946 16.62814331 92.16658783 10.58055115 17.49596405 89.94295502 10.36057281
		 15.27122116 91.80331421 12.10699463 16.22531319 89.55889893 11.9613266 13.71073532 91.47110748 13.36985779
		 14.66273689 89.11021423 13.31816101 12.76446533 91.22416687 14.98911285 12.84070015 93.80324554 13.33708954
		 12.070812225 93.82791901 15.13861847 12.1442585 95.83703613 13.2279892 11.44426537 96.10105133 15.066047668
		 11.58159637 97.9447403 13.035858154 13.59641838 95.89777374 12.014198303 12.96920776 97.88058472 11.88806915
		 12.60826492 99.87140656 11.65250397 14.58455849 98.044273376 10.95013428 14.14398384 99.92932892 10.84754944
		 13.88685131 101.86954498 10.75131989 15.46952057 100.11637878 9.61532593 15.096510887 102.038215637 9.55253601
		 16.76085281 100.39175415 8.51715851 16.37033463 102.28186798 8.49085999 17.32197189 100.4892807 7.071533203
		 16.93869209 102.32224274 7.11000061 16.53610992 100.43315887 5.0069732666 16.24957657 102.30147552 5.20582581
		 16.18615532 100.7565918 2.88794708 15.95175457 102.63275909 3.19673157 16.39876556 101.049987793 0.94835663
		 16.24524117 102.95113373 1.19728851 16.22953224 101.20111847 -1.019714355 16.19649887 103.10196686 -0.69763947
		 15.66234207 101.396698 -2.91307068 15.59905529 103.30423737 -2.4610672 14.78186607 101.61400604 -4.64135742
		 14.6357069 103.55947876 -4.065887451 13.57917786 101.64873505 -6.10357666 13.48941898 103.75315857 -5.47541046
		 12.17463493 101.63957214 -7.1842804 12.22767735 103.89302826 -6.5838623 10.69728851 101.89006805 -8.14730835
		 10.90148067 104.14758301 -7.46781158 9.1891489 102.42691803 -8.93273926 9.40301418 104.55125427 -8.13824463
		 7.63448858 102.8094635 -9.40690613 7.74972105 104.79018402 -8.4478302 6.04062891 103.034194946 -9.79756165
		 6.12926674 104.96388245 -8.89559174 4.45552874 103.19509125 -10.15535736 4.51988268 105.14186096 -9.5137558
		 2.75632668 103.21286011 -10.33769226 2.77808881 105.1333313 -9.81693268 0.99791098 103.1179657 -10.32422638
		 0.99082905 104.9391861 -9.67331696 -0.78219986 103.009475708 -10.28232574 -0.80949163 104.77720642 -9.54608154
		 -2.60010862 102.92620087 -10.28739929 -2.62687635 104.73468018 -9.63045502 -4.36639833 102.74824524 -10.086555481
		 -4.40086174 104.57836914 -9.3888855 -5.98082161 102.42055511 -9.62622833 -5.99478531 104.22293854 -8.71630096
		 -7.51012278 102.033233643 -9.1990509 -7.54206562 103.88636017 -8.18398285 -8.97838593 101.57600403 -8.76673126
		 -9.11632442 103.5192337 -7.74778748 -10.39618492 100.89073944 -8.054359436 -10.60265827 102.92887878 -7.19857788
		 -11.64860249 100.079673767 -6.73809814 -11.83361244 102.12038422 -6.21621704 -12.98665714 99.57444 -5.47599792
		 -12.97664452 101.56650543 -5.054130554 -14.34687138 99.44965363 -4.49768066 -14.15492249 101.44143677 -4.014862061
		 -15.15090466 99.2990036 -3.22963715 -14.98281097 101.32211304 -2.74531555 -15.75916767 99.12206268 -1.8052063
		 -15.50286674 101.12954712 -1.3507309 -16.84479332 99.091323853 -0.47575378 -16.47805977 101.074005127 -0.10663605
		 -18.027992249 99.1608429 0.84320068 -17.77062607 101.21113586 0.98717499 -18.34610367 99.240242 2.59696198
		 -17.90924644 101.27250671 2.69641113 -18.0042266846 99.24365234 4.29766846 -17.53072929 101.21932983 4.41578674
		 -16.87428665 101.033821106 6.17476654 -18.69911575 97.22267914 2.52088165 -18.24233818 97.15718079 0.72460938
		 -18.48220062 95.16834259 0.5963974 -17.20765114 97.15750122 -0.79798889 -17.62486839 95.22751617 -1.10683441
		 -18.11296272 93.19863892 -1.39707184 -16.56305313 95.26914215 -2.66249847 -17.12076569 93.27379608 -3.057189941
		 -17.7896595 91.066085815 -3.39163971 -15.86254311 93.20314026 -4.40440369 -16.55335426 90.77085876 -4.66977692
		 -17.44987297 88.33773041 -4.8234024 -15.44392395 90.67177582 -5.8616333 -16.090431213 87.93543243 -5.77935791
		 -16.88340378 85.28312683 -5.74630737 -14.88133049 88.015838623 -7.12724304 -15.3674469 85.21269989 -6.92939758
		 -15.89502907 82.4595871 -6.86225128 -13.88568687 85.50809479 -8.38453674 -14.29971886 82.92243195 -8.4463501
		 -14.49224854 80.46360016 -8.55482483 -12.20270348 83.39930725 -9.45779419 -12.41237068 81.081253052 -9.76698303
		 -9.92868996 83.90999603 -10.16436005 -10.038408279 81.61607361 -10.46710205 -10.11976051 79.36587524 -10.83087158
		 -7.86243582 82.19361877 -11.41846466 -7.86975145 79.90067291 -11.64399719 -7.89115477 77.63576508 -11.92853546
		 -5.74798107 80.44529724 -12.32816315 -5.75840092 78.12934875 -12.59789276 -5.78014421 75.81770325 -12.83540344
		 -3.73559523 78.56421661 -12.61871338 -3.7237854 76.22357941 -12.9029007 -3.64580345 73.92671204 -13.13819885
		 -2.17921805 76.81253815 -12.41338348 -1.75272715 74.32793427 -12.78177643 -1.58001554 72.053161621 -13.077575684
		 -0.42954594 74.91727448 -12.34589386 -0.26969588 72.72562408 -12.71157837 -0.12824883 69.76565552 -13.10748291
		 0.98666143 72.73134613 -12.60497284 1.12540996 70.46852112 -13.038208008 2.77708483 72.93315125 -12.58472443
		 2.91812682 70.69838715 -13.017982483 4.69227839 73.061676025 -12.4324646 4.87274981 70.85258484 -12.74478912
		 6.72633362 73.20052338 -11.9556427 6.91501141 71.062217712 -12.19582367 8.85588837 73.39707947 -11.29360962
		 9.050962448 71.31555939 -11.5421524 11.047294617 73.63510895 -10.57701874 11.28779411 71.60840607 -10.87574005
		 13.27382088 73.9371109 -9.9799881 13.53981018 71.93942261 -10.30495453 15.28377151 74.19818878 -9.44800568
		 15.53119659 72.21217346 -9.78981018 16.91871643 74.2677536 -8.50493622 17.13606834 72.26377869 -8.83385468
		 18.040714264 74.13726044 -6.99874115 18.23125076 72.066970825 -7.32570648 16.70853043 76.32707214 -8.23344421
		 17.83870125 76.24794006 -6.72163391 16.47814178 78.412323 -7.98162079;
	setAttr ".vt[830:995]" 17.64199257 78.35932922 -6.47498322 16.26368141 80.49064636 -7.78176117
		 17.45397377 80.43950653 -6.24628448 15.99973869 82.58089447 -7.57142639 17.24140167 82.52474976 -6.016494751
		 15.72631454 84.70812988 -7.38487244 17.019702911 84.65833282 -5.80141449 15.4163475 86.89826202 -7.20405579
		 16.7638073 86.86088562 -5.61535645 15.12893677 89.13141632 -7.070075989 16.50193405 89.10826111 -5.46704102
		 17.43114662 89.095832825 -3.60385895 16.23759651 91.37142181 -5.40058136 17.13640404 91.40774536 -3.5615387
		 17.87353516 91.48184204 -1.66455078 16.78552055 93.71324158 -3.5847702 17.37613869 93.73440552 -1.64575958
		 17.77368927 93.64523315 0.39563751 16.91985512 95.64821625 -1.5959549 17.23946571 95.51703644 0.45861053
		 17.41874313 95.32498169 2.56945038 16.8492794 97.33441162 0.554039 16.86879349 97.091362 2.63665009
		 17.39831161 96.98783875 4.79602051 18.036413193 95.27602386 4.69455719 18.31126213 97.088996887 6.91879272
		 18.95225143 95.38874054 6.78585052 17.82382011 96.90673065 8.50403595 18.5160656 95.17396545 8.37343597
		 16.50800705 96.48025513 9.50487518 17.25580215 94.71012115 9.43373108 15.1305542 96.15597534 10.84305573
		 15.82424068 94.28157043 10.70561218 14.37230301 93.96083832 12.091659546 15.90433693 98.26672363 9.59745026
		 17.24727249 98.61701202 8.53644562 17.77268982 98.77828217 7.0089492798 16.8979969 98.69960785 4.88108826
		 16.49267769 98.89894104 2.70119476 16.56762314 99.16148376 0.72107697 16.54863548 97.49917603 -1.48075867
		 16.31428719 99.34151459 -1.28503418 16.035663605 97.61805725 -3.47096252 15.79291439 99.51557159 -3.25280762
		 15.26565552 97.68275452 -5.26032257 15.011490822 99.6622467 -5.038574219 13.98575974 97.59473419 -6.66226959
		 13.75699329 99.61381531 -6.45204926 12.31855965 97.50406647 -7.71778107 12.1999197 99.5546875 -7.50283051
		 10.65426254 97.65155029 -8.76643372 10.60652065 99.75650787 -8.52014923 9.03722477 97.98174286 -9.7729187
		 9.028226852 100.19480896 -9.47023773 7.43215179 98.27869415 -10.43025208 7.51896572 100.63168335 -10.09324646
		 5.87549734 98.47335052 -10.70977783 6.0067620277 100.8947525 -10.40983582 4.3322072 98.65312195 -10.84200287
		 4.40894318 101.035522461 -10.55479431 2.69562459 98.7618103 -11.018875122 2.70825672 101.076377869 -10.70998383
		 0.96083063 98.76569366 -11.15527344 0.98771298 101.077033997 -10.89376068 -0.74982864 98.69178772 -11.0078353882
		 -0.77504897 100.99040222 -10.84964752 -2.42475748 98.48767853 -10.72344208 -2.50033641 100.82050323 -10.61299896
		 -4.083935738 98.16256714 -10.51865387 -4.18909454 100.55953979 -10.41461182 -5.7306385 97.75834656 -10.34731293
		 -5.79412746 100.18788147 -10.17989349 -7.35538483 97.33209991 -10.11534119 -7.35179758 99.75948334 -9.85197449
		 -8.93437099 96.87376404 -9.62598419 -8.87315941 99.29493713 -9.40591431 -10.38542747 96.44829559 -8.52584839
		 -10.29132557 98.72943878 -8.47679138 -11.81795502 96.10294342 -7.21644592 -11.59210873 98.12533569 -7.054420471
		 -13.47472954 95.85899353 -6.39898682 -13.15172482 97.76316071 -5.93380737 -14.72957611 95.59866333 -5.43701935
		 -14.54789257 97.57933807 -5.029960632 -15.49580002 95.33087158 -4.080764771 -15.29297543 97.3182373 -3.68729401
		 -16.11821556 97.17746735 -2.26355743 -15.014598846 93.40219116 -5.75883484 -13.89062691 93.72113037 -6.8106842
		 -14.37083626 90.93432617 -7.12905121 -12.25731087 93.9173584 -7.50301361 -12.80853271 91.251091 -7.89816284
		 -13.37666702 88.32762146 -8.24895477 -11.02929306 91.49284363 -8.58425903 -11.48260689 88.63652039 -8.88508606
		 -11.87885284 85.88972473 -9.16048431 -9.69291115 89.049926758 -9.81453705 -9.84740448 86.33760834 -9.97939301
		 -7.88315916 89.65506744 -10.72723389 -7.98330736 87.028549194 -10.99500275 -7.91813612 84.5391922 -11.22770691
		 -5.99241018 87.70820618 -11.23123169 -5.95710802 85.2600708 -11.64360809 -5.85211611 82.91841125 -12.0097122192
		 -4.0065040588 85.80202484 -11.32775879 -3.91936946 83.48205566 -11.7697525 -3.9455452 80.9963913 -12.16014099
		 -2.27559066 83.52828979 -11.23001099 -2.25396538 81.30451202 -11.66681671 -2.22652006 79.065101624 -12.067749023
		 -0.66187513 81.52610779 -11.27413177 -0.6169861 79.3314209 -11.64205933 -0.55273122 77.13100433 -11.99885559
		 0.96285146 79.52659607 -11.44151306 1.12294292 77.3576889 -11.78057861 1.19073236 75.18935394 -12.16189575
		 2.76568604 77.48933411 -11.7906189 2.62279224 75.13521576 -12.20639038 4.39532661 77.40037537 -11.87752533
		 4.54539442 75.24702454 -12.14718628 6.42210674 77.4426651 -11.60446167 6.56546068 75.32900238 -11.75159454
		 8.51182461 77.53580475 -10.98332214 8.67173767 75.46564484 -11.10488129 10.62361908 77.67828369 -10.18546295
		 10.82621384 75.65829468 -10.34387207 12.77760124 77.96118164 -9.4981308 13.023096085 75.94333649 -9.70470428
		 14.80221939 78.26165771 -8.91418457 15.048377991 76.21356201 -9.14871216 12.52240372 79.99136353 -9.3416748
		 14.54761696 80.30287933 -8.71955109 12.25771713 82.032783508 -9.22528839 14.25921822 82.35059357 -8.54011536
		 11.9870491 84.11553955 -9.12742615 13.94180679 84.43486023 -8.39017487 11.73013306 86.2977829 -9.081573486
		 13.62103271 86.61236572 -8.24736023 11.4726181 88.6153717 -9.041549683 13.30908775 88.89108276 -8.11630249
		 11.22596359 91.01751709 -9.021903992 13.018136978 91.17321777 -8.021575928 14.84459114 91.34373474 -6.95659637
		 12.74051476 93.47696686 -7.94793701 14.56211472 93.60966492 -6.88804626 15.92873001 93.65798187 -5.39686584
		 14.2700367 95.59429169 -6.81048584 15.59733963 95.68474579 -5.3733139 16.39576912 95.69908142 -3.57717896
		 12.5082283 95.49499512 -7.86454773 10.99620628 93.45178986 -8.9909668 10.80637932 95.56880188 -8.9132843
		 9.38869286 93.56228638 -10.048233032 9.18878555 95.78292084 -9.95740509 7.7347374 93.69760132 -10.74815369
		 7.54640198 95.9761734 -10.61316681 6.0078778267 93.78752136 -10.92153931 5.89817333 96.10044098 -10.84964752
		 4.28493452 93.87657166 -10.89539337 4.2676363 96.22227478 -10.93047333 2.57934999 93.94971466 -10.88393402
		 2.65479827 96.36289215 -11.04624939 0.89783466 94.030006409 -10.91078186 0.97694176 96.41059875 -11.087364197
		 -0.82061917 93.90751648 -10.77510071 -0.75385499 96.30742645 -10.91400146;
	setAttr ".vt[996:1161]" -2.35645652 93.67827606 -10.64131927 -2.37694001 96.085891724 -10.69332886
		 -4.049214363 93.31713104 -10.54298401 -4.058692455 95.74284363 -10.52444458 -5.81614304 92.85856628 -10.51272583
		 -5.75040007 95.33332825 -10.39224243 -7.67437506 92.35185242 -10.46450806 -7.4803772 94.89149475 -10.24907684
		 -9.42993355 91.85334778 -9.70309448 -9.14701843 94.47138214 -9.69867706 -10.63074875 94.14403534 -8.47089386
		 -5.92943811 90.23446655 -10.8155365 -4.051688671 90.71244049 -10.64944458 -4.049911022 88.19654083 -10.93000793
		 -2.32442236 91.13034058 -10.62976074 -2.26496005 88.62026978 -10.6896286 -2.17997026 86.20815277 -10.94735718
		 -0.59035331 88.94606781 -10.6105423 -0.47292322 86.53388214 -10.72802734 -0.68775827 83.73080444 -10.89446259
		 0.68852949 86.64335632 -10.71013641 0.88438255 83.89550781 -10.83161163 0.9085862 81.70239258 -11.12533569
		 2.40712833 84.33197784 -11.10326385 2.56138802 81.79740906 -11.25289154 2.61786723 79.62911987 -11.51010132
		 4.32717514 81.81711578 -11.45857239 4.26652288 79.56331635 -11.6859436 6.18964863 81.68196869 -11.49197388
		 6.28664827 79.54974365 -11.52498627 8.24966908 81.64441681 -10.93959045 8.36941147 79.58448029 -10.94107056
		 10.24847221 81.78636169 -10.067138672 10.43510818 79.71463013 -10.11141205 8.16726685 83.80976868 -10.96234131
		 10.08127594 83.88340759 -10.06275177 8.10819817 86.12482452 -10.95799255 9.90852547 86.098678589 -10.07624054
		 8.032770157 88.59238434 -10.9445343 9.75123596 88.49619293 -10.097885132 7.9151926 91.1557312 -10.88101196
		 9.58238602 91.017753601 -10.086128235 6.19616127 88.76546478 -11.17445374 6.11922884 91.29470825 -11.017868042
		 4.33926105 88.94186401 -10.96747589 4.32433891 91.4233017 -10.88109589 2.54374886 89.13553619 -10.77391815
		 2.52389216 91.53489685 -10.79639435 0.74241984 89.063323975 -10.63497925 0.77194875 91.54483795 -10.73083496
		 -0.68020153 91.42385101 -10.66889191 2.47756815 86.70700836 -10.89469147 4.30496931 86.52296448 -11.15068054
		 4.25607061 84.20522308 -11.35569 6.22821426 86.30400848 -11.3476944 6.20679617 83.99042511 -11.44987488
		 -24.6281147 66.030036926 -6.39157867 -26.2903347 66.31258392 -4.41280365 -25.51615334 68.92750549 -4.36553192
		 -27.49182892 66.23404694 -2.37524414 -26.9338398 63.69299698 -4.51078415 -28.4262085 63.46988297 -2.69041824
		 -24.89846039 63.76451492 -6.38150406 -25.0081501007 61.87843704 -6.5886116 -27.25506401 61.16947556 -4.95514297
		 -29.61059952 60.095279694 -3.1212616 -24.80241013 74.65062714 2.024902344 -25.24494553 71.48962402 3.72441101
		 -24.57304192 71.85910797 5.91577911 -24.39461708 74.85072327 4.96304321 -23.77660942 77.90975189 4.39458466
		 -23.68168449 75.22499847 6.72855377 -23.14700127 78.15327454 6.38127136 -22.38223648 80.93122101 6.27600098
		 -22.14259148 78.38553619 8.042610168 -21.35006142 81.04083252 8.0026550293 -20.51628304 83.51937866 8.037788391
		 -20.34045029 81.0082092285 9.72236633 -19.49500656 83.27012634 9.8926239 -18.6411972 85.52581024 10.0065383911
		 -18.73113823 82.90576935 11.83094025 -17.94967079 85.10340118 12.0024108887 -17.19836807 87.40541077 12.0066146851
		 -17.42264748 84.73473358 13.43512726 -16.71060371 87.089874268 13.40834045 -16.10276222 89.53905487 13.37698364
		 -15.88523865 86.74530792 14.42575073 -15.3670845 89.2368927 14.45094299 -14.86871147 91.84378052 14.45458984
		 -14.18613815 88.98274994 14.98799133 -13.75970459 91.56436157 15.0071411133 -13.38282585 94.23814392 15.13591766
		 -12.36967468 91.27037048 15.10900879 -12.024383545 93.90248108 15.23396301 -11.59307671 96.20677948 15.33984375
		 -10.23114967 93.52752686 15.23557281 -9.90344429 95.87267303 15.34066772 -9.50695324 98.22975159 15.46989441
		 -8.12400532 95.80230713 16.10566711 -7.80040884 98.025863647 16.17160034 -7.2956934 100.30932617 16.29071045
		 -5.94800901 98.03503418 17.037498474 -5.40580893 100.38523865 16.9901123 -4.89863348 102.67081451 17.00049591064
		 -3.26343226 100.44296265 17.17779541 -2.92473197 102.69960785 17.2113266 -1.17718863 100.39363098 17.17173767
		 -0.95908606 102.74987793 17.27192688 -3.69427204 98.10522461 17.21421814 -1.50767434 98.1034317 17.14277649
		 -4.018609524 95.8526535 17.22982788 -1.83936608 95.72753143 17.18595123 -4.35034466 93.20410156 17.28817749
		 -2.19523454 92.98535919 17.28330231 -4.7017889 90.29129028 17.36310577 -2.59945655 89.9858551 17.39939117
		 -5.11325836 87.34746552 17.43717194 -3.066401482 86.95126343 17.48736572 -5.57668495 84.52972412 17.48602295
		 -3.55007792 84.094436646 17.51870728 -6.015548706 81.91068268 17.49002075 -3.94827223 81.53346252 17.49752808
		 -6.38337278 79.24772644 17.43601227 -4.25529432 78.87216187 17.43995667 -6.61585569 76.83202362 17.34118652
		 -4.42787695 76.39509583 17.34541321 -6.93552351 74.28988647 17.20600891 -4.6949892 73.57579041 17.20812225
		 -8.77364254 77.46749115 17.13141632 -9.11999416 75.086334229 16.97063446 -10.70958042 78.22174835 16.45407867
		 -11.063645363 75.93126678 16.33984375 -11.55715656 73.72589111 16.13325119 -12.22422886 71.62792969 15.86431503
		 -12.89173031 76.73511505 15.67082596 -13.33811474 74.69417572 15.51148224 -13.9607172 72.79070282 15.38678741
		 -14.79509258 71.14360046 15.35326004 -12.99874592 69.70491028 15.61839676 -15.06453228 75.50688934 14.95821381
		 -15.58806133 73.77225494 14.93938828 -16.27668762 72.31845856 15.10700989 -17.14728546 74.45761871 14.46086502
		 -17.63077927 73.16320801 14.80471802 -18.60347176 74.69116211 13.81063843 -18.94002533 73.37480927 14.29967499
		 -19.96911812 74.59195709 12.87406158 -20.16401672 72.98197937 13.50791168 -21.12200546 74.15141296 11.6744957
		 -21.23661232 72.19777679 12.45715332 -22.11319351 73.53122711 10.28746033 -22.24189186 70.92088318 11.10394287
		 -23.063037872 72.58232117 8.85021591 -23.26206017 68.98027802 9.57870102 -23.86133003 72.289711 7.40074158
		 -23.96776581 68.95739746 8.21023941 -24.60778618 69.020957947 6.98007965 -25.28258705 68.4067688 5.89965057
		 -22.73753357 75.64551544 8.32447815 -21.78362656 76.027084351 9.79298401 -21.15761375 78.57162476 9.61743164
		 -20.83192253 76.32103729 11.26022339 -20.25371552 78.56909943 11.20160675 -19.51567841 80.77044678 11.48674011
		 -19.26995277 78.37156677 12.62084961 -18.71705246 80.36921692 12.93087006;
	setAttr ".vt[1162:1327]" -18.085426331 82.46086121 13.27745819 -17.54027557 79.97432709 14.026077271
		 -17.064973831 82.061050415 14.30059814 -16.50412941 84.37350464 14.44133759 -15.70145416 81.81201172 14.90474701
		 -15.26739693 84.095451355 14.98164368 -14.69033813 86.49463654 14.94833374 -13.65633202 83.86003113 15.17740631
		 -13.20200157 86.26687622 15.11824799 -12.74931908 88.73724365 15.070068359 -11.36623764 85.86611176 15.36729431
		 -10.942276 88.36184692 15.18981171 -10.56526184 90.92958069 15.1361618 -9.15236092 88.025161743 16.1712265
		 -8.77942657 90.64909363 16.066940308 -8.42972088 93.32970428 16.054954529 -6.88419485 90.46073914 17.061149597
		 -6.59884691 93.25240326 17.0016784668 -6.30181456 95.81306458 16.99990082 -7.23756218 87.68930054 17.12958527
		 -7.66550922 85.0065994263 17.2221756 -9.58580875 85.46911621 16.33351135 -10.012991905 82.97779083 16.43903351
		 -8.10498333 82.45437622 17.27371216 -11.79236412 83.4342804 15.53813171 -12.18757534 81.10256958 15.70729828
		 -10.38366985 80.55709839 16.49613953 -14.02805233 81.56292725 15.22036743 -14.34544849 79.39286804 15.22637939
		 -12.53511715 78.86077118 15.74401474 -16.051115036 79.70195007 14.73806 -16.39417839 77.82640076 14.52797699
		 -14.68717289 77.38336945 15.10337067 -17.94573784 78.10411072 13.74996948 -18.28362274 76.34243011 13.63413239
		 -16.73139191 76.072494507 14.36816788 -19.69146156 76.42782593 12.59021759 -8.51304531 79.94447327 17.21036148
		 -13.51969624 55.33221817 -11.37057877 -16.058679581 57.45270157 -10.546978 -14.6016016 58.98687363 -10.34700394
		 -26.28626823 68.56587982 1.016059875 -28.26442909 63.28913498 0.49452209 -25.53372002 71.43352509 1.30770111
		 -27.50449181 65.54795074 0.62941742 -25.93819427 68.48972321 3.55149078 24.49198914 68.84994507 7.12618256
		 24.70549583 77.57305145 4.38502502 25.051538467 75.25998688 4.44734955 25.44163704 72.86207581 4.5383606
		 27.31742668 66.65084076 2.059753418 22.089593887 72.4720459 9.24005127 3.83269668 107.1656189 16.96221161
		 1.55066562 111.73770905 18.093223572 12.76408291 76.51444244 14.38536453 5.93710852 51.58534241 15.39601135
		 3.37801075 109.5725708 17.87479401 12.64635754 61.33739853 13.21683121 5.2275672 112.49156189 17.62246704
		 14.53213501 112.37269592 10.65613556 3.54157901 105.64767456 16.38893127 4.35694313 105.65895844 16.88598633
		 4.19922733 107.56090546 17.66060638 2.77295923 107.56306458 16.99045563 2.47889423 105.61193848 16.40452576
		 3.074735165 108.52425385 17.64467621 0.23082083 112.7000885 18.1754303 -0.49363983 110.19353485 18.47396088
		 1.47164655 109.93260193 18.059753418 3.079591751 112.16389465 18.08454895 2.58765507 114.32468414 17.70534515
		 11.54916286 75.64743042 14.52622986 12.49591732 74.14260864 14.22590256 13.64180851 75.86392212 14.072402954
		 12.62906933 77.89997864 14.42660904 10.88971615 77.65503693 14.80562592 13.95464993 77.64389801 14.0042953491
		 5.89086056 53.6910553 15.47879028 4.52490854 53.48065186 15.48142242 5.14670134 50.54968643 15.34618759
		 6.99171019 50.60620117 15.38156128 7.41648817 53.44926453 15.49147797 6.32416821 47.70217514 15.26042938
		 4.52693939 107.61035156 18.064163208 5.32693148 107.75707245 18.07926178 4.69669533 109.91285706 17.71125793
		 1.56949174 108.65924072 17.97668457 10.65191364 64.5114212 13.72859955 12.91171169 59.71276855 13.07352066
		 4.55093956 45.030288696 14.94338226 5.063093185 46.50441742 15.16103745 5.018832207 114.75302124 17.16915894
		 14.74785995 111.23677826 10.37739563 15.54195023 111.79371643 9.01260376 14.93187332 113.37356567 9.97836304
		 13.18664551 113.83283234 12.12594604 13.33900452 112.28181458 12.12844849 13.56840134 110.83409882 11.93867493
		 13.83386803 109.26724243 11.74395752 14.86545753 109.64064789 10.39699554 11.47802162 111.90882111 13.30409241
		 11.726408 110.34060669 12.92147064 12.026636124 108.73736572 12.53601074 12.32642746 107.073165894 12.17453766
		 14.12734604 107.56402588 11.56704712 9.7028656 109.9889679 13.82006073 9.97790527 108.31297302 13.58106232
		 10.20803642 106.63711548 13.25965118 10.31009865 104.99581909 12.86697388 12.55350685 105.34383392 11.82648468
		 8.27589035 108.17054749 14.66414642 8.43871689 106.4747467 14.42225647 8.49089432 104.83466339 14.051422119
		 8.61378479 103.1217041 13.78607941 10.50450706 103.28675842 12.63398743 8.78877068 101.35661316 13.62604523
		 6.62013197 104.92079163 15.041023254 6.59534645 103.10847473 14.83233643 6.72473288 101.19515991 14.71860504
		 7.02191782 99.33612061 14.70227814 7.30705595 97.54904938 14.73135376 5.81764269 101.1312027 15.70748138
		 6.16510963 99.27147675 15.75524902 6.5063448 97.49609375 15.80400848 6.72613096 95.7444458 15.8427887
		 6.81486177 93.81282806 15.82203674 6.68004465 97.57096863 16.95388031 6.8827877 95.75122833 17.013084412
		 7.0058293343 93.74412537 16.97637177 7.15332174 91.61745453 16.88317871 7.30370045 89.44790649 16.76976013
		 8.086720467 93.80802917 16.74555969 8.21178436 91.64527893 16.71836853 8.27697468 89.42268372 16.70214844
		 8.19071484 87.034736633 16.75679779 8.59945011 91.68190002 16.2503891 8.64307117 89.43021393 16.30298615
		 8.49958324 86.97492218 16.32862854 8.28078175 84.55747986 16.2951355 7.97881651 84.62957764 16.74172974
		 8.1826067 81.96806335 16.28007507 9.32128811 84.073951721 15.06237793 9.3416605 81.5614624 15.29218292
		 9.54555416 79.027442932 15.4278717 9.72648335 76.37780762 15.35430527 9.86577702 73.70053101 15.13523865
		 10.43196583 78.91898346 15.30407333 10.56913662 76.29109955 15.22976303 10.71243 73.64930725 15.098770142
		 10.95904255 70.9033432 14.91982651 11.23154354 68.08000946 14.70396042 11.22276974 73.63648224 15.6882782
		 11.44390774 70.90734863 15.47724533 11.64594555 68.10678101 15.25314713 11.86699963 65.21263123 15.048484802
		 12.081784248 62.44446564 14.92041016 11.33082485 68.080757141 15.9151001 11.58481121 65.27722931 15.63739777
		 11.83540249 62.53786469 15.35121918 12.20852757 60.11992264 14.67322922 10.19628811 62.61536407 15.95705032
		 11.35874081 59.43112946 15.39278412 10.045390129 59.93266296 15.77182007 9.08566761 62.86401367 15.94549561
		 6.74081755 63.15027237 15.60454941 7.56322193 60.50741577 15.59000397;
	setAttr ".vt[1328:1493]" 7.77034807 58.25090027 15.51643372 10.28919888 57.73754501 15.66129684
		 7.70351315 55.88174057 15.49048233 9.47309589 55.33401489 15.69401932 8.96204185 53.050762177 15.59500504
		 8.48560905 50.39867401 15.43193054 7.77101898 46.78968048 15.23812866 5.28694105 58.53481293 15.33909607
		 5.73504257 56.19342804 15.39440918 3.12018991 58.080055237 15.51329041 3.93696856 55.78059769 15.47789383
		 1.24484777 57.26263428 15.77823639 2.28254628 55.064720154 15.66311646 3.1524024 52.95432663 15.54506302
		 4.056990147 50.20703888 15.32927704 0.75583732 54.38031769 15.79458618 1.87469089 52.37170029 15.55922318
		 3.026724577 49.55699158 15.25539398 -0.49653101 56.38287354 15.98664093 0.083338127 59.55829239 15.89878464
		 -1.89735651 58.58104706 16.14008331 -1.08672452 61.99105072 15.96658325 -3.29906368 61.030891418 16.27142715
		 -2.13383913 64.5772934 15.9981575 -4.47632647 63.71632385 16.43004608 -2.94274306 67.29728699 16.058010101
		 -5.39315128 66.61040497 16.6333847 -3.4984839 70.13116455 16.13389969 -5.97691774 69.64002991 16.84666061
		 -3.7995739 73.046432495 16.23178864 -6.28315592 72.81997681 17.010662079 -3.80525303 76.022415161 16.31950378
		 -6.2461834 76.04927063 17.071601868 -3.51626444 78.99062347 16.39846802 -5.9222846 79.24699402 17.048374176
		 -3.0075528622 81.89191437 16.51984406 -5.3819046 82.29335022 16.98484802 -2.38855815 84.65356445 16.63944244
		 -4.7750659 85.082015991 16.94015503 -1.74717844 87.17738342 16.74478912 -4.20254898 87.59315491 16.93584442
		 -1.10407293 89.49562073 16.84725952 -3.68327069 89.9216156 16.97129822 -0.57981515 91.63607788 16.96717072
		 -3.22703671 92.0184021 17.02709198 -0.13227217 93.70803833 17.065155029 -2.80367422 93.98635101 17.089027405
		 0.21702431 95.68553925 17.11558533 -2.40384698 95.83579254 17.14446259 0.48898819 97.55434418 17.031303406
		 -2.023116112 97.60069275 17.18416595 0.60625148 99.46077728 16.88471985 -1.65545249 99.42506409 17.21524811
		 0.76548272 101.41729736 16.7168045 -1.26741314 101.46213531 17.27330017 0.97742468 103.4365387 16.66752625
		 -0.88887048 103.46881104 17.3965683 1.24567258 105.43186188 16.89266205 -0.5268563 105.373909 17.62989044
		 1.46606612 107.35333252 17.37162018 -0.2438097 107.14922333 17.99687958 -0.26431179 108.61645508 18.37604523
		 2.16316891 103.58726501 16.034759521 2.11199021 101.57260132 15.95689392 3.044751167 101.67694855 15.54529572
		 3.22561693 103.66047668 15.8560257 3.97921586 101.66296387 15.80167389 4.15673733 103.58950806 16.2032547
		 4.79340649 101.6086731 16.48259735 4.8162508 103.53096771 16.89337921 4.80337143 105.54691315 17.52002716
		 5.40652132 103.53811646 17.51726532 5.49390078 105.54985809 17.8795166 8.8395586 113.47902679 15.7975235
		 8.66935825 114.78469849 15.79910278 9.725214 113.49578094 15.19765472 9.52770996 114.81900787 15.27823639
		 9.41461945 113.32282257 15.026054382 9.29280472 114.73812103 15.35514069 8.53703117 113.014442444 15.48299408
		 8.50636578 114.66344452 15.8083725 7.031317711 112.60322571 16.31817627 7.092619896 114.56682587 16.55112457
		 6.51174593 112.52651978 16.60044861 6.58743858 114.5355072 16.79003906 5.52095699 112.6783905 17.12905121
		 5.6561327 114.48126984 17.19199371 5.50820017 112.21336365 16.81468201 5.6779542 113.84576416 17.059356689
		 5.70730782 114.50369263 17.18523407 6.58954239 113.395401 16.51076508 6.63698292 114.57053375 16.79088593
		 8.013885498 113.17709351 15.60121155 8.08313179 114.72557068 16.053390503 9.5061245 113.27944946 14.67435455
		 9.52046776 114.932724 15.16999817 11.26161003 113.54566193 13.60089874 11.20151138 115.19090271 13.89459229
		 13.21798897 115.31950378 11.96951294 15.33451653 114.52065277 9.23922729 16.31928825 112.56473541 7.60936737
		 15.85072517 110.11539459 8.6712265 16.76242447 110.63223267 6.98607635 16.14022827 108.3506012 8.61705017
		 17.12279129 108.75964355 6.7506485 16.50666618 106.53769684 8.56197357 17.5228405 106.90435028 6.62724304
		 16.93166733 104.56754303 8.49731445 18.0030097961 104.92708588 6.54438782 17.33854866 102.47410583 8.51650238
		 18.5437088 102.68070984 6.53700256 17.70296669 100.4024353 8.67329407 18.98770905 100.46248627 6.68631744
		 18.016288757 98.27731323 8.96501923 19.42754364 98.1509552 7.023635864 18.41184807 96.15859222 9.29634857
		 20.03968811 95.94743347 7.3944931 18.1071434 93.73159027 10.091888428 19.55150795 93.30281067 8.50332642
		 17.58976364 91.2266922 10.87937164 18.77024078 90.67831421 9.67655945 17.090288162 88.70733643 11.55329895
		 18.2837944 88.20617676 10.51709747 16.96929359 86.14904785 11.85914612 18.19970894 85.73641205 10.93958282
		 16.93315506 83.58473206 12.063720703 18.099014282 83.094802856 11.25000763 16.86865044 80.87491608 12.25728607
		 18.24900436 80.22756958 11.35242462 16.85766983 78.43350983 12.38857269 18.24625587 77.70543671 11.52367401
		 16.13466644 76.22096252 12.92823029 17.16457176 75.32502747 12.39368057 15.45633411 74.21575928 13.32875443
		 16.50868797 73.53913879 12.9158287 14.74405766 72.21273804 13.56932831 16.0039825439 71.51741791 13.25975037
		 14.014603615 70.313797 13.65166473 15.58106709 69.61945343 13.4422226 12.60414791 66.72631073 13.59635544
		 14.74906254 65.67263031 13.43148804 11.41077328 65.01713562 13.6281395 13.86010075 62.45962906 13.25099564
		 9.85426426 67.95091248 14.10300064 8.73754597 70.93888092 14.52137375 8.11000443 70.69207764 14.98861694
		 9.15179348 67.66611481 14.35601807 8.47079659 70.6554184 15.52233124 8.94688892 67.5822525 14.92337799
		 9.81876278 64.44721985 14.060474396 10.90072536 61.43645859 13.48863602 9.30395222 67.69863892 14.95650482
		 9.92626095 64.52651978 14.3236351 10.81824398 61.60543823 13.92215729 10.91522312 65.041030884 14.34262848
		 11.4353857 62.27703857 14.12237549 12.19026852 60.52410126 14.24172211 11.99116802 62.42803574 14.44504166
		 12.23683643 60.52689362 14.30628967 12.25322437 60.34716034 14.44359589 11.57191753 65.16318512 14.46830368
		 10.44855976 68.022346497 14.7197113 10.1219492 70.89750671 14.97525024 8.65316296 73.6337738 15.80069351
		 8.56498909 76.49305725 16.14290619 8.36648846 79.23619843 16.28404236;
	setAttr ".vt[1494:1659]" 8.14787006 76.49111938 16.3280983 8.024271965 79.27610016 16.59450531
		 7.89407253 82.033042908 16.68595123 7.20253944 82.17889404 16.69114685 7.23170853 84.80446625 16.75683594
		 7.30671883 87.18776703 16.73388672 7.087818623 87.20761108 15.71872711 7.067786694 89.54212952 15.75783539
		 6.96408129 91.7388916 15.79910278 7.67966795 91.82123566 14.8374939 7.57636881 93.88391113 14.77340698
		 7.49001169 95.7728653 14.79262543 9.27873516 95.79165649 13.70785522 9.19373989 97.659729 13.59341431
		 8.99801731 99.52097321 13.53777313 10.90952206 97.76380157 12.76394653 10.83946514 99.67714691 12.68225098
		 10.70340061 101.52511597 12.64244843 12.84980488 99.85442352 11.9406662 12.76383114 101.75041199 11.69519806
		 12.66764069 103.58583832 11.58848572 14.74441624 102.0056915283 11.026229858 14.61153221 103.88925934 11.059524536
		 14.42443085 105.76303101 11.27759552 15.93625832 104.20211029 10.12229156 15.55449104 106.13394165 10.25397491
		 15.16749001 107.94125366 10.37512207 16.22089386 102.22259521 10.16046143 16.42215157 100.21563721 10.34794617
		 14.82508945 100.04485321 11.27249146 14.81869602 98.03578186 11.43515778 16.58394432 98.18121338 10.57590485
		 12.86467838 97.89465332 12.062667847 12.8468523 95.93920898 12.33386993 14.80285931 96.047576904 11.762146
		 10.93162251 95.83700562 12.94677734 10.85688877 93.77965546 13.17539215 12.77579021 93.83727264 12.68614197
		 9.25146198 93.81985474 13.81093597 9.17726612 91.68803406 13.97846985 10.70610714 91.58145905 13.45282745
		 9.20787144 89.48646545 14.400383 7.80289698 89.54392242 14.98505402 7.79883289 87.16642761 14.8890152
		 7.81491232 84.66566467 15.022407532 7.098373413 84.82183838 15.76930237 7.18341446 82.24557495 15.82704163
		 7.38710213 79.5476532 15.70554352 7.28693151 79.39810181 16.47542953 7.41145754 76.59792328 16.064178467
		 7.56177187 73.68524933 15.60160065 8.22559261 73.61847687 15.94549561 8.89958668 70.72773743 15.46791458
		 8.053854942 73.8854599 14.97060394 7.64052439 76.76886749 15.35377502 8.44883823 76.97510529 15.10298538
		 8.18682957 79.64780426 15.38011169 7.94372416 82.21134186 15.30260468 9.15593815 82.25348663 15.00046539307
		 9.099572182 84.63162994 14.60784149 9.15257168 87.093238831 14.50351715 10.40204906 84.54151917 14.22146606
		 10.48401165 86.97024536 14.19676208 10.59956264 89.35101318 13.95345306 12.37414455 86.832901 13.78160858
		 12.50541592 89.23765564 13.43603516 12.66279316 91.57219696 13.028259277 14.35907459 89.12385559 12.96014404
		 14.57602215 91.54685974 12.60202789 14.73437023 93.9099884 12.19425964 16.2721386 91.45445251 11.96123505
		 16.53453255 93.88830566 11.44565582 16.63971329 96.12236786 10.92930603 15.88781834 88.97280884 12.39025879
		 15.74194431 86.44313812 12.63742065 14.17337132 86.6593399 13.25330353 14.050068855 84.22109985 13.43582916
		 15.62173462 83.95200348 12.82678986 12.2694006 84.40343475 13.82079315 12.26957417 82.052597046 14.037956238
		 13.9784832 81.85708618 13.60368347 10.46707058 82.21309662 14.57627869 10.59191227 79.91762543 14.84445953
		 12.38623905 79.87784576 14.35562134 9.27890491 79.8188858 15.18427277 9.53752995 77.28242493 14.98353958
		 10.14584064 74.81080627 14.61446762 8.84498692 74.13970947 14.7670517 9.48620129 71.35133362 14.33021545
		 10.71250248 68.80892944 13.93372345 12.57770634 71.38986969 13.92231369 11.24882412 72.86906433 14.23543549
		 13.57095242 73.084564209 13.91361237 14.49656582 75.019584656 13.74650574 15.038572311 77.045700073 13.52187729
		 15.37671852 79.22589874 13.24155426 13.98305416 79.64949799 13.859375 15.46480751 81.53723145 13.04825592
		 11.38728428 59.64517975 13.25267792 11.42654324 60.23429871 13.85720825 11.45984936 57.61254501 13.11802292
		 11.53423023 56.076084137 12.92612076 12.15884304 57.58425522 12.95240402 11.48645687 56.072052002 12.95186996
		 11.49760532 57.5318222 13.39031982 11.45258045 56.069187164 12.97011948 9.5492363 111.61427307 14.21088409
		 7.98899555 111.52438354 15.13945007 8.043439865 109.87784576 14.77139282 6.4242487 110.11817932 15.86035919
		 6.51004982 108.36664581 15.62502289 6.65773153 106.60514069 15.44048309 5.46630621 106.70168304 16.070068359
		 5.47357941 104.94554901 15.77223206 5.59926414 103.078941345 15.68603516 5.67784691 103.16236115 16.78636932
		 5.92031717 101.24623871 16.89777374 6.29534245 99.36296082 16.94373322 7.40732193 99.60263824 16.5626297
		 7.73268414 97.77379608 16.66015625 7.96936035 95.87270355 16.747612 8.1065836 97.87930298 16.15438843
		 8.34921741 95.93935394 16.24247742 8.4678154 93.86375427 16.25302887 9.55100155 91.52642059 14.7125473
		 9.51832867 89.050445557 14.84001923 9.41000462 86.60709381 14.95749664 10.41190815 86.37998962 14.85441589
		 10.31073284 83.86817932 15.0070724487 10.31142712 81.41908264 15.19632721 10.84330082 81.44514465 15.88056183
		 10.94725132 78.9149704 15.92845535 11.057850838 76.26719666 15.86488342 10.78666019 76.22731018 16.66882706
		 10.9599123 73.55947876 16.47833633 11.12785244 70.84520721 16.20664215 8.91099358 68.1256485 16.46308136
		 9.43166256 65.45738983 16.1842804 7.50051022 68.19815063 16.22700119 8.19897842 65.60968018 16.060066223
		 5.23723936 68.25067902 15.73048401 5.92752314 65.70357513 15.64942932 2.57086444 68.15525055 15.60105133
		 3.24827552 65.63404083 15.5361557 4.016445637 63.19528961 15.44891739 4.73651409 60.83197021 15.37998199
		 0.45660073 65.24282074 15.68712234 1.30775523 62.75584412 15.69319916 2.21468043 60.39202881 15.6178093
		 -0.25229809 67.833992 15.67967224 2.054095984 70.75719452 15.67526245 -0.77161431 70.53317261 15.71291351
		 1.71701717 73.39837646 15.81841278 -1.075028896 73.28709412 15.8050499 1.55765915 76.052307129 15.96063232
		 -1.13672066 76.061180115 15.92625427 1.57807422 78.704422 16.069019318 -0.94619006 78.85943604 16.062850952
		 1.77970016 81.33856964 16.13376617 -0.55000579 81.62905884 16.26141357 2.10210109 83.9529953 16.12302399
		 0.032475509 84.29875946 16.44329071 2.43956947 86.49264526 15.97601318 0.64456457 86.82978821 16.49971008
		 2.74284101 88.97480011 15.81518555 1.18233919 89.21721649 16.45043945;
	setAttr ".vt[1660:1806]" 2.94266129 91.3968277 15.75185394 1.62012339 91.4972229 16.45965576
		 3.0066041946 93.69023132 15.75345612 1.89532924 93.69113159 16.45847321 3.064242363 95.7749939 15.76437378
		 2.065351725 95.73177338 16.44412231 3.045101166 97.72286224 15.70628357 2.13805532 97.68264008 16.33033752
		 3.011200666 99.69021606 15.52307892 2.13035798 99.63852692 16.10558319 3.99997473 97.73551941 15.61224365
		 3.96513343 99.70511627 15.60797882 4.85364342 97.72357178 16.13970184 4.76797152 99.67700195 16.24542236
		 5.62198162 97.70973206 16.95771027 5.55349016 99.68484497 17.0027923584 5.4813242 101.61122894 17.17893219
		 9.14640427 104.13420105 15.54314423 9.19040298 106.029769897 15.72593689 9.095815659 107.94815063 15.50738525
		 9.040797234 109.8224411 15.18867493 8.97089386 111.76528168 15.31770325 10.14974213 109.74645233 14.80077362
		 9.94765282 111.74213409 14.82675934 9.70536613 109.61403656 14.23775482 9.58014297 111.58436584 14.5144577
		 8.64243889 109.43566895 14.83681488 8.59305859 111.28143311 15.0098648071 6.9150033 108.98130798 15.94203186
		 6.89008331 110.78939819 16.018203735 6.37905979 108.83399963 16.32553101 6.3418541 110.66389465 16.35561371
		 5.31002665 108.59860229 16.99668884 5.31458664 110.49498749 16.97504425 5.35232878 108.51450348 16.26838684
		 5.35170698 110.36830902 16.53872681 6.47785378 111.7917099 16.18624878 5.42828512 106.75445557 16.98127747
		 5.54133558 104.96368408 16.80833435 6.6542058 105.26868439 16.33480072 6.84992647 103.43380737 16.37039185
		 7.10105896 101.50606537 16.47323608 7.33161163 103.565979 15.91418457 7.56893492 101.60617828 16.0020446777
		 7.81418276 99.69473267 16.078666687 9.053139687 97.91819 14.4389267 9.27628803 95.97097015 14.56092072
		 9.4152441 93.84669495 14.60949707 10.43969822 93.83000183 14.21952057 10.54166698 91.42037201 14.38091278
		 10.49895763 88.87454987 14.66562653 10.93314648 88.97203064 15.55974579 10.91196728 86.40937805 15.70578003
		 10.83263874 83.90572357 15.79807281 10.47567844 83.98051453 16.74032593 10.50925159 81.47045898 16.75636292
		 10.62730312 78.90026855 16.74845123 8.05659771 73.36755371 16.8913002 8.43158627 70.7353363 16.71096039
		 6.50826502 73.3764801 16.49995041 6.94237089 70.7720871 16.37168121 4.30879021 73.40447998 15.94498444
		 4.69832516 70.81159973 15.83373642 6.21768951 75.97402954 16.53678513 4.071007252 76.00440979 16.014396667
		 5.97746658 78.57113647 16.52890778 3.94486976 78.56372833 16.02129364 5.73091078 81.16514587 16.47250366
		 3.90768576 81.12201691 15.97174835 5.4867959 83.75582886 16.37458801 3.90337539 83.69431305 15.93083191
		 5.32848835 86.28781128 16.19111633 3.95651221 86.24962616 15.78533173 5.21774769 88.79325104 15.99676514
		 4.041737556 88.79725647 15.616745 5.11134005 91.25928497 15.89917755 4.07452774 91.29682922 15.52476501
		 5.03574419 93.59623718 15.9450531 4.074555874 93.65350342 15.54409027 5.015895367 95.75117493 16.011489868
		 4.072266102 95.77527618 15.59342957 5.84732199 93.55328369 16.73845673 5.78252268 95.72046661 16.80015564
		 9.82037258 98.1964798 16.040420532 9.36708546 100.1360321 15.65722656 9.11425114 102.10688019 15.37256622
		 10.10938358 102.043228149 14.59514618 10.072595596 104.046081543 14.67054749 10.092306137 105.95479584 14.84294891
		 10.13827133 107.8189621 14.9006958 9.66575432 105.91217041 13.9438858 9.7173214 107.72286987 14.2677002
		 8.63532352 105.74966431 14.63513947 8.73974228 107.5848999 14.98252869 7.13757181 105.41617584 15.89245605
		 7.14360428 107.21176147 16.12940979 6.60329485 107.060791016 16.5001297 8.70794106 103.82631683 14.47428894
		 8.71059132 101.83056641 14.32806396 8.85697746 99.83661652 14.34385681 9.94269085 99.9188385 13.7042923
		 10.13946056 97.95710754 13.90317535 10.30915928 95.99445343 14.087150574 10.71731281 96.10087585 15.14620972
		 10.83609676 93.88851166 15.26067352 10.88561535 91.4919281 15.37581635 10.43085957 91.5191803 16.42354584
		 10.47415447 89.04057312 16.55083466 10.47588634 86.49533081 16.67215729 7.45769978 78.57470703 17.15618134
		 7.75275755 75.9484024 17.051475525 7.1201086 81.20333099 17.19088745 6.80139589 83.82349396 17.157547
		 6.52854347 86.38658905 17.014945984 6.25850725 88.85011292 16.80256653 5.98331928 91.24846649 16.73739624
		 10.32993221 93.88528442 16.35238647 10.20107937 96.14360046 16.29201508 10.52896595 98.12272644 14.95494843
		 10.28330898 100.075782776 14.7261734 9.75131893 101.93785095 13.68289185 9.69291115 103.98332214 13.77864075
		 8.16198921 93.6920166 17.24040985 8.036581993 95.87104034 17.24599457 8.28483677 91.38103485 17.27269745
		 11.09509182 62.54948425 15.73159027 11.87129116 59.84776688 15.12650681 7.041991711 105.84981537 16.85269928
		 7.015657902 107.94275665 16.71089172 6.93392515 109.87724304 16.24332428 7.20474195 111.69255829 16.3657608
		 6.82132864 113.10757446 16.86077881 6.57519579 114.7665329 16.6598587 10.26462841 68.03352356 16.32398605
		 10.63825512 65.29586792 16.015678406 7.27580881 101.84654999 16.86619568 7.055839539 103.7780838 16.73061371
		 9.50469494 76.061294556 17.11081696 9.69825649 73.41215515 16.90143204 9.9437418 70.76972961 16.6529808
		 8.86042118 83.9078598 17.42803955 8.70773792 86.47581482 17.41714478 8.51059341 88.98225403 17.31423187
		 7.78509283 97.92286682 17.25189209 7.53798676 99.93183899 17.10205841 9.05038166 81.33181763 17.37633133
		 9.27940845 78.72040558 17.28115845;
	setAttr -s 5186 ".ed";
	setAttr ".ed[0:165]"  9 7 1 7 8 1 8 9 1 9 0 1 0 7 1 10 0 1 9 10 1 10 11 0
		 11 0 1 11 12 0 12 0 1 12 7 1 16 17 0 17 1 1 1 16 1 17 18 1 18 1 1 18 20 1 20 1 1
		 18 19 1 19 20 1 21 16 0 1 21 1 20 21 1 2 22 1 22 24 1 24 2 1 22 23 1 23 24 1 25 2 1
		 24 25 1 25 26 1 26 2 1 1213 28 1 28 2 1 2 1213 1 28 22 1 29 30 0 30 3 1 3 29 1 30 31 1
		 31 3 1 3 33 1 33 29 0 3 32 1 32 33 1 31 32 1 31 34 1 34 32 1 37 35 1 35 36 1 36 37 1
		 37 4 1 4 35 1 38 35 1 4 38 1 38 39 1 39 35 1 38 40 1 40 41 0 41 38 1 4 40 1 43 37 1
		 37 42 1 42 43 1 43 4 1 4 44 1 44 40 0 43 44 1 47 5 1 5 46 1 46 47 0 5 45 1 45 46 1
		 45 48 1 48 49 1 49 45 1 5 48 1 50 48 1 5 50 1 47 50 0 53 6 1 6 52 1 52 53 1 6 51 1
		 51 52 1 54 55 1 55 6 1 6 54 1 53 54 1 6 56 1 56 51 1 55 56 1 51 57 1 57 58 1 58 51 1
		 56 57 1 60 55 1 55 59 1 59 60 1 60 56 1 61 57 1 56 61 1 60 61 1 57 62 1 62 63 0 63 57 1
		 61 62 1 65 60 1 60 64 1 64 65 1 65 61 1 66 62 0 61 66 1 65 66 1 68 65 1 65 67 1 67 68 1
		 68 66 0 70 67 1 67 69 1 69 70 1 70 68 0 72 69 1 69 71 1 71 72 1 72 70 0 74 71 1 71 73 1
		 73 74 1 74 72 0 76 73 1 73 75 1 75 76 1 76 74 0 78 75 1 75 77 1 77 78 1 78 76 0 80 77 1
		 77 79 1 79 80 1 80 78 0 82 79 1 79 81 1 81 82 1 82 80 0 84 81 1 81 83 1 83 84 1 84 82 0
		 86 83 1 83 85 1 85 86 1 86 84 0 88 85 1 85 87 1 87 88 1 88 86 0 90 87 1 87 89 1 89 90 1
		 90 88 0 92 89 1 89 91 1 91 92 1;
	setAttr ".ed[166:331]" 92 90 0 94 91 1 91 93 1 93 94 1 94 92 0 95 96 1 96 94 0
		 94 95 1 93 95 1 98 96 0 96 97 1 97 98 1 95 97 1 100 98 0 98 99 1 99 100 1 97 99 1
		 102 100 0 100 101 1 101 102 1 99 101 1 104 102 0 102 103 1 103 104 1 101 103 1 106 104 0
		 104 105 1 105 106 1 103 105 1 105 108 1 108 107 1 107 105 1 109 107 1 108 109 1 111 113 1
		 113 112 1 112 111 1 111 1212 1 1212 113 1 115 1208 1 1208 116 1 116 115 1 115 117 1
		 117 1208 1 117 119 1 119 1208 1 117 1211 1 1211 119 1 117 121 1 121 1211 1 121 122 1
		 122 1211 1 122 1210 1 1210 1211 1 122 123 1 123 1210 1 122 125 1 125 123 1 122 124 1
		 124 125 1 125 126 1 126 123 1 127 123 1 126 127 1 1209 1210 1 123 1209 1 127 1209 1
		 126 128 1 128 127 1 129 127 1 128 129 1 129 1209 1 128 130 1 130 129 1 131 129 1
		 130 131 1 23 129 1 129 132 1 132 23 1 131 132 1 131 134 1 134 132 1 131 133 1 133 134 1
		 135 136 1 136 132 1 132 135 1 134 135 1 23 136 1 136 24 1 136 137 1 137 138 1 138 136 1
		 135 137 1 138 24 1 138 25 1 138 139 1 139 140 1 140 138 1 137 139 1 141 138 1 140 141 1
		 141 25 1 25 142 1 142 26 0 141 142 1 140 144 1 144 141 1 140 143 1 143 144 1 144 145 1
		 145 141 1 145 142 0 144 147 1 147 145 0 144 146 1 146 147 1 149 146 1 146 148 1 148 149 1
		 149 147 0 12 149 0 149 7 1 148 7 1 151 146 1 146 150 1 150 151 1 151 148 1 148 8 1
		 151 8 1 153 150 1 150 152 1 152 153 1 153 151 1 151 154 1 154 8 1 153 154 1 156 153 1
		 153 155 1 155 156 1 156 154 1 156 158 1 158 154 1 156 157 1 157 158 1 158 8 1 158 9 1
		 157 160 1 160 158 1 157 159 1 159 160 0 10 158 1 160 10 0 161 162 1 162 159 0 159 161 1
		 157 161 1 163 164 1 164 162 0 162 163 1 161 163 1 165 166 1 166 164 0 164 165 1 163 165 1
		 167 168 1;
	setAttr ".ed[332:497]" 168 166 0 166 167 1 165 167 1 170 168 0 168 169 1 169 170 1
		 167 169 1 172 169 1 169 171 1 171 172 1 172 170 0 174 171 1 171 173 1 173 174 1 174 172 0
		 176 173 1 173 175 1 175 176 1 176 174 0 177 178 1 178 176 0 176 177 1 175 177 1 50 178 0
		 178 48 1 177 48 1 180 175 1 175 179 1 179 180 1 180 177 1 177 49 1 180 49 1 182 179 1
		 179 181 1 181 182 1 182 180 1 183 49 1 180 183 1 182 183 1 185 182 1 182 184 1 184 185 1
		 185 183 1 187 183 1 183 186 1 186 187 1 185 186 1 49 187 1 187 45 1 189 187 1 187 188 1
		 188 189 0 186 188 1 45 189 1 189 46 0 191 186 1 186 190 1 190 191 1 191 188 0 193 190 1
		 190 192 1 192 193 1 193 191 0 195 192 1 192 194 1 194 195 1 195 193 0 194 197 1 197 195 0
		 194 196 1 196 197 1 196 199 1 199 197 0 196 198 1 198 199 1 198 201 1 201 199 0 198 200 1
		 200 201 1 200 203 1 203 201 0 200 202 1 202 203 1 202 205 1 205 203 0 202 204 1 204 205 1
		 204 207 1 207 205 0 204 206 1 206 207 1 206 209 1 209 207 0 206 208 1 208 209 1 208 211 1
		 211 209 0 208 210 1 210 211 1 210 213 1 213 211 0 210 212 1 212 213 1 212 215 1 215 213 0
		 212 214 1 214 215 1 216 215 1 214 216 1 216 217 1 217 215 0 218 217 1 216 218 1 218 219 1
		 219 217 0 220 219 1 218 220 1 220 221 1 221 219 0 222 221 1 220 222 1 222 223 1 223 221 0
		 224 223 1 222 224 1 224 225 1 225 223 0 226 225 1 224 226 1 226 227 1 227 225 0 228 227 1
		 226 228 1 228 229 1 229 227 0 230 229 1 228 230 1 230 231 1 231 229 0 232 231 1 230 232 1
		 232 233 1 233 231 0 234 233 1 232 234 1 234 235 1 235 233 0 234 237 1 237 235 0 234 236 1
		 236 237 1 236 239 1 239 237 0 236 238 1 238 239 1 238 241 1 241 239 0 238 240 1 240 241 1
		 240 243 1 243 241 0 240 242 1 242 243 1 242 245 1 245 243 0 242 244 1;
	setAttr ".ed[498:663]" 244 245 1 247 244 1 244 246 1 246 247 1 247 245 0 248 247 1
		 246 248 1 248 249 1 249 247 0 250 251 1 251 249 0 249 250 1 248 250 1 252 253 1 253 251 0
		 251 252 1 250 252 1 254 255 1 255 253 0 253 254 1 252 254 1 256 257 1 257 255 0 255 256 1
		 254 256 1 258 259 1 259 257 0 257 258 1 256 258 1 260 261 1 261 259 0 259 260 1 258 260 1
		 263 260 1 260 262 1 262 263 1 263 261 0 265 262 1 262 264 1 264 265 1 265 263 0 267 264 1
		 264 266 1 266 267 1 267 265 0 269 266 1 266 268 1 268 269 1 269 267 0 271 268 1 268 270 1
		 270 271 1 271 269 0 273 270 1 270 272 1 272 273 1 273 271 0 274 275 1 275 273 0 273 274 1
		 272 274 1 276 277 1 277 275 0 275 276 1 274 276 1 279 277 0 277 278 1 278 279 1 276 278 1
		 280 281 1 281 279 0 279 280 1 278 280 1 282 283 1 283 281 0 281 282 1 280 282 1 17 283 0
		 283 18 1 282 18 1 282 19 1 282 284 1 284 19 1 280 284 1 280 285 1 285 284 1 287 284 1
		 285 287 1 285 286 1 286 287 1 278 285 1 278 288 1 288 285 1 288 286 1 288 289 1 289 286 1
		 291 286 1 289 291 1 289 290 1 290 291 1 292 289 1 288 292 1 292 293 1 293 289 1 293 290 1
		 293 294 1 294 290 1 290 295 1 295 296 1 296 290 1 294 295 1 297 294 1 293 297 1 297 298 1
		 298 294 1 298 295 1 298 299 1 299 295 1 301 295 1 299 301 1 299 300 1 300 301 1 298 303 1
		 303 299 1 298 302 1 302 303 1 303 304 1 304 299 1 304 300 1 300 305 1 305 306 1 306 300 1
		 304 305 1 307 304 1 303 307 1 307 308 1 308 304 1 305 308 1 308 309 1 309 305 1 305 310 1
		 310 311 1 311 305 1 309 310 1 308 313 1 313 309 1 308 312 1 312 313 1 309 314 1 314 310 1
		 313 314 1 310 315 1 315 316 1 316 310 1 314 315 1 313 318 1 318 314 1 313 317 1 317 318 1
		 314 319 1 319 315 1 318 319 1 315 320 1 320 321 1 321 315 1 319 320 1;
	setAttr ".ed[664:829]" 318 323 1 323 319 1 318 322 1 322 323 1 319 324 1 324 320 1
		 323 324 1 320 325 1 325 326 1 326 320 1 324 325 1 323 328 1 328 324 1 323 327 1 327 328 1
		 324 329 1 329 325 1 328 329 1 331 325 1 329 331 1 329 330 1 330 331 1 328 332 1 332 329 1
		 332 333 1 333 329 1 330 333 1 333 334 1 334 330 1 336 330 1 334 336 1 334 335 1 335 336 1
		 333 337 1 337 334 1 337 338 1 338 334 1 335 338 1 338 339 1 339 335 1 335 340 1 340 341 1
		 341 335 1 339 340 1 338 342 1 342 339 1 342 343 1 343 339 1 340 343 1 343 344 1 344 340 1
		 346 340 1 344 346 1 344 345 1 345 346 1 343 347 1 347 344 1 347 348 1 348 344 1 345 348 1
		 348 349 1 349 345 1 351 345 1 349 351 1 349 350 1 350 351 1 348 352 1 352 349 1 352 353 1
		 353 349 1 350 353 1 353 354 1 354 350 1 350 355 1 355 356 1 356 350 1 354 355 1 358 353 1
		 353 357 1 357 358 1 358 354 1 359 355 1 354 359 1 358 359 1 35 355 1 359 35 1 39 355 1
		 361 358 1 358 360 1 360 361 1 361 359 1 359 36 1 361 36 1 363 360 1 360 362 1 362 363 1
		 363 361 1 364 361 1 363 364 1 364 36 1 365 36 1 364 365 1 365 37 1 367 363 1 363 366 1
		 366 367 1 367 364 1 368 364 1 367 368 1 368 365 1 369 365 1 368 369 1 369 370 1 370 365 1
		 372 367 1 367 371 1 371 372 1 372 368 1 368 373 1 373 369 1 372 373 1 374 369 1 373 374 1
		 374 54 1 54 369 1 376 372 1 372 375 1 375 376 1 376 373 1 373 377 1 377 374 1 376 377 1
		 378 374 1 377 378 1 378 59 1 59 374 1 380 376 1 376 379 1 379 380 1 380 377 1 377 381 1
		 381 378 1 380 381 1 382 378 1 381 382 1 382 64 1 64 378 1 384 380 1 380 383 1 383 384 1
		 384 381 1 385 382 1 381 385 1 384 385 1 69 382 1 385 69 1 67 382 1 387 384 1 384 386 1
		 386 387 1 387 385 1 385 71 1 387 71 1 389 386 1 386 388 1 388 389 1;
	setAttr ".ed[830:995]" 389 387 1 387 73 1 389 73 1 391 388 1 388 390 1 390 391 1
		 391 389 1 389 75 1 391 75 1 393 390 1 390 392 1 392 393 1 393 391 1 391 77 1 393 77 1
		 395 392 1 392 394 1 394 395 1 395 393 1 393 79 1 395 79 1 397 394 1 394 396 1 396 397 1
		 397 395 1 395 81 1 397 81 1 399 396 1 396 398 1 398 399 1 399 397 1 397 83 1 399 83 1
		 401 398 1 398 400 1 400 401 1 401 399 1 399 85 1 401 85 1 403 400 1 400 402 1 402 403 1
		 403 401 1 401 87 1 403 87 1 405 402 1 402 404 1 404 405 1 405 403 1 403 89 1 405 89 1
		 407 404 1 404 406 1 406 407 1 407 405 1 405 91 1 407 91 1 409 406 1 406 408 1 408 409 1
		 409 407 1 93 407 1 409 93 1 411 408 1 408 410 1 410 411 1 411 409 1 95 409 1 411 95 1
		 413 410 1 410 412 1 412 413 1 413 411 1 411 97 1 413 97 1 414 415 1 415 413 1 413 414 1
		 412 414 1 97 415 1 415 99 1 417 415 1 415 416 1 416 417 1 414 416 1 99 417 1 417 101 1
		 419 417 1 417 418 1 418 419 1 416 418 1 101 419 1 419 103 1 108 419 1 419 420 1 420 108 1
		 418 420 1 103 108 1 418 422 1 422 420 1 418 421 1 421 422 1 111 422 1 422 1212 1
		 111 420 1 111 108 1 111 109 1 421 424 1 424 422 1 421 423 1 423 424 1 424 1212 1
		 423 425 1 425 424 1 121 424 1 425 121 1 115 424 1 424 117 1 426 425 1 423 426 1 426 427 1
		 427 425 1 427 428 1 428 425 1 124 425 1 428 124 1 121 124 1 427 430 1 430 428 1 427 429 1
		 429 430 1 430 431 1 431 428 1 432 428 1 431 432 1 124 432 1 432 125 1 434 432 1 432 433 1
		 433 434 1 431 433 1 125 434 1 434 126 1 436 434 1 434 435 1 435 436 1 433 435 1 126 436 1
		 436 128 1 438 436 1 436 437 1 437 438 1 435 437 1 128 438 1 438 130 1 440 438 1 438 439 1
		 439 440 1 437 439 1 130 440 1 440 441 1 441 130 1 443 441 1 441 442 1 442 443 1 440 442 1;
	setAttr ".ed[996:1161]" 133 443 1 443 444 1 444 133 1 133 441 1 131 441 1 446 444 1
		 444 445 1 445 446 1 443 445 1 447 448 1 448 444 1 444 447 1 446 447 1 133 448 1 448 134 1
		 449 450 1 450 448 1 448 449 1 447 449 1 134 450 1 450 135 1 451 452 1 452 450 1 450 451 1
		 449 451 1 452 135 1 452 137 1 453 454 1 454 452 1 452 453 1 451 453 1 137 454 1 454 139 1
		 456 453 1 453 455 1 455 456 1 456 454 1 457 454 1 456 457 1 457 139 1 457 140 1 457 143 1
		 457 458 1 458 152 1 152 457 1 456 458 1 152 143 1 150 143 1 459 456 1 455 459 1 459 458 1
		 458 460 1 460 155 1 155 458 1 459 460 1 155 152 1 462 459 1 459 461 1 461 462 1 462 460 1
		 463 460 1 462 463 1 463 464 1 464 460 1 464 155 1 464 156 1 463 161 1 161 464 1 463 163 1
		 157 464 1 466 463 1 463 465 1 465 466 1 462 465 1 466 163 1 466 165 1 468 466 1 466 467 1
		 467 468 1 465 467 1 165 468 1 468 167 1 470 468 1 468 469 1 469 470 1 467 469 1 167 470 1
		 470 169 1 472 470 1 470 471 1 471 472 1 469 471 1 169 472 1 472 171 1 474 472 1 472 473 1
		 473 474 1 471 473 1 472 173 1 474 173 1 179 474 1 474 181 1 473 181 1 179 173 1 471 476 1
		 476 473 1 471 475 1 475 476 1 473 477 1 477 181 1 476 477 1 476 479 1 479 477 1 476 478 1
		 478 479 1 184 477 1 477 480 1 480 184 1 479 480 1 184 181 1 479 482 1 482 480 1 479 481 1
		 481 482 1 484 480 1 480 483 1 483 484 1 482 483 1 184 484 1 484 185 1 190 484 1 484 192 1
		 483 192 1 185 190 1 486 482 1 482 485 1 485 486 1 486 483 1 483 194 1 486 194 1 487 486 1
		 485 487 1 487 488 1 488 486 1 488 194 1 488 196 1 489 488 1 487 489 1 489 490 1 490 488 1
		 490 196 1 490 198 1 489 492 1 492 490 1 489 491 1 491 492 1 490 200 1 492 200 1 491 494 1
		 494 492 1 491 493 1 493 494 1 494 202 1 202 492 1 493 496 1 496 494 1;
	setAttr ".ed[1162:1327]" 493 495 1 495 496 1 496 204 1 204 494 1 495 498 1 498 496 1
		 495 497 1 497 498 1 498 206 1 206 496 1 497 500 1 500 498 1 497 499 1 499 500 1 500 208 1
		 208 498 1 499 502 1 502 500 1 499 501 1 501 502 1 502 210 1 210 500 1 501 504 1 504 502 1
		 501 503 1 503 504 1 504 212 1 212 502 1 503 506 1 506 504 1 503 505 1 505 506 1 506 214 1
		 214 504 1 507 506 1 505 507 1 507 508 1 508 506 1 508 214 1 508 216 1 509 508 1 507 509 1
		 509 510 1 510 508 1 510 216 1 510 218 1 511 510 1 509 511 1 511 512 1 512 510 1 512 218 1
		 512 220 1 513 512 1 511 513 1 513 514 1 514 512 1 514 220 1 514 222 1 513 516 1 516 514 1
		 513 515 1 515 516 1 516 222 1 516 224 1 517 516 1 515 517 1 517 518 1 518 516 1 518 224 1
		 518 226 1 519 518 1 517 519 1 519 520 1 520 518 1 520 226 1 520 228 1 519 522 1 522 520 1
		 519 521 1 521 522 1 522 230 1 230 520 1 521 524 1 524 522 1 521 523 1 523 524 1 524 232 1
		 232 522 1 525 524 1 523 525 1 525 526 1 526 524 1 526 232 1 526 234 1 525 528 1 528 526 1
		 525 527 1 527 528 1 528 236 1 236 526 1 527 530 1 530 528 1 527 529 1 529 530 1 530 238 1
		 238 528 1 529 532 1 532 530 1 529 531 1 531 532 1 532 240 1 240 530 1 531 534 1 534 532 1
		 531 533 1 533 534 1 534 242 1 242 532 1 533 536 1 536 534 1 533 535 1 535 536 1 536 244 1
		 244 534 1 535 538 1 538 536 1 535 537 1 537 538 1 538 246 1 246 536 1 540 537 1 537 539 1
		 539 540 1 540 538 1 540 246 1 540 248 1 542 539 1 539 541 1 541 542 1 542 540 1 542 248 1
		 542 250 1 542 543 1 543 544 1 544 542 1 541 543 1 544 250 1 544 252 1 545 546 1 546 544 1
		 544 545 1 543 545 1 546 252 1 546 254 1 547 548 1 548 546 1 546 547 1 545 547 1 548 254 1
		 548 256 1 550 547 1 547 549 1 549 550 1 550 548 1 258 548 1 550 258 1;
	setAttr ".ed[1328:1493]" 551 552 1 552 550 1 550 551 1 549 551 1 552 258 1 552 260 1
		 553 554 1 554 552 1 552 553 1 551 553 1 554 260 1 554 262 1 555 556 1 556 554 1 554 555 1
		 553 555 1 556 262 1 556 264 1 557 558 1 558 556 1 556 557 1 555 557 1 266 556 1 558 266 1
		 559 560 1 560 558 1 558 559 1 557 559 1 268 558 1 560 268 1 561 562 1 562 560 1 560 561 1
		 559 561 1 270 560 1 562 270 1 563 564 1 564 562 1 562 563 1 561 563 1 564 270 1 564 272 1
		 297 565 1 565 564 1 564 297 1 563 297 1 565 272 1 565 274 1 292 565 1 565 293 1 274 292 1
		 292 276 1 563 298 1 563 302 1 561 302 1 561 566 1 566 302 1 566 303 1 566 307 1 559 566 1
		 559 567 1 567 566 1 566 568 1 568 307 1 567 568 1 307 312 1 568 312 1 567 570 1 570 568 1
		 567 569 1 569 570 1 568 571 1 571 312 1 570 571 1 312 317 1 571 317 1 570 573 1 573 571 1
		 570 572 1 572 573 1 571 574 1 574 317 1 573 574 1 317 322 1 574 322 1 573 576 1 576 574 1
		 573 575 1 575 576 1 574 577 1 577 322 1 576 577 1 322 327 1 577 327 1 578 577 1 576 578 1
		 578 579 1 579 577 1 327 579 1 579 580 1 580 327 1 580 328 1 580 332 1 579 581 1 581 580 1
		 581 582 1 582 580 1 332 582 1 582 583 1 583 332 1 583 333 1 583 337 1 582 585 1 585 583 1
		 582 584 1 584 585 1 337 585 1 585 586 1 586 337 1 586 338 1 586 342 1 585 587 1 587 586 1
		 587 588 1 588 586 1 342 588 1 588 589 1 589 342 1 589 343 1 589 347 1 588 591 1 591 589 1
		 588 590 1 590 591 1 347 591 1 591 592 1 592 347 1 592 348 1 592 352 1 591 593 1 593 592 1
		 593 594 1 594 592 1 352 594 1 594 595 1 595 352 1 352 357 1 595 357 1 597 594 1 594 596 1
		 596 597 1 597 595 1 598 357 1 595 598 1 597 598 1 360 357 1 598 360 1 600 597 1 597 599 1
		 599 600 1 600 598 1 362 598 1 600 362 1 602 599 1 599 601 1 601 602 1;
	setAttr ".ed[1494:1659]" 602 600 1 603 600 1 602 603 1 603 362 1 366 362 1 603 366 1
		 605 602 1 602 604 1 604 605 1 605 603 1 606 366 1 603 606 1 605 606 1 371 366 1 606 371 1
		 608 605 1 605 607 1 607 608 1 608 606 1 606 609 1 609 371 1 608 609 1 375 371 1 609 375 1
		 611 608 1 608 610 1 610 611 1 611 609 1 609 612 1 612 375 1 611 612 1 379 375 1 612 379 1
		 614 611 1 611 613 1 613 614 1 614 612 1 612 615 1 615 379 1 614 615 1 383 379 1 615 383 1
		 617 614 1 614 616 1 616 617 1 617 615 1 618 383 1 615 618 1 617 618 1 386 383 1 618 386 1
		 620 617 1 617 619 1 619 620 1 620 618 1 618 388 1 620 388 1 622 619 1 619 621 1 621 622 1
		 622 620 1 620 390 1 622 390 1 624 621 1 621 623 1 623 624 1 624 622 1 392 622 1 624 392 1
		 626 623 1 623 625 1 625 626 1 626 624 1 624 394 1 626 394 1 628 625 1 625 627 1 627 628 1
		 628 626 1 626 396 1 628 396 1 630 627 1 627 629 1 629 630 1 630 628 1 628 398 1 630 398 1
		 632 629 1 629 631 1 631 632 1 632 630 1 630 400 1 632 400 1 634 631 1 631 633 1 633 634 1
		 634 632 1 632 402 1 634 402 1 636 633 1 633 635 1 635 636 1 636 634 1 634 404 1 636 404 1
		 638 636 1 636 637 1 637 638 1 635 637 1 404 638 1 638 406 1 640 637 1 637 639 1 639 640 1
		 640 638 1 638 408 1 640 408 1 642 639 1 639 641 1 641 642 1 642 640 1 640 410 1 642 410 1
		 644 641 1 641 643 1 643 644 1 644 642 1 410 644 1 644 412 1 646 643 1 643 645 1 645 646 1
		 646 644 1 646 412 1 646 414 1 647 646 1 646 426 1 426 647 1 645 426 1 414 647 1 647 416 1
		 421 647 1 647 423 1 416 421 1 643 648 1 648 645 1 429 645 1 648 429 1 645 427 1 643 649 1
		 649 648 1 641 649 1 651 648 1 648 650 1 650 651 1 649 650 1 429 651 1 651 430 1 653 651 1
		 651 652 1 652 653 1 650 652 1 430 653 1 653 431 1 655 653 1 653 654 1;
	setAttr ".ed[1660:1825]" 654 655 1 652 654 1 431 655 1 655 433 1 657 655 1 655 656 1
		 656 657 1 654 656 1 433 657 1 657 435 1 659 657 1 657 658 1 658 659 1 656 658 1 435 659 1
		 659 437 1 661 659 1 659 660 1 660 661 1 658 660 1 437 661 1 661 439 1 663 661 1 661 662 1
		 662 663 1 660 662 1 439 663 1 663 664 1 664 439 1 666 664 1 664 665 1 665 666 1 663 665 1
		 442 666 1 666 667 1 667 442 1 442 664 1 440 664 1 669 667 1 667 668 1 668 669 1 666 668 1
		 445 669 1 669 670 1 670 445 1 445 667 1 443 667 1 672 670 1 670 671 1 671 672 1 669 671 1
		 674 672 1 672 673 1 673 674 1 674 670 1 446 670 1 674 446 1 675 676 1 676 674 1 674 675 1
		 673 675 1 446 676 1 676 447 1 677 678 1 678 676 1 676 677 1 675 677 1 678 447 1 678 449 1
		 679 680 1 680 678 1 678 679 1 677 679 1 680 449 1 680 451 1 681 682 1 682 680 1 680 681 1
		 679 681 1 451 682 1 682 453 1 684 681 1 681 683 1 683 684 1 684 682 1 455 682 1 684 455 1
		 685 461 1 461 684 1 684 685 1 683 685 1 459 684 1 687 683 1 683 686 1 686 687 1 687 685 1
		 465 685 1 685 467 1 687 467 1 461 465 1 689 687 1 687 688 1 688 689 1 686 688 1 687 469 1
		 689 469 1 475 689 1 689 690 1 690 475 1 688 690 1 689 471 1 688 692 1 692 690 1 688 691 1
		 691 692 1 478 690 1 690 693 1 693 478 1 692 693 1 475 478 1 692 695 1 695 693 1 692 694 1
		 694 695 1 696 481 1 481 693 1 693 696 1 695 696 1 481 478 1 695 698 1 698 696 1 695 697 1
		 697 698 1 698 485 1 485 696 1 698 487 1 485 481 1 697 699 1 699 698 1 699 700 1 700 698 1
		 487 700 1 700 489 1 699 701 1 701 700 1 701 702 1 702 700 1 489 702 1 702 491 1 701 704 1
		 704 702 1 701 703 1 703 704 1 702 493 1 704 493 1 705 704 1 703 705 1 705 706 1 706 704 1
		 493 706 1 706 495 1 707 706 1 705 707 1 707 708 1 708 706 1 708 495 1;
	setAttr ".ed[1826:1991]" 708 497 1 707 710 1 710 708 1 707 709 1 709 710 1 708 499 1
		 710 499 1 709 712 1 712 710 1 709 711 1 711 712 1 712 501 1 501 710 1 711 714 1 714 712 1
		 711 713 1 713 714 1 714 503 1 503 712 1 713 716 1 716 714 1 713 715 1 715 716 1 716 505 1
		 505 714 1 717 716 1 715 717 1 717 718 1 718 716 1 718 505 1 718 507 1 719 718 1 717 719 1
		 719 720 1 720 718 1 720 507 1 720 509 1 721 720 1 719 721 1 721 722 1 722 720 1 722 509 1
		 722 511 1 723 722 1 721 723 1 723 724 1 724 722 1 724 511 1 724 513 1 725 724 1 723 725 1
		 725 726 1 726 724 1 726 513 1 726 515 1 727 726 1 725 727 1 727 728 1 728 726 1 728 515 1
		 728 517 1 727 730 1 730 728 1 727 729 1 729 730 1 730 519 1 519 728 1 729 732 1 732 730 1
		 729 731 1 731 732 1 732 521 1 521 730 1 731 734 1 734 732 1 731 733 1 733 734 1 734 523 1
		 523 732 1 733 736 1 736 734 1 733 735 1 735 736 1 736 523 1 736 525 1 735 738 1 738 736 1
		 735 737 1 737 738 1 738 527 1 527 736 1 737 740 1 740 738 1 737 739 1 739 740 1 740 529 1
		 529 738 1 739 742 1 742 740 1 739 741 1 741 742 1 742 531 1 531 740 1 741 744 1 744 742 1
		 741 743 1 743 744 1 744 533 1 533 742 1 743 746 1 746 744 1 743 745 1 745 746 1 746 535 1
		 535 744 1 748 745 1 745 747 1 747 748 1 748 746 1 748 537 1 537 746 1 750 747 1 747 749 1
		 749 750 1 750 748 1 539 748 1 750 539 1 749 752 1 752 750 1 749 751 1 751 752 1 752 539 1
		 752 541 1 753 754 1 754 752 1 752 753 1 751 753 1 754 541 1 754 543 1 755 756 1 756 754 1
		 754 755 1 753 755 1 756 543 1 756 545 1 757 758 1 758 756 1 756 757 1 755 757 1 758 545 1
		 758 547 1 760 757 1 757 759 1 759 760 1 760 758 1 549 758 1 760 549 1 761 762 1 762 760 1
		 760 761 1 759 761 1 762 549 1 762 551 1 763 764 1 764 762 1 762 763 1;
	setAttr ".ed[1992:2157]" 761 763 1 764 551 1 764 553 1 765 763 1 763 572 1 572 765 1
		 765 764 1 765 553 1 765 555 1 569 572 1 569 765 1 569 555 1 569 557 1 572 575 1 763 575 1
		 575 761 1 761 766 1 766 575 1 766 576 1 766 578 1 759 766 1 759 767 1 767 766 1 578 767 1
		 767 768 1 768 578 1 768 579 1 768 581 1 767 769 1 769 768 1 769 770 1 770 768 1 581 770 1
		 770 771 1 771 581 1 581 584 1 771 584 1 770 772 1 772 771 1 772 773 1 773 771 1 584 773 1
		 773 774 1 774 584 1 774 585 1 774 587 1 773 776 1 776 774 1 773 775 1 775 776 1 774 777 1
		 777 587 1 776 777 1 587 590 1 777 590 1 776 779 1 779 777 1 776 778 1 778 779 1 777 780 1
		 780 590 1 779 780 1 780 591 1 780 593 1 779 782 1 782 780 1 779 781 1 781 782 1 780 783 1
		 783 593 1 782 783 1 596 593 1 783 596 1 782 785 1 785 783 1 782 784 1 784 785 1 783 786 1
		 786 596 1 785 786 1 599 596 1 786 599 1 788 785 1 785 787 1 787 788 1 788 786 1 786 601 1
		 788 601 1 790 787 1 787 789 1 789 790 1 790 788 1 791 601 1 788 791 1 790 791 1 604 601 1
		 791 604 1 793 790 1 790 792 1 792 793 1 793 791 1 794 604 1 791 794 1 793 794 1 607 604 1
		 794 607 1 796 793 1 793 795 1 795 796 1 796 794 1 797 607 1 794 797 1 796 797 1 610 607 1
		 797 610 1 799 796 1 796 798 1 798 799 1 799 797 1 800 610 1 797 800 1 799 800 1 613 610 1
		 800 613 1 802 799 1 799 801 1 801 802 1 802 800 1 803 613 1 800 803 1 802 803 1 616 613 1
		 803 616 1 805 802 1 802 804 1 804 805 1 805 803 1 806 803 1 805 806 1 806 616 1 619 616 1
		 806 619 1 808 805 1 805 807 1 807 808 1 808 806 1 621 806 1 808 621 1 810 807 1 807 809 1
		 809 810 1 810 808 1 808 623 1 810 623 1 812 809 1 809 811 1 811 812 1 812 810 1 623 812 1
		 812 625 1 814 811 1 811 813 1 813 814 1 814 812 1 812 627 1 814 627 1;
	setAttr ".ed[2158:2323]" 816 813 1 813 815 1 815 816 1 816 814 1 814 629 1 816 629 1
		 818 815 1 815 817 1 817 818 1 818 816 1 816 631 1 818 631 1 820 817 1 817 819 1 819 820 1
		 820 818 1 818 633 1 820 633 1 822 819 1 819 821 1 821 822 1 822 820 1 820 635 1 822 635 1
		 824 822 1 822 823 1 823 824 1 821 823 1 635 824 1 824 637 1 826 823 1 823 825 1 825 826 1
		 826 824 1 639 824 1 826 639 1 649 825 1 825 650 1 649 826 1 641 826 1 823 827 1 827 825 1
		 828 825 1 827 828 1 650 828 1 828 652 1 830 828 1 828 829 1 829 830 1 827 829 1 652 830 1
		 830 654 1 832 830 1 830 831 1 831 832 1 829 831 1 654 832 1 832 656 1 834 832 1 832 833 1
		 833 834 1 831 833 1 656 834 1 834 658 1 836 834 1 834 835 1 835 836 1 833 835 1 658 836 1
		 836 660 1 838 836 1 836 837 1 837 838 1 835 837 1 660 838 1 838 662 1 840 838 1 838 839 1
		 839 840 1 837 839 1 662 840 1 840 841 1 841 662 1 843 841 1 841 842 1 842 843 1 840 842 1
		 665 843 1 843 844 1 844 665 1 665 841 1 663 841 1 846 844 1 844 845 1 845 846 1 843 845 1
		 847 668 1 668 844 1 844 847 1 846 847 1 666 844 1 849 846 1 846 848 1 848 849 1 849 847 1
		 850 671 1 671 847 1 847 850 1 849 850 1 671 668 1 852 849 1 849 851 1 851 852 1 852 850 1
		 854 852 1 852 853 1 853 854 1 854 850 1 672 850 1 854 672 1 856 853 1 853 855 1 855 856 1
		 856 854 1 673 854 1 856 673 1 857 858 1 858 856 1 856 857 1 855 857 1 858 673 1 858 675 1
		 860 857 1 857 859 1 859 860 1 860 858 1 860 675 1 860 677 1 862 859 1 859 861 1 861 862 1
		 862 860 1 679 860 1 862 679 1 863 861 1 861 691 1 691 863 1 863 862 1 681 862 1 863 681 1
		 686 691 1 686 863 1 683 863 1 694 861 1 861 864 1 864 694 1 859 864 1 691 694 1 859 865 1
		 865 864 1 857 865 1 697 864 1 864 699 1 865 699 1 694 697 1 855 865 1;
	setAttr ".ed[2324:2489]" 855 866 1 866 865 1 699 866 1 866 701 1 855 867 1 867 866 1
		 853 867 1 866 703 1 867 703 1 852 867 1 852 868 1 868 867 1 868 703 1 868 705 1 851 868 1
		 851 869 1 869 868 1 705 869 1 869 707 1 851 871 1 871 869 1 851 870 1 870 871 1 869 709 1
		 871 709 1 870 873 1 873 871 1 870 872 1 872 873 1 871 711 1 873 711 1 872 875 1 875 873 1
		 872 874 1 874 875 1 873 713 1 875 713 1 874 877 1 877 875 1 874 876 1 876 877 1 877 715 1
		 715 875 1 878 877 1 876 878 1 878 879 1 879 877 1 879 715 1 879 717 1 880 879 1 878 880 1
		 880 881 1 881 879 1 881 717 1 881 719 1 882 881 1 880 882 1 882 883 1 883 881 1 883 719 1
		 883 721 1 884 883 1 882 884 1 884 885 1 885 883 1 885 721 1 885 723 1 886 885 1 884 886 1
		 886 887 1 887 885 1 887 723 1 887 725 1 888 887 1 886 888 1 888 889 1 889 887 1 889 725 1
		 889 727 1 890 889 1 888 890 1 890 891 1 891 889 1 729 889 1 891 729 1 890 893 1 893 891 1
		 890 892 1 892 893 1 893 731 1 731 891 1 892 895 1 895 893 1 892 894 1 894 895 1 895 733 1
		 733 893 1 894 897 1 897 895 1 894 896 1 896 897 1 897 735 1 735 895 1 896 899 1 899 897 1
		 896 898 1 898 899 1 899 737 1 737 897 1 898 901 1 901 899 1 898 900 1 900 901 1 901 739 1
		 739 899 1 900 903 1 903 901 1 900 902 1 902 903 1 903 741 1 741 901 1 902 905 1 905 903 1
		 902 904 1 904 905 1 905 743 1 743 903 1 904 907 1 907 905 1 904 906 1 906 907 1 907 745 1
		 745 905 1 909 906 1 906 908 1 908 909 1 909 907 1 747 907 1 909 747 1 908 911 1 911 909 1
		 908 910 1 910 911 1 911 749 1 749 909 1 913 910 1 910 912 1 912 913 1 913 911 1 913 751 1
		 751 911 1 913 914 1 914 915 1 915 913 1 912 914 1 915 751 1 915 753 1 772 916 1 916 915 1
		 915 772 1 914 772 1 916 753 1 916 755 1 769 916 1 916 770 1 769 755 1;
	setAttr ".ed[2490:2655]" 769 757 1 914 773 1 914 775 1 914 917 1 917 775 1 912 917 1
		 917 776 1 917 778 1 912 918 1 918 917 1 910 918 1 918 919 1 919 917 1 919 778 1 778 781 1
		 919 781 1 918 921 1 921 919 1 918 920 1 920 921 1 919 922 1 922 781 1 921 922 1 781 784 1
		 922 784 1 921 924 1 924 922 1 921 923 1 923 924 1 925 784 1 922 925 1 924 925 1 787 784 1
		 925 787 1 927 924 1 924 926 1 926 927 1 927 925 1 925 789 1 927 789 1 929 926 1 926 928 1
		 928 929 1 929 927 1 930 789 1 927 930 1 929 930 1 792 789 1 930 792 1 932 929 1 929 931 1
		 931 932 1 932 930 1 933 792 1 930 933 1 932 933 1 795 792 1 933 795 1 935 932 1 932 934 1
		 934 935 1 935 933 1 936 795 1 933 936 1 935 936 1 798 795 1 936 798 1 938 935 1 935 937 1
		 937 938 1 938 936 1 939 798 1 936 939 1 938 939 1 801 798 1 939 801 1 941 938 1 938 940 1
		 940 941 1 941 939 1 942 801 1 939 942 1 941 942 1 804 801 1 942 804 1 944 941 1 941 943 1
		 943 944 1 944 942 1 945 804 1 942 945 1 944 945 1 807 804 1 945 807 1 947 944 1 944 946 1
		 946 947 1 947 945 1 945 809 1 947 809 1 949 947 1 947 948 1 948 949 1 946 948 1 809 949 1
		 949 811 1 951 949 1 949 950 1 950 951 1 948 950 1 811 951 1 951 813 1 953 951 1 951 952 1
		 952 953 1 950 952 1 813 953 1 953 815 1 955 953 1 953 954 1 954 955 1 952 954 1 815 955 1
		 955 817 1 957 954 1 954 956 1 956 957 1 957 955 1 955 819 1 957 819 1 959 956 1 956 958 1
		 958 959 1 959 957 1 957 821 1 959 821 1 827 959 1 959 829 1 958 829 1 821 827 1 956 960 1
		 960 958 1 960 961 1 961 958 1 958 831 1 961 831 1 960 962 1 962 961 1 962 963 1 963 961 1
		 961 833 1 963 833 1 962 964 1 964 963 1 964 965 1 965 963 1 833 965 1 965 835 1 964 966 1
		 966 965 1 966 967 1 967 965 1 835 967 1 967 837 1 966 968 1 968 967 1;
	setAttr ".ed[2656:2821]" 968 969 1 969 967 1 837 969 1 969 839 1 968 970 1 970 969 1
		 970 971 1 971 969 1 969 972 1 972 839 1 971 972 1 971 974 1 974 972 1 971 973 1 973 974 1
		 842 974 1 974 975 1 975 842 1 842 972 1 840 972 1 977 975 1 975 976 1 976 977 1 974 976 1
		 845 977 1 977 978 1 978 845 1 845 975 1 843 975 1 872 978 1 978 874 1 977 874 1 848 872 1
		 870 848 1 848 978 1 846 978 1 977 876 1 976 876 1 973 976 1 973 979 1 979 976 1 979 876 1
		 979 878 1 980 979 1 973 980 1 980 981 1 981 979 1 981 878 1 981 880 1 982 981 1 980 982 1
		 982 983 1 983 981 1 983 880 1 983 882 1 984 983 1 982 984 1 984 985 1 985 983 1 985 882 1
		 985 884 1 986 985 1 984 986 1 986 987 1 987 985 1 987 884 1 987 886 1 988 987 1 986 988 1
		 988 989 1 989 987 1 989 886 1 989 888 1 990 989 1 988 990 1 990 991 1 991 989 1 991 888 1
		 991 890 1 992 991 1 990 992 1 992 993 1 993 991 1 993 890 1 993 892 1 992 995 1 995 993 1
		 992 994 1 994 995 1 995 894 1 894 993 1 994 997 1 997 995 1 994 996 1 996 997 1 997 896 1
		 896 995 1 996 999 1 999 997 1 996 998 1 998 999 1 999 898 1 898 997 1 998 1001 1
		 1001 999 1 998 1000 1 1000 1001 1 1001 900 1 900 999 1 1000 1003 1 1003 1001 1 1000 1002 1
		 1002 1003 1 1003 902 1 902 1001 1 1002 1005 1 1005 1003 1 1002 1004 1 1004 1005 1
		 1005 904 1 904 1003 1 1004 1006 1 1006 1005 1 1004 923 1 923 1006 1 1006 906 1 906 1005 1
		 920 923 1 920 1006 1 920 908 1 908 1006 1 926 923 1 1004 926 1 1004 928 1 1002 928 1
		 1007 928 1 1002 1007 1 1000 1007 1 931 928 1 1007 931 1 1008 1000 1 998 1008 1 1008 1007 1
		 1009 931 1 1007 1009 1 1008 1009 1 934 931 1 1009 934 1 1011 1008 1 1008 1010 1 1010 1011 1
		 1011 1009 1 1012 934 1 1009 1012 1 1011 1012 1 937 934 1 1012 937 1 1014 1011 1 1011 1013 1
		 1013 1014 1 1014 1012 1 1015 937 1 1012 1015 1 1014 1015 1 940 937 1 1015 940 1;
	setAttr ".ed[2822:2987]" 1017 1014 1 1014 1016 1 1016 1017 1 1017 1015 1 1018 940 1
		 1015 1018 1 1017 1018 1 943 940 1 1018 943 1 1020 1017 1 1017 1019 1 1019 1020 1
		 1020 1018 1 1021 943 1 1018 1021 1 1020 1021 1 944 1021 1 1021 946 1 1023 1021 1
		 1021 1022 1 1022 1023 1 1020 1022 1 946 1023 1 1023 948 1 1025 1023 1 1023 1024 1
		 1024 1025 1 1022 1024 1 948 1025 1 1025 950 1 1027 1025 1 1025 1026 1 1026 1027 1
		 1024 1026 1 950 1027 1 1027 952 1 1029 1027 1 1027 1028 1 1028 1029 1 1026 1028 1
		 952 1029 1 1029 954 1 960 1028 1 1028 962 1 960 1029 1 1029 956 1 1026 1031 1 1031 1028 1
		 1026 1030 1 1030 1031 1 962 1031 1 1031 964 1 1030 1033 1 1033 1031 1 1030 1032 1
		 1032 1033 1 964 1033 1 1033 966 1 1032 1035 1 1035 1033 1 1032 1034 1 1034 1035 1
		 966 1035 1 1035 968 1 1034 1037 1 1037 1035 1 1034 1036 1 1036 1037 1 1035 970 1
		 1037 970 1 1036 982 1 982 1037 1 1036 984 1 1037 980 1 980 970 1 1038 1036 1 1034 1038 1
		 1038 1039 1 1039 1036 1 1039 984 1 1039 986 1 1040 1039 1 1038 1040 1 1040 1041 1
		 1041 1039 1 1041 986 1 1041 988 1 1042 1041 1 1040 1042 1 1042 1043 1 1043 1041 1
		 1043 988 1 1043 990 1 1042 1045 1 1045 1043 1 1042 1044 1 1044 1045 1 992 1043 1
		 1045 992 1 1044 1046 1 1046 1045 1 1044 1013 1 1013 1046 1 1046 994 1 994 1045 1
		 1013 1010 1 1010 1046 1 1010 996 1 996 1046 1 1016 1013 1 1044 1016 1 1047 1016 1
		 1044 1047 1 1042 1047 1 1019 1016 1 1047 1019 1 1048 1047 1 1047 1040 1 1040 1048 1
		 1019 1048 1 1048 1049 1 1049 1019 1 1020 1049 1 1049 1022 1 1051 1049 1 1049 1050 1
		 1050 1051 1 1048 1050 1 1022 1051 1 1051 1024 1 1030 1051 1 1051 1032 1 1050 1032 1
		 1024 1030 1 1048 1038 1 1038 1050 1 1050 1034 1 998 1010 1 970 973 1 910 920 1 851 848 1
		 767 757 1 567 557 1 67 64 1 64 59 1 59 54 1 53 42 1 42 370 1 370 53 1 52 42 1 370 37 1
		 54 370 1 1053 1054 1 1054 356 1 356 1053 1 356 1052 1 1052 1053 1 1054 350 1 1054 351 1
		 39 1052 1 356 39 1 1057 1055 1 1055 1056 1 1056 1057 1 1055 1053 1 1053 1056 1;
	setAttr ".ed[2988:3153]" 1052 1056 1 1052 1058 1 1058 1056 1 1059 1060 0 1060 1056 1
		 1056 1059 1 1058 1059 1 41 1058 1 1058 38 1 41 1059 0 38 1052 1 1061 1057 1 1057 1060 1
		 1060 1061 0 1065 1063 1 1063 1064 1 1064 1065 1 1065 1062 1 1062 1063 1 1066 1062 1
		 1065 1066 1 1066 341 1 341 1062 1 1062 1205 1 1205 1063 1 1067 1068 1 1068 1066 1
		 1066 1067 1 1065 1067 1 1068 336 1 336 1066 1 1068 1069 1 1069 336 1 336 341 1 1070 1071 1
		 1071 1069 1 1069 1070 1 1068 1070 1 1071 331 1 331 1069 1 1071 1072 1 1072 331 1
		 330 1069 1 1074 1071 1 1071 1073 1 1073 1074 1 1074 1072 1 1075 1072 1 1074 1075 1
		 1075 326 1 326 1072 1 326 331 1 1077 1074 1 1074 1076 1 1076 1077 1 1077 1075 1 1078 1075 1
		 1077 1078 1 1078 321 1 321 1075 1 321 326 1 1080 1077 1 1077 1079 1 1079 1080 1 1080 1078 1
		 1081 1078 1 1080 1081 1 1081 316 1 316 1078 1 316 321 1 1083 1080 1 1080 1082 1 1082 1083 1
		 1083 1081 1 1084 1081 1 1083 1084 1 1084 311 1 311 1081 1 311 316 1 1086 1083 1 1083 1085 1
		 1085 1086 1 1086 1084 1 1084 1087 1 1087 306 1 306 1084 1 1086 1087 1 306 311 1 1089 1086 1
		 1086 1088 1 1088 1089 1 1089 1087 1 1087 1090 1 1090 301 1 301 1087 1 1089 1090 1
		 301 306 1 1092 1089 1 1089 1091 1 1091 1092 1 1092 1090 1 296 1092 1 1092 1093 1
		 1093 296 1 296 1090 1 296 301 1 1094 1095 1 1095 1093 1 1093 1094 1 1092 1094 1 291 1095 1
		 1095 1096 1 1096 291 1 291 1093 1 290 1093 1 1098 1096 1 1096 1097 1 1097 1098 1
		 1095 1097 1 287 1098 1 1098 1099 1 1099 287 1 287 1096 1 286 1096 1 1101 1099 1 1099 1100 1
		 1100 1101 1 1098 1100 1 19 1101 1 1101 20 1 19 1099 1 284 1099 1 1103 1101 1 1101 1102 1
		 1102 1103 0 1100 1102 1 20 1103 1 1103 21 0 1100 1105 1 1105 1102 0 1100 1104 1 1104 1105 1
		 1104 1107 1 1107 1105 0 1104 1106 1 1106 1107 1 1106 1109 1 1109 1107 0 1106 1108 1
		 1108 1109 1 1108 1111 1 1111 1109 0 1108 1110 1 1110 1111 1 1110 1112 1 1112 1111 1
		 1112 1113 1 1113 1111 0 1112 1114 1 1114 1113 1 1114 1115 1 1115 1113 0 1114 1116 1
		 1116 1115 1 1116 1117 1 1117 1115 0;
	setAttr ".ed[3154:3319]" 1116 1118 1 1118 1117 1 1118 1119 1 1119 1117 0 1118 1120 1
		 1120 1119 1 1120 1121 1 1121 1119 0 1120 1122 1 1122 1121 1 1122 1123 1 1123 1121 0
		 1122 31 1 31 1123 1 30 1123 0 1120 1125 1 1125 1122 1 1120 1124 1 1124 1125 1 1122 34 1
		 1125 34 1 1124 1127 1 1127 1125 1 1124 1126 1 1126 1127 1 1125 1128 1 1128 34 1 1127 1128 1
		 34 1129 1 1129 32 1 1128 1129 1 1127 1131 1 1131 1128 1 1127 1130 1 1130 1131 1 1128 1132 1
		 1132 1129 1 1131 1132 1 1129 1133 1 1133 1134 0 1134 1129 1 1132 1133 1 1131 1136 1
		 1136 1132 1 1131 1135 1 1135 1136 1 1132 1137 1 1137 1133 0 1136 1137 1 1136 1139 1
		 1139 1137 0 1136 1138 1 1138 1139 1 1140 1139 1 1138 1140 1 1140 1141 1 1141 1139 0
		 1142 1141 1 1140 1142 1 1142 1143 1 1143 1141 0 1144 1143 1 1142 1144 1 1144 1145 1
		 1145 1143 0 1146 1145 1 1144 1146 1 1146 1147 1 1147 1145 0 1148 1147 1 1146 1148 1
		 1148 1149 1 1149 1147 0 1148 1151 1 1151 1149 0 1148 1150 1 1150 1151 1 1150 1152 1
		 1152 1151 0 1150 1064 1 1064 1152 1 1064 1153 1 1153 1152 0 1063 1153 1 1063 1207 1
		 1207 1153 1 1067 1148 1 1148 1154 1 1154 1067 1 1067 1150 1 1067 1064 1 1146 1155 1
		 1155 1154 1 1154 1146 1 1070 1155 1 1155 1156 1 1156 1070 1 1070 1154 1 1068 1154 1
		 1157 1158 1 1158 1156 1 1156 1157 1 1155 1157 1 1158 1073 1 1073 1156 1 1158 1159 1
		 1159 1073 1 1071 1156 1 1161 1158 1 1158 1160 1 1160 1161 1 1161 1159 1 1162 1159 1
		 1161 1162 1 1162 1076 1 1076 1159 1 1076 1073 1 1164 1161 1 1161 1163 1 1163 1164 1
		 1164 1162 1 1165 1162 1 1164 1165 1 1165 1079 1 1079 1162 1 1079 1076 1 1166 1167 1
		 1167 1165 1 1165 1166 1 1164 1166 1 1082 1167 1 1167 1168 1 1168 1082 1 1082 1165 1
		 1082 1079 1 1169 1170 1 1170 1168 1 1168 1169 1 1167 1169 1 1085 1170 1 1170 1171 1
		 1171 1085 1 1085 1168 1 1085 1082 1 1173 1170 1 1170 1172 1 1172 1173 1 1173 1171 1
		 1171 1174 1 1174 1088 1 1088 1171 1 1173 1174 1 1088 1085 1 1176 1173 1 1173 1175 1
		 1175 1176 1 1176 1174 1 1174 1177 1 1177 1091 1 1091 1174 1 1176 1177 1 1091 1088 1
		 1178 1179 1 1179 1177 1 1177 1178 1 1176 1178 1;
	setAttr ".ed[3320:3485]" 1094 1179 1 1179 1180 1 1180 1094 1 1094 1177 1 1092 1177 1
		 1106 1180 1 1180 1108 1 1179 1108 1 1097 1106 1 1104 1097 1 1097 1180 1 1095 1180 1
		 1179 1110 1 1178 1110 1 1178 1112 1 1178 1181 1 1181 1112 1 1175 1178 1 1175 1181 1
		 1112 1182 1 1182 1114 1 1181 1182 1 1175 1183 1 1183 1181 1 1183 1182 1 1182 1184 1
		 1184 1185 1 1185 1182 1 1183 1184 1 1175 1172 1 1172 1183 1 1172 1186 1 1186 1183 1
		 1186 1184 1 1184 1187 1 1187 1188 1 1188 1184 1 1186 1187 1 1172 1169 1 1169 1186 1
		 1169 1189 1 1189 1186 1 1189 1187 1 1187 1190 1 1190 1191 1 1191 1187 1 1189 1190 1
		 1167 1189 1 1166 1189 1 1166 1192 1 1192 1189 1 1192 1190 1 1190 1193 1 1193 1194 1
		 1194 1190 1 1192 1193 1 1164 1192 1 1163 1192 1 1163 1193 1 1163 1195 1 1195 1193 1
		 1195 1197 1 1197 1193 1 1195 1196 1 1196 1197 1 1163 1160 1 1160 1195 1 1160 1196 1
		 1160 1198 1 1198 1196 1 1198 1140 1 1140 1196 1 1198 1142 1 1160 1157 1 1157 1198 1
		 1157 1142 1 1157 1144 1 1135 1138 1 1135 1197 1 1197 1138 1 1197 1194 1 1135 1194 1
		 1196 1138 1 1130 1135 1 1130 1194 1 1194 1191 1 1130 1191 1 1126 1130 1 1126 1191 1
		 1191 1188 1 1126 1188 1 1199 1126 1 1124 1199 1 1199 1188 1 1188 1185 1 1199 1185 1
		 1118 1124 1 1118 1199 1 1199 1116 1 1116 1185 1 1185 1114 1 1155 1144 1 32 1134 1
		 1134 33 0 1098 1104 1 276 288 1 143 146 1 1200 57 1 63 1200 0 1200 58 1 58 1201 1
		 1201 1202 1 1202 58 1 1200 1201 0 43 1202 1 1202 44 1 1201 44 0 1202 42 1 52 1202 1
		 51 1202 1 1055 1054 1 1055 15 1 15 1054 1 13 1054 1 15 13 1 13 351 1 346 351 1 13 346 1
		 107 106 0 14 1206 1 1206 1204 1 1204 14 0 14 1153 0 1207 14 1 1204 1057 1 1061 1204 0
		 341 346 1 346 1062 1 346 1205 1 13 1205 1 13 1203 1 1203 1205 1 15 1203 1 1203 1055 1
		 1055 1206 1 1206 1203 1 1206 1057 1 1205 1207 1 1203 1207 1 1203 14 1 119 1213 1
		 1213 120 1 120 119 1 119 28 1 1208 120 1 120 118 0 118 1208 1 118 116 0 113 116 1
		 116 114 0 114 113 1 113 115 1 114 112 0 22 1209 1 1209 23 1 28 1210 1;
	setAttr ".ed[3486:3651]" 1210 22 1 1211 28 1 1212 115 1 109 112 1 112 110 0 110 109 1
		 110 107 0 26 1213 1 26 27 0 27 1213 1 27 120 0 1223 1224 1 1224 1214 1 1214 1223 1
		 1214 1222 1 1222 1223 1 1225 1222 1 1214 1225 1 1225 1226 1 1226 1222 1 1224 1225 1
		 1224 1227 1 1227 1225 1 1228 1229 0 1229 1215 1 1215 1228 1 1229 1230 1 1230 1215 1
		 1215 1231 1 1231 1232 1 1232 1215 1 1232 1228 0 1215 1218 1 1218 1231 1 1230 1218 1
		 1233 1235 1 1235 1216 1 1216 1233 1 1233 1234 1 1234 1235 1 1237 1216 1 1216 1236 1
		 1236 1237 1 1237 1233 1 1238 1216 1 1235 1238 1 1238 1236 1 1240 1217 1 1217 1239 1
		 1239 1240 1 1240 1241 1 1241 1217 1 1243 1217 1 1217 1242 1 1242 1243 1 1243 1239 1
		 1242 1241 1 1241 1244 1 1244 1242 1 1245 1247 1 1247 1218 1 1218 1245 1 1245 1246 1
		 1246 1247 1 1231 1247 1 1247 1220 1 1220 1231 1 1230 1248 1 1248 1218 1 1248 1227 1
		 1227 1218 1 1245 1227 1 1224 1245 1 1790 1791 1 1791 1220 1 1220 1790 1 1726 1648 1
		 1648 1724 1 1724 1726 1 1726 1650 1 1650 1648 1 1725 1726 1 1724 1725 1 1724 1723 1
		 1723 1725 1 1594 1592 1 1592 1598 1 1598 1594 1 1593 1598 0 1592 1593 1 1247 1790 1
		 1247 1789 1 1789 1790 1 1784 1775 1 1775 1774 1 1774 1784 1 1774 1802 1 1802 1784 1
		 1232 1220 1 1220 1253 1 1253 1232 0 1255 1221 1 1221 1254 1 1254 1255 1 1255 1256 1
		 1256 1221 1 1257 1221 1 1256 1257 1 1257 1258 1 1258 1221 1 1259 1221 1 1258 1259 1
		 1259 1254 1 1261 1259 1 1259 1260 1 1260 1261 1 1261 1254 1 1262 1259 1 1258 1262 1
		 1262 1263 1 1263 1259 1 1263 1260 1 1263 1264 1 1264 1260 1 1265 1266 1 1266 1264 1
		 1264 1265 1 1266 1260 1 1264 1267 1 1267 1268 1 1268 1264 1 1263 1267 1 1268 1265 1
		 1268 1269 1 1269 1265 1 1270 1271 1 1271 1269 1 1269 1270 1 1271 1265 1 1268 1273 1
		 1273 1269 1 1268 1272 1 1272 1273 1 1273 1270 1 1273 1274 1 1274 1270 1 1270 1275 1
		 1275 1276 1 1276 1270 1 1274 1275 1 1273 1278 1 1278 1274 1 1273 1605 1 1605 1278 1
		 1278 1279 1 1279 1274 1 1279 1275 1 1275 1280 1 1280 1277 1 1277 1275 1 1279 1280 1
		 1707 1762 1 1762 1708 1 1708 1707 1 1707 1706 1 1706 1762 1;
	setAttr ".ed[3652:3817]" 1706 1761 1 1761 1762 1 1706 1705 1 1705 1761 1 1760 1761 1
		 1705 1760 1 1705 1759 1 1759 1760 1 1752 1755 1 1755 1753 1 1753 1752 1 1752 1754 1
		 1754 1755 1 1612 1615 1 1615 1613 1 1613 1612 1 1612 1704 1 1704 1615 1 1703 1704 1
		 1704 1701 1 1701 1703 1 1612 1701 1 1283 1284 1 1284 1281 1 1281 1283 1 1281 1280 1
		 1280 1283 1 1284 1282 1 1282 1281 1 1284 1285 1 1285 1282 1 1286 1505 1 1505 1285 1
		 1285 1286 1 1505 1282 1 1288 1284 1 1284 1611 1 1611 1288 1 1288 1285 1 1289 1285 1
		 1288 1289 1 1289 1286 1 1287 1289 1 1289 1290 1 1290 1287 1 1287 1286 1 1675 1803 1
		 1803 1804 1 1804 1675 1 1675 1674 1 1674 1803 1 1801 1773 1 1773 1772 1 1772 1801 1
		 1772 1800 1 1800 1801 1 1791 1253 1 1791 1792 1 1792 1253 0 1724 1646 1 1646 1721 1
		 1721 1724 1 1648 1646 1 1721 1723 1 1721 1719 1 1719 1723 1 1644 1636 1 1636 1722 1
		 1722 1644 1 1636 1634 1 1634 1722 1 1293 1294 1 1294 1291 1 1291 1293 1 1291 1290 1
		 1290 1293 1 1292 1294 1 1294 1295 1 1295 1292 1 1292 1291 1 1499 1295 1 1295 1296 1
		 1296 1499 1 1499 1292 1 1294 1298 1 1298 1295 1 1294 1297 1 1297 1298 1 1298 1296 1
		 1298 1299 1 1299 1296 1 1301 1296 1 1299 1301 1 1299 1300 1 1300 1301 1 1401 1790 1
		 1790 1681 1 1681 1401 1 1401 1791 1 1681 1403 1 1403 1401 1 1681 1683 1 1683 1403 1
		 1790 1680 1 1680 1681 1 1789 1680 1 1692 1695 1 1695 1693 1 1693 1692 1 1692 1694 1
		 1694 1695 1 1730 1652 1 1652 1728 1 1728 1730 1 1730 1654 1 1654 1652 1 1732 1729 1
		 1729 1731 1 1731 1732 1 1732 1730 1 1730 1729 1 1300 1303 1 1303 1302 1 1302 1300 1
		 1303 1304 1 1304 1302 1 1493 1304 1 1304 1305 1 1305 1493 1 1493 1302 1 1492 1305 1
		 1305 1306 1 1306 1492 1 1492 1493 1 1703 1700 1 1700 1702 1 1702 1703 1 1701 1700 1
		 1612 1610 1 1610 1701 1 1612 1611 1 1611 1610 1 1609 1701 1 1610 1609 1 1609 1700 1
		 1308 1309 1 1309 1306 1 1306 1308 1 1305 1308 1 1307 1309 1 1309 1310 1 1310 1307 1
		 1307 1306 1 1490 1310 1 1310 1311 1 1311 1490 1 1490 1307 1 1729 1773 1 1773 1731 1
		 1729 1772 1 1774 1773 1 1773 1802 1 1801 1802 1 1713 1624 1 1624 1623 1 1623 1713 1;
	setAttr ".ed[3818:3983]" 1623 1622 1 1622 1713 1 1314 1310 1 1310 1313 1 1313 1314 1
		 1314 1311 1 1315 1311 1 1314 1315 1 1315 1312 1 1312 1311 1 1316 1312 1 1315 1316 1
		 1316 1488 1 1488 1312 1 1777 1783 1 1783 1776 1 1776 1777 1 1783 1782 1 1782 1776 1
		 1776 1766 1 1766 1765 1 1765 1776 1 1765 1764 1 1764 1776 1 1743 1763 1 1763 1778 1
		 1778 1743 1 1743 1777 1 1777 1763 1 1319 1315 1 1315 1318 1 1318 1319 1 1319 1316 1
		 1320 1316 1 1319 1320 1 1320 1317 1 1317 1316 1 1487 1320 1 1320 1321 1 1321 1487 0
		 1487 1317 1 1785 1319 1 1319 1794 1 1794 1785 1 1785 1320 1 1785 1321 1 1785 1786 1
		 1786 1321 0 1764 1777 1 1764 1763 1 1743 1803 1 1803 1783 1 1783 1743 1 1674 1742 1
		 1742 1803 1 1742 1783 1 1323 1785 1 1785 1322 1 1322 1323 1 1323 1786 0 1327 1325 1
		 1325 1326 1 1326 1327 1 1327 1324 1 1324 1325 1 1327 1328 1 1328 1324 1 1328 1329 1
		 1329 1324 1 1328 1330 1 1330 1329 1 1330 1331 1 1331 1329 0 1330 1243 1 1243 1331 1
		 1243 1332 1 1332 1331 0 1242 1332 1 1242 1333 1 1333 1332 0 1244 1333 1 1334 1333 0
		 1244 1334 1 1251 1334 0 1334 1252 1 1252 1251 1 1244 1252 1 1328 1336 1 1336 1330 1
		 1328 1335 1 1335 1336 1 1336 1239 1 1239 1330 1 1338 1335 1 1335 1337 1 1337 1338 1
		 1338 1336 1 1338 1239 1 1338 1240 1 1339 1340 1 1340 1338 1 1338 1339 1 1337 1339 1
		 1340 1240 1 1340 1341 1 1341 1240 1 1341 1342 1 1342 1241 1 1241 1341 1 1344 1340 1
		 1340 1343 1 1343 1344 0 1344 1341 1 1344 1342 1 1344 1345 0 1345 1342 1 1345 1251 0
		 1252 1345 1 1252 1342 1 1346 1343 0 1343 1339 1 1339 1346 1 1348 1346 0 1346 1347 1
		 1347 1348 1 1339 1347 1 1350 1348 0 1348 1349 1 1349 1350 1 1347 1349 1 1352 1350 0
		 1350 1351 1 1351 1352 1 1349 1351 1 1354 1351 1 1351 1353 1 1353 1354 1 1354 1352 0
		 1356 1353 1 1353 1355 1 1355 1356 1 1356 1354 0 1358 1355 1 1355 1357 1 1357 1358 1
		 1358 1356 0 1360 1357 1 1357 1359 1 1359 1360 1 1360 1358 0 1362 1359 1 1359 1361 1
		 1361 1362 1 1362 1360 0 1364 1361 1 1361 1363 1 1363 1364 1 1364 1362 0 1366 1363 1
		 1363 1365 1 1365 1366 1 1366 1364 0 1368 1365 1 1365 1367 1 1367 1368 1 1368 1366 0;
	setAttr ".ed[3984:4149]" 1370 1367 1 1367 1369 1 1369 1370 1 1370 1368 0 1372 1369 1
		 1369 1371 1 1371 1372 1 1372 1370 0 1374 1371 1 1371 1373 1 1373 1374 1 1374 1372 0
		 1376 1373 1 1373 1375 1 1375 1376 1 1376 1374 0 1378 1375 1 1375 1377 1 1377 1378 1
		 1378 1376 0 1380 1377 1 1377 1379 1 1379 1380 1 1380 1378 0 1382 1379 1 1379 1381 1
		 1381 1382 1 1382 1380 0 1384 1381 1 1381 1383 1 1383 1384 1 1384 1382 0 1386 1383 1
		 1383 1385 1 1385 1386 1 1386 1384 0 1388 1385 1 1385 1387 1 1387 1388 1 1388 1386 0
		 1389 1387 1 1387 1248 1 1248 1389 1 1389 1388 0 1229 1389 0 1389 1230 1 1225 1387 1
		 1387 1226 1 1385 1226 1 1248 1225 1 1390 1226 1 1385 1390 1 1383 1390 1 1392 1393 1
		 1393 1390 1 1390 1392 1 1390 1391 1 1391 1392 1 1226 1393 1 1393 1222 1 1383 1391 1
		 1381 1391 1 1394 1395 1 1395 1393 1 1393 1394 1 1392 1394 1 1222 1395 1 1395 1223 1
		 1397 1394 1 1394 1396 1 1396 1397 1 1397 1395 1 1397 1223 1 1397 1398 1 1398 1223 1
		 1399 1400 1 1400 1398 1 1398 1399 1 1397 1399 1 1245 1398 1 1398 1246 1 1400 1246 1
		 1398 1224 1 1787 1400 1 1400 1796 1 1796 1787 1 1399 1796 1 1246 1787 1 1787 1788 1
		 1788 1246 1 1742 1782 1 1742 1741 1 1741 1782 1 1789 1246 1 1788 1789 1 1714 1800 1
		 1800 1715 1 1715 1714 1 1800 1805 1 1805 1715 1 1800 1768 1 1768 1801 1 1714 1768 1
		 1763 1761 1 1761 1778 1 1763 1762 1 1712 1622 1 1622 1621 1 1621 1712 1 1712 1713 1
		 1767 1801 1 1768 1767 1 1767 1802 1 1760 1758 1 1758 1780 1 1780 1760 1 1759 1758 1
		 1714 1712 1 1712 1768 1 1714 1713 1 1700 1698 1 1698 1699 1 1699 1700 1 1609 1698 1
		 1768 1711 1 1711 1767 1 1712 1711 1 1791 1402 1 1402 1792 0 1401 1402 1 1401 1404 1
		 1404 1402 0 1403 1404 1 1782 1766 1 1782 1784 1 1784 1766 1 1403 1406 1 1406 1404 0
		 1403 1405 1 1405 1406 1 1712 1710 1 1710 1711 1 1621 1710 1 1405 1408 1 1408 1406 0
		 1405 1407 1 1407 1408 1 1715 1713 1 1715 1624 1 1407 1410 1 1410 1408 0 1407 1409 1
		 1409 1410 1 1805 1716 1 1716 1715 1 1805 1806 1 1806 1716 1 1680 1683 1 1680 1682 1
		 1682 1683 1 1409 1412 1 1412 1410 0 1409 1411 1 1411 1412 1 1411 1414 1 1414 1412 0;
	setAttr ".ed[4150:4315]" 1411 1413 1 1413 1414 1 1721 1644 1 1722 1721 1 1646 1644 1
		 1413 1415 1 1415 1416 1 1416 1413 1 1416 1414 1 1416 1417 1 1417 1414 0 1419 1416 1
		 1416 1418 1 1418 1419 1 1419 1417 0 1753 1686 1 1686 1751 1 1751 1753 1 1686 1684 1
		 1684 1751 1 1715 1625 1 1625 1624 1 1716 1625 1 1421 1419 0 1419 1420 1 1420 1421 1
		 1418 1420 1 1423 1421 0 1421 1422 1 1422 1423 1 1420 1422 1 1425 1423 0 1423 1424 1
		 1424 1425 1 1422 1424 1 1426 1425 0 1425 1257 1 1257 1426 1 1424 1257 1 1256 1426 1
		 1427 1426 0 1256 1427 1 1428 1256 1 1255 1428 1 1428 1427 0 1430 1255 1 1255 1429 1
		 1429 1430 1 1430 1428 0 1432 1429 1 1429 1431 1 1431 1432 1 1432 1430 0 1434 1431 1
		 1431 1433 1 1433 1434 1 1434 1432 0 1436 1433 1 1433 1435 1 1435 1436 1 1436 1434 0
		 1438 1435 1 1435 1437 1 1437 1438 1 1438 1436 0 1437 1440 1 1440 1438 0 1437 1439 1
		 1439 1440 1 1439 1442 1 1442 1440 0 1439 1441 1 1441 1442 1 1441 1444 1 1444 1442 0
		 1441 1443 1 1443 1444 1 1443 1446 1 1446 1444 0 1443 1445 1 1445 1446 1 1445 1448 1
		 1448 1446 0 1445 1447 1 1447 1448 1 1447 1449 1 1449 1448 1 1450 1448 0 1449 1450 1
		 1449 1451 1 1451 1450 1 1451 1452 1 1452 1450 0 1451 1453 1 1453 1452 1 1454 1452 0
		 1453 1454 1 1453 1455 1 1455 1454 1 1456 1454 0 1455 1456 1 1455 1457 1 1457 1456 1
		 1458 1456 0 1457 1458 1 1457 1459 1 1459 1458 1 1460 1458 0 1459 1460 1 1459 1461 1
		 1461 1460 1 1462 1460 0 1461 1462 1 1461 1463 1 1463 1462 1 1464 1462 0 1463 1464 1
		 1463 1465 1 1465 1464 1 1466 1464 0 1465 1466 1 1465 1467 1 1467 1466 1 1468 1466 0
		 1467 1468 1 1626 1716 1 1716 1627 1 1627 1626 1 1626 1625 1 1750 1753 1 1751 1750 1
		 1750 1752 1 1470 1468 0 1468 1469 1 1469 1470 1 1467 1469 1 1249 1219 1 1219 1470 0
		 1470 1249 1 1469 1249 1 1467 1471 1 1471 1469 1 1467 1583 1 1583 1471 1 1474 1249 1
		 1469 1474 1 1471 1474 1 1471 1473 1 1473 1474 1 1471 1472 1 1472 1473 1 1742 1672 1
		 1672 1739 1 1739 1742 1 1674 1672 1 1742 1737 1 1737 1741 1 1739 1737 1 1634 1720 1
		 1720 1722 1 1634 1632 1 1632 1720 1 1722 1719 1 1720 1719 1 1476 1473 1 1473 1475 1;
	setAttr ".ed[4316:4481]" 1475 1476 1 1476 1474 1 1477 1474 1 1476 1477 1 1477 1249 1
		 1478 1249 1 1477 1478 1 1478 1219 1 1480 1476 1 1476 1479 1 1479 1480 1 1480 1477 1
		 1481 1477 1 1480 1481 1 1481 1478 1 1680 1788 1 1788 1679 1 1679 1680 1 1679 1682 1
		 1679 1749 1 1749 1682 1 1806 1627 1 1806 1797 1 1797 1627 1 1693 1413 1 1413 1691 1
		 1691 1693 1 1411 1691 1 1690 1693 1 1691 1690 1 1690 1692 1 1483 1480 1 1480 1482 1
		 1482 1483 1 1483 1481 1 1484 1481 1 1483 1484 1 1484 1593 0 1593 1481 1 1727 1728 1
		 1728 1726 1 1726 1727 1 1725 1727 1 1485 1486 1 1486 1484 0 1484 1485 1 1483 1485 1
		 1620 1710 1 1621 1620 1 1620 1619 1 1619 1710 1 1487 1486 0 1486 1317 1 1485 1317 1
		 1766 1802 1 1767 1766 1 1619 1709 1 1709 1710 1 1619 1618 1 1618 1709 1 1317 1488 1
		 1485 1488 1 1485 1482 1 1482 1488 1 1482 1312 1 1482 1489 1 1489 1312 1 1708 1709 1
		 1618 1708 1 1618 1707 1 1728 1650 1 1652 1650 1 1728 1729 1 1727 1729 1 1489 1311 1
		 1489 1490 1 1489 1546 1 1546 1490 1 1489 1479 1 1479 1546 1 1546 1491 1 1491 1490 1
		 1491 1307 1 1698 1606 1 1606 1697 1 1697 1698 1 1698 1607 1 1607 1606 1 1411 1689 1
		 1689 1691 1 1409 1689 1 1688 1691 1 1689 1688 1 1688 1690 1 1491 1306 1 1491 1492 1
		 1749 1678 1 1678 1748 1 1748 1749 1 1679 1678 1 1731 1774 1 1774 1733 1 1733 1731 1
		 1788 1678 1 1787 1678 1 1494 1493 1 1492 1494 1 1494 1495 1 1495 1493 1 1495 1302 1
		 1495 1496 1 1496 1302 1 1787 1677 1 1677 1678 1 1796 1677 1 1542 1496 1 1495 1542 1
		 1542 1497 1 1497 1496 1 1497 1301 1 1301 1496 1 1497 1498 1 1498 1301 1 1300 1496 1
		 1632 1718 1 1718 1720 1 1632 1630 1 1630 1718 1 1720 1717 1 1717 1719 1 1718 1717 1
		 1498 1296 1 1498 1499 1 1670 1664 1 1664 1740 1 1740 1670 1 1670 1666 1 1666 1664 1
		 1740 1672 1 1672 1670 1 1740 1739 1 1630 1799 1 1799 1718 1 1630 1793 1 1793 1799 1
		 1500 1292 1 1499 1500 1 1500 1501 1 1501 1292 1 1501 1291 1 1501 1502 1 1502 1291 1
		 1740 1662 1 1662 1738 1 1738 1740 1 1664 1662 1 1536 1502 1 1501 1536 1 1536 1503 1
		 1503 1502 1 1503 1287 1 1287 1502 1 1503 1504 1 1504 1287 1 1502 1290 1 1697 1694 1;
	setAttr ".ed[4482:4647]" 1692 1697 1 1606 1694 1 1604 1606 1 1606 1605 1 1605 1604 1
		 1604 1694 1 1504 1286 1 1504 1505 1 1746 1781 1 1781 1747 1 1747 1746 1 1746 1780 1
		 1780 1781 1 1704 1705 1 1705 1615 1 1704 1759 1 1719 1770 1 1770 1723 1 1717 1770 1
		 1507 1505 1 1505 1506 1 1506 1507 1 1507 1282 1 1508 1281 1 1282 1508 1 1507 1508 1
		 1703 1759 1 1703 1758 1 1510 1508 1 1508 1509 1 1509 1510 1 1507 1509 1 1511 1277 1
		 1277 1508 1 1508 1511 1 1510 1511 1 1277 1281 1 1513 1511 1 1511 1512 1 1512 1513 1
		 1510 1512 1 1276 1513 1 1513 1514 1 1514 1276 1 1276 1511 1 1276 1277 1 1516 1514 1
		 1514 1515 1 1515 1516 1 1513 1515 1 1271 1516 1 1516 1517 1 1517 1271 1 1271 1514 1
		 1270 1514 1 1516 1518 1 1518 1517 1 1518 1519 1 1519 1517 1 1266 1519 1 1519 1520 1
		 1520 1266 1 1266 1517 1 1517 1265 1 1433 1520 1 1519 1433 1 1431 1520 1 1431 1261 1
		 1261 1520 1 1429 1261 1 1520 1260 1 1435 1519 1 1518 1435 1 1521 1437 1 1437 1518 1
		 1518 1521 1 1516 1521 1 1515 1521 1 1522 1439 1 1439 1521 1 1521 1522 1 1515 1522 1
		 1515 1523 1 1523 1522 1 1523 1525 1 1525 1522 1 1523 1524 1 1524 1525 1 1513 1523 1
		 1512 1523 1 1512 1524 1 1512 1526 1 1526 1524 1 1526 1528 1 1528 1524 1 1526 1527 1
		 1527 1528 1 1510 1526 1 1509 1526 1 1509 1527 1 1509 1529 1 1529 1527 1 1529 1531 1
		 1531 1527 1 1529 1530 1 1530 1531 1 1507 1529 1 1506 1529 1 1506 1530 1 1506 1532 1
		 1532 1530 1 1532 1534 1 1534 1530 1 1532 1533 1 1533 1534 1 1506 1504 1 1504 1532 1
		 1503 1532 1 1503 1533 1 1533 1536 1 1536 1535 1 1535 1533 1 1702 1758 1 1702 1757 1
		 1757 1758 1 1780 1757 1 1757 1781 1 1409 1687 1 1687 1689 1 1407 1687 1 1684 1749 1
		 1749 1751 1 1684 1682 1 1805 1771 1 1771 1769 1 1769 1805 1 1769 1806 1 1751 1748 1
		 1748 1750 1 1500 1536 1 1500 1537 1 1537 1536 1 1539 1537 1 1500 1539 1 1539 1538 1
		 1538 1537 1 1538 1540 1 1540 1551 1 1551 1538 1 1539 1540 1 1498 1539 1 1539 1499 1
		 1498 1540 1 1497 1540 1 1541 1497 1 1542 1541 1 1541 1540 1 1738 1739 1 1738 1737 1
		 1738 1660 1 1660 1736 1 1736 1738 1 1662 1660 1 1736 1737 1 1736 1735 1 1735 1737 1;
	setAttr ".ed[4648:4813]" 1798 1718 1 1799 1798 1 1798 1717 1 1702 1754 1 1754 1757 1
		 1752 1757 1 1764 1762 1 1764 1708 1 1494 1543 1 1543 1495 1 1543 1542 1 1544 1494 1
		 1494 1545 1 1545 1544 1 1544 1543 1 1473 1545 1 1545 1475 1 1473 1544 1 1491 1545 1
		 1545 1492 1 1545 1546 1 1546 1475 1 1479 1475 1 1327 1335 1 1327 1639 1 1639 1335 1
		 1769 1723 1 1770 1769 1 1769 1725 1 1736 1658 1 1658 1734 1 1734 1736 1 1660 1658 1
		 1734 1735 1 1734 1733 1 1733 1735 1 1765 1708 1 1765 1709 1 1472 1547 1 1547 1544 1
		 1544 1472 1 1547 1543 1 1547 1548 1 1548 1543 1 1581 1549 1 1549 1548 1 1548 1581 1
		 1547 1581 1 1541 1549 1 1549 1550 1 1550 1541 1 1541 1548 1 1548 1542 1 1747 1750 1
		 1748 1747 1 1781 1750 1 1748 1677 1 1677 1747 1 1541 1551 1 1550 1551 1 1686 1689 1
		 1687 1686 1 1686 1688 1 1717 1797 1 1797 1770 1 1798 1797 1 1725 1771 1 1771 1727 1
		 1553 1551 1 1551 1552 1 1552 1553 1 1553 1538 1 1538 1554 1 1554 1537 1 1553 1554 1
		 1418 1696 1 1696 1420 1 1696 1601 1 1601 1420 1 1556 1553 1 1553 1555 1 1555 1556 1
		 1556 1554 1 1557 1535 1 1535 1554 1 1554 1557 1 1556 1557 1 1535 1537 1 1559 1556 1
		 1556 1558 1 1558 1559 1 1559 1557 1 1534 1559 1 1559 1560 1 1560 1534 1 1534 1557 1
		 1534 1535 1 1562 1560 1 1560 1561 1 1561 1562 1 1559 1561 1 1531 1562 1 1562 1563 1
		 1563 1531 1 1531 1560 1 1530 1560 1 1565 1563 1 1563 1564 1 1564 1565 1 1562 1564 1
		 1528 1565 1 1565 1566 1 1566 1528 1 1528 1563 1 1527 1563 1 1443 1566 1 1566 1445 1
		 1565 1445 1 1525 1443 1 1441 1525 1 1525 1566 1 1524 1566 1 1565 1447 1 1564 1447 1
		 1447 1567 1 1567 1449 1 1564 1567 1 1562 1567 1 1561 1567 1 1449 1568 1 1568 1451 1
		 1567 1568 1 1561 1569 1 1569 1567 1 1569 1568 1 1568 1570 1 1570 1571 1 1571 1568 1
		 1569 1570 1 1561 1558 1 1558 1569 1 1558 1572 1 1572 1569 1 1572 1570 1 1570 1573 1
		 1573 1574 1 1574 1570 1 1572 1573 1 1558 1555 1 1555 1572 1 1555 1575 1 1575 1572 1
		 1575 1573 1 1573 1576 1 1576 1577 1 1577 1573 1 1575 1576 1 1555 1552 1 1552 1575 1
		 1552 1578 1 1578 1575 1 1578 1576 1 1578 1579 1 1579 1237 1 1237 1578 1 1237 1576 1;
	setAttr ".ed[4814:4979]" 1551 1578 1 1550 1578 1 1550 1579 1 1549 1579 1 1581 1580 1
		 1580 1549 1 1580 1579 1 1702 1699 1 1699 1754 1 1692 1756 1 1756 1697 1 1690 1756 1
		 1699 1697 1 1756 1699 1 1772 1771 1 1771 1800 1 1796 1745 1 1745 1677 1 1796 1795 1
		 1795 1745 1 1745 1747 1 1745 1746 1 1472 1582 1 1582 1547 1 1582 1581 1 1472 1583 1
		 1583 1582 1 1690 1755 1 1755 1756 1 1688 1755 1 1754 1756 1 1746 1744 1 1744 1779 1
		 1779 1746 1 1745 1744 1 1465 1583 1 1465 1584 1 1584 1583 1 1584 1582 1 1584 1585 1
		 1585 1582 1 1586 1585 1 1584 1586 1 1586 1234 1 1234 1585 1 1580 1234 1 1233 1580 1
		 1580 1585 1 1585 1581 1 1461 1586 1 1586 1463 1 1461 1587 1 1587 1586 1 1587 1234 1
		 1587 1235 1 1463 1584 1 1459 1587 1 1459 1588 1 1588 1587 1 1588 1235 1 1588 1238 1
		 1457 1588 1 1457 1589 1 1589 1588 1 1589 1238 1 1589 1590 1 1590 1238 1 1591 1574 1
		 1574 1590 1 1590 1591 1 1589 1591 1 1574 1577 1 1577 1590 1 1577 1236 1 1236 1590 1
		 1455 1589 1 1455 1591 1 1453 1591 1 1453 1571 1 1571 1591 1 1571 1574 1 1579 1233 1
		 1237 1577 1 1571 1451 1 1522 1441 1 1695 1415 1 1415 1693 1 1482 1479 1 1688 1753 1
		 1592 1219 1 1478 1592 1 1592 1250 1 1250 1219 0 1593 1478 1 1596 1250 0 1592 1596 1
		 1594 1596 1 1765 1711 1 1710 1765 1 1780 1779 1 1779 1760 1 1594 1595 1 1595 1596 0
		 1594 1597 1 1597 1595 0 1598 1599 0 1599 1597 0 1597 1598 1 1429 1254 1 1424 1258 1
		 1424 1262 1 1422 1262 1 1422 1600 1 1600 1262 1 1600 1263 1 1600 1267 1 1420 1600 1
		 1601 1600 1 1602 1600 1 1601 1602 1 1602 1267 1 1272 1267 1 1602 1272 1 1601 1603 1
		 1603 1602 1 1696 1603 1 1603 1604 1 1604 1602 1 1604 1272 1 1272 1605 1 1244 1342 1
		 1676 1399 1 1397 1676 1 1396 1676 1 1603 1694 1 1603 1695 1 1795 1804 1 1804 1745 1
		 1804 1744 1 1803 1744 1 1743 1744 1 1407 1685 1 1685 1687 1 1405 1685 1 1605 1607 1
		 1607 1278 1 1607 1608 1 1608 1278 1 1608 1279 1 1279 1283 1 1608 1283 1 1609 1607 1
		 1609 1608 1 1610 1608 1 1610 1283 1 1611 1283 1 1734 1656 1 1656 1732 1 1732 1734 1
		 1658 1656 1 1734 1731 1 1732 1654 1 1656 1654 1 1727 1772 1 1297 1617 1 1617 1707 1;
	setAttr ".ed[4980:5145]" 1707 1297 1 1618 1297 1 1797 1628 1 1628 1627 1 1798 1628 1
		 1613 1611 1 1613 1288 1 1614 1289 1 1288 1614 1 1613 1614 1 1293 1289 1 1614 1293 1
		 1613 1616 1 1616 1614 1 1615 1616 1 1616 1617 1 1617 1614 1 1617 1293 1 1293 1297 1
		 1399 1795 1 1676 1795 1 1676 1804 1 1676 1675 1 1396 1673 1 1673 1676 1 1673 1675 1
		 1684 1687 1 1685 1684 1 1673 1674 1 1673 1672 1 1394 1671 1 1671 1396 1 1671 1673 1
		 1618 1298 1 1619 1298 1 1619 1299 1 1620 1299 1 1620 1300 1 1620 1303 1 1418 1415 1
		 1415 1696 1 1778 1760 1 1779 1778 1 1778 1744 1 1622 1303 1 1303 1621 1 1304 1622 1
		 1623 1304 1 1305 1623 1 1623 1308 1 1616 1707 1 1616 1706 1 1615 1706 1 1405 1683 1
		 1683 1685 1 1625 1308 1 1308 1624 1 1626 1308 1 1626 1309 1 1313 1309 1 1626 1313 1
		 1741 1735 1 1735 1775 1 1775 1741 1 1741 1784 1 1733 1775 1 1628 1313 1 1313 1627 1
		 1628 1314 1 1628 1629 1 1629 1314 1 1318 1314 1 1629 1318 1 1798 1629 1 1799 1629 1
		 1793 1629 1 1793 1318 1 1318 1794 1 1793 1794 1 1695 1696 1 1682 1685 1 1752 1781 1
		 1711 1766 1 1806 1770 1 1323 1324 1 1329 1323 0 1324 1322 1 1322 1325 1 1631 1793 1
		 1630 1631 1 1631 1794 1 1631 1322 1 1322 1794 1 1633 1630 1 1632 1633 1 1633 1631 1
		 1633 1325 1 1325 1631 1 1635 1632 1 1634 1635 1 1635 1633 1 1635 1326 1 1326 1633 1
		 1637 1634 1 1636 1637 1 1637 1635 1 1637 1638 1 1638 1635 1 1638 1326 1 1639 1326 1
		 1638 1639 1 1641 1637 1 1637 1640 1 1640 1641 1 1641 1638 1 1642 1638 1 1641 1642 1
		 1642 1639 1 1337 1639 1 1642 1337 1 1347 1641 1 1641 1349 1 1347 1642 1 1339 1642 1
		 1349 1640 1 1640 1351 1 1636 1643 1 1643 1640 1 1640 1636 1 1351 1643 1 1643 1353 1
		 1644 1645 1 1645 1643 1 1643 1644 1 1353 1645 1 1645 1355 1 1646 1647 1 1647 1645 1
		 1645 1646 1 1357 1645 1 1647 1357 1 1648 1649 1 1649 1647 1 1647 1648 1 1359 1647 1
		 1649 1359 1 1651 1648 1 1650 1651 1 1651 1649 1 1361 1649 1 1651 1361 1 1653 1650 1
		 1652 1653 1 1653 1651 1 1363 1651 1 1653 1363 1 1655 1652 1 1654 1655 1 1655 1653 1
		 1365 1653 1 1655 1365 1 1657 1654 1 1656 1657 1 1657 1655 1 1367 1655 1 1657 1367 1;
	setAttr ".ed[5146:5185]" 1659 1656 1 1658 1659 1 1659 1657 1 1369 1657 1 1659 1369 1
		 1661 1658 1 1660 1661 1 1661 1659 1 1371 1659 1 1661 1371 1 1663 1660 1 1662 1663 1
		 1663 1661 1 1373 1661 1 1663 1373 1 1665 1662 1 1664 1665 1 1665 1663 1 1375 1663 1
		 1665 1375 1 1667 1664 1 1666 1667 1 1667 1665 1 1377 1665 1 1667 1377 1 1669 1666 1
		 1666 1668 1 1668 1669 1 1669 1667 1 1379 1667 1 1669 1379 1 1391 1668 1 1668 1392 1
		 1391 1669 1 1381 1669 1 1671 1666 1 1670 1671 1 1671 1668 1 1392 1671 1 1673 1670 1;
	setAttr -s 1807 ".n";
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
	setAttr ".n[1660:1806]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20;
	setAttr -s 3381 -ch 10143 ".fc";
	setAttr ".fc[0:499]" -type "polyFaces" 
		f 3 0 1 2
		mu 0 3 0 1 2
		f 3 -1 3 4
		mu 0 3 1 0 3
		f 3 5 -4 6
		mu 0 3 4 3 0
		f 3 7 8 -6
		mu 0 3 4 5 3
		f 3 9 10 -9
		mu 0 3 5 6 3
		f 3 -5 -11 11
		mu 0 3 1 3 6
		f 3 12 13 14
		mu 0 3 7 8 9
		f 3 -14 15 16
		mu 0 3 9 8 10
		f 3 17 18 -17
		mu 0 3 10 11 9
		f 3 -18 19 20
		mu 0 3 11 10 12
		f 3 21 -15 22
		mu 0 3 13 7 9
		f 3 -19 23 -23
		mu 0 3 9 11 13
		f 3 24 25 26
		mu 0 3 14 15 16
		f 3 -26 27 28
		mu 0 3 16 15 17
		f 3 29 -27 30
		mu 0 3 18 14 16
		f 3 31 32 -30
		mu 0 3 18 19 14
		f 3 33 34 35
		mu 0 3 20 21 14
		f 3 -35 36 -25
		mu 0 3 14 21 15
		f 3 37 38 39
		mu 0 3 22 23 24
		f 3 -39 40 41
		mu 0 3 24 23 25
		f 3 -40 42 43
		mu 0 3 22 24 26
		f 3 44 45 -43
		mu 0 3 24 27 26
		f 3 46 -45 -42
		mu 0 3 25 27 24
		f 3 -47 47 48
		mu 0 3 27 25 28
		f 3 49 50 51
		mu 0 3 29 30 31
		f 3 -50 52 53
		mu 0 3 30 29 32
		f 3 54 -54 55
		mu 0 3 33 30 32
		f 3 -55 56 57
		mu 0 3 30 33 34
		f 3 58 59 60
		mu 0 3 33 35 36
		f 3 -59 -56 61
		mu 0 3 35 33 32
		f 3 62 63 64
		mu 0 3 37 29 38
		f 3 -63 65 -53
		mu 0 3 29 37 32
		f 3 -62 66 67
		mu 0 3 35 32 39
		f 3 -66 68 -67
		mu 0 3 32 37 39
		f 3 69 70 71
		mu 0 3 40 41 42
		f 3 72 73 -71
		mu 0 3 41 43 42
		f 3 74 75 76
		mu 0 3 43 44 45
		f 3 -75 -73 77
		mu 0 3 44 43 41
		f 3 78 -78 79
		mu 0 3 46 44 41
		f 3 -80 -70 80
		mu 0 3 46 41 40
		f 3 81 82 83
		mu 0 3 47 48 49
		f 3 84 85 -83
		mu 0 3 48 50 49
		f 3 86 87 88
		mu 0 3 51 52 48
		f 3 -89 -82 89
		mu 0 3 51 48 47
		f 3 -85 90 91
		mu 0 3 50 48 53
		f 3 -91 -88 92
		mu 0 3 53 48 52
		f 3 93 94 95
		mu 0 3 50 54 55
		f 3 -94 -92 96
		mu 0 3 54 50 53
		f 3 97 98 99
		mu 0 3 56 52 57
		f 3 -98 100 -93
		mu 0 3 52 56 53
		f 3 101 -97 102
		mu 0 3 58 54 53
		f 3 -103 -101 103
		mu 0 3 58 53 56
		f 3 104 105 106
		mu 0 3 54 59 60
		f 3 -105 -102 107
		mu 0 3 59 54 58
		f 3 108 109 110
		mu 0 3 61 56 62
		f 3 -109 111 -104
		mu 0 3 56 61 58
		f 3 112 -108 113
		mu 0 3 63 59 58
		f 3 -114 -112 114
		mu 0 3 63 58 61
		f 3 115 116 117
		mu 0 3 64 61 65
		f 3 -116 118 -115
		mu 0 3 61 64 63
		f 3 119 120 121
		mu 0 3 66 65 67
		f 3 -120 122 -118
		mu 0 3 65 66 64
		f 3 123 124 125
		mu 0 3 68 67 69
		f 3 -124 126 -122
		mu 0 3 67 68 66
		f 3 127 128 129
		mu 0 3 70 69 71
		f 3 -128 130 -126
		mu 0 3 69 70 68
		f 3 131 132 133
		mu 0 3 72 71 73
		f 3 -132 134 -130
		mu 0 3 71 72 70
		f 3 135 136 137
		mu 0 3 74 73 75
		f 3 -136 138 -134
		mu 0 3 73 74 72
		f 3 139 140 141
		mu 0 3 76 75 77
		f 3 -140 142 -138
		mu 0 3 75 76 74
		f 3 143 144 145
		mu 0 3 78 77 79
		f 3 -144 146 -142
		mu 0 3 77 78 76
		f 3 147 148 149
		mu 0 3 80 79 81
		f 3 -148 150 -146
		mu 0 3 79 80 78
		f 3 151 152 153
		mu 0 3 82 81 83
		f 3 -152 154 -150
		mu 0 3 81 82 80
		f 3 155 156 157
		mu 0 3 84 83 85
		f 3 -156 158 -154
		mu 0 3 83 84 82
		f 3 159 160 161
		mu 0 3 86 85 87
		f 3 -160 162 -158
		mu 0 3 85 86 84
		f 3 163 164 165
		mu 0 3 88 87 89
		f 3 -164 166 -162
		mu 0 3 87 88 86
		f 3 167 168 169
		mu 0 3 90 89 91
		f 3 -168 170 -166
		mu 0 3 89 90 88
		f 3 171 172 173
		mu 0 3 92 93 90
		f 3 -174 -170 174
		mu 0 3 92 90 91
		f 3 175 176 177
		mu 0 3 94 93 95
		f 3 -172 178 -177
		mu 0 3 93 92 95
		f 3 179 180 181
		mu 0 3 96 94 97
		f 3 -178 182 -181
		mu 0 3 94 95 97
		f 3 183 184 185
		mu 0 3 98 96 99
		f 3 -182 186 -185
		mu 0 3 96 97 99
		f 3 187 188 189
		mu 0 3 100 98 101
		f 3 -186 190 -189
		mu 0 3 98 99 101
		f 3 191 192 193
		mu 0 3 102 100 103
		f 3 -190 194 -193
		mu 0 3 100 101 103
		f 3 195 196 197
		mu 0 3 104 105 106
		f 3 198 -197 199
		mu 0 3 107 106 105
		f 3 200 201 202
		mu 0 3 108 109 110
		f 3 -201 203 204
		mu 0 3 109 108 111
		f 3 205 206 207
		mu 0 3 112 113 114
		f 3 -206 208 209
		mu 0 3 113 112 115
		f 3 -210 210 211
		mu 0 3 113 115 116
		f 3 -211 212 213
		mu 0 3 116 115 117
		f 3 214 215 -213
		mu 0 3 115 118 117
		f 3 -216 216 217
		mu 0 3 117 118 119
		f 3 -218 218 219
		mu 0 3 117 119 120
		f 3 -219 220 221
		mu 0 3 120 119 121
		f 3 222 223 -221
		mu 0 3 122 123 124
		f 3 -223 224 225
		mu 0 3 123 122 125
		f 3 226 227 -224
		mu 0 3 123 126 124
		f 3 228 -228 229
		mu 0 3 127 124 126
		f 3 230 -222 231
		mu 0 3 128 120 121
		f 3 -229 232 -232
		mu 0 3 121 129 128
		f 3 233 234 -230
		mu 0 3 126 130 127
		f 3 235 -235 236
		mu 0 3 131 127 130
		f 3 -236 237 -233
		mu 0 3 129 132 128
		f 3 238 239 -237
		mu 0 3 130 133 131
		f 3 240 -240 241
		mu 0 3 134 131 133
		f 3 242 243 244
		mu 0 3 17 132 135
		f 3 -241 245 -244
		mu 0 3 132 136 135
		f 3 246 247 -246
		mu 0 3 136 137 135
		f 3 -247 248 249
		mu 0 3 137 136 138
		f 3 250 251 252
		mu 0 3 139 140 135
		f 3 -248 253 -253
		mu 0 3 135 137 139
		f 3 254 255 -29
		mu 0 3 17 140 16
		f 3 -255 -245 -252
		mu 0 3 140 17 135
		f 3 256 257 258
		mu 0 3 140 141 142
		f 3 -257 -251 259
		mu 0 3 141 140 139
		f 3 260 -256 -259
		mu 0 3 142 16 140
		f 3 -261 261 -31
		mu 0 3 16 142 18
		f 3 262 263 264
		mu 0 3 142 143 144
		f 3 -263 -258 265
		mu 0 3 143 142 141
		f 3 266 -265 267
		mu 0 3 145 142 144
		f 3 -267 268 -262
		mu 0 3 142 145 18
		f 3 269 270 -32
		mu 0 3 18 146 19
		f 3 -270 -269 271
		mu 0 3 146 18 145
		f 3 272 273 -268
		mu 0 3 144 147 145
		f 3 -273 274 275
		mu 0 3 147 144 148
		f 3 276 277 -274
		mu 0 3 147 149 145
		f 3 -272 -278 278
		mu 0 3 146 145 149
		f 3 279 280 -277
		mu 0 3 147 150 149
		f 3 -280 281 282
		mu 0 3 150 147 151
		f 3 283 284 285
		mu 0 3 152 151 153
		f 3 -284 286 -283
		mu 0 3 151 152 150
		f 3 -12 287 288
		mu 0 3 1 6 152
		f 3 -286 289 -289
		mu 0 3 152 153 1
		f 3 290 291 292
		mu 0 3 154 151 155
		f 3 -291 293 -285
		mu 0 3 151 154 153
		f 3 -2 -290 294
		mu 0 3 2 1 153
		f 3 -295 -294 295
		mu 0 3 2 153 154
		f 3 296 297 298
		mu 0 3 156 155 157
		f 3 -297 299 -293
		mu 0 3 155 156 154
		f 3 300 301 -296
		mu 0 3 154 158 2
		f 3 -301 -300 302
		mu 0 3 158 154 156
		f 3 303 304 305
		mu 0 3 159 156 160
		f 3 -304 306 -303
		mu 0 3 156 159 158
		f 3 307 308 -307
		mu 0 3 159 161 158
		f 3 -308 309 310
		mu 0 3 161 159 162
		f 3 311 -302 -309
		mu 0 3 161 2 158
		f 3 -312 312 -3
		mu 0 3 2 161 0
		f 3 313 314 -311
		mu 0 3 162 163 161
		f 3 -314 315 316
		mu 0 3 163 162 164
		f 3 317 -315 318
		mu 0 3 4 161 163
		f 3 -318 -7 -313
		mu 0 3 161 4 0
		f 3 319 320 321
		mu 0 3 165 166 164
		f 3 -322 -316 322
		mu 0 3 165 164 162
		f 3 323 324 325
		mu 0 3 167 168 166
		f 3 -326 -320 326
		mu 0 3 167 166 165
		f 3 327 328 329
		mu 0 3 169 170 168
		f 3 -330 -324 330
		mu 0 3 169 168 167
		f 3 331 332 333
		mu 0 3 171 172 170
		f 3 -328 334 -334
		mu 0 3 170 169 171
		f 3 335 336 337
		mu 0 3 173 172 174
		f 3 -332 338 -337
		mu 0 3 172 171 174
		f 3 339 340 341
		mu 0 3 175 174 176
		f 3 -340 342 -338
		mu 0 3 174 175 173
		f 3 343 344 345
		mu 0 3 177 176 178
		f 3 -344 346 -342
		mu 0 3 176 177 175
		f 3 347 348 349
		mu 0 3 179 178 180
		f 3 -348 350 -346
		mu 0 3 178 179 177
		f 3 351 352 353
		mu 0 3 181 182 179
		f 3 -354 -350 354
		mu 0 3 181 179 180
		f 3 -79 355 356
		mu 0 3 44 46 182
		f 3 -357 -352 357
		mu 0 3 44 182 181
		f 3 358 359 360
		mu 0 3 183 180 184
		f 3 -359 361 -355
		mu 0 3 180 183 181
		f 3 -76 -358 362
		mu 0 3 45 44 181
		f 3 -363 -362 363
		mu 0 3 45 181 183
		f 3 364 365 366
		mu 0 3 185 184 186
		f 3 -365 367 -361
		mu 0 3 184 185 183
		f 3 368 -364 369
		mu 0 3 187 45 183
		f 3 -370 -368 370
		mu 0 3 187 183 185
		f 3 371 372 373
		mu 0 3 188 185 189
		f 3 -372 374 -371
		mu 0 3 185 188 187
		f 3 375 376 377
		mu 0 3 190 187 191
		f 3 -375 378 -377
		mu 0 3 187 188 191
		f 3 379 380 -77
		mu 0 3 45 190 43
		f 3 -380 -369 -376
		mu 0 3 190 45 187
		f 3 381 382 383
		mu 0 3 192 190 193
		f 3 -383 -378 384
		mu 0 3 193 190 191
		f 3 385 386 -74
		mu 0 3 43 192 42
		f 3 -386 -381 -382
		mu 0 3 192 43 190
		f 3 387 388 389
		mu 0 3 194 191 195
		f 3 -388 390 -385
		mu 0 3 191 194 193
		f 3 391 392 393
		mu 0 3 196 195 197
		f 3 -392 394 -390
		mu 0 3 195 196 194
		f 3 395 396 397
		mu 0 3 198 197 199
		f 3 -396 398 -394
		mu 0 3 197 198 196
		f 3 399 400 -398
		mu 0 3 199 200 198
		f 3 -400 401 402
		mu 0 3 200 199 201
		f 3 403 404 -403
		mu 0 3 201 202 200
		f 3 -404 405 406
		mu 0 3 202 201 203
		f 3 407 408 -407
		mu 0 3 203 204 202
		f 3 -408 409 410
		mu 0 3 204 203 205
		f 3 411 412 -411
		mu 0 3 206 207 208
		f 3 -412 413 414
		mu 0 3 207 206 209
		f 3 415 416 -415
		mu 0 3 209 210 207
		f 3 -416 417 418
		mu 0 3 210 209 211
		f 3 419 420 -419
		mu 0 3 211 212 210
		f 3 -420 421 422
		mu 0 3 212 211 213
		f 3 423 424 -423
		mu 0 3 213 214 212
		f 3 -424 425 426
		mu 0 3 214 213 215
		f 3 427 428 -427
		mu 0 3 215 216 214
		f 3 -428 429 430
		mu 0 3 216 215 217
		f 3 431 432 -431
		mu 0 3 217 218 216
		f 3 -432 433 434
		mu 0 3 218 217 219
		f 3 435 436 -435
		mu 0 3 219 220 218
		f 3 -436 437 438
		mu 0 3 220 219 221
		f 3 439 -439 440
		mu 0 3 222 220 221
		f 3 -440 441 442
		mu 0 3 220 222 223
		f 3 443 -442 444
		mu 0 3 224 223 222
		f 3 -444 445 446
		mu 0 3 223 224 225
		f 3 447 -446 448
		mu 0 3 226 225 224
		f 3 -448 449 450
		mu 0 3 225 226 227
		f 3 451 -450 452
		mu 0 3 228 227 226
		f 3 -452 453 454
		mu 0 3 227 228 229
		f 3 455 -454 456
		mu 0 3 230 229 228
		f 3 -456 457 458
		mu 0 3 229 230 231
		f 3 459 -458 460
		mu 0 3 232 231 230
		f 3 -460 461 462
		mu 0 3 231 232 233
		f 3 463 -462 464
		mu 0 3 234 233 232
		f 3 -464 465 466
		mu 0 3 233 234 235
		f 3 467 -466 468
		mu 0 3 236 235 234
		f 3 -468 469 470
		mu 0 3 235 236 237
		f 3 471 -470 472
		mu 0 3 238 237 236
		f 3 -472 473 474
		mu 0 3 237 238 239
		f 3 475 -474 476
		mu 0 3 240 239 238
		f 3 -476 477 478
		mu 0 3 239 240 241
		f 3 479 480 -478
		mu 0 3 240 242 241
		f 3 -480 481 482
		mu 0 3 242 240 243
		f 3 483 484 -483
		mu 0 3 243 244 242
		f 3 -484 485 486
		mu 0 3 244 243 245
		f 3 487 488 -487
		mu 0 3 245 246 244
		f 3 -488 489 490
		mu 0 3 246 245 247
		f 3 491 492 -491
		mu 0 3 247 248 246
		f 3 -492 493 494
		mu 0 3 248 247 249
		f 3 495 496 -495
		mu 0 3 249 250 248
		f 3 -496 497 498
		mu 0 3 250 249 251
		f 3 499 500 501
		mu 0 3 252 251 253
		f 3 -500 502 -499
		mu 0 3 251 252 250
		f 3 503 -502 504
		mu 0 3 254 252 253
		f 3 505 506 -504
		mu 0 3 254 255 252
		f 3 507 508 509
		mu 0 3 256 257 255
		f 3 -510 -506 510
		mu 0 3 256 255 254
		f 3 511 512 513
		mu 0 3 258 259 257
		f 3 -514 -508 514
		mu 0 3 258 257 256
		f 3 515 516 517
		mu 0 3 260 261 259
		f 3 -518 -512 518
		mu 0 3 260 259 258
		f 3 519 520 521
		mu 0 3 262 263 261
		f 3 -522 -516 522
		mu 0 3 262 261 260
		f 3 523 524 525
		mu 0 3 264 265 263
		f 3 -526 -520 526
		mu 0 3 264 263 262
		f 3 527 528 529
		mu 0 3 266 267 268
		f 3 -530 -524 530
		mu 0 3 266 268 269
		f 3 531 532 533
		mu 0 3 270 266 271
		f 3 -532 534 -528
		mu 0 3 266 270 267
		f 3 535 536 537
		mu 0 3 272 271 273
		f 3 -536 538 -534
		mu 0 3 271 272 270
		f 3 539 540 541
		mu 0 3 274 273 275
		f 3 -540 542 -538
		mu 0 3 273 274 272
		f 3 543 544 545
		mu 0 3 276 275 277
		f 3 -544 546 -542
		mu 0 3 275 276 274
		f 3 547 548 549
		mu 0 3 278 277 279
		f 3 -548 550 -546
		mu 0 3 277 278 276
		f 3 551 552 553
		mu 0 3 280 279 281
		f 3 -552 554 -550
		mu 0 3 279 280 278
		f 3 555 556 557
		mu 0 3 282 283 280
		f 3 -558 -554 558
		mu 0 3 282 280 281
		f 3 559 560 561
		mu 0 3 284 285 283
		f 3 -556 562 -562
		mu 0 3 283 282 284
		f 3 563 564 565
		mu 0 3 286 285 287
		f 3 -560 566 -565
		mu 0 3 285 284 287
		f 3 567 568 569
		mu 0 3 288 289 286
		f 3 -566 570 -570
		mu 0 3 286 287 288
		f 3 571 572 573
		mu 0 3 290 291 289
		f 3 -568 574 -574
		mu 0 3 289 288 290
		f 3 -16 575 576
		mu 0 3 10 8 291
		f 3 -572 577 -577
		mu 0 3 291 290 10
		f 3 -20 -578 578
		mu 0 3 12 10 290
		f 3 579 580 -579
		mu 0 3 290 292 12
		f 3 581 -580 -575
		mu 0 3 288 292 290
		f 3 -582 582 583
		mu 0 3 292 288 293
		f 3 584 -584 585
		mu 0 3 294 292 293
		f 3 586 587 -586
		mu 0 3 293 295 294
		f 3 588 -583 -571
		mu 0 3 287 293 288
		f 3 -589 589 590
		mu 0 3 293 287 296
		f 3 591 -587 -591
		mu 0 3 296 295 293
		f 3 -592 592 593
		mu 0 3 295 296 297
		f 3 594 -594 595
		mu 0 3 298 295 297
		f 3 596 597 -596
		mu 0 3 297 299 298
		f 3 598 -593 599
		mu 0 3 300 297 296
		f 3 -599 600 601
		mu 0 3 297 300 301
		f 3 602 -597 -602
		mu 0 3 301 299 297
		f 3 -603 603 604
		mu 0 3 299 301 302
		f 3 605 606 607
		mu 0 3 299 303 304
		f 3 -606 -605 608
		mu 0 3 303 299 302
		f 3 609 -604 610
		mu 0 3 305 302 301
		f 3 -610 611 612
		mu 0 3 302 305 306
		f 3 613 -609 -613
		mu 0 3 306 303 302
		f 3 -614 614 615
		mu 0 3 303 306 307
		f 3 616 -616 617
		mu 0 3 308 303 307
		f 3 618 619 -618
		mu 0 3 307 309 308
		f 3 620 621 -615
		mu 0 3 306 310 307
		f 3 -621 622 623
		mu 0 3 310 306 311
		f 3 624 625 -622
		mu 0 3 310 312 307
		f 3 -619 -626 626
		mu 0 3 309 307 312
		f 3 627 628 629
		mu 0 3 309 313 314
		f 3 -628 -627 630
		mu 0 3 313 309 312
		f 3 631 -625 632
		mu 0 3 315 312 310
		f 3 -632 633 634
		mu 0 3 312 315 316
		f 3 635 636 637
		mu 0 3 313 316 317
		f 3 -636 -631 -635
		mu 0 3 316 313 312
		f 3 638 639 640
		mu 0 3 313 318 319
		f 3 -639 -638 641
		mu 0 3 318 313 317
		f 3 642 643 -637
		mu 0 3 316 320 317
		f 3 -643 644 645
		mu 0 3 320 316 321
		f 3 -642 646 647
		mu 0 3 318 317 322
		f 3 -644 648 -647
		mu 0 3 317 320 322
		f 3 649 650 651
		mu 0 3 318 323 324
		f 3 -650 -648 652
		mu 0 3 323 318 322
		f 3 653 654 -649
		mu 0 3 320 325 322
		f 3 -654 655 656
		mu 0 3 325 320 326
		f 3 -653 657 658
		mu 0 3 323 322 327
		f 3 -655 659 -658
		mu 0 3 322 325 327
		f 3 660 661 662
		mu 0 3 323 328 329
		f 3 -661 -659 663
		mu 0 3 328 323 327
		f 3 664 665 -660
		mu 0 3 325 330 327
		f 3 -665 666 667
		mu 0 3 330 325 331
		f 3 -664 668 669
		mu 0 3 328 327 332
		f 3 -666 670 -669
		mu 0 3 327 330 332
		f 3 671 672 673
		mu 0 3 328 333 334
		f 3 -672 -670 674
		mu 0 3 333 328 332
		f 3 675 676 -671
		mu 0 3 330 335 332
		f 3 -676 677 678
		mu 0 3 335 330 336
		f 3 -675 679 680
		mu 0 3 333 332 337
		f 3 -677 681 -680
		mu 0 3 332 335 337
		f 3 682 -681 683
		mu 0 3 338 333 337
		f 3 -684 684 685
		mu 0 3 338 337 339
		f 3 686 687 -682
		mu 0 3 335 340 337
		f 3 -688 688 689
		mu 0 3 337 340 341
		f 3 690 691 692
		mu 0 3 339 341 342
		f 3 -691 -685 -690
		mu 0 3 341 339 337
		f 3 693 -693 694
		mu 0 3 343 339 342
		f 3 -695 695 696
		mu 0 3 343 342 344
		f 3 697 698 -692
		mu 0 3 341 345 342
		f 3 -699 699 700
		mu 0 3 342 345 346
		f 3 701 702 703
		mu 0 3 344 346 347
		f 3 -702 -696 -701
		mu 0 3 346 344 342
		f 3 704 705 706
		mu 0 3 344 348 349
		f 3 -705 -704 707
		mu 0 3 348 344 347
		f 3 708 709 -703
		mu 0 3 350 351 352
		f 3 -710 710 711
		mu 0 3 352 351 353
		f 3 712 713 714
		mu 0 3 354 353 355
		f 3 -713 -708 -712
		mu 0 3 353 354 352
		f 3 715 -715 716
		mu 0 3 356 354 355
		f 3 -717 717 718
		mu 0 3 356 355 357
		f 3 -714 719 720
		mu 0 3 355 353 358
		f 3 -721 721 722
		mu 0 3 355 358 359
		f 3 723 724 725
		mu 0 3 357 359 360
		f 3 -724 -718 -723
		mu 0 3 359 357 355
		f 3 726 -726 727
		mu 0 3 361 357 360
		f 3 -728 728 729
		mu 0 3 361 360 362
		f 3 -725 730 731
		mu 0 3 360 359 363
		f 3 -732 732 733
		mu 0 3 360 363 364
		f 3 734 735 736
		mu 0 3 362 364 365
		f 3 -735 -729 -734
		mu 0 3 364 362 360
		f 3 737 738 739
		mu 0 3 362 366 367
		f 3 -738 -737 740
		mu 0 3 366 362 365
		f 3 741 742 743
		mu 0 3 368 364 369
		f 3 -742 744 -736
		mu 0 3 364 368 365
		f 3 745 -741 746
		mu 0 3 370 366 365
		f 3 -747 -745 747
		mu 0 3 370 365 368
		f 3 748 -746 749
		mu 0 3 30 366 370
		f 3 -749 -58 750
		mu 0 3 366 30 34
		f 3 751 752 753
		mu 0 3 371 368 372
		f 3 -752 754 -748
		mu 0 3 368 371 370
		f 3 -51 -750 755
		mu 0 3 31 30 370
		f 3 -756 -755 756
		mu 0 3 31 370 371
		f 3 757 758 759
		mu 0 3 373 372 374
		f 3 -758 760 -754
		mu 0 3 372 373 371
		f 3 761 -761 762
		mu 0 3 375 371 373
		f 3 -762 763 -757
		mu 0 3 371 375 31
		f 3 764 -764 765
		mu 0 3 376 31 375
		f 3 -765 766 -52
		mu 0 3 31 376 29
		f 3 767 768 769
		mu 0 3 377 373 378
		f 3 -768 770 -763
		mu 0 3 373 377 375
		f 3 771 -771 772
		mu 0 3 379 375 377
		f 3 -772 773 -766
		mu 0 3 375 379 376
		f 3 774 -774 775
		mu 0 3 380 376 379
		f 3 -775 776 777
		mu 0 3 376 380 381
		f 3 778 779 780
		mu 0 3 382 377 383
		f 3 -779 781 -773
		mu 0 3 377 382 379
		f 3 782 783 -776
		mu 0 3 379 384 380
		f 3 -783 -782 784
		mu 0 3 384 379 382
		f 3 785 -784 786
		mu 0 3 385 380 384
		f 3 -786 787 788
		mu 0 3 380 385 51
		f 3 789 790 791
		mu 0 3 386 382 387
		f 3 -790 792 -785
		mu 0 3 382 386 384
		f 3 793 794 -787
		mu 0 3 384 388 385
		f 3 -794 -793 795
		mu 0 3 388 384 386
		f 3 796 -795 797
		mu 0 3 389 385 388
		f 3 -797 798 799
		mu 0 3 385 389 57
		f 3 800 801 802
		mu 0 3 390 386 391
		f 3 -801 803 -796
		mu 0 3 386 390 388
		f 3 804 805 -798
		mu 0 3 388 392 389
		f 3 -805 -804 806
		mu 0 3 392 388 390
		f 3 807 -806 808
		mu 0 3 393 389 392
		f 3 -808 809 810
		mu 0 3 389 393 62
		f 3 811 812 813
		mu 0 3 394 390 395
		f 3 -812 814 -807
		mu 0 3 390 394 392
		f 3 815 -809 816
		mu 0 3 396 393 392
		f 3 -817 -815 817
		mu 0 3 396 392 394
		f 3 818 -816 819
		mu 0 3 67 393 396
		f 3 -819 -121 820
		mu 0 3 393 67 65
		f 3 821 822 823
		mu 0 3 397 394 398
		f 3 -822 824 -818
		mu 0 3 394 397 396
		f 3 825 -125 -820
		mu 0 3 396 69 67
		f 3 -826 -825 826
		mu 0 3 69 396 397
		f 3 827 828 829
		mu 0 3 399 398 400
		f 3 -828 830 -824
		mu 0 3 398 399 397
		f 3 831 -129 -827
		mu 0 3 397 71 69
		f 3 -832 -831 832
		mu 0 3 71 397 399
		f 3 833 834 835
		mu 0 3 401 400 402
		f 3 -834 836 -830
		mu 0 3 400 401 399
		f 3 837 -133 -833
		mu 0 3 399 73 71
		f 3 -838 -837 838
		mu 0 3 73 399 401
		f 3 839 840 841
		mu 0 3 403 402 404
		f 3 -840 842 -836
		mu 0 3 402 403 401
		f 3 843 -137 -839
		mu 0 3 401 75 73
		f 3 -844 -843 844
		mu 0 3 75 401 403
		f 3 845 846 847
		mu 0 3 405 404 406
		f 3 -846 848 -842
		mu 0 3 404 405 403
		f 3 849 -141 -845
		mu 0 3 403 77 75
		f 3 -850 -849 850
		mu 0 3 77 403 405
		f 3 851 852 853
		mu 0 3 407 406 408
		f 3 -852 854 -848
		mu 0 3 406 407 405
		f 3 855 -145 -851
		mu 0 3 405 79 77
		f 3 -856 -855 856
		mu 0 3 79 405 407
		f 3 857 858 859
		mu 0 3 409 408 410
		f 3 -858 860 -854
		mu 0 3 408 409 407
		f 3 861 -149 -857
		mu 0 3 407 81 79
		f 3 -862 -861 862
		mu 0 3 81 407 409
		f 3 863 864 865
		mu 0 3 411 410 412
		f 3 -864 866 -860
		mu 0 3 410 411 409
		f 3 867 -153 -863
		mu 0 3 409 83 81
		f 3 -868 -867 868
		mu 0 3 83 409 411
		f 3 869 870 871
		mu 0 3 413 412 414
		f 3 -870 872 -866
		mu 0 3 412 413 411
		f 3 -157 -869 873
		mu 0 3 85 83 411
		f 3 -874 -873 874
		mu 0 3 85 411 413
		f 3 875 876 877
		mu 0 3 415 414 416
		f 3 -876 878 -872
		mu 0 3 414 415 413
		f 3 -161 -875 879
		mu 0 3 87 85 413
		f 3 -879 880 -880
		mu 0 3 413 415 87
		f 3 881 882 883
		mu 0 3 417 416 418
		f 3 -882 884 -878
		mu 0 3 416 417 415
		f 3 -881 885 -165
		mu 0 3 87 415 89
		f 3 -885 886 -886
		mu 0 3 415 417 89
		f 3 887 888 889
		mu 0 3 419 418 420
		f 3 -888 890 -884
		mu 0 3 418 419 417
		f 3 891 -891 892
		mu 0 3 91 417 419
		f 3 -892 -169 -887
		mu 0 3 417 91 89
		f 3 893 894 895
		mu 0 3 421 420 422
		f 3 -894 896 -890
		mu 0 3 420 421 419
		f 3 897 -897 898
		mu 0 3 92 419 421
		f 3 -898 -175 -893
		mu 0 3 419 92 91
		f 3 899 900 901
		mu 0 3 423 422 424
		f 3 -900 902 -896
		mu 0 3 422 423 421
		f 3 903 -179 -899
		mu 0 3 421 95 92
		f 3 -904 -903 904
		mu 0 3 95 421 423
		f 3 905 906 907
		mu 0 3 425 426 423
		f 3 -902 908 -908
		mu 0 3 423 424 425
		f 3 909 910 -183
		mu 0 3 95 426 97
		f 3 -910 -905 -907
		mu 0 3 426 95 423
		f 3 911 912 913
		mu 0 3 427 426 428
		f 3 -906 914 -913
		mu 0 3 426 425 428
		f 3 915 916 -187
		mu 0 3 97 427 99;
	setAttr ".fc[500:999]"
		f 3 -916 -911 -912
		mu 0 3 427 97 426
		f 3 917 918 919
		mu 0 3 429 427 430
		f 3 -914 920 -919
		mu 0 3 427 428 430
		f 3 921 922 -191
		mu 0 3 99 429 101
		f 3 -922 -917 -918
		mu 0 3 429 99 427
		f 3 923 924 925
		mu 0 3 431 429 432
		f 3 -920 926 -925
		mu 0 3 429 430 432
		f 3 927 -196 -195
		mu 0 3 101 431 103
		f 3 -928 -923 -924
		mu 0 3 431 101 429
		f 3 928 929 -927
		mu 0 3 430 433 432
		f 3 -929 930 931
		mu 0 3 433 430 434
		f 3 932 933 -204
		mu 0 3 108 435 111
		f 3 -933 934 -930
		mu 0 3 435 108 436
		f 3 935 -926 -935
		mu 0 3 108 105 436
		f 3 -936 936 -200
		mu 0 3 105 108 107
		f 3 937 938 -932
		mu 0 3 434 437 433
		f 3 -938 939 940
		mu 0 3 437 434 438
		f 3 -939 941 -934
		mu 0 3 435 439 111
		f 3 942 943 -941
		mu 0 3 438 440 437
		f 3 944 -944 945
		mu 0 3 441 437 440
		f 3 -209 946 947
		mu 0 3 115 112 439
		f 3 -945 -215 -948
		mu 0 3 439 118 115
		f 3 948 -943 949
		mu 0 3 442 440 438
		f 3 -949 950 951
		mu 0 3 440 442 443
		f 3 952 953 -952
		mu 0 3 443 444 440
		f 3 954 -954 955
		mu 0 3 125 440 444
		f 3 956 -225 -217
		mu 0 3 441 125 122
		f 3 -957 -946 -955
		mu 0 3 125 441 440
		f 3 957 958 -953
		mu 0 3 443 445 444
		f 3 -958 959 960
		mu 0 3 445 443 446
		f 3 961 962 -959
		mu 0 3 445 447 444
		f 3 963 -963 964
		mu 0 3 448 444 447
		f 3 965 966 -226
		mu 0 3 125 448 123
		f 3 -966 -956 -964
		mu 0 3 448 125 444
		f 3 967 968 969
		mu 0 3 449 448 450
		f 3 -965 970 -969
		mu 0 3 448 447 450
		f 3 971 972 -227
		mu 0 3 123 449 126
		f 3 -972 -967 -968
		mu 0 3 449 123 448
		f 3 973 974 975
		mu 0 3 451 449 452
		f 3 -970 976 -975
		mu 0 3 449 450 452
		f 3 977 978 -234
		mu 0 3 126 451 130
		f 3 -978 -973 -974
		mu 0 3 451 126 449
		f 3 979 980 981
		mu 0 3 453 451 454
		f 3 -976 982 -981
		mu 0 3 451 452 454
		f 3 983 984 -239
		mu 0 3 130 453 133
		f 3 -984 -979 -980
		mu 0 3 453 130 451
		f 3 985 986 987
		mu 0 3 455 453 456
		f 3 -982 988 -987
		mu 0 3 453 454 456
		f 3 989 990 991
		mu 0 3 133 455 457
		f 3 -990 -985 -986
		mu 0 3 455 133 453
		f 3 992 993 994
		mu 0 3 458 457 459
		f 3 -991 995 -994
		mu 0 3 457 455 459
		f 3 996 997 998
		mu 0 3 460 458 461
		f 3 -997 999 -993
		mu 0 3 458 460 457
		f 3 1000 -1000 -249
		mu 0 3 134 457 460
		f 3 -1001 -242 -992
		mu 0 3 457 134 133
		f 3 1001 1002 1003
		mu 0 3 462 461 463
		f 3 -998 1004 -1003
		mu 0 3 461 458 463
		f 3 1005 1006 1007
		mu 0 3 464 465 466
		f 3 -1008 -1002 1008
		mu 0 3 464 466 467
		f 3 1009 1010 -250
		mu 0 3 138 465 137
		f 3 -1010 -999 -1007
		mu 0 3 465 138 466
		f 3 1011 1012 1013
		mu 0 3 468 469 465
		f 3 -1014 -1006 1014
		mu 0 3 468 465 464
		f 3 1015 1016 -254
		mu 0 3 137 469 139
		f 3 -1016 -1011 -1013
		mu 0 3 469 137 465
		f 3 1017 1018 1019
		mu 0 3 470 471 469
		f 3 -1020 -1012 1020
		mu 0 3 470 469 468
		f 3 1021 -1017 -1019
		mu 0 3 471 139 469
		f 3 -1022 1022 -260
		mu 0 3 139 471 141
		f 3 1023 1024 1025
		mu 0 3 472 473 471
		f 3 -1018 1026 -1026
		mu 0 3 471 470 472
		f 3 1027 1028 -266
		mu 0 3 141 473 143
		f 3 -1028 -1023 -1025
		mu 0 3 473 141 471
		f 3 1029 1030 1031
		mu 0 3 474 472 475
		f 3 -1030 1032 -1024
		mu 0 3 472 474 473
		f 3 1033 -1033 1034
		mu 0 3 476 473 474
		f 3 -1034 1035 -1029
		mu 0 3 473 476 143
		f 3 -1036 1036 -264
		mu 0 3 143 476 144
		f 3 1037 -275 -1037
		mu 0 3 476 148 144
		f 3 1038 1039 1040
		mu 0 3 476 477 157
		f 3 -1039 -1035 1041
		mu 0 3 477 476 474
		f 3 1042 -1038 -1041
		mu 0 3 157 148 476
		f 3 -1043 -298 1043
		mu 0 3 148 157 155
		f 3 1044 -1032 1045
		mu 0 3 478 474 475
		f 3 -1045 1046 -1042
		mu 0 3 474 478 477
		f 3 1047 1048 1049
		mu 0 3 477 479 160
		f 3 -1048 -1047 1050
		mu 0 3 479 477 478
		f 3 1051 -1040 -1050
		mu 0 3 160 157 477
		f 3 -1052 -305 -299
		mu 0 3 157 160 156
		f 3 1052 1053 1054
		mu 0 3 480 478 481
		f 3 -1053 1055 -1051
		mu 0 3 478 480 479
		f 3 1056 -1056 1057
		mu 0 3 482 479 480
		f 3 -1057 1058 1059
		mu 0 3 479 482 483
		f 3 1060 -1049 -1060
		mu 0 3 483 160 479
		f 3 -1061 1061 -306
		mu 0 3 160 483 159
		f 3 1062 1063 -1059
		mu 0 3 482 165 483
		f 3 -1063 1064 -327
		mu 0 3 165 482 167
		f 3 -323 1065 -1064
		mu 0 3 165 162 483
		f 3 -1066 -310 -1062
		mu 0 3 483 162 159
		f 3 1066 1067 1068
		mu 0 3 484 482 485
		f 3 -1058 1069 -1068
		mu 0 3 482 480 485
		f 3 1070 -1065 -1067
		mu 0 3 484 167 482
		f 3 -1071 1071 -331
		mu 0 3 167 484 169
		f 3 1072 1073 1074
		mu 0 3 486 484 487
		f 3 -1069 1075 -1074
		mu 0 3 484 485 487
		f 3 1076 1077 -335
		mu 0 3 169 486 171
		f 3 -1077 -1072 -1073
		mu 0 3 486 169 484
		f 3 1078 1079 1080
		mu 0 3 488 486 489
		f 3 -1075 1081 -1080
		mu 0 3 486 487 489
		f 3 1082 1083 -339
		mu 0 3 171 488 174
		f 3 -1083 -1078 -1079
		mu 0 3 488 171 486
		f 3 1084 1085 1086
		mu 0 3 490 488 491
		f 3 -1081 1087 -1086
		mu 0 3 488 489 491
		f 3 1088 1089 -341
		mu 0 3 174 490 176
		f 3 -1089 -1084 -1085
		mu 0 3 490 174 488
		f 3 1090 1091 1092
		mu 0 3 492 490 493
		f 3 -1087 1093 -1092
		mu 0 3 490 491 493
		f 3 1094 -345 -1090
		mu 0 3 490 178 176
		f 3 -1095 -1091 1095
		mu 0 3 178 490 492
		f 3 -366 1096 1097
		mu 0 3 186 184 492
		f 3 -1098 -1093 1098
		mu 0 3 186 492 493
		f 3 1099 -1096 -1097
		mu 0 3 184 178 492
		f 3 -1100 -360 -349
		mu 0 3 178 184 180
		f 3 1100 1101 -1094
		mu 0 3 491 494 493
		f 3 -1101 1102 1103
		mu 0 3 494 491 495
		f 3 -1099 1104 1105
		mu 0 3 186 493 496
		f 3 -1102 1106 -1105
		mu 0 3 493 494 496
		f 3 1107 1108 -1107
		mu 0 3 494 497 496
		f 3 -1108 1109 1110
		mu 0 3 497 494 498
		f 3 1111 1112 1113
		mu 0 3 189 496 499
		f 3 -1109 1114 -1113
		mu 0 3 496 497 499
		f 3 1115 -1106 -1112
		mu 0 3 189 186 496
		f 3 -1116 -373 -367
		mu 0 3 186 189 185
		f 3 1116 1117 -1115
		mu 0 3 497 500 499
		f 3 -1117 1118 1119
		mu 0 3 500 497 501
		f 3 1120 1121 1122
		mu 0 3 502 499 503
		f 3 -1122 -1118 1123
		mu 0 3 503 499 500
		f 3 1124 1125 -374
		mu 0 3 189 502 188
		f 3 -1125 -1114 -1121
		mu 0 3 502 189 499
		f 3 1126 1127 -393
		mu 0 3 195 502 197
		f 3 -1128 -1123 1128
		mu 0 3 197 502 503
		f 3 1129 -389 -379
		mu 0 3 188 195 191
		f 3 -1130 -1126 -1127
		mu 0 3 195 188 502
		f 3 1130 1131 1132
		mu 0 3 504 500 505
		f 3 -1131 1133 -1124
		mu 0 3 500 504 503
		f 3 -1129 1134 -397
		mu 0 3 197 503 199
		f 3 -1135 -1134 1135
		mu 0 3 199 503 504
		f 3 1136 -1133 1137
		mu 0 3 506 504 505
		f 3 -1137 1138 1139
		mu 0 3 504 506 507
		f 3 1140 -1136 -1140
		mu 0 3 507 199 504
		f 3 -1141 1141 -402
		mu 0 3 199 507 201
		f 3 1142 -1139 1143
		mu 0 3 508 507 506
		f 3 -1143 1144 1145
		mu 0 3 507 508 509
		f 3 1146 -1142 -1146
		mu 0 3 509 201 507
		f 3 -1147 1147 -406
		mu 0 3 201 509 203
		f 3 1148 1149 -1145
		mu 0 3 508 510 509
		f 3 -1149 1150 1151
		mu 0 3 510 508 511
		f 3 -1148 1152 -410
		mu 0 3 203 509 205
		f 3 -1150 1153 -1153
		mu 0 3 509 510 205
		f 3 1154 1155 -1152
		mu 0 3 512 513 514
		f 3 -1155 1156 1157
		mu 0 3 513 512 515
		f 3 1158 1159 -1156
		mu 0 3 513 209 514
		f 3 -1154 -1160 -414
		mu 0 3 206 514 209
		f 3 1160 1161 -1158
		mu 0 3 515 516 513
		f 3 -1161 1162 1163
		mu 0 3 516 515 517
		f 3 1164 1165 -1162
		mu 0 3 516 211 513
		f 3 -1159 -1166 -418
		mu 0 3 209 513 211
		f 3 1166 1167 -1164
		mu 0 3 517 518 516
		f 3 -1167 1168 1169
		mu 0 3 518 517 519
		f 3 1170 1171 -1168
		mu 0 3 518 213 516
		f 3 -1172 -422 -1165
		mu 0 3 516 213 211
		f 3 1172 1173 -1170
		mu 0 3 519 520 518
		f 3 -1173 1174 1175
		mu 0 3 520 519 521
		f 3 1176 1177 -1174
		mu 0 3 520 215 518
		f 3 -1178 -426 -1171
		mu 0 3 518 215 213
		f 3 1178 1179 -1176
		mu 0 3 521 522 520
		f 3 -1179 1180 1181
		mu 0 3 522 521 523
		f 3 1182 1183 -1180
		mu 0 3 522 217 520
		f 3 -1184 -430 -1177
		mu 0 3 520 217 215
		f 3 1184 1185 -1182
		mu 0 3 523 524 522
		f 3 -1185 1186 1187
		mu 0 3 524 523 525
		f 3 1188 1189 -1186
		mu 0 3 524 219 522
		f 3 -1183 -1190 -434
		mu 0 3 217 522 219
		f 3 1190 1191 -1188
		mu 0 3 525 526 524
		f 3 -1191 1192 1193
		mu 0 3 526 525 527
		f 3 1194 1195 -1192
		mu 0 3 526 221 524
		f 3 -1189 -1196 -438
		mu 0 3 219 524 221
		f 3 1196 -1194 1197
		mu 0 3 528 526 527
		f 3 -1197 1198 1199
		mu 0 3 526 528 529
		f 3 1200 -1195 -1200
		mu 0 3 529 221 526
		f 3 -1201 1201 -441
		mu 0 3 221 529 222
		f 3 1202 -1199 1203
		mu 0 3 530 529 528
		f 3 -1203 1204 1205
		mu 0 3 529 530 531
		f 3 1206 -1202 -1206
		mu 0 3 531 222 529
		f 3 -1207 1207 -445
		mu 0 3 222 531 224
		f 3 1208 -1205 1209
		mu 0 3 532 531 530
		f 3 -1209 1210 1211
		mu 0 3 531 532 533
		f 3 1212 -1208 -1212
		mu 0 3 533 224 531
		f 3 -1213 1213 -449
		mu 0 3 224 533 226
		f 3 1214 -1211 1215
		mu 0 3 534 533 532
		f 3 -1215 1216 1217
		mu 0 3 533 534 535
		f 3 1218 -1214 -1218
		mu 0 3 535 226 533
		f 3 -1219 1219 -453
		mu 0 3 226 535 228
		f 3 1220 1221 -1217
		mu 0 3 534 536 535
		f 3 -1221 1222 1223
		mu 0 3 536 534 537
		f 3 1224 -1220 -1222
		mu 0 3 536 228 535
		f 3 -1225 1225 -457
		mu 0 3 228 536 230
		f 3 1226 -1224 1227
		mu 0 3 538 536 537
		f 3 -1227 1228 1229
		mu 0 3 536 538 539
		f 3 1230 -1226 -1230
		mu 0 3 539 230 536
		f 3 -1231 1231 -461
		mu 0 3 230 539 232
		f 3 1232 -1229 1233
		mu 0 3 540 539 538
		f 3 -1233 1234 1235
		mu 0 3 539 540 541
		f 3 1236 -1232 -1236
		mu 0 3 541 232 539
		f 3 -1237 1237 -465
		mu 0 3 232 541 234
		f 3 1238 1239 -1235
		mu 0 3 540 542 541
		f 3 -1239 1240 1241
		mu 0 3 542 540 543
		f 3 1242 1243 -1240
		mu 0 3 542 236 541
		f 3 -1244 -469 -1238
		mu 0 3 541 236 234
		f 3 1244 1245 -1242
		mu 0 3 543 544 542
		f 3 -1245 1246 1247
		mu 0 3 544 543 545
		f 3 1248 1249 -1246
		mu 0 3 544 238 542
		f 3 -1250 -473 -1243
		mu 0 3 542 238 236
		f 3 1250 -1248 1251
		mu 0 3 546 544 545
		f 3 -1251 1252 1253
		mu 0 3 544 546 547
		f 3 1254 -1249 -1254
		mu 0 3 547 238 544
		f 3 -1255 1255 -477
		mu 0 3 238 547 240
		f 3 1256 1257 -1253
		mu 0 3 546 548 547
		f 3 -1257 1258 1259
		mu 0 3 548 546 549
		f 3 1260 1261 -1258
		mu 0 3 548 243 547
		f 3 -1262 -482 -1256
		mu 0 3 547 243 240
		f 3 1262 1263 -1260
		mu 0 3 549 550 548
		f 3 -1263 1264 1265
		mu 0 3 550 549 551
		f 3 1266 1267 -1264
		mu 0 3 550 245 548
		f 3 -1268 -486 -1261
		mu 0 3 548 245 243
		f 3 1268 1269 -1266
		mu 0 3 551 552 550
		f 3 -1269 1270 1271
		mu 0 3 552 551 553
		f 3 1272 1273 -1270
		mu 0 3 552 247 550
		f 3 -1274 -490 -1267
		mu 0 3 550 247 245
		f 3 1274 1275 -1272
		mu 0 3 553 554 552
		f 3 -1275 1276 1277
		mu 0 3 554 553 555
		f 3 1278 1279 -1276
		mu 0 3 554 249 552
		f 3 -1280 -494 -1273
		mu 0 3 552 249 247
		f 3 1280 1281 -1278
		mu 0 3 555 556 554
		f 3 -1281 1282 1283
		mu 0 3 556 555 557
		f 3 1284 1285 -1282
		mu 0 3 556 251 554
		f 3 -1286 -498 -1279
		mu 0 3 554 251 249
		f 3 1286 1287 -1284
		mu 0 3 557 558 556
		f 3 -1287 1288 1289
		mu 0 3 558 557 559
		f 3 1290 1291 -1288
		mu 0 3 558 253 556
		f 3 -1292 -501 -1285
		mu 0 3 556 253 251
		f 3 1292 1293 1294
		mu 0 3 560 559 561
		f 3 -1293 1295 -1290
		mu 0 3 559 560 558
		f 3 1296 -1291 -1296
		mu 0 3 560 253 558
		f 3 -1297 1297 -505
		mu 0 3 253 560 254
		f 3 1298 1299 1300
		mu 0 3 562 561 563
		f 3 -1299 1301 -1295
		mu 0 3 561 562 560
		f 3 1302 -1298 -1302
		mu 0 3 562 254 560
		f 3 -1303 1303 -511
		mu 0 3 254 562 256
		f 3 1304 1305 1306
		mu 0 3 562 564 565
		f 3 -1305 -1301 1307
		mu 0 3 564 562 563
		f 3 1308 -1304 -1307
		mu 0 3 565 256 562
		f 3 -1309 1309 -515
		mu 0 3 256 565 258
		f 3 1310 1311 1312
		mu 0 3 566 567 565
		f 3 -1313 -1306 1313
		mu 0 3 566 565 564
		f 3 1314 -1310 -1312
		mu 0 3 567 258 565
		f 3 -1315 1315 -519
		mu 0 3 258 567 260
		f 3 1316 1317 1318
		mu 0 3 568 569 567
		f 3 -1319 -1311 1319
		mu 0 3 568 567 566
		f 3 1320 -1316 -1318
		mu 0 3 569 260 567
		f 3 -1321 1321 -523
		mu 0 3 260 569 262
		f 3 1322 1323 1324
		mu 0 3 570 568 571
		f 3 -1323 1325 -1317
		mu 0 3 568 570 569
		f 3 1326 -1326 1327
		mu 0 3 264 569 570
		f 3 -1327 -527 -1322
		mu 0 3 569 264 262
		f 3 1328 1329 1330
		mu 0 3 572 573 574
		f 3 -1331 -1325 1331
		mu 0 3 572 574 575
		f 3 1332 -1328 -1330
		mu 0 3 573 269 574
		f 3 -1333 1333 -531
		mu 0 3 269 573 266
		f 3 1334 1335 1336
		mu 0 3 576 577 573
		f 3 -1337 -1329 1337
		mu 0 3 576 573 572
		f 3 1338 -1334 -1336
		mu 0 3 577 266 573
		f 3 -1339 1339 -533
		mu 0 3 266 577 271
		f 3 1340 1341 1342
		mu 0 3 578 579 577
		f 3 -1343 -1335 1343
		mu 0 3 578 577 576
		f 3 1344 -1340 -1342
		mu 0 3 579 271 577
		f 3 -1345 1345 -537
		mu 0 3 271 579 273
		f 3 1346 1347 1348
		mu 0 3 580 581 579
		f 3 -1349 -1341 1349
		mu 0 3 580 579 578
		f 3 1350 -1348 1351
		mu 0 3 275 579 581
		f 3 -1351 -541 -1346
		mu 0 3 579 275 273
		f 3 1352 1353 1354
		mu 0 3 582 583 581
		f 3 -1355 -1347 1355
		mu 0 3 582 581 580
		f 3 1356 -1354 1357
		mu 0 3 277 581 583
		f 3 -1357 -545 -1352
		mu 0 3 581 277 275
		f 3 1358 1359 1360
		mu 0 3 584 585 583
		f 3 -1361 -1353 1361
		mu 0 3 584 583 582
		f 3 1362 -1360 1363
		mu 0 3 279 583 585
		f 3 -1363 -549 -1358
		mu 0 3 583 279 277
		f 3 1364 1365 1366
		mu 0 3 586 587 585
		f 3 -1367 -1359 1367
		mu 0 3 586 585 584
		f 3 1368 -1364 -1366
		mu 0 3 587 279 585
		f 3 -1369 1369 -553
		mu 0 3 279 587 281
		f 3 1370 1371 1372
		mu 0 3 305 588 587
		f 3 -1373 -1365 1373
		mu 0 3 305 587 586
		f 3 1374 -1370 -1372
		mu 0 3 588 281 587
		f 3 -1375 1375 -559
		mu 0 3 281 588 282
		f 3 -601 1376 1377
		mu 0 3 301 300 588
		f 3 -1371 -611 -1378
		mu 0 3 588 305 301
		f 3 1378 1379 -563
		mu 0 3 282 300 284
		f 3 -1379 -1376 -1377
		mu 0 3 300 282 588
		f 3 -612 -1374 1380
		mu 0 3 306 305 586
		f 3 -1381 1381 -623
		mu 0 3 306 586 311
		f 3 1382 -1382 -1368
		mu 0 3 584 311 586
		f 3 -1383 1383 1384
		mu 0 3 311 584 589
		f 3 -624 -1385 1385
		mu 0 3 310 311 589
		f 3 -1386 1386 -633
		mu 0 3 310 589 315
		f 3 1387 -1384 -1362
		mu 0 3 582 589 584
		f 3 -1388 1388 1389
		mu 0 3 589 582 590
		f 3 -1387 1390 1391
		mu 0 3 315 589 591
		f 3 -1390 1392 -1391
		mu 0 3 589 590 591
		f 3 1393 -645 -634
		mu 0 3 315 321 316
		f 3 -1394 -1392 1394
		mu 0 3 321 315 591
		f 3 1395 1396 -1393
		mu 0 3 590 592 591
		f 3 -1396 1397 1398
		mu 0 3 592 590 593
		f 3 -1395 1399 1400
		mu 0 3 321 591 594
		f 3 -1397 1401 -1400
		mu 0 3 591 592 594
		f 3 1402 -656 -646
		mu 0 3 321 326 320
		f 3 -1403 -1401 1403
		mu 0 3 326 321 594
		f 3 1404 1405 -1402
		mu 0 3 592 595 594
		f 3 -1405 1406 1407
		mu 0 3 595 592 596
		f 3 -1404 1408 1409
		mu 0 3 326 594 597
		f 3 -1406 1410 -1409
		mu 0 3 594 595 597
		f 3 1411 -667 -657
		mu 0 3 326 331 325
		f 3 -1412 -1410 1412
		mu 0 3 331 326 597
		f 3 1413 1414 -1411
		mu 0 3 595 598 597
		f 3 -1414 1415 1416
		mu 0 3 598 595 599
		f 3 -1413 1417 1418
		mu 0 3 331 597 600
		f 3 -1415 1419 -1418
		mu 0 3 597 598 600
		f 3 1420 -678 -668
		mu 0 3 331 336 330
		f 3 -1421 -1419 1421
		mu 0 3 336 331 600
		f 3 1422 -1420 1423
		mu 0 3 601 600 598
		f 3 -1423 1424 1425
		mu 0 3 600 601 602
		f 3 1426 1427 1428
		mu 0 3 336 602 603
		f 3 -1427 -1422 -1426
		mu 0 3 602 336 600
		f 3 -679 -1429 1429
		mu 0 3 335 336 603
		f 3 -1430 1430 -687
		mu 0 3 335 603 340
		f 3 1431 1432 -1428
		mu 0 3 602 604 603
		f 3 -1433 1433 1434
		mu 0 3 603 604 605
		f 3 1435 1436 1437
		mu 0 3 340 605 606
		f 3 -1436 -1431 -1435
		mu 0 3 605 340 603
		f 3 -689 -1438 1438
		mu 0 3 341 340 606
		f 3 -1439 1439 -698
		mu 0 3 341 606 345
		f 3 1440 1441 -1437
		mu 0 3 607 608 609
		f 3 -1441 1442 1443
		mu 0 3 608 607 610
		f 3 1444 1445 1446
		mu 0 3 611 608 612
		f 3 -1445 -1440 -1442
		mu 0 3 608 611 609
		f 3 -700 -1447 1447
		mu 0 3 350 611 612
		f 3 -1448 1448 -709
		mu 0 3 350 612 351
		f 3 -1446 1449 1450
		mu 0 3 612 608 613
		f 3 -1451 1451 1452
		mu 0 3 612 613 614
		f 3 1453 1454 1455
		mu 0 3 351 614 615
		f 3 -1454 -1449 -1453
		mu 0 3 614 351 612
		f 3 -711 -1456 1456
		mu 0 3 353 351 615
		f 3 -1457 1457 -720
		mu 0 3 353 615 358
		f 3 1458 1459 -1455
		mu 0 3 614 616 615
		f 3 -1459 1460 1461
		mu 0 3 616 614 617
		f 3 1462 1463 1464
		mu 0 3 358 616 618
		f 3 -1463 -1458 -1460
		mu 0 3 616 358 615
		f 3 1465 -722 -1465
		mu 0 3 618 359 358
		f 3 -1466 1466 -731
		mu 0 3 359 618 363
		f 3 -1464 1467 1468
		mu 0 3 618 616 619
		f 3 -1469 1469 1470
		mu 0 3 618 619 620
		f 3 1471 1472 1473
		mu 0 3 363 620 621
		f 3 -1472 -1467 -1471
		mu 0 3 620 363 618
		f 3 1474 -743 -733
		mu 0 3 363 369 364
		f 3 -1475 -1474 1475
		mu 0 3 369 363 621
		f 3 1476 1477 1478
		mu 0 3 622 620 623
		f 3 -1477 1479 -1473
		mu 0 3 620 622 621
		f 3 1480 -1476 1481
		mu 0 3 624 369 621
		f 3 -1482 -1480 1482
		mu 0 3 624 621 622
		f 3 1483 -1481 1484
		mu 0 3 372 369 624
		f 3 -1484 -753 -744
		mu 0 3 369 372 368
		f 3 1485 1486 1487
		mu 0 3 625 622 626
		f 3 -1486 1488 -1483
		mu 0 3 622 625 624
		f 3 1489 -1489 1490
		mu 0 3 374 624 625
		f 3 -759 -1485 -1490
		mu 0 3 374 372 624
		f 3 1491 1492 1493
		mu 0 3 627 626 628
		f 3 -1492 1494 -1488
		mu 0 3 626 627 625
		f 3 1495 -1495 1496
		mu 0 3 629 625 627
		f 3 1497 -1491 -1496
		mu 0 3 629 374 625
		f 3 1498 -1498 1499
		mu 0 3 378 374 629
		f 3 -1499 -769 -760
		mu 0 3 374 378 373
		f 3 1500 1501 1502
		mu 0 3 630 627 631
		f 3 -1501 1503 -1497
		mu 0 3 627 630 629
		f 3 1504 -1500 1505
		mu 0 3 632 378 629
		f 3 -1506 -1504 1506
		mu 0 3 632 629 630
		f 3 1507 -1505 1508
		mu 0 3 383 378 632
		f 3 -1508 -780 -770
		mu 0 3 378 383 377
		f 3 1509 1510 1511
		mu 0 3 633 630 634
		f 3 -1510 1512 -1507
		mu 0 3 630 633 632
		f 3 1513 1514 -1509
		mu 0 3 632 635 383
		f 3 -1514 -1513 1515
		mu 0 3 635 632 633
		f 3 1516 -1515 1517
		mu 0 3 387 383 635
		f 3 -1517 -791 -781
		mu 0 3 383 387 382
		f 3 1518 1519 1520
		mu 0 3 636 633 637
		f 3 -1519 1521 -1516
		mu 0 3 633 636 635
		f 3 1522 1523 -1518
		mu 0 3 635 638 387
		f 3 -1523 -1522 1524
		mu 0 3 638 635 636
		f 3 1525 -1524 1526
		mu 0 3 391 387 638
		f 3 -1526 -802 -792
		mu 0 3 387 391 386
		f 3 1527 1528 1529
		mu 0 3 639 636 640
		f 3 -1528 1530 -1525
		mu 0 3 636 639 638
		f 3 1531 1532 -1527
		mu 0 3 638 641 391
		f 3 -1532 -1531 1533
		mu 0 3 641 638 639
		f 3 1534 -1533 1535
		mu 0 3 395 391 641
		f 3 -1535 -813 -803
		mu 0 3 391 395 390
		f 3 1536 1537 1538
		mu 0 3 642 639 643
		f 3 -1537 1539 -1534
		mu 0 3 639 642 641
		f 3 1540 -1536 1541
		mu 0 3 644 395 641
		f 3 -1542 -1540 1542
		mu 0 3 644 641 642
		f 3 1543 -1541 1544
		mu 0 3 398 395 644
		f 3 -1544 -823 -814
		mu 0 3 395 398 394
		f 3 1545 1546 1547
		mu 0 3 645 642 646
		f 3 -1546 1548 -1543
		mu 0 3 642 645 644
		f 3 -829 -1545 1549
		mu 0 3 400 398 644
		f 3 -1550 -1549 1550
		mu 0 3 400 644 645
		f 3 1551 1552 1553
		mu 0 3 647 646 648
		f 3 -1552 1554 -1548
		mu 0 3 646 647 645
		f 3 -835 -1551 1555
		mu 0 3 402 400 645
		f 3 -1556 -1555 1556
		mu 0 3 402 645 647
		f 3 1557 1558 1559
		mu 0 3 649 648 650
		f 3 -1558 1560 -1554
		mu 0 3 648 649 647
		f 3 1561 -1561 1562
		mu 0 3 404 647 649
		f 3 -841 -1557 -1562
		mu 0 3 404 402 647
		f 3 1563 1564 1565
		mu 0 3 651 650 652
		f 3 -1564 1566 -1560
		mu 0 3 650 651 649
		f 3 -847 -1563 1567
		mu 0 3 406 404 649
		f 3 -1568 -1567 1568
		mu 0 3 406 649 651
		f 3 1569 1570 1571
		mu 0 3 653 652 654
		f 3 -1570 1572 -1566
		mu 0 3 652 653 651
		f 3 -853 -1569 1573
		mu 0 3 408 406 651
		f 3 -1574 -1573 1574
		mu 0 3 408 651 653
		f 3 1575 1576 1577
		mu 0 3 655 654 656
		f 3 -1576 1578 -1572
		mu 0 3 654 655 653
		f 3 -859 -1575 1579
		mu 0 3 410 408 653
		f 3 -1580 -1579 1580
		mu 0 3 410 653 655
		f 3 1581 1582 1583
		mu 0 3 657 656 658
		f 3 -1582 1584 -1578
		mu 0 3 656 657 655
		f 3 -865 -1581 1585
		mu 0 3 412 410 655
		f 3 -1586 -1585 1586
		mu 0 3 412 655 657
		f 3 1587 1588 1589
		mu 0 3 659 658 660
		f 3 -1588 1590 -1584
		mu 0 3 658 659 657
		f 3 -871 -1587 1591
		mu 0 3 414 412 657
		f 3 -1592 -1591 1592
		mu 0 3 414 657 659
		f 3 1593 1594 1595
		mu 0 3 661 660 662
		f 3 -1594 1596 -1590
		mu 0 3 660 661 659
		f 3 -877 -1593 1597
		mu 0 3 416 414 659
		f 3 -1598 -1597 1598
		mu 0 3 416 659 661
		f 3 1599 1600 1601
		mu 0 3 663 661 664
		f 3 -1596 1602 -1601
		mu 0 3 661 662 664
		f 3 1603 1604 -883
		mu 0 3 416 663 418
		f 3 -1604 -1599 -1600
		mu 0 3 663 416 661
		f 3 1605 1606 1607
		mu 0 3 665 664 666
		f 3 -1606 1608 -1602
		mu 0 3 664 665 663
		f 3 1609 -889 -1605
		mu 0 3 663 420 418
		f 3 -1610 -1609 1610
		mu 0 3 420 663 665
		f 3 1611 1612 1613
		mu 0 3 667 666 668
		f 3 -1612 1614 -1608
		mu 0 3 666 667 665
		f 3 1615 -895 -1611
		mu 0 3 665 422 420
		f 3 -1616 -1615 1616
		mu 0 3 422 665 667
		f 3 1617 1618 1619
		mu 0 3 669 668 670
		f 3 -1618 1620 -1614
		mu 0 3 668 669 667
		f 3 1621 1622 -901
		mu 0 3 422 669 424
		f 3 -1622 -1617 -1621
		mu 0 3 669 422 667
		f 3 1623 1624 1625
		mu 0 3 671 670 672
		f 3 -1624 1626 -1620
		mu 0 3 670 671 669
		f 3 1627 -1623 -1627
		mu 0 3 671 424 669
		f 3 -1628 1628 -909
		mu 0 3 424 671 425
		f 3 1629 1630 1631
		mu 0 3 673 671 442
		f 3 -1626 1632 -1631
		mu 0 3 671 672 442
		f 3 1633 1634 -915
		mu 0 3 425 673 428
		f 3 -1634 -1629 -1630
		mu 0 3 673 425 671
		f 3 1635 1636 -940
		mu 0 3 434 673 438
		f 3 -1632 -950 -1637
		mu 0 3 673 442 438
		f 3 1637 -931 -921
		mu 0 3 428 434 430
		f 3 -1638 -1635 -1636
		mu 0 3 434 428 673
		f 3 1638 1639 -1625
		mu 0 3 670 674 672
		f 3 1640 -1640 1641
		mu 0 3 446 672 674
		f 3 -1633 1642 -951
		mu 0 3 442 672 443
		f 3 -1641 -960 -1643
		mu 0 3 672 446 443
		f 3 1643 1644 -1639
		mu 0 3 670 675 674
		f 3 -1644 -1619 1645
		mu 0 3 675 670 668
		f 3 1646 1647 1648
		mu 0 3 676 674 677
		f 3 -1645 1649 -1648
		mu 0 3 674 675 677
		f 3 1650 1651 -961
		mu 0 3 446 676 445
		f 3 -1651 -1642 -1647
		mu 0 3 676 446 674
		f 3 1652 1653 1654
		mu 0 3 678 676 679
		f 3 -1649 1655 -1654
		mu 0 3 676 677 679;
	setAttr ".fc[1000:1499]"
		f 3 1656 1657 -962
		mu 0 3 445 678 447
		f 3 -1657 -1652 -1653
		mu 0 3 678 445 676
		f 3 1658 1659 1660
		mu 0 3 680 678 681
		f 3 -1655 1661 -1660
		mu 0 3 678 679 681
		f 3 1662 1663 -971
		mu 0 3 447 680 450
		f 3 -1663 -1658 -1659
		mu 0 3 680 447 678
		f 3 1664 1665 1666
		mu 0 3 682 680 683
		f 3 -1661 1667 -1666
		mu 0 3 680 681 683
		f 3 1668 1669 -977
		mu 0 3 450 682 452
		f 3 -1669 -1664 -1665
		mu 0 3 682 450 680
		f 3 1670 1671 1672
		mu 0 3 684 682 685
		f 3 -1667 1673 -1672
		mu 0 3 682 683 685
		f 3 1674 1675 -983
		mu 0 3 452 684 454
		f 3 -1675 -1670 -1671
		mu 0 3 684 452 682
		f 3 1676 1677 1678
		mu 0 3 686 684 687
		f 3 -1673 1679 -1678
		mu 0 3 684 685 687
		f 3 1680 1681 -989
		mu 0 3 454 686 456
		f 3 -1681 -1676 -1677
		mu 0 3 686 454 684
		f 3 1682 1683 1684
		mu 0 3 688 686 689
		f 3 -1679 1685 -1684
		mu 0 3 686 687 689
		f 3 1686 1687 1688
		mu 0 3 456 688 690
		f 3 -1687 -1682 -1683
		mu 0 3 688 456 686
		f 3 1689 1690 1691
		mu 0 3 691 690 692
		f 3 -1688 1692 -1691
		mu 0 3 690 688 692
		f 3 1693 1694 1695
		mu 0 3 459 691 693
		f 3 -1694 1696 -1690
		mu 0 3 691 459 690
		f 3 1697 -1697 -996
		mu 0 3 455 690 459
		f 3 -1698 -988 -1689
		mu 0 3 690 455 456
		f 3 1698 1699 1700
		mu 0 3 694 693 695
		f 3 -1695 1701 -1700
		mu 0 3 693 691 695
		f 3 1702 1703 1704
		mu 0 3 463 694 696
		f 3 -1703 1705 -1699
		mu 0 3 694 463 693
		f 3 1706 -1706 -1005
		mu 0 3 458 693 463
		f 3 -1707 -995 -1696
		mu 0 3 693 458 459
		f 3 1707 1708 1709
		mu 0 3 697 696 698
		f 3 -1704 1710 -1709
		mu 0 3 696 694 698
		f 3 1711 1712 1713
		mu 0 3 699 697 700
		f 3 -1712 1714 -1708
		mu 0 3 697 699 696
		f 3 1715 -1715 1716
		mu 0 3 462 696 699
		f 3 -1716 -1004 -1705
		mu 0 3 696 462 463
		f 3 1717 1718 1719
		mu 0 3 701 702 703
		f 3 -1714 1720 -1720
		mu 0 3 703 704 701
		f 3 1721 1722 -1009
		mu 0 3 467 702 464
		f 3 -1722 -1717 -1719
		mu 0 3 702 467 703
		f 3 1723 1724 1725
		mu 0 3 705 706 702
		f 3 -1726 -1718 1726
		mu 0 3 705 702 701
		f 3 1727 -1723 -1725
		mu 0 3 706 464 702
		f 3 -1728 1728 -1015
		mu 0 3 464 706 468
		f 3 1729 1730 1731
		mu 0 3 707 708 706
		f 3 -1732 -1724 1732
		mu 0 3 707 706 705
		f 3 1733 -1729 -1731
		mu 0 3 708 468 706
		f 3 -1734 1734 -1021
		mu 0 3 468 708 470
		f 3 1735 1736 1737
		mu 0 3 709 710 708
		f 3 -1730 1738 -1738
		mu 0 3 708 707 709
		f 3 1739 1740 -1027
		mu 0 3 470 710 472
		f 3 -1740 -1735 -1737
		mu 0 3 710 470 708
		f 3 1741 1742 1743
		mu 0 3 711 709 712
		f 3 -1742 1744 -1736
		mu 0 3 709 711 710
		f 3 1745 -1745 1746
		mu 0 3 475 710 711
		f 3 -1746 -1031 -1741
		mu 0 3 710 475 472
		f 3 1747 1748 1749
		mu 0 3 713 481 711
		f 3 -1750 -1744 1750
		mu 0 3 713 711 712
		f 3 1751 -1749 -1054
		mu 0 3 478 711 481
		f 3 -1752 -1046 -1747
		mu 0 3 711 478 475
		f 3 1752 1753 1754
		mu 0 3 714 712 715
		f 3 -1753 1755 -1751
		mu 0 3 712 714 713
		f 3 -1076 1756 1757
		mu 0 3 487 485 713
		f 3 -1756 1758 -1758
		mu 0 3 713 714 487
		f 3 1759 -1070 -1055
		mu 0 3 481 485 480
		f 3 -1760 -1748 -1757
		mu 0 3 485 481 713
		f 3 1760 1761 1762
		mu 0 3 716 714 717
		f 3 -1755 1763 -1762
		mu 0 3 714 715 717
		f 3 -1082 -1759 1764
		mu 0 3 489 487 714
		f 3 -1765 -1761 1765
		mu 0 3 489 714 716
		f 3 1766 1767 1768
		mu 0 3 495 716 718
		f 3 -1763 1769 -1768
		mu 0 3 716 717 718
		f 3 -1088 -1766 1770
		mu 0 3 491 489 716
		f 3 -1771 -1767 -1103
		mu 0 3 491 716 495
		f 3 1771 1772 -1770
		mu 0 3 717 719 718
		f 3 -1772 1773 1774
		mu 0 3 719 717 720
		f 3 1775 1776 1777
		mu 0 3 498 718 721
		f 3 -1773 1778 -1777
		mu 0 3 718 719 721
		f 3 1779 -1110 -1104
		mu 0 3 495 498 494
		f 3 -1780 -1769 -1776
		mu 0 3 498 495 718
		f 3 1780 1781 -1779
		mu 0 3 719 722 721
		f 3 -1781 1782 1783
		mu 0 3 722 719 723
		f 3 1784 1785 1786
		mu 0 3 724 501 721
		f 3 -1787 -1782 1787
		mu 0 3 724 721 722
		f 3 1788 -1778 -1786
		mu 0 3 501 498 721
		f 3 -1789 -1119 -1111
		mu 0 3 498 501 497
		f 3 1789 1790 -1788
		mu 0 3 722 725 724
		f 3 -1790 1791 1792
		mu 0 3 725 722 726
		f 3 1793 1794 -1791
		mu 0 3 725 505 724
		f 3 -1794 1795 -1138
		mu 0 3 505 725 506
		f 3 1796 -1785 -1795
		mu 0 3 505 501 724
		f 3 -1797 -1132 -1120
		mu 0 3 501 505 500
		f 3 -1793 1797 1798
		mu 0 3 725 726 727
		f 3 -1799 1799 1800
		mu 0 3 725 727 728
		f 3 1801 1802 -1144
		mu 0 3 506 728 508
		f 3 -1802 -1796 -1801
		mu 0 3 728 506 725
		f 3 1803 1804 -1800
		mu 0 3 727 729 728
		f 3 -1805 1805 1806
		mu 0 3 728 729 730
		f 3 1807 1808 -1151
		mu 0 3 508 730 511
		f 3 -1808 -1803 -1807
		mu 0 3 730 508 728
		f 3 1809 1810 -1806
		mu 0 3 731 732 733
		f 3 -1810 1811 1812
		mu 0 3 732 731 734
		f 3 -1809 1813 -1157
		mu 0 3 512 733 515
		f 3 -1811 1814 -1814
		mu 0 3 733 732 515
		f 3 1815 -1813 1816
		mu 0 3 735 732 734
		f 3 -1816 1817 1818
		mu 0 3 732 735 736
		f 3 1819 1820 -1163
		mu 0 3 515 736 517
		f 3 -1820 -1815 -1819
		mu 0 3 736 515 732
		f 3 1821 -1818 1822
		mu 0 3 737 736 735
		f 3 -1822 1823 1824
		mu 0 3 736 737 738
		f 3 1825 -1821 -1825
		mu 0 3 738 517 736
		f 3 -1826 1826 -1169
		mu 0 3 517 738 519
		f 3 1827 1828 -1824
		mu 0 3 737 739 738
		f 3 -1828 1829 1830
		mu 0 3 739 737 740
		f 3 -1827 1831 -1175
		mu 0 3 519 738 521
		f 3 -1829 1832 -1832
		mu 0 3 738 739 521
		f 3 1833 1834 -1831
		mu 0 3 740 741 739
		f 3 -1834 1835 1836
		mu 0 3 741 740 742
		f 3 1837 1838 -1835
		mu 0 3 741 523 739
		f 3 -1833 -1839 -1181
		mu 0 3 521 739 523
		f 3 1839 1840 -1837
		mu 0 3 742 743 741
		f 3 -1840 1841 1842
		mu 0 3 743 742 744
		f 3 1843 1844 -1841
		mu 0 3 743 525 741
		f 3 -1845 -1187 -1838
		mu 0 3 741 525 523
		f 3 1845 1846 -1843
		mu 0 3 744 745 743
		f 3 -1846 1847 1848
		mu 0 3 745 744 746
		f 3 1849 1850 -1847
		mu 0 3 745 527 743
		f 3 -1851 -1193 -1844
		mu 0 3 743 527 525
		f 3 1851 -1849 1852
		mu 0 3 747 745 746
		f 3 -1852 1853 1854
		mu 0 3 745 747 748
		f 3 1855 -1850 -1855
		mu 0 3 748 527 745
		f 3 -1856 1856 -1198
		mu 0 3 527 748 528
		f 3 1857 -1854 1858
		mu 0 3 749 748 747
		f 3 -1858 1859 1860
		mu 0 3 748 749 750
		f 3 1861 -1857 -1861
		mu 0 3 750 528 748
		f 3 -1862 1862 -1204
		mu 0 3 528 750 530
		f 3 1863 -1860 1864
		mu 0 3 751 750 749
		f 3 -1864 1865 1866
		mu 0 3 750 751 752
		f 3 1867 -1863 -1867
		mu 0 3 752 530 750
		f 3 -1868 1868 -1210
		mu 0 3 530 752 532
		f 3 1869 -1866 1870
		mu 0 3 753 752 751
		f 3 -1870 1871 1872
		mu 0 3 752 753 754
		f 3 1873 -1869 -1873
		mu 0 3 754 532 752
		f 3 -1874 1874 -1216
		mu 0 3 532 754 534
		f 3 1875 -1872 1876
		mu 0 3 755 754 753
		f 3 -1876 1877 1878
		mu 0 3 754 755 756
		f 3 1879 -1875 -1879
		mu 0 3 756 534 754
		f 3 -1880 1880 -1223
		mu 0 3 534 756 537
		f 3 1881 -1878 1882
		mu 0 3 757 756 755
		f 3 -1882 1883 1884
		mu 0 3 756 757 758
		f 3 1885 -1881 -1885
		mu 0 3 758 537 756
		f 3 -1886 1886 -1228
		mu 0 3 537 758 538
		f 3 1887 1888 -1884
		mu 0 3 757 759 758
		f 3 -1888 1889 1890
		mu 0 3 759 757 760
		f 3 1891 1892 -1889
		mu 0 3 759 540 758
		f 3 -1893 -1234 -1887
		mu 0 3 758 540 538
		f 3 1893 1894 -1891
		mu 0 3 760 761 759
		f 3 -1894 1895 1896
		mu 0 3 761 760 762
		f 3 1897 1898 -1895
		mu 0 3 761 543 759
		f 3 -1899 -1241 -1892
		mu 0 3 759 543 540
		f 3 1899 1900 -1897
		mu 0 3 762 763 761
		f 3 -1900 1901 1902
		mu 0 3 763 762 764
		f 3 1903 1904 -1901
		mu 0 3 763 545 761
		f 3 -1905 -1247 -1898
		mu 0 3 761 545 543
		f 3 1905 1906 -1903
		mu 0 3 764 765 763
		f 3 -1906 1907 1908
		mu 0 3 765 764 766
		f 3 1909 -1904 -1907
		mu 0 3 765 545 763
		f 3 -1910 1910 -1252
		mu 0 3 545 765 546
		f 3 1911 1912 -1909
		mu 0 3 766 767 765
		f 3 -1912 1913 1914
		mu 0 3 767 766 768
		f 3 1915 1916 -1913
		mu 0 3 767 549 765
		f 3 -1917 -1259 -1911
		mu 0 3 765 549 546
		f 3 1917 1918 -1915
		mu 0 3 768 769 767
		f 3 -1918 1919 1920
		mu 0 3 769 768 770
		f 3 1921 1922 -1919
		mu 0 3 769 551 767
		f 3 -1923 -1265 -1916
		mu 0 3 767 551 549
		f 3 1923 1924 -1921
		mu 0 3 770 771 769
		f 3 -1924 1925 1926
		mu 0 3 771 770 772
		f 3 1927 1928 -1925
		mu 0 3 771 553 769
		f 3 -1929 -1271 -1922
		mu 0 3 769 553 551
		f 3 1929 1930 -1927
		mu 0 3 772 773 771
		f 3 -1930 1931 1932
		mu 0 3 773 772 774
		f 3 1933 1934 -1931
		mu 0 3 773 555 771
		f 3 -1935 -1277 -1928
		mu 0 3 771 555 553
		f 3 1935 1936 -1933
		mu 0 3 774 775 773
		f 3 -1936 1937 1938
		mu 0 3 775 774 776
		f 3 1939 1940 -1937
		mu 0 3 775 557 773
		f 3 -1941 -1283 -1934
		mu 0 3 773 557 555
		f 3 1941 1942 1943
		mu 0 3 777 776 778
		f 3 -1942 1944 -1939
		mu 0 3 776 777 775
		f 3 1945 1946 -1945
		mu 0 3 777 559 775
		f 3 -1940 -1947 -1289
		mu 0 3 557 775 559
		f 3 1947 1948 1949
		mu 0 3 779 778 780
		f 3 -1948 1950 -1944
		mu 0 3 778 779 777
		f 3 1951 -1951 1952
		mu 0 3 561 777 779
		f 3 -1952 -1294 -1946
		mu 0 3 777 561 559
		f 3 1953 1954 -1950
		mu 0 3 780 781 779
		f 3 -1954 1955 1956
		mu 0 3 781 780 782
		f 3 1957 -1953 -1955
		mu 0 3 781 561 779
		f 3 -1958 1958 -1300
		mu 0 3 561 781 563
		f 3 1959 1960 1961
		mu 0 3 783 784 781
		f 3 -1962 -1957 1962
		mu 0 3 783 781 782
		f 3 1963 -1959 -1961
		mu 0 3 784 563 781
		f 3 -1964 1964 -1308
		mu 0 3 563 784 564
		f 3 1965 1966 1967
		mu 0 3 785 786 784
		f 3 -1968 -1960 1968
		mu 0 3 785 784 783
		f 3 1969 -1965 -1967
		mu 0 3 786 564 784
		f 3 -1970 1970 -1314
		mu 0 3 564 786 566
		f 3 1971 1972 1973
		mu 0 3 787 788 786
		f 3 -1974 -1966 1974
		mu 0 3 787 786 785
		f 3 1975 -1971 -1973
		mu 0 3 788 566 786
		f 3 -1976 1976 -1320
		mu 0 3 566 788 568
		f 3 1977 1978 1979
		mu 0 3 789 787 790
		f 3 -1978 1980 -1972
		mu 0 3 787 789 788
		f 3 1981 -1981 1982
		mu 0 3 571 788 789
		f 3 -1982 -1324 -1977
		mu 0 3 788 571 568
		f 3 1983 1984 1985
		mu 0 3 791 792 793
		f 3 -1986 -1980 1986
		mu 0 3 791 793 794
		f 3 1987 -1983 -1985
		mu 0 3 792 575 793
		f 3 -1988 1988 -1332
		mu 0 3 575 792 572
		f 3 1989 1990 1991
		mu 0 3 795 796 792
		f 3 -1992 -1984 1992
		mu 0 3 795 792 791
		f 3 1993 -1989 -1991
		mu 0 3 796 572 792
		f 3 -1994 1994 -1338
		mu 0 3 572 796 576
		f 3 1995 1996 1997
		mu 0 3 797 795 596
		f 3 -1996 1998 -1990
		mu 0 3 795 797 796
		f 3 1999 -1995 -1999
		mu 0 3 797 576 796
		f 3 -2000 2000 -1344
		mu 0 3 576 797 578
		f 3 2001 -1407 -1399
		mu 0 3 593 596 592
		f 3 -2002 2002 -1998
		mu 0 3 596 593 797
		f 3 2003 -2001 -2003
		mu 0 3 593 578 797
		f 3 -2004 2004 -1350
		mu 0 3 578 593 580
		f 3 2005 -1416 -1408
		mu 0 3 596 599 595
		f 3 -2006 -1997 2006
		mu 0 3 599 596 795
		f 3 2007 2008 2009
		mu 0 3 599 791 798
		f 3 -2008 -2007 -1993
		mu 0 3 791 599 795
		f 3 -1417 -2010 2010
		mu 0 3 598 599 798
		f 3 -2011 2011 -1424
		mu 0 3 598 798 601
		f 3 -1987 2012 -2009
		mu 0 3 791 794 798
		f 3 -2013 2013 2014
		mu 0 3 798 794 799
		f 3 2015 2016 2017
		mu 0 3 601 799 800
		f 3 -2016 -2012 -2015
		mu 0 3 799 601 798
		f 3 -1425 -2018 2018
		mu 0 3 602 601 800
		f 3 -2019 2019 -1432
		mu 0 3 602 800 604
		f 3 2020 2021 -2017
		mu 0 3 801 802 803
		f 3 -2022 2022 2023
		mu 0 3 803 802 804
		f 3 2024 2025 2026
		mu 0 3 805 804 806
		f 3 -2025 -2020 -2024
		mu 0 3 804 805 803
		f 3 2027 -1443 -1434
		mu 0 3 805 610 607
		f 3 -2028 -2027 2028
		mu 0 3 610 805 806
		f 3 2029 2030 -2026
		mu 0 3 804 807 806
		f 3 -2031 2031 2032
		mu 0 3 806 807 808
		f 3 2033 2034 2035
		mu 0 3 610 808 809
		f 3 -2034 -2029 -2033
		mu 0 3 808 610 806
		f 3 -1444 -2036 2036
		mu 0 3 608 610 809
		f 3 -2037 2037 -1450
		mu 0 3 608 809 613
		f 3 2038 2039 -2035
		mu 0 3 808 810 809
		f 3 -2039 2040 2041
		mu 0 3 810 808 811
		f 3 -2038 2042 2043
		mu 0 3 613 809 812
		f 3 -2040 2044 -2043
		mu 0 3 809 810 812
		f 3 2045 -1461 -1452
		mu 0 3 613 617 614
		f 3 -2046 -2044 2046
		mu 0 3 617 613 812
		f 3 2047 2048 -2045
		mu 0 3 810 813 812
		f 3 -2048 2049 2050
		mu 0 3 813 810 814
		f 3 -2047 2051 2052
		mu 0 3 617 812 815
		f 3 -2049 2053 -2052
		mu 0 3 812 813 815
		f 3 -1462 -2053 2054
		mu 0 3 616 617 815
		f 3 -2055 2055 -1468
		mu 0 3 616 815 619
		f 3 2056 2057 -2054
		mu 0 3 813 816 815
		f 3 -2057 2058 2059
		mu 0 3 816 813 817
		f 3 -2056 2060 2061
		mu 0 3 619 815 818
		f 3 -2058 2062 -2061
		mu 0 3 815 816 818
		f 3 2063 -2062 2064
		mu 0 3 623 619 818
		f 3 -2064 -1478 -1470
		mu 0 3 619 623 620
		f 3 2065 2066 -2063
		mu 0 3 816 819 818
		f 3 -2066 2067 2068
		mu 0 3 819 816 820
		f 3 -2065 2069 2070
		mu 0 3 623 818 821
		f 3 -2067 2071 -2070
		mu 0 3 818 819 821
		f 3 2072 -2071 2073
		mu 0 3 626 623 821
		f 3 -2073 -1487 -1479
		mu 0 3 623 626 622
		f 3 2074 2075 2076
		mu 0 3 822 819 823
		f 3 -2075 2077 -2072
		mu 0 3 819 822 821
		f 3 -1493 -2074 2078
		mu 0 3 628 626 821
		f 3 -2079 -2078 2079
		mu 0 3 628 821 822
		f 3 2080 2081 2082
		mu 0 3 824 823 825
		f 3 -2081 2083 -2077
		mu 0 3 823 824 822
		f 3 2084 -2080 2085
		mu 0 3 826 628 822
		f 3 -2086 -2084 2086
		mu 0 3 826 822 824
		f 3 2087 -2085 2088
		mu 0 3 631 628 826
		f 3 -2088 -1502 -1494
		mu 0 3 628 631 627
		f 3 2089 2090 2091
		mu 0 3 827 824 828
		f 3 -2090 2092 -2087
		mu 0 3 824 827 826
		f 3 2093 -2089 2094
		mu 0 3 829 631 826
		f 3 -2095 -2093 2095
		mu 0 3 829 826 827
		f 3 2096 -2094 2097
		mu 0 3 634 631 829
		f 3 -2097 -1511 -1503
		mu 0 3 631 634 630
		f 3 2098 2099 2100
		mu 0 3 830 827 831
		f 3 -2099 2101 -2096
		mu 0 3 827 830 829
		f 3 2102 -2098 2103
		mu 0 3 832 634 829
		f 3 -2104 -2102 2104
		mu 0 3 832 829 830
		f 3 2105 -2103 2106
		mu 0 3 637 634 832
		f 3 -2106 -1520 -1512
		mu 0 3 634 637 633
		f 3 2107 2108 2109
		mu 0 3 833 830 834
		f 3 -2108 2110 -2105
		mu 0 3 830 833 832
		f 3 2111 -2107 2112
		mu 0 3 835 637 832
		f 3 -2113 -2111 2113
		mu 0 3 835 832 833
		f 3 2114 -2112 2115
		mu 0 3 640 637 835
		f 3 -2115 -1529 -1521
		mu 0 3 637 640 636
		f 3 2116 2117 2118
		mu 0 3 836 833 837
		f 3 -2117 2119 -2114
		mu 0 3 833 836 835
		f 3 2120 -2116 2121
		mu 0 3 838 640 835
		f 3 -2122 -2120 2122
		mu 0 3 838 835 836
		f 3 2123 -2121 2124
		mu 0 3 643 640 838
		f 3 -2124 -1538 -1530
		mu 0 3 640 643 639
		f 3 2125 2126 2127
		mu 0 3 839 836 840
		f 3 -2126 2128 -2123
		mu 0 3 836 839 838
		f 3 2129 -2129 2130
		mu 0 3 841 838 839
		f 3 2131 -2125 -2130
		mu 0 3 841 643 838
		f 3 2132 -2132 2133
		mu 0 3 646 643 841
		f 3 -2133 -1547 -1539
		mu 0 3 643 646 642
		f 3 2134 2135 2136
		mu 0 3 842 839 843
		f 3 -2135 2137 -2131
		mu 0 3 839 842 841
		f 3 2138 -2138 2139
		mu 0 3 648 841 842
		f 3 -1553 -2134 -2139
		mu 0 3 648 646 841
		f 3 2140 2141 2142
		mu 0 3 844 843 845
		f 3 -2141 2143 -2137
		mu 0 3 843 844 842
		f 3 -1559 -2140 2144
		mu 0 3 650 648 842
		f 3 -2145 -2144 2145
		mu 0 3 650 842 844
		f 3 2146 2147 2148
		mu 0 3 846 845 847
		f 3 -2147 2149 -2143
		mu 0 3 845 846 844
		f 3 2150 2151 -1565
		mu 0 3 650 846 652
		f 3 -2151 -2146 -2150
		mu 0 3 846 650 844
		f 3 2152 2153 2154
		mu 0 3 848 847 849
		f 3 -2153 2155 -2149
		mu 0 3 847 848 846
		f 3 -1571 -2152 2156
		mu 0 3 654 652 846
		f 3 -2157 -2156 2157
		mu 0 3 654 846 848
		f 3 2158 2159 2160
		mu 0 3 850 849 851
		f 3 -2159 2161 -2155
		mu 0 3 849 850 848
		f 3 -1577 -2158 2162
		mu 0 3 656 654 848
		f 3 -2163 -2162 2163
		mu 0 3 656 848 850
		f 3 2164 2165 2166
		mu 0 3 852 851 853
		f 3 -2165 2167 -2161
		mu 0 3 851 852 850
		f 3 -1583 -2164 2168
		mu 0 3 658 656 850
		f 3 -2169 -2168 2169
		mu 0 3 658 850 852
		f 3 2170 2171 2172
		mu 0 3 854 853 855
		f 3 -2171 2173 -2167
		mu 0 3 853 854 852
		f 3 -1589 -2170 2174
		mu 0 3 660 658 852
		f 3 -2175 -2174 2175
		mu 0 3 660 852 854
		f 3 2176 2177 2178
		mu 0 3 856 855 857
		f 3 -2177 2179 -2173
		mu 0 3 855 856 854
		f 3 -1595 -2176 2180
		mu 0 3 662 660 854
		f 3 -2181 -2180 2181
		mu 0 3 662 854 856
		f 3 2182 2183 2184
		mu 0 3 858 856 859
		f 3 -2179 2185 -2184
		mu 0 3 856 857 859
		f 3 2186 2187 -1603
		mu 0 3 662 858 664
		f 3 -2187 -2182 -2183
		mu 0 3 858 662 856
		f 3 2188 2189 2190
		mu 0 3 860 859 861
		f 3 -2189 2191 -2185
		mu 0 3 859 860 858
		f 3 2192 -2192 2193
		mu 0 3 666 858 860
		f 3 -2193 -1607 -2188
		mu 0 3 858 666 664
		f 3 2194 2195 -1650
		mu 0 3 675 861 677
		f 3 -2195 2196 -2191
		mu 0 3 861 675 860
		f 3 2197 -2197 -1646
		mu 0 3 668 860 675
		f 3 -2198 -1613 -2194
		mu 0 3 860 668 666
		f 3 2198 2199 -2190
		mu 0 3 859 862 861
		f 3 2200 -2200 2201
		mu 0 3 863 861 862
		f 3 2202 2203 -1656
		mu 0 3 677 863 679
		f 3 -2203 -2196 -2201
		mu 0 3 863 677 861
		f 3 2204 2205 2206
		mu 0 3 864 863 865
		f 3 -2202 2207 -2206
		mu 0 3 863 862 865
		f 3 2208 2209 -1662
		mu 0 3 679 864 681
		f 3 -2209 -2204 -2205
		mu 0 3 864 679 863
		f 3 2210 2211 2212
		mu 0 3 866 864 867
		f 3 -2207 2213 -2212
		mu 0 3 864 865 867
		f 3 2214 2215 -1668
		mu 0 3 681 866 683
		f 3 -2215 -2210 -2211
		mu 0 3 866 681 864
		f 3 2216 2217 2218
		mu 0 3 868 866 869
		f 3 -2213 2219 -2218
		mu 0 3 866 867 869
		f 3 2220 2221 -1674
		mu 0 3 683 868 685
		f 3 -2221 -2216 -2217
		mu 0 3 868 683 866
		f 3 2222 2223 2224
		mu 0 3 870 868 871
		f 3 -2219 2225 -2224
		mu 0 3 868 869 871
		f 3 2226 2227 -1680
		mu 0 3 685 870 687
		f 3 -2227 -2222 -2223
		mu 0 3 870 685 868
		f 3 2228 2229 2230
		mu 0 3 872 870 873
		f 3 -2225 2231 -2230
		mu 0 3 870 871 873
		f 3 2232 2233 -1686
		mu 0 3 687 872 689
		f 3 -2233 -2228 -2229
		mu 0 3 872 687 870
		f 3 2234 2235 2236
		mu 0 3 874 872 875
		f 3 -2231 2237 -2236
		mu 0 3 872 873 875
		f 3 2238 2239 2240
		mu 0 3 689 874 876
		f 3 -2239 -2234 -2235
		mu 0 3 874 689 872
		f 3 2241 2242 2243
		mu 0 3 877 876 878
		f 3 -2240 2244 -2243
		mu 0 3 876 874 878
		f 3 2245 2246 2247
		mu 0 3 692 877 879
		f 3 -2246 2248 -2242
		mu 0 3 877 692 876
		f 3 2249 -2249 -1693
		mu 0 3 688 876 692
		f 3 -2250 -1685 -2241
		mu 0 3 876 688 689
		f 3 2250 2251 2252
		mu 0 3 880 879 881
		f 3 -2247 2253 -2252
		mu 0 3 879 877 881
		f 3 2254 2255 2256
		mu 0 3 882 695 879
		f 3 -2257 -2251 2257
		mu 0 3 882 879 880
		f 3 2258 -2256 -1702
		mu 0 3 691 879 695
		f 3 -2259 -1692 -2248
		mu 0 3 879 691 692
		f 3 2259 2260 2261
		mu 0 3 883 880 884
		f 3 -2260 2262 -2258
		mu 0 3 880 883 882
		f 3 2263 2264 2265
		mu 0 3 885 698 882
		f 3 -2266 -2263 2266
		mu 0 3 885 882 883
		f 3 2267 -2255 -2265
		mu 0 3 698 695 882
		f 3 -2268 -1711 -1701
		mu 0 3 695 698 694
		f 3 2268 2269 2270
		mu 0 3 886 883 887
		f 3 -2269 2271 -2267
		mu 0 3 883 886 885
		f 3 2272 2273 2274
		mu 0 3 888 886 889
		f 3 -2273 2275 -2272
		mu 0 3 886 888 885
		f 3 2276 -2276 2277
		mu 0 3 697 885 888
		f 3 -2277 -1710 -2264
		mu 0 3 885 697 698
		f 3 2278 2279 2280
		mu 0 3 890 889 891
		f 3 -2279 2281 -2275
		mu 0 3 889 890 888
		f 3 2282 -2282 2283
		mu 0 3 700 888 890
		f 3 -2283 -1713 -2278
		mu 0 3 888 700 697
		f 3 2284 2285 2286
		mu 0 3 892 893 894
		f 3 -2287 -2281 2287
		mu 0 3 892 894 895
		f 3 2288 -2284 -2286
		mu 0 3 893 704 894
		f 3 -2289 2289 -1721
		mu 0 3 704 893 701
		f 3 2290 2291 2292
		mu 0 3 896 892 897
		f 3 -2291 2293 -2285
		mu 0 3 892 896 893
		f 3 2294 -2290 -2294
		mu 0 3 896 701 893
		f 3 -2295 2295 -1727
		mu 0 3 701 896 705
		f 3 2296 2297 2298
		mu 0 3 898 897 899
		f 3 -2297 2299 -2293
		mu 0 3 897 898 896
		f 3 2300 -2300 2301
		mu 0 3 707 896 898
		f 3 -2301 -1733 -2296
		mu 0 3 896 707 705
		f 3 2302 2303 2304
		mu 0 3 900 899 720
		f 3 -2303 2305 -2299
		mu 0 3 899 900 898
		f 3 2306 -2306 2307
		mu 0 3 709 898 900
		f 3 -2307 -1739 -2302
		mu 0 3 898 709 707
		f 3 2308 -1774 -1764
		mu 0 3 715 720 717
		f 3 -2309 2309 -2305
		mu 0 3 720 715 900
		f 3 2310 -2310 -1754
		mu 0 3 712 900 715
		f 3 -2311 -1743 -2308
		mu 0 3 900 712 709
		f 3 2311 2312 2313
		mu 0 3 723 899 901
		f 3 -2298 2314 -2313
		mu 0 3 899 897 901
		f 3 2315 -1783 -1775
		mu 0 3 720 723 719
		f 3 -2316 -2304 -2312
		mu 0 3 723 720 899
		f 3 2316 2317 -2315
		mu 0 3 897 902 901
		f 3 -2317 -2292 2318
		mu 0 3 902 897 892
		f 3 2319 2320 -1798
		mu 0 3 726 901 727
		f 3 -2318 2321 -2321
		mu 0 3 901 902 727
		f 3 2322 -1792 -1784
		mu 0 3 723 726 722
		f 3 -2323 -2314 -2320
		mu 0 3 726 723 901
		f 3 2323 -2319 -2288
		mu 0 3 895 902 892
		f 3 -2324 2324 2325
		mu 0 3 902 895 903
		f 3 2326 2327 -1804
		mu 0 3 727 903 729
		f 3 -2327 -2322 -2326
		mu 0 3 903 727 902
		f 3 2328 2329 -2325
		mu 0 3 891 904 905
		f 3 -2329 -2280 2330
		mu 0 3 904 891 889
		f 3 -2328 2331 -1812
		mu 0 3 731 905 734
		f 3 -2330 2332 -2332
		mu 0 3 905 904 734
		f 3 2333 -2331 -2274
		mu 0 3 886 904 889
		f 3 -2334 2334 2335
		mu 0 3 904 886 906
		f 3 2336 -2333 -2336
		mu 0 3 906 734 904
		f 3 -2337 2337 -1817
		mu 0 3 734 906 735
		f 3 2338 -2335 -2271
		mu 0 3 887 906 886
		f 3 -2339 2339 2340
		mu 0 3 906 887 907
		f 3 2341 2342 -1823
		mu 0 3 735 907 737
		f 3 -2342 -2338 -2341
		mu 0 3 907 735 906
		f 3 2343 2344 -2340
		mu 0 3 887 908 907
		f 3 -2344 2345 2346
		mu 0 3 908 887 909
		f 3 -2343 2347 -1830
		mu 0 3 737 907 740
		f 3 -2345 2348 -2348
		mu 0 3 907 908 740
		f 3 2349 2350 -2347
		mu 0 3 909 910 908
		f 3 -2350 2351 2352
		mu 0 3 910 909 911
		f 3 -2349 2353 -1836
		mu 0 3 740 908 742
		f 3 -2351 2354 -2354
		mu 0 3 908 910 742
		f 3 2355 2356 -2353
		mu 0 3 911 912 910
		f 3 -2356 2357 2358
		mu 0 3 912 911 913
		f 3 -2355 2359 -1842
		mu 0 3 742 910 744
		f 3 -2357 2360 -2360
		mu 0 3 910 912 744
		f 3 2361 2362 -2359
		mu 0 3 913 914 912
		f 3 -2362 2363 2364
		mu 0 3 914 913 915
		f 3 2365 2366 -2363
		mu 0 3 914 746 912
		f 3 -2361 -2367 -1848
		mu 0 3 744 912 746
		f 3 2367 -2365 2368
		mu 0 3 916 914 915
		f 3 -2368 2369 2370
		mu 0 3 914 916 917
		f 3 2371 -2366 -2371
		mu 0 3 917 746 914
		f 3 -2372 2372 -1853
		mu 0 3 746 917 747
		f 3 2373 -2370 2374
		mu 0 3 918 917 916
		f 3 -2374 2375 2376
		mu 0 3 917 918 919
		f 3 2377 -2373 -2377
		mu 0 3 919 747 917
		f 3 -2378 2378 -1859
		mu 0 3 747 919 749
		f 3 2379 -2376 2380
		mu 0 3 920 919 918
		f 3 -2380 2381 2382
		mu 0 3 919 920 921
		f 3 2383 -2379 -2383
		mu 0 3 921 749 919
		f 3 -2384 2384 -1865
		mu 0 3 749 921 751
		f 3 2385 -2382 2386
		mu 0 3 922 921 920
		f 3 -2386 2387 2388
		mu 0 3 921 922 923;
	setAttr ".fc[1500:1999]"
		f 3 2389 -2385 -2389
		mu 0 3 923 751 921
		f 3 -2390 2390 -1871
		mu 0 3 751 923 753
		f 3 2391 -2388 2392
		mu 0 3 924 923 922
		f 3 -2392 2393 2394
		mu 0 3 923 924 925
		f 3 2395 -2391 -2395
		mu 0 3 925 753 923
		f 3 -2396 2396 -1877
		mu 0 3 753 925 755
		f 3 2397 -2394 2398
		mu 0 3 926 925 924
		f 3 -2398 2399 2400
		mu 0 3 925 926 927
		f 3 2401 -2397 -2401
		mu 0 3 927 755 925
		f 3 -2402 2402 -1883
		mu 0 3 755 927 757
		f 3 2403 -2400 2404
		mu 0 3 928 927 926
		f 3 -2404 2405 2406
		mu 0 3 927 928 929
		f 3 2407 -2407 2408
		mu 0 3 760 927 929
		f 3 -2408 -1890 -2403
		mu 0 3 927 760 757
		f 3 2409 2410 -2406
		mu 0 3 928 930 929
		f 3 -2410 2411 2412
		mu 0 3 930 928 931
		f 3 2413 2414 -2411
		mu 0 3 930 762 929
		f 3 -2415 -1896 -2409
		mu 0 3 929 762 760
		f 3 2415 2416 -2413
		mu 0 3 931 932 930
		f 3 -2416 2417 2418
		mu 0 3 932 931 933
		f 3 2419 2420 -2417
		mu 0 3 932 764 930
		f 3 -2421 -1902 -2414
		mu 0 3 930 764 762
		f 3 2421 2422 -2419
		mu 0 3 933 934 932
		f 3 -2422 2423 2424
		mu 0 3 934 933 935
		f 3 2425 2426 -2423
		mu 0 3 934 766 932
		f 3 -2427 -1908 -2420
		mu 0 3 932 766 764
		f 3 2427 2428 -2425
		mu 0 3 935 936 934
		f 3 -2428 2429 2430
		mu 0 3 936 935 937
		f 3 2431 2432 -2429
		mu 0 3 936 768 934
		f 3 -2433 -1914 -2426
		mu 0 3 934 768 766
		f 3 2433 2434 -2431
		mu 0 3 937 938 936
		f 3 -2434 2435 2436
		mu 0 3 938 937 939
		f 3 2437 2438 -2435
		mu 0 3 938 770 936
		f 3 -2439 -1920 -2432
		mu 0 3 936 770 768
		f 3 2439 2440 -2437
		mu 0 3 939 940 938
		f 3 -2440 2441 2442
		mu 0 3 940 939 941
		f 3 2443 2444 -2441
		mu 0 3 940 772 938
		f 3 -2445 -1926 -2438
		mu 0 3 938 772 770
		f 3 2445 2446 -2443
		mu 0 3 941 942 940
		f 3 -2446 2447 2448
		mu 0 3 942 941 943
		f 3 2449 2450 -2447
		mu 0 3 942 774 940
		f 3 -2451 -1932 -2444
		mu 0 3 940 774 772
		f 3 2451 2452 -2449
		mu 0 3 943 944 942
		f 3 -2452 2453 2454
		mu 0 3 944 943 945
		f 3 2455 2456 -2453
		mu 0 3 944 776 942
		f 3 -2450 -2457 -1938
		mu 0 3 774 942 776
		f 3 2457 2458 2459
		mu 0 3 946 945 947
		f 3 -2458 2460 -2455
		mu 0 3 945 946 944
		f 3 2461 -2461 2462
		mu 0 3 778 944 946
		f 3 -2462 -1943 -2456
		mu 0 3 944 778 776
		f 3 2463 2464 -2460
		mu 0 3 947 948 946
		f 3 -2464 2465 2466
		mu 0 3 948 947 949
		f 3 2467 2468 -2465
		mu 0 3 948 780 946
		f 3 -2469 -1949 -2463
		mu 0 3 946 780 778
		f 3 2469 2470 2471
		mu 0 3 950 949 951
		f 3 -2470 2472 -2467
		mu 0 3 949 950 948
		f 3 2473 2474 -2473
		mu 0 3 950 782 948
		f 3 -2475 -1956 -2468
		mu 0 3 948 782 780
		f 3 2475 2476 2477
		mu 0 3 950 952 953
		f 3 -2476 -2472 2478
		mu 0 3 952 950 951
		f 3 2479 -2474 -2478
		mu 0 3 953 782 950
		f 3 -2480 2480 -1963
		mu 0 3 782 953 783
		f 3 2481 2482 2483
		mu 0 3 807 954 953
		f 3 -2484 -2477 2484
		mu 0 3 807 953 952
		f 3 2485 -2481 -2483
		mu 0 3 954 783 953
		f 3 -2486 2486 -1969
		mu 0 3 783 954 785
		f 3 -2023 2487 2488
		mu 0 3 804 802 954
		f 3 -2489 -2482 -2030
		mu 0 3 804 954 807
		f 3 2489 -2487 -2488
		mu 0 3 802 785 954
		f 3 -2490 2490 -1975
		mu 0 3 785 802 787
		f 3 -2032 -2485 2491
		mu 0 3 808 807 952
		f 3 -2492 2492 -2041
		mu 0 3 808 952 811
		f 3 -2493 2493 2494
		mu 0 3 811 952 955
		f 3 -2479 2495 -2494
		mu 0 3 952 951 955
		f 3 -2042 -2495 2496
		mu 0 3 810 811 955
		f 3 -2497 2497 -2050
		mu 0 3 810 955 814
		f 3 2498 2499 -2496
		mu 0 3 951 956 955
		f 3 -2499 -2471 2500
		mu 0 3 956 951 949
		f 3 2501 2502 -2500
		mu 0 3 956 957 955
		f 3 -2498 -2503 2503
		mu 0 3 814 955 957
		f 3 2504 -2059 -2051
		mu 0 3 814 817 813
		f 3 -2505 -2504 2505
		mu 0 3 817 814 957
		f 3 2506 2507 -2502
		mu 0 3 956 958 957
		f 3 -2507 2508 2509
		mu 0 3 958 956 959
		f 3 -2506 2510 2511
		mu 0 3 817 957 960
		f 3 -2508 2512 -2511
		mu 0 3 957 958 960
		f 3 2513 -2068 -2060
		mu 0 3 817 820 816
		f 3 -2514 -2512 2514
		mu 0 3 820 817 960
		f 3 2515 2516 -2513
		mu 0 3 958 961 960
		f 3 -2516 2517 2518
		mu 0 3 961 958 962
		f 3 2519 -2515 2520
		mu 0 3 963 820 960
		f 3 -2517 2521 -2521
		mu 0 3 960 961 963
		f 3 2522 -2520 2523
		mu 0 3 823 820 963
		f 3 -2523 -2076 -2069
		mu 0 3 820 823 819
		f 3 2524 2525 2526
		mu 0 3 964 961 965
		f 3 -2525 2527 -2522
		mu 0 3 961 964 963
		f 3 -2082 -2524 2528
		mu 0 3 825 823 963
		f 3 -2529 -2528 2529
		mu 0 3 825 963 964
		f 3 2530 2531 2532
		mu 0 3 966 965 967
		f 3 -2531 2533 -2527
		mu 0 3 965 966 964
		f 3 2534 -2530 2535
		mu 0 3 968 825 964
		f 3 -2536 -2534 2536
		mu 0 3 968 964 966
		f 3 2537 -2535 2538
		mu 0 3 828 825 968
		f 3 -2538 -2091 -2083
		mu 0 3 825 828 824
		f 3 2539 2540 2541
		mu 0 3 969 966 970
		f 3 -2540 2542 -2537
		mu 0 3 966 969 968
		f 3 2543 -2539 2544
		mu 0 3 971 828 968
		f 3 -2545 -2543 2545
		mu 0 3 971 968 969
		f 3 2546 -2544 2547
		mu 0 3 831 828 971
		f 3 -2547 -2100 -2092
		mu 0 3 828 831 827
		f 3 2548 2549 2550
		mu 0 3 972 969 973
		f 3 -2549 2551 -2546
		mu 0 3 969 972 971
		f 3 2552 -2548 2553
		mu 0 3 974 831 971
		f 3 -2554 -2552 2554
		mu 0 3 974 971 972
		f 3 2555 -2553 2556
		mu 0 3 834 831 974
		f 3 -2556 -2109 -2101
		mu 0 3 831 834 830
		f 3 2557 2558 2559
		mu 0 3 975 972 976
		f 3 -2558 2560 -2555
		mu 0 3 972 975 974
		f 3 2561 -2557 2562
		mu 0 3 977 834 974
		f 3 -2563 -2561 2563
		mu 0 3 977 974 975
		f 3 2564 -2562 2565
		mu 0 3 837 834 977
		f 3 -2565 -2118 -2110
		mu 0 3 834 837 833
		f 3 2566 2567 2568
		mu 0 3 978 975 979
		f 3 -2567 2569 -2564
		mu 0 3 975 978 977
		f 3 2570 -2566 2571
		mu 0 3 980 837 977
		f 3 -2572 -2570 2572
		mu 0 3 980 977 978
		f 3 2573 -2571 2574
		mu 0 3 840 837 980
		f 3 -2574 -2127 -2119
		mu 0 3 837 840 836
		f 3 2575 2576 2577
		mu 0 3 981 978 982
		f 3 -2576 2578 -2573
		mu 0 3 978 981 980
		f 3 2579 -2575 2580
		mu 0 3 983 840 980
		f 3 -2581 -2579 2581
		mu 0 3 983 980 981
		f 3 2582 -2580 2583
		mu 0 3 843 840 983
		f 3 -2583 -2136 -2128
		mu 0 3 840 843 839
		f 3 2584 2585 2586
		mu 0 3 984 981 985
		f 3 -2585 2587 -2582
		mu 0 3 981 984 983
		f 3 -2142 -2584 2588
		mu 0 3 845 843 983
		f 3 -2589 -2588 2589
		mu 0 3 845 983 984
		f 3 2590 2591 2592
		mu 0 3 986 984 987
		f 3 -2587 2593 -2592
		mu 0 3 984 985 987
		f 3 2594 2595 -2148
		mu 0 3 845 986 847
		f 3 -2595 -2590 -2591
		mu 0 3 986 845 984
		f 3 2596 2597 2598
		mu 0 3 988 986 989
		f 3 -2593 2599 -2598
		mu 0 3 986 987 989
		f 3 2600 2601 -2154
		mu 0 3 847 988 849
		f 3 -2601 -2596 -2597
		mu 0 3 988 847 986
		f 3 2602 2603 2604
		mu 0 3 990 988 991
		f 3 -2599 2605 -2604
		mu 0 3 988 989 991
		f 3 2606 2607 -2160
		mu 0 3 849 990 851
		f 3 -2607 -2602 -2603
		mu 0 3 990 849 988
		f 3 2608 2609 2610
		mu 0 3 992 990 993
		f 3 -2605 2611 -2610
		mu 0 3 990 991 993
		f 3 2612 2613 -2166
		mu 0 3 851 992 853
		f 3 -2613 -2608 -2609
		mu 0 3 992 851 990
		f 3 2614 2615 2616
		mu 0 3 994 993 995
		f 3 -2615 2617 -2611
		mu 0 3 993 994 992
		f 3 -2172 -2614 2618
		mu 0 3 855 853 992
		f 3 -2619 -2618 2619
		mu 0 3 855 992 994
		f 3 2620 2621 2622
		mu 0 3 996 995 997
		f 3 -2621 2623 -2617
		mu 0 3 995 996 994
		f 3 -2178 -2620 2624
		mu 0 3 857 855 994
		f 3 -2625 -2624 2625
		mu 0 3 857 994 996
		f 3 2626 2627 -2208
		mu 0 3 862 996 865
		f 3 -2623 2628 -2628
		mu 0 3 996 997 865
		f 3 2629 -2199 -2186
		mu 0 3 857 862 859
		f 3 -2630 -2626 -2627
		mu 0 3 862 857 996
		f 3 2630 2631 -2622
		mu 0 3 995 998 997
		f 3 -2632 2632 2633
		mu 0 3 997 998 999
		f 3 -2629 2634 -2214
		mu 0 3 865 997 867
		f 3 -2634 2635 -2635
		mu 0 3 997 999 867
		f 3 2636 2637 -2633
		mu 0 3 998 1000 999
		f 3 -2638 2638 2639
		mu 0 3 999 1000 1001
		f 3 -2636 2640 -2220
		mu 0 3 867 999 869
		f 3 -2640 2641 -2641
		mu 0 3 999 1001 869
		f 3 2642 2643 -2639
		mu 0 3 1000 1002 1001
		f 3 -2644 2644 2645
		mu 0 3 1001 1002 1003
		f 3 2646 2647 -2226
		mu 0 3 869 1003 871
		f 3 -2647 -2642 -2646
		mu 0 3 1003 869 1001
		f 3 2648 2649 -2645
		mu 0 3 1002 1004 1003
		f 3 -2650 2650 2651
		mu 0 3 1003 1004 1005
		f 3 2652 2653 -2232
		mu 0 3 871 1005 873
		f 3 -2653 -2648 -2652
		mu 0 3 1005 871 1003
		f 3 2654 2655 -2651
		mu 0 3 1004 1006 1005
		f 3 -2656 2656 2657
		mu 0 3 1005 1006 1007
		f 3 2658 2659 -2238
		mu 0 3 873 1007 875
		f 3 -2659 -2654 -2658
		mu 0 3 1007 873 1005
		f 3 2660 2661 -2657
		mu 0 3 1006 1008 1007
		f 3 -2662 2662 2663
		mu 0 3 1007 1008 1009
		f 3 -2660 2664 2665
		mu 0 3 875 1007 1010
		f 3 -2664 2666 -2665
		mu 0 3 1007 1009 1010
		f 3 2667 2668 -2667
		mu 0 3 1009 1011 1010
		f 3 -2668 2669 2670
		mu 0 3 1011 1009 1012
		f 3 2671 2672 2673
		mu 0 3 878 1011 1013
		f 3 -2672 2674 -2669
		mu 0 3 1011 878 1010
		f 3 2675 -2675 -2245
		mu 0 3 874 1010 878
		f 3 -2676 -2237 -2666
		mu 0 3 1010 874 875
		f 3 2676 2677 2678
		mu 0 3 1014 1013 1015
		f 3 -2673 2679 -2678
		mu 0 3 1013 1011 1015
		f 3 2680 2681 2682
		mu 0 3 881 1014 1016
		f 3 -2681 2683 -2677
		mu 0 3 1014 881 1013
		f 3 2684 -2684 -2254
		mu 0 3 877 1013 881
		f 3 -2685 -2244 -2674
		mu 0 3 1013 877 878
		f 3 2685 2686 -2358
		mu 0 3 911 1016 913
		f 3 -2682 2687 -2687
		mu 0 3 1016 1014 913
		f 3 2688 -2352 2689
		mu 0 3 884 911 909
		f 3 -2689 2690 -2686
		mu 0 3 911 884 1016
		f 3 2691 -2691 -2261
		mu 0 3 880 1016 884
		f 3 -2692 -2253 -2683
		mu 0 3 1016 880 881
		f 3 -2688 2692 -2364
		mu 0 3 913 1014 915
		f 3 -2679 2693 -2693
		mu 0 3 1014 1015 915
		f 3 2694 -2680 -2671
		mu 0 3 1012 1015 1011
		f 3 -2695 2695 2696
		mu 0 3 1015 1012 1017
		f 3 2697 -2694 -2697
		mu 0 3 1017 915 1015
		f 3 -2698 2698 -2369
		mu 0 3 915 1017 916
		f 3 2699 -2696 2700
		mu 0 3 1018 1017 1012
		f 3 -2700 2701 2702
		mu 0 3 1017 1018 1019
		f 3 2703 -2699 -2703
		mu 0 3 1019 916 1017
		f 3 -2704 2704 -2375
		mu 0 3 916 1019 918
		f 3 2705 -2702 2706
		mu 0 3 1020 1019 1018
		f 3 -2706 2707 2708
		mu 0 3 1019 1020 1021
		f 3 2709 -2705 -2709
		mu 0 3 1021 918 1019
		f 3 -2710 2710 -2381
		mu 0 3 918 1021 920
		f 3 2711 -2708 2712
		mu 0 3 1022 1021 1020
		f 3 -2712 2713 2714
		mu 0 3 1021 1022 1023
		f 3 2715 -2711 -2715
		mu 0 3 1023 920 1021
		f 3 -2716 2716 -2387
		mu 0 3 920 1023 922
		f 3 2717 -2714 2718
		mu 0 3 1024 1023 1022
		f 3 -2718 2719 2720
		mu 0 3 1023 1024 1025
		f 3 2721 -2717 -2721
		mu 0 3 1025 922 1023
		f 3 -2722 2722 -2393
		mu 0 3 922 1025 924
		f 3 2723 -2720 2724
		mu 0 3 1026 1025 1024
		f 3 -2724 2725 2726
		mu 0 3 1025 1026 1027
		f 3 2727 -2723 -2727
		mu 0 3 1027 924 1025
		f 3 -2728 2728 -2399
		mu 0 3 924 1027 926
		f 3 2729 -2726 2730
		mu 0 3 1028 1027 1026
		f 3 -2730 2731 2732
		mu 0 3 1027 1028 1029
		f 3 2733 -2729 -2733
		mu 0 3 1029 926 1027
		f 3 -2734 2734 -2405
		mu 0 3 926 1029 928
		f 3 2735 -2732 2736
		mu 0 3 1030 1029 1028
		f 3 -2736 2737 2738
		mu 0 3 1029 1030 1031
		f 3 2739 -2735 -2739
		mu 0 3 1031 928 1029
		f 3 -2740 2740 -2412
		mu 0 3 928 1031 931
		f 3 2741 2742 -2738
		mu 0 3 1030 1032 1031
		f 3 -2742 2743 2744
		mu 0 3 1032 1030 1033
		f 3 2745 2746 -2743
		mu 0 3 1032 933 1031
		f 3 -2747 -2418 -2741
		mu 0 3 1031 933 931
		f 3 2747 2748 -2745
		mu 0 3 1033 1034 1032
		f 3 -2748 2749 2750
		mu 0 3 1034 1033 1035
		f 3 2751 2752 -2749
		mu 0 3 1034 935 1032
		f 3 -2753 -2424 -2746
		mu 0 3 1032 935 933
		f 3 2753 2754 -2751
		mu 0 3 1035 1036 1034
		f 3 -2754 2755 2756
		mu 0 3 1036 1035 1037
		f 3 2757 2758 -2755
		mu 0 3 1036 937 1034
		f 3 -2759 -2430 -2752
		mu 0 3 1034 937 935
		f 3 2759 2760 -2757
		mu 0 3 1037 1038 1036
		f 3 -2760 2761 2762
		mu 0 3 1038 1037 1039
		f 3 2763 2764 -2761
		mu 0 3 1038 939 1036
		f 3 -2765 -2436 -2758
		mu 0 3 1036 939 937
		f 3 2765 2766 -2763
		mu 0 3 1039 1040 1038
		f 3 -2766 2767 2768
		mu 0 3 1040 1039 1041
		f 3 2769 2770 -2767
		mu 0 3 1040 941 1038
		f 3 -2771 -2442 -2764
		mu 0 3 1038 941 939
		f 3 2771 2772 -2769
		mu 0 3 1041 1042 1040
		f 3 -2772 2773 2774
		mu 0 3 1042 1041 1043
		f 3 2775 2776 -2773
		mu 0 3 1042 943 1040
		f 3 -2777 -2448 -2770
		mu 0 3 1040 943 941
		f 3 2777 2778 -2775
		mu 0 3 1043 1044 1042
		f 3 -2778 2779 2780
		mu 0 3 1044 1043 962
		f 3 2781 2782 -2779
		mu 0 3 1044 945 1042
		f 3 -2783 -2454 -2776
		mu 0 3 1042 945 943
		f 3 2783 -2518 -2510
		mu 0 3 959 962 958
		f 3 -2784 2784 -2781
		mu 0 3 962 959 1044
		f 3 2785 2786 -2785
		mu 0 3 959 947 1044
		f 3 -2787 -2459 -2782
		mu 0 3 1044 947 945
		f 3 2787 -2780 2788
		mu 0 3 965 962 1043
		f 3 -2788 -2526 -2519
		mu 0 3 962 965 961
		f 3 -2532 -2789 2789
		mu 0 3 967 965 1043
		f 3 -2790 -2774 2790
		mu 0 3 967 1043 1041
		f 3 2791 -2791 2792
		mu 0 3 1045 967 1041
		f 3 -2793 -2768 2793
		mu 0 3 1045 1041 1039
		f 3 2794 -2792 2795
		mu 0 3 970 967 1045
		f 3 -2795 -2541 -2533
		mu 0 3 967 970 966
		f 3 2796 -2762 2797
		mu 0 3 1046 1039 1037
		f 3 -2797 2798 -2794
		mu 0 3 1039 1046 1045
		f 3 2799 -2796 2800
		mu 0 3 1047 970 1045
		f 3 -2801 -2799 2801
		mu 0 3 1047 1045 1046
		f 3 2802 -2800 2803
		mu 0 3 973 970 1047
		f 3 -2803 -2550 -2542
		mu 0 3 970 973 969
		f 3 2804 2805 2806
		mu 0 3 1048 1046 1049
		f 3 -2805 2807 -2802
		mu 0 3 1046 1048 1047
		f 3 2808 -2804 2809
		mu 0 3 1050 973 1047
		f 3 -2810 -2808 2810
		mu 0 3 1050 1047 1048
		f 3 2811 -2809 2812
		mu 0 3 976 973 1050
		f 3 -2812 -2559 -2551
		mu 0 3 973 976 972
		f 3 2813 2814 2815
		mu 0 3 1051 1048 1052
		f 3 -2814 2816 -2811
		mu 0 3 1048 1051 1050
		f 3 2817 -2813 2818
		mu 0 3 1053 976 1050
		f 3 -2819 -2817 2819
		mu 0 3 1053 1050 1051
		f 3 2820 -2818 2821
		mu 0 3 979 976 1053
		f 3 -2821 -2568 -2560
		mu 0 3 976 979 975
		f 3 2822 2823 2824
		mu 0 3 1054 1051 1055
		f 3 -2823 2825 -2820
		mu 0 3 1051 1054 1053
		f 3 2826 -2822 2827
		mu 0 3 1056 979 1053
		f 3 -2828 -2826 2828
		mu 0 3 1056 1053 1054
		f 3 2829 -2827 2830
		mu 0 3 982 979 1056
		f 3 -2830 -2577 -2569
		mu 0 3 979 982 978
		f 3 2831 2832 2833
		mu 0 3 1057 1054 1058
		f 3 -2832 2834 -2829
		mu 0 3 1054 1057 1056
		f 3 2835 -2831 2836
		mu 0 3 1059 982 1056
		f 3 -2837 -2835 2837
		mu 0 3 1059 1056 1057
		f 3 2838 2839 -2586
		mu 0 3 981 1059 985
		f 3 -2839 -2578 -2836
		mu 0 3 1059 981 982
		f 3 2840 2841 2842
		mu 0 3 1060 1059 1061
		f 3 -2838 2843 -2842
		mu 0 3 1059 1057 1061
		f 3 2844 2845 -2594
		mu 0 3 985 1060 987
		f 3 -2845 -2840 -2841
		mu 0 3 1060 985 1059
		f 3 2846 2847 2848
		mu 0 3 1062 1060 1063
		f 3 -2843 2849 -2848
		mu 0 3 1060 1061 1063
		f 3 2850 2851 -2600
		mu 0 3 987 1062 989
		f 3 -2851 -2846 -2847
		mu 0 3 1062 987 1060
		f 3 2852 2853 2854
		mu 0 3 1064 1062 1065
		f 3 -2849 2855 -2854
		mu 0 3 1062 1063 1065
		f 3 2856 2857 -2606
		mu 0 3 989 1064 991
		f 3 -2857 -2852 -2853
		mu 0 3 1064 989 1062
		f 3 2858 2859 2860
		mu 0 3 1066 1064 1067
		f 3 -2855 2861 -2860
		mu 0 3 1064 1065 1067
		f 3 2862 2863 -2612
		mu 0 3 991 1066 993
		f 3 -2863 -2858 -2859
		mu 0 3 1066 991 1064
		f 3 2864 2865 -2637
		mu 0 3 998 1067 1000
		f 3 -2865 2866 -2861
		mu 0 3 1067 998 1066
		f 3 -2616 -2864 2867
		mu 0 3 995 993 1066
		f 3 -2868 -2867 -2631
		mu 0 3 995 1066 998
		f 3 2868 2869 -2862
		mu 0 3 1065 1068 1067
		f 3 -2869 2870 2871
		mu 0 3 1068 1065 1069
		f 3 2872 2873 -2643
		mu 0 3 1000 1068 1002
		f 3 -2873 -2866 -2870
		mu 0 3 1068 1000 1067
		f 3 2874 2875 -2872
		mu 0 3 1069 1070 1068
		f 3 -2875 2876 2877
		mu 0 3 1070 1069 1071
		f 3 2878 2879 -2649
		mu 0 3 1002 1070 1004
		f 3 -2879 -2874 -2876
		mu 0 3 1070 1002 1068
		f 3 2880 2881 -2878
		mu 0 3 1071 1072 1070
		f 3 -2881 2882 2883
		mu 0 3 1072 1071 1073
		f 3 2884 2885 -2655
		mu 0 3 1004 1072 1006
		f 3 -2885 -2880 -2882
		mu 0 3 1072 1004 1070
		f 3 2886 2887 -2884
		mu 0 3 1073 1074 1072
		f 3 -2887 2888 2889
		mu 0 3 1074 1073 1075
		f 3 -2886 2890 -2661
		mu 0 3 1006 1072 1008
		f 3 -2888 2891 -2891
		mu 0 3 1072 1074 1008
		f 3 2892 2893 -2890
		mu 0 3 1075 1020 1074
		f 3 -2893 2894 -2713
		mu 0 3 1020 1075 1022
		f 3 -2892 2895 2896
		mu 0 3 1008 1074 1018
		f 3 -2894 -2707 -2896
		mu 0 3 1074 1020 1018
		f 3 2897 -2889 2898
		mu 0 3 1076 1075 1073
		f 3 -2898 2899 2900
		mu 0 3 1075 1076 1077
		f 3 2901 -2895 -2901
		mu 0 3 1077 1022 1075
		f 3 -2902 2902 -2719
		mu 0 3 1022 1077 1024
		f 3 2903 -2900 2904
		mu 0 3 1078 1077 1076
		f 3 -2904 2905 2906
		mu 0 3 1077 1078 1079
		f 3 2907 -2903 -2907
		mu 0 3 1079 1024 1077
		f 3 -2908 2908 -2725
		mu 0 3 1024 1079 1026
		f 3 2909 -2906 2910
		mu 0 3 1080 1079 1078
		f 3 -2910 2911 2912
		mu 0 3 1079 1080 1081
		f 3 2913 -2909 -2913
		mu 0 3 1081 1026 1079
		f 3 -2914 2914 -2731
		mu 0 3 1026 1081 1028
		f 3 2915 2916 -2912
		mu 0 3 1080 1082 1081
		f 3 -2916 2917 2918
		mu 0 3 1082 1080 1083
		f 3 2919 -2917 2920
		mu 0 3 1030 1081 1082
		f 3 -2920 -2737 -2915
		mu 0 3 1081 1030 1028
		f 3 2921 2922 -2919
		mu 0 3 1083 1084 1082
		f 3 -2922 2923 2924
		mu 0 3 1084 1083 1052
		f 3 2925 2926 -2923
		mu 0 3 1084 1033 1082
		f 3 -2927 -2744 -2921
		mu 0 3 1082 1033 1030
		f 3 2927 2928 -2925
		mu 0 3 1052 1049 1084
		f 3 -2928 -2815 -2807
		mu 0 3 1049 1052 1048
		f 3 2929 2930 -2929
		mu 0 3 1049 1035 1084
		f 3 -2931 -2750 -2926
		mu 0 3 1084 1035 1033
		f 3 2931 -2924 2932
		mu 0 3 1055 1052 1083
		f 3 -2932 -2824 -2816
		mu 0 3 1052 1055 1051
		f 3 2933 -2933 2934
		mu 0 3 1085 1055 1083
		f 3 -2935 -2918 2935
		mu 0 3 1085 1083 1080
		f 3 2936 -2934 2937
		mu 0 3 1058 1055 1085
		f 3 -2937 -2833 -2825
		mu 0 3 1055 1058 1054
		f 3 2938 2939 2940
		mu 0 3 1086 1085 1078
		f 3 -2936 -2911 -2940
		mu 0 3 1085 1080 1078
		f 3 2941 2942 2943
		mu 0 3 1058 1086 1087
		f 3 -2942 -2938 -2939
		mu 0 3 1086 1058 1085
		f 3 2944 2945 -2844
		mu 0 3 1057 1087 1061
		f 3 -2945 -2834 -2944
		mu 0 3 1087 1057 1058
		f 3 2946 2947 2948
		mu 0 3 1088 1087 1089
		f 3 -2943 2949 -2948
		mu 0 3 1087 1086 1089
		f 3 2950 2951 -2850
		mu 0 3 1061 1088 1063
		f 3 -2951 -2946 -2947
		mu 0 3 1088 1061 1087
		f 3 2952 2953 -2877
		mu 0 3 1069 1088 1071
		f 3 -2949 2954 -2954
		mu 0 3 1088 1089 1071
		f 3 2955 -2871 -2856
		mu 0 3 1063 1069 1065
		f 3 -2956 -2952 -2953
		mu 0 3 1069 1063 1088
		f 3 2956 2957 -2950
		mu 0 3 1086 1076 1089
		f 3 -2957 -2941 -2905
		mu 0 3 1076 1086 1078
		f 3 -2955 2958 -2883
		mu 0 3 1071 1089 1073
		f 3 -2958 -2899 -2959
		mu 0 3 1089 1076 1073
		f 3 -2798 2959 -2806
		mu 0 3 1046 1037 1049
		f 3 -2960 -2756 -2930
		mu 0 3 1049 1037 1035
		f 3 2960 -2670 -2663
		mu 0 3 1008 1012 1009
		f 3 -2961 -2897 -2701
		mu 0 3 1012 1008 1018
		f 3 -2501 2961 -2509
		mu 0 3 956 949 959
		f 3 -2962 -2466 -2786
		mu 0 3 959 949 947
		f 3 2962 -2690 -2346
		mu 0 3 887 884 909
		f 3 -2963 -2270 -2262
		mu 0 3 884 887 883
		f 3 2963 -2491 -2021
		mu 0 3 801 787 802
		f 3 -2964 -2014 -1979
		mu 0 3 787 801 790
		f 3 2964 -2005 -1398
		mu 0 3 590 580 593
		f 3 -2965 -1389 -1356
		mu 0 3 580 590 582
		f 3 2965 -810 -821
		mu 0 3 65 62 393
		f 3 -2966 -117 -111
		mu 0 3 62 65 61
		f 3 2966 -799 -811
		mu 0 3 62 57 389
		f 3 -2967 -110 -100
		mu 0 3 57 62 56
		f 3 2967 -788 -800
		mu 0 3 57 51 385
		f 3 -2968 -99 -87
		mu 0 3 51 57 52
		f 3 2968 2969 2970
		mu 0 3 47 38 381
		f 3 -2969 -84 2971
		mu 0 3 38 47 49
		f 3 -778 2972 -767
		mu 0 3 376 381 29
		f 3 -2970 -64 -2973
		mu 0 3 381 38 29
		f 3 2973 -777 -789
		mu 0 3 51 381 380
		f 3 -2974 -90 -2971
		mu 0 3 381 51 47
		f 3 2974 2975 2976
		mu 0 3 1090 1091 367
		f 3 -2977 2977 2978
		mu 0 3 1090 367 1092
		f 3 2979 -740 -2976
		mu 0 3 1091 362 367
		f 3 -2980 2980 -730
		mu 0 3 362 1091 361
		f 3 2981 -2978 2982
		mu 0 3 34 1092 367
		f 3 -2983 -739 -751
		mu 0 3 34 367 366
		f 3 2983 2984 2985
		mu 0 3 1093 1094 1095
		f 3 2986 2987 -2985
		mu 0 3 1094 1090 1095
		f 3 -2979 2988 -2988
		mu 0 3 1090 1092 1095
		f 3 -2989 2989 2990
		mu 0 3 1095 1092 1096
		f 3 2991 2992 2993
		mu 0 3 1097 1098 1095
		f 3 -2994 -2991 2994
		mu 0 3 1097 1095 1096
		f 3 2995 2996 -61
		mu 0 3 36 1096 33
		f 3 -2996 2997 -2995
		mu 0 3 1096 36 1097
		f 3 2998 -2982 -57
		mu 0 3 33 1092 34
		f 3 -2999 -2997 -2990
		mu 0 3 1092 33 1096
		f 3 2999 3000 3001
		mu 0 3 1099 1093 1098
		f 3 -2986 -2993 -3001
		mu 0 3 1093 1095 1098
		f 3 3002 3003 3004
		mu 0 3 1100 1101 1102
		f 3 -3003 3005 3006
		mu 0 3 1101 1100 1103
		f 3 3007 -3006 3008
		mu 0 3 1104 1103 1100
		f 3 -3008 3009 3010
		mu 0 3 1103 1104 349
		f 3 3011 3012 -3007
		mu 0 3 1103 1105 1101
		f 3 3013 3014 3015
		mu 0 3 1106 1107 1104
		f 3 -3009 3016 -3016
		mu 0 3 1104 1100 1106
		f 3 3017 3018 -3015
		mu 0 3 1107 343 1104
		f 3 -3018 3019 3020
		mu 0 3 343 1107 1108
		f 3 3021 -3010 -3019
		mu 0 3 343 349 1104
		f 3 -3022 -697 -707
		mu 0 3 349 343 344
		f 3 3022 3023 3024
		mu 0 3 1109 1110 1108
		f 3 -3025 -3020 3025
		mu 0 3 1109 1108 1107
		f 3 3026 3027 -3024
		mu 0 3 1110 338 1108
		f 3 -3027 3028 3029
		mu 0 3 338 1110 1111
		f 3 3030 -3028 -686
		mu 0 3 339 1108 338
		f 3 -3031 -694 -3021
		mu 0 3 1108 339 343
		f 3 3031 3032 3033
		mu 0 3 1112 1110 1113
		f 3 -3032 3034 -3029
		mu 0 3 1110 1112 1111
		f 3 3035 -3035 3036
		mu 0 3 1114 1111 1112
		f 3 -3036 3037 3038
		mu 0 3 1111 1114 334
		f 3 3039 -3030 -3039
		mu 0 3 334 338 1111
		f 3 -3040 -673 -683
		mu 0 3 338 334 333
		f 3 3040 3041 3042
		mu 0 3 1115 1112 1116
		f 3 -3041 3043 -3037
		mu 0 3 1112 1115 1114
		f 3 3044 -3044 3045
		mu 0 3 1117 1114 1115
		f 3 -3045 3046 3047
		mu 0 3 1114 1117 329
		f 3 3048 -3038 -3048
		mu 0 3 329 334 1114
		f 3 -3049 -662 -674
		mu 0 3 334 329 328
		f 3 3049 3050 3051
		mu 0 3 1118 1115 1119
		f 3 -3050 3052 -3046
		mu 0 3 1115 1118 1117
		f 3 3053 -3053 3054
		mu 0 3 1120 1117 1118
		f 3 -3054 3055 3056
		mu 0 3 1117 1120 324
		f 3 3057 -3047 -3057
		mu 0 3 324 329 1117
		f 3 -3058 -651 -663
		mu 0 3 329 324 323
		f 3 3058 3059 3060
		mu 0 3 1121 1118 1122
		f 3 -3059 3061 -3055
		mu 0 3 1118 1121 1120
		f 3 3062 -3062 3063
		mu 0 3 1123 1120 1121
		f 3 -3063 3064 3065
		mu 0 3 1120 1123 319
		f 3 3066 -3056 -3066
		mu 0 3 319 324 1120
		f 3 -3067 -640 -652
		mu 0 3 324 319 318
		f 3 3067 3068 3069
		mu 0 3 1124 1121 1125
		f 3 -3068 3070 -3064
		mu 0 3 1121 1124 1123
		f 3 3071 3072 3073
		mu 0 3 1123 1126 314
		f 3 -3072 -3071 3074
		mu 0 3 1126 1123 1124
		f 3 3075 -3065 -3074
		mu 0 3 314 319 1123
		f 3 -3076 -629 -641
		mu 0 3 319 314 313
		f 3 3076 3077 3078
		mu 0 3 1127 1124 1128
		f 3 -3077 3079 -3075
		mu 0 3 1124 1127 1126
		f 3 3080 3081 3082
		mu 0 3 1126 1129 308
		f 3 -3081 -3080 3083
		mu 0 3 1129 1126 1127
		f 3 3084 -3073 -3083
		mu 0 3 308 314 1126
		f 3 -3085 -620 -630
		mu 0 3 314 308 309
		f 3 3085 3086 3087
		mu 0 3 1130 1127 1131
		f 3 -3086 3088 -3084
		mu 0 3 1127 1130 1129
		f 3 3089 3090 3091
		mu 0 3 304 1130 1132
		f 3 -3090 3092 -3089
		mu 0 3 1130 304 1129
		f 3 3093 -3082 -3093
		mu 0 3 304 308 1129;
	setAttr ".fc[2000:2499]"
		f 3 -3094 -607 -617
		mu 0 3 308 304 303
		f 3 3094 3095 3096
		mu 0 3 1133 1134 1132
		f 3 -3091 3097 -3097
		mu 0 3 1132 1130 1133
		f 3 3098 3099 3100
		mu 0 3 298 1134 1135
		f 3 -3099 3101 -3096
		mu 0 3 1134 298 1132
		f 3 3102 -3102 -598
		mu 0 3 299 1132 298
		f 3 -3103 -608 -3092
		mu 0 3 1132 299 304
		f 3 3103 3104 3105
		mu 0 3 1136 1135 1137
		f 3 -3100 3106 -3105
		mu 0 3 1135 1134 1137
		f 3 3107 3108 3109
		mu 0 3 294 1136 1138
		f 3 -3108 3110 -3104
		mu 0 3 1136 294 1135
		f 3 3111 -3111 -588
		mu 0 3 295 1135 294
		f 3 -3112 -595 -3101
		mu 0 3 1135 295 298
		f 3 3112 3113 3114
		mu 0 3 1139 1138 1140
		f 3 -3109 3115 -3114
		mu 0 3 1138 1136 1140
		f 3 3116 3117 -21
		mu 0 3 12 1139 11
		f 3 -3117 3118 -3113
		mu 0 3 1139 12 1138
		f 3 3119 -3119 -581
		mu 0 3 292 1138 12
		f 3 -3120 -585 -3110
		mu 0 3 1138 292 294
		f 3 3120 3121 3122
		mu 0 3 1141 1139 1142
		f 3 -3115 3123 -3122
		mu 0 3 1139 1140 1142
		f 3 3124 3125 -24
		mu 0 3 11 1141 13
		f 3 -3125 -3118 -3121
		mu 0 3 1141 11 1139
		f 3 3126 3127 -3124
		mu 0 3 1140 1143 1142
		f 3 -3127 3128 3129
		mu 0 3 1143 1140 1144
		f 3 3130 3131 -3130
		mu 0 3 1144 1145 1143
		f 3 -3131 3132 3133
		mu 0 3 1145 1144 1146
		f 3 3134 3135 -3134
		mu 0 3 1146 1147 1145
		f 3 -3135 3136 3137
		mu 0 3 1147 1146 1148
		f 3 3138 3139 -3138
		mu 0 3 1148 1149 1147
		f 3 -3139 3140 3141
		mu 0 3 1149 1148 1150
		f 3 3142 3143 -3142
		mu 0 3 1150 1151 1149
		f 3 -3144 3144 3145
		mu 0 3 1149 1151 1152
		f 3 3146 3147 -3145
		mu 0 3 1151 1153 1152
		f 3 -3148 3148 3149
		mu 0 3 1152 1153 1154
		f 3 3150 3151 -3149
		mu 0 3 1153 1155 1154
		f 3 -3152 3152 3153
		mu 0 3 1154 1155 1156
		f 3 3154 3155 -3153
		mu 0 3 1155 1157 1156
		f 3 -3156 3156 3157
		mu 0 3 1156 1157 1158
		f 3 3158 3159 -3157
		mu 0 3 1157 1159 1158
		f 3 -3160 3160 3161
		mu 0 3 1158 1159 1160
		f 3 3162 3163 -3161
		mu 0 3 1159 1161 1160
		f 3 -3164 3164 3165
		mu 0 3 1160 1161 1162
		f 3 3166 3167 -3165
		mu 0 3 1161 25 1162
		f 3 3168 -3168 -41
		mu 0 3 23 1162 25
		f 3 3169 3170 -3163
		mu 0 3 1159 1163 1161
		f 3 -3170 3171 3172
		mu 0 3 1163 1159 1164
		f 3 -3167 3173 -48
		mu 0 3 25 1161 28
		f 3 -3171 3174 -3174
		mu 0 3 1161 1163 28
		f 3 3175 3176 -3173
		mu 0 3 1164 1165 1163
		f 3 -3176 3177 3178
		mu 0 3 1165 1164 1166
		f 3 -3175 3179 3180
		mu 0 3 28 1163 1167
		f 3 -3177 3181 -3180
		mu 0 3 1163 1165 1167
		f 3 3182 3183 -49
		mu 0 3 28 1168 27
		f 3 -3183 -3181 3184
		mu 0 3 1168 28 1167
		f 3 3185 3186 -3182
		mu 0 3 1165 1169 1167
		f 3 -3186 3187 3188
		mu 0 3 1169 1165 1170
		f 3 -3185 3189 3190
		mu 0 3 1168 1167 1171
		f 3 -3187 3191 -3190
		mu 0 3 1167 1169 1171
		f 3 3192 3193 3194
		mu 0 3 1168 1172 1173
		f 3 -3193 -3191 3195
		mu 0 3 1172 1168 1171
		f 3 3196 3197 -3192
		mu 0 3 1169 1174 1171
		f 3 -3197 3198 3199
		mu 0 3 1174 1169 1175
		f 3 -3196 3200 3201
		mu 0 3 1172 1171 1176
		f 3 -3198 3202 -3201
		mu 0 3 1171 1174 1176
		f 3 3203 3204 -3203
		mu 0 3 1174 1177 1176
		f 3 -3204 3205 3206
		mu 0 3 1177 1174 1178
		f 3 3207 -3207 3208
		mu 0 3 1179 1177 1178
		f 3 -3208 3209 3210
		mu 0 3 1177 1179 1180
		f 3 3211 -3210 3212
		mu 0 3 1181 1180 1179
		f 3 -3212 3213 3214
		mu 0 3 1180 1181 1182
		f 3 3215 -3214 3216
		mu 0 3 1183 1182 1181
		f 3 -3216 3217 3218
		mu 0 3 1182 1183 1184
		f 3 3219 -3218 3220
		mu 0 3 1185 1184 1183
		f 3 -3220 3221 3222
		mu 0 3 1184 1185 1186
		f 3 3223 -3222 3224
		mu 0 3 1187 1186 1185
		f 3 -3224 3225 3226
		mu 0 3 1186 1187 1188
		f 3 3227 3228 -3226
		mu 0 3 1187 1189 1188
		f 3 -3228 3229 3230
		mu 0 3 1189 1187 1190
		f 3 3231 3232 -3231
		mu 0 3 1190 1191 1189
		f 3 -3232 3233 3234
		mu 0 3 1191 1190 1102
		f 3 3235 3236 -3235
		mu 0 3 1102 1192 1191
		f 3 -3236 -3004 3237
		mu 0 3 1192 1102 1101
		f 3 -3238 3238 3239
		mu 0 3 1192 1101 1193
		f 3 3240 3241 3242
		mu 0 3 1106 1187 1194
		f 3 -3241 3243 -3230
		mu 0 3 1187 1106 1190
		f 3 3244 -3234 -3244
		mu 0 3 1106 1102 1190
		f 3 -3245 -3017 -3005
		mu 0 3 1102 1106 1100
		f 3 3245 3246 3247
		mu 0 3 1185 1195 1194
		f 3 -3242 -3225 -3248
		mu 0 3 1194 1187 1185
		f 3 3248 3249 3250
		mu 0 3 1109 1195 1196
		f 3 -3249 3251 -3247
		mu 0 3 1195 1109 1194
		f 3 3252 -3252 -3026
		mu 0 3 1107 1194 1109
		f 3 -3253 -3014 -3243
		mu 0 3 1194 1107 1106
		f 3 3253 3254 3255
		mu 0 3 1197 1198 1196
		f 3 -3250 3256 -3256
		mu 0 3 1196 1195 1197
		f 3 3257 3258 -3255
		mu 0 3 1198 1113 1196
		f 3 -3258 3259 3260
		mu 0 3 1113 1198 1199
		f 3 -3033 3261 -3259
		mu 0 3 1113 1110 1196
		f 3 -3262 -3023 -3251
		mu 0 3 1196 1110 1109
		f 3 3262 3263 3264
		mu 0 3 1200 1198 1201
		f 3 -3263 3265 -3260
		mu 0 3 1198 1200 1199
		f 3 3266 -3266 3267
		mu 0 3 1202 1199 1200
		f 3 -3267 3268 3269
		mu 0 3 1199 1202 1116
		f 3 3270 -3261 -3270
		mu 0 3 1116 1113 1199
		f 3 -3271 -3042 -3034
		mu 0 3 1113 1116 1112
		f 3 3271 3272 3273
		mu 0 3 1203 1200 1204
		f 3 -3272 3274 -3268
		mu 0 3 1200 1203 1202
		f 3 3275 -3275 3276
		mu 0 3 1205 1202 1203
		f 3 -3276 3277 3278
		mu 0 3 1202 1205 1119
		f 3 3279 -3269 -3279
		mu 0 3 1119 1116 1202
		f 3 -3280 -3051 -3043
		mu 0 3 1116 1119 1115
		f 3 3280 3281 3282
		mu 0 3 1206 1207 1205
		f 3 -3277 3283 -3283
		mu 0 3 1205 1203 1206
		f 3 3284 3285 3286
		mu 0 3 1122 1207 1208
		f 3 -3285 3287 -3282
		mu 0 3 1207 1122 1205
		f 3 3288 -3278 -3288
		mu 0 3 1122 1119 1205
		f 3 -3289 -3060 -3052
		mu 0 3 1119 1122 1118
		f 3 3289 3290 3291
		mu 0 3 1209 1210 1208
		f 3 -3286 3292 -3292
		mu 0 3 1208 1207 1209
		f 3 3293 3294 3295
		mu 0 3 1125 1210 1211
		f 3 -3294 3296 -3291
		mu 0 3 1210 1125 1208
		f 3 3297 -3287 -3297
		mu 0 3 1125 1122 1208
		f 3 -3298 -3069 -3061
		mu 0 3 1122 1125 1121
		f 3 3298 3299 3300
		mu 0 3 1212 1210 1213
		f 3 -3299 3301 -3295
		mu 0 3 1210 1212 1211
		f 3 3302 3303 3304
		mu 0 3 1211 1214 1128
		f 3 -3303 -3302 3305
		mu 0 3 1214 1211 1212
		f 3 3306 -3296 -3305
		mu 0 3 1128 1125 1211
		f 3 -3307 -3078 -3070
		mu 0 3 1125 1128 1124
		f 3 3307 3308 3309
		mu 0 3 1215 1212 1216
		f 3 -3308 3310 -3306
		mu 0 3 1212 1215 1214
		f 3 3311 3312 3313
		mu 0 3 1214 1217 1131
		f 3 -3312 -3311 3314
		mu 0 3 1217 1214 1215
		f 3 3315 -3304 -3314
		mu 0 3 1131 1128 1214
		f 3 -3316 -3087 -3079
		mu 0 3 1128 1131 1127
		f 3 3316 3317 3318
		mu 0 3 1218 1219 1217
		f 3 -3315 3319 -3319
		mu 0 3 1217 1215 1218
		f 3 3320 3321 3322
		mu 0 3 1133 1219 1220
		f 3 -3321 3323 -3318
		mu 0 3 1219 1133 1217
		f 3 3324 -3324 -3098
		mu 0 3 1130 1217 1133
		f 3 -3325 -3088 -3313
		mu 0 3 1217 1130 1131
		f 3 3325 3326 -3137
		mu 0 3 1146 1220 1148
		f 3 -3322 3327 -3327
		mu 0 3 1220 1219 1148
		f 3 3328 -3133 3329
		mu 0 3 1137 1146 1144
		f 3 -3329 3330 -3326
		mu 0 3 1146 1137 1220
		f 3 3331 -3331 -3107
		mu 0 3 1134 1220 1137
		f 3 -3332 -3095 -3323
		mu 0 3 1220 1134 1133
		f 3 -3328 3332 -3141
		mu 0 3 1148 1219 1150
		f 3 -3317 3333 -3333
		mu 0 3 1219 1218 1150
		f 3 -3143 -3334 3334
		mu 0 3 1151 1150 1218
		f 3 3335 3336 -3335
		mu 0 3 1218 1221 1151
		f 3 -3310 3337 -3320
		mu 0 3 1215 1216 1218
		f 3 -3338 3338 -3336
		mu 0 3 1218 1216 1221
		f 3 3339 3340 -3147
		mu 0 3 1151 1222 1153
		f 3 -3340 -3337 3341
		mu 0 3 1222 1151 1221
		f 3 3342 3343 -3339
		mu 0 3 1216 1223 1221
		f 3 -3344 3344 -3342
		mu 0 3 1221 1223 1222
		f 3 3345 3346 3347
		mu 0 3 1222 1224 1225
		f 3 -3346 -3345 3348
		mu 0 3 1224 1222 1223
		f 3 3349 3350 -3343
		mu 0 3 1216 1213 1223
		f 3 -3350 -3309 -3301
		mu 0 3 1213 1216 1212
		f 3 3351 3352 -3351
		mu 0 3 1213 1226 1223
		f 3 -3353 3353 -3349
		mu 0 3 1223 1226 1224
		f 3 3354 3355 3356
		mu 0 3 1224 1227 1228
		f 3 -3355 -3354 3357
		mu 0 3 1227 1224 1226
		f 3 3358 3359 -3352
		mu 0 3 1213 1209 1226
		f 3 -3359 -3300 -3290
		mu 0 3 1209 1213 1210
		f 3 3360 3361 -3360
		mu 0 3 1209 1229 1226
		f 3 -3362 3362 -3358
		mu 0 3 1226 1229 1227
		f 3 3363 3364 3365
		mu 0 3 1227 1230 1231
		f 3 -3364 -3363 3366
		mu 0 3 1230 1227 1229
		f 3 3367 -3361 -3293
		mu 0 3 1207 1229 1209
		f 3 -3368 -3281 3368
		mu 0 3 1229 1207 1206
		f 3 3369 3370 -3369
		mu 0 3 1206 1232 1229
		f 3 -3371 3371 -3367
		mu 0 3 1229 1232 1230
		f 3 3372 3373 3374
		mu 0 3 1230 1233 1234
		f 3 -3373 -3372 3375
		mu 0 3 1233 1230 1232
		f 3 3376 -3370 -3284
		mu 0 3 1203 1232 1206
		f 3 -3377 -3274 3377
		mu 0 3 1232 1203 1204
		f 3 3378 -3376 -3378
		mu 0 3 1204 1233 1232
		f 3 -3379 3379 3380
		mu 0 3 1233 1204 1235
		f 3 -3381 3381 3382
		mu 0 3 1233 1235 1236
		f 3 3383 3384 -3382
		mu 0 3 1235 1237 1236
		f 3 3385 3386 -3380
		mu 0 3 1204 1201 1235
		f 3 -3386 -3273 -3265
		mu 0 3 1201 1204 1200
		f 3 3387 -3384 -3387
		mu 0 3 1201 1237 1235
		f 3 -3388 3388 3389
		mu 0 3 1237 1201 1238
		f 3 -3390 3390 3391
		mu 0 3 1237 1238 1179
		f 3 3392 -3213 -3391
		mu 0 3 1238 1181 1179
		f 3 3393 3394 -3389
		mu 0 3 1201 1197 1238
		f 3 -3394 -3264 -3254
		mu 0 3 1197 1201 1198
		f 3 3395 -3393 -3395
		mu 0 3 1197 1181 1238
		f 3 -3396 3396 -3217
		mu 0 3 1181 1197 1183
		f 3 3397 -3206 -3200
		mu 0 3 1175 1178 1174
		f 3 -3398 3398 3399
		mu 0 3 1178 1175 1236
		f 3 3400 -3374 -3383
		mu 0 3 1236 1234 1233
		f 3 -3401 -3399 3401
		mu 0 3 1234 1236 1175
		f 3 3402 -3400 -3385
		mu 0 3 1237 1178 1236
		f 3 -3403 -3392 -3209
		mu 0 3 1178 1237 1179
		f 3 3403 -3199 -3189
		mu 0 3 1170 1175 1169
		f 3 -3404 3404 -3402
		mu 0 3 1175 1170 1234
		f 3 3405 -3365 -3375
		mu 0 3 1234 1231 1230
		f 3 -3406 -3405 3406
		mu 0 3 1231 1234 1170
		f 3 3407 -3188 -3179
		mu 0 3 1166 1170 1165
		f 3 -3408 3408 -3407
		mu 0 3 1170 1166 1231
		f 3 3409 -3356 -3366
		mu 0 3 1231 1228 1227
		f 3 -3410 -3409 3410
		mu 0 3 1228 1231 1166
		f 3 3411 -3178 3412
		mu 0 3 1239 1166 1164
		f 3 -3412 3413 -3411
		mu 0 3 1166 1239 1228
		f 3 3414 -3347 -3357
		mu 0 3 1228 1225 1224
		f 3 -3415 -3414 3415
		mu 0 3 1225 1228 1239
		f 3 3416 -3172 -3159
		mu 0 3 1157 1164 1159
		f 3 -3417 3417 -3413
		mu 0 3 1164 1157 1239
		f 3 3418 3419 -3416
		mu 0 3 1239 1155 1225
		f 3 -3419 -3418 -3155
		mu 0 3 1155 1239 1157
		f 3 3420 -3341 -3348
		mu 0 3 1225 1153 1222
		f 3 -3421 -3420 -3151
		mu 0 3 1153 1225 1155
		f 3 3421 -3397 -3257
		mu 0 3 1195 1183 1197
		f 3 -3422 -3246 -3221
		mu 0 3 1183 1195 1185
		f 3 3422 3423 -46
		mu 0 3 27 1173 26
		f 3 -3423 -3184 -3195
		mu 0 3 1173 27 1168
		f 3 3424 -3129 -3116
		mu 0 3 1136 1144 1140
		f 3 -3425 -3106 -3330
		mu 0 3 1144 1136 1137
		f 3 3425 -590 -567
		mu 0 3 284 296 287
		f 3 -3426 -1380 -600
		mu 0 3 296 284 300
		f 3 3426 -282 -276
		mu 0 3 148 151 147
		f 3 -3427 -1044 -292
		mu 0 3 151 148 155
		f 3 3427 -107 3428
		mu 0 3 1240 54 60
		f 3 -3428 3429 -95
		mu 0 3 54 1240 55
		f 3 3430 3431 3432
		mu 0 3 55 1241 1242
		f 3 -3431 -3430 3433
		mu 0 3 1241 55 1240
		f 3 3434 3435 -69
		mu 0 3 37 1242 39
		f 3 -3432 3436 -3436
		mu 0 3 1242 1241 39
		f 3 3437 -2972 3438
		mu 0 3 1242 38 49
		f 3 -3438 -3435 -65
		mu 0 3 38 1242 37
		f 3 3439 -3439 -86
		mu 0 3 50 1242 49
		f 3 -3440 -96 -3433
		mu 0 3 1242 50 55
		f 3 3440 -2975 -2987
		mu 0 3 1094 1091 1090
		f 3 -3441 3441 3442
		mu 0 3 1091 1094 1243
		f 3 3443 -3443 3444
		mu 0 3 1244 1091 1243
		f 3 -3444 3445 -2981
		mu 0 3 1091 1244 361
		f 3 3446 -3446 3447
		mu 0 3 356 361 1244
		f 3 -3447 -719 -727
		mu 0 3 361 356 357
		f 3 -194 -198 3448
		mu 0 3 1245 104 106
		f 3 3449 3450 3451
		mu 0 3 1246 1247 1248
		f 3 3452 -3240 3453
		mu 0 3 1246 1192 1193
		f 3 3454 -3000 3455
		mu 0 3 1248 1249 1250
		f 3 3456 3457 -3011
		mu 0 3 349 1251 1103
		f 3 -3457 -706 -716
		mu 0 3 1251 349 348
		f 3 -3458 3458 -3012
		mu 0 3 1103 1251 1105
		f 3 -3459 -3448 3459
		mu 0 3 1105 1251 1252
		f 3 -3460 3460 3461
		mu 0 3 1105 1252 1253
		f 3 -3461 -3445 3462
		mu 0 3 1253 1252 1254
		f 3 3463 3464 3465
		mu 0 3 1253 1255 1247
		f 3 -3464 -3463 -3442
		mu 0 3 1255 1253 1254
		f 3 3466 -3455 -3451
		mu 0 3 1247 1249 1248
		f 3 -3467 -3465 -2984
		mu 0 3 1249 1247 1255
		f 3 -3013 3467 -3239
		mu 0 3 1101 1105 1193
		f 3 -3468 -3462 3468
		mu 0 3 1193 1105 1253
		f 3 -3454 -3469 3469
		mu 0 3 1246 1193 1253
		f 3 -3470 -3466 -3450
		mu 0 3 1246 1253 1247
		f 3 3470 3471 3472
		mu 0 3 116 20 1256
		f 3 -3471 3473 -34
		mu 0 3 20 116 21
		f 3 3474 3475 3476
		mu 0 3 113 1256 1257
		f 3 -3475 -212 -3473
		mu 0 3 1256 113 116
		f 3 -207 -3477 3477
		mu 0 3 114 113 1257
		f 3 3478 3479 3480
		mu 0 3 109 114 1258
		f 3 -3479 3481 -208
		mu 0 3 114 109 112
		f 3 -202 -3481 3482
		mu 0 3 110 109 1258
		f 3 3483 3484 -28
		mu 0 3 15 128 17
		f 3 -238 -243 -3485
		mu 0 3 128 132 17
		f 3 3485 3486 -37
		mu 0 3 21 120 15
		f 3 -231 -3484 -3487
		mu 0 3 120 128 15
		f 3 3487 -3474 -214
		mu 0 3 117 21 116
		f 3 -3488 -220 -3486
		mu 0 3 21 117 120
		f 3 -205 3488 -3482
		mu 0 3 109 111 112
		f 3 -942 -947 -3489
		mu 0 3 111 439 112
		f 3 3489 3490 3491
		mu 0 3 107 110 1259
		f 3 -3490 -937 -203
		mu 0 3 110 107 108
		f 3 -199 -3492 3492
		mu 0 3 106 107 1259
		f 3 3493 -36 -33
		mu 0 3 19 20 14
		f 3 -3494 3494 3495
		mu 0 3 20 19 1260
		f 3 -3472 -3496 3496
		mu 0 3 1256 20 1260
		f 3 3497 3498 3499
		mu 0 3 1261 1262 1263
		f 3 3500 3501 -3500
		mu 0 3 1263 1264 1261
		f 3 3502 -3501 3503
		mu 0 3 1265 1264 1263
		f 3 -3503 3504 3505
		mu 0 3 1264 1265 1266
		f 3 3506 -3504 -3499
		mu 0 3 1262 1265 1263
		f 3 -3507 3507 3508
		mu 0 3 1265 1262 1267
		f 3 3509 3510 3511
		mu 0 3 1268 1269 1270
		f 3 -3511 3512 3513
		mu 0 3 1270 1269 1271
		f 3 3514 3515 3516
		mu 0 3 1270 1272 1273
		f 3 -3517 3517 -3512
		mu 0 3 1270 1273 1268
		f 3 -3515 3518 3519
		mu 0 3 1272 1270 1274
		f 3 -3514 3520 -3519
		mu 0 3 1270 1271 1274
		f 3 3521 3522 3523
		mu 0 3 1275 1276 1277
		f 3 -3522 3524 3525
		mu 0 3 1276 1275 1278
		f 3 3526 3527 3528
		mu 0 3 1279 1277 1280
		f 3 3529 -3524 -3527
		mu 0 3 1279 1275 1277
		f 3 3530 -3523 3531
		mu 0 3 1281 1277 1276
		f 3 3532 -3528 -3531
		mu 0 3 1281 1280 1277
		f 3 3533 3534 3535
		mu 0 3 1282 1283 1284
		f 3 3536 3537 -3534
		mu 0 3 1282 1285 1283
		f 3 3538 3539 3540
		mu 0 3 1286 1283 1287
		f 3 3541 -3535 -3539
		mu 0 3 1286 1284 1283
		f 3 3542 3543 3544
		mu 0 3 1287 1285 1288
		f 3 -3543 -3540 -3538
		mu 0 3 1285 1287 1283
		f 3 3545 3546 3547
		mu 0 3 1289 1290 1274
		f 3 -3546 3548 3549
		mu 0 3 1290 1289 1291
		f 3 3550 3551 3552
		mu 0 3 1272 1290 1292
		f 3 -3551 -3520 -3547
		mu 0 3 1290 1272 1274
		f 3 -3521 3553 3554
		mu 0 3 1274 1271 1293
		f 3 -3555 3555 3556
		mu 0 3 1274 1293 1267
		f 3 3557 -3508 3558
		mu 0 3 1289 1267 1262
		f 3 -3558 -3548 -3557
		mu 0 3 1267 1289 1274
		f 3 3559 3560 3561
		mu 0 3 1294 1295 1292
		f 3 3562 3563 3564
		mu 0 3 1296 1297 1298
		f 3 -3563 3565 3566
		mu 0 3 1297 1296 1299
		f 3 3567 -3565 3568
		mu 0 3 1300 1296 1298
		f 3 -3569 3569 3570
		mu 0 3 1300 1298 1301
		f 3 3571 3572 3573
		mu 0 3 1302 1303 1304
		f 3 3574 -3573 3575
		mu 0 3 1305 1304 1303
		f 3 -3552 3576 -3562
		mu 0 3 1292 1290 1294
		f 3 -3577 3577 3578
		mu 0 3 1294 1290 1306
		f 3 3579 3580 3581
		mu 0 3 1307 1308 1309
		f 3 -3582 3582 3583
		mu 0 3 1307 1309 1310
		f 3 3584 3585 3586
		mu 0 3 1273 1292 1311
		f 3 -3585 -3516 -3553
		mu 0 3 1292 1273 1272
		f 3 3587 3588 3589
		mu 0 3 1312 1313 1314
		f 3 3590 3591 -3588
		mu 0 3 1312 1315 1313
		f 3 3592 -3592 3593
		mu 0 3 1316 1313 1315
		f 3 3594 3595 -3593
		mu 0 3 1316 1317 1313
		f 3 3596 -3596 3597
		mu 0 3 1318 1313 1317
		f 3 -3597 3598 -3589
		mu 0 3 1313 1318 1314
		f 3 3599 3600 3601
		mu 0 3 1319 1318 1320
		f 3 -3600 3602 -3599
		mu 0 3 1318 1319 1314
		f 3 3603 -3598 3604
		mu 0 3 1321 1318 1317
		f 3 -3604 3605 3606
		mu 0 3 1318 1321 1322
		f 3 3607 -3601 -3607
		mu 0 3 1322 1320 1318
		f 3 -3608 3608 3609
		mu 0 3 1320 1322 1323
		f 3 3610 3611 3612
		mu 0 3 1324 1325 1323
		f 3 -3612 3613 -3610
		mu 0 3 1323 1325 1320
		f 3 3614 3615 3616
		mu 0 3 1323 1326 1327
		f 3 -3615 -3609 3617
		mu 0 3 1326 1323 1322
		f 3 3618 -3613 -3617
		mu 0 3 1327 1324 1323
		f 3 -3619 3619 3620
		mu 0 3 1324 1327 1328
		f 3 3621 3622 3623
		mu 0 3 1329 1330 1328
		f 3 -3621 -3623 3624
		mu 0 3 1324 1328 1330
		f 3 3625 3626 -3620
		mu 0 3 1327 1331 1328
		f 3 -3626 3627 3628
		mu 0 3 1331 1327 1332
		f 3 3629 -3624 -3627
		mu 0 3 1331 1329 1328
		f 3 -3630 3630 3631
		mu 0 3 1329 1331 1333
		f 3 3632 3633 3634
		mu 0 3 1329 1334 1335
		f 3 -3633 -3632 3635
		mu 0 3 1334 1329 1333
		f 3 3636 3637 -3631
		mu 0 3 1331 1336 1333
		f 3 -3637 3638 3639
		mu 0 3 1336 1331 1337
		f 3 3640 3641 -3638
		mu 0 3 1336 1338 1333
		f 3 -3642 3642 -3636
		mu 0 3 1333 1338 1334
		f 3 3643 3644 3645
		mu 0 3 1334 1339 1340
		f 3 -3644 -3643 3646
		mu 0 3 1339 1334 1338
		f 3 3647 3648 3649
		mu 0 3 1341 1342 1343
		f 3 -3648 3650 3651
		mu 0 3 1342 1341 1344
		f 3 3652 3653 -3652
		mu 0 3 1344 1345 1342
		f 3 -3653 3654 3655
		mu 0 3 1345 1344 1346
		f 3 3656 -3656 3657
		mu 0 3 1347 1345 1346
		f 3 3658 3659 -3658
		mu 0 3 1346 1348 1347
		f 3 3660 3661 3662
		mu 0 3 1349 1350 1351
		f 3 -3661 3663 3664
		mu 0 3 1350 1349 1352
		f 3 3665 3666 3667
		mu 0 3 1353 1354 1355
		f 3 -3666 3668 3669
		mu 0 3 1354 1353 1356
		f 3 3670 3671 3672
		mu 0 3 1357 1356 1358
		f 3 3673 -3672 -3669
		mu 0 3 1353 1358 1356
		f 3 3674 3675 3676
		mu 0 3 1359 1360 1361
		f 3 -3677 3677 3678
		mu 0 3 1359 1361 1339
		f 3 3679 3680 -3676
		mu 0 3 1360 1362 1361
		f 3 -3680 3681 3682
		mu 0 3 1362 1360 1363
		f 3 3683 3684 3685
		mu 0 3 1364 1365 1363
		f 3 -3685 3686 -3683
		mu 0 3 1363 1365 1362
		f 3 3687 3688 3689
		mu 0 3 1366 1360 1367
		f 3 -3688 3690 -3682
		mu 0 3 1360 1366 1363
		f 3 3691 -3691 3692
		mu 0 3 1368 1363 1366
		f 3 -3692 3693 -3686
		mu 0 3 1363 1368 1364
		f 3 3694 3695 3696
		mu 0 3 1369 1368 1370
		f 3 -3695 3697 -3694
		mu 0 3 1368 1369 1364
		f 3 3698 3699 3700
		mu 0 3 1371 1372 1373
		f 3 -3699 3701 3702
		mu 0 3 1372 1371 1374
		f 3 3703 3704 3705
		mu 0 3 1375 1376 1377
		f 3 -3706 3706 3707
		mu 0 3 1375 1377 1378
		f 3 3708 -3586 -3561
		mu 0 3 1295 1311 1292
		f 3 -3709 3709 3710
		mu 0 3 1311 1295 1379
		f 3 3711 3712 3713
		mu 0 3 1298 1380 1381
		f 3 -3712 -3564 3714
		mu 0 3 1380 1298 1297
		f 3 -3570 -3714 3715
		mu 0 3 1301 1298 1381
		f 3 -3716 3716 3717
		mu 0 3 1301 1381 1382
		f 3 3718 3719 3720
		mu 0 3 1383 1384 1385
		f 3 -3720 3721 3722
		mu 0 3 1385 1384 1386
		f 3 3723 3724 3725
		mu 0 3 1387 1388 1389
		f 3 3726 3727 -3726
		mu 0 3 1389 1370 1387
		f 3 3728 3729 3730
		mu 0 3 1390 1388 1391
		f 3 -3729 3731 -3725
		mu 0 3 1388 1390 1389
		f 3 3732 3733 3734
		mu 0 3 1392 1391 1393
		f 3 -3733 3735 -3731
		mu 0 3 1391 1392 1390
		f 3 3736 3737 -3730
		mu 0 3 1388 1394 1391
		f 3 -3737 3738 3739
		mu 0 3 1394 1388 1395
		f 3 3740 -3734 -3738
		mu 0 3 1394 1393 1391
		f 3 -3741 3741 3742
		mu 0 3 1393 1394 1396
		f 3 3743 -3743 3744
		mu 0 3 1397 1393 1396
		f 3 -3745 3745 3746
		mu 0 3 1397 1396 1398
		f 3 3747 3748 3749
		mu 0 3 1399 1294 1400
		f 3 -3748 3750 -3560
		mu 0 3 1294 1399 1295
		f 3 -3750 3751 3752
		mu 0 3 1399 1400 1401
		f 3 3753 3754 -3752
		mu 0 3 1400 1402 1401
		f 3 3755 3756 -3749
		mu 0 3 1294 1403 1400
		f 3 -3756 -3579 3757
		mu 0 3 1403 1294 1306
		f 3 3758 3759 3760
		mu 0 3 1404 1405 1406
		f 3 -3759 3761 3762
		mu 0 3 1405 1404 1407
		f 3 3763 3764 3765
		mu 0 3 1408 1409 1410
		f 3 -3764 3766 3767
		mu 0 3 1409 1408 1411
		f 3 3768 3769 3770
		mu 0 3 1412 1413 1414
		f 3 -3769 3771 3772
		mu 0 3 1413 1412 1408
		f 3 3773 3774 3775
		mu 0 3 1398 1415 1416
		f 3 -3775 3776 3777
		mu 0 3 1416 1415 1417
		f 3 3778 3779 3780
		mu 0 3 1418 1417 1419
		f 3 -3779 3781 -3778
		mu 0 3 1417 1418 1416
		f 3 3782 3783 3784
		mu 0 3 1420 1419 1421
		f 3 -3783 3785 -3781
		mu 0 3 1419 1420 1418
		f 3 3786 3787 3788
		mu 0 3 1357 1422 1423
		f 3 -3787 -3673 3789
		mu 0 3 1422 1357 1358
		f 3 3790 3791 -3674
		mu 0 3 1353 1424 1358
		f 3 -3791 3792 3793
		mu 0 3 1424 1353 1367
		f 3 3794 -3792 3795
		mu 0 3 1425 1358 1424
		f 3 -3795 3796 -3790
		mu 0 3 1358 1425 1422
		f 3 3797 3798 3799
		mu 0 3 1426 1427 1421
		f 3 -3784 3800 -3800
		mu 0 3 1421 1419 1426
		f 3 3801 3802 3803
		mu 0 3 1428 1427 1429
		f 3 -3802 3804 -3799
		mu 0 3 1427 1428 1421
		f 3 3805 3806 3807
		mu 0 3 1430 1429 1431
		f 3 -3806 3808 -3804
		mu 0 3 1429 1430 1428
		f 3 3809 3810 -3770
		mu 0 3 1413 1376 1414
		f 3 -3810 3811 -3705
		mu 0 3 1376 1413 1377
		f 3 -3583 3812 3813
		mu 0 3 1310 1309 1376
		f 3 -3814 -3704 3814
		mu 0 3 1310 1376 1375
		f 3 3815 3816 3817
		mu 0 3 1432 1433 1434
		f 3 -3818 3818 3819
		mu 0 3 1432 1434 1435
		f 3 3820 3821 3822
		mu 0 3 1436 1429 1437
		f 3 -3821 3823 -3807
		mu 0 3 1429 1436 1431
		f 3 3824 -3824 3825
		mu 0 3 1438 1431 1436
		f 3 -3825 3826 3827
		mu 0 3 1431 1438 1439
		f 3 3828 -3827 3829
		mu 0 3 1440 1439 1438
		f 3 -3829 3830 3831
		mu 0 3 1439 1440 1441
		f 3 3832 3833 3834
		mu 0 3 1442 1443 1444
		f 3 3835 3836 -3834
		mu 0 3 1443 1445 1444
		f 3 3837 3838 3839
		mu 0 3 1444 1446 1447
		f 3 -3840 3840 3841
		mu 0 3 1444 1447 1448
		f 3 3842 3843 3844
		mu 0 3 1449 1450 1451
		f 3 -3843 3845 3846
		mu 0 3 1450 1449 1442
		f 3 3847 3848 3849
		mu 0 3 1452 1438 1453
		f 3 -3848 3850 -3830
		mu 0 3 1438 1452 1440
		f 3 3851 -3851 3852
		mu 0 3 1454 1440 1452
		f 3 -3852 3853 3854
		mu 0 3 1440 1454 1455
		f 3 3855 3856 3857
		mu 0 3 1456 1454 1457
		f 3 -3856 3858 -3854
		mu 0 3 1454 1456 1455
		f 3 3859 3860 3861
		mu 0 3 1458 1452 1459
		f 3 -3860 3862 -3853
		mu 0 3 1452 1458 1454
		f 3 3863 -3857 -3863
		mu 0 3 1458 1457 1454
		f 3 -3864 3864 3865
		mu 0 3 1457 1458 1460
		f 3 -3835 -3842 3866
		mu 0 3 1442 1444 1448
		f 3 -3867 3867 -3847
		mu 0 3 1442 1448 1450
		f 3 3868 3869 3870
		mu 0 3 1449 1372 1443
		f 3 -3833 -3846 -3871
		mu 0 3 1443 1442 1449
		f 3 -3703 3871 3872
		mu 0 3 1372 1374 1461
		f 3 -3873 3873 -3870
		mu 0 3 1372 1461 1443
		f 3 3874 3875 3876
		mu 0 3 1462 1458 1463
		f 3 -3875 3877 -3865
		mu 0 3 1458 1462 1460
		f 3 3878 3879 3880
		mu 0 3 1464 1465 1466
		f 3 -3879 3881 3882
		mu 0 3 1465 1464 1467
		f 3 3883 3884 -3882
		mu 0 3 1464 1468 1467
		f 3 -3885 3885 3886
		mu 0 3 1467 1468 1469
		f 3 3887 3888 -3886
		mu 0 3 1468 1470 1469
		f 3 -3889 3889 3890
		mu 0 3 1469 1470 1471
		f 3 3891 3892 -3890
		mu 0 3 1470 1286 1471
		f 3 -3893 3893 3894
		mu 0 3 1471 1286 1472
		f 3 -3541 3895 -3894
		mu 0 3 1286 1287 1472
		f 3 -3896 3896 3897
		mu 0 3 1472 1287 1473
		f 3 -3545 3898 -3897
		mu 0 3 1287 1288 1473
		f 3 3899 -3899 3900
		mu 0 3 1474 1473 1288
		f 3 3901 3902 3903
		mu 0 3 1475 1474 1476
		f 3 -3901 3904 -3903
		mu 0 3 1474 1288 1476
		f 3 3905 3906 -3888
		mu 0 3 1468 1477 1470
		f 3 -3906 3907 3908
		mu 0 3 1477 1468 1478
		f 3 3909 3910 -3907
		mu 0 3 1477 1284 1470
		f 3 -3911 -3542 -3892
		mu 0 3 1470 1284 1286
		f 3 3911 3912 3913
		mu 0 3 1479 1478 1480
		f 3 -3912 3914 -3909
		mu 0 3 1478 1479 1477
		f 3 3915 -3910 -3915
		mu 0 3 1479 1284 1477
		f 3 -3916 3916 -3536
		mu 0 3 1284 1479 1282
		f 3 3917 3918 3919
		mu 0 3 1481 1482 1479
		f 3 -3920 -3914 3920
		mu 0 3 1481 1479 1480
		f 3 3921 -3917 -3919
		mu 0 3 1482 1282 1479;
	setAttr ".fc[2500:2999]"
		f 3 -3922 3922 3923
		mu 0 3 1282 1482 1483
		f 3 3924 3925 3926
		mu 0 3 1483 1484 1285
		f 3 -3927 -3537 -3924
		mu 0 3 1483 1285 1282
		f 3 3927 3928 3929
		mu 0 3 1485 1482 1486
		f 3 -3928 3930 -3923
		mu 0 3 1482 1485 1483
		f 3 3931 -3925 -3931
		mu 0 3 1485 1484 1483
		f 3 -3932 3932 3933
		mu 0 3 1484 1485 1487
		f 3 3934 -3904 3935
		mu 0 3 1487 1475 1476
		f 3 -3936 3936 -3934
		mu 0 3 1487 1476 1484
		f 3 3937 3938 3939
		mu 0 3 1488 1486 1481
		f 3 -3929 -3918 -3939
		mu 0 3 1486 1482 1481
		f 3 3940 3941 3942
		mu 0 3 1489 1488 1490
		f 3 -3940 3943 -3942
		mu 0 3 1488 1481 1490
		f 3 3944 3945 3946
		mu 0 3 1491 1489 1492
		f 3 -3943 3947 -3946
		mu 0 3 1489 1490 1492
		f 3 3948 3949 3950
		mu 0 3 1493 1491 1494
		f 3 -3947 3951 -3950
		mu 0 3 1491 1492 1494
		f 3 3952 3953 3954
		mu 0 3 1495 1494 1496
		f 3 -3953 3955 -3951
		mu 0 3 1494 1495 1493
		f 3 3956 3957 3958
		mu 0 3 1497 1496 1498
		f 3 -3957 3959 -3955
		mu 0 3 1496 1497 1495
		f 3 3960 3961 3962
		mu 0 3 1499 1498 1500
		f 3 -3961 3963 -3959
		mu 0 3 1498 1499 1497
		f 3 3964 3965 3966
		mu 0 3 1501 1500 1502
		f 3 -3965 3967 -3963
		mu 0 3 1500 1501 1499
		f 3 3968 3969 3970
		mu 0 3 1503 1502 1504
		f 3 -3969 3971 -3967
		mu 0 3 1502 1503 1501
		f 3 3972 3973 3974
		mu 0 3 1505 1504 1506
		f 3 -3973 3975 -3971
		mu 0 3 1504 1505 1503
		f 3 3976 3977 3978
		mu 0 3 1507 1506 1508
		f 3 -3977 3979 -3975
		mu 0 3 1506 1507 1505
		f 3 3980 3981 3982
		mu 0 3 1509 1508 1510
		f 3 -3981 3983 -3979
		mu 0 3 1508 1509 1507
		f 3 3984 3985 3986
		mu 0 3 1511 1510 1512
		f 3 -3985 3987 -3983
		mu 0 3 1510 1511 1509
		f 3 3988 3989 3990
		mu 0 3 1513 1512 1514
		f 3 -3989 3991 -3987
		mu 0 3 1512 1513 1511
		f 3 3992 3993 3994
		mu 0 3 1515 1514 1516
		f 3 -3993 3995 -3991
		mu 0 3 1514 1515 1513
		f 3 3996 3997 3998
		mu 0 3 1517 1516 1518
		f 3 -3997 3999 -3995
		mu 0 3 1516 1517 1515
		f 3 4000 4001 4002
		mu 0 3 1519 1518 1520
		f 3 -4001 4003 -3999
		mu 0 3 1518 1519 1517
		f 3 4004 4005 4006
		mu 0 3 1521 1520 1522
		f 3 -4005 4007 -4003
		mu 0 3 1520 1521 1519
		f 3 4008 4009 4010
		mu 0 3 1523 1522 1524
		f 3 -4009 4011 -4007
		mu 0 3 1522 1523 1521
		f 3 4012 4013 4014
		mu 0 3 1525 1524 1526
		f 3 -4013 4015 -4011
		mu 0 3 1524 1525 1523
		f 3 4016 4017 4018
		mu 0 3 1527 1526 1528
		f 3 -4017 4019 -4015
		mu 0 3 1526 1527 1525
		f 3 4020 4021 4022
		mu 0 3 1529 1528 1530
		f 3 -4021 4023 -4019
		mu 0 3 1528 1529 1527
		f 3 4024 4025 4026
		mu 0 3 1531 1530 1293
		f 3 -4025 4027 -4023
		mu 0 3 1530 1531 1529
		f 3 -3513 4028 4029
		mu 0 3 1271 1269 1531
		f 3 -4030 -4027 -3554
		mu 0 3 1271 1531 1293
		f 3 4030 4031 -3505
		mu 0 3 1265 1530 1266
		f 3 -4022 4032 -4032
		mu 0 3 1530 1528 1266
		f 3 4033 -3509 -3556
		mu 0 3 1293 1265 1267
		f 3 -4034 -4026 -4031
		mu 0 3 1265 1293 1530
		f 3 4034 -4033 4035
		mu 0 3 1532 1266 1528
		f 3 -4018 4036 -4036
		mu 0 3 1528 1526 1532
		f 3 4037 4038 4039
		mu 0 3 1533 1534 1532
		f 3 4040 4041 -4040
		mu 0 3 1532 1535 1533
		f 3 4042 4043 -3506
		mu 0 3 1266 1534 1264
		f 3 -4043 -4035 -4039
		mu 0 3 1534 1266 1532
		f 3 4044 -4041 -4037
		mu 0 3 1526 1535 1532
		f 3 -4045 -4014 4045
		mu 0 3 1535 1526 1524
		f 3 4046 4047 4048
		mu 0 3 1536 1537 1534
		f 3 -4038 4049 -4049
		mu 0 3 1534 1533 1536
		f 3 4050 4051 -3502
		mu 0 3 1264 1537 1261
		f 3 -4051 -4044 -4048
		mu 0 3 1537 1264 1534
		f 3 4052 4053 4054
		mu 0 3 1538 1536 1539
		f 3 -4053 4055 -4047
		mu 0 3 1536 1538 1537
		f 3 4056 -4052 -4056
		mu 0 3 1538 1261 1537
		f 3 -4057 4057 4058
		mu 0 3 1261 1538 1540
		f 3 4059 4060 4061
		mu 0 3 1541 1542 1540
		f 3 -4058 4062 -4062
		mu 0 3 1540 1538 1541
		f 3 4063 4064 -3549
		mu 0 3 1289 1540 1291
		f 3 -4065 -4061 4065
		mu 0 3 1291 1540 1542
		f 3 -3498 -4059 4066
		mu 0 3 1262 1261 1540
		f 3 -4064 -3559 -4067
		mu 0 3 1540 1289 1262
		f 3 4067 4068 4069
		mu 0 3 1543 1542 1544
		f 3 -4060 4070 -4069
		mu 0 3 1542 1541 1544
		f 3 4071 4072 4073
		mu 0 3 1291 1543 1545
		f 3 -4072 -4066 -4068
		mu 0 3 1543 1291 1542
		f 3 -3874 4074 -3836
		mu 0 3 1443 1461 1445
		f 3 4075 4076 -4075
		mu 0 3 1461 1546 1445
		f 3 4077 -4074 4078
		mu 0 3 1306 1291 1545
		f 3 -4078 -3578 -3550
		mu 0 3 1291 1306 1290
		f 3 4079 4080 4081
		mu 0 3 1547 1378 1548
		f 3 4082 4083 -4081
		mu 0 3 1378 1549 1548
		f 3 4084 4085 -3708
		mu 0 3 1378 1550 1375
		f 3 -4085 -4080 4086
		mu 0 3 1550 1378 1547
		f 3 4087 4088 -3844
		mu 0 3 1450 1345 1451
		f 3 -4088 4089 -3654
		mu 0 3 1345 1450 1342
		f 3 4090 4091 4092
		mu 0 3 1551 1435 1552
		f 3 -4091 4093 -3820
		mu 0 3 1435 1551 1432
		f 3 4094 -4086 4095
		mu 0 3 1553 1375 1550
		f 3 -4095 4096 -3815
		mu 0 3 1375 1553 1310
		f 3 4097 4098 4099
		mu 0 3 1347 1554 1555
		f 3 -4098 -3660 4100
		mu 0 3 1554 1347 1348
		f 3 4101 4102 -4087
		mu 0 3 1547 1551 1550
		f 3 -4102 4103 -4094
		mu 0 3 1551 1547 1432
		f 3 4104 4105 4106
		mu 0 3 1422 1556 1557
		f 3 -4105 -3797 4107
		mu 0 3 1556 1422 1425
		f 3 4108 4109 -4096
		mu 0 3 1550 1558 1553
		f 3 -4109 -4103 4110
		mu 0 3 1558 1550 1551
		f 3 4111 4112 -3710
		mu 0 3 1295 1559 1379
		f 3 -4112 -3751 4113
		mu 0 3 1559 1295 1399
		f 3 4114 4115 -4114
		mu 0 3 1399 1560 1559
		f 3 -4115 -3753 4116
		mu 0 3 1560 1399 1401
		f 3 4117 -3838 -3837
		mu 0 3 1445 1446 1444
		f 3 -4118 4118 4119
		mu 0 3 1446 1445 1307
		f 3 4120 4121 -4117
		mu 0 3 1401 1561 1560
		f 3 -4121 4122 4123
		mu 0 3 1561 1401 1562
		f 3 4124 4125 -4111
		mu 0 3 1551 1563 1558
		f 3 -4125 -4093 4126
		mu 0 3 1563 1551 1552
		f 3 4127 4128 -4124
		mu 0 3 1562 1564 1561
		f 3 -4128 4129 4130
		mu 0 3 1564 1562 1565
		f 3 4131 -4104 -4082
		mu 0 3 1548 1432 1547
		f 3 -4132 4132 -3816
		mu 0 3 1432 1548 1433
		f 3 4133 4134 -4131
		mu 0 3 1565 1566 1564
		f 3 -4134 4135 4136
		mu 0 3 1566 1565 1567
		f 3 4137 4138 -4084
		mu 0 3 1549 1568 1548
		f 3 -4138 4139 4140
		mu 0 3 1568 1549 1569
		f 3 -3757 4141 -3754
		mu 0 3 1400 1403 1402
		f 3 -4142 4142 4143
		mu 0 3 1402 1403 1570
		f 3 4144 4145 -4137
		mu 0 3 1567 1571 1566
		f 3 -4145 4146 4147
		mu 0 3 1571 1567 1572
		f 3 4148 4149 -4148
		mu 0 3 1572 1573 1571
		f 3 -4149 4150 4151
		mu 0 3 1573 1572 1574
		f 3 4152 -3721 4153
		mu 0 3 1381 1383 1385
		f 3 -4153 -3713 4154
		mu 0 3 1383 1381 1380
		f 3 4155 4156 4157
		mu 0 3 1574 1575 1576
		f 3 -4152 -4158 4158
		mu 0 3 1573 1574 1576
		f 3 4159 4160 -4159
		mu 0 3 1576 1577 1573
		f 3 4161 4162 4163
		mu 0 3 1578 1576 1579
		f 3 -4162 4164 -4160
		mu 0 3 1576 1578 1577
		f 3 4165 4166 4167
		mu 0 3 1351 1580 1581
		f 3 -4167 4168 4169
		mu 0 3 1581 1580 1582
		f 3 4170 4171 -4133
		mu 0 3 1548 1583 1433
		f 3 -4171 -4139 4172
		mu 0 3 1583 1548 1568
		f 3 4173 4174 4175
		mu 0 3 1584 1578 1585
		f 3 -4164 4176 -4175
		mu 0 3 1578 1579 1585
		f 3 4177 4178 4179
		mu 0 3 1586 1584 1587
		f 3 -4176 4180 -4179
		mu 0 3 1584 1585 1587
		f 3 4181 4182 4183
		mu 0 3 1588 1586 1589
		f 3 -4180 4184 -4183
		mu 0 3 1586 1587 1589
		f 3 4185 4186 4187
		mu 0 3 1590 1588 1316
		f 3 -4184 4188 -4187
		mu 0 3 1588 1589 1316
		f 3 -3594 4189 -4188
		mu 0 3 1316 1315 1590
		f 3 4190 -4190 4191
		mu 0 3 1591 1590 1315
		f 3 4192 -3591 4193
		mu 0 3 1592 1315 1312
		f 3 -4193 4194 -4192
		mu 0 3 1315 1592 1591
		f 3 4195 4196 4197
		mu 0 3 1593 1312 1594
		f 3 -4196 4198 -4194
		mu 0 3 1312 1593 1592
		f 3 4199 4200 4201
		mu 0 3 1595 1594 1596
		f 3 -4200 4202 -4198
		mu 0 3 1594 1595 1593
		f 3 4203 4204 4205
		mu 0 3 1597 1596 1598
		f 3 -4204 4206 -4202
		mu 0 3 1596 1597 1595
		f 3 4207 4208 4209
		mu 0 3 1599 1598 1600
		f 3 -4208 4210 -4206
		mu 0 3 1598 1599 1597
		f 3 4211 4212 4213
		mu 0 3 1601 1600 1602
		f 3 -4212 4214 -4210
		mu 0 3 1600 1601 1599
		f 3 4215 4216 -4214
		mu 0 3 1602 1603 1601
		f 3 -4216 4217 4218
		mu 0 3 1603 1602 1604
		f 3 4219 4220 -4219
		mu 0 3 1604 1605 1603
		f 3 -4220 4221 4222
		mu 0 3 1605 1604 1606
		f 3 4223 4224 -4223
		mu 0 3 1606 1607 1605
		f 3 -4224 4225 4226
		mu 0 3 1607 1606 1608
		f 3 4227 4228 -4227
		mu 0 3 1608 1609 1607
		f 3 -4228 4229 4230
		mu 0 3 1609 1608 1610
		f 3 4231 4232 -4231
		mu 0 3 1610 1611 1609
		f 3 -4232 4233 4234
		mu 0 3 1611 1610 1612
		f 3 4235 4236 -4235
		mu 0 3 1612 1613 1611
		f 3 4237 -4237 4238
		mu 0 3 1614 1611 1613
		f 3 4239 4240 -4239
		mu 0 3 1613 1615 1614
		f 3 -4241 4241 4242
		mu 0 3 1614 1615 1616
		f 3 4243 4244 -4242
		mu 0 3 1615 1617 1616
		f 3 4245 -4245 4246
		mu 0 3 1618 1616 1617
		f 3 4247 4248 -4247
		mu 0 3 1617 1619 1618
		f 3 4249 -4249 4250
		mu 0 3 1620 1618 1619
		f 3 4251 4252 -4251
		mu 0 3 1619 1621 1620
		f 3 4253 -4253 4254
		mu 0 3 1622 1620 1621
		f 3 4255 4256 -4255
		mu 0 3 1621 1623 1622
		f 3 4257 -4257 4258
		mu 0 3 1624 1622 1623
		f 3 4259 4260 -4259
		mu 0 3 1623 1625 1624
		f 3 4261 -4261 4262
		mu 0 3 1626 1624 1625
		f 3 4263 4264 -4263
		mu 0 3 1625 1627 1626
		f 3 4265 -4265 4266
		mu 0 3 1628 1626 1627
		f 3 4267 4268 -4267
		mu 0 3 1627 1629 1628
		f 3 4269 -4269 4270
		mu 0 3 1630 1628 1629
		f 3 4271 4272 -4271
		mu 0 3 1629 1631 1630
		f 3 4273 -4273 4274
		mu 0 3 1632 1630 1631
		f 3 4275 4276 4277
		mu 0 3 1633 1568 1634
		f 3 -4276 4278 -4173
		mu 0 3 1568 1633 1583
		f 3 4279 -4168 4280
		mu 0 3 1635 1351 1581
		f 3 -4280 4281 -3663
		mu 0 3 1351 1635 1349
		f 3 4282 4283 4284
		mu 0 3 1636 1632 1637
		f 3 -4275 4285 -4284
		mu 0 3 1632 1631 1637
		f 3 4286 4287 4288
		mu 0 3 1638 1639 1636
		f 3 -4289 -4285 4289
		mu 0 3 1638 1636 1637
		f 3 4290 4291 -4286
		mu 0 3 1631 1640 1637
		f 3 -4291 4292 4293
		mu 0 3 1640 1631 1641
		f 3 4294 -4290 4295
		mu 0 3 1642 1638 1637
		f 3 -4296 -4292 4296
		mu 0 3 1642 1637 1640
		f 3 4297 4298 -4297
		mu 0 3 1640 1643 1642
		f 3 -4298 4299 4300
		mu 0 3 1643 1640 1644
		f 3 4301 4302 4303
		mu 0 3 1461 1645 1646
		f 3 -4302 -3872 4304
		mu 0 3 1645 1461 1374
		f 3 4305 4306 -4076
		mu 0 3 1461 1647 1546
		f 3 -4306 -4304 4307
		mu 0 3 1647 1461 1646
		f 3 -3723 4308 4309
		mu 0 3 1385 1386 1648
		f 3 -4309 4310 4311
		mu 0 3 1648 1386 1649
		f 3 4312 -3717 -4154
		mu 0 3 1385 1382 1381
		f 3 -4313 -4310 4313
		mu 0 3 1382 1385 1648
		f 3 4314 4315 4316
		mu 0 3 1650 1643 1651
		f 3 -4315 4317 -4299
		mu 0 3 1643 1650 1642
		f 3 4318 -4318 4319
		mu 0 3 1652 1642 1650
		f 3 -4319 4320 -4295
		mu 0 3 1642 1652 1638
		f 3 4321 -4321 4322
		mu 0 3 1653 1638 1652
		f 3 -4322 4323 -4287
		mu 0 3 1638 1653 1639
		f 3 4324 4325 4326
		mu 0 3 1654 1650 1655
		f 3 -4325 4327 -4320
		mu 0 3 1650 1654 1652
		f 3 4328 -4328 4329
		mu 0 3 1656 1652 1654
		f 3 -4323 -4329 4330
		mu 0 3 1653 1652 1656
		f 3 4331 4332 4333
		mu 0 3 1403 1545 1657
		f 3 -4332 -3758 -4079
		mu 0 3 1545 1403 1306
		f 3 -4143 -4334 4334
		mu 0 3 1570 1403 1657
		f 3 -4335 4335 4336
		mu 0 3 1570 1657 1658
		f 3 4337 -4277 -4141
		mu 0 3 1569 1634 1568
		f 3 -4338 4338 4339
		mu 0 3 1634 1569 1659
		f 3 4340 4341 4342
		mu 0 3 1406 1574 1660
		f 3 -4342 -4151 4343
		mu 0 3 1660 1574 1572
		f 3 4344 -4343 4345
		mu 0 3 1661 1406 1660
		f 3 -4345 4346 -3761
		mu 0 3 1406 1661 1404
		f 3 4347 4348 4349
		mu 0 3 1662 1654 1663
		f 3 -4348 4350 -4330
		mu 0 3 1654 1662 1656
		f 3 4351 -4351 4352
		mu 0 3 1664 1656 1662
		f 3 -4352 4353 4354
		mu 0 3 1656 1664 1305
		f 3 4355 4356 4357
		mu 0 3 1665 1410 1296
		f 3 -4358 -3568 4358
		mu 0 3 1665 1296 1300
		f 3 4359 4360 4361
		mu 0 3 1666 1667 1664
		f 3 -4353 4362 -4362
		mu 0 3 1664 1662 1666
		f 3 4363 -4127 4364
		mu 0 3 1668 1563 1552
		f 3 -4364 4365 4366
		mu 0 3 1563 1668 1669
		f 3 -3859 4367 4368
		mu 0 3 1455 1456 1667
		f 3 -4369 -4360 4369
		mu 0 3 1455 1667 1666
		f 3 4370 -4097 4371
		mu 0 3 1446 1310 1553
		f 3 -4371 -4120 -3584
		mu 0 3 1310 1446 1307
		f 3 4372 4373 -4367
		mu 0 3 1669 1670 1563
		f 3 -4373 4374 4375
		mu 0 3 1670 1669 1671
		f 3 4376 -3831 -3855
		mu 0 3 1455 1441 1440
		f 3 -4377 -4370 4377
		mu 0 3 1441 1455 1666
		f 3 4378 4379 -4378
		mu 0 3 1666 1663 1441
		f 3 -4379 -4363 -4350
		mu 0 3 1663 1666 1662
		f 3 4380 -3832 -4380
		mu 0 3 1663 1439 1441
		f 3 -4381 4381 4382
		mu 0 3 1439 1663 1672
		f 3 4383 -4376 4384
		mu 0 3 1343 1670 1671
		f 3 4385 -3650 -4385
		mu 0 3 1671 1341 1343
		f 3 4386 -3566 -4357
		mu 0 3 1410 1299 1296
		f 3 -4387 -3765 4387
		mu 0 3 1299 1410 1409
		f 3 -3773 -3766 4388
		mu 0 3 1413 1408 1410
		f 3 -4389 -4356 4389
		mu 0 3 1413 1410 1665
		f 3 -3828 -4383 4390
		mu 0 3 1431 1439 1672
		f 3 4391 -3808 -4391
		mu 0 3 1672 1430 1431
		f 3 4392 4393 -4392
		mu 0 3 1672 1673 1430
		f 3 -4393 4394 4395
		mu 0 3 1673 1672 1655
		f 3 4396 4397 -4394
		mu 0 3 1673 1674 1430
		f 3 -4398 4398 -3809
		mu 0 3 1430 1674 1428
		f 3 4399 4400 4401
		mu 0 3 1556 1675 1676
		f 3 -4400 4402 4403
		mu 0 3 1675 1556 1677
		f 3 -4344 4404 4405
		mu 0 3 1660 1572 1678
		f 3 -4405 -4147 4406
		mu 0 3 1678 1572 1567
		f 3 4407 -4406 4408
		mu 0 3 1679 1660 1678
		f 3 -4408 4409 -4346
		mu 0 3 1660 1679 1661
		f 3 -3805 -4399 4410
		mu 0 3 1421 1428 1674
		f 3 4411 -3785 -4411
		mu 0 3 1674 1420 1421
		f 3 4412 4413 4414
		mu 0 3 1658 1680 1681
		f 3 -4413 -4336 4415
		mu 0 3 1680 1658 1657
		f 3 4416 4417 4418
		mu 0 3 1414 1309 1682
		f 3 -4417 -3811 -3813
		mu 0 3 1309 1414 1376
		f 3 4419 -4416 -4333
		mu 0 3 1545 1680 1657
		f 3 -4420 -4073 4420
		mu 0 3 1680 1545 1543
		f 3 4421 -3786 4422
		mu 0 3 1683 1418 1420
		f 3 -4422 4423 4424
		mu 0 3 1418 1683 1684
		f 3 4425 -3782 -4425
		mu 0 3 1684 1416 1418
		f 3 -4426 4426 4427
		mu 0 3 1416 1684 1685
		f 3 -4421 4428 4429
		mu 0 3 1680 1543 1686
		f 3 -4070 4430 -4429
		mu 0 3 1543 1544 1686
		f 3 4431 -4427 4432
		mu 0 3 1687 1685 1684
		f 3 -4432 4433 4434
		mu 0 3 1685 1687 1688
		f 3 4435 4436 -4435
		mu 0 3 1688 1397 1685
		f 3 -4436 4437 4438
		mu 0 3 1397 1688 1689
		f 3 -4437 -3747 4439
		mu 0 3 1685 1397 1398
		f 3 -4440 -3776 -4428
		mu 0 3 1685 1398 1416
		f 3 -4312 4440 4441
		mu 0 3 1648 1649 1690
		f 3 -4441 4442 4443
		mu 0 3 1690 1649 1691
		f 3 4444 4445 -4314
		mu 0 3 1648 1692 1382
		f 3 -4445 -4442 4446
		mu 0 3 1692 1648 1690
		f 3 -3744 -4439 4447
		mu 0 3 1393 1397 1689
		f 3 4448 -3735 -4448
		mu 0 3 1689 1392 1393
		f 3 4449 4450 4451
		mu 0 3 1693 1694 1695
		f 3 -4450 4452 4453
		mu 0 3 1694 1693 1696
		f 3 -4452 4454 4455
		mu 0 3 1693 1695 1645
		f 3 -4455 4456 -4303
		mu 0 3 1645 1695 1646
		f 3 -4444 4457 4458
		mu 0 3 1690 1691 1697
		f 3 -4458 4459 4460
		mu 0 3 1697 1691 1698
		f 3 4461 -3736 4462
		mu 0 3 1699 1390 1392
		f 3 -4462 4463 4464
		mu 0 3 1390 1699 1700
		f 3 4465 -3732 -4465
		mu 0 3 1700 1389 1390
		f 3 -4466 4466 4467
		mu 0 3 1389 1700 1701
		f 3 4468 4469 4470
		mu 0 3 1695 1702 1703
		f 3 -4469 -4451 4471
		mu 0 3 1702 1695 1694
		f 3 4472 -4467 4473
		mu 0 3 1704 1701 1700
		f 3 -4473 4474 4475
		mu 0 3 1701 1704 1705
		f 3 4476 4477 -4476
		mu 0 3 1705 1369 1701
		f 3 -4477 4478 4479
		mu 0 3 1369 1705 1706
		f 3 -3727 -4468 4480
		mu 0 3 1370 1389 1701
		f 3 -4481 -4478 -3697
		mu 0 3 1370 1701 1369
		f 3 4481 -3762 4482
		mu 0 3 1676 1407 1404
		f 3 -4482 -4401 4483
		mu 0 3 1407 1676 1675
		f 3 4484 4485 4486
		mu 0 3 1707 1675 1337
		f 3 -4485 4487 -4484
		mu 0 3 1675 1707 1407
		f 3 -3698 -4480 4488
		mu 0 3 1364 1369 1706
		f 3 -4489 4489 -3684
		mu 0 3 1364 1706 1365
		f 3 4490 4491 4492
		mu 0 3 1708 1709 1710
		f 3 -4491 4493 4494
		mu 0 3 1709 1708 1555
		f 3 4495 4496 -3670
		mu 0 3 1356 1346 1354
		f 3 -4496 4497 -3659
		mu 0 3 1346 1356 1348
		f 3 -3718 4498 4499
		mu 0 3 1301 1382 1711
		f 3 -4499 -4446 4500
		mu 0 3 1711 1382 1692
		f 3 4501 4502 4503
		mu 0 3 1712 1365 1713
		f 3 -4502 4504 -3687
		mu 0 3 1365 1712 1362
		f 3 4505 -3681 4506
		mu 0 3 1714 1361 1362
		f 3 -4507 -4505 4507
		mu 0 3 1714 1362 1712
		f 3 -3671 4508 -4498
		mu 0 3 1356 1357 1348
		f 3 4509 -4101 -4509
		mu 0 3 1357 1554 1348
		f 3 4510 4511 4512
		mu 0 3 1715 1714 1716
		f 3 -4508 4513 -4512
		mu 0 3 1714 1712 1716
		f 3 4514 4515 4516
		mu 0 3 1717 1340 1714
		f 3 -4517 -4511 4517
		mu 0 3 1717 1714 1715
		f 3 4518 -4506 -4516
		mu 0 3 1340 1361 1714
		f 3 -4519 -3645 -3678
		mu 0 3 1361 1340 1339
		f 3 4519 4520 4521
		mu 0 3 1718 1717 1719
		f 3 -4518 4522 -4521
		mu 0 3 1717 1715 1719
		f 3 4523 4524 4525
		mu 0 3 1335 1718 1720
		f 3 -4524 4526 -4520
		mu 0 3 1718 1335 1717
		f 3 4527 -4515 -4527
		mu 0 3 1335 1340 1717
		f 3 -4528 -3634 -3646
		mu 0 3 1340 1335 1334
		f 3 4528 4529 4530
		mu 0 3 1721 1720 1722
		f 3 -4525 4531 -4530
		mu 0 3 1720 1718 1722
		f 3 4532 4533 4534
		mu 0 3 1330 1721 1723
		f 3 -4533 4535 -4529
		mu 0 3 1721 1330 1720
		f 3 4536 -4536 -3622
		mu 0 3 1329 1720 1330
		f 3 -4537 -3635 -4526
		mu 0 3 1720 1329 1335
		f 3 -4534 4537 4538
		mu 0 3 1723 1721 1724
		f 3 -4539 4539 4540
		mu 0 3 1723 1724 1725
		f 3 4541 4542 4543
		mu 0 3 1325 1725 1726
		f 3 -4542 4544 -4541
		mu 0 3 1725 1325 1723
		f 3 4545 -3625 -4535
		mu 0 3 1723 1324 1330
		f 3 -4546 -4545 -3611
		mu 0 3 1324 1723 1325
		f 3 4546 -4543 4547
		mu 0 3 1598 1726 1725
		f 3 -4547 -4205 4548
		mu 0 3 1726 1598 1596
		f 3 4549 4550 -4549
		mu 0 3 1596 1319 1726
		f 3 -4550 -4201 4551
		mu 0 3 1319 1596 1594
		f 3 -3614 -4544 4552
		mu 0 3 1320 1325 1726
		f 3 -4551 -3602 -4553
		mu 0 3 1726 1319 1320
		f 3 4553 -4540 4554
		mu 0 3 1600 1725 1724
		f 3 -4554 -4209 -4548
		mu 0 3 1725 1600 1598
		f 3 4555 4556 4557
		mu 0 3 1727 1602 1724
		f 3 -4557 -4213 -4555
		mu 0 3 1724 1602 1600
		f 3 4558 -4558 -4538
		mu 0 3 1721 1727 1724
		f 3 -4559 -4531 4559
		mu 0 3 1727 1721 1722
		f 3 4560 4561 4562
		mu 0 3 1728 1604 1727
		f 3 -4562 -4218 -4556
		mu 0 3 1727 1604 1602
		f 3 4563 -4563 -4560
		mu 0 3 1722 1728 1727
		f 3 -4564 4564 4565
		mu 0 3 1728 1722 1729
		f 3 -4566 4566 4567
		mu 0 3 1728 1729 1730
		f 3 4568 4569 -4567
		mu 0 3 1729 1731 1730
		f 3 4570 -4565 -4532
		mu 0 3 1718 1729 1722
		f 3 -4571 -4522 4571
		mu 0 3 1729 1718 1719
		f 3 4572 -4569 -4572
		mu 0 3 1719 1731 1729
		f 3 -4573 4573 4574
		mu 0 3 1731 1719 1732
		f 3 -4575 4575 4576
		mu 0 3 1731 1732 1733
		f 3 4577 4578 -4576
		mu 0 3 1732 1734 1733
		f 3 4579 -4574 -4523
		mu 0 3 1715 1732 1719
		f 3 -4580 -4513 4580
		mu 0 3 1732 1715 1716
		f 3 4581 -4578 -4581
		mu 0 3 1716 1734 1732
		f 3 -4582 4582 4583
		mu 0 3 1734 1716 1735
		f 3 -4584 4584 4585
		mu 0 3 1734 1735 1736
		f 3 4586 4587 -4585
		mu 0 3 1735 1737 1736
		f 3 4588 -4583 -4514
		mu 0 3 1712 1735 1716
		f 3 -4589 -4504 4589
		mu 0 3 1735 1712 1713
		f 3 4590 -4587 -4590
		mu 0 3 1713 1737 1735
		f 3 -4591 4591 4592
		mu 0 3 1737 1713 1738
		f 3 -4593 4593 4594
		mu 0 3 1737 1738 1739
		f 3 4595 4596 -4594
		mu 0 3 1738 1740 1739
		f 3 4597 4598 -4592
		mu 0 3 1713 1706 1738
		f 3 -4598 -4503 -4490
		mu 0 3 1706 1713 1365
		f 3 -4479 4599 -4599
		mu 0 3 1706 1705 1738
		f 3 -4600 4600 -4596
		mu 0 3 1738 1705 1740
		f 3 4601 4602 4603
		mu 0 3 1740 1704 1741
		f 3 -4602 -4601 -4475
		mu 0 3 1704 1740 1705
		f 3 4604 -4510 -3789
		mu 0 3 1423 1554 1357
		f 3 -4605 4605 4606
		mu 0 3 1554 1423 1742
		f 3 4607 4608 -4495
		mu 0 3 1555 1742 1709
		f 3 -4608 -4099 -4607
		mu 0 3 1742 1555 1554
		f 3 -4407 4609 4610
		mu 0 3 1678 1567 1743
		f 3 -4610 -4136 4611
		mu 0 3 1743 1567 1565
		f 3 -4170 4612 4613
		mu 0 3 1581 1582 1658
		f 3 -4337 -4613 4614
		mu 0 3 1570 1658 1582
		f 3 4615 4616 4617
		mu 0 3 1549 1744 1745
		f 3 -4618 4618 -4140
		mu 0 3 1549 1745 1569
		f 3 -4281 4619 4620
		mu 0 3 1635 1581 1681
		f 3 -4415 -4620 -4614
		mu 0 3 1658 1681 1581
		f 3 4621 -4474 -4464
		mu 0 3 1699 1704 1700
		f 3 -4622 4622 4623
		mu 0 3 1704 1699 1746
		f 3 4624 -4623 4625
		mu 0 3 1747 1746 1699
		f 3 -4625 4626 4627
		mu 0 3 1746 1747 1748
		f 3 4628 4629 4630
		mu 0 3 1748 1749 1750
		f 3 -4629 -4627 4631
		mu 0 3 1749 1748 1747
		f 3 -4449 4632 4633
		mu 0 3 1392 1689 1747
		f 3 -4634 -4626 -4463
		mu 0 3 1392 1747 1699
		f 3 4634 -4632 -4633
		mu 0 3 1689 1749 1747
		f 3 -4635 -4438 4635
		mu 0 3 1749 1689 1688
		f 3 4636 -4434 4637
		mu 0 3 1751 1688 1687
		f 3 -4637 4638 -4636
		mu 0 3 1688 1751 1749
		f 3 -4471 4639 -4457
		mu 0 3 1695 1703 1646
		f 3 -4640 4640 -4308
		mu 0 3 1646 1703 1647
		f 3 4641 4642 4643
		mu 0 3 1703 1752 1753
		f 3 -4642 -4470 4644
		mu 0 3 1752 1703 1702
		f 3 -4644 4645 -4641
		mu 0 3 1703 1753 1647
		f 3 -4646 4646 4647
		mu 0 3 1647 1753 1754
		f 3 4648 -4459 4649
		mu 0 3 1755 1690 1697
		f 3 -4649 4650 -4447
		mu 0 3 1690 1755 1692
		f 3 4651 4652 -4606
		mu 0 3 1423 1352 1742
		f 3 -4653 -3664 4653
		mu 0 3 1742 1352 1349
		f 3 4654 -4090 -3868
		mu 0 3 1448 1342 1450
		f 3 -4655 4655 -3649
		mu 0 3 1342 1448 1343
		f 3 -4424 4656 4657
		mu 0 3 1684 1683 1756
		f 3 4658 -4433 -4658
		mu 0 3 1756 1687 1684
		f 3 4659 4660 4661
		mu 0 3 1757 1683 1758
		f 3 -4660 4662 -4657
		mu 0 3 1683 1757 1756
		f 3 4663 4664 -4316
		mu 0 3 1643 1758 1651
		f 3 -4664 4665 -4662
		mu 0 3 1758 1643 1757
		f 3 -4412 4666 4667
		mu 0 3 1420 1674 1758
		f 3 -4661 -4423 -4668
		mu 0 3 1758 1683 1420
		f 3 -4665 4668 4669
		mu 0 3 1651 1758 1673
		f 3 -4669 -4667 -4397
		mu 0 3 1673 1758 1674
		f 3 4670 -4670 -4396
		mu 0 3 1655 1651 1673
		f 3 -4671 -4326 -4317
		mu 0 3 1651 1655 1650
		f 3 4671 -3908 -3884
		mu 0 3 1464 1478 1468
		f 3 -4672 4672 4673
		mu 0 3 1478 1464 1759
		f 3 4674 -4500 4675
		mu 0 3 1745 1301 1711
		f 3 -4675 4676 -3571
		mu 0 3 1301 1745 1300
		f 3 4677 4678 4679
		mu 0 3 1753 1760 1761
		f 3 -4678 -4643 4680
		mu 0 3 1760 1753 1752
		f 3 -4680 4681 -4647
		mu 0 3 1753 1761 1754
		f 3 -4682 4682 4683
		mu 0 3 1754 1761 1682
		f 3 4684 -4656 -3841
		mu 0 3 1447 1343 1448
		f 3 -4685 4685 -4384
		mu 0 3 1343 1447 1670
		f 3 4686 4687 4688
		mu 0 3 1644 1762 1757
		f 3 -4666 -4301 -4689
		mu 0 3 1757 1643 1644
		f 3 4689 -4663 -4688
		mu 0 3 1762 1756 1757
		f 3 -4690 4690 4691
		mu 0 3 1756 1762 1763
		f 3 4692 4693 4694
		mu 0 3 1764 1765 1763
		f 3 -4691 4695 -4695
		mu 0 3 1763 1762 1764
		f 3 4696 4697 4698
		mu 0 3 1751 1765 1766
		f 3 -4697 4699 -4694
		mu 0 3 1765 1751 1763
		f 3 -4659 -4692 4700
		mu 0 3 1687 1756 1763
		f 3 -4701 -4700 -4638
		mu 0 3 1687 1763 1751
		f 3 4701 -4621 4702
		mu 0 3 1710 1635 1681
		f 3 -4702 -4492 4703
		mu 0 3 1635 1710 1709
		f 3 4704 4705 -4703
		mu 0 3 1681 1686 1710
		f 3 -4705 -4414 -4430
		mu 0 3 1686 1681 1680
		f 3 4706 -4630 -4639
		mu 0 3 1751 1750 1749
		f 3 -4707 -4699 4707
		mu 0 3 1750 1751 1766
		f 3 4708 -4611 4709
		mu 0 3 1580 1678 1743
		f 3 -4709 4710 -4409
		mu 0 3 1678 1580 1679
		f 3 4711 4712 -4501
		mu 0 3 1692 1659 1711
		f 3 -4712 -4651 4713
		mu 0 3 1659 1692 1755
		f 3 4714 4715 -4359
		mu 0 3 1300 1744 1665
		f 3 -4715 -4677 -4617
		mu 0 3 1744 1300 1745
		f 3 4716 4717 4718
		mu 0 3 1767 1750 1768
		f 3 -4717 4719 -4631
		mu 0 3 1750 1767 1748
		f 3 -4628 4720 4721
		mu 0 3 1746 1748 1769
		f 3 -4721 -4720 4722
		mu 0 3 1769 1748 1767
		f 3 -4177 4723 4724
		mu 0 3 1585 1579 1770
		f 3 -4725 4725 4726
		mu 0 3 1585 1770 1771
		f 3 4727 4728 4729
		mu 0 3 1772 1767 1773
		f 3 -4728 4730 -4723
		mu 0 3 1767 1772 1769
		f 3 4731 4732 4733
		mu 0 3 1774 1741 1769
		f 3 -4734 -4731 4734
		mu 0 3 1774 1769 1772
		f 3 4735 -4722 -4733
		mu 0 3 1741 1746 1769
		f 3 -4736 -4603 -4624
		mu 0 3 1746 1741 1704
		f 3 4736 4737 4738
		mu 0 3 1775 1772 1776
		f 3 -4737 4739 -4735
		mu 0 3 1772 1775 1774;
	setAttr ".fc[3000:3380]"
		f 3 4740 4741 4742
		mu 0 3 1739 1775 1777
		f 3 -4741 4743 -4740
		mu 0 3 1775 1739 1774
		f 3 4744 -4732 -4744
		mu 0 3 1739 1741 1774
		f 3 -4745 -4597 -4604
		mu 0 3 1741 1739 1740
		f 3 4745 4746 4747
		mu 0 3 1778 1777 1779
		f 3 -4742 4748 -4747
		mu 0 3 1777 1775 1779
		f 3 4749 4750 4751
		mu 0 3 1736 1778 1780
		f 3 -4750 4752 -4746
		mu 0 3 1778 1736 1777
		f 3 4753 -4753 -4588
		mu 0 3 1737 1777 1736
		f 3 -4754 -4595 -4743
		mu 0 3 1777 1737 1739
		f 3 4754 4755 4756
		mu 0 3 1781 1780 1782
		f 3 -4751 4757 -4756
		mu 0 3 1780 1778 1782
		f 3 4758 4759 4760
		mu 0 3 1733 1781 1783
		f 3 -4759 4761 -4755
		mu 0 3 1781 1733 1780
		f 3 4762 -4762 -4579
		mu 0 3 1734 1780 1733
		f 3 -4763 -4586 -4752
		mu 0 3 1780 1734 1736
		f 3 4763 4764 -4230
		mu 0 3 1608 1783 1610
		f 3 -4760 4765 -4765
		mu 0 3 1783 1781 1610
		f 3 4766 -4226 4767
		mu 0 3 1730 1608 1606
		f 3 -4767 4768 -4764
		mu 0 3 1608 1730 1783
		f 3 4769 -4769 -4570
		mu 0 3 1731 1783 1730
		f 3 -4770 -4577 -4761
		mu 0 3 1783 1731 1733
		f 3 -4234 -4766 4770
		mu 0 3 1612 1610 1781
		f 3 -4757 4771 -4771
		mu 0 3 1781 1782 1612
		f 3 4772 4773 -4236
		mu 0 3 1612 1784 1613
		f 3 -4773 -4772 4774
		mu 0 3 1784 1612 1782
		f 3 4775 -4775 -4758
		mu 0 3 1778 1784 1782
		f 3 -4776 -4748 4776
		mu 0 3 1784 1778 1779
		f 3 4777 4778 -4240
		mu 0 3 1613 1785 1615
		f 3 -4778 -4774 4779
		mu 0 3 1785 1613 1784
		f 3 4780 4781 -4777
		mu 0 3 1779 1786 1784
		f 3 -4782 4782 -4780
		mu 0 3 1784 1786 1785
		f 3 4783 4784 4785
		mu 0 3 1785 1787 1788
		f 3 -4784 -4783 4786
		mu 0 3 1787 1785 1786
		f 3 4787 4788 -4781
		mu 0 3 1779 1776 1786
		f 3 -4788 -4749 -4739
		mu 0 3 1776 1779 1775
		f 3 4789 4790 -4789
		mu 0 3 1776 1789 1786
		f 3 -4791 4791 -4787
		mu 0 3 1786 1789 1787
		f 3 4792 4793 4794
		mu 0 3 1787 1790 1791
		f 3 -4793 -4792 4795
		mu 0 3 1790 1787 1789
		f 3 4796 4797 -4790
		mu 0 3 1776 1773 1789
		f 3 -4797 -4738 -4730
		mu 0 3 1773 1776 1772
		f 3 4798 4799 -4798
		mu 0 3 1773 1792 1789
		f 3 -4800 4800 -4796
		mu 0 3 1789 1792 1790
		f 3 4801 4802 4803
		mu 0 3 1790 1793 1794
		f 3 -4802 -4801 4804
		mu 0 3 1793 1790 1792
		f 3 4805 4806 -4799
		mu 0 3 1773 1768 1792
		f 3 -4806 -4729 -4719
		mu 0 3 1768 1773 1767
		f 3 4807 4808 -4807
		mu 0 3 1768 1795 1792
		f 3 -4809 4809 -4805
		mu 0 3 1792 1795 1793
		f 3 4810 4811 4812
		mu 0 3 1795 1796 1279
		f 3 -4813 4813 -4810
		mu 0 3 1795 1279 1793
		f 3 4814 -4808 -4718
		mu 0 3 1750 1795 1768
		f 3 -4815 -4708 4815
		mu 0 3 1795 1750 1766
		f 3 4816 -4811 -4816
		mu 0 3 1766 1796 1795
		f 3 -4817 -4698 4817
		mu 0 3 1796 1766 1765
		f 3 -4693 4818 4819
		mu 0 3 1765 1764 1797
		f 3 -4820 4820 -4818
		mu 0 3 1765 1797 1796
		f 3 4821 4822 -4652
		mu 0 3 1423 1557 1352
		f 3 -4822 -3788 -4107
		mu 0 3 1557 1423 1422
		f 3 -4483 4823 4824
		mu 0 3 1676 1404 1798
		f 3 -4824 -4347 4825
		mu 0 3 1798 1404 1661
		f 3 4826 -4825 4827
		mu 0 3 1557 1676 1798
		f 3 -4827 -4106 -4402
		mu 0 3 1676 1557 1556
		f 3 -3707 4828 4829
		mu 0 3 1378 1377 1744
		f 3 -4830 -4616 -4083
		mu 0 3 1378 1744 1549
		f 3 4830 4831 -4431
		mu 0 3 1544 1799 1686
		f 3 -4831 4832 4833
		mu 0 3 1799 1544 1800
		f 3 -4832 4834 -4706
		mu 0 3 1686 1799 1710
		f 3 -4835 4835 -4493
		mu 0 3 1710 1799 1708
		f 3 -4687 4836 4837
		mu 0 3 1762 1644 1801
		f 3 -4838 4838 -4696
		mu 0 3 1762 1801 1764
		f 3 4839 4840 -4837
		mu 0 3 1644 1641 1801
		f 3 -4840 -4300 -4294
		mu 0 3 1641 1644 1640
		f 3 -4826 4841 4842
		mu 0 3 1798 1661 1350
		f 3 -4842 -4410 4843
		mu 0 3 1350 1661 1679
		f 3 4844 -4843 -3665
		mu 0 3 1352 1798 1350
		f 3 -4845 -4823 -4828
		mu 0 3 1798 1352 1557
		f 3 4845 4846 4847
		mu 0 3 1708 1802 1803
		f 3 -4846 -4836 4848
		mu 0 3 1802 1708 1799
		f 3 4849 -4293 -4272
		mu 0 3 1629 1641 1631
		f 3 -4850 4850 4851
		mu 0 3 1641 1629 1804
		f 3 4852 -4841 -4852
		mu 0 3 1804 1801 1641
		f 3 -4853 4853 4854
		mu 0 3 1801 1804 1805
		f 3 4855 -4854 4856
		mu 0 3 1806 1805 1804
		f 3 -4856 4857 4858
		mu 0 3 1805 1806 1278
		f 3 4859 -3525 4860
		mu 0 3 1797 1278 1275
		f 3 -4860 4861 -4859
		mu 0 3 1278 1797 1805
		f 3 -4839 -4855 4862
		mu 0 3 1764 1801 1805
		f 3 -4863 -4862 -4819
		mu 0 3 1764 1805 1797
		f 3 4863 4864 -4264
		mu 0 3 1625 1806 1627
		f 3 -4864 4865 4866
		mu 0 3 1806 1625 1807
		f 3 4867 -4858 -4867
		mu 0 3 1807 1278 1806
		f 3 -4868 4868 -3526
		mu 0 3 1278 1807 1276
		f 3 4869 -4851 -4268
		mu 0 3 1627 1804 1629
		f 3 -4870 -4865 -4857
		mu 0 3 1804 1627 1806
		f 3 4870 -4866 -4260
		mu 0 3 1623 1807 1625
		f 3 -4871 4871 4872
		mu 0 3 1807 1623 1808
		f 3 4873 -4869 -4873
		mu 0 3 1808 1276 1807
		f 3 -4874 4874 -3532
		mu 0 3 1276 1808 1281
		f 3 4875 -4872 -4256
		mu 0 3 1621 1808 1623
		f 3 -4876 4876 4877
		mu 0 3 1808 1621 1809
		f 3 4878 -4875 -4878
		mu 0 3 1809 1281 1808
		f 3 -4879 4879 4880
		mu 0 3 1281 1809 1810
		f 3 4881 4882 4883
		mu 0 3 1811 1791 1810
		f 3 -4884 -4880 4884
		mu 0 3 1811 1810 1809
		f 3 4885 4886 -4883
		mu 0 3 1791 1794 1810
		f 3 -4886 -4794 -4804
		mu 0 3 1794 1791 1790
		f 3 4887 4888 -4887
		mu 0 3 1794 1280 1810
		f 3 -4889 -3533 -4881
		mu 0 3 1810 1280 1281
		f 3 4889 -4877 -4252
		mu 0 3 1619 1809 1621
		f 3 -4890 4890 -4885
		mu 0 3 1809 1619 1811
		f 3 4891 -4891 -4248
		mu 0 3 1617 1811 1619
		f 3 4892 4893 -4892
		mu 0 3 1617 1788 1811
		f 3 4894 -4882 -4894
		mu 0 3 1788 1791 1811
		f 3 -4895 -4785 -4795
		mu 0 3 1791 1788 1787
		f 3 4895 -3530 -4812
		mu 0 3 1796 1275 1279
		f 3 -4896 -4821 -4861
		mu 0 3 1275 1796 1797
		f 3 -4814 4896 -4803
		mu 0 3 1793 1279 1794
		f 3 -4897 -3529 -4888
		mu 0 3 1794 1279 1280
		f 3 -4779 -4786 4897
		mu 0 3 1615 1785 1788
		f 3 -4898 -4893 -4244
		mu 0 3 1615 1788 1617
		f 3 4898 -4222 -4561
		mu 0 3 1728 1606 1604
		f 3 -4899 -4568 -4768
		mu 0 3 1606 1728 1730
		f 3 4899 4900 -3760
		mu 0 3 1405 1575 1406
		f 3 -4341 -4901 -4156
		mu 0 3 1574 1406 1575
		f 3 4901 -4395 -4382
		mu 0 3 1663 1655 1672
		f 3 -4902 -4349 -4327
		mu 0 3 1655 1663 1654
		f 3 -4844 4902 -3662
		mu 0 3 1350 1679 1351
		f 3 -4903 -4711 -4166
		mu 0 3 1351 1679 1580
		f 3 4903 -4324 4904
		mu 0 3 1303 1639 1653
		f 3 -4904 4905 4906
		mu 0 3 1639 1303 1812
		f 3 4907 -4331 -4355
		mu 0 3 1305 1653 1656
		f 3 -4908 -3576 -4905
		mu 0 3 1653 1305 1303
		f 3 4908 -4906 4909
		mu 0 3 1813 1812 1303
		f 3 -3572 4910 -4910
		mu 0 3 1303 1302 1813
		f 3 4911 -4126 4912
		mu 0 3 1447 1558 1563
		f 3 -4913 -4374 -4686
		mu 0 3 1447 1563 1670
		f 3 -4100 4913 4914
		mu 0 3 1347 1555 1803
		f 3 -4848 -4914 -4494
		mu 0 3 1708 1803 1555
		f 3 4915 4916 -4911
		mu 0 3 1302 1814 1813
		f 3 -4916 4917 4918
		mu 0 3 1814 1302 1815
		f 3 4919 4920 4921
		mu 0 3 1304 1816 1815
		f 3 -4918 -3574 -4922
		mu 0 3 1815 1302 1304
		f 3 -3603 -4552 4922
		mu 0 3 1314 1319 1594
		f 3 -4197 -3590 -4923
		mu 0 3 1594 1312 1314
		f 3 -4189 4923 -3595
		mu 0 3 1316 1589 1317
		f 3 4924 -3605 -4924
		mu 0 3 1589 1321 1317
		f 3 4925 -4925 -4185
		mu 0 3 1587 1321 1589
		f 3 -4926 4926 4927
		mu 0 3 1321 1587 1817
		f 3 -4928 4928 -3606
		mu 0 3 1321 1817 1322
		f 3 4929 -3618 -4929
		mu 0 3 1817 1326 1322
		f 3 4930 -4927 -4181
		mu 0 3 1585 1817 1587
		f 3 -4931 -4727 4931
		mu 0 3 1817 1585 1771
		f 3 4932 -4932 4933
		mu 0 3 1818 1817 1771
		f 3 -4933 4934 -4930
		mu 0 3 1817 1818 1326
		f 3 4935 -4935 4936
		mu 0 3 1332 1326 1818
		f 3 -4936 -3628 -3616
		mu 0 3 1326 1332 1327
		f 3 4937 4938 -4934
		mu 0 3 1771 1819 1818
		f 3 -4938 -4726 4939
		mu 0 3 1819 1771 1770
		f 3 4940 4941 -4939
		mu 0 3 1819 1707 1818
		f 3 -4942 4942 -4937
		mu 0 3 1818 1707 1332
		f 3 4943 -3639 -3629
		mu 0 3 1332 1337 1331
		f 3 -4944 -4943 -4487
		mu 0 3 1337 1332 1707
		f 3 -3937 -3905 4944
		mu 0 3 1484 1476 1288
		f 3 -4945 -3544 -3926
		mu 0 3 1484 1288 1285
		f 3 4945 -4063 4946
		mu 0 3 1820 1541 1538
		f 3 -4947 -4055 4947
		mu 0 3 1820 1538 1539
		f 3 4948 -4488 -4941
		mu 0 3 1819 1407 1707
		f 3 -4949 4949 -3763
		mu 0 3 1407 1819 1405
		f 3 -4834 4950 4951
		mu 0 3 1799 1800 1373
		f 3 -4952 4952 -4849
		mu 0 3 1799 1373 1802
		f 3 4953 -4953 -3700
		mu 0 3 1372 1802 1373
		f 3 -4954 -3869 4954
		mu 0 3 1802 1372 1449
		f 3 -4612 4955 4956
		mu 0 3 1743 1565 1821
		f 3 -4956 -4130 4957
		mu 0 3 1821 1565 1562
		f 3 4958 4959 -3640
		mu 0 3 1337 1677 1336
		f 3 -4959 -4486 -4404
		mu 0 3 1677 1337 1675
		f 3 4960 4961 -4960
		mu 0 3 1677 1822 1336
		f 3 -4962 4962 -3641
		mu 0 3 1336 1822 1338
		f 3 4963 -3679 -3647
		mu 0 3 1338 1359 1339
		f 3 -4964 -4963 4964
		mu 0 3 1359 1338 1822
		f 3 4965 -4403 -4108
		mu 0 3 1425 1677 1556
		f 3 -4966 4966 -4961
		mu 0 3 1677 1425 1822
		f 3 4967 -4967 -3796
		mu 0 3 1424 1822 1425
		f 3 -4968 4968 -4965
		mu 0 3 1822 1424 1359
		f 3 4969 -4969 -3794
		mu 0 3 1367 1359 1424
		f 3 -4970 -3689 -3675
		mu 0 3 1359 1367 1360
		f 3 4970 4971 4972
		mu 0 3 1761 1823 1412
		f 3 -4971 -4679 4973
		mu 0 3 1823 1761 1760
		f 3 4974 -4419 -4683
		mu 0 3 1761 1414 1682
		f 3 -4975 -4973 -3771
		mu 0 3 1414 1761 1412
		f 3 4975 -3767 -3772
		mu 0 3 1412 1411 1408
		f 3 -4976 -4972 4976
		mu 0 3 1411 1412 1823
		f 3 4977 -3812 -4390
		mu 0 3 1665 1377 1413
		f 3 -4978 -4716 -4829
		mu 0 3 1377 1665 1744
		f 3 4978 4979 4980
		mu 0 3 1395 1824 1341
		f 3 -4981 -4386 4981
		mu 0 3 1395 1341 1671
		f 3 -4340 4982 4983
		mu 0 3 1634 1659 1825
		f 3 -4714 4984 -4983
		mu 0 3 1659 1755 1825
		f 3 4985 -3793 -3668
		mu 0 3 1355 1367 1353
		f 3 -4986 4986 -3690
		mu 0 3 1367 1355 1366
		f 3 4987 -3693 4988
		mu 0 3 1826 1368 1366
		f 3 -4989 -4987 4989
		mu 0 3 1826 1366 1355
		f 3 4990 -4988 4991
		mu 0 3 1387 1368 1826
		f 3 -4991 -3728 -3696
		mu 0 3 1368 1387 1370
		f 3 4992 4993 -4990
		mu 0 3 1355 1827 1826
		f 3 -4993 -3667 4994
		mu 0 3 1827 1355 1354
		f 3 4995 4996 -4994
		mu 0 3 1827 1824 1826
		f 3 -4992 -4997 4997
		mu 0 3 1387 1826 1824
		f 3 4998 -3739 -3724
		mu 0 3 1387 1395 1388
		f 3 -4999 -4998 -4979
		mu 0 3 1395 1387 1824
		f 3 4999 -4833 -4071
		mu 0 3 1541 1800 1544
		f 3 -5000 -4946 5000
		mu 0 3 1800 1541 1820
		f 3 -5001 5001 -4951
		mu 0 3 1800 1820 1373
		f 3 5002 -3701 -5002
		mu 0 3 1820 1371 1373
		f 3 5003 5004 -4948
		mu 0 3 1539 1828 1820
		f 3 -5005 5005 -5003
		mu 0 3 1820 1828 1371
		f 3 5006 -4957 5007
		mu 0 3 1582 1743 1821
		f 3 -5007 -4169 -4710
		mu 0 3 1743 1582 1580
		f 3 -3702 -5006 5008
		mu 0 3 1374 1371 1828
		f 3 -5009 5009 -4305
		mu 0 3 1374 1828 1645
		f 3 5010 5011 -4054
		mu 0 3 1536 1829 1539
		f 3 -5012 5012 -5004
		mu 0 3 1539 1829 1828
		f 3 -4982 5013 -3740
		mu 0 3 1395 1671 1394
		f 3 -5014 -4375 5014
		mu 0 3 1394 1671 1669
		f 3 5015 -3742 -5015
		mu 0 3 1669 1396 1394
		f 3 -5016 -4366 5016
		mu 0 3 1396 1669 1668
		f 3 -3746 -5017 5017
		mu 0 3 1398 1396 1668
		f 3 5018 -3774 -5018
		mu 0 3 1668 1415 1398
		f 3 5019 5020 -4724
		mu 0 3 1579 1575 1770
		f 3 -5020 -4163 -4157
		mu 0 3 1575 1579 1576
		f 3 5021 -4915 5022
		mu 0 3 1451 1347 1803
		f 3 -5022 -4089 -3657
		mu 0 3 1347 1451 1345
		f 3 -4955 -3845 5023
		mu 0 3 1802 1449 1451
		f 3 -5024 -5023 -4847
		mu 0 3 1802 1451 1803
		f 3 -4092 5024 5025
		mu 0 3 1552 1435 1415
		f 3 -5019 -4365 -5026
		mu 0 3 1415 1668 1552
		f 3 5026 -3819 5027
		mu 0 3 1417 1435 1434
		f 3 -5027 -3777 -5025
		mu 0 3 1435 1417 1415
		f 3 5028 5029 -3801
		mu 0 3 1419 1434 1426
		f 3 -5029 -3780 -5028
		mu 0 3 1434 1419 1417
		f 3 -4996 5030 -4980
		mu 0 3 1824 1827 1341
		f 3 5031 -3651 -5031
		mu 0 3 1827 1344 1341
		f 3 5032 -5032 -4995
		mu 0 3 1354 1344 1827
		f 3 -5033 -4497 -3655
		mu 0 3 1344 1354 1346
		f 3 -4958 5033 5034
		mu 0 3 1821 1562 1402
		f 3 -3755 -5034 -4123
		mu 0 3 1401 1402 1562
		f 3 -4172 5035 5036
		mu 0 3 1433 1583 1426
		f 3 -5037 -5030 -3817
		mu 0 3 1433 1426 1434
		f 3 5037 -5036 -4279
		mu 0 3 1633 1426 1583
		f 3 -5038 5038 -3798
		mu 0 3 1426 1633 1427
		f 3 5039 -5039 5040
		mu 0 3 1437 1427 1633
		f 3 -5040 -3822 -3803
		mu 0 3 1427 1437 1429
		f 3 5041 5042 5043
		mu 0 3 1546 1754 1308
		f 3 -5042 -4307 -4648
		mu 0 3 1754 1546 1647
		f 3 5044 -4119 -4077
		mu 0 3 1546 1307 1445
		f 3 -5045 -5044 -3580
		mu 0 3 1307 1546 1308
		f 3 5045 -5043 -4684
		mu 0 3 1682 1308 1754
		f 3 -5046 -4418 -3581
		mu 0 3 1308 1682 1309
		f 3 -4984 5046 5047
		mu 0 3 1634 1825 1437
		f 3 -5048 -5041 -4278
		mu 0 3 1634 1437 1633
		f 3 5048 -3823 -5047
		mu 0 3 1825 1436 1437
		f 3 -5049 5049 5050
		mu 0 3 1436 1825 1830
		f 3 5051 -5051 5052
		mu 0 3 1453 1436 1830
		f 3 -5052 -3849 -3826
		mu 0 3 1436 1453 1438
		f 3 5053 -5050 -4985
		mu 0 3 1755 1830 1825
		f 3 -5054 -4650 5054
		mu 0 3 1830 1755 1697
		f 3 5055 -5055 -4461
		mu 0 3 1698 1830 1697
		f 3 -5056 5056 -5053
		mu 0 3 1830 1698 1453
		f 3 5057 -3861 -3850
		mu 0 3 1453 1459 1452
		f 3 -5058 -5057 5058
		mu 0 3 1459 1453 1698
		f 3 -5021 -4900 5059
		mu 0 3 1770 1575 1405
		f 3 -5060 -4950 -4940
		mu 0 3 1770 1405 1819
		f 3 5060 -5035 -4144
		mu 0 3 1570 1821 1402
		f 3 -5061 -4615 -5008
		mu 0 3 1821 1570 1582
		f 3 -4654 5061 -4609
		mu 0 3 1742 1349 1709
		f 3 -5062 -4282 -4704
		mu 0 3 1709 1349 1635
		f 3 -4372 -4110 5062
		mu 0 3 1446 1553 1558
		f 3 -5063 -4912 -3839
		mu 0 3 1446 1558 1447
		f 3 5063 -4713 -4339
		mu 0 3 1569 1711 1659
		f 3 -5064 -4619 -4676
		mu 0 3 1711 1569 1745
		f 3 5064 -3887 5065
		mu 0 3 1462 1467 1469
		f 3 5066 5067 -3883
		mu 0 3 1467 1463 1465
		f 3 -5067 -5065 -3877
		mu 0 3 1463 1467 1462
		f 3 5068 -4460 5069
		mu 0 3 1831 1698 1691
		f 3 -5069 5070 -5059
		mu 0 3 1698 1831 1459
		f 3 5071 5072 -5071
		mu 0 3 1831 1463 1459
		f 3 -5073 -3876 -3862
		mu 0 3 1459 1463 1458
		f 3 5073 -4443 5074
		mu 0 3 1832 1691 1649
		f 3 -5074 5075 -5070
		mu 0 3 1691 1832 1831
		f 3 5076 5077 -5076
		mu 0 3 1832 1465 1831
		f 3 -5078 -5068 -5072
		mu 0 3 1831 1465 1463
		f 3 5078 -4311 5079
		mu 0 3 1833 1649 1386
		f 3 -5079 5080 -5075
		mu 0 3 1649 1833 1832
		f 3 5081 5082 -5081
		mu 0 3 1833 1466 1832
		f 3 -5083 -3880 -5077
		mu 0 3 1832 1466 1465
		f 3 5083 -3722 5084
		mu 0 3 1834 1386 1384
		f 3 -5084 5085 -5080
		mu 0 3 1386 1834 1833
		f 3 5086 5087 -5086
		mu 0 3 1834 1835 1833
		f 3 -5088 5088 -5082
		mu 0 3 1833 1835 1466
		f 3 5089 -5089 5090
		mu 0 3 1759 1466 1835
		f 3 -5090 -4673 -3881
		mu 0 3 1466 1759 1464
		f 3 5091 5092 5093
		mu 0 3 1836 1834 1837
		f 3 -5092 5094 -5087
		mu 0 3 1834 1836 1835
		f 3 5095 -5095 5096
		mu 0 3 1838 1835 1836
		f 3 -5096 5097 -5091
		mu 0 3 1835 1838 1759
		f 3 5098 -5098 5099
		mu 0 3 1480 1759 1838
		f 3 -5099 -3913 -4674
		mu 0 3 1759 1480 1478
		f 3 5100 5101 -3948
		mu 0 3 1490 1836 1492
		f 3 -5101 5102 -5097
		mu 0 3 1836 1490 1838
		f 3 5103 -5103 -3944
		mu 0 3 1481 1838 1490
		f 3 -5104 -3921 -5100
		mu 0 3 1838 1481 1480
		f 3 5104 5105 -3952
		mu 0 3 1492 1837 1494
		f 3 -5105 -5102 -5094
		mu 0 3 1837 1492 1836
		f 3 5106 5107 5108
		mu 0 3 1384 1839 1837
		f 3 -5093 -5085 -5109
		mu 0 3 1837 1834 1384
		f 3 5109 5110 -3954
		mu 0 3 1494 1839 1496
		f 3 -5110 -5106 -5108
		mu 0 3 1839 1494 1837
		f 3 5111 5112 5113
		mu 0 3 1383 1840 1839
		f 3 -5107 -3719 -5114
		mu 0 3 1839 1384 1383
		f 3 5114 5115 -3958
		mu 0 3 1496 1840 1498
		f 3 -5115 -5111 -5113
		mu 0 3 1840 1496 1839
		f 3 5116 5117 5118
		mu 0 3 1380 1841 1840
		f 3 -5119 -5112 -4155
		mu 0 3 1380 1840 1383
		f 3 5119 -5118 5120
		mu 0 3 1500 1840 1841
		f 3 -5120 -3962 -5116
		mu 0 3 1840 1500 1498
		f 3 5121 5122 5123
		mu 0 3 1297 1842 1841
		f 3 -5124 -5117 -3715
		mu 0 3 1297 1841 1380
		f 3 5124 -5123 5125
		mu 0 3 1502 1841 1842
		f 3 -5125 -3966 -5121
		mu 0 3 1841 1502 1500
		f 3 5126 -3567 5127
		mu 0 3 1843 1297 1299
		f 3 -5127 5128 -5122
		mu 0 3 1297 1843 1842
		f 3 5129 -5129 5130
		mu 0 3 1504 1842 1843
		f 3 -5130 -3970 -5126
		mu 0 3 1842 1504 1502
		f 3 5131 -4388 5132
		mu 0 3 1844 1299 1409
		f 3 -5132 5133 -5128
		mu 0 3 1299 1844 1843
		f 3 5134 -5134 5135
		mu 0 3 1506 1843 1844
		f 3 -5135 -3974 -5131
		mu 0 3 1843 1506 1504
		f 3 5136 -3768 5137
		mu 0 3 1845 1409 1411
		f 3 -5137 5138 -5133
		mu 0 3 1409 1845 1844
		f 3 5139 -5139 5140
		mu 0 3 1508 1844 1845
		f 3 -5140 -3978 -5136
		mu 0 3 1844 1508 1506
		f 3 5141 -4977 5142
		mu 0 3 1846 1411 1823
		f 3 -5142 5143 -5138
		mu 0 3 1411 1846 1845
		f 3 5144 -5144 5145
		mu 0 3 1510 1845 1846
		f 3 -5145 -3982 -5141
		mu 0 3 1845 1510 1508
		f 3 5146 -4974 5147
		mu 0 3 1847 1823 1760
		f 3 -5147 5148 -5143
		mu 0 3 1823 1847 1846
		f 3 5149 -5149 5150
		mu 0 3 1512 1846 1847
		f 3 -5150 -3986 -5146
		mu 0 3 1846 1512 1510
		f 3 5151 -4681 5152
		mu 0 3 1848 1760 1752
		f 3 -5152 5153 -5148
		mu 0 3 1760 1848 1847
		f 3 5154 -5154 5155
		mu 0 3 1514 1847 1848
		f 3 -5155 -3990 -5151
		mu 0 3 1847 1514 1512
		f 3 5156 -4645 5157
		mu 0 3 1849 1752 1702
		f 3 -5157 5158 -5153
		mu 0 3 1752 1849 1848
		f 3 5159 -5159 5160
		mu 0 3 1516 1848 1849
		f 3 -5160 -3994 -5156
		mu 0 3 1848 1516 1514
		f 3 5161 -4472 5162
		mu 0 3 1850 1702 1694
		f 3 -5162 5163 -5158
		mu 0 3 1702 1850 1849
		f 3 5164 -5164 5165
		mu 0 3 1518 1849 1850
		f 3 -5165 -3998 -5161
		mu 0 3 1849 1518 1516
		f 3 5166 -4454 5167
		mu 0 3 1851 1694 1696
		f 3 -5167 5168 -5163
		mu 0 3 1694 1851 1850
		f 3 5169 -5169 5170
		mu 0 3 1520 1850 1851
		f 3 -5170 -4002 -5166
		mu 0 3 1850 1520 1518
		f 3 5171 5172 5173
		mu 0 3 1852 1696 1853
		f 3 -5172 5174 -5168
		mu 0 3 1696 1852 1851
		f 3 5175 -5175 5176
		mu 0 3 1522 1851 1852
		f 3 -5176 -4006 -5171
		mu 0 3 1851 1522 1520
		f 3 5177 5178 -4042
		mu 0 3 1535 1853 1533
		f 3 -5178 5179 -5174
		mu 0 3 1853 1535 1852
		f 3 5180 -5180 -4046
		mu 0 3 1524 1852 1535
		f 3 -5181 -4010 -5177
		mu 0 3 1852 1524 1522
		f 3 5181 -4453 5182
		mu 0 3 1829 1696 1693
		f 3 -5182 5183 -5173
		mu 0 3 1696 1829 1853
		f 3 5184 -5011 -4050
		mu 0 3 1533 1829 1536
		f 3 -5185 -5179 -5184
		mu 0 3 1829 1533 1853
		f 3 5185 -4456 -5010
		mu 0 3 1828 1693 1645
		f 3 -5186 -5013 -5183
		mu 0 3 1693 1828 1829;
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
createNode skinCluster -n "Skirt_skinCluster";
	rename -uid "D842EA10-4246-3638-E575-5FA42D7A76DE";
	setAttr -s 1807 ".wl";
	setAttr ".wl[0:305].w"
		1 3 1
		3 1 0.9933775843781073 2 0.0054322118926124017 3 0.0011902037292802453
		1 3 1
		2 2 0.99604791310052587 3 0.0039520868994741823
		1 2 1
		2 1 0.99763485155094411 3 0.002365148449055849
		1 2 1
		1 3 1
		2 1 0.0031891356105658631 3 0.99681086438943411
		2 1 0.0034790570143176233 3 0.99652094298568239
		2 1 0.0067902650796243681 3 0.99320973492037568
		2 1 0.0012054627073855247 3 0.99879453729261447
		1 3 1
		1 2 1
		1 2 1
		1 2 1
		2 1 0.9968566414534189 2 0.0031433585465811022
		2 1 0.99890135044211126 2 0.0010986495578887946
		2 1 0.99281300038856457 2 0.0071869996114354547
		3 1 0.9429007396511444 2 0.052079041793956948 3 0.0050202185548986989
		3 1 0.95494010598938261 2 0.037277792638556184 3 0.007782101372061194
		3 1 0.95841916468333521 2 0.032242313718025772 3 0.0093385215986389637
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		2 2 0.99223315761994257 3 0.0077668423800574815
		2 2 0.98280308251000925 3 0.017196917489990728
		2 2 0.99185168188893225 3 0.0081483181110677226
		1 2 1
		1 2 1
		2 2 0.99847409784621333 3 0.0015259021537866874
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		2 1 0.99606317235340214 3 0.0039368276465978347
		1 1 1
		1 1 1
		2 1 0.9843747615814209 3 0.015625238418579102
		2 1 0.9687647819519043 3 0.031235218048095703
		2 1 0.98986800921761264 3 0.010131990782387331
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		2 2 0.99827573057144003 3 0.0017242694285599409
		2 2 0.99757381546419577 3 0.0024261845358041815
		2 2 0.99757381546419577 3 0.0024261845358041815
		1 2 1
		2 2 0.98756389706324155 3 0.012436102936758441
		2 2 0.98153658366544028 3 0.018463416334559668
		2 2 0.9800717179845736 3 0.019928282015426371
		2 2 0.98014801192945977 3 0.019851988070540196
		2 2 0.99745174329104025 3 0.0025482567089597803
		2 2 0.92669565866434067 3 0.073304341335659343
		2 2 0.9194171038139709 3 0.080582896186029082
		2 2 0.9186083742872504 3 0.081391625712749549
		2 2 0.80851453542709351 3 0.19148546457290649
		2 2 0.80985732093240803 3 0.19014267906759202
		2 2 0.67646294832229614 3 0.32353705167770386
		2 2 0.68291753530502319 3 0.31708246469497681
		2 2 0.54853131021652546 3 0.45146868978347449
		2 2 0.55732051857350706 3 0.44267948142649288
		2 2 0.42160677909851074 3 0.57839322090148926
		2 2 0.43341726064682007 3 0.56658273935317993
		2 2 0.29111162695621334 3 0.70888837304378671
		2 2 0.30107575654983521 3 0.69892424345016479
		2 2 0.15838864917721299 3 0.84161135082278704
		2 2 0.16527046016945748 3 0.83472953983054254
		2 2 0.057679102684246045 3 0.94232089731575397
		2 2 0.062424659729003906 3 0.93757534027099609
		2 2 0.012024109195805578 3 0.98797589080419446
		2 2 0.013839933463705769 3 0.98616006653629418
		2 2 0.0013122758565340834 3 0.99868772414346596
		2 2 0.0016021972596108186 3 0.99839780274038914
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		2 1 0.0011291676006376739 3 0.99887083239936236
		1 3 1
		1 3 1
		2 1 0.0011291676006376739 3 0.99887083239936236
		1 3 1
		2 1 0.0015259021537866874 3 0.99847409784621333
		1 3 1
		2 1 0.0022125582316876303 3 0.99778744176831236
		2 1 0.0029144732256980517 3 0.99708552677430196
		2 1 0.004165713192200559 3 0.9958342868077994
		2 1 0.0055390250407590753 3 0.99446097495924091
		2 1 0.0071869996114354547 3 0.99281300038856457
		2 1 0.0099488825430326111 3 0.99005111745696739
		2 1 0.013763638597828483 3 0.98623636140217152
		2 1 0.022186618711550136 3 0.97781338128844986
		2 1 0.010925459807767511 3 0.98907454019223251
		2 1 0.031219959259033203 3 0.9687800407409668
		2 1 0.016601815572353965 3 0.98339818442764604
		2 1 0.040070190428641579 3 0.95992980957135843
		3 1 0.054474708859732657 2 0.0027466239995996952 3 0.9427786671406676
		3 1 0.071274892956062819 2 0.0015869383094018724 3 0.92713816873453536
		3 1 0.094071870955365081 2 0.0045166704046539332 3 0.90141145863998096
		3 1 0.12713816646524043 2 0.002548256633015813 3 0.87031357690174382
		3 1 0.15875486534248293 2 0.0069123369347646024 3 0.83433279772275248
		3 1 0.21953154701658975 2 0.0041199358363274959 3 0.77634851714708275
		3 1 0.24534980472890111 2 0.01004043667498122 3 0.74460975859611767
		3 1 0.35086595080822741 2 0.0056305791619499154 3 0.64350347002982267
		3 1 0.35651178687203805 2 0.012420843777696484 3 0.63106736935026553
		3 1 0.52220951951536398 2 0.0065613793437780234 3 0.47122910114085798
		3 1 0.51207751607981533 2 0.012939650709997684 3 0.47498283321018703
		3 1 0.70640116666852992 2 0.0060883499455140905 3 0.28751048338595597
		3 1 0.70377660387567187 2 0.0111390865410229 3 0.28508430958330516
		3 1 0.83706415518110022 2 0.0042267493385643399 3 0.1587090954803354
		3 1 0.84180972451538671 2 0.0077973601878476087 3 0.15039291529676571
		3 1 0.91906614331220515 2 0.0020599679829129427 3 0.07887388870488192
		3 1 0.92364385281456052 2 0.0040588999350904932 3 0.07229724725034907
		3 1 0.80727855866425524 2 0.0012054627073855247 3 0.1915159786283592
		2 1 0.90145723668549604 3 0.098542763314503984
		2 1 0.75735104084014893 3 0.24264895915985107
		2 1 0.87660028509647292 3 0.12339971490352708
		2 1 0.95898374792885033 3 0.041016252071149707
		2 1 0.84409856796264648 3 0.15590143203735352
		2 1 0.94689860076230614 3 0.05310139923769383
		2 1 0.99325551221330788 3 0.0067444877866921354
		2 1 0.99481193265779821 3 0.0051880673422017931
		1 1 1
		1 1 1
		2 1 0.99147020662422991 3 0.0085297933757700773
		1 1 1
		2 1 0.98960860611068957 3 0.010391393889310459
		1 1 1
		2 1 0.98818951661104426 3 0.011810483388955736
		1 1 1
		2 1 0.9886320288589151 3 0.011367971141084867
		1 1 1
		2 1 0.98902876290338593 3 0.010971237096614061
		1 1 1
		2 1 0.98852521549360906 3 0.011474784506390931
		1 1 1
		2 1 0.98779278257643588 3 0.012207217423564065
		1 1 1
		2 1 0.9885404742827284 3 0.011459525717271588
		1 1 1
		2 1 0.99134813446656445 3 0.0086518655334356081
		1 1 1
		2 1 0.99426260792847887 3 0.005737392071521131
		1 1 1
		2 1 0.99616998550036218 3 0.0038300144996377809
		1 1 1
		2 1 0.99737544818304891 3 0.0026245518169510998
		1 1 1
		2 1 0.99819943546607781 3 0.0018005645339222124
		1 1 1
		2 1 0.99870298316475159 3 0.0012970168352484631
		1 1 1
		2 1 0.99894712750628778 3 0.0010528724937121845
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		2 1 0.99885557337799857 2 0.0011444266220014549
		1 1 1
		2 1 0.99775692372478186 2 0.0022430762752181184
		1 1 1
		2 1 0.99620050354241474 2 0.0037994964575852443
		1 1 1
		2 1 0.99450675225148388 2 0.0054932477485160891
		1 1 1
		2 1 0.99256885606368361 2 0.0074311439363163555
		1 1 1
		2 1 0.98960860611068957 2 0.010391393889310459
		2 1 0.99891660946349625 2 0.0010833905365036968
		2 1 0.9842526894356074 2 0.015747310564392599
		2 1 0.99816891742398262 2 0.0018310825760173824
		2 1 0.97595178172037211 2 0.024048218279627914
		2 1 0.99717708090310286 2 0.0028229190968971831
		2 1 0.9686427116394043 2 0.031357288360595703
		2 1 0.99652094298568239 2 0.0034790570143176233
		2 1 0.96437018391214169 2 0.035629816087858257
		2 1 0.99606317235340214 2 0.0039368276465978347
		2 1 0.96334783069757002 2 0.036652169302429947
		2 1 0.99597161822771352 2 0.0040283817722864788
		2 1 0.96359197490677284 2 0.036408025093227159
		2 1 0.99548332956169427 2 0.0045166704383057497
		2 1 0.95931944729672325 2 0.040680552703276765
		2 1 0.99366750553997241 2 0.0063324944600275414
		2 1 0.95489432917632278 2 0.045105670823677238
		2 1 0.99235522978090507 2 0.0076447702190949821
		2 1 0.95027084574506948 2 0.049729154254930533
		2 1 0.99121080352051849 2 0.0087891964794815109
		2 1 0.94758525999971921 2 0.052414740000280811
		2 1 0.99047837058697419 2 0.0095216294130258047
		2 1 0.94813458698787412 2 0.051865413012125897
		2 1 0.99038681601024747 2 0.0096131839897525308
		2 1 0.95230029949210249 2 0.047699700507897506
		2 1 0.99104295407439014 2 0.0089570459256098859
		2 1 0.95930418850805865 2 0.040695811491941361
		2 1 0.99240100707244461 2 0.0075989929275554376
		2 1 0.96691843965892676 2 0.033081560341073263
		2 1 0.99415579455626624 2 0.0058442054437337684
		2 1 0.97325093460502976 2 0.026749065394970267
		2 1 0.99568169659956185 2 0.0043183034004381634
		2 1 0.97833218741538119 2 0.021667812584618806
		2 1 0.99682612341075527 2 0.003173876589244715
		2 1 0.98301670921373407 2 0.016983290786265957
		2 1 0.99771114665953942 2 0.002288853340460559
		2 1 0.98719768061343738 2 0.012802319386562566
		2 1 0.99830624861363471 2 0.0016937513863652936
		3 1 0.92774853412042879 2 0.069871058532965546 3 0.0023804073466056701
		2 1 0.91154344927244146 2 0.088456550727558522
		2 1 0.77119096431705247 2 0.2288090356829475
		3 1 0.81188677966423384 2 0.18455786826860332 3 0.0035553520671628802
		2 1 0.89773403929372098 2 0.10226596070627897
		2 1 0.74982833862304688 2 0.25017166137695312
		2 1 0.57547874973651025 2 0.4245212502634898
		2 1 0.59839779138565063 2 0.40160220861434937
		2 1 0.8887617323171576 2 0.11123826768284238
		2 1 0.74203097820281982 2 0.25796902179718018
		2 1 0.56032653332729732 2 0.43967346667270263
		2 1 0.37264056883333418 2 0.62735943116666582
		2 1 0.39003586769104004 2 0.60996413230895996
		2 1 0.72594797611236572 2 0.27405202388763428
		2 1 0.53778897113236868 2 0.46221102886763127
		2 1 0.35237658023834229 2 0.64762341976165771
		2 1 0.18504614852300064 2 0.81495385147699939
		2 1 0.20517281309285204 2 0.79482718690714793
		2 1 0.5086137056350708 2 0.4913862943649292
		2 1 0.32080566883087158 2 0.67919433116912842
		2 1 0.15989929437637329 2 0.84010070562362671
		1 1 0.063172347372976334;
	setAttr ".wl[305:609].w"
		1 2 0.93682765262702361
		2 1 0.081986725330352783 2 0.91801327466964722
		2 1 0.28848707675933838 2 0.71151292324066162
		2 1 0.13669031858444214 2 0.86330968141555786
		2 1 0.046723123813879205 2 0.95327687618612078
		2 1 0.020935378500773493 2 0.97906462149922646
		2 1 0.031815059246010635 2 0.96818494075398931
		2 1 0.12277408414839019 2 0.87722591585160981
		2 1 0.038254369477790255 2 0.96174563052220974
		2 1 0.012832836964175975 2 0.98716716303582397
		2 1 0.0063935305430099388 2 0.99360646945699005
		2 1 0.011703670024871826 2 0.98829632997512817
		2 1 0.035660333665755883 2 0.96433966633424406
		2 1 0.0079652098716277361 2 0.99203479012837226
		2 1 0.0025787747521776247 2 0.9974212252478224
		2 1 0.0013733119416055096 2 0.9986266880583945
		2 1 0.0037232013523295559 2 0.99627679864767049
		2 1 0.006378271290929406 2 0.99362172870907062
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		2 2 0.99880979631394984 3 0.0011902036860501656
		2 2 0.99835202567698 3 0.001647974323020031
		2 2 0.9967193102616565 3 0.003280689738343535
		2 2 0.99233997099180704 3 0.0076600290081930093
		2 2 0.98884565466978669 3 0.011154345330213297
		2 2 0.98110933025469382 3 0.018890669745306201
		2 2 0.95927367093072946 3 0.040726329069270553
		2 2 0.9442893125967784 3 0.055710687403221618
		2 2 0.93150225077576188 3 0.068497749224238069
		2 2 0.87541008647836804 3 0.1245899135216319
		2 2 0.8470740788120914 3 0.15292592118790863
		2 2 0.82130159171375028 3 0.17869840828624975
		2 2 0.74984359741210938 3 0.25015640258789062
		2 2 0.7146562933921814 3 0.2853437066078186
		2 2 0.68957046599476146 3 0.31042953400523859
		2 2 0.57560082005264823 3 0.42439917994735182
		2 2 0.55660332908044241 3 0.44339667091955753
		2 2 0.43611810911053744 3 0.56388189088946261
		2 2 0.42459754421107604 3 0.57540245578892402
		2 2 0.28746471665694467 3 0.71253528334305538
		2 2 0.29117266211428233 3 0.70882733788571772
		2 2 0.13582055473060242 3 0.86417944526939761
		2 2 0.15303273270975451 3 0.84696726729024552
		2 2 0.04312199710636587 3 0.95687800289363412
		2 2 0.052124819484543367 3 0.94787518051545661
		2 2 0.0096589603556610538 3 0.99034103964433895
		2 2 0.01040665360031624 3 0.98959334639968377
		2 2 0.0012664987926559058 3 0.99873350120734405
		2 2 0.0012054627073855247 3 0.99879453729261447
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		2 1 0.00102235445089225 3 0.99897764554910773
		1 3 1
		2 1 0.0014953841114072961 3 0.99850461588859274
		1 3 1
		2 1 0.0022430762752181184 3 0.99775692372478186
		2 1 0.0011596856433581308 3 0.99884031435664189
		2 1 0.0043335621894011874 3 0.99566643781059883
		2 1 0.0021362631227370638 3 0.99786373687726293
		2 1 0.0087434191897965141 3 0.99125658081020351
		2 1 0.0045014116493853583 3 0.99549858835061467
		2 1 0.002197299209911728 3 0.99780270079008826
		2 1 0.007904173791587029 3 0.99209582620841297
		2 1 0.014450294221337503 3 0.98554970577866252
		2 1 0.017212176278683745 3 0.98278782372131623
		2 1 0.027176318740800617 3 0.97282368125919938
		2 1 0.031677730145471317 3 0.96832226985452863
		2 1 0.046524759555327741 3 0.95347524044467225
		2 1 0.025101091058151285 3 0.97489890894184872
		2 1 0.061173421538871182 3 0.93882657846112882
		2 1 0.08670176436451428 3 0.91329823563548573
		2 1 0.12532234191894531 3 0.87467765808105469
		2 1 0.16672007987976192 3 0.8332799201202381
		2 1 0.26221102476119995 3 0.73778897523880005
		3 1 0.31187915148466738 2 0.0013733119416055096 3 0.68674753657372711
		2 1 0.4557412104529503 3 0.54425878954704965
		3 1 0.50307469213065004 2 0.0017547874707261662 3 0.4951705203986238
		2 1 0.62607767063610764 3 0.37392232936389236
		3 1 0.68197147244057232 2 0.0017242694285599409 3 0.31630425813086771
		2 1 0.39295033791513256 3 0.60704966208486744
		2 1 0.55130845308303833 3 0.44869154691696167
		2 1 0.69617760181427002 3 0.30382239818572998
		2 1 0.4768749475479126 3 0.5231250524520874
		2 1 0.63895628932248683 3 0.36104371067751317
		2 1 0.81190203410533024 3 0.18809796589466982
		2 1 0.59433889389038086 3 0.40566110610961914
		2 1 0.78335241128944122 3 0.21664758871055875
		2 1 0.92288090173722659 3 0.077119098262773425
		2 1 0.9342336128222466 3 0.065766387177753349
		2 1 0.76406500446602688 3 0.23593499553397312
		2 1 0.91541924138559194 3 0.084580758614408044
		2 1 0.76495002560391989 3 0.23504997439608016
		2 1 0.91667048074296531 3 0.083329519257034676
		2 1 0.77236591618707906 3 0.227634083812921
		2 1 0.91911192117798213 3 0.080888078822017886
		2 1 0.77036697820375832 3 0.22963302179624173
		2 1 0.91534294743857414 3 0.084657052561425847
		2 1 0.76783398485678478 3 0.23216601514321519
		2 1 0.90960555590983061 3 0.090394444090169335
		2 1 0.78661782721605644 3 0.21338217278394361
		2 1 0.91630426981365076 3 0.083695730186349224
		2 1 0.81376363059526136 3 0.18623636940473867
		2 1 0.9353933017073065 3 0.064606698292693443
		2 1 0.83166247606277466 3 0.16833752393722534
		2 1 0.95216296684499135 3 0.04783703315500866
		2 1 0.84846265388224507 3 0.15153734611775496
		2 1 0.96377508396245415 3 0.036224916037545858
		2 1 0.86938277276209674 3 0.13061722723790326
		2 1 0.97256427822156943 3 0.027435721778430563
		2 1 0.89155413048795062 3 0.1084458695120494
		2 1 0.97979705430794073 3 0.020202945692059261
		2 1 0.91076523744139992 3 0.089234762558600023
		2 1 0.98490882745401886 3 0.015091172545981177
		2 1 0.9269703168715584 3 0.073029683128441616
		2 1 0.9878843362301678 3 0.012115663769832211
		2 1 0.94218356470223774 3 0.057816435297762252
		2 1 0.98986800921761264 3 0.010131990782387331
		2 1 0.95521477354130369 3 0.044785226458696328
		2 1 0.99137865296758476 3 0.0086213470324152039
		2 1 0.96707103114762449 3 0.032928968852375513
		2 1 0.99314869883824586 3 0.0068513011617541012
		3 1 0.97624170371043717 2 0.0017395284885280968 3 0.022018767801034771
		2 1 0.99522392597911236 3 0.004776074020887657
		3 1 0.98159761950835156 2 0.0035553521631870913 3 0.014847028328461369
		2 1 0.99653620200686854 3 0.0034637979931314805
		3 1 0.98309300361527174 2 0.0061188678894604932 3 0.010788128495267814
		3 1 0.99548332956169427 2 0.0016937514143646564 3 0.002822919023941094
		3 1 0.98301670875598124 2 0.0096284428456426003 3 0.007354848398376173
		3 1 0.99513237208748717 2 0.0027924009654854282 3 0.0020752269470274221
		3 1 0.9805905241157683 2 0.015014877570820744 3 0.0043945983134109495
		3 1 0.99433890279770998 2 0.0044098574408461657 3 0.0012512397614438523
		3 1 0.97169451548213348 2 0.026047149309229814 3 0.0022583352086366824
		2 1 0.99205004984131073 2 0.0079499501586892639
		2 1 0.9542992292772835 2 0.045700770722716499
		2 1 0.9852140078255871 2 0.014785992174412952
		2 1 0.92829785656263253 2 0.071702143437367458
		2 1 0.97570763746285161 2 0.024292362537148338
		2 1 0.89669642160247498 2 0.10330357839752501
		2 1 0.96466010449580808 2 0.035339895504191907
		2 1 0.85413901725204266 2 0.14586098274795736
		2 1 0.95101853704873385 2 0.048981462951266173
		2 1 0.79752804037225311 2 0.20247195962774694
		2 1 0.93255512516863459 2 0.067444874831365423
		2 1 0.7461356520652771 2 0.2538643479347229
		2 1 0.90951400317613773 2 0.090485996823862214
		2 1 0.71291677019248101 2 0.28708322980751905
		2 1 0.88412298748172047 2 0.11587701251827953
		2 1 0.69080644845962524 2 0.30919355154037476
		2 1 0.86253147032064992 2 0.13746852967935011
		2 1 0.67510491609573364 2 0.32489508390426636
		2 1 0.84943922905442804 2 0.15056077094557199
		2 1 0.67101550102233887 2 0.32898449897766113
		2 1 0.84676890303538888 2 0.15323109696461115
		2 1 0.6783398187655264 2 0.32166018123447354
		2 1 0.85163652896881104 2 0.14836347103118896
		2 1 0.67981994152069092 2 0.32018005847930908
		2 1 0.84954604058104877 2 0.15045395941895126
		2 1 0.67241930961608887 2 0.32758069038391113
		2 1 0.84246586497923936 2 0.15753413502076066
		2 1 0.66015106439590454 2 0.33984893560409546
		2 1 0.83378347259114605 2 0.16621652740885398
		2 1 0.65261310338973999 2 0.34738689661026001
		2 1 0.82929731651093541 2 0.17070268348906462
		2 1 0.65697717666625977 2 0.34302282333374023
		2 1 0.8327000861272229 2 0.16729991387277712
		2 1 0.67478446141527704 2 0.32521553858472291
		2 1 0.84414434432983398 2 0.15585565567016602
		2 1 0.70055695475807656 2 0.2994430452419235
		2 1 0.86109712305954467 2 0.13890287694045533
		2 1 0.87754635041476003 2 0.12245364958523997
		2 1 0.47833980684459787 2 0.52166019315540213
		2 1 0.45700770616531372 2 0.54299229383468628
		2 1 0.26808575594680772 2 0.73191424405319228
		2 1 0.45505453780130928 2 0.54494546219869067
		2 1 0.26739909448030308 2 0.73260090551969692
		2 1 0.12178224979503266 2 0.87821775020496728
		2 1 0.27960632084626913 2 0.72039367915373087
		2 1 0.12921339273452759 2 0.87078660726547241
		2 1 0.036957348664472103 2 0.96304265133552791
		2 1 0.13510337874601419 2 0.86489662125398581
		2 1 0.038406957370120558 2 0.96159304262987944
		2 1 0.0060578320851998541 2 0.99394216791480017
		2 1 0.037293051410657765 2 0.96270694858934225
		2 1 0.0053406575457142181 2 0.99465934245428578
		1 2 1
		2 1 0.0049134049740888345 2 0.99508659502591112
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		2 1 0.0015716792173024827 2 0.9984283207826975
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		2 2 0.9989623865276942 3 0.00103761347230577
		2 2 0.99233997099180704 3 0.0076600290081930093
		2 2 0.99166857365051553 3 0.0083314263494845137
		2 2 0.99085984584044984 3 0.0091401541595501901;
	setAttr ".wl[610:882].w"
		2 2 0.96316472164484468 3 0.036835278355155335
		2 2 0.96084535121917725 3 0.039154648780822754
		2 2 0.95516899361702823 3 0.044831006382971814
		2 2 0.89193560686563567 3 0.10806439313436433
		2 2 0.87870603799819946 3 0.12129396200180054
		2 2 0.82230869465146383 3 0.17769130534853622
		2 2 0.72332340478897095 3 0.27667659521102905
		2 2 0.65676355361938477 3 0.34323644638061523
		2 2 0.60135805606842041 3 0.39864194393157959
		2 2 0.45090408769535756 3 0.54909591230464239
		2 2 0.44965285062789917 3 0.55034714937210083
		2 2 0.25223163521980152 3 0.74776836478019848
		2 2 0.2857099175453186 3 0.7142900824546814
		2 2 0.11247424948922172 3 0.88752575051077831
		2 2 0.13148699896763263 3 0.86851300103236739
		2 2 0.041809719834657755 3 0.95819028016534225
		2 2 0.043259326207416779 3 0.95674067379258321
		2 2 0.010818646440542952 3 0.98918135355945702
		2 2 0.010299840231329505 3 0.98970015976867054
		2 2 0.0015564201961376564 3 0.99844357980386234
		2 2 0.0014038299840985894 3 0.9985961700159014
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		2 1 0.0065613795393223697 3 0.99343862046067766
		2 1 0.0069123372437701466 3 0.99308766275622984
		2 1 0.0075074388063859137 3 0.99249256119361406
		2 1 0.0014801250902069421 3 0.9985198749097931
		2 1 0.0069123372437701466 3 0.99308766275622984
		2 1 0.0019836729043030145 3 0.99801632709569699
		2 1 0.0066529336631351516 3 0.99334706633686487
		2 1 0.0025482567089597803 3 0.99745174329104025
		2 1 0.0092927438923848301 3 0.99070725610761512
		2 1 0.004150453939473428 3 0.99584954606052656
		2 1 0.018066682325303906 3 0.98193331767469605
		2 1 0.0085755706657819272 3 0.99142442933421804
		2 1 0.03445487135412028 3 0.96554512864587971
		2 1 0.017227435067376763 3 0.98277256493262322
		2 1 0.052872513868315506 3 0.94712748613168452
		2 1 0.072785535591517445 3 0.92721446440848254
		2 1 0.10817121130483168 3 0.89182878869516835
		2 1 0.16137940941185638 3 0.83862059058814364
		2 1 0.2226596474647522 3 0.7773403525352478
		2 1 0.31644159555435181 3 0.68355840444564819
		2 1 0.11766231717420877 3 0.88233768282579117
		2 1 0.25787746906280518 3 0.74212253093719482
		2 1 0.42197299003601074 3 0.57802700996398926
		2 1 0.22775615412360201 3 0.77224384587639805
		2 1 0.39291982033609807 3 0.60708017966390193
		2 1 0.57117569446563721 3 0.42882430553436279
		2 1 0.39044785499572754 3 0.60955214500427246
		2 1 0.57413595914840698 3 0.42586404085159302
		2 1 0.40318912267684937 3 0.59681087732315063
		2 1 0.5870450910045234 3 0.41295490899547665
		2 1 0.40885023501069057 3 0.59114976498930949
		2 1 0.58928817510604858 3 0.41071182489395142
		2 1 0.41081863641738892 3 0.58918136358261108
		2 1 0.59264515064224155 3 0.40735484935775851
		2 1 0.43566034542502002 3 0.56433965457498003
		2 1 0.61838712151012187 3 0.38161287848987813
		2 1 0.460959792137146 3 0.539040207862854
		2 1 0.64518195390701294 3 0.35481804609298706
		2 1 0.47893492814704564 3 0.52106507185295436
		2 1 0.66247044019489165 3 0.33752955980510829
		2 1 0.50023651123046875 3 0.49976348876953125
		2 1 0.68332952260971069 3 0.31667047739028931
		2 1 0.52448310030946432 3 0.47551689969053568
		2 1 0.70943770678527041 3 0.29056229321472965
		2 1 0.54364842176437378 3 0.45635157823562622
		2 1 0.73499655723571777 3 0.26500344276428223
		2 1 0.57048904895782471 3 0.42951095104217529
		2 1 0.7615014910697937 3 0.2384985089302063
		2 1 0.62543678283691406 3 0.37456321716308594
		2 1 0.79731440544128418 3 0.20268559455871582
		2 1 0.70658427476882935 3 0.29341572523117065
		2 1 0.84272526438943651 3 0.15727473561056352
		2 1 0.78072785167801606 3 0.219272148321984
		2 1 0.88297855854034424 3 0.11702144145965576
		3 1 0.83945983179215444 2 0.0032959487105014805 3 0.15724421949734416
		3 1 0.91477836264616263 2 0.0016632334061024952 3 0.08355840394773488
		3 1 0.88404669188803742 2 0.0079194327576342233 3 0.10803387535432843
		3 1 0.93995574952204164 2 0.0041809719033224398 3 0.055863278574635904
		3 1 0.91102464109968428 2 0.014847028248953975 3 0.074128330651361776
		3 1 0.95443655927029225 2 0.0082093544047292712 3 0.037354086324978449
		3 1 0.92597848521910042 2 0.023620966909903909 3 0.050400547870995654
		3 1 0.96087586790241686 2 0.013382161954993232 3 0.025741970142589912
		3 1 0.93142595335834355 2 0.036575877130147594 3 0.031998169511508891
		3 1 0.96275272675099022 2 0.020538643576353145 3 0.016708629672656666
		3 1 0.92396429579804762 2 0.057358661926575134 3 0.018677042275377299
		3 1 0.95838864710455651 2 0.031769283796375176 3 0.009842069099068259
		3 1 0.89695582518558281 2 0.093598840267240357 3 0.0094453345471769267
		3 1 0.94139009538779017 2 0.053620204229615248 3 0.0049897003825945772
		3 1 0.84339666484398301 2 0.15278857967740192 3 0.0038147554786150655
		3 1 0.90663004512564305 2 0.091355763971330925 3 0.0020141909030259924
		3 1 0.76287479132169145 2 0.23596552300038914 3 0.0011596856779194566
		2 1 0.85723658970703454 2 0.14276341029296549
		2 1 0.66054779291152954 2 0.33945220708847046
		2 1 0.7926604151725769 2 0.2073395848274231
		2 1 0.54143588121426456 2 0.45856411878573539
		2 1 0.70984969407767973 2 0.29015030592232033
		2 1 0.42494851350784302 2 0.57505148649215698
		2 1 0.61379414796829224 2 0.38620585203170776
		2 1 0.35063707828521729 2 0.64936292171478271
		2 1 0.54180209214085062 2 0.45819790785914932
		2 1 0.31854734774074994 2 0.68145265225925
		2 1 0.51046006350338269 2 0.48953993649661731
		2 1 0.29929045734675103 2 0.70070954265324903
		2 1 0.4916456937789917 2 0.5083543062210083
		2 1 0.2846875786781311 2 0.7153124213218689
		2 1 0.47515068874212174 2 0.52484931125787826
		2 1 0.28017089605840728 2 0.71982910394159272
		2 1 0.46959638595581055 2 0.53040361404418945
		2 1 0.2849164605140686 2 0.7150835394859314
		2 1 0.4773479700088501 2 0.5226520299911499
		2 1 0.2910658505876616 2 0.70893414941233845
		2 1 0.48332951913265942 2 0.51667048086734058
		2 1 0.29111162695621334 2 0.70888837304378671
		2 1 0.47939269183256306 2 0.52060730816743694
		2 1 0.46582742137231165 2 0.5341725786276883
		2 1 0.13382161954311103 2 0.866178380456889
		2 1 0.13037308662017921 2 0.86962691337982079
		2 1 0.035934995458256506 2 0.96406500454174349
		2 1 0.12941176996511564 2 0.87058823003488439
		2 1 0.036316472360557461 2 0.96368352763944254
		2 1 0.0052948807163329271 2 0.99470511928366712
		2 1 0.038132295580689542 2 0.96186770441931047
		2 1 0.0063172352079043752 2 0.99368276479209561
		2 1 0.0012054627073855247 2 0.99879453729261447
		2 1 0.0076905470484691617 2 0.99230945295153083
		2 1 0.0019684138824205295 2 0.99803158611757947
		2 1 0.0010070954294716244 2 0.99899290457052836
		2 1 0.0030060273542431215 2 0.99699397264575684
		2 1 0.0017242694285599409 2 0.99827573057144003
		1 2 1
		2 1 0.0027161059463062008 2 0.99728389405369378
		2 1 0.0016021972596108186 2 0.99839780274038914
		1 2 1
		2 1 0.0030365453970346338 2 0.99696345460296532
		2 1 0.0018005645339222124 2 0.99819943546607781
		2 1 0.0010833905365036968 2 0.99891660946349625
		2 1 0.0043640802309563367 2 0.99563591976904364
		2 1 0.0028534371398592283 2 0.99714656286014081
		2 1 0.011383230850953753 2 0.98861676914904628
		2 1 0.007248035692826213 2 0.99275196430717383
		2 1 0.0030975814825323919 2 0.99690241851746764
		3 1 0.016952773082458236 2 0.97866788752373624 3 0.0043793393938055432
		3 1 0.003723201426880839 2 0.98979171388772968 3 0.0064850846853894877
		2 2 0.99314869883824586 3 0.0068513011617541012
		3 1 0.0063630122170841331 2 0.95564202273895071 3 0.037994965043965129
		2 2 0.96499580504371152 3 0.035004194956288467
		2 2 0.96356145732921628 3 0.036438542670783725
		2 2 0.88000304818157926 3 0.11999695181842077
		2 2 0.88053711236723764 3 0.11946288763276236
		2 2 0.89352254728194258 3 0.10647745271805745
		2 2 0.72487983927488808 3 0.27512016072511192
		2 2 0.75468070439518553 3 0.24531929560481452
		2 2 0.75387197732925415 3 0.24612802267074585
		2 2 0.55396354198455811 3 0.44603645801544189
		2 2 0.51506829261779785 3 0.48493170738220215
		2 2 0.49932098388671875 3 0.50067901611328125
		2 2 0.29416342693080227 3 0.70583657306919778
		2 2 0.2556954248042278 3 0.7443045751957722
		2 2 0.13282978534698486 3 0.86717021465301514
		2 2 0.1104600562086693 3 0.88953994379133072
		2 2 0.049073015688028597 3 0.95092698431197142
		2 2 0.040924696894744129 3 0.95907530310525591
		2 2 0.012527656589765535 3 0.98747234341023449
		2 2 0.01091020101852027 3 0.98908979898147975
		2 2 0.0018768596391068456 3 0.99812314036089311
		2 2 0.0016937513863652936 3 0.99830624861363471
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		2 1 0.0014953841114072961 3 0.99850461588859274
		1 3 1
		2 1 0.0022278172534564273 3 0.99777218274654356
		2 1 0.0011749446647077008 3 0.99882505533529231
		1 3 1
		2 1 0.002609292795367047 3 0.99739070720463296
		2 1 0.0015411611749657247 3 0.99845883882503428
		1 3 1
		2 1 0.01005569591326992 3 0.98994430408673006
		2 1 0.0086366067445720601 3 0.99136339325542799
		2 1 0.0075226980576777285 3 0.99247730194232231
		2 1 0.05075150728225708 3 0.94924849271774292
		2 1 0.045700770722716499 3 0.9542992292772835
		2 1 0.040314334625111248 3 0.95968566537488875
		2 1 0.14036774635314941 3 0.85963225364685059
		2 1 0.12787060630128691 3 0.87212939369871312
		2 1 0.12216372605914286 3 0.87783627394085717
		2 1 0.038895245786366037 3 0.96110475421363395
		2 1 0.12275882535966876 3 0.87724117464033124
		2 1 0.039429314140757066 3 0.96057068585924288
		2 1 0.11450370145208311 3 0.88549629854791689
		2 1 0.03479057190861766 3 0.96520942809138233
		2 1 0.10058747381847313 3 0.89941252618152689
		2 1 0.028641184205090577 3 0.97135881579490946
		2 1 0.098374909919687281 3 0.90162509008031266
		2 1 0.029633021699691717 3 0.97036697830030827
		2 1 0.043762873369125203 3 0.95623712663087479
		2 1 0.22597085276202639 3 0.77402914723797367
		2 1 0.24104677499900423 3 0.75895322500099582
		2 1 0.25050735473632812 3 0.74949264526367188
		2 1 0.25119402256029777 3 0.74880597743970223
		2 1 0.26474404335021973 3 0.73525595664978027
		2 1 0.28401617062140022 3 0.71598382937859983
		2 1 0.15214771032333374 3 0.84785228967666626
		2 1 0.30133515596389771 3 0.69866484403610229
		2 1 0.16308842842412632 3 0.8369115715758737
		2 1 0.31927976963757781 3 0.68072023036242213
		2 1 0.17352559645397675 3 0.82647440354602331
		2 1 0.33725490161016874 3 0.6627450983898312
		2 1 0.18333715200424194 3 0.81666284799575806
		2 1 0.35201036930084229 3 0.64798963069915771
		2 1 0.20372320408041472 3 0.79627679591958533
		2 1 0.37825590372085571 3 0.62174409627914429
		2 1 0.2535286545753479 3 0.7464713454246521
		2 1 0.43573663937260626 3 0.5642633606273938
		1 1 0.33765163011397031;
	setAttr ".wl[882:1101].w"
		1 3 0.66234836988602963
		2 1 0.52831310033798218 3 0.47168689966201782
		3 1 0.4456397375929867 2 0.0027161059463062008 3 0.55164415646070708
		3 1 0.63584343832230061 2 0.0018005645339222124 3 0.36235599714377714
		3 1 0.56244755105551825 2 0.0094148163278483764 3 0.42813763261663335
		3 1 0.73194476163222677 2 0.0058442057920755682 3 0.26221103257569767
		3 1 0.66974898937061011 2 0.022659649138361739 3 0.30759136149102811
		3 1 0.80271610104444557 2 0.013626306736532713 3 0.18365759221902167
		3 1 0.74468605323348092 2 0.042114901503270463 3 0.21319904526324859
		3 1 0.8450141141939338 2 0.024917983075633268 3 0.13006790273043295
		3 1 0.78255893549082289 2 0.069779509375531443 3 0.14766155513364573
		3 1 0.86994735766300268 2 0.040177005526106702 3 0.089875636810890641
		3 1 0.78573281158307795 2 0.1162584879715628 3 0.098008700445359198
		3 1 0.8770275483310489 2 0.065644307212866279 3 0.057328144456084779
		3 1 0.74979782104492188 2 0.19348439574241638 3 0.056717783212661743
		3 1 0.85809109996834587 2 0.10942244325908938 3 0.032486456772564787
		3 1 0.67211412757528832 2 0.29999237973250092 3 0.027893492692210781
		3 1 0.80663766580247753 2 0.17753872738320786 3 0.015823606814314602
		3 1 0.55577934616475322 2 0.43346304347311027 3 0.010757610362136518
		3 1 0.71972228839321017 2 0.27405203052363619 3 0.0062256810831536613
		3 1 0.4176852163452987 2 0.57929349727905888 3 0.0030212863756424306
		3 1 0.60335697640040697 2 0.39479668189248818 3 0.0018463417071048474
		2 1 0.2858625054359436 2 0.7141374945640564
		2 1 0.4760509729385376 2 0.5239490270614624
		2 1 0.18033112316830271 2 0.81966887683169731
		2 1 0.35332264443270434 2 0.64667735556729566
		2 1 0.11161975067004004 2 0.88838024932995996
		2 1 0.25185015047043113 2 0.74814984952956887
		2 1 0.073685817969484757 2 0.92631418203051519
		2 1 0.19217212211829243 2 0.80782787788170762
		2 1 0.054215304957444255 2 0.94578469504255569
		2 1 0.16261540595614024 2 0.83738459404385979
		2 1 0.042969405651092529 2 0.95703059434890747
		2 1 0.14319066916690273 2 0.85680933083309729
		2 1 0.13223467964283644 2 0.86776532035716358
		2 1 0.010849164940312793 2 0.98915083505968726
		2 1 0.017929351391422689 2 0.98207064860857729
		2 1 0.0052796214643945141 2 0.99472037853560547
		2 1 0.03483634827597569 2 0.9651636517240243
		2 1 0.011764706101487665 2 0.98823529389851239
		2 1 0.0053101395050685774 2 0.99468986049493147
		2 1 0.029388877452971716 2 0.9706111225470283
		2 1 0.013076981261657935 2 0.98692301873834209
		2 1 0.0070038913665810484 2 0.99299610863341892
		2 1 0.033234150208060448 2 0.96676584979193958
		2 1 0.018066682325303906 2 0.98193331767469605
		3 1 0.076417186149013272 2 0.91889829384897015 3 0.0046845200020165373
		3 1 0.043961240879176966 2 0.95167467895489655 3 0.004364080165926475
		3 1 0.028137636955060354 2 0.96800183055361344 3 0.0038605324913262803
		3 1 0.089631499696423297 2 0.88827343614959686 3 0.022095064153979917
		3 1 0.058197909404290676 2 0.91931029228814598 3 0.022491798307563326
		3 1 0.034409094730053449 2 0.93777370802228788 3 0.027817197247658659
		3 1 0.097718776000430996 2 0.82839704177079376 3 0.073884182228775186
		3 1 0.046692606235640519 2 0.85177386124347843 3 0.10153353252088104
		3 1 0.0083009078480235643 2 0.86636149237780646 3 0.12533759977416992
		3 1 0.029266804456710815 2 0.72262150049209595 3 0.24811169505119324
		3 1 0.0029144732256980517 2 0.72382695578242473 3 0.27325857099187728
		2 2 0.72463569865716404 3 0.27536430134283596
		3 1 0.0017547875230229082 2 0.55904478003913116 3 0.4392004324378459
		2 2 0.55609978902637325 3 0.4439002109736267
		2 2 0.55388724803924561 3 0.44611275196075439
		2 2 0.39049363136291504 3 0.60950636863708496
		2 2 0.39049363136291504 3 0.60950636863708496
		2 2 0.35008774251007269 3 0.64991225748992731
		2 2 0.22421606706929006 3 0.77578393293070991
		2 2 0.17969024181365967 3 0.82030975818634033
		2 2 0.084382394352161758 3 0.91561760564783823
		2 2 0.062729835510253906 3 0.93727016448974609
		2 2 0.019714657143821354 3 0.98028534285617863
		2 2 0.015564202345501821 3 0.98443579765449818
		2 2 0.0029602502900025617 3 0.99703974970999742
		2 2 0.0023346304056390496 3 0.99766536959436092
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		2 1 0.00186160061808413 3 0.99813839938191584
		1 3 1
		2 1 0.0031586175679164615 3 0.99684138243208353
		2 1 0.0017700464917986204 3 0.99822995350820143
		2 1 0.0048828869330452837 3 0.99511711306695472
		2 1 0.0025635157305722552 3 0.99743648426942777
		2 1 0.0092774851036633906 3 0.99072251489633656
		2 1 0.0041351951504677714 3 0.99586480484953221
		2 1 0.020584420887269476 3 0.97941557911273047
		2 1 0.0091248953708003289 3 0.9908751046291997
		2 1 0.0044861523968927116 3 0.99551384760310724
		2 1 0.025772488368753992 3 0.97422751163124599
		2 1 0.015869382709751342 3 0.98413061729024864
		2 1 0.011871519465358409 3 0.98812848053464164
		2 1 0.064362553824110214 3 0.93563744617588973
		2 1 0.058396276304111913 3 0.94160372369588807
		2 1 0.054734110832214355 3 0.94526588916778564
		2 1 0.080048826931451947 3 0.91995117306854801
		2 1 0.048493171708836401 3 0.95150682829116362
		2 1 0.11703670024871826 3 0.88296329975128174
		2 1 0.091371020122520172 3 0.90862897987747981
		2 1 0.18213169548111699 3 0.81786830451888304
		3 1 0.15913634202288521 2 0.0040436410853538236 3 0.836820016891761
		3 1 0.27374684918990744 2 0.0036469062468962293 3 0.72260624456319633
		3 1 0.25178912704084466 2 0.016510261499494971 3 0.73170061145966037
		3 1 0.38644998077969128 2 0.013717860493166934 3 0.5998321587271418
		3 1 0.35640496812175887 2 0.045395591379603549 3 0.5981994404986376
		3 1 0.5046158564549349 2 0.035477225662546526 3 0.45990691788251858
		3 1 0.45236896457443465 2 0.091187914657862898 3 0.45644312076770244
		3 1 0.60547799323110274 2 0.067902647464742116 3 0.32661935930415509
		3 1 0.51544976234436035 2 0.15642023086547852 3 0.32813000679016113
		3 1 0.66236362867463738 2 0.11223010384350705 3 0.22540626748185552
		3 1 0.50444800413322455 2 0.27182421493268333 3 0.22372778093409212
		3 1 0.65540551162651906 2 0.18846417682671285 3 0.15613031154676807
		3 1 0.45001906156539917 2 0.41951629519462585 3 0.13046464323997498
		3 1 0.60372321448348731 2 0.30325778640975537 3 0.093018999106757358
		3 1 0.35811397700096648 2 0.58178073601261326 3 0.060105286986420203
		3 1 0.51000229984515011 2 0.44504462346301604 3 0.044953076691833835
		3 1 0.24623483006635033 2 0.73310445510234667 3 0.020660714831302999
		3 1 0.3846952078446032 2 0.59874875245613979 3 0.016556039699257011
		3 1 0.1419699386013466 2 0.85326924641724156 3 0.0047608149814118723
		3 1 0.25133135048741478 2 0.74445715961520098 3 0.0042114898973841909
		2 1 0.069275961358487029 2 0.93072403864151299
		2 1 0.14392309105281667 2 0.85607690894718336
		2 1 0.072297247418679225 2 0.92770275258132073
		3 1 0.14689859611076678 2 0.83102159918265794 3 0.022079804706575307
		3 1 0.23398184253315979 2 0.69832913506785477 3 0.067689022398985416
		3 1 0.15060653945938038 2 0.7794461076085395 3 0.069947352932080195
		3 1 0.31258106231689453 2 0.5388113260269165 3 0.14860761165618896
		3 1 0.20892652557899766 2 0.63208972465858271 3 0.15898374976241961
		3 1 0.1308003385484269 2 0.69283587772899691 3 0.17636378372257625
		3 1 0.2473792619612703 2 0.44721142123954627 3 0.30540931679918343
		3 1 0.15513847999481081 2 0.50031281263102312 3 0.34454870737416604
		3 1 0.02532997727394104 2 0.55388724803924561 3 0.42078277468681335
		3 1 0.15602349769999094 2 0.30608071964738609 3 0.53789578265262294
		3 1 0.036453801459562007 2 0.35916685389044034 3 0.60437934464999765
		3 1 0.0036926833101775421 2 0.38574808961722845 3 0.61055922707259402
		3 1 0.067124432315131294 2 0.17672998808182802 3 0.75614557960304063
		3 1 0.011123826996627732 2 0.22189669848355853 3 0.76697947451981374
		2 2 0.22699320316314697 3 0.77300679683685303
		3 1 0.0091401544319480131 2 0.095613033469887768 3 0.89524681209816426
		2 2 0.089112692245190528 3 0.91088730775480942
		3 1 0.0053864349285030486 2 0.026230258708357178 3 0.96838330636313974
		2 2 0.021637293183355402 3 0.97836270681664461
		3 1 0.0030212863728286384 2 0.0039520869528438651 3 0.99302662667432751
		2 2 0.003356984844629526 3 0.99664301515537046
		2 1 0.0025635157305722552 3 0.99743648426942777
		1 3 1
		3 1 0.014419775882575554 2 0.0031891356699681444 3 0.98239108844745626
		2 1 0.0064545666258786485 3 0.99354543337412138
		3 1 0.026626993423274372 2 0.0035248341172265099 3 0.96984817245949917
		2 1 0.011474784506390931 3 0.98852521549360906
		3 1 0.048249027623291252 2 0.0037994963726598824 3 0.94795147600404883
		2 1 0.022217136290243571 3 0.97778286370975642
		3 1 0.089280538842979609 2 0.0039673457180815002 3 0.90675211543893885
		2 1 0.045105670823677238 3 0.95489432917632278
		3 1 0.09230182199531653 2 0.017883574356911666 3 0.88981460364777176
		3 1 0.15701534146471585 2 0.017364766772180178 3 0.82561989176310402
		3 1 0.15596246486958168 2 0.055634393459045986 3 0.78840314167137238
		3 1 0.24196231635617818 2 0.050080109947325029 3 0.70795757369649681
		3 1 0.22359044516696863 2 0.12545966915101306 3 0.65094988568201828
		3 1 0.32443731298065231 2 0.10681315272719072 3 0.56874953429215702
		3 1 0.25148394703865051 2 0.26039519906044006 3 0.48812085390090942
		3 1 0.37080949544906616 2 0.20857557654380798 3 0.42061492800712585
		3 1 0.36313420534133911 2 0.3660334050655365 3 0.27083238959312439
		3 1 0.14171053891511379 2 0.14168002133607929 3 0.71660943974880698
		3 1 0.095445180938080951 2 0.059388113825458277 3 0.84516670523646076
		3 1 0.052872511504729998 2 0.069382770557277457 3 0.87774471793799258
		3 1 0.053589685553542848 2 0.018097199095103166 3 0.92831311535135397
		3 1 0.02998397922116483 2 0.01960784415988363 3 0.95040817661895149
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		2 1 0.0020447089917619006 2 0.9979552910082381
		2 1 0.001846341597054309 2 0.99815365840294568
		2 1 0.0039368276465978347 2 0.99606317235340214
		2 1 0.0067139697455348962 2 0.99328603025446516
		2 1 0.005081254430967885 2 0.99491874556903215
		2 1 0.0093842984698789562 2 0.99061570153012102
		2 1 0.017471579346668552 2 0.98252842065333146
		2 1 0.012100404060815997 2 0.98789959593918397
		2 1 0.023529412181061856 2 0.97647058781893814
		2 1 0.043015182018280029 2 0.95698481798171997
		2 1 0.031708247723368943 2 0.968291752276631
		2 1 0.05444419031755697 2 0.94555580968244302
		2 1 0.099855045225956562 2 0.90014495477404344
		2 1 0.070710308322978699 2 0.92928969167702125
		2 1 0.12321660289813885 2 0.87678339710186115
		2 1 0.22664225101470947 2 0.77335774898529053
		2 1 0.16519416622528185 2 0.83480583377471818
		2 1 0.269214928150177 2 0.730785071849823
		2 1 0.42441443873686907 2 0.57558556126313098
		3 1 0.34337378291733606 2 0.65413899646022522 3 0.0024872206224388254
		3 1 0.48209353787542419 2 0.51528191038584248 3 0.0026245517387333615
		3 1 0.6532082016383054 2 0.34343481351706506 3 0.003356984844629526
		3 1 0.57293050254005795 2 0.41785304843390347 3 0.0092164490260385652
		3 1 0.73391318047824061 2 0.25609215998615265 3 0.0099946595356067286
		3 1 0.85795377406546813 2 0.13325702945505039 3 0.0087891964794815109
		3 1 0.80177004787972295 2 0.17810330159801305 3 0.020126650522264009
		2 1 0.89236285629324619 2 0.09228656681629259;
	setAttr ".wl[1101:1335].w"
		1 3 0.015350576890461289
		3 1 0.83038072231447846 2 0.14305332036589608 3 0.026565957319625518
		3 1 0.905989165011854 2 0.075150683102287258 3 0.018860151885858819
		3 1 0.66846721866378767 2 0.3096055663406434 3 0.021927214995568878
		3 1 0.71686885070544293 2 0.25131609099670904 3 0.031815058297848017
		3 1 0.54155796362788999 2 0.43257799422310295 3 0.025864042149007005
		3 1 0.58384068777623099 2 0.37740139438440112 3 0.038757917839367911
		3 1 0.40595103066323385 2 0.56398869611301827 3 0.030060273223747932
		3 1 0.43889524715216371 2 0.51497673029123381 3 0.046128022556602533
		3 1 0.28310063692257281 2 0.68416876110560265 3 0.03273060197182448
		3 1 0.30611123608424839 2 0.6429388903586194 3 0.05094987355713225
		3 1 0.18272678690200139 2 0.78558022369131608 3 0.03169298940668247
		3 1 0.1966735258946305 2 0.753154808631876 3 0.050171665473493443
		3 1 0.10838483516241987 2 0.86478980328417876 3 0.026825361553401386
		3 1 0.11534294614951625 2 0.84049744353254263 3 0.044159610317941127
		3 1 0.055817504417817181 2 0.92304875013872745 3 0.021133745443455334
		3 1 0.058442050929761097 2 0.90435645606184312 3 0.037201493008395842
		3 1 0.012634470468759205 2 0.97058060406412694 3 0.016784925467113816
		3 1 0.012924392161500221 2 0.95507743820778845 3 0.031998169630711365
		3 1 0.001373311962069452 2 0.98397802710918969 3 0.014648660928740821
		3 1 0.001373311987649381 2 0.96960402754103248 3 0.029022660471318212
		2 2 0.98780804136538469 3 0.012191958634615252
		2 2 0.97535667986875996 3 0.024643320131240036
		3 1 0.0039673457347084544 2 0.99288929572163798 3 0.0031433585436536214
		2 2 0.99749752035592032 3 0.0025024796440797224
		2 1 0.0054932477485160891 2 0.99450675225148388
		2 1 0.0012054627073855247 2 0.99879453729261447
		1 2 1
		1 2 1
		2 1 0.0017853055128639692 2 0.99821469448713607
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		2 1 0.0011139085792667869 2 0.99888609142073326
		2 1 0.0025635157305722552 2 0.99743648426942777
		2 1 0.001647974323020031 2 0.99835202567698
		2 1 0.0033417258233865385 2 0.99665827417661346
		2 1 0.0063935305430099388 2 0.99360646945699005
		2 1 0.0048371101031310796 2 0.99516288989686896
		2 1 0.0092927438923848301 2 0.99070725610761512
		2 1 0.017380024784579225 2 0.98261997521542077
		2 1 0.014373999356739211 2 0.98562600064326078
		2 1 0.025558861686630036 2 0.97444113831336998
		2 1 0.043152514684377183 2 0.9568474853156228
		2 1 0.036667428091151387 2 0.96333257190884858
		2 1 0.061722744946063439 2 0.93827725505393655
		2 1 0.10093843267067099 2 0.89906156732932896
		3 1 0.095414661715216273 2 0.90272373759734958 3 0.0018616006874341579
		3 1 0.15178148158684338 2 0.84599070125929143 3 0.0022278171538652369
		3 1 0.23259326658556129 2 0.76501106699339094 3 0.0023956664210478015
		3 1 0.22102692188071091 2 0.76762036610568918 3 0.011352712013599917
		3 1 0.32169070330565613 2 0.66753642694268445 3 0.010772869751659421
		3 1 0.44249638832640575 2 0.54763102429428889 3 0.0098725873793054607
		3 1 0.14218357033246531 2 0.84724192785644437 3 0.010574501811090369
		3 1 0.084931716797491813 2 0.90667582064872143 3 0.0083924625537868357
		3 1 0.056748301319296486 2 0.94190890474160116 3 0.0013427939391023847
		2 1 0.031296253204345703 2 0.9687037467956543
		3 1 0.046021211035154552 2 0.9481345834557976 3 0.0058442055090478524
		2 1 0.020431829350026687 2 0.97956817064997326
		2 1 0.01037613509993532 2 0.98962386490006471
		2 1 0.01503013647189491 2 0.98496986352810512
		2 1 0.0075226980576777285 2 0.99247730194232231
		2 1 0.0036926833101775421 2 0.99630731668982242
		2 1 0.0046997786861871158 2 0.99530022131381291
		2 1 0.0024567025791357145 2 0.99754329742086434
		2 1 0.0011444266220014549 2 0.99885557337799857
		2 1 0.0017700464917986204 2 0.99822995350820143
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		3 1 0.018081941203118096 2 0.97833218855430981 3 0.0035858702425721144
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		3 0 0.97315938096347676 2 0.0086060884198684209 3 0.018234530616654806
		1 0 1
		2 0 0.11598383063053833 3 0.8840161693694617
		3 0 0.013946746618872706 2 0.10263218090772069 3 0.88342107247340662
		2 0 0.99829098959253382 3 0.0017090104074661699
		2 0 0.016739146503336133 3 0.98326085349666381
		1 0 1
		1 0 1
		3 0 0.92832837586922179 2 0.022842755073177991 3 0.048828869057600276
		3 0 0.92713816873453536 2 0.019455252613886777 3 0.053406578651577913
		3 0 0.9804379339420991 2 0.0056305793087787093 3 0.013931486749122158
		3 0 0.9785152965341597 2 0.0080720225892073685 3 0.013412680876632955
		3 0 0.92602426158645845 2 0.028091859177097153 3 0.04588387923644438
		3 0 0.99336232535748259 2 0.0023041123471727247 3 0.004333562295344727
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		2 0 0.10749981127678786 3 0.89250018872321213
		2 0 0.087373157872859583 3 0.9126268421271404
		2 0 0.10659952302873846 3 0.89340047697126157
		2 0 0.13618676567355939 3 0.86381323432644064
		2 0 0.13841458742575086 3 0.86158541257424914
		2 0 0.12990005120783968 3 0.87009994879216035
		3 0 0.016845960609323248 2 0.1102769552615981 3 0.87287708412907861
		3 0 0.017883574756640704 2 0.19284351349662537 3 0.78927291174673397
		3 0 0.013763638187640089 2 0.15429922909606392 3 0.83193713271629599
		3 0 0.012558175227496447 2 0.057740140598751342 3 0.92970168417375221
		3 0 0.015472648694129006 2 0.046906232921231972 3 0.93762111838463902
		3 0 0.010711833754838751 2 0.09503319043641395 3 0.89425497580874724
		3 0 0.98167391368356005 2 0.0047455561255715477 3 0.013580530190868372
		3 0 0.98126192088835407 2 0.0039520869510035316 3 0.014785992160642424
		2 0 0.99803158611757947 3 0.0019684138824205295
		3 0 0.9950102999234266 2 0.0021820400946482906 3 0.0028076599819250735
		2 0 0.026443885984098914 3 0.97355611401590103
		2 0 0.012970168821165761 3 0.98702983117883425
		3 0 0.010467689367372289 2 0.16995498348077778 3 0.81957732715184994
		3 0 0.010635537729536992 2 0.15489433273036965 3 0.83447012954009336
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		2 0 0.99667353319786356 3 0.003326466802136446
		2 0 0.99794003198639114 3 0.0020599680136088585
		1 0 1
		1 0 1
		2 0 0.99392690912533266 3 0.0060730908746673634
		2 0 0.96935988375320925 3 0.030640116246790777
		2 0 0.97904936271050502 3 0.020950637289494933
		2 0 0.99880979631394984 3 0.0011902036860501656
		2 0 0.99034103964433895 3 0.0096589603556610538
		2 0 0.95910582068247141 3 0.040894179317528624
		2 0 0.90424963546543224 3 0.095750364534567728
		2 0 0.91778439283370972 3 0.082215607166290283
		2 0 0.98925764842715336 3 0.010742351572846644
		3 0 0.9548027753280236 2 0.0012970168932296352 3 0.043900207778746779
		3 0 0.89777981398832229 2 0.0025635156541735341 3 0.09965667035750421
		3 0 0.82188142934259001 2 0.0036163882585615445 3 0.17450218239884849
		2 0 0.82999923318622215 3 0.17000076681377788
		3 0 0.7360036578775474 2 0.0040283818923416148 3 0.25996796023011098
		3 0 0.8997940017797631 2 0.0093537803880283134 3 0.09085221783220862
		3 0 0.82153047278798852 2 0.014724956099758242 3 0.1637445711122533
		3 0 0.73183794601614272 2 0.017990386549150618 3 0.2501716674347067
		3 0 0.64632637873709742 2 0.017975127759718636 3 0.33569849350318393
		3 0 0.57509727250016374 2 0.016525520288813267 3 0.40837720721102294
		3 0 0.72918288405796194 2 0.028641184205090577 3 0.24217593173694751
		3 0 0.64266423096764758 2 0.029602502356381073 3 0.3277332666759713
		3 0 0.57149614180988395 2 0.027862974134005028 3 0.40064088405611109
		3 0 0.52181278978904799 2 0.026199740947413841 3 0.45198746926353817
		3 0 0.49373618136149777 2 0.02487220633679782 3 0.48139161230170435
		3 0 0.56592660299052888 2 0.028305485422827521 3 0.4057679115866436
		3 0 0.51325244285075866 2 0.026596475689818811 3 0.46015108145942257
		3 0 0.48487067583852017 2 0.024933241493502567 3 0.49019608266797721
		3 0 0.46120393705744239 2 0.022858014543149757 3 0.51593804839940782
		3 0 0.42519264066913187 2 0.021637291893672268 3 0.55317006743719588
		3 0 0.47895017667724898 2 0.013092241359716442 3 0.50795758196303453
		3 0 0.45516137560349074 2 0.011825742530424404 3 0.53301288186608486
		3 0 0.41895170907429619 2 0.011474784164415712 3 0.56957350676128804
		3 0 0.37048905121749881 2 0.013443197704470217 3 0.61606775107803102
		3 0 0.45313191878092579 2 0.0071259635299310078 3 0.53974211768914326
		3 0 0.41487753777650688 2 0.0071869996114354547 3 0.57793546261205764
		3 0 0.36412602052626353 2 0.0089112686362091114 3 0.62696271083752741
		3 0 0.30955976132467478 2 0.011963073119658704 3 0.67847716555566651
		3 0 0.31746396540650712 2 0.01738002530254433 3 0.66515600929094854
		3 0 0.25239947273694324 2 0.014068818559421478 3 0.73353170870363527
		3 0 0.28151369606099752 2 0.0027161059463062008 3 0.71577019799269626
		3 0 0.22710002868885629 2 0.0031891355630440394 3 0.76971083574809962
		3 0 0.17779812018053845 2 0.0026855878231795004 3 0.81951629199628206
		3 0 0.13351644749681491 2 0.0020752270045254176 3 0.86440832549865965
		3 0 0.097016861695245427 2 0.0017242694414067491 3 0.90125886886334783
		2 0 0.17364766676283877 3 0.82635233323716129
		2 0 0.13075455633537303 3 0.86924544366462697
		2 0 0.09596399432340251 3 0.90403600567659748
		2 0 0.068680861637313545 3 0.93131913836268643
		2 0 0.048142212477657709 3 0.95185778752234229
		2 0 0.1018387146157122 3 0.89816128538428774
		2 0 0.073609524023603823 3 0.92639047597639612
		2 0 0.05230792494920064 3 0.94769207505079933
		2 0 0.036896313509813719 3 0.96310368649018629
		2 0 0.02671854781656105 3 0.97328145218343898
		2 0 0.057526514791347308 3 0.94247348520865271
		2 0 0.040909438106136377 3 0.95909056189386366
		2 0 0.029266803584492098 3 0.97073319641550793
		2 0 0.020965896078216372 3 0.97903410392178358
		3 0 0.034332799929127841 2 0.0021210039982080078 3 0.96354619607266412
		2 0 0.023270009128879773 3 0.97672999087112022
		3 0 0.025772487144626512 2 0.0070038911187115327 3 0.96722362173666199
		3 0 0.036224917083395418 2 0.013702602317127431 3 0.95007248059947713
		3 0 0.039398792690797234 2 0.078507668392647043 3 0.88209353891655573
		3 0 0.029236286551844851 2 0.053421835749352324 3 0.91734187769880282
		3 0 0.023300526359856716 2 0.043945982479263325 3 0.93275349116087991
		3 0 0.02159151604070525 2 0.0062409401377216062 3 0.97216754382157311
		3 0 0.018814373270792467 2 0.041382468157718788 3 0.93980315857148877
		3 0 0.017563133924773752 2 0.011642633601164779 3 0.97079423247406149
		3 0 0.01457236588292294 2 0.017807278467027201 3 0.96762035565004989
		3 0 0.011886778453645927 2 0.030182345260619352 3 0.9579308762857347
		3 0 0.010025177263004824 2 0.071107045610700317 3 0.91886777712629486
		3 0 0.026169221165833815 2 0.14755473646192568 3 0.8262760423722405;
	setAttr ".wl[1336:1547].w"
		3 0 0.020859083510435656 2 0.12257572468962803 3 0.85656519179993629
		3 0 0.028229190509883154 2 0.28377202628915799 3 0.68799878320095886
		3 0 0.022323948971428642 2 0.23260852391224415 3 0.74506752711632718
		3 0 0.028595406881668495 2 0.40436408375610505 3 0.5670405093622265
		3 0 0.022903793413333349 2 0.34264133656923984 3 0.63445487001742684
		3 0 0.018417639966604782 2 0.28587776901740564 3 0.69570459101598958
		3 0 0.013916227914705023 2 0.22105744398736416 3 0.76502632809793081
		3 0 0.022873272650677713 2 0.41202410211364715 3 0.56510262523567512
		3 0 0.018539711556736952 2 0.34511330209503616 3 0.63634698634822684
		3 0 0.014068818559421478 2 0.26732280676135828 3 0.71860837467922023
		3 0 0.028015564814035988 2 0.48242923078206296 3 0.48955520440390105
		3 0 0.035812925147120749 2 0.47083237241023362 3 0.49335470244264562
		3 0 0.034348058805837134 2 0.55835812243897243 3 0.4072938187551905
		3 0 0.044937819242477417 2 0.53609520196914673 3 0.41896697878837585
		3 0 0.042450598423542117 2 0.63524834881912884 3 0.32230105275732907
		3 0 0.056885631710400113 2 0.59240100781765181 3 0.35071336047194807
		3 0 0.053528648866874147 2 0.70064849966482257 3 0.24582285146830327
		3 0 0.073411150672865647 2 0.63230334770227448 3 0.29428550162485984
		3 0 0.069581145113285156 2 0.74389256709573937 3 0.18652628779097544
		3 0 0.096711678851966881 2 0.65127032024755593 3 0.25201800090047716
		3 0 0.092698560546317102 2 0.75913633047247431 3 0.14816510898120863
		3 0 0.12930494932249037 2 0.64591439503176196 3 0.22478065564574765
		3 0 0.1255970168947729 2 0.74721903722314598 3 0.12718394588208118
		3 0 0.17349508663259575 2 0.61438924989684296 3 0.21211566347056127
		3 0 0.17001602560329512 2 0.70896466699137295 3 0.12101930740533196
		3 0 0.23012131452560425 2 0.55873960256576538 3 0.21113908290863037
		3 0 0.22670328279281732 2 0.64776073921083299 3 0.12553597799634966
		3 0 0.29662012611895611 2 0.4874799774962667 3 0.21589989638477719
		3 0 0.29272908408536141 2 0.57161820786622475 3 0.13565270804841381
		3 0 0.3656061589717865 2 0.41408407688140869 3 0.22030976414680481
		3 0 0.3603570705599029 2 0.49402608731350173 3 0.14561684212659534
		3 0 0.42771038413047791 2 0.3499046266078949 3 0.2223849892616272
		3 0 0.42092012731849959 2 0.42601662239407567 3 0.15306325028742476
		3 0 0.4776226437800335 2 0.29822232430510748 3 0.22415503191485905
		3 0 0.46977951422662267 2 0.37117570085561719 3 0.15904478491776011
		3 0 0.51160448789596558 2 0.26216524839401245 3 0.22623026371002197
		3 0 0.50308995689317648 2 0.33183794719222265 3 0.16507209591460084
		3 0 0.53345541556312392 2 0.2372167486781851 3 0.22932783575869095
		3 0 0.52614634445091568 2 0.30247959043861045 3 0.17137406511047384
		3 0 0.55811399221420288 2 0.21515220403671265 3 0.22673380374908447
		3 0 0.55341421733179363 2 0.2734416682505359 3 0.17314411441767044
		3 0 0.60346378694366776 2 0.18713665566255616 3 0.20939955739377611
		3 0 0.59845883545963219 2 0.23648432249552492 3 0.16505684204484286
		3 0 0.67074082282957959 2 0.15294117769774265 3 0.17631799947267773
		3 0 0.66404211521148682 2 0.1902800053358078 3 0.14567787945270538
		3 0 0.75353627835559644 2 0.11268787747109027 3 0.13377584417331334
		3 0 0.74985885620117188 2 0.13604943454265594 3 0.11409170925617218
		3 0 0.84199282997867975 2 0.071061266331038889 3 0.086945903690281406
		3 0 0.83875791343842643 2 0.08471809138242696 3 0.076523995179146639
		3 0 0.92079042016282053 2 0.035187303495596296 3 0.044022276341583184
		3 0 0.91618219267779022 2 0.042862592850250215 3 0.040955214471959635
		3 0 0.97578393231593896 2 0.010742351282713407 3 0.013473716401347599
		3 0 0.97029068344949476 2 0.014999619103027953 3 0.014709697447477315
		3 0 0.99288929572163798 2 0.0035858701832941799 3 0.003524834095067896
		3 0 0.84757762831606853 2 0.057907987170264172 3 0.094514384513667282
		3 0 0.7615930438041687 2 0.08906690776348114 3 0.14934004843235016
		3 0 0.76447700315003098 2 0.073075457318492867 3 0.1624475395314762
		3 0 0.84927137920595575 2 0.047669184705929062 3 0.10305943608811517
		3 0 0.7601129214436172 2 0.060212100217175851 3 0.17967497833920698
		3 0 0.84512092571975872 2 0.040085450710776092 3 0.11479362356946521
		3 0 0.75197986787610105 2 0.049530784239189739 3 0.19848934788470926
		3 0 0.84043641150648019 2 0.034164950760676722 3 0.12539863773284313
		3 0 0.92439154876711394 2 0.017395285533092653 3 0.058213165699793359
		3 0 0.83930723921238737 2 0.028107117547387806 3 0.13258564324022484
		3 0 0.92327763713771782 2 0.014648661344841003 3 0.062073701517441154
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		1 0 1
		2 0 0.99880979631394984 3 0.0011902036860501656
		1 0 1
		2 0 0.98971541855805989 3 0.010284581441940156
		2 0 0.9911345086532769 3 0.0088654913467230718
		2 0 0.95472648249225833 3 0.045273517507741681
		2 0 0.96017395376964709 3 0.0398260462303529
		2 0 0.88659495115280151 3 0.11340504884719849
		2 0 0.89634546328620501 3 0.10365453671379497
		2 0 0.7926909327507019 3 0.2073090672492981
		2 0 0.80016784667718643 3 0.19983215332281362
		2 0 0.6927748528949873 3 0.30722514710501275
		2 0 0.69739834375982457 3 0.30260165624017549
		2 0 0.59948118327501965 3 0.40051881672498035
		2 0 0.60009155869211084 3 0.39990844130788916
		2 0 0.53136491775512695 3 0.46863508224487305
		2 0 0.53156328201293945 3 0.46843671798706055
		2 0 0.48407721519470215 3 0.51592278480529785
		2 0 0.48035401105880737 3 0.51964598894119263
		2 0 0.43654537200927734 3 0.56345462799072266
		2 0 0.42819867814179297 3 0.57180132185820709
		2 0 0.37497520446777344 3 0.62502479553222656
		2 0 0.3661707450798376 3 0.6338292549201624
		2 0 0.30702678284128854 3 0.69297321715871152
		2 0 0.30046540498733521 3 0.69953459501266479
		2 0 0.24129091562764221 3 0.75870908437235784
		2 0 0.23497368045190453 3 0.76502631954809552
		2 0 0.18243687126691446 3 0.81756312873308556
		2 0 0.17485313378055592 3 0.82514686621944411
		2 0 0.13948272376481777 3 0.86051727623518226
		2 0 0.13289082050323486 3 0.86710917949676514
		2 0 0.10775921734629312 3 0.89224078265370688
		2 0 0.1002670325398527 3 0.8997329674601473
		2 0 0.085725188255310059 3 0.91427481174468994
		2 0 0.081055925504206497 3 0.91894407449579352
		2 0 0.067231251787673654 3 0.93276874821232636
		2 0 0.064133665022246572 3 0.9358663349777534
		2 0 0.053147175605904512 3 0.94685282439409546
		2 0 0.051270313178969074 3 0.94872968682103087
		2 0 0.03395132411180668 3 0.96604867588819332
		2 0 0.031616694989676064 3 0.96838330501032388
		2 0 0.02720683631898246 3 0.97279316368101754
		2 0 0.020675973620109703 3 0.97932402637989024
		3 0 0.042618449062917306 2 0.0013427939040863046 3 0.95603875703299634
		3 0 0.066773482071261506 2 0.0069275959814240912 3 0.92629892194731445
		3 0 0.070649273825156081 2 0.011078050380718057 3 0.91827267579412586
		3 0 0.044235903635838361 2 0.0028839551290749999 3 0.95288014123508669
		3 0 0.073472186307190282 2 0.0093385213203293349 3 0.91718929237248037
		3 0 0.04687571569230143 2 0.0032959487596149442 3 0.94982833554808366
		2 0 0.028030823602927957 3 0.97196917639707203
		2 0 0.017730983469569594 3 0.98226901653043042
		3 0 0.047775999078668648 2 0.0024261844996512141 3 0.94979781642168015
		2 0 0.029251544795884345 3 0.97074845520411568
		2 0 0.019073777042878992 3 0.98092622295712095
		2 0 0.031189441680908203 3 0.9688105583190918
		2 0 0.021972992017261505 3 0.97802700798273845
		2 0 0.018554970898553295 3 0.98144502910144671
		2 0 0.024231327381694145 3 0.9757686726183058
		2 0 0.01937895830604985 3 0.98062104169395015
		2 0 0.020065612941491506 3 0.97993438705850844
		2 0 0.033142595495504273 3 0.96685740450449575
		2 0 0.047104600641486791 3 0.9528953993585132
		3 0 0.06868086042199685 2 0.0011596856692791249 3 0.93015945390872401
		3 0 0.10592813330880912 2 0.0094453350397895233 3 0.88462653165140137
		3 0 0.14775310855809612 2 0.010910201181094939 3 0.84133669026080893
		3 0 0.19679561513954644 2 0.012817578557362872 3 0.79038680630309066
		3 0 0.15135423867284178 2 0.016510261253472904 3 0.83213550007368531
		3 0 0.20236515036432465 2 0.018738080304736504 3 0.77889676933093888
		3 0 0.25966278347301519 2 0.019943541398767452 3 0.72039367512821739
		3 0 0.26420995937561564 2 0.028442817179671898 3 0.70734722344471246
		3 0 0.32336919174693113 2 0.02610818562213316 3 0.65052262263093574
		3 0 0.37743191336959275 2 0.022995346151118954 3 0.59957274047928821
		3 0 0.37633325458007805 2 0.023559929056989413 3 0.6001068163629325
		3 0 0.42845806000614844 2 0.022262911994797231 3 0.54927902799905437
		3 0 0.46802473329766503 2 0.023117417598799341 3 0.5088578491035356
		3 0 0.46651407989391297 2 0.013778896976674167 3 0.51970702312941286
		3 0 0.49524682114510288 2 0.01451132986400405 3 0.49024184899089313
		3 0 0.52474250168607572 2 0.015350577004832004 3 0.45990692130909222
		3 0 0.51903562843598505 2 0.0030823223693082448 3 0.47788204919470667
		3 0 0.57320516127113852 2 0.0032959486613880185 3 0.42349889006747343
		3 0 0.64910352381203218 2 0.0037537193944531481 3 0.34714275679351475
		2 0 0.57604332494864841 3 0.42395667505135165
		2 0 0.65569543838500977 3 0.34430456161499023
		2 0 0.74450293944767298 3 0.25549706055232702
		2 0 0.66547646121610582 3 0.33452353878389413
		2 0 0.75715266529988257 3 0.24284733470011749
		2 0 0.84458686179797149 3 0.15541313820202854
		2 0 0.77039749578233807 3 0.22960250421766198
		2 0 0.85903716087341309 3 0.14096283912658691
		2 0 0.93244831364678871 3 0.067551686353211307
		2 0 0.87225146401303211 3 0.12774853598696792
		2 0 0.94387731826579602 3 0.056122681734203955
		2 0 0.98509193567661868 3 0.014908064323381308
		2 0 0.78115510940551758 3 0.21884489059448242
		2 0 0.68410772085189819 3 0.31589227914810181
		2 0 0.67545586824417114 3 0.32454413175582886
		2 0 0.58933395147323608 3 0.41066604852676392
		2 0 0.59533073292168182 3 0.40466926707831818
		2 0 0.58269625902175903 3 0.41730374097824097
		2 0 0.5224689245223999 3 0.4775310754776001
		2 0 0.52632944207401744 3 0.47367055792598256
		2 0 0.51859313249588013 3 0.48140686750411987
		2 0 0.4829022730261765 3 0.5170977269738235
		2 0 0.48378729820251465 3 0.51621270179748535
		3 0 0.48661019514417386 2 0.0031433584529017193 3 0.51024644640292438
		3 0 0.45415427318586993 2 0.0033417257237953503 3 0.5425040010903347
		2 0 0.44635690908560427 3 0.55364309091439567
		3 0 0.40787365016469718 2 0.0035858700555544123 3 0.58854047977974844
		3 0 0.42247654305931731 2 0.013595789157469796 3 0.5639276677832129
		3 0 0.36586555497846052 2 0.014297703147887223 3 0.61983674187365223
		3 0 0.30446326732635498 2 0.015671014785766602 3 0.67986571788787842
		3 0 0.3185778540452317 2 0.02580300517862846 3 0.65561914077613981
		3 0 0.25876248075636088 2 0.026871137521200905 3 0.71436638172243816
		3 0 0.20021363050223062 2 0.024933241865036829 3 0.77485312763273251
		3 0 0.2051117771706821 2 0.027542535933843818 3 0.76734568689547411
		3 0 0.15162889631161672 2 0.024505989580404033 3 0.82386511410797925
		3 0 0.1065995226316243 2 0.019806209582719773 3 0.87359426778565596
		3 0 0.10797283607396867 2 0.014358739114537795 3 0.87766842481149354
		3 0 0.073258562306922917 2 0.0062867168853110739 3 0.92045472080776602
		2 0 0.10151827458267805 2 0.014801251881212252;
	setAttr ".wl[1547:1743].w"
		1 3 0.88368047353610968
		3 0 0.14654764669526038 2 0.020904859722637198 3 0.83254749358210245
		3 0 0.14169527511096405 2 0.011093309087157385 3 0.84721141580187853
		3 0 0.19276721901201693 2 0.014221408497122917 3 0.79301137249086018
		3 0 0.24750132305544637 2 0.016113526758994308 3 0.73638515018555928
		3 0 0.23424124357758042 2 0.0048981461852608136 3 0.76086061023715879
		3 0 0.2872816078383395 2 0.0046540019947598123 3 0.7080643901669007
		3 0 0.34914167593662832 2 0.0040436409045889873 3 0.64681468315878277
		2 0 0.27446403281497855 3 0.72553596718502145
		2 0 0.33694972583801369 3 0.66305027416198625
		2 0 0.39708552947895315 3 0.60291447052104685
		2 0 0.32733654975891113 3 0.67266345024108887
		2 0 0.39002060890197754 3 0.60997939109802246
		2 0 0.44377814065748872 3 0.55622185934251123
		2 0 0.38643473386764526 3 0.61356526613235474
		2 0 0.44339667091955753 3 0.55660332908044241
		2 0 0.48548103912231211 3 0.51451896087768789
		2 0 0.44185549020767212 3 0.55814450979232788
		2 0 0.48587776762611368 3 0.51412223237388632
		2 0 0.52933548303438771 3 0.47066451696561229
		2 0 0.38240635395050049 3 0.61759364604949951
		2 0 0.31486991986244678 3 0.68513008013755317
		2 0 0.32109558582305908 3 0.67890441417694092
		2 0 0.25729763507843018 3 0.74270236492156982
		2 0 0.25008010864257812 3 0.74991989135742188
		2 0 0.26382849406684916 3 0.73617150593315084
		2 0 0.21080338954925537 3 0.78919661045074463
		2 0 0.20318913459777832 3 0.79681086540222168
		2 0 0.2225223183631897 3 0.7774776816368103
		2 0 0.17836271492187253 3 0.8216372850781275
		2 0 0.16978713364043432 3 0.8302128663595657
		3 0 0.18554971054079269 2 0.0043335623185514083 3 0.81011672714065586
		3 0 0.13907071718153988 2 0.0030365453065385305 3 0.85789273751192163
		3 0 0.10046540125857739 2 0.0014648660908276878 3 0.89806973265059487
		3 0 0.098649575617283755 2 0.0072938124139759752 3 0.89405661196874031
		3 0 0.066361487854283946 2 0.002975509311423187 3 0.93066300283429282
		2 0 0.045181964770979258 3 0.95481803522902076
		2 0 0.0605325382789213 3 0.93946746172107876
		2 0 0.075288011501908128 3 0.92471198849809189
		2 0 0.074952318147535349 3 0.92504768185246466
		2 0 0.095292588428573563 3 0.90470741157142642
		2 0 0.11985961615725493 3 0.88014038384274507
		2 0 0.15239185094833374 3 0.84760814905166626
		2 0 0.16192873829815571 3 0.83807126170184432
		2 0 0.19478141061635929 3 0.80521858938364077
		2 0 0.013870451042654998 3 0.98612954895734495
		2 0 0.015991454854655331 3 0.98400854514534464
		2 0 0.010208285651362633 3 0.98979171434863733
		2 0 0.0084382387954905734 3 0.99156176120450945
		2 0 0.0098725876735315 3 0.9901274123264685
		2 0 0.0084534985078605976 3 0.99154650149213941
		2 0 0.010574502126235086 3 0.98942549787376488
		2 0 0.0086671243222991561 3 0.9913328756777009
		1 0 1
		1 0 1
		2 0 0.9986266880583945 3 0.0013733119416055096
		1 0 1
		2 0 0.99195849525943958 3 0.0080415047405604095
		3 0 0.95748836292530037 2 0.0043030441959078826 3 0.038208592878791747
		3 0 0.96063172280435416 2 0.0064545664575627083 3 0.0329137107380831
		3 0 0.90145723752504348 2 0.014602883514907907 3 0.083939878960048606
		3 0 0.82122529164869551 2 0.022964827887451855 3 0.15580988046385258
		3 0 0.82343785881238984 2 0.023300526359856716 3 0.15326161482775341
		3 0 0.72979323968599374 2 0.029266804020601452 3 0.24093995629340476
		3 0 0.63993286132912541 2 0.03031967535138614 3 0.3297474633194884
		3 0 0.64461737991239387 2 0.017425803500089428 3 0.3379568165875167
		3 0 0.56665903118752303 2 0.015884641498756999 3 0.41745632731371995
		3 0 0.50893415063298431 2 0.014282444784616851 3 0.47678340458239887
		3 0 0.56986343329899536 2 0.0103761347907024 3 0.41976043191030221
		3 0 0.51023118785173394 2 0.0089570459256098859 3 0.4808117662226562
		3 0 0.47867552694204707 2 0.0080415049802159324 3 0.51328296807773699
		3 0 0.44727245389737613 2 0.0013427939391023847 3 0.55138475216352145
		3 0 0.39847408862363309 2 0.001419089005334471 3 0.60010682237103241
		3 0 0.34125277392071374 2 0.0019684138237572243 3 0.65677881225552903
		2 0 0.33437095088872165 3 0.66562904911127829
		2 0 0.27446403281497855 3 0.72553596718502145
		2 0 0.22125582726680976 3 0.7787441727331903
		2 0 0.2284580699068883 3 0.77154193009311167
		2 0 0.18031586437946759 3 0.81968413562053244
		2 0 0.13719385862350464 3 0.86280614137649536
		2 0 0.146303500345245 3 0.85369649965475503
		2 0 0.10975814528943489 3 0.89024185471056505
		2 0 0.080262454755975446 3 0.91973754524402451
		3 0 0.066056303372344458 2 0.012497139105120958 3 0.92144655752253457
		3 0 0.048004884451645927 2 0.0063324943420756397 3 0.94566262120627842
		3 0 0.068039977327733814 2 0.044235904593689451 3 0.88772411807857676
		3 0 0.049942781030279118 2 0.027130540864624693 3 0.92292667810509621
		3 0 0.071442736046232705 2 0.14132906075331389 3 0.78722820320045339
		3 0 0.053040360157198464 2 0.10994125362376224 3 0.83701838621903935
		3 0 0.076386658060948312 2 0.29997711479732053 3 0.62363622714173117
		3 0 0.057602807021099225 2 0.26367589438444533 3 0.6787212985944554
		3 0 0.043640804358586749 2 0.22040132098647433 3 0.73595787465493889
		3 0 0.033417258785112862 2 0.18045319818466751 3 0.78612954303021965
		3 0 0.059571220583152465 2 0.43678950612560652 3 0.50363927329124103
		3 0 0.046234835455955962 2 0.39070725877628393 3 0.56305790576776016
		3 0 0.036072328149194595 2 0.3390096971540198 3 0.62491797469678556
		3 0 0.077470054981036748 2 0.47197680610470161 3 0.45055313891426163
		3 0 0.10167086427422954 2 0.32260624535698429 3 0.57572289036878621
		3 0 0.10209811707060301 2 0.49108109975787473 3 0.40682078317152226
		3 0 0.13510337471961975 2 0.32985427975654602 3 0.53504234552383423
		3 0 0.13553063773409482 2 0.49069962636678854 3 0.37376973589911661
		3 0 0.17750820517539978 2 0.32228580117225647 3 0.50020599365234375
		3 0 0.17935454845428467 2 0.46964216232299805 3 0.35100328922271729
		3 0 0.22887006402015686 2 0.30092316865921021 3 0.47020676732063293
		3 0 0.23434805870056152 2 0.42905318737030029 3 0.33659875392913818
		3 0 0.28776989244728962 2 0.26843670810570441 3 0.44379339944700597
		3 0 0.29805448651313782 2 0.37491416931152344 3 0.32703134417533875
		3 0 0.35117113590240479 2 0.23057907819747925 3 0.41824978590011597
		3 0 0.36433966862143075 2 0.31578545821352427 3 0.31987487316504498
		3 0 0.41391622403388884 2 0.19388113627014852 3 0.3922026396959627
		3 0 0.42618448812319304 2 0.26250094957652537 3 0.31131456230028159
		3 0 0.47107652531678268 2 0.16302739326696683 3 0.36589608141625046
		3 0 0.47849240899085999 2 0.22034028172492981 3 0.30116730928421021
		3 0 0.51541924476623535 2 0.1423971951007843 3 0.34218356013298035
		3 0 0.51667046546936035 2 0.19102770090103149 3 0.29230183362960815
		3 0 0.54265660047531128 2 0.13232624530792236 3 0.32501715421676636
		3 0 0.54074920835343621 2 0.17355612437594309 3 0.28569466727062071
		3 0 0.56749827092512151 2 0.12442206684069385 3 0.30807966223418459
		3 0 0.56517891391578579 2 0.16003661870847288 3 0.27478446737574136
		3 0 0.61432821016258155 2 0.11264210278274195 3 0.27302968705467645
		3 0 0.61184101385115064 2 0.14160372105831323 3 0.2465552650905361
		3 0 0.68352788177484369 2 0.095017931647465137 3 0.22145418657769123
		3 0 0.68087280811179884 2 0.117280842621339 3 0.20184634926686212
		3 0 0.60778211641636315 2 0.088990612492105173 3 0.30322727109153164
		3 0 0.67798887167895872 2 0.076829170953575429 3 0.24518195736746584
		3 0 0.59400319610533714 2 0.07061875558928582 3 0.33537804830537699
		3 0 0.66698710371214998 2 0.062333101643876315 3 0.27067979464397368
		3 0 0.58123140228022485 2 0.054123750609373661 3 0.36464484711040152
		3 0 0.65888457017649926 2 0.048310062699540045 3 0.29280536712396071
		3 0 0.74795146468173257 2 0.039444574105245787 3 0.21260396121302161
		3 0 0.8608377216334574 2 0.0021057450791070981 3 0.13705653328743553
		3 0 0.93670557751737038 2 0.0010681315190905934 3 0.062226290963538988
		2 0 0.9844052791595459 3 0.015594720840454102
		2 0 0.99809262231886908 3 0.00190737768113096
		1 0 1
		2 0 0.99841306176153977 3 0.0015869382384602034
		1 0 1
		2 0 0.99818417644502666 3 0.0018158235549733501
		1 0 1
		2 0 0.99717708090310286 3 0.0028229190968971831
		1 0 1
		2 0 0.99676508732551328 3 0.0032349126744866739
		1 0 1
		2 0 0.99653620200686854 3 0.0034637979931314805
		1 0 1
		3 0 0.9944151981301439 2 0.0010376134621590653 3 0.0045471884076970807
		1 0 1
		3 0 0.99357595164687651 2 0.0011139086218005243 3 0.0053101397313230474
		1 0 1
		1 0 1
		3 0 0.96284428038464187 2 0.006393530590645455 3 0.030762189024712758
		3 0 0.9033493517403407 2 0.014785992174412952 3 0.081864656085246415
		3 0 0.91299305900849215 2 0.0088349737690812408 3 0.0781719672224266
		3 0 0.8331120703344651 2 0.013900969332839951 3 0.15298696033269496
		3 0 0.73775845216394631 2 0.017105363181938504 3 0.24513618465411524
		3 0 0.83862059293122249 2 0.0095826656328750273 3 0.15179674143590252
		3 0 0.74264133045695846 2 0.011657892737219011 3 0.24570077680582253
		3 0 0.6486152404466502 2 0.011764706101487665 3 0.33962005345186214
		3 0 0.57650110958139933 2 0.0024414434119521301 3 0.42105744700664854
		3 0 0.51555657422791001 2 0.0019073777379752447 3 0.48253604803411482
		3 0 0.4802166703290926 2 0.0015869382384602034 3 0.51819639143244722
		2 0 0.47928588030594232 3 0.52071411969405768
		2 0 0.44486153125762939 3 0.55513846874237061
		2 0 0.39359122514724731 3 0.60640877485275269
		2 0 0.39731441132171186 3 0.60268558867828814
		2 0 0.33986419439315796 3 0.66013580560684204
		2 0 0.28172731399536133 3 0.71827268600463867
		3 0 0.29277484934201697 2 0.0015106431326005444 3 0.70571450752538256
		3 0 0.23932250445867667 2 0.0012817578712547781 3 0.75939573767006852
		2 0 0.19037156090694013 3 0.80962843909305993
		3 0 0.1201037624486071 2 0.027771420983757233 3 0.85212481656763561
		3 0 0.089799343536056467 2 0.0202334632698432 3 0.88996719319410034
		3 0 0.12234684353351988 2 0.07539482583243011 3 0.80225833063405005
		3 0 0.091752498316550649 2 0.06128023123800496 3 0.8469672704454444
		3 0 0.12774853217976492 2 0.1819027933194817 3 0.69034867450075332
		3 0 0.095857173204421997 2 0.16636911034584045 3 0.73777371644973755
		3 0 0.16002135991986513 2 0.084031430362718387 3 0.75594720971741647
		3 0 0.16754406940257652 2 0.18641947487621716 3 0.64603645572120627
		3 0 0.20572213215463961 2 0.088761729336925471 3 0.70551613850843498
		3 0 0.21515221044874819 2 0.18146029655517032 3 0.60338749299608152
		3 0 0.25941863849325952 2 0.091157399797122174 3 0.64942396170961825
		3 0 0.27064928815736305 2 0.1693598802292329 3 0.55999083161340402
		3 0 0.31969177008364119 2 0.091142138291698579 3 0.58916609162466027
		3 0 0.3326771805781546 2 0.15345997879713805 3 0.51386284062470733
		3 0 0.38150606127837394 2 0.086884872419906736 3 0.53160906630171934
		3 0 0.3964141309261322 2 0.13496604561805725 3 0.46861982345581055
		3 0 0.44013122707898678 2 0.080796519237678929 3 0.47907225368333428
		3 0 0.45661097764968872 2 0.11714351177215576 3 0.42624551057815552
		3 0 0.4875867926509172 2 0.076722360575777582 3 0.43569084677330516
		3 0 0.50475317615831772 2 0.10513465929876759 3 0.39011216454291464
		3 0 0.51668573195764023 2 0.075059131906317647 3 0.40825513613604214
		3 0 0.53392843800996426 2 0.099534598006767089 3 0.36653696398326863
		3 0 0.54331273650098943 2 0.07333485891423909 3 0.38335240458477149
		3 0 0.55967038869857788 2 0.095567256212234497 3 0.34476235508918762
		3 0 0.49868009423241194 2 0.055481803705576878 3 0.44583810206201119
		3 0 0.52745860225567298 2 0.055466543263198324 3 0.41707485448112874
		3 0 0.57885099589440125 2 0.0026245518169510998 3 0.41852445228864765;
	setAttr ".wl[1744:1806].w"
		3 0 0.66657512355736503 2 0.0029602502017802295 3 0.33046462624085476
		3 0 0.76433967494032329 2 0.0028534370548201756 3 0.23280688800485655
		2 0 0.76470588498255787 3 0.23529411501744218
		2 0 0.86150911863121038 3 0.13849088136878962
		2 0 0.93763637892021379 3 0.0623636210797862
		2 0 0.9845578698009938 3 0.015442130199006192
		2 0 0.9358663349777534 3 0.064133665022246572
		2 0 0.98326085349666381 3 0.016739146503336133
		3 0 0.92925917345004372 2 0.0015106431551108811 3 0.069230183394845476
		2 0 0.97944609851470443 3 0.020553901485295571
		3 0 0.9179674948827643 2 0.0060883499455140905 3 0.075944155171721595
		3 0 0.9726863501191404 2 0.0023346303491074056 3 0.02497901953175221
		3 0 0.96974135935374761 2 0.0035095750893540576 3 0.026749065556898325
		3 0 0.85148393513063947 2 0.0024109254422765777 3 0.14610513942708397
		3 0 0.75556572490504836 2 0.0029755093557617325 3 0.24145876573918987
		3 0 0.65886931629673662 2 0.0029297321598271706 3 0.33820095154343616
		2 0 0.66324865818023682 3 0.33675134181976318
		2 0 0.57793545722961426 3 0.42206454277038574
		2 0 0.51549553871154785 3 0.48450446128845215
		2 0 0.51447318451186463 3 0.48552681548813537
		2 0 0.4773327112197876 3 0.5226672887802124
		2 0 0.44516670703887939 3 0.55483329296112061
		3 0 0.44542611972767471 2 0.0019531548605309385 3 0.5526207254117943
		3 0 0.40230410195198379 2 0.0017853055128639692 3 0.59591059253515222
		3 0 0.34869918389571453 2 0.0016479743721334933 3 0.64965284173215199
		3 0 0.20250247569756563 2 0.039627678987590065 3 0.75786984531484425
		3 0 0.15724422096179508 2 0.034042876340608583 3 0.80871290269759633
		3 0 0.2549477508107284 2 0.045181963424451785 3 0.6998702857648198
		3 0 0.31265736208590422 2 0.04945449250665479 3 0.63788814540744099
		3 0 0.37132829012727414 2 0.051483939757750112 3 0.5771877701149758
		3 0 0.42600138264898607 2 0.052674146076266352 3 0.52132447127474757
		3 0 0.47011520407836427 2 0.054291597285309495 3 0.47559319863632621
		3 0 0.47505912051985288 2 0.0021362630590714615 3 0.52280461642107567
		3 0 0.51253528655883973 2 0.002304112362193828 3 0.48516060107896641
		2 0 0.57961394130033084 3 0.42038605869966922
		2 0 0.66652933756919686 3 0.33347066243080309
		2 0 0.7617456316947937 3 0.2382543683052063
		2 0 0.85899138450622559 3 0.14100861549377441
		3 0 0.47806516111617847 2 0.017853055082808975 3 0.50408178380101254
		3 0 0.51200122117997349 2 0.018875410956101592 3 0.46912336786392489
		3 0 0.45023272028496308 2 0.01672388821294013 3 0.53304339150209679
		2 0 0.032150759813923242 3 0.96784924018607676
		2 0 0.022262912658283722 3 0.97773708734171627
		3 0 0.92928969254248972 2 0.0067597468874247479 3 0.063950560570085496
		3 0 0.98197909427154162 2 0.0018158236462936955 3 0.016205082082164698
		2 0 0.99778744176831236 3 0.0022125582316876303
		1 0 1
		1 0 1
		1 0 1
		3 0 0.062577249455436468 2 0.0019836729043030145 3 0.93543907764026057
		2 0 0.04496833816076333 3 0.95503166183923671
		3 0 0.7534294626228395 2 0.017441062029288273 3 0.2291294753478722
		3 0 0.84689098202208535 2 0.013000686592419229 3 0.14010833138549547
		3 0 0.15355153388974793 2 0.0068055237675111388 3 0.83964294234274095
		3 0 0.11639581561072079 2 0.0052185854607241042 3 0.87838559892855506
		3 0 0.086427099821659761 2 0.0035553520936523171 3 0.91001754808468793
		3 0 0.30389868816865456 2 0.012573433876011451 3 0.68352787795533398
		3 0 0.35934997642398742 2 0.013748378889821233 3 0.62690164468619136
		3 0 0.41025406466078629 2 0.015045396178409984 3 0.57470053916080377
		3 0 0.5737850037936959 2 0.019943540804403605 3 0.40627145540190046
		3 0 0.65923553705215454 2 0.019562065601348877 3 0.32120239734649658
		3 0 0.24922560874930944 2 0.010803387812250315 3 0.73997100343844024
		3 0 0.19850461203465669 2 0.008712901741930193 3 0.79278248622341319;
	setAttr -s 4 ".pm";
	setAttr ".pm[0]" -type "matrix" 0 -0 -1 -0 0.99799027986901856 -0.063367194090933054 -0 0
		 -0.063367194090933054 -0.99799027986901867 -0 0 -95.559524140488392 8.3529922361861715 -3.4314998759166221e-17 1;
	setAttr ".pm[1]" -type "matrix" 0 -0 -1 -0 0.98220797016103401 0.18779644126591369 -0 -0
		 0.18779644126591374 -0.98220797016103401 0 -0 -98.179537472967525 -16.686798167121658 4.3202194641745812e-16 1;
	setAttr ".pm[2]" -type "matrix" -0.054523910657437967 -0.1460129330800598 -0.98777900693423215 0
		 -0.99851165534365582 0.0092329884397982145 0.053751521535134128 0 0.0012717348352381784 0.98923959448549592 -0.14629903414814568 -0
		 92.857360147214592 -4.8418851905416949 -14.502292380266628 1;
	setAttr ".pm[3]" -type "matrix" -0.05452391065743796 -0.14601293308005972 -0.98777900693423226 -0
		 0.99851165534365627 -0.0092329884397976958 -0.053751521535134204 0 -0.0012717348352376708 -0.98923959448549614 0.14629903414814557 0
		 -92.856783467811482 4.8325715231484505 14.50375024985332 1;
	setAttr ".gm" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1;
	setAttr -s 4 ".ma";
	setAttr -s 4 ".dpf[0:3]"  4 4 4 4;
	setAttr -s 4 ".lw";
	setAttr -s 4 ".lw";
	setAttr ".mi" 5;
	setAttr ".ucm" yes;
	setAttr -s 4 ".ifcl";
	setAttr -s 4 ".ifcl";
createNode dagPose -n "bindPose1";
	rename -uid "AC1A42A2-4485-0C33-E46D-91B3D802342C";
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
connectAttr "Skirt_skinCluster.og[0]" "SkirtShape.i";
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "SkirtShapeOrig.w" "Skirt_skinCluster.ip[0].ig";
connectAttr "SkirtShapeOrig.o" "Skirt_skinCluster.orggeom[0]";
connectAttr "pelvis.wm" "Skirt_skinCluster.ma[0]";
connectAttr "spine_01.wm" "Skirt_skinCluster.ma[1]";
connectAttr "thigh_r.wm" "Skirt_skinCluster.ma[2]";
connectAttr "thigh_l.wm" "Skirt_skinCluster.ma[3]";
connectAttr "pelvis.liw" "Skirt_skinCluster.lw[0]";
connectAttr "spine_01.liw" "Skirt_skinCluster.lw[1]";
connectAttr "thigh_r.liw" "Skirt_skinCluster.lw[2]";
connectAttr "thigh_l.liw" "Skirt_skinCluster.lw[3]";
connectAttr "pelvis.obcc" "Skirt_skinCluster.ifcl[0]";
connectAttr "spine_01.obcc" "Skirt_skinCluster.ifcl[1]";
connectAttr "thigh_r.obcc" "Skirt_skinCluster.ifcl[2]";
connectAttr "thigh_l.obcc" "Skirt_skinCluster.ifcl[3]";
connectAttr "bindPose1.msg" "Skirt_skinCluster.bp";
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
connectAttr "SkirtShape.iog" ":initialShadingGroup.dsm" -na;
// End of MainHero_Skirt.ma
