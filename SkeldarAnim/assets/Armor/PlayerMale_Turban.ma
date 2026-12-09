//Maya ASCII 2027 scene
//Name: PlayerMale_Turban.ma
//Last modified: Wed, Dec 09, 2026 02:55:19 PM
//Codeset: 1252
requires maya "2027";
currentUnit -l centimeter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2027";
fileInfo "version" "2027";
fileInfo "cutIdentifier" "202607171511-52c21617ee";
fileInfo "osv" "Windows 11 Pro v2009 (Build: 26300)";
fileInfo "UUID" "06C455DD-459F-E096-7FFC-B4A558084F82";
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
createNode transform -n "PlayerMale_Turban";
	rename -uid "96452F90-484F-26F8-87E4-03BAFFAC9492";
createNode transform -n "DETALES_Turban_DETALES" -p "PlayerMale_Turban";
	rename -uid "96C6EB9E-41F7-7EFF-D7F7-09A1E4658CE4";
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
createNode mesh -n "DETALES_Turban_DETALESShape" -p "DETALES_Turban_DETALES";
	rename -uid "051D66F1-4385-5ADC-3B56-428A253A9FA8";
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
createNode mesh -n "DETALES_Turban_DETALESShapeOrig" -p "DETALES_Turban_DETALES";
	rename -uid "951B88E0-469F-C18D-FCBD-7CA40EE37A91";
	setAttr -k off ".v";
	setAttr ".io" yes;
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 1350 ".uvst[0].uvsp";
	setAttr ".uvst[0].uvsp[0:249]" -type "float2" 0.063528322 0.60358518 0.070292979
		 0.60323697 0.069847278 0.58653039 0.063054137 0.58829486 0.064684354 0.62380701 0.071108222
		 0.62347275 0.064718455 0.64553016 0.070981309 0.64534688 0.064562306 0.66857851 0.070737295
		 0.66823959 0.06445618 0.69038343 0.070339337 0.69001269 0.064220905 0.70993662 0.069825038
		 0.7096107 0.06399148 0.72942913 0.069282047 0.72866315 0.064729132 0.74597812 0.069666758
		 0.74507207 0.065526262 0.75731027 0.070705995 0.7567367 0.071410023 0.76591855 0.06608098
		 0.76687896 0.066228099 0.77471209 0.071502924 0.7735917 0.067454979 0.78334093 0.072299771
		 0.78268355 0.069595084 0.79304713 0.074036174 0.792723 0.071459591 0.80144238 0.075385801
		 0.80115902 0.09046527 0.58335942 0.078392595 0.5843268 0.078752846 0.60281217 0.089845113
		 0.60307437 0.079164475 0.62307179 0.08946307 0.62309653 0.078897186 0.64517695 0.089143068
		 0.64501375 0.078699589 0.66789138 0.088781968 0.66793329 0.077927813 0.68964797 0.087985724
		 0.68948728 0.077205047 0.70927602 0.087418117 0.70909393 0.076209091 0.72782212 0.086159803
		 0.72737378 0.075980783 0.7441811 0.085729428 0.74261498 0.077057764 0.75642163 0.085653342
		 0.75510132 0.085666619 0.76407361 0.077955186 0.7646305 0.078210846 0.77202111 0.085051298
		 0.77129143 0.078525111 0.78159779 0.08455614 0.78136331 0.079682589 0.79221427 0.085083179
		 0.79197264 0.080032423 0.80091178 0.084906794 0.80122536 0.10035282 0.58365625 0.098818786
		 0.60362184 0.097898386 0.62332058 0.096776627 0.64490658 0.096151851 0.66802084 0.095114581
		 0.6899451 0.094833903 0.70927441 0.094764933 0.7274859 0.09402559 0.74297863 0.093710966
		 0.75603783 0.093727432 0.76449329 0.093290932 0.77120322 0.092279151 0.78129059 0.091673397
		 0.79208416 0.090484679 0.80139697 0.11083613 0.58529872 0.10857654 0.60417491 0.10634681
		 0.62418717 0.10492458 0.64519882 0.10398578 0.66837782 0.10361477 0.69048518 0.10389725
		 0.70958149 0.10361359 0.72845012 0.10230887 0.74466044 0.10153308 0.75794035 0.10111224
		 0.76512307 0.10114112 0.77183181 0.099984922 0.78270018 0.097887732 0.7933948 0.095796637
		 0.80192369 0.1211823 0.58810121 0.11991603 0.60533071 0.11812162 0.6252839 0.11629915
		 0.64626187 0.11520854 0.6691274 0.11429577 0.69111902 0.11424319 0.71028507 0.11331958
		 0.72958034 0.11146405 0.74711543 0.10905798 0.75910264 0.10851722 0.76665688 0.10717558
		 0.77336454 0.10555578 0.78352249 0.10289397 0.79443687 0.099280082 0.80279201 0.063528322
		 0.60358518 0.063054137 0.58829486 0.069847278 0.58653039 0.070292979 0.60323697 0.071108222
		 0.62347275 0.064684354 0.62380701 0.070981309 0.64534688 0.064718455 0.64553016 0.070737295
		 0.66823959 0.064562306 0.66857851 0.070339337 0.69001269 0.06445618 0.69038343 0.064220905
		 0.70993662 0.069825038 0.7096107 0.069282047 0.72866315 0.06399148 0.72942913 0.069666758
		 0.74507207 0.064729132 0.74597812 0.070705995 0.7567367 0.065526262 0.75731027 0.071410023
		 0.76591855 0.071502924 0.7735917 0.066228099 0.77471209 0.06608098 0.76687896 0.072299771
		 0.78268355 0.067454979 0.78334093 0.074036174 0.792723 0.069595084 0.79304713 0.071459591
		 0.80144238 0.075385801 0.80115902 0.09046527 0.58335942 0.089845113 0.60307437 0.078752846
		 0.60281217 0.078392595 0.5843268 0.08946307 0.62309653 0.079164475 0.62307179 0.089143068
		 0.64501375 0.078897186 0.64517695 0.088781968 0.66793329 0.078699589 0.66789138 0.087985724
		 0.68948728 0.077927813 0.68964797 0.087418117 0.70909393 0.077205047 0.70927602 0.086159803
		 0.72737378 0.076209091 0.72782212 0.085729428 0.74261498 0.075980783 0.7441811 0.085653342
		 0.75510132 0.077057764 0.75642163 0.085666619 0.76407361 0.077955186 0.7646305 0.085051298
		 0.77129143 0.078210846 0.77202111 0.08455614 0.78136331 0.078525111 0.78159779 0.085083179
		 0.79197264 0.079682589 0.79221427 0.080032423 0.80091178 0.084906794 0.80122536 0.10035282
		 0.58365625 0.098818786 0.60362184 0.097898386 0.62332058 0.096776627 0.64490658 0.096151851
		 0.66802084 0.095114581 0.6899451 0.094833903 0.70927441 0.094764933 0.7274859 0.09402559
		 0.74297863 0.093710966 0.75603783 0.093727432 0.76449329 0.093290932 0.77120322 0.092279151
		 0.78129059 0.091673397 0.79208416 0.090484679 0.80139697 0.11083613 0.58529872 0.10857654
		 0.60417491 0.10634681 0.62418717 0.10492458 0.64519882 0.10398578 0.66837782 0.10361477
		 0.69048518 0.10389725 0.70958149 0.10361359 0.72845012 0.10230887 0.74466044 0.10153308
		 0.75794035 0.10111224 0.76512307 0.10114112 0.77183181 0.099984922 0.78270018 0.097887732
		 0.7933948 0.095796637 0.80192369 0.1211823 0.58810121 0.11991603 0.60533071 0.11812162
		 0.6252839 0.11629915 0.64626187 0.11520854 0.6691274 0.11429577 0.69111902 0.11424319
		 0.71028507 0.11331958 0.72958034 0.11146405 0.74711543 0.10905798 0.75910264 0.10851722
		 0.76665688 0.10717558 0.77336454 0.10555578 0.78352249 0.10289397 0.79443687 0.099280082
		 0.80279201 0.9333722 0.3074733 0.92943734 0.3074733 0.92943734 0.29036057 0.93337196
		 0.29036081 0.52242517 0.8424921 0.52242517 0.84692836 0.50672507 0.84692836 0.50672507
		 0.8424921 0.93337196 0.33030474 0.92943734 0.33030474 0.93337232 0.35494506 0.92943758
		 0.35494506 0.93337232 0.38129985 0.92943758 0.38129985 0.93337232 0.40640271 0.92943758
		 0.40640271 0.93337208 0.4285661 0.92943758 0.4285661 0.9333722 0.44996011 0.92943734
		 0.44996011 0.9333722 0.46731389 0.92943734 0.46731389 0.9333722 0.47809041 0.92943746
		 0.47809041 0.9333722 0.49269134 0.9294374 0.49269134 0.92943746 0.48551136 0.9333722
		 0.48551136 0.9333722 0.50114113 0.92943728 0.50114089 0.9333722 0.5114432 0.92943746
		 0.5114432 0.9333722 0.52071506 0.92943722 0.52071482 0.92025316 0.44193432 0.92502046
		 0.44193432 0.92502046 0.44911855 0.92025316 0.44911855 0.48919976 0.8424921 0.48919976
		 0.84692836;
	setAttr ".uvst[0].uvsp[250:499]" 0.47258544 0.84692836 0.47258544 0.8424921
		 0.92025316 0.42371303 0.92502046 0.42371303 0.92502046 0.43330449 0.9202528 0.43330449
		 0.45443428 0.84692872 0.45443428 0.8424921 0.9202528 0.41272911 0.92502046 0.41272911
		 0.43642652 0.84692872 0.43642652 0.84249222 0.9202528 0.40223137 0.92502046 0.40223101
		 0.81663835 0.99475813 0.81663835 0.98791409 0.83067977 0.98791409 0.83067977 0.99475813
		 0.41644347 0.84692872 0.41644347 0.8424921 0.8471607 0.98791456 0.8471607 0.99475813
		 0.86469352 0.98791456 0.86469352 0.99475813 0.88390875 0.98791409 0.88390875 0.99475813
		 0.90233994 0.98791385 0.90233994 0.99475789 0.91803873 0.98791385 0.91803873 0.99475789
		 0.93295693 0.98791361 0.93295693 0.99475694 0.94536054 0.98791361 0.94536054 0.99475741
		 0.95310903 0.98791361 0.95310903 0.99475694 0.95797408 0.98791373 0.95797408 0.99475712
		 0.96270525 0.98791373 0.96270525 0.99475712 0.97051919 0.98791373 0.97051919 0.99475759
		 0.97723091 0.98791373 0.97723091 0.99475771 0.98471153 0.98791373 0.98471153 0.99475771
		 0.9202528 0.39378214 0.92502046 0.39387423 0.012768341 0.57938063 0.0056751948 0.58177388
		 0.0069477689 0.59589958 0.014311245 0.59508222 0.0076617654 0.61353803 0.015423408
		 0.61255634 0.0083698537 0.63264662 0.016122697 0.63083833 0.0086007807 0.65078449
		 0.016020926 0.64910018 0.0096507054 0.678675 0.017951356 0.67838073 0.01697333 0.66467655
		 0.009266777 0.66508353 0.0099344123 0.69278806 0.010238299 0.70588648 0.018835017
		 0.70500529 0.018407634 0.69198507 0.010959452 0.71904826 0.011220125 0.73060066 0.019496882
		 0.72925228 0.019265102 0.71783596 0.012585023 0.75086522 0.019982835 0.74921292 0.01999216
		 0.7392022 0.01151179 0.74068213 0.013754567 0.75902462 0.021117525 0.75648183 0.023429906
		 0.59414303 0.020976482 0.57665998 0.024709834 0.61176234 0.025488311 0.62962395 0.025557773
		 0.64720315 0.027314404 0.67777044 0.026288779 0.66328186 0.028145669 0.70436257 0.027793659
		 0.69149786 0.02812315 0.7277866 0.028121835 0.71655345 0.028120847 0.74827862 0.028743645
		 0.73795027 0.028996242 0.75582051 0.029363154 0.7640779 0.022157466 0.76454335 0.014633639
		 0.76425958 0.030178795 0.77155006 0.023322875 0.77185649 0.016127495 0.77217847 0.017751878
		 0.78097838 0.024746014 0.78001052 0.031206848 0.77929181 0.019946462 0.78885424 0.026450632
		 0.78741413 0.032651644 0.78661865 0.022427918 0.79339415 0.028010866 0.79349172 0.034870461
		 0.79296666 0.032420918 0.57580823 0.033654086 0.59301478 0.034529552 0.61097461 0.035031594
		 0.62900549 0.03540704 0.64666641 0.036743373 0.67767465 0.036071993 0.66303992 0.037532687
		 0.70421928 0.03729926 0.69150871 0.036982112 0.72713453 0.037332155 0.71620947 0.036862358
		 0.74719065 0.037062421 0.73717421 0.036409162 0.75506103 0.036416378 0.76349378 0.036563069
		 0.77116215 0.036984086 0.7789824 0.037722453 0.78637302 0.038945448 0.79259115 0.045290917
		 0.57661432 0.045056641 0.59197277 0.044643633 0.61010009 0.0443758 0.62895399 0.044932868
		 0.64759493 0.046202615 0.67794472 0.045972545 0.6641565 0.046543859 0.70477068 0.046756007
		 0.69205207 0.045469902 0.72718525 0.046042535 0.71692753 0.044683293 0.74651933 0.045130767
		 0.73718703 0.04353337 0.75436169 0.042861532 0.76254213 0.042468876 0.77075571 0.042316936
		 0.7792235 0.042295657 0.78699094 0.0423715 0.79275161 0.055540524 0.57841414 0.05553697
		 0.59315306 0.054796189 0.60986507 0.053013034 0.62947267 0.05256208 0.64862895 0.052791566
		 0.6775263 0.052615397 0.66407824 0.052123725 0.70533562 0.052760959 0.69176078 0.050581276
		 0.72721416 0.051249124 0.71728063 0.050923899 0.74748379 0.051192716 0.73762548 0.049116649
		 0.75458187 0.048469894 0.76138568 0.047737043 0.77020788 0.046961918 0.78011322 0.045814231
		 0.78848308 0.044526491 0.79262525 0.012768341 0.57938063 0.014311245 0.59508222 0.0069477689
		 0.59589958 0.0056751948 0.58177388 0.0076617654 0.61353803 0.015423408 0.61255634
		 0.0083698537 0.63264662 0.016122697 0.63083833 0.016020926 0.64910018 0.0086007807
		 0.65078449 0.0096507054 0.678675 0.009266777 0.66508353 0.01697333 0.66467655 0.017951356
		 0.67838073 0.0099344123 0.69278806 0.018407634 0.69198507 0.018835017 0.70500529
		 0.010238299 0.70588648 0.010959452 0.71904826 0.019265102 0.71783596 0.019496882
		 0.72925228 0.011220125 0.73060066 0.012585023 0.75086522 0.01151179 0.74068213 0.01999216
		 0.7392022 0.019982835 0.74921292 0.021117525 0.75648183 0.013754567 0.75902462 0.023429906
		 0.59414303 0.020976482 0.57665998 0.024709834 0.61176234 0.025488311 0.62962395 0.025557773
		 0.64720315 0.026288779 0.66328186 0.027314404 0.67777044 0.027793659 0.69149786 0.028145669
		 0.70436257 0.028121835 0.71655345 0.02812315 0.7277866 0.028743645 0.73795027 0.028120847
		 0.74827862 0.028996242 0.75582051 0.029363154 0.7640779 0.022157466 0.76454335 0.014633639
		 0.76425958 0.030178795 0.77155006 0.023322875 0.77185649 0.016127495 0.77217847 0.024746014
		 0.78001052 0.017751878 0.78097838 0.031206848 0.77929181 0.019946462 0.78885424 0.026450632
		 0.78741413 0.032651644 0.78661865 0.022427918 0.79339415 0.028010866 0.79349172 0.034870461
		 0.79296666 0.032420918 0.57580823 0.033654086 0.59301478 0.034529552 0.61097461 0.035031594
		 0.62900549 0.03540704 0.64666641 0.036071993 0.66303992 0.036743373 0.67767465 0.03729926
		 0.69150871 0.037532687 0.70421928 0.037332155 0.71620947 0.036982112 0.72713453 0.037062421
		 0.73717421 0.036862358 0.74719065 0.036409162 0.75506103 0.036416378 0.76349378 0.036563069
		 0.77116215 0.036984086 0.7789824 0.037722453 0.78637302 0.038945448 0.79259115 0.045290917
		 0.57661432 0.045056641 0.59197277 0.044643633 0.61010009 0.0443758 0.62895399 0.044932868
		 0.64759493 0.045972545 0.6641565 0.046202615 0.67794472 0.046756007 0.69205207 0.046543859
		 0.70477068 0.046042535 0.71692753 0.045469902 0.72718525 0.045130767 0.73718703;
	setAttr ".uvst[0].uvsp[500:749]" 0.044683293 0.74651933 0.04353337 0.75436169
		 0.042861532 0.76254213 0.042468876 0.77075571 0.042316936 0.7792235 0.042295657 0.78699094
		 0.0423715 0.79275161 0.055540524 0.57841414 0.05553697 0.59315306 0.054796189 0.60986507
		 0.053013034 0.62947267 0.05256208 0.64862895 0.052615397 0.66407824 0.052791566 0.6775263
		 0.052760959 0.69176078 0.052123725 0.70533562 0.051249124 0.71728063 0.050581276
		 0.72721416 0.051192716 0.73762548 0.050923899 0.74748379 0.049116649 0.75458187 0.048469894
		 0.76138568 0.047737043 0.77020788 0.046961918 0.78011322 0.045814231 0.78848308 0.044526491
		 0.79262525 0.99698251 0.56589705 0.99310988 0.56589705 0.99310964 0.5587557 0.99698228
		 0.5587557 0.28814432 0.8470816 0.28814384 0.83763152 0.30700538 0.83763176 0.3070049
		 0.84708172 0.99698228 0.57485068 0.99310988 0.57485068 0.99698251 0.58445382 0.99310988
		 0.5844537 0.99698204 0.59354854 0.99310941 0.59354854 0.99698228 0.60738802 0.99310964
		 0.60738778 0.99310964 0.60065985 0.99698228 0.60065985 0.99698228 0.62093198 0.99310964
		 0.62093216 0.99310964 0.61440259 0.99698228 0.61440259 0.99698228 0.63311386 0.99310964
		 0.63311386 0.99310964 0.62747294 0.99698228 0.62747294 0.99698228 0.64261973 0.99310964
		 0.64261973 0.99310964 0.63799381 0.99698228 0.63799393 0.99698228 0.64561158 0.99310964
		 0.64561158 0.3272998 0.8376314 0.32729933 0.8470816 0.99698228 0.64728844 0.99310964
		 0.64728862 0.99698228 0.65057409 0.99310964 0.65057409 0.99698228 0.65440118 0.99310964
		 0.65440118 0.99698228 0.65802759 0.99310964 0.65802759 0.99698228 0.6605072 0.99310964
		 0.66050732 0.98092169 0.61306 0.98991388 0.61306024 0.98991364 0.62971902 0.98092157
		 0.62971878 0.98092169 0.59150791 0.98991388 0.59150767 0.35638782 0.83763176 0.35638782
		 0.84708172 0.98092169 0.5781827 0.98991376 0.5781827 0.38155124 0.8376314 0.38155124
		 0.84708172 0.98092157 0.56722301 0.98991376 0.56722301 0.928222 0.07216382 0.93320161
		 0.07216382 0.93320137 0.086920738 0.928222 0.086920738 0.40673801 0.8376314 0.40673801
		 0.84708172 0.93320137 0.10447478 0.928222 0.10447478 0.93320161 0.12510777 0.92822164
		 0.125108 0.93320161 0.1452837 0.92822176 0.14528394 0.92822176 0.16151381 0.93320113
		 0.16151404 0.93320161 0.17567897 0.92822176 0.17567945 0.92822182 0.19078135 0.93320113
		 0.19078135 0.93320119 0.20503974 0.92822176 0.20503902 0.92822176 0.21721268 0.93320161
		 0.2172122 0.93320113 0.22698832 0.92822176 0.22698832 0.92822182 0.2367928 0.93320161
		 0.23679233 0.93320113 0.24473333 0.92822182 0.24473286 0.93320113 0.25006151 0.92822188
		 0.25006151 0.93320161 0.25535393 0.92822176 0.25535417 0.93320113 0.26383808 0.92822176
		 0.2638388 0.93320113 0.27367571 0.92822176 0.27367595 0.93320113 0.28121069 0.92822176
		 0.28121045 0.93320161 0.28558877 0.92822176 0.28558829 0.98092157 0.55822563 0.98991376
		 0.5584771 0.9825474 0.3124513 0.9825474 0.29641259 0.99603236 0.29641259 0.99603236
		 0.3124513 0.96906269 0.3124513 0.96906269 0.29641259 0.95557797 0.3124513 0.95557797
		 0.29641259 0.9825474 0.28037381 0.99603236 0.28037381 0.96906269 0.28037381 0.95557797
		 0.28037381 0.99603236 0.32849014 0.9825474 0.32849014 0.96906269 0.32849014 0.95557797
		 0.32849014 0.99603236 0.34452885 0.9825474 0.34452885 0.96906269 0.34452885 0.95557797
		 0.34452885 0.99603236 0.36056763 0.9825474 0.36056763 0.96906269 0.36056763 0.95557797
		 0.36056763 0.99603236 0.37660635 0.9825474 0.37660635 0.96906269 0.37660635 0.95557797
		 0.37660635 0.99603236 0.39264512 0.9825474 0.39264512 0.96906269 0.39264512 0.95557797
		 0.39264512 0.99603236 0.4086839 0.99603236 0.42472267 0.9825474 0.42472267 0.9825474
		 0.4086839 0.96906269 0.42472267 0.96906269 0.4086839 0.95557797 0.42472267 0.95557797
		 0.4086839 0.99603236 0.44076145 0.99603236 0.45680016 0.9825474 0.45680016 0.9825474
		 0.44076145 0.96906269 0.45680016 0.96906269 0.44076145 0.95557797 0.45680016 0.95557797
		 0.44076145 0.99603236 0.47283888 0.99603236 0.48887753 0.9825474 0.48887753 0.9825474
		 0.47283888 0.96906269 0.48887753 0.96906269 0.47283888 0.95557797 0.48887753 0.95557797
		 0.47283888 0.99603236 0.50474274 0.99603236 0.52078128 0.9825474 0.52078128 0.9825474
		 0.50474274 0.96906269 0.52078128 0.96906269 0.50474274 0.95557797 0.52078128 0.95557797
		 0.50474274 0.99603236 0.5368197 0.9825474 0.53681976 0.96906269 0.53681976 0.95557797
		 0.53681976 0.99603236 0.071869984 0.99603236 0.087908894 0.9825474 0.087908894 0.9825474
		 0.071869984 0.96906269 0.087908894 0.96906269 0.071869984 0.95557797 0.087908894
		 0.95557797 0.071869984 0.99603236 0.55303264 0.9825474 0.55303264 0.96906269 0.55303264
		 0.95557797 0.55303264 0.99603236 0.10394761 0.9825474 0.10394761 0.96906269 0.10394761
		 0.95557797 0.10394761 0.99603236 0.11998633 0.9825474 0.11998633 0.96906269 0.11998633
		 0.95557797 0.11998633 0.99603236 0.13602521 0.9825474 0.13602521 0.99603236 0.15206392
		 0.9825474 0.15206392 0.99603236 0.16810264 0.9825474 0.16810264 0.96906269 0.13602521
		 0.96906269 0.15206392 0.96906269 0.16810264 0.95557797 0.13602521 0.95557797 0.15206392
		 0.95557797 0.16810264 0.99603236 0.18414129 0.9825474 0.18414129 0.99603236 0.20018019
		 0.9825474 0.20018019 0.99603236 0.21621878 0.9825474 0.21621878 0.99603236 0.23225762
		 0.9825474 0.23225762 0.99603236 0.24829628 0.9825474 0.24829628 0.99603236 0.2643351
		 0.9825474 0.2643351 0.96906269 0.18414129 0.96906269 0.20018019 0.96906269 0.21621878
		 0.95557797 0.18414129 0.95557797 0.20018019 0.95557797 0.21621878 0.96906269 0.23225762
		 0.96906269 0.24829628 0.96906269 0.2643351 0.95557797 0.23225762 0.95557797 0.24829628
		 0.95557797 0.2643351;
	setAttr ".uvst[0].uvsp[750:999]" 0.99370623 0.32849014 0.99370617 0.3124513
		 0.99603236 0.3124513 0.99603236 0.32849014 0.9825474 0.3124513 0.9825474 0.32849014
		 0.96906269 0.32849014 0.96906269 0.3124513 0.96389079 0.3124513 0.96389079 0.32849014
		 0.95557797 0.32849014 0.95557797 0.3124513 0.99370623 0.34452885 0.99603236 0.34452885
		 0.9825474 0.34452885 0.96906269 0.34452885 0.96389079 0.34452885 0.95557797 0.34452885
		 0.99370617 0.29641259 0.99603236 0.29641259 0.96906269 0.29641259 0.9825474 0.29641259
		 0.95557797 0.29641259 0.96389079 0.29641259 0.99370617 0.28037381 0.99603236 0.28037381
		 0.96906269 0.28037381 0.9825474 0.28037381 0.96389079 0.28037381 0.95557797 0.28037381
		 0.99370617 0.2643351 0.99603236 0.2643351 0.96906269 0.2643351 0.9825474 0.2643351
		 0.96389079 0.2643351 0.95557797 0.2643351 0.99370617 0.24829628 0.99603236 0.24829628
		 0.96906269 0.24829628 0.9825474 0.24829628 0.96389079 0.24829628 0.95557797 0.24829628
		 0.99370617 0.23225762 0.99603236 0.23225762 0.96906269 0.23225762 0.9825474 0.23225762
		 0.96389079 0.23225762 0.95557797 0.23225762 0.99603236 0.21621878 0.99370623 0.21621878
		 0.99370617 0.20018019 0.99603236 0.20018019 0.9825474 0.21621878 0.96906269 0.21621878
		 0.96906269 0.20018019 0.9825474 0.20018019 0.96389079 0.20018019 0.96389079 0.21621878
		 0.95557797 0.21621878 0.95557797 0.20018019 0.99603236 0.18414129 0.99370623 0.18414129
		 0.99370617 0.16810264 0.99603236 0.16810264 0.9825474 0.18414129 0.96906269 0.18414129
		 0.96906269 0.16810264 0.9825474 0.16810264 0.96389079 0.16810264 0.96389079 0.18414129
		 0.95557797 0.18414129 0.95557797 0.16810264 0.99603236 0.15206392 0.99370623 0.15206392
		 0.99370617 0.13602521 0.99603236 0.13602521 0.9825474 0.15206392 0.96906269 0.15206392
		 0.96906269 0.13602521 0.9825474 0.13602521 0.96389079 0.13602521 0.96389079 0.15206392
		 0.95557797 0.15206392 0.95557797 0.13602521 0.99603236 0.11998633 0.99370623 0.11998633
		 0.99370617 0.10394761 0.99603236 0.10394761 0.9825474 0.11998633 0.96906269 0.11998633
		 0.96906269 0.10394761 0.9825474 0.10394761 0.96389079 0.10394761 0.96389079 0.11998633
		 0.95557797 0.11998633 0.95557797 0.10394761 0.99370617 0.087908894 0.99603236 0.087908894
		 0.96906269 0.087908894 0.9825474 0.087908894 0.96389079 0.087908894 0.95557797 0.087908894
		 0.99603236 0.55303264 0.99370623 0.55303264 0.99370617 0.53716844 0.99603236 0.53716844
		 0.9825474 0.55303264 0.96906269 0.55303264 0.96906269 0.53716844 0.9825474 0.53716844
		 0.96389079 0.53716844 0.96389079 0.5530327 0.95557797 0.55303264 0.95557797 0.53716844
		 0.99370623 0.071869984 0.99603236 0.071869984 0.96906269 0.071869984 0.9825474 0.071869984
		 0.96389079 0.071869984 0.95557797 0.071869984 0.99370617 0.52112931 0.99603236 0.52112925
		 0.96906269 0.52112925 0.9825474 0.52112925 0.96389079 0.52112925 0.95557797 0.52112925
		 0.99370617 0.50509053 0.99603236 0.50509053 0.96906269 0.50509053 0.9825474 0.50509053
		 0.95557797 0.50509053 0.96389079 0.50509053 0.99370617 0.48887753 0.99603236 0.48887753
		 0.99603236 0.47283888 0.99370617 0.47283888 0.99603236 0.45680016 0.99370617 0.45680022
		 0.96906269 0.48887753 0.9825474 0.48887753 0.96906269 0.47283888 0.9825474 0.47283888
		 0.96906269 0.45680016 0.9825474 0.45680016 0.95557797 0.48887753 0.96389079 0.48887753
		 0.95557797 0.47283888 0.96389079 0.47283888 0.95557797 0.45680016 0.96389079 0.45680016
		 0.99370617 0.44076145 0.99603236 0.44076145 0.99603236 0.42472267 0.99370617 0.42472267
		 0.99370617 0.4086839 0.99603236 0.4086839 0.99370617 0.39264512 0.99603236 0.39264512
		 0.99370617 0.37660635 0.99603236 0.37660635 0.99370617 0.36056763 0.99603236 0.36056763
		 0.96906269 0.44076145 0.9825474 0.44076145 0.96906269 0.42472267 0.9825474 0.42472267
		 0.96906269 0.4086839 0.9825474 0.4086839 0.95557797 0.44076145 0.96389079 0.44076145
		 0.95557797 0.42472267 0.96389079 0.42472267 0.95557797 0.4086839 0.96389079 0.4086839
		 0.96906269 0.39264512 0.9825474 0.39264512 0.96906269 0.37660635 0.9825474 0.37660635
		 0.96906269 0.36056763 0.9825474 0.36056763 0.95557797 0.39264512 0.96389079 0.39264512
		 0.95557797 0.37660635 0.96389079 0.37660635 0.95557797 0.36056763 0.96389079 0.36056763
		 0.94576681 0.32666892 0.94576681 0.3107121 0.95200175 0.3107121 0.95200175 0.32666892
		 0.93604523 0.29475528 0.9432103 0.29475528 0.943887 0.3107121 0.93604523 0.3107121
		 0.94576681 0.34262574 0.95200175 0.34262574 0.94473642 0.27879846 0.93604523 0.27879846
		 0.94576681 0.29475528 0.95200175 0.29475528 0.94366187 0.32666892 0.93604523 0.32666892
		 0.94576681 0.27879846 0.95200175 0.27879846 0.94332379 0.34262568 0.93604523 0.34262574
		 0.94576681 0.26284164 0.95200175 0.26284164 0.94473642 0.35858285 0.93604523 0.35858285
		 0.94576681 0.24688487 0.95200175 0.24688487 0.94473642 0.37453932 0.95200175 0.35858285
		 0.95200175 0.37453932 0.94576681 0.23092811 0.95200175 0.23092811 0.94473642 0.39049613
		 0.95200175 0.39049613 0.94576681 0.21497129 0.94576681 0.1990145 0.95200175 0.1990145
		 0.95200175 0.21497129 0.94473642 0.42241013 0.94473642 0.40645331 0.95200175 0.40645331
		 0.95200175 0.42241013 0.94576681 0.18305765 0.94576681 0.1671005 0.95200175 0.1671005
		 0.95200175 0.18305765 0.94473642 0.45432407 0.94473642 0.43836689 0.95200175 0.43836689
		 0.95200175 0.45432407 0.94576681 0.15114368 0.94576681 0.1351869 0.95200175 0.1351869
		 0.95200175 0.15114368 0.94473642 0.48623699 0.94473642 0.47028017 0.95200175 0.47028017
		 0.95200175 0.48623699 0.94576681 0.11923005 0.94576681 0.10327324 0.95200175 0.10327324
		 0.95200175 0.11923005 0.94473642 0.51815093 0.94473642 0.50219417 0.95200175 0.50219417;
	setAttr ".uvst[0].uvsp[1000:1249]" 0.95200175 0.51815093 0.94576681 0.087316439
		 0.95200175 0.087316439 0.94473642 0.53410774 0.95200175 0.53410774 0.94576681 0.55006486
		 0.94576681 0.53410774 0.95200175 0.53410774 0.95200175 0.55006492 0.94473642 0.087316439
		 0.94473642 0.071359634 0.95200175 0.071359634 0.95200175 0.087316439 0.94576681 0.071359634
		 0.95200175 0.071359634 0.94473642 0.55006492 0.95200175 0.55006492 0.94576681 0.51815093
		 0.95200175 0.51815093 0.94473642 0.10327324 0.95200175 0.10327324 0.94576681 0.50219417
		 0.95200175 0.50219417 0.94473642 0.11923005 0.95200175 0.11923005 0.94576681 0.48623699
		 0.95200175 0.48623699 0.94576681 0.47028017 0.95200175 0.47028017 0.94576681 0.45432407
		 0.95200175 0.45432407 0.94473642 0.1351869 0.95200175 0.1351869 0.94473642 0.15114368
		 0.95200175 0.15114368 0.94473642 0.1671005 0.95200175 0.1671005 0.94576681 0.43836689
		 0.95200175 0.43836689 0.94576681 0.42241013 0.95200175 0.42241013 0.94576681 0.40645331
		 0.95200175 0.40645331 0.94576681 0.39049613 0.95200175 0.39049613 0.94576681 0.37453932
		 0.95200175 0.37453932 0.94576681 0.35858285 0.95200175 0.35858285 0.94473642 0.18305765
		 0.95200175 0.18305765 0.94473642 0.1990145 0.95200175 0.1990145 0.94473642 0.21497129
		 0.95200175 0.21497129 0.94473642 0.23092811 0.95200175 0.23092811 0.94473642 0.24688487
		 0.95200175 0.24688487 0.94473642 0.26284164 0.95200175 0.26284164 0.95200175 0.27879846
		 0.93604523 0.26284164 0.93604523 0.24688487 0.93604523 0.23092811 0.93604523 0.21497129
		 0.93604523 0.1990145 0.93604523 0.18305765 0.93604523 0.1671005 0.93604523 0.15114368
		 0.93604523 0.1351869 0.93604523 0.11923005 0.93604523 0.10327324 0.93604523 0.087316439
		 0.93604523 0.071359634 0.93604523 0.53410774 0.93604523 0.55006492 0.93604523 0.51815093
		 0.93604523 0.50219417 0.93604523 0.48623699 0.93604523 0.47028017 0.93604523 0.45432407
		 0.93604523 0.43836689 0.93604523 0.42241013 0.93604523 0.40645331 0.93604523 0.39049613
		 0.93604523 0.37453932 0.93604523 0.29475528 0.93604523 0.3107121 0.93604523 0.27879846
		 0.93604523 0.26284164 0.93604523 0.24688487 0.93604523 0.23092811 0.93604523 0.21497129
		 0.93604523 0.1990145 0.93604523 0.18305765 0.93604523 0.1671005 0.93604523 0.15114368
		 0.93604523 0.1351869 0.93604523 0.11923005 0.93604523 0.10327324 0.93604523 0.087316439
		 0.93604523 0.071359634 0.93604523 0.53410774 0.93604523 0.55006492 0.93604523 0.51815093
		 0.93604523 0.50219417 0.93604523 0.48623699 0.93604523 0.47028017 0.93604523 0.45432407
		 0.93604523 0.43836689 0.93604523 0.42241013 0.93604523 0.40645331 0.93604523 0.39049613
		 0.93604523 0.37453932 0.93604523 0.35858285 0.93604523 0.34262574 0.93604523 0.32666892
		 0.95200175 0.29475528 0.95200175 0.3107121 0.95200175 0.32666892 0.95200175 0.34262574
		 0.87726998 0.98190367 0.86838388 0.98089468 0.86943316 0.97595453 0.87696528 0.9763422
		 0.87030697 0.97153187 0.87701142 0.97210085 0.86264062 0.97356915 0.86047614 0.97832477
		 0.86438012 0.96948516 0.85667074 0.96989095 0.85351646 0.97405839 0.85920048 0.966259
		 0.85163653 0.96494985 0.84743226 0.96830606 0.85491693 0.96212304 0.84782839 0.95931184
		 0.84274459 0.96153891 0.85188198 0.95721722 0.84486842 0.95214033 0.83902764 0.95314634
		 0.84965825 0.95085454 0.88483989 0.98067439 0.88339078 0.97568309 0.88249159 0.97156012
		 0.84335542 0.94411075 0.83717358 0.94421673 0.84832442 0.94373465 0.88898611 0.97381425
		 0.89140141 0.97843993 0.88740456 0.96998692 0.8432883 0.93713379 0.8371501 0.93600547
		 0.84819818 0.93749857 0.84469712 0.92881727 0.83869517 0.92689943 0.84942782 0.93006098
		 0.89411938 0.97101808 0.89719641 0.97508717 0.8918159 0.96781397 0.84729278 0.9210937
		 0.84191537 0.91749954 0.84738696 0.90879607 0.8516674 0.91318774 0.85693169 0.90750003
		 0.85432982 0.90225363 0.86388099 0.90278304 0.86230981 0.89764059 0.87137175 0.90040016
		 0.87141109 0.89520872 0.87828028 0.90004408 0.87908423 0.89498031 0.88544393 0.90138316
		 0.88735032 0.89676452 0.89132023 0.90416956 0.89400709 0.89988863 0.90075815 0.90511966
		 0.8968755 0.90860236 0.9016304 0.91434884 0.90618873 0.9115299 0.90518332 0.92093432
		 0.91024685 0.91892815 0.90761125 0.92788565 0.91311872 0.92704237 0.9089433 0.93563259
		 0.91451192 0.93563068 0.91455054 0.94347203 0.90902972 0.9426918 0.91349792 0.95085406
		 0.9080025 0.94921136 0.91107273 0.95775235 0.90608048 0.95543003 0.90779269 0.96415794
		 0.90313494 0.96107721 0.90274608 0.9702841 0.89902127 0.96665299 0.85154927 0.9230814
		 0.85538936 0.91606271 0.85979855 0.9107821 0.86578441 0.90698922 0.87199807 0.904984
		 0.87772059 0.90462744 0.88417876 0.9057759 0.8888303 0.90804493 0.89366305 0.91183078
		 0.89584005 0.9636085 0.89953673 0.95853806 0.90174806 0.95369649 0.903476 0.94818103
		 0.90451193 0.94219804 0.90430939 0.93554616 0.90304601 0.92889369 0.90095568 0.9226054
		 0.89796364 0.91692042 0.87167585 0.96547103 0.8769815 0.96614575 0.86710262 0.96384203
		 0.86320114 0.96130228 0.86002719 0.95832574 0.85796285 0.95475066 0.85627818 0.94944954
		 0.88113749 0.96569741 0.85511231 0.9433291 0.88493335 0.96438026 0.85510755 0.9382019
		 0.85629797 0.93172407 0.88787389 0.96290493 0.85808039 0.9256326 0.86108232 0.92001128
		 0.86425543 0.91571224 0.86867929 0.91289699 0.87321353 0.91142821 0.87725353 0.91113877
		 0.88200939 0.91188967 0.88521194 0.91335487 0.88893747 0.91630495 0.89070928 0.95971286
		 0.89380646 0.9555881 0.89549315 0.95168388 0.89701331 0.94690681 0.89794147 0.94197917
		 0.89770329 0.93648314 0.8964901 0.9306581 0.8947382 0.92512906 0.89234841 0.92042375
		 0.87293911 0.95987916 0.87628841 0.96038282 0.86982989 0.95871603 0.86712408 0.95695126;
	setAttr ".uvst[0].uvsp[1250:1349]" 0.86503625 0.95452583 0.8634187 0.95142817
		 0.86223912 0.94751048 0.87939811 0.96007073 0.86154866 0.94287992 0.88230383 0.95916951
		 0.86162734 0.93830705 0.86247742 0.93317533 0.88474786 0.95787597 0.86394012 0.92822015
		 0.86584401 0.9239614 0.86798263 0.92089808 0.87067425 0.91895092 0.87355912 0.91779494
		 0.87679708 0.91730285 0.87954116 0.91773987 0.88214469 0.91898346 0.88499749 0.92117167
		 0.88678157 0.95562494 0.88857651 0.95269203 0.88987064 0.94948232 0.89095652 0.94566143
		 0.8914994 0.94149363 0.89132869 0.9369539 0.89047837 0.93225431 0.88900959 0.92779434
		 0.88707387 0.92397523 0.87401676 0.95552862 0.87614942 0.95591426 0.87192702 0.95477903
		 0.87039781 0.95346427 0.86913097 0.95151162 0.86811829 0.94902408 0.86741519 0.94592106
		 0.87821734 0.9555707 0.86705875 0.94231319 0.88026786 0.95513141 0.86715078 0.93845737
		 0.86773682 0.93422449 0.88202858 0.95418036 0.86874211 0.93029213 0.86991954 0.92710042
		 0.87134552 0.92468178 0.87308955 0.92311239 0.8748374 0.92235506 0.87660408 0.92214692
		 0.87843335 0.92237473 0.88011658 0.92323768 0.88175786 0.9246968 0.88316536 0.9525485
		 0.88406992 0.9503231 0.88494849 0.9478271 0.88557327 0.94476128 0.88588321 0.94126236
		 0.88574994 0.9374789 0.88517642 0.93360722 0.88428771 0.92997742 0.88312435 0.92696786
		 0.87213326 0.93486595 0.87186432 0.93839359 0.88045597 0.93464029 0.88072312 0.9380008
		 0.8762871 0.938357 0.87625945 0.93515849 0.87187552 0.94180405 0.88081419 0.94126797
		 0.87631226 0.9414916 0.88005412 0.93151093 0.8763001 0.93220758 0.87262166 0.9315877
		 0.87956142 0.9289006 0.87897658 0.92697763 0.87821662 0.92576647 0.87718689 0.92533112
		 0.876701 0.92525196 0.87578845 0.92507148 0.87540972 0.92568791 0.87418008 0.92693996
		 0.87331986 0.92888558 0.87641144 0.92964804 0.8765552 0.92769563 0.87670541 0.92662239
		 0.8720758 0.94490099 0.87630689 0.94434953 0.88067007 0.94425797 0.88039184 0.94685113
		 0.88014543 0.94905698 0.87993336 0.9506408 0.87969661 0.95157385 0.87897134 0.95234835
		 0.87759483 0.95292246 0.87600493 0.95305943 0.8745079 0.95262611 0.87344646 0.95181048
		 0.87330735 0.95104015 0.87274551 0.94948602 0.87230253 0.94735599 0.87625682 0.9467907
		 0.87639761 0.94896483 0.87678409 0.95107102;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 1026 ".vt";
	setAttr ".vt[0:165]"  8.20369148 180.68881226 7.70240784 8.14479446 179.45359802 7.80196953
		 9.63631344 179.14460754 5.63512278 9.62868118 180.61174011 5.4903264 9.51180363 182.56225586 5.19644213
		 8.18996239 182.6955719 7.31638432 9.4776907 185.45800781 4.93574524 8.31760025 185.61921692 6.97167301
		 9.47117424 188.13076782 4.84304428 8.3500967 188.26292419 6.79060173 9.41259766 190.18888855 4.86255503
		 8.3342104 190.30999756 6.69071627 9.29640961 191.89601135 4.84467554 8.31504154 191.98451233 6.61788034
		 9.26847267 193.45106506 4.96155882 8.36412334 193.57220459 6.62207556 9.11081982 194.79573059 4.88492918
		 8.28592682 194.85620117 6.45631409 8.83647156 195.79234314 4.6916213 7.96340942 195.6020813 6.2094965
		 7.0020232201 195.67765808 5.35326576 7.89621925 195.66992188 3.75392437 6.63533735 195.14202881 4.90606022
		 7.37322617 195.10839844 3.38543582 6.55312157 194.29675293 4.60185194 7.0077366829 194.29472351 3.060028791
		 6.85184669 193.57269287 2.9768188 6.65340424 193.57209778 4.34951258 7.46619177 195.84924316 5.74860764
		 8.35094357 195.96481323 4.13440561 10.59912014 180.74508667 3.70490932 10.57762051 179.11056519 3.65146184
		 10.45447922 182.74325562 3.57782412 10.32834053 185.43209839 3.45309806 10.2227211 188.084701538 3.46484637
		 10.086892128 190.11607361 3.53451347 9.94224739 191.84336853 3.52935147 9.89438629 193.44284058 3.67709351
		 9.75239086 194.79110718 3.61683559 9.34225273 195.80656433 3.34795237 8.71039295 195.9395752 2.92477441
		 8.22854042 195.60771179 2.75508499 7.62404919 195.055084229 2.50924349 7.17142296 194.2983551 2.22292495
		 6.96713781 193.54014587 2.18871689 10.96596909 180.90480042 2.26599908 10.92828369 179.16523743 2.17403698
		 10.82803535 182.82366943 2.18173623 10.61725235 185.38192749 2.23116016 10.41661167 188.030593872 2.30653071
		 10.24431038 190.086410522 2.40373278 10.12640953 191.78697205 2.35049176 10.16356564 193.40153503 2.29552007
		 9.99668026 194.79406738 2.23493385 9.52964592 195.82957458 1.9066869 8.90183544 195.90670776 1.57368279
		 8.45302868 195.62077332 1.4331398 7.83209181 195.06842041 1.29826868 7.32299805 194.30661011 1.17385042
		 7.084762573 193.53211975 1.28169787 8.75986671 179.32305908 6.83155823 8.77964592 180.63665771 6.71349144
		 8.72181034 182.55865479 6.39287949 8.82535934 185.52130127 6.078086376 8.84366417 188.19517517 5.92738342
		 8.85103321 190.25416565 5.89348269 8.77794266 191.93998718 5.86056519 8.78462601 193.50756836 5.90679169
		 8.68378925 194.82365417 5.79009867 8.39615059 195.72071838 5.61301136 7.87747002 195.99635315 5.069628239
		 7.39917898 195.73834229 4.61659002 6.95607281 195.15142822 4.19927645 6.75137568 194.29592896 3.90879393
		 6.71683455 193.56997681 3.72500038 11.52472687 181.00086975098 0.62809992 11.6135788 179.34405518 0.30544135
		 11.23791122 182.94682312 0.79218322 11.002910614 185.39768982 0.92595339 10.69966221 188.000076293945 1.076492667
		 10.46581936 190.040557861 1.064589739 10.30505371 191.71432495 0.92396796 10.30979252 193.37437439 0.85728699
		 10.13201427 194.76763916 0.82196289 9.70205116 195.75178528 0.4916749 9.17749214 195.86428833 0.32261938
		 8.71877861 195.65684509 0.13725658 8.020161629 195.065002441 0.032613423 7.49825335 194.23524475 0.15990217
		 7.2467308 193.50038147 0.41893217 11.54802132 181.086380005 -1.20548236 11.6003685 179.52529907 -1.3580476
		 11.43224812 183.09588623 -1.075011253 11.22714043 185.5078125 -0.83434242 10.96499348 187.98822021 -0.66469204
		 10.78143787 190.0046234131 -0.59152317 10.70621204 191.66720581 -0.6824984 10.69373131 193.33123779 -0.69105881
		 10.48489571 194.75675964 -0.70230263 9.98129272 195.5514679 -0.72885472 9.4816103 195.65823364 -0.87528729
		 8.97025299 195.52954102 -0.8522191 8.30824375 194.99690247 -0.86571121 7.76988411 194.14338684 -0.64206553
		 7.43108797 193.41973877 -0.13165766 8.051776886 180.68426514 7.54499531 7.9953084 179.45524597 7.64314651
		 8.62992764 179.32002258 6.64522552 8.64394188 180.62895203 6.53243017 8.5831604 182.53887939 6.22047091
		 8.041006088 182.67658997 7.15721273 8.68235302 185.49682617 5.90259981 8.17016792 185.59603882 6.80448389
		 8.69994831 188.17805481 5.74391985 8.20317841 188.24443054 6.61663485 8.71269703 190.23822021 5.70261621
		 8.195467 190.29330444 6.50734711 8.18811607 191.96653748 6.42233706 8.64590359 191.92382813 5.66043377
		 8.6589613 193.4697113 5.6985364 8.24655342 193.53245544 6.4167037 8.5682888 194.74162292 5.56904411
		 8.19051838 194.76942444 6.22705555 8.3364048 195.54571533 5.40250635 7.9392128 195.44020081 5.97930813
		 7.90813541 195.76263428 5.0049653053 7.48650074 195.54273987 4.70606661 7.11090994 195.48626709 5.37824726
		 7.52392673 195.63465881 5.62080193 7.097700596 195.03187561 4.35177803 6.79238939 195.033889771 5.011500835
		 6.94714689 194.25694275 4.016440868 6.76093245 194.2749176 4.66929579 6.88109493 193.58232117 4.367064
		 6.9303546 193.56307983 3.78302979 10.3688364 179.099380493 3.63926625 10.39070892 180.71826172 3.68481183
		 9.49106407 180.59617615 5.31709528 9.49550533 179.13435364 5.46682215 10.25417995 182.71250916 3.53041625
		 9.3783741 182.54450989 5.015406132 10.13623428 185.40913391 3.38295746 9.34044743 185.43441772 4.74836779
		 10.035307884 188.074050903 3.37727261 9.33451557 188.11480713 4.64376259 9.90311527 190.10832214 3.41519761
		 9.26875019 190.17353821 4.64751577 9.76672459 191.83712769 3.37190866 9.16175747 191.88269043 4.6174674
		 9.73280811 193.41516113 3.49246192 9.14423752 193.41824341 4.72378731 9.59788036 194.7084198 3.4400394
		 8.98713875 194.71681213 4.65268469 9.23606682 195.61932373 3.23693538 8.75249386 195.60801697 4.52582264
		 8.73197746 195.70753479 2.94450498 8.36262798 195.73139954 4.14176273 8.3253994 195.41514587 2.84619975
		 7.97215652 195.47999573 3.89335418 7.76229811 194.90278625 2.61593652 7.49824572 194.97119141 3.55881524
		 7.35402203 194.21034241 2.31070781 7.18879175 194.22546387 3.19140005 7.052175522 193.53822327 3.072042227
		 7.16454697 193.49087524 2.26048183 10.70176888 179.16772461 2.19615793;
	setAttr ".vt[166:331]" 10.73470688 180.89338684 2.29787183 10.59953499 182.80467224 2.21762776
		 10.39428616 185.36863708 2.25760746 10.20059776 188.027999878 2.32348847 10.030042648 190.089157104 2.40922832
		 9.91816711 191.79264832 2.33914423 9.96380424 193.38124084 2.27543569 9.81054115 194.71083069 2.22034979
		 9.41337776 195.63781738 1.91371715 8.92978764 195.67616272 1.59959579 8.55988693 195.42474365 1.46037722
		 7.98070383 194.91105652 1.32509243 7.51080656 194.21298218 1.20568955 7.28342581 193.47775269 1.31656134
		 11.39334965 179.35166931 0.35400721 11.29702568 181.0011444092 0.67626947 11.011062622 182.93655396 0.84184825
		 10.77949333 185.39093018 0.96280158 10.48032379 187.99998474 1.10081148 10.24297714 190.045349121 1.085332751
		 10.08085537 191.72346497 0.94989181 10.093735695 193.35636902 0.8985287 9.92758656 194.68768311 0.8798027
		 9.57318401 195.56437683 0.56508464 9.18533134 195.6362915 0.3871569 8.81863213 195.45414734 0.17442127
		 8.182827 194.91357422 0.057881631 7.69430542 194.15286255 0.1984098 7.44538116 193.45336914 0.46556866
		 11.38114834 179.53903198 -1.22472394 11.32509995 181.091369629 -1.080492496 11.20715904 183.093154907 -0.9713974
		 11.0022268295 185.50917053 -0.75823325 10.74177647 187.98931885 -0.61328602 10.55499268 190.0086975098 -0.5614419
		 10.48353291 191.67404175 -0.66330272 10.48254013 193.31268311 -0.66528159 10.28046608 194.6774292 -0.65536994
		 9.847785 195.38647461 -0.64321834 9.46441746 195.4437561 -0.77616531 9.050109863 195.33081055 -0.78258651
		 8.45729256 194.85217285 -0.80891347 7.95736694 194.070724487 -0.57424021 7.62399483 193.38128662 -0.056002628
		 9.34715939 175.15057373 5.096408367 7.097355366 174.76992798 7.91946888 7.23564482 173.056213379 8.080522537
		 9.19882011 173.35699463 5.19917011 9.40440178 177.86421204 5.078506947 7.17146015 177.52339172 7.7612195
		 9.38231754 180.62026978 4.69169664 7.28032112 180.85412598 7.46414614 9.077466965 182.8155365 4.43363285
		 7.2286911 183.28562927 7.34807825 9.071768761 186.48570251 3.86585069 7.45609426 186.70166016 7.068422318
		 9.086071968 189.71224976 3.61514163 7.65616941 189.98934937 6.96261597 8.79807568 192.50579834 3.46099854
		 7.79540682 192.83360291 6.90802956 8.82099247 194.91419983 3.65723348 7.69453573 195.073745728 6.7996254
		 7.15555191 195.5763092 6.25851774 8.40358353 195.63780212 3.25208735 8.11587238 173.16911316 6.77125072
		 7.92443609 174.89683533 6.66445303 8.086236954 177.57553101 6.60165167 8.25831985 180.64579773 6.30042171
		 8.11690521 183.047851563 6.17572975 8.34631729 186.63427734 5.68873549 8.48612118 189.84501648 5.40076637
		 8.38214016 192.67288208 5.20689154 8.38741112 194.97904968 5.36900425 7.9758172 195.71986389 4.95477104
		 7.33568668 195.2678833 4.27110767 7.72455168 195.14622498 2.84345913 6.776896 195.42791748 5.75995398
		 6.86979389 194.62469482 3.84904122 7.19637108 194.55014038 2.48092198 6.34103584 194.74227905 5.24821901
		 6.50821066 193.76618958 3.56026554 6.1638875 193.73213196 5.044300079 6.81025553 193.77287292 2.21750593
		 6.3564167 192.91906738 3.28727007 6.17535925 192.82073975 4.70325947 6.64391613 192.93275452 1.96706522
		 6.41724062 192.195755 3.069840193 6.32900286 192.2868042 4.25739956 6.70747805 192.14813232 1.60222435
		 10.41158867 175.30278015 3.34238768 10.2534008 173.70144653 3.26609874 10.15455437 178.019973755 3.13422251
		 10.11238861 180.61904907 2.77385259 9.7857008 182.70384216 2.35559654 9.57773018 186.37165833 1.85385621
		 9.43467236 189.59608459 1.59983659 9.20193768 192.3835907 1.62118649 9.22425461 194.8313446 1.77398717
		 8.77517414 195.61465454 1.63388705 8.028617859 195.14694214 1.35762107 7.46510363 194.53149414 1.15376306
		 7.064886093 193.73791504 1.0017055273 6.87828827 192.88478088 0.88635623 6.89279652 192.12083435 0.72327369
		 11.0074872971 175.95150757 0.94934708 11.27079868 174.43070984 0.89122474 10.87338448 178.16239929 0.968265
		 10.82532501 180.55804443 0.76975995 10.62129116 182.70555115 0.40880656 10.34887123 186.32624817 0.020339653
		 10.07383728 189.56707764 -0.12623242 9.91315174 192.3263092 -0.065647259 9.77842617 194.71022034 0.17793798
		 9.28451252 195.53837585 0.088057086 8.41760254 195.19909668 0.0042898757 7.76691008 194.52487183 -0.090258636
		 7.31663752 193.63818359 -0.12570255 7.085513115 192.73493958 -0.084848315 7.08989954 192.037704468 0.0070930929
		 10.98587418 176.2635498 -0.98713541 11.12034702 174.73117065 -1.06513834 10.94782829 178.056396484 -0.92435741
		 10.87457848 180.45445251 -1.015411854 10.72292042 182.74256897 -1.11569142 10.44948578 186.22402954 -1.25360119
		 10.21129894 189.59889221 -1.26911199 10.25241184 192.28041077 -1.13536394 10.1509676 194.69696045 -1.13845146
		 7.79604006 193.94487 6.93504953 8.4162693 193.79978943 5.18790627 8.80321026 193.70053101 3.37143898
		 9.18815994 193.61100769 1.64294219 9.83408165 193.56019592 0.11966842 10.26475906 193.54273987 -1.12230408
		 7.58533859 188.40679932 6.98623991 8.47119999 188.27996826 5.53738022 9.1122427 188.15690613 3.71636176
		 9.48979568 188.056991577 1.66578984 10.18665504 188.025039673 -0.11312178 10.30542278 187.94372559 -1.29161751
		 7.80471945 191.54492188 6.91843414 8.48085022 191.37419128 5.30439949 8.96776295 191.18475342 3.56484222
		 9.35513592 191.054992676 1.62366176 10.0083417892 191.056091309 -0.097201377 10.21018982 191.055007935 -1.22791326
		 7.25690794 185.049163818 7.17683697 8.14522171 184.95619202 5.92952585 9.021056175 184.71446228 4.16980219
		 9.66535854 184.59645081 2.092620373 10.50429249 184.63850403 0.092036337 10.58886814 184.57777405 -1.1912564
		 9.58050346 195.29281616 -1.084311962 8.88734341 195.11398315 -1.11439741 8.14906311 194.47001648 -1.16574037
		 7.57221794 193.45178223 -1.095859766 7.29457903 192.48535156 -0.79511541 7.25338411 192.019332886 -0.41936821
		 7.91265392 173.18339539 6.47735691 7.7388916 174.89637756 6.3794179 6.92247534 174.79702759 7.54447746
		 7.062303066 173.10604858 7.6995101 7.019710064 177.51481628 7.38836241 7.91704941 177.55677795 6.3284359
		 7.13439083 180.82302856 7.08481741 8.079794884 180.61390686 6.0082263947;
	setAttr ".vt[332:497]" 7.91994715 183.015441895 5.85488796 7.071908951 183.24430847 6.95390129
		 7.28309965 186.65032959 6.66429377 7.096475601 184.9987793 6.77462912 7.94093466 184.91235352 5.59177494
		 8.12968731 186.58636475 5.33966494 7.40037346 188.36749268 6.59984922 8.24925518 188.23977661 5.18477058
		 8.24956322 189.81826782 5.0657897 7.44629049 189.97050476 6.61965513 7.56351423 191.5280304 6.64873075
		 8.22293091 191.34474182 5.022476196 8.10668564 192.64820862 4.98203087 7.52600288 192.81491089 6.7052598
		 7.51557255 194.92565918 6.52834082 7.52911472 193.92636108 6.72448969 8.14095974 193.79103088 4.96916294
		 8.15103436 194.84486389 5.11766481 7.93659401 195.35795593 4.87984324 7.16492033 195.26966858 6.15664577
		 9.037088394 175.094451904 4.96679878 8.88595772 173.31938171 5.089425087 9.10464668 177.79240417 4.96675873
		 9.10272217 180.57618713 4.56752157 8.79389954 182.79051208 4.28477478 8.73577785 184.68943787 4.0048909187
		 8.78652954 186.45397949 3.68789124 8.83030319 188.1289978 3.51265597 8.80515099 189.68641663 3.38650966
		 8.68669128 191.14305115 3.330446 8.51103592 192.47125244 3.23411441 8.51622391 193.70274353 3.14706039
		 8.54963875 194.80596924 3.45453 8.33999825 195.27249146 3.24944949 7.9004612 194.84469604 3.020497084
		 7.51139021 194.96841431 4.46308613 6.94435549 195.13157654 5.92264795 7.43917322 194.32061768 2.67222905
		 7.13199282 194.41894531 4.06944561 6.60586452 194.55783081 5.45416403 6.8371563 193.65632629 3.71683359
		 6.51527452 193.64863586 5.16760206 7.10074282 193.63085938 2.38941884 6.56683826 192.81645203 4.73409319
		 6.71265221 192.89413452 3.37767148 6.95665884 192.88180542 2.10822296 6.71700048 192.32655334 4.25494957
		 6.76886892 192.2180481 3.13371229 7.018633842 192.14465332 1.72439373 9.92845917 173.68013 3.17048955
		 10.091938019 175.24888611 3.2534821 9.83569717 177.95385742 3.056631327 9.80381107 180.58032227 2.68361998
		 9.47181797 182.68283081 2.25112009 9.35211372 184.57865906 1.97859383 9.26738548 186.35089111 1.72809517
		 9.18445683 188.044708252 1.51923156 9.13658047 189.58692932 1.41832685 9.068715096 191.022796631 1.39865017
		 8.92584896 192.34967041 1.36500919 8.91153049 193.60835266 1.38925087 8.94798088 194.72470093 1.56838083
		 8.69589424 195.24992371 1.59394526 8.19857025 194.8369751 1.45792747 7.70101738 194.29335022 1.27234113
		 7.34330559 193.58639526 1.12958801 7.1781292 192.82527161 1.0038453341 7.19381142 192.11346436 0.83196634
		 10.94291782 174.35899353 0.94735211 10.6569252 175.85186768 1.023959637 10.49952793 178.099411011 1.036735177
		 10.46882915 180.53303528 0.8163327 10.26031494 182.69837952 0.43764627 10.14261341 184.63272095 0.11932514
		 9.99716473 186.3183136 0.01966612 9.84091949 188.030380249 -0.14119917 9.73884678 189.57774353 -0.19029434
		 9.69277096 191.047012329 -0.22225198 9.62320232 192.30288696 -0.26601672 9.54661942 193.53968811 -0.087563306
		 9.48394775 194.58720398 0.043512732 9.16741085 195.18173218 0.10145383 8.56421852 194.87939453 0.11185068
		 7.99488068 194.28634644 0.028277781 7.58686829 193.49041748 0.0041045104 7.37388468 192.68878174 0.048328198
		 7.37757206 192.055053711 0.14220019 10.75758076 174.72608948 -0.79378742 10.5930872 176.23814392 -0.71675134
		 10.5536623 178.053237915 -0.65638673 10.48614311 180.46308899 -0.76877314 10.32535744 182.75131226 -0.88478827
		 10.19447517 184.58532715 -0.96849108 10.064059258 186.22996521 -1.062094331 9.92619419 187.95974731 -1.1429112
		 9.83899021 189.61909485 -1.16649127 9.85456371 191.060317993 -1.19963801 9.92657566 192.26652527 -1.22629797
		 9.94893169 193.51303101 -1.24530065 9.8507576 194.55932617 -1.18337977 9.46867275 195.00015258789 -0.99745077
		 9.0013113022 194.80036926 -0.95893484 8.35755444 194.23680115 -1.013375401 7.82983637 193.31468201 -0.94210768
		 7.56850433 192.46052551 -0.6340338 7.53032541 192.057449341 -0.2528244 2.19897056 193.4888916 10.31189823
		 2.026520491 195.29057312 9.87599182 -0.9902001 195.2568512 10.048027039 -1.076457262 193.50526428 10.73578167
		 -1.11409402 192.13911438 11.030065536 2.612602 192.16699219 10.72043419 -1.16681337 190.43836975 10.93549633
		 2.58819389 190.51147461 10.59287071 0.53274435 195.29032898 10.16262054 0.73470783 193.50296021 10.76988029
		 0.95159537 192.13917542 11.19161797 0.8948279 190.49208069 11.063975334 3.96742344 193.37342834 9.53097153
		 3.77769852 195.1672821 9.30430698 4.3522172 192.13772583 9.68470669 4.44421673 190.51754761 9.47298241
		 5.79973269 193.37295532 8.098104477 5.58982229 195.17260742 7.85855293 6.067642212 192.063018799 8.16219425
		 5.96058226 190.56550598 7.90857792 7.41199017 193.27685547 6.12386179 7.2697506 195.17453003 5.89892435
		 7.63971424 191.96496582 6.072686672 7.27375889 190.62562561 5.90775537 8.5400753 193.15515137 3.73865056
		 8.27171516 195.13638306 3.62182045 8.69325256 191.87010193 3.77584147 8.2250433 190.56077576 3.69282913
		 9.075261116 193.030654907 1.46353984 8.85331726 195.036956787 1.34926999 9.1520853 191.8248291 1.55419445
		 8.70767689 190.59870911 1.60745049 9.87831974 192.96939087 -2.13645363 9.69881725 194.91275024 -2.28578019
		 9.88243675 191.61758423 -2.021304607 9.36539364 190.45211792 -2.020246029 9.59330845 193.0036010742 -6.37504101
		 9.091826439 194.84216309 -6.47871876 9.96320057 191.64950562 -6.42794514 9.62623978 190.47712708 -6.11831665
		 7.99159384 193.13024902 -9.51571655 7.45816326 194.82624817 -9.2589798 8.32152081 191.65437317 -9.57990456
		 8.05739975 190.46606445 -9.3581543 5.051549435 193.18782043 -12.10195827 4.81411982 194.83657837 -11.4843626
		 5.065927982 191.69714355 -12.071990013 5.14882135 190.50762939 -11.8794241 2.77835941 193.21398926 -13.028956413
		 2.61261392 194.90724182 -12.23350811 2.8295393 191.70639038 -12.99716854 2.8883481 190.46002197 -12.82541561
		 -0.76563823 193.19795227 -13.060837746 -0.86379385 194.88829041 -12.21941853 -0.79444152 191.70001221 -13.12160587
		 -0.86228275 190.55250549 -13.10544682 0.90633082 194.86741638 -12.26290798 1.07973218 193.22799683 -13.30762577
		 1.055596948 191.71376038 -13.27190304 1.060206175 190.45832825 -12.98133564;
	setAttr ".vt[498:663]" 6.12629986 194.85704041 -10.70202637 6.47561932 193.15898132 -11.11285973
		 6.52822924 191.65751648 -11.14386749 6.50844097 190.48864746 -10.85800552 8.33392239 194.83813477 -7.98182344
		 8.87479591 193.068237305 -8.060659409 9.27597904 191.61645508 -8.10836411 9.054736137 190.46459961 -7.83072615
		 9.46804619 194.89826965 -4.41599894 10.032917023 193.074172974 -4.32808304 10.33001804 191.6408844 -4.31084776
		 9.84774876 190.44952393 -4.19705009 9.3968811 194.96736145 -0.81528878 9.49529362 192.99601746 -0.6135155
		 9.52523994 191.61878967 -0.47660956 9.05820179 190.5032196 -0.46369439 -3.21022296 193.20323181 -12.73477268
		 -3.22555852 194.94888306 -11.93044949 -3.23943114 191.73651123 -12.86616421 -3.36878467 190.55334473 -12.67990208
		 -5.84550858 193.046127319 -11.48052883 -5.45420027 194.8916626 -11.11720848 -6.1010313 191.68699646 -11.57002544
		 -6.055437088 190.56335449 -11.38009739 -7.9168849 192.89442444 -9.5138092 -7.30356264 194.89085388 -9.26026249
		 -9.45732117 192.82487488 -6.55119133 -9.0093593597 194.89212036 -6.40282822 -9.8641901 193.065795898 -3.32246041
		 -9.36374474 194.93746948 -3.26885676 -8.31878662 191.58291626 -9.59075737 -9.74160385 191.59764099 -6.48211956
		 -9.96561241 191.78257751 -3.31618142 -8.18835258 190.4649353 -9.42014313 -9.6302681 190.52056885 -6.22140408
		 -9.56403732 190.49530029 -3.2365582 -9.36300182 193.17224121 -0.25452495 -9.18840408 195.03187561 -0.39263552
		 -8.99394989 193.40612793 2.14639997 -8.75576782 195.14593506 2.17739344 -8.22801304 193.39352417 4.54662848
		 -7.99550152 195.19989014 4.56542778 -6.90029907 193.44221497 7.0054702759 -6.57881832 195.22123718 6.83569384
		 -5.15824509 193.46966553 8.87156963 -4.76634216 195.15638733 8.48669243 -3.32360029 193.53709412 9.98415089
		 -2.88089776 195.2480011 9.57999039 -9.25411892 191.87434387 -0.14952475 -8.91911125 191.94869995 2.12985754
		 -8.23025608 191.91325378 4.51828194 -8.88025093 190.51315308 -0.20671842 -8.55985355 190.61001587 2.030632734
		 -7.94226599 190.66226196 4.30899715 -7.053462505 192.12275696 6.9993763 -5.51994514 192.14938354 8.7806282
		 -3.65693021 192.15870667 10.047986031 -6.83938599 190.66921997 6.86388016 -5.63004398 190.5647583 8.64234543
		 -3.78716946 190.54641724 10.13160801 1.90221202 193.31121826 8.39629173 1.7871474 194.26686096 8.1189785
		 0.41828328 194.24719238 8.45867538 0.45094615 193.29321289 8.84595585 0.50691313 192.52185059 9.021776199
		 2.077872753 192.48446655 8.59288979 0.59916604 191.52600098 9.20225906 2.18088245 191.5138092 8.71007061
		 -0.91482359 194.25506592 8.34531879 -1.005433917 193.31997681 8.73056698 -1.10986471 192.52856445 8.92280293
		 -1.14072549 191.51678467 9.056427002 3.44708896 193.26522827 7.6377492 3.29424596 194.20410156 7.46660328
		 3.60408854 192.38513184 7.71463442 3.69734812 191.49237061 7.82727623 4.8859458 193.1661377 6.39101076
		 4.7589426 194.16346741 6.24192429 4.94834089 192.25054932 6.41759872 4.94981718 191.40261841 6.46461058
		 6.10042953 193.044616699 4.83174849 6.044768333 194.095794678 4.71079636 6.072716713 192.03503418 4.82969618
		 6.0071835518 191.39602661 4.8136425 6.89550972 192.95603943 3.0019087791 6.8147893 194.019760132 2.91786933
		 6.90712166 191.96548462 3.0068876743 6.849545 191.37362671 3.010864735 7.39164734 192.9400177 1.12401557
		 7.32392931 193.99928284 1.071024656 7.34517145 192.010742188 1.21949804 7.29742527 191.32827759 1.24714267
		 7.744174 194.0087585449 -0.61879534 7.76156044 192.89538574 -0.55084896 8.097547531 192.85903931 -2.053173542
		 8.05596447 193.96569824 -2.082085848 7.6112113 191.97155762 -0.39902276 7.94559908 191.95498657 -1.96610427
		 7.52697563 191.19769287 -0.37799779 7.8412776 191.16398621 -1.90974081 7.92390728 193.95899963 -3.70133972
		 8.16843796 192.85522461 -3.73001003 7.85568094 192.86161804 -5.43236589 7.581038 194.011077881 -5.35575914
		 8.1898632 191.99337769 -3.63382435 7.95563602 191.98413086 -5.32003736 8.17909241 191.18237305 -3.59937406
		 8.04005146 191.19445801 -5.29267645 6.91987228 194.0051574707 -6.7336483 7.22529364 192.94581604 -6.9442482
		 6.35824728 193.005355835 -8.28201294 6.058469772 194.037506104 -7.89808798 7.35685825 191.98858643 -6.90015984
		 6.47925854 192.025497437 -8.29911041 7.47543764 191.16937256 -6.84927559 6.58428335 191.16644287 -8.22606945
		 4.99384546 194.016159058 -9.022468567 5.23461199 193.0018615723 -9.46861839 3.89903235 193.022216797 -10.36731529
		 3.73113108 194.0014648438 -9.72707367 5.27338791 191.98480225 -9.41680145 3.96470571 191.96569824 -10.25394058
		 5.33842421 191.097259521 -9.35013676 4.048622131 191.073501587 -10.17084312 2.3682313 193.046463013 -10.929739
		 2.26767278 194.017303467 -10.40760994 2.36919308 192.022369385 -10.91620255 2.4137392 191.10627747 -10.89726257
		 0.77403301 194.015060425 -10.66105843 0.83299154 193.067321777 -11.23313999 -0.85988283 193.081085205 -10.92518234
		 -0.86563933 194.04347229 -10.53284645 0.83014983 192.064651489 -11.19851112 -0.85732538 192.1161499 -11.013656616
		 0.8601656 191.13265991 -11.096118927 -0.88113666 191.26689148 -10.9688015 -2.83356452 193.099227905 -10.62630653
		 -2.74403834 194.031982422 -10.19590759 -2.83341479 192.11024475 -10.77758598 -2.85223722 191.26754761 -10.7225914
		 -4.69912338 193.038085938 -9.70711136 -4.5619688 193.99838257 -9.46390915 -4.79181433 192.16746521 -9.7776804
		 -4.87212467 191.33921814 -9.75926971 -6.45438147 192.76074219 -8.043496132 -6.2316432 193.83241272 -7.84584379
		 -7.48056221 193.90196228 -5.47699785 -7.67942095 192.75558472 -5.62892008 -7.8103013 193.95339966 -2.86156273
		 -7.9894352 192.86442566 -2.93565845 -6.52210093 191.92199707 -8.0014505386 -7.75232363 191.83813477 -5.60313177
		 -7.92079163 191.99571228 -2.95586586 -6.66419554 191.18835449 -8.069923401 -7.73958206 191.1272583 -5.51627588
		 -7.77033997 191.22744751 -2.92025185 -7.64116192 192.98974609 -0.53687465 -7.60549974 194.064788818 -0.51256073
		 -7.16096258 194.24040222 1.59862852 -7.25370741 193.12611389 1.57432103 -6.59192944 193.12336731 3.61954856
		 -6.52206755 194.18244934 3.59087753 -5.63948774 193.18421936 5.45093536 -5.54461336 194.15623474 5.40116644
		 -4.29545259 193.22857666 6.98938036 -4.11896753 194.15036011 6.85060692;
	setAttr ".vt[664:829]" -2.65751362 193.32655334 8.10187626 -2.49618936 194.21923828 7.84500933
		 -7.47077513 192.051361084 -0.5784477 -7.14931107 192.16952515 1.50188899 -6.52507877 192.16145325 3.55050015
		 -7.31729937 191.23243713 -0.54792476 -7.0062193871 191.28282166 1.47307658 -6.38850117 191.29139709 3.47642207
		 -5.64667797 192.26979065 5.42481232 -4.42550659 192.34880066 7.0077056885 -2.84058642 192.46807861 8.20988369
		 -5.53224659 191.36289978 5.41367531 -4.3962965 191.36096191 6.96548128 -2.92990708 191.3901825 8.23298359
		 2.073790073 195.0070495605 10.085002899 3.8679285 194.87747192 9.48846626 5.74628258 194.89115906 8.031654358
		 7.41010237 194.86572266 6.010594368 8.41567135 194.80540466 3.67832685 9.006360054 194.70016479 1.38240302
		 9.54445744 194.64981079 -0.77915508 9.84428215 194.60450745 -2.26571178 9.65082741 194.60490417 -4.40978098
		 9.24893379 194.53858948 -6.48196125 8.4534235 194.53369141 -8.016856194 7.53679371 194.52471924 -9.30949211
		 6.19248009 194.56159973 -10.80254555 4.85301828 194.54394531 -11.60664845 2.66840959 194.67056274 -12.5198679
		 0.9415428 194.62957764 -12.57571125 -0.85489821 194.63745117 -12.48869991 -3.26244426 194.69683838 -12.19455433
		 -5.60487175 194.61665344 -11.30409145 -7.47344971 194.56478882 -9.36366653 -9.15100479 194.53279114 -6.4616785
		 -9.56201839 194.59977722 -3.29324317 -9.34230423 194.73266602 -0.36675993 -8.85470009 194.85266113 2.18400192
		 -8.10873222 194.90065002 4.59483528 -6.72152948 194.93388367 6.93619776 -4.93321276 194.91470337 8.706357
		 -2.99971843 194.99775696 9.809515 -1.026277661 195.030212402 10.38055229 0.57483268 195.045639038 10.47375584
		 -1.019084692 190.71902466 8.95964813 -3.012514591 190.71713257 8.24028301 -4.47023964 190.69714355 6.99024296
		 -5.43250895 190.6529541 5.4153347 -6.28511763 190.60887146 3.39952374 -6.91774416 190.60440063 1.45926332
		 -7.21457005 190.56851196 -0.4678846 -7.66630173 190.59492493 -2.87386942 -7.69760084 190.55603027 -5.38997602
		 -6.58830166 190.55085754 -7.94156408 -4.89151001 190.73703003 -9.63549519 -2.80136108 190.66950989 -10.63567162
		 -0.80550849 190.6932373 -10.94400024 0.87753707 190.68577576 -11.072650909 2.42081404 190.61412048 -10.88371086
		 4.12829351 190.5213623 -10.019399643 5.33169699 190.57147217 -9.2401228 6.58719254 190.60957336 -8.052159309
		 7.42759705 190.61335754 -6.72241688 7.94306612 190.63671875 -5.24606657 8.060601234 190.61499023 -3.58770919
		 7.71856165 190.59169006 -1.87445366 7.43364716 190.60870361 -0.46667641 7.1685071 190.6953125 1.18646109
		 6.64751148 190.68939209 2.92530775 5.81673479 190.69758606 4.77460575 1.71564329 195.076034546 7.87485027
		 3.12658095 195.097290039 7.37988806 4.63043118 195.053268433 6.27423763 5.99932051 194.97593689 4.70954514
		 6.75550318 194.94648743 2.90339231 7.21994972 194.87776184 1.031570554 7.66462135 194.82855225 -0.70962447
		 7.93994045 194.78764343 -2.025923491 7.77963495 194.74110413 -3.75817776 7.51509857 194.71418762 -5.38801718
		 6.90795326 194.73065186 -6.74167156 6.11834097 194.73582458 -7.80786371 5.10706568 194.77838135 -8.96648121
		 3.82570767 194.74319458 -9.6006031 2.19904327 194.77816772 -10.13921928 0.7471506 194.79995728 -10.21261024
		 -0.7072295 194.8321991 -10.19626999 -2.63326097 194.80010986 -9.92449951 -4.46519852 194.78511047 -9.36793613
		 -6.10106611 194.7694397 -7.79696417 -7.37451029 194.77601624 -5.42417192 -7.67988729 194.75708008 -2.86314201
		 -7.52274323 194.79508972 -0.4615725 -7.10140228 194.91835022 1.6200254 -6.48486948 194.94068909 3.60764313
		 -5.41149759 194.98626709 5.40899801 -4.078574181 194.94822693 6.71480942 -2.46796322 194.99926758 7.62913132
		 -0.85965753 195.015914917 8.090764046 0.41793394 195.046096802 8.15258503 -1.23073196 191.078948975 11.11639309
		 -3.82279921 191.10032654 10.22060585 -5.65950727 191.086730957 8.74088383 -6.90566969 191.17175293 6.91034889
		 -8.021295547 191.10357666 4.38814545 -8.65175915 191.099105835 2.037557364 -8.98685455 190.98678589 -0.22882877
		 -9.69157314 190.95823669 -3.30111718 -9.65431309 190.94235229 -6.37291145 -8.23241138 190.88685608 -9.49079323
		 -6.10831165 191.055877686 -11.50153065 -3.3445363 191.071060181 -12.80545139 -0.80656248 191.024749756 -13.069365501
		 1.06083107 191.021865845 -13.18899441 2.90985799 191.074630737 -12.95524311 5.13708115 191.068008423 -11.9905653
		 6.55912352 191.11022949 -11.046112061 8.27620602 191.18545532 -9.53471565 9.24068642 191.16175842 -8.021805763
		 9.87726879 191.18737793 -6.31925201 10.16587067 191.16299438 -4.27324581 9.66349506 191.15200806 -2.018186092
		 9.32095718 191.18086243 -0.47099179 8.9308567 191.27375793 1.58677602 8.47754383 191.2313385 3.76691866
		 7.45194006 191.22607422 6.014118195 6.1605916 191.18206787 8.085541725 4.46213341 191.16362 9.61279011
		 2.5887897 191.14842224 10.62206459 0.96393883 191.09664917 11.082121849 0.70756131 190.77713013 9.29842663
		 2.22480702 190.82501221 8.83648205 3.76301718 190.80662537 7.90203857 5.011318207 190.77175903 6.54866838
		 -2.14491272 194.27920532 -12.11425686 -0.10946474 194.28134155 -12.35543537 -2.029619694 196.60974121 -11.60492039
		 -0.15512894 196.5478363 -11.83470631 -1.74743545 198.19061279 -10.65658951 -0.14928003 198.0077972412 -10.83156586
		 -4.091783047 194.2723999 -11.46934414 -3.87753105 196.84635925 -10.98826408 -3.31054926 198.46934509 -10.02355957
		 -5.78657246 194.27667236 -10.47561264 -5.50361204 197.12078857 -10.11110115 -4.59900808 198.68275452 -9.10715103
		 -7.20022202 194.36460876 -8.97005939 -6.60217237 197.26782227 -8.72703457 -5.57222414 198.82354736 -7.93961096
		 -8.24499893 194.39221191 -7.12956762 -7.41602945 197.37609863 -7.037703037 -6.36459732 198.92297363 -6.50570107
		 -8.87325096 194.27780151 -4.91903448 -8.17568016 197.41296387 -5.13890886 -7.058166027 199.055908203 -4.84382486
		 1.77283287 194.28019714 -12.16465664 1.5962528 196.515625 -11.6360693 1.40778077 198.072219849 -10.75324059
		 -9.22988892 194.20452881 -2.82903957 -8.68285751 197.47593689 -3.057858229 -7.463099 199.23413086 -3.01450181
		 3.47571087 194.27503967 -11.68863392 3.29259801 196.67326355 -11.18974304 2.86788225 198.22602844 -10.24249077
		 -9.21123695 194.26037598 -0.92726803 -8.61991978 197.52957153 -1.010843754;
	setAttr ".vt[830:995]" -7.43104076 199.38449097 -1.11491072 -8.85805035 194.28483582 1.19453812
		 -8.20180035 197.5819397 1.076756239 -6.9715848 199.37165833 0.83521062 5.016444683 194.26876831 -11.069580078
		 4.82832813 196.89015198 -10.56213188 4.241364 198.50857544 -9.59178734 -8.28348827 194.25756836 3.46749544
		 -7.23539209 194.25007629 5.72476339 -5.73755741 194.31117249 7.66469145 -3.67452574 194.35571289 9.0079727173
		 -1.067834377 194.26603699 9.92333126 1.28558874 194.27305603 9.90284634 3.64726043 194.35437012 9.13405228
		 5.40098143 194.33547974 8.1185236 6.80340719 194.27720642 6.50256681 7.87437057 194.26062012 4.65467501
		 8.63709259 194.28141785 2.68286967 9.1932478 194.28713989 0.67307937 9.49664783 194.24650574 -1.35729074
		 9.39289856 194.20263672 -3.18500686 6.43852615 194.30010986 -10.014087677 7.71378851 194.38908386 -8.43198586
		 8.55475044 194.38246155 -6.74920654 9.030209541 194.27745056 -4.94350863 -7.76585054 197.64984131 3.25835919
		 -6.84255409 197.66821289 5.39587545 -5.37501287 197.67565918 7.2853179 -3.43543601 197.49447632 8.67606068
		 -1.17339575 197.45228577 9.72318077 1.19948709 197.45387268 9.78946781 3.33883524 197.44085693 8.89711761
		 5.06873703 197.60028076 7.80593252 6.48973274 197.66607666 6.29445505 7.49932194 197.66542053 4.4953742
		 8.22480774 197.63049316 2.59827614 8.6693697 197.63690186 0.6768291 9.13969803 197.71670532 -1.25420797
		 9.087882996 197.63337708 -3.18768191 8.58651733 197.50698853 -5.0048975945 7.95683479 197.48699951 -6.69629574
		 7.18333817 197.38201904 -8.28992271 6.20513964 197.22683716 -9.73801899 -6.42925215 199.34651184 2.82290554
		 -5.6686554 199.35740662 4.75398397 -4.46715403 199.33229065 6.42969704 -2.81680536 199.13209534 7.57844734
		 -0.92327112 198.95257568 8.15537167 0.9891094 198.92353821 8.23927498 2.80852342 199.065536499 7.86398983
		 4.34142876 199.23905945 6.98883915 5.5422864 199.29335022 5.66704798 5.38037682 198.75559998 -8.76654243
		 6.24236584 198.88952637 -7.62276506 6.91750574 198.98025513 -6.2482729 7.47363186 199.090682983 -4.72802782
		 7.8858242 199.27249146 -3.074155569 7.93204498 199.43287659 -1.25776994 7.58102036 199.40472412 0.58190864
		 7.079892635 199.31201172 2.35493803 6.46066189 199.29768372 4.076102257 -1.38920593 199.47909546 -9.47376823
		 -0.095221177 199.30812073 -9.68246841 -2.5920074 199.65618896 -8.89404202 -3.60140777 199.80699158 -8.078082085
		 -4.43258095 199.95513916 -7.06746912 -5.14813375 200.11125183 -5.84703636 -5.70704842 200.29405212 -4.44202948
		 1.1792345 199.33609009 -9.56673431 -6.032675266 200.50769043 -2.87946749 2.39805436 199.49740601 -9.14404106
		 -6.014122009 200.66996765 -1.19736302 -5.59489727 200.64770508 0.545241 3.48017979 199.66807556 -8.53771305
		 -5.0058345795 200.56715393 2.27152395 -4.32423258 200.54852295 3.8972764 -3.3332665 200.45426941 5.20491695
		 -2.038260937 200.25 6.081486702 -0.63335139 200.13659668 6.62538004 0.80654043 200.13400269 6.75115728
		 2.19094586 200.2281189 6.43785381 3.42652512 200.3795929 5.79033947 4.43082047 200.46936035 4.77495003
		 4.37504911 199.8049469 -7.77236891 5.088159561 199.93099976 -6.79826546 5.65212584 200.066207886 -5.63433123
		 6.10927057 200.25039673 -4.31868219 6.42536497 200.47160339 -2.85919476 6.46740913 200.63078308 -1.26534855
		 6.17453003 200.58926392 0.37013143 5.75630569 200.52989197 1.96119463 5.20753527 200.50932312 3.46677518
		 -0.99540186 200.33752441 -8.35857964 -0.024158724 200.25390625 -8.54141808 -1.88737154 200.44810486 -7.9130969
		 -2.62442684 200.55845642 -7.24266958 -3.25812101 200.70294189 -6.3707304 -3.81866384 200.88442993 -5.30700064
		 -4.25553608 201.10261536 -4.085268974 0.96286196 200.259552 -8.43936157 -4.50799036 201.36061096 -2.74727345
		 1.8946054 200.33297729 -8.12773991 -4.45686007 201.49493408 -1.28988791 -4.1015892 201.45623779 0.22122526
		 2.71312499 200.42176819 -7.65565252 -3.61194897 201.35534668 1.69114923 -3.040209055 201.29397583 3.013072252
		 -2.2846241 201.18611145 4.0580616 -1.35152304 201.041671753 4.80415344 -0.35166448 200.91519165 5.23889351
		 0.67050499 200.92390442 5.35042858 1.66076922 201.011657715 5.12448788 2.57463384 201.1348114 4.61950254
		 3.35170817 201.23750305 3.83733487 3.37923956 200.53358459 -7.0052437782 3.91992545 200.66345215 -6.15869617
		 4.36031151 200.82800293 -5.13687468 4.71205282 201.048217773 -3.97493935 4.9316411 201.27537537 -2.68889809
		 4.93291426 201.39587402 -1.29807115 4.74500227 201.39515686 0.13432223 4.41953897 201.33451843 1.51710129
		 3.96554756 201.29162598 2.77880979 -0.60504186 200.8384552 -7.55190897 0.061645947 200.77836609 -7.70694304
		 -1.23979533 200.91679382 -7.226583 -1.67894077 201.030517578 -6.66894722 -2.068380356 201.17063904 -5.8805809
		 -2.42522693 201.34812927 -4.91272974 -2.71225262 201.56413269 -3.8153944 0.75611377 200.79187012 -7.61028624
		 -2.86037445 201.80256653 -2.63502169 1.41858459 200.83067322 -7.38831472 -2.7918272 201.92584229 -1.37982607
		 -2.54208255 201.90052795 -0.085706048 2.020796776 200.89099121 -7.039394855 -2.20374799 201.81414795 1.15641487
		 -1.79491985 201.71147156 2.23750281 -1.28394318 201.62593079 3.094547272 -0.66880769 201.53855896 3.72518945
		 -0.074851632 201.46923828 4.13639498 0.56907338 201.44868469 4.23161316 1.19021559 201.49723816 4.012975693
		 1.79581594 201.56506348 3.58573151 2.30850601 201.63502502 2.96064806 2.41681051 200.99667358 -6.49292564
		 2.74898744 201.13739014 -5.7217741 3.035545111 201.31541443 -4.7842207 3.26005769 201.52481079 -3.7255373
		 3.38369417 201.72184753 -2.57480192 3.37659192 201.84391785 -1.35486841 3.25017357 201.84838867 -0.1147508
		 3.032688618 201.78553772 1.069086909 2.71955705 201.70573425 2.11017013 0.35111433 202.22961426 -0.42224535
		 0.33063948 202.19821167 -1.45882368 1.83297503 202.093261719 -1.41776443 1.76967633 202.098754883 -0.31925443
		 0.3213186 202.057250977 -2.50498343 1.84025919 201.97358704 -2.51567602 -1.049111962 202.15882874 -0.31865659
		 -1.18355536 202.15011597 -1.44427538 -1.22367632 201.99981689 -2.5515852 1.67635775 202.014511108 0.72394121
		 0.39157811 202.13246155 0.57576162 -0.86208624 202.05708313 0.75509596;
	setAttr ".vt[996:1025]" 1.54260731 201.91104126 1.63014746 1.36030447 201.82475281 2.34785604
		 1.10721421 201.77160645 2.85240197 0.7250244 201.72169495 3.23504376 0.494073 201.6907959 3.50090575
		 0.17573145 201.7052002 3.40467 0.097080588 201.76464844 2.97095299 -0.32413176 201.83451843 2.41125298
		 -0.62735623 201.93572998 1.68217564 0.44765145 201.99766541 1.45489192 0.50916344 201.8931427 2.13410282
		 0.56841069 201.835495 2.56191754 -1.16455066 201.80004883 -3.63004208 0.32166266 201.86308289 -3.54385114
		 1.78306317 201.77850342 -3.58061218 1.68141925 201.56965637 -4.58655405 1.56423771 201.38504028 -5.50238657
		 1.47099364 201.22961426 -6.27349758 1.49299717 201.1151123 -6.70948219 0.97359437 201.11598206 -6.87487793
		 0.56774127 201.090026855 -7.020615101 0.13836889 201.032287598 -7.21898508 -0.20597571 201.10951233 -7.000085353851
		 -0.73429805 201.1383667 -6.84642982 -0.72961289 201.25991821 -6.37526608 -0.87475348 201.42045593 -5.58505201
		 -1.034281492 201.59669495 -4.65344954 0.33182165 201.66362 -4.54569626 0.35498324 201.47302246 -5.49973154
		 0.40258342 201.25500488 -6.48090458;
	setAttr -s 2027 ".ed";
	setAttr ".ed[0:165]"  105 108 1 108 107 1 107 106 0 106 105 0 105 110 0 110 109 1
		 109 108 1 110 112 0 112 111 1 111 109 1 112 114 0 114 113 1 113 111 1 114 116 0 116 115 1
		 115 113 1 117 118 1 118 115 1 116 117 0 117 120 0 120 119 1 119 118 1 120 122 0 122 121 1
		 121 119 1 122 124 0 124 123 1 123 121 1 125 128 1 128 127 0 127 126 1 126 125 1 127 130 0
		 130 129 1 129 126 1 130 132 0 132 131 1 131 129 1 133 134 0 134 131 1 132 133 0 124 128 0
		 125 123 1 135 138 0 138 137 1 137 136 1 136 135 1 137 140 1 140 139 1 139 136 1 140 142 1
		 142 141 1 141 139 1 142 144 1 144 143 1 143 141 1 144 146 1 146 145 1 145 143 1 146 148 1
		 148 147 1 147 145 1 148 150 1 150 149 1 149 147 1 150 152 1 152 151 1 151 149 1 152 154 1
		 154 153 1 153 151 1 155 153 1 154 156 1 156 155 1 156 158 1 158 157 1 157 155 1 158 160 1
		 160 159 1 159 157 1 160 162 1 162 161 1 161 159 1 163 164 0 164 161 1 162 163 1 165 135 0
		 136 166 1 166 165 1 139 167 1 167 166 1 141 168 1 168 167 1 143 169 1 169 168 1 145 170 1
		 170 169 1 147 171 1 171 170 1 149 172 1 172 171 1 151 173 1 173 172 1 153 174 1 174 173 1
		 155 175 1 175 174 1 157 176 1 176 175 1 159 177 1 177 176 1 161 178 1 178 177 1 164 179 0
		 179 178 1 108 137 1 138 107 0 109 140 1 111 142 1 113 144 1 115 146 1 118 148 1 119 150 1
		 121 152 1 123 154 1 125 156 1 126 158 1 129 160 1 131 162 1 134 163 0 180 165 0 166 181 1
		 181 180 1 167 182 1 182 181 1 168 183 1 183 182 1 169 184 1 184 183 1 170 185 1 185 184 1
		 171 186 1 186 185 1 172 187 1 187 186 1 173 188 1 188 187 1 174 189 1 189 188 1 175 190 1
		 190 189 1 176 191 1 191 190 1 177 192 1 192 191 1 178 193 1 193 192 1 179 194 0 194 193 1
		 195 180 0 181 196 1 196 195 0 182 197 1 197 196 0 183 198 1 198 197 0;
	setAttr ".ed[166:331]" 184 199 1 199 198 0 185 200 1 200 199 0 186 201 1 201 200 0
		 187 202 1 202 201 0 188 203 1 203 202 0 189 204 1 204 203 0 190 205 1 205 204 0 191 206 1
		 206 205 0 192 207 1 207 206 0 193 208 1 208 207 0 194 209 0 209 208 0 0 1 0 1 60 0
		 60 61 1 61 0 1 61 62 1 62 5 1 5 0 0 62 63 1 63 7 1 7 5 0 63 64 1 64 9 1 9 7 0 64 65 1
		 65 11 1 11 9 0 13 11 0 65 66 1 66 13 1 66 67 1 67 15 1 15 13 0 67 68 1 68 17 1 17 15 0
		 68 69 1 69 19 1 19 17 0 70 71 1 71 20 1 20 28 0 28 70 1 71 72 1 72 22 1 22 20 0 72 73 1
		 73 24 1 24 22 0 27 24 0 73 74 1 74 27 0 69 70 1 28 19 0 31 30 1 30 3 1 3 2 1 2 31 0
		 30 32 1 32 4 1 4 3 1 32 33 1 33 6 1 6 4 1 33 34 1 34 8 1 8 6 1 34 35 1 35 10 1 10 8 1
		 35 36 1 36 12 1 12 10 1 36 37 1 37 14 1 14 12 1 37 38 1 38 16 1 16 14 1 38 39 1 39 18 1
		 18 16 1 40 29 1 29 18 1 39 40 1 40 41 1 41 21 1 21 29 1 41 42 1 42 23 1 23 21 1 42 43 1
		 43 25 1 25 23 1 26 25 1 43 44 1 44 26 0 46 45 1 45 30 1 31 46 0 45 47 1 47 32 1 47 48 1
		 48 33 1 48 49 1 49 34 1 49 50 1 50 35 1 50 51 1 51 36 1 51 52 1 52 37 1 52 53 1 53 38 1
		 53 54 1 54 39 1 54 55 1 55 40 1 55 56 1 56 41 1 56 57 1 57 42 1 57 58 1 58 43 1 58 59 1
		 59 44 0 60 2 0 3 61 1 4 62 1 6 63 1 8 64 1 10 65 1 12 66 1 14 67 1 16 68 1 18 69 1
		 29 70 1 21 71 1 23 72 1 25 73 1 26 74 0 76 75 1 75 45 1 46 76 0 75 77 1 77 47 1 77 78 1
		 78 48 1 78 79 1 79 49 1 79 80 1 80 50 1 80 81 1 81 51 1 81 82 1;
	setAttr ".ed[332:497]" 82 52 1 82 83 1 83 53 1 83 84 1 84 54 1 84 85 1 85 55 1
		 85 86 1 86 56 1 86 87 1 87 57 1 87 88 1 88 58 1 88 89 1 89 59 0 91 90 0 90 75 1 76 91 0
		 90 92 0 92 77 1 92 93 0 93 78 1 93 94 0 94 79 1 94 95 0 95 80 1 95 96 0 96 81 1 96 97 0
		 97 82 1 97 98 0 98 83 1 98 99 0 99 84 1 99 100 0 100 85 1 100 101 0 101 86 1 101 102 0
		 102 87 1 102 103 0 103 88 1 103 104 0 104 89 0 0 105 1 106 1 0 107 60 1 5 110 1 7 112 1
		 9 114 1 11 116 1 13 117 1 15 120 1 17 122 1 19 124 1 20 127 1 128 28 1 22 130 1 24 132 1
		 27 133 0 74 134 1 2 138 1 135 31 1 44 164 1 163 26 1 165 46 1 59 179 1 180 76 1 89 194 1
		 91 195 0 196 90 1 197 92 1 198 93 1 199 94 1 200 95 1 201 96 1 202 97 1 203 98 1
		 204 99 1 205 100 1 206 101 1 207 102 1 208 103 1 209 104 0 324 327 0 327 326 0 326 325 1
		 325 324 1 328 329 1 329 325 1 326 328 0 330 331 1 331 329 1 328 330 0 330 333 0 333 332 1
		 332 331 1 334 337 1 337 336 1 336 335 1 335 334 0 338 341 0 341 340 1 340 339 1 339 338 1
		 342 345 0 345 344 1 344 343 1 343 342 1 346 349 1 349 348 1 348 347 1 347 346 0 346 351 0
		 351 350 1 350 349 1 352 353 1 353 324 0 325 352 1 329 354 1 354 352 1 331 355 1 355 354 1
		 332 356 1 356 355 1 337 358 1 358 357 1 357 336 1 340 360 1 360 359 1 359 339 1 344 362 1
		 362 361 1 361 343 1 349 364 1 364 363 1 363 348 1 365 364 1 350 365 1 366 365 1 350 367 1
		 367 366 1 351 368 0 368 367 1 369 366 1 367 370 1 370 369 1 368 371 0 371 370 1 371 373 0
		 373 372 1 372 370 1 372 374 1 374 369 1 375 376 1 376 372 1 373 375 0 376 377 1 377 374 1
		 378 379 0 379 376 1 375 378 0 380 377 1 379 380 0 381 353 0 352 382 1;
	setAttr ".ed[498:663]" 382 381 1 354 383 1 383 382 1 355 384 1 384 383 1 356 385 1
		 385 384 1 358 387 1 387 386 1 386 357 1 360 389 1 389 388 1 388 359 1 362 391 1 391 390 1
		 390 361 1 364 393 1 393 392 1 392 363 1 365 394 1 394 393 1 366 395 1 395 394 1 369 396 1
		 396 395 1 374 397 1 397 396 1 377 398 1 398 397 1 380 399 0 399 398 1 400 381 0 382 401 1
		 401 400 1 383 402 1 402 401 1 384 403 1 403 402 1 385 404 1 404 403 1 387 406 1 406 405 1
		 405 386 1 389 408 1 408 407 1 407 388 1 391 410 1 410 409 1 409 390 1 393 412 1 412 411 1
		 411 392 1 394 413 1 413 412 1 395 414 1 414 413 1 396 415 1 415 414 1 397 416 1 416 415 1
		 398 417 1 417 416 1 399 418 0 418 417 1 419 400 0 401 420 1 420 419 0 402 421 1 421 420 0
		 403 422 1 422 421 0 404 423 1 423 422 0 406 425 1 425 424 0 424 405 1 408 427 1 427 426 0
		 426 407 1 410 429 1 429 428 0 428 409 1 412 431 1 431 430 0 430 411 1 348 344 1 345 347 0
		 363 362 1 392 391 1 411 410 1 430 429 0 334 338 0 339 337 1 359 358 1 388 387 1 407 406 1
		 426 425 0 341 342 0 343 340 1 361 360 1 390 389 1 409 408 1 428 427 0 336 332 1 333 335 0
		 357 356 1 386 385 1 405 404 1 424 423 0 413 432 1 432 431 0 414 433 1 433 432 0 415 434 1
		 434 433 0 416 435 1 435 434 0 417 436 1 436 435 0 418 437 0 437 436 0 230 231 1 231 211 1
		 211 212 0 212 230 0 215 211 0 231 232 1 232 215 1 217 215 0 232 233 1 233 217 1 233 234 1
		 234 219 1 219 217 0 221 312 0 312 313 1 313 235 1 235 221 1 300 301 1 301 236 1 236 223 1
		 223 300 0 306 307 1 307 237 1 237 225 1 225 306 0 227 294 0 294 295 1 295 238 1 238 227 1
		 238 239 1 239 228 1 228 227 0 210 231 1 230 213 0 213 210 1 210 214 1 214 232 1 214 216 1
		 216 233 1 216 218 1 218 234 1 313 314 1 314 220 1 220 235 1 301 302 1;
	setAttr ".ed[664:829]" 302 222 1 222 236 1 307 308 1 308 224 1 224 237 1 295 296 1
		 296 226 1 226 238 1 229 239 1 226 229 1 241 240 1 240 239 1 229 241 1 240 242 1 242 228 0
		 244 243 1 243 240 1 241 244 1 243 245 1 245 242 0 243 246 1 246 247 1 247 245 0 244 248 1
		 248 246 1 250 247 0 246 249 1 249 250 1 248 251 1 251 249 1 253 250 0 249 252 1 252 253 0
		 254 252 0 251 254 1 256 255 1 255 210 1 213 256 0 255 257 1 257 214 1 257 258 1 258 216 1
		 258 259 1 259 218 1 314 315 1 315 260 1 260 220 1 302 303 1 303 261 1 261 222 1 308 309 1
		 309 262 1 262 224 1 296 297 1 297 263 1 263 226 1 263 264 1 264 229 1 264 265 1 265 241 1
		 265 266 1 266 244 1 266 267 1 267 248 1 267 268 1 268 251 1 268 269 1 269 254 0 271 270 1
		 270 255 1 256 271 0 270 272 1 272 257 1 272 273 1 273 258 1 273 274 1 274 259 1 315 316 1
		 316 275 1 275 260 1 303 304 1 304 276 1 276 261 1 309 310 1 310 277 1 277 262 1 297 298 1
		 298 278 1 278 263 1 278 279 1 279 264 1 279 280 1 280 265 1 280 281 1 281 266 1 281 282 1
		 282 267 1 282 283 1 283 268 1 283 284 1 284 269 0 286 285 0 285 270 1 271 286 0 285 287 0
		 287 272 1 287 288 0 288 273 1 288 289 0 289 274 1 316 317 1 317 290 0 290 275 1 304 305 1
		 305 291 0 291 276 1 310 311 1 311 292 0 292 277 1 298 299 1 299 293 0 293 278 1 294 225 0
		 237 295 1 224 296 1 262 297 1 277 298 1 292 299 0 235 301 1 300 221 0 220 302 1 260 303 1
		 275 304 1 290 305 0 236 307 1 306 223 0 222 308 1 261 309 1 276 310 1 291 311 0 312 219 0
		 234 313 1 218 314 1 259 315 1 274 316 1 289 317 0 293 318 0 318 279 1 318 319 0 319 280 1
		 319 320 0 320 281 1 320 321 0 321 282 1 321 322 0 322 283 1 322 323 0 323 284 0 211 326 1
		 327 212 0 324 230 1 215 328 1 217 330 1 219 333 1 221 334 1 335 312 1;
	setAttr ".ed[830:995]" 223 341 1 338 300 1 225 345 1 342 306 1 227 346 1 347 294 1
		 228 351 1 353 213 1 242 368 1 245 371 1 247 373 1 250 375 1 253 378 0 252 379 1 254 380 1
		 381 256 1 269 399 1 400 271 1 284 418 1 286 419 0 420 285 1 421 287 1 422 288 1 423 289 1
		 317 424 1 425 290 1 305 426 1 427 291 1 311 428 1 429 292 1 299 430 1 431 293 1 432 318 1
		 433 319 1 434 320 1 435 321 1 436 322 1 437 323 0 558 561 1 561 560 1 560 559 0 559 558 1
		 558 563 1 563 562 1 562 561 1 563 565 1 565 564 0 564 562 1 561 567 1 567 566 1 566 560 0
		 562 568 1 568 567 1 564 569 0 569 568 1 559 571 0 571 570 1 570 558 1 570 572 1 572 563 1
		 572 573 1 573 565 0 571 575 0 575 574 1 574 570 1 574 576 1 576 572 1 576 577 1 577 573 0
		 575 579 0 579 578 1 578 574 1 578 580 1 580 576 1 580 581 1 581 577 0 579 583 0 583 582 1
		 582 578 1 582 584 1 584 580 1 584 585 1 585 581 0 583 587 0 587 586 1 586 582 1 586 588 1
		 588 584 1 588 589 1 589 585 0 590 593 0 593 592 1 592 591 1 591 590 1 592 595 1 595 594 1
		 594 591 1 595 597 1 597 596 0 596 594 1 598 601 0 601 600 1 600 599 1 599 598 1 600 603 1
		 603 602 1 602 599 1 603 605 1 605 604 0 604 602 1 606 609 0 609 608 1 608 607 1 607 606 1
		 608 611 1 611 610 1 610 607 1 611 613 1 613 612 0 612 610 1 614 617 0 617 616 1 616 615 1
		 615 614 1 616 619 1 619 618 1 618 615 1 619 621 1 621 620 0 620 618 1 617 623 0 623 622 1
		 622 616 1 622 624 1 624 619 1 624 625 1 625 621 0 626 629 0 629 628 1 628 627 1 627 626 0
		 628 631 1 631 630 1 630 627 0 631 633 1 633 632 0 632 630 0 623 626 0 627 622 1 630 624 1
		 632 625 0 609 614 0 615 608 1 618 611 1 620 613 0 601 606 0 607 600 1 610 603 1 612 605 0
		 593 598 0 599 592 1 602 595 1 604 597 0 587 590 0 591 586 1 594 588 1;
	setAttr ".ed[996:1161]" 596 589 0 629 635 0 635 634 1 634 628 1 634 636 1 636 631 1
		 636 637 1 637 633 0 635 639 0 639 638 1 638 634 1 638 640 1 640 636 1 640 641 1 641 637 0
		 639 643 0 643 642 1 642 638 1 644 645 1 645 642 1 643 644 0 646 647 1 647 645 1 644 646 0
		 642 648 1 648 640 1 645 649 1 649 648 1 647 650 1 650 649 1 648 651 1 651 641 0 649 652 1
		 652 651 0 650 653 1 653 652 0 646 655 0 655 654 1 654 647 1 656 657 1 657 654 1 655 656 0
		 656 659 0 659 658 1 658 657 1 659 661 0 661 660 1 660 658 1 661 663 0 663 662 1 662 660 1
		 663 665 0 665 664 1 664 662 1 567 664 1 665 566 0 654 666 1 666 650 1 657 667 1 667 666 1
		 658 668 1 668 667 1 666 669 1 669 653 0 667 670 1 670 669 0 668 671 1 671 670 0 660 672 1
		 672 668 1 662 673 1 673 672 1 664 674 1 674 673 1 568 674 1 672 675 1 675 671 0 673 676 1
		 676 675 0 674 677 1 677 676 0 569 677 0 707 678 1 678 439 1 439 446 0 446 707 1 438 447 1
		 447 448 1 448 443 1 443 438 1 792 793 1 793 449 1 449 445 0 445 792 1 706 707 1 446 440 0
		 440 706 1 447 441 1 441 442 1 442 448 1 793 764 1 764 444 1 444 449 0 678 679 1 679 451 1
		 451 439 0 443 452 1 452 450 1 450 438 1 445 453 0 453 791 1 791 792 1 679 680 1 680 455 1
		 455 451 0 452 456 1 456 454 1 454 450 1 790 791 1 453 457 0 457 790 1 680 681 1 681 459 1
		 459 455 0 456 460 1 460 458 1 458 454 1 789 790 1 457 461 0 461 789 1 681 682 1 682 463 1
		 463 459 0 460 464 1 464 462 1 462 458 1 788 789 1 461 465 0 465 788 1 682 683 1 683 467 1
		 467 463 0 464 468 1 468 466 1 466 462 1 787 788 1 465 469 0 469 787 1 510 684 1 684 685 1
		 685 471 1 471 510 0 511 512 1 512 472 1 472 470 1 470 511 1 785 786 1 786 513 1 513 473 0
		 473 785 1 506 686 1 686 687 1 687 475 1 475 506 0 507 508 1 508 476 1;
	setAttr ".ed[1162:1327]" 476 474 1 474 507 1 783 784 1 784 509 1 509 477 0 477 783 1
		 502 688 1 688 689 1 689 479 1 479 502 0 503 504 1 504 480 1 480 478 1 478 503 1 781 782 1
		 782 505 1 505 481 0 481 781 1 498 690 1 690 691 1 691 483 1 483 498 0 499 500 1 500 484 1
		 484 482 1 482 499 1 779 780 1 780 501 1 501 485 0 485 779 1 691 692 1 692 487 1 487 483 0
		 484 488 1 488 486 1 486 482 1 778 779 1 485 489 0 489 778 1 494 693 0 693 694 1 694 491 1
		 491 494 0 495 496 0 496 492 1 492 490 1 490 495 1 776 777 1 777 497 0 497 493 0 493 776 1
		 692 693 1 494 487 0 488 496 1 495 486 1 777 778 1 489 497 0 689 690 1 498 479 0 480 500 1
		 499 478 1 780 781 1 481 501 0 687 688 1 502 475 0 476 504 1 503 474 1 782 783 1 477 505 0
		 685 686 1 506 471 0 472 508 1 507 470 1 784 785 1 473 509 0 683 684 1 510 467 0 468 512 1
		 511 466 1 786 787 1 469 513 0 694 695 1 695 515 1 515 491 0 492 516 1 516 514 1 514 490 1
		 775 776 1 493 517 0 517 775 1 695 696 1 696 519 1 519 515 0 516 520 1 520 518 1 518 514 1
		 517 521 0 521 774 1 774 775 1 696 697 1 697 523 1 523 519 0 525 523 0 697 698 1 698 525 1
		 527 525 0 698 699 1 699 527 1 520 528 1 528 522 1 522 518 1 528 529 1 529 524 1 524 522 1
		 529 530 1 530 526 1 526 524 1 521 531 0 531 773 1 773 774 1 531 532 0 532 772 1 772 773 1
		 532 533 0 533 771 1 771 772 1 699 700 1 700 535 1 535 527 0 537 535 0 700 701 1 701 537 1
		 701 702 1 702 539 1 539 537 0 702 703 1 703 541 1 541 539 0 703 704 1 704 543 1 543 541 0
		 704 705 1 705 545 1 545 543 0 705 706 1 440 545 0 530 546 1 546 534 1 534 526 1 546 547 1
		 547 536 1 536 534 1 547 548 1 548 538 1 538 536 1 533 549 0 549 770 1 770 771 1 549 550 0
		 550 769 1 769 770 1 550 551 0 551 768 1 768 769 1 548 552 1 552 540 1;
	setAttr ".ed[1328:1493]" 540 538 1 552 553 1 553 542 1 542 540 1 553 554 1 554 544 1
		 544 542 1 554 442 1 441 544 1 551 555 0 555 767 1 767 768 1 555 556 0 556 766 1 766 767 1
		 556 557 0 557 765 1 765 766 1 557 444 0 764 765 1 763 734 1 734 559 1 560 763 1 449 794 1
		 794 795 1 795 445 1 762 763 1 566 762 1 708 794 1 444 708 1 734 735 1 735 571 1 795 796 1
		 796 453 1 735 736 1 736 575 1 796 797 1 797 457 1 736 737 1 737 579 1 797 733 1 733 461 1
		 737 738 1 738 583 1 732 733 1 733 581 1 585 732 1 738 739 1 739 587 1 731 732 1 589 731 1
		 740 741 1 741 593 1 590 740 1 729 730 1 730 596 1 597 729 1 742 743 1 743 601 1 598 742 1
		 727 728 1 728 604 1 605 727 1 744 745 1 745 609 1 606 744 1 725 726 1 726 612 1 613 725 1
		 746 747 1 747 617 1 614 746 1 723 724 1 724 620 1 621 723 1 747 748 1 748 623 1 722 723 1
		 625 722 1 749 750 1 750 629 1 626 749 0 720 721 1 721 632 0 633 720 1 748 749 1 721 722 1
		 745 746 1 724 725 1 743 744 1 726 727 1 741 742 1 728 729 1 739 740 1 730 731 1 750 751 1
		 751 635 1 719 720 1 637 719 1 751 752 1 752 639 1 718 719 1 641 718 1 752 753 1 753 643 1
		 753 754 1 754 644 1 754 755 1 755 646 1 717 718 1 651 717 1 716 717 1 652 716 1 715 716 1
		 653 715 1 755 756 1 756 655 1 756 757 1 757 656 1 757 758 1 758 659 1 758 759 1 759 661 1
		 759 760 1 760 663 1 760 761 1 761 665 1 761 762 1 714 715 1 669 714 1 713 714 1 670 713 1
		 712 713 1 671 712 1 711 712 1 675 711 1 710 711 1 676 710 1 709 710 1 677 709 1 708 709 1
		 569 708 1 450 679 1 678 438 1 454 680 1 458 681 1 462 682 1 466 683 1 511 684 1 470 685 1
		 507 686 1 474 687 1 503 688 1 478 689 1 499 690 1 482 691 1 486 692 1 495 693 0 490 694 1
		 514 695 1 518 696 1 522 697 1 524 698 1 526 699 1 534 700 1 536 701 1;
	setAttr ".ed[1494:1659]" 538 702 1 540 703 1 542 704 1 544 705 1 441 706 1 447 707 1
		 557 709 1 556 710 1 555 711 1 551 712 1 550 713 1 549 714 1 533 715 1 532 716 1 531 717 1
		 521 718 1 517 719 1 493 720 1 497 721 0 489 722 1 485 723 1 501 724 1 481 725 1 505 726 1
		 477 727 1 509 728 1 473 729 1 513 730 1 469 731 1 465 732 1 451 735 1 734 439 1 455 736 1
		 459 737 1 463 738 1 467 739 1 510 740 1 471 741 1 506 742 1 475 743 1 502 744 1 479 745 1
		 498 746 1 483 747 1 487 748 1 494 749 0 491 750 1 515 751 1 519 752 1 523 753 1 525 754 1
		 527 755 1 535 756 1 537 757 1 539 758 1 541 759 1 543 760 1 545 761 1 440 762 1 446 763 1
		 764 442 1 554 765 1 553 766 1 552 767 1 548 768 1 547 769 1 546 770 1 530 771 1 529 772 1
		 528 773 1 520 774 1 516 775 1 492 776 1 496 777 0 488 778 1 484 779 1 500 780 1 480 781 1
		 504 782 1 476 783 1 508 784 1 472 785 1 512 786 1 468 787 1 464 788 1 460 789 1 456 790 1
		 452 791 1 443 792 1 448 793 1 564 794 1 565 795 1 573 796 1 577 797 1 799 798 0 798 800 1
		 800 801 1 801 799 1 800 802 1 802 803 1 803 801 1 805 800 1 798 804 0 804 805 1 806 802 1
		 805 806 1 808 805 1 804 807 0 807 808 1 808 809 1 809 806 1 811 808 1 807 810 0 810 811 1
		 812 809 1 811 812 1 814 811 1 810 813 0 813 814 1 815 812 1 814 815 1 817 814 1 813 816 0
		 816 817 1 818 815 1 817 818 1 819 799 0 801 820 1 820 819 1 803 821 1 821 820 1 823 817 1
		 816 822 0 822 823 1 824 818 1 823 824 1 826 825 1 825 819 0 820 826 1 821 827 1 827 826 1
		 829 823 1 822 828 0 828 829 1 830 824 1 829 830 1 832 829 1 828 831 0 831 832 1 833 830 1
		 832 833 1 835 834 1 834 825 0 826 835 1 827 836 1 836 835 1 855 832 1 831 837 0 837 855 1
		 837 838 0 838 856 1 856 855 1 857 856 1 838 839 0 839 857 1 858 857 1;
	setAttr ".ed[1660:1825]" 839 840 0 840 858 1 859 858 1 840 841 0 841 859 1 860 859 1
		 841 842 0 842 860 1 861 860 1 842 843 0 843 861 1 862 861 1 843 844 0 844 862 1 845 863 1
		 863 862 1 844 845 0 864 863 1 845 846 0 846 864 1 865 864 1 846 847 0 847 865 1 866 865 1
		 847 848 0 848 866 1 867 866 1 848 849 0 849 867 1 849 850 0 850 868 1 868 867 1 854 869 1
		 869 868 1 850 854 0 853 870 1 870 869 1 854 853 0 852 871 1 871 870 1 853 852 0 851 872 1
		 872 871 1 852 851 0 835 872 1 851 834 0 855 873 1 873 833 1 856 874 1 874 873 1 857 875 1
		 875 874 1 876 875 1 858 876 1 877 876 1 859 877 1 878 877 1 860 878 1 879 878 1 861 879 1
		 880 879 1 862 880 1 881 880 1 863 881 1 836 882 1 882 872 1 882 883 1 883 871 1 883 884 1
		 884 870 1 884 885 1 885 869 1 885 886 1 886 868 1 886 887 1 887 867 1 887 888 1 888 866 1
		 888 889 1 889 865 1 889 890 1 890 864 1 890 881 1 802 891 1 891 892 1 892 803 1 806 893 1
		 893 891 1 809 894 1 894 893 1 812 895 1 895 894 1 815 896 1 896 895 1 818 897 1 897 896 1
		 892 898 1 898 821 1 824 899 1 899 897 1 898 900 1 900 827 1 830 901 1 901 899 1 833 902 1
		 902 901 1 900 903 1 903 836 1 873 904 1 904 902 1 874 905 1 905 904 1 875 906 1 906 905 1
		 876 907 1 907 906 1 877 908 1 908 907 1 878 909 1 909 908 1 879 910 1 910 909 1 880 911 1
		 911 910 1 881 912 1 912 911 1 903 913 1 913 882 1 913 914 1 914 883 1 914 915 1 915 884 1
		 915 916 1 916 885 1 916 917 1 917 886 1 917 918 1 918 887 1 918 919 1 919 888 1 919 920 1
		 920 889 1 920 921 1 921 890 1 921 912 1 891 922 1 922 923 1 923 892 1 893 924 1 924 922 1
		 894 925 1 925 924 1 895 926 1 926 925 1 896 927 1 927 926 1 897 928 1 928 927 1 923 929 1
		 929 898 1 899 930 1 930 928 1 929 931 1 931 900 1 901 932 1 932 930 1;
	setAttr ".ed[1826:1991]" 902 933 1 933 932 1 931 934 1 934 903 1 904 935 1 935 933 1
		 905 936 1 936 935 1 906 937 1 937 936 1 907 938 1 938 937 1 908 939 1 939 938 1 909 940 1
		 940 939 1 910 941 1 941 940 1 911 942 1 942 941 1 912 943 1 943 942 1 934 944 1 944 913 1
		 944 945 1 945 914 1 945 946 1 946 915 1 946 947 1 947 916 1 947 948 1 948 917 1 948 949 1
		 949 918 1 949 950 1 950 919 1 950 951 1 951 920 1 951 952 1 952 921 1 952 943 1 922 953 1
		 953 954 1 954 923 1 924 955 1 955 953 1 925 956 1 956 955 1 926 957 1 957 956 1 927 958 1
		 958 957 1 928 959 1 959 958 1 954 960 1 960 929 1 930 961 1 961 959 1 960 962 1 962 931 1
		 932 963 1 963 961 1 933 964 1 964 963 1 962 965 1 965 934 1 935 966 1 966 964 1 936 967 1
		 967 966 1 937 968 1 968 967 1 938 969 1 969 968 1 939 970 1 970 969 1 940 971 1 971 970 1
		 941 972 1 972 971 1 942 973 1 973 972 1 943 974 1 974 973 1 965 975 1 975 944 1 975 976 1
		 976 945 1 976 977 1 977 946 1 977 978 1 978 947 1 978 979 1 979 948 1 979 980 1 980 949 1
		 980 981 1 981 950 1 981 982 1 982 951 1 982 983 1 983 952 1 983 974 1 964 990 1 990 991 1
		 991 963 1 987 986 1 986 985 1 985 984 1 984 987 1 987 981 1 980 986 1 991 992 1 992 961 1
		 989 988 1 988 985 1 986 989 1 979 989 1 990 984 1 985 991 1 988 992 1 993 982 1 987 993 1
		 994 993 1 984 994 1 995 994 1 990 995 1 966 995 1 996 983 1 993 996 1 996 997 1 997 974 1
		 998 973 1 997 998 1 998 999 1 999 972 1 999 1000 1 1000 971 1 1001 970 1 1000 1001 1
		 1002 969 1 1001 1002 1 1002 1003 1 1003 968 1 1003 1004 1 1004 967 1 1004 995 1 1005 996 1
		 994 1005 1 1006 997 1 1005 1006 1 1006 1007 1 1007 998 1 1004 1005 1 1003 1006 1
		 1002 1007 1 999 1002 1 1008 959 1 992 1008 1 1009 1008 1 988 1009 1 1010 1009 1 989 1010 1
		 978 1010 1 977 1011 1 1011 1010 1;
	setAttr ".ed[1992:2026]" 976 1012 1 1012 1011 1 975 1013 1 1013 1012 1 965 1014 1
		 1014 1013 1 962 1015 1 1015 1014 1 960 1016 1 1016 1015 1 954 1017 1 1017 1016 1
		 953 1018 1 1018 1017 1 955 1019 1 1019 1018 1 956 1020 1 1020 1019 1 957 1021 1 1021 1020 1
		 958 1022 1 1022 1021 1 1008 1022 1 1011 1023 1 1023 1009 1 1012 1024 1 1024 1023 1
		 1013 1025 1 1025 1024 1 1023 1022 1 1024 1021 1 1025 1020 1 1015 1025 1 1025 1018 1
		 1025 1016 1;
	setAttr -s 1350 ".n";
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
	setAttr ".n[1328:1349]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20;
	setAttr -s 1006 -ch 4023 ".fc";
	setAttr ".fc[0:499]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 3
		f 4 -1 4 5 6
		mu 0 4 1 0 4 5
		f 4 -6 7 8 9
		mu 0 4 5 4 6 7
		f 4 -9 10 11 12
		mu 0 4 7 6 8 9
		f 4 -12 13 14 15
		mu 0 4 9 8 10 11
		f 4 16 17 -15 18
		mu 0 4 12 13 11 10
		f 4 -17 19 20 21
		mu 0 4 13 12 14 15
		f 4 -21 22 23 24
		mu 0 4 15 14 16 17
		f 4 25 26 27 -24
		mu 0 4 16 18 19 17
		f 4 28 29 30 31
		mu 0 4 20 21 22 23
		f 4 -31 32 33 34
		mu 0 4 23 22 24 25
		f 4 -34 35 36 37
		mu 0 4 25 24 26 27
		f 4 38 39 -37 40
		mu 0 4 28 29 27 26
		f 4 -27 41 -29 42
		mu 0 4 19 18 21 20
		f 4 43 44 45 46
		mu 0 4 30 31 32 33
		f 4 -46 47 48 49
		mu 0 4 33 32 34 35
		f 4 -49 50 51 52
		mu 0 4 35 34 36 37
		f 4 -52 53 54 55
		mu 0 4 37 36 38 39
		f 4 -55 56 57 58
		mu 0 4 39 38 40 41
		f 4 -58 59 60 61
		mu 0 4 41 40 42 43
		f 4 -61 62 63 64
		mu 0 4 43 42 44 45
		f 4 -64 65 66 67
		mu 0 4 45 44 46 47
		f 4 -67 68 69 70
		mu 0 4 47 46 48 49
		f 4 71 -70 72 73
		mu 0 4 50 49 48 51
		f 4 74 75 76 -74
		mu 0 4 51 52 53 50
		f 4 -76 77 78 79
		mu 0 4 53 52 54 55
		f 4 -79 80 81 82
		mu 0 4 55 54 56 57
		f 4 83 84 -82 85
		mu 0 4 58 59 57 56
		f 4 86 -47 87 88
		mu 0 4 60 30 33 61
		f 4 89 90 -88 -50
		mu 0 4 35 62 61 33
		f 4 -90 -53 91 92
		mu 0 4 62 35 37 63
		f 4 93 94 -92 -56
		mu 0 4 39 64 63 37
		f 4 -94 -59 95 96
		mu 0 4 64 39 41 65
		f 4 -96 -62 97 98
		mu 0 4 65 41 43 66
		f 4 -98 -65 99 100
		mu 0 4 66 43 45 67
		f 4 -100 -68 101 102
		mu 0 4 67 45 47 68
		f 4 -102 -71 103 104
		mu 0 4 68 47 49 69
		f 4 -104 -72 105 106
		mu 0 4 69 49 50 70
		f 4 -106 -77 107 108
		mu 0 4 70 50 53 71
		f 4 -108 -80 109 110
		mu 0 4 71 53 55 72
		f 4 -110 -83 111 112
		mu 0 4 72 55 57 73
		f 4 -112 -85 113 114
		mu 0 4 73 57 59 74
		f 4 115 -45 116 -2
		mu 0 4 1 32 31 2
		f 4 -116 -7 117 -48
		mu 0 4 32 1 5 34
		f 4 -118 -10 118 -51
		mu 0 4 34 5 7 36
		f 4 -119 -13 119 -54
		mu 0 4 36 7 9 38
		f 4 -120 -16 120 -57
		mu 0 4 38 9 11 40
		f 4 121 -60 -121 -18
		mu 0 4 13 42 40 11
		f 4 -122 -22 122 -63
		mu 0 4 42 13 15 44
		f 4 -123 -25 123 -66
		mu 0 4 44 15 17 46
		f 4 124 -69 -124 -28
		mu 0 4 19 48 46 17
		f 4 -73 -125 -43 125
		mu 0 4 51 48 19 20
		f 4 -75 -126 -32 126
		mu 0 4 52 51 20 23
		f 4 -78 -127 -35 127
		mu 0 4 54 52 23 25
		f 4 -81 -128 -38 128
		mu 0 4 56 54 25 27
		f 4 129 -86 -129 -40
		mu 0 4 29 58 56 27
		f 4 130 -89 131 132
		mu 0 4 75 60 61 76
		f 4 -132 -91 133 134
		mu 0 4 76 61 62 77
		f 4 -134 -93 135 136
		mu 0 4 77 62 63 78
		f 4 -136 -95 137 138
		mu 0 4 78 63 64 79
		f 4 -138 -97 139 140
		mu 0 4 79 64 65 80
		f 4 -140 -99 141 142
		mu 0 4 80 65 66 81
		f 4 143 144 -142 -101
		mu 0 4 67 82 81 66
		f 4 -144 -103 145 146
		mu 0 4 82 67 68 83
		f 4 -146 -105 147 148
		mu 0 4 83 68 69 84
		f 4 -148 -107 149 150
		mu 0 4 84 69 70 85
		f 4 -150 -109 151 152
		mu 0 4 85 70 71 86
		f 4 -152 -111 153 154
		mu 0 4 86 71 72 87
		f 4 155 156 -154 -113
		mu 0 4 73 88 87 72
		f 4 -156 -115 157 158
		mu 0 4 88 73 74 89
		f 4 159 -133 160 161
		mu 0 4 90 75 76 91
		f 4 -161 -135 162 163
		mu 0 4 91 76 77 92
		f 4 -163 -137 164 165
		mu 0 4 92 77 78 93
		f 4 -165 -139 166 167
		mu 0 4 93 78 79 94
		f 4 -167 -141 168 169
		mu 0 4 94 79 80 95
		f 4 -169 -143 170 171
		mu 0 4 95 80 81 96
		f 4 -171 -145 172 173
		mu 0 4 96 81 82 97
		f 4 -173 -147 174 175
		mu 0 4 97 82 83 98
		f 4 -149 176 177 -175
		mu 0 4 83 84 99 98
		f 4 -151 178 179 -177
		mu 0 4 84 85 100 99
		f 4 -153 180 181 -179
		mu 0 4 85 86 101 100
		f 4 -181 -155 182 183
		mu 0 4 101 86 87 102
		f 4 184 185 -183 -157
		mu 0 4 88 103 102 87
		f 4 -185 -159 186 187
		mu 0 4 103 88 89 104
		f 4 188 189 190 191
		mu 0 4 105 106 107 108
		f 4 192 193 194 -192
		mu 0 4 108 109 110 105
		f 4 195 196 197 -194
		mu 0 4 109 111 112 110
		f 4 198 199 200 -197
		mu 0 4 111 113 114 112
		f 4 201 202 203 -200
		mu 0 4 113 115 116 114
		f 4 204 -203 205 206
		mu 0 4 117 116 115 118
		f 4 207 208 209 -207
		mu 0 4 118 119 120 117
		f 4 210 211 212 -209
		mu 0 4 119 121 122 120
		f 4 -212 213 214 215
		mu 0 4 122 121 123 124
		f 4 216 217 218 219
		mu 0 4 125 126 127 128
		f 4 220 221 222 -218
		mu 0 4 126 129 130 127
		f 4 223 224 225 -222
		mu 0 4 129 131 132 130
		f 4 226 -225 227 228
		mu 0 4 133 132 131 134
		f 4 229 -220 230 -215
		mu 0 4 123 125 128 124
		f 4 231 232 233 234
		mu 0 4 135 136 137 138
		f 4 235 236 237 -233
		mu 0 4 136 139 140 137
		f 4 238 239 240 -237
		mu 0 4 139 141 142 140
		f 4 241 242 243 -240
		mu 0 4 141 143 144 142
		f 4 244 245 246 -243
		mu 0 4 143 145 146 144
		f 4 247 248 249 -246
		mu 0 4 145 147 148 146
		f 4 250 251 252 -249
		mu 0 4 147 149 150 148
		f 4 253 254 255 -252
		mu 0 4 149 151 152 150
		f 4 256 257 258 -255
		mu 0 4 151 153 154 152
		f 4 259 260 -258 261
		mu 0 4 155 156 154 153
		f 4 -260 262 263 264
		mu 0 4 156 155 157 158
		f 4 265 266 267 -264
		mu 0 4 157 159 160 158
		f 4 268 269 270 -267
		mu 0 4 159 161 162 160
		f 4 271 -270 272 273
		mu 0 4 163 162 161 164
		f 4 274 275 -232 276
		mu 0 4 165 166 136 135
		f 4 -236 -276 277 278
		mu 0 4 139 136 166 167
		f 4 279 280 -239 -279
		mu 0 4 167 168 141 139
		f 4 -242 -281 281 282
		mu 0 4 143 141 168 169
		f 4 283 284 -245 -283
		mu 0 4 169 170 145 143
		f 4 285 286 -248 -285
		mu 0 4 170 171 147 145
		f 4 287 288 -251 -287
		mu 0 4 171 172 149 147
		f 4 289 290 -254 -289
		mu 0 4 172 173 151 149
		f 4 291 292 -257 -291
		mu 0 4 173 174 153 151
		f 4 293 294 -262 -293
		mu 0 4 174 175 155 153
		f 4 295 296 -263 -295
		mu 0 4 175 176 157 155
		f 4 297 298 -266 -297
		mu 0 4 176 177 159 157
		f 4 299 300 -269 -299
		mu 0 4 177 178 161 159
		f 4 301 302 -273 -301
		mu 0 4 178 179 164 161
		f 4 -191 303 -234 304
		mu 0 4 108 107 138 137
		f 4 -238 305 -193 -305
		mu 0 4 137 140 109 108
		f 4 -241 306 -196 -306
		mu 0 4 140 142 111 109
		f 4 -244 307 -199 -307
		mu 0 4 142 144 113 111
		f 4 -247 308 -202 -308
		mu 0 4 144 146 115 113
		f 4 -206 -309 -250 309
		mu 0 4 118 115 146 148
		f 4 -253 310 -208 -310
		mu 0 4 148 150 119 118
		f 4 -256 311 -211 -311
		mu 0 4 150 152 121 119
		f 4 -214 -312 -259 312
		mu 0 4 123 121 152 154
		f 4 313 -230 -313 -261
		mu 0 4 156 125 123 154
		f 4 314 -217 -314 -265
		mu 0 4 158 126 125 156
		f 4 315 -221 -315 -268
		mu 0 4 160 129 126 158
		f 4 316 -224 -316 -271
		mu 0 4 162 131 129 160
		f 4 -228 -317 -272 317
		mu 0 4 134 131 162 163
		f 4 318 319 -275 320
		mu 0 4 180 181 166 165
		f 4 321 322 -278 -320
		mu 0 4 181 182 167 166
		f 4 323 324 -280 -323
		mu 0 4 182 183 168 167
		f 4 325 326 -282 -325
		mu 0 4 183 184 169 168
		f 4 327 328 -284 -327
		mu 0 4 184 185 170 169
		f 4 329 330 -286 -329
		mu 0 4 185 186 171 170
		f 4 -288 -331 331 332
		mu 0 4 172 171 186 187
		f 4 333 334 -290 -333
		mu 0 4 187 188 173 172
		f 4 335 336 -292 -335
		mu 0 4 188 189 174 173
		f 4 337 338 -294 -337
		mu 0 4 189 190 175 174
		f 4 339 340 -296 -339
		mu 0 4 190 191 176 175
		f 4 341 342 -298 -341
		mu 0 4 191 192 177 176
		f 4 -300 -343 343 344
		mu 0 4 178 177 192 193
		f 4 345 346 -302 -345
		mu 0 4 193 194 179 178
		f 4 347 348 -319 349
		mu 0 4 195 196 181 180
		f 4 350 351 -322 -349
		mu 0 4 196 197 182 181
		f 4 352 353 -324 -352
		mu 0 4 197 198 183 182
		f 4 354 355 -326 -354
		mu 0 4 198 199 184 183
		f 4 356 357 -328 -356
		mu 0 4 199 200 185 184
		f 4 358 359 -330 -358
		mu 0 4 200 201 186 185
		f 4 360 361 -332 -360
		mu 0 4 201 202 187 186
		f 4 362 363 -334 -362
		mu 0 4 202 203 188 187
		f 4 -364 364 365 -336
		mu 0 4 188 203 204 189
		f 4 -366 366 367 -338
		mu 0 4 189 204 205 190
		f 4 -368 368 369 -340
		mu 0 4 190 205 206 191
		f 4 370 371 -342 -370
		mu 0 4 206 207 192 191
		f 4 -344 -372 372 373
		mu 0 4 193 192 207 208
		f 4 374 375 -346 -374
		mu 0 4 208 209 194 193
		f 4 376 -4 377 -189
		mu 0 4 210 211 212 213
		f 4 -378 -3 378 -190
		mu 0 4 214 215 216 217
		f 4 379 -5 -377 -195
		mu 0 4 218 219 211 210
		f 4 380 -8 -380 -198
		mu 0 4 220 221 219 218
		f 4 381 -11 -381 -201
		mu 0 4 222 223 221 220
		f 4 382 -14 -382 -204
		mu 0 4 224 225 223 222
		f 4 383 -19 -383 -205
		mu 0 4 226 227 225 224
		f 4 384 -20 -384 -210
		mu 0 4 228 229 227 226
		f 4 385 -23 -385 -213
		mu 0 4 230 231 229 228
		f 4 386 -26 -386 -216
		mu 0 4 232 233 231 230
		f 4 387 -30 388 -219
		mu 0 4 234 235 236 237
		f 4 389 -33 -388 -223
		mu 0 4 238 239 235 234
		f 4 390 -36 -390 -226
		mu 0 4 240 241 239 238
		f 4 391 -41 -391 -227
		mu 0 4 242 243 241 240
		f 4 392 -39 -392 -229
		mu 0 4 244 245 246 247
		f 4 -389 -42 -387 -231
		mu 0 4 237 236 233 232
		f 4 393 -44 394 -235
		mu 0 4 248 249 250 251
		f 4 395 -84 396 -274
		mu 0 4 252 253 254 255
		f 4 -395 -87 397 -277
		mu 0 4 251 250 256 257
		f 4 398 -114 -396 -303
		mu 0 4 258 259 253 252
		f 4 -379 -117 -394 -304
		mu 0 4 217 216 249 248
		f 4 -397 -130 -393 -318
		mu 0 4 255 254 245 244
		f 4 -398 -131 399 -321
		mu 0 4 257 256 260 261
		f 4 400 -158 -399 -347
		mu 0 4 262 263 259 258
		f 4 401 -162 402 -348
		mu 0 4 264 265 266 267
		f 4 -400 -160 -402 -350
		mu 0 4 261 260 268 269
		f 4 -403 -164 403 -351
		mu 0 4 267 266 270 271
		f 4 -404 -166 404 -353
		mu 0 4 271 270 272 273
		f 4 -405 -168 405 -355
		mu 0 4 273 272 274 275
		f 4 -406 -170 406 -357
		mu 0 4 275 274 276 277
		f 4 -407 -172 407 -359
		mu 0 4 277 276 278 279
		f 4 -408 -174 408 -361
		mu 0 4 279 278 280 281
		f 4 -409 -176 409 -363
		mu 0 4 281 280 282 283
		f 4 -410 -178 410 -365
		mu 0 4 283 282 284 285
		f 4 -411 -180 411 -367
		mu 0 4 285 284 286 287
		f 4 -412 -182 412 -369
		mu 0 4 287 286 288 289
		f 4 -413 -184 413 -371
		mu 0 4 289 288 290 291
		f 4 -414 -186 414 -373
		mu 0 4 291 290 292 293
		f 4 -415 -188 415 -375
		mu 0 4 293 292 294 295
		f 4 -416 -187 -401 -376
		mu 0 4 296 297 263 262
		f 4 416 417 418 419
		mu 0 4 298 299 300 301
		f 4 420 421 -419 422
		mu 0 4 302 303 301 300
		f 4 423 424 -421 425
		mu 0 4 304 305 303 302
		f 4 -424 426 427 428
		mu 0 4 305 304 306 307
		f 4 429 430 431 432
		mu 0 4 308 309 310 311
		f 4 433 434 435 436
		mu 0 4 312 313 314 315
		f 4 437 438 439 440
		mu 0 4 316 317 318 319
		f 4 441 442 443 444
		mu 0 4 320 321 322 323
		f 4 -442 445 446 447
		mu 0 4 321 320 324 325
		f 4 448 449 -420 450
		mu 0 4 326 327 298 301
		f 4 451 452 -451 -422
		mu 0 4 303 328 326 301
		f 4 453 454 -452 -425
		mu 0 4 305 329 328 303
		f 4 -454 -429 455 456
		mu 0 4 329 305 307 330
		f 4 457 458 459 -431
		mu 0 4 309 331 332 310
		f 4 -436 460 461 462
		mu 0 4 315 314 333 334
		f 4 -440 463 464 465
		mu 0 4 319 318 335 336
		f 4 466 467 468 -443
		mu 0 4 321 337 338 322
		f 4 469 -467 -448 470
		mu 0 4 339 337 321 325
		f 4 471 -471 472 473
		mu 0 4 340 339 325 341
		f 4 474 475 -473 -447
		mu 0 4 324 342 341 325
		f 4 476 -474 477 478
		mu 0 4 343 340 341 344
		f 4 -478 -476 479 480
		mu 0 4 344 341 342 345
		f 4 -481 481 482 483
		mu 0 4 344 345 346 347
		f 4 484 485 -479 -484
		mu 0 4 347 348 343 344
		f 4 486 487 -483 488
		mu 0 4 349 350 347 346
		f 4 -485 -488 489 490
		mu 0 4 348 347 350 351
		f 4 491 492 -487 493
		mu 0 4 352 353 350 349
		f 4 494 -490 -493 495
		mu 0 4 354 351 350 353
		f 4 496 -449 497 498
		mu 0 4 355 327 326 356
		f 4 -498 -453 499 500
		mu 0 4 356 326 328 357
		f 4 -500 -455 501 502
		mu 0 4 357 328 329 358
		f 4 -502 -457 503 504
		mu 0 4 358 329 330 359
		f 4 -459 505 506 507
		mu 0 4 332 331 360 361
		f 4 -462 508 509 510
		mu 0 4 334 333 362 363
		f 4 -465 511 512 513
		mu 0 4 336 335 364 365
		f 4 -468 514 515 516
		mu 0 4 338 337 366 367
		f 4 -515 -470 517 518
		mu 0 4 366 337 339 368
		f 4 -518 -472 519 520
		mu 0 4 368 339 340 369
		f 4 -520 -477 521 522
		mu 0 4 369 340 343 370
		f 4 -522 -486 523 524
		mu 0 4 370 343 348 371
		f 4 -524 -491 525 526
		mu 0 4 371 348 351 372
		f 4 -526 -495 527 528
		mu 0 4 372 351 354 373
		f 4 529 -499 530 531
		mu 0 4 374 355 356 375
		f 4 -531 -501 532 533
		mu 0 4 375 356 357 376
		f 4 -533 -503 534 535
		mu 0 4 376 357 358 377
		f 4 -535 -505 536 537
		mu 0 4 377 358 359 378
		f 4 -507 538 539 540
		mu 0 4 361 360 379 380
		f 4 -510 541 542 543
		mu 0 4 363 362 381 382
		f 4 -513 544 545 546
		mu 0 4 365 364 383 384
		f 4 -516 547 548 549
		mu 0 4 367 366 385 386
		f 4 -548 -519 550 551
		mu 0 4 385 366 368 387
		f 4 -551 -521 552 553
		mu 0 4 387 368 369 388
		f 4 -553 -523 554 555
		mu 0 4 388 369 370 389
		f 4 -555 -525 556 557
		mu 0 4 389 370 371 390
		f 4 -557 -527 558 559
		mu 0 4 390 371 372 391
		f 4 -559 -529 560 561
		mu 0 4 391 372 373 392
		f 4 562 -532 563 564
		mu 0 4 393 374 375 394
		f 4 -564 -534 565 566
		mu 0 4 394 375 376 395
		f 4 -566 -536 567 568
		mu 0 4 395 376 377 396
		f 4 -568 -538 569 570
		mu 0 4 396 377 378 397
		f 4 -540 571 572 573
		mu 0 4 380 379 398 399
		f 4 -543 574 575 576
		mu 0 4 382 381 400 401
		f 4 -546 577 578 579
		mu 0 4 384 383 402 403
		f 4 580 581 582 -549
		mu 0 4 385 404 405 386
		f 4 583 -439 584 -444
		mu 0 4 322 318 317 323
		f 4 585 -464 -584 -469
		mu 0 4 338 335 318 322
		f 4 -512 -586 -517 586
		mu 0 4 364 335 338 367
		f 4 -545 -587 -550 587
		mu 0 4 383 364 367 386
		f 4 588 -578 -588 -583
		mu 0 4 405 402 383 386
		f 4 -430 589 -437 590
		mu 0 4 309 308 312 315
		f 4 -458 -591 -463 591
		mu 0 4 331 309 315 334
		f 4 -506 -592 -511 592
		mu 0 4 360 331 334 363
		f 4 -539 -593 -544 593
		mu 0 4 379 360 363 382
		f 4 -572 -594 -577 594
		mu 0 4 398 379 382 401
		f 4 -435 595 -441 596
		mu 0 4 314 313 316 319
		f 4 -461 -597 -466 597
		mu 0 4 333 314 319 336
		f 4 -509 -598 -514 598
		mu 0 4 362 333 336 365
		f 4 -542 -599 -547 599
		mu 0 4 381 362 365 384
		f 4 -575 -600 -580 600
		mu 0 4 400 381 384 403
		f 4 601 -428 602 -432
		mu 0 4 310 307 306 311
		f 4 603 -456 -602 -460
		mu 0 4 332 330 307 310
		f 4 -504 -604 -508 604
		mu 0 4 359 330 332 361
		f 4 -537 -605 -541 605
		mu 0 4 378 359 361 380
		f 4 -570 -606 -574 606
		mu 0 4 397 378 380 399
		f 4 -581 -552 607 608
		mu 0 4 404 385 387 406
		f 4 -608 -554 609 610
		mu 0 4 406 387 388 407
		f 4 -610 -556 611 612
		mu 0 4 407 388 389 408
		f 4 -612 -558 613 614
		mu 0 4 408 389 390 409
		f 4 -614 -560 615 616
		mu 0 4 409 390 391 410
		f 4 -616 -562 617 618
		mu 0 4 410 391 392 411
		f 4 619 620 621 622
		mu 0 4 412 413 414 415
		f 4 623 -621 624 625
		mu 0 4 416 414 413 417
		f 4 626 -626 627 628
		mu 0 4 418 416 417 419
		f 4 629 630 631 -629
		mu 0 4 419 420 421 418
		f 4 632 633 634 635
		mu 0 4 422 423 424 425
		f 4 636 637 638 639
		mu 0 4 426 427 428 429
		f 4 640 641 642 643
		mu 0 4 430 431 432 433
		f 4 644 645 646 647
		mu 0 4 434 435 436 437
		f 4 648 649 650 -648
		mu 0 4 437 438 439 434
		f 4 651 -620 652 653
		mu 0 4 440 413 412 441
		f 4 -625 -652 654 655
		mu 0 4 417 413 440 442
		f 4 -628 -656 656 657
		mu 0 4 419 417 442 443
		f 4 658 659 -630 -658
		mu 0 4 443 444 420 419
		f 4 -635 660 661 662
		mu 0 4 425 424 445 446
		f 4 663 664 665 -638
		mu 0 4 427 447 448 428
		f 4 666 667 668 -642
		mu 0 4 431 449 450 432
		f 4 -647 669 670 671
		mu 0 4 437 436 451 452
		f 4 672 -649 -672 673
		mu 0 4 453 438 437 452
		f 4 674 675 -673 676
		mu 0 4 454 455 438 453
		f 4 -650 -676 677 678
		mu 0 4 439 438 455 456
		f 4 679 680 -675 681
		mu 0 4 457 458 455 454
		f 4 682 683 -678 -681
		mu 0 4 458 459 456 455
		f 4 684 685 686 -683
		mu 0 4 458 460 461 459
		f 4 -685 -680 687 688
		mu 0 4 460 458 457 462
		f 4 689 -686 690 691
		mu 0 4 463 461 460 464
		f 4 692 693 -691 -689
		mu 0 4 462 465 464 460
		f 4 694 -692 695 696
		mu 0 4 466 463 464 467
		f 4 697 -696 -694 698
		mu 0 4 468 467 464 465
		f 4 699 700 -654 701
		mu 0 4 469 470 440 441
		f 4 702 703 -655 -701
		mu 0 4 470 471 442 440
		f 4 704 705 -657 -704
		mu 0 4 471 472 443 442
		f 4 706 707 -659 -706
		mu 0 4 472 473 444 443
		f 4 708 709 710 -662
		mu 0 4 445 474 475 446
		f 4 711 712 713 -665
		mu 0 4 447 476 477 448
		f 4 714 715 716 -668
		mu 0 4 449 478 479 450
		f 4 717 718 719 -671
		mu 0 4 451 480 481 452
		f 4 720 721 -674 -720
		mu 0 4 481 482 453 452
		f 4 722 723 -677 -722
		mu 0 4 482 483 454 453
		f 4 724 725 -682 -724
		mu 0 4 483 484 457 454
		f 4 726 727 -688 -726
		mu 0 4 484 485 462 457
		f 4 728 729 -693 -728
		mu 0 4 485 486 465 462
		f 4 730 731 -699 -730
		mu 0 4 486 487 468 465
		f 4 732 733 -700 734
		mu 0 4 488 489 470 469
		f 4 735 736 -703 -734
		mu 0 4 489 490 471 470
		f 4 737 738 -705 -737
		mu 0 4 490 491 472 471
		f 4 739 740 -707 -739
		mu 0 4 491 492 473 472
		f 4 741 742 743 -710
		mu 0 4 474 493 494 475
		f 4 744 745 746 -713
		mu 0 4 476 495 496 477
		f 4 747 748 749 -716
		mu 0 4 478 497 498 479
		f 4 750 751 752 -719
		mu 0 4 480 499 500 481
		f 4 753 754 -721 -753
		mu 0 4 500 501 482 481
		f 4 755 756 -723 -755
		mu 0 4 501 502 483 482
		f 4 757 758 -725 -757
		mu 0 4 502 503 484 483
		f 4 759 760 -727 -759
		mu 0 4 503 504 485 484
		f 4 761 762 -729 -761
		mu 0 4 504 505 486 485
		f 4 763 764 -731 -763
		mu 0 4 505 506 487 486
		f 4 765 766 -733 767
		mu 0 4 507 508 489 488
		f 4 768 769 -736 -767
		mu 0 4 508 509 490 489
		f 4 770 771 -738 -770
		mu 0 4 509 510 491 490
		f 4 772 773 -740 -772
		mu 0 4 510 511 492 491
		f 4 774 775 776 -743
		mu 0 4 493 512 513 494
		f 4 777 778 779 -746
		mu 0 4 495 514 515 496
		f 4 780 781 782 -749
		mu 0 4 497 516 517 498
		f 4 -752 783 784 785
		mu 0 4 500 499 518 519
		f 4 -646 786 -643 787
		mu 0 4 436 435 433 432
		f 4 -670 -788 -669 788
		mu 0 4 451 436 432 450
		f 4 789 -718 -789 -717
		mu 0 4 479 480 451 450
		f 4 790 -751 -790 -750
		mu 0 4 498 499 480 479
		f 4 -784 -791 -783 791
		mu 0 4 518 499 498 517
		f 4 792 -637 793 -636
		mu 0 4 425 427 426 422
		f 4 794 -664 -793 -663
		mu 0 4 446 447 427 425
		f 4 795 -712 -795 -711
		mu 0 4 475 476 447 446
		f 4 796 -745 -796 -744
		mu 0 4 494 495 476 475
		f 4 797 -778 -797 -777
		mu 0 4 513 514 495 494
		f 4 798 -641 799 -639
		mu 0 4 428 431 430 429
		f 4 800 -667 -799 -666
		mu 0 4 448 449 431 428
		f 4 801 -715 -801 -714
		mu 0 4 477 478 449 448
		f 4 802 -748 -802 -747
		mu 0 4 496 497 478 477
		f 4 803 -781 -803 -780
		mu 0 4 515 516 497 496
		f 4 -634 804 -631 805
		mu 0 4 424 423 421 420
		f 4 -661 -806 -660 806
		mu 0 4 445 424 420 444
		f 4 807 -709 -807 -708
		mu 0 4 473 474 445 444
		f 4 808 -742 -808 -741
		mu 0 4 492 493 474 473
		f 4 809 -775 -809 -774
		mu 0 4 511 512 493 492
		f 4 810 811 -754 -786
		mu 0 4 519 520 501 500
		f 4 812 813 -756 -812
		mu 0 4 520 521 502 501
		f 4 814 815 -758 -814
		mu 0 4 521 522 503 502
		f 4 816 817 -760 -816
		mu 0 4 522 523 504 503
		f 4 818 819 -762 -818
		mu 0 4 523 524 505 504
		f 4 820 821 -764 -820
		mu 0 4 524 525 506 505
		f 4 822 -418 823 -622
		mu 0 4 526 527 528 529
		f 4 -824 -417 824 -623
		mu 0 4 530 531 532 533
		f 4 825 -423 -823 -624
		mu 0 4 534 535 527 526
		f 4 826 -426 -826 -627
		mu 0 4 536 537 535 534
		f 4 827 -427 -827 -632
		mu 0 4 538 539 537 536
		f 4 828 -433 829 -633
		mu 0 4 540 541 542 543
		f 4 830 -434 831 -640
		mu 0 4 544 545 546 547
		f 4 832 -438 833 -644
		mu 0 4 548 549 550 551
		f 4 834 -445 835 -645
		mu 0 4 552 553 554 555
		f 4 836 -446 -835 -651
		mu 0 4 556 557 553 552
		f 4 -825 -450 837 -653
		mu 0 4 533 532 558 559
		f 4 838 -475 -837 -679
		mu 0 4 560 561 557 556
		f 4 839 -480 -839 -684
		mu 0 4 562 563 561 560
		f 4 840 -482 -840 -687
		mu 0 4 564 565 563 562
		f 4 841 -489 -841 -690
		mu 0 4 566 567 565 564
		f 4 842 -494 -842 -695
		mu 0 4 568 569 567 566
		f 4 843 -492 -843 -697
		mu 0 4 570 571 572 573
		f 4 844 -496 -844 -698
		mu 0 4 574 575 571 570
		f 4 -838 -497 845 -702
		mu 0 4 559 558 576 577
		f 4 846 -528 -845 -732
		mu 0 4 578 579 575 574
		f 4 -846 -530 847 -735
		mu 0 4 577 576 580 581
		f 4 848 -561 -847 -765
		mu 0 4 582 583 579 578
		f 4 849 -565 850 -766
		mu 0 4 584 585 586 587
		f 4 -848 -563 -850 -768
		mu 0 4 581 580 588 589
		f 4 -851 -567 851 -769
		mu 0 4 587 586 590 591
		f 4 -852 -569 852 -771
		mu 0 4 591 590 592 593
		f 4 -853 -571 853 -773
		mu 0 4 593 592 594 595
		f 4 854 -573 855 -776
		mu 0 4 596 597 598 599
		f 4 856 -576 857 -779
		mu 0 4 600 601 602 603
		f 4 858 -579 859 -782
		mu 0 4 604 605 606 607
		f 4 860 -582 861 -785
		mu 0 4 608 609 610 611
		f 4 -836 -585 -833 -787
		mu 0 4 555 554 549 548
		f 4 -860 -589 -861 -792
		mu 0 4 607 606 609 608
		f 4 -832 -590 -829 -794
		mu 0 4 547 546 541 540
		f 4 -856 -595 -857 -798
		mu 0 4 599 598 601 600
		f 4 -834 -596 -831 -800
		mu 0 4 551 550 545 544
		f 4 -858 -601 -859 -804
		mu 0 4 603 602 605 604
		f 4 -830 -603 -828 -805
		mu 0 4 543 542 539 538
		f 4 -854 -607 -855 -810
		mu 0 4 595 594 597 596
		f 4 -862 -609 862 -811
		mu 0 4 611 610 612 613
		f 4 -863 -611 863 -813
		mu 0 4 613 612 614 615
		f 4 -864 -613 864 -815
		mu 0 4 615 614 616 617
		f 4 -865 -615 865 -817
		mu 0 4 617 616 618 619
		f 4 -866 -617 866 -819
		mu 0 4 619 618 620 621
		f 4 -867 -619 867 -821
		mu 0 4 621 620 622 623
		f 4 -868 -618 -849 -822
		mu 0 4 624 625 583 582
		f 4 868 869 870 871
		mu 0 4 626 627 628 629
		f 4 872 873 874 -869
		mu 0 4 626 630 631 627
		f 4 875 876 877 -874
		mu 0 4 630 632 633 631
		f 4 878 879 880 -870
		mu 0 4 627 634 635 628
		f 4 881 882 -879 -875
		mu 0 4 631 636 634 627
		f 4 883 884 -882 -878
		mu 0 4 633 637 636 631
		f 4 -872 885 886 887
		mu 0 4 626 629 638 639
		f 4 -873 -888 888 889
		mu 0 4 630 626 639 640
		f 4 -876 -890 890 891
		mu 0 4 632 630 640 641
		f 4 892 893 894 -887
		mu 0 4 638 642 643 639
		f 4 -895 895 896 -889
		mu 0 4 639 643 644 640
		f 4 -897 897 898 -891
		mu 0 4 640 644 645 641
		f 4 899 900 901 -894
		mu 0 4 642 646 647 643
		f 4 -902 902 903 -896
		mu 0 4 643 647 648 644
		f 4 -904 904 905 -898
		mu 0 4 644 648 649 645
		f 4 906 907 908 -901
		mu 0 4 646 650 651 647
		f 4 -909 909 910 -903
		mu 0 4 647 651 652 648
		f 4 -911 911 912 -905
		mu 0 4 648 652 653 649
		f 4 913 914 915 -908
		mu 0 4 650 654 655 651
		f 4 -916 916 917 -910
		mu 0 4 651 655 656 652
		f 4 -918 918 919 -912
		mu 0 4 652 656 657 653
		f 4 920 921 922 923
		mu 0 4 658 659 660 661
		f 4 -923 924 925 926
		mu 0 4 661 660 662 663
		f 4 -926 927 928 929
		mu 0 4 663 662 664 665
		f 4 930 931 932 933
		mu 0 4 666 667 668 669
		f 4 -933 934 935 936
		mu 0 4 669 668 670 671
		f 4 -936 937 938 939
		mu 0 4 671 670 672 673
		f 4 940 941 942 943
		mu 0 4 674 675 676 677
		f 4 -943 944 945 946
		mu 0 4 677 676 678 679
		f 4 -946 947 948 949
		mu 0 4 679 678 680 681
		f 4 950 951 952 953
		mu 0 4 682 683 684 685
		f 4 -953 954 955 956
		mu 0 4 685 684 686 687
		f 4 -956 957 958 959
		mu 0 4 687 686 688 689
		f 4 960 961 962 -952
		mu 0 4 683 690 691 684
		f 4 -963 963 964 -955
		mu 0 4 684 691 692 686
		f 4 -965 965 966 -958
		mu 0 4 686 692 693 688
		f 4 967 968 969 970
		mu 0 4 694 695 696 697
		f 4 -970 971 972 973
		mu 0 4 697 696 698 699
		f 4 -973 974 975 976
		mu 0 4 699 698 700 701
		f 4 977 -971 978 -962
		mu 0 4 690 702 703 691
		f 4 -979 -974 979 -964
		mu 0 4 691 703 704 692
		f 4 -980 -977 980 -966
		mu 0 4 692 704 705 693
		f 4 981 -954 982 -942
		mu 0 4 675 682 685 676
		f 4 -983 -957 983 -945
		mu 0 4 676 685 687 678
		f 4 -984 -960 984 -948
		mu 0 4 678 687 689 680
		f 4 985 -944 986 -932
		mu 0 4 667 674 677 668
		f 4 -987 -947 987 -935
		mu 0 4 668 677 679 670
		f 4 -988 -950 988 -938
		mu 0 4 670 679 681 672
		f 4 989 -934 990 -922
		mu 0 4 659 666 669 660
		f 4 -991 -937 991 -925
		mu 0 4 660 669 671 662
		f 4 -992 -940 992 -928
		mu 0 4 662 671 673 664
		f 4 993 -924 994 -915
		mu 0 4 654 658 661 655
		f 4 -995 -927 995 -917
		mu 0 4 655 661 663 656
		f 4 -996 -930 996 -919
		mu 0 4 656 663 665 657
		f 4 997 998 999 -969
		mu 0 4 695 706 707 696
		f 4 -1000 1000 1001 -972
		mu 0 4 696 707 708 698
		f 4 -1002 1002 1003 -975
		mu 0 4 698 708 709 700
		f 4 1004 1005 1006 -999
		mu 0 4 706 710 711 707
		f 4 -1007 1007 1008 -1001
		mu 0 4 707 711 712 708
		f 4 -1003 -1009 1009 1010
		mu 0 4 709 708 712 713
		f 4 -1006 1011 1012 1013
		mu 0 4 711 710 714 715
		f 4 1014 1015 -1013 1016
		mu 0 4 716 717 715 714
		f 4 1017 1018 -1015 1019
		mu 0 4 718 719 717 716
		f 4 -1008 -1014 1020 1021
		mu 0 4 712 711 715 720
		f 4 -1021 -1016 1022 1023
		mu 0 4 720 715 717 721
		f 4 -1023 -1019 1024 1025
		mu 0 4 721 717 719 722;
	setAttr ".fc[500:999]"
		f 4 -1010 -1022 1026 1027
		mu 0 4 713 712 720 723
		f 4 -1027 -1024 1028 1029
		mu 0 4 723 720 721 724
		f 4 -1029 -1026 1030 1031
		mu 0 4 724 721 722 725
		f 4 -1018 1032 1033 1034
		mu 0 4 719 718 726 727
		f 4 1035 1036 -1034 1037
		mu 0 4 728 729 727 726
		f 4 -1036 1038 1039 1040
		mu 0 4 729 728 730 731
		f 4 -1040 1041 1042 1043
		mu 0 4 731 730 732 733
		f 4 -1043 1044 1045 1046
		mu 0 4 733 732 734 735
		f 4 -1046 1047 1048 1049
		mu 0 4 735 734 736 737
		f 4 1050 -1049 1051 -880
		mu 0 4 634 737 736 635
		f 4 -1025 -1035 1052 1053
		mu 0 4 722 719 727 738
		f 4 -1053 -1037 1054 1055
		mu 0 4 738 727 729 739
		f 4 -1055 -1041 1056 1057
		mu 0 4 739 729 731 740
		f 4 -1031 -1054 1058 1059
		mu 0 4 725 722 738 741
		f 4 -1059 -1056 1060 1061
		mu 0 4 741 738 739 742
		f 4 -1061 -1058 1062 1063
		mu 0 4 742 739 740 743
		f 4 -1057 -1044 1064 1065
		mu 0 4 740 731 733 744
		f 4 -1065 -1047 1066 1067
		mu 0 4 744 733 735 745
		f 4 -1067 -1050 1068 1069
		mu 0 4 745 735 737 746
		f 4 -1069 -1051 -883 1070
		mu 0 4 746 737 634 636
		f 4 -1063 -1066 1071 1072
		mu 0 4 743 740 744 747
		f 4 -1072 -1068 1073 1074
		mu 0 4 747 744 745 748
		f 4 -1074 -1070 1075 1076
		mu 0 4 748 745 746 749
		f 4 -1076 -1071 -885 1077
		mu 0 4 749 746 636 637
		f 4 1078 1079 1080 1081
		mu 0 4 750 751 752 753
		f 4 1082 1083 1084 1085
		mu 0 4 754 755 756 757
		f 4 1086 1087 1088 1089
		mu 0 4 758 759 760 761
		f 4 1090 -1082 1091 1092
		mu 0 4 762 750 753 763
		f 4 -1084 1093 1094 1095
		mu 0 4 756 755 764 765
		f 4 -1088 1096 1097 1098
		mu 0 4 760 759 766 767
		f 4 1099 1100 1101 -1080
		mu 0 4 751 768 769 752
		f 4 1102 1103 1104 -1086
		mu 0 4 757 770 771 754
		f 4 1105 1106 1107 -1090
		mu 0 4 761 772 773 758
		f 4 -1101 1108 1109 1110
		mu 0 4 769 768 774 775
		f 4 -1104 1111 1112 1113
		mu 0 4 771 770 776 777
		f 4 1114 -1107 1115 1116
		mu 0 4 778 773 772 779
		f 4 -1110 1117 1118 1119
		mu 0 4 775 774 780 781
		f 4 -1113 1120 1121 1122
		mu 0 4 777 776 782 783
		f 4 1123 -1117 1124 1125
		mu 0 4 784 778 779 785
		f 4 -1119 1126 1127 1128
		mu 0 4 781 780 786 787
		f 4 -1122 1129 1130 1131
		mu 0 4 783 782 788 789
		f 4 1132 -1126 1133 1134
		mu 0 4 790 784 785 791
		f 4 -1128 1135 1136 1137
		mu 0 4 787 786 792 793
		f 4 -1131 1138 1139 1140
		mu 0 4 789 788 794 795
		f 4 1141 -1135 1142 1143
		mu 0 4 796 790 791 797
		f 4 1144 1145 1146 1147
		mu 0 4 798 799 800 801
		f 4 1148 1149 1150 1151
		mu 0 4 802 803 804 805
		f 4 1152 1153 1154 1155
		mu 0 4 806 807 808 809
		f 4 1156 1157 1158 1159
		mu 0 4 810 811 812 813
		f 4 1160 1161 1162 1163
		mu 0 4 814 815 816 817
		f 4 1164 1165 1166 1167
		mu 0 4 818 819 820 821
		f 4 1168 1169 1170 1171
		mu 0 4 822 823 824 825
		f 4 1172 1173 1174 1175
		mu 0 4 826 827 828 829
		f 4 1176 1177 1178 1179
		mu 0 4 830 831 832 833
		f 4 1180 1181 1182 1183
		mu 0 4 834 835 836 837
		f 4 1184 1185 1186 1187
		mu 0 4 838 839 840 841
		f 4 1188 1189 1190 1191
		mu 0 4 842 843 844 845
		f 4 -1183 1192 1193 1194
		mu 0 4 837 836 846 847
		f 4 -1187 1195 1196 1197
		mu 0 4 841 840 848 849
		f 4 1198 -1192 1199 1200
		mu 0 4 850 842 845 851
		f 4 1201 1202 1203 1204
		mu 0 4 852 853 854 855
		f 4 1205 1206 1207 1208
		mu 0 4 856 857 858 859
		f 4 1209 1210 1211 1212
		mu 0 4 860 861 862 863
		f 4 -1194 1213 -1202 1214
		mu 0 4 847 846 864 865
		f 4 -1197 1215 -1206 1216
		mu 0 4 849 848 866 867
		f 4 1217 -1201 1218 -1211
		mu 0 4 868 850 851 869
		f 4 -1171 1219 -1181 1220
		mu 0 4 825 824 835 834
		f 4 -1175 1221 -1185 1222
		mu 0 4 829 828 839 838
		f 4 1223 -1180 1224 -1190
		mu 0 4 843 830 833 844
		f 4 -1159 1225 -1169 1226
		mu 0 4 813 812 823 822
		f 4 -1163 1227 -1173 1228
		mu 0 4 817 816 827 826
		f 4 1229 -1168 1230 -1178
		mu 0 4 831 818 821 832
		f 4 -1147 1231 -1157 1232
		mu 0 4 801 800 811 810
		f 4 -1151 1233 -1161 1234
		mu 0 4 805 804 815 814
		f 4 1235 -1156 1236 -1166
		mu 0 4 819 806 809 820
		f 4 -1137 1237 -1145 1238
		mu 0 4 793 792 799 798
		f 4 -1140 1239 -1149 1240
		mu 0 4 795 794 803 802
		f 4 1241 -1144 1242 -1154
		mu 0 4 807 796 797 808
		f 4 -1204 1243 1244 1245
		mu 0 4 855 854 870 871
		f 4 -1208 1246 1247 1248
		mu 0 4 859 858 872 873
		f 4 1249 -1213 1250 1251
		mu 0 4 874 860 863 875
		f 4 -1245 1252 1253 1254
		mu 0 4 871 870 876 877
		f 4 -1248 1255 1256 1257
		mu 0 4 873 872 878 879
		f 4 1258 1259 1260 -1252
		mu 0 4 875 880 881 874
		f 4 1261 1262 1263 -1254
		mu 0 4 876 882 883 877
		f 4 1264 -1263 1265 1266
		mu 0 4 884 883 882 885
		f 4 1267 -1267 1268 1269
		mu 0 4 886 884 885 887
		f 4 1270 1271 1272 -1257
		mu 0 4 878 888 889 879
		f 4 1273 1274 1275 -1272
		mu 0 4 888 890 891 889
		f 4 1276 1277 1278 -1275
		mu 0 4 890 892 893 891
		f 4 1279 1280 1281 -1260
		mu 0 4 880 894 895 881
		f 4 1282 1283 1284 -1281
		mu 0 4 894 896 897 895
		f 4 1285 1286 1287 -1284
		mu 0 4 896 898 899 897
		f 4 1288 1289 1290 -1270
		mu 0 4 887 900 901 886
		f 4 1291 -1290 1292 1293
		mu 0 4 902 901 900 903
		f 4 1294 1295 1296 -1294
		mu 0 4 903 904 905 902
		f 4 1297 1298 1299 -1296
		mu 0 4 904 906 907 905
		f 4 1300 1301 1302 -1299
		mu 0 4 906 908 909 907
		f 4 1303 1304 1305 -1302
		mu 0 4 908 910 911 909
		f 4 1306 -1093 1307 -1305
		mu 0 4 910 762 763 911
		f 4 1308 1309 1310 -1278
		mu 0 4 892 912 913 893
		f 4 1311 1312 1313 -1310
		mu 0 4 912 914 915 913
		f 4 1314 1315 1316 -1313
		mu 0 4 914 916 917 915
		f 4 1317 1318 1319 -1287
		mu 0 4 898 918 919 899
		f 4 1320 1321 1322 -1319
		mu 0 4 918 920 921 919
		f 4 1323 1324 1325 -1322
		mu 0 4 920 922 923 921
		f 4 1326 1327 1328 -1316
		mu 0 4 916 924 925 917
		f 4 1329 1330 1331 -1328
		mu 0 4 924 926 927 925
		f 4 1332 1333 1334 -1331
		mu 0 4 926 928 929 927
		f 4 1335 -1095 1336 -1334
		mu 0 4 928 765 764 929
		f 4 1337 1338 1339 -1325
		mu 0 4 922 930 931 923
		f 4 1340 1341 1342 -1339
		mu 0 4 930 932 933 931
		f 4 1343 1344 1345 -1342
		mu 0 4 932 934 935 933
		f 4 1346 -1098 1347 -1345
		mu 0 4 934 767 766 935
		f 4 1348 1349 -871 1350
		mu 0 4 936 937 938 939
		f 4 1351 1352 1353 -1089
		mu 0 4 940 941 942 943
		f 4 1354 -1351 -881 1355
		mu 0 4 944 936 939 945
		f 4 1356 -1352 -1099 1357
		mu 0 4 946 941 940 947
		f 4 1358 1359 -886 -1350
		mu 0 4 937 948 949 938
		f 4 -1354 1360 1361 -1106
		mu 0 4 943 942 950 951
		f 4 1362 1363 -893 -1360
		mu 0 4 948 952 953 949
		f 4 -1362 1364 1365 -1116
		mu 0 4 951 950 954 955
		f 4 1366 1367 -900 -1364
		mu 0 4 952 956 957 953
		f 4 -1366 1368 1369 -1125
		mu 0 4 955 954 958 959
		f 4 1370 1371 -907 -1368
		mu 0 4 956 960 961 957
		f 4 1372 1373 -913 1374
		mu 0 4 962 958 963 964
		f 4 1375 1376 -914 -1372
		mu 0 4 960 965 966 961
		f 4 1377 -1375 -920 1378
		mu 0 4 967 962 964 968
		f 4 1379 1380 -921 1381
		mu 0 4 969 970 971 972
		f 4 1382 1383 -929 1384
		mu 0 4 973 974 975 976
		f 4 1385 1386 -931 1387
		mu 0 4 977 978 979 980
		f 4 1388 1389 -939 1390
		mu 0 4 981 982 983 984
		f 4 1391 1392 -941 1393
		mu 0 4 985 986 987 988
		f 4 1394 1395 -949 1396
		mu 0 4 989 990 991 992
		f 4 1397 1398 -951 1399
		mu 0 4 993 994 995 996
		f 4 1400 1401 -959 1402
		mu 0 4 997 998 999 1000
		f 4 1403 1404 -961 -1399
		mu 0 4 994 1001 1002 995
		f 4 1405 -1403 -967 1406
		mu 0 4 1003 997 1000 1004
		f 4 1407 1408 -968 1409
		mu 0 4 1005 1006 1007 1008
		f 4 1410 1411 -976 1412
		mu 0 4 1009 1010 1011 1012
		f 4 1413 -1410 -978 -1405
		mu 0 4 1001 1013 1014 1002
		f 4 1414 -1407 -981 -1412
		mu 0 4 1015 1003 1004 1016
		f 4 1415 -1400 -982 -1393
		mu 0 4 986 993 996 987
		f 4 1416 -1397 -985 -1402
		mu 0 4 998 989 992 999
		f 4 1417 -1394 -986 -1387
		mu 0 4 978 985 988 979
		f 4 1418 -1391 -989 -1396
		mu 0 4 990 981 984 991
		f 4 1419 -1388 -990 -1381
		mu 0 4 970 977 980 971
		f 4 1420 -1385 -993 -1390
		mu 0 4 982 973 976 983
		f 4 1421 -1382 -994 -1377
		mu 0 4 965 969 972 966
		f 4 1422 -1379 -997 -1384
		mu 0 4 974 967 968 975
		f 4 1423 1424 -998 -1409
		mu 0 4 1006 1017 1018 1007
		f 4 1425 -1413 -1004 1426
		mu 0 4 1019 1009 1012 1020
		f 4 1427 1428 -1005 -1425
		mu 0 4 1017 1021 1022 1018
		f 4 1429 -1427 -1011 1430
		mu 0 4 1023 1019 1020 1024
		f 4 1431 1432 -1012 -1429
		mu 0 4 1021 1025 1026 1022
		f 4 1433 1434 -1017 -1433
		mu 0 4 1025 1027 1028 1026
		f 4 1435 1436 -1020 -1435
		mu 0 4 1027 1029 1030 1028
		f 4 1437 -1431 -1028 1438
		mu 0 4 1031 1023 1024 1032
		f 4 1439 -1439 -1030 1440
		mu 0 4 1033 1031 1032 1034
		f 4 1441 -1441 -1032 1442
		mu 0 4 1035 1033 1034 1036
		f 4 1443 1444 -1033 -1437
		mu 0 4 1029 1037 1038 1030
		f 4 1445 1446 -1038 -1445
		mu 0 4 1037 1039 1040 1038
		f 4 1447 1448 -1039 -1447
		mu 0 4 1039 1041 1042 1040
		f 4 1449 1450 -1042 -1449
		mu 0 4 1041 1043 1044 1042
		f 4 1451 1452 -1045 -1451
		mu 0 4 1043 1045 1046 1044
		f 4 1453 1454 -1048 -1453
		mu 0 4 1045 1047 1048 1046
		f 4 1455 -1356 -1052 -1455
		mu 0 4 1047 944 945 1048
		f 4 1456 -1443 -1060 1457
		mu 0 4 1049 1035 1036 1050
		f 4 1458 -1458 -1062 1459
		mu 0 4 1051 1049 1050 1052
		f 4 1460 -1460 -1064 1461
		mu 0 4 1053 1051 1052 1054
		f 4 1462 -1462 -1073 1463
		mu 0 4 1055 1053 1054 1056
		f 4 1464 -1464 -1075 1465
		mu 0 4 1057 1055 1056 1058
		f 4 1466 -1466 -1077 1467
		mu 0 4 1059 1057 1058 1060
		f 4 1468 -1468 -1078 1469
		mu 0 4 946 1059 1060 1061
		f 4 -1105 1470 -1100 1471
		mu 0 4 754 771 768 751
		f 4 -1109 -1471 -1114 1472
		mu 0 4 774 768 771 777
		f 4 -1118 -1473 -1123 1473
		mu 0 4 780 774 777 783
		f 4 -1127 -1474 -1132 1474
		mu 0 4 786 780 783 789
		f 4 -1136 -1475 -1141 1475
		mu 0 4 792 786 789 795
		f 4 -1238 -1476 -1241 1476
		mu 0 4 799 792 795 802
		f 4 -1146 -1477 -1152 1477
		mu 0 4 800 799 802 805
		f 4 -1232 -1478 -1235 1478
		mu 0 4 811 800 805 814
		f 4 -1158 -1479 -1164 1479
		mu 0 4 812 811 814 817
		f 4 -1226 -1480 -1229 1480
		mu 0 4 823 812 817 826
		f 4 -1170 -1481 -1176 1481
		mu 0 4 824 823 826 829
		f 4 -1220 -1482 -1223 1482
		mu 0 4 835 824 829 838
		f 4 -1182 -1483 -1188 1483
		mu 0 4 836 835 838 841
		f 4 -1193 -1484 -1198 1484
		mu 0 4 846 836 841 849
		f 4 -1214 -1485 -1217 1485
		mu 0 4 864 846 849 867
		f 4 -1203 -1486 -1209 1486
		mu 0 4 854 853 856 859
		f 4 -1244 -1487 -1249 1487
		mu 0 4 870 854 859 873
		f 4 -1253 -1488 -1258 1488
		mu 0 4 876 870 873 879
		f 4 -1273 1489 -1262 -1489
		mu 0 4 879 889 882 876
		f 4 -1266 -1490 -1276 1490
		mu 0 4 885 882 889 891
		f 4 -1269 -1491 -1279 1491
		mu 0 4 887 885 891 893
		f 4 -1311 1492 -1289 -1492
		mu 0 4 893 913 900 887
		f 4 -1293 -1493 -1314 1493
		mu 0 4 903 900 913 915
		f 4 -1317 1494 -1295 -1494
		mu 0 4 915 917 904 903
		f 4 -1329 1495 -1298 -1495
		mu 0 4 917 925 906 904
		f 4 -1332 1496 -1301 -1496
		mu 0 4 925 927 908 906
		f 4 -1335 1497 -1304 -1497
		mu 0 4 927 929 910 908
		f 4 1498 -1307 -1498 -1337
		mu 0 4 764 762 910 929
		f 4 1499 -1091 -1499 -1094
		mu 0 4 755 750 762 764
		f 4 -1472 -1079 -1500 -1083
		mu 0 4 754 751 750 755
		f 4 1500 -1469 -1358 -1347
		mu 0 4 1062 1059 946 947
		f 4 1501 -1467 -1501 -1344
		mu 0 4 1063 1057 1059 1062
		f 4 1502 -1465 -1502 -1341
		mu 0 4 1064 1055 1057 1063
		f 4 1503 -1463 -1503 -1338
		mu 0 4 1065 1053 1055 1064
		f 4 1504 -1461 -1504 -1324
		mu 0 4 1066 1051 1053 1065
		f 4 1505 -1459 -1505 -1321
		mu 0 4 1067 1049 1051 1066
		f 4 1506 -1457 -1506 -1318
		mu 0 4 1068 1035 1049 1067
		f 4 1507 -1442 -1507 -1286
		mu 0 4 1069 1033 1035 1068
		f 4 1508 -1440 -1508 -1283
		mu 0 4 1070 1031 1033 1069
		f 4 1509 -1438 -1509 -1280
		mu 0 4 1071 1023 1031 1070
		f 4 1510 -1430 -1510 -1259
		mu 0 4 1072 1019 1023 1071
		f 4 1511 -1426 -1511 -1251
		mu 0 4 1073 1009 1019 1072
		f 4 1512 -1411 -1512 -1212
		mu 0 4 1074 1010 1009 1073
		f 4 1513 -1415 -1513 -1219
		mu 0 4 1075 1003 1015 1076
		f 4 1514 -1406 -1514 -1200
		mu 0 4 1077 997 1003 1075
		f 4 1515 -1401 -1515 -1191
		mu 0 4 1078 998 997 1077
		f 4 1516 -1417 -1516 -1225
		mu 0 4 1079 989 998 1078
		f 4 1517 -1395 -1517 -1179
		mu 0 4 1080 990 989 1079
		f 4 1518 -1419 -1518 -1231
		mu 0 4 1081 981 990 1080
		f 4 1519 -1389 -1519 -1167
		mu 0 4 1082 982 981 1081
		f 4 1520 -1421 -1520 -1237
		mu 0 4 1083 973 982 1082
		f 4 1521 -1383 -1521 -1155
		mu 0 4 1084 974 973 1083
		f 4 1522 -1423 -1522 -1243
		mu 0 4 1085 967 974 1084
		f 4 1523 -1378 -1523 -1143
		mu 0 4 1086 962 967 1085
		f 4 -1370 -1373 -1524 -1134
		mu 0 4 959 958 962 1086
		f 4 1524 -1359 1525 -1102
		mu 0 4 1087 948 937 1088
		f 4 1526 -1363 -1525 -1111
		mu 0 4 1089 952 948 1087
		f 4 1527 -1367 -1527 -1120
		mu 0 4 1090 956 952 1089
		f 4 1528 -1371 -1528 -1129
		mu 0 4 1091 960 956 1090
		f 4 1529 -1376 -1529 -1138
		mu 0 4 1092 965 960 1091
		f 4 1530 -1422 -1530 -1239
		mu 0 4 1093 969 965 1092
		f 4 1531 -1380 -1531 -1148
		mu 0 4 1094 970 969 1093
		f 4 1532 -1420 -1532 -1233
		mu 0 4 1095 977 970 1094
		f 4 1533 -1386 -1533 -1160
		mu 0 4 1096 978 977 1095
		f 4 1534 -1418 -1534 -1227
		mu 0 4 1097 985 978 1096
		f 4 1535 -1392 -1535 -1172
		mu 0 4 1098 986 985 1097
		f 4 1536 -1416 -1536 -1221
		mu 0 4 1099 993 986 1098
		f 4 1537 -1398 -1537 -1184
		mu 0 4 1100 994 993 1099
		f 4 1538 -1404 -1538 -1195
		mu 0 4 1101 1001 994 1100
		f 4 1539 -1414 -1539 -1215
		mu 0 4 1102 1013 1001 1101
		f 4 1540 -1408 -1540 -1205
		mu 0 4 1103 1006 1005 1104
		f 4 1541 -1424 -1541 -1246
		mu 0 4 1105 1017 1006 1103
		f 4 1542 -1428 -1542 -1255
		mu 0 4 1106 1021 1017 1105
		f 4 1543 -1432 -1543 -1264
		mu 0 4 1107 1025 1021 1106
		f 4 1544 -1434 -1544 -1265
		mu 0 4 1108 1027 1025 1107
		f 4 1545 -1436 -1545 -1268
		mu 0 4 1109 1029 1027 1108
		f 4 1546 -1444 -1546 -1291
		mu 0 4 1110 1037 1029 1109
		f 4 1547 -1446 -1547 -1292
		mu 0 4 1111 1039 1037 1110
		f 4 1548 -1448 -1548 -1297
		mu 0 4 1112 1041 1039 1111
		f 4 1549 -1450 -1549 -1300
		mu 0 4 1113 1043 1041 1112
		f 4 1550 -1452 -1550 -1303
		mu 0 4 1114 1045 1043 1113
		f 4 1551 -1454 -1551 -1306
		mu 0 4 1115 1047 1045 1114
		f 4 1552 -1456 -1552 -1308
		mu 0 4 1116 944 1047 1115
		f 4 1553 -1355 -1553 -1092
		mu 0 4 1117 936 944 1116
		f 4 -1526 -1349 -1554 -1081
		mu 0 4 1088 937 936 1117
		f 4 -1348 1554 -1336 1555
		mu 0 4 935 766 765 928
		f 4 -1346 -1556 -1333 1556
		mu 0 4 933 935 928 926
		f 4 -1343 -1557 -1330 1557
		mu 0 4 931 933 926 924
		f 4 -1340 -1558 -1327 1558
		mu 0 4 923 931 924 916
		f 4 -1326 -1559 -1315 1559
		mu 0 4 921 923 916 914
		f 4 -1323 -1560 -1312 1560
		mu 0 4 919 921 914 912
		f 4 -1320 -1561 -1309 1561
		mu 0 4 899 919 912 892
		f 4 -1288 -1562 -1277 1562
		mu 0 4 897 899 892 890
		f 4 -1285 -1563 -1274 1563
		mu 0 4 895 897 890 888
		f 4 -1282 -1564 -1271 1564
		mu 0 4 881 895 888 878
		f 4 -1261 -1565 -1256 1565
		mu 0 4 874 881 878 872
		f 4 1566 -1250 -1566 -1247
		mu 0 4 858 860 874 872
		f 4 1567 -1210 -1567 -1207
		mu 0 4 857 861 860 858
		f 4 1568 -1218 -1568 -1216
		mu 0 4 848 850 868 866
		f 4 1569 -1199 -1569 -1196
		mu 0 4 840 842 850 848
		f 4 1570 -1189 -1570 -1186
		mu 0 4 839 843 842 840
		f 4 1571 -1224 -1571 -1222
		mu 0 4 828 830 843 839
		f 4 1572 -1177 -1572 -1174
		mu 0 4 827 831 830 828
		f 4 1573 -1230 -1573 -1228
		mu 0 4 816 818 831 827
		f 4 1574 -1165 -1574 -1162
		mu 0 4 815 819 818 816
		f 4 1575 -1236 -1575 -1234
		mu 0 4 804 806 819 815
		f 4 1576 -1153 -1576 -1150
		mu 0 4 803 807 806 804
		f 4 1577 -1242 -1577 -1240
		mu 0 4 794 796 807 803
		f 4 1578 -1142 -1578 -1139
		mu 0 4 788 790 796 794
		f 4 1579 -1133 -1579 -1130
		mu 0 4 782 784 790 788
		f 4 1580 -1124 -1580 -1121
		mu 0 4 776 778 784 782
		f 4 1581 -1115 -1581 -1112
		mu 0 4 770 773 778 776
		f 4 -1108 -1582 -1103 1582
		mu 0 4 758 773 770 757
		f 4 -1085 1583 -1087 -1583
		mu 0 4 757 756 759 758
		f 4 -1097 -1584 -1096 -1555
		mu 0 4 766 759 756 765
		f 4 -1470 -884 1584 -1357
		mu 0 4 946 1061 1118 941
		f 4 -1353 -1585 -877 1585
		mu 0 4 942 941 1118 1119
		f 4 -1361 -1586 -892 1586
		mu 0 4 950 942 1119 1120
		f 4 -1365 -1587 -899 1587
		mu 0 4 954 950 1120 1121
		f 4 -1369 -1588 -906 -1374
		mu 0 4 958 954 1121 963
		f 4 1588 1589 1590 1591
		mu 0 4 1122 1123 1124 1125
		f 4 -1591 1592 1593 1594
		mu 0 4 1125 1124 1126 1127
		f 4 1595 -1590 1596 1597
		mu 0 4 1128 1124 1123 1129
		f 4 1598 -1593 -1596 1599
		mu 0 4 1130 1126 1124 1128
		f 4 1600 -1598 1601 1602
		mu 0 4 1131 1128 1129 1132
		f 4 -1601 1603 1604 -1600
		mu 0 4 1128 1131 1133 1130
		f 4 1605 -1603 1606 1607
		mu 0 4 1134 1131 1132 1135
		f 4 1608 -1604 -1606 1609
		mu 0 4 1136 1133 1131 1134
		f 4 1610 -1608 1611 1612
		mu 0 4 1137 1134 1135 1138
		f 4 1613 -1610 -1611 1614
		mu 0 4 1139 1136 1134 1137
		f 4 1615 -1613 1616 1617
		mu 0 4 1140 1137 1138 1141
		f 4 1618 -1615 -1616 1619
		mu 0 4 1142 1139 1137 1140
		f 4 1620 -1592 1621 1622
		mu 0 4 1143 1122 1125 1144
		f 4 1623 1624 -1622 -1595
		mu 0 4 1127 1145 1144 1125
		f 4 1625 -1618 1626 1627
		mu 0 4 1146 1140 1141 1147
		f 4 1628 -1620 -1626 1629
		mu 0 4 1148 1142 1140 1146
		f 4 1630 1631 -1623 1632
		mu 0 4 1149 1150 1143 1144
		f 4 1633 1634 -1633 -1625
		mu 0 4 1145 1151 1149 1144
		f 4 1635 -1628 1636 1637
		mu 0 4 1152 1146 1147 1153
		f 4 1638 -1630 -1636 1639
		mu 0 4 1154 1148 1146 1152
		f 4 1640 -1638 1641 1642
		mu 0 4 1155 1152 1153 1156
		f 4 1643 -1640 -1641 1644
		mu 0 4 1157 1154 1152 1155
		f 4 1645 1646 -1631 1647
		mu 0 4 1158 1159 1150 1149
		f 4 1648 1649 -1648 -1635
		mu 0 4 1151 1160 1158 1149
		f 4 1650 -1643 1651 1652
		mu 0 4 1161 1155 1156 1162
		f 4 1653 1654 1655 -1653
		mu 0 4 1162 1163 1164 1161
		f 4 1656 -1655 1657 1658
		mu 0 4 1165 1164 1163 1166
		f 4 1659 -1659 1660 1661
		mu 0 4 1167 1165 1166 1168
		f 4 1662 -1662 1663 1664
		mu 0 4 1169 1167 1168 1170
		f 4 1665 -1665 1666 1667
		mu 0 4 1171 1169 1170 1172
		f 4 1668 -1668 1669 1670
		mu 0 4 1173 1171 1172 1174
		f 4 1671 -1671 1672 1673
		mu 0 4 1175 1173 1174 1176
		f 4 1674 1675 -1674 1676
		mu 0 4 1177 1178 1175 1176
		f 4 1677 -1675 1678 1679
		mu 0 4 1179 1178 1177 1180
		f 4 1680 -1680 1681 1682
		mu 0 4 1181 1179 1180 1182
		f 4 1683 -1683 1684 1685
		mu 0 4 1183 1181 1182 1184
		f 4 1686 -1686 1687 1688
		mu 0 4 1185 1183 1184 1186
		f 4 1689 1690 1691 -1689
		mu 0 4 1186 1187 1188 1185
		f 4 1692 1693 -1691 1694
		mu 0 4 1189 1190 1188 1187
		f 4 1695 1696 -1693 1697
		mu 0 4 1191 1192 1190 1189
		f 4 1698 1699 -1696 1700
		mu 0 4 1193 1194 1192 1191
		f 4 1701 1702 -1699 1703
		mu 0 4 1195 1196 1194 1193
		f 4 -1646 1704 -1702 1705
		mu 0 4 1159 1158 1196 1195
		f 4 -1651 1706 1707 -1645
		mu 0 4 1155 1161 1197 1157
		f 4 -1656 1708 1709 -1707
		mu 0 4 1161 1164 1198 1197
		f 4 -1657 1710 1711 -1709
		mu 0 4 1164 1165 1199 1198
		f 4 1712 -1711 -1660 1713
		mu 0 4 1200 1199 1165 1167
		f 4 1714 -1714 -1663 1715
		mu 0 4 1201 1200 1167 1169
		f 4 1716 -1716 -1666 1717
		mu 0 4 1202 1201 1169 1171
		f 4 1718 -1718 -1669 1719
		mu 0 4 1203 1202 1171 1173
		f 4 1720 -1720 -1672 1721
		mu 0 4 1204 1203 1173 1175
		f 4 1722 -1722 -1676 1723
		mu 0 4 1205 1204 1175 1178
		f 4 -1705 -1650 1724 1725
		mu 0 4 1196 1158 1160 1206
		f 4 1726 1727 -1703 -1726
		mu 0 4 1206 1207 1194 1196
		f 4 1728 1729 -1700 -1728
		mu 0 4 1207 1208 1192 1194
		f 4 1730 1731 -1697 -1730
		mu 0 4 1208 1209 1190 1192
		f 4 1732 1733 -1694 -1732
		mu 0 4 1209 1210 1188 1190
		f 4 1734 1735 -1692 -1734
		mu 0 4 1210 1211 1185 1188
		f 4 1736 1737 -1687 -1736
		mu 0 4 1211 1212 1183 1185
		f 4 1738 1739 -1684 -1738
		mu 0 4 1212 1213 1181 1183
		f 4 1740 1741 -1681 -1740
		mu 0 4 1213 1214 1179 1181
		f 4 -1678 -1742 1742 -1724
		mu 0 4 1178 1179 1214 1205
		f 4 -1594 1743 1744 1745
		mu 0 4 1127 1126 1215 1216
		f 4 -1599 1746 1747 -1744
		mu 0 4 1126 1130 1217 1215
		f 4 -1605 1748 1749 -1747
		mu 0 4 1130 1133 1218 1217
		f 4 -1609 1750 1751 -1749
		mu 0 4 1133 1136 1219 1218
		f 4 -1614 1752 1753 -1751
		mu 0 4 1136 1139 1220 1219
		f 4 -1619 1754 1755 -1753
		mu 0 4 1139 1142 1221 1220
		f 4 -1624 -1746 1756 1757
		mu 0 4 1145 1127 1216 1222
		f 4 -1629 1758 1759 -1755
		mu 0 4 1142 1148 1223 1221
		f 4 -1634 -1758 1760 1761
		mu 0 4 1151 1145 1222 1224
		f 4 -1639 1762 1763 -1759
		mu 0 4 1148 1154 1225 1223
		f 4 -1644 1764 1765 -1763
		mu 0 4 1154 1157 1226 1225
		f 4 -1649 -1762 1766 1767
		mu 0 4 1160 1151 1224 1227
		f 4 -1708 1768 1769 -1765
		mu 0 4 1157 1197 1228 1226
		f 4 -1710 1770 1771 -1769
		mu 0 4 1197 1198 1229 1228
		f 4 -1712 1772 1773 -1771
		mu 0 4 1198 1199 1230 1229
		f 4 -1713 1774 1775 -1773
		mu 0 4 1199 1200 1231 1230
		f 4 -1715 1776 1777 -1775
		mu 0 4 1200 1201 1232 1231
		f 4 -1717 1778 1779 -1777
		mu 0 4 1201 1202 1233 1232
		f 4 -1719 1780 1781 -1779
		mu 0 4 1202 1203 1234 1233
		f 4 -1721 1782 1783 -1781
		mu 0 4 1203 1204 1235 1234
		f 4 -1723 1784 1785 -1783
		mu 0 4 1204 1205 1236 1235
		f 4 -1725 -1768 1786 1787
		mu 0 4 1206 1160 1227 1237
		f 4 -1727 -1788 1788 1789
		mu 0 4 1207 1206 1237 1238
		f 4 -1729 -1790 1790 1791
		mu 0 4 1208 1207 1238 1239
		f 4 -1731 -1792 1792 1793
		mu 0 4 1209 1208 1239 1240
		f 4 -1733 -1794 1794 1795
		mu 0 4 1210 1209 1240 1241
		f 4 -1735 -1796 1796 1797
		mu 0 4 1211 1210 1241 1242
		f 4 -1737 -1798 1798 1799
		mu 0 4 1212 1211 1242 1243
		f 4 -1739 -1800 1800 1801
		mu 0 4 1213 1212 1243 1244
		f 4 -1741 -1802 1802 1803
		mu 0 4 1214 1213 1244 1245
		f 4 -1743 -1804 1804 -1785
		mu 0 4 1205 1214 1245 1236
		f 4 -1745 1805 1806 1807
		mu 0 4 1216 1215 1246 1247
		f 4 -1748 1808 1809 -1806
		mu 0 4 1215 1217 1248 1246
		f 4 -1750 1810 1811 -1809
		mu 0 4 1217 1218 1249 1248
		f 4 -1752 1812 1813 -1811
		mu 0 4 1218 1219 1250 1249
		f 4 -1754 1814 1815 -1813
		mu 0 4 1219 1220 1251 1250
		f 4 -1756 1816 1817 -1815
		mu 0 4 1220 1221 1252 1251
		f 4 -1757 -1808 1818 1819
		mu 0 4 1222 1216 1247 1253
		f 4 -1760 1820 1821 -1817
		mu 0 4 1221 1223 1254 1252
		f 4 -1761 -1820 1822 1823
		mu 0 4 1224 1222 1253 1255
		f 4 -1764 1824 1825 -1821
		mu 0 4 1223 1225 1256 1254
		f 4 -1766 1826 1827 -1825
		mu 0 4 1225 1226 1257 1256
		f 4 -1767 -1824 1828 1829
		mu 0 4 1227 1224 1255 1258
		f 4 -1770 1830 1831 -1827
		mu 0 4 1226 1228 1259 1257
		f 4 -1772 1832 1833 -1831
		mu 0 4 1228 1229 1260 1259
		f 4 -1774 1834 1835 -1833
		mu 0 4 1229 1230 1261 1260
		f 4 -1776 1836 1837 -1835
		mu 0 4 1230 1231 1262 1261
		f 4 -1778 1838 1839 -1837
		mu 0 4 1231 1232 1263 1262
		f 4 -1780 1840 1841 -1839
		mu 0 4 1232 1233 1264 1263
		f 4 -1782 1842 1843 -1841
		mu 0 4 1233 1234 1265 1264
		f 4 -1784 1844 1845 -1843
		mu 0 4 1234 1235 1266 1265
		f 4 -1786 1846 1847 -1845
		mu 0 4 1235 1236 1267 1266
		f 4 -1787 -1830 1848 1849
		mu 0 4 1237 1227 1258 1268
		f 4 -1789 -1850 1850 1851
		mu 0 4 1238 1237 1268 1269
		f 4 -1791 -1852 1852 1853
		mu 0 4 1239 1238 1269 1270
		f 4 -1793 -1854 1854 1855
		mu 0 4 1240 1239 1270 1271
		f 4 -1795 -1856 1856 1857
		mu 0 4 1241 1240 1271 1272
		f 4 -1797 -1858 1858 1859
		mu 0 4 1242 1241 1272 1273
		f 4 -1799 -1860 1860 1861
		mu 0 4 1243 1242 1273 1274
		f 4 -1801 -1862 1862 1863
		mu 0 4 1244 1243 1274 1275
		f 4 -1803 -1864 1864 1865
		mu 0 4 1245 1244 1275 1276
		f 4 -1805 -1866 1866 -1847
		mu 0 4 1236 1245 1276 1267
		f 4 -1807 1867 1868 1869
		mu 0 4 1247 1246 1277 1278
		f 4 -1810 1870 1871 -1868
		mu 0 4 1246 1248 1279 1277
		f 4 -1812 1872 1873 -1871
		mu 0 4 1248 1249 1280 1279
		f 4 -1814 1874 1875 -1873
		mu 0 4 1249 1250 1281 1280
		f 4 -1816 1876 1877 -1875
		mu 0 4 1250 1251 1282 1281
		f 4 -1818 1878 1879 -1877
		mu 0 4 1251 1252 1283 1282
		f 4 -1819 -1870 1880 1881
		mu 0 4 1253 1247 1278 1284
		f 4 -1822 1882 1883 -1879
		mu 0 4 1252 1254 1285 1283
		f 4 -1823 -1882 1884 1885
		mu 0 4 1255 1253 1284 1286
		f 4 -1826 1886 1887 -1883
		mu 0 4 1254 1256 1287 1285
		f 4 -1828 1888 1889 -1887
		mu 0 4 1256 1257 1288 1287
		f 4 -1829 -1886 1890 1891
		mu 0 4 1258 1255 1286 1289
		f 4 -1832 1892 1893 -1889
		mu 0 4 1257 1259 1290 1288
		f 4 -1834 1894 1895 -1893
		mu 0 4 1259 1260 1291 1290
		f 4 -1836 1896 1897 -1895
		mu 0 4 1260 1261 1292 1291
		f 4 -1838 1898 1899 -1897
		mu 0 4 1261 1262 1293 1292
		f 4 -1840 1900 1901 -1899
		mu 0 4 1262 1263 1294 1293
		f 4 -1842 1902 1903 -1901
		mu 0 4 1263 1264 1295 1294
		f 4 -1844 1904 1905 -1903
		mu 0 4 1264 1265 1296 1295
		f 4 -1846 1906 1907 -1905
		mu 0 4 1265 1266 1297 1296
		f 4 -1848 1908 1909 -1907
		mu 0 4 1266 1267 1298 1297
		f 4 -1849 -1892 1910 1911
		mu 0 4 1268 1258 1289 1299
		f 4 -1851 -1912 1912 1913
		mu 0 4 1269 1268 1299 1300
		f 4 -1853 -1914 1914 1915
		mu 0 4 1270 1269 1300 1301
		f 4 -1855 -1916 1916 1917
		mu 0 4 1271 1270 1301 1302
		f 4 -1857 -1918 1918 1919
		mu 0 4 1272 1271 1302 1303
		f 4 -1859 -1920 1920 1921
		mu 0 4 1273 1272 1303 1304
		f 4 -1861 -1922 1922 1923
		mu 0 4 1274 1273 1304 1305
		f 4 -1863 -1924 1924 1925
		mu 0 4 1275 1274 1305 1306
		f 4 -1865 -1926 1926 1927
		mu 0 4 1276 1275 1306 1307
		f 4 -1867 -1928 1928 -1909
		mu 0 4 1267 1276 1307 1298
		f 4 1929 1930 1931 -1890
		mu 0 4 1288 1308 1309 1287
		f 4 1932 1933 1934 1935
		mu 0 4 1310 1311 1312 1313
		f 4 1936 -1923 1937 -1933
		mu 0 4 1310 1305 1304 1311
		f 4 1938 1939 -1888 -1932
		mu 0 4 1309 1314 1285 1287
		f 4 1940 1941 -1934 1942
		mu 0 4 1315 1316 1312 1311
		f 4 -1938 -1921 1943 -1943
		mu 0 4 1311 1304 1303 1315
		f 4 -1931 1944 -1935 1945
		mu 0 4 1309 1308 1313 1312
		f 4 1946 -1939 -1946 -1942
		mu 0 4 1316 1314 1309 1312
		f 4 1947 -1925 -1937 1948
		mu 0 4 1317 1306 1305 1310
		f 4 1949 -1949 -1936 1950
		mu 0 4 1318 1317 1310 1313
		f 4 1951 -1951 -1945 1952
		mu 0 4 1319 1318 1313 1308
		f 4 1953 -1953 -1930 -1894
		mu 0 4 1290 1319 1308 1288
		f 4 1954 -1927 -1948 1955
		mu 0 4 1320 1307 1306 1317
		f 4 -1955 1956 1957 -1929
		mu 0 4 1307 1320 1321 1298
		f 4 1958 -1910 -1958 1959
		mu 0 4 1322 1297 1298 1321
		f 4 -1959 1960 1961 -1908
		mu 0 4 1297 1322 1323 1296
		f 4 -1962 1962 1963 -1906
		mu 0 4 1296 1323 1324 1295
		f 4 1964 -1904 -1964 1965
		mu 0 4 1325 1294 1295 1324
		f 4 1966 -1902 -1965 1967
		mu 0 4 1326 1293 1294 1325
		f 4 -1967 1968 1969 -1900
		mu 0 4 1293 1326 1327 1292
		f 4 -1970 1970 1971 -1898
		mu 0 4 1292 1327 1328 1291
		f 4 -1896 -1972 1972 -1954
		mu 0 4 1290 1291 1328 1319
		f 4 1973 -1956 -1950 1974
		mu 0 4 1329 1320 1317 1318
		f 4 1975 -1957 -1974 1976
		mu 0 4 1330 1321 1320 1329
		f 4 -1976 1977 1978 -1960
		mu 0 4 1321 1330 1331 1322
		f 4 -1975 -1952 -1973 1979
		mu 0 4 1329 1318 1319 1328
		f 4 1980 -1977 -1980 -1971
		mu 0 4 1327 1330 1329 1328
		f 4 -1981 -1969 1981 -1978
		mu 0 4 1330 1327 1326 1331
		f 4 -1966 -1963 1982 -1968
		mu 0 4 1325 1324 1323 1326
		f 4 -1983 -1961 -1979 -1982
		mu 0 4 1326 1323 1322 1331
		f 4 1983 -1884 -1940 1984
		mu 0 4 1332 1283 1285 1314
		f 4 1985 -1985 -1947 1986
		mu 0 4 1333 1332 1314 1316
		f 4 1987 -1987 -1941 1988
		mu 0 4 1334 1333 1316 1315
		f 4 1989 -1989 -1944 -1919
		mu 0 4 1302 1334 1315 1303
		f 4 1990 1991 -1990 -1917
		mu 0 4 1301 1335 1334 1302
		f 4 1992 1993 -1991 -1915
		mu 0 4 1300 1336 1335 1301
		f 4 -1993 -1913 1994 1995
		mu 0 4 1336 1300 1299 1337
		f 4 1996 1997 -1995 -1911
		mu 0 4 1289 1338 1337 1299
		f 4 -1997 -1891 1998 1999
		mu 0 4 1338 1289 1286 1339
		f 4 -1999 -1885 2000 2001
		mu 0 4 1339 1286 1284 1340
		f 4 2002 2003 -2001 -1881
		mu 0 4 1278 1341 1340 1284
		f 4 -2003 -1869 2004 2005
		mu 0 4 1341 1278 1277 1342
		f 4 2006 2007 -2005 -1872
		mu 0 4 1279 1343 1342 1277
		f 4 2008 2009 -2007 -1874
		mu 0 4 1280 1344 1343 1279
		f 4 2010 2011 -2009 -1876
		mu 0 4 1281 1345 1344 1280
		f 4 2012 2013 -2011 -1878
		mu 0 4 1282 1346 1345 1281
		f 4 -2013 -1880 -1984 2014
		mu 0 4 1346 1282 1283 1332
		f 4 2015 2016 -1988 -1992
		mu 0 4 1335 1347 1333 1334
		f 4 2017 2018 -2016 -1994
		mu 0 4 1336 1348 1347 1335
		f 4 2019 2020 -2018 -1996
		mu 0 4 1337 1349 1348 1336
		f 4 -1986 -2017 2021 -2015
		mu 0 4 1332 1333 1347 1346;
	setAttr ".fc[1000:1005]"
		f 4 -2022 -2019 2022 -2014
		mu 0 4 1346 1347 1348 1345
		f 4 -2023 -2021 2023 -2012
		mu 0 4 1345 1348 1349 1344
		f 4 2024 -2020 -1998 -2000
		mu 0 4 1339 1349 1337 1338
		f 4 -2008 -2010 -2024 2025
		mu 0 4 1342 1343 1344 1349
		f 4 -2006 -2026 2026 -2004
		mu 0 4 1341 1342 1349 1340
		f 3 -2027 -2025 -2002
		mu 0 3 1340 1349 1339;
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
createNode skinCluster -n "DETALES_Turban_DETALES_skinCluster";
	rename -uid "C2A8E746-4477-E0AC-4525-7284F7A82009";
	setAttr -s 1026 ".wl";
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
	setAttr ".wl[1000:1025].w"
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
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
	setAttr -s 7 ".pm";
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
	setAttr ".pm[6]" -type "matrix" -0.93630430340634019 -7.1226571384578203e-16 -0.35118976554388492 -0
		 0.35118976554388465 4.3636420160050235e-15 -0.93630430340633963 -0 2.2209325658213319e-15 -1.0000000000000007 -3.9989029470935057e-15 -0
		 -49.054799153832541 -0.87542801124573844 156.72945210203585 1;
	setAttr ".gm" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1;
	setAttr -s 7 ".ma";
	setAttr -s 7 ".dpf[0:6]"  4 4 4 4 4 4 4;
	setAttr -s 7 ".lw";
	setAttr -s 7 ".lw";
	setAttr ".mi" 5;
	setAttr ".ucm" yes;
	setAttr -s 7 ".ifcl";
	setAttr -s 7 ".ifcl";
createNode phong -n "skeldarTexture_PlayerMale_Details";
	rename -uid "87F9EC7E-4E9C-629A-CCD1-51850F8D3915";
	addAttr -ci true -sn "skeldarTexture" -ln "skeldarTexture" -dt "string";
	setAttr ".dc" 1;
	setAttr ".sc" -type "float3" 0.2 0.2 0.2 ;
	setAttr ".rfl" 0;
	setAttr ".skeldarTexture" -type "string" "PlayerMale/PlayerMale_Details_Color.jpg";
createNode file -n "PlayerMale_Details_color";
	rename -uid "99C2C15A-463D-090A-9AEA-AB84ED07FC62";
	addAttr -ci true -sn "skeldarAssetImage" -ln "skeldarAssetImage" -dt "string";
	setAttr ".ftn" -type "string" "PlayerMale/PlayerMale_Details_Color.jpg";
	setAttr ".cs" -type "string" "sRGB";
	setAttr ".ifr" yes;
	setAttr ".skeldarAssetImage" -type "string" "PlayerMale/PlayerMale_Details_Color.jpg";
createNode place2dTexture -n "PlayerMale_Details_color_place2d";
	rename -uid "D6750320-421F-ED16-9EF4-EB9D6EC97468";
createNode shadingEngine -n "skeldarTexture_PlayerMale_DetailsSG";
	rename -uid "EADCC6D3-41F3-A33C-CA48-F7AA6AED10AF";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo1";
	rename -uid "9D420785-44DA-7F62-C0B5-7D9839DB488A";
createNode dagPose -n "bindPose1";
	rename -uid "47B784CA-4958-E9F9-0C94-4CA3B959E6D0";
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
connectAttr "DETALES_Turban_DETALES_skinCluster.og[0]" "DETALES_Turban_DETALESShape.i"
		;
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "skeldarTexture_PlayerMale_DetailsSG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "skeldarTexture_PlayerMale_DetailsSG.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "DETALES_Turban_DETALESShapeOrig.w" "DETALES_Turban_DETALES_skinCluster.ip[0].ig"
		;
connectAttr "DETALES_Turban_DETALESShapeOrig.o" "DETALES_Turban_DETALES_skinCluster.orggeom[0]"
		;
connectAttr "Spine4.wm" "DETALES_Turban_DETALES_skinCluster.ma[0]";
connectAttr "Neck.wm" "DETALES_Turban_DETALES_skinCluster.ma[1]";
connectAttr "Head.wm" "DETALES_Turban_DETALES_skinCluster.ma[2]";
connectAttr "Jaw.wm" "DETALES_Turban_DETALES_skinCluster.ma[3]";
connectAttr "Right_Eye.wm" "DETALES_Turban_DETALES_skinCluster.ma[4]";
connectAttr "Left_Eye.wm" "DETALES_Turban_DETALES_skinCluster.ma[5]";
connectAttr "Left_Shoulder.wm" "DETALES_Turban_DETALES_skinCluster.ma[6]";
connectAttr "Spine4.liw" "DETALES_Turban_DETALES_skinCluster.lw[0]";
connectAttr "Neck.liw" "DETALES_Turban_DETALES_skinCluster.lw[1]";
connectAttr "Head.liw" "DETALES_Turban_DETALES_skinCluster.lw[2]";
connectAttr "Jaw.liw" "DETALES_Turban_DETALES_skinCluster.lw[3]";
connectAttr "Right_Eye.liw" "DETALES_Turban_DETALES_skinCluster.lw[4]";
connectAttr "Left_Eye.liw" "DETALES_Turban_DETALES_skinCluster.lw[5]";
connectAttr "Left_Shoulder.liw" "DETALES_Turban_DETALES_skinCluster.lw[6]";
connectAttr "Spine4.obcc" "DETALES_Turban_DETALES_skinCluster.ifcl[0]";
connectAttr "Neck.obcc" "DETALES_Turban_DETALES_skinCluster.ifcl[1]";
connectAttr "Head.obcc" "DETALES_Turban_DETALES_skinCluster.ifcl[2]";
connectAttr "Jaw.obcc" "DETALES_Turban_DETALES_skinCluster.ifcl[3]";
connectAttr "Right_Eye.obcc" "DETALES_Turban_DETALES_skinCluster.ifcl[4]";
connectAttr "Left_Eye.obcc" "DETALES_Turban_DETALES_skinCluster.ifcl[5]";
connectAttr "Left_Shoulder.obcc" "DETALES_Turban_DETALES_skinCluster.ifcl[6]";
connectAttr "bindPose1.msg" "DETALES_Turban_DETALES_skinCluster.bp";
connectAttr "PlayerMale_Details_color.oc" "skeldarTexture_PlayerMale_Details.c";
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
connectAttr "DETALES_Turban_DETALESShape.iog" "skeldarTexture_PlayerMale_DetailsSG.dsm"
		 -na;
connectAttr "skeldarTexture_PlayerMale_DetailsSG.msg" "materialInfo1.sg";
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
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
connectAttr "PlayerMale_Details_color.msg" ":defaultTextureList1.tx" -na;
dataStructure -fmt "raw" -as "name=externalContentTable:string=node:string=key:string=upath:uint32=upathcrc:string=rpath:string=roles";
applyMetadata -fmt "raw" -v "channel\nname externalContentTable\nstream\nname v1.0\nindexType numeric\nstructure externalContentTable\n0\n\"PlayerMale_Details_color\" \"fileTextureName\" \"PlayerMale/PlayerMale_Details_Color.jpg\" 163998724 \"\" \"sourceImages\"\nendStream\nendChannel\nendAssociations\n" 
		-scn;
// End of PlayerMale_Turban.ma
