//Maya ASCII 2027 scene
//Name: PlayerMale_Helmet.ma
//Last modified: Wed, Dec 09, 2026 02:55:24 PM
//Codeset: 1252
requires maya "2027";
currentUnit -l centimeter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2027";
fileInfo "version" "2027";
fileInfo "cutIdentifier" "202607171511-52c21617ee";
fileInfo "osv" "Windows 11 Pro v2009 (Build: 26300)";
fileInfo "UUID" "3DA6E022-4E08-5FDD-A65F-8D898C1AB9EF";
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
createNode transform -n "PlayerMale_Helmet";
	rename -uid "C352879F-4A82-F2B5-E0BA-D688CF027966";
createNode transform -n "DETALES_Shlem_DETALES" -p "PlayerMale_Helmet";
	rename -uid "DFA3C1CD-4C27-43A7-C494-EFB9C7A28432";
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
createNode mesh -n "DETALES_Shlem_DETALESShape" -p "DETALES_Shlem_DETALES";
	rename -uid "FEFF378E-46A0-BB76-6270-049B6141FFC1";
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
createNode mesh -n "DETALES_Shlem_DETALESShapeOrig" -p "DETALES_Shlem_DETALES";
	rename -uid "866CFDFB-45E7-5033-3E3B-F8AD19955CC3";
	setAttr -k off ".v";
	setAttr ".io" yes;
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 337 ".uvst[0].uvsp";
	setAttr ".uvst[0].uvsp[0:249]" -type "float2" 0.84586555 0.81125391 0.59468436
		 0.8118313 0.60053039 0.82904959 0.8462522 0.79637486 0.84948552 0.82574421 0.59572369
		 0.79391229 0.61246651 0.84405273 0.850209 0.78133345 0.60316294 0.77655721 0.85716826
		 0.83950144 0.6283375 0.85829771 0.85964227 0.76606321 0.61427033 0.75839841 0.8699432
		 0.85229564 0.64790767 0.86478019 0.87167788 0.75451368 0.63117039 0.74679923 0.8846072
		 0.86054385 0.67085642 0.86845434 0.88851124 0.74525881 0.65199643 0.73704529 0.90339285
		 0.86538887 0.69053096 0.86860979 0.90416056 0.74174154 0.91979504 0.86480057 0.67066616
		 0.73144877 0.92188632 0.74215126 0.71256238 0.86566687 0.93681479 0.85999835 0.69252545
		 0.72820532 0.73246807 0.85673195 0.93877995 0.74719715 0.95194596 0.85087407 0.71379304
		 0.73087609 0.74691266 0.84494835 0.95099252 0.75457025 0.9619593 0.84061611 0.73084587
		 0.73757994 0.75934273 0.8282823 0.96232325 0.76566714 0.97015697 0.82697654 0.74773961
		 0.74995494 0.7642076 0.81523722 0.96852845 0.77522433 0.97376043 0.81614113 0.75646639
		 0.76147282 0.76687378 0.80234963 0.97224003 0.7842164 0.97508913 0.80649763 0.76266992
		 0.77327043 0.97474819 0.79521579 0.76729101 0.78760237 0.85809958 0.79810727 0.85820085
		 0.80995208 0.86156952 0.82163137 0.86090344 0.78632653 0.86791652 0.83261001 0.86770713
		 0.77353477 0.87749636 0.84248942 0.87898958 0.76427746 0.88992369 0.84921443 0.89197481
		 0.75774121 0.90385884 0.8526122 0.90502626 0.75418824 0.9174087 0.85286653 0.91885757
		 0.75394189 0.930893 0.84944582 0.93194139 0.75742376 0.94286704 0.84279013 0.94245362
		 0.76350439 0.95208544 0.83427423 0.95155841 0.77141732 0.95890886 0.82408559 0.95757288
		 0.77951032 0.96224242 0.81474727 0.96137136 0.78770286 0.963561 0.80594063 0.96353441
		 0.79668844 0.87108409 0.79971051 0.87158942 0.80841458 0.8743915 0.81701601 0.87282676
		 0.79140455 0.87921238 0.82497823 0.87830961 0.78230393 0.88635695 0.83194947 0.8869648
		 0.77524179 0.89519751 0.83703536 0.89637572 0.77026701 0.90521997 0.83948368 0.9062404
		 0.76733679 0.91534221 0.83978367 0.91637266 0.76697111 0.92531061 0.83775973 0.92594039
		 0.76910961 0.9341796 0.83311313 0.93421012 0.77319151 0.94138134 0.82702243 0.94110751
		 0.7785241 0.94671303 0.82002455 0.94605941 0.78453892 0.94976562 0.81290472 0.94926327
		 0.7910769 0.95112115 0.8057543 0.95102674 0.7983107 0.94042742 0.79972577 0.93901682
		 0.79448467 0.94033587 0.80513281 0.93652415 0.78984332 0.93911624 0.8102175 0.93271554
		 0.78592581 0.93667448 0.8151201 0.9274171 0.78257859 0.93217432 0.81964546 0.92135394
		 0.7802012 0.92689478 0.82354492 0.92073345 0.82649291 0.91484272 0.77901733 0.91370702
		 0.82775986 0.90780485 0.77960366 0.90662885 0.82748979 0.90073067 0.78183407 0.89998448
		 0.82575566 0.89457643 0.78532463 0.89395654 0.8222006 0.88987184 0.79026306 0.88955355
		 0.81724656 0.8872025 0.79620999 0.88661778 0.81242484 0.88541698 0.80089599 0.88493443
		 0.80670005 0.93198454 0.80429614 0.93209767 0.80077749 0.93111229 0.79739875 0.93101364
		 0.80769044 0.9293282 0.79435581 0.92950296 0.81092942 0.92706221 0.79159796 0.92666668
		 0.81375027 0.92361724 0.78957635 0.92231214 0.81620276 0.91879565 0.78828961 0.917243
		 0.81769717 0.91352141 0.78810447 0.91229439 0.81777149 0.90871263 0.78926218 0.90435553
		 0.79114753 0.90779734 0.81715626 0.90118653 0.79310161 0.90426737 0.81617785 0.89839834
		 0.79548901 0.90096116 0.81433934 0.89639056 0.79819804 0.89829946 0.81205851 0.89515412
		 0.80099815 0.89629626 0.80959982 0.89463544 0.80549175 0.90860415 0.79809713 0.90727293
		 0.79932219 0.91001117 0.80926365 0.90841913 0.80840099 0.90990627 0.79746944 0.91144192
		 0.80949932 0.91172957 0.79727095 0.91325569 0.80924892 0.91362262 0.79762357 0.9149996
		 0.80844021 0.90738583 0.8073951 0.90652251 0.80055249 0.90674555 0.80627573 0.90618062
		 0.80179399 0.90639985 0.80530143 0.90608746 0.80282211 0.90616876 0.80407095 0.91469336
		 0.79819006 0.91589391 0.80762571 0.91575933 0.79908466 0.91670179 0.80649382 0.91660571
		 0.80015618 0.91725302 0.8052451 0.91714692 0.80138993 0.91746819 0.80391544 0.9173733
		 0.80264431 0.91490197 0.80295843 0.91480291 0.80237991 0.91495085 0.80354333 0.91482747
		 0.80418301 0.91452324 0.80179161 0.91440511 0.80492496 0.91392875 0.80117917 0.91391432
		 0.80542254 0.91332912 0.80082059 0.91324425 0.80580485 0.91258526 0.80061883 0.91237593
		 0.80613667 0.91166282 0.80051577 0.91154933 0.80619383 0.91085029 0.80066973 0.91086376
		 0.80602813 0.91022599 0.80099767 0.91036475 0.80582118 0.90979528 0.80132562 0.90985465
		 0.80537099 0.90941441 0.80189085 0.90957439 0.80491871 0.90925539 0.80239952 0.90929484
		 0.80427569 0.90914512 0.80309248 0.90917957 0.80368924 0.91019821 0.80356127 0.91024077
		 0.80384302 0.91016912 0.80327797 0.91035998 0.80421984 0.91019082 0.80288345 0.91057169
		 0.80457056 0.91030896 0.80249161 0.91050577 0.80220717 0.91083276 0.80479795 0.91077077
		 0.80196923 0.91114748 0.80496562 0.91109896 0.8017571 0.91152728 0.8050651 0.91156173
		 0.80159062 0.91201472 0.80511564 0.91221106 0.80158067 0.91264415 0.8049652 0.91270649
		 0.80167276 0.9131 0.80475241 0.91319096 0.80197322 0.91349328 0.80434018 0.91356134
		 0.8023774 0.91375029 0.80385613 0.91372764 0.80271918 0.91382515 0.80348366 0.91380692
		 0.80309755 0.91062558 0.80350649 0.9106487 0.80300754 0.91077232 0.80398369 0.91090107
		 0.80256546 0.91112697 0.80434746 0.91137815 0.80224913 0.9116689 0.80452764 0.91220117
		 0.80212301 0.912498 0.80444282 0.91287088 0.80244541 0.91306496 0.80396307 0.91324544
		 0.80316889 0.91210794 0.80289447 0.91185677 0.80289263 0.91221344 0.80372059 0.91197073
		 0.8037858;
	setAttr ".uvst[0].uvsp[250:336]" 0.9123069 0.80298984 0.91238201 0.80357814
		 0.91246676 0.80326831 0.91164708 0.80300313 0.91174006 0.80373192 0.91163218 0.80361426
		 0.91157222 0.80314451 0.91156304 0.80338448 0.67273504 0.84667301 0.65483254 0.84410298
		 0.68936896 0.84532213 0.70544547 0.84188706 0.72089601 0.8358382 0.73356783 0.82798803
		 0.73885983 0.8199569 0.74193174 0.81110775 0.74205405 0.8019312 0.74022871 0.79298878
		 0.73642105 0.78279287 0.64452958 0.84008956 0.63481045 0.83128959 0.62608522 0.81989211
		 0.62244964 0.80757552 0.62149072 0.79807305 0.62360603 0.7878083 0.63108349 0.77511758
		 0.64335454 0.76414168 0.66033864 0.7569086 0.6738624 0.75259459 0.69129813 0.74880433
		 0.70602268 0.74950302 0.71681094 0.75418264 0.72635531 0.76413995 0.73304576 0.77338398
		 0.68380851 0.79979134 0.98676527 0.81855816 0.75595301 0.76122367 0.98307961 0.83092648
		 0.74743587 0.7499342 0.97346956 0.84775919 0.73064202 0.73764521 0.96134073 0.86024368
		 0.71363819 0.73095083 0.9436636 0.8709265 0.69235146 0.72827613 0.9229424 0.87671405
		 0.67056322 0.73157203 0.90365577 0.87687707 0.65206522 0.73731136 0.88145727 0.87145519
		 0.63122123 0.74717635 0.86394489 0.86107516 0.61437106 0.75862205 0.84906358 0.84646058
		 0.60332459 0.77666163 0.84022301 0.82978266 0.59584904 0.79396725 0.83565384 0.81249613
		 0.59486735 0.81203806 0.83564407 0.7945329 0.60059583 0.82923901 0.84071887 0.77629006
		 0.61258024 0.84420264 0.85176224 0.75882697 0.62852293 0.85848963 0.98809981 0.80674642
		 0.76224399 0.77298397 0.98734891 0.79354149 0.7670421 0.78715628 0.98473555 0.78057998
		 0.76660842 0.80212915 0.98045832 0.769499 0.76402366 0.81499767 0.97377115 0.75848442
		 0.75926763 0.82824475 0.96025354 0.74467695 0.74699789 0.84485239 0.94543362 0.73570728
		 0.73270261 0.85628563 0.92576516 0.72985816 0.71294588 0.86503828 0.90443403 0.72944599
		 0.69089115 0.86832786 0.86600965 0.74466854 0.64813876 0.86491895 0.88590676 0.73406386
		 0.67122823 0.86856055;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 285 ".vt";
	setAttr ".vt[0:165]"  3.4074558e-13 193.51135254 10.72585392 3.3026823e-13 191.032470703 10.69263458
		 2.52364922 191.033340454 10.21543121 2.54322362 193.50439453 10.23261356 -2.53600025 193.47305298 10.24240875
		 -2.52364922 191.033340454 10.21543121 4.85937023 190.85189819 8.8338995 4.93578625 193.41137695 8.96427155
		 -4.93578625 193.41137695 8.96427155 -4.85937023 190.85189819 8.8338995 7.17095947 190.78890991 6.87084293
		 7.16751099 193.33956909 6.80696392 -7.16751099 193.33956909 6.80696392 -7.17095947 190.78890991 6.87084293
		 8.45666122 190.53782654 4.25335979 8.56782818 193.23352051 4.28771782 -8.56782818 193.23352051 4.28771782
		 -8.45666122 190.53782654 4.25335979 9.40912056 190.32711792 1.08940196 9.51839542 193.072097778 1.10089791
		 -9.51839542 193.072097778 1.10089791 -9.40912056 190.32711792 1.08940196 9.94491482 192.93026733 -1.66689122
		 9.80396175 190.028656006 -1.64102197 -9.80396175 190.028656006 -1.64102197 -9.94226265 192.94482422 -1.70822942
		 9.80351353 189.73768616 -4.77423096 9.86928654 192.79382324 -4.79616308 -9.86303043 192.79966736 -4.80621862
		 -9.80351353 189.73768616 -4.77423096 9.055240631 192.645401 -7.85355902 8.9749403 189.45080566 -7.70179796
		 -8.9749403 189.45080566 -7.70179796 -9.055240631 192.645401 -7.85355902 7.7453146 192.52226257 -10.09800148
		 7.66395664 189.25669861 -9.93836021 -7.66395664 189.25669861 -9.93836021 -7.7453146 192.52226257 -10.09800148
		 5.56570673 189.073608398 -12.015769005 5.5971446 192.35913086 -12.055953026 -5.5971446 192.35913086 -12.055953026
		 -5.56570673 189.073608398 -12.015769005 3.75467825 192.230896 -13.04985714 3.80242634 189.0045623779 -12.94002438
		 -3.80242634 189.0045623779 -12.94002438 -3.75467825 192.230896 -13.04985714 2.054305792 188.99682617 -13.56139088
		 2.056056023 192.17955017 -13.60874271 -2.056056023 192.17955017 -13.60874271 -2.054305792 188.99682617 -13.56139088
		 3.310246e-13 192.15159607 -13.87946892 3.1763269e-13 188.98242188 -13.90275955 2.36337137 196.59336853 9.43353844
		 -0.0054153795 196.69894409 9.85679436 -2.42944407 196.73651123 9.3504734 4.56165171 196.41752625 8.35564613
		 -4.7176981 196.67352295 8.14569473 6.7108264 196.23591614 6.39516783 -6.7518959 196.48516846 6.23017502
		 8.15901184 196.33982849 3.79874182 -8.17579651 196.37895203 3.72206926 9.0063409805 196.24360657 0.93708217
		 -9.016713142 196.19706726 0.92123747 9.42259884 196.050674438 -1.83168256 -9.43226814 195.99226379 -1.8322953
		 9.38203049 195.8802948 -4.70573568 -9.3802166 195.87083435 -4.70462704 8.70394135 195.79136658 -7.47459745
		 -8.70234299 195.75775146 -7.48784113 7.42957067 195.73748779 -9.7272625 -7.41223907 195.57936096 -9.79769802
		 5.59791899 195.51771545 -11.52219868 -5.54996967 195.37083435 -11.58743191 3.74345493 195.31251526 -12.58726978
		 -3.71789694 195.27154541 -12.60503483 1.93188536 195.19044495 -13.18143749 -1.92794836 195.22598267 -13.17368793
		 0.001759661 195.15026855 -13.41423893 2.036850691 199.97769165 7.85264444 -0.0077779447 200.16392517 8.15331554
		 -2.12019253 200.18383789 7.6349721 3.82195544 199.78575134 6.96113396 -4.055335999 200.048843384 6.51729393
		 5.67228508 199.65611267 5.25082016 -5.75649071 199.86375427 4.84171534 6.92808199 199.64369202 2.87383556
		 -6.99764442 199.6013031 2.74747062 7.67910433 199.43867493 0.43417963 -7.72252035 199.37649536 0.39019316
		 8.035871506 199.25140381 -2.016007662 -8.05509758 199.20913696 -2.01462245 8.000028610229 199.14552307 -4.47004366
		 -8.045942307 199.068130493 -4.46195173 7.45478249 199.074859619 -6.79555035 -7.47738934 199.017196655 -6.82052135
		 6.43247795 198.98576355 -8.806077 -6.44600677 198.8964386 -8.86933327 5.015408039 198.78381348 -10.38918304
		 -5.010967255 198.70088196 -10.44358063 3.45199966 198.61830139 -11.45963764 -3.44167519 198.59143066 -11.47389507
		 1.79385746 198.53483582 -12.067830086 -1.78168929 198.53622437 -12.065899849 0.0057474584 198.52534485 -12.28164577
		 -0.0045715277 200.81941223 -10.26109505 1.36013961 200.85403442 -10.06927681 -1.36223078 200.85656738 -10.060388565
		 2.59832883 200.92593384 -9.55031967 -2.59100676 200.92045593 -9.55065346 3.67147398 201.071792603 -8.64957619
		 -3.70698619 201.0090332031 -8.70483017 4.60133934 201.24516296 -7.32449198 -4.61813354 201.2182312 -7.33856726
		 5.2764225 201.38046265 -5.76965714 -5.31011724 201.34289551 -5.78356361 -5.73581219 201.43023682 -4.054598808
		 5.67001963 201.48561096 -4.083584785 -5.77549744 201.57183838 -2.1886394 5.69563961 201.64494324 -2.23298001
		 -5.53029823 201.71328735 -0.35549468 5.41111612 201.81307983 -0.31289938 -4.95435619 201.88420105 1.33790982
		 4.79553032 201.98713684 1.43105996 -3.99295139 202.1065979 2.86573029 3.8157804 202.21614075 2.89324284
		 -2.71858382 202.36679077 3.96062374 2.50021982 202.49668884 3.88428736 -1.47047484 202.50596619 4.66552782
		 1.42328262 202.55870056 4.59416962 3.9732029e-05 202.58869934 4.97092819 -0.8898617 202.33247375 -8.14857483
		 3.7485713e-13 202.31427002 -8.31003952 0.8898617 202.33247375 -8.14857483 -1.70913315 202.37548828 -7.7442441
		 1.70913315 202.37548828 -7.7442441 -2.45168018 202.39337158 -7.18481016 2.45168018 202.39337158 -7.18481016
		 -3.025093079 202.51330566 -6.29179859 3.025093079 202.51330566 -6.29179859 -3.43605542 202.71699524 -5.016832829
		 3.43605542 202.71699524 -5.016832829 -3.59756541 202.94346619 -3.60744858 3.59756541 202.94346619 -3.60744858
		 -3.45907617 203.17622375 -2.29229021 3.45907617 203.17622375 -2.29229021 3.1666224 203.34303284 -1.055547476
		 -3.20260477 203.31787109 -1.10012043 2.814713 203.45317078 -0.11586482 -2.88206577 203.41534424 -0.16336976
		 2.34370756 203.5335083 0.759462 -2.36433554 203.53398132 0.70739317 1.7605176 203.61709595 1.44606364
		 -1.74572217 203.63348389 1.4023639 1.11513233 203.6867981 1.92664278 -1.085933924 203.69836426 1.91290605
		 3.8259302e-13 203.74090576 2.26424384 1.35493195 204.64068604 -2.11396956 1.10815907 204.69160461 -1.72418368
		 -1.10815907 204.69160461 -1.72418368 -1.35493195 204.64068604 -2.11396956 1.45897877 204.62538147 -2.47824287
		 -1.45897877 204.62538147 -2.47824287 1.45742977 204.63842773 -2.95987582 -1.45742977 204.63842773 -2.95987582
		 1.3173238 204.6385498 -3.44035459 -1.3173238 204.6385498 -3.44035459;
	setAttr ".vt[166:284]" -0.84055609 204.7361908 -1.48154497 0.84055609 204.7361908 -1.48154497
		 -0.55431616 204.7918396 -1.34778738 0.55431616 204.7918396 -1.34778738 -0.30783299 204.82832336 -1.28872871
		 0.30783299 204.82832336 -1.28872871 3.8672171e-13 204.85339355 -1.26869726 1.1545167 204.63716125 -3.70472908
		 -1.1545167 204.63716125 -3.70472908 0.91042018 204.63262939 -3.96058941 -0.91042018 204.63262939 -3.96058941
		 0.62782753 204.62213135 -4.15556049 -0.62782753 204.62213135 -4.15556049 0.31295487 204.6386261 -4.26586914
		 -0.31295487 204.6386261 -4.26586914 3.854448e-13 204.66679382 -4.29206896 3.8966302e-13 205.64743042 -3.82484674
		 0.16911627 205.63961792 -3.80613232 -0.16911627 205.63961792 -3.80613232 -0.34523398 205.65692139 -3.73664379
		 0.34523398 205.65692139 -3.73664379 -0.54777491 205.68421936 -3.59178925 0.54777491 205.68421936 -3.59178925
		 -0.67852139 205.70652771 -3.43237138 0.67852139 205.70652771 -3.43237138 -0.77381033 205.7379303 -3.22503638
		 0.77381033 205.7379303 -3.22503638 -0.82115942 205.75605774 -2.94967914 0.82115942 205.75605774 -2.94967914
		 -0.78979653 205.74951172 -2.70676613 0.78979653 205.74951172 -2.70676613 -0.70783305 205.74465942 -2.51970577
		 0.70783305 205.74465942 -2.51970577 -0.62541658 205.73017883 -2.38790369 0.62541658 205.73017883 -2.38790369
		 -0.48270279 205.74024963 -2.26249027 0.48270279 205.74024963 -2.26249027 -0.34948057 205.74731445 -2.19772077
		 0.34948057 205.74731445 -2.19772077 -0.16506593 205.75230408 -2.13366365 0.16506593 205.75230408 -2.13366365
		 3.9039499e-13 205.7552948 -2.11495614 3.9185612e-13 206.11273193 -2.41807199 -0.085564829 206.10894775 -2.42525506
		 0.085564829 206.10894775 -2.42525506 -0.20245419 206.098358154 -2.4490695 0.20245419 206.098358154 -2.4490695
		 -0.31540799 206.094360352 -2.50288534 0.31540799 206.094360352 -2.50288534 0.39750108 206.10534668 -2.57356882
		 -0.39750108 206.10534668 -2.57356882 0.46573704 206.11193848 -2.66313076 -0.46573704 206.11193848 -2.66313076
		 0.52473199 206.11924744 -2.77313614 -0.52473199 206.11924744 -2.77313614 0.57000804 206.13034058 -2.92601585
		 -0.57000804 206.13034058 -2.92601585 0.55157089 206.12789917 -3.13635039 -0.55157089 206.12789917 -3.13635039
		 0.49618211 206.1056366 -3.28682494 -0.49618211 206.1056366 -3.28682494 0.379242 206.094619751 -3.42749572
		 -0.379242 206.094619751 -3.42749572 0.232687 206.091629028 -3.52508616 -0.232687 206.091629028 -3.52508616
		 0.120556 206.087966919 -3.5695467 -0.120556 206.087966919 -3.5695467 3.915539e-13 206.085952759 -3.5875845
		 3.9244815e-13 206.25799561 -2.55184555 0.15660286 206.25665283 -2.58526325 -0.15660286 206.25665283 -2.58526325
		 0.28846237 206.26875305 -2.68788147 -0.28846237 206.26875305 -2.68788147 0.38528079 206.30740356 -2.85439873
		 -0.38528079 206.30740356 -2.85439873 0.40077794 206.3195343 -3.13906646 -0.40077794 206.3195343 -3.13906646
		 0.26102948 206.31312561 -3.35017753 -0.26102948 206.31312561 -3.35017753 3.9252724e-13 206.31115723 -3.45154262
		 0.16297352 206.54774475 -3.097750902 0.17048365 206.53651428 -3.00038170815 -0.17048365 206.53651428 -3.00038170815
		 -0.16297352 206.54774475 -3.097750902 0.12239 206.54692078 -3.17677665 -0.12239 206.54692078 -3.17677665
		 3.9357542e-13 206.550354 -3.21878743 0.13622743 206.51831055 -2.91934729 -0.13622743 206.51831055 -2.91934729
		 -0.088245198 206.52911377 -2.88534594 0.088245198 206.52911377 -2.88534594 3.9357081e-13 206.53613281 -2.87545586
		 5.64292002 190.23330688 2.92096663 6.34636736 190.019668579 0.47423279 6.47777462 189.79350281 -1.86354482
		 6.33865499 189.55427551 -4.15721416 5.83188009 189.36705017 -6.43253803 5.0074667931 189.19511414 -8.36650085
		 3.99971986 189.08807373 -9.25420475 2.83277893 189.04347229 -9.85900784 1.5627445 189.045669556 -10.05488205
		 0.29466635 189.050231934 -9.98167133 -1.18901467 189.08354187 -9.66065311 4.88566971 190.34208679 4.27233744
		 3.46249127 190.4364624 5.45325756 1.69126034 190.52029419 6.45376348 -0.11159688 190.53118896 6.72122622
		 -1.46061707 190.53547668 6.66157246 -2.85957026 190.49845886 6.15394688 -4.50347996 190.38647461 4.84294796
		 -5.79492998 190.23007202 2.87851715 -6.44288015 190.005645752 0.32708555 -6.75559998 189.8132782 -1.6622957
		 -6.92104959 189.55084229 -4.18492699 -6.50479937 189.37280273 -6.22735786 -5.60592127 189.26451111 -7.6208024
		 -3.99606943 189.14172363 -8.71191025 -2.56245184 189.087249756 -9.42278194 0.022498295 189.79699707 -1.97924757;
	setAttr -s 586 ".ed";
	setAttr ".ed[0:165]"  0 1 1 1 2 0 2 3 1 3 0 1 0 4 1 4 5 1 5 1 0 2 6 0 6 7 1
		 7 3 1 9 5 0 4 8 1 8 9 1 6 10 0 10 11 1 11 7 1 13 9 0 8 12 1 12 13 1 10 14 0 14 15 1
		 15 11 1 17 13 0 12 16 1 16 17 1 14 18 0 18 19 1 19 15 1 21 17 0 16 20 1 20 21 1 23 22 1
		 22 19 1 18 23 0 25 24 1 24 21 0 20 25 1 27 22 1 23 26 0 26 27 1 25 28 1 28 29 1 29 24 0
		 31 30 1 30 27 1 26 31 0 33 32 1 32 29 0 28 33 1 35 34 1 34 30 1 31 35 0 37 36 1 36 32 0
		 33 37 1 35 38 0 38 39 1 39 34 1 37 40 1 40 41 1 41 36 0 43 42 1 42 39 1 38 43 0 45 44 1
		 44 41 0 40 45 1 43 46 0 46 47 1 47 42 1 45 48 1 48 49 1 49 44 0 48 50 1 50 51 1 51 49 0
		 46 51 0 50 47 1 3 52 1 52 53 1 53 0 1 53 54 1 54 4 1 7 55 1 55 52 1 54 56 1 56 8 1
		 11 57 1 57 55 1 56 58 1 58 12 1 15 59 1 59 57 1 58 60 1 60 16 1 19 61 1 61 59 1 60 62 1
		 62 20 1 22 63 1 63 61 1 62 64 1 64 25 1 27 65 1 65 63 1 64 66 1 66 28 1 30 67 1 67 65 1
		 66 68 1 68 33 1 34 69 1 69 67 1 68 70 1 70 37 1 39 71 1 71 69 1 70 72 1 72 40 1 42 73 1
		 73 71 1 72 74 1 74 45 1 47 75 1 75 73 1 74 76 1 76 48 1 76 77 1 77 50 1 77 75 1 52 78 1
		 78 79 1 79 53 1 79 80 1 80 54 1 55 81 1 81 78 1 80 82 1 82 56 1 57 83 1 83 81 1 82 84 1
		 84 58 1 59 85 1 85 83 1 84 86 1 86 60 1 61 87 1 87 85 1 86 88 1 88 62 1 63 89 1 89 87 1
		 88 90 1 90 64 1 65 91 1 91 89 1 90 92 1 92 66 1 67 93 1 93 91 1 92 94 1 94 68 1 69 95 1
		 95 93 1 94 96 1;
	setAttr ".ed[166:331]" 96 70 1 71 97 1 97 95 1 96 98 1 98 72 1 73 99 1 99 97 1
		 98 100 1 100 74 1 75 101 1 101 99 1 100 102 1 102 76 1 102 103 1 103 77 1 103 101 1
		 103 104 1 104 105 1 105 101 1 102 106 1 106 104 1 105 107 1 107 99 1 100 108 1 108 106 1
		 107 109 1 109 97 1 98 110 1 110 108 1 109 111 1 111 95 1 96 112 1 112 110 1 111 113 1
		 113 93 1 94 114 1 114 112 1 92 115 1 115 114 1 116 91 1 113 116 1 90 117 1 117 115 1
		 118 89 1 116 118 1 88 119 1 119 117 1 120 87 1 118 120 1 86 121 1 121 119 1 122 85 1
		 120 122 1 84 123 1 123 121 1 124 83 1 122 124 1 82 125 1 125 123 1 126 81 1 124 126 1
		 80 127 1 127 125 1 128 78 1 126 128 1 128 129 1 129 79 1 129 127 1 106 130 1 130 131 1
		 131 104 1 132 105 1 131 132 1 108 133 1 133 130 1 134 107 1 132 134 1 110 135 1 135 133 1
		 134 136 1 136 109 1 112 137 1 137 135 1 136 138 1 138 111 1 114 139 1 139 137 1 140 113 1
		 138 140 1 115 141 1 141 139 1 142 116 1 140 142 1 117 143 1 143 141 1 144 118 1 142 144 1
		 145 120 1 144 145 1 119 146 1 146 143 1 145 147 1 147 122 1 121 148 1 148 146 1 147 149 1
		 149 124 1 123 150 1 150 148 1 149 151 1 151 126 1 125 152 1 152 150 1 151 153 1 153 128 1
		 127 154 1 154 152 1 155 129 1 153 155 1 155 154 1 145 156 1 156 157 1 157 147 1 159 146 1
		 148 158 1 158 159 1 144 160 1 160 156 1 161 143 1 159 161 1 142 162 1 162 160 1 163 141 1
		 161 163 1 140 164 1 164 162 1 163 165 1 165 139 1 150 166 1 166 158 1 167 149 1 157 167 1
		 152 168 1 168 166 1 167 169 1 169 151 1 154 170 1 170 168 1 169 171 1 171 153 1 155 172 1
		 172 170 1 171 172 1 138 173 1 173 164 1 174 137 1 165 174 1 136 175 1 175 173 1 176 135 1
		 174 176 1 134 177 1 177 175 1 176 178 1 178 133 1 132 179 1;
	setAttr ".ed[332:497]" 179 177 1 178 180 1 180 130 1 180 181 1 181 131 1 181 179 1
		 181 182 1 182 183 1 183 179 1 180 184 1 184 182 1 178 185 1 185 184 1 186 177 1 183 186 1
		 176 187 1 187 185 1 188 175 1 186 188 1 174 189 1 189 187 1 190 173 1 188 190 1 165 191 1
		 191 189 1 190 192 1 192 164 1 163 193 1 193 191 1 194 162 1 192 194 1 161 195 1 195 193 1
		 196 160 1 194 196 1 159 197 1 197 195 1 198 156 1 196 198 1 158 199 1 199 197 1 198 200 1
		 200 157 1 166 201 1 201 199 1 200 202 1 202 167 1 168 203 1 203 201 1 202 204 1 204 169 1
		 170 205 1 205 203 1 206 171 1 204 206 1 206 207 1 207 172 1 207 205 1 207 208 1 208 209 1
		 209 205 1 206 210 1 210 208 1 209 211 1 211 203 1 204 212 1 212 210 1 213 201 1 211 213 1
		 202 214 1 214 212 1 200 215 1 215 214 1 213 216 1 216 199 1 198 217 1 217 215 1 218 197 1
		 216 218 1 196 219 1 219 217 1 218 220 1 220 195 1 194 221 1 221 219 1 222 193 1 220 222 1
		 192 223 1 223 221 1 224 191 1 222 224 1 190 225 1 225 223 1 226 189 1 224 226 1 188 227 1
		 227 225 1 228 187 1 226 228 1 186 229 1 229 227 1 230 185 1 228 230 1 183 231 1 231 229 1
		 232 184 1 230 232 1 232 233 1 233 182 1 233 231 1 210 234 1 234 208 1 234 209 1 212 235 1
		 235 234 1 236 211 1 234 236 1 214 235 1 236 213 1 215 237 1 237 235 1 238 216 1 236 238 1
		 217 237 1 238 218 1 219 239 1 239 237 1 240 220 1 238 240 1 221 239 1 240 222 1 223 241 1
		 241 239 1 242 224 1 240 242 1 225 241 1 242 226 1 227 243 1 243 241 1 244 228 1 242 244 1
		 229 243 1 244 230 1 231 245 1 245 243 1 245 232 1 244 245 1 245 233 1 241 246 1 246 247 1
		 247 239 1 249 242 1 240 248 1 248 249 1 243 250 1 250 246 1 251 244 1 249 251 1 251 252 1
		 252 245 1 252 250 1 253 237 1 247 253 1 238 254 1 254 248 1 236 255 1;
	setAttr ".ed[498:585]" 255 254 1 253 256 1 256 235 1 234 257 1 257 255 1 256 257 1
		 250 253 1 254 251 1 257 251 1 250 257 1 259 18 0 14 258 0 258 259 1 260 23 0 259 260 1
		 261 26 0 260 261 1 262 31 0 261 262 1 262 263 1 263 35 0 264 38 0 263 264 1 265 43 0
		 264 265 1 266 46 0 265 266 1 267 51 0 266 267 1 268 49 0 267 268 1 10 269 0 269 258 1
		 6 270 0 270 269 1 2 271 0 271 270 1 1 272 0 272 271 1 5 273 0 273 272 1 9 274 0 274 273 1
		 13 275 0 275 274 1 17 276 0 276 275 1 21 277 0 277 276 1 24 278 0 278 277 1 29 279 0
		 279 278 1 32 280 0 280 279 1 36 281 0 281 280 1 41 282 0 282 281 1 44 283 0 283 282 1
		 268 283 1 258 284 1 284 259 1 284 260 1 284 261 1 284 262 1 284 263 1 284 264 1 284 265 1
		 284 266 1 284 267 1 284 268 1 269 284 1 270 284 1 271 284 1 272 284 1 273 284 1 274 284 1
		 275 284 1 276 284 1 277 284 1 278 284 1 279 284 1 280 284 1 281 284 1 282 284 1 283 284 1;
	setAttr -s 337 ".n";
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
	setAttr ".n[332:336]" -type "float3"  1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20
		 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20 1e+20;
	setAttr -s 303 -ch 1172 ".fc[0:302]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 0 307 309 3
		f 4 4 5 6 -1
		mu 0 4 0 4 305 307
		f 4 7 8 9 -3
		mu 0 4 309 311 7 3
		f 4 10 -6 11 12
		mu 0 4 303 305 4 9
		f 4 13 14 15 -9
		mu 0 4 311 313 11 7
		f 4 16 -13 17 18
		mu 0 4 301 303 9 13
		f 4 19 20 21 -15
		mu 0 4 313 333 15 11
		f 4 22 -19 23 24
		mu 0 4 299 301 13 17
		f 4 25 26 27 -21
		mu 0 4 333 335 19 15
		f 4 28 -25 29 30
		mu 0 4 297 299 17 21
		f 4 31 32 -27 33
		mu 0 4 331 23 19 335
		f 4 34 35 -31 36
		mu 0 4 24 295 297 21
		f 4 37 -32 38 39
		mu 0 4 26 23 331 329
		f 4 40 41 42 -35
		mu 0 4 24 28 293 295
		f 4 43 44 -40 45
		mu 0 4 327 31 26 329
		f 4 46 47 -42 48
		mu 0 4 32 291 293 28
		f 4 49 50 -44 51
		mu 0 4 325 35 31 327
		f 4 52 53 -47 54
		mu 0 4 36 289 291 32
		f 4 -50 55 56 57
		mu 0 4 35 325 323 39
		f 4 -53 58 59 60
		mu 0 4 289 36 40 287
		f 4 61 62 -57 63
		mu 0 4 321 43 39 323
		f 4 64 65 -60 66
		mu 0 4 44 285 287 40
		f 4 -62 67 68 69
		mu 0 4 43 321 319 47
		f 4 -65 70 71 72
		mu 0 4 285 44 48 315
		f 4 -72 73 74 75
		mu 0 4 315 48 50 317
		f 4 -69 76 -75 77
		mu 0 4 47 319 317 50
		f 4 -4 78 79 80
		mu 0 4 0 3 52 53
		f 4 -5 -81 81 82
		mu 0 4 4 0 53 54
		f 4 -10 83 84 -79
		mu 0 4 3 7 55 52
		f 4 -12 -83 85 86
		mu 0 4 9 4 54 56
		f 4 -16 87 88 -84
		mu 0 4 7 11 57 55
		f 4 -18 -87 89 90
		mu 0 4 13 9 56 58
		f 4 -22 91 92 -88
		mu 0 4 11 15 59 57
		f 4 -24 -91 93 94
		mu 0 4 17 13 58 60
		f 4 -28 95 96 -92
		mu 0 4 15 19 61 59
		f 4 -30 -95 97 98
		mu 0 4 21 17 60 62
		f 4 -33 99 100 -96
		mu 0 4 19 23 63 61
		f 4 -37 -99 101 102
		mu 0 4 24 21 62 64
		f 4 -38 103 104 -100
		mu 0 4 23 26 65 63
		f 4 -41 -103 105 106
		mu 0 4 28 24 64 66
		f 4 -45 107 108 -104
		mu 0 4 26 31 67 65
		f 4 -49 -107 109 110
		mu 0 4 32 28 66 68
		f 4 -51 111 112 -108
		mu 0 4 31 35 69 67
		f 4 -55 -111 113 114
		mu 0 4 36 32 68 70
		f 4 -58 115 116 -112
		mu 0 4 35 39 71 69
		f 4 -59 -115 117 118
		mu 0 4 40 36 70 72
		f 4 -63 119 120 -116
		mu 0 4 39 43 73 71
		f 4 -67 -119 121 122
		mu 0 4 44 40 72 74
		f 4 -70 123 124 -120
		mu 0 4 43 47 75 73
		f 4 -71 -123 125 126
		mu 0 4 48 44 74 76
		f 4 -74 -127 127 128
		mu 0 4 50 48 76 77
		f 4 -78 -129 129 -124
		mu 0 4 47 50 77 75
		f 4 -80 130 131 132
		mu 0 4 53 52 78 79
		f 4 -82 -133 133 134
		mu 0 4 54 53 79 80
		f 4 -85 135 136 -131
		mu 0 4 52 55 81 78
		f 4 -86 -135 137 138
		mu 0 4 56 54 80 82
		f 4 -89 139 140 -136
		mu 0 4 55 57 83 81
		f 4 -90 -139 141 142
		mu 0 4 58 56 82 84
		f 4 -93 143 144 -140
		mu 0 4 57 59 85 83
		f 4 -94 -143 145 146
		mu 0 4 60 58 84 86
		f 4 -97 147 148 -144
		mu 0 4 59 61 87 85
		f 4 -98 -147 149 150
		mu 0 4 62 60 86 88
		f 4 -101 151 152 -148
		mu 0 4 61 63 89 87
		f 4 -102 -151 153 154
		mu 0 4 64 62 88 90
		f 4 -105 155 156 -152
		mu 0 4 63 65 91 89
		f 4 -106 -155 157 158
		mu 0 4 66 64 90 92
		f 4 -109 159 160 -156
		mu 0 4 65 67 93 91
		f 4 -110 -159 161 162
		mu 0 4 68 66 92 94
		f 4 -113 163 164 -160
		mu 0 4 67 69 95 93
		f 4 -114 -163 165 166
		mu 0 4 70 68 94 96
		f 4 -117 167 168 -164
		mu 0 4 69 71 97 95
		f 4 -118 -167 169 170
		mu 0 4 72 70 96 98
		f 4 -121 171 172 -168
		mu 0 4 71 73 99 97
		f 4 -122 -171 173 174
		mu 0 4 74 72 98 100
		f 4 -125 175 176 -172
		mu 0 4 73 75 101 99
		f 4 -126 -175 177 178
		mu 0 4 76 74 100 102
		f 4 -128 -179 179 180
		mu 0 4 77 76 102 103
		f 4 -130 -181 181 -176
		mu 0 4 75 77 103 101
		f 4 182 183 184 -182
		mu 0 4 103 104 105 101
		f 4 -183 -180 185 186
		mu 0 4 104 103 102 106
		f 4 -185 187 188 -177
		mu 0 4 101 105 107 99
		f 4 -186 -178 189 190
		mu 0 4 106 102 100 108
		f 4 -189 191 192 -173
		mu 0 4 99 107 109 97
		f 4 -190 -174 193 194
		mu 0 4 108 100 98 110
		f 4 -193 195 196 -169
		mu 0 4 97 109 111 95
		f 4 -194 -170 197 198
		mu 0 4 110 98 96 112
		f 4 -197 199 200 -165
		mu 0 4 95 111 113 93
		f 4 -198 -166 201 202
		mu 0 4 112 96 94 114
		f 4 203 204 -202 -162
		mu 0 4 92 115 114 94
		f 4 205 -161 -201 206
		mu 0 4 116 91 93 113
		f 4 207 208 -204 -158
		mu 0 4 90 117 115 92
		f 4 209 -157 -206 210
		mu 0 4 118 89 91 116
		f 4 211 212 -208 -154
		mu 0 4 88 119 117 90
		f 4 213 -153 -210 214
		mu 0 4 120 87 89 118
		f 4 215 216 -212 -150
		mu 0 4 86 121 119 88
		f 4 217 -149 -214 218
		mu 0 4 122 85 87 120
		f 4 219 220 -216 -146
		mu 0 4 84 123 121 86
		f 4 221 -145 -218 222
		mu 0 4 124 83 85 122
		f 4 223 224 -220 -142
		mu 0 4 82 125 123 84
		f 4 225 -141 -222 226
		mu 0 4 126 81 83 124
		f 4 227 228 -224 -138
		mu 0 4 80 127 125 82
		f 4 229 -137 -226 230
		mu 0 4 128 78 81 126
		f 4 -230 231 232 -132
		mu 0 4 78 128 129 79
		f 4 -228 -134 -233 233
		mu 0 4 127 80 79 129
		f 4 234 235 236 -187
		mu 0 4 106 130 131 104
		f 4 237 -184 -237 238
		mu 0 4 132 105 104 131
		f 4 239 240 -235 -191
		mu 0 4 108 133 130 106
		f 4 241 -188 -238 242
		mu 0 4 134 107 105 132
		f 4 -240 -195 243 244
		mu 0 4 133 108 110 135
		f 4 -242 245 246 -192
		mu 0 4 107 134 136 109
		f 4 -244 -199 247 248
		mu 0 4 135 110 112 137
		f 4 -247 249 250 -196
		mu 0 4 109 136 138 111
		f 4 251 252 -248 -203
		mu 0 4 114 139 137 112
		f 4 253 -200 -251 254
		mu 0 4 140 113 111 138
		f 4 255 256 -252 -205
		mu 0 4 115 141 139 114
		f 4 257 -207 -254 258
		mu 0 4 142 116 113 140
		f 4 259 260 -256 -209
		mu 0 4 117 143 141 115
		f 4 261 -211 -258 262
		mu 0 4 144 118 116 142
		f 4 263 -215 -262 264
		mu 0 4 145 120 118 144
		f 4 265 266 -260 -213
		mu 0 4 119 146 143 117
		f 4 -264 267 268 -219
		mu 0 4 120 145 147 122
		f 4 -266 -217 269 270
		mu 0 4 146 119 121 148
		f 4 -269 271 272 -223
		mu 0 4 122 147 149 124
		f 4 -270 -221 273 274
		mu 0 4 148 121 123 150
		f 4 -273 275 276 -227
		mu 0 4 124 149 151 126
		f 4 -274 -225 277 278
		mu 0 4 150 123 125 152
		f 4 -277 279 280 -231
		mu 0 4 126 151 153 128
		f 4 -278 -229 281 282
		mu 0 4 152 125 127 154
		f 4 283 -232 -281 284
		mu 0 4 155 129 128 153
		f 4 -284 285 -282 -234
		mu 0 4 129 155 154 127
		f 4 286 287 288 -268
		mu 0 4 145 156 157 147
		f 4 289 -271 290 291
		mu 0 4 158 146 148 159
		f 4 292 293 -287 -265
		mu 0 4 144 160 156 145
		f 4 294 -267 -290 295
		mu 0 4 161 143 146 158
		f 4 296 297 -293 -263
		mu 0 4 142 162 160 144
		f 4 298 -261 -295 299
		mu 0 4 163 141 143 161
		f 4 -297 -259 300 301
		mu 0 4 162 142 140 164
		f 4 -299 302 303 -257
		mu 0 4 141 163 165 139
		f 4 304 305 -291 -275
		mu 0 4 150 166 159 148
		f 4 306 -272 -289 307
		mu 0 4 167 149 147 157
		f 4 -305 -279 308 309
		mu 0 4 166 150 152 168
		f 4 -307 310 311 -276
		mu 0 4 149 167 169 151
		f 4 -309 -283 312 313
		mu 0 4 168 152 154 170
		f 4 -312 314 315 -280
		mu 0 4 151 169 171 153
		f 4 -313 -286 316 317
		mu 0 4 170 154 155 172
		f 4 -316 318 -317 -285
		mu 0 4 153 171 172 155
		f 4 319 320 -301 -255
		mu 0 4 138 173 164 140
		f 4 321 -253 -304 322
		mu 0 4 174 137 139 165
		f 4 323 324 -320 -250
		mu 0 4 136 175 173 138
		f 4 325 -249 -322 326
		mu 0 4 176 135 137 174
		f 4 -324 -246 327 328
		mu 0 4 175 136 134 177
		f 4 -326 329 330 -245
		mu 0 4 135 176 178 133
		f 4 -328 -243 331 332
		mu 0 4 177 134 132 179
		f 4 -331 333 334 -241
		mu 0 4 133 178 180 130
		f 4 -335 335 336 -236
		mu 0 4 130 180 181 131
		f 4 -332 -239 -337 337
		mu 0 4 179 132 131 181
		f 4 338 339 340 -338
		mu 0 4 181 182 183 179
		f 4 -339 -336 341 342
		mu 0 4 182 181 180 184
		f 4 343 344 -342 -334
		mu 0 4 178 185 184 180
		f 4 345 -333 -341 346
		mu 0 4 186 177 179 183
		f 4 347 348 -344 -330
		mu 0 4 176 187 185 178
		f 4 349 -329 -346 350
		mu 0 4 188 175 177 186
		f 4 351 352 -348 -327
		mu 0 4 174 189 187 176
		f 4 353 -325 -350 354
		mu 0 4 190 173 175 188
		f 4 -352 -323 355 356
		mu 0 4 189 174 165 191
		f 4 -354 357 358 -321
		mu 0 4 173 190 192 164
		f 4 359 360 -356 -303
		mu 0 4 163 193 191 165
		f 4 361 -302 -359 362
		mu 0 4 194 162 164 192
		f 4 363 364 -360 -300
		mu 0 4 161 195 193 163
		f 4 365 -298 -362 366
		mu 0 4 196 160 162 194
		f 4 367 368 -364 -296
		mu 0 4 158 197 195 161
		f 4 369 -294 -366 370
		mu 0 4 198 156 160 196
		f 4 -368 -292 371 372
		mu 0 4 197 158 159 199
		f 4 -370 373 374 -288
		mu 0 4 156 198 200 157
		f 4 -372 -306 375 376
		mu 0 4 199 159 166 201
		f 4 -375 377 378 -308
		mu 0 4 157 200 202 167
		f 4 -376 -310 379 380
		mu 0 4 201 166 168 203
		f 4 -379 381 382 -311
		mu 0 4 167 202 204 169
		f 4 383 384 -380 -314
		mu 0 4 170 205 203 168
		f 4 385 -315 -383 386
		mu 0 4 206 171 169 204
		f 4 -386 387 388 -319
		mu 0 4 171 206 207 172
		f 4 -384 -318 -389 389
		mu 0 4 205 170 172 207
		f 4 390 391 392 -390
		mu 0 4 207 208 209 205
		f 4 -391 -388 393 394
		mu 0 4 208 207 206 210
		f 4 -393 395 396 -385
		mu 0 4 205 209 211 203
		f 4 -394 -387 397 398
		mu 0 4 210 206 204 212
		f 4 399 -381 -397 400
		mu 0 4 213 201 203 211
		f 4 401 402 -398 -382
		mu 0 4 202 214 212 204
		f 4 -402 -378 403 404
		mu 0 4 214 202 200 215
		f 4 -400 405 406 -377
		mu 0 4 201 213 216 199
		f 4 407 408 -404 -374
		mu 0 4 198 217 215 200
		f 4 409 -373 -407 410
		mu 0 4 218 197 199 216
		f 4 -408 -371 411 412
		mu 0 4 217 198 196 219
		f 4 -410 413 414 -369
		mu 0 4 197 218 220 195
		f 4 415 416 -412 -367
		mu 0 4 194 221 219 196
		f 4 417 -365 -415 418
		mu 0 4 222 193 195 220
		f 4 419 420 -416 -363
		mu 0 4 192 223 221 194
		f 4 421 -361 -418 422
		mu 0 4 224 191 193 222
		f 4 423 424 -420 -358
		mu 0 4 190 225 223 192
		f 4 425 -357 -422 426
		mu 0 4 226 189 191 224
		f 4 427 428 -424 -355
		mu 0 4 188 227 225 190
		f 4 429 -353 -426 430
		mu 0 4 228 187 189 226
		f 4 431 432 -428 -351
		mu 0 4 186 229 227 188
		f 4 433 -349 -430 434
		mu 0 4 230 185 187 228
		f 4 435 436 -432 -347
		mu 0 4 183 231 229 186
		f 4 437 -345 -434 438
		mu 0 4 232 184 185 230
		f 4 -438 439 440 -343
		mu 0 4 184 232 233 182
		f 4 -436 -340 -441 441
		mu 0 4 231 183 182 233
		f 3 442 443 -395
		mu 0 3 210 234 208
		f 3 444 -392 -444
		mu 0 3 234 209 208
		f 4 445 446 -443 -399
		mu 0 4 212 235 234 210
		f 4 447 -396 -445 448
		mu 0 4 236 211 209 234
		f 3 449 -446 -403
		mu 0 3 214 235 212
		f 3 450 -401 -448
		mu 0 3 236 213 211
		f 4 451 452 -450 -405
		mu 0 4 215 237 235 214
		f 4 453 -406 -451 454
		mu 0 4 238 216 213 236
		f 3 455 -452 -409
		mu 0 3 217 237 215
		f 3 456 -411 -454
		mu 0 3 238 218 216
		f 4 457 458 -456 -413
		mu 0 4 219 239 237 217
		f 4 459 -414 -457 460
		mu 0 4 240 220 218 238
		f 3 461 -458 -417
		mu 0 3 221 239 219
		f 3 462 -419 -460
		mu 0 3 240 222 220
		f 4 463 464 -462 -421
		mu 0 4 223 241 239 221
		f 4 465 -423 -463 466
		mu 0 4 242 224 222 240
		f 3 467 -464 -425
		mu 0 3 225 241 223
		f 3 468 -427 -466
		mu 0 3 242 226 224
		f 4 469 470 -468 -429
		mu 0 4 227 243 241 225
		f 4 471 -431 -469 472
		mu 0 4 244 228 226 242
		f 3 473 -470 -433
		mu 0 3 229 243 227
		f 3 474 -435 -472
		mu 0 3 244 230 228
		f 4 475 476 -474 -437
		mu 0 4 231 245 243 229
		f 4 477 -439 -475 478
		mu 0 4 245 232 230 244
		f 3 -478 479 -440
		mu 0 3 232 245 233
		f 3 -476 -442 -480
		mu 0 3 245 231 233
		f 4 480 481 482 -465
		mu 0 4 241 246 247 239
		f 4 483 -467 484 485
		mu 0 4 248 242 240 249
		f 4 486 487 -481 -471
		mu 0 4 243 250 246 241
		f 4 488 -473 -484 489
		mu 0 4 251 244 242 248
		f 4 -489 490 491 -479
		mu 0 4 244 251 252 245
		f 4 -487 -477 -492 492
		mu 0 4 250 243 245 252
		f 4 493 -459 -483 494
		mu 0 4 253 237 239 247
		f 4 495 496 -485 -461
		mu 0 4 238 254 249 240
		f 4 -496 -455 497 498
		mu 0 4 254 238 236 255
		f 4 -494 499 500 -453
		mu 0 4 237 253 256 235
		f 4 -498 -449 501 502
		mu 0 4 255 236 234 257
		f 4 -501 503 -502 -447
		mu 0 4 235 256 257 234
		f 4 -482 -488 504 -495
		mu 0 4 247 246 250 253
		f 4 -486 -497 505 -490
		mu 0 4 248 249 254 251
		f 4 -499 -503 506 -506
		mu 0 4 254 255 257 251
		f 4 -500 -505 507 -504
		mu 0 4 256 253 250 257
		f 4 -507 -508 -493 -491
		mu 0 4 251 257 250 252
		f 4 508 -26 509 510
		mu 0 4 258 18 334 259
		f 4 511 -34 -509 512
		mu 0 4 260 22 336 258
		f 4 513 -39 -512 514
		mu 0 4 261 27 332 260
		f 4 515 -46 -514 516
		mu 0 4 262 30 330 261
		f 4 -516 517 518 -52
		mu 0 4 328 262 263 34
		f 4 519 -56 -519 520
		mu 0 4 264 38 326 263
		f 4 521 -64 -520 522
		mu 0 4 265 42 324 264
		f 4 523 -68 -522 524
		mu 0 4 266 46 322 265
		f 4 525 -77 -524 526
		mu 0 4 267 51 320 266
		f 4 527 -76 -526 528
		mu 0 4 268 49 318 267
		f 4 -510 -20 529 530
		mu 0 4 259 14 314 269
		f 4 531 532 -530 -14
		mu 0 4 312 270 269 10
		f 4 533 534 -532 -8
		mu 0 4 310 271 270 6
		f 4 535 536 -534 -2
		mu 0 4 308 272 271 2
		f 4 537 538 -536 -7
		mu 0 4 306 273 272 1
		f 4 539 540 -538 -11
		mu 0 4 304 274 273 5
		f 4 -540 -17 541 542
		mu 0 4 274 8 302 275
		f 4 543 544 -542 -23
		mu 0 4 300 276 275 12
		f 4 545 546 -544 -29
		mu 0 4 298 277 276 16
		f 4 547 548 -546 -36
		mu 0 4 296 278 277 20
		f 4 549 550 -548 -43
		mu 0 4 294 279 278 25
		f 4 551 552 -550 -48
		mu 0 4 292 280 279 29
		f 4 553 554 -552 -54
		mu 0 4 290 281 280 33
		f 4 555 556 -554 -61
		mu 0 4 288 282 281 37
		f 4 -556 -66 557 558
		mu 0 4 282 41 286 283
		f 4 -558 -73 -528 559
		mu 0 4 283 45 316 268
		f 3 -511 560 561
		mu 0 3 258 259 284
		f 3 -513 -562 562
		mu 0 3 260 258 284
		f 3 -515 -563 563
		mu 0 3 261 260 284
		f 3 -517 -564 564
		mu 0 3 262 261 284
		f 3 -518 -565 565
		mu 0 3 263 262 284
		f 3 -521 -566 566
		mu 0 3 264 263 284
		f 3 -523 -567 567
		mu 0 3 265 264 284
		f 3 -525 -568 568
		mu 0 3 266 265 284
		f 3 -527 -569 569
		mu 0 3 267 266 284
		f 3 -529 -570 570
		mu 0 3 268 267 284
		f 3 -531 571 -561
		mu 0 3 259 269 284
		f 3 -533 572 -572
		mu 0 3 269 270 284
		f 3 -535 573 -573
		mu 0 3 270 271 284
		f 3 -537 574 -574
		mu 0 3 271 272 284
		f 3 -539 575 -575
		mu 0 3 272 273 284
		f 3 -541 576 -576
		mu 0 3 273 274 284
		f 3 -543 577 -577
		mu 0 3 274 275 284
		f 3 -545 578 -578
		mu 0 3 275 276 284
		f 3 -547 579 -579
		mu 0 3 276 277 284
		f 3 -549 580 -580
		mu 0 3 277 278 284
		f 3 -551 581 -581
		mu 0 3 278 279 284
		f 3 -553 582 -582
		mu 0 3 279 280 284
		f 3 -555 583 -583
		mu 0 3 280 281 284
		f 3 -557 584 -584
		mu 0 3 281 282 284
		f 3 -559 585 -585
		mu 0 3 282 283 284
		f 3 -560 -571 -586
		mu 0 3 283 268 284;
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
createNode skinCluster -n "DETALES_Shlem_DETALES_skinCluster";
	rename -uid "9A4770BC-4A04-7150-68AF-A5BA6709ECAA";
	setAttr -s 285 ".wl";
	setAttr ".wl[0:284].w"
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
		1 1 1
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
	rename -uid "36DBCF1E-42B0-5420-22C5-038F66C9486B";
	addAttr -ci true -sn "skeldarTexture" -ln "skeldarTexture" -dt "string";
	setAttr ".dc" 1;
	setAttr ".sc" -type "float3" 0.2 0.2 0.2 ;
	setAttr ".rfl" 0;
	setAttr ".skeldarTexture" -type "string" "PlayerMale/PlayerMale_Details_Color.jpg";
createNode file -n "PlayerMale_Details_color";
	rename -uid "658A46A4-4521-24C6-2763-F0BF234232D4";
	addAttr -ci true -sn "skeldarAssetImage" -ln "skeldarAssetImage" -dt "string";
	setAttr ".ftn" -type "string" "PlayerMale/PlayerMale_Details_Color.jpg";
	setAttr ".cs" -type "string" "sRGB";
	setAttr ".ifr" yes;
	setAttr ".skeldarAssetImage" -type "string" "PlayerMale/PlayerMale_Details_Color.jpg";
createNode place2dTexture -n "PlayerMale_Details_color_place2d";
	rename -uid "99E7C116-4E59-0F01-6D54-1E849772DA69";
createNode shadingEngine -n "skeldarTexture_PlayerMale_DetailsSG";
	rename -uid "21C0AC7C-42A9-8CCF-7F37-9EB48CB7DE90";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo1";
	rename -uid "FA47C0A2-4CD3-55F3-7140-90B1148973FD";
createNode dagPose -n "bindPose1";
	rename -uid "7527174F-419C-7512-EAB1-FE9821D256B0";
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
connectAttr "DETALES_Shlem_DETALES_skinCluster.og[0]" "DETALES_Shlem_DETALESShape.i"
		;
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "skeldarTexture_PlayerMale_DetailsSG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "skeldarTexture_PlayerMale_DetailsSG.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "DETALES_Shlem_DETALESShapeOrig.w" "DETALES_Shlem_DETALES_skinCluster.ip[0].ig"
		;
connectAttr "DETALES_Shlem_DETALESShapeOrig.o" "DETALES_Shlem_DETALES_skinCluster.orggeom[0]"
		;
connectAttr "Neck.wm" "DETALES_Shlem_DETALES_skinCluster.ma[0]";
connectAttr "Head.wm" "DETALES_Shlem_DETALES_skinCluster.ma[1]";
connectAttr "Jaw.wm" "DETALES_Shlem_DETALES_skinCluster.ma[2]";
connectAttr "Right_Eye.wm" "DETALES_Shlem_DETALES_skinCluster.ma[3]";
connectAttr "Left_Eye.wm" "DETALES_Shlem_DETALES_skinCluster.ma[4]";
connectAttr "Neck.liw" "DETALES_Shlem_DETALES_skinCluster.lw[0]";
connectAttr "Head.liw" "DETALES_Shlem_DETALES_skinCluster.lw[1]";
connectAttr "Jaw.liw" "DETALES_Shlem_DETALES_skinCluster.lw[2]";
connectAttr "Right_Eye.liw" "DETALES_Shlem_DETALES_skinCluster.lw[3]";
connectAttr "Left_Eye.liw" "DETALES_Shlem_DETALES_skinCluster.lw[4]";
connectAttr "Neck.obcc" "DETALES_Shlem_DETALES_skinCluster.ifcl[0]";
connectAttr "Head.obcc" "DETALES_Shlem_DETALES_skinCluster.ifcl[1]";
connectAttr "Jaw.obcc" "DETALES_Shlem_DETALES_skinCluster.ifcl[2]";
connectAttr "Right_Eye.obcc" "DETALES_Shlem_DETALES_skinCluster.ifcl[3]";
connectAttr "Left_Eye.obcc" "DETALES_Shlem_DETALES_skinCluster.ifcl[4]";
connectAttr "bindPose1.msg" "DETALES_Shlem_DETALES_skinCluster.bp";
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
connectAttr "DETALES_Shlem_DETALESShape.iog" "skeldarTexture_PlayerMale_DetailsSG.dsm"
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
// End of PlayerMale_Helmet.ma
