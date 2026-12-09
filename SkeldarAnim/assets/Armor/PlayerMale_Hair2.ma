//Maya ASCII 2027 scene
//Name: PlayerMale_Hair2.ma
//Last modified: Wed, Dec 09, 2026 02:54:27 PM
//Codeset: 1252
requires maya "2027";
currentUnit -l centimeter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2027";
fileInfo "version" "2027";
fileInfo "cutIdentifier" "202607171511-52c21617ee";
fileInfo "osv" "Windows 11 Pro v2009 (Build: 26300)";
fileInfo "UUID" "DF545505-4018-E591-42F2-E2A33A5AAD6A";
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
createNode transform -n "PlayerMale_Hair2";
	rename -uid "3B9AE708-48B3-57DC-4FA1-E9877D3993EF";
createNode transform -n "HAIR2_Hair2" -p "PlayerMale_Hair2";
	rename -uid "CE0F8CF7-4201-8025-F0E6-31A7E4C95AF2";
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
createNode mesh -n "HAIR2_Hair2Shape" -p "HAIR2_Hair2";
	rename -uid "606B98D3-4A7B-7721-5E91-3BB86968E141";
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
createNode mesh -n "HAIR2_Hair2ShapeOrig" -p "HAIR2_Hair2";
	rename -uid "9A6ED58C-4620-3830-D87A-EEA70686E910";
	setAttr -k off ".v";
	setAttr ".io" yes;
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 1317 ".uvst[0].uvsp";
	setAttr ".uvst[0].uvsp[0:249]" -type "float2" 0.17909378 0.97706914 0.17184179
		 0.97566366 0.17020464 0.96344548 0.17888854 0.96438795 0.1862964 0.97542697 0.18753742
		 0.96316051 0.16197988 0.97192591 0.16003734 0.96080071 0.19761343 0.96018225 0.19603214
		 0.97136754 0.20802295 0.95581889 0.20724531 0.96504527 0.20411216 0.97349334 0.19115874
		 0.98224628 0.18262826 0.98871911 0.1792886 0.98912621 0.17593765 0.98882794 0.16720249
		 0.98263699 0.15397251 0.97431451 0.15056758 0.96597666 0.14949144 0.95678318 0.13752513
		 0.96373969 0.13825627 0.95904094 0.21845554 0.95059025 0.21932457 0.95770603 0.22020741
		 0.96237987 0.13889419 0.95190245 0.12575941 0.95740086 0.12742645 0.95276439 0.22831939
		 0.94487625 0.2299441 0.95107371 0.23176043 0.9556542 0.12884916 0.94651842 0.11535996
		 0.95184916 0.11793956 0.94683826 0.23741277 0.9391275 0.23923238 0.94483572 0.24197306
		 0.94976032 0.11957277 0.94107455 0.10684627 0.94659954 0.10938542 0.94150895 0.24596025
		 0.93364149 0.2476076 0.93922502 0.25031066 0.9442305 0.1108502 0.93587559 0.095693067
		 0.93954813 0.09871985 0.93474108 0.25450021 0.92827326 0.25804561 0.93210632 0.26122701
		 0.93681222 0.10213889 0.93079406 0.087008417 0.93389267 0.090731531 0.92922854 0.26207727
		 0.92284781 0.26584888 0.92633128 0.26972163 0.93087131 0.094387755 0.9256236 0.079825178
		 0.9286679 0.083359219 0.92418224 0.26971078 0.91706067 0.2730515 0.92104286 0.27672964
		 0.92541099 0.08656837 0.92009324 0.072869718 0.92286277 0.076603137 0.91860139 0.27608341
		 0.91109979 0.27962083 0.91524082 0.28349102 0.91937846 0.080003515 0.91434765 0.06643647
		 0.91541678 0.070817344 0.91234612 0.28156847 0.9052586 0.28519833 0.90879673 0.28967702
		 0.9117229 0.0743296 0.90869194 0.062388115 0.90899277 0.066384651 0.90608513 0.2861439
		 0.8995741 0.28942329 0.90239173 0.29351264 0.90516788 0.06957005 0.90316266 0.066281445
		 0.89736098 0.063315153 0.89949942 0.28924054 0.89366597 0.29227531 0.89570719 0.060106888
		 0.90129995 0.29554075 0.89740247 0.05929064 0.89520377 0.061484598 0.89330888 0.29615718
		 0.89128184 0.29390216 0.88945907 0.064172812 0.89199507 0.29117221 0.88823283 0.17870922
		 0.95332092 0.16968371 0.9523437 0.18769808 0.95204657 0.15965615 0.95009923 0.19764727
		 0.94947255 0.14973105 0.94719452 0.20747221 0.94624156 0.1398892 0.94351691 0.21718864
		 0.9422403 0.13041778 0.93913788 0.22651161 0.93754965 0.12156999 0.93415493 0.23519151
		 0.93227565 0.113041 0.92916971 0.2435521 0.9270097 0.10466327 0.92437154 0.25176775
		 0.92193568 0.096926793 0.91923398 0.25933123 0.91654348 0.089732602 0.91392547 0.26634681
		 0.91099828 0.083331473 0.90855938 0.27256811 0.90542209 0.077713832 0.90341121 0.27801317
		 0.90008968 0.073056288 0.89845061 0.28250515 0.89497679 0.069269091 0.893628 0.28613174
		 0.89003092 0.066219322 0.89031255 0.2890712 0.88661677 0.07354144 0.88161093 0.072154738
		 0.88804871 0.068678357 0.88366461 0.069307685 0.87797087 0.28557652 0.87437266 0.28639394
		 0.88004768 0.28306389 0.88454568 0.28146535 0.87815243 0.074222386 0.87522668 0.069370568
		 0.87169462 0.28057367 0.87178934 0.2853055 0.86809582 0.077996463 0.88581389 0.076053046
		 0.89233208 0.2793088 0.88895673 0.27715158 0.88250226 0.079616472 0.87906021 0.27530956
		 0.87580162 0.08318609 0.89022595 0.080738991 0.8969627 0.27477801 0.89374107 0.27211082
		 0.88708532 0.088885471 0.89493698 0.086263835 0.90187848 0.26941818 0.89883864 0.26657015
		 0.89198434 0.095091909 0.89975494 0.092501506 0.90696919 0.2633518 0.90413463 0.26052612
		 0.89700711 0.10183218 0.90452307 0.099407509 0.9120155 0.25661576 0.90940839 0.25394696
		 0.90199775 0.10929857 0.90911144 0.10700436 0.91690516 0.24918403 0.91454846 0.24663602
		 0.90683258 0.11731963 0.91354471 0.11523823 0.92152935 0.24110694 0.91944402 0.23876555
		 0.91153044 0.12545681 0.91784376 0.12343208 0.92624706 0.23307244 0.92443162 0.2307743
		 0.91609794 0.13379225 0.92182714 0.13195702 0.93060273 0.22469525 0.92906803 0.22257449
		 0.92035609 0.14274405 0.92550558 0.14109409 0.93441123 0.21568798 0.93317741 0.21374847
		 0.92432952 0.1518759 0.92838401 0.15046978 0.93754822 0.20642017 0.93662322 0.20471601
		 0.92750925 0.19715768 0.9393608 0.19582431 0.92982846 0.16083872 0.93040764 0.15981671
		 0.93997794 0.18755119 0.94133914 0.18693745 0.93148154 0.16948284 0.94163775 0.16977489
		 0.93176568 0.17852569 0.94202298 0.17836644 0.93224466 0.28744489 0.88287169 0.067721285
		 0.88651919 0.085237801 0.88334686 0.26983339 0.88027436 0.091243997 0.88779891 0.263978
		 0.88492513 0.097521558 0.89241111 0.25785643 0.88974494 0.10421695 0.89703661 0.25131774
		 0.89459181 0.11147521 0.90170413 0.24421777 0.89949924 0.11923344 0.90625018 0.23661368
		 0.9043014 0.12726936 0.91046214 0.22872119 0.90877873 0.13554291 0.91429484 0.22057827
		 0.91288447 0.14420013 0.91756517 0.21203347 0.91644043 0.15296154 0.92007536 0.20335945
		 0.91923994 0.16166571 0.92201173 0.19472368 0.92146379 0.17001233 0.92315072 0.18641891
		 0.92287886 0.17822224 0.9234153 0.17028238 0.91524154 0.17809419 0.91559458 0.18589018
		 0.91498262 0.16215074 0.91429234 0.19398616 0.91376412 0.066586636 0.86247957 0.073856488
		 0.86708057 0.28066927 0.86362946 0.2877816 0.85878456 0.080873094 0.87203813 0.27382147
		 0.86882085 0.087533459 0.87598747 0.26729596 0.87299156 0.093782172 0.88032484 0.26119471
		 0.87753618 0.10006191 0.88481766 0.25506753 0.88223708 0.10668117 0.88954055 0.24860828
		 0.88717908 0.1136636 0.89443165 0.24179135 0.89230114 0.12132095 0.89922267 0.23429666
		 0.89734524 0.12915218 0.90359604 0.22661407 0.90197724 0.13712704 0.90739471 0.21876897
		 0.90603942 0.14533707 0.9103269 0.21066 0.90924275 0.20235868 0.91168994 0.15371446
		 0.9124971;
	setAttr ".uvst[0].uvsp[250:499]" 0.063061036 0.8549307 0.071134888 0.85275453
		 0.29105377 0.85111541 0.28291267 0.84921032 0.065142788 0.83920842 0.057777956 0.84268486
		 0.28844845 0.83546168 0.29592472 0.83868957 0.059018314 0.82831866 0.052552983 0.83245218
		 0.2942037 0.82436472 0.30080384 0.82827896 0.051074997 0.81409776 0.043086678 0.8188597
		 0.30166352 0.80987608 0.30980736 0.81436616 0.032831445 0.80550957 0.041703328 0.79978216
		 0.31960618 0.8006717 0.31054622 0.7952466 0.023239151 0.79249567 0.031537205 0.78633201
		 0.32875323 0.78733939 0.32025146 0.78145874 0.081748858 0.86179382 0.090211257 0.8681367
		 0.26435995 0.86523038 0.27260637 0.85860544 0.096806571 0.8728171 0.2579239 0.87013012
		 0.10281917 0.8772766 0.25206286 0.87478906 0.079198331 0.84433985 0.073351398 0.83392918
		 0.2745735 0.841066 0.28006834 0.83045882 0.087092102 0.85476601 0.26703274 0.85175639
		 0.067025594 0.82131392 0.28596604 0.81763089 0.059821546 0.80662054 0.29267019 0.80269557
		 0.052377462 0.79172039 0.29960579 0.78754693 0.045059025 0.77683282 0.30641556 0.7724176
		 0.094155535 0.86169857 0.26020443 0.85892445 0.10012543 0.86694938 0.25441283 0.86437392
		 0.10611917 0.87212032 0.2485943 0.86974376 0.10945697 0.8820653 0.24558766 0.87979794
		 0.11589563 0.88702494 0.23931672 0.88497066 0.12405439 0.89223629 0.23133503 0.89045197
		 0.13149336 0.89674485 0.22404923 0.89520627 0.13889125 0.90056992 0.21678151 0.89927572
		 0.14661786 0.90339595 0.2091525 0.90235722 0.15480208 0.9055059 0.20104234 0.90473795
		 0.16281335 0.90697449 0.19308382 0.90647179 0.17056513 0.90774345 0.18536179 0.9074977
		 0.17797136 0.90810448 0.11220862 0.87736917 0.24268241 0.87519455 0.11845061 0.88227713
		 0.23660673 0.88030934 0.12539977 0.88674903 0.22980954 0.88501126 0.13326667 0.89090079
		 0.22208433 0.88942331 0.14061567 0.89422578 0.2148494 0.89299142 0.14800014 0.89671868
		 0.20755146 0.89572871 0.15611063 0.89866823 0.1995098 0.89794677 0.17086868 0.90035015
		 0.17785265 0.9008795 0.18481538 0.90011835 0.1921504 0.89913148 0.16350517 0.8996076
		 0.17105298 0.89240319 0.17771748 0.89267206 0.18436959 0.89218169 0.17105092 0.88380152
		 0.17757413 0.88398731 0.18408781 0.88358438 0.17105332 0.8746441 0.17742094 0.87472111
		 0.18378253 0.87443209 0.17084852 0.86492187 0.17726018 0.86502874 0.18366489 0.86470836
		 0.17019577 0.85459059 0.17708465 0.85447091 0.18397376 0.85436106 0.16945864 0.84423465
		 0.17690901 0.84394705 0.18436502 0.84398675 0.16819771 0.83451778 0.17674023 0.83386511
		 0.18530031 0.83423471 0.16722415 0.82484663 0.17657577 0.8240782 0.18594906 0.82454085
		 0.17641716 0.81457382 0.16617818 0.81527126 0.16504179 0.80539042 0.17625399 0.80467898
		 0.18667217 0.8149485 0.18747953 0.80507141 0.17607783 0.79421812 0.16408743 0.79494351
		 0.16306661 0.78341109 0.17587769 0.78277832 0.18808272 0.79448682 0.18870567 0.78295982
		 0.1756382 0.7687602 0.16207203 0.76988471 0.16119628 0.75490719 0.17538418 0.75399327
		 0.18923591 0.76941818 0.18959554 0.75442213 0.1606669 0.73874903 0.17510274 0.73778921
		 0.18956366 0.7382552 0.16119248 0.7211107 0.17479412 0.72024757 0.18841849 0.72064394
		 0.16396353 0.89188254 0.1914379 0.89142555 0.15672912 0.8911196 0.19864304 0.8904224
		 0.16430512 0.88376063 0.19082841 0.88331902 0.15715767 0.88314277 0.16426015 0.87472683
		 0.19057462 0.8742885 0.15703528 0.87460512 0.16394748 0.86509126 0.19056767 0.86464757
		 0.15594442 0.86528021 0.16248867 0.85498559 0.19168974 0.85449886 0.15382993 0.85570258
		 0.16077119 0.8450579 0.19307548 0.84451973 0.15151086 0.84616804 0.15875156 0.83567673
		 0.19478083 0.83507782 0.14866047 0.83751976 0.15695745 0.82637441 0.19626327 0.82572341
		 0.14626639 0.82909572 0.15536743 0.81715858 0.15363491 0.8076492 0.19895278 0.80689955
		 0.19754429 0.81646311 0.14427494 0.82036448 0.14211287 0.81107283 0.15186061 0.79720318
		 0.15013987 0.7856732 0.20170277 0.78479117 0.20037006 0.79637343 0.13975173 0.80087221
		 0.13739677 0.78981608 0.14843184 0.7723276 0.14683436 0.75749713 0.20403865 0.756522
		 0.2029528 0.77139777 0.1348947 0.77647793 0.13240033 0.76153046 0.14553545 0.741283
		 0.20477468 0.74027163 0.13009688 0.74543178 0.14529534 0.72350925 0.20439154 0.72249734
		 0.12902175 0.72767615 0.14892933 0.88943624 0.20638275 0.88848037 0.19795148 0.88246357
		 0.14965256 0.88139474 0.20539448 0.88046664 0.19779135 0.87392616 0.14943604 0.87403113
		 0.20536727 0.87309921 0.19857258 0.86456966 0.14781213 0.86587793 0.20672005 0.86489582
		 0.20036757 0.85492647 0.14538854 0.85708636 0.20885037 0.85602754 0.20236789 0.84531981
		 0.14248775 0.84878922 0.2114733 0.84763736 0.20492807 0.83658111 0.13935287 0.84088224
		 0.21434267 0.83962899 0.20703922 0.82808149 0.13621086 0.83303034 0.21722017 0.83167475
		 0.21058311 0.80992389 0.20873661 0.8192873 0.13355517 0.82478172 0.13080104 0.81579775
		 0.22204684 0.814264 0.21959756 0.82333934 0.21457715 0.7885077 0.21259592 0.79964095
		 0.12790769 0.80585492 0.12488611 0.79512674 0.22725935 0.79339677 0.22460191 0.80422479
		 0.21860309 0.76006401 0.21662335 0.77508986 0.12158342 0.78184372 0.11806965 0.76714861
		 0.23311754 0.76519561 0.23010875 0.78000551 0.22034843 0.74389321 0.11425784 0.75140065
		 0.2363847 0.74932289 0.22080301 0.7261073 0.11003961 0.73492616 0.24002887 0.73270983
		 0.14204662 0.88659286 0.21316768 0.88540924 0.13503598 0.88322216 0.22006287 0.88180649
		 0.12827586 0.87896848 0.22667824 0.87732917 0.082379282 0.82615846 0.088011786 0.83609051
		 0.26548994 0.83311307 0.27078557 0.82299232 0.094391897 0.84536713 0.25942421 0.84260291
		 0.075922839 0.81302214 0.27679569 0.80963963 0.069558777 0.79850835 0.28266507 0.79491287;
	setAttr ".uvst[0].uvsp[500:749]" 0.063040003 0.78291017 0.28865063 0.77909762
		 0.056479171 0.76746154 0.29468256 0.76343232 0.10040371 0.85262138 0.25365818 0.85005754
		 0.1058685 0.85855502 0.24839447 0.8561731 0.11070101 0.8639195 0.24374343 0.86169791
		 0.11617641 0.86897248 0.23843922 0.86693257 0.12133755 0.87357157 0.23343368 0.87170267
		 0.14415342 0.88069886 0.21086739 0.87958795 0.14183705 0.86725587 0.14385159 0.87458372
		 0.13792887 0.87572432 0.13638312 0.86964214 0.2109669 0.87346548 0.21273728 0.86607367
		 0.21826713 0.86827677 0.21692388 0.87440807 0.14019406 0.87967718 0.21479066 0.87843472
		 0.12972254 0.87007034 0.2249379 0.86848247 0.12504135 0.86725426 0.22952278 0.86551106
		 0.1202186 0.86256218 0.23418684 0.86065924 0.11611332 0.85680866 0.23809837 0.85477
		 0.11174123 0.85090125 0.24227087 0.84871763 0.10707201 0.84439123 0.24671982 0.84205252
		 0.1019472 0.83653414 0.25157845 0.83402467 0.096807554 0.82755393 0.25641358 0.82487297
		 0.091579095 0.81712639 0.26128793 0.81427079 0.085969716 0.80434912 0.26646239 0.80130613
		 0.08038111 0.78975958 0.27155304 0.78653002 0.074922957 0.77411318 0.27647543 0.7707023
		 0.070553146 0.75760764 0.28027886 0.75405347 0.13810764 0.85924381 0.2161987 0.85794055
		 0.13438962 0.85179788 0.21966673 0.85037327 0.13138765 0.86096781 0.22297181 0.85943913
		 0.12694316 0.8546477 0.2272035 0.85297251 0.12291841 0.84973407 0.23106204 0.8479256
		 0.13058084 0.84475434 0.22323839 0.84320462 0.11880229 0.84372872 0.23497511 0.84178376
		 0.12673856 0.83778882 0.22684552 0.83611244 0.11474462 0.83682895 0.23879947 0.83474946
		 0.1235175 0.83025366 0.22981204 0.82847095 0.11054416 0.82861507 0.24272163 0.82639587
		 0.12017991 0.82166988 0.23285888 0.81977659 0.10623115 0.81932294 0.24671949 0.81696028
		 0.11659805 0.81206238 0.23611428 0.81005001 0.10180768 0.80897945 0.25079137 0.80646944
		 0.11291601 0.80148971 0.23943706 0.79935533 0.096978948 0.7960431 0.25517929 0.79337233
		 0.10879977 0.7885803 0.24311312 0.78630948 0.091965273 0.78167486 0.25970155 0.77883726
		 0.10444817 0.77396405 0.24696364 0.77154917 0.086659864 0.76605231 0.26447004 0.76303858
		 0.099673018 0.75846207 0.25120425 0.75588924 0.081694327 0.75008917 0.26888496 0.74691159
		 0.094111532 0.74305093 0.25623089 0.74029362 0.84639931 0.31365204 0.84639931 0.30338475
		 0.85666668 0.30338475 0.85666668 0.31365204 0.84639931 0.29311806 0.85666668 0.29311806
		 0.61364996 0.91495746 0.6135323 0.91283578 0.61455339 0.91286165 0.61457783 0.91504842
		 0.61375815 0.91072291 0.61468911 0.91067958 0.84639931 0.32391936 0.85666668 0.32391936
		 0.84639931 0.28285009 0.85666668 0.28285009 0.6175102 0.92066467 0.61801487 0.92006654
		 0.61790442 0.90521961 0.61837792 0.90584302 0.85666668 0.33418605 0.84639931 0.33418605
		 0.85666668 0.2725834 0.84639931 0.2725834 0.62295985 0.92925203 0.62397403 0.92871958
		 0.62378514 0.89692181 0.6247707 0.89750493 0.85666668 0.34445336 0.84639931 0.34445336
		 0.85666668 0.2623167 0.84639931 0.2623167 0.62881511 0.93957609 0.63012737 0.93857223
		 0.63015944 0.88691002 0.6314187 0.88797939 0.85666668 0.35472071 0.84639931 0.35472071
		 0.85666668 0.25204939 0.84639931 0.25204939 0.63517177 0.94600153 0.63350445 0.94765502
		 0.63683599 0.88081706 0.63525492 0.87908077 0.61827672 0.91295671 0.84639931 0.364988
		 0.85666668 0.364988 0.84639931 0.2417821 0.85666668 0.2417821 0.85666668 0.37525532
		 0.84639931 0.37525532 0.85666668 0.23151477 0.84639931 0.23151477 0.85666668 0.38552201
		 0.84639931 0.38552201 0.85666668 0.22124743 0.84639931 0.22124743 0.85666668 0.3957887
		 0.84639931 0.3957887 0.85666668 0.21098076 0.84639931 0.21098076 0.85666668 0.40605664
		 0.84639931 0.40605664 0.85666668 0.20071346 0.84639931 0.20071346 0.85666668 0.41632333
		 0.84639931 0.41632333 0.85666668 0.19044614 0.84639931 0.19044614 0.84639931 0.42659065
		 0.85666668 0.42659065 0.84639931 0.18017945 0.85666668 0.18017945 0.85666668 0.436858
		 0.84639931 0.436858 0.85666668 0.1699115 0.84639931 0.1699115 0.84639931 0.44712466
		 0.85666668 0.44712466 0.84639931 0.15964481 0.85666668 0.15964481 0.85666668 0.45739198
		 0.84639931 0.45739198 0.85666668 0.14937812 0.84639931 0.14937812 0.89697278 0.14404474
		 0.89697278 0.16580534 0.88283193 0.16580534 0.88283193 0.14404474 0.92408562 0.42625067
		 0.92408562 0.4479214 0.90241402 0.4479214 0.90241402 0.42625067 0.88283193 0.18756561
		 0.89697278 0.18756561 0.90241402 0.40457866 0.92408562 0.40457866 0.89697278 0.20932588
		 0.88283193 0.20932588 0.90241402 0.38290647 0.92408562 0.38290647 0.89697278 0.231086
		 0.88283193 0.231086 0.90241402 0.36123586 0.92408562 0.36123586 0.89697278 0.25284648
		 0.88283193 0.25284648 0.90241402 0.3395637 0.92408562 0.3395637 0.89697278 0.27460659
		 0.88283193 0.27460659 0.90241402 0.31789169 0.92408562 0.31789169 0.89697278 0.29636779
		 0.88283259 0.29636779 0.90241402 0.29622093 0.92408562 0.29622093 0.89697278 0.31812808
		 0.88283259 0.31812808 0.90241337 0.27454892 0.92408562 0.27454892 0.89697278 0.33988822
		 0.88283259 0.33988822 0.90241402 0.25287813 0.92408562 0.25287732 0.89697278 0.36164865
		 0.88283259 0.36164865 0.92408562 0.2312061 0.90241402 0.2312061 0.89697278 0.38340876
		 0.88283259 0.38340876 0.92408562 0.20953409 0.90241337 0.20953409 0.89697278 0.40516901
		 0.88283259 0.40516901 0.92408562 0.18786253 0.90241337 0.18786253 0.89697278 0.42693025
		 0.88283259 0.42693025 0.92408496 0.16619052 0.90241337 0.16619115 0.88283259 0.44868994
		 0.89697278 0.44868994 0.90241337 0.14451914 0.92408496 0.14451914 0.62504214 0.91312939
		 0.62589836 0.92033923 0.62626511 0.90597278 0.62941325 0.92834365 0.63018405 0.89815807;
	setAttr ".uvst[0].uvsp[750:999]" 0.63322252 0.91333824 0.63370222 0.92061478
		 0.63407302 0.9060958 0.63586599 0.92797691 0.63660926 0.89885354 0.63392353 0.93655872
		 0.6351071 0.89018387 0.63910776 0.9351818 0.64021468 0.89182341 0.63856834 0.94385397
		 0.64011818 0.88313526 0.64288175 0.94194007 0.64432812 0.88526636 0.63767433 0.95425111
		 0.63977671 0.9524861 0.63975579 0.87270582 0.64176536 0.87457561 0.64297539 0.950342
		 0.64485043 0.87688041 0.64675182 0.94836712 0.64852136 0.87904525 0.64300597 0.95784956
		 0.64130747 0.95968539 0.64526421 0.86938417 0.64366162 0.86746395 0.64652389 0.96672231
		 0.64813823 0.96498662 0.64923036 0.8607024 0.65075374 0.86251813 0.65262735 0.97027087
		 0.6508956 0.97217429 0.65550697 0.85747004 0.65387458 0.85548037 0.65667939 0.97493124
		 0.65476573 0.97673202 0.65979159 0.85302216 0.65797192 0.85112637 0.66109771 0.97908163
		 0.65940475 0.98119426 0.66441584 0.84910262 0.66283274 0.84690636 0.66650963 0.98293155
		 0.6655041 0.98561543 0.67001688 0.84553373 0.66914999 0.84280223 0.6705333 0.98490113
		 0.67033309 0.98762214 0.6741358 0.84377241 0.67407507 0.8410446 0.6749019 0.98567086
		 0.67528504 0.98849094 0.67853832 0.84322661 0.67906481 0.8404296 0.6775887 0.98540235
		 0.67969865 0.98763758 0.68120784 0.84363174 0.68342912 0.84150702 0.67958552 0.98394054
		 0.68110269 0.98521793 0.68470794 0.84399521 0.68312746 0.84519351 0.68141627 0.98240143
		 0.68260777 0.98414671 0.68615633 0.84514195 0.68487734 0.84682405 0.68342113 0.98157066
		 0.68466461 0.98359621 0.68818253 0.84579659 0.6868372 0.84775603 0.68583375 0.98093265
		 0.686975 0.98320323 0.69046974 0.84630704 0.68921411 0.8485164 0.68866074 0.98016393
		 0.68950242 0.98275661 0.69297087 0.84688193 0.691998 0.84942806 0.69202715 0.97951072
		 0.69254851 0.98251188 0.69600052 0.84728175 0.69532663 0.85025245 0.6960541 0.97895432
		 0.69568455 0.98256159 0.6991353 0.84739196 0.6993199 0.85101318 0.70036995 0.97898513
		 0.70003754 0.9827891 0.70349389 0.84738684 0.70363206 0.85120291 0.70519298 0.97948325
		 0.70457762 0.98319525 0.70847398 0.85095179 0.70804894 0.84721291 0.71463352 0.98476231
		 0.71434152 0.98161662 0.71817136 0.84616125 0.71771967 0.84928781 0.72323483 0.98670864
		 0.72415042 0.98354 0.72686118 0.84465593 0.72761393 0.84786731 0.7362771 0.98583311
		 0.73562372 0.98979026 0.73984164 0.84619576 0.73939115 0.84221065 0.74932939 0.98726159
		 0.74829966 0.99226654 0.75294995 0.84543538 0.7521767 0.84038424 0.76339972 0.98666447
		 0.76273996 0.99170476 0.76697147 0.84674948 0.76656979 0.84168214 0.11103249 0.059822179
		 0.1028935 0.060252085 0.10402997 0.054182038 0.10830657 0.053107075 0.017133668 0.060269952
		 0.0089938156 0.059860758 0.011702713 0.053138588 0.015981667 0.054202951 0.11056694
		 0.050761737 0.11347306 0.053014524 0.006536033 0.053059287 0.0094367117 0.05079899
		 0.10033751 0.055822641 0.10059872 0.053410023 0.019678172 0.055834278 0.019410554
		 0.053422309 0.10944407 0.043547913 0.1134979 0.04248976 0.01054211 0.043581925 0.006485831
		 0.042534061 0.11139585 0.034526963 0.10670816 0.036551196 0.0085704066 0.034565624
		 0.013262503 0.036577921 0.10504839 0.045171537 0.014941048 0.045194641 0.10228402
		 0.038139533 0.017689176 0.038155813 0.10118969 0.046576515 0.018802386 0.046590209
		 0.097707435 0.039501265 0.022266909 0.039506774 0.097796604 0.047749937 0.022197921
		 0.047755729 0.093676269 0.040856041 0.026299052 0.040852882 0.095142052 0.049238279
		 0.024855647 0.049237669 0.090413965 0.04338865 0.029566441 0.043378077 0.75185126
		 0.97696155 0.76520622 0.97772044 0.76831943 0.85577404 0.75494295 0.8558504 0.75440025
		 0.96882653 0.76740676 0.96851689 0.77004731 0.86507779 0.75707364 0.86410511 0.10350739
		 0.028992301 0.10789676 0.026315814 0.016449403 0.029010996 0.012053888 0.026346095
		 0.09938167 0.023342352 0.10437088 0.020735314 0.020568088 0.023352358 0.015571512
		 0.020757545 0.098981708 0.031264756 0.020978685 0.031272762 0.094129778 0.034075726
		 0.02583272 0.034073357 0.089850463 0.036504105 0.030111676 0.036493555 0.087014921
		 0.039927401 0.032953456 0.039910436 0.756616 0.96199453 0.76941407 0.96180707 0.77170986
		 0.87188125 0.75893766 0.871041 0.095555887 0.026656499 0.024398882 0.026657969 0.090861246
		 0.030615747 0.029095717 0.030607782 0.086737119 0.033900511 0.033216506 0.03388511
		 0.095205948 0.019655701 0.099379659 0.015980987 0.024741981 0.019658949 0.020558782
		 0.015993495 0.089248098 0.015728248 0.092122354 0.011381796 0.030701241 0.015725836
		 0.027817588 0.011384211 0.08106558 0.012752287 0.082783096 0.0081753023 0.038888402
		 0.012748227 0.037163779 0.0081728864 0.073765613 0.011270765 0.074745849 0.0063384157
		 0.046190303 0.011269581 0.045204975 0.0063370783 0.066069961 0.010380587 0.066812947
		 0.0053817257 0.05388419 0.01037949 0.053137869 0.0053805858 0.059976153 0.010136997
		 0.059975453 0.0056589097 0.091730706 0.023435192 0.028222919 0.023431374 0.087800995
		 0.028046846 0.03215456 0.028036093 0.083774477 0.031782869 0.036174856 0.03176716
		 0.086056717 0.020575263 0.033899546 0.020568594 0.083269171 0.0252057 0.036689721
		 0.025197318 0.080052868 0.029713346 0.039904185 0.02971703 0.079551689 0.018110678
		 0.040407732 0.018105764 0.072919935 0.01647626 0.047040634 0.016476985 0.06601344
		 0.015339773 0.053944748 0.015339244 0.059976064 0.01479831 0.078233629 0.022703264
		 0.041726232 0.022697646 0.072373033 0.020924002 0.047591489 0.020927973 0.06585861
		 0.01971655 0.054107741 0.019718019 0.059970271 0.019505173 0.076028533 0.027832158
		 0.043926142 0.027821252 0.070762679 0.025954437 0.049193848 0.025972387 0.065602757
		 0.025051968 0.054350168 0.025076369 0.059988622 0.024832692 0.084388427 0.03788561
		 0.035569146 0.037864041 0.081777841 0.035883453 0.038166303 0.035855405 0.078063868
		 0.033757996 0.041851487 0.033702545 0.074299529 0.032184646 0.045645412 0.032241259;
	setAttr ".uvst[0].uvsp[1000:1249]" 0.069840722 0.030727372 0.050110795 0.030765202
		 0.065321796 0.029732216 0.054642625 0.029760478 0.059989937 0.029128741 0.7585243
		 0.95628613 0.77085054 0.95693415 0.77289563 0.87682128 0.76055235 0.87683934 0.76056284
		 0.95067811 0.77261847 0.95205635 0.77441221 0.88178295 0.76230222 0.88254428 0.7625246
		 0.94448394 0.77464241 0.94574505 0.77611178 0.88818926 0.76394504 0.88883048 0.76409537
		 0.93792665 0.77622449 0.93977934 0.77738726 0.89422804 0.76517951 0.89545941 0.7652871
		 0.93095589 0.77763492 0.93264985 0.77843201 0.90142018 0.76601416 0.90248173 0.76611686
		 0.92397934 0.77880204 0.92539859 0.77922767 0.90872133 0.76648664 0.90949154 0.76663941
		 0.91674405 0.7794373 0.91707075 0.74313945 0.85530239 0.74003547 0.97690696 0.73195344
		 0.85586417 0.72889215 0.97577477 0.72189611 0.85674626 0.71889311 0.97438073 0.7123642
		 0.8580156 0.70943844 0.97262681 0.7052384 0.85800862 0.70232147 0.97227013 0.69905585
		 0.85643375 0.69606686 0.97352761 0.69417638 0.85544485 0.69114304 0.97426617 0.69049907
		 0.85465127 0.68743002 0.97487128 0.68708527 0.8536973 0.68397224 0.97564971 0.68426031
		 0.85279775 0.68110496 0.97640407 0.68198156 0.85144192 0.67876029 0.97764182 0.68044853
		 0.85033149 0.67717224 0.97867256 0.67927504 0.84848785 0.67590618 0.98045403 0.67705071
		 0.84828293 0.67367446 0.98054522 0.67572963 0.84732836 0.67230654 0.98143083 0.67306751
		 0.84871352 0.66971833 0.97991198 0.66771448 0.85223347 0.66455179 0.97612321 0.66330767
		 0.85588491 0.66033739 0.97225189 0.65874028 0.86026418 0.65599912 0.96764547 0.65405852
		 0.86528581 0.6515798 0.96239108 0.64925438 0.87108785 0.64707792 0.95635146 0.6527167
		 0.87316924 0.65064204 0.95444965 0.65730911 0.86777705 0.65495294 0.96006918 0.66175908
		 0.86283475 0.65914524 0.96523184 0.66629857 0.85834599 0.66344959 0.96994662 0.67030126
		 0.85413241 0.66723239 0.9743588 0.6745227 0.85039824 0.6712575 0.97830337 0.64207786
		 0.9064576 0.64102614 0.91353738 0.64171523 0.92066199 0.64383548 0.89954305 0.64311808
		 0.92765701 0.64632761 0.89295334 0.64527035 0.93436515 0.64927882 0.8866536 0.64789653
		 0.94080746 0.65290189 0.88066733 0.65120959 0.94697088 0.65654242 0.87511414 0.65456182
		 0.95270252 0.66052747 0.86999857 0.65828037 0.95801485 0.66475588 0.86525232 0.66226155
		 0.9629705 0.66932225 0.86104244 0.66660714 0.96740812 0.67358351 0.85716885 0.67066491
		 0.97149378 0.67794925 0.85387945 0.67485714 0.97500169 0.64996833 0.90705162 0.64929074
		 0.9137485 0.64962566 0.92047101 0.65114737 0.90051097 0.65046954 0.92706317 0.65307212
		 0.89421082 0.65207028 0.93345374 0.65578556 0.88808227 0.65446794 0.93971264 0.65879756
		 0.88220775 0.65717608 0.94573337 0.66167879 0.87687325 0.65978152 0.95120788 0.66455567
		 0.87190092 0.66240096 0.95632023 0.66844136 0.8673231 0.66604739 0.96109051 0.67221433
		 0.86322343 0.66960663 0.96537721 0.67634171 0.85943651 0.67353547 0.96936983 0.68040687
		 0.85592717 0.67741621 0.97308224 0.68308848 0.85743558 0.68017131 0.97171247 0.68645322
		 0.85872483 0.68359751 0.97059649 0.69107032 0.85974371 0.68826038 0.9698146 0.67904466
		 0.86121386 0.6763255 0.96773273 0.68287903 0.8626526 0.68022823 0.96649152 0.688438
		 0.8639316 0.68584526 0.96549773 0.67590886 0.86496031 0.67338473 0.96383083 0.68029124
		 0.86662906 0.67784679 0.96238816 0.68676168 0.86832243 0.68439519 0.96102726 0.67293793
		 0.86909819 0.6706292 0.95954698 0.67824572 0.87087059 0.67602015 0.95804769 0.68567646
		 0.8727352 0.68353671 0.95656478 0.67033064 0.87360132 0.66825491 0.95491678 0.67715627
		 0.87536901 0.67516166 0.95349979 0.68493068 0.87750405 0.68303508 0.95176411 0.66825247
		 0.87853891 0.66643161 0.94987959 0.67573494 0.88041317 0.67399967 0.94838953 0.68389213
		 0.88284183 0.68227005 0.94638032 0.66597492 0.8839342 0.66443205 0.9443751 0.67392826
		 0.88590866 0.6724757 0.94280922 0.68250346 0.88856298 0.68117517 0.94059575 0.66368306
		 0.88959229 0.66243213 0.9386071 0.67214 0.89158136 0.67097926 0.93705255 0.6810354
		 0.89410853 0.6799919 0.93498242 0.66151291 0.89553642 0.66056776 0.93256032 0.67031175
		 0.89723331 0.66944152 0.93131477 0.67971385 0.8993724 0.67894059 0.92965794 0.65993243
		 0.90156186 0.65929675 0.92646199 0.66909844 0.90284562 0.66851676 0.92564762 0.67874265
		 0.90440673 0.67822766 0.92458034 0.65866864 0.90773308 0.65834957 0.92023426 0.6682502
		 0.90853101 0.66795945 0.91992629 0.67829072 0.90948743 0.67803591 0.91948336 0.65788162
		 0.91396779 0.66763461 0.91421664 0.67790979 0.91447884 0.69678426 0.86082107 0.69402194
		 0.9690302 0.69598186 0.86523694 0.6934458 0.96457887 0.69506299 0.8701129 0.69277686
		 0.95966262 0.69455355 0.87505978 0.6925208 0.95469606 0.69389385 0.88028687 0.69212842
		 0.94944227 0.6928916 0.88608646 0.69142348 0.94359893 0.69159842 0.89236611 0.69045228
		 0.93726158 0.69080484 0.89762872 0.68992805 0.93196529 0.68989009 0.90223473 0.68924987
		 0.92731839 0.68881375 0.90627605 0.68838108 0.92322761 0.68836057 0.91056627 0.68814725
		 0.91891974 0.68813694 0.9147402 0.70501417 0.86205018 0.70230377 0.96822268 0.70517164
		 0.86626482 0.70267624 0.96402156 0.70516777 0.87112951 0.70292062 0.95916283 0.70510924
		 0.87664264 0.70314342 0.95365399 0.70467067 0.88309151 0.70303458 0.947191 0.70369488
		 0.89050108 0.70243788 0.93974155 0.70337641 0.89853776 0.70252967 0.93169898 0.69756824
		 0.90169656 0.69689041 0.92824793 0.7005794 0.90603828 0.70011908 0.92406535 0.7006014
		 0.90842998 0.70026302 0.92167795 0.69719082 0.91156828 0.69701731 0.91836989 0.70019567
		 0.915048 0.71160489 0.96841174 0.71431279 0.86233556 0.72161335 0.96856576 0.72431594
		 0.86269265;
	setAttr ".uvst[0].uvsp[1250:1316]" 0.7321943 0.96868014 0.73488885 0.86311811
		 0.74311358 0.96920395 0.74582088 0.86315221 0.712758 0.96341729 0.71520966 0.86738241
		 0.72347528 0.9623732 0.7258594 0.86897212 0.73496437 0.96049482 0.73723805 0.87143403
		 0.74560916 0.96210521 0.74795121 0.8703692 0.7476933 0.95595902 0.74971849 0.8766135
		 0.74951518 0.95011532 0.75124019 0.88254267 0.75103056 0.94382501 0.75243253 0.88890219
		 0.75251281 0.93704289 0.7535668 0.895751 0.75376409 0.93010658 0.75446266 0.90274209
		 0.75461257 0.9233017 0.75496286 0.90958148 0.75510311 0.91644961 0.73697543 0.95526111
		 0.73897904 0.87676358 0.73878932 0.94899875 0.7404716 0.88311058 0.73978722 0.94305068
		 0.74116439 0.88910174 0.74118447 0.93627268 0.74221402 0.89594239 0.74215633 0.92961317
		 0.74284482 0.90264255 0.7432602 0.92284095 0.74360168 0.90946221 0.74376184 0.91616011
		 0.72506928 0.95688099 0.72717148 0.87453842 0.72629553 0.95067751 0.72807944 0.88079631
		 0.72725791 0.94358987 0.72867882 0.88792396 0.72861332 0.93656325 0.72967404 0.89501035
		 0.72961468 0.93021852 0.73035038 0.901398 0.73076826 0.92294139 0.73113108 0.90872467
		 0.73139697 0.9158445 0.71361321 0.95813739 0.71579427 0.87269908 0.71440887 0.95202327
		 0.71627718 0.87884605 0.71500289 0.94508797 0.71651644 0.88580251 0.71581292 0.93716979
		 0.71692109 0.89375168 0.71670324 0.93064189 0.71747738 0.90031654 0.71823728 0.92316192
		 0.71862763 0.90786511 0.7189703 0.91552705 0.70682335 0.90740806 0.70642501 0.92301589
		 0.70695394 0.9152205;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 1149 ".vt";
	setAttr ".vt[0:165]"  0.41876426 195.76657104 9.35451412 0.97062254 198.13572693 8.27662373
		 3.5802505e-13 197.69413757 8.30764961 3.4979983e-13 195.70729065 9.34845924 -0.97062254 198.13572693 8.27662373
		 -0.41876426 195.76657104 9.35451412 -0.72258806 196.95510864 8.74833584 2.3286595e-09 196.4793396 9.047944069
		 0.72258812 196.95510864 8.74833584 1.38248396 196.48377991 8.90266323 1.89451122 197.65132141 8.14608955
		 2.15284252 198.45617676 7.79336023 -1.38248396 196.48377991 8.90266323 -1.89451122 197.65132141 8.14608955
		 -2.15284252 198.45617676 7.79336023 2.70301032 197.030380249 8.075541496 3.18992186 197.89906311 7.5956645
		 -3.59825611 198.66856384 6.96496773 -3.18992186 197.89906311 7.5956645 -2.70301032 197.030380249 8.075541496
		 3.59825611 198.66856384 6.96496773 4.43016005 197.36817932 7.33305502 4.55070305 197.90296936 6.95446396
		 -4.74024487 198.51335144 6.25785828 -4.55070305 197.90296936 6.95446396 -4.43016005 197.36817932 7.33305502
		 4.74024487 198.51335144 6.25785828 5.41669655 196.98365784 6.7945013 5.54349375 197.47059631 6.30104065
		 -5.80317593 198.058822632 5.60977316 -5.54349375 197.47059631 6.30104065 -5.41669655 196.98365784 6.7945013
		 5.80317593 198.058822632 5.60977316 6.085074902 196.35150146 6.3034234 6.21858454 196.84402466 5.68866825
		 -6.62475443 197.37367249 5.086671352 -6.21858454 196.84402466 5.68866825 -6.085074902 196.35150146 6.3034234
		 6.62475443 197.37367249 5.086671352 6.57654667 195.72373962 5.91417742 6.7567997 196.15155029 5.23067474
		 -7.22591782 196.54779053 4.64107656 -6.7567997 196.15155029 5.23067474 -6.57654667 195.72373962 5.91417742
		 7.22591782 196.54779053 4.64107656 6.99542809 194.68830872 5.42487526 7.14773941 195.076919556 4.71242476
		 -7.57718897 195.57675171 4.25263786 -7.14773941 195.076919556 4.71242476 -6.99542809 194.68830872 5.42487526
		 7.57718897 195.57675171 4.25263786 7.13796711 193.75593567 5.0691185 7.31530571 194.17407227 4.33096075
		 -7.76712751 194.63801575 3.88726783 -7.31530571 194.17407227 4.33096075 -7.13796711 193.75593567 5.0691185
		 7.76712751 194.63801575 3.88726783 7.25871468 192.91712952 4.75826406 7.37883472 193.2696991 4.03046751
		 -7.87955093 193.62988281 3.55907512 -7.37883472 193.2696991 4.03046751 -7.25871468 192.91712952 4.75826406
		 7.87955093 193.62988281 3.55907512 7.28332138 192.01725769 4.4059844 7.45690775 192.37257385 3.69635367
		 -7.98927927 192.72279358 3.21162748 -7.45690775 192.37257385 3.69635367 -7.28332138 192.01725769 4.4059844
		 7.98927927 192.72279358 3.21162748 7.4877696 191.073318481 3.92229366 7.65913582 191.52929688 3.33410072
		 -8.065016747 191.88244629 2.85372734 -7.65913582 191.52929688 3.33410072 -7.4877696 191.073318481 3.92229366
		 8.065016747 191.88244629 2.85372734 7.60534239 190.38273621 3.40589619 7.82522583 190.80500793 2.90121031
		 -8.14615345 191.11613464 2.49098349 -7.82522583 190.80500793 2.90121031 -7.60534239 190.38273621 3.40589619
		 8.14615345 191.11613464 2.49098349 7.82561398 190.23269653 2.28795433 8.20133495 190.44830322 2.035548925
		 -8.20133495 190.44830322 2.035548925 -7.82561398 190.23269653 2.28795433 7.72421455 189.86192322 2.62921429
		 -7.72421455 189.86192322 2.62921429 7.70065928 189.55851746 1.91899812 7.72134304 189.79803467 1.61368275
		 -7.72134304 189.79803467 1.61368275 -7.70065928 189.55851746 1.91899812 8.036036491 189.99769592 1.46378064
		 -8.036036491 189.99769592 1.46378064 1.049653053 199.16638184 6.89450264 4.6569752e-09 198.63500977 7.15033054
		 -1.049653053 199.16638184 6.89450264 2.35007739 199.42774963 6.23427391 -2.35007739 199.42774963 6.23427391
		 3.62269306 199.36503601 5.58427191 -3.62269235 199.36503601 5.58427191 4.77975225 199.034713745 4.99850321
		 -4.77975225 199.034713745 4.99850321 5.83028316 198.45269775 4.53917646 -5.83028316 198.45269775 4.53917646
		 6.65175295 197.73783875 4.062236786 -6.65175295 197.73783875 4.062236786 7.28541517 196.89050293 3.64856553
		 -7.28541517 196.89050293 3.64856553 7.68360901 195.92059326 3.30209923 -7.68360901 195.92059326 3.30209923
		 7.86705351 194.92858887 2.95030308 -7.86705351 194.92858887 2.95030308 7.97479296 193.95098877 2.63101864
		 -7.97479296 193.95098877 2.63101864 8.063849449 193.033309937 2.32992816 -8.063849449 193.033309937 2.32992816
		 8.13701153 192.18661499 2.051250696 -8.13701153 192.18661499 2.051250696 8.25810146 191.43254089 1.78680408
		 -8.25810146 191.43254089 1.78680408 8.28798485 190.74975586 1.49097896 -8.28798485 190.74975586 1.49097896
		 8.17385006 190.2010498 1.25477564 -8.17385006 190.2010498 1.25477564 8.47372055 190.24447632 0.212914
		 8.64601612 190.89584351 0.31754941 -8.64601612 190.89584351 0.31754941 -8.47372055 190.24447632 0.212914
		 8.51415348 190.069259644 -0.21008787 8.7086668 190.74804688 -0.27908444 -8.7086668 190.74804688 -0.27908444
		 -8.51415348 190.069259644 -0.21008787 8.69908333 191.64364624 0.43452713 -8.69908333 191.64364624 0.43452713
		 8.76300907 191.57209778 -0.35462442 -8.76300907 191.57209778 -0.35462442 8.72927856 192.51072693 0.51649308
		 -8.72927856 192.51072693 0.51649308 8.70995712 193.44895935 0.61174917 -8.70995712 193.44895935 0.61174917
		 8.62889671 194.4372406 0.7362687 -8.62889671 194.4372406 0.7362687 8.48776913 195.47071838 0.90157032
		 -8.48776913 195.47071838 0.90157032 8.2585783 196.57543945 1.088938236 -8.2585783 196.57543945 1.088938236
		 7.81613302 197.690979 1.31077373 -7.81613302 197.690979 1.31077373 7.13049126 198.69068909 1.60045958
		 -7.13049126 198.69068909 1.60045958 6.2742939 199.5818634 1.92440784 -6.2742939 199.5818634 1.92440784
		 5.15898371 200.31054688 2.23956966 -5.15898371 200.31054688 2.23956966 3.80076456 200.67738342 2.84165001
		 -3.80076456 200.67738342 2.84165001 -2.48460507 200.75180054 3.21804428 2.48460507 200.75180054 3.21804428
		 1.069806814 200.57470703 3.79535437 4.6569806e-09 200.028244019 4.10729551 -1.069806814 200.57470703 3.79535437
		 -8.31906223 190.32180786 0.62016296 -8.20341682 190.93981934 0.7723003 -8.14419174 191.61335754 0.94492435
		 -8.11064339 192.39344788 1.13035631 -8.13889503 193.26994324 1.36645091;
	setAttr ".vt[166:331]" -8.1321106 194.21235657 1.62860012 -8.041624069 195.20715332 1.90042841
		 -7.87102509 196.25106812 2.19884062 -7.47928429 197.29603577 2.5016067 -6.86434937 198.21086121 2.89327145
		 -5.98053885 198.93292236 3.26725101 -5.048259258 199.50598145 3.87226152 -3.71867752 200.0030975342 4.49666643
		 -2.40863991 200.029190063 5.22050047 -1.022684693 199.81199646 5.75299883 4.656977e-09 199.28009033 5.98658466
		 1.022684693 199.81199646 5.75299883 2.40863991 200.029190063 5.22050047 3.71867752 200.0030975342 4.49666643
		 5.048259258 199.50598145 3.87226152 5.98053885 198.93292236 3.26725101 6.86434937 198.21086121 2.89327145
		 7.47928429 197.29603577 2.5016067 7.87102509 196.25106812 2.19884062 8.041624069 195.20715332 1.90042841
		 8.1321106 194.21235657 1.62860012 8.13889503 193.26994324 1.36645091 8.11064339 192.39344788 1.13035631
		 8.14419174 191.61335754 0.94492435 8.20341682 190.93981934 0.7723003 8.31906223 190.32180786 0.62016296
		 8.25143337 190.27720642 0.87281644 -8.25143337 190.27720642 0.87281644 8.73739624 192.48622131 -0.407157
		 -8.73739624 192.48622131 -0.407157 8.67347145 193.46037292 -0.41197723 -8.67347145 193.46037292 -0.41197723
		 8.54335976 194.47186279 -0.3571004 -8.54335976 194.47186279 -0.3571004 8.33433056 195.51974487 -0.24958193
		 -8.33433056 195.51974487 -0.24958193 8.032402992 196.610672 -0.082048096 -8.032402992 196.610672 -0.082048096
		 7.54115629 197.68327332 0.12746769 -7.54115629 197.68327332 0.12746769 6.86104584 198.68728638 0.36175162
		 -6.86104584 198.68728638 0.36175162 6.08499527 199.67778015 0.61142606 -6.08499527 199.67778015 0.61142606
		 5.13284349 200.63720703 0.83880717 -5.13284349 200.63720703 0.83880717 3.82824659 201.18847656 1.20815229
		 -3.82824659 201.18847656 1.20815229 2.4918499 201.32936096 1.5896461 -2.4918499 201.32936096 1.5896461
		 1.16512513 201.12150574 2.20352936 -1.16512513 201.12150574 2.20352936 3.6876028e-13 200.44636536 2.79092503
		 1.18170035 201.2024231 0.61108691 1.1645229e-09 200.73027039 1.21501327 -1.18170035 201.2024231 0.61108691
		 2.48975253 201.1831665 0.1538344 -2.48975253 201.1831665 0.1538344 8.39224911 189.4402771 -0.6120075
		 8.71838951 190.34674072 -0.92101359 -8.71838951 190.34674072 -0.92101359 -8.39224911 189.4402771 -0.6120075
		 8.9707222 191.38931274 -1.093578696 -8.9707222 191.38931274 -1.093578696 9.12367535 192.43296814 -1.27107489
		 -9.12367535 192.43296814 -1.27107489 9.0756073 193.51252747 -1.36059403 -9.0756073 193.51252747 -1.36059403
		 8.94312286 194.59002686 -1.36755943 -8.94312286 194.59002686 -1.36755943 8.68777752 195.69094849 -1.3095454
		 -8.68777752 195.69094849 -1.3095454 8.34329796 196.82173157 -1.164891 -8.34329796 196.82173157 -1.164891
		 7.77378416 197.95532227 -0.99509698 -7.77378416 197.95532227 -0.99509698 6.94283438 198.92803955 -0.81878567
		 -6.94283438 198.92803955 -0.81878567 5.93888092 199.71955872 -0.63423234 -5.93888092 199.71955872 -0.63423234
		 4.84852695 200.40007019 -0.45036384 -4.84852695 200.40007019 -0.45036384 3.67380857 200.9725647 -0.30243996
		 -3.67380857 200.9725647 -0.30243996 8.31776524 188.72808838 -0.77801603 9.079338074 189.17451477 -1.56847906
		 -9.079338074 189.17451477 -1.56847906 -8.31776524 188.72808838 -0.77801603 8.38177586 187.39271545 -0.83472866
		 9.17928791 187.5553894 -1.63211536 -9.17928791 187.5553894 -1.63211536 -8.38177586 187.39271545 -0.83472866
		 8.48648834 186.055908203 -0.56389999 9.28465176 185.93876648 -1.29954922 -9.28465176 185.93876648 -1.29954922
		 -8.48648834 186.055908203 -0.56389999 8.31582928 183.5337677 0.16019131 9.26753426 183.054840088 -0.75186688
		 -9.26753426 183.054840088 -0.75186688 -8.31582928 183.5337677 0.16019191 8.12206936 179.69152832 1.23929036
		 9.10569 178.59951782 0.20337252 -9.10569 178.59951782 0.20337252 -8.12207031 179.69152832 1.23929155
		 8.66253948 176.23806763 0.89305758 7.62927866 176.3895874 1.96080565 -7.62927866 176.3895874 1.96080542
		 -8.66253948 176.23806763 0.89305758 8.916996 192.2759552 -2.36758685 8.99657917 190.85522461 -2.11846972
		 -8.99657917 190.85522461 -2.11846972 -8.916996 192.2759552 -2.36758685 8.83068943 193.40428162 -2.49797511
		 -8.83068943 193.40428162 -2.49797511 8.71119213 194.47265625 -2.53860998 -8.71119213 194.47265625 -2.53860998
		 9.61911583 187.69013977 -2.92352152 9.53638172 189.21817017 -3.037767649 -9.53638172 189.21817017 -3.037767649
		 -9.61911583 187.69013977 -2.92352152 9.48799706 190.94371033 -3.15992665 -9.48799706 190.94371033 -3.15992665
		 9.72370243 185.63186646 -2.64549446 -9.72370243 185.63186646 -2.64549446 9.71199322 182.30517578 -2.16956758
		 -9.71199322 182.30517578 -2.16956758 9.71399212 178.19197083 -1.43879604 -9.71399212 178.19197083 -1.43879604
		 9.40336132 175.92373657 -1.035485506 -9.40336132 175.92373657 -1.035485506 9.32073498 192.33584595 -3.3078177
		 -9.32073498 192.33584595 -3.3078177 9.12262154 193.48399353 -3.40905881 -9.12262154 193.48399353 -3.40905881
		 8.86642838 194.62034607 -3.43547416 -8.86642838 194.62034607 -3.43547416 8.50614166 195.63778687 -2.52618885
		 -8.50614166 195.63778687 -2.52618885 8.19125462 196.74986267 -2.38300776 -8.19125462 196.74986267 -2.38300776
		 7.67958117 198.0809021 -2.24340606 -7.67958117 198.0809021 -2.24340606 6.96867847 199.17895508 -2.036315441
		 -6.96867847 199.17895508 -2.036315441 6.059093952 200.094284058 -1.80031192 -6.059093952 200.094284058 -1.80031192
		 4.9525733 200.82661438 -1.64251697 -4.9525733 200.82661438 -1.64251697 3.67253041 201.27088928 -1.4106369
		 -3.67253041 201.27088928 -1.4106369 2.37408352 201.45808411 -1.0044286251 -2.37408352 201.45808411 -1.0044286251
		 1.18197942 201.44873047 -0.59535521 -1.18197942 201.44873047 -0.59535521 5.824472e-10 200.97027588 0.05387618
		 8.54183102 195.7512207 -3.36623502 -8.54183102 195.7512207 -3.36623502 8.11819935 196.84336853 -3.26516366
		 -8.11819935 196.84336853 -3.26516366 7.50545692 197.92225647 -3.17688012 -7.50545692 197.92225647 -3.17688012
		 6.63196468 198.97721863 -3.068773031 -6.63196468 198.97721863 -3.068773031 5.72744465 199.87138367 -2.94866562
		 -5.72744465 199.87138367 -2.94866562 4.75378227 200.67494202 -2.89557266;
	setAttr ".vt[332:497]" -4.75378227 200.67494202 -2.89557266 3.51019359 201.20402527 -2.73059559
		 -3.51019359 201.20402527 -2.73059559 1.14745069 201.43748474 -2.045645475 1.4588969e-10 201.032852173 -1.5869391
		 -1.14745069 201.43748474 -2.045645475 2.30792689 201.4206543 -2.41403031 -2.30792689 201.4206543 -2.41403031
		 1.063439965 201.13615417 -3.59448671 4.9171426e-12 200.88879395 -3.15142465 -1.063439965 201.13615417 -3.59448671
		 1.088088989 200.70439148 -5.21056318 3.6765765e-13 200.47906494 -4.88550329 -1.088088989 200.70439148 -5.21056318
		 1.059327483 200.081008911 -6.87214756 3.6526305e-13 199.98065186 -6.67477989 -1.059327483 200.081008911 -6.87214756
		 1.11451507 199.062362671 -8.93463326 3.608449e-13 199.019348145 -8.88439274 -1.11451507 199.062362671 -8.93463326
		 1.19404352 197.75617981 -10.2178421 3.5538036e-13 197.77828979 -10.25558853 -1.19404352 197.75617981 -10.2178421
		 1.2691263 196.266922 -11.20361519 3.4876456e-13 196.24812317 -11.19337082 -1.2691263 196.266922 -11.20361519
		 1.4129051 194.7116394 -11.82476711 2.6156577e-12 194.65011597 -11.76783657 -1.4129051 194.7116394 -11.82476711
		 1.50015008 193.11322021 -12.24334621 1.8524956e-11 193.042953491 -12.19591045 -1.50015008 193.11322021 -12.24334621
		 1.6782186 189.8266449 -12.59992313 5.4891036e-11 189.81356812 -12.5893755 -1.6782186 189.8266449 -12.59992313
		 1.73552728 186.10780334 -12.27275944 -5.8177069e-10 186.13801575 -12.20136356 -1.73552728 186.10780334 -12.27275944
		 1.70122647 180.78811646 -11.53970051 -2.2896245e-08 180.80432129 -11.4094038 -1.70122647 180.78811646 -11.53970051
		 1.65037584 177.41546631 -11.075805664 -1.1968682e-08 177.41213989 -10.97711945 -1.65037584 177.41546631 -11.075805664
		 1.44283676 174.78746033 -10.090425491 3.6382368e-09 174.77326965 -10.053836823 -1.44283676 174.78746033 -10.090425491
		 2.30263233 201.12547302 -3.89852142 -2.30263233 201.12547302 -3.89852142 2.2379837 200.72525024 -5.43812227
		 -2.2379837 200.72525024 -5.43812227 2.23512244 200.10861206 -7.028855801 -2.23512244 200.10861206 -7.028855801
		 2.31722808 199.036605835 -8.85368156 -2.31722808 199.036605835 -8.85368156 2.49846601 197.63279724 -9.9914732
		 -2.49846601 197.63279724 -9.9914732 2.71446276 196.17456055 -10.92166138 -2.71446276 196.17456055 -10.92166138
		 2.94974375 194.65853882 -11.52187252 -2.94974375 194.65853882 -11.52187252 3.13301277 193.11123657 -11.93649197
		 -3.13301277 193.11123657 -11.93649197 3.38239288 189.88116455 -12.22420979 -3.38239288 189.88116455 -12.22420979
		 3.48199391 186.18530273 -11.98266888 -3.48199391 186.18530273 -11.98266888 3.4594841 180.84893799 -11.34505939
		 -3.4594841 180.84893799 -11.34505939 3.40060711 177.45271301 -10.83532524 -3.40060711 177.45271301 -10.83532524
		 3.11438537 174.86021423 -9.82980061 -3.11438537 174.86021423 -9.82980061 3.43048644 200.90454102 -4.051381111
		 -3.43048644 200.90454102 -4.051381111 4.59993696 200.3344574 -4.22973537 -4.59993696 200.3344574 -4.22973537
		 3.40779066 200.49951172 -5.70810318 -3.40779066 200.49951172 -5.70810318 4.65272045 200.082809448 -5.74058056
		 -4.65272045 200.082809448 -5.74058056 3.49286723 199.95306396 -7.17692804 -3.49286723 199.95306396 -7.17692804
		 4.68759441 199.40809631 -6.95007372 -4.68759441 199.40809631 -6.95007372 3.67557764 198.84455872 -8.60974407
		 -3.67557764 198.84455872 -8.60974407 4.92222881 198.42115784 -8.056247711 -4.92222881 198.42115784 -8.056247711
		 3.95598698 197.49104309 -9.687006 -3.95598698 197.49104309 -9.687006 5.221138 197.15455627 -8.9723587
		 -5.221138 197.15455627 -8.9723587 4.21408987 195.9874115 -10.461483 -4.21408987 195.9874115 -10.461483
		 5.60446215 195.86106873 -9.65962982 -5.60446215 195.86106873 -9.65962982 4.55319595 194.53659058 -10.96858978
		 -4.55319595 194.53659058 -10.96858978 5.92051983 194.47918701 -10.038661957 -5.92051983 194.47918701 -10.038661957
		 4.76356363 193.064941406 -11.22979832 -4.76356363 193.064941406 -11.22979832 6.255723 193.096313477 -10.32346344
		 -6.255723 193.096313477 -10.32346344 5.03267622 189.96289063 -11.4753046 -5.03267622 189.96289063 -11.4753046
		 6.68226099 190.11166382 -10.65662766 -6.68226099 190.11166382 -10.65662766 5.21591997 186.38301086 -11.44874859
		 -5.21591997 186.38301086 -11.44874859 6.92490053 186.60002136 -10.65302086 -6.92490053 186.60002136 -10.65302086
		 5.26436806 180.89343262 -10.93496513 -5.26436806 180.89343262 -10.93496513 7.041615486 181.0032806396 -10.18566132
		 -7.041615486 181.0032806396 -10.18566132 5.231215 177.44465637 -10.42108345 -5.231215 177.44465637 -10.42108345
		 7.072978973 177.52520752 -9.59171391 -7.072978973 177.52520752 -9.59171391 4.79768944 174.94094849 -9.32047558
		 -4.79768944 174.94094849 -9.32047558 6.6959033 175.079666138 -8.40937996 -6.6959033 175.079666138 -8.40937996
		 5.585114 199.64154053 -4.36899328 -5.585114 199.64154053 -4.36899328 6.50940704 198.78677368 -4.46460056
		 -6.50940704 198.78677368 -4.46460056 7.3029809 197.79414368 -4.59816265 -7.3029809 197.79414368 -4.59816265
		 9.91483498 187.64741516 -4.51357412 9.74934292 189.26269531 -4.67703485 -9.74934292 189.26269531 -4.67703485
		 -9.91483498 187.64741516 -4.51357412 9.55416489 190.85743713 -4.78636885 -9.55416489 190.85743713 -4.78636885
		 10.17207146 185.34257507 -4.18865204 -10.17207146 185.34257507 -4.18865204 10.20339298 181.83729553 -3.72401714
		 -10.20339298 181.83728027 -3.72401714 10.12796497 178.099029541 -3.1202395 -10.12796593 178.099029541 -3.1202395
		 9.53874969 175.66615295 -2.67644167 -9.53874969 175.66615295 -2.67644167 9.29673862 192.23652649 -4.87080145
		 -9.29673862 192.23652649 -4.87080145 9.017144203 193.43678284 -4.91334581 -9.017144203 193.43678284 -4.91334581
		 8.77310562 194.52876282 -4.87463903 -8.77310562 194.52876282 -4.87463903 8.41213131 195.62882996 -4.84139109
		 -8.41213131 195.62882996 -4.84139109 7.98296547 196.60282898 -4.74398899 -7.98296547 196.60282898 -4.74398899
		 5.41848564 199.55134583 -5.52594805 -5.41848564 199.55134583 -5.52594805 5.39993382 198.93830872 -6.4558363
		 6.21228647 198.54119873 -5.87446785 6.38197851 197.80633545 -6.6197958 5.76047373 198.11036682 -7.42900038
		 -5.76047373 198.11036682 -7.42900038 -6.38197851 197.80633545 -6.6197958 -6.21228647 198.54119873 -5.87446785
		 -5.39993382 198.93830872 -6.4558363 5.94220352 199.10067749 -5.42775965;
	setAttr ".vt[498:663]" -5.94220352 199.10067749 -5.42775965 7.17982674 197.21281433 -5.9997921
		 -7.17982674 197.21281433 -5.9997921 7.668262 196.45777893 -5.93409443 -7.668262 196.45777893 -5.93409443
		 8.081244469 195.46737671 -6.02306366 -8.081244469 195.46737671 -6.02306366 8.38380718 194.41270447 -6.22520542
		 -8.38380718 194.41270447 -6.22520542 8.68902779 193.2911377 -6.32962608 -8.68902779 193.2911377 -6.32962608
		 9.014234543 192.069274902 -6.37569332 -9.014234543 192.069274902 -6.37569332 9.34678268 190.65022278 -6.38341141
		 -9.34678268 190.65022278 -6.38341141 9.61835766 189.10731506 -6.33401012 -9.61835766 189.10731506 -6.33401012
		 9.86675549 187.37232971 -6.18960381 -9.86675549 187.37232971 -6.18960381 10.12477875 185.058456421 -5.91771126
		 -10.12477875 185.058456421 -5.91771126 10.21825981 181.48814392 -5.51349497 -10.21825981 181.48814392 -5.51349497
		 10.054973602 177.83886719 -4.95324659 -10.054973602 177.83886719 -4.95324659 9.31959057 175.49557495 -4.555439
		 -9.31959057 175.49557495 -4.555439 6.23540735 196.88047791 -8.15799141 -6.23540735 196.88047791 -8.15799141
		 6.65245104 195.62208557 -8.63057327 -6.65245104 195.62208557 -8.63057327 6.97396326 196.42819214 -7.30670404
		 -6.97396326 196.42819214 -7.30670404 7.48071623 195.30041504 -7.603971 -7.48071623 195.30041504 -7.603971
		 7.84787083 194.30731201 -7.67103815 -7.84787083 194.30731201 -7.67103815 6.9847064 194.32113647 -8.85958672
		 -6.9847064 194.32113647 -8.85958672 8.21507549 193.16015625 -7.76750231 -8.21507549 193.16015625 -7.76750231
		 7.37103415 193.048095703 -9.035075188 -7.37103415 193.048095703 -9.035075188 -6.49848843 191.6711731 -10.54635048
		 -4.89806223 191.55880737 -11.38497448 -3.26453424 191.52880859 -12.15372372 -1.59384024 191.50509644 -12.5090971
		 1.8518204e-11 191.45571899 -12.48628712 1.59384024 191.50509644 -12.5090971 3.26453424 191.52880859 -12.15372372
		 4.89806223 191.55880737 -11.38497448 6.49848843 191.6711731 -10.54635048 -6.8229804 188.41395569 -10.68924332
		 -5.15024185 188.23513794 -11.50236225 -3.45926332 188.11358643 -12.17158985 -1.71584642 188.050552368 -12.51990414
		 3.0044717e-10 188.047241211 -12.48974514 1.71584642 188.050552368 -12.51990414 3.45926332 188.11358643 -12.17158985
		 5.15024185 188.23513794 -11.50236225 6.8229804 188.41395569 -10.68924332 8.49910164 191.88427734 -7.84130526
		 -8.49910164 191.88427734 -7.84130526 7.64530945 191.73065186 -9.20690155 -7.64530945 191.73065186 -9.20690155
		 8.78784943 190.4342041 -7.90726709 -8.78784943 190.4342041 -7.90726709 7.92146873 190.25692749 -9.35234928
		 -7.92146873 190.25692749 -9.35234928 9.10755444 188.85939026 -7.93346071 -9.10755444 188.85939026 -7.93346071
		 8.18359375 188.62689209 -9.42112064 -8.18359375 188.62689209 -9.42112064 9.39550495 187.13464355 -7.8638463
		 -9.39550495 187.13464355 -7.8638463 8.3739109 186.85148621 -9.39626026 -8.3739109 186.85148621 -9.39626026
		 -6.98058319 184.19116211 -10.50405312 -5.24663925 183.99780273 -11.25315094 -3.47622561 183.81576538 -11.67899036
		 -1.72646677 183.71199036 -11.91255474 -1.2804254e-08 183.70605469 -11.78408527 1.72646677 183.71199036 -11.91255474
		 3.47622561 183.81576538 -11.67899036 5.24663925 183.99780273 -11.25315094 6.98058319 184.19116211 -10.50405312
		 9.54926586 184.76747131 -7.6648612 -9.54926586 184.76747131 -7.6648612 8.4956913 184.4790802 -9.26719284
		 -8.4956913 184.4790802 -9.26719284 9.53591442 181.33560181 -7.2662158 -9.53591442 181.33560181 -7.2662158
		 8.5058279 181.15979004 -8.89440918 -8.5058279 181.15979004 -8.89440918 9.55133343 177.60942078 -6.64835739
		 -9.55133343 177.60942078 -6.64835739 8.5626049 177.59080505 -8.26777363 -8.5626049 177.59080505 -8.26777363
		 8.90271378 175.2454071 -5.89606094 -8.90271378 175.2454071 -5.89606094 8.0651474 175.15641785 -7.15542841
		 -8.065146446 175.15641785 -7.15542841 2.3286557e-09 195.62055969 9.15778732 0.396092 195.6448822 9.14053249
		 -0.396092 195.6448822 9.14053249 2.3286568e-09 195.81681824 9.094269753 0.39319929 195.80586243 9.053871155
		 -0.39319929 195.80586243 9.053871155 1.31297636 196.24816895 8.71647263 -1.31297636 196.24816895 8.71647263
		 1.20463097 196.35272217 8.67411613 -1.20463085 196.35272217 8.67411613 2.59476423 196.74351501 7.98401356
		 -2.59476423 196.74351501 7.98401356 2.53074646 196.95079041 7.88557482 -2.53074646 196.95079041 7.88557482
		 4.048993111 196.77305603 7.21003199 -4.048993111 196.77305603 7.21003199 3.96361637 197.012313843 6.99901056
		 -3.96361637 197.012313843 6.99901056 5.058589935 196.42730713 6.64994049 -5.058589935 196.42730713 6.64994049
		 5.012586594 196.78495789 6.34504795 -5.012586594 196.78495789 6.34504795 4.6569664e-09 196.50341797 8.77063465
		 5.74803877 195.92225647 6.19311762 -5.74803877 195.92225647 6.19311762 6.17757463 195.36054993 5.83726072
		 -6.17757463 195.36054993 5.83726072 6.60842896 194.44316101 5.38924599 -6.60842896 194.44316101 5.38924599
		 6.80938101 193.60528564 5.066603661 -6.80938101 193.60528564 5.066603661 6.83621788 192.80429077 4.80372477
		 -6.83621788 192.80429077 4.80372477 6.85526466 191.91111755 4.45204782 -6.85526466 191.91111755 4.45204782
		 6.94653845 190.86993408 3.91686249 -6.94653845 190.86993408 3.91686249 7.016949177 190.22172546 3.36818433
		 -7.016949177 190.22172546 3.36818433 7.10256481 189.7142334 2.69848108 -7.10256481 189.7142334 2.69848108
		 7.39463711 189.52151489 1.98460591 -7.39463711 189.52151489 1.98460591 7.47419357 189.88066101 1.56983709
		 -7.47419357 189.88066101 1.56983709 7.48642015 190.0018615723 1.29169953 -7.48642015 190.0018615723 1.29169953
		 7.55288982 189.99639893 1.017094374 -7.55288982 189.99639893 1.017094374 7.62683678 189.94033813 0.73970014
		 -7.62683678 189.94033813 0.73970014 7.6838069 189.873703 0.44627941 -7.6838069 189.873703 0.44627941
		 7.71800518 189.7250061 0.14492175 -7.71800518 189.7250061 0.14492175 7.74983072 189.50717163 -0.10381213
		 -7.74983072 189.50717163 -0.10381213 7.74233484 189.14445496 -0.39407673 -7.74233484 189.14445496 -0.39407673
		 7.75606203 188.70135498 -0.60337019 -7.75606203 188.70135498 -0.60337019 7.76955462 187.47984314 -0.77487189
		 -7.76955462 187.47984314 -0.77487189 7.67350626 186.22987366 -0.57713819;
	setAttr ".vt[664:829]" -7.67350626 186.22987366 -0.57713819 7.39193392 183.91157532 0.068200424
		 -7.39193392 183.91157532 0.06820102 7.065653324 180.32769775 0.99429375 -7.065653801 180.32769775 0.99429435
		 6.071795464 176.22639465 1.52470255 -6.071795464 176.22639465 1.52470326 3.5766743e-13 197.62475586 7.90893984
		 1.21756363 197.63970947 7.71182251 -1.21756363 197.63970947 7.71182251 2.53217244 197.72779846 7.073273659
		 -2.53217244 197.72779846 7.073273659 4.6569752e-09 198.72514343 6.44745493 1.31032586 198.66223145 6.31181812
		 -1.31032586 198.66223145 6.31181812 2.62948513 198.55383301 5.8906064 -2.62948513 198.55383301 5.8906064
		 3.86917591 197.66351318 6.36143589 -3.86917591 197.66351318 6.36143589 3.91620469 198.35827637 5.35881996
		 -3.91620469 198.35827637 5.35881996 5.023190022 197.38067627 5.70631027 -5.023190022 197.38067627 5.70631027
		 5.068911552 197.99282837 4.807827 -5.068911552 197.99282837 4.807827 5.79792595 196.30966187 5.77361965
		 -5.79792595 196.30966187 5.77361965 5.89757109 196.83683777 5.11929941 -5.89757109 196.83683777 5.11929941
		 5.98803329 197.35853577 4.28894377 -5.98803329 197.35853577 4.28894377 6.24658108 195.69566345 5.43959618
		 -6.24658108 195.69566345 5.43959618 6.67844248 194.70942688 4.97547197 -6.67844248 194.70942688 4.97547197
		 6.89041948 193.86206055 4.59551477 -6.89041948 193.86206055 4.59551477 6.96542692 193.021286011 4.30897903
		 -6.96542692 193.021286011 4.30897903 6.98481512 192.17514038 3.96660328 -6.98481512 192.17514038 3.96660328
		 7.0065979958 191.26239014 3.47695041 -7.0065979958 191.26239014 3.47695041 7.049878597 190.68237305 3.053766012
		 -7.049878597 190.68237305 3.053766012 7.15703964 190.25390625 2.47811699 -7.15703964 190.25390625 2.47811699
		 7.26294994 190.11380005 2.068754435 -7.26294994 190.11380005 2.068754435 7.37658024 190.25570679 1.66317558
		 -7.37658024 190.25570679 1.66317558 7.45370531 190.43499756 1.27951396 -7.45370531 190.43499756 1.27951396
		 7.49813175 190.46679688 0.94799459 -7.49813175 190.46679688 0.94799459 7.54124117 190.42718506 0.59448826
		 -7.54124117 190.42718506 0.59448826 7.58890152 190.36833191 0.18686678 -7.58890152 190.36833191 0.18686678
		 7.6288619 190.22213745 -0.2530348 -7.6288619 190.22213745 -0.2530348 7.65767145 189.96734619 -0.72750765
		 -7.65767145 189.96734619 -0.72750765 7.67368698 189.55729675 -1.094413161 -7.67368698 189.55729675 -1.094413161
		 7.67715502 188.99290466 -1.3644135 -7.67715502 188.99290466 -1.3644135 7.68271494 187.6975708 -1.42652464
		 -7.68271494 187.6975708 -1.42652464 7.62572145 186.12788391 -1.27302682 -7.62572145 186.12788391 -1.27302682
		 7.36609793 183.61668396 -0.75238365 -7.36609793 183.61668396 -0.75238365 7.0082674026 179.42041016 0.058435399
		 -7.0082674026 179.42041016 0.058435399 6.095909119 175.99705505 0.51621008 -6.095909595 175.99705505 0.51621008
		 6.79076099 175.62745667 0.60814846 7.7136116 175.74879456 0.68220848 -7.7136116 175.74879456 0.68220848
		 -6.79076099 175.62745667 0.60814846 8.33836555 175.91610718 0.36731935 -8.33836555 175.91610718 0.36731935
		 6.082399368 175.75408936 0.28156433 -6.082399368 175.75410461 0.28156433 8.64274311 175.7063446 -1.035697699
		 -8.64274311 175.7063446 -1.035698414 8.59280205 175.348526 -2.50153232 -8.59280205 175.348526 -2.50153232
		 7.70388985 175.70063782 -1.015237808 -7.70388985 175.70063782 -1.015237808 7.67106247 175.3694458 -2.47613168
		 -7.6710639 175.3694458 -2.47613168 6.85458231 175.7310791 -1.0055491924 -6.85458279 175.7310791 -1.0055491924
		 6.73087025 175.51747131 -2.53069925 -6.73087025 175.51747131 -2.53069925 6.12040901 175.84794617 -1.047594786
		 -6.12040901 175.84794617 -1.047595501 5.88212824 175.76522827 -2.57939529 -5.88212919 175.76522827 -2.57939529
		 6.26359606 176.20294189 -1.24783671 -6.26359606 176.20289612 -1.24783671 6.067581654 176.29821777 -2.8746233
		 -6.067581654 176.29821777 -2.8746233 7.13133907 178.68423462 -1.98641312 -7.13133907 178.68423462 -1.98641312
		 7.021940231 178.47593689 -3.61302924 -7.021940708 178.47593689 -3.61302924 8.40328979 175.21101379 -4.21588802
		 -8.40329075 175.21101379 -4.21588802 7.85779572 174.99084473 -5.59383345 -7.85779572 174.99084473 -5.59383345
		 7.43889475 175.25178528 -4.042047501 -7.43889475 175.25178528 -4.042047501 6.37615967 175.46450806 -3.79678345
		 -6.37615967 175.46450806 -3.79678345 5.4367013 175.77607727 -3.59277701 -5.4367013 175.77607727 -3.59277701
		 5.64568663 176.30839539 -3.88507462 -5.64568663 176.30839539 -3.88507366 6.70631361 178.34431458 -4.94809771
		 -6.70631361 178.34431458 -4.94809771 6.97922087 175.11752319 -5.15543318 -6.97922087 175.11752319 -5.15543318
		 5.8988328 175.44488525 -4.64371347 -5.89883327 175.44488525 -4.64371347 4.96360874 175.82839966 -4.19863224
		 -4.96360874 175.82839966 -4.19863224 7.15098524 174.92689514 -6.55897999 -7.15098524 174.92689514 -6.55897999
		 6.026199818 174.94543457 -7.60736513 -6.026199818 174.94543457 -7.60736513 4.37219048 174.93554688 -8.43874836
		 -4.37219048 174.93554688 -8.43874836 2.85918546 174.92987061 -8.86702919 -2.85918546 174.92987061 -8.86702919
		 1.25965929 174.92248535 -9.11248875 -1.25965941 174.92248535 -9.11248875 -1.6006847e-08 174.93380737 -9.17497635
		 6.32916927 175.09463501 -5.98733139 -6.32916927 175.09463501 -5.98733139 5.38427496 175.46430969 -5.27152491
		 -5.38427496 175.46430969 -5.27152491 4.46967077 175.90357971 -4.68379402 -4.46967077 175.90357971 -4.68379402
		 5.24439812 175.1852417 -6.77904987 -5.24439859 175.1852417 -6.77904987 4.54639053 175.56311035 -5.96632862
		 -4.54639053 175.56311035 -5.96632862 3.77812815 176.056274414 -5.13936186 -3.77812815 176.056274414 -5.13936186
		 3.95287085 175.27398682 -7.44212961 -3.95287085 175.27398682 -7.44212961 2.61367607 175.33692932 -7.88067865
		 -2.61367607 175.33692932 -7.88067865 1.21612024 175.3563385 -8.17460251 -1.21612036 175.3563385 -8.17460251
		 -4.2782371e-08 175.34510803 -8.29581451 3.58419633 175.67095947 -6.57321453 -3.58419657 175.67095947 -6.57321453
		 2.43982244 175.76586914 -7.028123856 -2.43982244 175.76586914 -7.028123856 1.15437317 175.82667542 -7.32875872
		 -1.15437317 175.82667542 -7.32875872 -4.2591378e-08 175.85957336 -7.38223219;
	setAttr ".vt[830:995]" 3.030400753 176.19268799 -5.60020304 -3.030400753 176.19268799 -5.60020304
		 2.046853065 176.28308105 -6.049133301 -2.046853065 176.28308105 -6.049133301 1.07286942 176.35766602 -6.267416
		 -1.07286942 176.35766602 -6.267416 -3.5954614e-08 176.39746094 -6.29722786 5.21829128 176.37145996 -4.5327487
		 -5.21829128 176.37145996 -4.5327487 4.67550468 176.45935059 -5.058027744 -4.67550468 176.45935059 -5.058027744
		 3.88062191 176.64941406 -5.61170721 -3.88062191 176.64941406 -5.61170721 3.090396166 176.85704041 -6.044329643
		 -3.090396166 176.85704041 -6.044329643 2.13424659 177.034790039 -6.41890526 -2.13424659 177.034790039 -6.41890526
		 1.14485896 177.11958313 -6.61859512 -1.14485896 177.11958313 -6.61859512 -5.2864106e-08 177.12008667 -6.64741993
		 6.20792866 178.32118225 -5.9613781 -6.20792866 178.32118225 -5.9613781 5.5008316 178.39031982 -6.78811646
		 -5.50083208 178.39031982 -6.78811646 4.58366871 178.59342957 -7.53503656 -4.58366823 178.59342957 -7.53503656
		 3.52634978 178.83877563 -8.088106155 -3.52634954 178.83877563 -8.088106155 2.36681461 179.099563599 -8.46374416
		 -2.36681461 179.099563599 -8.46374416 1.20058501 179.20617676 -8.62781906 -1.20058501 179.20617676 -8.62781906
		 -5.933061e-08 179.23338318 -8.6655798 -7.53994608 182.56100464 -2.58522463 7.53994608 182.56100464 -2.58522463
		 -7.69986677 185.55317688 -3.029015064 7.69986582 185.55322266 -3.029016495 -7.70480347 187.53782654 -3.17048335
		 7.70480347 187.53782654 -3.17048335 -7.6844182 189.15562439 -3.07324481 7.6844182 189.15562439 -3.07324481
		 -7.68682861 190.16149902 -2.56348372 7.68682861 190.16149902 -2.56348372 -7.66967297 190.7276001 -1.68217623
		 7.66967297 190.7276001 -1.68217623 -7.64896202 191.12562561 -0.99496526 7.64896202 191.12562561 -0.99496526
		 -7.62721109 191.36286926 -0.44022804 7.62721109 191.36286926 -0.44022804 -7.59512281 191.50691223 0.12403985
		 7.59512281 191.50691223 0.12403985 -7.55710411 191.57991028 0.61281908 7.55710411 191.57991028 0.61281908
		 -7.50836849 191.50559998 1.096924067 7.50836849 191.50559998 1.096924067 -7.46113253 191.41618347 1.44161844
		 7.46113253 191.41618347 1.44161844 -7.38126373 191.15629578 1.81646502 7.38126373 191.15629578 1.81646502
		 -7.31974792 191.27764893 2.14916015 7.31974792 191.27764893 2.14916015 -7.24822664 191.19592285 2.44194937
		 7.24822664 191.19592285 2.44194937 -7.24145699 191.6181488 2.67799616 7.24145699 191.6181488 2.67799616
		 -7.24856949 192.54071045 3.10809636 7.24856949 192.54071045 3.10809636 -7.22336674 193.36688232 3.43539
		 7.22336674 193.36688232 3.43539 -7.11342716 194.25776672 3.77717447 7.11342716 194.25776672 3.77717447
		 -6.8834362 195.16790771 4.16983271 6.8834362 195.16790771 4.16983271 -6.483253 196.08442688 4.62899399
		 6.483253 196.08442688 4.62899399 -6.60983419 196.5118866 3.82286835 6.60983419 196.5118866 3.82286835
		 -7.0085573196 195.58712769 3.34957552 7.0085573196 195.58712769 3.34957552 -7.23989964 194.6365509 2.97917366
		 7.23989964 194.6365509 2.97917366 -7.36133146 193.68301392 2.65907288 7.36133146 193.68301392 2.65907288
		 -7.3777833 192.74235535 2.48194742 7.3777833 192.74235535 2.48194742 -7.34557676 191.82736206 2.27123022
		 7.34557676 191.82736206 2.27123022 -1.41011989 199.50653076 4.54257154 2.3286715e-09 199.54237366 4.70872879
		 1.41011989 199.50653076 4.54257154 -2.78301764 199.31065369 4.30558252 2.78301764 199.31065369 4.30558252
		 -4.058582306 198.98571777 3.99973202 4.058582306 198.98571777 3.99973202 -5.19598389 198.49635315 3.67866421
		 5.19598389 198.49635315 3.67866421 -6.11469126 197.78839111 3.26052856 6.11469126 197.78839111 3.26052856
		 -6.71966648 196.9032135 2.89264941 6.71966648 196.9032135 2.89264941 -7.10074329 195.95753479 2.52046275
		 7.10074329 195.95753479 2.52046275 -7.33336926 194.99494934 2.16945982 7.33336926 194.99494934 2.16945982
		 -7.45748949 194.039474487 1.82532537 7.45748949 194.039474487 1.82532537 -7.49582434 193.1060791 1.59071231
		 7.49582434 193.1060791 1.59071231 -7.50270224 192.23429871 1.34189737 7.50270224 192.23429871 1.34189737
		 -1.44291365 200.12084961 2.53849053 2.3286744e-09 200.19088745 2.60494924 1.44291365 200.12084961 2.53849053
		 -2.83723998 199.87638855 2.46405077 2.83723998 199.87638855 2.46405077 -4.13671064 199.49513245 2.30552864
		 4.13671064 199.49513245 2.30552864 -5.32005119 198.95050049 2.048541546 5.32005119 198.95050049 2.048541546
		 -6.27221441 198.17150879 1.79497397 6.27221441 198.17150879 1.79497397 -6.87868309 197.22872925 1.6374824
		 6.87868309 197.22872925 1.6374824 -7.23308563 196.25596619 1.50849676 7.23308563 196.25596619 1.50849676
		 -7.45412827 195.25405884 1.25046456 7.45412827 195.25405884 1.25046456 -7.54768276 194.30403137 1.052509069
		 7.54768276 194.30403137 1.052509069 -7.5772748 193.35314941 0.85268134 7.5772748 193.35314941 0.85268134
		 -7.57162476 192.43048096 0.71046937 7.57162476 192.43048096 0.71046937 -7.6264329 192.4979248 0.10297853
		 7.6264329 192.4979248 0.10297853 -7.66515732 192.43037415 -0.57087791 7.66515732 192.43037415 -0.57087791
		 -7.67678165 192.13476563 -1.36190605 7.67678165 192.13476563 -1.36190605 -7.65297365 193.49624634 0.17300808
		 7.65297365 193.49624634 0.17300808 -7.71345949 193.45581055 -0.65707582 7.71345949 193.45581055 -0.65707582
		 -7.710989 193.14160156 -1.73597229 7.710989 193.14160156 -1.73597229 -7.66257811 194.42520142 0.17097254
		 7.66257811 194.42520142 0.17097254 -7.74385929 194.42460632 -0.84469414 7.74385929 194.42460632 -0.84469414
		 -7.71682405 194.11036682 -2.24042583 7.71682405 194.11036682 -2.24042583 -7.61409616 195.40660095 0.16562362
		 7.61409616 195.40660095 0.16562362 -7.70890856 195.40985107 -1.11075497 7.70890856 195.40985107 -1.11075497
		 -7.64731979 195.043930054 -2.82263279 7.64731979 195.043930054 -2.82263279 -7.45213842 196.4186554 0.12258369
		 7.45213842 196.4186554 0.12258369 -7.55248976 196.3690033 -1.55817628 7.55248976 196.3690033 -1.55817628
		 -7.41944122 196.0036621094 -3.51273608 7.41944122 196.0036621094 -3.51273608 -7.090845108 197.44273376 -0.011350398
		 7.090845108 197.44273376 -0.011350398 -7.13846111 197.41864014 -1.97375274;
	setAttr ".vt[996:1148]" 7.13846111 197.41864014 -1.97375274 -6.91834068 197.058563232 -4.19980907
		 6.91834068 197.058563232 -4.19980907 -6.39890146 198.42848206 -0.072034515 6.39890146 198.42848206 -0.072034515
		 -6.35911369 198.44812012 -2.27042413 6.35911369 198.44812012 -2.27042413 -6.054933548 198.10028076 -4.7504034
		 6.054933548 198.10028076 -4.7504034 -5.39373541 199.2515564 -0.076622285 5.39373541 199.2515564 -0.076622285
		 -5.28269625 199.31071472 -2.44308043 5.28269625 199.31071472 -2.44308043 -4.93245983 198.91860962 -5.055680752
		 4.93245983 198.91860962 -5.055680752 -4.1624527 199.85539246 0.018553859 4.1624527 199.85539246 0.018553859
		 -4.025503159 199.95396423 -2.46205068 4.025503159 199.95396423 -2.46205068 -3.72262931 199.49971008 -5.17343569
		 3.72262931 199.49971008 -5.17343569 -2.8297348 200.27583313 0.075406581 2.8297348 200.27583313 0.075406581
		 -2.71341586 200.38684082 -2.48967576 2.71341586 200.38684082 -2.48967576 -2.50393367 199.88505554 -5.2090888
		 2.50393367 199.88505554 -5.2090888 -1.42371035 200.53027344 0.16963321 1.42371035 200.53027344 0.16963321
		 -1.35943508 200.65213013 -2.49460673 1.35943508 200.65213013 -2.49460673 -1.24751139 200.092575073 -5.25805998
		 1.24751139 200.092575073 -5.25805998 5.8244565e-10 200.60488892 0.2703377 7.3128739e-11 200.74282837 -2.42566085
		 3.6627071e-13 200.16464233 -5.2489152 -7.6893568 191.6525116 -2.27731037 7.6893568 191.6525116 -2.27731037
		 -7.69938564 192.44036865 -3.02861619 7.69938564 192.44036865 -3.02861619 -7.66929436 193.35887146 -3.86847973
		 7.66929436 193.35887146 -3.86847973 -7.54670191 194.26281738 -4.78827286 7.54670191 194.26281738 -4.78827286
		 -7.23563719 195.22750854 -5.71586084 7.23563719 195.22750854 -5.71586084 -6.55682182 196.25732422 -6.58852768
		 6.55682182 196.25732422 -6.58852768 -5.42105198 197.22167969 -7.25569391 5.42105198 197.22167969 -7.25569391
		 -4.27061176 197.79774475 -7.6526103 4.27061176 197.79774475 -7.6526103 -3.17072344 198.23350525 -7.8048749
		 3.17072344 198.23350525 -7.8048749 -2.15949559 198.57118225 -7.76802397 2.15949559 198.57118225 -7.76802397
		 -1.069746852 198.72723389 -7.78685045 1.069746852 198.72723389 -7.78685045 3.6000879e-13 198.77954102 -7.78886843
		 -7.7103138 190.70379639 -3.37728572 7.7103138 190.70379639 -3.37728572 -7.69806004 191.23043823 -4.28366327
		 7.69806004 191.23043823 -4.28366327 -7.6242485 191.88343811 -5.33101034 7.6242485 191.88343811 -5.33101034
		 -7.4575901 192.64862061 -6.52900791 7.4575901 192.64862061 -6.52900791 -6.94269323 193.58424377 -7.82035017
		 6.94269323 193.58424377 -7.82035017 -5.78097296 194.60179138 -8.97456455 5.78097296 194.60179138 -8.97456455
		 -4.090881348 195.32359314 -9.92972946 4.090881348 195.32359314 -9.92972946 -3.35887647 196.74937439 -9.25964069
		 3.35887647 196.74937439 -9.25964069 -2.29343462 196.28417969 -10.0076065063 2.29343462 196.28417969 -10.0076065063
		 -1.69068229 196.33256531 -10.092046738 1.69068229 196.33256531 -10.092046738 -0.87344289 197.074935913 -9.57124138
		 0.87344289 197.074935913 -9.57124138 3.4978793e-13 196.44927979 -10.11973953 7.69887352 189.28236389 -4.12598515
		 -7.69887352 189.28236389 -4.12598515 7.71293449 187.55131531 -4.57381868 -7.71293449 187.55131531 -4.57381868
		 7.68844032 185.3243866 -4.67118073 -7.68844032 185.3243866 -4.67118073 7.51214409 181.99517822 -4.22721863
		 -7.51214409 181.99517822 -4.22721863 7.64635086 189.63485718 -5.29987478 -7.64635086 189.63485718 -5.29987478
		 7.61412954 187.74014282 -6.052988052 -7.61412954 187.74014282 -6.052988052 7.43842316 185.33251953 -6.57302952
		 -7.43842316 185.33251953 -6.57302952 7.25456619 181.83972168 -5.81457567 -7.25456667 181.83972168 -5.81457567
		 6.7709012 181.82998657 -7.11557055 -6.7709012 181.82998657 -7.11557055 6.07245636 181.8866272 -8.20386505
		 -6.07245636 181.8866272 -8.20386505 5.13631487 181.98117065 -9.14996243 -5.13631487 181.98117065 -9.14996243
		 3.94095707 182.056640625 -9.84955978 -3.94095707 182.056640625 -9.84955978 2.61649346 182.12565613 -10.22489738
		 -2.61649346 182.12565613 -10.22489738 1.31124878 182.14785767 -10.41919327 -1.31124878 182.14785767 -10.41919327
		 -3.1977546e-08 182.13330078 -10.47055817 7.05288887 185.23942566 -7.7591691 -7.05288887 185.23942566 -7.7591691
		 6.34848213 185.22027588 -9.070080757 -6.34848213 185.22027588 -9.070080757 5.4754405 185.3265686 -10.13570976
		 -5.4754405 185.3265686 -10.13570976 4.22538805 185.31646729 -10.96766281 -4.22538805 185.31646729 -10.96766281
		 2.8515954 185.3596344 -11.37959576 -2.8515954 185.3596344 -11.37959576 1.41556287 185.28823853 -11.55909634
		 -1.41556287 185.28823853 -11.55909634 -6.4025407e-09 185.25317383 -11.60575962 7.39595795 187.88113403 -7.35474443
		 -7.39595795 187.88113403 -7.35474443 6.90820885 188.10420227 -8.75990486 -6.90820885 188.10420227 -8.75990486
		 5.95276451 188.39916992 -10.15353203 -5.95276451 188.39916992 -10.15353203 4.63229942 188.5206604 -11.1920166
		 -4.63229942 188.5206604 -11.1920166 3.27470207 188.60539246 -11.8026247 -3.27470207 188.60539246 -11.8026247
		 1.62749517 188.57711792 -12.17641926 -1.62749517 188.57711792 -12.17641926 1.549301e-10 188.53224182 -12.28678417
		 7.51589012 190.059616089 -6.52459526 -7.51589012 190.059616089 -6.52459526 7.21377754 190.57948303 -7.9209466
		 -7.21377754 190.57948303 -7.9209466 6.43954134 191.18231201 -9.34475231 -6.43954134 191.18231201 -9.34475231
		 5.0095500946 191.69030762 -10.61972809 -5.0095500946 191.69030762 -10.61972809 3.61667609 191.93360901 -11.4309988
		 -3.61667609 191.93360901 -11.4309988 1.86516607 191.90028381 -12.044732094 -1.86516607 191.90028381 -12.044732094
		 1.8519972e-11 191.86364746 -12.22113895 -1.97684515 194.90496826 -10.98201561 1.97684515 194.90496826 -10.98201561
		 1.4801287e-12 194.94236755 -11.1201458;
	setAttr -s 2293 ".ed";
	setAttr ".ed[0:165]"  7 8 1 8 1 1 1 2 1 2 7 1 6 7 1 2 4 1 4 6 1 8 10 1 10 11 1
		 11 1 1 4 14 1 14 13 1 13 6 1 14 17 1 17 18 1 18 13 1 19 12 0 12 13 1 18 19 1 12 5 0
		 5 6 1 5 3 0 3 7 1 0 8 1 3 0 0 0 9 0 9 10 1 9 15 0 15 16 1 16 10 1 16 20 1 20 11 1
		 15 21 0 21 22 1 22 16 1 17 23 1 23 24 1 24 18 1 25 19 0 24 25 1 22 26 1 26 20 1 21 27 0
		 27 28 1 28 22 1 23 29 1 29 30 1 30 24 1 30 31 1 31 25 0 28 32 1 32 26 1 27 33 0 33 34 1
		 34 28 1 29 35 1 35 36 1 36 30 1 36 37 1 37 31 0 34 38 1 38 32 1 33 39 0 39 40 1 40 34 1
		 35 41 1 41 42 1 42 36 1 42 43 1 43 37 0 40 44 1 44 38 1 39 45 0 45 46 1 46 40 1 41 47 1
		 47 48 1 48 42 1 48 49 1 49 43 0 46 50 1 50 44 1 45 51 0 51 52 1 52 46 1 47 53 1 53 54 1
		 54 48 1 54 55 1 55 49 0 52 56 1 56 50 1 51 57 0 57 58 1 58 52 1 53 59 1 59 60 1 60 54 1
		 60 61 1 61 55 0 58 62 1 62 56 1 57 63 0 63 64 1 64 58 1 59 65 1 65 66 1 66 60 1 66 67 1
		 67 61 0 64 68 1 68 62 1 63 69 0 69 70 1 70 64 1 65 71 1 71 72 1 72 66 1 72 73 1 73 67 0
		 70 74 1 74 68 1 69 75 0 75 76 1 76 70 1 71 77 1 77 78 1 78 72 1 78 79 1 79 73 0 76 80 1
		 80 74 1 82 80 1 76 81 1 81 82 1 77 83 1 83 84 1 84 78 1 75 85 0 85 81 1 86 79 0 84 86 1
		 85 87 0 87 88 0 88 81 1 90 86 0 84 89 1 89 90 0 91 82 1 88 91 0 83 92 1 92 89 0 94 2 1
		 1 93 1 93 94 1 94 95 1 95 4 1 11 96 1 96 93 1 95 97 1 97 14 1 20 98 1 98 96 1 97 99 1
		 99 17 1 26 100 1;
	setAttr ".ed[166:331]" 100 98 1 99 101 1 101 23 1 32 102 1 102 100 1 101 103 1
		 103 29 1 104 102 1 38 104 1 103 105 1 105 35 1 44 106 1 106 104 1 105 107 1 107 41 1
		 50 108 1 108 106 1 107 109 1 109 47 1 56 110 1 110 108 1 111 53 1 109 111 1 62 112 1
		 112 110 1 113 59 1 111 113 1 114 112 1 68 114 1 113 115 1 115 65 1 74 116 1 116 114 1
		 115 117 1 117 71 1 80 118 1 118 116 1 117 119 1 119 77 1 82 120 1 120 118 1 119 121 1
		 121 83 1 91 122 0 122 120 1 123 92 0 121 123 1 125 190 1 190 191 1 191 124 0 124 125 1
		 127 161 0 161 162 1 162 126 1 126 127 1 129 125 1 124 128 0 128 129 1 126 130 1 130 131 1
		 131 127 0 132 189 1 189 190 1 125 132 1 162 163 1 163 133 1 133 126 1 129 134 1 134 132 1
		 133 135 1 135 130 1 136 188 1 188 189 1 132 136 1 163 164 1 164 137 1 137 133 1 138 187 1
		 187 188 1 136 138 1 164 165 1 165 139 1 139 137 1 140 186 1 186 187 1 138 140 1 165 166 1
		 166 141 1 141 139 1 142 185 1 185 186 1 140 142 1 166 167 1 167 143 1 143 141 1 144 184 1
		 184 185 1 142 144 1 167 168 1 168 145 1 145 143 1 146 183 1 183 184 1 144 146 1 168 169 1
		 169 147 1 147 145 1 148 182 1 182 183 1 146 148 1 169 170 1 170 149 1 149 147 1 150 181 1
		 181 182 1 148 150 1 170 171 1 171 151 1 151 149 1 152 180 1 180 181 1 150 152 1 171 172 1
		 172 153 1 153 151 1 154 179 1 179 180 1 152 154 1 172 173 1 173 155 1 155 153 1 173 174 1
		 174 156 1 156 155 1 157 178 1 178 179 1 154 157 1 174 175 1 175 160 1 160 156 1 177 178 1
		 157 158 1 158 177 1 176 177 1 158 159 1 159 176 1 175 176 1 159 160 1 193 123 0 121 162 1
		 161 193 0 119 163 1 117 164 1 115 165 1 113 166 1 111 167 1 109 168 1 107 169 1 105 170 1
		 103 171 1 101 172 1 99 173 1 97 174 1 95 175 1 94 176 1 93 177 1;
	setAttr ".ed[332:497]" 96 178 1 98 179 1 100 180 1 102 181 1 104 182 1 106 183 1
		 108 184 1 110 185 1 112 186 1 114 187 1 116 188 1 118 189 1 120 190 1 122 192 0 192 191 0
		 134 194 1 194 136 1 137 195 1 195 135 1 196 138 1 194 196 1 139 197 1 197 195 1 196 198 1
		 198 140 1 199 197 1 141 199 1 198 200 1 200 142 1 201 199 1 143 201 1 200 202 1 202 144 1
		 203 201 1 145 203 1 202 204 1 204 146 1 205 203 1 147 205 1 204 206 1 206 148 1 207 205 1
		 149 207 1 206 208 1 208 150 1 209 207 1 151 209 1 210 152 1 208 210 1 153 211 1 211 209 1
		 210 212 1 212 154 1 155 213 1 213 211 1 212 214 1 214 157 1 156 215 1 215 213 1 214 216 1
		 216 158 1 160 217 1 217 215 1 218 159 1 216 218 1 218 217 1 216 219 1 219 220 1 220 218 1
		 221 217 1 220 221 1 214 222 1 222 219 1 221 223 1 223 215 1 128 224 0 224 225 1 225 129 1
		 130 226 1 226 227 1 227 131 0 225 228 1 228 134 1 135 229 1 229 226 1 228 230 1 230 194 1
		 195 231 1 231 229 1 230 232 1 232 196 1 197 233 1 233 231 1 232 234 1 234 198 1 199 235 1
		 235 233 1 234 236 1 236 200 1 201 237 1 237 235 1 236 238 1 238 202 1 203 239 1 239 237 1
		 238 240 1 240 204 1 205 241 1 241 239 1 240 242 1 242 206 1 207 243 1 243 241 1 242 244 1
		 244 208 1 209 245 1 245 243 1 244 246 1 246 210 1 211 247 1 247 245 1 213 249 1 249 247 1
		 246 248 1 248 212 1 223 249 1 248 222 1 224 250 0 250 251 1 251 225 1 253 227 0 226 252 1
		 252 253 1 255 251 1 250 254 0 254 255 1 252 256 1 256 257 1 257 253 0 259 255 1 254 258 0
		 258 259 1 256 260 1 260 261 1 261 257 0 263 259 1 258 262 0 262 263 1 260 264 1 264 265 1
		 265 261 0 262 266 0 266 267 1 267 263 1 269 265 0 264 268 1 268 269 1 266 271 0 271 270 0
		 270 267 1 272 269 0 268 273 1 273 272 0 275 274 1 274 230 1 228 275 1;
	setAttr ".ed[498:663]" 277 276 1 276 229 1 231 277 1 274 278 1 278 232 1 279 277 1
		 233 279 1 278 280 1 280 234 1 281 279 1 235 281 1 251 275 1 276 252 1 283 251 1 255 282 1
		 282 283 1 252 284 1 284 285 1 285 256 1 283 286 1 286 275 1 276 287 1 287 284 1 288 282 1
		 259 288 1 285 289 1 289 260 1 290 288 1 263 290 1 289 291 1 291 264 1 267 292 1 292 290 1
		 293 268 1 291 293 1 270 294 0 294 292 1 293 295 1 295 273 0 286 296 1 296 274 1 297 287 1
		 277 297 1 296 298 1 298 278 1 299 297 1 279 299 1 298 300 1 300 280 1 301 299 1 281 301 1
		 280 302 1 302 236 1 303 281 1 237 303 1 302 304 1 304 238 1 305 303 1 239 305 1 304 306 1
		 306 240 1 307 305 1 241 307 1 306 308 1 308 242 1 309 307 1 243 309 1 308 310 1 310 244 1
		 311 309 1 245 311 1 310 312 1 312 246 1 313 311 1 247 313 1 312 314 1 314 248 1 249 315 1
		 315 313 1 314 316 1 316 222 1 223 317 1 317 315 1 316 318 1 318 219 1 221 319 1 319 317 1
		 318 320 1 320 220 1 320 319 1 300 321 1 321 302 1 322 301 1 303 322 1 321 323 1 323 304 1
		 324 322 1 305 324 1 323 325 1 325 306 1 326 324 1 307 326 1 325 327 1 327 308 1 328 326 1
		 309 328 1 327 329 1 329 310 1 330 328 1 311 330 1 329 331 1 331 312 1 332 330 1 313 332 1
		 331 333 1 333 314 1 315 334 1 334 332 1 318 335 1 335 336 1 336 320 1 337 319 1 336 337 1
		 317 339 1 339 334 1 333 338 1 338 316 1 337 339 1 338 335 1 335 340 1 340 341 1 341 336 1
		 342 337 1 341 342 1 340 343 1 343 344 1 344 341 1 344 345 1 345 342 1 343 346 1 346 347 1
		 347 344 1 347 348 1 348 345 1 346 349 1 349 350 1 350 347 1 350 351 1 351 348 1 349 352 1
		 352 353 1 353 350 1 353 354 1 354 351 1 352 355 1 355 356 1 356 353 1 356 357 1 357 354 1
		 355 358 1 358 359 1 359 356 1 359 360 1 360 357 1 358 361 1 361 362 1;
	setAttr ".ed[664:829]" 362 359 1 362 363 1 363 360 1 545 546 1 546 364 1 364 365 1
		 365 545 1 544 545 1 365 366 1 366 544 1 554 555 1 555 367 1 367 368 1 368 554 1 553 554 1
		 368 369 1 369 553 1 579 580 1 580 370 1 370 371 1 371 579 1 578 579 1 371 372 1 372 578 1
		 370 373 1 373 374 1 374 371 1 374 375 1 375 372 1 373 376 1 376 377 0 377 374 1 377 378 0
		 378 375 1 338 379 1 379 340 1 342 380 1 380 339 1 333 405 1 405 379 1 380 406 1 406 334 1
		 379 381 1 381 343 1 345 382 1 382 380 1 405 409 1 409 381 1 381 383 1 383 346 1 348 384 1
		 384 382 1 409 413 1 413 383 1 383 385 1 385 349 1 351 386 1 386 384 1 413 417 1 417 385 1
		 385 387 1 387 352 1 354 388 1 388 386 1 417 421 1 421 387 1 387 389 1 389 355 1 357 390 1
		 390 388 1 421 425 1 425 389 1 389 391 1 391 358 1 360 392 1 392 390 1 425 429 1 429 391 1
		 391 393 1 393 361 1 363 394 1 394 392 1 429 433 1 433 393 1 546 547 1 547 395 1 395 364 1
		 366 396 1 396 543 1 543 544 1 547 548 1 548 437 1 437 395 1 555 556 1 556 397 1 397 367 1
		 369 398 1 398 552 1 552 553 1 556 557 1 557 441 1 441 397 1 580 581 1 581 399 1 399 370 1
		 372 400 1 400 577 1 577 578 1 581 582 1 582 445 1 445 399 1 399 401 1 401 373 1 375 402 1
		 402 400 1 445 449 1 449 401 1 401 403 1 403 376 0 378 404 0 404 402 1 449 453 1 453 403 0
		 331 407 1 407 405 1 406 408 1 408 332 1 382 410 1 410 406 1 407 411 1 411 409 1 410 412 1
		 412 408 1 384 414 1 414 410 1 411 415 1 415 413 1 414 416 1 416 412 1 386 418 1 418 414 1
		 415 419 1 419 417 1 418 420 1 420 416 1 388 422 1 422 418 1 419 423 1 423 421 1 422 424 1
		 424 420 1 390 426 1 426 422 1 423 427 1 427 425 1 426 428 1 428 424 1 392 430 1 430 426 1
		 427 431 1 431 429 1 430 432 1 432 428 1 394 434 1 434 430 1 431 435 1;
	setAttr ".ed[830:995]" 435 433 1 434 436 1 436 432 1 396 438 1 438 542 1 542 543 1
		 548 549 1 549 439 1 439 437 1 438 440 1 440 541 1 541 542 1 398 442 1 442 551 1 551 552 1
		 557 558 1 558 443 1 443 441 1 442 444 1 444 550 1 550 551 1 400 446 1 446 576 1 576 577 1
		 582 583 1 583 447 1 447 445 1 446 448 1 448 575 1 575 576 1 402 450 1 450 446 1 447 451 1
		 451 449 1 450 452 1 452 448 1 404 454 0 454 450 1 451 455 1 455 453 0 454 456 0 456 452 1
		 329 457 1 457 407 1 408 458 1 458 330 1 327 459 1 459 457 1 458 460 1 460 328 1 325 461 1
		 461 459 1 462 326 1 460 462 1 282 463 1 463 464 1 464 283 1 284 465 1 465 466 1 466 285 1
		 464 467 1 467 286 1 287 468 1 468 465 1 288 469 1 469 463 1 466 470 1 470 289 1 290 471 1
		 471 469 1 470 472 1 472 291 1 292 473 1 473 471 1 472 474 1 474 293 1 294 475 0 475 473 1
		 474 476 1 476 295 0 467 477 1 477 296 1 297 478 1 478 468 1 477 479 1 479 298 1 299 480 1
		 480 478 1 479 481 1 481 300 1 301 482 1 482 480 1 481 483 1 483 321 1 322 484 1 484 482 1
		 483 485 1 485 323 1 324 486 1 486 484 1 485 461 1 462 486 1 457 487 1 487 411 1 488 458 1
		 412 488 1 492 489 1 489 490 1 490 491 1 491 492 1 496 493 1 493 494 1 494 495 1 495 496 1
		 487 489 1 489 415 1 416 496 1 496 488 1 487 497 1 497 490 1 495 498 1 498 488 1 459 497 1
		 498 460 1 461 490 1 495 462 1 499 491 1 461 499 1 494 500 1 500 462 1 485 501 1 501 499 1
		 500 502 1 502 486 1 492 419 1 420 493 1 483 503 1 503 501 1 504 484 1 502 504 1 481 505 1
		 505 503 1 504 506 1 506 482 1 479 507 1 507 505 1 506 508 1 508 480 1 477 509 1 509 507 1
		 510 478 1 508 510 1 467 511 1 511 509 1 510 512 1 512 468 1 464 513 1 513 511 1 514 465 1
		 512 514 1 463 515 1 515 513 1 514 516 1 516 466 1 469 517 1 517 515 1;
	setAttr ".ed[996:1161]" 518 470 1 516 518 1 471 519 1 519 517 1 520 472 1 518 520 1
		 473 521 1 521 519 1 522 474 1 520 522 1 475 523 0 523 521 1 522 524 1 524 476 0 492 525 1
		 525 423 1 526 493 1 424 526 1 525 527 1 527 427 1 428 528 1 528 526 1 491 529 1 529 525 1
		 530 494 1 526 530 1 529 531 1 531 527 1 532 530 1 528 532 1 501 529 1 530 502 1 503 531 1
		 532 504 1 505 533 1 533 531 1 532 534 1 534 506 1 533 535 1 535 527 1 536 534 1 528 536 1
		 535 431 1 432 536 1 507 537 1 537 533 1 534 538 1 538 508 1 537 539 1 539 535 1 536 540 1
		 540 538 1 539 435 1 436 540 1 541 436 1 434 542 1 394 543 1 363 544 1 362 545 1 361 546 1
		 393 547 1 433 548 1 435 549 1 550 440 1 438 551 1 396 552 1 366 553 1 365 554 1 364 555 1
		 395 556 1 437 557 1 439 558 1 509 559 1 559 537 1 538 560 1 560 510 1 559 561 1 561 539 1
		 540 562 1 562 560 1 561 549 1 541 562 1 511 563 1 563 559 1 560 564 1 564 512 1 563 565 1
		 565 561 1 562 566 1 566 564 1 565 439 1 440 566 1 513 567 1 567 563 1 564 568 1 568 514 1
		 567 569 1 569 565 1 566 570 1 570 568 1 569 558 1 550 570 1 515 571 1 571 567 1 568 572 1
		 572 516 1 571 573 1 573 569 1 570 574 1 574 572 1 573 443 1 444 574 1 575 444 1 442 576 1
		 398 577 1 369 578 1 368 579 1 367 580 1 397 581 1 441 582 1 443 583 1 517 584 1 584 571 1
		 572 585 1 585 518 1 584 586 1 586 573 1 574 587 1 587 585 1 586 583 1 575 587 1 519 588 1
		 588 584 1 585 589 1 589 520 1 588 590 1 590 586 1 587 591 1 591 589 1 590 447 1 448 591 1
		 521 592 1 592 588 1 589 593 1 593 522 1 592 594 1 594 590 1 591 595 1 595 593 1 594 451 1
		 452 595 1 523 596 0 596 592 1 593 597 1 597 524 0 596 598 0 598 594 1 595 599 1 599 597 0
		 598 455 0 456 599 0 3 600 1 600 601 0 601 0 1 5 602 1 602 600 0;
	setAttr ".ed[1162:1327]" 600 603 1 603 604 1 604 601 1 602 605 1 605 603 1 601 606 0
		 606 9 1 12 607 1 607 602 0 604 608 1 608 606 1 607 609 1 609 605 1 606 610 0 610 15 1
		 611 607 0 19 611 1 608 612 1 612 610 1 611 613 1 613 609 1 610 614 0 614 21 1 615 611 0
		 25 615 1 612 616 1 616 614 1 615 617 1 617 613 1 614 618 0 618 27 1 619 615 0 31 619 1
		 616 620 1 620 618 1 621 617 1 619 621 1 603 622 1 622 608 1 609 622 1 618 623 0 623 33 1
		 37 624 1 624 619 0 623 625 0 625 39 1 626 624 0 43 626 1 625 627 0 627 45 1 628 626 0
		 49 628 1 627 629 0 629 51 1 630 628 0 55 630 1 629 631 0 631 57 1 632 630 0 61 632 1
		 631 633 0 633 63 1 634 632 0 67 634 1 633 635 0 635 69 1 73 636 1 636 634 0 635 637 0
		 637 75 1 638 636 0 79 638 1 637 639 0 639 85 1 86 640 1 640 638 0 639 641 0 641 87 0
		 642 640 0 90 642 0 641 643 0 643 88 1 644 642 0 89 644 1 643 645 0 645 91 1 92 646 1
		 646 644 0 647 122 1 645 647 0 123 648 1 648 646 0 649 192 1 647 649 0 193 650 1 650 648 0
		 649 651 0 651 191 1 161 652 1 652 650 0 653 124 1 651 653 0 127 654 1 654 652 0 655 128 1
		 653 655 0 131 656 1 656 654 0 655 657 0 657 224 1 227 658 1 658 656 0 659 250 1 657 659 0
		 253 660 1 660 658 0 659 661 0 661 254 1 662 660 0 257 662 1 661 663 0 663 258 1 664 662 0
		 261 664 1 663 665 0 665 262 1 666 664 0 265 666 1 665 667 0 667 266 1 668 666 0 269 668 1
		 667 669 0 669 271 0 272 670 0 670 668 0 622 671 1 671 672 1 672 608 1 609 673 1 673 671 1
		 672 674 1 674 612 1 675 673 1 613 675 1 671 676 1 676 677 1 677 672 1 673 678 1 678 676 1
		 677 679 1 679 674 1 675 680 1 680 678 1 674 681 1 681 616 1 682 675 1 617 682 1 679 683 1
		 683 681 1 684 680 1 682 684 1 681 685 1 685 620 1 686 682 1 621 686 1;
	setAttr ".ed[1328:1493]" 683 687 1 687 685 1 688 684 1 686 688 1 620 689 1 689 623 1
		 624 690 1 690 621 1 685 691 1 691 689 1 690 692 1 692 686 1 687 693 1 693 691 1 694 688 1
		 692 694 1 689 695 1 695 625 1 696 690 1 626 696 1 695 697 1 697 627 1 628 698 1 698 696 1
		 697 699 1 699 629 1 700 698 1 630 700 1 699 701 1 701 631 1 702 700 1 632 702 1 701 703 1
		 703 633 1 704 702 1 634 704 1 703 705 1 705 635 1 706 704 1 636 706 1 705 707 1 707 637 1
		 708 706 1 638 708 1 707 709 1 709 639 1 710 708 1 640 710 1 709 711 1 711 641 1 712 710 1
		 642 712 1 711 713 1 713 643 1 644 714 1 714 712 1 715 645 1 713 715 1 646 716 1 716 714 1
		 717 647 1 715 717 1 648 718 1 718 716 1 719 649 1 717 719 1 650 720 1 720 718 1 721 651 1
		 719 721 1 652 722 1 722 720 1 723 653 1 721 723 1 654 724 1 724 722 1 725 655 1 723 725 1
		 656 726 1 726 724 1 727 657 1 725 727 1 658 728 1 728 726 1 727 729 1 729 659 1 730 728 1
		 660 730 1 729 731 1 731 661 1 662 732 1 732 730 1 731 733 1 733 663 1 664 734 1 734 732 1
		 733 735 1 735 665 1 736 734 1 666 736 1 735 737 1 737 667 1 738 736 1 668 738 1 737 739 1
		 739 669 0 740 738 1 670 740 0 669 741 1 741 742 1 742 271 1 272 743 1 743 744 1 744 670 1
		 742 745 1 745 270 1 273 746 1 746 743 1 739 747 1 747 741 1 744 748 1 748 740 1 745 749 1
		 749 294 1 750 746 1 295 750 1 749 751 1 751 475 1 476 752 1 752 750 1 742 753 1 753 749 1
		 750 754 1 754 743 1 753 755 1 755 751 1 756 754 1 752 756 1 741 757 1 757 753 1 758 744 1
		 754 758 1 757 759 1 759 755 1 760 758 1 756 760 1 747 761 1 761 757 1 758 762 1 762 748 1
		 761 763 1 763 759 1 760 764 1 764 762 1 739 765 0 765 761 1 766 740 0 762 766 1 765 767 0
		 767 763 1 768 766 0 764 768 1 769 765 1 737 769 1 766 770 1 770 738 1;
	setAttr ".ed[1494:1659]" 771 767 1 769 771 1 768 772 1 772 770 1 751 773 1 773 523 1
		 774 752 1 524 774 1 773 775 1 775 596 1 776 774 1 597 776 1 755 777 1 777 773 1 774 778 1
		 778 756 1 759 779 1 779 777 1 780 760 1 778 780 1 763 781 1 781 779 1 780 782 1 782 764 1
		 767 783 0 783 781 1 784 768 0 782 784 1 785 783 1 771 785 1 784 786 1 786 772 1 777 787 1
		 787 775 1 788 778 1 776 788 1 779 789 1 789 787 1 790 780 1 788 790 1 781 791 1 791 789 1
		 792 782 1 790 792 1 775 793 1 793 598 1 794 776 1 599 794 1 793 795 1 795 455 1 796 794 1
		 456 796 1 795 797 1 797 453 1 798 796 1 454 798 1 797 799 1 799 403 1 800 798 1 404 800 1
		 799 801 1 801 376 1 802 800 1 378 802 1 801 803 1 803 377 1 803 802 1 787 804 1 804 793 1
		 805 788 1 794 805 1 806 804 1 789 806 1 805 807 1 807 790 1 791 808 1 808 806 1 807 809 1
		 809 792 1 804 810 1 810 795 1 796 811 1 811 805 1 806 812 1 812 810 1 811 813 1 813 807 1
		 814 812 1 808 814 1 813 815 1 815 809 1 810 816 1 816 797 1 817 811 1 798 817 1 816 818 1
		 818 799 1 819 817 1 800 819 1 818 820 1 820 801 1 802 821 1 821 819 1 820 822 1 822 803 1
		 822 821 1 812 823 1 823 816 1 824 813 1 817 824 1 823 825 1 825 818 1 819 826 1 826 824 1
		 825 827 1 827 820 1 828 826 1 821 828 1 827 829 1 829 822 1 829 828 1 814 830 1 830 823 1
		 831 815 1 824 831 1 830 832 1 832 825 1 833 831 1 826 833 1 832 834 1 834 827 1 835 833 1
		 828 835 1 834 836 1 836 829 1 836 835 1 783 837 0 837 791 1 838 784 0 792 838 1 839 808 1
		 837 839 0 809 840 1 840 838 0 839 841 0 841 814 1 815 842 1 842 840 0 841 843 0 843 830 1
		 844 842 0 831 844 1 843 845 0 845 832 1 846 844 0 833 846 1 845 847 0 847 834 1 848 846 0
		 835 848 1 847 849 0 849 836 1 849 848 0 850 837 1 785 850 1 838 851 1;
	setAttr ".ed[1660:1825]" 851 786 1 852 839 1 850 852 1 840 853 1 853 851 1 852 854 1
		 854 841 1 842 855 1 855 853 1 856 843 1 854 856 1 844 857 1 857 855 1 858 845 1 856 858 1
		 846 859 1 859 857 1 860 847 1 858 860 1 848 861 1 861 859 1 860 862 1 862 849 1 862 861 1
		 770 863 1 863 736 1 864 769 1 735 864 1 863 865 1 865 734 1 866 864 1 733 866 1 867 732 1
		 865 867 1 731 868 1 868 866 1 867 869 1 869 730 1 870 868 1 729 870 1 871 728 1 869 871 1
		 727 872 1 872 870 1 871 873 1 873 726 1 725 874 1 874 872 1 875 724 1 873 875 1 723 876 1
		 876 874 1 875 877 1 877 722 1 721 878 1 878 876 1 877 879 1 879 720 1 719 880 1 880 878 1
		 879 881 1 881 718 1 717 882 1 882 880 1 883 716 1 881 883 1 715 884 1 884 882 1 885 714 1
		 883 885 1 713 886 1 886 884 1 885 887 1 887 712 1 711 888 1 888 886 1 889 710 1 887 889 1
		 709 890 1 890 888 1 891 708 1 889 891 1 707 892 1 892 890 1 891 893 1 893 706 1 705 894 1
		 894 892 1 893 895 1 895 704 1 703 896 1 896 894 1 897 702 1 895 897 1 701 898 1 898 896 1
		 899 700 1 897 899 1 699 900 1 900 898 1 899 901 1 901 698 1 902 900 1 697 902 1 901 903 1
		 903 696 1 904 902 1 695 904 1 903 692 1 691 904 1 905 694 1 903 905 1 693 906 1 906 904 1
		 907 905 1 901 907 1 906 908 1 908 902 1 909 907 1 899 909 1 908 910 1 910 900 1 911 909 1
		 897 911 1 910 912 1 912 898 1 913 911 1 895 913 1 912 914 1 914 896 1 915 913 1 893 915 1
		 914 916 1 916 894 1 889 915 1 916 890 1 678 917 1 917 918 1 918 676 1 919 677 1 918 919 1
		 680 920 1 920 917 1 921 679 1 919 921 1 684 922 1 922 920 1 921 923 1 923 683 1 688 924 1
		 924 922 1 923 925 1 925 687 1 694 926 1 926 924 1 925 927 1 927 693 1 905 928 1 928 926 1
		 927 929 1 929 906 1 907 930 1 930 928 1 929 931 1 931 908 1 909 932 1;
	setAttr ".ed[1826:1991]" 932 930 1 933 910 1 931 933 1 911 934 1 934 932 1 933 935 1
		 935 912 1 913 936 1 936 934 1 935 937 1 937 914 1 915 938 1 938 936 1 939 916 1 937 939 1
		 885 915 1 916 886 1 883 938 1 939 884 1 917 940 1 940 941 1 941 918 1 942 919 1 941 942 1
		 920 943 1 943 940 1 944 921 1 942 944 1 922 945 1 945 943 1 944 946 1 946 923 1 924 947 1
		 947 945 1 948 925 1 946 948 1 926 949 1 949 947 1 950 927 1 948 950 1 928 951 1 951 949 1
		 952 929 1 950 952 1 930 953 1 953 951 1 952 954 1 954 931 1 955 953 1 932 955 1 954 956 1
		 956 933 1 957 955 1 934 957 1 956 958 1 958 935 1 959 957 1 936 959 1 958 960 1 960 937 1
		 938 961 1 961 959 1 962 939 1 960 962 1 881 961 1 962 882 1 879 963 1 963 961 1 962 964 1
		 964 880 1 877 965 1 965 963 1 964 966 1 966 878 1 875 967 1 967 965 1 968 876 1 966 968 1
		 963 969 1 969 959 1 960 970 1 970 964 1 965 971 1 971 969 1 970 972 1 972 966 1 967 973 1
		 973 971 1 972 974 1 974 968 1 969 975 1 975 957 1 958 976 1 976 970 1 971 977 1 977 975 1
		 976 978 1 978 972 1 973 979 1 979 977 1 978 980 1 980 974 1 975 981 1 981 955 1 956 982 1
		 982 976 1 977 983 1 983 981 1 982 984 1 984 978 1 979 985 1 985 983 1 984 986 1 986 980 1
		 981 987 1 987 953 1 954 988 1 988 982 1 983 989 1 989 987 1 988 990 1 990 984 1 985 991 1
		 991 989 1 990 992 1 992 986 1 987 993 1 993 951 1 952 994 1 994 988 1 989 995 1 995 993 1
		 994 996 1 996 990 1 991 997 1 997 995 1 996 998 1 998 992 1 993 999 1 999 949 1 950 1000 1
		 1000 994 1 995 1001 1 1001 999 1 1000 1002 1 1002 996 1 997 1003 1 1003 1001 1 1002 1004 1
		 1004 998 1 999 1005 1 1005 947 1 948 1006 1 1006 1000 1 1001 1007 1 1007 1005 1 1006 1008 1
		 1008 1002 1 1003 1009 1 1009 1007 1 1008 1010 1 1010 1004 1 1005 1011 1 1011 945 1
		 946 1012 1 1012 1006 1;
	setAttr ".ed[1992:2157]" 1007 1013 1 1013 1011 1 1012 1014 1 1014 1008 1 1009 1015 1
		 1015 1013 1 1014 1016 1 1016 1010 1 1011 1017 1 1017 943 1 944 1018 1 1018 1012 1
		 1013 1019 1 1019 1017 1 1018 1020 1 1020 1014 1 1015 1021 1 1021 1019 1 1020 1022 1
		 1022 1016 1 1017 1023 1 1023 940 1 942 1024 1 1024 1018 1 1019 1025 1 1025 1023 1
		 1024 1026 1 1026 1020 1 1021 1027 1 1027 1025 1 1026 1028 1 1028 1022 1 1023 1029 1
		 1029 941 1 1029 1024 1 1025 1030 1 1030 1029 1 1030 1026 1 1027 1031 1 1031 1030 1
		 1031 1028 1 873 1032 1 1032 967 1 968 1033 1 1033 874 1 1032 1034 1 1034 973 1 974 1035 1
		 1035 1033 1 1034 1036 1 1036 979 1 980 1037 1 1037 1035 1 1036 1038 1 1038 985 1
		 986 1039 1 1039 1037 1 1038 1040 1 1040 991 1 992 1041 1 1041 1039 1 1040 1042 1
		 1042 997 1 998 1043 1 1043 1041 1 1042 1044 1 1044 1003 1 1004 1045 1 1045 1043 1
		 1044 1046 1 1046 1009 1 1010 1047 1 1047 1045 1 1046 1048 1 1048 1015 1 1016 1049 1
		 1049 1047 1 1048 1050 1 1050 1021 1 1022 1051 1 1051 1049 1 1050 1052 1 1052 1027 1
		 1028 1053 1 1053 1051 1 1052 1054 1 1054 1031 1 1054 1053 1 871 1055 1 1055 1032 1
		 1033 1056 1 1056 872 1 1055 1057 1 1057 1034 1 1035 1058 1 1058 1056 1 1057 1059 1
		 1059 1036 1 1037 1060 1 1060 1058 1 1059 1061 1 1061 1038 1 1039 1062 1 1062 1060 1
		 1061 1063 1 1063 1040 1 1041 1064 1 1064 1062 1 1063 1065 1 1065 1042 1 1043 1066 1
		 1066 1064 1 1065 1067 1 1067 1044 1 1045 1068 1 1068 1066 1 1067 1069 1 1069 1046 1
		 1047 1070 1 1070 1068 1 1069 1071 1 1071 1048 1 1049 1072 1 1072 1070 1 1071 1073 1
		 1073 1050 1 1051 1074 1 1074 1072 1 1073 1075 1 1075 1052 1 1053 1076 1 1076 1074 1
		 1075 1077 1 1077 1054 1 1077 1076 1 1078 870 1 1056 1078 1 869 1079 1 1079 1055 1
		 1078 1080 1 1080 868 1 1081 1079 1 867 1081 1 1080 1082 1 1082 866 1 1083 1081 1
		 865 1083 1 1082 1084 1 1084 864 1 1085 1083 1 863 1085 1 1084 771 1 772 1085 1 1086 1078 1
		 1058 1086 1 1079 1087 1 1087 1057 1 1086 1088 1 1088 1080 1 1089 1087 1 1081 1089 1
		 1088 1090 1 1090 1082 1 1091 1089 1 1083 1091 1 1090 1092 1;
	setAttr ".ed[2158:2292]" 1092 1084 1 1093 1091 1 1085 1093 1 1092 785 1 786 1093 1
		 1092 1094 1 1094 850 1 851 1095 1 1095 1093 1 1094 1096 1 1096 852 1 853 1097 1 1097 1095 1
		 1096 1098 1 1098 854 1 855 1099 1 1099 1097 1 1098 1100 1 1100 856 1 857 1101 1 1101 1099 1
		 1100 1102 1 1102 858 1 859 1103 1 1103 1101 1 1102 1104 1 1104 860 1 861 1105 1 1105 1103 1
		 1104 1106 1 1106 862 1 1106 1105 1 1090 1107 1 1107 1094 1 1095 1108 1 1108 1091 1
		 1107 1109 1 1109 1096 1 1097 1110 1 1110 1108 1 1109 1111 1 1111 1098 1 1099 1112 1
		 1112 1110 1 1111 1113 1 1113 1100 1 1101 1114 1 1114 1112 1 1113 1115 1 1115 1102 1
		 1103 1116 1 1116 1114 1 1115 1117 1 1117 1104 1 1105 1118 1 1118 1116 1 1117 1119 1
		 1119 1106 1 1119 1118 1 1120 1107 1 1088 1120 1 1108 1121 1 1121 1089 1 1122 1109 1
		 1120 1122 1 1110 1123 1 1123 1121 1 1124 1111 1 1122 1124 1 1112 1125 1 1125 1123 1
		 1126 1113 1 1124 1126 1 1114 1127 1 1127 1125 1 1128 1115 1 1126 1128 1 1116 1129 1
		 1129 1127 1 1130 1117 1 1128 1130 1 1118 1131 1 1131 1129 1 1132 1119 1 1130 1132 1
		 1132 1131 1 1133 1120 1 1086 1133 1 1121 1134 1 1134 1087 1 1060 1133 1 1134 1059 1
		 1135 1133 1 1062 1135 1 1134 1136 1 1136 1061 1 1135 1122 1 1123 1136 1 1137 1124 1
		 1135 1137 1 1125 1138 1 1138 1136 1 1139 1126 1 1137 1139 1 1127 1140 1 1140 1138 1
		 1141 1128 1 1139 1141 1 1129 1142 1 1142 1140 1 1141 1143 1 1143 1130 1 1131 1144 1
		 1144 1142 1 1145 1132 1 1143 1145 1 1145 1144 1 1064 1137 1 1138 1063 1 1066 1139 1
		 1140 1065 1 1068 1141 1 1142 1067 1 1146 1071 1 1067 1146 1 1072 1147 1 1147 1068 1
		 1073 1148 1 1148 1077 1 1148 1074 1 1146 1148 1 1148 1147 1 1144 1146 1 1147 1143 1
		 1145 1148 1;
	setAttr -s 1317 ".n";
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
	setAttr ".n[1162:1316]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20;
	setAttr -s 1146 -ch 4586 ".fc";
	setAttr ".fc[0:499]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 3
		f 4 4 -4 5 6
		mu 0 4 4 0 3 5
		f 4 -2 7 8 9
		mu 0 4 2 1 6 7
		f 4 -7 10 11 12
		mu 0 4 4 5 8 9
		f 4 -12 13 14 15
		mu 0 4 9 8 10 11
		f 4 16 17 -16 18
		mu 0 4 12 13 9 11
		f 4 19 20 -13 -18
		mu 0 4 13 14 4 9
		f 4 21 22 -5 -21
		mu 0 4 14 15 0 4
		f 4 23 -1 -23 24
		mu 0 4 16 1 0 15
		f 4 -24 25 26 -8
		mu 0 4 1 16 17 6
		f 4 -27 27 28 29
		mu 0 4 6 17 18 19
		f 4 -9 -30 30 31
		mu 0 4 7 6 19 20
		f 4 -29 32 33 34
		mu 0 4 19 18 21 22
		f 4 -15 35 36 37
		mu 0 4 11 10 23 24
		f 4 38 -19 -38 39
		mu 0 4 25 12 11 24
		f 4 -31 -35 40 41
		mu 0 4 20 19 22 26
		f 4 -34 42 43 44
		mu 0 4 22 21 27 28
		f 4 -37 45 46 47
		mu 0 4 24 23 29 30
		f 4 -40 -48 48 49
		mu 0 4 25 24 30 31
		f 4 -41 -45 50 51
		mu 0 4 26 22 28 32
		f 4 -44 52 53 54
		mu 0 4 28 27 33 34
		f 4 -47 55 56 57
		mu 0 4 30 29 35 36
		f 4 -49 -58 58 59
		mu 0 4 31 30 36 37
		f 4 -51 -55 60 61
		mu 0 4 32 28 34 38
		f 4 -54 62 63 64
		mu 0 4 34 33 39 40
		f 4 -57 65 66 67
		mu 0 4 36 35 41 42
		f 4 -59 -68 68 69
		mu 0 4 37 36 42 43
		f 4 -61 -65 70 71
		mu 0 4 38 34 40 44
		f 4 -64 72 73 74
		mu 0 4 40 39 45 46
		f 4 -67 75 76 77
		mu 0 4 42 41 47 48
		f 4 -69 -78 78 79
		mu 0 4 43 42 48 49
		f 4 -71 -75 80 81
		mu 0 4 44 40 46 50
		f 4 -74 82 83 84
		mu 0 4 46 45 51 52
		f 4 -77 85 86 87
		mu 0 4 48 47 53 54
		f 4 -79 -88 88 89
		mu 0 4 49 48 54 55
		f 4 -81 -85 90 91
		mu 0 4 50 46 52 56
		f 4 -84 92 93 94
		mu 0 4 52 51 57 58
		f 4 -87 95 96 97
		mu 0 4 54 53 59 60
		f 4 -89 -98 98 99
		mu 0 4 55 54 60 61
		f 4 -91 -95 100 101
		mu 0 4 56 52 58 62
		f 4 -94 102 103 104
		mu 0 4 58 57 63 64
		f 4 -97 105 106 107
		mu 0 4 60 59 65 66
		f 4 -99 -108 108 109
		mu 0 4 61 60 66 67
		f 4 -101 -105 110 111
		mu 0 4 62 58 64 68
		f 4 -104 112 113 114
		mu 0 4 64 63 69 70
		f 4 -107 115 116 117
		mu 0 4 66 65 71 72
		f 4 -109 -118 118 119
		mu 0 4 67 66 72 73
		f 4 -111 -115 120 121
		mu 0 4 68 64 70 74
		f 4 -114 122 123 124
		mu 0 4 70 69 75 76
		f 4 -117 125 126 127
		mu 0 4 72 71 77 78
		f 4 -119 -128 128 129
		mu 0 4 73 72 78 79
		f 4 -121 -125 130 131
		mu 0 4 74 70 76 80
		f 4 132 -131 133 134
		mu 0 4 81 80 76 82
		f 4 135 136 137 -127
		mu 0 4 77 83 84 78
		f 4 138 139 -134 -124
		mu 0 4 75 85 82 76
		f 4 140 -129 -138 141
		mu 0 4 86 79 78 84
		f 4 142 143 144 -140
		mu 0 4 85 87 88 82
		f 4 145 -142 146 147
		mu 0 4 89 86 84 90
		f 4 148 -135 -145 149
		mu 0 4 91 81 82 88
		f 4 150 151 -147 -137
		mu 0 4 83 92 90 84
		f 4 152 -3 153 154
		mu 0 4 93 3 2 94
		f 4 -153 155 156 -6
		mu 0 4 3 93 95 5
		f 4 -154 -10 157 158
		mu 0 4 94 2 7 96
		f 4 -157 159 160 -11
		mu 0 4 5 95 97 8
		f 4 -158 -32 161 162
		mu 0 4 96 7 20 98
		f 4 -161 163 164 -14
		mu 0 4 8 97 99 10
		f 4 -162 -42 165 166
		mu 0 4 98 20 26 100
		f 4 -165 167 168 -36
		mu 0 4 10 99 101 23
		f 4 -166 -52 169 170
		mu 0 4 100 26 32 102
		f 4 -169 171 172 -46
		mu 0 4 23 101 103 29
		f 4 173 -170 -62 174
		mu 0 4 104 102 32 38
		f 4 175 176 -56 -173
		mu 0 4 103 105 35 29
		f 4 -72 177 178 -175
		mu 0 4 38 44 106 104
		f 4 -66 -177 179 180
		mu 0 4 41 35 105 107
		f 4 -82 181 182 -178
		mu 0 4 44 50 108 106
		f 4 -76 -181 183 184
		mu 0 4 47 41 107 109
		f 4 185 186 -182 -92
		mu 0 4 56 110 108 50
		f 4 187 -86 -185 188
		mu 0 4 111 53 47 109
		f 4 189 190 -186 -102
		mu 0 4 62 112 110 56
		f 4 191 -96 -188 192
		mu 0 4 113 59 53 111
		f 4 193 -190 -112 194
		mu 0 4 114 112 62 68
		f 4 195 196 -106 -192
		mu 0 4 113 115 65 59
		f 4 -195 -122 197 198
		mu 0 4 114 68 74 116
		f 4 -197 199 200 -116
		mu 0 4 65 115 117 71
		f 4 -198 -132 201 202
		mu 0 4 116 74 80 118
		f 4 -201 203 204 -126
		mu 0 4 71 117 119 77
		f 4 -202 -133 205 206
		mu 0 4 118 80 81 120
		f 4 -205 207 208 -136
		mu 0 4 77 119 121 83
		f 4 209 210 -206 -149
		mu 0 4 91 122 120 81
		f 4 211 -151 -209 212
		mu 0 4 123 92 83 121
		f 4 213 214 215 216
		mu 0 4 124 125 126 127
		f 4 217 218 219 220
		mu 0 4 128 129 130 131
		f 4 221 -217 222 223
		mu 0 4 132 124 127 133
		f 4 224 225 226 -221
		mu 0 4 131 134 135 128
		f 4 227 228 -214 229
		mu 0 4 136 137 125 124
		f 4 230 231 232 -220
		mu 0 4 130 138 139 131
		f 4 -222 233 234 -230
		mu 0 4 124 132 140 136
		f 4 -225 -233 235 236
		mu 0 4 134 131 139 141
		f 4 237 238 -228 239
		mu 0 4 142 143 137 136
		f 4 240 241 242 -232
		mu 0 4 138 144 145 139
		f 4 243 244 -238 245
		mu 0 4 146 147 143 142
		f 4 246 247 248 -242
		mu 0 4 144 148 149 145
		f 4 249 250 -244 251
		mu 0 4 150 151 147 146
		f 4 252 253 254 -248
		mu 0 4 148 152 153 149
		f 4 255 256 -250 257
		mu 0 4 154 155 151 150
		f 4 258 259 260 -254
		mu 0 4 152 156 157 153
		f 4 261 262 -256 263
		mu 0 4 158 159 155 154
		f 4 264 265 266 -260
		mu 0 4 156 160 161 157
		f 4 267 268 -262 269
		mu 0 4 162 163 159 158
		f 4 270 271 272 -266
		mu 0 4 160 164 165 161
		f 4 273 274 -268 275
		mu 0 4 166 167 163 162
		f 4 276 277 278 -272
		mu 0 4 164 168 169 165
		f 4 279 280 -274 281
		mu 0 4 170 171 167 166
		f 4 282 283 284 -278
		mu 0 4 168 172 173 169
		f 4 285 286 -280 287
		mu 0 4 174 175 171 170
		f 4 288 289 290 -284
		mu 0 4 172 176 177 173
		f 4 291 292 -286 293
		mu 0 4 178 179 175 174
		f 4 294 295 296 -290
		mu 0 4 176 180 181 177
		f 4 297 298 299 -296
		mu 0 4 180 182 183 181
		f 4 300 301 -292 302
		mu 0 4 184 185 179 178
		f 4 303 304 305 -299
		mu 0 4 182 186 187 183
		f 4 306 -301 307 308
		mu 0 4 188 185 184 189
		f 4 309 -309 310 311
		mu 0 4 190 188 189 191
		f 4 312 -312 313 -305
		mu 0 4 186 190 191 187
		f 5 314 -213 315 -219 316
		mu 0 5 192 123 121 130 129
		f 4 -208 317 -231 -316
		mu 0 4 121 119 138 130
		f 4 -204 318 -241 -318
		mu 0 4 119 117 144 138
		f 4 -200 319 -247 -319
		mu 0 4 117 115 148 144
		f 4 -196 320 -253 -320
		mu 0 4 115 113 152 148
		f 4 -193 321 -259 -321
		mu 0 4 113 111 156 152
		f 4 -189 322 -265 -322
		mu 0 4 111 109 160 156
		f 4 -184 323 -271 -323
		mu 0 4 109 107 164 160
		f 4 -180 324 -277 -324
		mu 0 4 107 105 168 164
		f 4 -176 325 -283 -325
		mu 0 4 105 103 172 168
		f 4 -172 326 -289 -326
		mu 0 4 103 101 176 172
		f 4 -168 327 -295 -327
		mu 0 4 101 99 180 176
		f 4 -164 328 -298 -328
		mu 0 4 99 97 182 180
		f 4 -160 329 -304 -329
		mu 0 4 97 95 186 182
		f 4 -156 330 -313 -330
		mu 0 4 95 93 190 186
		f 4 -155 331 -310 -331
		mu 0 4 93 94 188 190
		f 4 -159 332 -307 -332
		mu 0 4 94 96 185 188
		f 4 -333 -163 333 -302
		mu 0 4 185 96 98 179
		f 4 -334 -167 334 -293
		mu 0 4 179 98 100 175
		f 4 -335 -171 335 -287
		mu 0 4 175 100 102 171
		f 4 -336 -174 336 -281
		mu 0 4 171 102 104 167
		f 4 -337 -179 337 -275
		mu 0 4 167 104 106 163
		f 4 -338 -183 338 -269
		mu 0 4 163 106 108 159
		f 4 -339 -187 339 -263
		mu 0 4 159 108 110 155
		f 4 -340 -191 340 -257
		mu 0 4 155 110 112 151
		f 4 -341 -194 341 -251
		mu 0 4 151 112 114 147
		f 4 -342 -199 342 -245
		mu 0 4 147 114 116 143
		f 4 -343 -203 343 -239
		mu 0 4 143 116 118 137
		f 4 -344 -207 344 -229
		mu 0 4 137 118 120 125
		f 5 -345 -211 345 346 -215
		mu 0 5 125 120 122 193 126
		f 4 -235 347 348 -240
		mu 0 4 136 140 194 142
		f 4 -236 -243 349 350
		mu 0 4 141 139 145 195
		f 4 351 -246 -349 352
		mu 0 4 196 146 142 194
		f 4 353 354 -350 -249
		mu 0 4 149 197 195 145
		f 4 355 356 -252 -352
		mu 0 4 196 198 150 146
		f 4 357 -354 -255 358
		mu 0 4 199 197 149 153
		f 4 359 360 -258 -357
		mu 0 4 198 200 154 150
		f 4 361 -359 -261 362
		mu 0 4 201 199 153 157
		f 4 363 364 -264 -361
		mu 0 4 200 202 158 154
		f 4 365 -363 -267 366
		mu 0 4 203 201 157 161
		f 4 367 368 -270 -365
		mu 0 4 202 204 162 158
		f 4 369 -367 -273 370
		mu 0 4 205 203 161 165
		f 4 371 372 -276 -369
		mu 0 4 204 206 166 162
		f 4 373 -371 -279 374
		mu 0 4 207 205 165 169
		f 4 375 376 -282 -373
		mu 0 4 206 208 170 166
		f 4 377 -375 -285 378
		mu 0 4 209 207 169 173
		f 4 379 -288 -377 380
		mu 0 4 210 174 170 208
		f 4 381 382 -379 -291
		mu 0 4 177 211 209 173
		f 4 -380 383 384 -294
		mu 0 4 174 210 212 178
		f 4 -382 -297 385 386
		mu 0 4 211 177 181 213
		f 4 -385 387 388 -303
		mu 0 4 178 212 214 184
		f 4 -386 -300 389 390
		mu 0 4 213 181 183 215
		f 4 -389 391 392 -308
		mu 0 4 184 214 216 189
		f 4 -390 -306 393 394
		mu 0 4 215 183 187 217
		f 4 395 -311 -393 396
		mu 0 4 218 191 189 216
		f 4 -396 397 -394 -314
		mu 0 4 191 218 217 187
		f 4 398 399 400 -397
		mu 0 4 216 219 220 218
		f 4 401 -398 -401 402
		mu 0 4 221 217 218 220
		f 4 -399 -392 403 404
		mu 0 4 219 216 214 222
		f 4 -395 -402 405 406
		mu 0 4 215 217 221 223
		f 4 -224 407 408 409
		mu 0 4 132 133 224 225
		f 4 -226 410 411 412
		mu 0 4 135 134 226 227
		f 4 -234 -410 413 414
		mu 0 4 140 132 225 228
		f 4 -237 415 416 -411
		mu 0 4 134 141 229 226
		f 4 -348 -415 417 418
		mu 0 4 194 140 228 230
		f 4 -351 419 420 -416
		mu 0 4 141 195 231 229
		f 4 -353 -419 421 422
		mu 0 4 196 194 230 232
		f 4 -355 423 424 -420
		mu 0 4 195 197 233 231
		f 4 -356 -423 425 426
		mu 0 4 198 196 232 234
		f 4 -358 427 428 -424
		mu 0 4 197 199 235 233
		f 4 -360 -427 429 430
		mu 0 4 200 198 234 236
		f 4 -362 431 432 -428
		mu 0 4 199 201 237 235
		f 4 -364 -431 433 434
		mu 0 4 202 200 236 238
		f 4 -366 435 436 -432
		mu 0 4 201 203 239 237
		f 4 -368 -435 437 438
		mu 0 4 204 202 238 240
		f 4 -370 439 440 -436
		mu 0 4 203 205 241 239
		f 4 -372 -439 441 442
		mu 0 4 206 204 240 242
		f 4 -374 443 444 -440
		mu 0 4 205 207 243 241
		f 4 -376 -443 445 446
		mu 0 4 208 206 242 244
		f 4 -378 447 448 -444
		mu 0 4 207 209 245 243
		f 4 -381 -447 449 450
		mu 0 4 210 208 244 246
		f 4 -383 451 452 -448
		mu 0 4 209 211 247 245
		f 4 -452 -387 453 454
		mu 0 4 247 211 213 248
		f 4 455 456 -384 -451
		mu 0 4 246 249 212 210
		f 4 -454 -391 -407 457
		mu 0 4 248 213 215 223
		f 4 458 -404 -388 -457
		mu 0 4 249 222 214 212
		f 4 459 460 461 -409
		mu 0 4 224 250 251 225
		f 4 462 -412 463 464
		mu 0 4 252 227 226 253
		f 4 465 -461 466 467
		mu 0 4 254 251 250 255
		f 4 468 469 470 -465
		mu 0 4 253 256 257 252
		f 4 471 -468 472 473
		mu 0 4 258 254 255 259
		f 4 474 475 476 -470
		mu 0 4 256 260 261 257
		f 4 477 -474 478 479
		mu 0 4 262 258 259 263
		f 4 480 481 482 -476
		mu 0 4 260 264 265 261
		f 4 483 484 485 -480
		mu 0 4 263 266 267 262
		f 4 486 -482 487 488
		mu 0 4 268 265 264 269
		f 4 -485 489 490 491
		mu 0 4 267 266 270 271
		f 4 492 -489 493 494
		mu 0 4 272 268 269 273
		f 4 495 496 -418 497
		mu 0 4 274 275 230 228
		f 4 498 499 -421 500
		mu 0 4 276 277 229 231
		f 4 501 502 -422 -497
		mu 0 4 275 278 232 230
		f 4 503 -501 -425 504
		mu 0 4 279 276 231 233
		f 4 505 506 -426 -503
		mu 0 4 278 280 234 232
		f 4 507 -505 -429 508
		mu 0 4 281 279 233 235
		f 4 509 -498 -414 -462
		mu 0 4 251 274 228 225
		f 4 510 -464 -417 -500
		mu 0 4 277 253 226 229
		f 4 511 -466 512 513
		mu 0 4 282 251 254 283
		f 4 514 515 516 -469
		mu 0 4 253 284 285 256
		f 4 -512 517 518 -510
		mu 0 4 251 282 286 274
		f 4 -515 -511 519 520
		mu 0 4 284 253 277 287
		f 4 521 -513 -472 522
		mu 0 4 288 283 254 258
		f 4 523 524 -475 -517
		mu 0 4 285 289 260 256
		f 4 525 -523 -478 526
		mu 0 4 290 288 258 262
		f 4 527 528 -481 -525
		mu 0 4 289 291 264 260
		f 4 529 530 -527 -486
		mu 0 4 267 292 290 262
		f 4 531 -488 -529 532
		mu 0 4 293 269 264 291
		f 4 -530 -492 533 534
		mu 0 4 292 267 271 294
		f 4 -532 535 536 -494
		mu 0 4 269 293 295 273
		f 4 537 538 -496 -519
		mu 0 4 286 296 275 274
		f 4 539 -520 -499 540
		mu 0 4 297 287 277 276
		f 4 541 542 -502 -539
		mu 0 4 296 298 278 275
		f 4 543 -541 -504 544
		mu 0 4 299 297 276 279
		f 4 545 546 -506 -543
		mu 0 4 298 300 280 278
		f 4 547 -545 -508 548
		mu 0 4 301 299 279 281
		f 4 549 550 -430 -507
		mu 0 4 280 302 236 234
		f 4 551 -509 -433 552
		mu 0 4 303 281 235 237
		f 4 553 554 -434 -551
		mu 0 4 302 304 238 236
		f 4 555 -553 -437 556
		mu 0 4 305 303 237 239
		f 4 557 558 -438 -555
		mu 0 4 304 306 240 238
		f 4 559 -557 -441 560
		mu 0 4 307 305 239 241
		f 4 561 562 -442 -559
		mu 0 4 306 308 242 240
		f 4 563 -561 -445 564
		mu 0 4 309 307 241 243
		f 4 565 566 -446 -563
		mu 0 4 308 310 244 242
		f 4 567 -565 -449 568
		mu 0 4 311 309 243 245
		f 4 569 570 -450 -567
		mu 0 4 310 312 246 244
		f 4 571 -569 -453 572
		mu 0 4 313 311 245 247
		f 4 -571 573 574 -456
		mu 0 4 246 312 314 249
		f 4 -573 -455 575 576
		mu 0 4 313 247 248 315
		f 4 -575 577 578 -459
		mu 0 4 249 314 316 222
		f 4 -576 -458 579 580
		mu 0 4 315 248 223 317
		f 4 -405 -579 581 582
		mu 0 4 219 222 316 318
		f 4 -580 -406 583 584
		mu 0 4 317 223 221 319
		f 4 -583 585 586 -400
		mu 0 4 219 318 320 220
		f 4 -584 -403 -587 587
		mu 0 4 319 221 220 320
		f 4 588 589 -550 -547
		mu 0 4 300 321 302 280
		f 4 590 -549 -552 591
		mu 0 4 322 301 281 303
		f 4 592 593 -554 -590
		mu 0 4 321 323 304 302
		f 4 594 -592 -556 595
		mu 0 4 324 322 303 305
		f 4 596 597 -558 -594
		mu 0 4 323 325 306 304
		f 4 598 -596 -560 599
		mu 0 4 326 324 305 307
		f 4 600 601 -562 -598
		mu 0 4 325 327 308 306
		f 4 602 -600 -564 603
		mu 0 4 328 326 307 309
		f 4 604 605 -566 -602
		mu 0 4 327 329 310 308
		f 4 606 -604 -568 607
		mu 0 4 330 328 309 311
		f 4 608 609 -570 -606
		mu 0 4 329 331 312 310
		f 4 610 -608 -572 611
		mu 0 4 332 330 311 313
		f 4 -610 612 613 -574
		mu 0 4 312 331 333 314
		f 4 -612 -577 614 615
		mu 0 4 332 313 315 334
		f 4 616 617 618 -586
		mu 0 4 318 335 336 320
		f 4 619 -588 -619 620
		mu 0 4 337 319 320 336
		f 4 -615 -581 621 622
		mu 0 4 334 315 317 338
		f 4 623 624 -578 -614
		mu 0 4 333 339 316 314
		f 4 -622 -585 -620 625
		mu 0 4 338 317 319 337
		f 4 626 -617 -582 -625
		mu 0 4 339 335 318 316
		f 4 627 628 629 -618
		mu 0 4 335 340 341 336
		f 4 630 -621 -630 631
		mu 0 4 342 337 336 341
		f 4 -629 632 633 634
		mu 0 4 341 340 343 344
		f 4 -632 -635 635 636
		mu 0 4 342 341 344 345
		f 4 -634 637 638 639
		mu 0 4 344 343 346 347
		f 4 -636 -640 640 641
		mu 0 4 345 344 347 348
		f 4 -639 642 643 644
		mu 0 4 347 346 349 350
		f 4 -641 -645 645 646
		mu 0 4 348 347 350 351
		f 4 -644 647 648 649
		mu 0 4 350 349 352 353
		f 4 -646 -650 650 651
		mu 0 4 351 350 353 354
		f 4 -649 652 653 654
		mu 0 4 353 352 355 356
		f 4 -651 -655 655 656
		mu 0 4 354 353 356 357
		f 4 -654 657 658 659
		mu 0 4 356 355 358 359
		f 4 -656 -660 660 661
		mu 0 4 357 356 359 360
		f 4 -659 662 663 664
		mu 0 4 359 358 361 362
		f 4 -661 -665 665 666
		mu 0 4 360 359 362 363
		f 4 667 668 669 670
		mu 0 4 364 365 366 367
		f 4 671 -671 672 673
		mu 0 4 368 364 367 369
		f 4 674 675 676 677
		mu 0 4 370 371 372 373
		f 4 678 -678 679 680
		mu 0 4 374 370 373 375
		f 4 681 682 683 684
		mu 0 4 376 377 378 379
		f 4 685 -685 686 687
		mu 0 4 380 376 379 381
		f 4 -684 688 689 690
		mu 0 4 379 378 382 383
		f 4 -687 -691 691 692
		mu 0 4 381 379 383 384
		f 4 -690 693 694 695
		mu 0 4 383 382 385 386
		f 4 -692 -696 696 697
		mu 0 4 384 383 386 387
		f 4 -628 -627 698 699
		mu 0 4 340 335 339 388
		f 4 -626 -631 700 701
		mu 0 4 338 337 342 389
		f 4 -699 -624 702 703
		mu 0 4 388 339 333 390
		f 4 -623 -702 704 705
		mu 0 4 334 338 389 391
		f 4 -633 -700 706 707
		mu 0 4 343 340 388 392
		f 4 708 709 -701 -637
		mu 0 4 345 393 389 342
		f 4 -707 -704 710 711
		mu 0 4 392 388 390 394
		f 4 -638 -708 712 713
		mu 0 4 346 343 392 395
		f 4 714 715 -709 -642
		mu 0 4 348 396 393 345
		f 4 -713 -712 716 717
		mu 0 4 395 392 394 397
		f 4 -643 -714 718 719
		mu 0 4 349 346 395 398
		f 4 720 721 -715 -647
		mu 0 4 351 399 396 348
		f 4 -719 -718 722 723
		mu 0 4 398 395 397 400
		f 4 -648 -720 724 725
		mu 0 4 352 349 398 401
		f 4 726 727 -721 -652
		mu 0 4 354 402 399 351
		f 4 -725 -724 728 729
		mu 0 4 401 398 400 403
		f 4 -653 -726 730 731
		mu 0 4 355 352 401 404
		f 4 732 733 -727 -657
		mu 0 4 357 405 402 354
		f 4 -731 -730 734 735
		mu 0 4 404 401 403 406
		f 4 -658 -732 736 737
		mu 0 4 358 355 404 407
		f 4 738 739 -733 -662
		mu 0 4 360 408 405 357
		f 4 -737 -736 740 741
		mu 0 4 407 404 406 409
		f 4 -663 -738 742 743
		mu 0 4 361 358 407 410
		f 4 744 745 -739 -667
		mu 0 4 363 411 408 360
		f 4 -743 -742 746 747
		mu 0 4 410 407 409 412
		f 4 -669 748 749 750
		mu 0 4 366 365 413 414
		f 4 751 752 753 -674
		mu 0 4 369 415 416 368
		f 4 -750 754 755 756
		mu 0 4 414 413 417 418
		f 4 -676 757 758 759
		mu 0 4 372 371 419 420
		f 4 760 761 762 -681
		mu 0 4 375 421 422 374
		f 4 -759 763 764 765
		mu 0 4 420 419 423 424
		f 4 -683 766 767 768
		mu 0 4 378 377 425 426
		f 4 769 770 771 -688
		mu 0 4 381 427 428 380
		f 4 -768 772 773 774
		mu 0 4 426 425 429 430
		f 4 -689 -769 775 776
		mu 0 4 382 378 426 431
		f 4 777 778 -770 -693
		mu 0 4 384 432 427 381
		f 4 -776 -775 779 780
		mu 0 4 431 426 430 433
		f 4 -777 781 782 -694
		mu 0 4 382 431 434 385
		f 4 -778 -698 783 784
		mu 0 4 432 384 387 435
		f 4 -781 785 786 -782
		mu 0 4 431 433 436 434
		f 4 -703 -613 787 788
		mu 0 4 390 333 331 437
		f 4 -616 -706 789 790
		mu 0 4 332 334 391 438
		f 4 791 792 -705 -710
		mu 0 4 393 439 391 389
		f 4 -711 -789 793 794
		mu 0 4 394 390 437 440
		f 4 795 796 -790 -793
		mu 0 4 439 441 438 391
		f 4 797 798 -792 -716
		mu 0 4 396 442 439 393
		f 4 -717 -795 799 800
		mu 0 4 397 394 440 443
		f 4 801 802 -796 -799
		mu 0 4 442 444 441 439
		f 4 803 804 -798 -722
		mu 0 4 399 445 442 396
		f 4 -723 -801 805 806
		mu 0 4 400 397 443 446
		f 4 807 808 -802 -805
		mu 0 4 445 447 444 442
		f 4 809 810 -804 -728
		mu 0 4 402 448 445 399
		f 4 -729 -807 811 812
		mu 0 4 403 400 446 449
		f 4 813 814 -808 -811
		mu 0 4 448 450 447 445
		f 4 815 816 -810 -734
		mu 0 4 405 451 448 402
		f 4 -735 -813 817 818
		mu 0 4 406 403 449 452
		f 4 819 820 -814 -817
		mu 0 4 451 453 450 448
		f 4 821 822 -816 -740
		mu 0 4 408 454 451 405
		f 4 -741 -819 823 824
		mu 0 4 409 406 452 455
		f 4 825 826 -820 -823
		mu 0 4 454 456 453 451
		f 4 827 828 -822 -746
		mu 0 4 411 457 454 408
		f 4 -747 -825 829 830
		mu 0 4 412 409 455 458
		f 4 831 832 -826 -829
		mu 0 4 457 459 456 454
		f 4 833 834 835 -753
		mu 0 4 415 460 461 416
		f 4 -756 836 837 838
		mu 0 4 418 417 462 463
		f 4 839 840 841 -835
		mu 0 4 460 464 465 461
		f 4 842 843 844 -762
		mu 0 4 421 466 467 422
		f 4 -765 845 846 847
		mu 0 4 424 423 468 469
		f 4 848 849 850 -844
		mu 0 4 466 470 471 467
		f 4 851 852 853 -771
		mu 0 4 427 472 473 428
		f 4 -774 854 855 856
		mu 0 4 430 429 474 475
		f 4 857 858 859 -853
		mu 0 4 472 476 477 473
		f 4 860 861 -852 -779
		mu 0 4 432 478 472 427
		f 4 -780 -857 862 863
		mu 0 4 433 430 475 479
		f 4 864 865 -858 -862
		mu 0 4 478 480 476 472
		f 4 -861 -785 866 867
		mu 0 4 478 432 435 481
		f 4 -864 868 869 -786
		mu 0 4 433 479 482 436
		f 4 -865 -868 870 871
		mu 0 4 480 478 481 483
		f 4 -788 -609 872 873
		mu 0 4 437 331 329 484
		f 4 -791 874 875 -611
		mu 0 4 332 438 485 330
		f 4 -873 -605 876 877
		mu 0 4 484 329 327 486
		f 4 -876 878 879 -607
		mu 0 4 330 485 487 328
		f 4 880 881 -877 -601
		mu 0 4 325 488 486 327
		f 4 882 -603 -880 883
		mu 0 4 489 326 328 487
		f 4 -514 884 885 886
		mu 0 4 282 283 490 491
		f 4 -516 887 888 889
		mu 0 4 285 284 492 493
		f 4 -518 -887 890 891
		mu 0 4 286 282 491 494
		f 4 -521 892 893 -888
		mu 0 4 284 287 495 492
		f 4 -522 894 895 -885
		mu 0 4 283 288 496 490
		f 4 -524 -890 896 897
		mu 0 4 289 285 493 497
		f 4 -526 898 899 -895
		mu 0 4 288 290 498 496
		f 4 -528 -898 900 901
		mu 0 4 291 289 497 499
		f 4 -531 902 903 -899
		mu 0 4 290 292 500 498
		f 4 -533 -902 904 905
		mu 0 4 293 291 499 501
		f 4 -903 -535 906 907
		mu 0 4 500 292 294 502
		f 4 908 909 -536 -906
		mu 0 4 501 503 295 293
		f 4 -538 -892 910 911
		mu 0 4 296 286 494 504
		f 4 -540 912 913 -893
		mu 0 4 287 297 505 495
		f 4 -542 -912 914 915
		mu 0 4 298 296 504 506
		f 4 -544 916 917 -913
		mu 0 4 297 299 507 505
		f 4 -546 -916 918 919
		mu 0 4 300 298 506 508
		f 4 -548 920 921 -917
		mu 0 4 299 301 509 507
		f 4 -589 -920 922 923
		mu 0 4 321 300 508 510
		f 4 -591 924 925 -921
		mu 0 4 301 322 511 509
		f 4 -593 -924 926 927
		mu 0 4 323 321 510 512
		f 4 -595 928 929 -925
		mu 0 4 322 324 513 511
		f 4 -597 -928 930 -881
		mu 0 4 325 323 512 488
		f 4 -599 -883 931 -929
		mu 0 4 324 326 489 513
		f 4 932 933 -794 -874
		mu 0 4 484 514 440 437
		f 4 934 -875 -797 935
		mu 0 4 515 485 438 441
		f 4 936 937 938 939
		mu 0 4 516 517 518 519
		f 4 940 941 942 943
		mu 0 4 520 521 522 523
		f 4 -934 944 945 -800
		mu 0 4 440 514 517 443
		f 4 -936 -803 946 947
		mu 0 4 515 441 444 520
		f 4 -945 948 949 -938
		mu 0 4 517 514 524 518
		f 4 -948 -944 950 951
		mu 0 4 515 520 523 525
		f 4 952 -949 -933 -878
		mu 0 4 486 524 514 484
		f 4 953 -879 -935 -952
		mu 0 4 525 487 485 515
		f 4 -953 -882 954 -950
		mu 0 4 524 486 488 518
		f 4 -954 -951 955 -884
		mu 0 4 487 525 523 489
		f 4 956 -939 -955 957
		mu 0 4 526 519 518 488
		f 4 958 959 -956 -943
		mu 0 4 522 527 489 523
		f 4 -958 -931 960 961
		mu 0 4 526 488 512 528
		f 4 -960 962 963 -932
		mu 0 4 489 527 529 513
		f 4 -806 -946 -937 964
		mu 0 4 446 443 517 516
		f 4 -809 965 -941 -947
		mu 0 4 444 447 521 520
		f 4 966 967 -961 -927
		mu 0 4 510 530 528 512
		f 4 968 -930 -964 969
		mu 0 4 531 511 513 529
		f 4 -967 -923 970 971
		mu 0 4 530 510 508 532
		f 4 -969 972 973 -926
		mu 0 4 511 531 533 509
		f 4 -971 -919 974 975
		mu 0 4 532 508 506 534
		f 4 -974 976 977 -922
		mu 0 4 509 533 535 507
		f 4 978 979 -975 -915
		mu 0 4 504 536 534 506
		f 4 980 -918 -978 981
		mu 0 4 537 505 507 535
		f 4 -979 -911 982 983
		mu 0 4 536 504 494 538
		f 4 -981 984 985 -914
		mu 0 4 505 537 539 495
		f 4 986 987 -983 -891
		mu 0 4 491 540 538 494
		f 4 988 -894 -986 989
		mu 0 4 541 492 495 539
		f 4 -987 -886 990 991
		mu 0 4 540 491 490 542
		f 4 -989 992 993 -889
		mu 0 4 492 541 543 493
		f 4 994 995 -991 -896
		mu 0 4 496 544 542 490
		f 4 996 -897 -994 997
		mu 0 4 545 497 493 543
		f 4 998 999 -995 -900
		mu 0 4 498 546 544 496
		f 4 1000 -901 -997 1001
		mu 0 4 547 499 497 545
		f 4 1002 1003 -999 -904
		mu 0 4 500 548 546 498
		f 4 1004 -905 -1001 1005
		mu 0 4 549 501 499 547
		f 4 -1003 -908 1006 1007
		mu 0 4 548 500 502 550
		f 4 -1005 1008 1009 -909
		mu 0 4 501 549 551 503
		f 4 1010 1011 -812 -965
		mu 0 4 516 552 449 446
		f 4 1012 -966 -815 1013
		mu 0 4 553 521 447 450
		f 4 -818 -1012 1014 1015
		mu 0 4 452 449 552 554
		f 4 -821 1016 1017 -1014
		mu 0 4 450 453 555 553
		f 4 1018 1019 -1011 -940
		mu 0 4 519 556 552 516
		f 4 1020 -942 -1013 1021
		mu 0 4 557 522 521 553
		f 4 1022 1023 -1015 -1020
		mu 0 4 556 558 554 552
		f 4 1024 -1022 -1018 1025
		mu 0 4 559 557 553 555
		f 4 -957 -962 1026 -1019
		mu 0 4 519 526 528 556
		f 4 -959 -1021 1027 -963
		mu 0 4 527 522 557 529
		f 4 -1027 -968 1028 -1023
		mu 0 4 556 528 530 558
		f 4 -1028 -1025 1029 -970
		mu 0 4 529 557 559 531
		f 4 -1029 -972 1030 1031
		mu 0 4 558 530 532 560
		f 4 -1030 1032 1033 -973
		mu 0 4 531 559 561 533
		f 4 1034 1035 -1024 -1032
		mu 0 4 560 562 554 558
		f 4 1036 -1033 -1026 1037
		mu 0 4 563 561 559 555
		f 4 1038 -824 -1016 -1036
		mu 0 4 562 455 452 554
		f 4 1039 -1038 -1017 -827
		mu 0 4 456 563 555 453
		f 4 -1031 -976 1040 1041
		mu 0 4 560 532 534 564
		f 4 -1034 1042 1043 -977
		mu 0 4 533 561 565 535
		f 4 -1035 -1042 1044 1045
		mu 0 4 562 560 564 566
		f 4 -1037 1046 1047 -1043
		mu 0 4 561 563 567 565
		f 4 -1039 -1046 1048 -830
		mu 0 4 455 562 566 458
		f 4 -1040 -833 1049 -1047
		mu 0 4 563 456 459 567
		f 4 1050 -832 1051 -842
		mu 0 4 465 459 457 461
		f 4 -1052 -828 1052 -836
		mu 0 4 461 457 411 416
		f 4 -1053 -745 1053 -754
		mu 0 4 416 411 363 368
		f 4 -666 1054 -672 -1054
		mu 0 4 363 362 364 368
		f 4 -664 1055 -668 -1055
		mu 0 4 362 361 365 364
		f 4 -1056 -744 1056 -749
		mu 0 4 365 361 410 413
		f 4 -1057 -748 1057 -755
		mu 0 4 413 410 412 417
		f 4 -1058 -831 1058 -837
		mu 0 4 417 412 458 462
		f 4 1059 -840 1060 -851
		mu 0 4 471 464 460 467
		f 4 -1061 -834 1061 -845
		mu 0 4 467 460 415 422
		f 4 -1062 -752 1062 -763
		mu 0 4 422 415 369 374
		f 4 -673 1063 -679 -1063
		mu 0 4 369 367 370 374
		f 4 -670 1064 -675 -1064
		mu 0 4 367 366 371 370
		f 4 -1065 -751 1065 -758
		mu 0 4 371 366 414 419;
	setAttr ".fc[500:999]"
		f 4 -1066 -757 1066 -764
		mu 0 4 419 414 418 423
		f 4 -1067 -839 1067 -846
		mu 0 4 423 418 463 468
		f 4 -1041 -980 1068 1069
		mu 0 4 564 534 536 568
		f 4 -1044 1070 1071 -982
		mu 0 4 535 565 569 537
		f 4 -1045 -1070 1072 1073
		mu 0 4 566 564 568 570
		f 4 -1048 1074 1075 -1071
		mu 0 4 565 567 571 569
		f 4 -1049 -1074 1076 -1059
		mu 0 4 458 566 570 462
		f 4 -1050 -1051 1077 -1075
		mu 0 4 567 459 465 571
		f 4 -1069 -984 1078 1079
		mu 0 4 568 536 538 572
		f 4 -1072 1080 1081 -985
		mu 0 4 537 569 573 539
		f 4 -1073 -1080 1082 1083
		mu 0 4 570 568 572 574
		f 4 -1076 1084 1085 -1081
		mu 0 4 569 571 575 573
		f 4 -1077 -1084 1086 -838
		mu 0 4 462 570 574 463
		f 4 -1078 -841 1087 -1085
		mu 0 4 571 465 464 575
		f 4 -1079 -988 1088 1089
		mu 0 4 572 538 540 576
		f 4 -1082 1090 1091 -990
		mu 0 4 539 573 577 541
		f 4 -1083 -1090 1092 1093
		mu 0 4 574 572 576 578
		f 4 -1086 1094 1095 -1091
		mu 0 4 573 575 579 577
		f 4 -1087 -1094 1096 -1068
		mu 0 4 463 574 578 468
		f 4 -1088 -1060 1097 -1095
		mu 0 4 575 464 471 579
		f 4 -1089 -992 1098 1099
		mu 0 4 576 540 542 580
		f 4 -1092 1100 1101 -993
		mu 0 4 541 577 581 543
		f 4 -1093 -1100 1102 1103
		mu 0 4 578 576 580 582
		f 4 -1096 1104 1105 -1101
		mu 0 4 577 579 583 581
		f 4 -1097 -1104 1106 -847
		mu 0 4 468 578 582 469
		f 4 -1098 -850 1107 -1105
		mu 0 4 579 471 470 583
		f 4 1108 -849 1109 -860
		mu 0 4 477 470 466 473
		f 4 -1110 -843 1110 -854
		mu 0 4 473 466 421 428
		f 4 -1111 -761 1111 -772
		mu 0 4 428 421 375 380
		f 4 -680 1112 -686 -1112
		mu 0 4 375 373 376 380
		f 4 -677 1113 -682 -1113
		mu 0 4 373 372 377 376
		f 4 -1114 -760 1114 -767
		mu 0 4 377 372 420 425
		f 4 -1115 -766 1115 -773
		mu 0 4 425 420 424 429
		f 4 -1116 -848 1116 -855
		mu 0 4 429 424 469 474
		f 4 -1099 -996 1117 1118
		mu 0 4 580 542 544 584
		f 4 -1102 1119 1120 -998
		mu 0 4 543 581 585 545
		f 4 -1103 -1119 1121 1122
		mu 0 4 582 580 584 586
		f 4 -1106 1123 1124 -1120
		mu 0 4 581 583 587 585
		f 4 -1107 -1123 1125 -1117
		mu 0 4 469 582 586 474
		f 4 -1108 -1109 1126 -1124
		mu 0 4 583 470 477 587
		f 4 -1118 -1000 1127 1128
		mu 0 4 584 544 546 588
		f 4 -1121 1129 1130 -1002
		mu 0 4 545 585 589 547
		f 4 -1122 -1129 1131 1132
		mu 0 4 586 584 588 590
		f 4 -1125 1133 1134 -1130
		mu 0 4 585 587 591 589
		f 4 -1126 -1133 1135 -856
		mu 0 4 474 586 590 475
		f 4 -1127 -859 1136 -1134
		mu 0 4 587 477 476 591
		f 4 -1128 -1004 1137 1138
		mu 0 4 588 546 548 592
		f 4 -1131 1139 1140 -1006
		mu 0 4 547 589 593 549
		f 4 -1132 -1139 1141 1142
		mu 0 4 590 588 592 594
		f 4 -1135 1143 1144 -1140
		mu 0 4 589 591 595 593
		f 4 -1136 -1143 1145 -863
		mu 0 4 475 590 594 479
		f 4 -1137 -866 1146 -1144
		mu 0 4 591 476 480 595
		f 4 -1138 -1008 1147 1148
		mu 0 4 592 548 550 596
		f 4 -1141 1149 1150 -1009
		mu 0 4 549 593 597 551
		f 4 -1142 -1149 1151 1152
		mu 0 4 594 592 596 598
		f 4 -1145 1153 1154 -1150
		mu 0 4 593 595 599 597
		f 4 -1146 -1153 1155 -869
		mu 0 4 479 594 598 482
		f 4 -1147 -872 1156 -1154
		mu 0 4 595 480 483 599
		f 4 -25 1157 1158 1159
		mu 0 4 600 601 602 603
		f 4 -22 1160 1161 -1158
		mu 0 4 601 604 605 602
		f 4 -1159 1162 1163 1164
		mu 0 4 606 607 608 609
		f 4 -1162 1165 1166 -1163
		mu 0 4 607 610 611 608
		f 4 -26 -1160 1167 1168
		mu 0 4 612 600 603 613
		f 4 -20 1169 1170 -1161
		mu 0 4 604 614 615 605
		f 4 -1168 -1165 1171 1172
		mu 0 4 616 606 609 617
		f 4 -1171 1173 1174 -1166
		mu 0 4 610 618 619 611
		f 4 1175 1176 -28 -1169
		mu 0 4 613 620 621 612
		f 4 1177 -1170 -17 1178
		mu 0 4 622 615 614 623
		f 4 -1176 -1173 1179 1180
		mu 0 4 624 616 617 625
		f 4 -1178 1181 1182 -1174
		mu 0 4 618 626 627 619
		f 4 1183 1184 -33 -1177
		mu 0 4 620 628 629 621
		f 4 1185 -1179 -39 1186
		mu 0 4 630 622 623 631
		f 4 -1184 -1181 1187 1188
		mu 0 4 632 624 625 633
		f 4 -1186 1189 1190 -1182
		mu 0 4 626 634 635 627
		f 4 1191 1192 -43 -1185
		mu 0 4 628 636 637 629
		f 4 1193 -1187 -50 1194
		mu 0 4 638 630 631 639
		f 4 1195 1196 -1192 -1189
		mu 0 4 633 640 641 632
		f 4 1197 -1190 -1194 1198
		mu 0 4 642 635 634 643
		f 4 1199 1200 -1172 -1164
		mu 0 4 608 644 617 609
		f 4 -1200 -1167 -1175 1201
		mu 0 4 644 608 611 619
		f 4 -53 -1193 1202 1203
		mu 0 4 645 637 636 646
		f 4 -60 1204 1205 -1195
		mu 0 4 639 647 648 638
		f 4 1206 1207 -63 -1204
		mu 0 4 646 649 650 645
		f 4 1208 -1205 -70 1209
		mu 0 4 651 648 647 652
		f 4 1210 1211 -73 -1208
		mu 0 4 649 653 654 650
		f 4 1212 -1210 -80 1213
		mu 0 4 655 651 652 656
		f 4 1214 1215 -83 -1212
		mu 0 4 653 657 658 654
		f 4 1216 -1214 -90 1217
		mu 0 4 659 655 656 660
		f 4 1218 1219 -93 -1216
		mu 0 4 657 661 662 658
		f 4 1220 -1218 -100 1221
		mu 0 4 663 659 660 664
		f 4 1222 1223 -103 -1220
		mu 0 4 661 665 666 662
		f 4 1224 -1222 -110 1225
		mu 0 4 667 663 664 668
		f 4 -113 -1224 1226 1227
		mu 0 4 669 666 665 670
		f 4 -120 1228 1229 -1226
		mu 0 4 668 671 672 667
		f 4 1230 1231 -123 -1228
		mu 0 4 670 673 674 669
		f 4 1232 -1229 -130 1233
		mu 0 4 675 672 671 676
		f 4 -139 -1232 1234 1235
		mu 0 4 677 674 673 678
		f 4 -141 1236 1237 -1234
		mu 0 4 676 679 680 675
		f 4 1238 1239 -143 -1236
		mu 0 4 678 681 682 677
		f 4 1240 -1237 -146 1241
		mu 0 4 683 680 679 684
		f 4 1242 1243 -144 -1240
		mu 0 4 685 686 687 688
		f 4 1244 -1242 -148 1245
		mu 0 4 689 690 691 692
		f 4 -150 -1244 1246 1247
		mu 0 4 693 687 686 694
		f 4 -152 1248 1249 -1246
		mu 0 4 692 695 696 689
		f 4 1250 -210 -1248 1251
		mu 0 4 697 698 693 694
		f 4 1252 1253 -1249 -212
		mu 0 4 699 700 696 695
		f 4 1254 -346 -1251 1255
		mu 0 4 701 702 698 697
		f 4 1256 1257 -1253 -315
		mu 0 4 703 704 700 699
		f 4 -1255 1258 1259 -347
		mu 0 4 702 701 705 706
		f 4 -1257 -317 1260 1261
		mu 0 4 704 703 707 708
		f 4 1262 -216 -1260 1263
		mu 0 4 709 710 706 705
		f 4 1264 1265 -1261 -218
		mu 0 4 711 712 708 707
		f 4 1266 -223 -1263 1267
		mu 0 4 713 714 710 709
		f 4 1268 1269 -1265 -227
		mu 0 4 715 716 712 711
		f 4 -1267 1270 1271 -408
		mu 0 4 714 713 717 718
		f 4 -1269 -413 1272 1273
		mu 0 4 716 715 719 720
		f 4 1274 -460 -1272 1275
		mu 0 4 721 722 718 717
		f 4 1276 1277 -1273 -463
		mu 0 4 723 724 720 719
		f 4 1278 1279 -467 -1275
		mu 0 4 721 725 726 722
		f 4 1280 -1277 -471 1281
		mu 0 4 727 724 723 728
		f 4 1282 1283 -473 -1280
		mu 0 4 725 729 730 726
		f 4 1284 -1282 -477 1285
		mu 0 4 731 727 728 732
		f 4 1286 1287 -479 -1284
		mu 0 4 729 733 734 730
		f 4 1288 -1286 -483 1289
		mu 0 4 735 731 732 736
		f 4 1290 1291 -484 -1288
		mu 0 4 733 737 738 734
		f 4 1292 -1290 -487 1293
		mu 0 4 739 735 736 740
		f 4 -490 -1292 1294 1295
		mu 0 4 741 738 737 742
		f 4 -493 1296 1297 -1294
		mu 0 4 740 743 744 739
		f 4 1298 1299 1300 -1201
		mu 0 4 644 745 746 617
		f 4 -1299 -1202 1301 1302
		mu 0 4 745 644 619 747
		f 4 1303 1304 -1180 -1301
		mu 0 4 746 748 625 617
		f 4 1305 -1302 -1183 1306
		mu 0 4 749 747 619 627
		f 4 1307 1308 1309 -1300
		mu 0 4 745 750 751 746
		f 4 -1308 -1303 1310 1311
		mu 0 4 750 745 747 752
		f 4 -1310 1312 1313 -1304
		mu 0 4 746 751 753 748
		f 4 -1311 -1306 1314 1315
		mu 0 4 752 747 749 754
		f 4 1316 1317 -1188 -1305
		mu 0 4 748 755 633 625
		f 4 1318 -1307 -1191 1319
		mu 0 4 756 749 627 635
		f 4 1320 1321 -1317 -1314
		mu 0 4 753 757 755 748
		f 4 1322 -1315 -1319 1323
		mu 0 4 758 754 749 756
		f 4 1324 1325 -1196 -1318
		mu 0 4 755 759 640 633
		f 4 1326 -1320 -1198 1327
		mu 0 4 760 756 635 642
		f 4 1328 1329 -1325 -1322
		mu 0 4 757 761 759 755
		f 4 1330 -1324 -1327 1331
		mu 0 4 762 758 756 760
		f 4 -1203 -1197 1332 1333
		mu 0 4 763 641 640 764
		f 4 -1206 1334 1335 -1199
		mu 0 4 643 765 766 642
		f 4 -1333 -1326 1336 1337
		mu 0 4 764 640 759 767
		f 4 -1336 1338 1339 -1328
		mu 0 4 642 766 768 760
		f 4 1340 1341 -1337 -1330
		mu 0 4 761 769 767 759
		f 4 1342 -1332 -1340 1343
		mu 0 4 770 762 760 768
		f 4 1344 1345 -1207 -1334
		mu 0 4 764 771 772 763
		f 4 1346 -1335 -1209 1347
		mu 0 4 773 766 765 774
		f 4 -1211 -1346 1348 1349
		mu 0 4 775 772 771 776
		f 4 -1213 1350 1351 -1348
		mu 0 4 774 777 778 773
		f 4 1352 1353 -1215 -1350
		mu 0 4 776 779 780 775
		f 4 1354 -1351 -1217 1355
		mu 0 4 781 778 777 782
		f 4 1356 1357 -1219 -1354
		mu 0 4 779 783 784 780
		f 4 1358 -1356 -1221 1359
		mu 0 4 785 781 782 786
		f 4 1360 1361 -1223 -1358
		mu 0 4 783 787 788 784
		f 4 1362 -1360 -1225 1363
		mu 0 4 789 785 786 790
		f 4 1364 1365 -1227 -1362
		mu 0 4 787 791 792 788
		f 4 1366 -1364 -1230 1367
		mu 0 4 793 789 790 794
		f 4 1368 1369 -1231 -1366
		mu 0 4 791 795 796 792
		f 4 1370 -1368 -1233 1371
		mu 0 4 797 793 794 798
		f 4 1372 1373 -1235 -1370
		mu 0 4 795 799 800 796
		f 4 1374 -1372 -1238 1375
		mu 0 4 801 797 798 802
		f 4 1376 1377 -1239 -1374
		mu 0 4 799 803 804 800
		f 4 1378 -1376 -1241 1379
		mu 0 4 805 801 802 806
		f 4 -1378 1380 1381 -1243
		mu 0 4 804 803 807 808
		f 4 -1380 -1245 1382 1383
		mu 0 4 805 806 809 810
		f 4 1384 -1247 -1382 1385
		mu 0 4 811 812 808 807
		f 4 1386 1387 -1383 -1250
		mu 0 4 813 814 810 809
		f 4 1388 -1252 -1385 1389
		mu 0 4 815 816 812 811
		f 4 1390 1391 -1387 -1254
		mu 0 4 817 818 814 813
		f 4 1392 -1256 -1389 1393
		mu 0 4 819 820 816 815
		f 4 1394 1395 -1391 -1258
		mu 0 4 821 822 818 817
		f 4 1396 -1259 -1393 1397
		mu 0 4 823 824 820 819
		f 4 1398 1399 -1395 -1262
		mu 0 4 825 826 822 821
		f 4 1400 -1264 -1397 1401
		mu 0 4 827 828 824 823
		f 4 1402 1403 -1399 -1266
		mu 0 4 829 830 826 825
		f 4 1404 -1268 -1401 1405
		mu 0 4 831 832 828 827
		f 4 1406 1407 -1403 -1270
		mu 0 4 833 834 830 829
		f 4 1408 -1271 -1405 1409
		mu 0 4 835 836 832 831
		f 4 1410 1411 -1407 -1274
		mu 0 4 837 838 834 833
		f 4 1412 1413 -1276 -1409
		mu 0 4 835 839 840 836
		f 4 1414 -1411 -1278 1415
		mu 0 4 841 838 837 842
		f 4 -1279 -1414 1416 1417
		mu 0 4 843 840 839 844
		f 4 -1281 1418 1419 -1416
		mu 0 4 842 845 846 841
		f 4 -1283 -1418 1420 1421
		mu 0 4 847 843 844 848
		f 4 -1285 1422 1423 -1419
		mu 0 4 845 849 850 846
		f 4 1424 1425 -1287 -1422
		mu 0 4 848 851 852 847
		f 4 1426 -1423 -1289 1427
		mu 0 4 853 850 849 854
		f 4 1428 1429 -1291 -1426
		mu 0 4 851 855 856 852
		f 4 1430 -1428 -1293 1431
		mu 0 4 857 853 854 858
		f 4 1432 1433 -1295 -1430
		mu 0 4 855 859 860 856
		f 4 1434 -1432 -1298 1435
		mu 0 4 861 857 858 862
		f 4 -1296 1436 1437 1438
		mu 0 4 863 864 865 866
		f 4 -1297 1439 1440 1441
		mu 0 4 867 868 869 870
		f 4 -1439 1442 1443 -491
		mu 0 4 863 866 871 872
		f 4 -1440 -495 1444 1445
		mu 0 4 869 868 873 874
		f 4 -1434 1446 1447 -1437
		mu 0 4 864 875 876 865
		f 4 -1436 -1442 1448 1449
		mu 0 4 877 867 870 878
		f 4 1450 1451 -534 -1444
		mu 0 4 871 879 880 872
		f 4 1452 -1445 -537 1453
		mu 0 4 881 874 873 882
		f 4 -907 -1452 1454 1455
		mu 0 4 883 880 879 884
		f 4 -910 1456 1457 -1454
		mu 0 4 882 885 886 881
		f 4 -1451 -1443 1458 1459
		mu 0 4 879 871 866 887
		f 4 -1453 1460 1461 -1446
		mu 0 4 874 881 888 869
		f 4 1462 1463 -1455 -1460
		mu 0 4 887 889 884 879
		f 4 1464 -1461 -1458 1465
		mu 0 4 890 888 881 886
		f 4 1466 1467 -1459 -1438
		mu 0 4 865 891 887 866
		f 4 1468 -1441 -1462 1469
		mu 0 4 892 870 869 888
		f 4 1470 1471 -1463 -1468
		mu 0 4 891 893 889 887
		f 4 1472 -1470 -1465 1473
		mu 0 4 894 892 888 890
		f 4 -1467 -1448 1474 1475
		mu 0 4 891 865 876 895
		f 4 -1469 1476 1477 -1449
		mu 0 4 870 892 896 878
		f 4 -1471 -1476 1478 1479
		mu 0 4 893 891 895 897
		f 4 -1473 1480 1481 -1477
		mu 0 4 892 894 898 896
		f 4 1482 1483 -1475 -1447
		mu 0 4 875 899 895 876
		f 4 1484 -1450 -1478 1485
		mu 0 4 900 877 878 896
		f 4 1486 1487 -1479 -1484
		mu 0 4 899 901 897 895
		f 4 1488 -1486 -1482 1489
		mu 0 4 902 900 896 898
		f 4 1490 -1483 -1433 1491
		mu 0 4 903 904 859 855
		f 4 1492 1493 -1435 -1485
		mu 0 4 905 906 857 861
		f 4 1494 -1487 -1491 1495
		mu 0 4 907 908 904 903
		f 4 1496 1497 -1493 -1489
		mu 0 4 909 910 906 905
		f 4 1498 1499 -1007 -1456
		mu 0 4 884 911 912 883
		f 4 1500 -1457 -1010 1501
		mu 0 4 913 886 885 914
		f 4 1502 1503 -1148 -1500
		mu 0 4 911 915 916 912
		f 4 1504 -1502 -1151 1505
		mu 0 4 917 913 914 918
		f 4 -1499 -1464 1506 1507
		mu 0 4 911 884 889 919
		f 4 -1501 1508 1509 -1466
		mu 0 4 886 913 920 890
		f 4 1510 1511 -1507 -1472
		mu 0 4 893 921 919 889
		f 4 1512 -1474 -1510 1513
		mu 0 4 922 894 890 920
		f 4 -1511 -1480 1514 1515
		mu 0 4 921 893 897 923
		f 4 -1513 1516 1517 -1481
		mu 0 4 894 922 924 898
		f 4 1518 1519 -1515 -1488
		mu 0 4 901 925 923 897
		f 4 1520 -1490 -1518 1521
		mu 0 4 926 902 898 924
		f 4 1522 -1519 -1495 1523
		mu 0 4 927 928 908 907
		f 4 1524 1525 -1497 -1521
		mu 0 4 929 930 910 909
		f 4 1526 1527 -1503 -1508
		mu 0 4 919 931 915 911
		f 4 1528 -1509 -1505 1529
		mu 0 4 932 920 913 917
		f 4 1530 1531 -1527 -1512
		mu 0 4 921 933 931 919
		f 4 1532 -1514 -1529 1533
		mu 0 4 934 922 920 932
		f 4 1534 1535 -1531 -1516
		mu 0 4 923 935 933 921
		f 4 1536 -1517 -1533 1537
		mu 0 4 936 924 922 934
		f 4 1538 1539 -1152 -1504
		mu 0 4 915 937 938 916
		f 4 1540 -1506 -1155 1541
		mu 0 4 939 917 918 940
		f 4 1542 1543 -1156 -1540
		mu 0 4 937 941 942 938
		f 4 1544 -1542 -1157 1545
		mu 0 4 943 939 940 944
		f 4 1546 1547 -870 -1544
		mu 0 4 941 945 946 942
		f 4 1548 -1546 -871 1549
		mu 0 4 947 943 944 948
		f 4 1550 1551 -787 -1548
		mu 0 4 945 949 950 946
		f 4 1552 -1550 -867 1553
		mu 0 4 951 947 948 952
		f 4 1554 1555 -783 -1552
		mu 0 4 949 953 954 950
		f 4 1556 -1554 -784 1557
		mu 0 4 955 951 952 956
		f 4 1558 1559 -695 -1556
		mu 0 4 953 957 958 954
		f 4 1560 -1558 -697 -1560
		mu 0 4 957 955 956 958
		f 4 1561 1562 -1539 -1528
		mu 0 4 931 959 937 915
		f 4 1563 -1530 -1541 1564
		mu 0 4 960 932 917 939
		f 4 1565 -1562 -1532 1566
		mu 0 4 961 959 931 933
		f 4 1567 1568 -1534 -1564
		mu 0 4 960 962 934 932
		f 4 -1536 1569 1570 -1567
		mu 0 4 933 935 963 961
		f 4 -1538 -1569 1571 1572
		mu 0 4 936 934 962 964
		f 4 -1543 -1563 1573 1574
		mu 0 4 941 937 959 965
		f 4 -1545 1575 1576 -1565
		mu 0 4 939 943 966 960
		f 4 -1574 -1566 1577 1578
		mu 0 4 965 959 961 967
		f 4 -1577 1579 1580 -1568
		mu 0 4 960 966 968 962
		f 4 1581 -1578 -1571 1582
		mu 0 4 969 967 961 963
		f 4 1583 1584 -1572 -1581
		mu 0 4 968 970 964 962
		f 4 1585 1586 -1547 -1575
		mu 0 4 965 971 945 941
		f 4 1587 -1576 -1549 1588
		mu 0 4 972 966 943 947
		f 4 1589 1590 -1551 -1587
		mu 0 4 971 973 949 945
		f 4 1591 -1589 -1553 1592
		mu 0 4 974 972 947 951
		f 4 -1555 -1591 1593 1594
		mu 0 4 953 949 973 975
		f 4 -1557 1595 1596 -1593
		mu 0 4 951 955 976 974
		f 4 1597 1598 -1559 -1595
		mu 0 4 975 977 957 953
		f 4 1599 -1596 -1561 -1599
		mu 0 4 977 976 955 957
		f 4 1600 1601 -1586 -1579
		mu 0 4 967 978 971 965
		f 4 1602 -1580 -1588 1603
		mu 0 4 979 968 966 972
		f 4 -1590 -1602 1604 1605
		mu 0 4 973 971 978 980
		f 4 -1592 1606 1607 -1604
		mu 0 4 972 974 981 979
		f 4 1608 1609 -1594 -1606
		mu 0 4 980 982 975 973
		f 4 1610 -1607 -1597 1611
		mu 0 4 983 981 974 976
		f 4 -1598 -1610 1612 1613
		mu 0 4 977 975 982 984
		f 4 -1600 -1614 1614 -1612
		mu 0 4 976 977 984 983
		f 4 1615 1616 -1601 -1582
		mu 0 4 969 985 978 967
		f 4 1617 -1584 -1603 1618
		mu 0 4 986 970 968 979
		f 4 1619 1620 -1605 -1617
		mu 0 4 985 987 980 978
		f 4 1621 -1619 -1608 1622
		mu 0 4 988 986 979 981
		f 4 1623 1624 -1609 -1621
		mu 0 4 987 989 982 980
		f 4 1625 -1623 -1611 1626
		mu 0 4 990 988 981 983
		f 4 1627 1628 -1613 -1625
		mu 0 4 989 991 984 982
		f 4 1629 -1627 -1615 -1629
		mu 0 4 991 990 983 984
		f 4 1630 1631 -1535 -1520
		mu 0 4 925 992 935 923
		f 4 1632 -1522 -1537 1633
		mu 0 4 993 926 924 936
		f 4 1634 -1570 -1632 1635
		mu 0 4 994 963 935 992
		f 4 1636 1637 -1634 -1573
		mu 0 4 964 995 993 936
		f 4 -1635 1638 1639 -1583
		mu 0 4 963 994 996 969
		f 4 -1637 -1585 1640 1641
		mu 0 4 995 964 970 997
		f 4 1642 1643 -1616 -1640
		mu 0 4 996 998 985 969
		f 4 1644 -1641 -1618 1645
		mu 0 4 999 997 970 986
		f 4 1646 1647 -1620 -1644
		mu 0 4 998 1000 987 985
		f 4 1648 -1646 -1622 1649
		mu 0 4 1001 999 986 988
		f 4 1650 1651 -1624 -1648
		mu 0 4 1000 1002 989 987
		f 4 1652 -1650 -1626 1653
		mu 0 4 1003 1001 988 990
		f 4 -1628 -1652 1654 1655
		mu 0 4 991 989 1002 1004
		f 4 -1630 -1656 1656 -1654
		mu 0 4 990 991 1004 1003
		f 4 1657 -1631 -1523 1658
		mu 0 4 1005 1006 928 927
		f 4 1659 1660 -1525 -1633
		mu 0 4 1007 1008 930 929
		f 4 1661 -1636 -1658 1662
		mu 0 4 1009 1010 1006 1005
		f 4 1663 1664 -1660 -1638
		mu 0 4 1011 1012 1008 1007
		f 4 -1662 1665 1666 -1639
		mu 0 4 1010 1009 1013 1014
		f 4 -1664 -1642 1667 1668
		mu 0 4 1012 1011 1015 1016
		f 4 1669 -1643 -1667 1670
		mu 0 4 1017 1018 1014 1013
		f 4 1671 1672 -1668 -1645
		mu 0 4 1019 1020 1016 1015
		f 4 1673 -1647 -1670 1674
		mu 0 4 1021 1022 1018 1017
		f 4 1675 1676 -1672 -1649
		mu 0 4 1023 1024 1020 1019
		f 4 1677 -1651 -1674 1678
		mu 0 4 1025 1026 1022 1021
		f 4 1679 1680 -1676 -1653
		mu 0 4 1027 1028 1024 1023
		f 4 -1678 1681 1682 -1655
		mu 0 4 1026 1025 1029 1030
		f 4 -1680 -1657 -1683 1683
		mu 0 4 1028 1027 1030 1029
		f 4 1684 1685 -1431 -1494
		mu 0 4 906 1031 853 857
		f 4 1686 -1492 -1429 1687
		mu 0 4 1032 903 855 851
		f 4 1688 1689 -1427 -1686
		mu 0 4 1031 1033 850 853
		f 4 1690 -1688 -1425 1691
		mu 0 4 1034 1032 851 848
		f 4 1692 -1424 -1690 1693
		mu 0 4 1035 846 850 1033
		f 4 1694 1695 -1692 -1421
		mu 0 4 844 1036 1034 848
		f 4 1696 1697 -1420 -1693
		mu 0 4 1035 1037 841 846
		f 4 1698 -1695 -1417 1699
		mu 0 4 1038 1036 844 839
		f 4 1700 -1415 -1698 1701
		mu 0 4 1039 838 841 1037
		f 4 1702 1703 -1700 -1413
		mu 0 4 835 1040 1038 839
		f 4 -1701 1704 1705 -1412
		mu 0 4 838 1039 1041 834
		f 4 -1703 -1410 1706 1707
		mu 0 4 1040 835 831 1042
		f 4 1708 -1408 -1706 1709
		mu 0 4 1043 830 834 1041
		f 4 1710 1711 -1707 -1406
		mu 0 4 827 1044 1042 831
		f 4 -1709 1712 1713 -1404
		mu 0 4 830 1043 1045 826
		f 4 -1711 -1402 1714 1715
		mu 0 4 1044 827 823 1046
		f 4 -1714 1716 1717 -1400
		mu 0 4 826 1045 1047 822
		f 4 -1715 -1398 1718 1719
		mu 0 4 1046 823 819 1048
		f 4 -1718 1720 1721 -1396
		mu 0 4 822 1047 1049 818
		f 4 -1719 -1394 1722 1723
		mu 0 4 1048 819 815 1050
		f 4 1724 -1392 -1722 1725
		mu 0 4 1051 814 818 1049
		f 4 1726 1727 -1723 -1390
		mu 0 4 811 1052 1050 815
		f 4 1728 -1388 -1725 1729
		mu 0 4 1053 810 814 1051
		f 4 1730 1731 -1727 -1386
		mu 0 4 807 1054 1052 811
		f 4 -1729 1732 1733 -1384
		mu 0 4 810 1053 1055 805
		f 4 -1731 -1381 1734 1735
		mu 0 4 1054 807 803 1056
		f 4 1736 -1379 -1734 1737
		mu 0 4 1057 801 805 1055
		f 4 1738 1739 -1735 -1377
		mu 0 4 799 1058 1056 803
		f 4 1740 -1375 -1737 1741
		mu 0 4 1059 797 801 1057
		f 4 1742 1743 -1739 -1373
		mu 0 4 795 1060 1058 799
		f 4 -1741 1744 1745 -1371
		mu 0 4 797 1059 1061 793
		f 4 -1743 -1369 1746 1747
		mu 0 4 1060 795 791 1062
		f 4 -1367 -1746 1748 1749
		mu 0 4 789 793 1061 1063
		f 4 -1365 1750 1751 -1747
		mu 0 4 791 787 1064 1062
		f 4 1752 -1363 -1750 1753
		mu 0 4 1065 785 789 1063
		f 4 1754 1755 -1751 -1361
		mu 0 4 783 1066 1064 787
		f 4 1756 -1359 -1753 1757
		mu 0 4 1067 781 785 1065
		f 4 1758 1759 -1755 -1357
		mu 0 4 779 1068 1066 783
		f 4 1760 1761 -1355 -1757
		mu 0 4 1067 1069 778 781
		f 4 1762 -1759 -1353 1763
		mu 0 4 1070 1068 779 776
		f 4 1764 1765 -1352 -1762
		mu 0 4 1069 1071 773 778
		f 4 1766 -1764 -1349 1767
		mu 0 4 1072 1070 776 771
		f 4 -1347 -1766 1768 -1339
		mu 0 4 766 773 1071 768
		f 4 -1345 -1338 1769 -1768
		mu 0 4 771 764 767 1072
		f 4 1770 -1344 -1769 1771
		mu 0 4 1073 770 768 1071
		f 4 1772 1773 -1770 -1342
		mu 0 4 769 1074 1072 767
		f 4 1774 -1772 -1765 1775
		mu 0 4 1075 1073 1071 1069
		f 4 1776 1777 -1767 -1774
		mu 0 4 1074 1076 1070 1072
		f 4 1778 -1776 -1761 1779
		mu 0 4 1077 1075 1069 1067
		f 4 1780 1781 -1763 -1778
		mu 0 4 1076 1078 1068 1070
		f 4 1782 -1780 -1758 1783
		mu 0 4 1079 1077 1067 1065
		f 4 1784 1785 -1760 -1782
		mu 0 4 1078 1080 1066 1068
		f 4 1786 -1784 -1754 1787
		mu 0 4 1081 1079 1065 1063
		f 4 1788 1789 -1756 -1786
		mu 0 4 1080 1082 1064 1066
		f 4 1790 -1788 -1749 1791
		mu 0 4 1083 1081 1063 1061
		f 4 1792 1793 -1752 -1790
		mu 0 4 1082 1084 1062 1064
		f 4 -1745 -1742 1794 -1792
		mu 0 4 1061 1059 1057 1083
		f 4 -1748 -1794 1795 -1744
		mu 0 4 1060 1062 1084 1058
		f 4 1796 1797 1798 -1312
		mu 0 4 752 1085 1086 750
		f 4 1799 -1309 -1799 1800
		mu 0 4 1087 751 750 1086
		f 4 1801 1802 -1797 -1316
		mu 0 4 754 1088 1085 752
		f 4 1803 -1313 -1800 1804
		mu 0 4 1089 753 751 1087
		f 4 -1802 -1323 1805 1806
		mu 0 4 1088 754 758 1090
		f 4 -1804 1807 1808 -1321
		mu 0 4 753 1089 1091 757
		f 4 -1806 -1331 1809 1810
		mu 0 4 1090 758 762 1092
		f 4 -1809 1811 1812 -1329
		mu 0 4 757 1091 1093 761
		f 4 -1810 -1343 1813 1814
		mu 0 4 1092 762 770 1094
		f 4 -1813 1815 1816 -1341
		mu 0 4 761 1093 1095 769
		f 4 -1814 -1771 1817 1818
		mu 0 4 1094 770 1073 1096
		f 4 -1817 1819 1820 -1773
		mu 0 4 769 1095 1097 1074
		f 4 -1818 -1775 1821 1822
		mu 0 4 1096 1073 1075 1098
		f 4 -1821 1823 1824 -1777
		mu 0 4 1074 1097 1099 1076
		f 4 1825 1826 -1822 -1779
		mu 0 4 1077 1100 1098 1075
		f 4 1827 -1781 -1825 1828
		mu 0 4 1101 1078 1076 1099
		f 4 -1826 -1783 1829 1830
		mu 0 4 1100 1077 1079 1102
		f 4 -1828 1831 1832 -1785
		mu 0 4 1078 1101 1103 1080
		f 4 -1830 -1787 1833 1834
		mu 0 4 1102 1079 1081 1104
		f 4 -1833 1835 1836 -1789
		mu 0 4 1080 1103 1105 1082
		f 4 1837 1838 -1834 -1791
		mu 0 4 1083 1106 1104 1081
		f 4 1839 -1793 -1837 1840
		mu 0 4 1107 1084 1082 1105
		f 4 -1738 -1733 1841 -1795
		mu 0 4 1057 1055 1053 1083
		f 4 -1740 -1796 1842 -1736
		mu 0 4 1056 1058 1084 1054
		f 4 -1838 -1842 -1730 1843
		mu 0 4 1106 1083 1053 1051
		f 4 -1840 1844 -1732 -1843
		mu 0 4 1084 1107 1052 1054
		f 4 1845 1846 1847 -1798
		mu 0 4 1085 1108 1109 1086
		f 4 1848 -1801 -1848 1849
		mu 0 4 1110 1087 1086 1109
		f 4 1850 1851 -1846 -1803
		mu 0 4 1088 1111 1108 1085
		f 4 1852 -1805 -1849 1853
		mu 0 4 1112 1089 1087 1110
		f 4 -1851 -1807 1854 1855
		mu 0 4 1111 1088 1090 1113
		f 4 -1853 1856 1857 -1808
		mu 0 4 1089 1112 1114 1091
		f 4 1858 1859 -1855 -1811
		mu 0 4 1092 1115 1113 1090
		f 4 1860 -1812 -1858 1861
		mu 0 4 1116 1093 1091 1114
		f 4 1862 1863 -1859 -1815
		mu 0 4 1094 1117 1115 1092
		f 4 1864 -1816 -1861 1865
		mu 0 4 1118 1095 1093 1116
		f 4 1866 1867 -1863 -1819
		mu 0 4 1096 1119 1117 1094
		f 4 1868 -1820 -1865 1869
		mu 0 4 1120 1097 1095 1118
		f 4 -1823 1870 1871 -1867
		mu 0 4 1096 1098 1121 1119
		f 4 -1824 -1869 1872 1873
		mu 0 4 1099 1097 1120 1122
		f 4 1874 -1871 -1827 1875
		mu 0 4 1123 1121 1098 1100
		f 4 1876 1877 -1829 -1874
		mu 0 4 1122 1124 1101 1099
		f 4 1878 -1876 -1831 1879
		mu 0 4 1125 1123 1100 1102
		f 4 1880 1881 -1832 -1878
		mu 0 4 1124 1126 1103 1101
		f 4 1882 -1880 -1835 1883
		mu 0 4 1127 1125 1102 1104
		f 4 1884 1885 -1836 -1882
		mu 0 4 1126 1128 1105 1103
		f 4 1886 1887 -1884 -1839
		mu 0 4 1106 1129 1127 1104
		f 4 1888 -1841 -1886 1889
		mu 0 4 1130 1107 1105 1128
		f 4 -1844 -1726 1890 -1887
		mu 0 4 1106 1051 1049 1129
		f 4 -1845 -1889 1891 -1728
		mu 0 4 1052 1107 1130 1050
		f 4 -1891 -1721 1892 1893
		mu 0 4 1129 1049 1047 1131
		f 4 -1892 1894 1895 -1724
		mu 0 4 1050 1130 1132 1048
		f 4 -1893 -1717 1896 1897
		mu 0 4 1131 1047 1045 1133
		f 4 -1896 1898 1899 -1720
		mu 0 4 1048 1132 1134 1046
		f 4 1900 1901 -1897 -1713
		mu 0 4 1043 1135 1133 1045
		f 4 1902 -1716 -1900 1903
		mu 0 4 1136 1044 1046 1134
		f 4 -1894 1904 1905 -1888
		mu 0 4 1129 1131 1137 1127
		f 4 -1895 -1890 1906 1907
		mu 0 4 1132 1130 1128 1138
		f 4 -1898 1908 1909 -1905
		mu 0 4 1131 1133 1139 1137
		f 4 -1899 -1908 1910 1911
		mu 0 4 1134 1132 1138 1140
		f 4 -1902 1912 1913 -1909
		mu 0 4 1133 1135 1141 1139
		f 4 -1904 -1912 1914 1915
		mu 0 4 1136 1134 1140 1142
		f 4 -1906 1916 1917 -1883
		mu 0 4 1127 1137 1143 1125
		f 4 -1907 -1885 1918 1919
		mu 0 4 1138 1128 1126 1144
		f 4 -1910 1920 1921 -1917
		mu 0 4 1137 1139 1145 1143
		f 4 -1911 -1920 1922 1923
		mu 0 4 1140 1138 1144 1146
		f 4 -1914 1924 1925 -1921
		mu 0 4 1139 1141 1147 1145
		f 4 -1915 -1924 1926 1927
		mu 0 4 1142 1140 1146 1148
		f 4 -1918 1928 1929 -1879
		mu 0 4 1125 1143 1149 1123
		f 4 -1919 -1881 1930 1931
		mu 0 4 1144 1126 1124 1150
		f 4 -1922 1932 1933 -1929
		mu 0 4 1143 1145 1151 1149
		f 4 -1923 -1932 1934 1935
		mu 0 4 1146 1144 1150 1152
		f 4 -1926 1936 1937 -1933
		mu 0 4 1145 1147 1153 1151
		f 4 -1927 -1936 1938 1939
		mu 0 4 1148 1146 1152 1154
		f 4 -1930 1940 1941 -1875
		mu 0 4 1123 1149 1155 1121
		f 4 -1931 -1877 1942 1943
		mu 0 4 1150 1124 1122 1156
		f 4 -1934 1944 1945 -1941
		mu 0 4 1149 1151 1157 1155
		f 4 -1935 -1944 1946 1947
		mu 0 4 1152 1150 1156 1158
		f 4 -1938 1948 1949 -1945
		mu 0 4 1151 1153 1159 1157
		f 4 -1939 -1948 1950 1951
		mu 0 4 1154 1152 1158 1160
		f 4 -1942 1952 1953 -1872
		mu 0 4 1121 1155 1161 1119
		f 4 -1943 -1873 1954 1955
		mu 0 4 1156 1122 1120 1162
		f 4 -1946 1956 1957 -1953
		mu 0 4 1155 1157 1163 1161
		f 4 -1947 -1956 1958 1959
		mu 0 4 1158 1156 1162 1164
		f 4 -1950 1960 1961 -1957
		mu 0 4 1157 1159 1165 1163
		f 4 -1951 -1960 1962 1963
		mu 0 4 1160 1158 1164 1166
		f 4 -1954 1964 1965 -1868
		mu 0 4 1119 1161 1167 1117
		f 4 -1955 -1870 1966 1967
		mu 0 4 1162 1120 1118 1168
		f 4 -1958 1968 1969 -1965
		mu 0 4 1161 1163 1169 1167
		f 4 -1959 -1968 1970 1971
		mu 0 4 1164 1162 1168 1170
		f 4 -1962 1972 1973 -1969
		mu 0 4 1163 1165 1171 1169
		f 4 -1963 -1972 1974 1975
		mu 0 4 1166 1164 1170 1172
		f 4 -1966 1976 1977 -1864
		mu 0 4 1117 1167 1173 1115
		f 4 -1967 -1866 1978 1979
		mu 0 4 1168 1118 1116 1174
		f 4 -1970 1980 1981 -1977
		mu 0 4 1167 1169 1175 1173
		f 4 -1971 -1980 1982 1983
		mu 0 4 1170 1168 1174 1176
		f 4 -1974 1984 1985 -1981
		mu 0 4 1169 1171 1177 1175
		f 4 -1975 -1984 1986 1987
		mu 0 4 1172 1170 1176 1178
		f 4 -1978 1988 1989 -1860
		mu 0 4 1115 1173 1179 1113
		f 4 -1979 -1862 1990 1991
		mu 0 4 1174 1116 1114 1180
		f 4 -1982 1992 1993 -1989
		mu 0 4 1173 1175 1181 1179
		f 4 -1983 -1992 1994 1995
		mu 0 4 1176 1174 1180 1182
		f 4 -1986 1996 1997 -1993
		mu 0 4 1175 1177 1183 1181
		f 4 -1987 -1996 1998 1999
		mu 0 4 1178 1176 1182 1184
		f 4 -1990 2000 2001 -1856
		mu 0 4 1113 1179 1185 1111
		f 4 -1991 -1857 2002 2003
		mu 0 4 1180 1114 1112 1186
		f 4 -1994 2004 2005 -2001
		mu 0 4 1179 1181 1187 1185
		f 4 -1995 -2004 2006 2007
		mu 0 4 1182 1180 1186 1188
		f 4 -1998 2008 2009 -2005
		mu 0 4 1181 1183 1189 1187
		f 4 -1999 -2008 2010 2011
		mu 0 4 1184 1182 1188 1190
		f 4 -2002 2012 2013 -1852
		mu 0 4 1111 1185 1191 1108
		f 4 -2003 -1854 2014 2015
		mu 0 4 1186 1112 1110 1192
		f 4 -2006 2016 2017 -2013
		mu 0 4 1185 1187 1193 1191
		f 4 -2007 -2016 2018 2019
		mu 0 4 1188 1186 1192 1194
		f 4 -2010 2020 2021 -2017
		mu 0 4 1187 1189 1195 1193
		f 4 -2011 -2020 2022 2023
		mu 0 4 1190 1188 1194 1196
		f 4 -2014 2024 2025 -1847
		mu 0 4 1108 1191 1197 1109
		f 4 -2015 -1850 -2026 2026
		mu 0 4 1192 1110 1109 1197
		f 4 -2018 2027 2028 -2025
		mu 0 4 1191 1193 1198 1197
		f 4 -2019 -2027 -2029 2029
		mu 0 4 1194 1192 1197 1198;
	setAttr ".fc[1000:1145]"
		f 4 -2022 2030 2031 -2028
		mu 0 4 1193 1195 1199 1198
		f 4 -2023 -2030 -2032 2032
		mu 0 4 1196 1194 1198 1199
		f 4 -1901 -1710 2033 2034
		mu 0 4 1135 1043 1041 1200
		f 4 -1903 2035 2036 -1712
		mu 0 4 1044 1136 1201 1042
		f 4 -1913 -2035 2037 2038
		mu 0 4 1141 1135 1200 1202
		f 4 -1916 2039 2040 -2036
		mu 0 4 1136 1142 1203 1201
		f 4 -1925 -2039 2041 2042
		mu 0 4 1147 1141 1202 1204
		f 4 -1928 2043 2044 -2040
		mu 0 4 1142 1148 1205 1203
		f 4 -1937 -2043 2045 2046
		mu 0 4 1153 1147 1204 1206
		f 4 -1940 2047 2048 -2044
		mu 0 4 1148 1154 1207 1205
		f 4 -1949 -2047 2049 2050
		mu 0 4 1159 1153 1206 1208
		f 4 -1952 2051 2052 -2048
		mu 0 4 1154 1160 1209 1207
		f 4 -1961 -2051 2053 2054
		mu 0 4 1165 1159 1208 1210
		f 4 -1964 2055 2056 -2052
		mu 0 4 1160 1166 1211 1209
		f 4 -1973 -2055 2057 2058
		mu 0 4 1171 1165 1210 1212
		f 4 -1976 2059 2060 -2056
		mu 0 4 1166 1172 1213 1211
		f 4 -1985 -2059 2061 2062
		mu 0 4 1177 1171 1212 1214
		f 4 -1988 2063 2064 -2060
		mu 0 4 1172 1178 1215 1213
		f 4 -1997 -2063 2065 2066
		mu 0 4 1183 1177 1214 1216
		f 4 -2000 2067 2068 -2064
		mu 0 4 1178 1184 1217 1215
		f 4 -2009 -2067 2069 2070
		mu 0 4 1189 1183 1216 1218
		f 4 -2012 2071 2072 -2068
		mu 0 4 1184 1190 1219 1217
		f 4 -2021 -2071 2073 2074
		mu 0 4 1195 1189 1218 1220
		f 4 -2024 2075 2076 -2072
		mu 0 4 1190 1196 1221 1219
		f 4 -2031 -2075 2077 2078
		mu 0 4 1199 1195 1220 1222
		f 4 -2033 -2079 2079 -2076
		mu 0 4 1196 1199 1222 1221
		f 4 -2034 -1705 2080 2081
		mu 0 4 1200 1041 1039 1223
		f 4 -2037 2082 2083 -1708
		mu 0 4 1042 1201 1224 1040
		f 4 -2038 -2082 2084 2085
		mu 0 4 1202 1200 1223 1225
		f 4 -2041 2086 2087 -2083
		mu 0 4 1201 1203 1226 1224
		f 4 -2042 -2086 2088 2089
		mu 0 4 1204 1202 1225 1227
		f 4 -2045 2090 2091 -2087
		mu 0 4 1203 1205 1228 1226
		f 4 -2046 -2090 2092 2093
		mu 0 4 1206 1204 1227 1229
		f 4 -2049 2094 2095 -2091
		mu 0 4 1205 1207 1230 1228
		f 4 -2050 -2094 2096 2097
		mu 0 4 1208 1206 1229 1231
		f 4 -2053 2098 2099 -2095
		mu 0 4 1207 1209 1232 1230
		f 4 -2054 -2098 2100 2101
		mu 0 4 1210 1208 1231 1233
		f 4 -2057 2102 2103 -2099
		mu 0 4 1209 1211 1234 1232
		f 4 -2058 -2102 2104 2105
		mu 0 4 1212 1210 1233 1235
		f 4 -2061 2106 2107 -2103
		mu 0 4 1211 1213 1236 1234
		f 4 -2062 -2106 2108 2109
		mu 0 4 1214 1212 1235 1237
		f 4 -2065 2110 2111 -2107
		mu 0 4 1213 1215 1238 1236
		f 4 -2066 -2110 2112 2113
		mu 0 4 1216 1214 1237 1239
		f 4 -2069 2114 2115 -2111
		mu 0 4 1215 1217 1240 1238
		f 4 -2070 -2114 2116 2117
		mu 0 4 1218 1216 1239 1241
		f 4 -2073 2118 2119 -2115
		mu 0 4 1217 1219 1242 1240
		f 4 -2074 -2118 2120 2121
		mu 0 4 1220 1218 1241 1243
		f 4 -2077 2122 2123 -2119
		mu 0 4 1219 1221 1244 1242
		f 4 -2078 -2122 2124 2125
		mu 0 4 1222 1220 1243 1245
		f 4 -2080 -2126 2126 -2123
		mu 0 4 1221 1222 1245 1244
		f 4 2127 -1704 -2084 2128
		mu 0 4 1246 1038 1040 1224
		f 4 2129 2130 -2081 -1702
		mu 0 4 1037 1247 1223 1039
		f 4 2131 2132 -1699 -2128
		mu 0 4 1246 1248 1036 1038
		f 4 2133 -2130 -1697 2134
		mu 0 4 1249 1247 1037 1035
		f 4 2135 2136 -1696 -2133
		mu 0 4 1248 1250 1034 1036
		f 4 2137 -2135 -1694 2138
		mu 0 4 1251 1249 1035 1033
		f 4 2139 2140 -1691 -2137
		mu 0 4 1250 1252 1032 1034
		f 4 2141 -2139 -1689 2142
		mu 0 4 1253 1251 1033 1031
		f 4 2143 -1496 -1687 -2141
		mu 0 4 1252 907 903 1032
		f 4 2144 -2143 -1685 -1498
		mu 0 4 910 1253 1031 906
		f 4 2145 -2129 -2088 2146
		mu 0 4 1254 1246 1224 1226
		f 4 2147 2148 -2085 -2131
		mu 0 4 1247 1255 1225 1223
		f 4 2149 2150 -2132 -2146
		mu 0 4 1254 1256 1248 1246
		f 4 2151 -2148 -2134 2152
		mu 0 4 1257 1255 1247 1249
		f 4 2153 2154 -2136 -2151
		mu 0 4 1256 1258 1250 1248
		f 4 2155 -2153 -2138 2156
		mu 0 4 1259 1257 1249 1251
		f 4 2157 2158 -2140 -2155
		mu 0 4 1258 1260 1252 1250
		f 4 2159 -2157 -2142 2160
		mu 0 4 1261 1259 1251 1253
		f 4 2161 -1524 -2144 -2159
		mu 0 4 1260 927 907 1252
		f 4 2162 -2161 -2145 -1526
		mu 0 4 930 1261 1253 910
		f 4 -1659 -2162 2163 2164
		mu 0 4 1005 927 1260 1262
		f 4 -1661 2165 2166 -2163
		mu 0 4 930 1008 1263 1261
		f 4 -1663 -2165 2167 2168
		mu 0 4 1009 1005 1262 1264
		f 4 -1665 2169 2170 -2166
		mu 0 4 1008 1012 1265 1263
		f 4 -1666 -2169 2171 2172
		mu 0 4 1013 1009 1264 1266
		f 4 -1669 2173 2174 -2170
		mu 0 4 1012 1016 1267 1265
		f 4 -1671 -2173 2175 2176
		mu 0 4 1017 1013 1266 1268
		f 4 -1673 2177 2178 -2174
		mu 0 4 1016 1020 1269 1267
		f 4 -1675 -2177 2179 2180
		mu 0 4 1021 1017 1268 1270
		f 4 -1677 2181 2182 -2178
		mu 0 4 1020 1024 1271 1269
		f 4 -1679 -2181 2183 2184
		mu 0 4 1025 1021 1270 1272
		f 4 -1681 2185 2186 -2182
		mu 0 4 1024 1028 1273 1271
		f 4 -1682 -2185 2187 2188
		mu 0 4 1029 1025 1272 1274
		f 4 -1684 -2189 2189 -2186
		mu 0 4 1028 1029 1274 1273
		f 4 -2164 -2158 2190 2191
		mu 0 4 1262 1260 1258 1275
		f 4 -2167 2192 2193 -2160
		mu 0 4 1261 1263 1276 1259
		f 4 -2168 -2192 2194 2195
		mu 0 4 1264 1262 1275 1277
		f 4 -2171 2196 2197 -2193
		mu 0 4 1263 1265 1278 1276
		f 4 -2172 -2196 2198 2199
		mu 0 4 1266 1264 1277 1279
		f 4 -2175 2200 2201 -2197
		mu 0 4 1265 1267 1280 1278
		f 4 -2176 -2200 2202 2203
		mu 0 4 1268 1266 1279 1281
		f 4 -2179 2204 2205 -2201
		mu 0 4 1267 1269 1282 1280
		f 4 -2180 -2204 2206 2207
		mu 0 4 1270 1268 1281 1283
		f 4 -2183 2208 2209 -2205
		mu 0 4 1269 1271 1284 1282
		f 4 -2184 -2208 2210 2211
		mu 0 4 1272 1270 1283 1285
		f 4 -2187 2212 2213 -2209
		mu 0 4 1271 1273 1286 1284
		f 4 -2188 -2212 2214 2215
		mu 0 4 1274 1272 1285 1287
		f 4 -2190 -2216 2216 -2213
		mu 0 4 1273 1274 1287 1286
		f 4 2217 -2191 -2154 2218
		mu 0 4 1288 1275 1258 1256
		f 4 2219 2220 -2156 -2194
		mu 0 4 1276 1289 1257 1259
		f 4 2221 -2195 -2218 2222
		mu 0 4 1290 1277 1275 1288
		f 4 2223 2224 -2220 -2198
		mu 0 4 1278 1291 1289 1276
		f 4 2225 -2199 -2222 2226
		mu 0 4 1292 1279 1277 1290
		f 4 2227 2228 -2224 -2202
		mu 0 4 1280 1293 1291 1278
		f 4 2229 -2203 -2226 2230
		mu 0 4 1294 1281 1279 1292
		f 4 2231 2232 -2228 -2206
		mu 0 4 1282 1295 1293 1280
		f 4 2233 -2207 -2230 2234
		mu 0 4 1296 1283 1281 1294
		f 4 2235 2236 -2232 -2210
		mu 0 4 1284 1297 1295 1282
		f 4 2237 -2211 -2234 2238
		mu 0 4 1298 1285 1283 1296
		f 4 2239 2240 -2236 -2214
		mu 0 4 1286 1299 1297 1284
		f 4 2241 -2215 -2238 2242
		mu 0 4 1300 1287 1285 1298
		f 4 -2242 2243 -2240 -2217
		mu 0 4 1287 1300 1299 1286
		f 4 2244 -2219 -2150 2245
		mu 0 4 1301 1288 1256 1254
		f 4 2246 2247 -2152 -2221
		mu 0 4 1289 1302 1255 1257
		f 4 -2147 -2092 2248 -2246
		mu 0 4 1254 1226 1228 1301
		f 4 -2149 -2248 2249 -2089
		mu 0 4 1225 1255 1302 1227
		f 4 2250 -2249 -2096 2251
		mu 0 4 1303 1301 1228 1230
		f 4 2252 2253 -2093 -2250
		mu 0 4 1302 1304 1229 1227
		f 4 -2245 -2251 2254 -2223
		mu 0 4 1288 1301 1303 1290
		f 4 -2247 -2225 2255 -2253
		mu 0 4 1302 1289 1291 1304
		f 4 2256 -2227 -2255 2257
		mu 0 4 1305 1292 1290 1303
		f 4 2258 2259 -2256 -2229
		mu 0 4 1293 1306 1304 1291
		f 4 2260 -2231 -2257 2261
		mu 0 4 1307 1294 1292 1305
		f 4 2262 2263 -2259 -2233
		mu 0 4 1295 1308 1306 1293
		f 4 2264 -2235 -2261 2265
		mu 0 4 1309 1296 1294 1307
		f 4 2266 2267 -2263 -2237
		mu 0 4 1297 1310 1308 1295
		f 4 -2265 2268 2269 -2239
		mu 0 4 1296 1309 1311 1298
		f 4 -2267 -2241 2270 2271
		mu 0 4 1310 1297 1299 1312
		f 4 2272 -2243 -2270 2273
		mu 0 4 1313 1300 1298 1311
		f 4 -2273 2274 -2271 -2244
		mu 0 4 1300 1313 1312 1299
		f 4 2275 -2258 -2252 -2100
		mu 0 4 1232 1305 1303 1230
		f 4 2276 -2097 -2254 -2260
		mu 0 4 1306 1231 1229 1304
		f 4 -2276 -2104 2277 -2262
		mu 0 4 1305 1232 1234 1307
		f 4 -2277 -2264 2278 -2101
		mu 0 4 1231 1306 1308 1233
		f 4 2279 -2266 -2278 -2108
		mu 0 4 1236 1309 1307 1234
		f 4 2280 -2105 -2279 -2268
		mu 0 4 1310 1235 1233 1308
		f 4 2281 -2113 -2109 2282
		mu 0 4 1314 1239 1237 1235
		f 4 2283 2284 -2112 -2116
		mu 0 4 1240 1315 1236 1238
		f 4 2285 2286 -2125 -2121
		mu 0 4 1241 1316 1245 1243
		f 4 2287 -2124 -2127 -2287
		mu 0 4 1316 1242 1244 1245
		f 4 2288 -2286 -2117 -2282
		mu 0 4 1314 1316 1241 1239
		f 4 2289 -2284 -2120 -2288
		mu 0 4 1316 1315 1240 1242
		f 4 2290 -2283 -2281 -2272
		mu 0 4 1312 1314 1235 1310
		f 4 2291 -2269 -2280 -2285
		mu 0 4 1315 1311 1309 1236
		f 4 2292 -2289 -2291 -2275
		mu 0 4 1313 1316 1314 1312
		f 4 -2293 -2274 -2292 -2290
		mu 0 4 1316 1313 1311 1315;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
	setAttr ".vcs" 2;
createNode transform -n "HAIR2_povjazka_Hair2" -p "PlayerMale_Hair2";
	rename -uid "67F43226-4359-7476-D966-FD922B7AC272";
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
createNode mesh -n "HAIR2_povjazka_Hair2Shape" -p "HAIR2_povjazka_Hair2";
	rename -uid "94CD7195-4C2E-CF00-AE1C-278D0D92F422";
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
createNode mesh -n "HAIR2_povjazka_Hair2ShapeOrig" -p "HAIR2_povjazka_Hair2";
	rename -uid "0F77C1BA-43A4-9C3A-B06D-6BBCA0EADFFD";
	setAttr -k off ".v";
	setAttr ".io" yes;
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 496 ".uvst[0].uvsp";
	setAttr ".uvst[0].uvsp[0:249]" -type "float2" 0.980667 0.25250182 0.980667
		 0.2364631 0.99415195 0.2364631 0.99415195 0.25250182 0.96718228 0.25250182 0.96718228
		 0.2364631 0.95369756 0.25250182 0.95369756 0.2364631 0.980667 0.22042429 0.99415195
		 0.22042429 0.96718228 0.22042429 0.95369756 0.22042429 0.99415195 0.26854062 0.980667
		 0.26854062 0.96718228 0.26854062 0.95369756 0.26854062 0.99415195 0.28457937 0.980667
		 0.28457937 0.96718228 0.28457937 0.95369756 0.28457937 0.99415195 0.30061814 0.980667
		 0.30061814 0.96718228 0.30061814 0.95369756 0.30061814 0.99415195 0.31665686 0.980667
		 0.31665686 0.96718228 0.31665686 0.95369756 0.31665686 0.99415195 0.3326956 0.980667
		 0.3326956 0.96718228 0.3326956 0.95369756 0.3326956 0.99415195 0.34873438 0.99415195
		 0.36477318 0.980667 0.36477318 0.980667 0.34873438 0.96718228 0.36477318 0.96718228
		 0.34873438 0.95369756 0.36477318 0.95369756 0.34873438 0.99415195 0.38081193 0.99415195
		 0.39685068 0.980667 0.39685068 0.980667 0.38081193 0.96718228 0.39685068 0.96718228
		 0.38081193 0.95369756 0.39685068 0.95369756 0.38081193 0.99415195 0.41288939 0.99415195
		 0.42892805 0.980667 0.42892805 0.980667 0.41288939 0.96718228 0.42892805 0.96718228
		 0.41288939 0.95369756 0.42892805 0.95369756 0.41288939 0.99415195 0.44479325 0.99415195
		 0.46083179 0.980667 0.46083179 0.980667 0.44479325 0.96718228 0.46083179 0.96718228
		 0.44479325 0.95369756 0.46083179 0.95369756 0.44479325 0.99415195 0.47687021 0.980667
		 0.47687027 0.96718228 0.47687027 0.95369756 0.47687027 0.99415195 0.011920489 0.99415195
		 0.027959384 0.980667 0.027959384 0.980667 0.011920489 0.96718228 0.027959384 0.96718228
		 0.011920489 0.95369756 0.027959384 0.95369756 0.011920489 0.99415195 0.49308315 0.980667
		 0.49308315 0.96718228 0.49308315 0.95369756 0.49308315 0.99415195 0.0439981 0.980667
		 0.0439981 0.96718228 0.0439981 0.95369756 0.0439981 0.99415195 0.060036831 0.980667
		 0.060036831 0.96718228 0.060036831 0.95369756 0.060036831 0.99415195 0.076075681
		 0.980667 0.076075681 0.99415195 0.092114411 0.980667 0.092114411 0.99415195 0.10815313
		 0.980667 0.10815313 0.96718228 0.076075681 0.96718228 0.092114411 0.96718228 0.10815313
		 0.95369756 0.076075681 0.95369756 0.092114411 0.95369756 0.10815313 0.99415195 0.12419178
		 0.980667 0.12419178 0.99415195 0.14023069 0.980667 0.14023069 0.99415195 0.15626925
		 0.980667 0.15626925 0.99415195 0.17230812 0.980667 0.17230812 0.99415195 0.18834677
		 0.980667 0.18834677 0.99415195 0.20438558 0.980667 0.20438558 0.96718228 0.12419178
		 0.96718228 0.14023069 0.96718228 0.15626925 0.95369756 0.12419178 0.95369756 0.14023069
		 0.95369756 0.15626925 0.96718228 0.17230812 0.96718228 0.18834677 0.96718228 0.20438558
		 0.95369756 0.17230812 0.95369756 0.18834677 0.95369756 0.20438558 0.99182582 0.26854062
		 0.99182576 0.25250182 0.99415195 0.25250182 0.99415195 0.26854062 0.980667 0.25250182
		 0.980667 0.26854062 0.96718228 0.26854062 0.96718228 0.25250182 0.96201038 0.25250182
		 0.96201038 0.26854062 0.95369756 0.26854062 0.95369756 0.25250182 0.99182582 0.28457937
		 0.99415195 0.28457937 0.980667 0.28457937 0.96718228 0.28457937 0.96201038 0.28457937
		 0.95369756 0.28457937 0.99182576 0.2364631 0.99415195 0.2364631 0.96718228 0.2364631
		 0.980667 0.2364631 0.95369756 0.2364631 0.96201038 0.2364631 0.99182576 0.22042429
		 0.99415195 0.22042429 0.96718228 0.22042429 0.980667 0.22042429 0.96201038 0.22042429
		 0.95369756 0.22042429 0.99182576 0.20438558 0.99415195 0.20438558 0.96718228 0.20438558
		 0.980667 0.20438558 0.96201038 0.20438558 0.95369756 0.20438558 0.99182576 0.18834677
		 0.99415195 0.18834677 0.96718228 0.18834677 0.980667 0.18834677 0.96201038 0.18834677
		 0.95369756 0.18834677 0.99182576 0.17230812 0.99415195 0.17230812 0.96718228 0.17230812
		 0.980667 0.17230812 0.96201038 0.17230812 0.95369756 0.17230812 0.99415195 0.15626925
		 0.99182582 0.15626925 0.99182576 0.14023069 0.99415195 0.14023069 0.980667 0.15626925
		 0.96718228 0.15626925 0.96718228 0.14023069 0.980667 0.14023069 0.96201038 0.14023069
		 0.96201038 0.15626925 0.95369756 0.15626925 0.95369756 0.14023069 0.99415195 0.12419178
		 0.99182582 0.12419178 0.99182576 0.10815313 0.99415195 0.10815313 0.980667 0.12419178
		 0.96718228 0.12419178 0.96718228 0.10815313 0.980667 0.10815313 0.96201038 0.10815313
		 0.96201038 0.12419178 0.95369756 0.12419178 0.95369756 0.10815313 0.99415195 0.092114411
		 0.99182582 0.092114411 0.99182576 0.076075681 0.99415195 0.076075681 0.980667 0.092114411
		 0.96718228 0.092114411 0.96718228 0.076075681 0.980667 0.076075681 0.96201038 0.076075681
		 0.96201038 0.092114411 0.95369756 0.092114411 0.95369756 0.076075681 0.99415195 0.060036831
		 0.99182582 0.060036831 0.99182576 0.0439981 0.99415195 0.0439981 0.980667 0.060036831
		 0.96718228 0.060036831 0.96718228 0.0439981 0.980667 0.0439981 0.96201038 0.0439981
		 0.96201038 0.060036831 0.95369756 0.060036831 0.95369756 0.0439981 0.99182576 0.027959384
		 0.99415195 0.027959384 0.96718228 0.027959384 0.980667 0.027959384 0.96201038 0.027959384
		 0.95369756 0.027959384 0.99415195 0.49308315 0.99182582 0.49308315 0.99182576 0.47721893
		 0.99415195 0.47721896 0.980667 0.49308315 0.96718228 0.49308315 0.96718228 0.47721896
		 0.980667 0.47721896 0.96201038 0.47721893 0.96201038 0.49308318 0.95369756 0.49308315
		 0.95369756 0.47721896 0.99182582 0.011920489 0.99415195 0.011920489 0.96718228 0.011920489
		 0.980667 0.011920489 0.96201038 0.011920489 0.95369756 0.011920489 0.99182576 0.46117979
		 0.99415195 0.46117976 0.96718228 0.46117976 0.980667 0.46117976 0.96201038 0.46117976
		 0.95369756 0.46117976;
	setAttr ".uvst[0].uvsp[250:495]" 0.99182576 0.44514105 0.99415195 0.44514105
		 0.96718228 0.44514105 0.980667 0.44514105 0.95369756 0.44514105 0.96201038 0.44514105
		 0.99182576 0.42892805 0.99415195 0.42892805 0.99415195 0.41288939 0.99182576 0.41288939
		 0.99415195 0.39685068 0.99182576 0.39685071 0.96718228 0.42892805 0.980667 0.42892805
		 0.96718228 0.41288939 0.980667 0.41288939 0.96718228 0.39685068 0.980667 0.39685068
		 0.95369756 0.42892805 0.96201038 0.42892802 0.95369756 0.41288939 0.96201038 0.41288936
		 0.95369756 0.39685068 0.96201038 0.39685068 0.99182576 0.38081193 0.99415195 0.38081193
		 0.99415195 0.36477318 0.99182576 0.36477318 0.99182576 0.34873438 0.99415195 0.34873438
		 0.99182576 0.3326956 0.99415195 0.3326956 0.99182576 0.31665686 0.99415195 0.31665686
		 0.99182576 0.30061814 0.99415195 0.30061814 0.96718228 0.38081193 0.980667 0.38081193
		 0.96718228 0.36477318 0.980667 0.36477318 0.96718228 0.34873438 0.980667 0.34873438
		 0.95369756 0.38081193 0.96201038 0.38081193 0.95369756 0.36477318 0.96201038 0.36477318
		 0.95369756 0.34873438 0.96201038 0.34873438 0.96718228 0.3326956 0.980667 0.3326956
		 0.96718228 0.31665686 0.980667 0.31665686 0.96718228 0.30061814 0.980667 0.30061814
		 0.95369756 0.3326956 0.96201038 0.3326956 0.95369756 0.31665686 0.96201038 0.31665686
		 0.95369756 0.30061814 0.96201038 0.30061814 0.94146103 0.26810095 0.94146103 0.25214413
		 0.94769597 0.25214413 0.94769597 0.26810095 0.93173945 0.23618731 0.93890452 0.23618731
		 0.93958122 0.25214413 0.93173945 0.25214413 0.94146103 0.28405777 0.94769597 0.28405777
		 0.94043064 0.22023049 0.93173945 0.22023049 0.94146103 0.23618731 0.94769597 0.23618731
		 0.93935609 0.26810095 0.93173945 0.26810095 0.94146103 0.22023049 0.94769597 0.22023049
		 0.93901801 0.28405774 0.93173945 0.28405777 0.94146103 0.20427369 0.94769597 0.20427369
		 0.94043064 0.30001491 0.93173945 0.30001491 0.94146103 0.18831688 0.94769597 0.18831688
		 0.94043064 0.31597137 0.94769597 0.30001491 0.94769597 0.31597137 0.94146103 0.17236012
		 0.94769597 0.17236012 0.94043064 0.33192819 0.94769597 0.33192819 0.94146103 0.1564033
		 0.94146103 0.1404465 0.94769597 0.1404465 0.94769597 0.1564033 0.94043064 0.36384216
		 0.94043064 0.34788537 0.94769597 0.34788537 0.94769597 0.36384216 0.94146103 0.12448968
		 0.94146103 0.10853252 0.94769597 0.10853252 0.94769597 0.12448968 0.94043064 0.39575613
		 0.94043064 0.37979895 0.94769597 0.37979895 0.94769597 0.39575613 0.94146103 0.092575714
		 0.94146103 0.07661891 0.94769597 0.07661891 0.94769597 0.092575714 0.94043064 0.42766905
		 0.94043064 0.41171223 0.94769597 0.41171223 0.94769597 0.42766905 0.94146103 0.060662076
		 0.94146103 0.044705272 0.94769597 0.044705272 0.94769597 0.060662076 0.94043064 0.45958298
		 0.94043064 0.44362622 0.94769597 0.44362622 0.94769597 0.45958298 0.94146103 0.028748468
		 0.94769597 0.028748468 0.94043064 0.4755398 0.94769597 0.4755398 0.94146103 0.49149692
		 0.94146103 0.4755398 0.94769597 0.4755398 0.94769597 0.49149695 0.94043064 0.028748468
		 0.94043064 0.012791663 0.94769597 0.012791663 0.94769597 0.028748468 0.94146103 0.012791663
		 0.94769597 0.012791663 0.94043064 0.49149698 0.94769597 0.49149695 0.94146103 0.45958298
		 0.94769597 0.45958298 0.94043064 0.044705272 0.94769597 0.044705272 0.94146103 0.44362622
		 0.94769597 0.44362622 0.94043064 0.060662076 0.94769597 0.060662076 0.94146103 0.42766905
		 0.94769597 0.42766905 0.94146103 0.41171223 0.94769597 0.41171223 0.94146103 0.39575613
		 0.94769597 0.39575613 0.94043064 0.07661891 0.94769597 0.07661891 0.94043064 0.092575714
		 0.94769597 0.092575714 0.94043064 0.10853252 0.94769597 0.10853252 0.94146103 0.37979895
		 0.94769597 0.37979895 0.94146103 0.36384216 0.94769597 0.36384216 0.94146103 0.34788537
		 0.94769597 0.34788537 0.94146103 0.33192819 0.94769597 0.33192819 0.94146103 0.31597137
		 0.94769597 0.31597137 0.94146103 0.30001491 0.94769597 0.30001491 0.94043064 0.12448968
		 0.94769597 0.12448968 0.94043064 0.1404465 0.94769597 0.1404465 0.94043064 0.1564033
		 0.94769597 0.1564033 0.94043064 0.17236012 0.94769597 0.17236012 0.94043064 0.18831688
		 0.94769597 0.18831688 0.94043064 0.20427369 0.94769597 0.20427369 0.94769597 0.22023049
		 0.93173945 0.20427369 0.93173945 0.18831688 0.93173945 0.17236012 0.93173945 0.1564033
		 0.93173945 0.1404465 0.93173945 0.12448968 0.93173945 0.10853252 0.93173945 0.092575714
		 0.93173945 0.07661891 0.93173945 0.060662076 0.93173945 0.044705272 0.93173945 0.028748468
		 0.93173945 0.012791663 0.93173945 0.4755398 0.93173945 0.49149695 0.93173945 0.45958298
		 0.93173945 0.44362622 0.93173945 0.42766905 0.93173945 0.41171223 0.93173945 0.39575613
		 0.93173945 0.37979895 0.93173945 0.36384216 0.93173945 0.34788537 0.93173945 0.33192819
		 0.93173945 0.31597137 0.93173945 0.23618731 0.93173945 0.25214413 0.93173945 0.22023049
		 0.93173945 0.20427369 0.93173945 0.18831688 0.93173945 0.17236012 0.93173945 0.1564033
		 0.93173945 0.1404465 0.93173945 0.12448968 0.93173945 0.10853252 0.93173945 0.092575714
		 0.93173945 0.07661891 0.93173945 0.060662076 0.93173945 0.044705272 0.93173945 0.028748468
		 0.93173945 0.012791663 0.93173945 0.4755398 0.93173945 0.49149695 0.93173945 0.45958298
		 0.93173945 0.44362622 0.93173945 0.42766905 0.93173945 0.41171223 0.93173945 0.39575613
		 0.93173945 0.37979895 0.93173945 0.36384216 0.93173945 0.34788537 0.93173945 0.33192819
		 0.93173945 0.31597137 0.93173945 0.30001491 0.93173945 0.28405777 0.93173945 0.26810095
		 0.94769597 0.23618731 0.94769597 0.25214413 0.94769597 0.26810095 0.94769597 0.28405777;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 360 ".vt";
	setAttr ".vt[0:165]"  2.24743319 194.38458252 10.060709 2.10765505 196.22648621 9.43594551
		 -1.031068563 196.15275574 9.77521992 -1.099453211 194.3740387 10.60194874 -1.11856079 192.98770142 11.0087099075
		 2.62197042 193.021118164 10.67384338 -1.16681385 191.28341675 10.93549442 2.58822131 191.35653687 10.59275436
		 0.55458444 196.17619324 9.9307642 0.75070006 194.36824036 10.65203857 0.95512134 192.98716736 11.17380428
		 0.8948279 191.33712769 11.063975334 4.024501801 194.29078674 9.2003994 3.8712213 196.12980652 8.77052402
		 4.36448669 192.99287415 9.61319828 4.44505739 191.35005188 9.47036171 5.82163 194.19630432 7.97326469
		 5.62944317 196.060684204 7.61829901 6.075337887 192.82809448 8.13173485 5.96754646 191.30247498 7.88765574
		 7.42071152 193.95343018 6.089721203 7.27351141 195.95983887 5.88425493 7.64971924 192.5920105 6.027603626
		 7.28343916 191.24125671 5.85969543 8.52050495 193.80940247 3.67763424 8.25887489 195.91586304 3.59466338
		 8.66920757 192.48173523 3.70300817 8.19908905 191.16055298 3.6165781 8.96429157 193.78239441 1.37556446
		 8.74604702 195.90539551 1.29267704 9.05556488 192.5 1.45604944 8.6241703 191.23472595 1.50691175
		 9.41310978 193.91642761 -2.23971105 9.18744659 195.92366028 -2.38643813 9.56583023 192.51782227 -2.088123798
		 9.17299938 191.30686951 -2.061116934 9.15162182 194.22727966 -6.15607643 8.50158691 195.99351501 -6.19397926
		 9.81419373 192.74760437 -6.31080055 9.63937092 191.4997406 -6.083985329 7.92089033 194.40606689 -9.18946934
		 7.25216007 196.04258728 -8.77849674 8.37659836 192.91239929 -9.45639324 8.20280552 191.66366577 -9.40634918
		 5.1389699 194.29997253 -11.66323757 4.82816172 195.91949463 -10.87705231 5.20225716 192.80775452 -11.87866116
		 5.29970741 191.58006287 -11.87269115 2.8684361 194.21572876 -12.56821346 2.70138359 195.90029907 -11.67509747
		 2.89438891 192.72145081 -12.72140789 2.92825317 191.43238831 -12.71876049 -0.77090448 194.23831177 -12.60496044
		 -0.87330419 195.92146301 -11.69097042 -0.79698807 192.68217468 -12.86026669 -0.86437148 191.47157288 -12.99272251
		 0.9577511 195.93736267 -11.70470524 1.12299812 194.29611206 -12.83538151 1.077421784 192.72845459 -12.99456501
		 1.069277048 191.38920593 -12.86757374 6.056865692 196.041534424 -10.10964584 6.51889467 194.39131165 -10.70693588
		 6.67765808 192.85932922 -11.017620087 6.70930004 191.634552 -10.91846848 7.93664789 196.039016724 -7.58546495
		 8.61879158 194.36421204 -7.77297544 9.22720814 192.87072754 -7.96037245 9.14483261 191.64048767 -7.81118822
		 8.85072803 195.95872498 -4.35372496 9.49768734 194.14457703 -4.28759003 10.009973526 192.67987061 -4.2586937
		 9.70490551 191.46102905 -4.12809467 9.029147148 195.93673706 -0.9232614 9.17549419 193.8692627 -0.72756845
		 9.2955389 192.41902161 -0.58335733 8.88945866 191.25524902 -0.56374085 -3.25056624 194.15574646 -12.33302975
		 -3.23754025 195.81974792 -11.42989826 -3.28846931 192.73852539 -12.63060474 -3.42213058 191.58100891 -12.58294964
		 -5.89417076 194.15538025 -11.089345932 -5.38757277 195.81640625 -10.55638504 -6.24484682 192.89141846 -11.39812756
		 -6.25730562 191.78819275 -11.35908985 -7.89093924 194.30921936 -9.11125183 -7.1144886 196.014831543 -8.74803448
		 -9.12628078 194.29846191 -6.23590469 -8.50392151 196.13453674 -6.034783363 -9.48727894 194.31210327 -3.26011491
		 -8.92597866 196.13658142 -3.2303865 -8.41208744 193.091720581 -9.3316679 -9.61208916 192.98396301 -6.3143549
		 -9.70170784 192.99304199 -3.25327229 -8.38111019 191.94778442 -9.31412411 -9.65407467 191.81806946 -6.1581955
		 -9.45176315 191.61192322 -3.17134452 -9.22793579 194.12258911 -0.26291132 -8.99073887 196.013839722 -0.41565126
		 -8.99984455 194.15525818 2.12523127 -8.74908924 195.97247314 2.16805005 -8.24059772 194.048126221 4.50961161
		 -8.00048065186 195.97143555 4.55108213 -6.90986252 194.17446899 6.9701066 -6.58920145 196.04246521 6.77895069
		 -5.19747162 194.35136414 8.63697338 -4.83330536 196.090255737 8.086274147 -3.38809204 194.4598999 9.62437534
		 -2.97918558 196.20925903 9.037707329 -9.19436169 192.7966156 -0.14755064 -8.93901253 192.66479492 2.10182881
		 -8.24585152 192.5189209 4.47205544 -8.88032532 191.38539124 -0.19691762 -8.58480072 191.31591797 2.0010473728
		 -7.9584918 191.25939941 4.26137877 -7.064506054 192.79644775 6.96619797 -5.52885199 192.96176147 8.73424149
		 -3.67005873 193.019515991 9.97406292 -6.85168219 191.32342529 6.8269434 -5.63390636 191.34985352 8.63074207
		 -3.78724623 191.39039612 10.13135624 1.93943965 194.19813538 8.19571114 1.8389287 195.17134094 7.83540344
		 0.43225369 195.11936951 8.30953979 0.46095935 194.15556335 8.74841309 0.51206416 193.37446594 8.97807217
		 2.09637785 193.35006714 8.49421501 0.60033494 192.37214661 9.19547844 2.18451381 192.36239624 8.69102764
		 -0.94405061 195.13563538 8.16139507 -1.027399063 194.18972778 8.60064507 -1.1212616 193.38514709 8.86120605
		 -1.14273977 192.36343384 9.047319412 3.48425484 194.14579773 7.42063332 3.34716868 195.11334229 7.15762472
		 3.62077498 193.22773743 7.61931086 3.70245957 192.31201172 7.80210924 4.899436 193.93981934 6.32480097
		 4.77748442 194.98379517 6.13734865 4.95772362 192.98388672 6.38297939 4.95824242 192.11808777 6.43882704
		 6.10348272 193.71549988 4.79216146 6.046170235 194.82672119 4.68401003 6.075926304 192.67272949 4.78229856
		 6.010280132 192.02571106 4.76423883 6.87023592 193.63130188 2.93956709 6.79343367 194.76231384 2.87274122
		 6.87753057 192.60238647 2.93440533 6.81853724 191.9995575 2.93588591 7.2876339 193.71862793 1.040903449
		 7.21638584 194.84547424 1.0026632547 7.25441456 192.72735596 1.12900102 7.21336842 192.014404297 1.15395916
		 7.44993782 194.94657898 -0.72205085 7.50227833 193.77658081 -0.65636414 7.68032503 193.81118774 -2.15673828
		 7.5955162 194.95832825 -2.18355155 7.41151714 192.79678345 -0.5004133 7.61232042 192.87260437 -2.064820766
		 7.36287308 191.98316956 -0.47635028 7.58688927 192.044235229 -1.99822807 7.37545109 195.0044250488 -3.70129824
		 7.6733861 193.89816284 -3.73699093 7.39687824 194.041412354 -5.28308535 7.029456615 195.14370728 -5.18199015
		 7.79067373 193.027893066 -3.6485219 7.61900949 193.15480042 -5.21652269;
	setAttr ".vt[166:331]" 7.89700699 192.19737244 -3.60637164 7.84140587 192.32150269 -5.23141527
		 6.50939417 195.18835449 -6.43580055 6.9198494 194.19558716 -6.69755173 6.25027275 194.24685669 -7.96013784
		 5.84044886 195.22036743 -7.50313807 7.17160988 193.24778748 -6.73421001 6.46182823 193.26937866 -8.10691166
		 7.4087081 192.39047241 -6.76860332 6.63975763 192.38206482 -8.16618633 4.92655754 195.16680908 -8.53417587
		 5.25499344 194.20132446 -9.062129974 3.96942115 194.11082458 -9.92852879 3.74557042 195.053985596 -9.23466969
		 5.36722946 193.16802979 -9.19328785 4.07131958 193.053146362 -9.99463367 5.48414373 192.24229431 -9.29728794
		 4.17673922 192.13624573 -10.072650909 2.44407439 194.060531616 -10.49077034 2.32718515 195.019500732 -9.93482494
		 2.43954921 193.032104492 -10.61052513 2.47369623 192.085861206 -10.72962761 0.81209999 195.054733276 -10.20932007
		 0.87259698 194.11196899 -10.79297638 -0.86870086 194.078735352 -10.53356361 -0.87327486 195.031799316 -10.11695671
		 0.85777324 193.074905396 -10.88278198 -0.86565924 193.093017578 -10.72277069 0.87657619 192.086471558 -10.91567993
		 -0.88852483 192.20904541 -10.78901482 -2.86415339 194.054763794 -10.24196815 -2.74893975 194.93939209 -9.77307129
		 -2.88594675 193.10296631 -10.49909782 -2.91647339 192.27230835 -10.55727005 -4.72809982 194.085540771 -9.30357933
		 -4.52093315 194.95808411 -8.98583221 -4.88821554 193.27848816 -9.49253368 -5.025371552 192.48265076 -9.60612965
		 -6.38420105 194.075042725 -7.66653585 -6.050891876 195.0028686523 -7.4147048 -7.049791336 195.14605713 -5.19367647
		 -7.35167885 194.11228943 -5.36242056 -7.44621229 195.10025024 -2.82964277 -7.67358303 194.011169434 -2.88952351
		 -6.53773355 193.30490112 -7.7056489 -7.55343485 193.2109375 -5.40239 -7.68568373 193.10862732 -2.90709114
		 -6.76011848 192.60147095 -7.86001158 -7.65181875 192.45330811 -5.38114405 -7.6266923 192.28225708 -2.872334
		 -7.52399397 193.93659973 -0.54351461 -7.45116568 195.024047852 -0.52828205 -7.15467119 195.06086731 1.58612704
		 -7.25876188 193.90142822 1.55558491 -6.60519552 193.79286194 3.58496165 -6.53125906 194.91673279 3.56843877
		 -5.64925671 193.88946533 5.41939783 -5.55270338 194.91784668 5.36902571 -4.3185339 194.05847168 6.85726309
		 -4.15326834 195.018615723 6.64698267 -2.70144916 194.22409058 7.85413313 -2.55436134 195.13525391 7.51821566
		 -7.40383625 192.98085022 -0.57613921 -7.16508675 192.92280579 1.48048663 -6.54034948 192.79721069 3.51008844
		 -7.29484367 192.12979126 -0.54004979 -7.029130936 192.017868042 1.45053244 -6.40406752 191.91622925 3.43433642
		 -5.65812254 192.93725586 5.39042854 -4.43674231 193.13656616 6.95220852 -2.86131597 193.33384705 8.092542648
		 -5.5445323 192.017272949 5.37677002 -4.40228224 192.12490845 6.94531059 -2.93339348 192.23016357 8.21437454
		 2.15383315 195.94110107 9.65307426 3.95995545 195.83843994 8.96241474 5.78413773 195.77288818 7.80273438
		 7.41463041 195.63519287 5.99346924 8.40173531 195.56452942 3.64555335 8.89476585 195.55453491 1.31994379
		 9.17403603 195.60700989 -0.89017367 9.33038902 195.60552979 -2.36865854 9.035083771 195.66618347 -4.35259247
		 8.66646671 195.7074585 -6.20599747 8.071257591 195.75616455 -7.63466787 7.35095644 195.75801086 -8.84647751
		 6.13944387 195.75849915 -10.22507858 4.8789134 195.6353302 -11.011417389 2.76075792 195.66229248 -11.96728039
		 0.99392641 195.70265198 -12.013882637 -0.86411226 195.67698669 -11.95565319 -3.28069115 195.57756042 -11.70160198
		 -5.55258656 195.56988525 -10.76100159 -7.30829096 195.7386322 -8.86241436 -8.65951729 195.83241272 -6.088576317
		 -9.12645531 195.81071472 -3.24873996 -9.14818192 195.70953369 -0.38807875 -8.84919548 195.66648865 2.17279625
		 -8.11493874 195.65335083 4.57683372 -6.73156643 195.74385071 6.88358355 -4.99842548 195.84561157 8.31564236
		 -3.097652435 195.95884705 9.26854897 -1.065453529 195.92250061 10.12435246 0.59679604 195.92907715 10.25411606
		 -1.019174576 191.56414795 8.95926285 -3.013405085 191.55175781 8.23699093 -4.47590733 191.45420837 6.97321749
		 -5.444664 191.30937195 5.37881994 -6.30021858 191.23529053 3.35796881 -6.94195223 191.32705688 1.43662238
		 -7.21987534 191.42950439 -0.45841581 -7.59118843 191.59094238 -2.82639933 -7.68594265 191.82698059 -5.30029154
		 -6.74611044 191.9213562 -7.82893801 -5.074516296 191.87867737 -9.57400417 -2.8658278 191.66522217 -10.54449844
		 -0.81098151 191.61065674 -10.82954025 0.88963687 191.61158752 -10.94750214 2.47281957 191.56889343 -10.78109741
		 4.26287127 191.55697632 -10.0094261169 5.49637032 191.67926025 -9.27461624 6.68049383 191.78639221 -8.078635216
		 7.42614794 191.78924561 -6.7101593 7.8244009 191.72850037 -5.22199488 7.85192823 191.59983826 -3.59977078
		 7.51176357 191.44013977 -1.95818686 7.28783131 191.37518311 -0.56213152 7.08736372 191.37309265 1.093768001
		 6.61504364 191.31738281 2.85065651 5.8198185 191.33119202 4.72614288 1.76641214 195.97976685 7.5952487
		 3.18344188 196.015670776 7.049246788 4.65290022 195.90855408 6.14028502 6.00010490417 195.75868225 4.69358778
		 6.73892498 195.74320984 2.87475657 7.12134886 195.76097107 0.97811639 7.36977577 195.79620361 -0.80514407
		 7.49192667 195.80276489 -2.12472296 7.22834015 195.79447937 -3.74679661 6.94683123 195.82246399 -5.19710684
		 6.46454477 195.87580872 -6.41436958 5.84981012 195.88516235 -7.38607454 4.9950614 195.90983582 -8.44304657
		 3.81077957 195.78619385 -9.08221817 2.24583292 195.77301025 -9.67957115 0.77860856 195.82247925 -9.80502415
		 -0.71160275 195.81097412 -9.80889511 -2.62509036 195.68104553 -9.50849724 -4.38566732 195.69062805 -8.86655998
		 -5.86038685 195.84472656 -7.34420443 -6.91197062 195.94013977 -5.15080023 -7.3059082 195.89385986 -2.84291267
		 -7.36510372 195.75994873 -0.48056313 -7.091555595 195.76541138 1.61135292 -6.49084854 195.72058105 3.5941658
		 -5.41853428 195.79238892 5.37478638 -4.11470366 195.83204651 6.4978447 -2.52697754 195.91674805 7.29670858
		 -0.88817859 195.8966217 7.90695667 0.43225276 195.9188385 8.0024232864 -1.23112214 191.92427063 11.11472034
		 -3.8236804 191.94566345 10.21568966 -5.663342 191.87670898 8.72853565 -6.91784477 191.8278656 6.87377453
		 -8.03747654 191.70088196 4.34049129 -8.67615032 191.81137085 2.0083832741;
	setAttr ".vt[332:359]" -8.9669075 191.88145447 -0.22062001 -9.5229969 192.12339783 -3.23585343
		 -9.62712955 192.27352905 -6.27307701 -8.38943863 192.38996887 -9.32419491 -6.28818655 192.27838135 -11.42108822
		 -3.39683318 192.0912323 -12.65303898 -0.80860358 191.9697113 -12.90013409 1.074469805 191.99101257 -13.0099744797
		 2.96205568 192.073944092 -12.77219486 5.28460312 192.1608429 -11.90613842 6.7369132 192.28916931 -11.01735878
		 8.37062359 192.42466736 -9.48146629 9.25445652 192.38418579 -7.92497683 9.80441284 192.24717712 -6.2383852
		 9.92771435 192.19143677 -4.2080965 9.40334225 192.037841797 -2.069103479 9.11736584 191.96179199 -0.57480645
		 8.84154034 191.92401123 1.48640537 8.45270443 191.83288574 3.69157314 7.46203232 191.84332275 5.9667449
		 6.16722918 191.92474365 8.065483093 4.46403313 192.00028991699 9.60320663 2.58969092 191.99420166 10.6179409
		 0.96429211 191.94195557 11.080607414 0.70767522 191.62226868 9.29793739 2.22517228 191.66998291 8.8347311
		 3.7654283 191.61990356 7.89374161 5.019921303 191.48295593 6.52274084;
	setAttr -s 720 ".ed";
	setAttr ".ed[0:165]"  120 123 1 123 122 1 122 121 0 121 120 1 120 125 1 125 124 1
		 124 123 1 125 127 1 127 126 0 126 124 1 123 129 1 129 128 1 128 122 0 124 130 1 130 129 1
		 126 131 0 131 130 1 121 133 0 133 132 1 132 120 1 132 134 1 134 125 1 134 135 1 135 127 0
		 133 137 0 137 136 1 136 132 1 136 138 1 138 134 1 138 139 1 139 135 0 137 141 0 141 140 1
		 140 136 1 140 142 1 142 138 1 142 143 1 143 139 0 141 145 0 145 144 1 144 140 1 144 146 1
		 146 142 1 146 147 1 147 143 0 145 149 0 149 148 1 148 144 1 148 150 1 150 146 1 150 151 1
		 151 147 0 152 155 0 155 154 1 154 153 1 153 152 1 154 157 1 157 156 1 156 153 1 157 159 1
		 159 158 0 158 156 1 160 163 0 163 162 1 162 161 1 161 160 1 162 165 1 165 164 1 164 161 1
		 165 167 1 167 166 0 166 164 1 168 171 0 171 170 1 170 169 1 169 168 1 170 173 1 173 172 1
		 172 169 1 173 175 1 175 174 0 174 172 1 176 179 0 179 178 1 178 177 1 177 176 1 178 181 1
		 181 180 1 180 177 1 181 183 1 183 182 0 182 180 1 179 185 0 185 184 1 184 178 1 184 186 1
		 186 181 1 186 187 1 187 183 0 188 191 0 191 190 1 190 189 1 189 188 0 190 193 1 193 192 1
		 192 189 0 193 195 1 195 194 0 194 192 0 185 188 0 189 184 1 192 186 1 194 187 0 171 176 0
		 177 170 1 180 173 1 182 175 0 163 168 0 169 162 1 172 165 1 174 167 0 155 160 0 161 154 1
		 164 157 1 166 159 0 149 152 0 153 148 1 156 150 1 158 151 0 191 197 0 197 196 1 196 190 1
		 196 198 1 198 193 1 198 199 1 199 195 0 197 201 0 201 200 1 200 196 1 200 202 1 202 198 1
		 202 203 1 203 199 0 201 205 0 205 204 1 204 200 1 206 207 1 207 204 1 205 206 0 208 209 1
		 209 207 1 206 208 0 204 210 1 210 202 1 207 211 1 211 210 1 209 212 1 212 211 1 210 213 1
		 213 203 0 211 214 1 214 213 0 212 215 1 215 214 0 208 217 0 217 216 1;
	setAttr ".ed[166:331]" 216 209 1 218 219 1 219 216 1 217 218 0 218 221 0 221 220 1
		 220 219 1 221 223 0 223 222 1 222 220 1 223 225 0 225 224 1 224 222 1 225 227 0 227 226 1
		 226 224 1 129 226 1 227 128 0 216 228 1 228 212 1 219 229 1 229 228 1 220 230 1 230 229 1
		 228 231 1 231 215 0 229 232 1 232 231 0 230 233 1 233 232 0 222 234 1 234 230 1 224 235 1
		 235 234 1 226 236 1 236 235 1 130 236 1 234 237 1 237 233 0 235 238 1 238 237 0 236 239 1
		 239 238 0 131 239 0 269 240 1 240 1 1 1 8 0 8 269 1 0 9 1 9 10 1 10 5 1 5 0 1 354 355 1
		 355 11 1 11 7 0 7 354 1 268 269 1 8 2 0 2 268 1 9 3 1 3 4 1 4 10 1 355 326 1 326 6 1
		 6 11 0 240 241 1 241 13 1 13 1 0 5 14 1 14 12 1 12 0 1 7 15 0 15 353 1 353 354 1
		 241 242 1 242 17 1 17 13 0 14 18 1 18 16 1 16 12 1 352 353 1 15 19 0 19 352 1 242 243 1
		 243 21 1 21 17 0 18 22 1 22 20 1 20 16 1 351 352 1 19 23 0 23 351 1 243 244 1 244 25 1
		 25 21 0 22 26 1 26 24 1 24 20 1 350 351 1 23 27 0 27 350 1 244 245 1 245 29 1 29 25 0
		 26 30 1 30 28 1 28 24 1 349 350 1 27 31 0 31 349 1 72 246 1 246 247 1 247 33 1 33 72 0
		 73 74 1 74 34 1 34 32 1 32 73 1 347 348 1 348 75 1 75 35 0 35 347 1 68 248 1 248 249 1
		 249 37 1 37 68 0 69 70 1 70 38 1 38 36 1 36 69 1 345 346 1 346 71 1 71 39 0 39 345 1
		 64 250 1 250 251 1 251 41 1 41 64 0 65 66 1 66 42 1 42 40 1 40 65 1 343 344 1 344 67 1
		 67 43 0 43 343 1 60 252 1 252 253 1 253 45 1 45 60 0 61 62 1 62 46 1 46 44 1 44 61 1
		 341 342 1 342 63 1 63 47 0 47 341 1 253 254 1 254 49 1 49 45 0 46 50 1 50 48 1 48 44 1
		 340 341 1 47 51 0;
	setAttr ".ed[332:497]" 51 340 1 56 255 0 255 256 1 256 53 1 53 56 0 57 58 0
		 58 54 1 54 52 1 52 57 1 338 339 1 339 59 0 59 55 0 55 338 1 254 255 1 56 49 0 50 58 1
		 57 48 1 339 340 1 51 59 0 251 252 1 60 41 0 42 62 1 61 40 1 342 343 1 43 63 0 249 250 1
		 64 37 0 38 66 1 65 36 1 344 345 1 39 67 0 247 248 1 68 33 0 34 70 1 69 32 1 346 347 1
		 35 71 0 245 246 1 72 29 0 30 74 1 73 28 1 348 349 1 31 75 0 256 257 1 257 77 1 77 53 0
		 54 78 1 78 76 1 76 52 1 337 338 1 55 79 0 79 337 1 257 258 1 258 81 1 81 77 0 78 82 1
		 82 80 1 80 76 1 79 83 0 83 336 1 336 337 1 258 259 1 259 85 1 85 81 0 87 85 0 259 260 1
		 260 87 1 89 87 0 260 261 1 261 89 1 82 90 1 90 84 1 84 80 1 90 91 1 91 86 1 86 84 1
		 91 92 1 92 88 1 88 86 1 83 93 0 93 335 1 335 336 1 93 94 0 94 334 1 334 335 1 94 95 0
		 95 333 1 333 334 1 261 262 1 262 97 1 97 89 0 99 97 0 262 263 1 263 99 1 263 264 1
		 264 101 1 101 99 0 264 265 1 265 103 1 103 101 0 265 266 1 266 105 1 105 103 0 266 267 1
		 267 107 1 107 105 0 267 268 1 2 107 0 92 108 1 108 96 1 96 88 1 108 109 1 109 98 1
		 98 96 1 109 110 1 110 100 1 100 98 1 95 111 0 111 332 1 332 333 1 111 112 0 112 331 1
		 331 332 1 112 113 0 113 330 1 330 331 1 110 114 1 114 102 1 102 100 1 114 115 1 115 104 1
		 104 102 1 115 116 1 116 106 1 106 104 1 116 4 1 3 106 1 113 117 0 117 329 1 329 330 1
		 117 118 0 118 328 1 328 329 1 118 119 0 119 327 1 327 328 1 119 6 0 326 327 1 325 296 1
		 296 121 1 122 325 1 11 356 1 356 357 1 357 7 1 324 325 1 128 324 1 270 356 1 6 270 1
		 296 297 1 297 133 1 357 358 1 358 15 1 297 298 1 298 137 1 358 359 1 359 19 1;
	setAttr ".ed[498:663]" 298 299 1 299 141 1 359 295 1 295 23 1 299 300 1 300 145 1
		 294 295 1 295 143 1 147 294 1 300 301 1 301 149 1 293 294 1 151 293 1 302 303 1 303 155 1
		 152 302 1 291 292 1 292 158 1 159 291 1 304 305 1 305 163 1 160 304 1 289 290 1 290 166 1
		 167 289 1 306 307 1 307 171 1 168 306 1 287 288 1 288 174 1 175 287 1 308 309 1 309 179 1
		 176 308 1 285 286 1 286 182 1 183 285 1 309 310 1 310 185 1 284 285 1 187 284 1 311 312 1
		 312 191 1 188 311 0 282 283 1 283 194 0 195 282 1 310 311 1 283 284 1 307 308 1 286 287 1
		 305 306 1 288 289 1 303 304 1 290 291 1 301 302 1 292 293 1 312 313 1 313 197 1 281 282 1
		 199 281 1 313 314 1 314 201 1 280 281 1 203 280 1 314 315 1 315 205 1 315 316 1 316 206 1
		 316 317 1 317 208 1 279 280 1 213 279 1 278 279 1 214 278 1 277 278 1 215 277 1 317 318 1
		 318 217 1 318 319 1 319 218 1 319 320 1 320 221 1 320 321 1 321 223 1 321 322 1 322 225 1
		 322 323 1 323 227 1 323 324 1 276 277 1 231 276 1 275 276 1 232 275 1 274 275 1 233 274 1
		 273 274 1 237 273 1 272 273 1 238 272 1 271 272 1 239 271 1 270 271 1 131 270 1 12 241 1
		 240 0 1 16 242 1 20 243 1 24 244 1 28 245 1 73 246 1 32 247 1 69 248 1 36 249 1 65 250 1
		 40 251 1 61 252 1 44 253 1 48 254 1 57 255 0 52 256 1 76 257 1 80 258 1 84 259 1
		 86 260 1 88 261 1 96 262 1 98 263 1 100 264 1 102 265 1 104 266 1 106 267 1 3 268 1
		 9 269 1 119 271 1 118 272 1 117 273 1 113 274 1 112 275 1 111 276 1 95 277 1 94 278 1
		 93 279 1 83 280 1 79 281 1 55 282 1 59 283 0 51 284 1 47 285 1 63 286 1 43 287 1
		 67 288 1 39 289 1 71 290 1 35 291 1 75 292 1 31 293 1 27 294 1 13 297 1 296 1 1 17 298 1
		 21 299 1 25 300 1 29 301 1 72 302 1 33 303 1;
	setAttr ".ed[664:719]" 68 304 1 37 305 1 64 306 1 41 307 1 60 308 1 45 309 1
		 49 310 1 56 311 0 53 312 1 77 313 1 81 314 1 85 315 1 87 316 1 89 317 1 97 318 1
		 99 319 1 101 320 1 103 321 1 105 322 1 107 323 1 2 324 1 8 325 1 326 4 1 116 327 1
		 115 328 1 114 329 1 110 330 1 109 331 1 108 332 1 92 333 1 91 334 1 90 335 1 82 336 1
		 78 337 1 54 338 1 58 339 0 50 340 1 46 341 1 62 342 1 42 343 1 66 344 1 38 345 1
		 70 346 1 34 347 1 74 348 1 30 349 1 26 350 1 22 351 1 18 352 1 14 353 1 5 354 1 10 355 1
		 126 356 1 127 357 1 135 358 1 139 359 1;
	setAttr -s 496 ".n";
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
	setAttr ".n[332:495]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20;
	setAttr -s 360 -ch 1440 ".fc[0:359]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 3
		f 4 4 5 6 -1
		mu 0 4 0 4 5 1
		f 4 7 8 9 -6
		mu 0 4 4 6 7 5
		f 4 10 11 12 -2
		mu 0 4 1 8 9 2
		f 4 13 14 -11 -7
		mu 0 4 5 10 8 1
		f 4 15 16 -14 -10
		mu 0 4 7 11 10 5
		f 4 -4 17 18 19
		mu 0 4 0 3 12 13
		f 4 -5 -20 20 21
		mu 0 4 4 0 13 14
		f 4 -8 -22 22 23
		mu 0 4 6 4 14 15
		f 4 24 25 26 -19
		mu 0 4 12 16 17 13
		f 4 -27 27 28 -21
		mu 0 4 13 17 18 14
		f 4 -29 29 30 -23
		mu 0 4 14 18 19 15
		f 4 31 32 33 -26
		mu 0 4 16 20 21 17
		f 4 -34 34 35 -28
		mu 0 4 17 21 22 18
		f 4 -36 36 37 -30
		mu 0 4 18 22 23 19
		f 4 38 39 40 -33
		mu 0 4 20 24 25 21
		f 4 -41 41 42 -35
		mu 0 4 21 25 26 22
		f 4 -43 43 44 -37
		mu 0 4 22 26 27 23
		f 4 45 46 47 -40
		mu 0 4 24 28 29 25
		f 4 -48 48 49 -42
		mu 0 4 25 29 30 26
		f 4 -50 50 51 -44
		mu 0 4 26 30 31 27
		f 4 52 53 54 55
		mu 0 4 32 33 34 35
		f 4 -55 56 57 58
		mu 0 4 35 34 36 37
		f 4 -58 59 60 61
		mu 0 4 37 36 38 39
		f 4 62 63 64 65
		mu 0 4 40 41 42 43
		f 4 -65 66 67 68
		mu 0 4 43 42 44 45
		f 4 -68 69 70 71
		mu 0 4 45 44 46 47
		f 4 72 73 74 75
		mu 0 4 48 49 50 51
		f 4 -75 76 77 78
		mu 0 4 51 50 52 53
		f 4 -78 79 80 81
		mu 0 4 53 52 54 55
		f 4 82 83 84 85
		mu 0 4 56 57 58 59
		f 4 -85 86 87 88
		mu 0 4 59 58 60 61
		f 4 -88 89 90 91
		mu 0 4 61 60 62 63
		f 4 92 93 94 -84
		mu 0 4 57 64 65 58
		f 4 -95 95 96 -87
		mu 0 4 58 65 66 60
		f 4 -97 97 98 -90
		mu 0 4 60 66 67 62
		f 4 99 100 101 102
		mu 0 4 68 69 70 71
		f 4 -102 103 104 105
		mu 0 4 71 70 72 73
		f 4 -105 106 107 108
		mu 0 4 73 72 74 75
		f 4 109 -103 110 -94
		mu 0 4 64 76 77 65
		f 4 -111 -106 111 -96
		mu 0 4 65 77 78 66
		f 4 -112 -109 112 -98
		mu 0 4 66 78 79 67
		f 4 113 -86 114 -74
		mu 0 4 49 56 59 50
		f 4 -115 -89 115 -77
		mu 0 4 50 59 61 52
		f 4 -116 -92 116 -80
		mu 0 4 52 61 63 54
		f 4 117 -76 118 -64
		mu 0 4 41 48 51 42
		f 4 -119 -79 119 -67
		mu 0 4 42 51 53 44
		f 4 -120 -82 120 -70
		mu 0 4 44 53 55 46
		f 4 121 -66 122 -54
		mu 0 4 33 40 43 34
		f 4 -123 -69 123 -57
		mu 0 4 34 43 45 36
		f 4 -124 -72 124 -60
		mu 0 4 36 45 47 38
		f 4 125 -56 126 -47
		mu 0 4 28 32 35 29
		f 4 -127 -59 127 -49
		mu 0 4 29 35 37 30
		f 4 -128 -62 128 -51
		mu 0 4 30 37 39 31
		f 4 129 130 131 -101
		mu 0 4 69 80 81 70
		f 4 -132 132 133 -104
		mu 0 4 70 81 82 72
		f 4 -134 134 135 -107
		mu 0 4 72 82 83 74
		f 4 136 137 138 -131
		mu 0 4 80 84 85 81
		f 4 -139 139 140 -133
		mu 0 4 81 85 86 82
		f 4 -135 -141 141 142
		mu 0 4 83 82 86 87
		f 4 -138 143 144 145
		mu 0 4 85 84 88 89
		f 4 146 147 -145 148
		mu 0 4 90 91 89 88
		f 4 149 150 -147 151
		mu 0 4 92 93 91 90
		f 4 -140 -146 152 153
		mu 0 4 86 85 89 94
		f 4 -153 -148 154 155
		mu 0 4 94 89 91 95
		f 4 -155 -151 156 157
		mu 0 4 95 91 93 96
		f 4 -142 -154 158 159
		mu 0 4 87 86 94 97
		f 4 -159 -156 160 161
		mu 0 4 97 94 95 98
		f 4 -161 -158 162 163
		mu 0 4 98 95 96 99
		f 4 -150 164 165 166
		mu 0 4 93 92 100 101
		f 4 167 168 -166 169
		mu 0 4 102 103 101 100
		f 4 -168 170 171 172
		mu 0 4 103 102 104 105
		f 4 -172 173 174 175
		mu 0 4 105 104 106 107
		f 4 -175 176 177 178
		mu 0 4 107 106 108 109
		f 4 -178 179 180 181
		mu 0 4 109 108 110 111
		f 4 182 -181 183 -12
		mu 0 4 8 111 110 9
		f 4 -157 -167 184 185
		mu 0 4 96 93 101 112
		f 4 -185 -169 186 187
		mu 0 4 112 101 103 113
		f 4 -187 -173 188 189
		mu 0 4 113 103 105 114
		f 4 -163 -186 190 191
		mu 0 4 99 96 112 115
		f 4 -191 -188 192 193
		mu 0 4 115 112 113 116
		f 4 -193 -190 194 195
		mu 0 4 116 113 114 117
		f 4 -189 -176 196 197
		mu 0 4 114 105 107 118
		f 4 -197 -179 198 199
		mu 0 4 118 107 109 119
		f 4 -199 -182 200 201
		mu 0 4 119 109 111 120
		f 4 -201 -183 -15 202
		mu 0 4 120 111 8 10
		f 4 -195 -198 203 204
		mu 0 4 117 114 118 121
		f 4 -204 -200 205 206
		mu 0 4 121 118 119 122
		f 4 -206 -202 207 208
		mu 0 4 122 119 120 123
		f 4 -208 -203 -17 209
		mu 0 4 123 120 10 11
		f 4 210 211 212 213
		mu 0 4 124 125 126 127
		f 4 214 215 216 217
		mu 0 4 128 129 130 131
		f 4 218 219 220 221
		mu 0 4 132 133 134 135
		f 4 222 -214 223 224
		mu 0 4 136 124 127 137
		f 4 -216 225 226 227
		mu 0 4 130 129 138 139
		f 4 -220 228 229 230
		mu 0 4 134 133 140 141
		f 4 231 232 233 -212
		mu 0 4 125 142 143 126
		f 4 234 235 236 -218
		mu 0 4 131 144 145 128
		f 4 237 238 239 -222
		mu 0 4 135 146 147 132
		f 4 -233 240 241 242
		mu 0 4 143 142 148 149
		f 4 -236 243 244 245
		mu 0 4 145 144 150 151
		f 4 246 -239 247 248
		mu 0 4 152 147 146 153
		f 4 -242 249 250 251
		mu 0 4 149 148 154 155
		f 4 -245 252 253 254
		mu 0 4 151 150 156 157
		f 4 255 -249 256 257
		mu 0 4 158 152 153 159
		f 4 -251 258 259 260
		mu 0 4 155 154 160 161
		f 4 -254 261 262 263
		mu 0 4 157 156 162 163
		f 4 264 -258 265 266
		mu 0 4 164 158 159 165
		f 4 -260 267 268 269
		mu 0 4 161 160 166 167
		f 4 -263 270 271 272
		mu 0 4 163 162 168 169
		f 4 273 -267 274 275
		mu 0 4 170 164 165 171
		f 4 276 277 278 279
		mu 0 4 172 173 174 175
		f 4 280 281 282 283
		mu 0 4 176 177 178 179
		f 4 284 285 286 287
		mu 0 4 180 181 182 183
		f 4 288 289 290 291
		mu 0 4 184 185 186 187
		f 4 292 293 294 295
		mu 0 4 188 189 190 191
		f 4 296 297 298 299
		mu 0 4 192 193 194 195
		f 4 300 301 302 303
		mu 0 4 196 197 198 199
		f 4 304 305 306 307
		mu 0 4 200 201 202 203
		f 4 308 309 310 311
		mu 0 4 204 205 206 207
		f 4 312 313 314 315
		mu 0 4 208 209 210 211
		f 4 316 317 318 319
		mu 0 4 212 213 214 215
		f 4 320 321 322 323
		mu 0 4 216 217 218 219
		f 4 -315 324 325 326
		mu 0 4 211 210 220 221
		f 4 -319 327 328 329
		mu 0 4 215 214 222 223
		f 4 330 -324 331 332
		mu 0 4 224 216 219 225
		f 4 333 334 335 336
		mu 0 4 226 227 228 229
		f 4 337 338 339 340
		mu 0 4 230 231 232 233
		f 4 341 342 343 344
		mu 0 4 234 235 236 237
		f 4 -326 345 -334 346
		mu 0 4 221 220 238 239
		f 4 -329 347 -338 348
		mu 0 4 223 222 240 241
		f 4 349 -333 350 -343
		mu 0 4 242 224 225 243
		f 4 -303 351 -313 352
		mu 0 4 199 198 209 208
		f 4 -307 353 -317 354
		mu 0 4 203 202 213 212
		f 4 355 -312 356 -322
		mu 0 4 217 204 207 218
		f 4 -291 357 -301 358
		mu 0 4 187 186 197 196
		f 4 -295 359 -305 360
		mu 0 4 191 190 201 200
		f 4 361 -300 362 -310
		mu 0 4 205 192 195 206
		f 4 -279 363 -289 364
		mu 0 4 175 174 185 184
		f 4 -283 365 -293 366
		mu 0 4 179 178 189 188
		f 4 367 -288 368 -298
		mu 0 4 193 180 183 194
		f 4 -269 369 -277 370
		mu 0 4 167 166 173 172
		f 4 -272 371 -281 372
		mu 0 4 169 168 177 176
		f 4 373 -276 374 -286
		mu 0 4 181 170 171 182
		f 4 -336 375 376 377
		mu 0 4 229 228 244 245
		f 4 -340 378 379 380
		mu 0 4 233 232 246 247
		f 4 381 -345 382 383
		mu 0 4 248 234 237 249
		f 4 -377 384 385 386
		mu 0 4 245 244 250 251
		f 4 -380 387 388 389
		mu 0 4 247 246 252 253
		f 4 390 391 392 -384
		mu 0 4 249 254 255 248
		f 4 393 394 395 -386
		mu 0 4 250 256 257 251
		f 4 396 -395 397 398
		mu 0 4 258 257 256 259
		f 4 399 -399 400 401
		mu 0 4 260 258 259 261
		f 4 402 403 404 -389
		mu 0 4 252 262 263 253
		f 4 405 406 407 -404
		mu 0 4 262 264 265 263
		f 4 408 409 410 -407
		mu 0 4 264 266 267 265
		f 4 411 412 413 -392
		mu 0 4 254 268 269 255
		f 4 414 415 416 -413
		mu 0 4 268 270 271 269
		f 4 417 418 419 -416
		mu 0 4 270 272 273 271
		f 4 420 421 422 -402
		mu 0 4 261 274 275 260
		f 4 423 -422 424 425
		mu 0 4 276 275 274 277
		f 4 426 427 428 -426
		mu 0 4 277 278 279 276
		f 4 429 430 431 -428
		mu 0 4 278 280 281 279
		f 4 432 433 434 -431
		mu 0 4 280 282 283 281
		f 4 435 436 437 -434
		mu 0 4 282 284 285 283
		f 4 438 -225 439 -437
		mu 0 4 284 136 137 285
		f 4 440 441 442 -410
		mu 0 4 266 286 287 267
		f 4 443 444 445 -442
		mu 0 4 286 288 289 287
		f 4 446 447 448 -445
		mu 0 4 288 290 291 289
		f 4 449 450 451 -419
		mu 0 4 272 292 293 273
		f 4 452 453 454 -451
		mu 0 4 292 294 295 293
		f 4 455 456 457 -454
		mu 0 4 294 296 297 295
		f 4 458 459 460 -448
		mu 0 4 290 298 299 291
		f 4 461 462 463 -460
		mu 0 4 298 300 301 299
		f 4 464 465 466 -463
		mu 0 4 300 302 303 301
		f 4 467 -227 468 -466
		mu 0 4 302 139 138 303
		f 4 469 470 471 -457
		mu 0 4 296 304 305 297
		f 4 472 473 474 -471
		mu 0 4 304 306 307 305
		f 4 475 476 477 -474
		mu 0 4 306 308 309 307
		f 4 478 -230 479 -477
		mu 0 4 308 141 140 309
		f 4 480 481 -3 482
		mu 0 4 310 311 312 313
		f 4 483 484 485 -221
		mu 0 4 314 315 316 317
		f 4 486 -483 -13 487
		mu 0 4 318 310 313 319
		f 4 488 -484 -231 489
		mu 0 4 320 315 314 321
		f 4 490 491 -18 -482
		mu 0 4 311 322 323 312
		f 4 -486 492 493 -238
		mu 0 4 317 316 324 325
		f 4 494 495 -25 -492
		mu 0 4 322 326 327 323
		f 4 -494 496 497 -248
		mu 0 4 325 324 328 329
		f 4 498 499 -32 -496
		mu 0 4 326 330 331 327
		f 4 -498 500 501 -257
		mu 0 4 329 328 332 333
		f 4 502 503 -39 -500
		mu 0 4 330 334 335 331
		f 4 504 505 -45 506
		mu 0 4 336 332 337 338
		f 4 507 508 -46 -504
		mu 0 4 334 339 340 335
		f 4 509 -507 -52 510
		mu 0 4 341 336 338 342
		f 4 511 512 -53 513
		mu 0 4 343 344 345 346
		f 4 514 515 -61 516
		mu 0 4 347 348 349 350
		f 4 517 518 -63 519
		mu 0 4 351 352 353 354
		f 4 520 521 -71 522
		mu 0 4 355 356 357 358
		f 4 523 524 -73 525
		mu 0 4 359 360 361 362
		f 4 526 527 -81 528
		mu 0 4 363 364 365 366
		f 4 529 530 -83 531
		mu 0 4 367 368 369 370
		f 4 532 533 -91 534
		mu 0 4 371 372 373 374
		f 4 535 536 -93 -531
		mu 0 4 368 375 376 369
		f 4 537 -535 -99 538
		mu 0 4 377 371 374 378
		f 4 539 540 -100 541
		mu 0 4 379 380 381 382
		f 4 542 543 -108 544
		mu 0 4 383 384 385 386
		f 4 545 -542 -110 -537
		mu 0 4 375 387 388 376
		f 4 546 -539 -113 -544
		mu 0 4 389 377 378 390
		f 4 547 -532 -114 -525
		mu 0 4 360 367 370 361
		f 4 548 -529 -117 -534
		mu 0 4 372 363 366 373
		f 4 549 -526 -118 -519
		mu 0 4 352 359 362 353
		f 4 550 -523 -121 -528
		mu 0 4 364 355 358 365
		f 4 551 -520 -122 -513
		mu 0 4 344 351 354 345
		f 4 552 -517 -125 -522
		mu 0 4 356 347 350 357
		f 4 553 -514 -126 -509
		mu 0 4 339 343 346 340
		f 4 554 -511 -129 -516
		mu 0 4 348 341 342 349
		f 4 555 556 -130 -541
		mu 0 4 380 391 392 381
		f 4 557 -545 -136 558
		mu 0 4 393 383 386 394
		f 4 559 560 -137 -557
		mu 0 4 391 395 396 392
		f 4 561 -559 -143 562
		mu 0 4 397 393 394 398
		f 4 563 564 -144 -561
		mu 0 4 395 399 400 396
		f 4 565 566 -149 -565
		mu 0 4 399 401 402 400
		f 4 567 568 -152 -567
		mu 0 4 401 403 404 402
		f 4 569 -563 -160 570
		mu 0 4 405 397 398 406
		f 4 571 -571 -162 572
		mu 0 4 407 405 406 408
		f 4 573 -573 -164 574
		mu 0 4 409 407 408 410
		f 4 575 576 -165 -569
		mu 0 4 403 411 412 404
		f 4 577 578 -170 -577
		mu 0 4 411 413 414 412
		f 4 579 580 -171 -579
		mu 0 4 413 415 416 414
		f 4 581 582 -174 -581
		mu 0 4 415 417 418 416
		f 4 583 584 -177 -583
		mu 0 4 417 419 420 418
		f 4 585 586 -180 -585
		mu 0 4 419 421 422 420
		f 4 587 -488 -184 -587
		mu 0 4 421 318 319 422
		f 4 588 -575 -192 589
		mu 0 4 423 409 410 424
		f 4 590 -590 -194 591
		mu 0 4 425 423 424 426
		f 4 592 -592 -196 593
		mu 0 4 427 425 426 428
		f 4 594 -594 -205 595
		mu 0 4 429 427 428 430
		f 4 596 -596 -207 597
		mu 0 4 431 429 430 432
		f 4 598 -598 -209 599
		mu 0 4 433 431 432 434
		f 4 600 -600 -210 601
		mu 0 4 320 433 434 435
		f 4 -237 602 -232 603
		mu 0 4 128 145 142 125
		f 4 -241 -603 -246 604
		mu 0 4 148 142 145 151
		f 4 -250 -605 -255 605
		mu 0 4 154 148 151 157
		f 4 -259 -606 -264 606
		mu 0 4 160 154 157 163
		f 4 -268 -607 -273 607
		mu 0 4 166 160 163 169
		f 4 -370 -608 -373 608
		mu 0 4 173 166 169 176
		f 4 -278 -609 -284 609
		mu 0 4 174 173 176 179
		f 4 -364 -610 -367 610
		mu 0 4 185 174 179 188
		f 4 -290 -611 -296 611
		mu 0 4 186 185 188 191
		f 4 -358 -612 -361 612
		mu 0 4 197 186 191 200
		f 4 -302 -613 -308 613
		mu 0 4 198 197 200 203
		f 4 -352 -614 -355 614
		mu 0 4 209 198 203 212
		f 4 -314 -615 -320 615
		mu 0 4 210 209 212 215
		f 4 -325 -616 -330 616
		mu 0 4 220 210 215 223
		f 4 -346 -617 -349 617
		mu 0 4 238 220 223 241
		f 4 -335 -618 -341 618
		mu 0 4 228 227 230 233
		f 4 -376 -619 -381 619
		mu 0 4 244 228 233 247
		f 4 -385 -620 -390 620
		mu 0 4 250 244 247 253
		f 4 -405 621 -394 -621
		mu 0 4 253 263 256 250
		f 4 -398 -622 -408 622
		mu 0 4 259 256 263 265
		f 4 -401 -623 -411 623
		mu 0 4 261 259 265 267
		f 4 -443 624 -421 -624
		mu 0 4 267 287 274 261
		f 4 -425 -625 -446 625
		mu 0 4 277 274 287 289
		f 4 -449 626 -427 -626
		mu 0 4 289 291 278 277
		f 4 -461 627 -430 -627
		mu 0 4 291 299 280 278
		f 4 -464 628 -433 -628
		mu 0 4 299 301 282 280
		f 4 -467 629 -436 -629
		mu 0 4 301 303 284 282
		f 4 630 -439 -630 -469
		mu 0 4 138 136 284 303
		f 4 631 -223 -631 -226
		mu 0 4 129 124 136 138
		f 4 -604 -211 -632 -215
		mu 0 4 128 125 124 129
		f 4 632 -601 -490 -479
		mu 0 4 436 433 320 321
		f 4 633 -599 -633 -476
		mu 0 4 437 431 433 436
		f 4 634 -597 -634 -473
		mu 0 4 438 429 431 437
		f 4 635 -595 -635 -470
		mu 0 4 439 427 429 438
		f 4 636 -593 -636 -456
		mu 0 4 440 425 427 439
		f 4 637 -591 -637 -453
		mu 0 4 441 423 425 440
		f 4 638 -589 -638 -450
		mu 0 4 442 409 423 441
		f 4 639 -574 -639 -418
		mu 0 4 443 407 409 442
		f 4 640 -572 -640 -415
		mu 0 4 444 405 407 443
		f 4 641 -570 -641 -412
		mu 0 4 445 397 405 444
		f 4 642 -562 -642 -391
		mu 0 4 446 393 397 445
		f 4 643 -558 -643 -383
		mu 0 4 447 383 393 446
		f 4 644 -543 -644 -344
		mu 0 4 448 384 383 447
		f 4 645 -547 -645 -351
		mu 0 4 449 377 389 450
		f 4 646 -538 -646 -332
		mu 0 4 451 371 377 449
		f 4 647 -533 -647 -323
		mu 0 4 452 372 371 451
		f 4 648 -549 -648 -357
		mu 0 4 453 363 372 452
		f 4 649 -527 -649 -311
		mu 0 4 454 364 363 453
		f 4 650 -551 -650 -363
		mu 0 4 455 355 364 454
		f 4 651 -521 -651 -299
		mu 0 4 456 356 355 455
		f 4 652 -553 -652 -369
		mu 0 4 457 347 356 456
		f 4 653 -515 -653 -287
		mu 0 4 458 348 347 457
		f 4 654 -555 -654 -375
		mu 0 4 459 341 348 458
		f 4 655 -510 -655 -275
		mu 0 4 460 336 341 459
		f 4 -502 -505 -656 -266
		mu 0 4 333 332 336 460
		f 4 656 -491 657 -234
		mu 0 4 461 322 311 462
		f 4 658 -495 -657 -243
		mu 0 4 463 326 322 461
		f 4 659 -499 -659 -252
		mu 0 4 464 330 326 463
		f 4 660 -503 -660 -261
		mu 0 4 465 334 330 464
		f 4 661 -508 -661 -270
		mu 0 4 466 339 334 465
		f 4 662 -554 -662 -371
		mu 0 4 467 343 339 466
		f 4 663 -512 -663 -280
		mu 0 4 468 344 343 467
		f 4 664 -552 -664 -365
		mu 0 4 469 351 344 468
		f 4 665 -518 -665 -292
		mu 0 4 470 352 351 469
		f 4 666 -550 -666 -359
		mu 0 4 471 359 352 470
		f 4 667 -524 -667 -304
		mu 0 4 472 360 359 471
		f 4 668 -548 -668 -353
		mu 0 4 473 367 360 472
		f 4 669 -530 -669 -316
		mu 0 4 474 368 367 473
		f 4 670 -536 -670 -327
		mu 0 4 475 375 368 474
		f 4 671 -546 -671 -347
		mu 0 4 476 387 375 475
		f 4 672 -540 -672 -337
		mu 0 4 477 380 379 478
		f 4 673 -556 -673 -378
		mu 0 4 479 391 380 477
		f 4 674 -560 -674 -387
		mu 0 4 480 395 391 479
		f 4 675 -564 -675 -396
		mu 0 4 481 399 395 480
		f 4 676 -566 -676 -397
		mu 0 4 482 401 399 481
		f 4 677 -568 -677 -400
		mu 0 4 483 403 401 482
		f 4 678 -576 -678 -423
		mu 0 4 484 411 403 483
		f 4 679 -578 -679 -424
		mu 0 4 485 413 411 484
		f 4 680 -580 -680 -429
		mu 0 4 486 415 413 485
		f 4 681 -582 -681 -432
		mu 0 4 487 417 415 486
		f 4 682 -584 -682 -435
		mu 0 4 488 419 417 487
		f 4 683 -586 -683 -438
		mu 0 4 489 421 419 488
		f 4 684 -588 -684 -440
		mu 0 4 490 318 421 489
		f 4 685 -487 -685 -224
		mu 0 4 491 310 318 490
		f 4 -658 -481 -686 -213
		mu 0 4 462 311 310 491
		f 4 -480 686 -468 687
		mu 0 4 309 140 139 302
		f 4 -478 -688 -465 688
		mu 0 4 307 309 302 300
		f 4 -475 -689 -462 689
		mu 0 4 305 307 300 298
		f 4 -472 -690 -459 690
		mu 0 4 297 305 298 290
		f 4 -458 -691 -447 691
		mu 0 4 295 297 290 288
		f 4 -455 -692 -444 692
		mu 0 4 293 295 288 286
		f 4 -452 -693 -441 693
		mu 0 4 273 293 286 266
		f 4 -420 -694 -409 694
		mu 0 4 271 273 266 264
		f 4 -417 -695 -406 695
		mu 0 4 269 271 264 262
		f 4 -414 -696 -403 696
		mu 0 4 255 269 262 252
		f 4 -393 -697 -388 697
		mu 0 4 248 255 252 246
		f 4 698 -382 -698 -379
		mu 0 4 232 234 248 246
		f 4 699 -342 -699 -339
		mu 0 4 231 235 234 232
		f 4 700 -350 -700 -348
		mu 0 4 222 224 242 240
		f 4 701 -331 -701 -328
		mu 0 4 214 216 224 222
		f 4 702 -321 -702 -318
		mu 0 4 213 217 216 214
		f 4 703 -356 -703 -354
		mu 0 4 202 204 217 213
		f 4 704 -309 -704 -306
		mu 0 4 201 205 204 202
		f 4 705 -362 -705 -360
		mu 0 4 190 192 205 201
		f 4 706 -297 -706 -294
		mu 0 4 189 193 192 190
		f 4 707 -368 -707 -366
		mu 0 4 178 180 193 189
		f 4 708 -285 -708 -282
		mu 0 4 177 181 180 178
		f 4 709 -374 -709 -372
		mu 0 4 168 170 181 177
		f 4 710 -274 -710 -271
		mu 0 4 162 164 170 168
		f 4 711 -265 -711 -262
		mu 0 4 156 158 164 162
		f 4 712 -256 -712 -253
		mu 0 4 150 152 158 156
		f 4 713 -247 -713 -244
		mu 0 4 144 147 152 150
		f 4 -240 -714 -235 714
		mu 0 4 132 147 144 131
		f 4 -217 715 -219 -715
		mu 0 4 131 130 133 132
		f 4 -229 -716 -228 -687
		mu 0 4 140 133 130 139
		f 4 -602 -16 716 -489
		mu 0 4 320 435 492 315
		f 4 -485 -717 -9 717
		mu 0 4 316 315 492 493
		f 4 -493 -718 -24 718
		mu 0 4 324 316 493 494
		f 4 -497 -719 -31 719
		mu 0 4 328 324 494 495
		f 4 -501 -720 -38 -506
		mu 0 4 332 328 495 337;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
	setAttr ".vcs" 2;
createNode transform -n "HAIR2_Usy2" -p "PlayerMale_Hair2";
	rename -uid "FB6F281F-41B7-5CBF-530C-D98E9F1C0022";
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
createNode mesh -n "HAIR2_Usy2Shape" -p "HAIR2_Usy2";
	rename -uid "35196D12-4B9C-8BF1-37C6-B298A82B3A3C";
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
createNode mesh -n "HAIR2_Usy2ShapeOrig" -p "HAIR2_Usy2";
	rename -uid "69A3C079-4F48-E470-0895-34B65BA67FBE";
	setAttr -k off ".v";
	setAttr ".io" yes;
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 250 ".uvst[0].uvsp[0:249]" -type "float2" 0.16032508 0.56486183
		 0.17505299 0.5635429 0.17499131 0.57381058 0.16017145 0.57486284 0.18976399 0.56503856
		 0.18979751 0.57504076 0.16013762 0.58463389 0.17491867 0.58589602 0.17485254 0.59691101
		 0.15964967 0.59540278 0.18971393 0.58481145 0.19007222 0.59558541 0.17509863 0.55592257
		 0.16051285 0.55518872 0.18969223 0.55536383 0.16013503 0.54675639 0.17514884 0.54755378
		 0.19017111 0.54693669 0.16054796 0.539083 0.1751986 0.53924364 0.18985008 0.53925884
		 0.040057909 0.60053545 0.041284904 0.60706174 0.03512045 0.60789883 0.033967212 0.60053498
		 0.041285843 0.59400928 0.03512162 0.5931713 0.02874127 0.60831797 0.027882677 0.60053444
		 0.028742595 0.59275109 0.021974349 0.60796165 0.021514177 0.60053402 0.021975441
		 0.59310639 0.015240332 0.60788602 0.014810256 0.6005336 0.015241424 0.59318101 0.0098350607
		 0.60782474 0.0095147649 0.60053313 0.009836074 0.59324163 0.19106963 0.60275036 0.17482057
		 0.60221332 0.15856628 0.6025551 0.14378698 0.57505065 0.14396064 0.56539881 0.20620346
		 0.55650848 0.20612073 0.56577194 0.14356831 0.58425361 0.2061785 0.57542509 0.20628671
		 0.58463019 0.1431379 0.59287041 0.20661324 0.59325153 0.14398904 0.556135 0.14239721
		 0.54684013 0.20790662 0.54723328 0.14097333 0.53746164 0.20944272 0.53787255 0.041490667
		 0.61629856 0.035336737 0.61674845 0.035339076 0.5843218 0.041493006 0.58477247 0.029418429
		 0.61702961 0.029420923 0.58403963 0.023362352 0.61701852 0.023364846 0.58404976 0.017785938
		 0.61676675 0.017788356 0.58430076 0.011751069 0.61579645 0.011753486 0.58527017 0.20886381
		 0.60076672 0.14079705 0.60035795 0.035291046 0.62601352 0.029881254 0.62568712 0.03529479
		 0.57505679 0.02988515 0.57538223 0.032890618 0.63568455 0.027678944 0.63424641 0.032895997
		 0.56538534 0.027684011 0.56682265 0.028901886 0.64377028 0.024687355 0.64202201 0.028908357
		 0.55729902 0.02469367 0.55904651 0.023823069 0.62547219 0.023826811 0.57559615 0.022380646
		 0.63305801 0.02238548 0.56801009 0.020351116 0.64077491 0.020357119 0.56029308 0.02468681
		 0.65082741 0.021267328 0.64945954 0.021274656 0.5516085 0.02469445 0.55024117 0.017622437
		 0.64829826 0.01762961 0.55276918 0.018374525 0.62476295 0.018378112 0.57630461 0.017861256
		 0.63230342 0.017866012 0.56876397 0.016297355 0.64012617 0.01630336 0.56094104 0.014407079
		 0.64747787 0.014414174 0.55358922 0.040786058 0.62676293 0.040790036 0.57430804 0.036687002
		 0.63692391 0.036692459 0.56414628 0.032548491 0.64594203 0.032555275 0.55512774 0.027817884
		 0.65357423 0.027825914 0.54749471 0.01295366 0.62422162 0.012957247 0.57684523 0.013365648
		 0.63208842 0.013370248 0.56897831 0.012398132 0.63968927 0.012404058 0.56137747 0.011090516
		 0.6470601 0.011097533 0.5540064 0.011653373 0.65446687 0.0091800438 0.65391594 0.01166156
		 0.54659951 0.0091880746 0.54715025 0.014320065 0.6553973 0.014328252 0.54566973 0.016763922
		 0.6568855 0.016772343 0.54418188 0.019234834 0.65883636 0.019243801 0.54223138 0.021240039
		 0.6614778 0.021249317 0.53959012 0.01246269 0.66289628 0.010284396 0.66150808 0.012472125
		 0.53817034 0.010293595 0.53955841 0.010459201 0.66674048 0.0080370195 0.66545641
		 0.010469104 0.53432596 0.0080467667 0.53560948 0.013935133 0.66359156 0.013944567
		 0.53747535 0.013949635 0.66636616 0.013959693 0.53470087 0.0091469074 0.66051006
		 0.0091560297 0.54055607 0.0073514394 0.66086406 0.0073605627 0.5402019 0.12292016
		 0.54962593 0.12047033 0.54167026 0.22734876 0.55025274 0.22989379 0.54232699 0.10264269
		 0.55477619 0.10094352 0.54871047 0.24756317 0.555646 0.24933486 0.54960114 0.08672969
		 0.56265503 0.084883079 0.55747586 0.26338041 0.56371546 0.26528913 0.55855882 0.073661558
		 0.57046908 0.07117597 0.56540626 0.2763539 0.57168585 0.27889997 0.56665337 0.060646243
		 0.57999784 0.057712913 0.57653064 0.28925377 0.58137035 0.29222852 0.57793868 0.052562311
		 0.58914191 0.049528912 0.58853805 0.2972272 0.59061086 0.30026776 0.5900436 0.049060345
		 0.59444636 0.050864339 0.59387344 0.30066532 0.59595698 0.2988683 0.5953626 0.0528844
		 0.59636992 0.05153358 0.59853083 0.29681849 0.59783459 0.29814309 0.60001153 0.058843873
		 0.5983761 0.058697194 0.6009748 0.2908352 0.599769 0.29095078 0.60236937 0.069033511
		 0.59549147 0.070241995 0.59849757 0.28068101 0.59676218 0.27943641 0.59975356 0.056326836
		 0.59061056 0.058398947 0.59290302 0.29344535 0.59203428 0.29134589 0.59430158 0.061214976
		 0.59506673 0.28850406 0.59643131 0.055246077 0.58882636 0.29454744 0.59026313 0.067804977
		 0.59265482 0.28194368 0.5939405 0.0628324 0.58258075 0.28703684 0.58392686 0.064941354
		 0.58590275 0.28488797 0.58722335 0.066464014 0.58948547 0.28332245 0.59078753 0.081960268
		 0.59658307 0.08119335 0.59268236 0.26774198 0.59769839 0.26855564 0.59380728 0.094441429
		 0.59048557 0.095046058 0.59561878 0.25533497 0.59145159 0.25466865 0.59657711 0.10924958
		 0.59569323 0.10944341 0.58937985 0.24046515 0.59648103 0.24034728 0.59016573 0.12435153
		 0.59566861 0.12557118 0.58870584 0.22536461 0.59627515 0.22422887 0.58929819 0.075604647
		 0.57361066 0.27437305 0.57480389 0.077851407 0.57934862 0.27205759 0.58051449 0.079364203
		 0.58395946 0.27048963 0.58510685 0.080528229 0.58808398 0.26927614 0.58921719 0.093193159
		 0.58546793 0.25664341 0.58644927 0.10878439 0.58361036 0.24107571 0.58440453 0.12672512
		 0.58297604 0.22314389 0.58355492 0.12724324 0.57516283 0.22271965 0.57573605 0.10891512
		 0.57713121 0.24102281 0.57792425 0.093073368 0.58059388 0.25682175 0.58157694 0.12610176
		 0.556835 0.2240812 0.55742317 0.10518919 0.56016338 0.24495225 0.56100231 0.090500295
		 0.56565458 0.25957417 0.56666946 0.091857076 0.57321239 0.25812662 0.57421052 0.10680021
		 0.5685038 0.24324118 0.56932288 0.12755556 0.56573969 0.22252049 0.56630981;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 212 ".vt";
	setAttr ".vt[0:165]"  2.9903686e-13 183.61453247 11.34788704 2.9626505e-13 182.94580078 11.67792225
		 0.68669868 182.96817017 11.9123621 0.6606704 183.57905579 11.25557613 -0.6606704 183.57905579 11.25557613
		 -0.68669868 182.96817017 11.9123621 2.9235484e-13 182.0080413818 11.99546528 0.64050412 182.016052246 12.035653114
		 -0.64050412 182.016052246 12.035653114 0.66198283 182.52835083 12.093047142 2.9424252e-13 182.46047974 11.8489275
		 -0.66198283 182.52835083 12.093047142 0.70074666 183.34619141 11.62943745 2.9812491e-13 183.38894653 11.60189533
		 -0.70074666 183.34619141 11.62943745 0.60242498 183.54281616 10.8800993 2.9852938e-13 183.50767517 11.0010986328
		 -0.60242498 183.54281616 10.8800993 0.53347176 183.34880066 10.61925697 2.975659e-13 183.29121399 10.69741058
		 -0.53347176 183.34880066 10.61925697 0.5248282 182.93878174 10.42925072 2.9580711e-13 182.88194275 10.51286697
		 -0.5248282 182.93878174 10.42925072 0.53395915 182.48890686 10.53598213 2.9412085e-13 182.47766113 10.64757538
		 -0.53395915 182.48890686 10.53598213 0.52049285 182.13941956 10.87973022 2.9288835e-13 182.1734314 10.97352695
		 -0.52049285 182.13941956 10.87973022 0.55391085 181.94868469 11.32920456 2.9207162e-13 181.96368408 11.40210724
		 -0.55391085 181.94868469 11.32920456 0.58833891 181.90719604 11.7237196 2.9189726e-13 181.90792847 11.78089046
		 -0.58833891 181.90719604 11.7237196 1.37875473 182.77908325 11.60055065 1.38439417 183.12391663 11.34778881
		 -1.36969769 183.41394043 11.051314354 -1.38439417 183.12391663 11.34778881 1.31937981 182.39056396 11.69720745
		 -1.37875473 182.77908325 11.60055065 -1.31937981 182.39056396 11.69720745 1.2896359 182.012359619 11.73538303
		 -1.2896359 182.012359619 11.73538303 1.36969769 183.41394043 11.051314354 1.32695723 183.54589844 10.64215946
		 -1.32695723 183.54589844 10.64215946 1.20101917 183.30012512 10.31196976 -1.20101917 183.30012512 10.31196976
		 1.14003384 182.85212708 10.23097229 -1.14003384 182.85212708 10.23097229 1.1181643 182.42695618 10.35366917
		 -1.1181643 182.42695618 10.35366917 1.12047517 182.070632935 10.6297617 -1.12047517 182.070632935 10.6297617
		 1.15448368 181.86578369 10.99117184 -1.15448368 181.86578369 10.99117184 1.18529069 181.83314514 11.44597912
		 -1.18529069 181.83314514 11.44597912 1.77599776 182.6933136 10.024017334 1.69818997 182.32122803 10.14983273
		 -1.69818997 182.32122803 10.14983273 -1.77599776 182.6933136 10.024017334 2.39262009 182.31951904 9.82930088
		 2.23579001 182.00071716309 10.0072078705 -2.23579001 182.00071716309 10.0072078705
		 -2.39262009 182.31951904 9.82930088 2.83607793 181.82688904 9.6899519 2.67658043 181.60198975 9.88069248
		 -2.67658043 181.60198975 9.88069248 -2.83607793 181.82688904 9.6899519 1.67087698 181.95404053 10.4080677
		 -1.67087698 181.95404053 10.4080677 2.15839434 181.72727966 10.28458595 -2.15839434 181.72727966 10.28458595
		 2.59864902 181.39556885 10.1280632 -2.59864902 181.39556885 10.1280632 3.17979121 181.32705688 9.58855343
		 3.054106236 181.15249634 9.75534821 -3.054106236 181.15249634 9.75534821 -3.17979121 181.32705688 9.58855343
		 2.98470235 180.99028015 9.97529888 -2.98470235 180.99028015 9.97529888 1.68252277 181.74656677 10.7600174
		 -1.68252277 181.74656677 10.7600174 2.1654079 181.56037903 10.57602978 -2.1654079 181.56037903 10.57602978
		 2.60963345 181.24023438 10.38612175 -2.60963345 181.24023438 10.38612175 2.97945762 180.87727356 10.19131756
		 -2.97945762 180.87727356 10.19131756 1.93600559 183.070922852 10.055921555 -1.93600559 183.070922852 10.055921555
		 2.56523824 182.55828857 9.8201952 -2.56523824 182.55828857 9.8201952 3.078233719 182.020599365 9.64813328
		 -3.078233719 182.020599365 9.64813328 3.44214225 181.46281433 9.51593018 -3.44214225 181.46281433 9.51593018
		 1.78846157 181.7623291 11.14985561 -1.78846157 181.7623291 11.14985561 2.28273392 181.50267029 10.88458252
		 -2.28273392 181.50267029 10.88458252 2.71027803 181.17304993 10.64699936 -2.71027803 181.17304993 10.64699936
		 3.068475962 180.81039429 10.40865898 -3.068475962 180.81039429 10.40865898 3.31115317 180.46543884 10.051104546
		 3.37468934 180.43363953 10.22335815 -3.37468934 180.43363953 10.22335815 -3.31115317 180.46543884 10.051104546
		 3.32320619 180.54107666 9.85518742 -3.32320619 180.54107666 9.85518742 3.40605831 180.61824036 9.6735096
		 -3.40605831 180.61824036 9.6735096 3.556777 180.71257019 9.52108288 -3.556777 180.71257019 9.52108288
		 3.78313994 180.78779602 9.47560024 -3.78313994 180.78779602 9.47560024 3.73616982 180.17552185 9.69540787
		 3.65119982 180.10894775 9.85827732 -3.65119982 180.10894775 9.85827732 -3.73616982 180.17552185 9.69540787
		 4.012393475 180.018173218 9.76011372 3.9332397 179.93824768 9.91791534 -3.9332397 179.93824768 9.91791534
		 -4.012393475 180.018173218 9.76011372 3.79733014 180.24476624 9.6124754 -3.79733014 180.24476624 9.6124754
		 3.99789572 180.21258545 9.61101341 -3.99789572 180.21258545 9.61101341 3.60965943 180.10137939 9.96536541
		 -3.60965943 180.10137939 9.96536541 3.6658802 180.040466309 10.069989204 -3.6658802 180.040466309 10.069989204
		 2.095786572 183.21276855 10.36876678 -2.095786572 183.21276855 10.36876678 2.73291016 182.61108398 10.040901184
		 -2.73291016 182.61108398 10.040901184 3.15959477 181.98597717 9.87105179 -3.15959477 181.98597717 9.87105179
		 3.52744269 181.44010925 9.74754333 -3.52744269 181.44010925 9.74754333 3.83494353 180.79910278 9.6667614
		 -3.83494353 180.79910278 9.6667614 4.014709949 180.28898621 9.71945 -4.014709949 180.28898621 9.71945
		 4.050139904 180.073959351 9.81424427 -4.050139904 180.073959351 9.81424427 3.95998001 180.046691895 9.93147182
		 -3.95998001 180.046691895 9.93147182 3.7457087 180.11747742 10.10101509 -3.7457087 180.11747742 10.10101509
		 3.50390172 180.47918701 10.26261139 -3.50390172 180.47918701 10.26261139 3.88734031 180.32118225 9.83791637
		 3.80590677 180.29168701 9.94388771 -3.80590677 180.29168701 9.94388771 -3.88734031 180.32118225 9.83791637
		 3.73481989 180.29530334 10.085183144 -3.73481989 180.29530334 10.085183144 3.93665004 180.36138916 9.77182484
		 -3.93665004 180.36138916 9.77182484 3.59471011 180.55108643 10.19272709 -3.59471011 180.55108643 10.19272709;
	setAttr ".vt[166:211]" 3.75759053 180.76029968 9.78674793 -3.75759053 180.76029968 9.78674793
		 3.6920588 180.7020874 9.93372059 -3.6920588 180.7020874 9.93372059 3.66297054 180.62744141 10.082959175
		 -3.66297054 180.62744141 10.082959175 3.20887828 180.87611389 10.48817444 -3.20887828 180.87611389 10.48817444
		 2.88229394 181.27276611 10.75949001 -2.88229394 181.27276611 10.75949001 2.44917154 181.64332581 11.062744141
		 -2.44917154 181.64332581 11.062744141 1.91820419 181.97770691 11.32702637 -1.91820419 181.97770691 11.32702637
		 3.46706963 181.37965393 9.88525295 -3.46706963 181.37965393 9.88525295 3.46120787 181.27322388 10.13019753
		 -3.46120787 181.27322388 10.13019753 3.38925457 181.14976501 10.284091 -3.38925457 181.14976501 10.284091
		 3.29230762 181.027526855 10.38350105 -3.29230762 181.027526855 10.38350105 3.03034997 181.429245 10.69477272
		 -3.03034997 181.429245 10.69477272 2.60050011 181.85559082 11.047848701 -2.60050011 181.85559082 11.047848701
		 1.9556725 182.22784424 11.33242893 -1.9556725 182.22784424 11.33242893 2.031785727 182.54774475 11.26894855
		 -2.031785727 182.54774475 11.26894855 2.6428709 182.10018921 10.90247917 -2.6428709 182.10018921 10.90247917
		 3.073821545 181.60598755 10.58198071 -3.073821545 181.60598755 10.58198071 2.069815397 183.13189697 10.71499252
		 -2.069815397 183.13189697 10.71499252 2.70470452 182.53442383 10.29066181 -2.70470452 182.53442383 10.29066181
		 3.13953352 182.026702881 10.080670357 -3.13953352 182.026702881 10.080670357 3.077868462 181.80696106 10.32511902
		 -3.077868462 181.80696106 10.32511902 2.7135334 182.34356689 10.60807419 -2.7135334 182.34356689 10.60807419
		 2.030829906 182.87623596 11.022445679 -2.030829906 182.87623596 11.022445679;
	setAttr -s 420 ".ed";
	setAttr ".ed[0:165]"  12 13 1 13 1 1 1 2 1 2 12 1 13 14 1 14 5 1 5 1 1 9 10 1
		 10 6 1 6 7 1 7 9 1 10 11 1 11 8 1 8 6 1 1 10 1 9 2 1 5 11 1 0 13 1 12 3 1 3 0 1 0 4 1
		 4 14 1 3 15 1 15 16 1 16 0 1 16 17 1 17 4 1 15 18 1 18 19 0 19 16 1 19 20 0 20 17 1
		 18 21 1 21 22 1 22 19 1 22 23 1 23 20 1 21 24 1 24 25 1 25 22 1 25 26 1 26 23 1 24 27 1
		 27 28 1 28 25 1 28 29 1 29 26 1 27 30 1 30 31 1 31 28 1 31 32 1 32 29 1 30 33 1 33 34 0
		 34 31 1 34 35 0 35 32 1 8 35 1 34 6 1 33 7 1 2 36 1 36 37 1 37 12 1 4 38 1 38 39 1
		 39 14 1 9 40 1 40 36 1 5 41 1 41 42 1 42 11 1 7 43 1 43 40 1 42 44 1 44 8 1 37 45 1
		 45 3 1 39 41 1 45 46 1 46 15 1 17 47 1 47 38 1 46 48 1 48 18 0 20 49 0 49 47 1 48 50 1
		 50 21 1 23 51 1 51 49 1 50 52 1 52 24 1 26 53 1 53 51 1 52 54 1 54 27 1 29 55 1 55 53 1
		 54 56 1 56 30 1 32 57 1 57 55 1 56 58 1 58 33 0 35 59 0 59 57 1 44 59 1 58 43 1 50 60 1
		 60 61 1 61 52 1 63 51 1 53 62 1 62 63 1 60 64 1 64 65 1 65 61 1 67 63 1 62 66 1 66 67 1
		 64 68 1 68 69 1 69 65 1 71 67 1 66 70 1 70 71 1 61 72 1 72 54 1 55 73 1 73 62 1 65 74 1
		 74 72 1 73 75 1 75 66 1 69 76 1 76 74 1 75 77 1 77 70 1 68 78 1 78 79 1 79 69 1 70 80 1
		 80 81 1 81 71 1 79 82 1 82 76 1 77 83 1 83 80 1 84 56 1 72 84 1 57 85 1 85 73 1 74 86 1
		 86 84 1 85 87 1 87 75 1 76 88 1 88 86 1 87 89 1 89 77 1 90 88 1 82 90 1 89 91 1 91 83 1
		 48 92 0 92 60 1;
	setAttr ".ed[166:331]" 93 49 0 63 93 1 92 94 0 94 64 1 95 93 0 67 95 1 94 96 0
		 96 68 1 97 95 0 71 97 1 96 98 0 98 78 1 99 97 0 81 99 1 100 58 0 84 100 1 59 101 0
		 101 85 1 102 100 0 86 102 1 101 103 0 103 87 1 88 104 1 104 102 0 103 105 0 105 89 1
		 106 104 0 90 106 1 105 107 0 107 91 1 90 108 1 108 109 1 109 106 0 111 91 1 107 110 0
		 110 111 1 82 112 1 112 108 1 113 83 1 111 113 1 79 114 1 114 112 1 115 80 1 113 115 1
		 78 116 1 116 114 1 117 81 1 115 117 1 98 118 0 118 116 1 119 99 0 117 119 1 114 120 1
		 120 121 1 121 112 1 123 115 1 113 122 1 122 123 1 120 124 1 124 125 0 125 121 1 127 123 1
		 122 126 1 126 127 0 116 128 1 128 120 1 129 117 1 123 129 1 130 124 0 128 130 1 127 131 0
		 131 129 1 118 130 0 131 119 0 132 108 1 121 132 1 111 133 1 133 122 1 125 134 0 134 132 1
		 135 126 0 133 135 1 134 109 0 110 135 0 46 136 1 136 92 1 137 47 1 93 137 1 136 138 1
		 138 94 1 139 137 1 95 139 1 138 140 1 140 96 1 141 139 1 97 141 1 140 142 1 142 98 1
		 143 141 1 99 143 1 142 144 1 144 118 1 145 143 1 119 145 1 144 146 1 146 130 1 147 145 1
		 131 147 1 146 148 1 148 124 1 127 149 1 149 147 1 148 150 1 150 125 1 151 149 1 126 151 1
		 150 152 1 152 134 1 153 151 1 135 153 1 152 154 1 154 109 1 155 153 1 110 155 1 148 156 1
		 156 157 1 157 150 1 159 149 1 151 158 1 158 159 1 157 160 1 160 152 1 153 161 1 161 158 1
		 146 162 1 162 156 1 159 163 1 163 147 1 160 164 1 164 154 1 165 161 1 155 165 1 166 162 1
		 144 166 1 163 167 1 167 145 1 168 156 1 166 168 1 159 169 1 169 167 1 170 157 1 168 170 1
		 158 171 1 171 169 1 170 164 1 165 171 1 154 172 1 172 106 1 107 173 1 173 155 1 172 174 1
		 174 104 1 175 173 1 105 175 1 174 176 1 176 102 1;
	setAttr ".ed[332:419]" 103 177 1 177 175 1 176 178 1 178 100 1 101 179 1 179 177 1
		 178 43 1 44 179 1 180 166 1 142 180 1 167 181 1 181 143 1 182 168 1 180 182 1 169 183 1
		 183 181 1 184 170 1 182 184 1 171 185 1 185 183 1 184 186 1 186 164 1 165 187 1 187 185 1
		 186 172 1 173 187 1 186 188 1 188 174 1 189 187 1 175 189 1 188 190 1 190 176 1 191 189 1
		 177 191 1 190 192 1 192 178 1 179 193 1 193 191 1 192 40 1 42 193 1 194 36 1 192 194 1
		 41 195 1 195 193 1 190 196 1 196 194 1 195 197 1 197 191 1 198 196 1 188 198 1 197 199 1
		 199 189 1 184 198 1 199 185 1 45 200 1 200 136 1 137 201 1 201 38 1 200 202 1 202 138 1
		 203 201 1 139 203 1 202 204 1 204 140 1 205 203 1 141 205 1 204 180 1 181 205 1 206 182 1
		 204 206 1 183 207 1 207 205 1 206 198 1 199 207 1 202 208 1 208 206 1 207 209 1 209 203 1
		 208 196 1 197 209 1 208 210 1 210 194 1 195 211 1 211 209 1 210 37 1 39 211 1 210 200 1
		 201 211 1;
	setAttr -s 250 ".n";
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
	setAttr ".n[166:249]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr -s 210 -ch 840 ".fc[0:209]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 3
		f 4 4 5 6 -2
		mu 0 4 1 4 5 2
		f 4 7 8 9 10
		mu 0 4 6 7 8 9
		f 4 11 12 13 -9
		mu 0 4 7 10 11 8
		f 4 -3 14 -8 15
		mu 0 4 3 2 7 6
		f 4 -7 16 -12 -15
		mu 0 4 2 5 10 7
		f 4 17 -1 18 19
		mu 0 4 12 1 0 13
		f 4 20 21 -5 -18
		mu 0 4 12 14 4 1
		f 4 -20 22 23 24
		mu 0 4 12 13 15 16
		f 4 -21 -25 25 26
		mu 0 4 14 12 16 17
		f 4 -24 27 28 29
		mu 0 4 16 15 18 19
		f 4 -26 -30 30 31
		mu 0 4 17 16 19 20
		f 4 -29 32 33 34
		mu 0 4 21 22 23 24
		f 4 -31 -35 35 36
		mu 0 4 25 21 24 26
		f 4 -34 37 38 39
		mu 0 4 24 23 27 28
		f 4 -36 -40 40 41
		mu 0 4 26 24 28 29
		f 4 -39 42 43 44
		mu 0 4 28 27 30 31
		f 4 -41 -45 45 46
		mu 0 4 29 28 31 32
		f 4 -44 47 48 49
		mu 0 4 31 30 33 34
		f 4 -46 -50 50 51
		mu 0 4 32 31 34 35
		f 4 -49 52 53 54
		mu 0 4 34 33 36 37
		f 4 -51 -55 55 56
		mu 0 4 35 34 37 38
		f 4 -14 57 -56 58
		mu 0 4 8 11 39 40
		f 4 -10 -59 -54 59
		mu 0 4 9 8 40 41
		f 4 -4 60 61 62
		mu 0 4 0 3 42 43
		f 4 -22 63 64 65
		mu 0 4 4 14 44 45
		f 4 -16 66 67 -61
		mu 0 4 3 6 46 42
		f 4 -17 68 69 70
		mu 0 4 10 5 47 48
		f 4 -11 71 72 -67
		mu 0 4 6 9 49 46
		f 4 -13 -71 73 74
		mu 0 4 11 10 48 50
		f 4 -19 -63 75 76
		mu 0 4 13 0 43 51
		f 4 -6 -66 77 -69
		mu 0 4 5 4 45 47
		f 4 -23 -77 78 79
		mu 0 4 15 13 51 52
		f 4 -27 80 81 -64
		mu 0 4 14 17 53 44
		f 4 -28 -80 82 83
		mu 0 4 18 15 52 54
		f 4 -32 84 85 -81
		mu 0 4 17 20 55 53
		f 4 -33 -84 86 87
		mu 0 4 23 22 56 57
		f 4 -37 88 89 -85
		mu 0 4 25 26 58 59
		f 4 -38 -88 90 91
		mu 0 4 27 23 57 60
		f 4 -42 92 93 -89
		mu 0 4 26 29 61 58
		f 4 -43 -92 94 95
		mu 0 4 30 27 60 62
		f 4 -47 96 97 -93
		mu 0 4 29 32 63 61
		f 4 -48 -96 98 99
		mu 0 4 33 30 62 64
		f 4 -52 100 101 -97
		mu 0 4 32 35 65 63
		f 4 -53 -100 102 103
		mu 0 4 36 33 64 66
		f 4 -57 104 105 -101
		mu 0 4 35 38 67 65
		f 4 -58 -75 106 -105
		mu 0 4 39 11 50 68
		f 4 -60 -104 107 -72
		mu 0 4 9 41 69 49
		f 4 108 109 110 -91
		mu 0 4 57 70 71 60
		f 4 111 -94 112 113
		mu 0 4 72 58 61 73
		f 4 114 115 116 -110
		mu 0 4 70 74 75 71
		f 4 117 -114 118 119
		mu 0 4 76 72 73 77
		f 4 120 121 122 -116
		mu 0 4 74 78 79 75
		f 4 123 -120 124 125
		mu 0 4 80 76 77 81
		f 4 -111 126 127 -95
		mu 0 4 60 71 82 62
		f 4 -113 -98 128 129
		mu 0 4 73 61 63 83
		f 4 -117 130 131 -127
		mu 0 4 71 75 84 82
		f 4 -119 -130 132 133
		mu 0 4 77 73 83 85
		f 4 -123 134 135 -131
		mu 0 4 75 79 86 84
		f 4 -125 -134 136 137
		mu 0 4 81 77 85 87
		f 4 -122 138 139 140
		mu 0 4 79 78 88 89
		f 4 -126 141 142 143
		mu 0 4 80 81 90 91
		f 4 -135 -141 144 145
		mu 0 4 86 79 89 92
		f 4 -138 146 147 -142
		mu 0 4 81 87 93 90
		f 4 148 -99 -128 149
		mu 0 4 94 64 62 82
		f 4 150 151 -129 -102
		mu 0 4 65 95 83 63
		f 4 -132 152 153 -150
		mu 0 4 82 84 96 94
		f 4 -133 -152 154 155
		mu 0 4 85 83 95 97
		f 4 -136 156 157 -153
		mu 0 4 84 86 98 96
		f 4 -137 -156 158 159
		mu 0 4 87 85 97 99
		f 4 160 -157 -146 161
		mu 0 4 100 98 86 92
		f 4 162 163 -147 -160
		mu 0 4 99 101 93 87
		f 4 164 165 -109 -87
		mu 0 4 56 102 70 57
		f 4 166 -90 -112 167
		mu 0 4 103 59 58 72
		f 4 168 169 -115 -166
		mu 0 4 102 104 74 70
		f 4 170 -168 -118 171
		mu 0 4 105 103 72 76
		f 4 172 173 -121 -170
		mu 0 4 104 106 78 74
		f 4 174 -172 -124 175
		mu 0 4 107 105 76 80
		f 4 176 177 -139 -174
		mu 0 4 106 108 88 78
		f 4 178 -176 -144 179
		mu 0 4 109 107 80 91
		f 4 180 -103 -149 181
		mu 0 4 110 66 64 94
		f 4 182 183 -151 -106
		mu 0 4 67 111 95 65
		f 4 184 -182 -154 185
		mu 0 4 112 110 94 96
		f 4 186 187 -155 -184
		mu 0 4 111 113 97 95
		f 4 -158 188 189 -186
		mu 0 4 96 98 114 112
		f 4 -159 -188 190 191
		mu 0 4 99 97 113 115
		f 4 192 -189 -161 193
		mu 0 4 116 114 98 100
		f 4 194 195 -163 -192
		mu 0 4 115 117 101 99
		f 4 196 197 198 -194
		mu 0 4 100 118 119 116
		f 4 199 -196 200 201
		mu 0 4 120 101 117 121
		f 4 202 203 -197 -162
		mu 0 4 92 122 118 100
		f 4 204 -164 -200 205
		mu 0 4 123 93 101 120
		f 4 206 207 -203 -145
		mu 0 4 89 124 122 92
		f 4 208 -148 -205 209
		mu 0 4 125 90 93 123
		f 4 210 211 -207 -140
		mu 0 4 88 126 124 89
		f 4 212 -143 -209 213
		mu 0 4 127 91 90 125
		f 4 214 215 -211 -178
		mu 0 4 108 128 126 88
		f 4 216 -180 -213 217
		mu 0 4 129 109 91 127
		f 4 218 219 220 -208
		mu 0 4 124 130 131 122
		f 4 221 -210 222 223
		mu 0 4 132 125 123 133
		f 4 224 225 226 -220
		mu 0 4 130 134 135 131
		f 4 227 -224 228 229
		mu 0 4 136 132 133 137
		f 4 230 231 -219 -212
		mu 0 4 126 138 130 124
		f 4 232 -214 -222 233
		mu 0 4 139 127 125 132
		f 4 234 -225 -232 235
		mu 0 4 140 134 130 138
		f 4 236 237 -234 -228
		mu 0 4 136 141 139 132
		f 4 -231 -216 238 -236
		mu 0 4 138 126 128 140
		f 4 -233 -238 239 -218
		mu 0 4 127 139 141 129
		f 4 240 -204 -221 241
		mu 0 4 142 118 122 131
		f 4 242 243 -223 -206
		mu 0 4 120 143 133 123
		f 4 244 245 -242 -227
		mu 0 4 135 144 142 131
		f 4 246 -229 -244 247
		mu 0 4 145 137 133 143
		f 4 248 -198 -241 -246
		mu 0 4 144 119 118 142
		f 4 249 -248 -243 -202
		mu 0 4 121 145 143 120
		f 4 250 251 -165 -83
		mu 0 4 52 146 147 54
		f 4 252 -86 -167 253
		mu 0 4 148 53 55 149
		f 4 254 255 -169 -252
		mu 0 4 146 150 151 147
		f 4 256 -254 -171 257
		mu 0 4 152 148 149 153
		f 4 258 259 -173 -256
		mu 0 4 150 154 155 151
		f 4 260 -258 -175 261
		mu 0 4 156 152 153 157
		f 4 262 263 -177 -260
		mu 0 4 154 158 159 155
		f 4 264 -262 -179 265
		mu 0 4 160 156 157 161
		f 4 266 267 -215 -264
		mu 0 4 158 162 163 159
		f 4 268 -266 -217 269
		mu 0 4 164 160 161 165
		f 4 270 271 -239 -268
		mu 0 4 162 166 167 163
		f 4 272 -270 -240 273
		mu 0 4 168 164 165 169
		f 4 -235 -272 274 275
		mu 0 4 170 167 166 171
		f 4 -237 276 277 -274
		mu 0 4 169 172 173 168
		f 4 278 279 -226 -276
		mu 0 4 171 174 175 170
		f 4 280 -277 -230 281
		mu 0 4 176 173 172 177
		f 4 282 283 -245 -280
		mu 0 4 174 178 179 175
		f 4 284 -282 -247 285
		mu 0 4 180 176 177 181
		f 4 286 287 -249 -284
		mu 0 4 178 182 183 179
		f 4 288 -286 -250 289
		mu 0 4 184 180 181 185
		f 4 290 291 292 -279
		mu 0 4 171 186 187 174
		f 4 293 -281 294 295
		mu 0 4 188 173 176 189
		f 4 -293 296 297 -283
		mu 0 4 174 187 190 178
		f 4 -295 -285 298 299
		mu 0 4 189 176 180 191
		f 4 -291 -275 300 301
		mu 0 4 186 171 166 192
		f 4 -294 302 303 -278
		mu 0 4 173 188 193 168
		f 4 304 305 -287 -298
		mu 0 4 190 194 182 178
		f 4 306 -299 -289 307
		mu 0 4 195 191 180 184
		f 4 308 -301 -271 309
		mu 0 4 196 192 166 162
		f 4 310 311 -273 -304
		mu 0 4 193 197 164 168
		f 4 312 -302 -309 313
		mu 0 4 198 186 192 196
		f 4 314 315 -311 -303
		mu 0 4 188 199 197 193
		f 4 316 -292 -313 317
		mu 0 4 200 187 186 198
		f 4 318 319 -315 -296
		mu 0 4 189 201 199 188
		f 4 -317 320 -305 -297
		mu 0 4 187 200 194 190
		f 4 -319 -300 -307 321
		mu 0 4 201 189 191 195
		f 4 -199 -288 322 323
		mu 0 4 202 183 182 203
		f 4 -201 324 325 -290
		mu 0 4 185 204 205 184
		f 4 326 327 -193 -324
		mu 0 4 203 206 207 202
		f 4 328 -325 -195 329
		mu 0 4 208 205 204 209
		f 4 -190 -328 330 331
		mu 0 4 210 207 206 211
		f 4 -191 332 333 -330
		mu 0 4 209 212 213 208
		f 4 -185 -332 334 335
		mu 0 4 214 210 211 215
		f 4 -187 336 337 -333
		mu 0 4 212 216 217 213
		f 4 -181 -336 338 -108
		mu 0 4 69 214 215 49
		f 4 -183 -107 339 -337
		mu 0 4 216 68 50 217
		f 4 340 -310 -267 341
		mu 0 4 218 196 162 158
		f 4 342 343 -269 -312
		mu 0 4 197 219 160 164
		f 4 344 -314 -341 345
		mu 0 4 220 198 196 218
		f 4 346 347 -343 -316
		mu 0 4 199 221 219 197
		f 4 348 -318 -345 349
		mu 0 4 222 200 198 220
		f 4 350 351 -347 -320
		mu 0 4 201 223 221 199
		f 4 -349 352 353 -321
		mu 0 4 200 222 224 194
		f 4 -351 -322 354 355
		mu 0 4 223 201 195 225
		f 4 -354 356 -323 -306
		mu 0 4 194 224 203 182
		f 4 -355 -308 -326 357
		mu 0 4 225 195 184 205
		f 4 358 359 -327 -357
		mu 0 4 224 226 206 203
		f 4 360 -358 -329 361
		mu 0 4 227 225 205 208
		f 4 362 363 -331 -360
		mu 0 4 226 228 211 206
		f 4 364 -362 -334 365
		mu 0 4 229 227 208 213
		f 4 -335 -364 366 367
		mu 0 4 215 211 228 230
		f 4 -338 368 369 -366
		mu 0 4 213 217 231 229
		f 4 -339 -368 370 -73
		mu 0 4 49 215 230 46
		f 4 -340 -74 371 -369
		mu 0 4 217 50 48 231
		f 4 372 -68 -371 373
		mu 0 4 232 42 46 230
		f 4 374 375 -372 -70
		mu 0 4 47 233 231 48
		f 4 -367 376 377 -374
		mu 0 4 230 228 234 232
		f 4 -370 -376 378 379
		mu 0 4 229 231 233 235
		f 4 380 -377 -363 381
		mu 0 4 236 234 228 226
		f 4 382 383 -365 -380
		mu 0 4 235 237 227 229
		f 4 -359 -353 384 -382
		mu 0 4 226 224 222 236
		f 4 -361 -384 385 -356
		mu 0 4 225 227 237 223
		f 4 -251 -79 386 387
		mu 0 4 146 52 51 238
		f 4 -253 388 389 -82
		mu 0 4 53 148 239 44
		f 4 390 391 -255 -388
		mu 0 4 238 240 150 146
		f 4 392 -389 -257 393
		mu 0 4 241 239 148 152
		f 4 394 395 -259 -392
		mu 0 4 240 242 154 150
		f 4 396 -394 -261 397
		mu 0 4 243 241 152 156
		f 4 398 -342 -263 -396
		mu 0 4 242 218 158 154
		f 4 399 -398 -265 -344
		mu 0 4 219 243 156 160
		f 4 400 -346 -399 401
		mu 0 4 244 220 218 242
		f 4 402 403 -400 -348
		mu 0 4 221 245 243 219
		f 4 -385 -350 -401 404
		mu 0 4 236 222 220 244
		f 4 -386 405 -403 -352
		mu 0 4 223 237 245 221
		f 4 -395 406 407 -402
		mu 0 4 242 240 246 244
		f 4 -397 -404 408 409
		mu 0 4 241 243 245 247
		f 4 -381 -405 -408 410
		mu 0 4 234 236 244 246
		f 4 -383 411 -409 -406
		mu 0 4 237 235 247 245
		f 4 -378 -411 412 413
		mu 0 4 232 234 246 248
		f 4 -379 414 415 -412
		mu 0 4 235 233 249 247
		f 4 416 -62 -373 -414
		mu 0 4 248 43 42 232
		f 4 417 -415 -375 -78
		mu 0 4 45 249 233 47
		f 4 -387 -76 -417 418
		mu 0 4 238 51 43 248
		f 4 -390 419 -418 -65
		mu 0 4 44 239 249 45
		f 4 -413 -407 -391 -419
		mu 0 4 248 246 240 238
		f 4 -416 -420 -393 -410
		mu 0 4 247 249 239 241;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
	setAttr ".vcs" 2;
createNode transform -n "HAIR2_Boroda2" -p "PlayerMale_Hair2";
	rename -uid "A8B3CEFA-4D1A-B09F-E19E-82BD91C41003";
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
createNode mesh -n "HAIR2_Boroda2Shape" -p "HAIR2_Boroda2";
	rename -uid "A202EC5D-41AE-0CE1-2F53-BB9753A3E258";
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
createNode mesh -n "HAIR2_Boroda2ShapeOrig" -p "HAIR2_Boroda2";
	rename -uid "27294A7A-4BBA-CE43-0BD5-50BF46A28FFE";
	setAttr -k off ".v";
	setAttr ".io" yes;
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 886 ".uvst[0].uvsp";
	setAttr ".uvst[0].uvsp[0:249]" -type "float2" 0.20896862 0.44668987 0.19345216
		 0.44786742 0.19354157 0.43305174 0.20858265 0.43306884 0.17794786 0.44654563 0.17849882
		 0.43293181 0.19360305 0.42234245 0.20754026 0.42185834 0.17966993 0.42173311 0.19365813
		 0.41217402 0.20655833 0.41108555 0.1807685 0.41097113 0.20572598 0.40258461 0.19370182
		 0.40363988 0.19374819 0.39402857 0.20388956 0.39327371 0.18168752 0.40247893 0.18361379
		 0.39318541 0.19380365 0.38177738 0.20167898 0.38195527 0.18592732 0.38188747 0.22346146
		 0.43105248 0.22762306 0.44282618 0.1593322 0.44251165 0.16363804 0.43078056 0.22107993
		 0.41926792 0.16615437 0.41902176 0.21941726 0.40782294 0.16793965 0.40759537 0.21566509
		 0.38949034 0.2177835 0.39897138 0.17187174 0.38930047 0.16966267 0.39876077 0.21111454
		 0.37948892 0.17651303 0.37934038 0.23577221 0.42803743 0.24058981 0.43981013 0.14639257
		 0.43937847 0.15135482 0.42765513 0.2327425 0.41628072 0.15451846 0.41593102 0.23044096
		 0.40488437 0.15694116 0.40456036 0.22608422 0.38518605 0.22829716 0.39477268 0.16148908
		 0.38490745 0.15918587 0.39447156 0.22199406 0.37451789 0.16567503 0.37427762 0.24571909
		 0.42589417 0.25000083 0.4389607 0.14142545 0.4254221 0.13698375 0.43844202 0.12964047
		 0.43846408 0.13253866 0.42339709 0.26186156 0.42203608 0.26300383 0.43638161 0.25733763
		 0.43905577 0.25462174 0.42395136 0.12400244 0.43573359 0.12531509 0.42141393 0.26988417
		 0.43059328 0.26802152 0.41919622 0.11718497 0.42988339 0.11918175 0.41851822 0.27358949
		 0.4159269 0.2756061 0.42660525 0.10688238 0.41187987 0.11364545 0.41519943 0.11150409
		 0.42584607 0.10298273 0.4209232 0.28038299 0.4126685 0.28417486 0.42175832 0.28806388
		 0.40972397 0.29244834 0.4186714 0.094736859 0.41775957 0.099227473 0.40886435 0.29656184
		 0.4061262 0.30175197 0.41442791 0.085473135 0.41342917 0.090761766 0.40518755 0.3056438
		 0.4025504 0.31184751 0.41038606 0.075414255 0.40929085 0.081711262 0.40152547 0.31593454
		 0.39930019 0.3234235 0.40609226 0.063876435 0.40488318 0.071447685 0.39817449 0.32721829
		 0.39658314 0.3357178 0.40205279 0.05161795 0.40071699 0.060185388 0.39534232 0.33701468
		 0.39259517 0.34889966 0.39863279 0.038466394 0.39715359 0.0504269 0.39125201 0.34643048
		 0.38800153 0.36014652 0.39386687 0.027269259 0.39226076 0.041057736 0.38655663 0.35302967
		 0.3832449 0.36591876 0.38808653 0.021562293 0.38641462 0.034510121 0.38172671 0.24242796
		 0.41326913 0.1448596 0.41283408 0.25092417 0.40976241 0.13639554 0.40925232 0.25779235
		 0.40707046 0.12955143 0.40649936 0.263605 0.40461552 0.12376077 0.40399274 0.26917344
		 0.40239486 0.11821182 0.40172249 0.27547795 0.40059647 0.11192167 0.39986679 0.28240079
		 0.39827657 0.10501833 0.39748362 0.28981417 0.39530674 0.097630814 0.39444563 0.29784054
		 0.39231694 0.089630112 0.39138058 0.30654645 0.38939494 0.080949023 0.38837507 0.31591415
		 0.38668612 0.071604267 0.38557354 0.32561338 0.38408357 0.061927661 0.38287136 0.33478314
		 0.38072485 0.052790314 0.37941596 0.34213227 0.37674859 0.045482546 0.37536016 0.35153371
		 0.3692399 0.35979402 0.3765237 0.35679048 0.37953767 0.34745914 0.3728328 0.030790791
		 0.37797752 0.040198177 0.37138608 0.23961459 0.40173355 0.14779475 0.40132973 0.24741568
		 0.39846063 0.14002253 0.39798942 0.25391287 0.39559397 0.13355061 0.39506647 0.25955003
		 0.39303228 0.12793587 0.39245591 0.26486611 0.39105389 0.12263651 0.39043081 0.27052259
		 0.38932043 0.11699431 0.38864723 0.27686149 0.38757604 0.11066936 0.3868458 0.28365999
		 0.38525698 0.10389034 0.38446501 0.29106706 0.38271365 0.096504882 0.38185355 0.29919314
		 0.38021308 0.088399932 0.37927619 0.30799001 0.37805349 0.0796213 0.37703076 0.31698811
		 0.37583658 0.070642814 0.37472355 0.32570922 0.37309432 0.061948121 0.37189114 0.33332825
		 0.36986199 0.054362074 0.36857828 0.23416694 0.38126734 0.23696463 0.39099619 0.15055101
		 0.39062104 0.15343949 0.38092077 0.22988947 0.37236086 0.15779595 0.3720544 0.24061652
		 0.37756941 0.24407206 0.38742068 0.14347443 0.38698527 0.14702098 0.37716901 0.24609868
		 0.37508217 0.25003821 0.38498423 0.13752891 0.38449803 0.14155936 0.37463599 0.2359183
		 0.3687045 0.15179701 0.36834836 0.24157484 0.36566126 0.14616497 0.36525822 0.2509473
		 0.37337282 0.25536317 0.38252094 0.13222496 0.38198939 0.13672464 0.3728857 0.25550526
		 0.37151495 0.26028502 0.38056359 0.12731947 0.37998995 0.13218178 0.37098935 0.26018453
		 0.37011307 0.2653501 0.37897125 0.1222674 0.37835363 0.12751386 0.36954758 0.26570284
		 0.36869171 0.2710548 0.37753823 0.11657412 0.37687024 0.12200673 0.36807877 0.27160376
		 0.36698833 0.27740836 0.37574452 0.11023517 0.37502 0.11611976 0.36632407 0.27827251
		 0.36497656 0.28462315 0.37361297 0.10303833 0.37282327 0.10946803 0.36425352 0.28609842
		 0.36288938 0.29256457 0.37141672 0.095115632 0.3705534 0.10166012 0.36209559 0.29459703
		 0.36124715 0.30109698 0.36958519 0.093176708 0.36037356 0.086599246 0.36864004 0.30362827
		 0.35971442 0.30991375 0.36772016 0.077799782 0.36668769 0.084160954 0.35875297 0.31867623
		 0.36572233 0.31264019 0.35784116 0.069057092 0.36460066 0.075169355 0.35678902 0.32101232
		 0.35532671 0.32646644 0.36291513 0.061296031 0.3617126 0.066824749 0.35418865 0.24521495
		 0.36363101 0.14254092 0.36319807 0.24966587 0.36226383 0.13810056 0.36179361 0.253353
		 0.3609955 0.13442318 0.36049467 0.25865638 0.3576239 0.12914664 0.35707965 0.26466334
		 0.35721394 0.12314259 0.35661802 0.27048624 0.35589662 0.11733063 0.35525066 0.27844036
		 0.35356614 0.10939641 0.35285074 0.28695112 0.35166162 0.10090372 0.3508693 0.29629749
		 0.35007119 0.091574684 0.34919032 0.30588216 0.34748501 0.082018927 0.34651011 0.31684601
		 0.34641325;
	setAttr ".uvst[0].uvsp[250:499]" 0.07107383 0.34532532 0.367917 0.38219395
		 0.36707681 0.38476837 0.020442814 0.38308385 0.35717022 0.36219123 0.36448663 0.37023589
		 0.36218512 0.37325779 0.35455 0.36557773 0.025467798 0.37163606 0.033188105 0.364052
		 0.036163449 0.36774772 0.027821511 0.37492922 0.3678934 0.37793997 0.36741638 0.3744123
		 0.019632429 0.38050005 0.019705653 0.37624785 0.33934093 0.36661866 0.34420347 0.36360487
		 0.048383772 0.36527008 0.34855038 0.36062181 0.35335279 0.35761204 0.039240316 0.35917118
		 0.043554053 0.36220285 0.33282059 0.36022353 0.32766557 0.35333711 0.33253324 0.35184383
		 0.33807498 0.35780805 0.054970607 0.3589533 0.060194314 0.35212877 0.35058862 0.35279894
		 0.34364104 0.35543472 0.34033281 0.34950009 0.34794718 0.34754315 0.049742952 0.3564806
		 0.044203848 0.35404527 0.047573611 0.34815261 0.055344179 0.35058299 0.32417405 0.34588134
		 0.33006275 0.34391776 0.063757226 0.34471568 0.33826458 0.34278437 0.34620851 0.34086385
		 0.049710065 0.34146419 0.057892978 0.34268901 0.20144351 0.37132415 0.19384842 0.3715336
		 0.18625508 0.37125951 0.20744522 0.36916164 0.18027125 0.36904639 0.21581046 0.36601421
		 0.17193069 0.36582857 0.22335647 0.36062574 0.16442768 0.36037832 0.23059933 0.35593012
		 0.15722041 0.35562316 0.23582979 0.35304058 0.15201086 0.35269079 0.24076654 0.35168195
		 0.1470837 0.35129148 0.24585624 0.35071045 0.14200069 0.35027787 0.25057513 0.3499864
		 0.13728701 0.34951454 0.25589812 0.34873822 0.13197334 0.34822214 0.262025 0.34832838
		 0.12585022 0.34776059 0.26863426 0.34763512 0.119247 0.34701094 0.27646261 0.34649375
		 0.1114293 0.34580132 0.2853865 0.34518865 0.10251924 0.34441555 0.29484248 0.34396449
		 0.093079612 0.34310228 0.30443686 0.34250247 0.083506018 0.3415457 0.3144182 0.34153154
		 0.073544353 0.34047192 0.32226425 0.34037647 0.32832646 0.34033415 0.06571804 0.33923435
		 0.33354878 0.33747634 0.33084404 0.33895788 0.057161927 0.33772311 0.059662893 0.33912626
		 0.32358062 0.33870003 0.32506943 0.33657622 0.064419106 0.33754468 0.073947459 0.33743909
		 0.3016817 0.33543751 0.31395751 0.33640662 0.31404197 0.33849308 0.30306059 0.3383542
		 0.084915563 0.337414 0.29346299 0.33852658 0.29259264 0.33380479 0.09450084 0.33768156
		 0.28333873 0.33845821 0.28057814 0.33152518 0.10461648 0.33770877 0.27397269 0.33844149
		 0.27069592 0.32999849 0.11397682 0.33777639 0.26572597 0.33847341 0.26218778 0.32889512
		 0.12221985 0.3378793 0.25850236 0.33832651 0.25545698 0.32802662 0.1294423 0.33779332
		 0.25206423 0.33816198 0.24861591 0.32708982 0.13588023 0.3376821 0.24683751 0.33827251
		 0.24333905 0.32639483 0.14110614 0.33783588 0.24198581 0.3383598 0.23767845 0.32573056
		 0.14595746 0.33796319 0.23703559 0.33846909 0.23308714 0.32512856 0.15090692 0.33811331
		 0.22887222 0.33815351 0.22632374 0.32437229 0.1590731 0.33786523 0.18628465 0.36052376
		 0.1938913 0.36119989 0.20150279 0.36058769 0.18128009 0.35938936 0.20651545 0.35949531
		 0.18587105 0.3486262 0.19393997 0.34841418 0.20200677 0.34869316 0.18528275 0.3359791
		 0.19398211 0.33578804 0.20267962 0.33605066 0.18546678 0.32233357 0.19401963 0.32206959
		 0.2025703 0.32240394 0.20808519 0.34952474 0.17978598 0.34940702 0.20999326 0.33662662
		 0.17796488 0.33649465 0.21075247 0.32291213 0.17728122 0.32277414 0.020223677 0.37272695
		 0.023201331 0.36858776 0.030606136 0.36063606 0.034472138 0.35610616 0.039985299
		 0.34610835 0.037287533 0.35132948 0.041794494 0.3394528 0.054474875 0.33621255 0.062952265
		 0.3354058 0.074050337 0.33535457 0.086316302 0.33451295 0.095405638 0.33297119 0.10742255
		 0.33080515 0.11730649 0.32936624 0.12581606 0.32833505 0.13254887 0.32752222 0.13939311
		 0.32664114 0.1446732 0.32598892 0.15033683 0.32537073 0.15493168 0.32480606 0.16170003
		 0.32410547 0.21833946 0.32356712 0.2203467 0.33754477 0.16968985 0.32336622 0.16760437
		 0.33732715 0.21995582 0.35051858 0.21700118 0.3540965 0.17083414 0.35390362 0.16790576
		 0.35030207 0.2123789 0.35994768 0.17541201 0.35979232 0.20978205 0.45154801 0.19342367
		 0.45242712 0.17707391 0.45139495 0.22777702 0.44768515 0.15911813 0.44736686 0.35224229
		 0.34355691 0.35489166 0.34559324 0.035736665 0.34207264 0.033066511 0.34407616 0.35645795
		 0.34990066 0.031452999 0.3483623 0.35760278 0.35543168 0.35943717 0.35941973 0.028370678
		 0.3578386 0.030247882 0.35387573 0.3670947 0.36645293 0.020637035 0.36477458 0.37169498
		 0.37227166 0.015970543 0.37053499 0.37266397 0.38001209 0.01491107 0.37826127 0.37149262
		 0.38491985 0.016024902 0.3831819 0.37054038 0.38733938 0.016948789 0.38561216 0.018690646
		 0.38841894 0.36876619 0.39012542 0.362701 0.39485767 0.02470234 0.39322156 0.35093302
		 0.40002337 0.036415845 0.39852059 0.33723116 0.40437767 0.050076827 0.40302411 0.32425874
		 0.40845492 0.063013434 0.40723547 0.31350982 0.41262639 0.073724672 0.41151252 0.30287319
		 0.41737059 0.084316626 0.41635802 0.29329693 0.42121127 0.093857482 0.42028847 0.28506339
		 0.42474142 0.10205801 0.42389444 0.27618402 0.42895398 0.11089748 0.42818621 0.26990497
		 0.43377993 0.117126 0.43306515 0.26129317 0.4409627 0.12565859 0.4403266 0.25849903
		 0.44202277 0.12844023 0.44141904 0.2525624 0.44262919 0.1343742 0.44208446 0.24167274
		 0.44374874 0.14526002 0.44330534 0.21072032 0.45545647 0.19339393 0.45715967 0.17608647
		 0.45529321 0.22777434 0.4513028 0.15907566 0.45098278 0.24115677 0.44729957 0.14573215
		 0.44685951 0.25052238 0.44587448 0.13637522 0.44534776 0.25797379 0.44488671 0.12893002
		 0.44428501 0.26465625 0.44169751 0.12228243 0.44102708 0.27177542 0.43542984 0.1152333
		 0.4346945 0.27752978 0.43118986 0.10952294 0.43040577 0.28587705 0.4273102 0.10121249
		 0.42645255;
	setAttr ".uvst[0].uvsp[500:749]" 0.29440945 0.42371252 0.092713907 0.42277649
		 0.30381894 0.41985628 0.08334069 0.41883197 0.31417972 0.41530529 0.073023155 0.41418239
		 0.32491875 0.41089746 0.062324777 0.40966943 0.35176361 0.40210667 0.33829004 0.40686911
		 0.048988491 0.40550277 0.035560802 0.40059373 0.36351711 0.39720538 0.023858622 0.39555874
		 0.37003422 0.39201471 0.017400175 0.39029238 0.37253016 0.38911054 0.37386417 0.38619414
		 0.014937982 0.38735896 0.37512106 0.38054383 0.013638213 0.3844271 0.012447819 0.37876293
		 0.37395877 0.37133762 0.013718233 0.36957332 0.36969233 0.36481562 0.018059298 0.36310571
		 0.024421215 0.35549679 0.36341459 0.35712594 0.026212275 0.35127023 0.36166906 0.3528749
		 0.027800083 0.34666795 0.029715508 0.34220171 0.3582654 0.34375975 0.3601318 0.3482511
		 0.032723472 0.33850524 0.35529733 0.34002545 0.038650542 0.33581731 0.038037539 0.33873039
		 0.34939468 0.33726525 0.34997636 0.34018624 0.043668762 0.33678466 0.34436029 0.33817309
		 0.33524776 0.3352038 0.052800432 0.33392179 0.044207349 0.33398589 0.3438502 0.33536726
		 0.052019492 0.33095554 0.33605874 0.33224574 0.32599962 0.33378243 0.062049448 0.33260301
		 0.072845593 0.33233643 0.061290696 0.32912993 0.071660385 0.32839438 0.32679147 0.33031675
		 0.31519043 0.33340016 0.31641167 0.32946998 0.30288559 0.33259067 0.085136861 0.33165514
		 0.30433792 0.32853511 0.083719134 0.32758614 0.29433703 0.33072671 0.093685895 0.32987773
		 0.092053756 0.32611588 0.29599804 0.32697955 0.28175098 0.3276796 0.10627587 0.3269504
		 0.27214277 0.3258653 0.11588489 0.32522199 0.26339036 0.3241981 0.12463866 0.32362965
		 0.10584296 0.32259837 0.28221142 0.32333034 0.11480182 0.32124305 0.27324849 0.321895
		 0.12446599 0.31961548 0.26358223 0.32018456 0.13229363 0.32231978 0.25573772 0.3228251
		 0.13946356 0.32145011 0.24857022 0.3218976 0.14563139 0.32062966 0.24240537 0.32102802
		 0.15055841 0.32011172 0.23748125 0.32047033 0.15562098 0.31960574 0.23242201 0.31992313
		 0.16279741 0.31900677 0.22524993 0.31926513 0.17040138 0.31820121 0.21765147 0.31839648
		 0.17792298 0.31732124 0.21013553 0.31745395 0.18543844 0.31662771 0.20262422 0.31669834
		 0.19403191 0.31657353 0.13314982 0.31840238 0.2548973 0.31890026 0.24740215 0.3174912
		 0.14064799 0.3170532 0.24164005 0.316762 0.14641257 0.31636897 0.23648025 0.31641403
		 0.1515747 0.31606248 0.23146702 0.31567499 0.1565925 0.31536502 0.22460102 0.31456903
		 0.16346534 0.3143158 0.21715994 0.31381562 0.17091183 0.31362429 0.20991533 0.31303415
		 0.17816149 0.31290373 0.20320483 0.31216404 0.18487655 0.31208953 0.19404252 0.31155705
		 0.03581024 0.2585775 0.03965852 0.25729561 0.040391296 0.26228383 0.036133271 0.26240999
		 0.039955169 0.26730651 0.036037613 0.26625484 0.030202121 0.25868008 0.030425284
		 0.26257908 0.030433349 0.26648459 0.026768159 0.26268753 0.026233092 0.25918719 0.026441328
		 0.26621339 0.015196682 0.25896567 0.02167533 0.25923088 0.022094272 0.26282603 0.015233052
		 0.26302931 0.021889016 0.26643956 0.015437362 0.26708815 0.010763963 0.26316175 0.0072840741
		 0.26326498 0.0070482744 0.26019099 0.010920597 0.25984755 0.011116558 0.26646104
		 0.0072305696 0.26634744 0.006792645 0.25796533 0.0092627071 0.25803679 0.0095690666
		 0.26836666 0.0071074041 0.26858437 0.0066807559 0.25553584 0.010662092 0.25596529
		 0.011088406 0.27035165 0.0071395626 0.27101618 0.0066101709 0.2529152 0.010659215
		 0.25360617 0.011225236 0.27270687 0.0072241994 0.27363655 0.0064099478 0.25041458
		 0.0096427351 0.25091648 0.010369757 0.27545214 0.0071722614 0.27614447 0.015312578
		 0.25443077 0.015821651 0.27160811 0.0063349688 0.24856612 0.011736545 0.25000229
		 0.01251422 0.27624074 0.0072069904 0.27799416 0.035062104 0.25336495 0.038632691
		 0.25193053 0.03559956 0.27150258 0.039248981 0.27272284 0.029779609 0.2543698 0.030266799
		 0.2708123 0.02560221 0.25469723 0.026077405 0.2707327 0.02065577 0.25518727 0.021110494
		 0.27053648 0.006429649 0.24657232 0.010232747 0.24718422 0.011179874 0.2791428 0.0074195685
		 0.27997887 0.0063675651 0.24431086 0.014916726 0.24530657 0.015966829 0.28073978
		 0.0074915932 0.28223997 0.0061033824 0.24138221 0.014052388 0.24166121 0.015319898
		 0.28442991 0.007401255 0.2851792 0.034103084 0.24868384 0.038275138 0.24725671 0.034919418
		 0.27623218 0.039168708 0.27740967 0.028240159 0.24997538 0.028990503 0.2752901 0.024130598
		 0.24999006 0.024887186 0.27551886 0.018810652 0.25043839 0.019550003 0.2753863 0.027818184
		 0.24530971 0.021987446 0.24630962 0.020781144 0.24220055 0.027276669 0.24237137 0.022005014
		 0.28349307 0.022965729 0.27931976 0.028845504 0.27997255 0.028478861 0.28293782 0.033635851
		 0.24503155 0.034669388 0.27990553 0.039197478 0.24393214 0.04028647 0.28067389 0.033595629
		 0.24256133 0.040390525 0.24163732 0.041613162 0.28289396 0.034775574 0.28237399 0.03335546
		 0.24031875 0.039074726 0.23993702 0.04040052 0.28466928 0.034668591 0.28462693 0.032970477
		 0.23851989 0.036163449 0.23794705 0.037612204 0.2868281 0.034390874 0.28644547 0.032165088
		 0.23632681 0.034271482 0.23562907 0.03586074 0.28925401 0.033716582 0.28868231 0.029024769
		 0.2406802 0.030324001 0.2845225 0.026783571 0.2390385 0.028184108 0.28629401 0.026720025
		 0.23709063 0.028235946 0.28824216 0.019664489 0.23756857 0.021164536 0.288183 0.013547576
		 0.23802742 0.015031186 0.28808725 0.005981938 0.23798884 0.0074811904 0.28857383
		 0.0059946002 0.23418926 0.012725824 0.23500346 0.014389851 0.29115462 0.0077188136
		 0.29236594 0.018908467 0.23488137 0.0205689 0.29091033 0.026126876 0.23407952 0.027822293
		 0.29128331 0.030778725 0.23289922 0.032535814 0.29218587 0.033299055 0.23215124 0.03509606
		 0.29278338 0.006505833 0.23062627 0.012381372 0.23115201 0.014274058 0.29501957 0.0084401071
		 0.29589245 0.019026957 0.23141602 0.020892467 0.29436257;
	setAttr ".uvst[0].uvsp[750:885]" 0.025480252 0.23027793 0.027401865 0.29511642
		 0.029797871 0.22968306 0.031747196 0.29545444 0.032712743 0.22872929 0.034713335
		 0.29623398 0.028613608 0.22533932 0.031979375 0.22493923 0.034205675 0.30006081 0.030822158
		 0.29986072 0.02445684 0.22552182 0.026661895 0.29992476 0.018122494 0.22537574 0.020347431
		 0.3004458 0.012601708 0.2254951 0.014829242 0.30065364 0.0074069826 0.22483914 0.009682266
		 0.30161595 0.027966753 0.22103085 0.031078946 0.22064149 0.033561438 0.30440435 0.030431524
		 0.30419993 0.023990761 0.22144108 0.026438322 0.30402589 0.018181622 0.22187391 0.020613771
		 0.30393776 0.012920191 0.22202109 0.01535288 0.30410269 0.0081343381 0.22116348 0.010626259
		 0.305242 0.008839733 0.21601398 0.013341726 0.21660967 0.016094107 0.30947948 0.01163529
		 0.31034079 0.018031538 0.21688834 0.02075918 0.30892348 0.023391914 0.21644238 0.026136715
		 0.30905133 0.026984077 0.21624604 0.029734142 0.30903447 0.030350689 0.21614461 0.033100653
		 0.30893648 0.009273598 0.21178296 0.013612126 0.21247412 0.016608909 0.31359172 0.012318955
		 0.31453857 0.018005956 0.21268269 0.020982727 0.31312338 0.022309601 0.21259488 0.025283985
		 0.31295624 0.026505519 0.21153736 0.029535204 0.31376332 0.030181546 0.21066184 0.033256467
		 0.31441948 0.026006591 0.20735979 0.031193789 0.20513999 0.034594022 0.31987175 0.029284585
		 0.317963 0.026062433 0.20347129 0.031191476 0.20022668 0.034882635 0.32477653 0.029570755
		 0.32184136 0.021854542 0.20880222 0.025054429 0.31676915 0.018124882 0.20899755 0.021319732
		 0.31679505 0.013945456 0.20856997 0.017172951 0.31746933 0.0098713674 0.20811541
		 0.013132847 0.31816429 0.021233682 0.20538311 0.024636924 0.32021904 0.017179348
		 0.20584774 0.020562477 0.31999534 0.014460002 0.20577282 0.017852146 0.32023108 0.010596746
		 0.20482725 0.01405172 0.32140392 0.027950082 0.19815925 0.029130854 0.19674048 0.029895172
		 0.19763063 0.027005527 0.20059332 0.033032458 0.32837865 0.03176944 0.32703233 0.030682556
		 0.32465842 0.033742554 0.32744476 0.027345352 0.19728422 0.028499845 0.19603562 0.032444142
		 0.32911974 0.031217828 0.32794169 0.026374545 0.19673875 0.027016956 0.19514236 0.031016886
		 0.33009931 0.030281004 0.32854366 0.024349369 0.19723865 0.02402341 0.19509652 0.0280312
		 0.33032224 0.028229702 0.32816449 0.022640027 0.19760795 0.021610655 0.19591348 0.025574189
		 0.32964972 0.026501436 0.32789731 0.019919373 0.19935875 0.018372882 0.19790578 0.023681965
		 0.32631058 0.022224296 0.32785261 0.017691016 0.2006333 0.016798243 0.19865552 0.021382123
		 0.32517034 0.020607967 0.32719734 0.015858512 0.20044687 0.015237139 0.19929326 0.019011699
		 0.32665327 0.019563515 0.32546502 0.014714372 0.20196611 0.013862823 0.20005423 0.017594874
		 0.325975 0.01833168 0.32401606 0.013942783 0.20277329 0.012829467 0.20115437 0.016497996
		 0.324938 0.017513447 0.32325584 0.011517005 0.20287524 0.015086128 0.32329783 0.014924818
		 0.20415062 0.018412158 0.32182288 0.016060047 0.203348 0.019593209 0.32255682 0.025542673
		 0.19892994 0.029320698 0.32640564 0.023569278 0.20002531 0.027286045 0.32542911 0.021376576
		 0.20125555 0.025024194 0.32433078 0.01930375 0.20223565 0.022897042 0.32347521;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 792 ".vt";
	setAttr ".vt[0:165]"  0.97057444 179.88977051 10.83572483 2.8346024e-13 179.94140625 10.98003006
		 2.7698753e-13 178.39582825 11.32980251 1.10023284 178.54176331 11.25240326 -1.10023284 178.54176331 11.25240326
		 -0.97057444 179.88977051 10.83572483 2.7169407e-13 177.13748169 11.46854019 1.15007532 177.25802612 11.40370369
		 -1.15007532 177.25802612 11.40370369 1.4918377e-09 175.85473633 11.5550127 1.19369876 175.92024231 11.49617767
		 -1.19369876 175.92024231 11.49617767 -5.2568777e-10 173.41235352 11.66263771 1.22312284 173.52738953 11.60615826
		 -1.22312284 173.52738953 11.60615826 2.4941984e-13 171.854599 11.73674488 1.24176383 172.079147339 11.57882595
		 -1.24176383 172.079147339 11.57882595 2.051840782 179.89831543 10.41426849 2.14746618 178.73005676 10.88771629
		 -2.14746618 178.73005676 10.88771629 -2.051840782 179.89831543 10.41426849 2.23538423 177.43727112 11.0316782
		 -2.23538423 177.43727112 11.0316782 2.34164858 176.097869873 11.043866158 -2.3416481 176.097869873 11.043865204
		 2.51657939 173.82991028 10.92714977 -2.51657939 173.82991028 10.92714977 2.51107883 172.45239258 10.76638412
		 -2.51107883 172.45239258 10.76638412 2.71991515 180.097824097 9.99765205 2.87869859 178.93473816 10.28125668
		 -2.87869859 178.93473816 10.28125668 -2.71991515 180.097824097 9.99765205 2.99469948 177.70898438 10.3559494
		 -2.99469924 177.70898438 10.35594845 3.082866192 176.46739197 10.26037502 -3.082865953 176.46739197 10.26037407
		 3.23066425 174.3885498 9.80250359 -3.23066425 174.3885498 9.80250359 3.19127464 173.34095764 9.42120647
		 -3.19127488 173.34095764 9.42120647 3.90516305 179.64959717 9.43510342 3.38602638 181.11120605 9.56091976
		 -3.38602638 181.11120605 9.56091976 -3.90516305 179.64959717 9.43510342 3.61272311 181.11155701 9.17931938
		 4.052665234 179.88508606 8.9492979 -4.052665234 179.88508606 8.9492979 -3.61272311 181.11155701 9.17931938
		 3.39331627 179.26774597 9.75274658 3.14729452 180.55705261 9.7807312 -3.39331627 179.26774597 9.75274658
		 -3.14729452 180.55705261 9.7807312 4.28877926 180.036651611 8.52517605 3.96066594 180.8770752 8.69255924
		 -3.96066594 180.8770752 8.69255924 -4.28877926 180.036651611 8.52517605 5.052484989 180.48249817 7.93183947
		 4.60772657 181.20223999 7.94257545 -4.60772657 181.20223999 7.94257545 -5.052484989 180.48249817 7.93183947
		 4.68686962 180.20475769 8.30019093 4.22069025 180.89631653 8.34378338 -4.68686962 180.20475769 8.30019093
		 -4.22069025 180.89631653 8.34378338 4.87044954 181.5874939 7.52578402 5.35948277 180.86901855 7.49821854
		 -5.35948277 180.86901855 7.49821854 -4.87044954 181.5874939 7.52578402 5.20204163 182.0065612793 7.004565239
		 5.65201759 181.28373718 6.96480703 -5.65201759 181.28373718 6.96480703 -5.20204163 182.0065612793 7.004565239
		 5.5129323 182.49023438 6.41960287 5.87505293 181.73364258 6.35958195 -5.87505293 181.73364258 6.35958195
		 -5.5129323 182.49023438 6.41960287 5.85153675 183.096511841 5.79017258 6.24354506 182.3425293 5.82531977
		 -6.24354506 182.3425293 5.82531977 -5.85153675 183.096511841 5.79017258 6.11213827 183.81912231 5.1531682
		 6.40614986 183.044311523 5.17822218 -6.40614986 183.044311523 5.17822218 -6.11213827 183.81912231 5.1531682
		 6.29135704 184.70840454 4.56275034 6.61935902 183.6459198 4.56318045 -6.61935902 183.6459198 4.56318045
		 -6.29135704 184.70840454 4.56275034 6.48039341 185.51252747 3.95055699 6.88593102 184.26574707 3.97119474
		 -6.88593102 184.26574707 3.97119474 -6.48039341 185.51252747 3.95055699 6.63286066 185.80632019 3.30405641
		 7.047515869 184.65800476 3.40088463 -7.047515869 184.65800476 3.40088463 -6.63286066 185.80632019 3.30405641
		 7.14933205 184.97618103 2.6098671 -7.14933205 184.97618103 2.6098671 3.51132345 178.016494751 9.67789745
		 -3.51132321 178.016494751 9.67789745 4.11271048 178.29695129 9.22472954 -4.11271 178.29695129 9.22472858
		 4.29244041 178.57641602 8.67205429 -4.29244041 178.57640076 8.67205334 4.61612606 178.82170105 8.29828644
		 -4.61612558 178.82170105 8.29828644 4.99294662 179.084320068 8.019832611 -4.99294662 179.084320068 8.019831657
		 5.23031378 179.45080566 7.60725403 -5.23031378 179.45080566 7.60725355 5.59895039 179.83656311 7.22766685
		 -5.59895039 179.83656311 7.22766685 5.80691338 180.24150085 6.69380522 -5.80691338 180.24150085 6.69380522
		 6.10132408 180.69271851 6.17117882 -6.10132408 180.69271851 6.17117882 6.35101318 181.2129364 5.59758568
		 -6.35101318 181.2129364 5.59758568 6.55984545 181.8046875 5.0070443153 -6.55984545 181.8046875 5.0070443153
		 6.78977966 182.4397583 4.42946339 -6.78977966 182.4397583 4.42946339 7.0083599091 183.038650513 3.85052013
		 -7.0083599091 183.038650513 3.85052013 7.015671253 183.48446655 3.28165817 -7.015671253 183.48446655 3.28165817
		 7.041649342 183.94932556 2.40868831 -7.041649342 183.94932556 2.40868831 3.55328774 176.83544922 9.48487091
		 -3.55328727 176.83544922 9.48487091 4.14665985 177.16210938 8.97583008 -4.14665937 177.16210938 8.97582912
		 4.35145855 177.49078369 8.39116001 -4.35145807 177.49078369 8.39115906 4.75534105 177.78044128 8.036758423
		 -4.75534058 177.78044128 8.036757469 5.036880016 178.09803772 7.66158199 -5.036880016 178.09803772 7.66158104
		 5.29465294 178.46298218 7.27999496 -5.29465246 178.46298218 7.27999353 5.62163734 178.86476135 6.89477873
		 -5.62163734 178.86476135 6.89477825 5.76764441 179.29980469 6.3899045 -5.76764441 179.29980469 6.3899045
		 6.09753418 179.7388916 5.90480852 -6.09753418 179.7388916 5.90480852 6.26312304 180.26748657 5.33693695
		 -6.26312304 180.26748657 5.33693647 6.45998192 180.8561554 4.76958466 -6.45998192 180.8561554 4.76958466
		 6.7544632 181.44110107 4.21885395 -6.7544632 181.44110107 4.21885395 6.9944973 182.0047454834 3.64873505
		 -6.9944973 182.0047454834 3.64873505 6.99009752 182.49449158 3.087495089 -6.99009752 182.49449158 3.087495089
		 3.89665174 174.83325195 9.017389297 -3.89665174 174.83325195 9.017389297 3.7369945 173.99674988 8.62911224
		 -3.73699474 173.99674988 8.6291132 4.069807529 175.24378967 8.2301693 -4.069807053 175.24378967 8.2301693
		 4.48371696 175.57125854 7.75221205 -4.48371601 175.57125854 7.75221205;
	setAttr ".vt[166:331]" 3.95510292 174.46299744 7.91927814 -3.95510292 174.46299744 7.91927814
		 4.2953434 174.80679321 7.28686953 -4.2953434 174.80679321 7.28686953 4.74941158 175.92478943 7.3457675
		 -4.74941111 175.92478943 7.34576702 4.87350512 176.28617859 6.94064283 -4.87350512 176.28617859 6.94064188
		 5.084193707 176.66117859 6.59227848 -5.084193707 176.66117859 6.59227753 5.20170641 177.12918091 6.18964052
		 -5.20170593 177.12918091 6.18963861 5.4515276 177.54458618 5.76989555 -5.4515276 177.54458618 5.76989365
		 5.65532541 178.01914978 5.29772377 -5.65532541 178.01914978 5.29772329 5.79560137 178.60012817 4.78477097
		 -5.79560137 178.60011292 4.78477001 6.051796913 179.19036865 4.26252413 -6.051796913 179.19035339 4.26252317
		 6.37561893 179.79277039 3.7210331 -6.37561893 179.79277039 3.72103262 6.57071972 180.42012024 3.14065218
		 -6.57071972 180.42012024 3.14065194 6.65577936 180.97689819 2.54109645 -6.65577936 180.97689819 2.54109621
		 4.43175268 175.081176758 6.8971653 -4.43175268 175.081176758 6.8971653 4.62638474 175.43293762 6.52826881
		 -4.62638426 175.43293762 6.52826834 4.72246552 175.75733948 6.22955751 -4.72246552 175.75733948 6.22955751
		 4.75370312 176.20976257 5.70954943 -4.75370264 176.20976257 5.70954895 5.069713116 176.63972473 5.35932732
		 -5.069713593 176.63972473 5.35932684 5.24041319 177.094146729 4.97383404 -5.24041319 177.094146729 4.97383261
		 5.37653446 177.71046448 4.44564009 -5.37653446 177.71046448 4.44563913 5.56638527 178.33746338 3.93782449
		 -5.56638384 178.33746338 3.93782377 5.85501766 178.97477722 3.39877176 -5.85501719 178.97477722 3.39877105
		 5.98460722 179.65452576 2.80422902 -5.98460722 179.65452576 2.80422854 6.11482668 180.44648743 2.21205187
		 -6.11482668 180.44648743 2.21205115 6.87482214 185.88069153 2.77036834 -6.87482214 185.88069153 2.77036834
		 7.044457436 185.032852173 1.92609155 6.88536549 184.075576782 1.73401701 -6.88536549 184.075576782 1.73401701
		 -7.044457436 185.032852173 1.92609155 6.97028017 185.49990845 2.096762419 -6.97028017 185.49990845 2.096762419
		 6.92161417 183.12496948 2.20477128 -6.92161417 183.12496948 2.20477128 6.84596968 183.6312561 1.43425131
		 -6.84596968 183.6312561 1.43425131 6.54361773 181.78956604 1.77979815 -6.54361773 181.78956604 1.77979815
		 6.21601057 182.95928955 0.89629889 -6.21601057 182.95928955 0.89629889 6.021856308 181.39620972 1.46744466
		 -6.021856308 181.39620972 1.46744466 5.67405605 182.66603088 0.82641959 -5.67405605 182.66603088 0.82641959
		 -6.6708941e-09 172.028442383 10.462677 0.99330419 172.16381836 10.32128143 -0.99330419 172.16381836 10.32128143
		 1.64468133 172.47602844 9.82952213 -1.64468145 172.47602844 9.82952309 2.3389647 173.092407227 8.97038269
		 -2.33896518 173.092407227 8.97038269 2.75758219 173.72392273 8.059378624 -2.75758266 173.72393799 8.059379578
		 3.13558149 174.24984741 7.17713785 -3.13558149 174.24986267 7.17713833 3.39306259 174.58161926 6.61293411
		 -3.39306283 174.58161926 6.61293507 3.64799953 174.88677979 6.21585751 -3.64799976 174.88677979 6.21585798
		 3.88737035 175.23522949 5.85905647 -3.88737106 175.23522949 5.85905647 4.084873199 175.58070374 5.55753231
		 -4.084872723 175.58070374 5.55753231 4.29675293 175.9473877 5.17302656 -4.29675245 175.9473877 5.17302656
		 4.58106899 176.35754395 4.81942225 -4.58106899 176.35754395 4.81942129 4.81779909 176.84185791 4.44810104
		 -4.81779861 176.84185791 4.44810057 5.036262989 177.43374634 4.015030384 -5.036262512 177.43374634 4.015028954
		 5.25535393 178.10879517 3.55377173 -5.2553525 178.10879517 3.5537703 5.49941492 178.79380798 3.088568687
		 -5.49941492 178.79380798 3.088567734 5.67482901 179.478302 2.59851193 -5.67482853 179.478302 2.59851074
		 5.7737155 180.17532349 2.088037729 -5.7737155 180.17532349 2.088037014 5.74671412 181.1882019 1.40454626
		 -5.74671412 181.1882019 1.40454555 5.49755192 181.55825806 1.13258374 -5.49755192 181.55825806 1.13258374
		 5.41370583 180.062301636 1.89730418 -5.41370583 180.062301636 1.8973037 5.18941879 179.2253418 2.36474729
		 -5.18941879 179.2253418 2.36474657 4.84506178 178.61282349 2.58955407 -4.84506178 178.61282349 2.58955264
		 4.32270527 177.76669312 2.8927424 -4.32270479 177.76669312 2.8927412 3.90280724 177.078735352 3.20489597
		 -3.902807 177.078735352 3.20489454 3.54245234 176.55712891 3.51200128 -3.54245234 176.55712891 3.5120008
		 3.24660063 176.21028137 3.76790452 -3.24660063 176.21028137 3.76790428 2.92380619 175.90776062 4.0047125816
		 -2.92380619 175.90776062 4.0047125816 2.66803956 175.69726563 4.17466927 -2.66803956 175.69726563 4.17466927
		 2.39126658 175.49357605 4.35150385 -2.39126658 175.49357605 4.35150433 2.16040826 175.34698486 4.48258829
		 -2.16040826 175.34698486 4.48258877 1.81685317 175.14743042 4.6568861 -1.81685328 175.14743042 4.65688658
		 -0.80157459 172.73075867 9.037924767 -4.4383089e-08 172.58435059 9.20121956 0.80157447 172.73075867 9.037924767
		 -1.27735865 172.95913696 8.76082039 1.27735841 172.95913696 8.76082039 -0.70278293 173.54632568 7.69066191
		 -8.9312117e-08 173.4934082 7.73891783 0.70278275 173.54632568 7.69066048 -0.62845755 174.26245117 6.35594749
		 -1.6138047e-07 174.23751831 6.39936352 0.62845713 174.26245117 6.35594702 -0.5004822 174.7837677 5.019003391
		 -1.8360852e-07 174.76593018 5.035451412 0.50048178 174.7837677 5.019002914 1.22531748 173.62135315 7.63425684
		 -1.22531784 173.62135315 7.63425779 1.15202451 174.31260681 6.26655626 -1.15202475 174.31260681 6.26655674
		 0.97000492 174.84802246 4.94351196 -0.97000527 174.84802246 4.94351244 6.96595955 185.70948792 2.38564944
		 7.090364456 185.019042969 2.25734138 6.99875402 184.02684021 2.040507555 6.91519213 183.34460449 1.81502783
		 6.4119339 182.35514832 1.2957145 5.91748428 182.031417847 1.08359766 5.63126516 181.36231995 1.26334751
		 5.56387281 180.099212646 1.97367787 5.39869452 179.33807373 2.44789767 5.1558342 178.66026306 2.82442188
		 4.83291197 177.92272949 3.20268941 4.5223484 177.23207092 3.58298349 4.22422028 176.65869141 3.95474124
		 3.92057681 176.2093811 4.29422951 3.62030792 175.84840393 4.60323;
	setAttr ".vt[332:497]" 3.37681794 175.56686401 4.87373877 3.14118433 175.31481934 5.1178422
		 2.88838696 175.068969727 5.35488081 2.41577291 174.73200989 5.69352102 -6.96595955 185.70948792 2.38564944
		 -7.090364456 185.019042969 2.25734138 -6.99875402 184.02684021 2.040507555 -6.91519213 183.34460449 1.81502783
		 -6.4119339 182.35514832 1.2957145 -5.91748428 182.031417847 1.08359766 -5.63126516 181.36230469 1.26334751
		 -5.56387281 180.099197388 1.97367716 -5.39869452 179.33807373 2.44789696 -5.1558342 178.66026306 2.82442093
		 -4.83291197 177.92272949 3.20268846 -4.5223484 177.23207092 3.58298278 -4.2242198 176.65869141 3.95474005
		 -3.92057681 176.2093811 4.29422951 -3.62030745 175.84840393 4.60323048 -3.37681794 175.56686401 4.87373877
		 -3.14118433 175.31481934 5.11784363 -2.88838696 175.068969727 5.35488176 -2.41577315 174.73200989 5.69352198
		 1.39217365 174.96417236 4.82610273 1.86544681 174.47555542 6.015041828 -1.39217389 174.96418762 4.82610321
		 -1.86544704 174.47555542 6.015042782 2.056111813 173.69313049 7.7292161 2.18734312 173.954422 7.25297308
		 -2.1873436 173.954422 7.25297403 -2.056112051 173.69313049 7.72921658 1.83198941 173.1946106 8.54032326
		 -1.83198965 173.19462585 8.54032421 2.8472065e-13 180.25244141 10.6481905 0.92417002 180.1743927 10.46070957
		 -0.92417002 180.1743927 10.46070957 1.89363992 180.20664978 10.14410686 -1.89363992 180.20664978 10.14410686
		 5.76566792 183.28094482 0.78682715 5.85896444 183.60754395 0.85479915 -5.85896444 183.60754395 0.85479915
		 -5.76566792 183.28094482 0.78682715 6.57708359 183.89855957 1.32277977 -6.57708359 183.89855957 1.32277977
		 6.7131052 184.12658691 1.53101826 -6.7131052 184.12658691 1.53101826 6.67213964 184.93103027 1.73998463
		 -6.67213964 184.93103027 1.73998463 6.53379011 185.44325256 1.99623156 -6.53379011 185.44325256 1.99623156
		 6.50520945 185.86491394 2.45038247 -6.50520945 185.86491394 2.45038247 6.446527 185.98223877 2.84140205
		 -6.446527 185.98223877 2.84140205 6.34250546 185.90283203 3.30276871 -6.34250546 185.90283203 3.30276871
		 6.33514977 185.68821716 3.89759803 -6.33514977 185.68821716 3.89759803 6.17187977 184.87136841 4.56899023
		 -6.17187977 184.87136841 4.56899023 5.91144037 183.9354248 5.14037561 -5.91144037 183.9354248 5.14037561
		 5.65472031 183.17388916 5.77322006 -5.65472031 183.17388916 5.77322006 5.34390974 182.65411377 6.37804365
		 -5.34390974 182.65411377 6.37804365 4.97335005 182.15196228 6.97323942 -4.97335005 182.15196228 6.97323942
		 4.67638206 181.71290588 7.49674273 -4.67638206 181.71290588 7.49674273 4.39202976 181.35441589 7.90312815
		 -4.39202976 181.35441589 7.90312815 4.10025024 181.034133911 8.33625221 -4.10025024 181.034133911 8.33625221
		 3.83723998 181.07208252 8.68859196 -3.83723998 181.07208252 8.68859196 3.41808629 181.45504761 9.28488541
		 -3.41808629 181.45504761 9.28488541 3.1720202 181.54927063 9.55627632 -3.1720202 181.54927063 9.55627632
		 3.014200211 180.91307068 9.7145443 -3.014200211 180.91307068 9.7145443 2.60530996 180.4125824 9.90404129
		 -2.60530996 180.4125824 9.90404129 0.89204627 180.012145996 10.13326836 2.8366006e-13 180.015716553 10.2741251
		 -0.89204627 180.012145996 10.13326836 1.81167877 180.071365356 9.87870216 -1.81167877 180.071365356 9.87870216
		 2.54076028 180.28564453 9.65158653 -2.54076028 180.28564453 9.65158653 2.95205212 180.7177887 9.50825119
		 -2.95205212 180.7177887 9.50825119 3.19064164 181.13401794 9.42135143 -3.19064164 181.13401794 9.42135143
		 3.44678831 181.096237183 9.12541294 -3.44678831 181.096237183 9.12541294 3.77554822 180.85403442 8.63887882
		 -3.77554822 180.85403442 8.63887882 4.07424736 180.8432312 8.22374535 -4.07424736 180.8432312 8.22374535
		 4.40304518 181.16113281 7.76080084 -4.40304518 181.16113281 7.76080084 4.65748453 181.55609131 7.31764221
		 -4.65748453 181.55609131 7.31764221 4.93865395 181.99360657 6.80783749 -4.93865395 181.99360657 6.80783749
		 5.28540039 182.48204041 6.22714901 -5.28540039 182.48204041 6.22714901 5.57088804 183.043197632 5.61910963
		 -5.57088804 183.043197632 5.61910963 5.81947947 183.83818054 4.94958591 -5.81947947 183.83818054 4.94958591
		 6.066759109 184.78024292 4.42616558 -6.066759109 184.78024292 4.42616558 6.19161654 185.51426697 3.80981421
		 -6.19161654 185.51426697 3.80981421 6.23499537 185.73474121 3.28667402 -6.23499537 185.73474121 3.28667402
		 6.29325104 185.78186035 2.87873578 -6.29325104 185.78186035 2.87873578 6.34888554 185.71002197 2.55294418
		 -6.34888554 185.71002197 2.55294418 6.44158745 185.30351257 2.14292479 -6.44158745 185.30351257 2.14292479
		 6.53346205 184.84355164 1.96870661 -6.53346205 184.84355164 1.96870661 -6.4303112 184.13238525 1.7597667
		 6.4303112 184.13238525 1.7597667 -6.28441858 183.8707428 1.58307338 6.28441858 183.8707428 1.58307338
		 -5.83584595 183.53144836 1.25756586 5.83584595 183.53144836 1.25756586 -5.71495867 183.26051331 1.21552789
		 5.71495867 183.26051331 1.21552789 -5.62535477 182.84320068 1.20623314 -5.64954233 182.95925903 0.97465044
		 5.64954233 182.95925903 0.97465044 5.62535477 182.84320068 1.20623314 -5.57100296 182.48751831 1.04483676
		 5.57100296 182.48751831 1.04483676 5.47628498 181.73274231 1.31541026 -5.47628498 181.73274231 1.31541026
		 6.053050518 183.71516418 1.38972139 6.22286272 183.75546265 1.042896032 6.60245466 183.28266907 1.11437643
		 6.73657084 182.78764343 1.5590837 6.773211 182.43218994 1.97742224 6.91469622 181.67570496 2.84601617
		 6.86731768 181.15881348 3.41680145 6.59295034 180.58050537 3.97521734 6.31026793 179.99291992 4.52437544
		 6.093234062 179.40432739 5.069807053 5.96783066 178.84120178 5.61566782 5.63521576 178.38404846 6.091489315
		 5.45950413 177.93107605 6.54194641 5.23961973 177.50854492 6.93580723 4.96458006 177.14532471 7.28238726
		 4.81639242 176.79231262 7.70823336 4.40874958 176.47442627 8.075424194 4.11519432 176.10931396 8.60281372
		 3.69101954 175.75219727 9.27480984 3.18559122 175.36053467 10.10022354 2.41268444 175.012252808 11.0077638626
		 1.23523307 174.80229187 11.5421381 -4.286006e-12 174.71150208 11.60688686;
	setAttr ".vt[498:663]" -1.23523307 174.80229187 11.5421381 -2.41268444 175.012252808 11.0077638626
		 -3.18559098 175.36053467 10.10022259 -3.6910193 175.75219727 9.27480888 -4.11519337 176.10931396 8.60281277
		 -4.40874958 176.47442627 8.075422287 -4.81639194 176.79231262 7.70823145 -4.96457958 177.14532471 7.2823863
		 -5.23961973 177.50854492 6.93580627 -5.45950413 177.93107605 6.54194498 -5.63521576 178.38404846 6.091488838
		 -5.96783066 178.84120178 5.61566734 -6.093234062 179.40432739 5.069805622 -6.31026793 179.99291992 4.52437496
		 -6.59295034 180.58050537 3.9752171 -6.86731768 181.15881348 3.41680121 -6.91469622 181.67570496 2.84601617
		 -6.773211 182.43218994 1.97742224 -6.73657084 182.78764343 1.5590837 -6.60245466 183.28266907 1.11437643
		 -6.22286272 183.75546265 1.042896032 -6.053050518 183.71516418 1.38972139 -5.55543852 182.43392944 1.28941548
		 5.55543852 182.43392944 1.28941548 -5.51047421 181.83880615 1.5682056 5.51047421 181.83880615 1.5682056
		 5.44279099 180.26574707 2.077328682 -5.44279099 180.26574707 2.077327967 -5.51287127 180.49229431 2.33671403
		 5.51287127 180.49229431 2.33671474 -6.2617631 185.76470947 3.060379982 -6.38801575 185.98065186 3.051233768
		 -6.78096294 185.86225891 3.015300751 -7.12449026 184.8427887 2.9713068 -7.098463058 183.76435852 2.80899954
		 -7.025360584 182.84777832 2.60118103 -6.86406755 182.091201782 2.36737776 -6.57733393 181.45741272 2.11300755
		 -6.14361715 180.9825592 1.82778227 -5.74228621 180.72596741 1.66961467 -5.61580658 180.79328918 1.55178523
		 -5.43604898 180.87886047 1.44783401 -5.46884012 181.038314819 1.64588606 -5.52171278 181.19752502 1.90690005
		 6.2617631 185.76470947 3.060379982 6.38801575 185.98065186 3.051233768 6.78096294 185.86225891 3.015300751
		 7.12449026 184.8427887 2.9713068 7.098463058 183.76435852 2.80899954 7.025360584 182.84777832 2.60118103
		 6.86406755 182.091201782 2.367378 6.57733393 181.45741272 2.11300755 6.14361715 180.9825592 1.82778251
		 5.74228621 180.72596741 1.66961539 5.61580658 180.79328918 1.55178571 5.43604898 180.87886047 1.44783401
		 5.46884012 181.038314819 1.64588678 5.52171278 181.19752502 1.90690029 5.22509909 179.40733337 2.54165483
		 -5.22509909 179.40733337 2.54165411 5.3407588 179.62947083 2.81823134 -5.34075832 179.62947083 2.81822991
		 4.88908863 178.84625244 2.80421495 -4.88908863 178.84625244 2.80421352 -5.030255318 179.040023804 3.089630127
		 5.030255318 179.040023804 3.089631081 4.30746555 178.036224365 3.14733458 -4.30746508 178.036224365 3.14733243
		 3.8882277 177.42123413 3.43061376 -3.88822722 177.42123413 3.43061185 3.52061939 176.93385315 3.74534225
		 -3.52061915 176.93385315 3.7453413 -4.38131475 178.19787598 3.49318886 4.38131523 178.19787598 3.49319029
		 -3.9732151 177.66595459 3.71509099 3.97321534 177.66595459 3.71509337 -3.56048107 177.15197754 4.027499199
		 3.56048131 177.15197754 4.027500629 -3.18981695 176.57058716 4.033522606 3.18981695 176.57058716 4.03352356
		 -2.85529184 176.26031494 4.27035522 2.85529184 176.26031494 4.2703557 -2.55413055 176.034591675 4.46631432
		 2.55413055 176.034591675 4.46631432 -2.3105619 175.86450195 4.60583115 2.3105619 175.86450195 4.60583115
		 -2.059900045 175.70349121 4.73945475 2.059900284 175.70349121 4.73945475 -1.70261228 175.49731445 4.91135073
		 1.70261228 175.49731445 4.91135073 -1.3063798 175.34710693 5.071691036 1.30637968 175.34710693 5.071689606
		 -0.90034854 175.26855469 5.2008934 0.90034842 175.26855469 5.20089293 -0.48442176 175.23742676 5.29015017
		 0.48442158 175.23742676 5.29015017 -9.6709002e-08 175.20846558 5.30580664 -3.17959547 176.74346924 4.3243351
		 3.17959547 176.74346924 4.32433605 2.8259511 176.45674133 4.59616947 -2.82595062 176.45674133 4.59616804
		 2.53124428 176.25309753 4.76967716 -2.53124428 176.25309753 4.76967669 2.26300764 176.074890137 4.88936377
		 -2.2630074 176.074890137 4.88936329 2.007704258 175.94044495 5.023451805 -2.0077040195 175.94044495 5.023451328
		 1.65834987 175.78541565 5.21118546 -1.65834951 175.78540039 5.21118546 1.27437615 175.6335907 5.36759424
		 -1.27437603 175.6335907 5.36759424 0.8886922 175.55233765 5.48737192 -0.88869226 175.55233765 5.48737192
		 0.51894355 175.54020691 5.58056784 -0.51894361 175.54020691 5.58056784 -2.9105236e-08 175.53894043 5.63851213
		 2.8120591e-13 179.45751953 9.67987728 -0.70584899 179.47904968 9.59818268 0.70584899 179.47904968 9.59818268
		 2.7752719e-13 178.6124115 9.0072908401 -0.77570611 178.53077698 9.083416939 0.77570611 178.53077698 9.083416939
		 6.5338369e-08 177.56732178 7.87379313 -0.76175529 177.52102661 7.82022333 0.76175553 177.52102661 7.82022381
		 9.3569085e-08 176.53045654 6.98685646 -0.76983452 176.49186707 6.98135185 0.7698347 176.49186707 6.98135233
		 -0.57176214 176.063415527 6.19954443 5.9226565e-08 176.01751709 6.19138241 0.57176226 176.063415527 6.19954443
		 -0.87195253 175.8875885 5.87397051 0.87195265 175.8875885 5.87397051 -1.22129631 176.1164856 6.042733192
		 1.22129655 176.1164856 6.042733669 -1.60003579 176.20787048 5.94313145 1.60003626 176.20787048 5.94313192
		 -1.9918828 176.25157166 5.61790943 1.99188328 176.25157166 5.61791039 -1.6212877 176.44514465 6.90521145
		 1.62128806 176.44514465 6.90521193 -2.20993233 176.46061707 5.97445869 2.2099328 176.46061707 5.97445965
		 -1.66527736 179.44744873 9.50908089 1.66527736 179.44744873 9.50908089 -1.65471995 178.44036865 9.16226768
		 1.65471995 178.44036865 9.16226768 -1.60614729 177.25520325 7.75842237 1.60614765 177.25520325 7.75842285
		 -2.5639298 176.54455566 5.50333166 2.56393027 176.54455566 5.50333357 -3.085374117 177.0098571777 6.30243158
		 3.085374832 177.0098571777 6.30243349 -3.53233385 177.36572266 5.82845354 3.53233504 177.36572266 5.8284564
		 -2.51655316 179.45298767 9.39441013 2.51655316 179.45298767 9.39441013 -2.64126277 178.16227722 9.23334789
		 2.64126301 178.16227722 9.23334885 -2.51676655 176.68666077 7.49924994 2.5167675 176.68666077 7.49925137
		 -3.56430244 178.92842102 8.13071823 -3.19583225 178.62980652 8.53409004 3.19583225 178.62980652 8.534091
		 3.56430268 178.92842102 8.13071918 3.64855838 178.045928955 7.137362;
	setAttr ".vt[664:791]" 3.19689965 177.56297302 7.81077433 2.70707631 177.33746338 8.62830067
		 1.6867379 177.82917786 8.60221958 0.75517511 178.15548706 8.42770195 1.9363419e-08 178.15159607 8.51716709
		 -0.75517493 178.15548706 8.42770195 -1.68673766 177.82917786 8.60221863 -2.70707607 177.33746338 8.62829971
		 -3.19689918 177.56297302 7.81077337 -3.64855814 178.045928955 7.13736057 -3.06881237 179.68016052 9.093229294
		 3.06881237 179.68016052 9.093229294 -3.39211369 179.92680359 8.8690424 3.39211369 179.92680359 8.8690424
		 -3.6596148 180.1381073 8.62300205 3.6596148 180.1381073 8.62300205 -3.85750365 180.29147339 8.39106846
		 3.85750365 180.29147339 8.39106846 -4.093656063 180.44921875 8.063033104 4.093656063 180.44921875 8.063033104
		 -3.74423099 179.42327881 8.16715717 3.74423099 179.42327881 8.16715813 -3.94435978 179.31462097 7.68912315
		 3.94435978 179.31462097 7.68912315 -4.14622498 179.57621765 7.46268749 4.14622545 179.57621765 7.46268749
		 -4.14658117 178.58178711 6.45468569 4.14658117 178.58178711 6.45468664 -3.96216917 177.7925415 5.41137552
		 3.96216965 177.79255676 5.41137743 -4.2722888 178.12892151 4.98364019 4.27228975 178.12893677 4.98364162
		 -4.4244585 178.87219238 6.045802593 4.4244585 178.87220764 6.045803547 -4.43757677 179.91775513 7.043801308
		 4.43757677 179.91775513 7.043801785 -4.4300046 180.70863342 7.52369404 4.4300046 180.70863342 7.52369404
		 -4.67420006 178.63764954 4.55648994 4.67420006 178.63764954 4.55649233 -4.7309227 179.39326477 5.68770266
		 4.7309227 179.39328003 5.68770361 -4.74173689 180.37831116 6.51518917 4.74173689 180.37831116 6.51518917
		 -4.68761396 181.030166626 7.03695631 4.68761396 181.030166626 7.03695631 -5.013534069 181.49259949 6.39214468
		 5.013534069 181.49259949 6.39214516 -5.098255157 180.93244934 5.83017015 5.098255157 180.93244934 5.83017015
		 -5.18143702 180.16954041 4.87032795 5.18143702 180.16954041 4.87032843 -5.20810938 179.47612 4.018173218
		 5.20810986 179.47612 4.018174171 -5.30393171 182.032623291 5.82164621 5.30393171 182.032623291 5.82164621
		 -5.33099556 181.47587585 5.29103661 5.33099556 181.47587585 5.29103708 -5.35988855 180.70315552 4.47217178
		 5.35988855 180.70315552 4.47217321 -5.41465855 180.039428711 3.68095922 5.41465855 180.039428711 3.68096042
		 -5.57047653 180.92195129 3.11063027 5.57047653 180.92195129 3.11063075 -5.52451992 181.43873596 3.86097336
		 5.52451992 181.43873596 3.8609736 -5.51155281 182.15620422 4.61237717 5.51155281 182.15620422 4.61237717
		 -5.53467894 182.62068176 5.12586117 5.53467894 182.62068176 5.12586117 -5.62077618 181.58872986 2.65966964
		 5.62077618 181.58872986 2.65966988 -5.61644459 182.07484436 3.35803437 5.61644459 182.07484436 3.35803437
		 -5.61372566 182.60554504 3.99580693 5.61372566 182.60554504 3.99580693 -5.68987894 183.27085876 4.49973154
		 5.68987894 183.27085876 4.49973154 -5.79610968 183.83998108 3.92582417 5.79610968 183.83998108 3.92582417
		 -5.91146421 184.42601013 3.46025229 5.91146421 184.42601013 3.46025229 -5.69294071 183.12297058 3.47828197
		 5.69294071 183.12297058 3.47828197 -5.67207527 182.64706421 2.93962049 5.67207527 182.64706421 2.93962073
		 -5.6322937 182.22631836 2.24752951 5.6322937 182.22631836 2.24752975 -5.75684881 183.56108093 2.97907352
		 5.75684881 183.56108093 2.97907352 -5.69786882 183.011611938 2.42507386 5.69786882 183.011611938 2.42507386
		 -5.6476841 182.71620178 1.99886537 5.6476841 182.71620178 1.99886537 -6.046991348 184.95625305 3.23705173
		 -6.17122746 185.4185791 3.066509485 6.17122746 185.4185791 3.066509485 6.046991348 184.95625305 3.23705173
		 -6.21178579 185.4631958 2.86701298 6.21178579 185.4631958 2.86701298 -6.24282646 185.41212463 2.65768313
		 6.24282646 185.41212463 2.65768313 -6.24720001 185.073486328 2.43728709 6.24720001 185.073486328 2.43728709
		 -6.29022026 184.78686523 2.26314545 6.29022026 184.78686523 2.26314545 -6.21649933 184.19235229 2.10763264
		 6.21649933 184.19235229 2.10763264 -6.049510002 183.77835083 1.91463625 6.049510002 183.77835083 1.91463625
		 -5.97559309 183.62553406 1.61035204 5.97559309 183.62553406 1.61035204 -5.77516031 183.32089233 1.60059237
		 5.77516031 183.32089233 1.60059237 -5.70233965 183.12089539 1.57124066 5.70233965 183.12089539 1.57124066
		 -5.68865967 183.01625061 1.88243997 5.68865967 183.01625061 1.88243997 -5.75141001 183.25785828 1.96408868
		 5.75141001 183.25785828 1.96408868 -6.12105179 185.0041503906 2.81498146 6.12105179 185.0041503906 2.81498146
		 -6.071460724 184.60020447 2.67293024 6.071460724 184.60020447 2.67293024 -5.99873018 184.1552887 2.51116443
		 5.99873018 184.1552887 2.51116443 -5.9070797 183.77522278 2.32332993 5.9070797 183.77522278 2.32332993;
	setAttr -s 1580 ".ed";
	setAttr ".ed[0:165]"  0 1 1 1 2 1 2 3 1 3 0 1 5 4 1 4 2 1 1 5 1 2 6 1 6 7 1
		 7 3 1 4 8 1 8 6 1 6 9 1 9 10 1 10 7 1 8 11 1 11 9 1 496 497 1 497 12 1 12 13 1 13 496 1
		 497 498 1 498 14 1 14 12 1 12 15 1 15 16 1 16 13 1 14 17 1 17 15 1 19 18 1 18 0 1
		 3 19 1 21 20 1 20 4 1 5 21 1 7 22 1 22 19 1 23 8 1 20 23 1 10 24 1 24 22 1 25 11 1
		 23 25 1 13 26 1 26 495 1 495 496 1 27 14 1 498 499 1 499 27 1 16 28 1 28 26 1 27 29 1
		 29 17 1 31 30 1 30 18 1 19 31 1 33 32 1 32 20 1 21 33 1 34 31 1 22 34 1 32 35 1 35 23 1
		 24 36 1 36 34 1 37 25 1 35 37 1 26 38 1 38 494 1 494 495 1 39 27 1 499 500 1 500 39 1
		 28 40 1 40 38 1 41 29 1 39 41 1 31 50 1 50 51 1 51 30 1 52 53 1 53 44 1 44 45 1 45 52 1
		 47 46 1 46 43 1 43 42 1 42 47 1 49 48 1 48 45 1 44 49 1 50 42 1 43 51 1 33 53 1 52 32 1
		 55 46 1 47 54 1 54 55 1 49 56 1 56 57 1 57 48 1 54 62 1 62 63 1 63 55 1 61 64 1 64 65 1
		 65 60 1 60 61 1 62 58 1 58 59 1 59 63 1 64 57 1 56 65 1 67 66 1 66 59 1 58 67 1 69 68 1
		 68 61 1 60 69 1 71 70 1 70 66 1 67 71 1 73 72 1 72 68 1 69 73 1 75 74 1 74 70 1 71 75 1
		 77 76 1 76 72 1 73 77 1 79 78 1 78 74 1 75 79 1 81 80 1 80 76 1 77 81 1 83 82 1 82 78 1
		 79 83 1 85 84 1 84 80 1 81 85 1 87 86 1 86 82 1 83 87 1 89 88 1 88 84 1 85 89 1 91 90 1
		 90 86 1 87 91 1 93 92 1 92 88 1 89 93 1 95 94 1 94 90 1 91 95 1 97 96 1 96 92 1 93 97 1
		 100 50 1 34 100 1 52 101 1 101 35 1 100 102 1;
	setAttr ".ed[166:331]" 102 42 1 45 103 1 103 101 1 104 47 1 102 104 1 48 105 1
		 105 103 1 104 106 1 106 54 1 57 107 1 107 105 1 108 62 1 106 108 1 64 109 1 109 107 1
		 110 58 1 108 110 1 61 111 1 111 109 1 112 67 1 110 112 1 68 113 1 113 111 1 114 71 1
		 112 114 1 72 115 1 115 113 1 116 75 1 114 116 1 76 117 1 117 115 1 118 79 1 116 118 1
		 80 119 1 119 117 1 120 83 1 118 120 1 84 121 1 121 119 1 122 87 1 120 122 1 88 123 1
		 123 121 1 124 91 1 122 124 1 92 125 1 125 123 1 124 126 1 126 95 1 96 127 1 127 125 1
		 128 98 1 98 545 1 545 546 1 546 128 1 531 532 1 532 127 1 96 531 1 130 100 1 36 130 1
		 101 131 1 131 37 1 132 102 1 130 132 1 103 133 1 133 131 1 134 104 1 132 134 1 105 135 1
		 135 133 1 136 106 1 134 136 1 107 137 1 137 135 1 138 108 1 136 138 1 109 139 1 139 137 1
		 140 110 1 138 140 1 111 141 1 141 139 1 142 112 1 140 142 1 113 143 1 143 141 1 144 114 1
		 142 144 1 115 145 1 145 143 1 146 116 1 144 146 1 117 147 1 147 145 1 148 118 1 146 148 1
		 119 149 1 149 147 1 150 120 1 148 150 1 121 151 1 151 149 1 152 122 1 150 152 1 123 153 1
		 153 151 1 154 124 1 152 154 1 125 155 1 155 153 1 156 126 1 154 156 1 127 157 1 157 155 1
		 158 493 1 493 494 1 38 158 1 500 501 1 501 159 1 159 39 1 40 160 1 160 158 1 161 41 1
		 159 161 1 162 492 1 492 493 1 158 162 1 501 502 1 502 163 1 163 159 1 164 491 1 491 492 1
		 162 164 1 502 503 1 503 165 1 165 163 1 160 166 1 166 162 1 167 161 1 163 167 1 166 168 1
		 168 164 1 169 167 1 165 169 1 170 490 1 490 491 1 164 170 1 503 504 1 504 171 1 171 165 1
		 172 489 1 489 490 1 170 172 1 504 505 1 505 173 1 173 171 1 174 488 1 488 489 1 172 174 1
		 505 506 1 506 175 1 175 173 1 176 487 1 487 488 1 174 176 1 506 507 1;
	setAttr ".ed[332:497]" 507 177 1 177 175 1 178 486 1 486 487 1 176 178 1 507 508 1
		 508 179 1 179 177 1 180 485 1 485 486 1 178 180 1 508 509 1 509 181 1 181 179 1 182 484 1
		 484 485 1 180 182 1 509 510 1 510 183 1 183 181 1 182 184 1 184 483 1 483 484 1 185 183 1
		 510 511 1 511 185 1 186 482 1 482 483 1 184 186 1 511 512 1 512 187 1 187 185 1 481 482 1
		 186 188 1 188 481 1 512 513 1 513 189 1 189 187 1 190 480 1 480 481 1 188 190 1 513 514 1
		 514 191 1 191 189 1 192 170 1 168 192 1 171 193 1 193 169 1 194 172 1 192 194 1 173 195 1
		 195 193 1 196 174 1 194 196 1 175 197 1 197 195 1 198 176 1 196 198 1 177 199 1 199 197 1
		 200 178 1 198 200 1 179 201 1 201 199 1 202 180 1 200 202 1 181 203 1 203 201 1 204 182 1
		 202 204 1 183 205 1 205 203 1 206 184 1 204 206 1 185 207 1 207 205 1 208 186 1 206 208 1
		 187 209 1 209 207 1 210 188 1 208 210 1 189 211 1 211 209 1 212 190 1 210 212 1 191 213 1
		 213 211 1 98 214 1 214 544 1 544 545 1 530 531 1 97 530 1 217 216 1 216 318 1 318 319 1
		 319 217 1 337 338 1 338 129 1 129 99 1 99 337 1 317 318 1 216 220 1 220 317 1 99 215 1
		 215 336 1 336 337 1 546 547 1 547 222 1 222 128 1 532 533 1 533 157 1 319 320 1 320 224 1
		 224 217 1 338 339 1 339 223 1 223 129 1 548 549 1 549 226 1 226 479 1 479 548 1 534 535 1
		 535 191 1 514 534 1 477 478 1 478 321 1 321 228 1 228 477 1 515 516 1 516 340 1 340 227 1
		 227 515 1 549 550 1 550 230 1 230 226 1 535 536 1 536 213 1 321 322 1 322 232 1 232 228 1
		 340 341 1 341 231 1 231 227 1 235 16 1 15 234 1 234 235 1 17 236 1 236 234 1 235 237 1
		 237 28 1 29 238 1 238 236 1 237 239 1 239 40 1 240 238 1 41 240 1 241 160 1 239 241 1
		 161 242 1 242 240 1 243 166 1 241 243 1 167 244 1 244 242 1 245 168 1;
	setAttr ".ed[498:663]" 243 245 1 169 246 1 246 244 1 247 192 1 245 247 1 193 248 1
		 248 246 1 249 194 1 247 249 1 195 250 1 250 248 1 251 196 1 249 251 1 197 252 1 252 250 1
		 253 198 1 251 253 1 199 254 1 254 252 1 253 255 1 255 200 1 256 254 1 201 256 1 257 202 1
		 255 257 1 203 258 1 258 256 1 257 259 1 259 204 1 260 258 1 205 260 1 259 261 1 261 206 1
		 262 260 1 207 262 1 261 263 1 263 208 1 264 262 1 209 264 1 263 265 1 265 210 1 266 264 1
		 211 266 1 265 267 1 267 212 1 268 266 1 213 268 1 550 551 1 551 269 1 269 230 1 536 537 1
		 537 268 1 271 232 1 322 323 1 323 271 1 341 342 1 342 270 1 270 231 1 323 552 1 552 553 1
		 553 271 1 537 538 1 538 343 1 343 268 1 275 273 1 273 324 1 324 325 1 325 275 1 343 344 1
		 344 266 1 325 326 1 326 277 1 277 275 1 344 345 1 345 264 1 326 327 1 327 279 1 279 277 1
		 345 346 1 346 262 1 327 328 1 328 281 1 281 279 1 346 347 1 347 260 1 328 329 1 329 283 1
		 283 281 1 347 348 1 348 258 1 329 330 1 330 285 1 285 283 1 348 349 1 349 256 1 330 331 1
		 331 287 1 287 285 1 349 350 1 350 254 1 331 332 1 332 289 1 289 287 1 350 351 1 351 252 1
		 332 333 1 333 291 1 291 289 1 351 352 1 352 250 1 333 334 1 334 293 1 293 291 1 352 353 1
		 353 248 1 334 335 1 335 295 1 295 293 1 353 354 1 354 246 1 236 297 1 297 298 1 298 234 1
		 299 235 1 298 299 1 238 300 1 300 297 1 299 301 1 301 237 1 297 302 1 302 303 1 303 298 1
		 304 299 1 303 304 1 302 305 1 305 306 1 306 303 1 307 304 1 306 307 1 305 308 1 308 309 1
		 309 306 1 310 307 1 309 310 1 311 301 1 304 311 1 300 312 1 312 302 1 313 311 1 307 313 1
		 312 314 1 314 305 1 315 313 1 310 315 1 314 316 1 316 308 1 98 318 1 317 214 1 128 319 1
		 222 320 1 226 321 1 478 479 1 230 322 1 269 323 1 551 552 1 324 267 1;
	setAttr ".ed[664:829]" 265 325 1 263 326 1 261 327 1 259 328 1 257 329 1 255 330 1
		 253 331 1 251 332 1 249 333 1 247 334 1 245 335 1 336 221 1 221 219 1 219 337 1 219 218 1
		 218 338 1 225 339 1 218 225 1 229 340 1 516 517 1 517 229 1 233 341 1 229 233 1 233 272 1
		 272 342 1 538 539 1 539 274 1 274 343 1 274 276 1 276 344 1 278 345 1 276 278 1 280 346 1
		 278 280 1 282 347 1 280 282 1 284 348 1 282 284 1 284 286 1 286 349 1 286 288 1 288 350 1
		 288 290 1 290 351 1 290 292 1 292 352 1 292 294 1 294 353 1 294 296 1 296 354 1 315 355 1
		 355 356 1 356 313 1 357 358 1 358 354 1 296 357 1 355 295 1 335 356 1 314 358 1 357 316 1
		 243 356 1 358 244 1 360 359 1 359 311 1 313 360 1 362 361 1 361 314 1 312 362 1 241 359 1
		 360 243 1 244 361 1 362 242 1 363 359 1 239 363 1 362 364 1 364 240 1 363 301 1 300 364 1
		 366 365 1 365 1 1 0 366 1 365 367 1 367 5 1 368 366 1 18 368 1 367 369 1 369 21 1
		 232 370 1 370 371 1 371 228 1 373 233 1 229 372 1 372 373 1 371 476 1 476 477 1 517 518 1
		 518 372 1 374 376 1 376 217 1 224 374 1 377 375 1 375 225 1 218 377 1 376 378 1 378 216 1
		 379 377 1 219 379 1 378 380 1 380 220 1 381 379 1 221 381 1 382 317 1 380 382 1 336 383 1
		 383 381 1 384 214 1 382 384 1 215 385 1 385 383 1 543 544 1 384 543 1 529 530 1 97 387 1
		 387 529 1 386 388 1 388 90 1 94 386 1 389 387 1 93 389 1 388 390 1 390 86 1 391 389 1
		 89 391 1 390 392 1 392 82 1 393 391 1 85 393 1 392 394 1 394 78 1 395 393 1 81 395 1
		 394 396 1 396 74 1 397 395 1 77 397 1 396 398 1 398 70 1 73 399 1 399 397 1 398 400 1
		 400 66 1 401 399 1 69 401 1 400 402 1 402 59 1 403 401 1 60 403 1 402 404 1 404 63 1
		 405 403 1 65 405 1 404 406 1 406 55 1 407 405 1 56 407 1 406 408 1;
	setAttr ".ed[830:995]" 408 46 1 409 407 1 49 409 1 408 410 1 410 43 1 411 409 1
		 44 411 1 410 412 1 412 51 1 413 411 1 53 413 1 412 414 1 414 30 1 415 413 1 33 415 1
		 414 368 1 369 415 1 366 416 1 416 417 0 417 365 1 417 418 0 418 367 1 368 419 1 419 416 0
		 418 420 0 420 369 1 414 421 1 421 419 0 420 422 0 422 415 1 412 423 1 423 421 0 422 424 0
		 424 413 1 410 425 1 425 423 0 424 426 0 426 411 1 408 427 1 427 425 0 426 428 0 428 409 1
		 406 429 1 429 427 0 428 430 0 430 407 1 404 431 1 431 429 0 430 432 0 432 405 1 402 433 1
		 433 431 0 432 434 0 434 403 1 400 435 1 435 433 0 434 436 0 436 401 1 398 437 1 437 435 0
		 436 438 0 438 399 1 396 439 1 439 437 0 438 440 0 440 397 1 394 441 1 441 439 0 440 442 0
		 442 395 1 390 445 1 445 443 0 443 392 1 393 444 1 444 446 0 446 391 1 388 447 1 447 445 0
		 446 448 0 448 389 1 386 449 1 449 447 0 448 450 0 450 387 1 542 543 1 384 451 1 451 542 0
		 528 529 1 450 528 0 382 453 1 453 451 0 385 452 1 452 454 0 454 383 1 380 455 1 455 453 0
		 454 456 0 456 381 1 378 457 1 457 455 0 456 458 0 458 379 1 458 459 0 459 377 1 460 457 0
		 376 460 1 459 461 0 461 375 1 462 460 0 374 462 1 518 519 1 519 463 0 463 372 1 464 475 0
		 475 476 1 371 464 1 463 465 0 465 373 1 466 464 0 370 466 1 465 467 0 467 468 1 468 373 1
		 470 466 0 370 469 1 469 470 1 468 471 1 471 233 1 232 472 1 472 469 1 271 473 1 473 472 1
		 471 474 1 474 272 1 475 462 0 374 476 1 224 477 1 320 478 1 222 479 1 547 548 1 480 156 1
		 154 481 1 152 482 1 150 483 1 148 484 1 146 485 1 144 486 1 142 487 1 140 488 1 138 489 1
		 136 490 1 134 491 1 132 492 1 130 493 1 36 494 1 24 495 1 10 496 1 9 497 1 11 498 1
		 25 499 1 37 500 1 131 501 1 133 502 1 135 503 1 137 504 1 139 505 1;
	setAttr ".ed[996:1161]" 141 506 1 143 507 1 145 508 1 147 509 1 149 510 1 151 511 1
		 153 512 1 155 513 1 157 514 1 533 534 1 339 516 1 515 223 1 225 517 1 375 518 1 461 519 0
		 467 520 0 520 471 1 521 470 0 472 521 1 520 522 0 522 474 1 523 521 0 473 523 1 553 554 1
		 554 473 1 539 540 1 540 525 1 525 274 1 540 541 1 541 526 0 526 525 1 554 555 1 555 523 0
		 385 529 1 528 452 0 215 530 1 99 531 1 129 532 1 223 533 1 515 534 1 227 535 1 231 536 1
		 270 537 1 342 538 1 272 539 1 474 540 1 522 541 0 386 543 1 542 449 0 94 544 1 95 545 1
		 126 546 1 156 547 1 480 548 1 190 549 1 212 550 1 267 551 1 324 552 1 273 553 1 273 524 1
		 524 554 1 527 555 0 524 527 1 275 556 1 556 524 1 525 557 1 557 276 1 556 558 1 558 527 0
		 526 559 0 559 557 1 277 560 1 560 556 1 557 561 1 561 278 1 559 562 0 562 561 1 563 558 0
		 560 563 1 279 564 1 564 560 1 561 565 1 565 280 1 281 566 1 566 564 1 565 567 1 567 282 1
		 283 568 1 568 566 1 567 569 1 569 284 1 562 570 0 570 565 1 564 571 1 571 563 0 570 572 0
		 572 567 1 573 571 0 566 573 1 572 574 0 574 569 1 575 573 0 568 575 1 569 576 1 576 286 1
		 577 568 1 285 577 1 576 578 1 578 288 1 579 577 1 287 579 1 580 290 1 578 580 1 289 581 1
		 581 579 1 580 582 1 582 292 1 583 581 1 291 583 1 582 584 1 584 294 1 293 585 1 585 583 1
		 584 586 1 586 296 1 587 585 1 295 587 1 586 588 1 588 357 1 589 587 1 355 589 1 588 590 1
		 590 316 1 315 591 1 591 589 1 590 592 1 592 308 1 593 591 1 310 593 1 592 594 1 594 309 1
		 594 593 1 574 595 0 595 576 1 596 575 0 577 596 1 597 596 0 579 597 1 595 598 0 598 578 1
		 581 599 1 599 597 0 598 600 0 600 580 1 583 601 1 601 599 0 602 582 1 600 602 0 585 603 1
		 603 601 0 602 604 0 604 584 1 605 603 0 587 605 1 604 606 0 606 586 1;
	setAttr ".ed[1162:1327]" 607 605 0 589 607 1 606 608 0 608 588 1 609 607 0 591 609 1
		 608 610 0 610 590 1 611 609 0 593 611 1 610 612 0 612 592 1 613 611 0 594 613 1 612 613 0
		 443 441 0 442 444 0 615 418 1 417 614 1 614 615 1 416 616 1 616 614 1 618 615 1 614 617 1
		 617 618 1 616 619 1 619 617 1 668 669 1 669 618 1 617 668 1 619 667 1 667 668 1 624 621 1
		 621 620 1 620 623 1 623 624 1 622 625 1 625 623 1 620 622 1 627 613 1 612 626 1 626 627 1
		 627 628 1 628 611 1 610 629 1 629 626 1 628 630 1 630 609 1 623 627 1 626 624 1 625 628 1
		 608 631 1 631 629 1 632 607 1 630 632 1 606 633 1 633 631 1 632 634 1 634 605 1 604 635 1
		 635 633 1 634 636 1 636 603 1 631 624 1 625 632 1 633 637 1 637 624 1 638 634 1 625 638 1
		 602 639 1 639 635 1 640 601 1 636 640 1 615 641 1 641 420 1 642 616 1 419 642 1 643 641 1
		 618 643 1 642 644 1 644 619 1 669 670 1 670 643 1 644 666 1 666 667 1 637 645 1 645 621 1
		 646 638 1 622 646 1 639 637 1 638 640 1 600 647 1 647 639 1 648 599 1 640 648 1 598 649 1
		 649 647 1 650 597 1 648 650 1 595 651 1 651 649 1 650 652 1 652 596 1 641 653 1 653 422 1
		 654 642 1 421 654 1 655 653 1 643 655 1 654 656 1 656 644 1 670 671 1 671 655 1 656 665 1
		 665 666 1 639 657 1 657 645 1 646 658 1 658 640 1 649 657 1 658 650 1 660 672 1 672 673 1
		 673 659 1 659 660 1 663 664 1 664 661 1 661 662 1 662 663 1 671 672 1 660 655 1 664 665 1
		 656 661 1 650 664 1 663 652 1 658 665 1 646 666 1 622 667 1 620 668 1 621 669 1 645 670 1
		 657 671 1 649 672 1 651 673 1 660 674 1 674 653 1 675 661 1 654 675 1 674 424 1 423 675 1
		 674 676 1 676 426 1 425 677 1 677 675 1 659 676 1 677 662 1 678 428 1 676 678 1 427 679 1
		 679 677 1 680 430 1 678 680 1 429 681 1 681 679 1 680 682 1 682 432 1;
	setAttr ".ed[1328:1493]" 431 683 1 683 681 1 684 678 1 659 684 1 679 685 1 685 662 1
		 686 680 1 684 686 1 681 687 1 687 685 1 686 688 1 688 682 1 683 689 1 689 687 1 673 686 1
		 687 663 1 673 690 1 690 688 1 689 691 1 691 663 1 692 690 1 651 692 1 691 693 1 693 652 1
		 574 692 1 693 575 1 572 694 1 694 692 1 695 573 1 693 695 1 694 696 1 696 690 1 697 695 1
		 691 697 1 696 698 1 698 688 1 699 697 1 689 699 1 698 700 1 700 682 1 701 699 1 683 701 1
		 700 434 1 433 701 1 570 702 1 702 694 1 703 571 1 695 703 1 702 704 1 704 696 1 705 703 1
		 697 705 1 704 706 1 706 698 1 707 705 1 699 707 1 706 708 1 708 700 1 709 707 1 701 709 1
		 708 436 1 435 709 1 710 438 1 708 710 1 437 711 1 711 709 1 706 712 1 712 710 1 711 713 1
		 713 707 1 714 712 1 704 714 1 713 715 1 715 705 1 716 714 1 702 716 1 715 717 1 717 703 1
		 562 716 1 717 563 1 718 440 1 710 718 1 439 719 1 719 711 1 720 718 1 712 720 1 719 721 1
		 721 713 1 722 720 1 714 722 1 721 723 1 723 715 1 724 722 1 716 724 1 723 725 1 725 717 1
		 559 724 1 725 558 1 526 726 1 726 724 1 727 527 1 725 727 1 726 728 1 728 722 1 729 727 1
		 723 729 1 728 730 1 730 720 1 731 729 1 721 731 1 730 732 1 732 718 1 719 733 1 733 731 1
		 732 442 1 441 733 1 541 734 1 734 726 1 727 735 1 735 555 1 734 736 1 736 728 1 729 737 1
		 737 735 1 736 738 1 738 730 1 739 737 1 731 739 1 738 740 1 740 732 1 741 739 1 733 741 1
		 740 444 1 443 741 1 742 446 1 740 742 1 445 743 1 743 741 1 742 744 1 744 448 1 447 745 1
		 745 743 1 746 742 1 738 746 1 743 747 1 747 739 1 748 746 1 736 748 1 747 749 1 749 737 1
		 734 750 1 750 748 1 749 751 1 751 735 1 522 750 1 751 523 1 752 744 1 746 752 1 745 753 1
		 753 747 1 754 752 1 748 754 1 753 755 1 755 749 1 756 754 1 750 756 1;
	setAttr ".ed[1494:1579]" 755 757 1 757 751 1 520 756 1 757 521 1 759 528 1 450 758 1
		 758 759 1 542 760 1 760 761 1 761 449 1 759 762 1 762 452 1 451 763 1 763 760 1 764 454 1
		 762 764 1 453 765 1 765 763 1 766 456 1 764 766 1 455 767 1 767 765 1 768 458 1 766 768 1
		 457 769 1 769 767 1 768 770 1 770 459 1 771 769 1 460 771 1 770 772 1 772 461 1 773 771 1
		 462 773 1 774 519 1 772 774 1 475 775 1 775 773 1 774 776 1 776 463 1 464 777 1 777 775 1
		 776 778 1 778 465 1 466 779 1 779 777 1 778 520 1 521 779 1 778 780 1 780 756 1 757 781 1
		 781 779 1 776 782 1 782 780 1 783 777 1 781 783 1 772 782 1 783 773 1 782 754 1 755 783 1
		 784 762 1 758 784 1 763 785 1 785 761 1 744 758 1 761 745 1 784 766 1 767 785 1 786 768 1
		 784 786 1 769 787 1 787 785 1 786 788 1 788 770 1 789 787 1 771 789 1 788 790 1 790 772 1
		 791 789 1 773 791 1 790 754 1 755 791 1 744 786 1 787 745 1 788 752 1 753 789 1;
	setAttr -s 886 ".n";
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
	setAttr ".n[830:885]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr -s 790 -ch 3160 ".fc";
	setAttr ".fc[0:499]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 3
		f 4 4 5 -2 6
		mu 0 4 4 5 2 1
		f 4 -3 7 8 9
		mu 0 4 3 2 6 7
		f 4 -6 10 11 -8
		mu 0 4 2 5 8 6
		f 4 -9 12 13 14
		mu 0 4 7 6 9 10
		f 4 -12 15 16 -13
		mu 0 4 6 8 11 9
		f 4 17 18 19 20
		mu 0 4 12 13 14 15
		f 4 21 22 23 -19
		mu 0 4 13 16 17 14
		f 4 -20 24 25 26
		mu 0 4 15 14 18 19
		f 4 -24 27 28 -25
		mu 0 4 14 17 20 18
		f 4 29 30 -4 31
		mu 0 4 21 22 0 3
		f 4 32 33 -5 34
		mu 0 4 23 24 5 4
		f 4 35 36 -32 -10
		mu 0 4 7 25 21 3
		f 4 37 -11 -34 38
		mu 0 4 26 8 5 24
		f 4 39 40 -36 -15
		mu 0 4 10 27 25 7
		f 4 41 -16 -38 42
		mu 0 4 28 11 8 26
		f 4 43 44 45 -21
		mu 0 4 15 29 30 12
		f 4 46 -23 47 48
		mu 0 4 31 17 16 32
		f 4 -44 -27 49 50
		mu 0 4 29 15 19 33
		f 4 -47 51 52 -28
		mu 0 4 17 31 34 20
		f 4 53 54 -30 55
		mu 0 4 35 36 22 21
		f 4 56 57 -33 58
		mu 0 4 37 38 24 23
		f 4 59 -56 -37 60
		mu 0 4 39 35 21 25
		f 4 61 62 -39 -58
		mu 0 4 38 40 26 24
		f 4 63 64 -61 -41
		mu 0 4 27 41 39 25
		f 4 65 -43 -63 66
		mu 0 4 42 28 26 40
		f 4 67 68 69 -45
		mu 0 4 29 43 44 30
		f 4 70 -49 71 72
		mu 0 4 45 31 32 46
		f 4 73 74 -68 -51
		mu 0 4 33 47 43 29
		f 4 75 -52 -71 76
		mu 0 4 48 34 31 45
		f 4 -54 77 78 79
		mu 0 4 36 35 49 50
		f 4 80 81 82 83
		mu 0 4 51 52 53 54
		f 4 84 85 86 87
		mu 0 4 55 56 57 58
		f 4 88 89 -83 90
		mu 0 4 59 60 54 53
		f 4 -79 91 -87 92
		mu 0 4 50 49 58 57
		f 4 -57 93 -81 94
		mu 0 4 38 37 52 51
		f 4 95 -85 96 97
		mu 0 4 61 56 55 62
		f 4 98 99 100 -89
		mu 0 4 59 63 64 60
		f 4 101 102 103 -98
		mu 0 4 62 65 66 61
		f 4 104 105 106 107
		mu 0 4 67 68 69 70
		f 4 -103 108 109 110
		mu 0 4 66 65 71 72
		f 4 -106 111 -100 112
		mu 0 4 69 68 64 63
		f 4 113 114 -110 115
		mu 0 4 73 74 72 71
		f 4 116 117 -108 118
		mu 0 4 75 76 67 70
		f 4 119 120 -114 121
		mu 0 4 77 78 74 73
		f 4 122 123 -117 124
		mu 0 4 79 80 76 75
		f 4 125 126 -120 127
		mu 0 4 81 82 78 77
		f 4 128 129 -123 130
		mu 0 4 83 84 80 79
		f 4 131 132 -126 133
		mu 0 4 85 86 82 81
		f 4 134 135 -129 136
		mu 0 4 87 88 84 83
		f 4 137 138 -132 139
		mu 0 4 89 90 86 85
		f 4 140 141 -135 142
		mu 0 4 91 92 88 87
		f 4 143 144 -138 145
		mu 0 4 93 94 90 89
		f 4 146 147 -141 148
		mu 0 4 95 96 92 91
		f 4 149 150 -144 151
		mu 0 4 97 98 94 93
		f 4 152 153 -147 154
		mu 0 4 99 100 96 95
		f 4 155 156 -150 157
		mu 0 4 101 102 98 97
		f 4 158 159 -153 160
		mu 0 4 103 104 100 99
		f 4 161 -78 -60 162
		mu 0 4 105 49 35 39
		f 4 163 164 -62 -95
		mu 0 4 51 106 40 38
		f 4 -162 165 166 -92
		mu 0 4 49 105 107 58
		f 4 -164 -84 167 168
		mu 0 4 106 51 54 108
		f 4 169 -88 -167 170
		mu 0 4 109 55 58 107
		f 4 171 172 -168 -90
		mu 0 4 60 110 108 54
		f 4 -170 173 174 -97
		mu 0 4 55 109 111 62
		f 4 -172 -101 175 176
		mu 0 4 110 60 64 112
		f 4 177 -102 -175 178
		mu 0 4 113 65 62 111
		f 4 179 180 -176 -112
		mu 0 4 68 114 112 64
		f 4 181 -109 -178 182
		mu 0 4 115 71 65 113
		f 4 183 184 -180 -105
		mu 0 4 67 116 114 68
		f 4 185 -116 -182 186
		mu 0 4 117 73 71 115
		f 4 187 188 -184 -118
		mu 0 4 76 118 116 67
		f 4 189 -122 -186 190
		mu 0 4 119 77 73 117
		f 4 191 192 -188 -124
		mu 0 4 80 120 118 76
		f 4 193 -128 -190 194
		mu 0 4 121 81 77 119
		f 4 195 196 -192 -130
		mu 0 4 84 122 120 80
		f 4 197 -134 -194 198
		mu 0 4 123 85 81 121
		f 4 199 200 -196 -136
		mu 0 4 88 124 122 84
		f 4 201 -140 -198 202
		mu 0 4 125 89 85 123
		f 4 203 204 -200 -142
		mu 0 4 92 126 124 88
		f 4 205 -146 -202 206
		mu 0 4 127 93 89 125
		f 4 207 208 -204 -148
		mu 0 4 96 128 126 92
		f 4 209 -152 -206 210
		mu 0 4 129 97 93 127
		f 4 211 212 -208 -154
		mu 0 4 100 130 128 96
		f 4 -210 213 214 -158
		mu 0 4 97 129 131 101
		f 4 -212 -160 215 216
		mu 0 4 130 100 104 132
		f 4 217 218 219 220
		mu 0 4 133 134 135 136
		f 4 221 222 -216 223
		mu 0 4 137 138 132 104
		f 4 224 -163 -65 225
		mu 0 4 139 105 39 41
		f 4 226 227 -67 -165
		mu 0 4 106 140 42 40
		f 4 228 -166 -225 229
		mu 0 4 141 107 105 139
		f 4 230 231 -227 -169
		mu 0 4 108 142 140 106
		f 4 232 -171 -229 233
		mu 0 4 143 109 107 141
		f 4 234 235 -231 -173
		mu 0 4 110 144 142 108
		f 4 236 -174 -233 237
		mu 0 4 145 111 109 143
		f 4 238 239 -235 -177
		mu 0 4 112 146 144 110
		f 4 240 -179 -237 241
		mu 0 4 147 113 111 145
		f 4 242 243 -239 -181
		mu 0 4 114 148 146 112
		f 4 244 -183 -241 245
		mu 0 4 149 115 113 147
		f 4 246 247 -243 -185
		mu 0 4 116 150 148 114
		f 4 248 -187 -245 249
		mu 0 4 151 117 115 149
		f 4 250 251 -247 -189
		mu 0 4 118 152 150 116
		f 4 252 -191 -249 253
		mu 0 4 153 119 117 151
		f 4 254 255 -251 -193
		mu 0 4 120 154 152 118
		f 4 256 -195 -253 257
		mu 0 4 155 121 119 153
		f 4 258 259 -255 -197
		mu 0 4 122 156 154 120
		f 4 260 -199 -257 261
		mu 0 4 157 123 121 155
		f 4 262 263 -259 -201
		mu 0 4 124 158 156 122
		f 4 264 -203 -261 265
		mu 0 4 159 125 123 157
		f 4 266 267 -263 -205
		mu 0 4 126 160 158 124
		f 4 268 -207 -265 269
		mu 0 4 161 127 125 159
		f 4 270 271 -267 -209
		mu 0 4 128 162 160 126
		f 4 272 -211 -269 273
		mu 0 4 163 129 127 161
		f 4 274 275 -271 -213
		mu 0 4 130 164 162 128
		f 4 276 -214 -273 277
		mu 0 4 165 131 129 163
		f 4 278 279 -275 -217
		mu 0 4 132 166 164 130
		f 4 280 281 -69 282
		mu 0 4 167 168 44 43
		f 4 283 284 285 -73
		mu 0 4 46 169 170 45
		f 4 286 287 -283 -75
		mu 0 4 47 171 167 43
		f 4 288 -77 -286 289
		mu 0 4 172 48 45 170
		f 4 290 291 -281 292
		mu 0 4 173 174 168 167
		f 4 293 294 295 -285
		mu 0 4 169 175 176 170
		f 4 296 297 -291 298
		mu 0 4 177 178 174 173
		f 4 299 300 301 -295
		mu 0 4 175 179 180 176
		f 4 302 303 -293 -288
		mu 0 4 171 181 173 167
		f 4 304 -290 -296 305
		mu 0 4 182 172 170 176
		f 4 306 307 -299 -304
		mu 0 4 181 183 177 173
		f 4 308 -306 -302 309
		mu 0 4 184 182 176 180
		f 4 310 311 -297 312
		mu 0 4 185 186 178 177
		f 4 313 314 315 -301
		mu 0 4 179 187 188 180
		f 4 316 317 -311 318
		mu 0 4 189 190 186 185
		f 4 319 320 321 -315
		mu 0 4 187 191 192 188
		f 4 322 323 -317 324
		mu 0 4 193 194 190 189
		f 4 325 326 327 -321
		mu 0 4 191 195 196 192
		f 4 328 329 -323 330
		mu 0 4 197 198 194 193
		f 4 331 332 333 -327
		mu 0 4 195 199 200 196
		f 4 334 335 -329 336
		mu 0 4 201 202 198 197
		f 4 337 338 339 -333
		mu 0 4 199 203 204 200
		f 4 340 341 -335 342
		mu 0 4 205 206 202 201
		f 4 343 344 345 -339
		mu 0 4 203 207 208 204
		f 4 346 347 -341 348
		mu 0 4 209 210 206 205
		f 4 349 350 351 -345
		mu 0 4 207 211 212 208
		f 4 352 353 354 -347
		mu 0 4 209 213 214 210
		f 4 355 -351 356 357
		mu 0 4 215 212 211 216
		f 4 358 359 -354 360
		mu 0 4 217 218 214 213
		f 4 361 362 363 -358
		mu 0 4 216 219 220 215
		f 4 364 -359 365 366
		mu 0 4 221 218 217 222
		f 4 -363 367 368 369
		mu 0 4 220 219 223 224
		f 4 370 371 -367 372
		mu 0 4 225 226 221 222
		f 4 373 374 375 -369
		mu 0 4 223 227 228 224
		f 4 376 -313 -308 377
		mu 0 4 229 185 177 183
		f 4 378 379 -310 -316
		mu 0 4 188 230 184 180
		f 4 380 -319 -377 381
		mu 0 4 231 189 185 229
		f 4 382 383 -379 -322
		mu 0 4 192 232 230 188
		f 4 384 -325 -381 385
		mu 0 4 233 193 189 231
		f 4 386 387 -383 -328
		mu 0 4 196 234 232 192
		f 4 388 -331 -385 389
		mu 0 4 235 197 193 233
		f 4 390 391 -387 -334
		mu 0 4 200 236 234 196
		f 4 392 -337 -389 393
		mu 0 4 237 201 197 235
		f 4 394 395 -391 -340
		mu 0 4 204 238 236 200
		f 4 396 -343 -393 397
		mu 0 4 239 205 201 237
		f 4 398 399 -395 -346
		mu 0 4 208 240 238 204
		f 4 400 -349 -397 401
		mu 0 4 241 209 205 239
		f 4 402 403 -399 -352
		mu 0 4 212 242 240 208
		f 4 404 -353 -401 405
		mu 0 4 243 213 209 241
		f 4 406 407 -403 -356
		mu 0 4 215 244 242 212
		f 4 408 -361 -405 409
		mu 0 4 245 217 213 243
		f 4 410 411 -407 -364
		mu 0 4 220 246 244 215
		f 4 412 -366 -409 413
		mu 0 4 247 222 217 245
		f 4 414 415 -411 -370
		mu 0 4 224 248 246 220
		f 4 416 -373 -413 417
		mu 0 4 249 225 222 247
		f 4 418 419 -415 -376
		mu 0 4 228 250 248 224
		f 4 420 421 422 -219
		mu 0 4 134 251 252 135
		f 4 423 -224 -159 424
		mu 0 4 253 137 104 103
		f 4 425 426 427 428
		mu 0 4 254 255 256 257
		f 4 429 430 431 432
		mu 0 4 258 259 260 261
		f 4 433 -427 434 435
		mu 0 4 262 256 255 263
		f 4 436 437 438 -433
		mu 0 4 261 264 265 258
		f 4 439 440 441 -221
		mu 0 4 136 266 267 133
		f 4 -279 -223 442 443
		mu 0 4 166 132 138 268
		f 4 444 445 446 -429
		mu 0 4 257 269 270 254
		f 4 447 448 449 -431
		mu 0 4 259 271 272 260
		f 4 450 451 452 453
		mu 0 4 273 274 275 276
		f 4 454 455 -375 456
		mu 0 4 277 278 228 227
		f 4 457 458 459 460
		mu 0 4 279 280 281 282
		f 4 461 462 463 464
		mu 0 4 283 284 285 286
		f 4 465 466 467 -452
		mu 0 4 274 287 288 275
		f 4 468 469 -419 -456
		mu 0 4 278 289 250 228
		f 4 470 471 472 -460
		mu 0 4 281 290 291 282
		f 4 473 474 475 -464
		mu 0 4 285 292 293 286
		f 4 476 -26 477 478
		mu 0 4 294 19 18 295
		f 4 479 480 -478 -29
		mu 0 4 20 296 295 18
		f 4 -477 481 482 -50
		mu 0 4 19 294 297 33
		f 4 -480 -53 483 484
		mu 0 4 296 20 34 298
		f 4 485 486 -74 -483
		mu 0 4 297 299 47 33
		f 4 487 -484 -76 488
		mu 0 4 300 298 34 48
		f 4 489 -287 -487 490
		mu 0 4 301 171 47 299
		f 4 491 492 -489 -289
		mu 0 4 172 302 300 48
		f 4 493 -303 -490 494
		mu 0 4 303 181 171 301
		f 4 495 496 -492 -305
		mu 0 4 182 304 302 172
		f 4 497 -307 -494 498
		mu 0 4 305 183 181 303
		f 4 499 500 -496 -309
		mu 0 4 184 306 304 182
		f 4 501 -378 -498 502
		mu 0 4 307 229 183 305
		f 4 503 504 -500 -380
		mu 0 4 230 308 306 184
		f 4 505 -382 -502 506
		mu 0 4 309 231 229 307
		f 4 507 508 -504 -384
		mu 0 4 232 310 308 230
		f 4 509 -386 -506 510
		mu 0 4 311 233 231 309
		f 4 511 512 -508 -388
		mu 0 4 234 312 310 232
		f 4 513 -390 -510 514
		mu 0 4 313 235 233 311
		f 4 515 516 -512 -392
		mu 0 4 236 314 312 234
		f 4 517 518 -394 -514
		mu 0 4 313 315 237 235
		f 4 519 -516 -396 520
		mu 0 4 316 314 236 238
		f 4 521 -398 -519 522
		mu 0 4 317 239 237 315
		f 4 523 524 -521 -400
		mu 0 4 240 318 316 238
		f 4 525 526 -402 -522
		mu 0 4 317 319 241 239
		f 4 527 -524 -404 528
		mu 0 4 320 318 240 242
		f 4 529 530 -406 -527
		mu 0 4 319 321 243 241
		f 4 531 -529 -408 532
		mu 0 4 322 320 242 244
		f 4 533 534 -410 -531
		mu 0 4 321 323 245 243
		f 4 535 -533 -412 536
		mu 0 4 324 322 244 246
		f 4 537 538 -414 -535
		mu 0 4 323 325 247 245
		f 4 539 -537 -416 540
		mu 0 4 326 324 246 248
		f 4 541 542 -418 -539
		mu 0 4 325 327 249 247
		f 4 543 -541 -420 544
		mu 0 4 328 326 248 250
		f 4 545 546 547 -467
		mu 0 4 287 329 330 288
		f 4 548 549 -545 -470
		mu 0 4 289 331 328 250
		f 4 550 -472 551 552
		mu 0 4 332 291 290 333
		f 4 553 554 555 -475
		mu 0 4 292 334 335 293
		f 4 556 557 558 -553
		mu 0 4 333 336 337 332
		f 4 -550 559 560 561
		mu 0 4 328 331 338 339
		f 4 562 563 564 565
		mu 0 4 340 341 342 343
		f 4 566 567 -544 -562
		mu 0 4 339 344 326 328
		f 4 568 569 570 -566
		mu 0 4 343 345 346 340
		f 4 571 572 -540 -568
		mu 0 4 344 347 324 326
		f 4 573 574 575 -570
		mu 0 4 345 348 349 346
		f 4 576 577 -536 -573
		mu 0 4 347 350 322 324
		f 4 578 579 580 -575
		mu 0 4 348 351 352 349
		f 4 581 582 -532 -578
		mu 0 4 350 353 320 322
		f 4 583 584 585 -580
		mu 0 4 351 354 355 352
		f 4 586 587 -528 -583
		mu 0 4 353 356 318 320
		f 4 -585 588 589 590
		mu 0 4 355 354 357 358
		f 4 -588 591 592 -525
		mu 0 4 318 356 359 316
		f 4 -590 593 594 595
		mu 0 4 358 357 360 361
		f 4 -593 596 597 -520
		mu 0 4 316 359 362 314
		f 4 -595 598 599 600
		mu 0 4 361 360 363 364
		f 4 -598 601 602 -517
		mu 0 4 314 362 365 312
		f 4 -600 603 604 605
		mu 0 4 364 363 366 367
		f 4 -603 606 607 -513
		mu 0 4 312 365 368 310
		f 4 -605 608 609 610
		mu 0 4 367 366 369 370
		f 4 -608 611 612 -509
		mu 0 4 310 368 371 308
		f 4 -610 613 614 615
		mu 0 4 370 369 372 373
		f 4 -613 616 617 -505
		mu 0 4 308 371 374 306
		f 4 618 619 620 -481
		mu 0 4 296 375 376 295
		f 4 621 -479 -621 622
		mu 0 4 377 294 295 376
		f 4 -619 -485 623 624
		mu 0 4 375 296 298 378
		f 4 -622 625 626 -482
		mu 0 4 294 377 379 297
		f 4 627 628 629 -620
		mu 0 4 375 380 381 376
		f 4 630 -623 -630 631
		mu 0 4 382 377 376 381
		f 4 632 633 634 -629
		mu 0 4 380 383 384 381
		f 4 635 -632 -635 636
		mu 0 4 385 382 381 384
		f 4 637 638 639 -634
		mu 0 4 383 386 387 384
		f 4 640 -637 -640 641
		mu 0 4 388 385 384 387
		f 4 642 -626 -631 643
		mu 0 4 389 379 377 382
		f 4 644 645 -628 -625
		mu 0 4 378 390 380 375
		f 4 646 -644 -636 647
		mu 0 4 391 389 382 385
		f 4 648 649 -633 -646
		mu 0 4 390 392 383 380
		f 4 650 -648 -641 651
		mu 0 4 393 391 385 388
		f 4 652 653 -638 -650
		mu 0 4 392 394 386 383
		f 4 -421 654 -434 655
		mu 0 4 251 134 256 262
		f 4 -428 -655 -218 656
		mu 0 4 257 256 134 133
		f 4 657 -445 -657 -442
		mu 0 4 267 269 257 133
		f 4 658 -459 659 -453
		mu 0 4 275 281 280 276
		f 4 660 -471 -659 -468
		mu 0 4 288 290 281 275
		f 4 -552 -661 -548 661
		mu 0 4 333 290 288 330
		f 4 -547 662 -557 -662
		mu 0 4 330 329 336 333
		f 4 -565 663 -542 664
		mu 0 4 343 342 327 325
		f 4 665 -569 -665 -538
		mu 0 4 323 345 343 325
		f 4 666 -574 -666 -534
		mu 0 4 321 348 345 323
		f 4 667 -579 -667 -530
		mu 0 4 319 351 348 321
		f 4 668 -584 -668 -526
		mu 0 4 317 354 351 319
		f 4 -589 -669 -523 669
		mu 0 4 357 354 317 315
		f 4 -594 -670 -518 670
		mu 0 4 360 357 315 313
		f 4 -599 -671 -515 671
		mu 0 4 363 360 313 311
		f 4 -604 -672 -511 672
		mu 0 4 366 363 311 309
		f 4 -609 -673 -507 673
		mu 0 4 369 366 309 307
		f 4 -614 -674 -503 674
		mu 0 4 372 369 307 305
		f 4 -439 675 676 677
		mu 0 4 258 265 395 396
		f 4 678 679 -430 -678
		mu 0 4 396 397 259 258
		f 4 680 -448 -680 681
		mu 0 4 398 271 259 397
		f 4 682 -463 683 684
		mu 0 4 399 285 284 400
		f 4 685 -474 -683 686
		mu 0 4 401 292 285 399
		f 4 687 688 -554 -686
		mu 0 4 401 402 334 292
		f 4 -561 689 690 691
		mu 0 4 339 338 403 404
		f 4 692 693 -567 -692
		mu 0 4 404 405 344 339
		f 4 694 -572 -694 695
		mu 0 4 406 347 344 405
		f 4 696 -577 -695 697
		mu 0 4 407 350 347 406
		f 4 698 -582 -697 699
		mu 0 4 408 353 350 407
		f 4 700 -587 -699 701
		mu 0 4 409 356 353 408
		f 4 -592 -701 702 703
		mu 0 4 359 356 409 410
		f 4 -597 -704 704 705
		mu 0 4 362 359 410 411
		f 4 -602 -706 706 707
		mu 0 4 365 362 411 412
		f 4 -607 -708 708 709
		mu 0 4 368 365 412 413
		f 4 -612 -710 710 711
		mu 0 4 371 368 413 414
		f 4 -617 -712 712 713
		mu 0 4 374 371 414 415
		f 4 -651 714 715 716
		mu 0 4 391 393 416 417
		f 4 717 718 -714 719
		mu 0 4 418 419 374 415
		f 4 -716 720 -615 721
		mu 0 4 417 416 373 372
		f 4 -653 722 -718 723
		mu 0 4 394 392 419 418
		f 4 -675 -499 724 -722
		mu 0 4 372 305 303 417
		f 4 -618 -719 725 -501
		mu 0 4 306 374 419 304
		f 4 726 727 -647 728
		mu 0 4 420 421 389 391
		f 4 729 730 -649 731
		mu 0 4 422 423 392 390
		f 4 -495 732 -727 733
		mu 0 4 303 301 421 420
		f 4 -497 734 -730 735
		mu 0 4 302 304 423 422
		f 4 -725 -734 -729 -717
		mu 0 4 417 303 420 391
		f 4 -726 -723 -731 -735
		mu 0 4 304 419 392 423
		f 4 736 -733 -491 737
		mu 0 4 424 421 301 299
		f 4 738 739 -493 -736
		mu 0 4 422 425 300 302
		f 4 -737 740 -643 -728
		mu 0 4 421 424 379 389
		f 4 -739 -732 -645 741
		mu 0 4 425 422 390 378
		f 4 -741 -738 -486 -627
		mu 0 4 379 424 299 297
		f 4 -742 -624 -488 -740
		mu 0 4 425 378 298 300
		f 4 742 743 -1 744
		mu 0 4 426 427 1 0
		f 4 745 746 -7 -744
		mu 0 4 427 428 4 1
		f 4 747 -745 -31 748
		mu 0 4 429 426 0 22
		f 4 749 750 -35 -747
		mu 0 4 428 430 23 4
		f 4 751 752 753 -473
		mu 0 4 291 431 432 282
		f 4 754 -687 755 756
		mu 0 4 433 401 399 434
		f 4 757 758 -461 -754
		mu 0 4 432 435 279 282
		f 4 759 760 -756 -685
		mu 0 4 400 436 434 399
		f 4 761 762 -447 763
		mu 0 4 437 438 254 270
		f 4 764 765 -682 766
		mu 0 4 439 440 398 397
		f 4 767 768 -426 -763
		mu 0 4 438 441 255 254
		f 4 769 -767 -679 770
		mu 0 4 442 439 397 396
		f 4 771 772 -435 -769
		mu 0 4 441 443 263 255
		f 4 773 -771 -677 774
		mu 0 4 444 442 396 395
		f 4 775 -436 -773 776
		mu 0 4 445 262 263 443
		f 4 777 778 -775 -676
		mu 0 4 265 446 444 395
		f 4 779 -656 -776 780
		mu 0 4 447 251 262 445
		f 4 781 782 -778 -438
		mu 0 4 264 448 446 265
		f 4 783 -422 -780 784
		mu 0 4 449 252 251 447
		f 4 785 -425 786 787
		mu 0 4 450 253 103 451
		f 4 788 789 -157 790
		mu 0 4 452 453 98 102
		f 4 791 -787 -161 792
		mu 0 4 454 451 103 99
		f 4 793 794 -151 -790
		mu 0 4 453 455 94 98
		f 4 795 -793 -155 796
		mu 0 4 456 454 99 95
		f 4 797 798 -145 -795
		mu 0 4 455 457 90 94
		f 4 799 -797 -149 800
		mu 0 4 458 456 95 91
		f 4 801 802 -139 -799
		mu 0 4 457 459 86 90
		f 4 803 -801 -143 804
		mu 0 4 460 458 91 87
		f 4 805 806 -133 -803
		mu 0 4 459 461 82 86
		f 4 807 -805 -137 808
		mu 0 4 462 460 87 83
		f 4 -127 -807 809 810
		mu 0 4 78 82 461 463
		f 4 -131 811 812 -809
		mu 0 4 83 79 464 462
		f 4 813 814 -121 -811
		mu 0 4 463 465 74 78
		f 4 815 -812 -125 816
		mu 0 4 466 464 79 75
		f 4 817 818 -115 -815
		mu 0 4 465 467 72 74
		f 4 819 -817 -119 820
		mu 0 4 468 466 75 70
		f 4 821 822 -111 -819
		mu 0 4 467 469 66 72
		f 4 823 -821 -107 824
		mu 0 4 470 468 70 69
		f 4 825 826 -104 -823
		mu 0 4 469 471 61 66
		f 4 827 -825 -113 828
		mu 0 4 472 470 69 63
		f 4 829 830 -96 -827
		mu 0 4 471 473 56 61
		f 4 831 -829 -99 832
		mu 0 4 474 472 63 59
		f 4 833 834 -86 -831
		mu 0 4 473 475 57 56
		f 4 835 -833 -91 836
		mu 0 4 476 474 59 53
		f 4 837 838 -93 -835
		mu 0 4 475 477 50 57
		f 4 839 -837 -82 840
		mu 0 4 478 476 53 52
		f 4 841 842 -80 -839
		mu 0 4 477 479 36 50
		f 4 843 -841 -94 844
		mu 0 4 480 478 52 37
		f 4 845 -749 -55 -843
		mu 0 4 479 429 22 36
		f 4 846 -845 -59 -751
		mu 0 4 430 480 37 23
		f 4 -743 847 848 849
		mu 0 4 427 426 481 482
		f 4 -746 -850 850 851
		mu 0 4 428 427 482 483
		f 4 -748 852 853 -848
		mu 0 4 426 429 484 481
		f 4 -750 -852 854 855
		mu 0 4 430 428 483 485
		f 4 -846 856 857 -853
		mu 0 4 429 479 486 484
		f 4 -847 -856 858 859
		mu 0 4 480 430 485 487
		f 4 -842 860 861 -857
		mu 0 4 479 477 488 486
		f 4 -844 -860 862 863
		mu 0 4 478 480 487 489
		f 4 -838 864 865 -861
		mu 0 4 477 475 490 488
		f 4 -840 -864 866 867
		mu 0 4 476 478 489 491
		f 4 -834 868 869 -865
		mu 0 4 475 473 492 490
		f 4 -836 -868 870 871
		mu 0 4 474 476 491 493
		f 4 -830 872 873 -869
		mu 0 4 473 471 494 492
		f 4 -832 -872 874 875
		mu 0 4 472 474 493 495
		f 4 -826 876 877 -873
		mu 0 4 471 469 496 494
		f 4 -828 -876 878 879
		mu 0 4 470 472 495 497
		f 4 -822 880 881 -877
		mu 0 4 469 467 498 496
		f 4 -824 -880 882 883
		mu 0 4 468 470 497 499
		f 4 -818 884 885 -881
		mu 0 4 467 465 500 498
		f 4 -820 -884 886 887
		mu 0 4 466 468 499 501
		f 4 -814 888 889 -885
		mu 0 4 465 463 502 500
		f 4 -816 -888 890 891
		mu 0 4 464 466 501 503
		f 4 -810 892 893 -889
		mu 0 4 463 461 504 502
		f 4 -813 -892 894 895
		mu 0 4 462 464 503 505
		f 4 -806 896 897 -893
		mu 0 4 461 459 506 504
		f 4 -808 -896 898 899
		mu 0 4 460 462 505 507
		f 4 -798 900 901 902
		mu 0 4 457 455 508 509
		f 4 -800 903 904 905
		mu 0 4 456 458 510 511
		f 4 -794 906 907 -901
		mu 0 4 455 453 512 508
		f 4 -796 -906 908 909
		mu 0 4 454 456 511 513
		f 4 -789 910 911 -907
		mu 0 4 453 452 514 512
		f 4 -792 -910 912 913
		mu 0 4 451 454 513 515
		f 4 914 -785 915 916
		mu 0 4 516 449 447 517
		f 4 917 -788 -914 918
		mu 0 4 518 450 451 515
		f 4 -781 919 920 -916
		mu 0 4 447 445 519 517
		f 4 -783 921 922 923
		mu 0 4 446 448 520 521
		f 4 -777 924 925 -920
		mu 0 4 445 443 522 519
		f 4 -779 -924 926 927
		mu 0 4 444 446 521 523
		f 4 -772 928 929 -925
		mu 0 4 443 441 524 522
		f 4 -774 -928 930 931
		mu 0 4 442 444 523 525
		f 4 932 933 -770 -932
		mu 0 4 525 526 439 442
		f 4 934 -929 -768 935
		mu 0 4 527 524 441 438
		f 4 936 937 -765 -934
		mu 0 4 526 528 440 439
		f 4 938 -936 -762 939
		mu 0 4 529 527 438 437
		f 4 940 941 942 -761
		mu 0 4 436 530 531 434
		f 4 943 944 -758 945
		mu 0 4 532 533 435 432
		f 4 946 947 -757 -943
		mu 0 4 531 534 433 434
		f 4 948 -946 -753 949
		mu 0 4 535 532 432 431
		f 4 950 951 952 -948
		mu 0 4 534 536 537 433
		f 4 953 -950 954 955
		mu 0 4 538 535 431 539
		f 4 -953 956 957 -755
		mu 0 4 433 537 540 401
		f 4 -955 -752 958 959
		mu 0 4 539 431 291 541
		f 4 -551 960 961 -959
		mu 0 4 291 332 542 541
		f 4 -688 -958 962 963
		mu 0 4 402 401 540 543
		f 4 -945 964 -940 965
		mu 0 4 435 533 529 437
		f 4 -759 -966 -764 966
		mu 0 4 279 435 437 270
		f 4 967 -458 -967 -446
		mu 0 4 269 280 279 270
		f 4 -660 -968 -658 968
		mu 0 4 276 280 269 267
		f 4 969 -454 -969 -441
		mu 0 4 266 273 276 267
		f 4 -372 970 -278 971
		mu 0 4 221 226 165 163
		f 4 972 -365 -972 -274
		mu 0 4 161 218 221 163
		f 4 -360 -973 -270 973
		mu 0 4 214 218 161 159
		f 4 -355 -974 -266 974
		mu 0 4 210 214 159 157
		f 4 -348 -975 -262 975
		mu 0 4 206 210 157 155
		f 4 -342 -976 -258 976
		mu 0 4 202 206 155 153
		f 4 -336 -977 -254 977
		mu 0 4 198 202 153 151
		f 4 -330 -978 -250 978
		mu 0 4 194 198 151 149
		f 4 -324 -979 -246 979
		mu 0 4 190 194 149 147
		f 4 -318 -980 -242 980
		mu 0 4 186 190 147 145
		f 4 -312 -981 -238 981
		mu 0 4 178 186 145 143
		f 4 -298 -982 -234 982
		mu 0 4 174 178 143 141
		f 4 -292 -983 -230 983
		mu 0 4 168 174 141 139
		f 4 -282 -984 -226 984
		mu 0 4 44 168 139 41
		f 4 -70 -985 -64 985
		mu 0 4 30 44 41 27
		f 4 -46 -986 -40 986
		mu 0 4 12 30 27 10
		f 4 -14 987 -18 -987
		mu 0 4 10 9 13 12
		f 4 -17 988 -22 -988
		mu 0 4 9 11 16 13
		f 4 -48 -989 -42 989
		mu 0 4 32 16 11 28
		f 4 -72 -990 -66 990
		mu 0 4 46 32 28 42
		f 4 991 -284 -991 -228
		mu 0 4 140 169 46 42
		f 4 992 -294 -992 -232
		mu 0 4 142 175 169 140
		f 4 993 -300 -993 -236
		mu 0 4 144 179 175 142
		f 4 994 -314 -994 -240
		mu 0 4 146 187 179 144
		f 4 995 -320 -995 -244
		mu 0 4 148 191 187 146
		f 4 996 -326 -996 -248
		mu 0 4 150 195 191 148
		f 4 997 -332 -997 -252
		mu 0 4 152 199 195 150
		f 4 998 -338 -998 -256
		mu 0 4 154 203 199 152
		f 4 999 -344 -999 -260
		mu 0 4 156 207 203 154
		f 4 1000 -350 -1000 -264
		mu 0 4 158 211 207 156
		f 4 -357 -1001 -268 1001
		mu 0 4 216 211 158 160
		f 4 1002 -362 -1002 -272
		mu 0 4 162 219 216 160
		f 4 -368 -1003 -276 1003
		mu 0 4 223 219 162 164
		f 4 1004 -374 -1004 -280
		mu 0 4 166 227 223 164
		f 4 1005 -457 -1005 -444
		mu 0 4 268 277 227 166
		f 4 1006 -462 1007 -449
		mu 0 4 271 284 283 272
		f 4 -684 -1007 -681 1008
		mu 0 4 400 284 271 398
		f 4 1009 -760 -1009 -766
		mu 0 4 440 436 400 398
		f 4 1010 -941 -1010 -938
		mu 0 4 528 530 436 440
		f 4 1011 1012 -957 -952
		mu 0 4 536 544 540 537
		f 4 1013 -956 -960 1014
		mu 0 4 545 538 539 541
		f 4 1015 1016 -963 -1013
		mu 0 4 544 546 543 540
		f 4 1017 -1015 -962 1018
		mu 0 4 547 545 541 542
		f 4 -559 1019 1020 -961
		mu 0 4 332 337 548 542
		f 4 -691 1021 1022 1023
		mu 0 4 404 403 549 550
		f 4 1024 1025 1026 -1023
		mu 0 4 549 551 552 550
		f 4 1027 1028 -1019 -1021
		mu 0 4 548 553 547 542
		f 4 1029 -918 1030 -922
		mu 0 4 448 450 518 520
		f 4 1031 -786 -1030 -782
		mu 0 4 264 253 450 448
		f 4 -437 1032 -424 -1032
		mu 0 4 264 261 137 253
		f 4 -432 1033 -222 -1033
		mu 0 4 261 260 138 137
		f 4 -443 -1034 -450 1034
		mu 0 4 268 138 260 272
		f 4 1035 -1006 -1035 -1008
		mu 0 4 283 277 268 272
		f 4 1036 -455 -1036 -465
		mu 0 4 286 278 277 283
		f 4 1037 -469 -1037 -476
		mu 0 4 293 289 278 286
		f 4 1038 -549 -1038 -556
		mu 0 4 335 331 289 293
		f 4 -560 -1039 -555 1039
		mu 0 4 338 331 335 334
		f 4 -690 -1040 -689 1040
		mu 0 4 403 338 334 402
		f 4 -1022 -1041 -964 1041
		mu 0 4 549 403 402 543
		f 4 1042 -1025 -1042 -1017
		mu 0 4 546 551 549 543
		f 4 1043 -915 1044 -911
		mu 0 4 452 449 516 514
		f 4 1045 -784 -1044 -791
		mu 0 4 102 252 449 452
		f 4 -423 -1046 -156 1046
		mu 0 4 135 252 102 101
		f 4 -220 -1047 -215 1047
		mu 0 4 136 135 101 131
		f 4 -277 1048 -440 -1048
		mu 0 4 131 165 266 136
		f 4 1049 -970 -1049 -971
		mu 0 4 226 273 266 165
		f 4 1050 -451 -1050 -371
		mu 0 4 225 274 273 226
		f 4 1051 -466 -1051 -417
		mu 0 4 249 287 274 225
		f 4 1052 -546 -1052 -543
		mu 0 4 327 329 287 249;
	setAttr ".fc[500:789]"
		f 4 -663 -1053 -664 1053
		mu 0 4 336 329 327 342
		f 4 -558 -1054 -564 1054
		mu 0 4 337 336 342 341
		f 4 -1020 -1055 1055 1056
		mu 0 4 548 337 341 554
		f 4 1057 -1028 -1057 1058
		mu 0 4 555 553 548 554
		f 4 -563 1059 1060 -1056
		mu 0 4 341 340 556 554
		f 4 -693 -1024 1061 1062
		mu 0 4 405 404 550 557
		f 4 -1061 1063 1064 -1059
		mu 0 4 554 556 558 555
		f 4 -1062 -1027 1065 1066
		mu 0 4 557 550 552 559
		f 4 -571 1067 1068 -1060
		mu 0 4 340 346 560 556
		f 4 -696 -1063 1069 1070
		mu 0 4 406 405 557 561
		f 4 1071 1072 -1070 -1067
		mu 0 4 559 562 561 557
		f 4 1073 -1064 -1069 1074
		mu 0 4 563 558 556 560
		f 4 -576 1075 1076 -1068
		mu 0 4 346 349 564 560
		f 4 -698 -1071 1077 1078
		mu 0 4 407 406 561 565
		f 4 -581 1079 1080 -1076
		mu 0 4 349 352 566 564
		f 4 -700 -1079 1081 1082
		mu 0 4 408 407 565 567
		f 4 -586 1083 1084 -1080
		mu 0 4 352 355 568 566
		f 4 -702 -1083 1085 1086
		mu 0 4 409 408 567 569
		f 4 -1078 -1073 1087 1088
		mu 0 4 565 561 562 570
		f 4 -1077 1089 1090 -1075
		mu 0 4 560 564 571 563
		f 4 1091 1092 -1082 -1089
		mu 0 4 570 572 567 565
		f 4 1093 -1090 -1081 1094
		mu 0 4 573 571 564 566
		f 4 1095 1096 -1086 -1093
		mu 0 4 572 574 569 567
		f 4 1097 -1095 -1085 1098
		mu 0 4 575 573 566 568
		f 4 1099 1100 -703 -1087
		mu 0 4 569 576 410 409
		f 4 1101 -1084 -591 1102
		mu 0 4 577 568 355 358
		f 4 1103 1104 -705 -1101
		mu 0 4 576 578 411 410
		f 4 1105 -1103 -596 1106
		mu 0 4 579 577 358 361
		f 4 1107 -707 -1105 1108
		mu 0 4 580 412 411 578
		f 4 1109 1110 -1107 -601
		mu 0 4 364 581 579 361
		f 4 1111 1112 -709 -1108
		mu 0 4 580 582 413 412
		f 4 1113 -1110 -606 1114
		mu 0 4 583 581 364 367
		f 4 -1113 1115 1116 -711
		mu 0 4 413 582 584 414
		f 4 -1115 -611 1117 1118
		mu 0 4 583 367 370 585
		f 4 1119 1120 -713 -1117
		mu 0 4 584 586 415 414
		f 4 1121 -1118 -616 1122
		mu 0 4 587 585 370 373
		f 4 1123 1124 -720 -1121
		mu 0 4 586 588 418 415
		f 4 1125 -1123 -721 1126
		mu 0 4 589 587 373 416
		f 4 -724 -1125 1127 1128
		mu 0 4 394 418 588 590
		f 4 -715 1129 1130 -1127
		mu 0 4 416 393 591 589
		f 4 1131 1132 -654 -1129
		mu 0 4 590 592 386 394
		f 4 1133 -1130 -652 1134
		mu 0 4 593 591 393 388
		f 4 -639 -1133 1135 1136
		mu 0 4 387 386 592 594
		f 4 -642 -1137 1137 -1135
		mu 0 4 388 387 594 593
		f 4 1138 1139 -1100 -1097
		mu 0 4 574 595 576 569
		f 4 1140 -1099 -1102 1141
		mu 0 4 596 575 568 577
		f 4 1142 -1142 -1106 1143
		mu 0 4 597 596 577 579
		f 4 1144 1145 -1104 -1140
		mu 0 4 595 598 578 576
		f 4 -1111 1146 1147 -1144
		mu 0 4 579 581 599 597
		f 4 -1109 -1146 1148 1149
		mu 0 4 580 578 598 600
		f 4 1150 1151 -1147 -1114
		mu 0 4 583 601 599 581
		f 4 1152 -1112 -1150 1153
		mu 0 4 602 582 580 600
		f 4 -1151 -1119 1154 1155
		mu 0 4 601 583 585 603
		f 4 -1153 1156 1157 -1116
		mu 0 4 582 602 604 584
		f 4 1158 -1155 -1122 1159
		mu 0 4 605 603 585 587
		f 4 1160 1161 -1120 -1158
		mu 0 4 604 606 586 584
		f 4 1162 -1160 -1126 1163
		mu 0 4 607 605 587 589
		f 4 1164 1165 -1124 -1162
		mu 0 4 606 608 588 586
		f 4 1166 -1164 -1131 1167
		mu 0 4 609 607 589 591
		f 4 1168 1169 -1128 -1166
		mu 0 4 608 610 590 588
		f 4 1170 -1168 -1134 1171
		mu 0 4 611 609 591 593
		f 4 1172 1173 -1132 -1170
		mu 0 4 610 612 592 590
		f 4 1174 -1172 -1138 1175
		mu 0 4 613 611 593 594
		f 4 1176 -1176 -1136 -1174
		mu 0 4 612 613 594 592
		f 4 -802 -903 1177 -897
		mu 0 4 459 457 509 506
		f 4 -804 -900 1178 -904
		mu 0 4 458 460 507 510
		f 4 1179 -851 1180 1181
		mu 0 4 614 615 616 617
		f 4 1182 1183 -1181 -849
		mu 0 4 618 619 617 616
		f 4 1184 -1182 1185 1186
		mu 0 4 620 614 617 621
		f 4 1187 1188 -1186 -1184
		mu 0 4 619 622 621 617
		f 4 1189 1190 -1187 1191
		mu 0 4 623 624 620 621
		f 4 1192 1193 -1192 -1189
		mu 0 4 622 625 623 621
		f 4 1194 1195 1196 1197
		mu 0 4 626 627 628 629
		f 4 1198 1199 -1197 1200
		mu 0 4 630 631 629 628
		f 4 1201 -1177 1202 1203
		mu 0 4 632 633 634 635
		f 4 -1202 1204 1205 -1175
		mu 0 4 633 632 636 637
		f 4 -1203 -1173 1206 1207
		mu 0 4 635 634 638 639
		f 4 -1206 1208 1209 -1171
		mu 0 4 637 636 640 641
		f 4 1210 -1204 1211 -1198
		mu 0 4 629 632 635 626
		f 4 -1211 -1200 1212 -1205
		mu 0 4 632 629 631 636
		f 4 1213 1214 -1207 -1169
		mu 0 4 642 643 639 638
		f 4 1215 -1167 -1210 1216
		mu 0 4 644 645 641 640
		f 4 -1214 -1165 1217 1218
		mu 0 4 643 642 646 647
		f 4 -1216 1219 1220 -1163
		mu 0 4 645 644 648 649
		f 4 -1218 -1161 1221 1222
		mu 0 4 647 646 650 651
		f 4 -1221 1223 1224 -1159
		mu 0 4 649 648 652 653
		f 4 1225 -1212 -1208 -1215
		mu 0 4 643 626 635 639
		f 4 1226 -1217 -1209 -1213
		mu 0 4 631 644 640 636
		f 4 1227 1228 -1226 -1219
		mu 0 4 647 654 626 643
		f 4 1229 -1220 -1227 1230
		mu 0 4 655 648 644 631
		f 4 1231 1232 -1222 -1157
		mu 0 4 656 657 651 650
		f 4 1233 -1156 -1225 1234
		mu 0 4 658 659 653 652
		f 4 1235 1236 -855 -1180
		mu 0 4 614 660 661 615
		f 4 1237 -1183 -854 1238
		mu 0 4 662 619 618 663
		f 4 1239 -1236 -1185 1240
		mu 0 4 664 660 614 620
		f 4 1241 1242 -1188 -1238
		mu 0 4 662 665 622 619
		f 4 1243 1244 -1241 -1191
		mu 0 4 624 666 664 620
		f 4 1245 1246 -1193 -1243
		mu 0 4 665 667 625 622
		f 4 1247 1248 -1195 -1229
		mu 0 4 654 668 627 626
		f 4 1249 -1231 -1199 1250
		mu 0 4 669 655 631 630
		f 4 -1228 -1223 -1233 1251
		mu 0 4 654 647 651 657
		f 4 -1230 1252 -1235 -1224
		mu 0 4 648 655 658 652
		f 4 1253 1254 -1232 -1154
		mu 0 4 670 671 657 656
		f 4 1255 -1152 -1234 1256
		mu 0 4 672 673 659 658
		f 4 1257 1258 -1254 -1149
		mu 0 4 674 675 671 670
		f 4 1259 -1148 -1256 1260
		mu 0 4 676 677 673 672
		f 4 -1258 -1145 1261 1262
		mu 0 4 675 674 678 679
		f 4 -1260 1263 1264 -1143
		mu 0 4 677 676 680 681
		f 4 1265 1266 -859 -1237
		mu 0 4 660 682 683 661
		f 4 1267 -1239 -858 1268
		mu 0 4 684 662 663 685
		f 4 1269 -1266 -1240 1270
		mu 0 4 686 682 660 664
		f 4 1271 1272 -1242 -1268
		mu 0 4 684 687 665 662
		f 4 1273 1274 -1271 -1245
		mu 0 4 666 688 686 664
		f 4 1275 1276 -1246 -1273
		mu 0 4 687 689 667 665
		f 4 -1248 -1252 1277 1278
		mu 0 4 668 654 657 690
		f 4 -1250 1279 1280 -1253
		mu 0 4 655 669 691 658
		f 4 1281 -1278 -1255 -1259
		mu 0 4 675 690 657 671
		f 4 1282 -1261 -1257 -1281
		mu 0 4 691 676 672 658
		f 4 1283 1284 1285 1286
		mu 0 4 692 693 694 695
		f 4 1287 1288 1289 1290
		mu 0 4 696 697 698 699
		f 4 -1275 1291 -1284 1292
		mu 0 4 686 688 693 692
		f 4 1293 -1276 1294 -1289
		mu 0 4 697 689 687 698
		f 4 1295 -1288 1296 -1264
		mu 0 4 676 697 696 680
		f 4 1297 -1294 -1296 -1283
		mu 0 4 691 689 697 676
		f 4 -1277 -1298 -1280 1298
		mu 0 4 667 689 691 669
		f 4 -1247 -1299 -1251 1299
		mu 0 4 625 667 669 630
		f 4 -1194 -1300 -1201 1300
		mu 0 4 623 625 630 628
		f 4 1301 -1190 -1301 -1196
		mu 0 4 627 624 623 628
		f 4 1302 -1244 -1302 -1249
		mu 0 4 668 666 624 627
		f 4 1303 -1274 -1303 -1279
		mu 0 4 690 688 666 668
		f 4 -1292 -1304 -1282 1304
		mu 0 4 693 688 690 675
		f 4 -1285 -1305 -1263 1305
		mu 0 4 694 693 675 679
		f 4 1306 1307 -1270 -1293
		mu 0 4 692 700 682 686
		f 4 1308 -1295 -1272 1309
		mu 0 4 701 698 687 684
		f 4 -1267 -1308 1310 -863
		mu 0 4 683 682 700 702
		f 4 -1269 -862 1311 -1310
		mu 0 4 684 685 703 701
		f 4 -1311 1312 1313 -867
		mu 0 4 702 700 704 705
		f 4 -1312 -866 1314 1315
		mu 0 4 701 703 706 707
		f 4 1316 -1313 -1307 -1287
		mu 0 4 695 704 700 692
		f 4 1317 -1290 -1309 -1316
		mu 0 4 707 699 698 701
		f 4 1318 -871 -1314 1319
		mu 0 4 708 709 705 704
		f 4 1320 1321 -1315 -870
		mu 0 4 710 711 707 706
		f 4 1322 -875 -1319 1323
		mu 0 4 712 713 709 708
		f 4 1324 1325 -1321 -874
		mu 0 4 714 715 711 710
		f 4 -1323 1326 1327 -879
		mu 0 4 713 712 716 717
		f 4 -1325 -878 1328 1329
		mu 0 4 715 714 718 719
		f 4 1330 -1320 -1317 1331
		mu 0 4 720 708 704 695
		f 4 1332 1333 -1318 -1322
		mu 0 4 711 721 699 707
		f 4 1334 -1324 -1331 1335
		mu 0 4 722 712 708 720
		f 4 1336 1337 -1333 -1326
		mu 0 4 715 723 721 711
		f 4 -1335 1338 1339 -1327
		mu 0 4 712 722 724 716
		f 4 -1337 -1330 1340 1341
		mu 0 4 723 715 719 725
		f 4 -1286 1342 -1336 -1332
		mu 0 4 695 694 722 720
		f 4 -1291 -1334 -1338 1343
		mu 0 4 696 699 721 723
		f 4 -1343 1344 1345 -1339
		mu 0 4 722 694 726 724
		f 4 -1344 -1342 1346 1347
		mu 0 4 696 723 725 727
		f 4 1348 -1345 -1306 1349
		mu 0 4 728 726 694 679
		f 4 1350 1351 -1297 -1348
		mu 0 4 727 729 680 696
		f 4 1352 -1350 -1262 -1139
		mu 0 4 730 728 679 678
		f 4 1353 -1141 -1265 -1352
		mu 0 4 729 731 681 680
		f 4 1354 1355 -1353 -1096
		mu 0 4 732 733 728 730
		f 4 1356 -1098 -1354 1357
		mu 0 4 734 735 731 729
		f 4 1358 1359 -1349 -1356
		mu 0 4 733 736 726 728
		f 4 1360 -1358 -1351 1361
		mu 0 4 737 734 729 727
		f 4 1362 1363 -1346 -1360
		mu 0 4 736 738 724 726
		f 4 1364 -1362 -1347 1365
		mu 0 4 739 737 727 725
		f 4 1366 1367 -1340 -1364
		mu 0 4 738 740 716 724
		f 4 1368 -1366 -1341 1369
		mu 0 4 741 739 725 719
		f 4 -883 -1328 -1368 1370
		mu 0 4 742 717 716 740
		f 4 -882 1371 -1370 -1329
		mu 0 4 718 743 741 719
		f 4 1372 1373 -1355 -1092
		mu 0 4 744 745 733 732
		f 4 1374 -1094 -1357 1375
		mu 0 4 746 747 735 734
		f 4 1376 1377 -1359 -1374
		mu 0 4 745 748 736 733
		f 4 1378 -1376 -1361 1379
		mu 0 4 749 746 734 737
		f 4 1380 1381 -1363 -1378
		mu 0 4 748 750 738 736
		f 4 1382 -1380 -1365 1383
		mu 0 4 751 749 737 739
		f 4 1384 1385 -1367 -1382
		mu 0 4 750 752 740 738
		f 4 1386 -1384 -1369 1387
		mu 0 4 753 751 739 741
		f 4 1388 -887 -1371 -1386
		mu 0 4 752 754 742 740
		f 4 1389 -1388 -1372 -886
		mu 0 4 755 753 741 743
		f 4 1390 -891 -1389 1391
		mu 0 4 756 757 754 752
		f 4 1392 1393 -1390 -890
		mu 0 4 758 759 753 755
		f 4 -1385 1394 1395 -1392
		mu 0 4 752 750 760 756
		f 4 -1387 -1394 1396 1397
		mu 0 4 751 753 759 761
		f 4 1398 -1395 -1381 1399
		mu 0 4 762 760 750 748
		f 4 1400 1401 -1383 -1398
		mu 0 4 761 763 749 751
		f 4 1402 -1400 -1377 1403
		mu 0 4 764 762 748 745
		f 4 1404 1405 -1379 -1402
		mu 0 4 763 765 746 749
		f 4 1406 -1404 -1373 -1088
		mu 0 4 766 764 745 744
		f 4 1407 -1091 -1375 -1406
		mu 0 4 765 767 747 746
		f 4 1408 -895 -1391 1409
		mu 0 4 768 769 757 756
		f 4 1410 1411 -1393 -894
		mu 0 4 770 771 759 758
		f 4 1412 -1410 -1396 1413
		mu 0 4 772 768 756 760
		f 4 1414 1415 -1397 -1412
		mu 0 4 771 773 761 759
		f 4 1416 -1414 -1399 1417
		mu 0 4 774 772 760 762
		f 4 1418 1419 -1401 -1416
		mu 0 4 773 775 763 761
		f 4 1420 -1418 -1403 1421
		mu 0 4 776 774 762 764
		f 4 1422 1423 -1405 -1420
		mu 0 4 775 777 765 763
		f 4 1424 -1422 -1407 -1072
		mu 0 4 778 776 764 766
		f 4 1425 -1074 -1408 -1424
		mu 0 4 777 779 767 765
		f 4 1426 1427 -1425 -1066
		mu 0 4 780 781 776 778
		f 4 1428 -1065 -1426 1429
		mu 0 4 782 783 779 777
		f 4 1430 1431 -1421 -1428
		mu 0 4 781 784 774 776
		f 4 1432 -1430 -1423 1433
		mu 0 4 785 782 777 775
		f 4 1434 1435 -1417 -1432
		mu 0 4 784 786 772 774
		f 4 1436 -1434 -1419 1437
		mu 0 4 787 785 775 773
		f 4 -1436 1438 1439 -1413
		mu 0 4 772 786 788 768
		f 4 -1438 -1415 1440 1441
		mu 0 4 787 773 771 789
		f 4 -1440 1442 -899 -1409
		mu 0 4 768 788 790 769
		f 4 -1441 -1411 -898 1443
		mu 0 4 789 771 770 791
		f 4 -1427 -1026 1444 1445
		mu 0 4 781 780 792 793
		f 4 -1429 1446 1447 -1058
		mu 0 4 783 782 794 795
		f 4 -1431 -1446 1448 1449
		mu 0 4 784 781 793 796
		f 4 -1433 1450 1451 -1447
		mu 0 4 782 785 797 794
		f 4 1452 1453 -1435 -1450
		mu 0 4 796 798 786 784
		f 4 1454 -1451 -1437 1455
		mu 0 4 799 797 785 787
		f 4 1456 1457 -1439 -1454
		mu 0 4 798 800 788 786
		f 4 1458 -1456 -1442 1459
		mu 0 4 801 799 787 789
		f 4 1460 -1179 -1443 -1458
		mu 0 4 800 802 790 788
		f 4 1461 -1460 -1444 -1178
		mu 0 4 803 801 789 791
		f 4 1462 -905 -1461 1463
		mu 0 4 804 805 802 800
		f 4 1464 1465 -1462 -902
		mu 0 4 806 807 801 803
		f 4 -1463 1466 1467 -909
		mu 0 4 805 804 808 809
		f 4 -1465 -908 1468 1469
		mu 0 4 807 806 810 811
		f 4 1470 -1464 -1457 1471
		mu 0 4 812 804 800 798
		f 4 1472 1473 -1459 -1466
		mu 0 4 807 813 799 801
		f 4 1474 -1472 -1453 1475
		mu 0 4 814 812 798 796
		f 4 1476 1477 -1455 -1474
		mu 0 4 813 815 797 799
		f 4 -1449 1478 1479 -1476
		mu 0 4 796 793 816 814
		f 4 -1452 -1478 1480 1481
		mu 0 4 794 797 815 817
		f 4 -1445 -1043 1482 -1479
		mu 0 4 793 792 818 816
		f 4 -1448 -1482 1483 -1029
		mu 0 4 795 794 817 819
		f 4 1484 -1467 -1471 1485
		mu 0 4 820 808 804 812
		f 4 1486 1487 -1473 -1470
		mu 0 4 811 821 813 807
		f 4 1488 -1486 -1475 1489
		mu 0 4 822 820 812 814
		f 4 1490 1491 -1477 -1488
		mu 0 4 821 823 815 813
		f 4 1492 -1490 -1480 1493
		mu 0 4 824 822 814 816
		f 4 1494 1495 -1481 -1492
		mu 0 4 823 825 817 815
		f 4 -1483 -1016 1496 -1494
		mu 0 4 816 818 826 824
		f 4 -1484 -1496 1497 -1018
		mu 0 4 819 817 825 827
		f 4 1498 -919 1499 1500
		mu 0 4 828 829 830 831
		f 4 1501 1502 1503 -1045
		mu 0 4 832 833 834 835
		f 4 -1499 1504 1505 -1031
		mu 0 4 829 828 836 837
		f 4 -1502 -917 1506 1507
		mu 0 4 833 832 838 839
		f 4 1508 -923 -1506 1509
		mu 0 4 840 841 837 836
		f 4 1510 1511 -1507 -921
		mu 0 4 842 843 839 838
		f 4 1512 -927 -1509 1513
		mu 0 4 844 845 841 840
		f 4 1514 1515 -1511 -926
		mu 0 4 846 847 843 842
		f 4 1516 -931 -1513 1517
		mu 0 4 848 849 845 844
		f 4 1518 1519 -1515 -930
		mu 0 4 850 851 847 846
		f 4 1520 1521 -933 -1517
		mu 0 4 848 852 853 849
		f 4 1522 -1519 -935 1523
		mu 0 4 854 851 850 855
		f 4 1524 1525 -937 -1522
		mu 0 4 852 856 857 853
		f 4 1526 -1524 -939 1527
		mu 0 4 858 854 855 859
		f 4 1528 -1011 -1526 1529
		mu 0 4 860 861 857 856
		f 4 1530 1531 -1528 -965
		mu 0 4 862 863 858 859
		f 4 -1529 1532 1533 -942
		mu 0 4 861 860 864 865
		f 4 -1531 -944 1534 1535
		mu 0 4 863 862 866 867
		f 4 -1534 1536 1537 -947
		mu 0 4 865 864 868 869
		f 4 -1535 -949 1538 1539
		mu 0 4 867 866 870 871
		f 4 1540 -1012 -951 -1538
		mu 0 4 868 826 872 869
		f 4 1541 -1539 -954 -1014
		mu 0 4 827 871 870 873
		f 4 -1541 1542 1543 -1497
		mu 0 4 826 868 874 824
		f 4 -1542 -1498 1544 1545
		mu 0 4 871 827 825 875
		f 4 1546 1547 -1543 -1537
		mu 0 4 864 876 874 868
		f 4 1548 -1540 -1546 1549
		mu 0 4 877 867 871 875
		f 4 1550 -1547 -1533 -1530
		mu 0 4 856 876 864 860
		f 4 1551 -1532 -1536 -1549
		mu 0 4 877 858 863 867
		f 4 -1548 1552 -1493 -1544
		mu 0 4 874 876 822 824
		f 4 -1550 -1545 -1495 1553
		mu 0 4 877 875 825 823
		f 4 1554 -1505 -1501 1555
		mu 0 4 878 836 828 831
		f 4 1556 1557 -1503 -1508
		mu 0 4 839 879 834 833
		f 4 1558 -1500 -913 -1468
		mu 0 4 808 831 830 809
		f 4 1559 -1469 -912 -1504
		mu 0 4 834 811 810 835
		f 4 -1555 1560 -1514 -1510
		mu 0 4 836 878 844 840
		f 4 -1557 -1512 -1516 1561
		mu 0 4 879 839 843 847
		f 4 1562 -1518 -1561 1563
		mu 0 4 880 848 844 878
		f 4 1564 1565 -1562 -1520
		mu 0 4 851 881 879 847
		f 4 1566 1567 -1521 -1563
		mu 0 4 880 882 852 848
		f 4 1568 -1565 -1523 1569
		mu 0 4 883 881 851 854
		f 4 1570 1571 -1525 -1568
		mu 0 4 882 884 856 852
		f 4 1572 -1570 -1527 1573
		mu 0 4 885 883 854 858
		f 4 -1551 -1572 1574 -1553
		mu 0 4 876 856 884 822
		f 4 -1552 -1554 1575 -1574
		mu 0 4 858 877 823 885
		f 4 -1556 -1559 1576 -1564
		mu 0 4 878 831 808 880
		f 4 -1558 -1566 1577 -1560
		mu 0 4 834 879 881 811
		f 4 -1575 -1571 1578 -1489
		mu 0 4 822 884 882 820
		f 4 -1576 -1491 1579 -1573
		mu 0 4 885 823 821 883
		f 4 -1579 -1567 -1577 -1485
		mu 0 4 820 882 880 808
		f 4 -1580 -1487 -1578 -1569
		mu 0 4 883 821 811 881;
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
createNode skinCluster -n "HAIR2_Hair2_skinCluster";
	rename -uid "127E573F-4AFE-EB54-9131-6BB4B638104C";
	setAttr -s 1149 ".wl";
	setAttr ".wl[0:499].w"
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
		1 2 1;
	setAttr ".wl[500:999].w"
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
		1 2 1;
	setAttr ".wl[1000:1148].w"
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
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1;
	setAttr -s 8 ".pm";
	setAttr ".pm[0]" -type "matrix" 4.1394725804368488e-15 8.4424210771371465e-16 1 -0
		 0.98897830023828648 0.14806053376166736 -4.2245129778242103e-15 0 -0.14806053376166725 0.9889783002382867 -1.6161678164216274e-16 -0
		 -148.30032623874487 -24.253321067851907 4.7006077711868901e-13 1;
	setAttr ".pm[1]" -type "matrix" 4.2188474935755949e-15 2.2204460492503042e-16 1 -0
		 0.99999999999999989 -2.2204460492503224e-16 -4.2245129778242103e-15 0 3.6082248300317519e-16 1.0000000000000002 -1.6161678164216279e-16 -0
		 -171.52942360996391 1.1561597937942831 4.7867992657429545e-13 1;
	setAttr ".pm[2]" -type "matrix" 5.7209956624226398e-16 -4.1857711436401781e-15 1 -0
		 0.083156362184657676 -0.99653651183898595 -4.2245129778242119e-15 0 0.99653651183898628 0.083156362184657565 -1.6161678164216269e-16 -0
		 -13.89159578465104 180.37876846511426 4.784790912078398e-13 1;
	setAttr ".pm[3]" -type "matrix" 5.7209956624226398e-16 -4.1857711436401781e-15 1 -0
		 0.083156362184657676 -0.99653651183898595 -4.2245129778242119e-15 0 0.99653651183898628 0.083156362184657565 -1.6161678164216269e-16 -0
		 -20.460757795797583 180.37876846511426 4.8129839140368357e-13 1;
	setAttr ".pm[4]" -type "matrix" 5.7209956624226388e-16 -4.1857711436401781e-15 1.0000000000000002 -0
		 0.083156362184657662 -0.99653651183898595 -4.2245129778242127e-15 0 0.99653651183898606 0.083156362184657565 -1.6161678164216274e-16 -0
		 -21.899669949041602 187.50336410720416 3.3178648352627782 1;
	setAttr ".pm[5]" -type "matrix" -5.7209956624226428e-16 4.1857711436401757e-15 1 -0
		 -0.083156362184657759 0.99653651183898551 -4.2245129778242103e-15 0 -0.99653651183898584 -0.083156362184657648 -1.6161678164216274e-16 -0
		 21.899663392530691 -187.50332357604557 -3.3178600668902378 1;
	setAttr ".pm[6]" -type "matrix" -0.93630430340634108 2.095463154436867e-16 -0.35118976554388442 0
		 -0.35118976554388465 -7.0006141088902486e-15 0.93630430340633986 0 -2.3537783537437769e-15 1.0000000000000004 6.7355880370082496e-15 -0
		 49.054744708105169 0.8754282149775825 -156.72931543080639 1;
	setAttr ".pm[7]" -type "matrix" -0.93630430340634019 -7.1226571384578203e-16 -0.35118976554388492 -0
		 0.35118976554388465 4.3636420160050235e-15 -0.93630430340633963 -0 2.2209325658213319e-15 -1.0000000000000007 -3.9989029470935057e-15 -0
		 -49.054799153832541 -0.87542801124573844 156.72945210203585 1;
	setAttr ".gm" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1;
	setAttr -s 8 ".ma";
	setAttr -s 8 ".dpf[0:7]"  4 4 4 4 4 4 4 4;
	setAttr -s 8 ".lw";
	setAttr -s 8 ".lw";
	setAttr ".mi" 5;
	setAttr ".ucm" yes;
	setAttr -s 8 ".ifcl";
	setAttr -s 8 ".ifcl";
createNode skinCluster -n "HAIR2_povjazka_Hair2_skinCluster";
	rename -uid "E0D590C9-4318-D673-36DD-1F9307578CD9";
	setAttr -s 360 ".wl";
	setAttr ".wl[0:359].w"
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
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
	setAttr -s 5 ".pm";
	setAttr ".pm[0]" -type "matrix" 4.2188474935755949e-15 2.2204460492503042e-16 1 -0
		 0.99999999999999989 -2.2204460492503224e-16 -4.2245129778242103e-15 0 3.6082248300317519e-16 1.0000000000000002 -1.6161678164216279e-16 -0
		 -171.52942360996391 1.1561597937942831 4.7867992657429545e-13 1;
	setAttr ".pm[1]" -type "matrix" 5.7209956624226398e-16 -4.1857711436401781e-15 1 -0
		 0.083156362184657676 -0.99653651183898595 -4.2245129778242119e-15 0 0.99653651183898628 0.083156362184657565 -1.6161678164216269e-16 -0
		 -13.89159578465104 180.37876846511426 4.784790912078398e-13 1;
	setAttr ".pm[2]" -type "matrix" 5.7209956624226398e-16 -4.1857711436401781e-15 1 -0
		 0.083156362184657676 -0.99653651183898595 -4.2245129778242119e-15 0 0.99653651183898628 0.083156362184657565 -1.6161678164216269e-16 -0
		 -20.460757795797583 180.37876846511426 4.8129839140368357e-13 1;
	setAttr ".pm[3]" -type "matrix" 5.7209956624226388e-16 -4.1857711436401781e-15 1.0000000000000002 -0
		 0.083156362184657662 -0.99653651183898595 -4.2245129778242127e-15 0 0.99653651183898606 0.083156362184657565 -1.6161678164216274e-16 -0
		 -21.899669949041602 187.50336410720416 3.3178648352627782 1;
	setAttr ".pm[4]" -type "matrix" -5.7209956624226428e-16 4.1857711436401757e-15 1 -0
		 -0.083156362184657759 0.99653651183898551 -4.2245129778242103e-15 0 -0.99653651183898584 -0.083156362184657648 -1.6161678164216274e-16 -0
		 21.899663392530691 -187.50332357604557 -3.3178600668902378 1;
	setAttr ".gm" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1;
	setAttr -s 5 ".ma";
	setAttr -s 5 ".dpf[0:4]"  4 4 4 4 4;
	setAttr -s 5 ".lw";
	setAttr -s 5 ".lw";
	setAttr ".mi" 5;
	setAttr ".ucm" yes;
	setAttr -s 5 ".ifcl";
	setAttr -s 5 ".ifcl";
createNode skinCluster -n "HAIR2_Usy2_skinCluster";
	rename -uid "76E7672C-457E-3F67-B9E7-E5AD7A10E1E2";
	setAttr -s 212 ".wl";
	setAttr ".wl[0:211].w"
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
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
	setAttr -s 5 ".pm";
	setAttr ".pm[0]" -type "matrix" 4.2188474935755949e-15 2.2204460492503042e-16 1 -0
		 0.99999999999999989 -2.2204460492503224e-16 -4.2245129778242103e-15 0 3.6082248300317519e-16 1.0000000000000002 -1.6161678164216279e-16 -0
		 -171.52942360996391 1.1561597937942831 4.7867992657429545e-13 1;
	setAttr ".pm[1]" -type "matrix" 5.7209956624226398e-16 -4.1857711436401781e-15 1 -0
		 0.083156362184657676 -0.99653651183898595 -4.2245129778242119e-15 0 0.99653651183898628 0.083156362184657565 -1.6161678164216269e-16 -0
		 -13.89159578465104 180.37876846511426 4.784790912078398e-13 1;
	setAttr ".pm[2]" -type "matrix" 5.7209956624226398e-16 -4.1857711436401781e-15 1 -0
		 0.083156362184657676 -0.99653651183898595 -4.2245129778242119e-15 0 0.99653651183898628 0.083156362184657565 -1.6161678164216269e-16 -0
		 -20.460757795797583 180.37876846511426 4.8129839140368357e-13 1;
	setAttr ".pm[3]" -type "matrix" 5.7209956624226388e-16 -4.1857711436401781e-15 1.0000000000000002 -0
		 0.083156362184657662 -0.99653651183898595 -4.2245129778242127e-15 0 0.99653651183898606 0.083156362184657565 -1.6161678164216274e-16 -0
		 -21.899669949041602 187.50336410720416 3.3178648352627782 1;
	setAttr ".pm[4]" -type "matrix" -5.7209956624226428e-16 4.1857711436401757e-15 1 -0
		 -0.083156362184657759 0.99653651183898551 -4.2245129778242103e-15 0 -0.99653651183898584 -0.083156362184657648 -1.6161678164216274e-16 -0
		 21.899663392530691 -187.50332357604557 -3.3178600668902378 1;
	setAttr ".gm" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1;
	setAttr -s 5 ".ma";
	setAttr -s 5 ".dpf[0:4]"  4 4 4 4 4;
	setAttr -s 5 ".lw";
	setAttr -s 5 ".lw";
	setAttr ".mi" 5;
	setAttr ".ucm" yes;
	setAttr -s 5 ".ifcl";
	setAttr -s 5 ".ifcl";
createNode skinCluster -n "HAIR2_Boroda2_skinCluster";
	rename -uid "65400861-4D09-369C-2D32-BCB5E2F3ED36";
	setAttr -s 792 ".wl";
	setAttr ".wl[0:499].w"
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
		1 2 1;
	setAttr ".wl[500:791].w"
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
		1 2 1
		1 2 1
		1 2 1
		1 2 1;
	setAttr -s 6 ".pm";
	setAttr ".pm[0]" -type "matrix" 4.1394725804368488e-15 8.4424210771371465e-16 1 -0
		 0.98897830023828648 0.14806053376166736 -4.2245129778242103e-15 0 -0.14806053376166725 0.9889783002382867 -1.6161678164216274e-16 -0
		 -148.30032623874487 -24.253321067851907 4.7006077711868901e-13 1;
	setAttr ".pm[1]" -type "matrix" 4.2188474935755949e-15 2.2204460492503042e-16 1 -0
		 0.99999999999999989 -2.2204460492503224e-16 -4.2245129778242103e-15 0 3.6082248300317519e-16 1.0000000000000002 -1.6161678164216279e-16 -0
		 -171.52942360996391 1.1561597937942831 4.7867992657429545e-13 1;
	setAttr ".pm[2]" -type "matrix" 5.7209956624226398e-16 -4.1857711436401781e-15 1 -0
		 0.083156362184657676 -0.99653651183898595 -4.2245129778242119e-15 0 0.99653651183898628 0.083156362184657565 -1.6161678164216269e-16 -0
		 -13.89159578465104 180.37876846511426 4.784790912078398e-13 1;
	setAttr ".pm[3]" -type "matrix" 5.7209956624226398e-16 -4.1857711436401781e-15 1 -0
		 0.083156362184657676 -0.99653651183898595 -4.2245129778242119e-15 0 0.99653651183898628 0.083156362184657565 -1.6161678164216269e-16 -0
		 -20.460757795797583 180.37876846511426 4.8129839140368357e-13 1;
	setAttr ".pm[4]" -type "matrix" 5.7209956624226388e-16 -4.1857711436401781e-15 1.0000000000000002 -0
		 0.083156362184657662 -0.99653651183898595 -4.2245129778242127e-15 0 0.99653651183898606 0.083156362184657565 -1.6161678164216274e-16 -0
		 -21.899669949041602 187.50336410720416 3.3178648352627782 1;
	setAttr ".pm[5]" -type "matrix" -5.7209956624226428e-16 4.1857711436401757e-15 1 -0
		 -0.083156362184657759 0.99653651183898551 -4.2245129778242103e-15 0 -0.99653651183898584 -0.083156362184657648 -1.6161678164216274e-16 -0
		 21.899663392530691 -187.50332357604557 -3.3178600668902378 1;
	setAttr ".gm" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1;
	setAttr -s 6 ".ma";
	setAttr -s 6 ".dpf[0:5]"  4 4 4 4 4 4;
	setAttr -s 6 ".lw";
	setAttr -s 6 ".lw";
	setAttr ".mi" 5;
	setAttr ".ucm" yes;
	setAttr -s 6 ".ifcl";
	setAttr -s 6 ".ifcl";
createNode phong -n "skeldarTexture_PlayerMale_Hair2";
	rename -uid "0B878CC4-4451-8D43-F2F1-648A148535E1";
	addAttr -ci true -sn "skeldarTexture" -ln "skeldarTexture" -dt "string";
	setAttr ".dc" 1;
	setAttr ".sc" -type "float3" 0.2 0.2 0.2 ;
	setAttr ".rfl" 0;
	setAttr ".skeldarTexture" -type "string" "PlayerMale/PlayerMale_Hair2_Color.jpg";
createNode file -n "PlayerMale_Hair2_color";
	rename -uid "B443C08B-4A28-8789-92D1-2C8D014E8E4F";
	addAttr -ci true -sn "skeldarAssetImage" -ln "skeldarAssetImage" -dt "string";
	setAttr ".ftn" -type "string" "PlayerMale/PlayerMale_Hair2_Color.jpg";
	setAttr ".cs" -type "string" "sRGB";
	setAttr ".ifr" yes;
	setAttr ".skeldarAssetImage" -type "string" "PlayerMale/PlayerMale_Hair2_Color.jpg";
createNode place2dTexture -n "PlayerMale_Hair2_color_place2d";
	rename -uid "95BAD668-4DDF-6EB8-57F8-98A341B8599F";
createNode shadingEngine -n "skeldarTexture_PlayerMale_Hair2SG";
	rename -uid "C4FFBD4E-463D-7FB8-AD00-07948BE8DE5D";
	setAttr ".ihi" 0;
	setAttr -s 4 ".dsm";
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo1";
	rename -uid "606C49F3-4E78-9D78-D88F-6995EBC9E4C5";
createNode dagPose -n "bindPose1";
	rename -uid "ADC945A2-4894-3A2B-1A7F-FA923D82574F";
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
connectAttr "HAIR2_Hair2_skinCluster.og[0]" "HAIR2_Hair2Shape.i";
connectAttr "HAIR2_povjazka_Hair2_skinCluster.og[0]" "HAIR2_povjazka_Hair2Shape.i"
		;
connectAttr "HAIR2_Usy2_skinCluster.og[0]" "HAIR2_Usy2Shape.i";
connectAttr "HAIR2_Boroda2_skinCluster.og[0]" "HAIR2_Boroda2Shape.i";
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "skeldarTexture_PlayerMale_Hair2SG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "skeldarTexture_PlayerMale_Hair2SG.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "HAIR2_Hair2ShapeOrig.w" "HAIR2_Hair2_skinCluster.ip[0].ig";
connectAttr "HAIR2_Hair2ShapeOrig.o" "HAIR2_Hair2_skinCluster.orggeom[0]";
connectAttr "Spine4.wm" "HAIR2_Hair2_skinCluster.ma[0]";
connectAttr "Neck.wm" "HAIR2_Hair2_skinCluster.ma[1]";
connectAttr "Head.wm" "HAIR2_Hair2_skinCluster.ma[2]";
connectAttr "Jaw.wm" "HAIR2_Hair2_skinCluster.ma[3]";
connectAttr "Right_Eye.wm" "HAIR2_Hair2_skinCluster.ma[4]";
connectAttr "Left_Eye.wm" "HAIR2_Hair2_skinCluster.ma[5]";
connectAttr "Right_Shoulder.wm" "HAIR2_Hair2_skinCluster.ma[6]";
connectAttr "Left_Shoulder.wm" "HAIR2_Hair2_skinCluster.ma[7]";
connectAttr "Spine4.liw" "HAIR2_Hair2_skinCluster.lw[0]";
connectAttr "Neck.liw" "HAIR2_Hair2_skinCluster.lw[1]";
connectAttr "Head.liw" "HAIR2_Hair2_skinCluster.lw[2]";
connectAttr "Jaw.liw" "HAIR2_Hair2_skinCluster.lw[3]";
connectAttr "Right_Eye.liw" "HAIR2_Hair2_skinCluster.lw[4]";
connectAttr "Left_Eye.liw" "HAIR2_Hair2_skinCluster.lw[5]";
connectAttr "Right_Shoulder.liw" "HAIR2_Hair2_skinCluster.lw[6]";
connectAttr "Left_Shoulder.liw" "HAIR2_Hair2_skinCluster.lw[7]";
connectAttr "Spine4.obcc" "HAIR2_Hair2_skinCluster.ifcl[0]";
connectAttr "Neck.obcc" "HAIR2_Hair2_skinCluster.ifcl[1]";
connectAttr "Head.obcc" "HAIR2_Hair2_skinCluster.ifcl[2]";
connectAttr "Jaw.obcc" "HAIR2_Hair2_skinCluster.ifcl[3]";
connectAttr "Right_Eye.obcc" "HAIR2_Hair2_skinCluster.ifcl[4]";
connectAttr "Left_Eye.obcc" "HAIR2_Hair2_skinCluster.ifcl[5]";
connectAttr "Right_Shoulder.obcc" "HAIR2_Hair2_skinCluster.ifcl[6]";
connectAttr "Left_Shoulder.obcc" "HAIR2_Hair2_skinCluster.ifcl[7]";
connectAttr "bindPose1.msg" "HAIR2_Hair2_skinCluster.bp";
connectAttr "HAIR2_povjazka_Hair2ShapeOrig.w" "HAIR2_povjazka_Hair2_skinCluster.ip[0].ig"
		;
connectAttr "HAIR2_povjazka_Hair2ShapeOrig.o" "HAIR2_povjazka_Hair2_skinCluster.orggeom[0]"
		;
connectAttr "Neck.wm" "HAIR2_povjazka_Hair2_skinCluster.ma[0]";
connectAttr "Head.wm" "HAIR2_povjazka_Hair2_skinCluster.ma[1]";
connectAttr "Jaw.wm" "HAIR2_povjazka_Hair2_skinCluster.ma[2]";
connectAttr "Right_Eye.wm" "HAIR2_povjazka_Hair2_skinCluster.ma[3]";
connectAttr "Left_Eye.wm" "HAIR2_povjazka_Hair2_skinCluster.ma[4]";
connectAttr "Neck.liw" "HAIR2_povjazka_Hair2_skinCluster.lw[0]";
connectAttr "Head.liw" "HAIR2_povjazka_Hair2_skinCluster.lw[1]";
connectAttr "Jaw.liw" "HAIR2_povjazka_Hair2_skinCluster.lw[2]";
connectAttr "Right_Eye.liw" "HAIR2_povjazka_Hair2_skinCluster.lw[3]";
connectAttr "Left_Eye.liw" "HAIR2_povjazka_Hair2_skinCluster.lw[4]";
connectAttr "Neck.obcc" "HAIR2_povjazka_Hair2_skinCluster.ifcl[0]";
connectAttr "Head.obcc" "HAIR2_povjazka_Hair2_skinCluster.ifcl[1]";
connectAttr "Jaw.obcc" "HAIR2_povjazka_Hair2_skinCluster.ifcl[2]";
connectAttr "Right_Eye.obcc" "HAIR2_povjazka_Hair2_skinCluster.ifcl[3]";
connectAttr "Left_Eye.obcc" "HAIR2_povjazka_Hair2_skinCluster.ifcl[4]";
connectAttr "bindPose1.msg" "HAIR2_povjazka_Hair2_skinCluster.bp";
connectAttr "HAIR2_Usy2ShapeOrig.w" "HAIR2_Usy2_skinCluster.ip[0].ig";
connectAttr "HAIR2_Usy2ShapeOrig.o" "HAIR2_Usy2_skinCluster.orggeom[0]";
connectAttr "Neck.wm" "HAIR2_Usy2_skinCluster.ma[0]";
connectAttr "Head.wm" "HAIR2_Usy2_skinCluster.ma[1]";
connectAttr "Jaw.wm" "HAIR2_Usy2_skinCluster.ma[2]";
connectAttr "Right_Eye.wm" "HAIR2_Usy2_skinCluster.ma[3]";
connectAttr "Left_Eye.wm" "HAIR2_Usy2_skinCluster.ma[4]";
connectAttr "Neck.liw" "HAIR2_Usy2_skinCluster.lw[0]";
connectAttr "Head.liw" "HAIR2_Usy2_skinCluster.lw[1]";
connectAttr "Jaw.liw" "HAIR2_Usy2_skinCluster.lw[2]";
connectAttr "Right_Eye.liw" "HAIR2_Usy2_skinCluster.lw[3]";
connectAttr "Left_Eye.liw" "HAIR2_Usy2_skinCluster.lw[4]";
connectAttr "Neck.obcc" "HAIR2_Usy2_skinCluster.ifcl[0]";
connectAttr "Head.obcc" "HAIR2_Usy2_skinCluster.ifcl[1]";
connectAttr "Jaw.obcc" "HAIR2_Usy2_skinCluster.ifcl[2]";
connectAttr "Right_Eye.obcc" "HAIR2_Usy2_skinCluster.ifcl[3]";
connectAttr "Left_Eye.obcc" "HAIR2_Usy2_skinCluster.ifcl[4]";
connectAttr "bindPose1.msg" "HAIR2_Usy2_skinCluster.bp";
connectAttr "HAIR2_Boroda2ShapeOrig.w" "HAIR2_Boroda2_skinCluster.ip[0].ig";
connectAttr "HAIR2_Boroda2ShapeOrig.o" "HAIR2_Boroda2_skinCluster.orggeom[0]";
connectAttr "Spine4.wm" "HAIR2_Boroda2_skinCluster.ma[0]";
connectAttr "Neck.wm" "HAIR2_Boroda2_skinCluster.ma[1]";
connectAttr "Head.wm" "HAIR2_Boroda2_skinCluster.ma[2]";
connectAttr "Jaw.wm" "HAIR2_Boroda2_skinCluster.ma[3]";
connectAttr "Right_Eye.wm" "HAIR2_Boroda2_skinCluster.ma[4]";
connectAttr "Left_Eye.wm" "HAIR2_Boroda2_skinCluster.ma[5]";
connectAttr "Spine4.liw" "HAIR2_Boroda2_skinCluster.lw[0]";
connectAttr "Neck.liw" "HAIR2_Boroda2_skinCluster.lw[1]";
connectAttr "Head.liw" "HAIR2_Boroda2_skinCluster.lw[2]";
connectAttr "Jaw.liw" "HAIR2_Boroda2_skinCluster.lw[3]";
connectAttr "Right_Eye.liw" "HAIR2_Boroda2_skinCluster.lw[4]";
connectAttr "Left_Eye.liw" "HAIR2_Boroda2_skinCluster.lw[5]";
connectAttr "Spine4.obcc" "HAIR2_Boroda2_skinCluster.ifcl[0]";
connectAttr "Neck.obcc" "HAIR2_Boroda2_skinCluster.ifcl[1]";
connectAttr "Head.obcc" "HAIR2_Boroda2_skinCluster.ifcl[2]";
connectAttr "Jaw.obcc" "HAIR2_Boroda2_skinCluster.ifcl[3]";
connectAttr "Right_Eye.obcc" "HAIR2_Boroda2_skinCluster.ifcl[4]";
connectAttr "Left_Eye.obcc" "HAIR2_Boroda2_skinCluster.ifcl[5]";
connectAttr "bindPose1.msg" "HAIR2_Boroda2_skinCluster.bp";
connectAttr "PlayerMale_Hair2_color.oc" "skeldarTexture_PlayerMale_Hair2.c";
connectAttr ":defaultColorMgtGlobals.cme" "PlayerMale_Hair2_color.cme";
connectAttr ":defaultColorMgtGlobals.cfe" "PlayerMale_Hair2_color.cmcf";
connectAttr ":defaultColorMgtGlobals.cfp" "PlayerMale_Hair2_color.cmcp";
connectAttr ":defaultColorMgtGlobals.wsn" "PlayerMale_Hair2_color.ws";
connectAttr "PlayerMale_Hair2_color_place2d.c" "PlayerMale_Hair2_color.c";
connectAttr "PlayerMale_Hair2_color_place2d.tf" "PlayerMale_Hair2_color.tf";
connectAttr "PlayerMale_Hair2_color_place2d.rf" "PlayerMale_Hair2_color.rf";
connectAttr "PlayerMale_Hair2_color_place2d.mu" "PlayerMale_Hair2_color.mu";
connectAttr "PlayerMale_Hair2_color_place2d.mv" "PlayerMale_Hair2_color.mv";
connectAttr "PlayerMale_Hair2_color_place2d.s" "PlayerMale_Hair2_color.s";
connectAttr "PlayerMale_Hair2_color_place2d.wu" "PlayerMale_Hair2_color.wu";
connectAttr "PlayerMale_Hair2_color_place2d.wv" "PlayerMale_Hair2_color.wv";
connectAttr "PlayerMale_Hair2_color_place2d.re" "PlayerMale_Hair2_color.re";
connectAttr "PlayerMale_Hair2_color_place2d.of" "PlayerMale_Hair2_color.of";
connectAttr "PlayerMale_Hair2_color_place2d.r" "PlayerMale_Hair2_color.ro";
connectAttr "PlayerMale_Hair2_color_place2d.n" "PlayerMale_Hair2_color.n";
connectAttr "PlayerMale_Hair2_color_place2d.vt1" "PlayerMale_Hair2_color.vt1";
connectAttr "PlayerMale_Hair2_color_place2d.vt2" "PlayerMale_Hair2_color.vt2";
connectAttr "PlayerMale_Hair2_color_place2d.vt3" "PlayerMale_Hair2_color.vt3";
connectAttr "PlayerMale_Hair2_color_place2d.vc1" "PlayerMale_Hair2_color.vc1";
connectAttr "PlayerMale_Hair2_color_place2d.o" "PlayerMale_Hair2_color.uv";
connectAttr "PlayerMale_Hair2_color_place2d.ofs" "PlayerMale_Hair2_color.fs";
connectAttr "skeldarTexture_PlayerMale_Hair2.oc" "skeldarTexture_PlayerMale_Hair2SG.ss"
		;
connectAttr "HAIR2_Hair2Shape.iog" "skeldarTexture_PlayerMale_Hair2SG.dsm" -na;
connectAttr "HAIR2_povjazka_Hair2Shape.iog" "skeldarTexture_PlayerMale_Hair2SG.dsm"
		 -na;
connectAttr "HAIR2_Usy2Shape.iog" "skeldarTexture_PlayerMale_Hair2SG.dsm" -na;
connectAttr "HAIR2_Boroda2Shape.iog" "skeldarTexture_PlayerMale_Hair2SG.dsm" -na
		;
connectAttr "skeldarTexture_PlayerMale_Hair2SG.msg" "materialInfo1.sg";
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
connectAttr "skeldarTexture_PlayerMale_Hair2SG.pa" ":renderPartition.st" -na;
connectAttr "skeldarTexture_PlayerMale_Hair2.msg" ":defaultShaderList1.s" -na;
connectAttr "PlayerMale_Hair2_color_place2d.msg" ":defaultRenderUtilityList1.u" 
		-na;
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
connectAttr "PlayerMale_Hair2_color.msg" ":defaultTextureList1.tx" -na;
dataStructure -fmt "raw" -as "name=externalContentTable:string=node:string=key:string=upath:uint32=upathcrc:string=rpath:string=roles";
applyMetadata -fmt "raw" -v "channel\nname externalContentTable\nstream\nname v1.0\nindexType numeric\nstructure externalContentTable\n0\n\"PlayerMale_Hair2_color\" \"fileTextureName\" \"PlayerMale/PlayerMale_Hair2_Color.jpg\" 89786584 \"\" \"sourceImages\"\nendStream\nendChannel\nendAssociations\n" 
		-scn;
// End of PlayerMale_Hair2.ma
