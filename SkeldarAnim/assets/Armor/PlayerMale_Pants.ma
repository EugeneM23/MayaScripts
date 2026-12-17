//Maya ASCII 2027 scene
//Name: PlayerMale_Pants.ma
//Last modified: Thu, Dec 17, 2026 05:06:59 PM
//Codeset: 1252
requires maya "2027";
currentUnit -l centimeter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2027";
fileInfo "version" "2027";
fileInfo "cutIdentifier" "202607171511-52c21617ee";
fileInfo "osv" "Windows 11 Pro v2009 (Build: 26300)";
fileInfo "UUID" "80C7275B-40A1-72FA-9100-75A5B57CCAE8";
createNode transform -s -n "persp";
	rename -uid "4F28A580-4CC8-A02D-F774-1491B6CD421F";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 28 21 28 ;
	setAttr ".r" -type "double3" -27.938352729602379 44.999999999999972 -5.172681101354183e-14 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "8CE87B2C-42ED-C6E0-712C-32BF799B5D04";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 44.82186966202994;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "B4ACBDC7-40E7-A4AF-838D-FEA836D4BBEB";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "19481169-4C53-8883-EE30-9E96C4F92FCD";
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
	rename -uid "9EC2A93D-4D8E-D098-AD09-95B6E5913073";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "30953EF8-4805-DE15-8580-20845BD53B1A";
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
	rename -uid "EBA69ACA-406F-C066-9E4F-9DB0CFE10B42";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "509BED3C-4F80-A7C6-03BF-71A62757FEE2";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1;
	setAttr ".ow" 30;
	setAttr ".imn" -type "string" "side";
	setAttr ".den" -type "string" "side_depth";
	setAttr ".man" -type "string" "side_mask";
	setAttr ".hc" -type "string" "viewSet -s %camera";
	setAttr ".o" yes;
createNode joint -n "Root";
	rename -uid "854C3415-4FE3-250B-74E5-E28B696A8F7E";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".r" -type "double3" 3.508354649267438e-15 0 0 ;
	setAttr ".jo" -type "double3" -3.508354649267438e-15 0 0 ;
	setAttr ".ssc" no;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1;
	setAttr -k on ".liw";
createNode joint -n "Hip" -p "Root";
	rename -uid "4347B328-4847-A874-EB7A-8EA71E0FFB4C";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 0 99.765443801879883 -8.3266726846886741e-15 ;
	setAttr ".r" -type "double3" 2.8249000307521015e-30 -1.6949400184512609e-29 -3.1805546814635168e-15 ;
	setAttr ".jo" -type "double3" 90.000000000000014 -15.862197751214637 89.999999999999758 ;
	setAttr ".pa" -type "double3" 2.8249000307521015e-30 -1.6949400184512609e-29 -3.1805546814635168e-15 ;
	setAttr ".bps" -type "matrix" 4.1078251911130792e-15 0.9619218513014629 0.27332462748308345 0
		 -9.9920072216264108e-16 -0.27332462748308362 0.9619218513014629 0 1 -4.2188474935755956e-15 -2.2204460492503131e-16 0
		 0 99.765443801879883 -8.3266726846886741e-15 1;
	setAttr -k on ".liw";
createNode joint -n "Spine1" -p "Hip";
	rename -uid "B0373ADB-49BE-B069-349E-6AA383D72612";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 10.365446805953979 8.8817841970012523e-15 1.8182337777355886e-15 ;
	setAttr ".r" -type "double3" 3.5084688639636273e-16 -2.5183759664127931e-15 0 ;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999989 1 ;
	setAttr ".jo" -type "double3" 0 0 -15.862197751214561 ;
	setAttr -av ".is" -type "double3" 1 1 1 ;
	setAttr -av ".is";
	setAttr ".pa" -type "double3" -10.459012485196006 1.0560357589036341e-16 13.35133904263359 ;
	setAttr ".bps" -type "matrix" 4.2245129778242103e-15 1 1.27675647831893e-15 0 1.616167816421566e-16 -1.4432899320127035e-15 0.99999999999999989 0
		 1 -4.2188474935755956e-15 -2.2204460492503131e-16 0 4.4397677284375945e-14 109.73619358302997 2.8331318869330886 1;
	setAttr -k on ".liw";
createNode joint -n "Spine2" -p "Spine1";
	rename -uid "3D107F86-4DF6-1DF4-D4F8-7EB89D0EB01A";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 9.2777669429779053 -7.7715611723760958e-15 8.7782729327287346e-16 ;
	setAttr ".r" -type "double3" -1.2722218725854067e-14 2.4172215579122726e-13 -3.1805546814635562e-15 ;
	setAttr ".s" -type "double3" 1.0000000000000004 1.0000000000000004 1 ;
	setAttr -av ".is" -type "double3" 0.99999999999999978 0.99999999999999978 1 ;
	setAttr -av ".is";
	setAttr ".pa" -type "double3" -10.459012485196006 1.9196763509519207e-16 13.35133904263359 ;
	setAttr ".bps" -type "matrix" 4.2245129778242135e-15 1.0000000000000007 1.2767564783189308e-15 0
		 1.616167816421567e-16 -1.4432899320127045e-15 1.0000000000000004 0 1 -4.2188474935755956e-15 -2.2204460492503131e-16 0
		 8.4469551433487427e-14 119.01396052600788 2.8331318869330926 1;
	setAttr -k on ".liw";
createNode joint -n "Spine3" -p "Spine2";
	rename -uid "978AC508-4777-46E6-B41C-34A3B1B791BB";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 9.3485885858535767 5.5511151231257827e-16 1.2621774483536189e-28 ;
	setAttr ".r" -type "double3" 3.2284222840893497e-17 -7.7063779501399847e-16 0 ;
	setAttr ".jo" -type "double3" 0 0 -4.7977629769358767 ;
	setAttr ".pa" -type "double3" -10.459012485196006 8.4260058351195493e-15 13.35133904263359 ;
	setAttr ".bps" -type "matrix" 4.1961933589929152e-15 0.99649612555898992 -0.083638936781395321 0
		 5.1438427061615096e-16 0.083638936781395168 0.9964961255589897 0 1 -4.2188474935755956e-15 -2.2204460492503131e-16 0
		 1.2396278523876531e-13 128.36254911186145 2.833131886933105 1;
	setAttr -k on ".liw";
createNode joint -n "Spine4" -p "Spine3";
	rename -uid "E1A2724D-46E2-2CFA-84B6-0895010797E1";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 9.6193128824234009 -2.2204460492503131e-15 7.0144432871019016e-16 ;
	setAttr ".r" -type "double3" 1.9379796060388231e-17 -5.9728555730863506e-16 0 ;
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999978 1 ;
	setAttr ".jo" -type "double3" 0 0 -3.7167853641508821 ;
	setAttr -av ".is" -type "double3" 1 1 1 ;
	setAttr -av ".is";
	setAttr ".pa" -type "double3" -10.459012485196006 1.7148459129174054e-16 13.35133904263359 ;
	setAttr ".bps" -type "matrix" 4.1540225971883876e-15 0.98897830023828648 -0.14806053376166733 0
		 7.8531913637819115e-16 0.14806053376166722 0.98897830023828626 0 1 -4.2188474935755956e-15 -2.2204460492503131e-16 0
		 1.6502872640277556e-13 137.94815712973605 2.0285827848796303 1;
	setAttr -k on ".liw";
createNode joint -n "Neck" -p "Spine4";
	rename -uid "25E3D285-43EF-333B-5EE6-829FABD04DF7";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 21.509733200073242 2.6645352591003757e-14 -8.6191494556064397e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999989 1 ;
	setAttr ".jo" -type "double3" 0 0 8.5145483410866962 ;
	setAttr -av ".is" -type "double3" 0.99999999999999978 0.99999999999999978 1 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 4.2245129778242111e-15 1.0000000000000002 2.2204460492503131e-16 0
		 1.6161678164216123e-16 -3.6082248300317588e-16 0.99999999999999989 0 1 -4.2188474935755956e-15 -2.2204460492503131e-16 0
		 2.4576149471976669e-13 159.22081650852351 -1.1561597937942447 1;
	setAttr -k on ".liw";
createNode joint -n "Head" -p "Neck";
	rename -uid "0D753AE1-413E-9B73-49E4-4BA19C1D7B29";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 9.3797796964645386 -1.3877787807814457e-15 2.0083536645564911e-16 ;
	setAttr ".ro" 5;
	setAttr ".jo" -type "double3" 0 0 85.229983168946731 ;
	setAttr ".bps" -type "matrix" 5.1235215507006045e-16 0.083156362184657606 0.99653651183898639 0
		 -4.1964419635101151e-15 -0.99653651183898673 0.083156362184657717 0 1 -4.2188474935755956e-15 -2.2204460492503131e-16 0
		 2.855873311430688e-13 168.60059620498805 -1.1561597937942441 1;
	setAttr -k on ".liw";
createNode joint -n "Jaw" -p "Head";
	rename -uid "452B8A0D-4D8D-F2B6-42F3-DD8C912A8506";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 6.5691620111465454 0 -2.8193001958436755e-15 ;
	setAttr ".ro" 5;
	setAttr -av ".is" -type "double3" 1 1 1 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 5.1235215507006045e-16 0.083156362184657606 0.99653651183898639 0
		 -4.1964419635101151e-15 -0.99653651183898673 0.083156362184657717 0 1 -4.2188474935755956e-15 -2.2204460492503131e-16 0
		 2.8613375526064045e-13 169.14686382043664 5.3902500024989148 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Eye" -p "Head";
	rename -uid "C39C251A-43A1-451D-3EF8-5A852C16208B";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 8.008074164390564 -7.1245956420898438 -3.3178648352622986 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 1.0000000000000002 1 0.99999999999999978 ;
	setAttr ".bps" -type "matrix" 5.1235215507006055e-16 0.08315636218465762 0.99653651183898662 0
		 -4.1964419635101151e-15 -0.99653651183898673 0.083156362184657717 0 0.99999999999999978 -4.2188474935755949e-15 -2.2204460492503126e-16 0
		 -3.3178648352619788 176.3664382100352 6.2317230449025782 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Eye" -p "Head";
	rename -uid "8BBA9178-4CE8-AA6F-08F4-05A96CC4A723";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 8.0080676078796387 -7.1245551109313965 3.3178600668907166 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 1.0000000000000002 1.0000000000000002 1 ;
	setAttr ".jo" -type "double3" 7.016709298534876e-15 -1.2443917373832185e-13 180 ;
	setAttr ".bps" -type "matrix" -5.1235215507006104e-16 -0.083156362184657745 -0.99653651183898662 0
		 4.1964419635101159e-15 0.99653651183898695 -0.083156362184657856 0 1 -4.2188474935755956e-15 -2.2204460492503131e-16 0
		 3.3178600668910363 176.36639727404031 6.2317198815237402 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Shoulder" -p "Spine4";
	rename -uid "DB455E92-4938-3F89-A2FA-AE82E222A8CC";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 13.995876312255859 -0.84104381501674652 -9.111562967300415 ;
	setAttr ".ro" 2;
	setAttr ".s" -type "double3" 0.999999999999999 0.99999999999999967 1 ;
	setAttr ".jo" -type "double3" 3.8166656177562199e-13 110.56010376362596 8.5145483410870852 ;
	setAttr -av ".is" -type "double3" 0.99999999999999978 0.99999999999999978 1 ;
	setAttr -av ".is";
	setAttr ".pa" -type "double3" -3.2051114607586943e-13 6.3611093629268955e-15 2.4887143023784827e-14 ;
	setAttr ".bps" -type "matrix" -0.93630430340633897 -0.35118976554388409 -2.2623449106515063e-15 0
		 1.6161678164213254e-16 -7.1331829332166308e-15 0.99999999999999967 0 -0.35118976554388431 0.93630430340634019 6.6282956380323309e-15 0
		 -9.111562967300193 151.66524969920786 -0.87542821497643208 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Arm" -p "Right_Shoulder";
	rename -uid "3E01AD64-44A1-BBFA-1811-15B1E38159EE";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 9.5387363433837891 6.8001160258290838e-15 -4.2632564145606011e-13 ;
	setAttr ".r" -type "double3" 6.695491944547296 -0.17120175681422445 0.0035043718944095725 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 1 0.99999999999999933 0.99999999999999944 ;
	setAttr ".jo" -type "double3" 1.5423155984619994 21.394028932165156 4.2214397559666059 ;
	setAttr ".pa" -type "double3" 7.0162376037035967 0.08333356203740136 -1.2179918768009927 ;
	setAttr ".bps" -type "matrix" -0.7433172214437751 -0.66544811593613784 0.068251837353661346 0
		 -0.02739938307466654 0.13223133413993596 0.99084012236016117 0 -0.66837772412927787 0.73463846841056235 -0.11652269572554998 0
		 -18.042722854668732 148.31534311918958 -0.87542821497644685 1;
	setAttr -k on ".liw";
createNode joint -n "Right_ForeArm" -p "Right_Arm";
	rename -uid "690636BE-4336-D8A4-7118-3A8CBFFED0F3";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 24.421575069427508 0 1.7763568394002505e-14 ;
	setAttr ".r" -type "double3" -2.3472807179913411 1.8335064707377644 0.15546047352643921 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999967 0.99999999999999978 1 ;
	setAttr ".jo" -type "double3" -0.41931151513845683 -1.3924417682059504 12.830589844483958 ;
	setAttr ".pa" -type "double3" -2.025582216694461 2.0879732373890683 74.590150950369164 ;
	setAttr ".bps" -type "matrix" -0.72545015303253058 -0.62485018194639153 0.28859023820399565 0
		 0.17155437193987014 0.24190369275809578 0.95501397942559629 0 -0.66655170312091649 0.74232395458556921 -0.068293290410168128 0
		 -36.195700178556166 132.06405200104609 0.79138915458234826 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Hand" -p "Right_ForeArm";
	rename -uid "A3387D80-4BF1-1946-96D2-029C8DA1F3EB";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 23.316671848297112 -8.8817841970012523e-15 1.7763568394002505e-14 ;
	setAttr ".r" -type "double3" -3.7089833274738639 1.6910856343987049 -0.82485365072062977 ;
	setAttr ".ro" 1;
	setAttr ".s" -type "double3" 1.0000000000000004 0.99999999999999944 1 ;
	setAttr ".jo" -type "double3" 8.9592232868911168 9.1840009337673507 27.892166275727234 ;
	setAttr ".pa" -type "double3" -3.708983327473891 1.6910856343986789 -0.82485365072058869 ;
	setAttr ".bps" -type "matrix" -0.42986037576204689 -0.5778825986236773 0.69373752929884014 0
		 0.41404987425569506 0.55662775818899035 0.7202279086805381 0 -0.80236074117478795 0.59683937623237049 -1.7319479184152442e-14 0
		 -53.110783339112615 117.49462535425334 7.5203530374068022 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Middle1" -p "Right_Hand";
	rename -uid "3C4D7DA9-443F-C46E-D5E0-54A7B6F84ACD";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 12.008503675460819 -6.4407342672347934 4.2931666970253168 ;
	setAttr ".r" -type "double3" -8.3489560388417256e-15 -1.7493050748049347e-14 1.7393658414253609e-14 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999967 0.99999999999999989 ;
	setAttr ".jo" -type "double3" -1.2597778971058546 -6.381878160596222 -32.735821689918183 ;
	setAttr ".bps" -type "matrix" -0.67104899388183514 -0.715885668942291 0.19287549562664805 0
		 0.13190566860394781 0.14071905131633966 0.98122323820156998 0 -0.72958491102840251 0.68389023797659076 -1.874148774275222e-14 0
		 -64.384216867861184 109.53235950194833 11.212306136139365 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Middle2" -p "Right_Middle1";
	rename -uid "65CD5231-49E9-EE17-A1F6-7C84E3BC6286";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 4.7029232978820712 -6.6613381477509392e-15 -3.5527136788005009e-14 ;
	setAttr ".r" -type "double3" 7.7526020360673188e-15 9.5416640443905535e-15 1.8729242899633795e-14 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999967 0.99999999999999956 0.99999999999999989 ;
	setAttr ".jo" -type "double3" 0.70201473083455068 3.4853750000046362 0.27474716025974738 ;
	setAttr ".bps" -type "matrix" -0.62481452968480944 -0.75545604192955085 0.19721301226563834 0
		 0.1256900243656538 0.15197035889227933 0.98036066209998107 0 -0.77058991770572216 0.63733129432838032 -5.587439457941712e-15 0
		 -67.54010881520837 106.16560411085972 12.119384798112472 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Middle3" -p "Right_Middle2";
	rename -uid "8E7B5EA3-49FB-B5AF-A55E-9F9A93A27BDE";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 3.1936374306678861 4.4408920985006262e-15 3.5527136788005009e-14 ;
	setAttr ".r" -type "double3" -1.6527413288305057e-15 -6.2724676940698996e-16 1.7493050748049341e-14 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999956 0.99999999999999978 1 ;
	setAttr ".pa" -type "double3" -4.8332959696693708e-15 -2.6071684019166918e-14 4.770832022195272e-15 ;
	setAttr ".bps" -type "matrix" -0.62481452968480944 -0.75545604192955085 0.19721301226563834 0
		 0.12569002436565382 0.15197035889227936 0.98036066209998129 0 -0.77058991770572238 0.63733129432838043 -5.5874394579417136e-15 0
		 -69.535539884434954 103.75295141812931 12.749211655898785 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Thumb1" -p "Right_Hand";
	rename -uid "67ADECB3-41DB-E337-85F0-A781C20BB253";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 9.0063190460205078 0 -3.5527136788005009e-14 ;
	setAttr ".r" -type "double3" -9.541664044390555e-15 -1.5902773407317587e-14 -6.7586786981099775e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 1 0.99999999999999978 0.99999999999999978 ;
	setAttr ".jo" -type "double3" 9.8539899374147417 14.489147164570461 -9.1561430910875323 ;
	setAttr ".bps" -type "matrix" -0.27392822993485205 -0.78745788493303437 0.55215342460366157 0
		 0.1814114141578754 0.5215010096968089 0.83374252362371992 0 -0.94448569266982452 0.32855254730712607 -1.3828956723732194e-14 0
		 -56.982243028467842 112.29003029990507 13.768374560470157 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Thumb2" -p "Right_Thumb1";
	rename -uid "221D4563-4A02-A422-1E3E-25ADFE271BF2";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 4.1621896624565125 8.8817841970012523e-15 -1.7763568394002505e-14 ;
	setAttr ".r" -type "double3" -3.0215269473903427e-14 -2.7829853462805765e-14 -1.4747337526942181e-14 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999989 0.99999999999999989 ;
	setAttr ".jo" -type "double3" -1.01355541225684 -1.9483930458333067 -6.0244215907389096 ;
	setAttr ".bps" -type "matrix" -0.3233983168733327 -0.82618675598704738 0.46133390605405844 0
		 0.16815840500123946 0.4295948366804867 0.88722659288645411 0 -0.93120152462876393 0.36450476063978282 -1.3693899052030857e-14 0
		 -58.122384275357675 109.01248123161692 16.066541836445488 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Thumb3" -p "Right_Thumb2";
	rename -uid "BEC6AB36-4A30-7770-7A87-B7A8631F615F";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 3.3067071437835605 -1.7763568394002505e-14 1.7763568394002505e-14 ;
	setAttr ".r" -type "double3" -8.8407156534963473e-15 -1.4053508571944897e-14 -1.9083328088781107e-14 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 1.0000000000000004 0.99999999999999989 1 ;
	setAttr ".pa" -type "double3" 9.1829820097769539e-15 1.4435475602937128e-14 -2.3136208965283084e-30 ;
	setAttr ".bps" -type "matrix" -0.32339831687333292 -0.82618675598704794 0.46133390605405877 0
		 0.16815840500123946 0.4295948366804867 0.88722659288645411 0 -0.93120152462876415 0.36450476063978288 -1.3693899052030861e-14 0
		 -59.191767800050322 106.28052358349518 17.592037959264001 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Ring1" -p "Right_Hand";
	rename -uid "2A3F0C09-4F75-3EB5-D5C5-A09DA49CFEBE";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 9.9627298116683995 -8.5646259784698486 4.2931666970252991 ;
	setAttr ".r" -type "double3" 7.8395703281385908e-15 -1.1131941385122306e-14 2.8202574714539786e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 1 0.99999999999999989 1.0000000000000002 ;
	setAttr ".jo" -type "double3" -0.071981755165121022 -8.1594852040425572 -43.419545459111795 ;
	setAttr ".bps" -type "matrix" -0.70465259724215268 -0.70949837785503655 0.0087617932502719719 0
		 0.0061742573706830527 0.0062167167283929091 0.99996161475280632 0 -0.70952561317108875 0.70467964654457782 -2.1682174386848621e-14 0
		 -64.38421684201677 109.53235953669214 8.2633899449211157 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Ring2" -p "Right_Ring1";
	rename -uid "8F269F5D-468F-F85C-07D4-C8B556ADFE52";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 5.3308868408203036 1.8873791418627661e-14 -3.5527136788005009e-14 ;
	setAttr ".r" -type "double3" -1.7287878133223551e-14 -2.5313985013601237e-14 2.2672652334444436e-14 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999956 1.0000000000000002 ;
	setAttr ".jo" -type "double3" 4.9305707106940387e-05 -0.047969577146761172 -0.11778330897602181 ;
	setAttr ".bps" -type "matrix" -0.70525758779736236 -0.70891943298051929 0.0067061461976852905 0
		 0.0047250763162947828 0.0047587910814396155 0.99997751352780351 0 -0.70893540503211649 0.70527341609479544 -6.4750959903356166e-06 0
		 -68.140640100004788 105.75010397060134 8.3100980732609973 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Ring3" -p "Right_Ring2";
	rename -uid "6D296479-4340-F818-7648-BCADD1BF8209";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 2.6310154795646712 -4.7739590058881731e-14 0 ;
	setAttr ".r" -type "double3" -1.3423788831981578e-16 -2.4552224580819933e-14 2.2810540606121154e-14 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 1 0.99999999999999944 1.0000000000000002 ;
	setAttr ".bps" -type "matrix" -0.70525758779736247 -0.7089194329805194 0.0067061461976852922 0
		 0.004725076316294782 0.0047587910814396147 0.9999775135278034 0 -0.70893540503211649 0.70527341609479544 -6.4750959903356166e-06 0
		 -69.996183730580086 103.88492596866539 8.327742047715283 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Pinky1" -p "Right_Hand";
	rename -uid "D1548D31-47D8-7C59-43BC-F2913E22F9A5";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 8.1208348274231099 -10.422719717025757 4.3086183071136475 ;
	setAttr ".r" -type "double3" 1.6523975493540945e-15 -2.6537753123461219e-14 4.9142908789824793e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 1 0.99999999999999967 1.0000000000000002 ;
	setAttr ".jo" -type "double3" -0.087473350590879767 0.62999409614431623 -51.831721179700196 ;
	setAttr ".bps" -type "matrix" -0.58230996609166186 -0.80125059558455425 -0.13752303976325356 0
		 -0.080849219973971626 -0.11124742736497635 0.99049856816366733 0 -0.80893665204385967 0.58789581813453307 -7.4565090849414258e-15 0
		 -64.37420041610207 109.57171417370927 5.6473473018703375 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Pinky2" -p "Right_Pinky1";
	rename -uid "D361225D-4955-525C-77C8-5BA17C321603";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 3.16250979900361 1.1102230246251565e-15 0 ;
	setAttr ".r" -type "double3" 1.8288189418415233e-14 -1.9083328088781091e-14 2.6463208873114423e-14 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999967 0.99999999999999967 0.99999999999999989 ;
	setAttr ".jo" -type "double3" 1.3345258683520917 -6.6660516113494941 -3.4431804162916499 ;
	setAttr ".bps" -type "matrix" -0.66640958678826845 -0.71951674942342858 -0.19543262249643045 0
		 -0.13279891739615182 -0.14338185894401789 0.98071713050408604 0 -0.73366389455601466 0.67951253838682102 -1.2806020178880819e-14 0
		 -66.21576138992441 107.03775131371563 5.212429341030286 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Pinky3" -p "Right_Pinky2";
	rename -uid "E2B764B5-429F-DE39-8377-2C84C5F63F6E";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 1.9695955514907659 -3.8857805861880479e-15 0 ;
	setAttr ".r" -type "double3" 5.4801848125661872e-15 -2.8829291358322008e-14 2.8624992133171654e-14 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999967 0.99999999999999956 1 ;
	setAttr ".pa" -type "double3" -7.6662993164501483e-17 3.9575359489275152e-15 3.1805546814635176e-15 ;
	setAttr ".bps" -type "matrix" -0.66640958678826845 -0.71951674942342858 -0.19543262249643045 0
		 -0.13279891739615182 -0.14338185894401789 0.98071713050408604 0 -0.73366389455601477 0.67951253838682113 -1.2806020178880822e-14 0
		 -67.528318747533376 105.62059432482815 4.8275061171451386 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Finger1" -p "Right_Hand";
	rename -uid "5CEF3508-47F5-1DDE-CE82-84881576FCBB";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 13.401539325714111 -3.6557117104530334 3.4102791547775446 ;
	setAttr ".r" -type "double3" -5.7647553601526243e-15 -1.1927080055488187e-14 3.1308585145656481e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999967 0.99999999999999956 1.0000000000000002 ;
	setAttr ".jo" -type "double3" -1.6739327525117822 -5.2326342510202979 -26.159225104275048 ;
	setAttr ".bps" -type "matrix" -0.63917830612495807 -0.70647447166802302 0.3038830595156905 0
		 0.20387693405248267 0.22534220559401741 0.95270933979854699 0 -0.74154250636129349 0.67090588852640987 -2.2097167755310554e-14 0
		 -63.121495153722321 109.75062725269325 14.184558218070354 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Finger2" -p "Right_Finger1";
	rename -uid "6AF48E16-46CE-35E5-83D8-6A9171FEB0B0";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 3.9365431666374207 1.3322676295501878e-14 -1.7763568394002505e-14 ;
	setAttr ".r" -type "double3" 3.8763010180336602e-15 -1.9878466759146968e-15 6.5164098844828683e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 1.0000000000000002 0.99999999999999956 1.0000000000000002 ;
	setAttr ".jo" -type "double3" 0.53620045753726175 1.7739068790155521 -0.86943985020631309 ;
	setAttr ".bps" -type "matrix" -0.61893570920874208 -0.7302405823867204 0.28925296835430392 0
		 0.18702375268175225 0.22065673711584405 0.95725269406684044 0 -0.76285038100475944 0.64657505071019694 -9.2694737282225887e-15 0
		 -65.637648146961396 106.9695599988447 15.380806999463731 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Finger3" -p "Right_Finger2";
	rename -uid "11B13368-4A90-6493-4CCA-E2A01ACD8991";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 3.2554435729980513 0 7.1054273576010019e-14 ;
	setAttr ".r" -type "double3" -7.7223475602545642e-16 -1.0915140183981344e-15 9.5416640443905487e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 1 0.99999999999999956 1.0000000000000007 ;
	setAttr ".pa" -type "double3" 3.0445946443978609e-15 -9.1998452871956277e-16 3.1805546814635168e-15 ;
	setAttr ".bps" -type "matrix" -0.61893570920874197 -0.73024058238672029 0.28925296835430386 0
		 0.18702375268175225 0.22065673711584405 0.95725269406684044 0 -0.76285038100475977 0.64657505071019727 -9.2694737282225935e-15 0
		 -67.652558423604034 104.59230298817154 16.322453716263357 1;
	setAttr -k on ".liw";
createNode joint -n "weapon_r" -p "Right_Hand";
	rename -uid "DD6BF12B-4525-7776-C699-8480EAD34C2C";
	setAttr ".t" -type "double3" 9.994679862900707 -3.8527546003890834 -0.15662266085001875 ;
	setAttr ".s" -type "double3" 1.0000000232459019 1.0000000650859069 0.99999968520379734 ;
	setAttr ".jo" -type "double3" 104.93917901448681 13.821617352041658 154.20112050490027 ;
	setAttr ".bps" -type "matrix" 0.7424748289812988 0.59787074888622138 -0.30212868524392855 0
		 -0.57399374803692771 0.8003375358051098 0.17317949118686896 0 0.34534374031401133 0.044838545254912932 0.93740416912506086 0
		 -58.876664864185237 109.48084505539607 11.67917616313086 1;
createNode joint -n "Left_Shoulder" -p "Spine4";
	rename -uid "E86F4386-4635-F2CD-BE4D-04A8CE5F3D72";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 13.996021747589111 -0.8410218358039856 9.1115599870681763 ;
	setAttr ".ro" 2;
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999956 1 ;
	setAttr ".jo" -type "double3" -179.99999999999991 69.439896236374523 8.5145483410870106 ;
	setAttr -av ".is" -type "double3" 0.99999999999999978 0.99999999999999978 1 ;
	setAttr -av ".is";
	setAttr ".pa" -type "double3" -2.9429541201420739 -8.2765929868528634 -30.082222198257025 ;
	setAttr ".bps" -type "matrix" -0.93630430340633963 0.35118976554388492 2.1993638695608423e-15 0
		 -6.7509493053127838e-16 4.5241588253475153e-15 -0.99999999999999956 0 -0.35118976554388465 -0.93630430340634019 -3.8355563690597711e-15 0
		 9.1115599870683983 151.66539678585042 -0.87542801124502878 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Arm" -p "Left_Shoulder";
	rename -uid "92CC065C-421E-F463-B994-26ADF410FA2C";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -9.5387506484985352 -2.2898349882893854e-14 9.4453771453117952e-05 ;
	setAttr ".r" -type "double3" 6.6952872016978517 -0.18832622293578954 0.0041401257098575223 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999911 0.99999999999999933 0.999999999999999 ;
	setAttr ".jo" -type "double3" 1.5423155984614958 21.394028932165135 4.2214397559665358 ;
	setAttr -av ".is" -type "double3" 0.99999999999999978 0.99999999999999956 1 ;
	setAttr -av ".is";
	setAttr ".pa" -type "double3" 25.393469915258041 -17.732709668712708 45.141837155523184 ;
	setAttr ".bps" -type "matrix" -0.74351725597660023 0.66522705006635885 -0.068228014224624031 0
		 -0.027388724462907885 -0.13223608400649264 -0.99083978314302734 0 -0.66815563144923029 -0.73483779839270436 0.1165395307011393 0
		 18.04270009717974 148.31539674454996 -0.87542801124502689 1;
	setAttr -k on ".liw";
createNode joint -n "Left_ForeArm" -p "Left_Arm";
	rename -uid "9D553D5A-41F3-76F9-0963-079ABE2C6513";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -24.42157268524161 -3.4963705930479705e-07 -3.0027522317510602e-05 ;
	setAttr ".r" -type "double3" -2.498623148142622 1.8676797617117313 0.1607807465707817 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999867 0.99999999999999911 0.99999999999999878 ;
	setAttr ".jo" -type "double3" -0.41931151514262799 -1.3924417682060379 12.830589844483946 ;
	setAttr ".pa" -type "double3" -2.4986231481426868 1.8676797617116836 49.822088993352466 ;
	setAttr ".bps" -type "matrix" -0.72524091246846289 0.62508172642029902 -0.28861471580175441 0
		 0.17336220170386688 -0.23989465146608022 -0.95519427511807986 0 -0.66631161321283949 -0.74278085024681728 0.06561587158848689 0
		 36.200580879377924 132.06952810075853 0.79080424435227636 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Hand" -p "Left_ForeArm";
	rename -uid "7A42F5CC-46B8-DE83-C261-AC925929BED0";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -23.316864967346184 5.4214874580793548e-05 0.0002186577876273077 ;
	setAttr ".r" -type "double3" -3.5806037019552925 1.6048882439981091 -0.79640330709603802 ;
	setAttr ".ro" 1;
	setAttr ".s" -type "double3" 1 0.99999999999999944 0.999999999999999 ;
	setAttr ".jo" -type "double3" 8.9592232868951385 9.1840009337652457 27.892166275727906 ;
	setAttr ".pa" -type "double3" -2.0233012153448522 2.2366651166428726 43.168596262574454 ;
	setAttr ".bps" -type "matrix" -0.42986037576206826 0.57788259862366931 -0.69373752929883281 0
		 0.41404987425572737 -0.55662775818895793 -0.72022790868054443 0 -0.80236074117475886 -0.59683937623240824 4.163336342344337e-17 0
		 53.11078900878681 117.49440647158494 7.5203571619742684 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Middle1" -p "Left_Hand";
	rename -uid "6BB1CE1E-431B-9C51-6CFB-9887739EB720";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -12.008326053619388 6.4405816793441595 -4.2932984232902882 ;
	setAttr ".r" -type "double3" -2.6637145457256964e-14 -6.2815954958904455e-14 -8.9950062085140362e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999889 0.99999999999999967 0.99999999999999911 ;
	setAttr ".jo" -type "double3" -1.2597778971058518 -6.3818781605962327 -32.735821689918176 ;
	setAttr ".bps" -type "matrix" -0.67104899388186701 0.71588566894226202 -0.19287549562664064 0
		 0.13190566860396274 -0.14071905131631593 -0.98122323820157109 0 -0.72958491102836953 -0.6838902379766254 6.0341577205780454e-16 0
		 64.384188697930881 109.532406817929 11.212296935826712 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Middle2" -p "Left_Middle1";
	rename -uid "5DCF2DAB-4BB4-7D06-05B5-98AB9FC188CD";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -4.7031080722808793 1.454595691896543e-05 0.0001614105531189125 ;
	setAttr ".r" -type "double3" -2.9420130803537521e-14 -7.1164910997746183e-14 1.4846729860737531e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.999999999999999 0.99999999999999989 0.99999999999999911 ;
	setAttr ".jo" -type "double3" 0.70201473083560084 3.485375000004638 0.27474716025972729 ;
	setAttr ".bps" -type "matrix" -0.62481452968484319 0.75545604192952454 -0.19721301226562954 0
		 0.12569002436565496 -0.1519703588922674 -0.98036066209998296 0 -0.77058991770569363 -0.63733129432841407 5.9209166317584757e-15 0
		 67.540088793942786 106.1654067155016 12.119396963422592 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Middle3" -p "Left_Middle2";
	rename -uid "D93308C4-41F7-8C4F-A3E0-E99EC8E9812E";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -3.193182051181811 -6.419571946025826e-05 -0.00046909884982682115 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999944 0.99999999999999978 0.99999999999999889 ;
	setAttr ".jo" -type "double3" 8.5377364625159387e-07 3.5915805296501599e-31 -4.8205377861868109e-23 ;
	setAttr ".bps" -type "matrix" -0.62481452968484341 0.75545604192952487 -0.19721301226562962 0
		 0.12569002436565496 -0.1519703588922674 -0.98036066209998296 0 -0.77058991770569341 -0.63733129432841396 5.9209166317584741e-15 0
		 69.535588749532579 103.75340676917905 12.749196949406732 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Thumb1" -p "Left_Hand";
	rename -uid "BF67170A-4FAE-CADF-95E6-EEB9CC8E3F43";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -9.0060055255890035 -0.00032784075302494387 -0.00038749552913941443 ;
	setAttr ".r" -type "double3" -3.9756933518293974e-14 -4.9298597562684496e-14 -1.311978806103704e-14 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999967 1 0.99999999999999845 ;
	setAttr ".jo" -type "double3" 9.8539899374147097 14.489147164570468 -9.1561430910875323 ;
	setAttr ".bps" -type "matrix" -0.27392822993488458 0.78745788493303115 -0.55215342460364936 0
		 0.18141141415790757 -0.52150100969678548 -0.83374252362372769 0 -0.94448569266980786 -0.32855254730717098 -3.4886352121868895e-16 0
		 56.982289096909156 112.29040635309174 13.768397304207951 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Thumb2" -p "Left_Thumb1";
	rename -uid "CC5E48D4-4FF4-4C1B-8A00-B4B5E3850389";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -4.1624963283538818 0.00028376953198794297 0.0001871118547391859 ;
	setAttr ".r" -type "double3" -2.5842006786891074e-14 -5.2876721579330968e-14 -3.5097917871619126e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999989 0.99999999999999889 ;
	setAttr ".jo" -type "double3" -1.0135554122578212 -1.9483930458332801 -6.0244215907388572 ;
	setAttr ".bps" -type "matrix" -0.3233983168733674 0.82618675598704017 -0.461333906054047 0
		 0.1681584050012839 -0.42959483668045745 -0.88722659288645966 0 -0.93120152462874317 -0.36450476063983411 -1.6394799428381591e-14 0
		 58.122389102807951 109.01240633615072 16.066497316082938 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Thumb3" -p "Left_Thumb2";
	rename -uid "DFB3ABB6-424F-75EC-EB22-6AB00C49C696";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -3.306749165058136 1.752467142068781e-05 9.562997504986015e-08 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 1 0.99999999999999967 0.99999999999999911 ;
	setAttr ".jo" -type "double3" 8.5377364625159366e-07 -1.0426670785699069e-21 3.6165564432246487e-22 ;
	setAttr ".bps" -type "matrix" -0.32339831687336745 0.82618675598704039 -0.46133390605404712 0
		 0.16815840500128387 -0.42959483668045739 -0.88722659288645955 0 -0.93120152462874339 -0.36450476063983417 -1.6394799428381594e-14 0
		 59.191789074980178 106.28040640724255 17.591997276385651 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Ring1" -p "Left_Hand";
	rename -uid "4435E3AD-4C4E-23C1-1D35-DAA944E8929D";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -9.9625569581985651 8.5644692182540805 -4.2932984232902882 ;
	setAttr ".r" -type "double3" -1.5703988739726114e-14 -5.2479152244148016e-14 -1.4023637096492114e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999944 0.99999999999999922 0.99999999999999933 ;
	setAttr ".jo" -type "double3" -0.071981755164789649 -8.1594852040425607 -43.419545459111809 ;
	setAttr ".bps" -type "matrix" -0.70465259724218587 0.70949837785500325 -0.0087617932502648769 0
		 0.0061742573706874719 -0.0062167167283785699 -0.99996161475280543 0 -0.70952561317105478 -0.70467964654461124 8.9785072178808109e-15 0
		 64.38418899426982 109.53240641954588 8.2633870576318014 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Ring2" -p "Left_Ring1";
	rename -uid "B7A60E91-4542-639A-B8F0-0D8F139033BB";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -5.3307598829269365 -2.9865452533250902e-06 -0.00023454264010069892 ;
	setAttr ".r" -type "double3" -2.2709613466389719e-14 -5.0422973338748759e-14 1.1438543770376752e-14 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999878 0.99999999999999878 0.99999999999999933 ;
	setAttr ".jo" -type "double3" 4.9305707104715096e-05 -0.047969577145676526 -0.11778330897336921 ;
	setAttr ".bps" -type "matrix" -0.70525758779738146 0.70891943298049875 -0.0067061461977245022 0
		 0.0047250763163317836 -0.0047587910814581649 -0.99997751352780206 0 -0.70893540503209596 -0.70527341609481542 6.4750959774989831e-06 0
		 68.140689186619568 105.75040622586592 8.310097060023427 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Ring3" -p "Left_Ring2";
	rename -uid "21C28428-4BD8-A55E-34CE-A0B3320B9E8E";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -2.6308584213256747 2.9211332719381033e-06 -9.4608803937745733e-05 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.999999999999999 0.99999999999999944 0.99999999999999933 ;
	setAttr ".jo" -type "double3" 8.5377364625159355e-07 -3.9666521370090528e-20 1.6188457454708912e-20 ;
	setAttr ".bps" -type "matrix" -0.70525758779738157 0.70891943298049886 -0.0067061461977245039 0
		 0.0047250763163317871 -0.0047587910814581684 -0.99997751352780273 0 -0.70893540503209596 -0.70527341609481542 6.4750959774989831e-06 0
		 69.996189136013456 103.88540627674104 8.327737059542164 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Pinky1" -p "Left_Hand";
	rename -uid "1F0E39F1-419B-064D-9368-FFAD3B484EA8";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -8.1208759546280085 10.422765016555786 -4.3085515499115346 ;
	setAttr ".r" -type "double3" -6.3611093629270304e-15 -5.1286444238599196e-14 3.2492751622519678e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999911 0.99999999999999944 0.99999999999999878 ;
	setAttr ".jo" -type "double3" -0.087473350587548931 0.62999409614432156 -51.831721179700217 ;
	setAttr ".bps" -type "matrix" -0.58230996609170027 0.80125059558452383 0.1375230397632633 0
		 -0.080849219974015923 0.11124742736495648 -0.99049856816366533 0 -0.80893665204382603 -0.58789581813457736 4.7885304265627527e-14 0
		 64.37418895763895 109.57140646604266 5.6473473319374898 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Pinky2" -p "Left_Pinky1";
	rename -uid "253BB485-4C19-B189-C2F5-B5912646381B";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -3.1625625491142273 -5.2671811001658853e-06 -9.7352505967762681e-06 ;
	setAttr ".r" -type "double3" 1.4113711398994362e-14 -6.4406232299636215e-14 4.0253895187272792e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.999999999999999 0.99999999999999967 0.99999999999999944 ;
	setAttr ".jo" -type "double3" 1.3345258683495007 -6.6660516113496548 -3.4431804162912356 ;
	setAttr ".bps" -type "matrix" -0.6664095867883032 0.71951674942339383 0.19543262249643759 0
		 -0.13279891739616018 0.14338185894402028 -0.98071713050408404 0 -0.73366389455598102 -0.67951253838685721 7.7298372119954315e-15 0
		 66.215788949425047 107.03740647734435 5.2124273338771845 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Pinky3" -p "Left_Pinky2";
	rename -uid "F35A41D9-4BC8-F1CC-CD3E-B99DB62872C8";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -1.9694437086582228 2.6964667085294103e-05 -6.4594710238452535e-05 ;
	setAttr ".r" -type "double3" 1.4349370628285933e-14 -7.4600225183596681e-14 3.1805546814635353e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999967 0.99999999999999933 ;
	setAttr ".pa" -type "double3" -7.3380827583427849e-16 2.5589696674923188e-15 6.3611093629270351e-15 ;
	setAttr ".bps" -type "matrix" -0.66640958678830375 0.7195167494233945 0.19543262249643775 0
		 -0.13279891739616018 0.14338185894402028 -0.98071713050408404 0 -0.73366389455598102 -0.67951253838685721 7.7298372119954315e-15 0
		 67.528288927442887 105.62040650107784 4.8275073403240691 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Finger1" -p "Left_Hand";
	rename -uid "970F7D8E-4E61-000E-3B7F-53B856786AE7";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -13.401559591293344 3.6556828022002996 -3.410268425941485 ;
	setAttr ".r" -type "double3" -4.134721085902574e-14 -5.2479152244148047e-14 -9.5168159609416576e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999933 0.99999999999999956 0.999999999999999 ;
	setAttr ".jo" -type "double3" -1.6739327525119088 -5.232634251020297 -26.159225104275066 ;
	setAttr ".bps" -type "matrix" -0.63917830612498883 0.70647447166799826 -0.30388305951568267 0
		 0.20387693405250265 -0.2253422055939889 -0.95270933979854899 0 -0.74154250636126051 -0.67090588852644517 1.8455545833393781e-15 0
		 63.121488956911065 109.7504063466437 14.184597222161035 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Finger2" -p "Left_Finger1";
	rename -uid "915F82DD-4BCB-BCCC-0EC1-C98715E48109";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -3.9365109801292331 4.0902950808607841e-05 -7.9978517515399972e-05 ;
	setAttr ".r" -type "double3" -2.2065098102653135e-14 -4.9497382230275966e-14 6.056720340677575e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999933 0.999999999999999 ;
	setAttr ".jo" -type "double3" 0.53620045753792478 1.7739068790155592 -0.86943985020629944 ;
	setAttr ".bps" -type "matrix" -0.61893570920877383 0.73024058238669609 -0.2892529683542957 0
		 0.18702375268176333 -0.22065673711582387 -0.95725269406684221 0 -0.7628503810047299 -0.64657505071023069 3.180326854151046e-16 0
		 65.637689023871019 106.96940627263884 15.380797253996525 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Finger3" -p "Left_Finger2";
	rename -uid "CF5967EE-426A-B53B-FBA8-169F27FDBFE8";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -3.255265057086949 -0.00010963860405333037 -0.00015833715226065692 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999978 0.999999999999999 ;
	setAttr ".jo" -type "double3" 1.2074182697257327e-06 -6.7025178876353842e-23 6.7025177463903833e-23 ;
	setAttr ".bps" -type "matrix" -0.61893570920877383 0.73024058238669609 -0.2892529683542957 0
		 0.18702375268176341 -0.22065673711582398 -0.95725269406684266 0 -0.7628503810047299 -0.64657505071023069 3.180326854151046e-16 0
		 67.652589093175436 104.59240619087748 16.322497286388042 1;
	setAttr -k on ".liw";
createNode joint -n "weapon_l" -p "Left_Hand";
	rename -uid "52F8316B-4FCA-7975-A486-26BF137D1283";
	setAttr ".t" -type "double3" -9.9945480758799761 3.8526333873206795 0.15649657217913671 ;
	setAttr ".s" -type "double3" 1.0000000232459021 1.0000000650859073 0.99999968520379778 ;
	setAttr ".jo" -type "double3" 104.93917901448495 13.821617352039398 154.20112050490042 ;
	setAttr ".bps" -type "matrix" 0.74247482898129846 -0.59787074888622116 0.30212868524392877 0
		 -0.57399374803692715 -0.80033753580510991 -0.17317949118686835 0 0.34534374031401149 -0.044838545254913736 -0.93740416912506075 0
		 58.876664864185216 109.48084505539607 11.67917616313083 1;
createNode joint -n "Right_Thigh" -p "Hip";
	rename -uid "F12DC089-4240-325B-63DD-C7973D48028B";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -3.812597393989563 1.0833278298377991 -10.341914892196655 ;
	setAttr ".r" -type "double3" -5.7029769625698208 -0.038757463267498328 0.0036872948006870907 ;
	setAttr ".ro" 2;
	setAttr ".s" -type "double3" 0.99999999999999956 0.99999999999999967 0.99999999999999978 ;
	setAttr ".jo" -type "double3" 179.59515987690497 6.8104777138108012 160.72786942815887 ;
	setAttr -av ".is" -type "double3" 1 1 1 ;
	setAttr -av ".is";
	setAttr ".pa" -type "double3" -5.7029769625698599 -0.03875746326749014 108.19330076355565 ;
	setAttr ".bps" -type "matrix" -0.11925037999825423 -0.99110228618215246 0.059123643280687282 0
		 0.10564863889609426 0.046543816051894948 0.99331366560957446 0 -0.98722728485879807 0.12469936452058347 0.09915823979119448 0
		 -10.341914892196671 95.801922882853873 -5.0811206166586655e-08 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Knee" -p "Right_Thigh";
	rename -uid "BD1AA909-4D3D-E789-4B91-A79327BB6603";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 42.778134346008301 9.8809847603452156e-16 0 ;
	setAttr ".r" -type "double3" 1.0651278402138382 0.69304053860972192 -0.030284355671828623 ;
	setAttr ".ro" 2;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999956 0.99999999999999978 ;
	setAttr ".jo" -type "double3" 0.030153284910498429 -0.61409751348187525 -6.1969650513011905 ;
	setAttr ".pa" -type "double3" 1.0651278402138393 0.69304053860972248 -70.186964718418835 ;
	setAttr ".bps" -type "matrix" -0.12863576738264346 -0.9904754973523201 -0.04910324321827015 0
		 0.073200301758902284 -0.058862958470581352 0.99557865984687299 0 -0.98898663043151591 0.12447265267826813 0.080074987124264627 0
		 -15.443223668574532 53.404416133917792 2.5291991044755062 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Ankle" -p "Right_Knee";
	rename -uid "147F4F2F-4E67-7694-51B8-799656E48421";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 42.080011367797852 -2.8239911172451291e-14 1.139088848676399e-14 ;
	setAttr ".r" -type "double3" 2.6519982585260911 -5.3735892624629695 0.053993923292886742 ;
	setAttr ".s" -type "double3" 1 0.99999999999999967 0.99999999999999967 ;
	setAttr ".jo" -type "double3" 1.5498830670343386 0.75632628760043807 66.805245299369645 ;
	setAttr -av ".is" -type "double3" 0.99999999999999978 0.99999999999999956 0.99999999999999978 ;
	setAttr -av ".is";
	setAttr ".pa" -type "double3" 2.6519982585260911 -5.3735892624629695 0.053993923292886742 ;
	setAttr ".bps" -type "matrix" -0.063272999948381148 -0.43416610189563137 0.89860799208680797 0
		 0.07427664353378699 0.89586628990920136 0.43807142206457306 0 -0.99522836962321692 0.094463678570522833 -0.024435746930225613 0
		 -20.856218222341582 11.725195945806931 0.46293407165492839 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Toes" -p "Right_Ankle";
	rename -uid "37F80448-43D0-9A9F-9F05-EEA57DCDA630";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 17.941758632659912 -0.0099648034665633656 -0.35415332764387575 ;
	setAttr ".r" -type "double3" -0.87498150441645361 1.1311721508472192 -0.014520333469925652 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999933 0.99999999999999956 ;
	setAttr ".pa" -type "double3" -0.87498150441646427 1.1311721508472137 -0.014520333469925529 ;
	setAttr ".bps" -type "matrix" -0.043660826474486464 -0.43644282262560391 0.89867201737350233 0
		 0.089454768951186259 0.89420872234733317 0.43862125483136277 0 -0.99503345498704421 0.099541064172256707 -2.1684043449710089e-15 0
		 -21.639723828667059 3.8931107814941868 16.589830476519218 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Thigh" -p "Hip";
	rename -uid "B0AD4CF6-4B49-F1CD-66EB-B6B242DF0D55";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -3.8121417164802551 1.0831984132528305 10.341900587081909 ;
	setAttr ".r" -type "double3" -5.7025502533423031 -0.038758459032491914 0.0036877063803596797 ;
	setAttr ".ro" 2;
	setAttr ".s" -type "double3" 0.99999999999999978 1.0000000000000007 1.0000000000000002 ;
	setAttr ".jo" -type "double3" 179.59515987690438 6.8104777138112826 -19.272130571841146 ;
	setAttr -av ".is" -type "double3" 1 1 1 ;
	setAttr -av ".is";
	setAttr ".pa" -type "double3" -5.677176276183924 -0.03875681784958767 -20.604919664066955 ;
	setAttr ".bps" -type "matrix" -0.11925039696748319 0.99110228371194664 -0.059123650462917871 0
		 0.10564128718856605 -0.04654475015459264 -0.99331440373840929 0 -0.9872280695281318 -0.12469903549751357 -0.099150841054169839 0
		 10.341900587081893 95.802396581747018 8.43327122759239e-09 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Knee" -p "Left_Thigh";
	rename -uid "1429E182-466D-E4A3-DE0F-74A2CBBB6841";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -42.778525352478027 2.7313330974720884e-05 3.8831001347716665e-06 ;
	setAttr ".r" -type "double3" 1.0652523702079177 0.69299894718017696 -0.030279834904861698 ;
	setAttr ".ro" 2;
	setAttr ".s" -type "double3" 0.99999999999999978 1.0000000000000004 0.99999999999999967 ;
	setAttr ".jo" -type "double3" 0.030153284556537076 -0.61409751348180741 -6.1969650513011967 ;
	setAttr ".pa" -type "double3" 1.4692424896645166 -2.5164723151508741 -31.240556179256629 ;
	setAttr ".bps" -type "matrix" -0.12863569564539121 0.99047551099965248 0.049103155863988064 0
		 0.073190839932058271 0.058861673972328478 -0.99557943143036898 0 -0.9889873400382162 -0.12447315151128839 -0.08006544696048179 0
		 15.443255768958434 53.404500655565627 2.5291950729545367 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Ankle" -p "Left_Knee";
	rename -uid "A49F4071-4C3E-61FF-F553-0B8F92E1994D";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -42.080073356628418 -7.7039834422976128e-06 4.6532104533980601e-05 ;
	setAttr ".r" -type "double3" 2.6517903318861622 -5.3731692206134163 0.05399301113005113 ;
	setAttr ".s" -type "double3" 1.0000000000000002 0.99999999999999856 0.99999999999999989 ;
	setAttr ".jo" -type "double3" 1.5498830671748711 0.75632628727454931 66.805245299371464 ;
	setAttr -av ".is" -type "double3" 0.99999999999999978 1.0000000000000004 0.99999999999999956 ;
	setAttr -av ".is";
	setAttr ".pa" -type "double3" 2.6517903318861626 -5.3731692206134225 0.053993011130038182 ;
	setAttr ".bps" -type "matrix" -0.063274430451929362 0.43416590085979434 -0.8986079884919721 0
		 0.074276437339111878 -0.89586634129333031 -0.43807135194384517 0 -0.99522829406483104 -0.094464115241202948 0.024437136176397714 0
		 20.856208694474113 11.725212249289171 0.46293461646966794 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Toes" -p "Left_Ankle";
	rename -uid "BDB3BBCF-4059-2005-4901-A68A59676296";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -17.941728830337524 0.0099281012080709719 0.35417910665274555 ;
	setAttr ".r" -type "double3" -0.87499358158249008 1.131254868281437 -0.014523212174987952 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999956 0.99999999999999944 0.99999999999999989 ;
	setAttr ".pa" -type "double3" -0.87499358158248386 1.1312548682814356 -0.014523212174966252 ;
	setAttr ".bps" -type "matrix" -0.043660826474487394 0.43644282262560424 -0.898672017373502 0
		 0.089454768951170133 -0.89420872234733428 -0.43862125483136344 0 -0.99503345498704654 -0.099541064172242733 1.0106498971040878e-14 0
		 21.639709723416541 3.8931739210314005 16.589821377109345 1;
	setAttr -k on ".liw";
createNode transform -n "PlayerMale_Pants";
	rename -uid "A4D359BD-4660-F3DE-5915-598DF7157356";
createNode transform -n "DETALES_Trusy_DETALES_v2" -p "PlayerMale_Pants";
	rename -uid "FB974D37-4FB0-6C00-B8E8-1C900F9B56D4";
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
createNode mesh -n "DETALES_Trusy_DETALES_v2Shape" -p "DETALES_Trusy_DETALES_v2";
	rename -uid "DDC463C8-48DB-1249-6AA4-B3A39DCEDEF1";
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
createNode mesh -n "DETALES_Trusy_DETALES_v2ShapeOrig" -p "DETALES_Trusy_DETALES_v2";
	rename -uid "6AFD426C-43DC-7203-B07D-84840ECA1DBE";
	setAttr -k off ".v";
	setAttr ".io" yes;
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 2144 ".uvst[0].uvsp";
	setAttr ".uvst[0].uvsp[0:249]" -type "float2" 0.12034887 0.8080737 0.11053303
		 0.8080737 0.11053303 0.82106751 0.12034887 0.82106757 0.11053297 0.8309949 0.11053303
		 0.84780872 0.12034887 0.84780872 0.12034887 0.8309949 0.086596429 0.8080737 0.0865964
		 0.82106751 0.098681688 0.82106751 0.098681688 0.8080737 0.075431585 0.8080737 0.064572871
		 0.8080737 0.064572841 0.82106751 0.075431496 0.82106751 0.056145251 0.8080737 0.047121882
		 0.8080737 0.047121882 0.82106751 0.056145251 0.82106751 0.039405167 0.82106751 0.039405167
		 0.8080737 0.034315705 0.8080737 0.034315705 0.82106751 0.098681688 0.84780872 0.098681688
		 0.8309949 0.086596429 0.8309949 0.086596429 0.84780872 0.075431615 0.84780872 0.075431585
		 0.8309949 0.064572871 0.8309949 0.064572871 0.84780872 0.056145251 0.84780872 0.056145251
		 0.8309949 0.047121882 0.8309949 0.047121882 0.84780872 0.039405167 0.8309949 0.034315705
		 0.8309949 0.034315705 0.84780872 0.039405167 0.84780872 0.086596429 0.88503063 0.0865964
		 0.89783722 0.098681688 0.89783722 0.098681688 0.88503063 0.064572871 0.8978371 0.075431615
		 0.8978371 0.075431585 0.88503063 0.064572871 0.88503063 0.064572871 0.91377765 0.064572871
		 0.92802626 0.075431496 0.92802626 0.075431585 0.91377765 0.064572871 0.94479126 0.064572871
		 0.95711648 0.075431615 0.95711648 0.075431585 0.94479126 0.064572871 0.96623242 0.075431585
		 0.96623242 0.098681688 0.97551554 0.0865964 0.97551554 0.086596429 0.97971189 0.098681718
		 0.97971189 0.075431585 0.97551554 0.064572841 0.97551554 0.064572871 0.97971189 0.075431496
		 0.97971189 0.098681688 0.98323381 0.086596429 0.98323381 0.0865964 0.98634982 0.098681718
		 0.98634982 0.075431585 0.98323369 0.064572871 0.98323381 0.064572871 0.98634982 0.075431585
		 0.98634982 0.075431585 0.98953795 0.064572871 0.98953795 0.064572841 0.99399227 0.075431585
		 0.99399227 0.098681718 0.98953795 0.0865964 0.98953795 0.086596429 0.99399227 0.098681688
		 0.99399227 0.11053303 0.88503063 0.11053303 0.89783722 0.12034893 0.89783722 0.12034887
		 0.88503063 0.11053303 0.91377765 0.11053297 0.92802626 0.12034887 0.92802626 0.12034887
		 0.91377765 0.11053297 0.95711648 0.12034893 0.95711648 0.12034887 0.94479126 0.11053303
		 0.94479126 0.11053303 0.96623242 0.1203489 0.96623242 0.12034887 0.97551554 0.11053303
		 0.97551554 0.11053303 0.97971189 0.12034887 0.97971189 0.12034887 0.98323369 0.11053297
		 0.98323369 0.11053303 0.98634982 0.12034887 0.98634982 0.11053303 0.98953795 0.11053297
		 0.99399227 0.12034887 0.99399227 0.1203489 0.98953795 0.047121882 0.89783722 0.056145251
		 0.8978371 0.056145251 0.88503063 0.047121882 0.88503063 0.034315705 0.89783722 0.039405167
		 0.89783722 0.039405167 0.88503063 0.034315705 0.88503057 0.047121882 0.92802626 0.056145251
		 0.92802626 0.056145251 0.91377765 0.047121882 0.91377765 0.034315705 0.92802626 0.039405167
		 0.92802626 0.039405167 0.91377765 0.034315705 0.91377765 0.047121882 0.94479126 0.047121882
		 0.95711648 0.056145251 0.95711648 0.056145191 0.94479126 0.034315705 0.94479126 0.034315705
		 0.95711648 0.039405167 0.95711648 0.039405167 0.94479126 0.047121882 0.96623242 0.056145191
		 0.96623242 0.039405167 0.96623242 0.034315705 0.96623242 0.056145251 0.97551543 0.047121882
		 0.97551543 0.047121882 0.97971189 0.056145251 0.97971189 0.039405167 0.97551543 0.034315705
		 0.97551543 0.034315705 0.97971189 0.039405167 0.97971189 0.056145251 0.98323369 0.047121882
		 0.98323369 0.047121882 0.98634982 0.056145251 0.98634982 0.039405167 0.98323369 0.034315705
		 0.98323369 0.034315705 0.98634982 0.039405167 0.98634982 0.056145251 0.98953795 0.047121882
		 0.98953795 0.047121882 0.99399227 0.056145251 0.99399227 0.034315705 0.98953795 0.034315705
		 0.99399227 0.039405167 0.99399227 0.039405167 0.98953795 0.13209279 0.8080737 0.13209279
		 0.82106751 0.13209279 0.84780872 0.13209279 0.8309949 0.13209279 0.89783722 0.13209279
		 0.88503057 0.13209279 0.92802626 0.13209279 0.91377765 0.13209279 0.95711648 0.13209279
		 0.94479126 0.13209279 0.96623242 0.13209279 0.97971189 0.13209279 0.97551554 0.13209279
		 0.98634982 0.13209279 0.98323369 0.13209279 0.99399227 0.13209279 0.98953795 0.0865964
		 0.92802626 0.086596429 0.91377765 0.0865964 0.95711648 0.086596429 0.94479126 0.0865964
		 0.96623242 0.098681688 0.91377765 0.098681688 0.92802626 0.098681688 0.94479126 0.098681688
		 0.95711648 0.098681718 0.96623242 0.12034893 0.86594701 0.13209279 0.86594695 0.11053303
		 0.86594701 0.098681718 0.86594701 0.086596429 0.86594701 0.075431585 0.86594701 0.064572841
		 0.86594701 0.056145251 0.86594701 0.047121882 0.86594701 0.039405167 0.86594701 0.034315705
		 0.86594701 0.12034893 0.99782676 0.13209279 0.99782676 0.11053303 0.99782676 0.098681718
		 0.99782676 0.0865964 0.99782676 0.075431585 0.99782676 0.064572841 0.99782676 0.056145251
		 0.99782676 0.047121882 0.99782676 0.039405167 0.99782676 0.034315705 0.99782676 0.12034887
		 0.8080737 0.12034887 0.82106757 0.11053303 0.82106751 0.11053303 0.8080737 0.11053297
		 0.8309949 0.12034887 0.8309949 0.12034887 0.84780872 0.11053303 0.84780872 0.086596429
		 0.8080737 0.098681688 0.8080737 0.098681688 0.82106751 0.0865964 0.82106751 0.075431585
		 0.8080737 0.075431496 0.82106751 0.064572841 0.82106751 0.064572871 0.8080737 0.056145251
		 0.8080737 0.056145251 0.82106751 0.047121882 0.82106751 0.047121882 0.8080737 0.039405167
		 0.82106751 0.034315705 0.82106751 0.034315705 0.8080737 0.039405167 0.8080737 0.098681688
		 0.84780872 0.086596429 0.84780872 0.086596429 0.8309949 0.098681688 0.8309949 0.075431615
		 0.84780872 0.064572871 0.84780872 0.064572871 0.8309949 0.075431585 0.8309949 0.056145251
		 0.84780872 0.047121882 0.84780872 0.047121882 0.8309949 0.056145251 0.8309949 0.039405167
		 0.8309949 0.039405167 0.84780872 0.034315705 0.84780872 0.034315705 0.8309949 0.086596429
		 0.88503063;
	setAttr ".uvst[0].uvsp[250:499]" 0.098681688 0.88503063 0.098681688 0.89783722
		 0.0865964 0.89783722 0.064572871 0.8978371 0.064572871 0.88503063 0.075431585 0.88503063
		 0.075431615 0.8978371 0.064572871 0.91377765 0.075431585 0.91377765 0.075431496 0.92802626
		 0.064572871 0.92802626 0.064572871 0.94479126 0.075431585 0.94479126 0.075431615
		 0.95711648 0.064572871 0.95711648 0.075431585 0.96623242 0.064572871 0.96623242 0.098681688
		 0.97551554 0.098681718 0.97971189 0.086596429 0.97971189 0.0865964 0.97551554 0.075431585
		 0.97551554 0.075431496 0.97971189 0.064572871 0.97971189 0.064572841 0.97551554 0.098681688
		 0.98323381 0.098681718 0.98634982 0.0865964 0.98634982 0.086596429 0.98323381 0.075431585
		 0.98323369 0.075431585 0.98634982 0.064572871 0.98634982 0.064572871 0.98323381 0.075431585
		 0.98953795 0.075431585 0.99399227 0.064572841 0.99399227 0.064572871 0.98953795 0.098681718
		 0.98953795 0.098681688 0.99399227 0.086596429 0.99399227 0.0865964 0.98953795 0.11053303
		 0.88503063 0.12034887 0.88503063 0.12034893 0.89783722 0.11053303 0.89783722 0.11053303
		 0.91377765 0.12034887 0.91377765 0.12034887 0.92802626 0.11053297 0.92802626 0.11053297
		 0.95711648 0.11053303 0.94479126 0.12034887 0.94479126 0.12034893 0.95711648 0.1203489
		 0.96623242 0.11053303 0.96623242 0.12034887 0.97551554 0.12034887 0.97971189 0.11053303
		 0.97971189 0.11053303 0.97551554 0.12034887 0.98323369 0.12034887 0.98634982 0.11053303
		 0.98634982 0.11053297 0.98323369 0.11053303 0.98953795 0.1203489 0.98953795 0.12034887
		 0.99399227 0.11053297 0.99399227 0.047121882 0.89783722 0.047121882 0.88503063 0.056145251
		 0.88503063 0.056145251 0.8978371 0.034315705 0.89783722 0.034315705 0.88503057 0.039405167
		 0.88503063 0.039405167 0.89783722 0.047121882 0.92802626 0.047121882 0.91377765 0.056145251
		 0.91377765 0.056145251 0.92802626 0.034315705 0.92802626 0.034315705 0.91377765 0.039405167
		 0.91377765 0.039405167 0.92802626 0.047121882 0.94479126 0.056145191 0.94479126 0.056145251
		 0.95711648 0.047121882 0.95711648 0.034315705 0.94479126 0.039405167 0.94479126 0.039405167
		 0.95711648 0.034315705 0.95711648 0.056145191 0.96623242 0.047121882 0.96623242 0.039405167
		 0.96623242 0.034315705 0.96623242 0.056145251 0.97551543 0.056145251 0.97971189 0.047121882
		 0.97971189 0.047121882 0.97551543 0.039405167 0.97551543 0.039405167 0.97971189 0.034315705
		 0.97971189 0.034315705 0.97551543 0.056145251 0.98323369 0.056145251 0.98634982 0.047121882
		 0.98634982 0.047121882 0.98323369 0.039405167 0.98323369 0.039405167 0.98634982 0.034315705
		 0.98634982 0.034315705 0.98323369 0.056145251 0.98953795 0.056145251 0.99399227 0.047121882
		 0.99399227 0.047121882 0.98953795 0.034315705 0.98953795 0.039405167 0.98953795 0.039405167
		 0.99399227 0.034315705 0.99399227 0.13209279 0.8080737 0.13209279 0.82106751 0.13209279
		 0.84780872 0.13209279 0.8309949 0.13209279 0.88503057 0.13209279 0.89783722 0.13209279
		 0.91377765 0.13209279 0.92802626 0.13209279 0.94479126 0.13209279 0.95711648 0.13209279
		 0.96623242 0.13209279 0.97971189 0.13209279 0.97551554 0.13209279 0.98634982 0.13209279
		 0.98323369 0.13209279 0.99399227 0.13209279 0.98953795 0.086596429 0.91377765 0.0865964
		 0.92802626 0.086596429 0.94479126 0.0865964 0.95711648 0.0865964 0.96623242 0.098681688
		 0.91377765 0.098681688 0.92802626 0.098681688 0.94479126 0.098681688 0.95711648 0.098681718
		 0.96623242 0.12034893 0.86594701 0.13209279 0.86594695 0.11053303 0.86594701 0.098681718
		 0.86594701 0.086596429 0.86594701 0.075431585 0.86594701 0.064572841 0.86594701 0.056145251
		 0.86594701 0.047121882 0.86594701 0.039405167 0.86594701 0.034315705 0.86594701 0.12034893
		 0.99782676 0.13209279 0.99782676 0.11053303 0.99782676 0.098681718 0.99782676 0.0865964
		 0.99782676 0.075431585 0.99782676 0.064572841 0.99782676 0.056145251 0.99782676 0.047121882
		 0.99782676 0.039405167 0.99782676 0.034315705 0.99782676 0.030668378 0.93808389 0.023133636
		 0.93808389 0.023133636 0.9308753 0.030668378 0.9308753 0.030668378 0.95566249 0.023133576
		 0.95566249 0.023133636 0.94678736 0.030668378 0.94678736 0.030668378 0.97183645 0.023133636
		 0.97183645 0.023133636 0.96386194 0.030668378 0.96386194 0.030668378 0.98465216 0.023133636
		 0.98465216 0.023133636 0.97802556 0.030668378 0.97802556 0.35269845 0.85223174 0.3526985
		 0.86273265 0.34077418 0.86273253 0.34077418 0.85223174 0.030668378 0.99406993 0.023133576
		 0.99406993 0.023133636 0.99031913 0.030668378 0.99031913 0.37683177 0.85223186 0.37683171
		 0.86273253 0.36165774 0.86273265 0.36165774 0.85223174 0.4219816 0.85223168 0.42198163
		 0.86273253 0.41042396 0.86273253 0.41042393 0.85223174 0.44922671 0.85223174 0.44922671
		 0.86273259 0.43636763 0.86273253 0.43636763 0.85223174 0.47548035 0.85223174 0.47548032
		 0.86273247 0.46435678 0.86273259 0.46435678 0.85223168 0.48370701 0.85223174 0.48370701
		 0.86273247 0.49587193 0.85223168 0.49587193 0.86273253 0.49208486 0.86273247 0.49208486
		 0.85223174 0.50186253 0.85223168 0.50186253 0.86273247 0.49905032 0.86273247 0.49905032
		 0.85223168 0.5087598 0.85223168 0.5087598 0.86273247 0.50473976 0.86273247 0.50473976
		 0.85223168 0.34077418 0.86273247 0.34077418 0.85223174 0.35230327 0.85223174 0.35230327
		 0.86273247 0.023133636 0.92226368 0.030668378 0.92226368 0.3612625 0.86273247 0.3612625
		 0.85223174 0.3764365 0.85223174 0.3764365 0.86273253 0.4100287 0.86273247 0.4100287
		 0.8522318 0.42158633 0.8522318 0.42158633 0.86273247 0.43597239 0.86273247 0.43597236
		 0.85223186 0.44883141 0.85223174 0.44883144 0.86273253 0.46396154 0.86273253 0.46396154
		 0.85223174 0.47508508 0.85223174 0.47508508 0.86273241 0.48331183 0.85223174 0.48331177
		 0.86273247 0.49168968 0.86273241 0.49168968 0.85223174 0.49547672 0.85223174 0.49547672
		 0.86273253;
	setAttr ".uvst[0].uvsp[500:749]" 0.49865508 0.86273247 0.49865514 0.85223168
		 0.50146729 0.85223174 0.50146735 0.86273253 0.50434458 0.86273247 0.50434458 0.85223168
		 0.50836462 0.85223168 0.50836462 0.86273247 0.39280602 0.8522318 0.39280605 0.86273247
		 0.39320129 0.85223174 0.39320129 0.86273253 0.51202279 0.85223168 0.51202273 0.86273247
		 0.023133576 0.92226368 0.030668437 0.92226368 0.030668437 0.93090129 0.023133576
		 0.93090129 0.030668378 0.93810976 0.023133576 0.93810976 0.030668378 0.94681334 0.023133576
		 0.94681334 0.030668437 0.9556886 0.023133636 0.9556886 0.030668437 0.96388793 0.023133636
		 0.96388793 0.030668378 0.97186244 0.023133576 0.97186244 0.030668437 0.97805166 0.023133636
		 0.97805166 0.030668437 0.98467827 0.023133636 0.98467827 0.030668437 0.99034524 0.023133636
		 0.99034524 0.030668437 0.99406999 0.023133636 0.99406999 0.51202273 0.85223168 0.51202273
		 0.86273247 0.5865975 0.94601369 0.58964795 0.92834651 0.57938629 0.9265058 0.57837397
		 0.9449935 0.55969501 0.94499075 0.56903464 0.94386113 0.56903732 0.92524326 0.55868816
		 0.92650294 0.61243904 0.9332217 0.60071975 0.93054539 0.59697646 0.94802356 0.60761267
		 0.9505502 0.54109174 0.94801521 0.55147135 0.94600868 0.54842603 0.92834073 0.53735334
		 0.93053639 0.63893193 0.94044566 0.62521505 0.93676805 0.62010813 0.95435059 0.6329729
		 0.95851767 0.51795805 0.95433593 0.53045475 0.95053923 0.52563339 0.93320924 0.5128563
		 0.93675202 0.59187829 0.91181326 0.58043528 0.90941679 0.56903988 0.90791076 0.55764395
		 0.90941352 0.61621517 0.91779453 0.60376495 0.91475004 0.54620022 0.91180688 0.53431273
		 0.91474009 0.64329636 0.9243595 0.62934417 0.92114842 0.52186173 0.91778094 0.50873172
		 0.92113125 0.67126107 0.94744194 0.67427421 0.93017089 0.65833616 0.92747384 0.6544978
		 0.94422925 0.49913841 0.94042563 0.49477851 0.92433822 0.47973782 0.92744821 0.48357135
		 0.94420469 0.56904221 0.89087433 0.56904507 0.87146235 0.5553931 0.8746841 0.55659986
		 0.89254797 0.5937472 0.89578074 0.59537494 0.88036275 0.58269608 0.87468803 0.58148432
		 0.8925516 0.56905311 0.81463307 0.5690515 0.82646424 0.58535308 0.82585973 0.58412749
		 0.81406409 0.55397922 0.81405979 0.55275011 0.82585502 0.5690493 0.84189147 0.55313063
		 0.85476476 0.59691989 0.86396378 0.58496445 0.85476923 0.61918598 0.90359938 0.621499
		 0.89181674 0.60824978 0.88609225 0.60626858 0.89968383 0.54433596 0.89577353 0.54271251
		 0.8803553 0.52983618 0.8860811 0.53181356 0.89967322 0.64637834 0.91000032 0.64871168
		 0.89917827 0.63492888 0.89623934 0.63252246 0.90692919 0.51889497 0.90358502 0.51658523
		 0.89180166 0.50315422 0.89622051 0.50555736 0.9069109 0.62470537 0.87761116 0.61022216
		 0.87196523 0.54117239 0.86395574 0.52786791 0.87195337 0.65155435 0.88661468 0.6383068
		 0.88252801 0.51338285 0.87759513 0.49978 0.88250816 0.65398365 0.87549752 0.64055586
		 0.87310213 0.5109579 0.86928862 0.49753368 0.87308162 0.61403382 0.86326873 0.62713277
		 0.86930501 0.52405864 0.86325592 0.6009993 0.85280049 0.5370962 0.85279137 0.67685258
		 0.91483307 0.67906123 0.9020741 0.66309512 0.90108496 0.66112196 0.91263127 0.49170059
		 0.90997827 0.48937041 0.89915556 0.47498649 0.90105784 0.47695631 0.91260493 0.68186885
		 0.89070976 0.66576791 0.88937712 0.48653132 0.88659102 0.47231704 0.88934922 0.46379906
		 0.93014073 0.46680716 0.94741273 0.45902014 0.90204281 0.46122503 0.91480219 0.45621592
		 0.89067751 0.50509226 0.95849931 0.48410529 0.87547302 0.6687516 0.87755626 0.6832934
		 0.87899095 0.45479453 0.87895828 0.46933678 0.87752771 0.59006554 0.84246689 0.54803306
		 0.84246093 0.58593392 0.83171356 0.55216771 0.83170867 0.58314252 0.79866821 0.56905538
		 0.7992717 0.5549686 0.79866415 0.58304673 0.78095299 0.569058 0.78103524 0.55506945
		 0.78094882 0.58785665 0.76917368 0.56906062 0.76334065 0.55026275 0.76916808 0.29150835
		 0.86575562 0.30921149 0.87099516 0.31766212 0.86019647 0.30746937 0.85412252 0.82887882
		 0.87106967 0.82043111 0.86026847 0.81355584 0.86436284 0.81693852 0.87459993 0.31181908
		 0.89073312 0.29953685 0.89216876 0.81798244 0.88983637 0.82626557 0.89080691 0.44018066
		 0.87896228 0.44093674 0.89085245 0.69714767 0.89088923 0.69790727 0.87899923 0.44246525
		 0.90244824 0.69561595 0.9024846 0.42712379 0.87880391 0.41172612 0.8775152 0.41161793
		 0.88910776 0.42731082 0.89016688 0.71077377 0.89020723 0.71096414 0.87884468 0.4117918
		 0.90137559 0.42788422 0.90216106 0.71019691 0.90220129 0.40421999 0.88815743 0.40504119
		 0.87664413 0.39954323 0.87592781 0.39813566 0.88737583 0.72646701 0.88915271 0.73386514
		 0.88820457 0.73304725 0.87669122 0.72636211 0.87756032 0.40331036 0.9001658 0.39633486
		 0.89917076 0.72628969 0.90142071 0.73477143 0.90021318 0.3879593 0.88568163 0.38881826
		 0.87434208 0.37908959 0.8729037 0.37872824 0.8841449 0.7399497 0.88742489 0.75012672
		 0.8857336 0.74927092 0.87439376 0.73854542 0.87597638 0.38645422 0.8974303 0.37749141
		 0.89585155 0.74174714 0.89922005 0.7516284 0.89748263 0.36902267 0.8825556 0.36942238
		 0.87137306 0.35879537 0.86969048 0.35835347 0.88080859 0.75935829 0.8841995 0.76906443
		 0.88261306 0.76866794 0.8714304 0.75900006 0.87295818 0.36821973 0.89417911 0.35802752
		 0.89234066 0.7605918 0.89590657 0.76986408 0.8942368 0.34867817 0.87959838 0.34979877
		 0.86851496 0.34182984 0.86747372 0.34010804 0.87852639 0.77973419 0.88086903 0.78940976
		 0.87966156 0.78829241 0.86857796 0.77929556 0.86975092 0.34791481 0.89183217 0.33895725
		 0.89138174 0.78005689 0.89240134 0.7901696 0.89189571 0.33040148 0.87647951 0.32930312
		 0.89055389 0.80768728 0.87654793 0.8087815 0.89062274 0.33297515 0.86584496 0.80511665
		 0.86591268;
	setAttr ".uvst[0].uvsp[750:999]" 0.445265 0.91631502 0.69281209 0.91635031
		 0.44955695 0.94991279 0.44749123 0.93201619 0.69058132 0.93205112 0.68851054 0.94994736
		 0.45142147 0.97072029 0.4710688 0.96783769 0.6669935 0.96786582 0.68664002 0.97075403
		 0.41421199 0.91644317 0.42985436 0.9169082 0.70822257 0.91694802 0.43159717 0.93323863
		 0.41569656 0.93373221 0.41707218 0.95113754 0.43310988 0.95058823 0.70495754 0.95062721
		 0.7064752 0.93327814 0.72386509 0.91648775 0.72099501 0.95118117 0.72237569 0.9337762
		 0.48880202 0.96349239 0.64926153 0.96351564 0.40504766 0.91570973 0.39751053 0.91510648
		 0.7330296 0.91575688 0.40203652 0.95295727 0.40882188 0.95213604 0.4068574 0.93382466
		 0.39958775 0.93390077 0.72924501 0.95218205 0.73121476 0.93387127 0.40442532 0.97547388
		 0.41096193 0.97472727 0.72709846 0.97477263 0.71915096 0.97386265 0.3882457 0.91443706
		 0.37984151 0.9138298 0.74983191 0.91448903 0.74056685 0.91515577 0.3875587 0.95543575
		 0.394445 0.95425689 0.39096758 0.93412447 0.38314819 0.93432742 0.74362123 0.95430708
		 0.74710453 0.93417555 0.73848438 0.93394935 0.7360301 0.95300531 0.39859182 0.9764601
		 0.39330018 0.97735465 0.73363483 0.97552109 0.7394681 0.97650898 0.37099874 0.91355526
		 0.361278 0.91325355 0.76707935 0.91361225 0.75823641 0.91388422 0.37275687 0.95800591
		 0.3805078 0.95666003 0.37507102 0.9350785 0.36619192 0.93590409 0.75755787 0.95671415
		 0.76300085 0.93513417 0.75492394 0.93438071 0.75050724 0.95548797 0.38739371 0.97841227
		 0.38090089 0.9795748 0.74475956 0.97740507 0.75066566 0.97846437 0.35174924 0.91419172
		 0.34330893 0.91502261 0.78632867 0.91425395 0.77680027 0.91331333 0.35726577 0.96074617
		 0.36454216 0.95945907 0.35738409 0.93732655 0.34958231 0.93858647 0.77352285 0.95951766
		 0.78068721 0.93738723 0.77187961 0.93596244 0.76530844 0.95806205 0.36643848 0.98292637
		 0.37323165 0.98135209 0.76482689 0.98140836 0.75715822 0.9796288 0.34118319 0.94057298
		 0.34949261 0.96292627 0.80489123 0.94253397 0.79688716 0.9406383 0.7885713 0.96298939
		 0.79597867 0.96506929 0.35919344 0.98527634 0.77886391 0.98533666 0.78576803 0.98757815
		 0.33614516 0.96723223 0.3267014 0.94450319 0.31709731 0.94752359 0.32733852 0.97053611
		 0.80191749 0.96729916 0.81136775 0.94457281 0.34672272 0.98977649 0.33846962 0.9931283
		 0.79133344 0.98984033 0.43561023 0.97207773 0.70245105 0.97211611 0.41890973 0.97381949
		 0.33396557 0.91599458 0.80411178 0.91606188 0.81301606 0.91699088 0.31800818 0.91833818
		 0.30755043 0.92043966 0.82006848 0.91841024 0.5865975 0.94601369 0.57837397 0.9449935
		 0.57938629 0.9265058 0.58964795 0.92834651 0.55969501 0.94499075 0.55868816 0.92650294
		 0.56903732 0.92524326 0.56903464 0.94386113 0.61243904 0.9332217 0.60761267 0.9505502
		 0.59697646 0.94802356 0.60071975 0.93054539 0.54109174 0.94801521 0.53735334 0.93053639
		 0.54842603 0.92834073 0.55147135 0.94600868 0.63893193 0.94044566 0.6329729 0.95851767
		 0.62010813 0.95435059 0.62521505 0.93676805 0.51795805 0.95433593 0.5128563 0.93675202
		 0.52563339 0.93320924 0.53045475 0.95053923 0.58043528 0.90941679 0.59187829 0.91181326
		 0.55764395 0.90941352 0.56903988 0.90791076 0.60376495 0.91475004 0.61621517 0.91779453
		 0.53431273 0.91474009 0.54620022 0.91180688 0.62934417 0.92114842 0.64329636 0.9243595
		 0.50873172 0.92113125 0.52186173 0.91778094 0.67126107 0.94744194 0.6544978 0.94422925
		 0.65833616 0.92747384 0.67427421 0.93017089 0.49913841 0.94042563 0.48357135 0.94420469
		 0.47973782 0.92744821 0.49477851 0.92433822 0.56904221 0.89087433 0.55659986 0.89254797
		 0.5553931 0.8746841 0.56904507 0.87146235 0.5937472 0.89578074 0.58148432 0.8925516
		 0.58269608 0.87468803 0.59537494 0.88036275 0.56905311 0.81463307 0.58412749 0.81406409
		 0.58535308 0.82585973 0.5690515 0.82646424 0.55397922 0.81405979 0.55275011 0.82585502
		 0.55313063 0.85476476 0.5690493 0.84189147 0.59691989 0.86396378 0.58496445 0.85476923
		 0.61918598 0.90359938 0.60626858 0.89968383 0.60824978 0.88609225 0.621499 0.89181674
		 0.54433596 0.89577353 0.53181356 0.89967322 0.52983618 0.8860811 0.54271251 0.8803553
		 0.64637834 0.91000032 0.63252246 0.90692919 0.63492888 0.89623934 0.64871168 0.89917827
		 0.51889497 0.90358502 0.50555736 0.9069109 0.50315422 0.89622051 0.51658523 0.89180166
		 0.61022216 0.87196523 0.62470537 0.87761116 0.52786791 0.87195337 0.54117239 0.86395574
		 0.6383068 0.88252801 0.65155435 0.88661468 0.49978 0.88250816 0.51338285 0.87759513
		 0.64055586 0.87310213 0.65398365 0.87549752 0.49753368 0.87308162 0.5109579 0.86928862
		 0.61403382 0.86326873 0.62713277 0.86930501 0.52405864 0.86325592 0.6009993 0.85280049
		 0.5370962 0.85279137 0.67685258 0.91483307 0.66112196 0.91263127 0.66309512 0.90108496
		 0.67906123 0.9020741 0.49170059 0.90997827 0.47695631 0.91260493 0.47498649 0.90105784
		 0.48937041 0.89915556 0.66576791 0.88937712 0.68186885 0.89070976 0.47231704 0.88934922
		 0.48653132 0.88659102 0.46680716 0.94741273 0.46379906 0.93014073 0.45902014 0.90204281
		 0.46122503 0.91480219 0.45621592 0.89067751 0.50509226 0.95849931 0.48410529 0.87547302
		 0.6687516 0.87755626 0.6832934 0.87899095 0.45479453 0.87895828 0.46933678 0.87752771
		 0.59006554 0.84246689 0.54803306 0.84246093 0.58593392 0.83171356 0.55216771 0.83170867
		 0.58314252 0.79866821 0.56905538 0.7992717 0.5549686 0.79866415 0.58304673 0.78095299
		 0.569058 0.78103524 0.55506945 0.78094882 0.58785665 0.76917368 0.56906062 0.76334065
		 0.55026275 0.76916808 0.29150835 0.86575562 0.30746937 0.85412252 0.31766212 0.86019647
		 0.30921149 0.87099516 0.82043111 0.86026853 0.82887876 0.87106967 0.81693852 0.87459993;
	setAttr ".uvst[0].uvsp[1000:1249]" 0.81355584 0.86436284 0.31181908 0.89073312
		 0.29953685 0.89216876 0.81798244 0.88983637 0.82626557 0.89080691 0.44018066 0.87896228
		 0.44093674 0.89085245 0.69790727 0.87899923 0.69714767 0.89088923 0.44246525 0.90244824
		 0.69561595 0.9024846 0.42712379 0.87880391 0.42731082 0.89016688 0.41161793 0.88910776
		 0.41172612 0.8775152 0.71096414 0.87884468 0.71077377 0.89020723 0.42788422 0.90216106
		 0.4117918 0.90137559 0.71019691 0.90220129 0.40504119 0.87664413 0.40421999 0.88815743
		 0.39813566 0.88737583 0.39954323 0.87592781 0.72646701 0.88915271 0.72636211 0.87756032
		 0.73304725 0.87669122 0.73386514 0.88820457 0.40331036 0.9001658 0.39633486 0.89917076
		 0.72628969 0.90142071 0.73477143 0.90021318 0.38881826 0.87434208 0.3879593 0.88568163
		 0.37872824 0.8841449 0.37908959 0.8729037 0.7399497 0.88742489 0.73854542 0.87597638
		 0.74927092 0.87439376 0.75012672 0.8857336 0.38645422 0.8974303 0.37749141 0.89585155
		 0.74174714 0.89922005 0.7516284 0.89748263 0.36942238 0.87137306 0.36902267 0.8825556
		 0.35835347 0.88080859 0.35879537 0.86969048 0.75935829 0.8841995 0.75900006 0.87295818
		 0.76866794 0.8714304 0.76906443 0.88261306 0.36821973 0.89417911 0.35802752 0.89234066
		 0.7605918 0.89590657 0.76986408 0.8942368 0.3497988 0.86851501 0.34867817 0.87959838
		 0.34010804 0.87852639 0.34182984 0.86747372 0.77973419 0.88086903 0.77929556 0.86975092
		 0.78829241 0.8685779 0.78940976 0.87966156 0.34791481 0.89183211 0.33895725 0.89138174
		 0.78005689 0.89240134 0.7901696 0.89189577 0.32930312 0.89055389 0.33040148 0.87647951
		 0.8087815 0.89062274 0.80768728 0.87654793 0.33297515 0.86584496 0.80511665 0.86591268
		 0.445265 0.91631502 0.69281209 0.91635031 0.44955695 0.94991279 0.44749123 0.93201619
		 0.69058132 0.93205112 0.68851054 0.94994736 0.4710688 0.96783769 0.45142147 0.97072029
		 0.6669935 0.96786582 0.68664002 0.97075403 0.42985436 0.9169082 0.41421199 0.91644317
		 0.70822257 0.91694802 0.43159717 0.93323863 0.43310988 0.95058823 0.41707218 0.95113754
		 0.41569656 0.93373221 0.7064752 0.93327814 0.70495754 0.95062721 0.72386509 0.91648775
		 0.72237569 0.9337762 0.72099501 0.95118117 0.48880202 0.96349239 0.64926153 0.96351564
		 0.40504766 0.91570973 0.39751053 0.91510648 0.7330296 0.91575688 0.40203652 0.95295727
		 0.39958775 0.93390077 0.4068574 0.93382466 0.40882188 0.95213604 0.73121476 0.93387127
		 0.72924501 0.95218205 0.40442532 0.97547388 0.41096193 0.97472727 0.72709846 0.97477263
		 0.71915096 0.97386265 0.3882457 0.91443706 0.37984151 0.9138298 0.74983191 0.91448903
		 0.74056685 0.91515577 0.3875587 0.95543575 0.38314819 0.93432742 0.39096758 0.93412447
		 0.394445 0.95425689 0.74710453 0.93417555 0.74362123 0.95430708 0.7360301 0.95300531
		 0.73848438 0.93394935 0.39859182 0.9764601 0.39330018 0.97735465 0.73363483 0.97552109
		 0.7394681 0.97650898 0.37099874 0.91355526 0.361278 0.91325355 0.76707935 0.91361225
		 0.75823641 0.91388422 0.37275687 0.95800591 0.36619192 0.93590409 0.37507102 0.9350785
		 0.3805078 0.95666003 0.76300085 0.93513417 0.75755787 0.95671415 0.75050724 0.95548797
		 0.75492394 0.93438071 0.38739371 0.97841227 0.38090089 0.9795748 0.74475956 0.97740507
		 0.75066566 0.97846437 0.35174924 0.91419166 0.34330893 0.91502261 0.78632873 0.91425395
		 0.77680027 0.91331333 0.35726577 0.96074617 0.34958231 0.93858647 0.35738409 0.93732655
		 0.36454213 0.95945907 0.78068721 0.93738717 0.77352285 0.95951772 0.76530844 0.95806205
		 0.77187961 0.93596244 0.36643848 0.98292637 0.37323165 0.98135209 0.76482689 0.98140836
		 0.75715822 0.9796288 0.34949261 0.96292627 0.34118319 0.94057298 0.80489123 0.94253397
		 0.79597867 0.96506929 0.7885713 0.96298939 0.79688716 0.9406383 0.35919344 0.98527634
		 0.78576803 0.98757815 0.77886391 0.98533666 0.3267014 0.94450319 0.33614516 0.96723223
		 0.32733852 0.97053611 0.31709731 0.94752359 0.81136775 0.94457287 0.80191743 0.9672991
		 0.34672272 0.98977649 0.33846962 0.9931283 0.79133338 0.98984027 0.43561023 0.97207773
		 0.70245105 0.97211611 0.41890973 0.97381949 0.33396557 0.91599458 0.80411178 0.91606188
		 0.81301606 0.91699088 0.30755043 0.92043966 0.31800815 0.91833818 0.82006848 0.9184103
		 0.012095377 0.90480369 0.0073793977 0.90480381 0.0073793977 0.90138364 0.012095347
		 0.90138364 0.012095347 0.8974995 0.0073793977 0.8974995 0.0073793977 0.89361519 0.012095347
		 0.89361519 0.012095347 0.91354406 0.0073793977 0.91354406 0.0073793977 0.9091205
		 0.012095422 0.9091205 0.012095422 0.89019477 0.0073793977 0.89019477 0.0073793977
		 0.88587791 0.012095347 0.88587791 0.012095422 0.92409146 0.0073793977 0.92409146
		 0.0073793977 0.91874105 0.012095347 0.91874105 0.012095347 0.88145405 0.0073793977
		 0.88145405 0.0073793977 0.87625647 0.012095347 0.87625647 0.020679906 0.90441132
		 0.016057506 0.90444762 0.016057506 0.9001475 0.020679936 0.90010345 0.028443173 0.82153606
		 0.023762703 0.82153606 0.023762703 0.81817496 0.028443217 0.8181749 0.020679921 0.87107116
		 0.016057506 0.8710711 0.016057506 0.86618006 0.020679921 0.86618012 0.028443165 0.84894633
		 0.023762695 0.84894633 0.023762703 0.84400409 0.028443202 0.84400409 0.020679921
		 0.88073134 0.016057506 0.88073146 0.016057506 0.87596035 0.020679936 0.87596035 0.023762703
		 0.83918118 0.028443217 0.83918136 0.020679936 0.88547921 0.016057506 0.88547921 0.023762703
		 0.8343817 0.028443173 0.8343817 0.0073793977 0.8709057 0.012095377 0.8709057 0.028443165
		 0.85388994 0.023762695 0.85388988 0.020679921 0.86080116 0.016057506 0.86080104 0.016057506
		 0.85550427 0.020679921 0.85550445 0.028443165 0.86468053 0.023762695 0.86468053 0.023762695
		 0.85932696 0.028443165 0.85932696 0.020679906 0.8894617 0.016057506 0.88946176;
	setAttr ".uvst[0].uvsp[1250:1499]" 0.023762718 0.82883072 0.028443187 0.82883072
		 0.020679936 0.89626306 0.016057506 0.89630705 0.023762703 0.82470274 0.028443217
		 0.82470286 0.020679936 0.91002035 0.016057506 0.91005844 0.023762718 0.81251007 0.028443217
		 0.81251001 0.020679936 0.91647601 0.016057506 0.91651106 0.023762718 0.80604309 0.028443202
		 0.80604309 0.020679921 0.92075706 0.016057506 0.9207859 0.023762718 0.80198568 0.028443202
		 0.80198568 0.028443204 0.91891754 0.023762697 0.91891748 0.023762699 0.91516507 0.028443187
		 0.91516507 0.020679891 0.80805767 0.016057491 0.80805767 0.016057491 0.80555338 0.020679915
		 0.80555344 0.028443202 0.87006056 0.023762695 0.87006056 0.016057521 0.8501814 0.020679921
		 0.8501814 0.028443202 0.88053596 0.023762695 0.88053596 0.023762695 0.87486738 0.028443187
		 0.87486738 0.016057521 0.84542555 0.020679921 0.84542549 0.028443165 0.88502109 0.023762695
		 0.88502103 0.023762695 0.88299698 0.028443182 0.88299704 0.020679921 0.83981693 0.016057521
		 0.83981699 0.016057504 0.83738196 0.020679906 0.83738202 0.028443165 0.89255083 0.023762695
		 0.89255083 0.023762695 0.8889693 0.028443165 0.88896936 0.020679891 0.83537942 0.016057491
		 0.83537924 0.016057491 0.83147258 0.020679891 0.83147281 0.028443174 0.90002209 0.023762695
		 0.90002221 0.023762695 0.89610982 0.028443169 0.89610982 0.020679891 0.82792908 0.016057491
		 0.82792884 0.016057491 0.82440752 0.020679891 0.82440764 0.028443174 0.90626788 0.023762697
		 0.90626788 0.023762695 0.9033342 0.028443176 0.90333414 0.020679891 0.82053661 0.016057491
		 0.82053661 0.016057491 0.81725967 0.020679891 0.81725961 0.028443174 0.90952766 0.023762699
		 0.90952766 0.020679891 0.81113154 0.016057491 0.8111316 0.012095414 0.8567552 0.0073793903
		 0.8567552 0.0073793903 0.848584 0.012095414 0.848584 0.012095422 0.94641173 0.0073793828
		 0.94641161 0.0073793977 0.93824065 0.012095422 0.93824065 0.0073793977 0.86413056
		 0.012095377 0.86413044 0.012095422 0.93086588 0.0073793977 0.93086588 0.012095365
		 0.83175659 0.0073793903 0.83175671 0.0073793903 0.82903808 0.012095325 0.82903796
		 0.012095405 0.96323836 0.0073793661 0.96323836 0.0073793828 0.95993298 0.012095422
		 0.95993298 0.012095325 0.82661188 0.0073793903 0.82661188 0.0073793903 0.82441109
		 0.012095325 0.82441109 0.012095392 0.96838295 0.007379353 0.96838295 0.007379353
		 0.96595687 0.012095392 0.96595687 0.012095368 0.82195461 0.0073793903 0.82195461
		 0.0073793903 0.81925422 0.012095414 0.81925422 0.012095392 0.97303998 0.007379353
		 0.97303998 0.007379353 0.97058362 0.012095392 0.97058362 0.01209539 0.8160646 0.0073793903
		 0.81606466 0.0073793903 0.8132394 0.012095369 0.8132394 0.012095377 0.97892964 0.007379353
		 0.97892964 0.007379353 0.97574025 0.012095392 0.97574025 0.0073793903 0.81022614
		 0.012095392 0.81022614 0.012095362 0.98763907 0.007379353 0.98763907 0.007379353
		 0.98476768 0.012095362 0.98476756 0.012095414 0.80503947 0.0073793721 0.80503947
		 0.0073793456 0.80160695 0.012095414 0.80160695 0.012095362 0.9899537 0.007379353
		 0.98995376 0.0073793903 0.84200805 0.012095414 0.84200805 0.012095332 0.95298749
		 0.0073793828 0.95298743 0.0073793903 0.83506221 0.012095414 0.83506221 0.016057491
		 0.80184013 0.020679951 0.80184013 0.83062553 0.85419756 0.84658343 0.86583513 0.83854747
		 0.89224595 0.83052552 0.92051488 0.82097089 0.94759607 0.8107233 0.97060549 0.79958546
		 0.99319458 0.012095362 0.99338573 0.007379353 0.99338573 0.79958546 0.99319458 0.8107233
		 0.97060549 0.82097089 0.94759607 0.83052552 0.92051488 0.83854747 0.89224595 0.84658343
		 0.86583513 0.83062553 0.85419756 0.023762699 0.91263437 0.028443174 0.91263437 0.32453629
		 0.86429274 0.32115078 0.87452877 0.32010239 0.8897649 0.32506102 0.9169209 0.33317855
		 0.94246614 0.34208453 0.96500397 0.35228872 0.98751593 0.012095414 0.80735439 0.0073793903
		 0.80735439 0.34208453 0.96500397 0.35228872 0.98751593 0.33317855 0.94246614 0.32506102
		 0.9169209 0.32010239 0.8897649 0.32115078 0.87452877 0.32453629 0.86429274 0.7991271
		 0.89144784 0.79476869 0.91508716 0.78848863 0.93864918 0.78079891 0.96080697 0.77161962
		 0.98298466 0.007379353 0.98175478 0.012095362 0.98175466 0.77161962 0.98298466 0.78079891
		 0.96080697 0.78848863 0.93864918 0.79476869 0.91508716 0.7991271 0.89144784 0.79798007
		 0.87859195 0.79626155 0.86753887 0.020679891 0.81435692 0.016057491 0.81435698 0.79626155
		 0.86753887 0.79798007 0.87859195 0.26364678 0.8078652 0.25711948 0.8078652 0.25711948
		 0.82059163 0.26364672 0.82059163 0.24800283 0.8078652 0.23887497 0.8078652 0.23887497
		 0.82059163 0.24800283 0.82059163 0.22954863 0.8078652 0.22073448 0.8078652 0.22073448
		 0.82059163 0.2295486 0.82059163 0.19203323 0.8078652 0.18550688 0.8078652 0.18550688
		 0.82059163 0.1920332 0.82059163 0.17989832 0.8078652 0.17530325 0.8078652 0.17530325
		 0.82059163 0.17989832 0.82059163 0.23887497 0.8450461 0.23887497 0.85580444 0.24800283
		 0.85580444 0.24800283 0.8450461 0.22073448 0.8450461 0.22073451 0.85580444 0.22954863
		 0.85580444 0.22954863 0.8450461 0.20029944 0.8450461 0.20029944 0.85580444 0.21081889
		 0.85580444 0.21081889 0.8450461 0.18550685 0.8450461 0.18550685 0.85580444 0.1920332
		 0.85580444 0.19203326 0.8450461 0.25711942 0.8450461 0.25711945 0.85580444 0.26364672
		 0.85580444 0.26364672 0.8450461 0.26956707 0.8450461 0.26956707 0.85580444 0.27633673
		 0.85580444 0.27633673 0.8450461 0.22073448 0.87016523 0.22073448 0.88385612 0.22954863
		 0.88385612 0.2295486 0.87016523 0.23887494 0.87016523 0.23887497 0.88385612 0.24800283
		 0.88385612 0.24800283 0.87016523 0.20029947 0.88385612 0.21081889 0.88385612 0.21081886
		 0.87016523 0.20029944 0.87016523 0.22073448 0.90061724 0.22073451 0.91362226 0.22954863
		 0.91362226 0.22954863 0.90061724 0.23887497 0.90061724 0.23887497 0.91362226;
	setAttr ".uvst[0].uvsp[1500:1749]" 0.24800283 0.91362226 0.24800283 0.90061724
		 0.20029944 0.90061724 0.20029944 0.91362226 0.21081889 0.91362226 0.21081892 0.90061724
		 0.22073451 0.94693297 0.22073448 0.9571169 0.22954866 0.9571169 0.22954863 0.94693297
		 0.23887494 0.94693297 0.23887497 0.9571169 0.24800283 0.9571169 0.24800283 0.94693297
		 0.20029944 0.94693297 0.20029944 0.9571169 0.21081889 0.9571169 0.21081889 0.94693297
		 0.22073451 0.96626908 0.22073451 0.97243136 0.2295486 0.97243136 0.2295486 0.96626908
		 0.23887494 0.96626908 0.23887497 0.97243136 0.24800283 0.97243136 0.24800283 0.96626908
		 0.20029944 0.96626908 0.20029944 0.97243136 0.21081889 0.97243136 0.21081886 0.96626908
		 0.22073448 0.97741896 0.22073451 0.98270553 0.22954866 0.98270553 0.22954863 0.97741896
		 0.23887497 0.97741896 0.23887494 0.98270553 0.24800283 0.98270553 0.24800283 0.97741896
		 0.20029944 0.97741896 0.20029947 0.98270553 0.21081889 0.98270553 0.21081889 0.97741896
		 0.22073448 0.98863894 0.22073448 0.99462134 0.22954866 0.99462134 0.2295486 0.98863894
		 0.23887497 0.98863894 0.23887494 0.99462134 0.24800283 0.99462134 0.24800283 0.98863894
		 0.20029944 0.98863894 0.20029947 0.99462134 0.21081892 0.99462134 0.21081889 0.98863894
		 0.20029944 0.92533898 0.20029944 0.93505561 0.21081889 0.93505561 0.21081889 0.92533898
		 0.22073451 0.92533898 0.22073451 0.93505561 0.22954863 0.93505561 0.2295486 0.92533898
		 0.23887494 0.92533898 0.23887494 0.93505561 0.24800283 0.93505561 0.24800283 0.92533898
		 0.18550685 0.83216572 0.19203323 0.83216572 0.20029944 0.83216572 0.21081889 0.83216572
		 0.22073448 0.83216572 0.2295486 0.83216572 0.23887497 0.83216572 0.24800283 0.83216572
		 0.26364678 0.83216572 0.25711948 0.83216572 0.27633673 0.83216572 0.26956707 0.83216572
		 0.27633673 0.82059163 0.26956707 0.82059163 0.17530325 0.83216572 0.17989832 0.83216572
		 0.17530316 0.8450461 0.17989832 0.8450461 0.17530322 0.85580444 0.17989832 0.85580444
		 0.20029944 0.8078652 0.20029944 0.82059163 0.25711945 0.87016523 0.25711945 0.88385612
		 0.25711945 0.90061724 0.25711945 0.91362226 0.25711942 0.93505561 0.25711942 0.92533898
		 0.25711945 0.9571169 0.25711945 0.94693297 0.25711945 0.97243136 0.25711945 0.96626908
		 0.25711945 0.97741896 0.25711948 0.98270553 0.25711948 0.98863894 0.25711945 0.99462134
		 0.21081886 0.82059163 0.21081889 0.8078652 0.26364678 0.87016523 0.26364672 0.88385612
		 0.26364672 0.90061724 0.26364678 0.91362226 0.26364672 0.92533898 0.26364672 0.96626908
		 0.26364678 0.9571169 0.26364678 0.97741896 0.26364672 0.97243136 0.26364678 0.98863894
		 0.26364678 0.98270553 0.26364678 0.99462134 0.26364678 0.94693297 0.26364672 0.93505561
		 0.26956707 0.87016523 0.27633673 0.87016523 0.26956707 0.88385612 0.27633673 0.88385612
		 0.26956707 0.90061724 0.27633673 0.90061724 0.26956707 0.91362226 0.27633673 0.91362226
		 0.26956707 0.92533898 0.27633673 0.92533898 0.26956707 0.93505561 0.27633673 0.93505561
		 0.26956707 0.94693297 0.27633673 0.94693297 0.26956707 0.9571169 0.27633673 0.9571169
		 0.26956707 0.96626908 0.27633673 0.96626908 0.26956707 0.97243136 0.27633673 0.97243136
		 0.26956707 0.97741896 0.27633673 0.97741896 0.26956707 0.98270553 0.27633673 0.98270553
		 0.26956707 0.98863894 0.27633673 0.98863894 0.26956707 0.99462134 0.27633673 0.99462134
		 0.1920332 0.87016523 0.1920332 0.88385612 0.19203323 0.90061724 0.19203323 0.91362226
		 0.19203323 0.92533898 0.19203323 0.93505561 0.19203323 0.94693297 0.19203323 0.9571169
		 0.19203323 0.96626908 0.19203323 0.97243136 0.19203323 0.97741896 0.19203323 0.98270553
		 0.19203323 0.98863894 0.19203326 0.99462134 0.18550685 0.87016523 0.18550688 0.88385612
		 0.17989832 0.87016523 0.17530325 0.87016523 0.17989832 0.88385612 0.17530325 0.88385612
		 0.18550688 0.90061724 0.17989832 0.90061724 0.17530325 0.90061724 0.18550685 0.91362226
		 0.17989832 0.91362226 0.17530325 0.91362226 0.18550688 0.92533898 0.17989832 0.92533898
		 0.17530325 0.92533898 0.18550685 0.93505561 0.18550685 0.94693297 0.17989832 0.93505561
		 0.17530325 0.93505561 0.17989832 0.94693297 0.17530325 0.94693297 0.18550688 0.9571169
		 0.17989832 0.9571169 0.17530325 0.9571169 0.18550685 0.96626908 0.17989832 0.96626908
		 0.17530325 0.96626908 0.18550685 0.97243136 0.17989832 0.97243136 0.17530325 0.97243136
		 0.18550688 0.97741896 0.17989832 0.97741896 0.17530325 0.97741896 0.18550688 0.98270553
		 0.17989832 0.98270553 0.17530325 0.98270553 0.18550685 0.98863894 0.17989832 0.98863894
		 0.17530316 0.98863894 0.18550688 0.99462134 0.17989832 0.99462134 0.17530325 0.99462134
		 0.26956707 0.8078652 0.28294921 0.83216572 0.28294921 0.82059163 0.28294921 0.8450461
		 0.28294921 0.85580444 0.28294921 0.87016523 0.28294921 0.88385612 0.28294921 0.90061724
		 0.28294921 0.91362226 0.28294921 0.92533898 0.28294921 0.93505561 0.28294921 0.94693297
		 0.28294921 0.9571169 0.28294921 0.96626908 0.28294921 0.97243136 0.28294921 0.97741896
		 0.28294921 0.98270553 0.28294921 0.98863894 0.28294921 0.99462134 0.27633673 0.8078652
		 0.28294921 0.80807889 0.26364678 0.8078652 0.26364672 0.82059163 0.25711948 0.82059163
		 0.25711948 0.8078652 0.24800283 0.8078652 0.24800283 0.82059163 0.23887497 0.82059163
		 0.23887497 0.8078652 0.22954863 0.8078652 0.2295486 0.82059163 0.22073448 0.82059163
		 0.22073448 0.8078652 0.19203323 0.8078652 0.1920332 0.82059163 0.18550688 0.82059163
		 0.18550688 0.8078652 0.17989832 0.8078652 0.17989832 0.82059163 0.17530325 0.82059163
		 0.17530325 0.8078652 0.23887497 0.8450461 0.24800283 0.8450461 0.24800283 0.85580444
		 0.23887497 0.85580444 0.22073448 0.8450461 0.22954863 0.8450461 0.22954863 0.85580444;
	setAttr ".uvst[0].uvsp[1750:1999]" 0.22073451 0.85580444 0.20029944 0.8450461
		 0.21081889 0.8450461 0.21081889 0.85580444 0.20029944 0.85580444 0.18550685 0.8450461
		 0.19203326 0.8450461 0.1920332 0.85580444 0.18550685 0.85580444 0.25711942 0.8450461
		 0.26364672 0.8450461 0.26364672 0.85580444 0.25711945 0.85580444 0.26956707 0.8450461
		 0.27633673 0.8450461 0.27633673 0.85580444 0.26956707 0.85580444 0.22073448 0.87016523
		 0.2295486 0.87016523 0.22954863 0.88385612 0.22073448 0.88385612 0.23887494 0.87016523
		 0.24800283 0.87016523 0.24800283 0.88385612 0.23887497 0.88385612 0.20029947 0.88385612
		 0.20029944 0.87016523 0.21081886 0.87016523 0.21081889 0.88385612 0.22073448 0.90061724
		 0.22954863 0.90061724 0.22954863 0.91362226 0.22073451 0.91362226 0.23887497 0.90061724
		 0.24800283 0.90061724 0.24800283 0.91362226 0.23887497 0.91362226 0.20029944 0.90061724
		 0.21081892 0.90061724 0.21081889 0.91362226 0.20029944 0.91362226 0.22073451 0.94693297
		 0.22954863 0.94693297 0.22954866 0.9571169 0.22073448 0.9571169 0.23887494 0.94693297
		 0.24800283 0.94693297 0.24800283 0.9571169 0.23887497 0.9571169 0.20029944 0.94693297
		 0.21081889 0.94693297 0.21081889 0.9571169 0.20029944 0.9571169 0.22073451 0.96626908
		 0.2295486 0.96626908 0.2295486 0.97243136 0.22073451 0.97243136 0.23887494 0.96626908
		 0.24800283 0.96626908 0.24800283 0.97243136 0.23887497 0.97243136 0.20029944 0.96626908
		 0.21081886 0.96626908 0.21081889 0.97243136 0.20029944 0.97243136 0.22073448 0.97741896
		 0.22954863 0.97741896 0.22954866 0.98270553 0.22073451 0.98270553 0.23887497 0.97741896
		 0.24800283 0.97741896 0.24800283 0.98270553 0.23887494 0.98270553 0.20029944 0.97741896
		 0.21081889 0.97741896 0.21081889 0.98270553 0.20029947 0.98270553 0.22073448 0.98863894
		 0.2295486 0.98863894 0.22954866 0.99462134 0.22073448 0.99462134 0.23887497 0.98863894
		 0.24800283 0.98863894 0.24800283 0.99462134 0.23887494 0.99462134 0.20029944 0.98863894
		 0.21081889 0.98863894 0.21081892 0.99462134 0.20029947 0.99462134 0.20029944 0.92533898
		 0.21081889 0.92533898 0.21081889 0.93505561 0.20029944 0.93505561 0.22073451 0.92533898
		 0.2295486 0.92533898 0.22954863 0.93505561 0.22073451 0.93505561 0.23887494 0.92533898
		 0.24800283 0.92533898 0.24800283 0.93505561 0.23887494 0.93505561 0.18550685 0.83216572
		 0.19203323 0.83216572 0.20029944 0.83216572 0.21081889 0.83216572 0.22073448 0.83216572
		 0.2295486 0.83216572 0.23887497 0.83216572 0.24800283 0.83216572 0.26364678 0.83216572
		 0.25711948 0.83216572 0.27633673 0.83216572 0.26956707 0.83216572 0.27633673 0.82059163
		 0.26956707 0.82059163 0.17530325 0.83216572 0.17989832 0.83216572 0.17530316 0.8450461
		 0.17989832 0.8450461 0.17530322 0.85580444 0.17989832 0.85580444 0.20029944 0.8078652
		 0.20029944 0.82059163 0.25711945 0.87016523 0.25711945 0.88385612 0.25711945 0.90061724
		 0.25711945 0.91362226 0.25711942 0.92533898 0.25711942 0.93505561 0.25711945 0.94693297
		 0.25711945 0.9571169 0.25711945 0.96626908 0.25711945 0.97243136 0.25711945 0.97741896
		 0.25711948 0.98270553 0.25711948 0.98863894 0.25711945 0.99462134 0.21081886 0.82059163
		 0.21081889 0.8078652 0.26364678 0.87016523 0.26364672 0.88385612 0.26364672 0.90061724
		 0.26364678 0.91362226 0.26364672 0.92533898 0.26364678 0.9571169 0.26364672 0.96626908
		 0.26364672 0.97243136 0.26364678 0.97741896 0.26364678 0.98270553 0.26364678 0.98863894
		 0.26364678 0.99462134 0.26364672 0.93505561 0.26364678 0.94693297 0.27633673 0.87016523
		 0.26956707 0.87016523 0.27633673 0.88385612 0.26956707 0.88385612 0.27633673 0.90061724
		 0.26956707 0.90061724 0.27633673 0.91362226 0.26956707 0.91362226 0.27633673 0.92533898
		 0.26956707 0.92533898 0.27633673 0.93505561 0.26956707 0.93505561 0.27633673 0.94693297
		 0.26956707 0.94693297 0.27633673 0.9571169 0.26956707 0.9571169 0.27633673 0.96626908
		 0.26956707 0.96626908 0.27633673 0.97243136 0.26956707 0.97243136 0.27633673 0.97741896
		 0.26956707 0.97741896 0.27633673 0.98270553 0.26956707 0.98270553 0.27633673 0.98863894
		 0.26956707 0.98863894 0.27633673 0.99462134 0.26956707 0.99462134 0.1920332 0.87016523
		 0.1920332 0.88385612 0.19203323 0.90061724 0.19203323 0.91362226 0.19203323 0.92533898
		 0.19203323 0.93505561 0.19203323 0.94693297 0.19203323 0.9571169 0.19203323 0.96626908
		 0.19203323 0.97243136 0.19203323 0.97741896 0.19203323 0.98270553 0.19203323 0.98863894
		 0.19203326 0.99462134 0.18550685 0.87016523 0.18550688 0.88385612 0.17989832 0.87016523
		 0.17530325 0.87016523 0.17989832 0.88385612 0.17530325 0.88385612 0.18550688 0.90061724
		 0.17989832 0.90061724 0.17530325 0.90061724 0.18550685 0.91362226 0.17989832 0.91362226
		 0.17530325 0.91362226 0.18550688 0.92533898 0.17989832 0.92533898 0.17530325 0.92533898
		 0.18550685 0.93505561 0.18550685 0.94693297 0.17989832 0.93505561 0.17530325 0.93505561
		 0.17989832 0.94693297 0.17530325 0.94693297 0.18550688 0.9571169 0.17989832 0.9571169
		 0.17530325 0.9571169 0.18550685 0.96626908 0.17989832 0.96626908 0.17530325 0.96626908
		 0.18550685 0.97243136 0.17989832 0.97243136 0.17530325 0.97243136 0.18550688 0.97741896
		 0.17989832 0.97741896 0.17530325 0.97741896 0.18550688 0.98270553 0.17989832 0.98270553
		 0.17530325 0.98270553 0.18550685 0.98863894 0.17989832 0.98863894 0.17530316 0.98863894
		 0.18550688 0.99462134 0.17989832 0.99462134 0.17530325 0.99462134 0.26956707 0.8078652
		 0.28294921 0.83216572 0.28294921 0.82059163 0.28294921 0.8450461 0.28294921 0.85580444
		 0.28294921 0.87016523 0.28294921 0.88385612 0.28294921 0.90061724 0.28294921 0.91362226
		 0.28294921 0.92533898 0.28294921 0.93505561 0.28294921 0.94693297 0.28294921 0.9571169;
	setAttr ".uvst[0].uvsp[2000:2143]" 0.28294921 0.96626908 0.28294921 0.97243136
		 0.28294921 0.97741896 0.28294921 0.98270553 0.28294921 0.98863894 0.28294921 0.99462134
		 0.27633673 0.8078652 0.28294921 0.80807889 0.16699594 0.84846097 0.15616238 0.84846097
		 0.15616238 0.84052092 0.16699594 0.84052092 0.16699594 0.8706544 0.15616238 0.8706544
		 0.15616238 0.85955077 0.16699594 0.85955077 0.16699594 0.89272124 0.15616238 0.89272124
		 0.15616238 0.88199931 0.16699594 0.88199931 0.16699594 0.93557388 0.15616238 0.93557388
		 0.15616238 0.92763495 0.16699594 0.92763495 0.14872384 0.81833643 0.13933438 0.81833643
		 0.13933438 0.80872899 0.14872384 0.80872899 0.16699594 0.94780761 0.15616238 0.94780761
		 0.15616238 0.94239634 0.16699594 0.94239634 0.15616237 0.88199288 0.16699588 0.88199288
		 0.16699588 0.89265794 0.15616237 0.89265794 0.15616231 0.85966367 0.16699594 0.85966367
		 0.16699588 0.87070829 0.15616237 0.87070829 0.15616237 0.90465564 0.16699588 0.90465564
		 0.16699588 0.91738397 0.15616237 0.91738397 0.14872384 0.8270914 0.13933438 0.8270914
		 0.14872387 0.83683425 0.13933435 0.83683425 0.14872381 0.84497231 0.13933435 0.84497231
		 0.15616238 0.91757947 0.16699594 0.91757947 0.15616231 0.84863263 0.16699594 0.84863263
		 0.16699594 0.90478307 0.15616238 0.90478307 0.15616231 0.84073478 0.16699588 0.84073478
		 0.15616238 0.82538015 0.16699588 0.82538015 0.16699588 0.83357126 0.15616231 0.83357126
		 0.16699588 0.92738611 0.15616237 0.92738611 0.14872384 0.85583514 0.13933438 0.85583514
		 0.14872384 0.86619121 0.13933438 0.86619121 0.14872384 0.87886995 0.13933438 0.87886995
		 0.14872384 0.88870722 0.13933438 0.88870722 0.14872384 0.89757007 0.13933438 0.89757007
		 0.14872384 0.90492004 0.13933438 0.90492004 0.14872384 0.91390437 0.13933438 0.91390437
		 0.14872384 0.92160785 0.13933438 0.92160785 0.14872384 0.92853081 0.13933438 0.92853081
		 0.14872384 0.93319219 0.13933438 0.93319219 0.14872384 0.93696493 0.13933438 0.93696493
		 0.14872384 0.9409638 0.13933438 0.9409638 0.14872387 0.94545203 0.13933435 0.94545203
		 0.16699588 0.93528277 0.15616237 0.93528277 0.16699588 0.94206911 0.15616235 0.94206911
		 0.14872381 0.94991571 0.13933435 0.94991571 0.16699588 0.94780761 0.15616237 0.94780761
		 0.15616237 0.83331901 0.16699593 0.83331901 0.13933435 0.81821316 0.14872384 0.81821316
		 0.14872384 0.82696813 0.13933435 0.82696813 0.14872384 0.83671123 0.13933435 0.83671123
		 0.14872384 0.84484917 0.13933435 0.84484917 0.14872384 0.855712 0.13933435 0.855712
		 0.14872384 0.86606818 0.13933435 0.86606818 0.14872384 0.87874693 0.13933435 0.87874693
		 0.14872384 0.88858408 0.13933435 0.88858408 0.14872384 0.89744705 0.13933435 0.89744705
		 0.14872384 0.90479702 0.13933435 0.90479702 0.14872384 0.91378129 0.13933435 0.91378129
		 0.14872384 0.92148477 0.13933435 0.92148477 0.14872384 0.92840773 0.13933435 0.92840773
		 0.14872384 0.93306899 0.13933435 0.93306899 0.14872384 0.93684185 0.13933435 0.93684185
		 0.14872384 0.94084066 0.13933435 0.94084066 0.14872384 0.94532889 0.13933435 0.94532889
		 0.15616231 0.81720978 0.16699594 0.81720978 0.14872384 0.94991571 0.13933435 0.94991571
		 0.15616238 0.82508415 0.16699594 0.82508415 0.13933434 0.80872899 0.14872384 0.80872899
		 0.15616228 0.81720978 0.16699593 0.81720978;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 1660 ".vt";
	setAttr ".vt[0:165]"  -6.63025236 88.2845993 -12.46631432 -6.72110558 91.39924622 -12.86324787
		 -3.62470222 91.059753418 -13.96723938 -3.62571454 87.63768768 -13.53160191 -6.67226267 95.95065308 -12.87909317
		 -3.54718995 96.21636963 -13.82794952 0.091724925 90.99034882 -14.033836365 0.17944932 87.58166504 -13.64721489
		 3.028995991 91.019813538 -14.39729881 3.18698859 87.62689209 -14.080411911 5.59066248 91.39659119 -13.47616482
		 5.70435476 87.80210114 -12.94794178 7.41997719 88.3510437 -12.40821075 7.42790079 91.77056885 -12.90743828
		 -0.045969639 96.055770874 -13.74918747 2.84800553 96.17421722 -14.19419861 5.53058958 96.2273941 -13.46913528
		 7.32851124 96.39170837 -12.89903641 -3.43856406 100.55905914 -13.082761765 -0.13149591 100.63769531 -12.68896103
		 2.70732927 100.71992493 -13.3482933 -3.48486996 104.98381805 -11.85594559 -0.22163169 104.99765015 -11.51659393
		 2.69636369 105.1917038 -12.16249847 -3.3847549 108.87812805 -10.23342133 -0.16278896 108.98221588 -10.023933411
		 2.76278687 109.12211609 -10.54507256 2.84238052 111.074935913 -8.48517323 -0.11564553 111.053977966 -8.47041416
		 -3.19053745 110.94823456 -8.34234524 -0.067200802 110.81786346 -7.30068064 -3.093467236 110.86428833 -7.19609118
		 2.90973163 110.85961914 -7.27286959 -0.05644821 110.01815033 -6.83300543 -3.068406343 110.0089416504 -6.73314619
		 2.98927331 110.048782349 -6.79919577 3.070841312 109.10163116 -6.76946974 -0.050331455 109.13968658 -6.78933954
		 -3.10840797 109.069839478 -6.72635603 -6.51590776 100.37352753 -12.44802284 -6.18807316 104.93937683 -11.40126419
		 -6.041563034 108.78068542 -10.0048160553 -5.80307388 110.95824432 -8.37505531 -5.88458681 110.74359131 -7.36906385
		 -6.011191845 109.93125153 -6.8963666 -6.22154856 108.69035339 -6.85505438 5.30086899 100.80072021 -12.78870583
		 7.20819378 100.93034363 -12.35235405 5.14881563 104.98082733 -11.62430573 7.021449566 105.028167725 -11.32515907
		 4.90549707 108.7986908 -10.066854477 6.83276129 108.83712006 -9.91025162 4.82920027 110.83551025 -8.48682022
		 6.6006999 110.86801147 -8.44444561 4.88165092 110.88149261 -7.26410913 6.66793966 110.7240448 -7.38351488
		 4.92369032 110.12664032 -6.7676506 6.75951195 110.044456482 -6.93782663 4.9912076 109.054519653 -6.69279909
		 6.92870045 108.76513672 -6.82296324 -1.74710166 87.53836823 -13.45505905 -1.78033435 91.024032593 -14.20272064
		 -1.87824869 96.20526886 -14.013408661 -1.76885688 100.65923309 -13.12270355 -1.67196381 111.14518738 -8.4740324
		 -1.59217978 110.85353088 -7.23576021 -1.57491469 110.022613525 -6.78882265 -1.59157467 109.11425781 -6.7708354
		 -4.96462917 87.93223572 -13.017665863 -4.99573517 91.21411896 -13.41197586 -4.9669652 96.046173096 -13.37345314
		 -4.80717659 100.46640015 -12.7335186 -4.68935442 104.93047333 -11.56056976 -4.57738543 108.7696991 -10.032299042
		 -4.36949778 110.90632629 -8.35020733 -4.35320187 110.85425568 -7.23779631 -4.3973074 109.97866821 -6.7316041
		 -4.51206779 108.89048767 -6.7333169 1.72789085 87.52824402 -13.73622704 1.56715024 91.0053939819 -14.34996605
		 1.42089581 96.13111115 -14.047000885 1.29937804 100.68811035 -13.060718536 1.24856961 105.12587738 -11.91418076
		 1.30323315 109.16644287 -10.43261337 1.38469112 111.13143158 -8.48200035 1.44893324 110.82190704 -7.30061007
		 1.49422836 110.038391113 -6.84566164 1.53761363 109.1313858 -6.79744864 4.3578558 87.71070099 -13.52260876
		 4.21297503 91.19788361 -13.91340923 4.083768845 96.15943146 -13.75022125 3.89861083 100.74105835 -12.96686363
		 3.81989026 105.046722412 -11.76268005 3.74327898 108.88619995 -10.18214989 3.76992512 110.89013672 -8.46637535
		 3.83682346 110.87773895 -7.26568651 3.89799333 110.084487915 -6.76961946 3.97376013 109.074432373 -6.73082209
		 6.76823759 88.12666321 -12.72819519 6.73523426 91.61723328 -13.26959419 6.56835651 96.30900574 -13.28323555
		 6.48457479 100.89686584 -12.68795776 6.2986908 105.044837952 -11.59020615 6.075878143 108.87850952 -10.0860672
		 5.90121841 110.92742157 -8.50167656 5.96531963 110.84464264 -7.29934883 6.037498951 110.09387207 -6.81392717
		 6.16463709 108.88423157 -6.72441292 -1.91841578 104.91049957 -12.11362457 -1.80770409 109.14563751 -10.45030594
		 -6.7145443 93.64251709 -12.9947567 -4.99905252 93.52839661 -13.52477837 -3.6230762 93.43634796 -14.03528595
		 -1.8097024 93.420784 -14.28555489 0.012468296 93.38826752 -14.11317444 1.48191118 93.43436432 -14.37692261
		 2.9529531 93.47129059 -14.44830322 4.15740585 93.60507202 -13.95900536 5.57121801 93.76233673 -13.61873817
		 6.70269918 93.92001343 -13.38897896 7.38938427 94.024711609 -13.0086336136 7.27851915 99.10559845 -12.6126709
		 6.56304455 99.060874939 -12.95935726 5.39804554 98.9611969 -13.10984612 3.98874831 98.87704468 -13.33099747
		 2.7777071 98.82844543 -13.7476902 1.3337419 98.78722382 -13.51725388 -0.10152844 98.72897339 -13.1852417
		 -1.78962421 98.75440216 -13.54680061 -3.51397228 98.68956757 -13.43759537 -4.88561296 98.64480591 -13.034992218
		 -6.58879614 98.60629272 -12.65993214 7.13224363 103.070671082 -11.86864853 6.40169144 103.065940857 -12.18272972
		 5.22534752 102.98818207 -12.24040031 3.87014103 102.99832916 -12.39483833 2.70546031 103.059188843 -12.76609802
		 1.26428843 103.0013046265 -12.46867371 -0.17791182 102.90839386 -12.077388763 -1.84333456 102.87763214 -12.61169243
		 -3.47376847 102.88011169 -12.50377464 -4.76046753 102.80753326 -12.19945145 -6.35732603 102.76572418 -11.99363327
		 6.94318676 107.20960236 -10.58266926 6.18755341 107.24665833 -10.81415272 5.015364647 107.18339539 -10.83774185
		 3.80411458 107.26428223 -10.97005939 2.74812412 107.46417236 -11.36627388 1.26438999 107.44410706 -11.18368912
		 -0.18838878 107.26174927 -10.74209023 -1.84779739 107.3571167 -11.31720734 -3.44991899 107.23809814 -11.057476044
		 -4.6408143 107.14364624 -10.79002571 -6.11392021 107.12775421 -10.66471481 -5.93708372 109.95450592 -9.23111725
		 -4.47809124 109.92884827 -9.35169792 -3.30790234 110.0029525757 -9.44465828 -1.74241781 110.28718567 -9.68023109
		 -0.14075978 110.15775299 -9.46164513 1.40015018 109.98448944 -9.27447987 2.82829118 110.23103333 -9.71550369
		 3.77596211 109.95942688 -9.4561224 4.86770105 109.87786865 -9.39900684 5.99639463 109.98374176 -9.44612694
		 6.73919868 109.92888641 -9.31999969 -5.85347557 110.96614075 -7.79560041;
	setAttr ".vt[166:331]" -4.36241293 111.039634705 -7.71674585 -3.1370163 111.0650177 -7.68415976
		 -1.62364817 111.14068604 -7.75013971 -0.087098181 111.074440002 -7.7791543 1.41477501 111.10064697 -7.78710032
		 2.88014317 111.10694122 -7.78378153 3.81107545 111.051498413 -7.79314184 4.8558898 111.058380127 -7.81011629
		 5.9458909 111.064674377 -7.82477236 6.58319283 110.87075806 -7.8826623 -5.9532547 110.36875916 -7.075012684
		 -4.37850904 110.45779419 -6.90483999 -3.078068733 110.47509766 -6.88857126 -1.57997525 110.47064972 -6.95039606
		 -0.060721684 110.45102692 -7.0060629845 1.46920347 110.46090698 -7.017857075 2.94473624 110.49062347 -6.96939611
		 3.86358523 110.52178955 -6.94434214 4.90308285 110.54231262 -6.94935751 6.0085401535 110.50513458 -6.9961133
		 6.72248507 110.41217041 -7.11503363 -6.12504339 109.29408264 -6.80521441 -4.45870686 109.41796875 -6.66861868
		 -3.087690115 109.52490997 -6.68326521 -1.58166444 109.55571747 -6.72920561 -0.052775767 109.56748199 -6.76408625
		 1.51550436 109.57322693 -6.76980543 3.029108047 109.56197357 -6.73196745 3.93529463 109.56536865 -6.69596529
		 4.95902586 109.57640839 -6.67352533 6.10946131 109.47486115 -6.69867563 6.85743332 109.39086151 -6.80474615
		 -6.68312502 90.16870117 -12.71931076 -4.98425007 89.91120911 -13.27348328 -3.63270044 89.69371033 -13.8450737
		 -1.77055645 89.61621857 -14.085187912 0.13030863 89.63487244 -13.8825531 1.61779726 89.60610962 -14.27578354
		 3.1000576 89.66868591 -14.30908585 4.27933788 89.80608368 -13.78299522 5.63910818 89.9582901 -13.27214909
		 6.75487328 90.22226715 -13.078819275 7.42738342 90.40707397 -12.72269821 -4.86939573 87.92203522 -12.19625473
		 -4.89131498 89.61316681 -12.42819977 -3.56541204 89.40145111 -12.96439362 -3.56358337 87.64224243 -12.67808151
		 -4.90546846 90.91001129 -12.56986237 -3.55277038 90.75312805 -13.093910217 -4.91149902 93.21343994 -12.69830322
		 -3.55239582 93.11952209 -13.1824398 0.20070498 87.59267426 -12.77772522 -1.73917055 87.55445099 -12.59542274
		 -1.7639451 89.32969666 -13.18637085 0.15078992 89.34632874 -12.99318695 1.76448727 87.53621674 -12.86292076
		 1.65335333 89.31314087 -13.36994171 3.05001092 89.3662262 -13.40249252 3.1422472 87.61949158 -13.19963074
		 4.24808407 87.69179535 -12.6779871 4.17503881 89.50042725 -12.9163723 5.56867456 89.66137695 -12.41973591
		 5.62828827 87.79081726 -12.12373543 6.66927862 89.92935181 -12.24233818 7.3043623 90.11385345 -11.92178345
		 7.2947979 88.34513092 -11.63581848 6.67975903 88.12026978 -11.92362881 -1.80222523 93.10057831 -13.41744995
		 0.024632767 93.066131592 -13.25230598 0.10857718 90.68427277 -13.15021896 -1.77278554 90.71723938 -13.31169319
		 1.51240635 93.11120605 -13.50821686 2.90282965 93.14826202 -13.57639599 2.97578335 90.70586395 -13.50131798
		 1.59890902 90.69501495 -13.4547081 4.069767475 93.28530884 -13.1150322 5.51415634 93.4471817 -12.78137589
		 5.5278883 91.094009399 -12.62425137 4.1168623 90.88792419 -13.050706863 6.65013266 91.31617737 -12.43464279
		 6.61530161 93.60488129 -12.57010651 7.2651062 93.70825958 -12.22395039 7.30448246 91.4681015 -12.10752296
		 -0.097417332 98.36966705 -12.3732605 -1.7996552 98.39865875 -12.71785736 -1.7884624 100.28830719 -12.30899048
		 -0.13052621 100.26190948 -11.89608574 2.68099689 100.34972382 -12.52241898 2.74266338 98.47398376 -12.90901184
		 1.38013244 98.43019104 -12.69403839 1.35367787 100.31556702 -12.25536346 2.68250728 102.67552948 -11.96656036
		 1.32366896 102.61685944 -11.69128036 1.31055629 104.72505188 -11.16904831 2.67275405 104.78677368 -11.39241409
		 2.71532965 107.033531189 -10.65192795 1.32377362 107.02481842 -10.48911285 1.34938979 108.70309448 -9.80766869
		 2.73091125 108.65586853 -9.90846539 1.42521095 109.47896576 -8.75268173 2.80539489 109.73001099 -9.16496944
		 -1.66636002 110.5659256 -8.12345409 -1.63157034 110.54296112 -7.63576841 -0.091578677 110.47873688 -7.67519617
		 -0.13068976 110.47639465 -8.11103916 1.39776444 110.55696106 -8.11822128 1.42551553 110.50543976 -7.68267107
		 2.87880945 110.50790405 -7.657372 2.82744718 110.50025177 -8.1241312 -1.60897458 110.32003021 -7.29170847
		 -1.59735537 110.017578125 -7.092901707 -0.066457175 109.99381256 -7.14215136 -0.073194817 110.28586578 -7.35380793
		 1.46139109 110.28844452 -7.35294867 1.48102438 110.0016708374 -7.15276289 2.96449494 110.032096863 -7.1075387
		 2.92562032 110.31972504 -7.31813288 1.50414026 109.6417923 -7.020178318 1.52321851 109.23356628 -6.96021128
		 3.043698311 109.22795868 -6.92499304 3.0068795681 109.65735626 -6.97822428 -1.58971107 109.63384247 -6.96914721
		 -1.59376192 109.22248077 -6.92266035 -0.056367256 109.22866058 -6.95421362 -0.061119914 109.62319946 -7.0082030296
		 -3.45201874 98.34039307 -12.61881638 -4.80638933 98.30285645 -12.24206161 -4.73867464 100.1103363 -11.9498024
		 -3.38473487 100.19499969 -12.27457428 -3.42422009 102.50196075 -11.72373009 -4.7048316 102.43674469 -11.44211197
		 -4.64421844 104.5308609 -10.83118629 -3.43716168 104.58094788 -11.108078 -3.402565 106.80186462 -10.36268234
		 -3.33694983 108.41794586 -9.61116886 -4.60475302 106.70752716 -10.10684776 -4.54433155 108.30157471 -9.41798306
		 -4.44599915 109.45199585 -8.82554245 -3.26563072 109.50532532 -8.90766811 -4.35588264 110.3421936 -7.97617579
		 -4.35440493 110.43711853 -7.57540369 -3.13475585 110.46340179 -7.5544076 -3.16636515 110.373703 -7.98675108
		 -4.34005833 110.31359863 -7.28078508 -4.364223 110.0055847168 -7.047905445 -3.089260578 110.024864197 -7.036604404
		 -3.10223103 110.32582855 -7.24773073 -4.38540363 109.59651184 -6.91439962 -3.079470873 109.62722015 -6.91910791
		 -4.44955397 109.094596863 -6.86270666 -3.097897291 109.19904327 -6.87992907 5.26619816 100.44085693 -11.9985218
		 5.35274696 98.61594391 -12.30680084 3.91240621 98.52670288 -12.52049446 3.828686 100.37532043 -12.16873932
		 7.090793133 100.5772171 -11.61042786 7.15659714 98.76546478 -11.85949707 6.48135757 98.7193222 -12.1721611
		 6.41213369 100.54164124 -11.91082001 5.13174677 104.57743835 -10.88711548 5.20122576 102.61237335 -11.4758873
		 3.80696225 102.61897278 -11.62477303 3.75869441 104.64326477 -11.023080826 6.92328453 104.63082886 -10.62529373
		 7.022777081 102.70228577 -11.14884186 6.33870506 102.69347382 -11.42650795;
	setAttr ".vt[332:497]" 6.24594784 104.64350891 -10.85873795 5.0030722618 106.74428558 -10.14778137
		 3.74076748 106.82784271 -10.28297234 3.67617583 108.42692566 -9.56543732 4.89817762 108.33460999 -9.44208431
		 6.85981321 106.77848053 -9.92118073 6.14636087 106.81077576 -10.12598801 6.048388004 108.41876221 -9.45549202
		 6.76589489 108.38183594 -9.29874229 3.71893358 109.46593475 -8.91667461 4.86746359 109.38668823 -8.8493948
		 5.98170424 109.49411011 -8.89118958 6.68960047 109.44159698 -8.77893734 3.73615551 110.32483673 -8.085195541
		 3.80545878 110.44759369 -7.62980986 4.85868549 110.45317841 -7.63314104 4.83383656 110.27619934 -8.086100578
		 5.87840128 110.35703278 -8.12011051 5.89940405 110.46282959 -7.65805864 6.4865098 110.28092957 -7.71510077
		 6.53537941 110.31604004 -8.10155487 3.84609294 110.32847595 -7.29673052 3.87626004 110.060874939 -7.080925465
		 4.89846182 110.077812195 -7.081712246 4.87914658 110.33010101 -7.29107475 5.91743946 110.2888031 -7.31083918
		 5.97183037 110.038543701 -7.12038231 6.6651144 109.94630432 -7.22340918 6.58641481 110.18144226 -7.36248636
		 3.90973306 109.6947403 -6.94910574 3.94635224 109.23331451 -6.88939714 4.95700073 109.24035645 -6.86588621
		 4.91944361 109.73277283 -6.94404268 6.0044288635 109.69424438 -6.98200083 6.70731163 109.64144897 -7.09050703
		 6.081880569 109.13381195 -6.88555288 6.81359911 109.046585083 -6.97907019 -6.54724026 88.27372742 -11.67110062
		 -6.60392952 89.87158966 -11.8975296 -6.63807058 93.32868195 -12.18896484 -6.64449167 91.096946716 -12.042869568
		 -6.52102995 98.26857758 -11.88648033 -6.46125746 100.022537231 -11.68136978 -6.31676483 102.40007019 -11.24985695
		 -6.1589942 104.54259491 -10.68145752 -6.095175743 106.69522858 -9.98715782 -6.015747547 108.32499695 -9.40386391
		 -5.90459824 109.48659515 -8.726861 -5.82837009 110.41513062 -7.68822193 -5.77423859 110.46533203 -8.054207802
		 -5.91601229 109.9383316 -7.21955442 -5.84851599 110.23951721 -7.42464018 -6.10022449 108.97397614 -6.98853827
		 -5.97828102 109.56113434 -7.075416088 -0.18036078 102.5197525 -11.31268311 -0.22655123 104.59321594 -10.78713417
		 -0.18991108 106.83974457 -10.068941116 -0.1727414 108.53398895 -9.40972614 -0.16371097 109.67074585 -8.91390038
		 -1.86730731 102.49475098 -11.82149506 -1.94258201 104.50971222 -11.35028076 -1.8705492 106.93173981 -10.60887909
		 -1.81677091 108.70378113 -9.80698872 -1.73729551 109.79821777 -9.12188625 -4.88158989 95.71807098 -12.56807518
		 -6.59681892 95.62490082 -12.093971252 -3.47972465 95.88304138 -12.99821091 -1.87646437 95.86621857 -13.17150879
		 -0.037892636 95.71353149 -12.91862869 1.45742309 95.78986359 -13.2075119 2.80473876 95.83560181 -13.34566879
		 4.0020589828 95.82540131 -12.92716599 5.47817802 95.89742279 -12.65159512 6.48277664 95.98075104 -12.48159409
		 7.20453739 96.063858032 -12.13207054 -4.50537539 108.59540558 -6.92010927 -6.20190763 108.39326477 -7.028459072
		 -3.11847591 108.77130127 -6.91872263 -1.60245776 108.80702209 -6.96199465 -0.053392012 108.82701111 -6.97882032
		 1.54427338 108.81861877 -6.98709631 3.08416605 108.79481506 -6.95945311 3.98503804 108.76868439 -6.92078972
		 4.99124193 108.74589539 -6.88264513 6.14143372 108.57118225 -6.90835476 6.89016819 108.44920349 -6.99803972
		 3.64548755 106.95359802 14.96908188 3.7117363e-08 106.56562042 15.30317307 4.5182247e-07 103.14332581 14.67834282
		 4.2490344 103.69454956 14.58315277 -4.24903202 103.69454956 14.58315277 -3.64548755 106.95359802 14.96908188
		 8.16964054 107.78741455 14.44700623 9.11127472 104.62744904 14.019569397 -9.111269 104.62744904 14.019569397
		 -8.16963863 107.78741455 14.44700432 12.95059872 109.50875854 12.42117119 14.19695759 106.20791626 11.8002243
		 -14.19695187 106.20791626 11.80022049 -12.95059586 109.50875854 12.42117119 15.91901016 111.47157288 6.45998096
		 17.34634399 107.79872131 5.97719765 -17.34634018 107.79872131 5.97719383 -15.91900826 111.47157288 6.45998001
		 5.1201147e-07 99.9907608 13.93288422 4.63640261 100.71032715 13.96179581 -4.63639832 100.71032715 13.96179581
		 9.65947437 101.89307404 13.39958954 -9.65946388 101.89307404 13.39958382 14.72503948 103.32277679 11.044734001
		 -14.72502899 103.32278442 11.044730186 17.95936203 104.63847351 5.60656452 -17.95935249 104.63847351 5.60655689
		 -5.36725569 92.19267273 11.6855526 1.138903e-06 91.62550354 9.12380886 5.36726427 92.19267273 11.6855526
		 6.15021753 91.25805664 10.959095 2.62943196 90.76901245 7.74192858 -2.6297121 90.76901245 7.7419281
		 -6.150208 91.25805664 10.95909405 2.13541174 88.62692261 4.018855572 1.1491793e-06 89.27238464 4.34852505
		 -2.13540983 88.62692261 4.018854618 -5.18435574 94.91950226 12.66693115 1.4360572e-06 93.50476074 12.034605026
		 5.18436384 94.91950226 12.66693211 10.49315262 97.22177124 12.37842369 -10.49313545 97.22177124 12.37841797
		 15.20074081 98.81529999 10.020940781 -15.20072269 98.81529999 10.020931244 11.11323071 94.59680176 11.99875832
		 -11.11321163 94.59680176 11.99875641 11.64699173 93.032867432 12.052214622 -11.6469698 93.032859802 12.052209854
		 15.8506031 96.48419189 9.87489128 -15.85058212 96.48417664 9.87488079 16.25245285 94.38916016 9.55055428
		 -16.25242996 94.3891449 9.55054474 5.8645649 107.3037262 14.69966698 6.5970459 104.094459534 14.38940048
		 7.085570335 101.2734375 13.83026505 7.85339165 96.030273438 12.7924633 8.1545248 93.43177032 12.23689079
		 -5.8645649 107.3037262 14.69966698 -6.59704065 104.094459534 14.38940048 -7.085561752 101.2734375 13.83026314
		 -7.8533783 96.030265808 12.7924633 -8.15450859 93.43177032 12.23688507 8.895051 91.77949524 12.1563921
		 -8.89503384 91.77949524 12.15638924 18.53778267 99.39904785 5.079403877 -18.53776741 99.39904785 5.079394341
		 19.096559525 97.29558563 4.84646511 -19.096542358 97.29558563 4.8464551 16.33382988 107.11154175 9.31759834
		 16.71776009 104.061042786 8.67115211 17.11795998 99.22755432 7.96557999 17.81816101 97.08089447 7.90112066
		 -16.33382416 107.11154175 9.31759548 -16.71775055 104.061042786 8.67114544 -17.1179409 99.22755432 7.96557283
		 -17.81814194 97.08089447 7.90111065 10.61361027 108.587677 13.46641731 11.74006653 105.38358307 13.24350166
		 12.26851368 102.60477448 12.53342438 12.94091511 98.16783142 11.43271446;
	setAttr ".vt[498:663]" 13.62177181 95.62651062 11.12039948 14.10225201 93.84552002 11.0046024323
		 -10.61360455 108.587677 13.46641541 -11.74005699 105.38358307 13.24349976 -12.26850224 102.6047821 12.53341866
		 -12.9408989 98.16783142 11.43270874 -13.62174988 95.62650299 11.1203928 -14.10222912 93.84551239 11.0045928955
		 19.41031075 95.085006714 4.81378841 18.22029495 94.84679413 7.48807573 -18.22027588 94.84679413 7.48806524
		 -19.41029358 95.085006714 4.81377792 1.92792892 106.77899933 15.16241169 2.12162185 103.36909485 14.67590523
		 2.30723548 100.2674408 13.96318054 2.62652612 93.9850235 12.27839661 2.98806453 91.2879715 10.68442631
		 -1.92792881 106.77899933 15.16241169 -2.12162042 103.36909485 14.67590332 -2.30723381 100.2674408 13.96318054
		 -2.6265223 93.9850235 12.2783947 -2.98806167 91.28797913 10.68442535 3.69013119 91.052650452 8.88291454
		 -3.69012594 91.052650452 8.88291264 2.33099031 89.3862915 6.32149887 1.3967177e-06 90.31303406 6.56981039
		 -2.33098769 89.3862915 6.32149839 8.439668e-07 88.89783478 1.25598156 2.12723541 88.070213318 1.094624758
		 -2.12723351 88.070213318 1.094624519 1.5974385e-06 89.21408081 -2.40606523 2.33298087 88.14717865 -2.44369102
		 -2.33297801 88.14718628 -2.44369197 3.3674285e-06 90.36893463 -5.32112074 3.45741177 88.25162506 -4.60294819
		 -3.45740557 88.44610596 -4.60294867 -6.17953634 88.06539917 -7.41360521 -5.076974869 89.55356598 -8.21297741
		 5.076984882 89.55356598 -8.21297359 6.17954445 88.06539917 -7.41360235 -4.091829777 91.59425354 -9.69666386
		 4.1453777e-06 91.27446747 -9.034626961 4.091840267 91.58944702 -9.696661 -19.46242142 97.1504364 1.72944462
		 -19.75562286 94.91603088 1.88420033 19.75563622 94.91603088 1.88420987 19.46243668 97.1504364 1.72945452
		 -19.068305969 99.31494904 1.74104571 19.068321228 99.31494904 1.74105513 -18.48674393 96.082984924 -3.89069533
		 -18.68956947 93.95204163 -3.34032774 18.68958092 93.95204163 -3.34031892 18.48675346 96.082984924 -3.89068627
		 -18.2871685 98.35412598 -4.35948038 18.28717995 98.35412598 -4.35947227 -17.38353729 95.19376373 -6.082838535
		 -17.69861031 93.18425751 -5.18056345 17.69862175 93.18425751 -5.18055439 17.38354874 95.19376373 -6.082829475
		 -17.13725471 97.26000977 -7.095174789 17.13726616 97.26000977 -7.095166206 -15.12927914 93.52544403 -8.58782101
		 -15.33840275 91.58586121 -7.59973478 15.33841705 91.58586121 -7.59972525 15.12929058 93.52544403 -8.58781147
		 -14.70096779 95.5721817 -9.58439541 14.70098114 95.5721817 -9.58438683 -11.82459259 91.67941284 -9.94801235
		 -12.21921253 89.84357452 -8.82761097 12.21922684 89.84357452 -8.82760143 11.8246069 91.67941284 -9.94800377
		 -11.34931564 93.72584534 -10.83781815 11.34932709 93.72584534 -10.8378067 -8.43223667 90.39347839 -9.75607014
		 -9.22778034 88.65351868 -8.70585346 9.22779465 88.65351868 -8.70584583 8.43225098 90.39347839 -9.75606346
		 -7.65080452 92.585289 -10.6400013 7.65081596 92.585289 -10.63999557 -18.1013813 104.84334564 2.2163167
		 18.10139084 104.84334564 2.21632266 -17.21811867 108.11708069 2.36827421 17.21812439 108.11708069 2.36827874
		 -15.89142513 111.88443756 2.49087906 15.89142609 111.88443756 2.49088049 -17.0096569061 104.47911835 -4.21863079
		 17.0096626282 104.47911835 -4.21862555 -16.18134689 107.69509888 -4.13500357 16.18135262 107.69509888 -4.13499928
		 -14.23692703 111.50872803 -3.52878618 14.23692894 111.50870514 -3.52878523 -19.54924202 94.63851166 -0.66087538
		 -19.25686646 96.74998474 -0.98072225 -18.9331646 98.9801178 -1.20766926 -17.78141785 104.79132843 -1.059854269
		 -16.92218781 107.9878006 -1.022526979 19.54925728 94.63851166 -0.66086626 19.25688171 96.74998474 -0.98071319
		 18.93317795 98.9801178 -1.20766079 17.78142738 104.79132843 -1.059848666 16.92219162 107.9878006 -1.022522569
		 -15.084984779 110.6138382 9.86960983 15.084988594 110.6138382 9.86961079 -15.67479134 103.96581268 -7.19902182
		 15.67479801 103.96581268 -7.19901705 -14.49818707 107.41736603 -6.58874846 14.49819279 107.41736603 -6.58874512
		 -12.51437187 111.031661987 -5.51519442 12.51437283 111.031661987 -5.51519346 -13.32690907 103.21055603 -9.57395649
		 13.32691574 103.21055603 -9.57394981 -11.9946413 106.93816376 -8.17629147 11.99464703 106.93816376 -8.17629051
		 -10.76155663 110.67441559 -6.73172426 10.76155663 110.67441559 -6.7317214 -10.10805798 102.30555725 -10.64399719
		 10.1080637 102.30558014 -10.64399052 -9.19987774 106.42817688 -9.31931877 9.19988346 106.42817688 -9.31931686
		 -8.52526855 110.26288605 -7.6364522 8.52526855 110.26288605 -7.63645124 -6.78158665 101.62711334 -11.20049477
		 6.78159618 101.62711334 -11.20048904 -6.21767235 105.76483917 -9.73312473 6.21767902 105.76483917 -9.73312283
		 -5.74038839 109.95679474 -8.36235237 5.74038935 109.95679474 -8.36235142 -3.39103675 101.21396637 -11.52778625
		 3.39104629 101.21396637 -11.52778435 -3.13192153 105.37776184 -9.93659306 3.13192773 105.37776184 -9.93659115
		 -2.89669538 109.65718842 -8.43102264 2.896698 109.65718842 -8.43102169 4.4292683e-06 101.02822876 -11.63540649
		 2.8819286e-06 105.22467804 -10.030368805 1.4084535e-06 109.44970703 -8.24578571 -15.42289352 111.830513 -0.65016264
		 15.42289543 111.830513 -0.65016258 -4.96239614 97.74816132 13.39662552 -7.53381681 98.50943756 13.3815918
		 -10.13167572 99.33309174 12.90978432 -12.62096786 100.074951172 11.90987015 -14.89613628 100.76815796 10.37103271
		 -16.91213989 101.3477478 8.21999836 -18.219944 101.78000641 5.28613186 -18.66128349 101.92823029 2.028983593
		 -18.52918816 101.76753235 -1.14375138 -17.93817329 101.26074982 -4.30393124 -16.61832428 100.34429169 -7.40210009
		 -14.19270706 99.13457489 -9.86843395 -10.86310577 97.85321808 -11.29064941 -7.25908136 97.041809082 -11.73130035
		 7.25909233 97.041809082 -11.73129368 10.86311626 97.85321808 -11.29064369 14.1927166 99.13458252 -9.86842823
		 16.61833382 100.34429932 -7.40209389 17.93818092 101.26075745 -4.30392361 18.52920151 101.76754761 -1.1437428
		 18.66129303 101.92823792 2.028991222 18.21995544 101.78000641 5.28613949 16.91215515 101.3477478 8.22000599
		 14.89615345 100.76815796 10.37103939 12.62098408 100.074951172 11.90987587 10.13169003 99.33309937 12.90979004
		 7.53382683 98.50943756 13.3815918 4.96240234 97.74816132 13.39662552;
	setAttr ".vt[664:829]" 2.48002434 97.16490936 13.22000313 7.6556768e-07 96.86769104 13.11959457
		 -2.48002195 97.16490936 13.22000313 -3.58802629 96.27805328 -11.81167984 3.58803725 96.27805328 -11.81167793
		 4.7314265e-06 95.88868713 -11.73514938 3.3866303 106.97436523 13.74589539 1.77605748 106.82330322 13.93161774
		 1.97535634 103.43350983 13.46792603 3.97492576 103.73492432 13.37778854 -1.77605736 106.82330322 13.93161774
		 -1.97535634 103.43350983 13.46792603 2.8037372e-08 103.21959686 13.47146988 3.6200472e-08 106.62122345 14.06848526
		 8.53373146 104.63687897 12.85512161 7.64987946 107.77341461 13.26019478 5.49518394 107.31089783 13.48985863
		 6.19099951 104.11799622 13.19498825 -5.49518251 107.31089783 13.48985863 -6.19099045 104.11799622 13.19498253
		 -3.97492003 103.7349472 13.37778473 -3.38663006 106.97436523 13.74589539 13.16961479 106.17541504 10.83821583
		 12.016971588 109.4438324 11.42319107 9.90010834 108.55376434 12.3421936 10.9531517 105.37961578 12.14173126
		 -9.90010452 108.55376434 12.34218979 -10.95314026 105.37961578 12.14172554 -8.53372002 104.63689423 12.85511971
		 -7.64987803 107.77341461 13.26019287 2.17859221 100.36891174 12.79298401 4.36861515 100.78740692 12.78887939
		 -2.17859197 100.36891174 12.79298401 -9.1769472e-09 100.10371399 12.76584816 6.65157509 101.32913971 12.66861153
		 9.025986671 101.94249725 12.27785301 -6.6515646 101.32914734 12.6686058 -4.36860991 100.78740692 12.78887749
		 11.41602802 102.65414429 11.49087143 13.64371872 103.35134125 10.14466 -11.41601467 102.65414429 11.4908638
		 -9.025972366 101.94249725 12.2778492 15.070007324 107.018577576 8.63007355 15.95632935 107.65286255 5.63208485
		 15.42817402 104.03453064 8.012090683 16.5351181 104.54625702 5.26585722 -15.069996834 107.018577576 8.63006783
		 -13.16960335 106.17541504 10.83821106 -15.42816162 104.03453064 8.012084007 -13.64370346 103.35134125 10.14465237
		 4.6287369e-08 97.024261475 12.0018577576 -2.35946226 97.31252289 12.095243454 -2.51743221 94.30015564 11.22268391
		 3.8994699e-07 93.86258698 10.99798107 4.69248009 97.87648773 12.26169205 2.35946226 97.31252289 12.095243454
		 2.51743317 94.30015564 11.22268295 4.91878557 95.11225891 11.58325386 1.0335326e-06 94.58584595 4.023714066
		 1.94483781 93.92875671 3.71204901 2.16913438 94.66464996 5.83439445 8.2266178e-07 95.59737396 6.070572376
		 -1.94483519 93.92875671 3.71204853 -2.16913223 94.66466522 5.83439398 -3.038440228 91.70225525 10.15502739
		 1.3870512e-06 92.058685303 8.68025494 5.14885378 92.5839386 10.66493702 2.89139938 91.81738281 9.74806881
		 9.43788242 99.42933655 11.82699013 7.062664032 98.61798859 12.25374985 7.37050533 96.17049408 11.70140934
		 9.77620983 97.32297516 11.3209219 -4.69247389 97.87648773 12.26168823 -7.062651157 98.61798859 12.25374413
		 -7.37049103 96.17049408 11.70140362 -4.91877699 95.11225891 11.58325386 13.79355621 100.82720947 9.50395966
		 11.71684074 100.16120911 10.91113281 12.024185181 98.23152924 10.44824219 14.095546722 98.83267975 9.1544075
		 -9.43786716 99.42933655 11.8269825 -11.71682167 100.16122437 10.91112518 -12.024162292 98.23152161 10.44823551
		 -9.77619171 97.32297516 11.32091522 7.71889305 93.55638885 11.16908264 10.40453911 94.62503052 10.94694805
		 -7.71887684 93.55638885 11.16908073 -5.1488452 92.5839386 10.66493702 12.69122887 95.62828064 10.14176273
		 14.7247057 96.46957397 9.0089235306 -12.69120312 95.62827301 10.14175415 -10.40451908 94.62503052 10.94694233
		 13.1523695 93.82286072 10.033961296 15.10320377 94.39071655 8.70503235 -13.15234375 93.82285309 10.033951759
		 -10.93887615 93.011688232 11.00074386597 8.467453 91.8861084 11.10061455 10.93889618 93.011695862 11.00074863434
		 -8.46743584 91.8861084 11.10060978 5.93131208 91.67722321 9.98744106 -5.93130302 91.67722321 9.98744106
		 16.78081703 101.72145081 4.94076061 15.61380386 101.35388947 7.56780815 15.82072544 99.19306946 7.30961418
		 17.089284897 99.32168579 4.7357769 -13.79354095 100.82720947 9.50394917 -15.6137867 101.35388947 7.56779861
		 -15.82070923 99.19306946 7.30960464 -14.095527649 98.83267212 9.15439892 16.4896698 97.029258728 7.24892044
		 17.61911201 97.21320343 4.52964354 -16.48964882 97.029258728 7.2489109 -14.72468376 96.46956635 9.0089139938
		 -15.95632458 107.65284729 5.63207817 -16.53510666 104.54625702 5.26585054 -17.089269638 99.32168579 4.73576736
		 -16.78080177 101.72145081 4.94075203 -17.61909294 97.21320343 4.529634 -12.016970634 109.4438324 11.42319107
		 -15.10317993 94.39070892 8.70502281 16.8718853 94.8288269 6.86267519 17.9226532 95.030532837 4.50288105
		 -17.92263603 95.030532837 4.50287151 -16.87186432 94.8288269 6.86266565 3.56731629 91.61855316 8.047113419
		 -3.74874401 91.53905487 8.3939991 2.50799608 91.41851807 7.087393284 -2.63582492 91.3900528 7.35904312
		 1.95684707 93.39858246 1.065084815 9.5791381e-07 94.24359894 1.21347308 -1.9568454 93.39858246 1.065084696
		 2.217489 93.45141602 -2.065968275 2.6868217e-06 94.53599548 -2.21776032 -2.33021355 93.45140076 -2.25980783
		 3.35975647 89.14920807 -3.94341683 3.3913373e-06 90.86542511 -4.91708803 -3.53052378 89.084877014 -4.23272753
		 -5.98583221 88.64335632 -6.52778482 -4.92382431 90.1005249 -7.26904011 4.92383432 90.095733643 -7.26903772
		 5.98584175 88.64335632 -6.52778149 -3.94615936 91.96379852 -8.62960625 4.532149e-06 91.73868561 -8.021552086
		 3.94617033 91.94476318 -8.62960434 -18.21982002 94.85284424 1.87775278 -17.93654633 97.069732666 1.72419047
		 18.21983528 94.85284424 1.87776208 17.93655968 97.069732666 1.7241993 -17.5615387 99.22322845 1.72083366
		 17.56155396 99.22322845 1.72084212 -18.029811859 94.59973907 -0.41624737 -17.74582481 96.7026062 -0.73319453
		 -17.035762787 96.089012146 -3.40410042 -17.23610687 93.95791626 -2.86552477 18.029827118 94.59973907 -0.41623864
		 17.74583817 96.7026062 -0.73318595 -17.43527031 98.90939331 -0.97049886 -16.84391403 98.32212067 -3.86402559
		 17.43528366 98.90939331 -0.97049075 -16.035421371 95.26448822 -5.39613676 -16.34225845 93.25299835 -4.53241491
		 17.23612022 93.95791626 -2.86551642 17.035774231 96.089012146 -3.40409207 16.3422699 93.25299835 -4.53240776
		 16.035434723 95.26448822 -5.3961277 -15.81311989 97.27738953 -6.33730268;
	setAttr ".vt[830:995]" 16.84392548 98.32212067 -3.86401725 15.81313133 97.27738953 -6.33729506
		 -14.0052785873 93.66934967 -7.66757202 -14.20717144 91.73964691 -6.74201155 14.20718384 91.73964691 -6.74200201
		 14.0052900314 93.66934967 -7.66756392 -13.63418388 95.64126587 -8.5670681 13.63419533 95.64126587 -8.56705952
		 -11.062391281 91.89295959 -8.86490536 -11.42649841 90.079299927 -7.8281846 11.42650986 90.079299927 -7.82817745
		 11.062402725 91.89295959 -8.86489773 -10.64134312 93.85369873 -9.67350292 10.64135551 93.85369873 -9.67349625
		 -8.03811264 90.66744995 -8.67715454 -8.78821754 88.96337891 -7.69828749 8.78823185 88.96337891 -7.69828272
		 8.038127899 90.66744995 -8.67714977 -7.28390312 92.7842865 -9.48514652 7.28391647 92.7842865 -9.4851408
		 -17.1778717 101.82139587 1.99035764 17.17788506 101.82139587 1.99036503 -15.83224106 107.95058441 2.33875012
		 -16.65696907 104.70843506 2.18376064 16.65698051 104.70843506 2.1837678 15.83224964 107.95059204 2.33875585
		 -14.60822773 111.29594421 6.094134808 -14.58416176 111.69642639 2.45688915 14.60822964 111.29594421 6.094136238
		 14.58416367 111.69642639 2.45689082 -17.060014725 101.64305878 -0.9162693 -16.52307701 101.14339447 -3.81327534
		 17.060026169 101.64305878 -0.91626191 -16.36621666 104.63343811 -0.82722777 -15.57555389 107.79664612 -0.76658648
		 -14.92503357 107.46160126 -3.59977412 -15.66609097 104.30276489 -3.71781778 16.36622429 104.63343811 -0.82722133
		 15.57556057 107.79665375 -0.7665801 16.52308846 101.14339447 -3.81326747 15.66609955 104.30276489 -3.71781111
		 14.92504311 107.46160889 -3.59976697 -13.89842224 110.48480225 9.16197491 13.89842319 110.48480225 9.16197586
		 -15.34035397 100.25504303 -6.60931587 15.34036541 100.25504303 -6.60930777 -13.43799973 107.15123749 -5.8111949
		 -14.48608303 103.77942657 -6.40542173 14.48609161 103.7794342 -6.40541458 13.43800735 107.15124512 -5.81118727
		 -11.5908432 110.73168945 -4.78355074 -13.11567688 111.23265839 -2.99806023 11.59084415 110.73168945 -4.78354931
		 13.11568069 111.23265839 -2.9980588 -13.19016457 99.08240509 -8.80510044 13.19017601 99.08240509 -8.80509281
		 -11.20372963 106.67531586 -7.22652006 -12.41701221 103.039848328 -8.52577591 12.4170208 103.039848328 -8.52576923
		 11.20373821 106.67532349 -7.22651434 -10.041812897 110.38424683 -5.86390448 10.041812897 110.38424683 -5.86390448
		 -10.19899082 97.8411026 -10.084476471 10.19900131 97.8411026 -10.084468842 -8.66031456 106.19239044 -8.2595911
		 -9.50862694 102.15947723 -9.48216152 9.50863743 102.15947723 -9.4821558 8.6603241 106.19239807 -8.25958633
		 -8.014027596 110.00074005127 -6.68114042 8.014027596 110.00074005127 -6.68114042
		 -6.8757329 97.079727173 -10.49104881 6.8757453 97.079727173 -10.491045 -5.88923502 105.55215454 -8.62950516
		 -6.41537571 101.49523926 -10.00020027161 6.41538715 101.49523926 -10.00019359589
		 5.88924599 105.55215454 -8.62950039 -5.44033194 109.72842407 -7.34215403 5.44033241 109.72842407 -7.34215403
		 -2.98318148 105.16207886 -8.82240582 -3.21553278 101.091743469 -10.3085804 3.21554565 101.091743469 -10.30857754
		 2.98319387 105.16207886 -8.82240391 -2.77239513 109.43585968 -7.3942132 2.77239776 109.43585968 -7.3942132
		 6.1852561e-06 105.0024719238 -8.91357708 6.0855896e-06 100.91262054 -10.40951538
		 1.3638875e-06 109.21929932 -7.21657324 -14.17914963 111.60863495 -0.39695105 14.17915154 111.60863495 -0.39694971
		 -3.41901231 96.3781662 -10.5743866 3.41902471 96.3781662 -10.57438087 5.5355117e-06 96.021148682 -10.50806427
		 4.65670395 89.25165558 -5.4869113 4.80282354 88.50935364 -6.28157234 3.033335447 89.27656555 -7.04837656
		 2.44421506 91.45947266 -9.43007565 2.14286137 96.12123108 -11.78085518 2.025212765 101.13916016 -11.57113266
		 1.87046039 105.31610107 -9.97436333 1.72997522 109.57362366 -8.35641289 1.6557405 109.34863281 -7.32266378
		 1.78163493 105.097801208 -8.85912704 1.9203999 101.019607544 -10.34923172 2.042000771 96.234375 -10.5476799
		 2.35749793 91.86148071 -8.38480091 2.94223213 89.88764954 -6.19207907 -4.65669632 89.25166321 -5.48691273
		 -4.80281496 88.50935364 -6.28157425 -3.033327341 89.27658081 -7.048377514 -2.444206 91.46868134 -9.4300766
		 -2.14285159 96.12123108 -11.78085518 -2.025203466 101.13913727 -11.57113647 -1.87045443 105.31610107 -9.97436428
		 -1.7299726 109.57362366 -8.35641575 -1.65573716 109.34863281 -7.32266378 -1.78162205 105.09778595 -8.859128
		 -1.92038786 101.019607544 -10.34923553 -2.041989565 96.234375 -10.54768372 -2.35748792 91.88713074 -8.38480282
		 -2.94222331 89.88764954 -6.19208002 -5.57607222 92.3186264 -9.047252655 -5.10695362 96.72063446 -10.53387642
		 -4.77761841 101.28871155 -10.15818596 -4.4013052 105.35241699 -8.72827911 -4.0742836 109.5786438 -7.36880827
		 -4.28434801 109.80338287 -8.39751339 -4.63769531 105.56665039 -9.83730507 -5.046004295 101.41561127 -11.36814117
		 -5.38039541 96.65086365 -11.77259541 -5.82951117 92.068954468 -10.15712738 -6.71504021 89.85330963 -8.96607685
		 -7.66787577 88.24645233 -8.044313431 -7.35434675 88.71887207 -7.099104404 -6.44448376 90.27803802 -7.9562993
		 5.57608461 92.31450653 -9.04724884 5.1069684 96.72063446 -10.5338707 4.77763128 101.28871155 -10.15818024
		 4.4013176 105.35241699 -8.72827625 4.074286461 109.5786438 -7.36880827 4.28435135 109.80338287 -8.39751148
		 4.63770103 105.56665039 -9.83730221 5.046014309 101.41561127 -11.36813831 5.38040638 96.65086365 -11.77259254
		 5.82952309 92.068954468 -10.15712452 6.71505165 89.85330963 -8.96607304 7.66788673 88.24645233 -8.044308662
		 7.35435867 88.71887207 -7.099100113 6.44449568 90.2723999 -7.95629549 -10.029346466 89.47923279 -7.75956583
		 -10.63476563 89.21269989 -8.76330471 -10.027501106 90.99768829 -9.84648323 -9.38967037 93.12121582 -10.73314667
		 -8.95353127 97.42311096 -11.52454376 -8.34490299 101.94589233 -10.93921471 -7.61872339 106.076461792 -9.53879166
		 -7.048482418 110.10057068 -8.0213871 -6.64923096 109.85635376 -7.03166914 -7.19113016 105.85290527 -8.45579338
		 -7.86922121 101.80734253 -9.75699806 -8.4384861 97.43754578 -10.3003273 -8.86278248 93.28679657 -9.57387733
		 -9.46060371 91.24330139 -8.76561451 10.029361725 89.47923279 -7.75955963 10.63477802 89.21269989 -8.76329613
		 10.027513504 90.99768829 -9.8464756 9.38968372 93.12121582 -10.73313904;
	setAttr ".vt[996:1161]" 8.95354176 97.42312622 -11.52453995 8.34491158 101.94589996 -10.93920898
		 7.61873055 106.076461792 -9.5387907 7.048483372 110.10058594 -8.0213871 6.64923096 109.85635376 -7.031668186
		 7.1911397 105.85290527 -8.45578766 7.86923313 101.80734253 -9.75699234 8.4384985 97.43754578 -10.30031586
		 8.86279678 93.28679657 -9.57386971 9.46061707 91.24330139 -8.76560688 -12.8847723 90.94897461 -7.25971746
		 -13.85483074 90.75616455 -8.18495274 -13.55762863 92.64634705 -9.23610592 -13.10648346 94.69290924 -10.18175507
		 -12.60836411 98.52439117 -10.54615021 -11.79424572 102.77953339 -10.083763123 -10.6637373 106.69528198 -8.72083092
		 -9.69633389 110.47839355 -7.16270018 -9.075936317 110.20156097 -6.25320911 -9.99254608 106.44530487 -7.71867895
		 -11.032258034 102.6205368 -8.98144722 -11.76697063 98.4912796 -9.41476727 -12.21047115 94.78995514 -9.094392776
		 -12.60574341 92.8234024 -8.23824787 12.88478565 90.94897461 -7.25970888 13.85484409 90.75616455 -8.18494415
		 13.55764198 92.64634705 -9.23609829 13.10649681 94.69290924 -10.18174839 12.60837364 98.52439117 -10.54614258
		 11.79425335 102.77953339 -10.083759308 10.66374111 106.69528198 -8.72082901 9.69633484 110.47839355 -7.16269922
		 9.075936317 110.20156097 -6.25320864 9.99255562 106.4453125 -7.71867418 11.032266617 102.6205368 -8.98144054
		 11.76698399 98.4912796 -9.41475964 12.2104826 94.78995514 -9.094384193 12.6057539 92.8234024 -8.23824024
		 -15.21947861 92.4591217 -5.69057512 -16.45714188 92.34571075 -6.44852781 -16.19826126 94.31861115 -7.39588404
		 -15.85781193 96.37477112 -8.40013599 -15.34611034 99.70992279 -8.69528961 -14.44416904 103.56984711 -8.44439888
		 -13.18563461 107.16611481 -7.4212122 -11.59532642 110.84433746 -6.15309572 -10.77864552 110.5495224 -5.35004663
		 -12.26663399 106.90167999 -6.55335379 -13.40151882 103.3916626 -7.51728964 -14.21245193 99.64013672 -7.76062441
		 -14.66871452 96.41927338 -7.50623083 -14.9681015 94.42774963 -6.58678389 15.21949005 92.4591217 -5.69056654
		 16.45715523 92.34571075 -6.44851828 16.19827461 94.31861115 -7.39587593 15.85782337 96.37477112 -8.40012741
		 15.34611988 99.70993042 -8.69528198 14.44417667 103.56984711 -8.44439411 13.18563843 107.16611481 -7.42121077
		 11.59532642 110.84433746 -6.15309381 10.77864552 110.5495224 -5.35004473 12.26663971 106.90168762 -6.55334806
		 13.4015274 103.39167023 -7.51728201 14.21246338 99.64013672 -7.76061678 14.66872787 96.41927338 -7.50622177
		 14.96811295 94.42774963 -6.58677483 -16.74394226 93.57093048 -3.77993536 -18.14375114 93.53053284 -4.34980488
		 -17.87865067 95.59476471 -5.09317255 -17.65255356 97.75338745 -5.86008978 -17.21062469 100.75753784 -6.0034785271
		 -16.27612686 104.19736481 -5.85386753 -15.2576561 107.54267883 -5.48139429 -13.29172802 111.24694061 -4.61875582
		 -12.27896118 110.9577713 -3.97778416 -14.10895157 107.29129028 -4.81319571 -15.017613411 104.0154953 -5.19240808
		 -15.87127304 100.65564728 -5.34711027 -16.27526474 97.74854279 -5.22072458 -16.4845829 95.63632202 -4.49684286
		 16.7439537 93.57093048 -3.77992654 18.14376259 93.53053284 -4.34979582 17.87866211 95.59476471 -5.09316349
		 17.65256691 97.75338745 -5.8600812 17.21063423 100.75754547 -6.0034713745 16.27613258 104.19736481 -5.85386229
		 15.25766277 107.54267883 -5.48138952 13.29172897 111.24694061 -4.61875486 12.278965 110.9577713 -3.9777813
		 14.1089592 107.29129791 -4.81318855 15.017621994 104.01550293 -5.19239998 15.87128448 100.65564728 -5.34710312
		 16.27527618 97.74854279 -5.22071934 16.48459625 95.63632202 -4.4968338 6.64556503 90.85160828 13.30457783
		 4.87961912 90.35891724 14.45718765 5.035704136 87.73587799 14.2048912 3.46747231 87.10137939 15.54754162
		 3.45827746 90.11651611 15.43963242 1.12672102 87.11920929 16.30623245 1.14198756 90.12511444 15.75014973
		 -1.3288089 87.13702393 16.3235321 -1.070047379 90.20953369 15.73521805 -3.78623676 87.23784637 15.28091526
		 -3.74847245 90.37870026 15.23078537 -5.65058327 90.79553223 14.26610947 -5.66460085 87.96987915 13.94560146
		 -6.50446892 88.37465668 13.1073494 -6.59664488 91.16147614 13.50205994 3.40586925 93.13249207 15.52828979
		 1.15121806 93.11625671 15.64470387 -1.010150552 93.18524933 15.61904812 -3.64438558 93.37335205 15.40263844
		 -5.36869192 93.71614075 14.6601944 4.83211327 93.27204895 14.76281929 6.34477568 93.64009094 13.90527439
		 1.15530741 96.68145752 15.70632839 -0.90319222 96.75086212 15.66413975 3.34791827 96.81581116 15.72142506
		 -3.36777234 96.90885162 15.72121525 1.24142444 100.50067139 15.90380669 -0.82787418 100.57021332 15.86932182
		 3.41469193 100.63479614 15.90413952 -3.19126916 100.74656677 15.94579697 1.27299285 106.046043396 15.8472805
		 -0.82590175 106.046401978 15.83418751 3.42069435 106.042663574 15.71087074 -3.20909786 106.11455536 15.74740314
		 1.28954077 107.72084808 15.025341034 -0.85993958 107.69902802 14.97442055 3.46243 107.81489563 14.92414474
		 -3.22927094 107.79769135 14.96537399 1.34014225 107.59229279 13.78734779 -0.86818916 107.56333923 13.8021946
		 3.50931692 107.69902802 13.68517303 -3.20181894 107.76171875 13.77464485 1.30876064 106.45270538 13.069606781
		 -0.86389464 106.46791077 13.098491669 3.56946516 106.35171509 12.92190266 -3.32897639 106.39823151 12.93258286
		 -3.25788116 107.16201019 13.24350262 -0.8641504 107.076713562 13.37046432 1.321491 107.086463928 13.34237671
		 3.53259468 107.10084534 13.19772339 -3.19872403 107.99489594 14.39775658 -0.85813642 107.82788849 14.43029404
		 1.30520678 107.8757019 14.44684601 3.466434 107.99559784 14.33287621 -3.13235521 103.39147186 15.96470547
		 -0.77596325 103.25808716 15.94454956 1.26810229 103.24784851 15.97165108 3.42646027 103.3343277 15.91277695
		 -3.24666309 99.063484192 15.86561012 -0.86080378 98.905159 15.76422405 1.20398808 98.83546448 15.80541706
		 3.38536286 98.9858017 15.83257484 -3.49826145 95.2395401 15.56670856 -0.95326495 95.067687988 15.62522602
		 1.15333152 94.9982605 15.66316605 3.37489557 95.077072144 15.61339092 -5.49301672 92.37355804 14.46822453
		 -3.69009018 91.99729156 15.31653118 -1.035707355 91.81719971 15.64453316 1.14573741 91.74094391 15.66342545
		 3.42517424 91.74676514 15.47123718 4.86213875 91.91836548 14.61457253;
	setAttr ".vt[1162:1327]" 6.51421452 92.2349472 13.61076164 6.69420576 89.77363586 13.16242027
		 4.95872355 88.9380188 14.32751083 3.47079039 88.59820557 15.51172638 1.1246165 88.59843445 15.94713593
		 -1.18771398 88.64813995 15.94299221 -3.76630473 88.79634094 15.25337982 -5.67810106 89.37140656 14.13043022
		 -6.68284988 89.83001709 13.27892685 -6.43252277 92.73313141 13.78290367 -6.2618742 94.022727966 14.074790001
		 -4.74369574 87.64782715 14.42562103 -4.71121359 89.12921143 14.45333195 -4.71855211 90.61808014 14.54787445
		 -4.62932634 92.21251678 14.73334885 -4.54800892 93.57016754 14.89020348 -6.33824968 88.18109894 13.55952072
		 -6.4174161 89.63743591 13.70552444 -6.32507896 91.016059875 13.87666607 -6.15406132 92.59252167 14.12452888
		 -5.98516369 93.90210724 14.36254787 -2.44879341 90.29921722 15.80008602 -2.40441823 91.90587616 15.74776077
		 -2.35305476 93.27237701 15.74920464 -2.23714089 95.1457901 15.7608757 -2.14029121 96.82372284 15.80620003
		 -2.057815552 98.98118591 15.87721539 -2.014383078 100.6572113 15.95130634 -1.95996308 103.32585907 15.9904213
		 -2.023697138 106.087280273 15.81568146 -2.050261736 107.75773621 14.97756767 -2.033518791 107.92372894 14.41339302
		 -2.040617228 107.66608429 13.78619766 -2.066458225 107.1247406 13.29845238 -2.10228443 106.4354248 13.009147644
		 -0.12700407 87.17780304 16.24522972 -0.054041564 88.60692596 15.8555994 0.014989457 90.15931702 15.64774418
		 0.034941543 91.77565765 15.5370636 0.051434111 93.15074158 15.49627209 0.082189307 95.035720825 15.50674343
		 0.10874218 96.7209549 15.56642437 0.15356746 98.87559509 15.69770432 0.18798013 100.53876495 15.82486248
		 0.2269088 103.25276947 15.91868401 0.2039306 106.035247803 15.79846668 0.19591878 107.63774109 14.94179153
		 0.20408122 107.77972412 14.44399548 0.21537305 107.54346466 13.81947613 0.20810829 107.062026978 13.38717556
		 0.20199555 106.44467926 13.12029266 2.31752205 87.11680603 15.92976475 2.37033749 88.62734985 15.99152374
		 2.34738827 90.13240051 15.81398392 2.31897807 91.7442627 15.75025368 2.30412769 93.12120056 15.74831009
		 2.28372526 95.033943176 15.75883484 2.26828194 96.7454071 15.80520821 2.31080556 98.90866852 15.88156605
		 2.34471416 100.56704712 15.95574093 2.36508989 103.29293823 15.99506569 2.36462283 106.053421021 15.81401539
		 2.39234233 107.76759338 14.97314644 2.40143323 107.94869995 14.38813972 2.43988323 107.66070557 13.72476578
		 2.44265342 107.10294342 13.25359726 2.45554304 106.40551758 12.98436356 -2.6140666 87.061378479 16.1591053
		 -2.53410268 88.6872406 15.96448994 4.64484787 95.26938629 15.059968948 4.56259823 97.009765625 15.29481506
		 4.48374367 99.083435059 15.54951477 4.50132704 100.69455719 15.68941975 -3.15904307 102.20477295 15.97413921
		 -1.98413014 102.128479 15.98609161 -0.79886323 102.052055359 15.91986752 0.20928001 102.03490448 15.88797474
		 1.25561976 102.015182495 15.95199585 2.35622025 102.069847107 15.99470997 3.42256856 102.12310028 15.93057251
		 -3.17586994 104.87174225 15.89696026 -1.99530351 104.82717133 15.95759487 -0.80176497 104.77294159 15.94351196
		 0.21390885 104.76434326 15.91535473 1.26948309 104.76815796 15.96210194 2.367522 104.79364014 15.95576859
		 3.42710781 104.8061142 15.84663486 -3.22326589 107.13706207 15.45526505 -2.038918018 107.10290527 15.48820686
		 -0.8390736 107.072822571 15.52829742 0.1964135 107.031738281 15.49099731 1.27754426 107.07460022 15.54858112
		 2.38686872 107.09287262 15.48898697 3.45384431 107.11634827 15.42351723 4.47931623 102.10946655 15.74422741
		 4.47588158 106.028190613 15.50143051 4.50600433 107.12958527 15.3064127 4.50554085 107.84243774 14.85870743
		 4.4811306 107.96868896 14.28307343 4.50641108 107.640625 13.65608215 4.58112192 107.044807434 13.17852974
		 4.62549353 106.32115936 12.88810539 4.48267603 103.32144928 15.72861004 4.48235321 104.79165649 15.63382053
		 6.14044094 95.59596252 14.35720253 6.038475037 97.29447937 14.68764114 6.00011396408 99.27485657 14.97149372
		 6.042295456 100.81622314 15.08506012 6.026335239 102.19304657 15.1651535 5.95241547 103.35557556 15.3396492
		 5.88852119 104.70496368 15.43644142 5.80985928 105.97879028 15.50066662 5.80324554 107.15678406 15.31031418
		 5.77413559 107.71376801 14.86373806 5.81030655 107.73238373 14.27845955 5.8235836 107.43188477 13.73539925
		 5.85596561 106.90215302 13.2891655 5.86010361 106.25123596 12.95121861 -4.37570715 95.34558868 15.15410519
		 -4.27076054 97.013565063 15.37536716 -4.1618166 99.14836121 15.61813259 -4.078360081 100.81079102 15.75636578
		 -4.014225006 102.23433685 15.80178833 -3.9926672 103.40570068 15.78228664 -3.95986867 104.85987854 15.70013046
		 -3.94808817 106.082206726 15.55819321 -3.95277119 107.11665344 15.32932377 -3.93677759 107.76766968 14.94746208
		 -3.91582203 107.99693298 14.36458874 -3.88134408 107.74671173 13.74431419 -3.89917088 107.16521454 13.23389816
		 -3.94905519 106.38959503 12.90590668 -5.18996143 95.40820313 14.93390751 -5.027002811 97.11984253 15.20551777
		 -5.74332714 95.49172974 14.69662666 -6.12321663 95.62350464 14.38532639 -5.61309719 97.24066925 15.00015258789
		 -6.037582397 97.38002014 14.69883156 -4.84865808 99.17352295 15.50557899 -5.50810909 99.21239471 15.30484009
		 -5.9764843 99.27313995 14.99689865 -4.80385017 100.80016327 15.66588116 -5.42498589 100.81637573 15.51458168
		 -5.94334221 100.87367249 15.20789814 -4.75286436 102.22737885 15.72961521 -5.36478472 102.21078491 15.62337112
		 -5.93603086 102.20355225 15.31472492 -4.68188143 103.3897171 15.7197113 -4.61254501 104.84208679 15.62664413
		 -5.31927252 103.37252808 15.66139603 -5.89739037 103.37987518 15.40052509 -5.23131752 104.83621216 15.64141273
		 -5.82830238 104.82698059 15.48814774 -4.58950329 106.043792725 15.50270176 -5.18609953 106.032363892 15.56416702
		 -5.76880074 106.038772583 15.51812935 -4.53057623 107.10837555 15.31473255 -5.13584709 107.10977173 15.38453388
		 -5.75372648 107.12213135 15.34944153 -4.50188112 107.76293945 14.95689201 -5.13592672 107.76351166 14.98635292
		 -5.7688508 107.68077087 14.9323349 -4.5274725 107.97175598 14.34792709 -5.13145351 107.91921234 14.32085419
		 -5.78032827 107.75079346 14.27342224 -4.5384531 107.71409607 13.74803162;
	setAttr ".vt[1328:1493]" -5.17922735 107.65046692 13.76525211 -5.80733681 107.46398163 13.76161671
		 -4.57412529 107.12939453 13.23128033 -5.26214743 107.086860657 13.26700306 -5.87101173 106.96982574 13.34636497
		 -4.58829737 106.35253143 12.89147282 -5.31389809 106.28690338 12.89775658 -5.93758726 106.21287537 12.96086216
		 4.25713778 87.39146423 14.82080555 4.19737434 88.7694397 14.84808064 4.1571908 90.2396698 14.88176632
		 4.140522 91.83791351 14.9849987 4.11620712 93.20787048 15.0838871 4.015704632 95.17897797 15.29424
		 3.96636868 96.9180603 15.47655964 3.94684315 99.037834167 15.66530991 3.97115946 100.66672516 15.77071381
		 3.96400452 102.11623383 15.81049156 3.96697903 103.32675171 15.79035568 3.96575046 104.7959671 15.70419693
		 3.95871139 106.02885437 15.56379223 3.99299359 107.10782623 15.32694244 4.00066804886 107.81930542 14.88337326
		 3.99065924 107.99119568 14.3062048 4.024477482 107.67707062 13.66360474 4.074147224 107.075874329 13.18094254
		 4.11480665 106.33809662 12.89881516 5.95102739 89.27728271 14.020572662 5.86545753 90.55717468 14.16160583
		 5.75227261 92.043449402 14.33574867 5.63219452 93.423172 14.5269165 5.40605021 95.40441132 14.858634
		 5.30091333 97.12767792 15.12611103 5.24379587 99.15895081 15.41176033 5.28051329 100.74105835 15.5639143
		 5.26321411 102.13973236 15.65199184 5.20396805 103.33396149 15.68572617 5.15213013 104.75324249 15.64624596
		 5.099647522 106.010772705 15.5569582 5.11118078 107.1648941 15.36319351 5.10167217 107.83099365 14.89048958
		 5.10942125 107.91365814 14.27092743 5.12683535 107.57621002 13.66641235 5.17971373 106.9979248 13.19909
		 5.20334578 106.29911041 12.89460754 6.0091176033 88.015823364 13.74718857 6.62904263 88.66513062 13.046237946
		 4.092450142 87.39774323 14.62091064 4.03744173 88.78038025 14.64391899 3.33620787 88.59151459 15.29013443
		 3.33382511 87.10128021 15.33058357 2.2538774 87.10627747 15.68075943 2.31720257 88.60861969 15.73836994
		 1.127563 88.55916595 15.69079494 1.11638927 87.074333191 16.052965164 -0.12893355 87.11318207 15.99457073
		 -0.055181243 88.55760193 15.60098648 -1.19660366 88.60421753 15.68754959 -1.33046198 87.081008911 16.070972443
		 -4.60616922 87.66941071 14.20935345 -4.57985067 89.15589905 14.22991562 -5.56384468 89.4095459 13.89859772
		 -5.54408884 88.013458252 13.71787739 -6.15259552 88.23149109 13.3982935 -6.22767401 89.67610931 13.5302124
		 -6.45671272 89.86883545 13.15596008 -6.26873636 88.43093872 13.0039949417 1.1695348 91.73200226 15.4053297
		 2.29547548 91.74086761 15.49199772 2.28991508 93.12379456 15.48936653 1.17910707 93.11522675 15.38686466
		 -1.058418512 91.80860138 15.38632679 0.036395255 91.76478577 15.27794933 0.053998899 93.14870453 15.23694706
		 -1.0366081 93.18444824 15.36105442 -3.57688403 92.0047302246 15.083314896 -2.37089086 91.90386963 15.49059963
		 -2.33198237 93.27600098 15.49074173 -3.54632163 93.3842392 15.16279316 -5.39050627 92.39649963 14.2311058
		 -4.51946592 92.23134613 14.49917221 -4.446486 93.59204865 14.65255928 -5.27214956 93.74343109 14.42103958
		 3.31623602 91.7509613 15.23591709 4.0058884621 91.85105896 14.76372528 3.99469066 93.22412109 14.85534859
		 3.31134367 93.14078522 15.28692436 4.76225519 91.93978882 14.376194 5.61748981 92.063438416 14.11508179
		 5.50559139 93.44714355 14.30184555 4.74010611 93.29692078 14.52162075 -0.98086905 95.072685242 15.36740208
		 0.086151861 95.040542603 15.24747086 0.11358912 96.73178864 15.30734921 -0.92862701 96.76114655 15.40624714
		 1.18257904 95.0027389526 15.40551186 2.27714014 95.040466309 15.49965191 2.26766658 96.75538635 15.54605484
		 1.18263507 96.69081879 15.448596 -3.31080866 96.92473602 15.46870232 -3.42007589 95.25393677 15.31984711
		 -2.22950125 95.15374756 15.50176334 -2.14370561 96.83486176 15.54711533 -0.88097864 98.9196167 15.50606632
		 0.15863007 98.89131165 15.43888283 0.19256684 100.55245972 15.56591892 -0.84262919 100.58286285 15.61070538
		 1.22615802 98.84873962 15.54736042 2.31174445 98.9203186 15.62248325 2.34403658 100.57654572 15.6965704
		 1.25802612 100.5124588 15.64526272 -3.20702291 99.077560425 15.60969639 -2.065942764 98.99359894 15.61829472
		 -2.022045612 100.66709137 15.69225979 -3.161134 100.7556076 15.68836594 -0.80745333 104.76003265 15.68455029
		 0.21612941 104.75236511 15.65629673 0.2056843 105.98596191 15.54384899 -0.82987916 105.99620056 15.57977581
		 1.27500689 104.75453949 15.70317173 2.35475945 104.77658844 15.69729805 2.3498795 106.0029144287 15.56006145
		 1.27602959 105.99622345 15.59278107 -3.13958669 104.85154724 15.64096165 -1.99152553 104.8104248 15.69881725
		 -2.017337799 106.035148621 15.56171131 -3.17369628 106.065002441 15.49530888 -0.84540462 106.94764709 15.30124664
		 0.19922973 106.90638733 15.26397038 0.20035104 107.41723633 14.80535698 -0.87224436 107.47962189 14.83669662
		 1.28302824 106.95304108 15.31954193 2.37645793 106.97581482 15.25778866 2.39381886 107.55419922 14.82575607
		 1.3023262 107.50518036 14.88185978 -3.2004981 107.025810242 15.22210884 -2.036767483 106.98197937 15.25878525
		 -2.058297157 107.54285431 14.83256912 -3.22317696 107.5896225 14.81069756 -0.87397754 107.56957245 14.44710541
		 0.20873351 107.52089691 14.45979977 0.21917911 107.33138275 13.96869564 -0.88224167 107.35228729 13.95225906
		 1.3237524 107.61743164 14.46141052 2.41541934 107.69025421 14.40452576 2.45685649 107.4536438 13.88000107
		 1.35817921 107.3824234 13.93868542 -3.20494437 107.73566437 14.40194321 -2.051156521 107.66530609 14.42603207
		 -2.059406281 107.4547348 13.93531609 -3.21216154 107.54830933 13.92165184 -0.87591553 106.93701935 13.58865356
		 0.21117271 106.92220306 13.60557938 0.20479888 106.34114838 13.3578968 -0.87514168 106.36458588 13.33604813
		 1.33693004 106.9489975 13.5617485 2.45763445 106.9704361 13.47603035 2.46943665 106.31121826 13.22550583
		 1.32316208 106.35253143 13.30835724 -3.26773381 107.024986267 13.46347523 -2.082342148 106.98672485 13.51744843
		 -2.11698985 106.33521271 13.24788284 -3.33873057 106.29972076 13.17226791 -3.13096261 102.20610809 15.71632195
		 -1.98943186 102.13250732 15.72683144 -1.96144903 103.32369995 15.73108768;
	setAttr ".vt[1494:1659]" -3.10165787 103.38492584 15.70726299 -0.81003857 102.058898926 15.66085434
		 0.21316352 102.042556763 15.62876987 0.23013009 103.25518799 15.65936947 -0.78426552 103.25963593 15.68534184
		 1.26836872 102.021209717 15.69303417 2.3528049 102.073242188 15.73540688 2.35732341 103.28967285 15.73585701
		 1.27731907 103.24838257 15.71247005 -4.60164881 90.64383698 14.31685257 -5.54304171 90.82401276 14.030959129
		 -2.40172768 90.28409576 15.54549503 -3.61832166 90.37820435 15.0064620972 0.015541336 90.1344986 15.3895874
		 -1.08804512 90.18708801 15.4774704 2.31185651 90.11491394 15.55768013 1.16072071 90.10152435 15.49256039
		 4.0094513893 90.25216675 14.66870499 3.33298159 90.11018372 15.21264935 5.72463608 90.58314514 13.94448471
		 4.77211094 90.38871765 14.22176743 5.80155993 89.31630707 13.80987358 4.83758831 88.97292328 14.098762512
		 -6.38512945 91.17814636 13.35233879 -6.1487422 91.036682129 13.6868782 -6.23117876 92.73974609 13.61978817
		 -5.98703194 92.60653687 13.92662716 -6.074814796 94.035545349 13.89612961 -5.83019257 93.92171478 14.15552235
		 -3.61892629 88.78934479 15.040176392 -3.63094163 87.22661591 15.074426651 3.2964859 95.088897705 15.36646271
		 3.28726053 96.83028412 15.46968651 3.33844852 98.99976349 15.57788754 3.37581801 100.64429474 15.64789867
		 3.38560653 102.12449646 15.67387676 3.38643169 103.32730865 15.65663433 3.38240886 104.78621674 15.59194279
		 3.3784318 105.99572754 15.45933151 3.42562437 107.0077819824 15.18968964 3.45398211 107.60503387 14.77199936
		 3.47079349 107.73686981 14.35041237 3.51561546 107.49343109 13.84312725 3.53962517 106.97123718 13.42225266
		 3.57766533 106.26078796 13.16463089 -2.46572447 88.6576004 15.71607971 -2.53633213 87.027770996 15.92345047
		 3.90943289 95.1987381 15.058491707 3.87863374 96.93940735 15.2334404 3.87856436 99.056999207 15.41584969
		 3.9182632 100.67884064 15.51710892 3.91799617 102.11778259 15.55526352 3.91399455 105.98748779 15.31170177
		 3.96558976 107.0088500977 15.088790894 3.99040389 107.61071777 14.72959709 3.98578882 107.73295593 14.32963562
		 4.019349098 107.4743576 13.82526588 4.072910309 106.9464798 13.40570259 4.11697149 106.24536133 13.1409626
		 3.92096329 103.31763458 15.53528595 3.91674328 104.77456665 15.45042706 5.29289389 95.43353271 14.62710094
		 4.56233072 95.2975235 14.81571388 5.1998415 97.15821838 14.88922977 4.49328613 97.038375854 15.046541214
		 5.15046072 99.18572998 15.17127895 4.42930794 99.10842133 15.29718018 5.18920326 100.75896454 15.32183456
		 4.4597187 100.71070862 15.43394184 5.179842 102.14955902 15.40660954 4.44721651 102.11413574 15.48691654
		 5.14174986 103.33482361 15.43395233 4.45905495 103.31393433 15.47044945 5.11920118 104.74356842 15.38917923
		 4.46767759 104.77174377 15.37565517 5.092193127 105.98189545 15.29933262 4.47176313 105.99153137 15.24472046
		 5.1097436 107.065689087 15.1235733 4.51141739 107.033378601 15.065630913 5.081552982 107.60997009 14.75631523
		 4.50491762 107.62689209 14.71449089 5.071105957 107.66139221 14.31734371 4.46854734 107.71199799 14.31797981
		 5.088785172 107.37811279 13.82942104 4.49098015 107.44021606 13.81997299 5.14926767 106.86183167 13.41775036
		 4.57049179 106.91313934 13.40170956 5.17894697 106.19342041 13.12973785 4.61912775 106.22361755 13.12824631
		 -4.28448868 95.37007904 14.91256809 -4.1947279 97.037994385 15.12862301 -4.10349751 99.16899872 15.36627007
		 -4.033200741 100.82288361 15.50126839 -3.97447014 102.23550415 15.54550934 -3.95217228 103.39621735 15.52629471
		 -3.91572309 104.83813477 15.44549561 -3.90718412 106.039306641 15.30570889 -3.92735028 107.01865387 15.090559006
		 -3.92505741 107.56690216 14.78370762 -3.90975761 107.73768616 14.36902237 -3.87832141 107.53524017 13.8944273
		 -3.89897346 107.02684021 13.45323563 -3.95098948 106.28882599 13.14482117 -5.10274267 95.438797 14.69158936
		 -4.95208931 97.15048981 14.95912552 -5.60470915 95.51755524 14.47896004 -5.95338011 95.64459991 14.19079113
		 -5.48881054 97.26943207 14.77435112 -5.88199139 97.40594482 14.49311066 -4.78836632 99.20041656 15.254776
		 -5.39676571 99.23932648 15.072163582 -5.83248091 99.29812622 14.78276253 -4.75676489 100.81767273 15.41144466
		 -5.32681036 100.83605957 15.27534294 -5.81013632 100.89278412 14.98633575 -4.71803999 102.23220062 15.47266102
		 -5.28139734 102.22037506 15.37798309 -5.81456709 102.21498108 15.086004257 -4.65868902 103.3822403 15.46151161
		 -4.60090113 104.82286072 15.36827469 -5.25709629 103.37266541 15.40961266 -5.7967453 103.38446808 15.1620903
		 -5.20071983 104.82667542 15.38405323 -5.76359892 104.82404327 15.23803329 -4.58973694 106.008026123 15.24583435
		 -5.18182564 106.0042724609 15.30638027 -5.73889351 106.01449585 15.26259613 -4.53708029 107.018882751 15.071404457
		 -5.13762999 107.019554138 15.14139175 -5.73373365 107.029335022 15.11448765 -4.50127649 107.56159973 14.79342365
		 -5.11785889 107.5537796 14.83488178 -5.73093605 107.48365021 14.80362892 -4.51475 107.71298981 14.359519
		 -5.095008373 107.66383362 14.34743118 -5.72498798 107.5127182 14.30867958 -4.52284431 107.50432587 13.89974403
		 -5.14019442 107.44397736 13.91723442 -5.75158978 107.26603699 13.91254425 -4.5619216 106.98960876 13.44939232
		 -5.22804165 106.94384766 13.48065567 -5.82231522 106.82769012 13.5548811 -4.57941103 106.24789429 13.12851143
		 -5.28424692 106.17644501 13.13001823 -5.8934598 106.09866333 13.18949699 4.90729809 87.77268982 13.98273468
		 6.4539299 90.87970734 13.13032532 6.49476576 89.81590271 12.99795151 6.33205891 92.25137329 13.42685604
		 6.17520952 93.65853882 13.71017075 5.98745728 95.6214447 14.14967537 5.89933252 97.32282257 14.47069168
		 5.8648634 99.29991913 14.75165272 5.90470886 100.83306885 14.86593628 5.89393044 102.20530701 14.94263458
		 5.84421253 103.36264801 15.10490704 5.81947899 104.70309448 15.18751144 5.77574205 105.9553299 15.24564838
		 5.77956629 107.058044434 15.079859734 5.73339653 107.50981903 14.74920464 5.75358248 107.49543762 14.32764721
		 5.76885271 107.23906708 13.89330578 5.81166172 106.76467133 13.5019865 5.8226862 106.14031982 13.18264198
		 5.85654402 88.06552887 13.54952908 6.42593241 88.72016144 12.88715744;
	setAttr -s 3316 ".ed";
	setAttr ".ed[0:165]"  209 212 0 212 211 1 211 210 1 210 209 1 214 216 1 216 215 1
		 215 213 1 213 214 1 217 220 1 220 219 1 219 218 1 218 217 0 221 224 0 224 223 1 223 222 1
		 222 221 1 225 228 0 228 227 1 227 226 1 226 225 1 229 232 1 232 231 0 231 230 0 230 229 1
		 233 236 1 236 235 1 235 234 1 234 233 1 237 240 1 240 239 1 239 238 1 238 237 1 241 244 1
		 244 243 1 243 242 1 242 241 1 245 248 1 248 247 0 247 246 1 246 245 1 249 252 1 252 251 1
		 251 250 1 250 249 1 253 256 1 256 255 1 255 254 1 254 253 1 257 260 1 260 259 1 259 258 1
		 258 257 1 261 264 1 264 263 1 263 262 1 262 261 1 264 266 1 266 265 1 265 263 1 267 270 1
		 270 269 1 269 268 1 268 267 1 271 274 1 274 273 1 273 272 1 272 271 1 275 278 1 278 277 1
		 277 276 1 276 275 1 279 282 1 282 281 1 281 280 1 280 279 1 283 286 1 286 285 1 285 284 1
		 284 283 1 287 290 1 290 289 1 289 288 1 288 287 1 291 294 1 294 293 1 293 292 1 292 291 1
		 295 298 1 298 297 1 297 296 1 296 295 1 300 302 1 302 301 1 301 299 1 299 300 1 300 304 1
		 304 303 1 303 302 1 305 308 1 308 307 1 307 306 1 306 305 1 309 312 1 312 311 1 311 310 1
		 310 309 1 314 316 1 316 315 1 315 313 1 313 314 1 317 320 1 320 319 1 319 318 1 318 317 1
		 321 324 1 324 323 1 323 322 1 322 321 0 325 328 1 328 327 1 327 326 1 326 325 1 329 332 1
		 332 331 1 331 330 1 330 329 0 333 336 1 336 335 1 335 334 1 334 333 1 337 340 0 340 339 1
		 339 338 1 338 337 1 336 342 1 342 341 1 341 335 1 343 339 1 340 344 0 344 343 1 345 348 1
		 348 347 1 347 346 1 346 345 1 349 352 1 352 351 0 351 350 1 350 349 1 353 356 1 356 355 1
		 355 354 1 354 353 1 357 360 1 360 359 0 359 358 1 358 357 1 361 364 1 364 363 1 363 362 1
		 362 361 1 366 368 0 368 367 1 367 365 1 365 366 1 212 218 0 219 211 1;
	setAttr ".ed[166:331]" 214 236 1 233 216 1 251 294 1 291 250 1 308 267 1 268 307 1
		 312 275 1 276 311 1 314 287 1 288 316 1 369 209 0 210 370 1 370 369 0 371 372 0 372 213 1
		 215 371 1 293 374 1 374 373 0 373 292 1 297 376 1 376 375 0 375 296 1 302 378 1 378 377 0
		 377 301 1 303 379 1 379 378 0 380 381 0 381 305 1 306 380 1 382 383 0 383 309 1 310 382 1
		 384 385 0 385 313 1 315 384 1 217 221 0 222 220 1 235 240 1 237 234 1 256 252 1 249 255 1
		 259 387 1 387 386 1 386 258 1 263 389 1 389 388 1 388 262 1 390 389 1 265 390 1 270 271 1
		 272 269 1 278 279 1 280 277 1 290 283 1 284 289 1 224 225 0 226 223 1 239 244 1 241 238 1
		 320 253 1 254 319 1 328 260 1 257 327 1 335 264 1 261 334 1 341 266 1 274 345 1 346 273 1
		 282 353 1 354 281 1 286 361 1 362 285 1 228 232 0 229 227 1 243 245 1 246 242 1 324 317 1
		 318 323 1 332 325 1 326 331 1 339 336 1 333 338 1 343 342 1 348 349 1 350 347 1 356 357 1
		 358 355 1 364 365 1 367 363 1 391 392 1 392 298 1 295 391 1 387 392 1 391 386 1 393 394 1
		 394 300 1 299 393 1 389 394 1 393 388 1 394 395 1 395 304 1 390 395 1 396 397 1 397 371 0
		 215 396 1 216 398 1 398 396 1 399 398 1 233 399 1 400 399 1 234 400 1 401 400 1 237 401 1
		 402 401 1 238 402 1 403 402 1 241 403 1 404 403 1 242 404 1 246 405 1 405 404 1 247 406 0
		 406 405 1 323 405 1 406 322 0 318 404 1 319 403 1 254 402 1 255 401 1 249 400 1 250 399 1
		 291 398 1 292 396 1 373 397 0 331 324 1 321 330 0 326 317 1 327 320 1 257 253 1 258 256 1
		 386 252 1 391 251 1 295 294 1 296 293 1 375 374 0 329 337 0 338 332 1 333 325 1 334 328 1
		 261 260 1 262 259 1 388 387 1 393 392 1 299 298 1 301 297 1 377 376 0 303 305 1 381 379 0
		 304 308 1 395 267 1 390 270 1 265 271 1 266 274 1 341 345 1 342 348 1;
	setAttr ".ed[332:497]" 343 349 1 344 352 0 383 380 0 306 309 1 307 312 1 268 275 1
		 269 278 1 272 279 1 273 282 1 346 353 1 347 356 1 350 357 1 351 360 0 385 382 0 310 313 1
		 311 314 1 276 287 1 277 290 1 280 283 1 281 286 1 354 361 1 355 364 1 358 365 1 359 366 0
		 407 408 0 408 384 0 315 407 1 316 409 1 409 407 0 288 410 1 410 409 0 289 411 1 411 410 0
		 284 412 1 412 411 0 285 413 1 413 412 0 362 414 1 414 413 0 363 415 1 415 414 0 416 415 0
		 367 416 1 368 417 0 417 416 0 210 213 1 372 370 0 211 214 1 219 236 1 220 235 1 222 240 1
		 223 239 1 226 244 1 227 243 1 229 245 1 230 248 0 68 199 1 199 200 1 200 3 1 3 68 0
		 2 69 1 69 111 1 111 112 1 112 2 1 7 60 0 60 201 1 201 202 1 202 7 1 78 203 1 203 204 1
		 204 9 1 9 78 0 88 205 1 205 206 1 206 11 1 11 88 0 207 208 1 208 12 0 12 98 0 98 207 1
		 113 114 1 114 6 1 6 61 1 61 113 1 115 116 1 116 8 1 8 79 1 79 115 1 117 118 1 118 10 1
		 10 89 1 89 117 1 99 119 1 119 120 1 120 13 0 13 99 1 127 128 1 128 63 1 63 19 1 19 127 1
		 20 125 1 125 126 1 126 81 1 81 20 1 136 137 1 137 82 1 82 23 1 23 136 1 147 148 1
		 148 83 1 83 26 1 26 147 1 83 159 1 159 160 1 160 26 1 64 168 1 168 169 1 169 28 1
		 28 64 1 84 170 1 170 171 1 171 27 1 27 84 1 65 179 1 179 180 1 180 30 1 30 65 1 85 181 1
		 181 182 1 182 32 1 32 85 1 86 192 1 192 193 1 193 35 1 35 86 1 66 190 1 190 191 1
		 191 33 1 33 66 1 129 130 1 130 71 1 71 18 1 18 129 1 140 141 1 141 72 1 72 21 1 21 140 1
		 24 151 1 151 152 1 152 73 1 73 24 1 73 155 1 155 156 1 156 24 1 74 166 1 166 167 1
		 167 29 1 29 74 1 75 177 1 177 178 1 178 31 1 31 75 1 34 76 1 76 188 1 188 189 1 189 34 1;
	setAttr ".ed[498:663]" 46 123 1 123 124 1 124 91 1 91 46 1 47 121 0 121 122 1
		 122 101 1 101 47 1 48 134 1 134 135 1 135 92 1 92 48 1 49 132 0 132 133 1 133 102 1
		 102 49 1 145 146 1 146 93 1 93 50 1 50 145 1 143 144 1 144 103 1 103 51 1 51 143 0
		 93 161 1 161 162 1 162 50 1 163 164 1 164 51 0 103 163 1 94 172 1 172 173 1 173 52 1
		 52 94 1 104 174 1 174 175 1 175 53 0 53 104 1 95 183 1 183 184 1 184 54 1 54 95 1
		 105 185 1 185 186 1 186 55 0 55 105 1 96 194 1 194 195 1 195 56 1 56 96 1 57 106 1
		 106 196 1 196 197 1 197 57 0 200 201 1 60 3 0 112 113 1 61 2 1 128 129 1 18 63 1
		 167 168 1 64 29 1 178 179 1 65 31 1 189 190 1 66 34 1 0 198 0 198 199 1 68 0 0 110 111 1
		 69 1 1 1 110 0 130 131 1 131 39 0 39 71 1 141 142 1 142 40 0 40 72 1 152 153 1 153 41 0
		 41 73 1 41 154 0 154 155 1 165 166 1 74 42 1 42 165 0 176 177 1 75 43 1 43 176 0
		 187 188 1 76 44 1 44 187 0 202 203 1 78 7 0 114 115 1 79 6 1 126 127 1 19 81 1 137 138 1
		 138 22 1 22 82 1 148 149 1 149 25 1 25 83 1 158 159 1 25 158 1 169 170 1 84 28 1
		 180 181 1 85 30 1 191 192 1 86 33 1 204 205 1 88 9 0 116 117 1 89 8 1 124 125 1 20 91 1
		 135 136 1 23 92 1 146 147 1 26 93 1 160 161 1 171 172 1 94 27 1 182 183 1 95 32 1
		 193 194 1 96 35 1 206 207 1 98 11 0 118 119 1 99 10 1 122 123 1 46 101 1 133 134 1
		 48 102 1 144 145 1 50 103 1 162 163 1 173 174 1 104 52 1 184 185 1 105 54 1 195 196 1
		 106 56 1 139 140 1 21 108 1 108 139 1 138 139 1 108 22 1 150 151 1 24 109 1 109 150 1
		 149 150 1 109 25 1 156 157 1 157 109 1 157 158 1 70 111 1 110 4 0 4 70 1 70 5 1 5 112 1
		 62 113 1 5 62 1;
	setAttr ".ed[664:829]" 14 114 1 62 14 1 80 115 1 14 80 1 15 116 1 80 15 1 90 117 1
		 15 90 1 16 118 1 90 16 1 16 100 1 100 119 1 100 17 1 17 120 0 121 17 0 100 122 1
		 16 123 1 90 124 1 15 125 1 80 126 1 14 127 1 62 128 1 5 129 1 70 130 1 4 131 0 132 47 0
		 101 133 1 46 134 1 91 135 1 20 136 1 81 137 1 19 138 1 63 139 1 18 140 1 71 141 1
		 39 142 0 102 144 1 143 49 0 48 145 1 92 146 1 23 147 1 82 148 1 22 149 1 108 150 1
		 21 151 1 72 152 1 40 153 0 154 42 0 74 155 1 29 156 1 64 157 1 28 158 1 84 159 1
		 27 160 1 94 161 1 52 162 1 104 163 1 53 164 0 75 166 1 165 43 0 31 167 1 65 168 1
		 30 169 1 85 170 1 32 171 1 95 172 1 54 173 1 105 174 1 55 175 0 76 177 1 176 44 0
		 34 178 1 66 179 1 33 180 1 86 181 1 35 182 1 96 183 1 56 184 1 106 185 1 57 186 0
		 77 188 1 187 45 0 45 77 0 77 38 0 38 189 1 38 67 0 67 190 1 67 37 0 37 191 1 37 87 0
		 87 192 1 87 36 0 36 193 1 36 97 0 97 194 1 97 58 0 58 195 1 107 196 1 58 107 0 107 59 0
		 59 197 0 198 1 0 69 199 1 2 200 1 61 201 1 6 202 1 79 203 1 8 204 1 89 205 1 10 206 1
		 99 207 1 13 208 0 3 212 1 209 68 1 7 217 1 218 60 1 9 224 1 221 78 1 11 228 1 225 88 1
		 208 230 1 231 12 0 232 98 1 120 247 1 248 13 1 47 321 1 322 121 1 49 329 1 330 132 1
		 51 340 1 337 143 1 164 344 1 175 351 1 352 53 1 186 359 1 360 55 1 197 368 1 366 57 1
		 0 369 0 370 198 1 1 372 1 371 110 1 131 373 1 374 39 1 142 375 1 376 40 1 153 377 1
		 378 41 1 379 154 1 42 381 1 380 165 1 43 383 1 382 176 1 44 385 1 384 187 1 397 4 1
		 17 406 1 408 45 0 407 77 1 409 38 1 410 67 1 411 37 1 412 87 1 413 36 1 414 97 1
		 415 58 1;
	setAttr ".ed[830:995]" 416 107 1 417 59 0 670 673 1 673 672 1 672 671 1 671 670 0
		 674 677 0 677 676 1 676 675 1 675 674 1 678 681 1 681 680 1 680 679 0 679 678 1 682 685 0
		 685 684 1 684 683 1 683 682 1 686 689 1 689 688 1 688 687 0 687 686 1 690 693 0 693 692 1
		 692 691 1 691 690 1 673 695 1 695 694 1 694 672 1 676 697 1 697 696 1 696 675 1 678 699 1
		 699 698 1 698 681 1 684 701 1 701 700 1 700 683 1 686 703 1 703 702 1 702 689 1 692 705 1
		 705 704 1 704 691 1 707 709 1 709 708 1 708 706 1 706 707 1 711 713 1 713 712 1 712 710 1
		 710 711 1 714 717 1 717 716 1 716 715 1 715 714 1 718 721 1 721 720 1 720 719 1 719 718 1
		 722 725 1 725 724 1 724 723 0 723 722 1 726 727 0 727 725 1 722 726 1 717 729 1 729 728 1
		 728 716 1 730 731 1 731 720 1 721 730 1 732 735 1 735 734 1 734 733 1 733 732 1 736 739 1
		 739 738 1 738 737 1 737 736 1 740 743 1 743 742 1 742 741 1 741 740 1 744 747 1 747 746 1
		 746 745 1 745 744 1 735 749 1 749 748 1 748 734 1 739 751 1 751 750 1 750 738 1 743 753 1
		 753 752 1 752 742 1 747 755 1 755 754 1 754 746 1 753 757 1 757 756 0 756 752 1 755 759 1
		 759 758 0 758 754 1 681 673 1 670 680 0 698 695 1 718 733 1 734 721 1 748 730 1 693 682 0
		 683 692 1 700 705 1 744 737 1 738 747 1 750 755 1 760 748 1 749 761 1 761 760 0 750 762 1
		 762 759 0 763 730 1 760 763 0 751 764 1 764 762 0 765 768 1 768 767 1 767 766 1 766 765 1
		 769 772 1 772 771 1 771 770 1 770 769 1 768 774 1 774 773 1 773 767 1 772 776 1 776 775 1
		 775 771 1 708 703 1 686 706 1 740 766 1 767 743 1 773 753 1 712 778 1 778 777 1 777 710 1
		 779 780 1 780 770 1 771 779 1 781 779 1 775 781 1 689 678 1 679 688 0 702 699 1 732 741 1
		 742 735 1 752 749 1 756 761 0 782 690 0 691 711 1 711 782 1 704 713 1;
	setAttr ".ed[996:1161]" 769 745 1 746 772 1 754 776 1 783 776 1 758 783 0 784 773 1
		 774 785 1 785 784 0 786 781 1 775 787 1 787 786 0 784 757 0 783 787 0 672 676 1 677 671 0
		 694 697 1 714 719 1 720 717 1 731 729 1 685 674 0 675 684 1 696 701 1 716 739 1 736 715 1
		 728 751 1 763 788 0 788 731 1 728 789 1 789 764 0 788 790 0 790 729 1 729 791 1 791 789 0
		 725 729 1 790 724 0 727 791 0 792 793 1 793 722 1 723 792 0 793 794 1 794 726 0 795 796 1
		 796 793 1 792 795 0 796 797 1 797 794 0 798 799 0 799 796 1 795 798 0 799 800 0 800 797 0
		 799 949 1 949 936 1 936 800 0 935 922 1 922 804 0 804 803 1 803 935 1 948 949 1 799 806 0
		 806 948 1 807 934 1 934 935 1 803 807 1 808 809 1 809 781 1 786 808 0 774 811 1 811 810 1
		 810 785 0 809 812 1 812 779 1 813 811 1 768 813 1 814 817 0 817 816 1 816 815 1 815 814 1
		 811 819 1 819 818 1 818 810 0 816 821 1 821 820 1 820 815 1 813 822 1 822 819 1 1075 1062 1
		 1062 824 0 824 823 1 823 1075 1 826 1089 1 1089 1076 1 1076 825 0 825 826 1 1074 1075 1
		 823 829 1 829 1074 1 830 1088 1 1088 1089 1 826 830 1 1047 1034 1 1034 833 0 833 832 1
		 832 1047 1 828 1061 1 1061 1048 1 1048 827 0 827 828 1 1046 1047 1 832 836 1 836 1046 1
		 831 1060 1 1060 1061 1 828 831 1 1019 1006 1 1006 839 0 839 838 1 838 1019 1 835 1033 1
		 1033 1020 1 1020 834 0 834 835 1 1018 1019 1 838 842 1 842 1018 1 837 1032 1 1032 1033 1
		 835 837 1 991 978 1 978 845 0 845 844 1 844 991 1 841 1005 1 1005 992 1 992 840 0
		 840 841 1 990 991 1 844 848 1 848 990 1 843 1004 1 1004 1005 1 841 843 1 963 950 1
		 950 848 1 844 963 1 977 964 1 964 807 1 803 977 1 962 963 1 845 962 0 976 977 1 804 976 0
		 812 850 1 850 780 1 765 851 1 851 813 1 852 777 1 778 853 1 853 852 1 854 709 1 707 855 1
		 855 854 1 852 857 1 857 856 0 856 777 1 858 859 0;
	setAttr ".ed[1162:1327]" 859 855 1 707 858 1 821 861 1 861 860 1 860 820 1 862 822 1
		 851 862 1 863 866 1 866 865 1 865 864 1 864 863 1 855 868 1 868 867 1 867 854 1 808 814 0
		 815 809 1 820 812 1 860 850 1 853 863 1 864 852 1 819 826 1 825 818 0 822 830 1 869 830 1
		 862 869 1 868 871 1 871 870 1 870 867 1 872 782 0 710 872 1 687 873 0 873 706 1 856 872 0
		 873 858 0 1073 1074 1 829 874 1 874 1073 1 1087 1088 1 869 1087 1 876 1071 1 1071 1072 1
		 1072 877 1 877 876 1 1085 1086 1 1086 870 1 871 1085 1 880 1070 0 1070 1071 1 876 880 1
		 1084 1085 1 871 883 1 883 1084 0 1045 1046 1 836 884 1 884 1045 1 1059 1060 1 831 875 1
		 875 1059 1 886 1043 1 1043 1044 1 1044 887 1 887 886 1 1057 1058 1 1058 878 1 878 879 1
		 879 1057 1 1042 1043 1 886 890 1 890 1042 0 882 1056 0 1056 1057 1 879 882 1 1017 1018 1
		 842 892 1 892 1017 1 1031 1032 1 837 885 1 885 1031 1 894 1015 1 1015 1016 1 1016 895 1
		 895 894 1 1029 1030 1 1030 888 1 888 889 1 889 1029 1 1014 1015 1 894 898 1 898 1014 0
		 891 1028 0 1028 1029 1 889 891 1 989 990 1 848 900 1 900 989 1 1003 1004 1 843 893 1
		 893 1003 1 902 987 1 987 988 1 988 903 1 903 902 1 1001 1002 1 1002 896 1 896 897 1
		 897 1001 1 906 986 0 986 987 1 902 906 1 1000 1001 1 897 899 1 899 1000 0 952 953 1
		 953 902 1 903 952 1 910 966 1 966 967 1 967 911 1 911 910 1 953 954 1 954 906 0 967 968 1
		 968 913 0 913 911 1 945 946 1 946 915 1 915 914 0 914 945 1 911 931 1 931 932 1 932 910 1
		 944 945 1 914 916 0 916 944 0 913 930 0 930 931 1 917 857 0 864 917 1 859 918 0 918 868 1
		 865 881 1 881 917 0 918 883 0 701 736 1 737 700 1 744 705 1 745 704 1 769 713 1 770 712 1
		 780 778 1 850 853 1 860 863 1 861 866 1 1072 1073 1 874 877 1 1044 1045 1 884 887 1
		 1016 1017 1 892 895 1 988 989 1 900 903 1 893 896 1 1002 1003 1 885 888 1 1030 1031 1
		 875 878 1;
	setAttr ".ed[1328:1493]" 1058 1059 1 869 870 1 1086 1087 1 862 867 1 851 854 1
		 765 709 1 766 708 1 740 703 1 741 702 1 732 699 1 733 698 1 718 695 1 719 694 1 714 697 1
		 715 696 1 951 952 1 900 951 1 965 966 1 910 920 1 920 965 1 950 951 1 964 965 1 920 807 1
		 946 947 1 947 921 1 921 915 0 932 933 1 933 920 1 947 948 1 806 921 0 933 934 1 418 510 0
		 510 511 1 511 421 1 421 418 1 515 516 1 516 420 1 420 419 1 419 515 0 425 424 1 424 470 0
		 470 471 1 471 425 1 475 476 1 476 422 1 422 423 1 423 475 0 429 428 1 428 494 0 494 495 1
		 495 429 1 500 501 1 501 426 1 426 427 1 427 500 0 511 512 1 512 437 1 437 421 1 516 517 1
		 517 436 1 436 420 1 471 472 1 472 439 1 439 425 1 476 477 1 477 438 1 438 422 1 495 496 1
		 496 441 1 441 429 1 501 502 1 502 440 1 440 426 1 433 486 1 486 487 1 487 443 1 443 433 1
		 430 490 1 490 491 1 491 442 1 442 430 1 665 666 1 666 518 1 518 456 1 456 665 1 663 664 1
		 664 513 1 513 457 1 457 663 1 453 452 1 452 522 0 522 523 1 523 453 1 454 453 1 523 524 1
		 524 454 0 518 519 1 519 446 1 446 456 1 447 457 1 513 514 1 514 447 1 661 662 1 662 473 1
		 473 458 1 458 661 1 636 637 1 637 478 1 478 455 1 455 636 1 659 660 1 660 497 1 497 460 1
		 460 659 1 638 639 1 639 503 1 503 459 1 459 638 1 473 474 1 474 462 1 462 458 1 478 479 1
		 479 445 1 445 455 1 497 498 1 498 466 1 466 460 1 503 504 1 504 463 1 463 459 1 498 499 1
		 499 468 0 468 466 1 504 505 1 505 465 0 465 463 1 470 418 0 421 471 1 437 472 1 457 473 1
		 662 663 1 447 474 1 426 476 1 475 427 0 440 477 1 459 478 1 637 638 1 463 479 1 480 464 0
		 464 462 1 474 480 1 465 481 0 481 479 1 448 480 0 447 448 1 481 451 0 451 445 1 657 658 1
		 658 488 1 488 482 1 482 657 1 640 641 1 641 492 1 492 461 1 461 640 1 488 489 1;
	setAttr ".ed[1494:1659]" 489 484 1 484 482 1 492 493 1 493 467 1 467 461 1 486 429 1
		 441 487 1 460 488 1 658 659 1 466 489 1 490 434 1 434 444 1 444 491 1 483 492 1 641 642 1
		 642 483 1 485 493 1 483 485 1 494 424 0 425 495 1 439 496 1 458 497 1 660 661 1 462 498 1
		 464 499 0 431 430 1 430 501 1 500 431 0 442 502 1 461 503 1 639 640 1 467 504 1 469 505 0
		 467 469 1 507 506 0 506 484 1 489 507 1 509 508 0 508 493 1 485 509 1 468 507 0 508 469 0
		 510 419 0 420 511 1 436 512 1 456 513 1 664 665 1 446 514 1 422 516 1 515 423 0 438 517 1
		 666 636 1 455 518 1 445 519 1 514 520 1 520 448 0 451 521 0 521 519 1 446 449 1 449 520 0
		 521 450 0 450 446 1 522 449 0 446 523 1 450 524 0 526 452 0 453 525 1 525 526 1 454 527 0
		 527 525 1 529 526 0 525 528 1 528 529 1 527 530 0 530 528 1 532 529 0 528 531 1 531 532 0
		 530 533 0 533 531 0 533 937 0 937 938 1 938 531 1 923 924 1 924 536 1 536 537 1 537 923 0
		 938 939 1 939 539 1 539 531 0 540 536 1 924 925 1 925 540 1 542 509 0 485 541 1 541 542 1
		 506 543 0 543 544 1 544 484 1 483 545 1 545 541 1 546 482 1 544 546 1 589 590 1 590 547 1
		 547 548 1 548 589 0 543 594 0 594 595 1 595 544 1 590 591 1 591 551 1 551 547 1 595 596 1
		 596 546 1 1063 1064 1 1064 553 1 553 554 1 554 1063 0 550 549 1 549 1077 0 1077 1078 1
		 1078 550 1 1064 1065 1 1065 557 1 557 553 1 552 550 1 1078 1079 1 1079 552 1 1035 1036 1
		 1036 559 1 559 560 1 560 1035 0 556 555 1 555 1049 0 1049 1050 1 1050 556 1 1036 1037 1
		 1037 563 1 563 559 1 558 556 1 1050 1051 1 1051 558 1 1007 1008 1 1008 565 1 565 566 1
		 566 1007 0 562 561 1 561 1021 0 1021 1022 1 1022 562 1 1008 1009 1 1009 569 1 569 565 1
		 564 562 1 1022 1023 1 1023 564 1 979 980 1 980 571 1 571 572 1 572 979 0 568 567 1
		 567 993 0 993 994 1 994 568 1 980 981 1;
	setAttr ".ed[1660:1825]" 981 575 1 575 571 1 570 568 1 994 995 1 995 570 1 959 960 1
		 960 571 1 575 959 1 973 974 1 974 536 1 540 973 1 960 961 1 961 572 0 974 975 1 975 537 0
		 642 643 1 643 545 1 546 656 1 656 657 1 579 577 1 577 444 1 434 579 1 578 580 1 580 433 1
		 443 578 1 434 435 1 435 581 0 581 579 1 432 433 1 580 582 1 582 432 0 591 644 1 644 645 1
		 645 551 1 655 656 1 596 655 1 592 593 1 593 585 1 585 583 1 583 592 1 578 597 1 597 598 1
		 598 580 1 541 590 1 589 542 0 545 591 1 643 644 1 579 593 1 592 577 1 594 549 0 550 595 1
		 552 596 1 654 655 1 552 654 1 597 584 1 584 586 1 586 598 1 599 490 1 431 599 0 486 600 1
		 600 428 0 599 435 0 432 600 0 1065 1066 1 1066 646 1 646 557 1 1079 1080 1 1080 654 1
		 603 601 1 601 1067 1 1067 1068 1 1068 603 1 1081 1082 1 1082 586 1 584 1081 1 605 603 1
		 1068 1069 1 1069 605 0 1082 1083 1 1083 588 0 588 586 1 1037 1038 1 1038 647 1 647 563 1
		 1051 1052 1 1052 653 1 653 558 1 609 607 1 607 1039 1 1039 1040 1 1040 609 1 1053 1054 1
		 1054 604 1 604 602 1 602 1053 1 1040 1041 1 1041 611 0 611 609 1 606 604 1 1054 1055 1
		 1055 606 0 1009 1010 1 1010 648 1 648 569 1 1023 1024 1 1024 652 1 652 564 1 615 613 1
		 613 1011 1 1011 1012 1 1012 615 1 1025 1026 1 1026 610 1 610 608 1 608 1025 1 1012 1013 1
		 1013 617 0 617 615 1 612 610 1 1026 1027 1 1027 612 0 981 982 1 982 649 1 649 575 1
		 995 996 1 996 651 1 651 570 1 621 619 1 619 983 1 983 984 1 984 621 1 997 998 1 998 616 1
		 616 614 1 614 997 1 623 621 1 984 985 1 985 623 0 998 999 1 999 618 0 618 616 1 956 957 1
		 957 619 1 621 956 1 626 628 1 628 970 1 970 971 1 971 626 1 955 956 1 623 955 0 628 630 1
		 630 969 0 969 970 1 941 942 1 942 632 1 632 631 0 631 941 1 626 927 1 927 928 1 928 628 1
		 942 943 1 943 633 0 633 632 0 928 929 1 929 630 0 634 593 1;
	setAttr ".ed[1826:1991]" 581 634 0 598 635 1 635 582 0 634 587 0 587 585 1 588 635 0
		 477 637 1 636 438 1 440 638 1 502 639 1 442 640 1 491 641 1 444 642 1 577 643 1 592 644 1
		 583 645 1 601 646 1 1066 1067 1 607 647 1 1038 1039 1 613 648 1 1010 1011 1 619 649 1
		 982 983 1 996 997 1 614 651 1 1024 1025 1 608 652 1 1052 1053 1 602 653 1 1080 1081 1
		 584 654 1 597 655 1 578 656 1 443 657 1 487 658 1 441 659 1 496 660 1 439 661 1 472 662 1
		 437 663 1 512 664 1 436 665 1 517 666 1 957 958 1 958 649 1 971 972 1 972 668 1 668 626 1
		 958 959 1 972 973 1 540 668 1 631 669 0 669 940 1 940 941 1 926 927 1 668 926 1 669 539 0
		 939 940 1 925 926 1 418 670 1 671 510 1 419 677 1 674 515 1 424 679 1 680 470 1 423 685 1
		 682 475 1 428 687 1 688 494 1 427 693 1 690 500 1 452 723 1 724 522 1 524 727 1 726 454 1
		 499 756 1 757 468 1 505 758 1 759 465 1 480 760 1 761 464 1 762 481 1 448 763 1 764 451 1
		 782 431 1 469 783 1 507 784 1 785 506 1 509 786 1 787 508 1 520 788 1 789 521 1 449 790 1
		 791 450 1 526 792 1 794 527 1 529 795 1 797 530 1 532 798 0 800 533 0 936 937 1 537 804 1
		 922 923 1 542 808 1 810 543 1 548 817 1 814 589 1 818 594 1 554 824 1 1062 1063 1
		 549 825 1 1076 1077 1 560 833 1 1034 1035 1 555 827 1 1048 1049 1 566 839 1 1006 1007 1
		 561 834 1 1020 1021 1 572 845 1 978 979 1 567 840 1 992 993 1 961 962 1 975 976 1
		 435 856 1 857 581 1 582 859 1 858 432 1 872 599 1 600 873 1 1069 1070 1 880 605 1
		 1083 1084 1 883 588 1 1041 1042 1 890 611 1 1055 1056 1 882 606 1 1013 1014 1 898 617 1
		 1027 1028 1 891 612 1 985 986 1 906 623 1 999 1000 1 899 618 1 954 955 1 630 913 1
		 968 969 1 943 944 1 916 633 0 929 930 1 917 634 1 635 918 1 881 587 1 922 798 0 532 923 0
		 531 924 1 539 925 1 669 926 1 631 927 1 632 928 1 633 929 0;
	setAttr ".ed[1992:2157]" 916 930 0 914 931 1 915 932 1 921 933 1 806 934 1 799 935 1
		 936 801 0 801 534 1 534 937 0 534 535 1 535 938 1 535 538 1 538 939 1 538 667 1 667 940 1
		 667 625 1 625 941 1 625 627 1 627 942 1 627 629 1 629 943 0 629 912 1 912 944 0 908 945 1
		 912 908 1 909 946 1 908 909 1 909 919 1 919 947 1 919 805 1 805 948 1 802 949 1 805 802 1
		 802 801 1 919 951 1 950 805 1 909 952 1 908 953 1 912 954 0 629 955 0 627 956 1 625 957 1
		 667 958 1 538 959 1 535 960 1 534 961 0 801 962 0 802 963 1 849 901 1 901 965 1 964 849 1
		 901 904 1 904 966 1 904 905 1 905 967 1 905 907 1 907 968 0 907 624 1 624 969 0 624 622 1
		 622 970 1 622 620 1 620 971 1 650 972 1 620 650 1 576 973 1 650 576 1 574 974 1 576 574 1
		 573 975 0 574 573 1 573 846 1 846 976 0 846 847 1 847 977 1 847 849 1 978 839 0 566 979 0
		 565 980 1 569 981 1 648 982 1 613 983 1 615 984 1 617 985 0 898 986 0 894 987 1 895 988 1
		 892 989 1 842 990 1 838 991 1 992 846 0 573 993 0 574 994 1 576 995 1 650 996 1 620 997 1
		 622 998 1 624 999 0 907 1000 0 905 1001 1 904 1002 1 901 1003 1 849 1004 1 847 1005 1
		 1006 833 0 560 1007 0 559 1008 1 563 1009 1 647 1010 1 607 1011 1 609 1012 1 611 1013 0
		 890 1014 0 886 1015 1 887 1016 1 884 1017 1 836 1018 1 832 1019 1 1020 840 0 567 1021 0
		 568 1022 1 570 1023 1 651 1024 1 614 1025 1 616 1026 1 618 1027 0 899 1028 0 897 1029 1
		 896 1030 1 893 1031 1 843 1032 1 841 1033 1 1034 824 0 554 1035 0 553 1036 1 557 1037 1
		 646 1038 1 601 1039 1 603 1040 1 605 1041 0 880 1042 0 876 1043 1 877 1044 1 874 1045 1
		 829 1046 1 823 1047 1 1048 834 0 561 1049 0 562 1050 1 564 1051 1 652 1052 1 608 1053 1
		 610 1054 1 612 1055 0 891 1056 0 889 1057 1 888 1058 1 885 1059 1 837 1060 1 835 1061 1
		 1062 817 0 548 1063 0 547 1064 1 551 1065 1 645 1066 1 583 1067 1;
	setAttr ".ed[2158:2323]" 585 1068 1 587 1069 0 881 1070 0 865 1071 1 866 1072 1
		 861 1073 1 821 1074 1 816 1075 1 1076 827 0 555 1077 0 556 1078 1 558 1079 1 653 1080 1
		 602 1081 1 604 1082 1 606 1083 0 882 1084 0 879 1085 1 878 1086 1 875 1087 1 831 1088 1
		 828 1089 1 1375 1378 0 1378 1377 1 1377 1376 1 1376 1375 1 1379 1382 0 1382 1381 1
		 1381 1380 1 1380 1379 1 1383 1386 0 1386 1385 1 1385 1384 1 1384 1383 1 1387 1390 0
		 1390 1389 1 1389 1388 1 1388 1387 1 1391 1394 0 1394 1393 0 1393 1392 1 1392 1391 1
		 1395 1398 1 1398 1397 1 1397 1396 1 1396 1395 1 1399 1402 1 1402 1401 1 1401 1400 1
		 1400 1399 1 1403 1406 1 1406 1405 1 1405 1404 1 1404 1403 1 1407 1410 1 1410 1409 1
		 1409 1408 1 1408 1407 1 1411 1414 1 1414 1413 1 1413 1412 1 1412 1411 1 1415 1418 1
		 1418 1417 1 1417 1416 1 1416 1415 1 1419 1422 1 1422 1421 1 1421 1420 1 1420 1419 1
		 1423 1426 1 1426 1425 1 1425 1424 1 1424 1423 1 1427 1430 1 1430 1429 1 1429 1428 1
		 1428 1427 1 1431 1434 1 1434 1433 1 1433 1432 1 1432 1431 1 1435 1438 1 1438 1437 1
		 1437 1436 1 1436 1435 1 1439 1442 1 1442 1441 1 1441 1440 1 1440 1439 1 1443 1446 1
		 1446 1445 1 1445 1444 1 1444 1443 1 1447 1450 1 1450 1449 1 1449 1448 1 1448 1447 1
		 1451 1454 1 1454 1453 1 1453 1452 1 1452 1451 1 1455 1458 1 1458 1457 1 1457 1456 1
		 1456 1455 1 1459 1462 1 1462 1461 1 1461 1460 1 1460 1459 1 1463 1466 1 1466 1465 1
		 1465 1464 1 1464 1463 1 1467 1470 1 1470 1469 1 1469 1468 1 1468 1467 1 1471 1474 1
		 1474 1473 1 1473 1472 1 1472 1471 1 1475 1478 1 1478 1477 1 1477 1476 1 1476 1475 1
		 1479 1482 1 1482 1481 0 1481 1480 1 1480 1479 1 1483 1486 1 1486 1485 0 1485 1484 1
		 1484 1483 1 1487 1490 1 1490 1489 0 1489 1488 1 1488 1487 1 1478 1487 1 1488 1477 1
		 1470 1479 1 1480 1469 1 1474 1483 1 1484 1473 1 1466 1475 1 1476 1465 1 1458 1467 1
		 1468 1457 1 1462 1471 1 1472 1461 1 1491 1494 1 1494 1493 1 1493 1492 1 1492 1491 1
		 1495 1498 1 1498 1497 1 1497 1496 1 1496 1495 1 1499 1502 1 1502 1501 1 1501 1500 1
		 1500 1499 1 1427 1439 1 1440 1430 1 1422 1431 1 1432 1421 1;
	setAttr ".ed[2324:2489]" 1426 1435 1 1436 1425 1 1406 1428 1 1429 1405 1 1402 1419 1
		 1420 1401 1 1398 1423 1 1424 1397 1 1504 1407 1 1408 1503 1 1503 1504 1 1506 1403 1
		 1404 1505 1 1505 1506 1 1508 1399 1 1400 1507 1 1507 1508 1 1510 1395 1 1396 1509 1
		 1509 1510 1 1511 1512 1 1512 1411 1 1412 1511 1 1513 1514 1 1514 1415 1 1416 1513 1
		 1515 1516 1 1516 1514 1 1513 1515 1 1511 1376 1 1377 1512 1 1509 1380 1 1381 1510 1
		 1507 1384 1 1385 1508 1 1389 1504 1 1503 1388 1 1517 1518 1 1518 1392 1 1393 1517 0
		 1519 1520 1 1520 1518 1 1517 1519 0 1521 1522 1 1522 1520 1 1519 1521 0 1524 1387 0
		 1388 1523 1 1523 1524 1 1503 1506 1 1506 1523 1 1408 1403 1 1409 1406 1 1390 1391 0
		 1392 1389 1 1518 1504 1 1520 1407 1 1522 1410 1 1404 1399 1 1508 1505 1 1405 1402 1
		 1429 1419 1 1430 1422 1 1440 1431 1 1441 1434 1 1493 1498 1 1495 1492 1 1453 1446 1
		 1443 1452 1 1465 1458 1 1455 1464 1 1476 1467 1 1477 1470 1 1488 1479 1 1489 1482 0
		 1382 1383 0 1384 1381 1 1507 1510 1 1400 1395 1 1401 1398 1 1420 1423 1 1421 1426 1
		 1432 1435 1 1433 1438 1 1497 1502 1 1499 1496 1 1445 1450 1 1447 1444 1 1457 1462 1
		 1459 1456 1 1468 1471 1 1469 1474 1 1480 1483 1 1481 1486 0 1378 1379 0 1380 1377 1
		 1509 1512 1 1396 1411 1 1397 1414 1 1424 1525 1 1525 1414 1 1425 1526 1 1526 1525 1
		 1436 1527 1 1527 1526 1 1437 1528 1 1528 1527 1 1501 1530 1 1530 1529 1 1529 1500 1
		 1449 1532 1 1532 1531 1 1531 1448 1 1461 1534 1 1534 1533 1 1533 1460 1 1472 1535 1
		 1535 1534 1 1473 1536 1 1536 1535 1 1484 1537 1 1537 1536 1 1485 1538 0 1538 1537 1
		 1539 1385 1 1386 1540 0 1540 1539 1 1540 1524 0 1523 1539 1 1539 1505 1 1525 1541 1
		 1541 1413 1 1526 1542 1 1542 1541 1 1527 1543 1 1543 1542 1 1528 1544 1 1544 1543 1
		 1442 1491 1 1492 1441 1 1495 1434 1 1496 1433 1 1499 1438 1 1500 1437 1 1529 1528 1
		 1494 1451 1 1452 1493 1 1443 1498 1 1444 1497 1 1447 1502 1 1448 1501 1 1531 1530 1
		 1454 1463 1 1464 1453 1 1455 1446 1 1456 1445 1 1459 1450 1 1460 1449 1 1533 1532 1
		 1529 1545 1 1545 1544 1 1533 1547 1 1547 1546 1 1546 1532 1 1535 1549 1 1549 1548 1;
	setAttr ".ed[2490:2655]" 1548 1534 1 1537 1551 1 1551 1550 1 1550 1536 1 1538 1552 0
		 1552 1551 1 1550 1549 1 1531 1554 1 1554 1553 1 1553 1530 1 1553 1545 1 1546 1554 1
		 1548 1547 1 1418 1556 1 1556 1555 1 1555 1417 1 1556 1558 1 1558 1557 1 1557 1555 1
		 1558 1560 1 1560 1559 1 1559 1557 1 1560 1562 1 1562 1561 1 1561 1559 1 1562 1564 1
		 1564 1563 1 1563 1561 1 1564 1566 1 1566 1565 1 1565 1563 1 1566 1568 1 1568 1567 1
		 1567 1565 1 1568 1570 1 1570 1569 1 1569 1567 1 1570 1572 1 1572 1571 1 1571 1569 1
		 1572 1574 1 1574 1573 1 1573 1571 1 1574 1576 1 1576 1575 1 1575 1573 1 1576 1578 1
		 1578 1577 1 1577 1575 1 1578 1580 1 1580 1579 1 1579 1577 1 1580 1582 1 1582 1581 0
		 1581 1579 1 1583 1428 1 1409 1583 1 1584 1427 1 1583 1584 1 1585 1439 1 1584 1585 1
		 1586 1442 1 1585 1586 1 1587 1491 1 1586 1587 1 1588 1494 1 1587 1588 1 1588 1589 1
		 1589 1451 1 1590 1454 1 1589 1590 1 1591 1463 1 1590 1591 1 1591 1592 1 1592 1466 1
		 1592 1593 1 1593 1475 1 1593 1594 1 1594 1478 1 1595 1487 1 1594 1595 1 1595 1596 1
		 1596 1490 0 1597 1583 1 1410 1597 1 1597 1598 1 1598 1584 1 1599 1597 1 1522 1599 1
		 1600 1599 1 1521 1600 0 1599 1601 1 1601 1598 1 1600 1602 0 1602 1601 1 1603 1585 1
		 1598 1603 1 1604 1603 1 1601 1604 1 1605 1604 1 1602 1605 0 1606 1586 1 1603 1606 1
		 1607 1606 1 1604 1607 1 1608 1607 1 1605 1608 0 1609 1587 1 1606 1609 1 1610 1609 1
		 1607 1610 1 1611 1610 1 1608 1611 0 1612 1588 1 1609 1612 1 1613 1589 1 1612 1613 1
		 1610 1614 1 1614 1612 1 1611 1615 0 1615 1614 1 1616 1613 1 1614 1616 1 1617 1616 1
		 1615 1617 0 1613 1618 1 1618 1590 1 1616 1619 1 1619 1618 1 1617 1620 0 1620 1619 1
		 1618 1621 1 1621 1591 1 1619 1622 1 1622 1621 1 1620 1623 0 1623 1622 1 1621 1624 1
		 1624 1592 1 1622 1625 1 1625 1624 1 1623 1626 0 1626 1625 1 1627 1593 1 1624 1627 1
		 1625 1628 1 1628 1627 1 1629 1628 1 1626 1629 0 1627 1630 1 1630 1594 1 1631 1630 1
		 1628 1631 1 1629 1632 0 1632 1631 1 1630 1633 1 1633 1595 1 1631 1634 1 1634 1633 1
		 1632 1635 0 1635 1634 1 1636 1596 0 1633 1636 1 1634 1637 1 1637 1636 0 1638 1637 0;
	setAttr ".ed[2656:2821]" 1635 1638 0 1516 1639 1 1639 1375 0 1376 1516 1 1511 1514 1
		 1412 1415 1 1413 1418 1 1541 1556 1 1542 1558 1 1543 1560 1 1544 1562 1 1545 1564 1
		 1553 1566 1 1554 1568 1 1546 1570 1 1547 1572 1 1548 1574 1 1549 1576 1 1550 1578 1
		 1551 1580 1 1552 1582 0 1640 1641 0 1641 1515 1 1513 1640 1 1416 1642 1 1642 1640 0
		 1417 1643 1 1643 1642 0 1555 1644 1 1644 1643 0 1557 1645 1 1645 1644 0 1559 1646 1
		 1646 1645 0 1561 1647 1 1647 1646 0 1563 1648 1 1648 1647 0 1565 1649 1 1649 1648 0
		 1567 1650 1 1650 1649 0 1569 1651 1 1651 1650 0 1571 1652 1 1652 1651 0 1653 1652 0
		 1573 1653 1 1654 1653 0 1575 1654 1 1577 1655 1 1655 1654 0 1656 1655 0 1579 1656 1
		 1657 1656 0 1581 1657 0 1658 1639 0 1515 1658 1 1659 1658 0 1641 1659 0 1336 1337 1
		 1337 1165 1 1165 1093 1 1093 1336 0 1213 1214 1 1214 1166 1 1166 1095 1 1095 1213 0
		 1197 1198 1 1198 1167 1 1167 1097 1 1097 1197 0 1173 1174 1 1174 1169 1 1169 1102 1
		 1102 1173 0 1178 1179 1 1179 1170 1 1170 1103 0 1103 1178 0 1159 1216 1 1216 1217 1
		 1217 1106 1 1106 1159 1 1158 1200 1 1200 1201 1 1201 1107 1 1107 1158 1 1157 1184 1
		 1184 1185 1 1185 1108 1 1108 1157 1 1156 1176 1 1176 1177 1 1177 1109 1 1109 1156 1
		 1160 1339 1 1339 1340 1 1340 1105 1 1105 1160 1 1161 1357 1 1357 1358 1 1358 1110 1
		 1110 1161 1 1153 1202 1 1202 1203 1 1203 1113 1 1113 1153 1 1154 1218 1 1218 1219 1
		 1219 1112 1 1112 1154 1 1115 1152 1 1152 1186 1 1186 1187 1 1187 1115 1 1149 1204 1
		 1204 1205 1 1205 1117 1 1117 1149 1 1150 1220 1 1220 1221 1 1221 1116 1 1116 1150 1
		 1148 1188 1 1188 1189 1 1189 1119 1 1119 1148 1 1244 1245 1 1245 1207 1 1207 1121 1
		 1121 1244 1 1246 1247 1 1247 1223 1 1223 1120 1 1120 1246 1 1242 1243 1 1243 1191 1
		 1191 1123 1 1123 1242 1 1251 1252 1 1252 1208 1 1208 1125 1 1125 1251 1 1253 1254 1
		 1254 1224 1 1224 1124 1 1124 1253 1 1249 1250 1 1250 1192 1 1192 1127 1 1127 1249 1
		 1141 1209 1 1209 1210 1 1210 1129 1 1129 1141 1 1142 1225 1 1225 1226 1 1226 1128 1
		 1128 1142 1 1140 1193 1 1193 1194 1 1194 1131 1 1131 1140 1 1137 1211 1 1211 1212 1;
	setAttr ".ed[2822:2987]" 1212 1133 0 1133 1137 1 1138 1227 1 1227 1228 1 1228 1132 0
		 1132 1138 1 1136 1195 1 1195 1196 1 1196 1135 0 1135 1136 1 1194 1195 1 1136 1131 1
		 1210 1211 1 1137 1129 1 1226 1227 1 1138 1128 1 1192 1193 1 1140 1127 1 1208 1209 1
		 1141 1125 1 1224 1225 1 1142 1124 1 1235 1236 1 1236 1190 1 1190 1144 1 1144 1235 1
		 1237 1238 1 1238 1206 1 1206 1145 1 1145 1237 1 1239 1240 1 1240 1222 1 1222 1146 1
		 1146 1239 1 1187 1188 1 1148 1115 1 1203 1204 1 1149 1113 1 1219 1220 1 1150 1112 1
		 1185 1186 1 1152 1108 1 1201 1202 1 1153 1107 1 1217 1218 1 1154 1106 1 1101 1175 1
		 1175 1176 1 1156 1101 1 1100 1183 1 1183 1184 1 1157 1100 1 1098 1199 1 1199 1200 1
		 1158 1098 1 1096 1215 1 1215 1216 1 1159 1096 1 1338 1339 1 1160 1094 1 1094 1338 1
		 1356 1357 1 1161 1091 1 1091 1356 1 1355 1356 1 1091 1164 1 1164 1355 1 1094 1165 1
		 1337 1338 1 1096 1166 1 1214 1215 1 1098 1167 1 1198 1199 1 1174 1175 1 1101 1169 1
		 1104 1170 0 1179 1180 1 1180 1104 1 1171 1104 0 1180 1181 1 1181 1171 1 1172 1171 0
		 1181 1182 1 1182 1172 1 1099 1168 1 1168 1174 1 1173 1099 0 1168 1100 1 1100 1175 1
		 1157 1176 1 1108 1177 1 1169 1179 1 1178 1102 0 1101 1180 1 1156 1181 1 1109 1182 1
		 1183 1098 1 1158 1184 1 1107 1185 1 1153 1186 1 1113 1187 1 1149 1188 1 1117 1189 1
		 1236 1237 1 1145 1190 1 1243 1244 1 1121 1191 1 1250 1251 1 1125 1192 1 1141 1193 1
		 1129 1194 1 1137 1195 1 1133 1196 0 1166 1198 1 1197 1095 0 1096 1199 1 1159 1200 1
		 1106 1201 1 1154 1202 1 1112 1203 1 1150 1204 1 1116 1205 1 1238 1239 1 1146 1206 1
		 1245 1246 1 1120 1207 1 1252 1253 1 1124 1208 1 1142 1209 1 1128 1210 1 1138 1211 1
		 1132 1212 0 1165 1214 1 1213 1093 0 1094 1215 1 1160 1216 1 1105 1217 1 1105 1155 1
		 1155 1218 1 1155 1114 1 1114 1219 1 1114 1151 1 1151 1220 1 1151 1118 1 1118 1221 1
		 1240 1241 1 1241 1147 1 1147 1222 1 1247 1248 1 1248 1122 1 1122 1223 1 1254 1255 1
		 1255 1126 1 1126 1224 1 1126 1143 1 1143 1225 1 1143 1130 1 1130 1226 1 1130 1139 1
		 1139 1227 1 1139 1134 1 1134 1228 0 1230 1229 1 1229 1097 0 1167 1230 1 1230 1168 1;
	setAttr ".ed[2988:3153]" 1099 1229 0 1183 1230 1 1340 1341 1 1341 1155 1 1341 1342 1
		 1342 1114 1 1342 1343 1 1343 1151 1 1343 1344 1 1344 1118 1 1189 1236 1 1235 1119 1
		 1117 1237 1 1205 1238 1 1116 1239 1 1221 1240 1 1118 1241 1 1190 1243 1 1242 1144 1
		 1145 1244 1 1206 1245 1 1146 1246 1 1222 1247 1 1147 1248 1 1191 1250 1 1249 1123 1
		 1121 1251 1 1207 1252 1 1120 1253 1 1223 1254 1 1122 1255 1 1344 1345 1 1345 1241 1
		 1122 1348 1 1348 1349 1 1349 1255 1 1126 1350 1 1350 1351 1 1351 1143 1 1130 1352 1
		 1352 1353 1 1353 1139 1 1353 1354 1 1354 1134 0 1351 1352 1 1147 1346 1 1346 1347 1
		 1347 1248 1 1345 1346 1 1347 1348 1 1349 1350 1 1358 1359 1 1359 1231 1 1231 1110 1
		 1359 1360 1 1360 1232 1 1232 1231 1 1360 1361 1 1361 1233 1 1233 1232 1 1361 1362 1
		 1362 1234 1 1234 1233 1 1362 1363 1 1363 1256 1 1256 1234 1 1363 1364 1 1364 1264 1
		 1264 1256 1 1364 1365 1 1365 1265 1 1265 1264 1 1365 1366 1 1366 1257 1 1257 1265 1
		 1366 1367 1 1367 1258 1 1258 1257 1 1367 1368 1 1368 1259 1 1259 1258 1 1368 1369 1
		 1369 1260 1 1260 1259 1 1369 1370 1 1370 1261 1 1261 1260 1 1370 1371 1 1371 1262 1
		 1262 1261 1 1371 1372 1 1372 1263 0 1263 1262 1 1280 1177 1 1152 1280 1 1281 1280 1
		 1115 1281 1 1282 1281 1 1148 1282 1 1283 1282 1 1119 1283 1 1284 1283 1 1235 1284 1
		 1285 1284 1 1144 1285 1 1242 1286 1 1286 1285 1 1287 1286 1 1123 1287 1 1288 1287 1
		 1249 1288 1 1127 1289 1 1289 1288 1 1140 1290 1 1290 1289 1 1131 1291 1 1291 1290 1
		 1292 1291 1 1136 1292 1 1135 1293 0 1293 1292 1 1294 1109 1 1280 1294 1 1281 1295 1
		 1295 1294 1 1296 1182 1 1294 1296 1 1297 1172 0 1296 1297 1 1295 1298 1 1298 1296 1
		 1298 1299 1 1299 1297 0 1300 1295 1 1282 1300 1 1301 1298 1 1300 1301 1 1302 1299 0
		 1301 1302 1 1303 1300 1 1283 1303 1 1304 1301 1 1303 1304 1 1305 1302 0 1304 1305 1
		 1306 1303 1 1284 1306 1 1307 1304 1 1306 1307 1 1308 1305 0 1307 1308 1 1309 1306 1
		 1285 1309 1 1310 1309 1 1286 1310 1 1309 1311 1 1311 1307 1 1311 1312 1 1312 1308 0
		 1313 1311 1 1310 1313 1 1314 1312 0 1313 1314 1 1287 1315 1 1315 1310 1 1315 1316 1;
	setAttr ".ed[3154:3315]" 1316 1313 1 1316 1317 1 1317 1314 0 1288 1318 1 1318 1315 1
		 1318 1319 1 1319 1316 1 1319 1320 1 1320 1317 0 1289 1321 1 1321 1318 1 1321 1322 1
		 1322 1319 1 1322 1323 1 1323 1320 0 1324 1321 1 1290 1324 1 1324 1325 1 1325 1322 1
		 1326 1323 0 1325 1326 1 1291 1327 1 1327 1324 1 1328 1325 1 1327 1328 1 1328 1329 1
		 1329 1326 0 1292 1330 1 1330 1327 1 1330 1331 1 1331 1328 1 1331 1332 1 1332 1329 0
		 1333 1330 1 1293 1333 0 1333 1334 0 1334 1331 1 1335 1332 0 1334 1335 0 1164 1337 1
		 1336 1092 0 1092 1164 1 1091 1338 1 1161 1339 1 1110 1340 1 1231 1341 1 1232 1342 1
		 1233 1343 1 1234 1344 1 1256 1345 1 1264 1346 1 1265 1347 1 1257 1348 1 1258 1349 1
		 1259 1350 1 1260 1351 1 1261 1352 1 1262 1353 1 1263 1354 0 1090 1356 1 1355 1163 1
		 1163 1090 0 1090 1162 0 1162 1357 1 1162 1111 0 1111 1358 1 1111 1266 0 1266 1359 1
		 1266 1267 0 1267 1360 1 1267 1268 0 1268 1361 1 1268 1269 0 1269 1362 1 1269 1270 0
		 1270 1363 1 1270 1271 0 1271 1364 1 1271 1272 0 1272 1365 1 1272 1273 0 1273 1366 1
		 1273 1274 0 1274 1367 1 1275 1368 1 1274 1275 0 1276 1369 1 1275 1276 0 1276 1277 0
		 1277 1370 1 1278 1371 1 1277 1278 0 1279 1372 0 1278 1279 0 1373 1355 1 1092 1373 0
		 1374 1163 0 1373 1374 0 1093 1378 1 1375 1336 1 1095 1382 1 1379 1213 1 1097 1386 1
		 1383 1197 1 1102 1390 1 1387 1173 1 1170 1393 1 1394 1103 0 1391 1178 1 1212 1481 1
		 1482 1133 1 1228 1485 1 1486 1132 1 1196 1489 1 1490 1135 1 1104 1517 1 1171 1519 1
		 1172 1521 1 1524 1099 1 1134 1538 1 1229 1540 1 1354 1552 1 1372 1581 1 1582 1263 1
		 1596 1293 1 1297 1600 1 1299 1602 1 1302 1605 1 1305 1608 1 1308 1611 1 1312 1615 1
		 1314 1617 1 1317 1620 1 1320 1623 1 1323 1626 1 1326 1629 1 1329 1632 1 1332 1635 1
		 1636 1333 1 1637 1334 1 1335 1638 0 1639 1092 1 1163 1641 1 1640 1090 1 1642 1162 1
		 1643 1111 1 1644 1266 1 1645 1267 1 1646 1268 1 1647 1269 1 1648 1270 1 1649 1271 1
		 1650 1272 1 1651 1273 1 1652 1274 1 1653 1275 1 1654 1276 1 1655 1277 1 1656 1278 1
		 1279 1657 0 1658 1373 1 1374 1659 0;
	setAttr -s 2144 ".n";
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
	setAttr ".n[1992:2143]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr -s 1658 -ch 6632 ".fc";
	setAttr ".fc[0:499]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 3
		f 4 4 5 6 7
		mu 0 4 4 5 6 7
		f 4 8 9 10 11
		mu 0 4 8 9 10 11
		f 4 12 13 14 15
		mu 0 4 12 13 14 15
		f 4 16 17 18 19
		mu 0 4 16 17 18 19
		f 4 20 21 22 23
		mu 0 4 20 21 22 23
		f 4 24 25 26 27
		mu 0 4 24 25 26 27
		f 4 28 29 30 31
		mu 0 4 28 29 30 31
		f 4 32 33 34 35
		mu 0 4 32 33 34 35
		f 4 36 37 38 39
		mu 0 4 36 37 38 39
		f 4 40 41 42 43
		mu 0 4 40 41 42 43
		f 4 44 45 46 47
		mu 0 4 44 45 46 47
		f 4 48 49 50 51
		mu 0 4 48 49 50 51
		f 4 52 53 54 55
		mu 0 4 52 53 54 55
		f 4 -54 56 57 58
		mu 0 4 54 53 56 57
		f 4 59 60 61 62
		mu 0 4 58 59 60 61
		f 4 63 64 65 66
		mu 0 4 62 63 64 65
		f 4 67 68 69 70
		mu 0 4 66 67 68 69
		f 4 71 72 73 74
		mu 0 4 70 71 72 73
		f 4 75 76 77 78
		mu 0 4 74 75 76 77
		f 4 79 80 81 82
		mu 0 4 78 79 80 81
		f 4 83 84 85 86
		mu 0 4 82 83 84 85
		f 4 87 88 89 90
		mu 0 4 86 87 88 89
		f 4 91 92 93 94
		mu 0 4 90 91 92 93
		f 4 -92 95 96 97
		mu 0 4 91 90 94 95
		f 4 98 99 100 101
		mu 0 4 96 97 98 99
		f 4 102 103 104 105
		mu 0 4 100 101 102 103
		f 4 106 107 108 109
		mu 0 4 104 105 106 107
		f 4 110 111 112 113
		mu 0 4 108 109 110 111
		f 4 114 115 116 117
		mu 0 4 112 113 114 115
		f 4 118 119 120 121
		mu 0 4 116 117 118 119
		f 4 122 123 124 125
		mu 0 4 120 121 122 123
		f 4 126 127 128 129
		mu 0 4 124 125 126 127
		f 4 130 131 132 133
		mu 0 4 128 129 130 131
		f 4 -128 134 135 136
		mu 0 4 126 125 132 133
		f 4 137 -132 138 139
		mu 0 4 134 130 129 135
		f 4 140 141 142 143
		mu 0 4 136 137 138 139
		f 4 144 145 146 147
		mu 0 4 140 141 142 143
		f 4 148 149 150 151
		mu 0 4 144 145 146 147
		f 4 152 153 154 155
		mu 0 4 148 149 150 151
		f 4 156 157 158 159
		mu 0 4 152 153 154 155
		f 4 160 161 162 163
		mu 0 4 156 157 158 159
		f 4 -2 164 -11 165
		mu 0 4 2 1 11 10
		f 4 -5 166 -25 167
		mu 0 4 5 4 25 24
		f 4 -43 168 -84 169
		mu 0 4 43 42 83 82
		f 4 -100 170 -63 171
		mu 0 4 98 97 58 61
		f 4 -104 172 -71 173
		mu 0 4 102 101 66 69
		f 4 -107 174 -83 175
		mu 0 4 105 104 78 81
		f 4 176 -4 177 178
		mu 0 4 160 0 3 161
		f 4 179 180 -7 181
		mu 0 4 162 163 7 6
		f 4 -86 182 183 184
		mu 0 4 85 84 164 165
		f 4 -90 185 186 187
		mu 0 4 89 88 166 167
		f 4 188 189 190 -93
		mu 0 4 91 168 169 92
		f 4 -189 -98 191 192
		mu 0 4 168 91 95 170
		f 4 193 194 -102 195
		mu 0 4 171 172 96 99
		f 4 196 197 -106 198
		mu 0 4 173 174 100 103
		f 4 199 200 -109 201
		mu 0 4 175 176 107 106
		f 4 -9 202 -16 203
		mu 0 4 9 8 12 15
		f 4 -27 204 -29 205
		mu 0 4 27 26 29 28
		f 4 206 -41 207 -46
		mu 0 4 45 41 40 46
		f 4 208 209 210 -51
		mu 0 4 50 177 178 51
		f 4 211 212 213 -55
		mu 0 4 54 179 180 55
		f 4 214 -212 -59 215
		mu 0 4 181 179 54 57
		f 4 -61 216 -67 217
		mu 0 4 60 59 62 65
		f 4 -69 218 -75 219
		mu 0 4 68 67 70 73
		f 4 -81 220 -79 221
		mu 0 4 80 79 74 77
		f 4 222 -20 223 -14
		mu 0 4 13 16 19 14
		f 4 -31 224 -33 225
		mu 0 4 31 30 33 32
		f 4 226 -48 227 -112
		mu 0 4 109 44 47 110
		f 4 228 -49 229 -120
		mu 0 4 117 49 48 118
		f 4 -129 230 -53 231
		mu 0 4 127 126 53 52
		f 4 -231 -137 232 -57
		mu 0 4 53 126 133 56
		f 4 -65 233 -144 234
		mu 0 4 64 63 136 139
		f 4 -73 235 -152 236
		mu 0 4 72 71 144 147
		f 4 -77 237 -160 238
		mu 0 4 76 75 152 155
		f 4 -18 239 -21 240
		mu 0 4 18 17 21 20
		f 4 241 -40 242 -35
		mu 0 4 34 36 39 35
		f 4 243 -114 244 -116
		mu 0 4 113 108 111 114
		f 4 245 -122 246 -124
		mu 0 4 121 116 119 122
		f 4 -133 247 -127 248
		mu 0 4 131 130 125 124
		f 4 -135 -248 -138 249
		mu 0 4 132 125 130 134
		f 4 -142 250 -148 251
		mu 0 4 138 137 140 143
		f 4 -150 252 -156 253
		mu 0 4 146 145 148 151
		f 4 -158 254 -163 255
		mu 0 4 154 153 159 158
		f 4 256 257 -88 258
		mu 0 4 182 183 87 86
		f 4 259 -257 260 -210
		mu 0 4 177 183 182 178
		f 4 261 262 -95 263
		mu 0 4 184 185 90 93
		f 4 -213 264 -262 265
		mu 0 4 180 179 185 184
		f 4 -263 266 267 -96
		mu 0 4 90 185 186 94
		f 4 -265 -215 268 -267
		mu 0 4 185 179 181 186
		f 4 269 270 -182 271
		mu 0 4 187 188 162 6
		f 4 272 273 -272 -6
		mu 0 4 5 189 187 6
		f 4 274 -273 -168 275
		mu 0 4 190 189 5 24
		f 4 276 -276 -28 277
		mu 0 4 191 190 24 27
		f 4 278 -278 -206 279
		mu 0 4 192 191 27 28
		f 4 280 -280 -32 281
		mu 0 4 193 192 28 31
		f 4 282 -282 -226 283
		mu 0 4 194 193 31 32
		f 4 284 -284 -36 285
		mu 0 4 195 194 32 35
		f 4 286 287 -286 -243
		mu 0 4 39 196 195 35
		f 4 288 289 -287 -39
		mu 0 4 38 197 196 39
		f 4 290 -290 291 -117
		mu 0 4 114 196 197 115
		f 4 292 -288 -291 -245
		mu 0 4 111 195 196 114
		f 4 293 -285 -293 -113
		mu 0 4 110 194 195 111
		f 4 294 -283 -294 -228
		mu 0 4 47 193 194 110
		f 4 295 -281 -295 -47
		mu 0 4 46 192 193 47
		f 4 296 -279 -296 -208
		mu 0 4 40 191 192 46
		f 4 -277 -297 -44 297
		mu 0 4 190 191 40 43
		f 4 -275 -298 -170 298
		mu 0 4 189 190 43 82
		f 4 -274 -299 -87 299
		mu 0 4 187 189 82 85
		f 4 -270 -300 -185 300
		mu 0 4 188 187 85 165
		f 4 301 -115 302 -125
		mu 0 4 122 113 112 123
		f 4 303 -244 -302 -247
		mu 0 4 119 108 113 122
		f 4 304 -111 -304 -121
		mu 0 4 118 109 108 119
		f 4 305 -227 -305 -230
		mu 0 4 48 44 109 118
		f 4 -306 -52 306 -45
		mu 0 4 44 48 51 45
		f 4 307 -207 -307 -211
		mu 0 4 178 41 45 51
		f 4 308 -42 -308 -261
		mu 0 4 182 42 41 178
		f 4 -169 -309 -259 309
		mu 0 4 83 42 182 86
		f 4 -85 -310 -91 310
		mu 0 4 84 83 86 89
		f 4 -183 -311 -188 311
		mu 0 4 164 84 89 167
		f 4 -123 312 -134 313
		mu 0 4 121 120 128 131
		f 4 -246 -314 -249 314
		mu 0 4 116 121 131 124
		f 4 -119 -315 -130 315
		mu 0 4 117 116 124 127
		f 4 -229 -316 -232 316
		mu 0 4 49 117 127 52
		f 4 -317 -56 317 -50
		mu 0 4 49 52 55 50
		f 4 318 -209 -318 -214
		mu 0 4 180 177 50 55
		f 4 -260 -319 -266 319
		mu 0 4 183 177 180 184
		f 4 -258 -320 -264 320
		mu 0 4 87 183 184 93
		f 4 321 -89 -321 -94
		mu 0 4 92 88 87 93
		f 4 322 -186 -322 -191
		mu 0 4 169 166 88 92
		f 4 323 -195 324 -192
		mu 0 4 95 96 172 170
		f 4 325 -99 -324 -97
		mu 0 4 94 97 96 95
		f 4 326 -171 -326 -268
		mu 0 4 186 58 97 94
		f 4 327 -60 -327 -269
		mu 0 4 181 59 58 186
		f 4 -328 -216 328 -217
		mu 0 4 59 181 57 62
		f 4 329 -64 -329 -58
		mu 0 4 56 63 62 57
		f 4 330 -234 -330 -233
		mu 0 4 133 136 63 56
		f 4 331 -141 -331 -136
		mu 0 4 132 137 136 133
		f 4 -251 -332 -250 332
		mu 0 4 140 137 132 134
		f 4 -145 -333 -140 333
		mu 0 4 141 140 134 135
		f 4 334 -196 335 -198
		mu 0 4 174 171 99 100
		f 4 336 -103 -336 -101
		mu 0 4 98 101 100 99
		f 4 -337 -172 337 -173
		mu 0 4 101 98 61 66
		f 4 338 -68 -338 -62
		mu 0 4 60 67 66 61
		f 4 -339 -218 339 -219
		mu 0 4 67 60 65 70
		f 4 340 -72 -340 -66
		mu 0 4 64 71 70 65
		f 4 -341 -235 341 -236
		mu 0 4 71 64 139 144
		f 4 342 -149 -342 -143
		mu 0 4 138 145 144 139
		f 4 -343 -252 343 -253
		mu 0 4 145 138 143 148
		f 4 344 -153 -344 -147
		mu 0 4 142 149 148 143
		f 4 345 -199 346 -201
		mu 0 4 176 173 103 107
		f 4 347 -110 -347 -105
		mu 0 4 102 104 107 103
		f 4 -348 -174 348 -175
		mu 0 4 104 102 69 78
		f 4 349 -80 -349 -70
		mu 0 4 68 79 78 69
		f 4 -350 -220 350 -221
		mu 0 4 79 68 73 74
		f 4 351 -76 -351 -74
		mu 0 4 72 75 74 73
		f 4 -352 -237 352 -238
		mu 0 4 75 72 147 152
		f 4 353 -157 -353 -151
		mu 0 4 146 153 152 147
		f 4 -354 -254 354 -255
		mu 0 4 153 146 151 159
		f 4 355 -164 -355 -155
		mu 0 4 150 156 159 151
		f 4 356 357 -202 358
		mu 0 4 198 199 175 106
		f 4 359 360 -359 -108
		mu 0 4 105 200 198 106
		f 4 -360 -176 361 362
		mu 0 4 200 105 81 201
		f 4 363 364 -362 -82
		mu 0 4 80 202 201 81
		f 4 -364 -222 365 366
		mu 0 4 202 80 77 203
		f 4 367 368 -366 -78
		mu 0 4 76 204 203 77
		f 4 -368 -239 369 370
		mu 0 4 204 76 155 205
		f 4 371 372 -370 -159
		mu 0 4 154 206 205 155
		f 4 373 -372 -256 374
		mu 0 4 207 206 154 158
		f 4 375 376 -375 -162
		mu 0 4 157 208 207 158
		f 4 377 -181 378 -178
		mu 0 4 3 7 163 161
		f 4 379 -8 -378 -3
		mu 0 4 2 4 7 3
		f 4 -167 -380 -166 380
		mu 0 4 25 4 2 10
		f 4 381 -26 -381 -10
		mu 0 4 9 26 25 10
		f 4 -382 -204 382 -205
		mu 0 4 26 9 15 29
		f 4 383 -30 -383 -15
		mu 0 4 14 30 29 15
		f 4 384 -225 -384 -224
		mu 0 4 19 33 30 14
		f 4 385 -34 -385 -19
		mu 0 4 18 34 33 19
		f 4 -242 -386 -241 386
		mu 0 4 36 34 18 20
		f 4 -37 -387 -24 387
		mu 0 4 37 36 20 23
		f 4 388 389 390 391
		mu 0 4 209 210 211 212
		f 4 392 393 394 395
		mu 0 4 213 214 215 216
		f 4 396 397 398 399
		mu 0 4 217 218 219 220
		f 4 400 401 402 403
		mu 0 4 221 222 223 224
		f 4 404 405 406 407
		mu 0 4 225 226 227 228
		f 4 408 409 410 411
		mu 0 4 229 230 231 232
		f 4 412 413 414 415
		mu 0 4 233 234 235 236
		f 4 416 417 418 419
		mu 0 4 237 238 239 240
		f 4 420 421 422 423
		mu 0 4 241 242 243 244
		f 4 424 425 426 427
		mu 0 4 245 246 247 248
		f 4 428 429 430 431
		mu 0 4 249 250 251 252
		f 4 432 433 434 435
		mu 0 4 253 254 255 256
		f 4 436 437 438 439
		mu 0 4 257 258 259 260
		f 4 440 441 442 443
		mu 0 4 261 262 263 264
		f 4 444 445 446 -443
		mu 0 4 263 265 266 264
		f 4 447 448 449 450
		mu 0 4 267 268 269 270
		f 4 451 452 453 454
		mu 0 4 271 272 273 274
		f 4 455 456 457 458
		mu 0 4 275 276 277 278
		f 4 459 460 461 462
		mu 0 4 279 280 281 282
		f 4 463 464 465 466
		mu 0 4 283 284 285 286
		f 4 467 468 469 470
		mu 0 4 287 288 289 290
		f 4 471 472 473 474
		mu 0 4 291 292 293 294
		f 4 475 476 477 478
		mu 0 4 295 296 297 298
		f 4 479 480 481 482
		mu 0 4 299 300 301 302
		f 4 483 484 485 -483
		mu 0 4 302 303 304 299
		f 4 486 487 488 489
		mu 0 4 305 306 307 308
		f 4 490 491 492 493
		mu 0 4 309 310 311 312
		f 4 494 495 496 497
		mu 0 4 313 314 315 316
		f 4 498 499 500 501
		mu 0 4 317 318 319 320
		f 4 502 503 504 505
		mu 0 4 321 322 323 324
		f 4 506 507 508 509
		mu 0 4 325 326 327 328
		f 4 510 511 512 513
		mu 0 4 329 330 331 332
		f 4 514 515 516 517
		mu 0 4 333 334 335 336
		f 4 518 519 520 521
		mu 0 4 337 338 339 340
		f 4 522 523 524 -517
		mu 0 4 335 341 342 336
		f 4 525 526 -521 527
		mu 0 4 343 344 340 339
		f 4 528 529 530 531
		mu 0 4 345 346 347 348
		f 4 532 533 534 535
		mu 0 4 349 350 351 352
		f 4 536 537 538 539
		mu 0 4 353 354 355 356
		f 4 540 541 542 543
		mu 0 4 357 358 359 360
		f 4 544 545 546 547
		mu 0 4 361 362 363 364
		f 4 548 549 550 551
		mu 0 4 365 366 367 368
		f 4 552 -398 553 -391
		mu 0 4 211 219 218 212
		f 4 554 -416 555 -396
		mu 0 4 216 233 236 213
		f 4 556 -475 557 -430
		mu 0 4 250 291 294 251
		f 4 558 -448 559 -489
		mu 0 4 307 268 267 308
		f 4 560 -456 561 -493
		mu 0 4 311 276 275 312
		f 4 562 -468 563 -498
		mu 0 4 316 288 287 313
		f 4 564 565 -389 566
		mu 0 4 369 370 210 209
		f 4 567 -394 568 569
		mu 0 4 371 215 214 372
		f 4 570 571 572 -473
		mu 0 4 292 373 374 293
		f 4 573 574 575 -477
		mu 0 4 296 375 376 297
		f 4 -482 576 577 578
		mu 0 4 302 301 377 378
		f 4 579 580 -484 -579
		mu 0 4 378 379 303 302
		f 4 581 -487 582 583
		mu 0 4 380 306 305 381
		f 4 584 -491 585 586
		mu 0 4 382 310 309 383
		f 4 587 -496 588 589
		mu 0 4 384 315 314 385
		f 4 590 -401 591 -400
		mu 0 4 220 222 221 217
		f 4 592 -420 593 -414
		mu 0 4 234 237 240 235
		f 4 -435 594 -432 595
		mu 0 4 256 255 249 252
		f 4 -438 596 597 598
		mu 0 4 259 258 386 387
		f 4 -442 599 600 601
		mu 0 4 263 262 388 389
		f 4 602 -445 -602 603
		mu 0 4 390 265 263 389
		f 4 604 -452 605 -450
		mu 0 4 269 272 271 270
		f 4 606 -460 607 -458
		mu 0 4 277 280 279 278
		f 4 608 -464 609 -470
		mu 0 4 289 284 283 290
		f 4 -403 610 -405 611
		mu 0 4 224 223 226 225
		f 4 612 -424 613 -418
		mu 0 4 238 241 244 239
		f 4 -501 614 -433 615
		mu 0 4 320 319 254 253
		f 4 -509 616 -440 617
		mu 0 4 328 327 257 260
		f 4 618 -444 619 -516
		mu 0 4 334 261 264 335
		f 4 -447 620 -523 -620
		mu 0 4 264 266 341 335
		f 4 621 -529 622 -454
		mu 0 4 273 346 345 274
		f 4 623 -537 624 -462
		mu 0 4 281 354 353 282
		f 4 625 -545 626 -466
		mu 0 4 285 362 361 286
		f 4 627 -412 628 -407
		mu 0 4 227 229 232 228
		f 4 -422 629 -425 630
		mu 0 4 243 242 246 245
		f 4 -505 631 -499 632
		mu 0 4 324 323 318 317
		f 4 -513 633 -507 634
		mu 0 4 332 331 326 325
		f 4 635 -518 636 -520
		mu 0 4 338 333 336 339
		f 4 637 -528 -637 -525
		mu 0 4 342 343 339 336
		f 4 638 -533 639 -531
		mu 0 4 347 350 349 348
		f 4 640 -541 641 -539
		mu 0 4 355 358 357 356
		f 4 642 -550 643 -547
		mu 0 4 363 367 366 364
		f 4 644 -479 645 646
		mu 0 4 391 295 298 392
		f 4 -598 647 -647 648
		mu 0 4 387 386 391 392
		f 4 649 -480 650 651
		mu 0 4 393 300 299 394
		f 4 652 -652 653 -601
		mu 0 4 388 393 394 389
		f 4 -486 654 655 -651
		mu 0 4 299 304 395 394
		f 4 -656 656 -604 -654
		mu 0 4 394 395 390 389
		f 4 657 -568 658 659
		mu 0 4 396 215 371 397
		f 4 -395 -658 660 661
		mu 0 4 216 215 396 398
		f 4 662 -555 -662 663
		mu 0 4 399 233 216 398
		f 4 664 -413 -663 665
		mu 0 4 400 234 233 399
		f 4 666 -593 -665 667
		mu 0 4 401 237 234 400
		f 4 668 -417 -667 669
		mu 0 4 402 238 237 401
		f 4 670 -613 -669 671
		mu 0 4 403 241 238 402
		f 4 672 -421 -671 673
		mu 0 4 404 242 241 403
		f 4 -630 -673 674 675
		mu 0 4 246 242 404 405
		f 4 -426 -676 676 677
		mu 0 4 247 246 405 406
		f 4 -504 678 -677 679
		mu 0 4 323 322 406 405
		f 4 -632 -680 -675 680
		mu 0 4 318 323 405 404
		f 4 -500 -681 -674 681
		mu 0 4 319 318 404 403
		f 4 -615 -682 -672 682
		mu 0 4 254 319 403 402
		f 4 -434 -683 -670 683
		mu 0 4 255 254 402 401
		f 4 -595 -684 -668 684
		mu 0 4 249 255 401 400
		f 4 685 -429 -685 -666
		mu 0 4 399 250 249 400
		f 4 686 -557 -686 -664
		mu 0 4 398 291 250 399
		f 4 687 -472 -687 -661
		mu 0 4 396 292 291 398
		f 4 688 -571 -688 -660
		mu 0 4 397 373 292 396
		f 4 -512 689 -506 690
		mu 0 4 331 330 321 324
		f 4 -634 -691 -633 691
		mu 0 4 326 331 324 317
		f 4 -508 -692 -502 692
		mu 0 4 327 326 317 320
		f 4 -617 -693 -616 693
		mu 0 4 257 327 320 253
		f 4 -436 694 -437 -694
		mu 0 4 253 256 258 257
		f 4 -597 -695 -596 695
		mu 0 4 386 258 256 252
		f 4 -648 -696 -431 696
		mu 0 4 391 386 252 251
		f 4 697 -645 -697 -558
		mu 0 4 294 295 391 251
		f 4 698 -476 -698 -474
		mu 0 4 293 296 295 294
		f 4 699 -574 -699 -573
		mu 0 4 374 375 296 293
		f 4 700 -519 701 -514
		mu 0 4 332 338 337 329
		f 4 702 -636 -701 -635
		mu 0 4 325 333 338 332
		f 4 703 -515 -703 -510
		mu 0 4 328 334 333 325
		f 4 704 -619 -704 -618
		mu 0 4 260 261 334 328
		f 4 -439 705 -441 -705
		mu 0 4 260 259 262 261
		f 4 -600 -706 -599 706
		mu 0 4 388 262 259 387
		f 4 707 -653 -707 -649
		mu 0 4 392 393 388 387
		f 4 708 -650 -708 -646
		mu 0 4 298 300 393 392
		f 4 -481 -709 -478 709
		mu 0 4 301 300 298 297
		f 4 -577 -710 -576 710
		mu 0 4 377 301 297 376
		f 4 -581 711 -583 712
		mu 0 4 303 379 381 305
		f 4 -485 -713 -490 713
		mu 0 4 304 303 305 308
		f 4 -655 -714 -560 714
		mu 0 4 395 304 308 267
		f 4 -657 -715 -451 715
		mu 0 4 390 395 267 270
		f 4 -606 716 -603 -716
		mu 0 4 270 271 265 390
		f 4 -446 -717 -455 717
		mu 0 4 266 265 271 274
		f 4 -621 -718 -623 718
		mu 0 4 341 266 274 345
		f 4 -524 -719 -532 719
		mu 0 4 342 341 345 348
		f 4 720 -638 -720 -640
		mu 0 4 349 343 342 348
		f 4 721 -526 -721 -536
		mu 0 4 352 344 343 349
		f 4 -586 722 -582 723
		mu 0 4 383 309 306 380
		f 4 -488 -723 -494 724
		mu 0 4 307 306 309 312
		f 4 -562 725 -559 -725
		mu 0 4 312 275 268 307
		f 4 -449 -726 -459 726
		mu 0 4 269 268 275 278
		f 4 -608 727 -605 -727
		mu 0 4 278 279 272 269
		f 4 -453 -728 -463 728
		mu 0 4 273 272 279 282
		f 4 -625 729 -622 -729
		mu 0 4 282 353 346 273
		f 4 -530 -730 -540 730
		mu 0 4 347 346 353 356
		f 4 -642 731 -639 -731
		mu 0 4 356 357 350 347
		f 4 -534 -732 -544 732
		mu 0 4 351 350 357 360
		f 4 -589 733 -585 734
		mu 0 4 385 314 310 382
		f 4 -492 -734 -495 735
		mu 0 4 311 310 314 313
		f 4 -564 736 -561 -736
		mu 0 4 313 287 276 311
		f 4 -457 -737 -471 737
		mu 0 4 277 276 287 290
		f 4 -610 738 -607 -738
		mu 0 4 290 283 280 277
		f 4 -461 -739 -467 739
		mu 0 4 281 280 283 286
		f 4 -627 740 -624 -740
		mu 0 4 286 361 354 281
		f 4 -538 -741 -548 741
		mu 0 4 355 354 361 364
		f 4 -644 742 -641 -742
		mu 0 4 364 366 358 355
		f 4 -542 -743 -549 743
		mu 0 4 359 358 366 365
		f 4 744 -588 745 746
		mu 0 4 407 315 384 408
		f 4 -497 -745 747 748
		mu 0 4 316 315 407 409
		f 4 749 750 -563 -749
		mu 0 4 409 410 288 316
		f 4 -469 -751 751 752
		mu 0 4 289 288 410 411
		f 4 753 754 -609 -753
		mu 0 4 411 412 284 289
		f 4 -465 -755 755 756
		mu 0 4 285 284 412 413
		f 4 757 758 -626 -757
		mu 0 4 413 414 362 285
		f 4 -546 -759 759 760
		mu 0 4 363 362 414 415
		f 4 761 -643 -761 762
		mu 0 4 416 367 363 415
		f 4 -551 -762 763 764
		mu 0 4 368 367 416 417
		f 4 -566 765 -569 766
		mu 0 4 210 370 372 214
		f 4 -390 -767 -393 767
		mu 0 4 211 210 214 213
		f 4 768 -553 -768 -556
		mu 0 4 236 219 211 213
		f 4 -399 -769 -415 769
		mu 0 4 220 219 236 235
		f 4 -594 770 -591 -770
		mu 0 4 235 240 222 220
		f 4 -402 -771 -419 771
		mu 0 4 223 222 240 239
		f 4 -611 -772 -614 772
		mu 0 4 226 223 239 244
		f 4 -406 -773 -423 773
		mu 0 4 227 226 244 243
		f 4 774 -628 -774 -631
		mu 0 4 245 229 227 243
		f 4 775 -409 -775 -428
		mu 0 4 248 230 229 245
		f 4 776 -1 777 -392
		mu 0 4 418 419 420 421
		f 4 778 -12 779 -397
		mu 0 4 422 423 424 425
		f 4 780 -13 781 -404
		mu 0 4 426 427 428 429
		f 4 782 -17 783 -408
		mu 0 4 430 431 432 433
		f 4 784 -23 785 -410
		mu 0 4 434 435 436 437
		f 4 -786 -22 786 -411
		mu 0 4 438 439 440 441
		f 4 787 -38 788 -427
		mu 0 4 442 443 444 445
		f 4 789 -118 790 -503
		mu 0 4 446 447 448 449
		f 4 791 -126 792 -511
		mu 0 4 450 451 452 453
		f 4 793 -131 794 -522
		mu 0 4 454 455 456 457
		f 4 795 -139 -794 -527
		mu 0 4 458 459 455 454
		f 4 796 -146 797 -535
		mu 0 4 460 461 462 463
		f 4 798 -154 799 -543
		mu 0 4 464 465 466 467
		f 4 800 -161 801 -552
		mu 0 4 468 469 470 471
		f 4 -780 -165 -777 -554
		mu 0 4 425 424 419 418
		f 4 802 -179 803 -565
		mu 0 4 472 473 474 475
		f 4 -778 -177 -803 -567
		mu 0 4 421 420 476 477
		f 4 804 -180 805 -570
		mu 0 4 478 479 480 481
		f 4 806 -184 807 -572
		mu 0 4 482 483 484 485
		f 4 808 -187 809 -575
		mu 0 4 486 487 488 489
		f 4 810 -190 811 -578
		mu 0 4 490 491 492 493
		f 4 -812 -193 812 -580
		mu 0 4 493 492 494 495
		f 4 813 -194 814 -584
		mu 0 4 496 497 498 499
		f 4 815 -197 816 -587
		mu 0 4 500 501 502 503
		f 4 817 -200 818 -590
		mu 0 4 504 505 506 507
		f 4 -782 -203 -779 -592
		mu 0 4 429 428 423 422
		f 4 -784 -223 -781 -612
		mu 0 4 433 432 427 426
		f 4 -787 -240 -783 -629
		mu 0 4 441 440 431 430
		f 4 -806 -271 819 -659
		mu 0 4 481 480 508 509
		f 4 820 -289 -788 -678
		mu 0 4 510 511 443 442
		f 4 -791 -292 -821 -679
		mu 0 4 449 448 511 510
		f 4 -820 -301 -807 -689
		mu 0 4 509 508 483 482
		f 4 -793 -303 -790 -690
		mu 0 4 453 452 447 446
		f 4 -808 -312 -809 -700
		mu 0 4 485 484 487 486
		f 4 -795 -313 -792 -702
		mu 0 4 457 456 451 450
		f 4 -810 -323 -811 -711
		mu 0 4 489 488 491 490
		f 4 -813 -325 -814 -712
		mu 0 4 495 494 497 496
		f 4 -798 -334 -796 -722
		mu 0 4 463 462 459 458
		f 4 -815 -335 -816 -724
		mu 0 4 499 498 501 500
		f 4 -800 -345 -797 -733
		mu 0 4 467 466 461 460
		f 4 -817 -346 -818 -735
		mu 0 4 503 502 505 504
		f 4 -802 -356 -799 -744
		mu 0 4 471 470 465 464
		f 4 -819 -358 821 -746
		mu 0 4 507 506 512 513
		f 4 -822 -357 822 -747
		mu 0 4 514 515 516 517
		f 4 -823 -361 823 -748
		mu 0 4 517 516 518 519
		f 4 -824 -363 824 -750
		mu 0 4 519 518 520 521
		f 4 -825 -365 825 -752
		mu 0 4 521 520 522 523
		f 4 -826 -367 826 -754
		mu 0 4 523 522 524 525
		f 4 -827 -369 827 -756
		mu 0 4 525 524 526 527
		f 4 -828 -371 828 -758
		mu 0 4 527 526 528 529
		f 4 -829 -373 829 -760
		mu 0 4 529 528 530 531
		f 4 -830 -374 830 -763
		mu 0 4 531 530 532 533
		f 4 -831 -377 831 -764
		mu 0 4 533 532 534 535
		f 4 -832 -376 -801 -765
		mu 0 4 536 537 469 468
		f 4 -804 -379 -805 -766
		mu 0 4 475 474 479 478
		f 4 -789 -388 -785 -776
		mu 0 4 445 444 435 434
		f 4 832 833 834 835
		mu 0 4 538 539 540 541
		f 4 836 837 838 839
		mu 0 4 542 543 544 545
		f 4 840 841 842 843
		mu 0 4 546 547 548 549
		f 4 844 845 846 847
		mu 0 4 550 551 552 553
		f 4 848 849 850 851
		mu 0 4 554 555 556 557
		f 4 852 853 854 855
		mu 0 4 558 559 560 561
		f 4 856 857 858 -834
		mu 0 4 539 562 563 540
		f 4 859 860 861 -839
		mu 0 4 544 564 565 545
		f 4 862 863 864 -841
		mu 0 4 546 566 567 547
		f 4 865 866 867 -847
		mu 0 4 552 568 569 553
		f 4 868 869 870 -849
		mu 0 4 554 570 571 555
		f 4 871 872 873 -855
		mu 0 4 560 572 573 561
		f 4 874 875 876 877
		mu 0 4 574 575 576 577
		f 4 878 879 880 881
		mu 0 4 578 579 580 581
		f 4 882 883 884 885
		mu 0 4 582 583 584 585
		f 4 886 887 888 889
		mu 0 4 586 587 588 589
		f 4 890 891 892 893
		mu 0 4 590 591 592 593
		f 4 894 895 -891 896
		mu 0 4 594 595 591 590
		f 4 897 898 899 -884
		mu 0 4 583 596 597 584
		f 4 900 901 -888 902
		mu 0 4 598 599 588 587
		f 4 903 904 905 906
		mu 0 4 600 601 602 603
		f 4 907 908 909 910
		mu 0 4 604 605 606 607
		f 4 911 912 913 914
		mu 0 4 608 609 610 611
		f 4 915 916 917 918
		mu 0 4 612 613 614 615
		f 4 -905 919 920 921
		mu 0 4 602 601 616 617
		f 4 -909 922 923 924
		mu 0 4 606 605 618 619
		f 4 -913 925 926 927
		mu 0 4 610 609 620 621
		f 4 -917 928 929 930
		mu 0 4 614 613 622 623
		f 4 -927 931 932 933
		mu 0 4 621 620 624 625
		f 4 -930 934 935 936
		mu 0 4 623 622 626 627
		f 4 937 -833 938 -842
		mu 0 4 547 539 538 548
		f 4 939 -857 -938 -865
		mu 0 4 567 562 539 547
		f 4 -887 940 -906 941
		mu 0 4 587 586 603 602
		f 4 -903 -942 -922 942
		mu 0 4 598 587 602 617
		f 4 943 -848 944 -854
		mu 0 4 559 550 553 560
		f 4 945 -872 -945 -868
		mu 0 4 569 572 560 553
		f 4 -916 946 -910 947
		mu 0 4 613 612 607 606
		f 4 -929 -948 -925 948
		mu 0 4 622 613 606 619
		f 4 949 -921 950 951
		mu 0 4 628 617 616 629
		f 4 -935 -949 952 953
		mu 0 4 626 622 619 630
		f 4 954 -943 -950 955
		mu 0 4 631 598 617 628
		f 4 -953 -924 956 957
		mu 0 4 630 619 618 632
		f 4 958 959 960 961
		mu 0 4 633 634 635 636
		f 4 962 963 964 965
		mu 0 4 637 638 639 640
		f 4 -960 966 967 968
		mu 0 4 635 634 641 642
		f 4 -964 969 970 971
		mu 0 4 639 638 643 644
		f 4 972 -869 973 -877
		mu 0 4 576 570 554 577
		f 4 -912 974 -961 975
		mu 0 4 609 608 636 635
		f 4 -926 -976 -969 976
		mu 0 4 620 609 635 642
		f 4 977 978 979 -881
		mu 0 4 580 645 646 581
		f 4 980 981 -965 982
		mu 0 4 647 648 640 639
		f 4 983 -983 -972 984
		mu 0 4 649 647 639 644
		f 4 985 -844 986 -850
		mu 0 4 555 546 549 556
		f 4 987 -863 -986 -871
		mu 0 4 571 566 546 555
		f 4 -904 988 -914 989
		mu 0 4 601 600 611 610
		f 4 -920 -990 -928 990
		mu 0 4 616 601 610 621
		f 4 -951 -991 -934 991
		mu 0 4 629 616 621 625
		f 4 992 -856 993 994
		mu 0 4 650 558 561 578
		f 4 995 -879 -994 -874
		mu 0 4 573 579 578 561
		f 4 -963 996 -918 997
		mu 0 4 638 637 615 614
		f 4 -970 -998 -931 998
		mu 0 4 643 638 614 623
		f 4 999 -999 -937 1000
		mu 0 4 651 643 623 627
		f 4 1001 -968 1002 1003
		mu 0 4 652 642 641 653
		f 4 1004 -985 1005 1006
		mu 0 4 654 649 644 655
		f 4 -932 -977 -1002 1007
		mu 0 4 624 620 642 652
		f 4 -1006 -971 -1000 1008
		mu 0 4 655 644 643 651
		f 4 1009 -838 1010 -835
		mu 0 4 540 544 543 541
		f 4 1011 -860 -1010 -859
		mu 0 4 563 564 544 540
		f 4 -883 1012 -889 1013
		mu 0 4 583 582 589 588
		f 4 1014 -898 -1014 -902
		mu 0 4 599 596 583 588
		f 4 1015 -840 1016 -846
		mu 0 4 551 542 545 552
		f 4 1017 -866 -1017 -862
		mu 0 4 565 568 552 545
		f 4 -885 1018 -908 1019
		mu 0 4 585 584 605 604
		f 4 1020 -923 -1019 -900
		mu 0 4 597 618 605 584
		f 4 -955 1021 1022 -901
		mu 0 4 598 631 656 599
		f 4 1023 1024 -957 -1021
		mu 0 4 597 657 632 618
		f 4 1025 1026 -1015 -1023
		mu 0 4 656 658 596 599
		f 4 -899 1027 1028 -1024
		mu 0 4 597 596 659 657
		f 4 1029 -1027 1030 -892
		mu 0 4 591 596 658 592
		f 4 1031 -1028 -1030 -896
		mu 0 4 595 659 596 591
		f 4 1032 1033 -894 1034
		mu 0 4 660 661 590 593
		f 4 -897 -1034 1035 1036
		mu 0 4 594 590 661 662
		f 4 1037 1038 -1033 1039
		mu 0 4 663 664 661 660
		f 4 -1036 -1039 1040 1041
		mu 0 4 662 661 664 665;
	setAttr ".fc[500:999]"
		f 4 1042 1043 -1038 1044
		mu 0 4 666 667 664 663
		f 4 -1041 -1044 1045 1046
		mu 0 4 665 664 667 668
		f 4 1047 1048 1049 -1046
		mu 0 4 669 670 671 672
		f 4 1050 1051 1052 1053
		mu 0 4 673 674 675 676
		f 4 1054 -1048 1055 1056
		mu 0 4 677 670 669 678
		f 4 1057 1058 -1054 1059
		mu 0 4 679 680 673 676
		f 4 1060 1061 -1005 1062
		mu 0 4 681 682 649 654
		f 4 -1003 1063 1064 1065
		mu 0 4 653 641 683 684
		f 4 -984 -1062 1066 1067
		mu 0 4 647 649 682 685
		f 4 1068 -1064 -967 1069
		mu 0 4 686 683 641 634
		f 4 1070 1071 1072 1073
		mu 0 4 687 688 689 690
		f 4 1074 1075 1076 -1065
		mu 0 4 683 691 692 684
		f 4 -1073 1077 1078 1079
		mu 0 4 690 689 693 694
		f 4 1080 1081 -1075 -1069
		mu 0 4 686 695 691 683
		f 4 1082 1083 1084 1085
		mu 0 4 696 697 698 699
		f 4 1086 1087 1088 1089
		mu 0 4 700 701 702 703
		f 4 1090 -1086 1091 1092
		mu 0 4 704 696 699 705
		f 4 1093 1094 -1087 1095
		mu 0 4 706 707 701 700
		f 4 1096 1097 1098 1099
		mu 0 4 708 709 710 711
		f 4 1100 1101 1102 1103
		mu 0 4 712 713 714 715
		f 4 1104 -1100 1105 1106
		mu 0 4 716 708 711 717
		f 4 1107 1108 -1101 1109
		mu 0 4 718 719 713 712
		f 4 1110 1111 1112 1113
		mu 0 4 720 721 722 723
		f 4 1114 1115 1116 1117
		mu 0 4 724 725 726 727
		f 4 1118 -1114 1119 1120
		mu 0 4 728 720 723 729
		f 4 1121 1122 -1115 1123
		mu 0 4 730 731 725 724
		f 4 1124 1125 1126 1127
		mu 0 4 732 733 734 735
		f 4 1128 1129 1130 1131
		mu 0 4 736 737 738 739
		f 4 1132 -1128 1133 1134
		mu 0 4 740 732 735 741
		f 4 1135 1136 -1129 1137
		mu 0 4 742 743 737 736
		f 4 1138 1139 -1134 1140
		mu 0 4 744 745 741 735
		f 4 1141 1142 -1060 1143
		mu 0 4 746 747 679 676
		f 4 1144 -1141 -1127 1145
		mu 0 4 748 744 735 734
		f 4 1146 -1144 -1053 1147
		mu 0 4 749 746 676 675
		f 4 -981 -1068 1148 1149
		mu 0 4 648 647 685 750
		f 4 -1070 -959 1150 1151
		mu 0 4 686 634 633 751
		f 4 1152 -979 1153 1154
		mu 0 4 752 646 645 753
		f 4 1155 -875 1156 1157
		mu 0 4 754 575 574 755
		f 4 -1153 1158 1159 1160
		mu 0 4 646 752 756 757
		f 4 1161 1162 -1157 1163
		mu 0 4 758 759 755 574
		f 4 -1079 1164 1165 1166
		mu 0 4 694 693 760 761
		f 4 1167 -1081 -1152 1168
		mu 0 4 762 695 686 751
		f 4 1169 1170 1171 1172
		mu 0 4 763 764 765 766
		f 4 1173 1174 1175 -1158
		mu 0 4 755 767 768 754
		f 4 1176 -1074 1177 -1061
		mu 0 4 681 687 690 682
		f 4 -1178 -1080 1178 -1067
		mu 0 4 682 690 694 685
		f 4 -1179 -1167 1179 -1149
		mu 0 4 685 694 761 750
		f 4 1180 -1173 1181 -1155
		mu 0 4 753 763 766 752
		f 4 1182 -1090 1183 -1076
		mu 0 4 691 700 703 692
		f 4 1184 -1096 -1183 -1082
		mu 0 4 695 706 700 691
		f 4 1185 -1185 -1168 1186
		mu 0 4 769 706 695 762
		f 4 1187 1188 1189 -1175
		mu 0 4 767 770 771 768
		f 4 1190 -995 -882 1191
		mu 0 4 772 650 578 581
		f 4 -974 -852 1192 1193
		mu 0 4 577 554 557 773
		f 4 -980 -1161 1194 -1192
		mu 0 4 581 646 757 772
		f 4 1195 -1164 -878 -1194
		mu 0 4 773 758 574 577
		f 4 1196 -1093 1197 1198
		mu 0 4 774 704 705 775
		f 4 1199 -1094 -1186 1200
		mu 0 4 776 707 706 769
		f 4 1201 1202 1203 1204
		mu 0 4 777 778 779 780
		f 4 1205 1206 -1189 1207
		mu 0 4 781 782 771 770
		f 4 1208 1209 -1202 1210
		mu 0 4 783 784 778 777
		f 4 1211 -1208 1212 1213
		mu 0 4 785 781 770 786
		f 4 1214 -1107 1215 1216
		mu 0 4 787 716 717 788
		f 4 1217 -1108 1218 1219
		mu 0 4 789 719 718 790
		f 4 1220 1221 1222 1223
		mu 0 4 791 792 793 794
		f 4 1224 1225 1226 1227
		mu 0 4 795 796 797 798
		f 4 1228 -1221 1229 1230
		mu 0 4 799 792 791 800
		f 4 1231 1232 -1228 1233
		mu 0 4 801 802 795 798
		f 4 1234 -1121 1235 1236
		mu 0 4 803 728 729 804
		f 4 1237 -1122 1238 1239
		mu 0 4 805 731 730 806
		f 4 1240 1241 1242 1243
		mu 0 4 807 808 809 810
		f 4 1244 1245 1246 1247
		mu 0 4 811 812 813 814
		f 4 1248 -1241 1249 1250
		mu 0 4 815 808 807 816
		f 4 1251 1252 -1248 1253
		mu 0 4 817 818 811 814
		f 4 1254 -1135 1255 1256
		mu 0 4 819 740 741 820
		f 4 1257 -1136 1258 1259
		mu 0 4 821 743 742 822
		f 4 1260 1261 1262 1263
		mu 0 4 823 824 825 826
		f 4 1264 1265 1266 1267
		mu 0 4 827 828 829 830
		f 4 1268 1269 -1261 1270
		mu 0 4 831 832 824 823
		f 4 1271 -1268 1272 1273
		mu 0 4 833 827 830 834
		f 4 1274 1275 -1264 1276
		mu 0 4 835 836 823 826
		f 4 1277 1278 1279 1280
		mu 0 4 837 838 839 840
		f 4 1281 1282 -1271 -1276
		mu 0 4 836 841 831 823
		f 4 -1280 1283 1284 1285
		mu 0 4 840 839 842 843
		f 4 1286 1287 1288 1289
		mu 0 4 844 845 846 847
		f 4 1290 1291 1292 -1281
		mu 0 4 840 848 849 837
		f 4 1293 -1290 1294 1295
		mu 0 4 850 844 847 851
		f 4 1296 1297 -1291 -1286
		mu 0 4 843 852 848 840
		f 4 1298 -1159 -1182 1299
		mu 0 4 853 756 752 766
		f 4 -1174 -1163 1300 1301
		mu 0 4 767 755 759 854
		f 4 -1172 1302 1303 -1300
		mu 0 4 766 765 855 853
		f 4 1304 -1213 -1188 -1302
		mu 0 4 854 786 770 767
		f 4 -867 1305 -911 1306
		mu 0 4 569 568 604 607
		f 4 1307 -946 -1307 -947
		mu 0 4 612 572 569 607
		f 4 -873 -1308 -919 1308
		mu 0 4 573 572 612 615
		f 4 1309 -996 -1309 -997
		mu 0 4 637 579 573 615
		f 4 -880 -1310 -966 1310
		mu 0 4 580 579 637 640
		f 4 1311 -978 -1311 -982
		mu 0 4 648 645 580 640
		f 4 -1154 -1312 -1150 1312
		mu 0 4 753 645 648 750
		f 4 1313 -1181 -1313 -1180
		mu 0 4 761 763 753 750
		f 4 1314 -1170 -1314 -1166
		mu 0 4 760 764 763 761
		f 4 -1204 1315 -1199 1316
		mu 0 4 780 779 774 775
		f 4 -1223 1317 -1217 1318
		mu 0 4 794 793 787 788
		f 4 -1243 1319 -1237 1320
		mu 0 4 810 809 803 804
		f 4 -1263 1321 -1257 1322
		mu 0 4 826 825 819 820
		f 4 1323 -1266 1324 -1260
		mu 0 4 822 829 828 821
		f 4 1325 -1246 1326 -1240
		mu 0 4 806 813 812 805
		f 4 1327 -1226 1328 -1220
		mu 0 4 790 797 796 789
		f 4 1329 -1207 1330 -1201
		mu 0 4 769 771 782 776
		f 4 -1190 -1330 -1187 1331
		mu 0 4 768 771 769 762
		f 4 -1176 -1332 -1169 1332
		mu 0 4 754 768 762 751
		f 4 1333 -1156 -1333 -1151
		mu 0 4 633 575 754 751
		f 4 -876 -1334 -962 1334
		mu 0 4 576 575 633 636
		f 4 1335 -973 -1335 -975
		mu 0 4 608 570 576 636
		f 4 -870 -1336 -915 1336
		mu 0 4 571 570 608 611
		f 4 1337 -988 -1337 -989
		mu 0 4 600 566 571 611
		f 4 -864 -1338 -907 1338
		mu 0 4 567 566 600 603
		f 4 1339 -940 -1339 -941
		mu 0 4 586 562 567 603
		f 4 -858 -1340 -890 1340
		mu 0 4 563 562 586 589
		f 4 1341 -1012 -1341 -1013
		mu 0 4 582 564 563 589
		f 4 -861 -1342 -886 1342
		mu 0 4 565 564 582 585
		f 4 -1018 -1343 -1020 -1306
		mu 0 4 568 565 585 604
		f 4 1343 -1277 -1323 1344
		mu 0 4 856 835 826 820
		f 4 1345 -1278 1346 1347
		mu 0 4 857 838 837 858
		f 4 1348 -1345 -1256 -1140
		mu 0 4 745 856 820 741
		f 4 1349 -1348 1350 -1143
		mu 0 4 747 857 858 679
		f 4 -1288 1351 1352 1353
		mu 0 4 846 845 859 860
		f 4 1354 1355 -1347 -1293
		mu 0 4 849 861 858 837
		f 4 -1353 1356 -1057 1357
		mu 0 4 860 859 677 678
		f 4 1358 -1058 -1351 -1356
		mu 0 4 861 680 679 858
		f 4 1359 1360 1361 1362
		mu 0 4 862 863 864 865
		f 4 1363 1364 1365 1366
		mu 0 4 866 867 868 869
		f 4 1367 1368 1369 1370
		mu 0 4 870 871 872 873
		f 4 1371 1372 1373 1374
		mu 0 4 874 875 876 877
		f 4 1375 1376 1377 1378
		mu 0 4 878 879 880 881
		f 4 1379 1380 1381 1382
		mu 0 4 882 883 884 885
		f 4 -1362 1383 1384 1385
		mu 0 4 865 864 886 887
		f 4 -1365 1386 1387 1388
		mu 0 4 868 867 888 889
		f 4 -1371 1389 1390 1391
		mu 0 4 870 873 890 891
		f 4 -1373 1392 1393 1394
		mu 0 4 876 875 892 893
		f 4 -1379 1395 1396 1397
		mu 0 4 878 881 894 895
		f 4 -1381 1398 1399 1400
		mu 0 4 884 883 896 897
		f 4 1401 1402 1403 1404
		mu 0 4 898 899 900 901
		f 4 1405 1406 1407 1408
		mu 0 4 902 903 904 905
		f 4 1409 1410 1411 1412
		mu 0 4 906 907 908 909
		f 4 1413 1414 1415 1416
		mu 0 4 910 911 912 913
		f 4 1417 1418 1419 1420
		mu 0 4 914 915 916 917
		f 4 1421 -1421 1422 1423
		mu 0 4 918 914 917 919
		f 4 -1412 1424 1425 1426
		mu 0 4 909 908 920 921
		f 4 1427 -1416 1428 1429
		mu 0 4 922 913 912 923
		f 4 1430 1431 1432 1433
		mu 0 4 924 925 926 927
		f 4 1434 1435 1436 1437
		mu 0 4 928 929 930 931
		f 4 1438 1439 1440 1441
		mu 0 4 932 933 934 935
		f 4 1442 1443 1444 1445
		mu 0 4 936 937 938 939
		f 4 1446 1447 1448 -1433
		mu 0 4 926 940 941 927
		f 4 1449 1450 1451 -1437
		mu 0 4 930 942 943 931
		f 4 1452 1453 1454 -1441
		mu 0 4 934 944 945 935
		f 4 1455 1456 1457 -1445
		mu 0 4 938 946 947 939
		f 4 1458 1459 1460 -1454
		mu 0 4 944 948 949 945
		f 4 1461 1462 1463 -1457
		mu 0 4 946 950 951 947
		f 4 -1370 1464 -1363 1465
		mu 0 4 873 872 862 865
		f 4 -1390 -1466 -1386 1466
		mu 0 4 890 873 865 887
		f 4 1467 -1432 1468 -1417
		mu 0 4 913 926 925 910
		f 4 1469 -1447 -1468 -1428
		mu 0 4 922 940 926 913
		f 4 -1382 1470 -1372 1471
		mu 0 4 885 884 875 874
		f 4 -1393 -1471 -1401 1472
		mu 0 4 892 875 884 897
		f 4 1473 -1436 1474 -1446
		mu 0 4 939 930 929 936
		f 4 1475 -1450 -1474 -1458
		mu 0 4 947 942 930 939
		f 4 1476 1477 -1448 1478
		mu 0 4 952 953 941 940
		f 4 1479 1480 -1476 -1464
		mu 0 4 951 954 942 947
		f 4 1481 -1479 -1470 1482
		mu 0 4 955 952 940 922
		f 4 1483 1484 -1451 -1481
		mu 0 4 954 956 943 942
		f 4 1485 1486 1487 1488
		mu 0 4 957 958 959 960
		f 4 1489 1490 1491 1492
		mu 0 4 961 962 963 964
		f 4 1493 1494 1495 -1488
		mu 0 4 959 965 966 960
		f 4 1496 1497 1498 -1492
		mu 0 4 963 967 968 964
		f 4 -1403 1499 -1398 1500
		mu 0 4 900 899 878 895
		f 4 1501 -1487 1502 -1442
		mu 0 4 935 959 958 932
		f 4 1503 -1494 -1502 -1455
		mu 0 4 945 965 959 935
		f 4 -1407 1504 1505 1506
		mu 0 4 904 903 969 970
		f 4 1507 -1491 1508 1509
		mu 0 4 971 963 962 972
		f 4 1510 -1497 -1508 1511
		mu 0 4 973 967 963 971
		f 4 -1378 1512 -1368 1513
		mu 0 4 881 880 871 870
		f 4 -1396 -1514 -1392 1514
		mu 0 4 894 881 870 891
		f 4 1515 -1440 1516 -1434
		mu 0 4 927 934 933 924
		f 4 1517 -1453 -1516 -1449
		mu 0 4 941 944 934 927
		f 4 1518 -1459 -1518 -1478
		mu 0 4 953 948 944 941
		f 4 1519 1520 -1380 1521
		mu 0 4 974 902 883 882
		f 4 -1399 -1521 -1409 1522
		mu 0 4 896 883 902 905
		f 4 1523 -1444 1524 -1493
		mu 0 4 964 938 937 961
		f 4 1525 -1456 -1524 -1499
		mu 0 4 968 946 938 964
		f 4 1526 -1462 -1526 1527
		mu 0 4 975 950 946 968
		f 4 1528 1529 -1495 1530
		mu 0 4 976 977 966 965
		f 4 1531 1532 -1511 1533
		mu 0 4 978 979 967 973
		f 4 1534 -1531 -1504 -1461
		mu 0 4 949 976 965 945
		f 4 1535 -1528 -1498 -1533
		mu 0 4 979 975 968 967
		f 4 -1361 1536 -1366 1537
		mu 0 4 864 863 869 868
		f 4 -1384 -1538 -1389 1538
		mu 0 4 886 864 868 889
		f 4 1539 -1415 1540 -1413
		mu 0 4 909 912 911 906
		f 4 -1429 -1540 -1427 1541
		mu 0 4 923 912 909 921
		f 4 -1374 1542 -1364 1543
		mu 0 4 877 876 867 866
		f 4 -1387 -1543 -1395 1544
		mu 0 4 888 867 876 893
		f 4 1545 -1438 1546 -1411
		mu 0 4 907 928 931 908
		f 4 -1425 -1547 -1452 1547
		mu 0 4 920 908 931 943
		f 4 -1430 1548 1549 -1483
		mu 0 4 922 923 980 955
		f 4 -1548 -1485 1550 1551
		mu 0 4 920 943 956 981
		f 4 -1549 -1542 1552 1553
		mu 0 4 980 923 921 982
		f 4 -1552 1554 1555 -1426
		mu 0 4 920 981 983 921
		f 4 -1420 1556 -1553 1557
		mu 0 4 917 916 982 921
		f 4 -1423 -1558 -1556 1558
		mu 0 4 919 917 921 983
		f 4 1559 -1418 1560 1561
		mu 0 4 984 915 914 985
		f 4 1562 1563 -1561 -1422
		mu 0 4 918 986 985 914
		f 4 1564 -1562 1565 1566
		mu 0 4 987 984 985 988
		f 4 1567 1568 -1566 -1564
		mu 0 4 986 989 988 985
		f 4 1569 -1567 1570 1571
		mu 0 4 990 987 988 991
		f 4 1572 1573 -1571 -1569
		mu 0 4 989 992 991 988
		f 4 -1574 1574 1575 1576
		mu 0 4 993 994 995 996
		f 4 1577 1578 1579 1580
		mu 0 4 997 998 999 1000
		f 4 1581 1582 1583 -1577
		mu 0 4 996 1001 1002 993
		f 4 1584 -1579 1585 1586
		mu 0 4 1003 999 998 1004
		f 4 1587 -1534 1588 1589
		mu 0 4 1005 978 973 1006
		f 4 1590 1591 1592 -1530
		mu 0 4 977 1007 1008 966
		f 4 1593 1594 -1589 -1512
		mu 0 4 971 1009 1006 973
		f 4 1595 -1496 -1593 1596
		mu 0 4 1010 960 966 1008
		f 4 1597 1598 1599 1600
		mu 0 4 1011 1012 1013 1014
		f 4 -1592 1601 1602 1603
		mu 0 4 1008 1007 1015 1016
		f 4 1604 1605 1606 -1599
		mu 0 4 1012 1017 1018 1013
		f 4 -1597 -1604 1607 1608
		mu 0 4 1010 1008 1016 1019
		f 4 1609 1610 1611 1612
		mu 0 4 1020 1021 1022 1023
		f 4 1613 1614 1615 1616
		mu 0 4 1024 1025 1026 1027
		f 4 1617 1618 1619 -1611
		mu 0 4 1021 1028 1029 1022
		f 4 1620 -1617 1621 1622
		mu 0 4 1030 1024 1027 1031
		f 4 1623 1624 1625 1626
		mu 0 4 1032 1033 1034 1035
		f 4 1627 1628 1629 1630
		mu 0 4 1036 1037 1038 1039
		f 4 1631 1632 1633 -1625
		mu 0 4 1033 1040 1041 1034
		f 4 1634 -1631 1635 1636
		mu 0 4 1042 1036 1039 1043
		f 4 1637 1638 1639 1640
		mu 0 4 1044 1045 1046 1047
		f 4 1641 1642 1643 1644
		mu 0 4 1048 1049 1050 1051
		f 4 1645 1646 1647 -1639
		mu 0 4 1045 1052 1053 1046
		f 4 1648 -1645 1649 1650
		mu 0 4 1054 1048 1051 1055
		f 4 1651 1652 1653 1654
		mu 0 4 1056 1057 1058 1059
		f 4 1655 1656 1657 1658
		mu 0 4 1060 1061 1062 1063
		f 4 1659 1660 1661 -1653
		mu 0 4 1057 1064 1065 1058
		f 4 1662 -1659 1663 1664
		mu 0 4 1066 1060 1063 1067
		f 4 1665 1666 -1662 1667
		mu 0 4 1068 1069 1058 1065
		f 4 1668 1669 -1585 1670
		mu 0 4 1070 1071 999 1003
		f 4 1671 1672 -1654 -1667
		mu 0 4 1069 1072 1059 1058
		f 4 1673 1674 -1580 -1670
		mu 0 4 1071 1073 1000 999
		f 4 1675 1676 -1594 -1510
		mu 0 4 972 1074 1009 971
		f 4 1677 1678 -1489 -1596
		mu 0 4 1010 1075 957 960
		f 4 1679 1680 -1506 1681
		mu 0 4 1076 1077 970 969
		f 4 1682 1683 -1405 1684
		mu 0 4 1078 1079 898 901
		f 4 1685 1686 1687 -1682
		mu 0 4 969 1080 1081 1076
		f 4 1688 -1684 1689 1690
		mu 0 4 1082 898 1079 1083
		f 4 1691 1692 1693 -1606
		mu 0 4 1017 1084 1085 1018
		f 4 1694 -1678 -1609 1695
		mu 0 4 1086 1075 1010 1019
		f 4 1696 1697 1698 1699
		mu 0 4 1087 1088 1089 1090
		f 4 -1683 1700 1701 1702
		mu 0 4 1079 1078 1091 1092
		f 4 -1590 1703 -1598 1704
		mu 0 4 1005 1006 1012 1011
		f 4 -1595 1705 -1605 -1704
		mu 0 4 1006 1009 1017 1012
		f 4 -1677 1706 -1692 -1706
		mu 0 4 1009 1074 1084 1017
		f 4 -1680 1707 -1697 1708
		mu 0 4 1077 1076 1088 1087
		f 4 -1603 1709 -1614 1710
		mu 0 4 1016 1015 1025 1024
		f 4 -1608 -1711 -1621 1711
		mu 0 4 1019 1016 1024 1030
		f 4 1712 -1696 -1712 1713
		mu 0 4 1093 1086 1019 1030
		f 4 -1702 1714 1715 1716
		mu 0 4 1092 1091 1094 1095
		f 4 1717 -1406 -1520 1718
		mu 0 4 1096 903 902 974
		f 4 1719 1720 -1376 -1500
		mu 0 4 899 1097 879 878
		f 4 -1718 1721 -1686 -1505
		mu 0 4 903 1096 1080 969
		f 4 -1720 -1402 -1689 1722
		mu 0 4 1097 899 898 1082
		f 4 1723 1724 1725 -1619
		mu 0 4 1028 1098 1099 1029
		f 4 1726 1727 -1714 -1623
		mu 0 4 1031 1100 1093 1030
		f 4 1728 1729 1730 1731
		mu 0 4 1101 1102 1103 1104
		f 4 1732 1733 -1716 1734
		mu 0 4 1105 1106 1095 1094
		f 4 1735 -1732 1736 1737
		mu 0 4 1107 1101 1104 1108
		f 4 1738 1739 1740 -1734
		mu 0 4 1106 1109 1110 1095
		f 4 1741 1742 1743 -1633
		mu 0 4 1040 1111 1112 1041
		f 4 1744 1745 1746 -1637
		mu 0 4 1043 1113 1114 1042
		f 4 1747 1748 1749 1750
		mu 0 4 1115 1116 1117 1118
		f 4 1751 1752 1753 1754
		mu 0 4 1119 1120 1121 1122
		f 4 1755 1756 1757 -1751
		mu 0 4 1118 1123 1124 1115
		f 4 1758 -1753 1759 1760
		mu 0 4 1125 1121 1120 1126
		f 4 1761 1762 1763 -1647
		mu 0 4 1052 1127 1128 1053
		f 4 1764 1765 1766 -1651
		mu 0 4 1055 1129 1130 1054
		f 4 1767 1768 1769 1770
		mu 0 4 1131 1132 1133 1134
		f 4 1771 1772 1773 1774
		mu 0 4 1135 1136 1137 1138
		f 4 1775 1776 1777 -1771
		mu 0 4 1134 1139 1140 1131
		f 4 1778 -1773 1779 1780
		mu 0 4 1141 1137 1136 1142
		f 4 1781 1782 1783 -1661
		mu 0 4 1064 1143 1144 1065
		f 4 1784 1785 1786 -1665
		mu 0 4 1067 1145 1146 1066
		f 4 1787 1788 1789 1790
		mu 0 4 1147 1148 1149 1150
		f 4 1791 1792 1793 1794
		mu 0 4 1151 1152 1153 1154
		f 4 1795 -1791 1796 1797
		mu 0 4 1155 1147 1150 1156
		f 4 1798 1799 1800 -1793
		mu 0 4 1152 1157 1158 1153
		f 4 1801 1802 -1788 1803
		mu 0 4 1159 1160 1148 1147
		f 4 1804 1805 1806 1807
		mu 0 4 1161 1162 1163 1164
		f 4 1808 -1804 -1796 1809
		mu 0 4 1165 1159 1147 1155
		f 4 1810 1811 1812 -1806
		mu 0 4 1162 1166 1167 1163
		f 4 1813 1814 1815 1816
		mu 0 4 1168 1169 1170 1171
		f 4 -1805 1817 1818 1819
		mu 0 4 1162 1161 1172 1173
		f 4 1820 1821 1822 -1815
		mu 0 4 1169 1174 1175 1170
		f 4 -1811 -1820 1823 1824
		mu 0 4 1166 1162 1173 1176
		f 4 1825 -1708 -1688 1826
		mu 0 4 1177 1088 1076 1081
		f 4 1827 1828 -1690 -1703
		mu 0 4 1092 1178 1083 1079
		f 4 -1826 1829 1830 -1698
		mu 0 4 1088 1177 1179 1089
		f 4 -1828 -1717 -1741 1831
		mu 0 4 1178 1092 1095 1110
		f 4 1832 -1435 1833 -1394
		mu 0 4 892 929 928 893
		f 4 -1475 -1833 -1473 1834
		mu 0 4 936 929 892 897
		f 4 1835 -1443 -1835 -1400
		mu 0 4 896 937 936 897
		f 4 -1525 -1836 -1523 1836
		mu 0 4 961 937 896 905
		f 4 1837 -1490 -1837 -1408
		mu 0 4 904 962 961 905
		f 4 -1509 -1838 -1507 1838
		mu 0 4 972 962 904 970
		f 4 1839 -1676 -1839 -1681
		mu 0 4 1077 1074 972 970
		f 4 -1707 -1840 -1709 1840
		mu 0 4 1084 1074 1077 1087
		f 4 -1693 -1841 -1700 1841
		mu 0 4 1085 1084 1087 1090
		f 4 1842 -1725 1843 -1730
		mu 0 4 1102 1099 1098 1103
		f 4 1844 -1743 1845 -1749
		mu 0 4 1116 1112 1111 1117
		f 4 1846 -1763 1847 -1769
		mu 0 4 1132 1128 1127 1133
		f 4 1848 -1783 1849 -1789
		mu 0 4 1148 1144 1143 1149
		f 4 -1786 1850 -1795 1851
		mu 0 4 1146 1145 1151 1154
		f 4 -1766 1852 -1775 1853
		mu 0 4 1130 1129 1135 1138
		f 4 -1746 1854 -1755 1855
		mu 0 4 1114 1113 1119 1122
		f 4 -1728 1856 -1735 1857
		mu 0 4 1093 1100 1105 1094
		f 4 1858 -1713 -1858 -1715
		mu 0 4 1091 1086 1093 1094
		f 4 1859 -1695 -1859 -1701
		mu 0 4 1078 1075 1086 1091
		f 4 -1679 -1860 -1685 1860
		mu 0 4 957 1075 1078 901
		f 4 1861 -1486 -1861 -1404
		mu 0 4 900 958 957 901
		f 4 -1503 -1862 -1501 1862
		mu 0 4 932 958 900 895
		f 4 1863 -1439 -1863 -1397
		mu 0 4 894 933 932 895
		f 4 -1517 -1864 -1515 1864
		mu 0 4 924 933 894 891
		f 4 1865 -1431 -1865 -1391
		mu 0 4 890 925 924 891
		f 4 -1469 -1866 -1467 1866
		mu 0 4 910 925 890 887
		f 4 1867 -1414 -1867 -1385
		mu 0 4 886 911 910 887
		f 4 -1541 -1868 -1539 1868
		mu 0 4 906 911 886 889
		f 4 1869 -1410 -1869 -1388
		mu 0 4 888 907 906 889
		f 4 -1834 -1546 -1870 -1545
		mu 0 4 893 928 907 888
		f 4 1870 1871 -1849 -1803
		mu 0 4 1160 1180 1144 1148
		f 4 1872 1873 1874 -1808
		mu 0 4 1164 1181 1182 1161
		f 4 1875 -1668 -1784 -1872
		mu 0 4 1180 1068 1065 1144
		f 4 1876 -1671 1877 -1874
		mu 0 4 1181 1070 1003 1182
		f 4 1878 1879 1880 -1817
		mu 0 4 1171 1183 1184 1168
		f 4 1881 -1818 -1875 1882
		mu 0 4 1185 1172 1161 1182
		f 4 1883 -1583 1884 -1880
		mu 0 4 1183 1002 1001 1184
		f 4 1885 -1883 -1878 -1587
		mu 0 4 1004 1185 1182 1003
		f 4 1886 -836 1887 -1360
		mu 0 4 1186 1187 1188 1189
		f 4 1888 -837 1889 -1367
		mu 0 4 1190 1191 1192 1193
		f 4 1890 -843 1891 -1369
		mu 0 4 1194 1195 1196 1197
		f 4 1892 -845 1893 -1375
		mu 0 4 1198 1199 1200 1201
		f 4 1894 -851 1895 -1377
		mu 0 4 1202 1203 1204 1205
		f 4 1896 -853 1897 -1383
		mu 0 4 1206 1207 1208 1209
		f 4 1898 -893 1899 -1419
		mu 0 4 1210 1211 1212 1213
		f 4 1900 -895 1901 -1424
		mu 0 4 1214 1215 1216 1217
		f 4 1902 -933 1903 -1460
		mu 0 4 1218 1219 1220 1221
		f 4 1904 -936 1905 -1463
		mu 0 4 1222 1223 1224 1225
		f 4 -1892 -939 -1887 -1465
		mu 0 4 1197 1196 1187 1186
		f 4 -1894 -944 -1897 -1472
		mu 0 4 1201 1200 1207 1206
		f 4 1906 -952 1907 -1477
		mu 0 4 1226 1227 1228 1229
		f 4 -1906 -954 1908 -1480
		mu 0 4 1225 1224 1230 1231
		f 4 1909 -956 -1907 -1482
		mu 0 4 1232 1233 1227 1226
		f 4 -1909 -958 1910 -1484
		mu 0 4 1231 1230 1234 1235
		f 4 -1896 -987 -1891 -1513
		mu 0 4 1205 1204 1195 1194
		f 4 -1908 -992 -1903 -1519
		mu 0 4 1229 1228 1219 1218
		f 4 -1898 -993 1911 -1522
		mu 0 4 1209 1208 1236 1237
		f 4 1912 -1001 -1905 -1527
		mu 0 4 1238 1239 1223 1222
		f 4 1913 -1004 1914 -1529
		mu 0 4 1240 1241 1242 1243
		f 4 1915 -1007 1916 -1532
		mu 0 4 1244 1245 1246 1247
		f 4 -1904 -1008 -1914 -1535
		mu 0 4 1221 1220 1241 1240
		f 4 -1917 -1009 -1913 -1536
		mu 0 4 1247 1246 1239 1238
		f 4 -1888 -1011 -1889 -1537
		mu 0 4 1189 1188 1191 1190
		f 4 -1890 -1016 -1893 -1544
		mu 0 4 1193 1192 1199 1198
		f 4 1917 -1022 -1910 -1550
		mu 0 4 1248 1249 1233 1232
		f 4 -1911 -1025 1918 -1551
		mu 0 4 1235 1234 1250 1251
		f 4 1919 -1026 -1918 -1554
		mu 0 4 1252 1253 1249 1248
		f 4 -1919 -1029 1920 -1555
		mu 0 4 1251 1250 1254 1255
		f 4 -1900 -1031 -1920 -1557
		mu 0 4 1213 1212 1253 1252
		f 4 -1921 -1032 -1901 -1559
		mu 0 4 1255 1254 1215 1214
		f 4 1921 -1035 -1899 -1560
		mu 0 4 1256 1257 1211 1210
		f 4 -1902 -1037 1922 -1563
		mu 0 4 1217 1216 1258 1259
		f 4 1923 -1040 -1922 -1565
		mu 0 4 1260 1261 1257 1256
		f 4 -1923 -1042 1924 -1568
		mu 0 4 1259 1258 1262 1263
		f 4 1925 -1045 -1924 -1570
		mu 0 4 1264 1265 1261 1260
		f 4 -1925 -1047 1926 -1573
		mu 0 4 1263 1262 1266 1267
		f 4 -1927 -1050 1927 -1575
		mu 0 4 1268 1269 1270 1271
		f 4 1928 -1052 1929 -1581
		mu 0 4 1272 1273 1274 1275
		f 4 1930 -1063 -1916 -1588
		mu 0 4 1276 1277 1245 1244
		f 4 -1915 -1066 1931 -1591
		mu 0 4 1243 1242 1278 1279
		f 4 1932 -1071 1933 -1601
		mu 0 4 1280 1281 1282 1283
		f 4 -1932 -1077 1934 -1602
		mu 0 4 1279 1278 1284 1285
		f 4 1935 -1084 1936 -1613
		mu 0 4 1286 1287 1288 1289
		f 4 1937 -1089 1938 -1615
		mu 0 4 1290 1291 1292 1293
		f 4 1939 -1098 1940 -1627
		mu 0 4 1294 1295 1296 1297
		f 4 1941 -1103 1942 -1629
		mu 0 4 1298 1299 1300 1301
		f 4 1943 -1112 1944 -1641
		mu 0 4 1302 1303 1304 1305
		f 4 1945 -1117 1946 -1643
		mu 0 4 1306 1307 1308 1309
		f 4 1947 -1126 1948 -1655
		mu 0 4 1310 1311 1312 1313
		f 4 1949 -1131 1950 -1657
		mu 0 4 1314 1315 1316 1317
		f 4 1951 -1146 -1948 -1673
		mu 0 4 1318 1319 1311 1310
		f 4 1952 -1148 -1929 -1675
		mu 0 4 1320 1321 1273 1272
		f 4 1953 -1160 1954 -1687
		mu 0 4 1322 1323 1324 1325
		f 4 1955 -1162 1956 -1691
		mu 0 4 1326 1327 1328 1329
		f 4 -1934 -1177 -1931 -1705
		mu 0 4 1283 1282 1277 1276
		f 4 -1935 -1184 -1938 -1710
		mu 0 4 1285 1284 1291 1290
		f 4 -1912 -1191 1957 -1719
		mu 0 4 1237 1236 1330 1331
		f 4 1958 -1193 -1895 -1721
		mu 0 4 1332 1333 1203 1202
		f 4 -1958 -1195 -1954 -1722
		mu 0 4 1331 1330 1323 1322
		f 4 -1957 -1196 -1959 -1723
		mu 0 4 1329 1328 1333 1332
		f 4 1959 -1209 1960 -1738
		mu 0 4 1334 1335 1336 1337
		f 4 1961 -1214 1962 -1740
		mu 0 4 1338 1339 1340 1341
		f 4 1963 -1231 1964 -1757
		mu 0 4 1342 1343 1344 1345
		f 4 1965 -1232 1966 -1761
		mu 0 4 1346 1347 1348 1349
		f 4 1967 -1251 1968 -1777
		mu 0 4 1350 1351 1352 1353
		f 4 1969 -1252 1970 -1781
		mu 0 4 1354 1355 1356 1357
		f 4 1971 -1269 1972 -1798
		mu 0 4 1358 1359 1360 1361
		f 4 1973 -1274 1974 -1800
		mu 0 4 1362 1363 1364 1365
		f 4 -1973 -1283 1975 -1810
		mu 0 4 1361 1360 1366 1367
		f 4 1976 -1285 1977 -1812
		mu 0 4 1368 1369 1370 1371
		f 4 1978 -1296 1979 -1822
		mu 0 4 1372 1373 1374 1375
		f 4 1980 -1297 -1977 -1825
		mu 0 4 1376 1377 1369 1368
		f 4 -1955 -1299 1981 -1827
		mu 0 4 1325 1324 1378 1379
		f 4 1982 -1301 -1956 -1829
		mu 0 4 1380 1381 1327 1326
		f 4 -1982 -1304 1983 -1830
		mu 0 4 1379 1378 1382 1383
		f 4 -1963 -1305 -1983 -1832
		mu 0 4 1341 1340 1381 1380
		f 4 -1930 1984 -1926 1985
		mu 0 4 1275 1274 1384 1385
		f 4 -1572 1986 -1578 -1986
		mu 0 4 1386 1387 998 997
		f 4 -1586 -1987 -1584 1987
		mu 0 4 1004 998 1387 1388
		f 4 -1884 1988 -1886 -1988
		mu 0 4 1388 1389 1185 1004
		f 4 -1879 1989 -1882 -1989
		mu 0 4 1389 1390 1172 1185
		f 4 -1819 -1990 -1816 1990
		mu 0 4 1173 1172 1390 1391
		f 4 -1824 -1991 -1823 1991
		mu 0 4 1176 1173 1391 1392
		f 4 -1980 1992 -1981 -1992
		mu 0 4 1393 1394 1377 1376
		f 4 -1298 -1993 -1295 1993
		mu 0 4 848 852 1395 1396
		f 4 -1292 -1994 -1289 1994
		mu 0 4 849 848 1396 1397
		f 4 1995 -1355 -1995 -1354
		mu 0 4 1398 861 849 1397
		f 4 1996 -1359 -1996 -1358
		mu 0 4 1399 680 861 1398
		f 4 -1059 -1997 -1056 1997
		mu 0 4 673 680 1399 1400
		f 4 -1985 -1051 -1998 -1043
		mu 0 4 1401 674 673 1400
		f 4 -1928 1998 1999 2000
		mu 0 4 1271 1270 1402 1403
		f 4 -1576 -2001 2001 2002
		mu 0 4 996 995 1404 1405
		f 4 2003 2004 -1582 -2003
		mu 0 4 1405 1406 1001 996
		f 4 -1885 -2005 2005 2006
		mu 0 4 1184 1001 1406 1407
		f 4 -1881 -2007 2007 2008
		mu 0 4 1168 1184 1407 1408
		f 4 2009 2010 -1814 -2009
		mu 0 4 1408 1409 1169 1168
		f 4 2011 2012 -1821 -2011
		mu 0 4 1409 1410 1174 1169
		f 4 2013 2014 -1979 -2013
		mu 0 4 1411 1412 1373 1372
		f 4 2015 -1294 -2015 2016
		mu 0 4 1413 844 850 1414
		f 4 2017 -1287 -2016 2018
		mu 0 4 1415 845 844 1413
		f 4 -1352 -2018 2019 2020
		mu 0 4 859 845 1415 1416
		f 4 -1357 -2021 2021 2022
		mu 0 4 677 859 1416 1417
		f 4 2023 -1055 -2023 2024
		mu 0 4 1418 670 677 1417
		f 4 -1049 -2024 2025 -1999
		mu 0 4 671 670 1418 1419
		f 4 -2022 2026 -1349 2027
		mu 0 4 1417 1416 856 745
		f 4 -2020 2028 -1344 -2027
		mu 0 4 1416 1415 835 856
		f 4 2029 -1275 -2029 -2019
		mu 0 4 1413 836 835 1415
		f 4 2030 -1282 -2030 -2017
		mu 0 4 1414 841 836 1413
		f 4 -1976 -2031 -2014 2031
		mu 0 4 1367 1366 1412 1411
		f 4 -2012 2032 -1809 -2032
		mu 0 4 1410 1409 1159 1165
		f 4 -2010 2033 -1802 -2033
		mu 0 4 1409 1408 1160 1159
		f 4 2034 -1871 -2034 -2008
		mu 0 4 1407 1180 1160 1408
		f 4 2035 -1876 -2035 -2006
		mu 0 4 1406 1068 1180 1407
		f 4 2036 -1666 -2036 -2004
		mu 0 4 1405 1069 1068 1406
		f 4 2037 -1672 -2037 -2002
		mu 0 4 1404 1072 1069 1405
		f 4 -2000 2038 -1952 -2038
		mu 0 4 1403 1402 1319 1318
		f 4 -2026 2039 -1145 -2039
		mu 0 4 1419 1418 744 748
		f 4 -2025 -2028 -1139 -2040
		mu 0 4 1418 1417 745 744
		f 4 2040 2041 -1350 2042
		mu 0 4 1420 1421 857 747
		f 4 2043 2044 -1346 -2042
		mu 0 4 1421 1422 838 857
		f 4 -1279 -2045 2045 2046
		mu 0 4 839 838 1422 1423
		f 4 -1284 -2047 2047 2048
		mu 0 4 842 839 1423 1424
		f 4 -1978 -2049 2049 2050
		mu 0 4 1371 1370 1425 1426
		f 4 -1813 -2051 2051 2052
		mu 0 4 1163 1167 1427 1428
		f 4 -1807 -2053 2053 2054
		mu 0 4 1164 1163 1428 1429
		f 4 2055 -1873 -2055 2056
		mu 0 4 1430 1181 1164 1429
		f 4 2057 -1877 -2056 2058
		mu 0 4 1431 1070 1181 1430
		f 4 2059 -1669 -2058 2060
		mu 0 4 1432 1071 1070 1431
		f 4 2061 -1674 -2060 2062
		mu 0 4 1433 1073 1071 1432
		f 4 2063 2064 -1953 -2062
		mu 0 4 1434 1435 1321 1320
		f 4 2065 2066 -1147 -2065
		mu 0 4 1436 1437 746 749
		f 4 2067 -2043 -1142 -2067
		mu 0 4 1437 1420 747 746
		f 4 -1949 2068 -1944 2069
		mu 0 4 1313 1312 1303 1302
		f 4 -1640 2070 -1652 -2070
		mu 0 4 1047 1046 1057 1056
		f 4 -1648 2071 -1660 -2071
		mu 0 4 1046 1053 1064 1057
		f 4 2072 -1782 -2072 -1764
		mu 0 4 1128 1143 1064 1053
		f 4 -1850 -2073 -1847 2073
		mu 0 4 1149 1143 1128 1132
		f 4 -1790 -2074 -1768 2074
		mu 0 4 1150 1149 1132 1131
		f 4 -1797 -2075 -1778 2075
		mu 0 4 1156 1150 1131 1140
		f 4 -1969 2076 -1972 -2076
		mu 0 4 1353 1352 1359 1358
		f 4 -1270 -2077 -1250 2077
		mu 0 4 824 832 816 807
		f 4 -1262 -2078 -1244 2078
		mu 0 4 825 824 807 810
		f 4 -1322 -2079 -1321 2079
		mu 0 4 819 825 810 804
		f 4 -1236 2080 -1255 -2080
		mu 0 4 804 729 740 819
		f 4 2081 -1133 -2081 -1120
		mu 0 4 723 732 740 729
		f 4 -2069 -1125 -2082 -1113
		mu 0 4 722 733 732 723
		f 4 -1951 2082 -2064 2083
		mu 0 4 1317 1316 1435 1434
		f 4 -1658 -2084 -2063 2084
		mu 0 4 1063 1062 1433 1432
		f 4 -1664 -2085 -2061 2085
		mu 0 4 1067 1063 1432 1431
		f 4 -2059 2086 -1785 -2086
		mu 0 4 1431 1430 1145 1067
		f 4 -1851 -2087 -2057 2087
		mu 0 4 1151 1145 1430 1429
		f 4 -2054 2088 -1792 -2088
		mu 0 4 1429 1428 1152 1151
		f 4 -2052 2089 -1799 -2089
		mu 0 4 1428 1427 1157 1152
		f 4 -2050 2090 -1974 -2090
		mu 0 4 1426 1425 1363 1362;
	setAttr ".fc[1000:1499]"
		f 4 2091 -1272 -2091 -2048
		mu 0 4 1423 827 833 1424
		f 4 2092 -1265 -2092 -2046
		mu 0 4 1422 828 827 1423
		f 4 -1325 -2093 -2044 2093
		mu 0 4 821 828 1422 1421
		f 4 2094 -1258 -2094 -2041
		mu 0 4 1420 743 821 1421
		f 4 -1137 -2095 -2068 2095
		mu 0 4 737 743 1420 1437
		f 4 -1130 -2096 -2066 -2083
		mu 0 4 738 737 1437 1436
		f 4 -1945 2096 -1940 2097
		mu 0 4 1305 1304 1295 1294
		f 4 -1626 2098 -1638 -2098
		mu 0 4 1035 1034 1045 1044
		f 4 -1634 2099 -1646 -2099
		mu 0 4 1034 1041 1052 1045
		f 4 2100 -1762 -2100 -1744
		mu 0 4 1112 1127 1052 1041
		f 4 -1848 -2101 -1845 2101
		mu 0 4 1133 1127 1112 1116
		f 4 -1770 -2102 -1748 2102
		mu 0 4 1134 1133 1116 1115
		f 4 -1758 2103 -1776 -2103
		mu 0 4 1115 1124 1139 1134
		f 4 -1965 2104 -1968 -2104
		mu 0 4 1345 1344 1351 1350
		f 4 2105 -1249 -2105 -1230
		mu 0 4 791 808 815 800
		f 4 -1242 -2106 -1224 2106
		mu 0 4 809 808 791 794
		f 4 -1320 -2107 -1319 2107
		mu 0 4 803 809 794 788
		f 4 -1216 2108 -1235 -2108
		mu 0 4 788 717 728 803
		f 4 2109 -1119 -2109 -1106
		mu 0 4 711 720 728 717
		f 4 -2097 -1111 -2110 -1099
		mu 0 4 710 721 720 711
		f 4 -1947 2110 -1950 2111
		mu 0 4 1309 1308 1315 1314
		f 4 -1644 -2112 -1656 2112
		mu 0 4 1051 1050 1061 1060
		f 4 -1650 -2113 -1663 2113
		mu 0 4 1055 1051 1060 1066
		f 4 -1787 2114 -1765 -2114
		mu 0 4 1066 1146 1129 1055
		f 4 -1853 -2115 -1852 2115
		mu 0 4 1135 1129 1146 1154
		f 4 -1794 2116 -1772 -2116
		mu 0 4 1154 1153 1136 1135
		f 4 -1780 -2117 -1801 2117
		mu 0 4 1142 1136 1153 1158
		f 4 -1975 2118 -1970 -2118
		mu 0 4 1365 1364 1355 1354
		f 4 -1253 -2119 -1273 2119
		mu 0 4 811 818 834 830
		f 4 2120 -1245 -2120 -1267
		mu 0 4 829 812 811 830
		f 4 -1327 -2121 -1324 2121
		mu 0 4 805 812 829 822
		f 4 2122 -1238 -2122 -1259
		mu 0 4 742 731 805 822
		f 4 -1123 -2123 -1138 2123
		mu 0 4 725 731 742 736
		f 4 -1116 -2124 -1132 -2111
		mu 0 4 726 725 736 739
		f 4 -1941 2124 -1936 2125
		mu 0 4 1297 1296 1287 1286
		f 4 -1612 2126 -1624 -2126
		mu 0 4 1023 1022 1033 1032
		f 4 -1620 2127 -1632 -2127
		mu 0 4 1022 1029 1040 1033
		f 4 2128 -1742 -2128 -1726
		mu 0 4 1099 1111 1040 1029
		f 4 -1846 -2129 -1843 2129
		mu 0 4 1117 1111 1099 1102
		f 4 -1750 -2130 -1729 2130
		mu 0 4 1118 1117 1102 1101
		f 4 -1736 2131 -1756 -2131
		mu 0 4 1101 1107 1123 1118
		f 4 -1961 2132 -1964 -2132
		mu 0 4 1337 1336 1343 1342
		f 4 2133 -1229 -2133 -1211
		mu 0 4 777 792 799 783
		f 4 -1222 -2134 -1205 2134
		mu 0 4 793 792 777 780
		f 4 -1318 -2135 -1317 2135
		mu 0 4 787 793 780 775
		f 4 -1198 2136 -1215 -2136
		mu 0 4 775 705 716 787
		f 4 2137 -1105 -2137 -1092
		mu 0 4 699 708 716 705
		f 4 -2125 -1097 -2138 -1085
		mu 0 4 698 709 708 699
		f 4 -1943 2138 -1946 2139
		mu 0 4 1301 1300 1307 1306
		f 4 -1630 -2140 -1642 2140
		mu 0 4 1039 1038 1049 1048
		f 4 -1636 -2141 -1649 2141
		mu 0 4 1043 1039 1048 1054
		f 4 -1767 2142 -1745 -2142
		mu 0 4 1054 1130 1113 1043
		f 4 -1855 -2143 -1854 2143
		mu 0 4 1119 1113 1130 1138
		f 4 -1774 2144 -1752 -2144
		mu 0 4 1138 1137 1120 1119
		f 4 -1760 -2145 -1779 2145
		mu 0 4 1126 1120 1137 1141
		f 4 -1971 2146 -1966 -2146
		mu 0 4 1357 1356 1347 1346
		f 4 -1233 -2147 -1254 2147
		mu 0 4 795 802 817 814
		f 4 2148 -1225 -2148 -1247
		mu 0 4 813 796 795 814
		f 4 -1329 -2149 -1326 2149
		mu 0 4 789 796 813 806
		f 4 2150 -1218 -2150 -1239
		mu 0 4 730 719 789 806
		f 4 -1109 -2151 -1124 2151
		mu 0 4 713 719 730 724
		f 4 -1102 -2152 -1118 -2139
		mu 0 4 714 713 724 727
		f 4 -1937 2152 -1933 2153
		mu 0 4 1289 1288 1281 1280
		f 4 -1600 2154 -1610 -2154
		mu 0 4 1014 1013 1021 1020
		f 4 -1607 2155 -1618 -2155
		mu 0 4 1013 1018 1028 1021
		f 4 2156 -1724 -2156 -1694
		mu 0 4 1085 1098 1028 1018
		f 4 -1844 -2157 -1842 2157
		mu 0 4 1103 1098 1085 1090
		f 4 -1731 -2158 -1699 2158
		mu 0 4 1104 1103 1090 1089
		f 4 -1737 -2159 -1831 2159
		mu 0 4 1108 1104 1089 1179
		f 4 -1984 2160 -1960 -2160
		mu 0 4 1383 1382 1335 1334
		f 4 -1210 -2161 -1303 2161
		mu 0 4 778 784 855 765
		f 4 -1203 -2162 -1171 2162
		mu 0 4 779 778 765 764
		f 4 -1316 -2163 -1315 2163
		mu 0 4 774 779 764 760
		f 4 -1165 2164 -1197 -2164
		mu 0 4 760 693 704 774
		f 4 2165 -1091 -2165 -1078
		mu 0 4 689 696 704 693
		f 4 -2153 -1083 -2166 -1072
		mu 0 4 688 697 696 689
		f 4 -1939 2166 -1942 2167
		mu 0 4 1293 1292 1299 1298
		f 4 -1616 -2168 -1628 2168
		mu 0 4 1027 1026 1037 1036
		f 4 -1622 -2169 -1635 2169
		mu 0 4 1031 1027 1036 1042
		f 4 -1747 2170 -1727 -2170
		mu 0 4 1042 1114 1100 1031
		f 4 -1857 -2171 -1856 2171
		mu 0 4 1105 1100 1114 1122
		f 4 -1754 2172 -1733 -2172
		mu 0 4 1122 1121 1106 1105
		f 4 -1759 2173 -1739 -2173
		mu 0 4 1121 1125 1109 1106
		f 4 -1967 2174 -1962 -2174
		mu 0 4 1349 1348 1339 1338
		f 4 2175 -1212 -2175 -1234
		mu 0 4 798 781 785 801
		f 4 2176 -1206 -2176 -1227
		mu 0 4 797 782 781 798
		f 4 -1331 -2177 -1328 2177
		mu 0 4 776 782 797 790
		f 4 2178 -1200 -2178 -1219
		mu 0 4 718 707 776 790
		f 4 -1095 -2179 -1110 2179
		mu 0 4 701 707 718 712
		f 4 -1088 -2180 -1104 -2167
		mu 0 4 702 701 712 715
		f 4 2180 2181 2182 2183
		mu 0 4 1438 1439 1440 1441
		f 4 2184 2185 2186 2187
		mu 0 4 1442 1443 1444 1445
		f 4 2188 2189 2190 2191
		mu 0 4 1446 1447 1448 1449
		f 4 2192 2193 2194 2195
		mu 0 4 1450 1451 1452 1453
		f 4 2196 2197 2198 2199
		mu 0 4 1454 1455 1456 1457
		f 4 2200 2201 2202 2203
		mu 0 4 1458 1459 1460 1461
		f 4 2204 2205 2206 2207
		mu 0 4 1462 1463 1464 1465
		f 4 2208 2209 2210 2211
		mu 0 4 1466 1467 1468 1469
		f 4 2212 2213 2214 2215
		mu 0 4 1470 1471 1472 1473
		f 4 2216 2217 2218 2219
		mu 0 4 1474 1475 1476 1477
		f 4 2220 2221 2222 2223
		mu 0 4 1478 1479 1480 1481
		f 4 2224 2225 2226 2227
		mu 0 4 1482 1483 1484 1485
		f 4 2228 2229 2230 2231
		mu 0 4 1486 1487 1488 1489
		f 4 2232 2233 2234 2235
		mu 0 4 1490 1491 1492 1493
		f 4 2236 2237 2238 2239
		mu 0 4 1494 1495 1496 1497
		f 4 2240 2241 2242 2243
		mu 0 4 1498 1499 1500 1501
		f 4 2244 2245 2246 2247
		mu 0 4 1502 1503 1504 1505
		f 4 2248 2249 2250 2251
		mu 0 4 1506 1507 1508 1509
		f 4 2252 2253 2254 2255
		mu 0 4 1510 1511 1512 1513
		f 4 2256 2257 2258 2259
		mu 0 4 1514 1515 1516 1517
		f 4 2260 2261 2262 2263
		mu 0 4 1518 1519 1520 1521
		f 4 2264 2265 2266 2267
		mu 0 4 1522 1523 1524 1525
		f 4 2268 2269 2270 2271
		mu 0 4 1526 1527 1528 1529
		f 4 2272 2273 2274 2275
		mu 0 4 1530 1531 1532 1533
		f 4 2276 2277 2278 2279
		mu 0 4 1534 1535 1536 1537
		f 4 2280 2281 2282 2283
		mu 0 4 1538 1539 1540 1541
		f 4 2284 2285 2286 2287
		mu 0 4 1542 1543 1544 1545
		f 4 2288 2289 2290 2291
		mu 0 4 1546 1547 1548 1549
		f 4 2292 2293 2294 2295
		mu 0 4 1550 1551 1552 1553
		f 4 2296 -2296 2297 -2282
		mu 0 4 1539 1550 1553 1540
		f 4 2298 -2288 2299 -2274
		mu 0 4 1531 1542 1545 1532
		f 4 2300 -2292 2301 -2278
		mu 0 4 1535 1546 1549 1536
		f 4 2302 -2284 2303 -2270
		mu 0 4 1527 1538 1541 1528
		f 4 2304 -2276 2305 -2262
		mu 0 4 1519 1530 1533 1520
		f 4 2306 -2280 2307 -2266
		mu 0 4 1523 1534 1537 1524
		f 4 2308 2309 2310 2311
		mu 0 4 1554 1555 1556 1557
		f 4 2312 2313 2314 2315
		mu 0 4 1558 1559 1560 1561
		f 4 2316 2317 2318 2319
		mu 0 4 1562 1563 1564 1565
		f 4 2320 -2248 2321 -2233
		mu 0 4 1490 1502 1505 1491
		f 4 2322 -2240 2323 -2226
		mu 0 4 1483 1494 1497 1484
		f 4 2324 -2244 2325 -2230
		mu 0 4 1487 1498 1501 1488
		f 4 -2210 2326 -2235 2327
		mu 0 4 1468 1467 1493 1492
		f 4 -2206 2328 -2228 2329
		mu 0 4 1464 1463 1482 1485
		f 4 -2202 2330 -2232 2331
		mu 0 4 1460 1459 1486 1489
		f 4 2332 -2216 2333 2334
		mu 0 4 1566 1470 1473 1567
		f 4 2335 -2212 2336 2337
		mu 0 4 1568 1466 1469 1569
		f 4 2338 -2208 2339 2340
		mu 0 4 1570 1462 1465 1571
		f 4 2341 -2204 2342 2343
		mu 0 4 1572 1458 1461 1573
		f 4 2344 2345 -2220 2346
		mu 0 4 1574 1575 1474 1477
		f 4 2347 2348 -2224 2349
		mu 0 4 1576 1577 1478 1481
		f 4 2350 2351 -2348 2352
		mu 0 4 1578 1579 1577 1576
		f 4 -2345 2353 -2183 2354
		mu 0 4 1575 1574 1441 1440
		f 4 -2344 2355 -2187 2356
		mu 0 4 1572 1573 1445 1444
		f 4 -2341 2357 -2191 2358
		mu 0 4 1570 1571 1449 1448
		f 4 2359 -2335 2360 -2195
		mu 0 4 1452 1566 1567 1453
		f 4 2361 2362 -2199 2363
		mu 0 4 1580 1581 1457 1456
		f 4 2364 2365 -2362 2366
		mu 0 4 1582 1583 1581 1580
		f 4 2367 2368 -2365 2369
		mu 0 4 1584 1585 1583 1582
		f 4 2370 -2196 2371 2372
		mu 0 4 1586 1450 1453 1587
		f 4 2373 2374 -2372 -2361
		mu 0 4 1567 1568 1587 1453
		f 4 2375 -2336 -2374 -2334
		mu 0 4 1473 1466 1568 1567
		f 4 2376 -2209 -2376 -2215
		mu 0 4 1472 1467 1466 1473
		f 4 -2194 2377 -2200 2378
		mu 0 4 1452 1451 1454 1457
		f 4 2379 -2360 -2379 -2363
		mu 0 4 1581 1566 1452 1457
		f 4 2380 -2333 -2380 -2366
		mu 0 4 1583 1470 1566 1581
		f 4 2381 -2213 -2381 -2369
		mu 0 4 1585 1471 1470 1583
		f 4 2382 -2339 2383 -2337
		mu 0 4 1469 1462 1570 1569
		f 4 2384 -2205 -2383 -2211
		mu 0 4 1468 1463 1462 1469
		f 4 -2329 -2385 -2328 2385
		mu 0 4 1482 1463 1468 1492
		f 4 2386 -2225 -2386 -2234
		mu 0 4 1491 1483 1482 1492
		f 4 2387 -2323 -2387 -2322
		mu 0 4 1505 1494 1483 1491
		f 4 2388 -2237 -2388 -2247
		mu 0 4 1504 1495 1494 1505
		f 4 2389 -2313 2390 -2311
		mu 0 4 1556 1559 1558 1557
		f 4 2391 -2249 2392 -2259
		mu 0 4 1516 1507 1506 1517
		f 4 2393 -2261 2394 -2271
		mu 0 4 1528 1519 1518 1529
		f 4 2395 -2305 -2394 -2304
		mu 0 4 1541 1530 1519 1528
		f 4 2396 -2273 -2396 -2283
		mu 0 4 1540 1531 1530 1541
		f 4 2397 -2299 -2397 -2298
		mu 0 4 1553 1542 1531 1540
		f 4 2398 -2285 -2398 -2295
		mu 0 4 1552 1543 1542 1553
		f 4 -2186 2399 -2192 2400
		mu 0 4 1444 1443 1446 1449
		f 4 2401 -2357 -2401 -2358
		mu 0 4 1571 1572 1444 1449
		f 4 2402 -2342 -2402 -2340
		mu 0 4 1465 1458 1572 1571
		f 4 2403 -2201 -2403 -2207
		mu 0 4 1464 1459 1458 1465
		f 4 -2404 -2330 2404 -2331
		mu 0 4 1459 1464 1485 1486
		f 4 2405 -2229 -2405 -2227
		mu 0 4 1484 1487 1486 1485
		f 4 2406 -2325 -2406 -2324
		mu 0 4 1497 1498 1487 1484
		f 4 2407 -2241 -2407 -2239
		mu 0 4 1496 1499 1498 1497
		f 4 2408 -2317 2409 -2315
		mu 0 4 1560 1563 1562 1561
		f 4 2410 -2253 2411 -2251
		mu 0 4 1508 1511 1510 1509
		f 4 2412 -2265 2413 -2263
		mu 0 4 1520 1523 1522 1521
		f 4 2414 -2307 -2413 -2306
		mu 0 4 1533 1534 1523 1520
		f 4 2415 -2277 -2415 -2275
		mu 0 4 1532 1535 1534 1533
		f 4 2416 -2301 -2416 -2300
		mu 0 4 1545 1546 1535 1532
		f 4 2417 -2289 -2417 -2287
		mu 0 4 1544 1547 1546 1545
		f 4 -2182 2418 -2188 2419
		mu 0 4 1440 1439 1442 1445
		f 4 2420 -2355 -2420 -2356
		mu 0 4 1573 1575 1440 1445
		f 4 2421 -2346 -2421 -2343
		mu 0 4 1461 1474 1575 1573
		f 4 2422 -2217 -2422 -2203
		mu 0 4 1460 1475 1474 1461
		f 4 -2423 -2332 2423 2424
		mu 0 4 1475 1460 1489 1588
		f 4 2425 2426 -2424 -2231
		mu 0 4 1488 1589 1588 1489
		f 4 2427 2428 -2426 -2326
		mu 0 4 1501 1590 1589 1488
		f 4 2429 2430 -2428 -2243
		mu 0 4 1500 1591 1590 1501
		f 4 2431 2432 2433 -2319
		mu 0 4 1564 1592 1593 1565
		f 4 2434 2435 2436 -2255
		mu 0 4 1512 1594 1595 1513
		f 4 2437 2438 2439 -2267
		mu 0 4 1524 1596 1597 1525
		f 4 2440 2441 -2438 -2308
		mu 0 4 1537 1598 1596 1524
		f 4 2442 2443 -2441 -2279
		mu 0 4 1536 1599 1598 1537
		f 4 2444 2445 -2443 -2302
		mu 0 4 1549 1600 1599 1536
		f 4 2446 2447 -2445 -2291
		mu 0 4 1548 1601 1600 1549
		f 4 2448 -2190 2449 2450
		mu 0 4 1602 1448 1447 1603
		f 4 2451 -2373 2452 -2451
		mu 0 4 1603 1586 1587 1602
		f 4 -2384 -2359 -2449 2453
		mu 0 4 1569 1570 1448 1602
		f 4 -2453 -2375 -2338 -2454
		mu 0 4 1602 1587 1568 1569
		f 4 -2218 -2425 2454 2455
		mu 0 4 1476 1475 1588 1604
		f 4 -2455 -2427 2456 2457
		mu 0 4 1604 1588 1589 1605
		f 4 -2457 -2429 2458 2459
		mu 0 4 1605 1589 1590 1606
		f 4 -2459 -2431 2460 2461
		mu 0 4 1606 1590 1591 1607
		f 4 2462 -2312 2463 -2246
		mu 0 4 1503 1554 1557 1504
		f 4 2464 -2389 -2464 -2391
		mu 0 4 1558 1495 1504 1557
		f 4 -2465 -2316 2465 -2238
		mu 0 4 1495 1558 1561 1496
		f 4 2466 -2408 -2466 -2410
		mu 0 4 1562 1499 1496 1561
		f 4 -2467 -2320 2467 -2242
		mu 0 4 1499 1562 1565 1500
		f 4 2468 -2430 -2468 -2434
		mu 0 4 1593 1591 1500 1565
		f 4 2469 -2260 2470 -2310
		mu 0 4 1555 1514 1517 1556
		f 4 2471 -2390 -2471 -2393
		mu 0 4 1506 1559 1556 1517
		f 4 -2472 -2252 2472 -2314
		mu 0 4 1559 1506 1509 1560
		f 4 2473 -2409 -2473 -2412
		mu 0 4 1510 1563 1560 1509
		f 4 -2474 -2256 2474 -2318
		mu 0 4 1563 1510 1513 1564
		f 4 2475 -2432 -2475 -2437
		mu 0 4 1595 1592 1564 1513
		f 4 2476 -2272 2477 -2258
		mu 0 4 1515 1526 1529 1516
		f 4 2478 -2392 -2478 -2395
		mu 0 4 1518 1507 1516 1529
		f 4 -2479 -2264 2479 -2250
		mu 0 4 1507 1518 1521 1508
		f 4 2480 -2411 -2480 -2414
		mu 0 4 1522 1511 1508 1521
		f 4 -2481 -2268 2481 -2254
		mu 0 4 1511 1522 1525 1512
		f 4 2482 -2435 -2482 -2440
		mu 0 4 1597 1594 1512 1525
		f 4 2483 2484 -2461 -2469
		mu 0 4 1593 1608 1607 1591
		f 4 2485 2486 2487 -2483
		mu 0 4 1597 1609 1610 1594
		f 4 2488 2489 2490 -2442
		mu 0 4 1598 1611 1612 1596
		f 4 2491 2492 2493 -2446
		mu 0 4 1600 1613 1614 1599
		f 4 2494 2495 -2492 -2448
		mu 0 4 1601 1615 1613 1600
		f 4 -2494 2496 -2489 -2444
		mu 0 4 1599 1614 1611 1598
		f 4 2497 2498 2499 -2476
		mu 0 4 1595 1616 1617 1592
		f 4 -2500 2500 -2484 -2433
		mu 0 4 1592 1617 1608 1593
		f 4 -2488 2501 -2498 -2436
		mu 0 4 1594 1610 1616 1595
		f 4 -2491 2502 -2486 -2439
		mu 0 4 1596 1612 1609 1597
		f 4 2503 2504 2505 -2222
		mu 0 4 1479 1618 1619 1480
		f 4 2506 2507 2508 -2505
		mu 0 4 1618 1620 1621 1619
		f 4 2509 2510 2511 -2508
		mu 0 4 1620 1622 1623 1621
		f 4 2512 2513 2514 -2511
		mu 0 4 1622 1624 1625 1623
		f 4 2515 2516 2517 -2514
		mu 0 4 1624 1626 1627 1625
		f 4 2518 2519 2520 -2517
		mu 0 4 1626 1628 1629 1627
		f 4 -2520 2521 2522 2523
		mu 0 4 1629 1628 1630 1631
		f 4 -2523 2524 2525 2526
		mu 0 4 1631 1630 1632 1633
		f 4 -2526 2527 2528 2529
		mu 0 4 1633 1632 1634 1635
		f 4 -2529 2530 2531 2532
		mu 0 4 1635 1634 1636 1637
		f 4 -2532 2533 2534 2535
		mu 0 4 1637 1636 1638 1639
		f 4 2536 2537 2538 -2535
		mu 0 4 1638 1640 1641 1639
		f 4 -2538 2539 2540 2541
		mu 0 4 1641 1640 1642 1643
		f 4 -2541 2542 2543 2544
		mu 0 4 1643 1642 1644 1645
		f 4 2545 -2327 -2377 2546
		mu 0 4 1646 1493 1467 1472
		f 4 2547 -2236 -2546 2548
		mu 0 4 1647 1490 1493 1646
		f 4 2549 -2321 -2548 2550
		mu 0 4 1648 1502 1490 1647
		f 4 2551 -2245 -2550 2552
		mu 0 4 1649 1503 1502 1648
		f 4 2553 -2463 -2552 2554
		mu 0 4 1650 1554 1503 1649
		f 4 2555 -2309 -2554 2556
		mu 0 4 1651 1555 1554 1650
		f 4 -2556 2557 2558 -2470
		mu 0 4 1555 1651 1652 1514
		f 4 2559 -2257 -2559 2560
		mu 0 4 1653 1515 1514 1652
		f 4 2561 -2477 -2560 2562
		mu 0 4 1654 1526 1515 1653
		f 4 -2269 -2562 2563 2564
		mu 0 4 1527 1526 1654 1655
		f 4 -2303 -2565 2565 2566
		mu 0 4 1538 1527 1655 1656
		f 4 -2281 -2567 2567 2568
		mu 0 4 1539 1538 1656 1657
		f 4 2569 -2297 -2569 2570
		mu 0 4 1658 1550 1539 1657
		f 4 -2570 2571 2572 -2293
		mu 0 4 1550 1658 1659 1551
		f 4 2573 -2547 -2214 2574
		mu 0 4 1660 1646 1472 1471
		f 4 -2574 2575 2576 -2549
		mu 0 4 1646 1660 1661 1647
		f 4 2577 -2575 -2382 2578
		mu 0 4 1662 1660 1471 1585
		f 4 2579 -2579 -2368 2580
		mu 0 4 1663 1662 1585 1584
		f 4 -2578 2581 2582 -2576
		mu 0 4 1660 1662 1664 1661
		f 4 -2580 2583 2584 -2582
		mu 0 4 1662 1663 1665 1664
		f 4 2585 -2551 -2577 2586
		mu 0 4 1666 1648 1647 1661
		f 4 2587 -2587 -2583 2588
		mu 0 4 1667 1666 1661 1664
		f 4 2589 -2589 -2585 2590
		mu 0 4 1668 1667 1664 1665
		f 4 2591 -2553 -2586 2592
		mu 0 4 1669 1649 1648 1666
		f 4 2593 -2593 -2588 2594
		mu 0 4 1670 1669 1666 1667
		f 4 2595 -2595 -2590 2596
		mu 0 4 1671 1670 1667 1668
		f 4 2597 -2555 -2592 2598
		mu 0 4 1672 1650 1649 1669
		f 4 2599 -2599 -2594 2600
		mu 0 4 1673 1672 1669 1670
		f 4 2601 -2601 -2596 2602
		mu 0 4 1674 1673 1670 1671
		f 4 2603 -2557 -2598 2604
		mu 0 4 1675 1651 1650 1672
		f 4 2605 -2558 -2604 2606
		mu 0 4 1676 1652 1651 1675
		f 4 -2600 2607 2608 -2605
		mu 0 4 1672 1673 1677 1675
		f 4 -2602 2609 2610 -2608
		mu 0 4 1673 1674 1678 1677
		f 4 2611 -2607 -2609 2612
		mu 0 4 1679 1676 1675 1677
		f 4 2613 -2613 -2611 2614
		mu 0 4 1680 1679 1677 1678
		f 4 2615 2616 -2561 -2606
		mu 0 4 1676 1681 1653 1652
		f 4 2617 2618 -2616 -2612
		mu 0 4 1679 1682 1681 1676
		f 4 2619 2620 -2618 -2614
		mu 0 4 1680 1683 1682 1679
		f 4 2621 2622 -2563 -2617
		mu 0 4 1681 1684 1654 1653
		f 4 2623 2624 -2622 -2619
		mu 0 4 1682 1685 1684 1681
		f 4 2625 2626 -2624 -2621
		mu 0 4 1683 1686 1685 1682
		f 4 2627 2628 -2564 -2623
		mu 0 4 1684 1687 1655 1654
		f 4 2629 2630 -2628 -2625
		mu 0 4 1685 1688 1687 1684
		f 4 2631 2632 -2630 -2627
		mu 0 4 1686 1689 1688 1685
		f 4 2633 -2566 -2629 2634
		mu 0 4 1690 1656 1655 1687
		f 4 -2631 2635 2636 -2635
		mu 0 4 1687 1688 1691 1690
		f 4 2637 -2636 -2633 2638
		mu 0 4 1692 1691 1688 1689
		f 4 -2634 2639 2640 -2568
		mu 0 4 1656 1690 1693 1657
		f 4 2641 -2640 -2637 2642
		mu 0 4 1694 1693 1690 1691
		f 4 -2643 -2638 2643 2644
		mu 0 4 1694 1691 1692 1695
		f 4 2645 2646 -2571 -2641
		mu 0 4 1693 1696 1658 1657
		f 4 2647 2648 -2646 -2642
		mu 0 4 1694 1697 1696 1693
		f 4 2649 2650 -2648 -2645
		mu 0 4 1695 1698 1697 1694
		f 4 2651 -2572 -2647 2652
		mu 0 4 1699 1659 1658 1696
		f 4 -2649 2653 2654 -2653
		mu 0 4 1696 1697 1700 1699
		f 4 2655 -2654 -2651 2656
		mu 0 4 1701 1700 1697 1698
		f 4 2657 2658 -2184 2659
		mu 0 4 1579 1702 1438 1441
		f 4 2660 -2352 -2660 -2354
		mu 0 4 1574 1577 1579 1441
		f 4 -2661 -2347 2661 -2349
		mu 0 4 1577 1574 1477 1478
		f 4 2662 -2221 -2662 -2219
		mu 0 4 1476 1479 1478 1477
		f 4 -2663 -2456 2663 -2504
		mu 0 4 1479 1476 1604 1618
		f 4 -2664 -2458 2664 -2507
		mu 0 4 1618 1604 1605 1620
		f 4 -2665 -2460 2665 -2510
		mu 0 4 1620 1605 1606 1622
		f 4 -2666 -2462 2666 -2513
		mu 0 4 1622 1606 1607 1624
		f 4 2667 -2516 -2667 -2485
		mu 0 4 1608 1626 1624 1607
		f 4 2668 -2519 -2668 -2501
		mu 0 4 1617 1628 1626 1608
		f 4 2669 -2522 -2669 -2499
		mu 0 4 1616 1630 1628 1617
		f 4 2670 -2525 -2670 -2502
		mu 0 4 1610 1632 1630 1616
		f 4 2671 -2528 -2671 -2487
		mu 0 4 1609 1634 1632 1610
		f 4 2672 -2531 -2672 -2503
		mu 0 4 1612 1636 1634 1609
		f 4 2673 -2534 -2673 -2490
		mu 0 4 1611 1638 1636 1612
		f 4 2674 -2537 -2674 -2497
		mu 0 4 1614 1640 1638 1611
		f 4 2675 -2540 -2675 -2493
		mu 0 4 1613 1642 1640 1614
		f 4 2676 -2543 -2676 -2496
		mu 0 4 1615 1644 1642 1613
		f 4 2677 2678 -2353 2679
		mu 0 4 1703 1704 1578 1576
		f 4 -2680 -2350 2680 2681
		mu 0 4 1703 1576 1481 1705
		f 4 2682 2683 -2681 -2223
		mu 0 4 1480 1706 1705 1481
		f 4 2684 2685 -2683 -2506
		mu 0 4 1619 1707 1706 1480
		f 4 2686 2687 -2685 -2509
		mu 0 4 1621 1708 1707 1619
		f 4 2688 2689 -2687 -2512
		mu 0 4 1623 1709 1708 1621
		f 4 2690 2691 -2689 -2515
		mu 0 4 1625 1710 1709 1623
		f 4 2692 2693 -2691 -2518
		mu 0 4 1627 1711 1710 1625
		f 4 2694 2695 -2693 -2521
		mu 0 4 1629 1712 1711 1627
		f 4 -2695 -2524 2696 2697
		mu 0 4 1712 1629 1631 1713
		f 4 -2697 -2527 2698 2699
		mu 0 4 1713 1631 1633 1714
		f 4 -2699 -2530 2700 2701
		mu 0 4 1714 1633 1635 1715
		f 4 2702 -2701 -2533 2703
		mu 0 4 1716 1715 1635 1637
		f 4 2704 -2704 -2536 2705
		mu 0 4 1717 1716 1637 1639
		f 4 2706 2707 -2706 -2539
		mu 0 4 1641 1718 1717 1639
		f 4 2708 -2707 -2542 2709
		mu 0 4 1719 1718 1641 1643
		f 4 2710 -2710 -2545 2711
		mu 0 4 1720 1719 1643 1645
		f 4 2712 -2658 -2351 2713
		mu 0 4 1721 1702 1579 1578
		f 4 2714 -2714 -2679 2715
		mu 0 4 1722 1721 1578 1704
		f 4 2716 2717 2718 2719
		mu 0 4 1723 1724 1725 1726
		f 4 2720 2721 2722 2723
		mu 0 4 1727 1728 1729 1730
		f 4 2724 2725 2726 2727
		mu 0 4 1731 1732 1733 1734
		f 4 2728 2729 2730 2731
		mu 0 4 1735 1736 1737 1738
		f 4 2732 2733 2734 2735
		mu 0 4 1739 1740 1741 1742
		f 4 2736 2737 2738 2739
		mu 0 4 1743 1744 1745 1746
		f 4 2740 2741 2742 2743
		mu 0 4 1747 1748 1749 1750
		f 4 2744 2745 2746 2747
		mu 0 4 1751 1752 1753 1754
		f 4 2748 2749 2750 2751
		mu 0 4 1755 1756 1757 1758
		f 4 2752 2753 2754 2755
		mu 0 4 1759 1760 1761 1762
		f 4 2756 2757 2758 2759
		mu 0 4 1763 1764 1765 1766
		f 4 2760 2761 2762 2763
		mu 0 4 1767 1768 1769 1770
		f 4 2764 2765 2766 2767
		mu 0 4 1771 1772 1773 1774
		f 4 2768 2769 2770 2771
		mu 0 4 1775 1776 1777 1778
		f 4 2772 2773 2774 2775
		mu 0 4 1779 1780 1781 1782
		f 4 2776 2777 2778 2779
		mu 0 4 1783 1784 1785 1786
		f 4 2780 2781 2782 2783
		mu 0 4 1787 1788 1789 1790
		f 4 2784 2785 2786 2787
		mu 0 4 1791 1792 1793 1794
		f 4 2788 2789 2790 2791
		mu 0 4 1795 1796 1797 1798
		f 4 2792 2793 2794 2795
		mu 0 4 1799 1800 1801 1802
		f 4 2796 2797 2798 2799
		mu 0 4 1803 1804 1805 1806
		f 4 2800 2801 2802 2803
		mu 0 4 1807 1808 1809 1810
		f 4 2804 2805 2806 2807
		mu 0 4 1811 1812 1813 1814
		f 4 2808 2809 2810 2811
		mu 0 4 1815 1816 1817 1818
		f 4 2812 2813 2814 2815
		mu 0 4 1819 1820 1821 1822
		f 4 2816 2817 2818 2819
		mu 0 4 1823 1824 1825 1826
		f 4 2820 2821 2822 2823
		mu 0 4 1827 1828 1829 1830
		f 4 2824 2825 2826 2827
		mu 0 4 1831 1832 1833 1834
		f 4 2828 2829 2830 2831
		mu 0 4 1835 1836 1837 1838
		f 4 -2819 2832 -2829 2833
		mu 0 4 1826 1825 1836 1835
		f 4 -2811 2834 -2821 2835
		mu 0 4 1818 1817 1828 1827
		f 4 -2815 2836 -2825 2837
		mu 0 4 1822 1821 1832 1831
		f 4 -2807 2838 -2817 2839
		mu 0 4 1814 1813 1824 1823
		f 4 -2799 2840 -2809 2841
		mu 0 4 1806 1805 1816 1815
		f 4 -2803 2842 -2813 2843
		mu 0 4 1810 1809 1820 1819
		f 4 2844 2845 2846 2847
		mu 0 4 1839 1840 1841 1842
		f 4 2848 2849 2850 2851
		mu 0 4 1843 1844 1845 1846
		f 4 2852 2853 2854 2855
		mu 0 4 1847 1848 1849 1850
		f 4 -2772 2856 -2781 2857
		mu 0 4 1775 1778 1788 1787
		f 4 -2763 2858 -2773 2859
		mu 0 4 1770 1769 1780 1779
		f 4 -2767 2860 -2777 2861
		mu 0 4 1774 1773 1784 1783
		f 4 2862 -2770 2863 -2747
		mu 0 4 1753 1777 1776 1754
		f 4 2864 -2761 2865 -2743
		mu 0 4 1749 1768 1767 1750
		f 4 2866 -2765 2867 -2739
		mu 0 4 1745 1772 1771 1746
		f 4 2868 2869 -2749 2870
		mu 0 4 1851 1852 1756 1755
		f 4 2871 2872 -2745 2873
		mu 0 4 1853 1854 1752 1751
		f 4 2874 2875 -2741 2876
		mu 0 4 1855 1856 1748 1747
		f 4 2877 2878 -2737 2879
		mu 0 4 1857 1858 1744 1743
		f 4 2880 -2753 2881 2882
		mu 0 4 1859 1760 1759 1860
		f 4 2883 -2757 2884 2885
		mu 0 4 1861 1764 1763 1862
		f 4 2886 -2886 2887 2888
		mu 0 4 1863 1861 1862 1864
		f 4 2889 -2718 2890 -2883
		mu 0 4 1860 1725 1724 1859
		f 4 2891 -2722 2892 -2878
		mu 0 4 1857 1729 1728 1858
		f 4 2893 -2726 2894 -2875
		mu 0 4 1855 1733 1732 1856
		f 4 -2730 2895 -2869 2896
		mu 0 4 1737 1736 1852 1851
		f 4 2897 -2734 2898 2899
		mu 0 4 1865 1741 1740 1866
		f 4 2900 -2900 2901 2902
		mu 0 4 1867 1865 1866 1868
		f 4 2903 -2903 2904 2905
		mu 0 4 1869 1867 1868 1870
		f 4 2906 2907 -2729 2908
		mu 0 4 1871 1872 1736 1735
		f 4 -2896 -2908 2909 2910
		mu 0 4 1852 1736 1872 1853
		f 4 -2870 -2911 -2874 2911
		mu 0 4 1756 1852 1853 1751
		f 4 -2750 -2912 -2748 2912
		mu 0 4 1757 1756 1751 1754
		f 4 2913 -2733 2914 -2731
		mu 0 4 1737 1740 1739 1738
		f 4 -2899 -2914 -2897 2915
		mu 0 4 1866 1740 1737 1851
		f 4 -2902 -2916 -2871 2916
		mu 0 4 1868 1866 1851 1755
		f 4 -2905 -2917 -2752 2917
		mu 0 4 1870 1868 1755 1758
		f 4 -2873 2918 -2877 2919
		mu 0 4 1752 1854 1855 1747
		f 4 -2746 -2920 -2744 2920
		mu 0 4 1753 1752 1747 1750
		f 4 2921 -2863 -2921 -2866
		mu 0 4 1767 1777 1753 1750
		f 4 -2771 -2922 -2764 2922
		mu 0 4 1778 1777 1767 1770
		f 4 -2857 -2923 -2860 2923
		mu 0 4 1788 1778 1770 1779
		f 4 -2782 -2924 -2776 2924
		mu 0 4 1789 1788 1779 1782
		f 4 -2846 2925 -2852 2926
		mu 0 4 1841 1840 1843 1846
		f 4 -2794 2927 -2788 2928
		mu 0 4 1801 1800 1791 1794
		f 4 -2806 2929 -2800 2930
		mu 0 4 1813 1812 1803 1806
		f 4 -2839 -2931 -2842 2931
		mu 0 4 1824 1813 1806 1815
		f 4 -2818 -2932 -2812 2932
		mu 0 4 1825 1824 1815 1818
		f 4 -2833 -2933 -2836 2933
		mu 0 4 1836 1825 1818 1827
		f 4 -2830 -2934 -2824 2934
		mu 0 4 1837 1836 1827 1830
		f 4 2935 -2725 2936 -2723
		mu 0 4 1729 1732 1731 1730
		f 4 -2895 -2936 -2892 2937
		mu 0 4 1856 1732 1729 1857
		f 4 -2876 -2938 -2880 2938
		mu 0 4 1748 1856 1857 1743
		f 4 -2742 -2939 -2740 2939
		mu 0 4 1749 1748 1743 1746
		f 4 -2868 2940 -2865 -2940
		mu 0 4 1746 1771 1768 1749
		f 4 -2762 -2941 -2768 2941
		mu 0 4 1769 1768 1771 1774
		f 4 -2859 -2942 -2862 2942
		mu 0 4 1780 1769 1774 1783
		f 4 -2774 -2943 -2780 2943
		mu 0 4 1781 1780 1783 1786
		f 4 -2850 2944 -2856 2945
		mu 0 4 1845 1844 1847 1850
		f 4 -2786 2946 -2792 2947
		mu 0 4 1793 1792 1795 1798
		f 4 -2798 2948 -2804 2949
		mu 0 4 1805 1804 1807 1810
		f 4 -2841 -2950 -2844 2950
		mu 0 4 1816 1805 1810 1819
		f 4 -2810 -2951 -2816 2951
		mu 0 4 1817 1816 1819 1822
		f 4 -2835 -2952 -2838 2952
		mu 0 4 1828 1817 1822 1831
		f 4 -2822 -2953 -2828 2953
		mu 0 4 1829 1828 1831 1834
		f 4 2954 -2721 2955 -2719
		mu 0 4 1725 1728 1727 1726
		f 4 -2893 -2955 -2890 2956
		mu 0 4 1858 1728 1725 1860
		f 4 -2879 -2957 -2882 2957
		mu 0 4 1744 1858 1860 1759
		f 4 -2738 -2958 -2756 2958
		mu 0 4 1745 1744 1759 1762
		f 4 2959 2960 -2867 -2959
		mu 0 4 1762 1873 1772 1745
		f 4 -2766 -2961 2961 2962
		mu 0 4 1773 1772 1873 1874
		f 4 -2861 -2963 2963 2964
		mu 0 4 1784 1773 1874 1875
		f 4 -2778 -2965 2965 2966
		mu 0 4 1785 1784 1875 1876
		f 4 -2854 2967 2968 2969
		mu 0 4 1849 1848 1877 1878
		f 4 -2790 2970 2971 2972
		mu 0 4 1797 1796 1879 1880
		f 4 -2802 2973 2974 2975
		mu 0 4 1809 1808 1881 1882
		f 4 -2843 -2976 2976 2977
		mu 0 4 1820 1809 1882 1883
		f 4 -2814 -2978 2978 2979
		mu 0 4 1821 1820 1883 1884
		f 4 -2837 -2980 2980 2981
		mu 0 4 1832 1821 1884 1885
		f 4 -2826 -2982 2982 2983
		mu 0 4 1833 1832 1885 1886
		f 4 2984 2985 -2727 2986
		mu 0 4 1887 1888 1734 1733
		f 4 -2985 2987 -2907 2988
		mu 0 4 1888 1887 1872 1871
		f 4 2989 -2987 -2894 -2919
		mu 0 4 1854 1887 1733 1855
		f 4 -2990 -2872 -2910 -2988
		mu 0 4 1887 1854 1853 1872
		f 4 2990 2991 -2960 -2755
		mu 0 4 1761 1889 1873 1762
		f 4 2992 2993 -2962 -2992
		mu 0 4 1889 1890 1874 1873
		f 4 2994 2995 -2964 -2994
		mu 0 4 1890 1891 1875 1874
		f 4 2996 2997 -2966 -2996
		mu 0 4 1891 1892 1876 1875
		f 4 -2783 2998 -2845 2999
		mu 0 4 1790 1789 1840 1839
		f 4 -2926 -2999 -2925 3000
		mu 0 4 1843 1840 1789 1782
		f 4 -2775 3001 -2849 -3001
		mu 0 4 1782 1781 1844 1843
		f 4 -2945 -3002 -2944 3002
		mu 0 4 1847 1844 1781 1786
		f 4 -2779 3003 -2853 -3003
		mu 0 4 1786 1785 1848 1847
		f 4 -2968 -3004 -2967 3004
		mu 0 4 1877 1848 1785 1876
		f 4 -2847 3005 -2793 3006
		mu 0 4 1842 1841 1800 1799
		f 4 -2928 -3006 -2927 3007
		mu 0 4 1791 1800 1841 1846
		f 4 -2851 3008 -2785 -3008
		mu 0 4 1846 1845 1792 1791
		f 4 -2947 -3009 -2946 3009
		mu 0 4 1795 1792 1845 1850
		f 4 -2855 3010 -2789 -3010
		mu 0 4 1850 1849 1796 1795
		f 4 -2971 -3011 -2970 3011
		mu 0 4 1879 1796 1849 1878
		f 4 -2795 3012 -2805 3013
		mu 0 4 1802 1801 1812 1811
		f 4 -2930 -3013 -2929 3014
		mu 0 4 1803 1812 1801 1794
		f 4 -2787 3015 -2797 -3015
		mu 0 4 1794 1793 1804 1803
		f 4 -2949 -3016 -2948 3016
		mu 0 4 1807 1804 1793 1798
		f 4 -2791 3017 -2801 -3017
		mu 0 4 1798 1797 1808 1807
		f 4 -2974 -3018 -2973 3018
		mu 0 4 1881 1808 1797 1880
		f 4 -3005 -2998 3019 3020
		mu 0 4 1877 1876 1892 1893
		f 4 -3019 3021 3022 3023
		mu 0 4 1881 1880 1894 1895
		f 4 -2977 3024 3025 3026
		mu 0 4 1883 1882 1896 1897
		f 4 -2981 3027 3028 3029
		mu 0 4 1885 1884 1898 1899
		f 4 -2983 -3030 3030 3031
		mu 0 4 1886 1885 1899 1900
		f 4 -2979 -3027 3032 -3028
		mu 0 4 1884 1883 1897 1898
		f 4 -3012 3033 3034 3035
		mu 0 4 1879 1878 1901 1902
		f 4 -2969 -3021 3036 -3034
		mu 0 4 1878 1877 1893 1901
		f 4 -2972 -3036 3037 -3022
		mu 0 4 1880 1879 1902 1894
		f 4 -2975 -3024 3038 -3025
		mu 0 4 1882 1881 1895 1896
		f 4 -2759 3039 3040 3041
		mu 0 4 1766 1765 1903 1904
		f 4 -3041 3042 3043 3044
		mu 0 4 1904 1903 1905 1906
		f 4 -3044 3045 3046 3047
		mu 0 4 1906 1905 1907 1908
		f 4 -3047 3048 3049 3050
		mu 0 4 1908 1907 1909 1910
		f 4 -3050 3051 3052 3053
		mu 0 4 1910 1909 1911 1912
		f 4 -3053 3054 3055 3056
		mu 0 4 1912 1911 1913 1914
		f 4 3057 3058 3059 -3056
		mu 0 4 1913 1915 1916 1914
		f 4 3060 3061 3062 -3059
		mu 0 4 1915 1917 1918 1916
		f 4 3063 3064 3065 -3062
		mu 0 4 1917 1919 1920 1918
		f 4 3066 3067 3068 -3065
		mu 0 4 1919 1921 1922 1920
		f 4 3069 3070 3071 -3068
		mu 0 4 1921 1923 1924 1922
		f 4 -3071 3072 3073 3074
		mu 0 4 1924 1923 1925 1926
		f 4 3075 3076 3077 -3074
		mu 0 4 1925 1927 1928 1926;
	setAttr ".fc[1500:1657]"
		f 4 3078 3079 3080 -3077
		mu 0 4 1927 1929 1930 1928
		f 4 3081 -2913 -2864 3082
		mu 0 4 1931 1757 1754 1776
		f 4 3083 -3083 -2769 3084
		mu 0 4 1932 1931 1776 1775
		f 4 3085 -3085 -2858 3086
		mu 0 4 1933 1932 1775 1787
		f 4 3087 -3087 -2784 3088
		mu 0 4 1934 1933 1787 1790
		f 4 3089 -3089 -3000 3090
		mu 0 4 1935 1934 1790 1839
		f 4 3091 -3091 -2848 3092
		mu 0 4 1936 1935 1839 1842
		f 4 -3007 3093 3094 -3093
		mu 0 4 1842 1799 1937 1936
		f 4 3095 -3094 -2796 3096
		mu 0 4 1938 1937 1799 1802
		f 4 3097 -3097 -3014 3098
		mu 0 4 1939 1938 1802 1811
		f 4 3099 3100 -3099 -2808
		mu 0 4 1814 1940 1939 1811
		f 4 3101 3102 -3100 -2840
		mu 0 4 1823 1941 1940 1814
		f 4 3103 3104 -3102 -2820
		mu 0 4 1826 1942 1941 1823
		f 4 3105 -3104 -2834 3106
		mu 0 4 1943 1942 1826 1835
		f 4 -2832 3107 3108 -3107
		mu 0 4 1835 1838 1944 1943
		f 4 3109 -2751 -3082 3110
		mu 0 4 1945 1758 1757 1931
		f 4 -3084 3111 3112 -3111
		mu 0 4 1931 1932 1946 1945
		f 4 3113 -2918 -3110 3114
		mu 0 4 1947 1870 1758 1945
		f 4 3115 -2906 -3114 3116
		mu 0 4 1948 1869 1870 1947
		f 4 -3113 3117 3118 -3115
		mu 0 4 1945 1946 1949 1947
		f 4 -3119 3119 3120 -3117
		mu 0 4 1947 1949 1950 1948
		f 4 3121 -3112 -3086 3122
		mu 0 4 1951 1946 1932 1933
		f 4 3123 -3118 -3122 3124
		mu 0 4 1952 1949 1946 1951
		f 4 3125 -3120 -3124 3126
		mu 0 4 1953 1950 1949 1952
		f 4 3127 -3123 -3088 3128
		mu 0 4 1954 1951 1933 1934
		f 4 3129 -3125 -3128 3130
		mu 0 4 1955 1952 1951 1954
		f 4 3131 -3127 -3130 3132
		mu 0 4 1956 1953 1952 1955
		f 4 3133 -3129 -3090 3134
		mu 0 4 1957 1954 1934 1935
		f 4 3135 -3131 -3134 3136
		mu 0 4 1958 1955 1954 1957
		f 4 3137 -3133 -3136 3138
		mu 0 4 1959 1956 1955 1958
		f 4 3139 -3135 -3092 3140
		mu 0 4 1960 1957 1935 1936
		f 4 3141 -3141 -3095 3142
		mu 0 4 1961 1960 1936 1937
		f 4 -3140 3143 3144 -3137
		mu 0 4 1957 1960 1962 1958
		f 4 -3145 3145 3146 -3139
		mu 0 4 1958 1962 1963 1959
		f 4 3147 -3144 -3142 3148
		mu 0 4 1964 1962 1960 1961
		f 4 3149 -3146 -3148 3150
		mu 0 4 1965 1963 1962 1964
		f 4 -3143 -3096 3151 3152
		mu 0 4 1961 1937 1938 1966
		f 4 -3149 -3153 3153 3154
		mu 0 4 1964 1961 1966 1967
		f 4 -3151 -3155 3155 3156
		mu 0 4 1965 1964 1967 1968
		f 4 -3152 -3098 3157 3158
		mu 0 4 1966 1938 1939 1969
		f 4 -3154 -3159 3159 3160
		mu 0 4 1967 1966 1969 1970
		f 4 -3156 -3161 3161 3162
		mu 0 4 1968 1967 1970 1971
		f 4 -3158 -3101 3163 3164
		mu 0 4 1969 1939 1940 1972
		f 4 -3160 -3165 3165 3166
		mu 0 4 1970 1969 1972 1973
		f 4 -3162 -3167 3167 3168
		mu 0 4 1971 1970 1973 1974
		f 4 3169 -3164 -3103 3170
		mu 0 4 1975 1972 1940 1941
		f 4 -3170 3171 3172 -3166
		mu 0 4 1972 1975 1976 1973
		f 4 3173 -3168 -3173 3174
		mu 0 4 1977 1974 1973 1976
		f 4 -3105 3175 3176 -3171
		mu 0 4 1941 1942 1978 1975
		f 4 3177 -3172 -3177 3178
		mu 0 4 1979 1976 1975 1978
		f 4 3179 3180 -3175 -3178
		mu 0 4 1979 1980 1977 1976
		f 4 -3176 -3106 3181 3182
		mu 0 4 1978 1942 1943 1981
		f 4 -3179 -3183 3183 3184
		mu 0 4 1979 1978 1981 1982
		f 4 -3180 -3185 3185 3186
		mu 0 4 1980 1979 1982 1983
		f 4 3187 -3182 -3109 3188
		mu 0 4 1984 1981 1943 1944
		f 4 -3188 3189 3190 -3184
		mu 0 4 1981 1984 1985 1982
		f 4 3191 -3186 -3191 3192
		mu 0 4 1986 1983 1982 1985
		f 4 3193 -2717 3194 3195
		mu 0 4 1864 1724 1723 1987
		f 4 -2891 -3194 -2888 3196
		mu 0 4 1859 1724 1864 1862
		f 4 -2885 3197 -2881 -3197
		mu 0 4 1862 1763 1760 1859
		f 4 -2754 -3198 -2760 3198
		mu 0 4 1761 1760 1763 1766
		f 4 -3042 3199 -2991 -3199
		mu 0 4 1766 1904 1889 1761
		f 4 -3045 3200 -2993 -3200
		mu 0 4 1904 1906 1890 1889
		f 4 -3048 3201 -2995 -3201
		mu 0 4 1906 1908 1891 1890
		f 4 -3051 3202 -2997 -3202
		mu 0 4 1908 1910 1892 1891
		f 4 -3020 -3203 -3054 3203
		mu 0 4 1893 1892 1910 1912
		f 4 -3037 -3204 -3057 3204
		mu 0 4 1901 1893 1912 1914
		f 4 -3035 -3205 -3060 3205
		mu 0 4 1902 1901 1914 1916
		f 4 -3038 -3206 -3063 3206
		mu 0 4 1894 1902 1916 1918
		f 4 -3023 -3207 -3066 3207
		mu 0 4 1895 1894 1918 1920
		f 4 -3039 -3208 -3069 3208
		mu 0 4 1896 1895 1920 1922
		f 4 -3026 -3209 -3072 3209
		mu 0 4 1897 1896 1922 1924
		f 4 -3033 -3210 -3075 3210
		mu 0 4 1898 1897 1924 1926
		f 4 -3029 -3211 -3078 3211
		mu 0 4 1899 1898 1926 1928
		f 4 -3031 -3212 -3081 3212
		mu 0 4 1900 1899 1928 1930
		f 4 3213 -2887 3214 3215
		mu 0 4 1988 1861 1863 1989
		f 4 3216 3217 -2884 -3214
		mu 0 4 1988 1990 1764 1861
		f 4 -2758 -3218 3218 3219
		mu 0 4 1765 1764 1990 1991
		f 4 -3040 -3220 3220 3221
		mu 0 4 1903 1765 1991 1992
		f 4 -3043 -3222 3222 3223
		mu 0 4 1905 1903 1992 1993
		f 4 -3046 -3224 3224 3225
		mu 0 4 1907 1905 1993 1994
		f 4 -3049 -3226 3226 3227
		mu 0 4 1909 1907 1994 1995
		f 4 -3052 -3228 3228 3229
		mu 0 4 1911 1909 1995 1996
		f 4 -3055 -3230 3230 3231
		mu 0 4 1913 1911 1996 1997
		f 4 3232 3233 -3058 -3232
		mu 0 4 1997 1998 1915 1913
		f 4 3234 3235 -3061 -3234
		mu 0 4 1998 1999 1917 1915
		f 4 3236 3237 -3064 -3236
		mu 0 4 1999 2000 1919 1917
		f 4 3238 -3067 -3238 3239
		mu 0 4 2001 1921 1919 2000
		f 4 3240 -3070 -3239 3241
		mu 0 4 2002 1923 1921 2001
		f 4 -3073 -3241 3242 3243
		mu 0 4 1925 1923 2002 2003
		f 4 3244 -3076 -3244 3245
		mu 0 4 2004 1927 1925 2003
		f 4 3246 -3079 -3245 3247
		mu 0 4 2005 1929 1927 2004
		f 4 3248 -2889 -3196 3249
		mu 0 4 2006 1863 1864 1987
		f 4 3250 -3215 -3249 3251
		mu 0 4 2007 1989 1863 2006
		f 4 3252 -2181 3253 -2720
		mu 0 4 2008 2009 2010 2011
		f 4 3254 -2185 3255 -2724
		mu 0 4 2012 2013 2014 2015
		f 4 3256 -2189 3257 -2728
		mu 0 4 2016 2017 2018 2019
		f 4 3258 -2193 3259 -2732
		mu 0 4 2020 2021 2022 2023
		f 4 3260 -2198 3261 -2735
		mu 0 4 2024 2025 2026 2027
		f 4 -3262 -2197 3262 -2736
		mu 0 4 2028 2029 2030 2031
		f 4 3263 -2286 3264 -2823
		mu 0 4 2032 2033 2034 2035
		f 4 3265 -2290 3266 -2827
		mu 0 4 2036 2037 2038 2039
		f 4 3267 -2294 3268 -2831
		mu 0 4 2040 2041 2042 2043
		f 4 3269 -2364 -3261 -2898
		mu 0 4 2044 2045 2025 2024
		f 4 3270 -2367 -3270 -2901
		mu 0 4 2046 2047 2045 2044
		f 4 3271 -2370 -3271 -2904
		mu 0 4 2048 2049 2047 2046
		f 4 -3260 -2371 3272 -2909
		mu 0 4 2023 2022 2050 2051
		f 4 -3263 -2378 -3259 -2915
		mu 0 4 2031 2030 2021 2020
		f 4 -3265 -2399 -3268 -2935
		mu 0 4 2035 2034 2041 2040
		f 4 -3258 -2400 -3255 -2937
		mu 0 4 2019 2018 2013 2012
		f 4 -3267 -2418 -3264 -2954
		mu 0 4 2039 2038 2033 2032
		f 4 -3256 -2419 -3253 -2956
		mu 0 4 2015 2014 2009 2008
		f 4 3273 -2447 -3266 -2984
		mu 0 4 2052 2053 2037 2036
		f 4 3274 -2450 -3257 -2986
		mu 0 4 2054 2055 2017 2016
		f 4 -3273 -2452 -3275 -2989
		mu 0 4 2051 2050 2055 2054
		f 4 3275 -2495 -3274 -3032
		mu 0 4 2056 2057 2053 2052
		f 4 3276 -2544 3277 -3080
		mu 0 4 2058 2059 2060 2061
		f 4 -3269 -2573 3278 -3108
		mu 0 4 2043 2042 2062 2063
		f 4 3279 -2581 -3272 -3116
		mu 0 4 2064 2065 2049 2048
		f 4 3280 -2584 -3280 -3121
		mu 0 4 2066 2067 2065 2064
		f 4 3281 -2591 -3281 -3126
		mu 0 4 2068 2069 2067 2066
		f 4 3282 -2597 -3282 -3132
		mu 0 4 2070 2071 2069 2068
		f 4 3283 -2603 -3283 -3138
		mu 0 4 2072 2073 2071 2070
		f 4 3284 -2610 -3284 -3147
		mu 0 4 2074 2075 2073 2072
		f 4 3285 -2615 -3285 -3150
		mu 0 4 2076 2077 2075 2074
		f 4 3286 -2620 -3286 -3157
		mu 0 4 2078 2079 2077 2076
		f 4 3287 -2626 -3287 -3163
		mu 0 4 2080 2081 2079 2078
		f 4 3288 -2632 -3288 -3169
		mu 0 4 2082 2083 2081 2080
		f 4 3289 -2639 -3289 -3174
		mu 0 4 2084 2085 2083 2082
		f 4 3290 -2644 -3290 -3181
		mu 0 4 2086 2087 2085 2084
		f 4 3291 -2650 -3291 -3187
		mu 0 4 2088 2089 2087 2086
		f 4 -3279 -2652 3292 -3189
		mu 0 4 2063 2062 2090 2091
		f 4 -3293 -2655 3293 -3190
		mu 0 4 2091 2090 2092 2093
		f 4 3294 -2657 -3292 -3192
		mu 0 4 2094 2095 2089 2088
		f 4 -3294 -2656 -3295 -3193
		mu 0 4 2093 2092 2096 2097
		f 4 -3254 -2659 3295 -3195
		mu 0 4 2011 2010 2098 2099
		f 4 -3278 -2677 -3276 -3213
		mu 0 4 2061 2060 2057 2056
		f 4 3296 -2678 3297 -3216
		mu 0 4 2100 2101 2102 2103
		f 4 -3298 -2682 3298 -3217
		mu 0 4 2103 2102 2104 2105
		f 4 -3299 -2684 3299 -3219
		mu 0 4 2105 2104 2106 2107
		f 4 -3300 -2686 3300 -3221
		mu 0 4 2107 2106 2108 2109
		f 4 -3301 -2688 3301 -3223
		mu 0 4 2109 2108 2110 2111
		f 4 -3302 -2690 3302 -3225
		mu 0 4 2111 2110 2112 2113
		f 4 -3303 -2692 3303 -3227
		mu 0 4 2113 2112 2114 2115
		f 4 -3304 -2694 3304 -3229
		mu 0 4 2115 2114 2116 2117
		f 4 -3305 -2696 3305 -3231
		mu 0 4 2117 2116 2118 2119
		f 4 -3306 -2698 3306 -3233
		mu 0 4 2119 2118 2120 2121
		f 4 -3307 -2700 3307 -3235
		mu 0 4 2121 2120 2122 2123
		f 4 -3308 -2702 3308 -3237
		mu 0 4 2123 2122 2124 2125
		f 4 -3309 -2703 3309 -3240
		mu 0 4 2125 2124 2126 2127
		f 4 -3310 -2705 3310 -3242
		mu 0 4 2127 2126 2128 2129
		f 4 -3311 -2708 3311 -3243
		mu 0 4 2129 2128 2130 2131
		f 4 -3312 -2709 3312 -3246
		mu 0 4 2131 2130 2132 2133
		f 4 3313 -2712 -3277 -3247
		mu 0 4 2134 2135 2059 2058
		f 4 -3313 -2711 -3314 -3248
		mu 0 4 2133 2132 2136 2137
		f 4 -3296 -2713 3314 -3250
		mu 0 4 2099 2098 2138 2139
		f 4 3315 -2716 -3297 -3251
		mu 0 4 2140 2141 2101 2100
		f 4 -3315 -2715 -3316 -3252
		mu 0 4 2139 2138 2142 2143;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
	setAttr ".vcs" 2;
createNode lightLinker -s -n "lightLinker1";
	rename -uid "FD12E035-4662-CD22-1DB5-09B5A9BA936E";
	setAttr -s 3 ".lnk";
	setAttr -s 3 ".slnk";
createNode displayLayerManager -n "layerManager";
	rename -uid "DB6EC518-459C-088F-AA6B-2FA0E5E3C0CD";
createNode displayLayer -n "defaultLayer";
	rename -uid "D93F12BF-4992-F423-5722-6CAA3E5DF8EB";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "F4DDECE5-484E-E524-9BF3-35B9445BB10C";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "0F07F614-4247-7B8B-D428-98A883DD3B4A";
	setAttr ".g" yes;
createNode skinCluster -n "DETALES_Trusy_DETALES_v2_skinCluster";
	rename -uid "913F5B9B-4075-7628-119E-F2A9773787B2";
	setAttr -s 1660 ".wl";
	setAttr ".wl[0:113].w"
		4 1 0.64385669145711888 2 0.0067214667720969382 4 0.30882474675722621 
		5 0.040597095013557946
		4 1 0.68292343442508674 2 0.0158655957141269 4 0.2663366546368553 
		5 0.03487431522393112
		4 1 0.69744067895697293 2 0.015475859333591467 4 0.21866993470243529 
		5 0.068413527007000444
		4 1 0.65750193255194778 2 0.0060718189334164497 4 0.25644652037700993 
		5 0.079979728137625883
		4 1 0.73534604416177385 2 0.046650402204689995 4 0.19041130845235107 
		5 0.027592245181185037
		4 1 0.74766085883879285 2 0.046164988192655389 4 0.15647857771418874 
		5 0.049695575254363182
		4 1 0.70861409128014408 2 0.015072819227149096 4 0.14299801657338218 
		5 0.13331507291932471
		4 1 0.66906232172709046 2 0.0055751942719091188 4 0.16691709501522145 
		5 0.15844538898577903
		4 1 0.69828121084976846 2 0.015615673365212903 4 0.076367043388132633 
		5 0.20973607239688608
		4 1 0.65723190840326307 2 0.0060184993678008272 4 0.087495970705666018 
		5 0.24925362152326996
		4 1 0.67803898590638934 2 0.017236858876995269 4 0.034705656920911362 
		5 0.27001849829570407
		4 1 0.63695683344157439 2 0.0067958684984785874 4 0.038449298944865803 
		5 0.31779799911508128
		4 1 0.62934451938550806 2 0.008337478842868791 4 0.021313110699130708 
		5 0.34100489107249249
		4 1 0.66653423110894372 2 0.020681783089217951 4 0.020418518532561488 
		5 0.29236546726927692
		4 1 0.75766092245297068 2 0.045913881363147641 4 0.1026553839238729 
		5 0.093769812260008814
		4 1 0.75050879882861188 2 0.046869964146610509 4 0.056295060426008403 
		5 0.14632617659876926
		4 1 0.73304520228875869 2 0.049756877728456064 4 0.028277441853418305 
		5 0.18892047812936696
		4 1 0.71983906054357127 2 0.054812898040728891 4 0.019217982807567278 
		5 0.2061300586081326
		4 1 0.75649250366195731 2 0.11071419492656366 4 0.097448317232218168 
		5 0.035344984179260866
		4 1 0.76369384891837067 2 0.1118358703762702 4 0.06505651687527618 
		5 0.059413763830083004
		4 1 0.75950032060031925 2 0.11215707217643382 4 0.038796161497843762 
		5 0.089546445725403059
		4 1 0.70691801977197022 2 0.20791509534527355 4 0.054354710854744116 
		5 0.030812174028012184
		4 1 0.70949237694803391 2 0.21223263939661197 4 0.039902466544857629 
		5 0.038372517110496496
		4 1 0.70840387601709964 2 0.20955802847737162 4 0.030967019240179843 
		5 0.051071076265348826
		4 1 0.62334228751801468 2 0.31593276010869153 4 0.026960668332296354 
		5 0.033764284040997468
		4 1 0.62139973986384611 2 0.32355838079784621 4 0.027409604864490345 
		5 0.0276322744738174
		4 1 0.62505536139600981 2 0.3153684227365155 4 0.032650790349256595 
		5 0.026925425518218214
		5 1 0.55130438486223621 2 0.39483570164361148 3 0.0031725938294558434 
		4 0.038408945025346704 5 0.01227837463934958
		5 1 0.54272272051678416 2 0.40857829322907935 3 0.003232931392445253 
		4 0.023976299083541326 5 0.021489755778149721
		5 1 0.54787203550116226 2 0.39853777069854585 3 0.0033740882533522185 
		4 0.012671376658878379 5 0.037544728888061388
		5 1 0.50628472635986832 2 0.44678354856708813 3 0.0048026072390870795 
		4 0.024008573565516975 5 0.018120544268439412
		5 1 0.51322409845875472 2 0.43509174100146991 3 0.004846736533227672 
		4 0.0083652942697840012 5 0.038472129736763526
		5 1 0.51684002023082443 2 0.4307376343427205 3 0.0045101899586816735 
		4 0.041753809017229533 5 0.0061583464505438803
		5 1 0.50939344178085255 2 0.44745387452407048 3 0.0034850594491625296 
		4 0.023119905393861107 5 0.016547718852053212
		5 1 0.51625790778393554 2 0.43566491685241115 3 0.0033098831887260673 
		4 0.0082049434061636888 5 0.036562348768763499
		5 1 0.5184275171308772 2 0.43226425849014549 3 0.0030168476406864314 
		4 0.040495922342916206 5 0.0057954543953745814
		5 1 0.53141975773953321 2 0.42211855032647216 3 0.0012639055092914236 
		4 0.038039348281435265 5 0.0071584381432679683
		5 1 0.52440791401588904 2 0.43602481919179825 3 0.0016906733599841217 
		4 0.022275316466019268 5 0.015601276966309439
		5 1 0.52964447352465949 2 0.42562854218796209 3 0.0014412715176077785 
		4 0.0093069893341203094 5 0.033978723435650421
		4 1 0.74837291018999286 2 0.10975911785160308 4 0.11773561867592562 
		5 0.02413235328247848
		4 1 0.703679528981208 2 0.20323134063679818 4 0.064706739571494407 
		5 0.028382390810499383
		5 1 0.62697448980981174 2 0.30404642538200738 3 0.0010565959494184586 
		4 0.029745235769099543 5 0.038177253089662862
		5 1 0.5597371906986881 2 0.37964274166599549 3 0.0035579214447718881 
		4 0.0098123864707749062 5 0.047249759719769649
		5 1 0.52864980001254014 2 0.41260813162450322 3 0.0046947480009601611 
		4 0.002978742031034016 5 0.051068578330962518
		5 1 0.52980412154484302 2 0.41448719736070883 3 0.0027647024528253406 
		4 0.0035645660075698223 5 0.04937941263405294
		5 1 0.53692641235964222 2 0.41045186590556271 3 0.0010693019022387652 
		4 0.0052928629944645963 5 0.046259556838091867
		4 1 0.74777540578532931 2 0.11167821992192477 4 0.024098903989773195 
		5 0.11644747030297278
		4 1 0.73971467144270275 2 0.11078788638860909 4 0.018946813653069407 
		5 0.13055062851561886
		4 1 0.70649735867242547 2 0.19905763112059272 4 0.026905205181123021 
		5 0.067539805025858768
		4 1 0.70789053477215524 2 0.18607091874240989 4 0.024591707524965208 
		5 0.081446838960469656
		4 1 0.63393372960513183 2 0.29494360234769668 4 0.036688115351301842 
		5 0.034434552695869605
		4 1 0.64339645892829755 2 0.2752823908625544 4 0.036879258892512215 
		5 0.044441891316635881
		5 1 0.56801953892164658 2 0.36904871684475171 3 0.0026966267458572416 
		4 0.047365320815277764 5 0.012869796672466721
		5 1 0.58180880624633435 2 0.34961976953676599 3 0.0018802419719408828 
		4 0.049144939728369537 5 0.017546242516589296
		5 1 0.53613975116730017 2 0.40316998259818293 3 0.0034893445325016553 
		4 0.052649573198906986 5 0.0045513485031082931
		5 1 0.551281087922597 2 0.38425240344266365 3 0.0021344875146999125 
		4 0.054965568668951338 5 0.0073664524510881476
		5 1 0.53711207355791757 2 0.40322925413522448 3 0.0020617735243672127 
		4 0.051186854548545671 5 0.0064100442339451308
		5 1 0.55501959875697437 2 0.37870858076523473 3 0.0011207689743471029 
		4 0.052734727002132283 5 0.012416324501311467
		4 1 0.55138276744521197 2 0.38924630799614074 4 0.047063853550945521 
		5 0.012307071007701797
		4 1 0.56628910233390728 2 0.36580733432926876 4 0.048777222205074917 
		5 0.019126341131749002
		4 1 0.66816338021175015 2 0.0062642068031317074 4 0.20948258763985839 
		5 0.1160898253452597
		4 1 0.7051589784718213 2 0.016189719680622702 4 0.17984933457976426 
		5 0.098801967267791724
		4 1 0.75163291589164583 2 0.047665298782038394 4 0.12992579318594921 
		5 0.070775992140366645
		4 1 0.75771167781171522 2 0.11302537150051657 4 0.082127126850609175 
		5 0.047135823837159009
		5 1 0.54627133352164103 2 0.40310140160663083 3 0.0032555101555955478 
		4 0.018106908417241704 5 0.029264846298890815
		5 1 0.51025388213284406 2 0.44141808240283459 3 0.0046746686637642821 
		4 0.015713323884932337 5 0.027940042915624824
		5 1 0.51202298021703374 2 0.44327000718422138 3 0.0034373824265962628 
		4 0.015130674176975813 5 0.026138955995172745
		5 1 0.52551568246347335 2 0.4331489173165719 3 0.0017392959455112854 
		4 0.015235679002913746 5 0.02436042527152963
		4 1 0.65069606269336833 2 0.0067137642180264794 4 0.28756373169346833 
		5 0.055026441395136752
		4 1 0.68968628051702729 2 0.016641646700318827 4 0.24547021520898965 
		5 0.048201857573664124
		4 1 0.73868913849377482 2 0.047958715129237696 4 0.17675491969382673 
		5 0.036597226683160768
		4 1 0.7489232177078321 2 0.11168347381949451 4 0.11045611578740179 
		5 0.028937192685271666
		4 1 0.70359830209451746 2 0.20561481818195157 4 0.061247517221790823 
		5 0.029539362501740128
		5 1 0.62537300629427439 2 0.30816472462740757 3 0.0011031093033758378 
		4 0.02904115570988014 5 0.036318004065061915
		5 1 0.55561370401102628 2 0.38661376146599169 3 0.0034172602620124825 
		4 0.011164257267405508 5 0.043191016993564091
		5 1 0.52261597232788926 2 0.42184798873889279 3 0.0046258363228113275 
		4 0.0050166186950917364 5 0.045893583915314992
		5 1 0.52354735452451173 2 0.42410834953026216 3 0.0030390500888758409 
		4 0.0049996942675871823 5 0.044305551588763141
		5 1 0.53356914190102411 2 0.41699426265776612 3 0.0012854938156250748 
		4 0.0064848325577614467 5 0.041666269067823308
		4 1 0.66743071641596485 2 0.0061759864138056144 4 0.12395700838191794 
		5 0.2024362887883116
		4 1 0.70549722952542115 2 0.016259624229360246 4 0.10739601996780374 
		5 0.17084712627741494
		4 1 0.75325858513225785 2 0.047962566509470721 4 0.078392112528288108 
		5 0.12038673582998344
		4 1 0.75959046987764012 2 0.11372801826015758 4 0.051588182192443023 
		5 0.075093329669759318
		4 1 0.70766645783966386 2 0.21201664177726282 4 0.035369193506952445 
		5 0.044947706876120867
		4 1 0.6234442414234711 2 0.31943243198537746 4 0.030197953572031186 
		5 0.026925373019120343
		5 1 0.54812607905311295 2 0.40101369269112597 3 0.0031713954424676472 
		4 0.031455558743515369 5 0.016233274069777995
		5 1 0.5123490574940408 2 0.43873909874398048 3 0.0045290109589882404 
		4 0.03306714380810697 5 0.011315688994883494
		5 1 0.51339215269569349 2 0.44105437431345473 3 0.0032747884127364542 
		4 0.032070570600491552 5 0.010208113977623799
		5 1 0.52645752272467239 2 0.43114646496710018 3 0.0016019305939986121 
		4 0.03050648100287192 5 0.010287600711356953
		4 1 0.64899804144960449 2 0.0068079061076007624 4 0.059491344364045434 
		5 0.28470270807874926
		4 1 0.68849799556165303 2 0.017313039872162848 4 0.052897066672364386 
		5 0.24129189789381955
		4 1 0.73982501512961396 2 0.049640365254118649 4 0.040780558728054361 
		5 0.1697540608882131
		4 1 0.75098494109846814 2 0.11336934339140836 4 0.030967811478398995 
		5 0.10467790403172449
		4 1 0.70575200910339575 2 0.20532879448989377 4 0.029115698965244824 
		5 0.059803497441465778
		4 1 0.62969193766367082 2 0.3046288703347419 4 0.035128738138932081 
		5 0.030550453862655206
		5 1 0.56132228692424901 2 0.37989613077579698 3 0.0029538676296428576 
		4 0.043338622536920862 5 0.012489092133390309
		5 1 0.52814625116591962 2 0.41511160613233961 3 0.003931795753804381 
		4 0.047665177563121421 5 0.0051451693848149384
		5 1 0.52786154798939333 2 0.41752714857632717 3 0.0025710284522460353 
		4 0.04656534032801405 5 0.0054749346540195337
		5 1 0.5396749546677605 2 0.40712318716929419 3 0.0010723118653714731 
		4 0.043559018182791238 5 0.0085705281147825177
		4 1 0.63499421214158136 2 0.0081508533641361323 4 0.027749799995219201 
		5 0.32910513449906337
		4 1 0.6716885425246083 2 0.020019266582221782 4 0.025677277440966602 
		5 0.2826149134522033
		4 1 0.72371371469308721 2 0.053505911870392914 4 0.022521971875210996 
		5 0.20025840156130889
		4 1 0.74058964406110483 2 0.11214089647253216 4 0.021145375802732291 
		5 0.12612408366363084
		4 1 0.70543832413339558 2 0.19290933637108096 4 0.025944877270825468 
		5 0.075707462224697888
		4 1 0.6394560765793954 2 0.28329731813447345 4 0.036976997297670178 
		5 0.04026960798846093
		5 1 0.57733073554840386 2 0.35605871443365533 3 0.0021934644017693886 
		4 0.048364958410965733 5 0.016052127205205713
		5 1 0.54608128367941478 2 0.39081611490721124 3 0.0026439840590862114 
		4 0.053998483788228982 5 0.0064601335660587015
		5 1 0.54759825183514321 2 0.38874377548916583 3 0.0015530955874350815 
		4 0.052322707061849133 5 0.0097821700264067342
		4 1 0.56016753669044972 2 0.37519393115041977 4 0.048353065398332007 
		5 0.016285466760798607
		4 1 0.70671967368904109 2 0.21101886820551802 4 0.047638457691737177 
		5 0.03462300041370376
		5 1 0.62188122145124303 2 0.31926706941366351 3 0.0010310982287448978 
		4 0.027246764628364464 5 0.030573846277984061
		4 1 0.71181394930615483 2 0.028705960791896974 4 0.22675365059270008 
		5 0.032726439309248206
		4 1 0.71671503988261742 2 0.029774671054694134 4 0.20961260419217809 
		5 0.043897684870510406
		4 1 0.72394646778111071 2 0.029337853778475032 4 0.1852621523873148 
		5 0.061453526053099401
		4 1 0.72965614325914885 2 0.029639364754461044 4 0.15451756405660103 
		5 0.086186927929789117;
	setAttr ".wl[114:228].w"
		4 1 0.7326846259993065 2 0.029179337504953155 4 0.12314126554973506 
		5 0.11499477094600538
		4 1 0.72989624267202491 2 0.029891936525271161 4 0.093659807055384139 
		5 0.14655201374731977
		4 1 0.72412929771064194 2 0.029969541174042248 4 0.06788389215790297 
		5 0.17801726895741291
		4 1 0.71513998882445251 2 0.031366821782124368 4 0.047995868008792179 
		5 0.20549732138463084
		4 1 0.70639774496482199 2 0.032589066343127256 4 0.033425233192798817 
		5 0.22758795549925204
		4 1 0.69897222927515745 2 0.035133546171197877 4 0.025217640326863286 
		5 0.24067658422678137
		4 1 0.69479149073129731 2 0.036423627471216531 4 0.021157318529515821 
		5 0.24762756326797022
		4 1 0.73483334818534507 2 0.08075648403147552 4 0.019086662511124047 
		5 0.16532350527205539
		4 1 0.73743571314877721 2 0.080404497548133558 4 0.021809216710215403 
		5 0.16035057259287389
		4 1 0.74404285988155039 2 0.079068387537048104 4 0.026880411989367581 
		5 0.15000834059203394
		4 1 0.75031380004601689 2 0.078757781536825625 4 0.03601985354042217 
		5 0.13490856487673536
		4 1 0.75759504919492582 2 0.077689966461944676 4 0.04833375603430691 
		5 0.11638122830882265
		4 1 0.76060887667752464 2 0.077865228983170054 4 0.065045272348418587 
		5 0.096480621990886792
		4 1 0.76230105891109878 2 0.077065330042390176 4 0.084259741949653869 
		5 0.076373869096857186
		4 1 0.7583902351339642 2 0.077454492622585594 4 0.10555423730460395 
		5 0.058601034938846087
		4 1 0.75424065104484583 2 0.076729808345722503 4 0.12573468483959374 
		5 0.043294855769837916
		4 1 0.7482851330524255 2 0.0770307984805359 4 0.14166840299102534 
		5 0.033015665476013277
		4 1 0.74606851306538857 2 0.076131114703569466 4 0.15083417658549805 
		5 0.026966195645543933
		4 1 0.72746886893076956 2 0.14781781447043896 4 0.021498586052478841 
		5 0.10321473054631246
		4 1 0.72728939729785191 2 0.15124196012400046 4 0.023098639094531193 
		5 0.09837000348361627
		4 1 0.73007822526868593 2 0.15429567915160466 4 0.025435682011000639 
		5 0.090190413568708772
		4 1 0.73256336285444112 2 0.15743994647566906 4 0.029526431057847354 
		5 0.080470259612042502
		4 1 0.73639510326669289 2 0.15927378752453814 4 0.034891526647873934 
		5 0.069439582560895052
		4 1 0.73751854119722926 2 0.1606307406153375 4 0.042901594485919944 
		5 0.05894912370151336
		4 1 0.73853175234843793 2 0.16040002799830649 4 0.052395918522816366 
		5 0.048672301130439279
		4 1 0.73595435965976241 2 0.15984164732413036 4 0.063864262288212834 
		5 0.040339730727894367
		4 1 0.73394391306067663 2 0.15803540960090726 4 0.07471305580491118 
		5 0.033307621533504958
		4 1 0.73028240049602344 2 0.15690146416917597 4 0.083779318732551317 
		5 0.029036816602249309
		4 1 0.72893333081914491 2 0.15570181718370082 4 0.088707293154618796 
		5 0.026657558842535546
		4 1 0.67648820725300185 2 0.23143114458250838 4 0.030458706610489768 
		5 0.061621941553999991
		4 1 0.67326375264954086 2 0.23907226823559377 4 0.031120132322766138 
		5 0.05654384679209927
		4 1 0.67076759189864787 2 0.24763585621980047 4 0.031415165497002781 
		5 0.050181386384548943
		4 1 0.66863720801848725 2 0.25554475656972969 4 0.03148046946763728 
		5 0.044337565944145722
		4 1 0.66744475453909868 2 0.26219391180097967 4 0.031356820736498751 
		5 0.039004512923422906
		4 1 0.66650571683854321 2 0.26579450819058431 4 0.032058140849407182 
		5 0.035641634121465426
		4 1 0.66611795696375042 2 0.26714443201421173 4 0.033486665696015994 
		5 0.03325094532602188
		4 1 0.66566441197453274 2 0.26511740279367746 4 0.03670578799396558 
		5 0.032512397237824134
		4 1 0.66583453302107865 2 0.26164266989435392 4 0.040193369122887818 
		5 0.032329427961679591
		4 1 0.66581640958525667 2 0.25749726216663926 4 0.043928632917579521 
		5 0.032757695330524542
		4 1 0.6660232581139478 2 0.25485259700331347 4 0.045919602948698887 
		5 0.033204541934039877
		5 1 0.59068483889436729 2 0.3460386286455836 3 0.0022424226713166537 
		4 0.018436863878224779 5 0.042597245910507717
		5 1 0.58783284508606215 2 0.35147300124445308 3 0.0021842649397693617 
		4 0.018918104058226175 5 0.039591784671489237
		5 1 0.58389212450445371 2 0.35921546669263527 3 0.0021141474213675561 
		4 0.019657897386398733 5 0.035120363995144753
		5 1 0.5819490763744446 2 0.36400875124351406 3 0.0020663327512256799 
		4 0.022378666202615284 5 0.029597173428200355
		5 1 0.5810053426335291 2 0.36642298355245928 3 0.0020218656252084513 
		4 0.026021042339038229 5 0.024528765849764964
		5 1 0.58359500502291639 2 0.36222081806244705 3 0.0020135236297105048 
		4 0.030877998141619706 5 0.021292655143306267
		5 1 0.58716490083754325 2 0.35556474307547153 3 0.0019876719517691269 
		4 0.03551643610021387 5 0.019766248035002262
		5 1 0.5935102985704872 2 0.34437555928086289 3 0.0019047642089055565 
		4 0.039214195341891724 5 0.020995182597852713
		5 1 0.59985439216950909 2 0.33319771168061274 3 0.0017198487437823972 
		4 0.041726034278413371 5 0.023502013127682447
		5 1 0.60643377106062779 2 0.32217314836452593 3 0.0014836206371420244 
		4 0.042700886531042294 5 0.027208573406661968
		5 1 0.61042548963347154 2 0.31554344540628376 3 0.0013094854412431071 
		4 0.043066768458634754 5 0.029654811060366881
		5 1 0.54018676772635787 2 0.40076650008899395 3 0.0044067549226849785 
		4 0.0056591321330093014 5 0.048980845128953968
		5 1 0.53504640643578616 2 0.40879563791550649 3 0.0042657281839991864 
		4 0.0076673837362398831 5 0.044224843728468168
		5 1 0.52837619511219291 2 0.41912217584999267 3 0.0042442833142758152 
		4 0.011094079477401621 5 0.037163266246136986
		5 1 0.52505482401122405 2 0.4252822875254571 3 0.0041627151421547636 
		4 0.017232831604180012 5 0.02826734171698423
		5 1 0.52350441615994503 2 0.42786014212568074 3 0.0041526469282585641 
		4 0.024577466553394104 5 0.019905328232721627
		5 1 0.52756216757567242 2 0.42205702494385555 3 0.0040625384737026041 
		4 0.032620237066296374 5 0.013698031940473003
		5 1 0.53309898914376108 2 0.41330208667489121 3 0.0039601254103644509 
		4 0.040051344510339711 5 0.0095874542606435419
		5 1 0.54213314759188969 2 0.40019594868865044 3 0.0036019440744840779 
		4 0.045679172675423832 5 0.0083897869695519905
		5 1 0.55032512852928916 2 0.38832757294539544 3 0.0031367308429820447 
		4 0.049744078829602689 5 0.0084664888527306789
		5 1 0.55858260650100078 2 0.37729068287092782 3 0.0025423354940278219 
		4 0.051485384768482703 5 0.010098990365560808
		5 1 0.5636444190340586 2 0.37073432101770531 3 0.0021283417625943485 
		4 0.05219435043758739 5 0.011298567748054327
		5 1 0.52696129381082069 2 0.41626647236905029 3 0.0038826844983428869 
		4 0.0031772348615312501 5 0.04971231446025505
		5 1 0.52067087680666413 2 0.4256754532595744 3 0.0040107888323110893 
		4 0.0051234078601636694 5 0.044519473241286758
		5 1 0.51357433668004582 2 0.43654139933896247 3 0.0041815397875588894 
		4 0.0091252025044808571 5 0.036577521688952043
		5 1 0.50946047002002204 2 0.4435985791446842 3 0.004218516995645182 
		4 0.015953698922505911 5 0.026768734917142874
		5 1 0.50786368197984322 2 0.44611869373485918 3 0.0042242740947615494 
		4 0.024124052207673604 5 0.017669297982862535
		5 1 0.51165477801072601 2 0.44042391063182917 3 0.0040434029950708571 
		4 0.032871126500512174 5 0.011006781861861671
		5 1 0.5174595411829177 2 0.43109665632094329 3 0.0038007274347138702 
		4 0.040988949741130216 5 0.0066541253202950044
		5 1 0.5264874084570047 2 0.41772836612773656 3 0.0033251679797621937 
		4 0.047156938795947227 5 0.0053021186395491157
		5 1 0.53540886309341618 2 0.40476850819978655 3 0.0027673455516722847 
		4 0.051522477799913854 5 0.0055328053552113005
		5 1 0.5443233855707883 2 0.39286851630528696 3 0.0021397454170657177 
		4 0.05334520077804477 5 0.0073231519288143735
		5 1 0.55054130835423265 2 0.38492311541946439 3 0.0016820019499956278 
		4 0.053897779320918465 5 0.008955794955388929
		5 1 0.53360572929999128 2 0.41299006827644225 3 0.0017429100625689336 
		4 0.0047008949167857755 5 0.046960397444211641
		5 1 0.52848315903472232 2 0.42134219163531667 3 0.0020551262945381313 
		4 0.0060458823912608239 5 0.042073640644162247
		5 1 0.52317041199659131 2 0.43071585044447058 3 0.0023005293682238333 
		4 0.0094871246454765901 5 0.034326083545237709
		5 1 0.51934051086171407 2 0.43759118719950585 3 0.0024668818916054936 
		4 0.01556693861150754 5 0.025034481435667146
		5 1 0.51814335757992502 2 0.43973261786815843 3 0.0024622370948739255 
		4 0.023053646039951102 5 0.016608141417091587
		5 1 0.52073384331547024 2 0.43491886142658598 3 0.0023111198804807798 
		4 0.031263666739273006 5 0.010772508638189864
		5 1 0.52589296752385395 2 0.425738982526016 3 0.0020412241324931535 
		4 0.038885645170088953 5 0.007441180647547738
		5 1 0.53433222051955598 2 0.41168575282995529 3 0.0017140133868309042 
		4 0.044632556243068437 5 0.0076354570205895379
		5 1 0.54469921986403125 2 0.39549327330400208 3 0.001332362905196146 
		4 0.04828055632918106 5 0.010194587597589505
		5 1 0.55437947219366102 2 0.38117038240646539 3 0.0010150873627924103 
		4 0.049706244712073286 5 0.013728813325007848
		4 1 0.56109378542325639 2 0.37262565430934713 4 0.050102078550352536 
		5 0.016178481717043947
		4 1 0.66110269986345926 2 0.010019190002007326 4 0.2883137992613613 
		5 0.04056431087317211
		4 1 0.66817751819475124 2 0.010428769986782833 4 0.26663918074230686 
		5 0.054754531076159012
		4 1 0.67593314270462779 2 0.010062728489562016 4 0.23579927469189044 
		5 0.078204854113919808
		4 1 0.68322190270543814 2 0.010105722040881965 4 0.19589245108968301 
		5 0.11077992416399692
		4 1 0.68529614581156828 2 0.0097531138420047254 4 0.15590811665555376 
		5 0.14904262369087337
		4 1 0.68229048752473764 2 0.010126521315483228 4 0.11748685484909832 
		5 0.19009613631068079
		4 1 0.67441111408892651 2 0.010164932461941058 4 0.08416294736871173 
		5 0.23126100608042063
		4 1 0.66519425768045526 2 0.010852706988927254 4 0.058065483929292644 
		5 0.26588755140132475
		4 1 0.65575105865368977 2 0.011262040664464828 4 0.039020848276675763 
		5 0.29396605240516965
		4 1 0.65013745126352152 2 0.012576907900672256 4 0.027980105580199078 
		5 0.30930553525560717
		4 1 0.64606774170171799 2 0.013130020587577812 4 0.02231568686673651 
		5 0.31848655084396771
		4 1 0.65081471810931868 2 0.0063307750995259954 4 0.28807534783962868 
		5 0.054779158951526671
		4 1 0.66634462425578334 2 0.0086832389336141593 4 0.27282323296162325 
		5 0.052148903848979279
		4 1 0.67540224484070122 2 0.0085046582700439317 4 0.23881928244682044 
		5 0.077273814442434571
		4 1 0.66229893106069793 2 0.0065106501350258427 4 0.24911660219218365 
		5 0.082073816612092579
		4 1 0.69218406684563172 2 0.015038217381604426 4 0.24503967000755159 
		5 0.0477380457652124
		4 1 0.70108092154865131 2 0.015185660333152735 4 0.21305760889269845 
		5 0.070675809225497641
		4 1 0.71960009702328254 2 0.026745681946837706 4 0.21167208316572 
		5 0.041982137864159871
		4 1 0.727747146135729 2 0.026735310821493434 4 0.18386062364243019 
		5 0.061656919400347267
		4 1 0.67026500249124665 2 0.0056372828146113831 4 0.16529183777138973 
		5 0.15880587692275233
		4 1 0.67039331586651441 2 0.0064153214850465809 4 0.2063506126856918 
		5 0.11684074996274729
		4 1 0.68397432055452423 2 0.0089479537631967521 4 0.19565110848473738 
		5 0.11142661719754153
		4 1 0.68561509188993641 2 0.0087084164753778309 4 0.15490747751844713 
		5 0.15076901411623855
		4 1 0.66764730057229871 2 0.0060989533993782733 4 0.12295295272984143 
		5 0.20330079329848166
		4 1 0.68176226391495176 2 0.0090198205386959537 4 0.11625941794459277 
		5 0.19295849760175954
		4 1 0.67258262258526369 2 0.0089331124821893319 4 0.082820241336293468 
		5 0.23566402359625366
		4 1 0.65985609895835673 2 0.0066421965380725019 4 0.087496831261696911 
		5 0.24600487324187392
		4 1 0.65002648229058324 2 0.0068616972981776344 4 0.059606291733940366 
		5 0.28350552867729878
		4 1 0.66384741153699656 2 0.0097291020008327088 4 0.057100020573475942 
		5 0.26932346588869477
		4 1 0.65328274865729108 2 0.010082458750860957 4 0.03789861912322439 
		5 0.29873617346862347
		1 1 0.64278184989384457;
	setAttr ".wl[228:342].w"
		3 2 0.0077618409589857397 4 0.040582007381736007 5 0.30887430176543373
		4 1 0.64782447572475199 2 0.011711151179436044 4 0.027007587787262092 
		5 0.31345678530854987
		4 1 0.64625656642404072 2 0.013296126721561488 4 0.022461446228103428 
		5 0.31798586062629441
		4 1 0.63548747539680506 2 0.0096469816220634639 4 0.023382796574794609 
		5 0.33148274640633696
		4 1 0.6402720032550292 2 0.0093177064281895639 4 0.029680548632585423 
		5 0.32072974168419599
		4 1 0.73360814653192563 2 0.026100580895749109 4 0.15339856625949161 
		5 0.086892706312833717
		4 1 0.73537399209736309 2 0.02577751563755239 4 0.12172013778070588 
		5 0.11712835448437864
		4 1 0.70827525709699191 2 0.015613889305546325 4 0.14063310683921237 
		5 0.13547774675824947
		4 1 0.70673450677811145 2 0.01646197001685356 4 0.17568523328667127 
		5 0.1011182899183637
		4 1 0.73180990116964018 2 0.026359541049606517 4 0.091861250712981873 
		5 0.14996930706777142
		4 1 0.72456946339530526 2 0.026825671299324307 4 0.06612475408073927 
		5 0.18248011122463118
		4 1 0.69740544661109594 2 0.016277371939818316 4 0.076598087790206826 
		5 0.20971909365887895
		4 1 0.70481321898750326 2 0.016817656296081708 4 0.10633796336472141 
		5 0.17203116135169369
		4 1 0.7148714459731782 2 0.029155445154468853 4 0.046617519496786365 
		5 0.20935558937556661
		4 1 0.70511307815820157 2 0.03214470648027147 4 0.033009620485977838 
		5 0.22973259487554915
		4 1 0.67859396677612271 2 0.01900597772565905 4 0.036639320503891085 
		5 0.26576073499432717
		4 1 0.68867956633033844 2 0.018541973459871765 4 0.054238737478021624 
		5 0.23853972273176816
		4 1 0.67265004732600564 2 0.021246077336639364 4 0.026882032704416518 
		5 0.27922184263293842
		4 1 0.69865800338907791 2 0.035682287390476318 4 0.025592551662050215 
		5 0.24006715755839558
		4 1 0.69457650110714753 2 0.03708751449809989 4 0.021684694820346212 
		5 0.24665128957440641
		4 1 0.67000433649153446 2 0.023077875411379675 4 0.022861673071356912 
		5 0.28405611502572903
		4 1 0.77188553392030557 2 0.070127423690168569 4 0.081799808519846529 
		5 0.076187233869679447
		4 1 0.76804767950990083 2 0.070793156466198257 4 0.10396955844116285 
		5 0.057189605582738154
		4 1 0.76190535173525564 2 0.10956586517810755 4 0.0816229100877221 
		5 0.046905872998914744
		4 1 0.76249073811427304 2 0.11080624087318074 4 0.065545278280815106 
		5 0.061157742731731142
		4 1 0.76146481909527108 2 0.10920870432661012 4 0.03797586138304529 
		5 0.091350615195073523
		4 1 0.76209950929524828 2 0.072837720666713929 4 0.046242724563356187 
		5 0.11882004547468161
		4 1 0.76529318412963432 2 0.073245920883576468 4 0.063206770935986867 
		5 0.098254124050802347
		4 1 0.75920561338885484 2 0.11229565342425991 4 0.051582478330367575 
		5 0.076916254856517818
		4 1 0.73927531444400185 2 0.15709789521241435 4 0.033871451605763339 
		5 0.06975533873782043
		4 1 0.73944777500400327 2 0.15924376949589902 4 0.042111706718265383 
		5 0.059196748781832377
		4 1 0.70678422435867239 2 0.21236081335133034 4 0.035240972502656454 
		5 0.045613989787340749
		4 1 0.70524420498882423 2 0.20968196277279083 4 0.032020847713847576 
		5 0.053052984524537508
		4 1 0.66716991879540988 2 0.26219890957364078 4 0.031254118849331908 
		5 0.03937705278161744
		4 1 0.66613606333383668 2 0.26659336449695492 4 0.031301058898988078 
		5 0.035969513270220396
		4 1 0.62576353045653377 2 0.31735054885931974 4 0.029201645708917281 
		5 0.027684274975229271
		4 1 0.62902837963508118 2 0.30937184161538156 4 0.032577717302300281 
		5 0.029022061447236992
		5 1 0.58962372906996641 2 0.3581994958030843 3 0.0018688427969203968 
		4 0.028922919094832848 5 0.021385013235196208
		5 1 0.59444881736626232 2 0.34853389099766185 3 0.0019086525104428584 
		4 0.034483776620683332 5 0.020624862504949687
		5 1 0.55825949930336138 2 0.39318085598868635 3 0.0031995683936372351 
		4 0.016097673212205073 5 0.02926240310210998
		5 1 0.53785541000811687 2 0.41586281170530737 3 0.0040551925914435721 
		4 0.014436808110053587 5 0.027789777585078602
		5 1 0.53809481267080495 2 0.41702890587102043 3 0.0038959008697415174 
		4 0.021952019007192066 5 0.019028361581241184
		5 1 0.5598304617349078 2 0.39264035095377225 3 0.0030017820370997553 
		4 0.022490941408362088 5 0.022036463865857961
		5 1 0.56219397408127514 2 0.38832889550392752 3 0.0030424654427859766 
		4 0.029759766151991832 5 0.016674898820019574
		5 1 0.5424822035895146 2 0.41001265844229395 3 0.0038060273070753868 
		4 0.030697806728819541 5 0.013001303932296551
		5 1 0.54706431790177645 2 0.4013981395203377 3 0.0035801882868170508 
		4 0.038497115078237422 5 0.0094602392128314231
		5 1 0.56805669111298229 2 0.37789014457591197 3 0.0028917067319172212 
		4 0.03649708606464977 5 0.014664371514538808
		5 1 0.52906028754744405 2 0.42596501597951475 3 0.0040572985999122978 
		4 0.014542010124214213 5 0.026375387748914698
		5 1 0.52662584605685514 2 0.42998072996227221 3 0.0034536027641573564 
		4 0.014805965116145748 5 0.02513385610056966
		5 1 0.52600775121684318 2 0.43169562772582992 3 0.0034342360199477715 
		4 0.022879262997631988 5 0.015983122039747191
		5 1 0.53029855523322733 2 0.42543959528831055 3 0.0038897360989767525 
		4 0.022745833042033658 5 0.017626280337451516
		5 1 0.53322530102996102 2 0.42056734162157772 3 0.0037253275155727959 
		4 0.031394709595870429 5 0.01108732023701803
		5 1 0.52962366836729768 2 0.42583544038242277 3 0.0031532497852934131 
		4 0.031618577369799124 5 0.009769064095187031
		5 1 0.53355291845182851 2 0.41755692889055612 3 0.0028517300175126569 
		4 0.039590967202276305 5 0.0064474554378264803
		5 1 0.53844855896342825 2 0.41111883891970735 3 0.0033346598613825679 
		4 0.039127456428229769 5 0.0079704858272520995
		5 1 0.53018866115152563 2 0.42685328586130178 3 0.0023209856524572118 
		4 0.031206545751500107 5 0.0094305215832152962
		5 1 0.53121528690119013 2 0.42685032130100581 3 0.0016362754846685342 
		4 0.030735110146986003 5 0.0095630061661495635
		5 1 0.53486645670838229 2 0.4184747003284337 3 0.0013772599907592924 
		4 0.038323702313315687 5 0.0069578806591090291
		5 1 0.53435723673878011 2 0.41781186492581712 3 0.0020215182517973962 
		4 0.038768599790913669 5 0.0070407802926918213
		5 1 0.52879360653129748 2 0.42895742031963935 3 0.0025256123360562635 
		4 0.015303040399906534 5 0.024420320413100449
		5 1 0.53029371603927367 2 0.42849236375027544 3 0.0018138482167034987 
		4 0.015543266929043117 5 0.023856805064704344
		5 1 0.52919710612442339 2 0.43039237236037081 3 0.0018721209793537514 
		4 0.022828679857562841 5 0.015709720678289154
		5 1 0.52854678125307297 2 0.42947467657267696 3 0.0025382387464683541 
		4 0.023054382239405629 5 0.016385921188376146
		4 1 0.76105724139913833 2 0.071854018657188518 4 0.12532266353990634 
		5 0.04176607640376695
		4 1 0.75424100754344847 2 0.072660984018453514 4 0.14232305917074142 
		5 0.030774949267356466
		4 1 0.7518519206874138 2 0.10956050646048544 4 0.11023029515473991 
		5 0.028357277697360902
		4 1 0.75468579261104063 2 0.11088449490175552 4 0.097648764466324797 
		5 0.036780948020878869
		4 1 0.73657808025226901 2 0.1562588232164456 4 0.074302221700673951 
		5 0.032860874830611467
		4 1 0.73241122143228021 2 0.15546720086326976 4 0.083477369376657923 
		5 0.028644208327792041
		4 1 0.70334202861133011 2 0.20536159139006738 4 0.061229865211081681 
		5 0.030066514787520884
		4 1 0.7039322620107531 2 0.20845478822942715 4 0.055193839093252289 
		5 0.032419110666567601
		4 1 0.66615119042733695 2 0.26104042913802405 4 0.039537863112614993 
		5 0.033270517322024025
		4 1 0.62730483738586185 2 0.31037790540733623 4 0.027373236023638312 
		5 0.034944021183163622
		4 1 0.66601409509564369 2 0.25692481598128047 4 0.043408716857104124 
		5 0.033652372065971749
		5 1 0.62744108747939353 2 0.30504641287633133 3 0.0011254070428652614 
		4 0.028966909425386305 5 0.037420183176023553
		5 1 0.59199362086392426 2 0.34697164167400568 3 0.0023064315600154223 
		4 0.017921419944830503 5 0.040806885957224155
		5 1 0.59169498872996584 2 0.35103625268368344 3 0.0021543635200971653 
		4 0.019146002137919879 5 0.035968392928333738
		5 1 0.56382208466076078 2 0.37850810420871939 3 0.0035221501687833839 
		4 0.010953257350237434 5 0.043194403611499059
		5 1 0.54418192319328129 2 0.39998689040449159 3 0.0042752876912890156 
		4 0.0067604363486706851 5 0.044795462362267342
		5 1 0.54315692799604187 2 0.40590302992477112 3 0.0039752112118479109 
		4 0.010252931476683011 5 0.036711899390656139
		5 1 0.5642333755254807 2 0.38215706010506989 3 0.0032128233206330141 
		4 0.01411246584207607 5 0.036284275206740324
		5 1 0.53479505655829951 2 0.4107919320572308 3 0.0041391966936357733 
		4 0.0055156854440328125 5 0.044758129246801039
		5 1 0.53217920160218546 2 0.41479735559144865 3 0.0033995807948953866 
		4 0.0053684993303184268 5 0.044255362681151829
		5 1 0.53021197607558368 2 0.42184620082914714 3 0.0033541018513073588 
		4 0.0093049428682567409 5 0.035282778375705037
		5 1 0.53430606145927284 2 0.41612654586052666 3 0.0038814521176612324 
		4 0.0099038931054715156 5 0.035782047457067694
		5 1 0.53384303442181213 2 0.41476516038624278 3 0.0023501505351727131 
		4 0.0061317908343475631 5 0.042909863822424787
		5 1 0.5316731310520495 2 0.42172494749483108 3 0.0024337375076767635 
		4 0.01004270071983771 5 0.034125483225604887
		5 1 0.53589023943901515 2 0.41403022213078722 3 0.0015074337223834951 
		4 0.0067514413273309882 5 0.041820663380483215
		5 1 0.53281532009794508 2 0.42173257638248396 3 0.0017334283165412561 
		4 0.010435719165423589 5 0.033282956037606226
		4 1 0.74761723850454065 2 0.11055322458268158 4 0.023935575993993312 
		5 0.11789396091878453
		4 1 0.74506243593085453 2 0.077637255906209124 4 0.026183620729637751 
		5 0.15111668743329856
		4 1 0.75174511758552742 2 0.076176087670990447 4 0.034919299527228019 
		5 0.1371594952162542
		4 1 0.74976925037724895 2 0.11251331528491254 4 0.031113791635377457 
		5 0.10660364270246112
		4 1 0.73760305283103589 2 0.11172099977336207 4 0.01958390898969032 
		5 0.13109203840591188
		4 1 0.73314750735454448 2 0.081699839352880027 4 0.019690800725412651 
		5 0.16546185256716284
		4 1 0.7361938735872201 2 0.080990796507074636 4 0.022216149983092931 
		5 0.16059917992261241
		4 1 0.73793881350205281 2 0.11290648888699406 4 0.021988184188167469 
		5 0.12716651342278562
		4 1 0.70650253400223439 2 0.19653025028442586 4 0.027047183127926838 
		5 0.069920032585412933
		4 1 0.73067787954324259 2 0.15238949189102488 4 0.025206056541372715 
		5 0.091726572024359895
		4 1 0.73163213771826963 2 0.15665427518918706 4 0.029734898376426722 
		5 0.081978688716116604
		4 1 0.70318814081475112 2 0.20452700470444024 4 0.03005178370356042 
		5 0.06223307077724826
		4 1 0.70635255584288537 2 0.18675796967751412 4 0.025115730369772205 
		5 0.081773744109828309
		4 1 0.72544162702083537 2 0.14866391092531531 4 0.022103793003804679 
		5 0.10379066905004468
		4 1 0.72550462554826212 2 0.1506578694364033 4 0.023657439267390449 
		5 0.10018006574794411
		4 1 0.70378430395818836 2 0.1917239366637517 4 0.026582584887373126 
		5 0.077909174490686822
		4 1 0.67274201746157813 2 0.24317801612745119 4 0.031324840379676318 
		5 0.052755126031294376
		4 1 0.66873415961059968 2 0.25297673898274892 4 0.031956511393981701 
		5 0.046332590012669657
		4 1 0.63345852452853024 2 0.29828712262701246 4 0.035093867117509406 
		5 0.033160485726947887
		4 1 0.63817353605185123 2 0.28737304207431608 4 0.036343438119862632 
		5 0.038109983753969998
		4 1 0.67601114229189629 2 0.23110376117851136 4 0.030737246758133364 
		5 0.062147849771458985
		4 1 0.67372874615769596 2 0.23601322675706499 4 0.031372723952785959 
		5 0.058885303132453048
		4 1 0.64124193349707115 2 0.27932230585807066 4 0.036987639972280426 
		5 0.042448120672577742
		4 1 0.64297762429583205 2 0.2753327429627373 4 0.037054301978209567 
		5 0.044635330763221154
		5 1 0.59974240258469425 2 0.33733529093903858 3 0.0018630327490587982 
		4 0.038709832722864587 5 0.022349441004343926
		3 1 0.60517731087367199 2 0.32652438978742737 3 0.001604487222008643;
	setAttr ".wl[342:459].w"
		2 4 0.041206684631368673 5 0.025487127485523366
		5 1 0.60909130512706045 2 0.31857724933856818 3 0.0013735010866558282 
		4 0.042576844222598942 5 0.028381100225116682
		5 1 0.61128990866669597 2 0.31438081448154742 3 0.0012889098871980357 
		4 0.042911689951898792 5 0.030128677012659928
		5 1 0.57300745187923352 2 0.3678947796049265 3 0.0026845465659013283 
		4 0.041951480945812365 5 0.014461741004126262
		5 1 0.55362343686690574 2 0.38982461754631292 3 0.0030592793624715838 
		4 0.044478412719436249 5 0.0090142535048735282
		5 1 0.5589143861492254 2 0.38047716450615821 3 0.0024864521247346103 
		4 0.048602119902583722 5 0.0095198773172981803
		5 1 0.57926281866196094 2 0.35707336385278354 3 0.0021702622394814304 
		4 0.04508387033028681 5 0.016409684915487326
		5 1 0.58298904044470123 2 0.34995121419028774 3 0.0018496506858578148 
		4 0.047229296175361674 5 0.017980798503791529
		5 1 0.56384622119498851 2 0.37233276057684106 3 0.0020396871759542482 
		4 0.050695800862793711 5 0.011085530189422498
		5 1 0.56599165824460307 2 0.36844585034102539 3 0.0019397224851314175 
		4 0.051606762281867322 5 0.012016006647372917
		5 1 0.58551985340058355 2 0.34559941213740658 3 0.0017396312575320373 
		4 0.047723172034374317 5 0.019417931170103413
		5 1 0.54385183959937433 2 0.40111321942374284 3 0.0028063982908273369 
		4 0.045458568484056008 5 0.0067699742019995939
		5 1 0.53957192220539307 2 0.40660049536073056 3 0.0022598285769053505 
		4 0.045698902889165956 5 0.0058688509678052137
		5 1 0.54444003580942679 2 0.39733797172388952 3 0.0017991434183475589 
		4 0.050180514365169106 5 0.0062423346831670815
		5 1 0.54944563909547262 2 0.39151414448433675 3 0.0022395843887860049 
		4 0.049502869781280726 5 0.007297762250123796
		5 1 0.55334221940911088 2 0.38450513202422931 3 0.0018698934783160522 
		4 0.05220083221305645 5 0.0080819228752873513
		5 1 0.55145596972046251 2 0.3861818282418909 3 0.001465805413952288 
		4 0.05192967367930662 5 0.0089667229443877519
		5 1 0.55387378634335938 2 0.38153023002151532 3 0.001460796921519722 
		4 0.053008100562984557 5 0.01012708615062103
		5 1 0.55612218797991753 2 0.37968340395735845 3 0.001851225099916776 
		4 0.05294531593171492 5 0.009397867031092362
		5 1 0.53990205419534221 2 0.40713357970343933 3 0.0015863479743973921 
		4 0.044814772638176278 5 0.0065632454886448135
		5 1 0.54294450185634469 2 0.40380315457287574 3 0.0010836798212218331 
		4 0.043506369238326806 5 0.0086622945112308867
		4 1 0.55311315707437869 2 0.3876842339112111 4 0.046833964840510646 
		5 0.012368644173899568
		5 1 0.54837602096952964 2 0.39271512076119264 3 0.0012657965442600164 
		4 0.048145684617617104 5 0.0094973771074004076
		5 1 0.55646620399555879 2 0.37960457146040105 3 0.0010236388406554891 
		4 0.049887368173214791 5 0.013018217530169855
		5 1 0.55813788956898946 2 0.37591556824321493 3 0.0010344814398745778 
		4 0.051171505593641288 5 0.013740555154279728
		4 1 0.56095299281175848 2 0.37475084720822777 4 0.048277684025983106 
		5 0.01601847595403072
		4 1 0.56239327743003997 2 0.37157241615881659 4 0.049436688260904686 
		5 0.016597618150238858
		4 1 0.6504172355419191 2 0.0072502092446680728 4 0.29826396923211784 
		5 0.044068585981295025
		4 1 0.66529310526811736 2 0.010296016262727754 4 0.28163766180791144 
		5 0.042773216661243341
		4 1 0.71283933508744857 2 0.029064003546349484 4 0.22408189160494613 
		5 0.034014769761255836
		4 1 0.68830998347691807 2 0.017565957665932667 4 0.25427397221246278 
		5 0.039850086644686727
		4 1 0.74709560737197112 2 0.075500453895679553 4 0.15046036522996456 
		5 0.026943573502384813
		4 1 0.74517920934350379 2 0.11193486568173873 4 0.11675788997478202 
		5 0.026128034999975479
		4 1 0.72773867140466231 2 0.15641840320911257 4 0.088396009821925262 
		5 0.027446915564299824
		4 1 0.70042257995211121 2 0.20484056068271556 4 0.064896804863074767 
		5 0.029840054502098472
		4 1 0.66515818531979509 2 0.25502468376245885 4 0.045901901423732031 
		5 0.033915229494013988
		5 1 0.6276661955027073 2 0.30226116570232048 3 0.0012380681126690669 
		4 0.03050583478821426 5 0.038328735894088958
		5 1 0.59324153621229281 2 0.34299514985252777 3 0.002354929242475246 
		4 0.019125003103574571 5 0.04228338158912967
		5 1 0.54498420017225413 2 0.39648708740044736 3 0.0042240079969644295 
		4 0.006302862634068966 5 0.048001841796265099
		5 1 0.56544625293599893 2 0.37440827078192251 3 0.0034147522132487369 
		4 0.011548377389663968 5 0.045182346679165868
		5 1 0.53144490817974654 2 0.41256820969247976 3 0.0035894939068031777 
		4 0.0039461786234760935 5 0.048451209597494362
		5 1 0.53496849242467559 2 0.4081138388076484 3 0.0041618616569993085 
		4 0.0046858673759138511 5 0.048069939734762854
		5 1 0.53547139381528097 2 0.41156535911552833 3 0.0016687186870595354 
		4 0.0052925519265615692 5 0.046001976455569665
		5 1 0.53264086420528245 2 0.41334648145318542 3 0.0025932666329843393 
		4 0.0047337716602119037 5 0.046685616048335841
		4 1 0.73910944807597945 2 0.15940414197967034 4 0.052223138418771471 
		5 0.049263271525578772
		4 1 0.70522035402938454 2 0.21279601078897883 4 0.041381895548975964 
		5 0.040601739632660623
		4 1 0.66557336363792974 2 0.2666596812384181 4 0.033246895090567073 
		5 0.034520060033085033
		4 1 0.62614765099121639 2 0.31634515126626622 4 0.02770356511625191 
		5 0.029803632626265505
		5 1 0.59079400714155561 2 0.35659306216590908 3 0.0019375688429703825 
		4 0.024679796551003809 5 0.025995565298561129
		4 1 0.73637701819345036 2 0.15892212440529549 4 0.063792483136630648 
		5 0.040908374264623543
		4 1 0.70305074325180472 2 0.21146920951861564 4 0.048797940319425394 
		5 0.036682106910154236
		4 1 0.66508464129293365 2 0.26402335788615505 4 0.036804168914415673 
		5 0.034087831906495607
		5 1 0.62631758310994867 2 0.31238494947732398 3 0.0010499236871812892 
		4 0.027860843172657739 5 0.032386700552888385
		5 1 0.59176651957120785 2 0.3532987800789007 3 0.0020853561109715176 
		4 0.021946078768446627 5 0.030903265470473309
		4 1 0.74080890922681564 2 0.046865743325577351 4 0.17504734696212509 
		5 0.037278000485481876
		4 1 0.73402247302656998 2 0.049520148643563237 4 0.18500023065267485 
		5 0.031457147677191967
		4 1 0.74734394156927686 2 0.046791387643487337 4 0.15309229749479603 
		5 0.052772373292439854
		4 1 0.752831239674015 2 0.046282330729784452 4 0.12779276724714625 
		5 0.073093662349054345
		4 1 0.7546086342368058 2 0.046180706125359149 4 0.10180261466933108 
		5 0.097408044968504068
		4 1 0.75086327300053135 2 0.047257233879481768 4 0.077858923623334506 
		5 0.12402056949665223
		4 1 0.74478491738443153 2 0.04824879222808167 4 0.057263980142342054 
		5 0.14970231024514483
		4 1 0.73571208456454706 2 0.050963026285778409 4 0.041807073195066817 
		5 0.17151781595460769
		4 1 0.72723401521691999 2 0.0537542728732157 4 0.030925934533467134 
		5 0.18808577737639731
		4 1 0.72028472651958775 2 0.056511892958146272 4 0.024592467208028618 
		5 0.19861091331423733
		4 1 0.71696194791282664 2 0.057528034788331087 4 0.021296486473021434 
		5 0.20421353082582092
		5 1 0.53539016651921212 2 0.41555629605643307 3 0.0012254091675150635 
		4 0.0070691545884519549 5 0.040758973668387974
		5 1 0.53592932449002728 2 0.41252450635771615 3 0.0013211432311700936 
		4 0.0058848563156394555 5 0.044340169605447032
		5 1 0.5318910482988517 2 0.42340799371441795 3 0.0014573778850247437 
		4 0.0104453983221148 5 0.032798181779590707
		5 1 0.52907336879071176 2 0.42952103461595742 3 0.0016118346539596407 
		4 0.015882494234403837 5 0.023911267704967466
		5 1 0.52831231149008429 2 0.431130031250815 3 0.0016053596585587754 
		4 0.022861331499607371 5 0.016090966100934682
		5 1 0.5301783339586621 2 0.42716289945638652 3 0.0014514947008682276 
		4 0.030541392669325644 5 0.01066587921475754
		5 1 0.53494159697103461 2 0.41787720986712762 3 0.0012070144062452251 
		4 0.037581852978106983 5 0.008392325777485608
		4 1 0.54401532889584592 2 0.40321163038518676 4 0.042709826126540291 
		5 0.010063214592427025
		4 1 0.55367025028339245 2 0.38686294412091443 4 0.045966411339104063 
		5 0.013500394256589002
		4 1 0.56090012217498364 2 0.37485409811116782 4 0.04768524422596853 
		5 0.016560535487880002
		4 1 0.56319435863734646 2 0.37074432935283452 4 0.048633026137659317 
		5 0.017428285872159773
		1 1 1
		1 1 1
		4 1 0.97894076346727299 2 0.0062913160578267121 4 0.0067670018067944992 
		5 0.0080009186681058702
		4 1 0.93570148421189958 2 0.017972908782018335 4 0.0060843994970231075 
		5 0.040241207509059101
		4 1 0.93865352623792764 2 0.020547631016605075 4 0.033639610629231133 
		5 0.0071592321162360986
		1 1 1
		4 1 0.93388867378234863 2 0.028861022587297624 4 0.0087547377950045659 
		5 0.028495565835349172
		4 1 0.8378010822298585 2 0.051687651416851631 4 0.014636190252958684 
		5 0.095875076100331205
		4 1 0.85239170115670848 2 0.054964773846947867 4 0.076736754925394363 
		5 0.015906770070949372
		4 1 0.9518047571182251 2 0.023207051548728222 4 0.018111711196788251 
		5 0.0068764801362584281
		4 1 0.90090394020080566 2 0.050354872810478041 4 0.012809329926927876 
		5 0.035931857061788419
		4 1 0.79314623436728571 2 0.075098305881777544 4 0.017432483845258771 
		5 0.114322975905678
		4 1 0.80798014107703398 2 0.079157849249541445 4 0.093990029215772014 
		5 0.018871980457652593
		4 1 0.9075692892074585 2 0.048369978519946913 4 0.031923625984329067 
		5 0.012137106288265535
		4 1 0.91731774806976318 2 0.044603684797108863 4 0.0089377474861948077 
		5 0.029140819646933137
		4 1 0.81662667121602572 2 0.076405593898895952 4 0.013595313649182848 
		5 0.093372421235895606
		4 1 0.8254458998944777 2 0.078396153491435777 4 0.081979819235329002 
		5 0.014178127378757645
		4 1 0.91963797807693481 2 0.043688302893542467 4 0.028062366996337566 
		5 0.00861135203318515
		4 1 0.97368477570561596 2 0.0078455877253696023 4 0.0084723293066917109 
		5 0.0099973072623227143
		4 1 0.88500695641854921 2 0.03116823423791918 4 0.010686913426750747 
		5 0.073137895916780826
		4 1 0.88802639140894646 2 0.036722659288353457 4 0.062330545553207405 
		5 0.012920403749492673
		4 1 0.73725171040504844 2 0.075059109981332278 4 0.021411924263560252 
		5 0.16627725535005908
		4 1 0.75284623937160955 2 0.085704426892206961 4 0.13613554832817926 
		5 0.025313785408004368
		4 1 0.68414603681280961 2 0.10088806112052615 4 0.022451863333563062 
		5 0.19251403873310124
		4 1 0.70671108314536735 2 0.11132792955052367 4 0.15585097584273544 
		5 0.026110011461373657
		4 1 0.71973390018864392 2 0.10865507640422009 4 0.018139810595789563 
		5 0.15347121281134646
		4 1 0.73355816052738831 2 0.11342099150212437 4 0.13350391007758272 
		5 0.019516937892904575
		4 1 0.80602766629753786 2 0.043463313091801389 4 0.13152966866306545 
		5 0.018979351947595213
		4 1 0.95806693537975152 2 0.0083933695722109153 4 0.016558439141708223 
		5 0.0169812559063293
		4 1 0.82497900051506401 2 0.032009435984005234 4 0.013465517250259355 
		5 0.12954604625067145
		4 1 0.77576971167906794 2 0.039861050750024489 4 0.019956961479960098 
		5 0.16441227609094741
		4 1 0.90176162582895369 2 0.018294846590112733 4 0.018906260315564576 
		5 0.061037267265368941
		4 1 0.89970443124312205 2 0.020424480498067672 4 0.058530285564620345 
		5 0.021340802694189875
		4 1 0.76375574746804731 2 0.048700958086531326 4 0.16580790045381588 
		5 0.021735393991605474
		4 1 0.95791168793930548 2 0.0079509040980766665 4 0.013173506118298177 
		5 0.020963901844319573
		4 1 0.95119013192243995 2 0.0094717261208565537 4 0.020581331686361642 
		5 0.01875681027034172
		4 1 0.95711166979747386 2 0.0083830828689749198 4 0.020241020622738082 
		5 0.014264226710813057
		4 1 0.82341654479643034 2 0.044559131471646231 4 0.1128916580695068 
		5 0.019132665662416615
		4 1 0.93377811855037596 2 0.01504711763865953 4 0.022295421428691863 
		5 0.028879342382272726
		4 1 0.82633818004506687 2 0.035988208263595854 4 0.01495792316649997 
		5 0.12271568852483726
		4 1 0.64324786191857664 2 0.076467222695026441 4 0.022385198217942825 
		5 0.25789971716845422
		2 1 0.64892446805122916 2 0.092371171592767032;
	setAttr ".wl[459:586].w"
		2 4 0.23104375306213376 5 0.02766060729386996
		4 1 0.58171638338605658 2 0.10178503913202733 4 0.019592759672442936 
		5 0.29690581780947312
		4 1 0.59893841555418992 2 0.11578397582086418 4 0.26075931378116007 
		5 0.024518294843785763
		4 1 0.5850322840744957 2 0.07831372718522335 4 0.024828838607553135 
		5 0.31182515013272777
		4 1 0.58399232895107089 2 0.096652517680195699 4 0.2892494480544916 
		5 0.030105705314241858
		4 1 0.5776422855739618 2 0.07479482064231692 4 0.025580311823148145 
		5 0.32198258196057306
		4 1 0.56995094994731865 2 0.090405852345720725 4 0.31121589375986325 
		5 0.028427303947097467
		4 1 0.516103081189906 2 0.1006660605720968 4 0.017016149825536862 
		5 0.36621470841246029
		4 1 0.53186891887230059 2 0.11607061086613674 4 0.3293102968907678 
		5 0.022750173370794994
		4 1 0.51451135922395697 2 0.096273991729047798 4 0.016367935445170147 
		5 0.37284671360182514
		4 1 0.51917031977564787 2 0.10844775215561471 4 0.35230584883069577 
		5 0.02007607923804177
		3 1 0.9957458891049038 2 0.0021951486168501097 5 0.0020589622782460869
		4 1 0.89222872776097173 2 0.031650738229688558 4 0.0096757729783006619 
		5 0.066444761031039093
		4 1 0.80266365180730093 2 0.054309395661075698 4 0.017181834038266841 
		5 0.12584511849335656
		4 1 0.72128785196846579 2 0.057524007463214753 4 0.019997485910782882 
		5 0.20119065465753661
		4 1 0.66274558814962004 2 0.059068605915579143 4 0.023719260716480364 
		5 0.25446654521832063
		1 1 1
		4 1 0.90005228767080503 2 0.034829159871534836 4 0.054189577795138853 
		5 0.010928974662521332
		4 1 0.81138350054455122 2 0.063165912406655006 4 0.10493519622304158 
		5 0.020515390825752215
		4 1 0.71997240274564889 2 0.07121929287436117 4 0.18393275377354615 
		5 0.024875550606443902
		4 1 0.65022556694579492 2 0.076573735922308997 4 0.24425338770797758 
		5 0.028947309423918658
		4 1 0.65607600398007482 2 0.056713586864373777 4 0.025490036179417211 
		5 0.26172037297613421
		4 1 0.63817232818552738 2 0.071230371079505486 4 0.26253794765114569 
		5 0.028059353083821431
		4 1 0.63662592486099623 2 0.11571895289260012 4 0.015169325414735299 
		5 0.23248579683166837
		4 1 0.64981021358882551 2 0.12205766903385734 4 0.21088478850929049 
		5 0.017247328868026761
		4 1 0.607746628469225 2 0.11742920816800866 4 0.012446616036862087 
		5 0.2623775473259044
		4 1 0.61923910826495099 2 0.12310702544325075 4 0.24320969049900068 
		5 0.014444175792797538
		4 1 0.80227399906728303 2 0.076781225152694144 4 0.015660656539189459 
		5 0.10528411924083345
		4 1 0.69860014245088797 2 0.10586574647499489 4 0.020409048087641497 
		5 0.17512506298647559
		4 1 0.6045469040939897 2 0.11033538642643433 4 0.017399922762576056 
		5 0.26771778671699997
		4 1 0.56201366149926046 2 0.11121089213819116 4 0.015079857500501137 
		5 0.31169558886204723
		4 1 0.81483570359963242 2 0.079715194175452725 4 0.088802130142625335 
		5 0.016646972082289414
		4 1 0.71781952409676719 2 0.1134557688260399 4 0.14585118942784558 
		5 0.02287351764934737
		4 1 0.62092868297622406 2 0.12039687408593491 4 0.23779182416310055 
		5 0.020882618774740541
		4 1 0.57632004449160779 2 0.12121870634404926 4 0.2837898632885274 
		5 0.018671385875815533
		4 1 0.88979917764663696 2 0.05284138911465272 4 0.015186304602088023 
		5 0.042173128636622287
		4 1 0.80231459761699464 2 0.068032014916800998 4 0.017751646605439344 
		5 0.11190174086076501
		4 1 0.6928776880828762 2 0.091472859515518479 4 0.023460750548386242 
		5 0.19218870185321915
		4 1 0.5879596816204955 2 0.091218264337248056 4 0.022297504416074858 
		5 0.29852454962618169
		4 1 0.50089261841321475 2 0.092153235278661177 4 0.023873374855607827 
		5 0.38308077145251629
		4 1 0.49469178244063061 2 0.088080208092962714 4 0.024604627753481705 
		5 0.39262338171292505
		4 1 0.90427619218826294 2 0.04913677990607792 4 0.032736936981044518 
		5 0.013850090924614615
		4 1 0.81867690054447051 2 0.07195543023765795 4 0.090161277837768145 
		5 0.019206391380103469
		4 1 0.71416608136413173 2 0.10326588655208038 4 0.15475993711384919 
		5 0.027808094969938704
		4 1 0.6003705357996143 2 0.10783377400635297 4 0.26393039394114465 
		5 0.027865296252888184
		4 1 0.50683214390793374 2 0.11244086513273978 4 0.35065763392053917 
		5 0.030069357038787426
		4 1 0.48913445268145123 2 0.104233987662047 4 0.37921519751846688 
		5 0.027416362138035017
		4 1 0.60957234246200032 2 0.11094845906329595 4 0.01015404826526653 
		5 0.26932515020943726
		4 1 0.56177400078364437 2 0.10595057349244004 4 0.013536378145053823 
		5 0.3187390475788619
		4 1 0.56876552489124232 2 0.11404520969375406 4 0.30120872473827365 
		5 0.015980540676730017
		4 1 0.61642261838036794 2 0.11604137413966234 4 0.25535268996157834 
		5 0.012183317518391365
		1 1 1
		4 1 0.96801282666810096 2 0.0089883818126155444 4 0.0046066978535553322 
		5 0.018392093665728207
		4 1 0.95667613969806653 2 0.01200055094397608 4 0.0059414851467494475 
		5 0.025381824211207937
		4 1 0.90487718369012904 2 0.020114280870508976 4 0.014014498287914377 
		5 0.060994037151447668
		4 1 0.91060227226954893 2 0.016678595191104973 4 0.011944883804433466 
		5 0.060774248734912592
		1 1 1
		4 1 0.96899589251679008 2 0.010060169876866589 4 0.015488384436398564 
		5 0.0054555531699447754
		4 1 0.95767676490783815 2 0.013657104222647412 4 0.021572814824074419 
		5 0.0070933160454400412
		4 1 0.91567906339691374 2 0.020939355596656214 4 0.046735600715142232 
		5 0.01664598029128779
		4 1 0.90712740230620825 2 0.019563348487973826 4 0.056705432459648861 
		5 0.016603816746169068
		4 1 0.88152722398685768 2 0.021867537269950332 4 0.017086380996688164 
		5 0.079518857746503774
		4 1 0.8787105167618986 2 0.025202044102557688 4 0.077185655546330043 
		5 0.0189017835892136
		4 1 0.93127539642380697 2 0.01280709246255601 4 0.018580700053504012 
		5 0.037336811060132841
		4 1 0.93347968693210537 2 0.012982800601863175 4 0.026270249071001832 
		5 0.027267263395029665
		4 1 0.93351095859807864 2 0.013088965382300749 4 0.033418061911749376 
		5 0.019982014107871218
		4 1 0.97151026918618011 2 0.0057021137465423522 4 0.011502423897625215 
		5 0.011285193169652314
		4 1 0.97163509913485413 2 0.0056052797130529269 4 0.0088330674919207576 
		5 0.013926553660172276
		4 1 0.97140617964027343 2 0.005780035078034703 4 0.012570559172494691 
		5 0.010243226109197128
		4 1 0.89890904548680073 2 0.030826793790560143 4 0.034215012619569322 
		5 0.036049148103069958
		4 1 0.91030603665201104 2 0.025942550891612997 4 0.026061696936659429 
		5 0.037689715519716414
		4 1 0.92245519617523208 2 0.022099708977241957 4 0.030547828774465803 
		5 0.024897266073060333
		4 1 0.81807619845329504 2 0.061908504239203771 4 0.059773227670969167 
		5 0.060242069636532003
		4 1 0.84712495807952259 2 0.046783176631025727 4 0.037640461655967107 
		5 0.068451403633484537
		4 1 0.83709761043406872 2 0.049320054263046476 4 0.073022459231420089 
		5 0.040559876071464648
		4 1 0.77448763371180274 2 0.061887424302052282 4 0.12588415597107261 
		5 0.037740786015072331
		4 1 0.76039364514947982 2 0.07176873939069775 4 0.12531282910136138 
		5 0.042524786358461103
		4 1 0.77216059188148467 2 0.068882038965174475 4 0.039451111791717286 
		5 0.11950625736162364
		4 1 0.80175307031144682 2 0.054102896185918056 4 0.031088706493273596 
		5 0.11305532700936145
		4 1 0.7601295828632928 2 0.078018365152689104 4 0.11595119107927913 
		5 0.045900860904738765
		4 1 0.7982885259727216 2 0.068818150176838733 4 0.066458744460735714 
		5 0.066434579389703943
		4 1 0.76579649791620863 2 0.076714392673685503 4 0.044412190495931932 
		5 0.1130769189141739
		4 1 0.6581553038377056 2 0.12263662117212346 4 0.20745114141946858 
		5 0.011756933570702347
		4 1 0.65725770821990781 2 0.1146873433764085 4 0.21852940385745279 
		5 0.0095255445462308578
		4 1 0.65371966596632936 2 0.11189760545999282 4 0.0084393629751629892 
		5 0.22594336559851502
		4 1 0.64932632354882536 2 0.11989386090372502 4 0.011223204559517927 
		5 0.21955661098793164
		4 1 0.67822209363780095 2 0.12108068076330289 4 0.18654802190140479 
		5 0.014149203697491342
		4 1 0.66873376948968488 2 0.11761317640414301 4 0.013210320122079311 
		5 0.20044273398409279
		4 1 0.70643417977284839 2 0.11029537510080049 4 0.17643909009608064 
		5 0.0068313550302705897
		4 1 0.7081272756107454 2 0.1009120069684927 4 0.18545624674694888 
		5 0.0055044706738129898
		4 1 0.70840215627467185 2 0.099489607057519441 4 0.0051362317744546868 
		5 0.18697200489335405
		4 1 0.7031424447721466 2 0.11071482014927089 4 0.0070957166209837637 
		5 0.17904701845759871
		4 1 0.72000040575527635 2 0.11128200343871378 4 0.15990430305417791 
		5 0.008813287751831959
		4 1 0.7164394455938361 2 0.11101809770220049 4 0.0088595393265000592 
		5 0.16368291737746335
		4 1 0.72778500679635416 2 0.090341156696076425 4 0.17782992945795667 
		5 0.0040439070496128098
		4 1 0.73039362836732358 2 0.079178855209522586 4 0.18685709414145191 
		5 0.0035704222817019163
		4 1 0.73116823403784159 2 0.077063345808138131 4 0.0033209565495936734 
		5 0.18844746360442671
		4 1 0.72695264969451379 2 0.091462202404717988 4 0.0042553763262747667 
		5 0.17732977157449342
		4 1 0.74280436204318423 2 0.095659506163817201 4 0.15587573042305791 
		5 0.0056604013699407167
		4 1 0.74173451127940293 2 0.096201306899271033 4 0.0058374157856926857 
		5 0.15622676603563343
		4 1 0.73830219601538494 2 0.072614978069529393 4 0.18391611638269104 
		5 0.0051667095323945254
		4 1 0.74016494625965867 2 0.06088551705074257 4 0.19372140274050537 
		5 0.0052281339490934404
		4 1 0.74121221963585671 2 0.057993845132822741 4 0.0049466220995681128 
		5 0.19584731313175247
		4 1 0.73762897203566935 2 0.073718071399831137 4 0.0054520891382786058 
		5 0.18320086742622094
		4 1 0.75293322447176936 2 0.081497919241844297 4 0.1587535529519237 
		5 0.0068153033344626269
		4 1 0.75238880532835406 2 0.082027731496909714 4 0.0070341484763891526 
		5 0.1585493146983471
		4 1 0.73180446957672141 2 0.066321348089882132 4 0.18737253984673313 
		5 0.01450164248666325
		4 1 0.73172310362144088 2 0.055630376607209209 4 0.19733368287309236 
		5 0.015312836898257657
		4 1 0.73300330868488428 2 0.052555870817984622 4 0.014923817320850144 
		5 0.19951700317628096
		4 1 0.7305601147862506 2 0.067276533062105209 4 0.015187610477529879 
		5 0.18697574167411432
		4 1 0.74669939073373182 2 0.076151284965047708 4 0.16138021818533302 
		5 0.015769106115887471
		4 1 0.74644696162360802 2 0.076484478868300232 4 0.016046429798844943 
		5 0.1610221297092469
		4 1 0.69296832954853083 2 0.075772140135989652 4 0.19051050019906723 
		5 0.040749030116412226
		4 1 0.69181417089100661 2 0.065887669792378784 4 0.19948583313050217 
		5 0.04281232618611238
		4 1 0.69237788230518615 2 0.063653181996330119 4 0.042499630850266749 
		5 0.20146930484821701
		4 1 0.70977638026219703 2 0.075494296578542786 4 0.036267591117472478 
		5 0.17846173204178775
		4 1 0.72916171395280172 2 0.080273881419241258 4 0.15650933253519356 
		5 0.034055072092763421
		4 1 0.73483912076085933 2 0.079991058448275448 4 0.032641395345426878 
		5 0.15252842544543832
		4 1 0.75155145644177412 2 0.11087542230598003 4 0.12149187931779783 
		5 0.016081241934448057
		4 1 0.74285872702780653 2 0.10850170937127518 4 0.015558776587290546 
		5 0.13308078701362777
		4 1 0.83926649489357319 2 0.074795150708011571 4 0.074443588525402823 
		5 0.011494765873012429
		4 1 0.83327408712503748 2 0.073909643605410386 4 0.011294977497318066 
		5 0.081521291772234106
		4 1 0.92695987224578857 2 0.039909789941852347 4 0.026370826584597516 
		5 0.0067595112277615624
		4 1 0.92427402734756492 2 0.040877134854345909 4 0.0070312410623339372 
		5 0.027817596735755477
		4 1 0.78245308841170469 2 0.10148904117968199 4 0.10622379722816515 
		5 0.0098340731804482402
		4 1 0.77995738321073038 2 0.10165149700937892 4 0.010014294235652961 
		5 0.1083768255442378
		4 1 0.86403954337746225 2 0.065409754577468004 4 0.06373695240715474 
		5 0.0068137496379150689
		4 1 0.8618727743260659 2 0.065626099159386025 4 0.0069438387253489458 
		5 0.065557287789199212;
	setAttr ".wl[587:724].w"
		4 1 0.94457292556762695 2 0.030786131674737406 4 0.021131509856575074 
		5 0.0035094329010605645
		4 1 0.94344556331634521 2 0.031283410613081833 4 0.0036623266785231236 
		5 0.021608699392049829
		4 1 0.6864329386673319 2 0.10985669853207462 4 0.19615768599635877 
		5 0.0075526768042348032
		4 1 0.68396311270463539 2 0.11877594089708919 4 0.18757075724006558 
		5 0.0096901891582098203
		4 1 0.70129836562874459 2 0.11743888887182412 4 0.16984569079041389 
		5 0.011417054709017391
		4 1 0.76715487507088787 2 0.1070956704710732 4 0.11290153730542397 
		5 0.012847917152615034
		4 1 0.85148269478521832 2 0.070659550212419417 4 0.068821380966631582 
		5 0.0090363740357306578
		4 1 0.68435729187276906 2 0.10823073911189562 4 0.007068580952104879 
		5 0.20034338806323049
		4 1 0.67919629491963751 2 0.11760244069118519 4 0.0095093717115031281 
		5 0.19369189267767414
		4 1 0.69537882016214536 2 0.11588715963081743 4 0.011098486626932798 
		5 0.17763553358010442
		4 1 0.7622364694050402 2 0.10631565102157496 4 0.012825327059946878 
		5 0.11862255251343798
		4 1 0.84768882306642179 2 0.070496885767944217 4 0.0090655669891167526 
		5 0.072748724176517315
		4 1 0.91105341911315918 2 0.04682306381598509 4 0.031697523015403364 
		5 0.010425994055452362
		4 1 0.90392225980758667 2 0.048881604697921376 4 0.011020483676227414 
		5 0.03617565181826455
		4 1 0.80347666895516545 2 0.089384774181559379 4 0.10154753964720981 
		5 0.0055910172160653828
		4 1 0.80265523808044081 2 0.089808102890612931 4 0.0057883336279435692 
		5 0.10174832540100273
		4 1 0.88359755899881554 2 0.054560963961041348 4 0.058110406079768917 
		5 0.0037310709603742762
		4 1 0.88276591842574859 2 0.054909836135582743 4 0.0038666144384866385 
		5 0.058457631000182093
		4 1 0.96244668960571289 2 0.020677351101542927 4 0.015523750135644438 
		5 0.0013522091570997445
		4 1 0.96180987358093262 2 0.020988933852040398 4 0.0014342979797077546 
		5 0.015766894587319231
		4 1 0.81514611634186462 2 0.078114352293115016 4 0.10165042341919651 
		5 0.00508910794582388
		4 1 0.81470064580808754 2 0.078399077728340039 4 0.0052269069267537006 
		5 0.10167336953681881
		4 1 0.89575695171538861 2 0.045412577703545426 4 0.055619746343081131 
		5 0.0032107242379848695
		4 1 0.89526416804623943 2 0.045672453436000848 4 0.0033023720569087481 
		5 0.05576100646085097
		3 1 0.97816998046197368 2 0.011871252340816447 4 0.0099587671972099449
		3 1 0.97769560060066563 2 0.012117511380557631 5 0.010186888018776794
		4 1 0.8099154110003175 2 0.074532663858390524 4 0.10470793301874264 
		5 0.010843992122549478
		4 1 0.80958383262207634 2 0.074624703811296308 4 0.011000270349994571 
		5 0.10479119321663266
		4 1 0.89164137244228336 2 0.044091676190579097 4 0.0577063587809062 
		5 0.006560592586231366
		4 1 0.89131500352184834 2 0.044204303217426612 4 0.0066501066629228948 
		5 0.057830586597802221
		3 1 0.97821991543303988 2 0.01139792197530402 4 0.010382162591656108
		3 1 0.97786815941079197 2 0.01156435539899462 5 0.010567485190213438
		4 1 0.7828796235856651 2 0.082394560303433007 4 0.10891024983728138 
		5 0.025815566273620607
		4 1 0.78276613405998019 2 0.082219066004354122 4 0.026000201585330243 
		5 0.10901459835033547
		4 1 0.86640821560730352 2 0.053649516385047627 4 0.064250210065640856 
		5 0.015692057942008085
		4 1 0.86645523502382471 2 0.053498841628208803 4 0.015776145857516577 
		5 0.064269777490449972
		4 1 0.94689470529556274 2 0.025756350789021221 4 0.022710668950498617 
		5 0.004638274964917412
		4 1 0.94711542129516602 2 0.025596404460139825 4 0.0046394002720867092 
		5 0.022648773972607446
		4 1 0.77837052942808649 2 0.085268482422422062 4 0.093769138204624569 
		5 0.042591849944866825
		4 1 0.77900963442117899 2 0.084921607885675779 4 0.042538705418026124 
		5 0.093530052275119097
		4 1 0.85440135940844719 2 0.05893615163134247 4 0.059079425187982204 
		5 0.027583063772228179
		4 1 0.85482045139762475 2 0.058671031138977883 4 0.027582409498313764 
		5 0.058926107965083657
		4 1 0.92629974983501895 2 0.03419506735417218 4 0.027393211041253217 
		5 0.012111971769555578
		4 1 0.92676442861557007 2 0.03390943026509248 4 0.012108831123358386 
		5 0.027217309995979062
		4 1 0.79074470529473184 2 0.081823968724999072 4 0.063751084415182888 
		5 0.063680241565086032
		4 1 0.85940815795727665 2 0.057159756139128944 4 0.041746335402536798 
		5 0.041685750501057613
		4 1 0.92938947677572681 2 0.03212993083775182 4 0.0192560218255271 
		5 0.01922457056099422
		4 1 0.9354698657989502 2 0.035337625093124908 4 0.024203445628544804 
		5 0.0049890634793801
		4 1 0.93337196111679077 2 0.036136149305625496 4 0.0051981247053838071 
		5 0.02529376487219993
		4 1 0.85298158047669803 2 0.04281518622630115 4 0.088198628352085168 
		5 0.016004604944915686
		4 1 0.75732304968714825 2 0.071373128537613184 4 0.14754220292416134 
		5 0.023761618851077276
		4 1 0.69146471276245558 2 0.093768787143885993 4 0.18694682690221875 
		5 0.027819673191439732
		4 1 0.64678711978515724 2 0.11073908301534943 4 0.21326087144666137 
		5 0.029212925752831999
		4 1 0.64276370991658172 2 0.11879095472292478 4 0.21187629793172488 
		5 0.026569037428768559
		4 1 0.65864605827027289 2 0.12252714514496893 4 0.19573333107342422 
		5 0.023093465511334097
		4 1 0.68093875432490103 2 0.12359732520234895 4 0.17595570051294973 
		5 0.019508219959800246
		4 1 0.70361946584847934 2 0.12217938522259186 4 0.15802427920920434 
		5 0.016176869719724582
		4 1 0.72300785041726567 2 0.1186169303881906 4 0.14535968096600732 
		5 0.013015538228536443
		4 1 0.73945125077693163 2 0.11320672664411822 4 0.1372836646116567 
		5 0.010058357967293477
		4 1 0.76142759383425951 2 0.099626307643966419 4 0.13290221393915605 
		5 0.0060438845826181068
		4 1 0.77238221054222478 2 0.086808232736298507 4 0.13452251106909072 
		5 0.0062870456523859324
		4 1 0.76674178612852528 2 0.081876486412291435 4 0.13747233042942428 
		5 0.013909397029759036
		4 1 0.74444775567982335 2 0.087189601699732042 4 0.13704168488877741 
		5 0.031320957731667189
		4 1 0.74435982033030701 2 0.087022804683979521 4 0.031560423369669632 
		5 0.13705695161604381
		4 1 0.7662979080345983 2 0.082004566361386921 4 0.014171203930340149 
		5 0.13752632167367462
		4 1 0.77191685599982252 2 0.087132517642670285 4 0.0064632502649559298 
		5 0.13448737609255124
		4 1 0.76050050139788317 2 0.10005437918702649 4 0.0062329419213357608 
		5 0.13321217749375469
		4 1 0.7363103390680239 2 0.11308173815546708 4 0.010161292297705515 
		5 0.14044663047880346
		4 1 0.71714575068354081 2 0.11731492904047019 4 0.01281471781414399 
		5 0.15272460246184505
		4 1 0.69359652257307436 2 0.11894144094368786 4 0.015351068087108836 
		5 0.17211096839612897
		4 1 0.66556525189622462 2 0.11745067502069272 4 0.017614283100498722 
		5 0.19936978998258406
		4 1 0.6378316490117184 2 0.11262666383301284 4 0.019757747704620309 
		5 0.22978393945064846
		4 1 0.61844821543206596 2 0.10488631875227529 4 0.021651081902754315 
		5 0.25501438391290449
		4 1 0.6259817621881254 2 0.094467577286082516 4 0.023338685151524746 
		5 0.25621197537426738
		4 1 0.67884117813929656 2 0.078812573511524875 4 0.022440581346068453 
		5 0.21990566700311015
		4 1 0.75281975617041863 2 0.058571970681905672 4 0.018927561137300881 
		5 0.16968071201037488
		4 1 0.85434299979698236 2 0.034637540912941508 4 0.012442798472581347 
		5 0.098576660817494846
		4 1 0.94401626250798854 2 0.014083555872565504 4 0.0075452217679657521 
		5 0.034354959851480231
		4 1 0.96478480782871157 2 0.0097706581859506297 4 0.011920911252965566 
		5 0.013523622732372341
		4 1 0.9413953613814674 2 0.017170567590947733 4 0.031674145591465419 
		5 0.0097599254361194297
		4 1 0.75566794576716023 2 0.0872553563799561 4 0.10973601829194228 
		5 0.047340679560941436
		4 1 0.75754693172802712 2 0.086674618726097039 4 0.046915659603237056 
		5 0.10886278994263884
		4 1 0.77428647560460595 2 0.082950911781352707 4 0.071423569925486 
		5 0.071339042688555357
		1 1 1
		1 1 1
		1 1 1
		4 1 0.8545702931665905 2 0.053266299238397957 4 0.018373114439354656 
		5 0.073790293155656952
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		4 1 0.65860774791210852 2 0.12986938663131409 4 0.0406518529517556 
		5 0.1708710125048219
		4 1 0.9299091696739199 2 0.030010853656770968 4 0.0092279843164857905 
		5 0.030851992352823581
		4 1 0.99165832996368408 2 0.0035921649048937447 4 0.0011930724062541251 
		5 0.003556432725168048
		4 1 0.72266756679159738 2 0.10493233721700439 4 0.035884405411941822 
		5 0.13651569057945645
		1 1 1
		4 1 0.75065803426128663 2 0.10875576353699212 4 0.10597803771471651 
		5 0.034608164487004586
		4 1 0.87319028537360677 2 0.053640108589025265 4 0.055933871572400838 
		5 0.017235734464967116
		1 1 1
		4 1 0.62042350701867943 2 0.16659433248061722 4 0.042332374309968182 
		5 0.17064978619073518
		4 1 0.89353018999099731 2 0.052003635400799317 4 0.013321889070791843 
		5 0.041144285537411528
		4 1 0.88328200578689575 2 0.054087117919755484 4 0.015711369935845324 
		5 0.046919506357503436
		4 1 0.60404747368945455 2 0.15975295356504507 4 0.046699751751193889 
		5 0.18949982099430637
		4 1 0.90416252613067627 2 0.049192138790187356 4 0.032810528696169856 
		5 0.013834806382966507
		4 1 0.63720286813978622 2 0.17243857762478662 4 0.14231926446651724 
		5 0.048039289768909817
		4 1 0.68784373253820097 2 0.13829190097774319 4 0.13310282301828033 
		5 0.040761543465775506
		4 1 0.95211601257324219 2 0.022944245437283999 4 0.01816747769028064 
		5 0.006772264299193172
		1 1 1
		4 1 0.84252325798534899 2 0.047915167266254513 4 0.017547426784981009 
		5 0.092014147963415477
		1 1 1
		1 1 1
		4 1 0.69672639529880021 2 0.093266180120251091 4 0.033718258567180991 
		5 0.17628916601376773
		4 1 0.63007558820873544 2 0.1168019621369753 4 0.037588908509794385 
		5 0.21553354114449486
		4 1 0.72913314743920254 2 0.10069020018304825 4 0.13725435262894722 
		5 0.032922299748802002
		4 1 0.86312644783934112 2 0.049835627477262584 4 0.070462266102442439 
		5 0.016575658580953875
		4 1 0.56234232197676515 2 0.14155594706052835 4 0.041697874170650191 
		5 0.25440385679205635
		4 1 0.58046414930597057 2 0.14784224666932355 4 0.036556586796347629 
		5 0.23513701722835834
		4 1 0.60491815264109428 2 0.15850303489184972 4 0.19301169708739188 
		5 0.043567115379663977
		4 1 0.66362454128878934 2 0.12819737002160714 4 0.17021605718768915 
		5 0.037962031501914344
		4 1 0.63390548477497188 2 0.1698539665333752 4 0.038096906248119039 
		5 0.1581436424435339
		4 1 0.64999873593213042 2 0.17247373699813895 4 0.03409592176562181 
		5 0.14343160530410884
		4 1 0.60650419048878168 2 0.15431566045561715 4 0.032858652047727456 
		5 0.20632149700787372
		4 1 0.63324040855607155 2 0.15937742306365704 4 0.029602648752864683 
		5 0.17777951962740682
		4 1 0.65039750957969933 2 0.17661058034918928 4 0.13402173273299781 
		5 0.038970177338113657
		4 1 0.64027452011676655 2 0.17344293340768707 4 0.14340050514522701 
		5 0.04288204133031942
		4 1 0.63076409473227191 2 0.16426596075952038 4 0.17048729874360233 
		5 0.034482645764605441
		4 1 0.61381802323399459 2 0.16024182399053721 4 0.18761294781047022 
		5 0.038327204964997967
		1 1 1
		1 1 1
		4 1 0.97436818506318057 2 0.0058645242041498406 4 0.013653593897528706 
		5 0.0061136968351410415
		4 1 0.98932654179770019 2 0.0024250917566892619 4 0.0042953923124793292 
		5 0.0039529741331312219
		4 1 0.8297359796552769 2 0.042465965640132226 4 0.017090894066047496 
		5 0.11070716063854336
		1 1 1
		4 1 0.98077201688063465 2 0.0042062047999545044 4 0.0052661782706903545 
		5 0.009755600048720477
		4 1 0.81859288009649234 2 0.038315988686888638 4 0.017923826580860287 
		5 0.12516730463575867
		4 1 0.96250653384362073 2 0.0075501958307434263 4 0.01481804542501461 
		5 0.015125224900621185
		4 1 0.94487836327774932 2 0.010342242860421324 4 0.01658206198214766 
		5 0.028197331879681594
		1 1 0.9512066972122023;
	setAttr ".wl[724:849].w"
		3 2 0.0095453929994524372 4 0.01083471561214739 5 0.02841319417619783
		4 1 0.99023636011565941 2 0.0022183740414546205 4 0.0039292479580343379 
		5 0.0036160178848516334
		4 1 0.94384653465549229 2 0.01099087028880729 4 0.027060289246857092 
		5 0.018102305808843283
		4 1 0.95742406627353849 2 0.0091779164569691547 4 0.023531723312331713 
		5 0.0098662939571606944
		4 1 0.90840856219597765 2 0.019404769387514446 4 0.056153373640582836 
		5 0.016033294775925064
		4 1 0.96029810801344073 2 0.0079696226516914326 4 0.015683783727680707 
		5 0.01604848560718708
		4 1 0.81412502514764329 2 0.0351841889144957 4 0.017914998862995919 
		5 0.13277578707486506
		4 1 0.91849134642348673 2 0.015451995641259883 4 0.014245473142203058 
		5 0.051811184793050323
		4 1 0.60270462719133233 2 0.10255927505903993 4 0.034289885939178713 
		5 0.26044621181044908
		4 1 0.67292991843646233 2 0.080962475245312457 4 0.031662299768538529 
		5 0.21444530654968672
		4 1 0.65757332078614816 2 0.070662120223002597 4 0.030612857599107032 
		5 0.24115170139174222
		4 1 0.58347573519101381 2 0.09016823123703592 4 0.031542271228247744 
		5 0.29481376234370249
		4 1 0.8492404041194721 2 0.045519568424490911 4 0.088952863596886714 
		5 0.016287163859150213
		4 1 0.70289271810041642 2 0.09047986719430319 4 0.17553346866478098 
		5 0.031093946040499337
		4 1 0.67533148882196714 2 0.080837458814335628 4 0.21411056241211321 
		5 0.029720489951583971
		4 1 0.82726230376816945 2 0.043286377185406733 4 0.11157931943794099 
		5 0.017871999608482996
		4 1 0.54463668026020251 2 0.12887293713080622 4 0.029955656221467855 
		5 0.29653472638752343
		4 1 0.52438745730351111 2 0.12234057814044103 4 0.036368157747621283 
		5 0.31690380680842656
		4 1 0.49854337941181409 2 0.10628354238989576 4 0.031952330664517664 
		5 0.36322074753377259
		4 1 0.52788047107954972 2 0.11439265094478968 4 0.024997799557825467 
		5 0.33272907841783522
		4 1 0.63273252921134215 2 0.11535852222005358 4 0.21729762364616997 
		5 0.034611324922434385
		4 1 0.56243122509106724 2 0.13990671336449384 4 0.25962469200939203 
		5 0.038037369535046855
		4 1 0.52133904095261141 2 0.12171133282938142 4 0.324891880481887 
		5 0.032057745736120337
		4 1 0.60209096193871181 2 0.10289614415891311 4 0.2636492606336438 
		5 0.031363633268731296
		4 1 0.65178292531651216 2 0.063183786124754629 4 0.029570219293590196 
		5 0.25546306926514289
		4 1 0.57510854169606374 2 0.081190233085134594 4 0.029315659525927466 
		5 0.31438556569287412
		4 1 0.65227929501290671 2 0.074102038958338917 4 0.24473882172575465 
		5 0.028879844302999814
		4 1 0.80927797628737497 2 0.041956591553547432 4 0.12956964745842445 
		5 0.019195784700653161
		4 1 0.49038743222207082 2 0.095367547583968357 4 0.028755358109284649 
		5 0.38548966208467633
		4 1 0.52177259297585887 2 0.10411071182033714 4 0.021195214970216394 
		5 0.3529214802335876
		4 1 0.493265503252588 2 0.1083445878867491 4 0.37047083867934361 
		5 0.02791907018131936
		4 1 0.57902659713406401 2 0.093705131908132067 4 0.2981963243312355 
		5 0.02907194662656858
		4 1 0.49265038030399089 2 0.0895269017777338 4 0.026557431197311476 
		5 0.39126528672096389
		4 1 0.52248324450375527 2 0.098820139001897747 4 0.019166060632666366 
		5 0.35953055586168081
		4 1 0.48532070893995249 2 0.10304470658699272 4 0.38495046489428175 
		5 0.026684119578773136
		4 1 0.56853705687603873 2 0.089520625510439503 4 0.31381106518075919 
		5 0.028131252432762679
		4 1 0.6534125132969687 2 0.058937155631743232 4 0.028156422426324476 
		5 0.25949390864496363
		4 1 0.57478201812474838 2 0.076083218345909753 4 0.027398813460015933 
		5 0.32173595006932582
		4 1 0.63973755125953002 2 0.071033568773940708 4 0.26088151302059032 
		5 0.028347366945938965
		4 1 0.79429008483859032 2 0.036996467738171758 4 0.018761154114313946 
		5 0.14995229330892396
		4 1 0.78295696149594196 2 0.045237081696171119 4 0.15113996643103 
		5 0.020665990376856843
		4 1 0.61920785227522868 2 0.14391186027540331 4 0.023851279807648396 
		5 0.21302900764171956
		4 1 0.58327474003436153 2 0.13711277499484956 4 0.026533910889960759 
		5 0.25307857408082829
		4 1 0.57140059702099821 2 0.12283015379335167 4 0.020893566544176592 
		5 0.28487568264147356
		4 1 0.61468206666168035 2 0.12912842072587088 4 0.018287641241114452 
		5 0.23790187137133423
		4 1 0.58140178735538406 2 0.14378714963326422 4 0.24219151098514188 
		5 0.032619552026209787
		4 1 0.60711861608192441 2 0.14770929102769004 4 0.21673020380107694 
		5 0.028441889089308628
		4 1 0.58502802020133438 2 0.13137418734333067 4 0.26150228023555933 
		5 0.022095512219775713
		4 1 0.55179443443714615 2 0.12726992654176397 4 0.29405106389425267 
		5 0.026884575126836997
		4 1 0.56729471225746608 2 0.11229150415227837 4 0.0166933385335294 
		5 0.30372044505672607
		4 1 0.6134859697194337 2 0.11753569924548586 4 0.013827230894290332 
		5 0.25515110014079007
		4 1 0.57126910220420868 2 0.11902753024313678 4 0.29207223641136826 
		5 0.017631131141286293
		4 1 0.5318253010692775 2 0.11517300929523928 4 0.33020446242565465 
		5 0.022797227209828554
		4 1 0.66002679636497186 2 0.17667643551135542 4 0.12873424146617807 
		5 0.034562526657494659
		4 1 0.64816210278665398 2 0.16511576981324116 4 0.156223068436769 
		5 0.0304990589633359
		4 1 0.62461232691206359 2 0.13492997359178513 4 0.22112420715547496 
		5 0.019333492340676304
		4 1 0.63524150188542394 2 0.15022187891007679 4 0.18927559064359356 
		5 0.025261028560905507
		4 1 0.61757896285288982 2 0.12193367618748827 4 0.24586765061927862 
		5 0.014619710340343258
		4 1 0.90418368577957153 2 0.04916891967056438 4 0.034312094736904913 
		5 0.012335299812959178
		4 1 0.52474397668314587 2 0.10965856815396091 4 0.34452143890671982 
		5 0.021076016256173353
		4 1 0.56660046909935891 2 0.10691660270762521 4 0.014761163475945539 
		5 0.3117217647170703
		4 1 0.61255446318125673 2 0.11144805582181687 4 0.01153954875807324 
		5 0.26445793223885322
		4 1 0.6145210434852777 2 0.1155523823029244 4 0.25754306022743334 
		5 0.012383513984364526
		4 1 0.56982491189670847 2 0.11457092259042745 4 0.29883636504178501 
		5 0.01676780047107913
		4 1 0.89108877355909044 2 0.020205015763713943 4 0.017068863191699073 
		5 0.071637347485496453
		4 1 0.86984023552231671 2 0.027425606562618856 4 0.083823084200866843 
		5 0.018911073714197556
		4 1 0.90318357886497547 2 0.018113596047594323 4 0.019054457065413137 
		5 0.059648368022017076
		4 1 0.89848337276858015 2 0.020729943093568196 4 0.059742564867068304 
		5 0.021044119270783312
		4 1 0.96654514617516829 2 0.0063872575253029092 4 0.010695470150264697 
		5 0.016372126149264074
		4 1 0.96128633026385479 2 0.0073630282711103483 4 0.012937018157810801 
		5 0.018413623307223966
		4 1 0.96592423324678423 2 0.0066842183726568676 4 0.015749420113628863 
		5 0.011642128266930018
		4 1 0.80376542250079286 2 0.066253327665816569 4 0.052225057636299692 
		5 0.077756192197090984
		4 1 0.7980077464089057 2 0.070639064196942158 4 0.065530841192256398 
		5 0.065822348201895683
		4 1 0.79776234564488024 2 0.067562520333592557 4 0.081162824894006835 
		5 0.053512309127520433
		4 1 0.84345381960674159 2 0.048138086852032635 4 0.038315303801201198 
		5 0.070092789740024572
		4 1 0.81604751248744578 2 0.062791061818686905 4 0.060355255109935751 
		5 0.060806170583931576
		4 1 0.83222206459334636 2 0.051068803811300828 4 0.075299864403268149 
		5 0.04140926719208482
		4 1 0.77258632545080175 2 0.063077030586476276 4 0.12628173263643686 
		5 0.038054911326285128
		4 1 0.75929020140009729 2 0.07369896662598395 4 0.12477770711885723 
		5 0.042233124855061602
		4 1 0.77042217974123839 2 0.073085738759513588 4 0.038567971769660106 
		5 0.11792410972958792
		4 1 0.78749849179333742 2 0.061362098871268131 4 0.033731627287007349 
		5 0.11740778204838714
		4 1 0.73448765687614592 2 0.091055348362105729 4 0.12622623635974894 
		5 0.048230758401999314
		4 1 0.77330604372852729 2 0.081605219952449043 4 0.072501465555516939 
		5 0.072587270763506614
		4 1 0.74114909714778698 2 0.09096895159216925 4 0.045962277729776152 
		5 0.12191967353026771
		4 1 0.65580697836804736 2 0.1141112904752395 4 0.22024378624546359 
		5 0.009837944911249525
		4 1 0.65520468295075407 2 0.12156237683839355 4 0.21064682578823543 
		5 0.012586114422616951
		4 1 0.65366189738511904 2 0.11154017639366269 4 0.0091500456326099634 
		5 0.22564788058860832
		4 1 0.65164151668585912 2 0.11896107686418907 4 0.012072695432893844 
		5 0.217324711017058
		4 1 0.656041916680005 2 0.13524259803427055 4 0.19153195839259851 
		5 0.017183526893125921
		4 1 0.64975901485038512 2 0.13221069543322334 4 0.01668735969338608 
		5 0.20134293002300541
		4 1 0.68513695655083195 2 0.10890684278377356 4 0.19803565416950925 
		5 0.0079205464958851581
		4 1 0.68283892856625916 2 0.11671301024595412 4 0.19005999184656763 
		5 0.010388069341219022
		4 1 0.70307869219326391 2 0.10815768642945084 4 0.18073351005742172 
		5 0.0080301113198635587
		4 1 0.70483002920712101 2 0.10097624217425109 4 0.1878392069841692 
		5 0.0063545216344588285
		4 1 0.68389468356589234 2 0.10722311145524906 4 0.0074791446066448091 
		5 0.20140306037221378
		4 1 0.68023774941460635 2 0.11561968532216731 4 0.010217531357835255 
		5 0.19392503390539109
		4 1 0.6798551349955031 2 0.13123269818261571 4 0.17452860732570391 
		5 0.014383559496177289
		4 1 0.69792156166906683 2 0.12352947587519512 4 0.16725513464220282 
		5 0.011293827813535291
		4 1 0.67610377380240139 2 0.13002649466903424 4 0.014286347087841062 
		5 0.17958338444072339
		4 1 0.7280241746581656 2 0.085729343669531541 4 0.18168497353075397 
		5 0.0045615081415489788
		4 1 0.73004881409369293 2 0.078326152170472257 4 0.18778287968112475 
		5 0.0038421540547100719
		4 1 0.70529637383736599 2 0.099290414668014915 4 0.0059201812330985908 
		5 0.18949303026152053
		4 1 0.70048485422654605 2 0.10863023206623294 4 0.0082709923524190553 
		5 0.18261392135480201
		4 1 0.73095684655504245 2 0.076113971969075184 4 0.003546075411370659 
		5 0.1893831060645117
		4 1 0.72702558821209673 2 0.087454970912032484 4 0.0048239836010902691 
		5 0.18069545727478054
		4 1 0.7229168881405037 2 0.10382498500806053 4 0.16701943404694014 
		5 0.0062386928044955393
		4 1 0.69550684992413181 2 0.12351219887720248 4 0.011451036573677553 
		5 0.16952991462498826
		4 1 0.72212066811456777 2 0.10483737936139943 4 0.0064543823479866697 
		5 0.16658757017604603
		4 1 0.73979936517547706 2 0.0670983762954558 4 0.18798488195711549 
		5 0.0051173765719516786
		4 1 0.74029989132171681 2 0.059891245174616893 4 0.19447994715375094 
		5 0.0053289163499153861
		4 1 0.74152374024519707 2 0.056928002767228002 4 0.0049647613987158874 
		5 0.19658349558885901
		4 1 0.73897354888667144 2 0.069125854410438461 4 0.0054043395960477313 
		5 0.18649625710684237
		4 1 0.73638881508361043 2 0.086284396995253268 4 0.17183370880522728 
		5 0.0054930791159090112
		4 1 0.73592668331119859 2 0.087431943678229707 4 0.0056543535716473128 
		5 0.17098701943892441
		4 1 0.733091448161999 2 0.061725285824762645 4 0.19113382479730215 
		5 0.014049441215936298
		4 1 0.73158308373242076 2 0.054985849835974633 4 0.19802740171279321 
		5 0.015403664718811286
		4 1 0.73325407110113439 2 0.051769497713732501 4 0.014836880402720349 
		5 0.2001395507824128
		4 1 0.73197273648050931 2 0.063576100962134049 4 0.014566485710953632 
		5 0.18988467684640306
		4 1 0.73171561715893074 2 0.080254777856087964 4 0.17489108938075609 
		5 0.013138515604225274
		4 1 0.73128624529732711 2 0.081187996699921661 4 0.01333043251072619 
		5 0.17419532549202502
		4 1 0.6938677859499901 2 0.074191463282985454 4 0.19240782917731616 
		5 0.039532921589708392
		4 1 0.69190470379233493 2 0.06628698622344821 4 0.1991028556489573 
		5 0.042705454335259518
		4 1 0.72148751245956089 2 0.066011249587979173 4 0.03327956126360581 
		5 0.17922167668885416
		4 1 0.7250313911038625 2 0.07595028050161981 4 0.031066333535181383 
		5 0.16795199485933643
		4 1 0.69473124018172083 2 0.092758957823295629 4 0.17677016607831986 
		5 0.035739635916663695
		1 1 0.71494322671530353;
	setAttr ".wl[849:975].w"
		3 2 0.092308501702708615 4 0.031247775013751446 5 0.16150049656823645
		4 1 0.65920244919663018 2 0.15068461582357434 4 0.16790147891038709 
		5 0.022211456069408386
		4 1 0.65080292809398899 2 0.14762080768612856 4 0.021771136923322415 
		5 0.17980512729656012
		4 1 0.67020716768274702 2 0.17477995980597508 4 0.12539939225757321 
		5 0.029613480253704728
		4 1 0.66422314584524256 2 0.16383663762978312 4 0.14564776274509358 
		5 0.026292453779880813
		4 1 0.65652256984007828 2 0.16155084207255774 4 0.026246875144676295 
		5 0.15567971294268768
		4 1 0.66404288469674499 2 0.17151487937759508 4 0.029281692227714762 
		5 0.13516054369794514
		4 1 0.91778326034545898 2 0.044243411206671662 4 0.029226085590401761 
		5 0.0087472428574675958
		4 1 0.92546099424362205 2 0.040426112146235545 4 0.02722377373612488 
		5 0.0068891198740177679
		4 1 0.91235971450805664 2 0.045886157129960067 4 0.0091991782284278536 
		5 0.032554950133555444
		4 1 0.92139160633087158 2 0.041694600083326032 4 0.007199890253375924 
		5 0.029713903332426461
		4 1 0.67833391172034974 2 0.14733416045884254 4 0.15578018339284144 
		5 0.01855174442796638
		4 1 0.69397406871368572 2 0.14041203892305007 4 0.15104650937882316 
		5 0.014567382984441078
		4 1 0.67382614503390981 2 0.1460386623087408 4 0.018534734567572979 
		5 0.16160045808977647
		4 1 0.67871331138115898 2 0.16107997050408834 4 0.13825543954851502 
		5 0.021951278566237645
		4 1 0.68041378038694889 2 0.17081739760698564 4 0.12453161481610574 
		5 0.024237207189959736
		4 1 0.69087264733475118 2 0.1668311710441481 4 0.12306738660260627 
		5 0.019228795018494449
		4 1 0.69170560452217289 2 0.15473617559639394 4 0.13635381822010689 
		5 0.017204401661326234
		4 1 0.67444730928990981 2 0.15984649068671195 4 0.022070842520625723 
		5 0.14363535750275247
		4 1 0.67696164469162878 2 0.16895255555876409 4 0.024302625200949602 
		5 0.12978317454865759
		4 1 0.69140117180192606 2 0.14030411747248323 4 0.014789559478520583 
		5 0.15350515124707015
		4 1 0.68920225143751868 2 0.1550166131533946 4 0.017589163191212724 
		5 0.13819197221787408
		4 1 0.68893757325084293 2 0.16503992159065292 4 0.019419687257188442 
		5 0.12660281790131572
		4 1 0.90890449285507202 2 0.04741537547963745 4 0.033109621736140529 
		5 0.010570509929149997
		4 1 0.89897942543029785 2 0.050061632639371904 4 0.011339496100777948 
		5 0.039619445829552305
		4 1 0.71766962974444881 2 0.1240703314804557 4 0.1502368994095287 
		5 0.0080231393655668289
		4 1 0.71685690379237843 2 0.12489173513363744 4 0.0082614004694209972 
		5 0.14998996060456324
		4 1 0.71038085347063307 2 0.15591938137959468 4 0.12324806278089181 
		5 0.010451702368880423
		4 1 0.71343531168193564 2 0.14153690258352195 4 0.13544963493053835 
		5 0.0095781508040041971
		4 1 0.71251927665246362 2 0.14261813826248174 4 0.0098460479209391723 
		5 0.13501653716411549
		4 1 0.709916267866885 2 0.15445185405313255 4 0.010912482265591557 
		5 0.12471939581439084
		4 1 0.96189576387405396 2 0.020985319799624175 4 0.015690314073441677 
		5 0.00142860225288019
		4 1 0.94362610578536987 2 0.031174424415573825 4 0.021577125521251756 
		5 0.0036223442778045446
		4 1 0.96133500337600708 2 0.02116621530808559 4 0.0015077457787981544 
		5 0.015991035537109174
		4 1 0.94218790531158447 2 0.031660582671745478 4 0.0037666900901485749 
		5 0.02238482192652148
		4 1 0.73260492735863703 2 0.10785812292267463 4 0.15365712681959393 
		5 0.0058798228990944775
		4 1 0.73228152233430066 2 0.1086948869961408 4 0.0059736434823647998 
		5 0.15304994718719386
		4 1 0.7270167752114135 2 0.14156426527742386 4 0.12523417784297006 
		5 0.0061847816681926881
		4 1 0.72895878761257238 2 0.12674440412510854 4 0.13792105967468002 
		5 0.0063757485876390855
		4 1 0.72881305620603187 2 0.12765345834164871 4 0.0063547769539305122 
		5 0.13717870849838881
		4 1 0.72613748512752541 2 0.14043594927441061 4 0.0067490227939957714 
		5 0.12667754280406823
		3 1 0.97792292560653582 2 0.012050354959934654 4 0.010026719433529575
		3 1 0.97732259593365978 2 0.012320343225316416 5 0.010357060841023846
		4 1 0.73002926078290509 2 0.10124189499869979 4 0.15667460633937169 
		5 0.012054237879023537
		4 1 0.73008204233195872 2 0.10175966886610642 4 0.012039153511945554 
		5 0.15611913528998933
		4 1 0.72807362603093395 2 0.13349415201581419 4 0.12830423409156555 
		5 0.010127987861686361
		4 1 0.72762117309212959 2 0.11992079396012179 4 0.14103837473760603 
		5 0.011419658210142659
		4 1 0.72834780768176455 2 0.12025841656398541 4 0.011134814476687677 
		5 0.14025896127756252
		4 1 0.72631021188291933 2 0.13296085115667505 4 0.010835401710640576 
		5 0.12989353524976516
		3 1 0.97813552935104009 2 0.011505614604292032 4 0.010358856044667891
		3 1 0.97732991254985857 2 0.011875851503087046 5 0.010794235947054375
		4 1 0.69548412811175164 2 0.1136010356428195 4 0.15905084943930259 
		5 0.031863986806126225
		4 1 0.69574932804592249 2 0.11380129904955964 4 0.031717202670418505 
		5 0.1587321702340993
		4 1 0.69657856124869133 2 0.14442163621493484 4 0.13306974729988694 
		5 0.025930055236486893
		4 1 0.69535682603914273 2 0.13161694748136213 4 0.14402290984936875 
		5 0.029003316630126452
		4 1 0.69617414201892525 2 0.13169569415331403 4 0.028503659549954583 
		5 0.14362650427780616
		4 1 0.69588254786321435 2 0.14348735335837906 4 0.026926044562834785 
		5 0.13370405421557185
		4 1 0.94718080759048462 2 0.025823543776278948 4 0.022409154278586217 
		5 0.004586494354650218
		4 1 0.94707095623016357 2 0.025749527563442464 4 0.0046708920230937685 
		5 0.022508624183300196
		4 1 0.67535126423061487 2 0.14689791996188148 4 0.12436943238792914 
		5 0.053381383419574643
		4 1 0.68379784551674683 2 0.13360581435818611 4 0.12760525606557416 
		5 0.054991084059492767
		4 1 0.68464400870416742 2 0.1337681393434256 4 0.054093751478361693 
		5 0.1274941004740453
		4 1 0.67700190811719541 2 0.14595970650395926 4 0.054015667992274571 
		5 0.12302271738657083
		4 1 0.92615854740142844 2 0.034380813279197099 4 0.027292973769991225 
		5 0.012167665549383467
		4 1 0.92689168453216553 2 0.033961884216048163 4 0.012165950326122391 
		5 0.026980480925663922
		4 1 0.6795580285351589 2 0.14199270790479945 4 0.08938381880782631 
		5 0.089065444752215381
		4 1 0.69570658797792151 2 0.12746631942266151 4 0.088477082744274252 
		5 0.088350009855142672
		4 1 0.92870670557022095 2 0.032392380237538244 4 0.01947972781068898 
		5 0.019421186381551825
		4 1 0.93429267406463623 2 0.035762505124055488 4 0.024842201967497712 
		5 0.0051026188438105732
		4 1 0.93152827024459861 2 0.036679045462498845 4 0.0053207754266411562 
		5 0.026471908866261627
		4 1 0.70178209970790306 2 0.11431265174395756 4 0.1293724486926334 
		5 0.054532799855505958
		4 1 0.70404790725986377 2 0.11439772245429647 4 0.053520018667371827 
		5 0.12803435161846796
		4 1 0.7274223804519756 2 0.10643477703273449 4 0.083092078516151732 
		5 0.083050763999138091
		4 1 0.80547766312109714 2 0.059880921468723813 4 0.038054256566561709 
		5 0.096587158843617363
		4 1 0.80451805075601479 2 0.059417266967169813 4 0.036895067918836344 
		5 0.099169614357979052
		4 1 0.79400082101043801 2 0.068029264649881044 4 0.045631377138634625 
		5 0.092338537201046428
		4 1 0.78431326484164399 2 0.072904770094686017 4 0.053276786548637836 
		5 0.089505178515032188
		4 1 0.76869731379784489 2 0.084445942863894188 4 0.057154062012777722 
		5 0.089702681325483299
		4 1 0.786628630386358 2 0.083032410804030579 4 0.051740682740325721 
		5 0.078598276069285752
		4 1 0.85758054399941708 2 0.057731178424857157 4 0.034093624415251066 
		5 0.050594653160474776
		4 1 0.92946493625640891 2 0.032061515617291245 4 0.015305070019827992 
		5 0.02316847810647208
		4 1 0.92872059345245361 2 0.032419668170438135 4 0.015487995182033875 
		5 0.02337174319507437
		4 1 0.68091544064749177 2 0.14128329643098808 4 0.070515161595333303 
		5 0.10728610132618696
		4 1 0.69533217375034195 2 0.12786796900485531 4 0.06936474219290667 
		5 0.10743511505189601
		4 1 0.72248356533467928 2 0.10825126609327926 4 0.065241526072074368 
		5 0.10402364249996719
		4 1 0.76129035341152462 2 0.085704299656505459 4 0.056618612621960017 
		5 0.096386734310010075
		4 1 0.79698030200607384 2 0.067516819743388523 4 0.046874440810435923 
		5 0.088628437440101931
		4 1 0.79559248374014624 2 0.061116242335229144 4 0.10201320612920646 
		5 0.041278067795418281
		4 1 0.79367327289247203 2 0.06082263836144805 4 0.10517868037758939 
		5 0.040325408368490731
		4 1 0.78771552513350174 2 0.068558368993995589 4 0.095789282427460279 
		5 0.047936823445042541
		4 1 0.78079999867275873 2 0.073785689529178605 4 0.091160163066155597 
		5 0.054254148731907134
		4 1 0.76729466119125767 2 0.084857166490126562 4 0.090362417945494544 
		5 0.057485754373121277
		4 1 0.78606979992612758 2 0.083266415081853784 4 0.078851723671287718 
		5 0.0518120613207309
		4 1 0.85726531290317276 2 0.057896935372358599 4 0.050739974853912753 
		5 0.034097776870555895
		4 1 0.92918193340301514 2 0.032225418875774223 4 0.023282416932138592 
		5 0.015310230789072052
		4 1 0.92826956510543823 2 0.032654079637934055 4 0.023574914184856487 
		5 0.015501441071771229
		4 1 0.68016339644855683 2 0.1416026078999989 4 0.10792632375505169 
		5 0.070307671896392573
		4 1 0.69455226505572198 2 0.12787749425345629 4 0.10787598321825072 
		5 0.069694257472571006
		4 1 0.72091058335098113 2 0.10821449597952953 4 0.10493531012103681 
		5 0.065939610548452474
		4 1 0.75769722109073956 2 0.08589129141853992 4 0.098414701961200612 
		5 0.057996785529519909
		4 1 0.79143253894723675 2 0.068020669780793686 4 0.091579204451650784 
		5 0.04896758682031891
		4 1 0.71687715305524924 2 0.092175188616946652 4 0.14969382534608225 
		5 0.041253832981721729
		4 1 0.66962896477635858 2 0.12419812742308142 4 0.15629347132388297 
		5 0.049879436476677065
		4 1 0.67087640374113933 2 0.14243003022748899 4 0.14211426732992585 
		5 0.044579298701445856
		4 1 0.67174971055915855 2 0.15492935441452507 4 0.13241504085048247 
		5 0.040905894175833915
		4 1 0.9241296648979187 2 0.036864878367998427 4 0.029699687697732527 
		5 0.0093057690363503379
		4 1 0.92364019155502319 2 0.036751574090110678 4 0.030114653369064492 
		5 0.0094935809858016345
		4 1 0.85402566192316132 2 0.058989121811671527 4 0.064863466209622148 
		5 0.022121750055545071
		4 1 0.77067515478007009 2 0.0869833688260475 4 0.10639968797235824 
		5 0.035941788421524165
		4 1 0.74616252803023064 2 0.088297576041903997 4 0.1259936346220204 
		5 0.039546261305845043
		4 1 0.74283870740753111 2 0.079797751285772364 4 0.13766834166334344 
		5 0.039695199643353087
		4 1 0.73581688726798988 2 0.072713814283610276 4 0.15217972153616799 
		5 0.039289576912231908
		4 1 0.7435730114556518 2 0.063624670550852608 4 0.15493734728050595 
		5 0.037864970712989658
		4 1 0.74297190999280227 2 0.064131783703057929 4 0.15526238834221498 
		5 0.037633917961924848
		4 1 0.73685712056121744 2 0.073202441385879655 4 0.15176212728897892 
		5 0.038178310763923889
		4 1 0.72620875238360127 2 0.092661058224715126 4 0.03858971871905615 
		5 0.1425404706726274
		4 1 0.66973056213505366 2 0.12426288769434925 4 0.049748958723579213 
		5 0.15625759144701792
		4 1 0.67118182310124208 2 0.14234729491891923 4 0.044460501225622708 
		5 0.14201038075421615
		4 1 0.67214393053040367 2 0.15384443014817883 4 0.041554395917857222 
		5 0.13245724340356052
		4 1 0.92457449436187744 2 0.036490557082735256 4 0.0093674116449101105 
		5 0.029567536910477196
		4 1 0.9241141676902771 2 0.036433615187529189 4 0.0094938960709372213 
		5 0.029958321051256485
		4 1 0.85428642355951767 2 0.058732194652408802 4 0.022176901741704776 
		5 0.064804480046368865
		4 1 0.77078006944016808 2 0.0866922061337876 4 0.036077373153570652 
		5 0.10645035127247365
		4 1 0.74706079153041638 2 0.087922362421279293 4 0.039423353242683069 
		5 0.12559349280562115
		4 1 0.7477426860861297 2 0.079136122770377071 4 0.038361617957450779 
		5 0.13475957318604254
		4 1 0.74319154633584361 2 0.072024773203856321 4 0.036985496944995526 
		5 0.14779818351530447
		1 1 0.75001338410240215;
	setAttr ".wl[975:1125].w"
		3 2 0.062929732354196577 4 0.035518103566448793 5 0.15153877997695264
		4 1 0.75773623812933599 2 0.064432483810386007 4 0.032676804883960943 
		5 0.14515447317631708
		4 1 0.75224921995580774 2 0.073965036977469784 4 0.03350327657481153 
		5 0.14028246649191103
		4 1 0.71485672761536911 2 0.060528380550458574 4 0.19781139645000567 
		5 0.026803495384166626
		4 1 0.71406639061997945 2 0.062564904290561663 4 0.19605937879035157 
		5 0.027309326299107393
		4 1 0.71425335925802924 2 0.072792278190528234 4 0.18669797478026909 
		5 0.026256387771173489
		4 1 0.73639674195208316 2 0.078331903146265619 4 0.16079912468118254 
		5 0.024472230220468759
		4 1 0.75547250737716853 2 0.084110167324116289 4 0.13860897273290473 
		5 0.021808352565810405
		4 1 0.79687520514184751 2 0.077899973411125339 4 0.10784615738538819 
		5 0.017378664061638991
		4 1 0.87985499380719701 2 0.048245219140238847 4 0.06143765116444147 
		5 0.010462135888122748
		4 1 0.96449518203735352 2 0.017339710574203308 4 0.015947878425830626 
		5 0.0022172289626125486
		4 1 0.96495062112808228 2 0.017239601933968736 4 0.015654213194274555 
		5 0.0021555637436744329
		4 1 0.7139998770667384 2 0.13553307902200595 4 0.13282961099276119 
		5 0.01763743291849448
		4 1 0.71405635199377504 2 0.12252563487566789 4 0.14423024427159103 
		5 0.019187768858966014
		4 1 0.71470875355815022 2 0.10467717495966548 4 0.15955348805653069 
		5 0.021060583425653506
		4 1 0.71488063203535079 2 0.085511476565489603 4 0.1761858190207522 
		5 0.023422072378407328
		4 1 0.71417414846315364 2 0.070489151656349502 4 0.18938471725862172 
		5 0.025951982621875154
		4 1 0.7155270442262367 2 0.058742837658974908 4 0.026579928456501214 
		5 0.19915018965828718
		4 1 0.71448955433429773 2 0.060724107055902518 4 0.027232515707465516 
		5 0.19755382290233431
		4 1 0.71357255730351121 2 0.072668395201316058 4 0.026781066495809559 
		5 0.18697798099936314
		4 1 0.73749600809947591 2 0.078307696063821833 4 0.024389861785894321 
		5 0.15980643405080797
		4 1 0.75512539509096177 2 0.084086852627463723 4 0.022090552834885806 
		5 0.13869719944668868
		4 1 0.79663595839960011 2 0.077865051168079125 4 0.017554268780554827 
		5 0.10794472165176594
		4 1 0.8796805962567994 2 0.048238737879456699 4 0.010555763521371974 
		5 0.061524902342371991
		4 1 0.96431618928909302 2 0.017386755473408396 4 0.0022425320059489655 
		5 0.016054523231549621
		4 1 0.96441441774368286 2 0.017414588518677342 4 0.0022281844085756996 
		5 0.015942809329064098
		4 1 0.71330518319887293 2 0.13504550366340368 4 0.018130359354654471 
		5 0.1335189537830688
		4 1 0.71428348807091258 2 0.12258491164499591 4 0.019105766162797036 
		5 0.14402583412129452
		4 1 0.71479581829781269 2 0.10500593890903434 4 0.021029053037420937 
		5 0.15916918975573202
		4 1 0.71465412964033947 2 0.086076972045906752 4 0.02355779508545924 
		5 0.17571110322829467
		4 1 0.71382812559384123 2 0.070953781942404676 4 0.026200986669720521 
		5 0.18901710579403355
		4 1 0.73835914415450654 2 0.057071125840584734 4 0.1954130834296097 
		5 0.0091566465752990212
		4 1 0.73732609285744666 2 0.059983002095253188 4 0.1932626727840891 
		5 0.0094282322632111368
		4 1 0.73609974568412195 2 0.071326380101358028 4 0.18339127606179847 
		5 0.0091825981527217312
		4 1 0.75184931712013892 2 0.078075920243054819 4 0.15986539122506255 
		5 0.010209371411743596
		4 1 0.77166490785348563 2 0.083328096817582104 4 0.13593651776376098 
		5 0.0090704775651712678
		4 1 0.81362743103995117 2 0.075621503319772382 4 0.10358137354604968 
		5 0.0071696920942267914
		4 1 0.89511422688534326 2 0.043920212706794332 4 0.056579921958883665 
		5 0.0043856384489787438
		3 1 0.98002067876287635 2 0.010561446797500136 4 0.0094178744396234745
		3 1 0.98017640560231656 2 0.010528077500492047 4 0.0092955168971914706
		4 1 0.729066822800018 2 0.13440635790637706 4 0.12878934479899262 
		5 0.007737474494612321
		4 1 0.73057217248187567 2 0.12047678673499841 4 0.14084653692439894 
		5 0.0081045038587270191
		4 1 0.73312063565498087 2 0.10188620508410554 4 0.15667052319900041 
		5 0.0083226360619131617
		4 1 0.7354746091725447 2 0.082182658400372741 4 0.17365690244751933 
		5 0.008685829979563249
		4 1 0.73668114139195573 2 0.067019361377883266 4 0.18704717309742855 
		5 0.0092523241327324597
		4 1 0.739166842517053 2 0.055139147196158596 4 0.0089308207100671725 
		5 0.19676318957672118
		4 1 0.73801340215265632 2 0.057965587986325846 4 0.0092687806329027622 
		5 0.19475222922811522
		4 1 0.73569517581521748 2 0.071351168761450576 4 0.0094418909003972668 
		5 0.18351176452293466
		4 1 0.75144035551344435 2 0.0783510860810889 4 0.010449951458349323 
		5 0.15975860694711752
		4 1 0.77123047372951847 2 0.083540963615196015 4 0.0092773418649850746 
		5 0.13595122079030045
		4 1 0.81323908631691288 2 0.075817792361835723 4 0.0073099605895307583 
		5 0.10363316073172063
		4 1 0.89469049055915228 2 0.0441184491000969 4 0.0044731388698078627 
		5 0.05671792147094306
		3 1 0.97956094198506183 2 0.010786043806634608 5 0.0096530142083035061
		3 1 0.9794712633632684 2 0.010852840069617007 5 0.0096758965671146467
		4 1 0.72818018361759407 2 0.13394348505853773 4 0.0081519733539322028 
		5 0.12972435796993609
		4 1 0.73044523826535701 2 0.12082518666529321 4 0.0081464149896017593 
		5 0.14058316007974808
		4 1 0.73293659877574313 2 0.10252641834106917 4 0.0083840249909111694 
		5 0.15615295789227654
		4 1 0.73511099403185476 2 0.083044209548096548 4 0.0088324511832785016 
		5 0.17301234523677017
		4 1 0.73630602763078989 2 0.067721339461728189 4 0.009433525182894472 
		5 0.18653910772458748
		4 1 0.73605042118096542 2 0.069488364478588444 4 0.19032403818142132 
		5 0.0041371761590247268
		4 1 0.7353354274862961 2 0.072309614967299582 4 0.18818297741212964 
		5 0.0041719801342747845
		4 1 0.73294110315396432 2 0.083845567612978789 4 0.1787941792290082 
		5 0.0044191500040487068
		4 1 0.74917688787229775 2 0.088492579476451852 4 0.15671768640855399 
		5 0.0056128462426964128
		4 1 0.76802886182027319 2 0.092967324887167108 4 0.13344728303022613 
		5 0.0055565302623336033
		4 1 0.80914103507806856 2 0.083907479975368404 4 0.10208225770723248 
		5 0.0048692272393305496
		4 1 0.88980161975018457 2 0.049912627979618054 4 0.057126685422201 
		5 0.0031590668479963974
		3 1 0.9715126691367052 2 0.015782514719155129 4 0.012704816144139694
		3 1 0.97122149779425582 2 0.015996500743518355 4 0.012782001462225877
		4 1 0.71950264296919941 2 0.14627724907814066 4 0.12631913804930073 
		5 0.0079009699033592423
		4 1 0.72223243685004634 2 0.1322551183251934 4 0.1380937932583948 
		5 0.0074186515663655379
		4 1 0.72615670191891002 2 0.11392748117392337 4 0.15339189071339718 
		5 0.0065239261937694061
		4 1 0.73038398811180183 2 0.094394093769549686 4 0.16966449404265432 
		5 0.0055574240759940774
		4 1 0.73356448790016082 2 0.07917754373882252 4 0.18241459709626584 
		5 0.0048433712647508939
		4 1 0.73665434952300735 2 0.067935874685285086 4 0.0039653728629726994 
		5 0.19144440292873482
		4 1 0.73590499651457231 2 0.070684054936133611 4 0.0040167341354726774 
		5 0.18939421441382132
		4 1 0.73264360272554496 2 0.084065868831300378 4 0.0045343809736453581 
		5 0.17875614746950932
		4 1 0.74855036587951485 2 0.088910549648219123 4 0.0057840571235120673 
		5 0.15675502734875396
		4 1 0.76743455488222256 2 0.093347269161383278 4 0.0057302852275133874 
		5 0.13348789072888084
		4 1 0.80856384742692811 2 0.084270619539742936 4 0.0050324238605896476 
		5 0.10213310917273938
		4 1 0.88919167457137716 2 0.050219015551897471 4 0.0032698084420974684 
		5 0.057319501434627954
		3 1 0.97102515191065564 2 0.016037232108748668 5 0.012937615980595781
		3 1 0.97074270021964071 2 0.016193797098298695 5 0.013063502682060664
		4 1 0.71892301653357882 2 0.14558393438500566 4 0.0083139600898132875 
		5 0.12717908899160224
		4 1 0.72171640937905912 2 0.13276833911948546 4 0.0076257012172240663 
		5 0.13788955028423133
		4 1 0.72563981641177266 2 0.11470954838473654 4 0.0066953054791391705 
		5 0.15295532972435172
		4 1 0.72985681966048366 2 0.095335017352054657 4 0.0057241854403209721 
		5 0.16908397754714075
		4 1 0.73312758655783239 2 0.079962909372506621 4 0.0049794690787933523 
		5 0.18193003499086755
		4 1 0.7191473172024353 2 0.090897617467516012 4 0.18501751701095448 
		5 0.0049375483190942154
		4 1 0.71934229830164365 2 0.092770868151793667 4 0.18315529580683959 
		5 0.0047315377397231144
		4 1 0.71692686544872675 2 0.10285543286414053 4 0.17461966796039274 
		5 0.0055980337267399812
		4 1 0.73279657241042029 2 0.10417079312454547 4 0.15608066348724919 
		5 0.0069519709777851341
		4 1 0.75145465398920264 2 0.10688623153987487 4 0.13392295277353791 
		5 0.0077361616973845278
		4 1 0.79254290522214543 2 0.096206099969343789 4 0.10378886518373048 
		5 0.0074621296247802671
		4 1 0.87344611684024909 2 0.060432248424777603 4 0.061053403809843698 
		5 0.0050682309251296204
		4 1 0.95360445976257324 2 0.025552175191257253 4 0.018577391568720639 
		5 0.0022659734774488696
		4 1 0.95292907953262329 2 0.025910540553768919 4 0.018803751580936386 
		5 0.0023566283326714016
		4 1 0.70131123586163946 2 0.15952700201944781 4 0.12472831416981478 
		5 0.014433447949097964
		4 1 0.70360814948306505 2 0.14701985389652658 4 0.13638977334192354 
		5 0.012982223278484997
		4 1 0.70726176711359323 2 0.13089415510897701 4 0.1509520168390828 
		5 0.010892060938346897
		4 1 0.71171277911686304 2 0.11351371787144829 4 0.16624774316780225 
		5 0.0085257598438865222
		4 1 0.71549074079268205 2 0.099574591359486694 4 0.17842093594173311 
		5 0.0065137319060983205
		4 1 0.71933593051012135 2 0.089756569823442114 4 0.0047483862645139822 
		5 0.18615911340192262
		4 1 0.71940126497512946 2 0.091661534930914723 4 0.0045601073652421116 
		5 0.18437709272871367
		4 1 0.71566307916213134 2 0.10308942946613907 4 0.005730258148319403 
		5 0.17551723322341026
		4 1 0.73089924127568484 2 0.10437058027587529 4 0.00708719268589809 
		5 0.15764298576254188
		4 1 0.74975995527124117 2 0.10717345987750801 4 0.0079215540260954131 
		5 0.1351450308251555
		4 1 0.79112801502473307 2 0.096592195276921172 4 0.0076792338653682516 
		5 0.10460055583297759
		4 1 0.87213232826302922 2 0.060765483478976375 4 0.0052170591580767743 
		5 0.061885129099917655
		4 1 0.95276260375976562 2 0.025933804491625363 4 0.0023785500433450364 
		5 0.018925041705263972
		4 1 0.95203101634979248 2 0.026218524912323089 4 0.0024627612065923617 
		5 0.019287697531292072
		4 1 0.70019471239044806 2 0.15860402599546544 4 0.014794357069823422 
		5 0.12640690454426295
		4 1 0.70217118702879511 2 0.14724631516929326 4 0.013304989663966971 
		5 0.13727750813794468
		4 1 0.70577302205136161 2 0.13127439612355224 4 0.011138944624339713 
		5 0.15181363720074639
		4 1 0.71030354988483813 2 0.11398244375006868 4 0.0087151387714285728 
		5 0.16699886759366467
		4 1 0.71428751765221132 2 0.099956006795011584 4 0.0066396188630783778 
		5 0.17911685668969868
		2 1 0.99350223837435014 5 0.0064977616256498101
		2 1 0.99568079220471783 5 0.0043192077952821381
		2 1 0.99275020793642132 5 0.0072497920635786767
		2 1 0.99774447221758256 5 0.0022555277824174345
		2 1 0.99866438092308163 5 0.0013356190769184544
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		2 1 0.99701863851151351 4 0.0029813614884865386
		2 1 0.99864560870773678 4 0.0013543912922632086
		2 1 0.99675132014999457 4 0.0032486798500054332
		2 1 0.99324942887692003 4 0.0067505711230799979
		2 1 0.99188979769718599 4 0.0081102023028140294
		2 1 0.9956672695164801 4 0.0043327304835198872
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		2 1 0.99886031099969452 5 0.0011396890003054605
		2 1 0.99831336582290608 5 0.0016866341770939669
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
		1 1 1;
	setAttr ".wl[1126:1541].w"
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		2 1 0.99898191685530935 2 0.0010180831446906921
		2 1 0.99899832132797695 2 0.0010016786720231088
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
		1 1 1
		1 1 1
		2 1 0.99822753275572584 4 0.0017724672442742105
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		2 1 0.99749736710448178 5 0.0025026328955182167
		2 1 0.99636452486709237 5 0.003635475132907628
		2 1 0.99114515209774845 5 0.0088548479022516127
		2 1 0.99391212743696034 5 0.0060878725630397115
		2 1 0.9979733738925719 5 0.0020266261074281329
		1 1 1
		1 1 1
		2 1 0.99770619741397659 4 0.0022938025860233979
		2 1 0.99500215343852605 4 0.0049978465614740186
		2 1 0.99357313430965233 4 0.0064268656903477134
		2 1 0.99767101430353911 4 0.0023289856964608812
		2 1 0.99885454877334168 4 0.0011454512266583573
		2 1 0.99529959218409025 4 0.0047004078159099396
		2 1 0.99646754133386095 4 0.0035324586661389448
		2 1 0.99768884257268275 4 0.0023111574273172075
		2 1 0.99867827327211767 4 0.0013217267278823499
		1 1 1
		2 1 0.99258886123023859 4 0.0074111387697615144
		2 1 0.99432923132410844 4 0.0056707686758915073
		2 1 0.99618681689844391 4 0.0038131831015561762
		2 1 0.99780160568539633 4 0.0021983943146036819
		2 1 0.99889072465272777 4 0.0011092753472723056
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
		2 1 0.99894615116192698 5 0.0010538488380730246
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
		2 1 0.99844346446153298 4 0.0015565355384670272
		2 1 0.99871524958711244 4 0.0012847504128875324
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
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		2 1 0.99890459092814943 2 0.001095409071850608
		2 1 0.99867165518992429 2 0.0013283448100756569
		2 1 0.99868347767056165 2 0.0013165223294383276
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
		2 1 0.99882904791049321 2 0.0011709520895068408
		2 1 0.99888939014922684 2 0.0011106098507731343
		2 1 0.99899840517027483 2 0.001001594829725152
		2 1 0.99854687360364147 2 0.0014531263963585802
		2 1 0.99857490343197786 2 0.0014250965680222122
		2 1 0.99867621422259534 2 0.0013237857774047051
		2 1 0.99852879801026106 2 0.0014712019897389242
		2 1 0.99850897897186441 2 0.0014910210281356816
		2 1 0.99857801757079412 2 0.0014219824292058827
		2 1 0.99563151424967644 5 0.0043684857503236444
		2 1 0.99624387558667871 5 0.003756124413321358
		2 1 0.99728818630911198 5 0.0027118136908880694
		2 1 0.99832746814469209 5 0.0016725318553078945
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
		2 1 0.99217503110173366 5 0.0078249688982664004
		2 1 0.99454927574863305 5 0.0054507242513668732
		2 1 0.9967575330405557 5 0.0032424669594443771
		2 1 0.99833857844078744 5 0.0016614215592125981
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
		2 1 0.99113217688168276 5 0.0088678231183172748
		2 1 0.99079588483306957 5 0.0092041151669305325
		2 1 0.9958400560495323 5 0.0041599439504677992
		2 1 0.99682763930835105 5 0.0031723606916489221
		2 1 0.99833536497184872 5 0.0016646350281513029
		2 1 0.9977642068334841 5 0.0022357931665158946
		2 1 0.99893634257678554 5 0.0010636574232144613
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		2 1 0.99527399425217355 4 0.0047260057478264996
		2 1 0.99630927842378447 4 0.0036907215762154938
		2 1 0.99480696302999028 4 0.0051930369700097729
		2 1 0.99372717619538731 4 0.0062728238046128497
		2 1 0.99286158777613742 4 0.0071384122238627289
		2 1 0.99420460152859724 4 0.0057953984714028363
		2 1 0.99383352031425198 4 0.0061664796857480789
		2 1 0.99284250046308875 4 0.0071574995369112562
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
		2 1 0.9983193658977868 4 0.0016806341022131861
		2 1 0.99883936163599385 4 0.0011606383640061352
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		2 1 0.99836171349946812 5 0.0016382865005318821
		2 1 0.99734568159245496 5 0.0026543184075451072
		2 1 0.99878572319473513 5 0.0012142768052648537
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
		1 1 0.99999999994700317
		1 1 0.99999999995554512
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
		2 1 0.9976825579538775 4 0.0023174420461225509
		2 1 0.99672302894861131 4 0.0032769710513886824
		1 1 1
		2 1 0.99856329434377411 4 0.0014367056562258642
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		2 1 0.99799250162037656 5 0.0020074983796233843
		2 1 0.99887798707457576 5 0.0011220129254242801
		2 1 0.99488961959455369 5 0.005110380405446353
		2 1 0.99640688613542638 5 0.0035931138645736663
		2 1 0.99267057211170906 5 0.007329427888291073
		2 1 0.99465798297170416 5 0.0053420170282958476
		2 1 0.99586494031063622 4 0.0041350596893637388
		2 1 0.99618713011681936 4 0.0038128698831806336
		2 1 0.99763030831978283 4 0.0023696916802172195
		2 1 0.99779301914228291 4 0.002206980857717083
		2 1 0.99876508964423305 4 0.0012349103557669724
		2 1 0.99882914360030672 4 0.0011708563996932397
		2 1 0.99770139447186279 4 0.0022986055281373013
		2 1 0.99711888490138623 4 0.0028811150986137839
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
		2 1 0.99876530455727952 4 0.0012346954427204539
		2 1 0.99840682000522285 4 0.0015931799947771325
		1 1 1;
	setAttr ".wl[1542:1659].w"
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
		1 1 1
		1 1 1
		1 1 1
		2 1 0.99890706425926201 2 0.0010929357407379484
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
		1 1 1
		1 1 1
		2 1 0.99897874240687312 2 0.0010212575931268231
		2 1 0.99885820344663268 2 0.0011417965533672835
		2 1 0.99879762487250645 2 0.001202375127493572
		2 1 0.99873242025723497 2 0.0012675797427649982
		2 1 0.99866211927665005 2 0.0013378807233499713
		2 1 0.99867925563784543 2 0.0013207443621545856
		2 1 0.99346000240322407 5 0.0065399975967759113
		2 1 0.99403867401328805 5 0.0059613259867119196
		2 1 0.99205930766623074 5 0.0079406923337692701
		2 1 0.99657347821071185 5 0.0034265217892881306
		2 1 0.99827195665241863 5 0.0017280433475814038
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
		2 1 0.99184449914711514 5 0.0081555008528849237
		2 1 0.99154271136122385 5 0.0084572886387761694;
	setAttr -s 6 ".pm";
	setAttr ".pm[0]" -type "matrix" 1 -0 0 -0 -0 1 -0 0 0 -0 1 -0 -0 0 -0 1;
	setAttr ".pm[1]" -type "matrix" 4.1188918503045364e-15 -9.3952536214850187e-16 1 -0
		 0.9619218513014629 -0.27332462748308345 -4.2245129778242103e-15 0 0.27332462748308362 0.9619218513014629 -1.6161678164216271e-16 -0
		 -95.966560397816352 27.268352762833324 4.2146041207943353e-13 1;
	setAttr ".pm[2]" -type "matrix" 4.2188474935755956e-15 2.2204460492502596e-16 1 -0
		 1 -1.2767564783189312e-15 -4.2245129778242103e-15 0 1.4432899320127033e-15 1.0000000000000002 -1.6161678164216271e-16 -0
		 -109.73619358302999 -2.8331318869329492 4.1964217830169789e-13 1;
	setAttr ".pm[3]" -type "matrix" 4.2188474935755925e-15 2.2204460492502581e-16 1 -0
		 0.99999999999999933 -1.2767564783189304e-15 -4.2245129778242103e-15 0 1.4432899320127023e-15 0.99999999999999956 -1.6161678164216271e-16 -0
		 -119.01396052600781 -2.8331318869329394 4.1876435100842507e-13 1;
	setAttr ".pm[4]" -type "matrix" -0.11925037999825434 0.1056486388960944 -0.9872272848587984 0
		 -0.99110228618215335 0.046543816051895108 0.12469936452058353 0 0.059123643280687199 0.99331366560957512 0.099158239791194466 -0
		 93.716227512042906 -3.3663777936660995 -22.156259457567572 1;
	setAttr ".pm[5]" -type "matrix" -0.11925039696748321 0.1056412871885658 -0.98722806952813069 -0
		 0.9911022837119472 -0.0465447501545928 -0.12469903549751352 0 -0.059123650462917648 -0.99331440373840729 -0.099150841054169797 0
		 -93.716698286340744 3.3665669314900049 22.156281004767003 1;
	setAttr ".gm" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1;
	setAttr -s 6 ".ma";
	setAttr -s 6 ".dpf[0:5]"  4 4 4 4 4 4;
	setAttr -s 6 ".lw";
	setAttr -s 6 ".lw";
	setAttr ".mi" 5;
	setAttr ".ucm" yes;
	setAttr -s 6 ".ifcl";
	setAttr -s 6 ".ifcl";
createNode phong -n "skeldarTexture_PlayerMale_Details";
	rename -uid "29702865-422F-E572-2A66-738302A93235";
	addAttr -ci true -sn "skeldarTexture" -ln "skeldarTexture" -dt "string";
	setAttr ".dc" 1;
	setAttr ".sc" -type "float3" 0.2 0.2 0.2 ;
	setAttr ".rfl" 0;
	setAttr ".skeldarTexture" -type "string" "PlayerMale/PlayerMale_Details_Color.jpg";
createNode file -n "PlayerMale_Details_color";
	rename -uid "0F9D0246-4D36-C933-2230-6996AE52AD95";
	addAttr -ci true -sn "skeldarAssetImage" -ln "skeldarAssetImage" -dt "string";
	setAttr ".ftn" -type "string" "PlayerMale/PlayerMale_Details_Color.jpg";
	setAttr ".cs" -type "string" "sRGB";
	setAttr ".ifr" yes;
	setAttr ".skeldarAssetImage" -type "string" "PlayerMale/PlayerMale_Details_Color.jpg";
createNode place2dTexture -n "PlayerMale_Details_color_place2d";
	rename -uid "8BE21268-44E5-19A8-84EB-5AA1629F0E81";
createNode shadingEngine -n "skeldarTexture_PlayerMale_DetailsSG";
	rename -uid "C1DBA9DC-479C-AFB5-1E9A-30A641DF80E8";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo1";
	rename -uid "5AB7E5C1-4A7F-6D87-2252-09BE8508A0BA";
createNode file -n "PlayerMale_Details_normal";
	rename -uid "DDD02A60-4828-470F-B7A0-F1BCA662512B";
	addAttr -ci true -sn "skeldarAssetImage" -ln "skeldarAssetImage" -dt "string";
	setAttr ".ail" yes;
	setAttr ".ftn" -type "string" "PlayerMale/PlayerMale_Details_Normal.jpg";
	setAttr ".cs" -type "string" "Raw";
	setAttr ".ifr" yes;
	setAttr ".skeldarAssetImage" -type "string" "PlayerMale/PlayerMale_Details_Normal.jpg";
createNode place2dTexture -n "PlayerMale_Details_normal_place2d";
	rename -uid "C24E8E5A-41E2-2E1A-22E5-5AA7A38D705D";
createNode bump2d -n "PlayerMale_Details_bump";
	rename -uid "87E41A33-472E-04DD-57F3-14B452D866C9";
	setAttr ".bi" 1;
createNode dagPose -n "bindPose1";
	rename -uid "D4B32C57-43D4-7D01-A4E1-CDAAEEFCA601";
	setAttr -s 59 ".wm";
	setAttr -s 59 ".xm";
	setAttr ".xm[0]" -type "matrix" "xform" 1 1 1 6.123233995736766e-17 -0 0 0 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[1]" -type "matrix" "xform" 1 1 1 4.9303806576313238e-32 -2.9582283945787943e-31
		 -5.5511151231257827e-17 0 0 99.765443801879883 -8.3266726846886741e-15 0 0 0 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.56420843388837416 0.42622628160312698 0.56420843388837227 0.42622628160312931 1
		 1 1 yes;
	setAttr ".xm[2]" -type "matrix" "xform" 0.99999999999999989 0.99999999999999989 1 6.1234333379870328e-18
		 -4.395395241699737e-17 0 0 10.365446805953979 8.8817841970012523e-15 1.8182337777355886e-15 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 -0.13798215228524444 0.99043471549150153 1
		 1 1 yes;
	setAttr ".xm[3]" -type "matrix" "xform" 1.0000000000000004 1.0000000000000004 1 -2.2204460492503131e-16
		 4.2188474935755949e-15 -5.5511151231258517e-17 0 9.2777669429779053 -7.7715611723760958e-15
		 8.7782729327287346e-16 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000002 1 yes;
	setAttr ".xm[4]" -type "matrix" "xform" 1 1 1 5.6346598502114896e-19 -1.3450166863303414e-17
		 0 0 9.3485885858535767 5.5511151231257827e-16 1.2621774483536189e-28 0 0 0 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 -0.041856149136121033 0.99912364739280135 0.99999999999999956
		 0.99999999999999956 1 yes;
	setAttr ".xm[5]" -type "matrix" "xform" 0.99999999999999978 0.99999999999999978 1 3.3824124961880044e-19
		 -1.0424599549644963e-17 0 0 9.6193128824234009 -2.2204460492503131e-15 7.0144432871019016e-16 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 -0.032429384264279541 0.99947402919547623 1
		 1 1 yes;
	setAttr ".xm[6]" -type "matrix" "xform" 0.99999999999999989 0.99999999999999989 1 0
		 0 0 5 21.509733200073242 2.6645352591003757e-14 -8.6191494556064397e-15 0 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0.074235098712514797 0.99724076838000519 1.0000000000000002
		 1.0000000000000002 1 yes;
	setAttr ".xm[7]" -type "matrix" "xform" 1 1 1 0 0 0 5 9.3797796964645386 -1.3877787807814457e-15
		 2.0083536645564911e-16 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0.67706854816013351 0.73591995562855139 1.0000000000000002
		 1.0000000000000002 1 yes;
	setAttr ".xm[8]" -type "matrix" "xform" 1 1 1 0 0 0 5 6.5691620111465454 0 -2.8193001958436755e-15 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[9]" -type "matrix" "xform" 1.0000000000000002 1 0.99999999999999978 0
		 0 0 5 8.008074164390564 -7.1245956420898438 -3.3178648352622986 0 0 0 0 0 0 0
		 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[10]" -type "matrix" "xform" 1.0000000000000002 1.0000000000000002 1 0
		 0 0 5 8.0080676078796387 -7.1245551109313965 3.3178600668907166 0 0 0 0 0 0 0
		 0 0 0 0 0 0 0 0 0 0 0 1 0 0 1 6.123233995736766e-17 1 1 1 yes;
	setAttr ".xm[11]" -type "matrix" "xform" 0.999999999999999 0.99999999999999967 1 0
		 0 0 2 13.995876312255859 -0.84104381501674652 -9.111562967300415 0 0 0 0 0 0 0
		 0 0 0 0 0 0 0 0 0 0 0 1 -0.061017226905453373 0.81967785183736219 0.042281767957663925 0.56799416310947259 1.0000000000000002
		 1.0000000000000002 1 yes;
	setAttr ".xm[12]" -type "matrix" "xform" 1 0.99999999999999933 0.99999999999999944 0.11685837947310791
		 -0.0029880343416068544 6.1162827771798109e-05 5 9.5387363433837891 6.8001160258290838e-15
		 -4.2632564145606011e-13 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.0063802594652133541 0.1859597609686221 0.033690902876535027 0.98195884977580061 1.0000000000000011
		 1.0000000000000004 1 yes;
	setAttr ".xm[13]" -type "matrix" "xform" 0.99999999999999967 0.99999999999999978
		 1 -0.0409677769975254 0.032000724770995054 0.0027132971197458442 5 24.421575069427508
		 0 1.7763568394002505e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 -0.0022783147141212361 -0.012483703424261146 0.11168103000685542 0.99366307869794901 1
		 1.0000000000000007 1.0000000000000007 yes;
	setAttr ".xm[14]" -type "matrix" "xform" 1.0000000000000004 0.99999999999999944 1 -0.064733970965993981
		 0.029515012253434478 -0.014396412052170288 1 23.316671848297112 -8.8817841970012523e-15
		 1.7763568394002505e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.056322582856556364 0.0962258758097079 0.2334325254700915 0.96595942126865553 1.0000000000000004
		 1.0000000000000002 1 yes;
	setAttr ".xm[15]" -type "matrix" "xform" 0.99999999999999978 0.99999999999999967
		 0.99999999999999989 -1.457167719820517e-16 -3.0531133177191815e-16 3.0357660829594124e-16 5 12.008503675460819
		 -6.4407342672347934 4.2931666970253168 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 -0.026216806510552335 -0.050311256716215939 -0.28193735274555282 0.95775403190529718 0.99999999999999956
		 1.0000000000000007 1 yes;
	setAttr ".xm[16]" -type "matrix" "xform" 0.99999999999999967 0.99999999999999956
		 0.99999999999999989 1.353084311261909e-16 1.6653345369377353e-16 3.2688695500437959e-16 5 4.7029232978820712
		 -6.6613381477509392e-15 -3.5527136788005009e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0.006050432326601643 0.030424968697145449 0.0022101621909558357 0.99951629738165271 1.0000000000000002
		 1.0000000000000004 1.0000000000000002 yes;
	setAttr ".xm[17]" -type "matrix" "xform" 0.99999999999999956 0.99999999999999978
		 1 -2.8845777871878607e-17 -1.0947521348649614e-17 3.0531133177191805e-16 5 3.1936374306678861
		 4.4408920985006262e-15 3.5527136788005009e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1.0000000000000004 1.0000000000000004 1.0000000000000002 yes;
	setAttr ".xm[18]" -type "matrix" "xform" 1 0.99999999999999978 0.99999999999999978 -1.6653345369377356e-16
		 -2.7755575615628918e-16 -1.1796119636642296e-16 5 9.0063190460205078 0 -3.5527136788005009e-14 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.094957056318888761 0.11843769905865642 -0.089683804562226105 0.9843335227940716 0.99999999999999956
		 1.0000000000000007 1 yes;
	setAttr ".xm[19]" -type "matrix" "xform" 0.99999999999999989 0.99999999999999989
		 0.99999999999999989 -5.2735593669694965e-16 -4.8572257327350589e-16 -2.57389595748059e-16 5 4.1621896624565125
		 8.8817841970012523e-15 -1.7763568394002505e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		-0.0097247327390786575 -0.016513245113195973 -0.052689303581768196 0.99842705271694898 1
		 1.0000000000000002 1.0000000000000002 yes;
	setAttr ".xm[20]" -type "matrix" "xform" 1.0000000000000004 0.99999999999999989 1 -1.542995963861134e-16
		 -2.4527999603768486e-16 -3.3306690738754706e-16 5 3.3067071437835605 -1.7763568394002505e-14
		 1.7763568394002505e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000002 1.0000000000000002 yes;
	setAttr ".xm[21]" -type "matrix" "xform" 1 0.99999999999999989 1.0000000000000002 1.3682631416767068e-16
		 -1.9428902930940235e-16 4.9222778630841914e-17 5 9.9627298116683995 -8.5646259784698486
		 4.2931666970252991 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 -0.02689894819630902 -0.065866666904061344 -0.36900933798066821 0.92669851476084208 0.99999999999999956
		 1.0000000000000007 1 yes;
	setAttr ".xm[22]" -type "matrix" "xform" 0.99999999999999989 0.99999999999999956
		 1.0000000000000002 -3.0173039410828184e-16 -4.4181238528784316e-16 3.9571243339603395e-16 5 5.3308868408203036
		 1.8873791418627661e-14 -3.5527136788005009e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		-1.0587911840678754e-22 -0.00041861373990304397 -0.0010278528216005065 0.99999938414036738 1
		 1.0000000000000002 0.99999999999999978 yes;
	setAttr ".xm[23]" -type "matrix" "xform" 1 0.99999999999999944 1.0000000000000002 -2.3428931321052241e-18
		 -4.2851715762439245e-16 3.9811903773667713e-16 5 2.6310154795646712 -4.7739590058881731e-14
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002 1.0000000000000004
		 0.99999999999999978 yes;
	setAttr ".xm[24]" -type "matrix" "xform" 1 0.99999999999999967 1.0000000000000002 2.8839777788114449e-17
		 -4.6317116808580749e-16 8.5770556238970465e-17 5 8.1208348274231099 -10.422719717025757
		 4.3086183071136475 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.0017162031248815286 0.0052784567475720606 -0.43704027986927935 0.89942480859323637 0.99999999999999956
		 1.0000000000000007 1 yes;
	setAttr ".xm[25]" -type "matrix" "xform" 0.99999999999999967 0.99999999999999967
		 0.99999999999999989 3.191891195797327e-16 -3.3306690738754681e-16 4.6187012547882499e-16 5 3.16250979900361
		 1.1102230246251565e-15 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.0098741654427602701 -0.058458564122046919 -0.029313276450647966 0.99781051756399375 1
		 1.0000000000000004 0.99999999999999978 yes;
	setAttr ".xm[26]" -type "matrix" "xform" 0.99999999999999967 0.99999999999999956
		 1 9.5647268597068279e-17 -5.0316605521946739e-16 4.9960036108132054e-16 5 1.9695955514907659
		 -3.8857805861880479e-15 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000004
		 1.0000000000000004 1.0000000000000002 yes;
	setAttr ".xm[27]" -type "matrix" "xform" 0.99999999999999967 0.99999999999999956
		 1.0000000000000002 -1.0061396160665481e-16 -2.0816681711721685e-16 5.4643789493269399e-17 5 13.401539325714111
		 -3.6557117104530334 3.4102791547775446 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 -0.024542642740146149 -0.041156228807285748 -0.22669419529170542 0.97278649524895133 0.99999999999999956
		 1.0000000000000007 1 yes;
	setAttr ".xm[28]" -type "matrix" "xform" 1.0000000000000002 0.99999999999999956 1.0000000000000002 6.7654215563095464e-17
		 -3.4694469519536123e-17 1.1373280789372939e-16 5 3.9365431666374207 1.3322676295501878e-14
		 -1.7763568394002505e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.0047959654899479938 0.015443526562426001 -0.0076586595638339933 0.99983990775324627 1.0000000000000004
		 1.0000000000000004 0.99999999999999978 yes;
	setAttr ".xm[29]" -type "matrix" "xform" 1 0.99999999999999956 1.0000000000000007 -1.3478039090979334e-17
		 -1.9050513452721407e-17 1.6653345369377346e-16 5 3.2554435729980513 0 7.1054273576010019e-14 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978 1.0000000000000004
		 0.99999999999999978 yes;
	setAttr ".xm[30]" -type "matrix" "xform" 1.0000000232459019 1.0000000650859069 0.99999968520379734 0
		 0 0 0 9.994679862900707 -3.8527546003890834 -0.15662266085001875 0 0 0 0 0 0 0
		 0 0 0 0 0 0 0 0 0 0 0 1 0.10430076736727781 0.78376387665964831 0.56819273560237371 0.2280187509366885 1
		 1 1 yes;
	setAttr ".xm[31]" -type "matrix" "xform" 0.99999999999999978 0.99999999999999956
		 1 0 0 0 2 13.996021747589111 -0.8410218358039856 9.1115599870681763 0 0 0 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 -0.81967785183735986 -0.061017226905452249 0.56799416310947581 -0.042281767957663204 1.0000000000000002
		 1.0000000000000002 1 yes;
	setAttr ".xm[32]" -type "matrix" "xform" 0.99999999999999911 0.99999999999999933
		 0.999999999999999 0.11685480603626519 -0.0032869126580743892 7.2258825083481218e-05 5 -9.5387506484985352
		 -2.2898349882893854e-14 9.4453771453117952e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0.006380259465209163 0.18595976096862177 0.033690902876535242 0.98195884977580072 1.0000000000000002
		 1.0000000000000004 1 yes;
	setAttr ".xm[33]" -type "matrix" "xform" 0.99999999999999867 0.99999999999999911
		 0.99999999999999878 -0.043609200701634793 0.032597161214732835 0.0028061534014747229 5 -24.42157268524161
		 -3.4963705930479705e-07 -3.0027522317510602e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		-0.0022783147141573219 -0.012483703424265968 0.11168103000685486 0.9936630786979489 1.0000000000000009
		 1.0000000000000007 1.0000000000000011 yes;
	setAttr ".xm[34]" -type "matrix" "xform" 1 0.99999999999999944 0.999999999999999 -0.06249332380821758
		 0.02801058398431713 -0.013899859882597383 1 -23.316864967346184 5.4214874580793548e-05
		 0.0002186577876273077 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.056322582856594222 0.096225875809698741 0.23343252547009555 0.96595942126865342 1.0000000000000013
		 1.0000000000000009 1.0000000000000013 yes;
	setAttr ".xm[35]" -type "matrix" "xform" 0.99999999999999889 0.99999999999999967
		 0.99999999999999911 -4.649058915617845e-16 -1.0963452368173421e-15 -1.5699247457590154e-16 5 -12.008326053619388
		 6.4405816793441595 -4.2932984232902882 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 -0.026216806510552339 -0.050311256716216037 -0.28193735274555276 0.95775403190529718 1
		 1.0000000000000007 1.0000000000000011 yes;
	setAttr ".xm[36]" -type "matrix" "xform" 0.999999999999999 0.99999999999999989 0.99999999999999911 -5.134781488891348e-16
		 -1.2420620087993939e-15 2.5912431922402912e-17 5 -4.7031080722808793 1.454595691896543e-05
		 0.0001614105531189125 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.0060504323266108084 0.030424968697145487 0.0022101621909553816 0.99951629738165271 1.0000000000000011
		 1.0000000000000004 1.0000000000000009 yes;
	setAttr ".xm[37]" -type "matrix" "xform" 0.99999999999999944 0.99999999999999978
		 0.99999999999999889 0 0 0 5 -3.193182051181811 -6.419571946025826e-05 -0.00046909884982682115 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000011 1.0000000000000002
		 1.0000000000000009 yes;
	setAttr ".xm[38]" -type "matrix" "xform" 0.99999999999999967 1 0.99999999999999845 -6.9388939039072303e-16
		 -8.6042284408449612e-16 -2.2898349882893913e-16 5 -9.0060055255890035 -0.00032784075302494387
		 -0.00038749552913941443 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.094957056318888483 0.11843769905865649 -0.089683804562226063 0.9843335227940716 1
		 1.0000000000000007 1.0000000000000011 yes;
	setAttr ".xm[39]" -type "matrix" "xform" 0.99999999999999978 0.99999999999999989
		 0.99999999999999889 -4.5102810375396984e-16 -9.2287288921966137e-16 -6.125742274543142e-17 5 -4.1624963283538818
		 0.00028376953198794297 0.0001871118547391859 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		-0.0097247327390871888 -0.016513245113195293 -0.052689303581767891 0.99842705271694909 1.0000000000000004
		 1 1.0000000000000016 yes;
	setAttr ".xm[40]" -type "matrix" "xform" 1 0.99999999999999967 0.99999999999999911 0
		 0 0 5 -3.306749165058136 1.752467142068781e-05 9.562997504986015e-08 0 0 0 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002 1.0000000000000002 1.0000000000000011 yes;
	setAttr ".xm[41]" -type "matrix" "xform" 0.99999999999999944 0.99999999999999922
		 0.99999999999999933 -2.7408630920433552e-16 -9.1593399531575395e-16 -2.4475864043860512e-17 5 -9.9625569581985651
		 8.5644692182540805 -4.2932984232902882 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 -0.026898948196306359 -0.065866666904062426 -0.3690093379806681 0.92669851476084197 1
		 1.0000000000000007 1.0000000000000011 yes;
	setAttr ".xm[42]" -type "matrix" "xform" 0.99999999999999878 0.99999999999999878
		 0.99999999999999933 -3.9635752684374321e-16 -8.8004690340648395e-16 1.9964025042656054e-16 5 -5.3307598829269365
		 -2.9865452533250902e-06 -0.00023454264010069892 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		-1.5881867761018131e-22 -0.00041861373989357856 -0.0010278528215773581 0.99999938414036738 1.0000000000000007
		 1.0000000000000009 1.0000000000000007 yes;
	setAttr ".xm[43]" -type "matrix" "xform" 0.999999999999999 0.99999999999999944 0.99999999999999933 0
		 0 0 5 -2.6308584213256747 2.9211332719381033e-06 -9.4608803937745733e-05 0 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000013 1.0000000000000013 1.0000000000000007 yes;
	setAttr ".xm[44]" -type "matrix" "xform" 0.99999999999999911 0.99999999999999944
		 0.99999999999999878 -1.110223024625156e-16 -8.9511731360403226e-16 5.6710549884569805e-17 5 -8.1208759546280085
		 10.422765016555786 -4.3085515499115346 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.0017162031249076937 0.005278456747559398 -0.43704027986927979 0.89942480859323637 1
		 1.0000000000000007 1.0000000000000011 yes;
	setAttr ".xm[45]" -type "matrix" "xform" 0.999999999999999 0.99999999999999967 0.99999999999999944 2.4633073358870671e-16
		 -1.124100812432971e-15 7.0256300777060958e-17 5 -3.1625625491142273 -5.2671811001658853e-06
		 -9.7352505967762681e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.0098741654427378801 -0.058458564122047627 -0.029313276450645662 0.99781051756399419 1.0000000000000009
		 1.0000000000000007 1.0000000000000013 yes;
	setAttr ".xm[46]" -type "matrix" "xform" 0.99999999999999989 0.99999999999999967
		 0.99999999999999933 2.5044376305255688e-16 -1.3020195521829533e-15 5.5511151231258147e-17 5 -1.9694437086582228
		 2.6964667085294103e-05 -6.4594710238452535e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1.0000000000000011 1.0000000000000004 1.0000000000000007 yes;
	setAttr ".xm[47]" -type "matrix" "xform" 0.99999999999999933 0.99999999999999956
		 0.999999999999999 -7.2164496600635215e-16 -9.1593399531575454e-16 -1.6609977282477999e-16 5 -13.401559591293344
		 3.6556828022002996 -3.410268425941485 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 -0.024542642740147228 -0.041156228807285485 -0.22669419529170562 0.97278649524895122 1
		 1.0000000000000007 1.0000000000000011 yes;
	setAttr ".xm[48]" -type "matrix" "xform" 0.99999999999999989 0.99999999999999933
		 0.999999999999999 -3.8510861166685098e-16 -8.6389229103644974e-16 1.0570971181733632e-16 5 -3.9365109801292331
		 4.0902950808607841e-05 -7.9978517515399972e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0.0047959654899537765 0.01544352656242602 -0.0076586595638339638 0.99983990775324627 1.0000000000000007
		 1.0000000000000004 1.0000000000000011 yes;
	setAttr ".xm[49]" -type "matrix" "xform" 0.99999999999999989 0.99999999999999978
		 0.999999999999999 0 0 0 5 -3.255265057086949 -0.00010963860405333037 -0.00015833715226065692 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002 1.0000000000000007
		 1.0000000000000011 yes;
	setAttr ".xm[50]" -type "matrix" "xform" 1.0000000232459021 1.0000000650859073 0.99999968520379778 0
		 0 0 0 -9.9945480758799761 3.8526333873206795 0.15649657217913671 0 0 0 0 0 0 0
		 0 0 0 0 0 0 0 0 0 0 0 1 0.10430076736728526 0.78376387665963843 0.5681927356023917 0.22801875093667476 1
		 1 1 yes;
	setAttr ".xm[51]" -type "matrix" "xform" 0.99999999999999956 0.99999999999999967
		 0.99999999999999978 -0.099535725162228791 -0.00067644534373860563 6.4355434763657804e-05 2 -3.812597393989563
		 1.0833278298377991 -10.341914892196655 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.16688588689339251 0.98417916405955053 -0.0064655784499866066 0.059149556905840048 1
		 1 1 yes;
	setAttr ".xm[52]" -type "matrix" "xform" 0.99999999999999989 0.99999999999999956
		 0.99999999999999978 0.018589987766387539 0.012095839248534532 -0.00052856171831842881 2 42.778134346008301
		 9.8809847603452156e-16 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 -2.691727780018173e-05 -0.0053653746193892751 -0.054050180677386796 0.99852380542448538 1.0000000000000004
		 1.0000000000000004 1.0000000000000002 yes;
	setAttr ".xm[53]" -type "matrix" "xform" 1 0.99999999999999967 0.99999999999999967 0.046286101368436069
		 -0.093786825279792554 0.00094237173753013224 0 42.080011367797852 -2.8239911172451291e-14
		 1.139088848676399e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.0076574491130097407 0.012954980375853539 0.55038208917977138 0.83477726841754196 1.0000000000000002
		 1.0000000000000004 1.0000000000000002 yes;
	setAttr ".xm[54]" -type "matrix" "xform" 0.99999999999999978 0.99999999999999933
		 0.99999999999999956 -0.015271308146120422 0.019742678439149942 -0.00025342762753773567 5 17.941758632659912
		 -0.0099648034665633656 -0.35415332764387575 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1 1.0000000000000004 1.0000000000000004 yes;
	setAttr ".xm[55]" -type "matrix" "xform" 0.99999999999999978 1.0000000000000007 1.0000000000000002 -0.099528277681259963
		 -0.00067646272311631971 6.4362618184078761e-05 2 -3.8121417164802551 1.0831984132528305
		 10.341900587081909 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.98417916405955019 -0.16688588689339218 -0.059149556905845037 -0.006465578449982288 1
		 1 1 yes;
	setAttr ".xm[56]" -type "matrix" "xform" 0.99999999999999978 1.0000000000000004 0.99999999999999967 0.018592161224801715
		 0.012095113341148361 -0.00052848281605014059 2 -42.778525352478027 2.7313330974720884e-05
		 3.8831001347716665e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 -2.6917280884485755e-05 -0.0053653746192217295 -0.054050180677403428 0.99852380542448538 1.0000000000000002
		 0.99999999999999933 0.99999999999999978 yes;
	setAttr ".xm[57]" -type "matrix" "xform" 1.0000000000000002 0.99999999999999856 0.99999999999999989 0.046282472363966702
		 -0.09377949416652169 0.00094235581728533649 0 -42.080073356628418 -7.7039834422976128e-06
		 4.6532104533980601e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.0076574491155989525 0.012954980374154882 0.55038208917981124 0.83477726841751831 1.0000000000000002
		 0.99999999999999956 1.0000000000000004 yes;
	setAttr ".xm[58]" -type "matrix" "xform" 0.99999999999999956 0.99999999999999944
		 0.99999999999999989 -0.015271518932432067 0.019744122130725843 -0.00025347787041926661 5 -17.941728830337524
		 0.0099281012080709719 0.35417910665274555 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 0.99999999999999978 1.0000000000000016 1.0000000000000002 yes;
	setAttr -s 59 ".m";
	setAttr -s 59 ".p";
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
connectAttr "Root.s" "Hip.is";
connectAttr "Hip.s" "Spine1.is";
connectAttr "Spine1.s" "Spine2.is";
connectAttr "Spine2.s" "Spine3.is";
connectAttr "Spine3.s" "Spine4.is";
connectAttr "Spine4.s" "Neck.is";
connectAttr "Neck.s" "Head.is";
connectAttr "Head.s" "Jaw.is";
connectAttr "Head.s" "Right_Eye.is";
connectAttr "Head.s" "Left_Eye.is";
connectAttr "Spine4.s" "Right_Shoulder.is";
connectAttr "Right_Shoulder.s" "Right_Arm.is";
connectAttr "Right_Arm.s" "Right_ForeArm.is";
connectAttr "Right_ForeArm.s" "Right_Hand.is";
connectAttr "Right_Hand.s" "Right_Middle1.is";
connectAttr "Right_Middle1.s" "Right_Middle2.is";
connectAttr "Right_Middle2.s" "Right_Middle3.is";
connectAttr "Right_Hand.s" "Right_Thumb1.is";
connectAttr "Right_Thumb1.s" "Right_Thumb2.is";
connectAttr "Right_Thumb2.s" "Right_Thumb3.is";
connectAttr "Right_Hand.s" "Right_Ring1.is";
connectAttr "Right_Ring1.s" "Right_Ring2.is";
connectAttr "Right_Ring2.s" "Right_Ring3.is";
connectAttr "Right_Hand.s" "Right_Pinky1.is";
connectAttr "Right_Pinky1.s" "Right_Pinky2.is";
connectAttr "Right_Pinky2.s" "Right_Pinky3.is";
connectAttr "Right_Hand.s" "Right_Finger1.is";
connectAttr "Right_Finger1.s" "Right_Finger2.is";
connectAttr "Right_Finger2.s" "Right_Finger3.is";
connectAttr "Spine4.s" "Left_Shoulder.is";
connectAttr "Left_Shoulder.s" "Left_Arm.is";
connectAttr "Left_Arm.s" "Left_ForeArm.is";
connectAttr "Left_ForeArm.s" "Left_Hand.is";
connectAttr "Left_Hand.s" "Left_Middle1.is";
connectAttr "Left_Middle1.s" "Left_Middle2.is";
connectAttr "Left_Middle2.s" "Left_Middle3.is";
connectAttr "Left_Hand.s" "Left_Thumb1.is";
connectAttr "Left_Thumb1.s" "Left_Thumb2.is";
connectAttr "Left_Thumb2.s" "Left_Thumb3.is";
connectAttr "Left_Hand.s" "Left_Ring1.is";
connectAttr "Left_Ring1.s" "Left_Ring2.is";
connectAttr "Left_Ring2.s" "Left_Ring3.is";
connectAttr "Left_Hand.s" "Left_Pinky1.is";
connectAttr "Left_Pinky1.s" "Left_Pinky2.is";
connectAttr "Left_Pinky2.s" "Left_Pinky3.is";
connectAttr "Left_Hand.s" "Left_Finger1.is";
connectAttr "Left_Finger1.s" "Left_Finger2.is";
connectAttr "Left_Finger2.s" "Left_Finger3.is";
connectAttr "Hip.s" "Right_Thigh.is";
connectAttr "Right_Thigh.s" "Right_Knee.is";
connectAttr "Right_Knee.s" "Right_Ankle.is";
connectAttr "Right_Ankle.s" "Right_Toes.is";
connectAttr "Hip.s" "Left_Thigh.is";
connectAttr "Left_Thigh.s" "Left_Knee.is";
connectAttr "Left_Knee.s" "Left_Ankle.is";
connectAttr "Left_Ankle.s" "Left_Toes.is";
connectAttr "DETALES_Trusy_DETALES_v2_skinCluster.og[0]" "DETALES_Trusy_DETALES_v2Shape.i"
		;
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "skeldarTexture_PlayerMale_DetailsSG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "skeldarTexture_PlayerMale_DetailsSG.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "DETALES_Trusy_DETALES_v2ShapeOrig.w" "DETALES_Trusy_DETALES_v2_skinCluster.ip[0].ig"
		;
connectAttr "DETALES_Trusy_DETALES_v2ShapeOrig.o" "DETALES_Trusy_DETALES_v2_skinCluster.orggeom[0]"
		;
connectAttr "Root.wm" "DETALES_Trusy_DETALES_v2_skinCluster.ma[0]";
connectAttr "Hip.wm" "DETALES_Trusy_DETALES_v2_skinCluster.ma[1]";
connectAttr "Spine1.wm" "DETALES_Trusy_DETALES_v2_skinCluster.ma[2]";
connectAttr "Spine2.wm" "DETALES_Trusy_DETALES_v2_skinCluster.ma[3]";
connectAttr "Right_Thigh.wm" "DETALES_Trusy_DETALES_v2_skinCluster.ma[4]";
connectAttr "Left_Thigh.wm" "DETALES_Trusy_DETALES_v2_skinCluster.ma[5]";
connectAttr "Root.liw" "DETALES_Trusy_DETALES_v2_skinCluster.lw[0]";
connectAttr "Hip.liw" "DETALES_Trusy_DETALES_v2_skinCluster.lw[1]";
connectAttr "Spine1.liw" "DETALES_Trusy_DETALES_v2_skinCluster.lw[2]";
connectAttr "Spine2.liw" "DETALES_Trusy_DETALES_v2_skinCluster.lw[3]";
connectAttr "Right_Thigh.liw" "DETALES_Trusy_DETALES_v2_skinCluster.lw[4]";
connectAttr "Left_Thigh.liw" "DETALES_Trusy_DETALES_v2_skinCluster.lw[5]";
connectAttr "Root.obcc" "DETALES_Trusy_DETALES_v2_skinCluster.ifcl[0]";
connectAttr "Hip.obcc" "DETALES_Trusy_DETALES_v2_skinCluster.ifcl[1]";
connectAttr "Spine1.obcc" "DETALES_Trusy_DETALES_v2_skinCluster.ifcl[2]";
connectAttr "Spine2.obcc" "DETALES_Trusy_DETALES_v2_skinCluster.ifcl[3]";
connectAttr "Right_Thigh.obcc" "DETALES_Trusy_DETALES_v2_skinCluster.ifcl[4]";
connectAttr "Left_Thigh.obcc" "DETALES_Trusy_DETALES_v2_skinCluster.ifcl[5]";
connectAttr "bindPose1.msg" "DETALES_Trusy_DETALES_v2_skinCluster.bp";
connectAttr "PlayerMale_Details_color.oc" "skeldarTexture_PlayerMale_Details.c";
connectAttr "PlayerMale_Details_bump.o" "skeldarTexture_PlayerMale_Details.n";
connectAttr ":defaultColorMgtGlobals.cme" "PlayerMale_Details_color.cme";
connectAttr ":defaultColorMgtGlobals.cfe" "PlayerMale_Details_color.cmcf";
connectAttr ":defaultColorMgtGlobals.cfp" "PlayerMale_Details_color.cmcp";
connectAttr ":defaultColorMgtGlobals.wsn" "PlayerMale_Details_color.ws";
connectAttr "PlayerMale_Details_color_place2d.c" "PlayerMale_Details_color.c";
connectAttr "PlayerMale_Details_color_place2d.tf" "PlayerMale_Details_color.tf";
connectAttr "PlayerMale_Details_color_place2d.rf" "PlayerMale_Details_color.rf";
connectAttr "PlayerMale_Details_color_place2d.mu" "PlayerMale_Details_color.mu";
connectAttr "PlayerMale_Details_color_place2d.mv" "PlayerMale_Details_color.mv";
connectAttr "PlayerMale_Details_color_place2d.s" "PlayerMale_Details_color.s";
connectAttr "PlayerMale_Details_color_place2d.wu" "PlayerMale_Details_color.wu";
connectAttr "PlayerMale_Details_color_place2d.wv" "PlayerMale_Details_color.wv";
connectAttr "PlayerMale_Details_color_place2d.re" "PlayerMale_Details_color.re";
connectAttr "PlayerMale_Details_color_place2d.of" "PlayerMale_Details_color.of";
connectAttr "PlayerMale_Details_color_place2d.r" "PlayerMale_Details_color.ro";
connectAttr "PlayerMale_Details_color_place2d.n" "PlayerMale_Details_color.n";
connectAttr "PlayerMale_Details_color_place2d.vt1" "PlayerMale_Details_color.vt1"
		;
connectAttr "PlayerMale_Details_color_place2d.vt2" "PlayerMale_Details_color.vt2"
		;
connectAttr "PlayerMale_Details_color_place2d.vt3" "PlayerMale_Details_color.vt3"
		;
connectAttr "PlayerMale_Details_color_place2d.vc1" "PlayerMale_Details_color.vc1"
		;
connectAttr "PlayerMale_Details_color_place2d.o" "PlayerMale_Details_color.uv";
connectAttr "PlayerMale_Details_color_place2d.ofs" "PlayerMale_Details_color.fs"
		;
connectAttr "skeldarTexture_PlayerMale_Details.oc" "skeldarTexture_PlayerMale_DetailsSG.ss"
		;
connectAttr "DETALES_Trusy_DETALES_v2Shape.iog" "skeldarTexture_PlayerMale_DetailsSG.dsm"
		 -na;
connectAttr "skeldarTexture_PlayerMale_DetailsSG.msg" "materialInfo1.sg";
connectAttr ":defaultColorMgtGlobals.cme" "PlayerMale_Details_normal.cme";
connectAttr ":defaultColorMgtGlobals.cfe" "PlayerMale_Details_normal.cmcf";
connectAttr ":defaultColorMgtGlobals.cfp" "PlayerMale_Details_normal.cmcp";
connectAttr ":defaultColorMgtGlobals.wsn" "PlayerMale_Details_normal.ws";
connectAttr "PlayerMale_Details_normal_place2d.c" "PlayerMale_Details_normal.c";
connectAttr "PlayerMale_Details_normal_place2d.tf" "PlayerMale_Details_normal.tf"
		;
connectAttr "PlayerMale_Details_normal_place2d.rf" "PlayerMale_Details_normal.rf"
		;
connectAttr "PlayerMale_Details_normal_place2d.mu" "PlayerMale_Details_normal.mu"
		;
connectAttr "PlayerMale_Details_normal_place2d.mv" "PlayerMale_Details_normal.mv"
		;
connectAttr "PlayerMale_Details_normal_place2d.s" "PlayerMale_Details_normal.s";
connectAttr "PlayerMale_Details_normal_place2d.wu" "PlayerMale_Details_normal.wu"
		;
connectAttr "PlayerMale_Details_normal_place2d.wv" "PlayerMale_Details_normal.wv"
		;
connectAttr "PlayerMale_Details_normal_place2d.re" "PlayerMale_Details_normal.re"
		;
connectAttr "PlayerMale_Details_normal_place2d.of" "PlayerMale_Details_normal.of"
		;
connectAttr "PlayerMale_Details_normal_place2d.r" "PlayerMale_Details_normal.ro"
		;
connectAttr "PlayerMale_Details_normal_place2d.n" "PlayerMale_Details_normal.n";
connectAttr "PlayerMale_Details_normal_place2d.vt1" "PlayerMale_Details_normal.vt1"
		;
connectAttr "PlayerMale_Details_normal_place2d.vt2" "PlayerMale_Details_normal.vt2"
		;
connectAttr "PlayerMale_Details_normal_place2d.vt3" "PlayerMale_Details_normal.vt3"
		;
connectAttr "PlayerMale_Details_normal_place2d.vc1" "PlayerMale_Details_normal.vc1"
		;
connectAttr "PlayerMale_Details_normal_place2d.o" "PlayerMale_Details_normal.uv"
		;
connectAttr "PlayerMale_Details_normal_place2d.ofs" "PlayerMale_Details_normal.fs"
		;
connectAttr "PlayerMale_Details_normal.oa" "PlayerMale_Details_bump.bv";
connectAttr "Root.msg" "bindPose1.m[0]";
connectAttr "Hip.msg" "bindPose1.m[1]";
connectAttr "Spine1.msg" "bindPose1.m[2]";
connectAttr "Spine2.msg" "bindPose1.m[3]";
connectAttr "Spine3.msg" "bindPose1.m[4]";
connectAttr "Spine4.msg" "bindPose1.m[5]";
connectAttr "Neck.msg" "bindPose1.m[6]";
connectAttr "Head.msg" "bindPose1.m[7]";
connectAttr "Jaw.msg" "bindPose1.m[8]";
connectAttr "Right_Eye.msg" "bindPose1.m[9]";
connectAttr "Left_Eye.msg" "bindPose1.m[10]";
connectAttr "Right_Shoulder.msg" "bindPose1.m[11]";
connectAttr "Right_Arm.msg" "bindPose1.m[12]";
connectAttr "Right_ForeArm.msg" "bindPose1.m[13]";
connectAttr "Right_Hand.msg" "bindPose1.m[14]";
connectAttr "Right_Middle1.msg" "bindPose1.m[15]";
connectAttr "Right_Middle2.msg" "bindPose1.m[16]";
connectAttr "Right_Middle3.msg" "bindPose1.m[17]";
connectAttr "Right_Thumb1.msg" "bindPose1.m[18]";
connectAttr "Right_Thumb2.msg" "bindPose1.m[19]";
connectAttr "Right_Thumb3.msg" "bindPose1.m[20]";
connectAttr "Right_Ring1.msg" "bindPose1.m[21]";
connectAttr "Right_Ring2.msg" "bindPose1.m[22]";
connectAttr "Right_Ring3.msg" "bindPose1.m[23]";
connectAttr "Right_Pinky1.msg" "bindPose1.m[24]";
connectAttr "Right_Pinky2.msg" "bindPose1.m[25]";
connectAttr "Right_Pinky3.msg" "bindPose1.m[26]";
connectAttr "Right_Finger1.msg" "bindPose1.m[27]";
connectAttr "Right_Finger2.msg" "bindPose1.m[28]";
connectAttr "Right_Finger3.msg" "bindPose1.m[29]";
connectAttr "weapon_r.msg" "bindPose1.m[30]";
connectAttr "Left_Shoulder.msg" "bindPose1.m[31]";
connectAttr "Left_Arm.msg" "bindPose1.m[32]";
connectAttr "Left_ForeArm.msg" "bindPose1.m[33]";
connectAttr "Left_Hand.msg" "bindPose1.m[34]";
connectAttr "Left_Middle1.msg" "bindPose1.m[35]";
connectAttr "Left_Middle2.msg" "bindPose1.m[36]";
connectAttr "Left_Middle3.msg" "bindPose1.m[37]";
connectAttr "Left_Thumb1.msg" "bindPose1.m[38]";
connectAttr "Left_Thumb2.msg" "bindPose1.m[39]";
connectAttr "Left_Thumb3.msg" "bindPose1.m[40]";
connectAttr "Left_Ring1.msg" "bindPose1.m[41]";
connectAttr "Left_Ring2.msg" "bindPose1.m[42]";
connectAttr "Left_Ring3.msg" "bindPose1.m[43]";
connectAttr "Left_Pinky1.msg" "bindPose1.m[44]";
connectAttr "Left_Pinky2.msg" "bindPose1.m[45]";
connectAttr "Left_Pinky3.msg" "bindPose1.m[46]";
connectAttr "Left_Finger1.msg" "bindPose1.m[47]";
connectAttr "Left_Finger2.msg" "bindPose1.m[48]";
connectAttr "Left_Finger3.msg" "bindPose1.m[49]";
connectAttr "weapon_l.msg" "bindPose1.m[50]";
connectAttr "Right_Thigh.msg" "bindPose1.m[51]";
connectAttr "Right_Knee.msg" "bindPose1.m[52]";
connectAttr "Right_Ankle.msg" "bindPose1.m[53]";
connectAttr "Right_Toes.msg" "bindPose1.m[54]";
connectAttr "Left_Thigh.msg" "bindPose1.m[55]";
connectAttr "Left_Knee.msg" "bindPose1.m[56]";
connectAttr "Left_Ankle.msg" "bindPose1.m[57]";
connectAttr "Left_Toes.msg" "bindPose1.m[58]";
connectAttr "bindPose1.w" "bindPose1.p[0]";
connectAttr "bindPose1.m[0]" "bindPose1.p[1]";
connectAttr "bindPose1.m[1]" "bindPose1.p[2]";
connectAttr "bindPose1.m[2]" "bindPose1.p[3]";
connectAttr "bindPose1.m[3]" "bindPose1.p[4]";
connectAttr "bindPose1.m[4]" "bindPose1.p[5]";
connectAttr "bindPose1.m[5]" "bindPose1.p[6]";
connectAttr "bindPose1.m[6]" "bindPose1.p[7]";
connectAttr "bindPose1.m[7]" "bindPose1.p[8]";
connectAttr "bindPose1.m[7]" "bindPose1.p[9]";
connectAttr "bindPose1.m[7]" "bindPose1.p[10]";
connectAttr "bindPose1.m[5]" "bindPose1.p[11]";
connectAttr "bindPose1.m[11]" "bindPose1.p[12]";
connectAttr "bindPose1.m[12]" "bindPose1.p[13]";
connectAttr "bindPose1.m[13]" "bindPose1.p[14]";
connectAttr "bindPose1.m[14]" "bindPose1.p[15]";
connectAttr "bindPose1.m[15]" "bindPose1.p[16]";
connectAttr "bindPose1.m[16]" "bindPose1.p[17]";
connectAttr "bindPose1.m[14]" "bindPose1.p[18]";
connectAttr "bindPose1.m[18]" "bindPose1.p[19]";
connectAttr "bindPose1.m[19]" "bindPose1.p[20]";
connectAttr "bindPose1.m[14]" "bindPose1.p[21]";
connectAttr "bindPose1.m[21]" "bindPose1.p[22]";
connectAttr "bindPose1.m[22]" "bindPose1.p[23]";
connectAttr "bindPose1.m[14]" "bindPose1.p[24]";
connectAttr "bindPose1.m[24]" "bindPose1.p[25]";
connectAttr "bindPose1.m[25]" "bindPose1.p[26]";
connectAttr "bindPose1.m[14]" "bindPose1.p[27]";
connectAttr "bindPose1.m[27]" "bindPose1.p[28]";
connectAttr "bindPose1.m[28]" "bindPose1.p[29]";
connectAttr "bindPose1.m[14]" "bindPose1.p[30]";
connectAttr "bindPose1.m[5]" "bindPose1.p[31]";
connectAttr "bindPose1.m[31]" "bindPose1.p[32]";
connectAttr "bindPose1.m[32]" "bindPose1.p[33]";
connectAttr "bindPose1.m[33]" "bindPose1.p[34]";
connectAttr "bindPose1.m[34]" "bindPose1.p[35]";
connectAttr "bindPose1.m[35]" "bindPose1.p[36]";
connectAttr "bindPose1.m[36]" "bindPose1.p[37]";
connectAttr "bindPose1.m[34]" "bindPose1.p[38]";
connectAttr "bindPose1.m[38]" "bindPose1.p[39]";
connectAttr "bindPose1.m[39]" "bindPose1.p[40]";
connectAttr "bindPose1.m[34]" "bindPose1.p[41]";
connectAttr "bindPose1.m[41]" "bindPose1.p[42]";
connectAttr "bindPose1.m[42]" "bindPose1.p[43]";
connectAttr "bindPose1.m[34]" "bindPose1.p[44]";
connectAttr "bindPose1.m[44]" "bindPose1.p[45]";
connectAttr "bindPose1.m[45]" "bindPose1.p[46]";
connectAttr "bindPose1.m[34]" "bindPose1.p[47]";
connectAttr "bindPose1.m[47]" "bindPose1.p[48]";
connectAttr "bindPose1.m[48]" "bindPose1.p[49]";
connectAttr "bindPose1.m[34]" "bindPose1.p[50]";
connectAttr "bindPose1.m[1]" "bindPose1.p[51]";
connectAttr "bindPose1.m[51]" "bindPose1.p[52]";
connectAttr "bindPose1.m[52]" "bindPose1.p[53]";
connectAttr "bindPose1.m[53]" "bindPose1.p[54]";
connectAttr "bindPose1.m[1]" "bindPose1.p[55]";
connectAttr "bindPose1.m[55]" "bindPose1.p[56]";
connectAttr "bindPose1.m[56]" "bindPose1.p[57]";
connectAttr "bindPose1.m[57]" "bindPose1.p[58]";
connectAttr "Root.bps" "bindPose1.wm[0]";
connectAttr "Hip.bps" "bindPose1.wm[1]";
connectAttr "Spine1.bps" "bindPose1.wm[2]";
connectAttr "Spine2.bps" "bindPose1.wm[3]";
connectAttr "Spine3.bps" "bindPose1.wm[4]";
connectAttr "Spine4.bps" "bindPose1.wm[5]";
connectAttr "Neck.bps" "bindPose1.wm[6]";
connectAttr "Head.bps" "bindPose1.wm[7]";
connectAttr "Jaw.bps" "bindPose1.wm[8]";
connectAttr "Right_Eye.bps" "bindPose1.wm[9]";
connectAttr "Left_Eye.bps" "bindPose1.wm[10]";
connectAttr "Right_Shoulder.bps" "bindPose1.wm[11]";
connectAttr "Right_Arm.bps" "bindPose1.wm[12]";
connectAttr "Right_ForeArm.bps" "bindPose1.wm[13]";
connectAttr "Right_Hand.bps" "bindPose1.wm[14]";
connectAttr "Right_Middle1.bps" "bindPose1.wm[15]";
connectAttr "Right_Middle2.bps" "bindPose1.wm[16]";
connectAttr "Right_Middle3.bps" "bindPose1.wm[17]";
connectAttr "Right_Thumb1.bps" "bindPose1.wm[18]";
connectAttr "Right_Thumb2.bps" "bindPose1.wm[19]";
connectAttr "Right_Thumb3.bps" "bindPose1.wm[20]";
connectAttr "Right_Ring1.bps" "bindPose1.wm[21]";
connectAttr "Right_Ring2.bps" "bindPose1.wm[22]";
connectAttr "Right_Ring3.bps" "bindPose1.wm[23]";
connectAttr "Right_Pinky1.bps" "bindPose1.wm[24]";
connectAttr "Right_Pinky2.bps" "bindPose1.wm[25]";
connectAttr "Right_Pinky3.bps" "bindPose1.wm[26]";
connectAttr "Right_Finger1.bps" "bindPose1.wm[27]";
connectAttr "Right_Finger2.bps" "bindPose1.wm[28]";
connectAttr "Right_Finger3.bps" "bindPose1.wm[29]";
connectAttr "weapon_r.bps" "bindPose1.wm[30]";
connectAttr "Left_Shoulder.bps" "bindPose1.wm[31]";
connectAttr "Left_Arm.bps" "bindPose1.wm[32]";
connectAttr "Left_ForeArm.bps" "bindPose1.wm[33]";
connectAttr "Left_Hand.bps" "bindPose1.wm[34]";
connectAttr "Left_Middle1.bps" "bindPose1.wm[35]";
connectAttr "Left_Middle2.bps" "bindPose1.wm[36]";
connectAttr "Left_Middle3.bps" "bindPose1.wm[37]";
connectAttr "Left_Thumb1.bps" "bindPose1.wm[38]";
connectAttr "Left_Thumb2.bps" "bindPose1.wm[39]";
connectAttr "Left_Thumb3.bps" "bindPose1.wm[40]";
connectAttr "Left_Ring1.bps" "bindPose1.wm[41]";
connectAttr "Left_Ring2.bps" "bindPose1.wm[42]";
connectAttr "Left_Ring3.bps" "bindPose1.wm[43]";
connectAttr "Left_Pinky1.bps" "bindPose1.wm[44]";
connectAttr "Left_Pinky2.bps" "bindPose1.wm[45]";
connectAttr "Left_Pinky3.bps" "bindPose1.wm[46]";
connectAttr "Left_Finger1.bps" "bindPose1.wm[47]";
connectAttr "Left_Finger2.bps" "bindPose1.wm[48]";
connectAttr "Left_Finger3.bps" "bindPose1.wm[49]";
connectAttr "weapon_l.bps" "bindPose1.wm[50]";
connectAttr "Right_Thigh.bps" "bindPose1.wm[51]";
connectAttr "Right_Knee.bps" "bindPose1.wm[52]";
connectAttr "Right_Ankle.bps" "bindPose1.wm[53]";
connectAttr "Right_Toes.bps" "bindPose1.wm[54]";
connectAttr "Left_Thigh.bps" "bindPose1.wm[55]";
connectAttr "Left_Knee.bps" "bindPose1.wm[56]";
connectAttr "Left_Ankle.bps" "bindPose1.wm[57]";
connectAttr "Left_Toes.bps" "bindPose1.wm[58]";
connectAttr "skeldarTexture_PlayerMale_DetailsSG.pa" ":renderPartition.st" -na;
connectAttr "skeldarTexture_PlayerMale_Details.msg" ":defaultShaderList1.s" -na;
connectAttr "PlayerMale_Details_color_place2d.msg" ":defaultRenderUtilityList1.u"
		 -na;
connectAttr "PlayerMale_Details_normal_place2d.msg" ":defaultRenderUtilityList1.u"
		 -na;
connectAttr "PlayerMale_Details_bump.msg" ":defaultRenderUtilityList1.u" -na;
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
connectAttr "PlayerMale_Details_color.msg" ":defaultTextureList1.tx" -na;
connectAttr "PlayerMale_Details_normal.msg" ":defaultTextureList1.tx" -na;
dataStructure -fmt "raw" -as "name=externalContentTable:string=node:string=key:string=upath:uint32=upathcrc:string=rpath:string=roles";
applyMetadata -fmt "raw" -v "channel\nname externalContentTable\nstream\nname v1.0\nindexType numeric\nstructure externalContentTable\n0\n\"PlayerMale_Details_color\" \"fileTextureName\" \"PlayerMale/PlayerMale_Details_Color.jpg\" 163998724 \"\" \"sourceImages\"\n1\n\"PlayerMale_Details_normal\" \"fileTextureName\" \"PlayerMale/PlayerMale_Details_Normal.jpg\" 2866132677 \"\" \"sourceImages\"\nendStream\nendChannel\nendAssociations\n" 
		-scn;
// End of PlayerMale_Pants.ma
