//Maya ASCII 2027 scene
//Name: PlayerMale_Skirt.ma
//Last modified: Wed, Dec 09, 2026 02:54:59 PM
//Codeset: 1252
requires maya "2027";
currentUnit -l centimeter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2027";
fileInfo "version" "2027";
fileInfo "cutIdentifier" "202607171511-52c21617ee";
fileInfo "osv" "Windows 11 Pro v2009 (Build: 26300)";
fileInfo "UUID" "5F9DCB24-4D42-2088-FB02-A68A048C8C81";
createNode transform -s -n "persp";
	rename -uid "06BBBD0C-4FF3-30CE-E48B-A2A1A747B6F3";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 28 21 28 ;
	setAttr ".r" -type "double3" -27.938352729602379 44.999999999999972 -5.172681101354183e-14 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "F181BF91-4F37-988A-4852-A881FFE3AC30";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 44.82186966202994;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "8F5B72FA-4DDE-1B18-EBA0-20A29DD3AC95";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "59B785EF-4A6F-C68B-EA64-90947E1C54A1";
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
	rename -uid "805D97AC-433E-E1BB-CEBF-7BBCC198097A";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "F4C9FA49-4364-A320-41E8-00AEEBC0655B";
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
	rename -uid "AB0FB708-4D26-31F1-CB11-CB985D95CC42";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "04CADE33-4F94-539B-C000-44A61D7012BF";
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
	rename -uid "3FEEB999-4512-8E45-CD71-0FA6E89CE5DF";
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
	rename -uid "3040C5A5-4D36-D859-D6BD-DAA0C4DF005C";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 0 112.07405090332031 -8.3266726846886741e-15 ;
	setAttr ".r" -type "double3" 2.8249000307521015e-30 -1.6949400184512609e-29 -3.1805546814635168e-15 ;
	setAttr ".jo" -type "double3" 90.000000000000014 -15.862197751214637 89.999999999999758 ;
	setAttr ".pa" -type "double3" 2.8249000307521015e-30 -1.6949400184512609e-29 -3.1805546814635168e-15 ;
	setAttr ".bps" -type "matrix" 4.1078251911130792e-15 0.9619218513014629 0.27332462748308345 0
		 -9.9920072216264108e-16 -0.27332462748308362 0.9619218513014629 0 1 -4.2188474935755956e-15 -2.2204460492503131e-16 0
		 0 112.07405090332031 -8.3266726846886741e-15 1;
	setAttr -k on ".liw";
createNode joint -n "Spine1" -p "Hip";
	rename -uid "59BD292F-477D-7F13-558D-D9A3238FBFDD";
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
		 1 -4.2188474935755956e-15 -2.2204460492503131e-16 0 4.4397677284375945e-14 122.0448006844704 2.8331318869330886 1;
	setAttr -k on ".liw";
createNode joint -n "Spine2" -p "Spine1";
	rename -uid "4EA8724A-4612-D10D-AD65-C1B5B907E8D3";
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
		 8.4469551433487427e-14 131.32256762744831 2.8331318869330926 1;
	setAttr -k on ".liw";
createNode joint -n "Spine3" -p "Spine2";
	rename -uid "1D87558B-4635-E734-ECED-8B8E4F7ED3B0";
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
		 1.2396278523876531e-13 140.67115621330188 2.833131886933105 1;
	setAttr -k on ".liw";
createNode joint -n "Spine4" -p "Spine3";
	rename -uid "9FE195EC-40B9-150C-14F1-8FA87F284945";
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
		 1.6502872640277556e-13 150.25676423117648 2.0285827848796303 1;
	setAttr -k on ".liw";
createNode joint -n "Neck" -p "Spine4";
	rename -uid "A3C4F43E-4C18-ED81-E99F-41BA594CF64B";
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
		 2.4576149471976669e-13 171.52942360996394 -1.1561597937942447 1;
	setAttr -k on ".liw";
createNode joint -n "Head" -p "Neck";
	rename -uid "38E5EC41-425A-4512-483B-728C7FA961D6";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 9.3797796964645386 -1.3877787807814457e-15 2.0083536645564911e-16 ;
	setAttr ".ro" 5;
	setAttr ".jo" -type "double3" 0 0 85.229983168946731 ;
	setAttr ".bps" -type "matrix" 5.1235215507006045e-16 0.083156362184657606 0.99653651183898639 0
		 -4.1964419635101151e-15 -0.99653651183898673 0.083156362184657717 0 1 -4.2188474935755956e-15 -2.2204460492503131e-16 0
		 2.855873311430688e-13 180.90920330642848 -1.1561597937942441 1;
	setAttr -k on ".liw";
createNode joint -n "Jaw" -p "Head";
	rename -uid "A8B70E3C-48FD-3DB6-20ED-96B78D6C5F17";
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
		 2.8613375526064045e-13 181.45547092187707 5.3902500024989148 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Eye" -p "Head";
	rename -uid "4CD629D1-4F2C-50EE-1950-1A9640D60F34";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 8.008074164390564 -7.1245956420898438 -3.3178648352622986 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 1.0000000000000002 1 0.99999999999999978 ;
	setAttr ".bps" -type "matrix" 5.1235215507006055e-16 0.08315636218465762 0.99653651183898662 0
		 -4.1964419635101151e-15 -0.99653651183898673 0.083156362184657717 0 0.99999999999999978 -4.2188474935755949e-15 -2.2204460492503126e-16 0
		 -3.3178648352619788 188.67504531147563 6.2317230449025782 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Eye" -p "Head";
	rename -uid "6C0EC71B-4AA8-1394-1F57-ECBFEECE318C";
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
		 3.3178600668910363 188.67500437548074 6.2317198815237402 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Shoulder" -p "Spine4";
	rename -uid "57F8EB30-4FD8-FFDA-5069-ED89F7D6B664";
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
		 -9.111562967300193 163.97385680064829 -0.87542821497643208 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Arm" -p "Right_Shoulder";
	rename -uid "A3C48262-4358-9B53-48A5-468D2C7F332D";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 9.5387363433837979 5.9674487573602164e-15 -4.4408920985006262e-13 ;
	setAttr ".r" -type "double3" 6.695491944547296 -0.17120175681422445 0.0035043718944095725 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 1 0.99999999999999933 0.99999999999999944 ;
	setAttr ".jo" -type "double3" 1.5423155984619994 21.394028932165156 4.2214397559666059 ;
	setAttr ".pa" -type "double3" 7.0162376037035967 0.08333356203740136 -1.2179918768009927 ;
	setAttr ".bps" -type "matrix" -0.7433172214437751 -0.66544811593613784 0.068251837353661346 0
		 -0.02739938307466654 0.13223133413993596 0.99084012236016117 0 -0.66837772412927787 0.73463846841056235 -0.11652269572554998 0
		 -18.042722854668732 160.62395022063001 -0.87542821497644774 1;
	setAttr -k on ".liw";
createNode joint -n "Right_ForeArm" -p "Right_Arm";
	rename -uid "F0D00E95-4C9D-775A-A24A-888BD2648BB0";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 24.421575069427508 -4.4408920985006262e-15 0 ;
	setAttr ".r" -type "double3" -2.3472807179913411 1.8335064707377644 0.15546047352643921 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999967 0.99999999999999978 1 ;
	setAttr ".jo" -type "double3" -0.41931151513845683 -1.3924417682059504 12.830589844483958 ;
	setAttr ".pa" -type "double3" -2.025582216694461 2.0879732373890683 74.590150950369164 ;
	setAttr ".bps" -type "matrix" -0.72545015303253058 -0.62485018194639153 0.28859023820399565 0
		 0.17155437193987014 0.24190369275809578 0.95501397942559629 0 -0.66655170312091649 0.74232395458556921 -0.068293290410168128 0
		 -36.195700178556152 144.37265910248652 0.79138915458234493 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Hand" -p "Right_ForeArm";
	rename -uid "3B1E87C2-4391-9ED2-BC25-B8846820B111";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 23.316671848297091 0 3.5527136788005009e-14 ;
	setAttr ".r" -type "double3" -3.7089833274738639 1.6910856343987049 -0.82485365072062977 ;
	setAttr ".ro" 1;
	setAttr ".s" -type "double3" 1.0000000000000004 0.99999999999999944 1 ;
	setAttr ".jo" -type "double3" 8.9592232868911168 9.1840009337673507 27.892166275727234 ;
	setAttr ".pa" -type "double3" -3.708983327473891 1.6910856343986789 -0.82485365072058869 ;
	setAttr ".bps" -type "matrix" -0.42986037576204689 -0.5778825986236773 0.69373752929884014 0
		 0.41404987425569506 0.55662775818899035 0.7202279086805381 0 -0.80236074117478795 0.59683937623237049 -1.7319479184152442e-14 0
		 -53.110783339112601 129.8032324556938 7.5203530374067995 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Middle1" -p "Right_Hand";
	rename -uid "D00F7B86-4748-EE67-0E3E-B89833B86F6D";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 12.008503675460833 -6.4407342672348022 4.2931666970252991 ;
	setAttr ".r" -type "double3" -8.3489560388417256e-15 -1.7493050748049347e-14 1.7393658414253609e-14 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999967 0.99999999999999989 ;
	setAttr ".jo" -type "double3" -1.2597778971058546 -6.381878160596222 -32.735821689918183 ;
	setAttr ".bps" -type "matrix" -0.67104899388183514 -0.715885668942291 0.19287549562664805 0
		 0.13190566860394781 0.14071905131633966 0.98122323820156998 0 -0.72958491102840251 0.68389023797659076 -1.874148774275222e-14 0
		 -64.38421686786117 121.84096660338876 11.212306136139365 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Middle2" -p "Right_Middle1";
	rename -uid "4C8E439E-4590-E646-97F4-6BB9C752AD96";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 4.7029232978820756 -1.1102230246251565e-14 -1.7763568394002505e-14 ;
	setAttr ".r" -type "double3" 7.7526020360673188e-15 9.5416640443905535e-15 1.8729242899633795e-14 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999967 0.99999999999999956 0.99999999999999989 ;
	setAttr ".jo" -type "double3" 0.70201473083455068 3.4853750000046362 0.27474716025974738 ;
	setAttr ".bps" -type "matrix" -0.62481452968480944 -0.75545604192955085 0.19721301226563834 0
		 0.1256900243656538 0.15197035889227933 0.98036066209998107 0 -0.77058991770572216 0.63733129432838032 -5.587439457941712e-15 0
		 -67.54010881520837 118.47421121230016 12.119384798112469 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Middle3" -p "Right_Middle2";
	rename -uid "6169EC0B-44E8-B6CB-DB18-97A5EB4CE502";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 3.1936374306678861 4.4408920985006262e-15 0 ;
	setAttr ".r" -type "double3" -1.6527413288305057e-15 -6.2724676940698996e-16 1.7493050748049341e-14 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999956 0.99999999999999978 1 ;
	setAttr ".pa" -type "double3" -4.8332959696693708e-15 -2.6071684019166918e-14 4.770832022195272e-15 ;
	setAttr ".bps" -type "matrix" -0.62481452968480944 -0.75545604192955085 0.19721301226563834 0
		 0.12569002436565382 0.15197035889227936 0.98036066209998129 0 -0.77058991770572238 0.63733129432838043 -5.5874394579417136e-15 0
		 -69.535539884434925 116.06155851956974 12.749211655898781 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Thumb1" -p "Right_Hand";
	rename -uid "96B71327-41EE-C067-BE9D-5CB76D2778B4";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 9.0063190460205256 0 -3.5527136788005009e-14 ;
	setAttr ".r" -type "double3" -9.541664044390555e-15 -1.5902773407317587e-14 -6.7586786981099775e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 1 0.99999999999999978 0.99999999999999978 ;
	setAttr ".jo" -type "double3" 9.8539899374147417 14.489147164570461 -9.1561430910875323 ;
	setAttr ".bps" -type "matrix" -0.27392822993485205 -0.78745788493303437 0.55215342460366157 0
		 0.1814114141578754 0.5215010096968089 0.83374252362371992 0 -0.94448569266982452 0.32855254730712607 -1.3828956723732194e-14 0
		 -56.982243028467835 124.59863740134553 13.768374560470166 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Thumb2" -p "Right_Thumb1";
	rename -uid "CD23CAF0-4C66-406C-2304-FC9D6675A016";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 4.1621896624565125 -1.7763568394002505e-14 -1.7763568394002505e-14 ;
	setAttr ".r" -type "double3" -3.0215269473903427e-14 -2.7829853462805765e-14 -1.4747337526942181e-14 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999989 0.99999999999999989 ;
	setAttr ".jo" -type "double3" -1.01355541225684 -1.9483930458333067 -6.0244215907389096 ;
	setAttr ".bps" -type "matrix" -0.3233983168733327 -0.82618675598704738 0.46133390605405844 0
		 0.16815840500123946 0.4295948366804867 0.88722659288645411 0 -0.93120152462876393 0.36450476063978282 -1.3693899052030857e-14 0
		 -58.122384275357675 121.32108833305736 16.066541836445474 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Thumb3" -p "Right_Thumb2";
	rename -uid "CEC9B039-415E-A478-B52C-6A987845A624";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 3.3067071437835782 -1.7763568394002505e-14 1.7763568394002505e-14 ;
	setAttr ".r" -type "double3" -8.8407156534963473e-15 -1.4053508571944897e-14 -1.9083328088781107e-14 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 1.0000000000000004 0.99999999999999989 1 ;
	setAttr ".pa" -type "double3" 9.1829820097769539e-15 1.4435475602937128e-14 -2.3136208965283084e-30 ;
	setAttr ".bps" -type "matrix" -0.32339831687333292 -0.82618675598704794 0.46133390605405877 0
		 0.16815840500123946 0.4295948366804867 0.88722659288645411 0 -0.93120152462876415 0.36450476063978288 -1.3693899052030861e-14 0
		 -59.191767800050329 118.58913068493561 17.592037959263994 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Ring1" -p "Right_Hand";
	rename -uid "F26E18E6-4650-9007-C8C4-A583D8FF6F47";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 9.9627298116684102 -8.5646259784698486 4.2931666970252813 ;
	setAttr ".r" -type "double3" 7.8395703281385908e-15 -1.1131941385122306e-14 2.8202574714539786e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 1 0.99999999999999989 1.0000000000000002 ;
	setAttr ".jo" -type "double3" -0.071981755165121022 -8.1594852040425572 -43.419545459111795 ;
	setAttr ".bps" -type "matrix" -0.70465259724215268 -0.70949837785503655 0.0087617932502719719 0
		 0.0061742573706830527 0.0062167167283929091 0.99996161475280632 0 -0.70952561317108875 0.70467964654457782 -2.1682174386848621e-14 0
		 -64.384216842016755 121.84096663813258 8.263389944921121 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Ring2" -p "Right_Ring1";
	rename -uid "C039576B-44AA-8565-3179-37A837CFC396";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 5.3308868408203214 1.5543122344752192e-14 -1.7763568394002505e-14 ;
	setAttr ".r" -type "double3" -1.7287878133223551e-14 -2.5313985013601237e-14 2.2672652334444436e-14 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999956 1.0000000000000002 ;
	setAttr ".jo" -type "double3" 4.9305707106940387e-05 -0.047969577146761172 -0.11778330897602181 ;
	setAttr ".bps" -type "matrix" -0.70525758779736236 -0.70891943298051929 0.0067061461976852905 0
		 0.0047250763162947828 0.0047587910814396155 0.99997751352780351 0 -0.70893540503211649 0.70527341609479544 -6.4750959903356166e-06 0
		 -68.140640100004802 118.05871107204179 8.310098073260999 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Ring3" -p "Right_Ring2";
	rename -uid "C1917453-4504-F1BC-8D39-E880EDBFECE3";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 2.6310154795646534 -4.7739590058881731e-14 1.7763568394002505e-14 ;
	setAttr ".r" -type "double3" -1.3423788831981578e-16 -2.4552224580819933e-14 2.2810540606121154e-14 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 1 0.99999999999999944 1.0000000000000002 ;
	setAttr ".bps" -type "matrix" -0.70525758779736247 -0.7089194329805194 0.0067061461976852922 0
		 0.004725076316294782 0.0047587910814396147 0.9999775135278034 0 -0.70893540503211649 0.70527341609479544 -6.4750959903356166e-06 0
		 -69.9961837305801 116.19353307010586 8.3277420477152848 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Pinky1" -p "Right_Hand";
	rename -uid "823A9869-4549-E3E5-6D60-04A7E2C29373";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 8.1208348274231223 -10.422719717025757 4.3086183071136297 ;
	setAttr ".r" -type "double3" 1.6523975493540945e-15 -2.6537753123461219e-14 4.9142908789824793e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 1 0.99999999999999967 1.0000000000000002 ;
	setAttr ".jo" -type "double3" -0.087473350590879767 0.62999409614431623 -51.831721179700196 ;
	setAttr ".bps" -type "matrix" -0.58230996609166186 -0.80125059558455425 -0.13752303976325356 0
		 -0.080849219973971626 -0.11124742736497635 0.99049856816366733 0 -0.80893665204385967 0.58789581813453307 -7.4565090849414258e-15 0
		 -64.374200416102042 121.8803212751497 5.6473473018703437 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Pinky2" -p "Right_Pinky1";
	rename -uid "68F19DF9-4E8C-6E6E-B580-018C7E95CA3A";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 3.1625097990035922 -8.8817841970012523e-15 0 ;
	setAttr ".r" -type "double3" 1.8288189418415233e-14 -1.9083328088781091e-14 2.6463208873114423e-14 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999967 0.99999999999999967 0.99999999999999989 ;
	setAttr ".jo" -type "double3" 1.3345258683520917 -6.6660516113494941 -3.4431804162916499 ;
	setAttr ".bps" -type "matrix" -0.66640958678826845 -0.71951674942342858 -0.19543262249643045 0
		 -0.13279891739615182 -0.14338185894401789 0.98071713050408604 0 -0.73366389455601466 0.67951253838682102 -1.2806020178880819e-14 0
		 -66.215761389924367 119.34635841515608 5.2124293410302851 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Pinky3" -p "Right_Pinky2";
	rename -uid "A2BCFA64-467E-BB70-6B3A-5AA7709D6516";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 1.9695955514907926 -5.5511151231257827e-16 1.7763568394002505e-14 ;
	setAttr ".r" -type "double3" 5.4801848125661872e-15 -2.8829291358322008e-14 2.8624992133171654e-14 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999967 0.99999999999999956 1 ;
	setAttr ".pa" -type "double3" -7.6662993164501483e-17 3.9575359489275152e-15 3.1805546814635176e-15 ;
	setAttr ".bps" -type "matrix" -0.66640958678826845 -0.71951674942342858 -0.19543262249643045 0
		 -0.13279891739615182 -0.14338185894401789 0.98071713050408604 0 -0.73366389455601477 0.67951253838682113 -1.2806020178880822e-14 0
		 -67.528318747533376 117.92920142626859 4.8275061171451359 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Finger1" -p "Right_Hand";
	rename -uid "10572D81-4123-0B83-D7F5-81BF5FD27011";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 13.401539325714129 -3.6557117104530334 3.4102791547775269 ;
	setAttr ".r" -type "double3" -5.7647553601526243e-15 -1.1927080055488187e-14 3.1308585145656481e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999967 0.99999999999999956 1.0000000000000002 ;
	setAttr ".jo" -type "double3" -1.6739327525117822 -5.2326342510202979 -26.159225104275048 ;
	setAttr ".bps" -type "matrix" -0.63917830612495807 -0.70647447166802302 0.3038830595156905 0
		 0.20387693405248267 0.22534220559401741 0.95270933979854699 0 -0.74154250636129349 0.67090588852640987 -2.2097167755310554e-14 0
		 -63.1214951537223 122.05923435413368 14.184558218070364 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Finger2" -p "Right_Finger1";
	rename -uid "59EBCB52-42DA-C173-E549-12B0F11843FD";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 3.9365431666374295 -8.8817841970012523e-15 -1.7763568394002505e-14 ;
	setAttr ".r" -type "double3" 3.8763010180336602e-15 -1.9878466759146968e-15 6.5164098844828683e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 1.0000000000000002 0.99999999999999956 1.0000000000000002 ;
	setAttr ".jo" -type "double3" 0.53620045753726175 1.7739068790155521 -0.86943985020631309 ;
	setAttr ".bps" -type "matrix" -0.61893570920874208 -0.7302405823867204 0.28925296835430392 0
		 0.18702375268175225 0.22065673711584405 0.95725269406684044 0 -0.76285038100475944 0.64657505071019694 -9.2694737282225887e-15 0
		 -65.637648146961382 119.27816710028512 15.380806999463722 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Finger3" -p "Right_Finger2";
	rename -uid "9E05A679-4DA5-77A0-8F9C-CFA58C897AAA";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 3.2554435729980469 8.8817841970012523e-15 7.1054273576010019e-14 ;
	setAttr ".r" -type "double3" -7.7223475602545642e-16 -1.0915140183981344e-15 9.5416640443905487e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 1 0.99999999999999956 1.0000000000000007 ;
	setAttr ".pa" -type "double3" 3.0445946443978609e-15 -9.1998452871956277e-16 3.1805546814635168e-15 ;
	setAttr ".bps" -type "matrix" -0.61893570920874197 -0.73024058238672029 0.28925296835430386 0
		 0.18702375268175225 0.22065673711584405 0.95725269406684044 0 -0.76285038100475977 0.64657505071019727 -9.2694737282225935e-15 0
		 -67.65255842360402 116.90091008961197 16.322453716263357 1;
	setAttr -k on ".liw";
createNode joint -n "weapon_r" -p "Right_Hand";
	rename -uid "D9D3CAC1-477C-51D0-65EE-B5AD6E4A1D0D";
	setAttr ".t" -type "double3" 9.994679862900675 -3.852754600389062 -0.15662266085003296 ;
	setAttr ".s" -type "double3" 1.0000000232459021 1.0000000650859069 0.99999968520379745 ;
	setAttr ".jo" -type "double3" 104.93917901448675 13.821617352041562 154.20112050490025 ;
	setAttr ".bps" -type "matrix" 0.74247482898129791 0.59787074888622271 -0.30212868524392839 0
		 -0.57399374803692937 0.80033753580510858 0.17317949118686851 0 0.34534374031401083 0.044838545254913709 0.93740416912506097 0
		 -58.876664864185187 121.78945215683655 11.679176163130851 1;
createNode joint -n "Left_Shoulder" -p "Spine4";
	rename -uid "BE8CC5BB-4381-807D-628F-638FCAF5E1B1";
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
		 9.1115599870683983 163.97400388729085 -0.87542801124502878 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Arm" -p "Left_Shoulder";
	rename -uid "A1FDD9E2-4EF7-BA31-D8C5-ADBCECC3D08A";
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
		 18.04270009717974 160.62400384599039 -0.87542801124502689 1;
	setAttr -k on ".liw";
createNode joint -n "Left_ForeArm" -p "Left_Arm";
	rename -uid "4716AE28-4E2E-8DE4-73CB-439F235A3B7C";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -24.421572685241593 -3.49637057084351e-07 -3.0027522317510602e-05 ;
	setAttr ".r" -type "double3" -2.498623148142622 1.8676797617117313 0.1607807465707817 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999867 0.99999999999999911 0.99999999999999878 ;
	setAttr ".jo" -type "double3" -0.41931151514262799 -1.3924417682060379 12.830589844483946 ;
	setAttr ".pa" -type "double3" -2.4986231481426868 1.8676797617116836 49.822088993352466 ;
	setAttr ".bps" -type "matrix" -0.72524091246846289 0.62508172642029902 -0.28861471580175441 0
		 0.17336220170386688 -0.23989465146608022 -0.95519427511807986 0 -0.66631161321283949 -0.74278085024681728 0.06561587158848689 0
		 36.20058087937791 144.37813520219899 0.79080424435227303 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Hand" -p "Left_ForeArm";
	rename -uid "87924BD2-4042-5DD5-85A1-509E09276C56";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -23.316864967346199 5.421487458523444e-05 0.00021865778764507127 ;
	setAttr ".r" -type "double3" -3.5806037019552925 1.6048882439981091 -0.79640330709603802 ;
	setAttr ".ro" 1;
	setAttr ".s" -type "double3" 1 0.99999999999999944 0.999999999999999 ;
	setAttr ".jo" -type "double3" 8.9592232868951385 9.1840009337652457 27.892166275727906 ;
	setAttr ".pa" -type "double3" -2.0233012153448522 2.2366651166428726 43.168596262574454 ;
	setAttr ".bps" -type "matrix" -0.42986037576206826 0.57788259862366931 -0.69373752929883281 0
		 0.41404987425572737 -0.55662775818895793 -0.72022790868054443 0 -0.80236074117475886 -0.59683937623240824 4.163336342344337e-17 0
		 53.110789008786796 129.80301357302537 7.5203571619742648 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Middle1" -p "Left_Hand";
	rename -uid "2116EAA1-4E86-F55C-ED6A-F2A4FAD62ABA";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -12.008326053619388 6.4405816793441684 -4.2932984232902882 ;
	setAttr ".r" -type "double3" -2.6637145457256964e-14 -6.2815954958904455e-14 -8.9950062085140362e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999889 0.99999999999999967 0.99999999999999911 ;
	setAttr ".jo" -type "double3" -1.2597778971058518 -6.3818781605962327 -32.735821689918176 ;
	setAttr ".bps" -type "matrix" -0.67104899388186701 0.71588566894226202 -0.19287549562664064 0
		 0.13190566860396274 -0.14071905131631593 -0.98122323820157109 0 -0.72958491102836953 -0.6838902379766254 6.0341577205780454e-16 0
		 64.384188697930881 121.84101391936943 11.212296935826704 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Middle2" -p "Left_Middle1";
	rename -uid "A97066EE-4C28-C003-7CC3-CBA89759FBBA";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -4.7031080722808838 1.4545956905642754e-05 0.00016141055308338537 ;
	setAttr ".r" -type "double3" -2.9420130803537521e-14 -7.1164910997746183e-14 1.4846729860737531e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.999999999999999 0.99999999999999989 0.99999999999999911 ;
	setAttr ".jo" -type "double3" 0.70201473083560084 3.485375000004638 0.27474716025972729 ;
	setAttr ".bps" -type "matrix" -0.62481452968484319 0.75545604192952454 -0.19721301226562954 0
		 0.12569002436565496 -0.1519703588922674 -0.98036066209998296 0 -0.77058991770569363 -0.63733129432841407 5.9209166317584757e-15 0
		 67.540088793942815 118.47401381694206 12.119396963422595 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Middle3" -p "Left_Middle2";
	rename -uid "E2275D33-4C9B-AEED-600A-888D47A6F2CB";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -3.1931820511817932 -6.419571946025826e-05 -0.00046909884984458472 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999944 0.99999999999999978 0.99999999999999889 ;
	setAttr ".jo" -type "double3" 8.5377364625159387e-07 3.5915805296501599e-31 -4.8205377861868109e-23 ;
	setAttr ".bps" -type "matrix" -0.62481452968484341 0.75545604192952487 -0.19721301226562962 0
		 0.12569002436565496 -0.1519703588922674 -0.98036066209998296 0 -0.77058991770569341 -0.63733129432841396 5.9209166317584741e-15 0
		 69.535588749532607 116.06201387061952 12.749196949406732 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Thumb1" -p "Left_Hand";
	rename -uid "AF952BE4-43EC-8068-B126-12AC01EB5544";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -9.0060055255889928 -0.00032784075301606208 -0.00038749552913941443 ;
	setAttr ".r" -type "double3" -3.9756933518293974e-14 -4.9298597562684496e-14 -1.311978806103704e-14 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999967 1 0.99999999999999845 ;
	setAttr ".jo" -type "double3" 9.8539899374147097 14.489147164570468 -9.1561430910875323 ;
	setAttr ".bps" -type "matrix" -0.27392822993488458 0.78745788493303115 -0.55215342460364936 0
		 0.18141141415790757 -0.52150100969678548 -0.83374252362372769 0 -0.94448569266980786 -0.32855254730717098 -3.4886352121868895e-16 0
		 56.982289096909142 124.59901345453217 13.768397304207934 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Thumb2" -p "Left_Thumb1";
	rename -uid "C8CE82D6-4087-B5CE-AB6E-1B9CE82E17BF";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -4.1624963283538907 0.00028376953196129762 0.00018711185475694947 ;
	setAttr ".r" -type "double3" -2.5842006786891074e-14 -5.2876721579330968e-14 -3.5097917871619126e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999989 0.99999999999999889 ;
	setAttr ".jo" -type "double3" -1.0135554122578212 -1.9483930458332801 -6.0244215907388572 ;
	setAttr ".bps" -type "matrix" -0.3233983168733674 0.82618675598704017 -0.461333906054047 0
		 0.1681584050012839 -0.42959483668045745 -0.88722659288645966 0 -0.93120152462874317 -0.36450476063983411 -1.6394799428381591e-14 0
		 58.122389102807922 121.32101343759116 16.066497316082945 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Thumb3" -p "Left_Thumb2";
	rename -uid "24946AE4-4246-26FB-F28D-BB9CA06BF9F7";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -3.3067491650581537 1.7524671438451378e-05 9.562997504986015e-08 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 1 0.99999999999999967 0.99999999999999911 ;
	setAttr ".jo" -type "double3" 8.5377364625159366e-07 -1.0426670785699069e-21 3.6165564432246487e-22 ;
	setAttr ".bps" -type "matrix" -0.32339831687336745 0.82618675598704039 -0.46133390605404712 0
		 0.16815840500128387 -0.42959483668045739 -0.88722659288645955 0 -0.93120152462874339 -0.36450476063983417 -1.6394799428381594e-14 0
		 59.191789074980164 118.58901350868297 17.591997276385648 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Ring1" -p "Left_Hand";
	rename -uid "766E605F-4FA2-A088-397D-839A36298FBD";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -9.9625569581985509 8.5644692182540894 -4.2932984232902882 ;
	setAttr ".r" -type "double3" -1.5703988739726114e-14 -5.2479152244148016e-14 -1.4023637096492114e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999944 0.99999999999999922 0.99999999999999933 ;
	setAttr ".jo" -type "double3" -0.071981755164789649 -8.1594852040425607 -43.419545459111809 ;
	setAttr ".bps" -type "matrix" -0.70465259724218587 0.70949837785500325 -0.0087617932502648769 0
		 0.0061742573706874719 -0.0062167167283785699 -0.99996161475280543 0 -0.70952561317105478 -0.70467964654461124 8.9785072178808109e-15 0
		 64.384188994269806 121.84101352098632 8.2633870576317818 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Ring2" -p "Left_Ring1";
	rename -uid "93162D7A-4F50-0A38-BEE7-598C09B75327";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -5.3307598829269232 -2.9865452721988817e-06 -0.00023454264010069892 ;
	setAttr ".r" -type "double3" -2.2709613466389719e-14 -5.0422973338748759e-14 1.1438543770376752e-14 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999878 0.99999999999999878 0.99999999999999933 ;
	setAttr ".jo" -type "double3" 4.9305707104715096e-05 -0.047969577145676526 -0.11778330897336921 ;
	setAttr ".bps" -type "matrix" -0.70525758779738146 0.70891943298049875 -0.0067061461977245022 0
		 0.0047250763163317836 -0.0047587910814581649 -0.99997751352780206 0 -0.70893540503209596 -0.70527341609481542 6.4750959774989831e-06 0
		 68.140689186619539 118.05901332730637 8.310097060023427 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Ring3" -p "Left_Ring2";
	rename -uid "CE84F7DC-4AB5-7C2C-B01C-5683E0341338";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -2.6308584213256836 2.9211332719381033e-06 -9.4608803919982165e-05 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.999999999999999 0.99999999999999944 0.99999999999999933 ;
	setAttr ".jo" -type "double3" 8.5377364625159355e-07 -3.9666521370090528e-20 1.6188457454708912e-20 ;
	setAttr ".bps" -type "matrix" -0.70525758779738157 0.70891943298049886 -0.0067061461977245039 0
		 0.0047250763163317871 -0.0047587910814581684 -0.99997751352780273 0 -0.70893540503209596 -0.70527341609481542 6.4750959774989831e-06 0
		 69.996189136013427 116.19401337818147 8.327737059542164 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Pinky1" -p "Left_Hand";
	rename -uid "717F3BBC-47F4-8536-E653-80B88005D7FB";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -8.1208759546279996 10.422765016555795 -4.3085515499115168 ;
	setAttr ".r" -type "double3" -6.3611093629270304e-15 -5.1286444238599196e-14 3.2492751622519678e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999911 0.99999999999999944 0.99999999999999878 ;
	setAttr ".jo" -type "double3" -0.087473350587548931 0.62999409614432156 -51.831721179700217 ;
	setAttr ".bps" -type "matrix" -0.58230996609170027 0.80125059558452383 0.1375230397632633 0
		 -0.080849219974015923 0.11124742736495648 -0.99049856816366533 0 -0.80893665204382603 -0.58789581813457736 4.7885304265627527e-14 0
		 64.374188957638921 121.88001356748309 5.647347331937473 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Pinky2" -p "Left_Pinky1";
	rename -uid "5EF9EAA3-4082-2FE8-3F72-5B9A2C12A72D";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -3.1625625491142273 -5.2671811168192306e-06 -9.7352505967762681e-06 ;
	setAttr ".r" -type "double3" 1.4113711398994362e-14 -6.4406232299636215e-14 4.0253895187272792e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.999999999999999 0.99999999999999967 0.99999999999999944 ;
	setAttr ".jo" -type "double3" 1.3345258683495007 -6.6660516113496548 -3.4431804162912356 ;
	setAttr ".bps" -type "matrix" -0.6664095867883032 0.71951674942339383 0.19543262249643759 0
		 -0.13279891739616018 0.14338185894402028 -0.98071713050408404 0 -0.73366389455598102 -0.67951253838685721 7.7298372119954315e-15 0
		 66.215788949425018 119.34601357878478 5.2124273338771845 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Pinky3" -p "Left_Pinky2";
	rename -uid "3C08086F-4298-D9A5-371D-A497AC9193F8";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -1.9694437086582361 2.696466708418388e-05 -6.4594710238452535e-05 ;
	setAttr ".r" -type "double3" 1.4349370628285933e-14 -7.4600225183596681e-14 3.1805546814635353e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999967 0.99999999999999933 ;
	setAttr ".pa" -type "double3" -7.3380827583427849e-16 2.5589696674923188e-15 6.3611093629270351e-15 ;
	setAttr ".bps" -type "matrix" -0.66640958678830375 0.7195167494233945 0.19543262249643775 0
		 -0.13279891739616018 0.14338185894402028 -0.98071713050408404 0 -0.73366389455598102 -0.67951253838685721 7.7298372119954315e-15 0
		 67.528288927442858 117.92901360251827 4.8275073403240674 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Finger1" -p "Left_Hand";
	rename -uid "D8709CCF-409F-295E-7486-3DB927285E2A";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -13.401559591293344 3.6556828022003085 -3.410268425941485 ;
	setAttr ".r" -type "double3" -4.134721085902574e-14 -5.2479152244148047e-14 -9.5168159609416576e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999933 0.99999999999999956 0.999999999999999 ;
	setAttr ".jo" -type "double3" -1.6739327525119088 -5.232634251020297 -26.159225104275066 ;
	setAttr ".bps" -type "matrix" -0.63917830612498883 0.70647447166799826 -0.30388305951568267 0
		 0.20387693405250265 -0.2253422055939889 -0.95270933979854899 0 -0.74154250636126051 -0.67090588852644517 1.8455545833393781e-15 0
		 63.121488956911051 122.05901344808412 14.184597222161024 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Finger2" -p "Left_Finger1";
	rename -uid "6B6A8F73-400E-5977-9D29-BE84CE40CD5E";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -3.9365109801292286 4.0902950799726057e-05 -7.9978517515399972e-05 ;
	setAttr ".r" -type "double3" -2.2065098102653135e-14 -4.9497382230275966e-14 6.056720340677575e-15 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999933 0.999999999999999 ;
	setAttr ".jo" -type "double3" 0.53620045753792478 1.7739068790155592 -0.86943985020629944 ;
	setAttr ".bps" -type "matrix" -0.61893570920877383 0.73024058238669609 -0.2892529683542957 0
		 0.18702375268176333 -0.22065673711582387 -0.95725269406684221 0 -0.7628503810047299 -0.64657505071023069 3.180326854151046e-16 0
		 65.637689023871005 119.27801337407925 15.380797253996521 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Finger3" -p "Left_Finger2";
	rename -uid "9E66DC32-470B-4CD2-58D0-8CA3F8DF0EDA";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -3.2552650570869712 -0.00010963860405333037 -0.00015833715224289335 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999978 0.999999999999999 ;
	setAttr ".jo" -type "double3" 1.2074182697257327e-06 -6.7025178876353842e-23 6.7025177463903833e-23 ;
	setAttr ".bps" -type "matrix" -0.61893570920877383 0.73024058238669609 -0.2892529683542957 0
		 0.18702375268176341 -0.22065673711582398 -0.95725269406684266 0 -0.7628503810047299 -0.64657505071023069 3.180326854151046e-16 0
		 67.652589093175422 116.90101329231787 16.322497286388046 1;
	setAttr -k on ".liw";
createNode joint -n "weapon_l" -p "Left_Hand";
	rename -uid "78D93B90-44A6-E7BD-F39E-4D9FA2F2A159";
	setAttr ".t" -type "double3" -9.9945480758799761 3.8526333873206653 0.15649657217916513 ;
	setAttr ".s" -type "double3" 1.0000000232459023 1.0000000650859073 0.99999968520379778 ;
	setAttr ".jo" -type "double3" 104.93917901448488 13.821617352039297 154.20112050490036 ;
	setAttr ".bps" -type "matrix" 0.74247482898129791 -0.59787074888622294 0.30212868524392816 0
		 -0.57399374803692904 -0.8003375358051088 -0.17317949118686796 0 0.34534374031401049 -0.044838545254914403 -0.93740416912506119 0
		 58.876664864185173 121.78945215683649 11.679176163130837 1;
createNode joint -n "Right_Thigh" -p "Hip";
	rename -uid "8D2D68B8-4021-B6DA-376C-A3A2547FBA09";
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
		 -10.341914892196671 108.1105299842943 -5.0811206166586655e-08 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Knee" -p "Right_Thigh";
	rename -uid "A39EFA86-449C-F15A-2353-3289EB92303A";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 48.065319061279297 1.1102230246251565e-15 0 ;
	setAttr ".r" -type "double3" 1.0651278402138382 0.69304053860972192 -0.030284355671828623 ;
	setAttr ".ro" 2;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999956 0.99999999999999978 ;
	setAttr ".jo" -type "double3" 0.030153284910498429 -0.61409751348187525 -6.1969650513011905 ;
	setAttr ".pa" -type "double3" 1.0651278402138393 0.69304053860972248 -70.186964718418835 ;
	setAttr ".bps" -type "matrix" -0.12863576738264346 -0.9904754973523201 -0.04910324321827015 0
		 0.073200301758902284 -0.058862958470581352 0.99557865984687299 0 -0.98898663043151591 0.12447265267826813 0.080074987124264627 0
		 -16.073722454991561 60.472882376585801 2.8417967275402907 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Ankle" -p "Right_Knee";
	rename -uid "44A6ECA2-4985-ABBC-688F-858DC37CBF90";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 49.216384887695312 -3.3029134982598407e-14 1.3322676295501878e-14 ;
	setAttr ".r" -type "double3" 2.6519982585260911 -5.3735892624629695 0.053993923292886742 ;
	setAttr ".s" -type "double3" 1 0.99999999999999967 0.99999999999999967 ;
	setAttr ".jo" -type "double3" 1.5498830670343386 0.75632628760043807 66.805245299369645 ;
	setAttr -av ".is" -type "double3" 0.99999999999999978 0.99999999999999956 0.99999999999999978 ;
	setAttr -av ".is";
	setAttr ".pa" -type "double3" 2.6519982585260911 -5.3735892624629695 0.053993923292886742 ;
	setAttr ".bps" -type "matrix" -0.063272999948381148 -0.43416610189563137 0.89860799208680797 0
		 0.07427664353378699 0.89586628990920136 0.43807142206457306 0 -0.99522836962321692 0.094463678570522833 -0.024435746930225613 0
		 -22.404709892819799 11.725259077062574 0.42511261007576051 1;
	setAttr -k on ".liw";
createNode joint -n "Right_Toes" -p "Right_Ankle";
	rename -uid "9442E1A9-4E93-6100-85EC-BAB0B2408D13";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" 17.941758632659916 -0.0099648034665644758 -0.35415332764387575 ;
	setAttr ".r" -type "double3" -0.87498150441645361 1.1311721508472192 -0.014520333469925652 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999933 0.99999999999999956 ;
	setAttr ".pa" -type "double3" -0.87498150441646427 1.1311721508472137 -0.014520333469925529 ;
	setAttr ".bps" -type "matrix" -0.043660826474486464 -0.43644282262560391 0.89867201737350233 0
		 0.089454768951186259 0.89420872234733317 0.43862125483136277 0 -0.99503345498704421 0.099541064172256707 -2.1684043449710089e-15 0
		 -23.188215499145276 3.8931739127498277 16.552009014940054 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Thigh" -p "Hip";
	rename -uid "20F0FE86-4C1B-50DB-0B6B-C5A598AED421";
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
		 10.341900587081893 108.11100368318745 8.43327122759239e-09 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Knee" -p "Left_Thigh";
	rename -uid "7EB78F64-4AB6-290C-FBE5-E7AF2C866722";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -48.065757751464844 3.0689136565342778e-05 4.3630339519040717e-06 ;
	setAttr ".r" -type "double3" 1.0652523702079177 0.69299894718017696 -0.030279834904861698 ;
	setAttr ".ro" 2;
	setAttr ".s" -type "double3" 0.99999999999999978 1.0000000000000004 0.99999999999999967 ;
	setAttr ".jo" -type "double3" 0.030153284556537076 -0.61409751348180741 -6.1969650513011967 ;
	setAttr ".pa" -type "double3" 1.4692424896645166 -2.5164723151508741 -31.240556179256629 ;
	setAttr ".bps" -type "matrix" -0.12863569564539121 0.99047551099965248 0.049103155863988064 0
		 0.073190839932058271 0.058861673972328478 -0.99557943143036898 0 -0.9889873400382162 -0.12447315151128839 -0.08006544696048179 0
		 16.073760214217263 60.472919434881121 2.8417921524062897 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Ankle" -p "Left_Knee";
	rename -uid "C652F588-4B53-D575-600C-D38DB904BD4C";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -49.216461181640625 -9.0105072558799293e-06 5.4423512665380258e-05 ;
	setAttr ".r" -type "double3" 2.6517903318861622 -5.3731692206134163 0.05399301113005113 ;
	setAttr ".s" -type "double3" 1.0000000000000002 0.99999999999999856 0.99999999999999989 ;
	setAttr ".jo" -type "double3" 1.5498830671748711 0.75632628727454931 66.805245299371464 ;
	setAttr -av ".is" -type "double3" 0.99999999999999978 1.0000000000000004 0.99999999999999956 ;
	setAttr -av ".is";
	setAttr ".pa" -type "double3" 2.6517903318861626 -5.3731692206134225 0.053993011130038182 ;
	setAttr ".bps" -type "matrix" -0.063274430451929362 0.43416590085979434 -0.8986079884919721 0
		 0.074276437339111878 -0.89586634129333031 -0.43807135194384517 0 -0.99522829406483104 -0.094464115241202948 0.024437136176397714 0
		 22.404699451870378 11.725212591761384 0.42511320116309603 1;
	setAttr -k on ".liw";
createNode joint -n "Left_Toes" -p "Left_Ankle";
	rename -uid "8FE80D41-49B3-E579-3CE4-BFB2AF0E8D34";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -is true -ci true -h true -k true -sn "filmboxTypeID" -ln "filmboxTypeID" 
		-smn 5 -smx 5 -at "short";
	setAttr ".t" -type "double3" -17.941728830337528 0.009928101208086515 0.3541791066527411 ;
	setAttr ".r" -type "double3" -0.87499358158249008 1.131254868281437 -0.014523212174987952 ;
	setAttr ".ro" 5;
	setAttr ".s" -type "double3" 0.99999999999999956 0.99999999999999944 0.99999999999999989 ;
	setAttr ".pa" -type "double3" -0.87499358158248386 1.1312548682814356 -0.014523212174966252 ;
	setAttr ".bps" -type "matrix" -0.043660826474487394 0.43644282262560424 -0.898672017373502 0
		 0.089454768951170133 -0.89420872234733428 -0.43862125483136344 0 -0.99503345498704654 -0.099541064172242733 1.0106498971040878e-14 0
		 23.18820048081281 3.8931742635035977 16.551999961802771 1;
	setAttr -k on ".liw";
createNode transform -n "PlayerMale_Skirt";
	rename -uid "4245730C-41BA-BACA-A522-AEA484030A76";
createNode transform -n "Jubka_dla_pereodevanija" -p "PlayerMale_Skirt";
	rename -uid "C73A6297-459C-798E-E869-2AA3FBD19051";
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
createNode mesh -n "Jubka_dla_pereodevanijaShape" -p "Jubka_dla_pereodevanija";
	rename -uid "85DB67A1-4DD6-3629-4E13-8EB9430DBC0D";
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
createNode mesh -n "Jubka_dla_pereodevanijaShapeOrig" -p "Jubka_dla_pereodevanija";
	rename -uid "CC5BB5EF-4398-2D89-4328-14BBDB591434";
	setAttr -k off ".v";
	setAttr ".io" yes;
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 1170 ".uvst[0].uvsp";
	setAttr ".uvst[0].uvsp[0:249]" -type "float2" 1.38865471 0.362306 1.38874722
		 0.32774779 1.36965704 0.32759646 1.37089074 0.36225164 1.42779863 0.36312079 1.43049741
		 0.32816526 1.40916359 0.32793048 1.40772367 0.36253166 1.35083878 0.36224198 1.3489728
		 0.32757777 1.33192515 0.32760131 1.33409667 0.36224723 1.45484817 0.32916105 1.45088625
		 0.364793 1.46926403 0.3666496 1.47413981 0.33035007 1.49728155 0.33365858 1.49021542
		 0.36952096 1.50813198 0.37216139 1.51735282 0.33696663 1.53571653 0.34115261 1.52588272
		 0.37569404 1.54614687 0.37972689 1.55668068 0.34593129 1.57462561 0.35186845 1.56345308
		 0.38506347 1.58150029 0.39062858 1.59333897 0.35805988 1.61231661 0.36636788 1.59954548
		 0.39909035 1.6183157 0.40789214 1.63205683 0.37500966 1.63365185 0.41554344 1.64897656
		 0.38396627 1.67579734 0.4395549 1.69272578 0.40890199 1.67889762 0.40076423 1.662117
		 0.43135595 1.71342874 0.42203531 1.69565105 0.45202151 1.71687686 0.46559262 1.73583412
		 0.43664241 1.04708457 0.42308503 1.064971447 0.45277885 1.075731039 0.44598258 1.057908177
		 0.41618496 1.077629447 0.40356249 1.095096111 0.43414214 1.1129427 0.42333746 1.095870376
		 0.39187407 1.12736046 0.41481608 1.11137807 0.38275164 1.19527984 0.34810388 1.20505166
		 0.38223523 1.2244674 0.37631306 1.21658373 0.3419677 1.37074685 0.40000403 1.38821745
		 0.40007359 1.42580354 0.40079135 1.40675199 0.40028414 1.33447969 0.39986086 1.35098743
		 0.39992595 1.44760442 0.40227121 1.46492565 0.40392476 1.48466563 0.4065091 1.50154448
		 0.40889049 1.51794624 0.41214293 1.53667068 0.41585588 1.55197644 0.42063984 1.56793761
		 0.42562866 1.58461428 0.43338332 1.60196114 0.44144955 1.61633384 0.44874519 1.65638196
		 0.47180814 1.64330781 0.46391314 1.67577279 0.4840818 1.6966821 0.49755287 1.084733009
		 0.48492455 1.095373273 0.47818977 1.11446929 0.46649206 1.1320529 0.45582771 1.14559078
		 0.44775558 1.21610403 0.4176921 1.23388505 0.4122676 1.37065423 0.44608417 1.38777113
		 0.44616824 1.42353654 0.44686884 1.40567529 0.44638258 1.33489299 0.44594002 1.35118568
		 0.44600362 1.44374371 0.44818676 1.45970464 0.44963712 1.47782302 0.45190781 1.49329782
		 0.45400095 1.50794256 0.4568367 1.52466106 0.46007395 1.53741932 0.46398374 1.55072403
		 0.46806097 1.56578374 0.47500825 1.58144855 0.48223463 1.59503913 0.48913747 1.63291991
		 0.51112205 1.62055182 0.50357699 1.65165019 0.52330303 1.67200899 0.5368526 1.10862517
		 0.52436292 1.11907029 0.51759136 1.13793182 0.50593972 1.15533113 0.49534845 1.16809499
		 0.48773122 1.23010957 0.46105155 1.24576485 0.45628089 1.3705548 0.48790357 1.38732409
		 0.4880023 1.42136359 0.48877564 1.40462387 0.48824209 1.33585262 0.4880867 1.3516407
		 0.48797745 1.44013166 0.49003875 1.45489454 0.49138415 1.47161722 0.49340099 1.4858911
		 0.49524403 1.49893427 0.49754894 1.51382422 0.50018024 1.52439713 0.50326711 1.5354228
		 0.50648618 1.54902387 0.51263583 1.56317139 0.51903254 1.57599139 0.52544343 1.61145473
		 0.54641736 1.59991193 0.53915405 1.62918544 0.5586738 1.6485604 0.5725112 1.13071656
		 0.56014228 1.14068162 0.55321825 1.15902686 0.54155374 1.17604578 0.53102231 1.18824267
		 0.52367508 1.24313128 0.50017101 1.25683212 0.49614561 1.37020099 0.53803545 1.38649917
		 0.53815234 1.41851592 0.53900933 1.4030565 0.53842211 1.33882451 0.53811812 1.35294211
		 0.53805876 1.4358288 0.54028714 1.44947267 0.54161716 1.46507287 0.54347706 1.47842455
		 0.54515171 1.48980689 0.54692894 1.50280094 0.54895782 1.51059461 0.55097294 1.51872206
		 0.55307436 1.53030491 0.5580346 1.54235327 0.56319416 1.55359411 0.56858116 1.58416378
		 0.58762515 1.57428455 0.58086848 1.59989119 0.59950686 1.61730015 0.61309767 1.15980816
		 0.60138732 1.16874087 0.59452558 1.18569827 0.58311439 1.20156693 0.57285523 1.21223474
		 0.56625962 1.25721049 0.54756641 1.26865113 0.54446471 1.36965334 0.56788695 1.3853544
		 0.56861466 1.41654038 0.57018828 1.40138745 0.56938863 1.33858836 0.56859732 1.35262609
		 0.56812572 1.43311703 0.5718258 1.44594932 0.57352471 1.46094322 0.57524276 1.47385478
		 0.57665825 1.4828496 0.57876134 1.49311829 0.58116221 1.50136089 0.58396304 1.5099566
		 0.58688378 1.51845729 0.59129006 1.52729964 0.59587342 1.53726697 0.60107315 1.56263113
		 0.61543584 1.55467296 0.61076391 1.57754111 0.6253317 1.59491897 0.63724422 1.18064129
		 0.62692523 1.1890564 0.6206516 1.20462346 0.6109041 1.21908534 0.60234404 1.22807312
		 0.5972662 1.2665782 0.58116472 1.275931 0.57813466 0.38874719 0.32774779 0.38869727
		 0.346394 0.3703227 0.34629497 0.36965698 0.32759643 0.43049738 0.32816526 0.42904127
		 0.34702587 0.40838662 0.34659988 0.40916362 0.32793048 0.34897283 0.32757777 0.34997958
		 0.34628117 0.33309677 0.34629488 0.33192509 0.32760131 0.47150901 0.34993583 0.45271051
		 0.34838662 0.45484817 0.32916105 0.47413972 0.33035007 0.51237762 0.35595632 0.49346894
		 0.35300845 0.49728149 0.33365858 0.51735276 0.33696663 0.53041059 0.35978979 0.53571653
		 0.34115261 0.55668068 0.34593129 0.55099708 0.36416605 0.56859744 0.36977917 0.57462561
		 0.35186845 0.59333897 0.35805988 0.58695138 0.37563264 0.62464267 0.39275172 0.60542589
		 0.38402361 0.61231661 0.36636788 0.63205677 0.37500966 0.64070791 0.40100408 0.64897645
		 0.38396627 0.69272566 0.40890199 0.68359184 0.42544109 0.66984332 0.4172703 0.6788975
		 0.40076423 0.72560549 0.45226279 0.70383656 0.43821466 0.71342874 0.42203531 0.73583412
		 0.43664241 0.067524612 0.43226257 0.056735545 0.43910658 0.047084525 0.42308503 0.057908092
		 0.41618496 0.10508199 0.40885046 0.087053813 0.42006201 0.077629477 0.40356249 0.095870405
		 0.39187407 0.11137807 0.38275164 0.12000155 0.40005231 0.22083749 0.36049908 0.20055233
		 0.36651981;
	setAttr ".uvst[0].uvsp[250:499]" 0.19527988 0.34810385 0.21658382 0.34196767
		 0.38841435 0.38306549 0.37081176 0.38300279 0.3708908 0.36225164 0.38865471 0.362306
		 0.42779869 0.36312079 0.42670196 0.38382694 0.40718949 0.38328284 0.40772355 0.36253166
		 0.33409664 0.36224723 0.35083872 0.36224198 0.3509205 0.38295549 0.33430719 0.38292211
		 0.46687937 0.38713843 0.44908237 0.38539344 0.45088631 0.364793 0.46926406 0.3666496
		 0.50451112 0.39235005 0.48716491 0.38985199 0.49021548 0.36952093 0.50813204 0.37216139
		 0.52152038 0.39572865 0.52588272 0.37569404 0.54614693 0.37972689 0.5409382 0.39958569
		 0.55714476 0.40461853 0.56345308 0.38506347 0.58150035 0.39062858 0.57404542 0.40986687
		 0.6093263 0.42633748 0.5913384 0.41793999 0.59954554 0.39909035 0.61831576 0.40789214
		 0.62413275 0.43379328 0.63365185 0.41554347 0.65177822 0.44925147 0.66211694 0.43135595
		 0.6757974 0.43955487 0.66512537 0.45728332 0.70577651 0.48316002 0.68472463 0.46964389
		 0.69565105 0.45202151 0.71687686 0.46559262 0.08652769 0.46368569 0.075833641 0.4704482
		 0.064971365 0.45277882 0.075730987 0.44598258 0.12344696 0.44119617 0.10574492 0.4519237
		 0.095096186 0.43414211 0.11294281 0.42333746 0.12736051 0.41481608 0.13738111 0.43292174
		 0.22964385 0.39607596 0.21112667 0.40172458 0.20505163 0.38223523 0.22446741 0.37631306
		 0.38797075 0.42555356 0.37069571 0.42547601 0.37071693 0.41493422 0.38807285 0.41500849
		 0.42506897 0.4157207 0.42455035 0.42626184 0.40615681 0.42576623 0.40640312 0.41522026
		 0.33461362 0.41479075 0.35105169 0.4148553 0.35109699 0.42539653 0.33470815 0.42533228
		 0.46203959 0.42919341 0.44547027 0.42765218 0.4463535 0.41714808 0.46323398 0.4187358
		 0.49698591 0.43382642 0.48088315 0.43160439 0.48244852 0.42121848 0.49887252 0.42350647
		 0.51241648 0.43684852 0.51470506 0.42662388 0.53277951 0.43018275 0.53003204 0.44029856
		 0.5439297 0.44459927 0.54725993 0.4346835 0.56236041 0.43937695 0.55842245 0.44908416
		 0.59062243 0.46399456 0.57420534 0.45639253 0.57851326 0.44687003 0.5953151 0.45466414
		 0.6045627 0.47107303 0.60943425 0.46183246 0.63072872 0.48583829 0.63593471 0.47676438
		 0.64878011 0.48454601 0.64341265 0.49353987 0.68304342 0.5192768 0.66243839 0.50576234
		 0.66795689 0.49678969 0.68868792 0.51028621 0.1084725 0.49997002 0.097940013 0.50672513
		 0.092474192 0.49770281 0.10305132 0.49095607 0.14492057 0.4776738 0.12743883 0.4882977
		 0.1220713 0.47927326 0.1395952 0.46863264 0.15288235 0.46070784 0.15803063 0.4698531
		 0.24045181 0.43659705 0.22384587 0.44166011 0.22064181 0.43174076 0.23773403 0.4265281
		 0.38751283 0.47033721 0.37059677 0.47024465 0.37062156 0.45982343 0.38762426 0.45991236
		 0.42282265 0.46063685 0.42228115 0.47107983 0.40506795 0.47056621 0.40532994 0.46013501
		 0.33520824 0.45978683 0.35133511 0.45979363 0.35144851 0.47025332 0.33544737 0.47028959
		 0.45692569 0.47375578 0.44165689 0.47236609 0.44255698 0.46193674 0.45812434 0.46335259
		 0.48901862 0.47782847 0.47423762 0.47587982 0.47578406 0.46553993 0.49086434 0.46755087
		 0.50273812 0.48035753 0.50498295 0.47021222 0.52110076 0.47325039 0.51840031 0.48324472
		 0.52989602 0.48667908 0.53314108 0.47688982 0.54569697 0.48068511 0.54188395 0.49026051
		 0.57088923 0.50349402 0.55610096 0.49674696 0.56027752 0.48737034 0.57544386 0.49432418
		 0.58403462 0.51011264 0.58878124 0.50106537 0.60862732 0.52413094 0.61377072 0.51526535
		 0.62586778 0.52271789 0.62051874 0.53151333 0.65846193 0.55745375 0.63867152 0.54373789
		 0.6442697 0.53492367 0.66430521 0.54856777 0.13155591 0.53817427 0.12138806 0.54503387
		 0.11588301 0.53611779 0.12617049 0.52929622 0.16729867 0.51595843 0.1501191 0.52651513
		 0.14486232 0.51764023 0.1621367 0.50706869 0.17471427 0.49954015 0.17973498 0.50849724
		 0.25215876 0.47931206 0.23763265 0.48365217 0.2343877 0.47390378 0.24940085 0.46937793
		 0.38692999 0.51196253 0.37038577 0.51185513 0.37046704 0.50033605 0.38711947 0.50043929
		 0.4206574 0.5012334 0.42000306 0.51277578 0.40387508 0.51221663 0.40423524 0.50068653
		 0.33658957 0.50049424 0.3519634 0.50039738 0.35226244 0.51190484 0.33727247 0.51199025
		 0.45230412 0.51538402 0.43807584 0.51404595 0.43906453 0.50250012 0.45354992 0.50384176
		 0.48232371 0.51908851 0.46849045 0.51732582 0.46999413 0.50581962 0.48403937 0.50762093
		 0.49457338 0.52114129 0.49667063 0.50979495 0.51109052 0.51227689 0.50855762 0.52348471
		 0.51780272 0.52605951 0.52097416 0.51509798 0.53128105 0.51803982 0.52744365 0.52874464
		 0.5532251 0.54013169 0.54008055 0.53432608 0.54438162 0.52389455 0.55800855 0.52998441
		 0.56529063 0.54605341 0.57043695 0.5361414 0.58766782 0.55908394 0.59355634 0.54949903
		 0.60468662 0.55663669 0.59841585 0.56610525 0.63362515 0.59190226 0.61518949 0.5781827
		 0.62192059 0.56880021 0.64080799 0.58257651 0.15408745 0.5729537 0.14461559 0.57984793
		 0.13793106 0.57037091 0.14764015 0.56346226 0.18823898 0.55100882 0.17176956 0.56141019
		 0.16564116 0.55186057 0.18237486 0.54139668 0.19419257 0.53423589 0.19970536 0.54402077
		 0.26247889 0.51923108 0.24985796 0.52281517 0.24662289 0.51192486 0.25976318 0.50812852
		 0.38588342 0.55453873 0.36990643 0.55409324 0.37020102 0.53803545 0.38649929 0.53815234
		 0.41851595 0.53900933 0.41745323 0.55578125 0.40215865 0.55507976 0.4030565 0.53842211
		 0.33882451 0.53811812 0.35294211 0.53805876 0.35277215 0.55423248 0.33869749 0.55451357
		 0.44757742 0.55878103 0.43437004 0.55725253 0.43582875 0.54028714 0.44947273 0.54161716
		 0.47596636 0.56209981 0.46285149 0.56056458 0.46507287 0.543477 0.47842449 0.54515171
		 0.48606443 0.56405234 0.48980683 0.54692894 0.50280094 0.54895782 0.49759242 0.56628132;
	setAttr ".uvst[0].uvsp[500:749]" 0.50562763 0.56871915 0.51059461 0.55097294
		 0.51872206 0.55307436 0.51400697 0.57126129 0.53425562 0.58077312 0.52393192 0.57592356
		 0.53030503 0.5580346 0.54235333 0.56319416 0.54481137 0.58605945 0.55359417 0.56858122
		 0.56373501 0.59694993 0.57428455 0.58086842 0.58416378 0.58762515 0.57258087 0.6025852
		 0.60526073 0.62608671 0.58786857 0.61339867 0.59989119 0.59950686 0.61730015 0.61309767
		 0.17966902 0.6085794 0.17101479 0.61512476 0.15980808 0.60138726 0.16874079 0.59452558
		 0.21099046 0.58871794 0.19587851 0.59806311 0.18569812 0.58311439 0.20156687 0.57285523
		 0.21223474 0.56625962 0.22075455 0.58293879 0.27256721 0.56257659 0.26224971 0.56563973
		 0.25721061 0.54756641 0.26865119 0.54446471 0.43085685 0.22618705 0.43085697 0.23701036
		 0.42562824 0.23701033 0.42562819 0.22618714 0.41357607 0.23701036 0.41357607 0.22618723
		 0.41988772 0.22618723 0.41988775 0.23701032 0.4430688 0.22618687 0.4430688 0.23701036
		 0.43741971 0.23701036 0.43741965 0.22618696 0.40657157 0.22618723 0.40657157 0.23701032
		 0.40115201 0.23701026 0.40115201 0.22618723 0.39462179 0.2261869 0.39462179 0.23701024
		 0.38895124 0.23701024 0.38895127 0.22618651 0.38389769 0.22618663 0.38389766 0.23701014
		 0.37812847 0.23701 0.3781285 0.22618675 0.37283054 0.22618628 0.37283051 0.23701
		 0.3673057 0.23701 0.36730573 0.2261858 0.36155266 0.2261858 0.36155266 0.23701 0.35556844
		 0.23701 0.35556844 0.2261858 0.35009342 0.23701 0.35009336 0.2261858 0.34075361 0.22618625
		 0.34075364 0.23701043 0.33657092 0.23701081 0.33657086 0.2261866 0.33050114 0.22618675
		 0.33050114 0.23701096 0.3240121 0.23701096 0.3240121 0.22618675 0.53466249 0.22618675
		 0.53466249 0.23701096 0.53111815 0.23701096 0.53111815 0.22618675 0.52472633 0.22618675
		 0.52472627 0.23701096 0.51883221 0.23701096 0.51883221 0.22618675 0.51314342 0.23701045
		 0.51314342 0.22618625 0.48621958 0.2261858 0.48621958 0.23701 0.48028773 0.23701
		 0.48028776 0.2261858 0.43855983 0.24365813 0.43855965 0.25360361 0.43327808 0.25360349
		 0.43327814 0.24365789 0.45073399 0.24365813 0.45073414 0.25360352 0.44435832 0.25360364
		 0.44435847 0.24365826 0.42664909 0.24365783 0.4266488 0.25360346 0.42094237 0.25360346
		 0.42094299 0.24365783 0.46328378 0.24365807 0.46328381 0.25360346 0.45780957 0.25360346
		 0.45780933 0.24365807 0.47560692 0.24365807 0.47560692 0.25360346 0.46987957 0.25360346
		 0.46987957 0.24365807 0.48654008 0.24365807 0.48654008 0.25360346 0.48071206 0.25360346
		 0.48071206 0.24365807 0.49747264 0.2436583 0.49747264 0.25360346 0.4918918 0.25360346
		 0.4918918 0.24365819 0.50328374 0.25360358 0.50328374 0.24365819 0.50932831 0.24365807
		 0.50932831 0.2536037 0.5148589 0.24365807 0.51485884 0.2536037 0.5242936 0.2536037
		 0.5242936 0.24365807 0.52851897 0.24365807 0.52851897 0.2536037 0.54120398 0.24365807
		 0.54120398 0.25360394 0.53464985 0.25360379 0.53464985 0.24365807 0.33200336 0.24365816
		 0.33200336 0.25360373 0.32842287 0.25360382 0.32842284 0.24365839 0.34441262 0.24365783
		 0.34441262 0.2536037 0.33845949 0.2536037 0.33845949 0.24365796 0.35015911 0.24365833
		 0.35015911 0.2536037 0.37735528 0.25360358 0.37735534 0.24365807 0.38334739 0.24365807
		 0.38334727 0.25360358 1.047314048 0.46393204 1.067271471 0.49597692 1.091483712 0.53547549
		 1.11436296 0.57150507 1.14514887 0.61264801 1.16683161 0.63722086 0.32254702 0.25360394
		 0.32254702 0.24365878 0.14514884 0.61264801 0.15681252 0.62586629 0.12199774 0.58170831
		 0.12907156 0.59116197 0.099000484 0.54731256 0.10470187 0.55629098 0.075116359 0.50877464
		 0.080655426 0.5178107 0.047314018 0.46393204 0.058283895 0.48154598 0.029322237 0.43440866
		 0.039029881 0.4503383 0.540479 0.22618675 0.540479 0.23701096 1.029322267 0.43440866
		 0.50501209 0.2261858 0.50501209 0.23701 0.14205861 0.38823628 0.13434955 0.37052143
		 0.15771434 0.42186579 0.14863722 0.40335345 0.17660162 0.45962477 0.17186277 0.45027491
		 0.19671464 0.49904859 0.19203512 0.48992777 0.21487105 0.53549129 0.20995262 0.52539784
		 0.23369741 0.57597291 0.22604957 0.55843163 0.35837293 0.2536037 0.35837293 0.24365857
		 1.22604954 0.55843163 1.24026692 0.59104079 1.2046442 0.51450396 1.18586564 0.47790289
		 1.16515112 0.43703282 1.14863729 0.40335345 1.13434958 0.37052143 0.45985711 0.22618662
		 0.46507728 0.22618636 0.46507728 0.23701017 0.45985711 0.23701024 0.28610903 0.34896657
		 0.27017897 0.35115778 0.26732439 0.33275485 0.28345501 0.33065766 0.29055017 0.3849794
		 0.27555504 0.3871147 0.27261496 0.36686212 0.28837383 0.36459067 0.29494762 0.4269011
		 0.28156698 0.42873532 0.28007579 0.41837734 0.29386565 0.41646472 0.29952544 0.4713102
		 0.28793138 0.47278741 0.28644359 0.46252027 0.29846323 0.46095523 0.30340892 0.51282156
		 0.29342219 0.51398605 0.29199398 0.50253946 0.30240688 0.50129616 0.30768982 0.55651063
		 0.2991147 0.55763054 0.29666823 0.54000163 0.30568635 0.53901637 0.40398425 0.25360355
		 0.3987115 0.25360355 0.39871162 0.24365813 0.40398428 0.24365816 1.30568635 0.53901631
		 1.29666829 0.54000163 1.30121613 0.57277375 1.30941069 0.57153815 1.30132532 0.48885679
		 1.29045248 0.4901852 1.29706275 0.4473033 1.284482 0.44898415 1.29233325 0.40168372
		 1.27796388 0.4037075 1.28837371 0.36459067 1.27261496 0.36686212 1.26732445 0.33275485
		 1.28345501 0.33065766 0.45532942 0.22618669 0.45532942 0.23701026 0.45092046 0.23701027
		 0.45092046 0.22618678 0.31214756 0.34702939 0.29930127 0.34798509 0.29704332 0.32972533
		 0.31027526 0.32881743 0.31474823 0.38316202 0.30280995 0.38405865 0.30122811 0.36356735
		 0.31374529 0.36257082 0.31672436 0.42543119 0.30598065 0.4261564;
	setAttr ".uvst[0].uvsp[750:999]" 0.30520481 0.41568193 0.31624657 0.41491967
		 0.31880438 0.47019207 0.30929297 0.47074372 0.3085185 0.46034396 0.31831008 0.45974874
		 0.32085282 0.51191902 0.31224674 0.51236427 0.31145734 0.5008229 0.32027048 0.50036198
		 0.32320565 0.55544114 0.3155508 0.55596876 0.3140409 0.53859556 0.32217634 0.53818578
		 0.40855771 0.25360361 0.40855777 0.24365817 0.41301137 0.24365819 0.41301122 0.25360364
		 1.3140409 0.53859556 1.3168478 0.57089233 1.32408988 0.5702635 1.32217646 0.53818578
		 1.31060529 0.48836622 1.31964207 0.48788849 1.30749738 0.44663301 1.31765842 0.44598031
		 1.304106 0.40084702 1.31556988 0.40003228 1.30122805 0.36356735 1.31374538 0.36257085
		 1.31027532 0.32881743 1.29704332 0.32972533 0.34460753 0.22618589 0.34460756 0.23701009
		 0.65717566 0.40974182 0.66615635 0.39326617 0.63948023 0.44185099 0.64951193 0.42380154
		 0.61904192 0.47874212 0.62409902 0.46959448 0.59767067 0.51732898 0.60262454 0.50839865
		 0.57776475 0.55261457 0.58330101 0.54292238 0.55558449 0.5917576 0.56518197 0.57464284
		 0.5204004 0.2536037 0.5204004 0.24365807 1.56518197 0.57464284 1.54734039 0.60645914
		 1.58927643 0.53246164 1.60915577 0.49662498 1.63126135 0.45663878 1.64951205 0.42380154
		 1.66615641 0.39326617 0.49901754 0.23701 0.49901754 0.2261858 0.15291038 0.36297339
		 0.15994768 0.38095659 0.16595304 0.39630276 0.17405182 0.41514146 0.18670642 0.44409335
		 0.19095647 0.4536376 0.20485018 0.48459148 0.20908657 0.49391773 0.2209886 0.52090728
		 0.22536498 0.53127152 0.23531157 0.55482727 0.24225385 0.57259285 0.36442798 0.24365833
		 0.36442798 0.25360364 1.24821723 0.58785355 1.23531151 0.55482721 1.2162652 0.50972116
		 1.199265 0.47229582 1.18068707 0.43057588 1.16595316 0.39630276 1.15291047 0.36297339
		 0.47587851 0.23701003 0.47587848 0.22618595 0.23198855 0.33871967 0.23568504 0.35724092
		 0.23883951 0.37304622 0.24336562 0.39296836 0.25041035 0.42368555 0.25276619 0.43384951
		 0.26051483 0.4669624 0.26289898 0.47700739 0.26945806 0.50614238 0.27179202 0.51736593
		 0.27709669 0.54287457 0.28055346 0.56082964 0.38780135 0.24365807 0.38780123 0.25360358
		 1.28352284 0.57625294 1.27709675 0.54287457 1.26693904 0.49402884 1.25737166 0.45371914
		 1.24707389 0.40929046 1.23883939 0.37304622 1.23198843 0.3387197 0.33805919 0.52523452
		 0.32152373 0.52523375 0.31315619 0.52566099 0.30456334 0.5260998 0.29506761 0.5271734
		 0.274481 0.53029633 0.26560766 0.53202206 0.25358504 0.53536165 0.23040691 0.54321194
		 0.22053745 0.5471198 0.20605652 0.55529368 0.19499491 0.56208283 0.17882997 0.57241207
		 0.16151527 0.58388853 0.15231669 0.59076619 0.13722116 0.60205328 0.62535 0.60264623
		 0.60743475 0.58899194 0.59119147 0.57701373 0.58088386 0.57012653 0.57138652 0.56378073
		 0.5593617 0.55747283 0.54771417 0.55182207 0.53512526 0.54634392 0.51414889 0.53868818
		 0.52302265 0.54107744 0.49215719 0.53421307 0.50563955 0.5363971 0.48034719 0.5323
		 0.46675807 0.53058189 0.4508689 0.52868164 0.43693677 0.52734768 0.41924924 0.52607358
		 0.40346014 0.5255003 0.38671166 0.52523822 0.3702921 0.52512598 0.35260695 0.52516234
		 0.33567068 0.4800984 0.31926602 0.47994536 0.31001627 0.48045629 0.30051747 0.48098093
		 0.28932089 0.48237613 0.26512563 0.48638868 0.25473446 0.48858982 0.2406632 0.49275649
		 0.213043 0.50262779 0.20108497 0.50756681 0.18442394 0.51686245 0.17211959 0.52426088
		 0.15502852 0.53480363 0.13658549 0.54646575 0.12652938 0.55336082 0.11002655 0.56467617
		 0.65300477 0.56575263 0.63344324 0.55196977 0.6155231 0.53972763 0.60382378 0.53241086
		 0.59304416 0.52566928 0.57960165 0.51856214 0.56663555 0.51205802 0.55220044 0.50550407
		 0.52686524 0.49582154 0.53832287 0.49920326 0.50064158 0.48983252 0.5158782 0.49257869
		 0.48729485 0.487427 0.47279331 0.48553652 0.45580626 0.48347157 0.44081625 0.4821063
		 0.42177543 0.48083282 0.40482327 0.48030823 0.38740879 0.48007327 0.37057361 0.47997731
		 0.35155439 0.48002192 0.33480042 0.43561825 0.31719056 0.4356879 0.30673772 0.43637693
		 0.2960034 0.4370845 0.28302199 0.43884212 0.25506487 0.44376707 0.24310371 0.44642186
		 0.22697228 0.45133895 0.19510351 0.46295047 0.1812256 0.46874797 0.16305408 0.47877663
		 0.15011686 0.48649579 0.13267621 0.49710336 0.11376224 0.50876546 0.10327332 0.51552868
		 0.086060204 0.52662778 0.67753583 0.52804947 0.65705365 0.51451743 0.63817543 0.5023157
		 0.62564903 0.49469221 0.61410737 0.48766798 0.59980923 0.48008955 0.58604348 0.47309875
		 0.5700019 0.46568424 0.54068023 0.45427471 0.55457997 0.45855612 0.51018345 0.44682527
		 0.52735126 0.45016909 0.49514505 0.44389617 0.47935569 0.44173846 0.46087414 0.43939751
		 0.44460848 0.43790162 0.42404434 0.43654746 0.40591651 0.43605646 0.38787112 0.43584299
		 0.37067497 0.43576217 0.35114124 0.43568218 0.32408983 0.5702635 0.33858839 0.56859732
		 0.3168478 0.57089233 0.30121624 0.57277375 0.30941078 0.57153815 0.27593106 0.57813466
		 0.28352284 0.57625294 0.26657829 0.58116472 0.24026693 0.59104079 0.24821728 0.58785355
		 0.22807306 0.5972662 0.21908532 0.60234404 0.20462346 0.6109041 0.18905637 0.6206516
		 0.18064132 0.62692523 0.1668316 0.63722086 0.57754111 0.6253317 0.59491897 0.63724422
		 0.56263119 0.61543584 0.55467296 0.61076385 0.53726691 0.60107321 0.54734027 0.60645914
		 0.52729964 0.59587348 0.51845741 0.59129012 0.50136101 0.58396304 0.50995666 0.58688378
		 0.48284972 0.57876134 0.49311829 0.58116221 0.46094334 0.57524276 0.47385484 0.57665825
		 0.44594938 0.57352471 0.43311703 0.5718258 0.41654035 0.57018828 0.40138739 0.56938863
		 0.36965334 0.56788695 0.3853544 0.56861466 0.35262614 0.56812572 0.50731099 0.45969069;
	setAttr ".uvst[0].uvsp[1000:1169]" 0.52390134 0.4628855 0.53650647 0.4667376
		 0.54965138 0.47075465 0.56460887 0.47764602 0.58016735 0.48481429 0.59370387 0.49168262
		 0.6077621 0.49913719 0.61910474 0.50607097 0.63141513 0.51359636 0.65007538 0.52578259
		 0.67036521 0.53935236 0.093087688 0.53800124 0.11017384 0.52687114 0.1205854 0.52008897
		 0.13941063 0.50843632 0.15678334 0.49784929 0.16950741 0.49025095 0.1871821 0.48046875
		 0.20045674 0.47491944 0.23102242 0.4637939 0.2465407 0.45907551 0.25804228 0.45654494
		 0.28490061 0.45187247 0.29736164 0.45021635 0.3077153 0.44955865 0.31779742 0.44891816
		 0.33496025 0.44889462 0.35121751 0.44894609 0.37064725 0.44901583 0.38773978 0.44910094
		 0.42338422 0.44980663 0.40560165 0.44931704 0.44349048 0.4511207 0.45936742 0.45256367
		 0.47738791 0.45481661 0.49277851 0.45689219 0.31556991 0.40003228 0.33447969 0.39986086
		 0.30410594 0.40084705 0.27796388 0.4037075 0.29233328 0.40168375 0.23388487 0.4122676
		 0.24707383 0.40929046 0.21610391 0.41769212 0.16515118 0.43703282 0.1806871 0.43057591
		 0.14559092 0.44775558 0.13205293 0.45582771 0.11446935 0.46649203 0.095373362 0.47818977
		 0.084733024 0.48492455 0.067271441 0.49597692 0.67577267 0.4840818 0.6966821 0.49755287
		 0.65638185 0.47180811 0.64330769 0.46391314 0.61633384 0.44874522 0.63126123 0.45663878
		 0.60196126 0.44144958 0.5846144 0.43338335 0.55197644 0.42063984 0.56793767 0.42562866
		 0.51794636 0.41214293 0.53667068 0.41585588 0.48466557 0.40650907 0.50154454 0.40889049
		 0.46492562 0.40392476 0.44760436 0.40227121 0.42580345 0.40079135 0.4067519 0.40028417
		 0.370747 0.40000403 0.38821745 0.40007359 0.35098749 0.39992595 0.31964201 0.48788846
		 0.33585256 0.4880867 0.31060538 0.48836622 0.29045248 0.4901852 0.30132538 0.48885682
		 0.25683209 0.49614558 0.26693898 0.49402884 0.24313128 0.50017101 0.20464417 0.51450396
		 0.21626516 0.50972122 0.18824261 0.52367508 0.17604572 0.53102231 0.15902677 0.54155374
		 0.14068158 0.55321825 0.13071646 0.56014228 0.11436296 0.57150507 0.62918544 0.5586738
		 0.6485604 0.5725112 0.61145473 0.54641736 0.59991181 0.53915399 0.57599139 0.52544343
		 0.58927631 0.53246164 0.56317139 0.51903254 0.54902387 0.51263583 0.52439713 0.50326711
		 0.53542274 0.50648618 0.49893421 0.49754894 0.51382428 0.50018024 0.4716171 0.49340096
		 0.48589104 0.49524403 0.45489454 0.49138415 0.44013166 0.49003875 0.42136359 0.48877564
		 0.40462399 0.48824209 0.37055477 0.48790357 0.38732404 0.4880023 0.35164064 0.48797745
		 1.18691659 0.38776678 1.19949579 0.42275876 1.215487 0.46550751 1.23033416 0.50393087
		 1.24652469 0.55046356 1.25784242 0.58399487 0.37175858 0.25360358 0.37175858 0.24365807
		 0.25784245 0.58399487 0.25261277 0.56850088 0.24652469 0.55046362 0.24235547 0.53848094
		 0.23806955 0.52616286 0.23434937 0.5154708 0.23033419 0.50393093 0.22752011 0.49664831
		 0.22406471 0.48770601 0.22036484 0.47813106 0.21652777 0.46820107 0.21190491 0.45593172
		 0.20833531 0.4463892 0.20467702 0.43660957 0.19949581 0.42275879 0.19383094 0.40700063
		 0.18691657 0.38776678 0.18160522 0.37214336 0.17538121 0.35383528 0.49176013 0.2261858
		 0.49176016 0.23701 1.17538118 0.35383528 0.47102478 0.2261861 0.47102481 0.23701009
		 0.2520293 0.35365433 0.24894616 0.33514428 0.25466037 0.36945009 0.25847059 0.38954753
		 0.2615923 0.40601322 0.26436451 0.42055649 0.2663219 0.43082505 0.26823181 0.44084468
		 0.27070332 0.45375931 0.27274916 0.46430337 0.27472186 0.47447044 0.27656424 0.48396572
		 0.27806467 0.49169868 0.28013021 0.50395602 0.28204396 0.51531279 0.28424877 0.52839667
		 0.28639355 0.54112422 0.28934479 0.55890656 0.29187992 0.5741815 0.39270413 0.25360358
		 0.39270434 0.24365807 1.28639364 0.54112422 1.29187989 0.5741815 1.27806473 0.49169868
		 1.2701484 0.45089918 1.26159239 0.40601322 1.25466037 0.36945009 1.24894619 0.33514428;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 988 ".vt";
	setAttr ".vt[0:165]"  -11.94460678 73.62242126 19.45819283 -12.44707489 65.65091705 20.11077118
		 25.78355217 65.88916016 12.15306282 24.51444626 74.14329529 12.092514038 29.72576141 66.15397644 4.92349815
		 28.44211578 74.2275238 4.98008823 29.34560966 66.30259705 -2.83781052 28.12273407 74.24904633 -2.62884998
		 0.46281877 66.51490784 -16.75085258 0.56838858 74.47444153 -16.42194366 -16.83535767 66.49542999 -15.9589777
		 -16.2482338 74.61725616 -15.13989639 -11.85155106 80.6583252 18.15223312 23.44627571 81.10282135 11.19038391
		 26.94758606 81.13599396 4.62532902 26.7399826 81.1685791 -2.006074667 0.60234588 81.6188736 -15.91473293
		 -16.09560585 81.64434052 -13.76530457 -10.44680595 104.91363525 15.52111626 18.42563057 105.10147095 9.15636921
		 21.092563629 105.14398956 3.92814231 21.62786674 105.27921295 -0.71516949 0.61461848 105.96621704 -14.68755913
		 -14.62679577 105.99557495 -11.60199165 -9.32423306 114.27812195 14.22811508 16.8283062 114.7308197 8.85007954
		 18.52953529 114.66046143 3.91020799 18.6702404 114.68457031 0.19421101 0.56984884 115.27936554 -12.49416256
		 -13.39654636 115.88251495 -9.92282963 -9.41126919 120.025466919 13.78148842 15.74082947 120.47744751 8.042370796
		 16.46380997 120.60580444 4.026232243 16.045980453 120.74041748 0.40767398 0.5657078 120.61547089 -9.31339931
		 -11.40723801 121.14557648 -6.52253199 -10.77399063 73.40664673 16.62543678 -11.28522873 65.50993347 17.23402214
		 22.68972015 65.68965149 10.41325474 21.4859314 73.85542297 10.33693409 26.031227112 65.90250397 4.36510706
		 24.7908783 73.88930511 4.40351677 25.67744637 66.033317566 -2.10909367 24.50815773 73.89930725 -1.91453815
		 0.40497628 66.39160919 -13.80920315 0.50181133 74.3463974 -13.50131989 -15.24979687 66.25402832 -13.15971565
		 -14.62692928 74.33209991 -12.40013981 -10.48534012 80.3844986 15.44322205 20.25571823 80.71935272 9.54127026
		 23.14031029 80.72576141 4.089862347 22.94506264 80.77153778 -1.35690677 0.53314441 81.49712372 -13.027479172
		 -14.15073776 81.35243988 -11.16872597 -9.99799442 92.30721283 14.17615986 18.15919304 92.4932785 8.47389793
		 20.70042419 92.530159 3.67492962 20.77242279 92.65608978 -0.76806027 0.55050617 93.47907257 -12.53728867
		 -13.45195866 93.34526825 -9.95943642 -9.13988972 104.65002441 13.028100014 15.79540634 104.77059174 7.6690464
		 18.026407242 104.77991486 3.36313081 18.34187126 104.90448761 -0.33604881 0.52484816 105.69046021 -11.89976692
		 -12.74950027 105.70989227 -9.26699257 -8.11631775 114.10545349 11.82377625 14.25853634 114.47171021 7.4923954
		 15.67118454 114.27075195 3.45874071 15.83979797 114.22120667 0.50161248 0.48108479 114.66841888 -9.94146156
		 -11.68411064 115.28391266 -7.78744078 -8.19961071 119.93501282 11.39947987 13.22972012 120.26152039 6.84237385
		 13.74754333 120.20080566 3.65399361 13.41209412 120.16876221 0.72592568 0.47841144 119.79825592 -7.078320026
		 -9.87915993 120.32409668 -4.69254303 5.49462509 74.29081726 -13.23585129 5.43852234 81.43165588 -12.68057537
		 5.26816177 93.42095947 -12.086903572 4.92323065 105.65820313 -11.39191628 4.48024082 114.93749237 -9.66110992
		 4.10771275 120.1281662 -6.42691278 4.68064737 120.94947815 -8.59118271 5.090231419 115.54933167 -12.16572571
		 5.59178829 105.93759918 -14.10398674 6.13796234 81.58357239 -15.52067661 6.079507351 74.44532776 -16.12197876
		 6.31279612 66.44540405 -16.51419449 5.73439264 66.30450439 -13.60228539 -3.66786766 74.33644867 -13.40949059
		 -3.56607485 81.47833252 -12.85676575 -3.40338731 93.47399139 -12.32461643 -3.15652537 105.70394897 -11.6732502
		 -2.85136938 114.87152863 -9.89623833 -2.52803135 119.88935089 -6.82210541 -2.87440348 120.71639252 -9.017781258
		 -3.22733688 115.48661041 -12.42618179 -3.56489682 105.98161316 -14.42417908 -3.99644542 81.62504578 -15.7223587
		 -4.0070929527 74.48671722 -16.31788635 -4.18383837 66.51500702 -16.67699051 -3.85445976 66.37609863 -13.74379063
		 -10.61354828 74.32980347 -12.90673351 -10.30820751 81.4121933 -12.0079164505 -9.83323765 93.41298676 -11.14769268
		 -9.25114918 105.71298218 -10.47113037 -8.43620682 115.15454865 -8.9145689 -7.28525305 120.13006592 -5.73208952
		 -8.37309933 120.95916748 -7.74274063 -9.63869286 115.76406097 -11.25413799 -10.56202888 105.99517822 -13.015339851
		 -11.66251373 81.63672638 -14.74083233 -11.72690296 74.55192566 -15.73258686 -12.12391758 66.50613403 -16.31534958
		 -11.040912628 66.31323242 -13.44711018 -18.28297424 66.18518066 -12.07315731 -20.44908905 66.45535278 -14.58835602
		 -19.57447052 74.55550385 -13.67551517 -19.039863586 81.48810577 -12.080787659 -16.96544075 105.7813797 -9.58801079
		 -15.45902443 115.53900909 -7.94774675 -13.012721062 121.028511047 -5.20180607 -11.14872932 120.24556732 -3.67069912
		 -13.37407112 114.97278595 -6.15849972 -14.60092831 105.46805573 -7.61512566 -15.51997948 93.097480774 -8.37694359
		 -16.59484482 81.13961029 -9.77441692 -17.40534592 74.22244263 -11.21063519 -24.32459068 73.87158203 -2.70387173
		 -22.81772232 80.68174744 -2.011204958 -20.72409248 92.56598663 -1.3185252 -18.47116852 104.83217621 -0.89260757
		 -16.21374702 114.22686005 -0.063846223 -13.57112217 120.078979492 0.67904943 -16.17490959 120.70931244 0.34888089
		 -18.59468079 114.66010284 -0.28353325 -21.76303673 105.22574615 -1.36411417 -26.55572701 81.086242676 -2.74555016
		 -27.90369415 74.20061493 -3.45821762 -28.7947216 66.016792297 -3.73138452 -25.16128922 65.79550171 -2.97452641
		 -23.64160728 65.65454102 9.44438648 -26.94191742 65.84131622 10.87162876 -26.11187553 73.850914 10.36124039
		 -24.83062172 80.75094604 9.57419014 -19.79671478 104.81633759 8.26233959 -17.49448395 114.34613037 7.94287729
		 -15.86953068 120.35568237 7.31660795 -13.39690304 120.032043457 6.34681606 -14.94061375 114.023834229 6.8390193
		 -17.027740479 104.47260284 6.97360086 -19.45662117 92.23400879 7.51859188 -21.43153763 80.36947632 8.21774101
		 -22.84733009 73.54988861 8.95354557 -19.30797958 65.58562469 13.70061111 -21.84999466 65.76257324 15.95289612
		 -21.061824799 73.67812347 15.47579002 -20.11932182 80.58091736 14.10955524 -16.51471519 104.69429779 11.78221893
		 -15.16090488 114.23220825 11.060744286 -14.2849369 120.23881531 10.49370098 -12.137537 120.076202393 8.80291462
		 -12.98873901 114.015563965 9.27523708 -14.27472687 104.39087677 9.86446762;
	setAttr ".vt[166:331]" -16.078226089 92.11928558 10.85504913 -17.4865799 80.2210083 12.0015163422
		 -18.56769753 73.3897934 13.24776363 -14.85544491 65.61190796 16.31967163 -16.67759895 65.77223206 18.98306465
		 -15.97438049 73.59490204 18.35531235 -15.49663639 80.55503845 16.87523651 -13.16595936 104.73370361 14.18407059
		 -12.14839554 114.2049408 13.1198082 -11.80344677 120.19508362 12.65546894 -10.107687 120.096572876 10.53951263
		 -10.44528198 114.029006958 10.96278095 -11.39488506 104.45436096 11.93214798 -12.63855267 92.15337372 13.10039902
		 -13.52872944 80.23199463 14.39235306 -14.1772747 73.33708954 15.73121262 -7.67231989 65.48809814 17.67354393
		 -8.43153191 65.62007141 20.5841217 -7.95558596 73.59034729 19.98062897 -7.88943481 80.67245483 18.98298073
		 -6.93979311 104.92767334 16.55159378 -6.2559495 114.30917358 15.15617752 -6.31201124 119.9929657 14.710989
		 -5.48582888 119.89404297 12.23535156 -5.4361248 114.13378143 12.65244389 -6.068430901 104.67384338 13.95739651
		 -6.65049458 92.3584137 15.064031601 -7.0026874542 80.43533325 16.20188522 -7.19912672 73.40375519 17.1116066
		 -0.032254167 65.43447876 17.48539925 0.016137246 65.56612396 20.42419624 0.095416695 73.50531769 19.74825096
		 0.11609866 80.63074493 19.024606705 0.13629368 104.89458466 16.85906219 0.14179145 114.3034668 15.44954681
		 0.029197637 120.088882446 15.090845108 0.025087705 119.98980713 12.51662159 0.11496574 114.13584137 12.84907532
		 0.088365443 104.65675354 14.17431259 0.087804273 92.36444855 15.24864197 0.063724376 80.4361496 16.18653297
		 0.039139673 73.34643555 16.85583305 8.23034859 65.33278656 17.017066956 9.14811897 65.48101807 19.8830986
		 8.71409893 73.51203156 19.18967819 8.51518822 80.60690308 18.26132393 7.12952185 104.83792877 15.93024921
		 6.52794218 114.27528381 14.79052734 6.36303043 120.2081604 14.49387264 5.5285058 120.12922668 12.016256332
		 5.66409254 114.13092041 12.29468441 6.19700813 104.60152435 13.36651707 6.95320129 92.29071045 14.46122169
		 7.51836205 80.37979126 15.51658726 7.81210041 73.32900238 16.3657074 12.16505337 73.44343567 15.39545345
		 11.62068081 80.44411469 14.48336411 10.59228802 92.3143692 13.30171204 9.32097244 104.62606812 12.21257782
		 8.48409557 114.21130371 11.43357563 8.24175549 120.2348175 11.1482687 9.58279514 120.31538391 13.42149925
		 9.85112 114.35391235 13.74330902 10.75957489 104.87649536 14.58430862 13.23536682 80.7142868 17.061275482
		 13.65242767 73.65142059 18.06814003 14.28384018 65.47076416 18.72018433 12.7666893 65.31362915 16.012481689
		 18.80862045 73.73495483 12.26928425 17.80427742 80.64116669 11.4153204 16.011903763 92.43650055 10.23324585
		 13.94882202 104.72679901 9.29002666 12.64489937 114.40293884 8.98701572 11.93393517 120.32255554 8.52049637
		 14.1030426 120.47412109 10.13719559 14.85335922 114.6050415 10.71523762 16.21640396 105.026931763 11.11107731
		 20.50527382 80.9905777 13.43291378 21.3559742 73.99472046 14.39243984 22.37272644 65.68398285 14.74545479
		 19.77307129 65.50265503 12.61473942 16.24004555 65.32884216 14.89848423 18.2622757 65.49208832 17.42937851
		 17.50646782 73.81749725 16.80383301 16.90121651 80.85326385 15.79312229 13.50995064 104.94241333 13.23126698
		 12.40877914 114.4630127 12.68035698 12.0004491806 120.4395752 12.32066154 10.24693584 120.34898376 10.26897526
		 10.632617 114.31427002 10.56579876 11.67310619 104.6746521 11.056803703 13.35787582 92.37059784 12.12985897
		 14.77506924 80.54459381 13.39497757 15.52254391 73.5885849 14.30296612 19.19552422 66.27037048 -10.36377335
		 21.66266823 66.48468781 -12.63029957 20.93134308 74.52539825 -12.14583206 20.21833992 81.48169708 -10.82244968
		 17.76785278 105.82209015 -8.90216732 15.83634949 115.52731323 -7.63962793 12.8887558 121.28533936 -4.77966833
		 10.96515846 120.51733398 -3.36399531 13.65191746 114.96858215 -5.96986246 15.10078716 105.47507477 -7.029294014
		 16.36935997 93.14322662 -7.72765255 17.52700806 81.16884613 -8.70755959 18.46969795 74.23529053 -9.90054798
		 15.75733948 74.23794556 -11.56575394 15.094134331 81.22733307 -10.39221764 14.21181965 93.22126007 -9.4587698
		 13.22032261 105.55918121 -8.75306702 12.092695236 115.15182495 -7.65556145 9.71485043 120.54367065 -4.60661459
		 11.29424095 121.35284424 -6.35539055 13.90200806 115.73701477 -9.7100029 15.37480068 105.87755585 -11.0024461746
		 17.2911377 81.49710846 -12.84995937 17.71347809 74.49263763 -14.14910889 18.18932915 66.51572418 -14.76124859
		 16.25433731 66.32311249 -12.15125084 10.53027344 66.25994873 -13.23098755 11.63553619 66.41970062 -16.072961807
		 11.17299938 74.43772125 -15.60691738 11.15955639 81.54884338 -14.83002758 10.063297272 105.91123199 -13.23272324
		 9.13833332 115.73097229 -11.54929924 8.11573219 121.2046051 -7.79743767 7.097284317 120.38320923 -5.74583626
		 8.029035568 115.12337494 -9.15102291 8.81292725 105.62293243 -10.6444006 9.44806957 93.35357666 -11.37286091
		 9.8479681 81.35940552 -12.083712578 10.059893608 74.25088501 -12.79349613 -6.44997406 66.36665344 -13.7039299
		 -7.01530838 66.51506805 -16.6319828 -6.79519129 74.49419403 -16.25447845 -6.79874754 81.62879181 -15.60513401
		 -6.11171198 105.99099731 -14.26368618 -5.54117727 115.61289215 -12.38475418 -4.9706583 120.77788544 -8.83764648
		 -4.36002779 119.94484711 -6.66597939 -4.88202381 114.99529266 -9.86868095 -5.39979362 105.71215057 -11.5352211
		 -5.81271601 93.47088623 -12.19502258 -6.063958168 81.46688843 -12.75274086 -6.20868731 74.3303833 -13.35353756
		 -21.95751381 66.061340332 -9.70911312 -24.86954498 66.34456635 -11.69878674 -23.78646851 74.43994141 -10.86587811
		 -22.76377106 81.2872467 -9.25627613 -19.69296074 105.51152802 -6.68135548 -17.61675644 115.10134125 -5.16917133
		 -14.84553432 120.89319611 -3.20649385 -12.57783127 120.16426849 -2.12262964 -15.20465851 114.58815765 -3.92977691
		 -16.75995064 105.15946198 -5.23990154 -18.099023819 92.80123138 -6.0059037209 -19.68029404 80.88303375 -7.43321848
		 -20.91097069 74.070037842 -8.90643024 -25.48212624 65.71955872 4.29315138 -29.14129829 65.91007996 4.77020645
		 -28.29634857 74.0068359375 4.48726606 -26.97558022 80.92558289 4.3499651 -21.53663635 104.99808502 4.22546053
		 -18.48510933 114.4644928 4.51548052 -16.38453293 120.51797485 4.088046551;
	setAttr ".vt[332:497]" -13.77945137 120.036193848 3.74533892 -15.94924545 114.071838379 4.00069999695
		 -18.41188049 104.6198349 3.69200778 -21.02230835 92.39790344 3.77454305 -23.19053078 80.53646851 3.89518261
		 -24.66929626 73.70375061 4.021161556 -3.53952003 73.38964081 17.097623825 -3.44588065 80.47231293 16.43556786
		 -3.26035023 92.39672089 15.43318748 -3.000089645386 104.68748474 14.36331081 -2.77806234 114.15473175 12.98127079
		 -2.81188297 119.88446808 12.58714962 -3.18485546 119.98956299 15.1512413 -3.13935041 114.33044434 15.5772438
		 -3.36332536 104.93089294 17.04973793 -3.78855753 80.6739502 19.28078461 -3.82569742 73.54930115 19.99780273
		 -4.19921684 65.58642578 20.58097076 -3.90087152 65.46104431 17.63998795 24.89245987 66.4308548 -10.21117115
		 21.90231705 66.1950531 -8.33124733 20.89826202 74.23410797 -8.042888641 19.68339729 81.11798859 -6.90079355
		 18.26372337 93.068229675 -5.89948273 16.71061707 105.38155365 -5.20651627 14.92064476 114.73773193 -4.13014793
		 12.086064339 120.45890808 -2.013794422 14.34403229 121.17807007 -3.067107201 17.45514297 115.2673645 -5.38050699
		 19.8645153 105.75905609 -6.66927481 22.84204102 81.47103119 -8.63899136 23.84786415 74.55700684 -9.90792847
		 -9.91047573 109.38772583 14.90335369 -12.67979908 109.25878906 13.67559242 -15.86790752 109.25124359 11.43751335
		 -18.69677925 109.36940765 8.10970497 -20.078704834 109.52086639 4.36402082 -20.24929047 109.73320007 -0.84784627
		 -18.70101357 110.093261719 -5.95887995 -16.24571991 110.44329071 -8.80434132 -14.039019585 110.71927643 -10.79973984
		 -10.12088776 110.66246796 -12.17389202 -5.83912802 110.5880661 -13.36598682 -3.40362167 110.52283478 -13.469594
		 0.59322816 110.41577911 -13.63961983 5.35215855 110.52980804 -13.17794514 9.62137604 110.60280609 -12.42843533
		 14.67114353 110.58813477 -10.38495922 16.84503555 110.45896912 -8.29896545 18.71338654 110.30184937 -6.053543568
		 20.21479988 109.77281189 -0.2806977 19.86802292 109.69068909 3.91957021 17.66247559 109.7020874 9.010026932
		 15.56518173 109.60308838 10.92195129 12.9838438 109.49108887 12.96805191 10.3255434 109.40452576 14.18249893
		 6.84210396 109.34683228 15.38572025 0.13891983 109.38987732 16.18563461 -3.25631785 109.4217453 16.34622192
		 -6.61307335 109.40987396 15.884902 -10.86250114 99.70098877 16.046913147 -13.77759075 99.54374695 14.72250652
		 -17.40782166 99.51856995 12.23942089 -21.014284134 99.6494751 8.50811195 -22.83481407 99.82626343 4.23641825
		 -22.83259583 100.020141602 -1.62366915 -20.30164909 100.26498413 -7.097316265 -17.40662766 100.52893066 -9.97921658
		 -14.99721909 100.743927 -11.94185066 -10.86226559 100.75843811 -13.33982849 -6.31970501 100.76769257 -14.57323074
		 -3.69157028 100.76062775 -14.72865105 0.62139922 100.74904633 -14.98370266 5.76785612 100.71557617 -14.42902565
		 10.38069534 100.68082428 -13.57564545 15.82300472 100.62337494 -11.33878708 18.30951309 100.57108307 -9.24292469
		 20.50042915 100.51580048 -7.016550541 22.79946709 100.0911026 -0.95802927 22.44091797 99.97754669 4.051815033
		 19.58948326 99.93753815 9.52386475 17.22232437 99.85951996 11.54394341 14.32084274 99.76915741 13.7247448
		 11.36775684 99.6926651 15.082503319 7.48764992 99.6446991 16.4283371 0.13789466 99.69716644 17.3463707
		 -3.47923732 99.73329926 17.53546333 -7.21530914 99.72286987 17.056253433 -11.61922359 87.24234772 17.38611412
		 -15.0089683533 87.12640381 16.092470169 -19.29592896 87.13479614 13.42156696 -23.64188766 87.28990173 9.17076206
		 -25.66847229 87.46199036 4.29548454 -25.30657959 87.61547852 -2.32170486 -21.86312103 87.80974579 -8.37744713
		 -18.4707222 88.041007996 -11.2149601 -15.7685976 88.23030853 -13.014377594 -11.44722939 88.24623871 -14.2118063
		 -6.69125032 88.25795746 -15.26883125 -3.92372108 88.25411987 -15.40333462 0.61800557 88.24784088 -15.62405586
		 6.066536903 88.20989227 -15.16306686 10.96906662 88.16879272 -14.39598751 16.81856537 88.095924377 -12.26899719
		 19.57284355 88.062522888 -10.2070446 22.028596878 88.033058167 -8.0047950745 25.44783783 87.70471954 -1.6104188
		 25.47616577 87.64376068 4.40183401 22.19455147 87.60874176 10.54710197 19.45131111 87.51276398 12.71610641
		 16.088125229 87.39699554 15.022982597 12.66296291 87.28456879 16.34423447 8.21804142 87.20291138 17.62479401
		 0.12935671 87.23943329 18.46546555 -3.70523858 87.27857971 18.68336296 -7.7251687 87.26669312 18.29960251
		 -9.37105274 117.36976624 13.98786449 -11.96284008 117.42718506 12.87003231 -14.68970299 117.46330261 10.75572014
		 -16.62038422 117.57881165 7.60599327 -17.35515976 117.72080994 4.28555536 -17.29302979 117.91411591 0.05665984
		 -16.12605286 118.21692657 -4.11339712 -14.14309788 118.49195099 -6.47063732 -12.32644939 118.71363068 -8.093725204
		 -8.95790005 118.5586319 -9.36527061 -5.23428154 118.3912735 -10.47667789 -3.037486076 118.29984283 -10.59271908
		 0.56762111 118.1497879 -10.78315449 4.86990595 118.45420837 -10.24289322 8.58825207 118.67536926 -9.53108215
		 12.49922752 118.75790405 -7.90547419 14.25076675 118.62469482 -6.10118484 15.78160191 118.44688416 -4.13607216
		 17.25858879 117.94216919 0.30903912 17.41833115 117.8585968 3.97262144 16.24332619 117.82208252 8.41559505
		 14.44974613 117.76216125 10.40429783 12.18912983 117.67793274 12.48686886 9.70678139 117.56072998 13.57020378
		 6.43923235 117.46672058 14.63094902 0.081224382 117.41558838 15.2565937 -3.16382909 117.37463379 15.34808731
		 -6.28610659 117.36662292 14.91669941 20.2763195 96.89011383 9.74073315 23.23663712 96.92861176 4.12479734
		 23.49086952 97.029396057 -1.10135341 20.87570763 97.42154694 -7.22149372 18.62916565 97.47225189 -9.44402313
		 16.087509155 97.52266693 -11.53727531 10.56800461 97.59414673 -13.778018 5.87176228 97.6338501 -14.62084579
		 0.62540066 97.6701889 -15.15847015 -3.76632595 97.67952728 -14.90833187 -6.44245195 97.68521118 -14.75590706
		 -11.039450645 97.6680603 -13.53132439 -15.21582031 97.64472198 -12.14241314 -17.66699219 97.42925262 -10.21008205
		 -20.66086006 97.16880035 -7.34279203 -23.46378708 96.94812012 -1.77684414 -23.60092163 96.77415466 4.24288368
		 -21.73282242 96.60031128 8.65315056 -17.93488312 96.4641571 12.50923252 -14.13854313 96.48095703 15.040253639
		 -11.10782337 96.62481689 16.35720062 -7.37790442 96.65130615 17.35407257;
	setAttr ".vt[498:663]" -3.54764366 96.66598511 17.82210732 0.13883835 96.62996674 17.63394928
		 7.69899464 96.57997131 16.72227669 11.72666836 96.63347626 15.37650299 14.79938507 96.71622467 14.015960693
		 17.81595612 96.81002045 11.79939175 -11.89345932 77.48979187 18.74035263 -15.71178341 77.42063904 17.54176903
		 -20.54376411 77.47235107 14.72482014 -25.40761566 77.64360809 9.92862606 -27.57036781 77.80982208 4.41179705
		 -27.1627655 77.98539734 -3.066490412 -23.2243309 78.20365143 -9.98113823 -19.28061676 78.36610413 -12.7989502
		 -16.16433907 78.47978973 -14.38433075 -11.69151211 78.44618225 -15.18745708 -6.79714632 78.41583252 -15.89755726
		 -4.0012407303 78.41040039 -15.99054623 0.58705354 78.40148163 -16.14314842 6.11163712 78.36896515 -15.79146481
		 11.16561127 78.34645844 -15.17989063 17.48133278 78.34274292 -13.43501091 20.53943253 78.34902954 -11.41841507
		 23.29500008 78.35739136 -9.21044064 27.36268616 78.052452087 -2.2865324 27.62062263 78.024871826 4.78508997
		 23.92730904 77.96868896 11.5966444 20.88837433 77.84008789 13.86502361 17.17378235 77.68480682 16.24828148
		 13.42318439 77.53363037 17.51470375 8.60476589 77.41181946 18.67939568 0.10678502 77.42192078 19.35049057
		 -3.80528283 77.46546173 19.60368538 -7.91922522 77.48312378 19.4322567 22.71258736 84.91622162 10.8133297
		 26.085124969 84.9504776 4.49432898 25.98260307 84.99968719 -1.77416408 22.36524582 85.31731415 -8.26726151
		 19.8399868 85.33899689 -10.46173477 17.01414299 85.36493683 -12.50943184 11.047904015 85.42907715 -14.57561684
		 6.096096516 85.46753693 -15.31106663 0.61152506 85.5043869 -15.74435425 -3.95381856 85.51062012 -15.53536415
		 -6.73573923 85.51442719 -15.40801144 -11.53632736 85.51084137 -14.43074894 -15.90393162 85.50466156 -13.32515526
		 -18.7062664 85.32904816 -11.57329178 -22.23586464 85.11034393 -8.74115849 -25.82354927 84.91329956 -2.49711704
		 -26.2094326 84.75683594 4.31803179 -24.13385201 84.58370972 9.33772278 -19.63669586 84.42243958 13.70629597
		 -15.2107935 84.40679932 16.41642189 -11.71537399 84.5174942 17.70317841 -7.79315138 84.53759766 18.58242226
		 -3.7397213 84.54519653 18.93061066 0.12386966 84.5043869 18.6968689 8.34101868 84.47309875 17.88822746
		 12.89985657 84.56542206 16.6409874 16.42462921 84.68881989 15.34171009 19.88750267 84.81351471 13.012763023
		 -12.17595959 69.95201874 19.75866318 -16.29816818 69.99302673 18.64435577 -21.42472839 70.033485413 15.6954689
		 -26.4940567 70.16297913 10.59624386 -28.68539429 70.27877045 4.61754179 -28.31395531 70.43245697 -3.58399487
		 -24.28515816 70.71250916 -11.24938107 -19.97718048 70.8258667 -14.095824242 -16.51856613 70.8776474 -15.51703453
		 -11.90970421 70.84732056 -16.00091362 -6.89654207 70.82028961 -16.42829704 -4.088473797 70.81622314 -16.4832325
		 0.51977998 70.80955505 -16.57338524 6.18692255 70.76184082 -16.30256844 11.38597107 70.74590302 -15.82150364
		 17.93257904 70.81974792 -14.43096161 21.26807594 70.82313538 -12.36889839 24.32884026 70.81539917 -10.047552109
		 28.68579674 70.59018707 -2.72506261 29.033159256 70.51013947 4.9540329 25.098794937 70.34275818 12.12039566
		 21.8241291 70.16812134 14.55498123 17.85447502 69.98414612 17.09185791 13.94315529 69.88472748 18.36836624
		 8.91393852 69.81423187 19.50895691 0.05891319 69.84980011 20.059484482 -3.99768066 69.88287354 20.26631737
		 -8.1747303 69.92051697 20.25849915 -10.63338947 102.5739212 15.75712204 -13.44049168 102.40415955 14.42575169
		 -16.91558838 102.37113953 11.98743725 -20.34322357 102.49716187 8.37265587 -22.11932755 102.67669678 4.23037958
		 -22.24310493 102.88919067 -1.48061514 -19.96617126 103.15660095 -6.86805916 -17.16346931 103.42378998 -9.76360416
		 -14.79306221 103.63835907 -11.75453568 -10.6967926 103.64464569 -13.16098976 -6.20507097 103.646492 -14.40262699
		 -3.62175441 103.63815308 -14.56084156 0.61766207 103.62449646 -14.82048225 5.67081642 103.59367371 -14.24987984
		 10.20576382 103.56354523 -13.38664341 15.57597828 103.51920319 -11.15341187 18.010976791 103.46517181 -9.055117607
		 20.14994812 103.4056015 -6.82515001 22.15374184 102.95050812 -0.82417721 21.69777679 102.82501984 3.98365426
		 18.94802856 102.78360748 9.32132149 16.66791344 102.7075119 11.30537224 13.87392139 102.62038422 13.45276737
		 11.032559395 102.54972076 14.80792332 7.29026842 102.50693512 16.15381622 0.13701254 102.56170654 17.077791214
		 -3.41535187 102.59793854 17.26775742 -7.06345892 102.59148407 16.7781105 -9.613307 111.8666687 14.5610733
		 -12.41042995 111.76599121 13.39386177 -15.50952721 111.77612305 11.24652767 -18.087333679 111.8921051 8.025139809
		 -19.27091026 112.026802063 4.44079447 -19.41056633 112.23065948 -0.56179619 -18.15140152 112.63188934 -5.55857611
		 -15.84694099 113.026329041 -8.3701334 -13.71334839 113.33654022 -10.35523224 -9.87646198 113.24846649 -11.7076664
		 -5.68809605 113.13515472 -12.86859798 -3.31426239 113.038963318 -12.94068527 0.58137703 112.88114166 -13.05898571
		 5.21938753 113.074195862 -12.66485023 9.37652016 113.20228577 -11.98280144 14.28126621 113.19810486 -10.042821884
		 16.3337307 113.028121948 -7.96474648 18.075580597 112.81889343 -5.71238184 19.43185997 112.2625885 -0.039967403
		 19.18954086 112.20986938 3.91482282 17.23963356 112.25115967 8.9289484 15.20435619 112.13858032 10.81716728
		 12.69234085 112.011352539 12.82221699 10.085058212 111.91337585 13.95987415 6.68285465 111.84507751 15.0840168
		 0.14037538 111.88058472 15.81250954 -3.19702673 111.90997314 15.95642376 -6.43204689 111.89334106 15.51551056
		 -11.52540302 89.90113068 17.076738358 -14.81203842 89.78009033 15.77637005 -18.96342468 89.78141785 13.14374256
		 -23.16184998 89.93049622 9.0078477859 -25.14063263 90.10154724 4.27348423 -24.80213737 90.25213623 -2.1505456
		 -21.49941826 90.4437027 -8.022555351 -18.2408886 90.68723297 -10.86531925 -15.63654613 90.88990021 -12.71113586
		 -11.36029148 90.91530609 -13.99817371 -6.64784241 90.9349823 -15.13302708 -3.89435363 90.93110657 -15.27450275
		 0.62432909 90.9247818 -15.50667477 6.037693501 90.88574982 -15.018654823 10.89214325 90.84210205 -14.22071266
		 16.62772942 90.76067352 -12.03439045 19.31217384 90.72000885 -9.95853138 21.70010948 90.68297577 -7.74869013
		 24.92603493 90.34418488 -1.45064378 24.88197327 90.27176666 4.31158113;
	setAttr ".vt[664:829]" 21.68907547 90.23600006 10.28732586 19.025695801 90.14661407 12.42664337
		 15.75977993 90.039527893 14.71198177 12.43181133 89.93781281 16.054677963 8.098046303 89.86656189 17.36774826
		 0.1347104 89.90816498 18.23967171 -3.67159295 89.94567871 18.44211006 -7.65883541 89.92959595 18.023639679
		 18.029500961 107.48950195 9.080408096 20.4569416 107.50404358 3.92369294 20.8943882 107.61170959 -0.4896479
		 19.2670002 108.11709595 -6.34966755 17.28884506 108.22894287 -8.58906364 15.0095539093 108.32267761 -10.68192482
		 9.83390999 108.34647369 -12.81524277 5.46740389 108.32128143 -13.62330532 0.60351545 108.27585602 -14.14360809
		 -3.48118401 108.33882904 -13.92868423 -5.97022152 108.37719727 -13.797719 -10.33304596 108.41782379 -12.57857037
		 -14.32169914 108.44749451 -11.18556786 -16.591856 108.20123291 -9.1812315 -19.17807198 107.88977051 -6.30634165
		 -20.97729492 107.56542969 -1.096134901 -20.77987099 107.34571838 4.29738331 -19.22577095 107.17970276 8.18311214
		 -16.17897797 107.059661865 11.60329437 -12.91361046 107.082527161 13.92013359 -10.16841221 107.23600006 15.2004528
		 -6.77020264 107.25426483 16.20553207 -3.30778098 107.26195526 16.68456459 0.13765681 107.22794342 16.50950813
		 6.98033237 107.17835999 15.64760017 10.53428364 107.22686768 14.37574005 13.23686504 107.30348206 13.094637871
		 15.87837315 107.40226746 11.012907028 20.98862076 93.72968292 9.96564102 24.061864853 93.76662445 4.2004838
		 24.20791435 93.85414886 -1.24999297 21.26490211 94.21256256 -7.43403912 18.96067238 94.25850677 -9.65257835
		 16.36181831 94.30699921 -11.74312782 10.76225662 94.39302063 -13.98789597 5.97951937 94.43786621 -14.81977844
		 0.62954956 94.47716522 -15.33971977 -3.84385419 94.48416138 -15.094677925 -6.56975126 94.4884491 -14.94535637
		 -11.22320557 94.46305084 -13.72992325 -15.44253445 94.43061066 -12.35041904 -17.93701172 94.21463776 -10.44951153
		 -21.033397675 93.95781708 -7.59737062 -24.11838341 93.76219177 -1.93569899 -24.39543915 93.60888672 4.24958801
		 -22.47800446 93.43807983 8.80356693 -18.48148918 93.29649353 12.78904724 -14.51287937 93.30458832 15.36978149
		 -11.36224365 93.43454742 16.67899323 -7.54652929 93.46585083 17.66293335 -3.61858606 93.48495483 18.11937714
		 0.13981712 93.44904327 17.93218803 7.9181776 93.40161133 17.027114868 12.098887444 93.46086884 15.68140316
		 15.2956686 93.55008698 14.31797218 18.43160057 93.64745331 12.064311981 4.50184679 65.53460693 20.29105377
		 4.055892944 65.39557648 17.37095642 3.85197091 73.31878662 16.68879509 3.76242876 80.4029541 15.97227287
		 3.55699348 92.32919312 15.041118622 3.23436546 104.62676239 13.95946789 3.020157337 114.12439728 12.72607803
		 2.88883686 120.080566406 12.44011211 3.29760599 120.17152405 14.99658203 3.37228537 117.45013428 15.13854027
		 3.45922279 114.28205872 15.30380249 3.52598882 111.85609436 15.64123344 3.59462452 109.36221313 15.98811436
		 3.65420032 107.19754791 16.28920555 3.71849918 104.86122894 16.61417389 3.78638244 102.52883911 16.83445358
		 3.86973619 99.66491699 17.1049366 3.95898747 96.59837341 17.39455414 4.05154705 93.41811371 17.69490433
		 4.11697817 89.87776947 18.0020866394 4.15716219 87.20938873 18.22701263 4.19834566 84.4746933 18.45752525
		 4.25667095 80.60157013 18.78399658 4.27518797 77.39585114 19.13369751 4.29778814 73.48305511 19.56052399
		 4.39174414 69.82327271 19.89688492 -24.88962364 73.79052734 0.54396307 -23.39632607 80.61157227 0.84126669
		 -21.26667404 92.4848175 1.14115667 -18.84109497 104.72963715 1.32151854 -16.48456764 114.15200043 1.89911401
		 -14.070293427 120.058319092 2.15990448 -16.67470741 120.61691284 2.1546998 -17.72159386 117.82074738 2.098992109
		 -18.94032288 114.56564331 2.034136295 -19.74167633 112.13219452 1.85418975 -20.56546783 109.63065338 1.66920948
		 -21.28051186 107.45932007 1.5086484 -22.05225563 105.11579132 1.33535409 -22.58188438 102.78656006 1.27749217
		 -23.23222542 99.92651367 1.20644236 -23.92857361 96.86410522 1.13036549 -24.65074539 93.68814087 1.051466703
		 -25.36417389 90.17941284 0.95191997 -25.87991524 87.54135132 0.8740465 -26.40846634 84.83773804 0.79423833
		 -27.1570549 81.0086364746 0.6812076 -27.7581749 77.90060425 0.54512525 -28.49188423 74.10703278 0.37903014
		 -28.89189911 70.35823059 0.37691236 -29.36066055 65.96525574 0.37443301 -25.71479797 65.75882721 0.53537691
		 -24.96566772 65.68861389 6.84272623 -28.45401764 65.87734985 7.77207756 -28.0019397736 70.22364807 7.56099653
		 -27.61616135 73.93262482 7.38087034 -26.90051842 77.73070526 7.13539743 -26.31420326 80.842453 6.93428373
		 -25.58107948 84.67440796 6.80499125 -25.063444138 87.38006592 6.71370125 -24.55835915 90.020126343 6.62462568
		 -23.84236145 93.52758789 6.51486349 -23.071332932 96.69140625 6.4397521 -22.32786751 99.74211121 6.36732435
		 -21.63352966 102.59124756 6.29968214 -21.068059921 104.91156769 6.24459314 -20.39974403 107.26669312 6.24456739
		 -19.78053856 109.44876862 6.24454308 -19.067157745 111.96266937 6.24451685 -18.37320518 114.40814209 6.24449396
		 -17.36503983 117.6532135 5.96365595 -16.49902916 120.44073486 5.72241306 -13.95699692 120.034210205 5.081208706
		 -15.82876968 114.048995972 5.44930887 -18.11265945 104.54973602 5.35161877 -20.63667107 92.31988525 5.65428638
		 -22.71287537 80.45698547 6.050300598 -24.16166306 73.63051605 6.46656179 -24.4216938 65.79938507 13.77427864
		 -21.52522659 65.61784363 11.90764523 -20.75970078 73.46463013 11.43704128 -19.52214622 80.29039001 10.42938995
		 -17.84896278 92.17290497 9.49201584 -15.75313854 104.42908478 8.70971966 -14.092671394 114.019439697 8.33300686
		 -12.91776562 120.055557251 7.85139132 -15.21718979 120.29344177 9.20515919 -15.78372765 117.51730347 9.47997189
		 -16.44325829 114.28546143 9.79988861 -16.90604019 111.83035278 9.93728256 -17.38177681 109.30648041 10.078523636
		 -17.79471207 107.11578369 10.20112324 -18.24039268 104.7513504 10.33344936 -18.70934105 102.43005371 10.49430561
		 -19.28516579 99.57975769 10.69182205 -19.90172958 96.52778625 10.90330887 -20.54115677 93.3626709 11.1226368
		 -21.1174736 89.85108948 11.40702343 -21.51893806 87.20730591 11.63113689 -21.93038368 84.49781799 11.86081696
		 -22.51310349 80.66040039 12.18610954 -23.0088577271 77.55239868 12.6794548;
	setAttr ".vt[830:987]" -23.61395264 73.75889587 13.2816143 -23.98586464 70.094017029 13.50845623
		 -17.18411255 65.59893799 14.91563606 -16.47529793 73.36309052 14.39408398 -15.61333942 80.22657776 13.10091305
		 -14.4675169 92.13655853 11.88073826 -12.94765282 104.4230423 10.80014229 -11.83209229 114.022369385 10.018317223
		 -11.24110413 120.086517334 9.57084751 -13.15968513 120.21665955 11.47704315 -13.44013309 117.44500732 11.71501827
		 -13.76661491 114.21841431 11.99205303 -14.071368217 111.77099609 12.22255802 -14.38465118 109.25506592 12.45951748
		 -14.65658092 107.071250916 12.66520214 -14.95006752 104.71425629 12.88719845 -15.28693199 102.38786316 13.11088943
		 -15.70056915 99.53132629 13.38555527 -16.14347267 96.47265625 13.67965508 -16.60279846 93.3006134 13.98465443
		 -16.99213028 89.7807312 14.3656435 -17.25594902 87.1305542 14.66285896 -17.52632141 84.414505 14.96746063
		 -17.90924644 80.56781006 15.39886475 -18.2276516 77.44615173 16.040103912 -18.61628342 73.63595581 16.8227787
		 -18.95937157 70.012992859 17.077600479 -19.36141586 65.76746368 17.37620926 23.32420158 73.87123871 7.67279243
		 21.89770508 80.72234344 7.10219765 19.64085388 92.51052094 6.33947515 17.13220978 104.77495575 5.76485014
		 15.21321583 114.37786865 5.71532822 13.766572 120.23316956 5.45999908 16.37347603 120.53739929 6.2734828
		 17.087041855 117.83912659 6.44740057 17.91773605 114.69796753 6.6498642 18.4451828 112.23188782 6.69406033
		 18.98739243 109.69677734 6.73949671 19.45802879 107.49630737 6.77893972 19.96598625 105.12133026 6.82150888
		 20.52705383 102.80295563 6.935359 21.21599007 99.9562149 7.075152874 21.95366669 96.90808868 7.2248354
		 22.71869659 93.74694061 7.38006639 23.47502327 90.25269318 7.60342026 24.02192688 87.62509918 7.78403759
		 24.58241844 84.93219757 7.96914244 25.37623024 81.11830902 8.23130512 25.9469223 77.99491882 8.52246475
		 26.64348793 74.18261719 8.87784576 27.23096275 70.4209137 8.88054085 27.919384 66.012817383 8.88369751
		 24.5450592 65.78904724 7.69554043 25.095821381 73.89419556 1.37189102 23.48807526 80.74816132 1.48474717
		 21.17900848 92.5918045 1.56118369 18.62417412 104.84090424 1.6134938 16.19706345 114.24650574 2.072351933
		 14.026676178 120.18510437 2.28183055 16.70261383 120.67170715 2.31606078 17.78347397 117.89950562 2.24041009
		 19.041751862 114.67225647 2.15233874 19.75149918 112.23568726 2.040059566 20.48111343 109.730896 1.92464101
		 21.11441994 107.55674744 1.8244611 21.79794502 105.21019745 1.7163347 22.36431885 102.88645172 1.69131124
		 23.059772491 100.033119202 1.66058326 23.80443001 96.97792816 1.62767899 24.5766983 93.80945587 1.59355366
		 25.34688377 90.30722809 1.55204451 25.90563965 87.67362213 1.51990402 26.4782753 84.97457123 1.4869647
		 27.28929901 81.15194702 1.44031239 27.93769836 78.038360596 1.38457799 28.72911453 74.23806 1.31655073
		 29.30645561 70.54932404 1.25615108 29.98300743 66.22672272 1.18537188 26.30138206 65.96653748 1.2570442
		 27.40977669 66.36546326 -6.76430559 24.073944092 66.1125946 -5.47131968 22.98564911 74.063415527 -5.23078775
		 21.59323883 80.94133759 -4.38667917 19.78966331 92.85810089 -3.59566164 17.78919601 105.13832855 -3.03574276
		 15.6361599 114.47439575 -2.081078529 13.0090246201 120.31097412 -0.92937589 15.45865345 120.95492554 -1.60792029
		 16.78152847 118.18954468 -2.18216515 18.32154655 114.97024536 -2.85067296 19.013961792 112.53526306 -3.13273883
		 19.72576523 110.03213501 -3.42269444 20.34360886 107.85943604 -3.67437196 21.010442734 105.51442719 -3.9460125
		 21.41846275 103.17357635 -4.077991962 21.91947556 100.29927826 -4.24005127 22.45593262 97.22161102 -4.41357899
		 23.01227951 94.029823303 -4.59354019 23.59172821 90.51024628 -4.85007095 24.018777847 87.86566925 -5.057059765
		 24.45643044 85.15538788 -5.2691946 25.076280594 81.3168335 -5.56963921 25.6157856 78.20191193 -5.99272394
		 26.27428246 74.3999939 -6.50912905 26.7971096 70.70057678 -6.62662172 13.079606056 74.24415588 -12.34181595
		 12.63280869 81.2906723 -11.39066887 11.98183346 93.28470612 -10.5639658 11.16122532 105.58975983 -9.84735489
		 10.19843292 115.13818359 -8.56001091 8.51405334 120.46673584 -5.3402319 9.82444859 121.28175354 -7.23422384
		 10.67818451 118.71832275 -8.87233257 11.67205906 115.7341156 -10.77933407 11.98366833 113.20010376 -11.16043377
		 12.30400085 110.59516907 -11.55220222 12.58204746 108.33410645 -11.89225197 12.88214493 105.8937149 -12.25926971
		 13.055168152 103.54047394 -12.41165257 13.26762199 100.65091705 -12.59876537 13.49510479 97.55693817 -12.79911709
		 13.73102379 94.34824371 -13.0068998337 13.93170452 90.79972076 -13.27013302 14.067915916 88.130867 -13.47628593
		 14.20750904 85.39571381 -13.68756485 14.40521908 81.52191925 -13.98679638 14.5071106 78.34452057 -14.45906448
		 14.63147449 74.46630859 -15.035497665 14.84763718 70.7843399 -15.28509426 15.10093975 66.46968079 -15.57758045
		 13.56384087 66.29283142 -12.8563385 -15.76460934 120.81002045 -1.75518906 -13.3448782 120.12567902 -1.012262464
		 -15.97885132 114.42472076 -2.33799076 -17.85175514 105.011421204 -3.43036819 -19.6042099 92.69483185 -4.042532921
		 -21.41724968 80.79199219 -5.13753271 -22.77286339 73.98027039 -6.25766182 -23.72448158 65.94108582 -6.81968069
		 -26.96283913 66.19629669 -8.25168324 -26.42532539 70.58583069 -7.93889666 -25.96664047 74.3316803 -7.67197657
		 -25.32362366 78.10491943 -7.010253429 -24.79680634 81.19631958 -6.46810627 -24.17648888 85.021209717 -6.073625565
		 -23.73851013 87.72186279 -5.79509163 -23.31114006 90.35705566 -5.52331161 -22.7466259 93.8693161 -5.19327354
		 -22.24650002 97.068969727 -4.98199606 -21.76425934 100.15423584 -4.77827263 -21.31387901 103.035644531 -4.58801126
		 -20.94709396 105.38225555 -4.43306303 -20.30968285 107.74305725 -4.10646725 -19.71911049 109.9303894 -3.80386591
		 -19.03871727 112.45038605 -3.45524573 -18.37685204 114.90174103 -3.11611629 -16.97166634 118.079933167 -2.38403869;
	setAttr -s 1976 ".ed";
	setAttr ".ed[0:165]"  207 195 1 195 350 0 350 338 1 338 207 1 220 208 1 208 729 0
		 729 730 1 730 220 1 194 182 1 182 37 0 37 36 1 36 194 1 233 221 1 221 259 1 259 247 1
		 247 233 0 246 234 1 234 39 1 39 38 1 38 246 0 883 858 1 858 41 1 41 40 1 40 883 0
		 909 884 1 884 43 1 43 42 1 42 909 0 911 912 1 912 353 1 353 352 1 352 911 0 353 272 1
		 272 260 1 260 352 0 298 286 1 286 961 0 961 936 1 936 298 1 90 78 1 78 45 1 45 44 0
		 44 90 0 103 91 1 91 311 1 311 299 1 299 103 0 116 104 1 104 47 1 47 46 1 46 116 0
		 129 117 1 117 46 0 47 129 1 779 754 1 754 337 1 337 325 1 325 779 0 338 339 1 339 206 1
		 206 207 1 219 220 1 730 731 1 731 219 1 36 48 1 48 193 1 193 194 1 221 222 1 222 258 1
		 258 259 1 234 235 1 235 49 1 49 39 1 858 859 1 859 50 1 50 41 1 884 885 1 885 51 1
		 51 43 1 912 913 1 913 354 1 354 353 1 354 271 1 271 272 1 297 298 1 936 937 1 937 297 1
		 78 79 1 79 52 1 52 45 0 91 92 1 92 310 1 310 311 1 104 105 1 105 53 1 53 47 1 53 128 1
		 128 129 1 754 755 1 755 336 1 336 337 1 339 340 1 340 205 1 205 206 1 218 219 1 731 732 1
		 732 218 1 48 54 1 54 192 1 192 193 1 222 223 1 223 257 1 257 258 1 235 236 1 236 55 1
		 55 49 1 859 860 1 860 56 1 56 50 1 885 886 1 886 57 1 57 51 1 913 914 1 914 355 1
		 355 354 1 355 270 1 270 271 1 296 297 1 937 938 1 938 296 1 79 80 1 80 58 1 58 52 0
		 92 93 1 93 309 1 309 310 1 105 106 1 106 59 1 59 53 1 59 127 1 127 128 1 755 756 1
		 756 335 1 335 336 1 340 341 1 341 204 1 204 205 1 217 218 1 732 733 1 733 217 1 54 60 1
		 60 191 1 191 192 1 223 224 1 224 256 1 256 257 1 236 237 1 237 61 1 61 55 1 860 861 1
		 861 62 1 62 56 1 886 887 1 887 63 1 63 57 1 914 915 1;
	setAttr ".ed[166:331]" 915 356 1 356 355 1 356 269 1 269 270 1 295 296 1 938 939 1
		 939 295 1 80 81 1 81 64 1 64 58 0 93 94 1 94 308 1 308 309 1 106 107 1 107 65 1 65 59 1
		 65 126 1 126 127 1 756 757 1 757 334 1 334 335 1 341 342 1 342 203 1 203 204 1 216 217 1
		 733 734 1 734 216 1 60 66 1 66 190 1 190 191 1 224 225 1 225 255 1 255 256 1 237 238 1
		 238 67 1 67 61 1 861 862 1 862 68 1 68 62 1 887 888 1 888 69 1 69 63 1 915 916 1
		 916 357 1 357 356 1 357 268 1 268 269 1 294 295 1 939 940 1 940 294 1 81 82 1 82 70 1
		 70 64 0 94 95 1 95 307 1 307 308 1 107 108 1 108 71 1 71 65 1 71 125 1 125 126 1
		 757 758 1 758 333 1 333 334 1 342 343 1 343 202 0 202 203 1 215 216 1 734 735 1 735 215 0
		 66 72 1 72 189 0 189 190 1 225 226 1 226 254 0 254 255 1 238 239 1 239 73 0 73 67 1
		 862 863 1 863 74 0 74 68 1 888 889 1 889 75 0 75 69 1 916 917 1 917 358 0 358 357 1
		 358 267 0 267 268 1 293 294 1 940 941 1 941 293 0 82 83 1 83 76 0 76 70 0 95 96 1
		 96 306 0 306 307 1 108 109 1 109 77 0 77 71 1 77 124 0 124 125 1 758 759 1 759 332 0
		 332 333 1 196 585 1 585 586 1 586 349 1 349 196 0 209 584 1 584 753 1 753 728 1 728 209 0
		 183 587 1 587 560 1 560 1 1 1 183 0 582 583 1 583 232 1 232 248 0 248 582 1 580 581 1
		 581 245 1 245 2 0 2 580 1 881 882 1 882 4 0 4 579 1 579 881 1 907 908 1 908 6 0 6 578 1
		 578 907 1 577 935 1 935 910 1 910 351 0 351 577 1 576 577 1 351 261 0 261 576 1 287 574 1
		 574 959 1 959 960 1 960 287 0 572 573 1 573 89 1 89 8 0 8 572 0 570 571 1 571 102 1
		 102 300 0 300 570 1 568 569 1 569 115 1 115 10 0 10 568 1 118 567 1 567 568 1 10 118 0
		 564 777 1 777 778 1 778 326 0 326 564 1 529 530 1;
	setAttr ".ed[332:497]" 530 348 1 348 197 1 197 529 1 210 528 1 528 751 1 751 752 1
		 752 210 1 0 184 1 184 531 1 531 504 1 504 0 1 526 527 1 527 231 1 231 249 1 249 526 1
		 524 525 1 525 244 1 244 3 1 3 524 1 879 880 1 880 5 1 5 523 1 523 879 1 905 906 1
		 906 7 1 7 522 1 522 905 1 521 933 1 933 934 1 934 363 1 363 521 1 520 521 1 363 262 1
		 262 520 1 957 958 1 958 288 1 288 518 1 518 957 1 516 517 1 517 88 1 88 9 1 9 516 0
		 514 515 1 515 101 1 101 301 1 301 514 1 512 513 1 513 114 1 114 11 1 11 512 1 11 119 1
		 119 511 1 511 512 1 508 775 1 775 776 1 776 327 1 327 508 1 445 446 1 446 554 1 554 555 1
		 555 445 1 556 444 1 444 748 1 748 749 1 749 556 1 552 553 1 553 447 1 447 420 1 420 552 1
		 442 443 1 443 557 1 557 558 1 558 442 1 440 441 1 441 559 1 559 532 1 532 440 1 876 877 1
		 877 533 1 533 439 1 439 876 1 902 903 1 903 534 1 534 438 1 438 902 1 437 930 1 930 931 1
		 931 535 1 535 437 1 436 437 1 535 536 1 536 436 1 954 955 1 955 538 1 538 434 1 434 954 1
		 432 433 1 433 539 1 539 540 1 540 432 0 430 431 1 431 541 1 541 542 1 542 430 1 428 429 1
		 429 543 1 543 544 1 544 428 1 544 545 1 545 427 1 427 428 1 424 772 1 772 773 1 773 548 1
		 548 424 1 417 418 1 418 498 1 498 499 1 499 417 1 500 416 1 416 744 1 744 745 1 745 500 1
		 496 497 1 497 419 1 419 392 1 392 496 1 414 415 1 415 501 1 501 502 1 502 414 1 412 413 1
		 413 503 1 503 476 1 476 412 1 872 873 1 873 477 1 477 411 1 411 872 1 898 899 1 899 478 1
		 478 410 1 410 898 1 409 926 1 926 927 1 927 479 1 479 409 1 408 409 1 479 480 1 480 408 1
		 950 951 1 951 482 1 482 406 1 406 950 1 404 405 1 405 483 1 483 484 1 484 404 0 402 403 1
		 403 485 1 485 486 1 486 402 1 400 401 1 401 487 1 487 488 1 488 400 1;
	setAttr ".ed[498:663]" 488 489 1 489 399 1 399 400 1 396 768 1 768 769 1 769 492 1
		 492 396 1 389 390 1 390 694 1 694 695 1 695 389 1 696 388 1 388 740 1 740 741 1 741 696 1
		 692 693 1 693 391 1 391 364 1 364 692 1 386 387 1 387 697 1 697 698 1 698 386 1 384 385 1
		 385 699 1 699 672 1 672 384 1 868 869 1 869 673 1 673 383 1 383 868 1 894 895 1 895 674 1
		 674 382 1 382 894 1 381 922 1 922 923 1 923 675 1 675 381 1 380 381 1 675 676 1 676 380 1
		 946 947 1 947 678 1 678 378 1 378 946 1 376 377 1 377 679 1 679 680 1 680 376 0 374 375 1
		 375 681 1 681 682 1 682 374 1 372 373 1 373 683 1 683 684 1 684 372 1 684 685 1 685 371 1
		 371 372 1 368 764 1 764 765 1 765 688 1 688 368 1 473 474 1 474 345 1 345 200 1 200 473 1
		 213 472 1 472 737 1 737 738 1 738 213 1 24 187 1 187 475 1 475 448 1 448 24 1 470 471 1
		 471 228 1 228 252 1 252 470 1 468 469 1 469 241 1 241 25 1 25 468 1 865 866 1 866 26 1
		 26 467 1 467 865 1 891 892 1 892 27 1 27 466 1 466 891 1 465 919 1 919 920 1 920 360 1
		 360 465 1 464 465 1 360 265 1 265 464 1 943 944 1 944 291 1 291 462 1 462 943 1 460 461 1
		 461 85 1 85 28 1 28 460 0 458 459 1 459 98 1 98 304 1 304 458 1 456 457 1 457 111 1
		 111 29 1 29 456 1 29 122 1 122 455 1 455 456 1 452 761 1 761 762 1 762 330 1 330 452 1
		 349 350 1 195 196 1 208 209 1 728 729 1 1 37 1 182 183 1 232 233 1 247 248 1 245 246 1
		 38 2 1 882 883 1 40 4 1 908 909 1 42 6 1 910 911 1 352 351 1 260 261 1 960 961 1
		 286 287 1 89 90 1 44 8 0 102 103 1 299 300 1 115 116 1 46 10 1 117 118 1 778 779 1
		 325 326 1 201 202 1 343 344 1 344 201 0 214 215 1 735 736 1 736 214 0 188 189 1 72 30 1
		 30 188 0 253 254 1 226 227 1 227 253 0 31 73 1 239 240 1 240 31 0;
	setAttr ".ed[664:829]" 32 74 1 863 864 1 864 32 0 33 75 1 889 890 1 890 33 0
		 917 918 1 918 359 0 359 358 1 359 266 0 266 267 1 941 942 1 942 292 0 292 293 1 34 76 0
		 83 84 1 84 34 0 305 306 1 96 97 1 97 305 0 35 77 1 109 110 1 110 35 0 123 124 1 35 123 0
		 759 760 1 760 331 0 331 332 1 52 92 1 91 45 1 58 93 1 64 94 1 70 95 1 76 96 0 34 97 0
		 28 98 1 459 460 1 680 681 1 375 376 1 484 485 1 403 404 1 540 541 1 431 432 1 9 101 1
		 515 516 1 8 102 0 571 572 1 44 103 0 313 118 0 117 312 0 312 313 1 566 567 1 313 566 1
		 510 511 1 119 314 1 314 510 1 426 427 1 545 546 1 546 426 1 398 399 1 489 490 1 490 398 1
		 370 371 1 685 686 1 686 370 1 454 455 1 122 317 1 317 454 1 319 124 0 123 318 0 318 319 1
		 320 125 1 319 320 1 321 126 1 320 321 1 322 127 1 321 322 1 323 128 1 322 323 1 324 129 1
		 323 324 1 324 312 1 157 806 0 806 807 1 807 156 0 156 157 1 562 831 1 831 806 1 157 562 1
		 506 829 1 829 830 1 830 158 1 158 506 1 422 826 1 826 827 1 827 550 1 550 422 1 394 822 1
		 822 823 1 823 494 1 494 394 1 366 818 1 818 819 1 819 690 1 690 366 1 450 815 1 815 816 1
		 816 161 1 161 450 1 163 813 0 813 814 1 814 162 0 162 163 1 164 812 1 812 813 1 163 164 1
		 165 811 1 811 812 1 164 165 1 166 810 1 810 811 1 165 166 1 167 809 1 809 810 1 166 167 1
		 168 808 1 808 809 1 167 168 1 807 808 1 168 156 1 857 832 1 832 169 0 169 170 1 170 857 0
		 561 856 1 856 857 1 170 561 1 505 854 1 854 855 1 855 171 1 171 505 1 421 851 1 851 852 1
		 852 551 1 551 421 1 393 847 1 847 848 1 848 495 1 495 393 1 365 843 1 843 844 1 844 691 1
		 691 365 1 449 840 1 840 841 1 841 174 1 174 449 1 838 839 1 839 175 0 175 176 1 176 838 0
		 837 838 1 176 177 1 177 837 1 836 837 1 177 178 1;
	setAttr ".ed[830:995]" 178 836 1 835 836 1 178 179 1 179 835 1 834 835 1 179 180 1
		 180 834 1 833 834 1 180 181 1 181 833 1 832 833 1 181 169 1 169 37 0 1 170 0 560 561 1
		 504 505 1 171 0 1 420 421 1 551 552 1 392 393 1 495 496 1 364 365 1 691 692 1 448 449 1
		 174 24 1 72 176 0 175 30 0 66 177 1 60 178 1 54 179 1 48 180 1 36 181 1 232 209 0
		 208 233 0 583 584 1 527 528 1 210 231 1 443 444 1 556 557 1 415 416 1 500 501 1 387 388 1
		 696 697 1 471 472 1 213 228 1 226 215 0 214 227 0 225 216 1 224 217 1 223 218 1 222 219 1
		 221 220 1 245 248 0 247 246 0 581 582 1 525 526 1 249 244 1 441 442 1 558 559 1 413 414 1
		 502 503 1 385 386 1 698 699 1 469 470 1 252 241 1 239 254 0 253 240 0 238 255 1 237 256 1
		 236 257 1 235 258 1 234 259 1 284 261 0 260 285 0 285 284 1 575 576 1 284 575 1 519 520 1
		 262 283 1 283 519 1 435 436 1 536 537 1 537 435 1 407 408 1 480 481 1 481 407 1 379 380 1
		 676 677 1 677 379 1 463 464 1 265 280 1 280 463 1 278 267 0 266 279 0 279 278 1 277 268 1
		 278 277 1 276 269 1 277 276 1 275 270 1 276 275 1 274 271 1 275 274 1 273 272 1 274 273 1
		 273 285 1 89 287 0 286 90 0 573 574 1 517 518 1 288 88 1 433 434 1 538 539 1 405 406 1
		 482 483 1 377 378 1 678 679 1 461 462 1 291 85 1 83 293 0 292 84 0 82 294 1 81 295 1
		 80 296 1 79 297 1 78 298 1 115 300 0 299 116 0 569 570 1 513 514 1 301 114 1 429 430 1
		 542 543 1 401 402 1 486 487 1 373 374 1 682 683 1 457 458 1 304 111 1 109 306 0 305 110 0
		 108 307 1 107 308 1 106 309 1 105 310 1 104 311 1 969 970 1 970 313 0 312 969 0 970 971 1
		 971 566 1 972 973 1 973 510 1 314 972 1 975 976 1 976 426 1 546 975 1 979 980 1 980 398 1
		 490 979 1 983 984 1 984 370 1 686 983 1 986 987 1 987 454 1 317 986 1;
	setAttr ".ed[996:1161]" 962 963 1 963 319 0 318 962 0 963 964 1 964 320 1 964 965 1
		 965 321 1 965 966 1 966 322 1 966 967 1 967 323 1 967 968 1 968 324 1 968 969 1 780 781 1
		 781 326 0 325 780 0 781 782 1 782 564 1 783 784 1 784 508 1 327 783 1 786 787 1 787 424 1
		 548 786 1 790 791 1 791 396 1 492 790 1 794 795 1 795 368 1 688 794 1 797 798 1 798 452 1
		 330 797 1 799 800 1 800 332 0 331 799 0 800 801 1 801 333 1 801 802 1 802 334 1 802 803 1
		 803 335 1 803 804 1 804 336 1 804 805 1 805 337 1 805 780 1 338 194 1 193 339 1 192 340 1
		 191 341 1 190 342 1 189 343 0 188 344 0 187 345 1 474 475 1 693 694 1 390 391 1 497 498 1
		 418 419 1 553 554 1 446 447 1 184 348 1 530 531 1 586 587 1 183 349 0 182 350 0 616 617 1
		 617 365 1 364 616 1 617 842 1 842 843 1 618 817 1 817 818 1 366 618 1 795 796 1 796 620 1
		 620 368 1 620 763 1 763 764 1 984 985 1 985 622 1 622 370 1 622 623 1 623 371 1 623 624 1
		 624 372 1 624 625 1 625 373 1 625 626 1 626 374 1 626 627 1 627 375 1 627 628 1 628 376 0
		 628 629 1 629 377 1 629 630 1 630 378 1 945 946 1 630 945 1 631 632 1 632 380 1 379 631 1
		 632 633 1 633 381 1 633 921 1 921 922 1 893 894 1 382 634 1 634 893 1 867 868 1 383 635 1
		 635 867 1 636 637 1 637 385 1 384 636 1 637 638 1 638 386 1 638 639 1 639 387 1 639 640 1
		 640 388 1 640 739 1 739 740 1 641 642 1 642 390 1 389 641 1 642 643 1 643 391 1 643 616 1
		 588 589 1 589 393 1 392 588 1 589 846 1 846 847 1 590 821 1 821 822 1 394 590 1 791 792 1
		 792 592 1 592 396 1 592 767 1 767 768 1 980 981 1 981 594 1 594 398 1 594 595 1 595 399 1
		 595 596 1 596 400 1 596 597 1 597 401 1 597 598 1 598 402 1 598 599 1 599 403 1 599 600 1
		 600 404 0 600 601 1 601 405 1 601 602 1 602 406 1 949 950 1 602 949 1;
	setAttr ".ed[1162:1327]" 603 604 1 604 408 1 407 603 1 604 605 1 605 409 1 605 925 1
		 925 926 1 897 898 1 410 606 1 606 897 1 871 872 1 411 607 1 607 871 1 608 609 1 609 413 1
		 412 608 1 609 610 1 610 414 1 610 611 1 611 415 1 611 612 1 612 416 1 612 743 1 743 744 1
		 613 614 1 614 418 1 417 613 1 614 615 1 615 419 1 615 588 1 644 645 1 645 421 1 420 644 1
		 645 850 1 850 851 1 646 825 1 825 826 1 422 646 1 787 788 1 788 648 1 648 424 1 648 771 1
		 771 772 1 976 977 1 977 650 1 650 426 1 650 651 1 651 427 1 651 652 1 652 428 1 652 653 1
		 653 429 1 653 654 1 654 430 1 654 655 1 655 431 1 655 656 1 656 432 0 656 657 1 657 433 1
		 657 658 1 658 434 1 953 954 1 658 953 1 659 660 1 660 436 1 435 659 1 660 661 1 661 437 1
		 661 929 1 929 930 1 901 902 1 438 662 1 662 901 1 875 876 1 439 663 1 663 875 1 664 665 1
		 665 441 1 440 664 1 665 666 1 666 442 1 666 667 1 667 443 1 667 668 1 668 444 1 668 747 1
		 747 748 1 669 670 1 670 446 1 445 669 1 670 671 1 671 447 1 671 644 1 175 449 1 448 30 1
		 839 840 1 814 815 1 450 162 1 331 452 1 798 799 1 760 761 1 318 454 1 987 962 1 123 455 1
		 35 456 1 110 457 1 305 458 1 97 459 1 34 460 0 84 461 1 292 462 1 942 943 1 266 464 1
		 463 279 1 359 465 1 918 919 1 890 891 1 466 33 1 864 865 1 467 32 1 240 469 1 468 31 1
		 253 470 1 227 471 1 214 472 1 736 737 1 344 474 1 473 201 1 188 475 1 873 874 1 874 701 1
		 701 477 1 899 900 1 900 702 1 702 478 1 927 928 1 928 703 1 703 479 1 703 704 1 704 480 1
		 704 705 1 705 481 1 951 952 1 952 706 1 706 482 1 706 707 1 707 483 1 707 708 1 708 484 0
		 708 709 1 709 485 1 709 710 1 710 486 1 710 711 1 711 487 1 711 712 1 712 488 1 712 713 1
		 713 489 1 713 714 1 714 490 1 978 979 1 714 978 1 769 770 1 770 716 1;
	setAttr ".ed[1328:1493]" 716 492 1 789 790 1 716 789 1 823 824 1 824 718 1 718 494 1
		 848 849 1 849 719 1 719 495 1 719 720 1 720 496 1 720 721 1 721 497 1 721 722 1 722 498 1
		 722 723 1 723 499 1 724 500 1 745 746 1 746 724 1 724 725 1 725 501 1 725 726 1 726 502 1
		 726 727 1 727 503 1 727 700 1 700 476 1 172 505 1 504 12 1 12 172 1 172 853 1 853 854 1
		 828 829 1 506 159 1 159 828 1 328 508 1 784 785 1 785 328 1 774 775 1 328 774 1 315 510 1
		 973 974 1 974 315 1 120 511 1 315 120 1 120 17 1 17 512 1 113 513 1 17 113 1 302 514 1
		 113 302 1 100 515 1 302 100 1 100 16 1 16 516 0 87 517 1 16 87 1 289 518 1 87 289 1
		 956 957 1 289 956 1 263 520 1 519 282 1 282 263 1 362 521 1 263 362 1 932 933 1 362 932 1
		 904 905 1 522 15 1 15 904 1 878 879 1 523 14 1 14 878 1 243 525 1 524 13 1 13 243 1
		 250 526 1 243 250 1 230 527 1 250 230 1 211 528 1 230 211 1 211 750 1 750 751 1 347 530 1
		 529 198 1 198 347 1 347 185 1 185 531 1 185 12 1 877 878 1 14 533 1 903 904 1 15 534 1
		 931 932 1 362 535 1 263 536 1 282 537 1 955 956 1 289 538 1 87 539 1 16 540 0 100 541 1
		 302 542 1 113 543 1 17 544 1 120 545 1 315 546 1 974 975 1 773 774 1 328 548 1 785 786 1
		 827 828 1 159 550 1 852 853 1 172 551 1 12 552 1 185 553 1 347 554 1 198 555 1 211 556 1
		 749 750 1 230 557 1 250 558 1 243 559 1 13 532 1 560 0 1 171 561 1 855 856 1 830 831 1
		 562 158 1 327 564 1 782 783 1 776 777 1 314 566 1 971 972 1 119 567 1 11 568 1 114 569 1
		 301 570 1 101 571 1 9 572 0 88 573 1 288 574 1 958 959 1 262 576 1 575 283 1 363 577 1
		 934 935 1 906 907 1 578 7 1 880 881 1 579 5 1 244 581 1 580 3 1 249 582 1 231 583 1
		 210 584 1 752 753 1 585 197 1 348 586 1 184 587 1 173 589 1 588 18 1;
	setAttr ".ed[1494:1659]" 18 173 1 173 845 1 845 846 1 820 821 1 590 160 1 160 820 1
		 329 592 1 792 793 1 793 329 1 766 767 1 329 766 1 316 594 1 981 982 1 982 316 1 121 595 1
		 316 121 1 121 23 1 23 596 1 112 597 1 23 112 1 303 598 1 112 303 1 99 599 1 303 99 1
		 99 22 1 22 600 0 86 601 1 22 86 1 290 602 1 86 290 1 948 949 1 290 948 1 264 604 1
		 603 281 1 281 264 1 361 605 1 264 361 1 924 925 1 361 924 1 896 897 1 606 21 1 21 896 1
		 870 871 1 607 20 1 20 870 1 242 609 1 608 19 1 19 242 1 251 610 1 242 251 1 229 611 1
		 251 229 1 212 612 1 229 212 1 212 742 1 742 743 1 346 614 1 613 199 1 199 346 1 346 186 1
		 186 615 1 186 18 1 174 617 1 616 24 1 841 842 1 816 817 1 618 161 1 330 620 1 796 797 1
		 762 763 1 317 622 1 985 986 1 122 623 1 29 624 1 111 625 1 304 626 1 98 627 1 28 628 0
		 85 629 1 291 630 1 944 945 1 265 632 1 631 280 1 360 633 1 920 921 1 892 893 1 634 27 1
		 866 867 1 635 26 1 241 637 1 636 25 1 252 638 1 228 639 1 213 640 1 738 739 1 345 642 1
		 641 200 1 187 643 1 719 645 1 644 720 1 849 850 1 824 825 1 646 718 1 716 648 1 788 789 1
		 770 771 1 714 650 1 977 978 1 713 651 1 712 652 1 711 653 1 710 654 1 709 655 1 708 656 0
		 707 657 1 706 658 1 952 953 1 704 660 1 659 705 1 703 661 1 928 929 1 900 901 1 662 702 1
		 874 875 1 663 701 1 664 700 1 727 665 1 726 666 1 725 667 1 724 668 1 746 747 1 669 723 1
		 722 670 1 721 671 1 869 870 1 20 673 1 895 896 1 21 674 1 923 924 1 361 675 1 264 676 1
		 281 677 1 947 948 1 290 678 1 86 679 1 22 680 0 99 681 1 303 682 1 112 683 1 23 684 1
		 121 685 1 316 686 1 982 983 1 765 766 1 329 688 1 793 794 1 819 820 1 160 690 1 844 845 1
		 173 691 1 18 692 1 186 693 1 346 694 1 199 695 1 212 696 1 741 742 1;
	setAttr ".ed[1660:1825]" 229 697 1 251 698 1 242 699 1 19 672 1 728 196 0 195 729 0
		 207 730 1 206 731 1 205 732 1 204 733 1 203 734 1 202 735 0 201 736 0 473 737 1 200 738 1
		 641 739 1 389 740 1 695 741 1 199 742 1 613 743 1 417 744 1 499 745 1 723 746 1 669 747 1
		 445 748 1 555 749 1 198 750 1 529 751 1 197 752 1 585 753 1 130 131 1 131 755 1 754 130 1
		 131 132 1 132 756 1 132 133 1 133 757 1 133 134 1 134 758 1 134 135 1 135 759 0 135 136 1
		 136 760 0 136 453 1 453 761 1 453 137 1 137 762 1 137 621 1 621 763 1 621 369 1 369 764 1
		 369 687 1 687 765 1 687 138 1 138 766 1 138 593 1 593 767 1 593 397 1 397 768 1 397 491 1
		 491 769 1 491 715 1 715 770 1 649 771 1 715 649 1 649 425 1 425 772 1 425 547 1 547 773 1
		 547 139 1 139 774 1 139 509 1 509 775 1 509 140 1 140 776 1 140 565 1 565 777 1 565 141 1
		 141 778 0 141 142 1 142 779 0 142 130 1 144 781 0 780 143 0 143 144 1 563 782 1 144 563 1
		 563 145 1 145 783 1 507 784 1 145 507 1 507 146 1 146 785 1 549 786 1 146 549 1 423 787 1
		 549 423 1 647 788 1 423 647 1 647 717 1 717 789 1 493 790 1 717 493 1 395 791 1 493 395 1
		 591 792 1 395 591 1 591 147 1 147 793 1 689 794 1 147 689 1 367 795 1 689 367 1 619 796 1
		 367 619 1 619 148 1 148 797 1 451 798 1 148 451 1 451 149 1 149 799 0 150 800 0 149 150 1
		 151 801 1 150 151 1 152 802 1 151 152 1 153 803 1 152 153 1 154 804 1 153 154 1 155 805 1
		 154 155 1 155 143 1 806 144 0 143 807 0 155 808 1 154 809 1 153 810 1 152 811 1 151 812 1
		 150 813 0 149 814 0 451 815 1 148 816 1 619 817 1 367 818 1 689 819 1 147 820 1 591 821 1
		 395 822 1 493 823 1 717 824 1 647 825 1 423 826 1 549 827 1 146 828 1 507 829 1 145 830 1
		 563 831 1 832 156 0 168 833 1 167 834 1 166 835 1 165 836 1 164 837 1;
	setAttr ".ed[1826:1975]" 163 838 0 162 839 0 450 840 1 161 841 1 618 842 1 366 843 1
		 690 844 1 160 845 1 590 846 1 394 847 1 494 848 1 718 849 1 646 850 1 422 851 1 550 852 1
		 159 853 1 506 854 1 158 855 1 562 856 1 157 857 0 49 859 1 858 39 1 55 860 1 61 861 1
		 67 862 1 73 863 0 31 864 0 468 865 1 25 866 1 636 867 1 384 868 1 672 869 1 19 870 1
		 608 871 1 412 872 1 476 873 1 700 874 1 664 875 1 440 876 1 532 877 1 13 878 1 524 879 1
		 3 880 1 580 881 1 2 882 0 38 883 0 50 885 1 884 41 1 56 886 1 62 887 1 68 888 1 74 889 0
		 32 890 0 467 891 1 26 892 1 635 893 1 383 894 1 673 895 1 20 896 1 607 897 1 411 898 1
		 477 899 1 701 900 1 663 901 1 439 902 1 533 903 1 14 904 1 523 905 1 5 906 1 579 907 1
		 4 908 0 40 909 0 42 911 0 910 6 0 43 912 1 51 913 1 57 914 1 63 915 1 69 916 1 75 917 0
		 33 918 0 466 919 1 27 920 1 634 921 1 382 922 1 674 923 1 21 924 1 606 925 1 410 926 1
		 478 927 1 702 928 1 662 929 1 438 930 1 534 931 1 15 932 1 522 933 1 7 934 1 578 935 1
		 936 273 1 274 937 1 275 938 1 276 939 1 277 940 1 278 941 0 279 942 0 463 943 1 280 944 1
		 631 945 1 379 946 1 677 947 1 281 948 1 603 949 1 407 950 1 481 951 1 705 952 1 659 953 1
		 435 954 1 537 955 1 282 956 1 519 957 1 283 958 1 575 959 1 284 960 0 285 961 0 135 963 0
		 962 136 0 134 964 1 133 965 1 132 966 1 131 967 1 130 968 1 142 969 0 141 970 0 565 971 1
		 140 972 1 509 973 1 139 974 1 547 975 1 425 976 1 649 977 1 715 978 1 491 979 1 397 980 1
		 593 981 1 138 982 1 687 983 1 369 984 1 621 985 1 137 986 1 453 987 1;
	setAttr -s 1170 ".n";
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
	setAttr ".n[1162:1169]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20;
	setAttr -s 988 -ch 3952 ".fc";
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
		f 4 -31 32 33 34
		mu 0 4 31 30 32 33
		f 4 35 36 37 38
		mu 0 4 34 35 36 37
		f 4 39 40 41 42
		mu 0 4 38 39 40 41
		f 4 43 44 45 46
		mu 0 4 42 43 44 45
		f 4 47 48 49 50
		mu 0 4 46 47 48 49
		f 4 51 52 -50 53
		mu 0 4 50 51 49 48
		f 4 54 55 56 57
		mu 0 4 52 53 54 55
		f 4 58 59 60 -4
		mu 0 4 3 56 57 0
		f 4 61 -8 62 63
		mu 0 4 58 4 7 59
		f 4 64 65 66 -12
		mu 0 4 11 60 61 8
		f 4 67 68 69 -14
		mu 0 4 13 62 63 14
		f 4 70 71 72 -18
		mu 0 4 17 64 65 18
		f 4 73 74 75 -22
		mu 0 4 21 66 67 22
		f 4 76 77 78 -26
		mu 0 4 25 68 69 26
		f 4 79 80 81 -30
		mu 0 4 29 70 71 30
		f 4 -82 82 83 -33
		mu 0 4 30 71 72 32
		f 4 84 -39 85 86
		mu 0 4 73 34 37 74
		f 4 87 88 89 -41
		mu 0 4 39 75 76 40
		f 4 90 91 92 -45
		mu 0 4 43 77 78 44
		f 4 93 94 95 -49
		mu 0 4 47 79 80 48
		f 4 -96 96 97 -54
		mu 0 4 48 80 81 50
		f 4 98 99 100 -56
		mu 0 4 53 82 83 54
		f 4 101 102 103 -60
		mu 0 4 56 84 85 57
		f 4 104 -64 105 106
		mu 0 4 86 58 59 87
		f 4 107 108 109 -66
		mu 0 4 60 88 89 61
		f 4 110 111 112 -69
		mu 0 4 62 90 91 63
		f 4 113 114 115 -72
		mu 0 4 64 92 93 65
		f 4 116 117 118 -75
		mu 0 4 66 94 95 67
		f 4 119 120 121 -78
		mu 0 4 68 96 97 69
		f 4 122 123 124 -81
		mu 0 4 70 98 99 71
		f 4 -125 125 126 -83
		mu 0 4 71 99 100 72
		f 4 127 -87 128 129
		mu 0 4 101 73 74 102
		f 4 130 131 132 -89
		mu 0 4 75 103 104 76
		f 4 133 134 135 -92
		mu 0 4 77 105 106 78
		f 4 136 137 138 -95
		mu 0 4 79 107 108 80
		f 4 -139 139 140 -97
		mu 0 4 80 108 109 81
		f 4 141 142 143 -100
		mu 0 4 82 110 111 83
		f 4 144 145 146 -103
		mu 0 4 84 112 113 85
		f 4 147 -107 148 149
		mu 0 4 114 86 87 115
		f 4 150 151 152 -109
		mu 0 4 88 116 117 89
		f 4 153 154 155 -112
		mu 0 4 90 118 119 91
		f 4 156 157 158 -115
		mu 0 4 92 120 121 93
		f 4 159 160 161 -118
		mu 0 4 94 122 123 95
		f 4 162 163 164 -121
		mu 0 4 96 124 125 97
		f 4 165 166 167 -124
		mu 0 4 98 126 127 99
		f 4 -168 168 169 -126
		mu 0 4 99 127 128 100
		f 4 170 -130 171 172
		mu 0 4 129 101 102 130
		f 4 173 174 175 -132
		mu 0 4 103 131 132 104
		f 4 176 177 178 -135
		mu 0 4 105 133 134 106
		f 4 179 180 181 -138
		mu 0 4 107 135 136 108
		f 4 -182 182 183 -140
		mu 0 4 108 136 137 109
		f 4 184 185 186 -143
		mu 0 4 110 138 139 111
		f 4 187 188 189 -146
		mu 0 4 112 140 141 113
		f 4 190 -150 191 192
		mu 0 4 142 114 115 143
		f 4 193 194 195 -152
		mu 0 4 116 144 145 117
		f 4 196 197 198 -155
		mu 0 4 118 146 147 119
		f 4 199 200 201 -158
		mu 0 4 120 148 149 121
		f 4 202 203 204 -161
		mu 0 4 122 150 151 123
		f 4 205 206 207 -164
		mu 0 4 124 152 153 125
		f 4 208 209 210 -167
		mu 0 4 126 154 155 127
		f 4 -211 211 212 -169
		mu 0 4 127 155 156 128
		f 4 213 -173 214 215
		mu 0 4 157 129 130 158
		f 4 216 217 218 -175
		mu 0 4 131 159 160 132
		f 4 219 220 221 -178
		mu 0 4 133 161 162 134
		f 4 222 223 224 -181
		mu 0 4 135 163 164 136
		f 4 -225 225 226 -183
		mu 0 4 136 164 165 137
		f 4 227 228 229 -186
		mu 0 4 138 166 167 139
		f 4 230 231 232 -189
		mu 0 4 140 168 169 141
		f 4 233 -193 234 235
		mu 0 4 170 142 143 171
		f 4 236 237 238 -195
		mu 0 4 144 172 173 145
		f 4 239 240 241 -198
		mu 0 4 146 174 175 147
		f 4 242 243 244 -201
		mu 0 4 148 176 177 149
		f 4 245 246 247 -204
		mu 0 4 150 178 179 151
		f 4 248 249 250 -207
		mu 0 4 152 180 181 153
		f 4 251 252 253 -210
		mu 0 4 154 182 183 155
		f 4 -254 254 255 -212
		mu 0 4 155 183 184 156
		f 4 256 -216 257 258
		mu 0 4 185 157 158 186
		f 4 259 260 261 -218
		mu 0 4 159 187 188 160
		f 4 262 263 264 -221
		mu 0 4 161 189 190 162
		f 4 265 266 267 -224
		mu 0 4 163 191 192 164
		f 4 -268 268 269 -226
		mu 0 4 164 192 193 165
		f 4 270 271 272 -229
		mu 0 4 166 194 195 167
		f 4 273 274 275 276
		mu 0 4 196 197 198 199
		f 4 277 278 279 280
		mu 0 4 200 201 202 203
		f 4 281 282 283 284
		mu 0 4 204 205 206 207
		f 4 285 286 287 288
		mu 0 4 208 209 210 211
		f 4 289 290 291 292
		mu 0 4 212 213 214 215
		f 4 293 294 295 296
		mu 0 4 216 217 218 219
		f 4 297 298 299 300
		mu 0 4 220 221 222 223
		f 4 301 302 303 304
		mu 0 4 224 225 226 227
		f 4 305 -305 306 307
		mu 0 4 228 224 227 229
		f 4 308 309 310 311
		mu 0 4 230 231 232 233
		f 4 312 313 314 315
		mu 0 4 234 235 236 237
		f 4 316 317 318 319
		mu 0 4 238 239 240 241
		f 4 320 321 322 323
		mu 0 4 242 243 244 245
		f 4 324 325 -324 326
		mu 0 4 246 247 242 245
		f 4 327 328 329 330
		mu 0 4 248 249 250 251
		f 4 331 332 333 334
		mu 0 4 252 253 254 255
		f 4 335 336 337 338
		mu 0 4 256 257 258 259
		f 4 339 340 341 342
		mu 0 4 260 261 262 263
		f 4 343 344 345 346
		mu 0 4 264 265 266 267
		f 4 347 348 349 350
		mu 0 4 268 269 270 271
		f 4 351 352 353 354
		mu 0 4 272 273 274 275
		f 4 355 356 357 358
		mu 0 4 276 277 278 279
		f 4 359 360 361 362
		mu 0 4 280 281 282 283
		f 4 363 -363 364 365
		mu 0 4 284 280 283 285
		f 4 366 367 368 369
		mu 0 4 286 287 288 289
		f 4 370 371 372 373
		mu 0 4 290 291 292 293
		f 4 374 375 376 377
		mu 0 4 294 295 296 297
		f 4 378 379 380 381
		mu 0 4 298 299 300 301
		f 4 382 383 384 -382
		mu 0 4 301 302 303 298
		f 4 385 386 387 388
		mu 0 4 304 305 306 307
		f 4 389 390 391 392
		mu 0 4 308 309 310 311
		f 4 393 394 395 396
		mu 0 4 312 313 314 315
		f 4 397 398 399 400
		mu 0 4 316 317 318 319
		f 4 401 402 403 404
		mu 0 4 320 321 322 323
		f 4 405 406 407 408
		mu 0 4 324 325 326 327
		f 4 409 410 411 412
		mu 0 4 328 329 330 331
		f 4 413 414 415 416
		mu 0 4 332 333 334 335
		f 4 417 418 419 420
		mu 0 4 336 337 338 339
		f 4 421 -421 422 423
		mu 0 4 340 336 339 341
		f 4 424 425 426 427
		mu 0 4 342 343 344 345
		f 4 428 429 430 431
		mu 0 4 346 347 348 349
		f 4 432 433 434 435
		mu 0 4 350 351 352 353
		f 4 436 437 438 439
		mu 0 4 354 355 356 357
		f 4 440 441 442 -440
		mu 0 4 357 358 359 354
		f 4 443 444 445 446
		mu 0 4 360 361 362 363
		f 4 447 448 449 450
		mu 0 4 364 365 366 367
		f 4 451 452 453 454
		mu 0 4 368 369 370 371
		f 4 455 456 457 458
		mu 0 4 372 373 374 375
		f 4 459 460 461 462
		mu 0 4 376 377 378 379
		f 4 463 464 465 466
		mu 0 4 380 381 382 383
		f 4 467 468 469 470
		mu 0 4 384 385 386 387
		f 4 471 472 473 474
		mu 0 4 388 389 390 391
		f 4 475 476 477 478
		mu 0 4 392 393 394 395
		f 4 479 -479 480 481
		mu 0 4 396 392 395 397
		f 4 482 483 484 485
		mu 0 4 398 399 400 401
		f 4 486 487 488 489
		mu 0 4 402 403 404 405
		f 4 490 491 492 493
		mu 0 4 406 407 408 409
		f 4 494 495 496 497
		mu 0 4 410 411 412 413
		f 4 498 499 500 -498
		mu 0 4 413 414 415 410
		f 4 501 502 503 504
		mu 0 4 416 417 418 419
		f 4 505 506 507 508
		mu 0 4 420 421 422 423
		f 4 509 510 511 512
		mu 0 4 424 425 426 427
		f 4 513 514 515 516
		mu 0 4 428 429 430 431
		f 4 517 518 519 520
		mu 0 4 432 433 434 435
		f 4 521 522 523 524
		mu 0 4 436 437 438 439
		f 4 525 526 527 528
		mu 0 4 440 441 442 443
		f 4 529 530 531 532
		mu 0 4 444 445 446 447
		f 4 533 534 535 536
		mu 0 4 448 449 450 451
		f 4 537 -537 538 539
		mu 0 4 452 448 451 453
		f 4 540 541 542 543
		mu 0 4 454 455 456 457
		f 4 544 545 546 547
		mu 0 4 458 459 460 461
		f 4 548 549 550 551
		mu 0 4 462 463 464 465
		f 4 552 553 554 555
		mu 0 4 466 467 468 469
		f 4 556 557 558 -556
		mu 0 4 469 470 471 466
		f 4 559 560 561 562
		mu 0 4 472 473 474 475
		f 4 563 564 565 566
		mu 0 4 476 477 478 479
		f 4 567 568 569 570
		mu 0 4 480 481 482 483
		f 4 571 572 573 574
		mu 0 4 484 485 486 487
		f 4 575 576 577 578
		mu 0 4 488 489 490 491
		f 4 579 580 581 582
		mu 0 4 492 493 494 495
		f 4 583 584 585 586
		mu 0 4 496 497 498 499
		f 4 587 588 589 590
		mu 0 4 500 501 502 503
		f 4 591 592 593 594
		mu 0 4 504 505 506 507
		f 4 595 -595 596 597
		mu 0 4 508 504 507 509
		f 4 598 599 600 601
		mu 0 4 510 511 512 513
		f 4 602 603 604 605
		mu 0 4 514 515 516 517
		f 4 606 607 608 609
		mu 0 4 518 519 520 521
		f 4 610 611 612 613
		mu 0 4 522 523 524 525
		f 4 614 615 616 -614
		mu 0 4 525 526 527 522
		f 4 617 618 619 620
		mu 0 4 528 529 530 531
		f 4 621 -2 622 -277
		mu 0 4 532 533 534 535
		f 4 623 -281 624 -6
		mu 0 4 536 537 538 539
		f 4 625 -10 626 -285
		mu 0 4 540 541 542 543
		f 4 627 -16 628 -288
		mu 0 4 544 545 546 547
		f 4 629 -20 630 -292
		mu 0 4 548 549 550 551
		f 4 631 -24 632 -295
		mu 0 4 552 553 554 555
		f 4 633 -28 634 -299
		mu 0 4 556 557 558 559
		f 4 635 -32 636 -304
		mu 0 4 560 561 562 563
		f 4 -637 -35 637 -307
		mu 0 4 563 562 564 565
		f 4 638 -37 639 -312
		mu 0 4 566 567 568 569
		f 4 640 -43 641 -315
		mu 0 4 570 571 572 573
		f 4 642 -47 643 -319
		mu 0 4 574 575 576 577
		f 4 644 -51 645 -323
		mu 0 4 578 579 580 581
		f 4 -646 -53 646 -327
		mu 0 4 581 580 582 583
		f 4 647 -58 648 -330
		mu 0 4 584 585 586 587
		f 4 649 -232 650 651
		mu 0 4 588 589 590 591
		f 4 652 -236 653 654
		mu 0 4 592 593 594 595
		f 4 655 -238 656 657
		mu 0 4 596 597 598 599
		f 4 658 -241 659 660
		mu 0 4 600 601 602 603
		f 4 661 -244 662 663
		mu 0 4 604 605 606 607
		f 4 664 -247 665 666
		mu 0 4 608 609 610 611
		f 4 667 -250 668 669
		mu 0 4 612 613 614 615
		f 4 670 671 672 -253
		mu 0 4 616 617 618 619
		f 4 -673 673 674 -255
		mu 0 4 619 618 620 621
		f 4 675 676 677 -259
		mu 0 4 622 623 624 625
		f 4 678 -261 679 680
		mu 0 4 626 627 628 629
		f 4 681 -264 682 683
		mu 0 4 630 631 632 633
		f 4 684 -267 685 686
		mu 0 4 634 635 636 637
		f 4 687 -269 -685 688
		mu 0 4 638 639 635 634
		f 4 689 690 691 -272
		mu 0 4 640 641 642 643
		f 4 -90 692 -91 693
		mu 0 4 644 645 77 43
		f 4 -133 694 -134 -693
		mu 0 4 645 646 105 77
		f 4 -176 695 -177 -695
		mu 0 4 646 647 133 105
		f 4 -219 696 -220 -696
		mu 0 4 647 648 161 133
		f 4 -262 697 -263 -697
		mu 0 4 648 649 189 161
		f 4 -683 -698 -679 698
		mu 0 4 633 632 650 651
		f 4 699 -608 700 -606
		mu 0 4 652 520 519 653
		f 4 701 -550 702 -548
		mu 0 4 654 464 463 655
		f 4 703 -492 704 -490
		mu 0 4 656 408 407 657
		f 4 705 -434 706 -432
		mu 0 4 658 352 351 659
		f 4 707 -376 708 -374
		mu 0 4 660 296 295 661
		f 4 709 -318 710 -316
		mu 0 4 662 240 239 663
		f 4 -642 711 -643 -710
		mu 0 4 664 665 575 574
		f 4 -42 -694 -44 -712
		mu 0 4 666 644 43 42
		f 4 712 -647 713 714
		mu 0 4 667 583 582 668
		f 4 715 -325 -713 716
		mu 0 4 669 247 246 670
		f 4 717 -384 718 719
		mu 0 4 671 303 302 672
		f 4 720 -442 721 722
		mu 0 4 673 359 358 674
		f 4 723 -500 724 725
		mu 0 4 675 415 414 676
		f 4 726 -558 727 728
		mu 0 4 677 471 470 678
		f 4 729 -616 730 731
		mu 0 4 679 527 526 680
		f 4 732 -688 733 734
		mu 0 4 681 639 638 682
		f 4 735 -270 -733 736
		mu 0 4 683 165 193 684
		f 4 737 -227 -736 738
		mu 0 4 685 137 165 683
		f 4 739 -184 -738 740
		mu 0 4 686 109 137 685
		f 4 741 -141 -740 742
		mu 0 4 687 81 109 686
		f 4 743 -98 -742 744
		mu 0 4 688 50 81 687
		f 4 -52 -744 745 -714
		mu 0 4 51 50 688 689
		f 4 746 747 748 749
		mu 0 4 690 691 692 693
		f 4 750 751 -747 752
		mu 0 4 694 695 696 697
		f 4 753 754 755 756
		mu 0 4 698 699 700 701
		f 4 757 758 759 760
		mu 0 4 702 703 704 705
		f 4 761 762 763 764
		mu 0 4 706 707 708 709
		f 4 765 766 767 768
		mu 0 4 710 711 712 713
		f 4 769 770 771 772
		mu 0 4 714 715 716 717
		f 4 773 774 775 776
		mu 0 4 718 719 720 721
		f 4 777 778 -774 779
		mu 0 4 722 723 724 725
		f 4 780 781 -778 782
		mu 0 4 726 727 723 722
		f 4 783 784 -781 785
		mu 0 4 728 729 727 726
		f 4 786 787 -784 788
		mu 0 4 730 731 729 728
		f 4 789 790 -787 791
		mu 0 4 732 733 731 730
		f 4 792 -790 793 -749
		mu 0 4 734 733 732 735
		f 4 794 795 796 797
		mu 0 4 736 737 738 739
		f 4 798 799 -798 800
		mu 0 4 740 741 742 743
		f 4 801 802 803 804
		mu 0 4 744 745 746 747
		f 4 805 806 807 808
		mu 0 4 748 749 750 751
		f 4 809 810 811 812
		mu 0 4 752 753 754 755
		f 4 813 814 815 816
		mu 0 4 756 757 758 759
		f 4 817 818 819 820
		mu 0 4 760 761 762 763
		f 4 821 822 823 824
		mu 0 4 764 765 766 767
		f 4 825 -825 826 827
		mu 0 4 768 769 770 771
		f 4 828 -828 829 830
		mu 0 4 772 768 771 773
		f 4 831 -831 832 833
		mu 0 4 774 772 773 775
		f 4 834 -834 835 836
		mu 0 4 776 774 775 777
		f 4 837 -837 838 839
		mu 0 4 778 776 777 779
		f 4 -796 840 -840 841
		mu 0 4 780 781 778 779
		f 4 -797 842 -626 843
		mu 0 4 739 738 541 540
		f 4 -284 844 -801 -844
		mu 0 4 207 206 740 743
		f 4 845 -805 846 -343
		mu 0 4 263 744 747 260
		f 4 847 -809 848 -401
		mu 0 4 319 748 751 316
		f 4 849 -813 850 -459
		mu 0 4 375 752 755 372
		f 4 851 -817 852 -517
		mu 0 4 431 756 759 428
		f 4 853 -821 854 -575
		mu 0 4 487 760 763 484
		f 4 -657 855 -824 856
		mu 0 4 599 598 767 766
		f 4 -827 -856 -237 857
		mu 0 4 771 770 172 144
		f 4 -830 -858 -194 858
		mu 0 4 773 771 144 116
		f 4 -833 -859 -151 859
		mu 0 4 775 773 116 88
		f 4 -836 -860 -108 860
		mu 0 4 777 775 88 60
		f 4 -839 -861 -65 861
		mu 0 4 779 777 60 11
		f 4 -843 -842 -862 -11
		mu 0 4 10 780 779 11
		f 4 862 -624 863 -628
		mu 0 4 544 537 536 545
		f 4 864 -278 -863 -287
		mu 0 4 209 201 200 210
		f 4 865 -336 866 -345
		mu 0 4 265 257 256 266
		f 4 867 -394 868 -403
		mu 0 4 321 313 312 322
		f 4 869 -452 870 -461
		mu 0 4 377 369 368 378
		f 4 871 -510 872 -519
		mu 0 4 433 425 424 434
		f 4 873 -568 874 -577
		mu 0 4 489 481 480 490
		f 4 875 -653 876 -660
		mu 0 4 602 593 592 603
		f 4 877 -234 -876 -240
		mu 0 4 146 142 170 174
		f 4 878 -191 -878 -197
		mu 0 4 118 114 142 146
		f 4 879 -148 -879 -154
		mu 0 4 90 86 114 118
		f 4 880 -105 -880 -111
		mu 0 4 62 58 86 90
		f 4 881 -62 -881 -68
		mu 0 4 13 4 58 62
		f 4 -5 -882 -13 -864
		mu 0 4 5 4 13 12
		f 4 882 -629 883 -630
		mu 0 4 548 547 546 549
		f 4 884 -289 -883 -291
		mu 0 4 213 208 211 214
		f 4 885 -347 886 -349
		mu 0 4 269 264 267 270
		f 4 887 -405 888 -407
		mu 0 4 325 320 323 326
		f 4 889 -463 890 -465
		mu 0 4 381 376 379 382
		f 4 891 -521 892 -523
		mu 0 4 437 432 435 438
		f 4 893 -579 894 -581
		mu 0 4 493 488 491 494
		f 4 895 -659 896 -663
		mu 0 4 606 601 600 607
		f 4 897 -242 -896 -243
		mu 0 4 148 147 175 176
		f 4 898 -199 -898 -200
		mu 0 4 120 119 147 148
		f 4 899 -156 -899 -157
		mu 0 4 92 91 119 120
		f 4 900 -113 -900 -114
		mu 0 4 64 63 91 92
		f 4 901 -70 -901 -71
		mu 0 4 17 14 63 64
		f 4 -15 -902 -17 -884
		mu 0 4 15 14 17 16
		f 4 902 -638 903 904
		mu 0 4 782 565 564 783
		f 4 905 -308 -903 906
		mu 0 4 784 228 229 785
		f 4 907 -366 908 909
		mu 0 4 786 284 285 787
		f 4 910 -424 911 912
		mu 0 4 788 340 341 789
		f 4 913 -482 914 915
		mu 0 4 790 396 397 791
		f 4 916 -540 917 918
		mu 0 4 792 452 453 793
		f 4 919 -598 920 921
		mu 0 4 794 508 509 795
		f 4 922 -675 923 924
		mu 0 4 796 621 620 797
		f 4 925 -256 -923 926
		mu 0 4 798 156 184 799
		f 4 927 -213 -926 928
		mu 0 4 800 128 156 798
		f 4 929 -170 -928 930
		mu 0 4 801 100 128 800
		f 4 931 -127 -930 932
		mu 0 4 802 72 100 801
		f 4 933 -84 -932 934
		mu 0 4 803 32 72 802
		f 4 -34 -934 935 -904
		mu 0 4 33 32 803 804
		f 4 936 -640 937 -641
		mu 0 4 570 569 568 571
		f 4 938 -309 -937 -314
		mu 0 4 235 231 230 236
		f 4 939 -369 940 -372
		mu 0 4 291 289 288 292
		f 4 941 -427 942 -430
		mu 0 4 347 345 344 348
		f 4 943 -485 944 -488
		mu 0 4 403 401 400 404
		f 4 945 -543 946 -546
		mu 0 4 459 457 456 460
		f 4 947 -601 948 -604
		mu 0 4 515 513 512 516
		f 4 949 -678 950 -680
		mu 0 4 628 625 624 629
		f 4 951 -257 -950 -260
		mu 0 4 159 157 185 187
		f 4 952 -214 -952 -217
		mu 0 4 131 129 157 159
		f 4 953 -171 -953 -174
		mu 0 4 103 101 129 131
		f 4 954 -128 -954 -131
		mu 0 4 75 73 101 103
		f 4 955 -85 -955 -88
		mu 0 4 39 34 73 75
		f 4 -36 -956 -40 -938
		mu 0 4 35 34 39 38
		f 4 956 -644 957 -645
		mu 0 4 578 577 576 579
		f 4 958 -320 -957 -322
		mu 0 4 243 238 241 244
		f 4 959 -378 960 -380
		mu 0 4 299 294 297 300
		f 4 961 -436 962 -438
		mu 0 4 355 350 353 356
		f 4 963 -494 964 -496
		mu 0 4 411 406 409 412
		f 4 965 -552 966 -554
		mu 0 4 467 462 465 468
		f 4 967 -610 968 -612
		mu 0 4 523 518 521 524
		f 4 969 -682 970 -686
		mu 0 4 636 631 630 637
		f 4 971 -265 -970 -266
		mu 0 4 163 162 190 191
		f 4 972 -222 -972 -223
		mu 0 4 135 134 162 163
		f 4 973 -179 -973 -180
		mu 0 4 107 106 134 135
		f 4 974 -136 -974 -137
		mu 0 4 79 78 106 107
		f 4 975 -93 -975 -94
		mu 0 4 47 44 78 79
		f 4 -46 -976 -48 -958
		mu 0 4 45 44 47 46
		f 4 976 977 -715 978
		mu 0 4 805 806 667 668
		f 4 979 980 -717 -978
		mu 0 4 807 808 669 670
		f 4 981 982 -720 983
		mu 0 4 809 810 671 672
		f 4 984 985 -723 986
		mu 0 4 811 812 673 674
		f 4 987 988 -726 989
		mu 0 4 813 814 675 676
		f 4 990 991 -729 992
		mu 0 4 815 816 677 678
		f 4 993 994 -732 995
		mu 0 4 817 818 679 680
		f 4 996 997 -735 998
		mu 0 4 819 820 681 682
		f 4 999 1000 -737 -998
		mu 0 4 821 822 683 684
		f 4 1001 1002 -739 -1001
		mu 0 4 822 823 685 683
		f 4 1003 1004 -741 -1003
		mu 0 4 823 824 686 685
		f 4 1005 1006 -743 -1005
		mu 0 4 824 825 687 686
		f 4 1007 1008 -745 -1007
		mu 0 4 825 826 688 687
		f 4 -746 -1009 1009 -979
		mu 0 4 689 688 826 827
		f 4 1010 1011 -649 1012
		mu 0 4 828 829 587 586
		f 4 1013 1014 -331 -1012
		mu 0 4 830 831 248 251
		f 4 1015 1016 -389 1017
		mu 0 4 832 833 304 307
		f 4 1018 1019 -447 1020
		mu 0 4 834 835 360 363
		f 4 1021 1022 -505 1023
		mu 0 4 836 837 416 419
		f 4 1024 1025 -563 1026
		mu 0 4 838 839 472 475
		f 4 1027 1028 -621 1029
		mu 0 4 840 841 528 531
		f 4 1030 1031 -692 1032
		mu 0 4 842 843 643 642
		f 4 1033 1034 -273 -1032
		mu 0 4 844 845 167 195
		f 4 1035 1036 -230 -1035
		mu 0 4 845 846 139 167
		f 4 1037 1038 -187 -1037
		mu 0 4 846 847 111 139
		f 4 1039 1040 -144 -1039
		mu 0 4 847 848 83 111
		f 4 1041 1042 -101 -1041
		mu 0 4 848 849 54 83
		f 4 -57 -1043 1043 -1013
		mu 0 4 55 54 849 850
		f 4 -59 1044 -67 1045
		mu 0 4 56 3 8 61
		f 4 -102 -1046 -110 1046
		mu 0 4 84 56 61 89
		f 4 -145 -1047 -153 1047
		mu 0 4 112 84 89 117
		f 4 -188 -1048 -196 1048
		mu 0 4 140 112 117 145
		f 4 -231 -1049 -239 1049
		mu 0 4 168 140 145 173
		f 4 1050 -651 -1050 -656
		mu 0 4 596 591 590 597
		f 4 1051 -565 1052 -573
		mu 0 4 485 478 477 486
		f 4 1053 -507 1054 -515
		mu 0 4 429 422 421 430
		f 4 1055 -449 1056 -457
		mu 0 4 373 366 365 374
		f 4 1057 -391 1058 -399
		mu 0 4 317 310 309 318
		f 4 1059 -333 1060 -341
		mu 0 4 261 254 253 262
		f 4 -276 1061 -282 1062
		mu 0 4 199 198 205 204
		f 4 1063 -622 -1063 -627
		mu 0 4 542 533 532 543
		f 4 -3 -1064 -9 -1045
		mu 0 4 3 2 9 8
		f 4 1064 1065 -852 1066
		mu 0 4 851 852 756 431
		f 4 1067 1068 -814 -1066
		mu 0 4 852 853 757 756
		f 4 1069 1070 -766 1071
		mu 0 4 854 855 711 710
		f 4 1072 1073 1074 -1026
		mu 0 4 839 856 857 472
		f 4 1075 1076 -560 -1075
		mu 0 4 857 858 473 472
		f 4 1077 1078 1079 -992
		mu 0 4 816 859 860 677
		f 4 1080 1081 -727 -1080
		mu 0 4 860 861 471 677
		f 4 -559 -1082 1082 1083
		mu 0 4 466 471 861 862
		f 4 1084 1085 -553 -1084
		mu 0 4 862 863 467 466
		f 4 1086 1087 -966 -1086
		mu 0 4 863 864 462 467
		f 4 1088 1089 -549 -1088
		mu 0 4 864 865 463 462
		f 4 -703 -1090 1090 1091
		mu 0 4 655 463 865 866
		f 4 1092 1093 -545 -1092
		mu 0 4 867 868 459 458
		f 4 1094 1095 -946 -1094
		mu 0 4 868 869 457 459
		f 4 1096 -544 -1096 1097
		mu 0 4 870 454 457 869
		f 4 1098 1099 -917 1100
		mu 0 4 871 872 452 792
		f 4 1101 1102 -538 -1100
		mu 0 4 872 873 448 452
		f 4 1103 1104 -534 -1103
		mu 0 4 873 874 449 448
		f 4 1105 -533 1106 1107
		mu 0 4 875 444 447 876
		f 4 1108 -529 1109 1110
		mu 0 4 877 440 443 878
		f 4 1111 1112 -522 1113
		mu 0 4 879 880 437 436
		f 4 1114 1115 -892 -1113
		mu 0 4 880 881 432 437
		f 4 1116 1117 -518 -1116
		mu 0 4 881 882 433 432
		f 4 1118 1119 -872 -1118
		mu 0 4 882 883 425 433
		f 4 -1120 1120 1121 -511
		mu 0 4 425 883 884 426
		f 4 1122 1123 -506 1124
		mu 0 4 885 886 421 420
		f 4 -1055 -1124 1125 1126
		mu 0 4 430 421 886 887
		f 4 -516 -1127 1127 -1067
		mu 0 4 431 430 887 851
		f 4 1128 1129 -850 1130
		mu 0 4 888 889 752 375
		f 4 1131 1132 -810 -1130
		mu 0 4 889 890 753 752
		f 4 1133 1134 -762 1135
		mu 0 4 891 892 707 706
		f 4 1136 1137 1138 -1023
		mu 0 4 837 893 894 416
		f 4 1139 1140 -502 -1139
		mu 0 4 894 895 417 416
		f 4 1141 1142 1143 -989
		mu 0 4 814 896 897 675
		f 4 1144 1145 -724 -1144
		mu 0 4 897 898 415 675
		f 4 -501 -1146 1146 1147
		mu 0 4 410 415 898 899
		f 4 1148 1149 -495 -1148
		mu 0 4 899 900 411 410
		f 4 1150 1151 -964 -1150
		mu 0 4 900 901 406 411
		f 4 1152 1153 -491 -1152
		mu 0 4 901 902 407 406
		f 4 -705 -1154 1154 1155
		mu 0 4 657 407 902 903
		f 4 1156 1157 -487 -1156
		mu 0 4 904 905 403 402
		f 4 1158 1159 -944 -1158
		mu 0 4 905 906 401 403
		f 4 1160 -486 -1160 1161
		mu 0 4 907 398 401 906
		f 4 1162 1163 -914 1164
		mu 0 4 908 909 396 790
		f 4 1165 1166 -480 -1164
		mu 0 4 909 910 392 396
		f 4 1167 1168 -476 -1167
		mu 0 4 910 911 393 392
		f 4 1169 -475 1170 1171
		mu 0 4 912 388 391 913
		f 4 1172 -471 1173 1174
		mu 0 4 914 384 387 915
		f 4 1175 1176 -464 1177
		mu 0 4 916 917 381 380
		f 4 1178 1179 -890 -1177
		mu 0 4 917 918 376 381
		f 4 1180 1181 -460 -1180
		mu 0 4 918 919 377 376
		f 4 1182 1183 -870 -1182
		mu 0 4 919 920 369 377
		f 4 -1184 1184 1185 -453
		mu 0 4 369 920 921 370
		f 4 1186 1187 -448 1188
		mu 0 4 922 923 365 364
		f 4 -1057 -1188 1189 1190
		mu 0 4 374 365 923 924
		f 4 -458 -1191 1191 -1131
		mu 0 4 375 374 924 888
		f 4 1192 1193 -848 1194
		mu 0 4 925 926 748 319
		f 4 1195 1196 -806 -1194
		mu 0 4 926 927 749 748
		f 4 1197 1198 -758 1199
		mu 0 4 928 929 703 702
		f 4 1200 1201 1202 -1020
		mu 0 4 835 930 931 360
		f 4 1203 1204 -444 -1203
		mu 0 4 931 932 361 360
		f 4 1205 1206 1207 -986
		mu 0 4 812 933 934 673
		f 4 1208 1209 -721 -1208
		mu 0 4 934 935 359 673
		f 4 -443 -1210 1210 1211
		mu 0 4 354 359 935 936
		f 4 1212 1213 -437 -1212
		mu 0 4 936 937 355 354
		f 4 1214 1215 -962 -1214
		mu 0 4 937 938 350 355
		f 4 1216 1217 -433 -1216
		mu 0 4 938 939 351 350
		f 4 -707 -1218 1218 1219
		mu 0 4 659 351 939 940
		f 4 1220 1221 -429 -1220
		mu 0 4 941 942 347 346
		f 4 1222 1223 -942 -1222
		mu 0 4 942 943 345 347
		f 4 1224 -428 -1224 1225
		mu 0 4 944 342 345 943
		f 4 1226 1227 -911 1228
		mu 0 4 945 946 340 788
		f 4 1229 1230 -422 -1228
		mu 0 4 946 947 336 340
		f 4 1231 1232 -418 -1231
		mu 0 4 947 948 337 336
		f 4 1233 -417 1234 1235
		mu 0 4 949 332 335 950
		f 4 1236 -413 1237 1238
		mu 0 4 951 328 331 952
		f 4 1239 1240 -406 1241
		mu 0 4 953 954 325 324
		f 4 1242 1243 -888 -1241
		mu 0 4 954 955 320 325
		f 4 1244 1245 -402 -1244
		mu 0 4 955 956 321 320
		f 4 1246 1247 -868 -1246
		mu 0 4 956 957 313 321
		f 4 -1248 1248 1249 -395
		mu 0 4 313 957 958 314
		f 4 1250 1251 -390 1252
		mu 0 4 959 960 309 308
		f 4 -1059 -1252 1253 1254
		mu 0 4 318 309 960 961
		f 4 -400 -1255 1255 -1195
		mu 0 4 319 318 961 925
		f 4 1256 -854 1257 -857
		mu 0 4 962 760 487 963
		f 4 -823 1258 -818 -1257
		mu 0 4 962 964 761 760
		f 4 1259 -770 1260 -776
		mu 0 4 965 715 714 966
		f 4 1261 -1029 1262 -1033
		mu 0 4 967 528 841 968
		f 4 1263 -618 -1262 -691
		mu 0 4 969 529 528 967
		f 4 1264 -995 1265 -999
		mu 0 4 970 679 818 971
		f 4 1266 -730 -1265 -734
		mu 0 4 972 527 679 970
		f 4 -617 -1267 -689 1267
		mu 0 4 522 527 972 973
		f 4 1268 -611 -1268 -687
		mu 0 4 974 523 522 973
		f 4 1269 -968 -1269 -971
		mu 0 4 975 518 523 974
		f 4 1270 -607 -1270 -684
		mu 0 4 976 519 518 975
		f 4 -701 -1271 -699 1271
		mu 0 4 653 519 976 977
		f 4 1272 -603 -1272 -681
		mu 0 4 978 515 514 979
		f 4 1273 -948 -1273 -951
		mu 0 4 980 513 515 978
		f 4 1274 -602 -1274 -677
		mu 0 4 981 510 513 980
		f 4 1275 -920 1276 -924
		mu 0 4 982 508 794 983
		f 4 1277 -596 -1276 -674
		mu 0 4 984 504 508 982
		f 4 1278 -592 -1278 -672
		mu 0 4 985 505 504 984
		f 4 1279 -591 1280 -670
		mu 0 4 986 500 503 987
		f 4 1281 -587 1282 -667
		mu 0 4 988 496 499 989
		f 4 1283 -580 1284 -664
		mu 0 4 990 493 492 991
		f 4 1285 -894 -1284 -897
		mu 0 4 992 488 493 990
		f 4 1286 -576 -1286 -661
		mu 0 4 993 489 488 992
		f 4 1287 -874 -1287 -877
		mu 0 4 994 481 489 993;
	setAttr ".fc[500:987]"
		f 4 -1288 -655 1288 -569
		mu 0 4 481 994 995 482
		f 4 1289 -564 1290 -652
		mu 0 4 996 477 476 997
		f 4 -1053 -1290 -1051 1291
		mu 0 4 486 477 996 998
		f 4 -574 -1292 -658 -1258
		mu 0 4 487 486 998 963
		f 4 1292 1293 1294 -469
		mu 0 4 385 999 1000 386
		f 4 1295 1296 1297 -473
		mu 0 4 389 1001 1002 390
		f 4 -478 1298 1299 1300
		mu 0 4 395 394 1003 1004
		f 4 -481 -1301 1301 1302
		mu 0 4 397 395 1004 1005
		f 4 -915 -1303 1303 1304
		mu 0 4 791 397 1005 1006
		f 4 1305 1306 1307 -484
		mu 0 4 399 1007 1008 400
		f 4 -945 -1308 1308 1309
		mu 0 4 404 400 1008 1009
		f 4 -489 -1310 1310 1311
		mu 0 4 405 404 1009 1010
		f 4 1312 1313 -704 -1312
		mu 0 4 1011 1012 408 656
		f 4 -493 -1314 1314 1315
		mu 0 4 409 408 1012 1013
		f 4 -965 -1316 1316 1317
		mu 0 4 412 409 1013 1014
		f 4 -497 -1318 1318 1319
		mu 0 4 413 412 1014 1015
		f 4 1320 1321 -499 -1320
		mu 0 4 1015 1016 414 413
		f 4 -725 -1322 1322 1323
		mu 0 4 676 414 1016 1017
		f 4 1324 -990 -1324 1325
		mu 0 4 1018 813 676 1017
		f 4 -504 1326 1327 1328
		mu 0 4 419 418 1019 1020
		f 4 1329 -1024 -1329 1330
		mu 0 4 1021 836 419 1020
		f 4 -764 1331 1332 1333
		mu 0 4 709 708 1022 1023
		f 4 -812 1334 1335 1336
		mu 0 4 755 754 1024 1025
		f 4 -851 -1337 1337 1338
		mu 0 4 372 755 1025 1026
		f 4 1339 1340 -456 -1339
		mu 0 4 1026 1027 373 372
		f 4 1341 1342 -1056 -1341
		mu 0 4 1027 1028 366 373
		f 4 -450 -1343 1343 1344
		mu 0 4 367 366 1028 1029
		f 4 1345 -455 1346 1347
		mu 0 4 1030 368 371 1031
		f 4 -871 -1346 1348 1349
		mu 0 4 378 368 1030 1032
		f 4 -462 -1350 1350 1351
		mu 0 4 379 378 1032 1033
		f 4 -891 -1352 1352 1353
		mu 0 4 382 379 1033 1034
		f 4 -466 -1354 1354 1355
		mu 0 4 383 382 1034 1035
		f 4 1356 -846 1357 1358
		mu 0 4 1036 744 263 1037
		f 4 1359 1360 -802 -1357
		mu 0 4 1036 1038 745 744
		f 4 1361 -754 1362 1363
		mu 0 4 1039 699 698 1040
		f 4 1364 -1017 1365 1366
		mu 0 4 1041 304 833 1042
		f 4 1367 -386 -1365 1368
		mu 0 4 1043 305 304 1041
		f 4 1369 -983 1370 1371
		mu 0 4 1044 671 810 1045
		f 4 1372 -718 -1370 1373
		mu 0 4 1046 303 671 1044
		f 4 -385 -1373 1374 1375
		mu 0 4 298 303 1046 1047
		f 4 1376 -379 -1376 1377
		mu 0 4 1048 299 298 1047
		f 4 1378 -960 -1377 1379
		mu 0 4 1049 294 299 1048
		f 4 1380 -375 -1379 1381
		mu 0 4 1050 295 294 1049
		f 4 -709 -1381 1382 1383
		mu 0 4 661 295 1050 1051
		f 4 1384 -371 -1384 1385
		mu 0 4 1052 291 290 1053
		f 4 1386 -940 -1385 1387
		mu 0 4 1054 289 291 1052
		f 4 1388 -370 -1387 1389
		mu 0 4 1055 286 289 1054
		f 4 1390 -908 1391 1392
		mu 0 4 1056 284 786 1057
		f 4 1393 -364 -1391 1394
		mu 0 4 1058 280 284 1056
		f 4 1395 -360 -1394 1396
		mu 0 4 1059 281 280 1058
		f 4 1397 -359 1398 1399
		mu 0 4 1060 276 279 1061
		f 4 1400 -355 1401 1402
		mu 0 4 1062 272 275 1063
		f 4 1403 -348 1404 1405
		mu 0 4 1064 269 268 1065
		f 4 1406 -886 -1404 1407
		mu 0 4 1066 264 269 1064
		f 4 1408 -344 -1407 1409
		mu 0 4 1067 265 264 1066
		f 4 1410 -866 -1409 1411
		mu 0 4 1068 257 265 1067
		f 4 -1411 1412 1413 -337
		mu 0 4 257 1068 1069 258
		f 4 1414 -332 1415 1416
		mu 0 4 1070 253 252 1071
		f 4 -1061 -1415 1417 1418
		mu 0 4 262 253 1070 1072
		f 4 -342 -1419 1419 -1358
		mu 0 4 263 262 1072 1037
		f 4 1420 -1403 1421 -411
		mu 0 4 329 1062 1063 330
		f 4 1422 -1400 1423 -415
		mu 0 4 333 1060 1061 334
		f 4 -420 1424 -1397 1425
		mu 0 4 339 338 1059 1058
		f 4 -423 -1426 -1395 1426
		mu 0 4 341 339 1058 1056
		f 4 -912 -1427 -1393 1427
		mu 0 4 789 341 1056 1057
		f 4 1428 -1390 1429 -426
		mu 0 4 343 1055 1054 344
		f 4 -943 -1430 -1388 1430
		mu 0 4 348 344 1054 1052
		f 4 -431 -1431 -1386 1431
		mu 0 4 349 348 1052 1053
		f 4 -1383 1432 -706 -1432
		mu 0 4 1051 1050 352 658
		f 4 -435 -1433 -1382 1433
		mu 0 4 353 352 1050 1049
		f 4 -963 -1434 -1380 1434
		mu 0 4 356 353 1049 1048
		f 4 -439 -1435 -1378 1435
		mu 0 4 357 356 1048 1047
		f 4 -1375 1436 -441 -1436
		mu 0 4 1047 1046 358 357
		f 4 -722 -1437 -1374 1437
		mu 0 4 674 358 1046 1044
		f 4 1438 -987 -1438 -1372
		mu 0 4 1045 811 674 1044
		f 4 -446 1439 -1369 1440
		mu 0 4 363 362 1043 1041
		f 4 1441 -1021 -1441 -1367
		mu 0 4 1042 834 363 1041
		f 4 -760 1442 -1364 1443
		mu 0 4 705 704 1039 1040
		f 4 -808 1444 -1360 1445
		mu 0 4 751 750 1038 1036
		f 4 -849 -1446 -1359 1446
		mu 0 4 316 751 1036 1037
		f 4 -1420 1447 -398 -1447
		mu 0 4 1037 1072 317 316
		f 4 -1418 1448 -1058 -1448
		mu 0 4 1072 1070 310 317
		f 4 -392 -1449 -1417 1449
		mu 0 4 311 310 1070 1071
		f 4 1450 -397 1451 -1413
		mu 0 4 1068 312 315 1069
		f 4 -869 -1451 -1412 1452
		mu 0 4 322 312 1068 1067
		f 4 -404 -1453 -1410 1453
		mu 0 4 323 322 1067 1066
		f 4 -889 -1454 -1408 1454
		mu 0 4 326 323 1066 1064
		f 4 -408 -1455 -1406 1455
		mu 0 4 327 326 1064 1065
		f 4 -845 1456 -847 1457
		mu 0 4 740 206 260 747
		f 4 -804 1458 -799 -1458
		mu 0 4 747 746 741 740
		f 4 1459 -751 1460 -756
		mu 0 4 700 695 694 701
		f 4 1461 -1015 1462 -1018
		mu 0 4 307 248 831 832
		f 4 1463 -328 -1462 -388
		mu 0 4 306 249 248 307
		f 4 1464 -981 1465 -984
		mu 0 4 672 669 808 809
		f 4 1466 -716 -1465 -719
		mu 0 4 302 247 669 672
		f 4 -326 -1467 -383 1467
		mu 0 4 242 247 302 301
		f 4 1468 -321 -1468 -381
		mu 0 4 300 243 242 301
		f 4 1469 -959 -1469 -961
		mu 0 4 297 238 243 300
		f 4 1470 -317 -1470 -377
		mu 0 4 296 239 238 297
		f 4 -711 -1471 -708 1471
		mu 0 4 663 239 296 660
		f 4 1472 -313 -1472 -373
		mu 0 4 292 235 234 293
		f 4 1473 -939 -1473 -941
		mu 0 4 288 231 235 292
		f 4 1474 -310 -1474 -368
		mu 0 4 287 232 231 288
		f 4 1475 -906 1476 -909
		mu 0 4 285 228 784 787
		f 4 1477 -306 -1476 -365
		mu 0 4 283 224 228 285
		f 4 1478 -302 -1478 -362
		mu 0 4 282 225 224 283
		f 4 1479 -301 1480 -357
		mu 0 4 277 220 223 278
		f 4 1481 -297 1482 -353
		mu 0 4 273 216 219 274
		f 4 1483 -290 1484 -350
		mu 0 4 270 213 212 271
		f 4 1485 -885 -1484 -887
		mu 0 4 267 208 213 270
		f 4 1486 -286 -1486 -346
		mu 0 4 266 209 208 267
		f 4 1487 -865 -1487 -867
		mu 0 4 256 201 209 266
		f 4 -1488 -339 1488 -279
		mu 0 4 201 256 259 202
		f 4 -275 1489 -334 1490
		mu 0 4 198 197 255 254
		f 4 -1062 -1491 -1060 1491
		mu 0 4 205 198 254 261
		f 4 -283 -1492 -340 -1457
		mu 0 4 206 205 261 260
		f 4 1492 -1129 1493 1494
		mu 0 4 1073 889 888 1074
		f 4 1495 1496 -1132 -1493
		mu 0 4 1073 1075 890 889
		f 4 1497 -1134 1498 1499
		mu 0 4 1076 892 891 1077
		f 4 1500 -1138 1501 1502
		mu 0 4 1078 894 893 1079
		f 4 1503 -1140 -1501 1504
		mu 0 4 1080 895 894 1078
		f 4 1505 -1143 1506 1507
		mu 0 4 1081 897 896 1082
		f 4 1508 -1145 -1506 1509
		mu 0 4 1083 898 897 1081
		f 4 -1147 -1509 1510 1511
		mu 0 4 899 898 1083 1084
		f 4 1512 -1149 -1512 1513
		mu 0 4 1085 900 899 1084
		f 4 1514 -1151 -1513 1515
		mu 0 4 1086 901 900 1085
		f 4 1516 -1153 -1515 1517
		mu 0 4 1087 902 901 1086
		f 4 -1155 -1517 1518 1519
		mu 0 4 903 902 1087 1088
		f 4 1520 -1157 -1520 1521
		mu 0 4 1089 905 904 1090
		f 4 1522 -1159 -1521 1523
		mu 0 4 1091 906 905 1089
		f 4 1524 -1162 -1523 1525
		mu 0 4 1092 907 906 1091
		f 4 1526 -1163 1527 1528
		mu 0 4 1093 909 908 1094
		f 4 1529 -1166 -1527 1530
		mu 0 4 1095 910 909 1093
		f 4 1531 -1168 -1530 1532
		mu 0 4 1096 911 910 1095
		f 4 1533 -1172 1534 1535
		mu 0 4 1097 912 913 1098
		f 4 1536 -1175 1537 1538
		mu 0 4 1099 914 915 1100
		f 4 1539 -1176 1540 1541
		mu 0 4 1101 917 916 1102
		f 4 1542 -1179 -1540 1543
		mu 0 4 1103 918 917 1101
		f 4 1544 -1181 -1543 1545
		mu 0 4 1104 919 918 1103
		f 4 1546 -1183 -1545 1547
		mu 0 4 1105 920 919 1104
		f 4 -1547 1548 1549 -1185
		mu 0 4 920 1105 1106 921
		f 4 1550 -1187 1551 1552
		mu 0 4 1107 923 922 1108
		f 4 -1190 -1551 1553 1554
		mu 0 4 924 923 1107 1109
		f 4 -1192 -1555 1555 -1494
		mu 0 4 888 924 1109 1074
		f 4 1556 -1065 1557 -855
		mu 0 4 763 852 851 484
		f 4 -820 1558 -1068 -1557
		mu 0 4 763 762 853 852
		f 4 1559 -1070 1560 -772
		mu 0 4 716 855 854 717
		f 4 1561 -1074 1562 -1030
		mu 0 4 531 857 856 840
		f 4 1563 -1076 -1562 -620
		mu 0 4 530 858 857 531
		f 4 1564 -1079 1565 -996
		mu 0 4 680 860 859 817
		f 4 1566 -1081 -1565 -731
		mu 0 4 526 861 860 680
		f 4 -1083 -1567 -615 1567
		mu 0 4 862 861 526 525
		f 4 1568 -1085 -1568 -613
		mu 0 4 524 863 862 525
		f 4 1569 -1087 -1569 -969
		mu 0 4 521 864 863 524
		f 4 1570 -1089 -1570 -609
		mu 0 4 520 865 864 521
		f 4 -1091 -1571 -700 1571
		mu 0 4 866 865 520 652
		f 4 1572 -1093 -1572 -605
		mu 0 4 516 868 867 517
		f 4 1573 -1095 -1573 -949
		mu 0 4 512 869 868 516
		f 4 1574 -1098 -1574 -600
		mu 0 4 511 870 869 512
		f 4 1575 -1099 1576 -921
		mu 0 4 509 872 871 795
		f 4 1577 -1102 -1576 -597
		mu 0 4 507 873 872 509
		f 4 1578 -1104 -1578 -594
		mu 0 4 506 874 873 507
		f 4 1579 -1108 1580 -589
		mu 0 4 501 875 876 502
		f 4 1581 -1111 1582 -585
		mu 0 4 497 877 878 498
		f 4 1583 -1112 1584 -582
		mu 0 4 494 880 879 495
		f 4 1585 -1115 -1584 -895
		mu 0 4 491 881 880 494
		f 4 1586 -1117 -1586 -578
		mu 0 4 490 882 881 491
		f 4 1587 -1119 -1587 -875
		mu 0 4 480 883 882 490
		f 4 -1588 -571 1588 -1121
		mu 0 4 883 480 483 884
		f 4 1589 -1123 1590 -566
		mu 0 4 478 886 885 479
		f 4 -1126 -1590 -1052 1591
		mu 0 4 887 886 478 485
		f 4 -1128 -1592 -572 -1558
		mu 0 4 851 887 485 484
		f 4 1592 -1193 1593 -1338
		mu 0 4 1025 926 925 1026
		f 4 1594 -1196 -1593 -1336
		mu 0 4 1024 927 926 1025
		f 4 1595 -1198 1596 -1333
		mu 0 4 1022 929 928 1023
		f 4 1597 -1202 1598 -1331
		mu 0 4 1020 931 930 1021
		f 4 1599 -1204 -1598 -1328
		mu 0 4 1019 932 931 1020
		f 4 1600 -1207 1601 -1326
		mu 0 4 1017 934 933 1018
		f 4 1602 -1209 -1601 -1323
		mu 0 4 1016 935 934 1017
		f 4 1603 -1211 -1603 -1321
		mu 0 4 1015 936 935 1016
		f 4 -1213 -1604 -1319 1604
		mu 0 4 937 936 1015 1014
		f 4 1605 -1215 -1605 -1317
		mu 0 4 1013 938 937 1014
		f 4 -1217 -1606 -1315 1606
		mu 0 4 939 938 1013 1012
		f 4 1607 -1219 -1607 -1313
		mu 0 4 1011 940 939 1012
		f 4 -1221 -1608 -1311 1608
		mu 0 4 942 941 1010 1009
		f 4 1609 -1223 -1609 -1309
		mu 0 4 1008 943 942 1009
		f 4 1610 -1226 -1610 -1307
		mu 0 4 1007 944 943 1008
		f 4 1611 -1227 1612 -1304
		mu 0 4 1005 946 945 1006
		f 4 -1230 -1612 -1302 1613
		mu 0 4 947 946 1005 1004
		f 4 1614 -1232 -1614 -1300
		mu 0 4 1003 948 947 1004
		f 4 1615 -1236 1616 -1297
		mu 0 4 1001 949 950 1002
		f 4 1617 -1239 1618 -1294
		mu 0 4 999 951 952 1000
		f 4 -1240 1619 -1355 1620
		mu 0 4 954 953 1035 1034
		f 4 1621 -1243 -1621 -1353
		mu 0 4 1033 955 954 1034
		f 4 -1245 -1622 -1351 1622
		mu 0 4 956 955 1033 1032
		f 4 1623 -1247 -1623 -1349
		mu 0 4 1030 957 956 1032
		f 4 -1624 -1348 1624 -1249
		mu 0 4 957 1030 1031 958
		f 4 -1251 1625 -1344 1626
		mu 0 4 960 959 1029 1028
		f 4 1627 -1254 -1627 -1342
		mu 0 4 1027 961 960 1028
		f 4 -1256 -1628 -1340 -1594
		mu 0 4 925 961 1027 1026
		f 4 1628 -1539 1629 -527
		mu 0 4 441 1099 1100 442
		f 4 1630 -1536 1631 -531
		mu 0 4 445 1097 1098 446
		f 4 -536 1632 -1533 1633
		mu 0 4 451 450 1096 1095
		f 4 -539 -1634 -1531 1634
		mu 0 4 453 451 1095 1093
		f 4 -918 -1635 -1529 1635
		mu 0 4 793 453 1093 1094
		f 4 1636 -1526 1637 -542
		mu 0 4 455 1092 1091 456
		f 4 -947 -1638 -1524 1638
		mu 0 4 460 456 1091 1089
		f 4 -547 -1639 -1522 1639
		mu 0 4 461 460 1089 1090
		f 4 -1519 1640 -702 -1640
		mu 0 4 1088 1087 464 654
		f 4 -551 -1641 -1518 1641
		mu 0 4 465 464 1087 1086
		f 4 -967 -1642 -1516 1642
		mu 0 4 468 465 1086 1085
		f 4 -555 -1643 -1514 1643
		mu 0 4 469 468 1085 1084
		f 4 -1511 1644 -557 -1644
		mu 0 4 1084 1083 470 469
		f 4 -728 -1645 -1510 1645
		mu 0 4 678 470 1083 1081
		f 4 1646 -993 -1646 -1508
		mu 0 4 1082 815 678 1081
		f 4 -562 1647 -1505 1648
		mu 0 4 475 474 1080 1078
		f 4 1649 -1027 -1649 -1503
		mu 0 4 1079 838 475 1078
		f 4 -768 1650 -1500 1651
		mu 0 4 713 712 1076 1077
		f 4 -816 1652 -1496 1653
		mu 0 4 759 758 1075 1073
		f 4 -853 -1654 -1495 1654
		mu 0 4 428 759 1073 1074
		f 4 -1556 1655 -514 -1655
		mu 0 4 1074 1109 429 428
		f 4 -1554 1656 -1054 -1656
		mu 0 4 1109 1107 422 429
		f 4 -508 -1657 -1553 1657
		mu 0 4 423 422 1107 1108
		f 4 1658 -513 1659 -1549
		mu 0 4 1105 424 427 1106
		f 4 -873 -1659 -1548 1660
		mu 0 4 434 424 1105 1104
		f 4 -520 -1661 -1546 1661
		mu 0 4 435 434 1104 1103
		f 4 -893 -1662 -1544 1662
		mu 0 4 438 435 1103 1101
		f 4 -524 -1663 -1542 1663
		mu 0 4 439 438 1101 1102
		f 4 -625 1664 -623 1665
		mu 0 4 539 538 535 534
		f 4 -1 1666 -7 -1666
		mu 0 4 1 0 7 6
		f 4 -63 -1667 -61 1667
		mu 0 4 59 7 0 57
		f 4 -106 -1668 -104 1668
		mu 0 4 87 59 57 85
		f 4 -149 -1669 -147 1669
		mu 0 4 115 87 85 113
		f 4 -192 -1670 -190 1670
		mu 0 4 143 115 113 141
		f 4 -235 -1671 -233 1671
		mu 0 4 171 143 141 169
		f 4 -654 -1672 -650 1672
		mu 0 4 595 594 589 588
		f 4 -1291 1673 -1289 -1673
		mu 0 4 997 476 482 995
		f 4 -570 -1674 -567 1674
		mu 0 4 483 482 476 479
		f 4 -1591 1675 -1589 -1675
		mu 0 4 479 885 884 483
		f 4 -1122 -1676 -1125 1676
		mu 0 4 426 884 885 420
		f 4 -512 -1677 -509 1677
		mu 0 4 427 426 420 423
		f 4 -1660 -1678 -1658 1678
		mu 0 4 1106 427 423 1108
		f 4 -1552 1679 -1550 -1679
		mu 0 4 1108 922 921 1106
		f 4 -1186 -1680 -1189 1680
		mu 0 4 370 921 922 364
		f 4 -454 -1681 -451 1681
		mu 0 4 371 370 364 367
		f 4 -1347 -1682 -1345 1682
		mu 0 4 1031 371 367 1029
		f 4 -1626 1683 -1625 -1683
		mu 0 4 1029 959 958 1031
		f 4 -1250 -1684 -1253 1684
		mu 0 4 314 958 959 308
		f 4 -396 -1685 -393 1685
		mu 0 4 315 314 308 311
		f 4 -1452 -1686 -1450 1686
		mu 0 4 1069 315 311 1071
		f 4 -1416 1687 -1414 -1687
		mu 0 4 1071 252 258 1069
		f 4 -338 -1688 -335 1688
		mu 0 4 259 258 252 255
		f 4 -1490 1689 -1489 -1689
		mu 0 4 255 197 202 259
		f 4 -280 -1690 -274 -1665
		mu 0 4 203 202 197 196
		f 4 1690 1691 -99 1692
		mu 0 4 1110 1111 82 53
		f 4 1693 1694 -142 -1692
		mu 0 4 1111 1112 110 82
		f 4 1695 1696 -185 -1695
		mu 0 4 1112 1113 138 110
		f 4 1697 1698 -228 -1697
		mu 0 4 1113 1114 166 138
		f 4 1699 1700 -271 -1699
		mu 0 4 1114 1115 194 166
		f 4 1701 1702 -690 -1701
		mu 0 4 1116 1117 641 640
		f 4 1703 1704 -1264 -1703
		mu 0 4 1118 1119 529 969
		f 4 -619 -1705 1705 1706
		mu 0 4 530 529 1119 1120
		f 4 1707 1708 -1564 -1707
		mu 0 4 1120 1121 858 530
		f 4 -1077 -1709 1709 1710
		mu 0 4 473 858 1121 1122
		f 4 -561 -1711 1711 1712
		mu 0 4 474 473 1122 1123
		f 4 -1648 -1713 1713 1714
		mu 0 4 1080 474 1123 1124
		f 4 1715 1716 -1504 -1715
		mu 0 4 1124 1125 895 1080
		f 4 -1141 -1717 1717 1718
		mu 0 4 417 895 1125 1126
		f 4 -503 -1719 1719 1720
		mu 0 4 418 417 1126 1127
		f 4 -1327 -1721 1721 1722
		mu 0 4 1019 418 1127 1128
		f 4 1723 -1600 -1723 1724
		mu 0 4 1129 932 1019 1128
		f 4 -1205 -1724 1725 1726
		mu 0 4 361 932 1129 1130
		f 4 -445 -1727 1727 1728
		mu 0 4 362 361 1130 1131
		f 4 -1440 -1729 1729 1730
		mu 0 4 1043 362 1131 1132
		f 4 1731 1732 -1368 -1731
		mu 0 4 1132 1133 305 1043
		f 4 -387 -1733 1733 1734
		mu 0 4 306 305 1133 1134
		f 4 1735 1736 -1464 -1735
		mu 0 4 1134 1135 249 306
		f 4 -329 -1737 1737 1738
		mu 0 4 250 249 1135 1136
		f 4 1739 1740 -648 -1739
		mu 0 4 1137 1138 585 584
		f 4 1741 -1693 -55 -1741
		mu 0 4 1139 1110 53 52
		f 4 1742 -1011 1743 1744
		mu 0 4 1140 829 828 1141
		f 4 1745 -1014 -1743 1746
		mu 0 4 1142 831 830 1143
		f 4 -1463 -1746 1747 1748
		mu 0 4 832 831 1142 1144
		f 4 1749 -1016 -1749 1750
		mu 0 4 1145 833 832 1144
		f 4 -1366 -1750 1751 1752
		mu 0 4 1042 833 1145 1146
		f 4 1753 -1442 -1753 1754
		mu 0 4 1147 834 1042 1146
		f 4 1755 -1019 -1754 1756
		mu 0 4 1148 835 834 1147
		f 4 1757 -1201 -1756 1758
		mu 0 4 1149 930 835 1148
		f 4 -1599 -1758 1759 1760
		mu 0 4 1021 930 1149 1150
		f 4 1761 -1330 -1761 1762
		mu 0 4 1151 836 1021 1150
		f 4 1763 -1022 -1762 1764
		mu 0 4 1152 837 836 1151
		f 4 1765 -1137 -1764 1766
		mu 0 4 1153 893 837 1152
		f 4 -1502 -1766 1767 1768
		mu 0 4 1079 893 1153 1154
		f 4 1769 -1650 -1769 1770
		mu 0 4 1155 838 1079 1154
		f 4 1771 -1025 -1770 1772
		mu 0 4 1156 839 838 1155
		f 4 1773 -1073 -1772 1774
		mu 0 4 1157 856 839 1156
		f 4 -1563 -1774 1775 1776
		mu 0 4 840 856 1157 1158
		f 4 1777 -1028 -1777 1778
		mu 0 4 1159 841 840 1158
		f 4 -1263 -1778 1779 1780
		mu 0 4 968 841 1159 1160
		f 4 1781 -1031 -1781 1782
		mu 0 4 1161 843 842 1162
		f 4 1783 -1034 -1782 1784
		mu 0 4 1163 845 844 1164
		f 4 1785 -1036 -1784 1786
		mu 0 4 1165 846 845 1163
		f 4 1787 -1038 -1786 1788
		mu 0 4 1166 847 846 1165
		f 4 1789 -1040 -1788 1790
		mu 0 4 1167 848 847 1166
		f 4 1791 -1042 -1790 1792
		mu 0 4 1168 849 848 1167
		f 4 -1044 -1792 1793 -1744
		mu 0 4 850 849 1168 1169
		f 4 -748 1794 -1745 1795
		mu 0 4 692 691 1140 1141
		f 4 -1794 1796 -793 -1796
		mu 0 4 1169 1168 733 734
		f 4 -791 -1797 -1793 1797
		mu 0 4 731 733 1168 1167
		f 4 -788 -1798 -1791 1798
		mu 0 4 729 731 1167 1166
		f 4 -785 -1799 -1789 1799
		mu 0 4 727 729 1166 1165
		f 4 -782 -1800 -1787 1800
		mu 0 4 723 727 1165 1163
		f 4 -779 -1801 -1785 1801
		mu 0 4 724 723 1163 1164
		f 4 -775 -1802 -1783 1802
		mu 0 4 720 719 1161 1162
		f 4 -1780 1803 -1260 -1803
		mu 0 4 1160 1159 715 965
		f 4 -771 -1804 -1779 1804
		mu 0 4 716 715 1159 1158
		f 4 -1776 1805 -1560 -1805
		mu 0 4 1158 1157 855 716
		f 4 -1071 -1806 -1775 1806
		mu 0 4 711 855 1157 1156
		f 4 -767 -1807 -1773 1807
		mu 0 4 712 711 1156 1155
		f 4 -1651 -1808 -1771 1808
		mu 0 4 1076 712 1155 1154
		f 4 -1768 1809 -1498 -1809
		mu 0 4 1154 1153 892 1076
		f 4 -1135 -1810 -1767 1810
		mu 0 4 707 892 1153 1152
		f 4 -763 -1811 -1765 1811
		mu 0 4 708 707 1152 1151
		f 4 -1332 -1812 -1763 1812
		mu 0 4 1022 708 1151 1150
		f 4 -1760 1813 -1596 -1813
		mu 0 4 1150 1149 929 1022
		f 4 -1199 -1814 -1759 1814
		mu 0 4 703 929 1149 1148
		f 4 -759 -1815 -1757 1815
		mu 0 4 704 703 1148 1147
		f 4 -1443 -1816 -1755 1816
		mu 0 4 1039 704 1147 1146
		f 4 -1752 1817 -1362 -1817
		mu 0 4 1146 1145 699 1039
		f 4 -755 -1818 -1751 1818
		mu 0 4 700 699 1145 1144
		f 4 -1748 1819 -1460 -1819
		mu 0 4 1144 1142 695 700
		f 4 -752 -1820 -1747 -1795
		mu 0 4 696 695 1142 1143
		f 4 -841 1820 -794 1821
		mu 0 4 778 781 735 732
		f 4 -792 1822 -838 -1822
		mu 0 4 732 730 776 778
		f 4 -789 1823 -835 -1823
		mu 0 4 730 728 774 776
		f 4 -786 1824 -832 -1824
		mu 0 4 728 726 772 774
		f 4 -783 1825 -829 -1825
		mu 0 4 726 722 768 772
		f 4 -780 1826 -826 -1826
		mu 0 4 722 725 769 768
		f 4 -777 1827 -822 -1827
		mu 0 4 718 721 765 764
		f 4 -1259 -1828 -1261 1828
		mu 0 4 761 964 966 714
		f 4 -819 -1829 -773 1829
		mu 0 4 762 761 714 717
		f 4 -1559 -1830 -1561 1830
		mu 0 4 853 762 717 854
		f 4 -1069 -1831 -1072 1831
		mu 0 4 757 853 854 710
		f 4 -815 -1832 -769 1832
		mu 0 4 758 757 710 713
		f 4 -1653 -1833 -1652 1833
		mu 0 4 1075 758 713 1077
		f 4 -1497 -1834 -1499 1834
		mu 0 4 890 1075 1077 891
		f 4 -1133 -1835 -1136 1835
		mu 0 4 753 890 891 706
		f 4 -811 -1836 -765 1836
		mu 0 4 754 753 706 709
		f 4 -1335 -1837 -1334 1837
		mu 0 4 1024 754 709 1023
		f 4 -1597 1838 -1595 -1838
		mu 0 4 1023 928 927 1024
		f 4 -1197 -1839 -1200 1839
		mu 0 4 749 927 928 702
		f 4 -807 -1840 -761 1840
		mu 0 4 750 749 702 705
		f 4 -1445 -1841 -1444 1841
		mu 0 4 1038 750 705 1040
		f 4 -1361 -1842 -1363 1842
		mu 0 4 745 1038 1040 698
		f 4 -803 -1843 -757 1843
		mu 0 4 746 745 698 701
		f 4 -1459 -1844 -1461 1844
		mu 0 4 741 746 701 694
		f 4 -800 -1845 -753 1845
		mu 0 4 742 741 694 697
		f 4 -750 -1821 -795 -1846
		mu 0 4 690 693 737 736
		f 4 -73 1846 -74 1847
		mu 0 4 18 65 66 21
		f 4 -116 1848 -117 -1847
		mu 0 4 65 93 94 66
		f 4 -159 1849 -160 -1849
		mu 0 4 93 121 122 94
		f 4 -202 1850 -203 -1850
		mu 0 4 121 149 150 122
		f 4 -245 1851 -246 -1851
		mu 0 4 149 177 178 150
		f 4 -666 -1852 -662 1852
		mu 0 4 611 610 605 604
		f 4 1853 -1282 -1853 -1285
		mu 0 4 492 496 988 991
		f 4 1854 -584 -1854 -583
		mu 0 4 495 497 496 492
		f 4 1855 -1582 -1855 -1585
		mu 0 4 879 877 497 495
		f 4 1856 -1109 -1856 -1114
		mu 0 4 436 440 877 879
		f 4 1857 -526 -1857 -525
		mu 0 4 439 441 440 436
		f 4 1858 -1629 -1858 -1664
		mu 0 4 1102 1099 441 439
		f 4 1859 -1537 -1859 -1541
		mu 0 4 916 914 1099 1102
		f 4 1860 -1173 -1860 -1178
		mu 0 4 380 384 914 916
		f 4 1861 -468 -1861 -467
		mu 0 4 383 385 384 380
		f 4 1862 -1293 -1862 -1356
		mu 0 4 1035 999 385 383
		f 4 -1620 1863 -1618 -1863
		mu 0 4 1035 953 951 999
		f 4 1864 -1237 -1864 -1242
		mu 0 4 324 328 951 953
		f 4 1865 -410 -1865 -409
		mu 0 4 327 329 328 324
		f 4 1866 -1421 -1866 -1456
		mu 0 4 1065 1062 329 327
		f 4 1867 -1401 -1867 -1405
		mu 0 4 268 272 1062 1065
		f 4 1868 -352 -1868 -351
		mu 0 4 271 273 272 268
		f 4 1869 -1482 -1869 -1485
		mu 0 4 212 216 273 271
		f 4 1870 -294 -1870 -293
		mu 0 4 215 217 216 212
		f 4 -631 1871 -632 -1871
		mu 0 4 551 550 553 552
		f 4 -19 -1848 -21 -1872
		mu 0 4 19 18 21 20
		f 4 -76 1872 -77 1873
		mu 0 4 22 67 68 25
		f 4 -119 1874 -120 -1873
		mu 0 4 67 95 96 68
		f 4 -162 1875 -163 -1875
		mu 0 4 95 123 124 96
		f 4 -205 1876 -206 -1876
		mu 0 4 123 151 152 124
		f 4 -248 1877 -249 -1877
		mu 0 4 151 179 180 152
		f 4 -669 -1878 -665 1878
		mu 0 4 615 614 609 608
		f 4 1879 -1280 -1879 -1283
		mu 0 4 499 500 986 989
		f 4 1880 -588 -1880 -586
		mu 0 4 498 501 500 499
		f 4 1881 -1580 -1881 -1583
		mu 0 4 878 875 501 498
		f 4 1882 -1106 -1882 -1110
		mu 0 4 443 444 875 878
		f 4 1883 -530 -1883 -528
		mu 0 4 442 445 444 443
		f 4 1884 -1631 -1884 -1630
		mu 0 4 1100 1097 445 442
		f 4 1885 -1534 -1885 -1538
		mu 0 4 915 912 1097 1100
		f 4 1886 -1170 -1886 -1174
		mu 0 4 387 388 912 915
		f 4 1887 -472 -1887 -470
		mu 0 4 386 389 388 387
		f 4 1888 -1296 -1888 -1295
		mu 0 4 1000 1001 389 386
		f 4 -1619 1889 -1616 -1889
		mu 0 4 1000 952 949 1001
		f 4 1890 -1234 -1890 -1238
		mu 0 4 331 332 949 952
		f 4 1891 -414 -1891 -412
		mu 0 4 330 333 332 331
		f 4 1892 -1423 -1892 -1422
		mu 0 4 1063 1060 333 330
		f 4 1893 -1398 -1893 -1402
		mu 0 4 275 276 1060 1063
		f 4 1894 -356 -1894 -354
		mu 0 4 274 277 276 275
		f 4 1895 -1480 -1895 -1483
		mu 0 4 219 220 277 274
		f 4 1896 -298 -1896 -296
		mu 0 4 218 221 220 219
		f 4 -633 1897 -634 -1897
		mu 0 4 555 554 557 556
		f 4 -23 -1874 -25 -1898
		mu 0 4 23 22 25 24
		f 4 -635 1898 -636 1899
		mu 0 4 559 558 561 560
		f 4 -27 1900 -29 -1899
		mu 0 4 27 26 29 28
		f 4 -79 1901 -80 -1901
		mu 0 4 26 69 70 29
		f 4 -122 1902 -123 -1902
		mu 0 4 69 97 98 70
		f 4 -165 1903 -166 -1903
		mu 0 4 97 125 126 98
		f 4 -208 1904 -209 -1904
		mu 0 4 125 153 154 126
		f 4 -251 1905 -252 -1905
		mu 0 4 153 181 182 154
		f 4 -668 1906 -671 -1906
		mu 0 4 613 612 617 616
		f 4 -1281 1907 -1279 -1907
		mu 0 4 987 503 505 985
		f 4 -593 -1908 -590 1908
		mu 0 4 506 505 503 502
		f 4 -1581 1909 -1579 -1909
		mu 0 4 502 876 874 506
		f 4 -1105 -1910 -1107 1910
		mu 0 4 449 874 876 447
		f 4 -535 -1911 -532 1911
		mu 0 4 450 449 447 446
		f 4 -1633 -1912 -1632 1912
		mu 0 4 1096 450 446 1098
		f 4 -1535 1913 -1532 -1913
		mu 0 4 1098 913 911 1096
		f 4 -1169 -1914 -1171 1914
		mu 0 4 393 911 913 391
		f 4 -477 -1915 -474 1915
		mu 0 4 394 393 391 390
		f 4 -1299 -1916 -1298 1916
		mu 0 4 1003 394 390 1002
		f 4 -1617 1917 -1615 -1917
		mu 0 4 1002 950 948 1003
		f 4 -1233 -1918 -1235 1918
		mu 0 4 337 948 950 335
		f 4 -419 -1919 -416 1919
		mu 0 4 338 337 335 334
		f 4 -1425 -1920 -1424 1920
		mu 0 4 1059 338 334 1061
		f 4 -1399 1921 -1396 -1921
		mu 0 4 1061 279 281 1059
		f 4 -361 -1922 -358 1922
		mu 0 4 282 281 279 278
		f 4 -1481 1923 -1479 -1923
		mu 0 4 278 223 225 282
		f 4 -303 -1924 -300 -1900
		mu 0 4 226 225 223 222
		f 4 -86 1924 -935 1925
		mu 0 4 74 37 803 802
		f 4 -129 -1926 -933 1926
		mu 0 4 102 74 802 801
		f 4 -172 -1927 -931 1927
		mu 0 4 130 102 801 800
		f 4 -215 -1928 -929 1928
		mu 0 4 158 130 800 798
		f 4 -258 -1929 -927 1929
		mu 0 4 186 158 798 799
		f 4 1930 -676 -1930 -925
		mu 0 4 797 623 622 796
		f 4 1931 -1275 -1931 -1277
		mu 0 4 794 510 981 983
		f 4 1932 -599 -1932 -922
		mu 0 4 795 511 510 794
		f 4 1933 -1575 -1933 -1577
		mu 0 4 871 870 511 795
		f 4 1934 -1097 -1934 -1101
		mu 0 4 792 454 870 871
		f 4 1935 -541 -1935 -919
		mu 0 4 793 455 454 792
		f 4 1936 -1637 -1936 -1636
		mu 0 4 1094 1092 455 793
		f 4 1937 -1525 -1937 -1528
		mu 0 4 908 907 1092 1094
		f 4 1938 -1161 -1938 -1165
		mu 0 4 790 398 907 908
		f 4 1939 -483 -1939 -916
		mu 0 4 791 399 398 790
		f 4 1940 -1306 -1940 -1305
		mu 0 4 1006 1007 399 791
		f 4 1941 -1611 -1941 -1613
		mu 0 4 945 944 1007 1006
		f 4 1942 -1225 -1942 -1229
		mu 0 4 788 342 944 945
		f 4 1943 -425 -1943 -913
		mu 0 4 789 343 342 788
		f 4 1944 -1429 -1944 -1428
		mu 0 4 1057 1055 343 789
		f 4 1945 -1389 -1945 -1392
		mu 0 4 786 286 1055 1057
		f 4 1946 -367 -1946 -910
		mu 0 4 787 287 286 786
		f 4 1947 -1475 -1947 -1477
		mu 0 4 784 232 287 787
		f 4 -311 -1948 -907 1948
		mu 0 4 233 232 784 785
		f 4 1949 -639 -1949 -905
		mu 0 4 783 567 566 782
		f 4 -38 -1950 -936 -1925
		mu 0 4 37 36 804 803
		f 4 1950 -997 1951 -1702
		mu 0 4 1116 820 819 1117
		f 4 1952 -1000 -1951 -1700
		mu 0 4 1114 822 821 1115
		f 4 1953 -1002 -1953 -1698
		mu 0 4 1113 823 822 1114
		f 4 1954 -1004 -1954 -1696
		mu 0 4 1112 824 823 1113
		f 4 1955 -1006 -1955 -1694
		mu 0 4 1111 825 824 1112
		f 4 1956 -1008 -1956 -1691
		mu 0 4 1110 826 825 1111
		f 4 -1010 -1957 -1742 1957
		mu 0 4 827 826 1110 1139
		f 4 1958 -977 -1958 -1740
		mu 0 4 1137 806 805 1138
		f 4 1959 -980 -1959 -1738
		mu 0 4 1135 808 807 1136
		f 4 -1466 -1960 -1736 1960
		mu 0 4 809 808 1135 1134
		f 4 1961 -982 -1961 -1734
		mu 0 4 1133 810 809 1134
		f 4 -1371 -1962 -1732 1962
		mu 0 4 1045 810 1133 1132
		f 4 1963 -1439 -1963 -1730
		mu 0 4 1131 811 1045 1132
		f 4 1964 -985 -1964 -1728
		mu 0 4 1130 812 811 1131
		f 4 1965 -1206 -1965 -1726
		mu 0 4 1129 933 812 1130
		f 4 -1602 -1966 -1725 1966
		mu 0 4 1018 933 1129 1128
		f 4 1967 -1325 -1967 -1722
		mu 0 4 1127 813 1018 1128
		f 4 1968 -988 -1968 -1720
		mu 0 4 1126 814 813 1127
		f 4 1969 -1142 -1969 -1718
		mu 0 4 1125 896 814 1126
		f 4 -1507 -1970 -1716 1970
		mu 0 4 1082 896 1125 1124
		f 4 1971 -1647 -1971 -1714
		mu 0 4 1123 815 1082 1124
		f 4 1972 -991 -1972 -1712
		mu 0 4 1122 816 815 1123
		f 4 1973 -1078 -1973 -1710
		mu 0 4 1121 859 816 1122
		f 4 -1566 -1974 -1708 1974
		mu 0 4 817 859 1121 1120
		f 4 1975 -994 -1975 -1706
		mu 0 4 1119 818 817 1120
		f 4 -1266 -1976 -1704 -1952
		mu 0 4 971 818 1119 1118;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
	setAttr ".vcs" 2;
createNode lightLinker -s -n "lightLinker1";
	rename -uid "5943BFEC-40E9-CB84-82B8-2D8C6AA4C196";
	setAttr -s 3 ".lnk";
	setAttr -s 3 ".slnk";
createNode displayLayerManager -n "layerManager";
	rename -uid "89450CED-4519-72CE-15F4-E0BF747750AC";
createNode displayLayer -n "defaultLayer";
	rename -uid "6831EF22-447A-5DEC-52C8-C7A095C5780A";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "1C3DBFB4-462E-EA81-4EF4-5791ABC6EDEF";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "94D5092D-48B8-6401-A2B8-C7A51927978C";
	setAttr ".g" yes;
createNode skinCluster -n "Jubka_dla_pereodevanija_skinCluster";
	rename -uid "69776283-4E6E-B465-41C9-769CA79BCBA8";
	setAttr -s 988 ".wl";
	setAttr ".wl[0:176].w"
		1 4 1
		2 4 0.84180660855971234 5 0.15819339144028768
		2 6 0.71650602836622579 7 0.28349397163377432
		1 6 1
		2 6 0.72732112879450095 7 0.27267887120549911
		1 6 1
		2 6 0.76565757353421493 7 0.23434242646578501
		1 6 1
		4 1 0.0025645330954000112 4 0.48810754180544069 6 0.50252860144272204 
		7 0.0067993236523083552
		4 1 0.0049339664560086828 4 0.48009961564210113 6 0.51205570990980942 
		7 0.0029107079856710008
		2 4 0.88551222389593953 5 0.11448777610406044
		2 4 0.98049900783472088 5 0.019500992165279122
		2 1 0.012676517990224356 4 0.9873234820097756
		2 1 0.0076031407825585253 6 0.99239685921744147
		2 1 0.0078925631804401142 6 0.99210743681955993
		2 1 0.010028619376887824 6 0.98997138062311218
		4 1 0.02395493161095338 4 0.48189700869412222 6 0.49312305866578399 
		7 0.0010250010274101844
		3 1 0.013477224240506036 4 0.98010793688632003 5 0.006414838873173981
		2 1 0.54125263158816861 4 0.45874736841183145
		2 1 0.47354129487604107 6 0.52645870512395898
		2 1 0.43700290517163759 6 0.56299709482836247
		3 1 0.42632969820870359 2 0.0010448620462824658 6 0.5726254397450139
		4 1 0.588814511112007 2 0.013515317634307579 4 0.18942193407441518 
		6 0.20824823717927032
		3 1 0.55290582885565509 2 0.0081841016696385799 4 0.43891006947470629
		4 1 0.68093321699623255 2 0.2058851155508109 4 0.060208129923472138 
		6 0.052973537529484395
		3 1 0.71270595083185084 2 0.17422382481098336 6 0.11307022435716582
		3 1 0.73602875484787544 2 0.13974505502820983 6 0.12422619012391475
		3 1 0.73703586983129554 2 0.1251774617452921 6 0.13778666842341236
		4 1 0.725818504019908 2 0.13087882237622323 4 0.060312618974610627 
		6 0.082990054629258195
		3 1 0.73043276201097218 2 0.15589558103759973 4 0.1136716569514281
		4 1 0.6485868995652152 2 0.23283138559146785 4 0.040911123893753287 
		6 0.077670590949563731
		4 1 0.67006431103866682 2 0.20310906691684927 3 0.0013925350248241309 
		6 0.12543408701965986
		3 1 0.68714945140819317 2 0.18765160280296164 6 0.12519894578884519
		3 1 0.69130730258497564 2 0.18114438488756121 6 0.12754831252746313
		4 1 0.69225458158625175 2 0.16551250615642318 4 0.059791487968827321 
		6 0.082441424288497461
		4 1 0.68932054278916677 2 0.19186348725672914 4 0.08834633642440165 
		6 0.030469633529702597
		1 4 1
		2 4 0.83439882094042639 5 0.16560117905957364
		2 6 0.73234187515358429 7 0.26765812484641582
		1 6 1
		2 6 0.75116054549493094 7 0.24883945450506909
		1 6 1
		2 6 0.82530333134615419 7 0.17469666865384575
		1 6 1
		4 1 0.014057753219493069 4 0.48828411355079682 6 0.49241699483130158 
		7 0.0052411383965149634
		4 1 0.054314508145417321 4 0.47057104257832716 6 0.47238706071078984 
		7 0.0027273885647950847
		2 4 0.91272895436975909 5 0.087271045630240934
		2 4 0.99643117489676758 5 0.0035688251032324103
		2 1 0.010830104320859922 4 0.98916989567914004
		2 1 0.0070410971829005069 6 0.99295890281709953
		2 1 0.0066619069524336662 6 0.99333809304756637
		2 1 0.0078689371534889242 6 0.99213106284651109
		4 1 0.15423985963908382 2 0.0099008562546003907 4 0.41614140468442823 
		6 0.41971787942165661
		3 1 0.011729616703203704 4 0.9853645598210673 5 0.0029058234757289429
		2 1 0.072609661283936824 4 0.92739033871606313
		2 1 0.078986888511709194 6 0.9210131114882909
		2 1 0.079532996652471474 6 0.92046700334752851
		2 1 0.080888164810908145 6 0.9191118351890919
		4 1 0.30117246611401488 2 0.034014116989730378 4 0.32934003494934128 
		6 0.33547338194683607
		2 1 0.082324657636393614 4 0.91767534236360637
		2 1 0.52225296910080832 4 0.47774703089919168
		2 1 0.46752487806677617 6 0.53247512193322377
		2 1 0.43292157905912471 6 0.56707842094087535
		3 1 0.42785757951086323 2 0.0010603549653539956 6 0.57108206552378282
		4 1 0.46164346986729704 2 0.070849542017137598 4 0.22899070720864706 
		6 0.23851628090689289
		3 1 0.52584462250223818 2 0.0073367824393063118 4 0.46681859505845541
		4 1 0.69625961177943785 2 0.19695368821334253 4 0.064295286096418935 
		6 0.042491413910800593
		3 1 0.71138324465941938 2 0.17548645718884839 6 0.11313029815173223
		3 1 0.73159074624609122 2 0.15230347090853033 6 0.11610578284537852
		3 1 0.73475473147563086 2 0.13369212251519533 6 0.13155314600917384
		4 1 0.58237111270846986 2 0.11446418174783229 4 0.14479680884964374 
		6 0.15836789669404597
		4 1 0.73067613266888998 2 0.15927089624662366 4 0.10895008278906762 
		6 0.0011028882954188116
		4 1 0.67369973428411678 2 0.21579536643485178 4 0.051497425780999168 
		6 0.059007473500032208
		4 1 0.6913407014674029 2 0.1888610263192359 3 0.001007685811011044 
		6 0.11879058640235009
		3 1 0.70769887404429055 2 0.17082156566811657 6 0.12147956028759291
		3 1 0.71176499180239583 2 0.15964297802666028 6 0.12859203017094392
		4 1 0.6518119645658631 2 0.14691634072254525 4 0.091449531080227978 
		6 0.10982216363136099
		4 1 0.7130478626373925 2 0.17334976862299042 4 0.09786817744003623 
		6 0.015734191299580771
		4 1 0.059273152549538834 4 0.27755005952954637 6 0.65940869616335385 
		7 0.0037680917571136481
		4 1 0.15017616233869457 2 0.011349961024226468 4 0.24718685868019338 
		6 0.59128701795670335
		4 1 0.28864850072367498 2 0.03321206533709424 4 0.19759235869424954 
		6 0.48054707524491236
		4 1 0.45642420709375536 2 0.068051541022073253 4 0.14201320922261676 
		6 0.33351104266152981
		4 1 0.58252909333094827 2 0.11394007024719857 4 0.09397885849476792 
		6 0.20955197792707653
		4 1 0.65252576203993551 2 0.14726940767809266 4 0.060938071212941765 
		6 0.13926675906902714
		4 1 0.68843539936877862 2 0.16293196489853143 4 0.042187896124411463 
		6 0.10644473960827766
		4 1 0.7246065639004482 2 0.12960311786420955 4 0.038368525203286957 
		6 0.1074217930320554
		4 1 0.58302315631199575 2 0.013150664398061918 4 0.11365854006637202 
		6 0.29016763922357036
		4 1 0.024134790471114404 4 0.28612578493969282 6 0.68814273576820251 
		7 0.0015966888195524712
		4 1 0.0052895764079773124 4 0.2865786925951766 6 0.70390108257853434 
		7 0.0042306484144920995
		4 1 0.0051804108449066159 4 0.29106875622590989 6 0.69102164770129282 
		7 0.012729185225445385
		4 1 0.022234171699723752 4 0.29351668310009321 6 0.67629085648878728 
		7 0.0079582887101227479
		4 1 0.060160554627714601 2 0.0022058675771634067 4 0.65838476550084246 
		6 0.27924881229336063
		4 1 0.15188200823690093 2 0.012083249916415366 4 0.58654688682523648 
		6 0.24948785502114829
		4 1 0.29204796693060686 2 0.033613769649728301 4 0.47241143981786893 
		6 0.20192682360169834
		4 1 0.46122706019919629 2 0.068514767723305683 4 0.32089547069624047 
		6 0.14936270138122487
		4 1 0.58589377266823228 2 0.11446311731527169 4 0.19421134943941043 
		6 0.10543176057707476
		4 1 0.65464679790079305 2 0.14805339338032489 4 0.11975886227322034 
		6 0.077540946445658232
		4 1 0.68985801785028145 2 0.16469217567315958 4 0.082680551714772649 
		6 0.062769254761785354
		4 1 0.72791284673073786 2 0.13228142530652992 4 0.083775705727625299 
		6 0.056030022235106898
		4 1 0.59284197579972353 2 0.013995998608997704 4 0.26800439716428104 
		6 0.12515762842699779
		3 1 0.023809351312460224 4 0.68180999799913689 6 0.29438065068840297
		4 1 0.0049499982080933183 4 0.68632648183464406 6 0.30695363140652526 
		7 0.00176988854545389
		4 1 0.0052263932875691007 4 0.68975981245366857 6 0.30159844513787054 
		7 0.0034153491165751361
		4 1 0.022563439126403413 4 0.6776094327348261 6 0.29740853376571058 
		7 0.0024185943707072883
		1 4 1
		2 1 0.013437655952514999 4 0.986562344047485
		2 1 0.10270852421251758 4 0.89729147578748247
		4 1 0.61808886876527314 2 0.0066048660252750495 4 0.37184414353467088 
		6 0.0034621216747809636
		4 1 0.75142766759229795 2 0.15876554204629381 4 0.087179974341757741 
		6 0.0026268160196505261
		4 1 0.72993179938654151 2 0.17514643110071693 4 0.07951161188910362 
		6 0.015410157623637981
		4 1 0.70472024338405093 2 0.19637820066769671 4 0.071858051700977699 
		6 0.027043504247274697
		4 1 0.7472690560918942 2 0.16079200682501496 4 0.089807605162151999 
		6 0.0021313319209388627
		4 1 0.62251364083706029 2 0.007052306992889442 4 0.36754120601857287 
		6 0.0028928461514775464
		2 1 0.014471963240191593 4 0.98552803675980838
		1 4 1
		1 4 1
		1 4 1
		2 4 0.87602855305326366 5 0.12397144694673636
		2 4 0.80989887622680601 5 0.19010112377319405
		2 4 0.97486020925699213 5 0.025139790743007932
		3 1 0.011193671610419302 4 0.98147584253910281 5 0.0073304858504780173
		3 1 0.5145046420073851 2 0.010457475800845861 4 0.47503788219176907
		4 1 0.7119991791959368 2 0.15046426054451925 4 0.1342045759782374 
		6 0.0033319842813064882
		4 1 0.67973683656809636 2 0.18653403772863614 4 0.10134174806387354 
		6 0.032387377639394033
		4 1 0.7018853144966154 2 0.16761615770241944 4 0.11371327555049124 
		6 0.016785252250473962
		4 1 0.71506506911328038 2 0.15165162811556865 4 0.13031324042037459 
		6 0.002970062350776341
		3 1 0.45169363227745557 2 0.0078198627374829691 4 0.54048650498506146
		2 1 0.075524279289501728 4 0.92447572071049833
		3 1 0.0099834319541875997 4 0.98169740442109665 5 0.0083191636247158147
		2 4 0.97367529317209356 5 0.02632470682790642
		1 4 1
		2 1 0.0059191945437581271 4 0.99408080545624189
		2 1 0.06412317865725764 4 0.9358768213427423
		3 1 0.36183433047495045 2 0.0011510942717951429 4 0.63701457525325433
		3 1 0.72281300850572694 2 0.12759928016772004 4 0.14958771132655299
		4 1 0.70092245048298862 2 0.1537953097806431 4 0.12936679928259323 
		6 0.015915440453775027
		4 1 0.68004406497721814 2 0.17618586568963732 4 0.11272056614851324 
		6 0.031049503184631452
		3 1 0.72386707176668197 2 0.12286402242947496 4 0.15326890580384314
		3 1 0.3636379497847011 2 0.0010633517811935347 4 0.63529869843410536
		2 1 0.0076959707545552532 4 0.9923040292454447
		1 4 1
		2 4 0.83670545436450183 5 0.16329454563549817
		2 4 0.87557879859022669 5 0.12442120140977329
		2 4 0.75783465735044808 5 0.24216534264955195
		2 4 0.73525621982686107 5 0.26474378017313899
		1 4 1
		2 1 0.0048894703380319166 4 0.99511052966196811
		2 1 0.37746182092289354 4 0.6225381790771064
		4 1 0.71281977446906664 2 0.16601035864437139 4 0.11371819827376987 
		6 0.0074516686127921762
		4 1 0.66966253683963084 2 0.19487780342548822 4 0.088572506427007244 
		6 0.046887153307873582
		4 1 0.6916603025615593 2 0.17962354735349703 4 0.10139436164201263 
		6 0.02732178844293115
		4 1 0.71307736405582867 2 0.16590663754310048 4 0.11363072368203206 
		6 0.0073852747190387563
		2 1 0.37196973323791599 4 0.62803026676208407
		2 1 0.060464971367607041 4 0.93953502863239302
		2 1 0.0039256823641885099 4 0.99607431763581156
		1 4 1
		2 4 0.76584782965282272 5 0.23415217034717742
		2 4 0.76098603807203835 5 0.23901396192796176
		1 4 1
		2 1 0.0053660199321453432 4 0.99463398006785464
		2 1 0.41043638043162267 4 0.58956361956837733
		4 1 0.69920750711081414 2 0.1785890749225717 4 0.097675528732332179 
		6 0.024527889234282004
		4 1 0.6585494168541719 2 0.20876953853425273 4 0.07053892082943107 
		6 0.062142123782144197
		4 1 0.68227432954320566 2 0.19190793472187914 4 0.085051165946490218 
		6 0.040766569788425022
		4 1 0.70502125261546988 2 0.17497371766085104 4 0.10002019096059012 
		6 0.019984838763088934
		2 1 0.40960326704190719 4 0.59039673295809281
		2 1 0.062490291949414474 4 0.93750970805058553
		2 1 0.0050202069071906275 4 0.99497979309280937
		1 4 1
		2 4 0.81126607503605208 5 0.18873392496394792
		2 4 0.80975510779566084 5 0.19024489220433913
		1 4 1
		2 1 0.008854875521436727 4 0.99114512447856329
		2 1 0.45502569979591323 4 0.54497430020408677
		4 1 0.68996160399467532 2 0.19152223237067628 4 0.079039305123738912 
		6 0.039476858510909527
		4 1 0.65106122621783447 2 0.22266078676067722 4 0.052809451575327897 
		6 0.073468535446160499
		3 1 0.67580018691859256 2 0.20550663495353191 4 0.065827462175366072;
	setAttr ".wl[176:339].w"
		1 6 0.052865715952509468
		4 1 0.69974153544330664 2 0.18553628126164934 4 0.082660873660736892 
		6 0.032061309634307117
		2 1 0.474487240641914 4 0.52551275935808606
		2 1 0.067508217816695595 4 0.93249178218330442
		2 1 0.0075786499388446242 4 0.99242135006115539
		1 4 1
		4 1 0.0064483132954036085 4 0.7932819105683161 5 0.08556142875561884 
		6 0.11470834738066164
		4 4 0.78956722640222277 5 0.081848727954557846 6 0.1215985059980013 
		7 0.0069855396452178642
		4 4 0.85865124187072961 5 0.012006279263037573 6 0.12558804349427868 
		7 0.0037544353719541936
		4 1 0.017547447643593617 4 0.85400222086192656 5 0.0012118079495416398 
		6 0.12723852354493814
		4 1 0.51468983437271132 2 0.012844107399604839 4 0.41230965182466373 
		6 0.060156406403020293
		4 1 0.680239006010253 2 0.18805396067086405 4 0.069549844603593675 
		6 0.062157188715289254
		4 1 0.64591152256672535 2 0.21215810155459727 4 0.062942769749157843 
		6 0.078987606129519522
		4 1 0.62860068282536019 2 0.18907330402724015 4 0.10677264291616603 
		6 0.075553370231233791
		4 1 0.57421129690884309 2 0.14541821416691592 4 0.20455857153342699 
		6 0.075811917390813999
		4 1 0.42802290596686704 2 0.060858747530264018 4 0.43357691633086476 
		6 0.077541430172004225
		4 1 0.20879982092471944 2 0.023372672630191691 4 0.67540063007145734 
		6 0.092426876373631575
		4 1 0.092261729718793609 4 0.78736610951068375 5 0.012788388739786839 
		6 0.10758377203073571
		4 1 0.034832193345550148 4 0.81363690290107493 5 0.032954306415272749 
		6 0.11857659733810223
		4 4 0.47020677896866686 5 0.031095314748684769 6 0.46936376388984613 
		7 0.029334142392802177
		4 4 0.46992906713088761 5 0.029918315066505219 6 0.46398202175148662 
		7 0.0361705960511206
		4 4 0.49301800331625045 5 0.0092844229486991024 6 0.48170044212458485 
		7 0.015997131610465575
		4 1 0.020770828365033796 4 0.48175805768354335 6 0.49574717843963922 
		7 0.0017239355117836398
		4 1 0.50917896206422431 2 0.021577205850992653 4 0.23547433360524667 
		6 0.23376949847953654
		4 1 0.6856983620767404 2 0.17761705227482213 4 0.04488526370918916 
		6 0.09179932193924828
		4 1 0.64469469678757152 2 0.20099044870623251 4 0.047314683910774036 
		6 0.10700017059542202
		4 1 0.60418922569747346 2 0.17436465818218083 4 0.086957286380835275 
		6 0.13448882973951046
		4 1 0.52536998695951997 2 0.13068726889420398 4 0.15706317154023036 
		6 0.18687957260604574
		4 1 0.40145152723326505 2 0.078959739735203857 4 0.25368378409039327 
		6 0.26590494894113775
		4 1 0.25684174297995299 2 0.035971126591927735 4 0.35342994557177598 
		6 0.35375718485634322
		4 1 0.13778735639025189 4 0.42943628429973346 5 0.0093583709064894785 
		6 0.42341798840352513
		4 1 0.056074775937738838 4 0.46642633693563113 5 0.018744644248303619 
		6 0.45875424287832639
		4 1 0.0068252986476445895 4 0.11192561452269881 6 0.78000162382997462 
		7 0.10124746299968196
		4 4 0.11880531962754119 5 0.0052473982372614409 6 0.77293187248977224 
		7 0.1030154096454251
		4 4 0.12355560823732947 5 0.0021407989093513015 6 0.85465289501313468 
		7 0.019650697840184566
		4 1 0.019583483475445303 4 0.11744134059094014 6 0.86090629060972601 
		7 0.0020688853238886571
		4 1 0.54323046634323313 2 0.01351714616757589 4 0.055837179914163954 
		6 0.38741520757502712
		4 1 0.68989480448256635 2 0.18576284339526161 4 0.01023944762660676 
		6 0.11410290449556529
		4 1 0.64976865348658519 2 0.21265494189985257 4 0.011055183851107545 
		6 0.12652122076245459
		4 1 0.63385730212721769 2 0.18897935351876874 4 0.021829247329749203 
		6 0.15533409702426446
		4 1 0.58356522481794082 2 0.1451531891241474 4 0.040311976499858314 
		6 0.23096960955805346
		4 1 0.44831698319399976 2 0.060758621246780047 4 0.064387295547537818 
		6 0.42653710001168232
		4 1 0.22047122599651026 2 0.02332045233933016 4 0.089459398523577149 
		6 0.66674892314058243
		4 1 0.096988460540003665 4 0.10984164722236031 6 0.78123047662481104 
		7 0.011939415612824982
		4 1 0.036635826382273237 4 0.12190410292340231 6 0.8063930823960791 
		7 0.035066988298245443
		1 6 1
		2 1 0.012148445486040211 6 0.98785155451395978
		2 1 0.087550984338780752 6 0.91244901566121928
		2 1 0.57284753078055894 6 0.42715246921944106
		3 1 0.70164273958759893 2 0.19630689897171447 6 0.10205036144068649
		4 1 0.67331755357158662 2 0.21447897097810947 3 0.0053383320988879745 
		6 0.10686514335141588
		4 1 0.64307069060194522 2 0.23057174290198626 3 0.010757498067486772 
		6 0.11560006842858171
		3 1 0.69052032415481546 2 0.20228799119880508 6 0.10719168464637954
		2 1 0.59172326310204959 6 0.40827673689795047
		2 1 0.014111545398884462 6 0.98588845460111552
		1 6 1
		2 6 0.80565988821563173 7 0.19434011178436825
		2 6 0.80159239596544773 7 0.19840760403455229
		1 6 1
		2 1 0.0079880110016365379 6 0.99201198899836351
		2 1 0.080764365124108062 6 0.91923563487589199
		2 1 0.49851291125970021 6 0.50148708874029979
		3 1 0.70747383364153549 2 0.18040573602880583 6 0.11212043032965874
		4 1 0.68372521591991609 2 0.19657004592726013 3 0.002251970201341004 
		6 0.11745276795148274
		4 1 0.65877114962485872 2 0.21215994825308826 3 0.0041744693705975727 
		6 0.12489443275145538
		3 1 0.70219821499238089 2 0.18347611676278322 6 0.11432566824483589
		2 1 0.49587510218417824 6 0.50412489781582182
		2 1 0.0088990259221780922 6 0.99110097407782194
		1 6 1
		2 6 0.73346013433057522 7 0.26653986566942489
		2 6 0.73869989743175635 7 0.26130010256824365
		2 6 0.76882480836653921 7 0.23117519163346087
		2 6 0.75610709190368663 7 0.24389290809631345
		1 6 1
		2 1 0.011550487998172709 6 0.98844951200182729
		2 1 0.52067087688372515 6 0.47932912311627485
		3 1 0.69417027041037671 2 0.19330417645052222 6 0.11252555313910108
		4 1 0.64932793452182447 2 0.22107941802579836 3 0.0077492294374044276 
		6 0.12184341801497267
		4 1 0.67736379427252713 2 0.20504460422426699 3 0.0038351151328223257 
		6 0.11375648637038357
		3 1 0.70309070365641024 2 0.18804586518702138 6 0.10886343115656842
		2 1 0.5405924426401979 6 0.45940755735980215
		2 1 0.083696482737839584 6 0.91630351726216042
		2 1 0.0099957038216564389 6 0.99000429617834362
		1 6 1
		2 6 0.89829068527533729 7 0.10170931472466266
		2 6 0.90599954248263193 7 0.094000457517368047
		2 6 0.99005874973169072 7 0.0099412502683093023
		3 1 0.012101630045358538 6 0.98473004735608138 7 0.0031683225985600768
		3 1 0.52675779301914594 2 0.0082354051619648941 6 0.46500680181888915
		3 1 0.71990157636148355 2 0.15147404291779623 6 0.12862438072072019
		3 1 0.68469310009163054 2 0.19263700610972262 6 0.12266989379864675
		3 1 0.70675079339905411 2 0.17177283801226986 6 0.12147636858867604
		3 1 0.72197459108231909 2 0.1527903003661242 6 0.12523510855155676
		3 1 0.48602887286293622 2 0.0065729856563631634 6 0.50739814148070062
		2 1 0.085543779948889634 6 0.91445622005111038
		3 1 0.010810722366347614 6 0.98253796995706666 7 0.0066513076765857557
		2 6 0.97737835595853073 7 0.022621644041469328
		2 6 0.97884613006389254 7 0.021153869936107451
		3 1 0.012313571767817076 6 0.98173076101734003 7 0.0059556672148429182
		2 1 0.089805525686071586 6 0.91019447431392841
		3 1 0.53296543673887009 2 0.0062684623899579078 6 0.46076610087117198
		3 1 0.73565042949369963 2 0.15500254703499536 6 0.10934702347130508
		3 1 0.71498710968184953 2 0.17487192850132549 6 0.11014096181682501
		3 1 0.69162894246104045 2 0.19580213850288128 6 0.11256891903607823
		3 1 0.7372602565229226 2 0.15118528532174111 6 0.11155445815533623
		3 1 0.575054257406453 2 0.0077934987365346781 6 0.41715224385701233
		3 1 0.014003202597026945 6 0.97804258391547894 7 0.0079542134874941352
		3 1 0.0010515547339903528 6 0.97416454180728118 7 0.024783903458728523
		2 6 0.88320141430588472 7 0.11679858569411532
		2 6 0.88123594601536537 7 0.11876405398463466
		4 1 0.015878683222728097 4 0.13427813036943001 6 0.84008940240601881 
		7 0.0097537840012479685
		4 1 0.0058282051113619088 4 0.13852172069205809 6 0.82842963561202076 
		7 0.027220438583392126
		4 1 0.0040355918519446371 4 0.13506481473105397 6 0.8568017474261459 
		7 0.0040978459891387693
		4 1 0.021692005437629051 4 0.13165048269381929 6 0.8446206603286518 
		7 0.0020368515391588214
		4 1 0.58521009492012743 2 0.010552433695827481 4 0.05299800566002201 
		6 0.35123946572402315
		4 1 0.72906856761194361 2 0.13494513926595719 4 0.019245874530956789 
		6 0.11674041859114236
		4 1 0.69337570498017775 2 0.17271814755767412 4 0.020973762634488538 
		6 0.11293238482765927
		4 1 0.67441571578414972 2 0.15389319218417788 4 0.030567894487786042 
		6 0.14112319754388533
		4 1 0.62052670856463821 2 0.11905672043741616 4 0.046262564418266192 
		6 0.21415400657967634
		4 1 0.47551080675307339 2 0.053246364953928906 4 0.068271888166596351 
		6 0.40297094012639245
		4 1 0.24043409983583411 2 0.023394172216600485 4 0.09280906628649202 
		6 0.64336266166104761
		4 1 0.11032198118793515 2 0.0086965720565522122 4 0.11543954112999882 
		6 0.76554190562543045
		4 1 0.046469485547424055 4 0.13210414606354659 6 0.81803853381228475 
		7 0.0033878345764678879
		3 1 0.016225607735241423 4 0.84901247383875178 6 0.13476191842600685
		4 1 0.0057758075840634087 4 0.85224575438977979 6 0.14061750720101379 
		7 0.0013609308223463982
		3 1 0.0035926023210443542 4 0.8572142669938515 6 0.13919313068510414
		3 1 0.021398961462840087 4 0.84457161045500129 6 0.13402942808215865
		4 1 0.60371150482195701 2 0.011935050875233277 4 0.32661686118640665 
		6 0.057736583116403159
		4 1 0.73357976940968217 2 0.13986911674673141 4 0.095765823740523781 
		6 0.030785290103062669
		4 1 0.69651270294342316 2 0.17443800198702433 4 0.087432669919879483 
		6 0.041616625149672744
		4 1 0.67836591714689565 2 0.15460861630477024 4 0.12188426084134103 
		6 0.045141205706991872
		4 1 0.62626175303777232 2 0.12022415537980904 4 0.19923692056242653 
		6 0.054277171019988232
		4 1 0.48713235980342362 2 0.054273929162526928 4 0.38543101806337726 
		6 0.073162692970662968
		4 1 0.2466471152177992 2 0.023885669041717031 4 0.63411442736157575 
		6 0.095352788378908024
		4 1 0.11272522300016501 2 0.0094662956949117232 4 0.76127448847303114 
		6 0.11653399283189209
		4 1 0.047285007503759253 2 0.0029187137667927294 4 0.81716058807147673 
		6 0.13263569065730357
		2 4 0.91238954663276672 5 0.087610453367233276
		2 4 0.88334816694259644 5 0.11665183305740356
		1 4 1
		2 1 0.0076303170079899969 4 0.99236968299201
		3 1 0.42142851266395664 2 0.0040366095235203287 4 0.57453487781252299
		4 1 0.71735430230245267 2 0.13549425495961293 4 0.14599043745905552 
		6 0.0011610052788789214
		4 1 0.67796654228238229 2 0.18076937626886913 4 0.1093760078315327 
		6 0.031888073617215906
		4 1 0.69935164443479236 2 0.15953743487682021 4 0.12469558674703034 
		6 0.01641533394135716
		4 1 0.7175015629614101 2 0.13514763176198871 4 0.14622468871499489 
		6 0.0011261165616062204
		3 1 0.39088205447890756 2 0.0034543816317327107 4 0.60566356388935971
		2 1 0.066098070816294902 4 0.93390192918370507
		2 1 0.0062947872943497985 4 0.99370521270565015
		1 4 1
		2 4 0.88923162221908569 5 0.11076837778091431
		2 4 0.84609416127204895 5 0.15390583872795105
		1 4 1
		2 1 0.0052339035151963489 4 0.99476609648480363
		2 1 0.36345983110651853 4 0.63654016889348142
		3 1 0.72465522231373802 2 0.13396418791509376 4 0.14138058977116821
		4 1 0.67810308365698346 2 0.18236462162145375 4 0.10412979410495549 
		6 0.035402500616607366
		4 1 0.69942093621232559 2 0.16454462789501936 4 0.11775749302432953 
		6 0.018276942868325558
		3 1 0.72169115437499665 2 0.14684248865819896 4 0.13146635696680439
		2 1 0.36028575806474161 4 0.6397142419352585
		2 1 0.061702315909922846 4 0.93829768409007719
		2 1 0.0043611584858385261 4 0.99563884151416149
		1 4 1
		4 1 0.053343466626387365 4 0.64436145232364828 5 0.030066704509380204 
		6 0.27222837654058424
		4 1 0.13432376830570211 4 0.5983867120330677 5 0.013159655797349247 
		6 0.25412986386388109;
	setAttr ".wl[340:511].w"
		4 1 0.25405880388435825 2 0.034074792767881924 4 0.49629440562828664 
		6 0.21557199771947325
		4 1 0.40638559479180741 2 0.077575284208203865 4 0.34572467406641916 
		6 0.17031444693356948
		4 1 0.52954831706229621 2 0.13397985260055473 4 0.20317930227035333 
		6 0.13329252806679576
		4 1 0.60137469253844034 2 0.1761695923416052 4 0.11408834052422868 
		6 0.10836737459572586
		4 1 0.6383044292237291 2 0.19869586413071583 4 0.068419758539091546 
		6 0.094579948106463599
		4 1 0.68086480786768477 2 0.17758229582088828 4 0.065017920135667137 
		6 0.076534976175759842
		4 1 0.5056162160737282 2 0.020866766779862961 4 0.33242921886662952 
		6 0.14108779827977957
		4 1 0.020045091588379173 4 0.6798469087168475 5 0.0013660301899648954 
		6 0.29874196950480841
		4 4 0.68735083295436683 5 0.013681312785441877 6 0.29003731975006325 
		7 0.0089305345101281606
		4 4 0.65245039133603522 5 0.048624958963111767 6 0.28021756491627642 
		7 0.018707084784576538
		4 1 0.015129656800312639 4 0.64785608362205005 5 0.049430780584097847 
		6 0.28758347899353953
		2 6 0.90054593831659435 7 0.099454061683405606
		2 6 0.93695789575576782 7 0.063042104244232178
		1 6 1
		2 1 0.0087486424512178331 6 0.99125135754878213
		2 1 0.081989586496729272 6 0.91801041350327073
		3 1 0.45489472207641479 2 0.0035753923464673511 6 0.5415298855771179
		3 1 0.72685462945005552 2 0.14252084949628996 6 0.13062452105365463
		3 1 0.70710611327557915 2 0.16565945271535956 6 0.12723443400906134
		3 1 0.68546723973031765 2 0.18752467991128841 6 0.12700808035839395
		3 1 0.72682551850664689 2 0.14267949329127719 6 0.13049498820207589
		3 1 0.48435258719817464 2 0.004065416438294573 6 0.51158199636353074
		2 1 0.010173147205805757 6 0.98982685279419425
		1 6 1
		3 1 0.7739513975610115 2 0.060080073033091944 4 0.16596852940589657
		3 1 0.76668508878917363 2 0.037201282361935178 4 0.19611362884889122
		2 1 0.75840618916803404 4 0.24159381083196599
		2 1 0.69911456899206748 4 0.30088543100793247
		2 1 0.65510402991643846 4 0.34489597008356154
		3 1 0.64292268772009242 2 0.0028111377559315153 4 0.35426617452397607
		3 1 0.6644821796405177 2 0.0098222884990787282 4 0.32569553186040362
		3 1 0.68619764345288092 2 0.023838902731714056 4 0.28996345381540506
		3 1 0.75276964910568056 2 0.010937763044653822 4 0.23629258784966564
		4 1 0.80372710268688585 2 0.0092595786426703589 4 0.18418944056267902 
		6 0.0028238781077648046
		4 1 0.74430239659825337 2 0.041077912730873446 4 0.17909880297320155 
		6 0.035520887697671658
		4 1 0.72028856491564053 2 0.051481753598440885 4 0.14971994953843537 
		6 0.07850973194748323
		4 1 0.71028478407596507 2 0.053991989973762297 4 0.1078711709088036 
		6 0.12785205504146901
		4 1 0.70977580317990874 2 0.051179945712164249 4 0.06616395345680269 
		6 0.17288029765112439
		4 1 0.72642470652093005 2 0.039698938213306903 4 0.031520995355439826 
		6 0.20235535991032316
		3 1 0.75161433795185262 2 0.011784728985459559 6 0.23660093306268778
		3 1 0.70759375595346596 2 0.024510202391988721 6 0.26789604165454528
		3 1 0.70237023991891856 2 0.01023499024955221 6 0.28739476983152923
		3 1 0.67924454078892449 2 0.002670672871739159 6 0.31808478633933635
		2 1 0.69959195371263927 6 0.30040804628736073
		2 1 0.77799834907649468 6 0.22200165092350529
		3 1 0.78496735817224228 2 0.011645257609281517 6 0.20338738421847624
		3 1 0.7825493489989761 2 0.041037886262525573 6 0.17641276473849832
		3 1 0.7879779076030673 2 0.055698517593560919 6 0.15632357480337175
		4 1 0.71748178854657496 2 0.078582676702010065 4 0.025345665539220432 
		6 0.17858986921219464
		4 1 0.67768558476236107 2 0.088527636823645783 4 0.10914937967615437 
		6 0.1246373987378388
		4 1 0.67589519990730762 2 0.087680919664972448 4 0.15507267853491413 
		6 0.081351201892805855
		4 1 0.69912204577890491 2 0.081190930715931392 4 0.17819077611310263 
		6 0.041496247392061147
		2 1 0.1635901002795099 4 0.83640989972049007
		2 1 0.14810609420624191 4 0.85189390579375812
		2 1 0.13813729812302289 4 0.86186270187697711
		2 1 0.14949588307423789 4 0.85050411692576211
		2 1 0.15534252407759153 4 0.84465747592240847
		2 1 0.1588214468285242 4 0.84117855317147583
		2 1 0.18054446942829361 4 0.81945553057170639
		3 1 0.25096953759561175 2 0.0012366081898859435 4 0.7477938542145024
		3 1 0.32652527741809567 2 0.0021832401092105437 4 0.67129148247269377
		2 1 0.3512508778052903 4 0.6487491221947097
		4 1 0.37458461583729874 2 0.0026740060559087404 4 0.54248081829415828 
		6 0.080260559812634233
		4 1 0.37825037405665851 2 0.0032873837734705776 4 0.42914347760703825 
		6 0.18931876456283267
		4 1 0.37561130043340141 2 0.0033526747204457403 4 0.30167641821176072 
		6 0.31935960663439217
		4 1 0.37187026747054763 2 0.0032174249662619532 4 0.17938235170678479 
		6 0.4455299558564057
		4 1 0.37239023972607915 2 0.0027227524656917861 4 0.080095198437612702 
		6 0.54479180937061644
		3 1 0.3104719626233825 2 0.0013565586591891342 6 0.68817147871742834
		2 1 0.2397232578038255 6 0.76027674219617447
		2 1 0.23505458484004751 6 0.76494541515995251
		2 1 0.20668104813992058 6 0.79331895186007939
		2 1 0.2062760947934382 6 0.79372390520656178
		2 1 0.19980339136833286 6 0.80019660863166708
		2 1 0.19448175737383111 6 0.80551824262616889
		2 1 0.18734862196258695 6 0.81265137803741305
		2 1 0.20475240188154264 6 0.79524759811845736
		4 1 0.25840029477420839 2 0.0016706124038048228 4 0.08377486842634331 
		6 0.65615422439564375
		4 1 0.26849126817533375 2 0.002439126344789995 4 0.36128796414644659 
		6 0.3677816413334305
		4 1 0.25877898987778969 2 0.0024157912927795528 4 0.52314451239389537 
		6 0.21566070643553631
		4 1 0.23225839032012507 2 0.0016720924372463811 4 0.67097278080213574 
		6 0.095096736440493643
		2 1 0.043717636520655447 4 0.95628236347934459
		2 1 0.039205459292903526 4 0.96079454070709647
		2 1 0.036827569334481655 4 0.96317243066551839
		2 1 0.036160917748616246 4 0.96383908225138371
		2 1 0.036444310848095796 4 0.96355568915190426
		2 1 0.039089911114535844 4 0.96091008888546414
		2 1 0.038820395397231804 4 0.96117960460276819
		3 1 0.04378654734067542 4 0.95395047182150949 5 0.0022629808378150885
		3 1 0.046492387052859831 4 0.9507528917333391 5 0.0027547212138010558
		2 1 0.054597226552815424 4 0.9454027734471846
		3 1 0.063430675125516991 4 0.81511977063586483 6 0.12144955423861808
		3 1 0.06842749993728553 4 0.64462176053808751 6 0.28695073952462691
		3 1 0.07014037939996326 4 0.45084095131902241 6 0.47901866928101428
		3 1 0.06943253197432471 4 0.26835716762619816 6 0.66221030039947715
		4 1 0.065065178999901593 4 0.12181782384288457 6 0.81176761761306182 
		7 0.0013493795440906746
		3 1 0.051697948274714092 6 0.94544110392877656 7 0.0028609477965093524
		3 1 0.049207751726499355 6 0.94964234124379876 7 0.0011499070297019361
		2 1 0.048871501065770352 6 0.95112849893422968
		2 1 0.049374813083830418 6 0.9506251869161696
		2 1 0.047351630787610115 6 0.95264836921238993
		2 1 0.047026211495485019 6 0.95297378850451497
		2 1 0.048288365037900925 6 0.9517116349620991
		2 1 0.049140196083345668 6 0.95085980391665437
		2 1 0.052103133193552059 6 0.94789686680644791
		3 1 0.055318560957366966 4 0.11016170721798346 6 0.83451973182464956
		3 1 0.05380647605710065 4 0.46488850591105962 6 0.48130501803183973
		3 1 0.051610523132495971 4 0.66353842599138979 6 0.28485105087611429
		3 1 0.048665198355013158 4 0.82364219165862651 6 0.12769260998636034
		5 1 0.61070861628900253 2 0.24411342527408841 3 0.016163315341610446 
		4 0.030663762614344819 6 0.098350880480953903
		5 1 0.6189645387264151 2 0.23483838864169759 3 0.010096105417768994 
		4 0.041891074256092634 6 0.094209892958025801
		5 1 0.63139475609725859 2 0.22588211596193145 3 0.0026346534527406048 
		4 0.054928598028968816 6 0.085159876459100614
		4 1 0.64568223695046933 2 0.21165562505282093 4 0.074847044735644602 
		6 0.067815093261065121
		4 1 0.65656401715533974 2 0.19996644609570452 4 0.091034105668600623 
		6 0.052435431080355158
		4 1 0.65961722573207049 2 0.19642542102416327 4 0.098487919216908651 
		6 0.045469434026857589
		4 1 0.65296557063420124 2 0.2009165539267519 4 0.097600708498652017 
		6 0.048517166940394901
		4 1 0.64865573544617505 2 0.20770122552737988 4 0.092057020586504404 
		6 0.051586018439940623
		4 1 0.65908565085971005 2 0.21230055718081753 4 0.080577684860841853 
		6 0.048036107098630605
		4 1 0.67614134576411777 2 0.21990482195024635 4 0.064497966429931872 
		6 0.039455865855704049
		4 1 0.70421802656966093 2 0.17502592027404315 4 0.079292268716561101 
		6 0.041463784439734641
		4 1 0.70846262735027588 2 0.15859486296551048 4 0.073985191399477901 
		6 0.058957318284735445
		4 1 0.70903878563861722 2 0.15419400812361855 4 0.056534957236066621 
		6 0.08023224900169755
		4 1 0.70632563066426968 2 0.15515858868243904 4 0.038244175412576603 
		6 0.10027160524071448
		4 1 0.70036197641313735 2 0.17056482137117157 4 0.019692557237003132 
		6 0.10938064497868787
		3 1 0.66575133133805453 2 0.21760084024192197 6 0.11664782842002347
		3 1 0.65658857460021702 2 0.21463204975854533 6 0.12877937564123773
		3 1 0.66135813772049912 2 0.20869751014753454 6 0.12994435213196642
		3 1 0.67380578042631145 2 0.19916902177725895 6 0.12702519779642973
		3 1 0.66909058473231298 2 0.20270092415210175 6 0.12820849111558535
		3 1 0.64994583204827361 2 0.21703514425913359 6 0.13301902369259283
		4 1 0.63207843233512928 2 0.2279360015639951 3 0.0052887672892121488 
		6 0.13469679881166358
		4 1 0.61829899959439627 2 0.23653553361319346 3 0.012196995944765745 
		6 0.13296847084764452
		4 1 0.6119974860272005 2 0.24371037688967853 3 0.016297853782214655 
		6 0.12799428330090651
		4 1 0.65703253079597279 2 0.21274139947922405 4 0.010292283972469582 
		6 0.11993378575233361
		4 1 0.66434770573423974 2 0.19736075560286259 4 0.040309987466266115 
		6 0.097981551196631586
		4 1 0.65927392819867747 2 0.19740971704078983 4 0.056070433835804318 
		6 0.08724592092472834
		4 1 0.6516665412169812 2 0.21128757807312518 4 0.055029065736337819 
		6 0.082016814973555785
		2 1 0.13192832339258442 6 0.86807167660741558
		2 1 0.13406607919867256 6 0.86593392080132747
		2 1 0.1370102933608256 6 0.86298970663917451
		2 1 0.14239577142590551 6 0.85760422857409446
		2 1 0.14497266199338579 6 0.85502733800661423
		2 1 0.15989346354600728 6 0.84010653645399269
		4 1 0.23766860544156457 2 0.0011470486614845008 4 0.1005246262882416 
		6 0.66065971960870928
		4 1 0.26000261764930677 2 0.0015746903511113645 4 0.22815285055913404 
		6 0.51026984144044785
		4 1 0.26917899107958626 2 0.0017432594861155723 4 0.37102809261776071 
		6 0.35804965681653744
		4 1 0.27050595945999767 2 0.0016968806938482209 4 0.51013510774076387 
		6 0.21766205210539014
		4 1 0.26086390940877752 2 0.0012850209658251607 4 0.63668624772768756 
		6 0.10116482189770976
		2 1 0.23517800314955858 4 0.76482199685044139
		2 1 0.14123568484729707 4 0.85876431515270291
		2 1 0.13072320575812085 4 0.8692767942418792
		2 1 0.11245188656911338 4 0.88754811343088658
		2 1 0.10671484090755388 4 0.8932851590924461
		2 1 0.10246420489085263 4 0.89753579510914738
		2 1 0.099005670223529338 4 0.90099432977647076
		2 1 0.098539656832719522 4 0.90146034316728052
		2 1 0.10262620282837362 4 0.89737379717162635
		2 1 0.11181239466411655 4 0.88818760533588348
		3 1 0.15135218853887428 4 0.73389701150167175 6 0.11475079995945402
		3 1 0.1741166883986365 4 0.56390669886395461 6 0.26197661273740885
		4 1 0.18579585172821317 2 0.0010588207440183929 4 0.38755678349872891 
		6 0.42558854402904051
		3 1 0.17272320247247125 4 0.097281322086953156 6 0.72999547544057564
		2 1 0.13790626291490701 6 0.86209373708509296
		2 1 0.13284078121130011 6 0.86715921878869995
		2 1 0.13228983244399328 6 0.86771016755600672
		1 4 1
		1 4 1
		1 4 1
		1 4 1
		1 4 1
		1 4 1
		1 4 1
		3 1 0.0013160953976776612 4 0.98697031491808485 5 0.01171358968423747;
	setAttr ".wl[512:693].w"
		3 1 0.0010768371930833843 4 0.99122827532895585 5 0.0076948874779607448
		1 4 1
		3 1 0.0088398385141296547 4 0.84786361303428825 6 0.14329654845158216
		4 1 0.012152812004180009 4 0.67188673008277944 6 0.31491098823796604 
		7 0.0010494696550160446
		4 1 0.013037496299587848 4 0.47685367618463015 6 0.50832318548222255 
		7 0.0017856420257200216
		4 1 0.01279980783708478 4 0.29362470239236482 6 0.6910881651307681 
		7 0.002487324636159579
		4 1 0.0096850909192954023 4 0.14008503435582209 6 0.84773083210495304 
		7 0.0024990426184114691
		3 1 0.0016771989306705699 6 0.98607595737659925 7 0.012246843692730202
		2 6 0.99315664250757629 7 0.0068433574924237055
		1 6 1
		1 6 1
		1 6 1
		1 6 1
		1 6 1
		1 6 1
		1 6 1
		4 1 0.0071967352237608468 4 0.12960932524999949 6 0.85569963314556496 
		7 0.0074943063806748684
		4 1 0.0096501250399353717 4 0.49101933296632461 6 0.49281820459262482 
		7 0.0065123374011152356
		4 1 0.0090520440226069879 4 0.68475948798209751 5 0.0047683003865443187 
		6 0.30142016760875129
		4 1 0.0066561204100269991 4 0.8501511971101734 5 0.0045008214105575449 
		6 0.13869186106924214
		2 1 0.030621396795124246 6 0.96937860320487579
		2 1 0.030406489427473121 6 0.96959351057252685
		2 1 0.032788082742960446 6 0.96721191725703959
		2 1 0.032391635034840965 6 0.96760836496515901
		3 1 0.033750300968407233 6 0.96457585478846031 7 0.0016738442431324461
		3 1 0.036589253258860019 6 0.95875350198780207 7 0.0046572447533379507
		4 1 0.04143040690762663 4 0.13307529468573009 6 0.82374216111022802 
		7 0.0017521372961354993
		4 1 0.044006865460626071 4 0.29267314513216014 6 0.66202780799904859 
		7 0.0012921814075853122
		3 1 0.04475979429158667 4 0.477841786015609 6 0.47739841969280428
		3 1 0.044142827539940539 4 0.66154999080407395 6 0.29430718165598552
		3 1 0.041565819881599089 4 0.82097718637007799 6 0.1374569937483229
		2 1 0.037291275904856931 4 0.96270872409514308
		3 1 0.033410192077964994 4 0.96251365374634756 5 0.0040761541756874319
		3 1 0.030295600524782848 4 0.96577901339554473 5 0.0039253860796724053
		2 1 0.025689595945352056 4 0.97431040405464797
		2 1 0.025989365137445521 4 0.97401063486255446
		2 1 0.02310055274926439 4 0.97689944725073563
		2 1 0.021964954213609868 4 0.97803504578639011
		2 1 0.024840182673889377 4 0.97515981732611068
		2 1 0.027534260724123419 4 0.97246573927587654
		2 1 0.032514737110931974 4 0.967485262889068
		3 1 0.033021994312899441 4 0.83079160738115987 6 0.13618639830594065
		3 1 0.034827228297025711 4 0.65957381562033013 6 0.3055989560826442
		3 1 0.036457724912127801 4 0.46710401218165387 6 0.49643826290621834
		3 1 0.037265121244030565 4 0.122316403051836 6 0.84041847570413342
		2 1 0.037719215659276897 6 0.96228078434072306
		2 1 0.034444529140085618 6 0.96555547085991444
		2 1 0.033083796572972696 6 0.96691620342702733
		1 4 1
		2 4 0.94865375789488771 5 0.051346242105112246
		2 4 0.9177409564382204 5 0.082259043561779682
		2 4 0.94831600124602278 5 0.051683998753977292
		1 4 1
		1 4 1
		1 4 1
		2 4 0.9515565056166746 5 0.048443494383325479
		2 4 0.97223116963855694 5 0.027768830361443106
		1 4 1
		4 1 0.0028084869072089189 4 0.85014518069047629 6 0.14580921089257004 
		7 0.001237121506632089
		4 1 0.0036416228862864871 4 0.67518706904714365 6 0.31831816595653356 
		7 0.0028531421051481939
		4 1 0.0032918414842208936 4 0.48002347388316713 6 0.51155180062545769 
		7 0.0051328840023404472
		4 1 0.0039693128918116263 4 0.29660270829583329 6 0.69144869533430531 
		7 0.0079792834748667971
		4 1 0.0034582774637795435 4 0.14254731092973635 6 0.84417001959311799 
		7 0.0098243920118494237
		2 6 0.95430979360177126 7 0.04569020639822876
		2 6 0.98011218670357492 7 0.019887813296425087
		1 6 1
		2 6 0.97808928001086093 7 0.021910719989139179
		2 6 0.92195208118300209 7 0.078047918816997935
		2 6 0.94922315396126367 7 0.050776846038736327
		2 6 0.91486115378727195 7 0.085138846212728173
		2 6 0.92774391652682908 7 0.072256083473170904
		2 6 0.97028424170090233 7 0.029715758299097679
		4 4 0.13100073251350683 5 0.0046808039682769429 6 0.8158190983477055 
		7 0.048499365170510754
		4 4 0.48271726519512176 5 0.019957383286767119 6 0.46990588490567736 
		7 0.027419466612433597
		4 4 0.66721813194144619 5 0.028397584084956042 6 0.2889136851121325 
		7 0.0154705988614652
		4 4 0.82885915005359978 5 0.030563147825637869 6 0.13402505865110315 
		7 0.0065526434696593153
		2 1 0.32503722869767926 4 0.67496277130232074
		2 1 0.23981107976660213 4 0.7601889202333979
		2 1 0.23425412569601126 4 0.76574587430398877
		2 1 0.2293840697491514 4 0.77061593025084862
		2 1 0.23553237108984429 4 0.76446762891015574
		2 1 0.2384636501265282 4 0.76153634987347174
		2 1 0.2847973426448081 4 0.71520265735519184
		3 1 0.39091397556753693 2 0.0052379475875259044 4 0.60384807684493713
		3 1 0.46341426881581449 2 0.0059868788541332721 4 0.53059885233005222
		4 1 0.55165572395384133 2 0.0055469604877627409 4 0.44023782940051648 
		6 0.0025594861578795793
		4 1 0.50700983836748481 2 0.0065990506206837461 4 0.41287268867119775 
		6 0.073518422340633702
		4 1 0.49249246215187104 2 0.007483102497798111 4 0.33640333416309981 
		6 0.16362110118723103
		4 1 0.48624981577094506 2 0.0075673363372187304 4 0.24088221607101418 
		6 0.26530063182082203
		4 1 0.48441775255781594 2 0.0073355518151519729 4 0.14865154139210507 
		6 0.35959515423492699
		4 1 0.49506266742774013 2 0.0062612604884988866 4 0.070670548983564188 
		6 0.42800552310019685
		3 1 0.46417624545778002 2 0.0047387562708488592 6 0.53108499827137112
		3 1 0.43038487407843484 2 0.0040583360031929781 6 0.5655567899183721
		2 1 0.35689269289681347 6 0.64310730710318653
		2 1 0.30977987648903882 6 0.69022012351096118
		2 1 0.3101569873841804 6 0.6898430126158196
		2 1 0.31199439509141719 6 0.68800560490858276
		2 1 0.31792155003306444 6 0.68207844996693556
		2 1 0.31641801767296646 6 0.6835819823270336
		2 1 0.38628656318283616 6 0.61371343681716384
		4 1 0.39407026155889258 2 0.0056650878725980893 4 0.077004582435153568 
		6 0.5232600681333559
		4 1 0.38545066503107978 2 0.009423688467297681 4 0.3030828530761378 
		6 0.30204279342548523
		4 1 0.37786503487563178 2 0.0091991179349719347 4 0.42999988555475332 
		6 0.18293596163464351
		4 1 0.36245265260516341 2 0.0059291445887282909 4 0.5470405700800216 
		6 0.084577632726087065
		4 1 0.728510904368456 2 0.17072667741703976 4 0.086437838227845967 
		6 0.014324579986658311
		3 1 0.74293526974267154 2 0.12735233230687207 4 0.12971239795045642
		3 1 0.74170422367181066 2 0.095303364219466558 4 0.16299241210872287
		3 1 0.74422891962500282 2 0.065952936642184531 4 0.18981814373281264
		3 1 0.74942018373194041 2 0.03274360477312413 4 0.21783621149493543
		3 1 0.74722461222170145 2 0.023574222475988234 4 0.22920116530231036
		3 1 0.73874281465444425 2 0.038335816986001664 4 0.22292136835955415
		4 1 0.72474844005811501 2 0.065637077331245519 4 0.20789059198043242 
		6 0.0017238906302069995
		3 1 0.75747746662153026 2 0.064011400072903332 4 0.17851113330556639
		4 1 0.77831706329446348 2 0.07856400407984962 4 0.14061680185024972 
		6 0.0025021307754372318
		4 1 0.74898763999424744 2 0.087340615887670336 4 0.13123575487468744 
		6 0.032435989243394879
		4 1 0.73249601413994214 2 0.09043324834110214 4 0.11035694180976639 
		6 0.066713795709189311
		4 1 0.72508494636695331 2 0.090952542285006127 4 0.081109708067517272 
		6 0.10285280328052329
		4 1 0.72565433408905267 2 0.088531003230623684 4 0.051884628016627674 
		6 0.13393003466369602
		4 1 0.73989819510790622 2 0.082251250432121462 4 0.02596167025311992 
		6 0.15188888420685237
		3 1 0.76846198531602583 2 0.058545445128137537 6 0.17299256955583675
		3 1 0.73842904494861306 2 0.066480501452422486 6 0.19509045359896446
		3 1 0.75436192607066754 2 0.046247790247256809 6 0.19939028368207562
		3 1 0.76757738301203049 2 0.026184112351385666 6 0.2062385046365838
		3 1 0.76799396531875463 2 0.039608880736480702 6 0.19239715394476456
		3 1 0.75428321890869465 2 0.095234176547489932 6 0.15048260454381546
		3 1 0.75310485417009054 2 0.10936100690198368 6 0.13753413892792579
		3 1 0.75341533613566891 2 0.12985123065521534 6 0.11673343320911575
		3 1 0.73784591599619054 2 0.16851446920418572 6 0.093639614799623641
		4 1 0.71313924061011369 2 0.14200986559674231 4 0.017966968307438672 
		6 0.12688392548570537
		4 1 0.69187885924168646 2 0.13515848695848781 4 0.071481713314562684 
		6 0.10148094048526309
		4 1 0.68795225997855958 2 0.13653195087093892 4 0.099749777851401544 
		6 0.07576601129909992
		4 1 0.69895605403404337 2 0.14412587991869355 4 0.10848205919898596 
		6 0.048436006848277161
		2 1 0.057983843161746193 4 0.94201615683825379
		2 1 0.052667516506745136 4 0.94733248349325494
		2 1 0.049343206494029498 4 0.95065679350597054
		2 1 0.047887908218908072 4 0.95211209178109191
		2 1 0.049570429993623336 4 0.95042957000637673
		2 1 0.052325833202397982 4 0.94767416679760197
		2 1 0.052721713841936406 4 0.94727828615806364
		3 1 0.057269503920699398 4 0.94148837066018543 5 0.0012421254191152132
		3 1 0.062776328617355756 4 0.93540404255976228 5 0.0018196288228819477
		2 1 0.072699233036900304 4 0.92730076696309971
		3 1 0.10124812229466207 4 0.77581964791353974 6 0.12293222979179816
		3 1 0.1132413992103385 4 0.60951030808076578 6 0.27724829270889567
		3 1 0.11601685625607742 4 0.43169432389115164 6 0.45228881985277092
		3 1 0.11257925203794754 4 0.26374041253881642 6 0.62368033542323609
		3 1 0.1011656896352385 4 0.12252416919824405 6 0.77631014116651753
		3 1 0.070651915934316883 6 0.92741568406153196 7 0.0019324000041511789
		2 1 0.067079084799645639 6 0.93292091520035436
		2 1 0.065927885988523838 6 0.93407211401147616
		2 1 0.066186678323537362 6 0.93381332167646269
		2 1 0.064175376135498396 6 0.9358246238645016
		2 1 0.063306216422007136 6 0.93669378357799282
		2 1 0.064676481935567756 6 0.93532351806443226
		2 1 0.06616144528510283 6 0.93383855471489718
		2 1 0.069455669777219856 6 0.93054433022278016
		3 1 0.080025272376719192 4 0.11194510237648102 6 0.80802962524679978
		3 1 0.08203872124484933 4 0.44600123408849374 6 0.47196004466665697
		3 1 0.077878160914260169 4 0.63524746527516196 6 0.28687437381057784
		3 1 0.070432120895566122 4 0.79720009420212323 6 0.13236778490231055
		2 1 0.62942827737732554 6 0.37057172262267446
		2 1 0.56950340894086204 6 0.43049659105913801
		3 1 0.55095433887616962 2 0.0022610168365995724 6 0.44678464428709475
		3 1 0.59305584423249891 2 0.0073146583018068919 6 0.39962949746569415
		3 1 0.61698598451837694 2 0.015699354605879762 6 0.36731466087574338
		3 1 0.65873595913413119 2 0.011300269554560458 6 0.32996377131130844
		4 1 0.66640136016668128 2 0.020221449418358621 4 0.04287895668377837 
		6 0.2704982337311817
		4 1 0.65703020828656866 2 0.027702538700090151 4 0.092343647640506024 
		6 0.22292360537283523
		4 1 0.65775735353148024 2 0.030243704583025353 4 0.14902114348076101 
		6 0.16297779840473336
		4 1 0.6649120453489139 2 0.02912712593859277 4 0.20375313684493684 
		6 0.10220769186755649
		4 1 0.68307054012666946 2 0.022619168984533478 4 0.2447367730099278 
		6 0.0495735178788691
		4 1 0.71935621373755387 2 0.0083365863934344499 4 0.26947829103516646 
		6 0.0028289088338452196
		3 1 0.65486746975598586 2 0.010415000279144481 4 0.33471752996486964
		3 1 0.58239978653162483 2 0.015955738461708144 4 0.40164447500666695
		3 1 0.54657563471659099 2 0.0071593123343469166 4 0.44626505294906205
		3 1 0.50814300501715681 2 0.0024058841130197438 4 0.48945111086982351
		2 1 0.51045389824327214 4 0.48954610175672791
		2 1 0.54131508055256417 4 0.45868491944743578
		2 1 0.59935083104650888 4 0.40064916895349106
		2 1 0.66505892869583205 4 0.33494107130416795
		2 1 0.7094750674284187 4 0.2905249325715813
		4 1 0.63647589844756025 2 0.034223503939604841 4 0.27888529519001209 
		6 0.050415302422822862;
	setAttr ".wl[694:893].w"
		4 1 0.6099100238476125 2 0.047118934882229527 4 0.23188646860588197 
		6 0.1110845726642761
		4 1 0.60637114546594018 2 0.050222392398612342 4 0.166437400871082 
		6 0.17696906126436557
		4 1 0.65804098060623117 2 0.033946629356992011 4 0.042704012015847247 
		6 0.26530837802092966
		2 1 0.74304978685692746 6 0.25695021314307254
		2 1 0.70085976154952434 6 0.2991402384504756
		2 1 0.66338959966893851 6 0.33661040033106149
		2 1 0.086190154439680325 6 0.91380984556031974
		2 1 0.087488806774039377 6 0.91251119322596064
		2 1 0.090542078982995683 6 0.90945792101700429
		2 1 0.087470417484967145 6 0.91252958251503291
		2 1 0.097306283486925993 6 0.90269371651307395
		2 1 0.11188361190463549 6 0.88811638809536453
		3 1 0.15663448877580524 4 0.11857503915874436 6 0.72479047206545033
		3 1 0.17638830978800316 4 0.25810054222374856 6 0.56551114798824831
		3 1 0.1845574359913752 4 0.41193492608646093 6 0.40350763792216388
		3 1 0.18301714378299666 4 0.56569165117317066 6 0.25129120504383273
		3 1 0.16690042931045276 4 0.71420368755904196 6 0.11889588313050529
		2 1 0.12225666981387076 4 0.87774333018612927
		2 1 0.1000804661904668 4 0.89991953380953327
		2 1 0.083002827264073473 4 0.91699717273592651
		2 1 0.070197052323612355 4 0.9298029476763876
		2 1 0.070471481835770067 4 0.92952851816422988
		2 1 0.066433709493509518 4 0.93356629050649054
		2 1 0.065046746860703372 4 0.93495325313929667
		2 1 0.066668854825357116 4 0.93333114517464288
		2 1 0.069868653546943313 4 0.93013134645305673
		2 1 0.075384267093675975 4 0.92461573290632404
		3 1 0.10196131617622022 4 0.76648476786844932 6 0.1315539159553305
		3 1 0.11831948459276517 4 0.59417887681197146 6 0.2875016385952634
		3 1 0.12730984847433727 4 0.41521731690521985 6 0.4574728346204428
		3 1 0.11662406295957049 4 0.11048200602250245 6 0.77289393101792703
		2 1 0.090842133153609894 6 0.90915786684639011
		2 1 0.08679929418878661 6 0.91320070581121338
		2 1 0.087142107599796861 6 0.91285789240020321
		4 4 0.28207996644031985 5 0.015322966270157298 6 0.64250927633052146 
		7 0.060087790959001484
		4 1 0.012534164843786156 4 0.28583233892821963 6 0.64655673636578126 
		7 0.055076759862212978
		4 1 0.058062259075035684 4 0.28179460789914867 6 0.63497356311269126 
		7 0.02516956991312452
		4 1 0.13865972181102945 4 0.25871327678703759 6 0.59325229847381822 
		7 0.0093747029281147365
		4 1 0.2599961423546947 2 0.034007859920278632 4 0.21207043700526781 
		6 0.49392556071975885
		4 1 0.41435486094500845 2 0.077506488738180709 4 0.15469922719105703 
		6 0.35343942312575388
		4 1 0.53485512887585196 2 0.1338226256649529 4 0.099924536801568403 
		6 0.23139770865762677
		4 1 0.604839896156114 2 0.17612157463683414 4 0.058476731043715646 
		6 0.16056179816333632
		4 1 0.64126605137518466 2 0.19878429318822163 4 0.034138340269623216 
		6 0.1258113151669705
		4 1 0.6635204775084067 2 0.19716520600211715 4 0.026798387980197062 
		6 0.11251592850927916
		4 1 0.68674001895344783 2 0.1739603759975614 4 0.02937799423280503 
		6 0.10992161081618579
		4 1 0.696818510263298 2 0.13381629321557112 4 0.043805170877661281 
		6 0.12556002564346952
		4 1 0.6801739736904493 2 0.086148099694702107 4 0.066884909422520261 
		6 0.16679301719232847
		4 1 0.61624336438552929 2 0.047240050040847095 4 0.10105173226590149 
		6 0.23546485330772218
		4 1 0.51426828023566096 2 0.022451306649426302 4 0.14015618903301333 
		6 0.32312422408189956
		4 1 0.39030880488805608 2 0.0099821586203461647 4 0.17926043735021005 
		6 0.42044859914138799
		4 1 0.27464414570416718 2 0.0037216000619502338 4 0.20971154633718694 
		6 0.51192270789669614
		4 1 0.18899089475979289 2 0.0014224964642725684 4 0.23178096339782811 
		6 0.57780564537810697
		3 1 0.12891532622658855 4 0.25121516590175968 6 0.61986950787165185
		3 1 0.086625549599160884 4 0.26605248198364567 6 0.64732196841719347
		3 1 0.058028870287494518 4 0.27563451944151046 6 0.666336610270995
		3 1 0.03813271513026862 4 0.28322786872621786 6 0.67863941614351353
		4 1 0.021911905682016924 4 0.28984655811843407 6 0.68505293564941727 
		7 0.0031886005501317967
		4 1 0.0097003772467866012 4 0.29809625532408263 6 0.68243862266244093 
		7 0.0097647447666898649
		4 4 0.29980502272192583 5 0.005703892623692604 6 0.67268115123022731 
		7 0.021809933424154319
		4 4 0.2989007467177186 5 0.011416261537223492 6 0.65022885270353292 
		7 0.03945413904152504
		1 4 1
		2 1 0.005472280626774643 4 0.99452771937322537
		2 1 0.062802038566114368 4 0.93719796143388567
		2 1 0.35803806848865383 4 0.64196193151134617
		3 1 0.72330376043090727 2 0.13239134670931649 4 0.14430489285977613
		4 1 0.70091740309271178 2 0.15713258404020616 4 0.1252991983311251 
		6 0.016650814535957098
		4 1 0.67994489477436848 2 0.17805393676821293 4 0.10955221022321618 
		6 0.032448958234202463
		4 1 0.66071502737056065 2 0.19653267572155458 4 0.096059282308270835 
		6 0.046693014599613926
		3 1 0.72454955294359547 2 0.12743975133629454 4 0.14801069572011005
		3 1 0.75012233294046049 2 0.021323649093045051 4 0.22855401796649452
		3 1 0.64972372266379341 2 0.0018552022017109626 4 0.34842107513449566
		3 1 0.50669442928818675 2 0.0015786045801665731 4 0.49172696613164663
		2 1 0.36325664693576232 4 0.63674335306423768
		2 1 0.23797994239165432 4 0.76202005760834568
		2 1 0.15662746266533342 4 0.84337253733466655
		2 1 0.10390730069368023 4 0.89609269930631985
		2 1 0.069127225361541964 4 0.93087277463845808
		2 1 0.050565403921738084 4 0.94943459607826186
		2 1 0.038175098111843185 4 0.96182490188815684
		2 1 0.023570636856582859 4 0.97642936314341711
		2 1 0.0071614118398014362 4 0.99283858816019854
		1 4 1
		1 4 1
		1 4 1
		2 4 0.79728484153747559 5 0.20271515846252441
		2 4 0.8486473250369051 5 0.1513526749630949
		2 4 0.80800021149356527 5 0.19199978850643462
		2 4 0.79573103912185028 5 0.20426896087814977
		2 4 0.98451550262780607 5 0.015484497372193921
		1 4 1
		1 4 1
		2 1 0.0052089437092331667 4 0.99479105629076681
		2 1 0.023117880672771443 4 0.97688211932722857
		2 1 0.036042957636366571 4 0.96395704236363344
		2 1 0.049162997285533798 4 0.95083700271446625
		2 1 0.065789939436897357 4 0.93421006056310263
		2 1 0.10167691277159159 4 0.89832308722840848
		2 1 0.15299848299664134 4 0.84700151700335868
		2 1 0.23359080683358033 4 0.76640919316641964
		2 1 0.35962625248032837 4 0.64037374751967158
		2 1 0.51821847854430259 4 0.48178152145569741
		2 1 0.6658561515897069 4 0.33414384841029315
		3 1 0.74748238891908181 2 0.044846890612759253 4 0.20767072046815904
		3 1 0.72387675783681305 2 0.14126271407558891 4 0.13486052808759807
		4 1 0.65614509178925018 2 0.20216171539361516 4 0.086333329931878894 
		6 0.055359862885255726
		4 1 0.67524590616564351 2 0.18781487788762324 4 0.097276598152828353 
		6 0.039662617793905001
		4 1 0.69672401282933116 2 0.17209717392816773 4 0.1098448427040596 
		6 0.021333970538441448
		3 1 0.72062261657830307 2 0.15641730083481711 4 0.12296008258687982
		2 1 0.36170030668839359 4 0.63829969331160641
		2 1 0.060849940413878555 4 0.93915005958612152
		2 1 0.0041837138293078103 4 0.99581628617069218
		1 4 1
		2 4 0.74986057510735948 5 0.25013942489264052
		2 4 0.7536048314242989 5 0.24639516857570104
		1 4 1
		2 1 0.0039482814707927829 4 0.99605171852920726
		2 1 0.060863577910933005 4 0.939136422089067
		2 1 0.38753360143330695 4 0.61246639856669305
		4 1 0.70792358701410463 2 0.17108532402809681 4 0.10627293565745252 
		6 0.01471815330034601
		4 1 0.68670335949087324 2 0.18595733604220485 4 0.093196585091231993 
		6 0.034142719375689898
		4 1 0.66466446772431964 2 0.20143447994822616 4 0.079865252279253535 
		6 0.054035800048200661
		4 1 0.64374255771260247 2 0.21613324179095883 4 0.067152996769343803 
		6 0.072971203727094938
		4 1 0.7040398695352782 2 0.17311520662816082 4 0.10561879168384261 
		6 0.017226132152718454
		3 1 0.74271275529296865 2 0.077390178013300115 4 0.17989706669373123
		2 1 0.73041590997234096 4 0.26958409002765904
		2 1 0.56411429120099987 4 0.43588570879900018
		2 1 0.38990373922957849 4 0.61009626077042145
		2 1 0.23032817490315527 4 0.76967182509684473
		2 1 0.1434583228770667 4 0.85654167712293328
		2 1 0.098819748724374004 4 0.90118025127562595
		2 1 0.065129758653580699 4 0.93487024134641927
		2 1 0.048296148040144024 4 0.95170385195985596
		2 1 0.035638306048588024 4 0.96436169395141202
		2 1 0.022834023464095275 4 0.97716597653590476
		2 1 0.0045867200997389375 4 0.99541327990026107
		1 4 1
		1 4 1
		2 4 0.94023233002158146 5 0.059767669978418619
		2 4 0.78363126308967601 5 0.2163687369103241
		1 4 1
		2 1 0.0060362076402977645 4 0.99396379235970223
		2 1 0.064216707317929889 4 0.93578329268207006
		2 1 0.43545007667326024 4 0.56454992332673981
		4 1 0.7024009192864773 2 0.17971200365363849 4 0.092250531694725843 
		6 0.0256365453651584
		4 1 0.67864847255296101 2 0.19813073925980731 4 0.076288302351120663 
		6 0.046932485836111072
		4 1 0.65392103798002799 2 0.21558885783528989 4 0.061896882595324734 
		6 0.068593221589357323
		5 1 0.62291514680120308 2 0.23130751765863525 3 0.0068966881809963982 
		4 0.047523972126783623 6 0.091356675232381751
		4 1 0.69691687116903411 2 0.18292745994180781 4 0.090432770192850176 
		6 0.029722898696307967
		3 1 0.74212629887933845 2 0.10673019285429304 4 0.15114350826636852
		3 1 0.76616976822690908 2 0.01208279210308319 4 0.22174743967000771
		2 1 0.62351776002122361 4 0.37648223997877639
		2 1 0.42606739493866536 4 0.5739326050613347
		2 1 0.23447164278567911 4 0.76552835721432089
		2 1 0.13886532763703646 4 0.86113467236296348
		2 1 0.10004295939030501 4 0.89995704060969495
		2 1 0.068610747183579165 4 0.93138925281642082
		2 1 0.050847444149208894 4 0.94915255585079106
		2 1 0.037488241532660303 4 0.96251175846733972
		2 1 0.025894265130802317 4 0.97410573486919771
		2 1 0.0074566341827135597 4 0.99254336581728653
		1 4 1
		1 4 1
		2 4 0.928501435102703 5 0.071498564897296987
		2 4 0.7729352695324111 5 0.22706473046758899
		1 6 1
		2 1 0.0070043083673646889 6 0.99299569163263535
		2 1 0.078992290550332689 6 0.92100770944966737
		2 1 0.44819091374313619 6 0.55180908625686387
		3 1 0.72250058598357536 2 0.16697882632308406 6 0.11052058769334062
		3 1 0.7007237151893958 2 0.1803497405105117 6 0.11892654430009256
		3 1 0.68048089424494684 2 0.19472622520658747 6 0.12479288054846571
		3 1 0.66304755967040341 2 0.20751654520619561 6 0.12943589512340084
		3 1 0.72354271178096108 2 0.16614783443692863 6 0.11030945378211035
		3 1 0.76121508475452915 2 0.06600539323769887 6 0.172779522007772
		2 1 0.72958073270803037 6 0.27041926729196969
		2 1 0.59353162050035213 6 0.40646837949964787
		2 1 0.44611016128274272 6 0.55388983871725728
		2 1 0.30771567683754647 6 0.69228432316245347
		2 1 0.20568496411468101 6 0.79431503588531893
		2 1 0.13390864852351225 6 0.86609135147648775
		2 1 0.087320523980584167 6 0.91267947601941579
		2 1 0.064221260210953993 6 0.93577873978904602
		2 1 0.0476178900838823 6 0.95238210991611771
		2 1 0.029643316922527474 6 0.97035668307747258
		2 1 0.008389254188161839 6 0.99161074581183817
		1 6 1
		1 6 1
		2 6 0.93967983310104131 7 0.060320166898958638
		2 6 0.7071581089141824 7 0.2928418910858176
		2 6 0.72263311677662934 7 0.27736688322337077
		1 6 1
		2 1 0.0076536669722825764 6 0.99234633302771746
		2 1 0.080052583015664897 6 0.91994741698433513
		2 1 0.4278404335807941 6 0.57215956641920585
		3 1 0.73435993992313531 2 0.139573278504044 6 0.1260667815728207
		3 1 0.71124606624435516 2 0.16314482893164958 6 0.12560910482399532
		3 1 0.69097827785011434 2 0.18275154849668954 6 0.12627017365319615
		3 1 0.67421070657057169 2 0.19906514189497745 6 0.12672415153445082
		3 1 0.7369339432541161 2 0.13140192756700886 6 0.13166412917887507
		1 1 0.77026021569854053;
	setAttr ".wl[893:987].w"
		2 2 0.025948132922507708 6 0.20379165137895169
		3 1 0.69053123906498715 2 0.0017082846579200492 6 0.3077604762770928
		3 1 0.55543271912550818 2 0.0014204244789035778 6 0.44314685639558832
		2 1 0.43208226216106427 6 0.56791773783893573
		2 1 0.31012854463304884 6 0.68987145536695116
		2 1 0.20477747079655162 6 0.79522252920344838
		2 1 0.13409595901454155 6 0.86590404098545848
		2 1 0.089371773086927925 6 0.9106282269130721
		2 1 0.064558154622093314 6 0.93544184537790664
		2 1 0.04877047926339844 6 0.95122952073660161
		2 1 0.030322835696695211 6 0.96967716430330475
		2 1 0.0095271771954813546 6 0.99047282280451865
		1 6 1
		1 6 1
		2 6 0.90958152265263226 7 0.090418477347367812
		2 6 0.70161472690090498 7 0.29838527309909502
		2 6 0.7293473766864309 7 0.27065262331356915
		2 6 0.86994069814682007 7 0.13005930185317993
		2 6 0.89976654946804047 7 0.10023345053195953
		1 6 1
		2 1 0.0086270977560608947 6 0.99137290224393915
		2 1 0.08165662580434524 6 0.9183433741956547
		3 1 0.44080433037056727 2 0.0021542642275704186 6 0.55704140540186231
		3 1 0.73213405868257153 2 0.13395364459948389 6 0.13391229671794452
		3 1 0.70992965272604425 2 0.16058989926323267 6 0.12948044801072309
		3 1 0.68880432695070004 2 0.1831284228779243 6 0.12806725017137566
		3 1 0.66851334838408383 2 0.20325454084385755 6 0.12823211077205854
		3 1 0.73148862356995759 2 0.13513043860138635 6 0.13338093782865618
		3 1 0.76310862270823721 2 0.030015816141937282 6 0.20687556114982553
		3 1 0.69685801392335445 2 0.0056922185709357524 6 0.29744976750570984
		3 1 0.56325258389058985 2 0.0040544851626704796 6 0.43269293094673977
		3 1 0.47227629988279013 2 0.0026121616881146039 6 0.52511153842909519
		2 1 0.32324937501311907 6 0.67675062498688088
		2 1 0.20565793557251283 6 0.79434206442748723
		2 1 0.13742221114502776 6 0.86257778885497227
		2 1 0.091107873727365438 6 0.9088921262726346
		2 1 0.067066999026750729 6 0.93293300097324927
		2 1 0.050209686835979865 6 0.94979031316402018
		2 1 0.033995241967337247 6 0.96600475803266272
		2 1 0.011171688698971977 6 0.98882831130102811
		1 6 1
		1 6 1
		1 6 1
		1 6 1
		2 1 0.012322880765872594 6 0.98767711923412738
		2 1 0.095463185411433213 6 0.90453681458856683
		4 1 0.58864465238241004 2 0.0045550092406730861 4 0.0015403121295208887 
		6 0.40526002624739604
		4 1 0.74779338281171037 2 0.15635587322380207 4 0.0011663723470995745 
		6 0.094684371617388047
		4 1 0.72545795715521033 2 0.17595244922904754 4 0.0021449367707466059 
		6 0.096444656844995508
		4 1 0.70020160429273148 2 0.19753532072179472 4 0.0018120893290899469 
		6 0.10045098565638387
		3 1 0.67288418512558845 2 0.21950466980273284 6 0.10761114507167872
		3 1 0.74591750121427325 2 0.1540121103592115 6 0.10007038842651533
		4 1 0.77844517220969855 2 0.065829921018598095 4 0.0011951831094553942 
		6 0.15452972366224793
		4 1 0.78148823981853688 2 0.0070676015051149132 4 0.0014907796839932403 
		6 0.20995337899235492
		4 1 0.68805929125604814 2 0.0063926404799054017 4 0.0013894503871059976 
		6 0.30415861787694043
		4 1 0.59000469251436416 2 0.0054924902513489781 4 0.0011175019074070006 
		6 0.40338531532687982
		3 1 0.53873762233046962 2 0.004438464818141045 6 0.4568239128513894
		3 1 0.38842420572154546 2 0.0013658614651744342 6 0.61020993281328018
		2 1 0.17363651160794774 6 0.82636348839205231
		2 1 0.11907418019613392 6 0.88092581980386608
		3 1 0.075315797382060692 6 0.92358825880789686 7 0.0010959438100423676
		3 1 0.054852043728977833 6 0.94339876756883612 7 0.001749188702186094
		3 1 0.038027776861642486 6 0.95962664149705701 7 0.0023455816413005849
		3 1 0.014210647880933212 6 0.98333335545285272 7 0.0024559966662140525
		2 6 0.99862556010986192 7 0.0013744398901380265
		1 6 1
		1 6 1
		2 6 0.9234150089120402 7 0.076584991087959756
		1 6 1
		4 1 0.67921865784301572 2 0.17719828531228937 4 0.11271691751051394 
		6 0.03086613933418101
		4 1 0.69999701252394231 2 0.15485835418427363 4 0.12917692217947829 
		6 0.015967711112305764
		3 1 0.72098118870651917 2 0.1289893166303592 4 0.15002949466312168
		3 1 0.37746887507835764 2 0.002252058272357155 4 0.62027906664928523
		2 1 0.065017856392570114 4 0.93498214360742993
		2 1 0.0061192296873500591 4 0.99388077031264999
		1 4 1
		2 4 0.88669368369011659 5 0.11330631630988347
		2 4 0.84936833381652832 5 0.15063166618347168
		1 4 1
		1 4 1
		1 4 1
		2 1 0.0083127473065264194 4 0.99168725269347358
		2 1 0.02655939919434263 4 0.97344060080565742
		2 1 0.039399564788350161 4 0.96060043521164995
		2 1 0.052739583098063064 4 0.94726041690193696
		2 1 0.069944688474553943 4 0.93005531152544607
		2 1 0.10652090812960828 4 0.89347909187039176
		2 1 0.15664762561610476 4 0.84335237438389532
		2 1 0.25432943947690734 4 0.74567056052309266
		3 1 0.41134536429993224 2 0.0028127380309199822 4 0.58584189766914785
		3 1 0.51249013064335969 2 0.0044697798734621595 4 0.48304008948317811
		3 1 0.66024788668949408 2 0.0062257712376515761 4 0.33352634207285431
		3 1 0.74390466287267687 2 0.025593570724910322 4 0.23050176640241279
		3 1 0.72028037840599091 2 0.13106262724408879 4 0.1486569943499203
		4 1 0.65881086611370099 2 0.19722132551664762 4 0.09930272117090734 
		6 0.044665087198744131;
	setAttr -s 8 ".pm";
	setAttr ".pm[0]" -type "matrix" 1 -0 0 -0 -0 1 -0 0 0 -0 1 -0 -0 0 -0 1;
	setAttr ".pm[1]" -type "matrix" 4.1188918503045364e-15 -9.3952536214850187e-16 1 -0
		 0.9619218513014629 -0.27332462748308345 -4.2245129778242103e-15 0 0.27332462748308362 0.9619218513014629 -1.6161678164216271e-16 -0
		 -107.80647852777626 30.632598213670164 4.7345828251840786e-13 1;
	setAttr ".pm[2]" -type "matrix" 4.2188474935755956e-15 2.2204460492502596e-16 1 -0
		 1 -1.2767564783189312e-15 -4.2245129778242103e-15 0 1.4432899320127033e-15 1.0000000000000002 -1.6161678164216271e-16 -0
		 -122.04480068447042 -2.8331318869329332 4.7164004874067227e-13 1;
	setAttr ".pm[3]" -type "matrix" 4.2188474935755925e-15 2.2204460492502581e-16 1 -0
		 0.99999999999999933 -1.2767564783189304e-15 -4.2245129778242103e-15 0 1.4432899320127023e-15 0.99999999999999956 -1.6161678164216271e-16 -0
		 -131.32256762744822 -2.8331318869329234 4.707622214473995e-13 1;
	setAttr ".pm[4]" -type "matrix" -0.11925037999825434 0.1056486388960944 -0.9872272848587984 0
		 -0.99110228618215335 0.046543816051895108 0.12469936452058353 0 0.059123643280687199 0.99331366560957512 0.099158239791194466 -0
		 105.91531614999842 -3.939267338450593 -23.691134941250734 1;
	setAttr ".pm[5]" -type "matrix" -0.12863576738264343 0.073200301758902395 -0.98898663043151613 0
		 -0.9904754973523201 -0.058862958470581282 0.12447265267826819 0 -0.049103243218270268 0.99557865984687366 0.080074987124264599 -0
		 57.968794061473005 1.9069819204617509 -23.651473530135593 1;
	setAttr ".pm[6]" -type "matrix" -0.11925039696748321 0.1056412871885658 -0.98722806952813069 -0
		 0.9911022837119472 -0.0465447501545928 -0.12469903549751352 0 -0.059123650462917648 -0.99331440373840729 -0.099150841054169797 0
		 -105.91578689389146 3.9394679737775973 23.691152438634468 1;
	setAttr ".pm[7]" -type "matrix" -0.12863569564539121 0.073190839932058133 -0.98898734003821598 -0
		 0.99047551099965292 0.0588616739723282 -0.12447315151128843 -0 0.049103155863988265 -0.99557943143036731 -0.080065446960481818 -0
		 -57.968827415104336 -1.9067594635399687 23.651529580669933 1;
	setAttr ".gm" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1;
	setAttr -s 8 ".ma";
	setAttr -s 8 ".dpf[0:7]"  4 4 4 4 4 4 4 4;
	setAttr -s 8 ".lw";
	setAttr -s 8 ".lw";
	setAttr ".mi" 5;
	setAttr ".ucm" yes;
	setAttr -s 8 ".ifcl";
	setAttr -s 8 ".ifcl";
createNode phong -n "skeldarTexture_PlayerMale_Outfit3_Bottom";
	rename -uid "F4A04255-465D-8652-D1B2-0BBEEB33A48F";
	addAttr -ci true -sn "skeldarTexture" -ln "skeldarTexture" -dt "string";
	setAttr ".dc" 1;
	setAttr ".sc" -type "float3" 0.2 0.2 0.2 ;
	setAttr ".rfl" 0;
	setAttr ".skeldarTexture" -type "string" "PlayerMale/PlayerMale_Outfit3_Bottom_Color.jpg";
createNode file -n "PlayerMale_Outfit3_Bottom_color";
	rename -uid "144DDD67-42A7-3E69-E7FA-4CB59FA22820";
	addAttr -ci true -sn "skeldarAssetImage" -ln "skeldarAssetImage" -dt "string";
	setAttr ".ftn" -type "string" "PlayerMale/PlayerMale_Outfit3_Bottom_Color.jpg";
	setAttr ".cs" -type "string" "sRGB";
	setAttr ".ifr" yes;
	setAttr ".skeldarAssetImage" -type "string" "PlayerMale/PlayerMale_Outfit3_Bottom_Color.jpg";
createNode place2dTexture -n "PlayerMale_Outfit3_Bottom_color_place2d";
	rename -uid "F4933D22-4081-18E3-9090-7DB3CC795BA8";
createNode shadingEngine -n "skeldarTexture_PlayerMale_Outfit3_BottomSG";
	rename -uid "E8B0EF57-4D00-F217-849B-878326EC7DB0";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo1";
	rename -uid "CF4939D1-46EF-BED7-7DF5-F0B6C7A9810E";
createNode dagPose -n "bindPose1";
	rename -uid "B68DE567-4B80-5136-DC43-C9B5D64B9173";
	setAttr -s 59 ".wm";
	setAttr -s 59 ".xm";
	setAttr ".xm[0]" -type "matrix" "xform" 1 1 1 6.123233995736766e-17 -0 0 0 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 no;
	setAttr ".xm[1]" -type "matrix" "xform" 1 1 1 4.9303806576313238e-32 -2.9582283945787943e-31
		 -5.5511151231257827e-17 0 0 112.07405090332031 -8.3266726846886741e-15 0 0 0 0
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
		 -0.0029880343416068544 6.1162827771798109e-05 5 9.5387363433837979 5.9674487573602164e-15
		 -4.4408920985006262e-13 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.0063802594652133541 0.1859597609686221 0.033690902876535027 0.98195884977580061 1.0000000000000011
		 1.0000000000000004 1 yes;
	setAttr ".xm[13]" -type "matrix" "xform" 0.99999999999999967 0.99999999999999978
		 1 -0.0409677769975254 0.032000724770995054 0.0027132971197458442 5 24.421575069427508
		 -4.4408920985006262e-15 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 -0.0022783147141212361 -0.012483703424261146 0.11168103000685542 0.99366307869794901 1
		 1.0000000000000007 1.0000000000000007 yes;
	setAttr ".xm[14]" -type "matrix" "xform" 1.0000000000000004 0.99999999999999944 1 -0.064733970965993981
		 0.029515012253434478 -0.014396412052170288 1 23.316671848297091 0 3.5527136788005009e-14 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.056322582856556364 0.0962258758097079 0.2334325254700915 0.96595942126865553 1.0000000000000004
		 1.0000000000000002 1 yes;
	setAttr ".xm[15]" -type "matrix" "xform" 0.99999999999999978 0.99999999999999967
		 0.99999999999999989 -1.457167719820517e-16 -3.0531133177191815e-16 3.0357660829594124e-16 5 12.008503675460833
		 -6.4407342672348022 4.2931666970252991 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 -0.026216806510552335 -0.050311256716215939 -0.28193735274555282 0.95775403190529718 0.99999999999999956
		 1.0000000000000007 1 yes;
	setAttr ".xm[16]" -type "matrix" "xform" 0.99999999999999967 0.99999999999999956
		 0.99999999999999989 1.353084311261909e-16 1.6653345369377353e-16 3.2688695500437959e-16 5 4.7029232978820756
		 -1.1102230246251565e-14 -1.7763568394002505e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0.006050432326601643 0.030424968697145449 0.0022101621909558357 0.99951629738165271 1.0000000000000002
		 1.0000000000000004 1.0000000000000002 yes;
	setAttr ".xm[17]" -type "matrix" "xform" 0.99999999999999956 0.99999999999999978
		 1 -2.8845777871878607e-17 -1.0947521348649614e-17 3.0531133177191805e-16 5 3.1936374306678861
		 4.4408920985006262e-15 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000004
		 1.0000000000000004 1.0000000000000002 yes;
	setAttr ".xm[18]" -type "matrix" "xform" 1 0.99999999999999978 0.99999999999999978 -1.6653345369377356e-16
		 -2.7755575615628918e-16 -1.1796119636642296e-16 5 9.0063190460205256 0 -3.5527136788005009e-14 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.094957056318888761 0.11843769905865642 -0.089683804562226105 0.9843335227940716 0.99999999999999956
		 1.0000000000000007 1 yes;
	setAttr ".xm[19]" -type "matrix" "xform" 0.99999999999999989 0.99999999999999989
		 0.99999999999999989 -5.2735593669694965e-16 -4.8572257327350589e-16 -2.57389595748059e-16 5 4.1621896624565125
		 -1.7763568394002505e-14 -1.7763568394002505e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		-0.0097247327390786575 -0.016513245113195973 -0.052689303581768196 0.99842705271694898 1
		 1.0000000000000002 1.0000000000000002 yes;
	setAttr ".xm[20]" -type "matrix" "xform" 1.0000000000000004 0.99999999999999989 1 -1.542995963861134e-16
		 -2.4527999603768486e-16 -3.3306690738754706e-16 5 3.3067071437835782 -1.7763568394002505e-14
		 1.7763568394002505e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000002 1.0000000000000002 yes;
	setAttr ".xm[21]" -type "matrix" "xform" 1 0.99999999999999989 1.0000000000000002 1.3682631416767068e-16
		 -1.9428902930940235e-16 4.9222778630841914e-17 5 9.9627298116684102 -8.5646259784698486
		 4.2931666970252813 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 -0.02689894819630902 -0.065866666904061344 -0.36900933798066821 0.92669851476084208 0.99999999999999956
		 1.0000000000000007 1 yes;
	setAttr ".xm[22]" -type "matrix" "xform" 0.99999999999999989 0.99999999999999956
		 1.0000000000000002 -3.0173039410828184e-16 -4.4181238528784316e-16 3.9571243339603395e-16 5 5.3308868408203214
		 1.5543122344752192e-14 -1.7763568394002505e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		-1.0587911840678754e-22 -0.00041861373990304397 -0.0010278528216005065 0.99999938414036738 1
		 1.0000000000000002 0.99999999999999978 yes;
	setAttr ".xm[23]" -type "matrix" "xform" 1 0.99999999999999944 1.0000000000000002 -2.3428931321052241e-18
		 -4.2851715762439245e-16 3.9811903773667713e-16 5 2.6310154795646534 -4.7739590058881731e-14
		 1.7763568394002505e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002
		 1.0000000000000004 0.99999999999999978 yes;
	setAttr ".xm[24]" -type "matrix" "xform" 1 0.99999999999999967 1.0000000000000002 2.8839777788114449e-17
		 -4.6317116808580749e-16 8.5770556238970465e-17 5 8.1208348274231223 -10.422719717025757
		 4.3086183071136297 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.0017162031248815286 0.0052784567475720606 -0.43704027986927935 0.89942480859323637 0.99999999999999956
		 1.0000000000000007 1 yes;
	setAttr ".xm[25]" -type "matrix" "xform" 0.99999999999999967 0.99999999999999967
		 0.99999999999999989 3.191891195797327e-16 -3.3306690738754681e-16 4.6187012547882499e-16 5 3.1625097990035922
		 -8.8817841970012523e-15 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.0098741654427602701 -0.058458564122046919 -0.029313276450647966 0.99781051756399375 1
		 1.0000000000000004 0.99999999999999978 yes;
	setAttr ".xm[26]" -type "matrix" "xform" 0.99999999999999967 0.99999999999999956
		 1 9.5647268597068279e-17 -5.0316605521946739e-16 4.9960036108132054e-16 5 1.9695955514907926
		 -5.5511151231257827e-16 1.7763568394002505e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1.0000000000000004 1.0000000000000004 1.0000000000000002 yes;
	setAttr ".xm[27]" -type "matrix" "xform" 0.99999999999999967 0.99999999999999956
		 1.0000000000000002 -1.0061396160665481e-16 -2.0816681711721685e-16 5.4643789493269399e-17 5 13.401539325714129
		 -3.6557117104530334 3.4102791547775269 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 -0.024542642740146149 -0.041156228807285748 -0.22669419529170542 0.97278649524895133 0.99999999999999956
		 1.0000000000000007 1 yes;
	setAttr ".xm[28]" -type "matrix" "xform" 1.0000000000000002 0.99999999999999956 1.0000000000000002 6.7654215563095464e-17
		 -3.4694469519536123e-17 1.1373280789372939e-16 5 3.9365431666374295 -8.8817841970012523e-15
		 -1.7763568394002505e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.0047959654899479938 0.015443526562426001 -0.0076586595638339933 0.99983990775324627 1.0000000000000004
		 1.0000000000000004 0.99999999999999978 yes;
	setAttr ".xm[29]" -type "matrix" "xform" 1 0.99999999999999956 1.0000000000000007 -1.3478039090979334e-17
		 -1.9050513452721407e-17 1.6653345369377346e-16 5 3.2554435729980469 8.8817841970012523e-15
		 7.1054273576010019e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1.0000000000000004 0.99999999999999978 yes;
	setAttr ".xm[30]" -type "matrix" "xform" 1.0000000232459021 1.0000000650859069 0.99999968520379745 0
		 0 0 0 9.994679862900675 -3.852754600389062 -0.15662266085003296 0 0 0 0 0 0 0
		 0 0 0 0 0 0 0 0 0 0 0 1 0.10430076736727835 0.78376387665964797 0.56819273560237438 0.228018750936688 1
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
		 0.99999999999999878 -0.043609200701634793 0.032597161214732835 0.0028061534014747229 5 -24.421572685241593
		 -3.49637057084351e-07 -3.0027522317510602e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		-0.0022783147141573219 -0.012483703424265968 0.11168103000685486 0.9936630786979489 1.0000000000000009
		 1.0000000000000007 1.0000000000000011 yes;
	setAttr ".xm[34]" -type "matrix" "xform" 1 0.99999999999999944 0.999999999999999 -0.06249332380821758
		 0.02801058398431713 -0.013899859882597383 1 -23.316864967346199 5.421487458523444e-05
		 0.00021865778764507127 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.056322582856594222 0.096225875809698741 0.23343252547009555 0.96595942126865342 1.0000000000000013
		 1.0000000000000009 1.0000000000000013 yes;
	setAttr ".xm[35]" -type "matrix" "xform" 0.99999999999999889 0.99999999999999967
		 0.99999999999999911 -4.649058915617845e-16 -1.0963452368173421e-15 -1.5699247457590154e-16 5 -12.008326053619388
		 6.4405816793441684 -4.2932984232902882 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 -0.026216806510552339 -0.050311256716216037 -0.28193735274555276 0.95775403190529718 1
		 1.0000000000000007 1.0000000000000011 yes;
	setAttr ".xm[36]" -type "matrix" "xform" 0.999999999999999 0.99999999999999989 0.99999999999999911 -5.134781488891348e-16
		 -1.2420620087993939e-15 2.5912431922402912e-17 5 -4.7031080722808838 1.4545956905642754e-05
		 0.00016141055308338537 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.0060504323266108084 0.030424968697145487 0.0022101621909553816 0.99951629738165271 1.0000000000000011
		 1.0000000000000004 1.0000000000000009 yes;
	setAttr ".xm[37]" -type "matrix" "xform" 0.99999999999999944 0.99999999999999978
		 0.99999999999999889 0 0 0 5 -3.1931820511817932 -6.419571946025826e-05 -0.00046909884984458472 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000011 1.0000000000000002
		 1.0000000000000009 yes;
	setAttr ".xm[38]" -type "matrix" "xform" 0.99999999999999967 1 0.99999999999999845 -6.9388939039072303e-16
		 -8.6042284408449612e-16 -2.2898349882893913e-16 5 -9.0060055255889928 -0.00032784075301606208
		 -0.00038749552913941443 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.094957056318888483 0.11843769905865649 -0.089683804562226063 0.9843335227940716 1
		 1.0000000000000007 1.0000000000000011 yes;
	setAttr ".xm[39]" -type "matrix" "xform" 0.99999999999999978 0.99999999999999989
		 0.99999999999999889 -4.5102810375396984e-16 -9.2287288921966137e-16 -6.125742274543142e-17 5 -4.1624963283538907
		 0.00028376953196129762 0.00018711185475694947 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		-0.0097247327390871888 -0.016513245113195293 -0.052689303581767891 0.99842705271694909 1.0000000000000004
		 1 1.0000000000000016 yes;
	setAttr ".xm[40]" -type "matrix" "xform" 1 0.99999999999999967 0.99999999999999911 0
		 0 0 5 -3.3067491650581537 1.7524671438451378e-05 9.562997504986015e-08 0 0 0 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002 1.0000000000000002 1.0000000000000011 yes;
	setAttr ".xm[41]" -type "matrix" "xform" 0.99999999999999944 0.99999999999999922
		 0.99999999999999933 -2.7408630920433552e-16 -9.1593399531575395e-16 -2.4475864043860512e-17 5 -9.9625569581985509
		 8.5644692182540894 -4.2932984232902882 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 -0.026898948196306359 -0.065866666904062426 -0.3690093379806681 0.92669851476084197 1
		 1.0000000000000007 1.0000000000000011 yes;
	setAttr ".xm[42]" -type "matrix" "xform" 0.99999999999999878 0.99999999999999878
		 0.99999999999999933 -3.9635752684374321e-16 -8.8004690340648395e-16 1.9964025042656054e-16 5 -5.3307598829269232
		 -2.9865452721988817e-06 -0.00023454264010069892 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		-1.5881867761018131e-22 -0.00041861373989357856 -0.0010278528215773581 0.99999938414036738 1.0000000000000007
		 1.0000000000000009 1.0000000000000007 yes;
	setAttr ".xm[43]" -type "matrix" "xform" 0.999999999999999 0.99999999999999944 0.99999999999999933 0
		 0 0 5 -2.6308584213256836 2.9211332719381033e-06 -9.4608803919982165e-05 0 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000013 1.0000000000000013 1.0000000000000007 yes;
	setAttr ".xm[44]" -type "matrix" "xform" 0.99999999999999911 0.99999999999999944
		 0.99999999999999878 -1.110223024625156e-16 -8.9511731360403226e-16 5.6710549884569805e-17 5 -8.1208759546279996
		 10.422765016555795 -4.3085515499115168 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.0017162031249076937 0.005278456747559398 -0.43704027986927979 0.89942480859323637 1
		 1.0000000000000007 1.0000000000000011 yes;
	setAttr ".xm[45]" -type "matrix" "xform" 0.999999999999999 0.99999999999999967 0.99999999999999944 2.4633073358870671e-16
		 -1.124100812432971e-15 7.0256300777060958e-17 5 -3.1625625491142273 -5.2671811168192306e-06
		 -9.7352505967762681e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.0098741654427378801 -0.058458564122047627 -0.029313276450645662 0.99781051756399419 1.0000000000000009
		 1.0000000000000007 1.0000000000000013 yes;
	setAttr ".xm[46]" -type "matrix" "xform" 0.99999999999999989 0.99999999999999967
		 0.99999999999999933 2.5044376305255688e-16 -1.3020195521829533e-15 5.5511151231258147e-17 5 -1.9694437086582361
		 2.696466708418388e-05 -6.4594710238452535e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1.0000000000000011 1.0000000000000004 1.0000000000000007 yes;
	setAttr ".xm[47]" -type "matrix" "xform" 0.99999999999999933 0.99999999999999956
		 0.999999999999999 -7.2164496600635215e-16 -9.1593399531575454e-16 -1.6609977282477999e-16 5 -13.401559591293344
		 3.6556828022003085 -3.410268425941485 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 -0.024542642740147228 -0.041156228807285485 -0.22669419529170562 0.97278649524895122 1
		 1.0000000000000007 1.0000000000000011 yes;
	setAttr ".xm[48]" -type "matrix" "xform" 0.99999999999999989 0.99999999999999933
		 0.999999999999999 -3.8510861166685098e-16 -8.6389229103644974e-16 1.0570971181733632e-16 5 -3.9365109801292286
		 4.0902950799726057e-05 -7.9978517515399972e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0.0047959654899537765 0.01544352656242602 -0.0076586595638339638 0.99983990775324627 1.0000000000000007
		 1.0000000000000004 1.0000000000000011 yes;
	setAttr ".xm[49]" -type "matrix" "xform" 0.99999999999999989 0.99999999999999978
		 0.999999999999999 0 0 0 5 -3.2552650570869712 -0.00010963860405333037 -0.00015833715224289335 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1.0000000000000002 1.0000000000000007
		 1.0000000000000011 yes;
	setAttr ".xm[50]" -type "matrix" "xform" 1.0000000232459023 1.0000000650859073 0.99999968520379778 0
		 0 0 0 -9.9945480758799761 3.8526333873206653 0.15649657217916513 0 0 0 0 0 0 0
		 0 0 0 0 0 0 0 0 0 0 0 1 0.10430076736728601 0.78376387665963798 0.56819273560239225 0.2280187509366744 1
		 1 1 yes;
	setAttr ".xm[51]" -type "matrix" "xform" 0.99999999999999956 0.99999999999999967
		 0.99999999999999978 -0.099535725162228791 -0.00067644534373860563 6.4355434763657804e-05 2 -3.812597393989563
		 1.0833278298377991 -10.341914892196655 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.16688588689339251 0.98417916405955053 -0.0064655784499866066 0.059149556905840048 1
		 1 1 yes;
	setAttr ".xm[52]" -type "matrix" "xform" 0.99999999999999989 0.99999999999999956
		 0.99999999999999978 0.018589987766387539 0.012095839248534532 -0.00052856171831842881 2 48.065319061279297
		 1.1102230246251565e-15 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 -2.691727780018173e-05 -0.0053653746193892751 -0.054050180677386796 0.99852380542448538 1.0000000000000004
		 1.0000000000000004 1.0000000000000002 yes;
	setAttr ".xm[53]" -type "matrix" "xform" 1 0.99999999999999967 0.99999999999999967 0.046286101368436069
		 -0.093786825279792554 0.00094237173753013224 0 49.216384887695312 -3.3029134982598407e-14
		 1.3322676295501878e-14 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.0076574491130097407 0.012954980375853539 0.55038208917977138 0.83477726841754196 1.0000000000000002
		 1.0000000000000004 1.0000000000000002 yes;
	setAttr ".xm[54]" -type "matrix" "xform" 0.99999999999999978 0.99999999999999933
		 0.99999999999999956 -0.015271308146120422 0.019742678439149942 -0.00025342762753773567 5 17.941758632659916
		 -0.0099648034665644758 -0.35415332764387575 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 
		0 0 0 1 1 1.0000000000000004 1.0000000000000004 yes;
	setAttr ".xm[55]" -type "matrix" "xform" 0.99999999999999978 1.0000000000000007 1.0000000000000002 -0.099528277681259963
		 -0.00067646272311631971 6.4362618184078761e-05 2 -3.8121417164802551 1.0831984132528305
		 10.341900587081909 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.98417916405955019 -0.16688588689339218 -0.059149556905845037 -0.006465578449982288 1
		 1 1 yes;
	setAttr ".xm[56]" -type "matrix" "xform" 0.99999999999999978 1.0000000000000004 0.99999999999999967 0.018592161224801715
		 0.012095113341148361 -0.00052848281605014059 2 -48.065757751464844 3.0689136565342778e-05
		 4.3630339519040717e-06 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 -2.6917280884485755e-05 -0.0053653746192217295 -0.054050180677403428 0.99852380542448538 1.0000000000000002
		 0.99999999999999933 0.99999999999999978 yes;
	setAttr ".xm[57]" -type "matrix" "xform" 1.0000000000000002 0.99999999999999856 0.99999999999999989 0.046282472363966702
		 -0.09377949416652169 0.00094235581728533649 0 -49.216461181640625 -9.0105072558799293e-06
		 5.4423512665380258e-05 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.0076574491155989525 0.012954980374154882 0.55038208917981124 0.83477726841751831 1.0000000000000002
		 0.99999999999999956 1.0000000000000004 yes;
	setAttr ".xm[58]" -type "matrix" "xform" 0.99999999999999956 0.99999999999999944
		 0.99999999999999989 -0.015271518932432067 0.019744122130725843 -0.00025347787041926661 5 -17.941728830337528
		 0.009928101208086515 0.3541791066527411 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0.99999999999999978
		 1.0000000000000016 1.0000000000000002 yes;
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
select -ne :defaultRenderingList1;
select -ne :defaultTextureList1;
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
connectAttr "Jubka_dla_pereodevanija_skinCluster.og[0]" "Jubka_dla_pereodevanijaShape.i"
		;
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "skeldarTexture_PlayerMale_Outfit3_BottomSG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "skeldarTexture_PlayerMale_Outfit3_BottomSG.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "Jubka_dla_pereodevanijaShapeOrig.w" "Jubka_dla_pereodevanija_skinCluster.ip[0].ig"
		;
connectAttr "Jubka_dla_pereodevanijaShapeOrig.o" "Jubka_dla_pereodevanija_skinCluster.orggeom[0]"
		;
connectAttr "Root.wm" "Jubka_dla_pereodevanija_skinCluster.ma[0]";
connectAttr "Hip.wm" "Jubka_dla_pereodevanija_skinCluster.ma[1]";
connectAttr "Spine1.wm" "Jubka_dla_pereodevanija_skinCluster.ma[2]";
connectAttr "Spine2.wm" "Jubka_dla_pereodevanija_skinCluster.ma[3]";
connectAttr "Right_Thigh.wm" "Jubka_dla_pereodevanija_skinCluster.ma[4]";
connectAttr "Right_Knee.wm" "Jubka_dla_pereodevanija_skinCluster.ma[5]";
connectAttr "Left_Thigh.wm" "Jubka_dla_pereodevanija_skinCluster.ma[6]";
connectAttr "Left_Knee.wm" "Jubka_dla_pereodevanija_skinCluster.ma[7]";
connectAttr "Root.liw" "Jubka_dla_pereodevanija_skinCluster.lw[0]";
connectAttr "Hip.liw" "Jubka_dla_pereodevanija_skinCluster.lw[1]";
connectAttr "Spine1.liw" "Jubka_dla_pereodevanija_skinCluster.lw[2]";
connectAttr "Spine2.liw" "Jubka_dla_pereodevanija_skinCluster.lw[3]";
connectAttr "Right_Thigh.liw" "Jubka_dla_pereodevanija_skinCluster.lw[4]";
connectAttr "Right_Knee.liw" "Jubka_dla_pereodevanija_skinCluster.lw[5]";
connectAttr "Left_Thigh.liw" "Jubka_dla_pereodevanija_skinCluster.lw[6]";
connectAttr "Left_Knee.liw" "Jubka_dla_pereodevanija_skinCluster.lw[7]";
connectAttr "Root.obcc" "Jubka_dla_pereodevanija_skinCluster.ifcl[0]";
connectAttr "Hip.obcc" "Jubka_dla_pereodevanija_skinCluster.ifcl[1]";
connectAttr "Spine1.obcc" "Jubka_dla_pereodevanija_skinCluster.ifcl[2]";
connectAttr "Spine2.obcc" "Jubka_dla_pereodevanija_skinCluster.ifcl[3]";
connectAttr "Right_Thigh.obcc" "Jubka_dla_pereodevanija_skinCluster.ifcl[4]";
connectAttr "Right_Knee.obcc" "Jubka_dla_pereodevanija_skinCluster.ifcl[5]";
connectAttr "Left_Thigh.obcc" "Jubka_dla_pereodevanija_skinCluster.ifcl[6]";
connectAttr "Left_Knee.obcc" "Jubka_dla_pereodevanija_skinCluster.ifcl[7]";
connectAttr "bindPose1.msg" "Jubka_dla_pereodevanija_skinCluster.bp";
connectAttr "PlayerMale_Outfit3_Bottom_color.oc" "skeldarTexture_PlayerMale_Outfit3_Bottom.c"
		;
connectAttr ":defaultColorMgtGlobals.cme" "PlayerMale_Outfit3_Bottom_color.cme";
connectAttr ":defaultColorMgtGlobals.cfe" "PlayerMale_Outfit3_Bottom_color.cmcf"
		;
connectAttr ":defaultColorMgtGlobals.cfp" "PlayerMale_Outfit3_Bottom_color.cmcp"
		;
connectAttr ":defaultColorMgtGlobals.wsn" "PlayerMale_Outfit3_Bottom_color.ws";
connectAttr "PlayerMale_Outfit3_Bottom_color_place2d.c" "PlayerMale_Outfit3_Bottom_color.c"
		;
connectAttr "PlayerMale_Outfit3_Bottom_color_place2d.tf" "PlayerMale_Outfit3_Bottom_color.tf"
		;
connectAttr "PlayerMale_Outfit3_Bottom_color_place2d.rf" "PlayerMale_Outfit3_Bottom_color.rf"
		;
connectAttr "PlayerMale_Outfit3_Bottom_color_place2d.mu" "PlayerMale_Outfit3_Bottom_color.mu"
		;
connectAttr "PlayerMale_Outfit3_Bottom_color_place2d.mv" "PlayerMale_Outfit3_Bottom_color.mv"
		;
connectAttr "PlayerMale_Outfit3_Bottom_color_place2d.s" "PlayerMale_Outfit3_Bottom_color.s"
		;
connectAttr "PlayerMale_Outfit3_Bottom_color_place2d.wu" "PlayerMale_Outfit3_Bottom_color.wu"
		;
connectAttr "PlayerMale_Outfit3_Bottom_color_place2d.wv" "PlayerMale_Outfit3_Bottom_color.wv"
		;
connectAttr "PlayerMale_Outfit3_Bottom_color_place2d.re" "PlayerMale_Outfit3_Bottom_color.re"
		;
connectAttr "PlayerMale_Outfit3_Bottom_color_place2d.of" "PlayerMale_Outfit3_Bottom_color.of"
		;
connectAttr "PlayerMale_Outfit3_Bottom_color_place2d.r" "PlayerMale_Outfit3_Bottom_color.ro"
		;
connectAttr "PlayerMale_Outfit3_Bottom_color_place2d.n" "PlayerMale_Outfit3_Bottom_color.n"
		;
connectAttr "PlayerMale_Outfit3_Bottom_color_place2d.vt1" "PlayerMale_Outfit3_Bottom_color.vt1"
		;
connectAttr "PlayerMale_Outfit3_Bottom_color_place2d.vt2" "PlayerMale_Outfit3_Bottom_color.vt2"
		;
connectAttr "PlayerMale_Outfit3_Bottom_color_place2d.vt3" "PlayerMale_Outfit3_Bottom_color.vt3"
		;
connectAttr "PlayerMale_Outfit3_Bottom_color_place2d.vc1" "PlayerMale_Outfit3_Bottom_color.vc1"
		;
connectAttr "PlayerMale_Outfit3_Bottom_color_place2d.o" "PlayerMale_Outfit3_Bottom_color.uv"
		;
connectAttr "PlayerMale_Outfit3_Bottom_color_place2d.ofs" "PlayerMale_Outfit3_Bottom_color.fs"
		;
connectAttr "skeldarTexture_PlayerMale_Outfit3_Bottom.oc" "skeldarTexture_PlayerMale_Outfit3_BottomSG.ss"
		;
connectAttr "Jubka_dla_pereodevanijaShape.iog" "skeldarTexture_PlayerMale_Outfit3_BottomSG.dsm"
		 -na;
connectAttr "skeldarTexture_PlayerMale_Outfit3_BottomSG.msg" "materialInfo1.sg";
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
connectAttr "skeldarTexture_PlayerMale_Outfit3_BottomSG.pa" ":renderPartition.st"
		 -na;
connectAttr "skeldarTexture_PlayerMale_Outfit3_Bottom.msg" ":defaultShaderList1.s"
		 -na;
connectAttr "PlayerMale_Outfit3_Bottom_color_place2d.msg" ":defaultRenderUtilityList1.u"
		 -na;
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
connectAttr "PlayerMale_Outfit3_Bottom_color.msg" ":defaultTextureList1.tx" -na;
dataStructure -fmt "raw" -as "name=externalContentTable:string=node:string=key:string=upath:uint32=upathcrc:string=rpath:string=roles";
applyMetadata -fmt "raw" -v "channel\nname externalContentTable\nstream\nname v1.0\nindexType numeric\nstructure externalContentTable\n0\n\"PlayerMale_Outfit3_Bottom_color\" \"fileTextureName\" \"PlayerMale/PlayerMale_Outfit3_Bottom_Color.jpg\" 3213951239 \"\" \"sourceImages\"\nendStream\nendChannel\nendAssociations\n" 
		-scn;
// End of PlayerMale_Skirt.ma
