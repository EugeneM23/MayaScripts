//Maya ASCII 2027 scene
//Name: PlayerMale_Headband.ma
//Last modified: Wed, Dec 09, 2026 02:55:29 PM
//Codeset: 1252
requires maya "2027";
currentUnit -l centimeter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2027";
fileInfo "version" "2027";
fileInfo "cutIdentifier" "202607171511-52c21617ee";
fileInfo "osv" "Windows 11 Pro v2009 (Build: 26300)";
fileInfo "UUID" "FEEC8DB9-4727-6306-8BA3-ADB721C182C6";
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
createNode transform -n "PlayerMale_Headband";
	rename -uid "CC2C7BBC-4C6E-ECF7-8B5C-3CB602ACD758";
createNode transform -n "DETALES_Powjazka_green_DETALES" -p "PlayerMale_Headband";
	rename -uid "2A4F7552-4D88-1E57-903B-6BA9D0E530FD";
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
createNode mesh -n "DETALES_Powjazka_green_DETALESShape" -p "DETALES_Powjazka_green_DETALES";
	rename -uid "6CF6AD53-4D6B-DE85-B9CD-E182B083ECA3";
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
createNode mesh -n "DETALES_Powjazka_green_DETALESShapeOrig" -p "DETALES_Powjazka_green_DETALES";
	rename -uid "19E111D1-4BFF-BC88-6739-BEADA4C2E448";
	setAttr -k off ".v";
	setAttr ".io" yes;
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 496 ".uvst[0].uvsp";
	setAttr ".uvst[0].uvsp[0:249]" -type "float2" 0.9825474 0.3124513 0.9825474
		 0.29641259 0.99603236 0.29641259 0.99603236 0.3124513 0.96906269 0.3124513 0.96906269
		 0.29641259 0.95557797 0.3124513 0.95557797 0.29641259 0.9825474 0.28037381 0.99603236
		 0.28037381 0.96906269 0.28037381 0.95557797 0.28037381 0.99603236 0.32849014 0.9825474
		 0.32849014 0.96906269 0.32849014 0.95557797 0.32849014 0.99603236 0.34452885 0.9825474
		 0.34452885 0.96906269 0.34452885 0.95557797 0.34452885 0.99603236 0.36056763 0.9825474
		 0.36056763 0.96906269 0.36056763 0.95557797 0.36056763 0.99603236 0.37660635 0.9825474
		 0.37660635 0.96906269 0.37660635 0.95557797 0.37660635 0.99603236 0.39264512 0.9825474
		 0.39264512 0.96906269 0.39264512 0.95557797 0.39264512 0.99603236 0.4086839 0.99603236
		 0.42472267 0.9825474 0.42472267 0.9825474 0.4086839 0.96906269 0.42472267 0.96906269
		 0.4086839 0.95557797 0.42472267 0.95557797 0.4086839 0.99603236 0.44076145 0.99603236
		 0.45680016 0.9825474 0.45680016 0.9825474 0.44076145 0.96906269 0.45680016 0.96906269
		 0.44076145 0.95557797 0.45680016 0.95557797 0.44076145 0.99603236 0.47283888 0.99603236
		 0.48887753 0.9825474 0.48887753 0.9825474 0.47283888 0.96906269 0.48887753 0.96906269
		 0.47283888 0.95557797 0.48887753 0.95557797 0.47283888 0.99603236 0.50474274 0.99603236
		 0.52078128 0.9825474 0.52078128 0.9825474 0.50474274 0.96906269 0.52078128 0.96906269
		 0.50474274 0.95557797 0.52078128 0.95557797 0.50474274 0.99603236 0.5368197 0.9825474
		 0.53681976 0.96906269 0.53681976 0.95557797 0.53681976 0.99603236 0.071869984 0.99603236
		 0.087908894 0.9825474 0.087908894 0.9825474 0.071869984 0.96906269 0.087908894 0.96906269
		 0.071869984 0.95557797 0.087908894 0.95557797 0.071869984 0.99603236 0.55303264 0.9825474
		 0.55303264 0.96906269 0.55303264 0.95557797 0.55303264 0.99603236 0.10394761 0.9825474
		 0.10394761 0.96906269 0.10394761 0.95557797 0.10394761 0.99603236 0.11998633 0.9825474
		 0.11998633 0.96906269 0.11998633 0.95557797 0.11998633 0.99603236 0.13602521 0.9825474
		 0.13602521 0.99603236 0.15206392 0.9825474 0.15206392 0.99603236 0.16810264 0.9825474
		 0.16810264 0.96906269 0.13602521 0.96906269 0.15206392 0.96906269 0.16810264 0.95557797
		 0.13602521 0.95557797 0.15206392 0.95557797 0.16810264 0.99603236 0.18414129 0.9825474
		 0.18414129 0.99603236 0.20018019 0.9825474 0.20018019 0.99603236 0.21621878 0.9825474
		 0.21621878 0.99603236 0.23225762 0.9825474 0.23225762 0.99603236 0.24829628 0.9825474
		 0.24829628 0.99603236 0.2643351 0.9825474 0.2643351 0.96906269 0.18414129 0.96906269
		 0.20018019 0.96906269 0.21621878 0.95557797 0.18414129 0.95557797 0.20018019 0.95557797
		 0.21621878 0.96906269 0.23225762 0.96906269 0.24829628 0.96906269 0.2643351 0.95557797
		 0.23225762 0.95557797 0.24829628 0.95557797 0.2643351 0.99370623 0.32849014 0.99370617
		 0.3124513 0.99603236 0.3124513 0.99603236 0.32849014 0.9825474 0.3124513 0.9825474
		 0.32849014 0.96906269 0.32849014 0.96906269 0.3124513 0.96389079 0.3124513 0.96389079
		 0.32849014 0.95557797 0.32849014 0.95557797 0.3124513 0.99370623 0.34452885 0.99603236
		 0.34452885 0.9825474 0.34452885 0.96906269 0.34452885 0.96389079 0.34452885 0.95557797
		 0.34452885 0.99370617 0.29641259 0.99603236 0.29641259 0.96906269 0.29641259 0.9825474
		 0.29641259 0.95557797 0.29641259 0.96389079 0.29641259 0.99370617 0.28037381 0.99603236
		 0.28037381 0.96906269 0.28037381 0.9825474 0.28037381 0.96389079 0.28037381 0.95557797
		 0.28037381 0.99370617 0.2643351 0.99603236 0.2643351 0.96906269 0.2643351 0.9825474
		 0.2643351 0.96389079 0.2643351 0.95557797 0.2643351 0.99370617 0.24829628 0.99603236
		 0.24829628 0.96906269 0.24829628 0.9825474 0.24829628 0.96389079 0.24829628 0.95557797
		 0.24829628 0.99370617 0.23225762 0.99603236 0.23225762 0.96906269 0.23225762 0.9825474
		 0.23225762 0.96389079 0.23225762 0.95557797 0.23225762 0.99603236 0.21621878 0.99370623
		 0.21621878 0.99370617 0.20018019 0.99603236 0.20018019 0.9825474 0.21621878 0.96906269
		 0.21621878 0.96906269 0.20018019 0.9825474 0.20018019 0.96389079 0.20018019 0.96389079
		 0.21621878 0.95557797 0.21621878 0.95557797 0.20018019 0.99603236 0.18414129 0.99370623
		 0.18414129 0.99370617 0.16810264 0.99603236 0.16810264 0.9825474 0.18414129 0.96906269
		 0.18414129 0.96906269 0.16810264 0.9825474 0.16810264 0.96389079 0.16810264 0.96389079
		 0.18414129 0.95557797 0.18414129 0.95557797 0.16810264 0.99603236 0.15206392 0.99370623
		 0.15206392 0.99370617 0.13602521 0.99603236 0.13602521 0.9825474 0.15206392 0.96906269
		 0.15206392 0.96906269 0.13602521 0.9825474 0.13602521 0.96389079 0.13602521 0.96389079
		 0.15206392 0.95557797 0.15206392 0.95557797 0.13602521 0.99603236 0.11998633 0.99370623
		 0.11998633 0.99370617 0.10394761 0.99603236 0.10394761 0.9825474 0.11998633 0.96906269
		 0.11998633 0.96906269 0.10394761 0.9825474 0.10394761 0.96389079 0.10394761 0.96389079
		 0.11998633 0.95557797 0.11998633 0.95557797 0.10394761 0.99370617 0.087908894 0.99603236
		 0.087908894 0.96906269 0.087908894 0.9825474 0.087908894 0.96389079 0.087908894 0.95557797
		 0.087908894 0.99603236 0.55303264 0.99370623 0.55303264 0.99370617 0.53716844 0.99603236
		 0.53716844 0.9825474 0.55303264 0.96906269 0.55303264 0.96906269 0.53716844 0.9825474
		 0.53716844 0.96389079 0.53716844 0.96389079 0.5530327 0.95557797 0.55303264 0.95557797
		 0.53716844 0.99370623 0.071869984 0.99603236 0.071869984 0.96906269 0.071869984 0.9825474
		 0.071869984 0.96389079 0.071869984 0.95557797 0.071869984 0.99370617 0.52112931 0.99603236
		 0.52112925 0.96906269 0.52112925 0.9825474 0.52112925 0.96389079 0.52112925 0.95557797
		 0.52112925;
	setAttr ".uvst[0].uvsp[250:495]" 0.99370617 0.50509053 0.99603236 0.50509053
		 0.96906269 0.50509053 0.9825474 0.50509053 0.95557797 0.50509053 0.96389079 0.50509053
		 0.99370617 0.48887753 0.99603236 0.48887753 0.99603236 0.47283888 0.99370617 0.47283888
		 0.99603236 0.45680016 0.99370617 0.45680022 0.96906269 0.48887753 0.9825474 0.48887753
		 0.96906269 0.47283888 0.9825474 0.47283888 0.96906269 0.45680016 0.9825474 0.45680016
		 0.95557797 0.48887753 0.96389079 0.48887753 0.95557797 0.47283888 0.96389079 0.47283888
		 0.95557797 0.45680016 0.96389079 0.45680016 0.99370617 0.44076145 0.99603236 0.44076145
		 0.99603236 0.42472267 0.99370617 0.42472267 0.99370617 0.4086839 0.99603236 0.4086839
		 0.99370617 0.39264512 0.99603236 0.39264512 0.99370617 0.37660635 0.99603236 0.37660635
		 0.99370617 0.36056763 0.99603236 0.36056763 0.96906269 0.44076145 0.9825474 0.44076145
		 0.96906269 0.42472267 0.9825474 0.42472267 0.96906269 0.4086839 0.9825474 0.4086839
		 0.95557797 0.44076145 0.96389079 0.44076145 0.95557797 0.42472267 0.96389079 0.42472267
		 0.95557797 0.4086839 0.96389079 0.4086839 0.96906269 0.39264512 0.9825474 0.39264512
		 0.96906269 0.37660635 0.9825474 0.37660635 0.96906269 0.36056763 0.9825474 0.36056763
		 0.95557797 0.39264512 0.96389079 0.39264512 0.95557797 0.37660635 0.96389079 0.37660635
		 0.95557797 0.36056763 0.96389079 0.36056763 0.94576681 0.32666892 0.94576681 0.3107121
		 0.95200175 0.3107121 0.95200175 0.32666892 0.93604523 0.29475528 0.9432103 0.29475528
		 0.943887 0.3107121 0.93604523 0.3107121 0.94576681 0.34262574 0.95200175 0.34262574
		 0.94473642 0.27879846 0.93604523 0.27879846 0.94576681 0.29475528 0.95200175 0.29475528
		 0.94366187 0.32666892 0.93604523 0.32666892 0.94576681 0.27879846 0.95200175 0.27879846
		 0.94332379 0.34262568 0.93604523 0.34262574 0.94576681 0.26284164 0.95200175 0.26284164
		 0.94473642 0.35858285 0.93604523 0.35858285 0.94576681 0.24688487 0.95200175 0.24688487
		 0.94473642 0.37453932 0.95200175 0.35858285 0.95200175 0.37453932 0.94576681 0.23092811
		 0.95200175 0.23092811 0.94473642 0.39049613 0.95200175 0.39049613 0.94576681 0.21497129
		 0.94576681 0.1990145 0.95200175 0.1990145 0.95200175 0.21497129 0.94473642 0.42241013
		 0.94473642 0.40645331 0.95200175 0.40645331 0.95200175 0.42241013 0.94576681 0.18305765
		 0.94576681 0.1671005 0.95200175 0.1671005 0.95200175 0.18305765 0.94473642 0.45432407
		 0.94473642 0.43836689 0.95200175 0.43836689 0.95200175 0.45432407 0.94576681 0.15114368
		 0.94576681 0.1351869 0.95200175 0.1351869 0.95200175 0.15114368 0.94473642 0.48623699
		 0.94473642 0.47028017 0.95200175 0.47028017 0.95200175 0.48623699 0.94576681 0.11923005
		 0.94576681 0.10327324 0.95200175 0.10327324 0.95200175 0.11923005 0.94473642 0.51815093
		 0.94473642 0.50219417 0.95200175 0.50219417 0.95200175 0.51815093 0.94576681 0.087316439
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
		 0.95200175 0.29475528 0.95200175 0.3107121 0.95200175 0.32666892 0.95200175 0.34262574;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 360 ".vt";
	setAttr ".vt[0:165]"  2.19897056 193.4888916 10.31189823 2.026520491 195.29057312 9.87599182
		 -0.9902001 195.2568512 10.048027039 -1.076457262 193.50526428 10.73578167 -1.11409402 192.13911438 11.030065536
		 2.612602 192.16699219 10.72043419 -1.16681337 190.43836975 10.93549633 2.58819389 190.51147461 10.59287071
		 0.53274435 195.29032898 10.16262054 0.73470783 193.50296021 10.76988029 0.95159537 192.13917542 11.19161797
		 0.8948279 190.49208069 11.063975334 3.96742344 193.37342834 9.53097153 3.77769852 195.1672821 9.30430698
		 4.3522172 192.13772583 9.68470669 4.44421673 190.51754761 9.47298241 5.79973269 193.37295532 8.098104477
		 5.58982229 195.17260742 7.85855293 6.067642212 192.063018799 8.16219425 5.96058226 190.56550598 7.90857792
		 7.41199017 193.27685547 6.12386179 7.2697506 195.17453003 5.89892435 7.63971424 191.96496582 6.072686672
		 7.27375889 190.62562561 5.90775537 8.5400753 193.15515137 3.73865056 8.27171516 195.13638306 3.62182045
		 8.69325256 191.87010193 3.77584147 8.2250433 190.56077576 3.69282913 9.075261116 193.030654907 1.46353984
		 8.85331726 195.036956787 1.34926999 9.1520853 191.8248291 1.55419445 8.70767689 190.59870911 1.60745049
		 9.87831974 192.96939087 -2.13645363 9.69881725 194.91275024 -2.28578019 9.88243675 191.61758423 -2.021304607
		 9.36539364 190.45211792 -2.020246029 9.59330845 193.0036010742 -6.37504101 9.091826439 194.84216309 -6.47871876
		 9.96320057 191.64950562 -6.42794514 9.62623978 190.47712708 -6.11831665 7.99159384 193.13024902 -9.51571655
		 7.45816326 194.82624817 -9.2589798 8.32152081 191.65437317 -9.57990456 8.05739975 190.46606445 -9.3581543
		 5.051549435 193.18782043 -12.10195827 4.81411982 194.83657837 -11.4843626 5.065927982 191.69714355 -12.071990013
		 5.14882135 190.50762939 -11.8794241 2.77835941 193.21398926 -13.028956413 2.61261392 194.90724182 -12.23350811
		 2.8295393 191.70639038 -12.99716854 2.8883481 190.46002197 -12.82541561 -0.76563823 193.19795227 -13.060837746
		 -0.86379385 194.88829041 -12.21941853 -0.79444152 191.70001221 -13.12160587 -0.86228275 190.55250549 -13.10544682
		 0.90633082 194.86741638 -12.26290798 1.07973218 193.22799683 -13.30762577 1.055596948 191.71376038 -13.27190304
		 1.060206175 190.45832825 -12.98133564 6.12629986 194.85704041 -10.70202637 6.47561932 193.15898132 -11.11285973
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
		 8.1898632 191.99337769 -3.63382435 7.95563602 191.98413086 -5.32003736;
	setAttr ".vt[166:331]" 8.17909241 191.18237305 -3.59937406 8.04005146 191.19445801 -5.29267645
		 6.91987228 194.0051574707 -6.7336483 7.22529364 192.94581604 -6.9442482 6.35824728 193.005355835 -8.28201294
		 6.058469772 194.037506104 -7.89808798 7.35685825 191.98858643 -6.90015984 6.47925854 192.025497437 -8.29911041
		 7.47543764 191.16937256 -6.84927559 6.58428335 191.16644287 -8.22606945 4.99384546 194.016159058 -9.022468567
		 5.23461199 193.0018615723 -9.46861839 3.89903235 193.022216797 -10.36731529 3.73113108 194.0014648438 -9.72707367
		 5.27338791 191.98480225 -9.41680145 3.96470571 191.96569824 -10.25394058 5.33842421 191.097259521 -9.35013676
		 4.048622131 191.073501587 -10.17084312 2.3682313 193.046463013 -10.929739 2.26767278 194.017303467 -10.40760994
		 2.36919308 192.022369385 -10.91620255 2.4137392 191.10627747 -10.89726257 0.77403301 194.015060425 -10.66105843
		 0.83299154 193.067321777 -11.23313999 -0.85988283 193.081085205 -10.92518234 -0.86563933 194.04347229 -10.53284645
		 0.83014983 192.064651489 -11.19851112 -0.85732538 192.1161499 -11.013656616 0.8601656 191.13265991 -11.096118927
		 -0.88113666 191.26689148 -10.9688015 -2.83356452 193.099227905 -10.62630653 -2.74403834 194.031982422 -10.19590759
		 -2.83341479 192.11024475 -10.77758598 -2.85223722 191.26754761 -10.7225914 -4.69912338 193.038085938 -9.70711136
		 -4.5619688 193.99838257 -9.46390915 -4.79181433 192.16746521 -9.7776804 -4.87212467 191.33921814 -9.75926971
		 -6.45438147 192.76074219 -8.043496132 -6.2316432 193.83241272 -7.84584379 -7.48056221 193.90196228 -5.47699785
		 -7.67942095 192.75558472 -5.62892008 -7.8103013 193.95339966 -2.86156273 -7.9894352 192.86442566 -2.93565845
		 -6.52210093 191.92199707 -8.0014505386 -7.75232363 191.83813477 -5.60313177 -7.92079163 191.99571228 -2.95586586
		 -6.66419554 191.18835449 -8.069923401 -7.73958206 191.1272583 -5.51627588 -7.77033997 191.22744751 -2.92025185
		 -7.64116192 192.98974609 -0.53687465 -7.60549974 194.064788818 -0.51256073 -7.16096258 194.24040222 1.59862852
		 -7.25370741 193.12611389 1.57432103 -6.59192944 193.12336731 3.61954856 -6.52206755 194.18244934 3.59087753
		 -5.63948774 193.18421936 5.45093536 -5.54461336 194.15623474 5.40116644 -4.29545259 193.22857666 6.98938036
		 -4.11896753 194.15036011 6.85060692 -2.65751362 193.32655334 8.10187626 -2.49618936 194.21923828 7.84500933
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
		 -8.021295547 191.10357666 4.38814545 -8.65175915 191.099105835 2.037557364;
	setAttr ".vt[332:359]" -8.98685455 190.98678589 -0.22882877 -9.69157314 190.95823669 -3.30111718
		 -9.65431309 190.94235229 -6.37291145 -8.23241138 190.88685608 -9.49079323 -6.10831165 191.055877686 -11.50153065
		 -3.3445363 191.071060181 -12.80545139 -0.80656248 191.024749756 -13.069365501 1.06083107 191.021865845 -13.18899441
		 2.90985799 191.074630737 -12.95524311 5.13708115 191.068008423 -11.9905653 6.55912352 191.11022949 -11.046112061
		 8.27620602 191.18545532 -9.53471565 9.24068642 191.16175842 -8.021805763 9.87726879 191.18737793 -6.31925201
		 10.16587067 191.16299438 -4.27324581 9.66349506 191.15200806 -2.018186092 9.32095718 191.18086243 -0.47099179
		 8.9308567 191.27375793 1.58677602 8.47754383 191.2313385 3.76691866 7.45194006 191.22607422 6.014118195
		 6.1605916 191.18206787 8.085541725 4.46213341 191.16362 9.61279011 2.5887897 191.14842224 10.62206459
		 0.96393883 191.09664917 11.082121849 0.70756131 190.77713013 9.29842663 2.22480702 190.82501221 8.83648205
		 3.76301718 190.80662537 7.90203857 5.011318207 190.77175903 6.54866838;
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
createNode skinCluster -n "DETALES_Powjazka_green_DETALES_skinCluster";
	rename -uid "AB523464-4ED0-D328-C4E9-889485B650CF";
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
createNode phong -n "skeldarTexture_PlayerMale_Details";
	rename -uid "412A3CED-47D2-3262-04B1-DD8895A04E29";
	addAttr -ci true -sn "skeldarTexture" -ln "skeldarTexture" -dt "string";
	setAttr ".dc" 1;
	setAttr ".sc" -type "float3" 0.2 0.2 0.2 ;
	setAttr ".rfl" 0;
	setAttr ".skeldarTexture" -type "string" "PlayerMale/PlayerMale_Details_Color.jpg";
createNode file -n "PlayerMale_Details_color";
	rename -uid "5F69028F-4BFF-A92E-D731-94816FC40B98";
	addAttr -ci true -sn "skeldarAssetImage" -ln "skeldarAssetImage" -dt "string";
	setAttr ".ftn" -type "string" "PlayerMale/PlayerMale_Details_Color.jpg";
	setAttr ".cs" -type "string" "sRGB";
	setAttr ".ifr" yes;
	setAttr ".skeldarAssetImage" -type "string" "PlayerMale/PlayerMale_Details_Color.jpg";
createNode place2dTexture -n "PlayerMale_Details_color_place2d";
	rename -uid "485FECBB-42D3-B3D4-4EAC-649A15C1F92D";
createNode shadingEngine -n "skeldarTexture_PlayerMale_DetailsSG";
	rename -uid "A70363BB-45FF-CE64-6DDE-E983B5DD4ACB";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo1";
	rename -uid "0F016D32-4389-E14B-0130-DBA4CF350AB5";
createNode dagPose -n "bindPose1";
	rename -uid "1237DEA8-45CB-54B1-CC27-CCA7A6488988";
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
connectAttr "DETALES_Powjazka_green_DETALES_skinCluster.og[0]" "DETALES_Powjazka_green_DETALESShape.i"
		;
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "skeldarTexture_PlayerMale_DetailsSG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "skeldarTexture_PlayerMale_DetailsSG.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "DETALES_Powjazka_green_DETALESShapeOrig.w" "DETALES_Powjazka_green_DETALES_skinCluster.ip[0].ig"
		;
connectAttr "DETALES_Powjazka_green_DETALESShapeOrig.o" "DETALES_Powjazka_green_DETALES_skinCluster.orggeom[0]"
		;
connectAttr "Neck.wm" "DETALES_Powjazka_green_DETALES_skinCluster.ma[0]";
connectAttr "Head.wm" "DETALES_Powjazka_green_DETALES_skinCluster.ma[1]";
connectAttr "Jaw.wm" "DETALES_Powjazka_green_DETALES_skinCluster.ma[2]";
connectAttr "Right_Eye.wm" "DETALES_Powjazka_green_DETALES_skinCluster.ma[3]";
connectAttr "Left_Eye.wm" "DETALES_Powjazka_green_DETALES_skinCluster.ma[4]";
connectAttr "Neck.liw" "DETALES_Powjazka_green_DETALES_skinCluster.lw[0]";
connectAttr "Head.liw" "DETALES_Powjazka_green_DETALES_skinCluster.lw[1]";
connectAttr "Jaw.liw" "DETALES_Powjazka_green_DETALES_skinCluster.lw[2]";
connectAttr "Right_Eye.liw" "DETALES_Powjazka_green_DETALES_skinCluster.lw[3]";
connectAttr "Left_Eye.liw" "DETALES_Powjazka_green_DETALES_skinCluster.lw[4]";
connectAttr "Neck.obcc" "DETALES_Powjazka_green_DETALES_skinCluster.ifcl[0]";
connectAttr "Head.obcc" "DETALES_Powjazka_green_DETALES_skinCluster.ifcl[1]";
connectAttr "Jaw.obcc" "DETALES_Powjazka_green_DETALES_skinCluster.ifcl[2]";
connectAttr "Right_Eye.obcc" "DETALES_Powjazka_green_DETALES_skinCluster.ifcl[3]"
		;
connectAttr "Left_Eye.obcc" "DETALES_Powjazka_green_DETALES_skinCluster.ifcl[4]"
		;
connectAttr "bindPose1.msg" "DETALES_Powjazka_green_DETALES_skinCluster.bp";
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
connectAttr "DETALES_Powjazka_green_DETALESShape.iog" "skeldarTexture_PlayerMale_DetailsSG.dsm"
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
// End of PlayerMale_Headband.ma
