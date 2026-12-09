//Maya ASCII 2027 scene
//Name: PlayerMale_Crown.ma
//Last modified: Wed, Dec 09, 2026 02:55:34 PM
//Codeset: 1252
requires maya "2027";
currentUnit -l centimeter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2027";
fileInfo "version" "2027";
fileInfo "cutIdentifier" "202607171511-52c21617ee";
fileInfo "osv" "Windows 11 Pro v2009 (Build: 26300)";
fileInfo "UUID" "22D0AB09-4B58-ECE3-4F08-49A08411178C";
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
createNode transform -n "PlayerMale_Crown";
	rename -uid "B18BA414-4B96-893E-D6E0-F7AE43311F42";
createNode transform -n "DETALES_Korona_DETALES" -p "PlayerMale_Crown";
	rename -uid "88DDD782-461A-9517-8E29-95B5317EB965";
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
createNode mesh -n "DETALES_Korona_DETALESShape" -p "DETALES_Korona_DETALES";
	rename -uid "DAFBBD86-4EFD-D0CC-D0A6-11BBE5DF5ECC";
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
createNode mesh -n "DETALES_Korona_DETALESShapeOrig" -p "DETALES_Korona_DETALES";
	rename -uid "505D090B-4F60-700D-4CB4-60B38452C79A";
	setAttr -k off ".v";
	setAttr ".io" yes;
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 3143 ".uvst[0].uvsp";
	setAttr ".uvst[0].uvsp[0:249]" -type "float2" 0.46076182 0.0051758653 0.4607614
		 0.067954697 0.43426737 0.067954458 0.43426761 0.005175746 0.4066129 0.067954458 0.40661225
		 0.005175746 0.3775771 0.067954458 0.377579 0.005175746 0.34803745 0.067954458 0.34803745
		 0.005175746 0.31787744 0.067954458 0.31787744 0.0051758653 0.28667736 0.067954458
		 0.28667736 0.0051758653 0.48311022 0.0051756268 0.4831104 0.067954578 0.5068211 0.0051756268
		 0.50682044 0.067954578 0.52885026 0.0051756268 0.52884901 0.067954578 0.55277753
		 0.0051756268 0.55277711 0.06795416 0.57609516 0.0051756268 0.57609516 0.06795416
		 0.60145801 0.0051756268 0.60145825 0.067954578 0.62638736 0.0051756268 0.6263876
		 0.06795416 0.65594631 0.0051756268 0.65594614 0.06795416 0.6852318 0.0051756268 0.68523163
		 0.06795416 0.71337038 0.0051756268 0.71337038 0.067954578 0.74067032 0.0051756268
		 0.74067032 0.067954578 0.76651663 0.0051756268 0.76651663 0.067954578 0.79043919
		 0.0051756268 0.79043961 0.067954578 0.81512052 0.0051756268 0.81512052 0.06795416
		 0.8414467 0.0051756268 0.8414467 0.067954578 0.86433285 0.0051761037 0.86433285 0.067954578
		 0.88831902 0.0051761037 0.88831902 0.067954339 0.91249508 0.0051761037 0.91249508
		 0.067954339 0.93669492 0.0051761037 0.93669492 0.067954339 0.95982945 0.0051761037
		 0.95982945 0.067954339 0.98350829 0.0051761037 0.98350829 0.067954339 0.02911463
		 0.0051758057 0.029115703 0.067954458 0.0090693487 0.067954518 0.0090693487 0.0051758653
		 0.052477237 0.0051758057 0.052476581 0.067954458 0.075005971 0.005175746 0.075005971
		 0.067954458 0.096995108 0.0051758057 0.096993826 0.067954458 0.11898424 0.005175746
		 0.11898529 0.067954399 0.142194 0.005175746 0.142194 0.067954399 0.16469395 0.005175746
		 0.16469225 0.067954399 0.19070727 0.005175746 0.19070747 0.067954399 0.21447471 0.005175746
		 0.21447384 0.067954399 0.2388835 0.005175746 0.2388835 0.067954399 0.26243049 0.0051758653
		 0.26243135 0.067954399 0.075162828 0.13467151 0.058059335 0.13466984 0.058058292
		 0.11458158 0.075161994 0.11458263 0.092266753 0.13466984 0.092266545 0.11458158 0.10937066
		 0.13466984 0.10937066 0.11458158 0.12647393 0.13467151 0.12647393 0.11458263 0.14357722
		 0.13467151 0.14357787 0.11458263 0.16068113 0.13466921 0.16068113 0.11458263 0.17778504
		 0.13466921 0.17778504 0.11458263 0.19488835 0.13466921 0.19488835 0.11458263 0.21199226
		 0.13466921 0.21199226 0.11458263 0.22909531 0.13466921 0.22909531 0.11458263 0.24619985
		 0.13466921 0.24620026 0.11458263 0.263304 0.13466921 0.26330441 0.11458263 0.28040743
		 0.13466921 0.28040743 0.11458263 0.29751092 0.13466921 0.2975105 0.11458263 0.31461465
		 0.13466921 0.31461465 0.11458263 0.33171791 0.13466921 0.33171791 0.11458263 0.34882265
		 0.13466921 0.34882265 0.11458263 0.36592615 0.13467151 0.36592615 0.11458263 0.38302946
		 0.13467151 0.3830303 0.11458263 0.40013236 0.13467151 0.40013236 0.11458263 0.41723645
		 0.13467151 0.41723585 0.11458263 0.43434048 0.13467151 0.43433923 0.11458263 0.45144331
		 0.13467151 0.45144331 0.11458263 0.46854705 0.13467151 0.46854705 0.11458263 0.48565197
		 0.13467151 0.48565197 0.11458263 0.50275439 0.13467151 0.50275439 0.11458263 0.51985747
		 0.13467151 0.51985747 0.11458263 0.53696096 0.13467151 0.53696096 0.11458263 0.55406469
		 0.13467151 0.55406469 0.11458263 0.57116795 0.13467151 0.57116795 0.11458263 0.58827204
		 0.13467151 0.58827204 0.11458263 0.60537577 0.13467151 0.60537577 0.11458263 0.62247926
		 0.13467151 0.62247926 0.11458263 0.63958257 0.13466921 0.63958257 0.11457992 0.65668601
		 0.13466921 0.65668601 0.11457992 0.67378849 0.13466921 0.67378849 0.11457992 0.02385205
		 0.13467151 0.0067485571 0.13466921 0.0067487657 0.11458263 0.02385205 0.11458263
		 0.04095605 0.13467151 0.040955335 0.11458263 0.66078526 0.16304979 0.64359838 0.16304782
		 0.64359909 0.13770813 0.66078585 0.13771117 0.62641174 0.16304624 0.62641221 0.13770866
		 0.67797214 0.16304979 0.6779725 0.13771009 0.024869174 0.16307047 0.007681787 0.16307047
		 0.0076821148 0.13772672 0.024868846 0.13772672 0.60922426 0.16304979 0.60922492 0.13771242
		 0.59203702 0.16304666 0.59203804 0.13771009 0.5748508 0.16304979 0.57485139 0.13771009
		 0.5576635 0.16304782 0.55766457 0.13770604 0.54047668 0.16304374 0.54047728 0.13770604
		 0.5232898 0.16304374 0.52329022 0.13770604 0.50610274 0.16304782 0.50610358 0.13770604
		 0.48891628 0.16305405 0.4889167 0.13771009 0.4717288 0.16305405 0.47172987 0.13771009
		 0.45454174 0.16305405 0.45454311 0.13771009 0.43735522 0.16305405 0.43735576 0.13771009
		 0.42016792 0.16305405 0.420169 0.13771009 0.40298086 0.16305405 0.40298158 0.13771009
		 0.38579434 0.16303748 0.38579434 0.13771009 0.36860728 0.16303748 0.36860865 0.13771009
		 0.35142022 0.16302922 0.35142076 0.13770184 0.33423346 0.16304559 0.33423454 0.13770184
		 0.31704664 0.16304559 0.31704718 0.13770184 0.29985988 0.16302922 0.29986042 0.13770184
		 0.28267282 0.16302922 0.2826736 0.13770184 0.2654863 0.16302922 0.2654863 0.13770184
		 0.24829906 0.16302922 0.24829957 0.13770184 0.23111168 0.16302922 0.23111272 0.13770184
		 0.21392545 0.16302922 0.21392599 0.13770184 0.19673809 0.16302922 0.19673911 0.13770184
		 0.17955133 0.16302922 0.17955187 0.13770184 0.16236451 0.16302922 0.16236502 0.13770184
		 0.14517722 0.16302922 0.14517829 0.13770184 0.12799017 0.16302922 0.12799101 0.13770184
		 0.11080363 0.16302922 0.11080416 0.13770184 0.093616366 0.16302922 0.093617931 0.13770184
		 0.076429814 0.16307047 0.076430351 0.13772672 0.059242755 0.16307047 0.059242964
		 0.13772672 0.042056233 0.16307047 0.042056233 0.13772672 0.89467514 0.0051761037
		 0.91643876 0.0051761037 0.91643876 0.067954339 0.89467514 0.067954339 0.87302345
		 0.0051761037 0.87302345 0.067954816 0.85068291 0.0051758653 0.85068291 0.067954578
		 0.82760352 0.0051756268 0.82760352 0.067954578;
	setAttr ".uvst[0].uvsp[250:499]" 0.80255711 0.0051756268 0.80255711 0.06795416
		 0.77817225 0.0051756268 0.77817243 0.067954578 0.75268227 0.0051756268 0.75268227
		 0.067954578 0.72903353 0.0051756268 0.72903353 0.067954578 0.70371538 0.0051756268
		 0.70371503 0.067954578 0.67103314 0.0051756268 0.67103314 0.067954578 0.64127237
		 0.0051756268 0.64127195 0.067954578 0.61160451 0.0051756268 0.61160451 0.067954578
		 0.5829969 0.0051756268 0.58299643 0.067954578 0.55520481 0.0051756268 0.55520439
		 0.067954578 0.53086215 0.0051756268 0.53086215 0.067954578 0.50911462 0.0051756268
		 0.50911462 0.067954578 0.48618546 0.0051756268 0.48618546 0.067954578 0.46501008
		 0.0051758653 0.46501008 0.067954697 0.44160721 0.0051758653 0.44160721 0.067954578
		 0.41810915 0.0051758653 0.41810915 0.067954578 0.39203545 0.005175746 0.39203545
		 0.067954458 0.36675122 0.005175746 0.36675122 0.067954458 0.33688244 0.0051758653
		 0.33688244 0.067954458 0.30590534 0.005175746 0.30590534 0.067954458 0.27802894 0.005175746
		 0.27802831 0.067954458 0.25012201 0.0051758057 0.25012055 0.067954399 0.22395951
		 0.005175746 0.22395951 0.067954399 0.20071751 0.005175746 0.200719 0.067954399 0.17632756
		 0.005175746 0.17632756 0.067954518 0.15006498 0.005175746 0.15006498 0.067954399
		 0.12825921 0.005175746 0.12825921 0.067954399 0.10324886 0.0051758057 0.10324802
		 0.067954458 0.079297028 0.005175746 0.079297028 0.067954458 0.056455847 0.0051758057
		 0.056455847 0.067954458 0.033212569 0.005175746 0.033212777 0.067954458 0.0090693487
		 0.0051758653 0.0090693487 0.067954518 0.96208847 0.0051761037 0.98350829 0.0051761037
		 0.98350829 0.067954339 0.96208847 0.067954339 0.93905526 0.0051761037 0.93905526
		 0.067954339 0.58483231 0.083259568 0.60271186 0.083259568 0.60271186 0.091531232
		 0.58483231 0.091531232 0.62059116 0.091531232 0.62059081 0.083259568 0.63847035 0.091531232
		 0.63847035 0.083259568 0.6563496 0.091531232 0.6563496 0.083259568 0.67422915 0.083259568
		 0.67422915 0.091531232 0.69210809 0.083259568 0.69210809 0.091531232 0.70998722 0.083259568
		 0.70998722 0.091531232 0.72786695 0.083259568 0.72786695 0.091531232 0.023371741
		 0.091919914 0.0052569956 0.091919914 0.0052569956 0.083623037 0.023371741 0.083623037
		 0.041486666 0.091919914 0.041486666 0.083621368 0.059601352 0.083621368 0.059601352
		 0.091919914 0.077716455 0.083621368 0.077716455 0.091919914 0.095831111 0.083621368
		 0.095831111 0.091919914 0.11394607 0.091919914 0.11394624 0.083621368 0.13206087
		 0.091919914 0.13206087 0.083621368 0.15017532 0.091919914 0.15017532 0.083621368
		 0.16829081 0.091919914 0.16829042 0.083621368 0.18640547 0.091919914 0.18640582 0.083621368
		 0.20451985 0.091919914 0.20451985 0.083621368 0.22263484 0.083621368 0.22263484 0.091919914
		 0.24046673 0.083489463 0.24046673 0.091844007 0.25997579 0.091768131 0.25997579 0.083357587
		 0.27976823 0.091768131 0.27976823 0.083357587 0.29956049 0.091768131 0.29956049 0.083357587
		 0.31935269 0.083357587 0.31935269 0.091768131 0.33914548 0.083355352 0.33914548 0.091766074
		 0.35893768 0.083355352 0.35893804 0.091766074 0.37873006 0.083355352 0.37873006 0.091766074
		 0.39852208 0.091766074 0.39852232 0.083355352 0.4183147 0.083355352 0.4183147 0.091766074
		 0.43810689 0.091766074 0.43810689 0.083355352 0.45789921 0.091765866 0.45789921 0.083355352
		 0.47762412 0.091650173 0.47762412 0.083305702 0.49543589 0.091530606 0.49543577 0.08326076
		 0.51331478 0.091530249 0.51331514 0.083258435 0.53119433 0.091531232 0.53119433 0.083256617
		 0.54907405 0.091531232 0.54907405 0.083256617 0.56695288 0.091531232 0.56695288 0.083259568
		 0.41679999 0.10450545 0.43503466 0.10450545 0.43503466 0.11101156 0.41679999 0.11101156
		 0.45326903 0.10450545 0.45326903 0.11101156 0.471504 0.10450545 0.471504 0.11101156
		 0.48973879 0.10450545 0.48973879 0.11101156 0.50775576 0.10464963 0.50775576 0.11117283
		 0.52586478 0.10479385 0.52586478 0.11133409 0.54419148 0.10479385 0.54419148 0.11133409
		 0.56251812 0.10479385 0.56251812 0.11133409 0.58084476 0.11133409 0.58084476 0.10479385
		 0.5991714 0.10479385 0.5991714 0.11133409 0.61749792 0.11133409 0.61749792 0.10479385
		 0.63582432 0.11133409 0.63582432 0.10479385 0.65415108 0.11133409 0.65415108 0.10479385
		 0.67247766 0.11133409 0.67247766 0.10479385 0.69080406 0.10479385 0.69080406 0.11133409
		 0.70913082 0.10479385 0.70913082 0.11133409 0.72745746 0.10479385 0.72745746 0.11133409
		 0.024628237 0.11082855 0.0056197494 0.11082855 0.0056197494 0.10404444 0.024628237
		 0.10404444 0.043637231 0.11082855 0.043637231 0.10404444 0.062645838 0.10404444 0.062645838
		 0.11082855 0.081654921 0.10404444 0.081654921 0.11082855 0.10066353 0.10404444 0.10066353
		 0.11082855 0.11967231 0.10404444 0.11967231 0.11082855 0.13868116 0.10404444 0.13868116
		 0.11082855 0.15768935 0.10404366 0.15768935 0.11082596 0.17669864 0.11082596 0.17669864
		 0.10404366 0.19570725 0.11082596 0.19570725 0.10404366 0.21471567 0.11082596 0.21471567
		 0.10404366 0.23372425 0.10404366 0.23372425 0.11082596 0.25271064 0.10427383 0.25271064
		 0.11091858 0.27092206 0.11101118 0.27092206 0.10450399 0.28915691 0.11101118 0.28915691
		 0.10450399 0.30739155 0.11101118 0.30739155 0.10450399 0.32562616 0.11101118 0.32562616
		 0.10450399 0.34386078 0.10450545 0.34386078 0.11101156 0.36209592 0.10450545 0.36209592
		 0.11101156 0.38033047 0.10450545 0.38033047 0.11101156 0.39856467 0.11101156 0.39856467
		 0.10450545 0.59812325 0.080145657 0.59812325 0.071779549 0.61163801 0.071779549 0.61163801
		 0.080145657 0.58446962 0.071779549 0.58446962 0.080145657 0.57189745 0.071779728
		 0.57189745 0.080145776 0.55816436 0.071779728 0.55816436 0.080145776 0.5445866 0.080145776
		 0.54458672 0.071779728 0.52988696 0.080145776 0.52988696 0.071779728 0.51547074 0.080145776
		 0.51547074 0.071779728 0.49860173 0.080149353 0.49860173 0.071848929 0.47453207 0.07191819
		 0.47453207 0.080152929;
	setAttr ".uvst[0].uvsp[500:749]" 0.45130539 0.07191819 0.45130539 0.080152929
		 0.42891634 0.080152929 0.42891634 0.07191819 0.40792674 0.080152929 0.40792674 0.07191819
		 0.38837999 0.080152929 0.38837999 0.07191819 0.36796719 0.07191819 0.36796719 0.080152929
		 0.34673786 0.07191819 0.34673786 0.080152929 0.32767016 0.07191819 0.32767016 0.080153048
		 0.30833554 0.071918249 0.30833554 0.080153048 0.28843743 0.071918249 0.28843743 0.080153048
		 0.26789016 0.071918249 0.26789063 0.080153048 0.2492163 0.080153048 0.2492163 0.071918249
		 0.22934453 0.080188215 0.22934453 0.072045326 0.21119075 0.072172344 0.21119075 0.080223382
		 0.19099022 0.072172344 0.19099022 0.080223382 0.17157735 0.072172344 0.17157735 0.080223382
		 0.15221091 0.080223382 0.15221091 0.072172344 0.13310911 0.080223382 0.13310911 0.072172344
		 0.11311276 0.080223382 0.11311276 0.072172344 0.093878463 0.080223382 0.093878463
		 0.072172344 0.070900038 0.072172344 0.070900038 0.080223382 0.050443724 0.080223501
		 0.050443724 0.072172463 0.029542938 0.072172463 0.029542938 0.080223501 0.0089516193
		 0.072172463 0.0089516193 0.080223501 0.71226138 0.071779549 0.72628599 0.071779549
		 0.72628599 0.080145657 0.71226138 0.080145657 0.69430822 0.071779549 0.69430822 0.080145657
		 0.67669624 0.071779549 0.67669624 0.080145657 0.65963906 0.071779549 0.65963906 0.080145657
		 0.64264375 0.071779549 0.64264375 0.080145657 0.6268211 0.071779549 0.6268211 0.080145657
		 0.096821561 0.10154665 0.096821561 0.094611526 0.11182578 0.094611526 0.11182587
		 0.10154665 0.081353322 0.10154626 0.081353322 0.094611079 0.06534265 0.10154665 0.06534265
		 0.094611526 0.049295142 0.10154626 0.049295142 0.094611079 0.032582685 0.10154665
		 0.032582685 0.094611079 0.019733325 0.10154665 0.019733325 0.094611526 0.0073726326
		 0.10154665 0.0073726326 0.094611079 0.70194209 0.10139239 0.70194209 0.095195651
		 0.72530663 0.095195442 0.72530663 0.10139218 0.67941988 0.095195442 0.67941999 0.10139218
		 0.65500522 0.10139239 0.65500522 0.095195442 0.63296843 0.095195651 0.63296843 0.10139239
		 0.61047733 0.095195442 0.61047709 0.10139239 0.58917689 0.095195711 0.58917677 0.10139218
		 0.56778991 0.095195502 0.56778955 0.10139218 0.54578424 0.10139218 0.54578424 0.095195502
		 0.52318418 0.10139239 0.52318418 0.095195711 0.50232548 0.10143778 0.50232559 0.09509784
		 0.48250782 0.095001042 0.48250782 0.10148335 0.46298039 0.095001042 0.46298039 0.10148335
		 0.44339561 0.10148335 0.44339561 0.095001042 0.42328322 0.10148335 0.42328322 0.095001042
		 0.40309691 0.10148335 0.40309691 0.095001042 0.3842544 0.10148335 0.3842544 0.095001042
		 0.36202812 0.10148335 0.36202812 0.095000029 0.34193611 0.10148335 0.34193587 0.095000029
		 0.3220157 0.095001042 0.32201558 0.10148335 0.30039603 0.095001042 0.30039603 0.10148335
		 0.27821761 0.095001042 0.27821761 0.10148335 0.25538743 0.10148335 0.25538743 0.095000029
		 0.23166753 0.10151488 0.23166753 0.094806165 0.2157708 0.094611257 0.2157708 0.10154608
		 0.2024789 0.094611257 0.2024789 0.10154608 0.1890275 0.094611257 0.1890275 0.10154608
		 0.17654069 0.094611257 0.17654069 0.10154608 0.16342004 0.10154608 0.16342004 0.09461087
		 0.15141396 0.10154644 0.15141396 0.094611257 0.13859387 0.10154644 0.13859387 0.094611257
		 0.12661697 0.094611257 0.12661697 0.10154644 0.80551398 0.095722415 0.80642962 0.20550801
		 0.79033297 0.20533109 0.79209614 0.093568429 0.80551398 0.095722415 0.80475903 0.073157936
		 0.8265714 0.075904846 0.8191973 0.092349432 0.80642962 0.20550801 0.8230961 0.20515665
		 0.83893496 0.080751091 0.84904397 0.20448455 0.82809585 0.20480096 0.82517779 0.092660271
		 0.78381795 0.20507245 0.76296759 0.20498861 0.77047741 0.081794478 0.78661221 0.093108349
		 0.80475903 0.073157936 0.78459406 0.075576581 0.78381795 0.20507245 0.76296759 0.20498861
		 0.77047741 0.081794478 0.78661221 0.093108349 0.83893496 0.080751128 0.84904397 0.20448455
		 0.82809585 0.20480096 0.82517779 0.092660271 0.79033297 0.20533109 0.79209614 0.093568467
		 0.78459406 0.075576581 0.8265714 0.075904846 0.8191973 0.092349432 0.8230961 0.20515665
		 0.80551398 0.095722415 0.80642962 0.20550801 0.79033297 0.20533109 0.79209614 0.093568429
		 0.80551398 0.095722415 0.80475903 0.073157936 0.8265714 0.075904846 0.8191973 0.092349432
		 0.80642962 0.20550801 0.8230961 0.20515665 0.83893496 0.080751091 0.84904397 0.20448455
		 0.82809585 0.20480096 0.82517779 0.092660271 0.78381795 0.20507245 0.76296759 0.20498861
		 0.77047741 0.081794478 0.78661221 0.093108349 0.80475903 0.073157936 0.78459406 0.075576581
		 0.78381795 0.20507245 0.76296759 0.20498861 0.77047741 0.081794478 0.78661221 0.093108349
		 0.83893496 0.080751128 0.84904397 0.20448455 0.82809585 0.20480096 0.82517779 0.092660271
		 0.79033297 0.20533109 0.79209614 0.093568467 0.78459406 0.075576581 0.8265714 0.075904846
		 0.8191973 0.092349432 0.8230961 0.20515665 0.80551398 0.095722415 0.79209614 0.093568429
		 0.79033297 0.20533109 0.80642962 0.20550801 0.80551398 0.095722415 0.8191973 0.092349432
		 0.8265714 0.075904846 0.80475903 0.073157936 0.80642962 0.20550801 0.8230961 0.20515665
		 0.83893496 0.080751091 0.82517779 0.092660271 0.82809585 0.20480096 0.84904397 0.20448455
		 0.78381795 0.20507245 0.78661221 0.093108349 0.77047741 0.081794478 0.76296759 0.20498861
		 0.80475903 0.073157936 0.78459406 0.075576581 0.78381795 0.20507245 0.78661221 0.093108349
		 0.77047741 0.081794478 0.76296759 0.20498861 0.83893496 0.080751128 0.82517779 0.092660271
		 0.82809585 0.20480096 0.84904397 0.20448455 0.79033297 0.20533109 0.79209614 0.093568467
		 0.78459406 0.075576581 0.8265714 0.075904846 0.8191973 0.092349432 0.8230961 0.20515665
		 0.80679226 0.3204084 0.80586946 0.20977323 0.82209074 0.20995153 0.82031393 0.32257903
		 0.80679226 0.3204084 0.80755305 0.34314752 0.78557181 0.34037936 0.79300296 0.32380754;
	setAttr ".uvst[0].uvsp[750:999]" 0.80586946 0.20977323 0.78907406 0.21012728
		 0.77311254 0.33549559 0.76292539 0.21080457 0.78403556 0.21048574 0.78697622 0.32349426
		 0.8286562 0.2102121 0.84966791 0.21029665 0.84210002 0.33444417 0.82584023 0.32304269
		 0.80755305 0.34314752 0.82787406 0.34071016 0.8286562 0.2102121 0.84966791 0.21029665
		 0.84210002 0.33444417 0.82584023 0.32304269 0.77311254 0.33549553 0.76292539 0.21080454
		 0.78403556 0.21048571 0.78697622 0.32349426 0.82209074 0.20995153 0.82031393 0.32257903
		 0.82787406 0.34071016 0.78557181 0.34037936 0.79300296 0.32380754 0.78907406 0.21012728
		 0.80679226 0.3204084 0.82031393 0.32257903 0.82209074 0.20995153 0.80586946 0.20977323
		 0.80679226 0.3204084 0.79300296 0.32380754 0.78557181 0.34037936 0.80755305 0.34314752
		 0.80586946 0.20977323 0.78907406 0.21012728 0.77311254 0.33549559 0.78697622 0.32349426
		 0.78403556 0.21048574 0.76292539 0.21080457 0.8286562 0.2102121 0.82584023 0.32304269
		 0.84210002 0.33444417 0.84966791 0.21029665 0.80755305 0.34314752 0.82787406 0.34071016
		 0.8286562 0.2102121 0.82584023 0.32304269 0.84210002 0.33444417 0.84966791 0.21029665
		 0.77311254 0.33549553 0.78697622 0.32349426 0.78403556 0.21048571 0.76292539 0.21080454
		 0.82209074 0.20995153 0.82031393 0.32257903 0.82787406 0.34071016 0.78557181 0.34037936
		 0.79300296 0.32380754 0.78907406 0.21012728 0.80551398 0.095722415 0.80642962 0.20550801
		 0.79033297 0.20533109 0.79209614 0.093568429 0.80551398 0.095722415 0.80475903 0.073157936
		 0.8265714 0.075904846 0.8191973 0.092349432 0.80642962 0.20550801 0.8230961 0.20515665
		 0.83893496 0.080751091 0.84904397 0.20448455 0.82809585 0.20480096 0.82517779 0.092660271
		 0.78381795 0.20507245 0.76296759 0.20498861 0.77047741 0.081794478 0.78661221 0.093108349
		 0.80475903 0.073157936 0.78459406 0.075576581 0.78381795 0.20507245 0.76296759 0.20498861
		 0.77047741 0.081794478 0.78661221 0.093108349 0.83893496 0.080751128 0.84904397 0.20448455
		 0.82809585 0.20480096 0.82517779 0.092660271 0.79033297 0.20533109 0.79209614 0.093568467
		 0.78459406 0.075576581 0.8265714 0.075904846 0.8191973 0.092349432 0.8230961 0.20515665
		 0.80551398 0.095722415 0.79209614 0.093568429 0.79033297 0.20533109 0.80642962 0.20550801
		 0.80551398 0.095722415 0.8191973 0.092349432 0.8265714 0.075904846 0.80475903 0.073157936
		 0.80642962 0.20550801 0.8230961 0.20515665 0.83893496 0.080751091 0.82517779 0.092660271
		 0.82809585 0.20480096 0.84904397 0.20448455 0.78381795 0.20507245 0.78661221 0.093108349
		 0.77047741 0.081794478 0.76296759 0.20498861 0.80475903 0.073157936 0.78459406 0.075576581
		 0.78381795 0.20507245 0.78661221 0.093108349 0.77047741 0.081794478 0.76296759 0.20498861
		 0.83893496 0.080751128 0.82517779 0.092660271 0.82809585 0.20480096 0.84904397 0.20448455
		 0.79033297 0.20533109 0.79209614 0.093568467 0.78459406 0.075576581 0.8265714 0.075904846
		 0.8191973 0.092349432 0.8230961 0.20515665 0.80679226 0.3204084 0.80586946 0.20977323
		 0.82209074 0.20995153 0.82031393 0.32257903 0.80679226 0.3204084 0.80755305 0.34314752
		 0.78557181 0.34037936 0.79300296 0.32380754 0.80586946 0.20977323 0.78907406 0.21012728
		 0.77311254 0.33549559 0.76292539 0.21080457 0.78403556 0.21048574 0.78697622 0.32349426
		 0.8286562 0.2102121 0.84966791 0.21029665 0.84210002 0.33444417 0.82584023 0.32304269
		 0.80755305 0.34314752 0.82787406 0.34071016 0.8286562 0.2102121 0.84966791 0.21029665
		 0.84210002 0.33444417 0.82584023 0.32304269 0.77311254 0.33549553 0.76292539 0.21080454
		 0.78403556 0.21048571 0.78697622 0.32349426 0.82209074 0.20995153 0.82031393 0.32257903
		 0.82787406 0.34071016 0.78557181 0.34037936 0.79300296 0.32380754 0.78907406 0.21012728
		 0.80679226 0.3204084 0.82031393 0.32257903 0.82209074 0.20995153 0.80586946 0.20977323
		 0.80679226 0.3204084 0.79300296 0.32380754 0.78557181 0.34037936 0.80755305 0.34314752
		 0.80586946 0.20977323 0.78907406 0.21012728 0.77311254 0.33549559 0.78697622 0.32349426
		 0.78403556 0.21048574 0.76292539 0.21080457 0.8286562 0.2102121 0.82584023 0.32304269
		 0.84210002 0.33444417 0.84966791 0.21029665 0.80755305 0.34314752 0.82787406 0.34071016
		 0.8286562 0.2102121 0.82584023 0.32304269 0.84210002 0.33444417 0.84966791 0.21029665
		 0.77311254 0.33549553 0.78697622 0.32349426 0.78403556 0.21048571 0.76292539 0.21080454
		 0.82209074 0.20995153 0.82031393 0.32257903 0.82787406 0.34071016 0.78557181 0.34037936
		 0.79300296 0.32380754 0.78907406 0.21012728 0.80551398 0.095722415 0.80642962 0.20550801
		 0.79033297 0.20533109 0.79209614 0.093568429 0.80551398 0.095722415 0.80475903 0.073157936
		 0.8265714 0.075904846 0.8191973 0.092349432 0.80642962 0.20550801 0.8230961 0.20515665
		 0.83893496 0.080751091 0.84904397 0.20448455 0.82809585 0.20480096 0.82517779 0.092660271
		 0.78381795 0.20507245 0.76296759 0.20498861 0.77047741 0.081794478 0.78661221 0.093108349
		 0.80475903 0.073157936 0.78459406 0.075576581 0.78381795 0.20507245 0.76296759 0.20498861
		 0.77047741 0.081794478 0.78661221 0.093108349 0.83893496 0.080751128 0.84904397 0.20448455
		 0.82809585 0.20480096 0.82517779 0.092660271 0.79033297 0.20533109 0.79209614 0.093568467
		 0.78459406 0.075576581 0.8265714 0.075904846 0.8191973 0.092349432 0.8230961 0.20515665
		 0.80551398 0.095722415 0.79209614 0.093568429 0.79033297 0.20533109 0.80642962 0.20550801
		 0.80551398 0.095722415 0.8191973 0.092349432 0.8265714 0.075904846 0.80475903 0.073157936
		 0.80642962 0.20550801 0.8230961 0.20515665 0.83893496 0.080751091 0.82517779 0.092660271
		 0.82809585 0.20480096 0.84904397 0.20448455 0.78381795 0.20507245 0.78661221 0.093108349
		 0.77047741 0.081794478 0.76296759 0.20498861 0.80475903 0.073157936 0.78459406 0.075576581;
	setAttr ".uvst[0].uvsp[1000:1249]" 0.78381795 0.20507245 0.78661221 0.093108349
		 0.77047741 0.081794478 0.76296759 0.20498861 0.83893496 0.080751128 0.82517779 0.092660271
		 0.82809585 0.20480096 0.84904397 0.20448455 0.79033297 0.20533109 0.79209614 0.093568467
		 0.78459406 0.075576581 0.8265714 0.075904846 0.8191973 0.092349432 0.8230961 0.20515665
		 0.80679226 0.3204084 0.80586946 0.20977323 0.82209074 0.20995153 0.82031393 0.32257903
		 0.80679226 0.3204084 0.80755305 0.34314752 0.78557181 0.34037936 0.79300296 0.32380754
		 0.80586946 0.20977323 0.78907406 0.21012728 0.77311254 0.33549559 0.76292539 0.21080457
		 0.78403556 0.21048574 0.78697622 0.32349426 0.8286562 0.2102121 0.84966791 0.21029665
		 0.84210002 0.33444417 0.82584023 0.32304269 0.80755305 0.34314752 0.82787406 0.34071016
		 0.8286562 0.2102121 0.84966791 0.21029665 0.84210002 0.33444417 0.82584023 0.32304269
		 0.77311254 0.33549553 0.76292539 0.21080454 0.78403556 0.21048571 0.78697622 0.32349426
		 0.82209074 0.20995153 0.82031393 0.32257903 0.82787406 0.34071016 0.78557181 0.34037936
		 0.79300296 0.32380754 0.78907406 0.21012728 0.80679226 0.3204084 0.82031393 0.32257903
		 0.82209074 0.20995153 0.80586946 0.20977323 0.80679226 0.3204084 0.79300296 0.32380754
		 0.78557181 0.34037936 0.80755305 0.34314752 0.80586946 0.20977323 0.78907406 0.21012728
		 0.77311254 0.33549559 0.78697622 0.32349426 0.78403556 0.21048574 0.76292539 0.21080457
		 0.8286562 0.2102121 0.82584023 0.32304269 0.84210002 0.33444417 0.84966791 0.21029665
		 0.80755305 0.34314752 0.82787406 0.34071016 0.8286562 0.2102121 0.82584023 0.32304269
		 0.84210002 0.33444417 0.84966791 0.21029665 0.77311254 0.33549553 0.78697622 0.32349426
		 0.78403556 0.21048571 0.76292539 0.21080454 0.82209074 0.20995153 0.82031393 0.32257903
		 0.82787406 0.34071016 0.78557181 0.34037936 0.79300296 0.32380754 0.78907406 0.21012728
		 0.80551398 0.095722415 0.80642962 0.20550801 0.79033297 0.20533109 0.79209614 0.093568429
		 0.80551398 0.095722415 0.80475903 0.073157936 0.8265714 0.075904846 0.8191973 0.092349432
		 0.80642962 0.20550801 0.8230961 0.20515665 0.83893496 0.080751091 0.84904397 0.20448455
		 0.82809585 0.20480096 0.82517779 0.092660271 0.78381795 0.20507245 0.76296759 0.20498861
		 0.77047741 0.081794478 0.78661221 0.093108349 0.80475903 0.073157936 0.78459406 0.075576581
		 0.78381795 0.20507245 0.76296759 0.20498861 0.77047741 0.081794478 0.78661221 0.093108349
		 0.83893496 0.080751128 0.84904397 0.20448455 0.82809585 0.20480096 0.82517779 0.092660271
		 0.79033297 0.20533109 0.79209614 0.093568467 0.78459406 0.075576581 0.8265714 0.075904846
		 0.8191973 0.092349432 0.8230961 0.20515665 0.80551398 0.095722415 0.79209614 0.093568429
		 0.79033297 0.20533109 0.80642962 0.20550801 0.80551398 0.095722415 0.8191973 0.092349432
		 0.8265714 0.075904846 0.80475903 0.073157936 0.80642962 0.20550801 0.8230961 0.20515665
		 0.83893496 0.080751091 0.82517779 0.092660271 0.82809585 0.20480096 0.84904397 0.20448455
		 0.78381795 0.20507245 0.78661221 0.093108349 0.77047741 0.081794478 0.76296759 0.20498861
		 0.80475903 0.073157936 0.78459406 0.075576581 0.78381795 0.20507245 0.78661221 0.093108349
		 0.77047741 0.081794478 0.76296759 0.20498861 0.83893496 0.080751128 0.82517779 0.092660271
		 0.82809585 0.20480096 0.84904397 0.20448455 0.79033297 0.20533109 0.79209614 0.093568467
		 0.78459406 0.075576581 0.8265714 0.075904846 0.8191973 0.092349432 0.8230961 0.20515665
		 0.80679226 0.3204084 0.80586946 0.20977323 0.82209074 0.20995153 0.82031393 0.32257903
		 0.80679226 0.3204084 0.80755305 0.34314752 0.78557181 0.34037936 0.79300296 0.32380754
		 0.80586946 0.20977323 0.78907406 0.21012728 0.77311254 0.33549559 0.76292539 0.21080457
		 0.78403556 0.21048574 0.78697622 0.32349426 0.8286562 0.2102121 0.84966791 0.21029665
		 0.84210002 0.33444417 0.82584023 0.32304269 0.80755305 0.34314752 0.82787406 0.34071016
		 0.8286562 0.2102121 0.84966791 0.21029665 0.84210002 0.33444417 0.82584023 0.32304269
		 0.77311254 0.33549553 0.76292539 0.21080454 0.78403556 0.21048571 0.78697622 0.32349426
		 0.82209074 0.20995153 0.82031393 0.32257903 0.82787406 0.34071016 0.78557181 0.34037936
		 0.79300296 0.32380754 0.78907406 0.21012728 0.80679226 0.3204084 0.82031393 0.32257903
		 0.82209074 0.20995153 0.80586946 0.20977323 0.80679226 0.3204084 0.79300296 0.32380754
		 0.78557181 0.34037936 0.80755305 0.34314752 0.80586946 0.20977323 0.78907406 0.21012728
		 0.77311254 0.33549559 0.78697622 0.32349426 0.78403556 0.21048574 0.76292539 0.21080457
		 0.8286562 0.2102121 0.82584023 0.32304269 0.84210002 0.33444417 0.84966791 0.21029665
		 0.80755305 0.34314752 0.82787406 0.34071016 0.8286562 0.2102121 0.82584023 0.32304269
		 0.84210002 0.33444417 0.84966791 0.21029665 0.77311254 0.33549553 0.78697622 0.32349426
		 0.78403556 0.21048571 0.76292539 0.21080454 0.82209074 0.20995153 0.82031393 0.32257903
		 0.82787406 0.34071016 0.78557181 0.34037936 0.79300296 0.32380754 0.78907406 0.21012728
		 0.80551398 0.095722415 0.80642962 0.20550801 0.79033297 0.20533109 0.79209614 0.093568429
		 0.80551398 0.095722415 0.80475903 0.073157936 0.8265714 0.075904846 0.8191973 0.092349432
		 0.80642962 0.20550801 0.8230961 0.20515665 0.83893496 0.080751091 0.84904397 0.20448455
		 0.82809585 0.20480096 0.82517779 0.092660271 0.78381795 0.20507245 0.76296759 0.20498861
		 0.77047741 0.081794478 0.78661221 0.093108349 0.80475903 0.073157936 0.78459406 0.075576581
		 0.78381795 0.20507245 0.76296759 0.20498861 0.77047741 0.081794478 0.78661221 0.093108349
		 0.83893496 0.080751128 0.84904397 0.20448455 0.82809585 0.20480096 0.82517779 0.092660271
		 0.79033297 0.20533109 0.79209614 0.093568467 0.78459406 0.075576581 0.8265714 0.075904846;
	setAttr ".uvst[0].uvsp[1250:1499]" 0.8191973 0.092349432 0.8230961 0.20515665
		 0.80551398 0.095722415 0.79209614 0.093568429 0.79033297 0.20533109 0.80642962 0.20550801
		 0.80551398 0.095722415 0.8191973 0.092349432 0.8265714 0.075904846 0.80475903 0.073157936
		 0.80642962 0.20550801 0.8230961 0.20515665 0.83893496 0.080751091 0.82517779 0.092660271
		 0.82809585 0.20480096 0.84904397 0.20448455 0.78381795 0.20507245 0.78661221 0.093108349
		 0.77047741 0.081794478 0.76296759 0.20498861 0.80475903 0.073157936 0.78459406 0.075576581
		 0.78381795 0.20507245 0.78661221 0.093108349 0.77047741 0.081794478 0.76296759 0.20498861
		 0.83893496 0.080751128 0.82517779 0.092660271 0.82809585 0.20480096 0.84904397 0.20448455
		 0.79033297 0.20533109 0.79209614 0.093568467 0.78459406 0.075576581 0.8265714 0.075904846
		 0.8191973 0.092349432 0.8230961 0.20515665 0.80679226 0.3204084 0.80586946 0.20977323
		 0.82209074 0.20995153 0.82031393 0.32257903 0.80679226 0.3204084 0.80755305 0.34314752
		 0.78557181 0.34037936 0.79300296 0.32380754 0.80586946 0.20977323 0.78907406 0.21012728
		 0.77311254 0.33549559 0.76292539 0.21080457 0.78403556 0.21048574 0.78697622 0.32349426
		 0.8286562 0.2102121 0.84966791 0.21029665 0.84210002 0.33444417 0.82584023 0.32304269
		 0.80755305 0.34314752 0.82787406 0.34071016 0.8286562 0.2102121 0.84966791 0.21029665
		 0.84210002 0.33444417 0.82584023 0.32304269 0.77311254 0.33549553 0.76292539 0.21080454
		 0.78403556 0.21048571 0.78697622 0.32349426 0.82209074 0.20995153 0.82031393 0.32257903
		 0.82787406 0.34071016 0.78557181 0.34037936 0.79300296 0.32380754 0.78907406 0.21012728
		 0.80679226 0.3204084 0.82031393 0.32257903 0.82209074 0.20995153 0.80586946 0.20977323
		 0.80679226 0.3204084 0.79300296 0.32380754 0.78557181 0.34037936 0.80755305 0.34314752
		 0.80586946 0.20977323 0.78907406 0.21012728 0.77311254 0.33549559 0.78697622 0.32349426
		 0.78403556 0.21048574 0.76292539 0.21080457 0.8286562 0.2102121 0.82584023 0.32304269
		 0.84210002 0.33444417 0.84966791 0.21029665 0.80755305 0.34314752 0.82787406 0.34071016
		 0.8286562 0.2102121 0.82584023 0.32304269 0.84210002 0.33444417 0.84966791 0.21029665
		 0.77311254 0.33549553 0.78697622 0.32349426 0.78403556 0.21048571 0.76292539 0.21080454
		 0.82209074 0.20995153 0.82031393 0.32257903 0.82787406 0.34071016 0.78557181 0.34037936
		 0.79300296 0.32380754 0.78907406 0.21012728 0.80551398 0.095722415 0.80642962 0.20550801
		 0.79033297 0.20533109 0.79209614 0.093568429 0.80551398 0.095722415 0.80475903 0.073157936
		 0.8265714 0.075904846 0.8191973 0.092349432 0.80642962 0.20550801 0.8230961 0.20515665
		 0.83893496 0.080751091 0.84904397 0.20448455 0.82809585 0.20480096 0.82517779 0.092660271
		 0.78381795 0.20507245 0.76296759 0.20498861 0.77047741 0.081794478 0.78661221 0.093108349
		 0.80475903 0.073157936 0.78459406 0.075576581 0.78381795 0.20507245 0.76296759 0.20498861
		 0.77047741 0.081794478 0.78661221 0.093108349 0.83893496 0.080751128 0.84904397 0.20448455
		 0.82809585 0.20480096 0.82517779 0.092660271 0.79033297 0.20533109 0.79209614 0.093568467
		 0.78459406 0.075576581 0.8265714 0.075904846 0.8191973 0.092349432 0.8230961 0.20515665
		 0.80551398 0.095722415 0.79209614 0.093568429 0.79033297 0.20533109 0.80642962 0.20550801
		 0.80551398 0.095722415 0.8191973 0.092349432 0.8265714 0.075904846 0.80475903 0.073157936
		 0.80642962 0.20550801 0.8230961 0.20515665 0.83893496 0.080751091 0.82517779 0.092660271
		 0.82809585 0.20480096 0.84904397 0.20448455 0.78381795 0.20507245 0.78661221 0.093108349
		 0.77047741 0.081794478 0.76296759 0.20498861 0.80475903 0.073157936 0.78459406 0.075576581
		 0.78381795 0.20507245 0.78661221 0.093108349 0.77047741 0.081794478 0.76296759 0.20498861
		 0.83893496 0.080751128 0.82517779 0.092660271 0.82809585 0.20480096 0.84904397 0.20448455
		 0.79033297 0.20533109 0.79209614 0.093568467 0.78459406 0.075576581 0.8265714 0.075904846
		 0.8191973 0.092349432 0.8230961 0.20515665 0.80679226 0.3204084 0.80586946 0.20977323
		 0.82209074 0.20995153 0.82031393 0.32257903 0.80679226 0.3204084 0.80755305 0.34314752
		 0.78557181 0.34037936 0.79300296 0.32380754 0.80586946 0.20977323 0.78907406 0.21012728
		 0.77311254 0.33549559 0.76292539 0.21080457 0.78403556 0.21048574 0.78697622 0.32349426
		 0.8286562 0.2102121 0.84966791 0.21029665 0.84210002 0.33444417 0.82584023 0.32304269
		 0.80755305 0.34314752 0.82787406 0.34071016 0.8286562 0.2102121 0.84966791 0.21029665
		 0.84210002 0.33444417 0.82584023 0.32304269 0.77311254 0.33549553 0.76292539 0.21080454
		 0.78403556 0.21048571 0.78697622 0.32349426 0.82209074 0.20995153 0.82031393 0.32257903
		 0.82787406 0.34071016 0.78557181 0.34037936 0.79300296 0.32380754 0.78907406 0.21012728
		 0.80679226 0.3204084 0.82031393 0.32257903 0.82209074 0.20995153 0.80586946 0.20977323
		 0.80679226 0.3204084 0.79300296 0.32380754 0.78557181 0.34037936 0.80755305 0.34314752
		 0.80586946 0.20977323 0.78907406 0.21012728 0.77311254 0.33549559 0.78697622 0.32349426
		 0.78403556 0.21048574 0.76292539 0.21080457 0.8286562 0.2102121 0.82584023 0.32304269
		 0.84210002 0.33444417 0.84966791 0.21029665 0.80755305 0.34314752 0.82787406 0.34071016
		 0.8286562 0.2102121 0.82584023 0.32304269 0.84210002 0.33444417 0.84966791 0.21029665
		 0.77311254 0.33549553 0.78697622 0.32349426 0.78403556 0.21048571 0.76292539 0.21080454
		 0.82209074 0.20995153 0.82031393 0.32257903 0.82787406 0.34071016 0.78557181 0.34037936
		 0.79300296 0.32380754 0.78907406 0.21012728 0.80679226 0.3204084 0.80586946 0.20977323
		 0.82209074 0.20995153 0.82031393 0.32257903 0.80679226 0.3204084 0.80755305 0.34314752
		 0.78557181 0.34037936 0.79300296 0.32380754 0.80586946 0.20977323 0.78907406 0.21012728;
	setAttr ".uvst[0].uvsp[1500:1749]" 0.77311254 0.33549559 0.76292539 0.21080457
		 0.78403556 0.21048574 0.78697622 0.32349426 0.8286562 0.2102121 0.84966791 0.21029665
		 0.84210002 0.33444417 0.82584023 0.32304269 0.80755305 0.34314752 0.82787406 0.34071016
		 0.8286562 0.2102121 0.84966791 0.21029665 0.84210002 0.33444417 0.82584023 0.32304269
		 0.77311254 0.33549553 0.76292539 0.21080454 0.78403556 0.21048571 0.78697622 0.32349426
		 0.82209074 0.20995153 0.82031393 0.32257903 0.82787406 0.34071016 0.78557181 0.34037936
		 0.79300296 0.32380754 0.78907406 0.21012728 0.80679226 0.3204084 0.82031393 0.32257903
		 0.82209074 0.20995153 0.80586946 0.20977323 0.80679226 0.3204084 0.79300296 0.32380754
		 0.78557181 0.34037936 0.80755305 0.34314752 0.80586946 0.20977323 0.78907406 0.21012728
		 0.77311254 0.33549559 0.78697622 0.32349426 0.78403556 0.21048574 0.76292539 0.21080457
		 0.8286562 0.2102121 0.82584023 0.32304269 0.84210002 0.33444417 0.84966791 0.21029665
		 0.80755305 0.34314752 0.82787406 0.34071016 0.8286562 0.2102121 0.82584023 0.32304269
		 0.84210002 0.33444417 0.84966791 0.21029665 0.77311254 0.33549553 0.78697622 0.32349426
		 0.78403556 0.21048571 0.76292539 0.21080454 0.82209074 0.20995153 0.82031393 0.32257903
		 0.82787406 0.34071016 0.78557181 0.34037936 0.79300296 0.32380754 0.78907406 0.21012728
		 0.80551398 0.095722415 0.80642962 0.20550801 0.79033297 0.20533109 0.79209614 0.093568429
		 0.80551398 0.095722415 0.80475903 0.073157936 0.8265714 0.075904846 0.8191973 0.092349432
		 0.80642962 0.20550801 0.8230961 0.20515665 0.83893496 0.080751091 0.84904397 0.20448455
		 0.82809585 0.20480096 0.82517779 0.092660271 0.78381795 0.20507245 0.76296759 0.20498861
		 0.77047741 0.081794478 0.78661221 0.093108349 0.80475903 0.073157936 0.78459406 0.075576581
		 0.78381795 0.20507245 0.76296759 0.20498861 0.77047741 0.081794478 0.78661221 0.093108349
		 0.83893496 0.080751128 0.84904397 0.20448455 0.82809585 0.20480096 0.82517779 0.092660271
		 0.79033297 0.20533109 0.79209614 0.093568467 0.78459406 0.075576581 0.8265714 0.075904846
		 0.8191973 0.092349432 0.8230961 0.20515665 0.80551398 0.095722415 0.79209614 0.093568429
		 0.79033297 0.20533109 0.80642962 0.20550801 0.80551398 0.095722415 0.8191973 0.092349432
		 0.8265714 0.075904846 0.80475903 0.073157936 0.80642962 0.20550801 0.8230961 0.20515665
		 0.83893496 0.080751091 0.82517779 0.092660271 0.82809585 0.20480096 0.84904397 0.20448455
		 0.78381795 0.20507245 0.78661221 0.093108349 0.77047741 0.081794478 0.76296759 0.20498861
		 0.80475903 0.073157936 0.78459406 0.075576581 0.78381795 0.20507245 0.78661221 0.093108349
		 0.77047741 0.081794478 0.76296759 0.20498861 0.83893496 0.080751128 0.82517779 0.092660271
		 0.82809585 0.20480096 0.84904397 0.20448455 0.79033297 0.20533109 0.79209614 0.093568467
		 0.78459406 0.075576581 0.8265714 0.075904846 0.8191973 0.092349432 0.8230961 0.20515665
		 0.80551398 0.095722415 0.80642962 0.20550801 0.79033297 0.20533109 0.79209614 0.093568429
		 0.80551398 0.095722415 0.80475903 0.073157936 0.8265714 0.075904846 0.8191973 0.092349432
		 0.80642962 0.20550801 0.8230961 0.20515665 0.83893496 0.080751091 0.84904397 0.20448455
		 0.82809585 0.20480096 0.82517779 0.092660271 0.78381795 0.20507245 0.76296759 0.20498861
		 0.77047741 0.081794478 0.78661221 0.093108349 0.80475903 0.073157936 0.78459406 0.075576581
		 0.78381795 0.20507245 0.76296759 0.20498861 0.77047741 0.081794478 0.78661221 0.093108349
		 0.83893496 0.080751128 0.84904397 0.20448455 0.82809585 0.20480096 0.82517779 0.092660271
		 0.79033297 0.20533109 0.79209614 0.093568467 0.78459406 0.075576581 0.8265714 0.075904846
		 0.8191973 0.092349432 0.8230961 0.20515665 0.80679226 0.3204084 0.80586946 0.20977323
		 0.82209074 0.20995153 0.82031393 0.32257903 0.80679226 0.3204084 0.80755305 0.34314752
		 0.78557181 0.34037936 0.79300296 0.32380754 0.80586946 0.20977323 0.78907406 0.21012728
		 0.77311254 0.33549559 0.76292539 0.21080457 0.78403556 0.21048574 0.78697622 0.32349426
		 0.8286562 0.2102121 0.84966791 0.21029665 0.84210002 0.33444417 0.82584023 0.32304269
		 0.80755305 0.34314752 0.82787406 0.34071016 0.8286562 0.2102121 0.84966791 0.21029665
		 0.84210002 0.33444417 0.82584023 0.32304269 0.77311254 0.33549553 0.76292539 0.21080454
		 0.78403556 0.21048571 0.78697622 0.32349426 0.82209074 0.20995153 0.82031393 0.32257903
		 0.82787406 0.34071016 0.78557181 0.34037936 0.79300296 0.32380754 0.78907406 0.21012728
		 0.80551398 0.095722415 0.80642962 0.20550801 0.79033297 0.20533109 0.79209614 0.093568429
		 0.80551398 0.095722415 0.80475903 0.073157936 0.8265714 0.075904846 0.8191973 0.092349432
		 0.80642962 0.20550801 0.8230961 0.20515665 0.83893496 0.080751091 0.84904397 0.20448455
		 0.82809585 0.20480096 0.82517779 0.092660271 0.78381795 0.20507245 0.76296759 0.20498861
		 0.77047741 0.081794478 0.78661221 0.093108349 0.80475903 0.073157936 0.78459406 0.075576581
		 0.78381795 0.20507245 0.76296759 0.20498861 0.77047741 0.081794478 0.78661221 0.093108349
		 0.83893496 0.080751128 0.84904397 0.20448455 0.82809585 0.20480096 0.82517779 0.092660271
		 0.79033297 0.20533109 0.79209614 0.093568467 0.78459406 0.075576581 0.8265714 0.075904846
		 0.8191973 0.092349432 0.8230961 0.20515665 0.80679226 0.3204084 0.80586946 0.20977323
		 0.82209074 0.20995153 0.82031393 0.32257903 0.80679226 0.3204084 0.80755305 0.34314752
		 0.78557181 0.34037936 0.79300296 0.32380754 0.80586946 0.20977323 0.78907406 0.21012728
		 0.77311254 0.33549559 0.76292539 0.21080457 0.78403556 0.21048574 0.78697622 0.32349426
		 0.8286562 0.2102121 0.84966791 0.21029665 0.84210002 0.33444417 0.82584023 0.32304269
		 0.80755305 0.34314752 0.82787406 0.34071016 0.8286562 0.2102121 0.84966791 0.21029665;
	setAttr ".uvst[0].uvsp[1750:1999]" 0.84210002 0.33444417 0.82584023 0.32304269
		 0.77311254 0.33549553 0.76292539 0.21080454 0.78403556 0.21048571 0.78697622 0.32349426
		 0.82209074 0.20995153 0.82031393 0.32257903 0.82787406 0.34071016 0.78557181 0.34037936
		 0.79300296 0.32380754 0.78907406 0.21012728 0.80679226 0.3204084 0.82031393 0.32257903
		 0.82209074 0.20995153 0.80586946 0.20977323 0.80679226 0.3204084 0.79300296 0.32380754
		 0.78557181 0.34037936 0.80755305 0.34314752 0.80586946 0.20977323 0.78907406 0.21012728
		 0.77311254 0.33549559 0.78697622 0.32349426 0.78403556 0.21048574 0.76292539 0.21080457
		 0.8286562 0.2102121 0.82584023 0.32304269 0.84210002 0.33444417 0.84966791 0.21029665
		 0.80755305 0.34314752 0.82787406 0.34071016 0.8286562 0.2102121 0.82584023 0.32304269
		 0.84210002 0.33444417 0.84966791 0.21029665 0.77311254 0.33549553 0.78697622 0.32349426
		 0.78403556 0.21048571 0.76292539 0.21080454 0.82209074 0.20995153 0.82031393 0.32257903
		 0.82787406 0.34071016 0.78557181 0.34037936 0.79300296 0.32380754 0.78907406 0.21012728
		 0.80679226 0.3204084 0.80586946 0.20977323 0.82209074 0.20995153 0.82031393 0.32257903
		 0.80679226 0.3204084 0.80755305 0.34314752 0.78557181 0.34037936 0.79300296 0.32380754
		 0.80586946 0.20977323 0.78907406 0.21012728 0.77311254 0.33549559 0.76292539 0.21080457
		 0.78403556 0.21048574 0.78697622 0.32349426 0.8286562 0.2102121 0.84966791 0.21029665
		 0.84210002 0.33444417 0.82584023 0.32304269 0.80755305 0.34314752 0.82787406 0.34071016
		 0.8286562 0.2102121 0.84966791 0.21029665 0.84210002 0.33444417 0.82584023 0.32304269
		 0.77311254 0.33549553 0.76292539 0.21080454 0.78403556 0.21048571 0.78697622 0.32349426
		 0.82209074 0.20995153 0.82031393 0.32257903 0.82787406 0.34071016 0.78557181 0.34037936
		 0.79300296 0.32380754 0.78907406 0.21012728 0.80551398 0.095722415 0.80642962 0.20550801
		 0.79033297 0.20533109 0.79209614 0.093568429 0.80551398 0.095722415 0.80475903 0.073157936
		 0.8265714 0.075904846 0.8191973 0.092349432 0.80642962 0.20550801 0.8230961 0.20515665
		 0.83893496 0.080751091 0.84904397 0.20448455 0.82809585 0.20480096 0.82517779 0.092660271
		 0.78381795 0.20507245 0.76296759 0.20498861 0.77047741 0.081794478 0.78661221 0.093108349
		 0.80475903 0.073157936 0.78459406 0.075576581 0.78381795 0.20507245 0.76296759 0.20498861
		 0.77047741 0.081794478 0.78661221 0.093108349 0.83893496 0.080751128 0.84904397 0.20448455
		 0.82809585 0.20480096 0.82517779 0.092660271 0.79033297 0.20533109 0.79209614 0.093568467
		 0.78459406 0.075576581 0.8265714 0.075904846 0.8191973 0.092349432 0.8230961 0.20515665
		 0.80551398 0.095722415 0.79209614 0.093568429 0.79033297 0.20533109 0.80642962 0.20550801
		 0.80551398 0.095722415 0.8191973 0.092349432 0.8265714 0.075904846 0.80475903 0.073157936
		 0.80642962 0.20550801 0.8230961 0.20515665 0.83893496 0.080751091 0.82517779 0.092660271
		 0.82809585 0.20480096 0.84904397 0.20448455 0.78381795 0.20507245 0.78661221 0.093108349
		 0.77047741 0.081794478 0.76296759 0.20498861 0.80475903 0.073157936 0.78459406 0.075576581
		 0.78381795 0.20507245 0.78661221 0.093108349 0.77047741 0.081794478 0.76296759 0.20498861
		 0.83893496 0.080751128 0.82517779 0.092660271 0.82809585 0.20480096 0.84904397 0.20448455
		 0.79033297 0.20533109 0.79209614 0.093568467 0.78459406 0.075576581 0.8265714 0.075904846
		 0.8191973 0.092349432 0.8230961 0.20515665 0.80679226 0.3204084 0.80586946 0.20977323
		 0.82209074 0.20995153 0.82031393 0.32257903 0.80679226 0.3204084 0.80755305 0.34314752
		 0.78557181 0.34037936 0.79300296 0.32380754 0.80586946 0.20977323 0.78907406 0.21012728
		 0.77311254 0.33549559 0.76292539 0.21080457 0.78403556 0.21048574 0.78697622 0.32349426
		 0.8286562 0.2102121 0.84966791 0.21029665 0.84210002 0.33444417 0.82584023 0.32304269
		 0.80755305 0.34314752 0.82787406 0.34071016 0.8286562 0.2102121 0.84966791 0.21029665
		 0.84210002 0.33444417 0.82584023 0.32304269 0.77311254 0.33549553 0.76292539 0.21080454
		 0.78403556 0.21048571 0.78697622 0.32349426 0.82209074 0.20995153 0.82031393 0.32257903
		 0.82787406 0.34071016 0.78557181 0.34037936 0.79300296 0.32380754 0.78907406 0.21012728
		 0.80679226 0.3204084 0.82031393 0.32257903 0.82209074 0.20995153 0.80586946 0.20977323
		 0.80679226 0.3204084 0.79300296 0.32380754 0.78557181 0.34037936 0.80755305 0.34314752
		 0.80586946 0.20977323 0.78907406 0.21012728 0.77311254 0.33549559 0.78697622 0.32349426
		 0.78403556 0.21048574 0.76292539 0.21080457 0.8286562 0.2102121 0.82584023 0.32304269
		 0.84210002 0.33444417 0.84966791 0.21029665 0.80755305 0.34314752 0.82787406 0.34071016
		 0.8286562 0.2102121 0.82584023 0.32304269 0.84210002 0.33444417 0.84966791 0.21029665
		 0.77311254 0.33549553 0.78697622 0.32349426 0.78403556 0.21048571 0.76292539 0.21080454
		 0.82209074 0.20995153 0.82031393 0.32257903 0.82787406 0.34071016 0.78557181 0.34037936
		 0.79300296 0.32380754 0.78907406 0.21012728 0.80551398 0.095722415 0.79209614 0.093568429
		 0.79033297 0.20533109 0.80642962 0.20550801 0.80551398 0.095722415 0.8191973 0.092349432
		 0.8265714 0.075904846 0.80475903 0.073157936 0.80642962 0.20550801 0.8230961 0.20515665
		 0.83893496 0.080751091 0.82517779 0.092660271 0.82809585 0.20480096 0.84904397 0.20448455
		 0.78381795 0.20507245 0.78661221 0.093108349 0.77047741 0.081794478 0.76296759 0.20498861
		 0.80475903 0.073157936 0.78459406 0.075576581 0.78381795 0.20507245 0.78661221 0.093108349
		 0.77047741 0.081794478 0.76296759 0.20498861 0.83893496 0.080751128 0.82517779 0.092660271
		 0.82809585 0.20480096 0.84904397 0.20448455 0.79033297 0.20533109 0.79209614 0.093568467
		 0.78459406 0.075576581 0.8265714 0.075904846 0.8191973 0.092349432 0.8230961 0.20515665;
	setAttr ".uvst[0].uvsp[2000:2249]" 0.80679226 0.3204084 0.80586946 0.20977323
		 0.82209074 0.20995153 0.82031393 0.32257903 0.80679226 0.3204084 0.80755305 0.34314752
		 0.78557181 0.34037936 0.79300296 0.32380754 0.80586946 0.20977323 0.78907406 0.21012728
		 0.77311254 0.33549559 0.76292539 0.21080457 0.78403556 0.21048574 0.78697622 0.32349426
		 0.8286562 0.2102121 0.84966791 0.21029665 0.84210002 0.33444417 0.82584023 0.32304269
		 0.80755305 0.34314752 0.82787406 0.34071016 0.8286562 0.2102121 0.84966791 0.21029665
		 0.84210002 0.33444417 0.82584023 0.32304269 0.77311254 0.33549553 0.76292539 0.21080454
		 0.78403556 0.21048571 0.78697622 0.32349426 0.82209074 0.20995153 0.82031393 0.32257903
		 0.82787406 0.34071016 0.78557181 0.34037936 0.79300296 0.32380754 0.78907406 0.21012728
		 0.80551398 0.095722415 0.79209614 0.093568429 0.79033297 0.20533109 0.80642962 0.20550801
		 0.80551398 0.095722415 0.8191973 0.092349432 0.8265714 0.075904846 0.80475903 0.073157936
		 0.80642962 0.20550801 0.8230961 0.20515665 0.83893496 0.080751091 0.82517779 0.092660271
		 0.82809585 0.20480096 0.84904397 0.20448455 0.78381795 0.20507245 0.78661221 0.093108349
		 0.77047741 0.081794478 0.76296759 0.20498861 0.80475903 0.073157936 0.78459406 0.075576581
		 0.78381795 0.20507245 0.78661221 0.093108349 0.77047741 0.081794478 0.76296759 0.20498861
		 0.83893496 0.080751128 0.82517779 0.092660271 0.82809585 0.20480096 0.84904397 0.20448455
		 0.79033297 0.20533109 0.79209614 0.093568467 0.78459406 0.075576581 0.8265714 0.075904846
		 0.8191973 0.092349432 0.8230961 0.20515665 0.80679226 0.3204084 0.80586946 0.20977323
		 0.82209074 0.20995153 0.82031393 0.32257903 0.80679226 0.3204084 0.80755305 0.34314752
		 0.78557181 0.34037936 0.79300296 0.32380754 0.80586946 0.20977323 0.78907406 0.21012728
		 0.77311254 0.33549559 0.76292539 0.21080457 0.78403556 0.21048574 0.78697622 0.32349426
		 0.8286562 0.2102121 0.84966791 0.21029665 0.84210002 0.33444417 0.82584023 0.32304269
		 0.80755305 0.34314752 0.82787406 0.34071016 0.8286562 0.2102121 0.84966791 0.21029665
		 0.84210002 0.33444417 0.82584023 0.32304269 0.77311254 0.33549553 0.76292539 0.21080454
		 0.78403556 0.21048571 0.78697622 0.32349426 0.82209074 0.20995153 0.82031393 0.32257903
		 0.82787406 0.34071016 0.78557181 0.34037936 0.79300296 0.32380754 0.78907406 0.21012728
		 0.80679226 0.3204084 0.80586946 0.20977323 0.82209074 0.20995153 0.82031393 0.32257903
		 0.80679226 0.3204084 0.80755305 0.34314752 0.78557181 0.34037936 0.79300296 0.32380754
		 0.80586946 0.20977323 0.78907406 0.21012728 0.77311254 0.33549559 0.76292539 0.21080457
		 0.78403556 0.21048574 0.78697622 0.32349426 0.8286562 0.2102121 0.84966791 0.21029665
		 0.84210002 0.33444417 0.82584023 0.32304269 0.80755305 0.34314752 0.82787406 0.34071016
		 0.8286562 0.2102121 0.84966791 0.21029665 0.84210002 0.33444417 0.82584023 0.32304269
		 0.77311254 0.33549553 0.76292539 0.21080454 0.78403556 0.21048571 0.78697622 0.32349426
		 0.82209074 0.20995153 0.82031393 0.32257903 0.82787406 0.34071016 0.78557181 0.34037936
		 0.79300296 0.32380754 0.78907406 0.21012728 0.80551398 0.095722415 0.79209614 0.093568429
		 0.79033297 0.20533109 0.80642962 0.20550801 0.80551398 0.095722415 0.8191973 0.092349432
		 0.8265714 0.075904846 0.80475903 0.073157936 0.80642962 0.20550801 0.8230961 0.20515665
		 0.83893496 0.080751091 0.82517779 0.092660271 0.82809585 0.20480096 0.84904397 0.20448455
		 0.78381795 0.20507245 0.78661221 0.093108349 0.77047741 0.081794478 0.76296759 0.20498861
		 0.80475903 0.073157936 0.78459406 0.075576581 0.78381795 0.20507245 0.78661221 0.093108349
		 0.77047741 0.081794478 0.76296759 0.20498861 0.83893496 0.080751128 0.82517779 0.092660271
		 0.82809585 0.20480096 0.84904397 0.20448455 0.79033297 0.20533109 0.79209614 0.093568467
		 0.78459406 0.075576581 0.8265714 0.075904846 0.8191973 0.092349432 0.8230961 0.20515665
		 0.80679226 0.3204084 0.80586946 0.20977323 0.82209074 0.20995153 0.82031393 0.32257903
		 0.80679226 0.3204084 0.80755305 0.34314752 0.78557181 0.34037936 0.79300296 0.32380754
		 0.80586946 0.20977323 0.78907406 0.21012728 0.77311254 0.33549559 0.76292539 0.21080457
		 0.78403556 0.21048574 0.78697622 0.32349426 0.8286562 0.2102121 0.84966791 0.21029665
		 0.84210002 0.33444417 0.82584023 0.32304269 0.80755305 0.34314752 0.82787406 0.34071016
		 0.8286562 0.2102121 0.84966791 0.21029665 0.84210002 0.33444417 0.82584023 0.32304269
		 0.77311254 0.33549553 0.76292539 0.21080454 0.78403556 0.21048571 0.78697622 0.32349426
		 0.82209074 0.20995153 0.82031393 0.32257903 0.82787406 0.34071016 0.78557181 0.34037936
		 0.79300296 0.32380754 0.78907406 0.21012728 0.80679226 0.3204084 0.80586946 0.20977323
		 0.82209074 0.20995153 0.82031393 0.32257903 0.80679226 0.3204084 0.80755305 0.34314752
		 0.78557181 0.34037936 0.79300296 0.32380754 0.80586946 0.20977323 0.78907406 0.21012728
		 0.77311254 0.33549559 0.76292539 0.21080457 0.78403556 0.21048574 0.78697622 0.32349426
		 0.8286562 0.2102121 0.84966791 0.21029665 0.84210002 0.33444417 0.82584023 0.32304269
		 0.80755305 0.34314752 0.82787406 0.34071016 0.8286562 0.2102121 0.84966791 0.21029665
		 0.84210002 0.33444417 0.82584023 0.32304269 0.77311254 0.33549553 0.76292539 0.21080454
		 0.78403556 0.21048571 0.78697622 0.32349426 0.82209074 0.20995153 0.82031393 0.32257903
		 0.82787406 0.34071016 0.78557181 0.34037936 0.79300296 0.32380754 0.78907406 0.21012728
		 0.80551398 0.095722415 0.79209614 0.093568429 0.79033297 0.20533109 0.80642962 0.20550801
		 0.80551398 0.095722415 0.8191973 0.092349432 0.8265714 0.075904846 0.80475903 0.073157936
		 0.80642962 0.20550801 0.8230961 0.20515665 0.83893496 0.080751091 0.82517779 0.092660271;
	setAttr ".uvst[0].uvsp[2250:2499]" 0.82809585 0.20480096 0.84904397 0.20448455
		 0.78381795 0.20507245 0.78661221 0.093108349 0.77047741 0.081794478 0.76296759 0.20498861
		 0.80475903 0.073157936 0.78459406 0.075576581 0.78381795 0.20507245 0.78661221 0.093108349
		 0.77047741 0.081794478 0.76296759 0.20498861 0.83893496 0.080751128 0.82517779 0.092660271
		 0.82809585 0.20480096 0.84904397 0.20448455 0.79033297 0.20533109 0.79209614 0.093568467
		 0.78459406 0.075576581 0.8265714 0.075904846 0.8191973 0.092349432 0.8230961 0.20515665
		 0.80551398 0.095722415 0.79209614 0.093568429 0.79033297 0.20533109 0.80642962 0.20550801
		 0.80551398 0.095722415 0.8191973 0.092349432 0.8265714 0.075904846 0.80475903 0.073157936
		 0.80642962 0.20550801 0.8230961 0.20515665 0.83893496 0.080751091 0.82517779 0.092660271
		 0.82809585 0.20480096 0.84904397 0.20448455 0.78381795 0.20507245 0.78661221 0.093108349
		 0.77047741 0.081794478 0.76296759 0.20498861 0.80475903 0.073157936 0.78459406 0.075576581
		 0.78381795 0.20507245 0.78661221 0.093108349 0.77047741 0.081794478 0.76296759 0.20498861
		 0.83893496 0.080751128 0.82517779 0.092660271 0.82809585 0.20480096 0.84904397 0.20448455
		 0.79033297 0.20533109 0.79209614 0.093568467 0.78459406 0.075576581 0.8265714 0.075904846
		 0.8191973 0.092349432 0.8230961 0.20515665 0.80551398 0.095722415 0.79209614 0.093568429
		 0.79033297 0.20533109 0.80642962 0.20550801 0.80551398 0.095722415 0.8191973 0.092349432
		 0.8265714 0.075904846 0.80475903 0.073157936 0.80642962 0.20550801 0.8230961 0.20515665
		 0.83893496 0.080751091 0.82517779 0.092660271 0.82809585 0.20480096 0.84904397 0.20448455
		 0.78381795 0.20507245 0.78661221 0.093108349 0.77047741 0.081794478 0.76296759 0.20498861
		 0.80475903 0.073157936 0.78459406 0.075576581 0.78381795 0.20507245 0.78661221 0.093108349
		 0.77047741 0.081794478 0.76296759 0.20498861 0.83893496 0.080751128 0.82517779 0.092660271
		 0.82809585 0.20480096 0.84904397 0.20448455 0.79033297 0.20533109 0.79209614 0.093568467
		 0.78459406 0.075576581 0.8265714 0.075904846 0.8191973 0.092349432 0.8230961 0.20515665
		 0.80679226 0.3204084 0.80586946 0.20977323 0.82209074 0.20995153 0.82031393 0.32257903
		 0.80679226 0.3204084 0.80755305 0.34314752 0.78557181 0.34037936 0.79300296 0.32380754
		 0.80586946 0.20977323 0.78907406 0.21012728 0.77311254 0.33549559 0.76292539 0.21080457
		 0.78403556 0.21048574 0.78697622 0.32349426 0.8286562 0.2102121 0.84966791 0.21029665
		 0.84210002 0.33444417 0.82584023 0.32304269 0.80755305 0.34314752 0.82787406 0.34071016
		 0.8286562 0.2102121 0.84966791 0.21029665 0.84210002 0.33444417 0.82584023 0.32304269
		 0.77311254 0.33549553 0.76292539 0.21080454 0.78403556 0.21048571 0.78697622 0.32349426
		 0.82209074 0.20995153 0.82031393 0.32257903 0.82787406 0.34071016 0.78557181 0.34037936
		 0.79300296 0.32380754 0.78907406 0.21012728 0.80679226 0.3204084 0.80586946 0.20977323
		 0.82209074 0.20995153 0.82031393 0.32257903 0.80679226 0.3204084 0.80755305 0.34314752
		 0.78557181 0.34037936 0.79300296 0.32380754 0.80586946 0.20977323 0.78907406 0.21012728
		 0.77311254 0.33549559 0.76292539 0.21080457 0.78403556 0.21048574 0.78697622 0.32349426
		 0.8286562 0.2102121 0.84966791 0.21029665 0.84210002 0.33444417 0.82584023 0.32304269
		 0.80755305 0.34314752 0.82787406 0.34071016 0.8286562 0.2102121 0.84966791 0.21029665
		 0.84210002 0.33444417 0.82584023 0.32304269 0.77311254 0.33549553 0.76292539 0.21080454
		 0.78403556 0.21048571 0.78697622 0.32349426 0.82209074 0.20995153 0.82031393 0.32257903
		 0.82787406 0.34071016 0.78557181 0.34037936 0.79300296 0.32380754 0.78907406 0.21012728
		 0.80551398 0.095722415 0.79209614 0.093568429 0.79033297 0.20533109 0.80642962 0.20550801
		 0.80551398 0.095722415 0.8191973 0.092349432 0.8265714 0.075904846 0.80475903 0.073157936
		 0.80642962 0.20550801 0.8230961 0.20515665 0.83893496 0.080751091 0.82517779 0.092660271
		 0.82809585 0.20480096 0.84904397 0.20448455 0.78381795 0.20507245 0.78661221 0.093108349
		 0.77047741 0.081794478 0.76296759 0.20498861 0.80475903 0.073157936 0.78459406 0.075576581
		 0.78381795 0.20507245 0.78661221 0.093108349 0.77047741 0.081794478 0.76296759 0.20498861
		 0.83893496 0.080751128 0.82517779 0.092660271 0.82809585 0.20480096 0.84904397 0.20448455
		 0.79033297 0.20533109 0.79209614 0.093568467 0.78459406 0.075576581 0.8265714 0.075904846
		 0.8191973 0.092349432 0.8230961 0.20515665 0.80551398 0.095722415 0.79209614 0.093568429
		 0.79033297 0.20533109 0.80642962 0.20550801 0.80551398 0.095722415 0.8191973 0.092349432
		 0.8265714 0.075904846 0.80475903 0.073157936 0.80642962 0.20550801 0.8230961 0.20515665
		 0.83893496 0.080751091 0.82517779 0.092660271 0.82809585 0.20480096 0.84904397 0.20448455
		 0.78381795 0.20507245 0.78661221 0.093108349 0.77047741 0.081794478 0.76296759 0.20498861
		 0.80475903 0.073157936 0.78459406 0.075576581 0.78381795 0.20507245 0.78661221 0.093108349
		 0.77047741 0.081794478 0.76296759 0.20498861 0.83893496 0.080751128 0.82517779 0.092660271
		 0.82809585 0.20480096 0.84904397 0.20448455 0.79033297 0.20533109 0.79209614 0.093568467
		 0.78459406 0.075576581 0.8265714 0.075904846 0.8191973 0.092349432 0.8230961 0.20515665
		 0.80679226 0.3204084 0.80586946 0.20977323 0.82209074 0.20995153 0.82031393 0.32257903
		 0.80679226 0.3204084 0.80755305 0.34314752 0.78557181 0.34037936 0.79300296 0.32380754
		 0.80586946 0.20977323 0.78907406 0.21012728 0.77311254 0.33549559 0.76292539 0.21080457
		 0.78403556 0.21048574 0.78697622 0.32349426 0.8286562 0.2102121 0.84966791 0.21029665
		 0.84210002 0.33444417 0.82584023 0.32304269 0.80755305 0.34314752 0.82787406 0.34071016
		 0.8286562 0.2102121 0.84966791 0.21029665 0.84210002 0.33444417 0.82584023 0.32304269;
	setAttr ".uvst[0].uvsp[2500:2749]" 0.77311254 0.33549553 0.76292539 0.21080454
		 0.78403556 0.21048571 0.78697622 0.32349426 0.82209074 0.20995153 0.82031393 0.32257903
		 0.82787406 0.34071016 0.78557181 0.34037936 0.79300296 0.32380754 0.78907406 0.21012728
		 0.80679226 0.3204084 0.80586946 0.20977323 0.82209074 0.20995153 0.82031393 0.32257903
		 0.80679226 0.3204084 0.80755305 0.34314752 0.78557181 0.34037936 0.79300296 0.32380754
		 0.80586946 0.20977323 0.78907406 0.21012728 0.77311254 0.33549559 0.76292539 0.21080457
		 0.78403556 0.21048574 0.78697622 0.32349426 0.8286562 0.2102121 0.84966791 0.21029665
		 0.84210002 0.33444417 0.82584023 0.32304269 0.80755305 0.34314752 0.82787406 0.34071016
		 0.8286562 0.2102121 0.84966791 0.21029665 0.84210002 0.33444417 0.82584023 0.32304269
		 0.77311254 0.33549553 0.76292539 0.21080454 0.78403556 0.21048571 0.78697622 0.32349426
		 0.82209074 0.20995153 0.82031393 0.32257903 0.82787406 0.34071016 0.78557181 0.34037936
		 0.79300296 0.32380754 0.78907406 0.21012728 0.80551398 0.095722415 0.79209614 0.093568429
		 0.79033297 0.20533109 0.80642962 0.20550801 0.80551398 0.095722415 0.8191973 0.092349432
		 0.8265714 0.075904846 0.80475903 0.073157936 0.80642962 0.20550801 0.8230961 0.20515665
		 0.83893496 0.080751091 0.82517779 0.092660271 0.82809585 0.20480096 0.84904397 0.20448455
		 0.78381795 0.20507245 0.78661221 0.093108349 0.77047741 0.081794478 0.76296759 0.20498861
		 0.80475903 0.073157936 0.78459406 0.075576581 0.78381795 0.20507245 0.78661221 0.093108349
		 0.77047741 0.081794478 0.76296759 0.20498861 0.83893496 0.080751128 0.82517779 0.092660271
		 0.82809585 0.20480096 0.84904397 0.20448455 0.79033297 0.20533109 0.79209614 0.093568467
		 0.78459406 0.075576581 0.8265714 0.075904846 0.8191973 0.092349432 0.8230961 0.20515665
		 0.80551398 0.095722415 0.79209614 0.093568429 0.79033297 0.20533109 0.80642962 0.20550801
		 0.80551398 0.095722415 0.8191973 0.092349432 0.8265714 0.075904846 0.80475903 0.073157936
		 0.80642962 0.20550801 0.8230961 0.20515665 0.83893496 0.080751091 0.82517779 0.092660271
		 0.82809585 0.20480096 0.84904397 0.20448455 0.78381795 0.20507245 0.78661221 0.093108349
		 0.77047741 0.081794478 0.76296759 0.20498861 0.80475903 0.073157936 0.78459406 0.075576581
		 0.78381795 0.20507245 0.78661221 0.093108349 0.77047741 0.081794478 0.76296759 0.20498861
		 0.83893496 0.080751128 0.82517779 0.092660271 0.82809585 0.20480096 0.84904397 0.20448455
		 0.79033297 0.20533109 0.79209614 0.093568467 0.78459406 0.075576581 0.8265714 0.075904846
		 0.8191973 0.092349432 0.8230961 0.20515665 0.80679226 0.3204084 0.80586946 0.20977323
		 0.82209074 0.20995153 0.82031393 0.32257903 0.80679226 0.3204084 0.80755305 0.34314752
		 0.78557181 0.34037936 0.79300296 0.32380754 0.80586946 0.20977323 0.78907406 0.21012728
		 0.77311254 0.33549559 0.76292539 0.21080457 0.78403556 0.21048574 0.78697622 0.32349426
		 0.8286562 0.2102121 0.84966791 0.21029665 0.84210002 0.33444417 0.82584023 0.32304269
		 0.80755305 0.34314752 0.82787406 0.34071016 0.8286562 0.2102121 0.84966791 0.21029665
		 0.84210002 0.33444417 0.82584023 0.32304269 0.77311254 0.33549553 0.76292539 0.21080454
		 0.78403556 0.21048571 0.78697622 0.32349426 0.82209074 0.20995153 0.82031393 0.32257903
		 0.82787406 0.34071016 0.78557181 0.34037936 0.79300296 0.32380754 0.78907406 0.21012728
		 0.80679226 0.3204084 0.80586946 0.20977323 0.82209074 0.20995153 0.82031393 0.32257903
		 0.80679226 0.3204084 0.80755305 0.34314752 0.78557181 0.34037936 0.79300296 0.32380754
		 0.80586946 0.20977323 0.78907406 0.21012728 0.77311254 0.33549559 0.76292539 0.21080457
		 0.78403556 0.21048574 0.78697622 0.32349426 0.8286562 0.2102121 0.84966791 0.21029665
		 0.84210002 0.33444417 0.82584023 0.32304269 0.80755305 0.34314752 0.82787406 0.34071016
		 0.8286562 0.2102121 0.84966791 0.21029665 0.84210002 0.33444417 0.82584023 0.32304269
		 0.77311254 0.33549553 0.76292539 0.21080454 0.78403556 0.21048571 0.78697622 0.32349426
		 0.82209074 0.20995153 0.82031393 0.32257903 0.82787406 0.34071016 0.78557181 0.34037936
		 0.79300296 0.32380754 0.78907406 0.21012728 0.80551398 0.095722415 0.79209614 0.093568429
		 0.79033297 0.20533109 0.80642962 0.20550801 0.80551398 0.095722415 0.8191973 0.092349432
		 0.8265714 0.075904846 0.80475903 0.073157936 0.80642962 0.20550801 0.8230961 0.20515665
		 0.83893496 0.080751091 0.82517779 0.092660271 0.82809585 0.20480096 0.84904397 0.20448455
		 0.78381795 0.20507245 0.78661221 0.093108349 0.77047741 0.081794478 0.76296759 0.20498861
		 0.80475903 0.073157936 0.78459406 0.075576581 0.78381795 0.20507245 0.78661221 0.093108349
		 0.77047741 0.081794478 0.76296759 0.20498861 0.83893496 0.080751128 0.82517779 0.092660271
		 0.82809585 0.20480096 0.84904397 0.20448455 0.79033297 0.20533109 0.79209614 0.093568467
		 0.78459406 0.075576581 0.8265714 0.075904846 0.8191973 0.092349432 0.8230961 0.20515665
		 0.80551398 0.095722415 0.79209614 0.093568429 0.79033297 0.20533109 0.80642962 0.20550801
		 0.80551398 0.095722415 0.8191973 0.092349432 0.8265714 0.075904846 0.80475903 0.073157936
		 0.80642962 0.20550801 0.8230961 0.20515665 0.83893496 0.080751091 0.82517779 0.092660271
		 0.82809585 0.20480096 0.84904397 0.20448455 0.78381795 0.20507245 0.78661221 0.093108349
		 0.77047741 0.081794478 0.76296759 0.20498861 0.80475903 0.073157936 0.78459406 0.075576581
		 0.78381795 0.20507245 0.78661221 0.093108349 0.77047741 0.081794478 0.76296759 0.20498861
		 0.83893496 0.080751128 0.82517779 0.092660271 0.82809585 0.20480096 0.84904397 0.20448455
		 0.79033297 0.20533109 0.79209614 0.093568467 0.78459406 0.075576581 0.8265714 0.075904846
		 0.8191973 0.092349432 0.8230961 0.20515665 0.80679226 0.3204084 0.80586946 0.20977323;
	setAttr ".uvst[0].uvsp[2750:2999]" 0.82209074 0.20995153 0.82031393 0.32257903
		 0.80679226 0.3204084 0.80755305 0.34314752 0.78557181 0.34037936 0.79300296 0.32380754
		 0.80586946 0.20977323 0.78907406 0.21012728 0.77311254 0.33549559 0.76292539 0.21080457
		 0.78403556 0.21048574 0.78697622 0.32349426 0.8286562 0.2102121 0.84966791 0.21029665
		 0.84210002 0.33444417 0.82584023 0.32304269 0.80755305 0.34314752 0.82787406 0.34071016
		 0.8286562 0.2102121 0.84966791 0.21029665 0.84210002 0.33444417 0.82584023 0.32304269
		 0.77311254 0.33549553 0.76292539 0.21080454 0.78403556 0.21048571 0.78697622 0.32349426
		 0.82209074 0.20995153 0.82031393 0.32257903 0.82787406 0.34071016 0.78557181 0.34037936
		 0.79300296 0.32380754 0.78907406 0.21012728 0.80551398 0.095722415 0.79209614 0.093568429
		 0.79033297 0.20533109 0.80642962 0.20550801 0.80551398 0.095722415 0.8191973 0.092349432
		 0.8265714 0.075904846 0.80475903 0.073157936 0.80642962 0.20550801 0.8230961 0.20515665
		 0.83893496 0.080751091 0.82517779 0.092660271 0.82809585 0.20480096 0.84904397 0.20448455
		 0.78381795 0.20507245 0.78661221 0.093108349 0.77047741 0.081794478 0.76296759 0.20498861
		 0.80475903 0.073157936 0.78459406 0.075576581 0.78381795 0.20507245 0.78661221 0.093108349
		 0.77047741 0.081794478 0.76296759 0.20498861 0.83893496 0.080751128 0.82517779 0.092660271
		 0.82809585 0.20480096 0.84904397 0.20448455 0.79033297 0.20533109 0.79209614 0.093568467
		 0.78459406 0.075576581 0.8265714 0.075904846 0.8191973 0.092349432 0.8230961 0.20515665
		 0.89307678 0.71713686 0.87546909 0.71653253 0.8793056 0.68539578 0.88962233 0.68714917
		 0.88079572 0.68043268 0.88995612 0.68114382 0.88216454 0.67549568 0.89034605 0.67630529
		 0.86018455 0.71130401 0.86970544 0.68345243 0.87252325 0.67801887 0.87497169 0.67325312
		 0.8463223 0.70462435 0.86138463 0.67841953 0.86534965 0.67386049 0.86877215 0.66964597
		 0.83322603 0.69459653 0.85407418 0.67164338 0.85928297 0.66818613 0.86375654 0.66492492
		 0.82173061 0.68097007 0.84852153 0.66365957 0.85522759 0.66145897 0.86042088 0.65922958
		 0.81296897 0.66452545 0.84472609 0.65372694 0.85198301 0.65315062 0.85805339 0.65191305
		 0.90780216 0.71448588 0.89878064 0.68636221 0.8977977 0.68083102 0.89702463 0.67595071
		 0.80840319 0.64844656 0.84294397 0.64346486 0.85044599 0.64390486 0.85661995 0.6437943
		 0.9208656 0.70972258 0.90690815 0.68400228 0.90467435 0.67889804 0.90304363 0.67434675
		 0.8068611 0.63093925 0.84344554 0.63420492 0.85048842 0.63606626 0.85657942 0.63678056
		 0.81003082 0.61489314 0.84449887 0.62394744 0.852027 0.62672049 0.85798323 0.62839931
		 0.93125993 0.70390087 0.91428345 0.68027264 0.91107583 0.67579931 0.90838367 0.67179883
		 0.94147766 0.69696784 0.92121935 0.67441767 0.95105982 0.6873529 0.92754662 0.66692489
		 0.95982736 0.67451131 0.93184859 0.65916121 0.96558851 0.66149348 0.9347465 0.65068501
		 0.96916938 0.64765096 0.93608952 0.64173681 0.97033072 0.63232464 0.93573773 0.63239318
		 0.96829927 0.61521298 0.93326962 0.62255585 0.96300733 0.59907717 0.92891574 0.61363405
		 0.95369595 0.58559889 0.92423671 0.60499346 0.94180834 0.57405114 0.91775757 0.59743518
		 0.92740756 0.56512606 0.90949965 0.59114963 0.91298091 0.5596717 0.90114009 0.58732945
		 0.89595526 0.55714524 0.89082187 0.58489776 0.8805297 0.55680382 0.88123214 0.58611375
		 0.86386764 0.55976707 0.87039441 0.58993298 0.84665567 0.56744474 0.8611424 0.59576148
		 0.83237463 0.57829952 0.85332727 0.60351783 0.81871456 0.59534121 0.84755528 0.6134308
		 0.85474926 0.61796272 0.85944605 0.6087752 0.86526686 0.60192358 0.87323564 0.59597284
		 0.88217962 0.59243405 0.89043939 0.59133267 0.89918876 0.59288704 0.90639442 0.59614879
		 0.91318762 0.6016013 0.91900772 0.60845357 0.92340183 0.61620224 0.9268167 0.62420523
		 0.92901957 0.63320434 0.92950869 0.64151603 0.92838931 0.64932346 0.92604256 0.65682596
		 0.92232674 0.66365308 0.91711134 0.67043954 0.86025059 0.62043267 0.86443096 0.61222947
		 0.86927885 0.60584927 0.8761524 0.60101241 0.8834914 0.59811401 0.89024538 0.59725845
		 0.89798683 0.59843117 0.90358329 0.60113519 0.90945292 0.60571915 0.91338438 0.66682494
		 0.91796893 0.66073865 0.92070788 0.65496957 0.92280382 0.64841813 0.92385566 0.64132679
		 0.92328185 0.63355356 0.9213472 0.62581807 0.918455 0.6184907 0.91470766 0.61179167
		 0.88417381 0.66874903 0.89063746 0.6695987 0.87864721 0.66689843 0.87399703 0.66403216
		 0.87026399 0.6606738 0.86793649 0.65659535 0.86609042 0.65055835 0.89568955 0.66918433
		 0.86489666 0.64359838 0.90029794 0.66773045 0.86493802 0.63779837 0.86632764 0.63043249
		 0.90388584 0.66605473 0.86828762 0.62341267 0.87161011 0.61678737 0.87511921 0.61157733
		 0.88020432 0.6079877 0.88548684 0.60595167 0.89022857 0.60537624 0.89586127 0.60609162
		 0.89968318 0.60779911 0.90417987 0.61132318 0.90736407 0.66231966 0.91118914 0.65747547
		 0.91324782 0.65288013 0.91498125 0.6472553 0.91600704 0.64148837 0.91548294 0.63507026
		 0.91373384 0.62827247 0.9113785 0.62179154 0.90835404 0.61622769 0.88595313 0.66248894
		 0.8900125 0.66308069 0.88220334 0.66116762 0.87898391 0.65916353 0.87653303 0.65642476
		 0.87467778 0.65291858 0.87336451 0.64847612 0.89379042 0.66275448 0.87263232 0.64320838
		 0.89732182 0.66174436 0.87276113 0.63799715 0.873748 0.63210362 0.90028822 0.66025722
		 0.8753857 0.62634832 0.87749892 0.62131333 0.87989068 0.61761349 0.88297659 0.61518198
		 0.88631952 0.61367184 0.89009464 0.61293638 0.89333737 0.61335832 0.89643824 0.61478281
		 0.89987034 0.61734951 0.90277445 0.65765142 0.90496653 0.65424341 0.90652448 0.65050834
		 0.90778232 0.64605016 0.90834588 0.64119256 0.90799469 0.63589871 0.90678149 0.63039762;
	setAttr ".uvst[0].uvsp[3000:3142]" 0.9048624 0.62516946 0.90242487 0.62066627
		 0.88740122 0.65758598 0.88997436 0.65802401 0.88488799 0.65673697 0.8830716 0.6552496
		 0.88158929 0.6530413 0.88042343 0.65022337 0.87963384 0.64669847 0.89248365 0.65763789
		 0.8792482 0.64258242 0.89496619 0.65713602 0.87936783 0.63816088 0.88003224 0.63326526
		 0.89709806 0.6560384 0.88115197 0.62867433 0.88245261 0.62489951 0.88404685 0.62199688
		 0.88603604 0.62007093 0.88806069 0.61910534 0.89012903 0.61879581 0.89228064 0.61900669
		 0.89428836 0.61999035 0.89627063 0.62169182 0.89848679 0.65416056 0.89959139 0.65159613
		 0.90064716 0.64871019 0.90137285 0.64515817 0.90168792 0.64109629 0.90142739 0.63668638
		 0.90062743 0.63216674 0.89944893 0.62790906 0.89796513 0.62436652 0.88526541 0.63394105
		 0.88499081 0.6380406 0.8951059 0.63350588 0.89550108 0.63742387 0.89024645 0.63792557
		 0.89016187 0.63420653 0.88501602 0.64196926 0.89566362 0.64121449 0.8903088 0.64155281
		 0.89453995 0.62983817 0.89014125 0.63075072 0.8857798 0.63010645 0.89387167 0.62676531
		 0.89311397 0.62449747 0.89217532 0.6230759 0.89095211 0.62258679 0.89037585 0.62250704
		 0.88929683 0.6223197 0.88887763 0.62306494 0.88747692 0.62458956 0.88652903 0.62691367
		 0.8901974 0.62773317 0.89029938 0.62541753 0.8904351 0.62413925 0.88524342 0.64551765
		 0.89031255 0.64484257 0.89552593 0.64467514 0.89520228 0.64766467 0.89489722 0.65019572
		 0.894629 0.65201008 0.89433318 0.65307766 0.89345074 0.65396631 0.89178228 0.6546244
		 0.88986331 0.65478587 0.88806415 0.6542986 0.8867994 0.65337706 0.88664585 0.65250438
		 0.88599479 0.65074039 0.88549191 0.64831853 0.89024508 0.64764082 0.89039934 0.65012532
		 0.89083606 0.65252191 0.80551398 0.095722415 0.80642962 0.20550801 0.79033297 0.20533109
		 0.79209614 0.093568429 0.80551398 0.095722415 0.80475903 0.073157936 0.8265714 0.075904846
		 0.8191973 0.092349432 0.80642962 0.20550801 0.8230961 0.20515665 0.83893496 0.080751091
		 0.84904397 0.20448455 0.82809585 0.20480096 0.82517779 0.092660271 0.78381795 0.20507245
		 0.76296759 0.20498861 0.77047741 0.081794478 0.78661221 0.093108349 0.80475903 0.073157936
		 0.78459406 0.075576581 0.78381795 0.20507245 0.76296759 0.20498861 0.77047741 0.081794478
		 0.78661221 0.093108349 0.83893496 0.080751128 0.84904397 0.20448455 0.82809585 0.20480096
		 0.82517779 0.092660271 0.79033297 0.20533109 0.79209614 0.093568467 0.78459406 0.075576581
		 0.8265714 0.075904846 0.8191973 0.092349432 0.8230961 0.20515665 0.80679226 0.3204084
		 0.80586946 0.20977323 0.82209074 0.20995153 0.82031393 0.32257903 0.80679226 0.3204084
		 0.80755305 0.34314752 0.78557181 0.34037936 0.79300296 0.32380754 0.80586946 0.20977323
		 0.78907406 0.21012728 0.77311254 0.33549559 0.76292539 0.21080457 0.78403556 0.21048574
		 0.78697622 0.32349426 0.8286562 0.2102121 0.84966791 0.21029665 0.84210002 0.33444417
		 0.82584023 0.32304269 0.80755305 0.34314752 0.82787406 0.34071016 0.8286562 0.2102121
		 0.84966791 0.21029665 0.84210002 0.33444417 0.82584023 0.32304269 0.77311254 0.33549553
		 0.76292539 0.21080454 0.78403556 0.21048571 0.78697622 0.32349426 0.82209074 0.20995153
		 0.82031393 0.32257903 0.82787406 0.34071016 0.78557181 0.34037936 0.79300296 0.32380754
		 0.78907406 0.21012728;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 2353 ".vt";
	setAttr ".vt[0:165]"  2.080812693 196.60913086 10.76541615 0.21625145 196.60064697 11.17039394
		 0.12544565 191.13163757 11.62398148 2.13643098 191.11325073 11.20606518 3.85796762 196.60125732 9.90502167
		 3.99781966 191.09072876 10.30051899 5.58643198 196.56782532 8.67960739 5.69405222 191.099121094 9.014893532
		 7.025876045 196.50944519 7.12746239 7.13506889 191.071151733 7.35724878 8.077744484 196.47113037 5.2218442
		 8.25485325 191.039291382 5.47330093 8.9303751 196.40100098 3.18000293 9.11973 190.99751282 3.36323953
		 -1.51525581 191.1506958 11.37674046 -1.47111654 196.6043396 10.91837883 -3.057385445 196.60264587 10.28633881
		 -3.15740108 191.12380981 10.71908665 -4.40071011 196.59068298 9.47683048 -4.56695986 191.1285553 9.85357666
		 -5.74202633 196.58366394 8.41523457 -5.93540096 191.11476135 8.67173195 -7.0084147453 191.075454712 7.34469604
		 -6.85259438 196.55316162 7.15104055 -7.96030998 191.044631958 5.78045368 -7.74622107 196.53034973 5.57649755
		 -8.70913315 191.0041503906 4.13388109 -8.47407246 196.4793396 3.95925927 -9.3486414 190.97505188 2.076416254
		 -9.16165638 196.40577698 1.99810827 -9.63586712 196.32130432 -0.052669544 -9.72785854 190.92880249 0.032071032
		 -9.85958862 196.25233459 -2.06897521 -9.97130489 190.93151855 -1.96016455 -10.04750824 190.92102051 -3.90645504
		 -9.83383274 196.20558167 -4.019854069 -9.86585522 190.87554932 -5.80662727 -9.5524683 196.16792297 -5.83009338
		 -9.3875227 190.81616211 -7.50450277 -9.075011253 196.08265686 -7.47073221 -8.26344299 196.039489746 -9.063899994
		 -8.58336639 190.74952698 -9.091729164 -7.12108612 195.98591614 -10.53945923 -7.34796476 190.71139526 -10.64505005
		 -5.85547924 195.93060303 -11.6532526 -6.055978298 190.69213867 -11.72931385 -4.37753725 195.90681458 -12.51034451
		 -4.47833633 190.66864014 -12.62318516 -2.72984219 195.86988831 -13.14853954 -2.77364492 190.65484619 -13.24610615
		 -0.93150783 195.86042786 -13.49225712 -1.03484571 190.64419556 -13.57527637 0.73094976 190.61886597 -13.59648037
		 0.72618079 195.84915161 -13.51981449 2.5001843 190.63204956 -13.32615185 2.48512101 195.86410522 -13.22935772
		 3.95141864 195.88285828 -12.74493504 4.041136742 190.65344238 -12.84884739 5.44207096 195.94050598 -11.94677067
		 5.60142612 190.6592865 -12.071860313 6.73150635 195.9756012 -10.9725666 6.97790527 190.6953125 -11.086280823
		 8.10528851 190.71263123 -9.89128017 7.81913137 196.017929077 -9.78650188 8.98817158 190.74407959 -8.52816105
		 8.68132114 196.054519653 -8.46416092 9.63090324 190.77058411 -6.94430161 9.34739399 196.085968018 -6.95628786
		 9.99967766 190.81340027 -5.31019258 9.73199463 196.15870667 -5.41897249 9.93701077 196.22094727 -3.53550267
		 10.10426712 190.84942627 -3.46004558 10.037926674 190.8944397 -1.75389612 9.92459393 196.26872253 -1.854756
		 9.70685005 196.34675598 -0.14862175 9.85325718 190.92677307 0.014690308 9.40061855 196.37071228 1.52100825
		 9.54903412 190.94677734 1.67022014 -1.8083005 195.87457275 -9.33553982 -2.90981722 195.91384888 -8.94302654
		 -3.92519069 195.94837952 -8.33019829 -4.75181437 195.9985199 -7.60977793 -5.50853872 196.043365479 -6.58527184
		 -6.061231136 196.10913086 -5.46413946 -6.36865044 196.16085815 -4.40231228 -6.55451393 196.22853088 -3.16480231
		 -6.55382586 196.28068542 -1.81211555 -6.41316509 196.34510803 -0.42967147 -6.10050249 196.40447998 1.014470458
		 -5.61865902 196.44215393 2.37582541 -5.11556435 196.49539185 3.51415706 -4.4888835 196.54917908 4.60792446
		 -3.77121735 196.57551575 5.44321156 -2.86885571 196.58114624 6.1604228 -1.98926449 196.60229492 6.7147541
		 -0.91631186 196.6068573 7.14337206 0.14597936 196.60668945 7.30748034 1.26886702 196.5743866 7.047348499
		 2.48218036 196.57884216 6.4962635 3.67339802 196.57272339 5.64847374 4.62770081 196.54940796 4.61823034
		 5.31057358 196.46844482 3.35512686 5.91842031 196.39956665 1.88121068 6.27462244 196.35116577 0.67816126
		 6.52015114 196.32339478 -0.42693859 6.645751 196.26203918 -1.67415226 6.65631485 196.20965576 -2.8582058
		 6.53797531 196.16273499 -4.077197075 6.24740744 196.086395264 -5.12193251 5.82832146 196.04145813 -6.16188431
		 5.25789642 195.98829651 -7.06927824 4.52417183 195.90174866 -7.84252596 3.64532661 195.90011597 -8.56014252
		 2.62884998 195.870224 -9.079751015 1.66047335 195.87361145 -9.4065361 0.53512663 195.83135986 -9.53289318
		 -0.6489923 195.84440613 -9.52741432 -0.66978669 190.56616211 -9.61376381 0.50016475 190.55569458 -9.63700199
		 -1.78239429 190.60244751 -9.40937805 1.6988492 190.56230164 -9.49415874 2.75482845 190.59216309 -9.14645386
		 -2.96509981 190.61634827 -9.0073461533 -4.11808443 190.63975525 -8.34122658 -4.95697927 190.64649963 -7.64659262
		 -5.77271509 190.68318176 -6.58601379 -6.27892876 190.70802307 -5.54307032 -6.5872345 190.74047852 -4.40455484
		 -6.68598509 190.79345703 -3.09930253 -6.63257074 190.83947754 -1.7255379 -6.4719696 190.89848328 -0.40463632
		 -6.21190548 190.91107178 1.12447691 -5.76531029 190.93763733 2.53495383 -5.25418663 190.95861816 3.65458941
		 -4.58984089 190.9808197 4.76817989 -3.82808161 190.97398376 5.71362972 -2.94678783 191.016983032 6.44786882
		 -2.031980991 191.0057373047 7.069750786 -0.974096 191.025894165 7.46553898 0.10875949 191.019287109 7.65297461
		 1.33800352 191.034713745 7.37782621 2.64666057 190.99511719 6.78685188 3.7071352 190.99842834 5.90597963
		 4.70741796 190.97320557 4.75321817 5.454494 190.94422913 3.46793246 6.076784134 190.90840149 1.98318827
		 6.40370178 190.87693787 0.80103749 6.57637501 190.8722229 -0.37533286 6.71457481 190.82417297 -1.60699654
		 6.78451681 190.77555847 -2.80749226 6.71366739 190.73838806 -4.038304329 6.45239258 190.71452332 -5.19410467
		 6.047861099 190.68669128 -6.20170212 5.4630928 190.67332458 -7.10812521 4.72503328 190.63827515 -7.92403078
		 3.80555201 190.62254333 -8.60538864 0.20163733 195.81178284 10.99829865 -1.4110918 195.82290649 10.76176834
		 -2.98316574 195.82281494 10.1589222 -4.31217384 195.80731201 9.36065292 -5.64264202 195.8037262 8.32820702
		 -6.73073244 195.77874756 7.08091116 -7.66192293 195.75286865 5.54198599 -8.36756992 195.7015686 3.92702961
		 -9.018964767 195.63322449 1.9637872 -9.44936562 195.56089783 -0.075137526;
	setAttr ".vt[166:331]" -9.66212368 195.50282288 -2.064645529 -9.659132 195.45503235 -4.0011606216
		 -9.42318344 195.41136169 -5.79400063 -8.90854645 195.32948303 -7.39313745 -8.14047527 195.28317261 -8.97860241
		 -7.023567677 195.22888184 -10.44061661 -5.78402185 195.18202209 -11.53042889 -4.33160782 195.15875244 -12.41476917
		 -2.69588065 195.12545776 -13.027981758 -0.9320401 195.11564636 -13.38956165 0.72001773 195.10406494 -13.4023447
		 2.4564929 195.11524963 -13.11265087 3.90525246 195.13441467 -12.64081669 5.41334724 195.18452454 -11.88901615
		 6.68153906 195.21327209 -10.89953232 7.74206352 195.25437927 -9.72601986 8.57193279 195.29705811 -8.4024229
		 9.18322849 195.32940674 -6.88734913 9.59400463 195.39836121 -5.37974215 9.80086422 195.46051025 -3.52591348
		 9.779562 195.50933838 -1.85124958 9.6250658 195.5806427 -0.14673348 9.26048565 195.60473633 1.49745607
		 8.7626915 195.64019775 3.13905621 7.93667698 195.70541382 5.17396069 6.86735296 195.7366333 7.035298824
		 5.47988701 195.79045105 8.58561325 3.78719759 195.81866455 9.8030653 2.015180349 195.8249054 10.62724686
		 2.069278717 191.99829102 11.0029373169 3.90383267 191.9806366 10.13019371 5.54270887 191.98260498 8.83539867
		 6.95956087 191.95629883 7.22276068 8.033872604 191.91349792 5.35369253 8.89620495 191.87031555 3.28262091
		 9.36079788 191.83213806 1.61350584 9.63604641 191.81323242 -0.029795641 9.81898403 191.77336121 -1.77158678
		 9.89991093 191.72848511 -3.46806598 9.78291416 191.68873596 -5.29309702 9.44596863 191.64363098 -6.89251518
		 8.80635834 191.61360168 -8.44908333 7.9368825 191.59104919 -9.78588676 6.83505392 191.57710266 -10.9378643
		 5.51075602 191.53773499 -11.93686199 3.96315289 191.52651978 -12.69006443 2.46207452 191.5088501 -13.15386868
		 0.72239757 191.48962402 -13.41841984 -1.01012814 191.51060486 -13.37849712 -2.72163892 191.52490234 -13.068284035
		 -4.39625406 191.5401001 -12.47294712 -5.94479656 191.56248474 -11.58924961 -7.21020126 191.58612061 -10.52608681
		 -8.41294861 191.62054443 -9.0086088181 -9.15880966 191.67424011 -7.41981649 -9.58528805 191.73466492 -5.76168442
		 -9.7663517 191.77745056 -3.91434574 -9.73185635 191.80101013 -1.98061371 -9.55920887 191.81642151 0.00062956254
		 -9.1506567 191.86740112 2.025006056 -8.50997829 191.8971405 4.051905632 -7.76306581 191.93313599 5.66618538
		 -6.84291744 191.96356201 7.22890043 -5.74537325 192.00048828125 8.49322414 -4.42694569 192.0097351074 9.64200974
		 -3.067874193 192.002746582 10.51659393 -1.44658291 192.021850586 11.13027191 0.13055107 192.012054443 11.38725376
		 0.20996276 195.94389343 11.14914799 -1.45776296 195.95141602 10.90679073 -3.052067757 195.95278931 10.28678131
		 -4.39802122 195.94082642 9.47759914 -5.74833298 195.93473816 8.43029785 -6.86023712 195.90895081 7.16545868
		 -7.79538202 195.88557434 5.60550547 -8.51195621 195.83325195 3.97910166 -9.16801262 195.75831604 2.0034542084
		 -9.60142994 195.68005371 -0.05264391 -9.81511688 195.61717224 -2.061556339 -9.81559563 195.56813049 -4.013882637
		 -9.57168484 195.52568054 -5.82758808 -9.056962967 195.4453125 -7.45370531 -8.26723003 195.40086365 -9.057779312
		 -7.13016176 195.34968567 -10.53918076 -5.86300898 195.30393982 -11.64426136 -4.38878775 195.28193665 -12.52871418
		 -2.73471284 195.24769592 -13.15893269 -0.94251382 195.23603821 -13.52514935 0.73002434 195.22424316 -13.54293537
		 2.49001694 195.2381897 -13.24414539 3.95859313 195.26148987 -12.7608881 5.4813714 195.31645203 -11.99599552
		 6.77532959 195.34667969 -11.0043430328 7.85886383 195.38357544 -9.81226349 8.70521927 195.4178009 -8.47124004
		 9.33825874 195.4458313 -6.94246197 9.74909115 195.51541138 -5.41135359 9.95493031 195.58071899 -3.53340459
		 9.93432617 195.63339233 -1.84593809 9.76256275 195.70890808 -0.1308381 9.40894699 195.73039246 1.52953482
		 8.91104317 195.76104736 3.18391991 8.076838493 195.82489014 5.23323107 6.99527264 195.86398315 7.11793137
		 5.58143187 195.92034912 8.6881218 3.86308455 195.95196533 9.92199802 2.071200609 195.95579529 10.76756573
		 2.13790917 191.86030579 11.20215321 4.0083703995 191.83918762 10.30401039 5.68728781 191.84295654 8.99462891
		 7.13059521 191.82008362 7.34623003 8.23293781 191.78358459 5.45427465 9.10121536 191.73841858 3.3515892
		 9.56136131 191.69429016 1.66306472 9.84953117 191.67355347 0.0055046291 10.034099579 191.63838196 -1.75661409
		 10.11293125 191.59526062 -3.46638513 10.00018882751 191.5562439 -5.31751108 9.64456272 191.51107788 -6.9512701
		 8.99014568 191.47877502 -8.53611851 8.10334206 191.45205688 -9.90164566 6.9703927 191.43037415 -11.082695007
		 5.60866928 191.39099121 -12.088545799 4.036308765 191.37773132 -12.8526392 2.50296974 191.36204529 -13.33297443
		 0.73366296 191.34873962 -13.60438061 -1.03136766 191.3704071 -13.5662241 -2.77157998 191.38079834 -13.24276066
		 -4.47618771 191.39370728 -12.63000584 -6.056042194 191.41880798 -11.73692417 -7.35503578 191.44541931 -10.65741348
		 -8.58708858 191.48713684 -9.105896 -9.3555069 191.54856873 -7.49393988 -9.79968357 191.6076355 -5.79873848
		 -9.97949982 191.64889526 -3.91366005 -9.94467545 191.66937256 -1.96473455 -9.75985146 191.67709351 0.0321807
		 -9.3591938 191.72305298 2.076085567 -8.71928215 191.75950623 4.13197851 -7.96221781 191.7966156 5.77259016
		 -7.016423702 191.82745361 7.34672976 -5.90426922 191.85926819 8.64135361 -4.55051565 191.87214661 9.81698799
		 -3.15612721 191.86833191 10.69960308 -1.50473368 191.88980103 11.33738708 0.13104308 191.87768555 11.59934711
		 1.34199977 196.46708679 10.5517664 2.97848129 196.52128601 9.86596394 1.75836718 208.9413147 13.36000252
		 3.52980876 208.87608337 12.55622482 1.48151755 209.026687622 12.70378494 3.25299716 208.96166992 11.90004253
		 1.070496321 196.5728302 9.89500999 2.70698762 196.62705994 9.20894718 1.45366406 209.091506958 13.097056389
		 3.54074764 209.022277832 12.15143871 2.97935772 196.5821991 9.45647144 1.053071976 196.5184021 10.26384544
		 2.2624836 196.45967102 10.42095375 1.81200182 196.63516235 9.33102226 2.29962277 209.20385742 12.10860538
		 2.52449965 209.26618958 12.63818455 2.76115608 209.070739746 13.19794464 1.72906673 196.47981262 10.39063644
		 1.4575659 196.58555603 9.73382092 1.90539241 208.87484741 12.49521542;
	setAttr ".vt[332:497]" 1.95522749 208.9503479 12.85763454 2.18220663 208.7893219 13.15139484
		 2.6822052 196.51141357 9.99095058 3.21123862 208.69949341 12.67532063 3.16565776 208.84860229 12.29807949
		 2.93298793 208.77935791 12.018759727 2.41070843 196.61714172 9.33397102 4.77470779 196.262146 8.92862034
		 6.022519588 196.24749756 7.67479897 6.0051612854 208.68302917 10.50922775 7.40374565 208.58700562 9.10336399
		 5.50364017 208.76776123 10.0095748901 6.90164137 208.67385864 8.60103703 4.27038765 196.35913086 8.42575932
		 5.5182128 196.3444519 7.17120981 5.62938261 208.84318542 10.37702465 7.27377319 208.73625183 8.72157383
		 5.86548662 196.29760742 7.29652214 4.39669228 196.31489563 8.77282047 5.57457781 196.22277832 8.45816708
		 4.73780012 196.38365173 7.6231308 6.062385559 208.92048645 9.1451664 6.46487093 208.977005 9.54522991
		 6.89331913 208.78355408 9.97767448 5.069857597 196.25866699 8.63240814 4.5655365 196.35562134 8.12934971
		 5.81121874 208.59159851 9.6652317 5.99362183 208.67045593 9.97565556 6.31273317 208.50674438 10.16559219
		 5.79661751 196.25015259 7.90207958 7.12377119 208.39993286 9.34174633 6.94945955 208.55183411 9.0054588318
		 6.6227541 208.48329163 8.83936501 5.29231024 196.34709167 7.39860535 -4.6107688 196.262146 8.93696499
		 -5.85857868 196.24749756 7.68314409 -6.05494833 208.70426941 10.50194836 -7.38244057 208.43634033 9.090782166
		 -5.54765654 208.78594971 10.0029754639 -6.87522745 208.51773071 8.58872604 -4.10644913 196.3591156 8.43410015
		 -5.35427237 196.3444519 7.17955637 -5.67764282 208.87309265 10.37092304 -7.24327517 208.57296753 8.70928574
		 -5.70155048 196.29760742 7.30486441 -4.2327528 196.31488037 8.78116512 -5.41063881 196.22273254 8.46650982
		 -4.57385969 196.38366699 7.63147783 -6.073324203 208.85084534 9.13530445 -6.48178434 208.90072632 9.53359509
		 -6.91410971 208.71118164 9.96576214 -4.90591669 196.25868225 8.6407547 -4.40159607 196.35562134 8.13769436
		 -5.84599924 208.56164551 9.65515232 -6.033828735 208.64978027 9.96561337 -6.35221004 208.4744873 10.15442753
		 -5.6326766 196.25015259 7.91042471 -7.11893988 208.26318359 9.32756519 -6.93703794 208.40821838 8.99194431
		 -6.61160517 208.34408569 8.82603264 -5.12837029 196.34709167 7.40694952 6.40665865 196.080474854 7.55407333
		 7.32874393 196.080474854 6.046166897 7.81421089 208.39648438 8.73992062 8.93234921 208.11224365 6.92874861
		 7.21381617 208.50997925 8.36692524 8.33023453 208.22964478 6.55601406 5.7995286 196.18510437 7.18268013
		 6.72158861 196.18530273 5.67464304 7.41667604 208.59368896 8.70833778 8.72780418 208.27938843 6.57913971
		 7.088335037 196.13627625 5.71552086 6.0029716492 196.13616943 7.49052954 7.074950695 196.045333862 6.91100216
		 6.067541122 196.21916199 6.29463959 7.59410763 208.5473938 7.33927155 8.072972298 208.57545471 7.63821411
		 8.58924294 208.36286926 7.95929909 6.62469053 196.079864502 7.19759035 6.017545223 196.18457031 6.82615757
		 7.44271708 208.2702179 7.93151522 7.68699217 208.34344482 8.19956017 8.042320251 208.15353394 8.30470657
		 7.16174269 196.079910278 6.3193078 8.69480991 207.93383789 7.24319601 8.45418549 208.091094971 6.95103121
		 8.093683243 208.044540405 6.86983442 6.55459738 196.18479919 5.94779921 -6.16615438 196.080474854 7.39627361
		 -7.088236809 196.080459595 5.88836527 -7.79578829 208.35954285 8.8758955 -8.84509468 208.076599121 7.061358452
		 -7.19047451 208.47607422 8.48682022 -8.24032211 208.2000885 6.67105865 -5.55901909 196.18511963 7.024881363
		 -6.48108149 196.18528748 5.51684046 -7.39586353 208.56309509 8.82674599 -8.63402557 208.2502594 6.69376898
		 -6.84782362 196.1362915 5.55772018 -5.76246309 196.13618469 7.33273077 -6.83443928 196.045333862 6.75320196
		 -5.8270359 196.21914673 6.13683844 -7.54261923 208.52331543 7.46907091 -8.028150558 208.53549194 7.78365707
		 -8.54581928 208.32183838 8.11384392 -6.38418341 196.079864502 7.039790154 -5.77703524 196.18457031 6.66835737
		 -7.41482687 208.21644592 8.069381714 -7.66439772 208.29022217 8.34354019 -8.019171715 208.092529297 8.45711517
		 -6.92124033 196.079910278 6.16150808 -8.62361813 207.88053894 7.39055204 -8.37673569 208.045913696 7.088732243
		 -8.018364906 207.99789429 7.0012903214 -6.31408739 196.18479919 5.78999853 7.28832293 195.98948669 5.69509697
		 8.13237572 195.97271729 4.142241 9.32096577 207.95657349 6.82351494 10.16715813 207.52212524 5.11813164
		 8.7070961 208.10835266 6.48041821 9.55386829 207.67773438 4.77487946 6.66835213 196.1257782 5.35666132
		 7.51240826 196.10897827 3.80380535 8.94244957 208.19444275 6.79975176 9.9416008 207.70036316 4.79210854
		 7.87827015 196.043746948 3.82522058 6.88475466 196.063552856 5.65307474 7.9211483 195.93518066 5.018111229
		 6.89247513 196.16131592 4.45656443 8.95649624 208.085678101 5.51986217 9.45176792 208.072540283 5.79818392
		 9.97247601 207.82650757 6.091436386 7.48783875 195.98464966 5.32779741 6.86786842 196.1209259 4.98936081
		 8.86810875 207.80755615 6.069820881 9.1365633 207.87124634 6.32016039 9.47931099 207.64463806 6.41391945
		 7.97944927 195.9750061 4.4233613 9.96720982 207.35412598 5.41505861 9.70998001 207.52703857 5.1454525
		 9.35273933 207.50186157 5.071339607 7.35948753 196.11129761 4.084927559 -7.13929129 195.99034119 5.63678217
		 -7.98335028 195.973526 4.08391428 -9.21423817 207.8447113 6.84474945 -10.10808945 207.58711243 5.11625338
		 -8.60091972 208.015426636 6.50958872 -9.49505711 207.76089478 4.78101826 -6.51932383 196.12646484 5.29830313
		 -7.36338043 196.1096344 3.74543667 -8.83234215 208.08543396 6.83091259 -9.88599873 207.79405212 4.79672956
		 -7.72924852 196.04447937 3.76686525 -6.73572636 196.064285278 5.59472847 -7.77211952 195.93617249 4.95983171
		 -6.74344969 196.16204834 4.39820862 -8.87364864 208.063400269 5.53081942 -9.36789513 208.014541626 5.79695702
		 -9.88908005 207.76321411 6.086372375 -7.33880615 195.9855957 5.26950312 -6.71883535 196.12171936 4.9310236
		 -8.77348709 207.73381042 6.081924438 -9.039226532 207.77633667 6.3291626 -9.38544559 207.55284119 6.41652298
		 -7.83042574 195.97592163 4.36505842 -9.90011406 207.36810303 5.40734434;
	setAttr ".vt[498:663]" -9.64566231 207.56222534 5.14143801 -9.28667641 207.53987122 5.071831703
		 -7.21046114 196.11207581 4.026580811 8.25978374 195.87249756 4.09919548 8.85430717 195.84590149 2.43457699
		 10.24977493 207.51019287 4.80628777 10.90594196 207.063583374 2.83163929 9.60023499 207.70503235 4.56328201
		 10.25641346 207.26345825 2.58854151 7.59410763 196.0026092529 3.85953164 8.18863106 195.97598267 2.19491529
		 9.87470436 207.78912354 4.85653687 10.64856529 207.29049683 2.53243232 8.55387306 195.91291809 2.16009474
		 7.85407019 195.94425964 4.11949682 8.78094578 195.81483459 3.3327868 7.67643595 196.030715942 2.9351325
		 9.72951794 207.6370697 3.49232626 10.24895 207.56991577 3.68744159 10.80605221 207.30496216 3.89647698
		 8.4002552 195.86491394 3.70534587 7.73458099 195.99502563 3.46568394 9.70482063 207.35745239 4.091753483
		 9.9999361 207.40386963 4.30389547 10.35361862 207.15666199 4.33488321 8.74654675 195.84962463 2.73584175
		 10.73188591 206.84963989 3.18187809 10.44492435 207.046783447 2.94683719 10.081212044 207.042541504 2.93828773
		 8.080872536 195.97975159 2.49618077 -7.96381474 195.87298584 3.9775517 -8.55834293 195.84606934 2.31287789
		 -10.19121552 207.46195984 4.79144001 -10.82322788 207.010314941 2.85718608 -9.53867626 207.64698792 4.55173826
		 -10.1703558 207.19671631 2.61694694 -7.29817772 196.0030670166 3.73785949 -7.8927083 195.97615051 2.073194027
		 -9.81628799 207.74304199 4.84165096 -10.5613718 207.22442627 2.56280708 -8.25793743 195.91308594 2.038377523
		 -7.5581255 195.94476318 3.99783778 -8.48494434 195.81515503 3.21113992 -7.38050032 196.031005859 2.81344223
		 -9.65689754 207.57167053 3.49841762 -10.181674 207.52210999 3.68600368 -10.74020195 207.26623535 3.89388299
		 -8.10426426 195.86534119 3.58370376 -7.43862724 195.99542236 3.34401631 -9.63927937 207.28837585 4.084474087
		 -9.93690777 207.33995056 4.29265976 -10.29064846 207.096237183 4.32387209 -8.45055962 195.84988403 2.61416602
		 -10.65608692 206.80879211 3.1964674 -10.36580276 206.99656677 2.96607995 -10.0011949539 206.98332214 2.95758176
		 -7.78493261 195.97994995 2.37447834 8.66988277 195.61250305 2.054798841 8.94965267 195.59002686 0.29479173
		 10.95522308 207.015823364 2.55400443 11.22644806 206.56774902 0.65291929 10.27856159 207.23468018 2.45323706
		 10.54687691 206.7769165 0.55120504 7.97013235 195.7487793 1.94993746 8.25012016 195.72627258 0.18926167
		 10.60174561 207.30258179 2.67629528 10.91714954 206.77035522 0.43614656 8.60292244 195.66117859 0.084659025
		 8.27340889 195.68769836 2.15697646 9.043967247 195.55334473 1.19024718 7.88323212 195.77941895 1.015270352
		 10.20198154 207.15911865 1.44607747 10.74722385 207.10760498 1.52018094 11.33226585 206.85383606 1.61465383
		 8.73757935 195.60430908 1.63262153 8.037944794 195.74055481 1.52736402 10.29153633 206.91706848 1.98786008
		 10.61839104 206.94644165 2.12649465 10.9705658 206.71017456 2.089822769 8.90015221 195.5917511 0.60890478
		 11.12540436 206.42228699 0.98405242 10.79965401 206.59791565 0.82514101 10.44445324 206.61387634 0.88295096
		 8.20065117 195.72796631 0.50325131 -8.57090855 195.63160706 2.2422719 -8.846241 195.60990906 0.4964689
		 -10.98536682 206.99246216 2.61498666 -11.25600815 206.68395996 0.70459473 -10.29586411 207.16566467 2.51486063
		 -10.56584263 206.8528595 0.60305756 -7.87328577 195.76704407 2.13059783 -8.14862728 195.74542236 0.38479477
		 -10.62014008 207.23710632 2.73916745 -10.93843269 206.87457275 0.48752162 -8.50066566 195.68055725 0.28263834
		 -8.17657471 195.70605469 2.33760047 -8.94033241 195.57376099 1.39262927 -7.78280878 195.79859924 1.20733345
		 -10.23011303 207.1998291 1.50293374 -10.78892517 207.18415833 1.57529092 -11.37750435 206.93606567 1.66891837
		 -8.63568497 195.62428284 1.82939851 -7.93806505 195.75975037 1.71772146 -10.32073975 206.89610291 2.045148849
		 -10.65378189 206.94494629 2.18364954 -11.011113167 206.72746277 2.14552736 -8.79611206 195.61199951 0.81257933
		 -11.16181087 206.51081848 1.036061049 -10.83162594 206.6893158 0.87724739 -10.47012329 206.66807556 0.93519086
		 -8.098487854 195.74754333 0.70090401 9.12700081 195.46141052 0.11144834 9.25421906 195.45805359 -1.65167105
		 11.59429455 206.49052429 0.51472521 11.77016926 205.86476135 -1.72316515 10.91413784 206.68106079 0.44785887
		 11.086480141 206.069519043 -1.78226197 8.42585564 195.61462402 0.061301745 8.55306816 195.61131287 -1.7018224
		 11.25570297 206.77510071 0.66674638 11.45803547 206.092575073 -1.9490757 8.89368057 195.53991699 -1.83428609
		 8.74392891 195.54382324 0.24106587 9.42230415 195.40646362 -0.76764482 8.25893211 195.66072083 -0.8508482
		 10.77825928 206.45243835 -0.69174665 11.32314014 206.41729736 -0.62924224 11.90733051 206.16870117 -0.57593006
		 9.15668392 195.457901 -0.30590537 8.45553017 195.61108398 -0.35604778 10.88602257 206.31394958 -0.055910874
		 11.22351551 206.36988831 0.080861583 11.56591702 206.12330627 0.010623437 9.23084164 195.45629883 -1.33273888
		 11.66545773 205.68299866 -1.30887699 11.3397665 205.85957336 -1.46924734 10.98433781 205.87445068 -1.3741188
		 8.52970409 195.60961914 -1.38288498 -8.97995377 195.46955872 0.27963069 -9.11175632 195.46620178 -1.51298404
		 -11.77457047 206.47410583 0.44579118 -11.88895988 206.054122925 -1.66557395 -11.074745178 206.63801575 0.3913191
		 -11.19022465 206.22438049 -1.71926391 -8.27965832 195.62231445 0.22362377 -8.41159821 195.61891174 -1.56970263
		 -11.41755199 206.71374512 0.60341102 -11.55501938 206.24142456 -1.87956476 -8.7525177 195.54763794 -1.70399559
		 -8.59723854 195.55163574 0.4067454 -9.27621937 195.41508484 -0.60561138 -8.11435318 195.66853333 -0.69897431
		 -10.93653774 206.6305542 -0.69173831 -11.5084753 206.63438416 -0.64811605 -12.099956512 206.37989807 -0.60080844
		 -9.0096960068 195.46633911 -0.13812119 -8.30940437 195.61904907 -0.19412753 -11.065709114 206.36730957 -0.10560269
		 -11.41380119 206.42695618 0.02019118 -11.76579475 206.20578003 -0.051357675 -9.086630821 195.46479797 -1.18290293
		 -11.82100201 205.90470886 -1.28388119 -11.48044205 206.079345703 -1.43014956 -11.12059021 206.060775757 -1.33830976
		 -8.38645267 195.61753845 -1.23943126 9.167243 195.35678101 -1.91232407;
	setAttr ".vt[664:829]" 9.10072422 195.34397888 -3.67889023 11.56045151 205.89295959 -2.013409376
		 11.44632149 205.47395325 -3.95475006 10.8618803 206.074462891 -1.98546028 10.74738407 205.65261841 -3.92735004
		 8.46127129 195.4912262 -1.88658798 8.39475536 195.47836304 -3.65314007 11.22555923 206.16421509 -1.82661378
		 11.093318939 205.6915741 -4.11323071 8.72050381 195.41497803 -3.82164097 8.79879761 195.43011475 -1.74224699
		 9.36566067 195.30337524 -2.81787777 8.19428825 195.52641296 -2.77515316 10.59265137 205.99919128 -2.96629214
		 11.15244198 205.92744446 -2.99235129 11.75152111 205.69456482 -3.011805773 9.15098572 195.35108948 -2.33017373
		 8.44501686 195.48554993 -2.3044281 10.78935432 205.71315002 -2.4448185 11.14480972 205.76312256 -2.36864257
		 11.48849869 205.53286743 -2.47223663 9.11234188 195.34411621 -3.35907769 11.41349411 205.24156189 -3.60106373
		 11.058504105 205.43240356 -3.69787931 10.71417904 205.41828918 -3.57383251 8.40637589 195.47853088 -3.33332515
		 -9.21287632 195.34396362 -1.82800305 -9.14635754 195.32975769 -3.59431481 -11.64747238 205.95819092 -1.90368748
		 -11.56535244 205.81269836 -3.85099888 -10.94088554 206.10203552 -1.87751746 -10.85892582 205.95463562 -3.82501698
		 -8.5068655 195.47953796 -1.8025614 -8.4403429 195.465271 -3.56887412 -11.30110073 206.16772461 -1.71875918
		 -11.2049675 205.99687195 -4.011201859 -8.76610565 195.40132141 -3.73724556 -8.84440804 195.41809082 -1.65814006
		 -9.41132736 195.28898621 -2.73320198 -8.23988152 195.51394653 -2.69098854 -10.69708729 206.22511292 -2.86120176
		 -11.26958656 206.22955322 -2.88638163 -11.86991501 205.99375916 -2.90450811 -9.19664192 195.3374939 -2.24567032
		 -8.49063015 195.47305298 -2.22022915 -10.88988018 205.88291931 -2.33636189 -11.24697399 205.93763733 -2.25959158
		 -11.59640408 205.74009705 -2.3624413 -9.15799046 195.32974243 -3.27444625 -11.53967857 205.61247253 -3.49557614
		 -11.18162918 205.79344177 -3.59357357 -10.83292961 205.75102234 -3.46957994 -8.45197678 195.46536255 -3.24900365
		 9.33353043 195.32582092 -3.91210318 8.99253654 195.35449219 -5.64653826 11.74130249 205.40289307 -4.26403666
		 11.27147865 204.84188843 -6.34944534 11.055592537 205.58283997 -4.12296057 10.58629608 205.024261475 -6.20902538
		 8.64499187 195.48010254 -3.77367258 8.30399609 195.50868225 -5.50808954 11.44361877 205.66896057 -4.0046873093
		 10.89637566 205.049072266 -6.45871925 8.59727287 195.43948364 -5.72659922 8.99865437 195.40577698 -3.68502998
		 9.38677502 195.28741455 -4.83868456 8.24433231 195.54327393 -4.60895824 10.61662865 205.42692566 -5.14757776
		 11.16782475 205.34152222 -5.26652288 11.75183964 205.11091614 -5.38166475 9.25231075 195.3303833 -4.32254839
		 8.56377888 195.48460388 -4.18409824 10.90115356 205.21272278 -4.61971903 11.26891327 205.26089478 -4.59125328
		 11.58590984 205.026092529 -4.76067924 9.05381012 195.34753418 -5.33270407 11.2993021 204.63760376 -5.97349644
		 10.93432426 204.81974792 -6.0191679 10.61419773 204.82040405 -5.83319855 8.3652792 195.50169373 -5.19424582
		 -9.1659956 195.28729248 -3.86684322 -8.8249054 195.31176758 -5.60067987 -11.82015419 205.4216156 -4.19231081
		 -11.39832211 205.12261963 -6.20127869 -11.13046837 205.57055664 -4.047437668 -10.70927906 205.27539063 -6.058547974
		 -8.47738171 195.44387817 -3.72910881 -8.13630581 195.46846008 -5.46295691 -11.51519871 205.6399231 -3.93399954
		 -11.020326614 205.30136108 -6.30401134 -8.42959976 195.39810181 -5.68118143 -8.83107758 195.36914063 -3.64029646
		 -9.21924973 195.24478149 -4.7925334 -8.076681137 195.50476074 -4.56401014 -10.72536755 205.62289429 -5.036808491
		 -11.2879467 205.6300354 -5.16095781 -11.87033939 205.38737488 -5.27849054 -9.084781647 195.28974915 -4.27680397
		 -8.3961792 195.44641113 -4.13907051 -10.99603462 205.33248901 -4.53301811 -11.3640213 205.38867188 -4.50975561
		 -11.68556499 205.18341064 -4.67726851 -8.88622761 195.30459595 -5.28666353 -11.42893028 204.96080017 -5.84155178
		 -11.063738823 205.13369751 -5.88047409 -10.73918629 205.10462952 -5.69692421 -8.19761944 195.46130371 -5.14893675
		 9.135602 195.36688232 -5.73419142 8.54020596 195.3903656 -7.39874697 11.48830605 204.64172363 -6.5569067
		 10.72215939 204.25170898 -8.38629341 10.83217335 204.84408569 -6.31351662 10.067336082 204.46018982 -8.14307213
		 8.4788332 195.5369873 -5.49636889 7.88342333 195.56033325 -7.16090155 11.23222446 204.89733887 -6.27104568
		 10.33872795 204.47265625 -8.42506599 8.13930607 195.48338318 -7.41995287 8.84017467 195.45591736 -5.46064997
		 9.048983574 195.32015991 -6.6578331 7.9592557 195.60224915 -6.2631979 10.25337219 204.82020569 -7.17806292
		 10.77846527 204.73059082 -7.37963152 11.33606148 204.46502686 -7.58104849 8.99399662 195.36976624 -6.12788963
		 8.33724785 195.53982544 -5.89005947 10.60575676 204.53942871 -6.74012184 10.97276402 204.56538391 -6.77652454
		 11.25925446 204.3276825 -6.9826169 8.64736176 195.38391113 -7.097383976 10.80011749 204.046875 -8.043800354
		 10.43535423 204.24879456 -8.026177406 10.14527893 204.25323486 -7.80111456 7.99059343 195.55392456 -6.85953712
		 -9.13875294 195.35810852 -5.71957445 -8.54285812 195.37760925 -7.38370943 -11.57573605 204.76715088 -6.44571686
		 -10.89824772 204.61605835 -8.24800491 -10.91651154 204.9618988 -6.19961643 -10.23885441 204.80982971 -8.0016078949
		 -8.48183441 195.52902222 -5.48259306 -7.88593817 195.54853821 -7.14672709 -11.31088352 205.001663208 -6.1592617
		 -10.5137043 204.82672119 -8.28107929 -8.14183617 195.47090149 -7.40545893 -8.84326172 195.44798279 -5.44663095
		 -9.052007675 195.30871582 -6.64232445 -7.9620409 195.59233093 -6.24912834 -10.39460278 205.10217285 -7.054084301
		 -10.935462 205.070480347 -7.26138258 -11.48940849 204.79136658 -7.46352148 -8.99711704 195.35974121 -6.11278439
		 -8.34020424 195.53065491 -5.87581444 -10.72023487 204.74714661 -6.62482643 -11.087349892 204.77648926 -6.66395569
		 -11.37894726 204.55236816 -6.86972427 -8.65016556 195.37158203 -7.082103252 -10.97389126 204.42324829 -7.91546202
		 -10.61172581 204.62846375 -7.89417219 -10.31418991 204.61094666 -7.66895914 -7.9932642 195.5425415 -6.84512234
		 8.47619534 195.23838806 -7.71884012 7.47284269 195.34277344 -9.16981411 10.6724205 204.12573242 -8.75966072
		 9.39932442 203.79806519 -10.40981293 10.10478687 204.32769775 -8.35408688;
	setAttr ".vt[830:995]" 8.8344183 204.018051147 -10.006690979 7.90728712 195.41148376 -7.31317472
		 6.9033618 195.51591492 -8.76345444 10.50678253 204.36590576 -8.40590382 9.017216682 204.033813477 -10.35608482
		 7.082206249 195.44465637 -9.082698822 8.26358604 195.32180786 -7.37518835 8.15330696 195.23164368 -8.58950806
		 7.2089324 195.5189209 -7.91584063 9.3024826 204.33752441 -9.073664665 9.7609396 204.24845886 -9.39908409
		 10.23848438 203.97770691 -9.7427969 8.23788643 195.2603302 -8.062111855 7.66888523 195.43336487 -7.65628767
		 9.76432037 204.058395386 -8.73005486 10.11342716 204.077148438 -8.85294437 10.32899761 203.84248352 -9.13316727
		 7.65368557 195.32164001 -8.90718651 9.57404137 203.59176636 -10.086305618 9.22755241 203.79754639 -9.97658634
		 9.0084533691 203.80451965 -9.68257713 7.084331512 195.49472046 -8.50095654 -8.48172283 195.23068237 -7.70524549
		 -7.47824049 195.33381653 -9.15647793 -10.81633472 204.24549866 -8.61780167 -9.55099773 204.0023345947 -10.32980728
		 -10.2400198 204.420578 -8.2161665 -8.97727108 204.19317627 -9.92879772 -7.9125638 195.40464783 -7.3001895
		 -6.9085083 195.50791931 -8.75072956 -10.64179516 204.45506287 -8.26580143 -9.15976429 204.20944214 -10.28232574
		 -7.087419987 195.43623352 -9.069815636 -8.26894855 195.31477356 -7.3620038 -8.15899754 195.22262573 -8.57549667
		 -7.21418238 195.51145935 -7.90285921 -9.45286655 204.51580811 -8.96693134 -9.93274403 204.50830078 -9.29323483
		 -10.41316319 204.24603271 -9.63379097 -8.24353218 195.25193787 -8.048232079 -7.67425585 195.42596436 -7.64303064
		 -9.91713715 204.22850037 -8.60091782 -10.2714138 204.26324463 -8.72130775 -10.4927187 204.052764893 -9.0026350021
		 -7.65921068 195.31262207 -8.89352798 -9.74096394 203.85101318 -9.99515724 -9.38769054 204.03338623 -9.89062023
		 -9.1638937 204.021881104 -9.59344769 -7.089607239 195.48669434 -8.48791504 7.17561245 195.44895935 -9.26854897
		 5.98973131 195.52836609 -10.57410049 9.22840977 203.63067627 -10.6126194 8.068422318 203.51895142 -12.51330471
		 8.74768353 203.91860962 -10.17418289 7.56627703 203.71812439 -12.061797142 6.67166519 195.64677429 -8.795928
		 5.48625374 195.7255249 -10.10177231 9.12835503 203.92835999 -10.28718185 7.72165298 203.76812744 -12.41640759
		 5.618186 195.64070129 -10.43899536 7.013801575 195.54733276 -8.90202618 6.73777962 195.42230225 -10.087848663
		 5.90188837 195.75041199 -9.30386353 7.79119825 204.013565063 -10.83304977 8.18269444 203.88011169 -11.12919044
		 8.58618259 203.54426575 -11.47171688 6.89338112 195.46603394 -9.57797813 6.38952398 195.66378784 -9.10541534
		 8.36720657 203.66362 -10.43553543 8.68358612 203.6464386 -10.58993912 8.84661388 203.38441467 -10.84709358
		 6.20299673 195.51243591 -10.33822632 8.23826885 203.2467041 -12.22830677 7.92615938 203.4699707 -12.074316978
		 7.73569441 203.44891357 -11.77575207 5.6993494 195.71002197 -9.8658247 -7.19117928 195.39216614 -9.24670315
		 -6.0041508675 195.4760437 -10.5530529 -9.52267361 203.78186035 -10.70756149 -8.28653526 203.40361023 -12.78827572
		 -9.02064991 204.050750732 -10.22496414 -7.80495787 203.60705566 -12.32671833 -6.68658876 195.59002686 -8.77439976
		 -5.50005865 195.67323303 -10.081035614 -9.39915752 204.081298828 -10.33998108 -7.93840885 203.65635681 -12.67963123
		 -5.63208103 195.58909607 -10.41832733 -7.029029369 195.49047852 -8.88043213 -6.75329685 195.36668396 -10.065805435
		 -5.91635656 195.69488525 -9.28235722 -8.080703735 204.019439697 -10.9704361 -8.50282097 203.936203 -11.3742094
		 -8.90885544 203.60844421 -11.77052593 -6.90901661 195.40917969 -9.55581093 -6.40451479 195.60699463 -9.083574295
		 -8.66801357 203.76927185 -10.53931808 -8.99605083 203.77354431 -10.71947289 -9.16666698 203.50421143 -11.019382477
		 -6.21789742 195.45840454 -10.31661987 -8.4835577 203.1516571 -12.51777363 -8.18258381 203.37443542 -12.36764812
		 -8.0049972534 203.36917114 -12.060267448 -5.71361589 195.65608215 -9.84453773 6.19033051 195.35769653 -10.3439312
		 4.67871332 195.3475647 -11.61739635 7.81002951 203.13237 -12.37486553 6.15944862 203.031982422 -13.80413818
		 7.38912678 203.45610046 -11.86838818 5.73766279 203.30625916 -13.29290104 5.75518417 195.57284546 -9.8176918
		 4.2470355 195.55470276 -11.090335846 7.77160168 203.50325012 -12.017720222 5.81156683 203.33177185 -13.70035553
		 4.31718922 195.45652771 -11.45052624 6.094349861 195.47344971 -9.95205784 5.56236601 195.28134155 -11.16410828
		 4.84293365 195.63237 -10.29035568 6.43089151 203.50230408 -12.43296719 6.78909779 203.34713745 -12.84210873
		 7.1444602 203.0088653564 -13.26759624 5.82983065 195.35359192 -10.64505005 5.39536285 195.56716919 -10.11865807
		 6.94546795 203.10038757 -12.13470364 7.24700451 203.079818726 -12.33329678 7.3742733 202.79547119 -12.63892269
		 4.94991493 195.3480072 -11.38677692 6.41401768 202.73603821 -13.46733189 6.12063599 203.00064086914 -13.30656719
		 5.99193621 203.014816284 -12.95650196 4.51748705 195.55680847 -10.8598938 -6.20008564 195.35368347 -10.33803749
		 -4.68832874 195.34382629 -11.61166286 -7.88092422 203.34222412 -12.41170788 -6.11362267 203.21386719 -13.89689255
		 -7.46275568 203.64276123 -11.8956213 -5.69983864 203.47276306 -13.37570286 -5.7645936 195.56910706 -9.81204605
		 -4.25627613 195.55119324 -11.084840775 -7.85030508 203.68637085 -12.041169167 -5.76840305 203.49287415 -13.78446388
		 -4.32649517 195.45298767 -11.44498158 -6.10383224 195.46954346 -9.94633007 -5.57248259 195.27734375 -11.15805054
		 -4.85244083 195.62879944 -10.28471375 -6.4435463 203.70832825 -12.50097561 -6.78772497 203.58901978 -12.93140125
		 -7.13864279 203.25942993 -13.36241627 -5.83984041 195.34959412 -10.63903809 -5.40500593 195.56347656 -10.11290359
		 -6.99063921 203.32548523 -12.19076443 -7.29431248 203.3163147 -12.39236736 -7.41054201 203.046463013 -12.70916271
		 -4.95978785 195.3441925 -11.38088894 -6.37533331 202.94673157 -13.56618214 -6.080750942 203.19944763 -13.40190601
		 -5.9604845 203.20970154 -13.045493126 -4.52698135 195.55326843 -10.8542614 2.80524898 194.94935608 -12.46359539
		 0.98353797 194.9846344 -13.056134224 3.71134567 202.99746704 -14.60290146 2.024371862 202.92630005 -15.088638306
		 3.5654521 203.37504578 -13.9623909 1.86661637 203.23091125 -14.43713188 2.60708761 195.15077209 -11.80353069
		 0.78837562 195.18283081 -12.39435482 3.82801461 203.41967773 -14.26662636;
	setAttr ".vt[996:1161]" 1.80932975 203.2467804 -14.83043671 0.72006607 195.091873169 -12.75696468
		 2.86264348 195.052215576 -12.060517311 1.94157481 194.90383911 -12.98369503 1.61521053 195.23526001 -11.88704586
		 2.62166071 203.46891785 -14.026163101 2.72137928 203.25596619 -14.5603981 2.86689115 202.90513611 -15.1035862
		 2.37152553 194.95944214 -12.60470486 2.17404175 195.16004944 -11.94422436 3.084893703 202.97967529 -13.9998703
		 3.2450707 202.93533325 -14.31455803 3.23776054 202.63516235 -14.64677811 1.31121075 194.97952271 -12.94956493
		 2.28340077 202.60308838 -14.91823006 2.11508226 202.87684631 -14.63369751 2.12673163 202.91227722 -14.26547813
		 1.11548793 195.17823792 -12.28808498 -2.72741032 194.88963318 -12.39987087 -1.63119161 195.062835693 -12.40059757
		 -4.12143993 203.059432983 -14.59508896 -2.54104042 202.85771179 -14.81083679 -3.89830351 203.32034302 -13.97357941
		 -2.32691765 203.16473389 -14.19560432 -2.42123628 195.071563721 -11.82448292 -1.32799876 195.24447632 -11.82546329
		 -4.16030455 203.36431885 -14.2854538 -2.30410838 203.14776611 -14.54338837 -1.37387896 195.17401123 -12.095324516
		 -2.66231346 194.97038269 -12.094347954 -2.26997209 194.91867065 -12.59034443 -1.76451647 195.22015381 -11.63577175
		 -3.038066864 203.47859192 -13.9291954 -3.21605587 203.33447266 -14.44064331 -3.40044093 203.0034790039 -14.95508194
		 -2.46706939 194.9309845 -12.40013027 -2.16163492 195.11277771 -11.82475948 -3.49770141 203.028121948 -13.96169472
		 -3.68780637 203.021697998 -14.27708626 -3.71838784 202.75700378 -14.58200836 -1.82880449 195.03175354 -12.40051365
		 -2.79582953 202.60803223 -14.69460678 -2.60559297 202.86695862 -14.41424561 -2.58025622 202.90437317 -14.077760696
		 -1.52510262 195.21336365 -11.82529354 4.40887308 194.49060059 -11.44289875 2.71059537 194.51495361 -12.411376
		 5.63519955 203.035995483 -13.47871494 3.93267894 203.05657959 -14.44833565 5.34711933 203.37382507 -12.87513065
		 3.65008378 203.34117126 -13.83144569 4.082144737 194.69563293 -10.84001541 2.38731956 194.71391296 -11.80609035
		 5.67231512 203.40664673 -13.10835743 3.66150069 203.3692627 -14.23983574 2.39005733 194.62203979 -12.17556286
		 4.3869319 194.5970459 -11.037136078 3.65048718 194.43695068 -12.13449764 3.11101151 194.7724762 -11.13246727
		 4.38212204 203.49977112 -13.1943388 4.60933685 203.31858826 -13.69553566 4.85831785 202.98860168 -14.20678711
		 4.0045084953 194.49642944 -11.67243862 3.67849135 194.70016479 -11.069122314 4.87666798 203.03477478 -13.044283867
		 5.1111021 202.99894714 -13.31345463 5.1660862 202.71788025 -13.65150452 3.01587677 194.51049805 -12.23647213
		 4.18325949 202.7353363 -14.20799255 3.95564723 203.0031280518 -13.96535683 3.89760327 203.022766113 -13.59283352
		 2.69189525 194.71080017 -11.63173389 -4.41035271 194.49539185 -11.44759274 -2.71194959 194.51902771 -12.41562939
		 -5.72864676 203.23052979 -13.51956654 -3.95594311 203.06817627 -14.46842957 -5.43984318 203.56645203 -12.91541386
		 -3.67521715 203.3578949 -13.85190201 -4.083605289 194.70037842 -10.84464073 -2.38865447 194.71798706 -11.81027508
		 -5.76677275 203.6033783 -13.14895725 -3.68132997 203.37190247 -14.2585392 -2.3913784 194.62599182 -12.1796999
		 -4.38839769 194.60189819 -11.041790009 -3.65196419 194.44146729 -12.13912106 -3.11244392 194.77693176 -11.13697815
		 -4.44965458 203.62660217 -13.22725201 -4.68223238 203.45903015 -13.73020363 -4.92322588 203.10845947 -14.23939133
		 -4.0060043335 194.50114441 -11.67716122 -3.67996597 194.70484924 -11.073770523 -4.96298313 203.21139526 -13.083325386
		 -5.20165062 203.18623352 -13.35371685 -5.25070667 202.89004517 -13.6903286 -3.017293692 194.51475525 -12.2409029
		 -4.21807098 202.77745056 -14.2320137 -3.98995972 203.043807983 -13.98898697 -3.93559909 203.073394775 -13.61760712
		 -2.69328499 194.7150116 -11.636096 1.029456019 194.66731262 -12.5085516 -0.14531851 194.6822052 -12.57730198
		 1.85400581 202.94833374 -14.80918884 0.27036047 202.88638306 -14.81361008 1.84252965 203.28070068 -14.15036964
		 0.25375181 203.23223877 -14.15794373 0.98952192 194.89347839 -11.82316113 -0.18513012 194.90820313 -11.89176846
		 2.018904448 203.27276611 -14.50847435 0.13098836 203.15318298 -14.50586128 -0.27042335 194.80340576 -12.2196703
		 1.11231279 194.78590393 -12.13883305 0.44600627 194.60046387 -12.76920986 0.37985331 194.97558594 -11.63186741
		 0.99379539 203.50396729 -13.98676872 0.97548425 203.27886963 -14.52836037 1.0096569061 202.97819519 -15.088396072
		 0.75156814 194.6708374 -12.52415943 0.71166527 194.89691162 -11.8387289 1.4065901 203.041854858 -14.074886322
		 1.48698843 202.97277832 -14.42025375 1.41974974 202.7358551 -14.74025917 0.067363665 194.67944336 -12.56429577
		 0.52588189 202.70671082 -14.7364521 0.43065953 202.95362854 -14.42065811 0.5113526 203.048110962 -14.078245163
		 0.027533829 194.9055481 -11.87878895 -0.19070381 195.32620239 -12.99415493 -1.065274596 195.37548828 -12.90328884
		 0.17393427 202.91059875 -15.067771912 -1.36355197 203.061019897 -14.90288925 0.26771483 203.26266479 -14.41756058
		 -1.26989627 203.41172791 -14.25268936 -0.10705755 195.5715332 -12.32052135 -0.9816283 195.62086487 -12.22972965
		 0.36590752 203.24093628 -14.78860664 -1.44602025 203.43440247 -14.59997177 -1.098397374 195.51042175 -12.53794956
		 -0.068949744 195.45227051 -12.64484501 -0.66233408 195.27001953 -13.17011738 -0.52354288 195.6771698 -12.052453041
		 -0.47395352 203.46951294 -14.13539696 -0.54239947 203.19473267 -14.64972305 -0.62799084 202.88372803 -15.2129631
		 -0.39769563 195.33879089 -12.97277737 -0.31404823 195.5841217 -12.29915524 -0.10437036 202.9772644 -14.27841949
		 -0.071094364 202.89031982 -14.62307167 -0.19802436 202.63800049 -14.93204498 -0.90704799 195.36741638 -12.919837
		 -1.093672395 202.69961548 -14.82483673 -1.12651062 202.9808197 -14.50294685 -1.00021851063 203.037841797 -14.17118073
		 -0.8234024 195.61274719 -12.24625874 -0.89442873 194.66680908 -12.58241558 -2.05647707 194.63970947 -12.41470242
		 -1.28030801 202.92907715 -15.049266815 -2.78624845 202.84129333 -14.85866737 -1.20040667 203.31819153 -14.40933037
		 -2.70819497 203.26960754 -14.2236557 -0.80077696 194.89933777 -11.90779972 -1.96261799 194.87278748 -11.74048328
		 -1.11103606 203.25012207 -14.76825523 -2.9097867 203.2853241 -14.56633377 -2.10962701 194.760849 -12.042057991
		 -0.74191999 194.79237366 -12.23921108 -1.51530528 194.57647705 -12.71980572;
	setAttr ".vt[1162:1327]" -1.35973799 194.96278381 -11.60080624 -1.92882299 203.55804443 -14.14421272
		 -1.9720515 203.14428711 -14.64001465 -2.054437876 202.83474731 -15.19349289 -1.16927814 194.66029358 -12.54264545
		 -1.075571179 194.89286804 -11.86811543 -1.53764987 203.05039978 -14.28292847 -1.50738335 202.93920898 -14.62320328
		 -1.61674702 202.66387939 -14.92456436 -1.8460772 194.64447021 -12.44500828 -2.46804047 202.48388672 -14.78540421
		 -2.51503563 202.76608276 -14.46760368 -2.38761973 202.8835907 -14.14556313 -1.75225997 194.87750244 -11.77071857
		 2.93563104 196.37689209 9.99072742 4.39708042 196.38006592 8.98580837 3.86927915 208.9599762 12.15122509
		 5.71503258 208.83789063 10.85224247 3.46333766 209.033462524 11.57874966 5.30407763 208.91314697 10.27693081
		 2.53357792 196.46530151 9.40386009 3.99507356 196.46855164 8.39750767 3.50071478 209.11181641 11.97121811
		 5.66009855 208.97709656 10.44543076 4.31322145 196.42729187 8.58461285 2.59293818 196.42349243 9.76836872
		 3.8102808 196.34936523 9.67452049 3.14321494 196.49607849 8.69947815 4.27981091 209.18199158 10.74538994
		 4.61521101 209.25067139 11.20086479 4.96367741 209.065078735 11.69528866 3.28131723 196.37759399 9.75354385
		 2.87927556 196.46604919 9.16631413 3.8918438 208.86076355 11.25629711 4.0051665306 208.945755 11.59721756
		 4.30299568 208.78648376 11.827528 4.13250971 196.37950134 9.16814709 5.38035536 208.66178894 11.062882423
		 5.2730794 208.80480957 10.69641972 4.97000885 208.73236084 10.48818779 3.73049307 196.46795654 8.58007813
		 -2.97988367 196.37689209 10.010416031 -4.44133949 196.38006592 9.0054969788 -3.83307004 208.69371033 12.1392355
		 -5.56206179 208.69306946 10.89439392 -3.43042207 208.78057861 11.5663023 -5.15955925 208.77961731 10.31643867
		 -2.57783246 196.46528625 9.4235487 -4.039327621 196.46855164 8.41719723 -3.47419572 208.85441589 11.95596886
		 -5.50944328 208.85334778 10.48805428 -4.35747766 196.42730713 8.60430813 -2.63719511 196.42347717 9.78805733
		 -3.85453725 196.34936523 9.69421101 -3.18747234 196.49609375 8.71916866 -4.18706322 208.97340393 10.75952435
		 -4.51103544 209.022064209 11.21832561 -4.85503244 208.82931519 11.71406651 -3.32557225 196.37760925 9.77323532
		 -2.92352962 196.46606445 9.18600368 -3.82767582 208.60842896 11.25627422 -3.94393063 208.68327332 11.59540844
		 -4.23028898 208.52146912 11.83010387 -4.17676497 196.37950134 9.1878376 -5.23411179 208.47422791 11.099607468
		 -5.12612486 208.63566589 10.73460007 -4.83158255 208.56097412 10.52281189 -3.77474976 196.46794128 8.59976673
		 -0.91884619 196.4875946 9.42762947 1.20014656 196.52906799 9.36988449 -1.30412304 208.86515808 11.72456741
		 1.23504722 208.89463806 11.65076542 -1.32639289 208.92398071 11.011324883 1.21076548 208.95491028 10.93786335
		 -0.94034427 196.59664917 8.71704388 1.17864764 196.63816833 8.65930653 -1.5421859 208.96913147 11.36671925
		 1.44135046 209.010131836 11.28088379 1.37636685 196.59068298 8.98747349 -1.11787403 196.54180908 9.055440903
		 0.16423047 196.47250366 9.63358879 0.12855986 196.65341187 8.45455647 -0.043553643 209.21115112 10.77306461
		 -0.022630088 209.32397461 11.34980011 -0.0045654038 209.14920044 11.95830631 -0.41766649 196.49717712 9.41492462
		 -0.43916586 196.60624695 8.7043438 -0.72095317 208.87945557 10.97720814 -0.83067137 208.96081543 11.33315754
		 -0.69725507 208.83935547 11.69134998 0.81650084 196.52140808 9.3811264 0.7836594 208.75898743 11.63730431
		 0.91228902 208.8873291 11.2714777 0.76044381 208.81242371 10.92386532 0.79500252 196.63044739 8.67054462
		 1.57518399 196.45310974 9.29749203 3.21128845 196.50515747 8.61062431 1.80261135 208.72570801 11.60529423
		 3.5726769 208.65071106 10.80263805 1.52575099 208.79777527 10.94758701 3.29588008 208.7230835 10.14495945
		 1.30298388 196.54374695 8.63876629 2.93909764 196.5958252 7.95163774 1.49785793 208.87176514 11.33953381
		 3.58321285 208.79089355 10.39507294 3.21176147 196.55789185 8.19999313 1.2859199 196.49661255 9.0086202621
		 2.49570656 196.44963074 9.16679001 2.044068575 196.60002136 8.073589325 2.34150863 208.96502686 10.34878063
		 2.56544518 209.038040161 10.87693214 2.8030262 208.85409546 11.44043064 1.96216238 196.46539307 9.13611221
		 1.68996477 196.55603027 8.47732639 1.9492197 208.63980103 10.74189091 1.99853039 208.7230072 11.10272408
		 2.2260623 208.56761169 11.39957142 2.9150815 196.49571228 8.7358036 3.25479031 208.47239685 10.92520428
		 3.20856571 208.61485291 10.54509926 2.97655535 208.53887939 10.26725769 2.64288807 196.58631897 8.076856613
		 -1.55599499 196.62640381 9.40960121 -3.24407148 196.6648407 8.86163902 -1.63634193 208.86743164 11.63361835
		 -3.47559905 208.79182434 10.9765625 -1.41736531 208.93864441 10.95383549 -3.25741506 208.86698914 10.29725075
		 -1.34033537 196.71260071 8.72968483 -3.028438568 196.75105286 8.18146133 -1.35671568 209.015060425 11.34165859
		 -3.52418613 208.93830872 10.56965637 -3.27917075 196.713974 8.45206642 -1.29214334 196.66873169 9.097187996
		 -2.48419476 196.6174469 9.35641861 -2.12638426 196.76045227 8.22805309 -2.28335595 209.095901489 10.42076874
		 -2.45989656 209.16430664 10.96583271 -2.64784145 208.98321533 11.54928493 -1.95517814 196.63543701 9.28107071
		 -1.73952079 196.72161865 8.60109711 -1.85504103 208.77429199 10.78546619 -1.87334275 208.85762024 11.14886379
		 -2.074077845 208.70329285 11.46526146 -2.93838549 196.65785217 8.96166706 -3.14288855 208.60412598 11.075259209
		 -3.13143826 208.74845886 10.69062424 -2.92349887 208.67337036 10.39527702 -2.72274733 196.74401855 8.28153229
		 3.060073853 196.35925293 8.94895649 4.5157156 196.30949402 7.93686295 3.85737133 208.68162537 10.29188538
		 5.69635057 208.50041199 8.98914623 3.44899416 208.73622131 9.71905994 5.282969 208.55680847 8.41343975
		 2.65530491 196.42596436 8.36109066 4.11098528 196.37620544 7.34756088 3.4892602 208.83106995 10.107687
		 5.64077473 208.6270752 8.57716942 4.42989731 196.34048462 7.53450203 2.71645451 196.39904785 8.7267046
		 3.93267393 196.31201172 8.62943459 3.26109409 196.42269897 7.65273619 4.26213503 208.84533691 8.87576008
		 4.60034227 208.92840576 9.32610607 4.95009851 208.75982666 9.82597446;
	setAttr ".vt[1328:1493]" 3.4043889 196.34745789 8.71007729 2.9996295 196.41419983 8.12184715
		 3.87402153 208.54443359 9.40179634 3.98980904 208.64199829 9.73822403 4.28761196 208.48907471 9.9733839
		 4.25219822 196.3184967 8.12049961 5.36065054 208.33007813 9.2087965 5.25269604 208.46080017 8.83725071
		 4.94782925 208.38168335 8.63390064 3.84746027 196.38523865 7.5314312 -3.089013815 196.34306335 8.68904018
		 -4.55046988 196.3462677 7.68412066 -3.78688788 208.4437561 10.54248619 -5.51611757 208.44761658 9.29790306
		 -3.3843205 208.53215027 9.96963882 -5.11370993 208.53601074 8.72005177 -2.68696308 196.43145752 8.10217094
		 -4.148458 196.43475342 7.09581995 -3.42810392 208.60620117 10.35931778 -5.46364689 208.61073303 8.89172649
		 -4.46660852 196.39347839 7.28293085 -2.74632525 196.38964844 8.46668148 -3.96366787 196.31556702 8.37283325
		 -3.29660249 196.46226501 7.39779139 -4.14100933 208.72589111 9.16291523 -4.46489334 208.77287292 9.62161922
		 -4.80883932 208.57913208 10.11730385 -3.43470287 196.34381104 8.45185852 -3.032660246 196.43223572 7.86462736
		 -3.78148317 208.35829163 9.65951252 -3.89770675 208.43249512 9.99861145 -4.18401909 208.26985168 10.2332592
		 -4.28589535 196.34567261 7.86646032 -5.1879878 208.22537231 9.50292206 -5.080084801 208.38838196 9.13800621
		 -4.7855463 208.313797 8.92622089 -3.8838799 196.43414307 7.27839041 -4.79154587 196.12547302 7.54428387
		 -5.91248989 196.17541504 6.17669487 -5.61586046 208.36619568 8.96896553 -6.81147575 208.17701721 7.43433952
		 -5.060007095 208.43229675 8.52206898 -6.25541878 208.24308777 6.98438072 -4.23762369 196.20576477 7.093351364
		 -5.35851288 196.25569153 5.72504044 -5.22108841 208.52156067 8.87703228 -6.63079262 208.3144989 7.070006371
		 -5.71786785 196.22241211 5.81589079 -4.39844418 196.16365051 7.42610741 -5.54338884 196.12440491 6.99893856
		 -4.62424374 196.25762939 6.25007486 -5.49670029 208.5315094 7.60927677 -5.93915987 208.59361267 7.96719122
		 -6.4184804 208.41740417 8.35333633 -5.05671978 196.1373291 7.22116327 -4.50277948 196.21754456 6.77003431
		 -5.33247805 208.22297668 8.1442318 -5.54550505 208.3157196 8.43641949 -5.88751173 208.15135193 8.59145737
		 -5.70958233 196.16639709 6.42457104 -6.5792675 207.98577881 7.69258881 -6.36013031 208.12808228 7.37803078
		 -6.023159027 208.05128479 7.24315071 -5.15561676 196.24664307 5.97302866 4.76086569 196.47097778 7.3673811
		 5.6865015 196.46739197 5.86165476 5.92822647 208.52130127 8.43396568 7.055140495 208.23666382 6.6282711
		 5.32831955 208.62696838 8.058568001 6.45343304 208.34606934 6.25309134 4.15345001 196.56494141 6.99361801
		 5.07905817 196.56155396 5.48776007 5.52952957 208.71673584 8.3996315 6.85071468 208.40180969 6.27667427
		 5.44625187 196.51721191 5.52994204 4.35671139 196.52133179 7.30238438 5.43106127 196.4375 6.72620392
		 4.42317533 196.59367371 6.10590792 5.71058846 208.65895081 7.031497955 6.18755817 208.69288635 7.33121395
		 6.70493317 208.48765564 7.65547371 4.97974443 196.4695282 7.011418819 4.37231159 196.56356812 6.63761616
		 5.55994606 208.38227844 7.62595654 5.80245972 208.46014404 7.89383316 6.1591444 208.27363586 8.0015792847
		 5.51886368 196.46746826 6.13440609 6.8175211 208.054046631 6.9437871 6.57648277 208.20785522 6.64961672
		 6.21684074 208.15663147 6.56804562 4.91142893 196.56169128 5.7605257 -6.16460991 196.12791443 6.32608747
		 -7.0058002472 196.1663208 4.77205706 -7.28400421 207.77694702 7.36380434 -8.19163418 207.57618713 5.63414526
		 -6.65948534 207.90769958 7.030189991 -7.56720114 207.70985413 5.30040216 -5.53619957 196.21965027 5.98822117
		 -6.37738705 196.25804138 4.4341917 -6.88576555 207.99563599 7.35130215 -7.95484352 207.77087402 5.31561232
		 -6.74694633 196.21861267 4.45523643 -5.75680256 196.1734314 6.28446913 -6.79882574 196.11628723 5.64832067
		 -5.75614595 196.26856995 5.08771801 -6.92707872 207.97058105 6.050501823 -7.42417002 207.95333862 6.31509209
		 -7.96227646 207.7366333 6.60354042 -6.36350965 196.1361084 5.95850992 -5.73509264 196.22789001 5.620646
		 -6.85127783 207.63156128 6.60136223 -7.1137681 207.69245911 6.847929 -7.4751358 207.49078369 6.93450737
		 -6.85344839 196.15858459 5.05339241 -8.00021743774 207.3394165 5.92490196 -7.73223782 207.51754761 5.65965319
		 -7.37554169 207.4707489 5.59081459 -6.22503805 196.25041199 4.71552944 6.28911543 195.63960266 6.092332363
		 6.93478394 195.56155396 4.44226027 7.74136734 207.96611023 6.56978226 8.54323864 207.7489624 4.46700668
		 7.08343029 208.019042969 6.32038546 7.87954664 207.80368042 4.21797466 5.62584496 195.70445251 5.82824087
		 6.27074623 195.62640381 4.17695475 7.33354378 208.11773682 6.61929607 8.26817036 207.87164307 4.15372801
		 6.63961554 195.58901978 4.15531111 5.88007784 195.68087769 6.098332882 6.8359766 195.57862854 5.34200811
		 5.73475981 195.68617249 4.90273476 7.28986359 208.10925293 5.16560936 7.82180023 208.19340515 5.35015059
		 8.39003468 208.026382446 5.57336855 6.44213057 195.62113953 5.70245695 5.77866507 195.68598938 5.43806028
		 7.25924301 207.81877136 5.823318 7.54304409 207.91876221 6.036792755 7.92081738 207.76501465 6.068797112
		 6.81812859 195.57569885 4.74132061 8.38605118 207.58499146 4.83898544 8.08999157 207.71281433 4.58837986
		 7.72325897 207.63494873 4.5903883 6.15421391 195.64056396 4.47621346 7.55470181 195.41928101 4.5204339
		 8.12568855 195.26896667 2.8544805 8.79053688 207.50552368 4.19484186 9.49494171 207.045959473 2.21896124
		 8.12147522 207.58166504 3.95291352 8.82412815 207.12588501 1.97729504 6.87881088 195.48403931 4.28281593
		 7.44974041 195.33390808 2.61671996 8.39186859 207.70062256 4.23151541 9.21617413 207.17997742 1.9074837
		 7.81768322 195.29026794 2.58077836 7.14561081 195.46711731 4.54182482 8.067438126 195.32093811 3.75308299
		 6.94590378 195.42861938 3.35867405 8.2675848 207.51570129 2.86832786 8.79846191 207.57269287 3.051085234
		 9.3768959 207.39343262 3.2706809 7.68974495 195.38313293 4.12663746 7.013827324 195.44798279 3.88897443
		 8.25484085 207.29624939 3.50414991 8.54952431 207.39613342 3.70366812;
	setAttr ".vt[1494:1659]" 8.92329407 207.21708679 3.74673367 8.022299767 195.29560852 3.15629959
		 9.3348093 206.89529419 2.59447551 9.033119202 207.023605347 2.34787416 8.66495228 206.96838379 2.35266161
		 7.34636164 195.36065674 2.91854835 -6.73862028 195.25634766 4.62523937 -7.50753832 195.213974 3.032669067
		 -8.32853889 207.48432922 5.32703543 -9.12182045 207.19477844 3.5643034 -7.68601847 207.56213379 5.020153046
		 -8.47838306 207.2724762 3.25449491 -6.09755373 195.3480835 4.31341743 -6.86624718 195.30567932 2.72015882
		 -7.92926264 207.65466309 5.32377577 -8.86574841 207.32928467 3.2470901 -7.23539925 195.25889587 2.72576141
		 -6.33044672 195.30879211 4.60078144 -7.34054089 195.20462036 3.91977 -6.27664995 195.3568573 3.40175581
		 -7.89915562 207.61380005 4.027360916 -8.41537285 207.66650391 4.26917267 -8.96518803 207.48043823 4.53932619
		 -6.92061281 195.24633789 4.24888468 -6.27947998 195.33807373 3.93687773 -7.85402298 207.32936096 4.59778166
		 -8.13308334 207.42108154 4.82813883 -8.49561787 207.24607849 4.90539598 -7.36842918 195.22169495 3.32126093
		 -8.94993019 207.022155762 3.87710953 -8.6683979 207.16477966 3.61704445 -8.3065443 207.099304199 3.56784058
		 -6.72717524 195.31338501 3.0088570118 8.35568619 194.13313293 2.40878177 8.60181522 193.95918274 0.66096294
		 9.72715759 206.46499634 1.83913028 10.021897316 206.12579346 -0.37669963 9.028710365 206.50416565 1.74683833
		 9.31791496 206.16680908 -0.46740365 7.64849663 194.18338013 2.30279016 7.89359713 194.0093536377 0.55397016
		 9.34011364 206.61972046 1.97339571 9.68016243 206.23049927 -0.6239112 8.24781132 193.97035217 0.44936153
		 7.95872593 194.1751709 2.50731063 8.71425247 194.028320313 1.55660892 7.53992987 194.11152649 1.37985241
		 8.96046543 206.52726746 0.57250005 9.51962471 206.62136841 0.62335235 10.1261549 206.46685791 0.71750629
		 8.41428852 194.09197998 1.9957093 7.70683479 194.14221191 1.88946283 9.086854935 206.27532959 1.23464596
		 9.41118622 206.387146 1.37034667 9.78794003 206.2350769 1.32233393 8.55756378 193.99067688 0.97765446
		 9.95733261 205.98377991 0.030261986 9.60965824 206.097244263 -0.15150367 9.25438595 206.020050049 -0.059953265
		 7.84951115 194.040893555 0.8708238 8.086530685 193.80050659 0.31806201 8.1524477 193.60699463 -1.43756747
		 10.22941399 205.72904968 -0.59234697 10.30908966 205.21694946 -2.67631245 9.52864742 205.86579895 -0.6391843
		 9.60705185 205.3576355 -2.7224822 7.37944937 193.92649841 0.27750936 7.44528818 193.73320007 -1.47824168
		 9.87556553 205.95884705 -0.44979879 9.96698475 205.37672424 -2.90019703 7.78315973 193.65696716 -1.61466718
		 7.70561171 193.88468933 0.4519293 8.35310078 193.66003418 -0.55978131 7.17979765 193.86935425 -0.62719178
		 9.35865116 205.79176331 -1.71975982 9.92233562 205.80021667 -1.69388425 10.52122498 205.56898499 -1.6410054
		 8.10212994 193.75413513 -0.096939124 7.39502001 193.88024902 -0.13752514 9.50552559 205.5715332 -1.10127068
		 9.8518486 205.64379883 -0.99419457 10.20563316 205.43183899 -1.053575158 8.14050865 193.64149475 -1.11950743
		 10.24810982 205.079544067 -2.26794648 9.90177727 205.23542786 -2.42302346 9.54635048 205.21333313 -2.31438327
		 7.4333663 193.76773071 -1.16017687 -8.055819511 195.41719055 3.13748741 -8.57891941 195.35075378 1.45046496
		 -9.19455242 207.11045837 3.16264868 -9.75204659 206.7935791 1.30668771 -8.51543236 207.21791077 2.94895005
		 -9.072945595 206.90396118 1.092653155 -7.37259388 195.48548889 2.92296624 -7.89569283 195.41900635 1.23595011
		 -8.79847717 207.32757568 3.21336365 -9.45529556 206.96607971 1.028095603 -8.26282215 195.3813324 1.18728173
		 -7.64709663 195.45956421 3.17305183 -8.54659176 195.36009216 2.35160065 -7.41296196 195.47335815 1.99566162
		 -8.58697987 207.21446228 1.93395412 -9.12614918 207.2155304 2.097355843 -9.71292782 207.019165039 2.28936243
		 -8.1794939 195.40057373 2.73852324 -7.49626255 195.46890259 2.52400708 -8.62417316 206.91351318 2.51028728
		 -8.92864609 206.99113464 2.69649816 -9.30269051 206.79597473 2.7243216 -8.48416615 195.36204529 1.75594008
		 -9.62395859 206.5769043 1.64417768 -9.30718136 206.73649597 1.42489564 -8.94458675 206.68492126 1.43000376
		 -7.80094051 195.43032837 1.54142165 -8.022677422 194.50260925 1.18010843 -8.45554829 194.38128662 -0.53080213
		 -9.88740158 206.71096802 1.027610898 -10.30661011 206.335495 -0.84419513 -9.19747066 206.79074097 0.85242683
		 -9.61519146 206.4151001 -1.022055507 -7.33336878 194.59611511 0.99920332 -7.76588345 194.47476196 -0.7123341
		 -9.49795628 206.88967896 1.097027659 -9.99392128 206.46307373 -1.10921311 -8.12797165 194.42012024 -0.77869672
		 -7.61865616 194.56295776 1.23558128 -8.469944 194.41023254 0.37135154 -7.32588625 194.56532288 0.070614979
		 -9.20762825 206.7989502 -0.16421555 -9.76255226 206.84973145 -0.033025663 -10.35282421 206.66235352 0.12936728
		 -8.12524986 194.47393799 0.77572995 -7.43584013 194.56741333 0.59465808 -9.27407074 206.53804016 0.41530401
		 -9.5949192 206.6325531 0.58105749 -9.96316719 206.45281982 0.59162182 -8.37733173 194.40332031 -0.22081254
		 -10.19869041 206.17903137 -0.49625766 -9.87264538 206.31750488 -0.7005896 -9.50742149 206.25808716 -0.67357558
		 -7.68772173 194.49673462 -0.40224558 -7.82980776 193.86663818 -1.15474093 -8.028079987 193.78118896 -2.91050339
		 -10.18354797 205.99084473 -1.24368 -10.33614349 205.65707397 -3.16349435 -9.48065567 206.10310364 -1.32361698
		 -9.63141727 205.76931763 -3.2458899 -7.1273675 193.99278259 -1.24008214 -7.32520437 193.90733337 -2.99641848
		 -9.81471252 206.18257141 -1.11865079 -9.99709415 205.80502319 -3.38132119 -7.67270708 193.8405304 -3.11164069
		 -7.43958807 193.94114685 -1.044598103 -8.16232491 193.7816925 -2.017808914 -6.99641085 193.99102783 -2.15993381
		 -9.35725975 206.14227295 -2.33206797 -9.92629623 206.16711426 -2.27447963 -10.52416229 205.95167542 -2.19671106
		 -7.8769269 193.84643555 -1.56975508 -7.17436647 193.97253418 -1.65524805 -9.48807335 205.86120605 -1.77331221
		 -9.83172703 205.93783569 -1.64928639 -10.19005585 205.74346924 -1.69227564 -7.99236441 193.79669189 -2.59241486
		 -10.26830482 205.49432373 -2.80838966 -9.92448616 205.65182495 -2.9640367;
	setAttr ".vt[1660:1825]" -9.56377411 205.60603333 -2.89028406 -7.28955793 193.92277527 -2.67824173
		 8.77619553 192.80194092 -1.59074187 8.57236385 192.54985046 -3.33447909 10.19735336 205.053237915 -3.062553167
		 9.91992569 204.6156311 -5.26331758 9.49898529 205.10980225 -2.97910905 9.21663475 204.67427063 -5.17704058
		 8.066139221 192.86927795 -1.51888728 7.86106062 192.61706543 -3.26332784 9.85944462 205.22496033 -2.84323406
		 9.52915573 204.72052002 -5.42191553 8.17686367 192.56317139 -3.45118499 8.41755486 192.85997009 -1.39822602
		 8.90731049 192.65180969 -2.49960589 7.72803688 192.76338196 -2.38099504 9.13862896 205.087310791 -4.098885059
		 9.6943512 205.16636658 -4.19384766 10.30201626 204.99751282 -4.24711275 8.72844028 192.74232483 -2.0029606819
		 8.018066406 192.80963135 -1.9312824 9.4223032 204.85871887 -3.47826934 9.7723999 204.96607971 -3.4333179
		 10.12205029 204.80082703 -3.56677532 8.60963058 192.59550476 -3.018612623 9.95685863 204.49229431 -4.84693861
		 9.57693481 204.60876465 -4.94116354 9.25459957 204.5461731 -4.76022768 7.89852905 192.66279602 -2.94734669
		 8.29437065 192.46128845 -3.76654387 7.76571655 192.23466492 -5.43782759 10.29847336 204.29724121 -5.66516733
		 9.66546631 203.74598694 -7.64175558 9.62580013 204.45545959 -5.47956991 8.99191093 203.90820313 -7.45521975
		 7.61758614 192.60910034 -3.57262588 7.088821411 192.38265991 -5.24400759 10.018183708 204.54071045 -5.41921473
		 9.2722168 203.91261292 -7.74315023 7.3598175 192.29327393 -5.48306799 7.98214912 192.55995178 -3.5157702
		 8.24911308 192.29685974 -4.67885065 7.12604713 192.54229736 -4.35719299 9.10308647 204.36772156 -6.43931007
		 9.64310074 204.35865784 -6.60296535 10.21950054 204.10935974 -6.74633121 8.16940594 192.40710449 -4.1615963
		 7.49258375 192.55499268 -3.96770716 9.44263077 204.15393066 -5.89931107 9.80647278 204.21702576 -5.91576195
		 10.11489868 203.99281311 -6.083797455 7.86148071 192.27514648 -5.13503122 9.74100304 203.61785889 -7.23280382
		 9.36664677 203.78193665 -7.26783705 9.067455292 203.7731781 -7.046424389 7.18460274 192.42320251 -4.94121408
		 -8.40077782 193.20491028 -2.89052057 -8.25726509 193.086669922 -4.64970875 -10.35818863 205.37702942 -3.63346815
		 -10.14491653 205.0059967041 -5.54061937 -9.65031338 205.47084045 -3.57712841 -9.43476582 205.099639893 -5.48633528
		 -7.69191933 193.31242371 -2.83979845 -7.54786587 193.19415283 -4.59946442 -10.015446663 205.56256104 -3.44230723
		 -9.76613808 205.14112854 -5.69080448 -7.86815214 193.13320923 -4.77890301 -8.037406921 193.2723999 -2.7078886
		 -8.56192112 193.10943604 -3.80024338 -7.38526011 193.28785706 -3.71651745 -9.33277035 205.48542786 -4.54288626
		 -9.90127373 205.52503967 -4.59737682 -10.50857353 205.3256073 -4.63374758 -8.36710644 193.17694092 -3.30639434
		 -7.6580987 193.2844696 -3.25579715 -9.57708359 205.21957397 -4.015674591 -9.93601704 205.30699158 -3.96205807
		 -10.28442669 205.12036133 -4.070670605 -8.28346729 193.10809326 -4.33103848 -10.15169144 204.8493042 -5.17648649
		 -9.78002644 204.99517822 -5.26491499 -9.44184875 204.94244385 -5.12173986 -7.5741539 193.21559143 -4.28072119
		 -7.75718355 192.79667664 -5.087247372 -7.3721261 192.72019958 -6.81212234 -10.091087341 204.89743042 -5.90537071
		 -9.60662174 204.57409668 -7.7711482 -9.40177631 205.017105103 -5.75180817 -8.91477776 204.69378662 -7.61931372
		 -7.066702366 192.93028259 -4.93890619 -6.68104315 192.85375977 -6.66418171 -9.78523922 205.091995239 -5.6665597
		 -9.21683216 204.72671509 -7.86632681 -6.97133207 192.78427124 -6.88644218 -7.42494249 192.87432861 -4.85586214
		 -7.7896533 192.71380615 -6.01177597 -6.64342928 192.9355011 -5.76600456 -8.9572773 205.063766479 -6.66503143
		 -9.51430607 205.082595825 -6.79577923 -10.10244179 204.86080933 -6.91747522 -7.66640806 192.77859497 -5.49504423
		 -6.97575998 192.91213989 -5.3468051 -9.25965977 204.77793884 -6.18005943 -9.62581348 204.85041809 -6.17447281
		 -9.94840336 204.65281677 -6.33230114 -7.44208193 192.73405457 -6.49969578 -9.65623188 204.4098053 -7.41374063
		 -9.28228283 204.57165527 -7.44854879 -8.96473217 204.52894592 -7.26149607 -6.75109434 192.86759949 -6.35169411
		 8.060035706 191.70039368 -6.008805275 7.20672607 191.45996094 -7.54495764 9.47642136 203.849823 -8.16862869
		 8.37444305 203.42834473 -10.097309113 8.86379337 203.94633484 -7.8320899 7.75842571 203.5271759 -9.75634861
		 7.4328289 191.80830383 -5.67889071 6.57809639 191.56784058 -7.21522951 9.25447655 204.040679932 -7.84290934
		 7.9588747 203.55540466 -10.101017 6.79756212 191.49591064 -7.5060668 7.80285311 191.77890015 -5.69776392
		 7.83410931 191.54278564 -6.89755058 6.79214478 191.72174072 -6.35029697 8.11070251 203.94425964 -8.73603058
		 8.5941124 203.99134827 -9.033008575 9.12804604 203.78788757 -9.3053093 7.85871172 191.64349365 -6.37210941
		 7.23114395 191.75141907 -6.042241096 8.59305573 203.69993591 -8.26112938 8.93977451 203.7870636 -8.35226536
		 9.20499897 203.602005 -8.60284996 7.36161613 191.503479 -7.26682329 8.55759525 203.30317688 -9.72214794
		 8.17672157 203.44117737 -9.67044163 7.94244194 203.39718628 -9.381073 6.73321676 191.61138916 -6.93706417
		 6.30302095 191.51333618 -7.73302412 5.010409355 191.37057495 -8.93002224 7.97438288 203.23832703 -10.46105194
		 6.41838074 202.78752136 -11.87071133 7.49160433 203.43580627 -9.9712534 5.93558455 202.98899841 -11.37969112
		 5.81997967 191.70043945 -7.23387766 4.52723932 191.5579071 -8.43090439 7.86844397 203.49285889 -10.11129379
		 6.038962364 202.98292542 -11.76798725 4.63961029 191.45748901 -8.77129936 6.16119814 191.62539673 -7.36231661
		 5.80604649 191.37850952 -8.50518608 5.0044331551 191.68919373 -7.6770072 6.56184721 203.41078186 -10.55172729
		 6.95078802 203.37030029 -10.95863152 7.36389589 203.087203979 -11.36378574 5.9974308 191.47894287 -8.01595974
		 5.51434994 191.66615295 -7.51681852 7.10544443 203.15933228 -10.24532127 7.41834021 203.19837952 -10.4382019
		 7.58820391 202.95898438 -10.73392868 5.24454594 191.39587402 -8.7131443 6.67459536 202.64297485 -11.5500555
		 6.34384012 202.83267212 -11.39868641 6.19122887 202.83757019 -11.059122086 4.76139212 191.58323669 -8.21403885
		 -7.42968893 192.29069519 -6.74581337 -6.51093483 192.22758484 -8.25618172;
	setAttr ".vt[1826:1991]" -9.2940073 204.42321777 -8.11359692 -8.23750019 204.11364746 -9.72862625
		 -8.68989658 204.5340271 -7.74505091 -7.63043213 204.22442627 -9.36090088 -6.82269526 192.41548157 -6.38165283
		 -5.90324211 192.35231018 -7.89220667 -9.079883575 204.61212158 -7.78663492 -7.83677626 204.26306152 -9.69145489
		 -6.10710287 192.28814697 -8.1968708 -7.1889863 192.36250305 -6.41891479 -7.16369057 192.21755981 -7.63269567
		 -6.15590286 192.42456055 -7.028633595 -7.97502661 204.5851593 -8.46621513 -8.46028137 204.61123657 -8.76883698
		 -8.97954082 204.39697266 -9.076012611 -7.21272326 192.27581787 -7.10298014 -6.60553837 192.4005127 -6.73886204
		 -8.41924572 204.29772949 -8.10795021 -8.76724434 204.3739624 -8.21942806 -9.023283005 204.18141174 -8.4751358
		 -6.67754745 192.23902893 -7.98267698 -8.40052795 203.9462738 -9.40830135 -8.034154892 204.10447693 -9.31894302
		 -7.79392195 204.056549072 -9.040306091 -6.069963932 192.36373901 -7.61867476 -6.46536684 191.66413879 -8.4829092
		 -5.35895538 191.57223511 -9.86012268 -8.069285393 203.77783203 -10.27998924 -6.81408739 203.43731689 -11.73905277
		 -7.5174346 203.8928833 -9.83807468 -6.25919867 203.55229187 -11.29756832 -5.9100132 191.79302979 -8.045198441
		 -4.80288458 191.70108032 -9.42250633 -7.89830208 203.97157288 -9.93116283 -6.42073822 203.58598328 -11.6526804
		 -4.9658885 191.63243103 -9.74994087 -6.26867151 191.74066162 -8.1287756 -6.08706522 191.57501221 -9.32647991
		 -5.1649456 191.78881836 -8.60029793 -6.71484756 203.92933655 -10.46117783 -7.15662909 203.9519043 -10.82456398
		 -7.63287401 203.73417664 -11.19292927 -6.20402241 191.64242554 -8.80862617 -5.64847183 191.77124023 -8.37093449
		 -7.20334482 203.64949036 -10.15887451 -7.53352976 203.7250824 -10.31578255 -7.75532818 203.52903748 -10.59934235
		 -5.55954838 191.58889771 -9.61076164 -7.018185616 203.27600098 -11.43986988 -6.66561317 203.43441772 -11.30635929
		 -6.46379423 203.39039612 -10.99817085 -5.0035877228 191.7177124 -9.17313004 4.52050591 190.95429993 -9.45410633
		 2.90483642 190.92807007 -10.18529129 6.11513329 202.93988037 -12.29724216 4.045143604 202.79249573 -13.19458866
		 5.83790588 203.091186523 -11.66627026 3.76813912 202.9462738 -12.5581007 4.22939825 191.11924744 -8.82012939
		 2.61247945 191.093185425 -9.5506258 6.15647411 203.13534546 -11.90755558 3.7297852 202.97160339 -12.95516682
		 2.60657716 191.01335144 -9.91327953 4.50912666 191.044113159 -9.05303669 3.79657769 190.88658142 -10.034711838
		 3.31243777 191.16033936 -8.9821558 4.70697451 203.24581909 -11.95149517 4.92486811 203.25042725 -12.47741985
		 5.1617918 202.99906921 -13.0077924728 4.1387825 190.94802856 -9.6273222 3.84735751 191.11300659 -8.99316883
		 5.33525658 202.91062927 -11.84746456 5.57063293 202.95864868 -12.1274786 5.60870171 202.75837708 -12.48218441
		 3.19768023 190.93278503 -10.053136826 4.39337635 202.62013245 -12.99712849 4.13974571 202.80195618 -12.73368549
		 4.11644554 202.76905823 -12.36094761 2.90552783 191.097885132 -9.41858006 2.83347368 191.12226868 -10.23453903
		 1.10561907 191.10629272 -10.60640717 3.76587915 202.78118896 -13.53775311 1.68079841 202.48286438 -13.95601463
		 3.61512733 202.99655151 -12.87227726 1.53095329 202.70217896 -13.28951168 2.68646169 191.32704163 -9.56078625
		 0.95849693 191.31130981 -9.932621 3.87172318 203.031600952 -13.18501759 1.42205608 202.70085144 -13.67634201
		 0.87453473 191.21382141 -10.28194237 2.90843105 191.23248291 -9.8442421 2.0047469139 191.04598999 -10.64537239
		 1.76071131 191.38600159 -9.52741909 2.52058506 203.053909302 -12.8989439 2.64472103 202.99902344 -13.44672489
		 2.77220964 202.70053101 -14.0031337738 2.42496538 191.11787415 -10.32240868 2.27792358 191.32275391 -9.64864063
		 3.12374115 202.756073 -12.90937328 3.29727459 202.77923584 -13.23492336 3.27486277 202.53781128 -13.57379246
		 1.41858125 191.10865784 -10.53899574 2.052607536 202.31109619 -13.80897141 1.85989761 202.51858521 -13.51211262
		 1.90171003 202.52363586 -13.14218807 1.2714709 191.31365967 -9.86522293 -4.88861609 191.28689575 -9.84763527
		 -3.47662258 191.25276184 -10.91272545 -6.32930326 203.40377808 -11.75800037 -4.74637079 203.12635803 -12.87053013
		 -5.90575171 203.51976013 -11.19212818 -4.31976843 203.24237061 -12.30433369 -4.46101236 191.41690063 -9.28472233
		 -3.048300028 191.38276672 -10.34972954 -6.25421047 203.59249878 -11.37434864 -4.39029264 203.28129578 -12.6875391
		 -3.12426376 191.31867981 -10.70836639 -4.78674746 191.35888672 -9.45470905 -4.31303072 191.22674561 -10.57410049
		 -3.60287762 191.44244385 -9.64001083 -4.97631216 203.58883667 -11.5984602 -5.31611967 203.61080933 -12.058657646
		 -5.68163776 203.39202881 -12.53659344 -4.55499077 191.27882385 -10.09961319 -4.12719154 191.40881348 -9.53667068
		 -5.51623964 203.29118347 -11.43051815 -5.79986906 203.3634491 -11.66221523 -5.94013023 203.16972351 -11.99511623
		 -3.73253727 191.25895691 -10.719944 -5.013088703 202.95335388 -12.63362789 -4.70833445 203.11602783 -12.41476917
		 -4.58700562 203.068832397 -12.067353249 -3.30432463 191.38891602 -10.15695763 -3.21427178 190.93730164 -10.853405
		 -1.58886814 190.93577576 -11.55152416 -4.43857002 203.013000488 -13.13873005 -2.630265 202.77232361 -13.84048843
		 -4.16475153 203.13999939 -12.48915386 -2.35356307 202.89944458 -13.18986988 -2.93613982 191.078445435 -10.20583916
		 -1.31005812 191.076919556 -10.90370369 -4.46138239 203.20402527 -12.7495966 -2.33168864 202.93609619 -13.57911777
		 -1.29693174 191.010482788 -11.26964664 -3.21059442 191.012298584 -10.44805336 -2.48101926 190.89001465 -11.42153645
		 -2.018913984 191.12416077 -10.34683418 -3.16714454 203.23094177 -12.66306591 -3.38800502 203.24403381 -13.19106388
		 -3.62403607 203.015731812 -13.7406826 -2.83014607 190.93692017 -11.018667221 -2.55182958 191.078033447 -10.37102509
		 -3.72449565 202.92056274 -12.62633228 -3.9463861 202.9855957 -12.91939449 -3.99881816 202.78807068 -13.27471447
		 -1.88340044 190.93603516 -11.42524624 -2.94164729 202.5932312 -13.67264557 -2.70162416 202.7635498 -13.38870907
		 -2.6654551 202.71983337 -13.022070885 -1.60469437 191.077163696 -10.77746391 1.12958002 190.64833069 -10.32699203
		 -0.59437633 190.53388977 -10.72771072 1.56892061 202.61935425 -13.61056519 -0.62672138 202.36003113 -14.083539963
		 1.41289711 202.77374268 -12.93996716 -0.78156888 202.51702881 -13.40761471;
	setAttr ".vt[1992:2157]" 0.95989704 190.81578064 -9.65093899 -0.76515794 190.70146179 -10.050743103
		 1.67596102 202.82588196 -13.23952579 -0.89761376 202.53097534 -13.78986549 -0.83771467 190.61264038 -10.40397835
		 1.19220662 190.74731445 -9.93285942 0.31056523 190.5349884 -10.75374985 0.028038621 190.81286621 -9.63118649
		 0.24203658 202.87187195 -13.00092983246 0.35295606 202.87321472 -13.55931187 0.49382508 202.61958313 -14.12184715
		 0.72218657 190.6211853 -10.42211533 0.55222392 190.78871155 -9.74583435 0.89376092 202.5670929 -13.016608238
		 1.067599773 202.61845398 -13.33793354 1.045393825 202.41146851 -13.69012451 -0.28197527 190.55453491 -10.65544128
		 -0.23893058 202.20788574 -13.95534897 -0.44480145 202.38479614 -13.65022659 -0.39353609 202.36003113 -13.27966976
		 -0.45257688 190.72215271 -9.97862434 -1.52997017 190.85015869 -11.13460922 0.19696593 190.9238739 -11.51085186
		 -2.78209114 202.92341614 -13.41769886 -0.86544037 202.7649231 -13.7665596 -2.64156723 203.04510498 -12.72596264
		 -0.72229028 202.88682556 -13.073250771 -1.38539791 190.98614502 -10.44379997 0.3421545 191.059906006 -10.819664
		 -2.8858242 203.10438538 -13.036997795 -0.62857747 202.93333435 -13.45060062 0.42700052 191.0025482178 -11.17744827
		 -1.60613894 190.91577148 -10.73480606 -0.70109248 190.84274292 -11.55363178 -0.46065331 191.068450928 -10.40706253
		 -1.63353562 203.17622375 -12.70552731 -1.75074339 203.19355774 -13.26561069 -1.86906934 202.96972656 -13.85366249
		 -1.12179637 190.86758423 -11.22380066 -0.97705722 191.0035400391 -10.53287888 -2.17486501 202.845047 -12.78041172
		 -2.33965969 202.90879822 -13.10924244 -2.31589222 202.71784973 -13.47116184 -0.11592269 190.91052246 -11.44289684
		 -1.19554877 202.5708313 -13.66387367 -1.020663977 202.74307251 -13.33679104 -1.05286479 202.69213867 -12.97071171
		 0.029174089 191.046554565 -10.7517662 -0.054892063 195.43782043 -10.21189117 -2.034613848 195.51480103 -9.97945881
		 -2.2088728 201.43479919 -12.70963383 -0.047525045 201.35545349 -12.98287487 -2.29060841 202.32850647 -13.43616581
		 -0.050498072 202.25291443 -13.83434486 -2.12560296 203.27922058 -13.13304996 0.029352611 203.18322754 -13.51903629
		 -3.68408751 195.66326904 -9.23434258 -4.12117386 201.61753845 -12.012511253 -4.28508949 202.54301453 -12.66361332
		 -4.014586449 203.4710083 -12.3710928 -4.9778018 195.92024231 -8.11719322 -5.77705526 201.93347168 -10.89186668
		 -5.99498653 202.86317444 -11.48280239 -5.6134367 203.76829529 -11.22994137 -5.96629286 196.29240417 -6.61008739
		 -7.15593338 202.36924744 -9.370924 -7.42004204 203.28327942 -9.95646572 -6.91733503 204.14143372 -9.84316921
		 -6.65642262 196.75523376 -4.82336092 -8.1404295 202.8531189 -7.5975318 -8.47959328 203.79423523 -8.25335503
		 -7.79140425 204.62675476 -8.23627949 -7.056702137 197.25358582 -2.88322163 -8.78168678 203.42955017 -5.41975355
		 -9.25933075 204.41783142 -6.089271545 -8.38851929 205.25097656 -6.18622684 1.64169896 195.48435974 -10.017780304
		 1.82521367 201.39927673 -12.80434322 1.88815975 202.28637695 -13.57200336 1.83313084 203.18165588 -13.34269619
		 -7.21489906 197.69374084 -1.12369645 -9.055174828 204.01109314 -3.16502786 -9.62187481 205.090011597 -3.67195845
		 -8.70815563 205.87284851 -3.88131857 3.15910983 195.58369446 -9.53470325 3.46972013 201.51112366 -12.3358736
		 3.57814217 202.42481995 -13.039732933 3.45083666 203.28425598 -12.83145046 -7.14587641 198.12097168 0.7368325
		 -9.039117813 204.54527283 -1.12236845 -9.57371807 205.64282227 -1.5693773 -8.65560818 206.38128662 -1.85778272
		 -6.89682007 198.50648499 2.45104861 -8.66592312 205.097518921 1.18863595 -9.1134367 206.27243042 0.94880342
		 -8.20366859 206.95422363 0.56582433 4.30927706 195.7477417 -8.80237579 4.93808603 201.7076416 -11.56965923
		 5.12529278 202.62393188 -12.21761799 4.87581205 203.4355011 -12.0887537 5.28690767 195.98027039 -7.79151869
		 6.1373539 196.32078552 -6.5270319 6.7509346 196.73426819 -4.90849066 7.089743137 197.12382507 -3.37029672
		 7.23898077 197.49699402 -1.79607046 7.2540803 197.89280701 -0.10141663 7.09640646 198.32975769 1.78267515
		 6.68195152 198.72419739 3.60090828 6.068940639 199.061309814 5.29601288 5.18537998 199.36280823 6.90007067
		 4.046841621 199.6446228 8.39406395 2.72956181 199.85426331 9.49727726 0.93929511 199.98716736 10.20644379
		 -0.78445715 200.013671875 10.25499725 -2.54707384 199.90519714 9.60554028 -4.14472485 199.67878723 8.30118561
		 -5.27456236 199.38417053 6.7301898 -6.28269577 198.97349548 4.63145208 -7.92102718 205.57920837 3.60988522
		 -6.82216167 206.037414551 6.025066376 -5.35690451 206.4316864 8.057790756 -3.4171598 206.70483398 9.57892609
		 -0.98298442 206.84220886 10.37175751 1.11171746 206.81819153 10.36824036 3.31020117 206.67939758 9.69361687
		 4.95421791 206.46862793 8.57173061 6.45013714 206.1565094 6.83560705 7.5260148 205.78546143 4.88665724
		 8.30813885 205.3815918 2.81249833 8.86650372 204.90483093 0.65499294 9.16301632 204.38703918 -1.56689763
		 9.13620281 203.88502502 -3.5723567 6.34526634 202.033432007 -10.41566849 7.55341721 202.44291687 -8.8326931
		 8.36340141 202.91059875 -7.223701 8.8537302 203.37261963 -5.4398427 -8.38881111 206.77049255 3.34296322
		 -7.25851154 207.24057007 5.93315125 -5.80116081 207.6031189 7.93940639 -3.64277768 207.84098816 9.61405468
		 -1.20237446 207.94520569 10.4226017 1.075407743 207.92021179 10.47876358 3.37984014 207.75572205 9.86596775
		 5.18057728 207.54109192 8.7486515 6.73075247 207.24179077 7.078360081 7.90731525 206.85206604 5.042211056
		 8.73655605 206.43415833 2.88269591 9.34303474 205.96582031 0.7154249 9.71690369 205.42622375 -1.64560449
		 9.72992134 204.8977356 -3.79081964 9.44077873 204.40240479 -5.78131104 8.84669495 203.895401 -7.66303968
		 7.94892645 203.44178772 -9.36912155 6.63214493 202.9695282 -10.96936226 -7.5422864 207.42250061 2.88658452
		 -6.43622017 207.87921143 5.31769562 -5.089268208 208.17077637 7.21190023 -3.134444 208.39207458 8.5955801
		 -1.029914737 208.48330688 9.2971983 0.92711711 208.47866821 9.38299561 3.10629869 208.36503601 8.87692833
		 4.64103317 208.21813965 7.99080944 6.13274574 207.9488678 6.51980925 6.23037958 203.8553009 -10.8050251
		 7.47328138 204.30964661 -9.20340538 8.20954514 204.75732422 -7.64634085;
	setAttr ".vt[2158:2323]" 8.78691673 205.23005676 -5.85156345 9.13199711 205.70491028 -3.88987064
		 9.087688446 206.24586487 -1.70797002 8.718606 206.75144958 0.49347851 8.15613937 207.17759705 2.62349439
		 7.35779858 207.57594299 4.62506914 -1.60763752 204.33137512 -11.57664013 0.14060454 204.23258972 -11.89500904
		 -3.097626448 204.50378418 -10.96632004 -4.34768581 204.75523376 -10.066547394 -5.32653809 205.035507202 -9.019994736
		 -5.93967772 205.39308167 -7.81232786 -6.4036994 205.9176178 -6.036309242 1.52432466 204.24092102 -11.78488445
		 -6.67614746 206.47532654 -3.9751935 2.80212951 204.34672546 -11.37954807 -6.6180706 206.91807556 -2.24226642
		 -6.18747377 207.44612122 -0.029235406 3.78692555 204.46612549 -10.89443588 -5.59131145 207.88111877 2.088902473
		 -4.64330244 208.25627136 4.090048313 -3.62525392 208.48292542 5.63730431 -2.15357184 208.63780212 6.65276098
		 -0.62136018 208.71148682 7.16723776 0.75492239 208.70874023 7.23940897 2.36081624 208.62458801 6.90257597
		 3.42306376 208.5266571 6.32620049 4.61971188 208.34075928 5.19435358 4.76680899 204.79216003 -9.86885166
		 5.81607246 205.16950989 -8.50363731 6.40417624 205.53587341 -7.20689726 6.92503738 205.95994568 -5.60154963
		 7.24787712 206.37467957 -3.93384695 7.20906162 206.84474182 -2.055987358 6.86710835 207.31860352 -0.028920693
		 6.36145115 207.72358704 1.93266428 5.66381454 208.054550171 3.64622498 -1.10536432 205.15536499 -9.88861656
		 0.0038438961 205.093338013 -10.11070251 -2.12354755 205.27659607 -9.44893932 -2.99085927 205.4539032 -8.81050587
		 -3.64158463 205.69792175 -7.96141577 -4.1243639 206.0068359375 -6.89178896 -4.45159531 206.38945007 -5.54647303
		 1.043924809 205.10203552 -10.038347244 -4.61361694 206.82279968 -3.95229101 2.021787405 205.16864014 -9.75822067
		 -4.5371294 207.22822571 -2.36801553 -4.22152472 207.64979553 -0.57277995 2.84889483 205.27520752 -9.33771229
		 -3.71534586 208.02180481 1.18228924 -3.085172892 208.31025696 2.70979714 -2.37996292 208.49732971 3.81424594
		 -1.48321629 208.61790466 4.51440001 -0.5136283 208.68547058 4.92108965 0.57863641 208.69526672 5.073160648
		 1.49791992 208.64781189 4.88278818 2.35850096 208.55749512 4.39419222 3.28217983 208.39845276 3.55356121
		 3.54735827 205.49235535 -8.59179497 4.168643 205.77311707 -7.60712099 4.62264442 206.077163696 -6.51965523
		 5.00852108 206.42706299 -5.21351194 5.2175765 206.80079651 -3.7745738 5.19721365 207.19415283 -2.18591857
		 4.96305656 207.57659912 -0.51640105 4.52270842 207.92066956 1.096320152 3.93246007 208.20188904 2.5031929
		 -0.68213952 205.72001648 -8.48641396 0.022790657 205.67364502 -8.64704132 -1.36630344 205.79499817 -8.19854736
		 -1.85421503 205.93058777 -7.72770834 -2.24476981 206.13200378 -7.043151379 -2.54352736 206.38334656 -6.17639923
		 -2.73315883 206.68856812 -5.096763134 0.7160759 205.69888306 -8.55362892 -2.80665684 207.029891968 -3.83736849
		 1.40311742 205.72138977 -8.42015266 -2.73697782 207.37554932 -2.4830718 -2.51194429 207.72731018 -0.98488432
		 1.9983654 205.79914856 -8.10789013 -2.15390944 208.026565552 0.41960448 -1.75077832 208.2474823 1.56729722
		 -1.27072096 208.4030304 2.43795943 -0.68628091 208.50047302 2.99925637 -0.1003558 208.54420471 3.26336479
		 0.49088988 208.54771423 3.3242569 1.099486828 208.51712036 3.22057343 1.65256226 208.4493866 2.88506818
		 2.18373442 208.34225464 2.33143377 2.39327598 205.96022034 -7.55940866 2.71579432 206.1834259 -6.80298233
		 3.029736996 206.42320251 -5.94700432 3.2635262 206.71350098 -4.88575792 3.39613938 207.03477478 -3.66214037
		 3.38653493 207.36711121 -2.32362437 3.23087621 207.68737793 -0.93522173 2.96986985 207.96595764 0.38189378
		 2.6140542 208.18373108 1.48731005 0.28865689 207.73973083 -1.40037179 0.27022991 207.47639465 -2.54845095
		 1.73450017 207.4493866 -2.46258903 1.67512655 207.72676086 -1.25510335 0.24944472 207.19709778 -3.66359234
		 1.73494732 207.15879822 -3.62483978 -1.071005464 207.74914551 -1.25484109 -1.18763232 207.45823669 -2.51279545
		 -1.21704781 207.15315247 -3.72174501 1.56805992 207.96340942 -0.12074289 0.32534128 207.95881653 -0.33418244
		 -0.88447905 207.99497986 -0.076573439 1.42597222 208.14543152 0.83191866 1.2473563 208.27207947 1.53807664
		 1.004675746 208.35206604 1.98796785 0.66615367 208.3875885 2.15837526 0.505247 208.39604187 2.19181585
		 0.20311651 208.41111755 2.26626444 0.074096374 208.37858582 2.045126438 -0.3406637 208.30448914 1.59850621
		 -0.6364764 208.18069458 0.89763159 0.3807781 208.13336182 0.59383136 0.44155395 208.25605774 1.30311024
		 0.49805591 208.31895447 1.69235015 -1.1849761 206.85786438 -4.81137133 0.21842387 206.92396545 -4.67071342
		 1.65833092 206.87879944 -4.67690277 1.54002237 206.62599182 -5.58144426 1.43479538 206.40232849 -6.34568596
		 1.34681904 206.23683167 -6.89064932 1.25760925 206.13877869 -7.20948648 1.0079784393 206.063964844 -7.46946287
		 0.54386801 206.016357422 -7.65423727 0.013579775 206.012115479 -7.68405867 -0.4782764 206.060897827 -7.51561117
		 -0.81941509 206.14698792 -7.22068739 -0.8548134 206.23077393 -6.95490789 -1.020426273 206.39399719 -6.41227818
		 -1.13963878 206.61280823 -5.66922235 0.17490311 206.68138123 -5.52478647 0.19622834 206.45582581 -6.28141308
		 0.29833281 206.22816467 -7.012280941 -2.61476064 196.51515198 9.98593044 -0.98979175 196.44842529 10.6975193
		 -3.54429889 209.027832031 12.4827919 -1.74900651 208.83000183 13.20812035 -3.25477338 209.10797119 11.83140087
		 -1.45946622 208.91033936 12.55678368 -2.31983829 196.61526489 9.33845425 -0.69467092 196.54859924 10.049873352
		 -3.55400157 209.18728638 12.084007263 -1.43931651 208.96185303 12.93968868 -0.6891861 196.49565125 10.4168005
		 -2.60200953 196.57420349 9.57927895 -1.88752127 196.44824219 10.56134796 -1.39800906 196.61437988 9.48688602
		 -2.25021291 209.21601868 12.016086578 -2.47430062 209.28219604 12.54553032 -2.7289288 209.091506958 13.099004745
		 -2.23120236 196.49932861 10.15498257 -1.936234 196.59942627 9.50746632 -2.82234359 208.92419434 11.99093819
		 -3.045132399 209.0084686279 12.27867031 -3.11187768 208.84393311 12.64227581 -1.28458261 196.46052551 10.56925869
		 -2.065757275 208.67687988 13.056223869 -1.81466794 208.81591797 12.76597881;
	setAttr ".vt[2324:2352]" -1.77730584 208.7515564 12.40346909 -0.98949528 196.56056213 9.92163467
		 -0.85737246 196.42358398 10.50244904 1.26162028 196.46742249 10.4464941 -1.24261987 208.86656189 13.32723808
		 1.29655111 208.90478516 13.25506878 -1.26489019 208.9539032 12.61701679 1.27226925 208.99368286 12.54525185
		 -0.87887055 196.56236267 9.7970705 1.24012136 196.60627747 9.74112797 -1.48068333 208.98252869 12.97390175
		 1.50285435 209.033981323 12.89026356 1.43784058 196.54504395 10.067008972 -1.05640018 196.49337769 10.13286591
		 0.22570418 196.39982605 10.70759201 0.19003358 196.63009644 9.53719902 0.017950002 209.25563049 12.39130402
		 0.03887371 209.34495544 12.9723177 0.056938563 209.14579773 13.57300663 -0.3561928 196.43367004 10.49015808
		 -0.3776921 196.57246399 9.78478527 -0.65944958 208.91545105 12.58132553 -0.7691679 208.98156738 12.94036102
		 -0.63575131 208.84663391 13.29322529 0.87797457 196.45928955 10.45740509 0.84516382 208.7716217 13.23602295
		 0.97379321 208.91418457 12.87584972 0.82194793 208.85372925 12.52538681 0.85647625 196.59809875 9.75203323;
	setAttr -s 4161 ".ed";
	setAttr ".ed[0:165]"  156 233 1 233 195 0 195 194 1 194 156 0 195 196 0 196 193 1
		 193 194 0 196 197 0 197 192 1 192 193 0 197 198 0 198 191 1 191 192 0 198 199 0 199 190 1
		 190 191 0 199 200 0 200 189 1 189 190 0 157 232 1 232 233 0 156 157 0 158 231 1 231 232 0
		 157 158 0 159 230 1 230 231 0 158 159 0 160 229 1 229 230 0 159 160 0 161 228 1 228 229 0
		 160 161 0 162 227 1 227 228 0 161 162 0 163 226 1 226 227 0 162 163 0 164 225 1 225 226 0
		 163 164 0 165 224 1 224 225 0 164 165 0 166 223 1 223 224 0 165 166 0 167 222 1 222 223 0
		 166 167 0 168 221 1 221 222 0 167 168 0 169 220 1 220 221 0 168 169 0 170 219 1 219 220 0
		 169 170 0 171 218 1 218 219 0 170 171 0 172 217 1 217 218 0 171 172 0 173 216 1 216 217 0
		 172 173 0 174 215 1 215 216 0 173 174 0 175 214 1 214 215 0 174 175 0 176 213 1 213 214 0
		 175 176 0 177 212 0 212 213 0 176 177 0 178 211 1 211 212 0 177 178 0 179 210 1 210 211 0
		 178 179 0 180 209 1 209 210 0 179 180 0 181 208 1 208 209 0 180 181 0 182 207 1 207 208 0
		 181 182 0 183 206 1 206 207 0 182 183 0 184 205 1 205 206 0 183 184 0 185 204 1 204 205 0
		 184 185 0 186 203 1 203 204 0 185 186 0 187 202 1 202 203 0 186 187 0 188 201 1 201 202 0
		 187 188 0 200 201 0 188 189 0 79 78 0 78 48 1 48 46 0 46 79 1 80 79 0 46 44 0 44 80 1
		 81 80 0 44 42 0 42 81 1 82 81 0 42 40 0 40 82 1 83 82 0 40 39 0 39 83 1 84 83 0 39 37 0
		 37 84 1 85 84 0 37 35 0 35 85 1 86 85 0 35 32 0 32 86 1 87 86 0 32 30 0 30 87 1 88 87 0
		 30 29 0 29 88 1 89 88 0 29 27 0 27 89 1 90 89 0 27 25 0 25 90 1 91 90 0 25 23 0 23 91 1
		 92 91 0 23 20 0 20 92 1 93 92 0 20 18 0 18 93 1 94 93 0 18 16 0 16 94 1;
	setAttr ".ed[166:331]" 95 94 0 16 15 0 15 95 1 96 95 0 15 1 0 1 96 1 97 96 0
		 1 0 0 0 97 1 98 97 0 0 4 0 4 98 1 99 98 0 4 6 0 6 99 1 100 99 0 6 8 0 8 100 1 101 100 0
		 8 10 0 10 101 1 102 101 0 10 12 0 12 102 1 103 102 0 12 76 0 76 103 1 104 103 0 76 74 0
		 74 104 1 105 104 0 74 73 0 73 105 1 106 105 0 73 70 0 70 106 1 107 106 0 70 69 0
		 69 107 1 108 107 0 69 67 0 67 108 1 109 108 0 67 65 0 65 109 1 110 109 0 65 63 0
		 63 110 1 111 110 0 63 60 0 60 111 1 112 111 0 60 58 0 58 112 1 113 112 0 58 56 0
		 56 113 1 114 113 0 56 55 0 55 114 1 115 114 0 55 53 0 53 115 1 116 115 0 53 50 0
		 50 116 1 78 116 0 50 48 0 118 117 0 117 51 1 51 52 0 52 118 1 117 119 0 119 49 1
		 49 51 0 120 118 0 52 54 0 54 120 0 121 120 0 54 57 0 57 121 1 119 122 0 122 47 1
		 47 49 0 122 123 0 123 45 1 45 47 0 123 124 0 124 43 1 43 45 0 124 125 0 125 41 1
		 41 43 0 125 126 0 126 38 1 38 41 0 126 127 0 127 36 1 36 38 0 127 128 0 128 34 1
		 34 36 0 128 129 0 129 33 1 33 34 0 129 130 0 130 31 1 31 33 0 130 131 0 131 28 1
		 28 31 0 131 132 0 132 26 1 26 28 0 132 133 0 133 24 1 24 26 0 133 134 0 134 22 1
		 22 24 0 134 135 0 135 21 1 21 22 0 135 136 0 136 19 1 19 21 0 136 137 0 137 17 1
		 17 19 0 137 138 0 138 14 1 14 17 0 138 139 0 139 2 1 2 14 0 139 140 0 140 3 1 3 2 0
		 140 141 0 141 5 1 5 3 0 141 142 0 142 7 1 7 5 0 142 143 0 143 9 1 9 7 0 143 144 0
		 144 11 1 11 9 0 144 145 0 145 13 1 13 11 0 145 146 0 146 77 1 77 13 0 146 147 0 147 75 1
		 75 77 0 147 148 0 148 72 1 72 75 0 148 149 0 149 71 1 71 72 0 149 150 0;
	setAttr ".ed[332:497]" 150 68 1 68 71 0 150 151 0 151 66 1 66 68 0 151 152 0
		 152 64 1 64 66 0 152 153 0 153 62 1 62 64 0 153 154 0 154 61 1 61 62 0 154 155 0
		 155 59 1 59 61 0 155 121 0 57 59 0 111 154 1 153 110 1 152 109 1 151 108 1 150 107 1
		 149 106 1 148 105 1 147 104 1 146 103 1 145 102 1 144 101 1 143 100 1 142 99 1 141 98 1
		 140 97 1 139 96 1 138 95 1 137 94 1 136 93 1 135 92 1 134 91 1 133 90 1 132 89 1
		 131 88 1 130 87 1 129 86 1 128 85 1 127 84 1 126 83 1 125 82 1 124 81 1 123 80 1
		 122 79 1 119 78 1 117 116 1 118 115 1 120 114 0 121 113 1 155 112 1 234 235 0 235 157 1
		 156 234 1 235 236 0 236 158 1 236 237 0 237 159 1 237 238 0 238 160 1 238 239 0 239 161 1
		 239 240 0 240 162 1 240 241 0 241 163 1 241 242 0 242 164 0 242 243 0 243 165 1 243 244 0
		 244 166 1 244 245 0 245 167 1 245 246 0 246 168 1 246 247 0 247 169 1 247 248 0 248 170 1
		 248 249 0 249 171 1 249 250 0 250 172 1 250 251 0 251 173 1 251 252 0 252 174 1 252 253 0
		 253 175 1 253 254 0 254 176 1 254 255 0 255 177 0 255 256 0 256 178 1 256 257 0 257 179 1
		 257 258 0 258 180 1 258 259 0 259 181 1 259 260 0 260 182 1 260 261 0 261 183 1 261 262 0
		 262 184 1 262 263 0 263 185 1 263 264 0 264 186 1 264 265 0 265 187 1 265 266 0 266 188 1
		 266 267 0 267 189 0 267 268 0 268 190 1 268 269 0 269 191 1 269 270 0 270 192 1 270 271 0
		 271 193 1 271 272 0 272 194 1 272 234 0 273 274 0 274 196 1 195 273 1 274 275 0 275 197 1
		 275 276 0 276 198 1 276 277 0 277 199 1 277 278 0 278 200 0 278 279 0 279 201 1 279 280 0
		 280 202 1 280 281 0 281 203 1 281 282 0 282 204 1 282 283 0 283 205 1 283 284 0 284 206 1
		 284 285 0 285 207 1 285 286 0 286 208 1 286 287 0 287 209 1 287 288 0;
	setAttr ".ed[498:663]" 288 210 1 288 289 0 289 211 1 289 290 0 290 212 0 290 291 0
		 291 213 1 291 292 0 292 214 1 292 293 0 293 215 1 293 294 0 294 216 1 294 295 0 295 217 1
		 295 296 0 296 218 1 296 297 0 297 219 1 297 298 0 298 220 1 298 299 0 299 221 1 299 300 0
		 300 222 1 300 301 0 301 223 1 301 302 0 302 224 1 302 303 0 303 225 0 303 304 0 304 226 1
		 304 305 0 305 227 1 305 306 0 306 228 1 306 307 0 307 229 1 307 308 0 308 230 1 308 309 0
		 309 231 1 309 310 0 310 232 1 310 311 0 311 233 1 311 273 0 15 235 1 234 1 1 16 236 1
		 18 237 1 20 238 1 23 239 1 25 240 1 27 241 1 29 242 0 30 243 1 32 244 1 35 245 1
		 37 246 1 39 247 1 40 248 1 42 249 1 44 250 1 46 251 1 48 252 1 50 253 1 53 254 1
		 55 255 0 56 256 1 58 257 1 60 258 1 63 259 1 65 260 1 67 261 1 69 262 1 70 263 1
		 73 264 1 74 265 1 76 266 0 12 267 1 10 268 1 8 269 1 6 270 1 4 271 1 0 272 1 5 274 1
		 273 3 1 7 275 1 9 276 1 11 277 1 13 278 1 77 279 1 75 280 0 72 281 1 71 282 1 68 283 1
		 66 284 1 64 285 1 62 286 1 61 287 1 59 288 1 57 289 1 54 290 0 52 291 1 51 292 1
		 49 293 1 47 294 1 45 295 1 43 296 1 41 297 1 38 298 1 36 299 1 34 300 1 33 301 1
		 31 302 1 28 303 0 26 304 1 24 305 1 22 306 1 21 307 1 19 308 1 17 309 1 14 310 1
		 2 311 1 328 324 0 324 334 0 334 335 0 335 328 0 326 327 0 327 336 0 336 337 0 337 326 0
		 325 326 0 337 338 0 338 325 0 321 322 0 322 319 0 319 317 0 317 321 0 318 323 0 323 320 0
		 320 316 0 316 318 0 327 328 0 335 336 0 313 322 0 321 315 0 315 313 0 323 312 0 312 314 0
		 314 320 0 330 331 0 331 326 0 325 330 0 331 332 0 332 327 0 332 333 0 333 328 0 333 329 0
		 329 324 0 316 331 0 330 318 0 320 332 0 314 333 0;
	setAttr ".ed[664:829]" 312 329 0 334 313 0 315 335 0 321 336 0 317 337 0 319 338 0
		 355 351 0 351 361 0 361 362 0 362 355 0 353 354 0 354 363 0 363 364 0 364 353 0 352 353 0
		 364 365 0 365 352 0 348 349 0 349 346 0 346 344 0 344 348 0 345 350 0 350 347 0 347 343 0
		 343 345 0 354 355 0 362 363 0 340 349 0 348 342 0 342 340 0 350 339 0 339 341 0 341 347 0
		 357 358 0 358 353 0 352 357 0 358 359 0 359 354 0 359 360 0 360 355 0 360 356 0 356 351 0
		 343 358 0 357 345 0 347 359 0 341 360 0 339 356 0 361 340 0 342 362 0 348 363 0 344 364 0
		 346 365 0 382 389 0 389 388 0 388 378 0 378 382 0 380 391 0 391 390 0 390 381 0 381 380 0
		 379 392 0 392 391 0 380 379 0 375 371 0 371 373 0 373 376 0 376 375 0 372 370 0 370 374 0
		 374 377 0 377 372 0 390 389 0 382 381 0 367 369 0 369 375 0 376 367 0 374 368 0 368 366 0
		 366 377 0 384 379 0 380 385 0 385 384 0 381 386 0 386 385 0 382 387 0 387 386 0 378 383 0
		 383 387 0 372 384 0 385 370 0 386 374 0 387 368 0 383 366 0 389 369 0 367 388 0 390 375 0
		 391 371 0 392 373 0 409 405 0 405 415 0 415 416 0 416 409 0 407 408 0 408 417 0 417 418 0
		 418 407 0 406 407 0 418 419 0 419 406 0 402 403 0 403 400 0 400 398 0 398 402 0 399 404 0
		 404 401 0 401 397 0 397 399 0 408 409 0 416 417 0 394 403 0 402 396 0 396 394 0 404 393 0
		 393 395 0 395 401 0 411 412 0 412 407 0 406 411 0 412 413 0 413 408 0 413 414 0 414 409 0
		 414 410 0 410 405 0 397 412 0 411 399 0 401 413 0 395 414 0 393 410 0 415 394 0 396 416 0
		 402 417 0 398 418 0 400 419 0 436 443 0 443 442 0 442 432 0 432 436 0 434 445 0 445 444 0
		 444 435 0 435 434 0 433 446 0 446 445 0 434 433 0 429 425 0 425 427 0 427 430 0 430 429 0
		 426 424 0 424 428 0 428 431 0 431 426 0 444 443 0 436 435 0 421 423 0;
	setAttr ".ed[830:995]" 423 429 0 430 421 0 428 422 0 422 420 0 420 431 0 438 433 0
		 434 439 0 439 438 0 435 440 0 440 439 0 436 441 0 441 440 0 432 437 0 437 441 0 426 438 0
		 439 424 0 440 428 0 441 422 0 437 420 0 443 423 0 421 442 0 444 429 0 445 425 0 446 427 0
		 463 459 0 459 469 0 469 470 0 470 463 0 461 462 0 462 471 0 471 472 0 472 461 0 460 461 0
		 472 473 0 473 460 0 456 457 0 457 454 0 454 452 0 452 456 0 453 458 0 458 455 0 455 451 0
		 451 453 0 462 463 0 470 471 0 448 457 0 456 450 0 450 448 0 458 447 0 447 449 0 449 455 0
		 465 466 0 466 461 0 460 465 0 466 467 0 467 462 0 467 468 0 468 463 0 468 464 0 464 459 0
		 451 466 0 465 453 0 455 467 0 449 468 0 447 464 0 469 448 0 450 470 0 456 471 0 452 472 0
		 454 473 0 490 497 0 497 496 0 496 486 0 486 490 0 488 499 0 499 498 0 498 489 0 489 488 0
		 487 500 0 500 499 0 488 487 0 483 479 0 479 481 0 481 484 0 484 483 0 480 478 0 478 482 0
		 482 485 0 485 480 0 498 497 0 490 489 0 475 477 0 477 483 0 484 475 0 482 476 0 476 474 0
		 474 485 0 492 487 0 488 493 0 493 492 0 489 494 0 494 493 0 490 495 0 495 494 0 486 491 0
		 491 495 0 480 492 0 493 478 0 494 482 0 495 476 0 491 474 0 497 477 0 475 496 0 498 483 0
		 499 479 0 500 481 0 517 513 0 513 523 0 523 524 0 524 517 0 515 516 0 516 525 0 525 526 0
		 526 515 0 514 515 0 526 527 0 527 514 0 510 511 0 511 508 0 508 506 0 506 510 0 507 512 0
		 512 509 0 509 505 0 505 507 0 516 517 0 524 525 0 502 511 0 510 504 0 504 502 0 512 501 0
		 501 503 0 503 509 0 519 520 0 520 515 0 514 519 0 520 521 0 521 516 0 521 522 0 522 517 0
		 522 518 0 518 513 0 505 520 0 519 507 0 509 521 0 503 522 0 501 518 0 523 502 0 504 524 0
		 510 525 0 506 526 0 508 527 0 544 551 0 551 550 0 550 540 0 540 544 0;
	setAttr ".ed[996:1161]" 542 553 0 553 552 0 552 543 0 543 542 0 541 554 0 554 553 0
		 542 541 0 537 533 0 533 535 0 535 538 0 538 537 0 534 532 0 532 536 0 536 539 0 539 534 0
		 552 551 0 544 543 0 529 531 0 531 537 0 538 529 0 536 530 0 530 528 0 528 539 0 546 541 0
		 542 547 0 547 546 0 543 548 0 548 547 0 544 549 0 549 548 0 540 545 0 545 549 0 534 546 0
		 547 532 0 548 536 0 549 530 0 545 528 0 551 531 0 529 550 0 552 537 0 553 533 0 554 535 0
		 571 567 0 567 577 0 577 578 0 578 571 0 569 570 0 570 579 0 579 580 0 580 569 0 568 569 0
		 580 581 0 581 568 0 564 565 0 565 562 0 562 560 0 560 564 0 561 566 0 566 563 0 563 559 0
		 559 561 0 570 571 0 578 579 0 556 565 0 564 558 0 558 556 0 566 555 0 555 557 0 557 563 0
		 573 574 0 574 569 0 568 573 0 574 575 0 575 570 0 575 576 0 576 571 0 576 572 0 572 567 0
		 559 574 0 573 561 0 563 575 0 557 576 0 555 572 0 577 556 0 558 578 0 564 579 0 560 580 0
		 562 581 0 598 605 0 605 604 0 604 594 0 594 598 0 596 607 0 607 606 0 606 597 0 597 596 0
		 595 608 0 608 607 0 596 595 0 591 587 0 587 589 0 589 592 0 592 591 0 588 586 0 586 590 0
		 590 593 0 593 588 0 606 605 0 598 597 0 583 585 0 585 591 0 592 583 0 590 584 0 584 582 0
		 582 593 0 600 595 0 596 601 0 601 600 0 597 602 0 602 601 0 598 603 0 603 602 0 594 599 0
		 599 603 0 588 600 0 601 586 0 602 590 0 603 584 0 599 582 0 605 585 0 583 604 0 606 591 0
		 607 587 0 608 589 0 625 621 0 621 631 0 631 632 0 632 625 0 623 624 0 624 633 0 633 634 0
		 634 623 0 622 623 0 634 635 0 635 622 0 618 619 0 619 616 0 616 614 0 614 618 0 615 620 0
		 620 617 0 617 613 0 613 615 0 624 625 0 632 633 0 610 619 0 618 612 0 612 610 0 620 609 0
		 609 611 0 611 617 0 627 628 0 628 623 0 622 627 0 628 629 0 629 624 0;
	setAttr ".ed[1162:1327]" 629 630 0 630 625 0 630 626 0 626 621 0 613 628 0 627 615 0
		 617 629 0 611 630 0 609 626 0 631 610 0 612 632 0 618 633 0 614 634 0 616 635 0 652 659 0
		 659 658 0 658 648 0 648 652 0 650 661 0 661 660 0 660 651 0 651 650 0 649 662 0 662 661 0
		 650 649 0 645 641 0 641 643 0 643 646 0 646 645 0 642 640 0 640 644 0 644 647 0 647 642 0
		 660 659 0 652 651 0 637 639 0 639 645 0 646 637 0 644 638 0 638 636 0 636 647 0 654 649 0
		 650 655 0 655 654 0 651 656 0 656 655 0 652 657 0 657 656 0 648 653 0 653 657 0 642 654 0
		 655 640 0 656 644 0 657 638 0 653 636 0 659 639 0 637 658 0 660 645 0 661 641 0 662 643 0
		 679 675 0 675 685 0 685 686 0 686 679 0 677 678 0 678 687 0 687 688 0 688 677 0 676 677 0
		 688 689 0 689 676 0 672 673 0 673 670 0 670 668 0 668 672 0 669 674 0 674 671 0 671 667 0
		 667 669 0 678 679 0 686 687 0 664 673 0 672 666 0 666 664 0 674 663 0 663 665 0 665 671 0
		 681 682 0 682 677 0 676 681 0 682 683 0 683 678 0 683 684 0 684 679 0 684 680 0 680 675 0
		 667 682 0 681 669 0 671 683 0 665 684 0 663 680 0 685 664 0 666 686 0 672 687 0 668 688 0
		 670 689 0 706 713 0 713 712 0 712 702 0 702 706 0 704 715 0 715 714 0 714 705 0 705 704 0
		 703 716 0 716 715 0 704 703 0 699 695 0 695 697 0 697 700 0 700 699 0 696 694 0 694 698 0
		 698 701 0 701 696 0 714 713 0 706 705 0 691 693 0 693 699 0 700 691 0 698 692 0 692 690 0
		 690 701 0 708 703 0 704 709 0 709 708 0 705 710 0 710 709 0 706 711 0 711 710 0 702 707 0
		 707 711 0 696 708 0 709 694 0 710 698 0 711 692 0 707 690 0 713 693 0 691 712 0 714 699 0
		 715 695 0 716 697 0 733 729 0 729 739 0 739 740 0 740 733 0 731 732 0 732 741 0 741 742 0
		 742 731 0 730 731 0 742 743 0 743 730 0 726 727 0 727 724 0 724 722 0;
	setAttr ".ed[1328:1493]" 722 726 0 723 728 0 728 725 0 725 721 0 721 723 0 732 733 0
		 740 741 0 718 727 0 726 720 0 720 718 0 728 717 0 717 719 0 719 725 0 735 736 0 736 731 0
		 730 735 0 736 737 0 737 732 0 737 738 0 738 733 0 738 734 0 734 729 0 721 736 0 735 723 0
		 725 737 0 719 738 0 717 734 0 739 718 0 720 740 0 726 741 0 722 742 0 724 743 0 760 767 0
		 767 766 0 766 756 0 756 760 0 758 769 0 769 768 0 768 759 0 759 758 0 757 770 0 770 769 0
		 758 757 0 753 749 0 749 751 0 751 754 0 754 753 0 750 748 0 748 752 0 752 755 0 755 750 0
		 768 767 0 760 759 0 745 747 0 747 753 0 754 745 0 752 746 0 746 744 0 744 755 0 762 757 0
		 758 763 0 763 762 0 759 764 0 764 763 0 760 765 0 765 764 0 756 761 0 761 765 0 750 762 0
		 763 748 0 764 752 0 765 746 0 761 744 0 767 747 0 745 766 0 768 753 0 769 749 0 770 751 0
		 787 783 0 783 793 0 793 794 0 794 787 0 785 786 0 786 795 0 795 796 0 796 785 0 784 785 0
		 796 797 0 797 784 0 780 781 0 781 778 0 778 776 0 776 780 0 777 782 0 782 779 0 779 775 0
		 775 777 0 786 787 0 794 795 0 772 781 0 780 774 0 774 772 0 782 771 0 771 773 0 773 779 0
		 789 790 0 790 785 0 784 789 0 790 791 0 791 786 0 791 792 0 792 787 0 792 788 0 788 783 0
		 775 790 0 789 777 0 779 791 0 773 792 0 771 788 0 793 772 0 774 794 0 780 795 0 776 796 0
		 778 797 0 814 821 0 821 820 0 820 810 0 810 814 0 812 823 0 823 822 0 822 813 0 813 812 0
		 811 824 0 824 823 0 812 811 0 807 803 0 803 805 0 805 808 0 808 807 0 804 802 0 802 806 0
		 806 809 0 809 804 0 822 821 0 814 813 0 799 801 0 801 807 0 808 799 0 806 800 0 800 798 0
		 798 809 0 816 811 0 812 817 0 817 816 0 813 818 0 818 817 0 814 819 0 819 818 0 810 815 0
		 815 819 0 804 816 0 817 802 0 818 806 0 819 800 0 815 798 0 821 801 0;
	setAttr ".ed[1494:1659]" 799 820 0 822 807 0 823 803 0 824 805 0 841 837 0 837 847 0
		 847 848 0 848 841 0 839 840 0 840 849 0 849 850 0 850 839 0 838 839 0 850 851 0 851 838 0
		 834 835 0 835 832 0 832 830 0 830 834 0 831 836 0 836 833 0 833 829 0 829 831 0 840 841 0
		 848 849 0 826 835 0 834 828 0 828 826 0 836 825 0 825 827 0 827 833 0 843 844 0 844 839 0
		 838 843 0 844 845 0 845 840 0 845 846 0 846 841 0 846 842 0 842 837 0 829 844 0 843 831 0
		 833 845 0 827 846 0 825 842 0 847 826 0 828 848 0 834 849 0 830 850 0 832 851 0 868 875 0
		 875 874 0 874 864 0 864 868 0 866 877 0 877 876 0 876 867 0 867 866 0 865 878 0 878 877 0
		 866 865 0 861 857 0 857 859 0 859 862 0 862 861 0 858 856 0 856 860 0 860 863 0 863 858 0
		 876 875 0 868 867 0 853 855 0 855 861 0 862 853 0 860 854 0 854 852 0 852 863 0 870 865 0
		 866 871 0 871 870 0 867 872 0 872 871 0 868 873 0 873 872 0 864 869 0 869 873 0 858 870 0
		 871 856 0 872 860 0 873 854 0 869 852 0 875 855 0 853 874 0 876 861 0 877 857 0 878 859 0
		 895 891 0 891 901 0 901 902 0 902 895 0 893 894 0 894 903 0 903 904 0 904 893 0 892 893 0
		 904 905 0 905 892 0 888 889 0 889 886 0 886 884 0 884 888 0 885 890 0 890 887 0 887 883 0
		 883 885 0 894 895 0 902 903 0 880 889 0 888 882 0 882 880 0 890 879 0 879 881 0 881 887 0
		 897 898 0 898 893 0 892 897 0 898 899 0 899 894 0 899 900 0 900 895 0 900 896 0 896 891 0
		 883 898 0 897 885 0 887 899 0 881 900 0 879 896 0 901 880 0 882 902 0 888 903 0 884 904 0
		 886 905 0 922 929 0 929 928 0 928 918 0 918 922 0 920 931 0 931 930 0 930 921 0 921 920 0
		 919 932 0 932 931 0 920 919 0 915 911 0 911 913 0 913 916 0 916 915 0 912 910 0 910 914 0
		 914 917 0 917 912 0 930 929 0 922 921 0 907 909 0 909 915 0 916 907 0;
	setAttr ".ed[1660:1825]" 914 908 0 908 906 0 906 917 0 924 919 0 920 925 0 925 924 0
		 921 926 0 926 925 0 922 927 0 927 926 0 918 923 0 923 927 0 912 924 0 925 910 0 926 914 0
		 927 908 0 923 906 0 929 909 0 907 928 0 930 915 0 931 911 0 932 913 0 949 945 0 945 955 0
		 955 956 0 956 949 0 947 948 0 948 957 0 957 958 0 958 947 0 946 947 0 958 959 0 959 946 0
		 942 943 0 943 940 0 940 938 0 938 942 0 939 944 0 944 941 0 941 937 0 937 939 0 948 949 0
		 956 957 0 934 943 0 942 936 0 936 934 0 944 933 0 933 935 0 935 941 0 951 952 0 952 947 0
		 946 951 0 952 953 0 953 948 0 953 954 0 954 949 0 954 950 0 950 945 0 937 952 0 951 939 0
		 941 953 0 935 954 0 933 950 0 955 934 0 936 956 0 942 957 0 938 958 0 940 959 0 976 983 0
		 983 982 0 982 972 0 972 976 0 974 985 0 985 984 0 984 975 0 975 974 0 973 986 0 986 985 0
		 974 973 0 969 965 0 965 967 0 967 970 0 970 969 0 966 964 0 964 968 0 968 971 0 971 966 0
		 984 983 0 976 975 0 961 963 0 963 969 0 970 961 0 968 962 0 962 960 0 960 971 0 978 973 0
		 974 979 0 979 978 0 975 980 0 980 979 0 976 981 0 981 980 0 972 977 0 977 981 0 966 978 0
		 979 964 0 980 968 0 981 962 0 977 960 0 983 963 0 961 982 0 984 969 0 985 965 0 986 967 0
		 1003 999 0 999 1009 0 1009 1010 0 1010 1003 0 1001 1002 0 1002 1011 0 1011 1012 0
		 1012 1001 0 1000 1001 0 1012 1013 0 1013 1000 0 996 997 0 997 994 0 994 992 0 992 996 0
		 993 998 0 998 995 0 995 991 0 991 993 0 1002 1003 0 1010 1011 0 988 997 0 996 990 0
		 990 988 0 998 987 0 987 989 0 989 995 0 1005 1006 0 1006 1001 0 1000 1005 0 1006 1007 0
		 1007 1002 0 1007 1008 0 1008 1003 0 1008 1004 0 1004 999 0 991 1006 0 1005 993 0
		 995 1007 0 989 1008 0 987 1004 0 1009 988 0 990 1010 0 996 1011 0 992 1012 0 994 1013 0
		 1030 1037 0 1037 1036 0 1036 1026 0 1026 1030 0 1028 1039 0 1039 1038 0;
	setAttr ".ed[1826:1991]" 1038 1029 0 1029 1028 0 1027 1040 0 1040 1039 0 1028 1027 0
		 1023 1019 0 1019 1021 0 1021 1024 0 1024 1023 0 1020 1018 0 1018 1022 0 1022 1025 0
		 1025 1020 0 1038 1037 0 1030 1029 0 1015 1017 0 1017 1023 0 1024 1015 0 1022 1016 0
		 1016 1014 0 1014 1025 0 1032 1027 0 1028 1033 0 1033 1032 0 1029 1034 0 1034 1033 0
		 1030 1035 0 1035 1034 0 1026 1031 0 1031 1035 0 1020 1032 0 1033 1018 0 1034 1022 0
		 1035 1016 0 1031 1014 0 1037 1017 0 1015 1036 0 1038 1023 0 1039 1019 0 1040 1021 0
		 1057 1053 0 1053 1063 0 1063 1064 0 1064 1057 0 1055 1056 0 1056 1065 0 1065 1066 0
		 1066 1055 0 1054 1055 0 1066 1067 0 1067 1054 0 1050 1051 0 1051 1048 0 1048 1046 0
		 1046 1050 0 1047 1052 0 1052 1049 0 1049 1045 0 1045 1047 0 1056 1057 0 1064 1065 0
		 1042 1051 0 1050 1044 0 1044 1042 0 1052 1041 0 1041 1043 0 1043 1049 0 1059 1060 0
		 1060 1055 0 1054 1059 0 1060 1061 0 1061 1056 0 1061 1062 0 1062 1057 0 1062 1058 0
		 1058 1053 0 1045 1060 0 1059 1047 0 1049 1061 0 1043 1062 0 1041 1058 0 1063 1042 0
		 1044 1064 0 1050 1065 0 1046 1066 0 1048 1067 0 1084 1091 0 1091 1090 0 1090 1080 0
		 1080 1084 0 1082 1093 0 1093 1092 0 1092 1083 0 1083 1082 0 1081 1094 0 1094 1093 0
		 1082 1081 0 1077 1073 0 1073 1075 0 1075 1078 0 1078 1077 0 1074 1072 0 1072 1076 0
		 1076 1079 0 1079 1074 0 1092 1091 0 1084 1083 0 1069 1071 0 1071 1077 0 1078 1069 0
		 1076 1070 0 1070 1068 0 1068 1079 0 1086 1081 0 1082 1087 0 1087 1086 0 1083 1088 0
		 1088 1087 0 1084 1089 0 1089 1088 0 1080 1085 0 1085 1089 0 1074 1086 0 1087 1072 0
		 1088 1076 0 1089 1070 0 1085 1068 0 1091 1071 0 1069 1090 0 1092 1077 0 1093 1073 0
		 1094 1075 0 1111 1107 0 1107 1117 0 1117 1118 0 1118 1111 0 1109 1110 0 1110 1119 0
		 1119 1120 0 1120 1109 0 1108 1109 0 1120 1121 0 1121 1108 0 1104 1105 0 1105 1102 0
		 1102 1100 0 1100 1104 0 1101 1106 0 1106 1103 0 1103 1099 0 1099 1101 0 1110 1111 0
		 1118 1119 0 1096 1105 0 1104 1098 0 1098 1096 0 1106 1095 0 1095 1097 0 1097 1103 0
		 1113 1114 0 1114 1109 0 1108 1113 0 1114 1115 0 1115 1110 0 1115 1116 0 1116 1111 0;
	setAttr ".ed[1992:2157]" 1116 1112 0 1112 1107 0 1099 1114 0 1113 1101 0 1103 1115 0
		 1097 1116 0 1095 1112 0 1117 1096 0 1098 1118 0 1104 1119 0 1100 1120 0 1102 1121 0
		 1138 1134 0 1134 1144 0 1144 1145 0 1145 1138 0 1136 1137 0 1137 1146 0 1146 1147 0
		 1147 1136 0 1135 1136 0 1147 1148 0 1148 1135 0 1131 1132 0 1132 1129 0 1129 1127 0
		 1127 1131 0 1128 1133 0 1133 1130 0 1130 1126 0 1126 1128 0 1137 1138 0 1145 1146 0
		 1123 1132 0 1131 1125 0 1125 1123 0 1133 1122 0 1122 1124 0 1124 1130 0 1140 1141 0
		 1141 1136 0 1135 1140 0 1141 1142 0 1142 1137 0 1142 1143 0 1143 1138 0 1143 1139 0
		 1139 1134 0 1126 1141 0 1140 1128 0 1130 1142 0 1124 1143 0 1122 1139 0 1144 1123 0
		 1125 1145 0 1131 1146 0 1127 1147 0 1129 1148 0 1165 1161 0 1161 1171 0 1171 1172 0
		 1172 1165 0 1163 1164 0 1164 1173 0 1173 1174 0 1174 1163 0 1162 1163 0 1174 1175 0
		 1175 1162 0 1158 1159 0 1159 1156 0 1156 1154 0 1154 1158 0 1155 1160 0 1160 1157 0
		 1157 1153 0 1153 1155 0 1164 1165 0 1172 1173 0 1150 1159 0 1158 1152 0 1152 1150 0
		 1160 1149 0 1149 1151 0 1151 1157 0 1167 1168 0 1168 1163 0 1162 1167 0 1168 1169 0
		 1169 1164 0 1169 1170 0 1170 1165 0 1170 1166 0 1166 1161 0 1153 1168 0 1167 1155 0
		 1157 1169 0 1151 1170 0 1149 1166 0 1171 1150 0 1152 1172 0 1158 1173 0 1154 1174 0
		 1156 1175 0 1192 1188 0 1188 1198 0 1198 1199 0 1199 1192 0 1190 1191 0 1191 1200 0
		 1200 1201 0 1201 1190 0 1189 1190 0 1201 1202 0 1202 1189 0 1185 1186 0 1186 1183 0
		 1183 1181 0 1181 1185 0 1182 1187 0 1187 1184 0 1184 1180 0 1180 1182 0 1191 1192 0
		 1199 1200 0 1177 1186 0 1185 1179 0 1179 1177 0 1187 1176 0 1176 1178 0 1178 1184 0
		 1194 1195 0 1195 1190 0 1189 1194 0 1195 1196 0 1196 1191 0 1196 1197 0 1197 1192 0
		 1197 1193 0 1193 1188 0 1180 1195 0 1194 1182 0 1184 1196 0 1178 1197 0 1176 1193 0
		 1198 1177 0 1179 1199 0 1185 1200 0 1181 1201 0 1183 1202 0 1219 1226 0 1226 1225 0
		 1225 1215 0 1215 1219 0 1217 1228 0 1228 1227 0 1227 1218 0 1218 1217 0 1216 1229 0
		 1229 1228 0 1217 1216 0 1212 1208 0 1208 1210 0 1210 1213 0 1213 1212 0 1209 1207 0;
	setAttr ".ed[2158:2323]" 1207 1211 0 1211 1214 0 1214 1209 0 1227 1226 0 1219 1218 0
		 1204 1206 0 1206 1212 0 1213 1204 0 1211 1205 0 1205 1203 0 1203 1214 0 1221 1216 0
		 1217 1222 0 1222 1221 0 1218 1223 0 1223 1222 0 1219 1224 0 1224 1223 0 1215 1220 0
		 1220 1224 0 1209 1221 0 1222 1207 0 1223 1211 0 1224 1205 0 1220 1203 0 1226 1206 0
		 1204 1225 0 1227 1212 0 1228 1208 0 1229 1210 0 1246 1242 0 1242 1252 0 1252 1253 0
		 1253 1246 0 1244 1245 0 1245 1254 0 1254 1255 0 1255 1244 0 1243 1244 0 1255 1256 0
		 1256 1243 0 1239 1240 0 1240 1237 0 1237 1235 0 1235 1239 0 1236 1241 0 1241 1238 0
		 1238 1234 0 1234 1236 0 1245 1246 0 1253 1254 0 1231 1240 0 1239 1233 0 1233 1231 0
		 1241 1230 0 1230 1232 0 1232 1238 0 1248 1249 0 1249 1244 0 1243 1248 0 1249 1250 0
		 1250 1245 0 1250 1251 0 1251 1246 0 1251 1247 0 1247 1242 0 1234 1249 0 1248 1236 0
		 1238 1250 0 1232 1251 0 1230 1247 0 1252 1231 0 1233 1253 0 1239 1254 0 1235 1255 0
		 1237 1256 0 1273 1269 0 1269 1279 0 1279 1280 0 1280 1273 0 1271 1272 0 1272 1281 0
		 1281 1282 0 1282 1271 0 1270 1271 0 1282 1283 0 1283 1270 0 1266 1267 0 1267 1264 0
		 1264 1262 0 1262 1266 0 1263 1268 0 1268 1265 0 1265 1261 0 1261 1263 0 1272 1273 0
		 1280 1281 0 1258 1267 0 1266 1260 0 1260 1258 0 1268 1257 0 1257 1259 0 1259 1265 0
		 1275 1276 0 1276 1271 0 1270 1275 0 1276 1277 0 1277 1272 0 1277 1278 0 1278 1273 0
		 1278 1274 0 1274 1269 0 1261 1276 0 1275 1263 0 1265 1277 0 1259 1278 0 1257 1274 0
		 1279 1258 0 1260 1280 0 1266 1281 0 1262 1282 0 1264 1283 0 1300 1307 0 1307 1306 0
		 1306 1296 0 1296 1300 0 1298 1309 0 1309 1308 0 1308 1299 0 1299 1298 0 1297 1310 0
		 1310 1309 0 1298 1297 0 1293 1289 0 1289 1291 0 1291 1294 0 1294 1293 0 1290 1288 0
		 1288 1292 0 1292 1295 0 1295 1290 0 1308 1307 0 1300 1299 0 1285 1287 0 1287 1293 0
		 1294 1285 0 1292 1286 0 1286 1284 0 1284 1295 0 1302 1297 0 1298 1303 0 1303 1302 0
		 1299 1304 0 1304 1303 0 1300 1305 0 1305 1304 0 1296 1301 0 1301 1305 0 1290 1302 0
		 1303 1288 0 1304 1292 0 1305 1286 0 1301 1284 0 1307 1287 0 1285 1306 0 1308 1293 0;
	setAttr ".ed[2324:2489]" 1309 1289 0 1310 1291 0 1327 1323 0 1323 1333 0 1333 1334 0
		 1334 1327 0 1325 1326 0 1326 1335 0 1335 1336 0 1336 1325 0 1324 1325 0 1336 1337 0
		 1337 1324 0 1320 1321 0 1321 1318 0 1318 1316 0 1316 1320 0 1317 1322 0 1322 1319 0
		 1319 1315 0 1315 1317 0 1326 1327 0 1334 1335 0 1312 1321 0 1320 1314 0 1314 1312 0
		 1322 1311 0 1311 1313 0 1313 1319 0 1329 1330 0 1330 1325 0 1324 1329 0 1330 1331 0
		 1331 1326 0 1331 1332 0 1332 1327 0 1332 1328 0 1328 1323 0 1315 1330 0 1329 1317 0
		 1319 1331 0 1313 1332 0 1311 1328 0 1333 1312 0 1314 1334 0 1320 1335 0 1316 1336 0
		 1318 1337 0 1354 1361 0 1361 1360 0 1360 1350 0 1350 1354 0 1352 1363 0 1363 1362 0
		 1362 1353 0 1353 1352 0 1351 1364 0 1364 1363 0 1352 1351 0 1347 1343 0 1343 1345 0
		 1345 1348 0 1348 1347 0 1344 1342 0 1342 1346 0 1346 1349 0 1349 1344 0 1362 1361 0
		 1354 1353 0 1339 1341 0 1341 1347 0 1348 1339 0 1346 1340 0 1340 1338 0 1338 1349 0
		 1356 1351 0 1352 1357 0 1357 1356 0 1353 1358 0 1358 1357 0 1354 1359 0 1359 1358 0
		 1350 1355 0 1355 1359 0 1344 1356 0 1357 1342 0 1358 1346 0 1359 1340 0 1355 1338 0
		 1361 1341 0 1339 1360 0 1362 1347 0 1363 1343 0 1364 1345 0 1381 1388 0 1388 1387 0
		 1387 1377 0 1377 1381 0 1379 1390 0 1390 1389 0 1389 1380 0 1380 1379 0 1378 1391 0
		 1391 1390 0 1379 1378 0 1374 1370 0 1370 1372 0 1372 1375 0 1375 1374 0 1371 1369 0
		 1369 1373 0 1373 1376 0 1376 1371 0 1389 1388 0 1381 1380 0 1366 1368 0 1368 1374 0
		 1375 1366 0 1373 1367 0 1367 1365 0 1365 1376 0 1383 1378 0 1379 1384 0 1384 1383 0
		 1380 1385 0 1385 1384 0 1381 1386 0 1386 1385 0 1377 1382 0 1382 1386 0 1371 1383 0
		 1384 1369 0 1385 1373 0 1386 1367 0 1382 1365 0 1388 1368 0 1366 1387 0 1389 1374 0
		 1390 1370 0 1391 1372 0 1408 1404 0 1404 1414 0 1414 1415 0 1415 1408 0 1406 1407 0
		 1407 1416 0 1416 1417 0 1417 1406 0 1405 1406 0 1417 1418 0 1418 1405 0 1401 1402 0
		 1402 1399 0 1399 1397 0 1397 1401 0 1398 1403 0 1403 1400 0 1400 1396 0 1396 1398 0
		 1407 1408 0 1415 1416 0 1393 1402 0 1401 1395 0 1395 1393 0 1403 1392 0 1392 1394 0;
	setAttr ".ed[2490:2655]" 1394 1400 0 1410 1411 0 1411 1406 0 1405 1410 0 1411 1412 0
		 1412 1407 0 1412 1413 0 1413 1408 0 1413 1409 0 1409 1404 0 1396 1411 0 1410 1398 0
		 1400 1412 0 1394 1413 0 1392 1409 0 1414 1393 0 1395 1415 0 1401 1416 0 1397 1417 0
		 1399 1418 0 1435 1442 0 1442 1441 0 1441 1431 0 1431 1435 0 1433 1444 0 1444 1443 0
		 1443 1434 0 1434 1433 0 1432 1445 0 1445 1444 0 1433 1432 0 1428 1424 0 1424 1426 0
		 1426 1429 0 1429 1428 0 1425 1423 0 1423 1427 0 1427 1430 0 1430 1425 0 1443 1442 0
		 1435 1434 0 1420 1422 0 1422 1428 0 1429 1420 0 1427 1421 0 1421 1419 0 1419 1430 0
		 1437 1432 0 1433 1438 0 1438 1437 0 1434 1439 0 1439 1438 0 1435 1440 0 1440 1439 0
		 1431 1436 0 1436 1440 0 1425 1437 0 1438 1423 0 1439 1427 0 1440 1421 0 1436 1419 0
		 1442 1422 0 1420 1441 0 1443 1428 0 1444 1424 0 1445 1426 0 1462 1458 0 1458 1468 0
		 1468 1469 0 1469 1462 0 1460 1461 0 1461 1470 0 1470 1471 0 1471 1460 0 1459 1460 0
		 1471 1472 0 1472 1459 0 1455 1456 0 1456 1453 0 1453 1451 0 1451 1455 0 1452 1457 0
		 1457 1454 0 1454 1450 0 1450 1452 0 1461 1462 0 1469 1470 0 1447 1456 0 1455 1449 0
		 1449 1447 0 1457 1446 0 1446 1448 0 1448 1454 0 1464 1465 0 1465 1460 0 1459 1464 0
		 1465 1466 0 1466 1461 0 1466 1467 0 1467 1462 0 1467 1463 0 1463 1458 0 1450 1465 0
		 1464 1452 0 1454 1466 0 1448 1467 0 1446 1463 0 1468 1447 0 1449 1469 0 1455 1470 0
		 1451 1471 0 1453 1472 0 1489 1485 0 1485 1495 0 1495 1496 0 1496 1489 0 1487 1488 0
		 1488 1497 0 1497 1498 0 1498 1487 0 1486 1487 0 1498 1499 0 1499 1486 0 1482 1483 0
		 1483 1480 0 1480 1478 0 1478 1482 0 1479 1484 0 1484 1481 0 1481 1477 0 1477 1479 0
		 1488 1489 0 1496 1497 0 1474 1483 0 1482 1476 0 1476 1474 0 1484 1473 0 1473 1475 0
		 1475 1481 0 1491 1492 0 1492 1487 0 1486 1491 0 1492 1493 0 1493 1488 0 1493 1494 0
		 1494 1489 0 1494 1490 0 1490 1485 0 1477 1492 0 1491 1479 0 1481 1493 0 1475 1494 0
		 1473 1490 0 1495 1474 0 1476 1496 0 1482 1497 0 1478 1498 0 1480 1499 0 1516 1523 0
		 1523 1522 0 1522 1512 0 1512 1516 0 1514 1525 0 1525 1524 0 1524 1515 0 1515 1514 0;
	setAttr ".ed[2656:2821]" 1513 1526 0 1526 1525 0 1514 1513 0 1509 1505 0 1505 1507 0
		 1507 1510 0 1510 1509 0 1506 1504 0 1504 1508 0 1508 1511 0 1511 1506 0 1524 1523 0
		 1516 1515 0 1501 1503 0 1503 1509 0 1510 1501 0 1508 1502 0 1502 1500 0 1500 1511 0
		 1518 1513 0 1514 1519 0 1519 1518 0 1515 1520 0 1520 1519 0 1516 1521 0 1521 1520 0
		 1512 1517 0 1517 1521 0 1506 1518 0 1519 1504 0 1520 1508 0 1521 1502 0 1517 1500 0
		 1523 1503 0 1501 1522 0 1524 1509 0 1525 1505 0 1526 1507 0 1543 1539 0 1539 1549 0
		 1549 1550 0 1550 1543 0 1541 1542 0 1542 1551 0 1551 1552 0 1552 1541 0 1540 1541 0
		 1552 1553 0 1553 1540 0 1536 1537 0 1537 1534 0 1534 1532 0 1532 1536 0 1533 1538 0
		 1538 1535 0 1535 1531 0 1531 1533 0 1542 1543 0 1550 1551 0 1528 1537 0 1536 1530 0
		 1530 1528 0 1538 1527 0 1527 1529 0 1529 1535 0 1545 1546 0 1546 1541 0 1540 1545 0
		 1546 1547 0 1547 1542 0 1547 1548 0 1548 1543 0 1548 1544 0 1544 1539 0 1531 1546 0
		 1545 1533 0 1535 1547 0 1529 1548 0 1527 1544 0 1549 1528 0 1530 1550 0 1536 1551 0
		 1532 1552 0 1534 1553 0 1570 1566 0 1566 1576 0 1576 1577 0 1577 1570 0 1568 1569 0
		 1569 1578 0 1578 1579 0 1579 1568 0 1567 1568 0 1579 1580 0 1580 1567 0 1563 1564 0
		 1564 1561 0 1561 1559 0 1559 1563 0 1560 1565 0 1565 1562 0 1562 1558 0 1558 1560 0
		 1569 1570 0 1577 1578 0 1555 1564 0 1563 1557 0 1557 1555 0 1565 1554 0 1554 1556 0
		 1556 1562 0 1572 1573 0 1573 1568 0 1567 1572 0 1573 1574 0 1574 1569 0 1574 1575 0
		 1575 1570 0 1575 1571 0 1571 1566 0 1558 1573 0 1572 1560 0 1562 1574 0 1556 1575 0
		 1554 1571 0 1576 1555 0 1557 1577 0 1563 1578 0 1559 1579 0 1561 1580 0 1597 1604 0
		 1604 1603 0 1603 1593 0 1593 1597 0 1595 1606 0 1606 1605 0 1605 1596 0 1596 1595 0
		 1594 1607 0 1607 1606 0 1595 1594 0 1590 1586 0 1586 1588 0 1588 1591 0 1591 1590 0
		 1587 1585 0 1585 1589 0 1589 1592 0 1592 1587 0 1605 1604 0 1597 1596 0 1582 1584 0
		 1584 1590 0 1591 1582 0 1589 1583 0 1583 1581 0 1581 1592 0 1599 1594 0 1595 1600 0
		 1600 1599 0 1596 1601 0 1601 1600 0 1597 1602 0 1602 1601 0 1593 1598 0 1598 1602 0;
	setAttr ".ed[2822:2987]" 1587 1599 0 1600 1585 0 1601 1589 0 1602 1583 0 1598 1581 0
		 1604 1584 0 1582 1603 0 1605 1590 0 1606 1586 0 1607 1588 0 1624 1631 0 1631 1630 0
		 1630 1620 0 1620 1624 0 1622 1633 0 1633 1632 0 1632 1623 0 1623 1622 0 1621 1634 0
		 1634 1633 0 1622 1621 0 1617 1613 0 1613 1615 0 1615 1618 0 1618 1617 0 1614 1612 0
		 1612 1616 0 1616 1619 0 1619 1614 0 1632 1631 0 1624 1623 0 1609 1611 0 1611 1617 0
		 1618 1609 0 1616 1610 0 1610 1608 0 1608 1619 0 1626 1621 0 1622 1627 0 1627 1626 0
		 1623 1628 0 1628 1627 0 1624 1629 0 1629 1628 0 1620 1625 0 1625 1629 0 1614 1626 0
		 1627 1612 0 1628 1616 0 1629 1610 0 1625 1608 0 1631 1611 0 1609 1630 0 1632 1617 0
		 1633 1613 0 1634 1615 0 1651 1658 0 1658 1657 0 1657 1647 0 1647 1651 0 1649 1660 0
		 1660 1659 0 1659 1650 0 1650 1649 0 1648 1661 0 1661 1660 0 1649 1648 0 1644 1640 0
		 1640 1642 0 1642 1645 0 1645 1644 0 1641 1639 0 1639 1643 0 1643 1646 0 1646 1641 0
		 1659 1658 0 1651 1650 0 1636 1638 0 1638 1644 0 1645 1636 0 1643 1637 0 1637 1635 0
		 1635 1646 0 1653 1648 0 1649 1654 0 1654 1653 0 1650 1655 0 1655 1654 0 1651 1656 0
		 1656 1655 0 1647 1652 0 1652 1656 0 1641 1653 0 1654 1639 0 1655 1643 0 1656 1637 0
		 1652 1635 0 1658 1638 0 1636 1657 0 1659 1644 0 1660 1640 0 1661 1642 0 1678 1674 0
		 1674 1684 0 1684 1685 0 1685 1678 0 1676 1677 0 1677 1686 0 1686 1687 0 1687 1676 0
		 1675 1676 0 1687 1688 0 1688 1675 0 1671 1672 0 1672 1669 0 1669 1667 0 1667 1671 0
		 1668 1673 0 1673 1670 0 1670 1666 0 1666 1668 0 1677 1678 0 1685 1686 0 1663 1672 0
		 1671 1665 0 1665 1663 0 1673 1662 0 1662 1664 0 1664 1670 0 1680 1681 0 1681 1676 0
		 1675 1680 0 1681 1682 0 1682 1677 0 1682 1683 0 1683 1678 0 1683 1679 0 1679 1674 0
		 1666 1681 0 1680 1668 0 1670 1682 0 1664 1683 0 1662 1679 0 1684 1663 0 1665 1685 0
		 1671 1686 0 1667 1687 0 1669 1688 0 1705 1701 0 1701 1711 0 1711 1712 0 1712 1705 0
		 1703 1704 0 1704 1713 0 1713 1714 0 1714 1703 0 1702 1703 0 1714 1715 0 1715 1702 0
		 1698 1699 0 1699 1696 0 1696 1694 0 1694 1698 0 1695 1700 0 1700 1697 0 1697 1693 0;
	setAttr ".ed[2988:3153]" 1693 1695 0 1704 1705 0 1712 1713 0 1690 1699 0 1698 1692 0
		 1692 1690 0 1700 1689 0 1689 1691 0 1691 1697 0 1707 1708 0 1708 1703 0 1702 1707 0
		 1708 1709 0 1709 1704 0 1709 1710 0 1710 1705 0 1710 1706 0 1706 1701 0 1693 1708 0
		 1707 1695 0 1697 1709 0 1691 1710 0 1689 1706 0 1711 1690 0 1692 1712 0 1698 1713 0
		 1694 1714 0 1696 1715 0 1732 1739 0 1739 1738 0 1738 1728 0 1728 1732 0 1730 1741 0
		 1741 1740 0 1740 1731 0 1731 1730 0 1729 1742 0 1742 1741 0 1730 1729 0 1725 1721 0
		 1721 1723 0 1723 1726 0 1726 1725 0 1722 1720 0 1720 1724 0 1724 1727 0 1727 1722 0
		 1740 1739 0 1732 1731 0 1717 1719 0 1719 1725 0 1726 1717 0 1724 1718 0 1718 1716 0
		 1716 1727 0 1734 1729 0 1730 1735 0 1735 1734 0 1731 1736 0 1736 1735 0 1732 1737 0
		 1737 1736 0 1728 1733 0 1733 1737 0 1722 1734 0 1735 1720 0 1736 1724 0 1737 1718 0
		 1733 1716 0 1739 1719 0 1717 1738 0 1740 1725 0 1741 1721 0 1742 1723 0 1759 1766 0
		 1766 1765 0 1765 1755 0 1755 1759 0 1757 1768 0 1768 1767 0 1767 1758 0 1758 1757 0
		 1756 1769 0 1769 1768 0 1757 1756 0 1752 1748 0 1748 1750 0 1750 1753 0 1753 1752 0
		 1749 1747 0 1747 1751 0 1751 1754 0 1754 1749 0 1767 1766 0 1759 1758 0 1744 1746 0
		 1746 1752 0 1753 1744 0 1751 1745 0 1745 1743 0 1743 1754 0 1761 1756 0 1757 1762 0
		 1762 1761 0 1758 1763 0 1763 1762 0 1759 1764 0 1764 1763 0 1755 1760 0 1760 1764 0
		 1749 1761 0 1762 1747 0 1763 1751 0 1764 1745 0 1760 1743 0 1766 1746 0 1744 1765 0
		 1767 1752 0 1768 1748 0 1769 1750 0 1786 1782 0 1782 1792 0 1792 1793 0 1793 1786 0
		 1784 1785 0 1785 1794 0 1794 1795 0 1795 1784 0 1783 1784 0 1795 1796 0 1796 1783 0
		 1779 1780 0 1780 1777 0 1777 1775 0 1775 1779 0 1776 1781 0 1781 1778 0 1778 1774 0
		 1774 1776 0 1785 1786 0 1793 1794 0 1771 1780 0 1779 1773 0 1773 1771 0 1781 1770 0
		 1770 1772 0 1772 1778 0 1788 1789 0 1789 1784 0 1783 1788 0 1789 1790 0 1790 1785 0
		 1790 1791 0 1791 1786 0 1791 1787 0 1787 1782 0 1774 1789 0 1788 1776 0 1778 1790 0
		 1772 1791 0 1770 1787 0 1792 1771 0 1773 1793 0 1779 1794 0 1775 1795 0 1777 1796 0;
	setAttr ".ed[3154:3319]" 1813 1809 0 1809 1819 0 1819 1820 0 1820 1813 0 1811 1812 0
		 1812 1821 0 1821 1822 0 1822 1811 0 1810 1811 0 1822 1823 0 1823 1810 0 1806 1807 0
		 1807 1804 0 1804 1802 0 1802 1806 0 1803 1808 0 1808 1805 0 1805 1801 0 1801 1803 0
		 1812 1813 0 1820 1821 0 1798 1807 0 1806 1800 0 1800 1798 0 1808 1797 0 1797 1799 0
		 1799 1805 0 1815 1816 0 1816 1811 0 1810 1815 0 1816 1817 0 1817 1812 0 1817 1818 0
		 1818 1813 0 1818 1814 0 1814 1809 0 1801 1816 0 1815 1803 0 1805 1817 0 1799 1818 0
		 1797 1814 0 1819 1798 0 1800 1820 0 1806 1821 0 1802 1822 0 1804 1823 0 1840 1847 0
		 1847 1846 0 1846 1836 0 1836 1840 0 1838 1849 0 1849 1848 0 1848 1839 0 1839 1838 0
		 1837 1850 0 1850 1849 0 1838 1837 0 1833 1829 0 1829 1831 0 1831 1834 0 1834 1833 0
		 1830 1828 0 1828 1832 0 1832 1835 0 1835 1830 0 1848 1847 0 1840 1839 0 1825 1827 0
		 1827 1833 0 1834 1825 0 1832 1826 0 1826 1824 0 1824 1835 0 1842 1837 0 1838 1843 0
		 1843 1842 0 1839 1844 0 1844 1843 0 1840 1845 0 1845 1844 0 1836 1841 0 1841 1845 0
		 1830 1842 0 1843 1828 0 1844 1832 0 1845 1826 0 1841 1824 0 1847 1827 0 1825 1846 0
		 1848 1833 0 1849 1829 0 1850 1831 0 1867 1874 0 1874 1873 0 1873 1863 0 1863 1867 0
		 1865 1876 0 1876 1875 0 1875 1866 0 1866 1865 0 1864 1877 0 1877 1876 0 1865 1864 0
		 1860 1856 0 1856 1858 0 1858 1861 0 1861 1860 0 1857 1855 0 1855 1859 0 1859 1862 0
		 1862 1857 0 1875 1874 0 1867 1866 0 1852 1854 0 1854 1860 0 1861 1852 0 1859 1853 0
		 1853 1851 0 1851 1862 0 1869 1864 0 1865 1870 0 1870 1869 0 1866 1871 0 1871 1870 0
		 1867 1872 0 1872 1871 0 1863 1868 0 1868 1872 0 1857 1869 0 1870 1855 0 1871 1859 0
		 1872 1853 0 1868 1851 0 1874 1854 0 1852 1873 0 1875 1860 0 1876 1856 0 1877 1858 0
		 1894 1890 0 1890 1900 0 1900 1901 0 1901 1894 0 1892 1893 0 1893 1902 0 1902 1903 0
		 1903 1892 0 1891 1892 0 1903 1904 0 1904 1891 0 1887 1888 0 1888 1885 0 1885 1883 0
		 1883 1887 0 1884 1889 0 1889 1886 0 1886 1882 0 1882 1884 0 1893 1894 0 1901 1902 0
		 1879 1888 0 1887 1881 0 1881 1879 0 1889 1878 0 1878 1880 0 1880 1886 0 1896 1897 0;
	setAttr ".ed[3320:3485]" 1897 1892 0 1891 1896 0 1897 1898 0 1898 1893 0 1898 1899 0
		 1899 1894 0 1899 1895 0 1895 1890 0 1882 1897 0 1896 1884 0 1886 1898 0 1880 1899 0
		 1878 1895 0 1900 1879 0 1881 1901 0 1887 1902 0 1883 1903 0 1885 1904 0 1921 1917 0
		 1917 1927 0 1927 1928 0 1928 1921 0 1919 1920 0 1920 1929 0 1929 1930 0 1930 1919 0
		 1918 1919 0 1930 1931 0 1931 1918 0 1914 1915 0 1915 1912 0 1912 1910 0 1910 1914 0
		 1911 1916 0 1916 1913 0 1913 1909 0 1909 1911 0 1920 1921 0 1928 1929 0 1906 1915 0
		 1914 1908 0 1908 1906 0 1916 1905 0 1905 1907 0 1907 1913 0 1923 1924 0 1924 1919 0
		 1918 1923 0 1924 1925 0 1925 1920 0 1925 1926 0 1926 1921 0 1926 1922 0 1922 1917 0
		 1909 1924 0 1923 1911 0 1913 1925 0 1907 1926 0 1905 1922 0 1927 1906 0 1908 1928 0
		 1914 1929 0 1910 1930 0 1912 1931 0 1948 1955 0 1955 1954 0 1954 1944 0 1944 1948 0
		 1946 1957 0 1957 1956 0 1956 1947 0 1947 1946 0 1945 1958 0 1958 1957 0 1946 1945 0
		 1941 1937 0 1937 1939 0 1939 1942 0 1942 1941 0 1938 1936 0 1936 1940 0 1940 1943 0
		 1943 1938 0 1956 1955 0 1948 1947 0 1933 1935 0 1935 1941 0 1942 1933 0 1940 1934 0
		 1934 1932 0 1932 1943 0 1950 1945 0 1946 1951 0 1951 1950 0 1947 1952 0 1952 1951 0
		 1948 1953 0 1953 1952 0 1944 1949 0 1949 1953 0 1938 1950 0 1951 1936 0 1952 1940 0
		 1953 1934 0 1949 1932 0 1955 1935 0 1933 1954 0 1956 1941 0 1957 1937 0 1958 1939 0
		 1975 1982 0 1982 1981 0 1981 1971 0 1971 1975 0 1973 1984 0 1984 1983 0 1983 1974 0
		 1974 1973 0 1972 1985 0 1985 1984 0 1973 1972 0 1968 1964 0 1964 1966 0 1966 1969 0
		 1969 1968 0 1965 1963 0 1963 1967 0 1967 1970 0 1970 1965 0 1983 1982 0 1975 1974 0
		 1960 1962 0 1962 1968 0 1969 1960 0 1967 1961 0 1961 1959 0 1959 1970 0 1977 1972 0
		 1973 1978 0 1978 1977 0 1974 1979 0 1979 1978 0 1975 1980 0 1980 1979 0 1971 1976 0
		 1976 1980 0 1965 1977 0 1978 1963 0 1979 1967 0 1980 1961 0 1976 1959 0 1982 1962 0
		 1960 1981 0 1983 1968 0 1984 1964 0 1985 1966 0 2002 1998 0 1998 2008 0 2008 2009 0
		 2009 2002 0 2000 2001 0 2001 2010 0 2010 2011 0 2011 2000 0 1999 2000 0 2011 2012 0;
	setAttr ".ed[3486:3651]" 2012 1999 0 1995 1996 0 1996 1993 0 1993 1991 0 1991 1995 0
		 1992 1997 0 1997 1994 0 1994 1990 0 1990 1992 0 2001 2002 0 2009 2010 0 1987 1996 0
		 1995 1989 0 1989 1987 0 1997 1986 0 1986 1988 0 1988 1994 0 2004 2005 0 2005 2000 0
		 1999 2004 0 2005 2006 0 2006 2001 0 2006 2007 0 2007 2002 0 2007 2003 0 2003 1998 0
		 1990 2005 0 2004 1992 0 1994 2006 0 1988 2007 0 1986 2003 0 2008 1987 0 1989 2009 0
		 1995 2010 0 1991 2011 0 1993 2012 0 2029 2036 0 2036 2035 0 2035 2025 0 2025 2029 0
		 2027 2038 0 2038 2037 0 2037 2028 0 2028 2027 0 2026 2039 0 2039 2038 0 2027 2026 0
		 2022 2018 0 2018 2020 0 2020 2023 0 2023 2022 0 2019 2017 0 2017 2021 0 2021 2024 0
		 2024 2019 0 2037 2036 0 2029 2028 0 2014 2016 0 2016 2022 0 2023 2014 0 2021 2015 0
		 2015 2013 0 2013 2024 0 2031 2026 0 2027 2032 0 2032 2031 0 2028 2033 0 2033 2032 0
		 2029 2034 0 2034 2033 0 2025 2030 0 2030 2034 0 2019 2031 0 2032 2017 0 2033 2021 0
		 2034 2015 0 2030 2013 0 2036 2016 0 2014 2035 0 2037 2022 0 2038 2018 0 2039 2020 0
		 2040 2041 0 2041 2042 1 2042 2043 1 2043 2040 1 2042 2044 1 2044 2045 1 2045 2043 1
		 2044 2046 1 2046 2047 1 2047 2045 1 2041 2048 0 2048 2049 1 2049 2042 1 2050 2044 1
		 2049 2050 1 2051 2046 1 2050 2051 1 2048 2052 0 2052 2053 1 2053 2049 1 2054 2050 1
		 2053 2054 1 2054 2055 1 2055 2051 1 2052 2056 0 2056 2057 1 2057 2053 1 2058 2054 1
		 2057 2058 1 2059 2055 1 2058 2059 1 2056 2060 0 2060 2061 1 2061 2057 1 2062 2058 1
		 2061 2062 1 2063 2059 1 2062 2063 1 2060 2064 0 2064 2065 1 2065 2061 1 2066 2062 1
		 2065 2066 1 2067 2063 1 2066 2067 1 2068 2040 0 2043 2069 1 2069 2068 1 2045 2070 1
		 2070 2069 1 2047 2071 1 2071 2070 1 2064 2072 0 2072 2073 1 2073 2065 1 2074 2066 1
		 2073 2074 1 2075 2067 1 2074 2075 1 2076 2068 0 2069 2077 1 2077 2076 1 2078 2077 1
		 2070 2078 1 2071 2079 1 2079 2078 1 2072 2080 0 2080 2081 1 2081 2073 1 2082 2074 1
		 2081 2082 1 2083 2075 1 2082 2083 1 2080 2084 0 2084 2085 1 2085 2081 1 2086 2082 1
		 2085 2086 1 2087 2083 1 2086 2087 1 2088 2076 0 2077 2089 1 2089 2088 1 2090 2089 1;
	setAttr ".ed[3652:3817]" 2078 2090 1 2079 2091 1 2091 2090 1 2092 2088 0 2089 2124 1
		 2124 2092 1 2093 2092 0 2124 2125 1 2125 2093 1 2094 2093 0 2125 2126 1 2126 2094 1
		 2095 2094 0 2126 2127 1 2127 2095 1 2096 2095 0 2127 2123 1 2123 2096 1 2097 2096 0
		 2123 2122 1 2122 2097 1 2098 2097 0 2122 2121 1 2121 2098 1 2099 2098 0 2121 2120 1
		 2120 2099 1 2100 2099 0 2120 2119 1 2119 2100 1 2101 2100 0 2119 2118 1 2118 2101 1
		 2102 2101 0 2118 2117 1 2117 2102 1 2103 2102 0 2117 2116 1 2116 2103 1 2104 2103 0
		 2116 2115 1 2115 2104 1 2105 2104 0 2115 2114 1 2114 2105 1 2106 2105 0 2114 2113 1
		 2113 2106 1 2107 2106 0 2113 2112 1 2112 2107 1 2108 2107 0 2112 2111 1 2111 2108 1
		 2109 2108 0 2111 2110 1 2110 2109 1 2084 2109 0 2110 2085 1 2128 2086 1 2110 2128 1
		 2111 2129 1 2129 2128 1 2130 2129 1 2112 2130 1 2131 2130 1 2113 2131 1 2132 2131 1
		 2114 2132 1 2133 2132 1 2115 2133 1 2134 2133 1 2116 2134 1 2135 2134 1 2117 2135 1
		 2118 2136 1 2136 2135 1 2137 2136 1 2119 2137 1 2138 2137 1 2120 2138 1 2139 2138 1
		 2121 2139 1 2140 2139 1 2122 2140 1 2123 2141 1 2141 2140 1 2127 2142 1 2142 2141 1
		 2126 2143 1 2143 2142 1 2125 2144 1 2144 2143 1 2124 2145 1 2145 2144 1 2090 2145 1
		 2128 2146 1 2146 2087 1 2129 2147 1 2147 2146 1 2130 2148 1 2148 2147 1 2149 2148 1
		 2131 2149 1 2150 2149 1 2132 2150 1 2151 2150 1 2133 2151 1 2152 2151 1 2134 2152 1
		 2153 2152 1 2135 2153 1 2154 2153 1 2136 2154 1 2091 2155 1 2155 2145 1 2155 2156 1
		 2156 2144 1 2156 2157 1 2157 2143 1 2157 2158 1 2158 2142 1 2158 2159 1 2159 2141 1
		 2159 2160 1 2160 2140 1 2160 2161 1 2161 2139 1 2161 2162 1 2162 2138 1 2162 2163 1
		 2163 2137 1 2163 2154 1 2046 2164 1 2164 2165 1 2165 2047 1 2051 2166 1 2166 2164 1
		 2055 2167 1 2167 2166 1 2059 2168 1 2168 2167 1 2063 2169 1 2169 2168 1 2067 2170 1
		 2170 2169 1 2165 2171 1 2171 2071 1 2075 2172 1 2172 2170 1 2171 2173 1 2173 2079 1
		 2083 2174 1 2174 2172 1 2087 2175 1 2175 2174 1 2173 2176 1 2176 2091 1 2146 2177 1
		 2177 2175 1 2147 2178 1 2178 2177 1 2148 2179 1 2179 2178 1 2149 2180 1 2180 2179 1;
	setAttr ".ed[3818:3983]" 2150 2181 1 2181 2180 1 2151 2182 1 2182 2181 1 2152 2183 1
		 2183 2182 1 2153 2184 1 2184 2183 1 2154 2185 1 2185 2184 1 2176 2186 1 2186 2155 1
		 2186 2187 1 2187 2156 1 2187 2188 1 2188 2157 1 2188 2189 1 2189 2158 1 2189 2190 1
		 2190 2159 1 2190 2191 1 2191 2160 1 2191 2192 1 2192 2161 1 2192 2193 1 2193 2162 1
		 2193 2194 1 2194 2163 1 2194 2185 1 2164 2195 1 2195 2196 1 2196 2165 1 2166 2197 1
		 2197 2195 1 2167 2198 1 2198 2197 1 2168 2199 1 2199 2198 1 2169 2200 1 2200 2199 1
		 2170 2201 1 2201 2200 1 2196 2202 1 2202 2171 1 2172 2203 1 2203 2201 1 2202 2204 1
		 2204 2173 1 2174 2205 1 2205 2203 1 2175 2206 1 2206 2205 1 2204 2207 1 2207 2176 1
		 2177 2208 1 2208 2206 1 2178 2209 1 2209 2208 1 2179 2210 1 2210 2209 1 2180 2211 1
		 2211 2210 1 2181 2212 1 2212 2211 1 2182 2213 1 2213 2212 1 2183 2214 1 2214 2213 1
		 2184 2215 1 2215 2214 1 2185 2216 1 2216 2215 1 2207 2217 1 2217 2186 1 2217 2218 1
		 2218 2187 1 2218 2219 1 2219 2188 1 2219 2220 1 2220 2189 1 2220 2221 1 2221 2190 1
		 2221 2222 1 2222 2191 1 2222 2223 1 2223 2192 1 2223 2224 1 2224 2193 1 2224 2225 1
		 2225 2194 1 2225 2216 1 2195 2226 1 2226 2227 1 2227 2196 1 2197 2228 1 2228 2226 1
		 2198 2229 1 2229 2228 1 2199 2230 1 2230 2229 1 2200 2231 1 2231 2230 1 2201 2232 1
		 2232 2231 1 2227 2233 1 2233 2202 1 2203 2234 1 2234 2232 1 2233 2235 1 2235 2204 1
		 2205 2236 1 2236 2234 1 2206 2237 1 2237 2236 1 2235 2238 1 2238 2207 1 2208 2239 1
		 2239 2237 1 2209 2240 1 2240 2239 1 2210 2241 1 2241 2240 1 2211 2242 1 2242 2241 1
		 2212 2243 1 2243 2242 1 2213 2244 1 2244 2243 1 2214 2245 1 2245 2244 1 2215 2246 1
		 2246 2245 1 2216 2247 1 2247 2246 1 2238 2248 1 2248 2217 1 2248 2249 1 2249 2218 1
		 2249 2250 1 2250 2219 1 2250 2251 1 2251 2220 1 2251 2252 1 2252 2221 1 2252 2253 1
		 2253 2222 1 2253 2254 1 2254 2223 1 2254 2255 1 2255 2224 1 2255 2256 1 2256 2225 1
		 2256 2247 1 2237 2263 1 2263 2264 1 2264 2236 1 2260 2259 1 2259 2258 1 2258 2257 1
		 2257 2260 1 2260 2254 1 2253 2259 1 2264 2265 1 2265 2234 1 2262 2261 1 2261 2258 1;
	setAttr ".ed[3984:4149]" 2259 2262 1 2252 2262 1 2263 2257 1 2258 2264 1 2261 2265 1
		 2266 2255 1 2260 2266 1 2267 2266 1 2257 2267 1 2268 2267 1 2263 2268 1 2239 2268 1
		 2269 2256 1 2266 2269 1 2269 2270 1 2270 2247 1 2271 2246 1 2270 2271 1 2271 2272 1
		 2272 2245 1 2272 2273 1 2273 2244 1 2274 2243 1 2273 2274 1 2275 2242 1 2274 2275 1
		 2275 2276 1 2276 2241 1 2276 2277 1 2277 2240 1 2277 2268 1 2278 2269 1 2267 2278 1
		 2279 2270 1 2278 2279 1 2279 2280 1 2280 2271 1 2277 2278 1 2276 2279 1 2275 2280 1
		 2272 2275 1 2281 2232 1 2265 2281 1 2282 2281 1 2261 2282 1 2283 2282 1 2262 2283 1
		 2251 2283 1 2250 2284 1 2284 2283 1 2249 2285 1 2285 2284 1 2248 2286 1 2286 2285 1
		 2238 2287 1 2287 2286 1 2235 2288 1 2288 2287 1 2233 2289 1 2289 2288 1 2227 2290 1
		 2290 2289 1 2226 2291 1 2291 2290 1 2228 2292 1 2292 2291 1 2229 2293 1 2293 2292 1
		 2230 2294 1 2294 2293 1 2231 2295 1 2295 2294 1 2281 2295 1 2284 2296 1 2296 2282 1
		 2285 2297 1 2297 2296 1 2286 2298 1 2298 2297 1 2296 2295 1 2297 2294 1 2298 2293 1
		 2288 2298 1 2298 2291 1 2298 2289 1 2315 2311 0 2311 2321 0 2321 2322 0 2322 2315 0
		 2313 2314 0 2314 2323 0 2323 2324 0 2324 2313 0 2312 2313 0 2324 2325 0 2325 2312 0
		 2308 2309 0 2309 2306 0 2306 2304 0 2304 2308 0 2305 2310 0 2310 2307 0 2307 2303 0
		 2303 2305 0 2314 2315 0 2322 2323 0 2300 2309 0 2308 2302 0 2302 2300 0 2310 2299 0
		 2299 2301 0 2301 2307 0 2317 2318 0 2318 2313 0 2312 2317 0 2318 2319 0 2319 2314 0
		 2319 2320 0 2320 2315 0 2320 2316 0 2316 2311 0 2303 2318 0 2317 2305 0 2307 2319 0
		 2301 2320 0 2299 2316 0 2321 2300 0 2302 2322 0 2308 2323 0 2304 2324 0 2306 2325 0
		 2342 2338 0 2338 2348 0 2348 2349 0 2349 2342 0 2340 2341 0 2341 2350 0 2350 2351 0
		 2351 2340 0 2339 2340 0 2351 2352 0 2352 2339 0 2335 2336 0 2336 2333 0 2333 2331 0
		 2331 2335 0 2332 2337 0 2337 2334 0 2334 2330 0 2330 2332 0 2341 2342 0 2349 2350 0
		 2327 2336 0 2335 2329 0 2329 2327 0 2337 2326 0 2326 2328 0 2328 2334 0 2344 2345 0
		 2345 2340 0 2339 2344 0 2345 2346 0 2346 2341 0 2346 2347 0 2347 2342 0 2347 2343 0;
	setAttr ".ed[4150:4160]" 2343 2338 0 2330 2345 0 2344 2332 0 2334 2346 0 2328 2347 0
		 2326 2343 0 2348 2327 0 2329 2349 0 2335 2350 0 2331 2351 0 2333 2352 0;
	setAttr -s 6193 ".n";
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
	setAttr ".n[2324:2489]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[2490:2655]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[2656:2821]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[2822:2987]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[2988:3153]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[3154:3319]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[3320:3485]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[3486:3651]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[3652:3817]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[3818:3983]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[3984:4149]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[4150:4315]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[4316:4481]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[4482:4647]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[4648:4813]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[4814:4979]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[4980:5145]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[5146:5311]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[5312:5477]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[5478:5643]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[5644:5809]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[5810:5975]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[5976:6141]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr ".n[6142:6192]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20;
	setAttr -s 1875 -ch 7499 ".fc";
	setAttr ".fc[0:499]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 3
		f 4 4 5 6 -3
		mu 0 4 2 4 5 3
		f 4 7 8 9 -6
		mu 0 4 4 6 7 5
		f 4 10 11 12 -9
		mu 0 4 6 8 9 7
		f 4 13 14 15 -12
		mu 0 4 8 10 11 9
		f 4 16 17 18 -15
		mu 0 4 10 12 13 11
		f 4 19 20 -1 21
		mu 0 4 14 15 1 0
		f 4 22 23 -20 24
		mu 0 4 16 17 15 14
		f 4 25 26 -23 27
		mu 0 4 18 19 17 16
		f 4 28 29 -26 30
		mu 0 4 20 21 19 18
		f 4 31 32 -29 33
		mu 0 4 22 23 21 20
		f 4 34 35 -32 36
		mu 0 4 24 25 23 22
		f 4 37 38 -35 39
		mu 0 4 26 27 25 24
		f 4 40 41 -38 42
		mu 0 4 28 29 27 26
		f 4 43 44 -41 45
		mu 0 4 30 31 29 28
		f 4 46 47 -44 48
		mu 0 4 32 33 31 30
		f 4 49 50 -47 51
		mu 0 4 34 35 33 32
		f 4 52 53 -50 54
		mu 0 4 36 37 35 34
		f 4 55 56 -53 57
		mu 0 4 38 39 37 36
		f 4 58 59 -56 60
		mu 0 4 40 41 39 38
		f 4 61 62 -59 63
		mu 0 4 42 43 41 40
		f 4 64 65 -62 66
		mu 0 4 44 45 43 42
		f 4 67 68 -65 69
		mu 0 4 46 47 45 44
		f 4 70 71 -68 72
		mu 0 4 48 49 47 46
		f 4 73 74 -71 75
		mu 0 4 50 51 49 48
		f 4 76 77 -74 78
		mu 0 4 52 53 51 50
		f 4 79 80 -77 81
		mu 0 4 54 55 53 52
		f 4 82 83 -80 84
		mu 0 4 56 57 58 59
		f 4 85 86 -83 87
		mu 0 4 60 61 57 56
		f 4 88 89 -86 90
		mu 0 4 62 63 61 60
		f 4 91 92 -89 93
		mu 0 4 64 65 63 62
		f 4 94 95 -92 96
		mu 0 4 66 67 65 64
		f 4 97 98 -95 99
		mu 0 4 68 69 67 66
		f 4 100 101 -98 102
		mu 0 4 70 71 69 68
		f 4 103 104 -101 105
		mu 0 4 72 73 71 70
		f 4 106 107 -104 108
		mu 0 4 74 75 73 72
		f 4 109 110 -107 111
		mu 0 4 76 77 75 74
		f 4 112 113 -110 114
		mu 0 4 78 79 77 76
		f 4 115 -113 116 -18
		mu 0 4 12 79 78 13
		f 4 117 118 119 120
		mu 0 4 80 81 82 83
		f 4 121 -121 122 123
		mu 0 4 84 80 83 85
		f 4 124 -124 125 126
		mu 0 4 86 84 85 87
		f 4 127 -127 128 129
		mu 0 4 88 86 87 89
		f 4 130 -130 131 132
		mu 0 4 90 88 89 91
		f 4 133 -133 134 135
		mu 0 4 92 90 91 93
		f 4 136 -136 137 138
		mu 0 4 94 92 93 95
		f 4 139 -139 140 141
		mu 0 4 96 94 95 97
		f 4 142 -142 143 144
		mu 0 4 98 96 97 99
		f 4 145 -145 146 147
		mu 0 4 100 98 99 101
		f 4 148 -148 149 150
		mu 0 4 102 100 101 103
		f 4 151 -151 152 153
		mu 0 4 104 102 103 105
		f 4 154 -154 155 156
		mu 0 4 106 104 105 107
		f 4 157 -157 158 159
		mu 0 4 108 106 107 109
		f 4 160 -160 161 162
		mu 0 4 110 108 109 111
		f 4 163 -163 164 165
		mu 0 4 112 110 111 113
		f 4 166 -166 167 168
		mu 0 4 114 112 113 115
		f 4 169 -169 170 171
		mu 0 4 116 114 115 117
		f 4 172 -172 173 174
		mu 0 4 118 116 117 119
		f 4 175 -175 176 177
		mu 0 4 120 118 119 121
		f 4 178 -178 179 180
		mu 0 4 122 120 121 123
		f 4 181 -181 182 183
		mu 0 4 124 122 123 125
		f 4 184 -184 185 186
		mu 0 4 126 124 125 127
		f 4 187 -187 188 189
		mu 0 4 128 126 127 129
		f 4 190 -190 191 192
		mu 0 4 130 128 129 131
		f 4 193 -193 194 195
		mu 0 4 132 130 131 133
		f 4 196 -196 197 198
		mu 0 4 134 132 133 135
		f 4 199 -199 200 201
		mu 0 4 136 134 135 137
		f 4 202 -202 203 204
		mu 0 4 138 136 137 139
		f 4 205 -205 206 207
		mu 0 4 140 138 139 141
		f 4 208 -208 209 210
		mu 0 4 142 140 141 143
		f 4 211 -211 212 213
		mu 0 4 144 142 143 145
		f 4 214 -214 215 216
		mu 0 4 146 144 145 147
		f 4 217 -217 218 219
		mu 0 4 148 146 147 149
		f 4 220 -220 221 222
		mu 0 4 150 148 149 151
		f 4 223 -223 224 225
		mu 0 4 152 150 151 153
		f 4 226 -226 227 228
		mu 0 4 154 155 156 157
		f 4 229 -229 230 231
		mu 0 4 158 154 157 159
		f 4 232 -232 233 -119
		mu 0 4 81 158 159 82
		f 4 234 235 236 237
		mu 0 4 160 161 162 163
		f 4 238 239 240 -236
		mu 0 4 161 164 165 162
		f 4 241 -238 242 243
		mu 0 4 166 160 163 167
		f 4 244 -244 245 246
		mu 0 4 168 169 170 171
		f 4 247 248 249 -240
		mu 0 4 164 172 173 165
		f 4 250 251 252 -249
		mu 0 4 172 174 175 173
		f 4 253 254 255 -252
		mu 0 4 174 176 177 175
		f 4 256 257 258 -255
		mu 0 4 176 178 179 177
		f 4 259 260 261 -258
		mu 0 4 178 180 181 179
		f 4 262 263 264 -261
		mu 0 4 180 182 183 181
		f 4 265 266 267 -264
		mu 0 4 182 184 185 183
		f 4 268 269 270 -267
		mu 0 4 184 186 187 185
		f 4 271 272 273 -270
		mu 0 4 186 188 189 187
		f 4 274 275 276 -273
		mu 0 4 188 190 191 189
		f 4 277 278 279 -276
		mu 0 4 190 192 193 191
		f 4 280 281 282 -279
		mu 0 4 192 194 195 193
		f 4 283 284 285 -282
		mu 0 4 194 196 197 195
		f 4 286 287 288 -285
		mu 0 4 196 198 199 197
		f 4 289 290 291 -288
		mu 0 4 198 200 201 199
		f 4 292 293 294 -291
		mu 0 4 200 202 203 201
		f 4 295 296 297 -294
		mu 0 4 202 204 205 203
		f 4 298 299 300 -297
		mu 0 4 204 206 207 205
		f 4 301 302 303 -300
		mu 0 4 206 208 209 207
		f 4 304 305 306 -303
		mu 0 4 208 210 211 209
		f 4 307 308 309 -306
		mu 0 4 210 212 213 211
		f 4 310 311 312 -309
		mu 0 4 212 214 215 213
		f 4 313 314 315 -312
		mu 0 4 214 216 217 215
		f 4 316 317 318 -315
		mu 0 4 216 218 219 217
		f 4 319 320 321 -318
		mu 0 4 218 220 221 219
		f 4 322 323 324 -321
		mu 0 4 220 222 223 221
		f 4 325 326 327 -324
		mu 0 4 222 224 225 223
		f 4 328 329 330 -327
		mu 0 4 224 226 227 225
		f 4 331 332 333 -330
		mu 0 4 226 228 229 227
		f 4 334 335 336 -333
		mu 0 4 228 230 231 229
		f 4 337 338 339 -336
		mu 0 4 230 232 233 231
		f 4 340 341 342 -339
		mu 0 4 232 234 235 233
		f 4 343 344 345 -342
		mu 0 4 234 236 237 235
		f 4 346 347 348 -345
		mu 0 4 236 238 239 237
		f 4 349 -247 350 -348
		mu 0 4 238 168 171 239
		f 4 -215 351 -344 352
		mu 0 4 240 241 242 243
		f 4 -212 -353 -341 353
		mu 0 4 244 240 243 245
		f 4 -209 -354 -338 354
		mu 0 4 246 244 245 247
		f 4 -206 -355 -335 355
		mu 0 4 248 246 247 249
		f 4 -203 -356 -332 356
		mu 0 4 250 248 249 251
		f 4 -200 -357 -329 357
		mu 0 4 252 250 251 253
		f 4 -197 -358 -326 358
		mu 0 4 254 252 253 255
		f 4 -194 -359 -323 359
		mu 0 4 256 254 255 257
		f 4 -191 -360 -320 360
		mu 0 4 258 256 257 259
		f 4 -188 -361 -317 361
		mu 0 4 260 258 259 261
		f 4 -185 -362 -314 362
		mu 0 4 262 260 261 263
		f 4 -182 -363 -311 363
		mu 0 4 264 262 263 265
		f 4 -179 -364 -308 364
		mu 0 4 266 264 265 267
		f 4 -176 -365 -305 365
		mu 0 4 268 266 267 269
		f 4 -173 -366 -302 366
		mu 0 4 270 268 269 271
		f 4 -170 -367 -299 367
		mu 0 4 272 270 271 273
		f 4 -167 -368 -296 368
		mu 0 4 274 272 273 275
		f 4 -164 -369 -293 369
		mu 0 4 276 274 275 277
		f 4 -161 -370 -290 370
		mu 0 4 278 276 277 279
		f 4 -158 -371 -287 371
		mu 0 4 280 278 279 281
		f 4 -155 -372 -284 372
		mu 0 4 282 280 281 283
		f 4 -152 -373 -281 373
		mu 0 4 284 282 283 285
		f 4 -149 -374 -278 374
		mu 0 4 286 284 285 287
		f 4 -146 -375 -275 375
		mu 0 4 288 286 287 289
		f 4 -143 -376 -272 376
		mu 0 4 290 288 289 291
		f 4 -140 -377 -269 377
		mu 0 4 292 290 291 293
		f 4 -137 -378 -266 378
		mu 0 4 294 292 293 295
		f 4 -134 -379 -263 379
		mu 0 4 296 294 295 297
		f 4 -131 -380 -260 380
		mu 0 4 298 296 297 299
		f 4 -128 -381 -257 381
		mu 0 4 300 298 299 301
		f 4 -125 -382 -254 382
		mu 0 4 302 300 301 303
		f 4 -122 -383 -251 383
		mu 0 4 304 302 303 305
		f 4 -118 -384 -248 384
		mu 0 4 306 304 305 307
		f 4 -233 -385 -239 385
		mu 0 4 308 306 307 309
		f 4 -230 -386 -235 386
		mu 0 4 310 308 309 311
		f 4 -227 -387 -242 387
		mu 0 4 312 310 311 313
		f 4 -224 -388 -245 388
		mu 0 4 314 315 316 317
		f 4 -221 -389 -350 389
		mu 0 4 318 314 317 319
		f 4 -218 -390 -347 -352
		mu 0 4 241 318 319 242
		f 4 390 391 -22 392
		mu 0 4 320 321 322 323
		f 4 -25 -392 393 394
		mu 0 4 324 322 321 325
		f 4 -28 -395 395 396
		mu 0 4 326 324 325 327
		f 4 -31 -397 397 398
		mu 0 4 328 326 327 329
		f 4 399 400 -34 -399
		mu 0 4 329 330 331 328
		f 4 401 402 -37 -401
		mu 0 4 330 332 333 331
		f 4 403 404 -40 -403
		mu 0 4 332 334 335 333
		f 4 405 406 -43 -405
		mu 0 4 334 336 337 335
		f 4 -46 -407 407 408
		mu 0 4 338 339 340 341
		f 4 -49 -409 409 410
		mu 0 4 342 338 341 343
		f 4 411 412 -52 -411
		mu 0 4 343 344 345 342
		f 4 413 414 -55 -413
		mu 0 4 344 346 347 345
		f 4 415 416 -58 -415
		mu 0 4 346 348 349 347
		f 4 -61 -417 417 418
		mu 0 4 350 349 348 351
		f 4 -64 -419 419 420
		mu 0 4 352 350 351 353
		f 4 -67 -421 421 422
		mu 0 4 354 352 353 355
		f 4 -70 -423 423 424
		mu 0 4 356 354 355 357
		f 4 -73 -425 425 426
		mu 0 4 358 356 357 359
		f 4 -76 -427 427 428
		mu 0 4 360 358 359 361
		f 4 429 430 -79 -429
		mu 0 4 361 362 363 360
		f 4 431 432 -82 -431
		mu 0 4 362 364 365 363
		f 4 -85 -433 433 434
		mu 0 4 366 365 364 367
		f 4 -88 -435 435 436
		mu 0 4 368 366 367 369
		f 4 -91 -437 437 438
		mu 0 4 370 368 369 371
		f 4 439 440 -94 -439
		mu 0 4 371 372 373 370
		f 4 441 442 -97 -441
		mu 0 4 372 374 375 373
		f 4 443 444 -100 -443
		mu 0 4 374 376 377 375
		f 4 445 446 -103 -445
		mu 0 4 376 378 379 377
		f 4 -106 -447 447 448
		mu 0 4 380 379 378 381
		f 4 449 450 -109 -449
		mu 0 4 381 382 383 380
		f 4 -112 -451 451 452
		mu 0 4 384 383 382 385
		f 4 -115 -453 453 454
		mu 0 4 386 384 385 387
		f 4 -117 -455 455 456
		mu 0 4 388 386 387 389
		f 4 -19 -457 457 458
		mu 0 4 390 388 389 391
		f 4 -16 -459 459 460
		mu 0 4 392 390 391 393
		f 4 -13 -461 461 462
		mu 0 4 394 392 393 395
		f 4 -10 -463 463 464
		mu 0 4 396 394 395 397
		f 4 -7 -465 465 466
		mu 0 4 398 396 397 399
		f 4 467 -393 -4 -467
		mu 0 4 399 320 323 398
		f 4 468 469 -5 470
		mu 0 4 400 401 402 403
		f 4 471 472 -8 -470
		mu 0 4 401 404 405 402
		f 4 473 474 -11 -473
		mu 0 4 404 406 407 405
		f 4 475 476 -14 -475
		mu 0 4 406 408 409 407
		f 4 477 478 -17 -477
		mu 0 4 408 410 411 409
		f 4 479 480 -116 -479
		mu 0 4 410 412 413 411
		f 4 481 482 -114 -481
		mu 0 4 412 414 415 413
		f 4 483 484 -111 -483
		mu 0 4 414 416 417 415
		f 4 -108 -485 485 486
		mu 0 4 418 417 416 419
		f 4 487 488 -105 -487
		mu 0 4 419 420 421 418
		f 4 -102 -489 489 490
		mu 0 4 422 421 420 423
		f 4 -99 -491 491 492
		mu 0 4 424 422 423 425
		f 4 -96 -493 493 494
		mu 0 4 426 424 425 427
		f 4 -93 -495 495 496
		mu 0 4 428 426 427 429
		f 4 497 498 -90 -497
		mu 0 4 429 430 431 428
		f 4 499 500 -87 -499
		mu 0 4 430 432 433 431
		f 4 501 502 -84 -501
		mu 0 4 432 434 435 433
		f 4 -81 -503 503 504
		mu 0 4 436 437 438 439
		f 4 -78 -505 505 506
		mu 0 4 440 436 439 441
		f 4 507 508 -75 -507
		mu 0 4 441 442 443 440
		f 4 509 510 -72 -509
		mu 0 4 442 444 445 443
		f 4 511 512 -69 -511
		mu 0 4 444 446 447 445
		f 4 513 514 -66 -513
		mu 0 4 446 448 449 447
		f 4 515 516 -63 -515
		mu 0 4 448 450 451 449
		f 4 517 518 -60 -517
		mu 0 4 450 452 453 451
		f 4 -57 -519 519 520
		mu 0 4 454 453 452 455
		f 4 -54 -521 521 522
		mu 0 4 456 454 455 457
		f 4 -51 -523 523 524
		mu 0 4 458 456 457 459
		f 4 525 526 -48 -525
		mu 0 4 459 460 461 458
		f 4 527 528 -45 -527
		mu 0 4 460 462 463 461
		f 4 -42 -529 529 530
		mu 0 4 464 463 462 465
		f 4 -39 -531 531 532
		mu 0 4 466 464 465 467
		f 4 -36 -533 533 534
		mu 0 4 468 466 467 469
		f 4 -33 -535 535 536
		mu 0 4 470 468 469 471
		f 4 537 538 -30 -537
		mu 0 4 471 472 473 470
		f 4 539 540 -27 -539
		mu 0 4 472 474 475 473
		f 4 541 542 -24 -541
		mu 0 4 474 476 477 475
		f 4 -21 -543 543 544
		mu 0 4 478 477 476 479
		f 4 -2 -545 545 -471
		mu 0 4 403 478 479 400
		f 4 546 -391 547 -171
		mu 0 4 480 481 482 483
		f 4 -394 -547 -168 548
		mu 0 4 484 481 480 485
		f 4 -396 -549 -165 549
		mu 0 4 486 484 485 487
		f 4 -398 -550 -162 550
		mu 0 4 488 486 487 489
		f 4 551 -400 -551 -159
		mu 0 4 490 491 488 489
		f 4 552 -402 -552 -156
		mu 0 4 492 493 491 490
		f 4 553 -404 -553 -153
		mu 0 4 494 495 493 492
		f 4 554 -406 -554 -150
		mu 0 4 496 497 495 494
		f 4 -408 -555 -147 555
		mu 0 4 498 497 496 499
		f 4 -410 -556 -144 556
		mu 0 4 500 498 499 501
		f 4 557 -412 -557 -141
		mu 0 4 502 503 500 501
		f 4 558 -414 -558 -138
		mu 0 4 504 505 503 502
		f 4 559 -416 -559 -135
		mu 0 4 506 507 505 504
		f 4 -418 -560 -132 560
		mu 0 4 508 507 506 509
		f 4 -420 -561 -129 561
		mu 0 4 510 508 509 511
		f 4 -422 -562 -126 562
		mu 0 4 512 510 511 513
		f 4 -424 -563 -123 563
		mu 0 4 514 512 513 515
		f 4 -426 -564 -120 564
		mu 0 4 516 514 515 517
		f 4 -428 -565 -234 565
		mu 0 4 518 516 517 519
		f 4 566 -430 -566 -231
		mu 0 4 520 521 518 519
		f 4 567 -432 -567 -228
		mu 0 4 522 523 521 520
		f 4 -434 -568 -225 568
		mu 0 4 524 523 522 525
		f 4 -436 -569 -222 569
		mu 0 4 526 524 525 527
		f 4 -438 -570 -219 570
		mu 0 4 528 526 527 529
		f 4 571 -440 -571 -216
		mu 0 4 530 531 528 529
		f 4 572 -442 -572 -213
		mu 0 4 532 533 531 530
		f 4 573 -444 -573 -210
		mu 0 4 534 535 533 532
		f 4 574 -446 -574 -207
		mu 0 4 536 537 535 534
		f 4 -448 -575 -204 575
		mu 0 4 538 537 536 539
		f 4 576 -450 -576 -201
		mu 0 4 540 541 538 539
		f 4 -452 -577 -198 577
		mu 0 4 542 541 540 543
		f 4 -454 -578 -195 578
		mu 0 4 544 542 543 545
		f 4 -456 -579 -192 579
		mu 0 4 546 547 548 549
		f 4 -458 -580 -189 580
		mu 0 4 550 546 549 551
		f 4 -460 -581 -186 581
		mu 0 4 552 550 551 553
		f 4 -462 -582 -183 582
		mu 0 4 554 552 553 555
		f 4 -464 -583 -180 583
		mu 0 4 556 554 555 557
		f 4 -466 -584 -177 584
		mu 0 4 558 556 557 559
		f 4 -174 -548 -468 -585
		mu 0 4 559 483 482 558
		f 4 585 -469 586 -307
		mu 0 4 560 561 562 563
		f 4 587 -472 -586 -310
		mu 0 4 564 565 561 560
		f 4 588 -474 -588 -313
		mu 0 4 566 567 565 564
		f 4 589 -476 -589 -316
		mu 0 4 568 569 567 566
		f 4 590 -478 -590 -319
		mu 0 4 570 571 569 568
		f 4 591 -480 -591 -322
		mu 0 4 572 573 571 570
		f 4 592 -482 -592 -325
		mu 0 4 574 575 573 572
		f 4 593 -484 -593 -328
		mu 0 4 576 577 578 579
		f 4 -486 -594 -331 594
		mu 0 4 580 577 576 581
		f 4 595 -488 -595 -334
		mu 0 4 582 583 580 581
		f 4 -490 -596 -337 596
		mu 0 4 584 583 582 585
		f 4 -492 -597 -340 597
		mu 0 4 586 584 585 587
		f 4 -494 -598 -343 598
		mu 0 4 588 586 587 589
		f 4 -496 -599 -346 599
		mu 0 4 590 588 589 591
		f 4 600 -498 -600 -349
		mu 0 4 592 593 590 591
		f 4 601 -500 -601 -351
		mu 0 4 594 595 593 592
		f 4 602 -502 -602 -246
		mu 0 4 596 597 595 594
		f 4 -504 -603 -243 603
		mu 0 4 598 597 596 599
		f 4 -506 -604 -237 604
		mu 0 4 600 598 599 601
		f 4 605 -508 -605 -241
		mu 0 4 602 603 600 601
		f 4 606 -510 -606 -250
		mu 0 4 604 605 603 602
		f 4 607 -512 -607 -253
		mu 0 4 606 607 605 604
		f 4 608 -514 -608 -256
		mu 0 4 608 609 607 606
		f 4 609 -516 -609 -259
		mu 0 4 610 611 609 608
		f 4 610 -518 -610 -262
		mu 0 4 612 613 611 610
		f 4 -520 -611 -265 611
		mu 0 4 614 613 612 615
		f 4 -522 -612 -268 612
		mu 0 4 616 614 615 617
		f 4 -524 -613 -271 613
		mu 0 4 618 616 617 619
		f 4 614 -526 -614 -274
		mu 0 4 620 621 618 619
		f 4 615 -528 -615 -277
		mu 0 4 622 623 621 620
		f 4 -530 -616 -280 616
		mu 0 4 624 623 622 625
		f 4 -532 -617 -283 617
		mu 0 4 626 624 625 627
		f 4 -534 -618 -286 618
		mu 0 4 628 626 627 629
		f 4 -536 -619 -289 619
		mu 0 4 630 628 629 631
		f 4 620 -538 -620 -292
		mu 0 4 632 633 630 631
		f 4 621 -540 -621 -295
		mu 0 4 634 635 633 632
		f 4 622 -542 -622 -298
		mu 0 4 636 637 635 634
		f 4 -544 -623 -301 623
		mu 0 4 638 637 636 639
		f 4 -546 -624 -304 -587
		mu 0 4 562 638 639 563
		f 4 624 625 626 627
		mu 0 4 640 641 642 643
		f 4 628 629 630 631
		mu 0 4 644 645 646 647
		f 4 632 -632 633 634
		mu 0 4 648 644 647 649
		f 4 635 636 637 638
		mu 0 4 650 651 652 653
		f 4 639 640 641 642
		mu 0 4 654 655 656 657
		f 4 643 -628 644 -630
		mu 0 4 658 640 643 659
		f 4 645 -636 646 647
		mu 0 4 660 661 662 663
		f 4 -641 648 649 650
		mu 0 4 664 665 666 667
		f 4 651 652 -633 653
		mu 0 4 668 669 644 648
		f 4 654 655 -629 -653
		mu 0 4 669 670 645 644
		f 4 656 657 -644 -656
		mu 0 4 671 672 640 658
		f 4 658 659 -625 -658
		mu 0 4 672 673 641 640
		f 4 660 -652 661 -643
		mu 0 4 657 669 668 654
		f 4 662 -655 -661 -642
		mu 0 4 656 670 669 657
		f 4 663 -657 -663 -651
		mu 0 4 667 672 671 664
		f 4 664 -659 -664 -650
		mu 0 4 666 673 672 667
		f 4 -627 665 -648 666
		mu 0 4 643 642 660 663
		f 4 -645 -667 -647 667
		mu 0 4 659 643 663 662
		f 4 -631 -668 -639 668
		mu 0 4 647 646 650 653
		f 4 -634 -669 -638 669
		mu 0 4 649 647 653 652
		f 4 670 671 672 673
		mu 0 4 674 675 676 677
		f 4 674 675 676 677
		mu 0 4 678 679 680 681
		f 4 678 -678 679 680
		mu 0 4 682 678 681 683
		f 4 681 682 683 684
		mu 0 4 684 685 686 687
		f 4 685 686 687 688
		mu 0 4 688 689 690 691
		f 4 689 -674 690 -676
		mu 0 4 692 674 677 693
		f 4 691 -682 692 693
		mu 0 4 694 695 696 697
		f 4 -687 694 695 696
		mu 0 4 698 699 700 701
		f 4 697 698 -679 699
		mu 0 4 702 703 678 682
		f 4 700 701 -675 -699
		mu 0 4 703 704 679 678
		f 4 702 703 -690 -702
		mu 0 4 705 706 674 692
		f 4 704 705 -671 -704
		mu 0 4 706 707 675 674
		f 4 706 -698 707 -689
		mu 0 4 691 703 702 688
		f 4 708 -701 -707 -688
		mu 0 4 690 704 703 691
		f 4 709 -703 -709 -697
		mu 0 4 701 706 705 698
		f 4 710 -705 -710 -696
		mu 0 4 700 707 706 701
		f 4 -673 711 -694 712
		mu 0 4 677 676 694 697
		f 4 -691 -713 -693 713
		mu 0 4 693 677 697 696
		f 4 -677 -714 -685 714
		mu 0 4 681 680 684 687
		f 4 -680 -715 -684 715
		mu 0 4 683 681 687 686
		f 4 716 717 718 719
		mu 0 4 708 709 710 711
		f 4 720 721 722 723
		mu 0 4 712 713 714 715
		f 4 724 725 -721 726
		mu 0 4 716 717 713 712
		f 4 727 728 729 730
		mu 0 4 718 719 720 721
		f 4 731 732 733 734
		mu 0 4 722 723 724 725
		f 4 -723 735 -717 736
		mu 0 4 726 727 709 708
		f 4 737 738 -731 739
		mu 0 4 728 729 730 731
		f 4 740 741 742 -734
		mu 0 4 732 733 734 735
		f 4 743 -727 744 745
		mu 0 4 736 716 712 737
		f 4 -745 -724 746 747
		mu 0 4 737 712 715 738
		f 4 -747 -737 748 749
		mu 0 4 739 726 708 740
		f 4 -749 -720 750 751
		mu 0 4 740 708 711 741
		f 4 -732 752 -746 753
		mu 0 4 723 722 736 737
		f 4 -733 -754 -748 754
		mu 0 4 724 723 737 738
		f 4 -741 -755 -750 755
		mu 0 4 733 732 739 740
		f 4 -742 -756 -752 756
		mu 0 4 734 733 740 741
		f 4 757 -738 758 -718
		mu 0 4 709 729 728 710
		f 4 759 -739 -758 -736
		mu 0 4 727 730 729 709
		f 4 760 -728 -760 -722
		mu 0 4 713 719 718 714
		f 4 761 -729 -761 -726
		mu 0 4 717 720 719 713
		f 4 762 763 764 765
		mu 0 4 742 743 744 745
		f 4 766 767 768 769
		mu 0 4 746 747 748 749
		f 4 770 -770 771 772
		mu 0 4 750 746 749 751
		f 4 773 774 775 776
		mu 0 4 752 753 754 755
		f 4 777 778 779 780
		mu 0 4 756 757 758 759
		f 4 781 -766 782 -768
		mu 0 4 760 742 745 761
		f 4 783 -774 784 785
		mu 0 4 762 763 764 765
		f 4 -779 786 787 788
		mu 0 4 766 767 768 769
		f 4 789 790 -771 791
		mu 0 4 770 771 746 750
		f 4 792 793 -767 -791
		mu 0 4 771 772 747 746
		f 4 794 795 -782 -794
		mu 0 4 773 774 742 760
		f 4 796 797 -763 -796
		mu 0 4 774 775 743 742
		f 4 798 -790 799 -781
		mu 0 4 759 771 770 756
		f 4 800 -793 -799 -780
		mu 0 4 758 772 771 759
		f 4 801 -795 -801 -789
		mu 0 4 769 774 773 766
		f 4 802 -797 -802 -788
		mu 0 4 768 775 774 769
		f 4 -765 803 -786 804
		mu 0 4 745 744 762 765
		f 4 -783 -805 -785 805
		mu 0 4 761 745 765 764
		f 4 -769 -806 -777 806
		mu 0 4 749 748 752 755
		f 4 -772 -807 -776 807
		mu 0 4 751 749 755 754
		f 4 808 809 810 811
		mu 0 4 776 777 778 779
		f 4 812 813 814 815
		mu 0 4 780 781 782 783
		f 4 816 817 -813 818
		mu 0 4 784 785 781 780
		f 4 819 820 821 822
		mu 0 4 786 787 788 789
		f 4 823 824 825 826
		mu 0 4 790 791 792 793
		f 4 -815 827 -809 828
		mu 0 4 794 795 777 776
		f 4 829 830 -823 831
		mu 0 4 796 797 798 799
		f 4 832 833 834 -826
		mu 0 4 800 801 802 803
		f 4 835 -819 836 837
		mu 0 4 804 784 780 805
		f 4 -837 -816 838 839
		mu 0 4 805 780 783 806
		f 4 -839 -829 840 841
		mu 0 4 807 794 776 808
		f 4 -841 -812 842 843
		mu 0 4 808 776 779 809
		f 4 -824 844 -838 845
		mu 0 4 791 790 804 805
		f 4 -825 -846 -840 846
		mu 0 4 792 791 805 806
		f 4 -833 -847 -842 847
		mu 0 4 801 800 807 808
		f 4 -834 -848 -844 848
		mu 0 4 802 801 808 809
		f 4 849 -830 850 -810
		mu 0 4 777 797 796 778
		f 4 851 -831 -850 -828
		mu 0 4 795 798 797 777
		f 4 852 -820 -852 -814
		mu 0 4 781 787 786 782
		f 4 853 -821 -853 -818
		mu 0 4 785 788 787 781
		f 4 854 855 856 857
		mu 0 4 810 811 812 813
		f 4 858 859 860 861
		mu 0 4 814 815 816 817
		f 4 862 -862 863 864
		mu 0 4 818 814 817 819
		f 4 865 866 867 868
		mu 0 4 820 821 822 823
		f 4 869 870 871 872
		mu 0 4 824 825 826 827
		f 4 873 -858 874 -860
		mu 0 4 828 810 813 829
		f 4 875 -866 876 877
		mu 0 4 830 831 832 833
		f 4 -871 878 879 880
		mu 0 4 834 835 836 837
		f 4 881 882 -863 883
		mu 0 4 838 839 814 818
		f 4 884 885 -859 -883
		mu 0 4 839 840 815 814
		f 4 886 887 -874 -886
		mu 0 4 841 842 810 828
		f 4 888 889 -855 -888
		mu 0 4 842 843 811 810
		f 4 890 -882 891 -873
		mu 0 4 827 839 838 824
		f 4 892 -885 -891 -872
		mu 0 4 826 840 839 827
		f 4 893 -887 -893 -881
		mu 0 4 837 842 841 834
		f 4 894 -889 -894 -880
		mu 0 4 836 843 842 837
		f 4 -857 895 -878 896
		mu 0 4 813 812 830 833
		f 4 -875 -897 -877 897
		mu 0 4 829 813 833 832
		f 4 -861 -898 -869 898
		mu 0 4 817 816 820 823
		f 4 -864 -899 -868 899
		mu 0 4 819 817 823 822
		f 4 900 901 902 903
		mu 0 4 844 845 846 847
		f 4 904 905 906 907
		mu 0 4 848 849 850 851
		f 4 908 909 -905 910
		mu 0 4 852 853 849 848
		f 4 911 912 913 914
		mu 0 4 854 855 856 857
		f 4 915 916 917 918
		mu 0 4 858 859 860 861
		f 4 -907 919 -901 920
		mu 0 4 862 863 845 844
		f 4 921 922 -915 923
		mu 0 4 864 865 866 867
		f 4 924 925 926 -918
		mu 0 4 868 869 870 871
		f 4 927 -911 928 929
		mu 0 4 872 852 848 873
		f 4 -929 -908 930 931
		mu 0 4 873 848 851 874
		f 4 -931 -921 932 933
		mu 0 4 875 862 844 876
		f 4 -933 -904 934 935
		mu 0 4 876 844 847 877
		f 4 -916 936 -930 937
		mu 0 4 859 858 872 873
		f 4 -917 -938 -932 938
		mu 0 4 860 859 873 874
		f 4 -925 -939 -934 939
		mu 0 4 869 868 875 876
		f 4 -926 -940 -936 940
		mu 0 4 870 869 876 877
		f 4 941 -922 942 -902
		mu 0 4 845 865 864 846
		f 4 943 -923 -942 -920
		mu 0 4 863 866 865 845
		f 4 944 -912 -944 -906
		mu 0 4 849 855 854 850
		f 4 945 -913 -945 -910
		mu 0 4 853 856 855 849
		f 4 946 947 948 949
		mu 0 4 878 879 880 881
		f 4 950 951 952 953
		mu 0 4 882 883 884 885
		f 4 954 -954 955 956
		mu 0 4 886 882 885 887
		f 4 957 958 959 960
		mu 0 4 888 889 890 891
		f 4 961 962 963 964
		mu 0 4 892 893 894 895
		f 4 965 -950 966 -952
		mu 0 4 896 878 881 897
		f 4 967 -958 968 969
		mu 0 4 898 899 900 901
		f 4 -963 970 971 972
		mu 0 4 902 903 904 905
		f 4 973 974 -955 975
		mu 0 4 906 907 882 886
		f 4 976 977 -951 -975
		mu 0 4 907 908 883 882
		f 4 978 979 -966 -978
		mu 0 4 909 910 878 896
		f 4 980 981 -947 -980
		mu 0 4 910 911 879 878
		f 4 982 -974 983 -965
		mu 0 4 895 907 906 892
		f 4 984 -977 -983 -964
		mu 0 4 894 908 907 895
		f 4 985 -979 -985 -973
		mu 0 4 905 910 909 902
		f 4 986 -981 -986 -972
		mu 0 4 904 911 910 905
		f 4 -949 987 -970 988
		mu 0 4 881 880 898 901
		f 4 -967 -989 -969 989
		mu 0 4 897 881 901 900
		f 4 -953 -990 -961 990
		mu 0 4 885 884 888 891
		f 4 -956 -991 -960 991
		mu 0 4 887 885 891 890
		f 4 992 993 994 995
		mu 0 4 912 913 914 915
		f 4 996 997 998 999
		mu 0 4 916 917 918 919
		f 4 1000 1001 -997 1002
		mu 0 4 920 921 917 916
		f 4 1003 1004 1005 1006
		mu 0 4 922 923 924 925
		f 4 1007 1008 1009 1010
		mu 0 4 926 927 928 929
		f 4 -999 1011 -993 1012
		mu 0 4 930 931 913 912
		f 4 1013 1014 -1007 1015
		mu 0 4 932 933 934 935
		f 4 1016 1017 1018 -1010
		mu 0 4 936 937 938 939
		f 4 1019 -1003 1020 1021
		mu 0 4 940 920 916 941
		f 4 -1021 -1000 1022 1023
		mu 0 4 941 916 919 942
		f 4 -1023 -1013 1024 1025
		mu 0 4 943 930 912 944
		f 4 -1025 -996 1026 1027
		mu 0 4 944 912 915 945
		f 4 -1008 1028 -1022 1029
		mu 0 4 927 926 940 941
		f 4 -1009 -1030 -1024 1030
		mu 0 4 928 927 941 942
		f 4 -1017 -1031 -1026 1031
		mu 0 4 937 936 943 944
		f 4 -1018 -1032 -1028 1032
		mu 0 4 938 937 944 945
		f 4 1033 -1014 1034 -994
		mu 0 4 913 933 932 914
		f 4 1035 -1015 -1034 -1012
		mu 0 4 931 934 933 913
		f 4 1036 -1004 -1036 -998
		mu 0 4 917 923 922 918
		f 4 1037 -1005 -1037 -1002
		mu 0 4 921 924 923 917
		f 4 1038 1039 1040 1041
		mu 0 4 946 947 948 949
		f 4 1042 1043 1044 1045
		mu 0 4 950 951 952 953
		f 4 1046 -1046 1047 1048
		mu 0 4 954 950 953 955
		f 4 1049 1050 1051 1052
		mu 0 4 956 957 958 959
		f 4 1053 1054 1055 1056
		mu 0 4 960 961 962 963
		f 4 1057 -1042 1058 -1044
		mu 0 4 964 946 949 965
		f 4 1059 -1050 1060 1061
		mu 0 4 966 967 968 969
		f 4 -1055 1062 1063 1064
		mu 0 4 970 971 972 973;
	setAttr ".fc[500:999]"
		f 4 1065 1066 -1047 1067
		mu 0 4 974 975 950 954
		f 4 1068 1069 -1043 -1067
		mu 0 4 975 976 951 950
		f 4 1070 1071 -1058 -1070
		mu 0 4 977 978 946 964
		f 4 1072 1073 -1039 -1072
		mu 0 4 978 979 947 946
		f 4 1074 -1066 1075 -1057
		mu 0 4 963 975 974 960
		f 4 1076 -1069 -1075 -1056
		mu 0 4 962 976 975 963
		f 4 1077 -1071 -1077 -1065
		mu 0 4 973 978 977 970
		f 4 1078 -1073 -1078 -1064
		mu 0 4 972 979 978 973
		f 4 -1041 1079 -1062 1080
		mu 0 4 949 948 966 969
		f 4 -1059 -1081 -1061 1081
		mu 0 4 965 949 969 968
		f 4 -1045 -1082 -1053 1082
		mu 0 4 953 952 956 959
		f 4 -1048 -1083 -1052 1083
		mu 0 4 955 953 959 958
		f 4 1084 1085 1086 1087
		mu 0 4 980 981 982 983
		f 4 1088 1089 1090 1091
		mu 0 4 984 985 986 987
		f 4 1092 1093 -1089 1094
		mu 0 4 988 989 985 984
		f 4 1095 1096 1097 1098
		mu 0 4 990 991 992 993
		f 4 1099 1100 1101 1102
		mu 0 4 994 995 996 997
		f 4 -1091 1103 -1085 1104
		mu 0 4 998 999 981 980
		f 4 1105 1106 -1099 1107
		mu 0 4 1000 1001 1002 1003
		f 4 1108 1109 1110 -1102
		mu 0 4 1004 1005 1006 1007
		f 4 1111 -1095 1112 1113
		mu 0 4 1008 988 984 1009
		f 4 -1113 -1092 1114 1115
		mu 0 4 1009 984 987 1010
		f 4 -1115 -1105 1116 1117
		mu 0 4 1011 998 980 1012
		f 4 -1117 -1088 1118 1119
		mu 0 4 1012 980 983 1013
		f 4 -1100 1120 -1114 1121
		mu 0 4 995 994 1008 1009
		f 4 -1101 -1122 -1116 1122
		mu 0 4 996 995 1009 1010
		f 4 -1109 -1123 -1118 1123
		mu 0 4 1005 1004 1011 1012
		f 4 -1110 -1124 -1120 1124
		mu 0 4 1006 1005 1012 1013
		f 4 1125 -1106 1126 -1086
		mu 0 4 981 1001 1000 982
		f 4 1127 -1107 -1126 -1104
		mu 0 4 999 1002 1001 981
		f 4 1128 -1096 -1128 -1090
		mu 0 4 985 991 990 986
		f 4 1129 -1097 -1129 -1094
		mu 0 4 989 992 991 985
		f 4 1130 1131 1132 1133
		mu 0 4 1014 1015 1016 1017
		f 4 1134 1135 1136 1137
		mu 0 4 1018 1019 1020 1021
		f 4 1138 -1138 1139 1140
		mu 0 4 1022 1018 1021 1023
		f 4 1141 1142 1143 1144
		mu 0 4 1024 1025 1026 1027
		f 4 1145 1146 1147 1148
		mu 0 4 1028 1029 1030 1031
		f 4 1149 -1134 1150 -1136
		mu 0 4 1032 1014 1017 1033
		f 4 1151 -1142 1152 1153
		mu 0 4 1034 1035 1036 1037
		f 4 -1147 1154 1155 1156
		mu 0 4 1038 1039 1040 1041
		f 4 1157 1158 -1139 1159
		mu 0 4 1042 1043 1018 1022
		f 4 1160 1161 -1135 -1159
		mu 0 4 1043 1044 1019 1018
		f 4 1162 1163 -1150 -1162
		mu 0 4 1045 1046 1014 1032
		f 4 1164 1165 -1131 -1164
		mu 0 4 1046 1047 1015 1014
		f 4 1166 -1158 1167 -1149
		mu 0 4 1031 1043 1042 1028
		f 4 1168 -1161 -1167 -1148
		mu 0 4 1030 1044 1043 1031
		f 4 1169 -1163 -1169 -1157
		mu 0 4 1041 1046 1045 1038
		f 4 1170 -1165 -1170 -1156
		mu 0 4 1040 1047 1046 1041
		f 4 -1133 1171 -1154 1172
		mu 0 4 1017 1016 1034 1037
		f 4 -1151 -1173 -1153 1173
		mu 0 4 1033 1017 1037 1036
		f 4 -1137 -1174 -1145 1174
		mu 0 4 1021 1020 1024 1027
		f 4 -1140 -1175 -1144 1175
		mu 0 4 1023 1021 1027 1026
		f 4 1176 1177 1178 1179
		mu 0 4 1048 1049 1050 1051
		f 4 1180 1181 1182 1183
		mu 0 4 1052 1053 1054 1055
		f 4 1184 1185 -1181 1186
		mu 0 4 1056 1057 1053 1052
		f 4 1187 1188 1189 1190
		mu 0 4 1058 1059 1060 1061
		f 4 1191 1192 1193 1194
		mu 0 4 1062 1063 1064 1065
		f 4 -1183 1195 -1177 1196
		mu 0 4 1066 1067 1049 1048
		f 4 1197 1198 -1191 1199
		mu 0 4 1068 1069 1070 1071
		f 4 1200 1201 1202 -1194
		mu 0 4 1072 1073 1074 1075
		f 4 1203 -1187 1204 1205
		mu 0 4 1076 1056 1052 1077
		f 4 -1205 -1184 1206 1207
		mu 0 4 1077 1052 1055 1078
		f 4 -1207 -1197 1208 1209
		mu 0 4 1079 1066 1048 1080
		f 4 -1209 -1180 1210 1211
		mu 0 4 1080 1048 1051 1081
		f 4 -1192 1212 -1206 1213
		mu 0 4 1063 1062 1076 1077
		f 4 -1193 -1214 -1208 1214
		mu 0 4 1064 1063 1077 1078
		f 4 -1201 -1215 -1210 1215
		mu 0 4 1073 1072 1079 1080
		f 4 -1202 -1216 -1212 1216
		mu 0 4 1074 1073 1080 1081
		f 4 1217 -1198 1218 -1178
		mu 0 4 1049 1069 1068 1050
		f 4 1219 -1199 -1218 -1196
		mu 0 4 1067 1070 1069 1049
		f 4 1220 -1188 -1220 -1182
		mu 0 4 1053 1059 1058 1054
		f 4 1221 -1189 -1221 -1186
		mu 0 4 1057 1060 1059 1053
		f 4 1222 1223 1224 1225
		mu 0 4 1082 1083 1084 1085
		f 4 1226 1227 1228 1229
		mu 0 4 1086 1087 1088 1089
		f 4 1230 -1230 1231 1232
		mu 0 4 1090 1086 1089 1091
		f 4 1233 1234 1235 1236
		mu 0 4 1092 1093 1094 1095
		f 4 1237 1238 1239 1240
		mu 0 4 1096 1097 1098 1099
		f 4 1241 -1226 1242 -1228
		mu 0 4 1100 1082 1085 1101
		f 4 1243 -1234 1244 1245
		mu 0 4 1102 1103 1104 1105
		f 4 -1239 1246 1247 1248
		mu 0 4 1106 1107 1108 1109
		f 4 1249 1250 -1231 1251
		mu 0 4 1110 1111 1086 1090
		f 4 1252 1253 -1227 -1251
		mu 0 4 1111 1112 1087 1086
		f 4 1254 1255 -1242 -1254
		mu 0 4 1113 1114 1082 1100
		f 4 1256 1257 -1223 -1256
		mu 0 4 1114 1115 1083 1082
		f 4 1258 -1250 1259 -1241
		mu 0 4 1099 1111 1110 1096
		f 4 1260 -1253 -1259 -1240
		mu 0 4 1098 1112 1111 1099
		f 4 1261 -1255 -1261 -1249
		mu 0 4 1109 1114 1113 1106
		f 4 1262 -1257 -1262 -1248
		mu 0 4 1108 1115 1114 1109
		f 4 -1225 1263 -1246 1264
		mu 0 4 1085 1084 1102 1105
		f 4 -1243 -1265 -1245 1265
		mu 0 4 1101 1085 1105 1104
		f 4 -1229 -1266 -1237 1266
		mu 0 4 1089 1088 1092 1095
		f 4 -1232 -1267 -1236 1267
		mu 0 4 1091 1089 1095 1094
		f 4 1268 1269 1270 1271
		mu 0 4 1116 1117 1118 1119
		f 4 1272 1273 1274 1275
		mu 0 4 1120 1121 1122 1123
		f 4 1276 1277 -1273 1278
		mu 0 4 1124 1125 1121 1120
		f 4 1279 1280 1281 1282
		mu 0 4 1126 1127 1128 1129
		f 4 1283 1284 1285 1286
		mu 0 4 1130 1131 1132 1133
		f 4 -1275 1287 -1269 1288
		mu 0 4 1134 1135 1117 1116
		f 4 1289 1290 -1283 1291
		mu 0 4 1136 1137 1138 1139
		f 4 1292 1293 1294 -1286
		mu 0 4 1140 1141 1142 1143
		f 4 1295 -1279 1296 1297
		mu 0 4 1144 1124 1120 1145
		f 4 -1297 -1276 1298 1299
		mu 0 4 1145 1120 1123 1146
		f 4 -1299 -1289 1300 1301
		mu 0 4 1147 1134 1116 1148
		f 4 -1301 -1272 1302 1303
		mu 0 4 1148 1116 1119 1149
		f 4 -1284 1304 -1298 1305
		mu 0 4 1131 1130 1144 1145
		f 4 -1285 -1306 -1300 1306
		mu 0 4 1132 1131 1145 1146
		f 4 -1293 -1307 -1302 1307
		mu 0 4 1141 1140 1147 1148
		f 4 -1294 -1308 -1304 1308
		mu 0 4 1142 1141 1148 1149
		f 4 1309 -1290 1310 -1270
		mu 0 4 1117 1137 1136 1118
		f 4 1311 -1291 -1310 -1288
		mu 0 4 1135 1138 1137 1117
		f 4 1312 -1280 -1312 -1274
		mu 0 4 1121 1127 1126 1122
		f 4 1313 -1281 -1313 -1278
		mu 0 4 1125 1128 1127 1121
		f 4 1314 1315 1316 1317
		mu 0 4 1150 1151 1152 1153
		f 4 1318 1319 1320 1321
		mu 0 4 1154 1155 1156 1157
		f 4 1322 -1322 1323 1324
		mu 0 4 1158 1154 1157 1159
		f 4 1325 1326 1327 1328
		mu 0 4 1160 1161 1162 1163
		f 4 1329 1330 1331 1332
		mu 0 4 1164 1165 1166 1167
		f 4 1333 -1318 1334 -1320
		mu 0 4 1168 1150 1153 1169
		f 4 1335 -1326 1336 1337
		mu 0 4 1170 1171 1172 1173
		f 4 -1331 1338 1339 1340
		mu 0 4 1174 1175 1176 1177
		f 4 1341 1342 -1323 1343
		mu 0 4 1178 1179 1154 1158
		f 4 1344 1345 -1319 -1343
		mu 0 4 1179 1180 1155 1154
		f 4 1346 1347 -1334 -1346
		mu 0 4 1181 1182 1150 1168
		f 4 1348 1349 -1315 -1348
		mu 0 4 1182 1183 1151 1150
		f 4 1350 -1342 1351 -1333
		mu 0 4 1167 1179 1178 1164
		f 4 1352 -1345 -1351 -1332
		mu 0 4 1166 1180 1179 1167
		f 4 1353 -1347 -1353 -1341
		mu 0 4 1177 1182 1181 1174
		f 4 1354 -1349 -1354 -1340
		mu 0 4 1176 1183 1182 1177
		f 4 -1317 1355 -1338 1356
		mu 0 4 1153 1152 1170 1173
		f 4 -1335 -1357 -1337 1357
		mu 0 4 1169 1153 1173 1172
		f 4 -1321 -1358 -1329 1358
		mu 0 4 1157 1156 1160 1163
		f 4 -1324 -1359 -1328 1359
		mu 0 4 1159 1157 1163 1162
		f 4 1360 1361 1362 1363
		mu 0 4 1184 1185 1186 1187
		f 4 1364 1365 1366 1367
		mu 0 4 1188 1189 1190 1191
		f 4 1368 1369 -1365 1370
		mu 0 4 1192 1193 1189 1188
		f 4 1371 1372 1373 1374
		mu 0 4 1194 1195 1196 1197
		f 4 1375 1376 1377 1378
		mu 0 4 1198 1199 1200 1201
		f 4 -1367 1379 -1361 1380
		mu 0 4 1202 1203 1185 1184
		f 4 1381 1382 -1375 1383
		mu 0 4 1204 1205 1206 1207
		f 4 1384 1385 1386 -1378
		mu 0 4 1208 1209 1210 1211
		f 4 1387 -1371 1388 1389
		mu 0 4 1212 1192 1188 1213
		f 4 -1389 -1368 1390 1391
		mu 0 4 1213 1188 1191 1214
		f 4 -1391 -1381 1392 1393
		mu 0 4 1215 1202 1184 1216
		f 4 -1393 -1364 1394 1395
		mu 0 4 1216 1184 1187 1217
		f 4 -1376 1396 -1390 1397
		mu 0 4 1199 1198 1212 1213
		f 4 -1377 -1398 -1392 1398
		mu 0 4 1200 1199 1213 1214
		f 4 -1385 -1399 -1394 1399
		mu 0 4 1209 1208 1215 1216
		f 4 -1386 -1400 -1396 1400
		mu 0 4 1210 1209 1216 1217
		f 4 1401 -1382 1402 -1362
		mu 0 4 1185 1205 1204 1186
		f 4 1403 -1383 -1402 -1380
		mu 0 4 1203 1206 1205 1185
		f 4 1404 -1372 -1404 -1366
		mu 0 4 1189 1195 1194 1190
		f 4 1405 -1373 -1405 -1370
		mu 0 4 1193 1196 1195 1189
		f 4 1406 1407 1408 1409
		mu 0 4 1218 1219 1220 1221
		f 4 1410 1411 1412 1413
		mu 0 4 1222 1223 1224 1225
		f 4 1414 -1414 1415 1416
		mu 0 4 1226 1222 1225 1227
		f 4 1417 1418 1419 1420
		mu 0 4 1228 1229 1230 1231
		f 4 1421 1422 1423 1424
		mu 0 4 1232 1233 1234 1235
		f 4 1425 -1410 1426 -1412
		mu 0 4 1236 1218 1221 1237
		f 4 1427 -1418 1428 1429
		mu 0 4 1238 1239 1240 1241
		f 4 -1423 1430 1431 1432
		mu 0 4 1242 1243 1244 1245
		f 4 1433 1434 -1415 1435
		mu 0 4 1246 1247 1222 1226
		f 4 1436 1437 -1411 -1435
		mu 0 4 1247 1248 1223 1222
		f 4 1438 1439 -1426 -1438
		mu 0 4 1249 1250 1218 1236
		f 4 1440 1441 -1407 -1440
		mu 0 4 1250 1251 1219 1218
		f 4 1442 -1434 1443 -1425
		mu 0 4 1235 1247 1246 1232
		f 4 1444 -1437 -1443 -1424
		mu 0 4 1234 1248 1247 1235
		f 4 1445 -1439 -1445 -1433
		mu 0 4 1245 1250 1249 1242
		f 4 1446 -1441 -1446 -1432
		mu 0 4 1244 1251 1250 1245
		f 4 -1409 1447 -1430 1448
		mu 0 4 1221 1220 1238 1241
		f 4 -1427 -1449 -1429 1449
		mu 0 4 1237 1221 1241 1240
		f 4 -1413 -1450 -1421 1450
		mu 0 4 1225 1224 1228 1231
		f 4 -1416 -1451 -1420 1451
		mu 0 4 1227 1225 1231 1230
		f 4 1452 1453 1454 1455
		mu 0 4 1252 1253 1254 1255
		f 4 1456 1457 1458 1459
		mu 0 4 1256 1257 1258 1259
		f 4 1460 1461 -1457 1462
		mu 0 4 1260 1261 1257 1256
		f 4 1463 1464 1465 1466
		mu 0 4 1262 1263 1264 1265
		f 4 1467 1468 1469 1470
		mu 0 4 1266 1267 1268 1269
		f 4 -1459 1471 -1453 1472
		mu 0 4 1270 1271 1253 1252
		f 4 1473 1474 -1467 1475
		mu 0 4 1272 1273 1274 1275
		f 4 1476 1477 1478 -1470
		mu 0 4 1276 1277 1278 1279
		f 4 1479 -1463 1480 1481
		mu 0 4 1280 1260 1256 1281
		f 4 -1481 -1460 1482 1483
		mu 0 4 1281 1256 1259 1282
		f 4 -1483 -1473 1484 1485
		mu 0 4 1283 1270 1252 1284
		f 4 -1485 -1456 1486 1487
		mu 0 4 1284 1252 1255 1285
		f 4 -1468 1488 -1482 1489
		mu 0 4 1267 1266 1280 1281
		f 4 -1469 -1490 -1484 1490
		mu 0 4 1268 1267 1281 1282
		f 4 -1477 -1491 -1486 1491
		mu 0 4 1277 1276 1283 1284
		f 4 -1478 -1492 -1488 1492
		mu 0 4 1278 1277 1284 1285
		f 4 1493 -1474 1494 -1454
		mu 0 4 1253 1273 1272 1254
		f 4 1495 -1475 -1494 -1472
		mu 0 4 1271 1274 1273 1253
		f 4 1496 -1464 -1496 -1458
		mu 0 4 1257 1263 1262 1258
		f 4 1497 -1465 -1497 -1462
		mu 0 4 1261 1264 1263 1257
		f 4 1498 1499 1500 1501
		mu 0 4 1286 1287 1288 1289
		f 4 1502 1503 1504 1505
		mu 0 4 1290 1291 1292 1293
		f 4 1506 -1506 1507 1508
		mu 0 4 1294 1290 1293 1295
		f 4 1509 1510 1511 1512
		mu 0 4 1296 1297 1298 1299
		f 4 1513 1514 1515 1516
		mu 0 4 1300 1301 1302 1303
		f 4 1517 -1502 1518 -1504
		mu 0 4 1304 1286 1289 1305
		f 4 1519 -1510 1520 1521
		mu 0 4 1306 1307 1308 1309
		f 4 -1515 1522 1523 1524
		mu 0 4 1310 1311 1312 1313
		f 4 1525 1526 -1507 1527
		mu 0 4 1314 1315 1290 1294
		f 4 1528 1529 -1503 -1527
		mu 0 4 1315 1316 1291 1290
		f 4 1530 1531 -1518 -1530
		mu 0 4 1317 1318 1286 1304
		f 4 1532 1533 -1499 -1532
		mu 0 4 1318 1319 1287 1286
		f 4 1534 -1526 1535 -1517
		mu 0 4 1303 1315 1314 1300
		f 4 1536 -1529 -1535 -1516
		mu 0 4 1302 1316 1315 1303
		f 4 1537 -1531 -1537 -1525
		mu 0 4 1313 1318 1317 1310
		f 4 1538 -1533 -1538 -1524
		mu 0 4 1312 1319 1318 1313
		f 4 -1501 1539 -1522 1540
		mu 0 4 1289 1288 1306 1309
		f 4 -1519 -1541 -1521 1541
		mu 0 4 1305 1289 1309 1308
		f 4 -1505 -1542 -1513 1542
		mu 0 4 1293 1292 1296 1299
		f 4 -1508 -1543 -1512 1543
		mu 0 4 1295 1293 1299 1298
		f 4 1544 1545 1546 1547
		mu 0 4 1320 1321 1322 1323
		f 4 1548 1549 1550 1551
		mu 0 4 1324 1325 1326 1327
		f 4 1552 1553 -1549 1554
		mu 0 4 1328 1329 1325 1324
		f 4 1555 1556 1557 1558
		mu 0 4 1330 1331 1332 1333
		f 4 1559 1560 1561 1562
		mu 0 4 1334 1335 1336 1337
		f 4 -1551 1563 -1545 1564
		mu 0 4 1338 1339 1321 1320
		f 4 1565 1566 -1559 1567
		mu 0 4 1340 1341 1342 1343
		f 4 1568 1569 1570 -1562
		mu 0 4 1344 1345 1346 1347
		f 4 1571 -1555 1572 1573
		mu 0 4 1348 1328 1324 1349
		f 4 -1573 -1552 1574 1575
		mu 0 4 1349 1324 1327 1350
		f 4 -1575 -1565 1576 1577
		mu 0 4 1351 1338 1320 1352
		f 4 -1577 -1548 1578 1579
		mu 0 4 1352 1320 1323 1353
		f 4 -1560 1580 -1574 1581
		mu 0 4 1335 1334 1348 1349
		f 4 -1561 -1582 -1576 1582
		mu 0 4 1336 1335 1349 1350
		f 4 -1569 -1583 -1578 1583
		mu 0 4 1345 1344 1351 1352
		f 4 -1570 -1584 -1580 1584
		mu 0 4 1346 1345 1352 1353
		f 4 1585 -1566 1586 -1546
		mu 0 4 1321 1341 1340 1322
		f 4 1587 -1567 -1586 -1564
		mu 0 4 1339 1342 1341 1321
		f 4 1588 -1556 -1588 -1550
		mu 0 4 1325 1331 1330 1326
		f 4 1589 -1557 -1589 -1554
		mu 0 4 1329 1332 1331 1325
		f 4 1590 1591 1592 1593
		mu 0 4 1354 1355 1356 1357
		f 4 1594 1595 1596 1597
		mu 0 4 1358 1359 1360 1361
		f 4 1598 -1598 1599 1600
		mu 0 4 1362 1358 1361 1363
		f 4 1601 1602 1603 1604
		mu 0 4 1364 1365 1366 1367
		f 4 1605 1606 1607 1608
		mu 0 4 1368 1369 1370 1371
		f 4 1609 -1594 1610 -1596
		mu 0 4 1372 1354 1357 1373
		f 4 1611 -1602 1612 1613
		mu 0 4 1374 1375 1376 1377
		f 4 -1607 1614 1615 1616
		mu 0 4 1378 1379 1380 1381
		f 4 1617 1618 -1599 1619
		mu 0 4 1382 1383 1358 1362
		f 4 1620 1621 -1595 -1619
		mu 0 4 1383 1384 1359 1358
		f 4 1622 1623 -1610 -1622
		mu 0 4 1385 1386 1354 1372
		f 4 1624 1625 -1591 -1624
		mu 0 4 1386 1387 1355 1354
		f 4 1626 -1618 1627 -1609
		mu 0 4 1371 1383 1382 1368
		f 4 1628 -1621 -1627 -1608
		mu 0 4 1370 1384 1383 1371
		f 4 1629 -1623 -1629 -1617
		mu 0 4 1381 1386 1385 1378
		f 4 1630 -1625 -1630 -1616
		mu 0 4 1380 1387 1386 1381
		f 4 -1593 1631 -1614 1632
		mu 0 4 1357 1356 1374 1377
		f 4 -1611 -1633 -1613 1633
		mu 0 4 1373 1357 1377 1376
		f 4 -1597 -1634 -1605 1634
		mu 0 4 1361 1360 1364 1367
		f 4 -1600 -1635 -1604 1635
		mu 0 4 1363 1361 1367 1366
		f 4 1636 1637 1638 1639
		mu 0 4 1388 1389 1390 1391
		f 4 1640 1641 1642 1643
		mu 0 4 1392 1393 1394 1395
		f 4 1644 1645 -1641 1646
		mu 0 4 1396 1397 1393 1392
		f 4 1647 1648 1649 1650
		mu 0 4 1398 1399 1400 1401
		f 4 1651 1652 1653 1654
		mu 0 4 1402 1403 1404 1405
		f 4 -1643 1655 -1637 1656
		mu 0 4 1406 1407 1389 1388
		f 4 1657 1658 -1651 1659
		mu 0 4 1408 1409 1410 1411
		f 4 1660 1661 1662 -1654
		mu 0 4 1412 1413 1414 1415
		f 4 1663 -1647 1664 1665
		mu 0 4 1416 1396 1392 1417
		f 4 -1665 -1644 1666 1667
		mu 0 4 1417 1392 1395 1418
		f 4 -1667 -1657 1668 1669
		mu 0 4 1419 1406 1388 1420
		f 4 -1669 -1640 1670 1671
		mu 0 4 1420 1388 1391 1421
		f 4 -1652 1672 -1666 1673
		mu 0 4 1403 1402 1416 1417
		f 4 -1653 -1674 -1668 1674
		mu 0 4 1404 1403 1417 1418
		f 4 -1661 -1675 -1670 1675
		mu 0 4 1413 1412 1419 1420
		f 4 -1662 -1676 -1672 1676
		mu 0 4 1414 1413 1420 1421
		f 4 1677 -1658 1678 -1638
		mu 0 4 1389 1409 1408 1390
		f 4 1679 -1659 -1678 -1656
		mu 0 4 1407 1410 1409 1389
		f 4 1680 -1648 -1680 -1642
		mu 0 4 1393 1399 1398 1394
		f 4 1681 -1649 -1681 -1646
		mu 0 4 1397 1400 1399 1393
		f 4 1682 1683 1684 1685
		mu 0 4 1422 1423 1424 1425
		f 4 1686 1687 1688 1689
		mu 0 4 1426 1427 1428 1429
		f 4 1690 -1690 1691 1692
		mu 0 4 1430 1426 1429 1431
		f 4 1693 1694 1695 1696
		mu 0 4 1432 1433 1434 1435
		f 4 1697 1698 1699 1700
		mu 0 4 1436 1437 1438 1439
		f 4 1701 -1686 1702 -1688
		mu 0 4 1440 1422 1425 1441
		f 4 1703 -1694 1704 1705
		mu 0 4 1442 1443 1444 1445
		f 4 -1699 1706 1707 1708
		mu 0 4 1446 1447 1448 1449
		f 4 1709 1710 -1691 1711
		mu 0 4 1450 1451 1426 1430
		f 4 1712 1713 -1687 -1711
		mu 0 4 1451 1452 1427 1426
		f 4 1714 1715 -1702 -1714
		mu 0 4 1453 1454 1422 1440
		f 4 1716 1717 -1683 -1716
		mu 0 4 1454 1455 1423 1422
		f 4 1718 -1710 1719 -1701
		mu 0 4 1439 1451 1450 1436
		f 4 1720 -1713 -1719 -1700
		mu 0 4 1438 1452 1451 1439
		f 4 1721 -1715 -1721 -1709
		mu 0 4 1449 1454 1453 1446
		f 4 1722 -1717 -1722 -1708
		mu 0 4 1448 1455 1454 1449
		f 4 -1685 1723 -1706 1724
		mu 0 4 1425 1424 1442 1445
		f 4 -1703 -1725 -1705 1725
		mu 0 4 1441 1425 1445 1444
		f 4 -1689 -1726 -1697 1726
		mu 0 4 1429 1428 1432 1435
		f 4 -1692 -1727 -1696 1727
		mu 0 4 1431 1429 1435 1434
		f 4 1728 1729 1730 1731
		mu 0 4 1456 1457 1458 1459
		f 4 1732 1733 1734 1735
		mu 0 4 1460 1461 1462 1463
		f 4 1736 1737 -1733 1738
		mu 0 4 1464 1465 1461 1460
		f 4 1739 1740 1741 1742
		mu 0 4 1466 1467 1468 1469
		f 4 1743 1744 1745 1746
		mu 0 4 1470 1471 1472 1473
		f 4 -1735 1747 -1729 1748
		mu 0 4 1474 1475 1457 1456
		f 4 1749 1750 -1743 1751
		mu 0 4 1476 1477 1478 1479
		f 4 1752 1753 1754 -1746
		mu 0 4 1480 1481 1482 1483
		f 4 1755 -1739 1756 1757
		mu 0 4 1484 1464 1460 1485
		f 4 -1757 -1736 1758 1759
		mu 0 4 1485 1460 1463 1486
		f 4 -1759 -1749 1760 1761
		mu 0 4 1487 1474 1456 1488
		f 4 -1761 -1732 1762 1763
		mu 0 4 1488 1456 1459 1489
		f 4 -1744 1764 -1758 1765
		mu 0 4 1471 1470 1484 1485
		f 4 -1745 -1766 -1760 1766
		mu 0 4 1472 1471 1485 1486
		f 4 -1753 -1767 -1762 1767
		mu 0 4 1481 1480 1487 1488
		f 4 -1754 -1768 -1764 1768
		mu 0 4 1482 1481 1488 1489
		f 4 1769 -1750 1770 -1730
		mu 0 4 1457 1477 1476 1458
		f 4 1771 -1751 -1770 -1748
		mu 0 4 1475 1478 1477 1457
		f 4 1772 -1740 -1772 -1734
		mu 0 4 1461 1467 1466 1462
		f 4 1773 -1741 -1773 -1738
		mu 0 4 1465 1468 1467 1461
		f 4 1774 1775 1776 1777
		mu 0 4 1490 1491 1492 1493
		f 4 1778 1779 1780 1781
		mu 0 4 1494 1495 1496 1497
		f 4 1782 -1782 1783 1784
		mu 0 4 1498 1494 1497 1499
		f 4 1785 1786 1787 1788
		mu 0 4 1500 1501 1502 1503
		f 4 1789 1790 1791 1792
		mu 0 4 1504 1505 1506 1507
		f 4 1793 -1778 1794 -1780
		mu 0 4 1508 1490 1493 1509
		f 4 1795 -1786 1796 1797
		mu 0 4 1510 1511 1512 1513
		f 4 -1791 1798 1799 1800
		mu 0 4 1514 1515 1516 1517
		f 4 1801 1802 -1783 1803
		mu 0 4 1518 1519 1494 1498
		f 4 1804 1805 -1779 -1803
		mu 0 4 1519 1520 1495 1494
		f 4 1806 1807 -1794 -1806
		mu 0 4 1521 1522 1490 1508
		f 4 1808 1809 -1775 -1808
		mu 0 4 1522 1523 1491 1490
		f 4 1810 -1802 1811 -1793
		mu 0 4 1507 1519 1518 1504
		f 4 1812 -1805 -1811 -1792
		mu 0 4 1506 1520 1519 1507
		f 4 1813 -1807 -1813 -1801
		mu 0 4 1517 1522 1521 1514
		f 4 1814 -1809 -1814 -1800
		mu 0 4 1516 1523 1522 1517
		f 4 -1777 1815 -1798 1816
		mu 0 4 1493 1492 1510 1513
		f 4 -1795 -1817 -1797 1817
		mu 0 4 1509 1493 1513 1512
		f 4 -1781 -1818 -1789 1818
		mu 0 4 1497 1496 1500 1503
		f 4 -1784 -1819 -1788 1819
		mu 0 4 1499 1497 1503 1502
		f 4 1820 1821 1822 1823
		mu 0 4 1524 1525 1526 1527
		f 4 1824 1825 1826 1827
		mu 0 4 1528 1529 1530 1531
		f 4 1828 1829 -1825 1830
		mu 0 4 1532 1533 1529 1528
		f 4 1831 1832 1833 1834
		mu 0 4 1534 1535 1536 1537
		f 4 1835 1836 1837 1838
		mu 0 4 1538 1539 1540 1541
		f 4 -1827 1839 -1821 1840
		mu 0 4 1542 1543 1525 1524
		f 4 1841 1842 -1835 1843
		mu 0 4 1544 1545 1546 1547
		f 4 1844 1845 1846 -1838
		mu 0 4 1548 1549 1550 1551
		f 4 1847 -1831 1848 1849
		mu 0 4 1552 1532 1528 1553
		f 4 -1849 -1828 1850 1851
		mu 0 4 1553 1528 1531 1554
		f 4 -1851 -1841 1852 1853
		mu 0 4 1555 1542 1524 1556
		f 4 -1853 -1824 1854 1855
		mu 0 4 1556 1524 1527 1557
		f 4 -1836 1856 -1850 1857
		mu 0 4 1539 1538 1552 1553
		f 4 -1837 -1858 -1852 1858
		mu 0 4 1540 1539 1553 1554
		f 4 -1845 -1859 -1854 1859
		mu 0 4 1549 1548 1555 1556
		f 4 -1846 -1860 -1856 1860
		mu 0 4 1550 1549 1556 1557
		f 4 1861 -1842 1862 -1822
		mu 0 4 1525 1545 1544 1526
		f 4 1863 -1843 -1862 -1840
		mu 0 4 1543 1546 1545 1525
		f 4 1864 -1832 -1864 -1826
		mu 0 4 1529 1535 1534 1530
		f 4 1865 -1833 -1865 -1830
		mu 0 4 1533 1536 1535 1529
		f 4 1866 1867 1868 1869
		mu 0 4 1558 1559 1560 1561
		f 4 1870 1871 1872 1873
		mu 0 4 1562 1563 1564 1565
		f 4 1874 -1874 1875 1876
		mu 0 4 1566 1562 1565 1567
		f 4 1877 1878 1879 1880
		mu 0 4 1568 1569 1570 1571
		f 4 1881 1882 1883 1884
		mu 0 4 1572 1573 1574 1575
		f 4 1885 -1870 1886 -1872
		mu 0 4 1576 1558 1561 1577
		f 4 1887 -1878 1888 1889
		mu 0 4 1578 1579 1580 1581
		f 4 -1883 1890 1891 1892
		mu 0 4 1582 1583 1584 1585
		f 4 1893 1894 -1875 1895
		mu 0 4 1586 1587 1562 1566
		f 4 1896 1897 -1871 -1895
		mu 0 4 1587 1588 1563 1562
		f 4 1898 1899 -1886 -1898
		mu 0 4 1589 1590 1558 1576
		f 4 1900 1901 -1867 -1900
		mu 0 4 1590 1591 1559 1558
		f 4 1902 -1894 1903 -1885
		mu 0 4 1575 1587 1586 1572
		f 4 1904 -1897 -1903 -1884
		mu 0 4 1574 1588 1587 1575
		f 4 1905 -1899 -1905 -1893
		mu 0 4 1585 1590 1589 1582
		f 4 1906 -1901 -1906 -1892
		mu 0 4 1584 1591 1590 1585
		f 4 -1869 1907 -1890 1908
		mu 0 4 1561 1560 1578 1581
		f 4 -1887 -1909 -1889 1909
		mu 0 4 1577 1561 1581 1580
		f 4 -1873 -1910 -1881 1910
		mu 0 4 1565 1564 1568 1571
		f 4 -1876 -1911 -1880 1911
		mu 0 4 1567 1565 1571 1570
		f 4 1912 1913 1914 1915
		mu 0 4 1592 1593 1594 1595
		f 4 1916 1917 1918 1919
		mu 0 4 1596 1597 1598 1599
		f 4 1920 1921 -1917 1922
		mu 0 4 1600 1601 1597 1596
		f 4 1923 1924 1925 1926
		mu 0 4 1602 1603 1604 1605
		f 4 1927 1928 1929 1930
		mu 0 4 1606 1607 1608 1609
		f 4 -1919 1931 -1913 1932
		mu 0 4 1610 1611 1593 1592
		f 4 1933 1934 -1927 1935
		mu 0 4 1612 1613 1614 1615
		f 4 1936 1937 1938 -1930
		mu 0 4 1616 1617 1618 1619
		f 4 1939 -1923 1940 1941
		mu 0 4 1620 1600 1596 1621
		f 4 -1941 -1920 1942 1943
		mu 0 4 1621 1596 1599 1622
		f 4 -1943 -1933 1944 1945
		mu 0 4 1623 1610 1592 1624
		f 4 -1945 -1916 1946 1947
		mu 0 4 1624 1592 1595 1625
		f 4 -1928 1948 -1942 1949
		mu 0 4 1607 1606 1620 1621
		f 4 -1929 -1950 -1944 1950
		mu 0 4 1608 1607 1621 1622
		f 4 -1937 -1951 -1946 1951
		mu 0 4 1617 1616 1623 1624
		f 4 -1938 -1952 -1948 1952
		mu 0 4 1618 1617 1624 1625
		f 4 1953 -1934 1954 -1914
		mu 0 4 1593 1613 1612 1594
		f 4 1955 -1935 -1954 -1932
		mu 0 4 1611 1614 1613 1593
		f 4 1956 -1924 -1956 -1918
		mu 0 4 1597 1603 1602 1598
		f 4 1957 -1925 -1957 -1922
		mu 0 4 1601 1604 1603 1597
		f 4 1958 1959 1960 1961
		mu 0 4 1626 1627 1628 1629
		f 4 1962 1963 1964 1965
		mu 0 4 1630 1631 1632 1633
		f 4 1966 -1966 1967 1968
		mu 0 4 1634 1630 1633 1635
		f 4 1969 1970 1971 1972
		mu 0 4 1636 1637 1638 1639
		f 4 1973 1974 1975 1976
		mu 0 4 1640 1641 1642 1643
		f 4 1977 -1962 1978 -1964
		mu 0 4 1644 1626 1629 1645
		f 4 1979 -1970 1980 1981
		mu 0 4 1646 1647 1648 1649
		f 4 -1975 1982 1983 1984
		mu 0 4 1650 1651 1652 1653
		f 4 1985 1986 -1967 1987
		mu 0 4 1654 1655 1630 1634
		f 4 1988 1989 -1963 -1987
		mu 0 4 1655 1656 1631 1630
		f 4 1990 1991 -1978 -1990
		mu 0 4 1657 1658 1626 1644
		f 4 1992 1993 -1959 -1992
		mu 0 4 1658 1659 1627 1626
		f 4 1994 -1986 1995 -1977
		mu 0 4 1643 1655 1654 1640
		f 4 1996 -1989 -1995 -1976
		mu 0 4 1642 1656 1655 1643
		f 4 1997 -1991 -1997 -1985
		mu 0 4 1653 1658 1657 1650
		f 4 1998 -1993 -1998 -1984
		mu 0 4 1652 1659 1658 1653
		f 4 -1961 1999 -1982 2000
		mu 0 4 1629 1628 1646 1649
		f 4 -1979 -2001 -1981 2001
		mu 0 4 1645 1629 1649 1648
		f 4 -1965 -2002 -1973 2002
		mu 0 4 1633 1632 1636 1639
		f 4 -1968 -2003 -1972 2003
		mu 0 4 1635 1633 1639 1638
		f 4 2004 2005 2006 2007
		mu 0 4 1660 1661 1662 1663
		f 4 2008 2009 2010 2011
		mu 0 4 1664 1665 1666 1667
		f 4 2012 -2012 2013 2014
		mu 0 4 1668 1664 1667 1669
		f 4 2015 2016 2017 2018
		mu 0 4 1670 1671 1672 1673
		f 4 2019 2020 2021 2022
		mu 0 4 1674 1675 1676 1677
		f 4 2023 -2008 2024 -2010
		mu 0 4 1678 1660 1663 1679
		f 4 2025 -2016 2026 2027
		mu 0 4 1680 1681 1682 1683
		f 4 -2021 2028 2029 2030
		mu 0 4 1684 1685 1686 1687
		f 4 2031 2032 -2013 2033
		mu 0 4 1688 1689 1664 1668
		f 4 2034 2035 -2009 -2033
		mu 0 4 1689 1690 1665 1664
		f 4 2036 2037 -2024 -2036
		mu 0 4 1691 1692 1660 1678
		f 4 2038 2039 -2005 -2038
		mu 0 4 1692 1693 1661 1660
		f 4 2040 -2032 2041 -2023
		mu 0 4 1677 1689 1688 1674
		f 4 2042 -2035 -2041 -2022
		mu 0 4 1676 1690 1689 1677
		f 4 2043 -2037 -2043 -2031
		mu 0 4 1687 1692 1691 1684
		f 4 2044 -2039 -2044 -2030
		mu 0 4 1686 1693 1692 1687
		f 4 -2007 2045 -2028 2046
		mu 0 4 1663 1662 1680 1683
		f 4 -2025 -2047 -2027 2047
		mu 0 4 1679 1663 1683 1682
		f 4 -2011 -2048 -2019 2048
		mu 0 4 1667 1666 1670 1673
		f 4 -2014 -2049 -2018 2049
		mu 0 4 1669 1667 1673 1672
		f 4 2050 2051 2052 2053
		mu 0 4 1694 1695 1696 1697
		f 4 2054 2055 2056 2057
		mu 0 4 1698 1699 1700 1701
		f 4 2058 -2058 2059 2060
		mu 0 4 1702 1698 1701 1703
		f 4 2061 2062 2063 2064
		mu 0 4 1704 1705 1706 1707
		f 4 2065 2066 2067 2068
		mu 0 4 1708 1709 1710 1711
		f 4 2069 -2054 2070 -2056
		mu 0 4 1712 1694 1697 1713
		f 4 2071 -2062 2072 2073
		mu 0 4 1714 1715 1716 1717
		f 4 -2067 2074 2075 2076
		mu 0 4 1718 1719 1720 1721
		f 4 2077 2078 -2059 2079
		mu 0 4 1722 1723 1698 1702
		f 4 2080 2081 -2055 -2079
		mu 0 4 1723 1724 1699 1698
		f 4 2082 2083 -2070 -2082
		mu 0 4 1725 1726 1694 1712
		f 4 2084 2085 -2051 -2084
		mu 0 4 1726 1727 1695 1694
		f 4 2086 -2078 2087 -2069
		mu 0 4 1711 1723 1722 1708
		f 4 2088 -2081 -2087 -2068
		mu 0 4 1710 1724 1723 1711
		f 4 2089 -2083 -2089 -2077
		mu 0 4 1721 1726 1725 1718
		f 4 2090 -2085 -2090 -2076
		mu 0 4 1720 1727 1726 1721
		f 4 -2053 2091 -2074 2092
		mu 0 4 1697 1696 1714 1717
		f 4 -2071 -2093 -2073 2093
		mu 0 4 1713 1697 1717 1716
		f 4 -2057 -2094 -2065 2094
		mu 0 4 1701 1700 1704 1707
		f 4 -2060 -2095 -2064 2095
		mu 0 4 1703 1701 1707 1706
		f 4 2096 2097 2098 2099
		mu 0 4 1728 1729 1730 1731
		f 4 2100 2101 2102 2103
		mu 0 4 1732 1733 1734 1735
		f 4 2104 -2104 2105 2106
		mu 0 4 1736 1732 1735 1737
		f 4 2107 2108 2109 2110
		mu 0 4 1738 1739 1740 1741
		f 4 2111 2112 2113 2114
		mu 0 4 1742 1743 1744 1745
		f 4 2115 -2100 2116 -2102
		mu 0 4 1746 1728 1731 1747
		f 4 2117 -2108 2118 2119
		mu 0 4 1748 1749 1750 1751
		f 4 -2113 2120 2121 2122
		mu 0 4 1752 1753 1754 1755
		f 4 2123 2124 -2105 2125
		mu 0 4 1756 1757 1732 1736
		f 4 2126 2127 -2101 -2125
		mu 0 4 1757 1758 1733 1732
		f 4 2128 2129 -2116 -2128
		mu 0 4 1759 1760 1728 1746
		f 4 2130 2131 -2097 -2130
		mu 0 4 1760 1761 1729 1728
		f 4 2132 -2124 2133 -2115
		mu 0 4 1745 1757 1756 1742
		f 4 2134 -2127 -2133 -2114
		mu 0 4 1744 1758 1757 1745
		f 4 2135 -2129 -2135 -2123
		mu 0 4 1755 1760 1759 1752
		f 4 2136 -2131 -2136 -2122
		mu 0 4 1754 1761 1760 1755
		f 4 -2099 2137 -2120 2138
		mu 0 4 1731 1730 1748 1751
		f 4 -2117 -2139 -2119 2139
		mu 0 4 1747 1731 1751 1750
		f 4 -2103 -2140 -2111 2140
		mu 0 4 1735 1734 1738 1741
		f 4 -2106 -2141 -2110 2141
		mu 0 4 1737 1735 1741 1740
		f 4 2142 2143 2144 2145
		mu 0 4 1762 1763 1764 1765
		f 4 2146 2147 2148 2149
		mu 0 4 1766 1767 1768 1769
		f 4 2150 2151 -2147 2152
		mu 0 4 1770 1771 1767 1766
		f 4 2153 2154 2155 2156
		mu 0 4 1772 1773 1774 1775
		f 4 2157 2158 2159 2160
		mu 0 4 1776 1777 1778 1779
		f 4 -2149 2161 -2143 2162
		mu 0 4 1780 1781 1763 1762
		f 4 2163 2164 -2157 2165
		mu 0 4 1782 1783 1784 1785
		f 4 2166 2167 2168 -2160
		mu 0 4 1786 1787 1788 1789
		f 4 2169 -2153 2170 2171
		mu 0 4 1790 1770 1766 1791
		f 4 -2171 -2150 2172 2173
		mu 0 4 1791 1766 1769 1792
		f 4 -2173 -2163 2174 2175
		mu 0 4 1793 1780 1762 1794
		f 4 -2175 -2146 2176 2177
		mu 0 4 1794 1762 1765 1795
		f 4 -2158 2178 -2172 2179
		mu 0 4 1777 1776 1790 1791
		f 4 -2159 -2180 -2174 2180
		mu 0 4 1778 1777 1791 1792
		f 4 -2167 -2181 -2176 2181
		mu 0 4 1787 1786 1793 1794
		f 4 -2168 -2182 -2178 2182
		mu 0 4 1788 1787 1794 1795
		f 4 2183 -2164 2184 -2144
		mu 0 4 1763 1783 1782 1764
		f 4 2185 -2165 -2184 -2162
		mu 0 4 1781 1784 1783 1763
		f 4 2186 -2154 -2186 -2148
		mu 0 4 1767 1773 1772 1768
		f 4 2187 -2155 -2187 -2152
		mu 0 4 1771 1774 1773 1767
		f 4 2188 2189 2190 2191
		mu 0 4 1796 1797 1798 1799
		f 4 2192 2193 2194 2195
		mu 0 4 1800 1801 1802 1803
		f 4 2196 -2196 2197 2198
		mu 0 4 1804 1800 1803 1805
		f 4 2199 2200 2201 2202
		mu 0 4 1806 1807 1808 1809
		f 4 2203 2204 2205 2206
		mu 0 4 1810 1811 1812 1813
		f 4 2207 -2192 2208 -2194
		mu 0 4 1814 1796 1799 1815
		f 4 2209 -2200 2210 2211
		mu 0 4 1816 1817 1818 1819
		f 4 -2205 2212 2213 2214
		mu 0 4 1820 1821 1822 1823;
	setAttr ".fc[1000:1499]"
		f 4 2215 2216 -2197 2217
		mu 0 4 1824 1825 1800 1804
		f 4 2218 2219 -2193 -2217
		mu 0 4 1825 1826 1801 1800
		f 4 2220 2221 -2208 -2220
		mu 0 4 1827 1828 1796 1814
		f 4 2222 2223 -2189 -2222
		mu 0 4 1828 1829 1797 1796
		f 4 2224 -2216 2225 -2207
		mu 0 4 1813 1825 1824 1810
		f 4 2226 -2219 -2225 -2206
		mu 0 4 1812 1826 1825 1813
		f 4 2227 -2221 -2227 -2215
		mu 0 4 1823 1828 1827 1820
		f 4 2228 -2223 -2228 -2214
		mu 0 4 1822 1829 1828 1823
		f 4 -2191 2229 -2212 2230
		mu 0 4 1799 1798 1816 1819
		f 4 -2209 -2231 -2211 2231
		mu 0 4 1815 1799 1819 1818
		f 4 -2195 -2232 -2203 2232
		mu 0 4 1803 1802 1806 1809
		f 4 -2198 -2233 -2202 2233
		mu 0 4 1805 1803 1809 1808
		f 4 2234 2235 2236 2237
		mu 0 4 1830 1831 1832 1833
		f 4 2238 2239 2240 2241
		mu 0 4 1834 1835 1836 1837
		f 4 2242 -2242 2243 2244
		mu 0 4 1838 1834 1837 1839
		f 4 2245 2246 2247 2248
		mu 0 4 1840 1841 1842 1843
		f 4 2249 2250 2251 2252
		mu 0 4 1844 1845 1846 1847
		f 4 2253 -2238 2254 -2240
		mu 0 4 1848 1830 1833 1849
		f 4 2255 -2246 2256 2257
		mu 0 4 1850 1851 1852 1853
		f 4 -2251 2258 2259 2260
		mu 0 4 1854 1855 1856 1857
		f 4 2261 2262 -2243 2263
		mu 0 4 1858 1859 1834 1838
		f 4 2264 2265 -2239 -2263
		mu 0 4 1859 1860 1835 1834
		f 4 2266 2267 -2254 -2266
		mu 0 4 1861 1862 1830 1848
		f 4 2268 2269 -2235 -2268
		mu 0 4 1862 1863 1831 1830
		f 4 2270 -2262 2271 -2253
		mu 0 4 1847 1859 1858 1844
		f 4 2272 -2265 -2271 -2252
		mu 0 4 1846 1860 1859 1847
		f 4 2273 -2267 -2273 -2261
		mu 0 4 1857 1862 1861 1854
		f 4 2274 -2269 -2274 -2260
		mu 0 4 1856 1863 1862 1857
		f 4 -2237 2275 -2258 2276
		mu 0 4 1833 1832 1850 1853
		f 4 -2255 -2277 -2257 2277
		mu 0 4 1849 1833 1853 1852
		f 4 -2241 -2278 -2249 2278
		mu 0 4 1837 1836 1840 1843
		f 4 -2244 -2279 -2248 2279
		mu 0 4 1839 1837 1843 1842
		f 4 2280 2281 2282 2283
		mu 0 4 1864 1865 1866 1867
		f 4 2284 2285 2286 2287
		mu 0 4 1868 1869 1870 1871
		f 4 2288 2289 -2285 2290
		mu 0 4 1872 1873 1869 1868
		f 4 2291 2292 2293 2294
		mu 0 4 1874 1875 1876 1877
		f 4 2295 2296 2297 2298
		mu 0 4 1878 1879 1880 1881
		f 4 -2287 2299 -2281 2300
		mu 0 4 1882 1883 1865 1864
		f 4 2301 2302 -2295 2303
		mu 0 4 1884 1885 1886 1887
		f 4 2304 2305 2306 -2298
		mu 0 4 1888 1889 1890 1891
		f 4 2307 -2291 2308 2309
		mu 0 4 1892 1872 1868 1893
		f 4 -2309 -2288 2310 2311
		mu 0 4 1893 1868 1871 1894
		f 4 -2311 -2301 2312 2313
		mu 0 4 1895 1882 1864 1896
		f 4 -2313 -2284 2314 2315
		mu 0 4 1896 1864 1867 1897
		f 4 -2296 2316 -2310 2317
		mu 0 4 1879 1878 1892 1893
		f 4 -2297 -2318 -2312 2318
		mu 0 4 1880 1879 1893 1894
		f 4 -2305 -2319 -2314 2319
		mu 0 4 1889 1888 1895 1896
		f 4 -2306 -2320 -2316 2320
		mu 0 4 1890 1889 1896 1897
		f 4 2321 -2302 2322 -2282
		mu 0 4 1865 1885 1884 1866
		f 4 2323 -2303 -2322 -2300
		mu 0 4 1883 1886 1885 1865
		f 4 2324 -2292 -2324 -2286
		mu 0 4 1869 1875 1874 1870
		f 4 2325 -2293 -2325 -2290
		mu 0 4 1873 1876 1875 1869
		f 4 2326 2327 2328 2329
		mu 0 4 1898 1899 1900 1901
		f 4 2330 2331 2332 2333
		mu 0 4 1902 1903 1904 1905
		f 4 2334 -2334 2335 2336
		mu 0 4 1906 1902 1905 1907
		f 4 2337 2338 2339 2340
		mu 0 4 1908 1909 1910 1911
		f 4 2341 2342 2343 2344
		mu 0 4 1912 1913 1914 1915
		f 4 2345 -2330 2346 -2332
		mu 0 4 1916 1898 1901 1917
		f 4 2347 -2338 2348 2349
		mu 0 4 1918 1919 1920 1921
		f 4 -2343 2350 2351 2352
		mu 0 4 1922 1923 1924 1925
		f 4 2353 2354 -2335 2355
		mu 0 4 1926 1927 1902 1906
		f 4 2356 2357 -2331 -2355
		mu 0 4 1927 1928 1903 1902
		f 4 2358 2359 -2346 -2358
		mu 0 4 1929 1930 1898 1916
		f 4 2360 2361 -2327 -2360
		mu 0 4 1930 1931 1899 1898
		f 4 2362 -2354 2363 -2345
		mu 0 4 1915 1927 1926 1912
		f 4 2364 -2357 -2363 -2344
		mu 0 4 1914 1928 1927 1915
		f 4 2365 -2359 -2365 -2353
		mu 0 4 1925 1930 1929 1922
		f 4 2366 -2361 -2366 -2352
		mu 0 4 1924 1931 1930 1925
		f 4 -2329 2367 -2350 2368
		mu 0 4 1901 1900 1918 1921
		f 4 -2347 -2369 -2349 2369
		mu 0 4 1917 1901 1921 1920
		f 4 -2333 -2370 -2341 2370
		mu 0 4 1905 1904 1908 1911
		f 4 -2336 -2371 -2340 2371
		mu 0 4 1907 1905 1911 1910
		f 4 2372 2373 2374 2375
		mu 0 4 1932 1933 1934 1935
		f 4 2376 2377 2378 2379
		mu 0 4 1936 1937 1938 1939
		f 4 2380 2381 -2377 2382
		mu 0 4 1940 1941 1937 1936
		f 4 2383 2384 2385 2386
		mu 0 4 1942 1943 1944 1945
		f 4 2387 2388 2389 2390
		mu 0 4 1946 1947 1948 1949
		f 4 -2379 2391 -2373 2392
		mu 0 4 1950 1951 1933 1932
		f 4 2393 2394 -2387 2395
		mu 0 4 1952 1953 1954 1955
		f 4 2396 2397 2398 -2390
		mu 0 4 1956 1957 1958 1959
		f 4 2399 -2383 2400 2401
		mu 0 4 1960 1940 1936 1961
		f 4 -2401 -2380 2402 2403
		mu 0 4 1961 1936 1939 1962
		f 4 -2403 -2393 2404 2405
		mu 0 4 1963 1950 1932 1964
		f 4 -2405 -2376 2406 2407
		mu 0 4 1964 1932 1935 1965
		f 4 -2388 2408 -2402 2409
		mu 0 4 1947 1946 1960 1961
		f 4 -2389 -2410 -2404 2410
		mu 0 4 1948 1947 1961 1962
		f 4 -2397 -2411 -2406 2411
		mu 0 4 1957 1956 1963 1964
		f 4 -2398 -2412 -2408 2412
		mu 0 4 1958 1957 1964 1965
		f 4 2413 -2394 2414 -2374
		mu 0 4 1933 1953 1952 1934
		f 4 2415 -2395 -2414 -2392
		mu 0 4 1951 1954 1953 1933
		f 4 2416 -2384 -2416 -2378
		mu 0 4 1937 1943 1942 1938
		f 4 2417 -2385 -2417 -2382
		mu 0 4 1941 1944 1943 1937
		f 4 2418 2419 2420 2421
		mu 0 4 1966 1967 1968 1969
		f 4 2422 2423 2424 2425
		mu 0 4 1970 1971 1972 1973
		f 4 2426 2427 -2423 2428
		mu 0 4 1974 1975 1971 1970
		f 4 2429 2430 2431 2432
		mu 0 4 1976 1977 1978 1979
		f 4 2433 2434 2435 2436
		mu 0 4 1980 1981 1982 1983
		f 4 -2425 2437 -2419 2438
		mu 0 4 1984 1985 1967 1966
		f 4 2439 2440 -2433 2441
		mu 0 4 1986 1987 1988 1989
		f 4 2442 2443 2444 -2436
		mu 0 4 1990 1991 1992 1993
		f 4 2445 -2429 2446 2447
		mu 0 4 1994 1974 1970 1995
		f 4 -2447 -2426 2448 2449
		mu 0 4 1995 1970 1973 1996
		f 4 -2449 -2439 2450 2451
		mu 0 4 1997 1984 1966 1998
		f 4 -2451 -2422 2452 2453
		mu 0 4 1998 1966 1969 1999
		f 4 -2434 2454 -2448 2455
		mu 0 4 1981 1980 1994 1995
		f 4 -2435 -2456 -2450 2456
		mu 0 4 1982 1981 1995 1996
		f 4 -2443 -2457 -2452 2457
		mu 0 4 1991 1990 1997 1998
		f 4 -2444 -2458 -2454 2458
		mu 0 4 1992 1991 1998 1999
		f 4 2459 -2440 2460 -2420
		mu 0 4 1967 1987 1986 1968
		f 4 2461 -2441 -2460 -2438
		mu 0 4 1985 1988 1987 1967
		f 4 2462 -2430 -2462 -2424
		mu 0 4 1971 1977 1976 1972
		f 4 2463 -2431 -2463 -2428
		mu 0 4 1975 1978 1977 1971
		f 4 2464 2465 2466 2467
		mu 0 4 2000 2001 2002 2003
		f 4 2468 2469 2470 2471
		mu 0 4 2004 2005 2006 2007
		f 4 2472 -2472 2473 2474
		mu 0 4 2008 2004 2007 2009
		f 4 2475 2476 2477 2478
		mu 0 4 2010 2011 2012 2013
		f 4 2479 2480 2481 2482
		mu 0 4 2014 2015 2016 2017
		f 4 2483 -2468 2484 -2470
		mu 0 4 2018 2000 2003 2019
		f 4 2485 -2476 2486 2487
		mu 0 4 2020 2021 2022 2023
		f 4 -2481 2488 2489 2490
		mu 0 4 2024 2025 2026 2027
		f 4 2491 2492 -2473 2493
		mu 0 4 2028 2029 2004 2008
		f 4 2494 2495 -2469 -2493
		mu 0 4 2029 2030 2005 2004
		f 4 2496 2497 -2484 -2496
		mu 0 4 2031 2032 2000 2018
		f 4 2498 2499 -2465 -2498
		mu 0 4 2032 2033 2001 2000
		f 4 2500 -2492 2501 -2483
		mu 0 4 2017 2029 2028 2014
		f 4 2502 -2495 -2501 -2482
		mu 0 4 2016 2030 2029 2017
		f 4 2503 -2497 -2503 -2491
		mu 0 4 2027 2032 2031 2024
		f 4 2504 -2499 -2504 -2490
		mu 0 4 2026 2033 2032 2027
		f 4 -2467 2505 -2488 2506
		mu 0 4 2003 2002 2020 2023
		f 4 -2485 -2507 -2487 2507
		mu 0 4 2019 2003 2023 2022
		f 4 -2471 -2508 -2479 2508
		mu 0 4 2007 2006 2010 2013
		f 4 -2474 -2509 -2478 2509
		mu 0 4 2009 2007 2013 2012
		f 4 2510 2511 2512 2513
		mu 0 4 2034 2035 2036 2037
		f 4 2514 2515 2516 2517
		mu 0 4 2038 2039 2040 2041
		f 4 2518 2519 -2515 2520
		mu 0 4 2042 2043 2039 2038
		f 4 2521 2522 2523 2524
		mu 0 4 2044 2045 2046 2047
		f 4 2525 2526 2527 2528
		mu 0 4 2048 2049 2050 2051
		f 4 -2517 2529 -2511 2530
		mu 0 4 2052 2053 2035 2034
		f 4 2531 2532 -2525 2533
		mu 0 4 2054 2055 2056 2057
		f 4 2534 2535 2536 -2528
		mu 0 4 2058 2059 2060 2061
		f 4 2537 -2521 2538 2539
		mu 0 4 2062 2042 2038 2063
		f 4 -2539 -2518 2540 2541
		mu 0 4 2063 2038 2041 2064
		f 4 -2541 -2531 2542 2543
		mu 0 4 2065 2052 2034 2066
		f 4 -2543 -2514 2544 2545
		mu 0 4 2066 2034 2037 2067
		f 4 -2526 2546 -2540 2547
		mu 0 4 2049 2048 2062 2063
		f 4 -2527 -2548 -2542 2548
		mu 0 4 2050 2049 2063 2064
		f 4 -2535 -2549 -2544 2549
		mu 0 4 2059 2058 2065 2066
		f 4 -2536 -2550 -2546 2550
		mu 0 4 2060 2059 2066 2067
		f 4 2551 -2532 2552 -2512
		mu 0 4 2035 2055 2054 2036
		f 4 2553 -2533 -2552 -2530
		mu 0 4 2053 2056 2055 2035
		f 4 2554 -2522 -2554 -2516
		mu 0 4 2039 2045 2044 2040
		f 4 2555 -2523 -2555 -2520
		mu 0 4 2043 2046 2045 2039
		f 4 2556 2557 2558 2559
		mu 0 4 2068 2069 2070 2071
		f 4 2560 2561 2562 2563
		mu 0 4 2072 2073 2074 2075
		f 4 2564 -2564 2565 2566
		mu 0 4 2076 2072 2075 2077
		f 4 2567 2568 2569 2570
		mu 0 4 2078 2079 2080 2081
		f 4 2571 2572 2573 2574
		mu 0 4 2082 2083 2084 2085
		f 4 2575 -2560 2576 -2562
		mu 0 4 2086 2068 2071 2087
		f 4 2577 -2568 2578 2579
		mu 0 4 2088 2089 2090 2091
		f 4 -2573 2580 2581 2582
		mu 0 4 2092 2093 2094 2095
		f 4 2583 2584 -2565 2585
		mu 0 4 2096 2097 2072 2076
		f 4 2586 2587 -2561 -2585
		mu 0 4 2097 2098 2073 2072
		f 4 2588 2589 -2576 -2588
		mu 0 4 2099 2100 2068 2086
		f 4 2590 2591 -2557 -2590
		mu 0 4 2100 2101 2069 2068
		f 4 2592 -2584 2593 -2575
		mu 0 4 2085 2097 2096 2082
		f 4 2594 -2587 -2593 -2574
		mu 0 4 2084 2098 2097 2085
		f 4 2595 -2589 -2595 -2583
		mu 0 4 2095 2100 2099 2092
		f 4 2596 -2591 -2596 -2582
		mu 0 4 2094 2101 2100 2095
		f 4 -2559 2597 -2580 2598
		mu 0 4 2071 2070 2088 2091
		f 4 -2577 -2599 -2579 2599
		mu 0 4 2087 2071 2091 2090
		f 4 -2563 -2600 -2571 2600
		mu 0 4 2075 2074 2078 2081
		f 4 -2566 -2601 -2570 2601
		mu 0 4 2077 2075 2081 2080
		f 4 2602 2603 2604 2605
		mu 0 4 2102 2103 2104 2105
		f 4 2606 2607 2608 2609
		mu 0 4 2106 2107 2108 2109
		f 4 2610 -2610 2611 2612
		mu 0 4 2110 2106 2109 2111
		f 4 2613 2614 2615 2616
		mu 0 4 2112 2113 2114 2115
		f 4 2617 2618 2619 2620
		mu 0 4 2116 2117 2118 2119
		f 4 2621 -2606 2622 -2608
		mu 0 4 2120 2102 2105 2121
		f 4 2623 -2614 2624 2625
		mu 0 4 2122 2123 2124 2125
		f 4 -2619 2626 2627 2628
		mu 0 4 2126 2127 2128 2129
		f 4 2629 2630 -2611 2631
		mu 0 4 2130 2131 2106 2110
		f 4 2632 2633 -2607 -2631
		mu 0 4 2131 2132 2107 2106
		f 4 2634 2635 -2622 -2634
		mu 0 4 2133 2134 2102 2120
		f 4 2636 2637 -2603 -2636
		mu 0 4 2134 2135 2103 2102
		f 4 2638 -2630 2639 -2621
		mu 0 4 2119 2131 2130 2116
		f 4 2640 -2633 -2639 -2620
		mu 0 4 2118 2132 2131 2119
		f 4 2641 -2635 -2641 -2629
		mu 0 4 2129 2134 2133 2126
		f 4 2642 -2637 -2642 -2628
		mu 0 4 2128 2135 2134 2129
		f 4 -2605 2643 -2626 2644
		mu 0 4 2105 2104 2122 2125
		f 4 -2623 -2645 -2625 2645
		mu 0 4 2121 2105 2125 2124
		f 4 -2609 -2646 -2617 2646
		mu 0 4 2109 2108 2112 2115
		f 4 -2612 -2647 -2616 2647
		mu 0 4 2111 2109 2115 2114
		f 4 2648 2649 2650 2651
		mu 0 4 2136 2137 2138 2139
		f 4 2652 2653 2654 2655
		mu 0 4 2140 2141 2142 2143
		f 4 2656 2657 -2653 2658
		mu 0 4 2144 2145 2141 2140
		f 4 2659 2660 2661 2662
		mu 0 4 2146 2147 2148 2149
		f 4 2663 2664 2665 2666
		mu 0 4 2150 2151 2152 2153
		f 4 -2655 2667 -2649 2668
		mu 0 4 2154 2155 2137 2136
		f 4 2669 2670 -2663 2671
		mu 0 4 2156 2157 2158 2159
		f 4 2672 2673 2674 -2666
		mu 0 4 2160 2161 2162 2163
		f 4 2675 -2659 2676 2677
		mu 0 4 2164 2144 2140 2165
		f 4 -2677 -2656 2678 2679
		mu 0 4 2165 2140 2143 2166
		f 4 -2679 -2669 2680 2681
		mu 0 4 2167 2154 2136 2168
		f 4 -2681 -2652 2682 2683
		mu 0 4 2168 2136 2139 2169
		f 4 -2664 2684 -2678 2685
		mu 0 4 2151 2150 2164 2165
		f 4 -2665 -2686 -2680 2686
		mu 0 4 2152 2151 2165 2166
		f 4 -2673 -2687 -2682 2687
		mu 0 4 2161 2160 2167 2168
		f 4 -2674 -2688 -2684 2688
		mu 0 4 2162 2161 2168 2169
		f 4 2689 -2670 2690 -2650
		mu 0 4 2137 2157 2156 2138
		f 4 2691 -2671 -2690 -2668
		mu 0 4 2155 2158 2157 2137
		f 4 2692 -2660 -2692 -2654
		mu 0 4 2141 2147 2146 2142
		f 4 2693 -2661 -2693 -2658
		mu 0 4 2145 2148 2147 2141
		f 4 2694 2695 2696 2697
		mu 0 4 2170 2171 2172 2173
		f 4 2698 2699 2700 2701
		mu 0 4 2174 2175 2176 2177
		f 4 2702 -2702 2703 2704
		mu 0 4 2178 2174 2177 2179
		f 4 2705 2706 2707 2708
		mu 0 4 2180 2181 2182 2183
		f 4 2709 2710 2711 2712
		mu 0 4 2184 2185 2186 2187
		f 4 2713 -2698 2714 -2700
		mu 0 4 2188 2170 2173 2189
		f 4 2715 -2706 2716 2717
		mu 0 4 2190 2191 2192 2193
		f 4 -2711 2718 2719 2720
		mu 0 4 2194 2195 2196 2197
		f 4 2721 2722 -2703 2723
		mu 0 4 2198 2199 2174 2178
		f 4 2724 2725 -2699 -2723
		mu 0 4 2199 2200 2175 2174
		f 4 2726 2727 -2714 -2726
		mu 0 4 2201 2202 2170 2188
		f 4 2728 2729 -2695 -2728
		mu 0 4 2202 2203 2171 2170
		f 4 2730 -2722 2731 -2713
		mu 0 4 2187 2199 2198 2184
		f 4 2732 -2725 -2731 -2712
		mu 0 4 2186 2200 2199 2187
		f 4 2733 -2727 -2733 -2721
		mu 0 4 2197 2202 2201 2194
		f 4 2734 -2729 -2734 -2720
		mu 0 4 2196 2203 2202 2197
		f 4 -2697 2735 -2718 2736
		mu 0 4 2173 2172 2190 2193
		f 4 -2715 -2737 -2717 2737
		mu 0 4 2189 2173 2193 2192
		f 4 -2701 -2738 -2709 2738
		mu 0 4 2177 2176 2180 2183
		f 4 -2704 -2739 -2708 2739
		mu 0 4 2179 2177 2183 2182
		f 4 2740 2741 2742 2743
		mu 0 4 2204 2205 2206 2207
		f 4 2744 2745 2746 2747
		mu 0 4 2208 2209 2210 2211
		f 4 2748 -2748 2749 2750
		mu 0 4 2212 2208 2211 2213
		f 4 2751 2752 2753 2754
		mu 0 4 2214 2215 2216 2217
		f 4 2755 2756 2757 2758
		mu 0 4 2218 2219 2220 2221
		f 4 2759 -2744 2760 -2746
		mu 0 4 2222 2204 2207 2223
		f 4 2761 -2752 2762 2763
		mu 0 4 2224 2225 2226 2227
		f 4 -2757 2764 2765 2766
		mu 0 4 2228 2229 2230 2231
		f 4 2767 2768 -2749 2769
		mu 0 4 2232 2233 2208 2212
		f 4 2770 2771 -2745 -2769
		mu 0 4 2233 2234 2209 2208
		f 4 2772 2773 -2760 -2772
		mu 0 4 2235 2236 2204 2222
		f 4 2774 2775 -2741 -2774
		mu 0 4 2236 2237 2205 2204
		f 4 2776 -2768 2777 -2759
		mu 0 4 2221 2233 2232 2218
		f 4 2778 -2771 -2777 -2758
		mu 0 4 2220 2234 2233 2221
		f 4 2779 -2773 -2779 -2767
		mu 0 4 2231 2236 2235 2228
		f 4 2780 -2775 -2780 -2766
		mu 0 4 2230 2237 2236 2231
		f 4 -2743 2781 -2764 2782
		mu 0 4 2207 2206 2224 2227
		f 4 -2761 -2783 -2763 2783
		mu 0 4 2223 2207 2227 2226
		f 4 -2747 -2784 -2755 2784
		mu 0 4 2211 2210 2214 2217
		f 4 -2750 -2785 -2754 2785
		mu 0 4 2213 2211 2217 2216
		f 4 2786 2787 2788 2789
		mu 0 4 2238 2239 2240 2241
		f 4 2790 2791 2792 2793
		mu 0 4 2242 2243 2244 2245
		f 4 2794 2795 -2791 2796
		mu 0 4 2246 2247 2243 2242
		f 4 2797 2798 2799 2800
		mu 0 4 2248 2249 2250 2251
		f 4 2801 2802 2803 2804
		mu 0 4 2252 2253 2254 2255
		f 4 -2793 2805 -2787 2806
		mu 0 4 2256 2257 2239 2238
		f 4 2807 2808 -2801 2809
		mu 0 4 2258 2259 2260 2261
		f 4 2810 2811 2812 -2804
		mu 0 4 2262 2263 2264 2265
		f 4 2813 -2797 2814 2815
		mu 0 4 2266 2246 2242 2267
		f 4 -2815 -2794 2816 2817
		mu 0 4 2267 2242 2245 2268
		f 4 -2817 -2807 2818 2819
		mu 0 4 2269 2256 2238 2270
		f 4 -2819 -2790 2820 2821
		mu 0 4 2270 2238 2241 2271
		f 4 -2802 2822 -2816 2823
		mu 0 4 2253 2252 2266 2267
		f 4 -2803 -2824 -2818 2824
		mu 0 4 2254 2253 2267 2268
		f 4 -2811 -2825 -2820 2825
		mu 0 4 2263 2262 2269 2270
		f 4 -2812 -2826 -2822 2826
		mu 0 4 2264 2263 2270 2271
		f 4 2827 -2808 2828 -2788
		mu 0 4 2239 2259 2258 2240
		f 4 2829 -2809 -2828 -2806
		mu 0 4 2257 2260 2259 2239
		f 4 2830 -2798 -2830 -2792
		mu 0 4 2243 2249 2248 2244
		f 4 2831 -2799 -2831 -2796
		mu 0 4 2247 2250 2249 2243
		f 4 2832 2833 2834 2835
		mu 0 4 2272 2273 2274 2275
		f 4 2836 2837 2838 2839
		mu 0 4 2276 2277 2278 2279
		f 4 2840 2841 -2837 2842
		mu 0 4 2280 2281 2277 2276
		f 4 2843 2844 2845 2846
		mu 0 4 2282 2283 2284 2285
		f 4 2847 2848 2849 2850
		mu 0 4 2286 2287 2288 2289
		f 4 -2839 2851 -2833 2852
		mu 0 4 2290 2291 2273 2272
		f 4 2853 2854 -2847 2855
		mu 0 4 2292 2293 2294 2295
		f 4 2856 2857 2858 -2850
		mu 0 4 2296 2297 2298 2299
		f 4 2859 -2843 2860 2861
		mu 0 4 2300 2280 2276 2301
		f 4 -2861 -2840 2862 2863
		mu 0 4 2301 2276 2279 2302
		f 4 -2863 -2853 2864 2865
		mu 0 4 2303 2290 2272 2304
		f 4 -2865 -2836 2866 2867
		mu 0 4 2304 2272 2275 2305
		f 4 -2848 2868 -2862 2869
		mu 0 4 2287 2286 2300 2301
		f 4 -2849 -2870 -2864 2870
		mu 0 4 2288 2287 2301 2302
		f 4 -2857 -2871 -2866 2871
		mu 0 4 2297 2296 2303 2304
		f 4 -2858 -2872 -2868 2872
		mu 0 4 2298 2297 2304 2305
		f 4 2873 -2854 2874 -2834
		mu 0 4 2273 2293 2292 2274
		f 4 2875 -2855 -2874 -2852
		mu 0 4 2291 2294 2293 2273
		f 4 2876 -2844 -2876 -2838
		mu 0 4 2277 2283 2282 2278
		f 4 2877 -2845 -2877 -2842
		mu 0 4 2281 2284 2283 2277
		f 4 2878 2879 2880 2881
		mu 0 4 2306 2307 2308 2309
		f 4 2882 2883 2884 2885
		mu 0 4 2310 2311 2312 2313
		f 4 2886 2887 -2883 2888
		mu 0 4 2314 2315 2311 2310
		f 4 2889 2890 2891 2892
		mu 0 4 2316 2317 2318 2319
		f 4 2893 2894 2895 2896
		mu 0 4 2320 2321 2322 2323
		f 4 -2885 2897 -2879 2898
		mu 0 4 2324 2325 2307 2306
		f 4 2899 2900 -2893 2901
		mu 0 4 2326 2327 2328 2329
		f 4 2902 2903 2904 -2896
		mu 0 4 2330 2331 2332 2333
		f 4 2905 -2889 2906 2907
		mu 0 4 2334 2314 2310 2335
		f 4 -2907 -2886 2908 2909
		mu 0 4 2335 2310 2313 2336
		f 4 -2909 -2899 2910 2911
		mu 0 4 2337 2324 2306 2338
		f 4 -2911 -2882 2912 2913
		mu 0 4 2338 2306 2309 2339
		f 4 -2894 2914 -2908 2915
		mu 0 4 2321 2320 2334 2335
		f 4 -2895 -2916 -2910 2916
		mu 0 4 2322 2321 2335 2336
		f 4 -2903 -2917 -2912 2917
		mu 0 4 2331 2330 2337 2338
		f 4 -2904 -2918 -2914 2918
		mu 0 4 2332 2331 2338 2339
		f 4 2919 -2900 2920 -2880
		mu 0 4 2307 2327 2326 2308
		f 4 2921 -2901 -2920 -2898
		mu 0 4 2325 2328 2327 2307
		f 4 2922 -2890 -2922 -2884
		mu 0 4 2311 2317 2316 2312
		f 4 2923 -2891 -2923 -2888
		mu 0 4 2315 2318 2317 2311
		f 4 2924 2925 2926 2927
		mu 0 4 2340 2341 2342 2343
		f 4 2928 2929 2930 2931
		mu 0 4 2344 2345 2346 2347
		f 4 2932 -2932 2933 2934
		mu 0 4 2348 2344 2347 2349
		f 4 2935 2936 2937 2938
		mu 0 4 2350 2351 2352 2353
		f 4 2939 2940 2941 2942
		mu 0 4 2354 2355 2356 2357
		f 4 2943 -2928 2944 -2930
		mu 0 4 2358 2340 2343 2359
		f 4 2945 -2936 2946 2947
		mu 0 4 2360 2361 2362 2363
		f 4 -2941 2948 2949 2950
		mu 0 4 2364 2365 2366 2367
		f 4 2951 2952 -2933 2953
		mu 0 4 2368 2369 2344 2348
		f 4 2954 2955 -2929 -2953
		mu 0 4 2369 2370 2345 2344
		f 4 2956 2957 -2944 -2956
		mu 0 4 2371 2372 2340 2358
		f 4 2958 2959 -2925 -2958
		mu 0 4 2372 2373 2341 2340
		f 4 2960 -2952 2961 -2943
		mu 0 4 2357 2369 2368 2354
		f 4 2962 -2955 -2961 -2942
		mu 0 4 2356 2370 2369 2357
		f 4 2963 -2957 -2963 -2951
		mu 0 4 2367 2372 2371 2364
		f 4 2964 -2959 -2964 -2950
		mu 0 4 2366 2373 2372 2367
		f 4 -2927 2965 -2948 2966
		mu 0 4 2343 2342 2360 2363
		f 4 -2945 -2967 -2947 2967
		mu 0 4 2359 2343 2363 2362
		f 4 -2931 -2968 -2939 2968
		mu 0 4 2347 2346 2350 2353
		f 4 -2934 -2969 -2938 2969
		mu 0 4 2349 2347 2353 2352
		f 4 2970 2971 2972 2973
		mu 0 4 2374 2375 2376 2377
		f 4 2974 2975 2976 2977
		mu 0 4 2378 2379 2380 2381
		f 4 2978 -2978 2979 2980
		mu 0 4 2382 2378 2381 2383
		f 4 2981 2982 2983 2984
		mu 0 4 2384 2385 2386 2387
		f 4 2985 2986 2987 2988
		mu 0 4 2388 2389 2390 2391
		f 4 2989 -2974 2990 -2976
		mu 0 4 2392 2374 2377 2393
		f 4 2991 -2982 2992 2993
		mu 0 4 2394 2395 2396 2397
		f 4 -2987 2994 2995 2996
		mu 0 4 2398 2399 2400 2401
		f 4 2997 2998 -2979 2999
		mu 0 4 2402 2403 2378 2382
		f 4 3000 3001 -2975 -2999
		mu 0 4 2403 2404 2379 2378
		f 4 3002 3003 -2990 -3002
		mu 0 4 2405 2406 2374 2392
		f 4 3004 3005 -2971 -3004
		mu 0 4 2406 2407 2375 2374
		f 4 3006 -2998 3007 -2989
		mu 0 4 2391 2403 2402 2388
		f 4 3008 -3001 -3007 -2988
		mu 0 4 2390 2404 2403 2391
		f 4 3009 -3003 -3009 -2997
		mu 0 4 2401 2406 2405 2398
		f 4 3010 -3005 -3010 -2996
		mu 0 4 2400 2407 2406 2401
		f 4 -2973 3011 -2994 3012
		mu 0 4 2377 2376 2394 2397
		f 4 -2991 -3013 -2993 3013
		mu 0 4 2393 2377 2397 2396
		f 4 -2977 -3014 -2985 3014
		mu 0 4 2381 2380 2384 2387
		f 4 -2980 -3015 -2984 3015
		mu 0 4 2383 2381 2387 2386
		f 4 3016 3017 3018 3019
		mu 0 4 2408 2409 2410 2411
		f 4 3020 3021 3022 3023
		mu 0 4 2412 2413 2414 2415
		f 4 3024 3025 -3021 3026
		mu 0 4 2416 2417 2413 2412
		f 4 3027 3028 3029 3030
		mu 0 4 2418 2419 2420 2421
		f 4 3031 3032 3033 3034
		mu 0 4 2422 2423 2424 2425
		f 4 -3023 3035 -3017 3036
		mu 0 4 2426 2427 2409 2408
		f 4 3037 3038 -3031 3039
		mu 0 4 2428 2429 2430 2431
		f 4 3040 3041 3042 -3034
		mu 0 4 2432 2433 2434 2435
		f 4 3043 -3027 3044 3045
		mu 0 4 2436 2416 2412 2437
		f 4 -3045 -3024 3046 3047
		mu 0 4 2437 2412 2415 2438
		f 4 -3047 -3037 3048 3049
		mu 0 4 2439 2426 2408 2440
		f 4 -3049 -3020 3050 3051
		mu 0 4 2440 2408 2411 2441
		f 4 -3032 3052 -3046 3053
		mu 0 4 2423 2422 2436 2437
		f 4 -3033 -3054 -3048 3054
		mu 0 4 2424 2423 2437 2438
		f 4 -3041 -3055 -3050 3055
		mu 0 4 2433 2432 2439 2440
		f 4 -3042 -3056 -3052 3056
		mu 0 4 2434 2433 2440 2441
		f 4 3057 -3038 3058 -3018
		mu 0 4 2409 2429 2428 2410
		f 4 3059 -3039 -3058 -3036
		mu 0 4 2427 2430 2429 2409
		f 4 3060 -3028 -3060 -3022
		mu 0 4 2413 2419 2418 2414
		f 4 3061 -3029 -3061 -3026
		mu 0 4 2417 2420 2419 2413
		f 4 3062 3063 3064 3065
		mu 0 4 2442 2443 2444 2445
		f 4 3066 3067 3068 3069
		mu 0 4 2446 2447 2448 2449
		f 4 3070 3071 -3067 3072
		mu 0 4 2450 2451 2447 2446
		f 4 3073 3074 3075 3076
		mu 0 4 2452 2453 2454 2455
		f 4 3077 3078 3079 3080
		mu 0 4 2456 2457 2458 2459
		f 4 -3069 3081 -3063 3082
		mu 0 4 2460 2461 2443 2442
		f 4 3083 3084 -3077 3085
		mu 0 4 2462 2463 2464 2465
		f 4 3086 3087 3088 -3080
		mu 0 4 2466 2467 2468 2469
		f 4 3089 -3073 3090 3091
		mu 0 4 2470 2450 2446 2471
		f 4 -3091 -3070 3092 3093
		mu 0 4 2471 2446 2449 2472
		f 4 -3093 -3083 3094 3095
		mu 0 4 2473 2460 2442 2474
		f 4 -3095 -3066 3096 3097
		mu 0 4 2474 2442 2445 2475
		f 4 -3078 3098 -3092 3099
		mu 0 4 2457 2456 2470 2471
		f 4 -3079 -3100 -3094 3100
		mu 0 4 2458 2457 2471 2472
		f 4 -3087 -3101 -3096 3101
		mu 0 4 2467 2466 2473 2474
		f 4 -3088 -3102 -3098 3102
		mu 0 4 2468 2467 2474 2475
		f 4 3103 -3084 3104 -3064
		mu 0 4 2443 2463 2462 2444
		f 4 3105 -3085 -3104 -3082
		mu 0 4 2461 2464 2463 2443
		f 4 3106 -3074 -3106 -3068
		mu 0 4 2447 2453 2452 2448
		f 4 3107 -3075 -3107 -3072
		mu 0 4 2451 2454 2453 2447
		f 4 3108 3109 3110 3111
		mu 0 4 2476 2477 2478 2479
		f 4 3112 3113 3114 3115
		mu 0 4 2480 2481 2482 2483
		f 4 3116 -3116 3117 3118
		mu 0 4 2484 2480 2483 2485
		f 4 3119 3120 3121 3122
		mu 0 4 2486 2487 2488 2489
		f 4 3123 3124 3125 3126
		mu 0 4 2490 2491 2492 2493
		f 4 3127 -3112 3128 -3114
		mu 0 4 2494 2476 2479 2495
		f 4 3129 -3120 3130 3131
		mu 0 4 2496 2497 2498 2499
		f 4 -3125 3132 3133 3134
		mu 0 4 2500 2501 2502 2503
		f 4 3135 3136 -3117 3137
		mu 0 4 2504 2505 2480 2484
		f 4 3138 3139 -3113 -3137
		mu 0 4 2505 2506 2481 2480
		f 4 3140 3141 -3128 -3140
		mu 0 4 2507 2508 2476 2494
		f 4 3142 3143 -3109 -3142
		mu 0 4 2508 2509 2477 2476
		f 4 3144 -3136 3145 -3127
		mu 0 4 2493 2505 2504 2490
		f 4 3146 -3139 -3145 -3126
		mu 0 4 2492 2506 2505 2493
		f 4 3147 -3141 -3147 -3135
		mu 0 4 2503 2508 2507 2500
		f 4 3148 -3143 -3148 -3134
		mu 0 4 2502 2509 2508 2503
		f 4 -3111 3149 -3132 3150
		mu 0 4 2479 2478 2496 2499
		f 4 -3129 -3151 -3131 3151
		mu 0 4 2495 2479 2499 2498
		f 4 -3115 -3152 -3123 3152
		mu 0 4 2483 2482 2486 2489
		f 4 -3118 -3153 -3122 3153
		mu 0 4 2485 2483 2489 2488
		f 4 3154 3155 3156 3157
		mu 0 4 2510 2511 2512 2513
		f 4 3158 3159 3160 3161
		mu 0 4 2514 2515 2516 2517
		f 4 3162 -3162 3163 3164
		mu 0 4 2518 2514 2517 2519
		f 4 3165 3166 3167 3168
		mu 0 4 2520 2521 2522 2523
		f 4 3169 3170 3171 3172
		mu 0 4 2524 2525 2526 2527
		f 4 3173 -3158 3174 -3160
		mu 0 4 2528 2510 2513 2529
		f 4 3175 -3166 3176 3177
		mu 0 4 2530 2531 2532 2533
		f 4 -3171 3178 3179 3180
		mu 0 4 2534 2535 2536 2537
		f 4 3181 3182 -3163 3183
		mu 0 4 2538 2539 2514 2518
		f 4 3184 3185 -3159 -3183
		mu 0 4 2539 2540 2515 2514
		f 4 3186 3187 -3174 -3186
		mu 0 4 2541 2542 2510 2528
		f 4 3188 3189 -3155 -3188
		mu 0 4 2542 2543 2511 2510
		f 4 3190 -3182 3191 -3173
		mu 0 4 2527 2539 2538 2524
		f 4 3192 -3185 -3191 -3172
		mu 0 4 2526 2540 2539 2527
		f 4 3193 -3187 -3193 -3181
		mu 0 4 2537 2542 2541 2534
		f 4 3194 -3189 -3194 -3180
		mu 0 4 2536 2543 2542 2537
		f 4 -3157 3195 -3178 3196
		mu 0 4 2513 2512 2530 2533
		f 4 -3175 -3197 -3177 3197
		mu 0 4 2529 2513 2533 2532
		f 4 -3161 -3198 -3169 3198
		mu 0 4 2517 2516 2520 2523
		f 4 -3164 -3199 -3168 3199
		mu 0 4 2519 2517 2523 2522
		f 4 3200 3201 3202 3203
		mu 0 4 2544 2545 2546 2547
		f 4 3204 3205 3206 3207
		mu 0 4 2548 2549 2550 2551
		f 4 3208 3209 -3205 3210
		mu 0 4 2552 2553 2549 2548
		f 4 3211 3212 3213 3214
		mu 0 4 2554 2555 2556 2557
		f 4 3215 3216 3217 3218
		mu 0 4 2558 2559 2560 2561
		f 4 -3207 3219 -3201 3220
		mu 0 4 2562 2563 2545 2544
		f 4 3221 3222 -3215 3223
		mu 0 4 2564 2565 2566 2567
		f 4 3224 3225 3226 -3218
		mu 0 4 2568 2569 2570 2571
		f 4 3227 -3211 3228 3229
		mu 0 4 2572 2552 2548 2573
		f 4 -3229 -3208 3230 3231
		mu 0 4 2573 2548 2551 2574
		f 4 -3231 -3221 3232 3233
		mu 0 4 2575 2562 2544 2576
		f 4 -3233 -3204 3234 3235
		mu 0 4 2576 2544 2547 2577
		f 4 -3216 3236 -3230 3237
		mu 0 4 2559 2558 2572 2573
		f 4 -3217 -3238 -3232 3238
		mu 0 4 2560 2559 2573 2574
		f 4 -3225 -3239 -3234 3239
		mu 0 4 2569 2568 2575 2576
		f 4 -3226 -3240 -3236 3240
		mu 0 4 2570 2569 2576 2577
		f 4 3241 -3222 3242 -3202
		mu 0 4 2545 2565 2564 2546
		f 4 3243 -3223 -3242 -3220
		mu 0 4 2563 2566 2565 2545
		f 4 3244 -3212 -3244 -3206
		mu 0 4 2549 2555 2554 2550
		f 4 3245 -3213 -3245 -3210
		mu 0 4 2553 2556 2555 2549
		f 4 3246 3247 3248 3249
		mu 0 4 2578 2579 2580 2581
		f 4 3250 3251 3252 3253
		mu 0 4 2582 2583 2584 2585
		f 4 3254 3255 -3251 3256
		mu 0 4 2586 2587 2583 2582
		f 4 3257 3258 3259 3260
		mu 0 4 2588 2589 2590 2591
		f 4 3261 3262 3263 3264
		mu 0 4 2592 2593 2594 2595
		f 4 -3253 3265 -3247 3266
		mu 0 4 2596 2597 2579 2578
		f 4 3267 3268 -3261 3269
		mu 0 4 2598 2599 2600 2601
		f 4 3270 3271 3272 -3264
		mu 0 4 2602 2603 2604 2605
		f 4 3273 -3257 3274 3275
		mu 0 4 2606 2586 2582 2607
		f 4 -3275 -3254 3276 3277
		mu 0 4 2607 2582 2585 2608
		f 4 -3277 -3267 3278 3279
		mu 0 4 2609 2596 2578 2610
		f 4 -3279 -3250 3280 3281
		mu 0 4 2610 2578 2581 2611
		f 4 -3262 3282 -3276 3283
		mu 0 4 2593 2592 2606 2607
		f 4 -3263 -3284 -3278 3284
		mu 0 4 2594 2593 2607 2608
		f 4 -3271 -3285 -3280 3285
		mu 0 4 2603 2602 2609 2610
		f 4 -3272 -3286 -3282 3286
		mu 0 4 2604 2603 2610 2611
		f 4 3287 -3268 3288 -3248
		mu 0 4 2579 2599 2598 2580
		f 4 3289 -3269 -3288 -3266
		mu 0 4 2597 2600 2599 2579
		f 4 3290 -3258 -3290 -3252
		mu 0 4 2583 2589 2588 2584
		f 4 3291 -3259 -3291 -3256
		mu 0 4 2587 2590 2589 2583
		f 4 3292 3293 3294 3295
		mu 0 4 2612 2613 2614 2615
		f 4 3296 3297 3298 3299
		mu 0 4 2616 2617 2618 2619
		f 4 3300 -3300 3301 3302
		mu 0 4 2620 2616 2619 2621
		f 4 3303 3304 3305 3306
		mu 0 4 2622 2623 2624 2625
		f 4 3307 3308 3309 3310
		mu 0 4 2626 2627 2628 2629
		f 4 3311 -3296 3312 -3298
		mu 0 4 2630 2612 2615 2631
		f 4 3313 -3304 3314 3315
		mu 0 4 2632 2633 2634 2635
		f 4 -3309 3316 3317 3318
		mu 0 4 2636 2637 2638 2639
		f 4 3319 3320 -3301 3321
		mu 0 4 2640 2641 2616 2620
		f 4 3322 3323 -3297 -3321
		mu 0 4 2641 2642 2617 2616
		f 4 3324 3325 -3312 -3324
		mu 0 4 2643 2644 2612 2630
		f 4 3326 3327 -3293 -3326
		mu 0 4 2644 2645 2613 2612
		f 4 3328 -3320 3329 -3311
		mu 0 4 2629 2641 2640 2626
		f 4 3330 -3323 -3329 -3310
		mu 0 4 2628 2642 2641 2629
		f 4 3331 -3325 -3331 -3319
		mu 0 4 2639 2644 2643 2636
		f 4 3332 -3327 -3332 -3318
		mu 0 4 2638 2645 2644 2639
		f 4 -3295 3333 -3316 3334
		mu 0 4 2615 2614 2632 2635
		f 4 -3313 -3335 -3315 3335
		mu 0 4 2631 2615 2635 2634
		f 4 -3299 -3336 -3307 3336
		mu 0 4 2619 2618 2622 2625
		f 4 -3302 -3337 -3306 3337
		mu 0 4 2621 2619 2625 2624
		f 4 3338 3339 3340 3341
		mu 0 4 2646 2647 2648 2649
		f 4 3342 3343 3344 3345
		mu 0 4 2650 2651 2652 2653
		f 4 3346 -3346 3347 3348
		mu 0 4 2654 2650 2653 2655
		f 4 3349 3350 3351 3352
		mu 0 4 2656 2657 2658 2659
		f 4 3353 3354 3355 3356
		mu 0 4 2660 2661 2662 2663
		f 4 3357 -3342 3358 -3344
		mu 0 4 2664 2646 2649 2665
		f 4 3359 -3350 3360 3361
		mu 0 4 2666 2667 2668 2669
		f 4 -3355 3362 3363 3364
		mu 0 4 2670 2671 2672 2673;
	setAttr ".fc[1500:1874]"
		f 4 3365 3366 -3347 3367
		mu 0 4 2674 2675 2650 2654
		f 4 3368 3369 -3343 -3367
		mu 0 4 2675 2676 2651 2650
		f 4 3370 3371 -3358 -3370
		mu 0 4 2677 2678 2646 2664
		f 4 3372 3373 -3339 -3372
		mu 0 4 2678 2679 2647 2646
		f 4 3374 -3366 3375 -3357
		mu 0 4 2663 2675 2674 2660
		f 4 3376 -3369 -3375 -3356
		mu 0 4 2662 2676 2675 2663
		f 4 3377 -3371 -3377 -3365
		mu 0 4 2673 2678 2677 2670
		f 4 3378 -3373 -3378 -3364
		mu 0 4 2672 2679 2678 2673
		f 4 -3341 3379 -3362 3380
		mu 0 4 2649 2648 2666 2669
		f 4 -3359 -3381 -3361 3381
		mu 0 4 2665 2649 2669 2668
		f 4 -3345 -3382 -3353 3382
		mu 0 4 2653 2652 2656 2659
		f 4 -3348 -3383 -3352 3383
		mu 0 4 2655 2653 2659 2658
		f 4 3384 3385 3386 3387
		mu 0 4 2680 2681 2682 2683
		f 4 3388 3389 3390 3391
		mu 0 4 2684 2685 2686 2687
		f 4 3392 3393 -3389 3394
		mu 0 4 2688 2689 2685 2684
		f 4 3395 3396 3397 3398
		mu 0 4 2690 2691 2692 2693
		f 4 3399 3400 3401 3402
		mu 0 4 2694 2695 2696 2697
		f 4 -3391 3403 -3385 3404
		mu 0 4 2698 2699 2681 2680
		f 4 3405 3406 -3399 3407
		mu 0 4 2700 2701 2702 2703
		f 4 3408 3409 3410 -3402
		mu 0 4 2704 2705 2706 2707
		f 4 3411 -3395 3412 3413
		mu 0 4 2708 2688 2684 2709
		f 4 -3413 -3392 3414 3415
		mu 0 4 2709 2684 2687 2710
		f 4 -3415 -3405 3416 3417
		mu 0 4 2711 2698 2680 2712
		f 4 -3417 -3388 3418 3419
		mu 0 4 2712 2680 2683 2713
		f 4 -3400 3420 -3414 3421
		mu 0 4 2695 2694 2708 2709
		f 4 -3401 -3422 -3416 3422
		mu 0 4 2696 2695 2709 2710
		f 4 -3409 -3423 -3418 3423
		mu 0 4 2705 2704 2711 2712
		f 4 -3410 -3424 -3420 3424
		mu 0 4 2706 2705 2712 2713
		f 4 3425 -3406 3426 -3386
		mu 0 4 2681 2701 2700 2682
		f 4 3427 -3407 -3426 -3404
		mu 0 4 2699 2702 2701 2681
		f 4 3428 -3396 -3428 -3390
		mu 0 4 2685 2691 2690 2686
		f 4 3429 -3397 -3429 -3394
		mu 0 4 2689 2692 2691 2685
		f 4 3430 3431 3432 3433
		mu 0 4 2714 2715 2716 2717
		f 4 3434 3435 3436 3437
		mu 0 4 2718 2719 2720 2721
		f 4 3438 3439 -3435 3440
		mu 0 4 2722 2723 2719 2718
		f 4 3441 3442 3443 3444
		mu 0 4 2724 2725 2726 2727
		f 4 3445 3446 3447 3448
		mu 0 4 2728 2729 2730 2731
		f 4 -3437 3449 -3431 3450
		mu 0 4 2732 2733 2715 2714
		f 4 3451 3452 -3445 3453
		mu 0 4 2734 2735 2736 2737
		f 4 3454 3455 3456 -3448
		mu 0 4 2738 2739 2740 2741
		f 4 3457 -3441 3458 3459
		mu 0 4 2742 2722 2718 2743
		f 4 -3459 -3438 3460 3461
		mu 0 4 2743 2718 2721 2744
		f 4 -3461 -3451 3462 3463
		mu 0 4 2745 2732 2714 2746
		f 4 -3463 -3434 3464 3465
		mu 0 4 2746 2714 2717 2747
		f 4 -3446 3466 -3460 3467
		mu 0 4 2729 2728 2742 2743
		f 4 -3447 -3468 -3462 3468
		mu 0 4 2730 2729 2743 2744
		f 4 -3455 -3469 -3464 3469
		mu 0 4 2739 2738 2745 2746
		f 4 -3456 -3470 -3466 3470
		mu 0 4 2740 2739 2746 2747
		f 4 3471 -3452 3472 -3432
		mu 0 4 2715 2735 2734 2716
		f 4 3473 -3453 -3472 -3450
		mu 0 4 2733 2736 2735 2715
		f 4 3474 -3442 -3474 -3436
		mu 0 4 2719 2725 2724 2720
		f 4 3475 -3443 -3475 -3440
		mu 0 4 2723 2726 2725 2719
		f 4 3476 3477 3478 3479
		mu 0 4 2748 2749 2750 2751
		f 4 3480 3481 3482 3483
		mu 0 4 2752 2753 2754 2755
		f 4 3484 -3484 3485 3486
		mu 0 4 2756 2752 2755 2757
		f 4 3487 3488 3489 3490
		mu 0 4 2758 2759 2760 2761
		f 4 3491 3492 3493 3494
		mu 0 4 2762 2763 2764 2765
		f 4 3495 -3480 3496 -3482
		mu 0 4 2766 2748 2751 2767
		f 4 3497 -3488 3498 3499
		mu 0 4 2768 2769 2770 2771
		f 4 -3493 3500 3501 3502
		mu 0 4 2772 2773 2774 2775
		f 4 3503 3504 -3485 3505
		mu 0 4 2776 2777 2752 2756
		f 4 3506 3507 -3481 -3505
		mu 0 4 2777 2778 2753 2752
		f 4 3508 3509 -3496 -3508
		mu 0 4 2779 2780 2748 2766
		f 4 3510 3511 -3477 -3510
		mu 0 4 2780 2781 2749 2748
		f 4 3512 -3504 3513 -3495
		mu 0 4 2765 2777 2776 2762
		f 4 3514 -3507 -3513 -3494
		mu 0 4 2764 2778 2777 2765
		f 4 3515 -3509 -3515 -3503
		mu 0 4 2775 2780 2779 2772
		f 4 3516 -3511 -3516 -3502
		mu 0 4 2774 2781 2780 2775
		f 4 -3479 3517 -3500 3518
		mu 0 4 2751 2750 2768 2771
		f 4 -3497 -3519 -3499 3519
		mu 0 4 2767 2751 2771 2770
		f 4 -3483 -3520 -3491 3520
		mu 0 4 2755 2754 2758 2761
		f 4 -3486 -3521 -3490 3521
		mu 0 4 2757 2755 2761 2760
		f 4 3522 3523 3524 3525
		mu 0 4 2782 2783 2784 2785
		f 4 3526 3527 3528 3529
		mu 0 4 2786 2787 2788 2789
		f 4 3530 3531 -3527 3532
		mu 0 4 2790 2791 2787 2786
		f 4 3533 3534 3535 3536
		mu 0 4 2792 2793 2794 2795
		f 4 3537 3538 3539 3540
		mu 0 4 2796 2797 2798 2799
		f 4 -3529 3541 -3523 3542
		mu 0 4 2800 2801 2783 2782
		f 4 3543 3544 -3537 3545
		mu 0 4 2802 2803 2804 2805
		f 4 3546 3547 3548 -3540
		mu 0 4 2806 2807 2808 2809
		f 4 3549 -3533 3550 3551
		mu 0 4 2810 2790 2786 2811
		f 4 -3551 -3530 3552 3553
		mu 0 4 2811 2786 2789 2812
		f 4 -3553 -3543 3554 3555
		mu 0 4 2813 2800 2782 2814
		f 4 -3555 -3526 3556 3557
		mu 0 4 2814 2782 2785 2815
		f 4 -3538 3558 -3552 3559
		mu 0 4 2797 2796 2810 2811
		f 4 -3539 -3560 -3554 3560
		mu 0 4 2798 2797 2811 2812
		f 4 -3547 -3561 -3556 3561
		mu 0 4 2807 2806 2813 2814
		f 4 -3548 -3562 -3558 3562
		mu 0 4 2808 2807 2814 2815
		f 4 3563 -3544 3564 -3524
		mu 0 4 2783 2803 2802 2784
		f 4 3565 -3545 -3564 -3542
		mu 0 4 2801 2804 2803 2783
		f 4 3566 -3534 -3566 -3528
		mu 0 4 2787 2793 2792 2788
		f 4 3567 -3535 -3567 -3532
		mu 0 4 2791 2794 2793 2787
		f 4 3568 3569 3570 3571
		mu 0 4 2816 2817 2818 2819
		f 4 -3571 3572 3573 3574
		mu 0 4 2819 2818 2820 2821
		f 4 -3574 3575 3576 3577
		mu 0 4 2821 2820 2822 2823
		f 4 3578 3579 3580 -3570
		mu 0 4 2817 2824 2825 2818
		f 4 3581 -3573 -3581 3582
		mu 0 4 2826 2820 2818 2825
		f 4 3583 -3576 -3582 3584
		mu 0 4 2827 2822 2820 2826
		f 4 3585 3586 3587 -3580
		mu 0 4 2824 2828 2829 2825
		f 4 3588 -3583 -3588 3589
		mu 0 4 2830 2826 2825 2829
		f 4 -3589 3590 3591 -3585
		mu 0 4 2826 2830 2831 2827
		f 4 3592 3593 3594 -3587
		mu 0 4 2828 2832 2833 2829
		f 4 3595 -3590 -3595 3596
		mu 0 4 2834 2830 2829 2833
		f 4 3597 -3591 -3596 3598
		mu 0 4 2835 2831 2830 2834
		f 4 3599 3600 3601 -3594
		mu 0 4 2832 2836 2837 2833
		f 4 3602 -3597 -3602 3603
		mu 0 4 2838 2834 2833 2837
		f 4 3604 -3599 -3603 3605
		mu 0 4 2839 2835 2834 2838
		f 4 3606 3607 3608 -3601
		mu 0 4 2836 2840 2841 2837
		f 4 3609 -3604 -3609 3610
		mu 0 4 2842 2838 2837 2841
		f 4 3611 -3606 -3610 3612
		mu 0 4 2843 2839 2838 2842
		f 4 3613 -3572 3614 3615
		mu 0 4 2844 2816 2819 2845
		f 4 -3615 -3575 3616 3617
		mu 0 4 2845 2819 2821 2846
		f 4 3618 3619 -3617 -3578
		mu 0 4 2823 2847 2846 2821
		f 4 3620 3621 3622 -3608
		mu 0 4 2840 2848 2849 2841
		f 4 3623 -3611 -3623 3624
		mu 0 4 2850 2842 2841 2849
		f 4 3625 -3613 -3624 3626
		mu 0 4 2851 2843 2842 2850
		f 4 3627 -3616 3628 3629
		mu 0 4 2852 2844 2845 2853
		f 4 3630 -3629 -3618 3631
		mu 0 4 2854 2853 2845 2846
		f 4 3632 3633 -3632 -3620
		mu 0 4 2847 2855 2854 2846
		f 4 3634 3635 3636 -3622
		mu 0 4 2848 2856 2857 2849
		f 4 3637 -3625 -3637 3638
		mu 0 4 2858 2850 2849 2857
		f 4 3639 -3627 -3638 3640
		mu 0 4 2859 2851 2850 2858
		f 4 3641 3642 3643 -3636
		mu 0 4 2856 2860 2861 2857
		f 4 3644 -3639 -3644 3645
		mu 0 4 2862 2858 2857 2861
		f 4 3646 -3641 -3645 3647
		mu 0 4 2863 2859 2858 2862
		f 4 3648 -3630 3649 3650
		mu 0 4 2864 2852 2853 2865
		f 4 3651 -3650 -3631 3652
		mu 0 4 2866 2865 2853 2854
		f 4 3653 3654 -3653 -3634
		mu 0 4 2855 2867 2866 2854
		f 4 3655 -3651 3656 3657
		mu 0 4 2868 2864 2865 2869
		f 4 3658 -3658 3659 3660
		mu 0 4 2870 2868 2869 2871
		f 4 3661 -3661 3662 3663
		mu 0 4 2872 2870 2871 2873
		f 4 3664 -3664 3665 3666
		mu 0 4 2874 2872 2873 2875
		f 4 3667 -3667 3668 3669
		mu 0 4 2876 2874 2875 2877
		f 4 3670 -3670 3671 3672
		mu 0 4 2878 2876 2877 2879
		f 4 3673 -3673 3674 3675
		mu 0 4 2880 2878 2879 2881
		f 4 3676 -3676 3677 3678
		mu 0 4 2882 2880 2881 2883
		f 4 3679 -3679 3680 3681
		mu 0 4 2884 2882 2883 2885
		f 4 3682 -3682 3683 3684
		mu 0 4 2886 2884 2885 2887
		f 4 3685 -3685 3686 3687
		mu 0 4 2888 2886 2887 2889
		f 4 3688 -3688 3689 3690
		mu 0 4 2890 2888 2889 2891
		f 4 3691 -3691 3692 3693
		mu 0 4 2892 2890 2891 2893
		f 4 3694 -3694 3695 3696
		mu 0 4 2894 2892 2893 2895
		f 4 3697 -3697 3698 3699
		mu 0 4 2896 2894 2895 2897
		f 4 3700 -3700 3701 3702
		mu 0 4 2898 2896 2897 2899
		f 4 3703 -3703 3704 3705
		mu 0 4 2900 2898 2899 2901
		f 4 3706 -3706 3707 3708
		mu 0 4 2902 2900 2901 2903
		f 4 3709 -3709 3710 -3643
		mu 0 4 2860 2902 2903 2861
		f 4 3711 -3646 -3711 3712
		mu 0 4 2904 2862 2861 2903
		f 4 -3708 3713 3714 -3713
		mu 0 4 2903 2901 2905 2904
		f 4 3715 -3714 -3705 3716
		mu 0 4 2906 2905 2901 2899
		f 4 3717 -3717 -3702 3718
		mu 0 4 2907 2906 2899 2897
		f 4 3719 -3719 -3699 3720
		mu 0 4 2908 2907 2897 2895
		f 4 3721 -3721 -3696 3722
		mu 0 4 2909 2908 2895 2893
		f 4 3723 -3723 -3693 3724
		mu 0 4 2910 2909 2893 2891
		f 4 3725 -3725 -3690 3726
		mu 0 4 2911 2910 2891 2889
		f 4 3727 3728 -3727 -3687
		mu 0 4 2887 2912 2911 2889
		f 4 3729 -3728 -3684 3730
		mu 0 4 2913 2912 2887 2885
		f 4 3731 -3731 -3681 3732
		mu 0 4 2914 2913 2885 2883
		f 4 3733 -3733 -3678 3734
		mu 0 4 2915 2914 2883 2881
		f 4 3735 -3735 -3675 3736
		mu 0 4 2916 2915 2881 2879
		f 4 -3672 3737 3738 -3737
		mu 0 4 2879 2877 2917 2916
		f 4 3739 3740 -3738 -3669
		mu 0 4 2875 2918 2917 2877
		f 4 3741 3742 -3740 -3666
		mu 0 4 2873 2919 2918 2875
		f 4 3743 3744 -3742 -3663
		mu 0 4 2871 2920 2919 2873
		f 4 3745 3746 -3744 -3660
		mu 0 4 2869 2921 2920 2871
		f 4 -3652 3747 -3746 -3657
		mu 0 4 2865 2866 2921 2869
		f 4 -3712 3748 3749 -3648
		mu 0 4 2862 2904 2922 2863
		f 4 -3715 3750 3751 -3749
		mu 0 4 2904 2905 2923 2922
		f 4 -3716 3752 3753 -3751
		mu 0 4 2905 2906 2924 2923
		f 4 3754 -3753 -3718 3755
		mu 0 4 2925 2924 2906 2907
		f 4 3756 -3756 -3720 3757
		mu 0 4 2926 2925 2907 2908
		f 4 3758 -3758 -3722 3759
		mu 0 4 2927 2926 2908 2909
		f 4 3760 -3760 -3724 3761
		mu 0 4 2928 2927 2909 2910
		f 4 3762 -3762 -3726 3763
		mu 0 4 2929 2928 2910 2911
		f 4 3764 -3764 -3729 3765
		mu 0 4 2930 2929 2911 2912
		f 4 -3748 -3655 3766 3767
		mu 0 4 2921 2866 2867 2931
		f 4 3768 3769 -3747 -3768
		mu 0 4 2931 2932 2920 2921
		f 4 3770 3771 -3745 -3770
		mu 0 4 2932 2933 2919 2920
		f 4 3772 3773 -3743 -3772
		mu 0 4 2933 2934 2918 2919
		f 4 3774 3775 -3741 -3774
		mu 0 4 2934 2935 2917 2918
		f 4 3776 3777 -3739 -3776
		mu 0 4 2935 2936 2916 2917
		f 4 3778 3779 -3736 -3778
		mu 0 4 2936 2937 2915 2916
		f 4 3780 3781 -3734 -3780
		mu 0 4 2937 2938 2914 2915
		f 4 3782 3783 -3732 -3782
		mu 0 4 2938 2939 2913 2914
		f 4 -3730 -3784 3784 -3766
		mu 0 4 2912 2913 2939 2930
		f 4 -3577 3785 3786 3787
		mu 0 4 2823 2822 2940 2941
		f 4 -3584 3788 3789 -3786
		mu 0 4 2822 2827 2942 2940
		f 4 -3592 3790 3791 -3789
		mu 0 4 2827 2831 2943 2942
		f 4 -3598 3792 3793 -3791
		mu 0 4 2831 2835 2944 2943
		f 4 -3605 3794 3795 -3793
		mu 0 4 2835 2839 2945 2944
		f 4 -3612 3796 3797 -3795
		mu 0 4 2839 2843 2946 2945
		f 4 -3619 -3788 3798 3799
		mu 0 4 2847 2823 2941 2947
		f 4 -3626 3800 3801 -3797
		mu 0 4 2843 2851 2948 2946
		f 4 -3633 -3800 3802 3803
		mu 0 4 2855 2847 2947 2949
		f 4 -3640 3804 3805 -3801
		mu 0 4 2851 2859 2950 2948
		f 4 -3647 3806 3807 -3805
		mu 0 4 2859 2863 2951 2950
		f 4 -3654 -3804 3808 3809
		mu 0 4 2867 2855 2949 2952
		f 4 -3750 3810 3811 -3807
		mu 0 4 2863 2922 2953 2951
		f 4 -3752 3812 3813 -3811
		mu 0 4 2922 2923 2954 2953
		f 4 -3754 3814 3815 -3813
		mu 0 4 2923 2924 2955 2954
		f 4 -3755 3816 3817 -3815
		mu 0 4 2924 2925 2956 2955
		f 4 -3757 3818 3819 -3817
		mu 0 4 2925 2926 2957 2956
		f 4 -3759 3820 3821 -3819
		mu 0 4 2926 2927 2958 2957
		f 4 -3761 3822 3823 -3821
		mu 0 4 2927 2928 2959 2958
		f 4 -3763 3824 3825 -3823
		mu 0 4 2928 2929 2960 2959
		f 4 -3765 3826 3827 -3825
		mu 0 4 2929 2930 2961 2960
		f 4 -3767 -3810 3828 3829
		mu 0 4 2931 2867 2952 2962
		f 4 -3769 -3830 3830 3831
		mu 0 4 2932 2931 2962 2963
		f 4 -3771 -3832 3832 3833
		mu 0 4 2933 2932 2963 2964
		f 4 -3773 -3834 3834 3835
		mu 0 4 2934 2933 2964 2965
		f 4 -3775 -3836 3836 3837
		mu 0 4 2935 2934 2965 2966
		f 4 -3777 -3838 3838 3839
		mu 0 4 2936 2935 2966 2967
		f 4 -3779 -3840 3840 3841
		mu 0 4 2937 2936 2967 2968
		f 4 -3781 -3842 3842 3843
		mu 0 4 2938 2937 2968 2969
		f 4 -3783 -3844 3844 3845
		mu 0 4 2939 2938 2969 2970
		f 4 -3785 -3846 3846 -3827
		mu 0 4 2930 2939 2970 2961
		f 4 -3787 3847 3848 3849
		mu 0 4 2941 2940 2971 2972
		f 4 -3790 3850 3851 -3848
		mu 0 4 2940 2942 2973 2971
		f 4 -3792 3852 3853 -3851
		mu 0 4 2942 2943 2974 2973
		f 4 -3794 3854 3855 -3853
		mu 0 4 2943 2944 2975 2974
		f 4 -3796 3856 3857 -3855
		mu 0 4 2944 2945 2976 2975
		f 4 -3798 3858 3859 -3857
		mu 0 4 2945 2946 2977 2976
		f 4 -3799 -3850 3860 3861
		mu 0 4 2947 2941 2972 2978
		f 4 -3802 3862 3863 -3859
		mu 0 4 2946 2948 2979 2977
		f 4 -3803 -3862 3864 3865
		mu 0 4 2949 2947 2978 2980
		f 4 -3806 3866 3867 -3863
		mu 0 4 2948 2950 2981 2979
		f 4 -3808 3868 3869 -3867
		mu 0 4 2950 2951 2982 2981
		f 4 -3809 -3866 3870 3871
		mu 0 4 2952 2949 2980 2983
		f 4 -3812 3872 3873 -3869
		mu 0 4 2951 2953 2984 2982
		f 4 -3814 3874 3875 -3873
		mu 0 4 2953 2954 2985 2984
		f 4 -3816 3876 3877 -3875
		mu 0 4 2954 2955 2986 2985
		f 4 -3818 3878 3879 -3877
		mu 0 4 2955 2956 2987 2986
		f 4 -3820 3880 3881 -3879
		mu 0 4 2956 2957 2988 2987
		f 4 -3822 3882 3883 -3881
		mu 0 4 2957 2958 2989 2988
		f 4 -3824 3884 3885 -3883
		mu 0 4 2958 2959 2990 2989
		f 4 -3826 3886 3887 -3885
		mu 0 4 2959 2960 2991 2990
		f 4 -3828 3888 3889 -3887
		mu 0 4 2960 2961 2992 2991
		f 4 -3829 -3872 3890 3891
		mu 0 4 2962 2952 2983 2993
		f 4 -3831 -3892 3892 3893
		mu 0 4 2963 2962 2993 2994
		f 4 -3833 -3894 3894 3895
		mu 0 4 2964 2963 2994 2995
		f 4 -3835 -3896 3896 3897
		mu 0 4 2965 2964 2995 2996
		f 4 -3837 -3898 3898 3899
		mu 0 4 2966 2965 2996 2997
		f 4 -3839 -3900 3900 3901
		mu 0 4 2967 2966 2997 2998
		f 4 -3841 -3902 3902 3903
		mu 0 4 2968 2967 2998 2999
		f 4 -3843 -3904 3904 3905
		mu 0 4 2969 2968 2999 3000
		f 4 -3845 -3906 3906 3907
		mu 0 4 2970 2969 3000 3001
		f 4 -3847 -3908 3908 -3889
		mu 0 4 2961 2970 3001 2992
		f 4 -3849 3909 3910 3911
		mu 0 4 2972 2971 3002 3003
		f 4 -3852 3912 3913 -3910
		mu 0 4 2971 2973 3004 3002
		f 4 -3854 3914 3915 -3913
		mu 0 4 2973 2974 3005 3004
		f 4 -3856 3916 3917 -3915
		mu 0 4 2974 2975 3006 3005
		f 4 -3858 3918 3919 -3917
		mu 0 4 2975 2976 3007 3006
		f 4 -3860 3920 3921 -3919
		mu 0 4 2976 2977 3008 3007
		f 4 -3861 -3912 3922 3923
		mu 0 4 2978 2972 3003 3009
		f 4 -3864 3924 3925 -3921
		mu 0 4 2977 2979 3010 3008
		f 4 -3865 -3924 3926 3927
		mu 0 4 2980 2978 3009 3011
		f 4 -3868 3928 3929 -3925
		mu 0 4 2979 2981 3012 3010
		f 4 -3870 3930 3931 -3929
		mu 0 4 2981 2982 3013 3012
		f 4 -3871 -3928 3932 3933
		mu 0 4 2983 2980 3011 3014
		f 4 -3874 3934 3935 -3931
		mu 0 4 2982 2984 3015 3013
		f 4 -3876 3936 3937 -3935
		mu 0 4 2984 2985 3016 3015
		f 4 -3878 3938 3939 -3937
		mu 0 4 2985 2986 3017 3016
		f 4 -3880 3940 3941 -3939
		mu 0 4 2986 2987 3018 3017
		f 4 -3882 3942 3943 -3941
		mu 0 4 2987 2988 3019 3018
		f 4 -3884 3944 3945 -3943
		mu 0 4 2988 2989 3020 3019
		f 4 -3886 3946 3947 -3945
		mu 0 4 2989 2990 3021 3020
		f 4 -3888 3948 3949 -3947
		mu 0 4 2990 2991 3022 3021
		f 4 -3890 3950 3951 -3949
		mu 0 4 2991 2992 3023 3022
		f 4 -3891 -3934 3952 3953
		mu 0 4 2993 2983 3014 3024
		f 4 -3893 -3954 3954 3955
		mu 0 4 2994 2993 3024 3025
		f 4 -3895 -3956 3956 3957
		mu 0 4 2995 2994 3025 3026
		f 4 -3897 -3958 3958 3959
		mu 0 4 2996 2995 3026 3027
		f 4 -3899 -3960 3960 3961
		mu 0 4 2997 2996 3027 3028
		f 4 -3901 -3962 3962 3963
		mu 0 4 2998 2997 3028 3029
		f 4 -3903 -3964 3964 3965
		mu 0 4 2999 2998 3029 3030
		f 4 -3905 -3966 3966 3967
		mu 0 4 3000 2999 3030 3031
		f 4 -3907 -3968 3968 3969
		mu 0 4 3001 3000 3031 3032
		f 4 -3909 -3970 3970 -3951
		mu 0 4 2992 3001 3032 3023
		f 4 3971 3972 3973 -3932
		mu 0 4 3013 3033 3034 3012
		f 4 3974 3975 3976 3977
		mu 0 4 3035 3036 3037 3038
		f 4 3978 -3965 3979 -3975
		mu 0 4 3035 3030 3029 3036
		f 4 3980 3981 -3930 -3974
		mu 0 4 3034 3039 3010 3012
		f 4 3982 3983 -3976 3984
		mu 0 4 3040 3041 3037 3036
		f 4 -3980 -3963 3985 -3985
		mu 0 4 3036 3029 3028 3040
		f 4 -3973 3986 -3977 3987
		mu 0 4 3034 3033 3038 3037
		f 4 3988 -3981 -3988 -3984
		mu 0 4 3041 3039 3034 3037
		f 4 3989 -3967 -3979 3990
		mu 0 4 3042 3031 3030 3035
		f 4 3991 -3991 -3978 3992
		mu 0 4 3043 3042 3035 3038
		f 4 3993 -3993 -3987 3994
		mu 0 4 3044 3043 3038 3033
		f 4 3995 -3995 -3972 -3936
		mu 0 4 3015 3044 3033 3013
		f 4 3996 -3969 -3990 3997
		mu 0 4 3045 3032 3031 3042
		f 4 -3997 3998 3999 -3971
		mu 0 4 3032 3045 3046 3023
		f 4 4000 -3952 -4000 4001
		mu 0 4 3047 3022 3023 3046
		f 4 -4001 4002 4003 -3950
		mu 0 4 3022 3047 3048 3021
		f 4 -4004 4004 4005 -3948
		mu 0 4 3021 3048 3049 3020
		f 4 4006 -3946 -4006 4007
		mu 0 4 3050 3019 3020 3049
		f 4 4008 -3944 -4007 4009
		mu 0 4 3051 3018 3019 3050
		f 4 -4009 4010 4011 -3942
		mu 0 4 3018 3051 3052 3017
		f 4 -4012 4012 4013 -3940
		mu 0 4 3017 3052 3053 3016
		f 4 -3938 -4014 4014 -3996
		mu 0 4 3015 3016 3053 3044
		f 4 4015 -3998 -3992 4016
		mu 0 4 3054 3045 3042 3043
		f 4 4017 -3999 -4016 4018
		mu 0 4 3055 3046 3045 3054
		f 4 -4018 4019 4020 -4002
		mu 0 4 3046 3055 3056 3047
		f 4 -4017 -3994 -4015 4021
		mu 0 4 3054 3043 3044 3053
		f 4 4022 -4019 -4022 -4013
		mu 0 4 3052 3055 3054 3053
		f 4 -4023 -4011 4023 -4020
		mu 0 4 3055 3052 3051 3056
		f 4 -4008 -4005 4024 -4010
		mu 0 4 3050 3049 3048 3051
		f 4 -4025 -4003 -4021 -4024
		mu 0 4 3051 3048 3047 3056
		f 4 4025 -3926 -3982 4026
		mu 0 4 3057 3008 3010 3039
		f 4 4027 -4027 -3989 4028
		mu 0 4 3058 3057 3039 3041
		f 4 4029 -4029 -3983 4030
		mu 0 4 3059 3058 3041 3040
		f 4 4031 -4031 -3986 -3961
		mu 0 4 3027 3059 3040 3028
		f 4 4032 4033 -4032 -3959
		mu 0 4 3026 3060 3059 3027
		f 4 4034 4035 -4033 -3957
		mu 0 4 3025 3061 3060 3026
		f 4 -4035 -3955 4036 4037
		mu 0 4 3061 3025 3024 3062
		f 4 4038 4039 -4037 -3953
		mu 0 4 3014 3063 3062 3024
		f 4 -4039 -3933 4040 4041
		mu 0 4 3063 3014 3011 3064
		f 4 -4041 -3927 4042 4043
		mu 0 4 3064 3011 3009 3065
		f 4 4044 4045 -4043 -3923
		mu 0 4 3003 3066 3065 3009
		f 4 -4045 -3911 4046 4047
		mu 0 4 3066 3003 3002 3067
		f 4 4048 4049 -4047 -3914
		mu 0 4 3004 3068 3067 3002
		f 4 4050 4051 -4049 -3916
		mu 0 4 3005 3069 3068 3004
		f 4 4052 4053 -4051 -3918
		mu 0 4 3006 3070 3069 3005
		f 4 4054 4055 -4053 -3920
		mu 0 4 3007 3071 3070 3006
		f 4 -4055 -3922 -4026 4056
		mu 0 4 3071 3007 3008 3057
		f 4 4057 4058 -4030 -4034
		mu 0 4 3060 3072 3058 3059
		f 4 4059 4060 -4058 -4036
		mu 0 4 3061 3073 3072 3060
		f 4 4061 4062 -4060 -4038
		mu 0 4 3062 3074 3073 3061
		f 4 -4028 -4059 4063 -4057
		mu 0 4 3057 3058 3072 3071
		f 4 -4064 -4061 4064 -4056
		mu 0 4 3071 3072 3073 3070
		f 4 -4065 -4063 4065 -4054
		mu 0 4 3070 3073 3074 3069
		f 4 4066 -4062 -4040 -4042
		mu 0 4 3064 3074 3062 3063
		f 4 -4050 -4052 -4066 4067
		mu 0 4 3067 3068 3069 3074
		f 4 -4048 -4068 4068 -4046
		mu 0 4 3066 3067 3074 3065
		f 3 -4069 -4067 -4044
		mu 0 3 3065 3074 3064
		f 4 4069 4070 4071 4072
		mu 0 4 3075 3076 3077 3078
		f 4 4073 4074 4075 4076
		mu 0 4 3079 3080 3081 3082
		f 4 4077 -4077 4078 4079
		mu 0 4 3083 3079 3082 3084
		f 4 4080 4081 4082 4083
		mu 0 4 3085 3086 3087 3088
		f 4 4084 4085 4086 4087
		mu 0 4 3089 3090 3091 3092
		f 4 4088 -4073 4089 -4075
		mu 0 4 3093 3075 3078 3094
		f 4 4090 -4081 4091 4092
		mu 0 4 3095 3096 3097 3098
		f 4 -4086 4093 4094 4095
		mu 0 4 3099 3100 3101 3102
		f 4 4096 4097 -4078 4098
		mu 0 4 3103 3104 3079 3083
		f 4 4099 4100 -4074 -4098
		mu 0 4 3104 3105 3080 3079
		f 4 4101 4102 -4089 -4101
		mu 0 4 3106 3107 3075 3093
		f 4 4103 4104 -4070 -4103
		mu 0 4 3107 3108 3076 3075
		f 4 4105 -4097 4106 -4088
		mu 0 4 3092 3104 3103 3089
		f 4 4107 -4100 -4106 -4087
		mu 0 4 3091 3105 3104 3092
		f 4 4108 -4102 -4108 -4096
		mu 0 4 3102 3107 3106 3099
		f 4 4109 -4104 -4109 -4095
		mu 0 4 3101 3108 3107 3102
		f 4 -4072 4110 -4093 4111
		mu 0 4 3078 3077 3095 3098
		f 4 -4090 -4112 -4092 4112
		mu 0 4 3094 3078 3098 3097
		f 4 -4076 -4113 -4084 4113
		mu 0 4 3082 3081 3085 3088
		f 4 -4079 -4114 -4083 4114
		mu 0 4 3084 3082 3088 3087
		f 4 4115 4116 4117 4118
		mu 0 4 3109 3110 3111 3112
		f 4 4119 4120 4121 4122
		mu 0 4 3113 3114 3115 3116
		f 4 4123 -4123 4124 4125
		mu 0 4 3117 3113 3116 3118
		f 4 4126 4127 4128 4129
		mu 0 4 3119 3120 3121 3122
		f 4 4130 4131 4132 4133
		mu 0 4 3123 3124 3125 3126
		f 4 4134 -4119 4135 -4121
		mu 0 4 3127 3109 3112 3128
		f 4 4136 -4127 4137 4138
		mu 0 4 3129 3130 3131 3132
		f 4 -4132 4139 4140 4141
		mu 0 4 3133 3134 3135 3136
		f 4 4142 4143 -4124 4144
		mu 0 4 3137 3138 3113 3117
		f 4 4145 4146 -4120 -4144
		mu 0 4 3138 3139 3114 3113
		f 4 4147 4148 -4135 -4147
		mu 0 4 3140 3141 3109 3127
		f 4 4149 4150 -4116 -4149
		mu 0 4 3141 3142 3110 3109
		f 4 4151 -4143 4152 -4134
		mu 0 4 3126 3138 3137 3123
		f 4 4153 -4146 -4152 -4133
		mu 0 4 3125 3139 3138 3126
		f 4 4154 -4148 -4154 -4142
		mu 0 4 3136 3141 3140 3133
		f 4 4155 -4150 -4155 -4141
		mu 0 4 3135 3142 3141 3136
		f 4 -4118 4156 -4139 4157
		mu 0 4 3112 3111 3129 3132
		f 4 -4136 -4158 -4138 4158
		mu 0 4 3128 3112 3132 3131
		f 4 -4122 -4159 -4130 4159
		mu 0 4 3116 3115 3119 3122
		f 4 -4125 -4160 -4129 4160
		mu 0 4 3118 3116 3122 3121;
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
createNode skinCluster -n "DETALES_Korona_DETALES_skinCluster";
	rename -uid "03749983-46B5-2421-6254-19BED32FCF36";
	setAttr -s 2353 ".wl";
	setAttr ".wl[0:499].w"
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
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
	setAttr ".wl[500:999].w"
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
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
	setAttr ".wl[1000:1499].w"
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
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
	setAttr ".wl[1500:1999].w"
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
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
	setAttr ".wl[2000:2352].w"
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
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
createNode phong -n "skeldarTexture_PlayerMale_Details";
	rename -uid "146A8CED-4F50-D591-3F76-0691FCFE2924";
	addAttr -ci true -sn "skeldarTexture" -ln "skeldarTexture" -dt "string";
	setAttr ".dc" 1;
	setAttr ".sc" -type "float3" 0.2 0.2 0.2 ;
	setAttr ".rfl" 0;
	setAttr ".skeldarTexture" -type "string" "PlayerMale/PlayerMale_Details_Color.jpg";
createNode file -n "PlayerMale_Details_color";
	rename -uid "88A73517-44FB-BD49-2727-F098AF72460C";
	addAttr -ci true -sn "skeldarAssetImage" -ln "skeldarAssetImage" -dt "string";
	setAttr ".ftn" -type "string" "PlayerMale/PlayerMale_Details_Color.jpg";
	setAttr ".cs" -type "string" "sRGB";
	setAttr ".ifr" yes;
	setAttr ".skeldarAssetImage" -type "string" "PlayerMale/PlayerMale_Details_Color.jpg";
createNode place2dTexture -n "PlayerMale_Details_color_place2d";
	rename -uid "A88A0DC3-430B-A836-C15A-0286B63AB7BA";
createNode shadingEngine -n "skeldarTexture_PlayerMale_DetailsSG";
	rename -uid "8A1D5E5F-4240-50D7-AC5C-3487EDFAE775";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo1";
	rename -uid "B178F5E2-44F8-6D1B-FF5B-31A8B4D6E627";
createNode dagPose -n "bindPose1";
	rename -uid "6FA3AC7A-4BC6-87D8-3AB6-56B292AB5A5A";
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
connectAttr "DETALES_Korona_DETALES_skinCluster.og[0]" "DETALES_Korona_DETALESShape.i"
		;
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "skeldarTexture_PlayerMale_DetailsSG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "skeldarTexture_PlayerMale_DetailsSG.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "DETALES_Korona_DETALESShapeOrig.w" "DETALES_Korona_DETALES_skinCluster.ip[0].ig"
		;
connectAttr "DETALES_Korona_DETALESShapeOrig.o" "DETALES_Korona_DETALES_skinCluster.orggeom[0]"
		;
connectAttr "Neck.wm" "DETALES_Korona_DETALES_skinCluster.ma[0]";
connectAttr "Head.wm" "DETALES_Korona_DETALES_skinCluster.ma[1]";
connectAttr "Jaw.wm" "DETALES_Korona_DETALES_skinCluster.ma[2]";
connectAttr "Right_Eye.wm" "DETALES_Korona_DETALES_skinCluster.ma[3]";
connectAttr "Left_Eye.wm" "DETALES_Korona_DETALES_skinCluster.ma[4]";
connectAttr "Neck.liw" "DETALES_Korona_DETALES_skinCluster.lw[0]";
connectAttr "Head.liw" "DETALES_Korona_DETALES_skinCluster.lw[1]";
connectAttr "Jaw.liw" "DETALES_Korona_DETALES_skinCluster.lw[2]";
connectAttr "Right_Eye.liw" "DETALES_Korona_DETALES_skinCluster.lw[3]";
connectAttr "Left_Eye.liw" "DETALES_Korona_DETALES_skinCluster.lw[4]";
connectAttr "Neck.obcc" "DETALES_Korona_DETALES_skinCluster.ifcl[0]";
connectAttr "Head.obcc" "DETALES_Korona_DETALES_skinCluster.ifcl[1]";
connectAttr "Jaw.obcc" "DETALES_Korona_DETALES_skinCluster.ifcl[2]";
connectAttr "Right_Eye.obcc" "DETALES_Korona_DETALES_skinCluster.ifcl[3]";
connectAttr "Left_Eye.obcc" "DETALES_Korona_DETALES_skinCluster.ifcl[4]";
connectAttr "bindPose1.msg" "DETALES_Korona_DETALES_skinCluster.bp";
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
connectAttr "DETALES_Korona_DETALESShape.iog" "skeldarTexture_PlayerMale_DetailsSG.dsm"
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
// End of PlayerMale_Crown.ma
