//Maya ASCII 2027 scene
//Name: PlayerMale_PantsSmall.ma
//Last modified: Wed, Dec 09, 2026 02:55:14 PM
//Codeset: 1252
requires maya "2027";
currentUnit -l centimeter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2027";
fileInfo "version" "2027";
fileInfo "cutIdentifier" "202607171511-52c21617ee";
fileInfo "osv" "Windows 11 Pro v2009 (Build: 26300)";
fileInfo "UUID" "50706F32-4DE4-A559-6FC8-A8BF4664E787";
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
createNode transform -n "PlayerMale_PantsSmall";
	rename -uid "8C8B3210-452D-6ADE-DBE1-059741CA12E8";
createNode transform -n "DETALES_Trusy_small_DETALES" -p "PlayerMale_PantsSmall";
	rename -uid "CDDC6725-49EF-D36B-B1CF-A4A2EAF00863";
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
createNode mesh -n "DETALES_Trusy_small_DETALESShape" -p "DETALES_Trusy_small_DETALES";
	rename -uid "A4A48D12-4E83-7CBB-ECA9-0DB02A7DEB97";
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
createNode mesh -n "DETALES_Trusy_small_DETALESShapeOrig" -p "DETALES_Trusy_small_DETALES";
	rename -uid "E34F58F5-4912-827D-9545-DBA198B9EA29";
	setAttr -k off ".v";
	setAttr ".io" yes;
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 478 ".uvst[0].uvsp";
	setAttr ".uvst[0].uvsp[0:249]" -type "float2" 0.23250151 0.53846025 0.36362857
		 0.21589884 0.34710449 0.21589932 0.22241932 0.53749895 0.33058113 0.21589908 0.21233141
		 0.53839934 0.24288523 0.53986955 0.3802442 0.21589884 0.31396645 0.21589908 0.20193928
		 0.53974581 0.22247148 0.52024519 0.23095441 0.52117169 0.21398288 0.52112043 0.24018574
		 0.5225715 0.20474327 0.52246433 0.22251856 0.50495219 0.22858715 0.50515664 0.21644688
		 0.50511992 0.23584157 0.50620639 0.2091862 0.50612581 0.22255564 0.49236804 0.2269147
		 0.49186611 0.21819961 0.49183983 0.12745476 0.23553601 0.56665266 0.22368476 0.22260213
		 0.47696707 0.22719073 0.47663072 0.21801567 0.476603 0.60170472 0.23553601 0.6065563
		 0.22368476 0.25386631 0.54207444 0.39665002 0.21589932 0.29756397 0.21589908 0.19094509
		 0.5418843 0.26533383 0.54485178 0.41334695 0.21589884 0.28087014 0.21589908 0.179461
		 0.54459214 0.26377887 0.51539338 0.26429397 0.52798003 0.2515527 0.52549088 0.25053799
		 0.51212084 0.18060279 0.52772701 0.1933589 0.52531493 0.27842492 0.51880896 0.2773791
		 0.53146231 0.16790599 0.54737496 0.16749686 0.53113031 0.2768718 0.54770428 0.42962927
		 0.21589932 0.26458877 0.2158992 0.28752363 0.54988813 0.44552463 0.21589884 0.24869007
		 0.21589908 0.15724123 0.54949427 0.30238664 0.5545541 0.4655664 0.21589932 0.22864074
		 0.21589914 0.14235026 0.55407035 0.28966671 0.52117312 0.28786004 0.53380382 0.15700197
		 0.53340828 0.30752152 0.52448165 0.30518961 0.53925669 0.13963974 0.53875637 0.13739717
		 0.52396756 0.15527165 0.52076709 0.16652751 0.51847076 0.18119395 0.51514375 0.19445437
		 0.51195133 0.40828213 0.6357137 0.16760141 0.22368476 0.42318213 0.6499337 0.40840212
		 0.64785373 0.52266359 0.23553601 0.39308211 0.6357137 0.39297211 0.64785373 0.37818211
		 0.64992368 0.20750654 0.22368476 0.43805212 0.65451372 0.36332211 0.6545037 0.48314273
		 0.23553601 0.40592211 0.61022365 0.40888211 0.62772369 0.40069214 0.62582374 0.40069214
		 0.6104337 0.39249212 0.62772369 0.39546213 0.61022365 0.44060212 0.6639837 0.45504212
		 0.66790366 0.45741212 0.69034374 0.44038212 0.68649364 0.34394211 0.69032371 0.34631211
		 0.66788363 0.36076212 0.66397369 0.36098212 0.68647373 0.44021213 0.70746374 0.45501214
		 0.70898366 0.34633213 0.70896363 0.36113212 0.70745373 0.32114327 0.54285312 0.31849211
		 0.55830723 0.12622231 0.55772614 0.12366462 0.54225636 0.32330209 0.52724826 0.12160015
		 0.52663875 0.39109212 0.70496368 0.5893473 0.21589932 0.57444602 0.21589932 0.37716213
		 0.70637369 0.10496467 0.21589908 0.41025212 0.70496368 0.42419213 0.70638371 0.11973691
		 0.21589908 0.40067211 0.70518374 0.60374397 0.21589908 0.55601758 0.21589884 0.13814151
		 0.2158992 0.40927213 0.68542373 0.40068212 0.68562365 0.39208212 0.68541372 0.42390212
		 0.68567371 0.37745214 0.6856637 0.39227211 0.66548371 0.40068212 0.66603374 0.40909213
		 0.66548371 0.37738213 0.66457367 0.42398211 0.66458368 0.40068212 0.64764369 0.40068212
		 0.63507366 0.15802193 0.2158992 0.53614253 0.21589932 0.20605516 0.21589914 0.48814428
		 0.21589932 0.18550193 0.21589914 0.11109078 0.56031567 0.33360779 0.56098813 0.5086841
		 0.21589932 0.17238402 0.21589914 0.46754211 0.71052372 0.47915214 0.7122637 0.33380213
		 0.7105037 0.52179545 0.21589932 0.32219213 0.71224368 0.47004211 0.69190371 0.33131212
		 0.69187367 0.48242211 0.69349372 0.31893212 0.6934737 0.10745919 0.54556501 0.33732843
		 0.54625964 0.4697721 0.67162371 0.33158213 0.67159367 0.48449212 0.67370367 0.31687212
		 0.67368364 0.10510612 0.52972913 0.33977711 0.53043824 0.24741137 0.22368476 0.44362211
		 0.23553601 0.28731644 0.22368476 0.40410137 0.23553601 0.32722175 0.22368476 0.36458063
		 0.23553601 0.36712635 0.22368476 0.32506037 0.23553601 0.40703142 0.22368476 0.28553963
		 0.23553601 0.44693696 0.22368476 0.24601841 0.23553601 0.48684156 0.22368476 0.20649719
		 0.23553601 0.52674711 0.22368476 0.16697598 0.23553601 0.0877918 0.22368476 0.1276961
		 0.22368476 0.56218445 0.23553601 1.23250151 0.53846025 1.2335422 0.55657864 1.22236431
		 0.55566764 1.22241926 0.53749895 1.21118116 0.55651104 1.21233141 0.53839934 1.24288523
		 0.53986955 1.24473143 0.55787748 1.19998431 0.55774218 1.20193934 0.53974581 1.22247148
		 0.52024519 1.23095441 0.52117169 1.21398282 0.52112043 1.24018574 0.5225715 1.20474327
		 0.52246433 1.22251856 0.50495219 1.22858715 0.50515664 1.21644688 0.50511992 1.23584151
		 0.50620639 1.2091862 0.50612581 1.22255564 0.49236804 1.22691464 0.49186611 1.21819961
		 0.49183983 1.23295224 0.4888981 1.21218014 0.48883533 1.22260213 0.47696707 1.22719073
		 0.47663072 1.21801567 0.476603 1.23288858 0.47513112 1.212327 0.47506902 1.25386631
		 0.54207444 1.25576472 0.56008977 1.1889379 0.55988777 1.19094515 0.5418843 1.26533389
		 0.54485178 1.26681542 0.56312042 1.17786908 0.56285155 1.179461 0.54459214 1.26377892
		 0.51539338 1.26429391 0.52798003 1.2515527 0.52549088 1.25053799 0.51212084 1.18060279
		 0.52772701 1.1933589 0.52531493 1.27842498 0.51880896 1.27737904 0.53146231 1.16790605
		 0.54737496 1.16749692 0.53113031 1.2768718 0.54770428 1.27769208 0.56550837 1.16697812
		 0.56517369 1.28752363 0.54988813 1.28826189 0.56799132 1.15639353 0.56759274 1.15724123
		 0.54949427 1.30238664 0.5545541 1.30146134 0.5715096 1.14317298 0.57103115 1.1423502
		 0.55407035 1.28966665 0.52117312 1.28786004 0.53380382 1.15700197 0.53340828 1.30752158
		 0.52448165 1.30518961 0.53925669 1.13963974 0.53875637 1.13739717 0.52396756 1.15527165
		 0.52076709 1.16652751 0.51847076 1.18119395 0.51514375 1.19445443 0.51195133 1.40828204
		 0.6357137 1.42876208 0.63977373 1.42318201 0.6499337 1.40840209 0.64785373 1.372612
		 0.63976371;
	setAttr ".uvst[0].uvsp[250:477]" 1.39308202 0.6357137 1.39297199 0.64785373
		 1.37818205 0.64992368 1.44657207 0.64977372 1.43805206 0.65451372 1.36332202 0.6545037
		 1.35479212 0.64975369 1.40592206 0.61022365 1.40888202 0.62772369 1.40069211 0.62582374
		 1.40069211 0.6104337 1.39249206 0.62772369 1.39546204 0.61022365 1.44060206 0.6639837
		 1.45504212 0.66790366 1.457412 0.69034374 1.440382 0.68649364 1.34394205 0.69032371
		 1.34631205 0.66788363 1.36076212 0.66397369 1.36098206 0.68647373 1.44021201 0.70746374
		 1.45501208 0.70898366 1.34633207 0.70896363 1.36113203 0.70745373 1.32114327 0.54285312
		 1.31849217 0.55830723 1.12622237 0.55772614 1.12366462 0.54225636 1.32330203 0.52724826
		 1.12160015 0.52663875 1.39109206 0.70496368 1.38909209 0.72647369 1.37764204 0.72706366
		 1.3771621 0.70637369 1.41225207 0.7264837 1.41025209 0.70496368 1.42419207 0.70638371
		 1.423702 0.72707367 1.40067208 0.70518374 1.40067208 0.72656369 1.36346209 0.72770369
		 1.43788207 0.7277137 1.40927207 0.68542373 1.40068209 0.68562365 1.3920821 0.68541372
		 1.42390203 0.68567371 1.37745214 0.6856637 1.392272 0.66548371 1.40068209 0.66603374
		 1.40909207 0.66548371 1.37738204 0.66457367 1.42398202 0.66458368 1.40068209 0.64764369
		 1.40068209 0.63507366 1.45326209 0.72758365 1.34808207 0.72756374 1.12818384 0.57381392
		 1.31643343 0.5743829 1.11458635 0.57496822 1.11109078 0.56031567 1.33360779 0.56098813
		 1.33002377 0.57561934 1.4641521 0.72810364 1.46754205 0.71052372 1.47915208 0.7122637
		 1.47367203 0.73000371 1.3338021 0.7105037 1.33719206 0.72808373 1.32766199 0.72998369
		 1.32219207 0.71224368 1.47004199 0.69190371 1.33131206 0.69187367 1.48242211 0.69349372
		 1.31893206 0.6934737 1.10745919 0.54556501 1.33732843 0.54625964 1.4697721 0.67162371
		 1.33158207 0.67159367 1.48449206 0.67370367 1.31687212 0.67368364 1.10510612 0.52972913
		 1.33977711 0.53043824 1.46747208 0.65349364 1.33390212 0.65347373 1.48453212 0.65459371
		 1.31683207 0.65457368 1.12020266 0.51054716 1.10286379 0.5139544 1.32479668 0.5111655
		 1.34211469 0.51467741 1.13598943 0.50892448 1.30902016 0.50944746 1.15376496 0.50790882
		 1.29125106 0.50832427 1.16587138 0.50705934 1.27915001 0.5074017 1.18077278 0.50407696
		 1.26426685 0.5043292 1.19318008 0.50151438 1.25187528 0.50169176 1.41238213 0.6092037
		 1.41882205 0.62680364 1.38255203 0.62679374 1.38900208 0.6092037 0.2335422 0.55657864
		 0.34710449 0.21107802 0.33058113 0.21107802 0.24473143 0.55787748 0.31396645 0.21107802
		 0.23288858 0.47513112 0.12745476 0.242248 0.21218014 0.48883533 0.6065563 0.22893804
		 0.25576466 0.56008977 0.29756373 0.21107802 0.26681548 0.56312042 0.2808699 0.21107802
		 0.27769208 0.56550837 0.26458853 0.21107802 0.28826189 0.56799132 0.24869007 0.21107814
		 0.30146134 0.5715096 0.22864074 0.21107808 0.42876211 0.63977373 0.20750654 0.22893804
		 0.35479212 0.64975369 0.52266359 0.242248 0.38909212 0.72647369 0.57444602 0.21107802
		 0.42370212 0.72707367 0.10496467 0.21107802 0.40067211 0.72656369 0.55601758 0.21107802
		 0.43788213 0.7277137 0.45326209 0.72758365 0.53614253 0.21107802 0.2060551 0.21107808
		 0.31643337 0.5743829 0.18550193 0.21107808 0.33002377 0.57561934 0.17238402 0.21107808
		 0.33719212 0.72808373 0.32766211 0.72998369 0.24741137 0.22893804 0.33390212 0.65347373
		 0.28731644 0.22893804 0.31683213 0.65457368 0.32722175 0.22893804 0.32479674 0.5111655
		 0.34211469 0.51467741 0.36712635 0.22893804 0.30902016 0.50944746 0.40703142 0.22893804
		 0.29125106 0.50832427 0.44693696 0.22893804 0.27914995 0.5074017 0.48684156 0.22893804
		 0.26426685 0.5043292 0.52674711 0.22893804 0.25187528 0.50169176 0.0877918 0.22893804
		 0.1276961 0.22893804 0.38255212 0.62679374 0.38900211 0.6092037 0.37261212 0.63976371
		 0.56218445 0.242248 0.41882211 0.62680364 0.16760141 0.22893804 0.60170472 0.242248
		 0.21232694 0.47506902 0.41238213 0.6092037 0.23295224 0.4888981 0.16697598 0.242248
		 0.19318014 0.50151438 0.56665266 0.22893804 0.20649719 0.242248 0.18077278 0.50407696
		 0.24601841 0.242248 0.16587138 0.50705934 0.28553963 0.242248 0.1537649 0.50790882
		 0.32506037 0.242248 0.13598937 0.50892448 0.36458063 0.242248 0.12020266 0.51054716
		 0.40410137 0.242248 0.48453212 0.65459371 0.10286385 0.5139544 0.44362211 0.242248
		 0.46747214 0.65349364 0.48314273 0.242248 0.44657212 0.64977372 0.52179533 0.21107802
		 0.34808213 0.72756374 0.15802193 0.21107802 0.4641521 0.72810364 0.50868434 0.21107802
		 0.11458629 0.57496822 0.47367209 0.73000371 0.48814428 0.21107802 0.1281839 0.57381392
		 0.4655664 0.21107802 0.14317304 0.57103115 0.36346212 0.72770369 0.13814151 0.21107802
		 0.11973685 0.21107802 0.37764212 0.72706366 0.41225213 0.7264837 0.60374397 0.21107802
		 0.58934754 0.21107802 0.15639353 0.56759274 0.44552463 0.21107802 0.16697812 0.56517369
		 0.42962927 0.21107802 0.17786902 0.56285155 0.41334695 0.21107802 0.1889379 0.55988777
		 0.39665002 0.21107802 0.19998431 0.55774218 0.3802442 0.21107802 0.21118116 0.55651104
		 0.36362833 0.21107802 0.22236431 0.55566764 0.090566576 0.21589908 0.090566576 0.21107802
		 0.087934494 0.23553601 0.087934494 0.242248;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 330 ".vt";
	setAttr ".vt[0:165]"  2.48871994 110.92973328 11.84645748 2.79662347 115.31095123 12.7200222
		 -6.1463419e-05 115.10796356 12.78878117 -3.7006288e-05 110.728302 11.83869267 -2.79674268 115.31095123 12.72002506
		 -2.48883748 110.92973328 11.84645653 5.021782875 111.25175476 11.5459919 5.57655811 115.58733368 12.40612411
		 -5.57667637 115.58733368 12.40612411 -5.021900177 111.25175476 11.54599476 -4.090798e-05 106.96021271 9.92840862
		 2.036067486 107.13373566 10.038500786 -2.036184788 107.13372803 10.038497925 4.2544651 107.3550415 10.11343193
		 -4.2545805 107.3550415 10.11343384 0.00017248912 104.25701904 7.35057211 1.44784021 104.37002563 7.34737301
		 -1.44795656 104.37004089 7.34736586 3.10439181 104.12765503 7.9339776 -3.10450983 104.1276474 7.93397331
		 -5.3352647e-05 102.86314392 4.51453066 1.10848022 102.72003174 4.43599033 -1.10859942 102.72002411 4.43598652
		 2.13762689 101.29833984 4.36601591 -2.13773441 101.29831696 4.36601496 -5.8496811e-05 101.78999329 0.80407953
		 1.2370249 101.54205322 0.82515967 -1.2371347 101.54204559 0.82515937 2.14279604 100.32589722 0.86670578
		 -2.14290953 100.32587433 0.86670405 7.64080667 111.70568848 10.99110889 8.25644875 116.075492859 11.83688259
		 -8.256567 116.075469971 11.8368845 -7.64092255 111.70568848 10.99110794 10.37111568 112.25569153 10.43829632
		 10.78260422 116.78781128 10.84636879 -10.78272152 116.78781128 10.84636974 -10.37122917 112.2556839 10.43829155
		 9.7363224 104.78897095 10.66424656 10.11479282 108.018203735 10.48758411 6.99239826 107.6499939 10.55960751
		 6.35361242 104.33605957 10.1031332 -10.11490726 108.018196106 10.48758221 -6.99251223 107.64998627 10.5596056
		 13.37461376 105.52966309 9.50579071 13.17537594 108.79736328 9.34763145 -12.80948448 112.91158295 9.090289116
		 -13.17548943 108.79735565 9.34762859 12.80936813 112.91159058 9.090288162 12.90466118 117.38023376 9.26464844
		 -12.90477753 117.38023376 9.26464844 14.73672867 113.4465332 7.36407232 14.34722233 118.0045318604 7.14014864
		 -14.34734058 118.0045318604 7.14014673 -14.73684502 113.44652557 7.36407328 16.26583862 114.57795715 4.034982204
		 15.13137913 118.81777954 3.99260259 -15.13150501 118.81777954 3.99260116 -16.2659626 114.57794952 4.034981251
		 15.79576397 106.11495972 7.84846258 15.30371857 109.37521362 7.78192902 -15.30383015 109.37520599 7.78192425
		 18.095918655 106.83557129 3.77854609 17.39470482 110.67715454 3.83904004 -17.39482117 110.67713165 3.8390367
		 -18.096031189 106.83555603 3.77853942 -15.7958765 106.11495972 7.84845829 -13.37472248 105.52964783 9.5057888
		 -9.73643398 104.78895569 10.6642437 -6.35372591 104.33603668 10.10313129 -1.52061379 102.20847321 -4.65051126
		 -5.42543554 101.12733459 -6.72051096 -4.39138508 103.079071045 -8.15261555 -1.46004117 103.75940704 -6.71485519
		 5.42532492 101.12734222 -6.72050619 1.52049577 102.20845795 -4.6505146 1.45992661 103.75940704 -6.71485472
		 4.39127541 103.079063416 -8.15261078 -9.366992 102.48477173 -8.41562176 -7.69555998 103.46723938 -9.17503929
		 7.69545174 103.46724701 -9.17503643 9.36688519 102.48479462 -8.41560459 -1.67869139 101.48477936 -3.11712742
		 -0.00012300568 101.81519318 -2.51899695 1.67857289 101.48477936 -3.11712766 -8.58659554 105.46265411 -9.94577408
		 -11.8721323 106.19224548 -9.22258186 -12.81204319 111.37084198 -8.98405743 -9.037172318 110.65431976 -10.33639812
		 12.81193161 111.37084961 -8.9840517 11.87202454 106.19226074 -9.22257328 8.58648491 105.46266174 -9.94576359
		 9.03705883 110.65432739 -10.3363905 -8.97915649 115.35393524 -9.31474304 -12.15210629 115.60907745 -8.10285282
		 12.1519928 115.6091156 -8.10285091 8.97904205 115.35397339 -9.31473637 17.16421509 111.16455078 -0.32181597
		 16.24769974 115.20567322 -0.070611805 -16.24781036 115.20563507 -0.070615128 -17.16432762 111.16454315 -0.32181999
		 17.69126511 107.085754395 -0.33440363 -17.6913681 107.085739136 -0.33441094 2.14831734 114.78955078 -9.20787716
		 2.52116919 119.046157837 -7.58931732 5.017288685 119.24020386 -7.76043797 5.32364845 115.11659241 -9.60240459
		 -2.52128768 119.046157837 -7.58931637 -2.14843464 114.78955078 -9.20787907 -5.32376337 115.11658478 -9.60240459
		 -5.017405033 119.24020386 -7.76043844 -0.0001185002 114.72979736 -8.65208244 4.6217148e-05 118.93045044 -7.07652998
		 8.079766273 119.4165802 -7.39971066 -8.079882622 119.4165802 -7.39971161 -1.87305713 110.75534058 -9.79056072
		 -0.00015903545 110.87127686 -9.18359947 1.87294114 110.75534058 -9.79055691 -5.22735977 110.63657379 -10.4252615
		 5.22724581 110.63658142 -10.42525578 1.68250716 106.72134399 -8.87619495 0.00054261769 107.20501709 -8.16270733
		 -1.68262196 106.72133636 -8.87619591 4.80844545 105.96017456 -9.8053894 -4.80855846 105.96016693 -9.80539131
		 -7.2383627e-05 104.29138947 -6.049915314 -4.6481331e-05 102.65222931 -4.17484331
		 -11.23872471 119.36901855 -6.35044241 11.23860455 119.36901855 -6.35043621 -15.053600311 119.33485413 0.23236042
		 15.053491592 119.33485413 0.23236246 -14.338974 119.31781006 -3.14853954 -15.55873966 115.46349335 -3.87714219
		 15.55863285 115.46350098 -3.87714124 14.3388567 119.31781006 -3.1485374 -13.13495731 119.30473328 -4.93994713
		 -14.35164356 115.64339447 -6.23272324 14.35153008 115.64338684 -6.23271847 13.13483906 119.30473328 -4.93994379
		 -14.94683361 111.47341156 -6.97177553 14.94672489 111.47341919 -6.97176933 -16.12651634 111.4575882 -4.40810156
		 16.12640572 111.45759583 -4.40809774 -14.6203804 106.91372681 -7.24960136 14.62027454 106.91374207 -7.24959421
		 -16.25178146 107.24357605 -4.3831439 16.25167084 107.24359131 -4.38313437 -13.48683357 103.054229736 -6.81772661
		 13.48672771 103.054252625 -6.81771708 -16.075231552 103.14077759 -4.20022488 16.075122833 103.14078522 -4.20021343
		 -18.21269608 102.96817017 -0.19110882 18.21258545 102.96820831 -0.19109787 -18.49605942 102.96118164 3.91563249
		 18.49595451 102.96118927 3.91564274 -16.060964584 102.79486084 7.90308189 16.060855865 102.79486847 7.90308905
		 -13.39203167 102.57344818 9.76639938 13.39192581 102.57346344 9.76640606 -9.39392185 101.89929199 10.84563065
		 9.39381313 101.89931488 10.84563541 -5.99442148 101.58676147 9.73954105 5.99431086 101.5867691 9.73954582
		 -3.38090587 100.11605072 -3.47307301 3.38079143 100.11605072 -3.47307301 2.54786396 110.64811707 12.69586372;
	setAttr ".vt[166:329]" 2.86936998 115.12674713 13.5933485 -6.1142593e-05 114.92446136 13.66629791
		 -3.6989473e-05 110.43087769 12.68475819 -2.86948848 115.12674713 13.59335136 -2.54798031 110.64811707 12.69586277
		 5.13307428 111.019271851 12.40497971 5.74458027 115.39733124 13.2649889 -5.74469757 115.39733124 13.26498795
		 -5.13319063 111.019271851 12.40498543 -4.14407e-05 106.43653107 10.65645885 2.027470827 106.65039825 10.79388332
		 -2.027586937 106.65039063 10.79387856 4.15453529 107.022369385 10.94024849 -4.15465069 107.022338867 10.94024944
		 0.00017153306 103.53741455 7.88577986 1.29039884 103.71020508 7.93401623 -1.29051447 103.71020508 7.9340086
		 2.69246984 103.70100403 8.60671711 -2.69258523 103.7009964 8.60671139 -5.6283676e-05 102.036605835 4.86259508
		 0.77362901 101.97625732 4.80879736 -0.77374876 101.97626495 4.80879498 1.47493696 100.89920044 4.73616934
		 -1.4750433 100.89920807 4.73616791 -5.8417379e-05 100.90264893 0.93419486 0.78095806 100.77384949 0.9036448
		 -0.78106618 100.77384186 0.90364397 1.4697417 99.75079346 0.88519162 -1.46985412 99.75080109 0.88519001
		 7.80294418 111.55821228 11.86073971 8.50488853 115.90262604 12.68010902 -8.50500679 115.90261841 12.68010998
		 -7.80305958 111.55821228 11.86073589 10.68894672 112.19465637 11.27468967 11.17250347 116.67451477 11.63640118
		 -11.17262173 116.67451477 11.63640213 -10.68905926 112.19464874 11.27468777 9.80402184 104.8035965 11.55839634
		 10.2933569 108.015739441 11.36645317 6.94150019 107.5189209 11.44534683 6.037644386 104.19761658 10.9309597
		 -10.29346848 108.015739441 11.36644745 -6.94161367 107.51891327 11.44534111 13.76563644 105.58600616 10.31091595
		 13.6030941 108.86420441 10.13305569 -13.33400536 112.93654633 9.81730366 -13.60320663 108.86419678 10.13304996
		 13.33388901 112.93655396 9.81730175 13.48890686 117.35479736 9.93307972 -13.48902512 117.35479736 9.93307972
		 15.44945908 113.56538391 7.89528322 15.091142654 118.092971802 7.6061573 -15.091258049 118.092971802 7.6061573
		 -15.44957733 113.56537628 7.89528465 17.11519623 114.77857971 4.24147844 15.97181034 119.013458252 4.17344618
		 -15.97193623 119.013458252 4.17344379 -17.11532211 114.77857208 4.24147701 16.44709396 106.20445251 8.45842648
		 15.95882034 109.50178528 8.38119507 -15.95893002 109.50177765 8.3811903 18.96229362 106.95358276 3.97795153
		 18.24874687 110.84989929 4.051329136 -18.24886513 110.84989166 4.051325321 -18.96240616 106.9535675 3.97794437
		 -16.44720459 106.20445251 8.45842171 -13.76574516 105.58599854 10.31091309 -9.80413246 104.80358887 11.55839157
		 -6.037755966 104.19760895 10.93095589 -1.12058592 101.54000092 -5.094833851 -5.14124393 100.50775146 -7.26081991
		 -4.10595512 102.55599976 -8.8228569 -1.050838709 103.2199173 -7.30290794 5.1411376 100.50775909 -7.260818
		 1.1204685 101.53998566 -5.094838619 1.050689459 103.21993256 -7.30290461 4.10584593 102.55599213 -8.82285023
		 -9.53042412 102.025390625 -9.10504532 -7.67227125 103.012542725 -9.94769859 7.67216492 103.012535095 -9.94769478
		 9.53031921 102.025398254 -9.1050272 -1.24208534 100.74297333 -3.36886835 -0.00011490973 100.93320465 -2.68141365
		 1.2419703 100.74295807 -3.3688705 -8.6862545 105.22982025 -10.80609894 -12.25708389 106.0039978027 -10.010406494
		 -13.2569952 111.45909882 -9.75770187 -9.18339634 110.70760345 -11.21961689 13.25688267 111.45910645 -9.75769711
		 12.25697613 106.0040130615 -10.010397911 8.68614388 105.2298584 -10.80608654 9.18328381 110.70761108 -11.21960926
		 -9.14371872 115.64766693 -10.14596939 -12.56398296 115.92046356 -8.83613396 12.56387043 115.92048645 -8.8361311
		 9.14360428 115.64770508 -10.14596558 18.039373398 111.31639099 -0.44566488 17.1114006 115.43481445 -0.14680561
		 -17.11150932 115.43480682 -0.14681026 -18.039482117 111.31638336 -0.44566962 18.56350517 107.16732788 -0.5263359
		 -18.56361198 107.16729736 -0.52634346 1.97232747 115.022247314 -10.055923462 2.36531329 119.37466431 -8.40793228
		 4.98807287 119.60038757 -8.57666206 5.28537178 115.381073 -10.45849133 -2.36543345 119.37466431 -8.40793324
		 -1.97244132 115.022216797 -10.055924416 -5.2854867 115.38106537 -10.45849228 -4.98818922 119.60038757 -8.57666397
		 -0.00011292524 114.96336365 -9.51796627 4.4125369e-05 119.24711609 -7.89178419 8.23504257 119.81298828 -8.18194962
		 -8.23515892 119.81298828 -8.18195152 -1.63316381 110.74186707 -10.65460014 -0.00015525849 110.83959961 -10.079864502
		 1.63303018 110.74186707 -10.65459156 -5.14311743 110.66092682 -11.31778812 5.14300346 110.66093445 -11.31778431
		 1.33818638 106.41732788 -9.64646244 0.00043818582 106.84619141 -8.98463058 -1.33834982 106.41730499 -9.64648056
		 4.61994696 105.70153809 -10.64316845 -4.62005997 105.70153046 -10.6431694 -8.3993771e-05 103.67455292 -6.70092487
		 -5.206955e-05 101.88654327 -4.64178133 -11.61825562 119.77581787 -7.039813519 11.61813831 119.77581787 -7.039805412
		 -15.9054451 119.59161377 0.16710396 15.90533447 119.59161377 0.16710785 -15.11996365 119.62644958 -3.42899156
		 -16.37447548 115.70642853 -4.15973186 16.37436676 115.70645142 -4.15973282 15.11984539 119.62644958 -3.4289906
		 -13.74770927 119.67680359 -5.45534897 -15.016841888 115.93088531 -6.76107359 15.016728401 115.93087769 -6.76106834
		 13.74758911 119.67680359 -5.45534563 -15.65206909 111.56191254 -7.51868296 15.65195942 111.56192017 -7.51867676
		 -16.9611969 111.56113434 -4.71936274 16.96108627 111.56114197 -4.71936083 -15.27025032 106.79055786 -7.85523748
		 15.27014542 106.79058838 -7.85522985 -17.057640076 107.22653198 -4.77632952 17.057529449 107.22654724 -4.77631998
		 -14.056006432 102.81311035 -7.44068146 14.055902481 102.81311798 -7.44067144 -16.83787346 103.072219849 -4.64724588
		 16.83776665 103.072227478 -4.64723492 -19.066785812 103.028121948 -0.40827858 19.066675186 103.028160095 -0.40826729
		 -19.32317543 103.052658081 4.10962534 19.32306862 103.05266571 4.10963583 -16.69518661 102.86627197 8.50286674
		 16.69507599 102.8662796 8.50287342 -13.76480484 102.62915802 10.56744576 13.76469803 102.62917328 10.56745338
		 -9.40843487 101.92434692 11.71197224 9.4083252 101.92435455 11.71197701 -5.58119631 101.44909668 10.47255611
		 5.58108425 101.44910431 10.47256184 -2.83307934 99.48036957 -3.73556519 2.8329668 99.48036957 -3.7355659;
	setAttr -s 664 ".ed";
	setAttr ".ed[0:165]"  165 166 1 166 167 0 167 168 1 168 165 1 169 170 1 170 168 1
		 167 169 0 171 172 1 172 166 0 165 171 1 173 174 1 174 170 1 169 173 0 168 175 1 175 176 1
		 176 165 1 170 177 1 177 175 1 176 178 1 178 171 1 174 179 1 179 177 1 175 180 1 180 181 1
		 181 176 1 177 182 1 182 180 1 181 183 1 183 178 1 179 184 1 184 182 1 180 185 1 185 186 1
		 186 181 1 182 187 1 187 185 1 186 188 1 188 183 1 184 189 1 189 187 1 185 190 1 190 191 1
		 191 186 1 187 192 1 192 190 1 191 193 1 193 188 0 189 194 0 194 192 1 195 196 1 196 172 0
		 171 195 1 197 198 1 198 174 1 173 197 0 199 200 1 200 196 0 195 199 1 201 202 1 202 198 1
		 197 201 0 203 204 1 204 205 1 205 206 1 206 203 1 202 207 1 207 208 1 208 198 1 209 210 1
		 210 204 1 203 209 1 211 212 1 212 207 1 202 211 1 213 214 1 214 200 0 199 213 1 215 211 1
		 201 215 0 216 217 1 217 214 0 213 216 1 218 219 1 219 211 1 215 218 0 220 221 1 221 217 0
		 216 220 1 222 223 1 223 219 1 218 222 0 224 225 1 225 210 1 209 224 1 219 226 1 226 212 1
		 227 228 1 228 225 1 224 227 1 223 229 1 229 226 1 228 220 1 216 225 1 213 210 1 199 204 1
		 195 205 1 229 230 1 230 231 1 231 226 1 231 232 1 232 212 1 232 233 1 233 207 1 233 234 1
		 234 208 1 235 236 1 236 237 1 237 238 1 238 235 1 239 240 1 240 241 1 241 242 1 242 239 1
		 243 244 1 244 237 1 236 243 0 245 246 1 246 239 0 242 245 1 192 247 1 247 248 1 248 190 1
		 249 191 1 248 249 1 250 244 1 243 251 1 251 250 1 251 252 1 252 253 1 253 250 1 254 255 1
		 255 256 1 256 257 1 257 254 1 258 253 1 252 259 1 259 258 1 260 254 1 257 261 1 261 260 1
		 245 256 1 255 246 1 228 262 1 262 263 1 263 220 1 223 264 1 264 265 1 265 229 1 227 266 1
		 266 262 1 265 267 1 267 230 1 268 269 1 269 270 0 270 271 1 271 268 1;
	setAttr ".ed[166:331]" 272 273 1 273 274 1 274 275 1 275 272 0 276 277 1 277 269 0
		 268 276 1 276 273 1 272 277 0 278 261 1 261 271 1 270 278 0 258 279 1 279 275 0 274 258 1
		 280 273 1 276 281 1 281 280 1 268 282 1 282 281 1 283 274 1 280 283 1 271 284 1 284 282 1
		 283 253 1 257 284 1 282 285 1 285 286 1 286 281 1 287 280 1 286 287 1 284 288 1 288 285 1
		 289 283 1 287 289 1 256 288 1 289 250 1 286 290 1 290 238 1 238 287 1 285 241 1 241 290 1
		 237 289 1 288 242 1 291 290 1 240 291 1 291 235 1 247 235 1 291 248 1 240 249 1 259 292 1
		 292 279 0 293 260 1 278 293 0 222 294 0 294 264 1 263 295 1 295 221 0 296 297 1 297 264 1
		 294 296 0 298 299 1 299 295 0 263 298 1 300 301 1 301 297 1 296 300 0 302 303 1 303 299 0
		 298 302 1 300 292 0 259 301 1 302 260 1 293 303 0 304 301 1 252 304 1 302 305 1 305 254 1
		 306 297 1 304 306 1 298 307 1 307 305 1 306 265 1 262 307 1 308 304 1 251 308 1 305 309 1
		 309 255 1 310 306 1 308 310 1 307 311 1 311 309 1 310 267 1 266 311 1 208 179 1 178 205 1
		 234 184 1 183 206 1 312 308 1 243 312 0 309 313 1 313 246 0 314 310 1 312 314 0 311 315 1
		 315 313 0 316 267 1 314 316 0 266 317 1 317 315 0 316 318 0 318 230 1 227 319 1 319 317 0
		 318 320 0 320 231 1 321 319 0 224 321 1 320 322 0 322 232 1 209 323 1 323 321 0 322 324 0
		 324 233 1 325 323 0 203 325 1 324 326 0 326 234 1 327 325 0 206 327 1 326 189 0 188 327 0
		 194 328 0 328 247 1 329 193 0 249 329 1 328 236 0 239 329 0 0 3 1 3 2 1 2 1 0 1 0 1
		 4 2 0 3 5 1 5 4 1 6 0 1 1 7 0 7 6 1 8 4 0 5 9 1 9 8 1 0 11 1 11 10 1 10 3 1 10 12 1
		 12 5 1 6 13 1 13 11 1 12 14 1 14 9 1 11 16 1 16 15 1 15 10 1 15 17 1 17 12 1 13 18 1;
	setAttr ".ed[332:497]" 18 16 1 17 19 1 19 14 1 16 21 1 21 20 1 20 15 1 20 22 1
		 22 17 1 18 23 1 23 21 1 22 24 1 24 19 1 21 26 1 26 25 1 25 20 1 25 27 1 27 22 1 23 28 0
		 28 26 1 27 29 1 29 24 0 30 6 1 7 31 0 31 30 1 32 8 0 9 33 1 33 32 1 34 30 1 31 35 0
		 35 34 1 36 32 0 33 37 1 37 36 1 38 41 1 41 40 1 40 39 1 39 38 1 33 43 1 43 42 1 42 37 1
		 44 38 1 39 45 1 45 44 1 46 37 1 42 47 1 47 46 1 48 34 1 35 49 0 49 48 1 50 36 0 46 50 1
		 51 48 1 49 52 0 52 51 1 53 50 0 46 54 1 54 53 1 55 51 1 52 56 0 56 55 1 57 53 0 54 58 1
		 58 57 1 59 44 1 45 60 1 60 59 1 47 61 1 61 54 1 62 59 1 60 63 1 63 62 1 61 64 1 64 58 1
		 60 51 1 55 63 1 45 48 1 39 34 1 40 30 1 61 66 1 66 65 1 65 64 1 47 67 1 67 66 1 42 68 1
		 68 67 1 43 69 1 69 68 1 70 73 1 73 72 1 72 71 1 71 70 1 74 77 1 77 76 1 76 75 1 75 74 1
		 78 71 0 72 79 1 79 78 1 80 77 1 74 81 0 81 80 1 25 83 1 83 82 1 82 27 1 84 83 1 26 84 1
		 85 86 1 86 78 1 79 85 1 85 88 1 88 87 1 87 86 1 89 92 1 92 91 1 91 90 1 90 89 1 93 94 1
		 94 87 1 88 93 1 95 96 1 96 92 1 89 95 1 81 90 1 91 80 1 55 98 1 98 97 1 97 63 1 64 100 1
		 100 99 1 99 58 1 97 101 1 101 62 1 65 102 1 102 100 1 103 106 1 106 105 1 105 104 0
		 104 103 1 107 110 0 110 109 1 109 108 1 108 107 1 111 103 1 104 112 0 112 111 1 112 107 0
		 108 111 1 113 105 0 106 96 1 96 113 1 93 109 1 110 114 0 114 93 1 115 116 1 116 111 1
		 108 115 1 116 117 1 117 103 1 118 115 1 109 118 1 117 119 1 119 106 1 88 118 1 119 92 1
		 116 121 1 121 120 1;
	setAttr ".ed[498:663]" 120 117 1 122 121 1 115 122 1 120 123 1 123 119 1 124 122 1
		 118 124 1 123 91 1 85 124 1 122 73 1 73 125 1 125 121 1 125 76 1 76 120 1 124 72 1
		 77 123 1 126 75 1 125 126 1 70 126 1 83 126 1 70 82 1 84 75 1 114 127 0 127 94 1
		 128 113 0 95 128 1 99 129 1 129 57 0 56 130 0 130 98 1 131 129 0 99 132 1 132 131 1
		 133 98 1 130 134 0 134 133 1 135 131 0 132 136 1 136 135 1 137 133 1 134 138 0 138 137 1
		 136 94 1 127 135 0 138 128 0 95 137 1 139 87 1 136 139 1 89 140 1 140 137 1 141 139 1
		 132 141 1 140 142 1 142 133 1 100 141 1 142 97 1 143 86 1 139 143 1 90 144 1 144 140 1
		 145 143 1 141 145 1 144 146 1 146 142 1 102 145 1 146 101 1 14 43 1 40 13 1 19 69 1
		 41 18 1 147 78 0 143 147 1 81 148 0 148 144 1 149 147 0 145 149 1 148 150 0 150 146 1
		 151 149 0 102 151 1 150 152 0 152 101 1 65 153 1 153 151 0 152 154 0 154 62 1 66 155 1
		 155 153 0 156 59 1 154 156 0 67 157 1 157 155 0 156 158 0 158 44 1 68 159 1 159 157 0
		 160 38 1 158 160 0 69 161 1 161 159 0 162 41 1 160 162 0 24 161 0 162 23 0 82 163 1
		 163 29 0 164 84 1 28 164 0 71 163 0 164 74 0 2 167 1 166 1 1 4 169 1 172 7 1 8 173 1
		 23 188 1 193 28 0 29 194 0 189 24 1 196 31 1 32 197 1 200 35 1 36 201 1 214 49 1
		 50 215 1 217 52 1 53 218 1 221 56 1 57 222 1 78 243 1 236 71 1 74 239 1 246 81 1
		 105 270 1 269 104 1 107 272 1 275 110 1 277 112 0 113 278 1 279 114 1 292 127 1 128 293 1
		 129 294 1 295 130 1 131 296 1 299 134 1 135 300 1 303 138 1 147 312 1 313 148 1 149 314 1
		 315 150 1 151 316 1 317 152 1 153 318 1 319 154 1 155 320 1 321 156 1 157 322 1 323 158 1
		 159 324 1 325 160 1 161 326 1 327 162 1 163 328 1 329 164 1;
	setAttr -s 448 ".n";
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
	setAttr ".n[332:447]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20;
	setAttr -s 332 -ch 1328 ".fc[0:331]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 355 473 3
		f 4 4 5 -3 6
		mu 0 4 471 5 3 473
		f 4 7 8 -1 9
		mu 0 4 6 358 355 0
		f 4 10 11 -5 12
		mu 0 4 469 9 5 471
		f 4 -4 13 14 15
		mu 0 4 0 3 10 11
		f 4 -6 16 17 -14
		mu 0 4 3 5 12 10
		f 4 -10 -16 18 19
		mu 0 4 6 0 11 13
		f 4 -12 20 21 -17
		mu 0 4 5 9 14 12
		f 4 -15 22 23 24
		mu 0 4 11 10 15 16
		f 4 -18 25 26 -23
		mu 0 4 10 12 17 15
		f 4 -19 -25 27 28
		mu 0 4 13 11 16 18
		f 4 -22 29 30 -26
		mu 0 4 12 14 19 17
		f 4 -24 31 32 33
		mu 0 4 16 15 20 21
		f 4 -27 34 35 -32
		mu 0 4 15 17 22 20
		f 4 -28 -34 36 37
		mu 0 4 18 16 21 422
		f 4 -31 38 39 -35
		mu 0 4 17 19 362 22
		f 4 -33 40 41 42
		mu 0 4 21 20 25 26
		f 4 -36 43 44 -41
		mu 0 4 20 22 27 25
		f 4 -37 -43 45 46
		mu 0 4 422 21 26 360
		f 4 -40 47 48 -44
		mu 0 4 22 362 420 27
		f 4 49 50 -8 51
		mu 0 4 30 364 358 6
		f 4 52 53 -11 54
		mu 0 4 467 33 9 469
		f 4 55 56 -50 57
		mu 0 4 34 366 364 30
		f 4 58 59 -53 60
		mu 0 4 465 37 33 467
		f 4 61 62 63 64
		mu 0 4 38 39 40 41
		f 4 65 66 67 -60
		mu 0 4 37 42 43 33
		f 4 68 69 -62 70
		mu 0 4 44 45 39 38
		f 4 71 72 -66 73
		mu 0 4 46 47 42 37
		f 4 74 75 -56 76
		mu 0 4 48 368 366 34
		f 4 77 -74 -59 78
		mu 0 4 463 46 37 465
		f 4 79 80 -75 81
		mu 0 4 51 370 368 48
		f 4 82 83 -78 84
		mu 0 4 461 54 46 463
		f 4 85 86 -80 87
		mu 0 4 55 372 370 51
		f 4 88 89 -83 90
		mu 0 4 453 58 54 461
		f 4 91 92 -69 93
		mu 0 4 59 60 45 44
		f 4 94 95 -72 -84
		mu 0 4 54 61 47 46
		f 4 96 97 -92 98
		mu 0 4 62 63 60 59
		f 4 99 100 -95 -90
		mu 0 4 58 64 61 54
		f 4 -98 101 -88 102
		mu 0 4 60 63 55 51
		f 4 -93 -103 -82 103
		mu 0 4 45 60 51 48
		f 4 -70 -104 -77 104
		mu 0 4 39 45 48 34
		f 4 -63 -105 -58 105
		mu 0 4 40 39 34 30
		f 4 -101 106 107 108
		mu 0 4 61 64 65 66
		f 4 -96 -109 109 110
		mu 0 4 47 61 66 67
		f 4 -73 -111 111 112
		mu 0 4 42 47 67 68
		f 4 -67 -113 113 114
		mu 0 4 43 42 68 69
		f 4 115 116 117 118
		mu 0 4 70 374 72 73
		f 4 119 120 121 122
		mu 0 4 415 75 76 77
		f 4 123 124 -117 125
		mu 0 4 442 79 72 374
		f 4 126 127 -123 128
		mu 0 4 80 376 415 77
		f 4 129 130 131 -45
		mu 0 4 82 83 84 85
		f 4 132 -42 -132 133
		mu 0 4 86 87 85 84
		f 4 134 -124 135 136
		mu 0 4 88 79 442 89
		f 4 137 138 139 -137
		mu 0 4 89 90 91 88
		f 4 140 141 142 143
		mu 0 4 92 93 94 95
		f 4 144 -139 145 146
		mu 0 4 96 91 90 97
		f 4 147 -144 148 149
		mu 0 4 98 92 95 99
		f 4 150 -142 151 -127
		mu 0 4 80 94 93 376
		f 4 -102 152 153 154
		mu 0 4 55 63 100 101
		f 4 -100 155 156 157
		mu 0 4 64 58 102 103
		f 4 -97 158 159 -153
		mu 0 4 63 62 104 100
		f 4 -107 -158 160 161
		mu 0 4 65 64 103 105
		f 4 162 163 164 165
		mu 0 4 106 378 457 109
		f 4 166 167 168 169
		mu 0 4 458 111 112 380
		f 4 170 171 -163 172
		mu 0 4 114 382 378 106
		f 4 -171 173 -167 174
		mu 0 4 382 114 111 458
		f 4 175 176 -165 177
		mu 0 4 454 99 109 457
		f 4 178 179 -169 180
		mu 0 4 96 384 380 112
		f 4 181 -174 182 183
		mu 0 4 118 111 114 119
		f 4 184 185 -183 -173
		mu 0 4 106 120 119 114
		f 4 186 -168 -182 187
		mu 0 4 121 112 111 118
		f 4 188 189 -185 -166
		mu 0 4 109 122 120 106
		f 4 -187 190 -145 -181
		mu 0 4 112 121 91 96
		f 4 -189 -177 -149 191
		mu 0 4 122 109 99 95
		f 4 192 193 194 -186
		mu 0 4 120 123 124 119
		f 4 195 -184 -195 196
		mu 0 4 125 118 119 124
		f 4 197 198 -193 -190
		mu 0 4 122 126 123 120
		f 4 199 -188 -196 200
		mu 0 4 127 121 118 125
		f 4 -143 201 -198 -192
		mu 0 4 95 94 126 122
		f 4 -140 -191 -200 202
		mu 0 4 88 91 121 127
		f 4 203 204 205 -197
		mu 0 4 124 128 73 125
		f 4 -204 -194 206 207
		mu 0 4 128 124 123 76
		f 4 -206 -118 208 -201
		mu 0 4 125 73 72 127
		f 4 -207 -199 209 -122
		mu 0 4 76 123 126 77
		f 4 -203 -209 -125 -135
		mu 0 4 88 127 72 79
		f 4 -202 -151 -129 -210
		mu 0 4 126 94 80 77
		f 4 210 -208 -121 211
		mu 0 4 129 128 76 75
		f 4 -211 212 -119 -205
		mu 0 4 128 129 70 73
		f 4 213 -213 214 -131
		mu 0 4 83 70 129 84
		f 4 215 -134 -215 -212
		mu 0 4 75 86 84 129
		f 4 216 217 -179 -147
		mu 0 4 97 385 384 96
		f 4 218 -150 -176 219
		mu 0 4 444 98 99 454
		f 4 220 221 -156 -89
		mu 0 4 453 451 102 58
		f 4 -155 222 223 -86
		mu 0 4 55 101 388 372
		f 4 224 225 -222 226
		mu 0 4 448 135 102 451
		f 4 227 228 -223 229
		mu 0 4 136 390 388 101
		f 4 230 231 -225 232
		mu 0 4 446 139 140 449
		f 4 233 234 -228 235
		mu 0 4 141 392 393 143
		f 4 -231 236 -217 237
		mu 0 4 139 446 385 97
		f 4 -234 238 -219 239
		mu 0 4 392 141 98 444
		f 4 240 -238 -146 241
		mu 0 4 144 139 97 90
		f 4 242 243 -148 -239
		mu 0 4 141 145 92 98
		f 4 244 -232 -241 245
		mu 0 4 146 140 139 144
		f 4 246 247 -243 -236
		mu 0 4 143 147 145 141
		f 4 -157 -226 -245 248
		mu 0 4 103 102 135 148
		f 4 -154 249 -247 -230
		mu 0 4 101 100 149 136
		f 4 250 -242 -138 251
		mu 0 4 150 144 90 89
		f 4 252 253 -141 -244
		mu 0 4 145 151 93 92
		f 4 254 -246 -251 255
		mu 0 4 152 146 144 150
		f 4 256 257 -253 -248
		mu 0 4 147 153 151 145
		f 4 -161 -249 -255 258
		mu 0 4 105 103 148 154
		f 4 -160 259 -257 -250
		mu 0 4 100 104 155 149
		f 4 -54 -68 260 -21
		mu 0 4 9 33 43 14
		f 4 -52 -20 261 -106
		mu 0 4 30 6 13 40
		f 4 -261 -115 262 -30
		mu 0 4 14 43 69 19
		f 4 -262 -29 263 -64
		mu 0 4 40 13 18 41
		f 4 264 -252 -136 265
		mu 0 4 440 150 89 442
		f 4 266 267 -152 -254
		mu 0 4 151 395 376 93
		f 4 268 -256 -265 269
		mu 0 4 437 152 150 440
		f 4 270 271 -267 -258
		mu 0 4 153 397 395 151
		f 4 272 -259 -269 273
		mu 0 4 435 105 154 438
		f 4 274 275 -271 -260
		mu 0 4 104 399 400 155
		f 4 -162 -273 276 277
		mu 0 4 65 105 435 433
		f 4 -275 -159 278 279
		mu 0 4 399 104 62 402
		f 4 280 281 -108 -278
		mu 0 4 433 431 66 65
		f 4 282 -279 -99 283
		mu 0 4 404 402 62 59
		f 4 -282 284 285 -110
		mu 0 4 66 431 429 67
		f 4 -284 -94 286 287
		mu 0 4 404 59 44 406
		f 4 288 289 -112 -286
		mu 0 4 429 427 68 67
		f 4 290 -287 -71 291
		mu 0 4 408 406 44 38
		f 4 292 293 -114 -290
		mu 0 4 427 424 69 68
		f 4 294 -292 -65 295
		mu 0 4 410 408 38 41
		f 4 -263 -294 296 -39
		mu 0 4 19 69 424 362
		f 4 -264 -38 297 -296
		mu 0 4 41 18 422 410
		f 4 298 299 -130 -49
		mu 0 4 421 417 83 82
		f 4 300 -46 -133 301
		mu 0 4 413 414 87 86
		f 4 -116 -214 -300 302
		mu 0 4 374 70 83 417
		f 4 -120 303 -302 -216
		mu 0 4 75 415 413 86
		f 4 304 305 306 307
		mu 0 4 175 178 177 176
		f 4 308 -306 309 310
		mu 0 4 179 177 178 180
		f 4 311 -308 312 313
		mu 0 4 181 175 176 182
		f 4 314 -311 315 316
		mu 0 4 183 179 180 184
		f 4 317 318 319 -305
		mu 0 4 175 186 185 178
		f 4 -320 320 321 -310
		mu 0 4 178 185 187 180
		f 4 322 323 -318 -312
		mu 0 4 181 188 186 175
		f 4 -322 324 325 -316
		mu 0 4 180 187 189 184
		f 4 326 327 328 -319
		mu 0 4 186 191 190 185
		f 4 -329 329 330 -321
		mu 0 4 185 190 192 187
		f 4 331 332 -327 -324
		mu 0 4 188 193 191 186
		f 4 -331 333 334 -325
		mu 0 4 187 192 194 189
		f 4 335 336 337 -328
		mu 0 4 191 196 195 190
		f 4 -338 338 339 -330
		mu 0 4 190 195 197 192
		f 4 340 341 -336 -333
		mu 0 4 193 198 196 191
		f 4 -340 342 343 -334
		mu 0 4 192 197 199 194
		f 4 344 345 346 -337
		mu 0 4 196 201 200 195
		f 4 -347 347 348 -339
		mu 0 4 195 200 202 197
		f 4 349 350 -345 -342
		mu 0 4 198 203 201 196
		f 4 -349 351 352 -343
		mu 0 4 197 202 204 199
		f 4 353 -314 354 355
		mu 0 4 205 181 182 206
		f 4 356 -317 357 358
		mu 0 4 207 183 184 208
		f 4 359 -356 360 361
		mu 0 4 209 205 206 210
		f 4 362 -359 363 364
		mu 0 4 211 207 208 212
		f 4 365 366 367 368
		mu 0 4 213 216 215 214
		f 4 -364 369 370 371
		mu 0 4 212 208 218 217
		f 4 372 -369 373 374
		mu 0 4 219 213 214 220
		f 4 375 -372 376 377
		mu 0 4 221 212 217 222
		f 4 378 -362 379 380
		mu 0 4 223 209 210 224
		f 4 381 -365 -376 382
		mu 0 4 225 211 212 221
		f 4 383 -381 384 385
		mu 0 4 226 223 224 227
		f 4 386 -383 387 388
		mu 0 4 228 225 221 229
		f 4 389 -386 390 391
		mu 0 4 230 226 227 231
		f 4 392 -389 393 394
		mu 0 4 232 228 229 233
		f 4 395 -375 396 397
		mu 0 4 234 219 220 235
		f 4 -388 -378 398 399
		mu 0 4 229 221 222 236
		f 4 400 -398 401 402
		mu 0 4 237 234 235 238
		f 4 -394 -400 403 404
		mu 0 4 233 229 236 239
		f 4 405 -390 406 -402
		mu 0 4 235 226 230 238
		f 4 407 -384 -406 -397
		mu 0 4 220 223 226 235
		f 4 408 -379 -408 -374
		mu 0 4 214 209 223 220
		f 4 409 -360 -409 -368
		mu 0 4 215 205 209 214
		f 4 410 411 412 -404
		mu 0 4 236 241 240 239
		f 4 413 414 -411 -399
		mu 0 4 222 242 241 236
		f 4 415 416 -414 -377
		mu 0 4 217 243 242 222
		f 4 417 418 -416 -371
		mu 0 4 218 244 243 217
		f 4 419 420 421 422
		mu 0 4 245 248 247 246
		f 4 423 424 425 426
		mu 0 4 249 252 251 250
		f 4 427 -422 428 429
		mu 0 4 253 246 247 254
		f 4 430 -424 431 432
		mu 0 4 255 252 249 256
		f 4 -348 433 434 435
		mu 0 4 257 260 259 258
		f 4 436 -434 -346 437
		mu 0 4 261 259 260 262
		f 4 438 439 -430 440
		mu 0 4 263 264 253 254
		f 4 -439 441 442 443
		mu 0 4 264 263 266 265
		f 4 444 445 446 447
		mu 0 4 267 270 269 268
		f 4 448 449 -443 450
		mu 0 4 271 272 265 266
		f 4 451 452 -445 453
		mu 0 4 273 274 270 267
		f 4 -433 454 -447 455
		mu 0 4 255 256 268 269
		f 4 456 457 458 -407
		mu 0 4 230 276 275 238
		f 4 459 460 461 -405
		mu 0 4 239 278 277 233
		f 4 -459 462 463 -403
		mu 0 4 238 275 279 237
		f 4 464 465 -460 -413
		mu 0 4 240 280 278 239
		f 4 466 467 468 469
		mu 0 4 281 284 283 282
		f 4 470 471 472 473
		mu 0 4 285 288 287 286
		f 4 474 -470 475 476
		mu 0 4 289 281 282 290
		f 4 477 -474 478 -477
		mu 0 4 290 285 286 289
		f 4 479 -468 480 481
		mu 0 4 291 283 284 274
		f 4 482 -472 483 484
		mu 0 4 271 287 288 292
		f 4 485 486 -479 487
		mu 0 4 293 294 289 286
		f 4 -475 -487 488 489
		mu 0 4 281 289 294 295
		f 4 490 -488 -473 491
		mu 0 4 296 293 286 287
		f 4 -467 -490 492 493
		mu 0 4 284 281 295 297
		f 4 -483 -451 494 -492
		mu 0 4 287 271 266 296
		f 4 495 -453 -481 -494
		mu 0 4 297 270 274 284
		f 4 -489 496 497 498
		mu 0 4 295 294 299 298
		f 4 499 -497 -486 500
		mu 0 4 300 299 294 293
		f 4 -493 -499 501 502
		mu 0 4 297 295 298 301
		f 4 503 -501 -491 504
		mu 0 4 302 300 293 296
		f 4 -496 -503 505 -446
		mu 0 4 270 297 301 269
		f 4 506 -505 -495 -442
		mu 0 4 263 302 296 266
		f 4 -500 507 508 509
		mu 0 4 299 300 248 303
		f 4 510 511 -498 -510
		mu 0 4 303 251 298 299
		f 4 -504 512 -421 -508
		mu 0 4 300 302 247 248
		f 4 -425 513 -502 -512
		mu 0 4 251 252 301 298
		f 4 -441 -429 -513 -507
		mu 0 4 263 254 247 302
		f 4 -514 -431 -456 -506
		mu 0 4 301 252 255 269
		f 4 514 -426 -511 515
		mu 0 4 304 250 251 303
		f 4 -509 -420 516 -516
		mu 0 4 303 248 245 304
		f 4 -435 517 -517 518
		mu 0 4 258 259 304 245
		f 4 -515 -518 -437 519
		mu 0 4 250 304 259 261
		f 4 -449 -485 520 521
		mu 0 4 272 271 292 305
		f 4 522 -482 -452 523
		mu 0 4 306 291 274 273
		f 4 -395 -462 524 525
		mu 0 4 232 233 277 307
		f 4 -392 526 527 -457
		mu 0 4 230 231 308 276
		f 4 528 -525 529 530
		mu 0 4 309 307 277 310
		f 4 531 -528 532 533
		mu 0 4 311 276 308 312
		f 4 534 -531 535 536
		mu 0 4 313 316 315 314
		f 4 537 -534 538 539
		mu 0 4 317 320 319 318
		f 4 540 -522 541 -537
		mu 0 4 314 272 305 313
		f 4 542 -524 543 -540
		mu 0 4 318 306 273 317
		f 4 544 -450 -541 545
		mu 0 4 321 265 272 314
		f 4 -544 -454 546 547
		mu 0 4 317 273 267 322
		f 4 548 -546 -536 549
		mu 0 4 323 321 314 315
		f 4 -538 -548 550 551
		mu 0 4 320 317 322 324
		f 4 552 -550 -530 -461
		mu 0 4 278 325 310 277
		f 4 -532 -552 553 -458
		mu 0 4 276 311 326 275
		f 4 554 -444 -545 555
		mu 0 4 327 264 265 321
		f 4 -547 -448 556 557
		mu 0 4 322 267 268 328
		f 4 558 -556 -549 559
		mu 0 4 329 327 321 323
		f 4 -551 -558 560 561
		mu 0 4 324 322 328 330
		f 4 562 -560 -553 -466
		mu 0 4 280 331 325 278
		f 4 -554 -562 563 -463
		mu 0 4 275 326 332 279
		f 4 -326 564 -370 -358
		mu 0 4 184 189 218 208
		f 4 -410 565 -323 -354
		mu 0 4 205 215 188 181
		f 4 -335 566 -418 -565
		mu 0 4 189 194 244 218
		f 4 -367 567 -332 -566
		mu 0 4 215 216 193 188
		f 4 568 -440 -555 569
		mu 0 4 333 253 264 327
		f 4 -557 -455 570 571
		mu 0 4 328 268 256 334
		f 4 572 -570 -559 573
		mu 0 4 335 333 327 329
		f 4 -561 -572 574 575
		mu 0 4 330 328 334 336
		f 4 576 -574 -563 577
		mu 0 4 337 338 331 280
		f 4 -564 -576 578 579
		mu 0 4 279 332 340 339
		f 4 580 581 -578 -465
		mu 0 4 240 341 337 280
		f 4 582 583 -464 -580
		mu 0 4 339 342 237 279
		f 4 -581 -412 584 585
		mu 0 4 341 240 241 343
		f 4 586 -401 -584 587
		mu 0 4 344 234 237 342
		f 4 -415 588 589 -585
		mu 0 4 241 242 345 343
		f 4 590 591 -396 -587
		mu 0 4 344 346 219 234
		f 4 -589 -417 592 593
		mu 0 4 345 242 243 347
		f 4 594 -373 -592 595
		mu 0 4 348 213 219 346
		f 4 -593 -419 596 597
		mu 0 4 347 243 244 349
		f 4 598 -366 -595 599
		mu 0 4 350 216 213 348
		f 4 -344 600 -597 -567
		mu 0 4 194 199 349 244
		f 4 -599 601 -341 -568
		mu 0 4 216 350 198 193
		f 4 -352 -436 602 603
		mu 0 4 351 257 258 352
		f 4 604 -438 -351 605
		mu 0 4 353 261 262 354
		f 4 606 -603 -519 -423
		mu 0 4 246 352 258 245
		f 4 -520 -605 607 -427
		mu 0 4 250 261 353 249
		f 4 -307 608 -2 609
		mu 0 4 1 2 356 472
		f 4 -309 610 -7 -609
		mu 0 4 2 4 357 356
		f 4 -313 -610 -9 611
		mu 0 4 7 1 472 470
		f 4 -315 612 -13 -611
		mu 0 4 4 8 359 357
		f 4 -350 613 -47 614
		mu 0 4 476 23 361 477
		f 4 -353 615 -48 616
		mu 0 4 24 29 363 425
		f 4 -355 -612 -51 617
		mu 0 4 31 7 470 468
		f 4 -357 618 -55 -613
		mu 0 4 8 32 365 359
		f 4 -361 -618 -57 619
		mu 0 4 35 31 468 466
		f 4 -363 620 -61 -619
		mu 0 4 32 36 367 365
		f 4 -380 -620 -76 621
		mu 0 4 49 35 466 464
		f 4 -382 622 -79 -621
		mu 0 4 36 50 369 367
		f 4 -385 -622 -81 623
		mu 0 4 52 49 464 462
		f 4 -387 624 -85 -623
		mu 0 4 50 53 371 369
		f 4 -391 -624 -87 625
		mu 0 4 56 52 462 452
		f 4 -393 626 -91 -625
		mu 0 4 53 57 373 371
		f 4 -428 627 -126 628
		mu 0 4 71 78 375 418
		f 4 -432 629 -128 630
		mu 0 4 81 74 377 441
		f 4 -469 631 -164 632
		mu 0 4 107 108 379 460
		f 4 -471 633 -170 634
		mu 0 4 113 110 381 456
		f 4 -476 -633 -172 635
		mu 0 4 115 107 460 459
		f 4 -478 -636 -175 -634
		mu 0 4 110 474 475 381
		f 4 -480 636 -178 -632
		mu 0 4 108 116 383 379
		f 4 -484 -635 -180 637
		mu 0 4 117 113 456 455
		f 4 -521 -638 -218 638
		mu 0 4 130 117 455 445
		f 4 -523 639 -220 -637
		mu 0 4 116 131 386 383
		f 4 -526 640 -221 -627
		mu 0 4 57 132 387 373
		f 4 -527 -626 -224 641
		mu 0 4 133 56 452 450
		f 4 -529 642 -227 -641
		mu 0 4 132 134 389 387
		f 4 -533 -642 -229 643
		mu 0 4 137 133 450 447
		f 4 -535 644 -233 -643
		mu 0 4 134 138 391 389
		f 4 -539 -644 -235 645
		mu 0 4 142 137 447 443
		f 4 -542 -639 -237 -645
		mu 0 4 138 130 445 391
		f 4 -543 -646 -240 -640
		mu 0 4 131 142 443 386
		f 4 -569 646 -266 -628
		mu 0 4 78 156 394 375
		f 4 -571 -631 -268 647
		mu 0 4 157 81 441 439
		f 4 -573 648 -270 -647
		mu 0 4 156 158 396 394
		f 4 -575 -648 -272 649
		mu 0 4 159 157 439 436
		f 4 -577 650 -274 -649
		mu 0 4 158 160 398 396
		f 4 -579 -650 -276 651
		mu 0 4 161 159 436 434
		f 4 -582 652 -277 -651
		mu 0 4 160 162 401 398
		f 4 -583 -652 -280 653
		mu 0 4 163 161 434 432
		f 4 -586 654 -281 -653
		mu 0 4 162 164 403 401
		f 4 -588 -654 -283 655
		mu 0 4 165 163 432 430
		f 4 -590 656 -285 -655
		mu 0 4 164 166 405 403
		f 4 -591 -656 -288 657
		mu 0 4 167 165 430 428
		f 4 -594 658 -289 -657
		mu 0 4 166 168 407 405
		f 4 -596 -658 -291 659
		mu 0 4 169 167 428 426
		f 4 -598 660 -293 -659
		mu 0 4 168 170 409 407
		f 4 -600 -660 -295 661
		mu 0 4 171 169 426 423
		f 4 -601 -617 -297 -661
		mu 0 4 170 24 425 409
		f 4 -602 -662 -298 -614
		mu 0 4 23 171 423 361
		f 4 -604 662 -299 -616
		mu 0 4 172 173 412 411
		f 4 -606 -615 -301 663
		mu 0 4 174 28 419 416
		f 4 -607 -629 -303 -663
		mu 0 4 173 71 418 412
		f 4 -608 -664 -304 -630
		mu 0 4 74 174 416 377;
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
createNode skinCluster -n "DETALES_Trusy_small_DETALES_skinCluster";
	rename -uid "988E0105-4CFF-95A4-873F-93A36259A0F7";
	setAttr -s 330 ".wl";
	setAttr ".wl[0:128].w"
		4 1 0.80053138423655079 2 0.1210155204331371 4 0.031749127803412013 
		5 0.046703967526900071
		4 1 0.90311259031295776 2 0.054639680825768006 4 0.017593914977624747 
		5 0.024653813883649477
		4 1 0.91744476556777954 2 0.051067136170510223 4 0.011452804395503051 
		5 0.020035293866207185
		4 1 0.82233148897518582 2 0.12719029255911926 4 0.019203080323378464 
		5 0.031275138142316361
		4 1 0.90305382013320923 2 0.054654563297756781 4 0.024717743189661294 
		5 0.017573873379372683
		4 1 0.79909072584282581 2 0.12220040335997433 4 0.046733423882281626 
		5 0.03197544691491825
		4 1 0.76800975966209084 2 0.11616480397995699 4 0.034085234355689976 
		5 0.081740202002262216
		4 1 0.87638652324676514 2 0.05960761430320273 4 0.018694902672895156 
		5 0.045310959777136978
		4 1 0.87606227397918701 2 0.059677857320212087 4 0.045555772238886502 
		5 0.018704096461714396
		4 1 0.76666556449810896 2 0.11735137305063768 4 0.081547293125057568 
		5 0.034435769326195721
		3 1 0.9449291924787897 4 0.026516979165312884 5 0.028553828355897315
		3 1 0.92197034297093738 4 0.0098923726668643415 5 0.068137284362198236
		3 1 0.92288721257433837 4 0.067232834825850601 5 0.0098799525998110368
		3 1 0.85758549237578663 4 0.0039319513581984409 5 0.13848255626601488
		3 1 0.86146767147568348 4 0.13498304036603104 5 0.0035492881582855442
		3 1 0.8663824823900107 4 0.064856657939527773 5 0.068760859670461583
		4 1 0.83791687380624913 2 0.0017184815447743803 4 0.033385951420119138 
		5 0.12697869322885738
		4 1 0.84146722953630992 2 0.0019688129369729614 4 0.12200575068821272 
		5 0.034558206838504447
		4 1 0.75791702462267385 2 0.005898462079757979 4 0.020039110128991056 
		5 0.21614540316857717
		4 1 0.76993495061410633 2 0.0069130127211869778 4 0.2026806756295628 
		5 0.020471361035143971
		3 1 0.83810997968049095 4 0.07723610589293628 5 0.084653914426572802
		3 1 0.80641218271954374 4 0.03883633117129838 5 0.15475148610915793
		3 1 0.80756170405503658 4 0.15322076231109027 5 0.03921753363387314
		4 1 0.70098460915575045 2 0.0026839441809078011 4 0.026748897102631002 
		5 0.26958254956071087
		4 1 0.71193366527334512 2 0.0034374128131267651 4 0.25783868928243808 
		5 0.026790232631089983
		4 1 0.79437398947606441 2 0.0011734341065299399 4 0.10150087656971161 
		5 0.10295169984769402
		4 1 0.77692327429796504 2 0.0014612090906149261 4 0.060439689420647688 
		5 0.1611758271907722
		4 1 0.77737023280242934 2 0.0014189191570692828 4 0.16135931965176431 
		5 0.059851528388737099
		4 1 0.74428118283755706 2 0.0023282069375292597 4 0.039908840418271758 
		5 0.21348176980664185
		4 1 0.74350478837622291 2 0.002304969265670029 4 0.21503540593453349 
		5 0.039154836423573626
		4 1 0.71972677249405959 2 0.10436060704170796 4 0.034260889605686698 
		5 0.14165173085854582
		4 1 0.84340864419937134 2 0.063211416523273778 4 0.020672207132243565 
		5 0.072707732145111337
		4 1 0.84259998798370361 2 0.063289720806518832 4 0.073396304859218081 
		5 0.02071398635055945
		4 1 0.71934501332514711 2 0.10772919868916034 4 0.13775500529917672 
		5 0.0351707826865158
		4 1 0.69111207411619868 2 0.10278416220953748 4 0.035684092768052421 
		5 0.17041967090621141
		4 1 0.81847894191741943 2 0.065447619655044934 4 0.022425179323068659 
		5 0.093648259104466988
		4 1 0.81756556034088135 2 0.065527565728907028 4 0.094419381075725228 
		5 0.022487492854486396
		4 1 0.691705785632307 2 0.10536230146570116 4 0.16641713479333303 
		5 0.036514778108658767
		4 1 0.55653729614011971 2 0.023286701138268084 4 0.012805221142142926 
		5 0.40737078157946932
		4 1 0.62595434523664817 2 0.042694093118301357 4 0.016491290155369213 
		5 0.31486027148968121
		4 1 0.69728115163153725 2 0.040265632574314071 4 0.016701941474940848 
		5 0.24575127431920782
		4 1 0.63529038111069924 2 0.019176187651044504 4 0.016100248740760034 
		5 0.3294331824974962
		4 1 0.67579958934585349 2 0.049818813421852223 4 0.25554690610168168 
		5 0.018834691130612508
		4 1 0.73072879405394731 2 0.044091352912669031 4 0.20746259450424473 
		5 0.017717258529138843
		4 1 0.53572891486540153 2 0.022607197464343785 4 0.010105371841713572 
		5 0.43155851582854121
		4 1 0.63885262240301854 2 0.040097200659029157 4 0.015045297467837173 
		5 0.30600487947011523
		4 1 0.67982420676249511 2 0.10566672242470018 4 0.1765063152939472 
		5 0.038002755518857539
		4 1 0.66699128358257076 2 0.043241572153720167 4 0.27362249499044072 
		5 0.016144649273268311
		4 1 0.67972268510329115 2 0.10409837869001395 4 0.037428640911494115 
		5 0.17875029529520084
		4 1 0.80387818813323975 2 0.067130925866873525 4 0.023826235407967192 
		5 0.10516465059191953
		4 1 0.80317389965057373 2 0.067214897020642816 4 0.10571825523375701 
		5 0.023892948095026446
		4 1 0.67103481046313151 2 0.087255672703360918 4 0.031719200447432885 
		5 0.20999031638607471
		4 1 0.79816126823425293 2 0.065364760575887332 4 0.023527369434323552 
		5 0.1129466017555362
		4 1 0.79773879051208496 2 0.065202279739517519 4 0.11356370489112011 
		5 0.023495224857277407
		4 1 0.67242907697198917 2 0.08947001741559199 4 0.20556734471500709 
		5 0.032533560897411773
		4 1 0.68970259334431805 2 0.10974198199962318 4 0.040515366335592773 
		5 0.160040058320466
		4 1 0.80028748512268066 2 0.070349825548292291 4 0.025477320235622526 
		5 0.10388536909340451
		4 1 0.80046623945236206 2 0.07077427074215667 4 0.10311661502374186 
		5 0.025642874781739402
		4 1 0.68940071183193186 2 0.11261835038059712 4 0.1563743582385316 
		5 0.04160657954893944
		4 1 0.54862406382950168 2 0.018261778728354532 4 0.0072659557179414174 
		5 0.42584820172420235
		4 1 0.62195759741031187 2 0.034603910386548725 4 0.012708212278388954 
		5 0.3307302799247504
		4 1 0.64040315582770335 2 0.036977662086923935 4 0.30907312657181207 
		5 0.013546055513560654
		4 1 0.60088785535420564 2 0.0074650426862045236 4 0.0025558894772387086 
		5 0.38909121248235112
		3 1 0.7538249407816372 2 0.0012218766601485821 5 0.24495318255821416
		3 1 0.75718615120217136 2 0.0010021559283636106 4 0.24181169286946502
		4 1 0.61114300719214687 2 0.0081717170343809202 4 0.37784956711466461 
		5 0.0028357086588076509
		4 1 0.57078544386081054 2 0.020434000996893093 4 0.40076012872489503 
		5 0.0080204264174013884
		4 1 0.5684693343821452 2 0.025892075597851744 4 0.39442603476828636 
		5 0.011212555251716744
		4 1 0.59633408695366408 2 0.027684194045236487 4 0.36176143113409681 
		5 0.01422028786700266
		4 1 0.66493331025500402 2 0.022229183297361753 4 0.29583747386079667 
		5 0.017000032586837559
		4 1 0.74838648647748596 2 0.003301366160942459 4 0.18667829079230147 
		5 0.061633856569270201
		4 1 0.68047793288787228 2 0.004019373492302589 4 0.28318153285086833 
		5 0.032321160768956775
		4 1 0.70019588073321315 2 0.005254944806774851 4 0.26875400635986507 
		5 0.025795168100147089
		4 1 0.77277780374712912 2 0.0039840532070298538 4 0.17096692723313311 
		5 0.052271215812707765
		4 1 0.6841332498956354 2 0.0040647084391610888 4 0.032937036325152366 
		5 0.27886500534005115
		4 1 0.74881467681002722 2 0.0033423633358494087 4 0.06566569300141549 
		5 0.18217726685270802
		4 1 0.77235698168039491 2 0.0039953705141222862 4 0.053909356507060725 
		5 0.16973829129842222
		4 1 0.69942114031453861 2 0.0052741939231382715 4 0.027355535578445889 
		5 0.26794913018387723
		4 1 0.60234198952173923 2 0.0060740038134073845 4 0.3786091579439862 
		5 0.012974848720867151
		4 1 0.62028776308874412 2 0.0054114957641091645 4 0.36073451864039602 
		5 0.013566222506750769
		4 1 0.62320104680580402 2 0.0054943505995700831 4 0.013620143153226107 
		5 0.35768445944139976
		4 1 0.60674369820521856 2 0.0061901096159356081 4 0.013257366414235694 
		5 0.37380882576461016
		4 1 0.75862701486620721 2 0.0024026627378987381 4 0.17134045309499166 
		5 0.067629869300902437
		4 1 0.77197419223073338 2 0.0022261818279747454 4 0.11309948368317813 
		5 0.11270014225811376
		4 1 0.75739208164944127 2 0.0024830880954866408 4 0.070170968656077123 
		5 0.16995386159899492
		4 1 0.72142418568420008 2 0.0084890334628166565 4 0.25875212441377826 
		5 0.011334656439205115
		4 1 0.68662463796349549 2 0.0099016790686975043 4 0.2965543393670606 
		5 0.0069193436007464366
		3 1 0.7729886483310946 2 0.011312276614128538 4 0.21569907505477687
		4 1 0.80812687211204703 2 0.0090505399100662322 4 0.1797880497953776 
		5 0.003034538182509251
		4 1 0.77118662300193386 2 0.013099777964768227 4 0.0013999514379443854 
		5 0.21431364759535371
		4 1 0.6878013908203533 2 0.010725983506344294 4 0.007585081909264272 
		5 0.29388754376403814
		4 1 0.72226378389944867 2 0.0090001592982309423 4 0.011771201788319084 
		5 0.25696485501400124
		4 1 0.80749243137449189 2 0.010095332099774514 4 0.0032520545814358364 
		5 0.17916018194429781
		4 1 0.72394640560916201 2 0.13505018102101338 4 0.11231855068901128 
		5 0.028684862680813304
		4 1 0.69926932728101898 2 0.12791757591872174 4 0.13704172893724645 
		5 0.035771367863012903
		4 1 0.69855397881672088 2 0.12789547609846946 4 0.035906035966012141 
		5 0.1376445091187975
		4 1 0.72340666430056044 2 0.13489330080961057 4 0.028846877236728092 
		5 0.11285315765310089
		3 1 0.7518765712387947 2 0.0036955758218853957 5 0.24442785293931993
		4 1 0.68386912423245205 2 0.11452376627110171 4 0.041738772058039365 
		5 0.15986833743840687
		4 1 0.68344291138582725 2 0.11486239708316785 4 0.15985848540898995 
		5 0.041836206122014968
		3 1 0.7520318706038891 2 0.0031392056669752584 4 0.24482892372913564
		4 1 0.62281696242223539 2 0.0061818060311801771 4 0.0013945462624258 
		5 0.36960668528415869
		4 1 0.62602679507130099 2 0.0061037148466778109 4 0.36642048387838305 
		5 0.0014490062036381362
		4 1 0.78843989743346554 2 0.1467833842750571 4 0.012014699469540957 
		5 0.052762018821936485
		4 1 0.89128142595291138 2 0.069766986219819305 4 0.01165000801749176 
		5 0.027301579809777557
		4 1 0.86747598648071289 2 0.075674507741824396 4 0.012334024075432154 
		5 0.044515481702030554
		4 1 0.75288810529477646 2 0.14636147552331635 4 0.016815244142174314 
		5 0.083935175039733023
		4 1 0.89142119884490967 2 0.069726989185193308 4 0.02720659566692659 
		5 0.011645216302970426
		4 1 0.78837529470605305 2 0.14685091338116193 4 0.052779982106906771 
		5 0.011993809805878114
		4 1 0.75317448175915958 2 0.14648336034791792 4 0.083660268019981665 
		5 0.016681889872940614
		4 1 0.86780840158462524 2 0.075631986795383049 4 0.044279516793434857 
		5 0.012280094826556842
		4 1 0.79757677123698667 2 0.14505160846424217 4 0.029047794261336107 
		5 0.028323826037435065
		4 1 0.90030044317245483 2 0.066454732256509622 4 0.017703816036355197 
		5 0.015541008534680345
		4 1 0.84231787919998169 2 0.07797493125170217 4 0.016567428805346712 
		5 0.063139760742969439
		4 1 0.84282821416854858 2 0.077948234055898818 4 0.06275358730680361 
		5 0.016469964468748988
		4 1 0.90001793835920507 2 0.006299964905747411 4 0.075077719779085519 
		5 0.01860437695596209
		4 1 0.91934684145808887 2 0.0023813989586464537 4 0.040752296218774089 
		5 0.037519463364490635
		4 1 0.89957180442290052 2 0.0062985067106971675 4 0.018647981113435602 
		5 0.075481707752966781
		4 1 0.84057104084797363 2 0.01843782891655987 4 0.13296801198868383 
		5 0.008023118246782663
		4 1 0.83967777400150878 2 0.01831437449949248 4 0.0080738923315074717 
		5 0.13393395916749126
		4 1 0.82061871459903069 2 0.0061140452516671223 4 0.043525216161585556 
		5 0.12974202398771667
		4 1 0.83987539251884991 2 0.0044582872126421339 4 0.078951412997785547 
		5 0.076714907270722429
		4 1 0.82085219414571053 2 0.0060810908530801793 4 0.13070702974963622 
		5 0.042359685251573215
		4 1 0.77049535320363172 2 0.0096756932431322044 4 0.022681461464964501 
		5 0.19714749208827165
		4 1 0.77076082535277435 2 0.0095657245098078898 4 0.19779529312799085 
		5 0.02187815700942702
		4 1 0.79867108818358235 2 0.0032304233572656074 4 0.10080418831823934 
		5 0.097294300140912671
		4 1 0.76696161092545723 2 0.0030250836705080554 4 0.11656191394878361 
		5 0.11345139145525115
		4 1 0.82115006446838379 2 0.078572975204144024 4 0.079567926578053297 
		5 0.0207090337494189
		2 1 0.8202669620513916 2 0.078579760737274032;
	setAttr ".wl[128:257].w"
		2 4 0.020882175126918034 5 0.080271102084416332
		4 1 0.79992562532424927 2 0.073131661284011593 4 0.10108015922193204 
		5 0.025862554169807091
		4 1 0.79997396469116211 2 0.072974317998810531 4 0.025845176773193448 
		5 0.10120654053683391
		4 1 0.8003271222114563 2 0.075909323269029938 4 0.098427229439957103 
		5 0.025336325079556663
		4 1 0.67971084774169721 2 0.11928476002882012 4 0.15974584918952212 
		5 0.041258543039960648
		4 1 0.67991887923106742 2 0.11907751093733535 4 0.041278452782109211 
		5 0.15972515704948806
		4 1 0.80030614137649536 2 0.075720295279972941 4 0.025370799694875212 
		5 0.098602763648656472
		4 1 0.80571156740188599 2 0.078489380168046852 4 0.092025535233619754 
		5 0.023773517196447394
		4 1 0.67946162082351036 2 0.12666476873778018 4 0.15414908834953567 
		5 0.03972452208917384
		4 1 0.67963576776092027 2 0.12619582930042164 4 0.039790442129104389 
		5 0.15437796080955371
		4 1 0.80521923303604126 2 0.07825743606219164 4 0.023915660630472693 
		5 0.092607670271294407
		3 1 0.72791378835681897 2 0.028837141635591833 4 0.24324907000758925
		4 1 0.72634889041887229 2 0.030577920201335967 4 0.0017146977076782722 
		5 0.24135849167211354
		3 1 0.74569215700555191 2 0.0092993247954011125 4 0.24500851819904701
		3 1 0.74516738885152956 2 0.010999155894081628 5 0.24383345525438888
		4 1 0.64980004531339552 2 0.013729584620006561 4 0.33308978655420213 
		5 0.0033805835123959455
		4 1 0.65098774564991002 2 0.014602137886089482 4 0.0040453225555051537 
		5 0.33036479390849538
		4 1 0.63564764221588665 2 0.0087206287912723369 4 0.35392605533910421 
		5 0.0017056736537368856
		4 1 0.63581367206368844 2 0.009406061755992675 4 0.0018643895422795203 
		5 0.35291587663803947
		4 1 0.54906340288223277 2 0.0074565209014429371 4 0.43857792685510905 
		5 0.0049021493612153621
		4 1 0.55399867131086611 2 0.0077002734164515118 4 0.0050300203044708908 
		5 0.43327103496821145
		4 1 0.52107157147329808 2 0.0057498909030038606 4 0.47118543272478469 
		5 0.0019931048989134609
		4 1 0.52428259133107868 2 0.0058411472126194139 4 0.0020176893511871271 
		5 0.46785857210511478
		4 1 0.50533395043813334 2 0.0043809398110611015 4 0.48902563468268256 
		5 0.0012594750681229109
		4 1 0.50270139304639283 2 0.0041622311964046336 4 0.0011708052718573123 
		5 0.49196557048534523
		4 1 0.49121759780377927 2 0.0050443225443718067 4 0.50185617690586048 
		5 0.0018819027459884017
		4 1 0.47830022838006447 2 0.0042042683305636552 4 0.0015781722443306749 
		5 0.51591733104504123
		4 1 0.46346606823602099 2 0.01061892930292322 4 0.52141748658604414 
		5 0.0044975158750116557
		4 1 0.43591985969412494 2 0.0083967606466230169 4 0.0037127298757750329 
		5 0.55197064978347699
		4 1 0.43992741148518638 2 0.012169257791505381 4 0.54142180066021917 
		5 0.0064815300630889925
		4 1 0.39886502453245792 2 0.0088261130340643451 4 0.0053283987878772606 
		5 0.58698046364560053
		4 1 0.47619618791557072 2 0.012780062026593795 4 0.50117756148484993 
		5 0.0098461885729854842
		4 1 0.42926264859564284 2 0.0086911402255547519 4 0.0085568069024892866 
		5 0.55348940427631321
		4 1 0.56273540939829825 2 0.010228173510354512 4 0.41144519417528236 
		5 0.015591222916064757
		4 1 0.52942605204846638 2 0.0072539548118378816 4 0.014854722216965313 
		5 0.44846527092273042
		4 1 0.72829128545133726 2 0.0028881178905112515 4 0.22361568531223855 
		5 0.045204911345912986
		4 1 0.72944918894120681 2 0.0029424284191059331 4 0.046768408812013523 
		5 0.22083997382767367
		4 1 0.80060041037903107 2 0.12097702447027638 4 0.03174152091589999 
		5 0.046681044234792593
		4 1 0.90310031175613403 2 0.05461831740381129 4 0.017612468333729685 
		5 0.024668902506324985
		4 1 0.91707915067672729 2 0.051159991948406702 4 0.011584764832781083 
		5 0.020176092542084922
		4 1 0.82233148897518582 2 0.12719029255911926 4 0.019203080323378464 
		5 0.031275138142316361
		4 1 0.90293169021606445 2 0.05465717267373367 4 0.024765315685371141 
		5 0.017645821424830736
		4 1 0.79909072584282581 2 0.12220040335997433 4 0.046733423882281626 
		5 0.03197544691491825
		4 1 0.76866346902496463 2 0.11475540331698234 4 0.033748275952575249 
		5 0.08283285170547787
		4 1 0.87650907039642334 2 0.059437510364621901 4 0.018665312894130995 
		5 0.045388106344823764
		4 1 0.8762088418006897 2 0.059486608597826666 4 0.045607789671443619 
		5 0.018696759930040014
		4 1 0.76741384910740207 2 0.11595910247764218 4 0.082519919896282976 
		5 0.034107128518672786
		3 1 0.94492540725431062 4 0.026514716124003666 5 0.028559876621685763
		3 1 0.92219130120413206 4 0.0099918861359476526 5 0.067816812659920275
		3 1 0.92298326138295461 4 0.067064325533970764 5 0.0099524130830745926
		3 1 0.84468115587295234 4 0.003978141780176277 5 0.15134070234687133
		3 1 0.84930494272650792 4 0.14729225878889893 5 0.003402798484593161
		3 1 0.86524996122988063 4 0.065058653215475951 5 0.069691385554643381
		4 1 0.83409459685186882 2 0.0015584115221736355 4 0.033364806388298682 
		5 0.13098218523765887
		4 1 0.83934411054430236 2 0.0020677527830624954 4 0.12374990136912567 
		5 0.034838235303509456
		4 1 0.7433182793812092 2 0.005282113435355072 4 0.020059140511053071 
		5 0.23134046667238256
		4 1 0.76129295873226743 2 0.0073314483508102497 4 0.21057498395180962 
		5 0.02080060896511271
		3 1 0.83974830049016946 4 0.076297368897230919 5 0.083954330612599604
		3 1 0.80669745195960929 4 0.038434520613239494 5 0.15486802742715122
		3 1 0.8087549646609592 4 0.15223015733566908 5 0.03901487800337166
		4 1 0.70759938795589084 2 0.0036931310727947031 4 0.027709178610654105 
		5 0.26099830236066035
		4 1 0.71929350107882528 2 0.0044255750709832247 4 0.24848677589232718 
		5 0.027794147957864428
		4 1 0.79573209022595359 2 0.0011524536489698042 4 0.10139177861559528 
		5 0.10172367750948146
		4 1 0.77787718462800348 2 0.0014474589752163304 4 0.061219718101045033 
		5 0.15945563829573517
		4 1 0.77867245024019582 2 0.0014039127727494324 4 0.16015695639450678 
		5 0.059766680592548048
		4 1 0.74407661375021039 2 0.0023370853352163296 4 0.041286013390764223 
		5 0.21230028752380908
		4 1 0.74364022312518918 2 0.0023138711190542841 4 0.21388147608251468 
		5 0.040164429673241943
		4 1 0.7140232403866541 2 0.10282989341824321 4 0.033848090378903802 
		5 0.14929877581619894
		4 1 0.8429405689239502 2 0.063158806051315353 4 0.020684521116543779 
		5 0.073216103908190666
		4 1 0.8425748348236084 2 0.0632072938258679 4 0.073501184297710742 
		5 0.02071668705281296
		4 1 0.71816170644863186 2 0.10716887855809713 4 0.13962222809470445 
		5 0.035047186898566458
		4 1 0.68449515043121478 2 0.10169975243002496 4 0.03540896743590452 
		5 0.1783961297028559
		4 1 0.81788676977157593 2 0.06542487251667635 4 0.022451945802752723 
		5 0.09423641190899501
		4 1 0.81754034757614136 2 0.065470037809349096 4 0.094502729058547189 
		5 0.022486885555962344
		4 1 0.69074649594820048 2 0.10486283067437369 4 0.167963550603174 
		5 0.036427122774251933
		4 1 0.50023022122349659 2 0.019613481138721044 4 0.011682129346226157 
		5 0.46847416829155619
		4 1 0.50012504775496103 2 0.033217339475647832 4 0.013326605020898845 
		5 0.45333100774849233
		4 1 0.57461249601214015 2 0.031198145949298928 4 0.013965649312166603 
		5 0.38022370872639438
		4 1 0.5870258125614003 2 0.01586313417983997 4 0.01519686176835135 
		5 0.38191419149040845
		4 1 0.589702774812909 2 0.054187062184060074 4 0.33593061535114649 
		5 0.020179547651884532
		4 1 0.66379706742953803 2 0.043883360795746999 4 0.27514898444239 
		5 0.017170587332325026
		4 1 0.48583795785831752 2 0.020943783643023114 4 0.0096195185918300195 
		5 0.48359873990682944
		4 1 0.51134893884900834 2 0.037899286006834759 4 0.01429856070927169 
		5 0.43645321443488527
		4 1 0.67961490214521703 2 0.10546180621382351 4 0.17684958443412027 
		5 0.03807370720683928
		4 1 0.57440985410978773 2 0.052333861600178243 4 0.35391267632936246 
		5 0.019343607960671635
		4 1 0.67663188003873342 2 0.10383148475171461 4 0.037471288417370165 
		5 0.18206534679218195
		4 1 0.8035692572593689 2 0.067123229871809839 4 0.023855426343593899 
		5 0.10545208652522736
		4 1 0.80321311950683594 2 0.067181407787119563 4 0.10570725771572641 
		5 0.023898214990318075
		4 1 0.67088708058691271 2 0.086647139038034005 4 0.031543071193934041 
		5 0.21092270918111922
		4 1 0.79774612188339233 2 0.065133814519801256 4 0.023458678011038892 
		5 0.11366138558576752
		4 1 0.79756832122802734 2 0.065163181707701467 4 0.11378325050702438 
		5 0.02348524655724683
		4 1 0.67268144489537107 2 0.089148800768182337 4 0.20571143682439685 
		5 0.032458317512049813
		4 1 0.69033632258962641 2 0.10882138603609656 4 0.04017539305728856 
		5 0.16066689831698847
		4 1 0.80054336786270142 2 0.070261117098764023 4 0.025432796182183876 
		5 0.10376271885635069
		4 1 0.80069810152053833 2 0.070626752925140812 4 0.10310846205535451 
		5 0.025566683498966337
		4 1 0.68995737069214502 2 0.11170142194479889 4 0.15707616319118747 
		5 0.041265044171868617
		4 1 0.5346468745732329 2 0.017731248335970472 4 0.00713909803925837 
		5 0.44048277905153832
		4 1 0.61906203374797841 2 0.03434810354971745 4 0.012638532206287715 
		5 0.33395133049601644
		4 1 0.64076369585319648 2 0.036896152930235473 4 0.3088009650315422 
		5 0.013539186185025713
		4 1 0.59719277013716898 2 0.0073237233188898476 4 0.0025337455458309833 
		5 0.39294976099811019
		3 1 0.75375636440560922 2 0.0012110074305194843 5 0.24503262816387134
		3 1 0.75718615120217136 2 0.0010021559283636106 4 0.24181169286946502
		4 1 0.60889228384997518 2 0.0083761146433686678 4 0.37980309596623057 
		5 0.0029285055404255638
		4 1 0.56213350713071519 2 0.021187005255627937 4 0.40835109969096484 
		5 0.0083283879226920456
		4 1 0.53443955236878748 2 0.028833055477315718 4 0.42443839796475513 
		5 0.012288994189141641
		4 1 0.55973797643690371 2 0.02965542000664393 4 0.39570052259869071 
		5 0.014906080957761747
		4 1 0.63730884077605365 2 0.022817476898473937 4 0.32269019297391321 
		5 0.017183489351559337
		4 1 0.74968190540067148 2 0.0032471258162045666 4 0.18597010870096453 
		5 0.061100860082159418
		4 1 0.68101146905481869 2 0.0039955299619632203 4 0.28154236319032411 
		5 0.033450637792894172
		4 1 0.70059052239089903 2 0.0052306917925983229 4 0.26830662629784896 
		5 0.025872159518653706
		4 1 0.772659381364178 2 0.0039443639666286896 4 0.17203469310861214 
		5 0.051361561560581144
		4 1 0.68431431381577679 2 0.0040476903268118472 4 0.035223806677302766 
		5 0.27641418918010874
		4 1 0.74938424941297699 2 0.0032990122924223663 4 0.067878057288675048 
		5 0.17943868100592561
		4 1 0.77245510843876131 2 0.0039572431102239194 4 0.056234251479935132 
		5 0.16735339697107965
		4 1 0.70007099684256191 2 0.0052542924740735528 4 0.028741180289377537 
		5 0.26593353039398704
		4 1 0.6026819859713366 2 0.0060540542329272752 4 0.37802870786635107 
		5 0.013235251929385107
		4 1 0.62046494153725096 2 0.0053995176241046694 4 0.36036925935013558 
		5 0.013766281488508836
		4 1 0.62375990138051307 2 0.0054825883153391481 4 0.014430126562182474 
		5 0.35632738374196543
		4 1 0.6070869093049942 2 0.0061717720913846696 4 0.013823975940499457 
		5 0.37291734266312176
		4 1 0.75979993482096086 2 0.0023712118863892804 4 0.17042807336145754 
		5 0.067400779931192367
		4 1 0.77312865910436335 2 0.0021864475800568968 4 0.11378501180159543 
		5 0.11089988151398431
		4 1 0.75809508363188438 2 0.0024566572629855839 4 0.071734894259967097 
		5 0.16771336484516294
		4 1 0.72150593974694477 2 0.008485137675376073 4 0.2586263627976898 
		5 0.011382559779989395
		4 1 0.68673404316963627 2 0.0099009421074366354 4 0.29635311522180918 
		5 0.0070118995011178888
		3 1 0.7729886483310946 2 0.011312276614128538 4 0.21569907505477687
		4 1 0.80812687211204703 2 0.0090505399100662322 4 0.1797880497953776 
		5 0.003034538182509251
		4 1 0.77116794013964207 2 0.013145646137086164 4 0.0014115706146925037 
		5 0.21427484310857928
		4 1 0.68792538397740066 2 0.010745738279254527 4 0.0078847045456487495 
		5 0.29344417319769611
		4 1 0.72246610798763977 2 0.0090132526663957314 4 0.012252428431194244 
		5 0.25626821091477026
		1 1 0.80747022479648567;
	setAttr ".wl[257:329].w"
		3 2 0.010133165287119897 4 0.0032599806032581652 5 0.17913662931313629
		4 1 0.72394640560916201 2 0.13505018102101338 4 0.11231855068901128 
		5 0.028684862680813304
		4 1 0.69926932728101898 2 0.12791757591872174 4 0.13704172893724645 
		5 0.035771367863012903
		4 1 0.69861818013069177 2 0.12790073515435418 4 0.035893115923590554 
		5 0.13758796879136356
		4 1 0.72342667312584719 2 0.13489847622941142 4 0.028842148500411675 
		5 0.11283270214432976
		3 1 0.75185686971386623 2 0.0037477384513654338 5 0.24439539183476833
		4 1 0.68389362227789674 2 0.11447311936146153 4 0.041719062289119785 
		5 0.15991419607152191
		4 1 0.68344291138582725 2 0.11486239708316785 4 0.15985848540898995 
		5 0.041836206122014968
		3 1 0.7520318706038891 2 0.0031392056669752584 4 0.24482892372913564
		4 1 0.62171691109333904 2 0.0061683053819559415 4 0.0014110505243426772 
		5 0.37070373300036241
		4 1 0.62534382265310251 2 0.0061694797764715844 4 0.36699539739403941 
		5 0.001491300176386514
		4 1 0.78843389326669 2 0.14678960587749679 4 0.012015513623914941 
		5 0.052760987231898329
		4 1 0.89100402593612671 2 0.069830196025187585 4 0.011821727713376791 
		5 0.027344050325308913
		4 1 0.86748385429382324 2 0.075663322055971191 4 0.012394897337098794 
		5 0.044457926313106778
		4 1 0.75288813163599455 2 0.14636133552266065 4 0.016815726967669174 
		5 0.083934805873675425
		4 1 0.89114445447921753 2 0.069789910050674947 4 0.027246133531022433 
		5 0.011819501939085091
		4 1 0.78837529470605305 2 0.14685091338116193 4 0.052779982106906771 
		5 0.011993809805878114
		4 1 0.75317448175915958 2 0.14648336034791792 4 0.083660268019981665 
		5 0.016681889872940614
		4 1 0.86779028177261353 2 0.075623992115734159 4 0.044237974276694854 
		5 0.012347751834957446
		4 1 0.79701641586532401 2 0.14496421072996274 4 0.031293087064811681 
		5 0.026726286339901619
		4 1 0.89997148513793945 2 0.066545159382415661 4 0.018017790913659775 
		5 0.015465564565985109
		4 1 0.84248572587966919 2 0.077938391065049309 4 0.016569336258654536 
		5 0.063006546796626969
		4 1 0.84296524524688721 2 0.077911790712966597 4 0.062643062208213585 
		5 0.016479901831932604
		4 1 0.90001793835920507 2 0.006299964905747411 4 0.075077719779085519 
		5 0.01860437695596209
		4 1 0.91667476217696886 2 0.0029105573569299195 4 0.042737088187884173 
		5 0.037677592278217244
		4 1 0.89956557423056849 2 0.0063015774921839733 4 0.018644481401170643 
		5 0.075488366876077018
		4 1 0.84057104084797363 2 0.01843782891655987 4 0.13296801198868383 
		5 0.008023118246782663
		4 1 0.83969709133234105 2 0.018323048965407335 4 0.0080686453231638023 
		5 0.13391121437908776
		4 1 0.82034015923089498 2 0.0061382340018502528 4 0.044892815872753046 
		5 0.1286287908945018
		4 1 0.83851848628363768 2 0.004583726347407828 4 0.081296392153774183 
		5 0.075601395215180417
		4 1 0.82049070376674438 2 0.0061020752214092496 4 0.13157857433910092 
		5 0.041828646672745426
		4 1 0.77064358884835937 2 0.0096822070269317172 4 0.023488767479122156 
		5 0.19618543664558671
		4 1 0.77078955168814045 2 0.0095639334014858794 4 0.19786989385583087 
		5 0.021776621054542797
		4 1 0.7965539693153193 2 0.0031579525430730409 4 0.10596274039267642 
		5 0.094325337748931287
		4 1 0.76718719580833283 2 0.0029726345579392179 4 0.11839897954597786 
		5 0.11144119008775016
		4 1 0.82132303714752197 2 0.078537887019348399 4 0.079444924161983246 
		5 0.020694151671146379
		4 1 0.82052338123321533 2 0.078546393763008593 4 0.020849412966136661 
		5 0.080080812037639407
		4 1 0.80013298988342285 2 0.073081059636090628 4 0.10097013827018929 
		5 0.025815812210297231
		4 1 0.80016797780990601 2 0.072928797695219358 4 0.025800491927787085 
		5 0.10110273256708754
		4 1 0.80051958560943604 2 0.075876204130050487 4 0.098302371372614369 
		5 0.025301838887899122
		4 1 0.67971084774169721 2 0.11928476002882012 4 0.15974584918952212 
		5 0.041258543039960648
		4 1 0.67991917827709303 2 0.11908126354390519 4 0.041277196338982622 
		5 0.15972236184001909
		4 1 0.80049455165863037 2 0.075695312181500246 4 0.025335104211376368 
		5 0.098475031948493025
		4 1 0.80585396289825439 2 0.078464447317156918 4 0.091927655978151349 
		5 0.023753933806437349
		4 1 0.67946162082351036 2 0.12666476873778018 4 0.15414908834953567 
		5 0.03972452208917384
		4 1 0.67965115234137452 2 0.12622343084716542 4 0.039781566468997727 
		5 0.15434385034246237
		4 1 0.80541151762008667 2 0.078256390296436093 4 0.023880962097392995 
		5 0.092451129986084249
		3 1 0.72791378835681897 2 0.028837141635591833 4 0.24324907000758925
		4 1 0.72631401925663819 2 0.0306367983646883 4 0.001732957442946533 
		5 0.24131622493572702
		3 1 0.74569215700555191 2 0.0092993247954011125 4 0.24500851819904701
		3 1 0.7451482474128176 2 0.011052033637219953 5 0.24379971894996244
		4 1 0.64981131558948835 2 0.013750431037330695 4 0.33299589316413258 
		5 0.0034423602090485265
		4 1 0.65095259855344678 2 0.014640052999234883 4 0.004182442777952277 
		5 0.33022490566936608
		4 1 0.63541743285219021 2 0.0087549435969689129 4 0.35408021042889776 
		5 0.0017474131219430795
		4 1 0.63544525247251848 2 0.0094350204672140059 4 0.0019207254607350364 
		5 0.35319900159953255
		4 1 0.54923430997136058 2 0.0075052814604601639 4 0.43824588175551615 
		5 0.0050145268126632302
		4 1 0.55413462058679186 2 0.0077441965962660184 4 0.0052043635950464436 
		5 0.43291681922189573
		4 1 0.5208224361606183 2 0.0058005387786722569 4 0.47132103295837213 
		5 0.0020559921023372775
		4 1 0.52396325283047052 2 0.0058796898504452485 4 0.002089408540645191 
		5 0.46806764877843909
		4 1 0.50508801529840841 2 0.0044042398497082698 4 0.48921406420917585 
		5 0.0012936806427075041
		4 1 0.50238163412936443 2 0.0041682810008378006 4 0.0012027110233723444 
		5 0.49224737384642547
		4 1 0.49171702311240362 2 0.0050380017740367829 4 0.50134310439160423 
		5 0.00190187072195536
		4 1 0.47865865402125113 2 0.0041935752277700855 4 0.0016003221400534809 
		5 0.51554744861092539
		4 1 0.4648755863110558 2 0.010571006158486445 4 0.51998393413996813 
		5 0.0045694733904896624
		4 1 0.4364768927053248 2 0.008334495653257867 4 0.0037832068288743176 
		5 0.55140540481254308
		4 1 0.44168284898131388 2 0.012119692013054583 4 0.53959713559410472 
		5 0.0066003234115267328
		4 1 0.39705775508287239 2 0.0085729647063934895 4 0.0053817934554849763 
		5 0.58898748675524915
		4 1 0.4775802979864841 2 0.01276909681600465 4 0.49966207732197432 
		5 0.0099885278755370167
		4 1 0.42799287759698057 2 0.008451705954884179 4 0.0086202748383120802 
		5 0.55493514160982327
		4 1 0.56440736050550511 2 0.010399678440694577 4 0.40933628090276253 
		5 0.015856680151037857
		4 1 0.52994225362875513 2 0.007358796195984829 4 0.01508052790395957 
		5 0.44761842227130061
		4 1 0.72818572811307647 2 0.0028921827144795091 4 0.22236689948663374 
		5 0.046555189685810364
		4 1 0.72898380003476959 2 0.0029459653360299227 4 0.048753280785011892 
		5 0.21931695384418856;
	setAttr -s 6 ".pm";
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
	setAttr ".pm[5]" -type "matrix" -0.11925039696748321 0.1056412871885658 -0.98722806952813069 -0
		 0.9911022837119472 -0.0465447501545928 -0.12469903549751352 0 -0.059123650462917648 -0.99331440373840729 -0.099150841054169797 0
		 -105.91578689389146 3.9394679737775973 23.691152438634468 1;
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
	rename -uid "C4F44BB2-4EC4-D1FD-1C10-C4A2D1B571D0";
	addAttr -ci true -sn "skeldarTexture" -ln "skeldarTexture" -dt "string";
	setAttr ".dc" 1;
	setAttr ".sc" -type "float3" 0.2 0.2 0.2 ;
	setAttr ".rfl" 0;
	setAttr ".skeldarTexture" -type "string" "PlayerMale/PlayerMale_Details_Color.jpg";
createNode file -n "PlayerMale_Details_color";
	rename -uid "0A1D627A-47E2-4837-6EB4-4A838A10D9ED";
	addAttr -ci true -sn "skeldarAssetImage" -ln "skeldarAssetImage" -dt "string";
	setAttr ".ftn" -type "string" "PlayerMale/PlayerMale_Details_Color.jpg";
	setAttr ".cs" -type "string" "sRGB";
	setAttr ".ifr" yes;
	setAttr ".skeldarAssetImage" -type "string" "PlayerMale/PlayerMale_Details_Color.jpg";
createNode place2dTexture -n "PlayerMale_Details_color_place2d";
	rename -uid "6DDBF270-4069-B513-961C-758F03DF6FCE";
createNode shadingEngine -n "skeldarTexture_PlayerMale_DetailsSG";
	rename -uid "01D044B9-4C0C-0A41-180B-949A3E0F21E7";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo1";
	rename -uid "65AF48AC-4269-ECE4-5BEA-39948DC630CA";
createNode dagPose -n "bindPose1";
	rename -uid "9B09D7A9-47D8-2494-5472-15824CB72D04";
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
connectAttr "DETALES_Trusy_small_DETALES_skinCluster.og[0]" "DETALES_Trusy_small_DETALESShape.i"
		;
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "skeldarTexture_PlayerMale_DetailsSG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "skeldarTexture_PlayerMale_DetailsSG.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "DETALES_Trusy_small_DETALESShapeOrig.w" "DETALES_Trusy_small_DETALES_skinCluster.ip[0].ig"
		;
connectAttr "DETALES_Trusy_small_DETALESShapeOrig.o" "DETALES_Trusy_small_DETALES_skinCluster.orggeom[0]"
		;
connectAttr "Root.wm" "DETALES_Trusy_small_DETALES_skinCluster.ma[0]";
connectAttr "Hip.wm" "DETALES_Trusy_small_DETALES_skinCluster.ma[1]";
connectAttr "Spine1.wm" "DETALES_Trusy_small_DETALES_skinCluster.ma[2]";
connectAttr "Spine2.wm" "DETALES_Trusy_small_DETALES_skinCluster.ma[3]";
connectAttr "Right_Thigh.wm" "DETALES_Trusy_small_DETALES_skinCluster.ma[4]";
connectAttr "Left_Thigh.wm" "DETALES_Trusy_small_DETALES_skinCluster.ma[5]";
connectAttr "Root.liw" "DETALES_Trusy_small_DETALES_skinCluster.lw[0]";
connectAttr "Hip.liw" "DETALES_Trusy_small_DETALES_skinCluster.lw[1]";
connectAttr "Spine1.liw" "DETALES_Trusy_small_DETALES_skinCluster.lw[2]";
connectAttr "Spine2.liw" "DETALES_Trusy_small_DETALES_skinCluster.lw[3]";
connectAttr "Right_Thigh.liw" "DETALES_Trusy_small_DETALES_skinCluster.lw[4]";
connectAttr "Left_Thigh.liw" "DETALES_Trusy_small_DETALES_skinCluster.lw[5]";
connectAttr "Root.obcc" "DETALES_Trusy_small_DETALES_skinCluster.ifcl[0]";
connectAttr "Hip.obcc" "DETALES_Trusy_small_DETALES_skinCluster.ifcl[1]";
connectAttr "Spine1.obcc" "DETALES_Trusy_small_DETALES_skinCluster.ifcl[2]";
connectAttr "Spine2.obcc" "DETALES_Trusy_small_DETALES_skinCluster.ifcl[3]";
connectAttr "Right_Thigh.obcc" "DETALES_Trusy_small_DETALES_skinCluster.ifcl[4]"
		;
connectAttr "Left_Thigh.obcc" "DETALES_Trusy_small_DETALES_skinCluster.ifcl[5]";
connectAttr "bindPose1.msg" "DETALES_Trusy_small_DETALES_skinCluster.bp";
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
connectAttr "DETALES_Trusy_small_DETALESShape.iog" "skeldarTexture_PlayerMale_DetailsSG.dsm"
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
// End of PlayerMale_PantsSmall.ma
