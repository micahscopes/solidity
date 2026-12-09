contract C {
    bool constant CHANGED = setselfdelegate(address(1));
}
// ====
// EVMVersion: >=bogota
// ----
// TypeError 8349: (41-68): Initial value for constant variable has to be runtime constant.
