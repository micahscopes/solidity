// `s` is declared once but differs in each iteration, so the next iteration's `sstore(s, 0)` does not
// cover `sstore(s, 1)`, which the `sload(0)` there reads. `sstore(s, 1)` must NOT be removed.
// The store is wrong to remove because the next loop iteration reads it, and the value it reads ends up in the
// revert data.
{
    let i := 0
    for { } lt(i, 2) { i := add(i, 1) }
    {
        let s := i
        sstore(s, 0)
        mstore(0, sload(0))
        sstore(s, 1)
    }
    revert(0, 32)
}
// ----
// step: unusedStoreEliminator
//
// {
//     {
//         let i := 0
//         let i_9 := i
//         for { }
//         lt(i, 2)
//         {
//             let i_12 := i
//             i := add(i_12, 1)
//             let i_10 := i
//         }
//         {
//             let s := i
//             sstore(s, 0)
//             mstore(0, sload(0))
//             sstore(s, 1)
//         }
//         let i_13 := i
//         revert(0, 32)
//     }
// }
