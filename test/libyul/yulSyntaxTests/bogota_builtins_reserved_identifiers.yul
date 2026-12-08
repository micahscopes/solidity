{
    {
        let approve := 1
        let txparam := 2
    }
    function framedataload() {}
    function framedatacopy() {}
    function frameparam() {}
    function hasclaim() {}
    function txtrace() {}
    function eventdatacopy() {}
    function setcodefrom() {}
}
// ====
// EVMVersion: >=bogota
// ----
// ParserError 5568: (20-27): Cannot use builtin function name "approve" as identifier name.
// ParserError 5568: (45-52): Cannot use builtin function name "txparam" as identifier name.
// ParserError 5568: (77-90): Cannot use builtin function name "framedataload" as identifier name.
// ParserError 5568: (109-122): Cannot use builtin function name "framedatacopy" as identifier name.
// ParserError 5568: (141-151): Cannot use builtin function name "frameparam" as identifier name.
// ParserError 5568: (170-178): Cannot use builtin function name "hasclaim" as identifier name.
// ParserError 5568: (197-204): Cannot use builtin function name "txtrace" as identifier name.
// ParserError 5568: (223-236): Cannot use builtin function name "eventdatacopy" as identifier name.
// ParserError 5568: (255-266): Cannot use builtin function name "setcodefrom" as identifier name.
