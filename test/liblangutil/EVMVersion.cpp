/*
	This file is part of solidity.

	solidity is free software: you can redistribute it and/or modify
	it under the terms of the GNU General Public License as published by
	the Free Software Foundation, either version 3 of the License, or
	(at your option) any later version.

	solidity is distributed in the hope that it will be useful,
	but WITHOUT ANY WARRANTY; without even the implied warranty of
	MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
	GNU General Public License for more details.

	You should have received a copy of the GNU General Public License
	along with solidity.  If not, see <http://www.gnu.org/licenses/>.
*/
// SPDX-License-Identifier: GPL-3.0
/**
 * Unit tests for the EVMVersion class.
 */

#include <liblangutil/EVMVersion.h>
#include <libevmasm/Instruction.h>

#include <test/Common.h>

#include <boost/test/unit_test.hpp>

#include <map>

using namespace solidity::evmasm;

namespace solidity::langutil::test
{

BOOST_AUTO_TEST_SUITE(EVMVersionTest)

BOOST_AUTO_TEST_CASE(has_opcode)
{
	// Opcodes introduced after the oldest supported EVM version, mapped to the version that introduced them.
	std::map<Instruction, EVMVersion> const introducedIn{
		{Instruction::CHAINID, EVMVersion::istanbul()},
		{Instruction::SELFBALANCE, EVMVersion::istanbul()},
		{Instruction::BASEFEE, EVMVersion::london()},
		{Instruction::PUSH0, EVMVersion::shanghai()},
		{Instruction::MCOPY, EVMVersion::cancun()},
		{Instruction::TLOAD, EVMVersion::cancun()},
		{Instruction::TSTORE, EVMVersion::cancun()},
		{Instruction::BLOBHASH, EVMVersion::cancun()},
		{Instruction::BLOBBASEFEE, EVMVersion::cancun()},
		{Instruction::CLZ, EVMVersion::osaka()},
		{Instruction::SLOTNUM, EVMVersion::amsterdam()},
		{Instruction::APPROVE, EVMVersion::bogota()},
		{Instruction::TXPARAM, EVMVersion::bogota()},
		{Instruction::FRAMEDATALOAD, EVMVersion::bogota()},
		{Instruction::FRAMEDATACOPY, EVMVersion::bogota()},
		{Instruction::FRAMEPARAM, EVMVersion::bogota()},
		{Instruction::HASCLAIM, EVMVersion::bogota()},
		// The proposals of EIP-7906 are not part of hegota-devnet-0 and only exist in @future.
		{Instruction::TXTRACE, EVMVersion::future()},
		{Instruction::EVENTDATACOPY, EVMVersion::future()},
		// Opcode 0xa7 is SETSELFDELEGATE in Bogota and SETCODEFROM in @future (the same enumerator).
		{Instruction::SETSELFDELEGATE, EVMVersion::bogota()},
	};

	for (EVMVersion const& version: EVMVersion::allVersions())
		for (auto const& [name, instruction]: c_instructions)
		{
			auto const it = introducedIn.find(instruction);
			bool const expected = it == introducedIn.end() || version >= it->second;
			BOOST_CHECK_MESSAGE(
				version.hasOpcode(instruction) == expected,
				name << " on " << version.name() << ": expected " << (expected ? "available" : "unavailable")
			);
		}
}

BOOST_AUTO_TEST_CASE(opcode_0xa7_depends_on_the_version)
{
	// The opcode has two meanings that never coexist in one version. The instruction has one enumerator, so the version
	// decides its name, its gas and whether it exists.
	std::map<EVMVersion, std::string> const names{
		{EVMVersion::bogota(), "SETSELFDELEGATE"},
		{EVMVersion::future(), "SETCODEFROM"},
	};
	BOOST_CHECK(Instruction::SETSELFDELEGATE == Instruction::SETCODEFROM);
	BOOST_CHECK_EQUAL(static_cast<uint8_t>(Instruction::SETSELFDELEGATE), 0xa7);
	for (EVMVersion const& version: EVMVersion::allVersions())
	{
		auto const it = names.find(version);
		BOOST_CHECK_EQUAL(version.hasSelfDelegate(), version == EVMVersion::bogota());
		BOOST_CHECK_EQUAL(version.hasSetCodeFrom(), version == EVMVersion::future());
		BOOST_CHECK_EQUAL(version.hasOpcode(Instruction::SETSELFDELEGATE), it != names.end());
		if (it != names.end())
			BOOST_CHECK_EQUAL(instructionInfo(Instruction::SETSELFDELEGATE, version).name, it->second);
	}

	// The proposals of EIP-8141 stay in Bogota, the trace of EIP-7906 and SETCODEFROM are only in @future.
	BOOST_CHECK(EVMVersion::bogota().hasFrameTransactions());
	BOOST_CHECK(EVMVersion::future().hasFrameTransactions());
	BOOST_CHECK(!EVMVersion::bogota().hasTransactionTrace());
	BOOST_CHECK(EVMVersion::future().hasTransactionTrace());
}

BOOST_AUTO_TEST_SUITE_END()

}
