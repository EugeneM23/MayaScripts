//Maya ASCII 2027 scene
//Name: MainHero_Cape.ma
//Last modified: Thu, Dec 10, 2026 11:11:41 AM
//Codeset: 1252
requires maya "2027";
currentUnit -l centimeter -a degree -t ntsc;
fileInfo "application" "maya";
fileInfo "product" "Maya 2027";
fileInfo "version" "2027";
fileInfo "cutIdentifier" "202607171511-52c21617ee";
fileInfo "osv" "Windows 11 Home v2009 (Build: 26300)";
fileInfo "UUID" "36B80963-425E-9264-AAB8-DC8E0FD6580B";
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
createNode transform -n "MainHero_Cape";
	rename -uid "69F2E361-439B-99B0-FC26-86833225732A";
createNode transform -n "Cape" -p "MainHero_Cape";
	rename -uid "507E686E-40D0-8E1D-1179-11B4E273B5BF";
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
	rename -uid "D562B43F-486E-4EDD-1E9A-D19130F3C570";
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
	rename -uid "8D05A4AA-4DD2-5761-1ADE-89859184CFD2";
	setAttr -k off ".v";
	setAttr ".io" yes;
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 1174 ".uvst[0].uvsp";
	setAttr ".uvst[0].uvsp[0:249]" -type "float2" 0.072004013 0.036654592 0.082303159
		 0.041666567 0.074147403 0.045339108 0.081382729 0.030141711 0.067124307 0.027127206
		 0.073041789 0.020577252 0.08667174 0.016727507 0.078324348 0.010404408 0.091892727
		 0.031489015 0.090677708 0.041035891 0.095287032 0.019043922 0.068068936 0.3901211
		 0.076565392 0.38581407 0.074238405 0.39726633 0.081290819 0.39659745 0.087421432
		 0.38913798 0.087402232 0.39658952 0.086410336 0.37918884 0.078178473 0.3766582 0.1315705
		 0.038637936 0.12623583 0.037640929 0.1302361 0.028991997 0.13633685 0.036333859 0.13188837
		 0.043996036 0.12455469 0.044364274 0.13934763 0.041858077 0.14343628 0.39220524 0.14582905
		 0.40259588 0.1419351 0.40101469 0.15070558 0.39288306 0.16041534 0.40125465 0.15962088
		 0.41201544 0.15479174 0.40828449 0.16400379 0.40878856 0.16351631 0.41619557 0.16812451
		 0.41477096 0.16583365 0.42060709 0.17113221 0.42061484 0.10572375 0.48760837 0.10652365
		 0.48254097 0.11225711 0.4806695 0.11214804 0.48595452 0.099693567 0.48324615 0.098642148
		 0.48823255 0.090773933 0.48851645 0.090934001 0.48399305 0.083216541 0.48845053 0.083657339
		 0.48363245 0.076370671 0.48763585 0.077625893 0.48285115 0.070168942 0.48593521 0.072650194
		 0.48081911 0.06461896 0.48339057 0.067980431 0.47780037 0.059482165 0.4803707 0.063302495
		 0.47479808 0.054819115 0.47674906 0.059093632 0.47203934 0.056429807 0.46901214 0.050928686
		 0.47248757 0.054365482 0.4643532 0.047896434 0.46721888 0.05221856 0.45907331 0.045596261
		 0.46156442 0.050014272 0.45372021 0.043686096 0.4556576 0.048184197 0.4483856 0.042404626
		 0.44943458 0.048083544 0.4429782 0.042185932 0.44275039 0.048184197 0.43715179 0.042977653
		 0.43647587 0.048989549 0.4326607 0.044714116 0.4309777 0.050530724 0.42772424 0.046794459
		 0.42527366 0.052076556 0.4219259 0.049283784 0.41956544 0.055264782 0.41625154 0.051772203
		 0.41405594 0.058110949 0.40979373 0.055385549 0.40795368 0.060978238 0.40411031 0.058199897
		 0.40178442 0.066254199 0.4000231 0.061911963 0.39550138 0.053379837 0.39886844 0.056530122
		 0.39243829 0.060950179 0.38614678 0.05557913 0.38296193 0.051122725 0.38937104 0.058964577
		 0.3762536 0.066570014 0.38021755 0.061499007 0.36942124 0.069740415 0.37307727 0.07147529
		 0.36568952 0.063035861 0.36222589 0.079225011 0.36857873 0.086598136 0.37067366 0.079516523
		 0.36060822 0.072166122 0.3579222 0.086335927 0.3623485 0.093265533 0.36347312 0.093169875
		 0.37206089 0.086013287 0.35382748 0.079590142 0.35231179 0.093045026 0.35482055 0.099957131
		 0.35555482 0.099766731 0.36428761 0.092819855 0.34608406 0.085871398 0.34516191 0.099945322
		 0.34682548 0.10658011 0.34738863 0.10650093 0.35612792 0.099867158 0.33801961 0.092870072
		 0.33706701 0.10661749 0.33874142 0.11346632 0.33939767 0.11339191 0.34786844 0.10639653
		 0.33032775 0.09955395 0.32946849 0.1134711 0.33105409 0.12053759 0.33164644 0.12038434
		 0.339984 0.11333158 0.32275671 0.10595892 0.32201517 0.12059814 0.32332963 0.1277937
		 0.3236506 0.12751706 0.33201993 0.12051475 0.31509233 0.11297759 0.31457609 0.12801522
		 0.31533873 0.13547298 0.31550992 0.13493779 0.3237769 0.12028823 0.30698812 0.12815654
		 0.30720878 0.13598625 0.30744267 0.14381175 0.30771661 0.14290041 0.3157059 0.12824142
		 0.29935873 0.13649145 0.29964459 0.14474662 0.29995 0.15293109 0.30031401 0.15156546
		 0.30801976 0.13701144 0.29215956 0.14568193 0.29241514 0.15427391 0.2926904 0.16268028
		 0.29302084 0.16096973 0.30070174 0.14659475 0.2850526 0.15545747 0.28513753 0.16391779
		 0.28525579 0.17186463 0.28527367 0.17057486 0.29331219 0.15640527 0.27753109 0.1647879
		 0.27730906 0.17279448 0.27706647 0.18073507 0.27705145 0.17961663 0.28542978 0.16552962
		 0.26919824 0.17361233 0.268682 0.18170355 0.2684716 0.18877289 0.27744126 0.18989235
		 0.26873446 0.17448835 0.26017898 0.18271191 0.25976354 0.19102409 0.25985008 0.19838449
		 0.26946616 0.19951567 0.26046133 0.18375732 0.25105882 0.19221605 0.25091988 0.20065752
		 0.25132036 0.20840804 0.26150477 0.20924099 0.25238711 0.19318862 0.24206239 0.20159657
		 0.24208724 0.20942548 0.2423287 0.22020474 0.24698031 0.21932858 0.2539717 0.20206054
		 0.23352325 0.20996852 0.23398173 0.20250702 0.22472072 0.21065322 0.22537404 0.21145052
		 0.21681476 0.20306891 0.21575105 0.21273755 0.20813704 0.20394537 0.20667857 0.2142819
		 0.19921046 0.20511915 0.19746763 0.21607074 0.18992215 0.20641302 0.18815255 0.20757803
		 0.17874008 0.21788481 0.18015856 0.21897461 0.17047507 0.20840077 0.16922104 0.21995218
		 0.16106761 0.20904252 0.15966642 0.22113515 0.15181714 0.20964475 0.15015644 0.22242945
		 0.14243537 0.21011645 0.14063686 0.22369084 0.13286543 0.21022287 0.13113523 0.22462837
		 0.12314397 0.20996343 0.12132585 0.22487874 0.11224389 0.20953828 0.10841912 0.19701748
		 0.10177422 0.20472005 0.10238481 0.20410568 0.109375 0.19714062 0.11044312 0.2053441
		 0.093518019 0.1972422 0.092723906 0.2058526 0.084138155 0.19736068 0.083319545 0.20640288
		 0.074219823 0.19738193 0.07369113 0.19755971 0.064004958 0.20745976 0.063451827 0.19771422
		 0.054481626 0.20835817 0.052048802 0.19726321 0.04522419 0.20663589 0.042434216 0.19692795
		 0.036366761 0.20555164 0.03381753 0.19629109 0.027972996 0.20407262 0.025942206 0.19519094
		 0.020083547 0.20283636 0.019214213 0.19412269 0.0096465349 0.20394969 0.0078312755
		 0.18424401 0.0099084973 0.18554661 0.020848215 0.17276199 0.010167897 0.17417069
		 0.02178055 0.1600904 0.011483729 0.16295078 0.023487449 0.15033577 0.016149163 0.15371941
		 0.026864886 0.14159553 0.021685779 0.14534406 0.031066716 0.14772332 0.038341582
		 0.15605232 0.035192192 0.15779366 0.043520451 0.14918758 0.046177626 0.14061692 0.048975408
		 0.15022729 0.054150105 0.14130765 0.056567788 0.13209276 0.051030755 0.1322501 0.058448613;
	setAttr ".uvst[0].uvsp[250:499]" 0.12376308 0.051667273 0.12336309 0.059348762
		 0.11534024 0.051556885 0.11474075 0.059623063 0.11624251 0.043780386 0.10769879 0.042844176
		 0.10674495 0.051139474 0.10933687 0.034795165 0.11779264 0.036396146 0.12001853 0.025259495
		 0.11181824 0.02357769 0.10068557 0.033042789 0.10355502 0.021450043 0.099136218 0.041833639
		 0.098336659 0.050720155 0.090231009 0.050676465 0.097926199 0.059726417 0.090199545
		 0.060211897 0.082799725 0.051742136 0.082920715 0.061415434 0.074999444 0.05438143
		 0.075190991 0.063462138 0.066599101 0.057561159 0.066701353 0.065956354 0.065983593
		 0.049454987 0.057038628 0.052510977 0.05740568 0.060239017 0.056455035 0.045195937
		 0.064504564 0.041900277 0.055933919 0.035482109 0.061266907 0.033695698 0.04815625
		 0.033737957 0.04757902 0.045753717 0.038185876 0.032968819 0.038057502 0.045591652
		 0.047516085 0.053944945 0.037489701 0.054611266 0.04765809 0.062051296 0.037352011
		 0.063299716 0.047697283 0.070247054 0.037242386 0.071826398 0.047652863 0.078480601
		 0.037142184 0.080179334 0.047599357 0.086760283 0.037058797 0.088488936 0.04744985
		 0.095051289 0.036973707 0.096830189 0.047171291 0.10340393 0.036770351 0.105196 0.046806503
		 0.11167878 0.036522124 0.1133855 0.046328224 0.11979729 0.036164835 0.12133849 0.045853805
		 0.12781066 0.035856731 0.12907207 0.045413129 0.13572013 0.035511713 0.13682562 0.045031302
		 0.14365935 0.035281435 0.14456725 0.044800114 0.15144736 0.035213839 0.15221143 0.044498377
		 0.15919787 0.035107393 0.15978467 0.044147447 0.1668551 0.03487166 0.16700518 0.043816514
		 0.17450416 0.034618661 0.17438817 0.043474674 0.18217826 0.034278866 0.18198639 0.043298017
		 0.18962306 0.033843983 0.18958467 0.024398584 0.18256485 0.024281457 0.18978906 0.033816148
		 0.19670987 0.02435655 0.19682986 0.024685325 0.20415503 0.033952024 0.20393473 0.025021825
		 0.21152067 0.034146968 0.21132469 0.025346056 0.21895206 0.034340557 0.21880269 0.025566904
		 0.2265268 0.03445223 0.22642267 0.025657561 0.23441589 0.034524936 0.23422325 0.026039731
		 0.24262315 0.034696255 0.24220586 0.026563 0.25092649 0.035045817 0.25038093 0.027315862
		 0.25922382 0.035469342 0.25859851 0.028036689 0.26723319 0.035898201 0.26683068 0.028528377
		 0.27533221 0.036410224 0.27507424 0.029179791 0.28335178 0.037171949 0.28312278 0.030145893
		 0.29117137 0.038212463 0.29092491 0.031237872 0.29861856 0.039425202 0.2984817 0.032098431
		 0.30578172 0.040733144 0.30570138 0.032694295 0.3125965 0.041928049 0.31257915 0.03330788
		 0.31920815 0.043101937 0.31935412 0.034084145 0.32592565 0.044013847 0.32629561 0.03490949
		 0.33302474 0.044652425 0.33347404 0.035481267 0.34015679 0.045015171 0.34076369 0.035667695
		 0.34695369 0.04481386 0.34774995 0.035616457 0.35331011 0.043858323 0.3547349 0.04220479
		 0.36178994 0.034380998 0.35973275 0.039185833 0.36838567 0.03188213 0.36602354 0.03532631
		 0.37486053 0.027509674 0.3716411 0.032368358 0.3812623 0.023980515 0.37763846 0.021104133
		 0.38359243 0.029914705 0.38764322 0.018727504 0.38991481 0.027648956 0.39391851 0.017157132
		 0.39714396 0.025909424 0.4005267 0.016283505 0.40505707 0.024902537 0.40826952 0.015766941
		 0.41401434 0.023368748 0.41635096 0.013995487 0.42259121 0.020940656 0.42435479 0.011452879
		 0.43125182 0.01823434 0.43242639 0.0097285733 0.44011688 0.015966432 0.44081724 0.008553436
		 0.44941175 0.014959317 0.44985569 0.0078125 0.45953405 0.015070992 0.45942658 0.0081689944
		 0.47107899 0.016428806 0.4695946 0.011328141 0.48322403 0.019550348 0.48013872 0.017654158
		 0.49583673 0.024999216 0.48992944 0.032906279 0.4980334 0.027712461 0.50470209 0.042344414
		 0.50390875 0.038972031 0.51135087 0.052116431 0.50776547 0.050194904 0.51479143 0.061584666
		 0.51029497 0.060584482 0.51685256 0.070698336 0.51124918 0.070316851 0.5170663 0.079835296
		 0.51067913 0.079637848 0.51610005 0.088812187 0.51486385 0.088345498 0.51000726 0.097133011
		 0.51425868 0.096517146 0.50955373 0.10616954 0.51349002 0.10502893 0.50906885 0.11389349
		 0.50760496 0.11515393 0.51188022 0.19263299 0.41761458 0.19029123 0.40971625 0.19693467
		 0.41644466 0.19532816 0.40888214 0.19350161 0.40107691 0.18784361 0.40177387 0.19075859
		 0.38952899 0.18465661 0.39011669 0.18904123 0.37894917 0.18272442 0.37941122 0.18976456
		 0.37327945 0.18301968 0.37347221 0.18404336 0.36769056 0.19089629 0.36772907 0.18522555
		 0.36145878 0.19200803 0.36186969 0.18645374 0.35473192 0.19352593 0.3556208 0.18791142
		 0.34799242 0.19525614 0.34905958 0.18950519 0.34140861 0.1969517 0.34266365 0.19125324
		 0.33482516 0.19873521 0.33629966 0.19317919 0.32799709 0.20067014 0.32966852 0.19517435
		 0.32086289 0.20254566 0.32261652 0.19711995 0.313317 0.20434335 0.31510675 0.19915429
		 0.30537939 0.20649117 0.30732894 0.20136142 0.29710352 0.20899913 0.29917932 0.20354004
		 0.28853893 0.21157388 0.29058629 0.20556223 0.27972901 0.21411501 0.28158969 0.20719008
		 0.27065873 0.21623079 0.2722038 0.21799988 0.26293814 0.1970669 0.27832854 0.19542712
		 0.28699386 0.18743564 0.28597713 0.19361885 0.29549146 0.18590219 0.29435945 0.17824687
		 0.29367083 0.18420731 0.3025322 0.17664266 0.30168533 0.16890974 0.30114055 0.17475203
		 0.30947948 0.16703287 0.30879742 0.15925224 0.30832893 0.16520981 0.31636739 0.15768732
		 0.31599081 0.150295 0.31584382 0.15631178 0.32375908 0.14921677 0.32383442 0.14208619
		 0.32385588 0.14835028 0.33196723 0.1413949 0.33213079 0.13443792 0.33215964 0.14080949
		 0.34046251 0.13402884 0.34055209 0.12723282 0.34038877 0.13360666 0.34888387 0.12690848
		 0.34874701 0.12016814 0.34838569 0.11989072 0.35702276 0.12649734 0.35731578 0.11322991
		 0.35657263 0.11301429 0.36545086 0.11953161 0.36589152 0.10640891 0.36491346 0.10618874
		 0.37397921 0.11263813 0.37457848 0.099568829 0.37307668 0.099633135 0.38202834 0.10584542
		 0.38266969;
	setAttr ".uvst[0].uvsp[500:749]" 0.093265079 0.3807919 0.093215093 0.38991445
		 0.099144056 0.39007568 0.093154311 0.39638793 0.098779954 0.39640033 0.10521628 0.39637423
		 0.10539555 0.39004523 0.11178052 0.39601302 0.11174611 0.38991606 0.11780617 0.39525473
		 0.1179158 0.38983357 0.12417445 0.39031094 0.12287128 0.39616036 0.12907881 0.39780664
		 0.13037367 0.3912015 0.13578494 0.39926481 0.13680388 0.39204109 0.13738702 0.38359052
		 0.14362998 0.38307369 0.15037771 0.3823365 0.15660965 0.38820106 0.15702558 0.3800782
		 0.14458404 0.37413484 0.1511851 0.37339139 0.1577681 0.37206256 0.16364513 0.37787193
		 0.16426292 0.37055868 0.15198158 0.36475116 0.15855606 0.36390072 0.16500387 0.36288965
		 0.17063574 0.3690784 0.17155108 0.36203599 0.15926065 0.35554886 0.16575775 0.35490692
		 0.17241265 0.35449147 0.17938247 0.35442007 0.17833413 0.36143196 0.16656174 0.34704185
		 0.17339012 0.34700358 0.1806168 0.34736025 0.17470488 0.33977509 0.1820288 0.34048295
		 0.1763425 0.33262908 0.18373527 0.33362627 0.17827085 0.32541418 0.18569712 0.3265785
		 0.18034199 0.3180716 0.18778703 0.31932986 0.18232043 0.31044519 0.18975717 0.31172037
		 0.19171935 0.30373931 0.17277688 0.3170718 0.17084898 0.32450455 0.16353506 0.32392704
		 0.16911593 0.33188152 0.16206831 0.33154672 0.15518209 0.33168191 0.16090451 0.33938277
		 0.15427417 0.33976185 0.14758641 0.34017199 0.15349209 0.34791911 0.14688183 0.34841603
		 0.14026509 0.34876132 0.14618419 0.35680264 0.13963039 0.35719252 0.13307419 0.3573736
		 0.13892841 0.36584842 0.13247913 0.36610055 0.12602009 0.3661108 0.12550625 0.37506533
		 0.13183738 0.37500608 0.11908174 0.37489617 0.12492196 0.38346839 0.11850052 0.38317436
		 0.112116 0.38302183 0.13118982 0.38370204 0.13815953 0.37463337 0.14541723 0.36540312
		 0.15274626 0.35621744 0.16001759 0.34740126 0.16767405 0.33933008 0.17733303 0.3680321
		 0.17640406 0.37434483 0.16994537 0.37591183 0.17640965 0.38064444 0.17025813 0.38271528
		 0.16367082 0.3851186 0.17248195 0.39309782 0.16545169 0.39571041 0.1760736 0.40413058
		 0.16977517 0.40606171 0.17374298 0.41327578 0.17954288 0.41195786 0.18255685 0.41961861
		 0.17687315 0.42022645 0.10490988 0.49331468 0.11212908 0.49172282 0.10441183 0.49894321
		 0.11228403 0.49745917 0.096698239 0.49934405 0.09751188 0.49379551 0.088978618 0.49948263
		 0.089878269 0.49392712 0.081137784 0.49946302 0.082242489 0.49380422 0.073193796
		 0.49892014 0.074807912 0.49309158 0.065432258 0.49733424 0.067784123 0.49144429 0.058070507
		 0.49470305 0.06136461 0.48888826 0.050966516 0.49108809 0.055342715 0.48555768 0.049813192
		 0.48139405 0.044244695 0.48637033 0.044994947 0.47636485 0.038600314 0.48039079 0.041413419
		 0.470321 0.03453346 0.47337425 0.038753565 0.46373045 0.031675592 0.46565461 0.036887363
		 0.45688045 0.029913457 0.45779586 0.035981245 0.44976676 0.029269427 0.44994438 0.036248107
		 0.44263685 0.029852107 0.44225168 0.037681241 0.435866 0.031640261 0.43492627 0.039907228
		 0.42950857 0.034150038 0.42795241 0.042515393 0.42326945 0.036930766 0.42119205 0.045416877
		 0.41721284 0.039674792 0.41463315 0.048183855 0.41142273 0.042063579 0.4082619 0.050703857
		 0.40517557 0.044371136 0.40187329 0.04714141 0.39553034 0.036610279 0.39813447 0.0391463
		 0.39174104 0.042554129 0.38558102 0.046686534 0.37935209 0.05009675 0.37229627 0.052651741
		 0.36565059 0.053982403 0.35856235 0.05458951 0.35098684 0.063691705 0.35452819 0.063550614
		 0.34621888 0.054304019 0.34281337 0.07237538 0.34971964 0.071667962 0.34086657 0.063042559
		 0.33790809 0.079425529 0.34358287 0.07847669 0.33414519 0.070616655 0.33209658 0.085800961
		 0.33588499 0.085392207 0.32722223 0.077657707 0.3256532 0.092565149 0.32846427 0.091602571
		 0.32020962 0.084205367 0.31904685 0.098723941 0.32118177 0.097687401 0.3130517 0.090066284
		 0.31215411 0.105381 0.31387126 0.10453453 0.30593455 0.096571006 0.30518949 0.11241195
		 0.30655688 0.11166635 0.2987321 0.1034388 0.29818606 0.11995264 0.29908216 0.11955103
		 0.29148269 0.11081669 0.29108924 0.12832776 0.29185236 0.12850578 0.28472018 0.11927373
		 0.284289 0.13757867 0.28492403 0.1289451 0.27776611 0.13822623 0.27781081 0.14746167
		 0.27770209 0.13894795 0.27055651 0.14825293 0.27022016 0.15715122 0.26974487 0.14885846
		 0.26250404 0.15774162 0.26174968 0.16624126 0.2609182 0.15818435 0.2535789 0.16685644
		 0.25252467 0.17534664 0.25162232 0.1673037 0.24405968 0.17604826 0.24303365 0.18466468
		 0.24234939 0.17639226 0.23442721 0.18516739 0.23368382 0.19372906 0.23338598 0.18537076
		 0.22476614 0.19405352 0.22448927 0.18560851 0.21559536 0.19443977 0.21536291 0.18593445
		 0.20629752 0.19503324 0.20610225 0.18637535 0.19692326 0.19579008 0.19675046 0.18690021
		 0.18756145 0.19664815 0.18739271 0.1873626 0.17820376 0.19738488 0.17806661 0.18771477
		 0.16877508 0.19793655 0.16862869 0.18794277 0.15925056 0.19830292 0.15911549 0.18805785
		 0.14967442 0.198539 0.14956033 0.18807979 0.14009666 0.19860011 0.14005679 0.1880156
		 0.1304853 0.19846572 0.13050151 0.18801196 0.12056369 0.19894741 0.11890489 0.17848805
		 0.12114191 0.17826924 0.13085836 0.17881718 0.11154735 0.18802103 0.11102343 0.1792091
		 0.10217273 0.18831755 0.10175592 0.17958866 0.092951775 0.18864702 0.092570662 0.17975715
		 0.083811045 0.18867166 0.083302498 0.17950915 0.074775457 0.18838017 0.074020803
		 0.17895396 0.065834045 0.18807831 0.064812124 0.1784182 0.05702281 0.18785645 0.055775762
		 0.17766634 0.048280358 0.18737122 0.046928942 0.17686191 0.0395028 0.18719627 0.038054883
		 0.17573097 0.030694604 0.18667926 0.029314101 0.16506976 0.032579243 0.16681236 0.041293919
		 0.16822594 0.049844921 0.15914442 0.051813245 0.16924772 0.05841434 0.16016154 0.060140908
		 0.15096755 0.062153995;
	setAttr ".uvst[0].uvsp[750:999]" 0.16083157 0.068548203 0.15145412 0.070308924
		 0.14170788 0.064275384 0.14195351 0.072150469 0.13236417 0.066082835 0.13244176 0.073839605
		 0.12319335 0.067202866 0.12313564 0.075149119 0.11436721 0.067857802 0.11417284 0.076127291
		 0.10570614 0.06827563 0.10546337 0.07693398 0.1061375 0.059648633 0.097636849 0.068738639
		 0.097397707 0.077720582 0.090091504 0.069508493 0.0898652 0.078686595 0.08278393
		 0.070751071 0.082515143 0.079930365 0.075114071 0.072495401 0.074848242 0.081471741
		 0.06665352 0.074555516 0.066474706 0.083253145 0.057469871 0.076634169 0.057423972
		 0.08511591 0.057505887 0.068304956 0.066154115 0.09199357 0.057208348 0.093599141
		 0.065740131 0.10063958 0.056841742 0.10199028 0.065258443 0.10917032 0.056389138
		 0.11034924 0.064716324 0.11765283 0.055837698 0.11865473 0.06419839 0.12606341 0.055305339
		 0.12685412 0.063749768 0.13441896 0.054801956 0.13505113 0.063455865 0.14272118 0.054381385
		 0.14309847 0.063226953 0.15097225 0.054114867 0.15108997 0.063003711 0.15917337 0.053815063
		 0.15906429 0.05351685 0.16698039 0.062839329 0.16731262 0.053242717 0.17484343 0.062679827
		 0.17535156 0.05300517 0.18259656 0.062582582 0.18326306 0.052902013 0.19018596 0.062597685
		 0.1910193 0.05292803 0.19759464 0.062604733 0.19859588 0.043311425 0.19693333 0.043363117
		 0.20423543 0.052914169 0.20494175 0.043426849 0.21157193 0.052518368 0.21265614 0.043447636
		 0.21905327 0.052228671 0.22028852 0.043417647 0.22665519 0.052378748 0.22747767 0.043384701
		 0.23440361 0.052348413 0.23496479 0.043421395 0.24227279 0.052172098 0.24279547 0.043531477
		 0.25035179 0.052227199 0.2508539 0.043858211 0.25858384 0.052549042 0.25916392 0.044239014
		 0.26687479 0.052772049 0.26755142 0.044528481 0.27524853 0.052954499 0.27593017 0.045152064
		 0.28338885 0.053441413 0.28414136 0.046334356 0.29124409 0.054556906 0.29205787 0.047750905
		 0.29881644 0.056108985 0.29967487 0.049325936 0.30607224 0.057939176 0.30705595 0.051080119
		 0.31316 0.059798326 0.31443906 0.052553471 0.32035649 0.061212603 0.32202774 0.053489242
		 0.32769072 0.062236879 0.32982445 0.054016031 0.33519626 0.069571711 0.32388067 0.068155155
		 0.31602788 0.076330453 0.31760424 0.074519686 0.30979431 0.066340081 0.30839103 0.08243607
		 0.31109917 0.080504663 0.30331922 0.07252989 0.30211377 0.08846695 0.30431581 0.086884983
		 0.29667902 0.078714244 0.29563248 0.095203303 0.29752296 0.093701087 0.28993368 0.085281551
		 0.28906369 0.10218789 0.29057044 0.10117396 0.28294826 0.092486314 0.28215647 0.11012757
		 0.28368682 0.11031456 0.2766242 0.101297 0.27548492 0.11956115 0.27748668 0.12040876
		 0.27027941 0.11132611 0.269256 0.12961674 0.27065521 0.12140372 0.26279116 0.13046445
		 0.26319623 0.13965391 0.26302683 0.13131432 0.255647 0.14026758 0.25536448 0.14927176
		 0.25460684 0.14070669 0.24740505 0.14952271 0.24647164 0.15841872 0.24528074 0.14970334
		 0.23815799 0.1585281 0.23687798 0.16746081 0.23555076 0.15864058 0.22821605 0.16755977
		 0.22678506 0.17651938 0.22556865 0.16765611 0.21774012 0.17664981 0.21643925 0.16774368
		 0.20847702 0.17680749 0.20715272 0.16783707 0.19907701 0.17702425 0.19775993 0.16793771
		 0.18958396 0.17728111 0.18837065 0.16806588 0.18002284 0.17756774 0.17893445 0.16822447
		 0.17040998 0.17781436 0.16944045 0.16839033 0.16073442 0.1779941 0.15986204 0.16853632
		 0.1509918 0.17810361 0.15021712 0.16869912 0.1412127 0.17817587 0.14053714 0.16891314
		 0.13145131 0.159748 0.13219482 0.15955818 0.14199024 0.15999725 0.12251294 0.16919728
		 0.12176126 0.16031854 0.1130175 0.16956602 0.11220866 0.16066174 0.10373724 0.16996695
		 0.10285288 0.16096756 0.094673276 0.17031153 0.093689561 0.1611657 0.085802019 0.17051353
		 0.084681332 0.16115536 0.077090263 0.17046477 0.075787008 0.17004658 0.067022204
		 0.1516861 0.078623772 0.15168291 0.087138057 0.14206132 0.080273509 0.14205486 0.08861959
		 0.13247129 0.081877887 0.13245562 0.09014982 0.12309282 0.083286226 0.12307657 0.09161514
		 0.11404752 0.084491193 0.11400355 0.09297359 0.10536942 0.085579395 0.10532182 0.094242573
		 0.097213209 0.086648285 0.09710937 0.095487535 0.089600272 0.087772429 0.089354202
		 0.096750319 0.082168981 0.089017212 0.081800669 0.098011136 0.074486747 0.090421021
		 0.074056059 0.099300563 0.081432141 0.10686135 0.073578812 0.10804623 0.081079617
		 0.11562091 0.073086448 0.11666131 0.08087559 0.12438095 0.072661333 0.12525296 0.080827191
		 0.1331408 0.072383225 0.13382018 0.080818899 0.14189345 0.072242014 0.14236927 0.080897398
		 0.15063781 0.072126023 0.15087456 0.072093636 0.15933329 0.081116095 0.15934008 0.072112389
		 0.16765225 0.081355117 0.16788566 0.072125904 0.17585802 0.081599712 0.17628372 0.072206676
		 0.18395996 0.081807606 0.18460792 0.072286315 0.19191003 0.081903368 0.19277436 0.07227575
		 0.19968861 0.081880428 0.20078087 0.072023436 0.2074371 0.081730813 0.20860398 0.062241193
		 0.20634651 0.061244871 0.21465278 0.071223877 0.21553445 0.060854975 0.222247 0.070855342
		 0.22305596 0.061218403 0.22900367 0.070922367 0.23001677 0.061402101 0.23599958 0.070516683
		 0.23743421 0.060980625 0.24375963 0.069836639 0.24516487 0.060974039 0.25180614 0.069500141
		 0.2531029 0.061093774 0.2600956 0.069346771 0.26130515 0.06111116 0.26851672 0.069128424
		 0.26972818 0.061133083 0.27694696 0.068943128 0.27822733 0.061543763 0.28521484 0.069413461
		 0.28648376 0.062713452 0.29317015 0.070750706 0.29441404 0.064396515 0.30083823 0.07717704
		 0.28781962 0.076499954 0.27966022 0.084271826 0.28104401 0.084288411 0.27268159 0.07669206
		 0.27117455 0.092509605 0.27414715 0.093588628 0.26626265 0.085100122 0.26451993 0.10233853
		 0.26789498 0.10364386 0.26025188 0.094897822 0.25845081 0.11248965 0.26174939 0.11371795
		 0.25417072 0.10497316 0.25257587 0.12245866 0.25526404 0.11485516 0.24643052 0.12345078
		 0.24747205;
	setAttr ".uvst[0].uvsp[1000:1173]" 0.13203868 0.24781597 0.12423488 0.23939562
		 0.13262057 0.23959976 0.14105864 0.23915434 0.13305841 0.23117489 0.1413748 0.23064762
		 0.1498867 0.22959507 0.14163609 0.22176778 0.15006858 0.22065443 0.15875305 0.21922755
		 0.15018435 0.21142989 0.15884939 0.21000129 0.15022899 0.2019639 0.15888722 0.20056701
		 0.1502099 0.19232017 0.15891142 0.19097686 0.15021537 0.18251258 0.15895732 0.18129122
		 0.15027545 0.17261785 0.15905832 0.17152262 0.1503827 0.16267979 0.15921202 0.1617074
		 0.1505121 0.15274996 0.15938447 0.15185052 0.1506207 0.14286959 0.14182535 0.14384222
		 0.14183399 0.153687 0.14179981 0.13411522 0.15073238 0.13308156 0.14179036 0.12454385
		 0.15087406 0.12344176 0.14182559 0.11518133 0.15106899 0.11400586 0.14189976 0.10607278
		 0.15130939 0.10481346 0.14199248 0.097221911 0.15152977 0.095863879 0.13244073 0.098671854
		 0.13248049 0.10745591 0.12309826 0.10015744 0.12319902 0.10891593 0.11403651 0.10159665
		 0.11416546 0.11038977 0.10534113 0.10298228 0.10544883 0.11182761 0.097073697 0.10431683
		 0.097130165 0.11319637 0.089144029 0.10561317 0.089025766 0.11446303 0.09725263 0.12214017
		 0.089055538 0.12334621 0.09745644 0.13115329 0.089132331 0.13225865 0.097791009 0.14021802
		 0.089287855 0.14118767 0.098306552 0.14932692 0.089597657 0.15012783 0.098916844
		 0.15845704 0.090055145 0.15906191 0.090542406 0.16788417 0.099503048 0.1675716 0.090936273
		 0.17656803 0.099963836 0.17658406 0.091184385 0.18512571 0.10029476 0.18548489 0.091286182
		 0.19354737 0.10042155 0.19423044 0.091255397 0.20182931 0.10038815 0.20282561 0.091072485
		 0.20991176 0.10020002 0.21120536 0.090718269 0.21776986 0.0998208 0.21935034 0.081430435
		 0.21623111 0.080965221 0.22382152 0.090180002 0.22548598 0.080350496 0.23143768 0.089447245
		 0.23320049 0.079586841 0.23910987 0.088541582 0.24093634 0.078679137 0.2468667 0.087467663
		 0.24871671 0.077803008 0.25474453 0.086251065 0.25656009 0.077189431 0.26283562 0.096223138
		 0.2506721 0.09742213 0.24288857 0.10619238 0.24481791 0.10723289 0.23695481 0.098434471
		 0.2350952 0.11581331 0.2384885 0.11657888 0.23030829 0.10805018 0.22895932 0.12484687
		 0.23105687 0.12528358 0.22242725 0.11708035 0.22190911 0.13341343 0.22238088 0.12554486
		 0.21347696 0.1336295 0.21327573 0.14179628 0.21256083 0.13369994 0.20387512 0.14184785
		 0.20310181 0.13366552 0.19424725 0.14182672 0.19343734 0.13359803 0.18440479 0.14179628
		 0.18356687 0.13350216 0.17445046 0.14178583 0.17359924 0.13339002 0.16450441 0.14181206
		 0.16361213 0.13326256 0.15464413 0.12473646 0.15562248 0.12503137 0.16535485 0.12441847
		 0.14599562 0.13310385 0.14488822 0.12408368 0.13648432 0.13292298 0.1352607 0.12374137
		 0.12710917 0.13274565 0.12578166 0.12342067 0.117908 0.13259229 0.11650568 0.11440982
		 0.11935741 0.11479767 0.12849039 0.10564832 0.12079334 0.10598005 0.12987065 0.11527311
		 0.13777208 0.10648355 0.13904846 0.11574741 0.14715338 0.10704999 0.14830863 0.1162049
		 0.15662688 0.10761393 0.15760398 0.11664455 0.16618258 0.10817139 0.16696644 0.11705148
		 0.17580211 0.10866307 0.17631221 0.11736719 0.18541491 0.10900242 0.18558025 0.10916965
		 0.1947183 0.11752658 0.19487751 0.10915771 0.20364493 0.11752727 0.20415479 0.10897651
		 0.21235794 0.11737391 0.21314704 0.10862003 0.22081834 0.099243008 0.22725314 0.12565188
		 0.20423806 0.12561747 0.19472849 0.12550262 0.18501103 0.12529369 0.17517424 0.034633543
		 0.40471786 0.032794721 0.41167337 0.030432293 0.41887105 0.02772825 0.42621684 0.025078172
		 0.43375576 0.023033043 0.44164574 0.022210652 0.4500041 0.022621449 0.45870042 0.024214314
		 0.46763206 0.027223274 0.47658014 0.031874519 0.48480278 0.038441945 0.49186689 0.046554636
		 0.49714863 0.054905564 0.5009743 0.063290223 0.50361872 0.071781911 0.50501698 0.08026462
		 0.50517148 0.088402636 0.50490487 0.096338451 0.50462788 0.10442774 0.50419754 0.11282514
		 0.5027343 0.18778917 0.41879451 0.18511479 0.41081667 0.18219729 0.40282845 0.17878626
		 0.39130545;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 1167 ".vt";
	setAttr ".vt[0:165]"  15.041055679 55.83545685 -19.85570526 13.23254395 153.68455505 -4.42771912
		 0.20586991 57.91226196 -20.93055725 -9.49294186 155.44749451 -3.98632813 14.6113739 59.18817139 -19.43362427
		 16.92065239 60.30818176 -18.85387802 17.66855621 57.79172134 -19.084545135 19.24431038 55.067825317 -19.30479431
		 17.62209702 53.12640381 -19.94741821 16.21347809 50.1089859 -20.53958893 13.68571663 51.88686752 -20.64921951
		 11.94758987 56.14651489 -20.2052002 12.17701149 58.9439621 -19.79536057 11.11819077 52.48432541 -20.80170059
		 10.88774586 155.36480713 -1.75621033 12.92203617 154.45274353 -1.10966492 15.20468903 152.85223389 -2.47903442
		 9.66174126 155.41345215 -4.27313232 8.6774683 155.46511841 -2.32496643 13.11455727 152.35873413 -6.7587738
		 10.3933754 153.77909851 -6.4942627 1.78777575 57.66812134 -20.88625336 0.70370525 55.087806702 -21.11582184
		 -1.17390609 57.18622589 -20.99720383 0.052867055 59.48106384 -20.76409912 2.20723438 59.65493011 -20.65011597
		 -2.12077427 58.770504 -20.78731155 -11.45892906 154.44091797 -4.98022461 -12.092823982 154.88105774 -1.014801025
		 -9.52715588 155.53314209 0.60473633 -12.62298393 154.31378174 1.30760193 -10.9298563 154.92631531 1.96748352
		 -13.41323853 153.2716217 2.93496704 -11.50811291 153.93330383 3.20915222 -13.65840721 152.49986267 4.66722107
		 -11.68979645 153.36288452 4.52429199 -13.1926012 151.61097717 6.39784241 -11.67830563 152.67724609 6.11219788
		 -12.48212528 150.35900879 7.92205811 -10.77170563 151.74220276 7.73080444 -11.19694042 149.20526123 9.61347961
		 -9.57055187 150.50392151 9.70022583 -9.63122368 148.26863098 11.20031738 -8.24249172 149.61631775 11.26486206
		 -8.050445557 147.38803101 12.44044495 -7.17390871 148.50183105 12.19598389 -6.44897127 146.60653687 13.32647705
		 -5.68613958 147.97412109 12.83604431 -4.78610516 145.99008179 13.92205811 -4.063556194 147.56871033 13.21554565
		 -3.10846615 145.49604797 14.39044189 -2.47644997 147.13941956 13.58531189 -1.38840318 145.16377258 14.71424866
		 -1.055621386 146.74514771 13.88334656 0.8407886 145.018966675 14.81687927 0.77368855 146.65934753 13.94622803
		 2.65610027 145.096939087 14.63426208 2.26073766 146.86778259 13.73867798 4.44581318 145.31524658 14.1975708
		 3.92316294 147.070617676 13.32798767 6.22565031 145.57577515 13.55892944 5.62385941 147.22192383 12.83023071
		 8.027434349 145.98271179 12.81700134 7.30775309 147.44624329 12.32489014 9.90691853 146.60736084 11.93862915
		 8.78498363 147.9596405 11.54656982 11.76794815 147.26416016 10.95498657 10.57743263 148.34024048 10.56509399
		 12.84126663 148.031234741 9.7273407 11.62242508 148.82884216 9.64425659 13.79561901 148.95140076 8.4551239
		 12.43693829 149.36038208 8.3809967 14.67743492 150.037567139 7.1963501 13.55961418 150.26435852 7.23521423
		 15.38958454 150.82310486 5.67170715 13.99155235 151.487854 5.84451294 15.59315395 151.58825684 3.74497986
		 14.60975266 151.91416931 3.82844543 15.96758842 151.81842041 1.74363708 14.95166588 152.29212952 1.9954071
		 16.12163353 152.29875183 -0.35224915 14.64096642 153.41203308 0.44065857 17.477211 150.89581299 1.50624084
		 17.61889267 151.11405945 -0.60073853 17.25902367 151.35163879 -2.80903625 19.23580742 150.23286438 -0.76931763
		 18.96526718 150.55218506 -3.073242188 18.56612015 150.10594177 -5.22479248 16.27888489 151.53167725 -4.96281433
		 18.045171738 149.24980164 -6.9657135 15.61964798 150.80967712 -6.86357117 17.62002182 148.018432617 -8.35542297
		 15.13727379 149.61505127 -8.36669922 12.80351543 150.90872192 -8.36166382 10.46583271 151.95500183 -8.17425537
		 14.85901928 148.10620117 -9.50337219 12.67400742 149.24232483 -9.61152649 10.58481503 149.96214294 -9.63893127
		 8.42614937 150.35713196 -9.50248718 8.3945322 152.41384888 -8.16986084 12.63082504 147.28045654 -10.66033936
		 10.68263721 147.85861206 -10.72454834 8.52725315 148.20227051 -10.65525818 6.41212463 148.3296051 -10.55897522
		 6.41988897 150.48242188 -9.38339233 10.76055336 145.62846375 -11.73747253 8.64022255 145.91418457 -11.74043274
		 6.48523474 146.18017578 -11.63922119 4.47678661 146.22683716 -11.4382019 4.43083 148.53088379 -10.39768982
		 8.66595173 143.44952393 -12.52052307 6.56719875 143.77716064 -12.46632385 4.52943373 143.90437317 -12.31829834
		 2.47434545 144.0069732666 -12.19749451 2.4266603 146.23573303 -11.2414093 6.70564556 141.37051392 -12.94914246
		 4.64878225 141.58854675 -12.97789001 2.53226233 141.7600708 -12.99911499 0.44978076 141.87055969 -13.00090026855
		 0.42068556 144.10360718 -12.16532898 4.7542963 139.22259521 -13.43544006 2.63408637 139.44021606 -13.50177002
		 0.50688875 139.55265808 -13.54647827 -1.50213194 139.54406738 -13.58175659 -1.58549881 141.90649414 -13.051300049
		 2.65952754 137.089553833 -13.86280823 0.44619823 137.21266174 -13.89724731 -1.35216713 137.14707947 -13.9125061
		 -3.55853319 137.068405151 -13.94085693 -3.60330725 139.46865845 -13.60791016 0.54803467 134.91371155 -14.114151
		 -1.23509228 134.80949402 -14.11244202 -3.61529136 134.82815552 -14.14726257 -5.94185591 134.76130676 -14.18028259
		 -5.78877115 137.020599365 -13.97608948 -1.53629386 132.83201599 -14.29066467 -3.66661692 132.68795776 -14.30807495
		 -6.11471128 132.61035156 -14.34469604 -8.52569294 132.52676392 -14.34197998 -8.23539829 134.67893982 -14.16355896
		 -3.7486341 130.6973114 -14.4443512 -6.3108325 130.58067322 -14.4747467 -8.83707047 130.45942688 -14.47792053
		 -11.49653053 130.13894653 -14.33258057 -10.88304043 132.0076446533 -14.18115234 -6.53189039 128.63552856 -14.57914734
		 -9.28106499 128.31581116 -14.53166199 -11.77721214 128.094345093 -14.51701355 -14.12329102 127.88394165 -14.44551086
		 -13.83073521 130.011459351 -14.22679138 -9.48049927 126.34620667 -14.67776489 -11.94822979 126.056289673 -14.67015076
		 -14.30642605 125.76763153 -14.60805511 -16.64504433 125.568367 -14.45079803 -16.4054451 127.73904419 -14.23077393
		 -12.079944611 123.94723511 -14.79614258 -14.4552803 123.59952545 -14.73813629 -16.83528709 123.39067078 -14.61351013
		 -19.23865128 123.6288681 -14.39582062 -19.0067539215 125.49625397 -14.16423798 -14.61965942 121.36023712 -14.83683014
		 -17.032245636 121.30545807 -14.74250031 -19.4715519 121.22292328 -14.5256424 -21.95411301 121.27664948 -14.1609726
		 -21.72266579 123.70079803 -14.0053634644 -17.24152374 118.9535141 -14.80452728;
	setAttr ".vt[166:331]" -19.71975327 118.79608154 -14.59631348 -22.18637848 118.67157745 -14.23711395
		 -24.68473625 118.81234741 -13.78063202 -24.55337334 121.18153381 -13.68128967 -19.90326309 116.36694336 -14.60289001
		 -22.35444641 116.19339752 -14.25603485 -24.6137619 116.23565674 -13.89126587 -27.73740578 117.20483398 -13.059936523
		 -27.58769798 119.20111847 -13.090660095 -22.39196205 113.94116211 -14.27088928 -24.6877327 113.99499512 -13.87496948
		 -22.42736626 111.53507996 -14.29889679 -24.79323387 111.60211182 -13.85131836 -22.49628067 108.89505005 -14.31880188
		 -24.9301033 109.078514099 -13.82706451 -22.65518761 106.21772003 -14.33982086 -25.2106514 106.51118469 -13.81001282
		 -22.89952469 103.49355316 -14.37007904 -25.56445313 103.86416626 -13.80921173 -23.17856216 100.73613739 -14.42726135
		 -25.98621941 101.10507965 -13.83022308 -23.42062378 97.9520874 -14.52558899 -26.40553665 98.20327759 -13.87002563
		 -23.55926704 95.14131165 -14.65464783 -26.60222244 95.33340454 -13.91026306 -23.64038467 92.32209015 -14.795784
		 -26.76582336 92.5451889 -13.9638443 -23.71159363 89.51779938 -14.96466064 -26.99210358 89.79946136 -14.034057617
		 -23.74766922 86.71494293 -15.1750412 -27.24669647 87.012672424 -14.11880493 -23.67987633 83.92575836 -15.43408966
		 -27.48357964 84.17036438 -14.2179718 -23.50535774 81.055641174 -15.75360107 -27.61196136 81.28817749 -14.3302536
		 -23.23565865 77.28240967 -16.19236755 -27.49131393 78.071716309 -14.45414734 -21.77334976 77.68662262 -16.77458954
		 -19.75268936 78.098739624 -17.024093628 -19.64515686 75.56537628 -17.37207031 -21.89682961 75.63124084 -17.037384033
		 -19.62940216 72.91293335 -17.70906067 -22.00045585632 73.024543762 -17.35392761 -19.57198334 70.15489197 -18.034042358
		 -22.054208755 70.26347351 -17.64151001 -19.47646141 67.33023071 -18.34368134 -22.10193634 67.33822632 -17.885849
		 -19.4216938 64.48644257 -18.64130402 -22.26093864 64.14804077 -18.029502869 -19.3600502 61.69168091 -18.93276978
		 -22.37099838 60.77783966 -18.24942017 -19.13837242 58.99217224 -19.30860901 -21.79236984 58.00046539307 -18.77257156
		 -18.96347618 56.4149704 -19.71624756 -21.41381454 55.51078796 -19.25754166 -18.69964218 53.97571945 -20.10306168
		 -20.91689682 53.23970413 -19.69472885 -18.30252457 51.69028473 -20.48010254 -20.47942543 51.28945541 -19.98091507
		 -17.89015961 48.66184616 -20.96498489 -20.60100555 47.9193306 -20.077907562 -15.48724937 52.051914215 -20.76836777
		 -14.99736786 48.87768555 -21.25992584 -12.15316582 52.46974945 -20.96395111 -11.6231041 49.099910736 -21.47880936
		 -8.87152481 53.11014175 -21.1041069 -7.91069746 49.64891815 -21.68562317 -6.19211054 54.2134552 -21.14052582
		 -5.084143162 51.12372971 -21.59588242 -3.77133417 55.54303741 -21.10707855 -2.56502914 52.83214951 -21.38159561
		 -6.9646306 56.61761475 -20.78247452 -4.54825592 57.64167786 -20.80551147 -7.56656694 59.035747528 -20.48292923
		 -5.063292027 59.91749573 -20.51090622 -2.57148743 60.83821106 -20.51232147 -5.45429897 62.23651123 -20.19968033
		 -2.85607338 63.047119141 -20.1918869 -0.21233582 63.70306396 -20.19189835 -0.084952831 61.5394516 -20.51210022
		 2.39241266 64.052940369 -20.095352173 2.35931587 61.80226517 -20.39343643 4.92024708 64.20319366 -19.91025543
		 4.83401012 61.83838272 -20.21656418 4.65644741 59.55241394 -20.49205017 7.35919714 61.78371811 -20.010860443
		 7.17474651 59.34619904 -20.30636215 6.79043102 56.97718048 -20.62971878 4.28595066 57.37567902 -20.76623535
		 6.19393444 53.66820526 -21.041725159 3.75548124 54.082481384 -21.066242218 9.35131264 56.53315735 -20.44690323
		 8.65593529 53.12041473 -20.9622345 9.6948185 59.11520767 -20.074306488 9.82354736 61.72293854 -19.75476837
		 12.18896675 61.76712036 -19.45108414 9.84181213 64.36323547 -19.45026398 12.089092255 64.55867767 -19.14582062
		 14.19119263 64.95774841 -18.79238129 14.33805275 62.12875366 -19.097248077 16.40162277 65.59836578 -18.31467438
		 16.55992126 62.94446564 -18.58940887 18.81308365 66.36515045 -17.70980072 18.92946243 63.91103363 -17.94035721
		 19.20489693 61.54811096 -18.17016983 21.4891758 64.71148682 -17.084960938 21.6700325 62.45484161 -17.27372742
		 21.95154572 60.33255768 -17.53321457 19.74469948 59.361763 -18.3928299 22.26191902 57.50566483 -17.92437363
		 20.85115433 57.030807495 -18.69300842 24.13737869 60.41372681 -16.095233917 23.95051575 56.88528061 -16.38908768
		 26.41898918 60.27190399 -14.46398163 26.28283501 56.54558563 -14.60875702 24.12893486 62.8224411 -15.91991425
		 26.64717865 62.9464035 -14.36800766 24.038093567 65.20648956 -15.7565155 26.69950867 65.52619934 -14.28382874
		 23.98419952 67.6199646 -15.62481689 26.72940636 68.057106018 -14.21876526 23.95689964 70.047073364 -15.51719666
		 26.75186539 70.53551483 -14.18068695 23.92658424 72.48883057 -15.422966 26.76292801 72.99972534 -14.16249847
		 23.93401146 74.93579865 -15.37060547 26.77099609 75.47147369 -14.16540527 23.98060036 77.40159607 -15.33808136
		 26.8111763 77.94786072 -14.17942047 24.052524567 79.84434509 -15.31842041 26.86162186 80.36895752 -14.19908905
		 24.15975952 82.24053192 -15.30536652 26.94292068 82.71704102 -14.21471405 24.2608223 84.60527802 -15.27947235
		 27.0054283142 84.99780273 -14.21941376 24.34832382 86.93850708 -15.23919678 27.073635101 87.28240204 -14.20276642
		 24.40975571 89.27931213 -15.16820526 27.1011467 89.56167603 -14.16351318 24.4119091 91.572258 -15.048927307
		 27.073059082 91.81084442 -14.10134888 24.43367577 93.85287476 -14.91368866 27.054439545 94.039054871 -14.025787354
		 24.4662075 96.10450745 -14.76007843 27.078077316 96.16474152 -13.95489502 24.48556709 98.35144043 -14.58521271
		 27.10293579 98.33901978 -13.88750458 24.5060997 100.60464478 -14.40979767 27.14710236 100.57715607 -13.83669281
		 24.48725319 102.79203796 -14.280159 27.19573784 102.81096649 -13.66784668 29.85798645 102.88922119 -12.7599411
		 29.839077 100.75811005 -12.75223541 27.15207481 104.90727234 -13.61306 29.80737114 104.96451569 -12.7713623
		 27.055620193 107.031356812 -13.56614685 29.67038727 107.12109375 -12.78125763 26.94271278 109.20330048 -13.54412079
		 29.52424622 109.28708649 -12.78974152 26.82701683 111.39977264 -13.52218628 29.37710762 111.46956635 -12.79532623
		 26.73411751 113.53271484 -13.49449158 29.25937271 113.57155609 -12.79116821 26.65325356 115.59868622 -13.45156097
		 29.17681313 115.66480255 -12.76291656 26.54162407 117.67823029 -13.3864975;
	setAttr ".vt[332:497]" 29.008140564 117.78620911 -12.72219849 26.36384392 119.86540222 -13.29518127
		 28.79838371 119.99229431 -12.66629028 26.16392899 122.024429321 -13.14271545 28.50367355 122.1704483 -12.57912445
		 25.95948029 124.067985535 -12.92591095 28.22616005 124.14285278 -12.42341614 25.72795105 126.08997345 -12.66611481
		 28.008392334 126.13584137 -12.19657135 25.41732979 128.086013794 -12.34855652 27.73724937 128.12664795 -11.90579224
		 25.025571823 130.04788208 -12.0085144043 27.37313652 130.073242188 -11.58493042 24.6320343 131.26538086 -11.79406738
		 27.035116196 131.19729614 -11.47364807 24.13364983 133.27616882 -11.34844971 26.70261955 133.062515259 -11.048278809
		 23.71098137 135.069396973 -10.93696594 26.41744804 134.81483459 -10.54264832 23.32050133 136.83183289 -10.60844421
		 26.1823101 136.42967224 -10.14533997 23.011356354 138.64541626 -10.23410034 25.91270828 138.032867432 -9.76940918
		 22.78126717 140.38648987 -9.77709961 25.59643364 139.6499176 -9.20051575 22.58091736 142.056396484 -9.37442017
		 25.38967133 141.22389221 -8.69508362 22.69343376 143.37840271 -8.87947083 25.37825012 142.092971802 -8.57211304
		 23.05122757 144.42919922 -8.080307007 25.18617249 143.37008667 -7.35041809 23.34031677 145.76428223 -6.51298523
		 25.27553749 144.46813965 -5.90757751 23.7548542 146.50317383 -4.60519409 25.62928772 145.27256775 -4.22322083
		 24.12535858 146.73709106 -2.46464539 26.28602219 145.50866699 -2.2984314 24.21831703 146.95391846 -0.42834473
		 26.56977654 145.66212463 -0.30618286 24.094806671 147.061660767 1.5643158 26.44234085 145.4364624 1.59843445
		 23.7395134 146.86857605 3.48648071 26.15155411 145.29115295 3.53556824 22.95525742 146.30326843 5.25331116
		 25.21954536 144.72003174 5.38824463 21.65519333 145.54554749 6.98924255 23.83443451 143.91558838 7.069412231
		 20.24671745 144.43899536 8.60908508 22.062139511 142.92195129 8.72874451 18.87880516 142.96813965 10.040237427
		 20.4793148 141.51530457 10.16505432 17.45967865 141.34490967 11.3441925 18.89705849 139.79899597 11.41700745
		 15.81339359 139.7663269 12.57022095 17.046886444 138.25387573 12.60986328 13.10819817 138.91674805 13.93782043
		 14.88295269 136.89376831 13.89403534 9.99358559 138.39512634 15.29460907 11.13373661 136.58540344 15.46063995
		 7.29537106 137.57362366 16.52950287 8.29572964 135.44715881 16.97093964 4.22857428 136.91653442 17.45801544
		 4.84337234 134.58076477 17.96403503 0.91290611 136.69017029 17.69085693 0.71908462 134.12347412 18.2919693
		 -2.45386338 137.081970215 17.50322723 -3.10055828 134.84039307 17.95581055 -5.54031754 138.027770996 16.89608765
		 -6.68468237 136.039352417 17.31912231 -8.23597431 139.23878479 15.93687439 -9.53812981 137.57669067 16.20165253
		 -10.61857128 140.37956238 14.62379456 -12.58473301 138.59541321 14.72264862 -13.20431042 141.29957581 13.041046143
		 -15.029950142 139.7074585 12.94288635 -15.082613945 142.74278259 11.44262695 -16.3878231 141.58322144 11.41891479
		 -16.35766983 144.38095093 9.99684143 -17.62469673 143.51547241 9.93222046 -17.58408737 145.87646484 8.52175903
		 -18.83736801 145.14353943 8.52467346 -18.74289513 147.32336426 6.8034668 -19.95538139 146.67953491 6.63813782
		 -19.53119469 148.73291016 4.69883728 -20.78291512 148.30143738 4.66661072 -19.75374794 149.60281372 2.44833374
		 -21.083961487 148.90800476 2.49653625 -19.72220993 150.09236145 0.066009521 -21.2367382 149.38800049 0.19854736
		 -19.41960526 150.10310364 -3.41960144 -21.069917679 149.37005615 -3.25177002 -19.059257507 149.37854004 -6.38923645
		 -20.85327148 148.79620361 -6.25376892 -19.078304291 148.58604431 -7.73286438 -20.99648476 147.91731262 -7.5537262
		 -19.22428703 147.54386902 -8.87237549 -21.2166214 146.89294434 -8.71821594 -19.33169746 146.14527893 -9.76405334
		 -21.37551308 145.668396 -9.86819458 -19.41446114 144.66500854 -10.30265808 -21.57942581 143.89329529 -10.37214661
		 -19.59892082 143.089614868 -10.64823914 -21.77277374 142.83782959 -10.37588501 -19.8859272 141.57691956 -10.9309082
		 -22.093816757 141.50614929 -10.60609436 -20.36626434 139.91293335 -11.15791321 -22.57450104 139.9621582 -10.75144958
		 -20.8079052 138.020233154 -11.39060974 -23.009645462 138.20951843 -10.91592407 -21.28650093 135.99209595 -11.6787262
		 -23.45502853 136.28852844 -11.21722412 -21.7706089 133.92539978 -12.041671753 -23.89716911 134.271698 -11.6000824
		 -22.28211403 131.74464417 -12.37420654 -24.46185493 132.067428589 -11.88679504 -22.83683968 130.23193359 -12.59126282
		 -25.06712532 130.62982178 -12.037536621 -23.3991642 128.036499023 -12.92170715 -25.7478981 128.43241882 -12.38354492
		 -23.91945839 125.79447174 -13.27390289 -26.42269135 126.16122437 -12.75892639 -24.29193306 123.92405701 -13.52368164
		 -26.94337082 123.79425049 -12.99223328 -27.34019089 121.40899658 -13.079528809 -21.43286514 125.56961823 -13.74167633
		 -21.028333664 127.79468536 -13.41918182 -18.69663429 127.70516968 -13.88148499 -20.58031654 129.98908997 -13.12246704
		 -18.3320713 129.90705872 -13.60801697 -16.092027664 129.92276001 -13.99523926 -17.91456604 131.36766052 -13.34591675
		 -15.69885921 131.65306091 -13.70755005 -13.41836452 131.74790955 -13.9539032 -15.21944714 133.87242126 -13.33895874
		 -12.94849682 133.9989624 -13.6399231 -10.49280739 134.27841187 -13.96742249 -12.39120865 136.41279602 -13.42060852
		 -10.18453312 136.59899902 -13.71099854 -7.98607206 136.90104675 -13.93115234 -9.90747166 138.85610962 -13.42002869
		 -7.79125214 139.16191101 -13.59823608 -5.66831017 139.3237915 -13.6413269 -7.70775986 141.50454712 -13.078460693
		 -5.64674473 141.70072937 -13.12324524 -3.5893724 141.83995056 -13.12068176 -5.59320259 144.0043334961 -12.44761658
		 -3.57512808 144.12799072 -12.37486267 -1.58767366 144.16072083 -12.24082947 -3.56687355 146.30036926 -11.39041138
		 -1.58712137 146.33724976 -11.24769592 0.40443787 146.29512024 -11.18457031 -1.5686003 148.51486206 -10.18060303
		 0.39761478 148.52601624 -10.13044739 2.3948493 148.51013184 -10.20201111 0.38525483 150.37385559 -8.94589233
		 2.36271262 150.42581177 -9.012130737 4.38487577 150.4637146 -9.16801453 2.33563542 152.57920837 -7.79647827
		 4.31913853 152.58329773 -7.8571167 6.37723207 152.576828 -8.061981201 4.13684273 154.25074768 -6.3503418
		 6.00014925003 154.23965454 -6.44445801 8.18216515 154.42948914 -6.6083374 5.8581357 155.39674377 -4.70133972
		 7.57977867 155.35429382 -4.52684021 5.686975 155.90130615 -3.095245361;
	setAttr ".vt[498:663]" 7.23107815 155.83609009 -2.84579468 4.045072556 155.33131409 -4.80070496
		 3.88361645 155.88468933 -3.27064514 2.21176004 155.34310913 -4.95687866 2.032498598 155.90368652 -3.51620483
		 0.42239404 155.37127686 -5.097976685 0.35489798 155.98321533 -3.90281677 -1.40518665 155.33624268 -4.99211121
		 -1.08671093 155.95996094 -3.61875916 -3.21848154 155.33853149 -4.77978516 -2.85611606 155.93818665 -3.14097595
		 -5.10367489 155.4045105 -4.61257935 -4.75654125 155.98397827 -2.75914001 -7.062806606 155.36697388 -4.52435303
		 -6.45693588 156.035583496 -2.20433044 -5.25621557 154.22080994 -6.55561829 -7.28460741 154.2902832 -6.61038208
		 -9.36098671 153.74310303 -6.47270203 -11.43489742 152.84487915 -6.78440857 -7.40533161 152.157547 -8.15155029
		 -9.4236784 151.72891235 -8.1736908 -11.44293022 150.93777466 -8.45391846 -13.35342693 150.020050049 -8.60284424
		 -13.43481922 151.51821899 -7.26046753 -9.40042877 149.72915649 -9.49157715 -11.36712074 149.11218262 -9.63018799
		 -13.29840946 148.43652344 -9.79814148 -15.23730278 147.57092285 -9.78683472 -15.21269798 149.049758911 -8.73486328
		 -11.33133602 147.17504883 -10.62927246 -13.25235558 146.65470886 -10.59220886 -15.23513031 146.011779785 -10.57606506
		 -17.31390762 145.3368988 -10.46632385 -17.24476051 146.72366333 -9.73440552 -13.31296444 144.72264099 -11.30422974
		 -15.31855392 144.25350952 -11.093719482 -17.45141602 143.73707581 -10.86500549 -15.55514717 142.38899231 -11.56434631
		 -17.70691872 142.032516479 -11.25454712 -15.91712666 140.44236755 -12.020812988 -18.079820633 140.17713928 -11.65678406
		 -16.3519783 138.37358093 -12.34724426 -18.62108421 137.98985291 -11.89572144 -16.93946648 136.021530151 -12.57295227
		 -19.12212372 135.85722351 -12.15797424 -17.43345451 133.69345093 -12.94029236 -19.61330986 133.67189026 -12.52078247
		 -20.11529541 131.45643616 -12.91268921 -14.7296629 136.18019104 -13.0089111328 -14.18633652 138.50080872 -12.80168152
		 -12.029509544 138.62652588 -13.15849304 -13.79823685 140.60040283 -12.42095947 -11.72833633 140.82164001 -12.729599
		 -9.6978178 141.10609436 -12.96717834 -11.51007366 142.99159241 -12.16627502 -9.55471611 143.34857178 -12.35374451
		 -7.60241127 143.78048706 -12.43159485 -9.46064854 145.54064941 -11.60791016 -7.51644564 145.98884583 -11.6177063
		 -5.55139923 146.19769287 -11.53071594 -7.44971657 147.98524475 -10.55284119 -5.50470543 148.35726929 -10.48165894
		 -3.54518938 148.46965027 -10.31452942 -5.48217487 150.2900238 -9.3625946 -3.53883862 150.36860657 -9.18577576
		 -1.59423459 150.35623169 -9.0019226074 -3.51642132 152.50939941 -7.9828949 -1.60242665 152.50866699 -7.84750366
		 0.37802804 152.52296448 -7.80157471 -1.5326668 154.27911377 -6.42695618 0.37609613 154.29833984 -6.44335938
		 2.2688396 154.30271912 -6.38433838 -3.40135813 154.28564453 -6.46325684 -5.44054699 152.37771606 -8.069229126
		 -7.43601274 150.084396362 -9.46035767 -9.40407944 147.64050293 -10.66145325 -11.38731861 145.13690186 -11.47946167
		 -13.49386692 142.64837646 -11.91029358 -17.1837883 148.13664246 -8.79518127 -17.13764572 149.4336853 -7.72558594
		 -15.23925591 150.41799927 -7.49871826 -17.25336075 150.22840881 -6.32197571 -15.50485039 151.40380859 -5.99559021
		 -13.66533375 152.78555298 -5.67025757 -15.9454565 152.014297485 -3.096084595 -14.047626495 153.49502563 -2.67982483
		 -16.38105392 151.74375916 0.16903687 -14.52673054 152.96998596 0.52059937 -16.7323761 151.20175171 2.57151794
		 -15.1251049 152.23538208 2.70814514 -16.75960922 150.25273132 4.78077698 -15.19959164 151.42076111 4.80134583
		 -16.087900162 149.1124115 6.77279663 -14.79825497 150.24597168 6.58418274 -14.98534393 147.92532349 8.43692017
		 -13.72130871 149.14355469 8.24383545 -13.6952734 146.71142578 9.96711731 -12.44981003 147.98065186 9.80479431
		 -12.2145195 145.51815796 11.44264221 -10.969347 146.8891449 11.30279541 -10.18371964 144.55683899 12.87348938
		 -9.072896957 146.032241821 12.66859436 -8.25665951 143.6025238 14.091033936 -7.30801487 145.14616394 13.72984314
		 -6.25240374 142.73872375 15.052482605 -5.48995113 144.41085815 14.51727295 -4.090477467 142.0050201416 15.81639862
		 -3.58135438 143.82081604 15.1288147 -1.74541724 141.46450806 16.38114929 -1.5765152 143.41888428 15.57167816
		 0.96568233 141.21563721 16.53205872 0.88204372 143.20141602 15.71836853 3.38574886 141.28585815 16.19661713
		 2.98804116 143.25852966 15.48683929 5.76179886 141.63557434 15.53619385 5.081858635 143.54190063 15.011428833
		 7.99002647 142.14854431 14.63140106 7.080875874 143.90368652 14.2038269 10.12354279 142.80105591 13.5838623
		 9.056458473 144.43161011 13.24336243 12.53562069 143.45500183 12.39842224 11.26846218 145.013290405 12.17285156
		 14.25370407 144.5188446 11.15202332 12.90410233 145.94877625 11.035675049 15.65450668 145.73654175 9.82318115
		 14.12403679 147.034347534 9.78851318 16.72125053 147.035720825 8.42709351 15.12858105 148.19985962 8.45793152
		 17.62805557 148.20661926 6.92156982 15.96109676 149.36177063 7.042114258 18.39774704 149.033935547 5.25154114
		 16.61730957 150.24151611 5.44613647 18.97778702 149.51481628 3.3818512 17.14744186 150.67526245 3.521698
		 19.28465271 149.81611633 1.37294006 21.16276932 148.19976807 3.37745667 21.50453568 148.46833801 1.40522766
		 21.49411392 148.67472839 -0.66201782 21.26633072 148.8768158 -2.85740662 21.019439697 148.51872253 -5.13380432
		 20.59690094 147.595047 -6.95443726 20.23485184 146.37420654 -8.28500366 19.99059677 144.95117188 -9.29705811
		 17.35593987 146.60879517 -9.38781738 20.010644913 143.27905273 -10.023971558 17.33772469 144.84724426 -10.22979736
		 14.77172565 146.24623108 -10.51269531 17.46345901 142.86605835 -10.85328674 14.96435452 144.033325195 -11.24954224
		 12.69797039 145.059967041 -11.58529663 15.26185417 141.67430115 -11.73167419 12.97515965 142.44192505 -12.18069458
		 10.80866814 143.089523315 -12.4768219 13.20601749 140.056472778 -12.47468567 10.92605495 140.62187195 -12.7848053
		 8.77568245 141.0098114014 -12.90467834 11.26730061 138.2467041 -13.022338867 9.074199677 138.6486969 -13.21264648
		 6.93373394 138.9956665 -13.34294128 9.53540039 136.3031311 -13.43649292 7.25501871 136.65751648 -13.60646057
		 4.94511032 136.89173889 -13.75338745 7.59296751 134.40104675 -13.85067749 5.20189619 134.61347961 -13.99853516
		 2.83745503 134.79864502 -14.092544556 5.52617693 132.4258728 -14.20729065;
	setAttr ".vt[664:829]" 3.057047129 132.61209106 -14.27229309 0.66582841 132.73512268 -14.27058411
		 3.3562336 130.58377075 -14.42427063 0.8512733 130.73985291 -14.41204834 -1.48361874 130.85844421 -14.43109131
		 1.022372127 128.91844177 -14.52328491 -1.44905865 129.012588501 -14.53489685 -3.87337375 128.81439209 -14.54574585
		 -1.43474829 127.20707703 -14.63139343 -4.037191868 126.95690155 -14.63964081 -6.75025415 126.70526886 -14.68671417
		 -4.27602577 125.060317993 -14.75033569 -7.0078654289 124.77357483 -14.79737854 -9.61894035 124.31555176 -14.80891418
		 -7.10636663 122.63962555 -14.89495087 -9.70964622 122.26520538 -14.92406464 -12.20069695 121.74847412 -14.89584351
		 -9.75373459 120.0040283203 -14.98599243 -12.29092789 119.59379578 -14.97135925 -14.7766819 119.21736145 -14.91850281
		 -12.33119202 117.3154068 -15.0089797974 -14.88767815 116.91619873 -14.93557739 -17.40975571 116.57387543 -14.80841827
		 -14.89533043 114.58424377 -14.96995544 -17.46100807 114.26259613 -14.83545685 -19.96652603 114.031303406 -14.62595367
		 -17.42617798 111.81099701 -14.88642883 -19.96709251 111.59874725 -14.68132019 -17.40130997 109.11174774 -14.95449829
		 -19.98692322 108.91347504 -14.7416687 -17.40099907 106.3735199 -15.031852722 -20.065292358 106.18449402 -14.80345154
		 -17.43324471 103.6111145 -15.12152863 -20.18806267 103.4253006 -14.86190033 -17.49057961 100.85157776 -15.23072815
		 -20.34224892 100.66334534 -14.95291901 -17.53099251 98.09538269 -15.37447357 -20.4616642 97.91281128 -15.074134827
		 -17.5409832 95.32220459 -15.56555939 -20.52797699 95.13363647 -15.24237823 -17.51570129 92.52500153 -15.79833984
		 -20.53933144 92.33601379 -15.44065857 -17.45936012 89.71691895 -16.071266174 -20.51406479 89.52986145 -15.67649841
		 -17.37654305 86.91091156 -16.36470795 -20.43820572 86.7424469 -15.93497467 -17.26994324 84.097335815 -16.68076324
		 -20.30832672 83.94574738 -16.23688507 -17.18060303 81.1932373 -17.02444458 -20.34398842 80.54438019 -16.61290741
		 -14.42750549 84.34272766 -16.98512268 -14.40352058 81.49403381 -17.30326843 -14.41394043 78.68070984 -17.6289978
		 -17.10046387 78.40116119 -17.36717224 -14.44426346 75.93218994 -17.95854187 -17.10576057 75.68559265 -17.70088196
		 -14.47110367 73.23028564 -18.29820251 -17.11959457 72.99454498 -18.044593811 -14.43467903 70.55552673 -18.65019989
		 -17.037876129 70.28125 -18.38551331 -14.27394104 67.91591644 -19.0012359619 -16.86057663 67.56816864 -18.73334503
		 -14.021043777 65.30652618 -19.34436798 -16.68039894 64.87820435 -19.088394165 -13.77345085 62.73445129 -19.67593765
		 -16.52592278 62.23883057 -19.44334412 -13.46051598 60.18360138 -19.99065781 -16.29143715 59.65542221 -19.76906967
		 -13.1294632 57.62091827 -20.28303909 -16.1476078 57.060180664 -20.085113525 -12.70267105 55.054481506 -20.58794403
		 -15.90400124 54.50852966 -20.3989296 -10.1946907 58.27209473 -20.40829468 -9.58818817 55.73983765 -20.71327209
		 -10.70259285 60.76078033 -20.11355591 -8.052722931 61.44742966 -20.17962265 -11.093309402 63.25730896 -19.79890442
		 -8.43949318 63.87155151 -19.86074448 -5.75626373 64.565979 -19.87104797 -8.7231617 66.32200623 -19.53151703
		 -5.9838419 66.94326782 -19.54191589 -3.20999908 67.58567047 -19.51272583 -3.055433273 65.289505 -19.84541321
		 -0.43280911 68.18144989 -19.46234894 -0.32794166 65.91991425 -19.80237579 2.28630137 68.65644836 -19.35910034
		 2.35454035 66.33811188 -19.70381927 4.90587521 69.025665283 -19.22008514 4.938241 66.60968018 -19.5602417
		 7.45093298 69.33921051 -19.057846069 7.47335672 66.80661011 -19.38670349 7.44232941 64.28028107 -19.71138
		 9.82811737 67.0035018921 -19.14521027 9.80238533 69.63307953 -18.83429718 11.99058533 69.96942902 -18.56243134
		 12.019943237 67.28097534 -18.85175323 14.11706161 70.3808136 -18.24028015 14.13095856 67.69080353 -18.50531769
		 16.31939507 70.87227631 -17.80786896 16.3302269 68.24201202 -18.053970337 18.71417809 71.43106842 -17.27779388
		 18.74298859 68.88182068 -17.48640442 21.27272797 72.0031509399 -16.5668869 21.32577133 69.5133667 -16.71409607
		 21.39291954 67.073326111 -16.90989685 18.73505974 73.9978714 -17.1075592 21.27450752 74.49728394 -16.44584656
		 18.7944622 76.54178619 -16.99290466 21.32656097 76.96760559 -16.35384369 18.88178062 79.055107117 -16.91983795
		 21.41331482 79.43123627 -16.30324554 18.98715782 81.55638123 -16.85431671 21.53040886 81.88129425 -16.26159668
		 19.08036232 84.037368774 -16.77111816 21.63656807 84.30136871 -16.20536041 19.14823532 86.50241852 -16.67082977
		 21.73004723 86.72145081 -16.13545227 19.16206169 88.94969177 -16.53535461 21.78658295 89.095718384 -16.016166687
		 19.14777374 91.37859344 -16.35493469 21.78876495 91.45001221 -15.86139679 19.12409592 93.78851318 -16.12901306
		 21.79399109 93.79628754 -15.67119598 19.075559616 96.1736145 -15.85367584 21.78905296 96.11901093 -15.43113708
		 19.023897171 98.52571869 -15.5598526 21.77338028 98.42151642 -15.16867065 18.95740891 100.84039307 -15.27975464
		 21.75156403 100.69231415 -14.92379761 18.86504745 103.11232758 -15.041702271 21.69937706 102.91790009 -14.72870636
		 18.78369141 105.33665466 -14.86318207 21.61762047 105.093086243 -14.58589935 24.41823196 104.94051361 -14.18624878
		 21.55567169 107.25383759 -14.50886536 24.34122276 107.087242126 -14.12387848 21.60402489 109.525177 -14.44010162
		 24.26119423 109.243927 -14.07736969 21.62428284 111.77210999 -14.39665985 24.19273376 111.44300842 -14.038124084
		 21.51755905 113.75829315 -14.34333038 24.13965988 113.56748962 -14.0018615723 21.46707535 115.74861908 -14.30718231
		 24.088056564 115.63001251 -13.95511627 21.45060158 117.86801147 -14.24833679 24.016839981 117.69493866 -13.89838409
		 21.36040115 119.98381805 -14.12569427 23.90782738 119.86063385 -13.79091644 21.18009186 122.20102692 -13.90903473
		 23.72939301 122.043014526 -13.60038757 21.026004791 124.27098846 -13.62427521 23.53018951 124.090278625 -13.32991791
		 20.88476181 126.31546783 -13.31856537 23.35809708 126.12727356 -13.030532837 20.65418625 128.4150238 -12.99864197
		 23.086679459 128.15786743 -12.70323181 20.24093437 130.49009705 -12.66984558 22.65303993 130.17184448 -12.37217712
		 19.7082653 131.95315552 -12.36660767 22.15904236 131.58357239 -12.071258545 19.098833084 134.16091919 -12.023574829
		 21.60954094 133.58634949 -11.64710999 18.4008007 136.46908569 -11.82858276 21.038059235 135.55960083 -11.33943176
		 17.98166466 138.62251282 -11.59680176 20.58205795 137.67921448 -11.092483521;
	setAttr ".vt[830:995]" 17.68746185 140.76367188 -11.28401184 20.18631744 139.71511841 -10.86074829
		 20.041097641 141.5459137 -10.48361206 15.56375885 139.3963623 -12.048187256 15.97285843 137.14587402 -12.28233337
		 13.58892727 137.74716187 -12.69303894 16.50987244 134.91172791 -12.4947052 14.11449718 135.4627533 -12.88464355
		 11.78739834 135.9299469 -13.21638489 14.69945812 133.18565369 -13.11044312 12.34496212 133.63580322 -13.42024231
		 9.98821831 133.98933411 -13.66981506 12.88014317 131.6451416 -13.69139099 10.45449734 131.9724884 -13.9360199
		 7.99956036 132.23309326 -14.093963623 10.97749424 129.91342163 -14.14245605 8.46690273 130.16282654 -14.30075073
		 5.91024876 130.35934448 -14.38803101 9.028944969 128.29150391 -14.47036743 6.33396769 128.45735168 -14.53031921
		 3.69240189 128.73149109 -14.54237366 6.37160254 126.57991791 -14.66202545 3.71676254 126.92634583 -14.63678741
		 1.022646308 127.16175842 -14.61122131 3.84829974 125.10074615 -14.73978424 1.17242205 125.30516815 -14.72852325
		 -1.53534102 125.27607727 -14.73027039 0.95165324 123.13505554 -14.82400513 -1.71134853 123.14112091 -14.83522797
		 -4.40773439 122.94853973 -14.86142731 -1.88651752 120.92881775 -14.94535828 -4.51090765 120.73247528 -14.96292877
		 -7.14657545 120.40821838 -14.9803009 -4.55982018 118.5655365 -15.070510864 -7.1368804 118.20515442 -15.068099976
		 -9.73556519 117.76700592 -15.051750183 -7.10509729 115.94208527 -15.16339874 -9.68028641 115.48524475 -15.12557983
		 -12.28695488 115.0091323853 -15.063575745 -9.62412071 113.1287384 -15.2170105 -12.22435951 112.6272583 -15.13605499
		 -14.83901978 112.17713928 -15.029556274 -12.15965462 109.99725342 -15.22467804 -14.78287125 109.48853302 -15.10382843
		 -12.090854645 107.26810455 -15.33150482 -14.73392677 106.75376129 -15.19832611 -12.022956848 104.49973297 -15.46110535
		 -14.70121384 103.98730469 -15.30715179 -11.95662117 101.70513153 -15.6116333 -14.68062592 101.22207642 -15.4352951
		 -11.89888382 98.89212036 -15.79329681 -14.66980362 98.44438171 -15.59790039 -11.85152245 96.066078186 -16.010391235
		 -14.64911652 95.65287018 -15.80401611 -11.8086338 93.22521973 -16.27212524 -14.61104584 92.84098816 -16.058425903
		 -11.7618103 90.36830139 -16.5712738 -14.55434799 90.013626099 -16.35140228 -11.71994591 87.50104523 -16.87847137
		 -14.48781776 87.17826843 -16.66693115 -11.69320488 84.63812256 -17.18569946 -9.049795151 87.846138 -17.052467346
		 -9.014303207 84.97181702 -17.34628296 -8.99741936 82.13014221 -17.63938141 -11.68748474 81.79501343 -17.49094391
		 -9.0030632019 79.34254456 -17.93099213 -11.70804787 78.9919281 -17.80089569 -9.01672554 76.6191864 -18.23092651
		 -11.73930931 76.24736786 -18.11711884 -9.020536423 73.96141815 -18.54192352 -11.75517464 73.56214142 -18.44915009
		 -8.99333954 71.36372375 -18.86882782 -11.72883224 70.92530823 -18.78977966 -8.9044075 68.8157959 -19.19813538
		 -11.62765312 68.32498932 -19.13243103 -11.41676331 65.76642609 -19.47080231 -6.22013998 71.86212158 -18.89800262
		 -6.13654613 69.37171173 -19.21895599 -3.40642309 72.40117645 -18.88722229 -3.32479668 69.95877838 -19.19264984
		 -0.6026417 72.95145416 -18.84735107 -0.52427936 70.53127289 -19.15260315 2.13602376 73.47387695 -18.7540741
		 2.21468616 71.035865784 -19.048164368 4.78421593 73.95641327 -18.62018585 4.85591984 71.4728241 -18.91065979
		 7.31799698 74.4076004 -18.48645782 7.38882017 71.86865234 -18.7504425 9.71198082 74.84112549 -18.30738068
		 9.76550293 72.2480011 -18.54490662 11.96913528 75.27021027 -18.090538025 11.97815323 72.63301849 -18.29543304
		 14.16242599 75.69029999 -17.81969452 14.13210869 73.046852112 -18.0032043457 16.40090179 76.1112442 -17.4547348
		 16.34423828 73.49923706 -17.59925079 14.2003231 78.29516602 -17.68645477 16.47712708 78.68685913 -17.34505463
		 14.23519516 80.87492371 -17.5684433 16.5606823 81.22602844 -17.25674438 14.2250309 83.4548645 -17.45462036
		 16.62115479 83.75883484 -17.15972137 14.1639576 86.033294678 -17.31600952 16.63276863 86.28359985 -17.040328979
		 14.085660934 88.60823822 -17.14774323 16.5971489 88.80096436 -16.88851929 13.97470284 91.17657471 -16.92858887
		 16.54654884 91.3025589 -16.69242096 13.81661987 93.72722626 -16.66413879 16.46346474 93.78450012 -16.44033813
		 13.64963531 96.22718811 -16.36148071 16.36114883 96.22031403 -16.15076447 13.48036003 98.68125916 -16.040908813
		 16.25881958 98.61955261 -15.83919525 13.32285309 101.1144104 -15.72306061 16.13885307 100.98806763 -15.53505707
		 13.20302582 103.50679016 -15.44235992 16.025033951 103.3162384 -15.26943207 13.12457657 105.85987854 -15.22528839
		 15.94526672 105.60079193 -15.065116882 13.090433121 108.16572571 -15.080047607 15.94340134 107.88372803 -14.9338913
		 18.81703568 107.61937714 -14.75461578 16.10356712 110.27555084 -14.85727692 19.036045074 110.071136475 -14.689888
		 16.14300919 112.47407532 -14.79243469 19.08313179 112.30384827 -14.63262939 16.059698105 114.36584473 -14.72575378
		 18.9156208 114.13626099 -14.57235718 16.11408234 116.36134338 -14.67621613 18.80199242 116.0091934204 -14.52579498
		 16.24814415 118.41996765 -14.62374878 18.86193275 118.066940308 -14.47188568 16.27062035 120.54994202 -14.52986145
		 18.78476334 120.22271729 -14.35133362 16.23633194 122.7845993 -14.35530853 18.66674042 122.45375824 -14.15206146
		 16.21717262 124.9037323 -14.11097717 18.57519722 124.53839874 -13.87955475 15.95101261 127.039268494 -13.92615509
		 18.29148102 126.719841 -13.66854095 15.70941734 129.15144348 -13.66268921 18.058759689 128.8167572 -13.38012695
		 15.25421429 131.29193115 -13.39505005 17.64191437 130.94421387 -13.074493408 17.10515404 132.67236328 -12.76344299
		 13.38949203 129.53031921 -13.9208374 13.68311405 127.43172455 -14.1548233 11.38510132 127.87985229 -14.34711456
		 13.98989487 125.32875061 -14.30506897 11.56497192 125.8705368 -14.53710175 9.12693405 126.30448151 -14.63359833
		 11.5871563 123.70157623 -14.6375351 9.08102417 124.33686066 -14.73070526 6.49857616 124.76186371 -14.74852753
		 8.76761246 122.080665588 -14.79969025 6.18553543 122.5483017 -14.81737518 3.57674122 122.91832733 -14.8219986
		 5.86725712 120.31442261 -14.89886475 3.2882812 120.68180847 -14.91874695 0.71471512 120.91359711 -14.93096161
		 3.029171467 118.55917358 -15.032562256 0.49962771 118.7658844 -15.054031372 -2.021692753 118.77426147 -15.062904358
		 0.3487978 116.55354309 -15.17562866 -2.11097956 116.52602386 -15.18631744;
	setAttr ".vt[996:1161]" -4.58021355 116.31335449 -15.17927551 -2.15578866 114.22557831 -15.30820465
		 -4.58772898 113.99316406 -15.2984314 -7.07197237 113.60947418 -15.26865387 -4.575387 111.52078247 -15.4251709
		 -7.035019398 111.088951111 -15.38591003 -9.56537819 110.55574799 -15.31710815 -6.97615862 108.36721802 -15.51581573
		 -9.50020409 107.83541107 -15.43636322 -6.89438677 105.57745361 -15.67521667 -9.41633034 105.056297302 -15.58224487
		 -6.79279566 102.73869324 -15.86553192 -9.3275795 102.23350525 -15.75643158 -6.69746447 99.85396576 -16.083206177
		 -9.24524879 99.38454437 -15.95809937 -6.61888599 96.94611359 -16.33242798 -9.17976761 96.51322174 -16.19017792
		 -6.55479336 94.026977539 -16.59833527 -9.13179016 93.63109589 -16.46018219 -6.49835634 91.11186218 -16.87885284
		 -9.090148926 90.73840332 -16.74914551 -6.43725538 88.21269226 -17.16861725 -3.96094704 91.48639679 -16.93838501
		 -3.86472607 88.59816742 -17.22150421 -3.76541758 85.74469757 -17.49962616 -6.37874174 85.34166718 -17.46685028
		 -3.67258453 82.93641663 -17.77046204 -6.32925987 82.51099396 -17.73352051 -3.59460688 80.18852997 -18.032859802
		 -6.29775238 79.74131012 -18.01385498 -3.53003645 77.51631927 -18.30675507 -6.2812047 77.043174744 -18.29511261
		 -3.4722333 74.92076111 -18.58742523 -6.26023769 74.41866302 -18.59202576 -0.77736735 78.022277832 -18.28419495
		 -0.68159151 75.44769287 -18.55936432 1.93404269 78.54441833 -18.2207489 2.046553612 75.97597504 -18.47170258
		 4.5727911 79.065704346 -18.1494751 4.69218731 76.48488617 -18.36812592 7.11962175 79.57144165 -18.087059021
		 7.23106337 76.97281647 -18.26831818 9.54981995 80.045440674 -17.96444702 9.64378548 77.43535614 -18.12465668
		 11.91691208 80.48072052 -17.79664612 11.95545769 77.87667847 -17.93018341 9.43561554 82.67494202 -17.81317139
		 11.83306313 83.0938797 -17.65986633 9.29426956 85.32341003 -17.64103699 11.73194122 85.71528625 -17.50933075
		 9.11058235 87.98487091 -17.44525146 11.60256958 88.33918762 -17.32259369 8.86901093 90.65422058 -17.20102692
		 11.42242622 90.96235657 -17.095123291 8.59578705 93.32646179 -16.92427826 11.19368362 93.57816315 -16.81890106
		 8.32655525 95.99124146 -16.61346436 10.95382309 96.15761566 -16.5111618 8.093732834 98.62692261 -16.29508972
		 10.74081039 98.69526672 -16.18595886 7.89954042 101.23161316 -15.97723389 10.57180595 101.19802094 -15.86513519
		 7.76846266 103.79807281 -15.7015686 10.44925308 103.66689301 -15.58071899 7.68929529 106.32861328 -15.49016571
		 10.37120819 106.10322571 -15.36407471 7.66073895 108.80184174 -15.33626556 10.34395409 108.48739624 -15.21237183
		 7.69246197 111.21003723 -15.21794891 10.37187576 110.80951691 -15.10591888 13.10589409 110.41752625 -14.98381042
		 10.45649529 113.023513794 -15.018341064 13.17152596 112.62612152 -14.90881348 10.5990448 115.1300354 -14.93896484
		 13.28173447 114.70278168 -14.84131622 10.79295731 117.244133 -14.87213898 13.43597031 116.79582214 -14.78781128
		 11.036489487 119.3744812 -14.81428528 13.63223076 118.9150238 -14.74146271 11.32171249 121.57510376 -14.75235748
		 13.81829643 120.99276733 -14.65574646 13.92314529 123.21846771 -14.51944733 8.45058632 119.85475159 -14.86616516
		 8.17160225 117.72174072 -14.94267273 5.58325005 118.18719482 -14.99655151 7.94826555 115.58811951 -15.025405884
		 5.35340643 116.032180786 -15.09602356 2.82523251 116.3818512 -15.14863586 5.19096231 113.8456192 -15.20265961
		 2.68048716 114.14442444 -15.2649765 0.25134152 114.2744751 -15.30187988 2.61585259 111.82241821 -15.39203644
		 0.20852995 111.89651489 -15.43687439 -2.17249799 111.79638672 -15.44442749 0.22080982 109.25186157 -15.58930206
		 -2.1451838 109.10684967 -15.59356689 -4.53028059 108.80261993 -15.56800079 -2.072080851 106.33493042 -15.77724457
		 -4.45095825 106.014083862 -15.7409668 -1.96585488 103.50032043 -15.99189758 -4.34860897 103.16882324 -15.94558716
		 -1.84789133 100.60587311 -16.23406982 -4.24185944 100.26573181 -16.17713165 -1.72057629 97.68036652 -16.48446655
		 -4.14065075 97.33596039 -16.42507935 -1.58870912 94.75750732 -16.72262573 -4.050696373 94.40143585 -16.67922974
		 -1.45453572 91.86277008 -16.9800415 0.85551387 95.096717834 -16.74247742 1.038814664 92.24180603 -17.0053787231
		 1.22592449 89.4206543 -17.28439331 -1.31408095 89.0016479492 -17.25693512 1.41543019 86.63206482 -17.53913116
		 -1.16948318 86.17849731 -17.52681732 1.60462022 83.88232422 -17.77341461 -1.027842999 83.39749908 -17.77580261
		 1.78493619 81.18252563 -17.99116516 -0.8956244 80.67660522 -18.028900146 4.21988297 84.37812042 -17.74414825
		 4.4185524 81.69842529 -17.94999695 6.79931641 84.87034607 -17.72167206 6.98008776 82.20496368 -17.90567017
		 3.99250269 87.099960327 -17.5243454 6.56462288 87.56144714 -17.50226593 3.76255488 89.84877014 -17.27019501
		 6.30776691 90.27438354 -17.25485992 3.53451204 92.62365723 -16.99562836 6.048529625 92.99514771 -16.97389984
		 3.30877733 95.42338562 -16.71555328 5.78806925 95.73525238 -16.67884827 3.090671539 98.24421692 -16.44346619
		 5.54545784 98.47123718 -16.37732697 2.89896464 101.064910889 -16.16829681 5.34784985 101.18701172 -16.078330994
		 2.75547576 103.84658813 -15.92333221 5.20324564 103.87123871 -15.81734467 2.6614449 106.57872772 -15.71067047
		 5.11560631 106.50033569 -15.60917664 2.61653042 109.23236847 -15.53590393 5.081720829 109.07220459 -15.44649506
		 5.10304165 111.57391357 -15.31587219 7.78588057 113.44486237 -15.11766815 0.28171492 106.52706146 -15.77485657
		 0.38740194 103.72735596 -15.9983139 0.51904905 100.8699646 -16.24277496 0.67967737 97.98027802 -16.49697113
		 20.4931469 147.71594238 5.21514893 19.53017426 146.93121338 6.92372131 18.42963791 145.76431274 8.48562622
		 17.24649811 144.36244202 9.90766907 15.90759563 142.89945984 11.22763062 13.94698238 141.75671387 12.55299377
		 11.26597691 141.051635742 13.83244324 8.9457407 140.30395508 14.99372101 6.49026632 139.63128662 16.014404297
		 3.8050859 139.14990234 16.76576996 1.0046340227 139.018157959 17.093276978 -1.99262667 139.30754089 16.99324799
		 -4.71340656 140.061691284 16.39273834 -7.14574194 140.9985199 15.52104187 -9.35612869 141.98791504 14.39531708
		 -11.76262951 142.89059448 13.0021820068 -13.54281902 144.1328125 11.50611877 -14.97836113 145.49339294 10.040435791
		 -16.31060028 146.79081726 8.50495911 -17.43570137 148.097824097 6.81315613;
	setAttr ".vt[1162:1166]" -18.15166473 149.37759399 4.76098633 -18.32388687 150.30702209 2.46928406
		 -18.14745331 150.80776978 0.04524231 -17.78578758 150.9119873 -3.39555359 -7.44788647 155.88012695 -1.58416748;
	setAttr -s 3323 ".ed";
	setAttr ".ed[0:165]"  6 4 1 4 5 1 5 6 1 6 0 1 0 4 1 7 0 1 6 7 1 7 8 0 8 0 1
		 10 8 1 8 9 0 9 10 0 10 0 1 11 4 1 0 11 1 11 12 1 12 4 1 11 10 1 10 13 0 13 11 1 16 1 1
		 1 15 1 15 16 1 1 14 1 14 15 0 14 17 1 17 18 1 18 14 0 1 17 1 1 20 1 20 17 1 1 19 1
		 19 20 1 2 21 1 21 22 1 22 2 1 22 23 1 23 2 1 24 21 1 2 24 1 24 25 1 25 21 1 23 26 1
		 26 2 1 26 24 1 511 1166 1 1166 512 0 512 511 1 511 3 1 3 1166 1 28 31 1 31 29 0 29 28 1
		 28 30 1 30 31 1 33 30 1 30 32 1 32 33 1 33 31 0 35 32 1 32 34 1 34 35 1 35 33 0 36 37 1
		 37 35 0 35 36 1 34 36 1 36 39 1 39 37 0 36 38 1 38 39 1 39 40 1 40 41 1 41 39 0 38 40 1
		 42 43 1 43 41 0 41 42 1 40 42 1 43 44 1 44 45 1 45 43 0 42 44 1 46 47 1 47 45 0 45 46 1
		 44 46 1 48 49 1 49 47 0 47 48 1 46 48 1 50 51 1 51 49 0 49 50 1 48 50 1 52 53 1 53 51 0
		 51 52 1 50 52 1 55 53 0 53 54 1 54 55 1 52 54 1 54 57 1 57 55 0 54 56 1 56 57 1 56 59 1
		 59 57 0 56 58 1 58 59 1 58 61 1 61 59 0 58 60 1 60 61 1 60 63 1 63 61 0 60 62 1 62 63 1
		 62 65 1 65 63 0 62 64 1 64 65 1 64 67 1 67 65 0 64 66 1 66 67 1 66 69 1 69 67 0 66 68 1
		 68 69 1 68 71 1 71 69 0 68 70 1 70 71 1 73 70 1 70 72 1 72 73 1 73 71 0 72 75 1 75 73 0
		 72 74 1 74 75 1 74 77 1 77 75 0 74 76 1 76 77 1 76 79 1 79 77 0 76 78 1 78 79 1 78 81 1
		 81 79 0 78 80 1 80 81 1 16 81 1 80 16 1 15 81 0 82 80 1 78 82 1 82 83 1 83 80 1 84 80 1
		 83 84 1 84 16 1 86 83 1;
	setAttr ".ed[166:331]" 83 85 1 85 86 1 86 84 1 87 84 1 86 87 1 87 88 1 88 84 1
		 88 16 1 88 1 1 89 88 1 87 89 1 89 90 1 90 88 1 1 90 1 90 19 1 92 89 1 89 91 1 91 92 1
		 92 90 1 92 19 1 92 93 1 93 19 1 94 19 1 93 94 1 94 20 1 96 92 1 92 95 1 95 96 1 96 93 1
		 97 93 1 96 97 1 97 94 1 98 94 1 97 98 1 98 99 1 99 94 1 101 96 1 96 100 1 100 101 1
		 101 97 1 102 97 1 101 102 1 102 98 1 103 98 1 102 103 1 103 104 1 104 98 1 106 101 1
		 101 105 1 105 106 1 106 102 1 107 102 1 106 107 1 107 103 1 108 103 1 107 108 1 108 109 1
		 109 103 1 111 106 1 106 110 1 110 111 1 111 107 1 112 107 1 111 112 1 112 108 1 113 108 1
		 112 113 1 113 114 1 114 108 1 116 111 1 111 115 1 115 116 1 116 112 1 117 112 1 116 117 1
		 117 113 1 118 113 1 117 118 1 118 119 1 119 113 1 121 116 1 116 120 1 120 121 1 121 117 1
		 122 117 1 121 122 1 122 118 1 123 118 1 122 123 1 123 124 1 124 118 1 126 121 1 121 125 1
		 125 126 1 126 122 1 126 123 1 126 127 1 127 123 1 128 123 1 127 128 1 128 129 1 129 123 1
		 130 131 1 131 127 1 127 130 1 126 130 1 131 128 1 131 132 1 132 128 1 133 134 1 134 132 1
		 132 133 1 134 128 1 135 136 1 136 132 1 132 135 1 131 135 1 136 133 1 136 137 1 137 133 1
		 138 139 1 139 137 1 137 138 1 139 133 1 140 141 1 141 137 1 137 140 1 136 140 1 141 138 1
		 141 142 1 142 138 1 143 144 1 144 142 1 142 143 1 144 138 1 145 146 1 146 142 1 142 145 1
		 141 145 1 143 146 1 146 147 1 147 143 1 148 149 1 149 147 1 147 148 1 149 143 1 150 151 1
		 151 147 1 147 150 1 146 150 1 151 148 1 151 152 1 152 148 1 153 154 1 154 152 1 152 153 1
		 154 148 1 155 156 1 156 152 1 152 155 1 151 155 1 156 153 1 156 157 1 157 153 1 159 157 1
		 157 158 1;
	setAttr ".ed[332:497]" 158 159 1 159 153 1 160 161 1 161 157 1 157 160 1 156 160 1
		 161 158 1 161 162 1 162 158 1 164 162 1 162 163 1 163 164 1 164 158 1 165 166 1 166 162 1
		 162 165 1 161 165 1 166 163 1 166 167 1 167 163 1 169 167 1 167 168 1 168 169 1 169 163 1
		 170 171 1 171 167 1 167 170 1 166 170 1 172 167 1 171 172 1 172 168 1 173 168 1 172 173 0
		 173 174 0 174 168 1 175 176 1 176 172 0 172 175 1 171 175 1 177 178 1 178 176 0 176 177 1
		 175 177 1 180 177 1 177 179 1 179 180 1 180 178 0 182 179 1 179 181 1 181 182 1 182 180 0
		 184 181 1 181 183 1 183 184 1 184 182 0 186 183 1 183 185 1 185 186 1 186 184 0 187 188 1
		 188 186 0 186 187 1 185 187 1 190 187 1 187 189 1 189 190 1 190 188 0 192 189 1 189 191 1
		 191 192 1 192 190 0 194 191 1 191 193 1 193 194 1 194 192 0 196 193 1 193 195 1 195 196 1
		 196 194 0 198 195 1 195 197 1 197 198 1 198 196 0 200 197 1 197 199 1 199 200 1 200 198 0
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
		 299 301 1 301 300 1 301 302 1 302 300 0 301 303 1 303 302 1 303 304 1 304 302 0 303 305 1
		 305 304 1 305 306 1 306 304 0 305 307 1 307 306 1 307 308 1 308 306 0;
	setAttr ".ed[664:829]" 307 309 1 309 308 1 309 310 1 310 308 0 309 311 1 311 310 1
		 311 312 1 312 310 0 313 312 1 311 313 1 313 314 1 314 312 0 315 314 1 313 315 1 315 316 1
		 316 314 1 318 316 1 316 317 1 317 318 0 318 314 0 316 319 1 319 317 1 319 320 1 320 317 0
		 319 322 1 322 320 0 319 321 1 321 322 1 321 324 1 324 322 0 321 323 1 323 324 1 323 326 1
		 326 324 0 323 325 1 325 326 1 325 328 1 328 326 0 325 327 1 327 328 1 327 330 1 330 328 0
		 327 329 1 329 330 1 329 332 1 332 330 0 329 331 1 331 332 1 331 334 1 334 332 0 331 333 1
		 333 334 1 333 336 1 336 334 0 333 335 1 335 336 1 335 338 1 338 336 0 335 337 1 337 338 1
		 337 340 1 340 338 0 337 339 1 339 340 1 339 342 1 342 340 0 339 341 1 341 342 1 341 344 1
		 344 342 0 341 343 1 343 344 1 343 346 1 346 344 0 343 345 1 345 346 1 345 348 1 348 346 0
		 345 347 1 347 348 1 347 350 1 350 348 0 347 349 1 349 350 1 349 352 1 352 350 0 349 351 1
		 351 352 1 351 354 1 354 352 0 351 353 1 353 354 1 353 356 1 356 354 0 353 355 1 355 356 1
		 355 358 1 358 356 0 355 357 1 357 358 1 357 360 1 360 358 0 357 359 1 359 360 1 359 362 1
		 362 360 0 359 361 1 361 362 1 363 364 1 364 362 0 362 363 1 361 363 1 365 366 1 366 364 0
		 364 365 1 363 365 1 367 368 1 368 366 0 366 367 1 365 367 1 369 370 1 370 368 0 368 369 1
		 367 369 1 372 369 1 369 371 1 371 372 1 372 370 0 374 371 1 371 373 1 373 374 1 374 372 0
		 376 373 1 373 375 1 375 376 1 376 374 0 378 375 1 375 377 1 377 378 1 378 376 0 380 377 1
		 377 379 1 379 380 1 380 378 0 382 379 1 379 381 1 381 382 1 382 380 0 384 382 0 382 383 1
		 383 384 1 381 383 1 386 384 0 384 385 1 385 386 1 383 385 1 388 385 1 385 387 1 387 388 1
		 388 386 0 390 387 1 387 389 1 389 390 1 390 388 0 392 389 1 389 391 1;
	setAttr ".ed[830:995]" 391 392 1 392 390 0 394 391 1 391 393 1 393 394 1 394 392 0
		 396 393 1 393 395 1 395 396 1 396 394 0 397 396 1 395 397 1 397 398 1 398 396 0 399 398 1
		 397 399 1 399 400 1 400 398 0 399 401 1 401 400 1 401 402 1 402 400 0 401 403 1 403 402 1
		 403 404 1 404 402 0 403 405 1 405 404 1 405 406 1 406 404 0 405 407 1 407 406 1 407 408 1
		 408 406 0 410 407 1 407 409 1 409 410 1 410 408 0 412 410 0 410 411 1 411 412 1 409 411 1
		 414 412 0 412 413 1 413 414 1 411 413 1 413 415 1 415 414 1 415 416 1 416 414 0 415 417 1
		 417 416 1 417 418 1 418 416 0 417 420 1 420 418 0 417 419 1 419 420 1 419 422 1 422 420 0
		 419 421 1 421 422 1 421 424 1 424 422 0 421 423 1 423 424 1 423 426 1 426 424 0 423 425 1
		 425 426 1 427 426 1 425 427 1 427 428 1 428 426 0 429 430 1 430 428 0 428 429 1 427 429 1
		 431 432 1 432 430 0 430 431 1 429 431 1 433 434 1 434 432 0 432 433 1 431 433 1 435 436 1
		 436 434 0 434 435 1 433 435 1 437 438 1 438 436 0 436 437 1 435 437 1 439 440 1 440 438 0
		 438 439 1 437 439 1 441 442 1 442 440 0 440 441 1 439 441 1 443 444 1 444 442 0 442 443 1
		 441 443 1 445 446 1 446 444 0 444 445 1 443 445 1 447 448 1 448 446 0 446 447 1 445 447 1
		 449 450 1 450 448 0 448 449 1 447 449 1 451 452 1 452 450 0 450 451 1 449 451 1 453 454 1
		 454 452 0 452 453 1 451 453 1 169 455 1 455 454 0 454 169 1 453 169 1 174 169 1 174 455 0
		 451 164 1 164 453 1 451 456 1 456 164 1 453 163 1 449 456 1 449 457 1 457 456 1 159 457 1
		 457 458 1 458 159 1 159 456 1 456 158 1 459 458 1 457 459 1 459 460 1 460 458 1 154 460 1
		 460 461 1 461 154 1 154 458 1 458 153 1 460 462 1 462 461 1 462 463 1 463 461 1 463 149 1
		 149 461 1 463 464 1 464 149 1 461 148 1 463 465 1 465 464 1 465 466 1;
	setAttr ".ed[996:1161]" 466 464 1 466 144 1 144 464 1 466 467 1 467 144 1 464 143 1
		 466 468 1 468 467 1 468 469 1 469 467 1 139 469 1 469 470 1 470 139 1 139 467 1 467 138 1
		 469 471 1 471 470 1 471 472 1 472 470 1 134 472 1 472 473 1 473 134 1 134 470 1 470 133 1
		 472 474 1 474 473 1 474 475 1 475 473 1 129 475 1 475 476 1 476 129 1 129 473 1 473 128 1
		 475 477 1 477 476 1 477 478 1 478 476 1 124 478 1 478 479 1 479 124 1 124 476 1 476 123 1
		 478 480 1 480 479 1 480 481 1 481 479 1 119 479 1 479 482 1 482 119 1 481 482 1 124 119 1
		 481 484 1 484 482 1 481 483 1 483 484 1 114 482 1 482 485 1 485 114 1 484 485 1 119 114 1
		 484 487 1 487 485 1 484 486 1 486 487 1 109 485 1 485 488 1 488 109 1 487 488 1 114 109 1
		 487 490 1 490 488 1 487 489 1 489 490 1 104 488 1 488 491 1 491 104 1 490 491 1 109 104 1
		 490 493 1 493 491 1 490 492 1 492 493 1 99 491 1 491 494 1 494 99 1 493 494 1 104 99 1
		 496 493 1 493 495 1 495 496 1 496 494 1 17 494 1 496 17 1 20 494 1 99 20 1 498 495 1
		 495 497 1 497 498 0 498 496 1 18 496 1 498 18 0 500 497 0 497 499 1 499 500 1 495 499 1
		 502 500 0 500 501 1 501 502 1 499 501 1 504 501 1 501 503 1 503 504 1 504 502 0 503 505 1
		 505 504 1 505 506 1 506 504 0 505 508 1 508 506 0 505 507 1 507 508 1 507 510 1 510 508 0
		 507 509 1 509 510 1 509 512 1 512 510 0 509 511 1 513 511 1 509 513 1 513 514 1 514 511 1
		 511 515 1 515 3 1 514 515 1 27 3 1 515 27 1 515 516 1 516 27 1 517 518 1 518 515 1
		 515 517 1 514 517 1 518 516 1 518 519 1 519 516 1 519 521 1 521 516 1 519 520 1 520 521 1
		 522 523 1 523 519 1 519 522 1 518 522 1 523 520 1 523 524 1 524 520 1 524 526 1 526 520 1
		 524 525 1 525 526 1 527 528 1 528 524 1 524 527 1 523 527 1 528 525 1;
	setAttr ".ed[1162:1327]" 528 529 1 529 525 1 529 530 1 530 531 1 531 529 1 531 525 1
		 532 533 1 533 529 1 529 532 1 528 532 1 533 530 1 533 534 1 534 530 1 534 433 1 431 534 1
		 431 530 1 535 536 1 536 534 1 534 535 1 533 535 1 536 433 1 536 435 1 537 538 1 538 536 1
		 536 537 1 535 537 1 435 538 1 538 437 1 539 540 1 540 538 1 538 539 1 537 539 1 437 540 1
		 540 439 1 541 542 1 542 540 1 540 541 1 539 541 1 439 542 1 542 441 1 543 544 1 544 542 1
		 542 543 1 541 543 1 441 544 1 544 443 1 462 545 1 545 544 1 544 462 1 543 462 1 443 545 1
		 545 445 1 459 545 1 545 460 1 445 459 1 459 447 1 541 465 1 465 543 1 541 546 1 546 465 1
		 543 463 1 539 546 1 539 547 1 547 546 1 547 468 1 468 546 1 547 548 1 548 468 1 546 466 1
		 547 549 1 549 548 1 549 550 1 550 548 1 471 550 1 550 551 1 551 471 1 471 548 1 548 469 1
		 550 552 1 552 551 1 552 553 1 553 551 1 474 553 1 553 554 1 554 474 1 474 551 1 551 472 1
		 553 555 1 555 554 1 555 556 1 556 554 1 477 556 1 556 557 1 557 477 1 477 554 1 554 475 1
		 556 558 1 558 557 1 558 559 1 559 557 1 480 559 1 559 560 1 560 480 1 480 557 1 557 478 1
		 559 561 1 561 560 1 561 562 1 562 560 1 483 562 1 562 563 1 563 483 1 483 560 1 560 481 1
		 562 565 1 565 563 1 562 564 1 564 565 1 486 565 1 565 566 1 566 486 1 486 563 1 483 486 1
		 565 567 1 567 566 1 567 568 1 568 566 1 489 566 1 566 569 1 569 489 1 568 569 1 566 487 1
		 501 569 1 569 503 1 568 503 1 501 492 1 492 569 1 499 492 1 489 492 1 568 505 1 567 505 1
		 567 507 1 567 570 1 570 507 1 565 570 1 564 570 1 570 509 1 570 513 1 564 513 1 564 571 1
		 571 513 1 514 571 1 571 517 1 561 571 1 571 562 1 561 517 1 561 572 1 572 517 1 518 572 1
		 572 522 1 558 572 1 572 559 1 558 522 1 558 573 1 573 522 1 523 573 1;
	setAttr ".ed[1328:1493]" 573 527 1 555 573 1 573 556 1 555 527 1 555 574 1 574 527 1
		 528 574 1 574 532 1 552 574 1 574 553 1 552 532 1 552 575 1 575 532 1 533 575 1 575 535 1
		 549 575 1 575 550 1 549 535 1 549 537 1 537 547 1 531 429 1 427 531 1 427 576 1 576 531 1
		 525 576 1 576 526 1 530 429 1 425 576 1 425 577 1 577 576 1 526 577 1 577 578 1 578 526 1
		 578 579 1 579 580 1 580 578 1 577 579 1 581 578 1 580 581 1 581 521 1 521 578 1 520 578 1
		 581 582 1 582 583 1 583 581 1 580 582 1 581 27 1 516 581 1 583 584 1 584 585 1 585 583 1
		 582 584 1 585 28 1 28 583 1 585 30 1 587 584 1 584 586 1 586 587 1 587 585 1 32 585 1
		 587 32 1 588 589 1 589 587 1 587 588 1 586 588 1 34 587 1 589 34 1 591 589 1 589 590 1
		 590 591 1 588 590 1 34 591 1 591 36 1 591 592 1 592 593 1 593 591 1 590 592 1 38 591 1
		 593 38 1 593 594 1 594 595 1 595 593 1 592 594 1 595 38 1 595 40 1 596 597 1 597 595 1
		 595 596 1 594 596 1 597 40 1 597 42 1 598 599 1 599 597 1 597 598 1 596 598 1 599 42 1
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
		 626 629 1 629 627 1 626 628 1 628 629 1 627 74 1 629 74 1 628 631 1 631 629 1 628 630 1
		 630 631 1 629 76 1 631 76 1 630 82 1 82 631 1 630 632 1 632 82 1 631 78 1 633 632 1
		 630 633 1 633 634 1 634 632 1 634 635 1 635 632 1 635 85 1 85 632 1 632 83 1 634 369 1
		 369 635 1 634 371 1 367 635 1 367 636 1 636 635 1 85 636 1 636 86 1 365 636 1 365 637 1
		 637 636 1 637 86 1 637 87 1 363 637 1 363 638 1 638 637 1 638 87 1 638 89 1 639 363 1
		 361 639 1 639 638 1 638 91 1 639 91 1 640 361 1 359 640 1 640 639 1 641 639 1 640 641 1
		 641 91 1 95 91 1 641 95 1 643 640 1 640 642 1 642 643 1 643 641 1 644 641 1 643 644 1
		 644 95 1 100 95 1 644 100 1 646 643 1 643 645 1 645 646 1 646 644 1 647 644 1 646 647 1
		 647 100 1 105 100 1 647 105 1 649 646 1 646 648 1 648 649 1 649 647 1 650 647 1 649 650 1
		 650 105 1 110 105 1 650 110 1 652 649 1 649 651 1 651 652 1 652 650 1 653 650 1 652 653 1
		 653 110 1 115 110 1 653 115 1 655 652 1 652 654 1 654 655 1 655 653 1 656 653 1 655 656 1
		 656 115 1 120 115 1 656 120 1 658 655 1 655 657 1 657 658 1 658 656 1 659 656 1 658 659 1
		 659 120 1 125 120 1 659 125 1 661 658 1 658 660 1 660 661 1 661 659 1 662 659 1 661 662 1
		 662 125 1 130 125 1 662 130 1 664 661 1 661 663 1 663 664 1 664 662 1 665 662 1 664 665 1
		 665 130 1 131 665 1 665 135 1 667 664 1 664 666 1 666 667 1 667 665 1 668 665 1 667 668 1
		 668 135 1 136 668 1 668 140 1 670 667 1 667 669 1 669 670 1 670 668 1 670 140 1 670 671 1
		 671 140 1 141 671 1 671 145 1 672 673 1 673 671 1 671 672 1 670 672 1;
	setAttr ".ed[1660:1825]" 673 145 1 673 674 1 674 145 1 146 674 1 674 150 1 675 676 1
		 676 674 1 674 675 1 673 675 1 676 150 1 676 677 1 677 150 1 151 677 1 677 155 1 678 679 1
		 679 677 1 677 678 1 676 678 1 679 155 1 679 680 1 680 155 1 156 680 1 680 160 1 681 682 1
		 682 680 1 680 681 1 679 681 1 682 160 1 682 683 1 683 160 1 161 683 1 683 165 1 684 685 1
		 685 683 1 683 684 1 682 684 1 685 165 1 685 686 1 686 165 1 166 686 1 686 170 1 687 688 1
		 688 686 1 686 687 1 685 687 1 688 170 1 688 689 1 689 170 1 171 689 1 689 175 1 690 691 1
		 691 689 1 689 690 1 688 690 1 691 175 1 691 177 1 692 693 1 693 691 1 691 692 1 690 692 1
		 693 177 1 693 179 1 694 695 1 695 693 1 693 694 1 692 694 1 695 179 1 695 181 1 696 697 1
		 697 695 1 695 696 1 694 696 1 697 181 1 697 183 1 698 699 1 699 697 1 697 698 1 696 698 1
		 699 183 1 699 185 1 700 701 1 701 699 1 699 700 1 698 700 1 701 185 1 701 187 1 702 703 1
		 703 701 1 701 702 1 700 702 1 703 187 1 703 189 1 704 705 1 705 703 1 703 704 1 702 704 1
		 705 189 1 705 191 1 706 707 1 707 705 1 705 706 1 704 706 1 707 191 1 707 193 1 708 709 1
		 709 707 1 707 708 1 706 708 1 195 707 1 709 195 1 710 711 1 711 709 1 709 710 1 708 710 1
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
		 781 780 1 781 782 1 782 780 1 301 782 1 782 303 1 781 783 1 783 782 1 783 784 1 784 782 1
		 303 784 1 784 305 1 783 785 1 785 784 1 785 786 1 786 784 1 305 786 1 786 307 1 785 788 1
		 788 786 1 785 787 1 787 788 1 307 788 1 788 309 1 787 790 1 790 788 1 787 789 1 789 790 1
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
		 823 345 1 345 821 1 822 825 1 825 823 1 822 824 1 824 825 1 823 347 1 825 347 1 824 827 1
		 827 825 1 824 826 1 826 827 1 825 349 1 827 349 1 826 829 1 829 827 1 826 828 1 828 829 1
		 829 351 1 351 827 1 828 831 1 831 829 1 828 830 1 830 831 1 831 353 1 353 829 1 830 832 1
		 832 831 1 830 645 1 645 832 1 832 355 1 355 831 1 645 642 1 642 832 1;
	setAttr ".ed[2158:2323]" 642 357 1 357 832 1 648 645 1 830 648 1 833 830 1 828 833 1
		 833 648 1 651 648 1 833 651 1 834 828 1 826 834 1 834 833 1 835 833 1 834 835 1 835 651 1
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
		 688 871 1 871 690 1 872 873 1 873 871 1 871 872 1 870 872 1 873 690 1 873 692 1 874 875 1
		 875 873 1 873 874 1 872 874 1 875 692 1 875 694 1 876 877 1 877 875 1 875 876 1 874 876 1
		 877 694 1 877 696 1 878 879 1 879 877 1 877 878 1 876 878 1 879 696 1 879 698 1 880 881 1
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
		 935 933 1 779 935 1 935 781 1 934 936 1 936 935 1 936 937 1 937 935 1;
	setAttr ".ed[2490:2655]" 781 937 1 937 783 1 936 939 1 939 937 1 936 938 1 938 939 1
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
		 975 974 1 973 839 1 839 975 1 975 822 1 822 974 1 839 836 1 836 975 1 975 824 1 836 824 1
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
		 1049 936 1 1048 1050 1 1050 1049 1 1050 1051 1 1051 1049 1 1049 938 1 1051 938 1
		 1050 1053 1 1053 1051 1 1050 1052 1 1052 1053 1 1051 940 1 1053 940 1 1052 1055 1
		 1055 1053 1 1052 1054 1 1054 1055 1 1053 942 1 1055 942 1 1054 1057 1 1057 1055 1
		 1054 1056 1 1056 1057 1 1055 944 1 1057 944 1 1056 1059 1 1059 1057 1 1056 1058 1
		 1058 1059 1 1057 946 1 1059 946 1 1058 1061 1 1061 1059 1 1058 1060 1 1060 1061 1
		 1059 948 1 1061 948 1 1060 1063 1 1063 1061 1 1060 1062 1 1062 1063 1 1061 950 1
		 1063 950 1 1062 1065 1 1065 1063 1 1062 1064 1 1064 1065 1 1063 1066 1 1066 950 1
		 1065 1066 1 1065 1068 1 1068 1066 1 1065 1067 1 1067 1068 1 953 1066 1 1066 955 1
		 1068 955 1 950 953 1 1067 1070 1 1070 1068 1 1067 1069 1 1069 1070 1 1068 957 1 1070 957 1
		 1069 1072 1 1072 1070 1 1069 1071 1 1071 1072 1 1070 959 1 1072 959 1 1071 1074 1
		 1074 1072 1 1071 1073 1 1073 1074 1 1074 961 1 961 1072 1 1073 1076 1 1076 1074 1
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
		 1124 1126 1 1126 1125 1 1126 1127 1 1127 1125 1 1125 1054 1 1127 1054 1 1126 1128 1
		 1128 1127 1 1128 1129 1 1129 1127 1 1127 1056 1 1129 1056 1 1128 1131 1 1131 1129 1
		 1128 1130 1 1130 1131 1 1129 1058 1 1131 1058 1 1130 1133 1 1133 1131 1 1130 1132 1
		 1132 1133 1 1131 1060 1 1133 1060 1 1132 1135 1 1135 1133 1 1132 1134 1 1134 1135 1
		 1133 1062 1 1135 1062 1 1134 1136 1 1136 1135 1 1134 1087 1 1087 1136 1 1135 1064 1
		 1136 1064 1 1087 1084 1 1084 1136 1 1136 1137 1 1137 1064 1 1084 1137 1 1084 1081 1
		 1081 1137 1 1067 1137 1 1137 1069 1 1081 1069 1 1064 1067 1 1090 1087 1 1134 1090 1
		 1138 1134 1 1132 1138 1 1138 1090 1 1091 1138 1 1138 1093 1 1139 1132 1 1130 1139 1;
	setAttr ".ed[3154:3319]" 1139 1138 1 1139 1093 1 1139 1095 1 1128 1140 1 1140 1139 1
		 1139 1128 1 1140 1095 1 1140 1097 1 1126 1141 1 1141 1140 1 1140 1126 1 1141 1097 1
		 1141 1099 1 1124 1104 1 1104 1141 1 1141 1124 1 1104 1099 1 1122 1104 1 1122 1105 1
		 1120 1105 1 1120 1106 1 1118 1106 1 1118 1108 1 1114 1108 1 1081 1071 1 979 969 1
		 836 826 1 738 728 1 359 642 1 373 634 1 633 373 1 1142 630 1 628 1142 1 1142 633 1
		 375 633 1 1142 375 1 1143 628 1 626 1143 1 1143 1142 1 1143 377 1 377 1142 1 1144 626 1
		 624 1144 1 1144 1143 1 1143 379 1 1144 379 1 1145 624 1 622 1145 1 1145 1144 1 1144 381 1
		 1145 381 1 1146 622 1 620 1146 1 1146 1145 1 381 1146 1 1146 383 1 1147 620 1 618 1147 1
		 1147 1146 1 385 1146 1 1147 385 1 1148 618 1 616 1148 1 1148 1147 1 387 1147 1 1148 387 1
		 1149 616 1 614 1149 1 1149 1148 1 389 1148 1 1149 389 1 1150 614 1 612 1150 1 1150 1149 1
		 391 1149 1 1150 391 1 1151 612 1 610 1151 1 1151 1150 1 393 1150 1 1151 393 1 1152 610 1
		 608 1152 1 1152 1151 1 395 1151 1 1152 395 1 608 1153 1 1153 1152 1 606 1153 1 1153 395 1
		 1153 397 1 606 1154 1 1154 1153 1 604 1154 1 1154 397 1 1154 399 1 602 1154 1 602 1155 1
		 1155 1154 1 399 1155 1 1155 401 1 600 1155 1 600 1156 1 1156 1155 1 401 1156 1 1156 403 1
		 598 1156 1 598 1157 1 1157 1156 1 1157 403 1 1157 405 1 596 1157 1 596 1158 1 1158 1157 1
		 405 1158 1 1158 407 1 594 1158 1 594 1159 1 1159 1158 1 407 1159 1 1159 409 1 592 1159 1
		 592 1160 1 1160 1159 1 409 1160 1 1160 411 1 1161 1160 1 1160 590 1 590 1161 1 411 1161 1
		 1161 413 1 588 1161 1 588 1162 1 1162 1161 1 1162 413 1 1162 415 1 586 1162 1 586 1163 1
		 1163 1162 1 415 1163 1 1163 417 1 586 1164 1 1164 1163 1 584 1164 1 1163 419 1 1164 419 1
		 584 1165 1 1165 1164 1 582 1165 1 1164 421 1 1165 421 1 580 1165 1 579 1165 1 1165 423 1
		 579 423 1 579 425 1 495 492 1 447 457 1 281 271 1 281 272 1 277 272 1 199 203 1 203 201 0
		 713 203 1 3 28 1 29 3 1;
	setAttr ".ed[3320:3322]" 29 1166 0 27 583 1 28 27 1;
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
		mu 0 3 0 1 2
		f 3 -1 3 4
		mu 0 3 1 0 3
		f 3 5 -4 6
		mu 0 3 4 3 0
		f 3 -6 7 8
		mu 0 3 3 4 5
		f 3 9 10 11
		mu 0 3 6 5 7
		f 3 -10 12 -9
		mu 0 3 5 6 3
		f 3 13 -5 14
		mu 0 3 8 1 3
		f 3 -14 15 16
		mu 0 3 1 8 9
		f 3 17 18 19
		mu 0 3 8 6 10
		f 3 -18 -15 -13
		mu 0 3 6 8 3
		f 3 20 21 22
		mu 0 3 11 12 13
		f 3 23 24 -22
		mu 0 3 12 14 13
		f 3 25 26 27
		mu 0 3 14 15 16
		f 3 -26 -24 28
		mu 0 3 15 14 12
		f 3 -29 29 30
		mu 0 3 15 12 17
		f 3 31 32 -30
		mu 0 3 12 18 17
		f 3 33 34 35
		mu 0 3 19 20 21
		f 3 -36 36 37
		mu 0 3 19 21 22
		f 3 38 -34 39
		mu 0 3 23 20 19
		f 3 -39 40 41
		mu 0 3 20 23 24
		f 3 -38 42 43
		mu 0 3 19 22 25
		f 3 -44 44 -40
		mu 0 3 19 25 23
		f 3 45 46 47
		mu 0 3 26 27 28
		f 3 -46 48 49
		mu 0 3 27 26 29
		f 3 50 51 52
		mu 0 3 30 31 32
		f 3 -51 53 54
		mu 0 3 31 30 33
		f 3 55 56 57
		mu 0 3 34 33 35
		f 3 -56 58 -55
		mu 0 3 33 34 31
		f 3 59 60 61
		mu 0 3 36 35 37
		f 3 -60 62 -58
		mu 0 3 35 36 34
		f 3 63 64 65
		mu 0 3 38 39 40
		f 3 -62 66 -66
		mu 0 3 40 41 38
		f 3 67 68 -64
		mu 0 3 38 42 39
		f 3 -68 69 70
		mu 0 3 42 38 43
		f 3 71 72 73
		mu 0 3 42 44 45
		f 3 -72 -71 74
		mu 0 3 44 42 43
		f 3 75 76 77
		mu 0 3 46 47 45
		f 3 -78 -73 78
		mu 0 3 46 45 44
		f 3 79 80 81
		mu 0 3 47 48 49
		f 3 -80 -76 82
		mu 0 3 48 47 46
		f 3 83 84 85
		mu 0 3 50 51 49
		f 3 -86 -81 86
		mu 0 3 50 49 48
		f 3 87 88 89
		mu 0 3 52 53 51
		f 3 -84 90 -90
		mu 0 3 51 50 52
		f 3 91 92 93
		mu 0 3 54 55 53
		f 3 -88 94 -94
		mu 0 3 53 52 54
		f 3 95 96 97
		mu 0 3 56 57 55
		f 3 -92 98 -98
		mu 0 3 55 54 56
		f 3 99 100 101
		mu 0 3 58 57 59
		f 3 -96 102 -101
		mu 0 3 57 56 59
		f 3 103 104 -102
		mu 0 3 59 60 58
		f 3 -104 105 106
		mu 0 3 60 59 61
		f 3 107 108 -107
		mu 0 3 61 62 60
		f 3 -108 109 110
		mu 0 3 62 61 63
		f 3 111 112 -111
		mu 0 3 63 64 62
		f 3 -112 113 114
		mu 0 3 64 63 65
		f 3 115 116 -115
		mu 0 3 65 66 64
		f 3 -116 117 118
		mu 0 3 66 65 67
		f 3 119 120 -119
		mu 0 3 67 68 66
		f 3 -120 121 122
		mu 0 3 68 67 69
		f 3 123 124 -123
		mu 0 3 69 70 68
		f 3 -124 125 126
		mu 0 3 70 69 71
		f 3 127 128 -127
		mu 0 3 71 72 70
		f 3 -128 129 130
		mu 0 3 72 71 73
		f 3 131 132 -131
		mu 0 3 73 74 72
		f 3 -132 133 134
		mu 0 3 74 73 75
		f 3 135 136 137
		mu 0 3 76 75 77
		f 3 -136 138 -135
		mu 0 3 75 76 74
		f 3 139 140 -138
		mu 0 3 77 78 76
		f 3 -140 141 142
		mu 0 3 78 77 79
		f 3 143 144 -143
		mu 0 3 79 80 78
		f 3 -144 145 146
		mu 0 3 80 79 81
		f 3 147 148 -147
		mu 0 3 81 82 80
		f 3 -148 149 150
		mu 0 3 82 81 83
		f 3 151 152 -151
		mu 0 3 83 84 82
		f 3 -152 153 154
		mu 0 3 84 83 85
		f 3 155 -155 156
		mu 0 3 11 84 85
		f 3 -156 -23 157
		mu 0 3 84 11 13
		f 3 158 -154 159
		mu 0 3 86 85 83
		f 3 -159 160 161
		mu 0 3 85 86 87
		f 3 162 -162 163
		mu 0 3 88 85 87
		f 3 -163 164 -157
		mu 0 3 85 88 11
		f 3 165 166 167
		mu 0 3 89 87 90
		f 3 -166 168 -164
		mu 0 3 87 89 88
		f 3 169 -169 170
		mu 0 3 91 88 89
		f 3 -170 171 172
		mu 0 3 88 91 92
		f 3 173 -165 -173
		mu 0 3 92 11 88
		f 3 -174 174 -21
		mu 0 3 11 92 12
		f 3 175 -172 176
		mu 0 3 93 92 91
		f 3 -176 177 178
		mu 0 3 92 93 94
		f 3 179 180 -32
		mu 0 3 12 94 18
		f 3 -180 -175 -179
		mu 0 3 94 12 92
		f 3 181 182 183
		mu 0 3 95 93 96
		f 3 -182 184 -178
		mu 0 3 93 95 94
		f 3 185 -181 -185
		mu 0 3 95 18 94
		f 3 -186 186 187
		mu 0 3 18 95 97
		f 3 188 -188 189
		mu 0 3 98 18 97
		f 3 -189 190 -33
		mu 0 3 18 98 17
		f 3 191 192 193
		mu 0 3 99 95 100
		f 3 -192 194 -187
		mu 0 3 95 99 97
		f 3 195 -195 196
		mu 0 3 101 97 99
		f 3 197 -190 -196
		mu 0 3 101 98 97
		f 3 198 -198 199
		mu 0 3 102 98 101
		f 3 -199 200 201
		mu 0 3 98 102 103
		f 3 202 203 204
		mu 0 3 104 99 105
		f 3 -203 205 -197
		mu 0 3 99 104 101
		f 3 206 -206 207
		mu 0 3 106 101 104
		f 3 -207 208 -200
		mu 0 3 101 106 102
		f 3 209 -209 210
		mu 0 3 107 102 106
		f 3 -210 211 212
		mu 0 3 102 107 108
		f 3 213 214 215
		mu 0 3 109 104 110
		f 3 -214 216 -208
		mu 0 3 104 109 106
		f 3 217 -217 218
		mu 0 3 111 106 109
		f 3 -218 219 -211
		mu 0 3 106 111 107
		f 3 220 -220 221
		mu 0 3 112 107 111
		f 3 -221 222 223
		mu 0 3 107 112 113
		f 3 224 225 226
		mu 0 3 114 109 115
		f 3 -225 227 -219
		mu 0 3 109 114 111
		f 3 228 -228 229
		mu 0 3 116 111 114
		f 3 -229 230 -222
		mu 0 3 111 116 112
		f 3 231 -231 232
		mu 0 3 117 112 116
		f 3 -232 233 234
		mu 0 3 112 117 118
		f 3 235 236 237
		mu 0 3 119 114 120
		f 3 -236 238 -230
		mu 0 3 114 119 116
		f 3 239 -239 240
		mu 0 3 121 116 119
		f 3 -240 241 -233
		mu 0 3 116 121 117
		f 3 242 -242 243
		mu 0 3 122 117 121
		f 3 -243 244 245
		mu 0 3 117 122 123
		f 3 246 247 248
		mu 0 3 124 119 125
		f 3 -247 249 -241
		mu 0 3 119 124 121
		f 3 250 -250 251
		mu 0 3 126 121 124
		f 3 -251 252 -244
		mu 0 3 121 126 122
		f 3 253 -253 254
		mu 0 3 127 122 126
		f 3 -254 255 256
		mu 0 3 122 127 128
		f 3 257 258 259
		mu 0 3 129 124 130
		f 3 -258 260 -252
		mu 0 3 124 129 126
		f 3 261 -255 -261
		mu 0 3 129 127 126
		f 3 -262 262 263
		mu 0 3 127 129 131
		f 3 264 -264 265
		mu 0 3 132 127 131
		f 3 -265 266 267
		mu 0 3 127 132 133
		f 3 268 269 270
		mu 0 3 134 135 131
		f 3 -271 -263 271
		mu 0 3 134 131 129
		f 3 272 -266 -270
		mu 0 3 135 132 131
		f 3 -273 273 274
		mu 0 3 132 135 136
		f 3 275 276 277
		mu 0 3 137 138 136
		f 3 -277 278 -275
		mu 0 3 136 138 132
		f 3 279 280 281
		mu 0 3 139 140 136
		f 3 -282 -274 282
		mu 0 3 139 136 135
		f 3 283 -278 -281
		mu 0 3 140 137 136
		f 3 -284 284 285
		mu 0 3 137 140 141
		f 3 286 287 288
		mu 0 3 142 143 141
		f 3 -288 289 -286
		mu 0 3 141 143 137
		f 3 290 291 292
		mu 0 3 144 145 141
		f 3 -293 -285 293
		mu 0 3 144 141 140
		f 3 294 -289 -292
		mu 0 3 145 142 141
		f 3 -295 295 296
		mu 0 3 142 145 146
		f 3 297 298 299
		mu 0 3 147 148 146
		f 3 -299 300 -297
		mu 0 3 146 148 142
		f 3 301 302 303
		mu 0 3 149 150 146
		f 3 -304 -296 304
		mu 0 3 149 146 145
		f 3 305 306 307
		mu 0 3 147 150 151
		f 3 -306 -300 -303
		mu 0 3 150 147 146
		f 3 308 309 310
		mu 0 3 152 153 151
		f 3 -310 311 -308
		mu 0 3 151 153 147
		f 3 312 313 314
		mu 0 3 154 155 151
		f 3 -315 -307 315
		mu 0 3 154 151 150
		f 3 316 -311 -314
		mu 0 3 155 152 151
		f 3 -317 317 318
		mu 0 3 152 155 156
		f 3 319 320 321
		mu 0 3 157 158 156
		f 3 -321 322 -319
		mu 0 3 156 158 152
		f 3 323 324 325
		mu 0 3 159 160 156
		f 3 -326 -318 326
		mu 0 3 159 156 155
		f 3 327 -322 -325
		mu 0 3 160 157 156
		f 3 -328 328 329
		mu 0 3 157 160 161
		f 3 330 331 332
		mu 0 3 162 161 163
		f 3 -331 333 -330
		mu 0 3 161 162 157
		f 3 334 335 336
		mu 0 3 164 165 161
		f 3 -337 -329 337
		mu 0 3 164 161 160
		f 3 338 -332 -336
		mu 0 3 165 163 161
		f 3 -339 339 340
		mu 0 3 163 165 166
		f 3 341 342 343
		mu 0 3 167 166 168
		f 3 -342 344 -341
		mu 0 3 166 167 163
		f 3 345 346 347
		mu 0 3 169 170 166
		f 3 -348 -340 348
		mu 0 3 169 166 165
		f 3 349 -343 -347
		mu 0 3 170 168 166
		f 3 -350 350 351
		mu 0 3 168 170 171
		f 3 352 353 354
		mu 0 3 172 171 173
		f 3 -353 355 -352
		mu 0 3 171 172 168
		f 3 356 357 358
		mu 0 3 174 175 171
		f 3 -359 -351 359
		mu 0 3 174 171 170
		f 3 360 -358 361
		mu 0 3 176 171 175
		f 3 -361 362 -354
		mu 0 3 171 176 173
		f 3 363 -363 364
		mu 0 3 177 173 176
		f 3 -364 365 366
		mu 0 3 173 177 178
		f 3 367 368 369
		mu 0 3 179 180 176
		f 3 -370 -362 370
		mu 0 3 179 176 175
		f 3 371 372 373
		mu 0 3 181 182 180
		f 3 -374 -368 374
		mu 0 3 181 180 179
		f 3 375 376 377
		mu 0 3 183 181 184
		f 3 -376 378 -372
		mu 0 3 181 183 182
		f 3 379 380 381
		mu 0 3 185 184 186
		f 3 -380 382 -378
		mu 0 3 184 185 183
		f 3 383 384 385
		mu 0 3 187 186 188
		f 3 -384 386 -382
		mu 0 3 186 187 185
		f 3 387 388 389
		mu 0 3 189 188 190
		f 3 -388 390 -386
		mu 0 3 188 189 187
		f 3 391 392 393
		mu 0 3 191 192 189
		f 3 -394 -390 394
		mu 0 3 191 189 190
		f 3 395 396 397
		mu 0 3 193 191 194
		f 3 -396 398 -392
		mu 0 3 191 193 192
		f 3 399 400 401
		mu 0 3 195 194 196
		f 3 -400 402 -398
		mu 0 3 194 195 193
		f 3 403 404 405
		mu 0 3 197 196 198
		f 3 -404 406 -402
		mu 0 3 196 197 195
		f 3 407 408 409
		mu 0 3 199 198 200
		f 3 -408 410 -406
		mu 0 3 198 199 197
		f 3 411 412 413
		mu 0 3 201 200 202
		f 3 -412 414 -410
		mu 0 3 200 201 199
		f 3 415 416 417
		mu 0 3 203 202 204
		f 3 -416 418 -414
		mu 0 3 202 203 201
		f 3 419 420 421
		mu 0 3 205 204 206
		f 3 -420 422 -418
		mu 0 3 204 205 203
		f 3 423 424 425
		mu 0 3 207 208 209
		f 3 -426 426 427
		mu 0 3 207 209 210
		f 3 428 429 430
		mu 0 3 211 207 212
		f 3 -429 431 -424
		mu 0 3 207 211 208
		f 3 432 433 434
		mu 0 3 213 212 214
		f 3 -433 435 -431
		mu 0 3 212 213 211
		f 3 436 437 438
		mu 0 3 215 214 216
		f 3 -437 439 -435
		mu 0 3 214 215 213
		f 3 440 441 442
		mu 0 3 217 218 215
		f 3 -443 -439 443
		mu 0 3 217 215 216
		f 3 444 445 446
		mu 0 3 219 220 218
		f 3 -447 -441 447
		mu 0 3 219 218 217
		f 3 448 449 450
		mu 0 3 220 221 222
		f 3 -449 -445 451
		mu 0 3 221 220 219
		f 3 452 453 454
		mu 0 3 222 223 224
		f 3 -453 -450 455
		mu 0 3 223 222 221
		f 3 456 457 458
		mu 0 3 224 225 226
		f 3 -457 -454 459
		mu 0 3 225 224 223
		f 3 460 461 462
		mu 0 3 226 227 228
		f 3 -461 -458 463
		mu 0 3 227 226 225
		f 3 464 465 466
		mu 0 3 229 230 228
		f 3 -467 -462 467
		mu 0 3 229 228 227
		f 3 468 469 470
		mu 0 3 231 229 232
		f 3 -468 471 -470
		mu 0 3 229 227 232
		f 3 472 473 474
		mu 0 3 233 231 234
		f 3 -471 475 -474
		mu 0 3 231 232 234
		f 3 476 477 478
		mu 0 3 235 233 236
		f 3 -475 479 -478
		mu 0 3 233 234 236
		f 3 480 481 482
		mu 0 3 237 236 238
		f 3 -481 483 -479
		mu 0 3 236 237 235
		f 3 484 485 486
		mu 0 3 239 238 240
		f 3 -485 487 -483
		mu 0 3 238 239 237
		f 3 488 489 -37
		mu 0 3 21 240 22
		f 3 -489 490 -487
		mu 0 3 240 21 239
		f 3 491 492 493
		mu 0 3 241 240 242
		f 3 -486 494 -493
		mu 0 3 240 238 242
		f 3 495 496 -43
		mu 0 3 22 241 25
		f 3 -496 -490 -492
		mu 0 3 241 22 240
		f 3 -494 497 498
		mu 0 3 241 242 243
		f 3 -499 499 500
		mu 0 3 241 243 244
		f 3 501 502 503
		mu 0 3 25 244 245
		f 3 -502 -497 -501
		mu 0 3 244 25 241
		f 3 -503 504 505
		mu 0 3 245 244 246
		f 3 -506 506 507
		mu 0 3 245 246 247
		f 3 508 509 510
		mu 0 3 248 247 249
		f 3 -509 511 -508
		mu 0 3 247 248 245
		f 3 512 -45 -504
		mu 0 3 245 23 25
		f 3 -513 -512 513
		mu 0 3 23 245 248
		f 3 514 515 516
		mu 0 3 250 249 251
		f 3 -515 517 -511
		mu 0 3 249 250 248
		f 3 -41 -514 518
		mu 0 3 24 23 248
		f 3 -519 -518 519
		mu 0 3 24 248 250
		f 3 520 521 522
		mu 0 3 252 251 253
		f 3 -521 523 -517
		mu 0 3 251 252 250
		f 3 524 -520 525
		mu 0 3 254 24 250
		f 3 -526 -524 526
		mu 0 3 254 250 252
		f 3 527 528 529
		mu 0 3 255 252 256
		f 3 -528 530 -527
		mu 0 3 252 255 254
		f 3 531 532 533
		mu 0 3 257 258 254
		f 3 -534 -531 534
		mu 0 3 257 254 255
		f 3 535 -525 -533
		mu 0 3 258 24 254
		f 3 -536 536 -42
		mu 0 3 24 258 20
		f 3 537 538 539
		mu 0 3 259 258 260
		f 3 -532 540 -539
		mu 0 3 258 257 260
		f 3 541 542 -35
		mu 0 3 20 259 21
		f 3 -542 -537 -538
		mu 0 3 259 20 258
		f 3 -541 543 544
		mu 0 3 260 257 261
		f 3 -545 545 546
		mu 0 3 260 261 262
		f 3 547 548 -546
		mu 0 3 261 10 262
		f 3 -548 549 -20
		mu 0 3 10 261 8
		f 3 550 -544 -535
		mu 0 3 255 261 257
		f 3 -551 551 552
		mu 0 3 261 255 263
		f 3 -550 553 -16
		mu 0 3 8 261 9
		f 3 -553 554 -554
		mu 0 3 261 263 9
		f 3 555 -552 -530
		mu 0 3 256 263 255
		f 3 -556 556 557
		mu 0 3 263 256 264
		f 3 558 559 560
		mu 0 3 9 264 265
		f 3 -559 -555 -558
		mu 0 3 264 9 263
		f 3 561 562 -560
		mu 0 3 264 266 265
		f 3 -563 563 564
		mu 0 3 265 266 267
		f 3 565 566 567
		mu 0 3 268 267 269
		f 3 -566 568 -565
		mu 0 3 267 268 265
		f 3 -17 -561 569
		mu 0 3 1 9 265
		f 3 -570 -569 570
		mu 0 3 1 265 268
		f 3 571 572 573
		mu 0 3 270 269 271
		f 3 -572 574 -568
		mu 0 3 269 270 268
		f 3 -2 -571 575
		mu 0 3 2 1 268
		f 3 -576 -575 576
		mu 0 3 2 268 270
		f 3 577 578 579
		mu 0 3 272 271 273
		f 3 -578 580 -574
		mu 0 3 271 272 270
		f 3 581 -581 582
		mu 0 3 274 270 272
		f 3 -582 583 -577
		mu 0 3 270 274 2
		f 3 584 585 586
		mu 0 3 275 272 276
		f 3 -585 587 -583
		mu 0 3 272 275 274
		f 3 588 589 590
		mu 0 3 274 277 278
		f 3 -589 -588 591
		mu 0 3 277 274 275
		f 3 592 -584 -591
		mu 0 3 278 2 274
		f 3 -593 593 -3
		mu 0 3 2 278 0
		f 3 594 -590 595
		mu 0 3 279 278 277
		f 3 -595 596 597
		mu 0 3 278 279 280
		f 3 598 -594 -598
		mu 0 3 280 0 278
		f 3 -599 599 -7
		mu 0 3 0 280 4
		f 3 600 601 602
		mu 0 3 281 279 282
		f 3 -596 603 -602
		mu 0 3 279 277 282
		f 3 604 605 606
		mu 0 3 283 281 284
		f 3 -603 607 -606
		mu 0 3 281 282 284
		f 3 608 -608 609
		mu 0 3 285 284 282
		f 3 -609 610 611
		mu 0 3 284 285 286
		f 3 612 613 -611
		mu 0 3 285 287 286
		f 3 -614 614 615
		mu 0 3 286 287 288
		f 3 616 617 -615
		mu 0 3 287 289 288
		f 3 -618 618 619
		mu 0 3 288 289 290
		f 3 620 621 -619
		mu 0 3 289 291 290
		f 3 -622 622 623
		mu 0 3 290 291 292
		f 3 624 625 -623
		mu 0 3 291 293 292
		f 3 -626 626 627
		mu 0 3 292 293 294
		f 3 628 629 -627
		mu 0 3 293 295 294
		f 3 -630 630 631
		mu 0 3 294 295 296
		f 3 632 633 -631
		mu 0 3 295 297 296
		f 3 -634 634 635
		mu 0 3 296 297 298
		f 3 636 637 -635
		mu 0 3 297 299 298
		f 3 -638 638 639
		mu 0 3 298 299 300
		f 3 640 641 -639
		mu 0 3 299 301 300
		f 3 -642 642 643
		mu 0 3 300 301 302
		f 3 644 645 -643
		mu 0 3 301 303 302
		f 3 -646 646 647
		mu 0 3 302 303 304
		f 3 648 649 -647
		mu 0 3 303 305 304
		f 3 -650 650 651
		mu 0 3 304 305 306
		f 3 652 653 -651
		mu 0 3 305 307 306
		f 3 -654 654 655
		mu 0 3 306 307 308
		f 3 656 657 -655
		mu 0 3 307 309 308
		f 3 -658 658 659
		mu 0 3 308 309 310
		f 3 660 661 -659
		mu 0 3 309 311 310
		f 3 -662 662 663
		mu 0 3 310 311 312
		f 3 664 665 -663
		mu 0 3 311 313 312
		f 3 -666 666 667
		mu 0 3 312 313 314
		f 3 668 669 -667
		mu 0 3 313 315 314
		f 3 -670 670 671
		mu 0 3 314 315 316
		f 3 672 -671 673
		mu 0 3 317 316 315
		f 3 -673 674 675
		mu 0 3 316 317 318
		f 3 676 -675 677
		mu 0 3 319 318 317
		f 3 -677 678 679
		mu 0 3 318 319 320
		f 3 680 681 682
		mu 0 3 321 320 322
		f 3 -681 683 -680
		mu 0 3 320 321 318
		f 3 684 685 -682
		mu 0 3 320 323 322
		f 3 -686 686 687
		mu 0 3 322 323 324
		f 3 688 689 -687
		mu 0 3 323 325 324
		f 3 -689 690 691
		mu 0 3 325 323 326
		f 3 692 693 -692
		mu 0 3 326 327 325
		f 3 -693 694 695
		mu 0 3 327 326 328
		f 3 696 697 -696
		mu 0 3 328 329 327
		f 3 -697 698 699
		mu 0 3 329 328 330
		f 3 700 701 -700
		mu 0 3 330 331 329
		f 3 -701 702 703
		mu 0 3 331 330 332
		f 3 704 705 -704
		mu 0 3 332 333 331
		f 3 -705 706 707
		mu 0 3 333 332 334
		f 3 708 709 -708
		mu 0 3 334 335 333
		f 3 -709 710 711
		mu 0 3 335 334 336
		f 3 712 713 -712
		mu 0 3 336 337 335
		f 3 -713 714 715
		mu 0 3 337 336 338
		f 3 716 717 -716
		mu 0 3 338 339 337
		f 3 -717 718 719
		mu 0 3 339 338 340
		f 3 720 721 -720
		mu 0 3 340 341 339
		f 3 -721 722 723
		mu 0 3 341 340 342
		f 3 724 725 -724
		mu 0 3 342 343 341
		f 3 -725 726 727
		mu 0 3 343 342 344
		f 3 728 729 -728
		mu 0 3 344 345 343
		f 3 -729 730 731
		mu 0 3 345 344 346
		f 3 732 733 -732
		mu 0 3 346 347 345
		f 3 -733 734 735
		mu 0 3 347 346 348
		f 3 736 737 -736
		mu 0 3 348 349 347
		f 3 -737 738 739
		mu 0 3 349 348 350
		f 3 740 741 -740
		mu 0 3 350 351 349
		f 3 -741 742 743
		mu 0 3 351 350 352
		f 3 744 745 -744
		mu 0 3 352 353 351
		f 3 -745 746 747
		mu 0 3 353 352 354
		f 3 748 749 -748
		mu 0 3 354 355 353
		f 3 -749 750 751
		mu 0 3 355 354 356
		f 3 752 753 -752
		mu 0 3 356 357 355
		f 3 -753 754 755
		mu 0 3 357 356 358
		f 3 756 757 -756
		mu 0 3 358 359 357
		f 3 -757 758 759
		mu 0 3 359 358 360
		f 3 760 761 -760
		mu 0 3 360 361 359
		f 3 -761 762 763
		mu 0 3 361 360 362
		f 3 764 765 -764
		mu 0 3 362 363 361
		f 3 -765 766 767
		mu 0 3 363 362 364
		f 3 768 769 -768
		mu 0 3 364 365 363
		f 3 -769 770 771
		mu 0 3 365 364 366
		f 3 772 773 774
		mu 0 3 367 368 365
		f 3 -772 775 -775
		mu 0 3 365 366 367
		f 3 776 777 778
		mu 0 3 369 370 368
		f 3 -773 779 -779
		mu 0 3 368 367 369
		f 3 780 781 782
		mu 0 3 371 372 370
		f 3 -777 783 -783
		mu 0 3 370 369 371
		f 3 784 785 786
		mu 0 3 373 374 372
		f 3 -787 -781 787
		mu 0 3 373 372 371
		f 3 788 789 790
		mu 0 3 375 373 376
		f 3 -789 791 -785
		mu 0 3 373 375 374
		f 3 792 793 794
		mu 0 3 377 376 378
		f 3 -793 795 -791
		mu 0 3 376 377 375
		f 3 796 797 798
		mu 0 3 379 378 380
		f 3 -797 799 -795
		mu 0 3 378 379 377
		f 3 800 801 802
		mu 0 3 381 380 382
		f 3 -801 803 -799
		mu 0 3 380 381 379
		f 3 804 805 806
		mu 0 3 383 382 384
		f 3 -805 807 -803
		mu 0 3 382 383 381
		f 3 808 809 810
		mu 0 3 385 384 386
		f 3 -809 811 -807
		mu 0 3 384 385 383
		f 3 812 813 814
		mu 0 3 387 385 388
		f 3 -811 815 -814
		mu 0 3 385 386 388
		f 3 816 817 818
		mu 0 3 389 387 390
		f 3 -815 819 -818
		mu 0 3 387 388 390
		f 3 820 821 822
		mu 0 3 391 390 392
		f 3 -821 823 -819
		mu 0 3 390 391 389
		f 3 824 825 826
		mu 0 3 393 392 394
		f 3 -825 827 -823
		mu 0 3 392 393 391
		f 3 828 829 830
		mu 0 3 395 394 396
		f 3 -829 831 -827
		mu 0 3 394 395 393
		f 3 832 833 834
		mu 0 3 397 396 398
		f 3 -833 835 -831
		mu 0 3 396 397 395
		f 3 836 837 838
		mu 0 3 399 398 400
		f 3 -837 839 -835
		mu 0 3 398 399 397
		f 3 840 -839 841
		mu 0 3 401 399 400
		f 3 -841 842 843
		mu 0 3 399 401 402
		f 3 844 -843 845
		mu 0 3 403 402 401
		f 3 -845 846 847
		mu 0 3 402 403 404
		f 3 848 849 -847
		mu 0 3 403 405 404
		f 3 -850 850 851
		mu 0 3 404 405 406
		f 3 852 853 -851
		mu 0 3 405 407 406
		f 3 -854 854 855
		mu 0 3 406 407 408
		f 3 856 857 -855
		mu 0 3 407 409 408
		f 3 -858 858 859
		mu 0 3 408 409 410
		f 3 860 861 -859
		mu 0 3 409 411 410
		f 3 -862 862 863
		mu 0 3 410 411 412
		f 3 864 865 866
		mu 0 3 413 411 414
		f 3 -865 867 -863
		mu 0 3 411 413 412
		f 3 868 869 870
		mu 0 3 415 413 416
		f 3 -867 871 -870
		mu 0 3 413 414 416
		f 3 872 873 874
		mu 0 3 417 415 418
		f 3 -871 875 -874
		mu 0 3 415 416 418
		f 3 876 877 -875
		mu 0 3 418 419 417
		f 3 -878 878 879
		mu 0 3 417 419 420
		f 3 880 881 -879
		mu 0 3 421 422 423
		f 3 -882 882 883
		mu 0 3 423 422 424
		f 3 884 885 -883
		mu 0 3 422 425 424
		f 3 -885 886 887
		mu 0 3 425 422 426
		f 3 888 889 -888
		mu 0 3 426 427 425
		f 3 -889 890 891
		mu 0 3 427 426 428
		f 3 892 893 -892
		mu 0 3 428 429 427
		f 3 -893 894 895
		mu 0 3 429 428 430
		f 3 896 897 -896
		mu 0 3 430 431 429
		f 3 -897 898 899
		mu 0 3 431 430 432
		f 3 900 -900 901
		mu 0 3 433 431 432
		f 3 -901 902 903
		mu 0 3 431 433 434
		f 3 904 905 906
		mu 0 3 435 436 434
		f 3 -907 -903 907
		mu 0 3 435 434 433
		f 3 908 909 910
		mu 0 3 437 438 436
		f 3 -911 -905 911
		mu 0 3 437 436 435
		f 3 912 913 914
		mu 0 3 439 440 438
		f 3 -915 -909 915
		mu 0 3 439 438 437
		f 3 916 917 918
		mu 0 3 441 442 440
		f 3 -913 919 -919
		mu 0 3 440 439 441
		f 3 920 921 922
		mu 0 3 443 444 442
		f 3 -917 923 -923
		mu 0 3 442 441 443
		f 3 924 925 926
		mu 0 3 445 446 444
		f 3 -921 927 -927
		mu 0 3 444 443 445
		f 3 928 929 930
		mu 0 3 447 448 446
		f 3 -925 931 -931
		mu 0 3 446 445 447
		f 3 932 933 934
		mu 0 3 449 450 448
		f 3 -929 935 -935
		mu 0 3 448 447 449
		f 3 936 937 938
		mu 0 3 451 452 450
		f 3 -933 939 -939
		mu 0 3 450 449 451
		f 3 940 941 942
		mu 0 3 453 454 452
		f 3 -937 943 -943
		mu 0 3 452 451 453
		f 3 944 945 946
		mu 0 3 455 456 454
		f 3 -941 947 -947
		mu 0 3 454 453 455
		f 3 948 949 950
		mu 0 3 457 458 456
		f 3 -945 951 -951
		mu 0 3 456 455 457;
	setAttr ".fc[500:999]"
		f 3 952 953 954
		mu 0 3 459 460 458
		f 3 -949 955 -955
		mu 0 3 458 457 459
		f 3 956 957 958
		mu 0 3 172 461 460
		f 3 -959 -953 959
		mu 0 3 172 460 459
		f 3 960 -355 -367
		mu 0 3 178 172 173
		f 3 -961 961 -957
		mu 0 3 172 178 461
		f 3 962 963 -956
		mu 0 3 457 167 459
		f 3 -963 964 965
		mu 0 3 167 457 462
		f 3 -356 -960 966
		mu 0 3 168 172 459
		f 3 -967 -964 -344
		mu 0 3 168 459 167
		f 3 967 -965 -952
		mu 0 3 455 462 457
		f 3 -968 968 969
		mu 0 3 462 455 463
		f 3 970 971 972
		mu 0 3 162 463 464
		f 3 -971 973 -970
		mu 0 3 463 162 462
		f 3 -345 -966 974
		mu 0 3 163 167 462
		f 3 -975 -974 -333
		mu 0 3 163 462 162
		f 3 975 -972 976
		mu 0 3 465 464 463
		f 3 -976 977 978
		mu 0 3 464 465 466
		f 3 979 980 981
		mu 0 3 158 466 467
		f 3 -980 982 -979
		mu 0 3 466 158 464
		f 3 -334 -973 983
		mu 0 3 157 162 464
		f 3 -984 -983 -320
		mu 0 3 157 464 158
		f 3 984 985 -981
		mu 0 3 466 468 467
		f 3 -986 986 987
		mu 0 3 467 468 469
		f 3 988 989 -988
		mu 0 3 469 153 467
		f 3 -989 990 991
		mu 0 3 153 469 470
		f 3 -323 -982 992
		mu 0 3 152 158 467
		f 3 -993 -990 -309
		mu 0 3 152 467 153
		f 3 993 994 -991
		mu 0 3 469 471 470
		f 3 -995 995 996
		mu 0 3 470 471 472
		f 3 997 998 -997
		mu 0 3 472 148 470
		f 3 -998 999 1000
		mu 0 3 148 472 473
		f 3 -312 -992 1001
		mu 0 3 147 153 470
		f 3 -999 -298 -1002
		mu 0 3 470 148 147
		f 3 1002 1003 -1000
		mu 0 3 472 474 473
		f 3 -1004 1004 1005
		mu 0 3 473 474 475
		f 3 1006 1007 1008
		mu 0 3 143 475 476
		f 3 -1007 1009 -1006
		mu 0 3 475 143 473
		f 3 -301 -1001 1010
		mu 0 3 142 148 473
		f 3 -1011 -1010 -287
		mu 0 3 142 473 143
		f 3 1011 1012 -1008
		mu 0 3 475 477 476
		f 3 -1013 1013 1014
		mu 0 3 476 477 478
		f 3 1015 1016 1017
		mu 0 3 138 478 479
		f 3 -1016 1018 -1015
		mu 0 3 478 138 476
		f 3 -290 -1009 1019
		mu 0 3 137 143 476
		f 3 -1020 -1019 -276
		mu 0 3 137 476 138
		f 3 1020 1021 -1017
		mu 0 3 478 480 479
		f 3 -1022 1022 1023
		mu 0 3 479 480 481
		f 3 1024 1025 1026
		mu 0 3 133 481 482
		f 3 -1025 1027 -1024
		mu 0 3 481 133 479
		f 3 -279 -1018 1028
		mu 0 3 132 138 479
		f 3 -1029 -1028 -267
		mu 0 3 132 479 133
		f 3 1029 1030 -1026
		mu 0 3 481 483 482
		f 3 -1031 1031 1032
		mu 0 3 482 483 484
		f 3 1033 1034 1035
		mu 0 3 128 484 485
		f 3 -1034 1036 -1033
		mu 0 3 484 128 482
		f 3 -268 -1027 1037
		mu 0 3 127 133 482
		f 3 -1038 -1037 -256
		mu 0 3 127 482 128
		f 3 1038 1039 -1035
		mu 0 3 484 486 485
		f 3 -1040 1040 1041
		mu 0 3 485 486 487
		f 3 1042 1043 1044
		mu 0 3 123 485 488
		f 3 -1042 1045 -1044
		mu 0 3 485 487 488
		f 3 1046 -245 -257
		mu 0 3 128 123 122
		f 3 -1047 -1036 -1043
		mu 0 3 123 128 485
		f 3 1047 1048 -1046
		mu 0 3 487 489 488
		f 3 -1048 1049 1050
		mu 0 3 489 487 490
		f 3 1051 1052 1053
		mu 0 3 118 488 491
		f 3 -1049 1054 -1053
		mu 0 3 488 489 491
		f 3 1055 -234 -246
		mu 0 3 123 118 117
		f 3 -1056 -1045 -1052
		mu 0 3 118 123 488
		f 3 1056 1057 -1055
		mu 0 3 489 492 491
		f 3 -1057 1058 1059
		mu 0 3 492 489 493
		f 3 1060 1061 1062
		mu 0 3 113 491 494
		f 3 -1058 1063 -1062
		mu 0 3 491 492 494
		f 3 1064 -223 -235
		mu 0 3 118 113 112
		f 3 -1065 -1054 -1061
		mu 0 3 113 118 491
		f 3 1065 1066 -1064
		mu 0 3 492 495 494
		f 3 -1066 1067 1068
		mu 0 3 495 492 496
		f 3 1069 1070 1071
		mu 0 3 108 494 497
		f 3 -1067 1072 -1071
		mu 0 3 494 495 497
		f 3 1073 -212 -224
		mu 0 3 113 108 107
		f 3 -1074 -1063 -1070
		mu 0 3 108 113 494
		f 3 1074 1075 -1073
		mu 0 3 495 498 497
		f 3 -1075 1076 1077
		mu 0 3 498 495 499
		f 3 1078 1079 1080
		mu 0 3 103 497 500
		f 3 -1076 1081 -1080
		mu 0 3 497 498 500
		f 3 1082 -201 -213
		mu 0 3 108 103 102
		f 3 -1083 -1072 -1079
		mu 0 3 103 108 497
		f 3 1083 1084 1085
		mu 0 3 501 498 502
		f 3 -1084 1086 -1082
		mu 0 3 498 501 500
		f 3 1087 -1087 1088
		mu 0 3 15 500 501
		f 3 -1088 -31 1089
		mu 0 3 500 15 17
		f 3 1090 -191 -202
		mu 0 3 103 17 98
		f 3 -1091 -1081 -1090
		mu 0 3 17 103 500
		f 3 1091 1092 1093
		mu 0 3 503 502 504
		f 3 -1092 1094 -1086
		mu 0 3 502 503 501
		f 3 1095 -1095 1096
		mu 0 3 16 501 503
		f 3 -1096 -27 -1089
		mu 0 3 501 16 15
		f 3 1097 1098 1099
		mu 0 3 505 504 506
		f 3 -1093 1100 -1099
		mu 0 3 504 502 506
		f 3 1101 1102 1103
		mu 0 3 507 505 508
		f 3 -1100 1104 -1103
		mu 0 3 505 506 508
		f 3 1105 1106 1107
		mu 0 3 509 508 510
		f 3 -1106 1108 -1104
		mu 0 3 508 509 507
		f 3 -1108 1109 1110
		mu 0 3 509 510 511
		f 3 -1111 1111 1112
		mu 0 3 509 511 512
		f 3 1113 1114 -1112
		mu 0 3 511 513 512
		f 3 -1114 1115 1116
		mu 0 3 513 511 514
		f 3 1117 1118 -1117
		mu 0 3 514 515 513
		f 3 -1118 1119 1120
		mu 0 3 515 514 516
		f 3 1121 1122 -1121
		mu 0 3 516 28 515
		f 3 -1122 1123 -48
		mu 0 3 28 516 26
		f 3 1124 -1124 1125
		mu 0 3 517 26 516
		f 3 -1125 1126 1127
		mu 0 3 26 517 518
		f 3 -49 1128 1129
		mu 0 3 29 26 519
		f 3 -1128 1130 -1129
		mu 0 3 26 518 519
		f 3 1131 -1130 1132
		mu 0 3 520 29 519
		f 3 -1133 1133 1134
		mu 0 3 520 519 521
		f 3 1135 1136 1137
		mu 0 3 522 523 519
		f 3 -1138 -1131 1138
		mu 0 3 522 519 518
		f 3 1139 -1134 -1137
		mu 0 3 523 521 519
		f 3 -1140 1140 1141
		mu 0 3 521 523 524
		f 3 -1142 1142 1143
		mu 0 3 521 524 525
		f 3 1144 1145 -1143
		mu 0 3 524 526 525
		f 3 1146 1147 1148
		mu 0 3 527 528 524
		f 3 -1149 -1141 1149
		mu 0 3 527 524 523
		f 3 1150 -1145 -1148
		mu 0 3 528 526 524
		f 3 -1151 1151 1152
		mu 0 3 526 528 529
		f 3 -1153 1153 1154
		mu 0 3 526 529 530
		f 3 1155 1156 -1154
		mu 0 3 529 531 530
		f 3 1157 1158 1159
		mu 0 3 532 533 529
		f 3 -1160 -1152 1160
		mu 0 3 532 529 528
		f 3 1161 -1156 -1159
		mu 0 3 533 531 529
		f 3 -1162 1162 1163
		mu 0 3 531 533 534
		f 3 1164 1165 1166
		mu 0 3 534 535 536
		f 3 -1167 1167 -1164
		mu 0 3 534 536 531
		f 3 1168 1169 1170
		mu 0 3 537 538 534
		f 3 -1171 -1163 1171
		mu 0 3 537 534 533
		f 3 1172 -1165 -1170
		mu 0 3 538 535 534
		f 3 -1173 1173 1174
		mu 0 3 535 538 539
		f 3 1175 -916 1176
		mu 0 3 539 439 437
		f 3 -1177 1177 -1175
		mu 0 3 539 437 535
		f 3 1178 1179 1180
		mu 0 3 540 541 539
		f 3 -1181 -1174 1181
		mu 0 3 540 539 538
		f 3 1182 -1176 -1180
		mu 0 3 541 439 539
		f 3 -1183 1183 -920
		mu 0 3 439 541 441
		f 3 1184 1185 1186
		mu 0 3 542 543 541
		f 3 -1179 1187 -1187
		mu 0 3 541 540 542
		f 3 1188 1189 -924
		mu 0 3 441 543 443
		f 3 -1189 -1184 -1186
		mu 0 3 543 441 541
		f 3 1190 1191 1192
		mu 0 3 544 545 543
		f 3 -1185 1193 -1193
		mu 0 3 543 542 544
		f 3 1194 1195 -928
		mu 0 3 443 545 445
		f 3 -1195 -1190 -1192
		mu 0 3 545 443 543
		f 3 1196 1197 1198
		mu 0 3 546 547 545
		f 3 -1191 1199 -1199
		mu 0 3 545 544 546
		f 3 1200 1201 -932
		mu 0 3 445 547 447
		f 3 -1201 -1196 -1198
		mu 0 3 547 445 545
		f 3 1202 1203 1204
		mu 0 3 548 549 547
		f 3 -1197 1205 -1205
		mu 0 3 547 546 548
		f 3 1206 1207 -936
		mu 0 3 447 549 449
		f 3 -1207 -1202 -1204
		mu 0 3 549 447 547
		f 3 1208 1209 1210
		mu 0 3 468 550 549
		f 3 -1203 1211 -1211
		mu 0 3 549 548 468
		f 3 1212 1213 -940
		mu 0 3 449 550 451
		f 3 -1213 -1208 -1210
		mu 0 3 550 449 549
		f 3 -978 1214 1215
		mu 0 3 466 465 550
		f 3 -1209 -985 -1216
		mu 0 3 550 468 466
		f 3 1216 1217 -944
		mu 0 3 451 465 453
		f 3 -1217 -1214 -1215
		mu 0 3 465 451 550
		f 3 1218 1219 -1206
		mu 0 3 546 471 548
		f 3 -1219 1220 1221
		mu 0 3 471 546 551
		f 3 -987 -1212 1222
		mu 0 3 469 468 548
		f 3 -1220 -994 -1223
		mu 0 3 548 471 469
		f 3 -1200 1223 -1221
		mu 0 3 546 544 551
		f 3 -1224 1224 1225
		mu 0 3 551 544 552
		f 3 1226 1227 -1226
		mu 0 3 552 474 551
		f 3 -1227 1228 1229
		mu 0 3 474 552 553
		f 3 -996 -1222 1230
		mu 0 3 472 471 551
		f 3 -1228 -1003 -1231
		mu 0 3 551 474 472
		f 3 1231 1232 -1229
		mu 0 3 552 554 553
		f 3 -1233 1233 1234
		mu 0 3 553 554 555
		f 3 1235 1236 1237
		mu 0 3 477 555 556
		f 3 -1236 1238 -1235
		mu 0 3 555 477 553
		f 3 -1005 -1230 1239
		mu 0 3 475 474 553
		f 3 -1240 -1239 -1012
		mu 0 3 475 553 477
		f 3 1240 1241 -1237
		mu 0 3 555 557 556
		f 3 -1242 1242 1243
		mu 0 3 556 557 558
		f 3 1244 1245 1246
		mu 0 3 480 558 559
		f 3 -1245 1247 -1244
		mu 0 3 558 480 556
		f 3 -1014 -1238 1248
		mu 0 3 478 477 556
		f 3 -1249 -1248 -1021
		mu 0 3 478 556 480
		f 3 1249 1250 -1246
		mu 0 3 558 560 559
		f 3 -1251 1251 1252
		mu 0 3 559 560 561
		f 3 1253 1254 1255
		mu 0 3 483 561 562
		f 3 -1254 1256 -1253
		mu 0 3 561 483 559
		f 3 -1023 -1247 1257
		mu 0 3 481 480 559
		f 3 -1258 -1257 -1030
		mu 0 3 481 559 483
		f 3 1258 1259 -1255
		mu 0 3 561 563 562
		f 3 -1260 1260 1261
		mu 0 3 562 563 564
		f 3 1262 1263 1264
		mu 0 3 486 564 565
		f 3 -1263 1265 -1262
		mu 0 3 564 486 562
		f 3 -1032 -1256 1266
		mu 0 3 484 483 562
		f 3 -1267 -1266 -1039
		mu 0 3 484 562 486
		f 3 1267 1268 -1264
		mu 0 3 564 566 565
		f 3 -1269 1269 1270
		mu 0 3 565 566 567
		f 3 1271 1272 1273
		mu 0 3 490 567 568
		f 3 -1272 1274 -1271
		mu 0 3 567 490 565
		f 3 -1041 -1265 1275
		mu 0 3 487 486 565
		f 3 -1276 -1275 -1050
		mu 0 3 487 565 490
		f 3 1276 1277 -1273
		mu 0 3 567 569 568
		f 3 -1277 1278 1279
		mu 0 3 569 567 570
		f 3 1280 1281 1282
		mu 0 3 493 569 571
		f 3 -1281 1283 -1278
		mu 0 3 569 493 568
		f 3 1284 -1059 -1051
		mu 0 3 490 493 489
		f 3 -1285 -1274 -1284
		mu 0 3 493 490 568
		f 3 1285 1286 -1282
		mu 0 3 569 572 571
		f 3 -1287 1287 1288
		mu 0 3 571 572 573
		f 3 1289 1290 1291
		mu 0 3 496 571 574
		f 3 -1289 1292 -1291
		mu 0 3 571 573 574
		f 3 -1060 -1283 1293
		mu 0 3 492 493 571
		f 3 -1294 -1290 -1068
		mu 0 3 492 571 496
		f 3 -1107 1294 1295
		mu 0 3 510 508 574
		f 3 -1296 -1293 1296
		mu 0 3 510 574 573
		f 3 1297 1298 -1295
		mu 0 3 508 499 574
		f 3 -1298 -1105 1299
		mu 0 3 499 508 506
		f 3 1300 -1077 -1069
		mu 0 3 496 499 495
		f 3 -1301 -1292 -1299
		mu 0 3 499 496 574
		f 3 -1110 -1297 1301
		mu 0 3 511 510 573
		f 3 -1302 -1288 1302
		mu 0 3 511 573 572
		f 3 -1116 -1303 1303
		mu 0 3 514 511 572
		f 3 -1304 1304 1305
		mu 0 3 514 572 575
		f 3 1306 -1305 -1286
		mu 0 3 569 575 572
		f 3 -1307 -1280 1307
		mu 0 3 575 569 570
		f 3 -1120 -1306 1308
		mu 0 3 516 514 575
		f 3 -1309 1309 -1126
		mu 0 3 516 575 517
		f 3 1310 -1310 -1308
		mu 0 3 570 517 575
		f 3 -1311 1311 1312
		mu 0 3 517 570 576
		f 3 -1139 1313 1314
		mu 0 3 522 518 576
		f 3 -1314 -1127 -1313
		mu 0 3 576 518 517
		f 3 -1270 1315 1316
		mu 0 3 567 566 576
		f 3 -1317 -1312 -1279
		mu 0 3 567 576 570
		f 3 1317 -1315 -1316
		mu 0 3 566 522 576
		f 3 -1318 1318 1319
		mu 0 3 522 566 577
		f 3 -1150 1320 1321
		mu 0 3 527 523 577
		f 3 -1321 -1136 -1320
		mu 0 3 577 523 522
		f 3 -1261 1322 1323
		mu 0 3 564 563 577
		f 3 -1324 -1319 -1268
		mu 0 3 564 577 566
		f 3 1324 -1322 -1323
		mu 0 3 563 527 577
		f 3 -1325 1325 1326
		mu 0 3 527 563 578
		f 3 -1161 1327 1328
		mu 0 3 532 528 578
		f 3 -1328 -1147 -1327
		mu 0 3 578 528 527
		f 3 -1252 1329 1330
		mu 0 3 561 560 578
		f 3 -1331 -1326 -1259
		mu 0 3 561 578 563
		f 3 1331 -1329 -1330
		mu 0 3 560 532 578
		f 3 -1332 1332 1333
		mu 0 3 532 560 579
		f 3 -1172 1334 1335
		mu 0 3 537 533 579
		f 3 -1335 -1158 -1334
		mu 0 3 579 533 532
		f 3 -1243 1336 1337
		mu 0 3 558 557 579
		f 3 -1338 -1333 -1250
		mu 0 3 558 579 560
		f 3 1338 -1336 -1337
		mu 0 3 557 537 579
		f 3 -1339 1339 1340
		mu 0 3 537 557 580
		f 3 -1182 1341 1342
		mu 0 3 540 538 580
		f 3 -1342 -1169 -1341
		mu 0 3 580 538 537
		f 3 -1234 1343 1344
		mu 0 3 555 554 580
		f 3 -1345 -1340 -1241
		mu 0 3 555 580 557
		f 3 1345 -1343 -1344
		mu 0 3 554 540 580
		f 3 -1346 1346 -1188
		mu 0 3 540 554 542
		f 3 1347 -1225 -1194
		mu 0 3 542 552 544
		f 3 -1348 -1347 -1232
		mu 0 3 552 542 554
		f 3 1348 -908 1349
		mu 0 3 536 435 433
		f 3 -1350 1350 1351
		mu 0 3 536 433 581
		f 3 1352 1353 -1157
		mu 0 3 531 581 530
		f 3 -1353 -1168 -1352
		mu 0 3 581 531 536
		f 3 1354 -1349 -1166
		mu 0 3 535 435 536
		f 3 -1355 -1178 -912
		mu 0 3 435 535 437
		f 3 -1351 -902 1355
		mu 0 3 581 433 432
		f 3 -1356 1356 1357
		mu 0 3 581 432 582
		f 3 1358 1359 1360
		mu 0 3 530 582 583
		f 3 -1359 -1354 -1358
		mu 0 3 582 530 581
		f 3 1361 1362 1363
		mu 0 3 583 584 585
		f 3 -1362 -1360 1364
		mu 0 3 584 583 582
		f 3 1365 -1364 1366
		mu 0 3 586 583 585
		f 3 -1366 1367 1368
		mu 0 3 583 586 525
		f 3 1369 -1369 -1146
		mu 0 3 526 583 525
		f 3 -1155 -1361 -1370
		mu 0 3 526 530 583
		f 3 1370 1371 1372
		mu 0 3 586 587 588
		f 3 -1371 -1367 1373
		mu 0 3 587 586 585
		f 3 1374 -1135 1375
		mu 0 3 586 520 521
		f 3 -1376 -1144 -1368
		mu 0 3 586 521 525
		f 3 1376 1377 1378
		mu 0 3 588 589 590
		f 3 -1377 -1372 1379
		mu 0 3 589 588 587
		f 3 1380 1381 -1379
		mu 0 3 590 30 588
		f 3 -1381 1382 -54
		mu 0 3 30 590 33
		f 3 1383 1384 1385
		mu 0 3 591 589 592
		f 3 -1384 1386 -1378
		mu 0 3 589 591 590
		f 3 1387 -1387 1388
		mu 0 3 35 590 591
		f 3 -1388 -57 -1383
		mu 0 3 590 35 33
		f 3 1389 1390 1391
		mu 0 3 593 594 591
		f 3 -1392 -1386 1392
		mu 0 3 593 591 592
		f 3 1393 -1391 1394
		mu 0 3 37 591 594
		f 3 -1394 -61 -1389
		mu 0 3 591 37 35
		f 3 1395 1396 1397
		mu 0 3 595 596 597
		f 3 -1390 1398 -1397
		mu 0 3 596 598 597
		f 3 1399 1400 -67
		mu 0 3 41 595 38
		f 3 -1400 -1395 -1396
		mu 0 3 595 41 596
		f 3 1401 1402 1403
		mu 0 3 595 599 600
		f 3 -1402 -1398 1404
		mu 0 3 599 595 597
		f 3 1405 -1404 1406
		mu 0 3 43 595 600
		f 3 -1406 -70 -1401
		mu 0 3 595 43 38
		f 3 1407 1408 1409
		mu 0 3 600 601 602
		f 3 -1408 -1403 1410
		mu 0 3 601 600 599
		f 3 1411 -1407 -1410
		mu 0 3 602 43 600
		f 3 -1412 1412 -75
		mu 0 3 43 602 44
		f 3 1413 1414 1415
		mu 0 3 603 604 602
		f 3 -1416 -1409 1416
		mu 0 3 603 602 601
		f 3 1417 -1413 -1415
		mu 0 3 604 44 602
		f 3 -1418 1418 -79
		mu 0 3 44 604 46
		f 3 1419 1420 1421
		mu 0 3 605 606 604
		f 3 -1422 -1414 1422
		mu 0 3 605 604 603
		f 3 1423 -1419 -1421
		mu 0 3 606 46 604
		f 3 -1424 1424 -83
		mu 0 3 46 606 48
		f 3 1425 1426 1427
		mu 0 3 607 608 606
		f 3 -1428 -1420 1428
		mu 0 3 607 606 605
		f 3 1429 -1425 -1427
		mu 0 3 608 48 606
		f 3 -1430 1430 -87
		mu 0 3 48 608 50
		f 3 1431 1432 1433
		mu 0 3 609 610 608
		f 3 -1434 -1426 1434
		mu 0 3 609 608 607
		f 3 1435 1436 -91
		mu 0 3 50 610 52
		f 3 -1436 -1431 -1433
		mu 0 3 610 50 608
		f 3 1437 1438 1439
		mu 0 3 611 612 610
		f 3 -1432 1440 -1440
		mu 0 3 610 609 611
		f 3 1441 1442 -95
		mu 0 3 52 612 54
		f 3 -1442 -1437 -1439
		mu 0 3 612 52 610
		f 3 1443 1444 1445
		mu 0 3 613 611 614
		f 3 -1444 1446 -1438
		mu 0 3 611 613 612
		f 3 1447 -99 -1443
		mu 0 3 612 56 54
		f 3 -1448 -1447 1448
		mu 0 3 56 612 613
		f 3 1449 1450 1451
		mu 0 3 615 614 616
		f 3 -1450 1452 -1446
		mu 0 3 614 615 613
		f 3 -103 -1449 1453
		mu 0 3 59 56 613
		f 3 -1454 -1453 1454
		mu 0 3 59 613 615
		f 3 1455 1456 -1452
		mu 0 3 616 617 615
		f 3 -1456 1457 1458
		mu 0 3 617 616 618
		f 3 -106 -1455 1459
		mu 0 3 61 59 615
		f 3 -1457 1460 -1460
		mu 0 3 615 617 61
		f 3 1461 1462 -1459
		mu 0 3 618 619 617
		f 3 -1462 1463 1464
		mu 0 3 619 618 620
		f 3 -110 -1461 1465
		mu 0 3 63 61 617
		f 3 -1463 1466 -1466
		mu 0 3 617 619 63
		f 3 1467 1468 -1465
		mu 0 3 620 621 619
		f 3 -1468 1469 1470
		mu 0 3 621 620 622
		f 3 -1467 1471 -114
		mu 0 3 63 619 65
		f 3 -1469 1472 -1472
		mu 0 3 619 621 65
		f 3 1473 1474 -1471
		mu 0 3 622 623 621
		f 3 -1474 1475 1476
		mu 0 3 623 622 624
		f 3 -1473 1477 -118
		mu 0 3 65 621 67
		f 3 -1475 1478 -1478
		mu 0 3 621 623 67
		f 3 1479 1480 -1477
		mu 0 3 624 625 623
		f 3 -1480 1481 1482
		mu 0 3 625 624 626
		f 3 -1479 1483 -122
		mu 0 3 67 623 69
		f 3 -1481 1484 -1484
		mu 0 3 623 625 69
		f 3 1485 1486 -1483
		mu 0 3 626 627 625
		f 3 -1486 1487 1488
		mu 0 3 627 626 628
		f 3 -1485 1489 -126
		mu 0 3 69 625 71
		f 3 -1487 1490 -1490
		mu 0 3 625 627 71
		f 3 1491 1492 -1489
		mu 0 3 628 629 627
		f 3 -1492 1493 1494
		mu 0 3 629 628 630
		f 3 1495 1496 -1493
		mu 0 3 629 73 627
		f 3 -1491 -1497 -130
		mu 0 3 71 627 73
		f 3 1497 1498 -1495
		mu 0 3 630 631 629
		f 3 -1498 1499 1500
		mu 0 3 631 630 632
		f 3 1501 1502 -1499
		mu 0 3 631 75 629
		f 3 -1503 -134 -1496
		mu 0 3 629 75 73
		f 3 1503 1504 -1501
		mu 0 3 632 633 631
		f 3 -1504 1505 1506
		mu 0 3 633 632 634
		f 3 1507 1508 -1505
		mu 0 3 633 77 631
		f 3 -1509 -137 -1502
		mu 0 3 631 77 75
		f 3 1509 1510 -1507
		mu 0 3 634 635 633
		f 3 -1510 1511 1512
		mu 0 3 635 634 636
		f 3 -142 -1508 1513
		mu 0 3 79 77 633
		f 3 -1511 1514 -1514
		mu 0 3 633 635 79
		f 3 1515 1516 -1513
		mu 0 3 636 637 635
		f 3 -1516 1517 1518
		mu 0 3 637 636 638
		f 3 -1515 1519 -146
		mu 0 3 79 635 81
		f 3 -1517 1520 -1520
		mu 0 3 635 637 81
		f 3 1521 1522 -1519
		mu 0 3 638 86 637
		f 3 -1522 1523 1524
		mu 0 3 86 638 639
		f 3 -1521 1525 -150
		mu 0 3 81 637 83
		f 3 -1523 -160 -1526
		mu 0 3 637 86 83
		f 3 1526 -1524 1527
		mu 0 3 640 639 638
		f 3 -1527 1528 1529
		mu 0 3 639 640 641
		f 3 1530 1531 -1530
		mu 0 3 641 642 639
		f 3 -1532 1532 1533
		mu 0 3 639 642 90
		f 3 -1525 1534 -161
		mu 0 3 86 639 87
		f 3 -1534 -167 -1535
		mu 0 3 639 90 87
		f 3 1535 1536 -1531
		mu 0 3 641 373 642
		f 3 -1536 1537 -790
		mu 0 3 373 641 376
		f 3 -788 1538 -1537
		mu 0 3 373 371 642
		f 3 -1539 1539 1540
		mu 0 3 642 371 643
		f 3 1541 1542 -168
		mu 0 3 90 643 89
		f 3 -1542 -1533 -1541
		mu 0 3 643 90 642
		f 3 -784 1543 -1540
		mu 0 3 371 369 643
		f 3 -1544 1544 1545
		mu 0 3 643 369 644
		f 3 1546 -1543 -1546
		mu 0 3 644 89 643
		f 3 -1547 1547 -171
		mu 0 3 89 644 91
		f 3 -780 1548 -1545
		mu 0 3 369 367 644
		f 3 -1549 1549 1550
		mu 0 3 644 367 645
		f 3 1551 -1548 -1551
		mu 0 3 645 91 644
		f 3 -1552 1552 -177
		mu 0 3 91 645 93
		f 3 1553 -776 1554
		mu 0 3 646 367 366
		f 3 -1554 1555 -1550
		mu 0 3 367 646 645
		f 3 -1553 1556 -183
		mu 0 3 93 645 96
		f 3 -1557 -1556 1557
		mu 0 3 96 645 646
		f 3 1558 -771 1559
		mu 0 3 647 366 364
		f 3 -1559 1560 -1555
		mu 0 3 366 647 646
		f 3 1561 -1561 1562
		mu 0 3 648 646 647
		f 3 -1558 -1562 1563
		mu 0 3 96 646 648
		f 3 1564 -1564 1565
		mu 0 3 100 96 648
		f 3 -1565 -193 -184
		mu 0 3 96 100 95
		f 3 1566 1567 1568
		mu 0 3 649 647 650
		f 3 -1567 1569 -1563
		mu 0 3 647 649 648
		f 3 1570 -1570 1571
		mu 0 3 651 648 649
		f 3 1572 -1566 -1571
		mu 0 3 651 100 648
		f 3 1573 -1573 1574
		mu 0 3 105 100 651
		f 3 -1574 -204 -194
		mu 0 3 100 105 99
		f 3 1575 1576 1577
		mu 0 3 652 649 653
		f 3 -1576 1578 -1572
		mu 0 3 649 652 651
		f 3 1579 -1579 1580
		mu 0 3 654 651 652
		f 3 1581 -1575 -1580
		mu 0 3 654 105 651
		f 3 1582 -1582 1583
		mu 0 3 110 105 654
		f 3 -1583 -215 -205
		mu 0 3 105 110 104
		f 3 1584 1585 1586
		mu 0 3 655 652 656
		f 3 -1585 1587 -1581
		mu 0 3 652 655 654
		f 3 1588 -1588 1589
		mu 0 3 657 654 655
		f 3 -1589 1590 -1584
		mu 0 3 654 657 110
		f 3 1591 -1591 1592
		mu 0 3 115 110 657
		f 3 -1592 -226 -216
		mu 0 3 110 115 109
		f 3 1593 1594 1595
		mu 0 3 658 655 659
		f 3 -1594 1596 -1590
		mu 0 3 655 658 657
		f 3 1597 -1597 1598
		mu 0 3 660 657 658
		f 3 -1598 1599 -1593
		mu 0 3 657 660 115
		f 3 1600 -1600 1601
		mu 0 3 120 115 660
		f 3 -1601 -237 -227
		mu 0 3 115 120 114
		f 3 1602 1603 1604
		mu 0 3 661 658 662
		f 3 -1603 1605 -1599
		mu 0 3 658 661 660
		f 3 1606 -1606 1607
		mu 0 3 663 660 661
		f 3 -1607 1608 -1602
		mu 0 3 660 663 120
		f 3 1609 -1609 1610
		mu 0 3 125 120 663
		f 3 -1610 -248 -238
		mu 0 3 120 125 119
		f 3 1611 1612 1613
		mu 0 3 664 661 665
		f 3 -1612 1614 -1608
		mu 0 3 661 664 663
		f 3 1615 -1615 1616
		mu 0 3 666 663 664
		f 3 -1616 1617 -1611
		mu 0 3 663 666 125
		f 3 1618 -1618 1619
		mu 0 3 130 125 666
		f 3 -1619 -259 -249
		mu 0 3 125 130 124
		f 3 1620 1621 1622
		mu 0 3 667 664 668
		f 3 -1621 1623 -1617
		mu 0 3 664 667 666
		f 3 1624 -1624 1625
		mu 0 3 669 666 667
		f 3 -1625 1626 -1620
		mu 0 3 666 669 130
		f 3 1627 -1627 1628
		mu 0 3 134 130 669
		f 3 -1628 -272 -260
		mu 0 3 130 134 129
		f 3 1629 1630 1631
		mu 0 3 670 667 671
		f 3 -1630 1632 -1626
		mu 0 3 667 670 669
		f 3 1633 -1633 1634
		mu 0 3 672 669 670
		f 3 -1634 1635 -1629
		mu 0 3 669 672 134
		f 3 1636 1637 -283
		mu 0 3 135 672 139
		f 3 -1637 -269 -1636
		mu 0 3 672 135 134
		f 3 1638 1639 1640
		mu 0 3 673 670 674
		f 3 -1639 1641 -1635
		mu 0 3 670 673 672
		f 3 1642 -1642 1643
		mu 0 3 675 672 673
		f 3 -1643 1644 -1638
		mu 0 3 672 675 139
		f 3 -294 1645 1646
		mu 0 3 144 140 675
		f 3 -1646 -280 -1645
		mu 0 3 675 140 139
		f 3 1647 1648 1649
		mu 0 3 676 673 677
		f 3 -1648 1650 -1644
		mu 0 3 673 676 675
		f 3 1651 -1647 -1651
		mu 0 3 676 144 675
		f 3 -1652 1652 1653
		mu 0 3 144 676 678
		f 3 -305 1654 1655
		mu 0 3 149 145 678
		f 3 -1655 -291 -1654
		mu 0 3 678 145 144
		f 3 1656 1657 1658
		mu 0 3 679 680 678
		f 3 -1659 -1653 1659
		mu 0 3 679 678 676
		f 3 1660 -1656 -1658
		mu 0 3 680 149 678
		f 3 -1661 1661 1662
		mu 0 3 149 680 681
		f 3 -316 1663 1664
		mu 0 3 154 150 681
		f 3 -1664 -302 -1663
		mu 0 3 681 150 149
		f 3 1665 1666 1667
		mu 0 3 682 683 681
		f 3 -1668 -1662 1668
		mu 0 3 682 681 680
		f 3 1669 -1665 -1667
		mu 0 3 683 154 681
		f 3 -1670 1670 1671
		mu 0 3 154 683 684
		f 3 -327 1672 1673
		mu 0 3 159 155 684
		f 3 -1673 -313 -1672
		mu 0 3 684 155 154
		f 3 1674 1675 1676
		mu 0 3 685 686 684
		f 3 -1677 -1671 1677
		mu 0 3 685 684 683
		f 3 1678 -1674 -1676
		mu 0 3 686 159 684
		f 3 -1679 1679 1680
		mu 0 3 159 686 687
		f 3 -338 1681 1682
		mu 0 3 164 160 687
		f 3 -1682 -324 -1681
		mu 0 3 687 160 159
		f 3 1683 1684 1685
		mu 0 3 688 689 687
		f 3 -1686 -1680 1686
		mu 0 3 688 687 686;
	setAttr ".fc[1000:1499]"
		f 3 1687 -1683 -1685
		mu 0 3 689 164 687
		f 3 -1688 1688 1689
		mu 0 3 164 689 690
		f 3 -349 1690 1691
		mu 0 3 169 165 690
		f 3 -1691 -335 -1690
		mu 0 3 690 165 164
		f 3 1692 1693 1694
		mu 0 3 691 692 690
		f 3 -1695 -1689 1695
		mu 0 3 691 690 689
		f 3 1696 -1692 -1694
		mu 0 3 692 169 690
		f 3 -1697 1697 1698
		mu 0 3 169 692 693
		f 3 -360 1699 1700
		mu 0 3 174 170 693
		f 3 -1700 -346 -1699
		mu 0 3 693 170 169
		f 3 1701 1702 1703
		mu 0 3 694 695 693
		f 3 -1704 -1698 1704
		mu 0 3 694 693 692
		f 3 1705 -1701 -1703
		mu 0 3 695 174 693
		f 3 -1706 1706 1707
		mu 0 3 174 695 696
		f 3 -371 1708 1709
		mu 0 3 179 175 696
		f 3 -1709 -357 -1708
		mu 0 3 696 175 174
		f 3 1710 1711 1712
		mu 0 3 697 698 696
		f 3 -1713 -1707 1713
		mu 0 3 697 696 695
		f 3 1714 -1710 -1712
		mu 0 3 698 179 696
		f 3 -1715 1715 -375
		mu 0 3 179 698 181
		f 3 1716 1717 1718
		mu 0 3 699 700 698
		f 3 -1719 -1711 1719
		mu 0 3 699 698 697
		f 3 1720 -1716 -1718
		mu 0 3 700 181 698
		f 3 -1721 1721 -377
		mu 0 3 181 700 184
		f 3 1722 1723 1724
		mu 0 3 701 702 700
		f 3 -1725 -1717 1725
		mu 0 3 701 700 699
		f 3 1726 -1722 -1724
		mu 0 3 702 184 700
		f 3 -1727 1727 -381
		mu 0 3 184 702 186
		f 3 1728 1729 1730
		mu 0 3 703 704 702
		f 3 -1731 -1723 1731
		mu 0 3 703 702 701
		f 3 1732 -1728 -1730
		mu 0 3 704 186 702
		f 3 -1733 1733 -385
		mu 0 3 186 704 188
		f 3 1734 1735 1736
		mu 0 3 705 706 704
		f 3 -1737 -1729 1737
		mu 0 3 705 704 703
		f 3 1738 -1734 -1736
		mu 0 3 706 188 704
		f 3 -1739 1739 -389
		mu 0 3 188 706 190
		f 3 1740 1741 1742
		mu 0 3 707 708 706
		f 3 -1743 -1735 1743
		mu 0 3 707 706 705
		f 3 1744 -1740 -1742
		mu 0 3 708 190 706
		f 3 -1745 1745 -395
		mu 0 3 190 708 191
		f 3 1746 1747 1748
		mu 0 3 709 710 708
		f 3 -1749 -1741 1749
		mu 0 3 709 708 707
		f 3 1750 -1746 -1748
		mu 0 3 710 191 708
		f 3 -1751 1751 -397
		mu 0 3 191 710 194
		f 3 1752 1753 1754
		mu 0 3 711 712 710
		f 3 -1755 -1747 1755
		mu 0 3 711 710 709
		f 3 1756 -1752 -1754
		mu 0 3 712 194 710
		f 3 -1757 1757 -401
		mu 0 3 194 712 196
		f 3 1758 1759 1760
		mu 0 3 713 714 712
		f 3 -1761 -1753 1761
		mu 0 3 713 712 711
		f 3 1762 -1758 -1760
		mu 0 3 714 196 712
		f 3 -1763 1763 -405
		mu 0 3 196 714 198
		f 3 1764 1765 1766
		mu 0 3 715 716 714
		f 3 -1767 -1759 1767
		mu 0 3 715 714 713
		f 3 1768 -1766 1769
		mu 0 3 200 714 716
		f 3 -1769 -409 -1764
		mu 0 3 714 200 198
		f 3 1770 1771 1772
		mu 0 3 717 718 716
		f 3 -1773 -1765 1773
		mu 0 3 717 716 715
		f 3 1774 -1772 1775
		mu 0 3 202 716 718
		f 3 -1775 -413 -1770
		mu 0 3 716 202 200
		f 3 1776 1777 1778
		mu 0 3 719 720 718
		f 3 -1779 -1771 1779
		mu 0 3 719 718 717
		f 3 1780 -1778 1781
		mu 0 3 204 718 720
		f 3 -1781 -417 -1776
		mu 0 3 718 204 202
		f 3 1782 1783 1784
		mu 0 3 721 717 722
		f 3 -1783 1785 -1780
		mu 0 3 717 721 719
		f 3 1786 1787 1788
		mu 0 3 723 724 719
		f 3 -1789 -1786 1789
		mu 0 3 723 719 721
		f 3 1790 -1777 -1788
		mu 0 3 724 720 719
		f 3 -1791 1791 1792
		mu 0 3 720 724 210
		f 3 1793 1794 1795
		mu 0 3 725 726 724
		f 3 -1796 -1787 1796
		mu 0 3 725 724 723
		f 3 1797 -1792 -1795
		mu 0 3 726 210 724
		f 3 -1798 1798 -428
		mu 0 3 210 726 207
		f 3 1799 1800 1801
		mu 0 3 727 728 726
		f 3 -1802 -1794 1802
		mu 0 3 727 726 725
		f 3 1803 -1799 -1801
		mu 0 3 728 207 726
		f 3 -1804 1804 -430
		mu 0 3 207 728 212
		f 3 1805 1806 1807
		mu 0 3 729 730 728
		f 3 -1808 -1800 1808
		mu 0 3 729 728 727
		f 3 1809 -1805 -1807
		mu 0 3 730 212 728
		f 3 -1810 1810 -434
		mu 0 3 212 730 214
		f 3 1811 1812 1813
		mu 0 3 731 732 730
		f 3 -1814 -1806 1814
		mu 0 3 731 730 729
		f 3 1815 -1811 -1813
		mu 0 3 732 214 730
		f 3 -1816 1816 -438
		mu 0 3 214 732 216
		f 3 1817 1818 1819
		mu 0 3 733 734 732
		f 3 -1820 -1812 1820
		mu 0 3 733 732 731
		f 3 1821 -1817 -1819
		mu 0 3 734 216 732
		f 3 -1822 1822 -444
		mu 0 3 216 734 217
		f 3 1823 1824 1825
		mu 0 3 735 736 734
		f 3 -1826 -1818 1826
		mu 0 3 735 734 733
		f 3 1827 -1823 -1825
		mu 0 3 736 217 734
		f 3 -1828 1828 -448
		mu 0 3 217 736 219
		f 3 1829 1830 1831
		mu 0 3 737 738 736
		f 3 -1832 -1824 1832
		mu 0 3 737 736 735
		f 3 1833 -1829 -1831
		mu 0 3 738 219 736
		f 3 -1834 1834 -452
		mu 0 3 219 738 221
		f 3 1835 1836 1837
		mu 0 3 739 740 738
		f 3 -1838 -1830 1838
		mu 0 3 739 738 737
		f 3 1839 -1835 -1837
		mu 0 3 740 221 738
		f 3 -1840 1840 -456
		mu 0 3 221 740 223
		f 3 1841 1842 1843
		mu 0 3 741 742 740
		f 3 -1844 -1836 1844
		mu 0 3 741 740 739
		f 3 1845 -1841 -1843
		mu 0 3 742 223 740
		f 3 -1846 1846 -460
		mu 0 3 223 742 225
		f 3 1847 1848 -476
		mu 0 3 232 741 234
		f 3 -1848 1849 -1842
		mu 0 3 741 232 742
		f 3 1850 -1850 -472
		mu 0 3 227 742 232
		f 3 -1851 -464 -1847
		mu 0 3 742 227 225
		f 3 1851 1852 1853
		mu 0 3 743 739 744
		f 3 -1852 1854 -1845
		mu 0 3 739 743 741
		f 3 1855 1856 -480
		mu 0 3 234 743 236
		f 3 -1856 -1849 -1855
		mu 0 3 743 234 741
		f 3 1857 1858 -498
		mu 0 3 242 744 243
		f 3 -1858 1859 -1854
		mu 0 3 744 242 743
		f 3 1860 -482 -1857
		mu 0 3 743 238 236
		f 3 -1861 -1860 -495
		mu 0 3 238 743 242
		f 3 -1839 1861 -1853
		mu 0 3 739 737 744
		f 3 -1862 1862 1863
		mu 0 3 744 737 745
		f 3 1864 1865 1866
		mu 0 3 243 745 746
		f 3 -1865 -1859 -1864
		mu 0 3 745 243 744
		f 3 1867 1868 -1866
		mu 0 3 745 747 746
		f 3 -1869 1869 1870
		mu 0 3 746 747 748
		f 3 1871 1872 1873
		mu 0 3 246 748 749
		f 3 -1872 1874 -1871
		mu 0 3 748 246 746
		f 3 1875 -500 -1867
		mu 0 3 746 244 243
		f 3 -1876 -1875 -505
		mu 0 3 244 746 246
		f 3 1876 1877 -1873
		mu 0 3 748 750 749
		f 3 -1878 1878 1879
		mu 0 3 749 750 751
		f 3 1880 1881 1882
		mu 0 3 752 751 753
		f 3 -1881 1883 -1880
		mu 0 3 751 752 749
		f 3 -507 -1874 1884
		mu 0 3 247 246 749
		f 3 -1885 -1884 1885
		mu 0 3 247 749 752
		f 3 1886 1887 1888
		mu 0 3 754 753 755
		f 3 -1887 1889 -1883
		mu 0 3 753 754 752
		f 3 -510 -1886 1890
		mu 0 3 249 247 752
		f 3 -1891 -1890 1891
		mu 0 3 249 752 754
		f 3 1892 1893 1894
		mu 0 3 756 755 757
		f 3 -1893 1895 -1889
		mu 0 3 755 756 754
		f 3 -516 -1892 1896
		mu 0 3 251 249 754
		f 3 -1897 -1896 1897
		mu 0 3 251 754 756
		f 3 1898 1899 1900
		mu 0 3 758 757 759
		f 3 -1899 1901 -1895
		mu 0 3 757 758 756
		f 3 -522 -1898 1902
		mu 0 3 253 251 756
		f 3 -1903 -1902 1903
		mu 0 3 253 756 758
		f 3 1904 1905 1906
		mu 0 3 760 759 761
		f 3 -1905 1907 -1901
		mu 0 3 759 760 758
		f 3 1908 -1904 1909
		mu 0 3 762 253 758
		f 3 -1910 -1908 1910
		mu 0 3 762 758 760
		f 3 1911 1912 1913
		mu 0 3 266 760 763
		f 3 -1912 1914 -1911
		mu 0 3 760 266 762
		f 3 -557 1915 1916
		mu 0 3 264 256 762
		f 3 -1917 -1915 -562
		mu 0 3 264 762 266
		f 3 1917 -1909 -1916
		mu 0 3 256 253 762
		f 3 -1918 -529 -523
		mu 0 3 253 256 252
		f 3 -1907 1918 -1913
		mu 0 3 760 761 763
		f 3 -1919 1919 1920
		mu 0 3 763 761 764
		f 3 1921 1922 1923
		mu 0 3 765 764 766
		f 3 -1922 1924 -1921
		mu 0 3 764 765 763
		f 3 -564 -1914 1925
		mu 0 3 267 266 763
		f 3 -1926 -1925 1926
		mu 0 3 267 763 765
		f 3 1927 1928 1929
		mu 0 3 767 766 768
		f 3 -1928 1930 -1924
		mu 0 3 766 767 765
		f 3 -567 -1927 1931
		mu 0 3 269 267 765
		f 3 -1932 -1931 1932
		mu 0 3 269 765 767
		f 3 1933 1934 1935
		mu 0 3 769 768 770
		f 3 -1934 1936 -1930
		mu 0 3 768 769 767
		f 3 -573 -1933 1937
		mu 0 3 271 269 767
		f 3 -1938 -1937 1938
		mu 0 3 271 767 769
		f 3 1939 1940 1941
		mu 0 3 771 770 772
		f 3 -1940 1942 -1936
		mu 0 3 770 771 769
		f 3 -579 -1939 1943
		mu 0 3 273 271 769
		f 3 -1944 -1943 1944
		mu 0 3 273 769 771
		f 3 1945 1946 1947
		mu 0 3 773 772 774
		f 3 -1946 1948 -1942
		mu 0 3 772 773 771
		f 3 1949 -1945 1950
		mu 0 3 775 273 771
		f 3 -1951 -1949 1951
		mu 0 3 775 771 773
		f 3 1952 1953 -621
		mu 0 3 289 773 291
		f 3 -1953 1954 -1952
		mu 0 3 773 289 775
		f 3 1955 1956 1957
		mu 0 3 287 276 775
		f 3 -1958 -1955 -617
		mu 0 3 287 775 289
		f 3 1958 -1950 -1957
		mu 0 3 276 273 775
		f 3 -1959 -586 -580
		mu 0 3 273 276 272
		f 3 1959 1960 -625
		mu 0 3 291 774 293
		f 3 -1960 -1954 -1948
		mu 0 3 774 291 773
		f 3 1961 1962 -1947
		mu 0 3 772 776 774
		f 3 -1963 1963 1964
		mu 0 3 774 776 777
		f 3 1965 1966 -629
		mu 0 3 293 777 295
		f 3 -1966 -1961 -1965
		mu 0 3 777 293 774
		f 3 1967 1968 -1964
		mu 0 3 776 778 777
		f 3 -1969 1969 1970
		mu 0 3 777 778 779
		f 3 1971 1972 -633
		mu 0 3 295 779 297
		f 3 -1972 -1967 -1971
		mu 0 3 779 295 777
		f 3 1973 1974 -1970
		mu 0 3 778 780 779
		f 3 -1975 1975 1976
		mu 0 3 779 780 781
		f 3 1977 1978 -637
		mu 0 3 297 781 299
		f 3 -1978 -1973 -1977
		mu 0 3 781 297 779
		f 3 1979 1980 -1976
		mu 0 3 780 782 781
		f 3 -1981 1981 1982
		mu 0 3 781 782 783
		f 3 1983 1984 -641
		mu 0 3 299 783 301
		f 3 -1984 -1979 -1983
		mu 0 3 783 299 781
		f 3 1985 1986 -1982
		mu 0 3 782 784 783
		f 3 -1987 1987 1988
		mu 0 3 783 784 785
		f 3 1989 1990 -645
		mu 0 3 301 785 303
		f 3 -1990 -1985 -1989
		mu 0 3 785 301 783
		f 3 1991 1992 -1988
		mu 0 3 784 786 785
		f 3 -1993 1993 1994
		mu 0 3 785 786 787
		f 3 1995 1996 -649
		mu 0 3 303 787 305
		f 3 -1996 -1991 -1995
		mu 0 3 787 303 785
		f 3 1997 1998 -1994
		mu 0 3 786 788 787
		f 3 -1999 1999 2000
		mu 0 3 787 788 789
		f 3 2001 2002 -653
		mu 0 3 305 789 307
		f 3 -2002 -1997 -2001
		mu 0 3 789 305 787
		f 3 2003 2004 -2000
		mu 0 3 788 790 789
		f 3 -2005 2005 2006
		mu 0 3 789 790 791
		f 3 2007 2008 -657
		mu 0 3 307 791 309
		f 3 -2008 -2003 -2007
		mu 0 3 791 307 789
		f 3 2009 2010 -2006
		mu 0 3 790 792 791
		f 3 -2011 2011 2012
		mu 0 3 791 792 793
		f 3 2013 2014 -661
		mu 0 3 309 793 311
		f 3 -2014 -2009 -2013
		mu 0 3 793 309 791
		f 3 2015 2016 -2012
		mu 0 3 792 794 793
		f 3 -2016 2017 2018
		mu 0 3 794 792 795
		f 3 2019 2020 -665
		mu 0 3 311 794 313
		f 3 -2020 -2015 -2017
		mu 0 3 794 311 793
		f 3 2021 2022 -2019
		mu 0 3 795 796 794
		f 3 -2022 2023 2024
		mu 0 3 796 795 797
		f 3 -2021 2025 -669
		mu 0 3 313 794 315
		f 3 -2023 2026 -2026
		mu 0 3 794 796 315
		f 3 2027 2028 -2025
		mu 0 3 797 798 796
		f 3 -2028 2029 2030
		mu 0 3 798 797 799
		f 3 -2027 2031 -674
		mu 0 3 315 796 317
		f 3 -2029 2032 -2032
		mu 0 3 796 798 317
		f 3 2033 2034 -2031
		mu 0 3 799 800 798
		f 3 -2034 2035 2036
		mu 0 3 800 799 801
		f 3 -2033 2037 -678
		mu 0 3 317 798 319
		f 3 -2035 2038 -2038
		mu 0 3 798 800 319
		f 3 2039 2040 -2037
		mu 0 3 801 802 800
		f 3 -2040 2041 2042
		mu 0 3 802 801 803
		f 3 -2039 2043 2044
		mu 0 3 319 800 804
		f 3 -2041 2045 -2044
		mu 0 3 800 802 804
		f 3 2046 2047 -2046
		mu 0 3 802 805 804
		f 3 -2047 2048 2049
		mu 0 3 805 802 806
		f 3 2050 2051 -691
		mu 0 3 323 804 326
		f 3 -2048 2052 -2052
		mu 0 3 804 805 326
		f 3 2053 -685 -679
		mu 0 3 319 323 320
		f 3 -2054 -2045 -2051
		mu 0 3 323 319 804
		f 3 2054 2055 -2050
		mu 0 3 806 807 805
		f 3 -2055 2056 2057
		mu 0 3 807 806 808
		f 3 -2053 2058 -695
		mu 0 3 326 805 328
		f 3 -2056 2059 -2059
		mu 0 3 805 807 328
		f 3 2060 2061 -2058
		mu 0 3 808 809 807
		f 3 -2061 2062 2063
		mu 0 3 809 808 810
		f 3 -2060 2064 -699
		mu 0 3 328 807 330
		f 3 -2062 2065 -2065
		mu 0 3 807 809 330
		f 3 2066 2067 -2064
		mu 0 3 810 811 809
		f 3 -2067 2068 2069
		mu 0 3 811 810 812
		f 3 -2066 2070 -703
		mu 0 3 330 809 332
		f 3 -2068 2071 -2071
		mu 0 3 809 811 332
		f 3 2072 2073 -2070
		mu 0 3 812 813 811
		f 3 -2073 2074 2075
		mu 0 3 813 812 814
		f 3 -2072 2076 -707
		mu 0 3 332 811 334
		f 3 -2074 2077 -2077
		mu 0 3 811 813 334
		f 3 2078 2079 -2076
		mu 0 3 814 815 813
		f 3 -2079 2080 2081
		mu 0 3 815 814 816
		f 3 -2078 2082 -711
		mu 0 3 334 813 336
		f 3 -2080 2083 -2083
		mu 0 3 813 815 336
		f 3 2084 2085 -2082
		mu 0 3 816 817 815
		f 3 -2085 2086 2087
		mu 0 3 817 816 818
		f 3 -2084 2088 -715
		mu 0 3 336 815 338
		f 3 -2086 2089 -2089
		mu 0 3 815 817 338
		f 3 2090 2091 -2088
		mu 0 3 818 819 817
		f 3 -2091 2092 2093
		mu 0 3 819 818 820
		f 3 -2090 2094 -719
		mu 0 3 338 817 340
		f 3 -2092 2095 -2095
		mu 0 3 817 819 340
		f 3 2096 2097 -2094
		mu 0 3 820 821 819
		f 3 -2097 2098 2099
		mu 0 3 821 820 822
		f 3 -2096 2100 -723
		mu 0 3 340 819 342
		f 3 -2098 2101 -2101
		mu 0 3 819 821 342
		f 3 2102 2103 -2100
		mu 0 3 822 823 821
		f 3 -2103 2104 2105
		mu 0 3 823 822 824
		f 3 -2102 2106 -727
		mu 0 3 342 821 344
		f 3 -2104 2107 -2107
		mu 0 3 821 823 344
		f 3 2108 2109 -2106
		mu 0 3 824 825 823
		f 3 -2109 2110 2111
		mu 0 3 825 824 826
		f 3 -2108 2112 -731
		mu 0 3 344 823 346
		f 3 -2110 2113 -2113
		mu 0 3 823 825 346
		f 3 2114 2115 -2112
		mu 0 3 826 827 825
		f 3 -2115 2116 2117
		mu 0 3 827 826 828
		f 3 -2114 2118 -735
		mu 0 3 346 825 348
		f 3 -2116 2119 -2119
		mu 0 3 825 827 348
		f 3 2120 2121 -2118
		mu 0 3 828 829 827
		f 3 -2121 2122 2123
		mu 0 3 829 828 830
		f 3 2124 2125 -2122
		mu 0 3 829 350 827
		f 3 -2120 -2126 -739
		mu 0 3 348 827 350
		f 3 2126 2127 -2124
		mu 0 3 830 831 829
		f 3 -2127 2128 2129
		mu 0 3 831 830 832
		f 3 -2125 2130 -743
		mu 0 3 350 829 352
		f 3 -2128 2131 -2131
		mu 0 3 829 831 352
		f 3 2132 2133 -2130
		mu 0 3 832 833 831
		f 3 -2133 2134 2135
		mu 0 3 833 832 834
		f 3 -2132 2136 -747
		mu 0 3 352 831 354
		f 3 -2134 2137 -2137
		mu 0 3 831 833 354
		f 3 2138 2139 -2136
		mu 0 3 834 835 833
		f 3 -2139 2140 2141
		mu 0 3 835 834 836
		f 3 2142 2143 -2140
		mu 0 3 835 356 833
		f 3 -2138 -2144 -751
		mu 0 3 354 833 356
		f 3 2144 2145 -2142
		mu 0 3 836 837 835
		f 3 -2145 2146 2147
		mu 0 3 837 836 838
		f 3 2148 2149 -2146
		mu 0 3 837 358 835
		f 3 -2143 -2150 -755
		mu 0 3 356 835 358
		f 3 2150 2151 -2148
		mu 0 3 838 839 837
		f 3 -2151 2152 2153
		mu 0 3 839 838 653
		f 3 2154 2155 -2152
		mu 0 3 839 360 837
		f 3 -2149 -2156 -759
		mu 0 3 358 837 360
		f 3 2156 2157 -2154
		mu 0 3 653 650 839
		f 3 -2157 -1577 -1569
		mu 0 3 650 653 649
		f 3 2158 2159 -2158
		mu 0 3 650 362 839
		f 3 -2155 -2160 -763
		mu 0 3 360 839 362
		f 3 2160 -2153 2161
		mu 0 3 656 653 838
		f 3 -2161 -1586 -1578
		mu 0 3 653 656 652
		f 3 2162 -2147 2163
		mu 0 3 840 838 836
		f 3 -2163 2164 -2162
		mu 0 3 838 840 656
		f 3 2165 -2165 2166
		mu 0 3 659 656 840
		f 3 -2166 -1595 -1587
		mu 0 3 656 659 655
		f 3 2167 -2141 2168
		mu 0 3 841 836 834
		f 3 -2168 2169 -2164
		mu 0 3 836 841 840
		f 3 2170 -2170 2171
		mu 0 3 842 840 841
		f 3 -2171 2172 -2167
		mu 0 3 840 842 659
		f 3 2173 -2173 2174
		mu 0 3 662 659 842
		f 3 -2174 -1604 -1596
		mu 0 3 659 662 658
		f 3 2175 2176 2177
		mu 0 3 843 841 844
		f 3 -2176 2178 -2172
		mu 0 3 841 843 842
		f 3 2179 -2179 2180
		mu 0 3 845 842 843
		f 3 -2180 2181 -2175
		mu 0 3 842 845 662
		f 3 2182 -2182 2183
		mu 0 3 665 662 845
		f 3 -2183 -1613 -1605
		mu 0 3 662 665 661
		f 3 2184 2185 2186
		mu 0 3 846 843 847
		f 3 -2185 2187 -2181
		mu 0 3 843 846 845
		f 3 2188 -2188 2189
		mu 0 3 848 845 846
		f 3 -2189 2190 -2184
		mu 0 3 845 848 665
		f 3 2191 -2191 2192
		mu 0 3 668 665 848
		f 3 -2192 -1622 -1614
		mu 0 3 665 668 664
		f 3 2193 2194 2195
		mu 0 3 849 846 850
		f 3 -2194 2196 -2190
		mu 0 3 846 849 848
		f 3 2197 -2197 2198
		mu 0 3 851 848 849
		f 3 -2198 2199 -2193
		mu 0 3 848 851 668
		f 3 2200 -2200 2201
		mu 0 3 671 668 851
		f 3 -2201 -1631 -1623
		mu 0 3 668 671 667
		f 3 2202 2203 2204
		mu 0 3 852 849 853
		f 3 -2203 2205 -2199
		mu 0 3 849 852 851
		f 3 2206 -2206 2207
		mu 0 3 854 851 852
		f 3 -2207 2208 -2202
		mu 0 3 851 854 671
		f 3 2209 -2209 2210
		mu 0 3 674 671 854
		f 3 -2210 -1640 -1632
		mu 0 3 671 674 670
		f 3 2211 2212 2213
		mu 0 3 855 852 856
		f 3 -2212 2214 -2208
		mu 0 3 852 855 854
		f 3 2215 -2215 2216
		mu 0 3 857 854 855
		f 3 -2216 2217 -2211
		mu 0 3 854 857 674
		f 3 2218 -2218 2219
		mu 0 3 677 674 857
		f 3 -2219 -1649 -1641
		mu 0 3 674 677 673
		f 3 2220 2221 2222
		mu 0 3 858 855 859
		f 3 -2221 2223 -2217
		mu 0 3 855 858 857
		f 3 2224 -2224 2225
		mu 0 3 860 857 858
		f 3 -2225 2226 -2220
		mu 0 3 857 860 677
		f 3 2227 -2227 2228
		mu 0 3 679 677 860
		f 3 -2228 -1660 -1650
		mu 0 3 677 679 676
		f 3 2229 2230 2231
		mu 0 3 861 858 862
		f 3 -2230 2232 -2226
		mu 0 3 858 861 860
		f 3 2233 -2233 2234
		mu 0 3 863 860 861
		f 3 -2234 2235 -2229
		mu 0 3 860 863 679
		f 3 -1669 2236 2237
		mu 0 3 682 680 863
		f 3 -2237 -1657 -2236
		mu 0 3 863 680 679
		f 3 2238 2239 2240
		mu 0 3 864 865 863
		f 3 -2241 -2235 2241
		mu 0 3 864 863 861
		f 3 2242 -2238 -2240
		mu 0 3 865 682 863
		f 3 -2243 2243 2244
		mu 0 3 682 865 866
		f 3 -1678 2245 2246
		mu 0 3 685 683 866
		f 3 -2246 -1666 -2245
		mu 0 3 866 683 682
		f 3 2247 2248 2249
		mu 0 3 867 868 866
		f 3 -2250 -2244 2250
		mu 0 3 867 866 865
		f 3 2251 -2247 -2249
		mu 0 3 868 685 866
		f 3 -2252 2252 2253
		mu 0 3 685 868 869
		f 3 -1687 2254 2255
		mu 0 3 688 686 869
		f 3 -2255 -1675 -2254
		mu 0 3 869 686 685
		f 3 2256 2257 2258
		mu 0 3 870 871 869
		f 3 -2259 -2253 2259
		mu 0 3 870 869 868
		f 3 2260 -2256 -2258
		mu 0 3 871 688 869
		f 3 -2261 2261 2262
		mu 0 3 688 871 872
		f 3 -1696 2263 2264
		mu 0 3 691 689 872
		f 3 -2264 -1684 -2263
		mu 0 3 872 689 688
		f 3 2265 2266 2267
		mu 0 3 873 874 872
		f 3 -2268 -2262 2268
		mu 0 3 873 872 871
		f 3 2269 -2265 -2267
		mu 0 3 874 691 872
		f 3 -2270 2270 2271
		mu 0 3 691 874 875
		f 3 -1705 2272 2273
		mu 0 3 694 692 875
		f 3 -2273 -1693 -2272
		mu 0 3 875 692 691
		f 3 2274 2275 2276
		mu 0 3 876 877 875
		f 3 -2277 -2271 2277
		mu 0 3 876 875 874
		f 3 2278 -2274 -2276
		mu 0 3 877 694 875
		f 3 -2279 2279 2280
		mu 0 3 694 877 878
		f 3 -1714 2281 2282
		mu 0 3 697 695 878
		f 3 -2282 -1702 -2281
		mu 0 3 878 695 694
		f 3 2283 2284 2285
		mu 0 3 879 880 878
		f 3 -2286 -2280 2286
		mu 0 3 879 878 877
		f 3 2287 -2283 -2285
		mu 0 3 880 697 878
		f 3 -2288 2288 -1720
		mu 0 3 697 880 699
		f 3 2289 2290 2291
		mu 0 3 881 882 880
		f 3 -2292 -2284 2292
		mu 0 3 881 880 879
		f 3 2293 -2289 -2291
		mu 0 3 882 699 880
		f 3 -2294 2294 -1726
		mu 0 3 699 882 701
		f 3 2295 2296 2297
		mu 0 3 883 884 882
		f 3 -2298 -2290 2298
		mu 0 3 883 882 881
		f 3 2299 -2295 -2297
		mu 0 3 884 701 882
		f 3 -2300 2300 -1732
		mu 0 3 701 884 703
		f 3 2301 2302 2303
		mu 0 3 885 886 884
		f 3 -2304 -2296 2304
		mu 0 3 885 884 883
		f 3 2305 -2301 -2303
		mu 0 3 886 703 884
		f 3 -2306 2306 -1738
		mu 0 3 703 886 705
		f 3 2307 2308 2309
		mu 0 3 887 888 886
		f 3 -2310 -2302 2310
		mu 0 3 887 886 885
		f 3 2311 -2307 -2309
		mu 0 3 888 705 886
		f 3 -2312 2312 -1744
		mu 0 3 705 888 707
		f 3 2313 2314 2315
		mu 0 3 889 890 888
		f 3 -2316 -2308 2316
		mu 0 3 889 888 887
		f 3 2317 -2313 -2315
		mu 0 3 890 707 888
		f 3 -2318 2318 -1750
		mu 0 3 707 890 709
		f 3 2319 2320 2321
		mu 0 3 891 892 890
		f 3 -2322 -2314 2322
		mu 0 3 891 890 889
		f 3 2323 -2319 -2321
		mu 0 3 892 709 890
		f 3 -2324 2324 -1756
		mu 0 3 709 892 711
		f 3 2325 2326 2327
		mu 0 3 893 894 892
		f 3 -2328 -2320 2328
		mu 0 3 893 892 891
		f 3 2329 -2325 -2327
		mu 0 3 894 711 892
		f 3 -2330 2330 -1762
		mu 0 3 711 894 713
		f 3 2331 2332 2333
		mu 0 3 895 896 894
		f 3 -2334 -2326 2334
		mu 0 3 895 894 893
		f 3 2335 -2331 -2333
		mu 0 3 896 713 894
		f 3 -2336 2336 -1768
		mu 0 3 713 896 715
		f 3 2337 2338 2339
		mu 0 3 897 722 896
		f 3 -2340 -2332 2340
		mu 0 3 897 896 895
		f 3 2341 -2337 -2339
		mu 0 3 722 715 896
		f 3 -2342 -1784 -1774
		mu 0 3 715 722 717
		f 3 2342 2343 2344
		mu 0 3 898 895 899
		f 3 -2343 2345 -2341
		mu 0 3 895 898 897
		f 3 2346 2347 2348
		mu 0 3 900 901 897
		f 3 -2349 -2346 2349
		mu 0 3 900 897 898
		f 3 2350 -2338 -2348
		mu 0 3 901 722 897
		f 3 -2351 2351 -1785
		mu 0 3 722 901 721
		f 3 2352 2353 2354
		mu 0 3 902 903 901
		f 3 -2355 -2347 2355
		mu 0 3 902 901 900
		f 3 2356 -2352 -2354
		mu 0 3 903 721 901
		f 3 -2357 2357 -1790
		mu 0 3 721 903 723
		f 3 2358 2359 2360
		mu 0 3 904 905 903
		f 3 -2361 -2353 2361
		mu 0 3 904 903 902
		f 3 2362 -2358 -2360
		mu 0 3 905 723 903
		f 3 -2363 2363 -1797
		mu 0 3 723 905 725
		f 3 2364 2365 2366
		mu 0 3 906 907 905
		f 3 -2367 -2359 2367
		mu 0 3 906 905 904
		f 3 2368 -2364 -2366
		mu 0 3 907 725 905
		f 3 -2369 2369 -1803
		mu 0 3 725 907 727
		f 3 2370 2371 2372
		mu 0 3 908 909 907
		f 3 -2373 -2365 2373
		mu 0 3 908 907 906
		f 3 2374 -2370 -2372
		mu 0 3 909 727 907
		f 3 -2375 2375 -1809
		mu 0 3 727 909 729
		f 3 2376 2377 2378
		mu 0 3 910 911 909
		f 3 -2379 -2371 2379
		mu 0 3 910 909 908
		f 3 2380 -2376 -2378
		mu 0 3 911 729 909
		f 3 -2381 2381 -1815
		mu 0 3 729 911 731
		f 3 2382 2383 2384
		mu 0 3 750 912 911
		f 3 -2385 -2377 2385
		mu 0 3 750 911 910
		f 3 2386 -2382 -2384
		mu 0 3 912 731 911
		f 3 -2387 2387 -1821
		mu 0 3 731 912 733
		f 3 -1870 2388 2389
		mu 0 3 748 747 912
		f 3 -2390 -2383 -1877
		mu 0 3 748 912 750
		f 3 2390 -2388 -2389
		mu 0 3 747 733 912
		f 3 -2391 2391 -1827
		mu 0 3 733 747 735
		f 3 2392 2393 2394
		mu 0 3 913 908 914
		f 3 -2393 2395 -2380
		mu 0 3 908 913 910
		f 3 -1879 -2386 2396
		mu 0 3 751 750 910
		f 3 -2397 -2396 2397
		mu 0 3 751 910 913
		f 3 2398 2399 2400
		mu 0 3 915 914 916
		f 3 -2399 2401 -2395
		mu 0 3 914 915 913
		f 3 -1882 -2398 2402
		mu 0 3 753 751 913
		f 3 -2403 -2402 2403
		mu 0 3 753 913 915
		f 3 2404 2405 2406
		mu 0 3 917 916 918
		f 3 -2405 2407 -2401
		mu 0 3 916 917 915
		f 3 -1888 -2404 2408
		mu 0 3 755 753 915
		f 3 -2409 -2408 2409
		mu 0 3 755 915 917
		f 3 2410 2411 2412
		mu 0 3 919 918 920
		f 3 -2411 2413 -2407
		mu 0 3 918 919 917
		f 3 -1894 -2410 2414
		mu 0 3 757 755 917
		f 3 -2415 -2414 2415
		mu 0 3 757 917 919
		f 3 2416 2417 2418
		mu 0 3 921 920 922
		f 3 -2417 2419 -2413
		mu 0 3 920 921 919
		f 3 -1900 -2416 2420
		mu 0 3 759 757 919
		f 3 -2421 -2420 2421
		mu 0 3 759 919 921
		f 3 2422 2423 2424
		mu 0 3 923 922 924
		f 3 -2423 2425 -2419
		mu 0 3 922 923 921;
	setAttr ".fc[1500:1999]"
		f 3 -1906 -2422 2426
		mu 0 3 761 759 921
		f 3 -2427 -2426 2427
		mu 0 3 761 921 923
		f 3 2428 2429 2430
		mu 0 3 925 924 926
		f 3 -2429 2431 -2425
		mu 0 3 924 925 923
		f 3 -1920 -2428 2432
		mu 0 3 764 761 923
		f 3 -2433 -2432 2433
		mu 0 3 764 923 925
		f 3 2434 2435 2436
		mu 0 3 927 926 928
		f 3 -2435 2437 -2431
		mu 0 3 926 927 925
		f 3 -1923 -2434 2438
		mu 0 3 766 764 925
		f 3 -2439 -2438 2439
		mu 0 3 766 925 927
		f 3 2440 2441 2442
		mu 0 3 929 928 930
		f 3 -2441 2443 -2437
		mu 0 3 928 929 927
		f 3 -1929 -2440 2444
		mu 0 3 768 766 927
		f 3 -2445 -2444 2445
		mu 0 3 768 927 929
		f 3 2446 2447 2448
		mu 0 3 931 930 932
		f 3 -2447 2449 -2443
		mu 0 3 930 931 929
		f 3 -1935 -2446 2450
		mu 0 3 770 768 929
		f 3 -2451 -2450 2451
		mu 0 3 770 929 931
		f 3 2452 2453 -1968
		mu 0 3 776 932 778
		f 3 -2453 2454 -2449
		mu 0 3 932 776 931
		f 3 -1941 -2452 2455
		mu 0 3 772 770 931
		f 3 -2456 -2455 -1962
		mu 0 3 772 931 776
		f 3 2456 2457 -2448
		mu 0 3 930 933 932
		f 3 -2458 2458 2459
		mu 0 3 932 933 934
		f 3 2460 2461 -1974
		mu 0 3 778 934 780
		f 3 -2461 -2454 -2460
		mu 0 3 934 778 932
		f 3 2462 2463 -2459
		mu 0 3 933 935 934
		f 3 -2464 2464 2465
		mu 0 3 934 935 936
		f 3 2466 2467 -1980
		mu 0 3 780 936 782
		f 3 -2467 -2462 -2466
		mu 0 3 936 780 934
		f 3 2468 2469 -2465
		mu 0 3 935 937 936
		f 3 -2470 2470 2471
		mu 0 3 936 937 938
		f 3 2472 2473 -1986
		mu 0 3 782 938 784
		f 3 -2473 -2468 -2472
		mu 0 3 938 782 936
		f 3 2474 2475 -2471
		mu 0 3 937 939 938
		f 3 -2476 2476 2477
		mu 0 3 938 939 940
		f 3 2478 2479 -1992
		mu 0 3 784 940 786
		f 3 -2479 -2474 -2478
		mu 0 3 940 784 938
		f 3 2480 2481 -2477
		mu 0 3 939 941 940
		f 3 -2482 2482 2483
		mu 0 3 940 941 942
		f 3 2484 2485 -1998
		mu 0 3 786 942 788
		f 3 -2485 -2480 -2484
		mu 0 3 942 786 940
		f 3 2486 2487 -2483
		mu 0 3 941 943 942
		f 3 -2488 2488 2489
		mu 0 3 942 943 944
		f 3 2490 2491 -2004
		mu 0 3 788 944 790
		f 3 -2491 -2486 -2490
		mu 0 3 944 788 942
		f 3 2492 2493 -2489
		mu 0 3 943 945 944
		f 3 -2493 2494 2495
		mu 0 3 945 943 946
		f 3 -2492 2496 -2010
		mu 0 3 790 944 792
		f 3 -2494 2497 -2497
		mu 0 3 944 945 792
		f 3 2498 2499 -2496
		mu 0 3 946 947 945
		f 3 -2499 2500 2501
		mu 0 3 947 946 948
		f 3 -2498 2502 -2018
		mu 0 3 792 945 795
		f 3 -2500 2503 -2503
		mu 0 3 945 947 795
		f 3 2504 2505 -2502
		mu 0 3 948 949 947
		f 3 -2505 2506 2507
		mu 0 3 949 948 950
		f 3 -2504 2508 -2024
		mu 0 3 795 947 797
		f 3 -2506 2509 -2509
		mu 0 3 947 949 797
		f 3 2510 2511 -2508
		mu 0 3 950 951 949
		f 3 -2511 2512 2513
		mu 0 3 951 950 952
		f 3 -2510 2514 -2030
		mu 0 3 797 949 799
		f 3 -2512 2515 -2515
		mu 0 3 949 951 799
		f 3 2516 2517 -2514
		mu 0 3 952 953 951
		f 3 -2517 2518 2519
		mu 0 3 953 952 954
		f 3 -2516 2520 -2036
		mu 0 3 799 951 801
		f 3 -2518 2521 -2521
		mu 0 3 951 953 801
		f 3 2522 2523 -2520
		mu 0 3 954 955 953
		f 3 -2523 2524 2525
		mu 0 3 955 954 956
		f 3 -2522 2526 -2042
		mu 0 3 801 953 803
		f 3 -2524 2527 -2527
		mu 0 3 953 955 803
		f 3 2528 2529 -2526
		mu 0 3 956 957 955
		f 3 -2529 2530 2531
		mu 0 3 957 956 958
		f 3 -2528 2532 2533
		mu 0 3 803 955 959
		f 3 -2530 2534 -2533
		mu 0 3 955 957 959
		f 3 2535 2536 -2535
		mu 0 3 957 960 959
		f 3 -2536 2537 2538
		mu 0 3 960 957 961
		f 3 2539 2540 -2057
		mu 0 3 806 959 808
		f 3 -2537 2541 -2541
		mu 0 3 959 960 808
		f 3 2542 -2049 -2043
		mu 0 3 803 806 802
		f 3 -2543 -2534 -2540
		mu 0 3 806 803 959
		f 3 2543 2544 -2539
		mu 0 3 961 962 960
		f 3 -2544 2545 2546
		mu 0 3 962 961 963
		f 3 -2542 2547 -2063
		mu 0 3 808 960 810
		f 3 -2545 2548 -2548
		mu 0 3 960 962 810
		f 3 2549 2550 -2547
		mu 0 3 963 964 962
		f 3 -2550 2551 2552
		mu 0 3 964 963 965
		f 3 -2549 2553 -2069
		mu 0 3 810 962 812
		f 3 -2551 2554 -2554
		mu 0 3 962 964 812
		f 3 2555 2556 -2553
		mu 0 3 965 966 964
		f 3 -2556 2557 2558
		mu 0 3 966 965 967
		f 3 -2555 2559 -2075
		mu 0 3 812 964 814
		f 3 -2557 2560 -2560
		mu 0 3 964 966 814
		f 3 2561 2562 -2559
		mu 0 3 967 968 966
		f 3 -2562 2563 2564
		mu 0 3 968 967 969
		f 3 -2561 2565 -2081
		mu 0 3 814 966 816
		f 3 -2563 2566 -2566
		mu 0 3 966 968 816
		f 3 2567 2568 -2565
		mu 0 3 969 970 968
		f 3 -2568 2569 2570
		mu 0 3 970 969 971
		f 3 -2567 2571 -2087
		mu 0 3 816 968 818
		f 3 -2569 2572 -2572
		mu 0 3 968 970 818
		f 3 2573 2574 -2571
		mu 0 3 971 972 970
		f 3 -2574 2575 2576
		mu 0 3 972 971 973
		f 3 -2573 2577 -2093
		mu 0 3 818 970 820
		f 3 -2575 2578 -2578
		mu 0 3 970 972 820
		f 3 2579 2580 -2577
		mu 0 3 973 974 972
		f 3 -2580 2581 2582
		mu 0 3 974 973 975
		f 3 -2579 2583 -2099
		mu 0 3 820 972 822
		f 3 -2581 2584 -2584
		mu 0 3 972 974 822
		f 3 2585 2586 -2583
		mu 0 3 975 976 974
		f 3 -2586 2587 2588
		mu 0 3 976 975 977
		f 3 -2585 2589 -2105
		mu 0 3 822 974 824
		f 3 -2587 2590 -2590
		mu 0 3 974 976 824
		f 3 2591 2592 -2589
		mu 0 3 977 978 976
		f 3 -2592 2593 2594
		mu 0 3 978 977 979
		f 3 -2591 2595 -2111
		mu 0 3 824 976 826
		f 3 -2593 2596 -2596
		mu 0 3 976 978 826
		f 3 2597 2598 -2595
		mu 0 3 979 980 978
		f 3 -2598 2599 2600
		mu 0 3 980 979 981
		f 3 -2597 2601 -2117
		mu 0 3 826 978 828
		f 3 -2599 2602 -2602
		mu 0 3 978 980 828
		f 3 2603 2604 -2601
		mu 0 3 981 982 980
		f 3 -2604 2605 2606
		mu 0 3 982 981 847
		f 3 2607 2608 -2605
		mu 0 3 982 830 980
		f 3 -2603 -2609 -2123
		mu 0 3 828 980 830
		f 3 2609 2610 -2607
		mu 0 3 847 844 982
		f 3 -2610 -2186 -2178
		mu 0 3 844 847 843
		f 3 -2608 2611 -2129
		mu 0 3 830 982 832
		f 3 -2611 2612 -2612
		mu 0 3 982 844 832
		f 3 2613 -2606 2614
		mu 0 3 850 847 981
		f 3 -2614 -2195 -2187
		mu 0 3 847 850 846
		f 3 2615 -2600 2616
		mu 0 3 983 981 979
		f 3 -2616 2617 -2615
		mu 0 3 981 983 850
		f 3 2618 -2618 2619
		mu 0 3 853 850 983
		f 3 -2619 -2204 -2196
		mu 0 3 850 853 849
		f 3 2620 -2594 2621
		mu 0 3 984 979 977
		f 3 -2621 2622 -2617
		mu 0 3 979 984 983
		f 3 2623 -2623 2624
		mu 0 3 985 983 984
		f 3 -2624 2625 -2620
		mu 0 3 983 985 853
		f 3 2626 -2626 2627
		mu 0 3 856 853 985
		f 3 -2627 -2213 -2205
		mu 0 3 853 856 852
		f 3 2628 2629 2630
		mu 0 3 986 984 987
		f 3 -2629 2631 -2625
		mu 0 3 984 986 985
		f 3 2632 -2632 2633
		mu 0 3 988 985 986
		f 3 -2633 2634 -2628
		mu 0 3 985 988 856
		f 3 2635 -2635 2636
		mu 0 3 859 856 988
		f 3 -2636 -2222 -2214
		mu 0 3 856 859 855
		f 3 2637 2638 2639
		mu 0 3 989 986 990
		f 3 -2638 2640 -2634
		mu 0 3 986 989 988
		f 3 2641 -2641 2642
		mu 0 3 991 988 989
		f 3 -2642 2643 -2637
		mu 0 3 988 991 859
		f 3 2644 -2644 2645
		mu 0 3 862 859 991
		f 3 -2645 -2231 -2223
		mu 0 3 859 862 858
		f 3 2646 2647 2648
		mu 0 3 992 989 993
		f 3 -2647 2649 -2643
		mu 0 3 989 992 991
		f 3 2650 -2650 2651
		mu 0 3 994 991 992
		f 3 -2651 2652 -2646
		mu 0 3 991 994 862
		f 3 2653 2654 -2242
		mu 0 3 861 994 864
		f 3 -2654 -2232 -2653
		mu 0 3 994 861 862
		f 3 2655 2656 2657
		mu 0 3 995 992 996
		f 3 -2656 2658 -2652
		mu 0 3 992 995 994
		f 3 2659 -2655 -2659
		mu 0 3 995 864 994
		f 3 -2660 2660 2661
		mu 0 3 864 995 997
		f 3 -2251 2662 2663
		mu 0 3 867 865 997
		f 3 -2663 -2239 -2662
		mu 0 3 997 865 864
		f 3 2664 2665 2666
		mu 0 3 998 999 997
		f 3 -2667 -2661 2667
		mu 0 3 998 997 995
		f 3 2668 -2664 -2666
		mu 0 3 999 867 997
		f 3 -2669 2669 2670
		mu 0 3 867 999 1000
		f 3 -2260 2671 2672
		mu 0 3 870 868 1000
		f 3 -2672 -2248 -2671
		mu 0 3 1000 868 867
		f 3 2673 2674 2675
		mu 0 3 1001 1002 1000
		f 3 -2676 -2670 2676
		mu 0 3 1001 1000 999
		f 3 2677 -2673 -2675
		mu 0 3 1002 870 1000
		f 3 -2678 2678 2679
		mu 0 3 870 1002 1003
		f 3 -2269 2680 2681
		mu 0 3 873 871 1003
		f 3 -2681 -2257 -2680
		mu 0 3 1003 871 870
		f 3 2682 2683 2684
		mu 0 3 1004 1005 1003
		f 3 -2685 -2679 2685
		mu 0 3 1004 1003 1002
		f 3 2686 -2682 -2684
		mu 0 3 1005 873 1003
		f 3 -2687 2687 2688
		mu 0 3 873 1005 1006
		f 3 -2278 2689 2690
		mu 0 3 876 874 1006
		f 3 -2690 -2266 -2689
		mu 0 3 1006 874 873
		f 3 2691 2692 2693
		mu 0 3 1007 1008 1006
		f 3 -2694 -2688 2694
		mu 0 3 1007 1006 1005
		f 3 2695 -2691 -2693
		mu 0 3 1008 876 1006
		f 3 -2696 2696 2697
		mu 0 3 876 1008 1009
		f 3 -2287 2698 2699
		mu 0 3 879 877 1009
		f 3 -2699 -2275 -2698
		mu 0 3 1009 877 876
		f 3 2700 2701 2702
		mu 0 3 1010 1011 1009
		f 3 -2703 -2697 2703
		mu 0 3 1010 1009 1008
		f 3 2704 -2700 -2702
		mu 0 3 1011 879 1009
		f 3 -2705 2705 -2293
		mu 0 3 879 1011 881
		f 3 2706 2707 2708
		mu 0 3 1012 1013 1011
		f 3 -2709 -2701 2709
		mu 0 3 1012 1011 1010
		f 3 2710 -2706 -2708
		mu 0 3 1013 881 1011
		f 3 -2711 2711 -2299
		mu 0 3 881 1013 883
		f 3 2712 2713 2714
		mu 0 3 1014 1015 1013
		f 3 -2715 -2707 2715
		mu 0 3 1014 1013 1012
		f 3 2716 -2712 -2714
		mu 0 3 1015 883 1013
		f 3 -2717 2717 -2305
		mu 0 3 883 1015 885
		f 3 2718 2719 2720
		mu 0 3 1016 1017 1015
		f 3 -2721 -2713 2721
		mu 0 3 1016 1015 1014
		f 3 2722 -2718 -2720
		mu 0 3 1017 885 1015
		f 3 -2723 2723 -2311
		mu 0 3 885 1017 887
		f 3 2724 2725 2726
		mu 0 3 1018 1019 1017
		f 3 -2727 -2719 2727
		mu 0 3 1018 1017 1016
		f 3 2728 -2724 -2726
		mu 0 3 1019 887 1017
		f 3 -2729 2729 -2317
		mu 0 3 887 1019 889
		f 3 2730 2731 2732
		mu 0 3 1020 1021 1019
		f 3 -2733 -2725 2733
		mu 0 3 1020 1019 1018
		f 3 2734 -2730 -2732
		mu 0 3 1021 889 1019
		f 3 -2735 2735 -2323
		mu 0 3 889 1021 891
		f 3 2736 2737 2738
		mu 0 3 1022 1023 1021
		f 3 -2739 -2731 2739
		mu 0 3 1022 1021 1020
		f 3 2740 -2736 -2738
		mu 0 3 1023 891 1021
		f 3 -2741 2741 -2329
		mu 0 3 891 1023 893
		f 3 2742 2743 2744
		mu 0 3 1024 899 1023
		f 3 -2745 -2737 2745
		mu 0 3 1024 1023 1022
		f 3 2746 -2742 -2744
		mu 0 3 899 893 1023
		f 3 -2747 -2344 -2335
		mu 0 3 893 899 895
		f 3 2747 2748 2749
		mu 0 3 1025 1022 1026
		f 3 -2748 2750 -2746
		mu 0 3 1022 1025 1024
		f 3 2751 2752 2753
		mu 0 3 1027 1028 1024
		f 3 -2754 -2751 2754
		mu 0 3 1027 1024 1025
		f 3 2755 -2743 -2753
		mu 0 3 1028 899 1024
		f 3 -2756 2756 -2345
		mu 0 3 899 1028 898
		f 3 2757 2758 2759
		mu 0 3 1029 1030 1028
		f 3 -2760 -2752 2760
		mu 0 3 1029 1028 1027
		f 3 2761 -2757 -2759
		mu 0 3 1030 898 1028
		f 3 -2762 2762 -2350
		mu 0 3 898 1030 900
		f 3 2763 2764 2765
		mu 0 3 1031 1032 1030
		f 3 -2766 -2758 2766
		mu 0 3 1031 1030 1029
		f 3 2767 -2763 -2765
		mu 0 3 1032 900 1030
		f 3 -2768 2768 -2356
		mu 0 3 900 1032 902
		f 3 2769 2770 2771
		mu 0 3 1033 1034 1032
		f 3 -2772 -2764 2772
		mu 0 3 1033 1032 1031
		f 3 2773 -2769 -2771
		mu 0 3 1034 902 1032
		f 3 -2774 2774 -2362
		mu 0 3 902 1034 904
		f 3 2775 2776 2777
		mu 0 3 1035 1036 1034
		f 3 -2778 -2770 2778
		mu 0 3 1035 1034 1033
		f 3 2779 -2775 -2777
		mu 0 3 1036 904 1034
		f 3 -2780 2780 -2368
		mu 0 3 904 1036 906
		f 3 -2400 2781 2782
		mu 0 3 916 914 1036
		f 3 -2783 -2776 2783
		mu 0 3 916 1036 1035
		f 3 2784 -2781 -2782
		mu 0 3 914 906 1036
		f 3 -2785 -2394 -2374
		mu 0 3 906 914 908
		f 3 2785 2786 2787
		mu 0 3 1037 1033 1038
		f 3 -2786 2788 -2779
		mu 0 3 1033 1037 1035
		f 3 -2406 -2784 2789
		mu 0 3 918 916 1035
		f 3 -2790 -2789 2790
		mu 0 3 918 1035 1037
		f 3 2791 2792 2793
		mu 0 3 1039 1038 1040
		f 3 -2792 2794 -2788
		mu 0 3 1038 1039 1037
		f 3 -2412 -2791 2795
		mu 0 3 920 918 1037
		f 3 -2796 -2795 2796
		mu 0 3 920 1037 1039
		f 3 2797 2798 2799
		mu 0 3 1041 1040 1042
		f 3 -2798 2800 -2794
		mu 0 3 1040 1041 1039
		f 3 -2418 -2797 2801
		mu 0 3 922 920 1039
		f 3 -2802 -2801 2802
		mu 0 3 922 1039 1041
		f 3 2803 2804 2805
		mu 0 3 1043 1042 1044
		f 3 -2804 2806 -2800
		mu 0 3 1042 1043 1041
		f 3 -2424 -2803 2807
		mu 0 3 924 922 1041
		f 3 -2808 -2807 2808
		mu 0 3 924 1041 1043
		f 3 2809 2810 2811
		mu 0 3 1045 1044 1046
		f 3 -2810 2812 -2806
		mu 0 3 1044 1045 1043
		f 3 -2430 -2809 2813
		mu 0 3 926 924 1043
		f 3 -2814 -2813 2814
		mu 0 3 926 1043 1045
		f 3 2815 2816 2817
		mu 0 3 1047 1046 1048
		f 3 -2816 2818 -2812
		mu 0 3 1046 1047 1045
		f 3 -2436 -2815 2819
		mu 0 3 928 926 1045
		f 3 -2820 -2819 2820
		mu 0 3 928 1045 1047
		f 3 2821 2822 -2463
		mu 0 3 933 1048 935
		f 3 -2822 2823 -2818
		mu 0 3 1048 933 1047
		f 3 -2442 -2821 2824
		mu 0 3 930 928 1047
		f 3 -2825 -2824 -2457
		mu 0 3 930 1047 933
		f 3 2825 2826 -2817
		mu 0 3 1046 1049 1048
		f 3 -2827 2827 2828
		mu 0 3 1048 1049 1050
		f 3 2829 2830 -2469
		mu 0 3 935 1050 937
		f 3 -2830 -2823 -2829
		mu 0 3 1050 935 1048
		f 3 2831 2832 -2828
		mu 0 3 1049 1051 1050
		f 3 -2833 2833 2834
		mu 0 3 1050 1051 1052
		f 3 2835 2836 -2475
		mu 0 3 937 1052 939
		f 3 -2836 -2831 -2835
		mu 0 3 1052 937 1050
		f 3 2837 2838 -2834
		mu 0 3 1051 1053 1052
		f 3 -2839 2839 2840
		mu 0 3 1052 1053 1054
		f 3 2841 2842 -2481
		mu 0 3 939 1054 941
		f 3 -2842 -2837 -2841
		mu 0 3 1054 939 1052
		f 3 2843 2844 -2840
		mu 0 3 1053 1055 1054
		f 3 -2845 2845 2846
		mu 0 3 1054 1055 1056
		f 3 2847 2848 -2487
		mu 0 3 941 1056 943
		f 3 -2848 -2843 -2847
		mu 0 3 1056 941 1054
		f 3 2849 2850 -2846
		mu 0 3 1055 1057 1056
		f 3 -2851 2851 2852
		mu 0 3 1056 1057 1058
		f 3 -2849 2853 -2495
		mu 0 3 943 1056 946
		f 3 -2853 2854 -2854
		mu 0 3 1056 1058 946
		f 3 2855 2856 -2852
		mu 0 3 1057 1059 1058
		f 3 -2856 2857 2858
		mu 0 3 1059 1057 1060
		f 3 -2855 2859 -2501
		mu 0 3 946 1058 948
		f 3 -2857 2860 -2860
		mu 0 3 1058 1059 948
		f 3 2861 2862 -2859
		mu 0 3 1060 1061 1059
		f 3 -2862 2863 2864
		mu 0 3 1061 1060 1062
		f 3 -2861 2865 -2507
		mu 0 3 948 1059 950
		f 3 -2863 2866 -2866
		mu 0 3 1059 1061 950
		f 3 2867 2868 -2865
		mu 0 3 1062 1063 1061
		f 3 -2868 2869 2870
		mu 0 3 1063 1062 1064
		f 3 -2867 2871 -2513
		mu 0 3 950 1061 952
		f 3 -2869 2872 -2872
		mu 0 3 1061 1063 952
		f 3 2873 2874 -2871
		mu 0 3 1064 1065 1063
		f 3 -2874 2875 2876
		mu 0 3 1065 1064 1066
		f 3 -2873 2877 -2519
		mu 0 3 952 1063 954
		f 3 -2875 2878 -2878
		mu 0 3 1063 1065 954
		f 3 2879 2880 -2877
		mu 0 3 1066 1067 1065
		f 3 -2880 2881 2882
		mu 0 3 1067 1066 1068
		f 3 -2879 2883 -2525
		mu 0 3 954 1065 956
		f 3 -2881 2884 -2884
		mu 0 3 1065 1067 956
		f 3 2885 2886 -2883
		mu 0 3 1068 1069 1067
		f 3 -2886 2887 2888
		mu 0 3 1069 1068 1070
		f 3 -2885 2889 -2531
		mu 0 3 956 1067 958
		f 3 -2887 2890 -2890
		mu 0 3 1067 1069 958
		f 3 2891 2892 -2889
		mu 0 3 1070 1071 1069
		f 3 -2892 2893 2894
		mu 0 3 1071 1070 1072
		f 3 -2891 2895 2896
		mu 0 3 958 1069 1073
		f 3 -2893 2897 -2896
		mu 0 3 1069 1071 1073
		f 3 2898 2899 -2898
		mu 0 3 1071 1074 1073
		f 3 -2899 2900 2901
		mu 0 3 1074 1071 1075
		f 3 2902 2903 -2546
		mu 0 3 961 1073 963
		f 3 -2900 2904 -2904
		mu 0 3 1073 1074 963
		f 3 2905 -2538 -2532
		mu 0 3 958 961 957
		f 3 -2906 -2897 -2903
		mu 0 3 961 958 1073
		f 3 2906 2907 -2902
		mu 0 3 1075 1076 1074
		f 3 -2907 2908 2909
		mu 0 3 1076 1075 1077
		f 3 -2905 2910 -2552
		mu 0 3 963 1074 965
		f 3 -2908 2911 -2911
		mu 0 3 1074 1076 965
		f 3 2912 2913 -2910
		mu 0 3 1077 1078 1076
		f 3 -2913 2914 2915
		mu 0 3 1078 1077 1079
		f 3 -2912 2916 -2558
		mu 0 3 965 1076 967
		f 3 -2914 2917 -2917
		mu 0 3 1076 1078 967
		f 3 2918 2919 -2916
		mu 0 3 1079 1080 1078
		f 3 -2919 2920 2921
		mu 0 3 1080 1079 1081
		f 3 2922 2923 -2920
		mu 0 3 1080 969 1078
		f 3 -2918 -2924 -2564
		mu 0 3 967 1078 969
		f 3 2924 2925 -2922
		mu 0 3 1081 1082 1080
		f 3 -2925 2926 2927
		mu 0 3 1082 1081 1083
		f 3 -2923 2928 -2570
		mu 0 3 969 1080 971
		f 3 -2926 2929 -2929
		mu 0 3 1080 1082 971
		f 3 2930 2931 -2928
		mu 0 3 1083 1084 1082
		f 3 -2931 2932 2933
		mu 0 3 1084 1083 990
		f 3 -2930 2934 -2576
		mu 0 3 971 1082 973
		f 3 -2932 2935 -2935
		mu 0 3 1082 1084 973
		f 3 2936 2937 -2934
		mu 0 3 990 987 1084
		f 3 -2937 -2639 -2631
		mu 0 3 987 990 986
		f 3 -2936 2938 -2582
		mu 0 3 973 1084 975
		f 3 -2938 2939 -2939
		mu 0 3 1084 987 975
		f 3 2940 -2933 2941
		mu 0 3 993 990 1083
		f 3 -2941 -2648 -2640
		mu 0 3 990 993 989
		f 3 2942 -2927 2943
		mu 0 3 1085 1083 1081
		f 3 -2943 2944 -2942
		mu 0 3 1083 1085 993
		f 3 2945 -2945 2946
		mu 0 3 996 993 1085
		f 3 -2946 -2657 -2649
		mu 0 3 993 996 992
		f 3 2947 -2921 2948
		mu 0 3 1086 1081 1079
		f 3 -2948 2949 -2944
		mu 0 3 1081 1086 1085
		f 3 2950 -2950 2951
		mu 0 3 1087 1085 1086
		f 3 -2951 2952 -2947
		mu 0 3 1085 1087 996
		f 3 2953 -2953 2954
		mu 0 3 998 996 1087
		f 3 -2954 -2668 -2658
		mu 0 3 996 998 995
		f 3 2955 2956 2957
		mu 0 3 1088 1086 1089
		f 3 -2956 2958 -2952
		mu 0 3 1086 1088 1087
		f 3 2959 -2959 2960
		mu 0 3 1090 1087 1088
		f 3 -2960 2961 -2955
		mu 0 3 1087 1090 998
		f 3 2962 2963 -2677
		mu 0 3 999 1090 1001
		f 3 -2963 -2665 -2962
		mu 0 3 1090 999 998
		f 3 2964 2965 2966
		mu 0 3 1091 1088 1092
		f 3 -2965 2967 -2961
		mu 0 3 1088 1091 1090
		f 3 2968 -2968 2969
		mu 0 3 1093 1090 1091
		f 3 -2969 2970 -2964
		mu 0 3 1090 1093 1001
		f 3 -2686 2971 2972
		mu 0 3 1004 1002 1093
		f 3 -2972 -2674 -2971
		mu 0 3 1093 1002 1001
		f 3 2973 2974 2975
		mu 0 3 1094 1091 1095
		f 3 -2974 2976 -2970
		mu 0 3 1091 1094 1093
		f 3 2977 -2973 -2977
		mu 0 3 1094 1004 1093
		f 3 -2978 2978 2979
		mu 0 3 1004 1094 1096
		f 3 -2695 2980 2981
		mu 0 3 1007 1005 1096
		f 3 -2981 -2683 -2980
		mu 0 3 1096 1005 1004
		f 3 2982 2983 2984
		mu 0 3 1097 1098 1096
		f 3 -2985 -2979 2985
		mu 0 3 1097 1096 1094
		f 3 2986 -2982 -2984
		mu 0 3 1098 1007 1096
		f 3 -2987 2987 2988
		mu 0 3 1007 1098 1099
		f 3 -2704 2989 2990
		mu 0 3 1010 1008 1099
		f 3 -2990 -2692 -2989
		mu 0 3 1099 1008 1007
		f 3 2991 2992 2993
		mu 0 3 1100 1101 1099
		f 3 -2994 -2988 2994
		mu 0 3 1100 1099 1098
		f 3 2995 -2991 -2993
		mu 0 3 1101 1010 1099
		f 3 -2996 2996 -2710
		mu 0 3 1010 1101 1012
		f 3 2997 2998 2999
		mu 0 3 1102 1103 1101
		f 3 -3000 -2992 3000
		mu 0 3 1102 1101 1100
		f 3 3001 -2997 -2999
		mu 0 3 1103 1012 1101
		f 3 -3002 3002 -2716
		mu 0 3 1012 1103 1014
		f 3 3003 3004 3005
		mu 0 3 1104 1105 1103
		f 3 -3006 -2998 3006
		mu 0 3 1104 1103 1102
		f 3 3007 -3003 -3005
		mu 0 3 1105 1014 1103
		f 3 -3008 3008 -2722
		mu 0 3 1014 1105 1016
		f 3 3009 3010 3011
		mu 0 3 1106 1107 1105
		f 3 -3012 -3004 3012
		mu 0 3 1106 1105 1104
		f 3 3013 -3009 -3011
		mu 0 3 1107 1016 1105
		f 3 -3014 3014 -2728
		mu 0 3 1016 1107 1018
		f 3 3015 3016 3017
		mu 0 3 1108 1109 1107
		f 3 -3018 -3010 3018
		mu 0 3 1108 1107 1106
		f 3 3019 -3015 -3017
		mu 0 3 1109 1018 1107
		f 3 -3020 3020 -2734
		mu 0 3 1018 1109 1020
		f 3 3021 3022 3023
		mu 0 3 1110 1026 1109
		f 3 -3024 -3016 3024
		mu 0 3 1110 1109 1108
		f 3 3025 -3021 -3023
		mu 0 3 1026 1020 1109
		f 3 -3026 -2749 -2740
		mu 0 3 1020 1026 1022
		f 3 3026 3027 3028
		mu 0 3 1111 1108 1112
		f 3 -3027 3029 -3025
		mu 0 3 1108 1111 1110
		f 3 3030 3031 3032
		mu 0 3 1113 1114 1110
		f 3 -3033 -3030 3033
		mu 0 3 1113 1110 1111
		f 3 3034 -3022 -3032
		mu 0 3 1114 1026 1110
		f 3 -3035 3035 -2750
		mu 0 3 1026 1114 1025
		f 3 3036 3037 3038
		mu 0 3 1115 1116 1114
		f 3 -3039 -3031 3039
		mu 0 3 1115 1114 1113
		f 3 3040 -3036 -3038
		mu 0 3 1116 1025 1114
		f 3 -3041 3041 -2755
		mu 0 3 1025 1116 1027
		f 3 3042 3043 3044
		mu 0 3 1117 1118 1116
		f 3 -3045 -3037 3045
		mu 0 3 1117 1116 1115
		f 3 3046 -3042 -3044
		mu 0 3 1118 1027 1116
		f 3 -3047 3047 -2761
		mu 0 3 1027 1118 1029
		f 3 3048 3049 3050
		mu 0 3 1119 1120 1118
		f 3 -3051 -3043 3051
		mu 0 3 1119 1118 1117
		f 3 3052 -3048 -3050
		mu 0 3 1120 1029 1118
		f 3 -3053 3053 -2767
		mu 0 3 1029 1120 1031
		f 3 -2793 3054 3055
		mu 0 3 1040 1038 1120
		f 3 -3056 -3049 3056
		mu 0 3 1040 1120 1119
		f 3 3057 -3054 -3055
		mu 0 3 1038 1031 1120
		f 3 -3058 -2787 -2773
		mu 0 3 1031 1038 1033
		f 3 3058 3059 3060
		mu 0 3 1121 1117 1122
		f 3 -3059 3061 -3052
		mu 0 3 1117 1121 1119
		f 3 -2799 -3057 3062
		mu 0 3 1042 1040 1119
		f 3 -3063 -3062 3063
		mu 0 3 1042 1119 1121
		f 3 3064 3065 3066
		mu 0 3 1123 1122 1124
		f 3 -3065 3067 -3061
		mu 0 3 1122 1123 1121
		f 3 -2805 -3064 3068
		mu 0 3 1044 1042 1121
		f 3 -3069 -3068 3069
		mu 0 3 1044 1121 1123
		f 3 3070 3071 -2832
		mu 0 3 1049 1124 1051
		f 3 -3071 3072 -3067
		mu 0 3 1124 1049 1123
		f 3 -2811 -3070 3073
		mu 0 3 1046 1044 1123
		f 3 -3074 -3073 -2826
		mu 0 3 1046 1123 1049
		f 3 3074 3075 -3066
		mu 0 3 1122 1125 1124
		f 3 -3076 3076 3077
		mu 0 3 1124 1125 1126
		f 3 3078 3079 -2838
		mu 0 3 1051 1126 1053
		f 3 -3079 -3072 -3078
		mu 0 3 1126 1051 1124
		f 3 3080 3081 -3077
		mu 0 3 1125 1127 1126
		f 3 -3082 3082 3083
		mu 0 3 1126 1127 1128
		f 3 3084 3085 -2844
		mu 0 3 1053 1128 1055
		f 3 -3085 -3080 -3084
		mu 0 3 1128 1053 1126
		f 3 3086 3087 -3083
		mu 0 3 1127 1129 1128
		f 3 -3088 3088 3089
		mu 0 3 1128 1129 1130
		f 3 3090 3091 -2850
		mu 0 3 1055 1130 1057
		f 3 -3091 -3086 -3090
		mu 0 3 1130 1055 1128
		f 3 3092 3093 -3089
		mu 0 3 1129 1131 1130
		f 3 -3094 3094 3095
		mu 0 3 1130 1131 1132
		f 3 3096 3097 -2858
		mu 0 3 1057 1132 1060
		f 3 -3097 -3092 -3096
		mu 0 3 1132 1057 1130
		f 3 3098 3099 -3095
		mu 0 3 1131 1133 1132
		f 3 -3100 3100 3101
		mu 0 3 1132 1133 1134
		f 3 -3098 3102 -2864
		mu 0 3 1060 1132 1062
		f 3 -3102 3103 -3103
		mu 0 3 1132 1134 1062
		f 3 3104 3105 -3101
		mu 0 3 1133 1135 1134
		f 3 -3106 3106 3107
		mu 0 3 1134 1135 1136
		f 3 -3104 3108 -2870
		mu 0 3 1062 1134 1064
		f 3 -3108 3109 -3109
		mu 0 3 1134 1136 1064
		f 3 3110 3111 -3107
		mu 0 3 1135 1137 1136
		f 3 -3111 3112 3113
		mu 0 3 1137 1135 1138
		f 3 -3110 3114 -2876
		mu 0 3 1064 1136 1066
		f 3 -3112 3115 -3115
		mu 0 3 1136 1137 1066
		f 3 3116 3117 -3114
		mu 0 3 1138 1139 1137
		f 3 -3117 3118 3119
		mu 0 3 1139 1138 1140
		f 3 -3116 3120 -2882
		mu 0 3 1066 1137 1068
		f 3 -3118 3121 -3121
		mu 0 3 1137 1139 1068
		f 3 3122 3123 -3120
		mu 0 3 1140 1141 1139
		f 3 -3123 3124 3125
		mu 0 3 1141 1140 1142
		f 3 -3122 3126 -2888
		mu 0 3 1068 1139 1070
		f 3 -3124 3127 -3127
		mu 0 3 1139 1141 1070
		f 3 3128 3129 -3126
		mu 0 3 1142 1143 1141
		f 3 -3129 3130 3131
		mu 0 3 1143 1142 1095
		f 3 -3128 3132 -2894
		mu 0 3 1070 1141 1072
		f 3 -3130 3133 -3133
		mu 0 3 1141 1143 1072
		f 3 3134 3135 -3132
		mu 0 3 1095 1092 1143
		f 3 -3135 -2975 -2967
		mu 0 3 1092 1095 1091
		f 3 -3134 3136 3137
		mu 0 3 1072 1143 1144
		f 3 -3136 3138 -3137
		mu 0 3 1143 1092 1144
		f 3 3139 3140 -3139
		mu 0 3 1092 1089 1144
		f 3 -3140 -2966 -2958
		mu 0 3 1089 1092 1088
		f 3 3141 3142 -2909
		mu 0 3 1075 1144 1077
		f 3 -3141 3143 -3143
		mu 0 3 1144 1089 1077
		f 3 3144 -2901 -2895
		mu 0 3 1072 1075 1071
		f 3 -3145 -3138 -3142
		mu 0 3 1075 1072 1144
		f 3 3145 -3131 3146
		mu 0 3 1097 1095 1142
		f 3 -3146 -2986 -2976
		mu 0 3 1095 1097 1094
		f 3 3147 -3125 3148
		mu 0 3 1145 1142 1140
		f 3 -3148 3149 -3147
		mu 0 3 1142 1145 1097;
	setAttr ".fc[2000:2155]"
		f 3 -2995 3150 3151
		mu 0 3 1100 1098 1145
		f 3 -3151 -2983 -3150
		mu 0 3 1145 1098 1097
		f 3 3152 -3119 3153
		mu 0 3 1146 1140 1138
		f 3 -3153 3154 -3149
		mu 0 3 1140 1146 1145
		f 3 3155 -3152 -3155
		mu 0 3 1146 1100 1145
		f 3 -3156 3156 -3001
		mu 0 3 1100 1146 1102
		f 3 3157 3158 3159
		mu 0 3 1135 1147 1146
		f 3 -3160 -3154 -3113
		mu 0 3 1135 1146 1138
		f 3 3160 -3157 -3159
		mu 0 3 1147 1102 1146
		f 3 -3161 3161 -3007
		mu 0 3 1102 1147 1104
		f 3 3162 3163 3164
		mu 0 3 1133 1148 1147
		f 3 -3165 -3158 -3105
		mu 0 3 1133 1147 1135
		f 3 3165 -3162 -3164
		mu 0 3 1148 1104 1147
		f 3 -3166 3166 -3013
		mu 0 3 1104 1148 1106
		f 3 3167 3168 3169
		mu 0 3 1131 1112 1148
		f 3 -3170 -3163 -3099
		mu 0 3 1131 1148 1133
		f 3 3170 -3167 -3169
		mu 0 3 1112 1106 1148
		f 3 -3171 -3028 -3019
		mu 0 3 1106 1112 1108
		f 3 3171 -3168 -3093
		mu 0 3 1129 1112 1131
		f 3 -3172 3172 -3029
		mu 0 3 1112 1129 1111
		f 3 3173 -3173 -3087
		mu 0 3 1127 1111 1129
		f 3 -3174 3174 -3034
		mu 0 3 1111 1127 1113
		f 3 3175 -3175 -3081
		mu 0 3 1125 1113 1127
		f 3 -3176 3176 -3040
		mu 0 3 1113 1125 1115
		f 3 3177 -3177 -3075
		mu 0 3 1122 1115 1125
		f 3 -3178 -3060 -3046
		mu 0 3 1115 1122 1117
		f 3 -3144 3178 -2915
		mu 0 3 1077 1089 1079
		f 3 -2957 -2949 -3179
		mu 0 3 1089 1086 1079
		f 3 -2940 3179 -2588
		mu 0 3 975 987 977
		f 3 -2630 -2622 -3180
		mu 0 3 987 984 977
		f 3 -2613 3180 -2135
		mu 0 3 832 844 834
		f 3 -2177 -2169 -3181
		mu 0 3 844 841 834
		f 3 3181 -2392 -1868
		mu 0 3 745 735 747
		f 3 -3182 -1863 -1833
		mu 0 3 735 745 737
		f 3 -1560 3182 -1568
		mu 0 3 647 364 650
		f 3 -2159 -3183 -767
		mu 0 3 362 650 364
		f 3 3183 -1529 3184
		mu 0 3 378 641 640
		f 3 -3184 -794 -1538
		mu 0 3 641 378 376
		f 3 3185 -1518 3186
		mu 0 3 1149 638 636
		f 3 -3186 3187 -1528
		mu 0 3 638 1149 640
		f 3 3188 -3188 3189
		mu 0 3 380 640 1149
		f 3 -3189 -798 -3185
		mu 0 3 640 380 378
		f 3 3190 -1512 3191
		mu 0 3 1150 636 634
		f 3 -3191 3192 -3187
		mu 0 3 636 1150 1149
		f 3 3193 3194 -3193
		mu 0 3 1150 382 1149
		f 3 -3195 -802 -3190
		mu 0 3 1149 382 380
		f 3 3195 -1506 3196
		mu 0 3 1151 634 632
		f 3 -3196 3197 -3192
		mu 0 3 634 1151 1150
		f 3 -806 -3194 3198
		mu 0 3 384 382 1150
		f 3 -3199 -3198 3199
		mu 0 3 384 1150 1151
		f 3 3200 -1500 3201
		mu 0 3 1152 632 630
		f 3 -3201 3202 -3197
		mu 0 3 632 1152 1151
		f 3 -810 -3200 3203
		mu 0 3 386 384 1151
		f 3 -3204 -3203 3204
		mu 0 3 386 1151 1152
		f 3 3205 -1494 3206
		mu 0 3 1153 630 628
		f 3 -3206 3207 -3202
		mu 0 3 630 1153 1152
		f 3 3208 3209 -816
		mu 0 3 386 1153 388
		f 3 -3209 -3205 -3208
		mu 0 3 1153 386 1152
		f 3 3210 -1488 3211
		mu 0 3 1154 628 626
		f 3 -3211 3212 -3207
		mu 0 3 628 1154 1153
		f 3 3213 -3213 3214
		mu 0 3 390 1153 1154
		f 3 -3214 -820 -3210
		mu 0 3 1153 390 388
		f 3 3215 -1482 3216
		mu 0 3 1155 626 624
		f 3 -3216 3217 -3212
		mu 0 3 626 1155 1154
		f 3 3218 -3218 3219
		mu 0 3 392 1154 1155
		f 3 -3219 -822 -3215
		mu 0 3 1154 392 390
		f 3 3220 -1476 3221
		mu 0 3 1156 624 622
		f 3 -3221 3222 -3217
		mu 0 3 624 1156 1155
		f 3 3223 -3223 3224
		mu 0 3 394 1155 1156
		f 3 -3224 -826 -3220
		mu 0 3 1155 394 392
		f 3 3225 -1470 3226
		mu 0 3 1157 622 620
		f 3 -3226 3227 -3222
		mu 0 3 622 1157 1156
		f 3 3228 -3228 3229
		mu 0 3 396 1156 1157
		f 3 -3229 -830 -3225
		mu 0 3 1156 396 394
		f 3 3230 -1464 3231
		mu 0 3 1158 620 618
		f 3 -3231 3232 -3227
		mu 0 3 620 1158 1157
		f 3 3233 -3233 3234
		mu 0 3 398 1157 1158
		f 3 -3234 -834 -3230
		mu 0 3 1157 398 396
		f 3 3235 -1458 3236
		mu 0 3 1159 618 616
		f 3 -3236 3237 -3232
		mu 0 3 618 1159 1158
		f 3 3238 -3238 3239
		mu 0 3 400 1158 1159
		f 3 -3239 -838 -3235
		mu 0 3 1158 400 398
		f 3 3240 3241 -3237
		mu 0 3 616 1160 1159
		f 3 -3241 -1451 3242
		mu 0 3 1160 616 614
		f 3 3243 -3240 -3242
		mu 0 3 1160 400 1159
		f 3 -3244 3244 -842
		mu 0 3 400 1160 401
		f 3 3245 3246 -3243
		mu 0 3 614 1161 1160
		f 3 -3246 -1445 3247
		mu 0 3 1161 614 611
		f 3 3248 -3245 -3247
		mu 0 3 1161 401 1160
		f 3 -3249 3249 -846
		mu 0 3 401 1161 403
		f 3 3250 -3248 -1441
		mu 0 3 609 1161 611
		f 3 -3251 3251 3252
		mu 0 3 1161 609 1162
		f 3 3253 3254 -849
		mu 0 3 403 1162 405
		f 3 -3254 -3250 -3253
		mu 0 3 1162 403 1161
		f 3 3255 -3252 -1435
		mu 0 3 607 1162 609
		f 3 -3256 3256 3257
		mu 0 3 1162 607 1163
		f 3 3258 3259 -853
		mu 0 3 405 1163 407
		f 3 -3259 -3255 -3258
		mu 0 3 1163 405 1162
		f 3 -1429 3260 -3257
		mu 0 3 607 605 1163
		f 3 -3261 3261 3262
		mu 0 3 1163 605 1164
		f 3 3263 -3260 -3263
		mu 0 3 1164 407 1163
		f 3 -3264 3264 -857
		mu 0 3 407 1164 409
		f 3 -1423 3265 -3262
		mu 0 3 605 603 1164
		f 3 -3266 3266 3267
		mu 0 3 1164 603 1165
		f 3 3268 3269 -861
		mu 0 3 409 1165 411
		f 3 -3269 -3265 -3268
		mu 0 3 1165 409 1164
		f 3 -1417 3270 -3267
		mu 0 3 603 601 1165
		f 3 -3271 3271 3272
		mu 0 3 1165 601 1166
		f 3 3273 3274 -866
		mu 0 3 411 1166 414
		f 3 -3274 -3270 -3273
		mu 0 3 1166 411 1165
		f 3 -3272 -1411 3275
		mu 0 3 1166 601 599
		f 3 -3276 3276 3277
		mu 0 3 1166 599 1167
		f 3 3278 3279 -872
		mu 0 3 414 1167 416
		f 3 -3279 -3275 -3278
		mu 0 3 1167 414 1166
		f 3 3280 3281 3282
		mu 0 3 1168 1167 597
		f 3 -3277 -1405 -3282
		mu 0 3 1167 599 597
		f 3 3283 3284 -876
		mu 0 3 416 1168 418
		f 3 -3284 -3280 -3281
		mu 0 3 1168 416 1167
		f 3 -1399 3285 -3283
		mu 0 3 597 598 1168
		f 3 -3286 3286 3287
		mu 0 3 1168 598 1169
		f 3 3288 -3285 -3288
		mu 0 3 1169 418 1168
		f 3 -3289 3289 -877
		mu 0 3 418 1169 419
		f 3 -1393 3290 -3287
		mu 0 3 593 592 1170
		f 3 -3291 3291 3292
		mu 0 3 1170 592 1171
		f 3 3293 3294 -881
		mu 0 3 421 1171 422
		f 3 -3294 -3290 -3293
		mu 0 3 1171 421 1170
		f 3 3295 3296 -3292
		mu 0 3 592 1172 1171
		f 3 -3296 -1385 3297
		mu 0 3 1172 592 589
		f 3 -887 -3295 3298
		mu 0 3 426 422 1171
		f 3 -3297 3299 -3299
		mu 0 3 1171 1172 426
		f 3 3300 3301 -3298
		mu 0 3 589 1173 1172
		f 3 -3301 -1380 3302
		mu 0 3 1173 589 587
		f 3 -891 -3300 3303
		mu 0 3 428 426 1172
		f 3 -3302 3304 -3304
		mu 0 3 1172 1173 428
		f 3 -1374 3305 -3303
		mu 0 3 587 585 1173
		f 3 -3306 -1363 3306
		mu 0 3 1173 585 584
		f 3 -895 -3305 3307
		mu 0 3 430 428 1173
		f 3 -3307 3308 -3308
		mu 0 3 1173 584 430
		f 3 -3309 3309 -899
		mu 0 3 430 584 432
		f 3 -1365 -1357 -3310
		mu 0 3 584 582 432
		f 3 3310 -1300 -1101
		mu 0 3 502 499 506
		f 3 -3311 -1085 -1078
		mu 0 3 499 502 498
		f 3 3311 -969 -948
		mu 0 3 453 463 455
		f 3 -3312 -1218 -977
		mu 0 3 463 453 465
		f 3 3312 -1956 -613
		mu 0 3 285 276 287
		f 3 -3313 3313 -587
		mu 0 3 276 285 275
		f 3 3314 -3314 -610
		mu 0 3 282 275 285
		f 3 -3315 -604 -592
		mu 0 3 275 282 277
		f 3 3315 3316 -421
		mu 0 3 204 209 206
		f 3 -3316 -1782 3317
		mu 0 3 209 204 720
		f 3 -1793 -427 -3318
		mu 0 3 720 210 209
		f 3 3318 -53 3319
		mu 0 3 29 30 32
		f 3 -3320 3320 -50
		mu 0 3 29 32 27
		f 3 3321 -1382 3322
		mu 0 3 520 588 30
		f 3 -3322 -1375 -1373
		mu 0 3 588 520 586
		f 3 -3323 -3319 -1132
		mu 0 3 520 30 29;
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
createNode skinCluster -n "Cape_skinCluster";
	rename -uid "3BC6CED6-4F6A-B461-4753-A59A39316881";
	setAttr -s 1167 ".wl";
	setAttr ".wl[0:133].w"
		2 0 0.8 1 0.2
		4 4 0.15881590781831603 5 0.15858701107780651 7 0.44977492764256788 
		8 0.23282215346130958
		2 0 0.8 1 0.2
		4 4 0.48421454068858527 5 0.2751506844524243 6 0.048401616153108951 
		11 0.19223315870588153
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		4 4 0.21806667907585708 5 0.33279925832747859 7 0.34903487823184487 
		8 0.1000991843648194
		4 4 0.087739378213882446 5 0.2226749062538147 7 0.45883879065513611 
		8 0.23074692487716675
		4 4 0.05076676607131958 5 0.10173189640045166 7 0.51117724180221558 
		8 0.33632409572601318
		4 4 0.36580452595505519 5 0.33368429790202003 6 0.080521859828545594 
		7 0.21998931631437924
		4 4 0.34471655919303179 5 0.37001601964283048 6 0.17024490744605383 
		7 0.1150225137180839
		4 3 0.077943086624145508 4 0.22877851128578186 7 0.47829404473304749 
		8 0.21498435735702515
		4 3 0.083497369665593721 4 0.38150606412081561 5 0.20625620051300975 
		7 0.32874036570058091
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		4 4 0.43149461699285185 5 0.18350499594949191 11 0.33899443836518467 
		12 0.04600594869247155
		4 4 0.38179597827488154 5 0.22223240468252309 11 0.34814984125122189 
		12 0.047821775791373491
		4 4 0.39449148782355359 5 0.2998703077454819 6 0.14679178376806104 
		11 0.15884642066290347
		4 4 0.24861524813908897 5 0.22841229864647761 11 0.43746089609368966 
		12 0.085511557120743709
		4 4 0.28854810976573741 5 0.2988174237398995 6 0.086442358147782394 
		11 0.32619210834658063
		4 4 0.10830853879451752 5 0.19728389382362366 11 0.48609140515327454 
		12 0.20831616222858429
		4 4 0.15176622569561005 5 0.27647823095321655 6 0.14595253765583038 
		11 0.42580300569534302
		4 4 0.062531471252441406 5 0.17618066072463989 11 0.5073167085647583 
		12 0.2539711594581604
		4 4 0.10074005870908412 5 0.26710918147699264 6 0.14258029844492229 
		11 0.48957046136900095
		4 4 0.10402075123771465 5 0.14172579242493366 11 0.51061266280254236 
		12 0.24364079353480939
		4 4 0.13849088343246455 5 0.25455098964943007 11 0.53380637565543687 
		12 0.073151751262668499
		4 4 0.1736171543598175 5 0.065323874354362488 11 0.51985961198806763 
		12 0.24119935929775238
		4 4 0.20297551457547419 5 0.20740062307418322 11 0.51628900343610351 
		12 0.07333485891423909
		4 4 0.2441748669588012 5 0.045136187057434815 11 0.51515984343305288 
		12 0.1955291025507111
		4 4 0.27060350674911027 5 0.18005645208039711 11 0.48862439211970421 
		12 0.060715649050788398
		4 3 0.13177691203688216 4 0.29791715297226379 11 0.50011443346568296 
		12 0.070191501525171077
		4 3 0.12501716613769531 4 0.30891889333724976 5 0.12541389465332031 
		11 0.44065004587173462
		4 3 0.23413442900301881 4 0.33118181479997433 11 0.42697795012702466 
		12 0.0077058060699821589
		4 3 0.2219729870557785 4 0.33852139115333557 5 0.034073397517204285 
		11 0.40543222427368164
		4 2 0.0018616006735641519 3 0.29724574130575043 4 0.35130846549473954 
		11 0.34958419252594586
		4 3 0.28648814398895123 4 0.35820552506555509 5 0.004257267317228388 
		11 0.35104906362826527
		4 2 0.0034637979931314805 3 0.33299762235417291 4 0.36531624444624666 
		11 0.29822233520644897
		4 2 0.0018463417071048474 3 0.32251469314551995 4 0.37010757298314068 
		11 0.30553139216423453
		4 2 0.005081254430967885 3 0.3554741675669828 4 0.37653162391635897 
		11 0.26291295408569032
		4 3 0.34421301577294228 4 0.37889678044829589 7 0.0065003434566384037 
		11 0.27038986032212337
		4 3 0.36797130656199611 4 0.38312352274542338 7 0.03913939057498262 
		11 0.20976578011759789
		4 3 0.35518425967681599 4 0.38306248473422599 7 0.051331349099661028 
		11 0.21042190648929704
		4 3 0.37103837313832672 4 0.38384070563494371 7 0.20437933276169748 
		11 0.040741588465032112
		4 3 0.35777828763757435 4 0.38310826538332299 7 0.20653085795288642 
		11 0.052582589026216216
		4 2 0.0063935303524678827 3 0.36308842593077956 4 0.37756922524597214 
		7 0.25294881847078038
		4 3 0.3512626838932662 4 0.37856107438994985 7 0.26343175413109321 
		11 0.0067444875856907385
		4 2 0.0051270314133953091 3 0.34595254450238361 4 0.36580452731778318 
		7 0.28311589676643795
		4 2 0.0029297321598271706 3 0.33516442276292407 4 0.3676966373965645 
		7 0.2942092076806842
		4 2 0.0035248339727851799 3 0.31747921539927854 4 0.34943159576704391 
		7 0.32956435486089242
		4 2 0.0018768596950416217 3 0.30922406947848396 4 0.35306325595949689 
		7 0.33583581486697756
		4 3 0.26445410049638302 4 0.32455939538120321 7 0.4021973073809938 
		8 0.0087891967414199818
		4 3 0.26329443005823211 4 0.33203631825020341 7 0.39919126256848458 
		8 0.0054779891230798648
		4 3 0.16623178124427795 4 0.28140687942504883 7 0.47402152419090271 
		8 0.078339815139770508
		4 3 0.18327611548247846 4 0.29863431827251374 7 0.46675821791024341 
		8 0.051331348334764326
		4 3 0.057831694086995282 4 0.22487220419427981 7 0.47667658861737622 
		8 0.2406195131013488
		4 3 0.070389865780027719 4 0.24612801900315256 7 0.47785153272969227 
		8 0.20563058248712746
		4 3 0.013855191633805036 4 0.18034638145325591 7 0.50211339300483981 
		8 0.30368503390809926
		4 3 0.020782787585066121 4 0.2053559147420069 7 0.50485998956330114 
		8 0.26900130810962591
		4 3 0.0018768596950416217 4 0.14250400679011829 7 0.52033263505475202 
		8 0.33528649846008807
		4 3 0.0039063096628533253 4 0.1646295959447264 7 0.52922863556785338 
		8 0.30223545882456687
		4 4 0.10597390809809865 5 0.0045777066233662761 7 0.5281452600526515 
		8 0.36130312522588354
		4 4 0.1164873750900398 5 0.018738079606688624 7 0.5347219049775388 
		8 0.33005264032573284
		4 4 0.063706414572689316 5 0.02853437214993166 7 0.52872510143025109 
		8 0.37903411184712793
		4 4 0.063935303150643455 5 0.073685818518486892 7 0.52495611496204309 
		8 0.33742276336882654
		4 4 0.026520180127996916 5 0.067887389560716757 7 0.52919812094639862 
		8 0.37639430936488771
		4 4 0.022919051349163055 5 0.098100252449512482 7 0.53203630447387695 
		8 0.34694439172744751
		4 4 0.012314030510674196 5 0.065766384605265155 7 0.5373769828390168 
		8 0.38454260204504387
		4 4 0.010650797836349514 5 0.098283358742064078 7 0.53975737547298563 
		8 0.35130846794860082
		4 4 0.016250858174176094 5 0.069504842550520834 7 0.53191423713367936 
		8 0.38233006214162368
		4 4 0.023178454574862326 5 0.13112077165812541 7 0.51963073208790544 
		8 0.3260700416791068
		4 4 0.017181659581389397 5 0.014236667577981352 7 0.52483405100199154 
		8 0.44374762183863764
		4 4 0.015533684854149627 5 0.013305867177565647 7 0.52463567598951022 
		8 0.44652477197877449
		4 4 0.028137637564331644 5 0.016128786058433223 7 0.52413213741157327 
		8 0.43160143896566183
		4 4 0.0077821012850894326 7 0.49700159598190941 8 0.47672236698299558 
		9 0.01849393575000571
		4 4 0.012558175274279295 7 0.49854275677081711 8 0.47229725210424001 
		9 0.016601815850663587
		4 4 0.028351262079778769 7 0.49719998008944105 8 0.45949491644513368 
		9 0.014953841385646531
		4 3 0.024704354918229601 4 0.069108111329477279 7 0.5181048338750619 
		8 0.38808269987723121
		4 3 0.047013047382041109 4 0.05920500592581919 7 0.47862973096028372 
		8 0.41515221573185601
		4 3 0.066803999245166779 4 0.12272831052541733 7 0.4927290678024292 
		8 0.31773862242698669
		4 3 0.10995650872652965 4 0.11375600675111999 7 0.4327153499019839 
		8 0.34357213462036645
		4 3 0.12800793540489577 4 0.19420157662334409 7 0.43222705173830767 
		8 0.2455634362334525
		4 3 0.13687342609276512 4 0.28932631446907392 7 0.41268024463475117 
		8 0.16112001480340979
		4 3 0.13559167289125432 4 0.41060501948900552 5 0.11154344844137801 
		7 0.34225985917836216
		4 3 0.19905394315719604 4 0.28216981887817383 7 0.34277868270874023 
		8 0.17599755525588989
		4 3 0.20169375836849213 4 0.35617607831954956 7 0.32379645109176636 
		8 0.11833371222019196
		4 3 0.19771114580962496 4 0.44417486918493715 7 0.29759670190801329 
		8 0.060517283097424601
		4 3 0.17007705695984554 4 0.50070953742198299 5 0.077470057289824312 
		7 0.25174334832834711
		4 3 0.11273365551779907 4 0.47876707076107761 5 0.1604486119780586 
		7 0.24805066174306467
		4 3 0.26262301402258137 4 0.41387045691810886 7 0.24213016213573635 
		8 0.081376366923573362
		4 3 0.25000381004058181 4 0.46985580642044905 7 0.2311436639885667 
		8 0.048996719550402468
		4 3 0.22586404039558813 4 0.52353704560775738 5 0.032516975319202716 
		7 0.21808193867745182
		4 3 0.19052415092911221 4 0.56771190454804643 5 0.039383535369056269 
		7 0.20238040915378505
		4 3 0.13820096335556495 4 0.54511330481196552 5 0.10493629034845939 
		7 0.21174944148401018
		4 3 0.2950331899713709 4 0.4887159521361733 7 0.17785915931156829 
		8 0.038391698580887527
		4 3 0.26701763272285461 4 0.53606468439102173 7 0.17735561728477478 
		8 0.019562065601348877
		4 3 0.22940413568390855 4 0.57364767576140285 7 0.17326618666475196 
		11 0.023682001889936619
		4 3 0.18962386391776698 4 0.60207522364016786 7 0.16585031275339657 
		11 0.042450599688668544
		4 3 0.15329213040677864 4 0.61550317589744075 7 0.18837262198847401 
		11 0.042832071707306421
		4 3 0.29800870070951446 4 0.53771267618776208 7 0.14566261605124087 
		8 0.018616007051482572
		4 3 0.25845730545425138 4 0.57026017243284899 7 0.14848554272656833 
		11 0.022796979386331323
		4 3 0.22250705708741705 4 0.59295033745895698 7 0.14854657483980163 
		11 0.035996030613824385
		4 3 0.19855039339457733 4 0.61078812284587647 7 0.14155795049259681 
		11 0.049103533266949405
		4 3 0.15748836686791357 4 0.63071640695320097 7 0.15272754999725335 
		11 0.059067676181632139
		4 3 0.28290226054351225 4 0.5648432174101079 7 0.13434043051215228 
		11 0.017914091534227617
		4 3 0.2514991988009066 4 0.58059052990962201 7 0.13878079861083631 
		11 0.029129472678635103
		4 3 0.23511101393070449 4 0.58635843018575928 7 0.1348439758078902 
		11 0.043686580075646117
		4 3 0.24104676781525064 4 0.58515297494600749 7 0.11821164014620125 
		11 0.055588617092540607
		4 3 0.19365224242210388 4 0.61750209331512451 7 0.12561227381229401 
		11 0.0632333904504776
		4 3 0.27850767114129554 4 0.57274739174110445 7 0.13699549015532139 
		11 0.01174944696227857
		4 3 0.2690775990486145 4 0.56710153818130493 7 0.13168536126613617 
		11 0.032135501503944397
		4 3 0.28491646369825824 4 0.55942625432565329 7 0.10844586910805705 
		11 0.047211412868031259
		4 3 0.31686884164810181 4 0.55049973726272583 7 0.064240485429763794 
		11 0.068390935659408569
		4 3 0.26472877469924189 4 0.57644007442742318 7 0.089936670290802781 
		11 0.068894480582532266
		4 2 0.019516289234161377 3 0.29404136538505554 4 0.54758524894714355 
		7 0.13885709643363953
		4 3 0.32570382042684165 4 0.5416800228409463 7 0.10827801819113964 
		11 0.02433813854107246
		4 3 0.36626231261049608 4 0.52735179073342919 7 0.040283817347692506 
		11 0.066102079308382286
		4 2 0.012085145091756068 3 0.40279238590837224 4 0.50620280659155759 
		11 0.078919662408314106
		4 3 0.35439076755649768 4 0.52991532884601256 7 0.037659264820372573 
		11 0.078034638777117138
		4 2 0.05490196103266641 3 0.33838406079119421 4 0.49719998055249459 
		7 0.10951399762364478
		4 2 0.049423970097959152 3 0.39763486237214929 4 0.49262225444383079 
		11 0.060318913086060758
		4 2 0.053360800593784445 3 0.41725795994783238 4 0.45694666590228677 
		11 0.072434573556096407
		4 2 0.050370030105113983 3 0.43773555755615234 4 0.43904784321784973 
		11 0.072846569120883942;
	setAttr ".wl[134:326].w"
		4 2 0.017593652009963989 3 0.42842754721641541 4 0.47801938652992249 
		11 0.07595941424369812
		4 2 0.16884108076439516 3 0.37334248840819101 4 0.41078812343017895 
		7 0.047028307397234896
		4 2 0.13871976526499144 3 0.41005569085395799 4 0.39372854838179727 
		11 0.057495995499253341
		4 2 0.11142137397628932 3 0.43265431152311762 4 0.38823529210160762 
		11 0.067689022398985416
		4 2 0.087800413370132446 3 0.43164721131324768 4 0.40833142399787903 
		11 0.072220951318740845
		4 2 0.038529030978679657 3 0.43813228607177734 4 0.44644847512245178 
		11 0.076890207827091217
		4 2 0.25590905928476243 3 0.38109407396754735 4 0.31503776185270788 
		11 0.047959104894982355
		4 2 0.20863661014559409 3 0.41029983453229191 4 0.32393377777983412 
		11 0.057129777542279825
		4 2 0.18121614647173553 3 0.41982146159213496 4 0.3486686569004806 
		11 0.050293735035648907
		4 2 0.15274280309677124 3 0.38535133004188538 4 0.39182117581367493 
		12 0.070084691047668457
		4 3 0.40108338297220603 4 0.46861982694730031 11 0.059555963125496825 
		12 0.070740826954996783
		4 2 0.33836880326271057 3 0.37013810873031616 4 0.25250628590583801 
		11 0.038986802101135254
		4 2 0.30351719260215759 3 0.38294041156768799 4 0.27455559372901917 
		12 0.038986802101135254
		4 2 0.27133592761057668 3 0.35921263427128913 4 0.30447852384687568 
		12 0.064972914271258453
		4 2 0.24582284322645004 3 0.3431906648994883 4 0.33797206971090926 
		12 0.073014422163152362
		4 2 0.13430991768836975 3 0.36025023460388184 4 0.41953155398368835 
		12 0.085908293724060059
		4 2 0.44574654434432492 3 0.32043946028083159 4 0.1981078848101786 
		12 0.035706110564664828
		4 2 0.41150531019454717 3 0.31723505140380914 4 0.2192721507725412 
		12 0.051987487629102588
		4 2 0.38219272520851011 3 0.31239795219305228 4 0.24673838545771859 
		12 0.05867093714071904
		4 2 0.364553302526474 3 0.31129929423332214 4 0.26355382800102234 
		12 0.060593575239181519
		4 2 0.23189134723029026 3 0.3339589511308152 4 0.35651179882502704 
		12 0.077637902813867454
		4 0 0.046234835455955962 2 0.57056534927970193 3 0.23764400449742382 
		4 0.14555581076691834
		4 0 0.052994583394317889 2 0.54811931269004177 3 0.24107729167950107 
		4 0.15780881223613932
		4 0 0.056458381124928243 2 0.5433279973143339 3 0.24747081561891018 
		4 0.15274280594182771
		4 0 0.052445259140600484 2 0.55556571690576417 3 0.25137713645166582 
		4 0.14061188750196951
		4 2 0.36900892441337269 3 0.31175708422336262 4 0.26187532847514011 
		12 0.057358662888124627
		4 0 0.10737773936059683 2 0.68043030322239262 3 0.13228045601070607 
		4 0.079911501406304555
		4 0 0.11107041935035034 2 0.67721064412319609 3 0.14032197312240244 
		4 0.071396963404051147
		4 0 0.11340504673486489 2 0.69047074223923055 3 0.14029144979470504 
		4 0.05583276123119963
		4 0 0.11342031101644966 2 0.71268787123822785 3 0.12811474883898344 
		4 0.045777068906339077
		4 0 0.050400548809779039 2 0.57935453756200983 3 0.23961242078868494 
		4 0.13063249283952622
		4 0 0.18146029385120113 1 0.045365073462800283 2 0.71992064595104233 
		3 0.053253986734956307
		4 0 0.18652628431665258 1 0.046631571079163145 2 0.7151293185171832 
		3 0.051712826087001063
		4 0 0.1901121586561203 1 0.0475318543612957 2 0.71918821334838867 
		3 0.043167773634195328
		4 0 0.18487831011051864 1 0.046204318738112413 2 0.73217364347498548 
		3 0.036743727676383488
		4 0 0.11497672690069946 2 0.7499656705184492 3 0.1020370800124 
		4 0.033020522568451324
		4 0 0.27058824443203544 1 0.067643246410807184 2 0.6484779010781998 
		3 0.013290608078957586
		4 0 0.27608147520647824 1 0.068986036525909192 2 0.64434272650948476 
		3 0.010589761758127826
		4 0 0.27098498354073575 1 0.067582206448514898 2 0.65018691085696767 
		3 0.011245899153781663
		4 0 0.21776150288672094 1 0.054413672840671647 2 0.703501943704683 
		3 0.024322880567924383
		4 0 0.17195391398736962 1 0.042984663799633623 2 0.74493019662901472 
		3 0.040131225583982084
		4 0 0.36296636187301989 1 0.090592817273579318 2 0.54409093146106591 
		3 0.0023498893923349206
		4 0 0.36328679779951628 1 0.09031815195390494 2 0.54380101649212997 
		3 0.0025940337544488306
		3 0 0.45705347572187371 1 0.11421377786675427 2 0.42873274641137205
		3 0 0.45682459729295521 1 0.11396963064395166 2 0.42920577206309307
		3 0 0.5563744472376837 1 0.1390859824146623 2 0.30453957034765394
		3 0 0.55243762816954978 1 0.13806363067315358 2 0.30949874115729664
		3 0 0.64724193074578251 1 0.16180666798929369 2 0.19095140126492377
		3 0 0.64093995094299316 1 0.16023498773574829 2 0.19882506132125854
		3 0 0.72216373143968182 1 0.18054474755715766 2 0.097291521003160464
		3 0 0.7153582030188903 1 0.17883573605742853 2 0.10580606092368111
		3 0 0.77305256744435003 1 0.1932555124666131 2 0.03369192008903682
		3 0 0.7679255375884313 1 0.1919890137914117 2 0.040085448620156984
		3 0 0.79545281132137602 1 0.19885557343602234 2 0.0056916152426016988
		3 0 0.79349965670006006 1 0.19836728478040558 2 0.0081330585195344349
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		3 0 0.79572747396342858 1 0.19893186849085714 2 0.0053406575457142181
		3 0 0.79505607689302149 1 0.19876401922325537 2 0.0061799038837231732
		3 0 0.77749294187406626 1 0.19436942077124383 2 0.028137637354689906
		3 0 0.77683680526132881 1 0.1942168307097924 2 0.028946364028878846
		3 0 0.74039826019114785 1 0.1850919356535399 2 0.074509804155312317
		3 0 0.74015411511637708 1 0.18504615817390971 2 0.074799726709713285
		3 0 0.73728541872012421 1 0.18432898407439177 2 0.078385597205483978
		3 0 0.76574349688643029 1 0.19143968891888741 2 0.042816814194682293
		3 0 0.68848706317673725 1 0.17212176579418428 2 0.13939117102907853
		3 0 0.68691538740820612 1 0.17172503215484272 2 0.14135958043695121
		3 0 0.6228274888642874 1 0.15570305751869254 2 0.22146945361702006
		3 0 0.6206454542183063 1 0.15516899294899414 2 0.22418555283269953
		3 0 0.54612040519714355 1 0.13653773069381714 2 0.31734186410903931
		3 0 0.54419774627980211 1 0.13604943656995053 2 0.31975281715024734
		3 0 0.4622568155656992 1 0.11557183328589921 2 0.42217135114840154
		3 0 0.4609140157699585 1 0.11522087454795837 2 0.42386510968208313;
	setAttr ".wl[327:456].w"
		3 0 0.3787594381159628 1 0.094697488923408263 2 0.52654307296062897
		4 0 0.37814908048747392 1 0.094544899516163475 2 0.5262531475183394 
		3 0.0010528724780231621
		4 0 0.29835965374991358 1 0.074586098740322015 2 0.62371252181086689 
		3 0.0033417256988975542
		4 0 0.29744410168561036 1 0.074357210724181375 2 0.6235294269452637 
		3 0.0046692606449446096
		4 0 0.22200349946498174 1 0.055497060169068628 2 0.70904098290388984 
		3 0.013458457462059859
		4 0 0.22008086699977356 1 0.055024031447201908 2 0.70646220314044106 
		3 0.018432898412583585
		4 0 0.15025558955776996 1 0.037567712086679694 2 0.76140993266247259 
		3 0.050766765693077698
		4 0 0.1484702864262909 1 0.037125201001302927 2 0.75550468746026167 
		3 0.05889982511214456
		4 0 0.09036393021522228 2 0.73623254383389991 3 0.13105974040753268 
		8 0.042343785543345176
		4 0 0.089539936007187959 2 0.73662929354926021 3 0.13005263861170713 
		8 0.043778131831844674
		4 2 0.59212635182957796 3 0.21649500082448123 4 0.1239490323081901 
		8 0.067429615037750745
		4 2 0.59501028947547507 3 0.20968948617114852 4 0.12410162574204245 
		8 0.071198598611333944
		4 2 0.40859082036770267 3 0.28471809413494098 4 0.21631190019613578 
		8 0.090379185301220522
		4 2 0.41689172697731647 3 0.28290227266328238 4 0.2052185848744108 
		8 0.09498741548499029
		4 2 0.26100557848061934 3 0.34042876705207847 4 0.28470283534599217 
		8 0.11386281912130997
		4 2 0.26753643155097961 3 0.34431982040405273 4 0.2690165638923645 
		8 0.11912718415260315
		4 2 0.13990996986493423 3 0.37949187128978779 4 0.33566797279816823 
		8 0.14493018604710975
		4 2 0.13891813365993103 3 0.38539711215193739 4 0.32262149933906642 
		8 0.15306325484906516
		4 3 0.38516822170340848 4 0.36266118017836524 8 0.17143511644426646 
		10 0.080735481673959775
		4 3 0.37653162794909156 4 0.33807888375163908 8 0.1764553325142314 
		10 0.1089341557850379
		4 3 0.35616081953048706 4 0.35489434003829956 8 0.18063630163669586 
		9 0.10830853879451752
		4 3 0.35257496641781255 4 0.34148164820339572 8 0.2068970753201006 
		10 0.099046310058691134
		4 3 0.32709237933158875 4 0.33698025345802307 8 0.18179598450660706 
		9 0.15413138270378113
		4 3 0.31438162454394064 4 0.31619745021764262 8 0.22035553723043894 
		9 0.14906538800797778
		4 3 0.3129777954962521 4 0.31859311936189411 8 0.19186693715850917 
		9 0.1765621479833446
		4 3 0.28247502446174622 4 0.28197145462036133 8 0.23189134895801544 
		9 0.20366217195987701
		4 3 0.30235752463340759 4 0.29324787855148315 8 0.22342260181903839 
		9 0.18097199499607086
		4 3 0.25883879486206784 4 0.24087891754868873 8 0.25929655852030042 
		9 0.240985729068943
		4 3 0.28537422843835097 4 0.2544594444999016 8 0.29544517838128176 
		9 0.16472114868046564
		4 3 0.22951095148192274 4 0.18362707173268603 8 0.32077515603266887 
		9 0.26608682075272233
		4 3 0.22496375441551208 4 0.16711680591106415 7 0.22923628985881805 
		8 0.37868314981460571
		4 3 0.16554513326965073 7 0.1179522407360041 8 0.44063478051670224 
		9 0.27586784547764293
		4 3 0.13446250457717102 4 0.074464030009031068 7 0.35088121629594848 
		8 0.44019224911784938
		4 3 0.081452659655715076 7 0.21719690995516694 8 0.46398108851923736 
		9 0.23736934186988068
		4 3 0.044434271421773197 7 0.41376363922831683 8 0.46666666517655064 
		9 0.075135424173359389
		4 3 0.014389258146085928 7 0.33485922841092997 8 0.48126954736690125 
		9 0.16948196607608285
		4 3 0.0056610973710038625 7 0.44988173372079171 8 0.47612726821413431 
		9 0.068329900694070106
		3 7 0.38968490973584491 8 0.48462652437945419 9 0.12568856588470093
		3 7 0.46272984147071838 8 0.47873654961585999 9 0.058533608913421631
		3 7 0.41318379909134362 8 0.47966735482959399 9 0.10714884607906239
		3 7 0.46343174922042896 8 0.47649348137150316 9 0.06007476940806783
		3 7 0.41379416297222793 8 0.47125962727710324 9 0.11494620975066877
		3 7 0.4604257345199585 8 0.47113755345344543 9 0.068436712026596069
		3 7 0.40775158393753197 8 0.46021210461538875 9 0.13203631144707931
		3 7 0.45427635312080383 8 0.46347752213478088 9 0.082246124744415283
		3 7 0.40071716904640198 8 0.44893568754196167 9 0.15034714341163635
		3 7 0.44615853830036234 8 0.45377279342203125 9 0.10006866827760641
		3 7 0.39597162014288279 8 0.4371251994799793 9 0.16690318037713794
		3 7 0.43739986745566029 8 0.44399175378674083 9 0.11860837875759883
		3 7 0.39279773831367493 8 0.42708477377891541 9 0.18011748790740967
		3 7 0.42858014149338219 8 0.43347830226240014 9 0.13794155624421769
		3 7 0.38986801520186642 8 0.4179598626798412 9 0.19217212211829243
		4 4 0.0017395284755675998 7 0.41704433670914343 8 0.41853969801986013 
		9 0.1626764367954289
		3 7 0.38457313179969788 8 0.40691232681274414 9 0.20851454138755798
		4 4 0.0052948809530325453 7 0.40317387327491011 8 0.39940489268407442 
		9 0.19212635308798293
		4 4 0.001617456328958282 7 0.3728847224739063 8 0.3931181748976465 
		9 0.2323796462994889
		4 4 0.017029069490947346 7 0.3923704951433129 8 0.37787440700735453 
		9 0.21272602835838517
		4 4 0.008529793629977734 7 0.36025024131406547 8 0.37593651518107418 
		9 0.25528344987488261
		4 4 0.050965134624002144 7 0.39855039565135236 8 0.35600823561856415 
		9 0.19447623410608136
		4 4 0.035446707027231503 7 0.35796138510867437 8 0.35281911360912355 
		9 0.25377279425497057
		4 3 0.19945067167282104 4 0.15187305212020874 7 0.40285342931747437 
		8 0.24582284688949585
		4 4 0.12310978586808166 7 0.38612955233261659 8 0.29800870570527455 
		9 0.19275195609402723
		4 3 0.36211184071874442 4 0.27257192439480044 7 0.32500189905988314 
		8 0.040314335826572061
		4 3 0.35016402471749475 4 0.25900664829087761 7 0.33398946995292056 
		8 0.056839857038707073
		4 2 0.037796598631825273 3 0.41503012953382229 4 0.31879148481025332 
		7 0.22838178702409914
		4 2 0.043396659518753433 3 0.42278170900629253 4 0.30464637506489733 
		7 0.22917525641005676
		4 2 0.044831006382971814 3 0.44840161656136462 4 0.33311971029282478 
		7 0.17364766676283877
		4 2 0.050583657065718088 3 0.46350804143960789 4 0.32007324814823734 
		7 0.16583505334643667
		4 2 0.048783093690872192 3 0.47356373071670532 4 0.34505227208137512 
		7 0.13260090351104736
		4 2 0.055374990942422334 3 0.49369039947654902 4 0.33237200851599868 
		7 0.11856260106502994
		4 2 0.045578700407942763 3 0.46349278955706935 4 0.34628824044555873 
		11 0.14464026958942916
		4 2 0.051438164924050962 3 0.48139161768167499 4 0.33241779231313229 
		11 0.13475242508114177
		4 2 0.036835279452932176 3 0.42549783149919596 4 0.33437094216931962 
		11 0.20329594687855224
		4 2 0.041611350142702085 3 0.4406500360224388 4 0.31601434239713083 
		11 0.20172427143772831
		4 2 0.027267871475346147 3 0.3851682252905671 4 0.30644694027760427 
		11 0.28111696295648247
		4 3 0.39427787212385934 4 0.278156698786306 11 0.28496223794282316 
		12 0.042603191147011485
		4 3 0.30070954785279591 4 0.23364614124332472 11 0.3809414832364133 
		12 0.084702827667466007
		4 3 0.26184481382369995 4 0.17779812216758728 11 0.36899366974830627 
		12 0.19136339426040649
		4 3 0.13698023557662964 4 0.13298237323760986 11 0.43605706095695496 
		12 0.29398033022880554
		4 3 0.086839093464030417 11 0.42575722298387852 12 0.34280919517861014 
		13 0.14459448837348091
		4 4 0.067139699554892629 11 0.44516670372212896 12 0.36322575536947133 
		13 0.12446784135350702
		4 4 0.032135501025088116 11 0.42175936070443154 12 0.37067216082405802 
		13 0.17543297744642231
		4 4 0.037918669229115118 11 0.4520332633116575 12 0.39311818313534291 
		13 0.11692988432388451
		4 4 0.015259021978410083 11 0.4338292503757174 12 0.40007630214137752 
		13 0.15083542550449497
		4 4 0.017792019926786348 11 0.45687037536177644 12 0.41998931609098122 
		13 0.10534828862045598
		4 4 0.0062256808048440351 11 0.44470893425532004 12 0.42723735291583298 
		13 0.12182803202400291
		4 4 0.0079346913105371279 11 0.46503394409051219 12 0.44652476490917836 
		13 0.080506599689772362
		4 4 0.0022430762417936768 11 0.4574959922086726 12 0.45120928164208718 
		13 0.089051649907446517
		4 4 0.0036011292237967223 11 0.47490654147547784 12 0.4656443073562842 
		13 0.055848021944441252
		3 11 0.47037461049575646 12 0.46851300844167909 13 0.061112381062564392
		4 4 0.0012817578378303369 11 0.4845197196262705 12 0.47643244222138781 
		13 0.037766080314511362
		3 11 0.47972839534586226 12 0.47862973274331838 13 0.041641871910819354
		4 4 0.0023346303621531693 11 0.49082169199569592 12 0.48027771968543237 
		13 0.026565957956718522
		3 11 0.48612192273139954 12 0.48464179039001465 13 0.029236286878585815
		4 4 0.011749447421864631 11 0.49047074132993507 12 0.47696650428017467 
		13 0.020813306968025642
		4 4 0.0041657130913303709 11 0.48743419454736364 12 0.48538948706874685 
		13 0.023010605292559171
		4 4 0.039230946451425552 11 0.4768139123916626 12 0.46462196111679077 
		13 0.019333180040121078
		4 4 0.017029069649542917 11 0.47885862795585327 12 0.47734797801101914 
		13 0.026764324383584632
		4 4 0.075242235065327956 11 0.46193637712586821 12 0.45299457786520214 
		13 0.0098268099436017043
		4 4 0.033432517387527137 11 0.46836042665891586 12 0.46758219861005729 
		13 0.030624857343499682
		4 3 0.013763638085092995 4 0.107835507878703 11 0.4424963850295508 
		12 0.43590446900665325
		4 4 0.048828869148551127 11 0.4545815204348132 12 0.45442893254703037 
		13 0.042160677869605312
		4 3 0.046173799610980601 4 0.1338826561947068 11 0.41167315687360928 
		12 0.40827038732070331
		4 4 0.060715650407888934 11 0.43802548270720026 12 0.44211489785676633 
		13 0.059143969028144498
		4 3 0.10458533465862274 4 0.18094147741794586 11 0.35478752851486206 
		12 0.35968565940856934
		4 3 0.074998095631599426 4 0.094682231545448303 11 0.40180057287216187 
		12 0.42851909995079041
		4 3 0.18268101189555244 4 0.23447013250693877 11 0.27754635032335445 
		12 0.30530250527415431
		4 3 0.16140992939472198 4 0.14894331991672516 11 0.31517508625984192 
		12 0.37447166442871094
		4 3 0.25566491484642029 4 0.29358357191085815 11 0.18754863739013672 
		12 0.26320287585258484
		4 3 0.25513085722923279 4 0.23173876106739044 11 0.19821469485759735 
		12 0.31491568684577942
		4 3 0.31676202540454229 4 0.34094759313840278 12 0.22427710556571029 
		13 0.11801327589134461
		4 3 0.31546502835355655 4 0.29477378286758388 12 0.24846264349724884 
		13 0.1412985452816107
		4 3 0.31641107797622681 4 0.33981841802597046 12 0.18558022379875183 
		13 0.1581902801990509
		4 3 0.31932554600612956 4 0.31337452868743326 12 0.19531548605309385 
		13 0.17198443925334334
		4 3 0.31232165824887664 4 0.34720378596777052 12 0.17375448087223647 
		13 0.16672007491111643
		4 3 0.32242313027381897 4 0.33127337694168091 12 0.17897306382656097 
		13 0.16733042895793915
		4 3 0.32005798816680908 4 0.35596245527267456 12 0.17114518582820892 
		13 0.15283437073230743
		4 3 0.33803310990333557 4 0.3492942750453949 12 0.17819485068321228 
		13 0.13447776436805725
		4 3 0.34833294153213501 4 0.37451744079589844 12 0.1735256016254425 
		13 0.10362401604652405
		4 3 0.37611963224054479 4 0.37605859708611378 12 0.18525978370726753 
		14 0.062561986966073901
		4 2 0.1512169047827451 3 0.34500648543219314 4 0.35661860237662191 
		12 0.1471580074084399
		4 2 0.15307850907625989 3 0.35295643876557886 4 0.33939116687489795 
		12 0.15457388528326324
		4 2 0.2557106931188009 3 0.32187381626571576 4 0.31528190013231261 
		12 0.10713359048317067
		4 2 0.27330433915101976 3 0.31827267530154174 4 0.29045548602259924 
		12 0.11796749952483923
		4 2 0.41690698266029358 3 0.27856871485710144 4 0.23141832649707794 
		12 0.073105975985527039
		4 2 0.4320134254694985 3 0.26355382996465138 4 0.21387045244776048 
		12 0.090562292118089582
		4 0 0.048233769834041595 2 0.62081331014633179 3 0.21135270595550537 
		4 0.11960021406412125
		4 2 0.64141298296172899 3 0.18561074414269244 4 0.11200121957065493 
		12 0.060975053324923714
		4 0 0.11142137688182807 2 0.75793087764803646 3 0.092332341120885092 
		12 0.038315404349250362
		4 2 0.38104829901919324 3 0.3035477158342994 4 0.25404745813547558 
		12 0.061356527011031788;
	setAttr ".wl[457:583].w"
		4 2 0.23584344807383828 3 0.32585641498970674 4 0.34398412448179627 
		12 0.094316012454658649
		4 2 0.22940413824769956 3 0.32990005858168048 4 0.35614556339491577 
		12 0.084550239775704139
		4 2 0.14210727387347002 3 0.3355611462723867 4 0.3877470079735813 
		12 0.13458457188056194
		4 2 0.13270771602323439 3 0.33824673547034512 4 0.41213092514970096 
		12 0.11691462335671948
		4 2 0.12979324162006378 3 0.34766155481338501 4 0.42601662874221802 
		12 0.096528574824333191
		4 3 0.3201342773417491 4 0.43297474931218105 12 0.1382925191776079 
		13 0.10859845416846195
		4 3 0.34279393383576123 4 0.46619363577231088 12 0.1068436703046336 
		13 0.084168760087294278
		4 3 0.36653696671418173 4 0.48168154474314573 12 0.091203173446584337 
		13 0.060578315096088159
		4 3 0.33073929445057054 4 0.4708323846881447 12 0.10321202282923495 
		13 0.095216298032049812
		4 3 0.36174562303911428 4 0.49320211639104694 12 0.083939879507274329 
		13 0.061112381062564392
		4 3 0.39372854251478484 4 0.47949950458110857 11 0.068711375632543092 
		12 0.058060577271563489
		4 3 0.37631800910948965 4 0.49887845106005091 11 0.056275274814200679 
		12 0.068528265016258749
		4 3 0.40408941802315845 4 0.48204776285553153 11 0.070832378634569204 
		12 0.043030440486740762
		4 2 0.014679179294457615 3 0.43926145931012478 4 0.46973373742264368 
		11 0.076325623972773912
		4 3 0.40866711583485038 4 0.48349737940915904 11 0.072938121583543264 
		12 0.034897383172447297
		4 3 0.43079270949678028 4 0.48384832254391186 11 0.07803463761431044 
		12 0.007324330344997413
		4 3 0.40309757332119922 4 0.50360876743912597 7 0.014587625052117394 
		11 0.078706034187557464
		4 3 0.40450140683166158 4 0.49347677643046983 7 0.021759364672901613 
		11 0.08026245206496696
		4 3 0.36194398459875604 4 0.52182804760593104 7 0.036545358053663997 
		11 0.079682609741648883
		4 3 0.30745402322099386 4 0.55469597005876869 7 0.059723813754213755 
		11 0.078126192966023758
		4 3 0.31519034974560661 4 0.55082018004089861 7 0.045014113858552481 
		11 0.088975356354942262
		4 3 0.25796901603112332 4 0.58829634066753822 7 0.067017620794081217 
		11 0.086717022507257255
		4 3 0.21139848862285879 4 0.61077286633172234 7 0.10008392781269335 
		11 0.077744717232725538
		4 3 0.19450674806157686 4 0.62847333678250505 7 0.071259632175716514 
		11 0.10576028298020151
		4 3 0.14804303535786989 4 0.64856945985131365 7 0.1054398409616959 
		11 0.097947663829120513
		4 3 0.14015412226204482 4 0.64821850770549094 7 0.1332417716589438 
		11 0.078385598373520382
		4 3 0.094468603159530526 4 0.69648279316312356 7 0.087754638964413975 
		11 0.12129396471293191
		4 3 0.092698557783684757 4 0.68693064619704125 7 0.12971694574181816 
		11 0.090653850277455886
		4 3 0.11754024511113215 4 0.6546273085185742 7 0.16258486741964071 
		11 0.065247578950652946
		4 3 0.051956969276872107 4 0.6864271036083418 5 0.16400396518401866 
		7 0.097611961930767405
		4 3 0.073929958596303746 4 0.63671321151191895 5 0.14491492617811952 
		7 0.14444190371365773
		4 3 0.10536355015703031 4 0.59104294905907551 5 0.12352178521875556 
		7 0.18007171556513865
		4 3 0.039383535369056269 4 0.62269015743893052 5 0.25601587367099193 
		7 0.081910433521021286
		4 3 0.062867172999190882 4 0.58344394837981395 5 0.23514153413685462 
		7 0.11854734448414064
		4 3 0.08889906108379364 4 0.5389639139175415 5 0.20325016975402832 
		7 0.16888685524463654
		4 3 0.030930037543085522 4 0.5634851613124412 5 0.33652246938615488 
		6 0.069062331758318427
		4 4 0.53937590323156082 5 0.32056152940005633 6 0.080827042761545786 
		7 0.059235524606837051
		4 3 0.069336995482444763 4 0.4767681360244751 5 0.27501335740089417 
		7 0.17888151109218597
		4 3 0.02111848610342959 4 0.46608683032834131 5 0.36351567168239812 
		6 0.14927901188583101
		4 4 0.43590447631407137 5 0.3516746785616478 6 0.14953841380431065 
		7 0.062882431319970122
		4 3 0.010238803846845002 4 0.41660180377511824 5 0.38576334427473435 
		6 0.18739604810330235
		4 4 0.39827573596146504 5 0.37177080192991196 6 0.20990310765730669 
		7 0.020050354451316255
		4 3 0.01106279050575916 4 0.48821240072440242 5 0.38777753241257007 
		6 0.11294727635726837
		4 3 0.0044708936079652147 4 0.42928206540813707 5 0.42543679099376358 
		6 0.14081024999013414
		4 3 0.0045929656708144761 4 0.51042954426235632 5 0.40750743591551297 
		6 0.077470054151316248
		4 3 0.0013733120029973389 4 0.44226748801564886 5 0.46152437829307436 
		6 0.094834821688279461
		4 3 0.00129701685457552 4 0.52652781944324167 5 0.41077285804175073 
		6 0.061402305660432109
		3 4 0.45777064902909581 5 0.46874189726070981 6 0.073487453710194328
		3 4 0.53701073731498028 5 0.3995117306636532 6 0.063477532021366537
		3 4 0.46695659260387112 5 0.457892722754072 6 0.075150684642056889
		4 4 0.53762112696117681 5 0.37460898411046473 6 0.086610203293640636 
		11 0.0011596856347177995
		3 4 0.47322803735733032 5 0.42137789726257324 6 0.10539406538009644
		4 4 0.53154802891686781 5 0.34244296321467876 6 0.11891356237931733 
		11 0.0070954454891361514
		3 4 0.47391471266746521 5 0.37206071615219116 6 0.15402457118034363
		4 4 0.52082092928046919 5 0.3127946935205268 6 0.11682307279766169 
		11 0.049561304401342314
		4 4 0.46788740375958104 5 0.33476767099819926 6 0.18886090903012506 
		11 0.0084840162120946513
		4 4 0.6028381630989772 5 0.29619288665199939 6 0.061936371489885234 
		11 0.039032578759138126
		4 4 0.57964444808264581 5 0.26474404630896503 6 0.035278860873865274 
		11 0.12033264473452394
		4 3 0.01042191254497577 4 0.54077972845067268 5 0.2110170198675522 
		11 0.23778133913679939
		4 4 0.46698711366177603 5 0.12643625124773944 11 0.35051498600501535 
		12 0.056061649085469151
		4 3 0.039734493497001082 4 0.60495918313086949 5 0.17843900421516221 
		11 0.17686731915696727
		4 3 0.049027240050210211 4 0.56406500266758741 5 0.12622263054716937 
		11 0.26068512673503308
		4 3 0.052079038811060227 4 0.50240330203760519 11 0.34090181042210649 
		12 0.10461584872922808
		4 3 0.041947051257684061 4 0.39595636135404766 11 0.36881055878385066 
		12 0.19328602860441763
		4 4 0.35579461256930173 5 0.022705424830750654 11 0.41622034180410589 
		12 0.20527962079584175
		4 3 0.1420309713785495 4 0.5584954702629964 5 0.064682991276427973 
		11 0.23479056708202611
		4 3 0.1455252926463283 4 0.49239337811167072 11 0.26799419721956697 
		12 0.094087132022433961
		4 3 0.12637521514855646 4 0.42204929027034777 11 0.29115739898618159 
		12 0.16041809559491418
		4 3 0.090150302123644152 4 0.34541847529817055 11 0.32329290382654435 
		12 0.24113831875164093
		4 3 0.027634087847046226 4 0.30373084431986941 11 0.39038681838517331 
		12 0.27824824944791104
		4 3 0.25976959064431182 4 0.48339054348610744 11 0.18326085942432924 
		12 0.073579006445251449
		4 3 0.23559929430484772 4 0.44763866066932678 11 0.19974060356616974 
		12 0.11702144145965576
		4 3 0.18425269150357407 4 0.39566644436618026 11 0.23544670290579345 
		12 0.18463416122445223
		4 3 0.13577477431632914 4 0.30740823883700014 11 0.2861371891776146 
		12 0.27067979766905609
		4 3 0.062333103501547513 4 0.24618905874412156 11 0.36025023594591854 
		12 0.33122760180841238
		4 3 0.31360342864987678 4 0.46503394495670536 11 0.13517966765776523 
		12 0.086182958735652571
		4 3 0.26559853949544637 4 0.43254748631339501 11 0.1648584777840745 
		12 0.13699549640708411
		4 3 0.21396200358867645 4 0.35741207003593445 11 0.21524375677108765 
		12 0.21338216960430145
		4 3 0.30986496575277322 4 0.4534828629085208 11 0.12396429386761565 
		12 0.11268787747109027
		4 3 0.27179369330406189 4 0.39023423194885254 11 0.1589379757642746 
		12 0.17903409898281097
		4 3 0.33197527629173879 4 0.46213474181093661 11 0.098008698254694077 
		12 0.10788128364263053
		4 3 0.31557184457778931 4 0.41451132297515869 11 0.10054169595241547 
		12 0.16937513649463654
		4 3 0.34702068308725442 4 0.469336983044915 11 0.066178380949956317 
		12 0.1174639529178742
		4 3 0.32158389208340804 4 0.40163272020768048 12 0.1642786239940133 
		13 0.11250476371489818
		4 3 0.32429999354705208 4 0.44747081732355665 12 0.1250019082799696 
		13 0.10322728084942162
		4 3 0.30650797486305237 4 0.38661783933639526 12 0.1590295284986496 
		13 0.14784465730190277
		4 3 0.30585184237581725 4 0.43164720488120312 12 0.13435569205350142 
		13 0.12814526068947821
		4 3 0.30370029807090759 4 0.38422217965126038 12 0.16018921136856079 
		13 0.15188831090927124
		4 3 0.32405584567702045 4 0.39757382277289299 12 0.16023498534806094 
		13 0.11813534620202562
		4 3 0.35205615091407522 4 0.48880750669252138 12 0.093247884411333262 
		13 0.065888457982070117
		4 3 0.35970092087761252 4 0.49040970571644382 11 0.069871061070792828 
		12 0.080018312335150776
		4 3 0.37846952817763957 4 0.49108109061077643 11 0.073991000927951189 
		12 0.0564583802836328
		4 3 0.35594719913562534 4 0.48479438189263924 11 0.087159537428316003 
		12 0.072098881543419369
		4 3 0.38439002633094788 4 0.48644235730171204 11 0.079774163663387299 
		12 0.049393452703952789
		4 3 0.40668344952184837 4 0.48462653701707575 11 0.07765316304921914 
		12 0.031036850411856737
		4 3 0.3759517739704209 4 0.48102540673735389 11 0.093568326785570505 
		12 0.04945449250665479
		4 3 0.38933393576741554 4 0.48819715057423607 11 0.091615170752341879 
		12 0.030853742906006478
		4 3 0.36824599319971346 4 0.51332873679692381 7 0.02710002318508949 
		11 0.091325246818273295
		4 3 0.34184786295315778 4 0.5028610769339531 11 0.12130921943512686 
		12 0.033981840677762325
		4 3 0.30742351308659976 4 0.54865338359850324 7 0.025955597857304585 
		11 0.11796750545759239
		4 3 0.24998855963332295 4 0.5907835452375344 7 0.04827954692065041 
		11 0.11094834820849223
		4 3 0.2223544716835022 4 0.58605325222015381 5 0.035263597965240479 
		11 0.15632867813110352
		4 3 0.17653163040476486 4 0.64165712359036697 7 0.039032579049953504 
		11 0.14277866695491473
		4 3 0.1318074345247619 4 0.67768366659470647 7 0.060028993935040992 
		11 0.13047990494549061
		4 3 0.091950864969951876 4 0.64528877504600257 5 0.11795224425125486 
		11 0.14480811573279076
		4 3 0.067627987747967425 4 0.67927061499252006 5 0.13727016542449347 
		11 0.11583123183501912
		4 3 0.047974367588281025 4 0.70397497534705278 5 0.1575036227238108 
		11 0.09054703434085537
		4 3 0.021515220884573926 4 0.66543067988970905 5 0.2404516691070423 
		11 0.072602430118674718
		4 3 0.015594720782359239 4 0.6762798403342074 5 0.26102083824194655 
		11 0.047104600641486791
		4 3 0.02209506390704833 4 0.6604257287497235 5 0.2699168349608484 
		7 0.047562372382379814
		4 4 0.61812771115047882 5 0.3319295088901032 6 0.041947052390604915 
		11 0.0079957275688130949
		4 4 0.60984207165177462 5 0.34244296496876553 6 0.039963380135016012 
		7 0.0077515832444437919
		4 3 0.015960937514537362 4 0.59049362494138646 5 0.34383154235623353 
		6 0.049713895187842617
		4 4 0.61492331267621636 5 0.31625849744906875 6 0.054459450171781942 
		11 0.014358739702932995
		4 3 0.030106050276818588 4 0.64365606181283175 5 0.21557946061459543 
		11 0.11065842729575429
		4 3 0.1173113619479943 4 0.59940488932743341 5 0.098451214982605423 
		11 0.1848325337419669
		4 3 0.25717556955619847 4 0.5327534774831213 11 0.17311360264408593 
		12 0.036957350316594362
		4 3 0.34027618676835575 4 0.47917906163899693 11 0.12399481421701333 
		12 0.056549937375633977
		4 3 0.34529641270637512 4 0.4770885705947876 11 0.10377661138772964 
		12 0.073838405311107635
		4 3 0.017944609646063616 4 0.20149537808357526 11 0.41193255551942126 
		12 0.36862745675093983
		4 4 0.15216296797869377 11 0.44971388243351962 12 0.39372855131530349 
		13 0.0043945982724830635
		4 3 0.0054322116674806065 4 0.25322347289827946 11 0.43755244189984066 
		12 0.30379187353439924
		4 4 0.094346531174827983 11 0.47719538434033926 12 0.41364157392476486 
		13 0.014816510560067886
		4 4 0.18916610138761669 5 0.0069123372437701466 11 0.47310597343373728 
		12 0.33081558793487587
		4 4 0.30333408600340006 5 0.035477224605242816 11 0.43854430154508239 
		12 0.22264438784627472
		4 4 0.11190966662646767 5 0.027969787261986193 11 0.50078583416622291 
		12 0.35933471194532324
		1 4 0.23256275404338173;
	setAttr ".wl[583:720].w"
		3 5 0.060578317352806291 11 0.46370641088048237 12 0.24315251772332963
		4 4 0.048493174960557092 5 0.046326393297278605 11 0.51749446128472343 
		12 0.38768597045744091
		4 4 0.12922865152359009 5 0.10554665327072144 11 0.49378195405006409 
		12 0.27144274115562439
		4 4 0.022812238430482565 5 0.044129093150459278 11 0.52053100937202779 
		12 0.41252765904703037
		4 4 0.053299761514369229 5 0.10389868015201867 11 0.5116960330054755 
		12 0.33110552532813659
		4 4 0.03193713280699105 5 0.022186617802382607 11 0.52190433766161637 
		12 0.42397191172900994
		4 4 0.043320360717915729 5 0.084870679585809267 11 0.51821165311687345 
		12 0.35359730657940158
		4 4 0.062256810599611918 11 0.51702142821109986 12 0.40619517204937877 
		13 0.014526589139909448
		4 4 0.083710992717243568 5 0.038193331022411535 11 0.52524603587193863 
		12 0.35284964038840622
		4 4 0.10217441082730613 11 0.50836957542610417 12 0.37366292646209187 
		13 0.015793087284497843
		4 4 0.14224460416322024 5 0.0092011902373029149 11 0.52185856178147072 
		12 0.32669564381800609
		4 3 0.017074845604040878 4 0.15301747506098839 11 0.49460592497433775 
		12 0.33530175436063292
		4 3 0.028168155352609973 4 0.19752803775994543 11 0.49506370063046612 
		12 0.27924010625697848
		4 3 0.072968639977042671 4 0.20958267308460676 11 0.46260777460491487 
		12 0.25484091233343564
		4 3 0.10041962563991547 4 0.25275042653083801 11 0.46434730291366577 
		12 0.18248264491558075
		4 3 0.19851986915975905 4 0.27493706140714091 11 0.44676890636407651 
		12 0.079774163069023463
		4 3 0.22269016421329169 4 0.30673685555630603 11 0.43524834351521602 
		12 0.03532463671518625
		4 3 0.301258864824277 4 0.32613107865798363 11 0.36346990208579139 
		12 0.0091401544319480131
		4 2 0.0043183034004381634 3 0.30220493477263066 4 0.34021514432364514 
		11 0.35326161750328605
		4 2 0.012924391920764654 3 0.35324636496506295 4 0.35237658417645751 
		11 0.28145265893771493
		4 2 0.0070801862375459027 3 0.34406042483516514 4 0.3594415228006414 
		11 0.2894178661266476
		4 2 0.018097199364772443 3 0.38443579983386544 4 0.3673304292013464 
		11 0.23013657160001566
		4 2 0.010116731842204294 3 0.36946669565017054 4 0.37306782950710349 
		11 0.24734874300052173
		4 3 0.40949111871800481 4 0.38051423146937613 7 0.031830318034959448 
		11 0.17816433177765956
		4 3 0.38641947507858276 4 0.38330662250518799 7 0.035049974918365479 
		11 0.19522392749786377
		4 3 0.41484702251623606 4 0.38110933275683723 7 0.17093156532841272 
		11 0.033112079398514023
		4 3 0.39034104056402263 4 0.38443579983386544 7 0.18858624854247086 
		11 0.036636911059641009
		4 2 0.022415504193536998 3 0.39711604114049737 4 0.36797130656199611 
		7 0.21249714810396952
		4 2 0.01268024742603302 3 0.37871366739273071 4 0.37511253356933594 
		7 0.23349355161190033
		4 2 0.018387121839989251 3 0.37416648376888523 4 0.35509269966623019 
		7 0.25235369472489533
		4 2 0.010299839924370349 3 0.35904478725846567 4 0.36240178042872245 
		7 0.26825359238844149
		4 2 0.013427939315989387 3 0.33577478057062171 4 0.3296559167267975 
		7 0.32114136338659138
		4 2 0.0073548486038682651 3 0.32465094554692703 4 0.342839720259698 
		7 0.32515448558950671
		4 3 0.25944915703813537 4 0.27579155872529254 7 0.41474020944617923 
		8 0.050019074790392908
		4 3 0.25468832349288584 4 0.30646219963752552 7 0.40402838738273228 
		8 0.034821089486856346
		4 3 0.11468681033467359 4 0.18916610024248137 7 0.43552300658466669 
		8 0.26062408283817828
		4 3 0.12472724076563685 4 0.24214541731666461 7 0.43851378233348004 
		8 0.19461355958421855
		4 4 0.12608529627323151 7 0.4757457971572876 8 0.35820552706718445 
		9 0.039963379502296448
		4 3 0.037903410157252293 4 0.18397802457172469 7 0.47350270438013048 
		8 0.30461586089089254
		4 4 0.069626919406451881 7 0.4683909381300887 8 0.38089570119309646 
		9 0.081086441270363019
		4 4 0.13438621013179933 7 0.49860378542612732 8 0.35071336831100247 
		9 0.016296636131070897
		4 4 0.042236973072256594 7 0.47283131412600704 8 0.40677500225724655 
		9 0.078156710544489819
		4 4 0.099794000666012989 7 0.50708782814560782 8 0.37766078220026789 
		9 0.015457388988111324
		4 4 0.029343099057892688 7 0.47739375704661957 8 0.43012131221863581 
		9 0.063141831676851917
		4 4 0.075257496026907997 7 0.51172656488062063 8 0.40117493794900283 
		9 0.011841001143468559
		4 4 0.020431829350026687 7 0.4818646546955172 8 0.44899671684396075 
		9 0.048706799110495309
		4 4 0.051544974241248022 7 0.51827268537591231 8 0.42149995736871015 
		9 0.0086823830141295136
		4 4 0.012848096576613739 7 0.48741893734753944 8 0.46407263304110513 
		9 0.035660333034741698
		4 4 0.02859540717461553 5 0.01495384177559834 7 0.5212023965899415 
		8 0.43524835445984467
		4 4 0.008529793677641671 7 0.49283589125958577 8 0.47356374218376102 
		9 0.025070572879011644
		4 4 0.0028381780126513862 7 0.47209887707398773 8 0.46984054653773799 
		9 0.055222398375622962
		4 4 0.0015716792465772893 7 0.47992676239499926 8 0.47869077068523325 
		9 0.039810787673190212
		4 4 0.0014190890502698787 7 0.48529792317836795 8 0.48409247883036188 
		9 0.029190508941000299
		4 4 0.0028992142366502487 7 0.4872663448444482 8 0.48520637846401127 
		9 0.024628062454890257
		4 4 0.0075379567063987921 7 0.48632027996893568 8 0.48149844309014656 
		9 0.024643320234518998
		4 3 0.023834591687033713 7 0.48355841546587941 8 0.46947431476884649 
		9 0.023132678078240383
		4 3 0.083573663301275358 4 0.04815747306044163 7 0.44753185748181973 
		8 0.42073700615646331
		4 3 0.1639429343040506 4 0.11888303696277019 7 0.37346455733079131 
		8 0.34370947140238783
		4 3 0.18574807047843933 4 0.20138856768608093 7 0.35922789573669434 
		8 0.2536354660987854
		4 3 0.24234378698980491 4 0.21739529397182605 7 0.2762798410099721 
		8 0.26398107802839693
		4 3 0.26030365020489171 4 0.29660487616963499 7 0.26652932564212867 
		8 0.1765621479833446
		4 3 0.26620888313339824 4 0.35866331519688194 7 0.25316243986543358 
		8 0.12196536180428622
		4 3 0.32542916162523144 4 0.36057068823067284 7 0.19006637662451337 
		8 0.12393377351958235
		4 3 0.32492560390327574 4 0.40805676883501385 7 0.18246738748600622 
		8 0.084550239775704139
		4 3 0.31514457337773699 4 0.44727245639670576 7 0.18002593785563017 
		8 0.057557032369927055
		4 3 0.36664378369864981 4 0.43195238387620161 7 0.13766689495990503 
		8 0.063736937465243504
		4 3 0.35391774773597717 4 0.4607919454574585 7 0.13939116895198822 
		8 0.045899137854576111
		4 3 0.33298237248078494 4 0.49504845014004406 7 0.14102387901103092 
		8 0.030945298368139883
		4 3 0.3813076913356781 4 0.46240940690040588 7 0.11665522307157516 
		8 0.039627678692340851
		4 3 0.36070802471872399 4 0.49031814476178825 7 0.12097352630483428 
		8 0.028000304214653521
		4 3 0.32307926241598062 4 0.53170061804708901 7 0.12756543027788031 
		8 0.017654689259050088
		4 3 0.37244221359989299 4 0.4824597510558008 7 0.11493094946296355 
		8 0.030167085881342631
		4 3 0.342107260452648 4 0.51822691287092448 7 0.12053101307753637 
		8 0.019134813598891121
		4 2 0.0045166704383057497 3 0.30725565266557359 4 0.55736630635926232 
		7 0.13086137053685848
		4 3 0.35643548702839167 4 0.50070954674842516 7 0.12109560090180191 
		8 0.02175936532138123
		4 2 0.011902037220752318 3 0.32176700623982685 4 0.53633934908771097 
		7 0.12999160745170982
		4 2 0.016296635645393312 3 0.2920881986134865 4 0.55320057986227289 
		7 0.13841458587884736
		4 2 0.029983979277014346 3 0.32973221558578714 4 0.5056229327921371 
		7 0.13466087234506147
		4 2 0.039673459523794419 3 0.29674220637869475 4 0.52098877208286476 
		7 0.14259556201464613
		4 2 0.049927521311016673 3 0.29803922661379267 4 0.50867473889635972 
		7 0.14335851317883092
		4 2 0.094102388007140422 3 0.29040970749237299 4 0.46845196630540564 
		7 0.14703593819508096
		4 2 0.12019531428813934 3 0.2846570611000061 4 0.44798961281776428 
		7 0.14715801179409027
		4 2 0.14665445903918831 3 0.31644160026969909 4 0.42087433369270466 
		7 0.11602960699840795
		4 2 0.25546655058860779 3 0.24905775487422943 4 0.35779353976249695 
		7 0.13768215477466583
		4 2 0.29021134540123722 3 0.27644770925569967 4 0.32503240816246853 
		7 0.10830853718059455
		4 2 0.31389333862384144 3 0.32925917717042036 4 0.31183337235947334 
		7 0.045014111846264845
		4 2 0.47562371975744189 3 0.21499961294234377 4 0.21744106385944689 
		7 0.091935603440767469
		4 2 0.48204776465129939 3 0.26994734901954476 4 0.21272602598098656 
		7 0.03527886034816928
		4 2 0.402777141374009 3 0.3304188598754832 4 0.23064011679053481 
		11 0.036163881959973006
		4 2 0.65395589509855667 3 0.19957274756131921 4 0.12582590037470406 
		7 0.020645456965420125
		4 2 0.56475167204249643 3 0.26216524253416262 4 0.1510948355996273 
		11 0.021988249823713679
		4 2 0.49227130046284717 3 0.30630960832305543 4 0.1784695224577969 
		11 0.022949568756300442
		4 0 0.02699320904363155 2 0.7102464318420405 3 0.17752346098849336 
		4 0.085236898125834612
		4 0 0.031708247487124093 2 0.64412908786342915 3 0.2144960729107846 
		4 0.10966659173866225
		4 0 0.038956285103504136 2 0.60289920274763109 3 0.23027390584757784 
		4 0.12787060630128691
		4 0 0.074479287965608987 2 0.76079957260192232 3 0.11168078125117754 
		4 0.05304035818129111
		4 0 0.08410772931896833 2 0.72448309434899971 3 0.12451362235884733 
		4 0.06689555397318464
		4 0 0.097093159640427515 2 0.6968947804770198 3 0.1289539962028115 
		4 0.077058063679741259
		4 0 0.14811933150976397 1 0.03703364757473504 2 0.7703974900424293 
		3 0.04444953087307163
		4 0 0.16185244495806428 1 0.040466925936682219 2 0.74871442749723427 
		3 0.048966201608019282
		4 0 0.17325093303902644 1 0.043305103865026409 2 0.73157854795847022 
		3 0.051865415137476868
		4 0 0.23622492021757621 1 0.05905241535711777 2 0.69170671894691904 
		3 0.013015945478387025
		4 0 0.2504463251779897 1 0.062607766597146536 2 0.672800794380921 
		3 0.014145113843942743
		4 0 0.26250095128783685 1 0.065629052519363393 2 0.65764858727184583 
		3 0.014221408920953933
		4 0 0.33759060706416044 1 0.08439765176604011 2 0.57499045481666733 
		3 0.0030212863531320928
		4 0 0.35030136319804817 1 0.087571526102158487 2 0.5592431554955134 
		3 0.0028839552042799919
		4 0 0.35898376163112311 1 0.089738311013110972 2 0.54856182140945975 
		3 0.0027161059463062008
		3 0 0.44589912891387939 1 0.1114824116230011 2 0.44261845946311951
		3 0 0.45413902063564193 1 0.11354238455338489 2 0.43231859481097312
		3 0 0.54834820474231849 1 0.13708705118557962 2 0.31456474407210183
		3 0 0.55558099018278684 1 0.13888761815093809 2 0.30553139166627502
		3 0 0.64243533141718301 1 0.16061646224905438 2 0.19694820633376259
		3 0 0.64821851253509521 1 0.16206607222557068 2 0.18971541523933411
		3 0 0.71967650532240435 1 0.17991912633060106 2 0.10040436834699465
		3 0 0.72379644342801963 1 0.18095674025170669 2 0.095246816320273639
		3 0 0.77186236465387448 1 0.19296559116346862 2 0.035172044182656882
		3 0 0.77419699392016228 1 0.1935454337827181 2 0.032257572297119681
		3 0 0.7952391853178733 1 0.19880979632946832 2 0.0059510183526583806
		3 0 0.79575799191143948 1 0.19894712737222767 2 0.0052948807163329271
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		1 0 0.8;
	setAttr ".wl[720:891].w"
		1 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		3 0 0.79491873372164523 1 0.19873351302892373 2 0.0063477532494311019
		3 0 0.79543755253273274 1 0.19885557343602234 2 0.0057068740312449786
		3 0 0.77433432590839124 1 0.19359121087177117 2 0.032074463219837535
		3 0 0.77631799776200583 1 0.19407949944050146 2 0.029602502797492724
		3 0 0.73362325528825445 1 0.18341344321648115 2 0.082963301495264444
		3 0 0.73781948731974145 1 0.18445105713269816 2 0.077729455547560333
		3 0 0.67624933535232157 1 0.1690699632327253 2 0.15468070141495319
		3 0 0.6830090778617699 1 0.17074845476823367 2 0.14624246736999649
		3 0 0.68732738494873047 1 0.17183184623718262 2 0.14084076881408691
		3 0 0.61487754031650843 1 0.15371938507912711 2 0.23140307460436446
		3 0 0.62093538045883179 1 0.15523003041744232 2 0.22383458912372589
		3 0 0.53322652578831353 1 0.13330281674998329 2 0.33347065746170323
		3 0 0.54378575896897552 1 0.13594262504492141 2 0.32027161598610304
		3 0 0.44711985850989922 1 0.11178759402194921 2 0.44109254746815152
		3 0 0.45935759290574185 1 0.11485465701561165 2 0.42578775007864644
		3 0 0.36903944336593564 1 0.092256046144246706 2 0.5387045104898176
		3 0 0.3766384506964337 1 0.094163427371459316 2 0.52919812193210691
		4 0 0.29208820106174144 1 0.073014420871152799 2 0.63178453770237153 
		3 0.003112840364734258
		4 0 0.2969100514023944 1 0.074219883455967875 2 0.62581826072321811 
		3 0.0030518044184197316
		4 0 0.21532004610415451 1 0.053833829948512754 2 0.71699093236514233 
		3 0.013855191582190425
		4 0 0.22096589166491126 1 0.055237658218969296 2 0.7104753242610482 
		3 0.013321125855071236
		4 0 0.14647135520465482 1 0.036621653498528806 2 0.76350041234680599 
		3 0.053406578950010435
		4 0 0.15014878195056286 1 0.037537195487640715 2 0.75945676787675853 
		3 0.052857254685037859
		4 0 0.085984587028737458 2 0.72973220996758181 3 0.14189363910337061 
		4 0.042389563900310068
		4 0 0.089936673976245052 2 0.73093766246340297 3 0.14026093535222461 
		8 0.03886472820812735
		4 2 0.56827648399207131 3 0.22584878665446892 4 0.1505302539273064 
		8 0.055344475426153387
		4 2 0.58023957452864883 3 0.22238498180558966 4 0.13562218390181788 
		8 0.061753259763943635
		4 2 0.37947660967317676 3 0.28068971843041268 4 0.27370107377842867 
		8 0.066132598117981833
		4 2 0.39383535696934113 3 0.27676814175915398 4 0.24692148908403166 
		8 0.082475012187473204
		4 2 0.23588922619819641 3 0.32433050870895386 4 0.35957884788513184 
		8 0.080201417207717896
		4 2 0.2513771336423074 3 0.32005798578219125 4 0.32443731781514495 
		8 0.10412756276035634
		4 2 0.12567330803220489 3 0.36948194824545122 4 0.40398260650051676 
		8 0.10086213722182708
		4 2 0.13817043396576592 3 0.36258488353215329 4 0.36870374726200478 
		8 0.13054093524007596
		4 3 0.38637369583268688 4 0.41783779548229427 8 0.11963073075092784 
		9 0.076157777934090953
		4 3 0.38132295864797289 4 0.38533607986575541 8 0.14988936818888862 
		9 0.083451593297383039
		4 3 0.3946135581342346 4 0.41725795839342539 8 0.10826276081408917 
		9 0.079865722658250884
		4 3 0.36694896221160889 4 0.37151139974594116 8 0.1432822197675705 
		9 0.11825741827487946
		4 3 0.40923171625686117 4 0.4239108797325063 7 0.073258562784514383 
		8 0.093598841226118182
		4 3 0.36926833070269471 4 0.37163347282732628 8 0.1395742754606476 
		9 0.11952392100933135
		4 3 0.40132753256939446 4 0.41307697931161463 7 0.098832684720536607 
		8 0.086762803398454297
		4 3 0.38501563381392034 4 0.37062638721893437 8 0.14251926435143303 
		9 0.1018387146157122
		4 3 0.37277791459527482 4 0.39346913089557189 7 0.13809414413711643 
		8 0.095658810372036857
		4 3 0.36806286204001742 4 0.34839398447559738 7 0.12347600885054488 
		8 0.16006714463384028
		4 3 0.31232166290283203 4 0.29732203483581543 7 0.19128710031509399 
		8 0.19906920194625854
		4 3 0.39295033205971619 4 0.4401617413783333 7 0.11175707894201695 
		8 0.055130847619933601
		4 3 0.40071717651034106 4 0.44202334512068603 7 0.099794002245999908 
		8 0.057465476122973043
		4 3 0.39137864112854004 4 0.460105299949646 7 0.10853742063045502 
		8 0.039978638291358948
		4 3 0.39865720569086971 4 0.44390020105168382 7 0.090104528442803977 
		8 0.067338064814642551
		4 3 0.38968490828415547 4 0.45677881582120777 7 0.10875104910226448 
		8 0.044785226792372262
		4 3 0.37703517641179529 4 0.47347218503761568 7 0.11631952399491555 
		8 0.033173114555673518
		4 3 0.38306248045316904 4 0.45667201110470301 7 0.1161364163602277 
		8 0.044129092081900342
		4 3 0.37566185277448483 4 0.46611735572008306 7 0.12640573178534009 
		8 0.031815059720091965
		4 3 0.36292057756251833 4 0.4834515985396482 7 0.13231096989255997 
		8 0.021316854005273472
		4 2 0.074998094514040728 3 0.36252384837681279 4 0.43349354813257535 
		7 0.12898450897657113
		4 2 0.071442740304551736 3 0.35413138133678979 4 0.43840695734044782 
		7 0.13601892101821067
		4 2 0.078233003616333008 3 0.32707712054252625 4 0.45641261339187622 
		7 0.13827726244926453
		4 2 0.17140460142049641 3 0.33043411620284702 4 0.37351033369831987 
		7 0.12465094867833665
		4 2 0.18593117317659894 3 0.30423438095697192 4 0.38197910216481834 
		7 0.12785534370161081
		4 2 0.21118485927581787 3 0.26330968737602234 4 0.38500037789344788 
		7 0.14050507545471191
		4 2 0.38367283630127336 3 0.25017166324087725 4 0.27306020463302882 
		7 0.093095295824820512
		4 2 0.40878919680690462 3 0.20738536583003475 4 0.26988632090135634 
		7 0.11393911646170429
		4 2 0.45125504991967191 3 0.19014267481757197 4 0.24480049129724135 
		7 0.11380178396551471
		4 2 0.63656062362015708 3 0.13315022090934381 4 0.14851606002834483 
		7 0.08177309544215422
		4 2 0.6578011708796373 3 0.12419318032840432 4 0.13516441390408318 
		7 0.082841234887875162
		4 2 0.66385900479660176 3 0.14813458809156277 4 0.12167543827239097 
		7 0.066330968839444449
		4 0 0.026871137020686973 2 0.84292363178442831 3 0.074402987125482559 
		4 0.055802244069402172
		4 0 0.024124513682456331 2 0.83044175128231845 3 0.091737238160667312 
		4 0.053696496874557888
		4 0 0.024185549467802048 2 0.78550392389297485 3 0.12857252359390259 
		4 0.061738003045320511
		4 0 0.063279166228331934 2 0.87475394387958627 3 0.044556345375661319 
		4 0.017410544516420507
		4 0 0.062989243900142933 2 0.84922560125576863 3 0.064011597693247296 
		4 0.023773557150841212
		4 0 0.0671091762764226 2 0.80546273301286131 3 0.089967192895099385 
		4 0.037460897815616762
		4 0 0.11845579108647808 1 0.029617762468920672 2 0.82897687730357872 
		3 0.022949569141022575
		4 0 0.12443732539808745 1 0.031113146046808805 2 0.81307697750484742 
		3 0.031372551050256291
		4 0 0.13484397430089134 1 0.033707178877985633 2 0.79232471590992271 
		3 0.039124130911200261
		4 0 0.1919585049741851 1 0.047989626243546274 2 0.75155259368605365 
		3 0.008499275096215007
		4 0 0.20437933599752997 1 0.05110246339394927 2 0.73430991514730226 
		3 0.010208285461218495
		4 0 0.21991301704343938 1 0.054978254260859845 2 0.71352713104012577 
		3 0.011581597655575017
		4 0 0.28616770342385439 1 0.071549555250292343 2 0.64005492418858656 
		3 0.0022278171372667062
		4 0 0.30328831952245711 1 0.075822079880614277 2 0.618387120934204 
		3 0.0025024796627246492
		4 0 0.3213245003790724 1 0.080323495700167571 2 0.5955290848448952 
		3 0.0028229190758647963
		3 0 0.3951933921099694 1 0.098802162724701131 2 0.5060044451653295
		3 0 0.41448080539703369 1 0.10362401604652405 2 0.48189517855644226
		3 0 0.43193712508725279 1 0.1079880959690504 2 0.46007477894369675
		3 0 0.51624321937561035 1 0.12906080484390259 2 0.35469597578048706
		3 0 0.5347524205632147 1 0.13369954923243002 2 0.33154803020435525
		3 0 0.61409933290033536 1 0.15352101852776137 2 0.23237964857190324
		3 0 0.63056381435882491 1 0.15765621237922348 2 0.21177997326195161
		3 0 0.69788662499527265 1 0.17447165624881816 2 0.12764171875590924
		3 0 0.71070420212519014 1 0.17767605053129754 2 0.11161974734351227
		3 0 0.75910582137756333 1 0.18977645534439083 2 0.051117723278045889
		3 0 0.7666742944470476 1 0.19166857361176187 2 0.041657131941190584
		3 0 0.79147020677516566 1 0.19786373699663592 2 0.010666056228198351
		3 0 0.79386587318640078 1 0.1984740976912629 2 0.0076600291223363377
		3 0 0.79911497666529574 1 0.19977111477203605 2 0.0011139085626682562
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2;
	setAttr ".wl[892:1074].w"
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		3 0 0.79395742703149896 1 0.19848935675787471 2 0.0075532162106263677
		3 0 0.79438467979166261 1 0.19859616994791565 2 0.0070191502604217805
		3 0 0.77024490788943933 1 0.19256885636700477 2 0.037186235743555958
		3 0 0.77219806375656874 1 0.19304188654478147 2 0.03476004969864973
		3 0 0.72446784095718864 1 0.18110933084448169 2 0.094422828198329659
		3 0 0.72896925422640879 1 0.18223849885945026 2 0.088792246914140976
		3 0 0.66059357912232852 1 0.1651483947805821 2 0.17425802609708943
		3 0 0.66845197481590479 1 0.16711680840129864 2 0.16443121678279662
		3 0 0.58396275591739288 1 0.14599833327526848 2 0.27003891080733866
		3 0 0.59421682357788086 1 0.14854657649993896 2 0.25723659992218018
		3 0 0.60411993848920054 1 0.15103379931945207 2 0.24484626219134742
		3 0 0.50682841221009456 1 0.12671091774967558 2 0.36646067004022986
		3 0 0.51653315176168535 1 0.12913710263780065 2 0.354329745600514
		3 0 0.42093537983490886 1 0.10522621556442334 2 0.47383840460066784
		3 0 0.42999923229217529 1 0.10749980807304382 2 0.46250095963478088
		3 0 0.34563211379122988 1 0.08641184314515836 2 0.5679560430636118
		3 0 0.35622185999485639 1 0.089066909090681504 2 0.55471123091446206
		4 0 0.26906234339184992 1 0.067261771150652447 2 0.66150910432344667 
		3 0.0021667811340510511
		4 0 0.28239872670287125 1 0.070603496372931923 2 0.64464788758438607 
		3 0.0023498893398108001
		4 0 0.19539177526938789 1 0.048844129120060031 2 0.74636453807185155 
		3 0.0093995575387006113
		4 0 0.20766003023752883 1 0.051911192862191188 2 0.72964064839998855 
		3 0.010788128500291427
		4 0 0.12918287467515888 1 0.032288089274286891 2 0.80019837319777021 
		3 0.038330662852784012
		4 0 0.1392080619274669 1 0.034805830179089718 2 0.78107880673096919 
		3 0.044907301162474218
		4 0 0.071107044021334012 2 0.76092164858145661 3 0.11781490462480219 
		4 0.050156402772407203
		4 0 0.079438471487737763 2 0.74320591603526354 3 0.12990005507916294 
		4 0.047455557397835815
		4 2 0.57714199804834276 3 0.22493323599944548 4 0.15855649054588195 
		8 0.039368275406329797
		4 2 0.57293050414080726 3 0.22630655344004644 4 0.15762568716656999 
		8 0.043137255252576334
		4 2 0.34305333068807925 3 0.29234760128415821 4 0.29042496411725988 
		7 0.074174103910502678
		4 2 0.36398869617287555 3 0.29069962989278275 4 0.29030290137863568 
		7 0.055008772555706006
		4 2 0.18489356890003589 3 0.33258564271288044 4 0.37979705273500242 
		7 0.10272373565208125
		4 2 0.21159685832862768 3 0.33221941691310081 4 0.3779507223077011 
		7 0.078233002450570424
		4 2 0.087602042314425421 3 0.36591133747928839 4 0.43117419206480823 
		7 0.11531242814147791
		4 2 0.10740825453841496 3 0.37407493312601048 4 0.42833599129068856 
		7 0.09018082104488595
		4 3 0.39209582817411681 4 0.44681467940189423 7 0.092317080612226113 
		8 0.068772411811762871
		4 2 0.17050432049865247 3 0.33485922965837783 4 0.3779201890063329 
		7 0.11671626083663689
		4 2 0.33664453029632568 3 0.29254597425460815 4 0.2848401665687561 
		7 0.085969328880310059
		4 2 0.35118639207492475 3 0.28239872841239921 4 0.27231249010330072 
		7 0.094102389409375264
		4 2 0.59220264797874345 3 0.21849393274837162 4 0.15628289768852188 
		8 0.03302052158436309
		4 2 0.59884030742273309 3 0.20097658412487404 4 0.14961470942226629 
		7 0.050568399030126616
		4 2 0.62905317310596565 3 0.16377508579278333 4 0.14836347047849197 
		7 0.058808270622759048
		4 0 0.050858319563542601 2 0.7979400276830797 3 0.096955829813418243 
		4 0.054245822939959512
		4 0 0.039566644420474271 2 0.81799038092770537 3 0.08397039958768486 
		4 0.058472575064135529
		4 0 0.032013427585413409 2 0.83208972525630054 3 0.074860759358334389 
		4 0.06103608779995176
		4 0 0.087922485320316351 1 0.021972991935405729 2 0.85662622855280024 
		3 0.033478294191477714
		4 0 0.0765697731141564 1 0.019134813884022061 2 0.87101548747901714 
		3 0.033279925522804399
		4 0 0.067978941537243695 1 0.016998550081612076 2 0.87934691532838083 
		3 0.035675593052763424
		4 0 0.13556115607018157 1 0.033890289017545393 2 0.81795986182532932 
		3 0.01258869308694382
		4 0 0.12484932259743262 1 0.031219960044081251 2 0.82996871174234454 
		3 0.013962005616141625
		4 0 0.1186083758855697 1 0.02964827927419075 2 0.83485160858619134 
		3 0.016891736254048297
		4 0 0.19177538763765542 1 0.047943846909413855 2 0.75553520926106454 
		3 0.0047455561918662023
		4 0 0.18507668617281467 1 0.046265356845888304 2 0.76316470902814149 
		3 0.0054932479531555169
		4 0 0.18500037723919852 1 0.046250094309799629 2 0.76202029947868921 
		3 0.0067292289723126135
		4 0 0.26372167848766409 1 0.065934234319236715 2 0.66884870302598454 
		3 0.001495384167114696
		4 0 0.26471351893078521 1 0.066178379732696302 2 0.66741434995015314 
		3 0.0016937513863652936
		4 0 0.27249562746670464 1 0.068116277472143133 2 0.65745019928027182 
		3 0.0019378957808804456
		3 0 0.35327687596323432 1 0.088319218990808579 2 0.55840390504595705
		3 0 0.36212710355506322 1 0.090531775888765806 2 0.5473411205561709
		3 0 0.37677577980106575 1 0.094193944950266437 2 0.52903027524866775
		3 0 0.45940336927327041 1 0.11485465701561165 2 0.42574197371111788
		3 0 0.4756542302473119 1 0.11891355756182798 2 0.40543221219086012
		3 0 0.49556725478817143 1 0.12388799899983408 2 0.38054474621199452
		3 0 0.57724879451844713 1 0.14430456923530791 2 0.27844663624624499
		3 0 0.59536125050071631 1 0.14885175671731701 2 0.2557869927819667
		3 0 0.66851300997306429 1 0.16713206719058851 2 0.16435492283634726
		3 0 0.68313114817245091 1 0.17077897234590392 2 0.14608987948164523
		3 0 0.74024567230620719 1 0.18506141807655177 2 0.074692909617241107
		3 0 0.74991989135742188 1 0.18748760223388672 2 0.062592506408691406
		3 0 0.78397802746345047 1 0.19600213626022334 2 0.020019836276326263
		3 0 0.78803692706974648 1 0.19700923176743662 2 0.014953841162816934
		3 0 0.7978789958697925 1 0.19946593427010967 2 0.0026550698600978891
		3 0 0.79856565180282568 1 0.19963378355593003 2 0.0018005646412442254
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		3 0 0.79398794497992176 1 0.19848935685030353 2 0.007522698169774667
		3 0 0.7937895777612255 1 0.1984435797429821 2 0.0077668424957924535
		3 0 0.76824597501113334 1 0.19206530844994948 2 0.039688716538917215
		3 0 0.76888685559235304 1 0.19221789920086527 2 0.038895245206781719
		3 0 0.71731136091615677 1 0.17932402553188725 2 0.10336461355195602
		3 0 0.7205004906803516 1 0.18013275206484652 2 0.099366757254801902
		3 0 0.64608224171645168 1 0.16153200452125085 2 0.19238575376229744
		3 0 0.65304035921454973 1 0.16325627510631494 2 0.18370336567913539
		3 0 0.56168459171996732 1 0.14041351853568795 2 0.29790188974434467
		3 0 0.57282369475329376 1 0.14320592368832344 2 0.28397038155838278
		3 0 0.47060349232998866 1 0.11764705838525996 2 0.41174944928475132
		3 0 0.48575570817473745 1 0.12143129764920996 2 0.39281299417605253
		3 0 0.49941253662109375 1 0.12486457824707031 2 0.37572288513183594
		3 0 0.39879454370720813 1 0.099702450624181344 2 0.5015030056686105
		3 0 0.413092243281238 1 0.10328831960891725 2 0.48361943710984479
		3 0 0.31631952052832363 1 0.079072250737663344 2 0.60460822873401299
		3 0 0.33235674601261694 1 0.083100630594780581 2 0.58454262339260243
		4 0 0.23686580696348433 1 0.059220266438190887 2 0.70069427293314379 
		3 0.003219653665180987
		4 0 0.25329977415483318 1 0.063324943538708295 2 0.6808117666140856 
		3 0.002563515692372894
		4 0 0.16432439990140163 1 0.041077285278152284 2 0.78368811412707517 
		3 0.010910200693370948
		4 0 0.17944610152290408 1 0.044861525380726019 2 0.76604867124194032 
		3 0.0096437018544295837;
	setAttr ".wl[1075:1166].w"
		4 0 0.10109101773798243 1 0.025268939737308142 2 0.83852903316948679 
		3 0.035111009355222614
		4 0 0.11631952269494356 1 0.029083695371015725 2 0.820340278820471 
		3 0.034256503113569703
		4 0 0.061249714572912881 2 0.78126192383938253 3 0.10514991769622981 
		4 0.052338443891474767
		4 0 0.14929427359461506 1 0.037323568398653764 2 0.80158693419532501 
		3 0.011795223811406141
		4 0 0.2200045696226082 1 0.054993513011254026 2 0.72117190293783962 
		3 0.003830014428298203
		4 0 0.20413518957286389 1 0.051041426787566034 2 0.74058137565401838 
		3 0.0042420079855516523
		4 0 0.29880216919473906 1 0.07470817169326753 2 0.62546730463824973 
		3 0.0010223544737436529
		4 0 0.28245976679069362 1 0.07061875639495413 2 0.64571601408002255 
		3 0.001205462734329716
		4 0 0.26990158013064947 1 0.067475395032662366 2 0.66126497185563016 
		3 0.0013580529810580091
		3 0 0.36742199562257516 1 0.091859313603023102 2 0.54071869077440171
		3 0 0.35625237757343614 1 0.089066909090681504 2 0.55468071333588231
		3 0 0.35133897211137499 1 0.08783092833069181 2 0.56083009955793317
		3 0 0.44783703493707705 1 0.11195544403691837 2 0.44020752102600458
		3 0 0.44504463672637939 1 0.1112535297870636 2 0.44370183348655701
		3 0 0.44892042206346361 1 0.1122301055158659 2 0.43884947242067052
		3 0 0.54615092277526855 1 0.13655298948287964 2 0.31729608774185181
		3 0 0.55135423766604419 1 0.13785000350847845 2 0.31079575882547733
		3 0 0.56206607818603516 1 0.14052033424377441 2 0.29741358757019043
		3 0 0.64609750050596892 1 0.16153200452125085 2 0.19237049497278019
		3 0 0.65575646376972707 1 0.16394293063964052 2 0.18030060559063246
		3 0 0.72402532526907304 1 0.18100251661991737 2 0.09497215811100955
		3 0 0.73131914036451495 1 0.18283359978845118 2 0.08584725984703391
		3 0 0.7759365237073762 1 0.1939879456240102 2 0.030075530668613633
		3 0 0.77981231418031327 1 0.19494926384791925 2 0.025238421971767528
		3 0 0.79649042489759303 1 0.19913023561887266 2 0.0043793394835342503
		3 0 0.79717708097990303 1 0.19929808494226359 2 0.0035248340778334187
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		2 0 0.8 1 0.2
		3 0 0.79519340821153239 1 0.19879453735574004 2 0.0060120544327275103
		3 0 0.79450675195731468 1 0.19862668798932867 2 0.0068665600533565898
		3 0 0.77021438744158732 1 0.19255359686039683 2 0.037232015698015868
		3 0 0.76868848847316973 1 0.19217212211829243 2 0.039139389408537902
		3 0 0.71606011799112224 1 0.17901884419513145 2 0.10492103781374629
		3 0 0.71555657260949279 1 0.17889677254701811 2 0.10554665484348916
		3 0 0.63855953927515563 1 0.15963988481878891 2 0.20180057590605543
		3 0 0.64084839820861816 1 0.16021972894668579 2 0.19893187284469604
		3 0 0.54670023918151855 1 0.13667505979537964 2 0.31662470102310181
		3 0 0.55226976502343661 1 0.13806362655853668 2 0.30966660841802668
		3 0 0.45700769935536834 1 0.11425955423325965 2 0.42873274641137205
		3 0 0.38258944801719641 1 0.095643547307147164 2 0.5217670046756564
		3 0 0.64022277831699281 1 0.16006713867087455 2 0.19971008301213261
		3 0 0.71885251998901367 1 0.17972075939178467 2 0.10142672061920166
		3 0 0.77268635075261671 1 0.19317921708257174 2 0.034134432164811608
		3 0 0.79586480491500267 1 0.19896238653155965 2 0.0051728085534377211
		4 4 0.004592965807695519 7 0.4632333799998119 8 0.45860990732430046 
		9 0.073563746868192115
		4 4 0.0067902649784415334 7 0.45412376544164668 8 0.444312185255956 
		9 0.094773784323955793
		4 4 0.0110627907530318 7 0.44527352312394303 8 0.42433813649017316 
		9 0.11932554963285201
		4 4 0.02339208195781952 7 0.4364232849008825 8 0.39914549586610482 
		9 0.14103913727519327
		4 4 0.054474708707532078 7 0.438147553021974 8 0.37575340970891358 
		9 0.13162432856158035
		4 3 0.1129320197770895 4 0.11926451414275552 7 0.45145342090318663 
		8 0.3163500451769683
		4 3 0.26420995789922741 4 0.2209658937228165 7 0.42171359376395934 
		8 0.093110554613996699
		4 2 0.021164262785562851 3 0.35378042061131681 4 0.30342564156330548 
		7 0.32162967503981482
		4 2 0.028366521000862122 3 0.39433890581130981 4 0.33951324224472046 
		7 0.2377813309431076
		4 2 0.034149690953646734 3 0.42140840856122364 4 0.35291066239907348 
		7 0.19153123808605615
		4 2 0.037338827222647079 3 0.44420537849000147 4 0.36694896631258317 
		7 0.1515068279747683
		4 2 0.034851607065095033 3 0.43686580820704179 4 0.36777293819104484 
		11 0.16050964653681832
		4 2 0.027817196936777255 3 0.40288394389388005 4 0.35481804344938661 
		11 0.21448081571995603
		4 2 0.020340277223032891 3 0.36484322563482269 4 0.33684290020090735 
		11 0.27797359694123708
		4 3 0.29794767165987562 4 0.29265278250739596 11 0.36957349960237557 
		12 0.0398260462303529
		4 3 0.15741206940132482 4 0.21132219152632642 11 0.42075226337838567 
		12 0.21051347569396311
		4 3 0.047821775791373491 4 0.1508659444878391 11 0.4687876771209788 
		12 0.33252460259980859
		4 4 0.097230486934000576 11 0.4862897712226576 12 0.37914091489889068 
		13 0.037338826944451134
		4 4 0.052750437272702816 11 0.47971313119575831 12 0.40141909417318344 
		13 0.066117337358355427
		4 4 0.02809185865384551 11 0.48349737400565485 12 0.42964827374147962 
		13 0.058762493599020041
		4 4 0.01396200530406648 11 0.49210345882578788 12 0.45139238364452233 
		13 0.042542152225623332
		4 5 0.0089265278739435634 11 0.50135041964111393 12 0.45981536857164768 
		13 0.029907683913294805
		4 4 0.012619211491243681 11 0.50875104089618062 12 0.45693141775215829 
		13 0.021698329860417441
		4 4 0.039612418501384646 11 0.50206760775431147 12 0.44084839452780877 
		13 0.017471579216495146
		4 4 0.45687037365980165 5 0.31940185785739228 6 0.18504614990170187 
		11 0.038681618581104138;
	setAttr -s 15 ".pm";
	setAttr ".pm[0]" -type "matrix" 0 -0 -1 -0 0.99799027986901856 -0.063367194090933054 -0 0
		 -0.063367194090933054 -0.99799027986901867 -0 0 -95.559524140488392 8.3529922361861715 -3.4314998759166221e-17 1;
	setAttr ".pm[1]" -type "matrix" 0 -0 -1 -0 0.98220797016103401 0.18779644126591369 -0 -0
		 0.18779644126591374 -0.98220797016103401 0 -0 -98.179537472967525 -16.686798167121658 4.3202194641745812e-16 1;
	setAttr ".pm[2]" -type "matrix" 0 -0 -1 -0 0.99804167658749499 -0.062552472328609804 -0 0
		 -0.062552472328609748 -0.99804167658749499 0 0 -112.93116808215187 11.337483986926584 1.2350709678255032e-16 1;
	setAttr ".pm[3]" -type "matrix" 0 -7.8457562571503513e-06 -0.99999999996922206 -0
		 0.98641974755132822 -0.16424396987138712 1.2886181543573101e-06 0 -0.16424396987644216 -0.98641974752096839 7.7392089065275019e-06 0
		 -119.65995581271704 23.693152323860112 -0.00018589069810239194 1;
	setAttr ".pm[4]" -type "matrix" -1.8369095133075878e-13 1.5897534116537124e-11 -1 -0
		 0.98439676970875678 -0.17596306370077874 -2.9782035882479106e-12 0 -0.17596306370077869 -0.984396769708757 -1.5617158413075801e-11 0
		 -138.80815577827528 25.345680206388408 4.2901809001282565e-10 1;
	setAttr ".pm[5]" -type "matrix" -6.6158600073637137e-12 1.4456684603152542e-11 -1 -0
		 0.97116051578906692 0.23842661884175731 -2.9782035882479102e-12 -0 0.23842661884175742 -0.97116051578906704 -1.5617158413075794e-11 -0
		 -148.02413413726134 -37.954183218738514 4.2901649057184837e-10 1;
	setAttr ".pm[6]" -type "matrix" -6.1294451675869628e-12 1.7098227304699728e-06 -0.99999999999853828 -0
		 0.97858030038111177 0.20586547963631138 3.5198747834748905e-07 -0 0.20586547963661239 -0.97858030037968147 -1.6732001030229328e-06 -0
		 -154.31633419745555 -32.819682332318422 -5.6114928351548255e-05 1;
	setAttr ".pm[7]" -type "matrix" 0.98722325285369872 -0.045885930500282487 0.15259334981277803 -0
		 -0.15258975017460899 0.0036018072449419116 0.98828305415312145 0 -0.045897899370362635 -0.99894019258747058 -0.0034459348070639737 -0
		 20.834526686610335 -2.1993972353802893 -144.81073304490477 1;
	setAttr ".pm[8]" -type "matrix" 0.57603356970603825 -0.032592100671480384 0.81677602899787582 -0
		 -0.81709064454000069 -0.051578494511193576 0.57419729841681266 0 0.023413781773248543 -0.99813697150129566 -0.05634164485791858 -0
		 106.43028049579613 5.4729235446178173 -98.116150068235385 1;
	setAttr ".pm[9]" -type "matrix" 0.60649254765415761 -0.029307966917277328 0.79454882336779309 -0
		 -0.79463176670251312 -0.056235375135710391 0.60448154473944782 0 0.026965626030396646 -0.99798728732310105 -0.057395377464279113 -0
		 93.385259004106871 6.0267579735113301 -101.69680888390984 1;
	setAttr ".pm[10]" -type "matrix" 0.57603356970603792 -0.032592100671480384 0.81677602899787549 -0
		 -0.81709064454000024 -0.051578494511193569 0.57419729841681255 0 0.023413781773248536 -0.99813697150129577 -0.056341644857918552 -0
		 87.916189004096807 5.4729235446178093 -98.116150068235257 1;
	setAttr ".pm[11]" -type "matrix" 0.98722325285135626 -0.045885930531461817 0.15259334981855666 -0
		 0.15258975018048893 -0.0036018072452173393 -0.98828305415221207 0 0.04589789940119781 0.99894019258603728 0.0034459348118278778 -0
		 -20.834547706916286 2.1994343628065227 144.81067317362968 1;
	setAttr ".pm[12]" -type "matrix" 0.57603356970190278 -0.032592100702963533 0.81677602899953605 -0
		 0.81709064454343117 0.051578494510997296 -0.57419729841194778 0 -0.023413781755254815 0.99813697150027758 0.056341644883428618 -0
		 -106.42986716562406 -5.4728614336200669 98.115865171166732 1;
	setAttr ".pm[13]" -type "matrix" 0.60649254765026672 -0.029307966948783556 0.79454882336960109 -0
		 0.79463176670612568 0.056235375135533672 -0.60448154473471494 0 -0.026965626011451624 0.99798728732218578 0.057395377489094838 -0
		 -93.385000898837362 -6.0267045524860139 101.69661493443279 1;
	setAttr ".pm[14]" -type "matrix" 0.57603356970190256 -0.03259210070296354 0.81677602899953583 -0
		 0.81709064454343094 0.051578494510997296 -0.57419729841194755 0 -0.023413781755254808 0.99813697150027769 0.056341644883428611 -0
		 -87.916071312962941 -5.4728818388958604 98.116066736292908 1;
	setAttr ".gm" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1;
	setAttr -s 15 ".ma";
	setAttr -s 15 ".dpf[0:14]"  4 4 4 4 4 4 4 4 4 4 4 4 4 4 4;
	setAttr -s 15 ".lw";
	setAttr -s 15 ".lw";
	setAttr ".mi" 5;
	setAttr ".ucm" yes;
	setAttr -s 15 ".ifcl";
	setAttr -s 15 ".ifcl";
createNode dagPose -n "bindPose1";
	rename -uid "2022C4B1-420C-581C-EEF9-D0A18F72736C";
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
connectAttr "Cape_skinCluster.og[0]" "CapeShape.i";
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "CapeShapeOrig.w" "Cape_skinCluster.ip[0].ig";
connectAttr "CapeShapeOrig.o" "Cape_skinCluster.orggeom[0]";
connectAttr "pelvis.wm" "Cape_skinCluster.ma[0]";
connectAttr "spine_01.wm" "Cape_skinCluster.ma[1]";
connectAttr "spine_03.wm" "Cape_skinCluster.ma[2]";
connectAttr "spine_04.wm" "Cape_skinCluster.ma[3]";
connectAttr "spine_05.wm" "Cape_skinCluster.ma[4]";
connectAttr "neck_01.wm" "Cape_skinCluster.ma[5]";
connectAttr "neck_02.wm" "Cape_skinCluster.ma[6]";
connectAttr "clavicle_l.wm" "Cape_skinCluster.ma[7]";
connectAttr "upperarm_l.wm" "Cape_skinCluster.ma[8]";
connectAttr "upperarm_twist_01_l.wm" "Cape_skinCluster.ma[9]";
connectAttr "upperarm_twist_02_l.wm" "Cape_skinCluster.ma[10]";
connectAttr "clavicle_r.wm" "Cape_skinCluster.ma[11]";
connectAttr "upperarm_r.wm" "Cape_skinCluster.ma[12]";
connectAttr "upperarm_twist_01_r.wm" "Cape_skinCluster.ma[13]";
connectAttr "upperarm_twist_02_r.wm" "Cape_skinCluster.ma[14]";
connectAttr "pelvis.liw" "Cape_skinCluster.lw[0]";
connectAttr "spine_01.liw" "Cape_skinCluster.lw[1]";
connectAttr "spine_03.liw" "Cape_skinCluster.lw[2]";
connectAttr "spine_04.liw" "Cape_skinCluster.lw[3]";
connectAttr "spine_05.liw" "Cape_skinCluster.lw[4]";
connectAttr "neck_01.liw" "Cape_skinCluster.lw[5]";
connectAttr "neck_02.liw" "Cape_skinCluster.lw[6]";
connectAttr "clavicle_l.liw" "Cape_skinCluster.lw[7]";
connectAttr "upperarm_l.liw" "Cape_skinCluster.lw[8]";
connectAttr "upperarm_twist_01_l.liw" "Cape_skinCluster.lw[9]";
connectAttr "upperarm_twist_02_l.liw" "Cape_skinCluster.lw[10]";
connectAttr "clavicle_r.liw" "Cape_skinCluster.lw[11]";
connectAttr "upperarm_r.liw" "Cape_skinCluster.lw[12]";
connectAttr "upperarm_twist_01_r.liw" "Cape_skinCluster.lw[13]";
connectAttr "upperarm_twist_02_r.liw" "Cape_skinCluster.lw[14]";
connectAttr "pelvis.obcc" "Cape_skinCluster.ifcl[0]";
connectAttr "spine_01.obcc" "Cape_skinCluster.ifcl[1]";
connectAttr "spine_03.obcc" "Cape_skinCluster.ifcl[2]";
connectAttr "spine_04.obcc" "Cape_skinCluster.ifcl[3]";
connectAttr "spine_05.obcc" "Cape_skinCluster.ifcl[4]";
connectAttr "neck_01.obcc" "Cape_skinCluster.ifcl[5]";
connectAttr "neck_02.obcc" "Cape_skinCluster.ifcl[6]";
connectAttr "clavicle_l.obcc" "Cape_skinCluster.ifcl[7]";
connectAttr "upperarm_l.obcc" "Cape_skinCluster.ifcl[8]";
connectAttr "upperarm_twist_01_l.obcc" "Cape_skinCluster.ifcl[9]";
connectAttr "upperarm_twist_02_l.obcc" "Cape_skinCluster.ifcl[10]";
connectAttr "clavicle_r.obcc" "Cape_skinCluster.ifcl[11]";
connectAttr "upperarm_r.obcc" "Cape_skinCluster.ifcl[12]";
connectAttr "upperarm_twist_01_r.obcc" "Cape_skinCluster.ifcl[13]";
connectAttr "upperarm_twist_02_r.obcc" "Cape_skinCluster.ifcl[14]";
connectAttr "bindPose1.msg" "Cape_skinCluster.bp";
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
connectAttr "CapeShape.iog" ":initialShadingGroup.dsm" -na;
// End of MainHero_Cape.ma
