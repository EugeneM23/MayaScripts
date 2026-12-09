//Maya ASCII 2027 scene
//Name: PlayerMale_FaceScarf.ma
//Last modified: Wed, Dec 09, 2026 02:55:39 PM
//Codeset: 1252
requires maya "2027";
currentUnit -l centimeter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2027";
fileInfo "version" "2027";
fileInfo "cutIdentifier" "202607171511-52c21617ee";
fileInfo "osv" "Windows 11 Pro v2009 (Build: 26300)";
fileInfo "UUID" "D6BCEB0C-4F57-9920-BD27-B18914930C2A";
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
createNode transform -n "PlayerMale_FaceScarf";
	rename -uid "2DAF0B5D-4120-96CF-E087-3791F3520C47";
createNode transform -n "DETALES_Sharfik_face_DETALES" -p "PlayerMale_FaceScarf";
	rename -uid "3A469A24-4B8C-2AAE-3739-328A67D60FC2";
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
createNode mesh -n "DETALES_Sharfik_face_DETALESShape" -p "DETALES_Sharfik_face_DETALES";
	rename -uid "1756F849-4C57-F0E9-5173-6FB19B405B76";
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
createNode mesh -n "DETALES_Sharfik_face_DETALESShapeOrig" -p "DETALES_Sharfik_face_DETALES";
	rename -uid "FCEC661A-4238-5943-B25A-C49BA3B4B424";
	setAttr -k off ".v";
	setAttr ".io" yes;
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 1050 ".uvst[0].uvsp";
	setAttr ".uvst[0].uvsp[0:249]" -type "float2" 0.35247138 0.18168026 0.14171559
		 0.39465851 0.14089137 0.38635767 0.33680704 0.18168026 0.36813548 0.18168026 0.14073342
		 0.4029423 0.13836414 0.37795615 0.32114294 0.18168026 0.13804609 0.4112947 0.38379958
		 0.18168026 0.13472085 0.36933112 0.30547884 0.18168026 0.13423812 0.41984934 0.39946392
		 0.18168026 0.13018887 0.36080915 0.2898145 0.18168026 0.12954277 0.42828357 0.41512802
		 0.18168026 0.27415064 0.18168026 0.12481581 0.35207957 0.43079212 0.18168026 0.12400216
		 0.43690878 0.1190633 0.34349453 0.2584863 0.18168026 0.11808485 0.44538206 0.44645622
		 0.18168026 0.11278431 0.33451822 0.24282221 0.18168026 0.1116336 0.45423609 0.46212032
		 0.18168026 0.10684648 0.32617846 0.22715789 0.1816805 0.10553557 0.4624601 0.47778466
		 0.18168026 0.10162008 0.31882393 0.21149355 0.1816805 0.10016805 0.46971238 0.493449
		 0.1816805 0.097037762 0.3121295 0.19582967 0.1816805 0.095457196 0.47631717 0.50911266
		 0.1816805 0.094045132 0.30671847 0.18016557 0.1816805 0.524777 0.1816805 0.092360735
		 0.48166904 0.089817464 0.31803352 0.093583703 0.3211664 0.088352084 0.47027543 0.092178106
		 0.46721563 0.086196452 0.32767215 0.090394348 0.33110383 0.084917605 0.46056914 0.089181066
		 0.45721892 0.08277832 0.33947316 0.087173834 0.3419213 0.081727624 0.44870484 0.08616972
		 0.44634169 0.079327583 0.35003731 0.083850563 0.35214797 0.078481019 0.43807647 0.083043933
		 0.43605328 0.075931937 0.35983941 0.080555916 0.36208454 0.075274706 0.42821094 0.079941154
		 0.42605522 0.07209453 0.36966449 0.077177942 0.37136784 0.071627021 0.41831401 0.076742172
		 0.41670874 0.068213642 0.40936133 0.07368958 0.40772441 0.068509847 0.37854999 0.073953182
		 0.38029197 0.071537375 0.40041927 0.06534946 0.40068194 0.071660936 0.38755438 0.065479428
		 0.38717264 0.063054979 0.3939046 0.070713878 0.39397833 0.098454356 0.32598889 0.097141087
		 0.46248797 0.095426247 0.33460903 0.094279945 0.45381126 0.092506245 0.34378269 0.091537237
		 0.44458324 0.089205265 0.35367978 0.088427365 0.43462473 0.085648954 0.36376533 0.085065722
		 0.42447272 0.082570732 0.37310651 0.082167625 0.41507429 0.080019593 0.40682346 0.080264598
		 0.38131472 0.079122961 0.39954808 0.079228371 0.38857129 0.078870296 0.39405683 0.10229635
		 0.45683908 0.10349944 0.33173603 0.10798681 0.45003551 0.10905729 0.33864802 0.11424065
		 0.44167823 0.11514835 0.34712377 0.11997736 0.4333877 0.12072413 0.35552275 0.12526327
		 0.42464584 0.12584041 0.36436418 0.12931371 0.41713256 0.1297456 0.3719534 0.13264173
		 0.40932202 0.13292328 0.37982565 0.1348303 0.40177411 0.1349673 0.38741341 0.13607103
		 0.3946048 0.099454522 0.44983849 0.10052313 0.33868062 0.096477628 0.44273391 0.097409859
		 0.34572673 0.093794286 0.43349513 0.094549209 0.35491231 0.090685964 0.42309296 0.091241449
		 0.36525306 0.088419735 0.41398516 0.088800639 0.37431565 0.086612105 0.40599492 0.086839855
		 0.38226983 0.086202204 0.39905182 0.086296827 0.38920361 0.085956812 0.39412495 0.10458231
		 0.44528097 0.10556181 0.3433359 0.1108315 0.4379046 0.11166736 0.35083112 0.11602414
		 0.43007982 0.11670807 0.35875401 0.12104458 0.42112941 0.12155519 0.3677991 0.12460083
		 0.41429853 0.12497947 0.37469697 0.12771469 0.4071095 0.12795514 0.38194397 0.12947565
		 0.40060437 0.12959141 0.38848066 0.13035649 0.39455026 0.10149872 0.43954396 0.10236828
		 0.34901264 0.098900318 0.43194112 0.099624097 0.35656425 0.095675468 0.42166877 0.096202433
		 0.3667728 0.093400538 0.41214803 0.093745053 0.3762483 0.092572749 0.40497017 0.092779636
		 0.38340896 0.092000961 0.39907578 0.092094868 0.38929129 0.092104793 0.39418408 0.10725707
		 0.43463635 0.10803083 0.3540301 0.11267221 0.42730516 0.11330354 0.36146408 0.11748052
		 0.418805 0.11794737 0.37005511 0.1204434 0.41263634 0.12079126 0.37627968 0.12358904
		 0.4056083 0.12380165 0.38336697 0.1254288 0.39997309 0.12553325 0.38903376 0.12612164
		 0.39450949 0.10402083 0.42885828 0.10468411 0.35974497 0.10086626 0.41998813 0.10135975
		 0.36855295 0.098699272 0.41088495 0.099018365 0.37761277 0.097814143 0.40401158 0.09800148
		 0.38446805 0.097692728 0.3991434 0.097786903 0.38933301 0.097713053 0.394238 0.10853839
		 0.42388141 0.1091049 0.3648077 0.11319053 0.41652375 0.11361468 0.37225333 0.11613309
		 0.4106549 0.11644399 0.37817854 0.11883229 0.40390748 0.11901349 0.38498053 0.12020093
		 0.39933479 0.12029371 0.389568 0.1208722 0.39445883 0.10599321 0.37113461 0.10554874
		 0.41749591 0.1040822 0.37906602 0.10379022 0.40952924 0.10308695 0.38543275 0.10291725
		 0.40314457 0.10280299 0.39888027 0.10289109 0.3896943 0.10278374 0.39428666 0.10915369
		 0.41419679 0.10953411 0.37450227 0.11216384 0.40870506 0.1124382 0.38005012 0.1147117
		 0.40237778 0.11486316 0.38642079 0.11587638 0.39834636 0.11595088 0.39048636 0.11623013
		 0.39441794 0.10796708 0.38011023 0.10769457 0.4085595 0.10686469 0.38594118 0.10670418
		 0.40270862 0.10653698 0.38985315 0.10645115 0.3987917 0.10631472 0.39432076 0.11059457
		 0.40656066 0.11082798 0.38216397 0.11057967 0.40276384 0.11074018 0.38595939 0.11091453
		 0.39821267 0.11098826 0.39051837 0.11115855 0.39436793 0.5404411 0.1816805 0.087838888
		 0.48937443 0.089673027 0.29892701 0.16450147 0.1816805 0.55610543 0.1816805 0.083470702
		 0.49739212 0.085460171 0.29082584 0.14883713 0.1816805 0.57176954 0.1816805 0.079950213
		 0.50603765 0.082106933 0.28211325 0.13317302 0.1816805 0.58743364 0.1816805 0.077584863
		 0.51304334 0.079876661 0.27506208 0.11750896 0.1816805 0.60309798 0.1816805 0.075051069
		 0.52046722 0.10184462 0.18168002 0.077485323 0.26758969 0.075610697 0.26057673 0.086181
		 0.18168002 0.0712322 0.53505403 0.07304275 0.52744132 0.61876184 0.18168002 0.63442665
		 0.18168002;
	setAttr ".uvst[0].uvsp[250:499]" 0.073949516 0.25292873 0.070516616 0.18168002
		 0.069770932 0.54374737 0.65009004 0.18168002 0.072634995 0.24420542 0.054852515 0.18168002
		 0.069181323 0.55150861 0.66575414 0.18168002 0.07219547 0.23643756 0.039188176 0.18168002
		 0.072332025 0.22836185 0.023524076 0.18168002 0.68141824 0.18168002 0.069167495 0.55958587
		 0.69708258 0.18168002 0.072823405 0.22229362 0.082787275 0.47628838 0.084369898 0.31191435
		 0.078768909 0.46528193 0.080139965 0.32284206 0.074387074 0.45214531 0.075505599
		 0.33589214 0.070263684 0.44117242 0.071171597 0.34678382 0.066722333 0.43083635 0.067431957
		 0.35704988 0.063566983 0.42144847 0.064096659 0.36637533 0.060286343 0.41212976 0.060637474
		 0.37562931 0.057629764 0.40256783 0.057797372 0.38513842 0.056825221 0.3938444 0.077639818
		 0.48541316 0.079399526 0.302692 0.072920084 0.49385029 0.074843332 0.29416561 0.069239736
		 0.50362056 0.071351454 0.28432655 0.066866279 0.51353508 0.069168091 0.27436852 0.067665458
		 0.26367807 0.063533187 0.5331822 0.065162301 0.52419597 0.066195786 0.25466597 0.061512947
		 0.54282349 0.064386308 0.24498963 0.060654521 0.55134898 0.063674271 0.23644364 0.060504436
		 0.55966133 0.063676178 0.22812855 0.064154387 0.22124314 0.072030663 0.47359359 0.073563337
		 0.31440228 0.064764023 0.48321491 0.066483587 0.30464333 0.065608203 0.45812041 0.066843778
		 0.32974935 0.06058836 0.44566429 0.061584905 0.34210652 0.056819379 0.43339479 0.057580411
		 0.35430127 0.053964138 0.42350665 0.054535419 0.36413261 0.051292956 0.41338822 0.051670164
		 0.3741979 0.04957974 0.40362927 0.049769491 0.38392171 0.048817992 0.39376733 0.057150543
		 0.46642411 0.058547705 0.32128447 0.051276803 0.45213991 0.052399918 0.33545268 0.046165287
		 0.43664795 0.04699102 0.35084331 0.043029964 0.42534387 0.043638855 0.36208501 0.041362286
		 0.41478077 0.041768163 0.37261385 0.040371776 0.40426531 0.040575445 0.38310844 0.039927602
		 0.39368144 0.056720614 0.48889622 0.058550775 0.29880923 0.058921456 0.50655693 0.061090454
		 0.28119493 0.059782207 0.26665699 0.056014776 0.53139704 0.057337046 0.52106911 0.058653653
		 0.25630778 0.054518938 0.5417915 0.057364583 0.24588597 0.053866863 0.55104083 0.056883633
		 0.23662591 0.053725123 0.55960089 0.056899905 0.22806358 0.057175457 0.22034729 0.050758421
		 0.47271842 0.052277952 0.31486851 0.044660509 0.45672631 0.045873314 0.3307398 0.040174544
		 0.44006222 0.041067109 0.34731412 0.037486672 0.42812014 0.038150132 0.35920218 0.035298765
		 0.41680774 0.035744786 0.37047032 0.03331852 0.40493849 0.033536494 0.38229918 0.032923996
		 0.3936139 0.0469203 0.49088436 0.043602586 0.47738642 0.045213073 0.31006372 0.048789784
		 0.29663348 0.04763031 0.50360423 0.049743757 0.28393084 0.049764991 0.27072692 0.040042818
		 0.4609924 0.041338533 0.32638562 0.035030186 0.44417503 0.036003008 0.34310296 0.03115356
		 0.43198177 0.031892598 0.35521901 0.028508663 0.41914746 0.029000998 0.368 0.026621163
		 0.40613809 0.026863486 0.38097036 0.026026309 0.39354739 0.047546387 0.52873164 0.04739964
		 0.51680845 0.050138712 0.2588101 0.04648447 0.54027337 0.049299717 0.24725097 0.046097755
		 0.5494296 0.049085975 0.23808944 0.045800209 0.55876189 0.048963249 0.22875309 0.049082398
		 0.21977347 0.038615465 0.49113816 0.037154913 0.4784832 0.038787603 0.30884284 0.040490925
		 0.29621941 0.033118725 0.46328008 0.034459829 0.32396466 0.028187752 0.44603315 0.029197797
		 0.34111303 0.023703992 0.43415776 0.024486423 0.35289961 0.019519031 0.42024788 0.020034373
		 0.3667261 0.016873181 0.40590391 0.017112941 0.38101619 0.016126692 0.39345178 0.039738655
		 0.50277752 0.041837081 0.2846055 0.041245043 0.27147543 0.038299561 0.5264861 0.038895845
		 0.5158959 0.040851295 0.26087725 0.037512064 0.53813797 0.040287495 0.24921364 0.037075758
		 0.54869038 0.040051937 0.23865592 0.036891699 0.55769461 0.04003787 0.22965014 0.039483011
		 0.22020561 0.35063151 0.20467228 0.37505367 0.20467234 0.3262091 0.20467226 0.39947608
		 0.20467281 0.30178669 0.2046721 0.42389849 0.20467281 0.27736428 0.20467257 0.4483209
		 0.20467186 0.25294188 0.20467305 0.4727433 0.20467186 0.22851972 0.20467186 0.49716571
		 0.20467186 0.20409732 0.20467186 0.52158815 0.20467186 0.17967491 0.20467186 0.54601055
		 0.20467186 0.1552525 0.20467091 0.57043272 0.20467186 0.13083033 0.20467091 0.59485537
		 0.20467091 0.10640793 0.20467091 0.6192773 0.20467091 0.081985518 0.20467091 0.64369994
		 0.20467091 0.057563111 0.20467091 0.66812235 0.20467091 0.033140704 0.20467091 0.69254476
		 0.20467091 0.008718295 0.20467091 0.036157608 0.56712705 0.04575026 0.56774205 0.053856611
		 0.56732076 0.060855269 0.56655425 0.069547296 0.56566197 0.0078599751 0.18168002
		 0.14774829 0.39471537 0.14171559 0.39465851 0.14089137 0.38635767 0.14704823 0.38624501
		 0.14688718 0.40317142 0.14073342 0.4029423 0.13836414 0.37795615 0.14385453 0.37666234
		 0.13804609 0.4112947 0.14351118 0.41269267 0.13472085 0.36933112 0.13950245 0.36699596
		 0.13423812 0.41984934 0.13897425 0.42227525 0.13018887 0.36080915 0.13474517 0.35819238
		 0.12954277 0.42828357 0.13404804 0.43098718 0.12876569 0.34880975 0.12481581 0.35207957
		 0.12788856 0.44025397 0.12400216 0.43690878 0.1190633 0.34349453 0.12319015 0.34045413
		 0.11808485 0.44538206 0.12215239 0.44850135 0.11278431 0.33451822 0.11623791 0.32999429
		 0.1116336 0.45423609 0.11499912 0.45882583 0.10684648 0.32617846 0.10987255 0.32034904
		 0.10553557 0.4624601 0.10844851 0.46834671 0.10162008 0.31882393 0.10468864 0.31142473
		 0.10016805 0.46971238 0.10309309 0.47716922 0.097037762 0.3121295 0.10030095 0.30291015
		 0.095457196 0.47631717 0.098541856 0.48559713 0.094045132 0.30671847 0.09723489 0.29670504
		 0.095356703 0.4917416 0.092360735 0.48166904 0.089817464 0.31803352 0.093583703 0.3211664
		 0.088352084 0.47027543;
	setAttr ".uvst[0].uvsp[500:749]" 0.092178106 0.46721563 0.086196452 0.32767215
		 0.090394348 0.33110383 0.084917605 0.46056914 0.089181066 0.45721892 0.08277832 0.33947316
		 0.087173834 0.3419213 0.081727624 0.44870484 0.08616972 0.44634169 0.079327583 0.35003731
		 0.083850563 0.35214797 0.078481019 0.43807647 0.083043933 0.43605328 0.075931937
		 0.35983941 0.080555916 0.36208454 0.075274706 0.42821094 0.079941154 0.42605522 0.07209453
		 0.36966449 0.077177942 0.37136784 0.071627021 0.41831401 0.076742172 0.41670874 0.068213642
		 0.40936133 0.07368958 0.40772441 0.068509847 0.37854999 0.073953182 0.38029197 0.071537375
		 0.40041927 0.06534946 0.40068194 0.071660936 0.38755438 0.065479428 0.38717264 0.063054979
		 0.3939046 0.070713878 0.39397833 0.098454356 0.32598889 0.097141087 0.46248797 0.095426247
		 0.33460903 0.094279945 0.45381126 0.092506245 0.34378269 0.091537237 0.44458324 0.089205265
		 0.35367978 0.088427365 0.43462473 0.085648954 0.36376533 0.085065722 0.42447272 0.082570732
		 0.37310651 0.082167625 0.41507429 0.080019593 0.40682346 0.080264598 0.38131472 0.079122961
		 0.39954808 0.079228371 0.38857129 0.078870296 0.39405683 0.10229635 0.45683908 0.10349944
		 0.33173603 0.10798681 0.45003551 0.10905729 0.33864802 0.11424065 0.44167823 0.11514835
		 0.34712377 0.11997736 0.4333877 0.12072413 0.35552275 0.12526327 0.42464584 0.12584041
		 0.36436418 0.12931371 0.41713256 0.1297456 0.3719534 0.13264173 0.40932202 0.13292328
		 0.37982565 0.1348303 0.40177411 0.1349673 0.38741341 0.13607103 0.3946048 0.099454522
		 0.44983849 0.10052313 0.33868062 0.096477628 0.44273391 0.097409859 0.34572673 0.093794286
		 0.43349513 0.094549209 0.35491231 0.090685964 0.42309296 0.091241449 0.36525306 0.088419735
		 0.41398516 0.088800639 0.37431565 0.086612105 0.40599492 0.086839855 0.38226983 0.086202204
		 0.39905182 0.086296827 0.38920361 0.085956812 0.39412495 0.10458231 0.44528097 0.10556181
		 0.3433359 0.1108315 0.4379046 0.11166736 0.35083112 0.11602414 0.43007982 0.11670807
		 0.35875401 0.12104458 0.42112941 0.12155519 0.3677991 0.12460083 0.41429853 0.12497947
		 0.37469697 0.12771469 0.4071095 0.12795514 0.38194397 0.12947565 0.40060437 0.12959141
		 0.38848066 0.13035649 0.39455026 0.10149872 0.43954396 0.10236828 0.34901264 0.098900318
		 0.43194112 0.099624097 0.35656425 0.095675468 0.42166877 0.096202433 0.3667728 0.093400538
		 0.41214803 0.093745053 0.3762483 0.092572749 0.40497017 0.092779636 0.38340896 0.092000961
		 0.39907578 0.092094868 0.38929129 0.092104793 0.39418408 0.10725707 0.43463635 0.10803083
		 0.3540301 0.11267221 0.42730516 0.11330354 0.36146408 0.11748052 0.418805 0.11794737
		 0.37005511 0.1204434 0.41263634 0.12079126 0.37627968 0.12358904 0.4056083 0.12380165
		 0.38336697 0.1254288 0.39997309 0.12553325 0.38903376 0.12612164 0.39450949 0.10402083
		 0.42885828 0.10468411 0.35974497 0.10086626 0.41998813 0.10135975 0.36855295 0.098699272
		 0.41088495 0.099018365 0.37761277 0.097814143 0.40401158 0.09800148 0.38446805 0.097692728
		 0.3991434 0.097786903 0.38933301 0.097713053 0.394238 0.10853839 0.42388141 0.1091049
		 0.3648077 0.11319053 0.41652375 0.11361468 0.37225333 0.11613309 0.4106549 0.11644399
		 0.37817854 0.11883229 0.40390748 0.11901349 0.38498053 0.12020093 0.39933479 0.12029371
		 0.389568 0.1208722 0.39445883 0.10599321 0.37113461 0.10554874 0.41749591 0.1040822
		 0.37906602 0.10379022 0.40952924 0.10308695 0.38543275 0.10291725 0.40314457 0.10280299
		 0.39888027 0.10289109 0.3896943 0.10278374 0.39428666 0.10915369 0.41419679 0.10953411
		 0.37450227 0.11216384 0.40870506 0.1124382 0.38005012 0.1147117 0.40237778 0.11486316
		 0.38642079 0.11587638 0.39834636 0.11595088 0.39048636 0.11623013 0.39441794 0.10796708
		 0.38011023 0.10769457 0.4085595 0.10686469 0.38594118 0.10670418 0.40270862 0.10653698
		 0.38985315 0.10645115 0.3987917 0.10631472 0.39432076 0.11059457 0.40656066 0.11082798
		 0.38216397 0.11057967 0.40276384 0.11074018 0.38595939 0.11091453 0.39821267 0.11098826
		 0.39051837 0.11115855 0.39436793 0.091697931 0.4997229 0.087838888 0.48937443 0.089673027
		 0.29892701 0.093730852 0.28865328 0.088572741 0.50660127 0.083470702 0.49739212 0.085460171
		 0.29082584 0.090738535 0.28171495 0.085385919 0.51379937 0.079950213 0.50603765 0.082106933
		 0.28211325 0.087690711 0.27445489 0.082882762 0.52048665 0.077584863 0.51304334 0.079876661
		 0.27506208 0.085316241 0.2677179 0.081493258 0.52510101 0.075051069 0.52046722 0.084015369
		 0.26307541 0.077485323 0.26758969 0.075610697 0.26057673 0.082543314 0.25753784 0.0712322
		 0.53505403 0.07304275 0.52744132 0.079916 0.53060633 0.078424931 0.537628 0.073949516
		 0.25292873 0.081183672 0.25048411 0.069770932 0.54374737 0.077436686 0.54517883 0.072634995
		 0.24420542 0.080329359 0.2429142 0.069181323 0.55150861 0.076949358 0.55174905 0.07219547
		 0.23643756 0.079965234 0.23633689 0.072332025 0.22836185 0.079981506 0.22860384 0.076821685
		 0.55948228 0.069167495 0.55958587 0.077128887 0.56511229 0.069547296 0.56566197 0.072823405
		 0.22229362 0.080391884 0.2229805 0.082787275 0.47628838 0.084369898 0.31191435 0.078768909
		 0.46528193 0.080139965 0.32284206 0.074387074 0.45214531 0.075505599 0.33589214 0.070263684
		 0.44117242 0.071171597 0.34678382 0.066722333 0.43083635 0.067431957 0.35704988 0.063566983
		 0.42144847 0.064096659 0.36637533 0.060286343 0.41212976 0.060637474 0.37562931 0.057629764
		 0.40256783 0.057797372 0.38513842 0.056825221 0.3938444 0.077639818 0.48541316 0.079399526
		 0.302692 0.072920084 0.49385029 0.074843332 0.29416561 0.069239736 0.50362056 0.071351454
		 0.28432655 0.066866279 0.51353508 0.069168091 0.27436852 0.067665458 0.26367807 0.063533187
		 0.5331822 0.065162301 0.52419597 0.066195786 0.25466597 0.061512947 0.54282349 0.064386308
		 0.24498963;
	setAttr ".uvst[0].uvsp[750:999]" 0.060654521 0.55134898 0.063674271 0.23644364
		 0.060504436 0.55966133 0.063676178 0.22812855 0.060855269 0.56655425 0.064154387
		 0.22124314 0.072030663 0.47359359 0.073563337 0.31440228 0.064764023 0.48321491 0.066483587
		 0.30464333 0.065608203 0.45812041 0.066843778 0.32974935 0.06058836 0.44566429 0.061584905
		 0.34210652 0.056819379 0.43339479 0.057580411 0.35430127 0.053964138 0.42350665 0.054535419
		 0.36413261 0.051292956 0.41338822 0.051670164 0.3741979 0.04957974 0.40362927 0.049769491
		 0.38392171 0.048817992 0.39376733 0.057150543 0.46642411 0.058547705 0.32128447 0.051276803
		 0.45213991 0.052399918 0.33545268 0.046165287 0.43664795 0.04699102 0.35084331 0.043029964
		 0.42534387 0.043638855 0.36208501 0.041362286 0.41478077 0.041768163 0.37261385 0.040371776
		 0.40426531 0.040575445 0.38310844 0.039927602 0.39368144 0.056720614 0.48889622 0.058550775
		 0.29880923 0.058921456 0.50655693 0.061090454 0.28119493 0.059782207 0.26665699 0.056014776
		 0.53139704 0.057337046 0.52106911 0.058653653 0.25630778 0.054518938 0.5417915 0.057364583
		 0.24588597 0.053866863 0.55104083 0.056883633 0.23662591 0.053725123 0.55960089 0.056899905
		 0.22806358 0.053856611 0.56732076 0.057175457 0.22034729 0.050758421 0.47271842 0.052277952
		 0.31486851 0.044660509 0.45672631 0.045873314 0.3307398 0.040174544 0.44006222 0.041067109
		 0.34731412 0.037486672 0.42812014 0.038150132 0.35920218 0.035298765 0.41680774 0.035744786
		 0.37047032 0.03331852 0.40493849 0.033536494 0.38229918 0.032923996 0.3936139 0.0469203
		 0.49088436 0.043602586 0.47738642 0.045213073 0.31006372 0.048789784 0.29663348 0.04763031
		 0.50360423 0.049743757 0.28393084 0.049764991 0.27072692 0.040042818 0.4609924 0.041338533
		 0.32638562 0.035030186 0.44417503 0.036003008 0.34310296 0.03115356 0.43198177 0.031892598
		 0.35521901 0.028508663 0.41914746 0.029000998 0.368 0.026621163 0.40613809 0.026863486
		 0.38097036 0.026026309 0.39354739 0.047546387 0.52873164 0.04739964 0.51680845 0.050138712
		 0.2588101 0.04648447 0.54027337 0.049299717 0.24725097 0.046097755 0.5494296 0.049085975
		 0.23808944 0.045800209 0.55876189 0.048963249 0.22875309 0.04575026 0.56774205 0.049082398
		 0.21977347 0.038615465 0.49113816 0.037154913 0.4784832 0.038787603 0.30884284 0.040490925
		 0.29621941 0.033118725 0.46328008 0.034459829 0.32396466 0.028187752 0.44603315 0.029197797
		 0.34111303 0.023703992 0.43415776 0.024486423 0.35289961 0.019519031 0.42024788 0.020034373
		 0.3667261 0.016873181 0.40590391 0.017112941 0.38101619 0.016126692 0.39345178 0.039738655
		 0.50277752 0.041837081 0.2846055 0.041245043 0.27147543 0.038299561 0.5264861 0.038895845
		 0.5158959 0.040851295 0.26087725 0.037512064 0.53813797 0.040287495 0.24921364 0.037075758
		 0.54869038 0.040051937 0.23865592 0.036891699 0.55769461 0.04003787 0.22965014 0.036157608
		 0.56712705 0.039483011 0.22020561 0.010055244 0.39339313 0.011410296 0.38015169 0.01115489
		 0.40665814 0.015060246 0.36472148 0.014507115 0.42215601 0.019866377 0.35096413 0.019047439
		 0.4360036 0.024545416 0.33958787 0.023506761 0.44746813 0.030131549 0.32256466 0.028764248
		 0.46459621 0.033118188 0.30803138 0.031470895 0.47918481 0.034705758 0.29665464 0.032839775
		 0.49059123 0.034220919 0.28447688 0.032122135 0.5027588 0.032806382 0.27273428 0.030483246
		 0.5144729 0.031531274 0.26190698 0.029001117 0.52527529 0.030123651 0.25081509 0.027381301
		 0.53633958 0.029782891 0.23965323 0.026827574 0.54749507 0.029255867 0.23101616 0.026136637
		 0.55612165 0.025098205 0.56545132 0.028395414 0.22166866 0.33680704 0.16601622 0.14774829
		 0.39471537 0.14688718 0.40317142 0.32114294 0.16601616 0.14351118 0.41269267 0.30547884
		 0.16601616 0.13897425 0.42227525 0.2898145 0.16601616 0.13404804 0.43098718 0.27415064
		 0.16601616 0.12788856 0.44025397 0.2584863 0.16601616 0.12215239 0.44850135 0.24282221
		 0.16601616 0.11499912 0.45882583 0.22715789 0.16601616 0.10844851 0.46834671 0.21149355
		 0.1660164 0.10309309 0.47716922 0.19582967 0.1660164 0.098541856 0.48559713 0.18016557
		 0.1660164 0.095356703 0.4917416 0.091697931 0.4997229 0.16450147 0.1660164 0.088572741
		 0.50660127 0.14883713 0.1660164 0.085385919 0.51379937 0.13317303 0.1660164 0.082882762
		 0.52048665 0.11750892 0.1660164 0.081493258 0.52510101 0.086180955 0.16601664 0.084015369
		 0.26307541 0.61876184 0.16601592 0.078424931 0.537628 0.070516616 0.16601664 0.077436686
		 0.54517883 0.054852515 0.16601664 0.076949358 0.55174905 0.039188176 0.16601664 0.023524076
		 0.16601664 0.076821685 0.55948228 0.077128887 0.56511229 0.080391884 0.2229805 0.35063154
		 0.18585378 0.011410296 0.38015169 0.32620913 0.18585388 0.015060246 0.36472148 0.30178672
		 0.18585372 0.019866377 0.35096413 0.27736431 0.1858542 0.024545416 0.33958787 0.25294191
		 0.1858542 0.030131549 0.32256466 0.22851974 0.185853 0.033118188 0.30803138 0.20409733
		 0.185853 0.034705758 0.29665464 0.17967492 0.185853 0.034220919 0.28447688 0.15525252
		 0.185853 0.032806382 0.27273428 0.13083035 0.185853 0.031531274 0.26190698 0.10640794
		 0.185853 0.030123651 0.25081509 0.081985533 0.185853 0.029782891 0.23965323 0.057563126
		 0.185853 0.029255867 0.23101616 0.033140719 0.185853 0.0087183118 0.185853 0.69254452
		 0.185853 0.60309798 0.16601592 0.079916 0.53060633 0.10184458 0.1660164 0.085316241
		 0.2677179 0.69708258 0.16601592 0.0078599751 0.16601664 0.079981506 0.22860384 0.68141824
		 0.16601592 0.66575414 0.16601592 0.079965234 0.23633689 0.080329359 0.2429142 0.65009004
		 0.16601592 0.081183672 0.25048411 0.63442665 0.16601592 0.082543314 0.25753784 0.58743364
		 0.1660164 0.087690711 0.27445489 0.57176954 0.1660164 0.090738535 0.28171495 0.55610543
		 0.1660164 0.093730852 0.28865328 0.54044133 0.1660164 0.09723489 0.29670504 0.52477676
		 0.1660164;
	setAttr ".uvst[0].uvsp[1000:1049]" 0.50911266 0.1660164 0.10030095 0.30291015
		 0.493449 0.1660164 0.10468864 0.31142473 0.47778466 0.1660164 0.10987255 0.32034904
		 0.46212032 0.16601616 0.11623791 0.32999429 0.44645622 0.16601616 0.12319015 0.34045413
		 0.43079212 0.16601616 0.12876569 0.34880975 0.41512802 0.16601616 0.13474517 0.35819238
		 0.39946392 0.16601616 0.13950245 0.36699596 0.38379958 0.16601616 0.14385453 0.37666234
		 0.36813548 0.16601616 0.14704823 0.38624501 0.35247138 0.16601622 0.66812211 0.185853
		 0.025098205 0.56545132 0.028395414 0.22166866 0.026136637 0.55612165 0.026827574
		 0.54749507 0.64369971 0.185853 0.027381301 0.53633958 0.6192773 0.185853 0.029001117
		 0.52527529 0.59485537 0.185853 0.030483246 0.5144729 0.57043272 0.185853 0.032122135
		 0.5027588 0.54601055 0.185853 0.032839775 0.49059123 0.52158815 0.185853 0.031470895
		 0.47918481 0.49716574 0.185853 0.028764248 0.46459621 0.47274333 0.185853 0.023506761
		 0.44746813 0.44832093 0.185853 0.019047439 0.4360036 0.42389876 0.18585396 0.014507115
		 0.42215601 0.39947611 0.18585443 0.01115489 0.40665814 0.37505394 0.18585372 0.010055244
		 0.39339313;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 888 ".vt";
	setAttr ".vt[0:165]"  3.1314846e-13 186.90782166 12.5793457 3.101212e-13 186.16177368 13.34974098
		 1.2877152 185.95455933 13.040474892 1.10720062 186.70507813 12.35562992 -1.10720062 186.70507813 12.35562992
		 -1.2877152 185.95455933 13.040474892 2.39285922 185.49606323 12.33914471 2.24939084 186.20335388 11.78357124
		 -2.24939084 186.20335388 11.78357124 -2.39285922 185.49606323 12.33914471 3.37857533 184.96931458 11.41986656
		 3.29493833 185.65913391 10.87047386 -3.29493833 185.65913391 10.87047386 -3.37857533 184.96931458 11.41986656
		 4.26187134 184.41571045 10.35503483 4.16222 185.12028503 9.84803009 -4.16222 185.12028503 9.84803009
		 -4.26187134 184.41571045 10.35503483 5.04774189 183.81544495 9.1055603 4.99038029 184.4848175 8.57367897
		 -4.99038029 184.4848175 8.57367897 -5.04774189 183.81544495 9.1055603 5.70190907 183.21644592 7.74622297
		 5.67041779 183.95341492 7.32095194 -5.67041779 183.95341492 7.32095194 -5.70190907 183.21644592 7.74622297
		 6.19802475 182.5949707 6.20192051 6.3249054 183.31843567 5.59294796 -6.3249054 183.31843567 5.59294796
		 -6.19802475 182.5949707 6.20192051 6.46694136 182.031921387 4.69054317 6.70571756 182.74700928 3.89286113
		 -6.70571756 182.74700928 3.89286113 -6.46694136 182.031921387 4.69054317 6.74973631 181.52653503 3.36404729
		 6.99119139 182.30656433 2.31656361 -6.99119139 182.30656433 2.31656361 -6.74973631 181.52651978 3.36404729
		 7.00033092499 181.075424194 2.16314101 7.17133856 181.93894958 0.82286543 -7.17133856 181.93894958 0.82286549
		 -7.00033092499 181.075424194 2.16314125 7.19853449 180.80722046 1.22038388 7.23008013 181.6728363 -0.25906396
		 -7.23008013 181.6728363 -0.25906393 -7.19853449 180.80722046 1.220384 6.68473673 180.19261169 3.43857312
		 6.83540726 179.73449707 2.82237434 -6.83540726 179.73449707 2.82237434 -6.68473673 180.19261169 3.43857312
		 6.29386139 179.30787659 4.84037828 6.47373581 178.80291748 4.14666748 -6.47373581 178.80291748 4.14666796
		 -6.29386139 179.30787659 4.84037828 5.75859118 178.38290405 6.34061766 5.9249301 177.81063843 5.77266836
		 -5.9249301 177.81063843 5.77266836 -5.75859118 178.38290405 6.34061766 5.074587345 177.47019958 7.67933035
		 5.29135227 176.8578949 7.16274261 -5.29135227 176.8578949 7.16274261 -5.074587345 177.47015381 7.67933035
		 4.22373724 176.57566833 8.87010002 4.52197647 175.93968201 8.35833931 -4.52197647 175.93968201 8.35833931
		 -4.22373724 176.57566833 8.87010002 3.25003934 175.69177246 9.81309605 3.52041817 174.94494629 9.35583401
		 -3.52041817 174.94494629 9.35583401 -3.25003934 175.69177246 9.81309605 -2.42576647 174.033676147 10.042163849
		 -2.14181566 174.8493042 10.53772926 2.14181566 174.8493042 10.53772926 2.42576647 174.033660889 10.042163849
		 -1.13716269 173.29255676 10.44097519 -1.066236258 174.26940918 10.92813206 1.066236258 174.26940918 10.92813206
		 1.13716269 173.29255676 10.44097519 2.5839766e-13 174.01524353 11.14389515 2.5337146e-13 172.86161804 10.43306351
		 6.47679853 180.74803162 4.36217499 -6.47679853 180.74803162 4.36217499 6.14042091 179.93440247 5.58772898
		 -6.14042091 179.93440247 5.58772898 5.68391943 179.11773682 6.87734032 -5.68391943 179.11773682 6.87734032
		 5.054865837 178.21133423 8.21799946 -5.054865837 178.21133423 8.21799946 4.14966536 177.27703857 9.43582439
		 -4.14966536 177.27703857 9.43582439 3.052923441 176.48098755 10.34984589 -3.052923441 176.48098755 10.34984589
		 -1.94795001 175.8674469 10.96606159 1.94795001 175.8674469 10.96606159 -0.86861706 175.54698181 11.36697102
		 0.86861706 175.54698181 11.36697102 2.6445377e-13 175.42950439 11.47262192 -6.21196604 181.28996277 5.43060446
		 6.21196604 181.28996277 5.43060446 -5.91400003 181.86462402 6.69616365 5.91400003 181.86462402 6.69616365
		 -5.471982 182.47694397 8.19005203 5.471982 182.47694397 8.19005203 -4.83434534 183.067764282 9.55323219
		 4.83434534 183.067764282 9.55323219 -4.0038061142 183.64567566 10.84562969 4.0038061142 183.64567566 10.84562969
		 -3.18937778 184.14433289 11.83752251 3.18937778 184.14433289 11.83752251 -2.24212193 184.61912537 12.73118114
		 2.24212193 184.61912537 12.73118114 -1.17941105 184.99377441 13.39252663 1.17941105 184.99377441 13.39252663
		 3.0616915e-13 185.21443176 13.65848255 -5.913311 180.55212402 6.40470552 5.913311 180.55212402 6.40470552
		 -5.55529737 179.79385376 7.37552309 5.55529737 179.79385376 7.37552309 -4.97020435 178.98883057 8.64909077
		 4.97020435 178.98883057 8.64909077 -4.12971592 178.059204102 10.012477875 4.12971592 178.059204102 10.012477875
		 -3.11146569 177.32356262 11.047341347 3.11146569 177.32356262 11.047341347 -2.0065333843 176.73939514 11.77093315
		 2.0065333843 176.73939514 11.77093315 -0.88140863 176.4699707 12.23276806 0.88140863 176.4699707 12.23276806
		 2.6868384e-13 176.39178467 12.33468151 -5.61195993 181.14733887 7.28265572 5.61195993 181.14733887 7.28265572
		 -5.20694304 181.80603027 8.64380264 5.20694304 181.80603027 8.64380264 -4.64430332 182.33584595 9.97676659
		 4.64430332 182.33584595 9.97676659 -3.74011731 182.88319397 11.31214428 3.74011731 182.88319397 11.31214428
		 -2.91505837 183.32698059 12.19302177 2.91505837 183.32698059 12.19302177 -1.96982002 183.77331543 12.99028111
		 1.96982002 183.77331543 12.99028111 -1.0086499453 184.056381226 13.52260303 1.0086499453 184.056381226 13.52260303
		 3.0190013e-13 184.20166016 13.71720314 -5.26004982 180.43670654 8.029092789 5.26004982 180.43670654 8.029092789
		 -4.73995638 179.72566223 9.05537796 4.73995638 179.72566223 9.05537796 -3.86979961 178.80932617 10.3768425
		 3.86979961 178.80932617 10.3768425 -2.79808831 178.086273193 11.45806217 2.79808831 178.086273193 11.45806217
		 -1.80092657 177.71792603 12.13737392 1.80092657 177.71792603 12.13737392 -0.85690612 177.48182678 12.50951481
		 0.85690612 177.48182678 12.50951481 2.7324337e-13 177.45974731 12.63106251 -4.92578936 181.13478088 8.98513699
		 4.92578936 181.13478088 8.98513699 -4.41389799 181.7134552 10.28450012 4.41389799 181.7134552 10.28450012
		 -3.57047987 182.24606323 11.60286617 3.57047987 182.24606323 11.60286617 -2.80871964 182.61175537 12.41867161
		 2.80871964 182.61175537 12.41867161 -1.80392992 183.049179077 13.17263317;
	setAttr ".vt[166:331]" 1.80392992 183.049179077 13.17263317 -0.92086148 183.33467102 13.58365631
		 0.92086148 183.33467102 13.58365631 2.9869724e-13 183.4430542 13.72856331 -4.4305439 180.41960144 9.68246078
		 4.4305439 180.41960144 9.68246078 -3.58977771 179.59872437 10.75700378 3.58977771 179.59872437 10.75700378
		 -2.53101516 178.94638062 11.7434082 2.53101516 178.94638062 11.7434082 -1.58151042 178.61132813 12.34836674
		 1.58151042 178.61132813 12.34836674 -0.81884396 178.50341797 12.63480091 0.81884396 178.50341797 12.63480091
		 2.7750515e-13 178.46434021 12.74185085 -4.037816048 180.95372009 10.59025955 4.037816048 180.95372009 10.59025955
		 -3.3110218 181.48497009 11.77223873 3.3110218 181.48497009 11.77223873 -2.5867846 181.84352112 12.58236027
		 2.5867846 181.84352112 12.58236027 -1.60796165 182.20277405 13.32997513 1.60796165 182.20277405 13.32997513
		 -0.85522103 182.39837646 13.667202 0.85522103 182.39837646 13.667202 2.9470507e-13 182.49501038 13.8078537
		 3.31795859 180.28384399 11.27470875 -3.31795859 180.28384399 11.27470875 2.33254051 179.77062988 12.096747398
		 -2.33254051 179.77062988 12.096747398 1.43059647 179.47717285 12.622509 -1.43059647 179.47717285 12.622509
		 -0.7599206 179.39480591 12.85220909 0.7599206 179.39480591 12.85220909 2.8132141e-13 179.36003113 12.94276428
		 -2.98072028 180.77130127 11.86456966 2.98072028 180.77130127 11.86456966 -2.29917979 181.13829041 12.6333456
		 2.29917979 181.13829041 12.6333456 -1.36758757 181.46395874 13.32231903 1.36758757 181.46395874 13.32231903
		 -0.69619197 181.61959839 13.61937332 0.69619197 181.61959839 13.61937332 2.9115526e-13 181.65782166 13.72764492
		 2.2336123 180.39550781 12.40729237 -2.2336123 180.39550781 12.40729237 1.37601161 180.1116333 12.85643864
		 -1.37601161 180.1116333 12.85643864 0.74879599 180.017074585 13.056142807 -0.74879599 180.017074585 13.056142807
		 2.8392157e-13 179.96784973 13.14290047 -1.97922969 180.83416748 12.76114368 1.97922969 180.83416748 12.76114368
		 -1.40885556 180.76359558 13.082077026 1.40885556 180.76359558 13.082077026 -0.66467816 180.76385498 13.36172104
		 0.66467816 180.76385498 13.36172104 2.8741395e-13 180.78259277 13.45597839 -7.099741459 180.39883423 -0.15127274
		 -7.10095358 181.37921143 -1.63377678 7.10095358 181.37921143 -1.63377666 7.099741459 180.39883423 -0.15127277
		 -6.77794981 180.021835327 -1.50592089 -6.82976627 181.12767029 -2.78265905 6.82976627 181.12767029 -2.78265882
		 6.77794981 180.021835327 -1.50592065 -6.693326 179.72422791 -2.92253065 -6.48354959 180.82499695 -3.94468331
		 6.48354959 180.82495117 -3.9446826 6.693326 179.72422791 -2.92253017 -6.48445034 179.53820801 -4.022262096
		 -6.035360336 180.57881165 -4.94145346 6.035360336 180.57879639 -4.94145203 6.48445034 179.53814697 -4.022260189
		 -5.09662962 180.26318359 -6.24441051 -5.49909449 179.10272217 -6.053595543 5.49909449 179.10272217 -6.053595543
		 5.09662962 180.26318359 -6.24441051 -4.21814013 180.088363647 -6.9074173 -4.60121012 178.89408875 -6.83090591
		 4.60121012 178.89408875 -6.83090591 4.21814013 180.088363647 -6.9074173 -3.14398003 179.96728516 -7.40533781
		 -3.41403961 178.71282959 -7.49100256 3.41403961 178.71282959 -7.49100256 3.14398003 179.96728516 -7.40533781
		 -2.14605117 179.89837646 -7.69871378 -2.26575756 178.64611816 -7.91128683 2.26575756 178.64611816 -7.91128683
		 2.14605117 179.89837646 -7.69871378 0.92013472 179.85305786 -7.9036746 0.99222887 178.62481689 -8.14012241
		 -0.99222887 178.62481689 -8.14012241 -0.92013472 179.85305786 -7.9036746 2.7483839e-13 178.63366699 -8.18443871
		 2.8003552e-13 179.85458374 -7.94103765 -6.81812429 179.14660645 1.65498626 6.81812429 179.14660645 1.65498626
		 -6.39258862 178.11538696 3.10215521 6.39258862 178.11538696 3.10215521 -5.72306013 176.94615173 4.77805328
		 5.72306013 176.94615173 4.77805328 -5.01977396 175.90942383 6.075882912 5.01977396 175.90942383 6.075882912
		 -4.23504305 174.99964905 7.22319221 4.23504305 174.99964905 7.22319221 -3.34174371 174.19049072 8.085708618
		 3.34174371 174.19049072 8.085708618 -2.30148792 173.39840698 8.71490479 2.30148792 173.39840698 8.71490479
		 -1.13219953 172.74246216 9.18563461 1.13219953 172.74246216 9.18563461 2.5132739e-13 172.42567444 9.40488911
		 -6.89721584 178.65132141 0.07768219 6.89721584 178.65132141 0.077682234 -7.30004311 178.28767395 -1.34072506
		 7.30004311 178.28767395 -1.34072495 -7.3415761 178.040817261 -2.96796036 7.3415761 178.040802002 -2.96795917
		 -5.96462345 177.78413391 -5.90332079 5.96462345 177.78413391 -5.90332079 -4.99027538 177.64460754 -6.94144249
		 4.99027538 177.64460754 -6.94144201 -3.73034787 177.42304993 -7.83222675 3.73034787 177.42304993 -7.83222675
		 -2.45943332 177.33209229 -8.35001564 2.45943332 177.33209229 -8.35001564 -1.13248456 177.2966156 -8.59009933
		 1.13248456 177.2966156 -8.59009933 2.6901625e-13 177.28855896 -8.61886597 -7.056862354 177.40605164 1.67823505
		 7.056862354 177.40605164 1.67823505 -8.0060443878 176.82513428 0.057353832 8.0060443878 176.82513428 0.05735359
		 -6.7174964 175.89512634 3.78339291 6.7174964 175.89512634 3.78339291 -6.063718319 174.65480042 5.36770058
		 6.063718319 174.65480042 5.3677001 -5.11690331 173.59307861 6.82704592 5.11690331 173.59307861 6.82704592
		 -4.11396885 172.74630737 7.80630159 4.11396885 172.74630737 7.80630159 -2.93465352 171.96841431 8.68659782
		 2.93465352 171.96841431 8.68659782 -1.55504239 171.41278076 9.226367 1.55504239 171.41278076 9.226367
		 2.4589928e-13 171.14190674 9.55538559 -8.11787701 175.17349243 2.56687617 8.11787701 175.17349243 2.56687617
		 -7.42220974 173.64498901 4.5000701 7.42220974 173.64498901 4.5000701 -6.18350029 172.13594055 6.40128756
		 6.18350029 172.13594055 6.40128756 -5.018595695 171.12719727 7.66087198 5.018595695 171.12719727 7.66087198
		 -3.59234834 170.39735413 8.59843445 3.59234834 170.39735413 8.59843445 -1.88906753 169.90371704 9.21153831
		 1.88906753 169.90371704 9.21153831 2.3975003e-13 169.69773865 9.3977766 -8.74894905 175.91639709 -1.10024238
		 8.74894905 175.91639709 -1.10024238 -6.77274895 176.64888 -6.017158985 6.77274895 176.64888 -6.017158985
		 -5.60224915 176.5756073 -7.30822611 5.60224915 176.5756073 -7.30822611;
	setAttr ".vt[332:497]" -4.15905094 176.43519592 -8.32181549 4.15905094 176.43519592 -8.32181549
		 -2.69760799 176.37771606 -8.88670444 2.69760799 176.37771606 -8.88670444 -1.28407001 176.36962891 -9.16362381
		 1.28407001 176.36962891 -9.16362381 2.6492336e-13 176.35890198 -9.23246288 -9.031847 174.58920288 1.491588
		 9.031847 174.58920288 1.491588 -8.38358021 172.94888306 3.84703064 8.38358021 172.94888306 3.84703064
		 -6.87892389 171.38311768 5.86022711 6.87892389 171.38311768 5.86022711 -5.38265419 170.41459656 6.97745466
		 5.38265419 170.41459656 6.97745466 -3.75201178 169.70063782 7.76006603 3.75201178 169.70063782 7.76006603
		 -1.86218274 169.23069763 8.23709679 1.86218274 169.23069763 8.23709679 2.3668285e-13 169.011505127 8.4860878
		 -9.55614376 173.66200256 0.50612819 -9.65949726 174.72000122 -1.74601102 9.65949726 174.72000122 -1.74601102
		 9.55614376 173.66200256 0.50612819 -7.86149836 175.20075989 -6.025529385 7.86149836 175.20075989 -6.025529385
		 -8.57359505 172.43954468 2.93223 8.57359505 172.43954468 2.93223 -6.78634787 171.14782715 4.76970625
		 6.78634787 171.14782715 4.76970625 -5.29594994 170.26121521 5.74548578 5.29594994 170.26121521 5.74548578
		 -3.574471 169.59660339 6.54375029 3.574471 169.59660339 6.54375029 -1.7871902 168.99334717 7.12732172
		 1.7871902 168.99334717 7.12732172 2.3519356e-13 168.69940186 7.42864037 -6.32830095 175.29646301 -7.53318453
		 6.32830095 175.29646301 -7.53318453 -4.59598017 175.17353821 -8.64670086 4.59598017 175.17353821 -8.64670086
		 -3.07123971 175.14663696 -9.16625118 3.07123971 175.14663696 -9.16625118 -1.49922001 175.13412476 -9.48788071
		 1.49922001 175.13412476 -9.48788071 2.5973771e-13 175.1532135 -9.60133171 -9.28236294 172.71769714 0.037432522
		 -9.56867886 173.37115479 -2.01260376 9.56867886 173.37115479 -2.01260376 9.28236294 172.71769714 0.037432522
		 -8.43897057 171.52285767 2.17853165 8.43897057 171.52285767 2.17853165 -6.9821353 170.14704895 4.22137117
		 6.9821353 170.14704895 4.22137117 -5.73348427 169.11854553 5.362288 5.73348427 169.11854553 5.362288
		 -3.96457982 168.14044189 6.3500061 3.96457982 168.14044189 6.3500061 -1.92787385 167.38876343 7.0038557053
		 1.92787385 167.38876343 7.0038557053 2.2851846e-13 167.12834167 7.19275522 -7.7885046 173.80615234 -5.85358667
		 7.7885046 173.80615234 -5.85358667 -6.44937468 173.76876831 -7.13341284 6.44937468 173.76876831 -7.13341284
		 -4.7226634 173.71533203 -8.17182255 4.7226634 173.71533203 -8.17182255 -3.036555767 173.70843506 -8.78331375
		 3.036555767 173.70843506 -8.78331375 -1.56062794 173.73246765 -9.1069994 1.56062794 173.73246765 -9.1069994
		 2.5369309e-13 173.71504211 -9.20965862 5.64217377 180.43768311 -5.56498003 6.097503185 179.30638123 -5.13638544
		 6.86243868 177.8846283 -4.47627258 7.88352585 176.61592102 -3.85477042 9.096745491 175.10675049 -3.96177864
		 9.099066734 173.78645325 -3.94767928 -5.64217377 180.43768311 -5.56498003 -6.097503185 179.30638123 -5.13638544
		 -6.86243868 177.8846283 -4.47627258 -7.88352585 176.61592102 -3.85477066 -9.096745491 175.10675049 -3.96177864
		 -9.099066734 173.78645325 -3.94767928 2.071444035 166.5138092 6.66843939 2.2460128e-13 166.21632385 6.79456568
		 -2.071444035 166.5138092 6.66843939 4.28400135 167.38261414 6.026249409 -4.28400135 167.38261414 6.026249409
		 5.99286842 168.42784119 4.99307013 -5.99286842 168.42784119 4.99307013 7.20088005 169.44857788 3.88811064
		 -7.20088005 169.44857788 3.88811064 8.54103947 170.88285828 1.80676949 -8.54103947 170.88285828 1.80676949
		 9.012290001 171.8828125 -0.32042122 -9.012290001 171.8828125 -0.32042122 9.22819233 172.46607971 -2.042726755
		 -9.22819233 172.46607971 -2.042726755 8.44208622 172.74510193 -3.75395322 -8.44208622 172.74510193 -3.75395322
		 7.19497061 172.70649719 -5.13991499 -7.19497061 172.70649719 -5.13991499 5.92029381 172.59075928 -6.25947809
		 -5.92029381 172.59075928 -6.25947809 4.42341995 172.40553284 -7.13391924 -4.42341995 172.40553284 -7.13391924
		 2.83017182 172.3356781 -7.81716394 -2.83017182 172.3356781 -7.81716394 1.50739777 172.26145935 -8.13124466
		 -1.50739777 172.26145935 -8.13124466 2.4757542e-13 172.22941589 -8.22944355 1.8626764e-08 186.31532288 11.9986248
		 4.0998751e-07 185.70556641 12.61941051 0.90603805 185.54612732 12.38549137 0.74531341 186.1499176 11.82537937
		 -0.74531382 186.14993286 11.82537937 -0.9060384 185.54612732 12.38549137 1.82134914 185.16429138 11.78706169
		 1.69728637 185.7272644 11.33189297 -1.82134891 185.16429138 11.78706169 -1.69728613 185.72727966 11.33189297
		 2.71707153 184.70106506 10.93825436 2.64958954 185.25537109 10.47135258 -2.71707106 184.70106506 10.93825531
		 -2.64958858 185.25537109 10.47135448 3.53926969 184.20411682 9.93721294 3.45480704 184.77330017 9.50413895
		 -3.53926945 184.20411682 9.93721294 -3.45480633 184.77330017 9.5041399 4.23615074 184.20170593 8.2727375
		 4.28032446 183.66259766 8.74610901 -4.23615026 184.20170593 8.27273941 -4.28032398 183.66259766 8.74610996
		 4.89728165 183.15306091 7.44613838 4.87487602 183.77166748 7.055459976 -4.89728117 183.15306091 7.44613981
		 -4.87487602 183.77166748 7.055461884 5.36991978 182.62130737 5.96730757 5.49558592 183.27697754 5.38056564
		 -5.36991978 182.62130737 5.96730757 -5.49558544 183.27697754 5.38056755 5.6307621 182.088363647 4.49276876
		 5.86497355 182.78845215 3.71152091 -5.6307621 182.088363647 4.49276829 -5.86497355 182.78845215 3.71152115
		 5.90927553 181.56248474 3.18012428 6.14599133 182.33595276 2.15690351 -5.90927553 181.5625 3.18012452
		 -6.14599133 182.33595276 2.15690398 6.15440559 181.079833984 2.0022454262 6.31936264 181.91766357 0.70614529
		 -6.15440702 181.079833984 2.0022449493 -6.31936264 181.91766357 0.70614517 6.3421936 180.86698914 1.15252817
		 6.37550497 181.6917572 -0.28241041 -6.37550497 181.6917572 -0.28241125 -6.3421936 180.86698914 1.15252781
		 5.99205971 179.84155273 2.685251 5.84856176 180.21479797 3.23408389 -5.99205971 179.84156799 2.68524957
		 -5.84856176 180.21479797 3.23408365 5.64187479 178.94871521 3.97862339 5.46587372 179.35154724 4.60795403
		 -5.64187479 178.94871521 3.97862387 -5.46587324 179.35154724 4.60795403;
	setAttr ".vt[498:663]" 5.11148405 177.99725342 5.56060266 4.95029783 178.46864319 6.056355
		 -5.11148405 177.99725342 5.56060219 -4.95029736 178.46864319 6.05635643 4.5088191 177.084686279 6.88400173
		 4.30541801 177.59965515 7.31449556 -4.50881958 177.084686279 6.88400078 -4.30541801 177.59965515 7.31449556
		 3.79121685 176.21601868 7.99623108 3.52393436 176.74679565 8.39840603 -3.79121733 176.21601868 7.9962306
		 -3.52393532 176.74679565 8.39840508 2.86823583 175.30033875 8.92011929 2.64858913 175.88893127 9.229249
		 -2.86823726 175.30033875 8.92011738 -2.64858985 175.88893127 9.229249 -1.88789833 174.48970032 9.54794884
		 -1.67865753 175.085189819 9.85118675 1.88789797 174.48970032 9.54794884 1.67865717 175.085189819 9.85118675
		 -0.77537256 174.56152344 10.17212105 -0.78664708 173.85493469 9.89107895 0.77537298 174.56152344 10.17212009
		 0.78664756 173.85493469 9.89107895 -4.748312e-08 173.526474 9.88584423 2.5628447e-13 174.34642029 10.34901428
		 5.64236641 180.78411865 4.15260983 -5.64236689 180.78411865 4.15260887 5.31299782 179.98188782 5.35403442
		 -5.31299782 179.98188782 5.35403395 4.87352753 179.21075439 6.60146093 -4.87352705 179.21075439 6.60146189
		 4.28002214 178.37841797 7.88155413 -4.28002167 178.37841797 7.8815546 3.44505692 177.53663635 9.01436615
		 -3.44505739 177.53663635 9.014365196 2.45140815 176.80969238 9.82867241 -2.45140815 176.80969238 9.82867241
		 -1.48464704 176.23440552 10.33981323 1.48464727 176.23440552 10.33981228 -0.59835142 175.94822693 10.65462494
		 0.5983513 175.94822693 10.65462494 -4.3766452e-08 175.83825684 10.71471214 -5.38365316 181.35209656 5.20359802
		 5.38365269 181.35209656 5.20359993 -5.10007668 181.95812988 6.43105698 5.10007668 181.95812988 6.43105841
		 -4.67813158 182.53941345 7.86234426 4.67813206 182.53941345 7.86234379 -4.076955795 183.052780151 9.1438036
		 4.076955795 183.052780151 9.1438036 -3.2999928 183.57884216 10.35402298 3.29999256 183.57884216 10.35402298
		 -2.54934049 184.054275513 11.2685461 2.54934025 184.054275513 11.26854706 -1.6984489 184.50646973 12.072985649
		 1.69844842 184.50646973 12.072985649 -0.83165032 184.84542847 12.61886597 0.83165002 184.84542847 12.61886597
		 3.594923e-07 185.03678894 12.81590366 -5.095430851 180.58898926 6.13785553 5.095430851 180.58898926 6.13785601
		 -4.7553916 179.82954407 7.058709621 4.7553916 179.82954407 7.058708191 -4.20200109 179.055633545 8.2658205
		 4.20200062 179.055633545 8.2658205 -3.42525792 178.21430969 9.5421896 3.42525768 178.21430969 9.54219055
		 -2.50698328 177.58288574 10.49160957 2.50698471 177.58288574 10.49160862 -1.54714942 177.093475342 11.1344595
		 1.54715049 177.093475342 11.13445663 -0.63196421 176.870224 11.51230526 0.63196516 176.870224 11.5123024
		 -4.3403006e-08 176.81062317 11.58230019 -4.80705261 181.21784973 6.98492098 4.80705309 181.21784973 6.9849205
		 -4.41877794 181.89530945 8.30866146 4.41877747 181.89530945 8.30866146 -3.89104891 182.3618927 9.56032372
		 3.89104891 182.3618927 9.56032181 -3.051221848 182.83654785 10.797616 3.051223755 182.83654785 10.7976141
		 -2.30410814 183.26095581 11.58980083 2.30410647 183.26095581 11.58980179 -1.47018647 183.71646118 12.29125977
		 1.47018325 183.71646118 12.29126167 -0.70852172 184.0051269531 12.71712494 0.70852065 184.0051269531 12.71712589
		 -1.2542353e-07 184.1506958 12.85760975 -4.47431755 180.48539734 7.68016958 4.4743185 180.48539734 7.68016863
		 -3.99064517 179.75662231 8.63221169 3.99064589 179.75662231 8.63220978 -3.1954689 178.84533691 9.84254169
		 3.19546986 178.84533691 9.84254074 -2.23530459 178.16819763 10.81148911 2.23530579 178.16819763 10.81148815
		 -1.37691259 177.84745789 11.39918232 1.37691355 177.84745789 11.39918232 -0.62508863 177.64178467 11.69577885
		 0.62508941 177.64178467 11.69577885 2.7082741e-08 177.62263489 11.78550339 -4.15422487 181.25170898 8.62112141
		 4.15422535 181.25170898 8.6211195 -3.67768335 181.81843567 9.85037708 3.67768526 181.81843567 9.85037231
		 -2.89782906 182.27423096 11.06598568 2.89783192 182.27423096 11.065979958 -2.21984506 182.58726501 11.79088211
		 2.21984506 182.58726501 11.79088211 -1.33879173 183.0012359619 12.44955349 1.33878922 183.0012359619 12.44955444
		 -0.65071166 183.2820282 12.76772404 0.65071046 183.2820282 12.76772499 -1.7773276e-07 183.39329529 12.86890125
		 -3.69391942 180.53399658 9.25142193 3.6939218 180.53399658 9.25141716 -2.92487574 179.69970703 10.21922302
		 2.92487717 179.69970703 10.21922112 -1.97989702 179.049209595 11.089809418 1.97989678 179.049209595 11.089809418
		 -1.17877233 178.73612976 11.59755039 1.1787715 178.73612976 11.59755039 -0.5992561 178.64532471 11.81434917
		 0.59925604 178.64532471 11.81434917 5.7525188e-08 178.60887146 11.89296818 -3.33403587 181.1224823 10.12366486
		 3.33403826 181.1224823 10.12366199 -2.66975021 181.63487244 11.21744823 2.66975212 181.63487244 11.21744442
		 -2.03374815 181.94468689 11.93012428 2.033748627 181.94468689 11.93012428 -1.18170547 182.25495911 12.58359814
		 1.18170571 182.25495911 12.58359814 -0.60683537 182.41441345 12.84285831 0.6068359 182.41441345 12.84285736
		 -1.1945606e-07 182.49559021 12.94675446 2.67533994 180.47387695 10.73393536 -2.6753397 180.47387695 10.73393631
		 1.79654443 179.96977234 11.45289421 -1.79654717 179.96977234 11.45289135 1.045106173 179.68676758 11.88159752
		 -1.045108557 179.68676758 11.88159657 -0.5545013 179.6194458 12.0467062 0.55450118 179.6194458 12.0467062
		 9.6522193e-08 179.59025574 12.1130085 -2.37907887 180.99134827 11.28915787 2.37907743 180.99134827 11.28915882
		 -1.77875638 181.33683777 11.97666168 1.77875471 181.33683777 11.97666264 -0.99382448 181.6451416 12.5680151
		 0.99382472 181.6451416 12.56801414 -0.48645091 181.78918457 12.80159855 0.48645163 181.78918457 12.80159855
		 4.1855053e-09 181.82141113 12.88222599 1.71899366 180.64343262 11.76293278 -1.71899605 180.64343262 11.76293087
		 1.0082219839 180.37518311 12.12379551 -1.0082219839 180.37518311 12.12379551 0.54624194 180.2951355 12.26674938
		 -0.546242 180.2951355 12.26674938 6.7831273e-08 180.25759888 12.33200741 -1.51061392 181.071640015 12.07886982
		 1.51061571 181.071640015 12.078868866 -1.040522218 181.015380859 12.34558105;
	setAttr ".vt[664:829]" 1.040524483 181.015380859 12.3455801 -0.46955621 181.037643433 12.56896687
		 0.46955624 181.037643433 12.56896687 6.1973529e-09 181.064300537 12.64225864 -6.26197386 181.52957153 -1.53879046
		 -6.24921846 180.525177 -0.10491633 6.24921846 180.52516174 -0.10491589 6.26197386 181.52957153 -1.53879011
		 -5.99373055 181.26734924 -2.64867806 -5.91922188 180.031021118 -1.44271016 5.9192214 180.031005859 -1.44271004
		 5.99373055 181.26733398 -2.64867806 -5.64875221 180.85186768 -3.75163722 -5.85014343 179.59301758 -2.80712628
		 5.85014343 179.59300232 -2.80712557 5.64875221 180.85185242 -3.75163603 -5.23849964 180.52366638 -4.62753677
		 -5.68043566 179.37799072 -3.75885487 5.68043566 179.37792969 -3.75885248 5.23849964 180.52365112 -4.62753391
		 -4.91537046 180.33291626 -5.12388563 -5.36095572 179.14961243 -4.71875477 4.91537046 180.33291626 -5.12388563
		 5.36095524 179.14961243 -4.71875572 4.87342072 178.95797729 -5.47993708 4.49350405 180.1559906 -5.64958906
		 -4.12307787 178.73498535 -6.13264942 -4.87342167 178.95797729 -5.47993708 -4.493505 180.1559906 -5.64958906
		 -3.7659533 179.98704529 -6.18684006 4.12307882 178.73498535 -6.13264847 3.76595402 179.98704529 -6.1868391
		 -3.07755971 178.51760864 -6.72278309 -2.82445478 179.84695435 -6.61748981 3.077561378 178.51760864 -6.72278309
		 2.82445669 179.84695435 -6.61748886 -2.060304642 178.42585754 -7.10459185 -1.94560266 179.74908447 -6.87706375
		 2.060305119 178.42585754 -7.10459185 1.94560313 179.74908447 -6.87706375 0.90651298 178.40129089 -7.31296873
		 0.83143955 179.68890381 -7.064642429 -0.8314395 179.68890381 -7.064642429 -0.90651292 178.40129089 -7.31296873
		 2.0838371e-07 179.68811035 -7.096988201 8.0751846e-08 178.41389465 -7.35184717 -5.96366119 179.21932983 1.57688236
		 5.96366119 179.21932983 1.57688332 -5.55616283 178.14364624 2.89945364 5.55616236 178.14363098 2.89945507
		 -4.91652775 177.000061035156 4.48124123 4.91652775 177.000061035156 4.48124123 -4.24995041 175.99719238 5.70016718
		 4.24995089 175.99719238 5.7001667 -3.51790905 175.15623474 6.77297544 3.51790929 175.15623474 6.77297497
		 -2.70186663 174.42243958 7.55821276 2.70186663 174.42243958 7.55821323 -1.77369261 173.69035339 8.1003418
		 1.77369201 173.69035339 8.1003418 -0.77114594 173.099090576 8.48996925 0.7711457 173.099090576 8.48996925
		 -7.992243e-08 172.81570435 8.63718319 -6.05988884 178.4691925 -0.0071363417 6.05988884 178.46917725 -0.007135205
		 -6.52191925 177.92095947 -1.37973189 6.52191925 177.92094421 -1.37973058 -6.57194138 177.68095398 -2.82774258
		 6.5719409 177.68095398 -2.82774353 -6.13979149 177.55702209 -4.14166021 6.13979149 177.55702209 -4.14166069
		 5.34229708 177.47013855 -5.39772654 -4.51182556 177.3069458 -6.31010485 -5.34229755 177.47013855 -5.39772654
		 4.51182699 177.3069458 -6.31010389 -3.39830446 177.056716919 -7.12720299 3.39830565 177.056716919 -7.12720108
		 -2.26013565 176.95733643 -7.60078812 2.26013589 176.95733643 -7.60078812 -1.051936388 176.92179871 -7.81905079
		 1.051936269 176.92179871 -7.81905079 -4.8309055e-08 176.91601563 -7.84252167 -6.29908609 177.094772339 1.41295803
		 6.29908562 177.094772339 1.41295946 -7.29396391 176.37435913 -0.11933647 7.29396391 176.37434387 -0.11933548
		 -6.041999817 175.58578491 3.34809518 6.04199934 175.58576965 3.34809542 -5.44681883 174.39326477 4.82684565
		 5.44681931 174.39326477 4.82684469 -4.55894947 173.38635254 6.20458937 4.55895042 173.38635254 6.20458746
		 -3.64373183 172.58815002 7.10248852 3.64373255 172.58815002 7.10248756 -2.5844245 171.85527039 7.9081192
		 2.58442426 171.85527039 7.90811968 -1.34308004 171.35862732 8.39351845 1.34307957 171.35862732 8.39351845
		 -1.3483523e-07 171.12229919 8.69450665 -7.45956755 174.77427673 2.18121433 7.45956802 174.77427673 2.18121362
		 -6.81247139 173.35720825 3.96444082 6.81247139 173.35720825 3.96444082 -5.60065222 171.99865723 5.78246737
		 5.60065269 171.99865723 5.78246689 -4.48297977 171.18817139 6.98938465 4.48298025 171.18817139 6.98938417
		 -3.17477632 170.64067078 7.88573742 3.17477608 170.64067078 7.8857379 -1.64660835 170.26882935 8.47032166
		 1.64660811 170.26882935 8.47032261 -9.7710171e-08 170.11645508 8.64533043 -8.022766113 175.45651245 -1.15186667
		 8.022766113 175.45651245 -1.15186656 -7.19644165 176.15296936 -3.62008309 7.19644165 176.15296936 -3.62008381
		 6.18151045 176.20806885 -5.57260895 -5.13291693 176.16390991 -6.71514893 -6.18151045 176.20806885 -5.57260895
		 5.1329174 176.16390991 -6.71514702 -3.82575774 176.057098389 -7.62362385 3.82575774 176.057098389 -7.62362385
		 -2.49475074 176.024520874 -8.12800598 2.4947505 176.024520874 -8.12800598 -1.19116974 176.018997192 -8.38263702
		 1.19116938 176.018997192 -8.38263702 -4.8755339e-08 176.0047607422 -8.44754601 -8.27327251 174.28851318 1.21654415
		 8.27327251 174.28851318 1.21654296 -7.62755919 172.96807861 3.43525386 7.62755919 172.96807861 3.43525386
		 -6.19772577 171.69189453 5.43346214 6.19772577 171.69189453 5.43346214 -4.83145046 170.96006775 6.60310793
		 4.83145094 170.96006775 6.60310745 -3.36287975 170.39483643 7.43116283 3.36287951 170.39483643 7.43116379
		 -1.63950598 169.99142456 7.90058565 1.63950586 169.99142456 7.90058661 1.7182302e-08 169.79029846 8.11868477
		 -8.83036137 174.48960876 -1.71509969 -8.71024132 173.63999939 0.34656966 8.71024132 173.63999939 0.34656966
		 8.83036137 174.48960876 -1.71510017 -8.32914734 174.83811951 -3.67867255 8.32914734 174.83811951 -3.67867255
		 7.19408035 175.0019378662 -5.51904154 -7.7911911 172.65379333 2.64337158 7.7911911 172.65379333 2.64337158
		 -6.1210804 171.55744934 4.40757895 6.1210804 171.55744934 4.40757942 -4.74796677 170.74215698 5.28733301
		 4.74796677 170.74215698 5.28733253 -3.16198778 170.13270569 6.010864735 3.16198778 170.13270569 6.010865211
		 -1.52669668 169.54107666 6.51609564 1.52669644 169.54107666 6.51609564 -2.3412817e-08 169.26158142 6.77634573
		 -5.79485035 175.16603088 -6.86991835 -7.19408035 175.0019378662 -5.51904058 5.79484987 175.16603088 -6.86991835
		 -4.22195339 175.12057495 -7.87288141 4.22195244 175.12057495 -7.87288237 -2.8375535 175.12753296 -8.33768463
		 2.83755326 175.12753296 -8.33768463 -1.3823756 175.12690735 -8.63477421;
	setAttr ".vt[830:887]" 1.38237512 175.12690735 -8.63477421 -2.1541789e-08 175.14373779 -8.74028111
		 -8.74415016 173.58073425 -1.87945473 -8.45604038 172.94223022 -0.053455621 8.45604038 172.94223022 -0.053456217
		 8.74414921 173.58073425 -1.87945592 -7.6586957 171.72373962 1.87468851 7.65869617 171.72373962 1.87468731
		 -6.31825256 170.27894592 3.68906116 6.31825304 170.27894592 3.68905997 -5.2110424 169.21366882 4.68442059
		 5.21104336 169.21366882 4.68441963 -3.59332657 168.25372314 5.58134651 3.59332752 168.25372314 5.58134651
		 -1.72095799 167.56373596 6.18650103 1.72095776 167.56373596 6.18650246 4.4166779e-08 167.34338379 6.35893011
		 -8.35303402 174.014480591 -3.58308816 8.35303402 174.014480591 -3.58308959 7.17552328 174.11807251 -5.33546972
		 -5.95528698 174.12045288 -6.52211142 -7.17552376 174.11807251 -5.33546877 5.9552865 174.12045288 -6.52211237
		 -4.36773968 174.086608887 -7.48068476 4.36773968 174.086608887 -7.48068476 -2.81241107 174.075942993 -8.037536621
		 2.81241131 174.075942993 -8.037536621 -1.44540918 174.085342407 -8.33001041 1.44540894 174.085342407 -8.33001041
		 2.5193085e-13 174.068588257 -8.42448616 1.1175893e-07 166.53349304 6.001142025 1.85880065 166.78248596 5.88716841
		 -1.85880089 166.78248596 5.88716841 3.88169932 167.56230164 5.29317284 -3.88169813 167.56230164 5.29317331
		 5.44140291 168.54154968 4.34740829 -5.44140053 168.54154968 4.34740973 6.5273819 169.52426147 3.3648963
		 -6.52738047 169.52426147 3.36489868 7.76256227 171.0021972656 1.49849069 -7.76256132 171.0021972656 1.49849308
		 8.19313908 172.11445618 -0.40947115 -8.19313908 172.11445618 -0.40946996 8.4714365 172.80308533 -1.89190781
		 -8.47143745 172.80308533 -1.89190614 7.81463003 173.19013977 -3.38295484 -7.81463051 173.19013977 -3.38295245
		 6.68717432 173.23576355 -4.69224119 -6.68717432 173.23576355 -4.69224119 5.50461769 173.14193726 -5.74869013
		 -5.50461721 173.14193726 -5.74869204 4.10809708 172.94036865 -6.5411191 -4.1080966 172.94036865 -6.54112005
		 2.61611056 172.84008789 -7.15550756 -2.6161108 172.84008789 -7.1555047 1.39706802 172.74224854 -7.42779589
		 -1.39706802 172.74224854 -7.42779589 2.328556e-09 172.70420837 -7.5131669;
	setAttr -s 1776 ".ed";
	setAttr ".ed[0:165]"  444 447 0 447 446 1 446 445 1 445 444 1 445 449 1 449 448 1
		 448 444 0 447 451 0 451 450 1 450 446 1 452 453 1 453 448 0 449 452 1 451 455 0 455 454 1
		 454 450 1 456 457 1 457 453 0 452 456 1 455 459 0 459 458 1 458 454 1 460 461 1 461 457 0
		 456 460 1 462 463 1 463 458 1 459 462 0 460 465 1 465 464 1 464 461 0 462 467 0 467 466 1
		 466 463 1 468 469 1 469 464 0 465 468 1 467 471 0 471 470 1 470 466 1 472 473 1 473 469 0
		 468 472 1 471 475 0 475 474 1 474 470 1 476 477 1 477 473 0 472 476 1 475 479 0 479 478 1
		 478 474 1 480 481 1 481 477 0 476 480 1 479 483 0 483 482 1 482 478 1 484 485 1 485 481 0
		 480 484 1 483 487 0 487 486 1 486 482 1 484 489 1 489 488 1 488 485 0 490 491 1 491 482 1
		 486 490 1 484 493 1 493 492 1 492 489 1 494 495 1 495 491 1 490 494 1 493 497 1 497 496 1
		 496 492 1 498 499 1 499 495 1 494 498 1 497 501 1 501 500 1 500 496 1 502 503 1 503 499 1
		 498 502 1 501 505 1 505 504 1 504 500 1 506 507 1 507 503 1 502 506 1 505 509 1 509 508 1
		 508 504 1 510 511 1 511 507 1 506 510 1 509 513 1 513 512 1 512 508 1 513 515 1 515 514 1
		 514 512 1 516 517 1 517 511 1 510 516 1 518 519 1 519 514 1 515 518 1 516 521 1 521 520 1
		 520 517 1 522 519 1 518 523 1 523 522 1 523 520 1 521 522 1 491 524 1 524 478 1 480 525 1
		 525 493 1 495 526 1 526 524 1 527 497 1 525 527 1 499 528 1 528 526 1 529 501 1 527 529 1
		 503 530 1 530 528 1 529 531 1 531 505 1 507 532 1 532 530 1 533 509 1 531 533 1 511 534 1
		 534 532 1 535 513 1 533 535 1 536 515 1 535 536 1 517 537 1 537 534 1 536 538 1 538 518 1
		 520 539 1 539 537 1 538 540 1 540 523 1 540 539 1 476 541 1 541 525 1 542 474 1 524 542 1
		 472 543 1 543 541 1 544 470 1 542 544 1 468 545 1 545 543 1 546 466 1;
	setAttr ".ed[166:331]" 544 546 1 465 547 1 547 545 1 548 463 1 546 548 1 460 549 1
		 549 547 1 550 458 1 548 550 1 456 551 1 551 549 1 552 454 1 550 552 1 452 553 1 553 551 1
		 554 450 1 552 554 1 449 555 1 555 553 1 556 446 1 554 556 1 445 557 1 557 555 1 556 557 1
		 558 527 1 541 558 1 526 559 1 559 542 1 560 529 1 558 560 1 528 561 1 561 559 1 562 531 1
		 560 562 1 530 563 1 563 561 1 564 533 1 562 564 1 532 565 1 565 563 1 566 535 1 564 566 1
		 534 567 1 567 565 1 568 536 1 566 568 1 537 569 1 569 567 1 570 538 1 568 570 1 539 571 1
		 571 569 1 570 572 1 572 540 1 572 571 1 543 573 1 573 558 1 574 544 1 559 574 1 545 575 1
		 575 573 1 576 546 1 574 576 1 547 577 1 577 575 1 578 548 1 576 578 1 549 579 1 579 577 1
		 580 550 1 578 580 1 551 581 1 581 579 1 582 552 1 580 582 1 553 583 1 583 581 1 584 554 1
		 582 584 1 585 583 1 555 585 1 584 586 1 586 556 1 586 587 1 587 557 1 587 585 1 588 560 1
		 573 588 1 561 589 1 589 574 1 590 562 1 588 590 1 563 591 1 591 589 1 592 564 1 590 592 1
		 565 593 1 593 591 1 594 566 1 592 594 1 567 595 1 595 593 1 596 568 1 594 596 1 569 597 1
		 597 595 1 596 598 1 598 570 1 599 597 1 571 599 1 598 600 1 600 572 1 600 599 1 575 601 1
		 601 588 1 602 576 1 589 602 1 577 603 1 603 601 1 604 578 1 602 604 1 579 605 1 605 603 1
		 606 580 1 604 606 1 581 607 1 607 605 1 608 582 1 606 608 1 583 609 1 609 607 1 610 584 1
		 608 610 1 585 611 1 611 609 1 612 586 1 610 612 1 587 613 1 613 611 1 612 613 1 601 614 1
		 614 590 1 615 602 1 591 615 1 616 592 1 614 616 1 593 617 1 617 615 1 618 594 1 616 618 1
		 595 619 1 619 617 1 620 596 1 618 620 1 597 621 1 621 619 1 620 622 1 622 598 1 623 621 1
		 599 623 1 622 624 1 624 600 1 624 623 1 603 625 1 625 614 1 626 604 1;
	setAttr ".ed[332:497]" 615 626 1 605 627 1 627 625 1 628 606 1 626 628 1 607 629 1
		 629 627 1 630 608 1 628 630 1 609 631 1 631 629 1 632 610 1 630 632 1 633 631 1 611 633 1
		 632 634 1 634 612 1 613 635 1 635 633 1 634 635 1 617 636 1 636 626 1 637 616 1 625 637 1
		 619 638 1 638 636 1 637 639 1 639 618 1 621 640 1 640 638 1 641 620 1 639 641 1 641 642 1
		 642 622 1 643 640 1 623 643 1 642 644 1 644 624 1 644 643 1 627 645 1 645 637 1 646 628 1
		 636 646 1 629 647 1 647 645 1 648 630 1 646 648 1 631 649 1 649 647 1 650 632 1 648 650 1
		 633 651 1 651 649 1 652 634 1 650 652 1 652 653 1 653 635 1 653 651 1 638 654 1 654 646 1
		 655 639 1 645 655 1 640 656 1 656 654 1 657 641 1 655 657 1 658 656 1 643 658 1 657 659 1
		 659 642 1 644 660 1 660 658 1 659 660 1 647 661 1 661 655 1 654 662 1 662 648 1 663 657 1
		 661 663 1 656 664 1 664 662 1 649 663 1 664 650 1 665 663 1 651 665 1 664 666 1 666 652 1
		 666 667 1 667 653 1 667 665 1 665 659 1 658 666 1 667 660 1 668 488 0 489 669 1 669 668 1
		 670 486 1 487 671 0 671 670 1 672 668 0 669 673 1 673 672 1 674 670 1 671 675 0 675 674 1
		 676 672 0 673 677 1 677 676 1 678 674 1 675 679 0 679 678 1 680 676 0 677 681 1 681 680 1
		 682 678 1 679 683 0 683 682 1 684 680 0 681 685 1 685 684 1 686 689 0 689 688 1 688 687 1
		 687 686 1 690 693 1 693 692 0 692 691 1 691 690 1 689 695 0 695 694 1 694 688 1 696 697 1
		 697 693 0 690 696 1 695 699 0 699 698 1 698 694 1 700 701 1 701 697 0 696 700 1 699 703 0
		 703 702 1 702 698 1 704 702 1 703 705 0 705 704 1 706 701 0 700 707 1 707 706 1 708 706 0
		 707 709 1 709 708 0 709 704 1 705 708 0 492 710 1 710 669 1 670 711 1 711 490 1 496 712 1
		 712 710 1 713 494 1 711 713 1 500 714 1 714 712 1 713 715 1 715 498 1;
	setAttr ".ed[498:663]" 504 716 1 716 714 1 717 502 1 715 717 1 508 718 1 718 716 1
		 719 506 1 717 719 1 512 720 1 720 718 1 721 510 1 719 721 1 514 722 1 722 720 1 723 516 1
		 721 723 1 519 724 1 724 722 1 725 521 1 723 725 1 726 522 1 725 726 1 726 724 1 710 727 1
		 727 673 1 728 711 1 674 728 1 729 677 1 727 729 1 678 730 1 730 728 1 731 681 1 729 731 1
		 682 732 1 732 730 1 731 733 1 733 685 1 688 735 1 735 734 1 734 687 1 736 690 1 691 737 1
		 737 736 1 694 738 1 738 735 1 739 696 1 736 739 1 698 740 1 740 738 1 741 700 1 739 741 1
		 702 742 1 742 740 1 741 743 1 743 707 1 704 744 1 744 742 1 743 745 1 745 709 0 745 744 1
		 712 746 1 746 727 1 728 747 1 747 713 1 746 748 1 748 729 1 730 749 1 749 747 1 714 750 1
		 750 746 1 751 715 1 747 751 1 716 752 1 752 750 1 753 717 1 751 753 1 718 754 1 754 752 1
		 755 719 1 753 755 1 720 756 1 756 754 1 757 721 1 755 757 1 722 758 1 758 756 1 759 723 1
		 757 759 1 724 760 1 760 758 1 761 725 1 759 761 1 726 762 1 762 760 1 761 762 1 750 763 1
		 763 748 1 764 751 1 749 764 1 752 765 1 765 763 1 766 753 1 764 766 1 754 767 1 767 765 1
		 768 755 1 766 768 1 756 769 1 769 767 1 770 757 1 768 770 1 758 771 1 771 769 1 772 759 1
		 770 772 1 760 773 1 773 771 1 774 761 1 772 774 1 762 775 1 775 773 1 774 775 1 748 776 1
		 776 731 1 732 777 1 777 749 1 776 778 1 778 733 1 735 780 1 780 779 1 779 734 1 781 736 1
		 737 782 1 782 781 1 738 783 1 783 780 1 784 739 1 781 784 1 740 785 1 785 783 1 786 741 1
		 784 786 1 742 787 1 787 785 1 788 743 1 786 788 1 744 789 1 789 787 1 790 745 0 788 790 1
		 790 789 1 763 791 1 791 776 1 792 764 1 777 792 1 765 793 1 793 791 1 792 794 1 794 766 1
		 767 795 1 795 793 1 796 768 1 794 796 1 769 797 1 797 795 1 798 770 1;
	setAttr ".ed[664:829]" 796 798 1 771 799 1 799 797 1 800 772 1 798 800 1 773 801 1
		 801 799 1 802 774 1 800 802 1 803 775 1 802 803 1 803 801 1 804 776 1 791 805 1 805 804 1
		 806 792 1 777 807 1 807 806 1 804 808 1 808 778 1 780 810 1 810 809 1 809 779 1 793 811 1
		 811 805 1 812 794 1 806 812 1 795 813 1 813 811 1 814 796 1 812 814 1 797 815 1 815 813 1
		 816 798 1 814 816 1 799 817 1 817 815 1 818 800 1 816 818 1 801 819 1 819 817 1 820 802 1
		 818 820 1 821 803 1 820 821 1 821 819 1 822 781 1 782 823 1 823 822 1 783 824 1 824 810 1
		 825 784 1 822 825 1 785 826 1 826 824 1 827 786 1 825 827 1 787 828 1 828 826 1 829 788 1
		 827 829 1 789 830 1 830 828 1 831 790 0 829 831 1 831 830 1 832 804 1 805 833 1 833 832 1
		 834 806 1 807 835 1 835 834 1 811 836 1 836 833 1 837 812 1 834 837 1 813 838 1 838 836 1
		 839 814 1 837 839 1 815 840 1 840 838 1 841 816 1 839 841 1 817 842 1 842 840 1 843 818 1
		 841 843 1 819 844 1 844 842 1 845 820 1 843 845 1 846 821 1 845 846 1 846 844 1 832 847 1
		 847 808 1 810 849 1 849 848 1 848 809 1 850 822 1 823 851 1 851 850 1 824 852 1 852 849 1
		 853 825 1 850 853 1 826 854 1 854 852 1 855 827 1 853 855 1 828 856 1 856 854 1 857 829 1
		 855 857 1 830 858 1 858 856 1 859 831 0 857 859 1 859 858 1 683 686 0 687 682 1 734 732 1
		 779 777 1 809 807 1 848 835 1 692 684 0 685 691 1 733 737 1 778 782 1 808 823 1 847 851 1
		 860 846 1 845 861 1 861 860 0 862 844 1 860 862 0 843 863 1 863 861 0 864 842 1 862 864 0
		 841 865 1 865 863 0 866 840 1 864 866 0 839 867 1 867 865 0 868 838 1 866 868 0 837 869 1
		 869 867 0 870 836 1 868 870 0 834 871 1 871 869 0 872 833 1 870 872 0 835 873 1 873 871 0
		 874 832 1 872 874 0 848 875 1 875 873 0 876 847 1 874 876 0 849 877 1;
	setAttr ".ed[830:995]" 877 875 0 878 851 1 876 878 0 852 879 1 879 877 0 880 850 1
		 878 880 0 854 881 1 881 879 0 882 853 1 880 882 0 856 883 1 883 881 0 884 855 1 882 884 0
		 858 885 1 885 883 0 884 886 0 886 857 1 886 887 0 887 859 0 887 885 0 0 1 1 1 2 1
		 2 3 1 3 0 0 0 4 0 4 5 1 5 1 1 2 6 1 6 7 1 7 3 0 9 5 1 4 8 0 8 9 1 6 10 1 10 11 1
		 11 7 0 13 9 1 8 12 0 12 13 1 10 14 1 14 15 1 15 11 0 17 13 1 12 16 0 16 17 1 19 15 0
		 14 18 1 18 19 1 16 20 0 20 21 1 21 17 1 18 22 1 22 23 1 23 19 0 25 21 1 20 24 0 24 25 1
		 22 26 1 26 27 1 27 23 0 29 25 1 24 28 0 28 29 1 26 30 1 30 31 1 31 27 0 33 29 1 28 32 0
		 32 33 1 30 34 1 34 35 1 35 31 0 37 33 1 32 36 0 36 37 1 34 38 1 38 39 1 39 35 0 41 37 1
		 36 40 0 40 41 1 38 42 1 42 43 1 43 39 0 40 44 0 44 45 1 45 41 1 47 42 1 38 46 1 46 47 1
		 45 48 1 48 49 1 49 41 1 51 47 1 46 50 1 50 51 1 48 52 1 52 53 1 53 49 1 55 51 1 50 54 1
		 54 55 1 52 56 1 56 57 1 57 53 1 59 55 1 54 58 1 58 59 1 56 60 1 60 61 1 61 57 1 63 59 1
		 58 62 1 62 63 1 60 64 1 64 65 1 65 61 1 67 63 1 62 66 1 66 67 1 64 68 1 68 69 1 69 65 1
		 68 70 1 70 71 1 71 69 1 73 67 1 66 72 1 72 73 1 75 71 1 70 74 1 74 75 1 72 76 1 76 77 1
		 77 73 1 79 78 1 78 75 1 74 79 1 79 77 1 76 78 1 34 80 1 80 46 1 49 81 1 81 37 1 80 82 1
		 82 50 1 83 81 1 53 83 1 82 84 1 84 54 1 85 83 1 57 85 1 84 86 1 86 58 1 61 87 1 87 85 1
		 86 88 1 88 62 1 89 87 1 65 89 1 88 90 1 90 66 1 91 89 1 69 91 1;
	setAttr ".ed[996:1161]" 92 91 1 71 92 1 90 93 1 93 72 1 75 94 1 94 92 1 93 95 1
		 95 76 1 78 96 1 96 94 1 95 96 1 81 97 1 97 33 1 98 80 1 30 98 1 97 99 1 99 29 1 100 98 1
		 26 100 1 99 101 1 101 25 1 102 100 1 22 102 1 101 103 1 103 21 1 104 102 1 18 104 1
		 103 105 1 105 17 1 106 104 1 14 106 1 105 107 1 107 13 1 108 106 1 10 108 1 107 109 1
		 109 9 1 110 108 1 6 110 1 109 111 1 111 5 1 112 110 1 2 112 1 111 113 1 113 1 1 113 112 1
		 114 97 1 83 114 1 98 115 1 115 82 1 116 114 1 85 116 1 115 117 1 117 84 1 118 116 1
		 87 118 1 117 119 1 119 86 1 120 118 1 89 120 1 119 121 1 121 88 1 122 120 1 91 122 1
		 121 123 1 123 90 1 124 122 1 92 124 1 123 125 1 125 93 1 126 124 1 94 126 1 125 127 1
		 127 95 1 96 128 1 128 126 1 127 128 1 114 129 1 129 99 1 130 115 1 100 130 1 129 131 1
		 131 101 1 132 130 1 102 132 1 131 133 1 133 103 1 134 132 1 104 134 1 133 135 1 135 105 1
		 136 134 1 106 136 1 135 137 1 137 107 1 138 136 1 108 138 1 137 139 1 139 109 1 140 138 1
		 110 140 1 141 111 1 139 141 1 112 142 1 142 140 1 113 143 1 143 142 1 141 143 1 144 129 1
		 116 144 1 130 145 1 145 117 1 146 144 1 118 146 1 145 147 1 147 119 1 148 146 1 120 148 1
		 147 149 1 149 121 1 150 148 1 122 150 1 149 151 1 151 123 1 152 150 1 124 152 1 151 153 1
		 153 125 1 126 154 1 154 152 1 155 127 1 153 155 1 128 156 1 156 154 1 155 156 1 144 157 1
		 157 131 1 158 145 1 132 158 1 157 159 1 159 133 1 160 158 1 134 160 1 159 161 1 161 135 1
		 162 160 1 136 162 1 161 163 1 163 137 1 164 162 1 138 164 1 163 165 1 165 139 1 166 164 1
		 140 166 1 165 167 1 167 141 1 168 166 1 142 168 1 167 169 1 169 143 1 169 168 1 146 170 1
		 170 157 1 171 147 1 158 171 1;
	setAttr ".ed[1162:1327]" 172 170 1 148 172 1 171 173 1 173 149 1 174 172 1 150 174 1
		 173 175 1 175 151 1 176 174 1 152 176 1 175 177 1 177 153 1 154 178 1 178 176 1 179 155 1
		 177 179 1 156 180 1 180 178 1 179 180 1 170 181 1 181 159 1 182 171 1 160 182 1 181 183 1
		 183 161 1 184 182 1 162 184 1 183 185 1 185 163 1 186 184 1 164 186 1 185 187 1 187 165 1
		 188 186 1 166 188 1 189 167 1 187 189 1 168 190 1 190 188 1 189 191 1 191 169 1 191 190 1
		 182 192 1 192 173 1 193 181 1 172 193 1 192 194 1 194 175 1 174 195 1 195 193 1 194 196 1
		 196 177 1 197 195 1 176 197 1 178 198 1 198 197 1 199 179 1 196 199 1 180 200 1 200 198 1
		 199 200 1 193 201 1 201 183 1 202 192 1 184 202 1 201 203 1 203 185 1 204 202 1 186 204 1
		 203 205 1 205 187 1 206 204 1 188 206 1 205 207 1 207 189 1 208 206 1 190 208 1 191 209 1
		 209 208 1 207 209 1 202 210 1 210 194 1 211 201 1 195 211 1 210 212 1 212 196 1 213 211 1
		 197 213 1 214 199 1 212 214 1 198 215 1 215 213 1 214 216 1 216 200 1 216 215 1 211 217 1
		 217 203 1 204 218 1 218 210 1 219 217 1 213 219 1 218 220 1 220 212 1 219 205 1 206 220 1
		 221 207 1 219 221 1 208 222 1 222 220 1 209 223 1 223 222 1 221 223 1 215 221 1 222 214 1
		 216 223 1 225 224 1 224 45 1 44 225 0 227 226 1 226 43 0 42 227 1 229 228 1 228 224 1
		 225 229 0 231 230 1 230 226 0 227 231 1 233 232 1 232 228 1 229 233 0 235 234 1 234 230 0
		 231 235 1 237 236 1 236 232 1 233 237 0 239 238 1 238 234 0 235 239 1 410 411 1 411 236 1
		 237 410 0 404 405 1 405 242 1 242 243 1 243 404 0 245 241 1 241 240 1 240 244 0 244 245 1
		 242 246 1 246 247 1 247 243 0 249 245 1 244 248 0 248 249 1 246 250 1 250 251 1 251 247 0
		 253 249 1 248 252 0 252 253 1 250 254 1 254 255 1 255 251 0 257 256 1;
	setAttr ".ed[1328:1493]" 256 255 0 254 257 1 259 258 1 258 253 1 252 259 0 261 260 0
		 260 258 1 259 261 0 261 256 0 257 260 1 224 262 1 262 48 1 47 263 1 263 227 1 262 264 1
		 264 52 1 265 263 1 51 265 1 264 266 1 266 56 1 55 267 1 267 265 1 266 268 1 268 60 1
		 269 267 1 59 269 1 268 270 1 270 64 1 271 269 1 63 271 1 270 272 1 272 68 1 273 271 1
		 67 273 1 272 274 1 274 70 1 275 273 1 73 275 1 274 276 1 276 74 1 277 275 1 77 277 1
		 278 277 1 79 278 1 276 278 1 228 279 1 279 262 1 280 231 1 263 280 1 281 279 1 232 281 1
		 280 282 1 282 235 1 283 281 1 236 283 1 282 284 1 284 239 1 411 412 1 412 283 1 405 406 1
		 406 286 1 286 242 1 287 285 1 285 241 1 245 287 1 286 288 1 288 246 1 289 287 1 249 289 1
		 288 290 1 290 250 1 291 289 1 253 291 1 290 292 1 292 254 1 258 293 1 293 291 1 292 294 1
		 294 257 1 260 295 0 295 293 1 294 295 1 279 296 1 296 264 1 265 297 1 297 280 1 281 298 1
		 298 296 1 297 299 1 299 282 1 296 300 1 300 266 1 301 297 1 267 301 1 300 302 1 302 268 1
		 303 301 1 269 303 1 302 304 1 304 270 1 305 303 1 271 305 1 304 306 1 306 272 1 307 305 1
		 273 307 1 306 308 1 308 274 1 309 307 1 275 309 1 308 310 1 310 276 1 311 309 1 277 311 1
		 310 312 1 312 278 1 312 311 1 298 313 1 313 300 1 314 299 1 301 314 1 313 315 1 315 302 1
		 316 314 1 303 316 1 315 317 1 317 304 1 318 316 1 305 318 1 317 319 1 319 306 1 320 318 1
		 307 320 1 319 321 1 321 308 1 322 320 1 309 322 1 321 323 1 323 310 1 324 322 1 311 324 1
		 323 325 1 325 312 1 325 324 1 283 326 1 326 298 1 299 327 1 327 284 1 412 413 1 413 326 1
		 406 407 1 407 329 1 329 286 1 330 328 1 328 285 1 287 330 1 329 331 1 331 288 1 332 330 1
		 289 332 1 331 333 1 333 290 1 334 332 1 291 334 1 333 335 1 335 292 1;
	setAttr ".ed[1494:1659]" 336 334 1 293 336 1 335 337 1 337 294 1 338 336 1 295 338 0
		 337 338 1 326 339 1 339 313 1 340 327 1 314 340 1 339 341 1 341 315 1 316 342 1 342 340 1
		 341 343 1 343 317 1 344 342 1 318 344 1 343 345 1 345 319 1 346 344 1 320 346 1 345 347 1
		 347 321 1 348 346 1 322 348 1 347 349 1 349 323 1 350 348 1 324 350 1 351 350 1 325 351 1
		 349 351 1 353 352 1 352 339 1 326 353 1 355 354 1 354 327 1 340 355 1 413 414 1 414 353 1
		 407 408 1 408 357 1 357 329 1 352 358 1 358 341 1 359 355 1 342 359 1 358 360 1 360 343 1
		 361 359 1 344 361 1 360 362 1 362 345 1 363 361 1 346 363 1 362 364 1 364 347 1 365 363 1
		 348 365 1 364 366 1 366 349 1 367 365 1 350 367 1 368 367 1 351 368 1 366 368 1 369 356 1
		 356 328 1 330 369 1 357 370 1 370 331 1 371 369 1 332 371 1 370 372 1 372 333 1 373 371 1
		 334 373 1 372 374 1 374 335 1 375 373 1 336 375 1 374 376 1 376 337 1 377 375 1 338 377 0
		 376 377 1 379 378 1 378 352 1 353 379 1 381 380 1 380 354 1 355 381 1 378 382 1 382 358 1
		 383 381 1 359 383 1 382 384 1 384 360 1 385 383 1 361 385 1 384 386 1 386 362 1 387 385 1
		 363 387 1 386 388 1 388 364 1 389 387 1 365 389 1 388 390 1 390 366 1 391 389 1 367 391 1
		 392 391 1 368 392 1 390 392 1 414 415 1 415 379 1 408 409 1 409 394 1 394 357 1 395 393 1
		 393 356 1 369 395 1 394 396 1 396 370 1 397 395 1 371 397 1 396 398 1 398 372 1 399 397 1
		 373 399 1 398 400 1 400 374 1 401 399 1 375 401 1 400 402 1 402 376 1 403 401 1 377 403 0
		 402 403 1 239 405 1 404 238 0 284 406 1 327 407 1 354 408 1 380 409 1 241 411 1 410 240 0
		 285 412 1 328 413 1 356 414 1 393 415 1 417 416 0 416 391 1 392 417 1 418 417 0 390 418 1
		 416 419 0 419 389 1 420 418 0 388 420 1 419 421 0 421 387 1 422 420 0;
	setAttr ".ed[1660:1775]" 386 422 1 421 423 0 423 385 1 424 422 0 384 424 1 423 425 0
		 425 383 1 426 424 0 382 426 1 425 427 0 427 381 1 428 426 0 378 428 1 427 429 0 429 380 1
		 430 428 0 379 430 1 429 431 0 431 409 1 432 430 0 415 432 1 431 433 0 433 394 1 434 432 0
		 393 434 1 433 435 0 435 396 1 436 434 0 395 436 1 435 437 0 437 398 1 438 436 0 397 438 1
		 437 439 0 439 400 1 440 438 0 399 440 1 439 441 0 441 402 1 401 442 1 442 440 0 403 443 0
		 443 442 0 441 443 0 3 447 1 444 0 1 448 4 1 7 451 1 453 8 1 11 455 1 457 12 1 15 459 1
		 461 16 1 19 462 1 464 20 1 23 467 1 469 24 1 27 471 1 473 28 1 31 475 1 477 32 1
		 35 479 1 481 36 1 39 483 1 485 40 1 43 487 1 488 44 1 668 225 1 226 671 1 672 229 1
		 230 675 1 676 233 1 234 679 1 680 237 1 238 683 1 684 410 1 243 689 1 686 404 1 240 692 1
		 693 244 1 247 695 1 697 248 1 251 699 1 701 252 1 255 703 1 256 705 1 706 259 1 708 261 0
		 417 860 1 861 416 1 418 862 1 863 419 1 420 864 1 865 421 1 422 866 1 867 423 1 424 868 1
		 869 425 1 426 870 1 871 427 1 428 872 1 873 429 1 430 874 1 875 431 1 432 876 1 877 433 1
		 434 878 1 879 435 1 436 880 1 881 437 1 438 882 1 883 439 1 440 884 1 885 441 1 442 886 1
		 443 887 0;
	setAttr -s 1050 ".n";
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
	setAttr ".n[996:1049]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr -s 888 -ch 3552 ".fc";
	setAttr ".fc[0:499]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 903 1019 2 1
		f 4 -4 4 5 6
		mu 0 4 903 1 5 904
		f 4 -2 7 8 9
		mu 0 4 2 1019 1017 6
		f 4 10 11 -6 12
		mu 0 4 8 906 904 5
		f 4 -9 13 14 15
		mu 0 4 6 1017 1015 10
		f 4 16 17 -11 18
		mu 0 4 12 908 906 8
		f 4 -15 19 20 21
		mu 0 4 10 1015 1013 14
		f 4 22 23 -17 24
		mu 0 4 16 910 908 12
		f 4 25 26 -21 27
		mu 0 4 1011 19 14 1013
		f 4 -23 28 29 30
		mu 0 4 910 16 21 912
		f 4 -26 31 32 33
		mu 0 4 19 1011 1009 22
		f 4 34 35 -30 36
		mu 0 4 24 914 912 21
		f 4 -33 37 38 39
		mu 0 4 22 1009 1007 26
		f 4 40 41 -35 42
		mu 0 4 28 916 914 24
		f 4 -39 43 44 45
		mu 0 4 26 1007 1005 30
		f 4 46 47 -41 48
		mu 0 4 32 918 916 28
		f 4 -45 49 50 51
		mu 0 4 30 1005 1003 34
		f 4 52 53 -47 54
		mu 0 4 36 920 918 32
		f 4 -51 55 56 57
		mu 0 4 34 1003 1001 38
		f 4 58 59 -53 60
		mu 0 4 40 922 920 36
		f 4 61 62 63 -57
		mu 0 4 1001 998 42 38
		f 4 64 65 66 -59
		mu 0 4 40 45 924 922
		f 4 67 68 -64 69
		mu 0 4 46 47 38 42
		f 4 -65 70 71 72
		mu 0 4 45 40 49 48
		f 4 73 74 -68 75
		mu 0 4 50 51 47 46
		f 4 -72 76 77 78
		mu 0 4 48 49 53 52
		f 4 79 80 -74 81
		mu 0 4 54 55 51 50
		f 4 -78 82 83 84
		mu 0 4 52 53 57 56
		f 4 85 86 -80 87
		mu 0 4 58 59 55 54
		f 4 -84 88 89 90
		mu 0 4 56 57 61 60
		f 4 91 92 -86 93
		mu 0 4 62 63 59 58
		f 4 -90 94 95 96
		mu 0 4 60 61 65 64
		f 4 97 98 -92 99
		mu 0 4 66 67 63 62
		f 4 -96 100 101 102
		mu 0 4 64 65 69 68
		f 4 -102 103 104 105
		mu 0 4 68 69 71 70
		f 4 106 107 -98 108
		mu 0 4 72 73 67 66
		f 4 109 110 -105 111
		mu 0 4 74 75 70 71
		f 4 -107 112 113 114
		mu 0 4 73 72 77 76
		f 4 115 -110 116 117
		mu 0 4 78 75 74 79
		f 4 118 -114 119 -118
		mu 0 4 79 76 77 78
		f 4 120 121 -58 -69
		mu 0 4 47 80 34 38
		f 4 -61 122 123 -71
		mu 0 4 40 36 81 49
		f 4 -121 -75 124 125
		mu 0 4 80 47 51 82
		f 4 126 -77 -124 127
		mu 0 4 83 53 49 81
		f 4 -125 -81 128 129
		mu 0 4 82 51 55 84
		f 4 130 -83 -127 131
		mu 0 4 85 57 53 83
		f 4 132 133 -129 -87
		mu 0 4 59 86 84 55
		f 4 -131 134 135 -89
		mu 0 4 57 85 87 61
		f 4 -133 -93 136 137
		mu 0 4 86 59 63 88
		f 4 138 -95 -136 139
		mu 0 4 89 65 61 87
		f 4 -137 -99 140 141
		mu 0 4 88 63 67 90
		f 4 142 -101 -139 143
		mu 0 4 91 69 65 89
		f 4 144 -104 -143 145
		mu 0 4 92 71 69 91
		f 4 -141 -108 146 147
		mu 0 4 90 67 73 93
		f 4 -145 148 149 -112
		mu 0 4 71 92 94 74
		f 4 150 151 -147 -115
		mu 0 4 76 95 93 73
		f 4 152 153 -117 -150
		mu 0 4 94 96 79 74
		f 4 -119 -154 154 -151
		mu 0 4 76 79 96 95
		f 4 -123 -55 155 156
		mu 0 4 81 36 32 97
		f 4 157 -52 -122 158
		mu 0 4 98 30 34 80
		f 4 -156 -49 159 160
		mu 0 4 97 32 28 99
		f 4 161 -46 -158 162
		mu 0 4 100 26 30 98
		f 4 -160 -43 163 164
		mu 0 4 99 28 24 101
		f 4 165 -40 -162 166
		mu 0 4 102 22 26 100
		f 4 -164 -37 167 168
		mu 0 4 101 24 21 103
		f 4 169 -34 -166 170
		mu 0 4 104 19 22 102
		f 4 -168 -29 171 172
		mu 0 4 103 21 16 105
		f 4 173 -27 -170 174
		mu 0 4 106 14 19 104
		f 4 -172 -25 175 176
		mu 0 4 105 16 12 107
		f 4 177 -22 -174 178
		mu 0 4 108 10 14 106
		f 4 -176 -19 179 180
		mu 0 4 107 12 8 109
		f 4 181 -16 -178 182
		mu 0 4 110 6 10 108
		f 4 -180 -13 183 184
		mu 0 4 109 8 5 111
		f 4 185 -10 -182 186
		mu 0 4 112 2 6 110
		f 4 -184 -5 187 188
		mu 0 4 111 5 1 113
		f 4 -188 -3 -186 189
		mu 0 4 113 1 2 112
		f 4 190 -128 -157 191
		mu 0 4 114 83 81 97
		f 4 -159 -126 192 193
		mu 0 4 98 80 82 115
		f 4 194 -132 -191 195
		mu 0 4 116 85 83 114
		f 4 -193 -130 196 197
		mu 0 4 115 82 84 117
		f 4 198 -135 -195 199
		mu 0 4 118 87 85 116
		f 4 -197 -134 200 201
		mu 0 4 117 84 86 119
		f 4 202 -140 -199 203
		mu 0 4 120 89 87 118
		f 4 -201 -138 204 205
		mu 0 4 119 86 88 121
		f 4 206 -144 -203 207
		mu 0 4 122 91 89 120
		f 4 -205 -142 208 209
		mu 0 4 121 88 90 123
		f 4 210 -146 -207 211
		mu 0 4 124 92 91 122
		f 4 -209 -148 212 213
		mu 0 4 123 90 93 125
		f 4 214 -149 -211 215
		mu 0 4 126 94 92 124
		f 4 -213 -152 216 217
		mu 0 4 125 93 95 127
		f 4 218 219 -153 -215
		mu 0 4 126 128 96 94
		f 4 -155 -220 220 -217
		mu 0 4 95 96 128 127
		f 4 -192 -161 221 222
		mu 0 4 114 97 99 129
		f 4 223 -163 -194 224
		mu 0 4 130 100 98 115
		f 4 -222 -165 225 226
		mu 0 4 129 99 101 131
		f 4 227 -167 -224 228
		mu 0 4 132 102 100 130
		f 4 -226 -169 229 230
		mu 0 4 131 101 103 133
		f 4 231 -171 -228 232
		mu 0 4 134 104 102 132
		f 4 -230 -173 233 234
		mu 0 4 133 103 105 135
		f 4 235 -175 -232 236
		mu 0 4 136 106 104 134
		f 4 -234 -177 237 238
		mu 0 4 135 105 107 137
		f 4 239 -179 -236 240
		mu 0 4 138 108 106 136
		f 4 -238 -181 241 242
		mu 0 4 137 107 109 139
		f 4 243 -183 -240 244
		mu 0 4 140 110 108 138
		f 4 245 -242 -185 246
		mu 0 4 141 139 109 111
		f 4 -187 -244 247 248
		mu 0 4 112 110 140 142
		f 4 -190 -249 249 250
		mu 0 4 113 112 142 143
		f 4 251 -247 -189 -251
		mu 0 4 143 141 111 113
		f 4 252 -196 -223 253
		mu 0 4 144 116 114 129
		f 4 -225 -198 254 255
		mu 0 4 130 115 117 145
		f 4 256 -200 -253 257
		mu 0 4 146 118 116 144
		f 4 -255 -202 258 259
		mu 0 4 145 117 119 147
		f 4 260 -204 -257 261
		mu 0 4 148 120 118 146
		f 4 -259 -206 262 263
		mu 0 4 147 119 121 149
		f 4 264 -208 -261 265
		mu 0 4 150 122 120 148
		f 4 -263 -210 266 267
		mu 0 4 149 121 123 151
		f 4 268 -212 -265 269
		mu 0 4 152 124 122 150
		f 4 -267 -214 270 271
		mu 0 4 151 123 125 153
		f 4 -216 -269 272 273
		mu 0 4 126 124 152 154
		f 4 274 -271 -218 275
		mu 0 4 155 153 125 127
		f 4 -219 -274 276 277
		mu 0 4 128 126 154 156
		f 4 278 -276 -221 -278
		mu 0 4 156 155 127 128
		f 4 -254 -227 279 280
		mu 0 4 144 129 131 157
		f 4 281 -229 -256 282
		mu 0 4 158 132 130 145
		f 4 -280 -231 283 284
		mu 0 4 157 131 133 159
		f 4 285 -233 -282 286
		mu 0 4 160 134 132 158
		f 4 -284 -235 287 288
		mu 0 4 159 133 135 161
		f 4 289 -237 -286 290
		mu 0 4 162 136 134 160
		f 4 -288 -239 291 292
		mu 0 4 161 135 137 163
		f 4 293 -241 -290 294
		mu 0 4 164 138 136 162
		f 4 -292 -243 295 296
		mu 0 4 163 137 139 165
		f 4 297 -245 -294 298
		mu 0 4 166 140 138 164
		f 4 -296 -246 299 300
		mu 0 4 165 139 141 167
		f 4 301 -248 -298 302
		mu 0 4 168 142 140 166
		f 4 -300 -252 303 304
		mu 0 4 167 141 143 169
		f 4 -304 -250 -302 305
		mu 0 4 169 143 142 168
		f 4 -258 -281 306 307
		mu 0 4 146 144 157 170
		f 4 308 -283 -260 309
		mu 0 4 171 158 145 147
		f 4 310 -262 -308 311
		mu 0 4 172 148 146 170
		f 4 -310 -264 312 313
		mu 0 4 171 147 149 173
		f 4 314 -266 -311 315
		mu 0 4 174 150 148 172
		f 4 -313 -268 316 317
		mu 0 4 173 149 151 175
		f 4 318 -270 -315 319
		mu 0 4 176 152 150 174
		f 4 -317 -272 320 321
		mu 0 4 175 151 153 177
		f 4 -273 -319 322 323
		mu 0 4 154 152 176 178
		f 4 324 -321 -275 325
		mu 0 4 179 177 153 155
		f 4 -277 -324 326 327
		mu 0 4 156 154 178 180
		f 4 328 -326 -279 -328
		mu 0 4 180 179 155 156
		f 4 -307 -285 329 330
		mu 0 4 170 157 159 181
		f 4 331 -287 -309 332
		mu 0 4 182 160 158 171
		f 4 -330 -289 333 334
		mu 0 4 181 159 161 183
		f 4 335 -291 -332 336
		mu 0 4 184 162 160 182
		f 4 -334 -293 337 338
		mu 0 4 183 161 163 185
		f 4 339 -295 -336 340
		mu 0 4 186 164 162 184
		f 4 -338 -297 341 342
		mu 0 4 185 163 165 187
		f 4 343 -299 -340 344
		mu 0 4 188 166 164 186
		f 4 345 -342 -301 346
		mu 0 4 189 187 165 167
		f 4 -303 -344 347 348
		mu 0 4 168 166 188 190
		f 4 -305 349 350 -347
		mu 0 4 167 169 191 189
		f 4 351 -350 -306 -349
		mu 0 4 190 191 169 168
		f 4 -333 -314 352 353
		mu 0 4 182 171 173 192
		f 4 354 -312 -331 355
		mu 0 4 193 172 170 181
		f 4 356 357 -353 -318
		mu 0 4 175 194 192 173
		f 4 -355 358 359 -316
		mu 0 4 172 193 195 174
		f 4 -357 -322 360 361
		mu 0 4 194 175 177 196
		f 4 362 -320 -360 363
		mu 0 4 197 176 174 195
		f 4 -323 -363 364 365
		mu 0 4 178 176 197 198
		f 4 366 -361 -325 367
		mu 0 4 199 196 177 179
		f 4 -327 -366 368 369
		mu 0 4 180 178 198 200
		f 4 370 -368 -329 -370
		mu 0 4 200 199 179 180
		f 4 -356 -335 371 372
		mu 0 4 193 181 183 201
		f 4 373 -337 -354 374
		mu 0 4 202 184 182 192
		f 4 -372 -339 375 376
		mu 0 4 201 183 185 203
		f 4 377 -341 -374 378
		mu 0 4 204 186 184 202
		f 4 -376 -343 379 380
		mu 0 4 203 185 187 205
		f 4 381 -345 -378 382
		mu 0 4 206 188 186 204
		f 4 -380 -346 383 384
		mu 0 4 205 187 189 207
		f 4 385 -348 -382 386
		mu 0 4 208 190 188 206
		f 4 387 388 -352 -386
		mu 0 4 208 209 191 190
		f 4 -351 -389 389 -384
		mu 0 4 189 191 209 207
		f 4 -375 -358 390 391
		mu 0 4 202 192 194 210
		f 4 392 -359 -373 393
		mu 0 4 211 195 193 201
		f 4 -391 -362 394 395
		mu 0 4 210 194 196 212
		f 4 396 -364 -393 397
		mu 0 4 213 197 195 211
		f 4 398 -395 -367 399
		mu 0 4 214 212 196 199
		f 4 -365 -397 400 401
		mu 0 4 198 197 213 215
		f 4 -400 -371 402 403
		mu 0 4 214 199 200 216
		f 4 -403 -369 -402 404
		mu 0 4 216 200 198 215
		f 4 405 406 -394 -377
		mu 0 4 203 217 211 201
		f 4 -392 407 408 -379
		mu 0 4 202 210 218 204
		f 4 409 -398 -407 410
		mu 0 4 219 213 211 217
		f 4 -408 -396 411 412
		mu 0 4 218 210 212 220
		f 4 -406 -381 413 -411
		mu 0 4 217 203 205 219
		f 4 414 -383 -409 -413
		mu 0 4 220 206 204 218
		f 4 415 -414 -385 416
		mu 0 4 221 219 205 207
		f 4 -387 -415 417 418
		mu 0 4 208 206 220 222
		f 4 -388 -419 419 420
		mu 0 4 209 208 222 223
		f 4 421 -417 -390 -421
		mu 0 4 223 221 207 209
		f 4 422 -401 -410 -416
		mu 0 4 221 215 213 219
		f 4 -412 -399 423 -418
		mu 0 4 220 212 214 222
		f 4 -405 -423 -422 424
		mu 0 4 216 215 221 223
		f 4 -420 -424 -404 -425
		mu 0 4 223 222 214 216
		f 4 425 -66 426 427
		mu 0 4 925 924 45 225
		f 4 428 -63 429 430
		mu 0 4 226 42 998 996
		f 4 431 -428 432 433
		mu 0 4 927 925 225 229
		f 4 434 -431 435 436
		mu 0 4 230 226 996 994
		f 4 437 -434 438 439
		mu 0 4 929 927 229 233
		f 4 440 -437 441 442
		mu 0 4 234 230 994 992
		f 4 443 -440 444 445
		mu 0 4 931 929 233 237
		f 4 446 -443 447 448
		mu 0 4 238 234 992 979
		f 4 449 -446 450 451
		mu 0 4 933 931 237 241
		f 4 452 453 454 455
		mu 0 4 935 990 244 243
		f 4 456 457 458 459
		mu 0 4 246 937 977 247
		f 4 -454 460 461 462
		mu 0 4 244 990 988 250
		f 4 463 464 -457 465
		mu 0 4 252 939 937 246
		f 4 -462 466 467 468
		mu 0 4 250 988 986 254
		f 4 469 470 -464 471
		mu 0 4 256 941 939 252
		f 4 -468 472 473 474
		mu 0 4 254 986 985 258
		f 4 475 -474 476 477
		mu 0 4 260 258 985 982
		f 4 478 -470 479 480
		mu 0 4 944 941 256 263
		f 4 481 -481 482 483
		mu 0 4 945 944 263 449
		f 4 484 -478 485 -484
		mu 0 4 265 260 982 946
		f 4 486 487 -427 -73
		mu 0 4 48 266 225 45
		f 4 -429 488 489 -70
		mu 0 4 42 226 267 46
		f 4 -487 -79 490 491
		mu 0 4 266 48 52 268
		f 4 492 -76 -490 493
		mu 0 4 269 50 46 267
		f 4 494 495 -491 -85
		mu 0 4 56 270 268 52
		f 4 -493 496 497 -82
		mu 0 4 50 269 271 54
		f 4 -495 -91 498 499
		mu 0 4 270 56 60 272
		f 4 500 -88 -498 501
		mu 0 4 273 58 54 271
		f 4 -499 -97 502 503
		mu 0 4 272 60 64 274
		f 4 504 -94 -501 505
		mu 0 4 275 62 58 273
		f 4 -503 -103 506 507
		mu 0 4 274 64 68 276
		f 4 508 -100 -505 509
		mu 0 4 277 66 62 275
		f 4 -507 -106 510 511
		mu 0 4 276 68 70 278
		f 4 512 -109 -509 513
		mu 0 4 279 72 66 277
		f 4 -511 -111 514 515
		mu 0 4 278 70 75 280
		f 4 516 -113 -513 517
		mu 0 4 281 77 72 279
		f 4 518 -120 -517 519
		mu 0 4 282 78 77 281
		f 4 -515 -116 -519 520
		mu 0 4 280 75 78 282
		f 4 -433 -488 521 522
		mu 0 4 229 225 266 283
		f 4 523 -489 -435 524
		mu 0 4 284 267 226 230
		f 4 525 -439 -523 526
		mu 0 4 285 233 229 283
		f 4 -525 -441 527 528
		mu 0 4 284 230 234 286
		f 4 529 -445 -526 530
		mu 0 4 287 237 233 285
		f 4 -528 -447 531 532
		mu 0 4 286 234 238 288
		f 4 -451 -530 533 534
		mu 0 4 241 237 287 289
		f 4 -455 535 536 537
		mu 0 4 243 244 291 290
		f 4 538 -460 539 540
		mu 0 4 292 246 247 293
		f 4 -536 -463 541 542
		mu 0 4 291 244 250 294
		f 4 543 -466 -539 544
		mu 0 4 295 252 246 292
		f 4 -542 -469 545 546
		mu 0 4 294 250 254 296
		f 4 547 -472 -544 548
		mu 0 4 297 256 252 295
		f 4 -546 -475 549 550
		mu 0 4 296 254 258 298
		f 4 551 552 -480 -548
		mu 0 4 297 299 263 256
		f 4 -476 553 554 -550
		mu 0 4 258 260 300 298
		f 4 -483 -553 555 556
		mu 0 4 449 263 299 448
		f 4 557 -554 -485 -557
		mu 0 4 301 300 260 265
		f 4 558 559 -522 -492
		mu 0 4 268 302 283 266
		f 4 -524 560 561 -494
		mu 0 4 267 284 303 269
		f 4 -560 562 563 -527
		mu 0 4 283 302 304 285
		f 4 564 565 -561 -529
		mu 0 4 286 305 303 284
		f 4 -559 -496 566 567
		mu 0 4 302 268 270 306
		f 4 568 -497 -562 569
		mu 0 4 307 271 269 303
		f 4 -567 -500 570 571
		mu 0 4 306 270 272 308
		f 4 572 -502 -569 573
		mu 0 4 309 273 271 307
		f 4 -571 -504 574 575
		mu 0 4 308 272 274 310
		f 4 576 -506 -573 577
		mu 0 4 311 275 273 309
		f 4 -575 -508 578 579
		mu 0 4 310 274 276 312
		f 4 580 -510 -577 581
		mu 0 4 313 277 275 311
		f 4 -579 -512 582 583
		mu 0 4 312 276 278 314
		f 4 584 -514 -581 585
		mu 0 4 315 279 277 313
		f 4 -583 -516 586 587
		mu 0 4 314 278 280 316
		f 4 588 -518 -585 589
		mu 0 4 317 281 279 315
		f 4 -587 -521 590 591
		mu 0 4 316 280 282 318
		f 4 -591 -520 -589 592
		mu 0 4 318 282 281 317
		f 4 -563 -568 593 594
		mu 0 4 304 302 306 319
		f 4 595 -570 -566 596
		mu 0 4 320 307 303 305
		f 4 -594 -572 597 598
		mu 0 4 319 306 308 321
		f 4 599 -574 -596 600
		mu 0 4 322 309 307 320
		f 4 -598 -576 601 602
		mu 0 4 321 308 310 323
		f 4 603 -578 -600 604
		mu 0 4 324 311 309 322
		f 4 -602 -580 605 606
		mu 0 4 323 310 312 325
		f 4 607 -582 -604 608
		mu 0 4 326 313 311 324
		f 4 -606 -584 609 610
		mu 0 4 325 312 314 327
		f 4 611 -586 -608 612
		mu 0 4 328 315 313 326
		f 4 -610 -588 613 614
		mu 0 4 327 314 316 329
		f 4 615 -590 -612 616
		mu 0 4 330 317 315 328
		f 4 -614 -592 617 618
		mu 0 4 329 316 318 331
		f 4 -618 -593 -616 619
		mu 0 4 331 318 317 330
		f 4 -564 620 621 -531
		mu 0 4 285 304 332 287
		f 4 622 623 -565 -533
		mu 0 4 288 333 305 286
		f 4 -534 -622 624 625
		mu 0 4 289 287 332 334
		f 4 -537 626 627 628
		mu 0 4 290 291 336 335
		f 4 629 -541 630 631
		mu 0 4 337 292 293 338
		f 4 -627 -543 632 633
		mu 0 4 336 291 294 339
		f 4 634 -545 -630 635
		mu 0 4 340 295 292 337
		f 4 -633 -547 636 637
		mu 0 4 339 294 296 341
		f 4 638 -549 -635 639
		mu 0 4 342 297 295 340
		f 4 -637 -551 640 641
		mu 0 4 341 296 298 343
		f 4 642 -552 -639 643
		mu 0 4 344 299 297 342
		f 4 -641 -555 644 645
		mu 0 4 343 298 300 345
		f 4 646 -556 -643 647
		mu 0 4 447 448 299 344
		f 4 -645 -558 -647 648
		mu 0 4 345 300 301 346
		f 4 -621 -595 649 650
		mu 0 4 332 304 319 347
		f 4 651 -597 -624 652
		mu 0 4 348 320 305 333
		f 4 653 654 -650 -599
		mu 0 4 321 349 347 319
		f 4 -652 655 656 -601
		mu 0 4 320 348 350 322
		f 4 -654 -603 657 658
		mu 0 4 349 321 323 351
		f 4 659 -605 -657 660
		mu 0 4 352 324 322 350
		f 4 -658 -607 661 662
		mu 0 4 351 323 325 353
		f 4 663 -609 -660 664
		mu 0 4 354 326 324 352
		f 4 -662 -611 665 666
		mu 0 4 353 325 327 355
		f 4 667 -613 -664 668
		mu 0 4 356 328 326 354
		f 4 -666 -615 669 670
		mu 0 4 355 327 329 357
		f 4 671 -617 -668 672
		mu 0 4 358 330 328 356
		f 4 673 -620 -672 674
		mu 0 4 359 331 330 358
		f 4 -670 -619 -674 675
		mu 0 4 357 329 331 359
		f 4 676 -651 677 678
		mu 0 4 360 332 347 361
		f 4 679 -653 680 681
		mu 0 4 362 348 333 363
		f 4 -625 -677 682 683
		mu 0 4 334 332 360 364
		f 4 -628 684 685 686
		mu 0 4 335 336 366 365
		f 4 -678 -655 687 688
		mu 0 4 361 347 349 367
		f 4 689 -656 -680 690
		mu 0 4 368 350 348 362
		f 4 -688 -659 691 692
		mu 0 4 367 349 351 369
		f 4 693 -661 -690 694
		mu 0 4 370 352 350 368
		f 4 -692 -663 695 696
		mu 0 4 369 351 353 371
		f 4 697 -665 -694 698
		mu 0 4 372 354 352 370
		f 4 -696 -667 699 700
		mu 0 4 371 353 355 373
		f 4 701 -669 -698 702
		mu 0 4 374 356 354 372
		f 4 -700 -671 703 704
		mu 0 4 373 355 357 375
		f 4 705 -673 -702 706
		mu 0 4 376 358 356 374
		f 4 707 -675 -706 708
		mu 0 4 377 359 358 376
		f 4 -704 -676 -708 709
		mu 0 4 375 357 359 377
		f 4 710 -632 711 712
		mu 0 4 378 337 338 379
		f 4 -685 -634 713 714
		mu 0 4 366 336 339 380
		f 4 715 -636 -711 716
		mu 0 4 381 340 337 378
		f 4 -714 -638 717 718
		mu 0 4 380 339 341 382
		f 4 719 -640 -716 720
		mu 0 4 383 342 340 381
		f 4 -718 -642 721 722
		mu 0 4 382 341 343 384
		f 4 723 -644 -720 724
		mu 0 4 385 344 342 383
		f 4 -722 -646 725 726
		mu 0 4 384 343 345 386
		f 4 727 -648 -724 728
		mu 0 4 446 447 344 385
		f 4 -726 -649 -728 729
		mu 0 4 386 345 346 387
		f 4 730 -679 731 732
		mu 0 4 388 360 361 389
		f 4 733 -682 734 735
		mu 0 4 390 362 363 391
		f 4 -732 -689 736 737
		mu 0 4 389 361 367 392
		f 4 738 -691 -734 739
		mu 0 4 393 368 362 390
		f 4 -737 -693 740 741
		mu 0 4 392 367 369 394
		f 4 742 -695 -739 743
		mu 0 4 395 370 368 393
		f 4 -741 -697 744 745
		mu 0 4 394 369 371 396
		f 4 746 -699 -743 747
		mu 0 4 397 372 370 395
		f 4 -745 -701 748 749
		mu 0 4 396 371 373 398
		f 4 750 -703 -747 751
		mu 0 4 399 374 372 397
		f 4 -749 -705 752 753
		mu 0 4 398 373 375 400
		f 4 754 -707 -751 755
		mu 0 4 401 376 374 399
		f 4 756 -709 -755 757
		mu 0 4 402 377 376 401
		f 4 -753 -710 -757 758
		mu 0 4 400 375 377 402
		f 4 -683 -731 759 760
		mu 0 4 364 360 388 403
		f 4 -686 761 762 763
		mu 0 4 365 366 405 404
		f 4 764 -713 765 766
		mu 0 4 406 378 379 407
		f 4 -762 -715 767 768
		mu 0 4 405 366 380 408
		f 4 769 -717 -765 770
		mu 0 4 409 381 378 406
		f 4 -768 -719 771 772
		mu 0 4 408 380 382 410
		f 4 773 -721 -770 774
		mu 0 4 411 383 381 409
		f 4 -772 -723 775 776
		mu 0 4 410 382 384 412
		f 4 777 -725 -774 778
		mu 0 4 413 385 383 411
		f 4 -776 -727 779 780
		mu 0 4 412 384 386 414
		f 4 781 -729 -778 782
		mu 0 4 445 446 385 413
		f 4 -780 -730 -782 783
		mu 0 4 414 386 387 415
		f 4 -449 784 -456 785
		mu 0 4 238 979 935 243
		f 4 -532 -786 -538 786
		mu 0 4 288 238 243 290
		f 4 -623 -787 -629 787
		mu 0 4 333 288 290 335
		f 4 -681 -788 -687 788
		mu 0 4 363 333 335 365
		f 4 -735 -789 -764 789
		mu 0 4 391 363 365 404
		f 4 -459 790 -452 791
		mu 0 4 247 977 933 241
		f 4 -540 -792 -535 792
		mu 0 4 293 247 241 289
		f 4 -631 -793 -626 793
		mu 0 4 338 293 289 334
		f 4 -712 -794 -684 794
		mu 0 4 379 338 334 364
		f 4 -766 -795 -761 795
		mu 0 4 407 379 364 403
		f 4 796 -758 797 798
		mu 0 4 1049 402 401 948
		f 4 799 -759 -797 800
		mu 0 4 1047 400 402 1049
		f 4 -798 -756 801 802
		mu 0 4 948 401 399 950
		f 4 803 -754 -800 804
		mu 0 4 1045 398 400 1047
		f 4 -802 -752 805 806
		mu 0 4 950 399 397 952
		f 4 807 -750 -804 808
		mu 0 4 1043 396 398 1045
		f 4 -806 -748 809 810
		mu 0 4 952 397 395 954
		f 4 811 -746 -808 812
		mu 0 4 1041 394 396 1043
		f 4 -810 -744 813 814
		mu 0 4 954 395 393 956
		f 4 815 -742 -812 816
		mu 0 4 1039 392 394 1041
		f 4 -814 -740 817 818
		mu 0 4 956 393 390 958
		f 4 819 -738 -816 820
		mu 0 4 1037 389 392 1039
		f 4 -818 -736 821 822
		mu 0 4 958 390 391 960
		f 4 823 -733 -820 824
		mu 0 4 1035 388 389 1037
		f 4 -822 -790 825 826
		mu 0 4 960 391 404 962
		f 4 827 -760 -824 828
		mu 0 4 1033 403 388 1035
		f 4 -826 -763 829 830
		mu 0 4 962 404 405 964
		f 4 831 -796 -828 832
		mu 0 4 1031 407 403 1033
		f 4 -830 -769 833 834
		mu 0 4 964 405 408 966
		f 4 835 -767 -832 836
		mu 0 4 1029 406 407 1031
		f 4 -834 -773 837 838
		mu 0 4 966 408 410 968
		f 4 839 -771 -836 840
		mu 0 4 1027 409 406 1029
		f 4 -838 -777 841 842
		mu 0 4 968 410 412 970
		f 4 843 -775 -840 844
		mu 0 4 1025 411 409 1027
		f 4 -781 845 846 -842
		mu 0 4 412 414 972 970
		f 4 847 848 -779 -844
		mu 0 4 1025 1024 413 411
		f 4 -783 -849 849 850
		mu 0 4 445 413 1024 1022
		f 4 851 -846 -784 -851
		mu 0 4 1023 972 414 415
		f 4 852 853 854 855
		mu 0 4 451 452 453 454
		f 4 856 857 858 -853
		mu 0 4 451 455 456 452
		f 4 859 860 861 -855
		mu 0 4 453 457 458 454
		f 4 862 -858 863 864
		mu 0 4 459 456 455 460
		f 4 865 866 867 -861
		mu 0 4 457 461 462 458
		f 4 868 -865 869 870
		mu 0 4 463 459 460 464
		f 4 871 872 873 -867
		mu 0 4 461 465 466 462
		f 4 874 -871 875 876
		mu 0 4 467 463 464 468
		f 4 877 -873 878 879
		mu 0 4 469 466 465 470
		f 4 880 881 882 -877
		mu 0 4 468 471 472 467
		f 4 883 884 885 -880
		mu 0 4 470 473 474 469
		f 4 886 -882 887 888
		mu 0 4 475 472 471 476
		f 4 889 890 891 -885
		mu 0 4 473 477 478 474
		f 4 892 -889 893 894
		mu 0 4 479 475 476 480
		f 4 895 896 897 -891
		mu 0 4 477 481 482 478
		f 4 898 -895 899 900
		mu 0 4 483 479 480 484
		f 4 901 902 903 -897
		mu 0 4 481 485 486 482
		f 4 904 -901 905 906
		mu 0 4 487 483 484 488
		f 4 907 908 909 -903
		mu 0 4 485 489 490 486
		f 4 910 -907 911 912
		mu 0 4 491 487 488 492
		f 4 -909 913 914 915
		mu 0 4 490 489 493 494
		f 4 -913 916 917 918
		mu 0 4 491 492 495 496
		f 4 919 -914 920 921
		mu 0 4 497 493 489 498
		f 4 922 923 924 -919
		mu 0 4 496 499 500 491
		f 4 925 -922 926 927
		mu 0 4 501 497 498 502
		f 4 928 929 930 -924
		mu 0 4 499 503 504 500
		f 4 931 -928 932 933
		mu 0 4 505 501 502 506
		f 4 934 935 936 -930
		mu 0 4 503 507 508 504
		f 4 937 -934 938 939
		mu 0 4 509 505 506 510
		f 4 940 941 942 -936
		mu 0 4 507 511 512 508
		f 4 943 -940 944 945
		mu 0 4 513 509 510 514
		f 4 946 947 948 -942
		mu 0 4 511 515 516 512
		f 4 949 -946 950 951
		mu 0 4 517 513 514 518
		f 4 952 953 954 -948
		mu 0 4 515 519 520 516
		f 4 955 956 957 -954
		mu 0 4 519 521 522 520
		f 4 958 -952 959 960
		mu 0 4 523 517 518 524
		f 4 961 -957 962 963
		mu 0 4 525 522 521 526
		f 4 964 965 966 -961
		mu 0 4 524 527 528 523
		f 4 967 968 -964 969
		mu 0 4 529 530 525 526
		f 4 -968 970 -966 971
		mu 0 4 530 529 528 527
		f 4 -921 -908 972 973
		mu 0 4 498 489 485 531
		f 4 -925 974 975 -911
		mu 0 4 491 500 532 487
		f 4 976 977 -927 -974
		mu 0 4 531 533 502 498
		f 4 978 -975 -931 979
		mu 0 4 534 532 500 504
		f 4 980 981 -933 -978
		mu 0 4 533 535 506 502
		f 4 982 -980 -937 983
		mu 0 4 536 534 504 508
		f 4 -939 -982 984 985
		mu 0 4 510 506 535 537
		f 4 -943 986 987 -984
		mu 0 4 508 512 538 536
		f 4 988 989 -945 -986
		mu 0 4 537 539 514 510
		f 4 990 -987 -949 991
		mu 0 4 540 538 512 516
		f 4 992 993 -951 -990
		mu 0 4 539 541 518 514
		f 4 994 -992 -955 995
		mu 0 4 542 540 516 520
		f 4 996 -996 -958 997
		mu 0 4 543 542 520 522
		f 4 998 999 -960 -994
		mu 0 4 541 544 524 518
		f 4 -962 1000 1001 -998
		mu 0 4 522 525 545 543
		f 4 -965 -1000 1002 1003
		mu 0 4 527 524 544 546
		f 4 -1001 -969 1004 1005
		mu 0 4 545 525 530 547
		f 4 -1004 1006 -1005 -972
		mu 0 4 527 546 547 530
		f 4 1007 1008 -905 -976
		mu 0 4 532 548 483 487
		f 4 1009 -973 -902 1010
		mu 0 4 549 531 485 481
		f 4 1011 1012 -899 -1009
		mu 0 4 548 550 479 483
		f 4 1013 -1011 -896 1014
		mu 0 4 551 549 481 477
		f 4 1015 1016 -893 -1013
		mu 0 4 550 552 475 479
		f 4 1017 -1015 -890 1018
		mu 0 4 553 551 477 473
		f 4 1019 1020 -887 -1017
		mu 0 4 552 554 472 475
		f 4 1021 -1019 -884 1022
		mu 0 4 555 553 473 470
		f 4 1023 1024 -883 -1021
		mu 0 4 554 556 467 472
		f 4 1025 -1023 -879 1026
		mu 0 4 557 555 470 465
		f 4 1027 1028 -875 -1025
		mu 0 4 556 558 463 467
		f 4 1029 -1027 -872 1030
		mu 0 4 559 557 465 461
		f 4 1031 1032 -869 -1029
		mu 0 4 558 560 459 463
		f 4 1033 -1031 -866 1034
		mu 0 4 561 559 461 457
		f 4 1035 1036 -863 -1033
		mu 0 4 560 562 456 459
		f 4 1037 -1035 -860 1038
		mu 0 4 563 561 457 453
		f 4 1039 1040 -859 -1037
		mu 0 4 562 564 452 456
		f 4 1041 -1039 -854 -1041
		mu 0 4 564 563 453 452
		f 4 1042 -1008 -979 1043
		mu 0 4 565 548 532 534
		f 4 1044 1045 -977 -1010
		mu 0 4 549 566 533 531
		f 4 1046 -1044 -983 1047
		mu 0 4 567 565 534 536
		f 4 1048 1049 -981 -1046
		mu 0 4 566 568 535 533
		f 4 1050 -1048 -988 1051
		mu 0 4 569 567 536 538
		f 4 1052 1053 -985 -1050
		mu 0 4 568 570 537 535
		f 4 1054 -1052 -991 1055
		mu 0 4 571 569 538 540
		f 4 1056 1057 -989 -1054
		mu 0 4 570 572 539 537
		f 4 1058 -1056 -995 1059
		mu 0 4 573 571 540 542
		f 4 1060 1061 -993 -1058
		mu 0 4 572 574 541 539
		f 4 1062 -1060 -997 1063
		mu 0 4 575 573 542 543
		f 4 1064 1065 -999 -1062
		mu 0 4 574 576 544 541
		f 4 1066 -1064 -1002 1067
		mu 0 4 577 575 543 545
		f 4 1068 1069 -1003 -1066
		mu 0 4 576 578 546 544
		f 4 -1068 -1006 1070 1071
		mu 0 4 577 545 547 579
		f 4 -1070 1072 -1071 -1007
		mu 0 4 546 578 579 547;
	setAttr ".fc[500:887]"
		f 4 1073 1074 -1012 -1043
		mu 0 4 565 580 550 548
		f 4 1075 -1045 -1014 1076
		mu 0 4 581 566 549 551
		f 4 1077 1078 -1016 -1075
		mu 0 4 580 582 552 550
		f 4 1079 -1077 -1018 1080
		mu 0 4 583 581 551 553
		f 4 1081 1082 -1020 -1079
		mu 0 4 582 584 554 552
		f 4 1083 -1081 -1022 1084
		mu 0 4 585 583 553 555
		f 4 1085 1086 -1024 -1083
		mu 0 4 584 586 556 554
		f 4 1087 -1085 -1026 1088
		mu 0 4 587 585 555 557
		f 4 1089 1090 -1028 -1087
		mu 0 4 586 588 558 556
		f 4 1091 -1089 -1030 1092
		mu 0 4 589 587 557 559
		f 4 1093 1094 -1032 -1091
		mu 0 4 588 590 560 558
		f 4 1095 -1093 -1034 1096
		mu 0 4 591 589 559 561
		f 4 1097 -1036 -1095 1098
		mu 0 4 592 562 560 590
		f 4 1099 1100 -1097 -1038
		mu 0 4 563 593 591 561
		f 4 1101 1102 -1100 -1042
		mu 0 4 564 594 593 563
		f 4 -1102 -1040 -1098 1103
		mu 0 4 594 564 562 592
		f 4 1104 -1074 -1047 1105
		mu 0 4 595 580 565 567
		f 4 1106 1107 -1049 -1076
		mu 0 4 581 596 568 566
		f 4 1108 -1106 -1051 1109
		mu 0 4 597 595 567 569
		f 4 1110 1111 -1053 -1108
		mu 0 4 596 598 570 568
		f 4 1112 -1110 -1055 1113
		mu 0 4 599 597 569 571
		f 4 1114 1115 -1057 -1112
		mu 0 4 598 600 572 570
		f 4 1116 -1114 -1059 1117
		mu 0 4 601 599 571 573
		f 4 1118 1119 -1061 -1116
		mu 0 4 600 602 574 572
		f 4 1120 -1118 -1063 1121
		mu 0 4 603 601 573 575
		f 4 1122 1123 -1065 -1120
		mu 0 4 602 604 576 574
		f 4 1124 1125 -1122 -1067
		mu 0 4 577 605 603 575
		f 4 1126 -1069 -1124 1127
		mu 0 4 606 578 576 604
		f 4 1128 1129 -1125 -1072
		mu 0 4 579 607 605 577
		f 4 -1129 -1073 -1127 1130
		mu 0 4 607 579 578 606
		f 4 1131 1132 -1078 -1105
		mu 0 4 595 608 582 580
		f 4 1133 -1107 -1080 1134
		mu 0 4 609 596 581 583
		f 4 1135 1136 -1082 -1133
		mu 0 4 608 610 584 582
		f 4 1137 -1135 -1084 1138
		mu 0 4 611 609 583 585
		f 4 1139 1140 -1086 -1137
		mu 0 4 610 612 586 584
		f 4 1141 -1139 -1088 1142
		mu 0 4 613 611 585 587
		f 4 1143 1144 -1090 -1141
		mu 0 4 612 614 588 586
		f 4 1145 -1143 -1092 1146
		mu 0 4 615 613 587 589
		f 4 1147 1148 -1094 -1145
		mu 0 4 614 616 590 588
		f 4 1149 -1147 -1096 1150
		mu 0 4 617 615 589 591
		f 4 1151 1152 -1099 -1149
		mu 0 4 616 618 592 590
		f 4 1153 -1151 -1101 1154
		mu 0 4 619 617 591 593
		f 4 1155 1156 -1104 -1153
		mu 0 4 618 620 594 592
		f 4 1157 -1155 -1103 -1157
		mu 0 4 620 619 593 594
		f 4 1158 1159 -1132 -1109
		mu 0 4 597 621 608 595
		f 4 1160 -1111 -1134 1161
		mu 0 4 622 598 596 609
		f 4 1162 -1159 -1113 1163
		mu 0 4 623 621 597 599
		f 4 1164 1165 -1115 -1161
		mu 0 4 622 624 600 598
		f 4 1166 -1164 -1117 1167
		mu 0 4 625 623 599 601
		f 4 1168 1169 -1119 -1166
		mu 0 4 624 626 602 600
		f 4 1170 -1168 -1121 1171
		mu 0 4 627 625 601 603
		f 4 1172 1173 -1123 -1170
		mu 0 4 626 628 604 602
		f 4 1174 1175 -1172 -1126
		mu 0 4 605 629 627 603
		f 4 1176 -1128 -1174 1177
		mu 0 4 630 606 604 628
		f 4 1178 1179 -1175 -1130
		mu 0 4 607 631 629 605
		f 4 -1179 -1131 -1177 1180
		mu 0 4 631 607 606 630
		f 4 1181 1182 -1136 -1160
		mu 0 4 621 632 610 608
		f 4 1183 -1162 -1138 1184
		mu 0 4 633 622 609 611
		f 4 1185 1186 -1140 -1183
		mu 0 4 632 634 612 610
		f 4 1187 -1185 -1142 1188
		mu 0 4 635 633 611 613
		f 4 1189 1190 -1144 -1187
		mu 0 4 634 636 614 612
		f 4 1191 -1189 -1146 1192
		mu 0 4 637 635 613 615
		f 4 1193 1194 -1148 -1191
		mu 0 4 636 638 616 614
		f 4 1195 -1193 -1150 1196
		mu 0 4 639 637 615 617
		f 4 1197 -1152 -1195 1198
		mu 0 4 640 618 616 638
		f 4 1199 1200 -1197 -1154
		mu 0 4 619 641 639 617
		f 4 -1198 1201 1202 -1156
		mu 0 4 618 640 642 620
		f 4 -1200 -1158 -1203 1203
		mu 0 4 641 619 620 642
		f 4 1204 1205 -1165 -1184
		mu 0 4 633 643 624 622
		f 4 1206 -1182 -1163 1207
		mu 0 4 644 632 621 623
		f 4 -1169 -1206 1208 1209
		mu 0 4 626 624 643 645
		f 4 -1167 1210 1211 -1208
		mu 0 4 623 625 646 644
		f 4 1212 1213 -1173 -1210
		mu 0 4 645 647 628 626
		f 4 1214 -1211 -1171 1215
		mu 0 4 648 646 625 627
		f 4 1216 1217 -1216 -1176
		mu 0 4 629 649 648 627
		f 4 1218 -1178 -1214 1219
		mu 0 4 650 630 628 647
		f 4 1220 1221 -1217 -1180
		mu 0 4 631 651 649 629
		f 4 -1221 -1181 -1219 1222
		mu 0 4 651 631 630 650
		f 4 1223 1224 -1186 -1207
		mu 0 4 644 652 634 632
		f 4 1225 -1205 -1188 1226
		mu 0 4 653 643 633 635
		f 4 1227 1228 -1190 -1225
		mu 0 4 652 654 636 634
		f 4 1229 -1227 -1192 1230
		mu 0 4 655 653 635 637
		f 4 1231 1232 -1194 -1229
		mu 0 4 654 656 638 636
		f 4 1233 -1231 -1196 1234
		mu 0 4 657 655 637 639
		f 4 1235 1236 -1199 -1233
		mu 0 4 656 658 640 638
		f 4 1237 -1235 -1201 1238
		mu 0 4 659 657 639 641
		f 4 -1239 -1204 1239 1240
		mu 0 4 659 641 642 660
		f 4 -1237 1241 -1240 -1202
		mu 0 4 640 658 660 642
		f 4 1242 1243 -1209 -1226
		mu 0 4 653 661 645 643
		f 4 1244 -1224 -1212 1245
		mu 0 4 662 652 644 646
		f 4 1246 1247 -1213 -1244
		mu 0 4 661 663 647 645
		f 4 1248 -1246 -1215 1249
		mu 0 4 664 662 646 648
		f 4 1250 -1220 -1248 1251
		mu 0 4 665 650 647 663
		f 4 1252 1253 -1250 -1218
		mu 0 4 649 666 664 648
		f 4 1254 1255 -1223 -1251
		mu 0 4 665 667 651 650
		f 4 1256 -1253 -1222 -1256
		mu 0 4 667 666 649 651
		f 4 -1228 -1245 1257 1258
		mu 0 4 654 652 662 668
		f 4 -1230 1259 1260 -1243
		mu 0 4 653 655 669 661
		f 4 1261 -1258 -1249 1262
		mu 0 4 670 668 662 664
		f 4 1263 1264 -1247 -1261
		mu 0 4 669 671 663 661
		f 4 -1262 1265 -1232 -1259
		mu 0 4 668 670 656 654
		f 4 -1264 -1260 -1234 1266
		mu 0 4 671 669 655 657
		f 4 1267 -1236 -1266 1268
		mu 0 4 672 658 656 670
		f 4 1269 1270 -1267 -1238
		mu 0 4 659 673 671 657
		f 4 1271 1272 -1270 -1241
		mu 0 4 660 674 673 659
		f 4 -1272 -1242 -1268 1273
		mu 0 4 674 660 658 672
		f 4 -1269 -1263 -1254 1274
		mu 0 4 672 670 664 666
		f 4 -1271 1275 -1252 -1265
		mu 0 4 671 673 665 663
		f 4 1276 -1274 -1275 -1257
		mu 0 4 667 674 672 666
		f 4 -1277 -1255 -1276 -1273
		mu 0 4 674 667 665 673
		f 4 1277 1278 -918 1279
		mu 0 4 675 676 496 495
		f 4 1280 1281 -915 1282
		mu 0 4 677 678 494 493
		f 4 1283 1284 -1278 1285
		mu 0 4 679 680 676 675
		f 4 1286 1287 -1281 1288
		mu 0 4 681 682 678 677
		f 4 1289 1290 -1284 1291
		mu 0 4 683 684 680 679
		f 4 1292 1293 -1287 1294
		mu 0 4 685 686 682 681
		f 4 1295 1296 -1290 1297
		mu 0 4 687 688 684 683
		f 4 1298 1299 -1293 1300
		mu 0 4 689 690 686 685
		f 4 1301 1302 -1296 1303
		mu 0 4 691 692 688 687
		f 4 1304 1305 1306 1307
		mu 0 4 693 694 695 696
		f 4 1308 1309 1310 1311
		mu 0 4 697 698 699 700
		f 4 1312 1313 1314 -1307
		mu 0 4 695 701 702 696
		f 4 1315 -1312 1316 1317
		mu 0 4 703 697 700 704
		f 4 1318 1319 1320 -1314
		mu 0 4 701 705 706 702
		f 4 1321 -1318 1322 1323
		mu 0 4 707 703 704 708
		f 4 1324 1325 1326 -1320
		mu 0 4 705 709 710 706
		f 4 1327 1328 -1326 1329
		mu 0 4 711 712 710 709
		f 4 1330 1331 -1324 1332
		mu 0 4 713 714 707 708
		f 4 1333 1334 -1331 1335
		mu 0 4 715 716 714 713
		f 4 -1334 1336 -1328 1337
		mu 0 4 717 718 712 711
		f 4 -923 -1279 1338 1339
		mu 0 4 499 496 676 719
		f 4 -920 1340 1341 -1283
		mu 0 4 493 497 720 677
		f 4 1342 1343 -929 -1340
		mu 0 4 719 721 503 499
		f 4 1344 -1341 -926 1345
		mu 0 4 722 720 497 501
		f 4 -935 -1344 1346 1347
		mu 0 4 507 503 721 723
		f 4 -932 1348 1349 -1346
		mu 0 4 501 505 724 722
		f 4 1350 1351 -941 -1348
		mu 0 4 723 725 511 507
		f 4 1352 -1349 -938 1353
		mu 0 4 726 724 505 509
		f 4 1354 1355 -947 -1352
		mu 0 4 725 727 515 511
		f 4 1356 -1354 -944 1357
		mu 0 4 728 726 509 513
		f 4 1358 1359 -953 -1356
		mu 0 4 727 729 519 515
		f 4 1360 -1358 -950 1361
		mu 0 4 730 728 513 517
		f 4 1362 1363 -956 -1360
		mu 0 4 729 731 521 519
		f 4 1364 -1362 -959 1365
		mu 0 4 732 730 517 523
		f 4 1366 1367 -963 -1364
		mu 0 4 731 733 526 521
		f 4 1368 -1366 -967 1369
		mu 0 4 734 732 523 528
		f 4 1370 -1370 -971 1371
		mu 0 4 735 734 528 529
		f 4 1372 -1372 -970 -1368
		mu 0 4 733 735 529 526
		f 4 1373 1374 -1339 -1285
		mu 0 4 680 736 719 676
		f 4 1375 -1289 -1342 1376
		mu 0 4 737 681 677 720
		f 4 1377 -1374 -1291 1378
		mu 0 4 738 736 680 684
		f 4 1379 1380 -1295 -1376
		mu 0 4 737 739 685 681
		f 4 1381 -1379 -1297 1382
		mu 0 4 740 738 684 688
		f 4 1383 1384 -1301 -1381
		mu 0 4 739 741 689 685
		f 4 1385 1386 -1383 -1303
		mu 0 4 692 742 740 688
		f 4 1387 1388 1389 -1306
		mu 0 4 694 743 744 695
		f 4 1390 1391 -1309 1392
		mu 0 4 745 746 698 697
		f 4 1393 1394 -1313 -1390
		mu 0 4 744 747 701 695
		f 4 1395 -1393 -1316 1396
		mu 0 4 748 745 697 703
		f 4 1397 1398 -1319 -1395
		mu 0 4 747 749 705 701
		f 4 1399 -1397 -1322 1400
		mu 0 4 750 748 703 707
		f 4 1401 1402 -1325 -1399
		mu 0 4 749 751 709 705
		f 4 -1401 -1332 1403 1404
		mu 0 4 750 707 714 752
		f 4 -1403 1405 1406 -1330
		mu 0 4 709 751 753 711
		f 4 1407 1408 -1404 -1335
		mu 0 4 716 754 752 714
		f 4 -1408 -1338 -1407 1409
		mu 0 4 755 717 711 753
		f 4 -1343 -1375 1410 1411
		mu 0 4 721 719 736 756
		f 4 -1345 1412 1413 -1377
		mu 0 4 720 722 757 737
		f 4 -1378 1414 1415 -1411
		mu 0 4 736 738 758 756
		f 4 -1380 -1414 1416 1417
		mu 0 4 739 737 757 759
		f 4 1418 1419 -1347 -1412
		mu 0 4 756 760 723 721
		f 4 1420 -1413 -1350 1421
		mu 0 4 761 757 722 724
		f 4 1422 1423 -1351 -1420
		mu 0 4 760 762 725 723
		f 4 1424 -1422 -1353 1425
		mu 0 4 763 761 724 726
		f 4 1426 1427 -1355 -1424
		mu 0 4 762 764 727 725
		f 4 1428 -1426 -1357 1429
		mu 0 4 765 763 726 728
		f 4 1430 1431 -1359 -1428
		mu 0 4 764 766 729 727
		f 4 1432 -1430 -1361 1433
		mu 0 4 767 765 728 730
		f 4 1434 1435 -1363 -1432
		mu 0 4 766 768 731 729
		f 4 1436 -1434 -1365 1437
		mu 0 4 769 767 730 732
		f 4 1438 1439 -1367 -1436
		mu 0 4 768 770 733 731
		f 4 1440 -1438 -1369 1441
		mu 0 4 771 769 732 734
		f 4 1442 1443 -1373 -1440
		mu 0 4 770 772 735 733
		f 4 1444 -1442 -1371 -1444
		mu 0 4 772 771 734 735
		f 4 1445 1446 -1419 -1416
		mu 0 4 758 773 760 756
		f 4 1447 -1417 -1421 1448
		mu 0 4 774 759 757 761
		f 4 1449 1450 -1423 -1447
		mu 0 4 773 775 762 760
		f 4 1451 -1449 -1425 1452
		mu 0 4 776 774 761 763
		f 4 1453 1454 -1427 -1451
		mu 0 4 775 777 764 762
		f 4 1455 -1453 -1429 1456
		mu 0 4 778 776 763 765
		f 4 1457 1458 -1431 -1455
		mu 0 4 777 779 766 764
		f 4 1459 -1457 -1433 1460
		mu 0 4 780 778 765 767
		f 4 1461 1462 -1435 -1459
		mu 0 4 779 781 768 766
		f 4 1463 -1461 -1437 1464
		mu 0 4 782 780 767 769
		f 4 1465 1466 -1439 -1463
		mu 0 4 781 783 770 768
		f 4 1467 -1465 -1441 1468
		mu 0 4 784 782 769 771
		f 4 1469 1470 -1443 -1467
		mu 0 4 783 785 772 770
		f 4 1471 -1469 -1445 -1471
		mu 0 4 785 784 771 772
		f 4 -1382 1472 1473 -1415
		mu 0 4 738 740 786 758
		f 4 -1384 -1418 1474 1475
		mu 0 4 741 739 759 787
		f 4 1476 1477 -1473 -1387
		mu 0 4 742 788 786 740
		f 4 1478 1479 1480 -1389
		mu 0 4 743 789 790 744
		f 4 1481 1482 -1391 1483
		mu 0 4 791 792 746 745
		f 4 1484 1485 -1394 -1481
		mu 0 4 790 793 747 744
		f 4 1486 -1484 -1396 1487
		mu 0 4 794 791 745 748
		f 4 1488 1489 -1398 -1486
		mu 0 4 793 795 749 747
		f 4 1490 -1488 -1400 1491
		mu 0 4 796 794 748 750
		f 4 1492 1493 -1402 -1490
		mu 0 4 795 797 751 749
		f 4 1494 -1492 -1405 1495
		mu 0 4 798 796 750 752
		f 4 1496 1497 -1406 -1494
		mu 0 4 797 799 753 751
		f 4 1498 -1496 -1409 1499
		mu 0 4 800 798 752 754
		f 4 1500 -1500 -1410 -1498
		mu 0 4 799 801 755 753
		f 4 1501 1502 -1446 -1474
		mu 0 4 786 802 773 758
		f 4 1503 -1475 -1448 1504
		mu 0 4 803 787 759 774
		f 4 -1450 -1503 1505 1506
		mu 0 4 775 773 802 804
		f 4 -1452 1507 1508 -1505
		mu 0 4 774 776 805 803
		f 4 1509 1510 -1454 -1507
		mu 0 4 804 806 777 775
		f 4 1511 -1508 -1456 1512
		mu 0 4 807 805 776 778
		f 4 1513 1514 -1458 -1511
		mu 0 4 806 808 779 777
		f 4 1515 -1513 -1460 1516
		mu 0 4 809 807 778 780
		f 4 1517 1518 -1462 -1515
		mu 0 4 808 810 781 779
		f 4 1519 -1517 -1464 1520
		mu 0 4 811 809 780 782
		f 4 1521 1522 -1466 -1519
		mu 0 4 810 812 783 781
		f 4 1523 -1521 -1468 1524
		mu 0 4 813 811 782 784
		f 4 1525 -1525 -1472 1526
		mu 0 4 814 813 784 785
		f 4 1527 -1527 -1470 -1523
		mu 0 4 812 814 785 783
		f 4 1528 1529 -1502 1530
		mu 0 4 815 816 802 786
		f 4 1531 1532 -1504 1533
		mu 0 4 817 818 787 803
		f 4 1534 1535 -1531 -1478
		mu 0 4 788 819 815 786
		f 4 1536 1537 1538 -1480
		mu 0 4 789 820 821 790
		f 4 1539 1540 -1506 -1530
		mu 0 4 816 822 804 802
		f 4 1541 -1534 -1509 1542
		mu 0 4 823 817 803 805
		f 4 1543 1544 -1510 -1541
		mu 0 4 822 824 806 804
		f 4 1545 -1543 -1512 1546
		mu 0 4 825 823 805 807
		f 4 1547 1548 -1514 -1545
		mu 0 4 824 826 808 806
		f 4 1549 -1547 -1516 1550
		mu 0 4 827 825 807 809
		f 4 1551 1552 -1518 -1549
		mu 0 4 826 828 810 808
		f 4 1553 -1551 -1520 1554
		mu 0 4 829 827 809 811
		f 4 1555 1556 -1522 -1553
		mu 0 4 828 830 812 810
		f 4 1557 -1555 -1524 1558
		mu 0 4 831 829 811 813
		f 4 1559 -1559 -1526 1560
		mu 0 4 832 831 813 814
		f 4 1561 -1561 -1528 -1557
		mu 0 4 830 832 814 812
		f 4 1562 1563 -1482 1564
		mu 0 4 833 834 792 791
		f 4 1565 1566 -1485 -1539
		mu 0 4 821 835 793 790
		f 4 1567 -1565 -1487 1568
		mu 0 4 836 833 791 794
		f 4 1569 1570 -1489 -1567
		mu 0 4 835 837 795 793
		f 4 1571 -1569 -1491 1572
		mu 0 4 838 836 794 796
		f 4 1573 1574 -1493 -1571
		mu 0 4 837 839 797 795
		f 4 1575 -1573 -1495 1576
		mu 0 4 840 838 796 798
		f 4 1577 1578 -1497 -1575
		mu 0 4 839 841 799 797
		f 4 1579 -1577 -1499 1580
		mu 0 4 842 840 798 800
		f 4 1581 -1581 -1501 -1579
		mu 0 4 841 843 801 799
		f 4 1582 1583 -1529 1584
		mu 0 4 844 845 816 815
		f 4 1585 1586 -1532 1587
		mu 0 4 846 847 818 817
		f 4 1588 1589 -1540 -1584
		mu 0 4 845 848 822 816
		f 4 1590 -1588 -1542 1591
		mu 0 4 849 846 817 823
		f 4 1592 1593 -1544 -1590
		mu 0 4 848 850 824 822
		f 4 1594 -1592 -1546 1595
		mu 0 4 851 849 823 825
		f 4 1596 1597 -1548 -1594
		mu 0 4 850 852 826 824
		f 4 1598 -1596 -1550 1599
		mu 0 4 853 851 825 827
		f 4 1600 1601 -1552 -1598
		mu 0 4 852 854 828 826
		f 4 1602 -1600 -1554 1603
		mu 0 4 855 853 827 829
		f 4 1604 1605 -1556 -1602
		mu 0 4 854 856 830 828
		f 4 1606 -1604 -1558 1607
		mu 0 4 857 855 829 831
		f 4 1608 -1608 -1560 1609
		mu 0 4 858 857 831 832
		f 4 1610 -1610 -1562 -1606
		mu 0 4 856 858 832 830
		f 4 1611 1612 -1585 -1536
		mu 0 4 819 859 844 815
		f 4 1613 1614 1615 -1538
		mu 0 4 820 860 861 821
		f 4 1616 1617 -1563 1618
		mu 0 4 862 863 834 833
		f 4 1619 1620 -1566 -1616
		mu 0 4 861 864 835 821
		f 4 1621 -1619 -1568 1622
		mu 0 4 865 862 833 836
		f 4 1623 1624 -1570 -1621
		mu 0 4 864 866 837 835
		f 4 1625 -1623 -1572 1626
		mu 0 4 867 865 836 838
		f 4 1627 1628 -1574 -1625
		mu 0 4 866 868 839 837
		f 4 1629 -1627 -1576 1630
		mu 0 4 869 867 838 840
		f 4 1631 1632 -1578 -1629
		mu 0 4 868 870 841 839
		f 4 1633 -1631 -1580 1634
		mu 0 4 871 869 840 842
		f 4 1635 -1635 -1582 -1633
		mu 0 4 870 872 843 841
		f 4 1636 -1305 1637 -1299
		mu 0 4 689 694 693 690
		f 4 1638 -1388 -1637 -1385
		mu 0 4 741 743 694 689
		f 4 1639 -1479 -1639 -1476
		mu 0 4 787 789 743 741
		f 4 1640 -1537 -1640 -1533
		mu 0 4 818 820 789 787
		f 4 1641 -1614 -1641 -1587
		mu 0 4 847 860 820 818
		f 4 1642 -1302 1643 -1310
		mu 0 4 698 692 691 699
		f 4 1644 -1386 -1643 -1392
		mu 0 4 746 742 692 698
		f 4 1645 -1477 -1645 -1483
		mu 0 4 792 788 742 746
		f 4 1646 -1535 -1646 -1564
		mu 0 4 834 819 788 792
		f 4 1647 -1612 -1647 -1618
		mu 0 4 863 859 819 834
		f 4 1648 1649 -1609 1650
		mu 0 4 873 874 857 858
		f 4 1651 -1651 -1611 1652
		mu 0 4 875 873 858 856
		f 4 1653 1654 -1607 -1650
		mu 0 4 874 876 855 857
		f 4 1655 -1653 -1605 1656
		mu 0 4 877 875 856 854
		f 4 1657 1658 -1603 -1655
		mu 0 4 876 878 853 855
		f 4 1659 -1657 -1601 1660
		mu 0 4 879 877 854 852
		f 4 1661 1662 -1599 -1659
		mu 0 4 878 880 851 853
		f 4 1663 -1661 -1597 1664
		mu 0 4 881 879 852 850
		f 4 1665 1666 -1595 -1663
		mu 0 4 880 882 849 851
		f 4 1667 -1665 -1593 1668
		mu 0 4 883 881 850 848
		f 4 1669 1670 -1591 -1667
		mu 0 4 882 884 846 849
		f 4 1671 -1669 -1589 1672
		mu 0 4 885 883 848 845
		f 4 1673 1674 -1586 -1671
		mu 0 4 884 886 847 846
		f 4 1675 -1673 -1583 1676
		mu 0 4 887 885 845 844
		f 4 1677 1678 -1642 -1675
		mu 0 4 886 888 860 847
		f 4 1679 -1677 -1613 1680
		mu 0 4 889 887 844 859
		f 4 1681 1682 -1615 -1679
		mu 0 4 888 890 861 860
		f 4 1683 -1681 -1648 1684
		mu 0 4 891 889 859 863
		f 4 1685 1686 -1620 -1683
		mu 0 4 890 892 864 861
		f 4 1687 -1685 -1617 1688
		mu 0 4 893 891 863 862
		f 4 1689 1690 -1624 -1687
		mu 0 4 892 894 866 864
		f 4 1691 -1689 -1622 1692
		mu 0 4 895 893 862 865
		f 4 1693 1694 -1628 -1691
		mu 0 4 894 896 868 866
		f 4 1695 -1693 -1626 1696
		mu 0 4 897 895 865 867
		f 4 -1695 1697 1698 -1632
		mu 0 4 868 896 898 870
		f 4 -1697 -1630 1699 1700
		mu 0 4 897 867 869 899
		f 4 1701 1702 -1700 -1634
		mu 0 4 871 900 899 869
		f 4 -1702 -1636 -1699 1703
		mu 0 4 901 872 870 898
		f 4 1704 -1 1705 -856
		mu 0 4 3 902 1020 0
		f 4 -1706 -7 1706 -857
		mu 0 4 0 1020 1018 4
		f 4 1707 -8 -1705 -862
		mu 0 4 7 905 902 3
		f 4 -1707 -12 1708 -864
		mu 0 4 4 1018 1016 9
		f 4 1709 -14 -1708 -868
		mu 0 4 11 907 905 7
		f 4 -1709 -18 1710 -870
		mu 0 4 9 1016 1014 13
		f 4 1711 -20 -1710 -874
		mu 0 4 15 909 907 11
		f 4 -1711 -24 1712 -876
		mu 0 4 13 1014 1012 17
		f 4 1713 -28 -1712 -878
		mu 0 4 18 911 909 15
		f 4 -1713 -31 1714 -881
		mu 0 4 17 1012 1010 20
		f 4 1715 -32 -1714 -886
		mu 0 4 23 913 911 18
		f 4 -1715 -36 1716 -888
		mu 0 4 20 1010 1008 25
		f 4 1717 -38 -1716 -892
		mu 0 4 27 915 913 23
		f 4 -1717 -42 1718 -894
		mu 0 4 25 1008 1006 29
		f 4 1719 -44 -1718 -898
		mu 0 4 31 917 915 27
		f 4 -1719 -48 1720 -900
		mu 0 4 29 1006 1004 33
		f 4 1721 -50 -1720 -904
		mu 0 4 35 919 917 31
		f 4 -1721 -54 1722 -906
		mu 0 4 33 1004 1002 37
		f 4 1723 -56 -1722 -910
		mu 0 4 39 921 919 35
		f 4 -1723 -60 1724 -912
		mu 0 4 37 1002 1000 41
		f 4 1725 -62 -1724 -916
		mu 0 4 43 923 921 39
		f 4 -1725 -67 1726 -917
		mu 0 4 41 1000 999 44
		f 4 -1727 -426 1727 -1280
		mu 0 4 44 999 997 224
		f 4 1728 -430 -1726 -1282
		mu 0 4 227 926 923 43
		f 4 -1728 -432 1729 -1286
		mu 0 4 224 997 995 228
		f 4 1730 -436 -1729 -1288
		mu 0 4 231 928 926 227
		f 4 -1730 -438 1731 -1292
		mu 0 4 228 995 993 232
		f 4 1732 -442 -1731 -1294
		mu 0 4 235 930 928 231
		f 4 -1732 -444 1733 -1298
		mu 0 4 232 993 991 236
		f 4 1734 -448 -1733 -1300
		mu 0 4 239 932 930 235
		f 4 -1734 -450 1735 -1304
		mu 0 4 236 991 976 240
		f 4 1736 -453 1737 -1308
		mu 0 4 245 934 978 242
		f 4 1738 -458 1739 -1311
		mu 0 4 248 936 989 249
		f 4 1740 -461 -1737 -1315
		mu 0 4 251 938 934 245
		f 4 -1740 -465 1741 -1317
		mu 0 4 249 989 987 253
		f 4 1742 -467 -1741 -1321
		mu 0 4 255 940 938 251
		f 4 -1742 -471 1743 -1323
		mu 0 4 253 987 984 257
		f 4 1744 -473 -1743 -1327
		mu 0 4 259 942 940 255
		f 4 1745 -477 -1745 -1329
		mu 0 4 261 943 942 259
		f 4 -1744 -479 1746 -1333
		mu 0 4 257 984 983 262
		f 4 -1747 -482 1747 -1336
		mu 0 4 262 983 980 264
		f 4 -1748 -486 -1746 -1337
		mu 0 4 450 981 943 261
		f 4 -1738 -785 -1735 -1638
		mu 0 4 242 978 932 239
		f 4 -1736 -791 -1739 -1644
		mu 0 4 240 976 936 248
		f 4 1748 -799 1749 -1649
		mu 0 4 416 947 1048 417
		f 4 1750 -801 -1749 -1652
		mu 0 4 418 949 947 416
		f 4 -1750 -803 1751 -1654
		mu 0 4 417 1048 1046 419
		f 4 1752 -805 -1751 -1656
		mu 0 4 420 951 949 418
		f 4 -1752 -807 1753 -1658
		mu 0 4 419 1046 1044 421
		f 4 1754 -809 -1753 -1660
		mu 0 4 422 953 951 420
		f 4 -1754 -811 1755 -1662
		mu 0 4 421 1044 1042 423
		f 4 1756 -813 -1755 -1664
		mu 0 4 424 955 953 422
		f 4 -1756 -815 1757 -1666
		mu 0 4 423 1042 1040 425
		f 4 1758 -817 -1757 -1668
		mu 0 4 426 957 955 424
		f 4 -1758 -819 1759 -1670
		mu 0 4 425 1040 1038 427
		f 4 1760 -821 -1759 -1672
		mu 0 4 428 959 957 426
		f 4 -1760 -823 1761 -1674
		mu 0 4 427 1038 1036 429
		f 4 1762 -825 -1761 -1676
		mu 0 4 430 961 959 428
		f 4 -1762 -827 1763 -1678
		mu 0 4 429 1036 1034 431
		f 4 1764 -829 -1763 -1680
		mu 0 4 432 963 961 430
		f 4 -1764 -831 1765 -1682
		mu 0 4 431 1034 1032 433
		f 4 1766 -833 -1765 -1684
		mu 0 4 434 965 963 432
		f 4 -1766 -835 1767 -1686
		mu 0 4 433 1032 1030 435
		f 4 1768 -837 -1767 -1688
		mu 0 4 436 967 965 434
		f 4 -1768 -839 1769 -1690
		mu 0 4 435 1030 1028 437
		f 4 1770 -841 -1769 -1692
		mu 0 4 438 969 967 436
		f 4 -1770 -843 1771 -1694
		mu 0 4 437 1028 1026 439
		f 4 1772 -845 -1771 -1696
		mu 0 4 440 971 969 438
		f 4 -1772 -847 1773 -1698
		mu 0 4 439 1026 1021 441
		f 4 1774 -848 -1773 -1701
		mu 0 4 442 973 971 440
		f 4 1775 -850 -1775 -1703
		mu 0 4 444 974 973 442
		f 4 -1774 -852 -1776 -1704
		mu 0 4 441 1021 975 443;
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
createNode skinCluster -n "DETALES_Sharfik_face_DETALES_skinCluster";
	rename -uid "11DB2876-4A6C-4C36-253A-FA8063D3531B";
	setAttr -s 888 ".wl";
	setAttr ".wl[0:339].w"
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		2 1 0.011675516764322918 2 0.98832448323567712
		2 1 0.0062106748421986904 2 0.99378932515780138
		2 1 0.0055668354034423828 2 0.99443316459655762
		2 1 0.029896162683144212 2 0.97010383731685579
		2 1 0.051220575968424477 2 0.94877942403157556
		2 1 0.031293136378129326 2 0.96870686362187075
		2 1 0.03504645824432373 2 0.96495354175567627
		2 1 0.092846564075443894 2 0.90715343592455611
		2 1 0.14554937680562335 2 0.8544506231943767
		2 1 0.090013942370812089 2 0.90998605762918805
		2 1 0.092197836376726627 2 0.90780216362327337
		2 1 0.18929187023604754 2 0.81070812976395246
		2 1 0.12663422138513389 2 0.8733657786148662
		2 1 0.24312114761769577 2 0.75687885238230423
		2 1 0.27207921894451143 2 0.72792078105548863
		2 1 0.15915359827748188 2 0.84084640172251812
		2 1 0.15686237812042236 2 0.84313762187957764
		2 1 0.32967472573121387 2 0.67032527426878619
		2 1 0.35817469365520083 2 0.64182530634479917
		2 1 0.19767769152940673 2 0.80232230847059327
		2 1 0.191592405239741 2 0.80840759476025903
		2 1 0.38344370822111767 2 0.61655629177888238
		2 1 0.40194855324830314 2 0.59805144675169686
		2 1 0.22687308686107599 2 0.77312691313892401
		2 1 0.21172059327363968 2 0.78827940672636043
		2 1 0.41419203796734411 2 0.58580796203265595
		2 1 0.42475558080337805 2 0.57524441919662195
		2 1 0.24324402548910484 2 0.75675597451089516
		2 1 0.2220545926441749 2 0.77794540735582518
		2 1 0.4300851363999148 2 0.56991486360008525
		2 1 0.43554159894667066 2 0.56445840105332934
		2 1 0.25157642492702692 2 0.74842357507297308
		2 1 0.22733627554650107 2 0.77266372445349907
		2 1 0.43942058422059438 2 0.56057941577940562
		2 1 0.44169997541227585 2 0.55830002458772421
		2 1 0.25526757556806068 2 0.74473242443193932
		2 1 0.4439292469177199 2 0.55607075308228016
		2 1 0.25642072061937465 2 0.7435792793806254
		2 1 0.23764504383628568 2 0.7623549561637144
		2 1 0.4483153763867449 2 0.5516846236132551
		2 1 0.44736165231417646 2 0.55263834768582365
		2 1 0.26077403916435926 2 0.73922596083564085
		2 1 0.253966168002421 2 0.746033831997579
		2 1 0.45547370372082696 2 0.54452629627917304
		2 1 0.26889779205481878 2 0.73110220794518133
		2 1 0.45705551100424058 2 0.54294448899575953
		2 1 0.054060963194343815 2 0.94593903680565627
		2 1 0.074038255773052508 2 0.92596174422694744
		2 1 0.063514133294423417 2 0.93648586670557665
		2 1 0.087324294765664945 2 0.91267570523433506
		2 1 0.080280763407548264 2 0.91971923659245181
		2 1 0.1023283794755514 2 0.8976716205244486
		2 1 0.090640443066755935 2 0.90935955693324422
		2 1 0.11107248125816938 2 0.88892751874183062
		2 1 0.096333868646373361 2 0.90366613135362672
		2 1 0.11574946105335382 2 0.88425053894664618
		2 1 0.099767428589984775 2 0.90023257141001523
		2 1 0.11730379799683743 2 0.88269620200316257
		2 1 0.11836277902006336 2 0.88163722097993669
		2 1 0.10675458747330899 2 0.8932454125266911
		2 1 0.12159168337053386 2 0.87840831662946628
		2 1 0.11698766769336072 2 0.88301233230663945
		2 1 0.12686928577967832 2 0.87313071422032174
		2 1 0.019829680516293025 2 0.98017031948370703
		2 1 0.014477486764748436 2 0.98552251323525164
		2 1 0.005309473614195437 2 0.99469052638580457
		2 1 0.0038759301927835921 2 0.99612406980721646
		2 1 0.0014211482512205098 2 0.99857885174877947
		2 1 0.0010373083578217601 2 0.99896269164217832
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		2 1 0.28004364436856122 2 0.71995635563143878
		2 1 0.15210416202990018 2 0.84789583797009982
		2 1 0.1670032289500038 2 0.83299677104999625
		2 1 0.26980710891075432 2 0.73019289108924568
		2 1 0.32646841264886461 2 0.67353158735113539
		2 1 0.17599449836461645 2 0.82400550163538355
		2 1 0.24016596427342543 2 0.7598340357265746
		2 1 0.36091978703431477 2 0.63908021296568529
		2 1 0.28315073685394054 2 0.71684926314605946
		2 1 0.13656676018598546 2 0.86343323981401454
		2 1 0.263576281092052 2 0.736423718907948
		2 1 0.39264998536964413 2 0.60735001463035598
		1 2 1
		1 2 1
		2 1 0.19330211209792952 2 0.80669788790207053
		2 1 0.3250124836755276 2 0.67498751632447251
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		2 1 0.38481995366616667 2 0.61518004633383327
		2 1 0.37128847737410392 2 0.62871152262589614
		2 1 0.52763804319033625 2 0.47236195680966375
		2 1 0.50226245253482671 2 0.49773754746517329
		2 1 0.58817476862191143 2 0.41182523137808857
		2 1 0.57039667694940965 2 0.42960332305059035
		2 1 0.61975360092590392 2 0.38024639907409608
		2 1 0.60916233329984004 2 0.39083766670016007
		2 1 0.63488939721812443 2 0.36511060278187557
		2 1 0.62920859401606322 2 0.37079140598393689
		2 1 0.64223546700043865 2 0.35776453299956135
		2 1 0.63957892787794879 2 0.36042107212205121
		2 1 0.64372024530354288 2 0.35627975469645712
		2 1 0.64455214257630189 2 0.35544785742369817
		2 1 0.64152193449235329 2 0.35847806550764671
		2 1 0.64385033886421295 2 0.356149661135787
		2 1 0.6372228775022819 2 0.3627771224977181
		2 1 0.46701678643660027 2 0.53298321356339973
		2 1 0.47603634828624963 2 0.52396365171375048
		2 1 0.49300722840601768 2 0.50699277159398237
		2 1 0.53520777016658461 2 0.46479222983341534
		2 1 0.41592186271170528 2 0.58407813728829472
		2 1 0.51841024188138873 2 0.48158975811861138
		2 1 0.36297572378171711 2 0.63702427621828295
		2 1 0.37255588446746479 2 0.62744411553253521
		2 1 0.35582845041304895 2 0.64417154958695111
		2 1 0.35893735104401636 2 0.64106264895598364
		2 1 0.35439554782328181 2 0.64560445217671825
		2 1 0.35541820767782517 2 0.64458179232217483
		2 1 0.35333236733062312 2 0.64666763266937699
		2 1 0.35366898618417392 2 0.64633101381582603
		2 1 0.35039062283176597 2 0.64960937716823408
		2 1 0.35049501601763244 2 0.64950498398236756
		2 1 0.34637418154296451 2 0.65362581845703549
		2 1 0.66509067850745396 2 0.33490932149254604
		2 1 0.63786117787664498 2 0.36213882212335502
		2 1 0.8022670214124048 2 0.1977329785875952
		2 1 0.75049919429794198 2 0.24950080570205807
		2 1 0.73553538682259045 2 0.26446461317740955
		2 1 0.71769078796960462 2 0.2823092120303955
		2 1 0.77058002759491373 2 0.22941997240508627
		2 1 0.76057425676929147 2 0.23942574323070862
		2 1 0.78708734570991101 2 0.21291265429008899
		2 1 0.78187092904009692 2 0.21812907095990308
		2 1 0.7942444052029094 2 0.2057555947970906
		2 1 0.79173172470268338 2 0.20826827529731659
		2 1 0.7947624248107199 2 0.20523757518928004
		2 1 0.79429107809829902 2 0.20570892190170104
		2 1 0.79025248984693819 2 0.20974751015306187
		2 1 0.79070396653540931 2 0.20929603346459069
		2 1 0.78222835369712507 2 0.21777164630287493
		2 1 0.86146133878362718 2 0.13853866121637282
		2 1 0.84226679671287608 2 0.15773320328712395
		2 1 0.88759024290098676 2 0.11240975709901324
		2 1 0.87950617465639358 2 0.12049382534360653
		2 1 0.89930613534364845 2 0.10069386465635155
		2 1 0.89563302607200612 2 0.10436697392799386
		2 1 0.90402966121460782 2 0.095970338785392156
		2 1 0.90233964566407932 2 0.09766035433592074
		2 1 0.90426349011542162 2 0.095736509884578436
		2 1 0.90371036182329567 2 0.09628963817670437
		2 1 0.90131251521655775 2 0.098687484783442345
		2 1 0.90128710231564391 2 0.098712897684356038
		2 1 0.89620699280733163 2 0.10379300719266833
		2 1 0.78744962864896095 2 0.21255037135103899
		2 1 0.79999460703602399 2 0.20000539296397601
		2 1 0.69478100671875564 2 0.30521899328124447
		2 1 0.70069587622047536 2 0.29930412377952464
		2 1 0.68618461005915177 2 0.31381538994084823
		2 1 0.68862734098496037 2 0.31137265901503963
		2 1 0.68353855326121071 2 0.31646144673878929
		2 1 0.68446872645033574 2 0.31553127354966426
		2 1 0.68175104799882913 2 0.31824895200117098
		2 1 0.68208798448197672 2 0.31791201551802323
		2 1 0.67918818953826365 2 0.32081181046173635
		2 1 0.67929852195551721 2 0.32070147804448279
		2 1 0.67621522325918637 2 0.32378477674081363
		1 1 1;
	setAttr ".wl[340:721].w"
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		2 1 0.97525298640832958 2 0.024747013591670426
		2 1 0.90779137322502468 2 0.092208626774975336
		2 1 0.9125629086727638 2 0.08743709132723626
		2 1 0.97658069538727665 2 0.023419304612723447
		2 1 0.85209266875882639 2 0.14790733124117358
		2 1 0.85526036703945008 2 0.14473963296054992
		2 1 0.99336616672530886 2 0.0066338332746911054
		2 1 0.99372882164801768 2 0.0062711783519824212
		2 1 0.99822191537105387 2 0.0017780846289461364
		2 1 0.99832121016753483 2 0.0016787898324651588
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		2 1 0.84516766336701532 2 0.15483233663298468
		2 1 0.84674662603255446 2 0.15325337396744548
		2 1 0.84241909086510747 2 0.15758090913489259
		2 1 0.84311772153027598 2 0.15688227846972402
		2 1 0.84098659858139091 2 0.1590134014186092
		2 1 0.84127022281992381 2 0.15872977718007614
		2 1 0.83978536352917965 2 0.1602146364708204
		2 1 0.83988385269312626 2 0.16011614730687374
		2 1 0.83897110987037304 2 0.16102889012962696
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 2 1
		1 2 1
		2 1 0.40550743133741074 2 0.59449256866258926
		2 1 0.72654947864847752 2 0.27345052135152248
		2 1 0.87359318859017288 2 0.12640681140982718
		1 1 1
		1 2 1
		1 2 1
		2 1 0.37448921140352931 2 0.62551078859647069
		2 1 0.7141799616928115 2 0.2858200383071885
		2 1 0.8685160009191657 2 0.13148399908083436
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		2 1 0.018909680463063221 2 0.98109031953693682
		2 1 0.011080860499835886 2 0.98891913950016419
		2 1 0.01110747130587697 2 0.98889252869412303
		2 1 0.0060954756336286664 2 0.99390452436637133
		2 1 0.064487089587297916 2 0.93551291041270213
		2 1 0.043988146950141534 2 0.95601185304985847
		2 1 0.038958632503636181 2 0.96104136749636382
		2 1 0.02682066714623943 2 0.97317933285376057
		2 1 0.15257058227386247 2 0.84742941772613756
		2 1 0.10797959421142878 2 0.89202040578857122
		2 1 0.062991088736453094 2 0.93700891126354691
		2 1 0.10084940956221544 2 0.89915059043778456
		2 1 0.24801531017386166 2 0.75198468982613842
		2 1 0.13812143316447265 2 0.86187856683552733
		2 1 0.19730189023139313 2 0.80269810976860689
		2 1 0.11077422767705675 2 0.88922577232294331
		2 1 0.32920987628358489 2 0.67079012371641511
		2 1 0.1773576603939091 2 0.82264233960609101
		2 1 0.28731184261255294 2 0.71268815738744706
		2 1 0.15602013930958947 2 0.84397986069041053
		2 1 0.38316532970395661 2 0.61683467029604344
		2 1 0.21301218753077933 2 0.78698781246922078
		2 1 0.35945404687896598 2 0.64054595312103402
		2 1 0.19968413809617402 2 0.80031586190382598
		2 1 0.41407050064044409 2 0.58592949935955596
		2 1 0.23490363540197262 2 0.76509636459802755
		2 1 0.40253652554100938 2 0.59746347445899062
		2 1 0.22775902733975784 2 0.77224097266024216
		2 1 0.43014666966030995 2 0.56985333033968999
		2 1 0.2458102006092506 2 0.75418979939074937
		2 1 0.425101987572166 2 0.574898012427834
		2 1 0.24238511206779112 2 0.75761488793220888
		2 1 0.43750718990925169 2 0.56249281009074836
		2 1 0.24964111807730216 2 0.75035888192269784
		2 1 0.43547027431684027 2 0.56452972568315984
		2 1 0.24813395436115013 2 0.75186604563884996
		2 1 0.44337408423326929 2 0.55662591576673082
		2 1 0.25446596394604948 2 0.74553403605395063
		2 1 0.4441507073262021 2 0.55584929267379801
		2 1 0.25508215723724126 2 0.74491784276275874
		2 1 0.26408781350021682 2 0.73591218649978318
		2 1 0.45524277582147055 2 0.54475722417852956
		2 1 0.26427313120508744 2 0.73572686879491256
		2 1 0.45554961895748181 2 0.54445038104251831
		2 1 0.45364990963493756 2 0.54635009036506255
		2 1 0.27377643544814401 2 0.72622356455185599
		2 1 0.062771378691049554 2 0.93722862130895046
		2 1 0.050947476268750388 2 0.94905252373124971
		2 1 0.077319036527048482 2 0.92268096347295159
		2 1 0.068328056761558287 2 0.93167194323844171
		2 1 0.095212118640882665 2 0.90478788135911747
		2 1 0.089110358943763401 2 0.9108896410562366
		2 1 0.1066018907125669 2 0.89339810928743313
		2 1 0.10305838933913414 2 0.89694161066086586
		2 1 0.11194057743061783 2 0.8880594225693822
		2 1 0.11010502543980905 2 0.88989497456019095
		2 1 0.11417400464569082 2 0.88582599535430928
		2 1 0.11330347209902801 2 0.88669652790097198
		2 1 0.11748064862721164 2 0.88251935137278836
		2 1 0.11786364173390543 2 0.8821363582660946
		2 1 0.12366583739494066 2 0.87633416260505936
		2 1 0.12380791509783176 2 0.87619208490216827
		2 1 0.13031254698522909 2 0.86968745301477091
		2 1 0.013643241321936589 2 0.98635675867806338
		2 1 0.016809752579804799 2 0.98319024742019523
		2 1 0.003652520993020476 2 0.99634747900697951
		2 1 0.0045002803923715065 2 0.99549971960762851
		1 2 1
		2 1 0.0012044040690939587 2 0.99879559593090605
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		2 1 0.11184347045877985 2 0.88815652954122015
		2 1 0.17182175867679916 2 0.82817824132320084
		2 1 0.26284591107772337 2 0.73715408892227674
		2 1 0.18829310885666928 2 0.81170689114333072
		2 1 0.13884258370052294 2 0.86115741629947706
		2 1 0.20250268667479077 2 0.79749731332520923
		2 1 0.34829536992083382 2 0.65170463007916624
		2 1 0.25541068036845144 2 0.74458931963154862
		2 1 0.1051968494215032 2 0.8948031505784968
		2 1 0.15266148789741152 2 0.84733851210258848
		2 1 0.38125515492428502 2 0.61874484507571492
		2 1 0.27126406838823414 2 0.72873593161176597
		1 2 1
		1 2 1
		2 1 0.31909765237930027 2 0.68090234762069979
		2 1 0.19591595821636598 2 0.80408404178363402
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		2 1 0.29033300102823589 2 0.70966699897176411
		2 1 0.37168047995132003 2 0.62831952004867997
		2 1 0.42992468360467129 2 0.57007531639532871
		2 1 0.50102402999228468 2 0.49897597000771537
		2 1 0.52971849163391571 2 0.47028150836608429
		2 1 0.56988395971177397 2 0.43011604028822609
		2 1 0.58900179449178602 2 0.41099820550821398
		2 1 0.60896052925317912 2 0.39103947074682099
		2 1 0.62018235390350096 2 0.37981764609649898
		2 1 0.62924102610891097 2 0.37075897389108908
		2 1 0.63537038140819924 2 0.36462961859180076
		1 1 0.6392069101225254;
	setAttr ".wl[721:887].w"
		1 2 0.36079308987747466
		2 1 0.64214906466541422 2 0.35785093533458578
		2 1 0.64368746455922798 2 0.35631253544077202
		2 1 0.64299832963604997 2 0.35700167036395014
		2 1 0.64356919239506105 2 0.35643080760493895
		2 1 0.63667387765216488 2 0.36332612234783523
		2 1 0.36203008281247401 2 0.63796991718752594
		2 1 0.4745788999086612 2 0.5254211000913388
		2 1 0.41431526400177554 2 0.58568473599822446
		2 1 0.54283293370548014 2 0.45716706629451986
		2 1 0.47705286024490107 2 0.52294713975509888
		2 1 0.56752372090002678 2 0.43247627909997322
		2 1 0.49385616193581522 2 0.50614383806418473
		2 1 0.5180864552532638 2 0.4819135447467362
		2 1 0.50484341473959726 2 0.49515658526040274
		2 1 0.49956615931843973 2 0.50043384068156027
		2 1 0.49835558031356375 2 0.50164441968643625
		2 1 0.5012966595878523 2 0.4987033404121477
		2 1 0.49988459978668548 2 0.50011540021331458
		2 1 0.50034701797906656 2 0.49965298202093344
		2 1 0.49996970454905987 2 0.50003029545094013
		2 1 0.50009275737841208 2 0.49990724262158792
		2 1 0.49999356550877344 2 0.5000064344912265
		2 1 0.50002432871611147 2 0.49997567128388853
		2 1 0.50000447355622124 2 0.49999552644377876
		2 1 0.54079649627388982 2 0.45920350372611018
		2 1 0.63550824936075589 2 0.36449175063924411
		2 1 0.66542696510440646 2 0.33457303489559354
		2 1 0.74802863229076577 2 0.25197136770923428
		2 1 0.66775017383272739 2 0.33224982616727261
		2 1 0.71677543534975618 2 0.28322456465024382
		2 1 0.73657225667352355 2 0.26342774332647645
		2 1 0.76023210647233386 2 0.23976789352766625
		2 1 0.77104467556222211 2 0.22895532443777789
		2 1 0.78181433229549135 2 0.21818566770450867
		2 1 0.78706396176689997 2 0.21293603823310001
		2 1 0.79172329082600923 2 0.20827670917399077
		2 1 0.79228337131623694 2 0.207716628683763
		2 1 0.79420757524638053 2 0.20579242475361947
		2 1 0.78993812422060861 2 0.21006187577939145
		2 1 0.79065558381587542 2 0.20934441618412455
		2 1 0.78199428921026193 2 0.21800571078973802
		2 1 0.80428299465547037 2 0.19571700534452963
		2 1 0.84136947914350213 2 0.15863052085649781
		2 1 0.86226713304970248 2 0.13773286695029746
		2 1 0.8791802893781453 2 0.12081971062185469
		2 1 0.88793956795008444 2 0.11206043204991552
		2 1 0.89554929990728427 2 0.1044507000927157
		2 1 0.89902544199005574 2 0.10097455800994426
		2 1 0.90235792693449091 2 0.097642073065509177
		2 1 0.9023253825734574 2 0.097674617426542654
		2 1 0.90373324771508023 2 0.096266752284919793
		2 1 0.90074326948661632 2 0.09925673051338374
		2 1 0.90127460067083875 2 0.098725399329161273
		2 1 0.89600303984192931 2 0.10399696015807075
		2 1 0.77973003760446447 2 0.22026996239553559
		2 1 0.81777494425833042 2 0.18222505574166964
		2 1 0.7561897863211533 2 0.2438102136788467
		2 1 0.77337242893159441 2 0.22662757106840567
		2 1 0.75765666512908258 2 0.24234333487091753
		2 1 0.75018695783606637 2 0.2498130421639336
		2 1 0.75118308111769583 2 0.24881691888230414
		2 1 0.7524241701824399 2 0.24757582981756027
		2 1 0.75001637566586188 2 0.24998362433413809
		2 1 0.75074898044631055 2 0.24925101955368947
		2 1 0.74999674952544981 2 0.25000325047455024
		2 1 0.7502270109147986 2 0.2497729890852014
		2 1 0.75000205983840407 2 0.24999794016159604
		2 1 0.7500673159875757 2 0.24993268401242436
		2 1 0.75001846234555025 2 0.2499815376544498
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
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
createNode phong -n "skeldarTexture_PlayerMale_Details";
	rename -uid "EB4940E5-4AB1-7E95-A057-9C9EEB1C19CD";
	addAttr -ci true -sn "skeldarTexture" -ln "skeldarTexture" -dt "string";
	setAttr ".dc" 1;
	setAttr ".sc" -type "float3" 0.2 0.2 0.2 ;
	setAttr ".rfl" 0;
	setAttr ".skeldarTexture" -type "string" "PlayerMale/PlayerMale_Details_Color.jpg";
createNode file -n "PlayerMale_Details_color";
	rename -uid "9BD45A34-4D06-72C3-B61C-ACB2F1DDE4D6";
	addAttr -ci true -sn "skeldarAssetImage" -ln "skeldarAssetImage" -dt "string";
	setAttr ".ftn" -type "string" "PlayerMale/PlayerMale_Details_Color.jpg";
	setAttr ".cs" -type "string" "sRGB";
	setAttr ".ifr" yes;
	setAttr ".skeldarAssetImage" -type "string" "PlayerMale/PlayerMale_Details_Color.jpg";
createNode place2dTexture -n "PlayerMale_Details_color_place2d";
	rename -uid "40D0A2B9-4DA3-AB6A-3D76-759C84EB40CB";
createNode shadingEngine -n "skeldarTexture_PlayerMale_DetailsSG";
	rename -uid "D77A8EFC-4773-3F59-8AA3-05883A1E605E";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo1";
	rename -uid "55C3BA60-4D34-1449-F757-C497187BCEAD";
createNode dagPose -n "bindPose1";
	rename -uid "045A22B5-495A-00F5-B5D3-EA8349D384BE";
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
connectAttr "DETALES_Sharfik_face_DETALES_skinCluster.og[0]" "DETALES_Sharfik_face_DETALESShape.i"
		;
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "skeldarTexture_PlayerMale_DetailsSG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "skeldarTexture_PlayerMale_DetailsSG.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "DETALES_Sharfik_face_DETALESShapeOrig.w" "DETALES_Sharfik_face_DETALES_skinCluster.ip[0].ig"
		;
connectAttr "DETALES_Sharfik_face_DETALESShapeOrig.o" "DETALES_Sharfik_face_DETALES_skinCluster.orggeom[0]"
		;
connectAttr "Spine4.wm" "DETALES_Sharfik_face_DETALES_skinCluster.ma[0]";
connectAttr "Neck.wm" "DETALES_Sharfik_face_DETALES_skinCluster.ma[1]";
connectAttr "Head.wm" "DETALES_Sharfik_face_DETALES_skinCluster.ma[2]";
connectAttr "Jaw.wm" "DETALES_Sharfik_face_DETALES_skinCluster.ma[3]";
connectAttr "Right_Eye.wm" "DETALES_Sharfik_face_DETALES_skinCluster.ma[4]";
connectAttr "Left_Eye.wm" "DETALES_Sharfik_face_DETALES_skinCluster.ma[5]";
connectAttr "Right_Shoulder.wm" "DETALES_Sharfik_face_DETALES_skinCluster.ma[6]"
		;
connectAttr "Left_Shoulder.wm" "DETALES_Sharfik_face_DETALES_skinCluster.ma[7]";
connectAttr "Spine4.liw" "DETALES_Sharfik_face_DETALES_skinCluster.lw[0]";
connectAttr "Neck.liw" "DETALES_Sharfik_face_DETALES_skinCluster.lw[1]";
connectAttr "Head.liw" "DETALES_Sharfik_face_DETALES_skinCluster.lw[2]";
connectAttr "Jaw.liw" "DETALES_Sharfik_face_DETALES_skinCluster.lw[3]";
connectAttr "Right_Eye.liw" "DETALES_Sharfik_face_DETALES_skinCluster.lw[4]";
connectAttr "Left_Eye.liw" "DETALES_Sharfik_face_DETALES_skinCluster.lw[5]";
connectAttr "Right_Shoulder.liw" "DETALES_Sharfik_face_DETALES_skinCluster.lw[6]"
		;
connectAttr "Left_Shoulder.liw" "DETALES_Sharfik_face_DETALES_skinCluster.lw[7]"
		;
connectAttr "Spine4.obcc" "DETALES_Sharfik_face_DETALES_skinCluster.ifcl[0]";
connectAttr "Neck.obcc" "DETALES_Sharfik_face_DETALES_skinCluster.ifcl[1]";
connectAttr "Head.obcc" "DETALES_Sharfik_face_DETALES_skinCluster.ifcl[2]";
connectAttr "Jaw.obcc" "DETALES_Sharfik_face_DETALES_skinCluster.ifcl[3]";
connectAttr "Right_Eye.obcc" "DETALES_Sharfik_face_DETALES_skinCluster.ifcl[4]";
connectAttr "Left_Eye.obcc" "DETALES_Sharfik_face_DETALES_skinCluster.ifcl[5]";
connectAttr "Right_Shoulder.obcc" "DETALES_Sharfik_face_DETALES_skinCluster.ifcl[6]"
		;
connectAttr "Left_Shoulder.obcc" "DETALES_Sharfik_face_DETALES_skinCluster.ifcl[7]"
		;
connectAttr "bindPose1.msg" "DETALES_Sharfik_face_DETALES_skinCluster.bp";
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
connectAttr "DETALES_Sharfik_face_DETALESShape.iog" "skeldarTexture_PlayerMale_DetailsSG.dsm"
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
// End of PlayerMale_FaceScarf.ma
