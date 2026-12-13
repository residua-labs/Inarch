import EsmetaIR.Proofs.Assert
import EsmetaIR.Proofs.Binary
import EsmetaIR.Proofs.BinaryExpression
import EsmetaIR.Proofs.Call
import EsmetaIR.Proofs.Closure
import EsmetaIR.Proofs.Contains
import EsmetaIR.Proofs.Continuation
import EsmetaIR.Proofs.Convert
import EsmetaIR.Proofs.Copy
import EsmetaIR.Proofs.Debug
import EsmetaIR.Proofs.Equality
import EsmetaIR.Proofs.Exists
import EsmetaIR.Proofs.ExprInst
import EsmetaIR.Proofs.InstanceOf
import EsmetaIR.Proofs.Keys
import EsmetaIR.Proofs.Lexical
import EsmetaIR.Proofs.List
import EsmetaIR.Proofs.Literals
import EsmetaIR.Proofs.Map
import EsmetaIR.Proofs.MathOperation
import EsmetaIR.Proofs.Parse
import EsmetaIR.Proofs.Power
import EsmetaIR.Proofs.Print
import EsmetaIR.Proofs.Random
import EsmetaIR.Proofs.Record
import EsmetaIR.Proofs.Refusal
import EsmetaIR.Proofs.SdoCall
import EsmetaIR.Proofs.Size
import EsmetaIR.Proofs.SourceText
import EsmetaIR.Proofs.Substring
import EsmetaIR.Proofs.Syntactic
import EsmetaIR.Proofs.ToApproxNumber
import EsmetaIR.Proofs.ToBigInt
import EsmetaIR.Proofs.ToCodeUnit
import EsmetaIR.Proofs.ToMath
import EsmetaIR.Proofs.ToNumber
import EsmetaIR.Proofs.ToStr
import EsmetaIR.Proofs.Trim
import EsmetaIR.Proofs.TypeCheck
import EsmetaIR.Proofs.TypeOf
import EsmetaIR.Proofs.Unary
import EsmetaIR.Proofs.Variable
import EsmetaIR.Proofs.VariableRef
import EsmetaIR.Proofs.Variadic

#print axioms EsmetaIR.Proofs.evalEBigInt
#print axioms EsmetaIR.Proofs.evalEBool
#print axioms EsmetaIR.Proofs.evalECodeUnit
#print axioms EsmetaIR.Proofs.evalEEnum
#print axioms EsmetaIR.Proofs.evalEGrammarSymbol
#print axioms EsmetaIR.Proofs.evalEInfinity
#print axioms EsmetaIR.Proofs.evalEMath
#print axioms EsmetaIR.Proofs.evalENull
#print axioms EsmetaIR.Proofs.evalENumber
#print axioms EsmetaIR.Proofs.evalEStr
#print axioms EsmetaIR.Proofs.evalEUndef
#print axioms EsmetaIR.Proofs.evalEYet
#print axioms EsmetaIR.Proofs.evalETrim
#print axioms EsmetaIR.Proofs.evalEUnary
#print axioms EsmetaIR.Proofs.unaryAbs
#print axioms EsmetaIR.Proofs.unaryFloor
#print axioms EsmetaIR.Proofs.unaryNeg
#print axioms EsmetaIR.Proofs.unaryNot
#print axioms EsmetaIR.Proofs.unaryBNot
#print axioms EsmetaIR.Proofs.evalESizeOf
#print axioms EsmetaIR.Proofs.evalECopy
#print axioms EsmetaIR.Proofs.evalEList
#print axioms EsmetaIR.Proofs.evalELexical
#print axioms EsmetaIR.Proofs.evalEInstanceOf
#print axioms EsmetaIR.Proofs.evalESyntactic
#print axioms EsmetaIR.Proofs.evalETypeOf
#print axioms EsmetaIR.Proofs.evalERecord
#print axioms EsmetaIR.Proofs.evalIExpr
#print axioms EsmetaIR.Proofs.evalILet
#print axioms EsmetaIR.Proofs.evalINop
#print axioms EsmetaIR.Proofs.evalIReturn
#print axioms EsmetaIR.Proofs.evalIIf
#print axioms EsmetaIR.Proofs.evalIWhile
#print axioms EsmetaIR.Proofs.evalISeq
#print axioms EsmetaIR.Proofs.evalIPush
#print axioms EsmetaIR.Proofs.evalIPop
#print axioms EsmetaIR.Proofs.evalIAssign
#print axioms EsmetaIR.Proofs.evalIExpand
#print axioms EsmetaIR.Proofs.evalIDelete
#print axioms EsmetaIR.Proofs.evalNameRef
#print axioms EsmetaIR.Proofs.evalTempRef
#print axioms EsmetaIR.Proofs.evalGlobalRef
#print axioms EsmetaIR.Proofs.evalFieldRef
#print axioms EsmetaIR.Proofs.evalERef
#print axioms EsmetaIR.Proofs.evalETypeCheck
#print axioms EsmetaIR.Proofs.evalBinaryAnd
#print axioms EsmetaIR.Proofs.evalBinaryOr
#print axioms EsmetaIR.Proofs.evalBinaryXor
#print axioms EsmetaIR.Proofs.evalBinaryEqual
#print axioms EsmetaIR.Proofs.evalBinaryAdd
#print axioms EsmetaIR.Proofs.evalBinarySub
#print axioms EsmetaIR.Proofs.evalBinaryMul
#print axioms EsmetaIR.Proofs.evalBinaryDiv
#print axioms EsmetaIR.Proofs.evalBinaryLt
#print axioms EsmetaIR.Proofs.evalBinaryMod
#print axioms EsmetaIR.Proofs.evalBinaryBAnd
#print axioms EsmetaIR.Proofs.evalBinaryBOr
#print axioms EsmetaIR.Proofs.evalBinaryBXOr
#print axioms EsmetaIR.Proofs.evalBinaryLShift
#print axioms EsmetaIR.Proofs.evalBinaryRShift
#print axioms EsmetaIR.Proofs.evalEExists
#print axioms EsmetaIR.Proofs.evalESubstring
#print axioms EsmetaIR.Proofs.evalEClo
#print axioms EsmetaIR.Proofs.evalECont
#print axioms EsmetaIR.Proofs.evalEMathOp
#print axioms EsmetaIR.Proofs.evalMathAcos
#print axioms EsmetaIR.Proofs.evalMathAcosh
#print axioms EsmetaIR.Proofs.evalMathAsin
#print axioms EsmetaIR.Proofs.evalMathAsinh
#print axioms EsmetaIR.Proofs.evalMathAtan
#print axioms EsmetaIR.Proofs.evalMathAtan2
#print axioms EsmetaIR.Proofs.evalMathAtanh
#print axioms EsmetaIR.Proofs.evalMathCbrt
#print axioms EsmetaIR.Proofs.evalMathCos
#print axioms EsmetaIR.Proofs.evalMathCosh
#print axioms EsmetaIR.Proofs.evalMathExp
#print axioms EsmetaIR.Proofs.evalMathExpm1
#print axioms EsmetaIR.Proofs.evalMathLog
#print axioms EsmetaIR.Proofs.evalMathLog10
#print axioms EsmetaIR.Proofs.evalMathLog2
#print axioms EsmetaIR.Proofs.evalMathSin
#print axioms EsmetaIR.Proofs.evalMathSinh
#print axioms EsmetaIR.Proofs.evalMathSqrt
#print axioms EsmetaIR.Proofs.evalMathTan
#print axioms EsmetaIR.Proofs.evalMathTanh
#print axioms EsmetaIR.Proofs.evalBinaryPow
#print axioms EsmetaIR.Proofs.evalVariadicMin
#print axioms EsmetaIR.Proofs.evalVariadicMax
#print axioms EsmetaIR.Proofs.evalVariadicConcat
#print axioms EsmetaIR.Proofs.evalEVariadic
#print axioms EsmetaIR.Proofs.evalERandom
#print axioms EsmetaIR.Proofs.assignGlobalVariable
#print axioms EsmetaIR.Proofs.assignNameVariable
#print axioms EsmetaIR.Proofs.assignTempVariable
#print axioms EsmetaIR.Proofs.evalBinaryEq
#print axioms EsmetaIR.Proofs.evalEContains
#print axioms EsmetaIR.Proofs.evalToCodeUnit
#print axioms EsmetaIR.Proofs.evalToMath
#print axioms EsmetaIR.Proofs.evalEConvert
#print axioms EsmetaIR.Proofs.evalBinaryExpression
#print axioms EsmetaIR.Proofs.stepICall
#print axioms EsmetaIR.Proofs.evalToNumber
#print axioms EsmetaIR.Proofs.stepISdoCall
#print axioms EsmetaIR.Proofs.evalToApproxNumber
#print axioms EsmetaIR.Proofs.evalToBigInt
#print axioms EsmetaIR.Proofs.evalSourceText
#print axioms EsmetaIR.Proofs.evalKeys
#print axioms EsmetaIR.Proofs.evalToStr
#print axioms EsmetaIR.Proofs.evalMap
#print axioms EsmetaIR.Proofs.evalAssert
#print axioms EsmetaIR.Proofs.evalParse
#print axioms EsmetaIR.Proofs.evalPrint
#print axioms EsmetaIR.Proofs.evalEDebug
