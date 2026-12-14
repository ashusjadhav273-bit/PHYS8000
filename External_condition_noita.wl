(* ::Package:: *)

(* ::Section:: *)
(*Preliminaries*)


(* ::Input:: *)
(*$Assumptions=True;*)


(* ::Subsection:: *)
(*Load xAct*)


(* ::Input:: *)
(*<<xAct`xTensor`*)
(*<<xAct`xCoba`*)


(* ::Subsection:: *)
(*Define constants*)


(* ::Text:: *)
(*Gravitational constant*)


(* ::Input:: *)
(*DefConstantSymbol[GravitationalConstant];*)
(*$Assumptions=$Assumptions&&GravitationalConstant>0;*)
(*Format[GravitationalConstant]="G";*)


(* ::Input:: *)
(*DefConstantSymbol[SpeedOfLight];*)
(*$Assumptions=$Assumptions&&SpeedOfLight>0;*)
(*Format[SpeedOfLight]="c";*)


(* ::Input:: *)
(*DefConstantSymbol[VacuumPermeability];*)
(*$Assumptions=$Assumptions&&VacuumPermeability>0;*)
(*Format[VacuumPermeability]="\!\(\*SubscriptBox[\(\[Mu]\), \(0\)]\)";*)


(* ::Print:: *)
(*SequenceForm["** ", xAct`xTensor`DefConstantSymbol, ": Defining ", "constant symbol ", VacuumPermeability, ". ", ""]*)


(* ::Print:: *)
(*SequenceForm["** ", xAct`xTensor`DefConstantSymbol, ": Defining ", "constant symbol ", VacuumPermeability, ". ", ""]*)


(* ::Print:: *)
(*SequenceForm["** ", xAct`xTensor`DefConstantSymbol, ": Defining ", "constant symbol ", VacuumPermeability, ". ", ""]*)


(* ::Print:: *)
(*SequenceForm["** ", xAct`xTensor`DefConstantSymbol, ": Defining ", "constant symbol ", VacuumPermeability, ". ", ""]*)


(* ::Subsection:: *)
(*Create manifold*)


(* ::Input:: *)
(*DefManifold[M,4,{a,b,c,d,e}];*)


(* ::Subsection:: *)
(*Create chart for cylindrical coordinates*)


(* ::Input:: *)
(*DefChart[cc,M,{0,1,2,3},{t[],q[],z[],\[Phi][]},ChartColor->Blue];*)
(*$Assumptions=$Assumptions&&q[]>=0&&0<=\[Phi][]<=2*\[Pi];*)
(*cc/:CIndexForm[0,cc]="t";*)
(*cc/:CIndexForm[1,cc]="q";*)
(*cc/:CIndexForm[2,cc]="z";*)
(*cc/:CIndexForm[3,cc]="\[Phi]";*)


(* ::Subsection:: *)
(*Create chart for spherical polar coordinates*)


(* ::Input:: *)
(*DefChart[sc,M,{0,1,2,3},{t[],r[],\[Theta][],\[Phi][]},ChartColor->Red];*)
(*$Assumptions=$Assumptions&&r[]>=0&&0<=\[Theta][]<=2*\[Pi];*)
(*sc/:CIndexForm[0,sc]="t";*)
(*sc/:CIndexForm[1,sc]="r";*)
(*sc/:CIndexForm[2,sc]="\[Theta]";*)
(*sc/:CIndexForm[3,sc]="\[Phi]";*)


(* ::Subsection:: *)
(*Set basis change between cylindrical and spherical coordinates*)


(* ::Input:: *)
(*ScalarsOfChart[cc]*)


(* ::Input:: *)
(*?SetBasisChange*)


(* ::Input:: *)
(*transformCCtoSC={q[]->r[]*Sin[\[Theta][]],z[]->r[]*Cos[\[Theta][]]};*)
(*jacobianCCtoSC=With[{old=ScalarsOfChart[cc],new=ScalarsOfChart[sc]},*)
(*Table[D[old[[i]]/.transformCCtoSC,new[[j]]],{i,1,4},{j,1,4}]*)
(*];*)
(*SetBasisChange[CTensor[jacobianCCtoSC,{cc,-sc}]]*)


(* ::Input:: *)
(*ComponentArray[CTensor[{0,0,A,0},{cc}],{sc}]*)


(* ::Input:: *)
(*transformFuncCCtoSC={F_[q[],z[]]:>F[r[],\[Theta][]]};*)
(*somefunc[q[],z[]]/.transformFuncCCtoSC*)


(* ::Subsection:: *)
(*Printing functions*)


(* ::Input:: *)
(*ClearAll[PrintComponentArray]*)
(*PrintComponentArray[args__]:=With[{ca=ArrayRules[SparseArray[ComponentArray[args]]]},*)
(*Do[Print[ca[[i]]],{i,1,Length[ca]}]*)
(*]*)


(* ::Input:: *)
(*ClearAll[WhichComponentArrayNonzero]*)
(*WhichComponentArrayNonzero[args__]:=With[{ca=ArrayRules[SparseArray[ComponentArray[args]]]},*)
(*Print[Select[ca,#[[2]]=!=0&][[All,1]]]*)
(*]*)


(* ::Section:: *)
(*Set up metric*)


(* ::Item:: *)
(*Metric is stationary: components independent of t*)


(* ::Item:: *)
(*Metric is static: no dt components*)


(* ::Item:: *)
(*Metric is axisymmetric: components independent of \[Phi]*)


(* ::Item:: *)
(*For any t=const hyperslice, metric will always measure positive spatial distances*)


(* ::Subitem:: *)
(*Spatial metric is therefore positive definite, and therefore can always be diagonalised*)


(* ::Subitem:: *)
(*Could also justify in terms of local flatness of spacetime*)


(* ::Subsection:: *)
(*Define base metric from TOV equation*)


(* ::Input:: *)
(*DefScalarFunction[\[Nu]];*)
(*$Assumptions=$Assumptions&&\[Nu][r[]]\[Element]Reals;*)


(* ::Input:: *)
(*DefScalarFunction[\[Lambda]];*)
(*$Assumptions=$Assumptions&&\[Lambda][r[]]\[Element]Reals;*)


(* ::Input:: *)
(*ClearAll[gTOV]*)
(*gTOV=CTensor[DiagonalMatrix[{*)
(*-SpeedOfLight^2*Exp[2*\[Nu][r[]]],*)
(*Exp[2*\[Lambda][r[]]],*)
(*r[]^2,*)
(*r[]^2*Sin[\[Theta][]]^2*)
(*}],{-sc,-sc}];*)
(*ComponentArray[gTOV,{-sc,-sc}]//MatrixForm*)


(* ::Subsection:: *)
(*Set up perturbed metric*)


(* ::Text:: *)
(*Attach \[Epsilon] to all perturbed quantities*)


(* ::Input:: *)
(*DefConstantSymbol[\[Epsilon]];*)
(*$Assumptions=$Assumptions&&\[Epsilon]>=0;*)


(* ::Input:: *)
(*ClearAll[g,\[CapitalDelta]g\[Theta]\[Theta],\[CapitalDelta]g\[Phi]\[Phi]]*)


(* ::Input:: *)
(*DefScalarFunction[\[CapitalDelta]\[Nu]];*)
(*$Assumptions=$Assumptions&&\[CapitalDelta]\[Nu][r[],\[Theta][]]\[Element]Reals;*)


(* ::Input:: *)
(*DefScalarFunction[\[CapitalDelta]\[Lambda]];*)
(*$Assumptions=$Assumptions&&\[CapitalDelta]\[Lambda][r[],\[Theta][]]\[Element]Reals;*)


(* ::Input:: *)
(*g=CTensor[*)
(*ComponentArray[gTOV,{-sc,-sc}]*DiagonalMatrix[{*)
(*Exp[2*\[Epsilon]*\[CapitalDelta]\[Nu][r[],\[Theta][]]],*)
(*Exp[2*\[Epsilon]*\[CapitalDelta]\[Lambda][r[],\[Theta][]]],*)
(*\[CapitalDelta]g\[Theta]\[Theta],*)
(*\[CapitalDelta]g\[Phi]\[Phi]*)
(*}],{-sc,-sc}];*)
(*ComponentArray[g,{-sc,-sc}]//MatrixForm*)


(* ::Item:: *)
(*Assume that every z=const hypersurface is conformally flat*)


(* ::Subitem:: *)
(*Circumferences of circles can only increase with q, never decrease*)


(* ::Subitem:: *)
(*Circumferences of circles can, however, differ between different z=const for the same q*)


(* ::Subitem:: *)
(*It follows that \[CapitalDelta]\[Zeta] must be a function of z only*)


(* ::Input:: *)
(*DefScalarFunction[\[CapitalDelta]\[Zeta]];*)
(*$Assumptions=$Assumptions&&\[CapitalDelta]\[Zeta][z[]/.transformCCtoSC]\[Element]Reals;*)


(* ::Input:: *)
(*\[CapitalDelta]g\[Phi]\[Phi]=Exp[2*\[Epsilon]*\[CapitalDelta]\[Eta][r[],\[Theta][]]]*)


(* ::Item:: *)
(*Local flatness of spacetime implies that Subscript[\[CapitalDelta]g, \[Theta]\[Theta]] and \[CapitalDelta]Subscript[g, \[Phi]\[Phi]] must coincide on the rotation axis*)


(* ::Subitem:: *)
(*Reference: Gourgoulhon, https://arxiv.org/abs/1003.5015v2, p. 30*)


(* ::Input:: *)
(*DefScalarFunction[\[CapitalDelta]\[Eta]];*)
(*$Assumptions=$Assumptions&&\[CapitalDelta]\[Eta][r[],\[Theta][]]\[Element]Reals;*)


(* ::Input:: *)
(*\[CapitalDelta]g\[Theta]\[Theta]=\[CapitalDelta]g\[Phi]\[Phi]*)


(* ::Input:: *)
(*{\[CapitalDelta]g\[Theta]\[Theta],\[CapitalDelta]g\[Phi]\[Phi]}/.\[Theta][]->0*)
(*{\[CapitalDelta]g\[Theta]\[Theta],\[CapitalDelta]g\[Phi]\[Phi]}/.\[Theta][]->\[Pi]*)


(* ::Input:: *)
(*ComponentArray[g,{-sc,-sc}]//MatrixForm*)


(* ::Text:: *)
(*When \[Epsilon]=0 metric should match metric of TOV equation*)


(* ::Input:: *)
(*ComponentArray[g/.\[Epsilon]->0,{-sc,-sc}]//MatrixForm*)


(* ::Subsection:: *)
(*Set metric*)


(* ::Input:: *)
(*SetCMetric[g,sc,SignatureOfMetric->{3,1,0}];*)


(* ::Section:: *)
(*Set up stress-energy tensor*)


(* ::Subsubsection:: *)
(*4-vector of local observer*)


(* ::Input:: *)
(*u=CTensor[{u0,0,0,0},{sc}];*)
(*u=u/.First[Simplify[PowerExpand[*)
(*Solve[u[a]*u[-a]==-SpeedOfLight^2&&u0<0,u0,Reals]*)
(*]]];*)
(*ComponentArray[u,{sc}]*)
(*u[a]*u[-a]*)


(* ::Subsubsection:: *)
(*Magnetic Field*)


(* ::Text:: *)
(*Constant magnetic field in z direction*)


(* ::Input:: *)
(*DefConstantSymbol[Bs]*)
(*$Assumptions=$Assumptions&&Bs>0;*)
(*DefConstantSymbol[Rs]*)
(*$Assumptions=$Assumptions&&Rs>0;*)


(* ::Text:: *)
(*Magnetic field inside a uniformly magnetised sphere; see e.g. Griffiths*)


(* ::Input:: *)
(*Bfield=B=CTensor[{0,(2 Bs Cos[\[Theta][]] Rs^3)/r[]^3,(Bs Rs^3 Sin[\[Theta][]])/r[]^4,0},{sc}]*)


(* ::Input:: *)
(*Bsqr=Bfield[a]*Bfield[-a]//Simplify*)


(* ::Text:: *)
(*This should be the right equation for a (-,+,+,+) metric, double-check in e.g. MTW*)


(* ::Input:: *)
(*Tem=1/VacuumPermeability*( *)
(*( *)
(*u[c]*u[d]/SpeedOfLight^2*)
(*+1/2*g[c,d]*)
(*)*Bsqr-Bfield[c]*Bfield[d]*)
(*);*)
(*Tem=ToCTensor[Tem[[0]],{-sc,-sc}]//Simplify;*)
(*PrintComponentArray[Tem,{-sc,-sc}]*)


(* ::Subsubsection:: *)
(*Perfect Fluid*)


(* ::Input:: *)
(*DefScalarFunction[p];*)
(*$Assumptions=$Assumptions&&p[\[Rho][r[],\[Theta][]]]>0;*)


(* ::Input:: *)
(*DefScalarFunction[\[Rho]];*)
(*$Assumptions=$Assumptions&&\[Rho][r[],\[Theta][]]>0;*)


(* ::Input:: *)
(*DefScalarFunction[\[Rho]0];*)
(*$Assumptions=$Assumptions&&\[Rho]0[r[]]>0;*)


(* ::Input:: *)
(*DefScalarFunction[\[CapitalDelta]\[Rho]];*)
(*$Assumptions=$Assumptions&&\[CapitalDelta]\[Rho][r[],\[Theta][]]\[Element]Reals;*)


(* ::Input:: *)
(*\[Rho][r_,\[Theta]_]:=\[Rho]0[r]+\[Epsilon]*\[CapitalDelta]\[Rho][r,\[Theta]];*)


(* ::Input:: *)
(*Tfluid =(\[Rho][r[],\[Theta][]]+p[\[Rho][r[],\[Theta][]]]/SpeedOfLight^2)*u[a]*u[b]+p[\[Rho][r[],\[Theta][]]]*g[a,b];*)
(*Tfluid=ToCTensor[Tfluid[[0]],{-sc,-sc}]//Simplify;*)
(*PrintComponentArray[Tfluid,{-sc,-sc}]*)


(* ::Subsubsection:: *)
(*Total*)


(* ::Text:: *)
(*Do not use \[Epsilon] here, as Tem is not small -- \[Epsilon] here results in zero magnetisation when considering boundary conditions*)


(* ::Input:: *)
(*T=\[Epsilon] Tem// Simplify;*)
(*PrintComponentArray[T,{-sc,-sc}]*)


(* ::Section:: *)
(*Einstein field equations and continuity equations*)


(* ::Subsection:: *)
(*Field equations*)


(* ::Input:: *)
(*MetricCompute[g,sc,Einstein];*)


(* ::Input:: *)
(*cd=CovDOfMetric[g];*)


(* ::Input:: *)
(*G=Einstein[cd];*)


(* ::Input:: *)
(*G=G//Simplify;*)


(* ::Input:: *)
(*WhichComponentArrayNonzero[G,{-sc,-sc}]*)


(* ::Input:: *)
(*FE=G-(8*\[Pi]*GravitationalConstant/SpeedOfLight^4)*T;*)


(* ::Input:: *)
(*FE=FE//Simplify;*)


(* ::Input:: *)
(*WhichComponentArrayNonzero[FE,{-sc,-sc}]*)


(* ::Input:: *)
(*FEs=ComponentArray[FE,{-sc,-sc}];*)


(* ::Subsection:: *)
(*Continuity equations*)


(* ::Input:: *)
(*CE=cd[-a][T[a,b]][[0]];*)


(* ::Input:: *)
(*CE=CE//Simplify;*)


(* ::Input:: *)
(*WhichComponentArrayNonzero[CE,{-sc}]*)


(* ::Input:: *)
(*CEs=ComponentArray[CE,{-sc}];*)


(* ::Subsection:: *)
(*All equations*)


(* ::Input:: *)
(*EQNs=Select[Flatten[{UpperTriangularize[FEs],CEs}],#=!=0&];*)
(*Length[EQNs]*)


(* ::Input:: *)
(*EQNs[[1]]*)


(* ::Text:: *)
(*Renormalise out overall factors of sin(\[Theta])*)


(* ::Input:: *)
(*sinthEQNs=Function[{EQN},*)
(*NestWhile[TrigExpand[#*Sin[\[Theta][]]]&,EQN,Quiet[Check[#/.\[Theta][]->0,None]===None]&]*)
(*]/@EQNs;*)
(*TrigFactor[sinthEQNs]/TrigFactor[EQNs]//Simplify*)
(*EQNs=sinthEQNs;*)


(* ::Input:: *)
(*sinthEQNs[[1]]*)


(* ::Section:: *)
(*Set up perturbation scheme*)


(* ::Text:: *)
(*Use Legendre polynomials in cos(\[Theta])*)


(* ::Input:: *)
(*ClearAll[Pl]*)
(*Pl[l_,f_,\[Theta]_]:=LegendreP[l,f*Cos[\[Theta]]]*)
(*Pl[l_,\[Theta]_]:=Pl[l,1,\[Theta]]*)


(* ::Text:: *)
(*Orthogonality operator -- defined so it caches previous results*)


(* ::Input:: *)
(*ClearAll[Plorth]*)
(*Plorth[l_,expr_,\[Theta]_]:=Plorth[l,expr,\[Theta]]=(2*l+1)/2*Integrate[expr*Pl[l,\[Theta]]*Sin[\[Theta]],{\[Theta],0,\[Pi]}]*)


(* ::Input:: *)
(*Table[Plorth[l1,Pl[l2,\[Theta][]],\[Theta][]],{l1,0,2},{l2,0,2}]*)


(* ::Text:: *)
(*Expand metric functions \[CapitalDelta]\[Nu], \[CapitalDelta]\[Lambda], \[CapitalDelta]\[Eta], \[CapitalDelta]\[Zeta] up to 2nd order Legendre polynomials*)


(* ::Input:: *)
(*\[CapitalDelta]\[Nu][r_,\[Theta]_]:=\[CapitalDelta]\[Nu]1[r]*Pl[1,\[Theta]]+\[CapitalDelta]\[Nu]2[r]*Pl[2,\[Theta]];*)


(* ::Input:: *)
(*\[CapitalDelta]\[Lambda][r_,\[Theta]_]:=\[CapitalDelta]\[Lambda]1[r]*Pl[1,\[Theta]]+\[CapitalDelta]\[Lambda]2[r]*Pl[2,\[Theta]];*)


(* ::Input:: *)
(*\[CapitalDelta]\[Eta][r_,\[Theta]_]:=\[CapitalDelta]\[Eta]1[r]*Pl[1,\[Theta]]+\[CapitalDelta]\[Eta]2[r]*Pl[2,\[Theta]];*)


(* ::Text:: *)
(*Expand metric function \[CapitalDelta]\[Zeta] up to 2nd order in power of z=r cos(\[Theta])*)


(* ::Input:: *)
(*\[CapitalDelta]\[Zeta][z_]:=\[CapitalDelta]\[Zeta]1*z+\[CapitalDelta]\[Zeta]2*z^2;*)


(* ::Text:: *)
(*Expand density \[CapitalDelta]\[Rho] up to 2nd order Legendre polynomials*)


(* ::Input:: *)
(*\[CapitalDelta]\[Rho][r_,\[Theta]_]:=\[CapitalDelta]\[Rho]1[r]*Pl[1,\[Theta]]+\[CapitalDelta]\[Rho]2[r]*Pl[2,\[Theta]];*)


(* ::Text:: *)
(*Expand radial coordinate up to 2nd order Legendre polynomials*)


(* ::Input:: *)
(*r[]:=rp*(1+\[Epsilon]*(\[Delta]R1*Pl[1,\[Theta][]]+\[Delta]R2*Pl[2,\[Theta][]]));*)


(* ::Input:: *)
(*\[Theta][]:=\[Theta]*)


(* ::Text:: *)
(*Note that from here we drop the square brackets from the coordinates*)


(* ::Section:: *)
(*Perturbation equations*)


(* ::Text:: *)
(*Expand field/continuity equations to 1st order in \[Epsilon]*)


(* ::Input:: *)
(*\[CapitalDelta]EQNs=Select[SeriesCoefficient[#,{\[Epsilon],0,1}]&/@EQNs,#=!=0&];*)


(* ::Text:: *)
(*Helper function to separate equations into cos(\[Theta]), sin(\[Theta]) and their coefficients*)


(* ::Input:: *)
(*ClearAll[SeparateIntoCoefficients]*)
(*SeparateIntoCoefficients[expr_,x_List]:={#2,Times@@(x^#1)}&@@@CoefficientRules[expr,x]*)


(* ::Text:: *)
(*This function separates an equation into cos(\[Theta]), sin(\[Theta]) and their coefficients to speed up the orthogonalisation*)


(* ::Input:: *)
(*ClearAll[\[CapitalDelta]EQNorth]*)
(*\[CapitalDelta]EQNorth[l_,eqni_]:=\[CapitalDelta]EQNorth[l,eqni]=Total[*)
(*#1*Plorth[l,#2,\[Theta]]&@@@*)
(*SeparateIntoCoefficients[TrigExpand[\[CapitalDelta]EQNs[[eqni]]],{Cos[\[Theta]],Sin[\[Theta]]}]*)
(*]*)


(* ::Text:: *)
(*Test that it works*)


(* ::Input:: *)
(*\[CapitalDelta]EQNorth[1,-1]==Plorth[1,\[CapitalDelta]EQNs[[-1]],\[Theta]]//Simplify*)


(* ::Text:: *)
(*Compute all orthogonal equations*)


(* ::Input:: *)
(*Do[Print[{l,eqni}];\[CapitalDelta]EQNorth[l,eqni],{l,1,2},{eqni,1,Length[\[CapitalDelta]EQNs]}]*)


(* ::Text:: *)
(*List all equations*)


(* ::Input:: *)
(*\[CapitalDelta]EQNorths=Select[Flatten[Table[\[CapitalDelta]EQNorth[l,eqni]==0,{l,1,2},{eqni,1,Length[\[CapitalDelta]EQNs]}]],#=!=0&];*)
(*Length[\[CapitalDelta]EQNorths]*)


(* ::Input:: *)
(*\[CapitalDelta]EQNorths[[1]] *)


(* ::Text:: *)
(*Check that equations are independent of \[Theta]*)


(* ::Input:: *)
(*\[CapitalDelta]EQNorths[[7]] // Simplify*)


(* ::Input:: *)
(*D[\[CapitalDelta]EQNorths,\[Theta]]*)


(* ::Input:: *)
(*\[CapitalDelta]EQNorths=DeleteCases[\[CapitalDelta]EQNorths,True];*)
(*Length[\[CapitalDelta]EQNorths]*)


(* ::Input:: *)
(*\[CapitalDelta]EQNorths[[6]]*)


(* ::Text:: *)
(*Renormalise out overall factors of rp*)


(* ::Input:: *)
(*Exponent[\[CapitalDelta]EQNorths[[All,1]],rp,Min]*)
(*\[CapitalDelta]EQNorths=Expand[\[CapitalDelta]EQNorths/rp^%];*)
(*Exponent[\[CapitalDelta]EQNorths[[All,1]],rp,Min]*)


(* ::Input:: *)
(*\[CapitalDelta]EQNorths=Delete[\[CapitalDelta]EQNorths,{{6},{12}}];*)
(*Length[\[CapitalDelta]EQNorths]*)


(* ::Section:: *)
(*Equations in Matrix form*)


(* ::Text:: *)
(*List all perturbation functions and their highest-order derivative*)


(* ::Input:: *)
(*fluidorder\[CapitalDelta]EQNorths=Sort@Reap[*)
(*Cases[\[CapitalDelta]EQNorths,h_Symbol[rp]:>Sow[0,h]/;StringStartsQ[SymbolName[h],"\[CapitalDelta]"],Infinity];*)
(*Cases[\[CapitalDelta]EQNorths,Derivative[o_][h_Symbol][rp]:>Sow[o,h]/;StringStartsQ[SymbolName[h],"\[CapitalDelta]"],Infinity],*)
(*_,{Max[#2],#1}&*)
(*][[2]]*)
(*fluid\[CapitalDelta]VARs=Flatten[Function[{o,h},Table[D[h[rp],{rp,n}],{n,0,o-1}]]@@@fluidorder\[CapitalDelta]EQNorths]*)
(*Length[%]*)


(* ::Input:: *)
(*10*)


(* ::Input:: *)
(*fluid\[CapitalDelta]VARs=Union[fluid\[CapitalDelta]VARs,{\[Delta]R1,\[Delta]R2}]*)
(*Length[%]*)


(* ::Input:: *)
(*{FLUIDsysb,FLUIDsysM}=CoefficientArrays[\[CapitalDelta]EQNorths,fluid\[CapitalDelta]VARs]*)


(* ::Input:: *)
(*FLUIDsysM=FLUIDsysM//Normal//Simplify*)


(* ::Input:: *)
(*FLUIDsysb=FLUIDsysb//Normal//Simplify;*)


(* ::Input:: *)
(**)


(* ::Section:: *)
(*Solving linear system numerically*)


(* ::Input:: *)
(*G=6.67430*10^-11;*)
(*c=299792458;*)
(*R0num=12475;*)
(*Gnum=G;*)
(*cnum=c;*)
(*muenum=4*Pi*10^(-7);*)
(*M0num=2.4*10^30;*)
(*Bsnum = 10^12;*)
(*fnum = 1-(2 G M0num)/(rp c^2);*)
(**)
(*(*find the bg metric functions and their derivatives*)*)
(*surfaceRules={\[Nu][rp]->Log[fnum]/2,\[Lambda][rp]->-Log[fnum]/2,Derivative[1][\[Nu]][rp]->(1-fnum)/(2 fnum rp),Derivative[1][\[Lambda]][rp]->(fnum-1)/(2 fnum rp),Derivative[2][\[Nu]][rp]->(fnum^2-1)/(2 fnum^2 rp^2),Derivative[2][\[Lambda]][rp]->(1-fnum^2)/(2 fnum^2 rp^2),Derivative[3][\[Nu]][rp]->(1-fnum^3)/(fnum^3 rp^3),Derivative[3][\[Lambda]][rp]->(fnum^3-1)/(fnum^3 rp^3)};*)
(**)
(*numRules={GravitationalConstant->Gnum,SpeedOfLight->cnum,M0->M0num,VacuumPermeability->muenum,Bs->Bsnum, Rs->R0num , rp->R0num};*)
(**)
(*bNum=N[Normal[FLUIDsysb]/. surfaceRules/. numRules] // FullSimplify*)
(**)
(*MNum=N[Normal[FLUIDsysM]/. surfaceRules/. numRules]// FullSimplify*)
(**)
(*(*Solve b+M.x=0 and find R1,R2*)*)
(*sol=LinearSolve[MNum,-bNum];*)


(* ::Input:: *)
(*sol // FullSimplify*)


(* ::Input:: *)
(*Clear[M];*)
(**)
(*M[Rinput_?NumericQ]:=Module[{surfaceRulesR,numRulesR,bNumR,MNumR,solR,solTemp,coeffVars,mode1,mode2,x1,x2,x3,x4,x5,x6},surfaceRulesR=surfaceRules;*)
(*numRulesR={GravitationalConstant->Gnum,SpeedOfLight->cnum,M0->M0num,VacuumPermeability->muenum,Bs->Bsnum,Rs->R0num,rp->Rinput};*)
(*bNumR=N[Normal[FLUIDsysb]/. surfaceRulesR/. numRulesR]//FullSimplify;*)
(*MNumR=N[Normal[FLUIDsysM]/. surfaceRulesR/. numRulesR]//FullSimplify;*)
(*solR=LinearSolve[MNumR,-bNumR];*)
(*(*Replace the derivatives with temporary symbols*)coeffVars={x1,x2,x3,x4,x5,x6};*)
(*solTemp=Expand[solR/. {Derivative[1][\[CapitalDelta]\[Lambda]1][x_]:>x1,Derivative[2][\[CapitalDelta]\[Eta]1][x_]:>x2,Derivative[2][\[CapitalDelta]\[Nu]1][x_]:>x3,Derivative[1][\[CapitalDelta]\[Lambda]2][x_]:>x4,Derivative[2][\[CapitalDelta]\[Eta]2][x_]:>x5,Derivative[2][\[CapitalDelta]\[Nu]2][x_]:>x6}];*)
(*(*Mode 1:six rows,three coefficients plus constant*)mode1=Table[Append[Table[Coefficient[solTemp[[i]],coeffVars[[j]]],{j,1,3}],solTemp[[i]]/. Thread[coeffVars->0]],{i,{1,3,5,7,9,11}}];*)
(*(*Mode 2:six rows,three coefficients plus constant*)mode2=Table[Append[Table[Coefficient[solTemp[[i]],coeffVars[[j]]],{j,4,6}],solTemp[[i]]/. Thread[coeffVars->0]],{i,{2,4,6,8,10,12}}];*)
(*{mode1,mode2}]*)
(*M[12475]*)


(* ::Input:: *)
(*M[50000]*)


(* ::Input:: *)
(**)
(*Clear[eta1,lambda1,nu1,mode1Coeff];*)
(**)
(*rmax=50000.;*)
(*rmin=R0num;*)
(**)
(*(*Coefficients and constant terms from the 6x4 mode-1 matrix*)*)
(*mode1Coeff[i_,j_,x_?NumericQ]:=M[x][[1,i,j]];*)
(**)
(*(*Boundary values*)*)
(*eta1Outer=10^-5;*)
(*lambda1Outer=10^-5;*)
(*nu1Outer=10^-5;*)
(*eta1PrimeOuter=10^-5;*)
(*nu1PrimeOuter=10^-5;*)
(**)
(*solMode1=NDSolveValue[{mode1Coeff[3,1,r] lambda1'[r]==lambda1[r],lambda1[rmax]==lambda1Outer},{lambda1},{r,rmax,rmin}];*)
(**)
(*(*Extract the interpolating functions*)*)
(*lambda1Sol=solMode1[[1]]*)


(* ::Input:: *)
(*lambda1Sol=solMode1[[1]][rmax]*)


(* ::Input:: *)
(*mode1Coeff[i_,j_][x_?NumericQ]:=M[x][[1,i,j]];*)
(**)


(* ::Input:: *)
(*mode1Coeff[3,1,30000]*)


(* ::Input:: *)
(*27326.582303117288`*)
(*rmax = 40000*)


(* ::Input:: *)
(*Plot[Evaluate[{solMode1[[1]][r]}],{r,rmin,rmax},PlotLegends->{"lambda1"},AxesLabel->{"r (m)","Metric perturbation"},PlotRange->All,ImageSize->Large]*)


(* ::Input:: *)
(*Clear[eta2,lambda2,nu2,mode2Coeff];*)
(**)
(*rmax=40000;*)
(*rmin=R0num;*)
(**)
(*(*Coefficients and constant terms from the 6x4 mode-2 matrix*)*)
(*mode2Coeff[i_,j_,x_?NumericQ]:=M[x][[2,i,j]];*)
(**)
(*(*Boundary values*)*)
(*lambda2Outer=10^(-5);*)
(**)
(*solMode2=Quiet[NDSolveValue[{mode2Coeff[3,1,r] lambda2'[r]+mode2Coeff[3,4,r]==lambda2[r],lambda2[rmax]==lambda2Outer},{lambda2},{r,rmax,rmin}]] ;*)
(**)
(*(*Extract the interpolating functions*)*)
(*lambda2Sol=solMode2[[1]]*)
(**)


(* ::Input:: *)
(*Quiet[Plot[Evaluate[{solMode2[[1]][r]}],{r,rmin,rmax},PlotLegends->{"lambda2"},AxesLabel->{"r (m)","Metric perturbation"},PlotRange->All,ImageSize->Large]]*)


(* ::Input:: *)
(*Legended[Graphics[Annotation[{{{{}, {}, Annotation[{Directive[Opacity[1.], RGBColor[0.24, 0.6, 0.8], AbsoluteThickness[2]], Line[CompressedData["*)
(*1:eJwVk3k4lY3Tx62R7Mq+lfJTqWwp1JmxZ6mQpSQVJUqyFCWlhKTioSwVHkqh*)
(*h7IVRQstnPW+HftySnFItmwR4vX+Nddc13y+M/O9ZlZ7nXE6zsfDwyPBy8Pz*)
(*/1HRsHLFlUP1ODP8HnM+yuGD4FQhnSP1GJ8su96qUA6Vn5/l7/aqx64p+6q5*)
(*O3KoqqU7B771KPww9nO6txxqKD79uRhcj4d097fd45dD7YUH1Mi4enTTp/4s*)
(*tZJFyufI65Fl9ai2EN8s374SvV2t+SOXUzEwgpA7u0kaN3RXcXxFqSg9mlh4*)
(*RE4af/npVDpJUFHnX5n1h3ml8fIlhdOaq6goSbevTmqWwvu5gy1MdSratH+J*)
(*ZFyWQvZ44lPl7VQ8KGqlmtwkiaaJbY6vfag45ROT4aIogWr1ftlTH6iYHiS8*)
(*f+qoCLIcysSefaZilPqppP9QBCPa58N9qFQsk3/RdklNBDt+Jrq0sqj47Er2*)
(*0VDOcrwr9lLkVTsVk0NQ6qX7chTZx3cuYpSKyoKL8cfdhXGKc9+GX4mGjZ3W*)
(*/HoBy5A+QR+XDKbhx/P/cAZ6+fBKSvPLqrM0DFIZbqHT+NBw29dwnzAaanCm*)
(*Rj4V8+HD8HG+6gga8i367uG7xIfhvAoyJ67TkC7onXxflg+1JHz032TQMPmH*)
(*xCnYw4vRG3jO+tXRMOuuYYx81iIYM5ZvX0mjYf2xQ9zKM4vw67TM/FsGDYci*)
(*SypjTRfhYIlm9Eo2DWuMMg4/5S6A3vbdd9910TBlU+pOCZ0F6La8X75qnIYS*)
(*+aOlJsx52HnUYKpGmY7/hjXbXNOahe0OTWlP1Oi4fsWGzXrzf8AAzhrfXEPH*)
(*uxm85jLkH9BWKY901qKj3JjVrVPn/4Biu75Ivz4dJ/pjI4PoM/DbQV9N1I6O*)
(*jRbv516FT0Mx6tm4XqCj2SXj7+f+TkLhFvagcQQdH3BcHuu3TkKeanCCWiQd*)
(*W2YPLVcvmYSs+ZLGH9F0zHhkahZ9fBJuVep6XvyHjjlbyw6EkRPgp6Mbkp1H*)
(*R9YdDb3RZ+OwRl0n82czHbfMuat73v4FguKP2ZltdLweMqbLDfgFP+YUhB07*)
(*6aiuIl2f5PALnrfyh1R009HYwWndwZW/YEdi667oQTpeTus23G8yCm4LlydV*)
(*eBlYF+vjczxgGG51Me0ctRmYpfFi/IjITwikmV0V2MLAwG2Vl0JbBmBfZcXL*)
(*Cl0GagQ1WTc8HADFuzmrVbcx0GZEvttlxwDk2Z2b/mnKwDZjWcnU4B9Q+1r5*)
(*UbQbA2kh/D+og30wnX5qtiKKgSdUy3ZVSfSCelOo+OMYBs4KkxsudveArUTU*)
(*muQ4BqbvjUqMKemBjJh0W/8EBko7fJ0879wDGPzpvvp9Bs6VC75pzPwON+zU*)
(*TG6UMLCEtv/5Oso3UFpgX3TvZmCuWMTfHSc4YGH0JdG6h4Er3uT/Pa/IgYCz*)
(*A48M+hi4USrWyoTVBe9/LtLFhxiYd/xDh8O2LjjWqq38YZqB9OFDWmUSnVBU*)
(*HFu9UYKJbeNVOsNtbQDexn/ndzLRLvlE1V9qEwRWCPp2IRM3Jx2JM0poguwV*)
(*DewqcyY6H41P+uHUBDzlJ/LDbZhYu9PwfhanEd4LpOybcWbiWm83R88ZNpg9*)
(*GS2YOMXEFcj/mmbWAMGzr1c2BjBRp9FwUVC8AR7uiY0sDWJiw4HS60XtJPBP*)
(*K7sEhTFxmYh1LgST8NHalmc0iomG3KziOgcCrAZyXX/eY+KzOFRNcWBA6M7A*)
(*GmoGE1vVeSM2TtLhSZKJdsG/TLzTGxlwK50OQsZsXt/HTHwVaZ7ytIcG9fGL*)
(*hdxiJkb8LYuCa1Sw1Xbn/1bHxMKWmkfC/Z9h9xmJ4tYpJh7hI/QWjGvhWO3z*)
(*opgZJhoY6tSQszUQscrhP/25JT35AA+TqhoorPrnSSIPCwclNnCbd9aAqLB0*)
(*pvUKFsYTNkGitu+Bkb0yvkKdhTIlNXy1c9XQO1F+/bgGCyuZs7/f3q6GeSuX*)
(*GBlNFrqGUrya1atBezjlypmNLFSsMJraZVsFt4zkwv5nyMK/QnsCNZ6+Anu2*)
(*wrE0OxZyAj2bfTNewrF1r49a7mGh3vrVofvgJUScdz884bA0zwMYxJ4XUKj6*)
(*wH2vKwtV5nsKVDe/ANFTyo5CR1n4rlK+6w1RBgx+NUpYKAvLCx9u3mNaAr2u*)
(*70zWXWCheT+vY/VEMcwXHDZqvMjCByLij2XzikHbIdtgy1UW2rhdNYqXLIZb*)
(*Gas39t9kYaK+xUh8VxHYb10r75bDwhX3L7zLyiuAp83uk5RcFg4I/Nu+QrUA*)
(*hEOTSM08FqY8n+8JSM2HDy8X4n4XspCXpnNQ+HYeGG9v/5NSycK07dqkRtJj*)
(*SG+TaLlUxULT+g++nbKP4fd5q9Ljb1lY9FB/lX9WLpS8Kju59SMLz+70NxEp*)
(*ewRaJgmdTcRSvc7Yq6axHIjt/FhRzWbhoR1zw6MxOdB7ce5ObvOSX1mXDtQp*)
(*5cC/1b72ZztZ+NC3yjfDPhtkKeZvZPpZGBWRSp2MzgQB05kspwUWZkN4UNV0*)
(*Gnh923zRmJfABDf3KVnnNHh/9bjbGgECa63+Cw0rS4WLtWyJ8eUEqr6ElA0X*)
(*U2DcvOhK0ioC7dfeMUncdAccens8LsgTKGrunrsrJxmeRSsaHVUicHoP25Ep*)
(*lwx+n66P6awm8KLRuSwlsSTotvLyIrUJHLVhjvLrJAClP51SuYXA/IkNi6lm*)
(*tyHjOqGYrUdg4qOTmrvdb4Fb/Y7GM9sJVNcm+QfS44FlI2chYUHguvOTQ7aO*)
(*10H75271aSsCXwyteeZ1Mxbi46Pnv9gQaH2nbNUGWgxY0cfKn+0l0OOWiVqC*)
(*SzS8sWes23OQwJ66J+JyD68C31DrXQFPAi078mpeiVyFXTd7+KuOLO277ru+*)
(*eNgVaKLOfvufD4Ep1l/fGr+4DD+t1mfxBhF4aq55vXx6OOj0GYhVhhDoo3Rc*)
(*6EfOBTgXgxEBoQS+zFe6cbj0PPB8dHPvvEjgu+vtN/v7QkHWNFb2RSyBEdQk*)
(*adqDEPDoToo5dYNA/lqXFMu2YMiJzJxcfWtJX+P3t0LFYNB+W85OSCLwZuaT*)
(*we7iQAg+9N7U8i6BulMapZcFAqFinl48l0rgjE/xU+eqADAz6UnwzSCwtCby*)
(*xn30h7iOkb+q/xJYqFJjsFHmFDAvzPo35xB42WzdO6VffrC/UsrOLI/A+90i*)
(*aUfqT0DAVhRSLiXwoSPloOuwN5Q32YWyywncz44T+iDmDX9C3LhxFQQukzny*)
(*RW6bF0SXBnyYqiYwm+Wn+/bREaA5husVviPwc8LwFW/mYZAYi8nxqiXw4HQ8*)
(*PPL2hPtbMiOJOgLJNa8Hyt8dhG5W/kgMjUC3bzxztGh3WBdQfmgHk0Bp8a0z*)
(*NfsPQHEh3aSATWB6HsHbudENftu1Pj3cTKCI5KC+6QZX2DH4XUG2jcBLnEOZ*)
(*koYuULd+djqKQ+B4VtnRkLP7QJQqeMKom8DYBLvvtk+cwMlXqmX0O4HCHblc*)
(*mV5HSBdSsXzCJfDO4r3LgZsc4csTrXKPH0v3GyH4ni/KAdZaGWjIDBIokH3t*)
(*QnvtXvDjQjJ1mMCAYSeJnNQ9MKnhFmg4QeDISeoTpXB7MP7g9XVoauk/kjsm*)
(*XOPsINIrYM+jmSX/9sqeTc23hY+84W8OzBHolKm7W7XDBkRyYrQlF5buK+xb*)
(*rp6yDWhl1+/25iFRvKMjWy5gF9DO7Il5y0ti/Xu2jxRhDaehqVqBn8QwzcvK*)
(*xyjWICnhPnlWgEQ9oeT+fVVWYDgIblRBEkdPaEcfsLYCj7p1r1WESNR9fm5I*)
(*/KslRD1aoRIsTGLfAXLth6uWUBA5Fvl5OYnve7N0P222BPJg63fFFST+YZjL*)
(*HeNawO9tbyzPiJKYn7i6YyTXApRXPsr/IEZiVMH9y+X+FmD2K26FvASJ59Kk*)
(*lgvssABfRkCAvySJZ1p+XNKWtoDEfOeG91IkWvZEfYsYMYeX0cYGq2RIXGZi*)
(*tt2CNIeuI+ppfitJLHa/Edvw0hz4di6bfbOKRIV3r8mQHHPQUhjykJYjcQt3*)
(*u1J4ojnsmWp45yNPYreNz0n9K+ZwrqFiTZUCiZInH9eOBJtDRlFmjIQSia9q*)
(*92vN+ZhD7Y1rP7yVSYymbou6d9AcxM32PhNVI3HSIitx0cIc8kv7jDzXknil*)
(*/HX8Jllz6LizypF3C4meyw82GbwxA57AuTIXHRIX+KJF7EvNQNP+m+xTXRJ5*)
(*LlAKT+aZQYhAUZeTAYl3or0M+ZPMQPSchW+uEYmuaa23Qo6bAbiGRFpbkKjV*)
(*5KHaIGkGufINRbcPkFjJlukk/U3htBIfz6L7kh5vrefYUVMwVNV3CvQg8ZOb*)
(*NVvBzRSoGim/nQ6TaHHC7EyUqSmMbD4A8sdJHPHrY5bImsI2y2/kw0ASoXNX*)
(*zLVaBFrQ2ETFdRLn9ifIfVZDGKNJGX9/QeJ259MXm7/sBEP3cfXlog341ly5*)
(*7u6UEWxNzug45deA3d2rF8qOGILcoI2/wqcGXPPfNUMzP30YU0/bf0+RjR6G*)
(*CR9ElulCzGKRnEsYG1P26XaYFm4Cqapjuj1MNt67fiYgTnkDuKpxVYo2NuIF*)
(*QTP2FaYmXM71/V5zvRHXXuaJ/iS4FrKW3eIt4DQiUWI/JUBbDeelLkzQjZtQ*)
(*q9/GjeuvBrZ/BLEmqQkdR0f9xMWUYZE39RhvfxO6FZ1zT12nAKfLRg9eMm/G*)
(*hrxazQIvWWgyHSii32tGQj7ZIl9pJUyeL2S7TDcjyEx5X52QgmkymNiwrwX7*)
(*V1vqPZWThHHBdk12fgvmlMSV/acqBnk9wo4vBFtxaLfVSgNtEXDOams+6dGK*)
(*GgXC+Z2vhKD3wn96p0paMbW1sVcqRRA2LVh75Ym1ofNnOXvxa/wQcDh66IV3*)
(*G5aHhdW9ofKCn1+8DU9NGx510RObUeEBDwcdXhX5dpzSttR4fOYvRW9/+z/R*)
(*p9uxsNaJM/B7llIrbD/xP1o7FrztXJF4e4Zim+pZnKnegT1CLQEuUb8pNxnG*)
(*uPdyBwbIU7RooZOU5xqK+XYdHdhGS/zKfTFOobvdO6mo04m/v0Q+O7JzjJJj*)
(*8H1x7e1O1Pze6hmUNko5M0Ib5e3txDFl6t62tcMUderLivVGXegu4LFtePAn*)
(*Jd7e3+l2Sheu2bXlVV35D8pwYY31h8EuHDvVY3iso4/C2nrT2GK4C+1spJrT*)
(*2H2UZ2+dN30a6cIh+ZZsgtZHCSD7pevGunAqYW2NXVUfZWRC7AttugtVWprW*)
(*hmYs5cbuZ9n8HLxRpdhW7dlH+VU/nv1NiYPO28RMn/dwKaRj9R0vFQ7m17JH*)
(*dbu4lOKOmNgeVQ5ObNQqf9vEpQQOyftzV3Mw2Z2t9ecTlzImAdsG/sfBJ5o7*)
(*1UPyuZRx15vMX/oc7PDbQp3251LYX53fB23loOy30cPxx7mUUl/VsnFDDsbF*)
(*rLmh5smlBIeXpE8acXB7n7C6894lPrPVewY4ODTNv2NGd4nXzHG9YMrBv9RI*)
(*s5INS/zzkzazZhxMH6idCtJY4mv+bp635GBKDnVUdBWX4mRbt/qSNQdFo9Zc*)
(*+iHGpeg1/rNyYRcHt+FpC9YyLkXaw10o0nap/5qq/reLvZSJXo3ZRTsOKmht*)
(*efxippfyf+b7PUA=*)
(*"]]}, "Charting`Private`Tag#1"]}}, {}}, <|"HighlightElements" -> <|"Label" -> {"XYLabel"}, "Ball" -> {"InterpolatedBall"}|>, "LayoutOptions" -> <|"PanelPlotLayout" -> <||>, "PlotRange" -> {All, All}, "Frame" -> {{False, False}, {False, False}}, "AxesOrigin" -> {12475.000357653089`, 0}, "ImageSize" -> {576, 576/GoldenRatio}, "Axes" -> {True, True}, "LabelStyle" -> {}, "AspectRatio" -> GoldenRatio^(-1), "DefaultStyle" -> {Directive[Opacity[1.], RGBColor[0.24, 0.6, 0.8], AbsoluteThickness[2]]}, "HighlightLabelingFunctions" -> <|"CoordinatesToolOptions" -> ({(Identity[#]& )[Part[#, 1]], (Identity[#]& )[Part[#, 2]]}& ), "ScalingFunctions" -> {{Identity, Identity}, {Identity, Identity}}|>, "Primitives" -> {}, "GCFlag" -> False|>, "Meta" -> <|"DefaultHighlight" -> {"Dynamic", None}, "Index" -> {}, "Function" -> Plot, "GroupHighlight" -> False|>|>, "DynamicHighlight"], AspectRatio -> GoldenRatio^(-1), Axes -> {True, True}, AxesLabel -> {HoldForm["r (m)"], HoldForm["Metric perturbation"]}, AxesOrigin -> {12475.000357653089`, 0}, DisplayFunction -> Identity, Frame -> {{False, False}, {False, False}}, FrameLabel -> {{None, None}, {None, None}}, FrameTicks -> {{Automatic, Automatic}, {Automatic, Automatic}}, GridLines -> {None, None}, GridLinesStyle -> Directive[GrayLevel[0.5, 0.4]], ImagePadding -> All, ImageSize -> Large, Method -> {"DefaultBoundaryStyle" -> Automatic, "DefaultGraphicsInteraction" -> {"Version" -> 1.2, "TrackMousePosition" -> {True, False}, "Effects" -> {"Highlight" -> {"ratio" -> 2}, "HighlightPoint" -> {"ratio" -> 2}, "Droplines" -> {"freeformCursorMode" -> True, "placement" -> {"x" -> "All", "y" -> "None"}}}}, "DefaultMeshStyle" -> AbsolutePointSize[6], "ScalingFunctions" -> None, "CoordinatesToolOptions" -> {"DisplayFunction" -> ({(Identity[#]& )[Part[#, 1]], (Identity[#]& )[Part[#, 2]]}& ), "CopiedValueFunction" -> ({(Identity[#]& )[Part[#, 1]], (Identity[#]& )[Part[#, 2]]}& )}}, PlotRange -> {All, All}, PlotRangeClipping -> True, PlotRangePadding -> {{Scaled[0.02], Scaled[0.02]}, {Scaled[0.05], Scaled[0.05]}}, Ticks -> {Automatic, Automatic}],Placed[\!\(TraditionalForm\`*)
(*FormBox[*)
(*TemplateBox[{"\"lambda2\""},*)
(*"LineLegend",*)
(*DisplayFunction->(FormBox[StyleBox[StyleBox[PaneBox[TagBox[GridBox[{{TagBox[GridBox[{{GraphicsBox[{{Directive[EdgeForm[Directive[Opacity[0.3], GrayLevel[0]]], PointSize[0.5], Opacity[1.], RGBColor[0.24, 0.6, 0.8], AbsoluteThickness[2]], {LineBox[{{0, 12.5}, {20, 12.5}}]}}, {Directive[EdgeForm[Directive[Opacity[0.3], GrayLevel[0]]], PointSize[0.5], Opacity[1.], RGBColor[0.24, 0.6, 0.8], AbsoluteThickness[2]], {}}}, AspectRatio -> Full, ImageSize -> {20, 12.5}, PlotRangePadding -> None, ImagePadding -> Automatic, BaselinePosition -> (Scaled[0.18000000000000002`] -> Baseline)], #}}, GridBoxAlignment -> {"Columns" -> {Center, Left}, "Rows" -> {{Baseline}}}, AutoDelete -> False, GridBoxDividers -> {"Columns" -> {{False}}, "Rows" -> {{False}}}, GridBoxItemSize -> {"Columns" -> {{All}}, "Rows" -> {{All}}}, GridBoxSpacings -> {"Columns" -> {{0.5}}, "Rows" -> {{0.8}}}], "Grid"]}}, GridBoxAlignment -> {"Columns" -> {{Left}}, "Rows" -> {{Top}}}, AutoDelete -> False, GridBoxItemSize -> {"Columns" -> {{Automatic}}, "Rows" -> {{Automatic}}}, GridBoxSpacings -> {"Columns" -> {{1}}, "Rows" -> {{0}}}], "Grid"], Alignment -> Left, AppearanceElements -> None, ImageMargins -> {{5, 5}, {5, 5}}, ImageSizeAction -> "ResizeToFit"], LineIndent -> 0, StripOnInput -> False], {FontFamily -> "Arial"}, Background -> Automatic, StripOnInput -> False], TraditionalForm]& ),*)
(*Editable->True,*)
(*InterpretationFunction:>(RowBox[{"LineLegend", "[", RowBox[{RowBox[{"{", RowBox[{"Directive", "[", RowBox[{RowBox[{"Opacity", "[", "1.`", "]"}], ",", TemplateBox[<|"color" -> RGBColor[0.24, 0.6, 0.8]|>, "RGBColorSwatchTemplate"], ",", RowBox[{"AbsoluteThickness", "[", "2", "]"}]}], "]"}], "}"}], ",", RowBox[{"{", #, "}"}], ",", RowBox[{"LegendMarkers", "->", "None"}], ",", RowBox[{"LabelStyle", "->", RowBox[{"{", "}"}]}], ",", RowBox[{"LegendLayout", "->", "\"Column\""}]}], "]"}]& )],*)
(*TraditionalForm]\),After]]*)


(* ::Input:: *)
(*Clear[eta1,lambda1,nu1,mode1Coeff];*)
(**)
(*rmax=13000.;*)
(*rmin=R0num;*)
(**)
(*(*Coefficients and constant terms from the 6x4 mode-1 matrix*)*)
(*mode1Coeff[i_,j_,x_?NumericQ]:=M[x][[1,i,j]];*)
(**)
(*(*Boundary values*)*)
(*eta1Outer=10^-2;*)
(*lambda1Outer=10^-2;*)
(*nu1Outer=10^-2;*)
(*eta1PrimeOuter=0;*)
(*nu1PrimeOuter=0;*)
(**)
(*solMode1=NDSolveValue[{(*\[CapitalDelta]\[Eta]1:row 2*)mode1Coeff[2,1,r] lambda1'[r]+mode1Coeff[2,2,r] eta1''[r]+mode1Coeff[2,3,r] nu1''[r]+mode1Coeff[2,4,r]==eta1[r],(*\[CapitalDelta]\[Lambda]1:row 3*)mode1Coeff[3,1,r] lambda1'[r]+mode1Coeff[3,2,r] eta1''[r]+mode1Coeff[3,3,r] nu1''[r]+mode1Coeff[3,4,r]==lambda1[r],(*\[CapitalDelta]\[Nu]1:row 4*)mode1Coeff[4,1,r] lambda1'[r]+mode1Coeff[4,2,r] eta1''[r]+mode1Coeff[4,3,r] nu1''[r]+mode1Coeff[4,4,r]==nu1[r],(*Boundary conditions at r=13 km*)eta1[rmax]==eta1Outer,lambda1[rmax]==lambda1Outer,nu1[rmax]==nu1Outer,eta1'[rmax]==eta1PrimeOuter,nu1'[rmax]==nu1PrimeOuter},{eta1,lambda1,nu1},{r,rmax,rmin}];*)
(**)
(*(*Extract the interpolating functions*)*)
(*eta1Sol=solMode1[[1]]*)
(*lambda1Sol=solMode1[[2]]*)
(*nu1Sol=solMode1[[3]]*)


(* ::Input:: *)
(*solMode2[[1]][rmin]*)


(* ::Input:: *)
(*0.00001`*)


(* ::Input:: *)
(*fnum*)
