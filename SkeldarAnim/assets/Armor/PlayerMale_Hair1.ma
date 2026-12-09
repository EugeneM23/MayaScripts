//Maya ASCII 2027 scene
//Name: PlayerMale_Hair1.ma
//Last modified: Wed, Dec 09, 2026 02:54:21 PM
//Codeset: 1252
requires maya "2027";
currentUnit -l centimeter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2027";
fileInfo "version" "2027";
fileInfo "cutIdentifier" "202607171511-52c21617ee";
fileInfo "osv" "Windows 11 Pro v2009 (Build: 26300)";
fileInfo "UUID" "81AA7610-4A1E-2DAC-A1FE-60AFCB3979EF";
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
createNode transform -n "PlayerMale_Hair1";
	rename -uid "99D88B10-411D-5EA8-A4FF-E39824748DC3";
createNode transform -n "HAIR1_Hair1" -p "PlayerMale_Hair1";
	rename -uid "C022DC3A-47F5-3142-049D-51B831365962";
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
createNode mesh -n "HAIR1_Hair1Shape" -p "HAIR1_Hair1";
	rename -uid "CB7A2FFC-4B73-DF11-A047-DEBCCAA70CB6";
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
createNode mesh -n "HAIR1_Hair1ShapeOrig" -p "HAIR1_Hair1";
	rename -uid "41F0DED9-4689-9003-A3E3-609FA9C3A2CD";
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
	setAttr ".vt[0:165]"  0.41471669 195.64453125 9.20889568 0.95313257 198.011016846 8.013402939
		 -6.1689629e-05 197.57077026 8.047861099 -6.0585458e-05 195.58535767 9.20546722 -0.95325613 198.011016846 8.013404846
		 -0.41483787 195.64453125 9.20889568 -0.71176237 196.83207703 8.52842426 -6.0892213e-05 196.35728455 8.85886192
		 0.7116397 196.83207703 8.52842426 1.36538661 196.35972595 8.70698547 1.86504686 197.52197266 7.89951468
		 2.11640453 198.32363892 7.53781939 -1.36550891 196.35972595 8.70698643 -1.86517096 197.52197266 7.89951706
		 -2.11652923 198.32363892 7.53782225 2.66929889 196.89588928 7.85604382 3.14454103 197.75636292 7.37298632
		 -3.53939247 198.5165863 6.75858355 -3.14466667 197.75636292 7.37299013 -2.66942334 196.89588928 7.85604572
		 3.53926635 198.5165863 6.75857973 4.37706947 197.21220398 7.15875244 4.48771811 197.74084473 6.78732014
		 -4.66555309 198.3414917 6.11525393 -4.48784304 197.74084473 6.78732347 -4.37719393 197.21220398 7.15875578
		 4.66542816 198.3414917 6.11525059 5.35711098 196.81408691 6.67252159 5.47379827 197.29234314 6.19611835
		 -5.72805214 197.86975098 5.53893614 -5.47392035 197.29234314 6.19612122 -5.35723305 196.81408691 6.67252445
		 5.72792912 197.86975098 5.53893423 6.02781868 196.17434692 6.23315954 6.15234232 196.65574646 5.64519262
		 -6.5577879 197.17523193 5.083436012 -6.15246296 196.6557312 5.64519358 -6.027940273 196.17434692 6.23316145
		 6.55766678 197.17523193 5.083435535 6.52449179 195.54429626 5.89015865 6.69582176 195.9599762 5.24335861
		 -7.16371393 196.34709167 4.70126009 -6.69594145 195.9599762 5.24335957 -6.52461195 195.54429626 5.89015913
		 7.16359568 196.34709167 4.70126009 6.95002604 194.51322937 5.45855474 7.087200642 194.88978577 4.78792048
		 -7.50992775 195.38058472 4.36658764 -7.087317467 194.88978577 4.78792095 -6.95014477 194.51322937 5.45855522
		 7.5098114 195.38058472 4.36658764 7.092672348 193.58988953 5.13576126 7.24573278 193.99578857 4.44343519
		 -7.68338156 194.45092773 4.039687634 -7.24585056 193.99578857 4.44343519 -7.09279108 193.58988953 5.13576126
		 7.68326569 194.45092773 4.039688587 7.20562506 192.76124573 4.84194231 7.29376984 193.10369873 4.15778732
		 -7.76814938 193.45672607 3.72812438 -7.29388714 193.10369873 4.15778732 -7.20574331 192.76124573 4.84194231
		 7.76803398 193.45672607 3.7281251 7.21254301 191.87237549 4.49253035 7.34518957 192.21958923 3.82402587
		 -7.84096766 192.5642395 3.37953186 -7.34530544 192.21958923 3.82402611 -7.21265841 191.87237549 4.49253035
		 7.84085369 192.5642395 3.37953258 7.38131952 190.93814087 4.0057873726 7.51046085 191.38809204 3.45351434
		 -7.87704277 191.73812866 3.0092089176 -7.51057625 191.38809204 3.45351481 -7.38143492 190.93814087 4.0057878494
		 7.87692881 191.73812866 3.0092093945 7.4590416 190.25309753 3.48566961 7.63568878 190.67308044 3.011994362
		 -7.92015982 190.98413086 2.63053799 -7.6358037 190.67308044 3.0119946 -7.45915842 190.25309753 3.48566985
		 7.92004585 190.98413086 2.63053823 7.58849621 190.10890198 2.39659214 7.93641996 190.32685852 2.16330075
		 -7.9365344 190.32685852 2.16330051 -7.58861113 190.10890198 2.39659262 7.5181942 189.73773193 2.71394348
		 -7.51830912 189.73773193 2.71394467 7.44413471 189.44067383 2.010617256 7.44000864 189.68302917 1.72289836
		 -7.44012356 189.68302917 1.72290003 -7.44424963 189.44067383 2.01061821 7.7357235 189.88557434 1.58848906
		 -7.73583794 189.88557434 1.58848906 1.026602864 199.035995483 6.61187363 -6.2935302e-05 198.50752258 6.85534525
		 -1.026729107 199.035995483 6.61187601 2.29927063 199.2840271 6.00039339066 -2.29939795 199.2840271 6.00039625168
		 3.5500927 199.20100403 5.41972637 -3.55022025 199.20100403 5.41973066 4.70245934 198.85011292 4.90845776
		 -4.70258617 198.85011292 4.90846157 5.76108932 198.25282288 4.52130842 -5.76121235 198.25282288 4.52131081
		 6.5905652 197.52960205 4.11540651 -6.59068537 197.52960205 4.11540794 7.22175217 196.68078613 3.76941848
		 -7.2218709 196.68078613 3.76941872 7.60140276 195.71583557 3.47873425 -7.60151958 195.71583557 3.47873473
		 7.75040293 194.73373413 3.16521573 -7.75051737 194.73373413 3.16521478 7.81568718 193.77043152 2.86110377
		 -7.81580114 193.77043152 2.8611033 7.86252785 192.87089539 2.55383277 -7.86264038 192.87089539 2.55383229
		 7.89701653 192.042434692 2.25506878 -7.89713001 192.042434692 2.25506806 7.98429012 191.30412292 1.96751201
		 -7.98440361 191.30412292 1.96751153 7.98654175 190.63369751 1.65052795 -7.98665571 190.63369751 1.65052748
		 7.85778475 190.092285156 1.39577413 -7.85789919 190.092285156 1.39577484 8.11202621 190.1620636 0.38873884
		 8.2938242 190.80735779 0.52315575 -8.29393768 190.80735779 0.52315515 -8.11214161 190.1620636 0.38873824
		 8.14345455 189.99971008 -0.030793419 8.34588718 190.67886353 -0.063617125 -8.34600163 190.67886353 -0.063617125
		 -8.14356899 189.99971008 -0.030793419 8.36384201 191.54223633 0.67318428 -8.36395645 191.54223633 0.67318308
		 8.41666698 191.49511719 -0.097660333 -8.41678047 191.49511719 -0.097661525 8.41702843 192.39027405 0.79334909
		 -8.41714191 192.39027405 0.7933479 8.42648697 193.30397034 0.92392445 -8.42659855 193.30397034 0.92392206
		 8.38276768 194.2668457 1.071449637 -8.38288116 194.2668457 1.071447253 8.29193974 195.2791748 1.2381407
		 -8.29205227 195.2791748 1.23813879 8.12491608 196.37004089 1.40199196 -8.12502956 196.37004089 1.40199077
		 7.74340582 197.47911072 1.57782459 -7.74352169 197.47911072 1.5778234 7.0924716 198.47810364 1.80430019
		 -7.092589855 198.47810364 1.80430067 6.24404383 199.37547302 2.057865858 -6.24416494 199.37547302 2.057867527
		 5.12048292 200.11834717 2.3002677 -5.12060928 200.11834717 2.30027151 3.74744868 200.50526428 2.81446052
		 -3.74757743 200.50526428 2.81446624 -2.43589473 200.59829712 3.12765837 2.43576479 200.59829712 3.1276536
		 1.043592453 200.4349823 3.64096212 -6.5374203e-05 199.88967896 3.91821647 -1.04372263 200.4349823 3.64096451
		 -7.9716835 190.22703552 0.78690583 -7.87073183 190.83551025 0.96409619 -7.8316741 191.49552917 1.16422379
		 -7.82511139 192.25723267 1.38070309 -7.88809729 193.11160278 1.64427257;
	setAttr ".vt[166:331]" -7.9242568 194.032180786 1.9197551 -7.8837781 195.0095214844 2.18253613
		 -7.76590443 196.042526245 2.44798088 -7.41393089 197.081771851 2.69711924 -6.81507969 197.9969635 3.019827127
		 -5.92853928 198.72583008 3.32234764 -4.98288584 199.31263733 3.84751534 -3.64681196 199.83312988 4.38228607
		 -2.35287428 199.88047791 5.025743484 -0.99743831 199.67715454 5.49789381 -6.4111679e-05 199.14753723 5.7071414
		 0.99731016 199.67715454 5.49789238 2.35274553 199.88047791 5.025739193 3.64668322 199.83312988 4.3822813
		 4.98275948 199.31263733 3.84751153 5.92841625 198.72583008 3.3223455 6.81496 197.9969635 3.019826174
		 7.41381502 197.081771851 2.69711876 7.76578999 196.042526245 2.44798088 7.88366413 195.0095214844 2.18253613
		 7.92414331 194.032180786 1.91975629 7.88798523 193.11160278 1.64427376 7.82499933 192.25723267 1.38070309
		 7.83156252 191.49552917 1.16422427 7.87061882 190.83551025 0.96409738 7.97156954 190.22703552 0.78690642
		 7.91477394 190.17623901 1.029383659 -7.91488791 190.17623901 1.029384255 8.41304588 192.3913269 -0.10692886
		 -8.41315842 192.3913269 -0.10693005 8.37266064 193.33865356 -0.072293185 -8.37277317 193.33865356 -0.072294973
		 8.27069187 194.32009888 0.01006557 -8.27080345 194.32009888 0.010063782 8.10535526 195.3419342 0.12529033
		 -8.1054678 195.3419342 0.12528855 7.86749077 196.41485596 0.27459112 -7.86760473 196.41485596 0.27459112
		 7.44828415 197.47949219 0.4419944 -7.44840145 197.47949219 0.44199499 6.8228159 198.48219299 0.61938387
		 -6.82293463 198.48219299 0.61938566 6.070555687 199.47862244 0.8028602 -6.07067728 199.47862244 0.80286199
		 5.11881685 200.45274353 0.9609139 -5.11894178 200.45274353 0.96091807 3.80239224 201.023193359 1.258268
		 -3.80252099 201.023193359 1.25827277 2.46276879 201.18104553 1.58293223 -2.46289802 201.18104553 1.582937
		 1.14479399 200.98309326 2.14338446 -1.14492369 200.98309326 2.14338684 -6.5574437e-05 200.30735779 2.68447828
		 1.17253232 201.067779541 0.61702293 -6.5118089e-05 200.59443665 1.19182718 -1.1726613 201.067779541 0.61702591
		 2.48150992 201.039108276 0.19862075 -2.48163867 201.039108276 0.19862433 8.013609886 189.38105774 -0.45475906
		 8.34687805 190.29820251 -0.70953625 -8.34699345 190.29820251 -0.70953685 -8.013724327 189.38104248 -0.45475847
		 8.61820126 191.33815002 -0.83139324 -8.6183176 191.33815002 -0.83139443 8.79638958 192.36799622 -0.96344155
		 -8.79650307 192.36799622 -0.96344274 8.77485847 193.41976929 -1.011657953 -8.77497196 193.41976929 -1.011661053
		 8.66634941 194.4634552 -0.99014264 -8.66646194 194.4634552 -0.99014503 8.44744778 195.53375244 -0.92171931
		 -8.44755936 195.53375244 -0.92172122 8.16551304 196.64295959 -0.79047656 -8.16562462 196.64295959 -0.79047775
		 7.67636681 197.7664032 -0.65782803 -7.67648125 197.7664032 -0.65782744 6.91099548 198.73791504 -0.5322696
		 -6.91111231 198.73791504 -0.532269 5.93904161 199.53474426 -0.40882653 -5.93916368 199.53474426 -0.40882355
		 4.85573769 200.2270813 -0.29131296 -4.85586262 200.2270813 -0.29130819 3.67575073 200.81640625 -0.2059686
		 -3.67587829 200.81640625 -0.20596384 7.9354372 188.68089294 -0.65472436 8.6935215 189.14570618 -1.40067053
		 -8.6936388 189.14570618 -1.40067053 -7.93555212 188.68089294 -0.65472376 8.0012311935 187.41897583 -0.78152078
		 8.7809 187.59336853 -1.55497789 -8.7810173 187.59336853 -1.55497742 -8.0013465881 187.41897583 -0.78152019
		 8.13269711 186.27282715 -0.58016729 8.88854122 186.21228027 -1.32148015 -8.88865852 186.21228027 -1.32148063
		 -8.1328125 186.27282715 -0.58016789 8.040950775 184.49473572 0.026586227 8.91507339 184.32972717 -0.93015575
		 -8.9151926 184.32972717 -0.93015575 -8.041067123 184.49473572 0.026586227 7.81759644 182.55966187 0.83426178
		 8.69922829 182.26130676 -0.29832897 -8.6993475 182.26130676 -0.29832956 -7.81771517 182.55966187 0.83426178
		 8.25963402 180.10369873 0.38188851 7.3433733 180.49394226 1.37852168 -7.34349251 180.49394226 1.37852168
		 -8.25975323 180.10369873 0.38188851 8.58531094 192.23773193 -2.058552742 8.62941647 190.83154297 -1.86932528
		 -8.62953186 190.83154297 -1.86932528 -8.58542538 192.23773193 -2.058553934 8.53336716 193.34040833 -2.1448276
		 -8.53348064 193.34040833 -2.14482999 8.44180298 194.37550354 -2.15557718 -8.44191647 194.37550354 -2.15557909
		 9.22841167 187.73152161 -2.82798386 9.15218449 189.20898438 -2.85745335 -9.15230465 189.20898438 -2.85745382
		 -9.22853184 187.73152161 -2.82798338 9.11425304 190.9336853 -2.91255474 -9.11436939 190.9336853 -2.91255665
		 9.30088997 185.98602295 -2.68693209 -9.30101013 185.98602295 -2.68693161 9.29931641 183.96595764 -2.39152837
		 -9.29943466 183.96595764 -2.39152837 9.27303505 181.84672546 -1.9171263 -9.27315521 181.84672546 -1.9171263
		 8.97394371 179.67518616 -1.52318192 -8.97406292 179.67518616 -1.52318192 8.98237228 192.31282043 -3.0081329346
		 -8.98248863 192.31282043 -3.0081348419 8.82439423 193.43658447 -3.066210985 -8.82450867 193.43658447 -3.066212893
		 8.6054678 194.53796387 -3.059434175 -8.60558128 194.53796387 -3.059433222 8.27113247 195.50692749 -2.132267
		 -8.27124405 195.50691223 -2.13226771 8.012129784 196.59561157 -2.00037932396 -8.01224041 196.59559631 -2.0003786087
		 7.59320116 197.91485596 -1.90341723 -7.59331512 197.91485596 -1.90341485 6.95572042 199.011657715 -1.7506541
		 -6.9558382 199.011657715 -1.75065243 6.08104372 199.93077087 -1.57648277 -6.081163406 199.93077087 -1.57647967
		 4.98211098 200.67379761 -1.48423433 -4.98223495 200.67379761 -1.48423004 3.69380999 201.13005066 -1.31156731
		 -3.69393587 201.13005066 -1.31156397 2.38177037 201.32644653 -0.95035058 -2.38189673 201.32644653 -0.95034641
		 1.18216848 201.32228088 -0.56813258 -1.18229532 201.32228088 -0.56813079 -6.4297361e-05 200.84059143 0.065730952
		 8.32073975 195.63552856 -2.97771931 -8.32085228 195.63552856 -2.97771835 7.95862198 196.70655823 -2.88683891
		 -7.95873499 196.70655823 -2.88683844 7.42892599 197.77648926 -2.83157349 -7.42904043 197.77648926 -2.83157063
		 6.63748312 198.83259583 -2.77886581 -6.6376009 198.83259583 -2.77886152 5.77414465 199.73210144 -2.72363663
		 -5.77426481 199.73210144 -2.72363186 4.80921459 200.54548645 -2.74089289;
	setAttr ".vt[332:497]" -4.80933809 200.54548645 -2.74088812 3.55365372 201.08404541 -2.64099407
		 -3.55377865 201.08404541 -2.64099026 1.15789855 201.32487488 -2.021128178 -6.315358e-05 200.91725159 -1.56594944
		 -1.15802372 201.32487488 -2.021126986 2.33361435 201.30595398 -2.36708927 -2.33373904 201.30595398 -2.3670857
		 1.084092021 201.047805786 -3.59329605 -6.2361083e-05 200.79600525 -3.15107608 -1.084215999 201.047805786 -3.59329319
		 1.12216926 200.65354919 -5.23367262 -6.210649e-05 200.42626953 -4.91804647 -1.12229311 200.65354919 -5.23366976
		 1.10024345 200.075408936 -6.89779758 -6.2234598e-05 199.97618103 -6.71672726 -1.10036778 200.075408936 -6.89779472
		 1.15955842 199.098571777 -8.95283794 -6.2282284e-05 199.060562134 -8.92096806 -1.15968275 199.098571777 -8.95283413
		 1.24517822 197.79756165 -10.25553131 -6.242744e-05 197.82592773 -10.31646347 -1.24530327 197.79756165 -10.2555275
		 1.33076239 196.27957153 -11.29020023 -6.2771418e-05 196.26676941 -11.30957508 -1.33088744 196.27957153 -11.29019642
		 1.4897964 194.66950989 -11.93700123 -6.3092753e-05 194.60920715 -11.91930485 -1.48992169 194.66950989 -11.93699741
		 1.58127427 193.010528564 -12.33625317 -6.2983956e-05 192.93273926 -12.3124609 -1.58139908 193.010528564 -12.33624744
		 1.7590543 189.66105652 -12.66032505 -6.2527848e-05 189.63276672 -12.63624096 -1.75917745 189.66105652 -12.66032314
		 1.82260764 185.98432922 -12.30990696 -6.2265914e-05 186.012405396 -12.25235081 -1.8227303 185.98434448 -12.30990696
		 1.75276721 181.48527527 -11.48655033 -6.0665261e-05 181.48858643 -11.37829113 -1.75288796 181.48527527 -11.48655224
		 1.6558255 179.073303223 -11.011367798 -6.0138082e-05 179.067214966 -10.92233658 -1.65594566 179.073303223 -11.011369705
		 1.42309713 176.69192505 -10.044437408 -5.9883765e-05 176.65777588 -10.007183075 -1.42321682 176.69192505 -10.044437408
		 2.34855628 201.036071777 -3.86662722 -2.34867978 201.036071777 -3.86662245 2.30316639 200.67152405 -5.42041445
		 -2.30328894 200.67152405 -5.42041159 2.31586552 200.094619751 -7.0032887459 -2.31598902 200.094604492 -7.0032820702
		 2.40710497 199.057312012 -8.81562424 -2.40722871 199.057312012 -8.81561661 2.60060763 197.65505981 -9.96034431
		 -2.60073113 197.65505981 -9.96033382 2.83534837 196.17001343 -10.92323303 -2.83547163 196.17001343 -10.9232235
		 3.086399078 194.61332703 -11.5449934 -3.086521387 194.61332703 -11.54498386 3.27038527 193.029190063 -11.97907162
		 -3.27050638 193.029190063 -11.97906399 3.51011467 189.75672913 -12.31799984 -3.51023507 189.75672913 -12.31799793
		 3.61805606 186.072235107 -11.99680042 -3.61817622 186.072235107 -11.99680042 3.53277445 181.6096344 -11.25169563
		 -3.53289437 181.6096344 -11.25169563 3.39049768 179.20271301 -10.75265694 -3.39061761 179.20271301 -10.75265694
		 3.054885626 176.83345032 -9.79247665 -3.055005312 176.83345032 -9.79247665 3.49604392 200.81018066 -3.96963978
		 -3.4961679 200.81013489 -3.96963501 4.68077135 200.23422241 -4.075799942 -4.68089247 200.23422241 -4.07579422
		 3.49835014 200.44255066 -5.62955046 -3.49847293 200.4425354 -5.62954569 4.7531743 200.015441895 -5.58878374
		 -4.75329447 200.015441895 -5.58877802 3.6024437 199.92738342 -7.084118366 -3.60256505 199.92738342 -7.084110737
		 4.80218363 199.36671448 -6.7888031 -4.80230331 199.36671448 -6.78879356 3.79900956 198.84172058 -8.49663258
		 -3.79913092 198.84172058 -8.49662209 5.040447235 198.39390564 -7.88170385 -5.040565014 198.39390564 -7.88169336
		 4.088559628 197.48672485 -9.57381439 -4.088680267 197.48672485 -9.57380104 5.32868576 197.12666321 -8.80230045
		 -5.32880211 197.12666321 -8.80228901 4.35350943 195.96417236 -10.38038635 -4.35362864 195.96417236 -10.380373
		 5.69133854 195.8245697 -9.5179615 -5.69145203 195.8245697 -9.51794815 4.69037533 194.4944458 -10.92419815
		 -4.69049311 194.4944458 -10.92418861 5.97696781 194.43972778 -9.94272995 -5.97707939 194.43972778 -9.94271564
		 4.88774776 193.011505127 -11.23601818 -4.88786507 193.011505127 -11.23601055 6.28256226 193.057754517 -10.29095459
		 -6.28267384 193.057754517 -10.29094315 5.13996315 189.88446045 -11.59779453 -5.1400795 189.88446045 -11.59778881
		 6.69315434 190.063415527 -10.77479935 -6.69326735 190.063430786 -10.7747879 5.34319258 186.29718018 -11.46698856
		 -5.34330893 186.29719543 -11.46698284 6.97277021 186.5397644 -10.70399094 -6.97288513 186.5397644 -10.70398331
		 5.31514978 181.78149414 -10.81601715 -5.31526899 181.78149414 -10.81601334 7.036184311 182.026824951 -10.070098877
		 -7.036302567 182.026824951 -10.070095062 5.171 179.37649536 -10.33085251 -5.17111874 179.37649536 -10.3308506
		 6.94185591 179.6328125 -9.52203846 -6.94197273 179.6328125 -9.5220356 4.67851734 177.066070557 -9.29944801
		 -4.67863703 177.066070557 -9.29944801 6.49936485 177.44464111 -8.42848873 -6.49948311 177.44464111 -8.42848873
		 5.65959597 199.53540039 -4.14540291 -5.65971565 199.53540039 -4.14539576 6.54049444 198.67474365 -4.17664146
		 -6.54060984 198.67474365 -4.17663479 7.25456381 197.67976379 -4.25899172 -7.25467682 197.67976379 -4.25898457
		 9.55279636 187.67515564 -4.4345336 9.38394356 189.25830078 -4.51590586 -9.38406181 189.25830078 -4.51590443
		 -9.55291748 187.67514038 -4.43453217 9.18902588 190.85768127 -4.56546354 -9.18914604 190.85768127 -4.5654645
		 9.77211285 185.69471741 -4.2490921 -9.77223396 185.69471741 -4.24909115 9.8020525 183.58596802 -3.93241644
		 -9.80217075 183.58596802 -3.93241644 9.72291851 181.34095764 -3.50349164 -9.72303772 181.34095764 -3.50349164
		 9.14878273 179.16305542 -3.10186839 -9.14890194 179.16305542 -3.10186839 8.95984936 192.22717285 -4.597651
		 -8.95996761 192.22717285 -4.59765244 8.71996784 193.4046936 -4.59151554 -8.72008228 193.4046936 -4.59151554
		 8.51387024 194.46600342 -4.51644802 -8.51398373 194.46600342 -4.51644802 8.20043659 195.53773499 -4.46586037
		 -8.20054817 195.53773499 -4.46585941 7.83521128 196.49597168 -4.37237644 -7.83532286 196.49597168 -4.37237167
		 5.509624 199.47291565 -5.31921911 -5.50974226 199.47291565 -5.31921244 5.49534988 198.88064575 -6.24625301
		 6.26551199 198.46255493 -5.61103678 6.41048098 197.73847961 -6.35133553 5.84255171 198.063323975 -7.2093997
		 -5.84266615 198.063323975 -7.20938826 -6.41059542 197.73847961 -6.35132408 -6.26562643 198.46253967 -5.61102819
		 -5.49546671 198.88064575 -6.24624348 6.01459837 199.015228271 -5.18304491;
	setAttr ".vt[498:663]" -6.014714241 199.015228271 -5.18303442 7.12495041 197.12599182 -5.6752305
		 -7.12506342 197.12599182 -5.67522192 7.54129076 196.36993408 -5.58557844 -7.54140377 196.36994934 -5.58556986
		 7.88312864 195.39031982 -5.67074156 -7.88323975 195.39031982 -5.67073679 8.13906765 194.35810852 -5.89762688
		 -8.13918114 194.35810852 -5.89762211 8.41204643 193.26535034 -6.049524307 -8.41216183 193.26535034 -6.049520493
		 8.71216869 192.067840576 -6.15562057 -8.71228409 192.067840576 -6.15561581 9.030740738 190.6578064 -6.22699356
		 -9.030856133 190.6578064 -6.22699261 9.30720329 189.10261536 -6.24104881 -9.30732346 189.10261536 -6.24104691
		 9.55540085 187.37216187 -6.17387772 -9.5555191 187.37216187 -6.1738739 9.79886436 185.35093689 -5.98584747
		 -9.79898548 185.35093689 -5.98584366 9.89428806 183.14167786 -5.65311956 -9.89440823 183.14167786 -5.65311861
		 9.6969738 180.86517334 -5.22988844 -9.69709301 180.86517334 -5.22988749 8.96846008 178.68608093 -4.87059641
		 -8.96858025 178.68608093 -4.87059641 6.27323246 196.831604 -7.93412733 -6.27334595 196.831604 -7.93411684
		 6.63486576 195.57131958 -8.42377663 -6.63497829 195.57131958 -8.42376232 6.91972208 196.3618927 -7.023849964
		 -6.91983318 196.3618927 -7.023839474 7.35002851 195.23884583 -7.32719755 -7.35013819 195.23884583 -7.32718611
		 7.65989828 194.25886536 -7.41865969 -7.66000843 194.25886536 -7.41864824 6.90930176 194.27857971 -8.69318771
		 -6.90941191 194.27857971 -8.69317245 7.99037933 193.13494873 -7.57256365 -7.99048996 193.13493347 -7.57255507
		 7.2515111 193.018615723 -8.93649292 -7.25162077 193.018615723 -8.93648243 -6.51068258 191.63008118 -10.59662819
		 -5.0087814331 191.49336243 -11.45510387 -3.39420319 191.42085266 -12.22318554 -1.67306471 191.35897827 -12.5767622
		 -6.2618652e-05 191.29580688 -12.55365658 1.67294073 191.35897827 -12.57676792 3.39408231 191.42085266 -12.22319317
		 5.008664608 191.49336243 -11.4551096 6.510571 191.63008118 -10.59663963 -6.84774399 188.35087585 -10.81867599
		 -5.26664543 188.14143372 -11.6202898 -3.59153938 187.97906494 -12.2605505 -1.80096889 187.88591003 -12.58002186
		 -6.2537671e-05 187.87168884 -12.53532505 1.8008455 187.88591003 -12.58002186 3.5914185 187.97906494 -12.2605505
		 5.26652861 188.14143372 -11.62029362 6.8476305 188.35087585 -10.81868362 8.26061058 191.88172913 -7.72144842
		 -8.26072311 191.88172913 -7.7214427 7.5118351 191.71069336 -9.19666958 -7.51194477 191.7106781 -9.19665623
		 8.54938698 190.43888855 -7.86360884 -8.54950142 190.43887329 -7.86360312 7.79091263 190.23617554 -9.41987801
		 -7.79102373 190.23617554 -9.41986847 8.87351036 188.84393311 -7.95254183 -8.87362671 188.84393311 -7.95253611
		 8.065439224 188.58853149 -9.52663708 -8.065552711 188.58853149 -9.52662849 9.16745186 187.09854126 -7.9193368
		 -9.16756725 187.098556519 -7.91933107 8.28117561 186.80047607 -9.477355 -8.28129101 186.80047607 -9.47734547
		 -7.040185452 184.36557007 -10.44747543 -5.36222076 184.13258362 -11.17246246 -3.59697652 183.92424011 -11.61981869
		 -1.8044759 183.80693054 -11.90788937 -6.145217e-05 183.79772949 -11.81341267 1.80435371 183.80693054 -11.90788937
		 3.59685612 183.92424011 -11.61981869 5.36210203 184.13258362 -11.17246437 7.04006815 184.36557007 -10.44748116
		 9.34503651 184.99751282 -7.71184778 -9.34515381 184.99751282 -7.71184111 8.43854809 184.67453003 -9.26351738
		 -8.43866444 184.67453003 -9.26351166 9.32508278 182.76225281 -7.29467916 -9.32520103 182.76225281 -7.29467535
		 8.41247559 182.35899353 -8.82556152 -8.41259384 182.35899353 -8.82555866 9.25538254 180.40333557 -6.80295181
		 -9.25550175 180.40333557 -6.80295086 8.35019493 179.98490906 -8.28625202 -8.35031414 179.98490906 -8.28624916
		 8.58447933 178.25686646 -6.11800575 -8.58459663 178.25686646 -6.11800385 7.793293 177.90898132 -7.27352762
		 -7.79341221 177.90898132 -7.27352667 -6.0671606e-05 195.49853516 9.010304451 0.3920846 195.52276611 8.99092388
		 -0.39220592 195.52276611 8.99092388 -6.0738545e-05 195.69476318 8.93527889 0.38885149 195.68365479 8.89337349
		 -0.38897303 195.68365479 8.89337349 1.29671049 196.12393188 8.52282715 -1.29683256 196.12393188 8.5228281
		 1.18897128 196.22862244 8.47453022 -1.18909395 196.22862244 8.47453213 2.56275821 196.60939026 7.76931763
		 -2.56288242 196.60939026 7.76932096 2.49735141 196.81611633 7.66358852 -2.49747586 196.81611633 7.66359138
		 4.001721859 196.61982727 7.037065506 -4.0018472672 196.61982727 7.03706789 3.9120748 196.85673523 6.82399797
		 -3.91220045 196.85673523 6.82400131 5.0042433739 196.26022339 6.53053284 -5.0043678284 196.26022339 6.53053474
		 4.95060062 196.61270142 6.22968054 -4.9507246 196.61270142 6.22968245 -6.1096915e-05 196.38098145 8.56777668
		 5.69452238 195.7479248 6.12363482 -5.6946454 195.7479248 6.1236372 6.12816477 195.18447876 5.80935526
		 -6.12828445 195.18447876 5.80935669 6.56461668 194.27107239 5.41525698 -6.56473637 194.27107239 5.41525793
		 6.76599884 193.44143677 5.12484646 -6.76611757 193.44143677 5.12484741 6.78826857 192.65020752 4.87544394
		 -6.78838634 192.65020752 4.87544441 6.79228783 191.76759338 4.52841234 -6.79240417 191.76759338 4.5284133
		 6.85040617 190.73649597 3.98999429 -6.85052252 190.73649597 3.98999524 6.88315725 190.09274292 3.43941307
		 -6.88327265 190.09274292 3.43941426 6.92097855 189.58934021 2.77128649 -6.92109251 189.58934021 2.77128768
		 7.15256691 189.40214539 2.070328951 -7.15268135 189.40214539 2.070330143 7.19652176 189.76467896 1.68096042
		 -7.19663477 189.76469421 1.68096089 7.18974876 189.88923645 1.41564107 -7.1898613 189.88923645 1.41564226
		 7.23823023 189.88873291 1.14906681 -7.23834419 189.88873291 1.14906681 7.29606104 189.8387146 0.87744653
		 -7.29617453 189.8387146 0.87744713 7.33909225 189.77908325 0.58930743 -7.33920622 189.77908325 0.58930862
		 7.36210489 189.63801575 0.28887895 -7.36221838 189.63803101 0.28887895 7.38645887 189.42675781 0.036067527
		 -7.38657141 189.42675781 0.036068719 7.37281418 189.07333374 -0.26559648 -7.37292767 189.07333374 -0.26559588
		 7.38323545 188.64273071 -0.49269566 -7.38334799 188.64273071 -0.49269566 7.40193462 187.48733521 -0.72356838
		 -7.40204859 187.48733521 -0.72356838 7.3392725 186.39590454 -0.58706772;
	setAttr ".vt[664:829]" -7.33938646 186.39590454 -0.58706713 7.14402771 184.6643219 -0.036361076
		 -7.14414454 184.6643219 -0.03636048 6.79780769 182.71290588 0.66071922 -6.79792547 182.71290588 0.66071981
		 5.84046555 180.24821472 0.94188392 -5.84058571 180.24821472 0.94188392 -6.2127525e-05 197.49995422 7.63821411
		 1.19575107 197.51135254 7.44689751 -1.19587612 197.51135254 7.44689894 2.48905444 197.58592224 6.83921194
		 -2.4891808 197.58592224 6.83921432 -6.3853819e-05 198.59388733 6.1564784 1.28085506 198.5255127 6.042768002
		 -1.28098333 198.5255127 6.042770863 2.57340717 198.40112305 5.67989159 -2.57353568 198.40112305 5.67989492
		 3.80594254 197.50048828 6.19228315 -3.80606914 197.50048828 6.19228697 3.84352851 198.18438721 5.22355652
		 -3.8436563 198.18438721 5.22356129 4.95179749 197.19868469 5.61062479 -4.95192242 197.19868469 5.61062813
		 4.99690199 197.80047607 4.75136471 -4.99702787 197.80047607 4.75136852 5.73599768 196.12712097 5.71891785
		 -5.73612022 196.12712097 5.71891975 5.83010578 196.64337158 5.094685078 -5.83022881 196.64337158 5.094686985
		 5.92293262 197.15518188 4.30810833 -5.92305374 197.15518188 4.30811071 6.18923092 195.51152039 5.42886591
		 -6.18935108 195.51152039 5.42886734 6.62448406 194.52967834 5.023065567 -6.62460327 194.52967834 5.023066044
		 6.83166122 193.69042969 4.68040419 -6.83177948 193.69042969 4.68040466 6.89680099 192.86070251 4.40926266
		 -6.89691925 192.86070251 4.40926313 6.8962841 192.025894165 4.069828033 -6.89639997 192.025894165 4.06982851
		 6.88161659 191.12380981 3.57504153 -6.88173199 191.12380981 3.57504201 6.89194059 190.54981995 3.1476872
		 -6.89205503 190.54981995 3.14768767 6.95361996 190.12683105 2.57523274 -6.95373487 190.12683105 2.57523322
		 7.026231766 189.99060059 2.17326283 -7.026344776 189.99060059 2.17326355 7.10707998 190.13612366 1.78640234
		 -7.10719252 190.13612366 1.78640282 7.15763569 190.31977844 1.42297053 -7.15774965 190.31977844 1.42297125
		 7.18270159 190.35731506 1.10326362 -7.18281317 190.35733032 1.10326421 7.20832682 190.32550049 0.75853223
		 -7.20843887 190.32550049 0.75853282 7.24056101 190.27709961 0.35989258 -7.24067259 190.27709961 0.35989377
		 7.2687211 190.14353943 -0.075381294 -7.26883364 190.14353943 -0.075381294 7.28902054 189.90238953 -0.55100632
		 -7.28913355 189.90238953 -0.55100632 7.29916382 189.50193787 -0.9306941 -7.2992754 189.50193787 -0.93069339
		 7.29799271 188.94862366 -1.22523105 -7.29810381 188.9486084 -1.22523105 7.30054998 187.70602417 -1.35795987
		 -7.30066347 187.70602417 -1.35795939 7.26282215 186.34187317 -1.28953564 -7.26293516 186.34187317 -1.28953493
		 7.069272041 184.56660461 -0.88272119 -7.069387436 184.56660461 -0.88272071 6.67722273 182.51109314 -0.36320627
		 -6.67734098 182.51109314 -0.36320567 5.80481529 180.070922852 -0.045791119 -5.8049345 180.070922852 -0.045791119
		 6.45527935 179.72187805 0.055713255 7.3322506 179.75511169 0.15141632 -7.33237076 179.75511169 0.15141632
		 -6.45539856 179.72187805 0.055713255 7.92061853 179.72198486 -0.12657154 -7.92073774 179.72198486 -0.12657213
		 5.77573299 179.62583923 -0.24274464 -5.7758522 179.62583923 -0.24274464 8.2100811 179.37001038 -1.49912596
		 -8.21020031 179.37001038 -1.49912596 8.19887733 178.89317322 -2.92856789 -8.19899654 178.89317322 -2.92856789
		 7.28361893 179.30819702 -1.46380186 -7.28373718 179.30819702 -1.46380234 7.2852602 178.8478241 -2.88571787
		 -7.28537893 178.8478241 -2.88571739 6.46598434 179.26295471 -1.44416142 -6.46610355 179.26295471 -1.44416142
		 6.37089109 178.78277588 -2.90159512 -6.3710103 178.78277588 -2.90159512 5.77147007 179.18424988 -1.46242666
		 -5.77158928 179.18424988 -1.46242666 5.55889034 178.7048645 -2.89874744 -5.55900955 178.7048645 -2.89874649
		 5.89770699 179.72723389 -1.68347549 -5.89782619 179.72723389 -1.68347549 5.72448683 179.44554138 -3.20426202
		 -5.72460604 179.44554138 -3.20426297 6.72559214 182.088302612 -2.39223051 -6.72571087 182.088302612 -2.39223051
		 6.64313793 181.68106079 -3.91955853 -6.64325571 181.68106079 -3.91955948 8.045483589 178.46882629 -4.54105759
		 -8.045602798 178.46882629 -4.54105759 7.53444338 178.067382813 -5.8200345 -7.53456259 178.067382813 -5.8200326
		 7.086909771 178.47370911 -4.35523319 -7.08702898 178.47370911 -4.35523319 6.048757553 178.47599792 -4.079899788
		 -6.048877716 178.47599792 -4.079899788 5.14963579 178.42973328 -3.8324976 -5.149755 178.42973328 -3.8324976
		 5.33861351 179.19430542 -4.13136244 -5.33873367 179.19430542 -4.13136244 6.38083029 181.34365845 -5.1528306
		 -6.38094807 181.34365845 -5.1528306 6.65891218 178.17073059 -5.38568354 -6.65903139 178.17073059 -5.38568354
		 5.60510445 178.25627136 -4.85652113 -5.6052227 178.25627136 -4.85652113 4.71290636 178.23480225 -4.38053894
		 -4.71302605 178.23480225 -4.38053894 6.87174034 177.74914551 -6.69787598 -6.8718605 177.74914551 -6.69787502
		 5.82022572 177.38613892 -7.65291643 -5.82034492 177.38613892 -7.65291643 4.24837399 177.069824219 -8.43061924
		 -4.24849367 177.069824219 -8.43061924 2.79438281 176.89738464 -8.83526802 -2.7945025 176.89738464 -8.83526802
		 1.23845947 176.8034668 -9.068634033 -1.23857939 176.8034668 -9.068634987 -5.9880855e-05 176.79478455 -9.12988377
		 6.05303669 177.89526367 -6.13803387 -6.053155899 177.89526367 -6.13803291 5.13021898 178.040176392 -5.42279577
		 -5.13033772 178.040176392 -5.42279577 4.25901794 178.048416138 -4.81500196 -4.25913763 178.048416138 -4.81500196
		 5.040894985 177.59313965 -6.84428787 -5.041013718 177.59313965 -6.84428787 4.35750771 177.76394653 -6.043662071
		 -4.35762739 177.76394653 -6.043662071 3.62140727 177.84773254 -5.21732664 -3.62152743 177.84773254 -5.21732664
		 3.82704568 177.32875061 -7.44950438 -3.82716608 177.32875061 -7.44950438 2.54803371 177.17021179 -7.85828924
		 -2.54815364 177.17021179 -7.85828924 1.1930443 177.094009399 -8.13751507 -1.19316411 177.094009399 -8.13751507
		 -5.988151e-05 177.07081604 -8.25594044 3.46211243 177.53277588 -6.59596062 -3.46223259 177.53277588 -6.59596062
		 2.37497234 177.37612915 -7.01895237 -2.37509203 177.37612915 -7.018953323 1.13112068 177.31399536 -7.30336809
		 -1.13124049 177.31399536 -7.30336809 -5.9870086e-05 177.30836487 -7.35379171;
	setAttr ".vt[830:995]" 2.92561436 177.68029785 -5.63612032 -2.92573404 177.68029785 -5.63612032
		 1.99216235 177.51841736 -6.0551157 -1.99228179 177.51841736 -6.0551157 1.049823165 177.45466614 -6.26075172
		 -1.04994297 177.45466614 -6.26075172 -5.9849568e-05 177.42933655 -6.28741074 4.94666719 179.043579102 -4.71883106
		 -4.94678688 179.043579102 -4.71883106 4.44989157 178.84579468 -5.18582296 -4.45001125 178.84579468 -5.18582296
		 3.72070146 178.62817383 -5.67475939 -3.72082162 178.62817383 -5.67475939 2.98675728 178.50500488 -6.064448357
		 -2.98687696 178.50500488 -6.06444931 2.079946041 178.40684509 -6.411726 -2.080065727 178.40684509 -6.411726
		 1.12234616 178.32208252 -6.60031509 -1.12246609 178.32208252 -6.600317 -5.9892642e-05 178.24661255 -6.6271677
		 5.94814825 181.058517456 -6.074753761 -5.94826603 181.058517456 -6.074751854 5.31731749 180.77799988 -6.81751251
		 -5.3174367 180.77799988 -6.81751251 4.48248053 180.5715332 -7.49798155 -4.48259974 180.5715332 -7.49798155
		 3.4894712 180.45684814 -8.021224976 -3.4895916 180.45684814 -8.021224976 2.36756778 180.41903687 -8.3931942
		 -2.3676877 180.41903687 -8.39319611 1.20908046 180.37290955 -8.56805325 -1.20920098 180.37290955 -8.56805325
		 -6.0252365e-05 180.35496521 -8.61280632 -7.1715498 184.06237793 -2.7673502 7.17143583 184.06237793 -2.76734924
		 -7.3068428 185.9226532 -3.080374479 7.30672884 185.9226532 -3.080373526 -7.32377243 187.58302307 -3.10369039
		 7.32365942 187.58302307 -3.10369229 -7.31288052 189.13685608 -2.90995026 7.31276703 189.13685608 -2.90995121
		 -7.31977844 190.1348877 -2.35051799 7.31966543 190.1348877 -2.35051727 -7.31113243 190.68315125 -1.44965529
		 7.31101894 190.68315125 -1.44965601 -7.29898119 191.059997559 -0.75389105 7.29886961 191.059997559 -0.75389105
		 -7.28487921 191.27832031 -0.19957122 7.28476715 191.27832031 -0.19957122 -7.26439095 191.40447998 0.35687298
		 7.26427984 191.40447998 0.35687298 -7.24252319 191.4644165 0.83454067 7.24241209 191.4644165 0.83454007
		 -7.21405458 191.38154602 1.29860008 7.21394157 191.38154602 1.29860008 -7.1850729 191.28779602 1.62638569
		 7.18495989 191.28779602 1.62638521 -7.1272788 191.026367188 1.97475159 7.12716532 191.026367188 1.97475064
		 -7.09170723 191.14292908 2.30000114 7.091593266 191.14292908 2.30000067 -7.042337894 191.060119629 2.57767653
		 7.042223454 191.060119629 2.5776751 -7.057000637 191.47564697 2.82137227 7.056885719 191.47564697 2.82137132
		 -7.10517979 192.38299561 3.264745 7.10506487 192.38299561 3.26474428 -7.1109643 193.19607544 3.593436
		 7.11084843 193.19607544 3.59343529 -7.026843071 194.074356079 3.91762209 7.026726246 194.074356079 3.91762161
		 -6.81378794 194.97528076 4.26899195 6.8136692 194.97528076 4.26899052 -6.41937637 195.88778687 4.66840553
		 6.41925478 195.88778687 4.66840315 -6.54393148 196.30595398 3.91173887 6.54381227 196.30595398 3.91173768
		 -6.92563105 195.38511658 3.50273848 6.92551184 195.38511658 3.50273776 -7.12565279 194.44432068 3.17420459
		 7.12553596 194.44432068 3.17420435 -7.20830965 193.50505066 2.87002325 7.20819473 193.50505066 2.87002277
		 -7.19437695 192.58183289 2.67829108 7.1942625 192.58183289 2.67828989 -7.13269281 191.68379211 2.44120693
		 7.13257837 191.68379211 2.44120574 -1.37444997 199.36068726 4.3445816 -6.5357905e-05 199.40385437 4.4818511
		 1.37431884 199.36068726 4.34457827 -2.72263217 199.14672852 4.16695786 2.72250128 199.14672852 4.16695261
		 -3.9921577 198.80111694 3.93287086 3.99202919 198.80111694 3.93286538 -5.13560438 198.29533386 3.68433285
		 5.13547945 198.29533386 3.68432951 -6.058655739 197.57794189 3.3412199 6.058534622 197.57795715 3.34121704
		 -6.65296078 196.69126892 3.040437937 6.65284157 196.69126892 3.040436029 -7.0042762756 195.75016785 2.72723913
		 7.0041599274 195.75016785 2.72723746 -7.19146109 194.79730225 2.41739297 7.19134521 194.79730225 2.41739249
		 -7.26685905 193.85778809 2.090966463 7.26674461 193.85778809 2.090966225 -7.26528072 192.9446106 1.84432352
		 7.26516676 192.9446106 1.84432256 -7.23665667 192.093521118 1.56984067 7.23654366 192.093505859 1.56984067
		 -1.41506708 199.97239685 2.45881653 -6.5916698e-05 200.050003052 2.50734901 1.41493523 199.97239685 2.45881271
		 -2.79502439 199.70910645 2.4282198 2.79489255 199.70910645 2.42821431 -4.095238686 199.30700684 2.33330536
		 4.09510994 199.30700684 2.33330035 -5.28330374 198.74632263 2.14948702 5.28317881 198.74632263 2.14948368
		 -6.2274375 197.95932007 1.96707022 6.22731686 197.95932007 1.96706808 -6.80454874 197.015930176 1.86613071
		 6.80443144 197.015930176 1.86612928 -7.11412907 196.047866821 1.77847302 7.1140132 196.047866821 1.77847135
		 -7.28000212 195.057098389 1.5535953 7.27988768 195.057098389 1.55359483 -7.32714224 194.12440491 1.36213434
		 7.32702875 194.12440491 1.36213434 -7.31699944 193.1962738 1.14659858 7.31688643 193.1962738 1.14659798
		 -7.28048897 192.29672241 0.97098589 7.28037643 192.29672241 0.97098529 -7.31869125 192.37637329 0.3860459
		 7.31857872 192.37637329 0.3860459 -7.34704781 192.32829285 -0.27332127 7.34693527 192.32829285 -0.27332008
		 -7.35093069 192.061477661 -1.063576102 7.35081863 192.061477661 -1.063575506 -7.37322235 193.34889221 0.49610829
		 7.37311029 193.34889221 0.4961077 -7.41916275 193.32931519 -0.3132439 7.41905117 193.32931519 -0.3132439
		 -7.41073132 193.052368164 -1.38664532 7.41061974 193.052368164 -1.38664532 -7.41211271 194.25634766 0.51918602
		 7.41200018 194.25634766 0.51918602 -7.47333097 194.27685547 -0.46838769 7.47321987 194.27685547 -0.4683865
		 -7.44138384 194.0043182373 -1.85091102 7.44127274 194.0043182373 -1.85091031 -7.40388441 195.21943665 0.52145398
		 7.40377045 195.21943665 0.52145398 -7.4708333 195.24510193 -0.71708637 7.47072172 195.24510193 -0.71708697
		 -7.40126657 194.92266846 -2.40512228 7.40115499 194.92266846 -2.405123 -7.29364491 196.21960449 0.46709213
		 7.29353094 196.21960449 0.46709272 -7.35961437 196.19641113 -1.16062737 7.35950136 196.19641113 -1.16062796
		 -7.22118473 195.87185669 -3.075227976 7.22107267 195.87185669 -3.075229406 -6.99135923 197.23988342 0.30685392
		 6.99124336 197.23988342 0.30685273 -7.016438484 197.24331665 -1.59187198;
	setAttr ".vt[996:1148]" 7.01632309 197.24331665 -1.59187317 -6.80008698 196.92198181 -3.75410461
		 6.79997253 196.92198181 -3.75410652 -6.35625696 198.22747803 0.20045483 6.35613775 198.22747803 0.20045185
		 -6.31919289 198.2776947 -1.92697668 6.31907463 198.2776947 -1.92697859 -6.025835514 197.96739197 -4.32064342
		 6.025718212 197.96739197 -4.32064676 -5.38282537 199.059249878 0.1348837 5.3827014 199.059249878 0.13488014
		 -5.29761171 199.15040588 -2.1582768 5.29748964 199.15040588 -2.15828037 -4.95335436 198.79241943 -4.66589832
		 4.95323372 198.79241943 -4.66590071 -4.15877008 199.67878723 0.15909988 4.15864277 199.67878723 0.15909451
		 -4.055811882 199.80696106 -2.25308394 4.055686951 199.80696106 -2.25308752 -3.75199127 199.37953186 -4.84288359
		 3.7518692 199.37953186 -4.84288549 -2.82401776 200.1194458 0.15115815 2.82388711 200.1194458 0.15115279
		 -2.73721504 200.25402832 -2.35133028 2.73708916 200.25402832 -2.35133338 -2.52561045 199.76974487 -4.94173861
		 2.52548862 199.76974487 -4.94174051 -1.41760492 200.39065552 0.19836922 1.41747475 200.39065552 0.19836624
		 -1.37059474 200.52958679 -2.40532017 1.37046957 200.52958679 -2.40532207 -1.25837111 199.98065186 -5.039009571
		 1.25824964 199.98065186 -5.039010525 -6.4838692e-05 200.47137451 0.28112316 -6.243879e-05 200.62359619 -2.35469747
		 -6.0595259e-05 200.053970337 -5.049920559 -7.35136414 191.60952759 -1.99361348 7.35125351 191.60954285 -1.993613
		 -7.38244867 192.39595032 -2.7047224 7.38233519 192.39595032 -2.70472336 -7.37968493 193.30334473 -3.49999738
		 7.37957335 193.30334473 -3.49999738 -7.2831974 194.18835449 -4.3762641 7.28308535 194.18835449 -4.37626648
		 -7.0092344284 195.13050842 -5.26539469 7.0091228485 195.13050842 -5.2653966 -6.40887785 196.14483643 -6.11426449
		 6.40876627 196.14483643 -6.11426735 -5.36313915 197.1055603 -6.78104496 5.36302233 197.1055603 -6.78104591
		 -4.25632477 197.68312073 -7.19198656 4.25620604 197.68312073 -7.19198751 -3.17170191 198.12083435 -7.36653376
		 3.1715827 198.12083435 -7.36653471 -2.16343212 198.46008301 -7.35577917 2.1633122 198.46008301 -7.35577917
		 -1.07194829 198.61709595 -7.39493322 1.071828365 198.61709595 -7.39493322 -5.9968312e-05 198.66973877 -7.40467405
		 -7.3521347 190.68557739 -3.1388495 7.35202312 190.68557739 -3.1388495 -7.3546505 191.21690369 -4.028756618
		 7.35453796 191.21690369 -4.028758049 -7.30874157 191.86961365 -5.06030035 7.30862951 191.86956787 -5.060302258
		 -7.17881012 192.62133789 -6.24419689 7.17869759 192.62133789 -6.24420071 -6.72271633 193.52326965 -7.5165
		 6.72260427 193.52326965 -7.51650763 -5.68089962 194.50437927 -8.63304901 5.68078613 194.50437927 -8.63305187
		 -4.087394714 195.20069885 -9.58881187 4.087277412 195.20069885 -9.58881474 -3.35486221 196.62857056 -8.84345436
		 3.35474396 196.62857056 -8.84345531 -2.30387759 196.15615845 -9.6562891 2.30375814 196.15615845 -9.65629005
		 -1.70093322 196.20397949 -9.75345707 1.70081341 196.20397949 -9.75345516 -0.87672776 196.95489502 -9.1873703
		 0.87660778 196.95489502 -9.1873703 -6.0212464e-05 196.32176208 -9.79139423 7.34115219 189.26875305 -3.96584129
		 -7.34126568 189.26875305 -3.96584034 7.36382151 187.5803833 -4.52267694 -7.36393452 187.5803833 -4.52267456
		 7.33352709 185.6889801 -4.73297882 -7.3336401 185.6889801 -4.73297644 7.16433716 183.67678833 -4.37853479
		 -7.16445351 183.67678833 -4.37853479 7.3180275 189.62719727 -5.15442419 -7.31813955 189.62719727 -5.15442038
		 7.32430983 187.7301178 -6.040743828 -7.32442284 187.7301178 -6.040739059 7.20338202 185.5579071 -6.62609196
		 -7.20349646 185.5579071 -6.6260891 6.99924135 183.37763977 -5.88328266 -6.99935579 183.37763977 -5.88327885
		 6.62613821 183.11497498 -7.10751867 -6.62625408 183.11497498 -7.10751677 6.025513649 182.90898132 -8.14369965
		 -6.02562952 182.90898132 -8.14369774 5.16564035 182.76287842 -9.062804222 -5.16575813 182.76287842 -9.062803268
		 4.014444828 182.65623474 -9.76311016 -4.014564514 182.65623474 -9.76311016 2.69540739 182.60510254 -10.16274261
		 -2.69552803 182.60510254 -10.16274452 1.36103034 182.56851196 -10.3902359 -1.3611517 182.56851196 -10.39023399
		 -6.0948383e-05 182.53924561 -10.45854378 6.92465258 185.39526367 -7.79241037 -6.92476702 185.39526367 -7.79240656
		 6.34585571 185.29560852 -9.065863609 -6.34597206 185.29560852 -9.065858841 5.56006575 185.33294678 -10.10604477
		 -5.56018257 185.33294678 -10.10604095 4.35397196 185.28157043 -10.93241119 -4.35409164 185.28157043 -10.93241119
		 2.97282982 185.29415894 -11.37014294 -2.97295141 185.29415894 -11.37014484 1.48860323 185.21739197 -11.58629513
		 -1.48872626 185.21739197 -11.58629704 -6.2014456e-05 185.18495178 -11.65310764 7.17944765 187.84407043 -7.40013266
		 -7.17955923 187.84407043 -7.40012789 6.8003993 188.050201416 -8.86071301 -6.80050993 188.050186157 -8.86070633
		 5.97720718 188.32707214 -10.28085709 -5.97732115 188.32707214 -10.28085327 4.74319553 188.42036438 -11.31005383
		 -4.74331284 188.42036438 -11.31005192 3.39776087 188.46966553 -11.89687061 -3.39788175 188.46966553 -11.89687061
		 1.70687783 188.40765381 -12.23966503 -1.70700121 188.40765381 -12.23966503 -6.2491759e-05 188.35099792 -12.33479404
		 7.23579407 190.058578491 -6.41883659 -7.23590517 190.058578491 -6.41882992 7.0033230782 190.56730652 -7.87958765
		 -7.0034346581 190.56730652 -7.87958193 6.34334946 191.13798523 -9.33820534 -6.34346056 191.13798523 -9.33819962
		 5.043050766 191.60964966 -10.60017586 -5.043165207 191.60964966 -10.60017014 3.69814181 191.81459045 -11.40747738
		 -3.69826078 191.81459045 -11.40747356 1.92818964 191.73399353 -12.04991436 -1.92831159 191.73399353 -12.049910545
		 -6.1667975e-05 191.67741394 -12.2414217 -2.0045866966 194.75958252 -10.7733345 2.0044662952 194.75958252 -10.7733326
		 -6.0669568e-05 194.79130554 -10.9631691;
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
createNode transform -n "HAIR1_Boroda1" -p "PlayerMale_Hair1";
	rename -uid "ACD1CCE3-485A-A156-2E8E-1AB201B054C4";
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
createNode mesh -n "HAIR1_Boroda1Shape" -p "HAIR1_Boroda1";
	rename -uid "43CC60E9-48FD-9DE0-1C68-2C9281C1D8EA";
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
createNode mesh -n "HAIR1_Boroda1ShapeOrig" -p "HAIR1_Boroda1";
	rename -uid "36D8FBC5-44FC-3278-D090-24B21A82474C";
	setAttr -k off ".v";
	setAttr ".io" yes;
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 606 ".uvst[0].uvsp";
	setAttr ".uvst[0].uvsp[0:249]" -type "float2" 0.18949667 0.68296957 0.17825811
		 0.68265009 0.17825976 0.67293453 0.19016123 0.67425925 0.16701959 0.6829657 0.16635783
		 0.67425519 0.17826158 0.66204643 0.19215344 0.6636892 0.16436933 0.66368437 0.19355425
		 0.65127689 0.17826387 0.64893448 0.17826647 0.63432682 0.19448246 0.63784301 0.16297263
		 0.65127164 0.16204917 0.63783735 0.19501619 0.62487084 0.17826863 0.62203354 0.17827091
		 0.60988903 0.19485867 0.61221313 0.16151999 0.62486506 0.16168219 0.61220735 0.2037158
		 0.67705768 0.20214532 0.68494856 0.15437026 0.68494028 0.15280229 0.67704892 0.21543233
		 0.68148756 0.21207999 0.68867403 0.1444343 0.68866241 0.14108434 0.68147486 0.2249973
		 0.68869096 0.2194639 0.69301474 0.13704878 0.69300067 0.13151689 0.68867499 0.22828482
		 0.69877982 0.22099654 0.69802362 0.12822588 0.69876271 0.13551451 0.69800901 0.22556712
		 0.70376718 0.22090523 0.70284688 0.13094197 0.70375103 0.13560416 0.70283222 0.22755183
		 0.70623851 0.23229741 0.7023415 0.12895639 0.70622164 0.12421212 0.70232296 0.23895006
		 0.69356525 0.23994173 0.69969928 0.11656864 0.69967806 0.11756249 0.69354445 0.23652507
		 0.68224895 0.11999126 0.68222892 0.24951752 0.70559496 0.25155568 0.69828129 0.1069908
		 0.70557046 0.10495512 0.69825613 0.26289052 0.70703363 0.25886977 0.71474403 0.093617275
		 0.70700449 0.097635284 0.71471626 0.25336218 0.68867463 0.10315199 0.68864876 0.26730138
		 0.69709128 0.089209855 0.69706053 0.27432102 0.71620166 0.26971877 0.72465056 0.086783022
		 0.72461909 0.08218348 0.71616858 0.28515029 0.72679234 0.28024095 0.73502916 0.07625708
		 0.73499399 0.071350634 0.72675538 0.29424608 0.73664355 0.28929508 0.74519002 0.067199387
		 0.7451517 0.062251292 0.7366035 0.303945 0.74682868 0.29828948 0.75725067 0.058200881
		 0.75720924 0.052548975 0.74678528 0.27976489 0.70632899 0.076743096 0.70629394 0.22103383
		 0.67304862 0.13548577 0.67303389 0.20681717 0.66719925 0.14970426 0.66718954 0.21131481
		 0.64325929 0.20948717 0.65556884 0.14521489 0.6432479 0.14703828 0.65555811 0.21438225
		 0.62119567 0.21244262 0.63090861 0.14215535 0.6211831 0.1440915 0.63089675 0.22841664
		 0.64972162 0.22539388 0.6615268 0.12811087 0.64970434 0.13112952 0.66151053 0.23528378
		 0.63072526 0.23151924 0.63981616 0.1212505 0.63070542 0.12501177 0.63979763 0.24521331
		 0.6590296 0.26151139 0.6678772 0.25726026 0.67818731 0.24133809 0.66999871 0.095009938
		 0.66784853 0.11131106 0.65900654 0.11518249 0.66997689 0.099257469 0.67816007 0.25337183
		 0.63824207 0.24917777 0.6492033 0.10735007 0.6491788 0.1031598 0.63821608 0.27045906
		 0.64541519 0.26602137 0.6577273 0.090503439 0.65769696 0.086070091 0.6453833 0.27201194
		 0.68697822 0.27704805 0.6768918 0.084502764 0.68694592 0.079470113 0.67685777 0.28808439
		 0.6532405 0.28234762 0.6665045 0.074174143 0.66646862 0.068441905 0.65320253 0.28561431
		 0.69627833 0.29142636 0.68651128 0.070897028 0.69624132 0.065088578 0.68647212 0.30351019
		 0.66303867 0.29772961 0.6763261 0.053012773 0.66299546 0.058788799 0.67628479 0.29081553
		 0.71601164 0.065689079 0.71597278 0.30434054 0.69676149 0.29745674 0.70607471 0.059051372
		 0.70603353 0.052170724 0.69671792 0.31878418 0.67423153 0.3115381 0.68758905 0.044976428
		 0.68754303 0.03773497 0.67418295 0.30080861 0.72595716 0.055692516 0.72591478 0.31027365
		 0.73557246 0.046224147 0.7355268 0.31482548 0.75595218 0.30867338 0.76520115 0.047814235
		 0.76515603 0.041665271 0.75590497 0.3197999 0.74503541 0.036694631 0.74498647 0.32023889
		 0.76814735 0.32738721 0.76407719 0.036247656 0.76809824 0.029100731 0.76402551 0.32829201
		 0.75462335 0.028199166 0.75457144 0.32066482 0.71388549 0.32831132 0.72419339 0.32410848
		 0.73491526 0.31601715 0.72484285 0.028190494 0.72414154 0.035840452 0.71383625 0.040484324
		 0.72479516 0.032389551 0.73486489 0.3075552 0.71563661 0.31430864 0.70620185 0.04894954
		 0.71559197 0.042199314 0.70615488 0.32820964 0.68510646 0.32058895 0.69636339 0.035922512
		 0.69631416 0.028305739 0.6850546 0.3351267 0.69626653 0.32788038 0.70450842 0.028628379
		 0.70445669 0.021384746 0.69621229 0.34050858 0.70920587 0.33541226 0.71500373 0.021092683
		 0.71494937 0.015998349 0.70914966 0.34490436 0.72700262 0.3412115 0.73072469 0.015288025
		 0.73066831 0.011596456 0.72694498 0.33511484 0.7359159 0.021382794 0.73586172 0.33019048
		 0.74388289 0.026304424 0.74383038 0.13871302 0.70502126 0.14081341 0.69873226 0.21779563
		 0.70503479 0.21569742 0.69874507 0.14204337 0.69582671 0.21446843 0.69583911 0.14596999
		 0.69224489 0.21054313 0.69225597 0.15528105 0.68886518 0.20123325 0.68887317 0.16629267
		 0.68780798 0.19022185 0.68781215 0.17825726 0.68813241 0.86326861 0.28165552 0.86326861
		 0.27497515 0.87608755 0.27497515 0.87608755 0.28165552 0.86326861 0.31505689 0.86326861
		 0.30837703 0.87608755 0.30837703 0.87608755 0.31505689 0.86326861 0.28833622 0.87608755
		 0.28833622 0.86326861 0.30169696 0.87608755 0.30169696 0.86326861 0.29501614 0.87608755
		 0.29501614 0.87608755 0.26829463 0.86326861 0.26829463 0.87608755 0.32173806 0.86326861
		 0.32173806 0.87608755 0.26161408 0.86326861 0.26161408 0.87608755 0.32841799 0.86326861
		 0.32841799 0.86326861 0.25493357 0.87608755 0.25493357 0.86326861 0.33509836 0.87608755
		 0.33509836 0.87608755 0.24825318 0.86326861 0.24825318 0.87608755 0.34177905 0.86326861
		 0.34177905 0.86326861 0.24157202 0.87608755 0.24157202 0.86326861 0.34845942 0.87608755
		 0.34845942 0.86326861 0.23489213 0.87608755 0.23489213 0.86326861 0.35513994 0.87608755
		 0.35513994 0.87608755 0.22821175 0.86326861 0.22821175 0.87608755 0.36182031 0.86326861
		 0.36182031 0.86326861 0.22153123 0.87608755 0.22153123 0.86326861 0.36850101 0.87608755
		 0.36850101;
	setAttr ".uvst[0].uvsp[250:499]" 0.86326861 0.21485133 0.87608755 0.21485133
		 0.86326861 0.37518138 0.87608755 0.37518138 0.86326861 0.20817016 0.87608755 0.20817016
		 0.86326861 0.3818619 0.87608755 0.3818619 0.86326861 0.20149027 0.87608755 0.20149027
		 0.86326861 0.38854241 0.87608755 0.38854241 0.86326861 0.19480911 0.87608755 0.19480911
		 0.86326861 0.39522278 0.87608755 0.39522278 0.86326861 0.18813032 0.87608755 0.18813032
		 0.86326861 0.40190285 0.87608755 0.40190285 0.86326861 0.18144931 0.87608755 0.18144931
		 0.86326861 0.40858385 0.87608755 0.40858385 0.86326861 0.17476876 0.87608755 0.17476876
		 0.86326861 0.41526437 0.87608755 0.41526437 0.86326861 0.16808841 0.87608755 0.16808841
		 0.86326861 0.42194474 0.87608755 0.42194474 0.86326861 0.16140835 0.87608755 0.16140835
		 0.86326861 0.42862481 0.87608755 0.42862481 0.86326861 0.15472734 0.87608755 0.15472734
		 0.86326861 0.4353058 0.87608755 0.4353058 0.87608755 0.14804699 0.86326861 0.14804699
		 0.87608755 0.44198617 0.86326861 0.44198617 0.87608755 0.14136645 0.86326861 0.14136645
		 0.87608755 0.44866672 0.86326861 0.44866672 0.22231893 0.0069342549 0.23464042 0.020029761
		 0.23236018 0.021760032 0.22089568 0.0092115551 0.42409572 0.02001866 0.43641561 0.0069217975
		 0.43783918 0.0091986954 0.4263761 0.02174861 0.24288638 0.029589958 0.2403595 0.031646814
		 0.41585088 0.029579733 0.41837791 0.03163635 0.25098044 0.038195483 0.24713987 0.041404445
		 0.40775779 0.03818614 0.41159883 0.041394703 0.25368255 0.052723192 0.25977862 0.046456218
		 0.40505743 0.052714325 0.39896056 0.046447832 0.27287146 0.057407726 0.26000735 0.068987958
		 0.38586897 0.057400934 0.39873454 0.068979815 0.28640488 0.070445962 0.26592082 0.084667772
		 0.39282283 0.084660262 0.37233698 0.070440851 0.28489313 0.094408713 0.27131769 0.1016389
		 0.38742816 0.10163211 0.37385163 0.094403438 0.28963605 0.1111864 0.27817777 0.11761239
		 0.3805697 0.11760632 0.36911094 0.11118168 0.29635301 0.12650456 0.28657037 0.13408299
		 0.37217933 0.13407779 0.36239576 0.1265008 0.30775186 0.1378618 0.29878181 0.15147908
		 0.35996982 0.15147541 0.35099816 0.13785924 0.31867915 0.14329287 0.31518525 0.162064
		 0.34356767 0.16206239 0.3400715 0.14329159 0.32937679 0.16767845 0.32937551 0.14527945
		 0.33762735 0.12468387 0.32937422 0.12464482 0.32112092 0.12468484 0.3458187 0.12369175
		 0.31292975 0.12369367 0.35589668 0.12091432 0.30285144 0.12091743 0.2986061 0.1100013
		 0.36014056 0.10999756 0.29669756 0.094391935 0.3620472 0.094388187 0.29657376 0.078458302
		 0.36216924 0.078454472 0.31076929 0.1084842 0.34797722 0.10848197 0.31973663 0.10827056
		 0.33901006 0.10826959 0.32937327 0.10814364 0.30865341 0.096434981 0.35009167 0.0964325
		 0.30824578 0.086246856 0.3504982 0.086244218 0.31904656 0.098434009 0.33969885 0.098432809
		 0.32937279 0.099162728 0.31944671 0.090319514 0.33929774 0.09031824 0.32937229 0.091456369
		 0.05853131 0.061968565 0.05499924 0.055367719 0.057000779 0.053497236 0.060634889
		 0.061368287 0.055006839 0.18447782 0.058538079 0.17787647 0.060641658 0.17847663
		 0.057008788 0.18634805 0.063099466 0.17293382 0.060478106 0.1722222 0.063093215 0.066910744
		 0.060471848 0.067622736 0.052995764 0.05495264 0.053591128 0.052269254 0.053003352
		 0.18489316 0.053599127 0.18757638 0.050129786 0.054475848 0.050371435 0.051971469
		 0.050137475 0.18537042 0.050379429 0.18787463 0.04608731 0.053394888 0.046782874
		 0.051289726 0.046095099 0.18645188 0.046791073 0.18855688 0.065079823 0.16753303
		 0.062136263 0.16660652 0.065074384 0.072311237 0.062130824 0.073238313 0.066515163
		 0.16176258 0.063638851 0.16146433 0.06651035 0.078081682 0.063634127 0.078380123
		 0.06852591 0.15339796 0.065284617 0.15310089 0.06852223 0.086446151 0.065281026 0.086743578
		 0.069317475 0.14381497 0.065920614 0.14413947 0.069315121 0.096029088 0.065917954
		 0.095704839 0.069291376 0.13719566 0.065570891 0.13703492 0.069289535 0.10264842
		 0.065568946 0.10280962 0.069027729 0.13026577 0.065290451 0.13092719 0.069026701
		 0.10957858 0.06528943 0.10891736 0.069012374 0.12458085 0.065230787 0.12457542 0.069012068
		 0.11526345 0.065230273 0.11526908 0.069150753 0.11992207 0.065117992 0.11992218 0.042857483
		 0.051530603 0.043096665 0.048816871 0.042865682 0.18831652 0.043105081 0.1910302
		 0.04045831 0.050069828 0.039984435 0.046291154 0.040466629 0.18977746 0.039993364
		 0.19355628 0.038989089 0.050086815 0.037009969 0.047532801 0.037018694 0.19231504
		 0.038997509 0.18976071 0.036734857 0.053164039 0.034174595 0.052113991 0.036742862
		 0.18668389 0.034182604 0.18773422 0.036124863 0.057960678 0.033491928 0.057827368
		 0.036132142 0.18188721 0.033499219 0.18202089 0.03704508 0.064321876 0.034613986
		 0.063986272 0.037051544 0.17552596 0.03462065 0.17586192 0.037961923 0.070290253
		 0.035339229 0.070069075 0.037967771 0.16955733 0.035345078 0.16977891 0.03473537
		 0.076435998 0.037242103 0.076969862 0.0347405 0.1634122 0.037247028 0.16287783 0.036451355
		 0.083259046 0.033638701 0.08307083 0.036455665 0.15658879 0.033643015 0.15677737
		 0.033231262 0.15147471 0.035661131 0.15120324 0.033227567 0.088373587 0.035657637
		 0.088644609 0.031906765 0.14677644 0.035561033 0.14680146 0.03190358 0.093071967
		 0.035558257 0.093046486 0.032667216 0.14404346 0.036272768 0.14360653 0.036270298
		 0.096241355 0.032664545 0.09580484 0.029177934 0.14505021 0.031202912 0.14223474
		 0.029175159 0.094798699 0.031200748 0.097613811 0.026951846 0.14395204 0.02860079
		 0.14219813 0.026949272 0.095897064 0.028598525 0.097650856 0.025440659 0.1386719
		 0.027868278 0.13992214 0.025439009 0.10117735 0.027866319 0.099926844 0.027327672
		 0.13720241 0.030477051 0.13869086 0.027326237 0.10264663 0.030475195 0.1011578 0.027961314
		 0.13612698 0.031086337 0.13577327 0.027959984 0.10372196 0.031085003 0.10407522 0.028185252
		 0.13390264 0.031592961 0.13262455;
	setAttr ".uvst[0].uvsp[500:605]" 0.028184023 0.10594594 0.031591736 0.10722388
		 0.028813675 0.12949175 0.031849243 0.12886246 0.02881306 0.11035678 0.031848632 0.11098582
		 0.031800117 0.11533213 0.02855555 0.11479776 0.031800527 0.12451605 0.028556064 0.12505051
		 0.027949031 0.11992411 0.031305261 0.11992411 0.036535691 0.098936409 0.036241028
		 0.10196151 0.036242679 0.13788621 0.036537852 0.14091128 0.035804816 0.10480486 0.035806056
		 0.13504301 0.036131922 0.10787113 0.036133062 0.13197657 0.036133368 0.11140105 0.036134087
		 0.12844667 0.035983939 0.11556666 0.035984349 0.12428117 0.03575949 0.1199239 0.041906059
		 0.11547695 0.042041261 0.1199235 0.041906364 0.1243702 0.04173021 0.11149481 0.041730836
		 0.12835245 0.041664194 0.10764173 0.041665435 0.13220553 0.038404584 0.10457668 0.038406029
		 0.13527098 0.044445835 0.10273178 0.044447485 0.13711517 0.039201882 0.099356249
		 0.039203942 0.14049113 0.041474439 0.096499786 0.041476704 0.14334734 0.039445575
		 0.093502045 0.039448351 0.14634524 0.041581392 0.090032816 0.041584581 0.14981437
		 0.050495993 0.11530654 0.05075106 0.11992304 0.050496414 0.12453975 0.058943689 0.11510645
		 0.059137743 0.11992264 0.058944304 0.12473887 0.058414124 0.10978645 0.05841526 0.13005877
		 0.050389037 0.11086838 0.050389871 0.12897781 0.054455772 0.10289979 0.054457527
		 0.13694604 0.048434887 0.10701452 0.048435926 0.13283196 0.058470719 0.0960076 0.058473293
		 0.14383744 0.057917219 0.088431567 0.057920814 0.15141383 0.057407621 0.07935679
		 0.05741214 0.16048849 0.056638777 0.073965818 0.056644112 0.16587962 0.05536535 0.067441933
		 0.0553714 0.17240375 0.053800434 0.061960787 0.053807303 0.17788491 0.049588159 0.060507532
		 0.049595129 0.17933878 0.045871761 0.059314042 0.04587904 0.18053257 0.04223264 0.058540385
		 0.042240024 0.18130679 0.042653706 0.065390497 0.042660166 0.17445663 0.046467025
		 0.066002861 0.04647328 0.17384376 0.050131425 0.066702925 0.050137579 0.17314333
		 0.042562921 0.071075678 0.042568665 0.16877134 0.046760153 0.072061554 0.046765693
		 0.16778511 0.050926063 0.072985262 0.050931603 0.16686085 0.042560056 0.077895403
		 0.042564981 0.16195168 0.046491589 0.078003526 0.046496615 0.16184318 0.051201586
		 0.078520954 0.051206309 0.1613251 0.042288013 0.084652841 0.042292118 0.15519424
		 0.046360992 0.08542113 0.046364993 0.15442544 0.051585294 0.086854115 0.05158899
		 0.15299183 0.048641838 0.098625377 0.048643999 0.14122093 0.046523828 0.092615336
		 0.046526808 0.14723128 0.050678175 0.094569594 0.05068095 0.14527656;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 466 ".vt";
	setAttr ".vt[0:165]"  0.88042402 179.86981201 10.81836414 -5.9804894e-05 179.89595032 10.95721531
		 -5.9804894e-05 179.16142273 11.24276257 0.96741486 179.25204468 11.15752792 -0.96753454 179.25204468 11.15752792
		 -0.88054371 179.86981201 10.81836414 -5.9804894e-05 178.30595398 11.48480415 1.12716722 178.40257263 11.31868649
		 -1.12728703 178.40257263 11.31868649 -5.9804894e-05 176.063339233 11.78065014 1.27920485 176.3037262 11.49235725
		 -1.27932429 176.3037262 11.49235725 -5.9804894e-05 174.090988159 11.81593037 1.18224716 174.25610352 11.36151314
		 -1.18236685 174.25610352 11.36151314 1.79252708 179.89979553 10.4016428 1.99434876 179.37489319 10.72204685
		 -1.99446821 179.37489319 10.72204685 -1.79264653 179.89979553 10.4016428 2.4920342 180.14006042 10.020724297
		 2.76312804 179.59837341 10.11782074 -2.76324773 179.59837341 10.11782074 -2.49215364 180.14006042 10.020724297
		 3.036953688 180.46324158 9.78058624 3.43956256 180.11547852 9.66552639 -3.43968225 180.11547852 9.66552639
		 -3.037073374 180.46324158 9.78058624 3.57995677 180.90745544 9.35440159 3.14854121 180.87796021 9.76439571
		 -3.1486609 180.87796021 9.76439571 -3.58007646 180.90745544 9.35440159 3.39551234 181.36036682 9.41855717
		 3.071331263 181.28309631 9.68480301 -3.071450949 181.28309631 9.68480301 -3.39563203 181.36036682 9.41855717
		 3.67912531 181.088745117 8.97338772 3.40853024 181.41230774 9.17444992 -3.4086504 181.41230774 9.17444992
		 -3.679245 181.088745117 8.97338772 4.0560112 180.35002136 8.70393467 4.040343285 180.79914856 8.51393032
		 -4.040463448 180.79914856 8.51393032 -4.056130886 180.35002136 8.70393467 4.020727158 179.50640869 9.043863297
		 -4.020846844 179.50640869 9.043863297 4.83198261 180.65565491 8.020898819 4.55156898 181.17950439 7.90672255
		 -4.55168867 181.17950439 7.90672255 -4.8321023 180.65565491 8.020898819 5.38204765 181.28160095 7.24217987
		 4.95014238 181.83239746 7.24939299 -4.95026207 181.83239746 7.24939299 -5.38216686 181.28160095 7.24217987
		 4.98682117 179.89076233 8.039588928 -4.98694086 179.89076233 8.039588928 5.70508575 180.47593689 7.097744942
		 -5.70520496 180.47593689 7.097744942 5.31252337 182.53302002 6.42190504 5.77681017 181.92866516 6.35963392
		 -5.77692938 181.92866516 6.35963392 -5.31264257 182.53302002 6.42190504 5.63737869 183.26220703 5.6054554
		 6.22489357 182.75891113 5.61287069 -6.22501278 182.75891113 5.61287069 -5.6374979 183.26220703 5.6054554
		 5.92936039 184.090072632 5.016929626 6.42643976 183.49700928 4.86841822 -6.42655897 183.49700928 4.86841822
		 -5.9294796 184.090072632 5.016929626 6.16370153 185.059631348 4.39950562 6.67657471 184.30540466 4.14859915
		 -6.67669392 184.30540466 4.14859915 -6.16382074 185.059631348 4.39950562 6.144557 181.14447021 6.12536049
		 -6.14467621 181.14447021 6.12536049 3.066539764 178.90364075 9.94009686 -3.066659451 178.90364075 9.94009686
		 2.25868511 178.59320068 10.8591938 -2.25880456 178.59320068 10.8591938 2.46038532 176.64068604 10.78304482
		 -2.46050501 176.64068604 10.78304482 2.46403027 174.87768555 10.56659508 -2.46414971 174.87768555 10.56659508
		 3.25946498 177.028915405 9.61926174 -3.25958467 177.028915405 9.61926174 3.41602516 175.49710083 9.20350647
		 -3.41614485 175.49710083 9.20350647 5.062484264 178.19697571 7.48257303 4.19870758 177.62698364 8.55366325
		 -4.19882727 177.62698364 8.55366325 -5.062603474 178.19697571 7.48257303 4.091207504 175.99206543 7.90871429
		 -4.09132719 175.99206543 7.90871429 4.62003756 176.5279541 6.66252613 -4.62015724 176.5279541 6.66252613
		 5.6955924 178.83242798 6.35284519 -5.69571161 178.83242798 6.35284519 4.96532965 177.18753052 5.36396456
		 -4.96544933 177.18753052 5.36396456 6.1483922 179.55279541 5.24337196 -6.14851141 179.55279541 5.24337196
		 5.27948761 177.956604 4.22101688 -5.27960682 177.956604 4.22101688 6.48508883 181.87882996 5.25826597
		 -6.48520803 181.87882996 5.25826597 6.5462122 180.30889893 4.21698999 -6.54633141 180.30889893 4.21698999
		 5.55294943 178.84916687 3.082940578 -5.55306864 178.84916687 3.082940578 6.7668376 182.64633179 4.47845078
		 -6.76695681 182.64633179 4.47845078 7.071321487 183.41583252 3.75754523 -7.071439743 183.41583252 3.75754523
		 6.96709251 185.062316895 3.34286261 6.43509436 185.71383667 3.66521168 -6.43521357 185.71383667 3.66521168
		 -6.96721172 185.062316895 3.34286261 7.094573975 184.17256165 2.97192097 -7.094693184 184.17256165 2.97192097
		 6.92805386 185.65019226 2.28507376 6.6851902 185.95672607 2.79903412 -6.68530941 185.95672607 2.79903412
		 -6.92817307 185.65019226 2.28507376 7.015124798 184.90930176 2.26833487 -7.015244007 184.90930176 2.26833487
		 6.90794897 182.51469421 2.31071424 6.89565277 183.45892334 1.78417361 -6.89577198 183.45892334 1.78417361
		 -6.90806818 182.51469421 2.31071424 6.92963505 181.6630249 2.9061265 -6.92975426 181.6630249 2.9061265
		 6.87714577 181.027648926 3.41882062 -6.87726498 181.027648926 3.41882062 5.79861212 179.67770386 2.39779568
		 -5.79873133 179.67770386 2.39779568 6.010696411 180.51121521 1.88314545 -6.010816574 180.51121521 1.88314545
		 6.19498777 181.4874115 1.47821641 -6.19510698 181.4874115 1.47821641 6.46790361 182.83879089 1.084535837
		 -6.46802282 182.83879089 1.084535837 7.062709808 183.35740662 2.64400458 6.98807144 182.5460968 3.28944016
		 6.84649515 181.80218506 3.96021676 6.51699591 181.068572998 4.74708605 6.27362061 180.31703186 5.72025919
		 5.77396822 179.63887024 6.76791811 5.091686249 179.027099609 7.81799126 4.16957664 178.50765991 8.80383492
		 3.22134471 177.97184753 9.77316952 2.40564275 177.64074707 10.83446217 1.22411132 177.3951416 11.41898823
		 -5.9804894e-05 177.24731445 11.65827656 -1.22423089 177.3951416 11.41898823 -2.4057622 177.64074707 10.83446217
		 -3.2214644 177.97184753 9.77316952 -4.16969681 178.50765991 8.80383492 -5.091805458 179.027099609 7.81799126
		 -5.77408743 179.63887024 6.76791811 -6.27373886 180.31703186 5.72025919 -6.51711512 181.068572998 4.74708605
		 -6.84661436 181.80218506 3.96021676 -6.98819065 182.5460968 3.28944016 -7.062828064 183.35740662 2.64400458
		 6.69165134 183.086181641 1.32689965 6.59982586 181.83810425 1.76776087;
	setAttr ".vt[166:331]" 6.59544182 180.97625732 2.33939672 6.53209162 180.30580139 2.90473485
		 6.35326338 179.6043396 3.62451053 5.88258266 178.80674744 4.71494198 5.59062052 178.0086212158 5.90283918
		 5.028329849 177.37913513 7.13023281 4.22812748 176.83560181 8.28691292 3.37694073 176.22891235 9.47944832
		 2.47437072 175.64663696 10.7482996 1.29844916 175.25163269 11.52468586 -5.9804894e-05 175.072174072 11.84094715
		 -1.29856861 175.25163269 11.52468586 -2.47449017 175.64663696 10.7482996 -3.37706041 176.22891235 9.47944832
		 -4.22824717 176.83560181 8.28691292 -5.028449059 177.37913513 7.13023281 -5.59073973 178.0086212158 5.90283918
		 -5.88270187 178.80674744 4.71494198 -6.35338259 179.6043396 3.62451053 -6.53221083 180.30580139 2.90473485
		 -6.59556198 180.97625732 2.33939672 -6.59994507 181.83810425 1.76776087 -6.69177055 183.086181641 1.32689965
		 6.94156981 184.069778442 2.16382289 -6.94168901 184.069778442 2.16382289 -2.74397111 180.82414246 9.61211967
		 -2.76829171 181.28276062 9.56888008 2.76817155 181.28276062 9.56888008 2.74385142 180.82414246 9.61211967
		 -2.6379416 180.6179657 9.69301224 2.63782191 180.6179657 9.69301224 -2.34262156 180.36343384 9.87493801
		 2.34250212 180.36343384 9.87493801 -1.66960084 180.092102051 10.17279053 1.66948116 180.092102051 10.17279053
		 -0.88098001 180.075958252 10.47628117 0.88086033 180.075958252 10.47628117 -5.9804894e-05 180.16047668 10.60647106
		 -2.20385981 180.49542236 9.7322073 -1.6158998 180.18110657 10.010117531 1.61578035 180.18110657 10.010117531
		 2.20374012 180.49542236 9.7322073 -0.89337689 180.13851929 10.19769764 0.8932572 180.13851929 10.19769764
		 -5.9804894e-05 180.23065186 10.25381851 -2.50045991 180.6622467 9.63546753 2.50034022 180.6622467 9.63546753
		 -2.56618977 180.83676147 9.54975796 2.56607008 180.83676147 9.54975796 -2.58543992 181.24264526 9.48023796
		 2.58532023 181.24264526 9.48023796 -3.3777802 181.46762085 9.030906677 3.37766004 181.46762085 9.030906677
		 -3.62965274 181.22877502 8.79326344 3.62953258 181.22877502 8.79326344 -3.93565702 180.99638367 8.43330956
		 3.93553734 180.99638367 8.43330956 -4.37373734 181.32203674 7.83755827 4.37361765 181.32203674 7.83755827
		 -4.62278223 181.90539551 7.18458223 4.62266254 181.90539551 7.18458223 -4.98866987 182.59014893 6.31653643
		 4.98855019 182.59014893 6.31653643 -5.28309917 183.32696533 5.52593613 5.28297997 183.32696533 5.52593613
		 -5.53597975 184.19908142 4.92393541 5.53586054 184.19908142 4.92393541 -5.82723999 185.1210022 4.35006523
		 5.82712078 185.1210022 4.35006523 -6.13437986 185.74568176 3.5849545 6.13426065 185.74568176 3.5849545
		 -6.52644014 185.90435791 2.71439457 6.52632093 185.90435791 2.71439457 -6.70358992 185.6436615 2.23096943
		 6.70347071 185.6436615 2.23096943 -6.76268721 184.93244934 2.28275275 6.762568 184.93244934 2.28275275
		 -6.71419239 184.13090515 2.18986249 6.71407318 184.13090515 2.18986249 -6.60506153 183.60212708 1.80134094
		 6.60494232 183.60212708 1.80134094 -6.4716897 183.23504639 1.40143299 6.47157049 183.23504639 1.40143299
		 -6.27691126 182.91397095 0.98893529 6.27679205 182.91397095 0.98893529 -5.97477484 181.47990417 1.37974954
		 5.97465563 181.47990417 1.37974954 -5.79724169 180.48387146 1.71232975 5.79712248 180.48387146 1.71232975
		 -5.50832748 179.61181641 2.098535299 5.50820827 179.61181641 2.098535299 -5.049762249 178.81993103 2.54472637
		 5.04964304 178.81993103 2.54472637 -4.28625584 177.77041626 3.16821146 4.28613615 177.77041626 3.16821146
		 -3.40293574 176.77064514 4.024386406 3.40281558 176.77064514 4.024386406 -3.59085155 176.18510437 5.95470428
		 3.59073186 176.18510437 5.95470428 -3.23931479 175.6605835 7.28247738 3.23919511 175.6605835 7.28247738
		 -2.707587 175.19189453 8.49904346 2.70746732 175.19189453 8.49904346 -1.78506112 174.73330688 9.37813759
		 1.78494167 174.73330688 9.37813759 -0.89638811 174.41297913 9.78232384 0.89626843 174.41297913 9.78232384
		 -5.9804894e-05 174.29107666 9.93163681 -5.9804894e-05 174.58067322 8.2049675 0.69851524 174.63537598 8.22094536
		 -0.69863492 174.63537598 8.22094536 1.37943554 174.79283142 8.17023182 -1.37955523 174.79283142 8.17023182
		 2.19949031 175.079925537 7.99391699 -2.19960976 175.079925537 7.99391699 -2.54725003 175.37983704 7.11681986
		 2.54713035 175.37983704 7.11681986 -2.68091011 175.792099 5.85987711 2.68079042 175.792099 5.85987711
		 -2.64491558 176.22341919 4.58506775 2.64479589 176.22341919 4.58506775 -1.56409132 175.10432434 6.92157316
		 1.56397188 175.10432434 6.92157316 -0.81617635 174.96824646 6.871099 0.81605667 174.96824646 6.871099
		 -5.9804894e-05 174.91072083 6.8457036 -1.71987975 175.45727539 5.96119356 1.71976006 175.45727539 5.96119356
		 -1.72772288 175.75317383 5.15232849 1.72760344 175.75317383 5.15232849 -0.86489862 175.24107361 6.084730148
		 0.86477894 175.24107361 6.084730148 -5.9804894e-05 175.15409851 6.1270752 -0.81959975 175.477005 5.442173
		 0.81948018 175.477005 5.442173 -5.9804894e-05 175.37992859 5.51815557 5.85807323 182.99617004 1.26061213
		 5.77649736 181.66120911 1.66164076 -5.77661657 181.66120911 1.66164076 -5.85819244 182.99617004 1.26061213
		 -5.61925411 180.73008728 2.085471153 5.6191349 180.73008728 2.085471153 6.00075769424 183.24365234 1.52925873
		 -6.00087690353 183.24365234 1.52925873 6.17219925 183.56503296 1.90901148 -6.17231846 183.56503296 1.90901148
		 6.38593054 184.065551758 2.38060403 -6.38604975 184.065551758 2.38060403 -5.29609728 179.89923096 2.51512837
		 5.29597807 179.89923096 2.51512837 -4.89903259 179.18486023 2.86993432 4.89891243 179.18486023 2.86993432
		 -4.099102974 178.20849609 3.50496221 4.098983288 178.20849609 3.50496221 -3.21542311 177.31500244 4.2286377
		 3.21530342 177.31500244 4.2286377 -2.40668726 176.80821228 4.80384731 2.40656781 176.80821228 4.80384731
		 -1.60937464 176.42390442 5.17775917 1.60925519 176.42390442 5.17775917 -0.70786911 176.13549805 5.44768858
		 0.70774955 176.13549805 5.44768858 -5.9804894e-05 176.072128296 5.52164221 6.44465113 184.68304443 2.54115653
		 -6.44477034 184.68304443 2.54115653 6.430758 185.16313171 2.61564231;
	setAttr ".vt[332:465]" -6.43087721 185.16313171 2.61564231 6.36388969 185.35810852 2.77254415
		 -6.36400986 185.35810852 2.77254415 6.075410366 185.29934692 3.38750434 -6.075529575 185.29934692 3.38750434
		 5.78388071 184.78822327 4.022554874 -5.78399992 184.78822327 4.022554874 5.50671196 183.86071777 4.64679146
		 -5.50683117 183.86071777 4.64679146 5.29665804 182.97486877 5.21672678 -5.29677725 182.97486877 5.21672678
		 5.01371336 182.20721436 6.068717003 -5.013832569 182.20721436 6.068717003 4.7144227 181.51564026 6.885396
		 -4.71454239 181.51564026 6.885396 -4.45375395 180.96276855 7.61487198 4.45363426 180.96276855 7.61487198
		 -4.14267588 180.47624207 8.12950325 4.14255571 180.47624207 8.12950325 -3.72721958 180.60845947 8.66234016
		 -3.90272403 180.026367188 8.43712139 3.7270999 180.60845947 8.66234016 3.90260434 180.026367188 8.43712139
		 -3.46546578 180.65751648 8.95918083 3.46534562 180.65751648 8.95918083 -3.28613019 181.058898926 9.10668564
		 3.2860105 181.058898926 9.10668564 -2.94479203 180.97319031 9.31213951 2.94467235 180.97319031 9.31213951
		 -3.0038285255 180.4539032 9.33353996 3.0037088394 180.4539032 9.33353996 -2.65868211 180.12129211 9.53880692
		 2.65856242 180.12129211 9.53880692 -2.22577429 179.8657074 9.73400402 2.22565484 179.8657074 9.73400402
		 -1.61894107 179.62965393 9.94508457 1.61882162 179.62965393 9.94508457 0.82950497 179.6663208 9.88648796
		 -0.82962465 179.6663208 9.88648796 -5.9804894e-05 179.72286987 9.94767284 3.29386759 179.46105957 9.094412804
		 3.65080786 179.70423889 8.72444534 -3.65092754 179.70423889 8.72444534 -3.29398727 179.46105957 9.094412804
		 2.88100767 179.20101929 9.42363453 -2.88112736 179.20101929 9.42363453 2.25254941 179.1987915 9.31644249
		 -2.25266886 179.1987915 9.31644249 1.59043992 179.21148682 9.30555534 -1.59055936 179.21148682 9.30555534
		 0.81021971 179.22894287 9.31329536 -0.81033939 179.22894287 9.31329536 -5.9804894e-05 179.26072693 9.33304024
		 0.83551592 178.55737305 8.54930496 -5.9804894e-05 178.59451294 8.49874115 -0.8356356 178.55737305 8.54930496
		 1.58813703 178.56564331 8.57009315 -1.58825648 178.56564331 8.57009315 2.24437904 178.81010437 8.40047741
		 -2.24449849 178.81010437 8.40047741 2.83271265 179.13697815 8.88609505 -2.83283234 179.13697815 8.88609505
		 3.14680314 178.52815247 7.91869783 -3.14692283 178.52815247 7.91869783 3.7512207 179.25733948 8.52145481
		 -3.75134039 179.25733948 8.52145481 4.11334085 179.26844788 7.92776871 -4.11346054 179.26844788 7.92776871
		 4.29954815 179.88407898 7.80280113 -4.29966784 179.88407898 7.80280113 4.6088047 180.0018310547 7.14132929
		 -4.60892487 180.0018310547 7.14132929 0.84320003 177.69049072 7.36413765 -5.9804894e-05 177.59992981 7.40930557
		 -0.84331971 177.69049072 7.36413765 0.83518672 176.61283875 6.41850471 -5.9804894e-05 176.53320313 6.46225309
		 -0.83530641 176.61283875 6.41850471 1.76102602 176.68829346 6.36061478 -1.76114547 176.68829346 6.36061478
		 1.65431023 177.75849915 7.28588104 -1.65442967 177.75849915 7.28588104 3.07884407 177.22775269 6.64891052
		 -3.078963757 177.22775269 6.64891052 2.36662364 178.039123535 7.44313288 -2.36674333 178.039123535 7.44313288
		 3.84706998 177.4836731 5.41427755 -3.84718966 177.4836731 5.41427755 4.7109189 178.30114746 4.74674845
		 -4.71103859 178.30114746 4.74674845 5.44363976 179.45166016 3.83535671 -5.44375896 179.45166016 3.83535671
		 5.74391031 180.24064636 3.3201344 -5.74402952 180.24064636 3.3201344 5.94680977 181.25883484 2.71367264
		 -5.94692993 181.25883484 2.71367264 6.034179688 182.16764832 2.23533583 -6.034298897 182.16764832 2.23533583
		 5.99417782 182.8225708 2.63751578 -5.99429703 182.8225708 2.63751578 5.91855955 183.40275574 2.98611116
		 -5.91867876 183.40275574 2.98611116 5.84736824 183.951828 3.3415482 -5.84748745 183.951828 3.3415482
		 5.59638786 183.024169922 4.07258606 -5.59650612 183.024169922 4.07258606 5.71740055 182.4803009 3.67331123
		 -5.71751976 182.4803009 3.67331123 5.83513784 181.95805359 3.29628873 -5.83525705 181.95805359 3.29628873
		 5.40512943 182.29980469 4.74427605 -5.40524864 182.29980469 4.74427605 5.5272069 181.65817261 4.34915876
		 -5.52732611 181.65817261 4.34915876 5.64434481 181.037963867 3.94319272 -5.64446402 181.037963867 3.94319272
		 5.18073845 181.41696167 5.55294514 -5.1808567 181.41696167 5.55294514 5.30527592 180.91609192 5.08996582
		 -5.30539513 180.91609192 5.08996582 5.41059828 180.2791748 4.56139231 -5.41071749 180.2791748 4.56139231
		 4.88523674 180.58320618 6.39323854 -4.88535738 180.58320618 6.39323854 4.9667182 179.96917725 5.99624252
		 -4.96683788 179.96917725 5.99624252 4.98423195 179.14753723 5.4956851 -4.98435163 179.14753723 5.4956851
		 3.94552422 178.062194824 7.24271393 -3.9456439 178.062194824 7.24271393 4.52118778 179.03855896 6.84654236
		 -4.52130747 179.03855896 6.84654236 4.3587842 178.30093384 6.50651979 -4.35890388 178.30093384 6.50651979;
	setAttr -s 928 ".ed";
	setAttr ".ed[0:165]"  0 1 1 1 2 1 2 3 1 3 0 1 5 4 1 4 2 1 1 5 1 2 6 1 6 7 1
		 7 3 1 4 8 1 8 6 1 151 152 1 152 9 1 9 10 1 10 151 1 152 153 1 153 11 1 11 9 1 175 176 1
		 176 12 1 12 13 0 13 175 1 176 177 1 177 14 1 14 12 0 16 15 1 15 0 1 3 16 1 18 17 1
		 17 4 1 5 18 1 20 19 1 19 15 1 16 20 1 22 21 1 21 17 1 18 22 1 24 23 1 23 19 1 20 24 1
		 26 25 1 25 21 1 22 26 1 24 27 1 27 28 1 28 23 1 30 25 1 26 29 1 29 30 1 27 31 1 31 32 1
		 32 28 1 34 30 1 29 33 1 33 34 1 36 31 1 27 35 1 35 36 0 34 37 1 37 38 0 38 30 1 27 39 1
		 39 40 1 40 35 0 38 41 0 41 42 1 42 30 1 43 39 1 24 43 1 42 44 1 44 25 1 46 40 0 39 45 1
		 45 46 1 41 47 0 47 48 1 48 42 1 45 49 1 49 50 1 50 46 0 52 48 1 47 51 0 51 52 1 43 53 1
		 53 45 1 54 44 1 48 54 1 53 55 1 55 49 1 56 54 1 52 56 1 58 57 1 57 50 0 49 58 1 60 59 1
		 59 52 1 51 60 0 62 61 1 61 57 0 58 62 1 64 63 1 63 59 1 60 64 0 66 65 1 65 61 0 62 66 1
		 68 67 1 67 63 1 64 68 0 70 69 1 69 65 0 66 70 1 72 71 1 71 67 1 68 72 0 55 73 1 73 58 1
		 74 56 1 59 74 1 20 75 1 75 43 1 44 76 1 76 21 1 16 77 1 77 75 1 76 78 1 78 17 1 7 77 1
		 78 8 1 10 79 1 79 150 1 150 151 1 80 11 1 153 154 1 154 80 1 13 81 0 81 174 1 174 175 1
		 82 14 0 177 178 1 178 82 1 79 83 1 83 149 1 149 150 1 84 80 1 154 155 1 155 84 1
		 81 85 0 85 173 1 173 174 1 86 82 0 178 179 1 179 86 1 88 87 1 87 147 1 147 148 1
		 148 88 1 90 89 1 89 156 1 156 157 1 157 90 1 148 149 1 83 88 1 155 156 1 89 84 1;
	setAttr ".ed[166:331]" 91 172 1 172 173 1 85 91 0 179 180 1 180 92 1 92 86 0
		 93 171 1 171 172 1 91 93 0 180 181 1 181 94 1 94 92 0 146 147 1 87 95 1 95 146 1
		 157 158 1 158 96 1 96 90 1 97 170 1 170 171 1 93 97 0 181 182 1 182 98 1 98 94 0
		 145 146 1 95 99 1 99 145 1 158 159 1 159 100 1 100 96 1 97 101 0 101 169 1 169 170 1
		 102 98 0 182 183 1 183 102 1 73 103 1 103 62 1 104 74 1 63 104 1 105 144 1 144 145 1
		 99 105 1 159 160 1 160 106 1 106 100 1 107 168 1 168 169 1 101 107 0 183 184 1 184 108 1
		 108 102 0 109 66 1 103 109 1 67 110 1 110 104 1 109 111 1 111 70 1 112 110 1 71 112 1
		 70 113 1 113 114 1 114 69 0 72 115 0 115 116 1 116 71 1 111 117 1 117 113 1 116 118 1
		 118 112 1 120 114 0 113 119 1 119 120 0 115 121 0 121 122 0 122 116 1 117 123 1 123 119 0
		 124 118 1 122 124 0 129 125 1 125 141 1 141 142 1 142 129 1 128 130 1 130 162 1 162 163 1
		 163 128 1 142 143 1 143 131 1 131 129 1 161 162 1 130 132 1 132 161 1 143 144 1 105 131 1
		 160 161 1 132 106 1 133 167 1 167 168 1 107 133 0 184 185 1 185 134 1 134 108 0 135 166 1
		 166 167 1 133 135 0 185 186 1 186 136 1 136 134 0 137 165 1 165 166 1 135 137 0 186 187 1
		 187 138 1 138 136 0 139 164 0 164 165 1 137 139 0 187 188 1 188 140 0 140 138 0 141 117 1
		 111 142 1 109 143 1 103 144 1 73 145 1 55 146 1 53 147 1 43 148 1 75 149 1 77 150 1
		 7 151 1 6 152 1 8 153 1 78 154 1 76 155 1 44 156 1 54 157 1 56 158 1 74 159 1 104 160 1
		 110 161 1 112 162 1 118 163 1 164 126 0 126 125 1 125 165 1 129 166 1 131 167 1 105 168 1
		 99 169 1 95 170 1 87 171 1 88 172 1 83 173 1 79 174 1 10 175 1 9 176 1 11 177 1 80 178 1
		 84 179 1 89 180 1 90 181 1 96 182 1 100 183 1;
	setAttr ".ed[332:497]" 106 184 1 132 185 1 130 186 1 128 187 1 127 188 0 128 127 1
		 141 189 1 189 123 0 124 190 0 190 163 1 126 189 0 190 127 0 192 33 1 29 191 1 191 192 0
		 32 193 1 193 194 0 194 28 1 26 195 1 195 191 0 194 196 0 196 23 1 197 195 0 22 197 1
		 196 198 0 198 19 1 199 197 0 18 199 1 198 200 0 200 15 1 201 199 0 5 201 1 200 202 0
		 202 0 1 1 203 1 203 201 0 202 203 0 192 37 0 36 193 0 205 204 0 204 197 1 199 205 1
		 207 206 0 206 200 1 198 207 1 208 205 0 201 208 1 206 209 0 209 202 1 210 208 0 203 210 1
		 209 210 0 204 211 0 211 195 1 196 212 1 212 207 0 211 213 0 213 191 1 194 214 1 214 212 0
		 213 215 0 215 192 1 216 214 0 193 216 1 215 217 0 217 37 1 36 218 1 218 216 0 217 219 0
		 219 38 1 220 218 0 35 220 1 219 221 0 221 41 1 222 220 0 40 222 1 221 223 0 223 47 1
		 46 224 1 224 222 0 223 225 0 225 51 1 226 224 0 50 226 1 225 227 0 227 60 1 228 226 0
		 57 228 1 227 229 0 229 64 1 230 228 0 61 230 1 229 231 0 231 68 1 232 230 0 65 232 1
		 231 233 0 233 72 1 234 232 0 69 234 1 233 235 0 235 115 1 236 234 0 114 236 1 235 237 0
		 237 121 1 238 236 0 120 238 1 237 239 0 239 122 1 240 238 0 119 240 1 239 241 0 241 124 1
		 242 240 0 123 242 1 241 243 0 243 190 1 244 242 0 189 244 1 243 245 0 245 127 1 246 244 0
		 126 246 1 245 247 0 247 188 1 164 248 1 248 246 0 247 249 0 249 140 0 139 250 0 250 248 0
		 249 251 0 251 138 1 252 250 0 137 252 1 251 253 0 253 136 1 254 252 0 135 254 1 253 255 0
		 255 134 1 256 254 0 133 256 1 255 257 0 257 108 1 107 258 1 258 256 0 257 259 0 259 102 1
		 260 258 0 101 260 1 261 98 1 259 261 0 97 262 1 262 260 0 263 94 1 261 263 1 93 264 1
		 264 262 1 263 265 1 265 92 1 91 266 1 266 264 1 267 86 1 265 267 1;
	setAttr ".ed[498:663]" 85 268 1 268 266 1 269 82 1 267 269 1 81 270 1 270 268 1
		 271 14 1 269 271 1 13 272 1 272 270 1 12 273 1 273 272 1 271 273 1 275 272 1 273 274 1
		 274 275 1 271 276 1 276 274 1 277 270 1 275 277 1 269 278 1 278 276 1 277 279 1 279 268 1
		 280 278 1 267 280 1 281 280 1 265 281 1 279 282 1 282 266 1 283 281 1 263 283 1 282 284 1
		 284 264 1 261 285 0 285 283 1 286 262 0 284 286 1 281 287 1 287 278 1 288 282 1 277 288 1
		 289 276 1 287 289 1 275 290 1 290 288 1 274 291 1 291 290 1 289 291 1 283 292 1 292 287 1
		 293 284 1 288 293 1 285 294 0 294 292 1 295 286 0 293 295 1 292 296 1 296 289 1 290 297 1
		 297 293 1 298 297 1 291 298 1 296 298 1 294 299 0 299 296 1 300 295 0 297 300 1 301 300 0
		 298 301 1 299 301 0 303 302 1 302 250 1 252 303 1 305 304 1 304 251 1 249 305 1 304 306 1
		 306 253 1 254 307 1 307 303 1 302 308 1 308 248 1 309 305 1 247 309 1 308 310 1 310 246 1
		 311 309 1 245 311 1 310 312 1 312 244 1 313 311 1 243 313 1 306 314 1 314 255 1 256 315 1
		 315 307 1 314 316 1 316 257 1 258 317 1 317 315 1 316 318 1 318 259 1 260 319 1 319 317 1
		 318 320 1 320 261 1 262 321 1 321 319 1 320 322 1 322 285 1 286 323 1 323 321 1 322 324 1
		 324 294 1 295 325 1 325 323 1 324 326 1 326 299 1 300 327 1 327 325 1 301 328 1 328 327 1
		 326 328 1 312 329 1 329 242 1 330 313 1 241 330 1 329 331 1 331 240 1 332 330 1 239 332 1
		 333 238 1 331 333 1 237 334 1 334 332 1 333 335 1 335 236 1 336 334 1 235 336 1 335 337 1
		 337 234 1 338 336 1 233 338 1 337 339 1 339 232 1 340 338 1 231 340 1 339 341 1 341 230 1
		 342 340 1 229 342 1 341 343 1 343 228 1 227 344 1 344 342 1 343 345 1 345 226 1 346 344 1
		 225 346 1 223 347 1 347 346 1 345 348 1 348 224 1 221 349 1 349 347 1;
	setAttr ".ed[664:829]" 348 350 1 350 222 1 221 351 1 351 352 1 352 349 1 350 354 1
		 354 353 1 353 222 1 219 355 1 355 351 1 353 356 1 356 220 1 217 357 1 357 355 1 356 358 1
		 358 218 1 215 359 1 359 357 1 358 360 1 360 216 1 213 361 1 361 359 1 360 362 1 362 214 1
		 211 363 1 363 361 1 362 364 1 364 212 1 204 365 1 365 363 1 364 366 1 366 207 1 205 367 1
		 367 365 1 366 368 1 368 206 1 368 369 1 369 209 1 370 367 1 208 370 1 210 371 1 371 370 1
		 369 371 1 356 362 1 361 355 1 373 372 1 372 362 1 356 373 1 375 374 1 374 355 1 361 375 1
		 354 373 1 374 352 1 372 376 1 376 364 1 377 375 1 363 377 1 378 366 1 376 378 1 365 379 1
		 379 377 1 378 380 1 380 368 1 381 379 1 367 381 1 380 382 1 382 369 1 383 381 1 370 383 1
		 382 384 1 384 371 1 384 383 1 382 385 1 385 386 1 386 384 1 387 383 1 386 387 1 380 388 1
		 388 385 1 389 381 1 387 389 1 378 390 1 390 388 1 389 391 1 391 379 1 376 392 1 392 390 1
		 391 393 1 393 377 1 372 394 1 394 392 1 395 375 1 393 395 1 373 396 1 396 394 1 395 397 1
		 397 374 1 354 398 1 398 396 1 397 399 1 399 352 1 350 400 1 400 398 1 399 401 1 401 349 1
		 348 402 1 402 400 1 403 347 1 401 403 1 385 404 1 404 405 1 405 386 1 406 387 1 405 406 1
		 404 407 1 407 408 1 408 405 1 409 406 1 408 409 1 407 327 1 328 408 1 326 409 1 410 325 1
		 407 410 1 324 411 1 411 409 1 412 410 1 404 412 1 411 413 1 413 406 1 388 412 1 413 389 1
		 414 323 1 410 414 1 322 415 1 415 411 1 416 414 1 412 416 1 415 417 1 417 413 1 390 416 1
		 417 391 1 418 321 1 414 418 1 320 419 1 419 415 1 418 420 1 420 319 1 421 419 1 318 421 1
		 420 422 1 422 317 1 423 421 1 316 423 1 424 315 1 422 424 1 314 425 1 425 423 1 424 426 1
		 426 307 1 427 425 1 306 427 1 426 428 1 428 303 1 304 429 1 429 427 1;
	setAttr ".ed[830:927]" 428 308 1 309 429 1 430 310 1 428 430 1 311 431 1 431 429 1
		 432 312 1 430 432 1 313 433 1 433 431 1 434 329 1 432 434 1 330 435 1 435 433 1 329 335 1
		 336 330 1 434 337 1 338 435 1 434 436 1 436 339 1 340 437 1 437 435 1 432 438 1 438 436 1
		 439 433 1 437 439 1 430 440 1 440 438 1 441 431 1 439 441 1 426 440 1 441 427 1 442 341 1
		 436 442 1 342 443 1 443 437 1 438 444 1 444 442 1 445 439 1 443 445 1 440 446 1 446 444 1
		 447 441 1 445 447 1 424 446 1 447 425 1 442 448 1 448 343 1 344 449 1 449 443 1 444 450 1
		 450 448 1 449 451 1 451 445 1 446 452 1 452 450 1 451 453 1 453 447 1 422 452 1 453 423 1
		 448 454 1 454 345 1 455 449 1 346 455 1 454 402 1 403 455 1 450 456 1 456 454 1 457 451 1
		 455 457 1 452 458 1 458 456 1 459 453 1 457 459 1 420 458 1 459 421 1 460 394 1 398 460 1
		 395 461 1 461 399 1 462 398 1 402 462 1 399 463 1 463 403 1 394 416 1 417 395 1 460 414 1
		 415 461 1 456 462 1 463 457 1 458 464 1 464 462 1 465 459 1 463 465 1 464 460 1 461 465 1
		 464 418 1 419 465 1;
	setAttr -s 606 ".n";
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
	setAttr ".n[498:605]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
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
	setAttr -s 464 -ch 1856 ".fc[0:463]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 1 2 3
		f 4 4 5 -2 6
		mu 0 4 4 5 2 1
		f 4 -3 7 8 9
		mu 0 4 3 2 6 7
		f 4 -6 10 11 -8
		mu 0 4 2 5 8 6
		f 4 12 13 14 15
		mu 0 4 9 10 11 12
		f 4 16 17 18 -14
		mu 0 4 10 13 14 11
		f 4 19 20 21 22
		mu 0 4 15 16 17 18
		f 4 23 24 25 -21
		mu 0 4 16 19 20 17
		f 4 26 27 -4 28
		mu 0 4 21 22 0 3
		f 4 29 30 -5 31
		mu 0 4 23 24 5 4
		f 4 32 33 -27 34
		mu 0 4 25 26 22 21
		f 4 35 36 -30 37
		mu 0 4 27 28 24 23
		f 4 38 39 -33 40
		mu 0 4 29 30 26 25
		f 4 41 42 -36 43
		mu 0 4 31 32 28 27
		f 4 44 45 46 -39
		mu 0 4 29 33 34 30
		f 4 47 -42 48 49
		mu 0 4 35 32 31 36
		f 4 50 51 52 -46
		mu 0 4 33 37 38 34
		f 4 53 -50 54 55
		mu 0 4 39 35 36 40
		f 4 56 -51 57 58
		mu 0 4 41 37 33 42
		f 4 59 60 61 -54
		mu 0 4 39 43 44 35
		f 4 -58 62 63 64
		mu 0 4 42 33 45 46
		f 4 -62 65 66 67
		mu 0 4 35 44 47 48
		f 4 68 -63 -45 69
		mu 0 4 49 45 33 29
		f 4 70 71 -48 -68
		mu 0 4 48 50 32 35
		f 4 72 -64 73 74
		mu 0 4 51 46 45 52
		f 4 75 76 77 -67
		mu 0 4 47 53 54 48
		f 4 78 79 80 -75
		mu 0 4 52 55 56 51
		f 4 81 -77 82 83
		mu 0 4 57 54 53 58
		f 4 84 85 -74 -69
		mu 0 4 49 59 52 45
		f 4 86 -71 -78 87
		mu 0 4 60 50 48 54
		f 4 88 89 -79 -86
		mu 0 4 59 61 55 52
		f 4 90 -88 -82 91
		mu 0 4 62 60 54 57
		f 4 92 93 -80 94
		mu 0 4 63 64 56 55
		f 4 95 96 -84 97
		mu 0 4 65 66 57 58
		f 4 98 99 -93 100
		mu 0 4 67 68 64 63
		f 4 101 102 -96 103
		mu 0 4 69 70 66 65
		f 4 104 105 -99 106
		mu 0 4 71 72 68 67
		f 4 107 108 -102 109
		mu 0 4 73 74 70 69
		f 4 110 111 -105 112
		mu 0 4 75 76 72 71
		f 4 113 114 -108 115
		mu 0 4 77 78 74 73
		f 4 116 117 -95 -90
		mu 0 4 61 79 63 55
		f 4 118 -92 -97 119
		mu 0 4 80 62 57 66
		f 4 -41 120 121 -70
		mu 0 4 29 25 81 49
		f 4 -43 -72 122 123
		mu 0 4 28 32 50 82
		f 4 -35 124 125 -121
		mu 0 4 25 21 83 81
		f 4 -37 -124 126 127
		mu 0 4 24 28 82 84
		f 4 -10 128 -125 -29
		mu 0 4 3 7 83 21
		f 4 -11 -31 -128 129
		mu 0 4 8 5 24 84
		f 4 130 131 132 -16
		mu 0 4 12 85 86 9
		f 4 133 -18 134 135
		mu 0 4 87 14 13 88
		f 4 136 137 138 -23
		mu 0 4 18 89 90 15
		f 4 139 -25 140 141
		mu 0 4 91 20 19 92
		f 4 142 143 144 -132
		mu 0 4 85 93 94 86
		f 4 145 -136 146 147
		mu 0 4 95 87 88 96
		f 4 148 149 150 -138
		mu 0 4 89 97 98 90
		f 4 151 -142 152 153
		mu 0 4 99 91 92 100
		f 4 154 155 156 157
		mu 0 4 101 102 103 104
		f 4 158 159 160 161
		mu 0 4 105 106 107 108
		f 4 162 -144 163 -158
		mu 0 4 104 94 93 101
		f 4 164 -160 165 -148
		mu 0 4 96 107 106 95
		f 4 166 167 -150 168
		mu 0 4 109 110 98 97
		f 4 169 170 171 -154
		mu 0 4 100 111 112 99
		f 4 172 173 -167 174
		mu 0 4 113 114 110 109
		f 4 175 176 177 -171
		mu 0 4 111 115 116 112
		f 4 178 -156 179 180
		mu 0 4 117 103 102 118
		f 4 181 182 183 -162
		mu 0 4 108 119 120 105
		f 4 184 185 -173 186
		mu 0 4 121 122 114 113
		f 4 187 188 189 -177
		mu 0 4 115 123 124 116
		f 4 190 -181 191 192
		mu 0 4 125 117 118 126
		f 4 193 194 195 -183
		mu 0 4 119 127 128 120
		f 4 196 197 198 -185
		mu 0 4 121 129 130 122
		f 4 199 -189 200 201
		mu 0 4 131 124 123 132
		f 4 202 203 -101 -118
		mu 0 4 79 133 67 63
		f 4 204 -120 -103 205
		mu 0 4 134 80 66 70
		f 4 206 207 -193 208
		mu 0 4 135 136 125 126
		f 4 209 210 211 -195
		mu 0 4 127 137 138 128
		f 4 212 213 -198 214
		mu 0 4 139 140 130 129
		f 4 215 216 217 -202
		mu 0 4 132 141 142 131
		f 4 218 -107 -204 219
		mu 0 4 143 71 67 133
		f 4 220 221 -206 -109
		mu 0 4 74 144 134 70
		f 4 222 223 -113 -219
		mu 0 4 143 145 75 71
		f 4 224 -221 -115 225
		mu 0 4 146 144 74 78
		f 4 -111 226 227 228
		mu 0 4 76 75 147 148
		f 4 -114 229 230 231
		mu 0 4 78 77 149 150
		f 4 -224 232 233 -227
		mu 0 4 75 145 151 147
		f 4 -226 -232 234 235
		mu 0 4 146 78 150 152
		f 4 236 -228 237 238
		mu 0 4 153 148 147 154
		f 4 239 240 241 -231
		mu 0 4 149 155 156 150
		f 4 242 243 -238 -234
		mu 0 4 151 157 154 147
		f 4 244 -235 -242 245
		mu 0 4 158 152 150 156
		f 4 246 247 248 249
		mu 0 4 159 160 161 162
		f 4 250 251 252 253
		mu 0 4 163 164 165 166
		f 4 -250 254 255 256
		mu 0 4 159 162 167 168
		f 4 257 -252 258 259
		mu 0 4 169 165 164 170
		f 4 -256 260 -207 261
		mu 0 4 168 167 136 135
		f 4 262 -260 263 -211
		mu 0 4 137 169 170 138
		f 4 264 265 -213 266
		mu 0 4 171 172 140 139
		f 4 267 268 269 -217
		mu 0 4 141 173 174 142
		f 4 270 271 -265 272
		mu 0 4 175 176 172 171
		f 4 273 274 275 -269
		mu 0 4 173 177 178 174
		f 4 276 277 -271 278
		mu 0 4 179 180 176 175
		f 4 279 280 281 -275
		mu 0 4 177 181 182 178
		f 4 282 283 -277 284
		mu 0 4 183 184 180 179
		f 4 285 286 287 -281
		mu 0 4 181 185 186 182
		f 4 -249 288 -233 289
		mu 0 4 162 161 151 145
		f 4 -255 -290 -223 290
		mu 0 4 167 162 145 143
		f 4 -261 -291 -220 291
		mu 0 4 136 167 143 133
		f 4 -208 -292 -203 292
		mu 0 4 125 136 133 79
		f 4 -117 293 -191 -293
		mu 0 4 79 61 117 125
		f 4 -89 294 -179 -294
		mu 0 4 61 59 103 117
		f 4 -157 -295 -85 295
		mu 0 4 104 103 59 49
		f 4 -122 296 -163 -296
		mu 0 4 49 81 94 104
		f 4 -145 -297 -126 297
		mu 0 4 86 94 81 83
		f 4 -133 -298 -129 298
		mu 0 4 9 86 83 7
		f 4 -9 299 -13 -299
		mu 0 4 7 6 10 9
		f 4 -12 300 -17 -300
		mu 0 4 6 8 13 10
		f 4 -135 -301 -130 301
		mu 0 4 88 13 8 84
		f 4 -147 -302 -127 302
		mu 0 4 96 88 84 82
		f 4 -123 303 -165 -303
		mu 0 4 82 50 107 96
		f 4 -161 -304 -87 304
		mu 0 4 108 107 50 60
		f 4 -91 305 -182 -305
		mu 0 4 60 62 119 108
		f 4 -119 306 -194 -306
		mu 0 4 62 80 127 119
		f 4 307 -210 -307 -205
		mu 0 4 134 137 127 80
		f 4 308 -263 -308 -222
		mu 0 4 144 169 137 134
		f 4 309 -258 -309 -225
		mu 0 4 146 165 169 144
		f 4 -253 -310 -236 310
		mu 0 4 166 165 146 152
		f 4 -284 311 312 313
		mu 0 4 180 184 187 160
		f 4 -278 -314 -247 314
		mu 0 4 176 180 160 159
		f 4 -272 -315 -257 315
		mu 0 4 172 176 159 168
		f 4 -266 -316 -262 316
		mu 0 4 140 172 168 135
		f 4 -214 -317 -209 317
		mu 0 4 130 140 135 126
		f 4 -199 -318 -192 318
		mu 0 4 122 130 126 118
		f 4 -186 -319 -180 319
		mu 0 4 114 122 118 102
		f 4 -174 -320 -155 320
		mu 0 4 110 114 102 101
		f 4 -168 -321 -164 321
		mu 0 4 98 110 101 93
		f 4 -151 -322 -143 322
		mu 0 4 90 98 93 85
		f 4 -139 -323 -131 323
		mu 0 4 15 90 85 12
		f 4 -15 324 -20 -324
		mu 0 4 12 11 16 15
		f 4 -19 325 -24 -325
		mu 0 4 11 14 19 16
		f 4 -141 -326 -134 326
		mu 0 4 92 19 14 87
		f 4 -153 -327 -146 327
		mu 0 4 100 92 87 95
		f 4 328 -170 -328 -166
		mu 0 4 106 111 100 95
		f 4 329 -176 -329 -159
		mu 0 4 105 115 111 106
		f 4 330 -188 -330 -184
		mu 0 4 120 123 115 105
		f 4 -201 -331 -196 331
		mu 0 4 132 123 120 128
		f 4 332 -216 -332 -212
		mu 0 4 138 141 132 128
		f 4 333 -268 -333 -264
		mu 0 4 170 173 141 138
		f 4 334 -274 -334 -259
		mu 0 4 164 177 173 170
		f 4 335 -280 -335 -251
		mu 0 4 163 181 177 164
		f 4 336 -286 -336 337
		mu 0 4 188 185 181 163
		f 4 -289 338 339 -243
		mu 0 4 151 161 189 157
		f 4 -311 -245 340 341
		mu 0 4 166 152 158 190
		f 4 -248 -313 342 -339
		mu 0 4 161 160 187 189
		f 4 -254 -342 343 -338
		mu 0 4 163 166 190 188
		f 4 344 -55 345 346
		mu 0 4 191 40 36 192
		f 4 347 348 349 -53
		mu 0 4 38 193 194 34
		f 4 -346 -49 350 351
		mu 0 4 192 36 31 195
		f 4 -350 352 353 -47
		mu 0 4 34 194 196 30
		f 4 354 -351 -44 355
		mu 0 4 197 195 31 27
		f 4 356 357 -40 -354
		mu 0 4 196 198 26 30
		f 4 358 -356 -38 359
		mu 0 4 199 197 27 23
		f 4 360 361 -34 -358
		mu 0 4 198 200 22 26
		f 4 362 -360 -32 363
		mu 0 4 201 199 23 4
		f 4 364 365 -28 -362
		mu 0 4 200 202 0 22
		f 4 -7 366 367 -364
		mu 0 4 4 1 203 201
		f 4 -1 -366 368 -367
		mu 0 4 1 0 202 203
		f 4 -56 -345 369 -60
		mu 0 4 39 40 191 43
		f 4 -52 -57 370 -348
		mu 0 4 38 37 41 193
		f 4 371 372 -359 373
		mu 0 4 204 205 206 207
		f 4 374 375 -361 376
		mu 0 4 208 209 210 211
		f 4 377 -374 -363 378
		mu 0 4 212 204 207 213
		f 4 379 380 -365 -376
		mu 0 4 209 214 215 210
		f 4 381 -379 -368 382
		mu 0 4 216 212 213 217
		f 4 383 -383 -369 -381
		mu 0 4 214 216 217 215
		f 4 -355 -373 384 385
		mu 0 4 218 206 205 219
		f 4 -357 386 387 -377
		mu 0 4 211 220 221 208
		f 4 -352 -386 388 389
		mu 0 4 222 218 219 223
		f 4 -353 390 391 -387
		mu 0 4 220 224 225 221
		f 4 392 393 -347 -390
		mu 0 4 223 226 227 222
		f 4 394 -391 -349 395
		mu 0 4 228 225 224 229
		f 4 -370 -394 396 397
		mu 0 4 230 227 226 231
		f 4 -371 398 399 -396
		mu 0 4 229 232 233 228
		f 4 400 401 -61 -398
		mu 0 4 231 234 235 230
		f 4 402 -399 -59 403
		mu 0 4 236 233 232 237
		f 4 404 405 -66 -402
		mu 0 4 234 238 239 235
		f 4 406 -404 -65 407
		mu 0 4 240 236 237 241
		f 4 -76 -406 408 409
		mu 0 4 242 239 238 243
		f 4 -73 410 411 -408
		mu 0 4 241 244 245 240
		f 4 412 413 -83 -410
		mu 0 4 243 246 247 242
		f 4 414 -411 -81 415
		mu 0 4 248 245 244 249
		f 4 416 417 -98 -414
		mu 0 4 246 250 251 247
		f 4 418 -416 -94 419
		mu 0 4 252 248 249 253
		f 4 420 421 -104 -418
		mu 0 4 250 254 255 251
		f 4 422 -420 -100 423
		mu 0 4 256 252 253 257
		f 4 424 425 -110 -422
		mu 0 4 254 258 259 255
		f 4 426 -424 -106 427
		mu 0 4 260 256 257 261
		f 4 428 429 -116 -426
		mu 0 4 258 262 263 259
		f 4 430 -428 -112 431
		mu 0 4 264 260 261 265
		f 4 432 433 -230 -430
		mu 0 4 262 266 267 263
		f 4 434 -432 -229 435
		mu 0 4 268 264 265 269
		f 4 436 437 -240 -434
		mu 0 4 266 270 271 267
		f 4 438 -436 -237 439
		mu 0 4 272 268 269 273
		f 4 440 441 -241 -438
		mu 0 4 270 274 275 271
		f 4 442 -440 -239 443
		mu 0 4 276 272 273 277
		f 4 444 445 -246 -442
		mu 0 4 274 278 279 275
		f 4 446 -444 -244 447
		mu 0 4 280 276 277 281
		f 4 448 449 -341 -446
		mu 0 4 278 282 283 279
		f 4 450 -448 -340 451
		mu 0 4 284 280 281 285
		f 4 452 453 -344 -450
		mu 0 4 282 286 287 283
		f 4 454 -452 -343 455
		mu 0 4 288 284 285 289
		f 4 -337 -454 456 457
		mu 0 4 290 287 286 291
		f 4 -312 458 459 -456
		mu 0 4 289 292 293 288
		f 4 -287 -458 460 461
		mu 0 4 294 290 291 295
		f 4 -283 462 463 -459
		mu 0 4 292 296 297 293
		f 4 464 465 -288 -462
		mu 0 4 298 299 300 301
		f 4 466 -463 -285 467
		mu 0 4 302 303 304 305
		f 4 468 469 -282 -466
		mu 0 4 299 306 307 300
		f 4 470 -468 -279 471
		mu 0 4 308 302 305 309
		f 4 472 473 -276 -470
		mu 0 4 306 310 311 307
		f 4 474 -472 -273 475
		mu 0 4 312 308 309 313
		f 4 -270 -474 476 477
		mu 0 4 314 311 310 315
		f 4 -267 478 479 -476
		mu 0 4 313 316 317 312
		f 4 480 481 -218 -478
		mu 0 4 315 318 319 314
		f 4 482 -479 -215 483
		mu 0 4 320 317 316 321
		f 4 484 -200 -482 485
		mu 0 4 322 323 319 318
		f 4 486 487 -484 -197
		mu 0 4 324 325 320 321
		f 4 488 -190 -485 489
		mu 0 4 326 327 323 322
		f 4 490 491 -487 -187
		mu 0 4 328 329 325 324
		f 4 -489 492 493 -178
		mu 0 4 327 326 330 331
		f 4 -491 -175 494 495
		mu 0 4 329 328 332 333
		f 4 496 -172 -494 497
		mu 0 4 334 335 331 330
		f 4 498 499 -495 -169
		mu 0 4 336 337 333 332
		f 4 500 -152 -497 501
		mu 0 4 338 339 335 334
		f 4 502 503 -499 -149
		mu 0 4 340 341 337 336
		f 4 504 -140 -501 505
		mu 0 4 342 343 339 338
		f 4 506 507 -503 -137
		mu 0 4 344 345 341 340
		f 4 -507 -22 508 509
		mu 0 4 345 344 346 347
		f 4 -505 510 -509 -26
		mu 0 4 343 342 347 346
		f 4 511 -510 512 513
		mu 0 4 348 345 347 349
		f 4 514 515 -513 -511
		mu 0 4 342 350 349 347
		f 4 516 -508 -512 517
		mu 0 4 351 341 345 348
		f 4 518 519 -515 -506
		mu 0 4 338 352 350 342
		f 4 520 521 -504 -517
		mu 0 4 351 353 337 341
		f 4 522 -519 -502 523
		mu 0 4 354 352 338 334
		f 4 524 -524 -498 525
		mu 0 4 355 354 334 330
		f 4 526 527 -500 -522
		mu 0 4 353 356 333 337
		f 4 528 -526 -493 529
		mu 0 4 357 355 330 326
		f 4 530 531 -496 -528
		mu 0 4 356 358 329 333
		f 4 532 533 -530 -490
		mu 0 4 322 359 357 326
		f 4 534 -492 -532 535
		mu 0 4 360 325 329 358
		f 4 536 537 -523 -525
		mu 0 4 355 361 352 354
		f 4 538 -527 -521 539
		mu 0 4 362 356 353 351
		f 4 540 -520 -538 541
		mu 0 4 363 350 352 361
		f 4 542 543 -540 -518
		mu 0 4 348 364 362 351
		f 4 -543 -514 544 545
		mu 0 4 364 348 349 365
		f 4 -541 546 -545 -516
		mu 0 4 350 363 365 349
		f 4 547 548 -537 -529
		mu 0 4 357 366 361 355
		f 4 549 -531 -539 550
		mu 0 4 367 358 356 362
		f 4 551 552 -548 -534
		mu 0 4 359 368 366 357
		f 4 553 -536 -550 554
		mu 0 4 369 360 358 367
		f 4 -549 555 556 -542
		mu 0 4 361 366 370 363
		f 4 -551 -544 557 558
		mu 0 4 367 362 364 371
		f 4 559 -558 -546 560
		mu 0 4 372 371 364 365
		f 4 561 -561 -547 -557
		mu 0 4 370 372 365 363
		f 4 562 563 -556 -553
		mu 0 4 368 373 370 366
		f 4 564 -555 -559 565
		mu 0 4 374 369 367 371
		f 4 566 -566 -560 567
		mu 0 4 375 374 371 372
		f 4 568 -568 -562 -564
		mu 0 4 373 375 372 370
		f 4 569 570 -467 571
		mu 0 4 376 377 378 379
		f 4 572 573 -465 574
		mu 0 4 380 381 382 383
		f 4 -469 -574 575 576
		mu 0 4 384 382 381 385
		f 4 -471 577 578 -572
		mu 0 4 379 386 387 376
		f 4 579 580 -464 -571
		mu 0 4 377 388 389 378
		f 4 581 -575 -461 582
		mu 0 4 390 380 383 391
		f 4 583 584 -460 -581
		mu 0 4 388 392 393 389
		f 4 585 -583 -457 586
		mu 0 4 394 390 391 395
		f 4 587 588 -455 -585
		mu 0 4 392 396 397 393
		f 4 589 -587 -453 590
		mu 0 4 398 394 395 399
		f 4 -473 -577 591 592
		mu 0 4 400 384 385 401
		f 4 -475 593 594 -578
		mu 0 4 386 402 403 387
		f 4 -477 -593 595 596
		mu 0 4 404 400 401 405
		f 4 -480 597 598 -594
		mu 0 4 402 406 407 403
		f 4 -481 -597 599 600
		mu 0 4 408 404 405 409
		f 4 -483 601 602 -598
		mu 0 4 406 410 411 407
		f 4 -486 -601 603 604
		mu 0 4 412 408 409 413
		f 4 -488 605 606 -602
		mu 0 4 410 414 415 411
		f 4 -533 -605 607 608
		mu 0 4 416 412 413 417
		f 4 -535 609 610 -606
		mu 0 4 414 418 419 415
		f 4 -552 -609 611 612
		mu 0 4 420 416 417 421
		f 4 -554 613 614 -610
		mu 0 4 418 422 423 419
		f 4 -563 -613 615 616
		mu 0 4 424 420 421 425
		f 4 -565 617 618 -614
		mu 0 4 422 426 427 423
		f 4 -567 619 620 -618
		mu 0 4 426 428 429 427
		f 4 -569 -617 621 -620
		mu 0 4 428 424 425 429
		f 4 622 623 -451 -589
		mu 0 4 396 430 431 397
		f 4 624 -591 -449 625
		mu 0 4 432 398 399 433
		f 4 626 627 -447 -624
		mu 0 4 430 434 435 431
		f 4 628 -626 -445 629
		mu 0 4 436 432 433 437
		f 4 630 -443 -628 631
		mu 0 4 438 439 435 434
		f 4 632 633 -630 -441
		mu 0 4 440 441 436 437
		f 4 634 635 -439 -631
		mu 0 4 438 442 443 439
		f 4 636 -633 -437 637
		mu 0 4 444 441 440 445
		f 4 638 639 -435 -636
		mu 0 4 442 446 447 443
		f 4 640 -638 -433 641
		mu 0 4 448 444 445 449
		f 4 642 643 -431 -640
		mu 0 4 446 450 451 447
		f 4 644 -642 -429 645
		mu 0 4 452 448 449 453
		f 4 646 647 -427 -644
		mu 0 4 450 454 455 451
		f 4 648 -646 -425 649
		mu 0 4 456 452 453 457
		f 4 -423 -648 650 651
		mu 0 4 458 455 454 459
		f 4 -421 652 653 -650
		mu 0 4 457 460 461 456
		f 4 654 655 -419 -652
		mu 0 4 459 462 463 458
		f 4 656 -653 -417 657
		mu 0 4 464 461 460 465
		f 4 -413 658 659 -658
		mu 0 4 465 466 467 464
		f 4 -415 -656 660 661
		mu 0 4 468 463 462 469
		f 4 -409 662 663 -659
		mu 0 4 466 470 471 467
		f 4 -412 -662 664 665
		mu 0 4 472 468 469 473
		f 4 -663 666 667 668
		mu 0 4 471 470 474 475
		f 4 -666 669 670 671
		mu 0 4 472 473 476 477
		f 4 -405 672 673 -667
		mu 0 4 470 478 479 474
		f 4 -407 -672 674 675
		mu 0 4 480 472 477 481
		f 4 -401 676 677 -673
		mu 0 4 478 482 483 479
		f 4 -403 -676 678 679
		mu 0 4 484 480 481 485
		f 4 -397 680 681 -677
		mu 0 4 482 486 487 483
		f 4 -400 -680 682 683
		mu 0 4 488 484 485 489
		f 4 -393 684 685 -681
		mu 0 4 486 490 491 487
		f 4 -395 -684 686 687
		mu 0 4 492 488 489 493
		f 4 -389 688 689 -685
		mu 0 4 490 494 495 491
		f 4 -392 -688 690 691
		mu 0 4 496 492 493 497
		f 4 -385 692 693 -689
		mu 0 4 494 498 499 495
		f 4 -388 -692 694 695
		mu 0 4 500 496 497 501
		f 4 -372 696 697 -693
		mu 0 4 498 502 503 499
		f 4 -375 -696 698 699
		mu 0 4 504 500 501 505
		f 4 700 701 -380 -700
		mu 0 4 505 506 507 504
		f 4 702 -697 -378 703
		mu 0 4 508 503 502 509
		f 4 -382 704 705 -704
		mu 0 4 509 510 511 508
		f 4 -384 -702 706 -705
		mu 0 4 510 507 506 511
		f 4 -683 -679 707 -687
		mu 0 4 489 485 481 493
		f 4 -682 -686 708 -678
		mu 0 4 483 487 491 479
		f 4 709 710 -708 711
		mu 0 4 512 513 493 481
		f 4 712 713 -709 714
		mu 0 4 514 515 479 491
		f 4 -675 -671 715 -712
		mu 0 4 481 477 476 512
		f 4 -674 -714 716 -668
		mu 0 4 474 479 515 475
		f 4 717 718 -691 -711
		mu 0 4 513 516 497 493
		f 4 719 -715 -690 720
		mu 0 4 517 514 491 495
		f 4 721 -695 -719 722
		mu 0 4 518 501 497 516
		f 4 723 724 -721 -694
		mu 0 4 499 519 517 495
		f 4 725 726 -699 -722
		mu 0 4 518 520 505 501
		f 4 727 -724 -698 728
		mu 0 4 521 519 499 503
		f 4 729 730 -701 -727
		mu 0 4 520 522 506 505
		f 4 731 -729 -703 732
		mu 0 4 523 521 503 508
		f 4 -707 -731 733 734
		mu 0 4 511 506 522 524
		f 4 -706 -735 735 -733
		mu 0 4 508 511 524 523
		f 4 736 737 738 -734
		mu 0 4 522 525 526 524
		f 4 739 -736 -739 740
		mu 0 4 527 523 524 526
		f 4 741 742 -737 -730
		mu 0 4 520 528 525 522
		f 4 743 -732 -740 744
		mu 0 4 529 521 523 527
		f 4 -742 -726 745 746
		mu 0 4 528 520 518 530
		f 4 -744 747 748 -728
		mu 0 4 521 529 531 519
		f 4 -746 -723 749 750
		mu 0 4 530 518 516 532
		f 4 -749 751 752 -725
		mu 0 4 519 531 533 517
		f 4 753 754 -750 -718
		mu 0 4 513 534 532 516
		f 4 755 -720 -753 756
		mu 0 4 535 514 517 533
		f 4 -754 -710 757 758
		mu 0 4 534 513 512 536
		f 4 -756 759 760 -713
		mu 0 4 514 535 537 515
		f 4 -758 -716 761 762
		mu 0 4 536 512 476 538
		f 4 -761 763 764 -717
		mu 0 4 515 537 539 475
		f 4 -762 -670 765 766
		mu 0 4 538 476 473 540
		f 4 -765 767 768 -669
		mu 0 4 475 539 541 471
		f 4 769 770 -766 -665
		mu 0 4 469 542 540 473
		f 4 771 -664 -769 772
		mu 0 4 543 467 471 541
		f 4 773 774 775 -738
		mu 0 4 525 544 545 526
		f 4 776 -741 -776 777
		mu 0 4 546 527 526 545
		f 4 778 779 780 -775
		mu 0 4 544 547 548 545
		f 4 781 -778 -781 782
		mu 0 4 549 546 545 548
		f 4 783 -621 784 -780
		mu 0 4 547 427 429 548
		f 4 785 -783 -785 -622
		mu 0 4 425 549 548 429
		f 4 786 -619 -784 787
		mu 0 4 550 423 427 547
		f 4 788 789 -786 -616
		mu 0 4 421 551 549 425
		f 4 790 -788 -779 791
		mu 0 4 552 550 547 544
		f 4 792 793 -782 -790
		mu 0 4 551 553 546 549
		f 4 794 -792 -774 -743
		mu 0 4 528 552 544 525
		f 4 795 -745 -777 -794
		mu 0 4 553 529 527 546
		f 4 796 -615 -787 797
		mu 0 4 554 419 423 550
		f 4 798 799 -789 -612
		mu 0 4 417 555 551 421
		f 4 800 -798 -791 801
		mu 0 4 556 554 550 552
		f 4 802 803 -793 -800
		mu 0 4 555 557 553 551
		f 4 -795 -747 804 -802
		mu 0 4 552 528 530 556
		f 4 -796 -804 805 -748
		mu 0 4 529 553 557 531
		f 4 806 -611 -797 807
		mu 0 4 558 415 419 554
		f 4 808 809 -799 -608
		mu 0 4 413 559 555 417
		f 4 810 811 -607 -807
		mu 0 4 558 560 411 415
		f 4 812 -809 -604 813
		mu 0 4 561 559 413 409
		f 4 814 815 -603 -812
		mu 0 4 560 562 407 411
		f 4 816 -814 -600 817
		mu 0 4 563 561 409 405
		f 4 818 -599 -816 819
		mu 0 4 564 403 407 562
		f 4 820 821 -818 -596
		mu 0 4 401 565 563 405
		f 4 822 823 -595 -819
		mu 0 4 564 566 387 403
		f 4 824 -821 -592 825
		mu 0 4 567 565 401 385
		f 4 -579 -824 826 827
		mu 0 4 376 387 566 568
		f 4 -576 828 829 -826
		mu 0 4 385 381 569 567
		f 4 -570 -828 830 -580
		mu 0 4 377 376 568 388
		f 4 -573 -582 831 -829
		mu 0 4 381 380 390 569
		f 4 832 -584 -831 833
		mu 0 4 570 392 388 568
		f 4 834 835 -832 -586
		mu 0 4 394 571 569 390
		f 4 836 -588 -833 837
		mu 0 4 572 396 392 570
		f 4 838 839 -835 -590
		mu 0 4 398 573 571 394
		f 4 840 -623 -837 841
		mu 0 4 574 430 396 572
		f 4 842 843 -839 -625
		mu 0 4 432 575 573 398
		f 4 -627 844 -635 -632
		mu 0 4 434 430 442 438
		f 4 -629 -634 -637 845
		mu 0 4 432 436 441 444
		f 4 -845 -841 846 -639
		mu 0 4 442 430 574 446
		f 4 -846 -641 847 -843
		mu 0 4 432 444 448 575
		f 4 -847 848 849 -643
		mu 0 4 446 574 576 450
		f 4 -848 -645 850 851
		mu 0 4 575 448 452 577
		f 4 852 853 -849 -842
		mu 0 4 572 578 576 574
		f 4 854 -844 -852 855
		mu 0 4 579 573 575 577
		f 4 856 857 -853 -838
		mu 0 4 570 580 578 572
		f 4 858 -840 -855 859
		mu 0 4 581 571 573 579
		f 4 860 -857 -834 -827
		mu 0 4 566 580 570 568
		f 4 861 -830 -836 -859
		mu 0 4 581 567 569 571
		f 4 862 -647 -850 863
		mu 0 4 582 454 450 576
		f 4 864 865 -851 -649
		mu 0 4 456 583 577 452
		f 4 866 867 -864 -854
		mu 0 4 578 584 582 576
		f 4 868 -856 -866 869
		mu 0 4 585 579 577 583
		f 4 870 871 -867 -858
		mu 0 4 580 586 584 578
		f 4 872 -860 -869 873
		mu 0 4 587 581 579 585
		f 4 -823 874 -871 -861
		mu 0 4 566 564 586 580
		f 4 -825 -862 -873 875
		mu 0 4 565 567 581 587
		f 4 -651 -863 876 877
		mu 0 4 459 454 582 588
		f 4 -654 878 879 -865
		mu 0 4 456 461 589 583
		f 4 -877 -868 880 881
		mu 0 4 588 582 584 590
		f 4 -880 882 883 -870
		mu 0 4 583 589 591 585
		f 4 -881 -872 884 885
		mu 0 4 590 584 586 592
		f 4 -884 886 887 -874
		mu 0 4 585 591 593 587
		f 4 -875 -820 888 -885
		mu 0 4 586 564 562 592
		f 4 -876 -888 889 -822
		mu 0 4 565 587 593 563
		f 4 890 891 -655 -878
		mu 0 4 588 594 462 459
		f 4 892 -879 -657 893
		mu 0 4 595 589 461 464
		f 4 894 -770 -661 -892
		mu 0 4 594 542 469 462
		f 4 895 -894 -660 -772
		mu 0 4 543 595 464 467
		f 4 896 897 -891 -882
		mu 0 4 590 596 594 588
		f 4 898 -883 -893 899
		mu 0 4 597 591 589 595
		f 4 900 901 -897 -886
		mu 0 4 592 598 596 590
		f 4 902 -887 -899 903
		mu 0 4 599 593 591 597
		f 4 -815 904 -901 -889
		mu 0 4 562 560 598 592
		f 4 -817 -890 -903 905
		mu 0 4 561 563 593 599
		f 4 906 -759 -763 907
		mu 0 4 600 534 536 538
		f 4 908 909 -764 -760
		mu 0 4 535 601 539 537
		f 4 910 -767 -771 911
		mu 0 4 602 538 540 542
		f 4 912 913 -773 -768
		mu 0 4 539 603 543 541
		f 4 -805 -751 -755 914
		mu 0 4 556 530 532 534
		f 4 -806 915 -757 -752
		mu 0 4 531 557 535 533
		f 4 916 -801 -915 -907
		mu 0 4 600 554 556 534
		f 4 917 -909 -916 -803
		mu 0 4 555 601 535 557
		f 4 918 -912 -895 -898
		mu 0 4 596 602 542 594
		f 4 919 -900 -896 -914
		mu 0 4 603 597 595 543
		f 4 920 921 -919 -902
		mu 0 4 598 604 602 596
		f 4 922 -904 -920 923
		mu 0 4 605 599 597 603
		f 4 -908 -911 -922 924
		mu 0 4 600 538 602 604
		f 4 -910 925 -924 -913
		mu 0 4 539 601 605 603
		f 4 -917 -925 926 -808
		mu 0 4 554 600 604 558
		f 4 -918 -810 927 -926
		mu 0 4 601 555 559 605
		f 4 -811 -927 -921 -905
		mu 0 4 560 558 604 598
		f 4 -813 -906 -923 -928
		mu 0 4 559 561 599 605;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".ndt" 0;
	setAttr ".vcs" 2;
createNode transform -n "HAIR1_Usy1" -p "PlayerMale_Hair1";
	rename -uid "46662A86-4380-5260-49FA-619492371C60";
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
createNode mesh -n "HAIR1_Usy1Shape" -p "HAIR1_Usy1";
	rename -uid "DBFEA7C1-4582-33FA-389A-EE8963DAF7D2";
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
createNode mesh -n "HAIR1_Usy1ShapeOrig" -p "HAIR1_Usy1";
	rename -uid "7EEC77B9-47F6-0713-E39C-DDB4E1083079";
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
	setAttr ".vt[0:165]"  -5.9804894e-05 183.48954773 11.34405041 -5.9804894e-05 182.82046509 11.67338562
		 0.68663889 182.84260559 11.90785122 0.66061062 183.45414734 11.2517004 -0.66073018 183.45414734 11.2517004
		 -0.68675858 182.84260559 11.90785122 -5.9804894e-05 181.88237 11.98995304 0.64044422 181.89038086 12.030150414
		 -0.64056391 181.89038086 12.030150414 0.66192293 182.40260315 12.088077545 -5.9804894e-05 182.33496094 11.84388733
		 -0.66204262 182.40260315 12.088077545 0.70068675 183.22088623 11.62531948 -5.9804894e-05 183.26370239 11.59782219
		 -0.70080644 183.22088623 11.62531948 0.6023652 183.4183197 10.87618732 -5.9804894e-05 183.38305664 10.99714947
		 -0.60248482 183.4183197 10.87618732 0.53341198 183.22454834 10.61514091 -5.9804894e-05 183.16693115 10.6932354
		 -0.53353155 183.22454834 10.61514091 0.52476841 182.8147583 10.42470932 -5.9804894e-05 182.75784302 10.50826645
		 -0.52488798 182.8147583 10.42470932 0.53389931 182.36479187 10.53097153 -5.9804894e-05 182.35339355 10.64255428
		 -0.53401893 182.36479187 10.53097153 0.52043307 182.014923096 10.87435627 -5.9804894e-05 182.048828125 10.96818733
		 -0.52055264 182.014923096 10.87435627 0.55385107 181.82373047 11.32363129 -5.9804894e-05 181.83866882 11.39654827
		 -0.55397063 181.82373047 11.32363129 0.58827919 181.78181458 11.71810246 -5.9804894e-05 181.78250122 11.77527428
		 -0.58839869 181.78181458 11.71810246 1.37869501 182.65383911 11.59584141 1.38433444 182.99894714 11.3434391
		 -1.36975741 183.28924561 11.047267914 -1.38445389 182.99894714 11.3434391 1.31932008 182.26521301 11.69209385
		 -1.3788147 182.65383911 11.59584141 -1.31943953 182.26521301 11.69209385 1.28957617 181.88696289 11.72987366
		 -1.28969562 181.88696289 11.72987366 1.36963797 183.28924561 11.047267914 1.3268975 183.42166138 10.63825226
		 -1.32701719 183.42166138 10.63825226 1.20095944 183.17622375 10.30780602 -1.20107901 183.17622375 10.30780602
		 1.13997412 182.728302 10.2263422 -1.14009368 182.728302 10.2263422 1.11810458 182.30303955 10.34859467
		 -1.11822402 182.30303955 10.34859467 1.12041521 181.94641113 10.62431526 -1.1205349 181.94641113 10.62431526
		 1.15442371 181.74116516 10.98551083 -1.1545434 181.74116516 10.98551083 1.18523097 181.70806885 11.44028473
		 -1.18535054 181.70806885 11.44028473 1.77593803 182.56971741 10.01922226 1.69813025 182.19752502 10.14464664
		 -1.6982497 182.19752502 10.14464664 -1.77605748 182.56971741 10.01922226 2.39256001 182.19615173 9.8241148
		 2.23573017 181.87713623 10.0016880035 -2.23584962 181.87713623 10.0016880035 -2.39267993 182.19615173 9.8241148
		 2.83601809 181.7036438 9.68425083 2.67652059 181.47854614 9.87475681 -2.67664027 181.47854614 9.87475681
		 -2.83613777 181.7036438 9.68425083 1.67081726 181.83003235 10.4024992 -1.6709367 181.83003235 10.4024992
		 2.15833449 181.60339355 10.27878189 -2.15845394 181.60339355 10.27878189 2.59858918 181.27185059 10.12191486
		 -2.59870934 181.27185059 10.12191486 3.17973137 181.20391846 9.58233166 3.054046392 181.029190063 9.74894619
		 -3.054166079 181.029190063 9.74894619 -3.17985106 181.20391846 9.58233166 2.98464251 180.86671448 9.96872711
		 -2.98476219 180.86671448 9.96872711 1.68246305 181.62220764 10.75423241 -1.68258274 181.62220764 10.75423241
		 2.16534829 181.436203 10.57005119 -2.16546774 181.436203 10.57005119 2.60957313 181.11628723 10.37980938
		 -2.60969329 181.11628723 10.37980938 2.97939777 180.75350952 10.18462944 -2.97951746 180.75350952 10.18462944
		 1.93594587 182.94726563 10.051516533 -1.93606532 182.94726563 10.051516533 2.56517839 182.43489075 9.81525707
		 -2.56529808 182.43489075 9.81525707 3.078173876 181.8973999 9.64263535 -3.078293562 181.8973999 9.64263535
		 3.44208241 181.33973694 9.50984955 -3.44220209 181.33973694 9.50984955 1.78840184 181.63755798 11.14408779
		 -1.78852129 181.63755798 11.14408779 2.28267407 181.37817383 10.87854481 -2.28279376 181.37817383 10.87854481
		 2.71021819 181.048782349 10.64061832 -2.71033788 181.048782349 10.64061832 3.068416119 180.68638611 10.40189934
		 -3.068535805 180.68638611 10.40189934 3.31109333 180.34182739 10.043985367 3.3746295 180.30981445 10.2162056
		 -3.37474918 180.30981445 10.2162056 -3.31121349 180.34182739 10.043985367 3.32314587 180.41766357 9.84814835
		 -3.32326603 180.41766357 9.84814835 3.40599847 180.49499512 9.66654968 -3.40611863 180.49499512 9.66654968
		 3.55671716 180.5894928 9.51422119 -3.55683732 180.5894928 9.51422119 3.7830801 180.66477966 9.46881866
		 -3.78319979 180.66477966 9.46881866 3.73610997 180.05229187 9.68798733 3.65113997 179.98551941 9.85078716
		 -3.65125966 179.98551941 9.85078716 -3.73622966 180.05229187 9.68798733 4.012333393 179.89486694 9.7525301
		 3.93317986 179.81477356 9.9102478 -3.93330002 179.81477356 9.9102478 -4.012453079 179.89486694 9.7525301
		 3.79726982 180.12159729 9.60512829 -3.79738998 180.12159729 9.60512829 3.99783587 180.089416504 9.60363197
		 -3.99795556 180.089416504 9.60363197 3.60959959 179.9778595 9.95786762 -3.60971928 179.9778595 9.95786762
		 3.66581988 179.9168396 10.062427521 -3.66594005 179.9168396 10.062427521 2.095726967 183.08883667 10.36451054
		 -2.095846415 183.08883667 10.36451054 2.73284984 182.48748779 10.036018372 -2.73297 182.48748779 10.036018372
		 3.15953493 181.86253357 9.86551666 -3.15965462 181.86253357 9.86551666 3.52738285 181.31681824 9.74144077
		 -3.52750254 181.31681824 9.74144077 3.83488369 180.67585754 9.65999222 -3.83500338 180.67585754 9.65999222
		 4.014649868 180.16571045 9.71214676 -4.014769554 180.16571045 9.71214676 4.050080299 179.95056152 9.80671787
		 -4.050199986 179.95056152 9.80671787 3.95992017 179.92320251 9.92391777 -3.96003985 179.92320251 9.92391777
		 3.74564886 179.99378967 10.09353447 -3.74576855 179.99378967 10.09353447 3.50384188 180.35536194 10.25550652
		 -3.50396156 180.35536194 10.25550652 3.88728046 180.19776917 9.83064747 3.80584693 180.16816711 9.93658829
		 -3.80596662 180.16816711 9.93658829 -3.88740015 180.19776917 9.83064747 3.73476005 180.17164612 10.077887535
		 -3.73487973 180.17164612 10.077887535 3.93659019 180.23806763 9.76459694 -3.93670988 180.23806763 9.76459694
		 3.59465027 180.42729187 10.18569756 -3.59476995 180.42729187 10.18569756;
	setAttr ".vt[166:211]" 3.75753021 180.63693237 9.77993679 -3.75765038 180.63693237 9.77993679
		 3.69199848 180.57859802 9.92685032 -3.69211864 180.57859802 9.92685032 3.6629107 180.50379944 10.076008797
		 -3.66303039 180.50379944 10.076008797 3.20881844 180.75201416 10.48148251 -3.20893812 180.75201416 10.48148251
		 2.88223362 181.14840698 10.75321293 -2.88235378 181.14840698 10.75321293 2.4491117 181.51861572 11.056851387
		 -2.44923139 181.51861572 11.056851387 1.91814446 181.85275269 11.32148361 -1.91826391 181.85275269 11.32148361
		 3.46700978 181.25621033 9.87908649 -3.46712995 181.25621033 9.87908649 3.46114802 181.14953613 10.12392139
		 -3.46126771 181.14953613 10.12392139 3.38919473 181.025894165 10.27768707 -3.38931489 181.025894165 10.27768707
		 3.29224777 180.90357971 10.37696743 -3.29236746 180.90357971 10.37696743 3.030290127 181.30493164 10.68865871
		 -3.030409813 181.30493164 10.68865871 2.60044026 181.73092651 11.042178154 -2.60055995 181.73092651 11.042178154
		 1.95561278 182.10292053 11.32714558 -1.95573223 182.10292053 11.32714558 2.031725883 182.4228363 11.26399899
		 -2.03184557 182.4228363 11.26399899 2.64281106 181.97567749 10.89706326 -2.64293122 181.97567749 10.89706326
		 3.073761702 181.48181152 10.5760498 -3.073881388 181.48181152 10.5760498 2.069755554 183.0075683594 10.71065235
		 -2.06987524 183.0075683594 10.71065235 2.70464468 182.41055298 10.28569984 -2.70476437 182.41055298 10.28569984
		 3.13947368 181.90306091 10.075178146 -3.13959336 181.90306091 10.075178146 3.077808142 181.68304443 10.31939793
		 -3.077928305 181.68304443 10.31939793 2.71347356 182.21936035 10.6029129 -2.71359372 182.21936035 10.6029129
		 2.030770302 182.75160217 11.017838478 -2.03088975 182.75160217 11.017838478;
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
createNode skinCluster -n "HAIR1_Hair1_skinCluster";
	rename -uid "6792B9B7-4064-8323-2488-0A8FCE8938B1";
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
createNode skinCluster -n "HAIR1_Boroda1_skinCluster";
	rename -uid "2A99F39A-4567-8927-079A-5C8283C341DB";
	setAttr -s 466 ".wl";
	setAttr ".wl[0:465].w"
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
		1 2 1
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
createNode skinCluster -n "HAIR1_Usy1_skinCluster";
	rename -uid "45231FC3-4737-03B3-1F54-F6924869C97A";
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
createNode phong -n "skeldarTexture_PlayerMale_Hair1";
	rename -uid "2C8C1512-43D9-9D8C-0CCC-AD90208CC9EC";
	addAttr -ci true -sn "skeldarTexture" -ln "skeldarTexture" -dt "string";
	setAttr ".dc" 1;
	setAttr ".sc" -type "float3" 0.2 0.2 0.2 ;
	setAttr ".rfl" 0;
	setAttr ".skeldarTexture" -type "string" "PlayerMale/PlayerMale_Hair1_Color.jpg";
createNode file -n "PlayerMale_Hair1_color";
	rename -uid "CAA1C79A-4E85-1C27-B2FD-49B40541A700";
	addAttr -ci true -sn "skeldarAssetImage" -ln "skeldarAssetImage" -dt "string";
	setAttr ".ftn" -type "string" "PlayerMale/PlayerMale_Hair1_Color.jpg";
	setAttr ".cs" -type "string" "sRGB";
	setAttr ".ifr" yes;
	setAttr ".skeldarAssetImage" -type "string" "PlayerMale/PlayerMale_Hair1_Color.jpg";
createNode place2dTexture -n "PlayerMale_Hair1_color_place2d";
	rename -uid "1CEB05B9-4398-2B1F-9EFB-AFB0CF6F1EC8";
createNode shadingEngine -n "skeldarTexture_PlayerMale_Hair1SG";
	rename -uid "FBE7C35B-4ABB-EFBA-919F-ED8C140F26FF";
	setAttr ".ihi" 0;
	setAttr -s 3 ".dsm";
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo1";
	rename -uid "DA4A4CC4-4E36-EAD4-F146-7BAF17326429";
createNode dagPose -n "bindPose1";
	rename -uid "984ED5F9-4AD2-D7ED-C4DB-74A4E0396225";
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
connectAttr "HAIR1_Hair1_skinCluster.og[0]" "HAIR1_Hair1Shape.i";
connectAttr "HAIR1_Boroda1_skinCluster.og[0]" "HAIR1_Boroda1Shape.i";
connectAttr "HAIR1_Usy1_skinCluster.og[0]" "HAIR1_Usy1Shape.i";
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "skeldarTexture_PlayerMale_Hair1SG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "skeldarTexture_PlayerMale_Hair1SG.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "HAIR1_Hair1ShapeOrig.w" "HAIR1_Hair1_skinCluster.ip[0].ig";
connectAttr "HAIR1_Hair1ShapeOrig.o" "HAIR1_Hair1_skinCluster.orggeom[0]";
connectAttr "Spine4.wm" "HAIR1_Hair1_skinCluster.ma[0]";
connectAttr "Neck.wm" "HAIR1_Hair1_skinCluster.ma[1]";
connectAttr "Head.wm" "HAIR1_Hair1_skinCluster.ma[2]";
connectAttr "Jaw.wm" "HAIR1_Hair1_skinCluster.ma[3]";
connectAttr "Right_Eye.wm" "HAIR1_Hair1_skinCluster.ma[4]";
connectAttr "Left_Eye.wm" "HAIR1_Hair1_skinCluster.ma[5]";
connectAttr "Right_Shoulder.wm" "HAIR1_Hair1_skinCluster.ma[6]";
connectAttr "Left_Shoulder.wm" "HAIR1_Hair1_skinCluster.ma[7]";
connectAttr "Spine4.liw" "HAIR1_Hair1_skinCluster.lw[0]";
connectAttr "Neck.liw" "HAIR1_Hair1_skinCluster.lw[1]";
connectAttr "Head.liw" "HAIR1_Hair1_skinCluster.lw[2]";
connectAttr "Jaw.liw" "HAIR1_Hair1_skinCluster.lw[3]";
connectAttr "Right_Eye.liw" "HAIR1_Hair1_skinCluster.lw[4]";
connectAttr "Left_Eye.liw" "HAIR1_Hair1_skinCluster.lw[5]";
connectAttr "Right_Shoulder.liw" "HAIR1_Hair1_skinCluster.lw[6]";
connectAttr "Left_Shoulder.liw" "HAIR1_Hair1_skinCluster.lw[7]";
connectAttr "Spine4.obcc" "HAIR1_Hair1_skinCluster.ifcl[0]";
connectAttr "Neck.obcc" "HAIR1_Hair1_skinCluster.ifcl[1]";
connectAttr "Head.obcc" "HAIR1_Hair1_skinCluster.ifcl[2]";
connectAttr "Jaw.obcc" "HAIR1_Hair1_skinCluster.ifcl[3]";
connectAttr "Right_Eye.obcc" "HAIR1_Hair1_skinCluster.ifcl[4]";
connectAttr "Left_Eye.obcc" "HAIR1_Hair1_skinCluster.ifcl[5]";
connectAttr "Right_Shoulder.obcc" "HAIR1_Hair1_skinCluster.ifcl[6]";
connectAttr "Left_Shoulder.obcc" "HAIR1_Hair1_skinCluster.ifcl[7]";
connectAttr "bindPose1.msg" "HAIR1_Hair1_skinCluster.bp";
connectAttr "HAIR1_Boroda1ShapeOrig.w" "HAIR1_Boroda1_skinCluster.ip[0].ig";
connectAttr "HAIR1_Boroda1ShapeOrig.o" "HAIR1_Boroda1_skinCluster.orggeom[0]";
connectAttr "Spine4.wm" "HAIR1_Boroda1_skinCluster.ma[0]";
connectAttr "Neck.wm" "HAIR1_Boroda1_skinCluster.ma[1]";
connectAttr "Head.wm" "HAIR1_Boroda1_skinCluster.ma[2]";
connectAttr "Jaw.wm" "HAIR1_Boroda1_skinCluster.ma[3]";
connectAttr "Right_Eye.wm" "HAIR1_Boroda1_skinCluster.ma[4]";
connectAttr "Left_Eye.wm" "HAIR1_Boroda1_skinCluster.ma[5]";
connectAttr "Spine4.liw" "HAIR1_Boroda1_skinCluster.lw[0]";
connectAttr "Neck.liw" "HAIR1_Boroda1_skinCluster.lw[1]";
connectAttr "Head.liw" "HAIR1_Boroda1_skinCluster.lw[2]";
connectAttr "Jaw.liw" "HAIR1_Boroda1_skinCluster.lw[3]";
connectAttr "Right_Eye.liw" "HAIR1_Boroda1_skinCluster.lw[4]";
connectAttr "Left_Eye.liw" "HAIR1_Boroda1_skinCluster.lw[5]";
connectAttr "Spine4.obcc" "HAIR1_Boroda1_skinCluster.ifcl[0]";
connectAttr "Neck.obcc" "HAIR1_Boroda1_skinCluster.ifcl[1]";
connectAttr "Head.obcc" "HAIR1_Boroda1_skinCluster.ifcl[2]";
connectAttr "Jaw.obcc" "HAIR1_Boroda1_skinCluster.ifcl[3]";
connectAttr "Right_Eye.obcc" "HAIR1_Boroda1_skinCluster.ifcl[4]";
connectAttr "Left_Eye.obcc" "HAIR1_Boroda1_skinCluster.ifcl[5]";
connectAttr "bindPose1.msg" "HAIR1_Boroda1_skinCluster.bp";
connectAttr "HAIR1_Usy1ShapeOrig.w" "HAIR1_Usy1_skinCluster.ip[0].ig";
connectAttr "HAIR1_Usy1ShapeOrig.o" "HAIR1_Usy1_skinCluster.orggeom[0]";
connectAttr "Neck.wm" "HAIR1_Usy1_skinCluster.ma[0]";
connectAttr "Head.wm" "HAIR1_Usy1_skinCluster.ma[1]";
connectAttr "Jaw.wm" "HAIR1_Usy1_skinCluster.ma[2]";
connectAttr "Right_Eye.wm" "HAIR1_Usy1_skinCluster.ma[3]";
connectAttr "Left_Eye.wm" "HAIR1_Usy1_skinCluster.ma[4]";
connectAttr "Neck.liw" "HAIR1_Usy1_skinCluster.lw[0]";
connectAttr "Head.liw" "HAIR1_Usy1_skinCluster.lw[1]";
connectAttr "Jaw.liw" "HAIR1_Usy1_skinCluster.lw[2]";
connectAttr "Right_Eye.liw" "HAIR1_Usy1_skinCluster.lw[3]";
connectAttr "Left_Eye.liw" "HAIR1_Usy1_skinCluster.lw[4]";
connectAttr "Neck.obcc" "HAIR1_Usy1_skinCluster.ifcl[0]";
connectAttr "Head.obcc" "HAIR1_Usy1_skinCluster.ifcl[1]";
connectAttr "Jaw.obcc" "HAIR1_Usy1_skinCluster.ifcl[2]";
connectAttr "Right_Eye.obcc" "HAIR1_Usy1_skinCluster.ifcl[3]";
connectAttr "Left_Eye.obcc" "HAIR1_Usy1_skinCluster.ifcl[4]";
connectAttr "bindPose1.msg" "HAIR1_Usy1_skinCluster.bp";
connectAttr "PlayerMale_Hair1_color.oc" "skeldarTexture_PlayerMale_Hair1.c";
connectAttr ":defaultColorMgtGlobals.cme" "PlayerMale_Hair1_color.cme";
connectAttr ":defaultColorMgtGlobals.cfe" "PlayerMale_Hair1_color.cmcf";
connectAttr ":defaultColorMgtGlobals.cfp" "PlayerMale_Hair1_color.cmcp";
connectAttr ":defaultColorMgtGlobals.wsn" "PlayerMale_Hair1_color.ws";
connectAttr "PlayerMale_Hair1_color_place2d.c" "PlayerMale_Hair1_color.c";
connectAttr "PlayerMale_Hair1_color_place2d.tf" "PlayerMale_Hair1_color.tf";
connectAttr "PlayerMale_Hair1_color_place2d.rf" "PlayerMale_Hair1_color.rf";
connectAttr "PlayerMale_Hair1_color_place2d.mu" "PlayerMale_Hair1_color.mu";
connectAttr "PlayerMale_Hair1_color_place2d.mv" "PlayerMale_Hair1_color.mv";
connectAttr "PlayerMale_Hair1_color_place2d.s" "PlayerMale_Hair1_color.s";
connectAttr "PlayerMale_Hair1_color_place2d.wu" "PlayerMale_Hair1_color.wu";
connectAttr "PlayerMale_Hair1_color_place2d.wv" "PlayerMale_Hair1_color.wv";
connectAttr "PlayerMale_Hair1_color_place2d.re" "PlayerMale_Hair1_color.re";
connectAttr "PlayerMale_Hair1_color_place2d.of" "PlayerMale_Hair1_color.of";
connectAttr "PlayerMale_Hair1_color_place2d.r" "PlayerMale_Hair1_color.ro";
connectAttr "PlayerMale_Hair1_color_place2d.n" "PlayerMale_Hair1_color.n";
connectAttr "PlayerMale_Hair1_color_place2d.vt1" "PlayerMale_Hair1_color.vt1";
connectAttr "PlayerMale_Hair1_color_place2d.vt2" "PlayerMale_Hair1_color.vt2";
connectAttr "PlayerMale_Hair1_color_place2d.vt3" "PlayerMale_Hair1_color.vt3";
connectAttr "PlayerMale_Hair1_color_place2d.vc1" "PlayerMale_Hair1_color.vc1";
connectAttr "PlayerMale_Hair1_color_place2d.o" "PlayerMale_Hair1_color.uv";
connectAttr "PlayerMale_Hair1_color_place2d.ofs" "PlayerMale_Hair1_color.fs";
connectAttr "skeldarTexture_PlayerMale_Hair1.oc" "skeldarTexture_PlayerMale_Hair1SG.ss"
		;
connectAttr "HAIR1_Hair1Shape.iog" "skeldarTexture_PlayerMale_Hair1SG.dsm" -na;
connectAttr "HAIR1_Boroda1Shape.iog" "skeldarTexture_PlayerMale_Hair1SG.dsm" -na
		;
connectAttr "HAIR1_Usy1Shape.iog" "skeldarTexture_PlayerMale_Hair1SG.dsm" -na;
connectAttr "skeldarTexture_PlayerMale_Hair1SG.msg" "materialInfo1.sg";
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
connectAttr "skeldarTexture_PlayerMale_Hair1SG.pa" ":renderPartition.st" -na;
connectAttr "skeldarTexture_PlayerMale_Hair1.msg" ":defaultShaderList1.s" -na;
connectAttr "PlayerMale_Hair1_color_place2d.msg" ":defaultRenderUtilityList1.u" 
		-na;
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
connectAttr "PlayerMale_Hair1_color.msg" ":defaultTextureList1.tx" -na;
dataStructure -fmt "raw" -as "name=externalContentTable:string=node:string=key:string=upath:uint32=upathcrc:string=rpath:string=roles";
applyMetadata -fmt "raw" -v "channel\nname externalContentTable\nstream\nname v1.0\nindexType numeric\nstructure externalContentTable\n0\n\"PlayerMale_Hair1_color\" \"fileTextureName\" \"PlayerMale/PlayerMale_Hair1_Color.jpg\" 2629332697 \"\" \"sourceImages\"\nendStream\nendChannel\nendAssociations\n" 
		-scn;
// End of PlayerMale_Hair1.ma
