//Maya ASCII 2027 scene
//Name: PlayerMale_ChestScarf.ma
//Last modified: Wed, Dec 09, 2026 02:55:47 PM
//Codeset: 1252
requires maya "2027";
currentUnit -l centimeter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2027";
fileInfo "version" "2027";
fileInfo "cutIdentifier" "202607171511-52c21617ee";
fileInfo "osv" "Windows 11 Pro v2009 (Build: 26300)";
fileInfo "UUID" "A459C46F-4162-7566-19FD-5DA181FBD77F";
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
createNode transform -n "PlayerMale_ChestScarf";
	rename -uid "BAA22764-44C2-E4C4-8AB3-47811209F000";
createNode transform -n "DETALES_Sharf_grud_DETALES" -p "PlayerMale_ChestScarf";
	rename -uid "D6244F05-4EFB-708E-2906-91AA99F094A6";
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
createNode mesh -n "DETALES_Sharf_grud_DETALESShape" -p "DETALES_Sharf_grud_DETALES";
	rename -uid "DF59DBDE-4FDE-B241-D1EF-7A8BA91FC891";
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
createNode mesh -n "DETALES_Sharf_grud_DETALESShapeOrig" -p "DETALES_Sharf_grud_DETALES";
	rename -uid "EB19D0A5-4A93-04A8-8AE7-169AF486386B";
	setAttr -k off ".v";
	setAttr ".io" yes;
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 1034 ".uvst[0].uvsp";
	setAttr ".uvst[0].uvsp[0:249]" -type "float2" 0.21294136 0.61895126 0.20627923
		 0.62014073 0.20503469 0.60938895 0.2123899 0.60853285 0.21162577 0.5945645 0.20324285
		 0.59639394 0.20092554 0.57854414 0.21103914 0.57562017 0.20019718 0.62235582 0.19424529
		 0.62574542 0.19182642 0.61572254 0.19832487 0.61176103 0.18917485 0.60307527 0.18508358
		 0.5884847 0.19350143 0.58180702 0.19624086 0.59875727 0.21382208 0.63457435 0.20742305
		 0.63702989 0.20683141 0.62886268 0.21343918 0.62663323 0.20253177 0.63905513 0.19724949
		 0.64198446 0.19644471 0.63431364 0.20183511 0.63073361 0.20938726 0.65329599 0.20839377
		 0.64557785 0.2145104 0.64422774 0.2146339 0.65256238 0.20035453 0.65642047 0.19872971
		 0.6492874 0.20368405 0.64684534 0.20481916 0.65450847 0.21080728 0.67395389 0.21043296
		 0.6678592 0.21469505 0.66683334 0.21458967 0.6730637 0.20451184 0.67605835 0.20347948
		 0.67040527 0.20715089 0.66859663 0.20787092 0.67458701 0.21120401 0.67930377 0.21475501
		 0.67871618 0.2053277 0.68092465 0.20846243 0.67967182 0.2099206 0.66031766 0.21459313
		 0.6596331 0.20195146 0.66322327 0.20596094 0.66132188 0.1989841 0.68405205 0.19766958
		 0.67973232 0.20122977 0.67744637 0.20230503 0.68206644 0.1960711 0.67482102 0.19992228
		 0.67208648 0.19367822 0.66809911 0.19794174 0.66507822 0.19141503 0.66189539 0.19594176
		 0.65869337 0.18898185 0.65547591 0.19399543 0.65178132 0.18682046 0.64904624 0.18544979
		 0.64272076 0.19134541 0.63788009 0.19226463 0.64498758 0.18246718 0.63465852 0.17904587
		 0.62610275 0.18553872 0.62053901 0.1884038 0.62968755 0.17493673 0.61537206 0.18261619
		 0.60735655 0.16879256 0.60537124 0.17750211 0.59559566 0.19354875 0.68784833 0.19183441
		 0.6841259 0.19477363 0.68158609 0.19628687 0.68563062 0.18968339 0.67982572 0.19291075
		 0.67697954 0.19017072 0.67078459 0.18644185 0.67392355 0.18763395 0.66465044 0.18385144
		 0.66813117 0.18105955 0.66261756 0.18495817 0.65853322 0.17827125 0.6570583 0.17642923
		 0.65181696 0.18077298 0.64670008 0.18249317 0.65244198 0.17236657 0.64546371 0.16863008
		 0.63978553 0.17348035 0.63236666 0.17715211 0.63969362 0.1626863 0.63073426 0.16872783
		 0.62217778 0.15673442 0.6244356 0.16263194 0.61400628 0.18550797 0.69539654 0.18334289
		 0.69258988 0.18871327 0.68680537 0.19064255 0.69020092 0.18014021 0.68918514 0.18617864
		 0.68277866 0.1761045 0.68453676 0.18243726 0.67721069 0.17307182 0.67995113 0.17981942
		 0.67187458 0.17001076 0.67571551 0.17695804 0.66700608 0.16645642 0.67188388 0.16388638
		 0.66781741 0.17189021 0.65727127 0.17383154 0.66202331 0.16741844 0.65174168 0.15962906
		 0.66392761 0.15501769 0.66056812 0.16327508 0.64686853 0.1477644 0.65653902 0.15641041
		 0.6398406 0.14305837 0.6521349 0.15089674 0.63578612 0.17859884 0.69843662 0.18062516
		 0.70054847 0.17492755 0.6957162 0.17042799 0.69179749 0.16727181 0.68769336 0.16402192
		 0.68410957 0.15736909 0.67778862 0.16033073 0.68107337 0.14840288 0.67290086 0.15333124
		 0.67486781 0.14084955 0.67061019 0.13570888 0.66665441 0.51468283 0.78758723 0.51769811
		 0.79000467 0.51626247 0.79205948 0.51359314 0.78941542 0.51047081 0.78726929 0.51217967
		 0.78572291 0.50829047 0.78370064 0.51016468 0.78455144 0.50882787 0.78633124 0.50723273
		 0.78551716 0.50473803 0.78215772 0.50654095 0.78295857 0.50577384 0.7849465 0.50393957
		 0.78430408 0.50115317 0.78125113 0.50295514 0.78159004 0.50238174 0.78390807 0.50074834
		 0.78355497 0.49944144 0.78103036 0.499394 0.78337568 0.49762839 0.78321058 0.49765581
		 0.78090173 0.51751322 0.78420013 0.5200054 0.78694421 0.51507372 0.78172129 0.51278216
		 0.77960283 0.51062793 0.7777378 0.50632924 0.77486211 0.50849289 0.77618104 0.50414938
		 0.77397078 0.50194651 0.77366298 0.49767226 0.77367955 0.49980634 0.77353507 0.515284
		 0.7924493 0.51254052 0.79008502 0.50961095 0.78798467 0.50810283 0.78708547 0.50657243
		 0.78640682 0.50518888 0.7859078 0.5033918 0.78549248 0.50194424 0.78510171 0.50039309
		 0.78488344 0.49917513 0.78462392 0.49755472 0.78453046 0.18700238 0.69789428 0.18206091
		 0.70316392 0.19206972 0.69296259 0.19746847 0.68884093 0.19479485 0.69078374 0.20331283
		 0.6858536 0.20002504 0.68745351 0.20916469 0.68389553 0.20613571 0.6848188 0.21166368
		 0.68340665 0.21497627 0.68295938 0.21979089 0.59564447 0.2200069 0.57640398 0.22823425
		 0.5792172 0.22793634 0.59810549 0.22751136 0.61196834 0.21991892 0.60943419 0.21978147
		 0.6201086 0.22669645 0.62246329 0.22005577 0.63599622 0.21985765 0.628627 0.22596128
		 0.63081491 0.22610398 0.63768566 0.21989949 0.65304261 0.22032495 0.64522374 0.22593255
		 0.64651734 0.2250082 0.65415269 0.21922703 0.66014266 0.22381146 0.66073567 0.21869083
		 0.66692442 0.22274609 0.66733491 0.22166128 0.67335969 0.2179677 0.67311198 0.21784444
		 0.67870963 0.22085233 0.67863542 0.22090073 0.68291461 0.21798463 0.68278795 0.49462289
		 0.78325683 0.49610859 0.78320092 0.49611145 0.78437179 0.49472517 0.78455466 0.49418718
		 0.78116387 0.49593192 0.78092891 0.49339455 0.77425915 0.49555749 0.77382916 0.22437246
		 0.683447 0.22470613 0.67945635 0.22869749 0.68025881 0.22781558 0.68436939 0.23050816
		 0.68564981 0.23180492 0.68172657 0.23546501 0.68347847 0.23358984 0.68731612 0.23624344
		 0.68934381 0.23851152 0.68578702 0.24143358 0.6880061 0.23879333 0.69130027 0.242166
		 0.69416893 0.24478336 0.69107008 0.24889465 0.6951704 0.2457989 0.69742036 0.2531175
		 0.69978434 0.24979742 0.70189744 0.25678283 0.70578849 0.25399917 0.70748788 0.2598123
		 0.71179867 0.25746244 0.71349728 0.26249021 0.71759665 0.26000518 0.71864462 0.26391107
		 0.72314006 0.2603969 0.72359931 0.26435059 0.72881979 0.26101726 0.72885704 0.26412338
		 0.73486882;
	setAttr ".uvst[0].uvsp[250:499]" 0.26094669 0.7347427 0.26309043 0.74032986
		 0.25987536 0.74028915 0.26104611 0.7465955 0.25800484 0.74555457 0.25572413 0.75093895
		 0.25904804 0.75250912 0.25599879 0.75867671 0.25305194 0.756688 0.25286287 0.76383168
		 0.25005502 0.76154184 0.24899609 0.76867503 0.24620982 0.76616716 0.18134637 0.77043921
		 0.17772384 0.76505548 0.18066879 0.76326942 0.18422325 0.76804131 0.17412157 0.75962496
		 0.17718001 0.75792783 0.17466636 0.75222659 0.17126437 0.75328821 0.16959758 0.74751747
		 0.17286892 0.74678802 0.17656608 0.70513976 0.17860313 0.70705158 0.17553468 0.71148455
		 0.17336698 0.70997399 0.17371149 0.7159397 0.17104788 0.71540254 0.17291303 0.72027409
		 0.16956432 0.71994811 0.16868611 0.72477823 0.17223974 0.72481537 0.17173739 0.7297762
		 0.16834469 0.72984028 0.17145725 0.73480392 0.16829284 0.73514551 0.17162462 0.74041075
		 0.16849966 0.74060827 0.17470498 0.70327079 0.17039795 0.70879823 0.16788836 0.71408945
		 0.16625626 0.71897709 0.16522165 0.72419405 0.16487975 0.72944009 0.16483183 0.73533654
		 0.16554876 0.74077255 0.16695066 0.74804384 0.16883381 0.75384647 0.17185099 0.76059306
		 0.17530783 0.76659125 0.17940278 0.77208436 0.25503534 0.7652697 0.25086826 0.77039659
		 0.25838655 0.75998884 0.26150984 0.75368857 0.26376861 0.74728793 0.26555103 0.74097675
		 0.26664191 0.73511219 0.26704592 0.72867477 0.26656598 0.72299534 0.26506084 0.71710509
		 0.26320118 0.71075034 0.26013428 0.70409513 0.25646585 0.6975379 0.25222939 0.69260073
		 0.24774261 0.68818235 0.24129267 0.68191653 0.24451371 0.68475533 0.23374446 0.67724818
		 0.23774405 0.67934549 0.22564717 0.67431331 0.22987838 0.67559558 0.22716327 0.66853756
		 0.23166485 0.67007667 0.23588534 0.67217064 0.24041529 0.67469072 0.24440165 0.6776545
		 0.24813981 0.68076271 0.25191206 0.68456095 0.25596946 0.68871659 0.26056308 0.69502574
		 0.26565164 0.7023589 0.26871091 0.70932686 0.2700786 0.71580386 0.27071756 0.722094
		 0.27093822 0.7284919 0.27050346 0.73524451 0.26941377 0.7417962 0.26765174 0.74845946
		 0.26540965 0.75526839 0.26259261 0.76219749 0.25891989 0.76854259 0.2545647 0.7738508
		 0.1753412 0.77508688 0.17167504 0.76925808 0.16813774 0.76252842 0.16524906 0.75542295
		 0.16339894 0.74902165 0.16207691 0.74140012 0.16113909 0.73562282 0.16092916 0.72958732
		 0.16116734 0.72419304 0.16196795 0.71804553 0.16377158 0.71285105 0.16678543 0.70693576
		 0.17078014 0.70119941 0.16607995 0.69842756 0.16260548 0.704813 0.159651 0.71112496
		 0.15789099 0.71685481 0.15672846 0.72392792 0.15656538 0.72970361 0.15701111 0.73658264
		 0.15792866 0.74292445 0.15981384 0.75047314 0.16144414 0.7568686 0.16404648 0.76474619
		 0.16757436 0.77203155 0.17155309 0.77791226 0.26257533 0.7704587 0.25837058 0.77670342
		 0.26625317 0.76364231 0.26936644 0.75661504 0.27185792 0.7494688 0.27360815 0.74255902
		 0.2749365 0.73560154 0.27536148 0.72843939 0.27508992 0.72144055 0.27415496 0.71451586
		 0.27253717 0.70743448 0.26923853 0.69984931 0.26446658 0.69200075 0.26025122 0.68618572
		 0.2553193 0.68087673 0.24728091 0.67319739 0.25133163 0.67654896 0.2378685 0.66682786
		 0.24305196 0.6697399 0.22856124 0.66244018 0.23350449 0.6643616 0.23962541 0.66145831
		 0.24500044 0.66495377 0.24956878 0.66878927 0.25393456 0.67257941 0.25817102 0.67733526
		 0.26305646 0.68280864 0.26757294 0.68943864 0.27238721 0.69779325 0.27579206 0.7058723
		 0.27781767 0.71357673 0.27887529 0.72098279 0.27923685 0.72833508 0.27869028 0.73581874
		 0.27737325 0.74316287 0.27549034 0.75047952 0.27309674 0.75794661 0.26994556 0.76534271
		 0.26615757 0.77258849 0.26202005 0.7795645 0.16780777 0.78060532 0.16338094 0.77411038
		 0.15980621 0.76663828 0.15713377 0.75889295 0.15501674 0.75164527 0.15327425 0.74423379
		 0.15224023 0.73702878 0.15190883 0.7298516 0.15236564 0.72290039 0.15343948 0.71574891
		 0.15544029 0.70892841 0.1584775 0.70200706 0.16244693 0.69498265 0.22999401 0.65617913
		 0.23515029 0.65853298 0.24179383 0.6556716 0.2474869 0.6598348 0.25231653 0.66434562
		 0.25693363 0.66872078 0.26139158 0.67406976 0.2661559 0.67988598 0.27101725 0.68733555
		 0.27570242 0.69624698 0.27914566 0.70483661 0.2811684 0.7128967 0.28228611 0.72055674
		 0.28253335 0.72817576 0.28207844 0.73602092 0.28101367 0.74377817 0.27928418 0.75148386
		 0.27690262 0.75929022 0.27384084 0.76713252 0.27018017 0.77501267 0.26581496 0.78236967
		 0.16391464 0.78321499 0.15966578 0.77627659 0.15597875 0.76830703 0.15295143 0.76033056
		 0.1506321 0.75293905 0.1486742 0.74520046 0.1476173 0.73747742 0.14736779 0.72979337
		 0.14783879 0.72217953 0.14896841 0.7145859 0.15131147 0.70714653 0.15473934 0.69969249
		 0.15897007 0.69206131 0.23140712 0.64924556 0.23695846 0.65223223 0.23229738 0.64142311
		 0.23229022 0.63506061 0.23858185 0.63953477 0.2385145 0.6455133 0.24397798 0.64957714
		 0.24516721 0.6447376 0.2527861 0.65104991 0.25036067 0.65452141 0.23372383 0.62643725
		 0.2353204 0.61640859 0.24318667 0.62200791 0.24083252 0.63112968 0.23698182 0.60390139
		 0.24592824 0.61085445 0.24056263 0.58716458 0.25105041 0.59685761 0.24786206 0.63715571
		 0.25086421 0.6291979 0.25835556 0.63746154 0.25508398 0.64421082 0.25443858 0.62020093
		 0.26300901 0.63013035 0.26098746 0.60853499 0.27156419 0.6204412 0.25554889 0.65990329
		 0.25816721 0.65697026 0.26337343 0.66258442 0.2605111 0.66509902 0.26523846 0.671085
		 0.26815683 0.66869229 0.27342361 0.67549664 0.27005655 0.67716855 0.27522439 0.685745
		 0.27837855 0.68364102 0.28407449 0.6934281 0.2795313 0.69500875 0.26139921 0.65123743
		 0.26493591 0.64583319 0.27075475 0.65390122 0.26727694 0.65798718 0.27223819 0.66508347;
	setAttr ".uvst[0].uvsp[500:749]" 0.27588457 0.66189814 0.28140062 0.67068404
		 0.27740759 0.67307925 0.28552371 0.67983967 0.28241485 0.68143481 0.28998476 0.6910283
		 0.28720206 0.6921702 0.27074975 0.64021027 0.27743047 0.6500358 0.28299302 0.65931273
		 0.28830117 0.66870928 0.29215735 0.67800003 0.29603165 0.68929225 0.27941531 0.63302422
		 0.28597671 0.64609373 0.29086345 0.65619081 0.29528993 0.66638064 0.2993533 0.67537344
		 0.30331844 0.68757761 0.15204139 0.68691325 0.15523262 0.68950021 0.14379497 0.68308395
		 0.14808853 0.68465739 0.13680454 0.67988443 0.13142915 0.67615169 0.2866978 0.70256209
		 0.28267056 0.70388091 0.28473669 0.71222508 0.28857023 0.71133626 0.28937227 0.71971786
		 0.28586453 0.72012782 0.2897045 0.72806692 0.28601784 0.72811735 0.28961343 0.73648334
		 0.28576344 0.7362448 0.28901738 0.74496382 0.28488821 0.74434066 0.28770989 0.75351799
		 0.28332871 0.7524088 0.28102344 0.7607286 0.28564829 0.76225245 0.28284854 0.77099836
		 0.27801174 0.76896703 0.27429718 0.77708781 0.27879912 0.77928948 0.26999897 0.78474182
		 0.27430815 0.78724766 0.15571971 0.78838539 0.15098496 0.78083301 0.15559097 0.77838933
		 0.15987797 0.78570491 0.14737053 0.77257949 0.15176769 0.7704742 0.14426012 0.76415414
		 0.14842935 0.76236397 0.14191385 0.75560039 0.14591427 0.75437659 0.14015134 0.74692839
		 0.1439025 0.74614477 0.13926764 0.73819035 0.14297719 0.73787522 0.1392767 0.72949767
		 0.14278622 0.72969782 0.1400332 0.72087592 0.14342923 0.72152895 0.14135452 0.71236736
		 0.14469929 0.7133733 0.14417286 0.70398176 0.14706297 0.70542717 0.14772196 0.69552559
		 0.15081365 0.69759458 0.13999768 0.69243658 0.14399405 0.69377327 0.13710649 0.70150995
		 0.140871 0.70272785 0.13520117 0.71036392 0.13811131 0.71135807 0.13376088 0.719311
		 0.13657518 0.72011352 0.13293619 0.72886479 0.13605757 0.72920042 0.13593622 0.73831213
		 0.13284452 0.73829901 0.13352354 0.74784589 0.13661285 0.74748737 0.13491543 0.75752914
		 0.13804956 0.75671697 0.13699217 0.7667647 0.13982935 0.76580524 0.13985772 0.77591527
		 0.14266129 0.7747401 0.1434985 0.78471977 0.14638276 0.78324157 0.14733978 0.79348809
		 0.15134354 0.79118717 0.28770286 0.78342974 0.28293425 0.79210567 0.27876681 0.78999889
		 0.28311247 0.78132623 0.29127139 0.77411443 0.28677183 0.77252638 0.29382271 0.76468003
		 0.28946239 0.76349306 0.29531854 0.75522268 0.29128879 0.7544471 0.2963621 0.74601668
		 0.29239029 0.74550062 0.29682821 0.73692387 0.29295248 0.73666579 0.29686207 0.727983
		 0.2930885 0.7279681 0.29341251 0.7017625 0.29026216 0.70216161 0.29510361 0.71061653
		 0.29197353 0.71095973 0.29637975 0.71921444 0.29292303 0.71941066 0.13342877 0.68983632
		 0.13012524 0.69933581 0.12883814 0.70767325 0.12779398 0.71733195 0.12761278 0.72819424
		 0.12777419 0.73831755 0.12818976 0.74819446 0.12916382 0.75865412 0.13078769 0.76843333
		 0.13323589 0.77860194 0.13667531 0.78825599 0.14111169 0.79727161 0.29398447 0.7862711
		 0.28905958 0.79607314 0.2972514 0.77602226 0.29963344 0.76605582 0.30080408 0.75609052
		 0.30118865 0.74647933 0.30138296 0.73703682 0.30178183 0.72788131 0.30157834 0.71894425
		 0.3006447 0.71012425 0.29890054 0.70074564 0.3063125 0.69894195 0.30815917 0.7093122
		 0.30869979 0.71833867 0.30865377 0.7277441 0.30842131 0.73748702 0.30783552 0.74733543
		 0.30745119 0.75679398 0.30721492 0.7676599 0.30549067 0.77806878 0.3024587 0.78987557
		 0.29758996 0.80206138 0.12835522 0.79262102 0.13184305 0.80203152 0.12531503 0.7816965
		 0.12333889 0.76956332 0.12226529 0.76020253 0.121664 0.74806112 0.12099046 0.73898464
		 0.12073297 0.72847265 0.11978693 0.71569496 0.11993212 0.70508695 0.12263376 0.69603449
		 0.12684961 0.68648535 0.51803523 0.79381531 0.51689261 0.79436857 0.51952821 0.79586798
		 0.51837033 0.7964589 0.52058607 0.79795057 0.51937598 0.79842538 0.52124244 0.79994696
		 0.52009076 0.80021733 0.52146834 0.80220443 0.52004057 0.80223316 0.52112883 0.80464047
		 0.51960057 0.80445069 0.52081424 0.80674356 0.51916891 0.80674881 0.52042598 0.80940562
		 0.51869291 0.80938667 0.52027529 0.81280881 0.51846093 0.81258065 0.51995414 0.81562501
		 0.5182032 0.81542736 0.5191291 0.81881124 0.51734143 0.81852669 0.51813561 0.82210273
		 0.51625186 0.82167906 0.51722091 0.82536286 0.51533788 0.82469207 0.47647804 0.8261767
		 0.47541803 0.82310361 0.47748584 0.82266778 0.47843021 0.82570928 0.47469383 0.82021648
		 0.47656363 0.81985027 0.47415572 0.81666774 0.47582406 0.81666166 0.47389787 0.81373793
		 0.47557288 0.81373531 0.47365385 0.81097132 0.47545475 0.81099004 0.47328144 0.8084237
		 0.47527593 0.80828232 0.47274047 0.80542153 0.47496587 0.80552572 0.472758 0.80285245
		 0.47454756 0.80316836 0.47328991 0.8005597 0.47539824 0.80132729 0.47476453 0.79816395
		 0.47659677 0.7991913 0.47665542 0.79566878 0.47838908 0.79668659 0.47904223 0.79315883
		 0.48056179 0.79425794 0.48136419 0.79117483 0.48277766 0.79238468 0.48314327 0.78958029
		 0.48451692 0.79077131 0.48482066 0.78827065 0.48618048 0.78721839 0.48753065 0.78854054
		 0.48623496 0.78944284 0.48765606 0.78617769 0.48933059 0.78522807 0.49033803 0.78665954
		 0.48894554 0.7876845 0.49272031 0.78379196 0.49310392 0.78505415 0.49163026 0.78597206
		 0.49079126 0.78448683 0.49040335 0.78262573 0.49231106 0.78181034 0.4869408 0.78444725
		 0.48871893 0.78351671 0.48894054 0.77652973 0.49117988 0.77522355 0.4844088 0.77940768
		 0.48672885 0.77797586 0.48372072 0.78687149 0.48528427 0.78562444 0.48030299 0.789913
		 0.48198479 0.78819257 0.47778243 0.79201013 0.47515982 0.79469281 0.47333163 0.79719371
		 0.47196788 0.79986554 0.47138804 0.80253285 0.4715268 0.80528551 0.47190982 0.80832177;
	setAttr ".uvst[0].uvsp[750:999]" 0.47228616 0.81092352 0.47239679 0.81370479
		 0.47256416 0.81684083 0.47324008 0.82056206 0.47404021 0.8235932 0.47512072 0.8266533
		 0.51964301 0.82255858 0.51858252 0.82585388 0.52056116 0.81909043 0.52135462 0.81587285
		 0.52170247 0.81293303 0.52212363 0.80941767 0.5223586 0.80684358 0.52265328 0.80447561
		 0.52290064 0.80206352 0.52283829 0.79960686 0.52233773 0.7970466 0.52128011 0.79452795
		 0.51960391 0.79206151 0.52211612 0.78959125 0.52368981 0.79237825 0.52488869 0.79510516
		 0.52552074 0.79785973 0.52581662 0.80065519 0.52578014 0.80357593 0.52564281 0.80651647
		 0.525464 0.80963534 0.5249297 0.81307524 0.52413815 0.81632656 0.52290672 0.8194328
		 0.52157074 0.82297462 0.52046746 0.82635278 0.47339433 0.82758254 0.47204322 0.82429999
		 0.47111851 0.82113475 0.47041458 0.81709164 0.47003609 0.81348485 0.46984333 0.81068176
		 0.46946687 0.80802256 0.48011202 0.78303796 0.48219234 0.78113192 0.47618943 0.78737694
		 0.47817391 0.78512043 0.47405189 0.78988713 0.47250861 0.79279035 0.47130698 0.79589635
		 0.46998519 0.79880065 0.46932143 0.80173355 0.4692499 0.80479831 0.44955534 0.81870788
		 0.44912857 0.82388049 0.44723862 0.82389563 0.44774598 0.81852371 0.4502365 0.81332368
		 0.448111 0.81316358 0.45062894 0.80862898 0.44840783 0.80865079 0.44910842 0.83025116
		 0.44728941 0.83027345 0.45019621 0.83677632 0.4485094 0.8371616 0.54294604 0.83690459
		 0.54376954 0.83156651 0.54560286 0.83161885 0.54466337 0.83688647 0.544074 0.82543284
		 0.54577416 0.82565802 0.54409736 0.81920546 0.54588372 0.81930929 0.54366273 0.81432468
		 0.54573506 0.81460994 0.54333895 0.80830508 0.54574841 0.8087272 0.54323024 0.80398196
		 0.54562086 0.80442542 0.54353744 0.7991032 0.54589063 0.79955763 0.54423016 0.79333621
		 0.54679006 0.79366618 0.54466337 0.78862423 0.54713553 0.78875536 0.54425603 0.78514093
		 0.54637879 0.7845394 0.54264694 0.78124088 0.54456478 0.78013402 0.54021591 0.77664274
		 0.54226726 0.77539009 0.53781313 0.77331573 0.53947347 0.77131778 0.5333485 0.76676947
		 0.53522497 0.76460236 0.52880031 0.75912112 0.53034562 0.75720865 0.52677029 0.75214142
		 0.52531189 0.75452477 0.52218145 0.75003678 0.52349752 0.74724668 0.52063149 0.74278194
		 0.51919574 0.7452963 0.51529568 0.73972231 0.51657027 0.73747748 0.51255339 0.73384899
		 0.51152271 0.73596412 0.50706357 0.73280376 0.50773507 0.73089188 0.49822181 0.72745866
		 0.50388545 0.72869831 0.5032627 0.73095471 0.49811059 0.72998768 0.49307364 0.72784454
		 0.49401432 0.73018914 0.48985142 0.73166221 0.48860425 0.72983462 0.46210653 0.76543945
		 0.45871204 0.76953822 0.45694047 0.76798731 0.46023697 0.76387376 0.45568961 0.77334684
		 0.45338672 0.77177566 0.45312542 0.77674681 0.45096511 0.77565843 0.45082253 0.78188068
		 0.44857591 0.78110152 0.44951254 0.78692704 0.44755083 0.78642219 0.44952446 0.79112047
		 0.44741207 0.79130799 0.44998354 0.79505974 0.44792384 0.79543179 0.45058268 0.79926783
		 0.44836706 0.79964823 0.45069498 0.80397731 0.4486143 0.80407137 0.46588689 0.75944132
		 0.46410733 0.75804073 0.46843737 0.75237447 0.47011465 0.75405771 0.47283071 0.74586433
		 0.47487682 0.74775928 0.47916824 0.74110919 0.47713739 0.73941106 0.4841215 0.73550886
		 0.48223609 0.73416275 0.47830862 0.75531429 0.47441763 0.76046664 0.48231632 0.7505843
		 0.48645216 0.74679154 0.49066728 0.74427289 0.4943611 0.74322242 0.49797863 0.7426371
		 0.50189108 0.74241775 0.50544518 0.74341291 0.50886935 0.74472874 0.51242369 0.74826545
		 0.51584333 0.75254828 0.51894873 0.75645715 0.52203959 0.75988239 0.52536458 0.76415771
		 0.5291273 0.76992959 0.53269893 0.775181 0.47065467 0.76503116 0.46702951 0.76925272
		 0.46345061 0.77261919 0.46077329 0.77644473 0.45846409 0.78009564 0.45638102 0.78426379
		 0.45485038 0.78794366 0.45405215 0.79143888 0.45382422 0.7950446 0.45434505 0.79846805
		 0.45466584 0.80353373 0.45458311 0.80833632 0.45412701 0.81286508 0.4537968 0.81778461
		 0.45316309 0.82290381 0.45451695 0.82851034 0.45668262 0.83382994 0.53642112 0.83421785
		 0.53800625 0.82967013 0.5385825 0.8243112 0.53904289 0.81905311 0.53916782 0.8142181
		 0.53879529 0.80897123 0.53860515 0.80449778 0.53868395 0.79992288 0.53892559 0.79519349
		 0.5390442 0.79085761 0.53860015 0.78710169 0.53726906 0.78330952 0.53525883 0.77914077
		 0.53389281 0.81384557 0.53393179 0.80944723 0.53361386 0.81822807 0.53279036 0.82259649
		 0.53163296 0.8269673 0.52999312 0.83119553 0.46157247 0.82696754 0.46337682 0.83148021
		 0.46028203 0.82219619 0.46009666 0.8175717 0.46011156 0.81312829 0.46016806 0.80896324
		 0.46016377 0.80483323 0.46011704 0.800731 0.46004146 0.7971887 0.46032041 0.79384249
		 0.46108741 0.79058009 0.46245676 0.78715938 0.46438497 0.78375226 0.46661061 0.78053969
		 0.46913952 0.77732605 0.47208112 0.77421695 0.47520131 0.77099055 0.47841948 0.76767319
		 0.48168892 0.76422614 0.48499459 0.76108462 0.48839563 0.75874382 0.49176818 0.75721687
		 0.49482602 0.75564212 0.49788314 0.75498229 0.50103015 0.7545529 0.50402421 0.75490636
		 0.50696284 0.75591534 0.51002365 0.75799316 0.51303071 0.76089436 0.51590508 0.76389784
		 0.51867884 0.76704985 0.52172142 0.77057153 0.52490979 0.77473515 0.52781624 0.77889127
		 0.53013772 0.78269011 0.5317747 0.78638273 0.53289467 0.78993863 0.53357285 0.79341179
		 0.53386635 0.79710299 0.53395742 0.80108839 0.53394765 0.80520803 0.52107614 0.77959317
		 0.52367204 0.78296071 0.51833481 0.77647883 0.5131585 0.77109379 0.51571053 0.77361125
		 0.50807494 0.76680273 0.51064008 0.76881033 0.50292116 0.76493102 0.505503 0.76548773
		 0.4977811 0.76480073 0.50035971 0.76478618 0.49255496 0.76617485 0.4951914 0.76530379;
	setAttr ".uvst[0].uvsp[1000:1033]" 0.48704118 0.76927167 0.48980826 0.76747769
		 0.4815082 0.77378136 0.48431581 0.77148849 0.52575749 0.78626424 0.5271129 0.78968447
		 0.52829593 0.79275364 0.52908939 0.79575735 0.52948874 0.7989412 0.52965683 0.80232257
		 0.52961534 0.8058874 0.52948183 0.80959326 0.52912885 0.81343037 0.52856034 0.81718916
		 0.52756613 0.8208819 0.52609938 0.82445925 0.52483231 0.82805306 0.4691481 0.82969421
		 0.46741122 0.82576078 0.46614307 0.82159764 0.46551603 0.81736916 0.46528929 0.81344563
		 0.46515387 0.80987734 0.46507412 0.80636722 0.47620529 0.77880675 0.47877604 0.77622634
		 0.47155541 0.78423005 0.47379917 0.78147131 0.46956724 0.78712791 0.46795386 0.79019076
		 0.46662945 0.79325908 0.46566242 0.79632729 0.46525377 0.79951519 0.46513253 0.80288082;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 920 ".vt";
	setAttr ".vt[0:165]"  0.07816755 159.51707458 19.29018402 -5.76470518 160.76330566 17.12292099
		 -2.9105765e-06 152.020858765 20.63936424 -7.40867662 155.36203003 19.10232353 -2.96495461 159.75042725 18.67703247
		 -3.86399007 153.1320343 20.2188282 0.18065983 162.32875061 16.65034485 -2.29526711 162.81245422 15.81964779
		 -4.67743111 164.0061645508 14.53774261 -0.00054839486 156.56968689 19.64691353 -3.28802276 157.072265625 19.20545197
		 -6.23834467 157.97521973 18.096366882 0.15719889 163.98152161 16.3827858 -2.40212893 164.62783813 15.49996567
		 -4.79485416 165.62715149 14.1517458 0.070128419 169.72546387 11.49294186 -1.6854496 169.82977295 11.07623291
		 -3.36126971 170.24052429 10.26791 0.0062557487 170.78733826 9.073513985 -1.40733361 170.8951416 8.8738575
		 -2.78176093 171.26435852 8.35752678 0.0063856561 169.81719971 10.0038108826 -1.54961491 170.0046234131 9.67385674
		 -3.049848795 170.46998596 9.060846329 0.10810189 168.85528564 13.085777283 -1.97196293 169.008605957 12.67089844
		 -3.89331889 169.520401 11.74594975 0.19195367 168.067062378 14.73924351 -2.27845383 168.12747192 14.16009617
		 -4.43279648 168.6197052 12.97027493 -5.32604074 172.095657349 6.39798927 -5.78178787 171.56092834 6.8985281
		 -6.42164803 171.64640808 7.77239418 -7.45062399 171.3563385 8.88972187 -8.10577679 170.58927917 9.68575764
		 -9.11213493 168.71334839 10.48639584 -9.36235523 167.72915649 10.86886597 -11.050961494 165.66252136 12.072581291
		 -12.66991806 164.1385498 12.99253273 -13.79702377 162.76774597 12.88554192 -4.11049891 171.66674805 7.50673151
		 -4.47287607 171.031021118 8.13720131 -4.95124865 170.91828918 9.15230846 -5.71002531 170.39961243 10.42183018
		 -6.39797974 169.54937744 11.46929741 -7.17154503 167.10011292 12.51132298 -7.30613518 165.82331848 12.90467834
		 -8.72181225 162.99229431 14.90270996 -9.61080456 160.45976257 15.92853355 -10.86731625 158.22145081 16.30316544
		 -7.52100992 173.21717834 3.81117845 -8.077066422 173.015289307 4.064717293 -8.98445702 173.49165344 4.57391548
		 -10.19791508 173.72544861 5.24659538 -10.88732719 173.085601807 5.65509319 -12.20384598 171.7988739 6.074672699
		 -12.7087965 171.026504517 6.40657997 -14.18774414 169.36991882 6.31378984 -15.77084446 168.66726685 6.57532215
		 -16.60555458 167.16282654 6.45726728 -6.43060493 172.61688232 5.12006235 -6.97312927 172.21388245 5.49486542
		 -7.74221992 172.50987244 6.20292616 -8.82373047 172.36631775 7.068199158 -9.51623821 171.68208313 7.66497993
		 -10.64825439 170.087860107 8.24593163 -11.06377697 169.25953674 8.66032505 -12.56666279 167.42756653 9.13012218
		 -14.16518879 166.50364685 9.61327648 -15.10741234 165.17808533 9.65206528 -7.80309677 171.76538086 3.22114158
		 -6.59882498 171.08140564 4.51405382 -5.68898821 170.63447571 5.53374243 -4.29625845 170.25845337 6.78024292
		 -2.90654445 169.90899658 7.59822369 -1.44913864 169.73495483 8.097085953 -0.010532198 169.70391846 8.3420229
		 -8.69326782 170.58200073 3.49763608 -7.70579147 169.73095703 4.7463789 -6.77092695 168.99960327 5.83367348
		 -5.088153839 167.83650208 7.45706415 -3.4190712 166.95812988 8.62458515 -1.69290257 166.69264221 9.32367611
		 0.00044269953 166.84112549 9.54692841 -7.35056067 172.66665649 3.051553488 -6.28592348 171.91355896 4.38583899
		 -5.16443157 171.43203735 5.64757729 -3.96210456 171.079956055 6.6894474 -2.63576961 170.84265137 7.40368986
		 -1.3128165 170.71046448 7.86953497 0.0063157659 170.67449951 8.10593891 -7.16639471 172.97740173 3.29101014
		 -6.11083841 172.34416199 4.61902952 -5.025601387 171.84693909 5.82829285 -3.84522176 171.52037048 6.81928825
		 -2.53743911 171.38394165 7.53463745 -1.24576759 171.28388977 8.0076007843 0.023751378 171.22686768 8.21789837
		 3.73467684 152.74099731 20.17460632 3.42167687 157.11651611 19.073446274 3.34353828 159.96531677 18.76829338
		 2.78102493 163.18798828 16.0026397705 2.86317325 164.66822815 15.57046986 2.75171232 168.30912781 14.097135544
		 2.30677509 169.12324524 12.70124817 1.93882656 169.94099426 11.32929993 1.6356405 170.02507019 9.92900181
		 1.37684214 170.85522461 9.03645134 1.30979645 171.27015686 8.15936565 1.27658391 170.70863342 8.091765404
		 1.42004395 169.82110596 8.29847431 1.69067895 167.03767395 9.28512669 3.105896 171.11987305 8.52192593
		 2.80538964 171.70565796 7.82989931 4.54433823 171.59382629 7.68247795 4.03351593 172.20188904 7.14610863
		 5.74155188 172.20027161 6.55147076 5.053028584 172.69499207 6.1574235 7.17141056 173.29212952 4.80532217
		 6.38834333 173.53451538 4.63088608 7.9450407 173.95361328 3.64227509 7.0871768 174.04347229 3.49012113
		 8.52678204 174.5770874 2.1602633 7.80303001 174.61476135 2.07222271 8.94630051 174.96012878 0.63614035
		 8.31001186 174.97439575 0.5328145 9.24683475 175.29476929 -0.9501577 8.60310555 175.067489624 -0.92931491
		 9.04190731 175.66270447 -2.43077135 8.5087986 174.94854736 -2.40288711 8.47942448 175.7477417 -4.13329411
		 7.98110771 175.10813904 -3.91253161 7.60627222 175.64770508 -5.92314196 7.13274479 175.096786499 -5.52705336
		 6.58089113 175.47850037 -7.15753984 6.086544514 174.97465515 -6.68573999 5.17773485 175.27729797 -8.14832306
		 4.92110872 174.77284241 -7.46279764 3.89066744 175.11309814 -8.70146942 3.70687485 174.56854248 -7.85652494
		 2.44871092 175.018417358 -8.71670437 2.37504935 174.52220154 -7.87752199 1.076564431 175.053985596 -8.82308578
		 1.077228189 174.57551575 -7.87311697 -0.40799844 175.11175537 -8.86402702 -0.35986656 174.60743713 -7.86723757
		 -1.9291842 175.15116882 -8.67337513 -1.76648176 174.66903687 -7.79723597 -3.45039797 175.17468262 -8.66063023
		 -3.25732899 174.69114685 -7.80814505 -4.98371887 175.28474426 -8.23534679 -4.65136909 174.74420166 -7.48527193
		 -6.19573927 175.45172119 -7.53481245 -5.82491922 174.90966797 -6.88890123 -7.88865519 173.55819702 2.30102372
		 -8.45125389 173.84324646 2.61868858 -8.55501747 174.082580566 1.17885733 -9.1440134 174.45085144 1.40160573
		 -8.94013119 174.37953186 0.089669943 -9.57084751 174.90235901 0.098298945 -9.084637642 174.44342041 -0.9788143
		 -9.63100338 175.16595459 -0.98265725 -8.95289516 174.5806427 -2.12190962 -9.37920856 175.35249329 -2.16240954
		 -8.47280788 174.74931335 -3.34968305 -8.91418743 175.44535828 -3.5263443;
	setAttr ".vt[166:331]" -7.87324047 174.89698792 -4.63537121 -8.28219986 175.50700378 -5.0033135414
		 -7.021842957 175.00059509277 -5.86166334 -7.46432209 175.5471344 -6.31192636 -9.018213272 173.88621521 2.86745524
		 -9.8969326 175.036148071 1.53509164 -10.26158237 175.58039856 0.28136456 -10.36696625 175.79312134 -0.92149836
		 -10.15721226 175.8968811 -2.2625308 -9.69507504 175.88619995 -3.78127384 -8.99421501 175.81721497 -5.55359221
		 -8.052545547 175.7051239 -6.89277315 -6.64003992 175.43237305 -8.19302177 -5.35203743 175.22982788 -8.88829041
		 -3.69359493 175.11724854 -9.40531445 -2.082066059 175.095779419 -9.60875607 -0.46087781 175.032684326 -9.72655106
		 1.14299417 174.99095154 -9.6839695 2.60490346 174.95759583 -9.54783058 4.10931873 175.049850464 -9.53928852
		 5.56817007 175.28936768 -8.92726135 6.9654994 175.56416321 -7.80098963 8.085347176 175.83210754 -6.41790438
		 9.061898232 176.04750061 -4.42333508 9.59745789 176.033615112 -2.61090994 9.76524448 175.73626709 -0.96458459
		 9.74670219 175.42189026 0.6287291 9.40252399 174.84857178 2.27171397 8.83338451 174.13098145 3.90437508
		 8.0600214 173.36076355 5.16399479 6.59000826 172.096435547 7.11174822 5.2098608 171.27827454 8.45716095
		 3.49033117 170.5546875 9.37878227 3.97553372 170.52993774 10.62514973 5.91873169 171.39689636 9.48326206
		 7.53095198 172.35900879 7.93725777 9.065123558 173.59188843 5.85962343 9.88971615 174.54623413 4.24054289
		 10.74070644 175.59655762 2.32784104 11.07343483 176.11364746 0.5277369 10.97651768 176.27075195 -1.094028234
		 10.66042709 176.26664734 -2.87616658 9.95248413 175.93997192 -5.013131618 8.81320858 175.44763184 -7.11790705
		 7.52132463 174.97839355 -8.60219574 6.0227952 174.59751892 -9.79284859 4.45892477 174.30882263 -10.48558807
		 2.87960458 174.1686554 -10.64681816 1.13310909 174.24786377 -11.039466858 -0.58391351 174.34666443 -11.08754158
		 -2.21180034 174.4418335 -10.78176498 -3.98166585 174.51557922 -10.41572762 -5.72119141 174.65101624 -9.74446678
		 -7.13097239 174.90055847 -8.89589024 -8.64361572 175.29496765 -7.5357523 -9.73604488 175.50349426 -6.11990309
		 -10.63154316 175.84703064 -4.32930422 -11.19352341 176.16291809 -2.68922997 -11.4844923 176.37423706 -1.017792106
		 -11.33723545 176.27259827 0.31136402 -10.87123489 175.70536804 1.75525796 -10.0087432861 174.61026001 3.18825936
		 -11.31637955 175.27073669 3.5517683 -12.065021515 176.23078918 1.90236807 -12.48901272 176.48432922 0.23746657
		 -12.39413452 176.1778717 -1.21592593 -11.9036932 175.60821533 -3.020514965 -11.22553635 175.1182251 -4.62004137
		 -10.13579655 174.65661621 -6.54370403 -8.96967125 174.39299011 -8.056434631 -7.39101601 174.10221863 -9.32806778
		 -6.0076417923 173.79473877 -10.17207909 -4.12963676 173.4788208 -10.92472076 -2.25476408 173.33065796 -11.39423466
		 -0.56993628 173.32443237 -11.74093342 1.30991375 173.32351685 -11.56396484 3.17517471 173.30326843 -11.098231316
		 4.85176611 173.41229248 -10.93728828 6.51067924 173.70172119 -10.28025723 8.028324127 174.12854004 -9.10595131
		 9.34525776 174.57720947 -7.55689144 10.46927166 175.13708496 -5.40173149 11.38626003 175.67059326 -3.26546001
		 11.89101315 175.980896 -1.37585878 12.029434204 175.97561646 0.43029094 11.73065853 175.56117249 2.45002222
		 10.96458054 174.63150024 4.57677412 10.18504333 173.70463562 6.12931442 8.44973278 172.083770752 8.65876102
		 6.71338892 170.92211914 10.38657475 4.5582118 169.83666992 11.70145416 5.11509752 169.050567627 12.76015854
		 7.25949097 170.17988586 11.014935493 8.97652435 171.37226868 8.93834209 10.69149303 173.037597656 6.24729729
		 11.54974651 174.12091064 4.55863571 12.32461548 175.11755371 2.36370993 12.61211014 175.55923462 0.27828938
		 12.48701286 175.50976563 -1.66293406 12.03545475 175.2038269 -3.62120438 11.183671 174.6374054 -5.77130699
		 10.044905663 174.057296753 -7.97885942 8.69381142 173.57067871 -9.64724731 7.098617077 173.10331726 -10.76520061
		 5.39912128 172.76539612 -11.32639599 3.5566206 172.60864258 -11.63065052 1.50543344 172.53689575 -12.16866779
		 -0.54463154 172.46661377 -12.41091728 -2.43878913 172.46014404 -12.031899452 -4.43404388 172.63461304 -11.49707699
		 -6.39831448 172.98059082 -10.80733109 -8.10886288 173.31867981 -9.93164349 -9.75035286 173.62150574 -8.73344994
		 -11.124403 173.95939636 -7.036157608 -12.23489666 174.59228516 -5.10847712 -12.89148331 175.27403259 -3.23097301
		 -13.20635891 175.7845459 -1.42253959 -13.26296139 176.084854126 0.21286535 -12.86390305 175.82318115 1.90824497
		 -12.073158264 174.82873535 3.70357561 5.63771152 166.34992981 13.82253933 8.30860424 168.25346375 11.77471447
		 10.30653 170.018264771 9.27308178 12.15855598 172.042190552 6.32016993 13.28138447 173.57232666 4.30850601
		 14.048484802 174.74697876 2.03207612 14.1697216 175.1061554 -0.28593448 13.89675903 174.89091492 -2.37994242
		 13.34126472 174.40579224 -4.25299978 12.28415775 173.60263062 -6.18659639 10.95916939 172.65475464 -8.21143627
		 9.59324074 171.95721436 -9.86256886 8.075648308 171.36958313 -10.81410503 6.28046417 170.89083862 -11.24892426
		 4.19788837 170.56819153 -11.6836853 1.94618547 170.3951416 -12.38553619 -0.29177657 170.33483887 -12.63019753
		 -2.41520143 170.36378479 -12.18414307 -4.6235218 170.59233093 -11.48866272 -6.92827606 171.03515625 -10.88030148
		 -9.084654808 171.43127441 -10.092793465 -11.27846146 171.76121521 -9.043426514 -13.03839016 172.32913208 -7.67148781
		 -14.062730789 173.14968872 -5.8476963 -14.5994606 174.090682983 -3.82793474 -14.91052628 174.82804871 -1.85831892
		 -14.99827099 175.22686768 -0.013794874 -14.51698685 175.012023926 1.87786543 -13.56985283 173.93682861 3.88546848
		 5.58093548 165.037231445 14.414464 8.86483383 167.61094666 12.058972359 6.69918251 161.54646301 16.82290459
		 7.23290968 158.97753906 17.47797585 8.5747509 155.7817688 18.43537521 10.24291229 164.85916138 13.68912029
		 11.4736681 163.52572632 14.9580183 12.97205067 160.51690674 14.33828545 10.95886612 169.6192627 9.495574
		 12.92009163 171.86535645 6.42213058 14.049653053 173.41398621 4.53109789 15.21518326 174.67976379 1.91058517
		 12.49387646 167.75091553 10.12796116 14.54379654 170.54669189 6.32937622 15.58529854 172.35794067 4.38403702
		 16.5729847 173.90509033 1.63474345 14.04955864 166.96168518 10.47112179;
	setAttr ".vt[332:497]" 16.10566902 169.77001953 6.19764662 17.151968 171.57197571 4.17057896
		 18.056060791 173.14416504 1.32840371 15.62698555 165.31648254 9.56790257 17.63508606 168.54396057 5.68693352
		 18.63801193 170.024749756 3.68757915 19.51595688 171.63182068 0.76969051 -14.25703239 173.45983887 4.13130236
		 -15.77388477 171.97520447 4.015161991 -17.19241524 170.77429199 4.41746283 -17.90839577 168.88372803 4.35714436
		 15.19872379 174.95219421 -0.56150246 14.81900406 174.65512085 -2.77629137 14.097048759 174.044662476 -4.65208149
		 13.034339905 173.13142395 -6.59948683 11.71060276 172.031982422 -8.57852554 10.33183384 171.1444397 -10.1924715
		 8.73563862 170.39331055 -11.23537731 6.85369492 169.79161072 -11.66839218 4.64873648 169.34284973 -11.87453175
		 2.24332905 169.1943512 -12.31978321 -0.12565795 169.14393616 -12.5680418 -2.43715835 169.10107422 -12.24387455
		 -4.80468416 169.46308899 -11.61950016 -7.37278366 170.064819336 -11.17628765 -9.89340973 170.55451965 -10.50452518
		 -12.21927547 171.0037384033 -9.57864571 -14.03847599 171.64776611 -8.3431015 -14.98241425 172.55513 -6.40187454
		 -15.4578476 173.57907104 -4.24484062 -15.69453335 174.41491699 -2.10223818 -15.71317387 174.949646 -0.058616813
		 -15.29074001 174.75125122 2.010035753 -16.93483734 173.52113342 1.80117953 -17.35152054 173.95463562 -0.38014242
		 -17.17078972 173.64193726 -2.57353735 -16.99580956 172.72175598 -4.97933578 -16.24399185 171.41339111 -7.1968689
		 -15.22834682 170.35632324 -9.11048985 -13.46494389 169.54011536 -10.40568161 -11.22853947 168.8782196 -11.55879593
		 -8.28192139 168.22932434 -12.070817947 -5.18707323 167.49690247 -12.19672871 -2.52797151 167.15699768 -12.60248852
		 0.044203468 167.056762695 -12.88582516 2.67620993 167.025650024 -12.73435497 5.21982622 167.21185303 -12.4977293
		 7.48330641 167.70344543 -12.56072235 9.47351646 168.48500061 -12.05997467 11.18867493 169.41156006 -10.88489151
		 12.70968151 170.48875427 -9.27284622 14.10231781 171.74375916 -7.32061863 16.61497116 174.13026428 -1.3211627
		 16.12335396 173.78384399 -3.50401616 15.31219101 172.89822388 -5.42158556 -18.43010139 172.39770508 1.83961344
		 -18.95023346 172.87321472 -0.6907891 -18.55951118 172.83309937 -2.85788274 -18.14844704 172.051849365 -5.46781492
		 -17.054433823 170.65509033 -7.80011797 -15.88401604 169.50758362 -9.65006542 -14.17532825 168.55566406 -11.02261734
		 -12.011756897 167.64710999 -12.44188976 -8.98773956 166.68241882 -13.00054836273
		 -5.68279409 165.74299622 -13.20098686 -2.70561147 165.40385437 -13.46253204 0.053423796 165.51832581 -13.68561745
		 2.97448134 165.47673035 -13.40438843 5.71937132 165.73651123 -13.19979668 8.095313072 166.38011169 -13.23832321
		 10.22486019 167.30548096 -12.7807169 11.95167923 168.52549744 -11.68695736 13.5494709 169.79641724 -10.067606926
		 14.98271942 171.046768188 -8.13459682 16.36099625 172.35092163 -6.28701019 17.29969406 173.17019653 -4.26699734
		 17.82844353 173.33848572 -1.84211814 19.22963905 171.80969238 -2.30777788 18.48791504 171.63601685 -4.87466049
		 17.34863472 170.83166504 -6.73744345 15.83422661 169.57575989 -8.43129444 14.39471436 168.30041504 -10.34541416
		 12.65374756 167.07208252 -11.94235897 10.91800404 165.86268616 -12.85622406 8.68011665 164.65534973 -13.30791664
		 6.36756372 163.79502869 -13.68969822 3.35387039 163.30815125 -14.2083807 -0.053490069 162.98275757 -14.49975109
		 -2.70655084 163.10176086 -14.21245861 -5.80012465 163.56887817 -13.67528629 -9.30410194 164.80464172 -13.1873436
		 -11.98289776 165.6950531 -12.50056362 -14.46082878 166.99336243 -10.91387939 -15.97503662 167.87626648 -9.59143543
		 -17.44552612 169.10050964 -7.95449209 -18.89961815 170.22006226 -5.44641829 -19.69249344 170.60960388 -3.029614449
		 -19.97117805 170.72874451 -0.80053693 -19.34839439 170.2979126 1.72534621 0.2258351 166.086273193 15.33122826
		 2.79442143 166.57061768 14.60313606 5.25815153 167.68113708 13.046782494 7.65601301 169.19114685 11.28759384
		 9.61879921 170.72264099 9.18962574 11.42878723 172.64833069 6.45812607 12.37154102 173.88961792 4.56846142
		 13.12304306 174.92172241 2.24933648 13.35786533 175.33062744 0.018283637 13.1925106 175.2434845 -2.013376474
		 12.71222687 174.86418152 -3.95514703 11.75532913 174.16871643 -5.9810915 10.52351665 173.4105835 -8.14888763
		 9.20561504 172.82643127 -9.8874836 7.66817522 172.30810547 -10.94775963 5.93465233 171.92778015 -11.42259407
		 3.94021821 171.6960144 -11.89372253 1.72653437 171.56739807 -12.60796833 -0.47187778 171.53781128 -12.86873531
		 -2.47263622 171.53321838 -12.40064812 -4.65577698 171.73146057 -11.73084641 -6.83350182 172.11695862 -11.059329033
		 -8.711236 172.47207642 -10.2127552 -10.57842445 172.74731445 -8.99936485 -12.14628124 173.1789093 -7.37336636
		 -13.2814045 173.98448181 -5.52982521 -13.92483044 174.84700012 -3.58925176 -14.19770432 175.4586792 -1.67073643
		 -14.15429878 175.76130676 0.12288713 -13.70191669 175.50927734 1.93292773 -12.82820702 174.44761658 3.84903479
		 -11.54025269 172.46006775 5.96230698 -10.056106567 170.89056396 8.030460358 -8.53685379 169.64770508 10.036813736
		 -6.69416523 168.2688446 11.8307991 -4.49053431 167.050033569 13.33154488 -2.25323367 166.34809875 14.66701221
		 0.13462725 161.30400085 18.13400269 -2.63282514 161.70439148 17.60403442 -5.32143927 162.76243591 16.24320793
		 -8.18100739 164.8266449 14.35826397 -10.42558479 166.9564209 11.88183689 -11.89493942 168.50805664 9.20145321
		 -13.44167805 170.26118469 6.6565423 -15.03706646 172.800354 4.21447563 -16.10336494 174.20133972 1.95884585
		 -16.46365356 174.47943115 -0.19162099 -16.4766674 173.99111938 -2.35610628 -16.3443222 173.099533081 -4.6944766
		 -15.7061615 171.99015808 -6.86588335 -14.73313046 170.9834137 -8.81821251 -12.96439075 170.23226929 -10.072393417
		 -10.69567585 169.6446228 -11.094511986 -7.96102381 168.98696899 -11.73314381 -5.079182625 168.25506592 -12.02700901
		 -2.52818203 167.9165802 -12.54547405 -0.040614538 168.053634644 -12.86652279 2.52315903 168.1763916 -12.6517458
		 5.0098214149 168.38298035 -12.32925129 7.23782921 168.83714294 -12.27000332 9.15237617 169.51228333 -11.74718952
		 10.77045059 170.36756897 -10.53104305 12.17651463 171.33518982 -8.85008049 13.53859138 172.49630737 -6.87230492
		 14.68445206 173.45149231 -4.98210955 15.49620342 174.2210083 -3.15009785 15.95847893 174.56861877 -0.97382373;
	setAttr ".vt[498:663]" 15.96466923 174.34220886 1.77870667 14.96889973 172.94389343 4.54148483
		 13.79011154 171.37280273 6.51966143 11.84494686 168.78529358 10.02088356 9.49153996 166.3551178 13.014761925
		 6.06882143 163.22033691 15.30004692 3.022321939 161.68292236 17.21669579 -8.060199738 173.12693787 2.085816145
		 -8.61870575 173.57884216 1.022146463 -8.8991909 173.83982849 -0.034788255 -8.98500633 173.93092346 -1.063369989
		 -8.86375999 173.98762512 -2.25705719 -8.33802509 174.10554504 -3.49065852 -7.78766203 174.19467163 -4.56292248
		 -6.95811749 174.25479126 -5.72210455 -5.7754631 174.092208862 -6.82311678 -4.69114637 173.95176697 -7.42434931
		 -3.31777763 173.89620972 -7.74112844 -1.82426083 173.81809998 -7.80301237 -0.33254391 173.70812988 -7.9846921
		 1.12909114 173.63374329 -7.9629693 2.39832687 173.66557312 -7.90398932 3.80302835 173.82965088 -7.81517172
		 4.94259882 174.01763916 -7.36437273 6.017407417 174.18093872 -6.55088854 6.93526459 174.22077942 -5.55214071
		 7.82579374 174.12564087 -4.04240799 8.40182972 174.1287384 -2.60154414 8.44344521 174.095870972 -1.18534124
		 8.16051579 174.078430176 0.30879584 7.66792488 173.81396484 1.72123766 6.93505669 173.33848572 3.10655856
		 6.16609669 172.88511658 4.19825888 4.97306728 172.10932922 5.65644646 3.96616387 171.52531433 6.65299368
		 2.83000231 171.063949585 7.52476311 2.92559099 170.27638245 7.70335388 4.17930508 170.76777649 6.7798171
		 3.41546774 167.80270386 8.42989349 5.12952042 168.73814392 7.28653431 5.26650381 171.41764832 5.62396955
		 6.40170193 172.23500061 4.17223406 7.26234818 172.73805237 3.056282043 8.099980354 173.27844238 1.61417985
		 8.58089066 173.55931091 0.25974193 8.76626492 173.6178894 -1.25901961 8.54455757 173.57333374 -2.77568769
		 7.94609118 173.61883545 -4.22974062 7.071411133 173.63491821 -5.72342682 6.16004086 173.58843994 -6.72571278
		 5.13146305 173.37071228 -7.58324718 3.96013761 173.12962341 -8.11327076 2.47113752 173.023529053 -8.25004959
		 1.11653423 173.022125244 -8.38610172 -0.35611978 173.092315674 -8.4146328 -1.88166153 173.15113831 -8.20073032
		 -3.42392445 173.26948547 -8.0016918182 -4.80796671 173.35049438 -7.66231012 -5.93059492 173.4989624 -7.029390335
		 -7.1566143 173.57574463 -5.91059494 -7.92350292 173.58546448 -4.78812551 -8.51217079 173.51483154 -3.60458755
		 -8.97393322 173.43600464 -2.41217113 -9.26712799 173.38955688 -1.26588058 -9.44561863 173.34863281 -0.13159023
		 -9.27048969 173.072387695 1.032491684 -8.62946224 172.4342804 2.22433162 -9.5241251 171.4278717 2.26188731
		 -10.037115097 172.167099 1.038762212 -10.29120445 172.57061768 -0.12931633 -10.26173401 172.74264526 -1.25425076
		 -9.91148663 172.61798096 -2.42758346 -9.26422882 172.45373535 -3.6877439 -8.64562702 172.45678711 -5.17421913
		 -7.8385973 172.4552002 -6.66698837 -6.592484 172.39108276 -7.7505579 -5.21175957 172.31202698 -8.35490036
		 -3.72682285 172.34765625 -8.58379745 -2.057492256 172.3755188 -8.77745438 -0.48000968 172.31242371 -9.059465408
		 1.15762162 172.1918335 -9.075285912 2.63998103 172.15687561 -8.86655903 4.29862118 172.26594543 -8.59630394
		 5.67292547 172.46784973 -8.029486656 6.6942215 172.65843201 -7.19903994 7.61496544 172.7315979 -6.19924593
		 6.69427872 169.89181519 5.83967113 8.013061523 171.20281982 3.98953986 8.67859459 171.87078857 2.78916788
		 9.067915916 172.50975037 1.49587417 9.25178432 172.96903992 0.1406851 9.31303787 172.96734619 -1.38456297
		 9.042667389 172.85707092 -2.9367559 8.47095776 172.79997253 -4.5690546 6.28349686 163.13357544 -13.11682606
		 8.51974201 164.023895264 -12.61994457 10.75646305 165.11561584 -12.05462265 12.54620266 166.31617737 -11.17593956
		 3.3017118 162.57588196 -13.8655405 0.075727075 162.29586792 -14.21789074 -2.52577209 162.47480774 -13.69789028
		 -5.65916824 163.016677856 -13.05939579 -9.049595833 164.23603821 -12.50423145 -11.62693405 165.16494751 -11.60136032
		 -13.97805977 166.37980652 -9.83590317 -15.46435165 167.39169312 -8.56237411 -17.010530472 168.63458252 -7.06040287
		 -18.36059952 169.77148438 -4.64500332 -19.035284042 170.16894531 -2.40016389 -19.26453972 170.24935913 -0.69102341
		 -18.74953651 169.78863525 1.36890841 -17.49544334 168.20191956 3.74333811 -16.36792374 166.8899231 5.41196346
		 -14.75084209 164.77799988 8.47816467 -13.44910526 162.53515625 11.85033894 -10.53066349 158.61393738 15.037323952
		 -7.45872498 155.056091309 18.0055618286 -3.96208477 152.80018616 19.37709045 -0.052815869 151.42001343 19.61124992
		 3.64578557 152.12078857 19.29006767 15.058548927 165.084960938 8.71820831 4.2596941 168.28938293 7.890378
		 3.5512116 170.53083801 7.281569 3.37289429 171.27078247 7.15307617 3.37476468 171.91181946 7.51804543
		 3.76870108 171.35391235 8.15414143 4.34487772 170.88923645 8.97392273 4.91877651 170.93586731 10.11039734
		 5.54109478 170.31848145 11.089011192 6.11831999 169.58712769 11.99379158 6.36676407 168.38179016 12.24847698
		 6.89839268 167.25956726 12.92194748 7.13642597 166.27111816 13.38957882 7.7867012 164.74125671 14.29447365
		 8.50941181 163.11581421 15.42114067 9.29896545 161.014343262 16.38063049 10.69547749 157.87333679 16.58041763
		 5.94506168 169.28356934 6.59769058 4.73984194 171.082733154 6.21217585 4.48750973 171.81719971 6.15379429
		 4.55341339 172.44737244 6.64386129 5.15833807 171.90640259 7.11858892 5.94829702 171.66549683 7.81558466
		 6.76205015 171.86650085 8.73414326 7.60986757 171.5164032 9.53293514 8.16819382 170.80447388 10.0079259872
		 8.6864481 169.99433899 10.26498699 9.37239075 169.2071991 10.57046986 9.97379398 168.69714355 10.81420994
		 10.78619003 167.70108032 11.58326149 11.52706337 166.46199036 11.93121147 13.015681267 165.55355835 12.83081913
		 14.55711269 163.20613098 12.15557766 7.35699701 170.52505493 4.97420168 5.84445333 171.75550842 4.95160866
		 5.55176306 172.45544434 4.99169445 5.69678497 173.073013306 5.44203138 6.39193201 172.65811157 5.80444765
		 7.2014637 172.61058044 6.27228355 8.27167606 172.92974854 6.95688152 9.21691608 172.78204346 7.5417223
		 9.75408459 172.114151 7.70081997 10.48346424 171.61230469 7.90708065 11.18425465 170.97026062 7.80963898
		 11.84454727 170.62193298 8.041957855 12.74065304 169.95303345 8.37904167;
	setAttr ".vt[664:829]" 13.42019939 169.062362671 8.33479977 15.015547752 168.28894043 8.29483223
		 16.60559082 166.79151917 7.60757875 2.55043745 167.35490417 8.90562248 2.17957544 170.033309937 8.063247681
		 2.070796251 170.87916565 7.88802242 2.060619831 171.43395996 8.013479233 2.22889519 171.010192871 8.80120373
		 2.53866768 170.2605896 9.69569588 2.95002627 170.19215393 11.015446663 3.41414738 169.45144653 12.23259926
		 3.9269917 168.64561462 13.47408485 4.01002121 167.091705322 13.85822105 4.22591972 165.44802856 14.7444706
		 4.15940475 164.045822144 15.29200649 4.47211075 162.23757935 16.23881721 4.97774744 160.54870605 17.89844894
		 5.29612446 157.93351746 18.38560295 6.34500456 154.20428467 19.52648926 0.8405602 166.90368652 9.4875946
		 0.70153314 169.73526001 8.36876297 0.65146822 170.69024658 8.13903904 0.67632961 171.19612122 8.21352768
		 0.70053262 170.83735657 9.065217972 0.78657264 169.891922 9.99362755 0.99879742 169.79649353 11.45128155
		 1.21612084 168.98405457 12.92296982 1.51564717 168.15901184 14.52940845 1.56999826 166.35522461 15.17103481
		 1.53785932 164.32618713 16.06334877 1.49838936 162.77552795 16.39160728 1.58809876 161.42727661 17.82429314
		 1.71429026 159.66287231 19.22051048 1.72448266 156.78250122 19.46863556 1.96286464 152.2144165 20.53743744
		 1.80360699 151.46112061 19.54312134 -0.84679961 166.72857666 9.50017357 -0.74676108 169.71014404 8.24150753
		 -0.74281567 170.69212341 7.99582434 -0.69883281 171.22369385 8.11396503 -0.7922135 170.85798645 8.96741295
		 -0.87278068 169.90292358 9.80729008 -0.92246068 169.74916077 11.24660873 -1.019461274 168.90386963 12.93030071
		 -1.14481771 168.072402954 14.55014038 -1.20381224 166.25738525 15.14284229 -1.30015564 164.34695435 15.9655447
		 -1.21493804 162.60620117 16.18985748 -1.30869663 161.44529724 17.9679184 -1.51584899 159.54804993 19.091287613
		 -1.7909013 156.82122803 19.46375084 -2.23162889 152.64770508 20.61248589 -2.31582546 152.050598145 19.65743637
		 -2.55914235 166.71054077 9.047142029 -2.1844449 169.78378296 7.88786888 -1.99400377 170.7756958 7.65504503
		 -1.91290414 171.30477905 7.78106546 -2.10616064 171.096817017 8.61903286 -2.31112528 170.24586487 9.36394024
		 -2.53864527 170.00044250488 10.65138817 -2.93341064 169.26245117 12.21093464 -3.36816692 168.32736206 13.60371017
		 -3.38728404 166.67958069 14.0060338974 -3.61541963 165.099121094 14.83784771 -3.49579906 163.38995361 15.2062645
		 -3.95865154 162.1448822 16.99149704 -4.36828804 160.15887451 18.0084266663 -4.79845619 157.55245972 18.6559639
		 -5.7221303 154.31776428 19.80641747 -5.86192083 153.89756775 18.83578491 -5.90138865 168.38258362 6.71615982
		 -4.97931337 170.40449524 6.23685217 -4.56682587 171.24775696 6.21285439 -4.44042158 171.64981079 6.35870743
		 -4.69643021 171.88414001 6.97396898 -5.10464096 171.3019104 7.54683495 -5.66001844 171.26217651 8.48412132
		 -6.55532837 170.87709045 9.69308758 -7.25297403 170.08404541 10.63634872 -7.62299156 168.97685242 10.99322033
		 -8.16271687 167.94172668 11.56779957 -8.35035038 166.81333923 11.93759823 -9.35645199 165.95565796 13.20345116
		 -9.9541769 164.54121399 13.59414864 -11.22045898 162.35310364 14.58351517 -12.42745113 160.43687439 14.74636364
		 -12.053016663 160.59584045 13.56607342 -4.26515198 167.36199951 8.08084774 -3.6242559 170.10784912 7.21132326
		 -3.38697624 170.97171021 7.042208672 -3.27495122 171.42897034 7.15756416 -3.51568174 171.52049255 7.90064764
		 -3.83477497 170.80050659 8.56148052 -4.24022007 170.59420776 9.64319324 -4.89566278 169.96792603 11.035407066
		 -5.51977682 169.12416077 12.17737389 -5.70785952 167.70977783 12.50027466 -6.12097359 166.43035889 13.26888943
		 -6.12447548 164.9798584 13.64698124 -6.80039454 163.73805237 15.31692314 -7.29382515 161.68080139 16.037237167
		 -8.013068199 159.12861633 16.89526749 -9.39732456 156.7421875 17.70071411 -9.13402653 156.82202148 16.47581673
		 16.14364815 166.48466492 6.78393221 17.2507515 167.82385254 4.83339167 18.28464127 169.19367981 3.10772657
		 19.090759277 170.72998047 0.48132265 19.024187088 170.95455933 -2.33985019 18.36543655 170.75039673 -4.4678669
		 17.25206566 170.089660645 -6.18912601 15.72282505 168.85656738 -7.74956274 14.25173569 167.59983826 -9.71524143
		 13.99302387 162.99501038 11.37382507 12.27389526 160.75862122 13.6134119 9.96131229 157.93547058 15.63700676
		 8.087985992 155.53968811 17.44496155 6.067809105 153.63513184 18.67713165 10.17614079 163.27409363 12.12803555
		 8.4016304 160.95426941 13.94003201 6.51858473 158.9783783 15.39594364 4.76027346 157.85096741 16.55631065
		 3.034039021 157.22891235 17.28474045 1.51049638 156.98323059 17.60732269 0.0088384412 156.81112671 17.76726913
		 -1.63408136 156.697052 17.77111435 -3.12055802 156.92320251 17.50981903 -4.55188894 157.15672302 17.10811806
		 -6.04291153 158.070709229 16.10152817 -7.57697964 159.45870972 14.7216835 -9.065152168 161.039581299 13.34940243
		 -10.44771004 162.44906616 12.0012588501 -11.65509319 163.90516663 10.19495106 -12.81962967 165.46681213 7.57955503
		 -14.22257137 167.033370972 5.025404453 11.51968956 164.90930176 10.10192204 12.66927814 166.1272583 7.95714521
		 13.94345951 167.16308594 6.087961197 14.85915852 168.54914856 4.2398572 15.7359581 170.097198486 2.55711508
		 16.48496246 171.54241943 0.52727658 16.79939461 171.81106567 -1.55889511 16.61295891 171.48791504 -3.38550663
		 15.88924789 170.63290405 -4.9751296 14.66149521 169.63801575 -6.18693304 13.0083847046 168.26725769 -8.21490383
		 11.41503429 167.14691162 -9.87362671 9.82324028 166.12016296 -10.90684509 7.83327293 165.35842896 -11.42958641
		 5.78752899 164.55439758 -11.87691784 3.0035045147 164.75779724 -12.22948265 0.14202791 165.21611023 -12.44614792
		 -2.35039043 165.065353394 -12.32468605 -5.11613464 165.46842957 -11.83457947 -8.17686176 166.21044922 -11.50673008
		 -11.041042328 166.9372406 -10.94466972 -12.96461296 167.75419617 -9.33629608 -14.4187851 168.61390686 -7.9610734
		 -15.62244797 169.69406128 -6.32368517 -16.66779709 170.9624939 -4.37673712 -17.086761475 171.86741638 -2.28311515
		 -17.067436218 171.98684692 -0.34323266 -16.44312096 170.82940674 1.43257892 -15.40854549 168.69946289 3.17876792
		 -9.14079571 169.16950989 -9.32618237 -10.92491531 169.53991699 -8.17098713;
	setAttr ".vt[830:919]" -6.92541552 168.71047974 -10.026197433 -4.54316664 168.22557068 -10.42120647
		 -2.28236198 167.98719788 -10.93367863 -0.030775784 168.010391235 -11.17269802 2.3783915 167.82832336 -10.97136402
		 4.73720169 167.73686218 -10.52956867 6.62871408 168.09942627 -10.069932938 8.18908215 168.56021118 -9.3354454
		 9.51626873 169.099136353 -8.19582176 10.77491856 169.72111511 -6.77980042 12.00502491 170.53866577 -5.18512726
		 13.017489433 171.38017273 -3.84086657 13.6958046 172.19380188 -2.49431086 13.92783451 172.68492126 -0.89804989
		 13.69397736 172.35050964 0.96677059 13.084358215 171.24058533 2.65682507 12.29964447 169.94244385 4.16481924
		 11.42923641 168.78695679 5.72606945 10.44886017 167.85601807 7.35817766 9.41455078 166.91395569 8.97315121
		 8.23962402 165.75964355 10.42856026 6.88862371 164.33258057 11.74544144 5.39842939 162.89892578 12.83972168
		 3.90566349 161.92376709 13.68622875 2.49173808 161.40002441 14.28340816 1.24421072 160.94332886 14.83993435
		 -0.0026098003 160.7545929 15.066940308 -1.28828752 160.58766174 15.15479088 -2.51767921 160.60847473 14.95164871
		 -3.74201345 160.83483887 14.50648403 -5.068448544 161.50152588 13.69780636 -6.43660355 162.63166809 12.60604095
		 -7.72686338 163.84898376 11.4157505 -8.83071136 164.95349121 10.083963394 -9.90563107 165.95791626 8.49037838
		 -11.028105736 167.046218872 6.50667953 -12.22160244 168.30224609 4.48997784 -13.32841682 170.0546875 2.7915926
		 -14.11601925 172.077941895 1.36821377 -14.52253151 173.13635254 -0.14664309 -14.62121105 172.78430176 -1.90675652
		 -14.29865837 171.84005737 -3.65149784 -13.51333237 170.83773804 -5.33937645 -12.39179993 170.058410645 -6.87539291
		 -9.34578228 168.4223938 5.51629066 -10.41420937 169.5163269 3.97537541 -8.3318243 167.6098175 7.012265682
		 -6.43346167 166.14395142 9.44894695 -7.3963604 166.88052368 8.34325695 -4.29726982 164.56532288 11.17152786
		 -5.39514971 165.33810425 10.38490582 -2.1129632 163.86262512 11.98876286 -3.19734168 164.06048584 11.70884705
		 -0.00320446 163.87600708 12.15918446 -1.057296276 163.83380127 12.11779499 2.13809443 164.42411804 11.71647644
		 1.054071665 164.079788208 12.012911797 4.40281296 165.57342529 10.45507336 3.27762175 164.93106079 11.22005558
		 6.57748365 167.17390442 8.62161541 5.49854898 166.39515686 9.58485699 -11.36135387 170.9982605 2.59462333
		 -11.81248951 172.09828186 1.15613472 -12.10236359 172.6559906 -0.16582964 -12.17158127 172.75518799 -1.48501658
		 -11.7445097 172.17182922 -2.82888937 -10.94220257 171.5403595 -4.16664886 -9.98321247 171.20127869 -5.63430357
		 -8.92421055 171.076477051 -7.14647722 -7.54135704 170.94515991 -8.34928703 -5.94255877 170.72283936 -9.16936111
		 -4.1402235 170.52090454 -9.64121914 -2.30823612 170.55528259 -9.99714279 -0.53694791 170.4901123 -10.31921577
		 1.54813075 170.35183716 -10.31808472 3.67661047 170.30430603 -9.84101963 5.51959991 170.43817139 -9.30517197
		 6.91281128 170.67837524 -8.60136414 8.0083713531 170.91625977 -7.51260185 8.98638344 171.17808533 -6.10117769
		 8.46364212 168.7194519 6.40899849 7.57282877 167.94647217 7.56119537 10.011799812 170.39814758 3.8930943
		 9.26400089 169.50250244 5.16721344 10.64903259 171.29827881 2.55803204 11.04231739 172.0068054199 1.13346732
		 11.21418667 172.38432312 -0.31193388 11.16180801 172.4029541 -1.76831615 10.63648129 171.97276306 -3.13161469
		 9.85570145 171.52825928 -4.55458593;
	setAttr -s 1840 ".ed";
	setAttr ".ed[0:165]"  468 712 1 712 713 1 713 0 1 0 468 1 9 714 1 714 715 1
		 715 2 1 2 9 1 469 729 1 729 730 1 730 4 1 4 469 1 731 732 1 732 5 1 5 10 1 10 731 1
		 12 710 1 710 711 1 711 6 1 6 12 1 13 727 1 727 728 1 728 7 1 7 13 1 713 714 1 9 0 1
		 730 731 1 10 4 1 708 709 1 709 431 1 431 27 1 27 708 1 725 726 1 726 467 1 467 28 1
		 28 725 1 705 706 1 706 15 1 15 21 1 21 705 1 722 723 1 723 16 1 16 22 1 22 722 1
		 704 705 1 21 18 1 18 704 1 721 722 1 22 19 1 19 721 1 706 707 1 707 24 1 24 15 1
		 723 724 1 724 25 1 25 16 1 707 708 1 27 24 1 724 725 1 28 25 1 755 756 1 756 23 1
		 23 20 1 20 755 1 756 757 1 757 17 1 17 23 1 757 758 1 758 26 1 26 17 1 758 759 1
		 759 29 1 29 26 1 759 760 1 760 466 1 466 29 1 761 762 1 762 8 1 8 14 1 14 761 1 763 764 1
		 764 1 1 1 470 1 470 763 1 764 765 1 765 11 1 11 1 1 765 766 1 766 3 1 3 11 1 738 739 1
		 739 41 1 41 40 1 40 738 1 739 740 1 740 42 1 42 41 1 43 42 1 740 741 1 741 43 1 44 43 1
		 741 742 1 742 44 1 742 743 1 743 465 1 465 44 1 744 745 1 745 46 1 46 45 1 45 744 1
		 746 747 1 747 47 1 47 471 1 471 746 1 747 748 1 748 48 1 48 47 1 748 749 1 749 49 1
		 49 48 1 60 61 1 61 31 1 31 30 1 30 60 1 61 62 1 62 32 1 32 31 1 62 63 1 63 33 1 33 32 1
		 63 64 1 64 34 1 34 33 1 64 463 1 463 464 1 464 34 1 65 66 1 66 36 1 36 35 1 35 65 1
		 472 473 1 473 67 1 67 37 1 37 472 1 67 68 1 68 38 1 38 37 1 68 69 1 69 39 1 39 38 1
		 51 61 1 60 50 1 50 51 1 51 52 1 52 62 1 53 63 1 52 53 1 53 54 1 54 64 1 54 462 1
		 462 463 1 56 66 1 65 55 1 55 56 1 57 67 1 473 474 1;
	setAttr ".ed[166:331]" 474 57 1 58 68 1 57 58 1 59 69 1 58 59 1 71 70 1 70 84 1
		 84 85 1 85 71 1 85 86 1 86 72 1 72 71 1 73 735 1 735 736 1 736 87 1 87 73 1 74 752 1
		 752 753 1 753 88 1 88 74 1 75 718 1 718 719 1 719 89 1 89 75 1 701 702 1 702 90 1
		 90 76 1 76 701 1 78 77 1 77 70 1 71 78 1 79 78 1 72 79 1 734 735 1 73 80 1 80 734 1
		 81 751 1 751 752 1 74 81 1 717 718 1 75 82 1 82 717 1 83 700 1 700 701 1 76 83 1
		 84 91 1 91 92 1 92 85 1 92 93 1 93 86 1 736 737 1 737 94 1 94 87 1 753 754 1 754 95 1
		 95 88 1 719 720 1 720 96 1 96 89 1 702 703 1 703 97 1 97 90 1 91 50 1 60 92 1 30 93 1
		 737 738 1 40 94 1 754 755 1 20 95 1 720 721 1 19 96 1 703 704 1 18 97 1 697 698 1
		 698 98 1 98 99 1 99 697 1 100 696 1 696 697 1 99 100 1 695 696 1 100 504 1 504 695 1
		 693 694 1 694 101 1 101 102 1 102 693 1 691 692 1 692 432 1 432 103 1 103 691 1 690 691 1
		 103 104 1 104 690 1 689 690 1 104 105 1 105 689 1 105 106 1 106 688 1 688 689 1 687 688 1
		 106 107 1 107 687 1 108 686 1 686 687 1 107 108 1 109 685 1 685 686 1 108 109 1 110 684 1
		 684 685 1 109 110 1 111 683 1 683 684 1 110 111 1 670 671 1 671 112 1 112 113 1 113 670 1
		 622 623 1 623 114 1 114 115 1 115 622 1 638 639 1 639 116 1 116 117 1 117 638 1 654 655 1
		 655 118 1 118 119 1 119 654 1 118 120 1 120 121 1 121 119 1 120 122 1 122 123 1 123 121 1
		 122 124 1 124 125 1 125 123 1 124 126 1 126 127 1 127 125 1 126 128 1 128 129 1 129 127 1
		 128 130 1 130 131 1 131 129 1 130 132 1 132 133 1 133 131 1 132 134 1 134 135 1 135 133 1
		 134 136 1 136 137 1 137 135 1 139 137 1 136 138 1 138 139 1 138 140 1 140 141 1 141 139 1
		 140 142 1 142 143 1;
	setAttr ".ed[332:497]" 143 141 1 142 144 1 144 145 1 145 143 1 144 146 1 146 147 1
		 147 145 1 146 148 1 148 149 1 149 147 1 151 149 1 148 150 1 150 151 1 150 152 1 152 153 1
		 153 151 1 155 50 1 91 154 1 154 155 1 154 156 1 156 157 1 157 155 1 156 158 1 158 159 1
		 159 157 1 158 160 1 160 161 1 161 159 1 163 161 1 160 162 1 162 163 1 162 164 1 164 165 1
		 165 163 1 164 166 1 166 167 1 167 165 1 166 168 1 168 169 1 169 167 1 152 169 1 168 153 1
		 170 51 1 155 170 1 157 171 1 171 170 1 159 172 1 172 171 1 173 172 1 161 173 1 174 173 1
		 163 174 1 175 174 1 165 175 1 176 175 1 167 176 1 177 176 1 169 177 1 178 177 1 152 178 1
		 179 178 1 150 179 1 148 180 1 180 179 1 181 180 1 146 181 1 182 181 1 144 182 1 183 182 1
		 142 183 1 184 183 1 140 184 1 185 184 1 138 185 1 186 185 1 136 186 1 187 186 1 134 187 1
		 132 188 1 188 187 1 189 188 1 130 189 1 190 189 1 128 190 1 191 190 1 126 191 1 192 191 1
		 124 192 1 193 192 1 122 193 1 194 193 1 120 194 1 195 194 1 118 195 1 655 656 1 656 195 1
		 639 640 1 640 196 1 196 116 1 623 624 1 624 197 1 197 114 1 671 672 1 672 198 1 198 112 1
		 672 673 1 673 199 1 199 198 1 624 625 1 625 200 1 200 197 1 640 641 1 641 201 1 201 196 1
		 656 657 1 657 202 1 202 195 1 202 203 1 203 194 1 203 204 1 204 193 1 204 205 1 205 192 1
		 205 206 1 206 191 1 206 207 1 207 190 1 207 208 1 208 189 1 208 209 1 209 188 1 209 210 1
		 210 187 1 210 211 1 211 186 1 211 212 1 212 185 1 212 213 1 213 184 1 213 214 1 214 183 1
		 214 215 1 215 182 1 215 216 1 216 181 1 216 217 1 217 180 1 217 218 1 218 179 1 218 219 1
		 219 178 1 219 220 1 220 177 1 220 221 1 221 176 1 221 222 1 222 175 1 223 174 1 222 223 1
		 223 224 1 224 173 1 225 172 1 224 225 1 225 226 1 226 171 1 226 227 1;
	setAttr ".ed[498:663]" 227 170 1 227 52 1 228 53 1 227 228 1 229 228 1 226 229 1
		 230 229 1 225 230 1 231 230 1 224 231 1 232 231 1 223 232 1 233 232 1 222 233 1 234 233 1
		 221 234 1 235 234 1 220 235 1 236 235 1 219 236 1 237 236 1 218 237 1 238 237 1 217 238 1
		 239 238 1 216 239 1 240 239 1 215 240 1 241 240 1 214 241 1 242 241 1 213 242 1 243 242 1
		 212 243 1 244 243 1 211 244 1 245 244 1 210 245 1 246 245 1 209 246 1 247 246 1 208 247 1
		 248 247 1 207 248 1 249 248 1 206 249 1 250 249 1 205 250 1 251 250 1 204 251 1 252 251 1
		 203 252 1 253 252 1 202 253 1 657 658 1 658 253 1 641 642 1 642 254 1 254 201 1 625 626 1
		 626 255 1 255 200 1 673 674 1 674 256 1 256 199 1 626 627 1 627 258 1 258 255 1 642 643 1
		 643 259 1 259 254 1 658 659 1 659 260 1 260 253 1 260 261 1 261 252 1 261 262 1 262 251 1
		 262 263 1 263 250 1 263 264 1 264 249 1 264 265 1 265 248 1 265 266 1 266 247 1 266 267 1
		 267 246 1 267 268 1 268 245 1 268 269 1 269 244 1 269 270 1 270 243 1 270 271 1 271 242 1
		 271 272 1 272 241 1 272 273 1 273 240 1 273 274 1 274 239 1 274 275 1 275 238 1 275 276 1
		 276 237 1 276 277 1 277 236 1 277 278 1 278 235 1 278 279 1 279 234 1 279 280 1 280 233 1
		 280 281 1 281 232 1 281 282 1 282 231 1 282 283 1 283 230 1 283 284 1 284 229 1 285 228 1
		 284 285 1 674 675 1 675 257 1 257 256 1 285 54 1 627 628 1 628 434 1 434 258 1 643 644 1
		 644 435 1 435 259 1 659 660 1 660 436 1 436 260 1 436 437 1 437 261 1 437 438 1 438 262 1
		 438 439 1 439 263 1 439 440 1 440 264 1 440 441 1 441 265 1 441 442 1 442 266 1 442 443 1
		 443 267 1 443 444 1 444 268 1 444 445 1 445 269 1 445 446 1 446 270 1 446 447 1 447 271 1
		 447 448 1 448 272 1 448 449 1 449 273 1 449 450 1 450 274 1 450 451 1;
	setAttr ".ed[664:829]" 451 275 1 451 452 1 452 276 1 452 453 1 453 277 1 453 454 1
		 454 278 1 454 455 1 455 279 1 455 456 1 456 280 1 456 457 1 457 281 1 457 458 1 458 282 1
		 458 459 1 459 283 1 459 460 1 460 284 1 460 461 1 461 285 1 675 676 1 676 433 1 433 257 1
		 461 462 1 677 678 1 678 315 1 315 286 1 286 677 1 629 630 1 630 316 1 316 287 1 287 629 1
		 679 680 1 680 317 1 317 503 1 503 679 1 680 681 1 681 318 1 318 317 1 681 682 1 682 319 1
		 319 318 1 631 632 1 632 320 1 320 502 1 502 631 1 632 633 1 633 321 1 321 320 1 633 634 1
		 634 322 1 322 321 1 645 646 1 646 323 1 323 288 1 288 645 1 661 662 1 662 324 1 324 289 1
		 289 661 1 290 289 1 324 325 1 325 290 1 325 326 1 326 291 1 291 290 1 647 648 1 648 327 1
		 327 501 1 501 647 1 663 664 1 664 328 1 328 500 1 500 663 1 328 329 1 329 499 1 499 500 1
		 329 330 1 330 498 1 498 499 1 648 649 1 649 331 1 331 327 1 664 665 1 665 332 1 332 328 1
		 332 333 1 333 329 1 333 334 1 334 330 1 649 650 1 650 335 1 335 331 1 665 666 1 666 336 1
		 336 332 1 336 337 1 337 333 1 337 338 1 338 334 1 339 56 1 55 314 1 314 339 1 340 57 1
		 474 475 1 475 340 1 340 341 1 341 58 1 342 59 1 341 342 1 326 343 1 343 292 1 292 291 1
		 293 292 1 343 344 1 344 293 1 344 345 1 345 294 1 294 293 1 345 346 1 346 295 1 295 294 1
		 346 347 1 347 296 1 296 295 1 347 348 1 348 297 1 297 296 1 348 349 1 349 298 1 298 297 1
		 299 298 1 349 350 1 350 299 1 350 351 1 351 300 1 300 299 1 301 300 1 351 352 1 352 301 1
		 302 301 1 352 353 1 353 302 1 353 354 1 354 303 1 303 302 1 354 355 1 355 304 1 304 303 1
		 355 356 1 356 305 1 305 304 1 356 357 1 357 306 1 306 305 1 357 358 1 358 307 1 307 306 1
		 358 359 1 359 308 1 308 307 1 359 360 1 360 309 1 309 308 1 360 361 1;
	setAttr ".ed[830:995]" 361 310 1 310 309 1 361 362 1 362 311 1 311 310 1 362 363 1
		 363 312 1 312 311 1 363 364 1 364 313 1 313 312 1 314 313 1 364 339 1 365 340 1 475 476 1
		 476 365 1 366 365 1 476 477 1 477 366 1 367 366 1 477 478 1 478 367 1 368 367 1 478 479 1
		 479 368 1 369 368 1 479 480 1 480 369 1 480 481 1 481 370 1 370 369 1 371 370 1 481 482 1
		 482 371 1 372 371 1 482 483 1 483 372 1 373 372 1 483 484 1 484 373 1 374 373 1 484 485 1
		 485 374 1 375 374 1 485 486 1 486 375 1 376 375 1 486 487 1 487 376 1 377 376 1 487 488 1
		 488 377 1 378 377 1 488 489 1 489 378 1 379 378 1 489 490 1 490 379 1 380 379 1 490 491 1
		 491 380 1 381 380 1 491 492 1 492 381 1 382 381 1 492 493 1 493 382 1 383 382 1 493 494 1
		 494 383 1 330 384 1 384 497 1 497 498 1 384 385 1 385 496 1 496 497 1 385 386 1 386 495 1
		 495 496 1 386 383 1 494 495 1 365 387 1 387 341 1 388 387 1 366 388 1 389 388 1 367 389 1
		 390 389 1 368 390 1 391 390 1 369 391 1 392 391 1 370 392 1 393 392 1 371 393 1 394 393 1
		 372 394 1 373 395 1 395 394 1 396 395 1 374 396 1 397 396 1 375 397 1 398 397 1 376 398 1
		 399 398 1 377 399 1 378 400 1 400 399 1 401 400 1 379 401 1 402 401 1 380 402 1 403 402 1
		 381 403 1 404 403 1 382 404 1 405 404 1 383 405 1 406 405 1 386 406 1 407 406 1 385 407 1
		 408 407 1 384 408 1 334 408 1 338 409 1 409 408 1 409 410 1 410 407 1 410 411 1 411 406 1
		 411 412 1 412 405 1 412 413 1 413 404 1 413 414 1 414 403 1 414 415 1 415 402 1 415 416 1
		 416 401 1 416 417 1 417 400 1 418 399 1 417 418 1 419 398 1 418 419 1 420 397 1 419 420 1
		 421 396 1 420 421 1 421 422 1 422 395 1 422 423 1 423 394 1 423 424 1 424 393 1 424 425 1
		 425 392 1 425 426 1 426 391 1 426 427 1 427 390 1 427 428 1 428 389 1;
	setAttr ".ed[996:1161]" 428 429 1 429 388 1 429 430 1 430 387 1 430 342 1 692 693 1
		 102 432 1 676 677 1 286 433 1 628 629 1 287 434 1 644 645 1 288 435 1 660 661 1 289 436 1
		 290 437 1 291 438 1 292 439 1 293 440 1 294 441 1 295 442 1 296 443 1 297 444 1 298 445 1
		 299 446 1 300 447 1 301 448 1 302 449 1 303 450 1 304 451 1 305 452 1 306 453 1 307 454 1
		 308 455 1 309 456 1 310 457 1 311 458 1 312 459 1 313 460 1 314 461 1 55 462 1 65 463 1
		 35 464 1 743 744 1 45 465 1 760 761 1 14 466 1 726 727 1 13 467 1 709 710 1 12 431 1
		 711 712 1 468 6 1 728 729 1 469 7 1 470 8 1 762 763 1 745 746 1 471 46 1 66 473 1
		 472 36 1 56 474 1 339 475 1 364 476 1 363 477 1 362 478 1 361 479 1 360 480 1 359 481 1
		 358 482 1 357 483 1 356 484 1 355 485 1 354 486 1 353 487 1 352 488 1 351 489 1 350 490 1
		 349 491 1 348 492 1 347 493 1 346 494 1 345 495 1 344 496 1 343 497 1 326 498 1 325 499 1
		 324 500 1 662 663 1 646 647 1 501 323 1 630 631 1 502 316 1 678 679 1 503 315 1 694 695 1
		 504 101 1 84 505 1 505 154 1 505 506 1 506 156 1 506 507 1 507 158 1 507 508 1 508 160 1
		 508 509 1 509 162 1 509 510 1 510 164 1 510 511 1 511 166 1 511 512 1 512 168 1 512 513 1
		 513 153 1 513 514 1 514 151 1 514 515 1 515 149 1 515 516 1 516 147 1 516 517 1 517 145 1
		 517 518 1 518 143 1 518 519 1 519 141 1 519 520 1 520 139 1 520 521 1 521 137 1 521 522 1
		 522 135 1 522 523 1 523 133 1 523 524 1 524 131 1 524 525 1 525 129 1 525 526 1 526 127 1
		 526 527 1 527 125 1 527 528 1 528 123 1 528 529 1 529 121 1 529 530 1 530 119 1 530 653 1
		 653 654 1 531 637 1 637 638 1 117 531 1 532 621 1 621 622 1 115 532 1 669 670 1 113 533 1
		 533 669 1 534 668 1 668 669 1 533 534 1 535 620 1 620 621 1 532 535 1;
	setAttr ".ed[1162:1327]" 536 667 1 667 668 1 534 536 1 537 619 1 619 620 1 535 537 1
		 538 636 1 636 637 1 531 538 1 539 652 1 652 653 1 530 539 1 540 539 1 529 540 1 541 540 1
		 528 541 1 542 541 1 527 542 1 543 542 1 526 543 1 544 543 1 525 544 1 545 544 1 524 545 1
		 546 545 1 523 546 1 547 546 1 522 547 1 548 547 1 521 548 1 549 548 1 520 549 1 550 549 1
		 519 550 1 551 550 1 518 551 1 552 551 1 517 552 1 553 552 1 516 553 1 554 553 1 515 554 1
		 555 554 1 514 555 1 556 555 1 513 556 1 557 556 1 512 557 1 558 557 1 511 558 1 559 558 1
		 510 559 1 560 559 1 509 560 1 561 560 1 508 561 1 562 561 1 507 562 1 506 563 1 563 562 1
		 564 563 1 505 564 1 70 564 1 77 565 1 565 564 1 565 566 1 566 563 1 566 567 1 567 562 1
		 567 568 1 568 561 1 568 569 1 569 560 1 569 570 1 570 559 1 570 571 1 571 558 1 571 572 1
		 572 557 1 572 573 1 573 556 1 573 574 1 574 555 1 574 575 1 575 554 1 575 576 1 576 553 1
		 576 577 1 577 552 1 577 578 1 578 551 1 578 579 1 579 550 1 579 580 1 580 549 1 580 581 1
		 581 548 1 581 582 1 582 547 1 582 583 1 583 546 1 584 635 1 635 636 1 538 584 1 585 651 1
		 651 652 1 539 585 1 586 585 1 540 586 1 587 586 1 541 587 1 588 587 1 542 588 1 589 588 1
		 543 589 1 590 589 1 544 590 1 591 590 1 545 591 1 583 591 1 593 592 1 592 417 1 416 593 1
		 594 593 1 415 594 1 595 594 1 414 595 1 592 596 1 596 418 1 596 597 1 597 419 1 597 598 1
		 598 420 1 598 599 1 599 421 1 599 600 1 600 422 1 600 601 1 601 423 1 601 602 1 602 424 1
		 602 603 1 603 425 1 603 604 1 604 426 1 604 605 1 605 427 1 605 606 1 606 428 1 606 607 1
		 607 429 1 607 608 1 608 430 1 608 609 1 609 342 1 609 610 1 610 59 1 610 611 1 611 69 1
		 611 612 1 612 39 1 749 750 1 750 613 1 613 49 1 766 767 1 767 614 1;
	setAttr ".ed[1328:1493]" 614 3 1 732 733 1 733 615 1 615 5 1 715 716 1 716 616 1
		 616 2 1 698 699 1 699 617 1 617 98 1 619 536 1 534 620 1 533 621 1 113 622 1 112 623 1
		 198 624 1 199 625 1 256 626 1 257 627 1 433 628 1 286 629 1 315 630 1 503 631 1 317 632 1
		 318 633 1 319 634 1 635 537 1 535 636 1 532 637 1 115 638 1 114 639 1 197 640 1 200 641 1
		 255 642 1 258 643 1 434 644 1 287 645 1 316 646 1 502 647 1 320 648 1 321 649 1 322 650 1
		 651 584 1 538 652 1 531 653 1 117 654 1 116 655 1 196 656 1 201 657 1 254 658 1 259 659 1
		 435 660 1 288 661 1 323 662 1 501 663 1 327 664 1 331 665 1 335 666 1 667 111 1 110 668 1
		 109 669 1 108 670 1 107 671 1 106 672 1 105 673 1 104 674 1 103 675 1 432 676 1 102 677 1
		 101 678 1 504 679 1 100 680 1 99 681 1 98 682 1 683 83 1 76 684 1 90 685 1 97 686 1
		 18 687 1 21 688 1 15 689 1 24 690 1 27 691 1 431 692 1 12 693 1 6 694 1 468 695 1
		 0 696 1 9 697 1 2 698 1 616 699 1 700 82 1 75 701 1 89 702 1 96 703 1 19 704 1 22 705 1
		 16 706 1 25 707 1 28 708 1 467 709 1 13 710 1 7 711 1 469 712 1 4 713 1 10 714 1
		 5 715 1 615 716 1 74 718 1 717 81 1 88 719 1 95 720 1 20 721 1 23 722 1 17 723 1
		 26 724 1 29 725 1 466 726 1 14 727 1 8 728 1 470 729 1 1 730 1 11 731 1 3 732 1 614 733 1
		 72 735 1 734 79 1 86 736 1 93 737 1 30 738 1 31 739 1 32 740 1 33 741 1 34 742 1
		 464 743 1 35 744 1 36 745 1 472 746 1 37 747 1 38 748 1 39 749 1 612 750 1 751 80 1
		 73 752 1 87 753 1 94 754 1 40 755 1 41 756 1 42 757 1 43 758 1 44 759 1 465 760 1
		 45 761 1 46 762 1 471 763 1 47 764 1 48 765 1 49 766 1 613 767 1 618 768 1 768 666 1
		 335 618 1 768 769 1 769 336 1 769 770 1 770 337 1;
	setAttr ".ed[1494:1659]" 770 771 1 771 338 1 771 772 1 772 409 1 772 773 1 773 410 1
		 773 774 1 774 411 1 774 775 1 775 412 1 775 776 1 776 413 1 776 595 1 777 618 1 650 777 1
		 322 778 1 778 777 1 634 779 1 779 778 1 780 779 1 319 780 1 781 780 1 682 781 1 617 781 1
		 783 782 1 782 778 1 779 783 1 784 783 1 780 784 1 781 785 1 785 784 1 617 786 1 786 785 1
		 699 787 1 787 786 1 616 788 1 788 787 1 716 789 1 789 788 1 615 790 1 790 789 1 733 791 1
		 791 790 1 614 792 1 792 791 1 767 793 1 793 792 1 613 794 1 794 793 1 795 794 1 750 795 1
		 796 795 1 612 796 1 797 796 1 611 797 1 798 797 1 610 798 1 782 799 1 799 777 1 799 800 1
		 800 618 1 801 768 1 800 801 1 802 769 1 801 802 1 803 770 1 802 803 1 804 771 1 803 804 1
		 805 772 1 804 805 1 805 806 1 806 773 1 807 774 1 806 807 1 808 775 1 807 808 1 808 809 1
		 809 776 1 809 810 1 810 595 1 810 811 1 811 594 1 811 812 1 812 593 1 812 813 1 813 592 1
		 813 814 1 814 596 1 814 815 1 815 597 1 815 816 1 816 598 1 816 817 1 817 599 1 817 818 1
		 818 600 1 818 819 1 819 601 1 819 820 1 820 602 1 820 821 1 821 603 1 821 822 1 822 604 1
		 822 823 1 823 605 1 824 606 1 823 824 1 825 607 1 824 825 1 826 608 1 825 826 1 827 609 1
		 826 827 1 827 798 1 819 828 1 828 829 1 829 820 1 818 830 1 830 828 1 817 831 1 831 830 1
		 816 832 1 832 831 1 815 833 1 833 832 1 814 834 1 834 833 1 813 835 1 835 834 1 812 836 1
		 836 835 1 811 837 1 837 836 1 810 838 1 838 837 1 809 839 1 839 838 1 808 840 1 840 839 1
		 807 841 1 841 840 1 806 842 1 842 841 1 805 843 1 843 842 1 804 844 1 844 843 1 803 845 1
		 845 844 1 802 846 1 846 845 1 801 847 1 847 846 1 800 848 1 848 847 1 799 849 1 849 848 1
		 782 850 1 850 849 1 783 851 1 851 850 1 784 852 1 852 851 1 785 853 1;
	setAttr ".ed[1660:1825]" 853 852 1 786 854 1 854 853 1 787 855 1 855 854 1 788 856 1
		 856 855 1 789 857 1 857 856 1 790 858 1 858 857 1 791 859 1 859 858 1 792 860 1 860 859 1
		 793 861 1 861 860 1 794 862 1 862 861 1 795 863 1 863 862 1 796 864 1 864 863 1 797 865 1
		 865 864 1 798 866 1 866 865 1 827 867 1 867 866 1 826 868 1 868 867 1 825 869 1 869 868 1
		 824 870 1 870 869 1 823 871 1 871 870 1 822 872 1 872 871 1 821 873 1 873 872 1 829 873 1
		 78 874 1 874 875 1 875 77 1 79 876 1 876 874 1 80 877 1 877 878 1 878 734 1 81 879 1
		 879 880 1 880 751 1 82 881 1 881 882 1 882 717 1 83 883 1 883 884 1 884 700 1 111 885 1
		 885 886 1 886 683 1 536 887 1 887 888 1 888 667 1 537 889 1 889 890 1 890 619 1 875 891 1
		 891 565 1 891 892 1 892 566 1 892 893 1 893 567 1 893 894 1 894 568 1 894 895 1 895 569 1
		 895 896 1 896 570 1 896 897 1 897 571 1 897 898 1 898 572 1 898 899 1 899 573 1 899 900 1
		 900 574 1 900 901 1 901 575 1 901 902 1 902 576 1 902 903 1 903 577 1 903 904 1 904 578 1
		 904 905 1 905 579 1 905 906 1 906 580 1 906 907 1 907 581 1 907 908 1 908 582 1 908 909 1
		 909 583 1 584 910 1 910 911 1 911 635 1 585 912 1 912 913 1 913 651 1 586 914 1 914 912 1
		 587 915 1 915 914 1 588 916 1 916 915 1 589 917 1 917 916 1 590 918 1 918 917 1 591 919 1
		 919 918 1 909 919 1 890 887 1 911 889 1 913 910 1 888 885 1 886 883 1 884 881 1 882 879 1
		 878 876 1 880 877 1 835 905 1 904 834 1 903 833 1 902 832 1 901 831 1 836 906 1 837 907 1
		 900 830 1 899 828 1 898 829 1 897 873 1 896 872 1 895 871 1 894 870 1 893 869 1 892 868 1
		 891 867 1 875 866 1 874 865 1 876 864 1 878 863 1 877 862 1 880 861 1 879 860 1 882 859 1
		 881 858 1 884 857 1 883 856 1 886 855 1 885 854 1 888 853 1 887 852 1;
	setAttr ".ed[1826:1839]" 890 851 1 889 850 1 911 849 1 910 848 1 913 847 1 912 846 1
		 914 845 1 915 844 1 916 843 1 917 842 1 838 908 1 839 909 1 840 919 1 841 918 1;
	setAttr -s 920 ".n";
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
	setAttr ".n[830:919]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20;
	setAttr -s 920 -ch 3680 ".fc";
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
		f 4 24 -5 25 -3
		mu 0 4 2 5 4 3
		f 4 26 -16 27 -11
		mu 0 4 10 12 15 11
		f 4 28 29 30 31
		mu 0 4 24 25 26 27
		f 4 32 33 34 35
		mu 0 4 28 29 30 31
		f 4 36 37 38 39
		mu 0 4 32 33 34 35
		f 4 40 41 42 43
		mu 0 4 36 37 38 39
		f 4 44 -40 45 46
		mu 0 4 40 32 35 41
		f 4 47 -44 48 49
		mu 0 4 42 36 39 43
		f 4 50 51 52 -38
		mu 0 4 33 44 45 34
		f 4 53 54 55 -42
		mu 0 4 37 46 47 38
		f 4 56 -32 57 -52
		mu 0 4 44 24 27 45
		f 4 58 -36 59 -55
		mu 0 4 46 28 31 47
		f 4 60 61 62 63
		mu 0 4 48 49 50 51
		f 4 64 65 66 -62
		mu 0 4 49 52 53 50
		f 4 -66 67 68 69
		mu 0 4 53 52 54 55
		f 4 -69 70 71 72
		mu 0 4 55 54 56 57
		f 4 73 74 75 -72
		mu 0 4 56 58 59 57
		f 4 76 77 78 79
		mu 0 4 60 61 62 63
		f 4 80 81 82 83
		mu 0 4 64 65 66 67
		f 4 84 85 86 -82
		mu 0 4 65 68 69 66
		f 4 87 88 89 -86
		mu 0 4 68 70 71 69
		f 4 90 91 92 93
		mu 0 4 72 73 74 75
		f 4 94 95 96 -92
		mu 0 4 73 76 77 74
		f 4 97 -96 98 99
		mu 0 4 78 77 76 79
		f 4 100 -100 101 102
		mu 0 4 80 78 79 81
		f 4 -103 103 104 105
		mu 0 4 80 81 82 83
		f 4 106 107 108 109
		mu 0 4 84 85 86 87
		f 4 110 111 112 113
		mu 0 4 88 89 90 91
		f 4 114 115 116 -112
		mu 0 4 89 92 93 90
		f 4 117 118 119 -116
		mu 0 4 92 94 95 93
		f 4 120 121 122 123
		mu 0 4 96 97 98 99
		f 4 -122 124 125 126
		mu 0 4 98 97 100 101
		f 4 127 128 129 -126
		mu 0 4 100 102 103 101
		f 4 -129 130 131 132
		mu 0 4 103 102 104 105
		f 4 -132 133 134 135
		mu 0 4 105 104 106 107
		f 4 136 137 138 139
		mu 0 4 108 109 110 111
		f 4 140 141 142 143
		mu 0 4 112 113 114 115
		f 4 144 145 146 -143
		mu 0 4 114 116 117 115
		f 4 147 148 149 -146
		mu 0 4 116 118 119 117
		f 4 150 -121 151 152
		mu 0 4 120 97 96 121
		f 4 -125 -151 153 154
		mu 0 4 100 97 120 122
		f 4 155 -128 -155 156
		mu 0 4 123 102 100 122
		f 4 -156 157 158 -131
		mu 0 4 102 123 124 104
		f 4 -159 159 160 -134
		mu 0 4 104 124 125 106
		f 4 161 -137 162 163
		mu 0 4 126 109 108 127
		f 4 164 -142 165 166
		mu 0 4 128 114 113 129
		f 4 167 -145 -165 168
		mu 0 4 130 116 114 128
		f 4 169 -148 -168 170
		mu 0 4 131 118 116 130
		f 4 171 172 173 174
		mu 0 4 132 133 134 135
		f 4 175 176 177 -175
		mu 0 4 135 136 137 132
		f 4 178 179 180 181
		mu 0 4 138 139 140 141
		f 4 182 183 184 185
		mu 0 4 142 143 144 145
		f 4 186 187 188 189
		mu 0 4 146 147 148 149
		f 4 190 191 192 193
		mu 0 4 150 151 152 153
		f 4 194 195 -172 196
		mu 0 4 154 155 133 132
		f 4 197 -197 -178 198
		mu 0 4 156 154 132 137
		f 4 199 -179 200 201
		mu 0 4 157 139 138 158
		f 4 202 203 -183 204
		mu 0 4 159 160 143 142
		f 4 205 -187 206 207
		mu 0 4 161 147 146 162
		f 4 208 209 -194 210
		mu 0 4 163 164 150 153
		f 4 -174 211 212 213
		mu 0 4 135 134 165 166
		f 4 214 215 -176 -214
		mu 0 4 166 167 136 135
		f 4 -181 216 217 218
		mu 0 4 141 140 168 169
		f 4 -185 219 220 221
		mu 0 4 145 144 170 171
		f 4 -189 222 223 224
		mu 0 4 149 148 172 173
		f 4 225 226 227 -192
		mu 0 4 151 174 175 152
		f 4 -213 228 -152 229
		mu 0 4 176 177 121 96
		f 4 -124 230 -215 -230
		mu 0 4 96 99 178 176
		f 4 -218 231 -94 232
		mu 0 4 179 180 72 75
		f 4 -221 233 -64 234
		mu 0 4 181 182 48 51
		f 4 -224 235 -50 236
		mu 0 4 183 184 42 43
		f 4 237 -47 238 -227
		mu 0 4 185 40 41 186
		f 4 239 240 241 242
		mu 0 4 187 188 189 190
		f 4 243 244 -243 245
		mu 0 4 191 192 187 190
		f 4 246 -244 247 248
		mu 0 4 193 192 191 194
		f 4 249 250 251 252
		mu 0 4 195 196 197 198
		f 4 253 254 255 256
		mu 0 4 199 200 201 202
		f 4 257 -257 258 259
		mu 0 4 203 199 202 204
		f 4 260 -260 261 262
		mu 0 4 205 203 204 206
		f 4 263 264 265 -263
		mu 0 4 206 207 208 205
		f 4 266 -265 267 268
		mu 0 4 209 208 207 210
		f 4 269 270 -269 271
		mu 0 4 211 212 209 210
		f 4 272 273 -270 274
		mu 0 4 213 214 215 216
		f 4 275 276 -273 277
		mu 0 4 217 218 214 213
		f 4 278 279 -276 280
		mu 0 4 219 220 218 217
		f 4 281 282 283 284
		mu 0 4 221 222 223 224
		f 4 285 286 287 288
		mu 0 4 225 226 227 228
		f 4 289 290 291 292
		mu 0 4 229 230 231 232
		f 4 293 294 295 296
		mu 0 4 233 234 235 236
		f 4 297 298 299 -296
		mu 0 4 235 237 238 236
		f 4 300 301 302 -299
		mu 0 4 237 239 240 238
		f 4 303 304 305 -302
		mu 0 4 239 241 242 240
		f 4 306 307 308 -305
		mu 0 4 241 243 244 242
		f 4 309 310 311 -308
		mu 0 4 243 245 246 244
		f 4 312 313 314 -311
		mu 0 4 245 247 248 246
		f 4 315 316 317 -314
		mu 0 4 247 249 250 248
		f 4 318 319 320 -317
		mu 0 4 249 251 252 250
		f 4 321 322 323 -320
		mu 0 4 251 253 254 252
		f 4 324 -323 325 326
		mu 0 4 255 254 253 256
		f 4 327 328 329 -327
		mu 0 4 256 257 258 255
		f 4 330 331 332 -329
		mu 0 4 257 259 260 258
		f 4 333 334 335 -332
		mu 0 4 259 261 262 260
		f 4 336 337 338 -335
		mu 0 4 263 264 265 266
		f 4 339 340 341 -338
		mu 0 4 264 267 268 265
		f 4 342 -341 343 344
		mu 0 4 269 268 267 270
		f 4 345 346 347 -345
		mu 0 4 270 271 272 269
		f 4 348 -229 349 350
		mu 0 4 273 121 177 274
		f 4 351 352 353 -351
		mu 0 4 274 275 276 273
		f 4 354 355 356 -353
		mu 0 4 275 277 278 276
		f 4 357 358 359 -356
		mu 0 4 277 279 280 278
		f 4 360 -359 361 362
		mu 0 4 281 280 279 282
		f 4 363 364 365 -363
		mu 0 4 282 283 284 281
		f 4 366 367 368 -365
		mu 0 4 283 285 286 284
		f 4 369 370 371 -368
		mu 0 4 285 287 288 286
		f 4 372 -371 373 -347
		mu 0 4 271 288 287 272
		f 4 374 -153 -349 375
		mu 0 4 289 120 121 273
		f 4 -354 376 377 -376
		mu 0 4 273 276 290 289
		f 4 -357 378 379 -377
		mu 0 4 276 278 291 290
		f 4 380 -379 -360 381
		mu 0 4 292 291 278 280
		f 4 382 -382 -361 383
		mu 0 4 293 292 280 281
		f 4 384 -384 -366 385
		mu 0 4 294 293 281 284
		f 4 386 -386 -369 387
		mu 0 4 295 294 284 286
		f 4 388 -388 -372 389
		mu 0 4 296 295 286 288
		f 4 390 -390 -373 391
		mu 0 4 297 296 288 271
		f 4 392 -392 -346 393
		mu 0 4 298 297 271 270
		f 4 -344 394 395 -394
		mu 0 4 270 267 299 298
		f 4 396 -395 -340 397
		mu 0 4 300 299 267 264
		f 4 398 -398 -337 399
		mu 0 4 301 300 264 263
		f 4 400 -400 -334 401
		mu 0 4 302 303 261 259
		f 4 402 -402 -331 403
		mu 0 4 304 302 259 257
		f 4 404 -404 -328 405
		mu 0 4 305 304 257 256
		f 4 406 -406 -326 407
		mu 0 4 306 305 256 253
		f 4 408 -408 -322 409
		mu 0 4 307 306 253 251
		f 4 -319 410 411 -410
		mu 0 4 251 249 308 307
		f 4 412 -411 -316 413
		mu 0 4 309 308 249 247
		f 4 414 -414 -313 415
		mu 0 4 310 309 247 245
		f 4 416 -416 -310 417
		mu 0 4 311 310 245 243
		f 4 418 -418 -307 419
		mu 0 4 312 311 243 241
		f 4 420 -420 -304 421
		mu 0 4 313 312 241 239
		f 4 422 -422 -301 423
		mu 0 4 314 313 239 237
		f 4 424 -424 -298 425
		mu 0 4 315 314 237 235
		f 4 426 427 -426 -295
		mu 0 4 234 316 315 235
		f 4 428 429 430 -291
		mu 0 4 230 317 318 231
		f 4 431 432 433 -287
		mu 0 4 226 319 320 227
		f 4 434 435 436 -283
		mu 0 4 222 321 322 223
		f 4 437 438 439 -436
		mu 0 4 321 323 324 322
		f 4 440 441 442 -433
		mu 0 4 319 325 326 320
		f 4 443 444 445 -430
		mu 0 4 317 327 328 318
		f 4 446 447 448 -428
		mu 0 4 316 329 330 315
		f 4 449 450 -425 -449
		mu 0 4 330 331 314 315
		f 4 451 452 -423 -451
		mu 0 4 331 332 313 314
		f 4 453 454 -421 -453
		mu 0 4 332 333 312 313
		f 4 455 456 -419 -455
		mu 0 4 333 334 311 312
		f 4 457 458 -417 -457
		mu 0 4 334 335 310 311
		f 4 459 460 -415 -459
		mu 0 4 335 336 309 310
		f 4 461 462 -413 -461
		mu 0 4 336 337 308 309
		f 4 463 464 -412 -463
		mu 0 4 337 338 307 308
		f 4 465 466 -409 -465
		mu 0 4 338 339 306 307
		f 4 467 468 -407 -467
		mu 0 4 339 340 305 306
		f 4 -405 -469 469 470
		mu 0 4 304 305 340 341
		f 4 471 472 -403 -471
		mu 0 4 341 342 302 304
		f 4 473 474 -401 -473
		mu 0 4 342 343 303 302
		f 4 475 476 -399 -475
		mu 0 4 344 345 300 301
		f 4 477 478 -397 -477
		mu 0 4 345 346 299 300
		f 4 479 480 -396 -479
		mu 0 4 346 347 298 299
		f 4 481 482 -393 -481
		mu 0 4 347 348 297 298
		f 4 483 484 -391 -483
		mu 0 4 348 349 296 297
		f 4 485 486 -389 -485
		mu 0 4 349 350 295 296
		f 4 487 488 -387 -487
		mu 0 4 350 351 294 295
		f 4 489 -385 -489 490
		mu 0 4 352 293 294 351
		f 4 491 492 -383 -490
		mu 0 4 352 353 292 293
		f 4 493 -381 -493 494
		mu 0 4 354 291 292 353
		f 4 495 496 -380 -494
		mu 0 4 354 355 290 291
		f 4 497 498 -378 -497
		mu 0 4 355 356 289 290
		f 4 -375 -499 499 -154
		mu 0 4 120 289 356 122
		f 4 500 -157 -500 501
		mu 0 4 357 123 122 356
		f 4 502 -502 -498 503
		mu 0 4 358 357 356 355
		f 4 504 -504 -496 505
		mu 0 4 359 358 355 354
		f 4 506 -506 -495 507
		mu 0 4 360 359 354 353
		f 4 508 -508 -492 509
		mu 0 4 361 360 353 352
		f 4 510 -510 -491 511
		mu 0 4 362 361 352 351
		f 4 512 -512 -488 513
		mu 0 4 363 362 351 350
		f 4 514 -514 -486 515
		mu 0 4 364 363 350 349
		f 4 516 -516 -484 517
		mu 0 4 365 364 349 348
		f 4 518 -518 -482 519
		mu 0 4 366 365 348 347
		f 4 520 -520 -480 521
		mu 0 4 367 366 347 346
		f 4 522 -522 -478 523
		mu 0 4 368 367 346 345
		f 4 524 -524 -476 525
		mu 0 4 369 368 345 344
		f 4 526 -526 -474 527
		mu 0 4 370 371 343 342
		f 4 528 -528 -472 529
		mu 0 4 372 370 342 341
		f 4 530 -530 -470 531
		mu 0 4 373 372 341 340
		f 4 532 -532 -468 533
		mu 0 4 374 373 340 339
		f 4 534 -534 -466 535
		mu 0 4 375 374 339 338
		f 4 536 -536 -464 537
		mu 0 4 376 375 338 337
		f 4 538 -538 -462 539
		mu 0 4 377 376 337 336
		f 4 540 -540 -460 541
		mu 0 4 378 377 336 335
		f 4 542 -542 -458 543
		mu 0 4 379 378 335 334
		f 4 544 -544 -456 545
		mu 0 4 380 379 334 333
		f 4 546 -546 -454 547
		mu 0 4 381 380 333 332
		f 4 548 -548 -452 549
		mu 0 4 382 381 332 331
		f 4 550 -550 -450 551
		mu 0 4 383 382 331 330
		f 4 552 553 -552 -448
		mu 0 4 329 384 383 330
		f 4 554 555 556 -445
		mu 0 4 327 385 386 328
		f 4 557 558 559 -442
		mu 0 4 325 387 388 326
		f 4 560 561 562 -439
		mu 0 4 323 389 390 324
		f 4 563 564 565 -559
		mu 0 4 387 391 392 388
		f 4 566 567 568 -556
		mu 0 4 385 393 394 386
		f 4 569 570 571 -554
		mu 0 4 384 395 396 383
		f 4 572 573 -551 -572
		mu 0 4 396 397 382 383
		f 4 574 575 -549 -574
		mu 0 4 397 398 381 382
		f 4 576 577 -547 -576
		mu 0 4 398 399 380 381
		f 4 578 579 -545 -578
		mu 0 4 399 400 379 380
		f 4 580 581 -543 -580
		mu 0 4 400 401 378 379
		f 4 582 583 -541 -582
		mu 0 4 401 402 377 378
		f 4 584 585 -539 -584
		mu 0 4 402 403 376 377
		f 4 586 587 -537 -586
		mu 0 4 403 404 375 376
		f 4 588 589 -535 -588
		mu 0 4 404 405 374 375
		f 4 590 591 -533 -590
		mu 0 4 405 406 373 374
		f 4 592 593 -531 -592
		mu 0 4 406 407 372 373
		f 4 594 595 -529 -594
		mu 0 4 407 408 370 372
		f 4 596 597 -527 -596
		mu 0 4 408 409 371 370
		f 4 598 599 -525 -598
		mu 0 4 410 411 368 369
		f 4 -523 -600 600 601
		mu 0 4 367 368 411 412
		f 4 602 603 -521 -602
		mu 0 4 412 413 366 367
		f 4 604 605 -519 -604
		mu 0 4 413 414 365 366
		f 4 606 607 -517 -606
		mu 0 4 414 415 364 365
		f 4 608 609 -515 -608
		mu 0 4 415 416 363 364
		f 4 610 611 -513 -610
		mu 0 4 416 417 362 363
		f 4 612 613 -511 -612
		mu 0 4 417 418 361 362
		f 4 614 615 -509 -614
		mu 0 4 418 419 360 361
		f 4 616 617 -507 -616
		mu 0 4 419 420 359 360
		f 4 618 619 -505 -618
		mu 0 4 420 421 358 359
		f 4 620 -503 -620 621
		mu 0 4 422 357 358 421
		f 4 -562 622 623 624
		mu 0 4 390 389 423 424
		f 4 -621 625 -158 -501
		mu 0 4 357 422 124 123
		f 4 626 627 628 -565
		mu 0 4 391 425 426 392
		f 4 -568 629 630 631
		mu 0 4 394 393 427 428
		f 4 632 633 634 -571
		mu 0 4 395 429 430 396
		f 4 635 636 -573 -635
		mu 0 4 430 431 397 396
		f 4 637 638 -575 -637
		mu 0 4 431 432 398 397
		f 4 639 640 -577 -639
		mu 0 4 432 433 399 398
		f 4 641 642 -579 -641
		mu 0 4 433 434 400 399
		f 4 643 644 -581 -643
		mu 0 4 434 435 401 400
		f 4 645 646 -583 -645
		mu 0 4 435 436 402 401
		f 4 647 648 -585 -647
		mu 0 4 436 437 403 402
		f 4 649 650 -587 -649
		mu 0 4 437 438 404 403
		f 4 651 652 -589 -651
		mu 0 4 438 439 405 404
		f 4 653 654 -591 -653
		mu 0 4 439 440 406 405
		f 4 655 656 -593 -655
		mu 0 4 440 441 407 406
		f 4 657 658 -595 -657
		mu 0 4 441 442 408 407
		f 4 659 660 -597 -659
		mu 0 4 442 443 409 408
		f 4 661 662 -599 -661
		mu 0 4 444 445 411 410
		f 4 663 664 -601 -663
		mu 0 4 445 446 412 411
		f 4 665 666 -603 -665
		mu 0 4 446 447 413 412
		f 4 667 668 -605 -667
		mu 0 4 447 448 414 413
		f 4 669 670 -607 -669
		mu 0 4 448 449 415 414
		f 4 671 672 -609 -671
		mu 0 4 449 450 416 415
		f 4 673 674 -611 -673
		mu 0 4 450 451 417 416
		f 4 675 676 -613 -675
		mu 0 4 451 452 418 417
		f 4 677 678 -615 -677
		mu 0 4 452 453 419 418
		f 4 679 680 -617 -679
		mu 0 4 453 454 420 419
		f 4 681 682 -619 -681
		mu 0 4 454 455 421 420
		f 4 683 684 -622 -683
		mu 0 4 455 456 422 421
		f 4 -624 685 686 687
		mu 0 4 424 423 457 458
		f 4 -685 688 -160 -626
		mu 0 4 422 456 125 124
		f 4 689 690 691 692
		mu 0 4 459 460 461 462
		f 4 693 694 695 696
		mu 0 4 463 464 465 466
		f 4 697 698 699 700
		mu 0 4 467 468 469 470
		f 4 701 702 703 -699
		mu 0 4 468 471 472 469
		f 4 704 705 706 -703
		mu 0 4 471 473 474 472
		f 4 707 708 709 710
		mu 0 4 475 476 477 478
		f 4 711 712 713 -709
		mu 0 4 476 479 480 477
		f 4 714 715 716 -713
		mu 0 4 479 481 482 480
		f 4 717 718 719 720
		mu 0 4 483 484 485 486
		f 4 721 722 723 724
		mu 0 4 487 488 489 490
		f 4 725 -724 726 727
		mu 0 4 491 490 489 492
		f 4 728 729 730 -728
		mu 0 4 492 493 494 491
		f 4 731 732 733 734
		mu 0 4 495 496 497 498
		f 4 735 736 737 738
		mu 0 4 499 500 501 502
		f 4 739 740 741 -738
		mu 0 4 501 503 504 502
		f 4 742 743 744 -741
		mu 0 4 503 505 506 504
		f 4 745 746 747 -733
		mu 0 4 496 507 508 497
		f 4 -737 748 749 750
		mu 0 4 501 500 509 510
		f 4 751 752 -740 -751
		mu 0 4 510 511 503 501
		f 4 753 754 -743 -753
		mu 0 4 511 512 505 503
		f 4 755 756 757 -747
		mu 0 4 507 513 514 508
		f 4 758 759 760 -750
		mu 0 4 509 515 516 510
		f 4 761 762 -752 -761
		mu 0 4 516 517 511 510
		f 4 763 764 -754 -763
		mu 0 4 517 518 512 511
		f 4 765 -164 766 767
		mu 0 4 519 126 127 520
		f 4 768 -167 769 770
		mu 0 4 521 128 129 522
		f 4 -769 771 772 -169
		mu 0 4 128 521 523 130
		f 4 773 -171 -773 774
		mu 0 4 524 131 130 523
		f 4 775 776 777 -730
		mu 0 4 493 525 526 494
		f 4 778 -777 779 780
		mu 0 4 527 526 525 528
		f 4 781 782 783 -781
		mu 0 4 528 529 530 527
		f 4 784 785 786 -783
		mu 0 4 529 531 532 530
		f 4 787 788 789 -786
		mu 0 4 531 533 534 532
		f 4 790 791 792 -789
		mu 0 4 533 535 536 534
		f 4 793 794 795 -792
		mu 0 4 535 537 538 536
		f 4 796 -795 797 798
		mu 0 4 539 538 537 540
		f 4 799 800 801 -799
		mu 0 4 540 541 542 539
		f 4 802 -801 803 804
		mu 0 4 543 542 541 544
		f 4 805 -805 806 807
		mu 0 4 545 543 544 546
		f 4 808 809 810 -808
		mu 0 4 547 548 549 550
		f 4 811 812 813 -810
		mu 0 4 548 551 552 549
		f 4 814 815 816 -813
		mu 0 4 551 553 554 552
		f 4 817 818 819 -816
		mu 0 4 553 555 556 554
		f 4 820 821 822 -819
		mu 0 4 555 557 558 556
		f 4 823 824 825 -822
		mu 0 4 557 559 560 558
		f 4 826 827 828 -825
		mu 0 4 559 561 562 560
		f 4 829 830 831 -828
		mu 0 4 561 563 564 562
		f 4 832 833 834 -831
		mu 0 4 563 565 566 564
		f 4 835 836 837 -834
		mu 0 4 565 567 568 566
		f 4 838 839 840 -837
		mu 0 4 567 569 570 568
		f 4 841 -840 842 -768
		mu 0 4 520 570 569 519
		f 4 843 -771 844 845
		mu 0 4 571 521 522 572
		f 4 846 -846 847 848
		mu 0 4 573 571 572 574
		f 4 849 -849 850 851
		mu 0 4 575 573 574 576
		f 4 852 -852 853 854
		mu 0 4 577 575 576 578
		f 4 855 -855 856 857
		mu 0 4 579 577 578 580
		f 4 858 859 860 -858
		mu 0 4 580 581 582 579
		f 4 861 -860 862 863
		mu 0 4 583 582 581 584
		f 4 864 -864 865 866
		mu 0 4 585 583 584 586
		f 4 867 -867 868 869
		mu 0 4 587 585 586 588
		f 4 870 -870 871 872
		mu 0 4 589 587 588 590
		f 4 873 -873 874 875
		mu 0 4 591 589 590 592
		f 4 876 -876 877 878
		mu 0 4 593 591 592 594
		f 4 879 -879 880 881
		mu 0 4 595 596 597 598
		f 4 882 -882 883 884
		mu 0 4 599 595 598 600
		f 4 885 -885 886 887
		mu 0 4 601 599 600 602
		f 4 888 -888 889 890
		mu 0 4 603 601 602 604
		f 4 891 -891 892 893
		mu 0 4 605 603 604 606
		f 4 894 -894 895 896
		mu 0 4 607 605 606 608
		f 4 897 -897 898 899
		mu 0 4 609 607 608 610
		f 4 900 901 902 -744
		mu 0 4 505 611 612 506
		f 4 903 904 905 -902
		mu 0 4 611 613 614 612
		f 4 906 907 908 -905
		mu 0 4 613 615 616 614
		f 4 909 -900 910 -908
		mu 0 4 615 609 610 616
		f 4 -844 911 912 -772
		mu 0 4 521 571 617 523
		f 4 913 -912 -847 914
		mu 0 4 618 617 571 573
		f 4 915 -915 -850 916
		mu 0 4 619 618 573 575
		f 4 917 -917 -853 918
		mu 0 4 620 619 575 577
		f 4 919 -919 -856 920
		mu 0 4 621 620 577 579
		f 4 921 -921 -861 922
		mu 0 4 622 621 579 582
		f 4 923 -923 -862 924
		mu 0 4 623 622 582 583
		f 4 925 -925 -865 926
		mu 0 4 624 623 583 585
		f 4 -868 927 928 -927
		mu 0 4 585 587 625 624
		f 4 929 -928 -871 930
		mu 0 4 626 625 587 589
		f 4 931 -931 -874 932
		mu 0 4 627 626 589 591
		f 4 933 -933 -877 934
		mu 0 4 628 627 591 593
		f 4 935 -935 -880 936
		mu 0 4 629 630 596 595
		f 4 -883 937 938 -937
		mu 0 4 595 599 631 629
		f 4 939 -938 -886 940
		mu 0 4 632 631 599 601
		f 4 941 -941 -889 942
		mu 0 4 633 632 601 603
		f 4 943 -943 -892 944
		mu 0 4 634 633 603 605
		f 4 945 -945 -895 946
		mu 0 4 635 634 605 607
		f 4 947 -947 -898 948
		mu 0 4 636 635 607 609
		f 4 949 -949 -910 950
		mu 0 4 637 636 609 615
		f 4 951 -951 -907 952
		mu 0 4 638 637 615 613
		f 4 953 -953 -904 954
		mu 0 4 639 638 613 611
		f 4 -901 -755 955 -955
		mu 0 4 611 505 512 639
		f 4 956 957 -956 -765
		mu 0 4 518 640 639 512
		f 4 958 959 -954 -958
		mu 0 4 640 641 638 639
		f 4 960 961 -952 -960
		mu 0 4 641 642 637 638
		f 4 962 963 -950 -962
		mu 0 4 642 643 636 637
		f 4 964 965 -948 -964
		mu 0 4 643 644 635 636
		f 4 966 967 -946 -966
		mu 0 4 644 645 634 635
		f 4 968 969 -944 -968
		mu 0 4 645 646 633 634
		f 4 970 971 -942 -970
		mu 0 4 646 647 632 633
		f 4 972 973 -940 -972
		mu 0 4 647 648 631 632
		f 4 974 -939 -974 975
		mu 0 4 649 629 631 648
		f 4 976 -936 -975 977
		mu 0 4 650 630 629 649
		f 4 978 -934 -977 979
		mu 0 4 651 627 628 652
		f 4 980 -932 -979 981
		mu 0 4 653 626 627 651
		f 4 982 983 -930 -981
		mu 0 4 653 654 625 626
		f 4 984 985 -929 -984
		mu 0 4 654 655 624 625
		f 4 986 987 -926 -986
		mu 0 4 655 656 623 624
		f 4 988 989 -924 -988
		mu 0 4 656 657 622 623
		f 4 -922 -990 990 991
		mu 0 4 621 622 657 658
		f 4 992 993 -920 -992
		mu 0 4 658 659 620 621
		f 4 994 995 -918 -994
		mu 0 4 659 660 619 620
		f 4 996 997 -916 -996
		mu 0 4 660 661 618 619
		f 4 998 999 -914 -998
		mu 0 4 661 662 617 618
		f 4 1000 -775 -913 -1000
		mu 0 4 662 524 523 617
		f 4 1001 -253 1002 -255
		mu 0 4 200 195 198 201
		f 4 -687 1003 -693 1004
		mu 0 4 458 457 459 462
		f 4 1005 -697 1006 -628
		mu 0 4 425 463 466 426
		f 4 -631 1007 -721 1008
		mu 0 4 428 427 483 486
		f 4 1009 -725 1010 -634
		mu 0 4 429 487 490 430
		f 4 -726 1011 -636 -1011
		mu 0 4 490 491 431 430
		f 4 -731 1012 -638 -1012
		mu 0 4 491 494 432 431
		f 4 -778 1013 -640 -1013
		mu 0 4 494 526 433 432
		f 4 -779 1014 -642 -1014
		mu 0 4 526 527 434 433
		f 4 -784 1015 -644 -1015
		mu 0 4 527 530 435 434
		f 4 -787 1016 -646 -1016
		mu 0 4 530 532 436 435
		f 4 -790 1017 -648 -1017
		mu 0 4 532 534 437 436
		f 4 -793 1018 -650 -1018
		mu 0 4 534 536 438 437
		f 4 1019 -652 -1019 -796
		mu 0 4 538 439 438 536
		f 4 -797 1020 -654 -1020
		mu 0 4 538 539 440 439
		f 4 -802 1021 -656 -1021
		mu 0 4 539 542 441 440
		f 4 1022 -658 -1022 -803
		mu 0 4 543 442 441 542
		f 4 -806 1023 -660 -1023
		mu 0 4 543 545 443 442
		f 4 1024 -662 -1024 -811
		mu 0 4 549 445 444 550
		f 4 -814 1025 -664 -1025
		mu 0 4 549 552 446 445
		f 4 1026 -666 -1026 -817
		mu 0 4 554 447 446 552
		f 4 1027 -668 -1027 -820
		mu 0 4 556 448 447 554
		f 4 -823 1028 -670 -1028
		mu 0 4 556 558 449 448
		f 4 1029 -672 -1029 -826
		mu 0 4 560 450 449 558
		f 4 1030 -674 -1030 -829
		mu 0 4 562 451 450 560
		f 4 1031 -676 -1031 -832
		mu 0 4 564 452 451 562
		f 4 1032 -678 -1032 -835
		mu 0 4 566 453 452 564
		f 4 1033 -680 -1033 -838
		mu 0 4 568 454 453 566
		f 4 1034 -682 -1034 -841
		mu 0 4 570 455 454 568
		f 4 1035 -684 -1035 -842
		mu 0 4 520 456 455 570
		f 4 -689 -1036 -767 1036
		mu 0 4 125 456 520 127
		f 4 -161 -1037 -163 1037
		mu 0 4 106 125 127 108
		f 4 -135 -1038 -140 1038
		mu 0 4 107 106 108 111
		f 4 -105 1039 -110 1040
		mu 0 4 83 82 84 87
		f 4 1041 -80 1042 -75
		mu 0 4 58 60 63 59
		f 4 1043 -21 1044 -34
		mu 0 4 29 21 20 30
		f 4 1045 -17 1046 -30
		mu 0 4 25 17 16 26
		f 4 -19 1047 -1 1048
		mu 0 4 19 18 1 0
		f 4 -23 1049 -9 1050
		mu 0 4 23 22 9 8
		f 4 1051 -78 1052 -84
		mu 0 4 67 62 61 64
		f 4 1053 -114 1054 -108
		mu 0 4 85 88 91 86
		f 4 1055 -141 1056 -138
		mu 0 4 109 113 112 110
		f 4 -166 -1056 -162 1057
		mu 0 4 129 113 109 126
		f 4 -770 -1058 -766 1058
		mu 0 4 522 129 126 519
		f 4 -845 -1059 -843 1059
		mu 0 4 572 522 519 569
		f 4 -848 -1060 -839 1060
		mu 0 4 574 572 569 567
		f 4 -851 -1061 -836 1061
		mu 0 4 576 574 567 565
		f 4 -854 -1062 -833 1062
		mu 0 4 578 576 565 563
		f 4 -857 -1063 -830 1063
		mu 0 4 580 578 563 561
		f 4 -827 1064 -859 -1064
		mu 0 4 561 559 581 580
		f 4 -863 -1065 -824 1065
		mu 0 4 584 581 559 557
		f 4 -866 -1066 -821 1066
		mu 0 4 586 584 557 555
		f 4 -869 -1067 -818 1067
		mu 0 4 588 586 555 553
		f 4 -872 -1068 -815 1068
		mu 0 4 590 588 553 551
		f 4 -875 -1069 -812 1069
		mu 0 4 592 590 551 548
		f 4 -878 -1070 -809 1070
		mu 0 4 594 592 548 547
		f 4 -881 -1071 -807 1071
		mu 0 4 598 597 546 544
		f 4 -884 -1072 -804 1072
		mu 0 4 600 598 544 541
		f 4 -887 -1073 -800 1073
		mu 0 4 602 600 541 540
		f 4 -890 -1074 -798 1074
		mu 0 4 604 602 540 537
		f 4 -893 -1075 -794 1075
		mu 0 4 606 604 537 535
		f 4 -896 -1076 -791 1076
		mu 0 4 608 606 535 533
		f 4 -899 -1077 -788 1077
		mu 0 4 610 608 533 531
		f 4 -911 -1078 -785 1078
		mu 0 4 616 610 531 529
		f 4 -909 -1079 -782 1079
		mu 0 4 614 616 529 528
		f 4 -906 -1080 -780 1080
		mu 0 4 612 614 528 525
		f 4 -903 -1081 -776 1081
		mu 0 4 506 612 525 493
		f 4 -745 -1082 -729 1082
		mu 0 4 504 506 493 492
		f 4 -742 -1083 -727 1083
		mu 0 4 502 504 492 489
		f 4 1084 -739 -1084 -723
		mu 0 4 488 499 502 489
		f 4 1085 -735 1086 -719
		mu 0 4 484 495 498 485
		f 4 1087 -711 1088 -695
		mu 0 4 464 475 478 465
		f 4 1089 -701 1090 -691
		mu 0 4 460 467 470 461
		f 4 1091 -249 1092 -251
		mu 0 4 196 193 194 197
		f 4 1093 1094 -350 -212
		mu 0 4 134 663 664 165
		f 4 1095 1096 -352 -1095
		mu 0 4 663 665 666 664
		f 4 1097 1098 -355 -1097
		mu 0 4 665 667 668 666
		f 4 1099 1100 -358 -1099
		mu 0 4 667 669 670 668
		f 4 1101 1102 -362 -1101
		mu 0 4 669 671 672 670
		f 4 1103 1104 -364 -1103
		mu 0 4 671 673 674 672
		f 4 1105 1106 -367 -1105
		mu 0 4 673 675 676 674
		f 4 1107 1108 -370 -1107
		mu 0 4 675 677 678 676
		f 4 1109 1110 -374 -1109
		mu 0 4 677 679 680 678
		f 4 1111 1112 -348 -1111
		mu 0 4 679 681 682 680
		f 4 1113 1114 -343 -1113
		mu 0 4 681 683 684 682
		f 4 1115 1116 -342 -1115
		mu 0 4 683 685 686 684
		f 4 1117 1118 -339 -1117
		mu 0 4 685 687 688 686
		f 4 1119 1120 -336 -1119
		mu 0 4 689 690 691 692
		f 4 1121 1122 -333 -1121
		mu 0 4 690 693 694 691
		f 4 1123 1124 -330 -1123
		mu 0 4 693 695 696 694
		f 4 1125 1126 -325 -1125
		mu 0 4 695 697 698 696
		f 4 1127 1128 -324 -1127
		mu 0 4 697 699 700 698
		f 4 1129 1130 -321 -1129
		mu 0 4 699 701 702 700
		f 4 1131 1132 -318 -1131
		mu 0 4 701 703 704 702
		f 4 1133 1134 -315 -1133
		mu 0 4 703 705 706 704
		f 4 1135 1136 -312 -1135
		mu 0 4 705 707 708 706
		f 4 1137 1138 -309 -1137
		mu 0 4 707 709 710 708
		f 4 1139 1140 -306 -1139
		mu 0 4 709 711 712 710
		f 4 1141 1142 -303 -1141
		mu 0 4 711 713 714 712
		f 4 1143 1144 -300 -1143
		mu 0 4 713 715 716 714
		f 4 1145 1146 -297 -1145
		mu 0 4 715 717 718 716
		f 4 1147 1148 -293 1149
		mu 0 4 719 720 721 722
		f 4 1150 1151 -289 1152
		mu 0 4 723 724 725 726
		f 4 1153 -285 1154 1155
		mu 0 4 727 728 729 730
		f 4 1156 1157 -1156 1158
		mu 0 4 731 732 727 730
		f 4 1159 1160 -1151 1161
		mu 0 4 733 734 724 723
		f 4 1162 1163 -1157 1164
		mu 0 4 735 736 732 731
		f 4 1165 1166 -1160 1167
		mu 0 4 737 738 734 733
		f 4 1168 1169 -1148 1170
		mu 0 4 739 740 720 719;
	setAttr ".fc[500:919]"
		f 4 1171 1172 -1146 1173
		mu 0 4 741 742 717 715
		f 4 1174 -1174 -1144 1175
		mu 0 4 743 741 715 713
		f 4 1176 -1176 -1142 1177
		mu 0 4 744 743 713 711
		f 4 1178 -1178 -1140 1179
		mu 0 4 745 744 711 709
		f 4 1180 -1180 -1138 1181
		mu 0 4 746 745 709 707
		f 4 1182 -1182 -1136 1183
		mu 0 4 747 746 707 705
		f 4 1184 -1184 -1134 1185
		mu 0 4 748 747 705 703
		f 4 1186 -1186 -1132 1187
		mu 0 4 749 748 703 701
		f 4 1188 -1188 -1130 1189
		mu 0 4 750 749 701 699
		f 4 1190 -1190 -1128 1191
		mu 0 4 751 750 699 697
		f 4 1192 -1192 -1126 1193
		mu 0 4 752 751 697 695
		f 4 1194 -1194 -1124 1195
		mu 0 4 753 752 695 693
		f 4 1196 -1196 -1122 1197
		mu 0 4 754 753 693 690
		f 4 1198 -1198 -1120 1199
		mu 0 4 755 754 690 689
		f 4 1200 -1200 -1118 1201
		mu 0 4 756 757 687 685
		f 4 1202 -1202 -1116 1203
		mu 0 4 758 756 685 683
		f 4 1204 -1204 -1114 1205
		mu 0 4 759 758 683 681
		f 4 1206 -1206 -1112 1207
		mu 0 4 760 759 681 679
		f 4 1208 -1208 -1110 1209
		mu 0 4 761 760 679 677
		f 4 1210 -1210 -1108 1211
		mu 0 4 762 761 677 675
		f 4 1212 -1212 -1106 1213
		mu 0 4 763 762 675 673
		f 4 1214 -1214 -1104 1215
		mu 0 4 764 763 673 671
		f 4 1216 -1216 -1102 1217
		mu 0 4 765 764 671 669
		f 4 1218 -1218 -1100 1219
		mu 0 4 766 765 669 667
		f 4 -1098 1220 1221 -1220
		mu 0 4 667 665 767 766
		f 4 1222 -1221 -1096 1223
		mu 0 4 768 767 665 663
		f 4 1224 -1224 -1094 -173
		mu 0 4 133 768 663 134
		f 4 1225 1226 -1225 -196
		mu 0 4 155 769 768 133
		f 4 1227 1228 -1223 -1227
		mu 0 4 769 770 767 768
		f 4 1229 1230 -1222 -1229
		mu 0 4 770 771 766 767
		f 4 1231 1232 -1219 -1231
		mu 0 4 771 772 765 766
		f 4 1233 1234 -1217 -1233
		mu 0 4 772 773 764 765
		f 4 1235 1236 -1215 -1235
		mu 0 4 773 774 763 764
		f 4 1237 1238 -1213 -1237
		mu 0 4 774 775 762 763
		f 4 1239 1240 -1211 -1239
		mu 0 4 775 776 761 762
		f 4 1241 1242 -1209 -1241
		mu 0 4 776 777 760 761
		f 4 1243 1244 -1207 -1243
		mu 0 4 777 778 759 760
		f 4 1245 1246 -1205 -1245
		mu 0 4 778 779 758 759
		f 4 1247 1248 -1203 -1247
		mu 0 4 779 780 756 758
		f 4 1249 1250 -1201 -1249
		mu 0 4 780 781 757 756
		f 4 1251 1252 -1199 -1251
		mu 0 4 782 783 754 755
		f 4 1253 1254 -1197 -1253
		mu 0 4 783 784 753 754
		f 4 1255 1256 -1195 -1255
		mu 0 4 784 785 752 753
		f 4 1257 1258 -1193 -1257
		mu 0 4 785 786 751 752
		f 4 1259 1260 -1191 -1259
		mu 0 4 786 787 750 751
		f 4 1261 1262 -1189 -1261
		mu 0 4 787 788 749 750
		f 4 1263 1264 -1169 1265
		mu 0 4 789 790 740 739
		f 4 1266 1267 -1172 1268
		mu 0 4 791 792 742 741
		f 4 1269 -1269 -1175 1270
		mu 0 4 793 791 741 743
		f 4 1271 -1271 -1177 1272
		mu 0 4 794 793 743 744
		f 4 1273 -1273 -1179 1274
		mu 0 4 795 794 744 745
		f 4 1275 -1275 -1181 1276
		mu 0 4 796 795 745 746
		f 4 1277 -1277 -1183 1278
		mu 0 4 797 796 746 747
		f 4 1279 -1279 -1185 1280
		mu 0 4 798 797 747 748
		f 4 1281 -1281 -1187 -1263
		mu 0 4 788 798 748 749
		f 4 1282 1283 -973 1284
		mu 0 4 799 800 801 802
		f 4 1285 -1285 -971 1286
		mu 0 4 803 799 802 804
		f 4 1287 -1287 -969 1288
		mu 0 4 805 803 804 806
		f 4 1289 1290 -976 -1284
		mu 0 4 800 807 808 801
		f 4 1291 1292 -978 -1291
		mu 0 4 807 809 810 808
		f 4 1293 1294 -980 -1293
		mu 0 4 811 812 813 814
		f 4 1295 1296 -982 -1295
		mu 0 4 812 815 816 813
		f 4 1297 1298 -983 -1297
		mu 0 4 815 817 818 816
		f 4 1299 1300 -985 -1299
		mu 0 4 817 819 820 818
		f 4 1301 1302 -987 -1301
		mu 0 4 819 821 822 820
		f 4 1303 1304 -989 -1303
		mu 0 4 821 823 824 822
		f 4 1305 1306 -991 -1305
		mu 0 4 823 825 826 824
		f 4 1307 1308 -993 -1307
		mu 0 4 825 827 828 826
		f 4 1309 1310 -995 -1309
		mu 0 4 827 829 830 828
		f 4 1311 1312 -997 -1311
		mu 0 4 829 831 832 830
		f 4 1313 1314 -999 -1313
		mu 0 4 831 833 834 832
		f 4 1315 1316 -1001 -1315
		mu 0 4 833 835 836 834
		f 4 1317 1318 -774 -1317
		mu 0 4 835 837 838 836
		f 4 1319 1320 -170 -1319
		mu 0 4 837 839 840 838
		f 4 1321 1322 -149 -1321
		mu 0 4 839 841 842 840
		f 4 1323 1324 1325 -119
		mu 0 4 843 844 845 846
		f 4 1326 1327 1328 -89
		mu 0 4 847 848 849 850
		f 4 1329 1330 1331 -14
		mu 0 4 851 852 853 854
		f 4 -7 1332 1333 1334
		mu 0 4 855 856 857 858
		f 4 1335 1336 1337 -241
		mu 0 4 859 860 861 862
		f 4 -1167 1338 -1165 1339
		mu 0 4 734 738 735 731
		f 4 -1161 -1340 -1159 1340
		mu 0 4 724 734 731 730
		f 4 -1152 -1341 -1155 1341
		mu 0 4 725 724 730 729
		f 4 1342 -286 -1342 -284
		mu 0 4 223 226 225 224
		f 4 1343 -432 -1343 -437
		mu 0 4 322 319 226 223
		f 4 1344 -441 -1344 -440
		mu 0 4 324 325 319 322
		f 4 1345 -558 -1345 -563
		mu 0 4 390 387 325 324
		f 4 1346 -564 -1346 -625
		mu 0 4 424 391 387 390
		f 4 1347 -627 -1347 -688
		mu 0 4 458 425 391 424
		f 4 1348 -1006 -1348 -1005
		mu 0 4 462 463 425 458
		f 4 1349 -694 -1349 -692
		mu 0 4 461 464 463 462
		f 4 1350 -1088 -1350 -1091
		mu 0 4 470 475 464 461
		f 4 1351 -708 -1351 -700
		mu 0 4 469 476 475 470
		f 4 1352 -712 -1352 -704
		mu 0 4 472 479 476 469
		f 4 1353 -715 -1353 -707
		mu 0 4 474 481 479 472
		f 4 -1265 1354 -1168 1355
		mu 0 4 740 790 737 733
		f 4 -1170 -1356 -1162 1356
		mu 0 4 720 740 733 723
		f 4 -1149 -1357 -1153 1357
		mu 0 4 721 720 723 726
		f 4 1358 -290 -1358 -288
		mu 0 4 227 230 229 228
		f 4 1359 -429 -1359 -434
		mu 0 4 320 317 230 227
		f 4 1360 -444 -1360 -443
		mu 0 4 326 327 317 320
		f 4 1361 -555 -1361 -560
		mu 0 4 388 385 327 326
		f 4 1362 -567 -1362 -566
		mu 0 4 392 393 385 388
		f 4 -630 -1363 -629 1363
		mu 0 4 427 393 392 426
		f 4 -1008 -1364 -1007 1364
		mu 0 4 483 427 426 466
		f 4 1365 -718 -1365 -696
		mu 0 4 465 484 483 466
		f 4 1366 -1086 -1366 -1089
		mu 0 4 478 495 484 465
		f 4 1367 -732 -1367 -710
		mu 0 4 477 496 495 478
		f 4 1368 -746 -1368 -714
		mu 0 4 480 507 496 477
		f 4 1369 -756 -1369 -717
		mu 0 4 482 513 507 480
		f 4 -1268 1370 -1266 1371
		mu 0 4 742 792 789 739
		f 4 -1173 -1372 -1171 1372
		mu 0 4 717 742 739 719
		f 4 -1147 -1373 -1150 1373
		mu 0 4 718 717 719 722
		f 4 1374 -294 -1374 -292
		mu 0 4 231 234 233 232
		f 4 1375 -427 -1375 -431
		mu 0 4 318 316 234 231
		f 4 1376 -447 -1376 -446
		mu 0 4 328 329 316 318
		f 4 1377 -553 -1377 -557
		mu 0 4 386 384 329 328
		f 4 1378 -570 -1378 -569
		mu 0 4 394 395 384 386
		f 4 1379 -633 -1379 -632
		mu 0 4 428 429 395 394
		f 4 1380 -1010 -1380 -1009
		mu 0 4 486 487 429 428
		f 4 1381 -722 -1381 -720
		mu 0 4 485 488 487 486
		f 4 1382 -1085 -1382 -1087
		mu 0 4 498 499 488 485
		f 4 1383 -736 -1383 -734
		mu 0 4 497 500 499 498
		f 4 -749 -1384 -748 1384
		mu 0 4 509 500 497 508
		f 4 1385 -759 -1385 -758
		mu 0 4 514 515 509 508
		f 4 -1164 1386 -281 1387
		mu 0 4 732 736 219 217
		f 4 -1158 -1388 -278 1388
		mu 0 4 727 732 217 213
		f 4 1389 -1154 -1389 -275
		mu 0 4 216 728 727 213
		f 4 1390 -282 -1390 -272
		mu 0 4 210 222 221 211
		f 4 1391 -435 -1391 -268
		mu 0 4 207 321 222 210
		f 4 1392 -438 -1392 -264
		mu 0 4 206 323 321 207
		f 4 1393 -561 -1393 -262
		mu 0 4 204 389 323 206
		f 4 -623 -1394 -259 1394
		mu 0 4 423 389 204 202
		f 4 -686 -1395 -256 1395
		mu 0 4 457 423 202 201
		f 4 -1004 -1396 -1003 1396
		mu 0 4 459 457 201 198
		f 4 1397 -690 -1397 -252
		mu 0 4 197 460 459 198
		f 4 1398 -1090 -1398 -1093
		mu 0 4 194 467 460 197
		f 4 1399 -698 -1399 -248
		mu 0 4 191 468 467 194
		f 4 1400 -702 -1400 -246
		mu 0 4 190 471 468 191
		f 4 1401 -705 -1401 -242
		mu 0 4 189 473 471 190
		f 4 -280 1402 -211 1403
		mu 0 4 218 220 163 153
		f 4 -277 -1404 -193 1404
		mu 0 4 214 218 153 152
		f 4 -274 -1405 -228 1405
		mu 0 4 215 214 152 175
		f 4 -271 -1406 -239 1406
		mu 0 4 209 212 186 41
		f 4 1407 -267 -1407 -46
		mu 0 4 35 208 209 41
		f 4 -266 -1408 -39 1408
		mu 0 4 205 208 35 34
		f 4 1409 -261 -1409 -53
		mu 0 4 45 203 205 34
		f 4 -58 1410 -258 -1410
		mu 0 4 45 27 199 203
		f 4 1411 -254 -1411 -31
		mu 0 4 26 200 199 27
		f 4 1412 -1002 -1412 -1047
		mu 0 4 16 195 200 26
		f 4 1413 -250 -1413 -20
		mu 0 4 19 196 195 16
		f 4 1414 -1092 -1414 -1049
		mu 0 4 0 193 196 19
		f 4 1415 -247 -1415 -4
		mu 0 4 3 192 193 0
		f 4 -245 -1416 -26 1416
		mu 0 4 187 192 3 4
		f 4 1417 -240 -1417 -8
		mu 0 4 7 188 187 4
		f 4 1418 -1336 -1418 -1335
		mu 0 4 858 860 859 855
		f 4 -210 1419 -207 1420
		mu 0 4 150 164 162 146
		f 4 1421 -191 -1421 -190
		mu 0 4 149 151 150 146
		f 4 1422 -226 -1422 -225
		mu 0 4 173 174 151 149
		f 4 1423 -238 -1423 -237
		mu 0 4 43 40 185 183
		f 4 1424 -45 -1424 -49
		mu 0 4 39 32 40 43
		f 4 1425 -37 -1425 -43
		mu 0 4 38 33 32 39
		f 4 1426 -51 -1426 -56
		mu 0 4 47 44 33 38
		f 4 -60 1427 -57 -1427
		mu 0 4 47 31 24 44
		f 4 1428 -29 -1428 -35
		mu 0 4 30 25 24 31
		f 4 1429 -1046 -1429 -1045
		mu 0 4 20 17 25 30
		f 4 -18 -1430 -24 1430
		mu 0 4 18 17 20 23
		f 4 -1048 -1431 -1051 1431
		mu 0 4 1 18 23 8
		f 4 -2 -1432 -12 1432
		mu 0 4 2 1 8 11
		f 4 -28 1433 -25 -1433
		mu 0 4 11 15 5 2
		f 4 -6 -1434 -15 1434
		mu 0 4 6 5 15 14
		f 4 -1333 -1435 -1332 1435
		mu 0 4 857 856 854 853
		f 4 1436 -206 1437 -205
		mu 0 4 142 147 161 159
		f 4 -188 -1437 -186 1438
		mu 0 4 148 147 142 145
		f 4 -223 -1439 -222 1439
		mu 0 4 172 148 145 171
		f 4 -236 -1440 -235 1440
		mu 0 4 42 184 181 51
		f 4 1441 -48 -1441 -63
		mu 0 4 50 36 42 51
		f 4 1442 -41 -1442 -67
		mu 0 4 53 37 36 50
		f 4 1443 -54 -1443 -70
		mu 0 4 55 46 37 53
		f 4 -73 1444 -59 -1444
		mu 0 4 55 57 28 46
		f 4 1445 -33 -1445 -76
		mu 0 4 59 29 28 57
		f 4 1446 -1044 -1446 -1043
		mu 0 4 63 21 29 59
		f 4 -22 -1447 -79 1447
		mu 0 4 22 21 63 62
		f 4 -1050 -1448 -1052 1448
		mu 0 4 9 22 62 67
		f 4 -10 -1449 -83 1449
		mu 0 4 10 9 67 66
		f 4 1450 -27 -1450 -87
		mu 0 4 69 12 10 66
		f 4 1451 -13 -1451 -90
		mu 0 4 71 13 12 69
		f 4 1452 -1330 -1452 -1329
		mu 0 4 849 852 851 850
		f 4 1453 -200 1454 -199
		mu 0 4 137 139 157 156
		f 4 -180 -1454 -177 1455
		mu 0 4 140 139 137 136
		f 4 -217 -1456 -216 1456
		mu 0 4 168 140 136 167
		f 4 -232 -1457 -231 1457
		mu 0 4 72 180 178 99
		f 4 1458 -91 -1458 -123
		mu 0 4 98 73 72 99
		f 4 1459 -95 -1459 -127
		mu 0 4 101 76 73 98
		f 4 -99 -1460 -130 1460
		mu 0 4 79 76 101 103
		f 4 -102 -1461 -133 1461
		mu 0 4 81 79 103 105
		f 4 -104 -1462 -136 1462
		mu 0 4 82 81 105 107
		f 4 -1040 -1463 -1039 1463
		mu 0 4 84 82 107 111
		f 4 1464 -107 -1464 -139
		mu 0 4 110 85 84 111
		f 4 1465 -1054 -1465 -1057
		mu 0 4 112 88 85 110
		f 4 1466 -111 -1466 -144
		mu 0 4 115 89 88 112
		f 4 1467 -115 -1467 -147
		mu 0 4 117 92 89 115
		f 4 1468 -118 -1468 -150
		mu 0 4 119 94 92 117
		f 4 1469 -1324 -1469 -1323
		mu 0 4 841 844 843 842
		f 4 -204 1470 -201 1471
		mu 0 4 143 160 158 138
		f 4 -184 -1472 -182 1472
		mu 0 4 144 143 138 141
		f 4 -220 -1473 -219 1473
		mu 0 4 170 144 141 169
		f 4 -234 -1474 -233 1474
		mu 0 4 48 182 179 75
		f 4 -93 1475 -61 -1475
		mu 0 4 75 74 49 48
		f 4 -97 1476 -65 -1476
		mu 0 4 74 77 52 49
		f 4 -68 -1477 -98 1477
		mu 0 4 54 52 77 78
		f 4 -71 -1478 -101 1478
		mu 0 4 56 54 78 80
		f 4 1479 -74 -1479 -106
		mu 0 4 83 58 56 80
		f 4 1480 -1042 -1480 -1041
		mu 0 4 87 60 58 83
		f 4 1481 -77 -1481 -109
		mu 0 4 86 61 60 87
		f 4 -1053 -1482 -1055 1482
		mu 0 4 64 61 86 91
		f 4 1483 -81 -1483 -113
		mu 0 4 90 65 64 91
		f 4 1484 -85 -1484 -117
		mu 0 4 93 68 65 90
		f 4 1485 -88 -1485 -120
		mu 0 4 95 70 68 93
		f 4 1486 -1327 -1486 -1326
		mu 0 4 845 848 847 846
		f 4 1487 1488 -1386 1489
		mu 0 4 863 864 865 866
		f 4 1490 1491 -760 -1489
		mu 0 4 864 867 868 865
		f 4 1492 1493 -762 -1492
		mu 0 4 867 869 870 868
		f 4 1494 1495 -764 -1494
		mu 0 4 869 871 872 870
		f 4 1496 1497 -957 -1496
		mu 0 4 871 873 874 872
		f 4 1498 1499 -959 -1498
		mu 0 4 873 875 876 874
		f 4 1500 1501 -961 -1500
		mu 0 4 875 877 878 876
		f 4 1502 1503 -963 -1502
		mu 0 4 877 879 880 878
		f 4 1504 1505 -965 -1504
		mu 0 4 879 881 882 880
		f 4 1506 -1289 -967 -1506
		mu 0 4 881 805 806 882
		f 4 1507 -1490 -757 1508
		mu 0 4 883 863 866 884
		f 4 -1370 1509 1510 -1509
		mu 0 4 884 885 886 883
		f 4 -716 1511 1512 -1510
		mu 0 4 885 887 888 886
		f 4 1513 -1512 -1354 1514
		mu 0 4 889 888 887 890
		f 4 1515 -1515 -706 1516
		mu 0 4 891 889 890 892
		f 4 1517 -1517 -1402 -1338
		mu 0 4 861 891 892 862
		f 4 1518 1519 -1513 1520
		mu 0 4 893 894 886 888
		f 4 1521 -1521 -1514 1522
		mu 0 4 895 893 888 889
		f 4 1523 1524 -1523 -1516
		mu 0 4 891 896 895 889
		f 4 1525 1526 -1524 -1518
		mu 0 4 861 897 896 891
		f 4 1527 1528 -1526 -1337
		mu 0 4 860 898 897 861
		f 4 1529 1530 -1528 -1419
		mu 0 4 858 899 898 860
		f 4 1531 1532 -1530 -1334
		mu 0 4 857 900 899 858
		f 4 1533 1534 -1532 -1436
		mu 0 4 853 901 900 857
		f 4 1535 1536 -1534 -1331
		mu 0 4 852 902 901 853
		f 4 1537 1538 -1536 -1453
		mu 0 4 849 903 902 852
		f 4 1539 1540 -1538 -1328
		mu 0 4 848 904 903 849
		f 4 -1540 -1487 1541 1542
		mu 0 4 904 848 845 905
		f 4 1543 -1542 -1325 1544
		mu 0 4 906 905 845 844
		f 4 1545 -1545 -1470 1546
		mu 0 4 907 906 844 841
		f 4 1547 -1547 -1322 1548
		mu 0 4 908 907 841 839
		f 4 1549 -1549 -1320 1550
		mu 0 4 909 908 839 837
		f 4 -1511 -1520 1551 1552
		mu 0 4 883 886 894 910
		f 4 1553 1554 -1508 -1553
		mu 0 4 910 911 863 883
		f 4 1555 -1488 -1555 1556
		mu 0 4 912 864 863 911
		f 4 1557 -1491 -1556 1558
		mu 0 4 913 867 864 912
		f 4 1559 -1493 -1558 1560
		mu 0 4 914 869 867 913
		f 4 1561 -1495 -1560 1562
		mu 0 4 915 871 869 914
		f 4 1563 -1497 -1562 1564
		mu 0 4 916 873 871 915
		f 4 -1564 1565 1566 -1499
		mu 0 4 873 916 917 875
		f 4 1567 -1501 -1567 1568
		mu 0 4 918 877 875 917
		f 4 1569 -1503 -1568 1570
		mu 0 4 919 879 877 918
		f 4 1571 1572 -1505 -1570
		mu 0 4 919 920 881 879
		f 4 1573 1574 -1507 -1573
		mu 0 4 920 921 805 881
		f 4 1575 1576 -1288 -1575
		mu 0 4 921 922 803 805
		f 4 1577 1578 -1286 -1577
		mu 0 4 922 923 799 803
		f 4 1579 1580 -1283 -1579
		mu 0 4 923 924 800 799
		f 4 1581 1582 -1290 -1581
		mu 0 4 924 925 807 800
		f 4 1583 1584 -1292 -1583
		mu 0 4 925 926 809 807
		f 4 1585 1586 -1294 -1585
		mu 0 4 927 928 812 811
		f 4 1587 1588 -1296 -1587
		mu 0 4 928 929 815 812
		f 4 1589 1590 -1298 -1589
		mu 0 4 929 930 817 815
		f 4 1591 1592 -1300 -1591
		mu 0 4 930 931 819 817
		f 4 1593 1594 -1302 -1593
		mu 0 4 931 932 821 819
		f 4 1595 1596 -1304 -1595
		mu 0 4 932 933 823 821
		f 4 1597 1598 -1306 -1597
		mu 0 4 933 934 825 823
		f 4 1599 1600 -1308 -1599
		mu 0 4 934 935 827 825
		f 4 1601 -1310 -1601 1602
		mu 0 4 936 829 827 935
		f 4 1603 -1312 -1602 1604
		mu 0 4 937 831 829 936
		f 4 1605 -1314 -1604 1606
		mu 0 4 938 833 831 937
		f 4 1607 -1316 -1606 1608
		mu 0 4 939 835 833 938
		f 4 -1551 -1318 -1608 1609
		mu 0 4 909 837 835 939
		f 4 1610 1611 1612 -1594
		mu 0 4 931 940 941 932
		f 4 1613 1614 -1611 -1592
		mu 0 4 930 942 940 931
		f 4 1615 1616 -1614 -1590
		mu 0 4 929 943 942 930
		f 4 1617 1618 -1616 -1588
		mu 0 4 928 944 943 929
		f 4 -1618 -1586 1619 1620
		mu 0 4 944 928 927 945
		f 4 1621 1622 -1620 -1584
		mu 0 4 925 946 947 926
		f 4 1623 1624 -1622 -1582
		mu 0 4 924 948 946 925
		f 4 1625 1626 -1624 -1580
		mu 0 4 923 949 948 924
		f 4 1627 1628 -1626 -1578
		mu 0 4 922 950 949 923
		f 4 1629 1630 -1628 -1576
		mu 0 4 921 951 950 922
		f 4 1631 1632 -1630 -1574
		mu 0 4 920 952 951 921
		f 4 1633 1634 -1632 -1572
		mu 0 4 919 953 952 920
		f 4 1635 1636 -1634 -1571
		mu 0 4 918 954 953 919
		f 4 -1636 -1569 1637 1638
		mu 0 4 954 918 917 955
		f 4 1639 1640 -1638 -1566
		mu 0 4 916 956 955 917
		f 4 -1640 -1565 1641 1642
		mu 0 4 956 916 915 957
		f 4 1643 1644 -1642 -1563
		mu 0 4 914 958 957 915
		f 4 -1644 -1561 1645 1646
		mu 0 4 958 914 913 959
		f 4 1647 1648 -1646 -1559
		mu 0 4 912 960 959 913
		f 4 1649 1650 -1648 -1557
		mu 0 4 911 961 960 912
		f 4 -1650 -1554 1651 1652
		mu 0 4 961 911 910 962
		f 4 1653 1654 -1652 -1552
		mu 0 4 894 963 962 910
		f 4 1655 1656 -1654 -1519
		mu 0 4 893 964 963 894
		f 4 1657 1658 -1656 -1522
		mu 0 4 895 965 964 893
		f 4 1659 1660 -1658 -1525
		mu 0 4 896 966 965 895
		f 4 1661 1662 -1660 -1527
		mu 0 4 897 967 966 896
		f 4 1663 1664 -1662 -1529
		mu 0 4 898 968 967 897
		f 4 1665 1666 -1664 -1531
		mu 0 4 899 969 968 898
		f 4 1667 1668 -1666 -1533
		mu 0 4 900 970 969 899
		f 4 -1668 -1535 1669 1670
		mu 0 4 970 900 901 971
		f 4 1671 1672 -1670 -1537
		mu 0 4 902 972 971 901
		f 4 1673 1674 -1672 -1539
		mu 0 4 903 973 972 902
		f 4 1675 1676 -1674 -1541
		mu 0 4 904 974 973 903
		f 4 1677 1678 -1676 -1543
		mu 0 4 905 975 974 904
		f 4 -1678 -1544 1679 1680
		mu 0 4 975 905 906 976
		f 4 1681 1682 -1680 -1546
		mu 0 4 907 977 976 906
		f 4 1683 1684 -1682 -1548
		mu 0 4 908 978 977 907
		f 4 1685 1686 -1684 -1550
		mu 0 4 909 979 978 908
		f 4 1687 1688 -1686 -1610
		mu 0 4 939 980 979 909
		f 4 1689 1690 -1688 -1609
		mu 0 4 938 981 980 939
		f 4 1691 1692 -1690 -1607
		mu 0 4 937 982 981 938
		f 4 1693 1694 -1692 -1605
		mu 0 4 936 983 982 937
		f 4 1695 1696 -1694 -1603
		mu 0 4 935 984 983 936
		f 4 -1696 -1600 1697 1698
		mu 0 4 984 935 934 985
		f 4 1699 1700 -1698 -1598
		mu 0 4 933 986 985 934
		f 4 -1613 1701 -1700 -1596
		mu 0 4 932 941 986 933
		f 4 -195 1702 1703 1704
		mu 0 4 155 154 987 988
		f 4 -198 1705 1706 -1703
		mu 0 4 154 156 989 987
		f 4 -202 1707 1708 1709
		mu 0 4 157 158 990 991
		f 4 -203 1710 1711 1712
		mu 0 4 160 159 992 993
		f 4 -208 1713 1714 1715
		mu 0 4 161 162 994 995
		f 4 -209 1716 1717 1718
		mu 0 4 164 163 996 997
		f 4 -279 1719 1720 1721
		mu 0 4 220 219 998 999
		f 4 -1163 1722 1723 1724
		mu 0 4 736 735 1000 1001
		f 4 -1166 1725 1726 1727
		mu 0 4 738 737 1002 1003
		f 4 -1226 -1705 1728 1729
		mu 0 4 769 155 988 1004
		f 4 -1228 -1730 1730 1731
		mu 0 4 770 769 1004 1005
		f 4 -1230 -1732 1732 1733
		mu 0 4 771 770 1005 1006
		f 4 -1232 -1734 1734 1735
		mu 0 4 772 771 1006 1007
		f 4 -1234 -1736 1736 1737
		mu 0 4 773 772 1007 1008
		f 4 -1236 -1738 1738 1739
		mu 0 4 774 773 1008 1009
		f 4 -1238 -1740 1740 1741
		mu 0 4 775 774 1009 1010
		f 4 -1240 -1742 1742 1743
		mu 0 4 776 775 1010 1011
		f 4 -1242 -1744 1744 1745
		mu 0 4 777 776 1011 1012
		f 4 -1244 -1746 1746 1747
		mu 0 4 778 777 1012 1013
		f 4 -1246 -1748 1748 1749
		mu 0 4 779 778 1013 1014
		f 4 -1248 -1750 1750 1751
		mu 0 4 780 779 1014 1015
		f 4 -1250 -1752 1752 1753
		mu 0 4 781 780 1015 1016
		f 4 -1252 -1754 1754 1755
		mu 0 4 783 782 1017 1018
		f 4 -1254 -1756 1756 1757
		mu 0 4 784 783 1018 1019
		f 4 -1256 -1758 1758 1759
		mu 0 4 785 784 1019 1020
		f 4 -1258 -1760 1760 1761
		mu 0 4 786 785 1020 1021
		f 4 -1260 -1762 1762 1763
		mu 0 4 787 786 1021 1022
		f 4 -1262 -1764 1764 1765
		mu 0 4 788 787 1022 1023
		f 4 -1264 1766 1767 1768
		mu 0 4 790 789 1024 1025
		f 4 -1267 1769 1770 1771
		mu 0 4 792 791 1026 1027
		f 4 -1270 1772 1773 -1770
		mu 0 4 791 793 1028 1026
		f 4 -1272 1774 1775 -1773
		mu 0 4 793 794 1029 1028
		f 4 -1274 1776 1777 -1775
		mu 0 4 794 795 1030 1029
		f 4 -1276 1778 1779 -1777
		mu 0 4 795 796 1031 1030
		f 4 -1278 1780 1781 -1779
		mu 0 4 796 797 1032 1031
		f 4 -1280 1782 1783 -1781
		mu 0 4 797 798 1033 1032
		f 4 -1282 -1766 1784 -1783
		mu 0 4 798 788 1023 1033
		f 4 -1339 -1728 1785 -1723
		mu 0 4 735 738 1003 1000
		f 4 -1355 -1769 1786 -1726
		mu 0 4 737 790 1025 1002
		f 4 -1371 -1772 1787 -1767
		mu 0 4 789 792 1027 1024
		f 4 -1387 -1725 1788 -1720
		mu 0 4 219 736 1001 998
		f 4 -1403 -1722 1789 -1717
		mu 0 4 163 220 999 996
		f 4 -1420 -1719 1790 -1714
		mu 0 4 162 164 997 994
		f 4 -1438 -1716 1791 -1711
		mu 0 4 159 161 995 992
		f 4 -1455 -1710 1792 -1706
		mu 0 4 156 157 991 989
		f 4 -1471 -1713 1793 -1708
		mu 0 4 158 160 993 990
		f 4 -1625 1794 -1757 1795
		mu 0 4 946 948 1019 1018
		f 4 1796 -1623 -1796 -1755
		mu 0 4 1017 947 946 1018
		f 4 1797 -1621 -1797 -1753
		mu 0 4 1015 944 945 1016
		f 4 1798 -1619 -1798 -1751
		mu 0 4 1014 943 944 1015
		f 4 -1627 1799 -1759 -1795
		mu 0 4 948 949 1020 1019
		f 4 -1629 1800 -1761 -1800
		mu 0 4 949 950 1021 1020
		f 4 -1799 -1749 1801 -1617
		mu 0 4 943 1014 1013 942
		f 4 1802 -1615 -1802 -1747
		mu 0 4 1012 940 942 1013
		f 4 -1612 -1803 -1745 1803
		mu 0 4 941 940 1012 1011
		f 4 1804 -1702 -1804 -1743
		mu 0 4 1010 986 941 1011
		f 4 -1805 -1741 1805 -1701
		mu 0 4 986 1010 1009 985
		f 4 -1699 -1806 -1739 1806
		mu 0 4 984 985 1009 1008
		f 4 1807 -1697 -1807 -1737
		mu 0 4 1007 983 984 1008
		f 4 -1808 -1735 1808 -1695
		mu 0 4 983 1007 1006 982
		f 4 -1809 -1733 1809 -1693
		mu 0 4 982 1006 1005 981
		f 4 -1810 -1731 1810 -1691
		mu 0 4 981 1005 1004 980
		f 4 -1811 -1729 1811 -1689
		mu 0 4 980 1004 988 979
		f 4 -1812 -1704 1812 -1687
		mu 0 4 979 988 987 978
		f 4 1813 -1685 -1813 -1707
		mu 0 4 989 977 978 987
		f 4 -1814 -1793 1814 -1683
		mu 0 4 977 989 991 976
		f 4 -1815 -1709 1815 -1681
		mu 0 4 976 991 990 975
		f 4 -1816 -1794 1816 -1679
		mu 0 4 975 990 993 974
		f 4 -1817 -1712 1817 -1677
		mu 0 4 974 993 992 973
		f 4 -1818 -1792 1818 -1675
		mu 0 4 973 992 995 972
		f 4 -1819 -1715 1819 -1673
		mu 0 4 972 995 994 971
		f 4 -1820 -1791 1820 -1671
		mu 0 4 971 994 997 970
		f 4 -1821 -1718 1821 -1669
		mu 0 4 970 997 996 969
		f 4 -1822 -1790 1822 -1667
		mu 0 4 969 996 999 968
		f 4 -1823 -1721 1823 -1665
		mu 0 4 968 999 998 967
		f 4 -1824 -1789 1824 -1663
		mu 0 4 967 998 1001 966
		f 4 -1825 -1724 1825 -1661
		mu 0 4 966 1001 1000 965
		f 4 -1826 -1786 1826 -1659
		mu 0 4 965 1000 1003 964
		f 4 1827 -1657 -1827 -1727
		mu 0 4 1002 963 964 1003
		f 4 -1828 -1787 1828 -1655
		mu 0 4 963 1002 1025 962
		f 4 1829 -1653 -1829 -1768
		mu 0 4 1024 961 962 1025
		f 4 1830 -1651 -1830 -1788
		mu 0 4 1027 960 961 1024
		f 4 -1831 -1771 1831 -1649
		mu 0 4 960 1027 1026 959
		f 4 1832 -1647 -1832 -1774
		mu 0 4 1028 958 959 1026
		f 4 -1833 -1776 1833 -1645
		mu 0 4 958 1028 1029 957
		f 4 1834 -1643 -1834 -1778
		mu 0 4 1030 956 957 1029
		f 4 -1835 -1780 1835 -1641
		mu 0 4 956 1030 1031 955
		f 4 -1631 1836 -1763 -1801
		mu 0 4 950 951 1022 1021
		f 4 -1633 1837 -1765 -1837
		mu 0 4 951 952 1023 1022
		f 4 -1635 1838 -1785 -1838
		mu 0 4 952 953 1033 1023
		f 4 -1784 -1839 -1637 1839
		mu 0 4 1032 1033 953 954
		f 4 -1836 -1782 -1840 -1639
		mu 0 4 955 1031 1032 954;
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
createNode skinCluster -n "DETALES_Sharf_grud_DETALES_skinCluster";
	rename -uid "00D40D75-41F7-B1C2-26CE-79BE45CAA52A";
	setAttr -s 920 ".wl";
	setAttr ".wl[0:207].w"
		4 0 0.02397631491287585 1 0.041732337808075282 2 0.93038592371758977 
		7 0.0039054235611811353
		1 2 1
		4 0 0.1200262178041481 1 0.20301032788896073 2 0.65855028592259113 
		7 0.01841316838303117
		4 0 0.038937282512813129 1 0.075213447230962252 2 0.87812266421337082 
		7 0.0077266060426938454
		4 0 0.0089522072391763022 1 0.016113208828563919 2 0.9733712308235295 
		7 0.0015633531086773195
		4 0 0.053298756552141398 1 0.096254245060414231 2 0.84107621327016024 
		7 0.0093707851169831605
		1 2 1
		1 2 1
		1 2 1
		4 0 0.053733532381476129 1 0.092881313692887837 2 0.84475736963525161 
		7 0.0086277842898031011
		4 0 0.033055698353184074 1 0.059637230550653363 2 0.90150699156866643 
		7 0.0058000795273070501
		4 0 0.019755999706506162 1 0.037620229883868775 2 0.93880089190208049 
		7 0.0038228785074567182
		1 2 1
		1 2 1
		1 2 1
		2 2 0.99861132206114922 8 0.0013886779388507461
		3 2 0.99683898295843487 6 0.0018537268003683551 7 0.0013072902411968455
		3 2 0.99680075137120139 6 0.0018321615879067737 7 0.0013670870408918883
		2 2 0.27155327796936035 3 0.72844672203063965
		2 2 0.35462235007448917 3 0.64537764992551083
		2 2 0.29335635900497437 3 0.70664364099502563
		1 2 1
		1 2 1
		2 2 0.61458909511566162 3 0.38541090488433838
		2 2 0.99892969511934138 8 0.0010703048806586521
		3 2 0.99660031542898331 6 0.0019785084515747775 7 0.0014211761194418181
		4 2 0.98995541379300001 3 0.0013772080868427552 6 0.0049174189914383522 
		7 0.0037499591287187984
		1 2 1
		1 2 1
		3 2 0.99458656982764604 6 0.003063078329342175 7 0.0023503518430117876
		2 2 0.27645134491354084 3 0.72354865508645916
		2 2 0.51945704657286196 3 0.48054295342713804
		1 2 1
		4 2 0.98624442003570056 3 0.0017734221401115653 6 0.0067033459314925874 
		7 0.0052788118926953009
		4 2 0.96640635051862134 3 0.004329468998877508 6 0.016366884541513495 
		7 0.012897295940987746
		4 2 0.95724417593326383 3 0.0055077830596558996 6 0.020824446729030222 
		7 0.016423594278050124
		4 2 0.97199478858391797 3 0.0036076865338221286 6 0.013640259857992667 
		7 0.010757265024267208
		1 2 1
		1 2 1
		1 2 1
		2 2 0.25763267721702321 3 0.74236732278297679
		2 2 0.48418484738661227 3 0.51581515261338773
		3 2 0.99515904664102495 6 0.0027203309590471056 7 0.0021206223999279449
		4 2 0.98488501072339152 3 0.0019644723838726278 6 0.0073823058043182063 
		7 0.0057682110884176964
		4 2 0.97892991015621866 3 0.0027269375043445236 6 0.010288981153757298 
		7 0.0080541711856796597
		3 2 0.99554354856827276 6 0.0024993019159700917 7 0.0019571495157571367
		1 2 1
		1 2 1
		1 2 1
		4 0 0.0076618604250241855 1 0.016123821817969036 2 0.97446780297535995 
		7 0.0017465147816277094
		3 2 0.39088775723771524 3 0.60591020326955836 6 0.0032020394927264558
		4 2 0.48379128755778611 3 0.43497115596392161 6 0.07405468636983846 
		7 0.0071828701084538961
		4 2 0.43118592078158469 3 0.43673763148783906 6 0.12039849962921721 
		7 0.011677948101359142
		4 2 0.54618096394062277 3 0.24963212038152682 6 0.17681096797763096 
		7 0.02737594770021946
		4 2 0.57324301490010865 3 0.21399691714293584 6 0.17736076411587498 
		7 0.035399303841080594
		4 2 0.61461925631565129 3 0.14077305921241973 6 0.19461779919570571 
		7 0.049989885276223264
		4 2 0.70563743338802154 3 0.072275199688230651 6 0.16370813434777931 
		7 0.058379232575968477
		4 2 0.65039810164226031 3 0.046198466921943411 6 0.18468393407263875 
		7 0.11871949736315753
		4 2 0.59439368165054229 3 0.028051132970866487 6 0.17052871232917799 
		7 0.20702647304941324
		4 2 0.60296805438289636 3 0.021230238393111573 6 0.13430100906074241 
		7 0.24150069816324982
		2 2 0.2016449072637326 3 0.79835509273626737
		2 2 0.68253541743509161 3 0.31746458256490845
		1 2 1
		1 2 1
		4 2 0.98625330056211735 3 0.0017689539655629542 6 0.0066906397221403093 
		7 0.0052871057501793963
		4 2 0.92425599129954572 3 0.010683832959250687 6 0.037417925224825073 
		7 0.027642250516378516
		4 2 0.91328488562984578 3 0.011226274992725089 6 0.042241869384118315 
		7 0.033246969993310858
		4 2 0.90245663210730576 3 0.010743963606634429 6 0.042436133680508817 
		7 0.044363270605551106
		4 2 0.87575880478450807 3 0.0092930830115198898 6 0.041860060391016071 
		7 0.073088051812956023
		4 2 0.85277921709326021 3 0.0076625999251932753 6 0.04031177387986197 
		7 0.099246409101684627
		4 2 0.671719684784708 3 0.24657127870248172 6 0.074484479037164639 
		7 0.0072245574756456543
		1 2 1
		1 2 1
		2 2 0.73351503638073856 3 0.26648496361926133
		1 2 1
		2 2 0.6920593171228 3 0.3079406828772
		2 2 0.67356359958648682 3 0.32643640041351318
		4 2 0.75742856222349531 3 0.13283702936217268 6 0.093459765960625454 
		7 0.016274642453706592
		1 2 1
		1 2 0.99999999999999989
		4 2 0.99092699597525713 3 0.001190899170472653 6 0.0044332247898874405 
		7 0.0034488800643828403
		3 2 0.99398647400133344 6 0.0034379542722343896 7 0.0025755717264322581
		3 2 0.99679743299979839 6 0.0019242594579752265 7 0.0012783075422263346
		2 2 0.99892404359832032 8 0.0010759564016797141
		4 2 0.38341930141838049 3 0.55471307588921293 6 0.056397405258711029 
		7 0.0054702174336956778
		2 2 0.58536085151761852 3 0.41463914848238143
		2 2 0.46245990533544534 3 0.53754009466455466
		2 2 0.41249611994768942 3 0.58750388005231069
		2 2 0.41965264738573327 3 0.58034735261426684
		2 2 0.39015057970448519 3 0.60984942029551481
		2 2 0.31677305698394775 3 0.68322694301605225
		3 2 0.34229151189832652 3 0.6497499867408939 6 0.0079585013607795588
		2 2 0.24528724915575428 3 0.75471275084424572
		2 2 0.31359232729792813 3 0.68640767270207181
		2 2 0.26971825707282093 3 0.73028174292717907
		2 2 0.22028990206709861 3 0.77971009793290136
		2 2 0.2364426757910057 3 0.76355732420899436
		2 2 0.11280143260955811 3 0.88719856739044189
		4 0 0.060325450930707583 1 0.10877451638861867 2 0.82033382871191418 
		7 0.010566203967799193
		4 0 0.031760987410230125 1 0.057436386554797915 2 0.90521295480659592 
		7 0.0055896712278680396
		4 0 0.0069653081968854428 1 0.012596023193559654 2 0.97921283194641762 
		7 0.0012258366630258956
		1 2 1
		1 2 1
		1 2 1
		2 2 0.9973989583328895 8 0.0026010416671105019
		2 2 0.99752445374807175 8 0.0024755462519282594
		2 2 0.99874520347780682 8 0.0012547965221932549
		2 2 0.35506998411668933 3 0.64493001588331067
		2 2 0.2472671488850392 3 0.7527328511149608
		2 2 0.38043674944045469 3 0.61956325055954531
		2 2 0.65843468504980374 3 0.34156531495019626
		2 2 0.99754252285663136 8 0.0024574771433686741
		2 2 0.36523920297622681 3 0.63476079702377319
		2 2 0.11955857276916504 3 0.88044142723083496
		2 2 0.35399023662153883 3 0.64600976337846117
		1 3 1
		2 2 0.28976237773895264 3 0.71023762226104736
		1 3 0.99999999999999989
		2 2 0.36355078220367432 3 0.63644921779632568
		1 3 1
		4 2 0.20536869737353186 3 0.72735147269565115 8 0.060391114067960515 
		9 0.0068887158628565502
		1 3 1
		4 2 0.14678612600970567 3 0.79834394879323722 8 0.050284583870724223 
		9 0.0045853413263329985
		1 3 1
		4 2 0.12815306989978395 3 0.73235160358117746 4 0.011342256619254512 
		8 0.12815306989978401
		1 3 1
		4 2 0.12990879386531787 3 0.7251086853727875 4 0.015073726896576716 
		8 0.12990879386531787
		1 3 1
		1 3 1
		4 2 0.059688362365755671 3 0.87266846397575415 4 0.0079548112927344521 
		8 0.059688362365755671
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 0.99999999999999989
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
		4 2 0.19949092068889279 3 0.73546735689244258 6 0.059290857129059134 
		7 0.0057508652896055531
		4 2 0.24425849259841459 3 0.67610383256843654 6 0.07259626321439043 
		7 0.0070414116187584863
		4 2 0.16297849363277628 3 0.66309602237421583 4 0.014036241696630102 
		6 0.15988924229637777
		4 2 0.20212547803089589 3 0.57785881751519019 4 0.017890226423018143 
		6 0.20212547803089584
		4 2 0.16025538728674066 3 0.66448197342342363 4 0.015007252003095025 
		6 0.16025538728674066
		4 2 0.20729521305547027 3 0.56400032476981254 4 0.021409249119246868 
		6 0.20729521305547027
		4 2 0.16655143353666466 3 0.64757062484054151 4 0.019326508086129141 
		6 0.16655143353666466
		4 2 0.18247531800451794 3 0.61387505984931323 4 0.021174304141650956 
		6 0.18247531800451794
		4 2 0.13525047278289076 3 0.7121342578461578 4 0.017364796588060664 
		6 0.13525047278289076
		4 2 0.12898486164759221 3 0.72523982106734231 4 0.016790455637473237 
		6 0.12898486164759221
		4 2 0.076100349617512233 3 0.83773113314528413 4 0.010068167619691322 
		6 0.07610034961751222
		4 2 0.082735645839675409 3 0.82377885216712143 4 0.010749856153527698 
		6 0.082735645839675409
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		4 2 0.31562168429832899 3 0.58147349222121925 6 0.09380617486722119 
		7 0.0090986486132306615
		4 2 0.24318176912992931 3 0.4921123226060361 4 0.02152413913410536 
		6 0.24318176912992923
		4 2 0.24104813595228528 3 0.49215857626429782 4 0.025745151831131755 
		6 0.24104813595228525
		4 2 0.22679904373831236 3 0.52008431525232013 4 0.026317597271055159 
		6 0.22679904373831236
		4 2 0.17875596668301419 3 0.6186275937535709 4 0.023860472880400732 
		6 0.17875596668301419
		4 2 0.12914170143172105 3 0.72485588307190574 4 0.016860714064652223 
		6 0.12914170143172099
		4 2 0.076016390199183131 3 0.83870354423910609 4 0.0092636753625276996 
		6 0.076016390199183104
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1.0000000000000002
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		4 2 0.10966268048056708 3 0.76557018619357176 4 0.015104452845294113 
		8 0.10966268048056708
		4 2 0.16088015548856124 3 0.65957225739829062 4 0.018667431624586856 
		8 0.16088015548856124
		4 2 0.18124127357058764 3 0.62092601167732109 4 0.016591441181503529 
		8 0.18124127357058772
		5 2 0.23181599473949432 3 0.54345878542061865 4 0.017305750500764085 
		8 0.20620242168976158 9 0.0012170476493613151
		4 2 0.29980362190470389 3 0.60197918651568449 8 0.088160829571333366 
		9 0.010056362008278261
		2 2 0.53375029563903809 3 0.46624970436096191
		2 2 0.43467497825622559 3 0.56532502174377441
		2 2 0.50631824598465813 3 0.49368175401534187
		1 2 1
		4 2 0.99184424180227493 3 0.0011727201963006003 8 0.0044155604093134588 
		9 0.0025674775921110823
		4 2 0.99203664533276847 3 0.0010123851582867335 8 0.0039533367181153406 
		9 0.0029976327908294406
		1 2 1
		4 2 0.77468309352259257 3 0.13355362472432569 8 0.07839841630910456 
		9 0.013364865443977225
		5 2 0.49727147305618258 3 0.24453053167560232 4 0.0082371064211538107 
		8 0.22835837009121956 9 0.021602518755841717
		4 2 0.30900999634041376 3 0.35463091081177922 4 0.027349096507392992 
		8 0.30900999634041393
		5 2 0.39955048012670269 3 0.14022011088590569 4 0.032117512211276643 
		8 0.40536041662387334 9 0.022751480152241599
		4 2 0.26424767448476799 3 0.43973421976734894 4 0.031770431263115052 
		8 0.26424767448476799
		4 2 0.21334985539986584 3 0.54391442323095485 4 0.029385865969313456 
		8 0.21334985539986584;
	setAttr ".wl[208:345].w"
		4 2 0.14235814894509433 3 0.69749936945257318 4 0.017784332657238205 
		8 0.14235814894509433
		4 2 0.078334225792242196 3 0.83422625525263916 4 0.0091052931628763708 
		8 0.078334225792242196
		1 3 1
		3 2 0.046730018990960159 3 0.95169322195728268 8 0.0015767590517572019
		2 2 0.12976473569869995 3 0.87023526430130005
		2 2 0.10761630843320008 3 0.89238369156679997
		1 3 1
		1 3 1
		1 3 1
		1 3 0.99999999999999989
		1 3 1
		1 3 1
		4 2 0.07100331932324204 3 0.84987315553188003 4 0.0081202058216359001 
		6 0.071003319323242026
		4 2 0.17068703329806095 3 0.63823524143433652 4 0.020390691969541609 
		6 0.1706870332980609
		4 2 0.21090702979235243 3 0.55020995479358437 4 0.027975985621710699 
		6 0.21090702979235243
		4 2 0.27530641099867531 3 0.41146590630313373 4 0.037921271699515688 
		6 0.27530641099867531
		5 2 0.39743571934530009 3 0.13896773825730638 4 0.032229863126216063 
		6 0.40319515105963727 7 0.028171528211540234
		5 2 0.39894285590736794 3 0.13638191173597322 4 0.031012636507872202 
		6 0.40531931873244181 7 0.02834327711634492
		5 2 0.40319360503410795 3 0.14006315046514317 4 0.030685583618975946 
		6 0.40910969471234726 7 0.016947966169425673
		5 2 0.47304857386657984 3 0.21766011104975413 4 0.013992673636287872 
		6 0.2779812020001251 7 0.017317439447253113
		5 2 0.44810214720140096 3 0.14588991966747708 4 0.016410208076291538 
		6 0.35910760411922066 7 0.030490120935609811
		5 2 0.40575180026094582 3 0.11385330449984316 4 0.022532904503188251 
		6 0.41737344609774757 7 0.04048854463827526
		5 2 0.40399243536913809 3 0.10451313143313784 4 0.018487385794238722 
		6 0.41568697695898521 7 0.057320070444500111
		5 2 0.40127935817128341 3 0.11121071859564516 4 0.021487065718443485 
		6 0.41264473608659175 7 0.053378121428036274
		5 2 0.3915178286917923 3 0.14283881974181906 4 0.035713358866088875 
		6 0.39888850815283627 7 0.031041484547463541
		4 2 0.31494475705718689 3 0.32903353527489193 4 0.041076950610734353 
		6 0.31494475705718683
		4 2 0.24284512524339097 3 0.48487444359188692 4 0.029435305921331166 
		6 0.24284512524339091
		4 2 0.17018611352194118 3 0.64031951136980725 4 0.019308261586310407 
		6 0.17018611352194113
		4 2 0.27246171164276822 3 0.61689859515534007 4 0.011273475199202522 
		6 0.099366218002689147
		3 2 0.31416212977302665 3 0.68217913381647022 6 0.003658736410503181
		2 2 0.41900932843056021 3 0.58099067156943984
		2 2 0.48385561319798687 3 0.51614438680201313
		2 2 0.50868056712992149 3 0.49131943287007857
		2 2 0.48834621906280518 3 0.51165378093719482
		2 2 0.50048037148220637 3 0.49951962851779363
		2 2 0.4695056676864624 3 0.5304943323135376
		4 2 0.37776391309738921 3 0.59721482770097578 4 0.0025494248543887518 
		8 0.022471834347246259
		4 2 0.24652907281714997 3 0.59941515898235487 4 0.015696796122340262 
		8 0.13835897207815503
		4 2 0.17726865506631609 3 0.62502962485417468 4 0.020433065013193183 
		8 0.17726865506631609
		4 2 0.24539973295498058 3 0.47854355718208519 4 0.030656976907953735 
		8 0.24539973295498058
		5 2 0.38727809276970782 3 0.16151007621738461 4 0.044022981234955141 
		8 0.39118167274958338 9 0.016007177028369138
		5 2 0.39811847430041308 3 0.12631199902539697 4 0.027701242782633313 
		8 0.40693352606170174 9 0.040934757829854874
		5 2 0.40370362829915879 3 0.11242891960604016 4 0.021851063191420328 
		8 0.414640895295251 9 0.047375493608129725
		5 2 0.40796932799745367 3 0.11559339602650848 4 0.022922801612421294 
		8 0.41992580123845291 9 0.03358867312516356
		5 2 0.47868756181562577 3 0.17777836839846112 4 0.011992310787699611 
		8 0.30038613814880882 9 0.031155620849404715
		4 2 0.56731314355351037 3 0.23476495243826201 8 0.16368792202082538 
		9 0.034233981987402344
		4 2 0.98622932808355745 3 0.0016461976610439447 8 0.0062232115226220908 
		9 0.0059012627327765348
		4 2 0.98346263843923998 3 0.0021024028315890057 8 0.0082098263120096507 
		9 0.006225132417161449
		4 2 0.98680008071267999 3 0.0018407008098178179 8 0.0069917866089174562 
		9 0.0043674318685849468
		4 2 0.99023808052555184 3 0.0013289515042686475 8 0.0050834855725275302 
		9 0.0033494823976520632
		4 2 0.97484726953421019 3 0.0031667863571009187 8 0.012305554801121475 
		9 0.0096803893075674274
		4 2 0.96606726973122536 3 0.0040456514473541667 8 0.015271458126069962 
		9 0.014615620695350525
		4 2 0.59934461995583721 3 0.19562020685866174 8 0.16474271265893012 
		9 0.040292460526571053
		5 2 0.4663298151869199 3 0.13924842784098282 4 0.011964881962436478 
		8 0.342597781874245 9 0.039859093135415767
		5 2 0.41141275370082853 3 0.094989541758198903 4 0.016428840143574288 
		8 0.42828867435658591 9 0.048880190040812413
		5 2 0.40676763106754621 3 0.093409854683694254 4 0.014394165466632927 
		8 0.42091167639883031 9 0.064516672383296378
		5 2 0.40053268937438796 3 0.1072646961282829 4 0.02019718067388793 
		8 0.41349022431718824 9 0.058515209506252996
		5 2 0.39012027458365123 3 0.13809439323314782 4 0.034427029869822622 
		8 0.3995535638138305 9 0.0378047384995479
		4 2 0.34674458026201099 3 0.2632515736688214 4 0.043259265807156624 
		8 0.34674458026201099
		4 2 0.27492383314101199 3 0.41873895987154147 4 0.031413373846434597 
		8 0.27492383314101199
		4 2 0.4034829396573788 3 0.34954997739192811 4 0.025163562489662502 
		8 0.22180352046103052
		4 2 0.6939388820606498 3 0.19163104812639192 4 0.011659319849559481 
		8 0.1027707499633988
		2 2 0.73712176084518433 3 0.26287823915481567
		2 2 0.79053257223984297 3 0.20946742776015703
		2 2 0.84710216522216797 3 0.15289783477783203
		2 2 0.90673579878206889 3 0.093264201217931109
		2 2 0.92275826107925407 3 0.0772417389207459
		2 2 0.74841374158859253 3 0.25158625841140747
		4 2 0.64617452594984426 3 0.33877367858175045 4 0.0015336814302882972 
		6 0.013518114038116964
		4 2 0.50384676310981624 3 0.29130978494222648 4 0.020872234081853409 
		6 0.18397121786610374
		4 2 0.29860660404412975 3 0.36890873745143615 4 0.03387805446030441 
		6 0.2986066040441297
		5 2 0.39324308329085089 3 0.15582060329601183 4 0.043341422634426911 
		6 0.39652719250146001 7 0.011067698277250239
		5 2 0.39375380459859599 3 0.12496465426956654 4 0.030330112516966969 
		6 0.4066212647466782 7 0.044330163868192413
		5 2 0.39595800243503521 3 0.11011580385224394 4 0.022205150835586766 
		6 0.4107795328949711 7 0.060941509982163029
		5 2 0.40548074291962349 3 0.087112168288969644 4 0.011783503059904075 
		6 0.4213817155250601 7 0.074241870206442712
		5 2 0.40892758398836521 3 0.07833750021049421 4 0.0080644271781399289 
		6 0.42515124079346717 7 0.07951924782953354
		5 2 0.40883306283490473 3 0.091689662365098651 4 0.014480300490197596 
		6 0.42458200372474947 7 0.06041497058504966
		5 2 0.45415109556361755 3 0.11389405634473171 4 0.0114379235182985 
		6 0.37567913910575351 7 0.044837785467598805
		1 2 1
		4 2 0.98092665222861752 3 0.0023441954305281837 8 0.0089957371799351104 
		9 0.0077334151609192723
		4 2 0.92419612760929037 3 0.0089929244620673629 8 0.033852455671161366 
		9 0.032958492257480924
		4 2 0.61112937248475063 3 0.14343114174358232 8 0.18799986888105796 
		9 0.057439616890609259
		4 2 0.43158436615433204 3 0.036120481160880694 8 0.42357265431087149 
		9 0.1087224983739157
		4 2 0.41241576800503926 3 0.047250381126790017 8 0.39711139642765547 
		9 0.14322245444051521
		4 2 0.40610299497674412 3 0.054907890620368813 8 0.41014828236802237 
		9 0.12884083203486471
		5 2 0.40657622961753825 3 0.070999398081225656 4 0.0053828949970959918 
		8 0.42677118747108111 9 0.090270289833058986
		5 2 0.39815023906487407 3 0.088459537772080293 4 0.013492500995633776 
		8 0.41893567453432046 9 0.080962047633091325
		5 2 0.39570943131258035 3 0.11972331839611949 4 0.029232721313425698 
		8 0.41016457160573622 9 0.04516995737213831
		5 2 0.39774642531685128 3 0.14499536607379115 4 0.034981794456101792 
		8 0.40126230112466538 9 0.021014113028590416
		5 2 0.54535861250272299 3 0.10017655266809369 4 0.021670131509240891 
		8 0.3102060641110036 9 0.022588639208938808
		5 2 0.78539715056716919 3 0.046152328836295095 4 0.0098165685500011483 
		8 0.14714620276971818 9 0.01148774927681649
		2 2 0.99808082214080185 8 0.0019191778591981241
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 0.99999999999999989
		5 2 0.90984685135261567 3 0.019417674712805571 4 0.0041346229870752498 
		6 0.061795969207528667 7 0.004804881739974733
		5 2 0.63655442886011482 3 0.071053940915814962 4 0.014039958693722154 
		6 0.25371973519666996 7 0.024631936333678179
		5 2 0.40933681257614629 3 0.11450287783396423 4 0.022463776686341915 
		6 0.4129574167903024 7 0.040739116113245162
		5 2 0.40272739846614242 3 0.082519931294916776 4 0.013196119437691356 
		6 0.42473219137972851 7 0.076824359421520869
		5 2 0.4008826969435948 3 0.062631137977999254 4 0.0042692167305260114 
		6 0.43098349773487632 7 0.10123345061300351
		4 2 0.39931345009944957 3 0.054576668975097511 6 0.40977755576887254 
		7 0.13633232515658045
		4 2 0.41060224050663757 3 0.05238537458174846 6 0.39290213570432536 
		7 0.14411024920728868
		4 2 0.41295150318846807 3 0.050153732413979663 6 0.37694279027483091 
		7 0.15995197412272136
		4 2 0.42049123737086547 3 0.048005555234965316 6 0.37905700461539094 
		7 0.15244620277877838
		4 2 0.43617547199719897 3 0.036401039283684378 6 0.43062659207864895 
		7 0.096796896640467728
		1 2 1
		4 2 0.98684787021884657 3 0.0016015908548823806 8 0.0061158419012813606 
		9 0.0054346970249895916
		1 2 1
		4 0 0.0097385176480879639 1 0.019123046339589535 2 0.9691542493942441 
		7 0.0019841866178685716
		4 0 0.032174679999793385 1 0.064526869420137967 2 0.8965021751878961 
		7 0.0067962753914311159
		1 2 1
		1 2 1
		1 2 1
		4 2 0.9130796761870652 3 0.010296478695306976 8 0.038727421390632503 
		9 0.037896423726995324
		4 2 0.5935341601181644 3 0.069431159341079657 8 0.23903046262967748 
		9 0.098004217911078551
		4 2 0.44190132946209071 3 0.035189850476939649 8 0.37208303507906204 
		9 0.15082578498190757
		4 2 0.39478089862541932 3 0.043453277417752657 8 0.33820599785338634 
		9 0.22355982610344172
		4 2 0.92751869226271211 3 0.0070637246840061342 8 0.027342933520933962 
		9 0.038074649532347828
		4 2 0.56943171082613242 3 0.040810980549383313 8 0.21543942534791985 
		9 0.17431788327656444
		4 2 0.4573517306375951 3 0.032787264535314588 8 0.25550692365521738 
		9 0.25435408117187303
		4 2 0.36018190090584262 3 0.036086833983354459 8 0.27641454188415787 
		9 0.32731672322664507
		4 2 0.88698162998962393 3 0.0065615727139253233 8 0.028748903686370855 
		9 0.07770789361007982
		4 2 0.48984673602077405 3 0.024805865296389666 8 0.16862978722527289 
		9 0.31671761145756339
		4 2 0.39932741771940405 3 0.026414811698721365 8 0.20081281381211255 
		9 0.37344495676976208
		4 2 0.32120338929916004 3 0.028561431429010992 8 0.21863439759026526 
		9 0.43160078168156374
		4 2 0.79238614874158753 3 0.0082714252269235431 8 0.0412420641082131 
		9 0.15810036192327576
		4 2 0.4281499769487746 3 0.018780189011234211 8 0.13446092393973227 
		9 0.41860891010025886
		4 2 0.36089613941693977 3 0.020612917426974131 8 0.1533025998348557 
		9 0.46518834332123049
		4 2 0.29044282873892263 3 0.022622631011260792 8 0.17303620631846658 
		9 0.51389833393135009
		4 2 0.45834709528038386 3 0.035730478811718931 6 0.37749350755271693 
		7 0.12842891835518028
		4 2 0.48991060397333652 3 0.033661621544063991 6 0.26106118603115247 
		7 0.21536658845144704
		4 2 0.47027696733084912 3 0.027113652566762202 6 0.20562290015929707 
		7 0.29698647994309163
		4 2 0.4727526151667667 3 0.022432428362082549 6 0.16574738192007732 
		7 0.3390675745510735
		4 2 0.39322004629249374 3 0.048757042871262465 8 0.36688709493746485 
		9 0.19113581589877904
		4 2 0.39460011220224012 3 0.05346420514693731 8 0.40126343536440817 
		9 0.15067224728641437
		1 2 0.40152948509968706;
	setAttr ".wl[345:496].w"
		4 3 0.067125114113233963 4 0.0042902606847203166 8 0.42700445131356646 
		9 0.10005068878879232
		5 2 0.39806945438918373 3 0.091264076474481398 4 0.017403931500646907 
		8 0.42129363321512781 9 0.071968904420560226
		5 2 0.40716429341842203 3 0.11016374297178969 4 0.021914005807135366 
		8 0.41445639941145801 9 0.046301558391194805
		5 2 0.55469536412449405 3 0.068339748025036048 4 0.010394447403090935 
		8 0.32276631697941155 9 0.043804123467967256
		4 2 0.78862050281898799 3 0.021468639421058269 8 0.16093861160199405 
		9 0.028972246157959711
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 0.99999999999999989
		4 2 0.91292105385656397 3 0.0095487714460756636 6 0.066055072217084135 
		7 0.011475102480276077
		5 2 0.64361254686651692 3 0.041823166128203096 4 0.0036378437906447471 
		6 0.266496596626209 7 0.044429846588426379
		5 2 0.42356282989933997 3 0.069562965860319931 4 0.0065809723573995822 
		6 0.42982550276394133 7 0.070467729118999248
		4 2 0.41688730420693121 3 0.044531818014367806 6 0.38440738662942647 
		7 0.15417349114927459
		4 2 0.39745137968647432 3 0.043874672081058982 6 0.37666727968073926 
		7 0.18200666855172748
		4 2 0.39091713959741259 3 0.048063423646577626 6 0.36569157567460214 
		7 0.19532786108140762
		4 2 0.4052963352489577 3 0.047016292292240927 6 0.35617394133599173 
		7 0.19151343112280966
		4 2 0.41306493240572106 3 0.045776121719555952 6 0.34629257110287592 
		7 0.1948663747718471
		4 2 0.42322476335012527 3 0.043869161194709953 6 0.34139557503617407 
		7 0.1915105004189907
		4 2 0.39604022622262708 3 0.035619197701802552 6 0.27302550266473724 
		7 0.29531507341083318
		4 2 0.40646164123541384 3 0.038043744625106277 6 0.29130655362138302 
		7 0.26418806051809685
		4 2 0.37958019153689387 3 0.037126353846172952 6 0.28781998171911605 
		7 0.295473472897817
		4 2 0.37137040805173638 3 0.037020174178711847 6 0.29141998328945645 
		7 0.30018943448009539
		4 2 0.39201595483542861 3 0.035046694451680523 6 0.2929071882386739 
		7 0.28003016247421691
		4 2 0.44375801841600054 3 0.034961159808112444 6 0.29775620434662292 
		7 0.22352461742926408
		4 2 0.47595993400921399 3 0.038584124871381804 6 0.33000716836045607 
		7 0.15544877275894808
		4 2 0.7418572160490694 3 0.02304891254573322 6 0.19763739397850771 
		7 0.037456477426689706
		4 2 0.90665903581007501 3 0.0083341772627545212 6 0.071463027676360077 
		7 0.013543759250810448
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		4 2 0.96593633008975521 3 0.0030414187805311208 8 0.02607986856298718 
		9 0.0049423825667264257
		4 2 0.87828039573563355 3 0.010867892136810579 8 0.093191112088564829 
		9 0.017660600038990983
		4 2 0.64565206032456268 3 0.031638413635732672 8 0.27129630238465169 
		9 0.051413223655052909
		4 2 0.42897682737837162 3 0.046779268299136277 8 0.40069092140072665 
		9 0.12355298292176531
		4 2 0.39522092733839054 3 0.045375041128759418 8 0.39422102530126307 
		9 0.16518300623158694
		4 2 0.37170197140842876 3 0.03966366422264872 8 0.30333019126589567 
		9 0.28530417310302686
		4 2 0.35631957156599448 3 0.042773473332697383 8 0.32870923800920454 
		9 0.27219771709210366
		4 2 0.37340161705484942 3 0.04525262952676181 8 0.35876897701724314 
		9 0.22257677640114565
		4 2 0.36392554485218492 3 0.028147699323719237 6 0.21669050666820314 
		7 0.39123624915589272
		4 2 0.35790075973442792 3 0.029548288227116332 6 0.22878931474688052 
		7 0.38376163729157525
		4 2 0.33829752511176348 3 0.030428166973282083 6 0.23848253784850657 
		7 0.39279177006644783
		4 2 0.34692919246876808 3 0.030570197717798814 6 0.24580126910555095 
		7 0.37669934070788219
		4 2 0.38666481740600728 3 0.030230341987283402 6 0.25275172378684591 
		7 0.33035311681986346
		4 2 0.46729681117207533 3 0.029224389103598574 6 0.24848277422050363 
		7 0.2549960255038225
		4 2 0.56036063616270926 3 0.02693106682536452 6 0.23016288691980824 
		7 0.18254541009211794
		4 2 0.86310595742538399 3 0.0089827431378074855 6 0.077113112752964064 
		7 0.050798186683844455
		4 2 0.98460169687230004 3 0.0013748753178803108 6 0.011789136443295614 
		7 0.0022342913665239243
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		4 2 0.92233150762922678 3 0.0069347316943369902 8 0.059464645995349313 
		9 0.011269114681086795
		4 2 0.72542704319170581 3 0.021658200283955004 8 0.18556825921943626 
		9 0.067346497304902928
		4 2 0.42825991575022221 3 0.040618819071242485 8 0.34721924518678038 
		9 0.18390201999175487
		4 2 0.39484522331933264 3 0.038017193892989048 8 0.32508288270929037 
		9 0.24205470007838797
		4 2 0.35590489607284564 3 0.035440062684104413 8 0.29248236334328043 
		9 0.31617267789976949
		4 2 0.31955569819781027 3 0.034391201944926265 8 0.26828531555351404 
		9 0.37776778430374947
		4 2 0.32135351631295989 3 0.031597452652067544 8 0.24421107152766608 
		9 0.40283795950730655
		4 2 0.2645509223115331 3 0.023933479896970904 8 0.1872629325634956 
		9 0.5242526652280004
		4 2 0.28028513358747603 3 0.026317600319042105 8 0.20954226767492998 
		9 0.48385499841855195
		4 2 0.31938607557188836 3 0.028562573170614967 8 0.23787003037805518 
		9 0.41418132087944148
		4 2 0.40553054797064075 3 0.029880157007925859 8 0.25260911153812293 
		9 0.31198018348331041
		4 2 0.50423817154982598 3 0.027120970193353432 8 0.23117700958749096 
		9 0.23746384866932962
		4 2 0.7862778809187343 3 0.012281678037299478 8 0.10508875811945569 
		9 0.096351682924510351
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		4 2 0.94789696541524415 3 0.0015700143931090843 6 0.01368320627570334 
		7 0.036849813915943455
		4 2 0.62359884491808315 3 0.019863247788638627 6 0.16999205614817714 
		7 0.18654585114510105
		4 2 0.4677237459431382 3 0.027148145822650457 6 0.2306942329206563 
		7 0.27443387531355501
		4 2 0.3911807053365568 3 0.026029103140778401 6 0.2183280090258809 
		7 0.36446218249678392
		4 2 0.32536796887334579 3 0.025292671675843516 6 0.20603814383145141 
		7 0.44330121561935931
		4 2 0.30546099295585233 3 0.025692663407165296 6 0.20339796904320573 
		7 0.46544837459377658
		4 2 0.31895092604402631 3 0.024117727316012621 6 0.18799663110991882 
		7 0.46893471553004229
		4 2 0.35032821100556316 3 0.024015839259637056 6 0.18449854190651696 
		7 0.44115740782828278
		1 2 1
		1 2 1
		3 2 0.99620226450798799 8 0.002303487211073233 9 0.0014942482809387843
		4 2 0.97504396260586867 3 0.0031082307990305492 8 0.012011018511106945 
		9 0.0098367880839938769
		4 2 0.94595096903374998 3 0.0064283236268564354 8 0.024232643321617606 
		9 0.023388064017775972
		4 2 0.59282683863820818 3 0.17628672881215338 8 0.18104941085522264 
		9 0.049837021694415916
		5 2 0.45556495803390634 3 0.097752731143598129 4 0.0089509217076670158 
		8 0.3841269631939726 9 0.053604425920855819
		5 2 0.41476037922076431 3 0.071530965488118894 4 0.0084812800979317121 
		8 0.43654330020626853 9 0.068684074986916588
		5 2 0.41026802073965518 3 0.071257140682276052 4 0.0052458390377073082 
		8 0.42771348139420451 9 0.08551551814615696
		5 2 0.40418607859750577 3 0.092369293054468213 4 0.013959831866696772 
		8 0.41934025813156289 9 0.070144538349766444
		5 2 0.39416892394106551 3 0.1132664687850965 4 0.023805861233200609 
		8 0.40906428260249589 9 0.059694463438141526
		5 2 0.3927270701496407 3 0.14313916859693138 4 0.038572634110161257 
		8 0.4004216640257563 9 0.025139463117510412
		5 2 0.39301660669798677 3 0.16477107461027646 4 0.041299280841329479 
		8 0.39393273485900115 9 0.0069803029914061784
		4 2 0.54089903424372077 3 0.13249206484225162 4 0.033278295186694881 
		8 0.29333060572733277
		5 2 0.78483363605235734 3 0.058641132412232587 4 0.01434038078816796 
		8 0.13967051023001978 9 0.0025143405172222857
		1 2 1
		1 2 1
		1 2 1
		1 2 0.99999999999999989
		1 2 1
		1 2 1
		5 2 0.88269291166251718 3 0.032360630518405264 4 0.0079602148690318311 
		6 0.075899063414209669 7 0.0010871795358359988
		5 2 0.62621553991882684 3 0.10446316780577293 4 0.025855249103046343 
		6 0.24098474863679809 7 0.0024812945355558538
		5 2 0.39682555667004682 3 0.15402586774226143 4 0.036432115466720309 
		6 0.39812255925654927 7 0.014593900864422088
		5 2 0.39977952743057354 3 0.11342127859321206 4 0.025349867891870884 
		6 0.41291984193490028 7 0.048529484149443136
		5 2 0.39690672689907519 3 0.096982258217669676 4 0.017926512874417665 
		6 0.41667067425612897 7 0.07151382775270855
		5 2 0.40044229937468717 3 0.074761287985084024 4 0.007333023867576653 
		6 0.42381218842210022 7 0.09365120035055198
		5 2 0.41137864609477037 3 0.063502523702757885 4 0.0021704027992898527 
		6 0.43042756015420025 7 0.092520867248981661
		4 2 0.41281406737719084 3 0.055457837403988235 6 0.41407993923645742 
		7 0.11764815598236351
		5 2 0.41378000274587906 3 0.06414175950943013 4 0.0043503590797691295 
		6 0.43494991956184009 7 0.082777959103081708
		5 2 0.44328311640808815 3 0.077377940888489968 4 0.0073149013081454314 
		6 0.41247052106690985 7 0.059553520328366638
		4 2 0.59444634236021821 3 0.17647322275995467 6 0.18620416200002399 
		7 0.042876272879803216
		4 2 0.959587967131038 3 0.0055149663554773755 6 0.01985548943241491 
		7 0.015041577081069698
		4 2 0.95414961551329314 3 0.005908307679635131 6 0.022336420812898612 
		7 0.017605655994173193
		4 2 0.98647965931224602 3 0.0017501124941627655 6 0.0066023202500867604 
		7 0.0051679079435044042
		1 2 1
		1 2 1
		3 0 0.0010798787837435484 1 0.00188055236815479 2 0.99703956884810163
		1 2 1
		1 2 1
		1 2 1
		4 2 0.99194723158716214 3 0.0010369278778122333 6 0.0039210698462022776 
		7 0.0030947706888232928
		4 2 0.90967392057024654 3 0.011276130943502143 6 0.042986867121125552 
		7 0.036063081365125781
		4 2 0.71231156202341406 3 0.05828971176801296 6 0.1526299421446308 
		7 0.076768784063942219
		4 2 0.48190776190380025 3 0.035122054418537163 6 0.31899872157642517 
		7 0.16397146210123742
		4 2 0.41873996648716971 3 0.040692406737252287 6 0.31171609603165945 
		7 0.22885153074391856
		4 2 0.41318657394428093 3 0.041081570236418161 6 0.31342326363899198 
		7 0.23230859218030894
		4 2 0.3979747015574282 3 0.041464148684710496 6 0.3185338658573324 
		7 0.24202728390052886
		4 2 0.38236015070461615 3 0.041425535741088385 6 0.3207619316478359 
		7 0.25545238190645958
		4 2 0.39485454722471314 3 0.038826546083945118 6 0.32994094527527695 
		7 0.23637796141606482
		4 2 0.43037171049190326 3 0.039109338173124841 6 0.33459676940336891 
		7 0.19592218193160293
		4 2 0.44016154368705246 3 0.044832170024604177 6 0.38383429438276406 
		7 0.13117199190557932
		4 2 0.66976746924669406 3 0.029485622664300187 6 0.25283021971831304 
		7 0.047916688370692795
		4 2 0.91951525043056881 3 0.0071862785614169467 6 0.061620146480402357 
		7 0.011678324527611904
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		4 2 0.94697776158266755 3 0.0047341590654556443 8 0.040594950939902008 
		9 0.0076931284119748427
		4 2 0.81816219928630307 3 0.016235622983617023 8 0.13921887908412395 
		9 0.026383298645955931
		4 2 0.58603877788418202 3 0.037300689678943358 8 0.31681998201222838 
		9 0.059840550424646255
		5 2 0.41620067500579783 3 0.082176089253192183 4 0.011415477822744905 
		8 0.42505132319383709 9 0.065156434724427947
		5 2 0.40151544117475313 3 0.066903842149820369 4 0.0070843637330921319 
		8 0.43071084507868079 9 0.093785507863653583
		4 2 0.38763966559100538 3 0.052188397714942172 8 0.39632407261178515 
		9 0.16384786408226737
		3 2 0.37576337195280368 3 0.048054550019101812 8 0.36445001692523055;
	setAttr ".wl[496:669].w"
		1 9 0.21173206110286405
		4 2 0.38361898723098903 3 0.044173103746387422 8 0.33464655546381306 
		9 0.2375613535588105
		4 2 0.38103079792278299 3 0.039502439335824979 8 0.30302218804966768 
		9 0.27644457469172423
		4 2 0.45414336730621174 3 0.034085570495335116 8 0.3109858063294787 
		9 0.2007852558689745
		4 2 0.56603057639578702 3 0.053389550184929344 8 0.24954731936998306 
		9 0.13103255404930067
		4 2 0.93002469151421674 3 0.0081465217097191536 8 0.030679743883364159 
		9 0.031149042892699833
		1 2 1
		1 2 1
		1 2 1
		4 2 0.26332639345489239 3 0.65081906173947635 6 0.078263449377692529 
		7 0.0075910954279387989
		4 2 0.20819589677111142 3 0.57793397389160373 4 0.01700100831391043 
		6 0.1968691210233745
		4 2 0.19310931079951069 3 0.59565842506012523 4 0.018122953340853527 
		6 0.19310931079951063
		4 2 0.18818383329422064 3 0.60182304637973938 4 0.021809287031819287 
		6 0.18818383329422064
		4 2 0.16077776533566396 3 0.65782602537834234 4 0.020618443950329732 
		6 0.16077776533566396
		4 2 0.10115286445056051 3 0.78442058675116511 4 0.013273684347713852 
		6 0.10115286445056049
		4 2 0.04889628064015282 3 0.8961684328393974 4 0.0060390058802969743 
		6 0.048896280640152799
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 0.99999999999999989
		1 3 0.99999999999999989
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		4 2 0.046808336200045146 3 0.90045304597033604 4 0.0059302816295737047 
		8 0.046808336200045146
		4 2 0.099869999901073619 3 0.78684225834397503 4 0.013417741853877832 
		8 0.099869999901073619
		4 2 0.11427175163217043 3 0.75819718514600198 4 0.013259311589657079 
		8 0.11427175163217043
		4 2 0.1014542044468187 3 0.78811233198414254 4 0.0089792591222199823 
		8 0.10145420444681875
		4 2 0.12312083816118659 3 0.83654414896507512 8 0.036205150427629916 
		9 0.0041298624461084494
		3 2 0.18593296602574488 3 0.80742005358674662 8 0.0066469803875085281
		1 3 1
		2 2 0.21335800740669902 3 0.78664199259330092
		2 2 0.30521749376920065 3 0.69478250623079929
		2 2 0.34960627555847168 3 0.65039372444152832
		2 2 0.6480109691619873 3 0.3519890308380127
		2 2 0.54258596552622407 3 0.45741403447377599
		2 2 0.99732820576020575 8 0.0026717942397942278
		3 2 0.99495557735698614 8 0.0029361691493719742 9 0.0021082534936419581
		2 2 0.47606801986694336 3 0.52393198013305664
		2 2 0.48919863122944879 3 0.51080136877055116
		4 2 0.38063909226099613 3 0.601389207919095 8 0.0161315950848165 
		9 0.0018401047350923134
		5 2 0.22565171130053843 3 0.68458307401614538 4 0.0018425246784952904 
		8 0.081051925464955946 9 0.0068707645398649536
		4 2 0.18403698444801353 3 0.61563773846552505 4 0.016288292638447676 
		8 0.18403698444801364
		4 2 0.18234831457288572 3 0.61414492105157392 4 0.021158449802654657 
		8 0.18234831457288572
		4 2 0.15068839792305849 3 0.67815007146333917 4 0.020473132690543985 
		8 0.15068839792305849
		4 2 0.091475544633253497 3 0.80562117352410245 4 0.011427737209390583 
		8 0.091475544633253497
		4 2 0.031818304126094953 3 0.9327460559472226 4 0.0036173358005875469 
		8 0.031818304126094953
		3 2 0.017826205890530536 3 0.97527371040565025 8 0.006900083703819255
		3 2 0.055219387469114152 3 0.94108800039672669 8 0.003692612134159245
		2 2 0.11658801896104516 3 0.88341198103895491
		2 2 0.12985730344205326 3 0.87014269655794674
		2 2 0.12178463307238288 3 0.87821536692761715
		2 2 0.088245233920224514 3 0.91175476607977546
		2 2 0.07296949364234126 3 0.92703050635765871
		1 3 1
		2 2 0.03637438151600441 3 0.96362561848399564
		4 2 0.040919730059810429 3 0.94679769131071501 4 0.0012515159935319548 
		6 0.011031062635942583
		4 2 0.046237373435688053 3 0.90227944732881593 4 0.0052458057998080176 
		6 0.046237373435688039
		4 2 0.1022576799669272 3 0.78308347454876648 4 0.012401165517379149 
		6 0.10225767996692717
		4 2 0.15237616881933191 3 0.67522759173694435 4 0.020020070624391914 
		6 0.15237616881933189
		4 2 0.20836401679988259 3 0.55627247990455353 4 0.026999486495681263 
		6 0.20836401679988259
		4 2 0.25499042496380719 3 0.46043024528001919 4 0.029588904792366488 
		6 0.25499042496380719
		4 2 0.2965581161790084 3 0.37748975193836848 4 0.02939401570361478 
		6 0.2965581161790084
		4 2 0.31268460372099594 3 0.35380111725528318 4 0.02691009133770186 
		6 0.30660418768601905
		4 2 0.41755898086525117 3 0.44630071143015709 6 0.12410304083987107 
		7 0.012037266864720739
		5 2 0.50289112173155404 3 0.2278726005506124 4 0.0078694096056892218 
		6 0.23820891748746059 7 0.023157950624683881
		5 2 0.42078585943965535 3 0.15001855825627153 4 0.025000703272154541 
		6 0.38653812253777808 7 0.017656756494140509
		5 2 0.40225323579096584 3 0.13909499826698948 4 0.030847706006499276 
		6 0.40842099463726278 7 0.019383065298282657
		5 2 0.39469015410134128 3 0.15385168286936432 4 0.038133661959421992 
		6 0.39784774840201886 7 0.015476752667853585
		4 2 0.36581662989133118 3 0.22135216258117635 4 0.047014577636161334 
		6 0.36581662989133118
		4 2 0.29228973224786708 3 0.37657799136228642 4 0.038842544141979407 
		6 0.29228973224786703
		4 2 0.23482755468217578 3 0.50206094714423 4 0.028283943491418499 
		6 0.2348275546821757
		4 2 0.24713066962496852 3 0.5406915499723226 4 0.021619555115965198 
		6 0.19055822528674363
		4 2 0.39877466573247167 3 0.47964396700679301 4 0.01238836161627749 
		6 0.10919300564445776
		4 2 0.43896164053955905 3 0.54801353871519765 4 0.0013271457050917468 
		6 0.011697675040151572
		2 2 0.41614319168767705 3 0.58385680831232289
		2 2 0.41568914388273187 3 0.58431085611726818
		2 2 0.46073620205156618 3 0.53926379794843382
		2 2 0.5099468164153359 3 0.4900531835846641
		2 2 0.49840481898219391 3 0.50159518101780609
		2 2 0.4416545033454895 3 0.5583454966545105
		4 2 0.3694272219605198 3 0.59079078469411173 4 0.0040534012207180661 
		8 0.035728592124650474
		4 2 0.27525588918999777 3 0.60939337773906399 4 0.011753126551032896 
		8 0.10359760651990538
		4 2 0.15981944161424266 3 0.67591905853844148 4 0.016736661690573768 
		8 0.14752483815674203
		1 2 1
		4 2 0.89102978696329838 3 0.063615076322437819 8 0.038506322158534674 
		9 0.0068488145557291805
		4 2 0.52496919281711496 3 0.29810047675368095 8 0.15528029155240283 
		9 0.021650038876801392
		5 2 0.40189828394792426 3 0.30963232076101804 4 0.01823911784368951 
		8 0.26366187333334834 9 0.0065684041140199262
		4 2 0.29789933529236934 3 0.37742370814897019 4 0.026777621266290817 
		8 0.29789933529236945
		4 2 0.28728115628067374 3 0.39210354920627721 4 0.033334138232375271 
		8 0.28728115628067374
		4 2 0.25023202511316289 3 0.46535591563892426 4 0.034180034134749959 
		8 0.25023202511316289
		4 2 0.19451661265001213 3 0.5869626273634202 4 0.024004147336555565 
		8 0.19451661265001213
		1 2 1
		1 2 1
		1 2 1
		4 2 0.81456496297811232 3 0.0092735963842477554 8 0.079328480116850675 
		9 0.096832960520789157
		1 2 0.99999999999999989
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		3 2 0.96702385220181553 6 0.0086809949423991162 7 0.024295152855785405
		4 2 0.64715929481070189 3 0.019040944078753244 6 0.16305474369868969 
		7 0.17074501741185516
		4 2 0.48000167319866516 3 0.028217416982281234 6 0.24004965032298123 
		7 0.25173125949607233
		4 2 0.39399078972908674 3 0.027495908042644582 6 0.23054199108426268 
		7 0.34797131114400603
		4 2 0.33162328332179658 3 0.02732743281242701 6 0.22082172762484198 
		7 0.42022755624093439
		4 2 0.3169757967245091 3 0.026367429390989839 6 0.20799573150159256 
		7 0.44866104238290849
		4 2 0.33392283846680676 3 0.025646688888850765 6 0.19963525033717783 
		7 0.44079522230716467
		4 2 0.36920649872517042 3 0.025388833954593449 6 0.19471804885301841 
		7 0.41068661846721766
		4 2 0.47781682697908046 3 0.023577769357872213 6 0.17546043815726425 
		7 0.32314496550578309
		4 2 0.59686340509884006 3 0.023561297959164222 6 0.14740248781621701 
		7 0.23217280912577865
		4 2 0.84346023154149996 3 0.008817961070901768 6 0.044722483683041402 
		7 0.1029993237045569
		3 2 0.99400376823681935 6 0.0012816960874852173 7 0.004714535675695429
		3 0 0.0024509479560705298 1 0.0051554964123723948 2 0.99239355563155707
		4 0 0.03774785752687583 1 0.073361104040614911 2 0.88132034888487332 
		7 0.0075706895474862267
		4 0 0.058322249630098369 1 0.10511449085287536 2 0.82634321918865539 
		7 0.010220040328046413
		4 0 0.13882179958637975 1 0.23351863015938698 2 0.60660968264857473 
		7 0.021049887604496866
		4 0 0.075381202458389335 1 0.1353430159686152 2 0.77616468456728305 
		7 0.013111097004520447
		4 2 0.80275577919745367 3 0.0084644717648874185 8 0.041019882666868485 
		9 0.14775986637079042
		3 2 0.99532192638498962 8 0.0029336436162393678 9 0.0017444299987708957
		2 2 0.58035758629315948 3 0.41964241370684058
		2 2 0.29571111865021621 3 0.70428888134978374
		1 3 1
		2 2 0.30741343706889013 3 0.69258656293110987
		2 2 0.5313894613610658 3 0.46861053863893426
		4 2 0.9906909542690685 3 0.0012320068380625409 8 0.0047524046919365974 
		9 0.0033246342009323922
		4 2 0.98248375140923128 3 0.0022886197054413971 8 0.0088624959511027952 
		9 0.0063651329342246177
		4 2 0.98169481711450124 3 0.0023591887459519789 8 0.0091739221712145106 
		9 0.0067720719683322028
		4 2 0.9881325678953522 3 0.001530416243309612 8 0.005950056852280507 
		9 0.0043869590090577261
		3 2 0.99635963916615755 8 0.0020831085866670784 9 0.0015572522471753822
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		4 0 0.010445466569552758 1 0.021991833358054894 2 0.96518588290542562 
		7 0.0023768171667029729
		1 2 1
		2 2 0.56347614020219439 3 0.4365238597978055
		2 2 0.28220615533249516 3 0.71779384466750495
		1 3 1
		2 2 0.3493324903634708 3 0.6506675096365292
		2 2 0.53157817515425621 3 0.46842182484574379
		1 2 1
		4 2 0.98022127755265931 3 0.0024097607473075495 8 0.0092044270132324926 
		9 0.0081645346868007666
		4 2 0.96256021051768204 3 0.0045336564234384289 8 0.017259871613994379 
		9 0.015646261444885224
		4 2 0.94910743591486235 3 0.0061378766100619554 8 0.023316093063546043 
		9 0.021438594411529725
		4 2 0.94621285863996119 3 0.0064474539060606862 8 0.024410286985210795 
		9 0.022929400468767409
		4 2 0.95219408972337094 3 0.005708659752537054 8 0.021567734682570703 
		9 0.020529515841521222
		4 2 0.97673587712593024 3 0.0027702698030017902 8 0.010450028559559886 
		9 0.010043824511508178
		1 2 1
		1 2 1
		5 1 0.001989423005415485 2 0.95565409431452075 3 0.001112471586548658 
		8 0.0064916922795876355 9 0.034752318813912192
		1 2 1
		2 2 0.41542086938090839 3 0.58457913061909161
		2 2 0.14774336893598297 3 0.85225663106401706
		1 3 1
		2 2 0.19506940439199144 3 0.80493059560800861
		2 2 0.65474627217002124 3 0.34525372782997882
		1 2 1
		1 2 1
		4 2 0.9223343677714454 3 0.027813746902799745 8 0.03805133551287506 
		9 0.011800549812879887
		4 2 0.91571983209312702 3 0.015942964259911121 8 0.041347351896914651 
		9 0.02698985175004727
		4 2 0.86669578715471884 3 0.023326879180098688 8 0.06381568933980733 
		9 0.046161644325375215
		4 2 0.84212473919478836 3 0.024867959934298182 8 0.073420008250269245 
		9 0.059587292620644328
		4 2 0.81541741221110786 3 0.023351578218114667 8 0.081412217288429733 
		9 0.079818792282347853
		4 2 0.79110463083227089 3 0.023384188041634134 8 0.087268044376837051 
		9 0.098243136749257928
		4 2 0.73363109892489575 3 0.024870333489128729 8 0.09600974460497054 
		9 0.14548882298100502
		4 2 0.58680900160256511 3 0.016642424016412725 8 0.097443443757118248 
		9 0.29910513062390393
		2 2 0.99732825944251213 8 0.0026717405574878655
		2 2 0.70222766408786663 3 0.29777233591213337
		1 2 0.40433337460813817;
	setAttr ".wl[669:850].w"
		1 3 0.59566662539186188
		2 2 0.20250371866008327 3 0.79749628133991679
		2 2 0.38476887558041056 3 0.61523112441958938
		2 2 0.99884617252770691 8 0.001153827472293109
		2 2 0.99764630921525999 8 0.0023536907847400046
		4 2 0.99349611489461043 3 0.001071199534997778 8 0.0038882824223284455 
		9 0.0015444031480634681
		3 2 0.99657028213998944 8 0.0023144273718563699 9 0.0011152904881541455
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		4 0 0.021668680464484783 1 0.04038020587020117 2 0.93392403549332237 
		7 0.0040270781716023165
		4 0 0.05100549850476415 1 0.096169471601055434 2 0.84314567998704304 
		7 0.0096793499061809916
		2 2 0.99826229268774946 8 0.0017377073122505945
		2 2 0.67262130052304514 3 0.32737869947695486
		2 2 0.32015945397673373 3 0.67984054602326627
		2 2 0.15770159728414473 3 0.84229840271585532
		2 2 0.2622619055695809 3 0.73773809443041904
		1 2 1
		2 2 0.99800373199633108 8 0.0019962680036689786
		2 2 0.99822357305567255 8 0.001776426944327543
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		4 0 0.015763664072115283 1 0.027980790391724276 2 0.95358292232335007 
		7 0.0026726232125923394
		4 0 0.042659406575759798 1 0.075447773928949857 2 0.87471303599394234 
		7 0.0071797835007756036
		4 0 0.088469597943271916 1 0.15527837510315246 2 0.74156098607154508 
		7 0.014691040880818653
		4 0 0.11229878575986256 1 0.19521020877529854 2 0.67420438629238377 
		7 0.018286619170986746
		2 2 0.99865859557241488 6 0.0013414044275851438
		2 2 0.68361844781596415 3 0.31638155218403591
		2 2 0.32229987013884387 3 0.67770012986115624
		2 2 0.15750072479473373 3 0.84249927520526624
		2 2 0.25729112756175276 3 0.74270887243824735
		1 2 1
		2 2 0.99846509557938345 6 0.0015349044206165406
		2 2 0.99865272488641477 6 0.0013472751135853026
		1 2 1
		1 2 0.99999999999999989
		1 2 1
		1 2 1
		1 2 1
		4 0 0.01752360318275201 1 0.031023415169171609 2 0.94849442741119372 
		7 0.0029585542367563944
		4 0 0.042116996966846398 1 0.074496990232537974 2 0.87628826514539448 
		7 0.007097747654914814
		4 0 0.07380864506173862 1 0.13050944965423025 2 0.783229564036105 
		7 0.01245234124745398
		4 0 0.089783726251951967 1 0.15794273699141381 2 0.73727401160904527 
		7 0.014999525147019081
		3 2 0.99548940260235819 6 0.0026224002456760867 7 0.0018881971519657864
		1 2 1
		2 2 0.43419977350044198 3 0.56580022649955808
		2 2 0.24008757495894839 3 0.75991242504105161
		2 2 0.34460772938710821 3 0.65539227061289185
		1 2 1
		3 2 0.99685296241347487 6 0.0018140410574520637 7 0.0013329965290730652
		3 2 0.99559874284266059 6 0.0025370085257336427 7 0.0018642486316057846
		2 2 0.99874800413376996 6 0.0012519958662300711
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		3 0 0.0025439659959951154 1 0.0046231817732388814 2 0.99283285223076601
		4 0 0.026222533439997982 1 0.048120012179679449 2 0.92090968438178045 
		7 0.0047477699984033754
		4 0 0.05229531597896861 1 0.096665215409862976 2 0.84144508942204366 
		7 0.0095943791888566821
		4 0 0.051959037333602451 1 0.096802942103493966 2 0.8415687092715689 
		7 0.0096693112910775317
		3 2 0.99449032901528056 6 0.0030899767358481402 7 0.0024196942488713619
		1 2 1
		2 2 0.48984131093991412 3 0.51015868906008588
		2 2 0.34266763592124289 3 0.65733236407875717
		2 2 0.3069597282965687 3 0.6930402717034313
		2 2 0.53445781158673245 3 0.46554218841326755
		1 2 1
		4 2 0.98761093433236669 3 0.0016020914741985458 6 0.0060496351597671173 
		7 0.0047373390336676912
		4 2 0.97478134073224287 3 0.0032581990094635409 6 0.012306942553670888 
		7 0.0096535177046227407
		4 2 0.97547548449975108 3 0.0031667750251322849 6 0.01196380188231789 
		7 0.0093939385927986965
		4 2 0.98334086393410169 3 0.0021498040504106235 6 0.0081234560822307511 
		7 0.00638587593325699
		3 2 0.99419807419053363 6 0.0032486710351809773 7 0.0025532547742854509
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		4 2 0.99094799942185219 3 0.0012200379848340808 6 0.0044280966552162609 
		7 0.003403865938097246
		2 2 0.73906637931551789 3 0.26093362068448211
		2 2 0.4045594206250287 3 0.5954405793749713
		2 2 0.22959469512621844 3 0.77040530487378156
		2 2 0.22270429727038879 3 0.77729570272961124
		2 2 0.51734688814553564 3 0.48265311185446436
		3 2 0.99636702248078635 6 0.0020536130635718615 7 0.0015793644556418443
		4 2 0.98534493043303928 3 0.0019383437211595864 6 0.007163092943386155 
		7 0.0055536329024149138
		4 2 0.98688945420859542 3 0.0017209824582089619 6 0.006406056957172176 
		7 0.0049835063760233986
		3 2 0.99413920992451243 6 0.0032975251047035908 7 0.0025632649707839506
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		4 0 0.0058366594878495586 1 0.011607925969984646 2 0.981337195020894 
		7 0.0012182195212518873
		4 0 0.022915392900224742 1 0.046247522374471231 2 0.92593303410247663 
		7 0.0049040506227575019
		4 0 0.019036563659822005 1 0.038419323972491419 2 0.93847015769979492 
		7 0.0040739546678336619
		4 2 0.60395265594620617 3 0.020221273048949055 8 0.10869725088661572 
		9 0.26712882011822903
		4 2 0.44716149148658901 3 0.019842243456058242 8 0.14083438077228619 
		9 0.39216188428506654
		4 2 0.36239960658933479 3 0.020570030323858415 8 0.15288148648680225 
		9 0.46414887660000459
		4 2 0.29044282873892263 3 0.022622631011260792 8 0.17303620631846658 
		9 0.51389833393135009
		4 2 0.26248176526130806 3 0.023670668467790187 8 0.18531751543128766 
		9 0.52853005083961413
		4 2 0.27768239818487223 3 0.025854105431815634 8 0.20599351039933933 
		9 0.49046998598397279
		4 2 0.31724379114876505 3 0.028272580955401298 8 0.23537880505036882 
		9 0.41910482284546491
		4 2 0.4047508167523064 3 0.029692060772621702 8 0.25087945785650301 
		9 0.31467766461856889
		4 2 0.52593459621618399 3 0.025309016496562996 8 0.21575770284510087 
		9 0.23299868444215208
		5 1 0.0015810016799641792 2 0.95943428705519884 3 0.0010961901128609336 
		8 0.0062165453953608044 9 0.031671975756603042
		1 2 1
		4 0 0.0095057187273007611 1 0.019541342534485924 2 0.96886474220932317 
		7 0.002088196528658414
		4 0 0.031568792070128776 1 0.062768217355267261 2 0.89909186242205985 
		7 0.0065711281518361208
		4 0 0.051491081277504042 1 0.096854184208931368 2 0.84192450158884968 
		7 0.0097302329237576521
		1 2 1
		1 2 1
		3 0 0.0022792312696098202 1 0.0044007507720024821 2 0.99332001795838776
		4 0 0.015451692789827706 1 0.028450760521574355 2 0.95328736197287489 
		7 0.0028101847154577459
		4 0 0.025268326917912701 1 0.045372687926065448 2 0.92497425988228432 
		7 0.0043847252733542038
		4 0 0.034222559699261149 1 0.060204107078504251 2 0.89987576091491128 
		7 0.0056975723068852166
		4 0 0.044037259963161407 1 0.076091330128808865 2 0.87280620883682214 
		7 0.0070652010707329283
		4 0 0.037205298408125538 1 0.06551199746218396 2 0.89107105308722556 
		7 0.0062116510421813143
		4 0 0.028616092571188322 1 0.051384417972920732 2 0.91502614912126901 
		7 0.0049733403344475024
		4 0 0.023441125308547132 1 0.042819429759701183 2 0.92953062900435568 
		7 0.0042088159272695731
		4 0 0.011695266545753591 1 0.022205996227925781 2 0.96384727867857078 
		7 0.0022514585476970782
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		4 2 0.87666007432054927 3 0.012122636686711293 6 0.049594293737224814 
		7 0.061622995255514658
		4 2 0.68957353714409131 3 0.037899343692505846 6 0.15089102007762717 
		7 0.12163609908577569
		1 2 1
		4 2 0.86929438586913266 3 0.011886656631946459 8 0.04641649034869301 
		9 0.072402467150227912
		4 2 0.72353698183410231 3 0.030388615103169682 8 0.1134653943924453 
		9 0.13260900867028277
		4 2 0.54894378316656056 3 0.033912906125656686 8 0.20279887851397671 
		9 0.21434443219380611
		4 2 0.43810074194536097 3 0.032489039222900286 8 0.25175273329887898 
		9 0.2776574855328599
		4 2 0.35792552789378645 3 0.03521064679761722 8 0.26974099366895388 
		9 0.33712283163964246
		4 2 0.34394821754950411 3 0.035104558677265002 8 0.27060967200653274 
		9 0.35033755176669806
		4 2 0.32640724488304845 3 0.035546296869949097 8 0.27713583729212476 
		9 0.36091062095487775
		4 2 0.35347402179306919 3 0.036201646200158324 8 0.29466909102563033 
		9 0.31565524098114217
		4 2 0.38709936153141011 3 0.038998554327830524 8 0.33398822511248916 
		9 0.23991385902827025
		4 2 0.45318659153144863 3 0.040002603867088704 8 0.34214871212683329 
		9 0.16466209247462926
		4 2 0.77533456791503363 3 0.019200141436086827 8 0.16459920677136125 
		9 0.040866083877518174
		4 2 0.94915444993210663 3 0.0045398106337455127 8 0.038928432147137204 
		9 0.0073773072870105798
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		4 2 0.98261181105889273 3 0.0015525471605220219 6 0.013312618294918485 
		7 0.0025230234856667673
		4 2 0.89676409356580256 3 0.0092176714861555865 6 0.079038721130946774 
		7 0.014979513817095131
		4 2 0.58514937705669279 3 0.029752823448004923 6 0.25468397573618479 
		7 0.13041382375911753
		4 2 0.4499330910258989 3 0.03641990023224146 6 0.31086426283564267 
		7 0.20278274590621706
		4 2 0.40622169223843596 3 0.035309952153536203 6 0.29744623728475361 
		7 0.26102211832327415
		4 2 0.37053405351605617 3 0.036022955505108943 6 0.28596747653846943 
		7 0.30747551444036547
		4 2 0.37344468437013167 3 0.035791209974915965 6 0.27770907943964857 
		7 0.31305502621530384
		4 2 0.40070428788227141 3 0.036704293325074563 6 0.28120710904015661 
		7 0.28138430975249745
		4 2 0.4308375220901749 3 0.034527264462700491 6 0.26518356727242143 
		7 0.26945164617470319
		4 2 0.52306291239790503 3 0.032881996887294276 6 0.2400068681601927 
		7 0.20404822255460794
		4 2 0.70805272363671112 3 0.027198452556113251 6 0.22312715877968164 
		7 0.041621665027493877
		5 2 0.47420513921364071 3 0.065694706364431324 4 0.0068186390000528211 
		6 0.39063771769268296 7 0.062643797729192208
		4 2 0.94023732952899397 3 0.0053360568291055911 6 0.045755059538410851 
		7 0.0086715541034896523
		1 2 1
		1 2 1
		1 2 0.99999999999999989
		1 2 1
		1 2 1
		4 2 0.96453195664217062 3 0.0031668100783454048 8 0.027155086677267331 
		9 0.0051461466022165647
		4 2 0.8103391192130518 3 0.016934116795912616 8 0.14520839520513235 
		9 0.027518368785903299
		5 2 0.61438523982445803 3 0.04792824929166143 4 0.0049092004644656793 
		8 0.28665409581923235 9 0.046123214600182302
		5 2 0.41239623637418382 3 0.10093286467993291 4 0.017921810524530471 
		8 0.41801979233220349 9 0.050729296089149181
		5 2 0.40056394095080966 3 0.087625356544704006 4 0.015512134631138401 
		8 0.42274377190718482 9 0.073554795966163197
		5 2 0.400564671656014 3 0.072062383193194704 4 0.006718793441312894 
		8 0.42549525150505546 9 0.095158900204422942
		4 2 0.40375501196832109 3 0.056524291485780781 8 0.42233188352859119 
		9 0.11738881301730685
		4 2 0.40450250851219621 3 0.054143752781337082 8 0.40477381828997128 
		9 0.13657992041649547
		4 2 0.41611691959641928 3 0.046213681409944848 8 0.4057836168245999 
		9 0.13188578216903596
		4 2 0.44079616547205736 3 0.038697078358780883 8 0.4173039008928725 
		9 0.10320285527628925
		4 2 0.59287003927919368 3 0.10706004343174234 8 0.23519660650727647 
		9 0.064873310781787499
		4 2 0.81347046716012184 3 0.03632688842545069 8 0.091843541679645382 
		9 0.058359102734782078
		4 2 0.92246320818011418 3 0.0091926504202973127 8 0.034545205792402868 
		9 0.0337989356071857
		4 2 0.95370959884761841 3 0.0055424532826523895 8 0.020970661523352106 
		9 0.019777286346377064
		4 2 0.98946947197014001 3 0.0012961058551738316 8 0.0049775202070749466 
		9 0.0042569019676112867;
	setAttr ".wl[851:919].w"
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		3 2 0.99379365250682661 6 0.0034718959139184344 7 0.0027344515792550174
		4 2 0.95979972710085493 3 0.0051755423335681609 6 0.019572098026799125 
		7 0.015452632538777834
		4 2 0.89149156058664558 3 0.014818129774347665 6 0.053308127369721396 
		7 0.040382182269285485
		4 2 0.71663733244112882 3 0.067371087447511524 6 0.15627625326177425 
		7 0.059715326849585408
		4 2 0.49828319351377187 3 0.04624079739161515 6 0.35034490027817544 
		7 0.1051311088164376
		4 2 0.43536868307111898 3 0.043074691254104638 6 0.38185467737358342 
		7 0.13970194830119304
		4 2 0.41294185902248548 3 0.050525932850223269 6 0.37954878375919798 
		7 0.15698342436809332
		4 2 0.40773923381879423 3 0.051220129911174243 6 0.38517828678872057 
		7 0.15586234948131103
		4 2 0.39668955327381616 3 0.052541241183577787 6 0.3960004255405144 
		7 0.15476878000209171
		4 2 0.40081211961277835 3 0.048912739099033126 6 0.42914081468022425 
		7 0.12113432660796426
		5 2 0.41440477106313672 3 0.061352062362469102 4 0.004186171892412589 
		6 0.43288344684711905 7 0.087173547834862614
		4 2 0.97806802639716472 3 0.0030466983825955763 6 0.010807802172413533 
		7 0.0080774730478260642
		4 2 0.71291650730077527 3 0.11603430613205022 6 0.1376454693312355 
		7 0.033403717235939046
		4 2 0.96313122965524589 3 0.0047488458620022428 6 0.017955689501692768 
		7 0.014164234981059013
		4 2 0.98663090217832961 3 0.0017373726813958163 6 0.0065295652683829523 
		7 0.0051021598718917266
		4 2 0.96984587107828391 3 0.0038919626439678015 6 0.014705693417761928 
		7 0.011556472859986448
		1 2 1
		3 2 0.99567452051245731 6 0.0024380719814029671 7 0.0018874075061396914
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1.0000000000000002
		3 2 0.9964678437320037 8 0.0022991185178968475 9 0.001233037750099407
		1 2 1
		4 2 0.97748703108849155 3 0.0028620847051768279 8 0.011176363524016851 
		9 0.0084745206823148064
		4 2 0.98823739753178064 3 0.0015758267239700911 8 0.0060565394273164866 
		9 0.0041302363169328747
		5 2 0.4946936544186547 3 0.1274517514366344 4 0.0070804316047755915 
		6 0.32391386755763635 7 0.046860294982298926
		5 2 0.41448077839512082 3 0.08553142976438427 4 0.013741473663095059 
		6 0.43440955515382984 7 0.051836763023570112
		5 2 0.40827103029441092 3 0.092100615026630639 4 0.014442206437189841 
		6 0.42359776101720015 7 0.061588387224568435
		5 2 0.40431482011899128 3 0.096681759316923133 4 0.015560064775560167 
		6 0.41809203753695956 7 0.065351318251565996
		5 2 0.39588295017569886 3 0.11561788657720144 4 0.024347369315597674 
		6 0.40904467086190216 7 0.055107123069599917
		5 2 0.39288996472781273 3 0.133964457177769 4 0.034262626172287501 
		6 0.403331557464712 7 0.035551394457418714
		5 2 0.39458029360056063 3 0.15374399285235663 4 0.039818057078488969 
		6 0.39771927114133632 7 0.014138385327257287
		5 2 0.47364210858620748 3 0.14629300112851792 4 0.036114198260071007 
		6 0.33986648197975994 7 0.0040842100454435235
		5 2 0.69532685248051784 3 0.081573115825701079 4 0.019774396961574205 
		6 0.19870026385179612 7 0.0046253708804108373
		5 2 0.9135125730511604 3 0.022973630501756374 4 0.0055469759222683684 
		6 0.056520958768175832 7 0.0014458617566390146
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		4 2 0.97567260646717968 3 0.0063365763702192103 4 0.0014941240612883014 
		8 0.016496693101312705
		5 2 0.78575703869529245 3 0.05545400171439864 4 0.013211223967047721 
		8 0.1409371767441967 9 0.0046405588790644509
		5 2 0.59487003579327036 3 0.1126498846148065 4 0.027814397647902181 
		8 0.26155955955313576 9 0.0031061223908851973
		4 2 0.35949206477124807 3 0.24023157173399273 4 0.040784298723511206 
		8 0.35949206477124807
		4 2 0.97678473765176688 3 0.0027697862898719517 8 0.010459388228632143 
		9 0.009986087829729191
		4 2 0.97012132519252148 3 0.0036363763709997823 8 0.013881624851888433 
		9 0.012360673584590372
		4 2 0.6620727619243687 3 0.16076398055510832 8 0.14150948661956581 
		9 0.03565377090095731
		4 2 0.93266036224341586 3 0.023266771700149257 8 0.033506067453042999 
		9 0.010566798603391981
		5 2 0.49656546014368519 3 0.16518640748257091 4 0.0086217983662826934 
		8 0.29055991727359831 9 0.039066416733862915
		5 2 0.41189481899197194 3 0.10565237131147651 4 0.019687362977846373 
		8 0.42694147724450249 9 0.035823969474202619
		5 2 0.40553453074319612 3 0.11326670079558071 4 0.022323503771524877 
		8 0.41715860022851353 9 0.041716664461184785
		5 2 0.39811493960839661 3 0.1269550786684561 4 0.027927849351767273 
		8 0.40675361880287447 9 0.040248513568505548
		5 2 0.38848816953451049 3 0.15081072699802883 4 0.039702070084365576 
		8 0.39492943156436577 9 0.026069601818729384
		5 2 0.39208809968674774 3 0.16452718618858247 4 0.048035867305528709 
		8 0.39287908227963497 9 0.0024697645395062012;
	setAttr -s 10 ".pm";
	setAttr ".pm[0]" -type "matrix" 4.2188474935755925e-15 2.2204460492502581e-16 1 -0
		 0.99999999999999933 -1.2767564783189304e-15 -4.2245129778242103e-15 0 1.4432899320127023e-15 0.99999999999999956 -1.6161678164216271e-16 -0
		 -131.32256762744822 -2.8331318869329234 4.707622214473995e-13 1;
	setAttr ".pm[1]" -type "matrix" 4.1854936069983608e-15 5.7412650731458757e-16 1 -0
		 0.99649612555898948 0.083638936781395307 -4.2245129778242103e-15 0 -0.083638936781395154 0.9964961255589897 -1.6161678164216274e-16 -0
		 -139.94130200567415 -14.588790890016607 4.707622214473992e-13 1;
	setAttr ".pm[2]" -type "matrix" 4.1394725804368488e-15 8.4424210771371465e-16 1 -0
		 0.98897830023828648 0.14806053376166736 -4.2245129778242103e-15 0 -0.14806053376166725 0.9889783002382867 -1.6161678164216274e-16 -0
		 -148.30032623874487 -24.253321067851907 4.7006077711868901e-13 1;
	setAttr ".pm[3]" -type "matrix" 4.2188474935755949e-15 2.2204460492503042e-16 1 -0
		 0.99999999999999989 -2.2204460492503224e-16 -4.2245129778242103e-15 0 3.6082248300317519e-16 1.0000000000000002 -1.6161678164216279e-16 -0
		 -171.52942360996391 1.1561597937942831 4.7867992657429545e-13 1;
	setAttr ".pm[4]" -type "matrix" 5.7209956624226398e-16 -4.1857711436401781e-15 1 -0
		 0.083156362184657676 -0.99653651183898595 -4.2245129778242119e-15 0 0.99653651183898628 0.083156362184657565 -1.6161678164216269e-16 -0
		 -13.89159578465104 180.37876846511426 4.784790912078398e-13 1;
	setAttr ".pm[5]" -type "matrix" 5.7209956624226398e-16 -4.1857711436401781e-15 1 -0
		 0.083156362184657676 -0.99653651183898595 -4.2245129778242119e-15 0 0.99653651183898628 0.083156362184657565 -1.6161678164216269e-16 -0
		 -20.460757795797583 180.37876846511426 4.8129839140368357e-13 1;
	setAttr ".pm[6]" -type "matrix" -0.93630430340634108 2.095463154436867e-16 -0.35118976554388442 0
		 -0.35118976554388465 -7.0006141088902486e-15 0.93630430340633986 0 -2.3537783537437769e-15 1.0000000000000004 6.7355880370082496e-15 -0
		 49.054744708105169 0.8754282149775825 -156.72931543080639 1;
	setAttr ".pm[7]" -type "matrix" -0.74331722144377499 -0.02739938307466654 -0.66837772412927887 0
		 -0.66544811593613762 0.13223133413993621 0.73463846841056313 0 0.068251837353661235 0.9908401223601625 -0.11652269572555007 -0
		 93.535188013069117 -20.866469308060914 -130.16189407436025 1;
	setAttr ".pm[8]" -type "matrix" -0.93630430340634019 -7.1226571384578203e-16 -0.35118976554388492 -0
		 0.35118976554388465 4.3636420160050235e-15 -0.93630430340633963 -0 2.2209325658213319e-15 -1.0000000000000007 -3.9989029470935057e-15 -0
		 -49.054799153832541 -0.87542801124573844 156.72945210203585 1;
	setAttr ".pm[9]" -type "matrix" -0.74351725597660157 -0.027388724462907972 -0.66815563144923185 -0
		 0.6652270500663594 -0.13223608400649289 -0.73483779839270547 0 -0.068228014224624073 -0.99083978314302867 0.1165395307011394 0
		 -93.496102096455772 20.867046906746801 130.18994300128236 1;
	setAttr ".gm" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1;
	setAttr -s 10 ".ma";
	setAttr -s 10 ".dpf[0:9]"  4 4 4 4 4 4 4 4 4 4;
	setAttr -s 10 ".lw";
	setAttr -s 10 ".lw";
	setAttr ".mi" 5;
	setAttr ".ucm" yes;
	setAttr -s 10 ".ifcl";
	setAttr -s 10 ".ifcl";
createNode phong -n "skeldarTexture_PlayerMale_Details";
	rename -uid "5F34B80B-4B71-5DD1-A660-6DB9B19995A5";
	addAttr -ci true -sn "skeldarTexture" -ln "skeldarTexture" -dt "string";
	setAttr ".dc" 1;
	setAttr ".sc" -type "float3" 0.2 0.2 0.2 ;
	setAttr ".rfl" 0;
	setAttr ".skeldarTexture" -type "string" "PlayerMale/PlayerMale_Details_Color.jpg";
createNode file -n "PlayerMale_Details_color";
	rename -uid "51417EF8-4BC2-2DEC-B071-DB9760972E77";
	addAttr -ci true -sn "skeldarAssetImage" -ln "skeldarAssetImage" -dt "string";
	setAttr ".ftn" -type "string" "PlayerMale/PlayerMale_Details_Color.jpg";
	setAttr ".cs" -type "string" "sRGB";
	setAttr ".ifr" yes;
	setAttr ".skeldarAssetImage" -type "string" "PlayerMale/PlayerMale_Details_Color.jpg";
createNode place2dTexture -n "PlayerMale_Details_color_place2d";
	rename -uid "C39F587A-485C-07DF-1F3F-0A837CE46C59";
createNode shadingEngine -n "skeldarTexture_PlayerMale_DetailsSG";
	rename -uid "868EAFDC-41AE-3C28-9FB2-3E8EDE539FEB";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo1";
	rename -uid "105FE334-4066-699D-93CB-66B92029D72D";
createNode dagPose -n "bindPose1";
	rename -uid "252EB9DA-4714-3BBC-C53E-40A4F0856D92";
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
connectAttr "DETALES_Sharf_grud_DETALES_skinCluster.og[0]" "DETALES_Sharf_grud_DETALESShape.i"
		;
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "skeldarTexture_PlayerMale_DetailsSG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "skeldarTexture_PlayerMale_DetailsSG.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "DETALES_Sharf_grud_DETALESShapeOrig.w" "DETALES_Sharf_grud_DETALES_skinCluster.ip[0].ig"
		;
connectAttr "DETALES_Sharf_grud_DETALESShapeOrig.o" "DETALES_Sharf_grud_DETALES_skinCluster.orggeom[0]"
		;
connectAttr "Spine2.wm" "DETALES_Sharf_grud_DETALES_skinCluster.ma[0]";
connectAttr "Spine3.wm" "DETALES_Sharf_grud_DETALES_skinCluster.ma[1]";
connectAttr "Spine4.wm" "DETALES_Sharf_grud_DETALES_skinCluster.ma[2]";
connectAttr "Neck.wm" "DETALES_Sharf_grud_DETALES_skinCluster.ma[3]";
connectAttr "Head.wm" "DETALES_Sharf_grud_DETALES_skinCluster.ma[4]";
connectAttr "Jaw.wm" "DETALES_Sharf_grud_DETALES_skinCluster.ma[5]";
connectAttr "Right_Shoulder.wm" "DETALES_Sharf_grud_DETALES_skinCluster.ma[6]";
connectAttr "Right_Arm.wm" "DETALES_Sharf_grud_DETALES_skinCluster.ma[7]";
connectAttr "Left_Shoulder.wm" "DETALES_Sharf_grud_DETALES_skinCluster.ma[8]";
connectAttr "Left_Arm.wm" "DETALES_Sharf_grud_DETALES_skinCluster.ma[9]";
connectAttr "Spine2.liw" "DETALES_Sharf_grud_DETALES_skinCluster.lw[0]";
connectAttr "Spine3.liw" "DETALES_Sharf_grud_DETALES_skinCluster.lw[1]";
connectAttr "Spine4.liw" "DETALES_Sharf_grud_DETALES_skinCluster.lw[2]";
connectAttr "Neck.liw" "DETALES_Sharf_grud_DETALES_skinCluster.lw[3]";
connectAttr "Head.liw" "DETALES_Sharf_grud_DETALES_skinCluster.lw[4]";
connectAttr "Jaw.liw" "DETALES_Sharf_grud_DETALES_skinCluster.lw[5]";
connectAttr "Right_Shoulder.liw" "DETALES_Sharf_grud_DETALES_skinCluster.lw[6]";
connectAttr "Right_Arm.liw" "DETALES_Sharf_grud_DETALES_skinCluster.lw[7]";
connectAttr "Left_Shoulder.liw" "DETALES_Sharf_grud_DETALES_skinCluster.lw[8]";
connectAttr "Left_Arm.liw" "DETALES_Sharf_grud_DETALES_skinCluster.lw[9]";
connectAttr "Spine2.obcc" "DETALES_Sharf_grud_DETALES_skinCluster.ifcl[0]";
connectAttr "Spine3.obcc" "DETALES_Sharf_grud_DETALES_skinCluster.ifcl[1]";
connectAttr "Spine4.obcc" "DETALES_Sharf_grud_DETALES_skinCluster.ifcl[2]";
connectAttr "Neck.obcc" "DETALES_Sharf_grud_DETALES_skinCluster.ifcl[3]";
connectAttr "Head.obcc" "DETALES_Sharf_grud_DETALES_skinCluster.ifcl[4]";
connectAttr "Jaw.obcc" "DETALES_Sharf_grud_DETALES_skinCluster.ifcl[5]";
connectAttr "Right_Shoulder.obcc" "DETALES_Sharf_grud_DETALES_skinCluster.ifcl[6]"
		;
connectAttr "Right_Arm.obcc" "DETALES_Sharf_grud_DETALES_skinCluster.ifcl[7]";
connectAttr "Left_Shoulder.obcc" "DETALES_Sharf_grud_DETALES_skinCluster.ifcl[8]"
		;
connectAttr "Left_Arm.obcc" "DETALES_Sharf_grud_DETALES_skinCluster.ifcl[9]";
connectAttr "bindPose1.msg" "DETALES_Sharf_grud_DETALES_skinCluster.bp";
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
connectAttr "DETALES_Sharf_grud_DETALESShape.iog" "skeldarTexture_PlayerMale_DetailsSG.dsm"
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
// End of PlayerMale_ChestScarf.ma
